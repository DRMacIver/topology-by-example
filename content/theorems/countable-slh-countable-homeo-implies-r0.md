---
name: Countable strongly locally homogeneous spaces with countably many homeomorphisms are R₀
kind: implication
hypotheses: [countable, strongly-locally-homogeneous, countable-homeomorphism-group]
conclusion: r0
status: lean
lean: TopologyByExample.CountableActions.r0
---
## Statement

A [countable](../properties/countable.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space with a [countable homeomorphism group](../properties/countable-homeomorphism-group.md)
is [R₀](../properties/r0.md).

## Proof

Write $x\le y$ for $x\in\overline{\{y\}}$, and $x<y$ if also $y\not\le x$.
Let $A$ consist of the $x$ with some $y>x$. Both $A$ and its complement
are open, since homeomorphisms preserve $A$ and
[orbits are open](slh-implies-open-orbits.md).

*Recovering continuity.* Suppose a permutation $f$ preserves and reflects
$\le$ and fixes the complement of $A$ pointwise. Then $f$ is a
homeomorphism. Indeed, if $x\in A$ and $U$ is an open neighbourhood
of $f(x)$, there is a $y\in U$ with $y<f(x)$ by the
[neighbourhood lemma](slh-strict-specialisation.md).
The points $t$ with $f^{-1}(y)\le t$ form a neighbourhood of $x$.
To see this, choose a basic neighbourhood of $x$ avoiding $f^{-1}(y)$.
The homeomorphisms supported there fix $f^{-1}(y)$ and act transitively
on the neighbourhood, proving the inequality throughout it.
The image of this neighbourhood lies in $U$. Off $A$ the map is locally
the identity, and the same proof applies to the inverse.

*Avoiding finitely many points.* Suppose $A$ is nonempty. Any finite set
can be avoided by a nonempty open subset of $A$. Start with $A$ and
process the points one by one. If a point $x$ still belongs to the open
set, delete its closure. A point strictly above $x$ remains.
Inside the resulting open set choose $z<w$ and a basic neighbourhood
of $z$. It contains $w$, so some homeomorphism supported there moves $z$
to $w$.

*Diagonal construction.* Enumerate the points as $x_n$ and the homeomorphisms
as $g_n$, allowing repetitions. Start with the identity and protect its
values on a growing finite set. At stage $n$, if the current map equals
$g_n$, precompose it with a nonidentity homeomorphism of the preceding
kind avoiding the protected points. Now protect a point of disagreement
with $g_n$, the point $x_n$ and the current preimage of $x_n$.

The eventual values define a permutation. Injectivity follows by considering
two protected points at a common stage, and protecting the preimages gives
surjectivity. The same two-point argument shows that the permutation preserves
and reflects $\le$. It fixes the complement of $A$, hence is a homeomorphism,
yet differs from every $g_n$. Thus $A$ is empty, as required. $\blacksquare$
