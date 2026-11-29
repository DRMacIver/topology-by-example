---
name: Franklin–Rajagopalan space
aliases: []
construction: base
lean:
  type: TopologyByExample.FranklinRajagopalan
  module: TopologyByExample.Spaces.FranklinRajagopalan
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Example 7.1, p. 133", note: "spaces built from towers, and their sequential compactness"}
  - {source: handbook-set-theoretic-topology, locator: "ch. 12 (Vaughan), Example 2.11, pp. 574–575", note: "the Franklin–Rajagopalan space; first countable when 𝔱 = ω₁"}
forms:
  subject: the Franklin–Rajagopalan space
---
## Definition

A [tower](../../axioms/tower-number-aleph-one.md) is a family
$(T_\alpha)_{\alpha \in L}$ of infinite subsets of $\mathbb{N}$, indexed by a
well-ordered set, such that $T_\beta \setminus T_\alpha$ is finite and
$T_\alpha \setminus T_\beta$ is infinite whenever $\alpha < \beta$, and such that
no infinite $S \subseteq \mathbb{N}$ has $S \setminus T_\alpha$ finite for every
$\alpha$. Let $\tau$ be the least ordinal that indexes a tower, so that
$|\tau| = \mathfrak{t}$, the tower number, and fix a tower
$(T_\alpha)_{\alpha < \tau}$.

The ordinal $\tau$ has no greatest element: if $\mu$ were the greatest, $T_\mu$
would be an infinite set with $T_\mu \setminus T_\alpha$ finite for every
$\alpha$. For $\alpha < \tau$ let
$$C_\alpha = \mathbb{N} \setminus T_{\alpha + 1},$$
and let $C_{-1} = \emptyset$, with $-1 < \alpha$ for every $\alpha < \tau$. These
sets have the following properties.

1. *Each $C_\alpha$, $\alpha < \tau$, is infinite*, since it contains the infinite
   set $T_\alpha \setminus T_{\alpha+1}$.
2. *If $\gamma \le \alpha$, then $C_\gamma \setminus C_\alpha$ is finite*, being
   empty for $\gamma = -1$ and equal to $T_{\alpha+1} \setminus T_{\gamma+1}$
   otherwise.
3. *If $\gamma < \alpha$, then $C_\alpha \setminus C_\gamma$ is infinite*, by 1 for
   $\gamma = -1$, and since it equals $T_{\gamma+1} \setminus T_{\alpha+1}$
   otherwise.
4. *Every infinite $S \subseteq \mathbb{N}$ has $S \cap C_\alpha$ infinite for some
   $\alpha < \tau$.* Otherwise $S \setminus T_{\alpha+1}$ is finite for every
   $\alpha$, and then so is
   $S \setminus T_\alpha \subseteq (S \setminus T_{\alpha+1}) \cup (T_{\alpha+1} \setminus T_\alpha)$,
   contradicting the definition of a tower.

The **Franklin–Rajagopalan space** $X$ is the disjoint union of $\mathbb{N}$ and
the set of ordinals $\alpha < \tau$, called *indices*. For an index $\alpha$, a
$\gamma \in \{-1\} \cup \tau$ with $\gamma < \alpha$ and a finite $F \subseteq \mathbb{N}$,
let
$$B(\gamma, \alpha, F) = \{\beta < \tau : \gamma < \beta \le \alpha\} \cup \big((C_\alpha \setminus C_\gamma) \setminus F\big),$$
and write $D_\alpha = B(-1, \alpha, \emptyset) = \{\beta : \beta \le \alpha\} \cup C_\alpha$.
A set $U \subseteq X$ is open if every index $\alpha \in U$ has some
$B(\gamma, \alpha, F) \subseteq U$. So every point of $\mathbb{N}$ is isolated.

These sets form a topology: unions are clear, and
$B(\gamma_1, \alpha, F_1) \cap B(\gamma_2, \alpha, F_2)$ contains
$B(\gamma, \alpha, F_1 \cup F_2 \cup (C_{\gamma'} \setminus C_\gamma))$, where
$\gamma$ is the larger and $\gamma'$ the smaller of $\gamma_1, \gamma_2$, a finite
set by 2. Each $B(\gamma, \alpha, F)$ is open: for an index $\beta$ in it,
$B(\gamma, \beta, F \cup (C_\beta \setminus C_\alpha)) \subseteq B(\gamma, \alpha, F)$,
again a finite set by 2. Hence the sets $B(\gamma, \alpha, F)$ form a
neighbourhood base at $\alpha$.

Since [the least ordinal that indexes a tower is the initial ordinal of the tower number](../../theorems/tower-length-initial-ordinal.md),
$\tau = \omega_1$ when $\mathfrak{t} = \aleph_1$, and $\tau > \omega_1$ otherwise.

## Description

The space is [Hausdorff](t2.md) and [separable](separable.md):
[the natural numbers form an open, dense, discrete subspace](results/naturals-open-dense-discrete.md).
Its [basic open sets are compact](results/basic-sets-compact-clopen.md), so it is
[weakly locally compact](weakly-locally-compact.md), indeed
[locally compact](results/locally-compact.md) and
[totally separated](results/totally-separated.md). It is
[sequentially compact](sequentially-compact.md), hence countably compact, since
[sequentially compact spaces are countably compact](../../theorems/sequentially-compact-implies-countably-compact.md),
but [not compact](compact.md): the indices form a
[closed copy of the ordinal $\tau$](results/indices-closed-copy-of-ordinal.md),
although [every countable set of indices has compact closure](results/countable-sets-of-indices-compact-closure.md).
So it is not Lindelöf, since
[countably compact Lindelöf spaces are compact](../../theorems/lindelof-countably-compact-implies-compact.md),
and therefore neither σ-compact, second countable nor metrizable.

Whether it is first countable is
[independent of ZFC](first-countable.md): it is first countable if
$\mathfrak{t} = \aleph_1$, and not otherwise. So if $\mathfrak{t} = \aleph_1$, in
particular under the [continuum hypothesis](../../axioms/ch.md), it is a
separable, first countable, countably compact Hausdorff space that is not compact.
