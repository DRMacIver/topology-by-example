# S26: deleted ordinal square

The S26 mathematical package is complete and staged for independent review.
The remaining B2 requirements T25, S32 and T27 are separate and are not claimed
by this handback.

## Exact source correspondence

Gillman–Jerison, Problem 8L, p. 128, specifies the square of the closed first
uncountable ordinal with its top corner deleted. The staged carrier is exactly
that subspace. It is not the Alexandroff plank, which has a different ambient
product and a topology refined at one point. No source-layer cross-id or
correction is proposed.

The source's countable compactness and pseudocompactness follow from the stronger
proved ω-boundedness. Nonnormality is proved by the closed diagonal and top edge:
a continuous real separator would contradict eventual constancy near the deleted
corner. The top and right edges do not provide this obstruction. The existing
deleted-product theorem requiring a sequentially approachable endpoint is not
used at the uncountable ordinal endpoint.

The compactification claim is the full Stone–Čech claim, not merely a compact
embedding. Every continuous map into a compact Hausdorff space extends over the
corner, and the canonical uniqueness interface produces the unique homeomorphism
preserving the original inclusion.

## Files and declarations

All declarations are in `TopologyByExample.DeletedOrdinalSquare`, except the
carrier abbreviation `TopologyByExample.DeletedOrdinalSquare` itself.

| Wip module | Main declarations |
| --- | --- |
| `B2DeletedOrdinalSquare` | `omegaBounded`, countably compact and locally compact instances, `pseudocompactSpace`, `not_compactSpace` |
| `B2DeletedOrdinalFunctions` | `exists_forall_tail_eq`, `not_normalSpace` |
| `B2DeletedOrdinalCompactification` | `exists_tendsto_corner`, `exists_continuous_extension`, `existsUnique_homeomorph_stoneCech` |
| `B2DeletedOrdinalProperties` | sequential compactness, `scatteredSpace`, `not_firstCountableTopology`, `not_countableChainCondition`, `cardinality` and the CH/¬CH wrappers |

The intended canonical names remove the `B2` prefix and place the four modules
under `Spaces/`. The coordinator owns these moves, their imports, the root
imports, the space promotion and the S26 scope-ledger entry.

The space has all 57 main properties settled. The minimal staged assertions are
ω-bounded, sequentially compact, locally compact, Hausdorff, scattered and
zero-dimensional; not normal, not first countable and not ccc; cardinality at
most $2^{\mathfrak c}$; and the two conditional cardinality comparisons. Its
cardinality is exactly $\aleph_1$, so equality to $\mathfrak c$ holds under CH
and strict inequality under ¬CH. The deduction engine supplies the remaining
main values and 20 secondary values. There are no unresolved main properties.

## Validation and review boundaries

Each of the four handwritten modules built with `--wfail`. The staged-space
check reported ready to promote, and the targeted remaining-properties command
reported 57 of 57. The real generator ran on a scratch content copy containing
this space, taking 20.040 seconds; its generated Lean check compiled successfully.
The scratch adaptation bypassed only the expected canonical-module placement
check for the exact owned Wip endpoint, which was separately checked to exist.
No generated canonical file was edited. Targeted lint passed for all four
handwritten modules. Input fingerprints and full command logs are retained in
the ignored execution notebook.

The staged prose is ready for the independent mathematical reading required by
the working method. The proof-bearing pages are the property pages and three
results pages: exact cardinality, metric tail constancy, and the full Stone–Čech
compactification. The compactification exposition links the existing ordinal
extension theorem and canonical Stone–Čech uniqueness theorem.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
