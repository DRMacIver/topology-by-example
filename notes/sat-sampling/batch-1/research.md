# Random-row sampling: batch 1 (formalising rounds 1 and 2)

## What this is

Two rounds of an experiment (14 December 2026): sample random rows of the property theory with a SAT
sampler, list each row's minimal unwitnessed combinations, and give the ones the data suggests are
impossible to solvers, each result then checked by an independent referee. Method and tooling:
`docs/agents/tools.md` ("Random-row sampling") once the tooling parcel lands; until then
`work/sat-sampling/`.

- `../results/<cluster>.md`: the solver's informal proofs and constructions; `<cluster>.check.md`: the
  referee's report, which wins where the two differ (repairs are in the check file).
- `../ledger.jsonl`, `../LEDGER.md`: every checked claim (93 forbidden combinations, 113 witness
  spaces, 52 combinations left open or independent of ZFC).

Status of every claim here: **informal proof, independently checked once, not in Lean**. Treat each
as *expected*: a worker proves it against our Lean definitions and reports any that is false.

## Goal of the batch

Formalise in Lean and integrate into `content/`:

1. the theorems (implications between properties), one record each;
2. missing values on recorded spaces;
3. transfer theorems for the operators that produced witnesses mechanically (product with an
   indiscrete or discrete or countable factor, closed and open extension, sum, wedge with the
   Sierpiński space, one-point compactification), so that the construction closure derives those
   witnesses with no new space record;
4. the genuinely new spaces, each with the values proved for it (partial profiles are fine).

Nothing is promoted as an open problem in this batch.

## Parcels

One parcel per results file for its theorems and its values on recorded spaces (`T-<cluster>`), one
parcel per new construction (`S-<name>`), one for operator transfers (`X-transfers`), one for the
tooling (`Z-tooling`). `triage.md` (produced first) lists, per ledger entry, the recorded space or
operator expression it is, and which of its values our theorems do not yet derive.

Owners of shared results (one owner each; others cite):

| Result | Owner |
|---|---|
| semimetrizable ⇒ semi-stratifiable ⇒ subparacompact; + collectionwise normal ⇒ paracompact; + normal ⇒ perfectly normal | T-D |
| paracompact / fully T4 ⇒ Dieudonné complete | T-C |
| quasi-sober ⇒ (T0 quotient sober) lemmas; quasi-sober core-compact ⇒ locally compact; ⇒ Baire; ⇒ well-filtered | T-B |
| C-space / Scott space structure (sum of order components) | T-F |
| locally relatively compact + Lindelöf ⇒ hemicompact, strongly paracompact | T-J |
| k2-Hausdorff lemmas (compact Hausdorff neighbourhoods; one-point compactification) | T-L (compactification), T-F (neighbourhoods) |
| Kolmogorov-quotient transfer lemmas used by several parcels | whoever needs one first reports it; coordinator assigns |

## Risks

- Several theorems are classical and long (Telgársky, Galvin, Chaber, Bing's σ-discrete base): a
  worker formalises what a parcel-sized effort allows and hands back the rest as unfinished Wip.
- Homotopy and homology witnesses (RP^∞, the punctured Poincaré sphere, Moore spaces, McCord's
  model) may be out of reach of the library's present algebraic topology; they are attempted last.
- Statements were proved against the property pages, not the Lean types. A mismatch is reported,
  never forced.

This note was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
