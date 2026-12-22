---
name: Initial part of the Franklin–Rajagopalan space
aliases: ['first $\omega_1$ levels of the Franklin–Rajagopalan space']
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.FranklinRajagopalanInitial.natPoint 0⟩"}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.FranklinRajagopalanInitial.not_lindelofSpace)"}
lean:
  type: TopologyByExample.FranklinRajagopalanInitial
  module: TopologyByExample.Spaces.FranklinRajagopalanInitial
references:
  - {source: handbook-set-theoretic-topology, locator: "ch. 3 (van Douwen), Example 7.1, p. 133", note: "spaces built from towers"}
  - {source: nyikos-soukup-velickovic-1995, locator: "p. 11", note: 'locally compact Hausdorff spaces with a countable dense set of isolated points and remainder $\omega_1$, of which this space is one'}
forms:
  subject: the initial part of the Franklin–Rajagopalan space
---
## Definition

Let $X$ be the [Franklin–Rajagopalan space](../franklin-rajagopalan-space/index.md),
built from a tower $(T_\alpha)_{\alpha < \tau}$ indexed by the least possible
ordinal $\tau$, with the notation of its page: the sets $C_\alpha$, the basic sets
$B(\gamma, \alpha, F)$ and the sets $D_\alpha = B(-1, \alpha, \emptyset)$. Since
[the tower number is uncountable](../../theorems/tower-number-uncountable.md) and
[the least ordinal that indexes a tower is the initial ordinal of the tower number](../../theorems/tower-length-initial-ordinal.md),
$\tau \ge \omega_1$, so every countable ordinal is an index.

The **initial part** $X_1$ of the Franklin–Rajagopalan space is the subspace of $X$
consisting of the natural numbers and the countable indices $\alpha < \omega_1$.
[It is open in $X$](results/open-in-whole-space.md): a basic set $B(\gamma, \alpha, F)$
contains no index above $\alpha$. So for $\alpha < \omega_1$ the basic sets
$B(\gamma, \alpha, F)$ lie in $X_1$ and form a neighbourhood base at $\alpha$ in $X_1$,
and every natural number is isolated in $X_1$.

## Description

The space is [Hausdorff](t2.md), [separable](separable.md),
[first countable](first-countable.md) and
[weakly locally compact](weakly-locally-compact.md), and indeed
[zero-dimensional](zero-dimensional.md). Its indices form a
[closed copy of $\omega_1$](results/indices-closed-copy-of-omega-one.md), so it is
[not Lindelöf](lindelof.md) and [not perfectly normal](perfectly-normal.md). It is
[normal](normal.md): of two disjoint closed sets,
[one has bounded indices](results/disjoint-closed-sets-one-bounded.md).
All of this holds in ZFC. So the space is a separable, first countable, normal
Hausdorff space that is not Lindelöf.

The space [is the whole Franklin–Rajagopalan space exactly when $\mathfrak{t} = \aleph_1$](results/equals-whole-space-iff.md).
Whether it is [countably compact](countably-compact.md) and whether it is
[sequentially compact](sequentially-compact.md) are independent of ZFC: both hold
if $\mathfrak{t} = \aleph_1$, and both fail if $\mathfrak{t} > \aleph_1$, since then
[there is an infinite set of natural numbers that meets each $C_\alpha$, $\alpha < \omega_1$, in a finite set](results/pseudo-intersection.md),
and it is closed and discrete in $X_1$. In either case
[every countable set of indices has compact closure](results/countable-sets-of-indices-compact-closure.md).

Whether the space is [completely normal](completely-normal.md) is an open question.
It is not completely normal if $\mathfrak{c} < 2^{\aleph_1}$, in particular under the
[continuum hypothesis](../../axioms/ch.md), since
[complete normality forces $2^{\aleph_1} \le \mathfrak{c}$](results/complete-normality-bound.md).
