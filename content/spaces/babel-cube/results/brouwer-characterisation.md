---
name: A Brouwer-type characterisation among second-countable spectral spaces
status: lean
lean: TopologyByExample.BabelCubeBrouwer.babelCube_nonempty_homeomorph_iff_brouwer
order: 13
---
## Statement

Let $X$ be a nonempty [second-countable](../../../properties/second-countable.md)
[spectral](../../../properties/spectral.md) space. Then $X$ is homeomorphic to the Babel cube
$\mathcal{B}$ if and only if:

1. every finite family of compact open subsets of $X$ depends on a finite T₀ direct factor of $X$,
   meaning that for every finite collection $S$ of compact open subsets of $X$ there exist a finite
   T₀ space $G$, a topological space $Y$, and a homeomorphism $e : X \to G \times Y$ such that
   every $U \in S$ has the form $e^{-1}(V \times Y)$ for some open subset $V \subseteq G$; and
2. every nonempty finite T₀ space is a direct factor of $X$, meaning that for every nonempty finite
   T₀ space $F$ there exists a topological space $Y$ with $X \cong F \times Y$.

## Proof

*If $X \cong \mathcal{B}$.* Since $\mathcal{B} = \prod_{i \in \mathcal{F}} X_i$ has a factor
homeomorphic to each nonempty finite T₀ space, splitting off that coordinate exhibits every
nonempty finite T₀ space as a direct factor of $\mathcal{B}$, hence of $X$. For condition (1),
every compact open subset of $\mathcal{B}$ is a finite union of basic open cylinders and therefore
depends on only finitely many coordinates. Given a finite collection $S$ of compact open subsets of
$\mathcal{B}$, let $J \subseteq \mathcal{F}$ be the finite union of the coordinate sets on which
the members of $S$ depend. Splitting $\mathcal{B} \cong (\prod_{i \in J} X_i) \times
(\prod_{i \notin J} X_i)$ expresses every member of $S$ as the preimage of an open subset of the
finite T₀ space $\prod_{i \in J} X_i$. Transporting along the homeomorphism gives (1) for $X$.

*If $X$ satisfies (1) and (2).* We first show that condition (1) alone implies that $X$ is
homeomorphic to a countable product $\prod_{n \in \mathbb{N}} G_n$ of nonempty finite T₀ spaces.

*Step 1: complementary factors inherit spectrality and (1).* Suppose $e : X \to G \times Y$ is a
homeomorphism with $G$ nonempty, finite, and T₀. Because $G$ is finite and T₀, its specialisation
order has a minimal point $g_0$, whose singleton $\{g_0\}$ is closed in $G$. Thus
$y \mapsto e^{-1}(g_0, y)$ is a closed embedding of $Y$ into $X$, so $Y$ is T₀, sober, and has a
base of compact open subsets. As the image of $X$ under $\mathrm{pr}_2 \circ e$, $Y$ is compact
and nonempty. For compact open subsets $W_1, W_2 \subseteq Y$, the products $G \times W_1$ and
$G \times W_2$ are compact open in $G \times Y$, so their intersection $G \times (W_1 \cap W_2)$ is
compact, and hence $W_1 \cap W_2$ is compact. Therefore $Y$ is spectral.

To verify (1) for $Y$, let $T$ be a finite collection of compact open subsets of $Y$, and apply
(1) on $X$ to the finite collection of compact open subsets
$$S = \{e^{-1}(G \times W) : W \in T\} \cup \{e^{-1}(V \times Y) : V \subseteq G \text{ open}\}.$$
This yields a homeomorphism $f : X \to H \times Z$ with $H$ finite and T₀ such that every member of
$S$ is pulled back from an open subset of $H$. Set $\varphi = f \circ e^{-1} : G \times Y \to
H \times Z$. For fixed $h \in H$ and any $z_1, z_2 \in Z$, the points
$\mathrm{pr}_G(\varphi^{-1}(h, z_1))$ and $\mathrm{pr}_G(\varphi^{-1}(h, z_2))$ belong to the
exact same open subsets of $G$ because every $V \times Y$ is pulled back from $H$. Since $G$ is
T₀, they are equal, so $\mathrm{pr}_G(\varphi^{-1}(h, z)) = \alpha(h)$ depends only on $h$.
Setting $G' = \alpha^{-1}(g_0) \subseteq H$, the map $\varphi$ restricts to a homeomorphism
$\psi : Y \cong \{g_0\} \times Y \to G' \times Z$, where $G'$ is finite and T₀ and each $W \in T$
is pulled back from an open subset of $G'$.

