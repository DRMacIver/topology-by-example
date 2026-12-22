---
name: Fixed points of homeomorphisms of countably compact coherent Artinian spaces
kind: implication
hypotheses: [artinian, t0, coherent, countably-compact, rationally-acyclic]
conclusion: homeomorphism-fixed-point-property
status: lean
lean: TopologyByExample.ArtinianSpace.homeomorphism_fixed
---
## Statement

Every [rationally acyclic](../properties/rationally-acyclic.md)
[countably compact](../properties/countably-compact.md)
[coherent](../properties/coherent.md) [Artinian](../properties/artinian.md)
[T₀](../properties/t0.md) space $X$ has the
[homeomorphism fixed-point property](../properties/homeomorphism-fixed-point-property.md).

## Proof

Write $x\le y$ if $y\in\overline{\{x\}}$. Every increasing sequence
$(z_n)$ in $X$ has a least upper bound. Indeed, countable compactness
gives a point common to the nested closed sets $\overline{\{z_n\}}$.
Choose a minimal upper bound $p$, using the
[well-quasi-order](artinian-well-quasi-order.md). For any other
upper bound $q$, the principal opens $\mathord\downarrow p$ and
$\mathord\downarrow q$ are compact, so by coherence their intersection
is compact. It contains the sequence and hence also an upper bound.
By minimality this must be $p$, proving $p\le q$.

Let $f$ be a homeomorphism of $X$. For any finite $D\subseteq X$ we can
find $x$ satisfying
$$
y\in D,\quad y\le x \quad\Longrightarrow\quad f(y)\le x.
$$
Choose a [finite homotopy retract](artinian-t0-finite-homotopy-model.md)
$r:X\to S$ with $f[D]\subseteq S$. The subspace $S$ is rationally
acyclic by homotopy equivalence. By the
[finite T₀ fixed-point theorem](finite-t0-rationally-acyclic-fixed-point.md)
there is some $x\in S$ with $r(f(x))=x$. Now $y\in D$ with $y\le x$
gives $f(y)=r(f(y))\le r(f(x))=x$.

Choose successive points $x_n$ by taking $D$ to consist of all earlier
points. The well-quasi-order gives an increasing subsequence $(z_n)$.
By construction $f(z_n)\le z_{n+1}$. If $p$ is the least upper bound
of this subsequence, then $f^{-1}(p)$ is also an upper bound. Thus
$p\le f^{-1}(p)$, or $f(p)\le p$. Iterating $f$ gives a decreasing
sequence which must stabilise, yielding a fixed point. $\blacksquare$
