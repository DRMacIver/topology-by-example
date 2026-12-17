---
name: A Brouwer-type characterisation among second-countable connected spectral spaces
status: lean
lean: TopologyByExample.BabelCubeRefinement.connectedBabelCube_nonempty_homeomorph_iff_brouwer_single
order: 17
---
## Statement

Let $X$ be a [second-countable](../../../properties/second-countable.md)
[spectral](../../../properties/spectral.md) space. Then $X$ is homeomorphic to the connected Babel
cube $\mathcal{C}$ if and only if:

1. $X$ is nonempty and [connected](../../../properties/connected.md);
2. every single compact open subset of $X$ depends on a finite T₀ direct factor of $X$, meaning
   that for every compact open subset $U \subseteq X$ there exist a finite T₀ space $G$, a
   topological space $Y$, and a homeomorphism $e : X \to G \times Y$ such that
   $U = e^{-1}(V \times Y)$ for some open subset $V \subseteq G$; and
3. every nonempty connected finite T₀ space is a direct factor of $X$, meaning that for every
   nonempty connected finite T₀ space $F$ there exists a topological space $Y$ with
   $X \cong F \times Y$.

## Proof

*If $X \cong \mathcal{C}$.* Connectedness passes along homeomorphisms, and the connected Babel cube
is [injectively path connected](../injectively-path-connected.md), hence connected. Splitting off a coordinate homeomorphic
to a given nonempty connected finite T₀ space gives (3), and splitting off the finite set of
coordinates on which a compact open subset depends gives (2).

*If $X$ satisfies (1), (2), and (3).* We first show that for a nonempty connected T₀ space $X$,
splitting every single compact open subset off a finite T₀ direct factor implies splitting every
finite family of compact open subsets simultaneously. By induction on the size of the finite
family, it suffices to prove a topological strict refinement property: given any homeomorphism
$e : G_1 \times Y_1 \to G_2 \times Y_2$ with $G_1, G_2$ nonempty connected finite T₀ spaces and
$Y_1, Y_2$ nonempty connected T₀ spaces, both projections $\mathrm{pr}_1$ and
$\mathrm{pr}_1 \circ e$ factor through a single finite T₀ direct factor of $G_1 \times Y_1$.

In the specialisation partial orders (where $a \le b$ means $a \in \overline{\{b\}}$), $e$ is an
order isomorphism, and because $G_1$ is finite and connected, any two points of $G_1$ are joined
by a finite zigzag of comparabilities. By Hashimoto's slice-closure lemma, for every $y \in Y_1$
and $g_1, g_2 \in G_1$ the second coordinate of $e^{-1}(\mathrm{pr}_1(e(g_1, y)),
\mathrm{pr}_2(e(g_2, y)))$ equals $y$. Its first coordinate $\Phi(y)(g_1, g_2) \in G_1$ therefore
defines a continuous map $\Phi : Y_1 \to \mathcal{R}$, where $\mathcal{R}$ is the space of
monotone rectangular band operations on $G_1$ (monotone maps $s : G_1 \times G_1 \to G_1$
satisfying $s(x, x) = x$ and $s(s(a, b), s(c, d)) = s(a, d)$). For any $s \in \mathcal{R}$, the
map $\psi_s(x, y) = (s(x, y), s(y, x))$ is an involution on the finite poset $G_1 \times G_1$.
If $s_1 \le s_2$ pointwise then $\psi_{s_2} \circ \psi_{s_1}$ is a permutation of the finite
poset $G_1 \times G_1$ moving every element upwards, hence the identity; thus $\psi_{s_1} =
\psi_{s_2}$ and $s_1 = s_2$. Therefore $\mathcal{R}$ is an antichain and carries the discrete
topology. Because $Y_1$ is connected, $\Phi$ is constant, equal to a single rectangular band $s$,
yielding a homeomorphism $G_1 \cong A \times B$ such that $\mathrm{pr}_1 \circ e$ ignores the
$B$-coordinate and $\mathrm{pr}_2 \circ e$ ignores the $A$-coordinate.

