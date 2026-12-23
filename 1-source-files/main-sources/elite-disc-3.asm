\ ******************************************************************************
\
\ ELITE OVER ECONET DISC IMAGE SCRIPT (BBC MICRO B+)
\
\ BBC Micro Elite was written by Ian Bell and David Braben and is copyright
\ Acornsoft 1984
\
\ The code on this site has been reconstructed from a disassembly of the version
\ released on Ian Bell's personal website at http://www.elitehomepage.org/
\
\ The commentary is copyright Mark Moxon, and any misunderstandings or mistakes
\ in the documentation are entirely my fault
\
\ The terminology and notations used in this commentary are explained at
\ https://elite.bbcelite.com/terminology
\
\ The deep dive articles referred to in this commentary can be found at
\ https://elite.bbcelite.com/deep_dives
\
\ ------------------------------------------------------------------------------
\
\ This source file produces the following SSD disc image:
\
\   * elite-over-econet-bplus.ssd
\
\ This is a "top-up" disc for the enhanced BBC Micro B+ version of Elite over
\ Econet. There isn't enough room for the B+ files on the two sides of the main
\ DSD, so they are supplied on this separate disc, together with the updated
\ L.Elite boot loader that runs them automatically when it detects a BBC Micro
\ B+, and updated copies of the ElScore and ElDebug scoreboard programs that
\ know about the B+. Copy the G.* files into the Econet game directory
\ (EliteGame) and L.Elite into the Econet library directories (Library and
\ Library1).
\
\ The B+ version needs a sideways RAM bank (it uses the top 4K of the bank for
\ the scoreboard code), and it uses the same commander files as the other
\ versions.
\
\ ******************************************************************************

\ BBC Micro B+ Elite (enhanced version) loader, data, game code and scoreboard
\ code
\
\ The exec address of ELTPC has to be the address of the ENTRY label in the
\ main game code (it is &2A29 in the current build, see compile.txt in the
\ B+ repository)

 PUTFILE "elite-source-code-bbc-micro-b-plus/3-assembled-output/M128Elt.bin", "G.ELTPE", &FF1200, &FF1243
 PUTFILE "elite-source-code-bbc-micro-b-plus/3-assembled-output/BDATA.bin", "G.ELTPD", &000000, &000000
 PUTFILE "elite-source-code-bbc-micro-b-plus/3-assembled-output/BCODE.bin", "G.ELTPC", &FF1200, &FF2A29
 PUTFILE "elite-source-code-bbc-micro-b-plus/3-assembled-output/BSCORE.bin", "G.ELTPS", &000000, &000000
 PUTFILE "3-assembled-output/Elite.bin", "L.Elite", &002400, &002400

\ Updated scoreboard programs (tokenised BASIC). These add machine type 6 (BBC
\ Micro B+, shown as "BP") to ElScore and ElDebug. They are built from the same
\ source files as the copies on the second side of the DSD, so copy these over
\ the older versions in the EliteGame directory

 PUTBASIC "1-source-files/basic-programs/$.ElScore.bas", "G.ElScore"
 PUTBASIC "1-source-files/basic-programs/$.ElDebug.bas", "G.ElDebug"
