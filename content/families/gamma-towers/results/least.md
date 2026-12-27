---
name: 'Hitting and the tower number'
order: 12
status: lean
lean: TopologyByExample.GammaTowers.Chain.least_of_hits
references:
  - source: van-mill-reed-1990-open-problems
    locator: 'Nyikos, On first countable, countably compact spaces III, ch. 8, §2, Observation 2.3, p. 134'
---
## Statement

If the chain $C$ is hitting, then
[$\mathfrak t=\aleph_1$](../../../axioms/tower-number-aleph-one.md).

## Proof

The complements of $C_i$ form a strictly decreasing sequence
modulo finite sets. Each contains the infinite increment $E_i$.
An infinite pseudointersection would meet every $C_i$
only finitely, contrary to hitting. The complements form
a tower of length $\omega_1$, and the
[tower number is uncountable](../../../theorems/tower-number-uncountable.md). $\blacksquare$
