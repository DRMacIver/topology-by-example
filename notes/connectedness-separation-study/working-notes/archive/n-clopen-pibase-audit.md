# The full clopen algebra need not have a countable pi-base

Historical research record, preserved on 5 December 2026. Intermediate
claims and later corrections are retained; consult the [research account](../research-account.md)
for their current status. This archive is outside the published site.

The proposed universal assertion is false, including for totally disconnected
Polish spaces. Section 11 of the tracked separable-cut-algebra note already
contains an independently reviewed counterexample, with exactly the algebraic
definition at issue: a family of nonempty clopens such that every nonempty
clopen contains one of its members. It is not a claim about a clopen basis
for the topology.

The core argument needs fewer seed properties than the recorded construction.
The following abstract form makes its scope transparent.

## A seed criterion

Suppose Z is totally disconnected and Polish, F is a countably infinite
closed discrete subset meeting every nonempty clopen of Z, and r is a
nonisolated point of Z outside F. Then there is a totally disconnected Polish
space T whose full clopen algebra has no countable pi-base.

The audited Polish strip seed supplies these hypotheses: its boundary ports
are a countable closed discrete clopen transversal, and any suitable upper
fiber point outside the ports is nonisolated. No additional clopen-reflection
or compact-section theorem is needed for the criterion itself.

First choose a compatible complete metric on Z bounded by one, with every
two distinct points of F union {r} at distance one. The established
closed-discrete-port metric normalization supplies this. Index F as f_j.

Take seed copies Z_s indexed by finite sequences s of natural numbers, and
identify the root of Z_(s followed by j) with the port f_j in Z_s. Give the
result the ordinary shortest-chain tree metric, with no additional shortcuts
between unrelated glue points. Every piece remains isometric: an excursion
which leaves a piece must return through its same attachment in a tree, and
cannot shorten its internal metric. Distinct glue points are separated by
at least one, and each belongs to exactly two pieces.

This metric is complete. A sufficiently small Cauchy tail cannot traverse
two distinct glue points. It therefore either eventually lies in a single
complete piece, or converges to the one glue point through which it changes
pieces. It is separable because there are countably many separable pieces.
The piece cover is locally finite: away from the closed glue set a small
ball stays in one piece, and a sufficiently small ball at a glue point
meets only the two incident pieces.

For each piece, retract T onto that piece by collapsing every other branch
to its attachment point. The tree metric makes these retractions continuous
(indeed nonexpanding). The retractions separate every pair of distinct
points: a piece along their unique incidence path has different projections
of the two points. Since all target pieces are TD, T is TD.

## The algebraic diagonal

Every nonempty clopen H of T meets pieces at arbitrarily large depths. If
its restriction to a piece is nonempty, that restriction meets a child port
by the transversal property, and hence H meets the corresponding child.
Repeating gives arbitrarily deep pieces.

Let H_n be any proposed countable family of nonempty clopens. Choose a
piece at depth at least n+1 meeting H_n. Its restriction H is a nonempty
clopen of the seed. There is a nonempty clopen K contained in H and missing
the root r. If r is not in H, take K=H. Otherwise nonisolation of r makes H
nondegenerate, and total disconnectedness makes H disconnected; one side
of a nontrivial clopen partition of H misses r. Since H is clopen in the
piece, that side is clopen in the piece too.

Extend K to a global clopen G_n by assigning value one throughout each
descendant subtree attached at a child port lying in K, and zero elsewhere.
The coloring agrees at every glue point. Its restrictions to the pieces
are continuous, so the locally finite closed piece cover proves global
continuity. Put W_n=G_n intersect H_n. This is nonempty and clopen, and it
is supported entirely in the chosen piece and its descendants.

The distance from the global root to any point of a piece at depth d is
at least d: the unique route passes through d root-to-child transitions,
each of length one. Thus the W_n escape every bounded ball and are locally
finite. Their union is clopen and omits the global root. Its complement is
a nonempty clopen, but contains no H_n, since each H_n contains the nonempty
W_n. This defeats the proposed pi-base.

## Relation to the tracked example

The tracked section proves more: by keeping a separate boundary-port set
in every piece, it obtains a Polish dispersion-point space whose puncture
still has no countable algebraic clopen pi-base. That stronger construction
was rechecked, including the restriction that depth escape is used before
the final metric collapse. Its metric shortcuts after collapse do not
invalidate the argument, because the puncture is homeomorphic to the
pre-collapse punctured tree space.

Consequently failure of a countable algebraic clopen pi-base is not itself
an obstruction to being Polish, TD Polish, or a puncture of a Polish
dispersion-point space. The exact ultrafilter restoration configuration may
impose further restrictions, but the proposed universal pi-base lemma
cannot supply them. No literature lookup or Stone-space separability
argument was used in this check. These remain paper proofs, not additional
Lean-verified declarations.

This notebook was written by Codex (OpenAI's AI model), working under the
direction of David R. MacIver, who reviews it and is responsible for it.
