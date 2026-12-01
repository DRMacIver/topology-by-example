# T25: selective ultrafilters and the Mathias theorem

The selective partition and analytic partition obligations are proved. Together
with the canonical `UltrafilterCardinalities.cardinal_ultrafilter_nat`, credited
in the scope ledger, this discharges the mathematical content of T25. S32's
ZFC weak-P/non-P existence and T27's characterization remain separate work.

## Exact endpoints

| Module | Declaration and content |
| --- | --- |
| `B2SelectiveUltrafilters` | Distinct `IsSelective`, `HasDiagonalSelection` and `HasFiniteRamseyProperty` definitions; diagonal selection implies all finite partition properties, which imply function selectivity |
| `B2SelectiveDiagonal` | `IsSelective.pseudointersection`, `IsSelective.spaced`, `IsSelective.diagonalSelection`, `isSelective_iff_finiteRamsey` |
| `B2SpecialPoints` | Topological `IsPPoint` and `IsWeakPPoint`; `IsPPoint.isWeakPPoint`; generic puncture implications reserved for the S32 package |
| `B2SelectivePoints` | `IsSelective.isPPoint` and `IsSelective.isWeakPPoint` on the canonical nonprincipal-ultrafilter remainder |
| `B2MathiasCones` | Finite-stem fusion and cones of infinite subsets |
| `B2MathiasDecision` | Open pure decisions and the local finite-extension criterion |
| `B2MathiasSigma` | Completely Ramsey sigma-algebra and Ramsey-null sigma-ideal |
| `B2MathiasEnvelope` | Envelopes and the countable-tree argument |
| `B2MathiasAnalytic` | `Mathias.analytic_or_coanalytic_homogeneous`, the full required theorem |

The finite and selective-point declarations are in
`TopologyByExample.UltrafilterProperties`. General point declarations are in
`TopologyByExample.SpecialPoints`; analytic declarations are in
`TopologyByExample.Mathias`.

The Mathias endpoint assumes function selectivity, explicitly assumes
`(U : Filter ℕ) ≤ cofinite`, and takes `AnalyticSet D ∨ AnalyticSet Dᶜ` on
`Mathias.InfiniteSubset`. This type is the subtype of the Boolean Cantor product
whose true coordinates form an infinite set, with the inherited product
topology. The conclusion gives a member of the same ultrafilter homogeneous
for every infinite subset of that member. It does not assume CH, a forcing
axiom, or a stronger replacement for selectivity. It does not claim that
selective ultrafilters exist in ZFC.

## Sources and proof design

The final Blass–Rupprecht manuscript's Definition 27 and Theorem 28 supply the
finite partition correspondence; its Theorem 29 is matched by the analytic
endpoint. Definition 30's P-point discussion is kept distinct from selectivity
and from the topological weak-P definition. Earlier workshop notes have
different numbering and were not substituted.

The checked primary source is Mathias, *Happy Families*, Theorem 0.13 and
section 1, pp. 65–72. The implementation follows pure decisions and the Ramsey
sigma-algebra/null ideal, then uses measurable envelopes and continuous images
of Baire-space cylinders for the analytic step. This supplies the full
analytic result without a forcing framework or an unproved transfinite-sieve
lemma. Coanalytic families follow by exchanging the two colours.

`references.yaml` supplies the two proposed bibliography records, with public
source URLs and checked metadata. No source extraction layer changes are
needed. Four theorem records are staged under `theorems/`; their mathematical
exposition awaits independent review. The weak-P puncture lemmas currently in
the shared point module are fully proved but do not assert the point existence
required for S32, and no punctured example is staged as settled yet.

## Checks and promotion

All nine handwritten modules built with `--wfail`. All nine passed targeted
lint: the first two in the first lint invocation, and the remaining seven in
the second after removing an unnecessary Hausdorff assumption from the generic
weak-P puncture lemma. No lint suppression was used.

The real scratch generator passed on the current canonical content plus the
four staged theorem records and two bibliography records in 5.058 seconds.
The generated module also compiled successfully, taking 16 seconds for the
generated endpoint itself. No canonical generated file was edited. The
coordinator owns module moves, import rewrites, bibliography,
theorem promotion, root imports and the scope ledger.

Suggested canonical locations are `Theorems/SelectiveUltrafilters`,
`Theorems/SelectiveDiagonal`, `Theorems/SpecialPoints`,
`Theorems/SelectivePoints`, and `Theorems/Mathias{Cones,Decision,Sigma,Envelope,Analytic}`.
The module split records substantial proof interfaces, not separate test or
integration batches.

This note was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