*Step 2: inductive extraction of finite factors.* Because $X$ is second countable, every compact
open subset of $X$ is a finite union of members of a fixed countable base, so the compact open
subsets of $X$ form a countable nonempty family; list them as $U_0, U_1, \dots$. Starting from
$P_0 = \{*\}$ and $Y_0 = X$ with $e_0 : X \to P_0 \times Y_0$, suppose at stage $n$ we have a
nonempty finite T₀ space $P_n$, a nonempty spectral space $Y_n$ satisfying (1), and a homeomorphism
$e_n : X \to P_n \times Y_n$. For each $p \in P_n$, the slice $W_p = \{y \in Y_n : (p, y) \in
e_n(U_n)\}$ is compact open in $Y_n$: covering the compact open set $e_n(U_n)$ by finitely many
basic open rectangles $A_r \times B_r$ with each $B_r \subseteq Y_n$ compact open expresses $W_p$
as the finite union $\bigcup_{p \in A_r} B_r$. Applying (1) on $Y_n$ to the finite family
$\{W_p : p \in P_n\}$ yields a nonempty finite T₀ space $G_n$, a nonempty spectral space $Y_{n+1}$
satisfying (1), and a homeomorphism $s_n : Y_n \to G_n \times Y_{n+1}$ such that each $W_p$ is
pulled back from $G_n$. Put $P_{n+1} = P_n \times G_n$ and $e_{n+1} : X \to (P_n \times G_n) \times
Y_{n+1}$ by composing $e_n$ with $\mathrm{id}_{P_n} \times s_n$; then $U_n$ is pulled back from an
open subset of $P_{n+1}$.

*Step 3: homeomorphism onto the countable product.* Let $\pi_n : X \to G_n$ be the coordinate map
induced by $s_n \circ \mathrm{pr}_{Y_n} \circ e_n$, and define $\Phi : X \to \prod_{n \in
\mathbb{N}} G_n$ by $\Phi(x) = (\pi_n(x))_{n \in \mathbb{N}}$. Then $\Phi$ is continuous. Each
compact open set $U_n$ is the preimage under $\Phi$ of an open cylinder depending on coordinates
$0, \dots, n$. Because the compact open subsets form a base for $X$, every open subset of $X$ is
the $\Phi$-preimage of an open subset of $\prod_n G_n$. Since $X$ is T₀, $\Phi$ is injective and
an embedding.

For surjectivity, fix $g = (g_n)_{n \in \mathbb{N}} \in \prod_n G_n$ and let
$F_n = \{x \in X : \pi_k(x) = g_k \text{ for all } k < n\}$. The sets $F_n$ form a decreasing
sequence of nonempty subsets of $X$, so there exists an ultrafilter $\mathcal{U}$ on $X$
containing every $F_n$. Let $K$ be the complement of the union of all compact open subsets of $X$
not belonging to $\mathcal{U}$. Then $K$ is closed, and any compact open $V \in \mathcal{U}$ meets
$K$ (otherwise compactness would cover $V$ by finitely many compact open sets outside
$\mathcal{U}$, contradicting $V \in \mathcal{U}$). In particular $K$ is nonempty (taking $V = X$),
and $K$ is irreducible: if two open sets meet $K$, they contain compact open subsets meeting $K$,
which must belong to $\mathcal{U}$, so their intersection is compact open and in $\mathcal{U}$,
hence meets $K$. By sobriety of $X$, $K = \overline{\{x\}}$ for a point $x \in X$. For every
compact open $U \subseteq X$, $x \in U$ if and only if $U \in \mathcal{U}$. For each $n$ and each
open $V \subseteq G_n$, the set $\pi_n^{-1}(V)$ is compact open in $X$, and on $F_{n+1} \in
\mathcal{U}$ the coordinate $\pi_n$ is constantly $g_n$; hence $\pi_n(x) \in V$ if and only if
$\pi_n^{-1}(V) \in \mathcal{U}$, if and only if $g_n \in V$. Since $G_n$ is T₀, $\pi_n(x) = g_n$
for all $n$, so $\Phi(x) = g$. Thus $\Phi : X \to \prod_{n \in \mathbb{N}} G_n$ is a homeomorphism.

