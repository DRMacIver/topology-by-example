# Parcel E: the three simple new spaces

Working notes by an AI agent (Claude), 2026-11-30, for the connectedness study. Lean is in
`lean/TopologyByExample/Wip/{UnitInterval,CofiniteReal,TwoLimitSequence}.lean` (modules
`TopologyByExample.Wip.*`); each builds with no warnings, `lake exe runLinter` passes, no `sorry`,
standard axioms only (`propext`, `Classical.choice`, `Quot.sound`). Nothing outside these files and
this note was changed; nothing committed.

Property abbreviations as in `../research.md`. The 26-row is given in two parts: the new seven
(C PC LC LPC TD TS ZD) and the existing nineteen. "Asserted" = proved directly in Lean (the
declaration to name in the space's value file); everything else follows from existing content
implications (`content/theorems/`) or from the study's basis (research note §2.2). **All three rows in
`new-spaces.csv` are confirmed; no corrections.**

Path connectedness is stated as `∀ x y, Joined x y` (decision D3), as `joined` lemmas
`theorem joined (x y : X) : Joined x y`.

## 1. The unit interval `[0, 1]`

- **Lean type:** Mathlib's `unitInterval` (notation `I`, subtype of `ℝ`). Namespace
  `TopologyByExample.UnitInterval`.
- **Row:** C PC LC LPC TD TS ZD = `1111000`; all nineteen existing properties true.
- **Asserted (direct):**
  - compact: `UnitInterval.compactSpace` (Mathlib instance)
  - metrizable: `UnitInterval.metrizableSpace` (instance)
  - path connected: `UnitInterval.joined` (via `UnitInterval.pathConnectedSpace`, convexity)
  - locally path connected: `UnitInterval.locallyPathConnectedSpace` (`Convex.locallyPathConnectedSpace`)
  - not totally disconnected: `UnitInterval.not_totallyDisconnectedSpace` (connected, nontrivial)
  - optional extra facts: `UnitInterval.preconnectedSpace`, `UnitInterval.connectedSpace`,
    `UnitInterval.infinite` (secondary `finite` false; an alternative route to ¬TD by
    C ∧ TD ⇒ discrete, discrete ∧ compact ⇒ finite), `UnitInterval.mk_eq_continuum`.
- **Derived:**
  - C ⇐ PC; LC ⇐ LPC; ¬TS ⇐ ¬TD (TS ⇒ TD); ¬ZD ⇐ (ZD ∧ T₀ ⇒ TS) with T₀.
  - From compact: countably compact, σ-compact, Lindelöf, weakly locally compact.
  - From metrizable: first countable, perfectly normal ⇒ completely normal ⇒ normal; regular; T₂ ⇒
    T₁ ⇒ T₀; R₀ (regular ⇒ R₀); completely regular (normal ∧ R₀); Urysohn (T₀ ∧ regular).
  - Separable: Lindelöf ∧ metrizable ⇒ separable; second countable: separable ∧ metrizable.
  - Sequentially compact: first countable ⇒ Fréchet–Urysohn ⇒ sequential; sequential ∧ countably
    compact ⇒ sequentially compact.
- **Results:** `UnitInterval.exists_isFixedPt`: every continuous self-map has a fixed point (from
  Mathlib's `exists_mem_Icc_isFixedPt`). Cardinality `𝔠`.

## 2. The cofinite topology on `ℝ` (book Example 19)

- **Lean type:** `CofiniteTopology ℝ` (Mathlib; note it is `WithTopology ℝ .cofinite`, a *structure*
  wrapper, not a reducible synonym: transfer facts with `CofiniteTopology.of`). Namespace
  `TopologyByExample.CofiniteReal`; general lemmas in `TopologyByExample.CofiniteTopology`.
- **Row:** C PC LC LPC TD TS ZD = `1111000`; compact 1, CN 0, CR 0, cc 1, FC 0, Lin 1, met 0,
  nor 0, PN 0, reg 0, SC 0, sep 1, sc 1, σ-c 1, T₀ 1, T₁ 1, T₂ 0, Ury 0, WLC 1 (as in the CSV).
- **Asserted (direct):**
  - T₁: `CofiniteReal.t1Space` (instance)
  - compact: `CofiniteReal.compactSpace` (instance, Noetherian)
  - not Hausdorff: `CofiniteReal.not_t2Space`
  - not first countable: `CofiniteReal.not_firstCountableTopology` (ℝ uncountable: the finite
    complements of countably many neighbourhoods of `x` cannot cover `ℝ ∖ {x}`)
  - separable: `CofiniteReal.separableSpace` (every infinite set is dense)
  - sequentially compact: `CofiniteReal.seqCompactSpace` — must be asserted: it is *not* first
    countable, so the cofinite-ℕ route (FC ⇒ FU ⇒ sequential, ∧ cc) does not apply. (The space is in
    fact sequential, but `sequential` is secondary and it is simpler to assert sc.)
  - path connected: `CofiniteReal.joined`
  - locally path connected: `CofiniteReal.locallyPathConnectedSpace`
  - optional: `CofiniteReal.preconnectedSpace` (instance; also derived from PC).
- **Derived:**
  - C ⇐ PC; LC ⇐ LPC.
  - ¬TD: C ∧ TD ⇒ discrete ⇒ metrizable ⇒ T₂, contradiction with ¬T₂. ¬TS (TS ⇒ T₂ or ⇒ TD);
    ¬ZD (ZD ∧ T₀ ⇒ TS).
  - From compact: cc, σ-c, Lindelöf, WLC. From T₁: T₀, R₀.
  - ¬Urysohn (⇒ T₂); ¬regular (T₀ ∧ regular ⇒ Urysohn); ¬CR (⇒ regular); ¬normal (normal ∧ R₀ ⇒ CR);
    ¬CN, ¬PN (⇒ normal); ¬metrizable (⇒ T₂ or ⇒ FC); ¬SC (⇒ FC).
- **Local path connectedness made precise:** every nonempty set with finite complement (that is,
  every nonempty open set) is path connected, so the open neighbourhoods of a point are a base of path
  connected neighbourhoods. A path from `x` to `y ≠ x` inside a cofinite set `U` is any injection
  `[0,1] → U` sending `0 ↦ x`, `1 ↦ y`; one exists because `U ∖ {x, y}` has cardinality `𝔠 = #[0,1]`.
  Every injection from a T₁ space into a cofinite topology is continuous (preimages of finite sets are
  finite, hence closed).
- **Results:** `CofiniteReal.continuous_of_injective` (every injective map from a T₁ space, such as
  an interval, is continuous), `CofiniteReal.nonempty_inter` (two nonempty open sets meet).
  Contrast with cofinite ℕ: connected, not path connected (needs Sierpiński's theorem; parcel J).
- **General lemmas proved here** (namespace `TopologyByExample.CofiniteTopology`, any type `X`; to be
  deduplicated with `Spaces/CofiniteNat.lean`, which has ℕ-specific versions of `dense_of_infinite`,
  `nonempty_inter`, `not_t2Space`; a home such as `Theorems/Cofinite.lean` would suit):
  - `continuous_of_isClosed_preimage_singleton`, `continuous_of_injective`;
  - `joinedIn_of_finite_compl`, `isPathConnected_of_finite_compl`, `joined`,
    `locallyPathConnectedSpace` (each with hypothesis `𝔠 ≤ #X`);
  - `tendsto_of_finite_preimage_singleton` (a sequence with finite fibres converges to every point;
    generalises `CofiniteNat.tendsto_of_injective`), `seqCompactSpace` (any `X`);
  - `dense_of_infinite`, `separableSpace`, `nonempty_inter`, `not_t2Space` (`[Infinite X]`);
  - `not_firstCountableTopology` (`[Uncountable X]`).

## 3. The convergent sequence with two limits

- **Lean type:** `TopologyByExample.TwoLimitSequence`, an inductive type with points `nat n`
  (`n : ℕ`) and `lim i` (`i : Bool`), defined directly (Mathlib has no ready-made type; this is
  simplest). A set `U` is open iff `lim i ∈ U` implies `nat n ∈ U` for all large `n`. Basic
  neighbourhoods: `limNhd i N = {lim i} ∪ {nat n | n ≥ N}`; each `nat n` isolated.
- **Row:** C PC LC LPC TD TS ZD = `0000100`; compact 1, CN 0, CR 0, cc 1, FC 1, Lin 1, met 0, nor 0,
  PN 0, reg 0, SC 1, sep 1, sc 1, σ-c 1, T₀ 1, T₁ 1, T₂ 0, Ury 0, WLC 1 (as in the CSV; same
  nineteen-row as cofinite ℕ).
- **Asserted (direct):**
  - countable (secondary): instance `TwoLimitSequence.instCountable`
  - compact: instance `TwoLimitSequence.instCompactSpace`
  - second countable: `TwoLimitSequence.secondCountableTopology` (first countable is the instance
    `instFirstCountableTopology`)
  - T₁: instance `TwoLimitSequence.instT1Space`
  - not Hausdorff: `TwoLimitSequence.not_t2Space`
  - totally disconnected: instance `TwoLimitSequence.instTotallyDisconnectedSpace`
- **Derived:**
  - ¬C: C ∧ TD ⇒ discrete ⇒ metrizable ⇒ T₂; ¬LC: LC ∧ TD ⇒ discrete, likewise; ¬PC, ¬LPC from those.
  - ¬TS (TS ⇒ T₂); ¬ZD (ZD ∧ T₀ ⇒ TS).
  - FC, Lindelöf, separable from SC (or countable); cc, σ-c, WLC from compact; sc from FC ⇒ FU ⇒
    sequential ∧ cc.
  - T₀, R₀ from T₁; ¬Ury, ¬reg, ¬CR, ¬normal, ¬CN, ¬PN, ¬met exactly as for cofinite ℝ.
- **Results:** `TwoLimitSequence.tendsto_nat` (the sequence converges to both limits),
  `TwoLimitSequence.nonempty_inter` (neighbourhoods of the two limits meet),
  `TwoLimitSequence.eq_of_continuous` (a continuous map to a Hausdorff space identifies the limits),
  plus API: `isOpen_iff`, `hasBasis_nhds_lim`, `nhds_nat`, `isOpen_limNhd`, `isClopen_singleton_nat`,
  `subset_singleton_of_isPreconnected`.

## Not done / for integration

- Nothing general from `Wip/Connectedness*.lean` is used; the basis implications (C ∧ TD ⇒ discrete
  etc.) are assumed to come from that parcel.
- The only general material proved here is the `CofiniteTopology` section of `CofiniteReal.lean`
  (list above). At integration, move it to a theorems file and restate `CofiniteNat`'s duplicates
  through it if wanted.
- `TwoLimitSequence` instance names are Lean's auto-generated ones (`instCompactSpace`, ...); name
  them explicitly at integration if the content's `lean` fields prefer.
