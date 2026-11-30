# Parcel T-D: discrete, scattered, extremally disconnected, totally path disconnected

Brief for one agent. Size: **medium**. Depends on: F0 (import
`TopologyByExample.Wip.GridProperties`). Runs in parallel with the other T parcels.

Read: `CLAUDE.md` (Lean), research note §1.3, §1.14–1.16, §2.2 table "T-D", §2.5 (rows Dis, TPD, ED,
Sc). Mathlib facts there were checked at the pin; re-check names as you use them.

## Lean file

`lean/TopologyByExample/Wip/GridDisconnectedness.lean` (final: `Theorems/Disconnectedness.lean`).

## To prove (all for arbitrary spaces, no hidden separation axiom)

Implications (content `kind: implication`; names in Mathlib style, e.g.
`ScatteredSpace.t0Space`):

- discrete ⇒ scattered; discrete ⇒ extremally disconnected;
- scattered ⇒ T₀; scattered ∧ T₁ ⇒ totally disconnected; finite ∧ T₀ ⇒ scattered;
- hereditarily Lindelöf ∧ scattered ⇒ countable (**real**: Cantor–Bendixson levels are discrete
  subspaces, hence countable in a hereditarily Lindelöf space, and there are countably many levels;
  Mathlib's `Topology/CantorBendixson.lean` may help);
- totally disconnected ⇒ totally path disconnected; TPD ⇒ T₁; TPD ∧ path connected ⇒ subsingleton;
  TPD ∧ locally path connected ⇒ discrete;
- countable ∧ T₁ ⇒ TPD: wrap `Joined.eq_of_countable` (`Theorems/SierpinskiContinuum.lean`);
- extremally disconnected ∧ T₂ ⇒ sequentially discrete (**real**, research §2.2); sequentially discrete ∧
  Fréchet–Urysohn ⇒ discrete; sequentially discrete ∧ sequentially compact ⇒ finite;
- wrappers for Mathlib: ED ∧ T₂ ⇒ totally separated (instance).

General theorem: the product of two scattered spaces is scattered (needed by the Franklin–Rajagopalan
plank, a base space).

Transfers (research §2.5), each as an `iff` or clause lemma in the shape of `Operators/Sum.lean`,
`Operators/Product.lean`, `Operators/CountablePower.lean`, `Operators/OnePoint*`,
`Operators/OpenExtension.lean` (read them):
- discrete: sum iff; product iff (nonempty); countable power ⇔ argument subsingleton;
- scattered: sum iff; product iff (nonempty); countable power ⇔ argument subsingleton; one-point
  compactification iff; open extension iff. **Needed** by grid cells: sum, product ⇒ factors, power,
  one-point compactification, open extension;
- TPD: sum, product (nonempty), power: iff;
- ED: sum iff (Mathlib Sigma instance for ⇐; ⇒ through open subspaces).

## Not yours (owned elsewhere; assume as hypotheses if you need them)

discrete ⇒ completely metrizable (T-C); ED ∧ connected ⇒ hyperconnected and hyperconnected ⇒ ED (T-B);
ED ∧ semiregular ⇒ zero-dimensional (T-S); scattered ∧ no isolated point ⇒ subsingleton (T-C).

## Done when

Builds alone with no warnings, linter clean, no `sorry`, standard axioms. Hand back a table: clause →
declaration name → statement (one line), for the content-records parcel.
