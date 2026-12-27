---
name: Transversal fans
parameters: 'an alphabet $K$ and, at each level $n$, a family $\mathcal A_n$ of partial transversals of $K^{\mathbb N}$'
conditions:
  - id: full
    statement: '$K$ has at least two symbols and each pair of distinct tips shares a node'
    lean: 'Nontrivial K ∧ M.Full'
  - id: finite-rows
    statement: 'each node is incident with finitely many tips'
    lean: '(M.FiniteRows)'
    implies: [countable-rows, sharp]
    implies_proof: 'by first | exact h_finite_rows.countable | exact h_finite_rows.sharp'
  - id: countable-rows
    statement: 'each node is incident with at most countably many tips'
    lean: '(M.CountableRows)'
    implies: [thin]
    implies_proof: 'h_countable_rows.thin'
  - id: sharp
    statement: 'distinct nodes have only finitely many common tips'
    lean: '(M.Sharp)'
    implies: [thin]
    implies_proof: 'h_sharp.thin'
  - id: thin
    statement: 'distinct nodes have at most countably many common tips'
    lean: '(M.Thin)'
  - id: short
    statement: '$|K|\le\mathfrak c$ and either all nodes have countable incidence or distinct nodes have only finitely many common tips'
    lean: '#K ≤ 𝔠 ∧ M.ShortCodes'
  - id: captures-infinite
    statement: '$K$ is infinite and every infinite partial transversal is captured in an infinite set'
    lean: 'Infinite K ∧ M.CapturesInfinite'
  - id: captures-uncountable
    statement: '$K$ is uncountable and every uncountable partial transversal is captured in an uncountable set'
    lean: 'Uncountable K ∧ M.CapturesUncountable'
  - id: includes-countable
    statement: '$K$ is infinite and all countable partial transversals occur'
    lean: 'Infinite K ∧ M.IncludesCountable'
    implies: [captures-infinite]
    implies_proof: '⟨h_includes_countable.1, h_includes_countable.2.captures⟩'
  - id: binary
    statement: '$|K|=2$'
    lean: '#K = 2'
  - id: countable-alphabet
    statement: '$|K|=\aleph_0$'
    lean: '#K = ℵ₀'
  - id: first-alphabet
    statement: '$|K|=\aleph_1$'
    lean: '#K = ℵ₁'
  - id: continuum-alphabet
    statement: '$|K|=\mathfrak c$'
    lean: '#K = 𝔠'
lean:
  binders: '(K : Type) (M : TopologyByExample.TransversalFans.Data K)'
  space: TopologyByExample.TransversalFans.Data.Space M
  module: TopologyByExample.Spaces.TransversalFanExamples
forms:
  subject: a transversal fan
references:
  - source: qagt-v35n1-p1-tkachuk
    locator: 'Section 4, Theorem 4.14, Example 4.15 and Problem 10, p. 11, Theorem 4.27 and Problem 19, p. 15'
    note: 'The questions on strongly monotonically monolithic spaces and the connection with weakly uniform bases.'
  - source: balogh-et-al-2000-weakly-uniform
    locator: 'Section 4, pp. 14–17, especially Example 1'
    note: 'The construction here uses branches and partial transversals in place of the line and the families of almost disjoint sets in that example.'
---
## Definition

Fix an alphabet $K$. The *branches* are the sequences
$x\in K^{\mathbb N}$, indexed from zero. Two distinct branches
*split at level* $n$ if they agree before $n$ and differ at $n$.
A *partial transversal* at level $n$ is a set of branches whose
distinct members split at $n$. Thus a nonempty partial transversal
has a common prefix of length $n$ and at most one branch through
each immediate successor of that prefix.

For each $n$ choose a family $\mathcal A_n$ of partial transversals
at that level. The *transversal fan* has a tip $p_x$ for every branch
and an isolated node $(n,A)$ for each $A\in\mathcal A_n$. A tip
$p_x$ is *incident* with $(n,A)$ if $x\in A$. The basic
neighbourhoods at the tips are
$$
 U(x,k)=\{p_x\}\cup\{(n,A): n\ge k,\ x\in A\}.
$$
Together with the node singletons these form the *standard basis*.
Call the fan *full* if $|K|\ge 2$ and every two distinct tips share
a node.

A partial transversal $B$ at level $n$ is *captured* in an infinite
set if $B\cap A$ is infinite for some $A\in\mathcal A_n$. Capture
in an uncountable set has the analogous meaning. A *cutoff*
$f:K^{\mathbb N}\to\mathbb N$ retains the tips with $f(x)\le n$
at the node $(n,A)$, among those incident with it. Write
$$
 R_f(n,A)=\{x\in A:f(x)\le n\}.
$$

## Description

These are [scattered](values/scattered.md)
[Moore spaces](values/moore-space.md) with a
[coarser metric topology](values/submetrizable.md).
The sizes of the retained sets determine
[metacompactness](results/finite-cuts.md) and the existence of
[a point-countable basis](results/point-countable.md).
Their pairwise intersections determine the existence of
[a weakly uniform basis](results/pair-cuts.md).

The [maximal construction](../../theorems/transversal-fan-maximal.md)
with countable intersections gives
[a strongly monotonically monolithic space without a point-countable basis](../../spaces/transversal-fan-countable/index.md).
Under additional set-theoretic assumptions the
[thinned construction](../../spaces/transversal-fan-martin/index.md)
also has a weakly uniform basis. Taking
[all countable partial transversals](../../spaces/transversal-fan-all-countable/index.md)
gives a point-countable basis but imposes a restriction on
[separable extensions](results/embedding.md).
