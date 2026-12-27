---
name: Incidence space of finite subsets of the reals
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.FiniteIncidence.RealSpace
  module: TopologyByExample.Spaces.FiniteIncidenceCovers
forms:
  subject: the incidence space of finite subsets of the reals
---
## Definition

Take a vertex $v_x$ for each real number $x$ and a face point $p_F$
for each nonempty finite set $F\subseteq\mathbb R$. Order these points
by $p_F<v_x$ for $x\in F$, with no other strict comparisons. Use the
[Alexandrov topology](../../properties/alexandrov.md) of upper sets.
Each vertex is isolated. The least open neighbourhood of $p_F$ is
$$
N_F=\{p_F\}\cup\{v_x:x\in F\}.
$$

## Description

The space is [superconnected](superconnected.md). Given finitely many
nonempty open sets, one vertex from each determines a face point in
all their closures. The vertices also force
[submaximality](submaximal.md), and the face points form a
[closed discrete set of size at least continuum](closed-discrete-continuum.md).

Each point has a [finite neighbourhood](locally-finite.md).
No countable selection from the cover by least neighbourhoods has
[full star](star-lindelof.md) or [dense union](weakly-lindelof.md).
Even taking the [closure of each selected set](almost-lindelof.md)
leaves some vertices uncovered.

The [triangle incidence space](../triangle-incidence/index.md)
illustrates the effect of using only singleton and two-element faces.
