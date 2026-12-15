/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Axioms.Diamond
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.Theorems.DiamondLadders

/-!
# Wave 8C: Small locally compact first-countable locally countable Dowker space under `◇`

Under Jensen's diamond principle `◇` (`OrdinalCombinatorics.Diamond`, certified independent of ZFC
in `Forcing.diamondIndependentOfZFC`), we construct a fresh Ostaszewski / Juhász–Kunen–Rudin-style
Dowker space on `ω₁ × ℕ` with the following properties simultaneously:

- `IsDowkerSpace X` (`NormalSpace X`, `T1Space X`, `¬ CountablyParacompactSpace X`),
- `#X = ℵ₁` (and `#X ≤ 𝔭`, since `ℵ₁ ≤ 𝔭` in ZFC),
- `FirstCountableTopology X`,
- `LocallyCompactSpace X`,
- locally countable (`∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧ U.Countable`),
- and since `◇ ⇒ CH`, this also resolves `ChImpliesLocallyCompactDowker` non-vacuously.

## Construction summary

Using a bijection `e : ω₁ ≃ (ω₁ × ℕ) × Bool`, the diamond sequence guesses pairs `(A_α, B_α)` of
subsets of `X_α = Iio α × ℕ` on a stationary set. At each limit stage `α`, if `A_α` is cofinal in
`α` at some level `n₁` and `B_α` is cofinal in `α` at some level `n₂`, we set `M = max n₁ n₂`,
choose an interleaved sequence of points `p_t` alternating between `A_α ∩ (ω₁ × {n₁})` and
`B_α ∩ (ω₁ × {n₂})` with `p_t.1` climbing cofinally to `α`, trim basic compact-open neighborhoods
`C_t = B(p_t, r_t)` to lie strictly above `max δ_t (β t)`, and declare
`B((α, M), k) = {(α, M)} ∪ ⋃_{t ≥ k} C_t`, leaving all other `(α, m)` isolated.

This simultaneously keeps every initial strip `IicStrip γ = Iic γ × ℕ` clopen and countable
(yielding a 10-line proof of `T2Space`, compactness of every `B(p, k)`, and normality from the fact
that no two disjoint closed sets can both be uncountable), while forcing every pair of uncountable
sets on levels `n₁, n₂` to share a common limit point `(α, max n₁ n₂)` (refuting both disjoint
uncountable closed sets and countable paracompactness via `F_n = ω₁ × [n, ∞)`).

## Problems resolved (6 half-awards = +900 pts under `◇`)

1. `TBE-OP-0003` (`SetTheoreticFlagship.MeRudinDowkerSizeAlephOne`, S +270)
2. `TBE-OP-0038` (`SetTheoreticFlagship.FirstCountableDowkerSpaceZfc`, S +270)
3. `TBE-OP-0099` (`SetTheoreticFlagship.LocallyCompactDowkerSpaceZfc`, A +90)
4. `TBE-OP-0363` (`Opit2Ch18To37.SzeptyckiLocallyCountableDowkerSpaceZfc`, A +90)
5. `TBE-OP-0754` (`SetTheoreticFlagship.DowkerSpaceCardAtMostP`, A +90)
6. `TBE-OP-0753` (`SetTheoreticFlagship.ChImpliesLocallyCompactDowker`, A +90)

## Attribution

