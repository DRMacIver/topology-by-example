---
name: Hedgehog with branch-dependent neighbourhoods
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.BranchHedgehog.Space
  module: TopologyByExample.Spaces.BranchHedgehog.Profile
forms:
  subject: the hedgehog with branch-dependent neighbourhoods
---
## Definition

Take one copy of $[0,1]$ for each finite word $w$ of natural
numbers. Identify the zero endpoints to form a root $o$. Write
$a_w(t)$ for the point at height $t$ on arm $w$. We describe
the topology by real-valued coordinates.

For each word $v$, use the coordinate $p_v$ which reads the
height on its own arm and is zero on the others. For each
infinite sequence $h\in\mathbb N^{\mathbb N}$, use one more
coordinate $q_h$. Fix an injection $e$ from the finite words to
$\mathbb N$. With $k=h(e(w))$, put
$$
q_h(a_w(t))=
\begin{cases}
\max\{0,(k+1)t-k\},&w\text{ is an initial segment of }h,\\
0,&\text{otherwise}.
\end{cases}
$$
All coordinates vanish at the root. Give the space the coarsest
topology making them continuous, equivalently the subspace
topology from the corresponding product of real lines.

## Description

Away from the root the arms are disjoint copies of $(0,1]$. These
punctured arms are open, since $p_w(x)>0$ precisely when $x=a_w(t)$ with $t>0$.
At the root a single coordinate $q_h$ can exclude the tips of
all arms along the branch $h$. Yet on each such arm it vanishes
up to height $k/(k+1)$, which can be arbitrarily close to the
tip. The digit at position $e(w)$ lets us specify that height
separately for every arm. Distinct branches have only finitely
many initial segments in common.

The resulting hedgehog is [cosmic](cosmic.md) and
[σ-compact](sigma-compact.md). It is
[contractible](contractible.md),
[locally contractible](locally-contractible.md), has a
[countable dispersion set](has-countable-dispersion-set.md)
and retains the [fixed-point property](fixed-point-property.md)
of the [countable metric hedgehog](../countable-metric-hedgehog/index.md).
It [contracts to each of its points](pointed-contractions.md) with that
point fixed, since any two continuous maps into it are
[homotopic relative to the set where they agree](results/continuous-paths.md).
Its complete normality follows from regularity and a countable
network. The branch coordinates obstruct
[monotone normality](monotonically-normal.md).

Every ultrafilter converging to a point contains a countably
generated filter converging to it, so the hedgehog is
[bisequential](results/bisequential.md). It follows that all its
[countable powers](results/countable-powers.md) are strongly
Fréchet–Urysohn and have property $\alpha_3$. The tips of the arms
show that the hedgehog itself [fails $\alpha_2$](alpha-2.md).

The compact arms make the space [strongly Choquet](strongly-choquet.md)
and [countable-dimensional](countable-dimensional.md). Its
[character and weight](results/character.md) are both $\mathfrak c$.
Enlarging the root to a compact set does not help, since every
[outer base of such a set](results/compact-character.md) also has size
$\mathfrak c$.

The homeomorphism group has [exactly three orbits](results/three-orbits.md),
and every homeomorphism fixes the root. Hence the hedgehog is not
[countable dense homogeneous](countable-dense-homogeneous.md). In the
compact-open topology on this group [inversion](compact-open-homeo-group.md),
[composition](results/compact-open-composition.md) and
[squaring](results/compact-open-squaring.md) are all discontinuous, and the
group is [not compactly generated](results/compact-open-generation.md).

Although the hedgehog is σ-compact, it is neither
[$k$-Menger](k-menger.md) nor even [$k$-Lindelöf](k-lindelof.md). Some
[$k$-cover](results/large-k-cover.md) has no $k$-subcover with fewer than
$\mathfrak c$ members. In the compact-open topology, the spaces of continuous maps
[to the real line and to the hedgehog itself](results/compact-open-tightness.md) and the
[homeomorphism group](results/homeomorphism-tightness.md) all have tightness
$\mathfrak c$.
