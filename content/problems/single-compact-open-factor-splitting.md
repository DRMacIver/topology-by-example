---
name: Single compact open finite-factor splitting for disconnected spectral spaces
origin: here
literature_search: "We have not found this question in the literature on spectral spaces, Priestley duality, or poset factorisation, though we have not searched exhaustively."
status: open
properties: [second-countable, spectral, connected]
notes: [notes/babel-cube/research.md]
lean:
  - declaration: TopologyByExample.BabelCubeRefinement.dependsOnSingleFiniteFactor_iff_dependsOnFiniteFactor_of_connected
    statement: In any nonempty connected T₀ space, splitting every single compact open subset off a finite T₀ direct factor is equivalent to splitting every finite family of compact open subsets simultaneously.
  - declaration: TopologyByExample.BabelCubeRefinement.dependsOnSingleFiniteFactor_connectedComponent
    statement: In any spectral space where every single compact open subset depends on a finite T₀ direct factor, every connected component inherits the same property.
  - declaration: TopologyByExample.BabelCubeRefinement.connectedComponent_homeomorph_connectedBabelCube_of_single
    statement: In any second-countable spectral space where every single compact open subset depends on a finite T₀ direct factor and every nonempty finite T₀ space is a direct factor, every connected component is homeomorphic to the connected Babel cube and no connected component is open.
  - declaration: TopologyByExample.OpenProblems.Resolved.BabelMarker.simultaneous
    statement: In any nonempty spectral space where every single compact open subset depends on a finite T₀ direct factor and every nonempty finite T₀ space is a direct factor, every finite family of compact open subsets depends on a single finite T₀ direct factor.
  - declaration: TopologyByExample.OpenProblems.Resolved.BabelMarker.op11238
    statement: Every nonempty second-countable spectral space where every single compact open subset depends on a finite T₀ direct factor and every nonempty finite T₀ space is a direct factor is homeomorphic to the Babel cube.
---
## Statement

Let $X$ be a nonempty [second-countable](../properties/second-countable.md)
[spectral](../properties/spectral.md) space in which every single compact open subset $U \subseteq
X$ depends on a finite T₀ direct factor of $X$, meaning that there exist a finite T₀ space $G$, a
topological space $Y$, and a homeomorphism $e : X \to G \times Y$ with $U = e^{-1}(V \times Y)$
for some open subset $V \subseteq G$.

1. Must every *finite family* of compact open subsets of $X$ depend on a single finite T₀ direct
   factor of $X$ (equivalently, must $X$ be homeomorphic to a countable product of nonempty finite
   T₀ spaces)?
2. In particular, if $X$ also has every nonempty finite T₀ space as a direct factor, must $X$ be
   homeomorphic to the [Babel cube](../spaces/babel-cube/index.md)?

The second question has a positive answer, given below. The first is open.

## What is known

Suppose that every nonempty finite T₀ space is a direct factor of $X$. Then the answer to both
questions is yes. Given finitely many compact open subsets $U_1, \dots, U_k$, choose for each $U_i$
a finite T₀ direct factor on which it depends, and split off a product of $k$ finite chains, each
with at least $2k + 1$ points and with more points than any of these factors. In a product of
partial orders, a chain that is an order interval varies in at most one coordinate. Apply this to
the specialisation order: moving along one of the $k$ chains cannot change the coordinate in the
factor chosen for $U_i$, since that factor has fewer points than the chain. So no $U_i$ depends on
the chain coordinates.

Number the levels of each chain from $0$, and write $c_i(x)$ for the $i$-th chain coordinate of
$x$. Let $W$ be the set of $x$ such that, for some $i$, either $c_i(x) \ge 2i$, or
$c_i(x) \ge 2i - 1$ and $x \in U_i$. Then $W$ is compact open. A homeomorphism of $X$ that
preserves $W$ cannot interchange the chains, because their thresholds differ. It therefore
preserves every chain coordinate, and reading $W$ at level $2i - 1$ of the $i$-th chain, with the
other chains at $0$, shows that it preserves each $U_i$.

Now split $X \cong G \times Y$ with $G$ finite and T₀ and $W$ depending only on $G$. Exchanging the
two copies of $Y$ in $X \times Y \cong G \times Y \times Y$ preserves $W \times Y$. The encoding
works in the same way for $X \times Y$ and the sets $U_i \times Y$, so the exchange preserves each
$U_i \times Y$, and hence $U_i$ depends only on $G$. The
[characterisation by finite families](../spaces/babel-cube/results/brouwer-characterisation.md)
then shows that $X$ is homeomorphic to the Babel cube.

When $X$ is [connected](../properties/connected.md), the answer to both questions is yes. Given
two decompositions $X \cong G_1 \times Y_1 \cong G_2 \times Y_2$ with $G_1, G_2$ nonempty connected
finite T₀ spaces and $Y_1, Y_2$ nonempty connected T₀ spaces, the pointwise specialisation order on
monotone rectangular bands on $G_1$ is an antichain, hence discrete, so the slice-closure band
varies continuously on the connected space $Y_1$ and is therefore constant. The same argument on
$Y_2$ and for bijections $A \to A'$ yields a common finite T₀ direct-factor refinement
$X \cong (A \times B \times C) \times Z$. This gives
[a single-set Brouwer-type characterisation of the connected Babel cube](../spaces/connected-babel-cube/results/brouwer-characterisation.md).

For a general (possibly disconnected) second-countable spectral space $X$ satisfying single-set
finite-factor splitting, every connected component $C$ of $X$ is closed (hence spectral) and
inherits the single-set splitting property, because any compact open subset of $C$ lifts to a
compact open subset of $X$ and a direct-factor decomposition of $X$ restricts to one of $C$. By
the connected theorem, every connected component of $X$ is homeomorphic to a countable product of
nonempty connected finite T₀ spaces. When $X$ also has every nonempty finite T₀ space as a direct
factor, every connected component of $X$ is homeomorphic to the
[connected Babel cube](../spaces/connected-babel-cube/index.md) and no connected component is open.

The obstruction in the disconnected case is that without connectedness of $Y_1$, the rectangular
band map $Y_1 \to \mathcal{R}$ is only locally constant, decomposing $Y_1$ into finitely many
clopen pieces on which the band is constant rather than a single global product refinement. Indeed,
for a general disconnected compact space $X$, two decompositions $G_1 \times Y_1 \cong X \cong
G_2 \times Y_2$ need not admit a common finite direct-factor refinement at all (for instance,
$D_2 \times (\omega + 1)$ admits different factorisations using distinct isolated points). What
remains open is whether the global hypothesis that *every* compact open subset of $X$ splits off
some finite T₀ direct factor prevents such pathologies, or whether there exists a disconnected
second-countable spectral space whose components are products of connected finite T₀ spaces (or
even copies of $\mathcal{C}$) that splits every single compact open subset yet fails to be a
countable product of finite T₀ spaces. In any such example some nonempty finite T₀ space is not a
direct factor.