Applying the symmetric argument to $e^{-1}$ decomposes $G_2 \cong A' \times C$ so that
$\mathrm{pr}_1 \circ e^{-1}$ ignores $C$ and $\mathrm{pr}_2 \circ e^{-1}$ ignores $A'$. The
induced map $Y_1 \to (A \to A')$ takes values in the set of bijections $A \to A'$, which is
similarly an antichain in the pointwise specialisation order and hence discrete; connectedness of
$Y_1$ makes it a single continuous bijection $\alpha : A \to A'$. Moreover, the $C$-coordinate
depends only on $Y_1$ and splits off $Y_1 \cong C \times Z$ with $Z$ nonempty connected T₀,
producing a homeomorphism $G_1 \times Y_1 \cong (A \times B \times C) \times Z$ through which
both $\mathrm{pr}_1$ and $\mathrm{pr}_1 \circ e$ factor.

This proves that every finite family of compact open subsets of $X$ depends on a finite T₀ direct
factor. As proved in
[the Brouwer-type characterisation of the Babel cube](../../babel-cube/results/brouwer-characterisation.md),
it follows that $X$ is homeomorphic to a countable product $\prod_{n \in \mathbb{N}} G_n$ of
nonempty finite T₀ spaces. Each $G_n$ is a continuous image of the connected space $X$ under
projection and is therefore connected.

Decompose each finite connected T₀ space $G_n$ into directly indecomposable finite connected T₀
factors, discarding singletons, to express $X \cong \prod_{i \in I} A_i$ as a countable product of
directly indecomposable nonempty connected finite T₀ spaces. Fix any directly indecomposable
nonempty connected finite T₀ space $D$ and any integer $r \ge 1$. By condition (3), $X \cong
D^r \times Y$ for some topological space $Y$, which is T₀ as a subspace of $X$. Restricting this
order isomorphism of specialisation orders to a component for finite zigzags of comparabilities and
applying Hashimoto's strict refinement theorem matches each of the $r$ copies of $D$ to a distinct
factor $A_i$ order-isomorphic to $D$. Because $r$ is arbitrary, every directly indecomposable
nonempty connected finite T₀ type occurs infinitely often among the $A_i$. The same holds for the
connected Babel cube $\mathcal{C}$. Pairing the countably infinite multiplicity classes of each
indecomposable type produces a homeomorphism $X \cong \mathcal{C}$. $\blacksquare$

For nonempty connected spectral spaces, condition (2) is equivalent both to splitting every finite
family of compact open subsets off a finite T₀ direct factor and to requiring that every spectral
map from $X$ to a finite T₀ space factors through a projection $X \cong G \times Y \to G$ onto a
finite T₀ direct factor. Whether the same reduction from finite families to single compact open
subsets holds for disconnected second-countable spectral spaces is recorded as an
[open problem](../../../problems/single-compact-open-factor-splitting.md).

Neither (2) nor (3) can be omitted or weakened to retractions. Taking $S_\omega = \mathbb{N} \cup
\{\infty\}$ with the Scott topology whose nonempty open sets are the rays $[n, \infty]$
($n \in \mathbb{N}$), the product $\mathcal{C} \times S_\omega$ is a nonempty connected
second-countable spectral space satisfying (3) in which every point has a base of open
neighbourhoods homeomorphic to $\mathcal{C} \times S_\omega$; yet it has an infinite totally
ordered specialisation interval $\{c\} \times S_\omega$ and so is not homeomorphic to any product
of finite T₀ spaces, in particular not to $\mathcal{C}$ (in contrast to
[unbounded ascending specialisation chains](specialisation-chains.md), which do occur in
$\mathcal{C}$). Conversely, adjoining a two-point chain $m_P < a_P < b_P$ above a chosen point
$m_P$ of each factor $P$ of $\mathcal{C}^{\mathbb{N}}$ gives a countable product of nonempty
connected finite T₀ spaces (satisfying (1) and (2)) in which every nonempty connected finite T₀
space is a retract of every nonempty open subset, yet at the maximal tuple $(b_P)$ every lower
cover sits in the middle of a three-point interval ending at $(b_P)$, ruling out a homeomorphism
with $\mathcal{C}$.