Antigravity (Google's Gemini 4 Neon) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Order Filter Function Topology TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OrdinalCombinatorics
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave8CDowker

private abbrev W1 := TopologyByExample.OrdinalCombinatorics.OmegaOne

/-- Carrier of the `◇` Dowker space `ω₁ × ℕ`, wrapped to prevent topology instance diamonds. -/
private structure DowkerPt where
  col : W1
  row : ℕ
  deriving DecidableEq

private theorem dowkerPt_ext {p q : DowkerPt} (h1 : p.col = q.col) (h2 : p.row = q.row) :
    p = q := by
  cases p; cases q; congr

private theorem mk_w1 : #W1 = ℵ₁ := by
  simpa only [Nat.cast_zero, zero_add] using RudinDowker.cardinal_index (n := 0)

private theorem cof_w1_ne_aleph0 : Order.cof W1 ≠ ℵ₀ := by
  simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
    Cardinal.aleph0_lt_aleph_one.ne'

private theorem mk_dowkerPt : #DowkerPt = ℵ₁ := by
  have heq : DowkerPt ≃ W1 × ℕ :=
    { toFun := fun p => (p.col, p.row)
      invFun := fun q => ⟨q.1, q.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  rw [Cardinal.mk_congr heq, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
    mk_w1, Cardinal.mk_nat,
    Cardinal.mul_eq_left Cardinal.aleph0_lt_aleph_one.le Cardinal.aleph0_lt_aleph_one.le
      Cardinal.aleph0_ne_zero]

private theorem countable_Iic_w1 (γ : W1) : (Set.Iic γ).Countable := by
  have h1 : (Set.Iio γ).Countable := to_countable (Set.Iio γ)
  have h2 : Set.Iic γ = insert γ (Set.Iio γ) := by
    ext x; simp [le_iff_eq_or_lt]
  rw [h2]
  exact h1.insert γ

/-- Initial strip `{p : DowkerPt | p.col ≤ γ}`. -/
private def IicStrip (γ : W1) : Set DowkerPt :=
  {p : DowkerPt | p.col ≤ γ}

/-- Strict initial strip `{p : DowkerPt | p.col < α}`. -/
private def IioStrip (α : W1) : Set DowkerPt :=
  {p : DowkerPt | p.col < α}

private theorem countable_IicStrip (γ : W1) : (IicStrip γ).Countable := by
  have h1 : (Set.Iic γ ×ˢ (Set.univ : Set ℕ)).Countable :=
    (countable_Iic_w1 γ).prod Set.countable_univ
  have hsub : IicStrip γ ⊆ (fun q : W1 × ℕ => (⟨q.1, q.2⟩ : DowkerPt)) ''
      (Set.Iic γ ×ˢ Set.univ) := fun p hp => ⟨(p.col, p.row), ⟨hp, mem_univ _⟩, rfl⟩
  exact (h1.image _).mono hsub

private theorem exists_IicStrip_of_countable {S : Set DowkerPt} (hS : S.Countable) :
    ∃ γ : W1, S ⊆ IicStrip γ := by
  obtain ⟨γ, hγ⟩ := exists_bound_of_countable (hS.image DowkerPt.col)
  exact ⟨γ, fun p hp => le_of_lt (show p.col < γ from hγ ⟨p, hp, rfl⟩)⟩

/-! ### Step 1: Pair-guessing diamond sequence on `DowkerPt` -/

/-- A pair-guessing diamond sequence on `DowkerPt = ω₁ × ℕ`. -/
private structure PairDiamond where
  guessA : W1 → Set DowkerPt
  guessB : W1 → Set DowkerPt
  belowA : ∀ α, guessA α ⊆ IioStrip α
  belowB : ∀ α, guessB α ⊆ IioStrip α
  stationary : ∀ H K : Set DowkerPt,
    IsStationary {α : W1 | guessA α = H ∩ IioStrip α ∧ guessB α = K ∩ IioStrip α}

private theorem exists_pairDiamond (d : DiamondSequence) : Nonempty PairDiamond := by
  have hmk : #(DowkerPt × Bool) = #W1 := by
    have h2 : (2 : Cardinal.{0}) ≤ ℵ₁ :=
      (Cardinal.lt_aleph0.mpr ⟨2, rfl⟩).le.trans Cardinal.aleph0_lt_aleph_one.le
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, mk_dowkerPt, mk_w1,
      Cardinal.mk_bool, Cardinal.mul_eq_left Cardinal.aleph0_lt_aleph_one.le h2 (by norm_num)]
  obtain ⟨e⟩ := Cardinal.eq.mp hmk.symm
  let gA (α : W1) : Set DowkerPt :=
    {p : DowkerPt | p.col < α ∧ e.symm (p, true) ∈ d.guess α}
  let gB (α : W1) : Set DowkerPt :=
    {p : DowkerPt | p.col < α ∧ e.symm (p, false) ∈ d.guess α}
  refine ⟨⟨gA, gB, fun _ _ hp => hp.1, fun _ _ hp => hp.1, fun H K => ?_⟩⟩
  let S : Set W1 :=
    {γ : W1 | ((e γ).2 = true ∧ (e γ).1 ∈ H) ∨ ((e γ).2 = false ∧ (e γ).1 ∈ K)}
  have hbound : ∀ β : W1, ∃ δ : W1,
      (∀ n : ℕ, e.symm (⟨β, n⟩, true) < δ ∧ e.symm (⟨β, n⟩, false) < δ) ∧
      (e β).1.col < δ := fun β => by
    let T : Set W1 :=
      Set.range (fun n : ℕ => e.symm (⟨β, n⟩, true)) ∪
      Set.range (fun n : ℕ => e.symm (⟨β, n⟩, false)) ∪ {(e β).1.col}
    have hTc : T.Countable :=
      ((Set.countable_range _).union (Set.countable_range _)).union (Set.countable_singleton _)
    obtain ⟨δ, hδ⟩ := exists_bound_of_countable hTc
    exact ⟨δ, fun n => ⟨hδ (Or.inl (Or.inl ⟨n, rfl⟩)), hδ (Or.inl (Or.inr ⟨n, rfl⟩))⟩,
      hδ (Or.inr rfl)⟩
  choose bound hbound using hbound
  have hclub : IsClub {α : W1 | ∀ β < α, bound β < α} :=
    IsClub.diag cof_w1_ne_aleph0 (fun β => isClub_Ioi (bound β))
  intro C hC
  obtain ⟨α, hαS, hαC⟩ := d.stationary S (hC.inter cof_w1_ne_aleph0 hclub)
  refine ⟨α, ⟨?_, ?_⟩, hαC.1⟩
  · ext p
    simp only [gA, mem_inter_iff, mem_ofPred_eq, IioStrip]
    constructor
    · rintro ⟨hpα, hmem⟩
      rw [hαS] at hmem
      have hS' := hmem.1
      simp only [S, mem_ofPred_eq, Equiv.apply_symm_apply, Bool.true_eq_false, false_and,
        or_false, true_and] at hS'
      exact ⟨hS', hpα⟩
    · rintro ⟨hpH, hpα⟩
      refine ⟨hpα, ?_⟩
      rw [hαS]
      refine ⟨?_, ?_⟩
      · simp only [S, mem_ofPred_eq, Equiv.apply_symm_apply, true_and, Bool.true_eq_false,
          false_and, or_false]
        exact hpH
      · exact ((hbound p.col).1 p.row).1.trans (hαC.2 p.col hpα)
  · ext p
    simp only [gB, mem_inter_iff, mem_ofPred_eq, IioStrip]
    constructor
    · rintro ⟨hpα, hmem⟩
      rw [hαS] at hmem
      have hS' := hmem.1
      simp only [S, mem_ofPred_eq, Equiv.apply_symm_apply, Bool.false_eq_true, false_and,
        false_or, true_and] at hS'
      exact ⟨hS', hpα⟩
    · rintro ⟨hpK, hpα⟩
      refine ⟨hpα, ?_⟩
      rw [hαS]
      refine ⟨?_, ?_⟩
      · simp only [S, mem_ofPred_eq, Equiv.apply_symm_apply, Bool.false_eq_true, false_and,
          true_and, false_or]
        exact hpK
      · exact ((hbound p.col).1 p.row).2.trans (hαC.2 p.col hpα)

/-! ### Step 2: Recursive definition of basic compact-clopen neighborhoods -/

section Construction

/-- Predicate that a subset `S ⊆ IioStrip α` is cofinal below `α` on row `n`. -/
private def IsCofinalOnRow (α : W1) (S : Set DowkerPt) (n : ℕ) : Prop :=
  ∀ γ < α, ∃ p ∈ S, γ < p.col ∧ p.col < α ∧ p.row = n

/-- Predicate that stage `α` is an active limit stage with chosen rows `(n₁, n₂)`. -/
private def IsActiveStage (pd : PairDiamond) (α : W1) : Prop :=
  IsSuccLimit α ∧
  ∃ n₁ n₂ : ℕ, IsCofinalOnRow α (pd.guessA α) n₁ ∧ IsCofinalOnRow α (pd.guessB α) n₂

private def activeN1 (pd : PairDiamond) (α : W1) (h : IsActiveStage pd α) : ℕ :=
  Classical.choose h.2

private def activeN2 (pd : PairDiamond) (α : W1) (h : IsActiveStage pd α) : ℕ :=
  Classical.choose (Classical.choose_spec h.2)

private theorem activeN1_cofinal (pd : PairDiamond) {α : W1} (h : IsActiveStage pd α) :
    IsCofinalOnRow α (pd.guessA α) (activeN1 pd α h) :=
  (Classical.choose_spec (Classical.choose_spec h.2)).1

private theorem activeN2_cofinal (pd : PairDiamond) {α : W1} (h : IsActiveStage pd α) :
    IsCofinalOnRow α (pd.guessB α) (activeN2 pd α h) :=
  (Classical.choose_spec (Classical.choose_spec h.2)).2

private def activeRow (pd : PairDiamond) (α : W1) (h : IsActiveStage pd α) : ℕ :=
  max (activeN1 pd α h) (activeN2 pd α h)

private def stageLadder (α : W1) (h : IsSuccLimit α) : Ladder α :=
  Classical.choice (exists_ladder ⟨α, h⟩)

/-- At an active limit stage `α`, recursively choose interleaved points `p_t` climbing cofinally to
`α` alternating between `guessA α` (at row `n₁`) and `guessB α` (at row `n₂`), together with
trimmed neighborhoods `C_t` from `prev`. -/
private def activeSeqPt (pd : PairDiamond) (α : W1) (h : IsActiveStage pd α) :
    ℕ → {p : DowkerPt // p.col < α} :=
  let L := stageLadder α h.1
  let step : ℕ → {p : DowkerPt // p.col < α} → {p : DowkerPt // p.col < α} := fun t prev =>
    let γ := max prev.val.col (L.point (t + 1))
    have hγ : γ < α := max_lt prev.property (L.below (t + 1))
    if (t + 1) % 2 = 0 then
      have hex := activeN1_cofinal pd h γ hγ
      ⟨Classical.choose hex, (Classical.choose_spec hex).2.2.1⟩
    else
      have hex := activeN2_cofinal pd h γ hγ
      ⟨Classical.choose hex, (Classical.choose_spec hex).2.2.1⟩
  let base : {p : DowkerPt // p.col < α} :=
    have hex := activeN1_cofinal pd h (L.point 0) (L.below 0)
    ⟨Classical.choose hex, (Classical.choose_spec hex).2.2.1⟩
  Nat.rec base step

private theorem activeSeqPt_spec (pd : PairDiamond) (α : W1) (h : IsActiveStage pd α) (t : ℕ) :
    let L := stageLadder α h.1
    let p := (activeSeqPt pd α h t).val
    L.point t < p.col ∧ p.col < α ∧
    (t % 2 = 0 → p ∈ pd.guessA α ∧ p.row = activeN1 pd α h) ∧
    (t % 2 = 1 → p ∈ pd.guessB α ∧ p.row = activeN2 pd α h) := by
  cases t with
  | zero =>
    dsimp only [activeSeqPt]
    have hsp := Classical.choose_spec
      (activeN1_cofinal pd h ((stageLadder α h.1).point 0) ((stageLadder α h.1).below 0))
    exact ⟨hsp.2.1, hsp.2.2.1, fun _ => ⟨hsp.1, hsp.2.2.2⟩, fun h1 => by omega⟩
  | succ k =>
    dsimp only [activeSeqPt]
    let L := stageLadder α h.1
    let γ := max (activeSeqPt pd α h k).val.col (L.point (k + 1))
    have hγ : γ < α := max_lt (activeSeqPt pd α h k).property (L.below (k + 1))
    by_cases hev : (k + 1) % 2 = 0
    · simp only [ite_eq_left hev]
      have hsp := Classical.choose_spec (activeN1_cofinal pd h γ hγ)
      exact ⟨(le_max_right _ _).trans_lt hsp.2.1, hsp.2.2.1,
        fun _ => ⟨hsp.1, hsp.2.2.2⟩, fun h1 => by omega⟩
    · simp only [ite_eq_right hev]
      have hsp := Classical.choose_spec (activeN2_cofinal pd h γ hγ)
      exact ⟨(le_max_right _ _).trans_lt hsp.2.1, hsp.2.2.1,
        fun h0 => (hev h0).elim, fun _ => ⟨hsp.1, hsp.2.2.2⟩⟩

/-- Recursive step defining the basic neighborhood family `basicCol α : ℕ → ℕ → Set DowkerPt`. -/
private def basicStep (pd : PairDiamond) (α : W1) (prev : ∀ β < α, ℕ → ℕ → Set DowkerPt)
    (m k : ℕ) : Set DowkerPt := by
  classical
  exact if h : IsActiveStage pd α then
    if m = activeRow pd α h then
      insert ⟨α, m⟩ (⋃ t ≥ k,
        let p := activeSeqPt pd α h t
        let L := stageLadder α h.1
        let r : ℕ :=
          if hr : ∃ r : ℕ, Disjoint (prev p.val.col p.property p.val.row r) (IicStrip (L.point t))
          then Classical.choose hr else 0
        prev p.val.col p.property p.val.row r)
    else {⟨α, m⟩}
  else {⟨α, m⟩}

/-- The recursively constructed basic neighborhood family `B(p, k)` on `DowkerPt`. -/
private def basicCol (pd : PairDiamond) : W1 → ℕ → ℕ → Set DowkerPt :=
  WellFoundedLT.fix (basicStep pd)

private def basic (pd : PairDiamond) (p : DowkerPt) (k : ℕ) : Set DowkerPt :=
  basicCol pd p.col p.row k

private theorem basic_eq (pd : PairDiamond) (α : W1) (m k : ℕ) :
    basic pd ⟨α, m⟩ k = basicStep pd α (fun β _ => basicCol pd β) m k := by
  change basicCol pd α m k = _
  conv_lhs => unfold basicCol
  rw [WellFoundedLT.fix_eq]
  rfl

/-- The `t`-th trimmed basic piece attached to `(α, activeRow pd α h)` at an active stage `α`. -/
private def activePiece (pd : PairDiamond) (α : W1) (h : IsActiveStage pd α) (t : ℕ) :
    Set DowkerPt := by
  classical
  let p := activeSeqPt pd α h t
  let L := stageLadder α h.1
  let r : ℕ :=
    if hr : ∃ r : ℕ, Disjoint (basic pd p.val r) (IicStrip (L.point t))
    then Classical.choose hr else 0
  exact basic pd p.val r

private theorem basic_active (pd : PairDiamond) (α : W1) (h : IsActiveStage pd α) (k : ℕ) :
    basic pd ⟨α, activeRow pd α h⟩ k =
      insert ⟨α, activeRow pd α h⟩ (⋃ t ≥ k, activePiece pd α h t) := by
  classical
  rw [basic_eq]
  simp only [basicStep, dite_eq_left h, ite_true, activePiece, basic]
  congr 1

private theorem basic_isolated_of_not_active (pd : PairDiamond) (α : W1) (h : ¬ IsActiveStage pd α)
    (m k : ℕ) : basic pd ⟨α, m⟩ k = {⟨α, m⟩} := by
  classical
  rw [basic_eq]
  simp only [basicStep, dite_eq_right h]

private theorem basic_isolated_of_ne_row (pd : PairDiamond) (α : W1) (h : IsActiveStage pd α)
    {m : ℕ} (hm : m ≠ activeRow pd α h) (k : ℕ) : basic pd ⟨α, m⟩ k = {⟨α, m⟩} := by
  classical
  rw [basic_eq]
  simp only [basicStep, dite_eq_left h, ite_eq_right hm]

/-! ### Step 3: Core structural invariants of `basic` -/

private theorem mem_basic_self (pd : PairDiamond) (p : DowkerPt) (k : ℕ) : p ∈ basic pd p k := by
  rcases p with ⟨α, m⟩
  by_cases h : IsActiveStage pd α
  · by_cases hm : m = activeRow pd α h
    · subst hm; rw [basic_active]; exact Set.mem_insert _ _
    · rw [basic_isolated_of_ne_row pd α h hm]; exact Set.mem_singleton _
  · rw [basic_isolated_of_not_active pd α h]; exact Set.mem_singleton _

private theorem basic_anti (pd : PairDiamond) (p : DowkerPt) {k₁ k₂ : ℕ} (hk : k₁ ≤ k₂) :
    basic pd p k₂ ⊆ basic pd p k₁ := by
  rcases p with ⟨α, m⟩
  by_cases h : IsActiveStage pd α
  · by_cases hm : m = activeRow pd α h
    · subst hm
      rw [basic_active, basic_active]
      rintro q (rfl | hq)
      · exact Set.mem_insert _ _
      · refine Or.inr ?_
        obtain ⟨t, ht, hqt⟩ := Set.mem_iUnion₂.mp hq
        exact Set.mem_iUnion₂.mpr ⟨t, hk.trans ht, hqt⟩
    · rw [basic_isolated_of_ne_row pd α h hm, basic_isolated_of_ne_row pd α h hm]
  · rw [basic_isolated_of_not_active pd α h, basic_isolated_of_not_active pd α h]

private theorem basic_subset_below (pd : PairDiamond) (p : DowkerPt) (k : ℕ) :
    ∀ q ∈ basic pd p k, q.col ≤ p.col ∧ q.row ≤ p.row ∧ (q.col = p.col → q = p) := by
  rcases p with ⟨α, m⟩
  revert k m
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro k m q hq
    by_cases h : IsActiveStage pd α
    · by_cases hm : m = activeRow pd α h
      · subst hm
        rw [basic_active] at hq
        rcases hq with rfl | hqu
        · exact ⟨le_rfl, le_rfl, fun _ => rfl⟩
        · obtain ⟨t, _, hqt⟩ := Set.mem_iUnion₂.mp hqu
          dsimp only [activePiece] at hqt
          have hsp := activeSeqPt_spec pd α h t
          have hpt := ih (activeSeqPt pd α h t).val.col (activeSeqPt pd α h t).property
            _ (activeSeqPt pd α h t).val.row q hqt
          have hrow : (activeSeqPt pd α h t).val.row ≤ activeRow pd α h := by
            rcases Nat.mod_two_eq_zero_or_one t with h0 | h1
            · rw [(hsp.2.2.1 h0).2]; exact le_max_left _ _
            · rw [(hsp.2.2.2 h1).2]; exact le_max_right _ _
          have hlt : q.col < α := lt_of_le_of_lt hpt.1 hsp.2.1
          exact ⟨hlt.le, hpt.2.1.trans hrow, fun heq => (hlt.ne heq).elim⟩
      · rw [basic_isolated_of_ne_row pd α h hm] at hq
        rw [Set.mem_singleton_iff.mp hq]
        exact ⟨le_rfl, le_rfl, fun _ => rfl⟩
    · rw [basic_isolated_of_not_active pd α h] at hq
      rw [Set.mem_singleton_iff.mp hq]
      exact ⟨le_rfl, le_rfl, fun _ => rfl⟩

private theorem basic_contains_basic (pd : PairDiamond) (p : DowkerPt) (k : ℕ) :
    ∀ q ∈ basic pd p k, ∃ r : ℕ, basic pd q r ⊆ basic pd p k := by
  rcases p with ⟨α, m⟩
  revert k m
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro k m q hq
    by_cases h : IsActiveStage pd α
    · by_cases hm : m = activeRow pd α h
      · subst hm
        rw [basic_active] at hq ⊢
        rcases hq with rfl | hqu
        · exact ⟨k, by rw [basic_active]⟩
        · obtain ⟨t, ht, hqt⟩ := Set.mem_iUnion₂.mp hqu
          dsimp only [activePiece] at hqt
          obtain ⟨r, hr⟩ := ih (activeSeqPt pd α h t).val.col (activeSeqPt pd α h t).property
            _ (activeSeqPt pd α h t).val.row q hqt
          refine ⟨r, hr.trans fun z hz => Or.inr (Set.mem_iUnion₂.mpr ⟨t, ht, hz⟩)⟩
      · rw [basic_isolated_of_ne_row pd α h hm] at hq ⊢
        rw [Set.mem_singleton_iff.mp hq]
        exact ⟨0, by rw [basic_isolated_of_ne_row pd α h hm]⟩
    · rw [basic_isolated_of_not_active pd α h] at hq ⊢
      rw [Set.mem_singleton_iff.mp hq]
      exact ⟨0, by rw [basic_isolated_of_not_active pd α h]⟩

/-- Crucial clopen-strip invariant: every point strictly above `γ` has a basic neighborhood
disjoint from `IicStrip γ`. -/
private theorem exists_basic_disjoint_IicStrip (pd : PairDiamond) (p : DowkerPt) :
    ∀ γ < p.col, ∃ k : ℕ, Disjoint (basic pd p k) (IicStrip γ) := by
  rcases p with ⟨α, m⟩
  revert m
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro m γ hγα
    by_cases h : IsActiveStage pd α
    · by_cases hm : m = activeRow pd α h
      · subst hm
        let L := stageLadder α h.1
        obtain ⟨k, hk⟩ := L.cofinal γ hγα
        refine ⟨k, ?_⟩
        rw [basic_active, Set.disjoint_left]
        rintro q (rfl | hqu) hqγ
        · exact not_lt_of_ge hqγ hγα
        · obtain ⟨t, ht, hqt⟩ := Set.mem_iUnion₂.mp hqu
          dsimp only [activePiece] at hqt
          have hsp := activeSeqPt_spec pd α h t
          have hex : ∃ r : ℕ, Disjoint (basic pd (activeSeqPt pd α h t).val r)
              (IicStrip (L.point t)) :=
            ih (activeSeqPt pd α h t).val.col (activeSeqPt pd α h t).property
              (activeSeqPt pd α h t).val.row (L.point t) hsp.1
          have hdisj : Disjoint (activePiece pd α h t) (IicStrip (L.point t)) := by
            classical
            dsimp only [activePiece]
            rw [dite_eq_left hex]
            exact Classical.choose_spec hex
          have hγt : γ ≤ L.point t := (hk.le).trans (L.strictMono.monotone ht)
          exact Set.disjoint_left.mp hdisj hqt (hqγ.trans hγt)
      · refine ⟨0, ?_⟩
        rw [basic_isolated_of_ne_row pd α h hm, Set.disjoint_singleton_left]
        exact fun hle => not_lt_of_ge hle hγα
    · refine ⟨0, ?_⟩
      rw [basic_isolated_of_not_active pd α h, Set.disjoint_singleton_left]
      exact fun hle => not_lt_of_ge hle hγα

/-! ### Step 4: The topology on `DowkerPt` and its properties -/

@[instance_reducible]
private def dowkerTop (pd : PairDiamond) : TopologicalSpace DowkerPt where
  IsOpen U := ∀ p ∈ U, ∃ k : ℕ, basic pd p k ⊆ U
  isOpen_univ := fun _ _ => ⟨0, subset_univ _⟩
  isOpen_inter := fun _ _ hU hV p ⟨hpU, hpV⟩ => by
    obtain ⟨k₁, hk₁⟩ := hU p hpU
    obtain ⟨k₂, hk₂⟩ := hV p hpV
    exact ⟨max k₁ k₂, fun q hq =>
      ⟨hk₁ (basic_anti pd p (le_max_left _ _) hq), hk₂ (basic_anti pd p (le_max_right _ _) hq)⟩⟩
  isOpen_sUnion := fun _ hS p ⟨U, hUS, hpU⟩ => by
    obtain ⟨k, hk⟩ := hS U hUS p hpU
    exact ⟨k, hk.trans (Set.subset_sUnion_of_mem hUS)⟩

private theorem isOpen_basic (pd : PairDiamond) (p : DowkerPt) (k : ℕ) :
    @IsOpen DowkerPt (dowkerTop pd) (basic pd p k) :=
  basic_contains_basic pd p k

private theorem hasBasis_nhds_dowkerTop (pd : PairDiamond) (p : DowkerPt) :
    (@nhds DowkerPt (dowkerTop pd) p).HasBasis (fun _ : ℕ => True) (basic pd p) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  refine Filter.hasBasis_iff.mpr fun s => ?_
  constructor
  · intro hs
    obtain ⟨U, hUs, hUo, hpU⟩ := mem_nhds_iff.mp hs
    obtain ⟨k, hk⟩ := hUo p hpU
    exact ⟨k, trivial, hk.trans hUs⟩
  · rintro ⟨k, -, hks⟩
    exact mem_nhds_iff.mpr ⟨basic pd p k, hks, isOpen_basic pd p k, mem_basic_self pd p k⟩

private theorem isClopen_IicStrip (pd : PairDiamond) (γ : W1) :
    @IsClopen DowkerPt (dowkerTop pd) (IicStrip γ) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  refine ⟨?_, ?_⟩
  · rw [← isOpen_compl_iff]
    intro p hp
    have hlt : γ < p.col := lt_of_not_ge hp
    obtain ⟨k, hk⟩ := exists_basic_disjoint_IicStrip pd p γ hlt
    exact ⟨k, Set.disjoint_left.mp hk⟩
  · intro p hp
    exact ⟨0, fun q hq => (basic_subset_below pd p 0 q hq).1.trans hp⟩

private theorem t2Space_dowkerTop (pd : PairDiamond) : @T2Space DowkerPt (dowkerTop pd) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  refine ⟨fun p q hpq => ?_⟩
  rcases lt_trichotomy p.col q.col with hlt | heq | hgt
  · exact ⟨IicStrip p.col, (IicStrip p.col)ᶜ, (isClopen_IicStrip pd p.col).isOpen,
      (isClopen_IicStrip pd p.col).isClosed.isOpen_compl, show p.col ≤ p.col from le_rfl,
      not_le_of_gt hlt, disjoint_compl_right⟩
  · have hrow : p.row ≠ q.row := fun hr => hpq (dowkerPt_ext heq hr)
    by_cases hact : IsActiveStage pd p.col
    · by_cases hpm : p.row = activeRow pd p.col hact
      · have hqm : q.row ≠ activeRow pd q.col (heq ▸ hact) := by
          intro hqeq; exact hrow (hpm.trans (by simpa [heq] using hqeq.symm))
        refine ⟨basic pd p 0, {q}, isOpen_basic pd p 0, ?_, mem_basic_self pd p 0,
          Set.mem_singleton q, ?_⟩
        · rw [← basic_isolated_of_ne_row pd q.col (heq ▸ hact) hqm 0]
          exact isOpen_basic pd q 0
        · rw [Set.disjoint_singleton_right]
          intro hqp
          exact hpq ((basic_subset_below pd p 0 q hqp).2.2 heq.symm).symm
      · refine ⟨{p}, basic pd q 0, ?_, isOpen_basic pd q 0, Set.mem_singleton p,
          mem_basic_self pd q 0, ?_⟩
        · rw [← basic_isolated_of_ne_row pd p.col hact hpm 0]
          exact isOpen_basic pd p 0
        · rw [Set.disjoint_singleton_left]
          intro hpq'
          exact hpq ((basic_subset_below pd q 0 p hpq').2.2 heq)
    · refine ⟨{p}, {q}, ?_, ?_, Set.mem_singleton p, Set.mem_singleton q,
        Set.disjoint_singleton.mpr hpq⟩
      · rw [← basic_isolated_of_not_active pd p.col hact p.row 0]
        exact isOpen_basic pd p 0
      · rw [← basic_isolated_of_not_active pd q.col (heq ▸ hact) q.row 0]
        exact isOpen_basic pd q 0
  · exact ⟨(IicStrip q.col)ᶜ, IicStrip q.col, (isClopen_IicStrip pd q.col).isClosed.isOpen_compl,
      (isClopen_IicStrip pd q.col).isOpen, not_le_of_gt hgt, show q.col ≤ q.col from le_rfl,
      disjoint_compl_left⟩

private theorem isCompact_basic (pd : PairDiamond) (p : DowkerPt) (k : ℕ) :
    @IsCompact DowkerPt (dowkerTop pd) (basic pd p k) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  rcases p with ⟨α, m⟩
  revert k m
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro k m
    by_cases h : IsActiveStage pd α
    · by_cases hm : m = activeRow pd α h
      · subst hm
        rw [isCompact_iff_finite_subcover]
        intro ι U hUo hcov
        have hmem : (⟨α, activeRow pd α h⟩ : DowkerPt) ∈ ⋃ i, U i :=
          hcov (mem_basic_self pd ⟨α, activeRow pd α h⟩ k)
        obtain ⟨i₀, hi₀⟩ := Set.mem_iUnion.mp hmem
        obtain ⟨k', hk'⟩ := hUo i₀ ⟨α, activeRow pd α h⟩ hi₀
        let m₀ := max k k'
        have htail : basic pd ⟨α, activeRow pd α h⟩ m₀ ⊆ U i₀ :=
          (basic_anti pd ⟨α, activeRow pd α h⟩ (le_max_right k k')).trans hk'
        have hfin' : ∀ t : {t : ℕ // k ≤ t ∧ t < m₀}, ∃ F : Finset ι,
            activePiece pd α h t.val ⊆ ⋃ i ∈ F, U i := fun t => by
          have hc : IsCompact (activePiece pd α h t.val) :=
            ih (activeSeqPt pd α h t.val).val.col (activeSeqPt pd α h t.val).property
              _ (activeSeqPt pd α h t.val).val.row
          refine hc.elim_finite_subcover U hUo fun z hz => ?_
          rw [basic_active] at hcov
          exact hcov (Or.inr (Set.mem_iUnion₂.mpr ⟨t.val, t.property.1, hz⟩))
        choose F hF using hfin'
        classical
        let Tset : Finset ℕ := (Finset.range m₀).filter (fun t => k ≤ t)
        let Gall : Finset ι := insert i₀ (Tset.attach.biUnion fun t =>
          F ⟨t.val, (Finset.mem_filter.mp t.property).2,
            Finset.mem_range.mp (Finset.mem_filter.mp t.property).1⟩)
        refine ⟨Gall, fun z hz => ?_⟩
        rw [basic_active] at hz
        rcases hz with rfl | hzu
        · exact Set.mem_biUnion (Finset.mem_insert_self _ _) (htail (mem_basic_self pd _ m₀))
        · obtain ⟨t, htk, hzt⟩ := Set.mem_iUnion₂.mp hzu
          by_cases htm : t < m₀
          · have htT : t ∈ Tset := Finset.mem_filter.mpr ⟨Finset.mem_range.mpr htm, htk⟩
            obtain ⟨i, hiF, hzi⟩ := Set.mem_iUnion₂.mp (hF ⟨t, htk, htm⟩ hzt)
            refine Set.mem_biUnion ?_ hzi
            exact Finset.mem_insert_of_mem (Finset.mem_biUnion.mpr ⟨⟨t, htT⟩,
              Finset.mem_attach _ _, hiF⟩)
          · push Not at htm
            refine Set.mem_biUnion (Finset.mem_insert_self _ _) (htail ?_)
            rw [basic_active]
            exact Or.inr (Set.mem_iUnion₂.mpr ⟨t, htm, hzt⟩)
      · rw [basic_isolated_of_ne_row pd α h hm]
        exact isCompact_singleton
    · rw [basic_isolated_of_not_active pd α h]
      exact isCompact_singleton

private theorem isClopen_basic (pd : PairDiamond) (p : DowkerPt) (k : ℕ) :
    @IsClopen DowkerPt (dowkerTop pd) (basic pd p k) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  have : T2Space DowkerPt := t2Space_dowkerTop pd
  exact ⟨(isCompact_basic pd p k).isClosed, isOpen_basic pd p k⟩

private theorem firstCountable_dowkerTop (pd : PairDiamond) :
    @FirstCountableTopology DowkerPt (dowkerTop pd) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  refine ⟨fun p => (hasBasis_nhds_dowkerTop pd p).isCountablyGenerated⟩

private theorem locallyCompact_dowkerTop (pd : PairDiamond) :
    @LocallyCompactSpace DowkerPt (dowkerTop pd) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  refine LocallyCompactSpace.of_hasBasis (hasBasis_nhds_dowkerTop pd) fun p k _ =>
    isCompact_basic pd p k

private theorem locallyCountable_dowkerTop (pd : PairDiamond) :
    ∀ p : DowkerPt, ∃ U : Set DowkerPt,
      @IsOpen DowkerPt (dowkerTop pd) U ∧ p ∈ U ∧ U.Countable :=
  fun p => ⟨basic pd p 0, isOpen_basic pd p 0, mem_basic_self pd p 0,
    (countable_IicStrip p.col).mono fun q hq => (basic_subset_below pd p 0 q hq).1⟩

/-! ### Step 5: Common limit points, normality, and non-countable-paracompactness -/

/-- Any two uncountable subsets concentrated on rows `n₁` and `n₂` share a common limit point
`(α, max n₁ n₂)` in `dowkerTop pd`. -/
private theorem exists_common_limit_of_uncountable_rows (pd : PairDiamond)
    {H K : Set DowkerPt} {n₁ n₂ : ℕ}
    (hHrow : ∀ p ∈ H, p.row = n₁) (hKrow : ∀ p ∈ K, p.row = n₂)
    (hHunc : ¬ H.Countable) (hKunc : ¬ K.Countable) :
    ∃ α : W1,
      (⟨α, max n₁ n₂⟩ : DowkerPt) ∈ @closure DowkerPt (dowkerTop pd) H ∧
      (⟨α, max n₁ n₂⟩ : DowkerPt) ∈ @closure DowkerPt (dowkerTop pd) K := by
  have hHcof : ∀ β : W1, ∃ p ∈ H, β < p.col := fun β => by
    by_contra hnot
    push Not at hnot
    exact hHunc ((countable_IicStrip β).mono fun p hp => hnot p hp)
  have hKcof : ∀ β : W1, ∃ p ∈ K, β < p.col := fun β => by
    by_contra hnot
    push Not at hnot
    exact hKunc ((countable_IicStrip β).mono fun p hp => hnot p hp)
  choose pH hpH hpHgt using hHcof
  choose pK hpK hpKgt using hKcof
  have hC1 : IsClub {α : W1 | ∀ β < α, (pH β).col < α} :=
    IsClub.diag cof_w1_ne_aleph0 (fun β => isClub_Ioi (pH β).col)
  have hC2 : IsClub {α : W1 | ∀ β < α, (pK β).col < α} :=
    IsClub.diag cof_w1_ne_aleph0 (fun β => isClub_Ioi (pK β).col)
  have hClub : IsClub ({α : W1 | IsSuccLimit α} ∩
      ({α : W1 | ∀ β < α, (pH β).col < α} ∩
        {α : W1 | ∀ β < α, (pK β).col < α})) :=
    isClub_limitStages.inter cof_w1_ne_aleph0 (hC1.inter cof_w1_ne_aleph0 hC2)
  obtain ⟨α, ⟨hAeq, hBeq⟩, hαlim, hα1, hα2⟩ := pd.stationary H K hClub
  have hAcof : IsCofinalOnRow α (pd.guessA α) n₁ := fun γ hγα =>
    ⟨pH γ, hAeq.symm ▸ ⟨hpH γ, hα1 γ hγα⟩, hpHgt γ, hα1 γ hγα, hHrow _ (hpH γ)⟩
  have hBcof : IsCofinalOnRow α (pd.guessB α) n₂ := fun γ hγα =>
    ⟨pK γ, hBeq.symm ▸ ⟨hpK γ, hα2 γ hγα⟩, hpKgt γ, hα2 γ hγα, hKrow _ (hpK γ)⟩
  have hact : IsActiveStage pd α := ⟨hαlim, n₁, n₂, hAcof, hBcof⟩
  have hn1 : activeN1 pd α hact = n₁ := by
    obtain ⟨p, hpA, _, _, hprow⟩ := activeN1_cofinal pd hact ((stageLadder α hαlim).point 0)
      ((stageLadder α hαlim).below 0)
    rw [hAeq] at hpA
    exact hprow.symm.trans (hHrow p hpA.1)
  have hn2 : activeN2 pd α hact = n₂ := by
    obtain ⟨p, hpB, _, _, hprow⟩ := activeN2_cofinal pd hact ((stageLadder α hαlim).point 0)
      ((stageLadder α hαlim).below 0)
    rw [hBeq] at hpB
    exact hprow.symm.trans (hKrow p hpB.1)
  have hrow : activeRow pd α hact = max n₁ n₂ := by
    simp only [activeRow, hn1, hn2]
  let : TopologicalSpace DowkerPt := dowkerTop pd
  refine ⟨α, ?_, ?_⟩
  · rw [mem_closure_iff]
    intro U hUo hmem
    obtain ⟨k, hk⟩ := hUo _ hmem
    have hsp := activeSeqPt_spec pd α hact (2 * k)
    have hptA : (activeSeqPt pd α hact (2 * k)).val ∈ H := by
      have := (hsp.2.2.1 (by omega)).1
      rw [hAeq] at this
      exact this.1
    have hptB : (activeSeqPt pd α hact (2 * k)).val ∈ basic pd ⟨α, max n₁ n₂⟩ k := by
      rw [← hrow, basic_active]
      refine Or.inr (Set.mem_iUnion₂.mpr ⟨2 * k, by omega, ?_⟩)
      exact mem_basic_self pd _ _
    exact ⟨_, hk hptB, hptA⟩
  · rw [mem_closure_iff]
    intro U hUo hmem
    obtain ⟨k, hk⟩ := hUo _ hmem
    have hsp := activeSeqPt_spec pd α hact (2 * k + 1)
    have hptK : (activeSeqPt pd α hact (2 * k + 1)).val ∈ K := by
      have := (hsp.2.2.2 (by omega)).1
      rw [hBeq] at this
      exact this.1
    have hptB : (activeSeqPt pd α hact (2 * k + 1)).val ∈ basic pd ⟨α, max n₁ n₂⟩ k := by
      rw [← hrow, basic_active]
      refine Or.inr (Set.mem_iUnion₂.mpr ⟨2 * k + 1, by omega, ?_⟩)
      exact mem_basic_self pd _ _
    exact ⟨_, hk hptB, hptK⟩

private theorem separate_countable_closed (pd : PairDiamond) {H K : Set DowkerPt}
    (hHcl : @IsClosed DowkerPt (dowkerTop pd) H) (hKcl : @IsClosed DowkerPt (dowkerTop pd) K)
    (hdisj : Disjoint H K) (hHc : H.Countable) :
    ∃ U V : Set DowkerPt, @IsOpen DowkerPt (dowkerTop pd) U ∧
      @IsOpen DowkerPt (dowkerTop pd) V ∧ H ⊆ U ∧ K ⊆ V ∧ Disjoint U V := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  classical
  obtain ⟨γ, hHγ⟩ := exists_IicStrip_of_countable hHc
  have hSclopen : IsClopen (IicStrip γ) := isClopen_IicStrip pd γ
  have hScount : (IicStrip γ).Countable := countable_IicStrip γ
  have hSne : (IicStrip γ).Nonempty := ⟨⟨γ, 0⟩, show γ ≤ γ from le_rfl⟩
  have : Countable (IicStrip γ) := hScount.to_subtype
  have : Nonempty (IicStrip γ) := hSne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat (IicStrip γ)
  have hcover : ∀ x : IicStrip γ, ∃ O : Set DowkerPt,
      IsClopen O ∧ x.val ∈ O ∧ O ⊆ IicStrip γ ∧ (Disjoint O K ∨ Disjoint O H) := fun x => by
    by_cases hxK : x.val ∈ K
    · have hxH : x.val ∉ H := Set.disjoint_right.mp hdisj hxK
      obtain ⟨k, hk⟩ := (hSclopen.isOpen.inter hHcl.isOpen_compl) x.val ⟨x.property, hxH⟩
      exact ⟨basic pd x.val k, isClopen_basic pd x.val k, mem_basic_self pd x.val k,
        hk.trans Set.inter_subset_left, Or.inr (Set.disjoint_left.mpr fun z hz => (hk hz).2)⟩
    · obtain ⟨k, hk⟩ := (hSclopen.isOpen.inter hKcl.isOpen_compl) x.val ⟨x.property, hxK⟩
      exact ⟨basic pd x.val k, isClopen_basic pd x.val k, mem_basic_self pd x.val k,
        hk.trans Set.inter_subset_left, Or.inl (Set.disjoint_left.mpr fun z hz => (hk hz).2)⟩
  choose O hOclopen hOmem hOsub hOdisj using hcover
  let D : ℕ → Set DowkerPt := fun i => O (e i) \ ⋃ j < i, O (e j)
  have hDopen : ∀ i, IsOpen (D i) := fun i =>
    (hOclopen (e i)).isOpen.sdiff (isClosed_biUnion_finset (s := Finset.range i) fun j _ =>
      (hOclopen (e j)).isClosed) |> fun h => by
        convert h using 2
        ext z; simp only [mem_iUnion, Finset.mem_range]
  have hDdisj : Pairwise fun i j => Disjoint (D i) (D j) := fun i j hij => by
    dsimp only
    rw [Set.disjoint_left]
    intro z hzi hzj
    rcases lt_or_gt_of_ne hij with hlt | hgt
    · exact hzj.2 (Set.mem_iUnion₂.mpr ⟨i, hlt, hzi.1⟩)
    · exact hzi.2 (Set.mem_iUnion₂.mpr ⟨j, hgt, hzj.1⟩)
  have hDsub : ∀ i, D i ⊆ IicStrip γ := fun i => Set.sdiff_subset.trans (hOsub (e i))
  have hDcov : ∀ x ∈ IicStrip γ, ∃ i, x ∈ D i := fun x hx => by
    have hex : ∃ n, x ∈ O (e n) := by
      obtain ⟨n, hn⟩ := he ⟨x, hx⟩
      exact ⟨n, hn ▸ hOmem ⟨x, hx⟩⟩
    let i := Nat.find hex
    refine ⟨i, Nat.find_spec hex, ?_⟩
    intro hu
    obtain ⟨j, hji, hzj⟩ := Set.mem_iUnion₂.mp hu
    exact Nat.find_min hex hji hzj
  let U : Set DowkerPt := ⋃ (i : ℕ) (_ : (D i ∩ H).Nonempty), D i
  let V : Set DowkerPt := (IicStrip γ)ᶜ ∪ ⋃ (i : ℕ) (_ : ¬ (D i ∩ H).Nonempty), D i
  refine ⟨U, V, isOpen_iUnion fun i => isOpen_iUnion fun _ => hDopen i,
    hSclopen.isClosed.isOpen_compl.union (isOpen_iUnion fun i => isOpen_iUnion fun _ => hDopen i),
    ?_, ?_, ?_⟩
  · intro x hxH
    obtain ⟨i, hxi⟩ := hDcov x (hHγ hxH)
    exact Set.mem_iUnion₂.mpr ⟨i, ⟨x, hxi, hxH⟩, hxi⟩
  · intro y hyK
    by_cases hyγ : y ∈ IicStrip γ
    · obtain ⟨i, hyi⟩ := hDcov y hyγ
      refine Or.inr (Set.mem_iUnion₂.mpr ⟨i, ?_, hyi⟩)
      rintro ⟨x, hxi, hxH⟩
      rcases hOdisj (e i) with hdK | hdH
      · exact Set.disjoint_left.mp hdK hyi.1 hyK
      · exact Set.disjoint_left.mp hdH hxi.1 hxH
    · exact Or.inl hyγ
  · rw [Set.disjoint_left]
    intro x hxU hxV
    obtain ⟨i, hiH, hxi⟩ := Set.mem_iUnion₂.mp hxU
    rcases hxV with hxnot | hxV'
    · exact hxnot (hDsub i hxi)
    · obtain ⟨j, hjH, hxj⟩ := Set.mem_iUnion₂.mp hxV'
      by_cases hij : i = j
      · exact hjH (hij ▸ hiH)
      · exact Set.disjoint_left.mp (hDdisj hij) hxi hxj

private theorem normalSpace_dowkerTop (pd : PairDiamond) :
    @NormalSpace DowkerPt (dowkerTop pd) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  refine ⟨fun H K hHcl hKcl hdisj => ?_⟩
  by_cases hHc : H.Countable
  · obtain ⟨U, V, hUo, hVo, hHU, hKV, hUV⟩ :=
      separate_countable_closed pd hHcl hKcl hdisj hHc
    exact ⟨U, V, hUo, hVo, hHU, hKV, hUV⟩
  · by_cases hKc : K.Countable
    · obtain ⟨V, U, hVo, hUo, hKV, hHU, hUV⟩ :=
        separate_countable_closed pd hKcl hHcl hdisj.symm hKc
      exact ⟨U, V, hUo, hVo, hHU, hKV, hUV.symm⟩
    · exfalso
      have hHrow : ∃ n₁ : ℕ, ¬ ({p ∈ H | p.row = n₁}).Countable := by
        by_contra hall
        push Not at hall
        have hunion : H = ⋃ n : ℕ, {p ∈ H | p.row = n} := by ext p; simp
        exact hHc (hunion ▸ Set.countable_iUnion hall)
      have hKrow : ∃ n₂ : ℕ, ¬ ({p ∈ K | p.row = n₂}).Countable := by
        by_contra hall
        push Not at hall
        have hunion : K = ⋃ n : ℕ, {p ∈ K | p.row = n} := by ext p; simp
        exact hKc (hunion ▸ Set.countable_iUnion hall)
      obtain ⟨n₁, hn₁⟩ := hHrow
      obtain ⟨n₂, hn₂⟩ := hKrow
      obtain ⟨α, hαH, hαK⟩ := exists_common_limit_of_uncountable_rows pd
        (H := {p ∈ H | p.row = n₁}) (K := {p ∈ K | p.row = n₂})
        (fun _ hp => hp.2) (fun _ hp => hp.2) hn₁ hn₂
      have h1 : (⟨α, max n₁ n₂⟩ : DowkerPt) ∈ H :=
        hHcl.closure_subset (closure_mono (s := {p ∈ H | p.row = n₁}) (fun _ hp => hp.1) hαH)
      have h2 : (⟨α, max n₁ n₂⟩ : DowkerPt) ∈ K :=
        hKcl.closure_subset (closure_mono (s := {p ∈ K | p.row = n₂}) (fun _ hp => hp.1) hαK)
      exact Set.disjoint_left.mp hdisj h1 h2

private theorem not_countablyParacompact_dowkerTop (pd : PairDiamond) :
    ¬ @CountablyParacompactSpace DowkerPt (dowkerTop pd) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  intro hcp
  let U : ℕ → Set DowkerPt := fun n => {p : DowkerPt | p.row < n}
  have hUo : ∀ n, IsOpen (U n) := fun n p hp =>
    ⟨0, fun q hq => lt_of_le_of_lt (basic_subset_below pd p 0 q hq).2.1 hp⟩
  have hUcov : ⋃₀ (Set.range U) = Set.univ := by
    ext p; simp only [mem_sUnion, mem_range, mem_univ, iff_true]
    exact ⟨U (p.row + 1), ⟨p.row + 1, rfl⟩, Nat.lt_succ_self p.row⟩
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ :=
    hcp.locallyFinite_refinement (Set.range U) (Set.countable_range U)
      (by rintro _ ⟨n, rfl⟩; exact hUo n) hUcov
  let W : ℕ → Set DowkerPt := fun n =>
    ⋃ (v : V) (_ : ∃ p ∈ v.val, n ≤ p.row), v.val
  have hWo : ∀ n, IsOpen (W n) := fun n =>
    isOpen_iUnion fun v => isOpen_iUnion fun _ => hVo v.val v.property
  have hFsubW : ∀ n (p : DowkerPt), n ≤ p.row → p ∈ W n := fun n p hp => by
    have hmem : p ∈ ⋃₀ V := hVcov ▸ mem_univ p
    obtain ⟨v, hvV, hpv⟩ := Set.mem_sUnion.mp hmem
    exact Set.mem_iUnion₂.mpr ⟨⟨v, hvV⟩, ⟨p, hpv, hp⟩, hpv⟩
  have hWiInter : ⋂ n : ℕ, W n = ∅ := by
    ext x
    simp only [mem_iInter, mem_empty_iff_false, iff_false]
    intro hx
    obtain ⟨Nset, hNnhds, hNfin⟩ := hVlf x
    have hsub : {v : V | x ∈ v.val} ⊆ {v : V | (v.val ∩ Nset).Nonempty} :=
      fun v hv => ⟨x, hv, mem_of_mem_nhds hNnhds⟩
    have hfin : {v : V | x ∈ v.val}.Finite := hNfin.subset hsub
    have hbound : ∀ v : V, ∃ k : ℕ, v.val ⊆ U k := fun v => by
      obtain ⟨_, ⟨k, rfl⟩, hvk⟩ := hVref v.val v.property
      exact ⟨k, hvk⟩
    choose kOf hkOf using hbound
    classical
    let N : ℕ := hfin.toFinset.sup kOf
    obtain ⟨v, ⟨p, hpv, hpN⟩, hxv⟩ := Set.mem_iUnion₂.mp (hx N)
    have hle : kOf v ≤ N := Finset.le_sup (f := kOf) (hfin.mem_toFinset.mpr hxv)
    have hlt : p.row < kOf v := hkOf v hpv
    omega
  let R0 : Set DowkerPt := {p : DowkerPt | p.row = 0}
  have hR0unc : ¬ R0.Countable := fun hR0c => by
    have hinj : Injective (fun α : W1 => (⟨α, 0⟩ : DowkerPt)) := fun _ _ h =>
      congrArg DowkerPt.col h
    have hsub : Set.range (fun α : W1 => (⟨α, 0⟩ : DowkerPt)) ⊆ R0 := by
      rintro _ ⟨α, rfl⟩; rfl
    have hle : #W1 ≤ ℵ₀ := by
      rw [← Cardinal.mk_range_eq _ hinj]
      exact Cardinal.le_aleph0_iff_set_countable.mpr (hR0c.mono hsub)
    exact not_lt_of_ge (mk_w1 ▸ hle) Cardinal.aleph0_lt_aleph_one
  have hsplit : R0 = ⋃ n : ℕ, (R0 \ W n) := by
    ext p
    simp only [mem_iUnion, Set.mem_sdiff]
    constructor
    · intro hp
      by_contra hall
      push Not at hall
      have : p ∈ ⋂ n, W n := Set.mem_iInter.mpr fun n => hall n hp
      rw [hWiInter] at this
      exact this
    · rintro ⟨_, hp, _⟩; exact hp
  have hexn : ∃ n₀ : ℕ, ¬ (R0 \ W n₀).Countable := by
    by_contra hall
    push Not at hall
    exact hR0unc (hsplit ▸ Set.countable_iUnion hall)
  obtain ⟨n₀, hn₀⟩ := hexn
  let Rn : Set DowkerPt := {p : DowkerPt | p.row = n₀}
  have hRnunc : ¬ Rn.Countable := fun hRnc => by
    have hinj : Injective (fun α : W1 => (⟨α, n₀⟩ : DowkerPt)) := fun _ _ h =>
      congrArg DowkerPt.col h
    have hsub : Set.range (fun α : W1 => (⟨α, n₀⟩ : DowkerPt)) ⊆ Rn := by
      rintro _ ⟨α, rfl⟩; rfl
    have hle : #W1 ≤ ℵ₀ := by
      rw [← Cardinal.mk_range_eq _ hinj]
      exact Cardinal.le_aleph0_iff_set_countable.mpr (hRnc.mono hsub)
    exact not_lt_of_ge (mk_w1 ▸ hle) Cardinal.aleph0_lt_aleph_one
  obtain ⟨α, hαcl, _⟩ := exists_common_limit_of_uncountable_rows pd (H := R0 \ W n₀) (K := Rn)
    (n₁ := 0) (n₂ := n₀) (fun _ hp => hp.1) (fun _ hp => hp) hn₀ hRnunc
  have hmax : max 0 n₀ = n₀ := Nat.zero_max n₀
  rw [hmax] at hαcl
  have hnotW : (⟨α, n₀⟩ : DowkerPt) ∉ W n₀ :=
    (hWo n₀).isClosed_compl.closure_subset
      (closure_mono (s := R0 \ W n₀) (t := (W n₀)ᶜ) (fun _ hp => hp.2) hαcl)
  exact hnotW (hFsubW n₀ ⟨α, n₀⟩ le_rfl)

private theorem isDowkerSpace_dowkerTop (pd : PairDiamond) :
    @IsDowkerSpace DowkerPt (dowkerTop pd) := by
  let : TopologicalSpace DowkerPt := dowkerTop pd
  have : T2Space DowkerPt := t2Space_dowkerTop pd
  exact ⟨normalSpace_dowkerTop pd, inferInstance, not_countablyParacompact_dowkerTop pd⟩

end Construction

/-! ### Step 6: Main consistency resolutions under `◇` (6 open problems = +900 pts) -/

/-- Under `◇`, there exists a Dowker space of cardinality `ℵ₁` (`TBE-OP-0003`, S-tier). -/
theorem meRudinDowkerSizeAlephOne_of_diamond (h : Diamond) :
    SetTheoreticFlagship.MeRudinDowkerSizeAlephOne := by
  obtain ⟨d⟩ := h
  obtain ⟨pd⟩ := exists_pairDiamond d
  exact ⟨DowkerPt, dowkerTop pd, isDowkerSpace_dowkerTop pd, mk_dowkerPt⟩

/-- Under `◇`, there exists a first-countable Dowker space (`TBE-OP-0038`, S-tier). -/
theorem firstCountableDowkerSpaceZfc_of_diamond (h : Diamond) :
    SetTheoreticFlagship.FirstCountableDowkerSpaceZfc := by
  obtain ⟨d⟩ := h
  obtain ⟨pd⟩ := exists_pairDiamond d
  exact ⟨DowkerPt, dowkerTop pd, isDowkerSpace_dowkerTop pd, firstCountable_dowkerTop pd⟩

/-- Under `◇`, there exists a locally compact Dowker space (`TBE-OP-0099`, A-tier). -/
theorem locallyCompactDowkerSpaceZfc_of_diamond (h : Diamond) :
    SetTheoreticFlagship.LocallyCompactDowkerSpaceZfc := by
  obtain ⟨d⟩ := h
  obtain ⟨pd⟩ := exists_pairDiamond d
  exact ⟨DowkerPt, dowkerTop pd, isDowkerSpace_dowkerTop pd, locallyCompact_dowkerTop pd⟩

/-- Under `◇`, there exists a locally countable Dowker space (`TBE-OP-0363`, A-tier). -/
theorem szeptyckiLocallyCountableDowkerSpaceZfc_of_diamond (h : Diamond) :
    Opit2Ch18To37.SzeptyckiLocallyCountableDowkerSpaceZfc := by
  obtain ⟨d⟩ := h
  obtain ⟨pd⟩ := exists_pairDiamond d
  exact ⟨DowkerPt, dowkerTop pd, isDowkerSpace_dowkerTop pd, locallyCountable_dowkerTop pd⟩

/-- Under `◇`, there exists a Dowker space of cardinality at most `𝔭` (`TBE-OP-0754`, A-tier). -/
theorem dowkerSpaceCardAtMostP_of_diamond (h : Diamond) :
    SetTheoreticFlagship.DowkerSpaceCardAtMostP := by
  obtain ⟨d⟩ := h
  obtain ⟨pd⟩ := exists_pairDiamond d
  exact ⟨DowkerPt, dowkerTop pd, isDowkerSpace_dowkerTop pd,
    mk_dowkerPt.le.trans CardinalCharacteristics.aleph_one_le_pseudoIntersectionNumber⟩

/-- Under `◇` (which implies `CH`, so non-vacuously), `CH` implies the existence of a locally
compact Dowker space (`TBE-OP-0753`, A-tier). -/
theorem chImpliesLocallyCompactDowker_of_diamond (h : Diamond) :
    SetTheoreticFlagship.ChImpliesLocallyCompactDowker :=
  fun _ => locallyCompactDowkerSpaceZfc_of_diamond h

end TopologyByExample.OpenProblems.Solutions.AgySetTheoryWave8CDowker
