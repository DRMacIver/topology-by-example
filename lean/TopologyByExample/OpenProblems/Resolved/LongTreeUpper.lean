/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.LongTrees
public import TopologyByExample.OpenProblems.Resolved.PointGame

/-!
# A strategy on the tree of coherent ladders

On the tree of height `ν` the first player of the point-open game has a strategy with `ω · ν`
innings after which at most one point is not covered. In block `j` the player picks the ladders with
supremum `ρ`, where `ρ` is the supremum of all ordinals that occurred before, and the required
extensions of the points that were picked. If a point `x` is not covered then its part below `ρ`
is a ladder, for the ordinals `ρ` of all blocks, so the length of `x` is at least `ω · ν`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/


public section

open Set Order

namespace TopologyByExample.OpenProblems.Resolved.LongTreeUpper

open LongLadders LongTrees PointGame

/-- The set of countable ordinals. -/
local notation "Ω₁" => OrdinalCombinatorics.OmegaOne

/-- The countable ordinals have a least element. -/
noncomputable local instance : OrderBot Ω₁ := WellFoundedLT.toOrderBot Ω₁

variable {S : Ladders} {ν : Ω₁}

private theorem exists_lub : ∃ lub : Set Ω₁ → Ω₁, ∀ A : Set Ω₁, A.Countable →
    ∀ ρ, A ⊆ Iio ρ ↔ lub A ≤ ρ := by
  have h (A : Set Ω₁) : ∃ α, A.Countable → ∀ ρ, A ⊆ Iio ρ ↔ α ≤ ρ := by
    by_cases hA : A.Countable
    · obtain ⟨α, hα, hmin⟩ := WellFounded.has_min
        (wellFounded_lt : WellFounded ((· < ·) : Ω₁ → Ω₁ → Prop)) {ρ | A ⊆ Iio ρ}
        (OrdinalCombinatorics.exists_bound_of_countable hA)
      exact ⟨α, fun _ ρ ↦ ⟨fun h ↦ not_lt.1 (hmin ρ h), fun h ↦
        Subset.trans hα (Iio_subset_Iio h)⟩⟩
    · exact ⟨⊥, fun h ↦ (hA h).elim⟩
  choose lub hlub using h
  exact ⟨lub, hlub⟩

private theorem exists_dir (S : Ladders) (ν : Ω₁) : ∃ F : Pt S ν → Set (Pt S ν) → Set Ω₁,
    (∀ y U, (F y U).Finite) ∧ (∀ y U, ∀ a ∈ F y U, a ∉ y.val) ∧
      ∀ y U, IsOpen U → y ∈ U → ∀ x : Pt S ν, Init y.val x.val →
        (∀ a ∈ F y U, ¬ Init (insert a y.val) x.val) → x ∈ U := by
  have h (y : Pt S ν) (U : Set (Pt S ν)) : ∃ F : Set Ω₁, F.Finite ∧ (∀ a ∈ F, a ∉ y.val) ∧
      (IsOpen U → y ∈ U → ∀ x : Pt S ν, Init y.val x.val →
        (∀ a ∈ F, ¬ Init (insert a y.val) x.val) → x ∈ U) := by
    by_cases hU : IsOpen U ∧ y ∈ U
    · obtain ⟨F, h1, h2, h3⟩ := exists_finite hU.1 hU.2
      exact ⟨F, h1, h2, fun _ _ ↦ h3⟩
    · exact ⟨∅, finite_empty, by simp, fun h h' ↦ (hU ⟨h, h'⟩).elim⟩
  choose F h1 h2 h3 using h
  exact ⟨F, h1, h2, h3⟩

/-- The point which is the part of `x` below `α`. -/
private noncomputable def cut (x : Pt S ν) (α : Ω₁) : Pt S ν := ⟨x.val ∩ Iio α, mem_cut x α⟩

private theorem lt_block {M : Type} [LinearOrder M] {s : M ×ₗ ℕ} {j : M} :
    s < toLex (j, 0) ↔ (ofLex s).1 < j := by
  rw [Prod.Lex.lt_iff]
  exact ⟨fun h ↦ h.elim id fun h ↦ (Nat.not_lt_zero _ h.2).elim, Or.inl⟩

