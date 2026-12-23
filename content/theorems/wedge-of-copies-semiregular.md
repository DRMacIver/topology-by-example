---
name: Semiregular wedges of copies
kind: transfer
operator: wedge-of-copies
clauses:
  - [~arg1.t2, ~arg1.semiregular, ~arg2.semiregular, result.semiregular]
  - [~arg1.t2, ~result.semiregular, arg1.semiregular]
  - [~arg1.t2, ~result.semiregular, arg2.semiregular]
conditions: [arg1.nontrivial, arg2.nonempty]
status: lean
lean: TopologyByExample.WedgeOfCopies.semiregularSpace_iff
lean_proof: "⟨fun h0 h1 h2 ↦ by have := h0; have := h1; have := h2; exact (TopologyByExample.WedgeOfCopies.semiregularSpace_iff (X := X) (L := Y)).2 ⟨h1, h2⟩, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.semiregularSpace_iff (X := X) (L := Y)).1 h1).1, fun h0 h1 ↦ by have := h0; have := h1; exact ((TopologyByExample.WedgeOfCopies.semiregularSpace_iff (X := X) (L := Y)).1 h1).2⟩"
---
## Statement

Let $X$ be a [Hausdorff space](../properties/t2.md) with at least two points, let $L$ be a nonempty space, and let $X\bowtie L$ be the [wedge of copies](../operators/wedge-of-copies.md) of $X$ over $L$. The wedge is [semiregular](../properties/semiregular.md) if and only if $X$ and $L$ are.

## Proof

A space is semiregular if and only if every neighbourhood $U$ of a point contains the interior of the closure of a smaller neighbourhood of this point. Let $\pi$ be the projection of the wedge to $X$. It is continuous and open, so $\pi^{-1}(\overline V)=\overline{\pi^{-1}(V)}$ for $V\subseteq X$.

*If $X$ and $L$ are semiregular.* A neighbourhood of the vertex contains $\pi^{-1}(W)$ for some neighbourhood $W$ of $x_0$ that is the interior of its closure. Let $l\in L$. If $[y,l]$ is in the interior of $\overline{\pi^{-1}(W)}$, then so is $[y',l]$ for all $y'$ near $y$, and $y'\in\overline W$. So $y\in W$. Thus the interior of the closure of $\pi^{-1}(W)$ is $\pi^{-1}(W)$.

Now let $z=[x,l]$ with $x\ne x_0$, and let $U$ be a neighbourhood of $z$. Let $A$ and $B$ be disjoint open neighbourhoods of $x$ and $x_0$. The complement of the vertex is an open subspace of the wedge. It is an open subspace of the [product](product-semiregular.md) $X\times L$, and hence it is semiregular. So there is a neighbourhood $N\subseteq U\cap\pi^{-1}(A)$ of $z$ that is the interior of its closure in this subspace. The closure of $N$ in the wedge is disjoint from $\pi^{-1}(B)$, so it does not contain the vertex. Hence it is also the closure in the subspace, and its interior is $N$.

*If the wedge is semiregular.* The complement of the vertex is then semiregular, and it is the product of $X\setminus\{x_0\}$ and $L$. So $L$ is semiregular, by the theorem on [factors of semiregular products](product-semiregular-reflection.md).

Let $U$ be a neighbourhood of $x\in X$. Fix $l\in L$. There is an open neighbourhood $O$ of $[x,l]$ that is the interior of its closure and is contained in $\pi^{-1}(U)$. First let $x=x_0$. Then $O$ contains $\pi^{-1}(V)$ for an open neighbourhood $V$ of $x_0$. The set $\pi^{-1}(\operatorname{int}\overline V)$ is open and contained in $\overline{\pi^{-1}(V)}\subseteq\overline O$. So it is contained in $O$, and $\operatorname{int}\overline V\subseteq U$.

Now let $x\ne x_0$. Since $X$ is Hausdorff, there are open neighbourhoods $V$ of $x$ and $T$ of $l$ with $x_0\notin\overline V$ and $[y,m]\in O$ for all $y\in V$ and $m\in T$. The points $[y,m]$ with $y\in\operatorname{int}\overline V$ and $m\in T$ form an open set contained in $\overline O$, so they are in $O$. In particular $[y,l]\in O$ for $y\in\operatorname{int}\overline V$, and so $\operatorname{int}\overline V\subseteq U$. $\blacksquare$
