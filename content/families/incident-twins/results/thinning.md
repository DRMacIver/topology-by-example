---
name: 'Raising the thresholds at countably many neighbours'
order: 6
status: lean
lean: TopologyByExample.IncidentTwins.Graph.cutoffs_of_countable
---
## Statement

Say that the graph *admits cutoffs* if some $m:A\to\mathbb N$
satisfies
$$
 \ell(a,b)<\max\{m(a),m(b)\}\qquad((a,b)\in E).
$$
Suppose some initial thresholds $n(a)$ leave each $a$ with only
countably many neighbours joined to it by an edge whose level is
at least both endpoint thresholds. Then the graph admits cutoffs.

## Proof

Consider only those remaining edges, disregarding orientation.
[Number the neighbours](../../../theorems/countable-neighbour-numbering.md)
by a map $j:A\to\mathbb N$ injective on the neighbours of each
code. For each $a$ there are only finitely many remaining
neighbours $b$ with $j(b)\le j(a)$. Raise the threshold at $a$
past the levels of all the corresponding edges. Each remaining
edge is taken care of at the end with the larger number, or at
both ends in case of equality. $\blacksquare$
