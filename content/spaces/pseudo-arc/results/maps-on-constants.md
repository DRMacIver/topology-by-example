---
name: A prescribed homeomorphism on the constant vectors
status: lean
lean: TopologyByExample.PseudoArcConstruction.power_map
---
## Statement

Let $u:P\to P$ be a homeomorphism of the pseudo-arc. Suppose that a
continuous map $F:P^I\to P^J$ takes the constant vector $x$ to the
constant vector $u(x)$ for every $x\in P$. There is a unique map
$\sigma:J\to I$ such that $F(t)_j=u(t_{\sigma(j)})$ for all $t,j$.

## Proof

For each $j$ the operation $t\mapsto u^{-1}(F(t)_j)$ fixes constant
inputs. It is therefore a [projection](operations-on-powers.md). Two
different projections are distinguished by a vector with unequal
entries at their indices. $\blacksquare$
