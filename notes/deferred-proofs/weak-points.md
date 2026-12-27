# Baker–Kunen weak P-points

The original target is TBE-OP-1739, Dow's Question 5, in the namespace
`OpenProblems.BetaNatAndUltrafilters`. The adapter
`OpenProblems.Solutions.tbeOp1739` in `OpenProblems/Resolved/WeakPPoints.lean` proves the exact
catalogue proposition `UniformOmega1HasWeakPAleph2Point` in ZFC.

The mathematical source is Joni Baker and Kenneth Kunen, *Limits in the
uniform ultrafilters*, Transactions of the American Mathematical Society
353 (2001), 4083–4093, [DOI](https://doi.org/10.1090/S0002-9947-01-02843-4).
I checked the [author's copy](https://people.math.wisc.edu/logic/kunen/unif.pdf),
especially Theorems 1.2, 4.5, 6.1 and Lemmas 2.5, 4.8, 4.9.

## Results

All theory files in `Theorems/WeakPPoints/` use the namespace
`TopologyByExample.WeakPPoints`. Only `OpenProblems/Resolved/WeakPPoints.lean` imports an open-problem
module. The endpoint `Both.lean` imports the entire theory. For every
infinite regular cardinal κ and every set X of size κ,
`exists_good_weak` yields a uniform κ⁺-good ultrafilter on X that is a
weak P-point of order κ⁺ among the uniform ultrafilters and of order κ
in the entire Stone–Čech compactification of discrete X. Here goodness
means arbitrary requirements indexed by finite subsets of a set of
size at most κ can be refined by finite intersections.
`Good.multiplicative` also gives a multiplicative refinement at the
empty set. The two weak P-point conclusions use distinct cardinal bounds.

The following intermediate results may be useful independently.

* `separate` separates two families of at most κ sets modulo sets
  of size below κ whenever each cross-intersection has size below κ.
* `realize` handles κ hereditary families of finite patterns on κ⁺
  labels. It gives κ witnesses per permitted pattern in its designated
  fiber and fewer than κ violations per pattern over *all* fibers.
* `independent_matrix` constructs up to 2^κ independent step families.
* `exists_hatPoint` handles an arbitrary function from finite sets
  of labels to finite sets of colours, with at most κ⁺ labels and κ
  colours. The finite-set requirements need no monotonicity assumption.
* `exact_refinement` removes all small errors from finite intersections
  indexed by κ, using the largest index of each test.
* `exists_weak_point` alone suffices for the catalogue statement.
  Applying it to the initial ordinal of cardinality ℵ₁ gives the adapter.

## Proof details

The hereditary-pattern construction uses one recursion on the labels.
For each finite word, compose injections onto graphs from an increasing
tower of κ⁺ functions modulo sets of size below κ. At a new label β use
separation to include the required nodes, to exclude the tails above
the β-th graph at earlier nodes and to exclude the intersections which
would realize forbidden patterns. The earlier tail exclusions make
the cross-intersections small. Reading the largest label gives a single
global bound on all violations of any one pattern.

Two finite tables turn this into 2^κ independent rows. Use maps to ℕ
to distinguish a finite set of prescribed rows and, independently, the
finite set of prescribed labels. The tables record the incidences and
the required colour sets on the resulting codes. Unpermitted finite
intersections in any fixed row are covered by the same global exceptional
set. This direct coding works at κ = ℵ₀ too.

Each stage of the filter construction attempts to adjoin a whole family
of requirements at once. Failure of independence supplies a finite
prescription to adjoin instead, precluding that family from any future
proper extension. Success uses a fresh row to give the refinement.
The requirements can therefore be visited once each, followed by an
arbitrary extending ultrafilter.

For the pair tests, each ordinal below κ⁺ enumerates its predecessors
by an initial ordinal of minimal cardinality. Thus below θ⁺ all
colours lie below θ, for every infinite θ ≤ κ. Induct on θ to exclude
families of size θ. Each member can contain at most θ of the θ⁺
assigned sets, as all colours within that fiber have to be bounded.
For simultaneous goodness add to each finite requirement the colours
from pulling back the labels along a fixed embedding of κ into κ⁺.

## Checks

The focused warning-as-error build of `Both` and the catalogue adapter succeeded.
The nine original statement checks for the promoted theory
passed against those compiled modules, including the exact proposition.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
