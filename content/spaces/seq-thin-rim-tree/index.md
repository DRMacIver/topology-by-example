---
name: 'Sequentially discrete thin rim tree'
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.SeqThinFamily.ThinBaire.Space
  module: TopologyByExample.Spaces.SeqThinFamily
forms:
  subject: 'the sequentially discrete thin rim tree'
---
## Definition

Start with the sequence-split modification $E$ of [complete Erdős space](../complete-erdos-space/index.md), which is a Baire, regular, Lindelöf, separable, totally disconnected, sequentially discrete space. Adjoin a countable closed discrete rim $R = \{r_n : n \in \mathbb{N}\}$ by enumerating the finitely supported points $f_n$ of complete Erdős space, choosing pairwise separated target norms $\rho_n \ge \|f_n\| + 2$, and declaring an open neighbourhood of $r_n$ to contain the complement of a closed tame union of $\ell^2$-balls approaching $f_n$ coordinatewise with norms approaching $\rho_n$ and summable radii; this yields a regular, Lindelöf, separable, totally disconnected, sequentially discrete space $B = E \cup R$ in which every nonempty clopen set meets $R$.

Form the sequentially discrete bridge tree over $B$ using the bridge $M$ built from the norm-preserving sequence-split modification of [Erdős space](../erdos-space/index.md) and a free ultrafilter on $\mathbb{N}$, and take the subspace $Y$ consisting of $B$ together with the union of the copies of $M$ attached along the countable parent family generated from $R$ and the global apexes.

## Description

The space $Y$ is [Hausdorff](t2.md), [regular](regular.md), [normal](normal.md), [paracompact](paracompact.md), [Lindelöf](lindelof.md), [separable](separable.md), [sequentially discrete](sequentially-discrete.md), [biconnected](biconnected.md), has a [countable dispersion set](has-countable-dispersion-set.md) and no [dispersion point](has-dispersion-point.md), is of [second category](second-category.md), [contains $\beta\mathbb{N}$](contains-beta-nat.md), and has [cardinality at most $2^{\mathfrak{c}}$](cardinality-at-most-2-to-c.md).
