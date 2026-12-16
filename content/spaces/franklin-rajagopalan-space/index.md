---
name: Franklin–Rajagopalan space
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal TopologyByExample.FranklinRajagopalan.not_compactSpace"}
lean:
  type: TopologyByExample.FranklinRajagopalan
  module: TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Example 7.1, p. 133", note: "spaces built from towers, and their sequential compactness"}
  - {source: handbook-set-theoretic-topology, locator: "ch. 12 (Vaughan), Example 2.11, pp. 574–575", note: 'the Franklin–Rajagopalan space; first countable when $\mathfrak{t} = \omega_1$'}
forms:
  subject: the Franklin–Rajagopalan space
---
## Definition

Let $\tau$ be the least ordinal that indexes a
[tower](../../axioms/tower-number-aleph-one.md), so that $|\tau| = \mathfrak{t}$,
and fix a tower $(T_\alpha)_{\alpha < \tau}$. Thus each $T_\alpha$ is an infinite
subset of $\mathbb{N}$; for $\alpha < \beta < \tau$ we have
$T_\beta \subseteq^* T_\alpha$ and $T_\alpha \setminus T_\beta$ is infinite; and no
infinite subset of $\mathbb{N}$ is a pseudo-intersection of the family. Since
[the least ordinal that indexes a tower is the initial ordinal of the tower number](../../theorems/tower-length-initial-ordinal.md)
and [the tower number is uncountable](../../theorems/tower-number-uncountable.md),
$\tau = \omega_1$ if $\mathfrak{t} = \aleph_1$, and $\tau > \omega_1$ otherwise.

The ordinal $\tau$ has no greatest element: if $\mu$ were the greatest, $T_\mu$
would be an infinite pseudo-intersection of the family.

*The sets $C_\alpha$.* For $\alpha < \tau$ let
$$C_\alpha = \mathbb{N} \setminus T_{\alpha + 1},$$
and let $C_{-1} = \emptyset$, where $-1 < \alpha$ for every $\alpha < \tau$.
These sets have the following properties.

1. *Each $C_\alpha$, $\alpha < \tau$, is infinite*, since it contains the infinite
   set $T_\alpha \setminus T_{\alpha+1}$.
2. *If $\gamma \le \alpha$, then $C_\gamma \setminus C_\alpha$ is finite*, being
   empty for $\gamma = -1$ and equal to $T_{\alpha+1} \setminus T_{\gamma+1}$
   otherwise.
3. *If $\gamma < \alpha$, then $C_\alpha \setminus C_\gamma$ is infinite*, by 1 for
   $\gamma = -1$, and since it equals $T_{\gamma+1} \setminus T_{\alpha+1}$
   otherwise.
4. *Every infinite $S \subseteq \mathbb{N}$ has $S \cap C_\alpha$ infinite for some
   $\alpha < \tau$.* Otherwise $S \subseteq^* T_{\alpha+1}$ for every $\alpha$,
   and then also $S \subseteq^* T_\alpha$, since
   $S \setminus T_\alpha \subseteq (S \setminus T_{\alpha+1}) \cup (T_{\alpha+1} \setminus T_\alpha)$.
   So $S$ would be an infinite pseudo-intersection of the tower.

*The space.* The **Franklin–Rajagopalan space** $X$ is the disjoint union of
$\mathbb{N}$ and the set of ordinals $\alpha < \tau$, the latter called *indices*. For an index
$\alpha$, an element $\gamma \in \{-1\} \cup \tau$ with $\gamma < \alpha$ and a
finite $F \subseteq \mathbb{N}$, let
$$B(\gamma, \alpha, F) = \{\beta < \tau : \gamma < \beta \le \alpha\} \cup \big((C_\alpha \setminus C_\gamma) \setminus F\big),$$
and write $D_\alpha = B(-1, \alpha, \emptyset) = \{\beta : \beta \le \alpha\} \cup C_\alpha$.
These are the *basic sets*. A set $U \subseteq X$ is open if every index
$\alpha \in U$ has some basic set $B(\gamma, \alpha, F) \subseteq U$. In particular
every natural number is isolated.

This is a topology: unions of open sets are open, and so are finite
intersections. For the latter, let $U$ and $V$ be open and let $\alpha \in U \cap V$
be an index, with $B(\gamma_1, \alpha, F_1) \subseteq U$ and
$B(\gamma_2, \alpha, F_2) \subseteq V$. Let $\gamma$ be the larger and $\gamma'$
the smaller of $\gamma_1, \gamma_2$. Then
$B(\gamma, \alpha, F_1 \cup F_2 \cup (C_{\gamma'} \setminus C_\gamma)) \subseteq U \cap V$,
and $C_{\gamma'} \setminus C_\gamma$ is finite by 2. Each basic set
$B(\gamma, \alpha, F)$ is itself open: for an index $\beta$ in it,
$B(\gamma, \beta, F \cup (C_\beta \setminus C_\alpha)) \subseteq B(\gamma, \alpha, F)$,
and $C_\beta \setminus C_\alpha$ is finite by 2. Hence the basic sets
$B(\gamma, \alpha, F)$ form a neighbourhood base at the index $\alpha$.

## Description

The space is [Hausdorff](t2.md) and [separable](separable.md):
[the natural numbers form an open, dense, discrete subspace](results/naturals-open-dense-discrete.md).
Its [basic open sets are compact](results/basic-sets-compact-clopen.md), so it is
[weakly locally compact](weakly-locally-compact.md), indeed
[locally compact](results/locally-compact.md) and
[totally separated](totally-separated.md), and so zero-dimensional. It is
[sequentially compact](sequentially-compact.md), hence countably compact, since
[sequentially compact spaces are countably compact](../../theorems/sequentially-compact-implies-countably-compact.md),
but [not compact](compact.md): the indices form a
[closed copy of the ordinal $\tau$](results/indices-closed-copy-of-ordinal.md),
although [every countable set of indices has compact closure](results/countable-sets-of-indices-compact-closure.md).
So it is not Lindelöf, since
[countably compact Lindelöf spaces are compact](../../theorems/lindelof-countably-compact-implies-compact.md),
and therefore not σ-compact, since
[σ-compact spaces are Lindelöf](../../theorems/sigma-compact-implies-lindelof.md),
and not second countable, since
[second countable spaces are Lindelöf](../../theorems/second-countable-implies-lindelof.md).
It is not metrizable, since
[sequentially compact metrizable spaces are compact](../../theorems/metrizable-sequentially-compact-implies-compact.md).

Whether it is first countable is
[independent of ZFC](first-countable.md): it is first countable if
$\mathfrak{t} = \aleph_1$, and not otherwise. So if $\mathfrak{t} = \aleph_1$, in
particular under the [continuum hypothesis](../../axioms/ch.md), it is a
separable, first countable, countably compact Hausdorff space that is not compact.

The space is [normal](normal.md): of any two disjoint closed sets,
[one has bounded indices](results/disjoint-closed-sets-one-bounded.md) and is
therefore [compact](results/closed-sets-bounded-indices-compact.md). It is
[not perfectly normal](perfectly-normal.md). Whether it is completely normal is
[an open question](completely-normal.md): it is not when
$\mathfrak{c} < 2^{\mathfrak{t}}$, in particular under the continuum hypothesis.
