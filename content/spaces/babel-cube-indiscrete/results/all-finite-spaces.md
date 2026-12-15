---
name: The product of all finite spaces
status: lean
lean: TopologyByExample.FullBabelCube.nonempty_homeomorph_prod
order: 1
---
## Statement

Let $\mathcal{F}'$ be a set of representatives of the homeomorphism classes of nonempty finite
spaces. Then $\prod_{X \in \mathcal{F}'} X$ is homeomorphic to $\mathcal{B} \times I$.

## Proof

For a space $Z$, call two points *indistinguishable* if they lie in the same open sets; this is an
equivalence relation. Let $Q(Z)$ be the set of its classes with the quotient topology and
$q : Z \to Q(Z)$ the quotient map. Write $\mathcal{B}' = \prod_{X \in \mathcal{F}'} X$.

*Step 1: the quotient.* Every open set $U$ of $Z$ is a union of classes, so $q^{-1}(q(U)) = U$
and $q(U)$ is open: $q$ is open, and the open sets of $Z$ are exactly the sets $q^{-1}(W)$ with
$W$ open in $Q(Z)$. The space $Q(Z)$ is T₀: if $q(x) \neq q(y)$, some open set $U$ contains exactly
one of $x$ and $y$, and $q(U)$ contains exactly one of $q(x)$ and $q(y)$, since $U$ is a union of
classes.

*Step 2: splitting off an indiscrete factor.* Suppose every class of $Z$ has the same cardinality
as $I$. Choose for each class $c$ a bijection $\beta_c : c \to I$, and let
$h(z) = (q(z), \beta_{[z]}(z))$, where $[z]$ is the class of $z$. Then
$h : Z \to Q(Z) \times I$ is a bijection. The open sets of $Q(Z) \times I$ are the sets $W \times I$
with $W$ open in $Q(Z)$, since the only open sets of $I$ are $\emptyset$ and $I$, and
$h^{-1}(W \times I) = q^{-1}(W)$. By Step 1 these are exactly the open sets of $Z$, so $h$ is a
homeomorphism.

*Step 3: the classes of $\mathcal{B}'$.* Two points $x, y$ of a product are indistinguishable if
and only if $x_X$ and $y_X$ are indistinguishable for every $X$: a subbasic open set
$\{w : w_X \in U\}$ contains both or neither exactly when $U$ does, and the sets containing both
points or neither are closed under finite intersections and arbitrary unions. So the class of
$x \in \mathcal{B}'$ is $\prod_X [x_X]$. It has at most $\mathfrak{c}$ points, as a subset of a
countable product of finite sets ($\mathcal{F}'$ is countable, since a finite set carries only
finitely many topologies). For every $n \ge 2$ the indiscrete space with $n$ points is a
member of $\mathcal{F}'$, in which the class of any point is the whole factor; so the class
contains a product of infinitely many sets with at least two points, and has at least
$2^{\aleph_0} = \mathfrak{c}$ points. By Step 2, $\mathcal{B}' \cong Q(\mathcal{B}') \times I$.

*Step 4: $Q(\mathcal{B}') \cong \mathcal{B}$.* By Step 3 the map
$p = \prod_X q_X : \mathcal{B}' \to \prod_X Q(X)$ identifies exactly the indistinguishable points.
It is continuous and surjective, and it is open: the image of a basic open set
$\{w : w_X \in U_X \text{ for } X \in E\}$ is the basic open set
$\{v : v_X \in q_X(U_X) \text{ for } X \in E\}$, as each $q_X$ is open and surjective. So the map
$Q(\mathcal{B}') \to \prod_X Q(X)$ that $p$ induces is a continuous open bijection, a
homeomorphism. Each $Q(X)$ is a nonempty finite T₀ space by Step 1. Every nonempty finite T₀ space
$T$ occurs as $Q(X)$ for infinitely many $X \in \mathcal{F}'$: for $n \ge 1$ let $I_n$ be the
indiscrete space with $n$ points; the spaces $T \times I_n$ have the distinct cardinalities
$n \, |T|$, so they are homeomorphic to distinct members $X_n$ of $\mathcal{F}'$, and
$Q(X_n) \cong Q(T \times I_n) \cong T$: the projection $T \times I_n \to T$ is continuous, open and
surjective, and by Step 3 it identifies exactly the indistinguishable points, since $T$ is T₀ and
all points of $I_n$ are indistinguishable, so as above it induces a homeomorphism
$Q(T \times I_n) \to T$.
So $\prod_X Q(X)$ is a countable product of nonempty finite T₀ spaces in which every homeomorphism
class of such spaces occurs infinitely often, and by Step 1 of the proof that
[the Babel cube absorbs countable products of finite T₀ spaces](../../babel-cube/results/product-with-finite-spaces.md)
it is homeomorphic to the product in which each class occurs countably infinitely often, which by
Step 2 of that proof is homeomorphic to $\mathcal{B}$.

Combining, $\mathcal{B}' \cong Q(\mathcal{B}') \times I \cong \mathcal{B} \times I$.
$\blacksquare$
