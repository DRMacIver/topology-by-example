---
name: Continuous maps into a level
status: lean
lean: TopologyByExample.MarkedScottSum.continuous_point
order: 12
---
## Statement

Fix $n$ and let $z\mapsto(x(z),d(z))$ be a continuous map from a
first countable space $Z$ into $C\times C^{\mathbb N}$ taking
[valid values](valid.md). Suppose each leaf $z\mapsto f_{n,i}(x(z))$
is locally constant at every point where it takes a marked value.
Then $z\mapsto L_n(x(z))$ is continuous as a map to $P_A$.

## Proof

Suppose the preimage of an open $U\subseteq P_A$ is not open. At
a point $z$ of the preimage outside its interior, a countable
neighbourhood base gives a sequence $z_m\to z$ missing the preimage.
Let $K$ consist of their parameters and the parameter at $z$.

Every leaf taking a marked value at the limit is eventually constant
along the sequence. It is locally constant at the limiting parameter
in $K$, since the finitely many exceptional parameters form a closed
set missing the limit. No $d_i(z)$ is marked. The
[limit result](limit.md) gives $L_n(x(z_m))\in U$ for some $m$,
a contradiction. $\blacksquare$
