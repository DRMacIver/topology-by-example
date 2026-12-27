---
name: Trace extensions with escaping ultrafilters
parameters: 'an integer trace extension of $X$, almost disjoint sets $F_i\subseteq\mathbb N$ and ultrafilters $p_i$ on $X$'
conditions:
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
  - id: completely-regular
    statement: '$X$ is completely regular'
    lean: 'CompletelyRegularSpace X'
    implies: [regular]
  - id: zero
    statement: '$X$ is zero-dimensional'
    lean: 'ZeroDimensionalSpace X'
  - id: not-total
    statement: '$X$ is not totally disconnected'
    lean: '¬ TotallyDisconnectedSpace X'
  - id: first
    statement: '$X$ is first countable'
    lean: 'FirstCountableTopology X'
  - id: scattered
    statement: '$X$ is scattered'
    lean: 'TopologyByExample.ScatteredSpace X'
  - id: compact
    statement: '$X$ is compact'
    lean: 'CompactSpace X'
  - id: lindelof
    statement: '$X$ is Lindelöf'
    lean: 'LindelofSpace X'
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
  - id: noncompact
    statement: '$X$ is not countably compact'
    lean: '¬ CountablyCompactSpace X'
  - id: countably-paracompact
    statement: '$X$ is countably paracompact'
    lean: 'TopologyByExample.CountablyParacompactSpace X'
  - id: developable
    statement: '$X$ is developable'
    lean: 'TopologyByExample.Develop.Developable X'
    implies: [first]
    implies_proof: 'TopologyByExample.Develop.first'
  - id: complete
    statement: '$X$ admits a complete development'
    lean: '∃ G : ℕ → Set (Set X), TopologyByExample.EscapingTraces.IsCompleteDevelopment G'
    implies: [developable]
    implies_proof: 'TopologyByExample.EscapingTraces.complete_developable h_complete'
  - id: incomplete
    statement: '$X$ admits no complete development'
    lean: '¬ ∃ G : ℕ → Set (Set X), TopologyByExample.EscapingTraces.IsCompleteDevelopment G'
  - id: adapted
    statement: 'the extension is adapted'
    lean: 'M.Adapted'
  - id: real-size
    statement: '$|X|=\mathfrak c$'
    lean: '#X = 𝔠'
  - id: large-discrete
    statement: '$X$ has a closed discrete subspace of size at least $\mathfrak c$'
    lean: '∃ D : Set X, IsClosed D ∧ IsDiscrete D ∧ 𝔠 ≤ #D'
lean:
  binders: '(X : Type) [TopologicalSpace X] (M : TopologyByExample.EscapingTraces.Data X)'
  space: TopologyByExample.EscapingTraces.Data.Space M
  module: TopologyByExample.Spaces.EscapingTraceWitnesses
forms:
  subject: a trace extension with escaping ultrafilters
references:
  - source: bardyla-nyikos-zdomskyy-2025
    locator: 'Definition of $X(\mathcal R)$ and Propositions 4.10 and 4.11, pp. 9–10'
    note: 'The construction there uses sequences of clopen sets. Here the sequences consist of isolated integers, and ultrafilters on the original space govern their limits.'
---
## Definition

Start with an [integer trace extension](../moore-trace-extensions/index.md)
of a nonempty space $X$, with open base $\mathcal B$ and traces
$A_B\subseteq\mathbb N$ for $B\in\mathcal B$.
Take a family $(F_i)_{i\in I}$ of subsets of $\mathbb N$ and
ultrafilters $p_i$ on $X$ satisfying the following conditions.

* Distinct indices have $F_i\cap F_j$ finite.
* Every infinite $S\subseteq\mathbb N$ has $S\cap F_i$ infinite for some $i$.
* For every $i$ and $B\in\mathcal B$, all sufficiently large $n\in F_i$
  satisfy $n\in A_B$ if and only if $B\in p_i$.

An index $i$ *escapes* if $F_i$ is infinite and $p_i$ has no limit in $X$.
Adjoin a point $z_i$ for each such index. In the resulting space
$$
 Y=X\sqcup\mathbb N\sqcup\{z_i:i\text{ escapes}\}
$$
the integers are isolated. At $x\in X$ take the following basic neighbourhoods,
for $x\in B\in\mathcal B$ and $k\in\mathbb N$.
$$
 P(B,k)=B\cup\{n\in A_B:n\ge k\}\cup\{z_i:B\in p_i\}.
$$
At $z_i$ take the *tails* $T(i,k)=\{z_i\}\cup\{n\in F_i:n\ge k\}$.

An inclusion $C\subseteq B$ between basic opens gives
$P(C,m)\subseteq P(B,k)$ for large enough $m$, by almost inclusion
of the traces and upward closure of the ultrafilters.
Thus basic neighbourhoods of $x$ refine finite intersections.
If $z_i\in P(B,k)$, the last condition gives a tail inside $P(B,k)$.

Call the extension *adapted* if it preserves zero-dimensionality,
complete regularity and quasi-developability whenever they hold in $X$.
A *quasi-development* is a sequence of open families such that at each
point the nonempty stars form a neighbourhood base. The families need
not cover the space.

## Description

The [closed copy of $X$](results/embedding.md) lies in a
[separable](values/separable.md), [pseudocompact](values/pseudocompact.md)
space. Every [locally finite family of nonempty open sets](results/finite.md)
in $Y$ is finite.
For regular $X$, the extension is [developable](results/complete.md)
exactly when $X$ admits a complete development.

There are adapted choices for every nonempty separable space of
[weight below the splitting number](../../theorems/escaping-trace-small.md).
Under the continuum hypothesis the construction works for
[all nonempty spaces of weight at most the continuum](../../theorems/escaping-trace-ch.md).
