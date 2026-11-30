# Parcel T-B: hyperconnected, ultraconnected, strongly connected

Brief for one agent. Size: **medium**. Depends on: F0. Parallel with the other T parcels.

Read: research note §1.11–1.13, §2.2 table "T-B", §2.5 (rows HC, UC, SC). The connectedness study's Lean
(`Theorems/Connectedness.lean`: `PathPreconnectedSpace`, `pathPreconnectedSpace_of_forall_specializes`,
`locallyConnectedSpace_of_preirreducibleSpace`) is reusable.

## Lean file

`lean/TopologyByExample/Wip/GridConnectedness.lean` (final: `Theorems/ConnectednessExtremes.lean`).

## To prove

Implications (all unbundled; check each on the empty and one-point spaces):
- indiscrete ⇒ hyperconnected (Mathlib instance: wrapper only);
- hyperconnected ⇒ strongly connected; ultraconnected ⇒ strongly connected; strongly connected ⇒
  connected (`PreconnectedSpace`); strongly connected ⇒ pseudocompact;
- hyperconnected ⇒ locally connected: reuse the existing lemma;
- hyperconnected ⇒ ED and ED ∧ connected ⇒ hyperconnected: Mathlib wrappers
  (`ExtremallyDisconnected.toPreirreducibleSpace`);
- hyperconnected ⇒ countable chain condition;
- hyperconnected ∧ has an isolated point ⇒ separable; ⇒ path connected (as `PathPreconnectedSpace`);
- hyperconnected ∧ regular ⇒ indiscrete; hyperconnected ∧ T₂ ⇒ subsingleton;
- ultraconnected ⇒ path connected; ⇒ normal; ⇒ limit point compact; ultraconnected ∧ R₀ ⇒ indiscrete;
- normal ∧ strongly connected ⇒ ultraconnected (Urysohn's lemma for `NormalSpace`, no T₁);
- strongly connected ∧ functionally Hausdorff ⇒ subsingleton; strongly connected ∧ completely regular ⇒
  indiscrete;
- connected ∧ countable ⇒ strongly connected (a countable connected subset of ℝ is a point);
- compact ∧ ultraconnected ⇒ sequentially compact (unique minimal nonempty closed set).

Optional (only if time; not needed by any cell): hyperconnected ∧ completely normal ⇒ locally path
connected.

Transfers (research §2.5): hyperconnected, ultraconnected, strongly connected over sum (result ⇒ each
argument; two nonempty arguments ⇒ not), product (iff, nonempty), countable power (iff); open
extension: always hyperconnected (**needed**), ultraconnected iff.

## Not yours

pseudocompact definitions and its other theorems (T-K), hyperconnected ∧ semiregular ⇒ indiscrete (T-S),
hyperconnected ∧ locally relatively compact ⇒ compact (T-K), countably paracompact ∧ hyperconnected ⇒
countably compact and paracompact ∧ ultraconnected ⇒ compact (T-P), indiscrete ⇒ ultraconnected (F0).

## Done when

As T-D: builds, no warnings, lint, no `sorry`, standard axioms; hand back the clause → declaration table.
