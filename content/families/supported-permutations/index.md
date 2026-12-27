---
name: Permutation groups containing all finitary permutations
aliases: ['Pointwise permutation groups', 'Symmetric groups with support bounds']
parameters: 'an infinite set $I$ and a subgroup $G$ of $\operatorname{Sym}(I)$ containing every finitary permutation'
conditions:
  - id: finitary
    statement: '$G=\operatorname{Fin}(I)$'
    lean: '(d.Finitary)'
    implies: [supported]
    implies_proof: 'TopologyByExample.PointwisePerm.Data.Finitary.supported h_finitary'
  - id: supported
    statement: '$G\subseteq\operatorname{Count}(I)$'
    lean: '(d.Supported)'
  - id: contains
    statement: '$\operatorname{Count}(I)\subseteq G$'
    lean: '(d.ContainsCountable)'
  - id: full
    statement: '$G=\operatorname{Sym}(I)$'
    lean: '(d.Full)'
    implies: [contains]
    implies_proof: 'TopologyByExample.PointwisePerm.Data.Full.containsCountable h_full'
  - id: countable
    statement: '$I$ is countable'
    lean: '(Countable d.I)'
    implies: [supported, bounded]
    implies_proof: 'by first | exact (d.countable_cases h_countable).1 | exact (d.countable_cases h_countable).2'
  - id: uncountable
    statement: '$I$ is uncountable'
    lean: '¬ Countable d.I'
  - id: bounded
    statement: '$|I|\le\mathfrak c$'
    lean: '#d.I ≤ 𝔠'
  - id: continuum
    statement: '$|I|=\mathfrak c$'
    lean: '#d.I = 𝔠'
    implies: [uncountable, bounded]
    implies_proof: 'by first | exact (d.continuum_cases h_continuum).1 | exact h_continuum.le'
lean:
  binders: '(d : TopologyByExample.PointwisePerm.Data)'
  space: 'd.Space'
  module: TopologyByExample.Spaces.PointwisePermExamples
forms:
  subject: 'a pointwise permutation group containing all finitary permutations'
references:
  - source: banakh-guran-protasov-permutation-topologies
    locator: '§1 and Theorem 2.1, arXiv pp. 1–2'
    note: 'The family and the identification of its pointwise topology by group equations.'
---
## Definition

Let $I$ be infinite. The **support** of a permutation $g$ of $I$
is the set of $x$ such that $g(x)\ne x$. Write
$\operatorname{Fin}(I)$ for the group of permutations with finite
support, $\operatorname{Count}(I)$ for those with countable support
and $\operatorname{Sym}(I)$ for all permutations.

Take a subgroup
$\operatorname{Fin}(I)\subseteq G\subseteq\operatorname{Sym}(I)$.
Give $G$ the topology of pointwise convergence on the discrete set
$I$, inherited from $I^I$. The basic neighbourhoods of $g$ are
the cylinders
$$
[g;F]=\{h\in G:h(x)=g(x)\text{ for every }x\in F\},
\qquad F\subseteq I\text{ finite}.
$$

## Description

This is a [topological group](values/group.md) whose topology can
be recovered from [group word inequations](results/zariski.md).
Even the [dense meagre subgroup](results/category.md)
$\operatorname{Fin}(I)$ is [preserved by every abstract isomorphism](results/isomorphisms.md).
The [centralizer topology](results/centralizer-topology.md)
coincides with the pointwise topology precisely for this subgroup.
On the full group it is [discrete precisely when $|I|\le\mathfrak c$](results/centralizer-discrete.md).

The [weight and density](results/global-cardinals.md) and the
[character and $\pi$-character](results/local-cardinals.md)
are $|I|$. Every $G$ has a [point-countable $\pi$-base](results/pi-base.md).
Its [tightness](results/tightness.md) is controlled by the supports.
In particular, [sequentiality](results/sequences.md) is equivalent
to $G\subseteq\operatorname{Count}(I)$. Such groups are also
[$A$-spaces](../../theorems/determining-covers-w.md) by the
[$W$ property](values/w-space.md), yet a
[point-countable determining cover](results/determination.md)
by subspaces with $G_\delta$ points requires $I$ to be countable.

On a set of size $\mathfrak c$, the
[finitary group](../../spaces/perm-finitary-reals/index.md) is
ultraparacompact. The [countably supported group](../../spaces/perm-countable-reals/index.md)
is collectionwise normal and fails paracompactness.
The [full group](../../spaces/perm-full-reals/index.md) fails
normality. On a countable set the
[finitary](../../spaces/perm-finitary-naturals/index.md) and
[full](../../spaces/perm-full-naturals/index.md) groups are both
metrizable, but only the latter is [Polish](results/completeness.md).
