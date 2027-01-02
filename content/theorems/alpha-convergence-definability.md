---
name: 'The same definability for convergence of sets and of sequences'
kind: general
concerns:
  properties: [alpha-4]
  spaces: [baire-space, cantor-set]
status: lean
lean: TopologyByExample.Alpha.convergence_definability
---
## Statement

Fix $x\in X$ and $f:\mathbb N\to X$. The function may repeat values
or omit $x$. Say a set *converges* to $x$ if each neighbourhood of
$x$ misses only finitely many of its points. Consider the two families
$$
\begin{aligned}
 \mathcal C &= \{I\subseteq\mathbb N:f(I)\text{ converges to }x\},\\
 \mathcal S &= \{u\in\mathbb N^{\mathbb N}:f(u(n))\to x\}.
\end{aligned}
$$
View subsets of $\mathbb N$ as characteristic functions in Cantor
space $2^{\mathbb N}$, and take $\mathcal S$ in
[Baire space](../spaces/baire-space/index.md).

Then $\mathcal C$ is
[analytic](../glossary/analytic-and-projective-sets.md) if and only if
$\mathcal S$ is analytic. The same equivalence holds for
[coanalytic sets](../glossary/analytic-and-projective-sets.md)
and for [Borel sets](../glossary/g-delta-and-f-sigma-sets.md).

## Proof

*From sets to sequences.* Let $L$ be the intersection of the
neighbourhoods of $x$. A sequence belongs to $\mathcal S$ precisely
when
$$
 \operatorname{ran}(u)\in\mathcal C
 \quad\text{and}\quad
 \forall i\text{ with }f(i)\notin L,\quad
 f(u(n))\ne f(i)\text{ for all sufficiently large }n.
$$
Indeed, convergence gives both conditions. Conversely each
neighbourhood misses only finitely many values by the first condition.
The second ensures that each of these eventually disappears.

The map $u\mapsto\operatorname{ran}(u)$ is Borel since
$i\in\operatorname{ran}(u)$ is open in $u$. The second condition is
Borel by the displayed formula. Each of the three classes is preserved
by Borel preimages and intersection with a Borel set. For analytic
sets this follows by writing the set as a projection of a Borel set
and taking the preimage or intersection before projecting. The
coanalytic case follows by complementation, since the union of two
analytic sets is analytic by using a separate parameter for each.

*From sequences to sets.* Suppose first that $w\in\mathcal S$.
For $I\subseteq\mathbb N$ define
$$
 g(I)(n)=
 \begin{cases}
  n & \text{if }n\in I\text{ and }f(n)\notin f(I\cap[0,n)),\\
  w(n) & \text{otherwise}.
 \end{cases}
$$
This map is continuous, since its $n$th coordinate depends only on
the first $n+1$ bits. Every value in $f(I)$ occurs once by the first
clause. The second clause agrees with a convergent sequence. Thus
$f(g(I)(n))\to x$ if and only if $f(I)$ converges to $x$.
In particular $\mathcal C=g^{-1}(\mathcal S)$.

If $\mathcal S$ is empty, no infinite subset of the range of $f$
converges to $x$. Otherwise choosing representatives for countably many
distinct points of such a set would give a member of $\mathcal S$.
Hence $\mathcal C$ consists of the $I$ with $f(I)$ finite. This is
a countable union of closed conditions $f(I)\subseteq f([0,k])$.
$\blacksquare$

## Under $\alpha_4$

If [$\alpha_4$](../properties/alpha-4.md) holds at $x$ on the range
of $f$, analyticity of either family puts both in
[$F_{\sigma\delta}$](alpha-finite-row-codes.md).
Indeed [analytic convergence of sets gives countable tests](alpha-four-analytic-convergence.md).
These give the upper bounds for
[sets](alpha-positive-code-trichotomy.md) and
[sequences](alpha-sequence-code-classification.md). $\blacksquare$

## Under the Fréchet–Urysohn property

If $f$ maps onto a [Fréchet–Urysohn space](../properties/frechet-urysohn.md)
with analytic topology, the two families at $x$ share a
[dichotomy between $F_{\sigma\delta}$ and complete coanalytic](transversal-convergence-dichotomy.md).
The second case is detected by
[a tree of distinct points](transversal-convergence-tree.md).
