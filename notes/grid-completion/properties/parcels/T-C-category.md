# Parcel T-C: completely metrizable, second category, Baire, isolated points

Brief for one agent. Size: **medium**. Depends on: F0. Parallel with the other T parcels.

Read: research note §1.17–1.19, §2.2 table "T-C", §2.5 (rows CM, 2C). Second category is
`¬ IsMeagre (Set.univ : Set X)` and is **false for the empty space**; read §1.18 on how the theory avoids
side conditions.

## Lean file

`lean/TopologyByExample/Wip/GridCategory.lean` (final: `Theorems/Category.lean`).

## To prove

Implications:
- completely metrizable ⇒ metrizable; ⇒ Baire (Mathlib instances: wrappers);
- discrete ⇒ completely metrizable (Mathlib `IsCompletelyMetrizableSpace.discrete`);
- metrizable ∧ weakly locally compact ⇒ completely metrizable (**real**: embed in the completion of a
  compatible metric; a locally compact dense subspace of a Hausdorff space is open; open subsets of a
  completely metrizable space are completely metrizable: Mathlib has the Gδ version,
  `MetricSpace/Polish.lean:305`);
- regular ∧ weakly locally compact ⇒ Baire (Mathlib instances: regular ⇒ R₁, WLC ∧ R₁ ⇒
  `LocallyCompactSpace`, `BaireSpace.of_t2Space_locallyCompactSpace`);
- countably compact ∧ regular ⇒ Baire (**real**; the book p. 25: a nested sequence of nonempty closed
  neighbourhoods inside the dense open sets, by regularity, meets by countable compactness);
- Baire ∧ ¬second category ⇒ subsingleton (the space is empty); and the conditional theorem Baire ∧
  nonempty ⇒ second category (condition `nonempty`);
- has an isolated point ⇒ second category; scattered ∧ no isolated point ⇒ subsingleton; countable ∧ T₁ ∧
  second category ⇒ has an isolated point.

General theorem (used by three grid cells): *if a topology τ is finer than a Baire topology σ and every
nonempty τ-open set contains a nonempty σ-open set, then (X, τ) is Baire* (a τ-nowhere-dense set is
σ-nowhere-dense). State it so that the Sorgenfrey line and plane (over `ℝ`, `ℝ × ℝ`) and the K-topology
can use it directly.

Transfers: completely metrizable over sum, product (nonempty), countable power: iff (Mathlib gives ⇐;
⇒ through closed embeddings; **countable power needed** for the Baire space). Second category: sum ⇔ one
summand; product ⇒ both factors; countable power ⇒ factor; open extension: always (the new point is
isolated: state it as "the open extension has an isolated point", **needed**).

## Not yours

scattered and its theorems (T-D), the secondary property definitions (F0).

## Done when

As T-D. Also report whether `Baire ∧ nonempty ⇒ second category` needs anything from the content's
condition machinery beyond `[Nonempty X]` as the condition binder.
