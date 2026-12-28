---
property: omega-menger
value: true
when: [countable]
status: lean
lean: TopologyByExample.LeftDeletion.Line.omega_menger
lean_proof: 'by subst I; exact TopologyByExample.LeftDeletion.Line.omega_menger'
---
With the countable rule every basic neighbourhood is open in the
[countable-deletion refinement](../../countable-deletions/index.md)
of the ordinary real line. That finer topology is
[$\omega$-Menger](../../countable-deletions/values/omega-menger.md),
since the ordinary line is second countable, $T_1$ and
$\sigma$-compact. Each sequence of open $\omega$-covers in the
present topology is still such a sequence in the finer topology.
The same finite selections work. $\blacksquare$
