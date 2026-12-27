---
name: 'Adding a match to the group'
order: 35
status: lean
lean: TopologyByExample.JonesGraph.Stage.can_match
---
## Statement

Suppose a countable group $G$ of [skew maps](orbits.md) preserves
a countable partial graph $S$ with the stabilizer condition.
For countable plane-dense $D,E\subseteq S$, both $S$ and $G$ can be
enlarged while retaining these hypotheses so that a group element
takes $D$ onto $E$.

## Proof

Apply [simultaneous matching](matching.md) and adjoin the resulting
homeomorphism to the generators. The [stabilizer lemma](stabilizers.md)
gives the required condition for the new group. $\blacksquare$