/-- The strategy for `ω · ν` innings. -/
private theorem exists_strategy (S : Ladders) (ν : Ω₁) :
    ∃ p : Iio ν ×ₗ ℕ → (Iio ν ×ₗ ℕ → Set (Pt S ν)) → Option (Pt S ν),
      (∀ β W W', (∀ γ < β, W γ = W' γ) → p β W = p β W') ∧
      ∀ W : Iio ν ×ₗ ℕ → Set (Pt S ν), (∀ β, IsOpen (W β) ∧ ∀ x ∈ p β W, x ∈ W β) →
        ∀ x x', (∀ s, x ∉ W s) → (∀ s, x' ∉ W s) → x = x' := by
  classical
  obtain ⟨lub, hlub⟩ := exists_lub
  obtain ⟨F, hFf, hFn, hFU⟩ := exists_dir S ν
  let occ (t : Iio ν ×ₗ ℕ) (P : Iio ν ×ₗ ℕ → Option (Pt S ν)) (W : Iio ν ×ₗ ℕ → Set (Pt S ν)) :
      Set Ω₁ := {ξ | ∃ s < t, ∃ y ∈ P s, ξ ∈ y.val ∪ F y (W s)}
  let Lv (γ : Ω₁) : Set (Pt S ν) := {x | (∃ i < ν, Lad S i γ x.val) ∨ Top S ν γ x.val}
  let D (t : Iio ν ×ₗ ℕ) (P : Iio ν ×ₗ ℕ → Option (Pt S ν)) (W : Iio ν ×ₗ ℕ → Set (Pt S ν)) :
      Set (Pt S ν) :=
    {x | x.val = ∅} ∪ {x | ∃ s < t, ∃ y ∈ P s, ∃ a ∈ F y (W s), x.val = insert a y.val} ∪
      {x | ∃ ξ ∈ occ t P W, ∃ γ ≤ ξ, x ∈ Lv γ} ∪ Lv (lub (occ (toLex ((ofLex t).1, 0)) P W))
  have hsome (P : Iio ν ×ₗ ℕ → Option (Pt S ν)) (s) : {y | y ∈ P s}.Countable :=
    Set.Subsingleton.countable fun y hy y' hy' ↦ Option.mem_unique hy hy'
  have hocc (t P W) : (occ t P W).Countable := by
    have h1 : occ t P W ⊆ ⋃ s, ⋃ y ∈ {y | y ∈ P s}, y.val ∪ F y (W s) := by
      rintro ξ ⟨s, -, y, hy, hξ⟩
      exact mem_iUnion.2 ⟨s, mem_biUnion (x := y) hy hξ⟩
    have : Countable (Iio ν ×ₗ ℕ) := inferInstanceAs (Countable (Iio ν × ℕ))
    exact (countable_iUnion fun s ↦ (hsome P s).biUnion fun y _ ↦
      y.countable.union (hFf y _).countable).mono h1
  have hLv (γ) : (Lv γ).Countable := (countable_lad (S := S) ν γ).preimage Subtype.val_injective
  have hD (t P W) : (D t P W).Countable := by
    have : Countable (Iio ν ×ₗ ℕ) := inferInstanceAs (Countable (Iio ν × ℕ))
    refine (((?_ : Set.Countable _).union ?_).union ?_).union (hLv _)
    · exact Set.Subsingleton.countable fun y hy y' hy' ↦ Subtype.ext (Eq.trans hy (Eq.symm hy'))
    · have h1 : (⋃ s, ⋃ y ∈ {y | y ∈ P s}, (fun a ↦ insert a y.val) '' F y (W s)).Countable :=
        countable_iUnion fun s ↦ (hsome P s).biUnion fun y _ ↦ (hFf y _).countable.image _
      refine (h1.preimage (f := fun x : Pt S ν ↦ x.val) Subtype.val_injective).mono ?_
      rintro x ⟨s, -, y, hy, a, ha, hx⟩
      exact mem_iUnion.2 ⟨s, mem_biUnion (x := y) hy ⟨a, ha, hx.symm⟩⟩
    · refine ((hocc t P W).biUnion fun ξ _ ↦ (countable_Iic ξ).biUnion fun γ _ ↦ hLv γ).mono ?_
      rintro x ⟨ξ, hξ, γ, hγ, hx⟩
      exact mem_biUnion hξ (mem_biUnion (mem_Iic.2 hγ) hx)
  have hoccl {t t' : Iio ν ×ₗ ℕ} (htt : t' ≤ t) {P P' W W'} (hP : ∀ s < t, P s = P' s)
      (hW : ∀ s < t, W s = W' s) : occ t' P W = occ t' P' W' := by
    ext ξ
    constructor
    · rintro ⟨s, hs, y, hy, hξ⟩
      exact ⟨s, hs, y, hP s (hs.trans_le htt) ▸ hy, hW s (hs.trans_le htt) ▸ hξ⟩
    · rintro ⟨s, hs, y, hy, hξ⟩
      exact ⟨s, hs, y, (hP s (hs.trans_le htt)).symm ▸ hy, (hW s (hs.trans_le htt)).symm ▸ hξ⟩
  have hblock (t : Iio ν ×ₗ ℕ) : toLex ((ofLex t).1, 0) ≤ t :=
    not_lt.1 fun h ↦ lt_irrefl _ (lt_block.1 h)
  obtain ⟨p, hp, -, hpD⟩ := exists_bookkeeping D hD fun t P P' W W' hP hW ↦ by
    have h1 : {x : Pt S ν | ∃ s < t, ∃ y ∈ P s, ∃ a ∈ F y (W s), x.val = insert a y.val} =
        {x | ∃ s < t, ∃ y ∈ P' s, ∃ a ∈ F y (W' s), x.val = insert a y.val} := by
      ext x
      constructor
      · rintro ⟨s, hs, y, hy, h⟩
        exact ⟨s, hs, y, hP s hs ▸ hy, hW s hs ▸ h⟩
      · rintro ⟨s, hs, y, hy, h⟩
        exact ⟨s, hs, y, (hP s hs).symm ▸ hy, (hW s hs).symm ▸ h⟩
    dsimp only [D]
    rw [h1, hoccl le_rfl hP hW, hoccl (hblock t) hP hW]
  refine ⟨p, hp, fun W hW ↦ ?_⟩
  let P (s : Iio ν ×ₗ ℕ) : Option (Pt S ν) := p s W
  let Pk (j : Ω₁) (y : Pt S ν) : Prop := ∃ s : Iio ν ×ₗ ℕ, (ofLex s).1.val < j ∧ y ∈ P s
  have hPk {j : Ω₁} {l : Iio ν} (hl : l.val < j) (m : ℕ) {y : Pt S ν}
      (hy : y ∈ D (toLex (l, m)) P W) : Pk j y := by
    obtain ⟨k, hk⟩ := hpD W l m y hy
    exact ⟨toLex (l, k), hl, hk⟩
  let O (j : Ω₁) : Set Ω₁ :=
    {ξ | ∃ s : Iio ν ×ₗ ℕ, (ofLex s).1.val < j ∧ ∃ y ∈ P s, ξ ∈ y.val ∪ F y (W s)}
  have hO (l : Iio ν) : O l.val = occ (toLex (l, 0)) P W := by
    ext ξ
    exact exists_congr fun s ↦ and_congr (lt_block (j := l)).symm Iff.rfl
  have key (x : Pt S ν) (hx : ∀ s, x ∉ W s) (j : Ω₁) (hj : ⊥ < j) (hjν : j ≤ ν) : ∃ α,
      Cof x.val α ∧ (∀ ρ, O j ⊆ Iio ρ ↔ α ≤ ρ) ∧ ¬ Pk j (cut x α) := by
    obtain ⟨β₀, hβ₀⟩ := OrdinalCombinatorics.exists_bound_of_countable x.countable
    have hne : ¬ Pk j (cut x β₀) := by
      rintro ⟨s, -, hs⟩
      have h1 : cut x β₀ = x := Subtype.ext (inter_eq_left.2 hβ₀)
      rw [h1] at hs
      exact hx s ((hW s).2 x hs)
    obtain ⟨α, hα, hmin⟩ := WellFounded.has_min
      (wellFounded_lt : WellFounded ((· < ·) : Ω₁ → Ω₁ → Prop)) {α | ¬ Pk j (cut x α)} ⟨β₀, hne⟩
    have hmin {β : Ω₁} (hβ : β < α) : Pk j (cut x β) := not_not.1 fun h ↦ hmin β h hβ
    have hcof : Cof x.val α := by
      refine ⟨?_, fun β hβ ↦ ?_⟩
      · rintro rfl
        refine hα (hPk (l := ⟨⊥, hj.trans_le hjν⟩) hj 0 (Or.inl (Or.inl (Or.inl ?_))))
        ext ξ
        exact ⟨fun h ↦ (not_lt_bot (mem_Iio.1 h.2)).elim, fun h ↦ h.elim⟩
      · by_contra hcon
        push Not at hcon
        by_cases hβx : β ∈ x.val
        · obtain ⟨s, hs, hsy⟩ := hmin hβ
          have h1 : ∃ a ∈ F (cut x β) (W s), Init (insert a (cut x β).val) x.val := by
            by_contra h
            push Not at h
            exact hx s (hFU _ _ (hW s).1 ((hW s).2 _ hsy) x (init_cut x.val β) h)
          obtain ⟨a, ha, hax⟩ := h1
          have hax' : a ∈ x.val := hax.1 (mem_insert _ _)
          have hβa : β ≤ a := not_lt.1 fun h ↦ hFn _ _ a ha ⟨hax', h⟩
          have h2 : a = β := by
            rcases hβa.lt_or_eq with h | h
            · rcases hax.2 a (mem_insert _ _) β hβx h with h' | h'
              · exact h'.symm
              · exact (lt_irrefl _ (mem_Iio.1 h'.2)).elim
            · exact h.symm
          subst h2
          refine hα (hPk (l := (ofLex s).1) hs ((ofLex s).2 + 1)
            (Or.inl (Or.inl (Or.inr ⟨s, ?_, cut x a, hsy, a, ha, ?_⟩))))
          · exact Prod.Lex.lt_iff.2 (Or.inr ⟨rfl, Nat.lt_succ_self _⟩)
          · ext ξ
            constructor
            · rintro ⟨hξ, hξα⟩
              rcases lt_trichotomy ξ a with h | h | h
              · exact Or.inr ⟨hξ, h⟩
              · exact Or.inl h
              · exact ((hcon ξ hξ h).not_gt hξα).elim
            · rintro (rfl | ⟨hξ, h⟩)
              · exact ⟨hβx, hβ⟩
              · exact ⟨hξ, (mem_Iio.1 h).trans hβ⟩
        · have h1 : cut x α = cut x β := by
            refine Subtype.ext (Set.ext fun ξ ↦ ⟨fun h ↦ ⟨h.1, ?_⟩, fun h ↦
              ⟨h.1, (mem_Iio.1 h.2).trans hβ⟩⟩)
            rcases lt_trichotomy ξ β with h2 | rfl | h2
            · exact h2
            · exact (hβx h.1).elim
            · exact ((hcon ξ h.1 h2).not_gt h.2).elim
          exact hα (h1.symm ▸ hmin hβ)
    refine ⟨α, hcof, fun ρ ↦ ⟨fun h ↦ not_lt.1 fun hρ ↦ ?_, fun h ξ hξ ↦ ?_⟩, hα⟩
    · obtain ⟨ξ, hξ, hρξ, hξα⟩ := hcof.2 ρ hρ
      obtain ⟨ξ', -, hξξ', hξ'α⟩ := hcof.2 ξ hξα
      obtain ⟨s, hs, hsy⟩ := hmin hξ'α
      exact (mem_Iio.1 (h ⟨s, hs, _, hsy, Or.inl ⟨hξ, hξξ'⟩⟩)).not_gt hρξ
    · refine mem_Iio.2 (lt_of_lt_of_le (not_le.1 fun hαξ ↦ ?_) h)
      obtain ⟨s, hs, y, hy, hξy⟩ := hξ
      refine hα (hPk (l := (ofLex s).1) hs ((ofLex s).2 + 1) (Or.inl (Or.inr
        ⟨ξ, ⟨s, ?_, y, hy, hξy⟩, α, hαξ, (level x hcof).imp id And.left⟩)))
      exact Prod.Lex.lt_iff.2 (Or.inr ⟨rfl, Nat.lt_succ_self _⟩)
  have hfin (x : Pt S ν) (hx : ∀ s, x ∉ W s) (hν : ⊥ < ν) : ∃ α, (∀ ρ, O ν ⊆ Iio ρ ↔ α ≤ ρ) ∧
      Top S ν α x.val := by
    have h1 (j : Ω₁) : ∃ α i, ⊥ < j → j ≤ ν → Cof x.val α ∧ (∀ ρ, O j ⊆ Iio ρ ↔ α ≤ ρ) ∧
        ¬ Pk j (cut x α) ∧ Lad S i α (x.val ∩ Iio α) ∧ (i < ν ∨ Top S ν α x.val) := by
      by_cases hj : ⊥ < j ∧ j ≤ ν
      · obtain ⟨α, h1, h2, h3⟩ := key x hx j hj.1 hj.2
        rcases level x h1 with ⟨i, hi, h4⟩ | ⟨h4, h5⟩
        · exact ⟨α, i, fun _ _ ↦ ⟨h1, h2, h3, h4, Or.inl hi⟩⟩
        · exact ⟨α, ν, fun _ _ ↦ ⟨h1, h2, h3, h4.lad, Or.inr (h5 ▸ h4)⟩⟩
      · exact ⟨⊥, ⊥, fun h h' ↦ (hj ⟨h, h'⟩).elim⟩
    choose α i hαi using h1
    have hlt {j j' : Ω₁} (hj : ⊥ < j) (hjj : j < j') (hj' : j' ≤ ν) : i j < i j' := by
      obtain ⟨h1, h2, h3, h4, -⟩ := hαi j hj (hjj.le.trans hj')
      obtain ⟨h1', h2', h3', h4', -⟩ := hαi j' (hj.trans hjj) hj'
      have hsub : O j ⊆ O j' := fun ξ ⟨s, hs, h⟩ ↦ ⟨s, hs.trans hjj, h⟩
      refine index_lt h4 h4' (((h2 _).1 (hsub.trans ((h2' _).2 le_rfl))).lt_of_ne fun he ↦ ?_)
      refine h3' (he ▸ hPk (l := ⟨j, hjj.trans_le hj'⟩) hjj 0 (Or.inr ?_))
      have h5 : lub (occ (toLex ((⟨j, hjj.trans_le hj'⟩ : Iio ν), 0)) P W) = α j := by
        refine le_antisymm ?_ ?_
        · refine (hlub _ (hocc _ _ _) _).1 ?_
          rw [← hO]
          exact (h2 _).2 le_rfl
        · refine (h2 _).1 ?_
          rw [hO ⟨j, hjj.trans_le hj'⟩]
          exact (hlub _ (hocc _ _ _) _).2 le_rfl
      change cut x (α j) ∈ Lv (lub (occ (toLex ((⟨j, hjj.trans_le hj'⟩ : Iio ν), 0)) P W))
      rw [h5]
      exact (level x h1).imp id And.left
    have hge (j : Ω₁) (hj : ⊥ < j) (hjν : j ≤ ν) : j ≤ i j := by
      by_contra h
      obtain ⟨j, ⟨hj, hjν, h⟩, hmin⟩ := WellFounded.has_min
        (wellFounded_lt : WellFounded ((· < ·) : Ω₁ → Ω₁ → Prop))
        {j | ⊥ < j ∧ j ≤ ν ∧ i j < j} ⟨j, hj, hjν, not_le.1 h⟩
      obtain ⟨h1, -, -, h4, -⟩ := hαi j hj hjν
      have h5 : ⊥ < i j := by
        refine bot_lt_iff_ne_bot.2 (h4.ne_bot ?_)
        obtain ⟨ξ, hξ, -, h6⟩ := h1.2 ⊥ (bot_lt_iff_ne_bot.2 h1.1)
        exact ⟨ξ, hξ, h6⟩
      exact hmin (i j) ⟨h5, h.le.trans hjν, hlt h5 h hjν⟩ h
    obtain ⟨-, h2, -, -, h5⟩ := hαi ν hν le_rfl
    exact ⟨α ν, h2, h5.resolve_left (hge ν hν le_rfl).not_gt⟩
  intro x x' hx hx'
  rcases eq_or_ne ν ⊥ with rfl | hν
  · have h1 (y : Pt S ⊥) : y.val = ∅ := by
      obtain ⟨y, ⟨i, hi, -⟩ | ⟨δ, hδ⟩⟩ := y
      · exact (not_lt_bot hi).elim
      · by_contra h
        exact hδ.lad.ne_bot (ne_empty_iff_nonempty.1 h) rfl
    exact Subtype.ext ((h1 x).trans (h1 x').symm)
  · have hν := bot_lt_iff_ne_bot.2 hν
    obtain ⟨α, h1, h2⟩ := hfin x hx hν
    obtain ⟨α', h1', h2'⟩ := hfin x' hx' hν
    have h3 : α = α' := le_antisymm ((h1 _).1 ((h1' _).2 le_rfl)) ((h1' _).1 ((h1 _).2 le_rfl))
    subst h3
    exact Subtype.ext (h2.2.trans h2'.2.symm)

/-- The tree of height `ν` can be covered in `ω · ν + 1` innings. -/
theorem points_tree (S : Ladders) (ν : Ω₁) :
    Points (WithTop (Iio ν ×ₗ ℕ)) (univ : Set (Pt S ν)) := by
  classical
  obtain ⟨p, hp, huniq⟩ := exists_strategy S ν
  let q (t : WithTop (Iio ν ×ₗ ℕ)) (W : WithTop (Iio ν ×ₗ ℕ) → Set (Pt S ν)) : Option (Pt S ν) :=
    match t with
    | some t => p t fun s ↦ W s
    | none => if h : ∃ x, ∀ s : Iio ν ×ₗ ℕ, x ∉ W s then some h.choose else none
  refine ⟨q, fun t W W' h ↦ ?_, fun _ _ _ _ ↦ mem_univ _, fun W hW x _ ↦ ?_⟩
  · cases t with
    | top =>
      have h1 : (fun s : Iio ν ×ₗ ℕ ↦ W s) = fun s : Iio ν ×ₗ ℕ ↦ W' s :=
        funext fun s ↦ h _ (WithTop.coe_lt_top s)
      have h2 (s : Iio ν ×ₗ ℕ) : W s = W' s := congrFun h1 s
      change (if h : ∃ x, ∀ s : Iio ν ×ₗ ℕ, x ∉ W s then some h.choose else none) =
        if h : ∃ x, ∀ s : Iio ν ×ₗ ℕ, x ∉ W' s then some h.choose else none
      simp only [h2]
    | coe t => exact hp t _ _ fun s hs ↦ h _ (WithTop.coe_lt_coe.2 hs)
  · by_contra hx
    have hx' (t) : x ∉ W t := fun h ↦ hx (mem_iUnion.2 ⟨t, h⟩)
    have h1 : ∃ x, ∀ s : Iio ν ×ₗ ℕ, x ∉ W s := ⟨x, fun s ↦ hx' s⟩
    have h2 : h1.choose ∈ q ⊤ W := Option.mem_def.2 (dite_eq_left h1)
    have h3 := huniq (fun s ↦ W s) (fun s ↦ hW s) h1.choose x h1.choose_spec fun s ↦ hx' s
    exact hx' ⊤ (h3 ▸ (hW ⊤).2 _ h2)

end TopologyByExample.OpenProblems.Resolved.LongTreeUpper
