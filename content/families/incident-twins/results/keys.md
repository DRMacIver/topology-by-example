---
name: 'A continuous code with only the original twin coincidences'
order: 2
status: lean
lean: TopologyByExample.IncidentTwins.Graph.keys
---
## Statement

There is a continuous code $k:X\to(\{0,1\}^3)^{\mathbb N}$ given
by the following rule. On $x\in K$ record $(p(x),p(x),0)$.
At $v(e,i)$ with $e=(a,b)$ record $(a,b,s)$, where $s$ vanishes
except that $s(\ell(e))=i$. Here each triple of sequences is read
as a sequence of triples. Distinct points have equal codes exactly
when they are the two anchors over one $a$.

## Proof

On $K$ the code is continuous because
[the projection is continuous](../../isolated-twin-deletions/results/cuts.md).
For the first $m$ triples at an anchor, every incident vertex
of the corresponding label and level at least $m$ agrees with
the anchor. This checks continuity by the
[tail rule](tails.md).

*Coinciding keys.* A vertex has unequal first and second sequences,
so it cannot agree with an old point. The ordered endpoints determine
its edge, and the third sequence at the level recovers its label.
For old points a coincidence requires equal projections, and the
only double fibres are the anchor pairs.

*Agreement at anchors.* The two anchors at $a$ both have code
$(a,a,0)$. $\blacksquare$
