---
name: 'Two disjoint subcontinua of prescribed diameter'
kind: general
concerns: {properties: [compact, connected, metrizable]}
status: lean
lean: TopologyByExample.exists_disjoint_subcontinua_of_lt_diam
---
## Statement

Let $K$ be a compact connected metric space of diameter greater than
$2r$, where $r>0$. Then $K$ contains two disjoint subcontinua of diameter
at least $r$.

## Proof

Choose $a,b\in K$ with $d(a,b)>2r$. Their closed $r$-balls are disjoint.
The component of $a$ in the first ball must meet its sphere. Otherwise,
since in a compact Hausdorff space a component is the intersection of
its clopen neighbourhoods, compactness of the sphere gives a clopen
neighbourhood of the component in the ball missing the sphere. This set
is closed in $K$ and lies inside the open ball, so it is open in $K$ as
well. It contains $a$ and misses $b$, contradicting connectedness.
Thus the component is a subcontinuum of diameter at least $r$.
The component at $b$ works in the same way. $\blacksquare$
