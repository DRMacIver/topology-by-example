---
name: 'A multiplicative action of the unit interval contracting a space to a point gives that point a basis of open contractible neighbourhoods'
kind: general
concerns:
  properties: [contractible, locally-contractible]
status: lean
lean: TopologyByExample.BranchHedgehog.invariant_nhds
---
## Statement

Let $H:[0,1]\times X\to X$ be continuous with $H_1$ the identity,
$H_0$ constant at $o$ and $H_s\circ H_t=H_{st}$, where
$H_s(x)=H(s,x)$. Then $o$ has a
neighbourhood basis of open [contractible](../properties/contractible.md)
sets.

## Proof

For an open neighbourhood $W$ of $o$ put
$$
V=\{x:H_t(x)\in W\text{ for all }0\le t\le1\}.
$$
The complement of $V$ is the projection of the closed set
$H^{-1}(X\setminus W)$. This projection is closed by compactness
of $[0,1]$. Thus $V$ is open, and $V\subseteq W$ by considering
$t=1$.

The action identity gives $H_s(o)=o$ by setting $t=0$, and
also $H_s[V]\subseteq V$ for all $s$. Thus $H_{1-t}$ restricts
to a contraction of $V$ to $o$. $\blacksquare$
