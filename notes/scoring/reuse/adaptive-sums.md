# Counting finite sums with different projections on different branches

A witness need only be distinguishable from the others. For example, consider
the three partial rows `100`, `?01` and `01?`, with each coordinate combined
by OR. Four distinguishable outputs are `100`, `101`, `01?` and `111`.
Separate them by the middle coordinate. In the first pair the last coordinate
distinguishes the two, and in the second pair the first coordinate does.
Requiring all three signs on every output loses the third witness.

## Obtaining summands

[The construction pass](../../../src/topology_by_example/sum_witnesses.py)
starts with verified nonempty inputs. It applies a countable power and forms
products with a bounded list of partners. On named spaces it also applies
open extension, closed extension and countable power in ordered pairs of
distinct operations. Each prefix is eligible as a summand. A final product
with the indiscrete pair is permitted after the first operation or after
a second operation that is an extension.

For instance, the open extension has a certified nonempty result. A SAT
solver can set this sign before receiving the particular input. Propagating
the input alone can therefore miss it. Query the consequences of nonemptiness
once per unary operator, combine them with the propagated signs, then close
the distinct results under the single-space implications before the next
operation. Check the hypothesis again at every step.

## Distinguishing outputs

[The counter](../../../src/topology_by_example/finite_sums.cpp) marks failure
of an AND property and success of an OR property. A summand can supply a
marked sign when its entry is 1. It is compatible with the requested zeros
when every entry in those positions is 0. A question mark can block a choice
of zero but cannot supply a one. For each chosen one select a compatible
supplier. Their finite sum certifies every chosen sign. Doubling a nonempty
sum gives a fixed-point-free homeomorphism. To obtain the opposite sign
for the homeomorphism fixed point property, choose one eligible marker
first. Add suppliers only for changes missing from it. These suppliers
must satisfy the restrictions in the [marker argument](../../../lean/TopologyByExample/Theorems/FiniteSumMarker.lean).

During a search, the following two cases permit us to ignore a coordinate
that has yet to be chosen.

1. No available summand supplies the coordinate. Every fully certified
   completion sets it to zero.
2. Every supplier of a required one has a one or a question mark in this
   coordinate. Every fully certified completion sets it to one.

In either case leave the coordinate undecided. This relaxes the remaining
requirements without identifying any two fully certified completions.
A previously chosen one still needs a supplier. At a genuine split, the
two children certify opposing signs, so their counts add. Independent
components of the requirements can be solved separately and their counts
multiplied. A choice of witnesses in one component imposes no restrictions
in the other. Only the path with no positive choices might lack a summand.
Discount one when there are no mandatory bits and no all-zero row.

Every fully certified output still determines its own leaf. Within the
restricted class for the [group refinement](../../../lean/TopologyByExample/Theorems/ProjectionGroups.lean),
replace such a leaf by all of its refined witnesses. The increment is the
difference of two **fixed-projection** counts. Subtracting two independently
chosen adaptive trees would have no such justification.

The choice of the next coordinate affects the bound. More information can
change this choice. In particular, the rows `0011`, `010?` and `100?`
give seven distinguishable sums. After resolving the middle row to
`0101`, the current branching rule finds only six. Previous projections
are tried again and the scoring ledger compares with the record low.

## Conditional counts

Keep every sum within a jointly certified set of assumptions. The first pool
uses CH, diamond and Vidnyánszky's induction principle. Only spaces whose
requirements follow from this context enter the pool. Its implication clauses
also strengthen facts on the unconditional inputs.

Under the failure of CH, use only unconditional summands of size at most
the continuum and require at least one uncountable summand. All these
outputs are uncountable and have size at most the continuum. Under CH such
a space has cardinality both ℵ₁ and continuum. When CH fails it cannot have
both cardinalities. The two classes therefore give disjoint sets of full
profiles. Before adding the counts the program checks that the contexts
are certified and that their implication clauses admit no shared complete
profile with these size restrictions. The test uses the full alphabet.
The unconditional count stays separate.

## Reproduction

Use the [snapshot instructions](../../../data/row-awards/README.md) with
Python 3.13, pyganak and `g++` with C++20 support. The native counter runs serially
by default. Set `TBE_SUM_JOBS` to run independent matrices in parallel
when memory permits. Each worker has a separate memo table. The portable
fallback counts fully certified outputs. Its bound may be weaker.

The [decision-tree tests](../../../tests/test_adaptive_sums.py) compare the
native counts on small inputs with exhaustive enumeration of both complete
outputs and optimal distinguishing trees. The [construction tests](../../../tests/test_sum_witnesses.py)
exercise nonemptiness, conditional restrictions and the disjointness test.

This note was written by Codex (OpenAI's AI model) working under the direction
of Deklan Webster.
