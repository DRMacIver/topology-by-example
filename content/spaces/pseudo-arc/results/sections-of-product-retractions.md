---
name: A coordinate determining a retraction onto the pseudo-arc
status: lean
lean: TopologyByExample.PseudoArcConstruction.section_coordinate
---
## Statement

Let $Y=\prod_{i\in I}Y_i$ where each $Y_i$ is compact and connected.
Suppose $s:P\to Y$ and $r:Y\to P$ are continuous and $rs$ is the
identity of the pseudo-arc $P$. There is exactly one $i$ such that
$$
y_i=s(x)_i \quad\Longrightarrow\quad r(y)=x
$$
for all $y\in Y$ and $x\in P$.

## Proof

The [operation](operations-on-powers.md) $(x_j)\mapsto
r((s(x_j)_j)_{j\in I})$ is a projection, say onto coordinate $i$.
Consider the family of maps of $P$ given by replacing coordinate $i$
of $y$ by $s(x)_i$ and then applying $r$. The member at $y=s(p)$ is
the identity for any $p\in P$, by the projection formula. The
[compact family theorem](compact-identity-deformations.md) makes
every member the identity.

If two distinct coordinates had the stated property, prescribe
their values using different points of $P$. The same $y$ would
have two different images under $r$. $\blacksquare$
