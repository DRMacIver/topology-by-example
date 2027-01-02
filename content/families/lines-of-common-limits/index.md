---
name: Lines of common limits
parameters: 'a space $X$ and a point $x\in X$'
conditions:
  - id: small
    statement: '$X$ is countable'
    lean: 'Countable X'
  - id: approached
    statement: 'some infinite subset of $X$ converges to $x$'
    lean: '∃ A : Set X, A.Infinite ∧ TopologyByExample.Alpha.Converges x A'
  - id: three
    statement: '$\alpha_3$ holds at $x$'
    lean: '(TopologyByExample.Alpha.Selects .three x)'
  - id: not-two
    statement: '$\alpha_2$ fails at $x$'
    lean: '¬TopologyByExample.Alpha.Selects .two x'
  - id: not-four
    statement: '$\alpha_4$ fails at $x$'
    lean: '¬TopologyByExample.Alpha.Selects .four x'
  - id: full
    statement: 'the full transversal dichotomy holds at $x$'
    lean: '(TopologyByExample.Alpha.FullAt x)'
  - id: not-full
    statement: 'the full transversal dichotomy fails at $x$'
    lean: '¬TopologyByExample.Alpha.FullAt x'
    implies: [approached]
    implies_proof: 'Classical.byContradiction (fun h => h_not_full (fun s hs => (h ⟨s 0, (hs 0).2.1, (hs 0).2.2⟩).elim))'
  - id: not-partial
    statement: 'the partial transversal dichotomy fails at $x$'
    lean: '¬TopologyByExample.Alpha.PartialAt x'
    implies: [approached]
    implies_proof: 'Classical.byContradiction (fun h => h_not_partial (fun s hs => (h ⟨s 0, (hs 0).2.1, (hs 0).2.2⟩).elim))'
lean:
  binders: '(X : Type) [TopologicalSpace X] (x : X)'
  space: TopologyByExample.Alpha.LimitLine x
  module: TopologyByExample.Theorems.Transversal.Symmetric.Profile
forms:
  subject: a line of common limits
---
## Definition

Fix $x\in X$ and let $\mathcal I_x$ consist of the sets $A\subseteq X$
converging to $x$, meaning that each neighbourhood of $x$ contains
all but finitely many points of $A$.

The underlying set of the **line of common limits** $L_x$ is the
disjoint union of an isolated copy of $X$ and a copy of $\mathbb R$.
A set $U$ is open
if its trace on $\mathbb R$ is open in the usual topology and, when
this trace is nonempty, $A\setminus U$ is finite for every
$A\in\mathcal I_x$. Thus each such $A$ converges to every point of
the real copy.

Finite intersections preserve the condition because unions of
finitely many finite remainders are finite. A union meeting
$\mathbb R$ has a member meeting $\mathbb R$, which suffices for
the condition on the union. Each usual open subset of $\mathbb R$
is the trace of an open set obtained by adjoining all of $X$.

## Description

A subset of the isolated copy converges to a real point precisely
when its counterpart in $X$ converges to $x$. The real line supplies enough
points to [present the topology by a symmetric distance](values/symmetrizable.md)
when $X$ is countable.

The [five $\alpha$-properties](../../theorems/alpha-line-of-limits.md)
of $L_x$ are precisely the ones holding at $x$. The same is true of
the [full](../../theorems/transversal-line-full.md) and
[partial](../../theorems/transversal-line-partial.md) transversal
dichotomies. A failure of either at $x$ supplies an infinite set
converging to $x$, by taking the first row of a witnessing family.

The [line of limits of a labelled family](../../spaces/labelled-limit-line/index.md)
is the line $L_0$ for the
[space of a labelled almost-disjoint family](../../spaces/labelled-almost-disjoint-space/index.md).
