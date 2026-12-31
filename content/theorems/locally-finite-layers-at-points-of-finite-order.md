---
name: Locally finite layers at points of finite order
kind: general
concerns:
  properties: [submetacompact, sigma-locally-finite-network]
status: lean
lean: TopologyByExample.SubmetacompactSpace.layers_at_finite_order
---
## Statement

Let $\mathcal V$ be an open cover of $X$ and $\mathcal B$ a family
of subsets of $X$. Suppose each member of $\mathcal V$ meets only
countably many members of $\mathcal B$. A point has *finite order*
in $\mathcal V$ if it belongs to only finitely many cover members.

There is a family $\mathcal L$ of subsets of $X$, a countable union
of locally finite families, with the following property. For each
$B\in\mathcal B$ and each $x\in B$ of finite order in $\mathcal V$,
some $L\in\mathcal L$ satisfies $x\in L\subseteq B$.

## Proof

For each $V\in\mathcal V$ assign distinct natural numbers $r_V(B)$
to the sets $B\in\mathcal B$ meeting $V$. For $k\in\mathbb N$ put
$$
L_k(B)=\{x\in B:r_V(B)\le k\text{ for every }V\in\mathcal V
\text{ containing }x\}.
$$
For fixed $k$ the sets $L_k(B)$ form a locally finite family. Indeed
each $V$ can meet $L_k(B)$ only if $r_V(B)\le k$, which allows at
most $k+1$ choices of $B$.

If $x\in B$ has finite order, the finitely many numbers $r_V(B)$
for $V$ containing $x$ have a common bound $k$. Then $x\in L_k(B)$.
The union of the families over $k$ therefore works. $\blacksquare$
