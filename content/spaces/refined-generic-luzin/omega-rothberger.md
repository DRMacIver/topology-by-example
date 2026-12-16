---
value: true
status: lean
lean: TopologyByExample.LuzinDeletion.omega
lean_proof: TopologyByExample.LuzinDeletion.omega required_pos_ch
---
Partition the sequence of $\omega$-covers into infinite blocks indexed
by finite strings of natural numbers. Give each string a finite set
$D$ of points which all its selections must contain, starting with
$D=\varnothing$ at the empty string.

For a cover in this block take all proper open sets $V$ in the original
topology such that some cover member $U$ contains $D$ and $V\setminus U$
is countable. These sets form an $\omega$-cover. Indeed, given a finite
set $F$, take a member $U$ containing $D\cup F$. At each point of $F$
take an original neighbourhood contained in $U$ apart from countably
many points. Their union still has that property and can be made proper
by deleting a point outside $U$.

Use the [$\omega$-Rothberger property of the original
space](../generic-luzin-set/omega-rothberger.md) to select one such $V$
per cover, and for each retain a corresponding $U$. The union of the
differences $V\setminus U$ in this block is countable. For each of its
points $x$ assign a successor string the requirement $D\cup\{x\}$.
Give unused successors the requirement $D$.

For any finite target $F$, some selected $V$ contains it. If the
corresponding $U$ misses a point of $F$, pass to the successor that
requires this point as well. Each step adds a point of $F$ to $D$,
so some selection contains $F$ after finitely many steps.
$\blacksquare$
