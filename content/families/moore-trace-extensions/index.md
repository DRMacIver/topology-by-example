---
name: Integer trace extensions
parameters: 'a space $X$, an open base $\mathcal B$ and traces $A_B\subseteq\mathbb N$ for $B\in\mathcal B$'
conditions:
  - id: inhabited
    statement: '$X$ is nonempty'
    lean: 'Nonempty X'
  - id: hausdorff
    statement: '$X$ is Hausdorff'
    lean: 'T2Space X'
    implies: [t1]
  - id: t1
    statement: '$X$ is $T_1$'
    lean: 'T1Space X'
  - id: regular
    statement: '$X$ is regular'
    lean: 'RegularSpace X'
  - id: second
    statement: '$X$ is second countable'
    lean: 'SecondCountableTopology X'
    implies: [first]
  - id: first
    statement: '$X$ is first countable'
    lean: 'FirstCountableTopology X'
  - id: not-first
    statement: '$X$ is not first countable'
    lean: '¬ FirstCountableTopology X'
  - id: not-second
    statement: '$X$ is not second countable'
    lean: '¬ SecondCountableTopology X'
  - id: discrete-core
    statement: '$X$ is discrete'
    lean: 'DiscreteTopology X'
  - id: compact
    statement: '$X$ is compact'
    lean: 'CompactSpace X'
    implies: [sigma]
  - id: sigma
    statement: '$X$ is $\sigma$-compact'
    lean: 'SigmaCompactSpace X'
    implies: [lindelof]
  - id: lindelof
    statement: '$X$ is Lindelöf'
    lean: 'LindelofSpace X'
  - id: non-lindelof
    statement: '$X$ is not Lindelöf'
    lean: '¬ LindelofSpace X'
  - id: local
    statement: '$X$ is locally compact'
    lean: 'LocallyCompactSpace X'
    implies: [weak-local]
  - id: weak-local
    statement: '$X$ is weakly locally compact'
    lean: 'WeaklyLocallyCompactSpace X'
  - id: nonlocal
    statement: '$X$ is not weakly locally compact'
    lean: '¬ WeaklyLocallyCompactSpace X'
  - id: connected
    statement: '$X$ is connected and has at least two points'
    lean: 'Nontrivial X ∧ PreconnectedSpace X'
  - id: scattered
    statement: '$X$ is scattered'
    lean: 'TopologyByExample.ScatteredSpace X'
  - id: gdelta
    statement: 'every closed set in $X$ is a $G_\delta$'
    lean: 'TopologyByExample.GDeltaSpace X'
  - id: non-submetrizable
    statement: '$X$ is not submetrizable'
    lean: '¬ TopologyByExample.SubmetrizableSpace X'
  - id: moore
    statement: '$X$ is a Moore space'
    lean: 'TopologyByExample.Develop.Moore X'
    implies: [developable]
    implies_proof: 'h_moore.out.2'
  - id: developable
    statement: '$X$ is developable'
    lean: 'TopologyByExample.Develop.Developable X'
    implies: [first]
    implies_proof: 'TopologyByExample.Develop.first'
  - id: clopen-base
    statement: 'the clopen members of $\mathcal B$ form a base'
    lean: '(TopologicalSpace.IsTopologicalBasis {U ∈ M.base | IsClosed U})'
  - id: nested
    statement: 'each $x\in B\in\mathcal B$ has a nested family of basic neighbourhoods inside $B$'
    lean: '(M.Nested TopologyByExample.MooreTraces.Cuts)'
  - id: patterns
    statement: 'the traces represent every finite membership pattern'
    lean: '(TopologyByExample.MooreTraces.Represents (fun i : M.base ↦ i.val) M.trace Set.univ)'
  - id: weight
    statement: '$X$ has weight at most $\mathfrak c$'
    lean: 'TopologyByExample.WeightAtMostContinuum X'
  - id: first-size
    statement: '$|X|=\aleph_1$'
    lean: '#X = ℵ₁'
  - id: real-size
    statement: '$|X|=\mathfrak c$'
    lean: '#X = 𝔠'
  - id: uncountable-discrete
    statement: '$X$ has an uncountable closed discrete subspace'
    lean: '∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ ℵ₁ ≤ #D'
    implies: [non-lindelof]
    implies_proof: 'TopologyByExample.MooreTraces.not_lindelof_large h_uncountable_discrete'
  - id: large-discrete
    statement: '$X$ has a closed discrete subspace of size at least $\mathfrak c$'
    lean: '∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D'
    implies: [uncountable-discrete]
    implies_proof: 'TopologyByExample.MooreTraces.uncountable_closed_discrete h_large_discrete'
lean:
  binders: '(X : Type) [TopologicalSpace X] (M : TopologyByExample.MooreTraces.Data X)'
  space: TopologyByExample.MooreTraces.Data.Space M
  module: TopologyByExample.Spaces.MooreTraceWitnesses
forms:
  subject: an integer trace extension
references:
  - source: van-douwen-przymusinski-1980-separable
    locator: 'Definition of $D(\kappa)$, pp. 147–148, and Construction 4.1, pp. 153–154'
    note: 'The traces here use the finite cover and disjointness conditions of that construction.'
---
## Definition

Let $\mathcal B$ be a base of open sets in a space $X$.
Assign a set $A_B\subseteq\mathbb N$ to each $B\in\mathcal B$.
Write $P\subseteq^* Q$ if $P\setminus Q$ is finite.
The *traces* $A_B$ must satisfy three conditions.

* If $B$ is nonempty, then $A_B$ is infinite.
* If $B,C$ are disjoint, then $A_B\cap A_C$ is finite.
* If $B\subseteq\bigcup\mathcal F$ for some finite
  $\mathcal F\subseteq\mathcal B$, then
  $A_B\subseteq^*\bigcup_{C\in\mathcal F}A_C$.

Form $Y=X\sqcup\mathbb N$, keeping the two sets disjoint.
Make each integer isolated. For $B\in\mathcal B$ and $k\in\mathbb N$ put
$$
 B^k=B\cup\{n\in A_B:n\ge k\}.
$$
At $x\in X$ take all $B^k$ with $x\in B$ as basic neighbourhoods.
For $x\in B\cap C$ choose $D\in\mathcal B$ with
$x\in D\subseteq B\cap C$. The last trace condition gives
$A_D\subseteq^*A_B$ and $A_D\subseteq^*A_C$, so a sufficiently
late cutoff gives $D^m\subseteq B^k\cap C^\ell$.

The traces *represent finite membership patterns* if, for every
finite subfamily of $\mathcal B$, the patterns of membership and
nonmembership that occur at points of $X$ are precisely those
occurring at infinitely many integers in the corresponding traces.

A *nested family* at $x$ inside $B$ consists of $V_q\in\mathcal B$
for rational $1/2<q<1$ with $x\in V_q\subseteq B$ and
$\overline{V_r}\subseteq V_s$ whenever $r<s$.

## Description

The [isolated integers](results/isolated.md) are [dense](values/separable.md)
and $X$ [embeds as their closed complement](results/embedding.md).
Even an uncountable discrete space can therefore occur as a closed
subspace of a [separable Moore space](../../spaces/moore-trace-discrete/index.md).
[Compactness](results/compactness.md) has one extra requirement on
the traces beyond compactness of $X$.

Every nonempty space of weight at most $\aleph_1$ admits
[a choice of traces](../../theorems/moore-trace-simultaneous.md)
that preserves complete regularity, zero-dimensionality and
quasi-developability whenever they hold.
[Developability](results/development.md) is preserved for every
choice of traces.