*Step 4: direct-factor classification of products.* By condition (2), every nonempty finite T₀
space is a direct factor of $\prod_n G_n$. Each component of $\prod_n G_n$ is a product of one
component from each $G_n$, and splitting off any connected finite T₀ space restricts to a splitting
of every component. Factorising each finite connected T₀ space into directly indecomposable posets
and applying Hashimoto's strict refinement theorem to finite powers of each indecomposable shows
that every connected directly indecomposable finite T₀ space occurs as a direct factor of every
component of $G_n$ for infinitely many $n$. Distributing a common connected direct factor across
the clopen components of $G_n$ splits off a copy of the
[connected Babel cube](../../connected-babel-cube/index.md) $\mathcal{C}$. Absorbing the
connected components of the remaining finite factors into $\mathcal{C}^{\mathbb{N}} \cong
\mathcal{C}$ trivialises $\prod_n G_n$ as $\mathcal{C} \times \prod_n \pi_0(G_n)$. Because
arbitrarily large finite discrete spaces split off $X$, infinitely many factors $G_n$ are
disconnected, so $\prod_n \pi_0(G_n) \cong 2^{\mathbb{N}}$ by Brouwer's characterisation of the
Cantor set. Hence $X \cong 2^{\mathbb{N}} \times \mathcal{C} \cong \mathcal{B}$ by
[the Cantor decomposition of the Babel cube](cantor-decomposition.md). $\blacksquare$

Condition (1) is equivalent to requiring that every spectral map (a continuous map under which
preimages of compact open sets are compact) from $X$ to a finite T₀ space factors through a
projection $X \cong G \times Y \to G$ onto a finite T₀ direct factor. For connected spaces,
splitting every single compact open subset already suffices, as shown in
[the Brouwer-type characterisation of the connected Babel cube](../../connected-babel-cube/results/brouwer-characterisation.md).
If (2) holds,
[single-set splitting also suffices without connectedness](../../../problems/single-compact-open-factor-splitting.md).
Whether single-set splitting alone implies (1) for every nonempty second-countable spectral space
is open.

Neither condition can be omitted or weakened to retractions. Let $S_\omega = \mathbb{N} \cup
\{\infty\}$ carry the Scott topology whose nonempty open sets are the rays $[n, \infty]$
($n \in \mathbb{N}$). Then $S_\omega$ is connected, second countable, and spectral, and
$\mathcal{B} \times S_\omega$ is a nonempty second-countable spectral space satisfying (2) in
which every point has a base of open neighbourhoods homeomorphic to $\mathcal{B} \times S_\omega$.
Yet $\mathcal{B} \times S_\omega$ is not homeomorphic to any product of finite T₀ spaces: for any
$b \in \mathcal{B}$, the specialisation interval between $(b, \infty)$ and $(b, 0)$ is infinite
and totally ordered by specialisation, whereas in any product of finite T₀ spaces a totally ordered
specialisation interval can vary in at most one coordinate and is therefore finite (in contrast to
[unbounded ascending specialisation chains](specialisation-chains.md), which do occur in
$\mathcal{B}$). On the other
hand, adjoining a two-point chain $m_P < a_P < b_P$ above a chosen point $m_P$ of each factor $P$
of $\mathcal{B}^{\mathbb{N}}$ produces a countable product $W$ of nonempty finite T₀ spaces
(hence satisfying (1)) in which every nonempty finite T₀ space is a retract of every nonempty open
subset; yet at the maximal tuple $(b_P)$ every lower cover sits in the middle of a three-point
interval ending at $(b_P)$, which fails at every maximal point of $\mathcal{B}$ because of the
Sierpiński factor.
