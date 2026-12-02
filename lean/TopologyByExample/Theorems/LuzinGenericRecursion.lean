/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinGeneric

/-!
# The persistent-cover recursion for the generic Luzin set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.LuzinGeneric
variable {X : Type} [TopologicalSpace X]

/-- A recursion stage stores a new point and an open family selected at that stage. -/
structure Stage (X : Type) [TopologicalSpace X] where
  /-- The newly adjoined point. -/
  point : X
  /-- The selected countable family. -/
  cover : ℕ → Opens X

/-- The seed and all points selected strictly before a stage. -/
def initialSet (S : Set X) (a : OmegaOne) (old : ∀ b, b < a → Stage X) : Set X :=
  S ∪ range (fun b : Iio a ↦ (old b b.property).point)

/-- The initial set at every stage is countable. -/
theorem countable_initialSet {S : Set X} (hS : S.Countable) (a : OmegaOne)
    (old : ∀ b, b < a → Stage X) : (initialSet S a old).Countable := by
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  exact hS.union (countable_range _)

/-- A dense seed makes every initial set dense. -/
theorem dense_initialSet {S : Set X} (hS : Dense S) (a : OmegaOne)
    (old : ∀ b, b < a → Stage X) : Dense (initialSet S a old) :=
  hS.mono subset_union_left

/-- Choose an open selection if the input covers the initial set; otherwise use the whole space. -/
def selectedCover (S : Set X) (hS : S.Countable) (V : OpenSequences X) : ℕ → Opens X := by
  classical
  exact if h : ∀ n, OmegaCovers (fun k ↦ (V n k : Set X)) S then
    fun n ↦ V n ((exists_selection hS (fun n k ↦ (V n k : Set X)) h).choose n)
  else fun _ ↦ ⊤

/-- The selected family always covers every finite subset of the initial set. -/
theorem selectedCover_covers (S : Set X) (hS : S.Countable) (V : OpenSequences X) :
    OmegaCovers (fun n ↦ (selectedCover S hS V n : Set X)) S := by
  unfold selectedCover
  split
  · rename_i h
    exact (exists_selection hS (fun n k ↦ (V n k : Set X)) h).choose_spec
  · intro A _
    exact ⟨0, subset_univ _⟩

/-- For a genuine input sequence the selected family chooses one member at each index. -/
theorem selectedCover_selection (S : Set X) (hS : S.Countable) (V : OpenSequences X)
    (hV : ∀ n, OmegaCovers (fun k ↦ (V n k : Set X)) S) :
    ∃ k : ℕ → ℕ, ∀ n, selectedCover S hS V n = V n (k n) := by
  simp only [selectedCover, dite_eq_left hV]
  exact ⟨_, fun _ ↦ rfl⟩

/-- One stage preserves earlier selections, makes a new selection, and avoids old constraints. -/
theorem exists_stage [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (S : Set X) (hSc : S.Countable) (hSd : Dense S)
    (F : OmegaOne → ClosedNowhereDense X) (V : OmegaOne → OpenSequences X)
    (a : OmegaOne) (old : ∀ b, b < a → Stage X)
    (hold : ∀ b (hb : b < a), OmegaCovers
      (fun n ↦ ((old b hb).cover n : Set X)) (initialSet S a old)) :
    ∃ p : Stage X,
      p.cover = selectedCover (initialSet S a old) (countable_initialSet hSc a old) (V a) ∧
      (∀ b ≤ a, p.point ∉ (F b).val) ∧ p.point ∉ initialSet S a old ∧
      OmegaCovers (fun n ↦ (p.cover n : Set X)) (insert p.point (initialSet S a old)) ∧
      ∀ b (hb : b < a), OmegaCovers (fun n ↦ ((old b hb).cover n : Set X))
        (insert p.point (initialSet S a old)) := by
  let : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
  let : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  let T := initialSet S a old
  have hTc : T.Countable := countable_initialSet hSc a old
  let W := selectedCover T hTc (V a)
  let U : Option (Iio a) → ℕ → Set X := fun i n ↦ match i with
    | none => W n
    | some b => (old b b.property).cover n
  have hUo : ∀ i n, IsOpen (U i n) := by
    intro i n
    cases i with
    | none => exact (W n).isOpen
    | some b => exact ((old b b.property).cover n).isOpen
  have hUc : ∀ i, OmegaCovers (U i) T := by
    intro i
    cases i with
    | none => exact selectedCover_covers T hTc (V a)
    | some b => exact hold b b.property
  let M : Set X := (⋃ b : Iic a, (F b).val) ∪ T
  have hM : IsMeagre M :=
    (isMeagre_iUnion fun b : Iic a ↦ (F b).property.2.isMeagre).union
      (LuzinCH.isMeagre_of_countable hTc)
  obtain ⟨x, hx, hpres⟩ := exists_extension hTc (dense_initialSet hSd a old) U hUo hUc hM
  refine ⟨⟨x, W⟩, rfl, ?_, ?_, hpres none, ?_⟩
  · intro b hb hf
    exact hx (Or.inl (mem_iUnion.mpr ⟨⟨b, hb⟩, hf⟩))
  · exact fun h ↦ hx (Or.inr h)
  · intro b hb
    exact hpres (some ⟨b, hb⟩)

/-- A persistent finite-subset cover also covers the union at a limit stage. -/
theorem covers_past {S : Set X} (p : OmegaOne → Stage X) {a b : OmegaOne} (hba : b < a)
    (U : ℕ → Set X)
    (hU : ∀ c, b ≤ c → c < a → OmegaCovers U (S ∪ (fun d ↦ (p d).point) '' Iic c)) :
    OmegaCovers U (initialSet S a (fun c _ ↦ p c)) := by
  let T : Ico b a → Set X := fun c ↦ S ∪ (fun d ↦ (p d).point) '' Iic c
  let : Nonempty (Ico b a) := ⟨⟨b, le_rfl, hba⟩⟩
  have hT : Directed (· ⊆ ·) T := by
    intro c d
    refine ⟨⟨max c.val d.val, le_trans c.property.1 (le_max_left _ _),
      max_lt c.property.2 d.property.2⟩, ?_, ?_⟩
    · exact union_subset_union_right _ (image_mono (Iic_subset_Iic.mpr (le_max_left _ _)))
    · exact union_subset_union_right _ (image_mono (Iic_subset_Iic.mpr (le_max_right _ _)))
  have he : initialSet S a (fun c _ ↦ p c) = ⋃ c, T c := by
    ext x
    constructor
    · rintro (hx | ⟨c, rfl⟩)
      · exact mem_iUnion.mpr ⟨⟨b, le_rfl, hba⟩, Or.inl hx⟩
      · exact mem_iUnion.mpr ⟨⟨max b c.val, le_max_left _ _, max_lt hba c.property⟩,
          Or.inr ⟨c.val, by change c.val ≤ max b c.val; exact le_max_right _ _, rfl⟩⟩
    · intro hx
      obtain ⟨c, hc⟩ := mem_iUnion.mp hx
      rcases hc with hx | ⟨d, hd, rfl⟩
      · exact Or.inl hx
      · exact Or.inr ⟨⟨d, lt_of_le_of_lt hd c.property.2⟩, rfl⟩
  rw [he]
  exact omegaCovers_iUnion T hT fun c ↦ hU c c.property.1 c.property.2

/-- The set through a stage is obtained by adjoining that stage to its initial set. -/
theorem through_eq_insert (S : Set X) (p : OmegaOne → Stage X) (a : OmegaOne) :
    S ∪ (fun b ↦ (p b).point) '' Iic a =
      insert (p a).point (initialSet S a (fun b _ ↦ p b)) := by
  have he : (fun b ↦ (p b).point) '' Iio a =
      range (fun b : Iio a ↦ (p b).point) := by
    ext x
    simp
  rw [← insert_Iio, image_insert_eq, union_insert, he]
  rfl

/-- The transfinite point-and-cover recursion. -/
def stages [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (S : Set X) (hSc : S.Countable) (hSd : Dense S)
    (F : OmegaOne → ClosedNowhereDense X) (V : OmegaOne → OpenSequences X) :
    OmegaOne → Stage X := by
  classical
  exact wellFounded_lt.fix fun a old ↦
    if hold : ∀ b (hb : b < a), OmegaCovers
        (fun n ↦ ((old b hb).cover n : Set X)) (initialSet S a old) then
      (exists_stage S hSc hSd F V a old hold).choose
    else ⟨Classical.choice inferInstance, fun _ ↦ ⊤⟩

/-- Every selected cover persists on the whole set of points through every later stage. -/
theorem stages_covers [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (S : Set X) (hSc : S.Countable) (hSd : Dense S)
    (F : OmegaOne → ClosedNowhereDense X) (V : OmegaOne → OpenSequences X)
    (a : OmegaOne) : ∀ b ≤ a,
    OmegaCovers (fun n ↦ ((stages S hSc hSd F V b).cover n : Set X))
      (S ∪ (fun c ↦ (stages S hSc hSd F V c).point) '' Iic a) := by
  classical
  induction a using (wellFounded_lt (α := OmegaOne)).induction with
  | h a ih =>
    let p := stages S hSc hSd F V
    have hold : ∀ b (hb : b < a), OmegaCovers (fun n ↦ ((p b).cover n : Set X))
        (initialSet S a (fun c _ ↦ p c)) := by
      intro b hb
      apply covers_past p hb
      intro c hbc hca
      exact ih c hca b hbc
    have he : p a = (exists_stage S hSc hSd F V a (fun b _ ↦ p b) hold).choose := by
      change stages S hSc hSd F V a = _
      rw [stages, WellFounded.fix_eq]
      change (if h : ∀ b (hb : b < a), OmegaCovers
        (fun n ↦ ((p b).cover n : Set X)) (initialSet S a (fun c _ ↦ p c))
        then (exists_stage S hSc hSd F V a (fun b _ ↦ p b) h).choose
        else _) = _
      rw [dite_eq_left hold]
    have hs := (exists_stage S hSc hSd F V a (fun b _ ↦ p b) hold).choose_spec
    rw [← he] at hs
    intro b hb
    rw [through_eq_insert]
    rcases eq_or_lt_of_le hb with rfl | hba
    · exact hs.2.2.2.1
    · exact hs.2.2.2.2 b hba

/-- Each stage makes the prescribed selection and avoids all earlier forbidden sets and points. -/
theorem stages_spec [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (S : Set X) (hSc : S.Countable) (hSd : Dense S)
    (F : OmegaOne → ClosedNowhereDense X) (V : OmegaOne → OpenSequences X)
    (a : OmegaOne) :
    let p := stages S hSc hSd F V
    (p a).cover = selectedCover (initialSet S a (fun b _ ↦ p b))
      (countable_initialSet hSc a (fun b _ ↦ p b)) (V a) ∧
    (∀ b ≤ a, (p a).point ∉ (F b).val) ∧
    (p a).point ∉ initialSet S a (fun b _ ↦ p b) := by
  classical
  let p := stages S hSc hSd F V
  have hold : ∀ b (hb : b < a), OmegaCovers (fun n ↦ ((p b).cover n : Set X))
      (initialSet S a (fun c _ ↦ p c)) := by
    intro b hb
    apply covers_past p hb
    intro c hbc hca
    exact stages_covers S hSc hSd F V c b hbc
  have he : p a = (exists_stage S hSc hSd F V a (fun b _ ↦ p b) hold).choose := by
    change stages S hSc hSd F V a = _
    rw [stages, WellFounded.fix_eq]
    change (if h : ∀ b (hb : b < a), OmegaCovers
      (fun n ↦ ((p b).cover n : Set X)) (initialSet S a (fun c _ ↦ p c))
      then (exists_stage S hSc hSd F V a (fun b _ ↦ p b) h).choose
      else _) = _
    rw [dite_eq_left hold]
  have hs := (exists_stage S hSc hSd F V a (fun b _ ↦ p b) hold).choose_spec
  rw [← he] at hs
  exact ⟨hs.1, hs.2.1, hs.2.2.1⟩

/-- Distinct stages choose distinct points. -/
theorem stages_point_injective [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (S : Set X) (hSc : S.Countable) (hSd : Dense S)
    (F : OmegaOne → ClosedNowhereDense X) (V : OmegaOne → OpenSequences X) :
    Function.Injective (fun a ↦ (stages S hSc hSd F V a).point) := by
  have hn : ∀ a b, b < a →
      (stages S hSc hSd F V a).point ≠ (stages S hSc hSd F V b).point := by
    intro a b hb he
    apply (stages_spec S hSc hSd F V a).2.2
    exact Or.inr ⟨⟨b, hb⟩, he.symm⟩
  intro a b he
  rcases lt_trichotomy a b with h | h | h
  · exact False.elim (hn b a h he.symm)
  · exact h
  · exact False.elim (hn a b h he)

/-- The resulting set, including the countable seed, is Luzin. -/
theorem stages_isLuzinSet [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (S : Set X) (hSc : S.Countable) (hSd : Dense S)
    (F : OmegaOne → ClosedNowhereDense X) (hF : Function.Surjective F)
    (V : OmegaOne → OpenSequences X) :
    IsLuzinSet (S ∪ range (fun a ↦ (stages S hSc hSd F V a).point)) := by
  have hL := LuzinCH.isLuzinSet_range_of_avoidance F hF _
    (stages_point_injective S hSc hSd F V)
    (fun a b hb ↦ (stages_spec S hSc hSd F V a).2.1 b hb)
  constructor
  · intro hc
    exact hL.not_countable (hc.mono subset_union_right)
  · intro M hM
    rw [union_inter_distrib_right]
    exact (hSc.mono inter_subset_left).union (hL.countable_inter M hM)

/-- Every selected family covers every finite subset of the final set. -/
theorem stages_covers_total [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (S : Set X) (hSc : S.Countable) (hSd : Dense S)
    (F : OmegaOne → ClosedNowhereDense X) (V : OmegaOne → OpenSequences X)
    (b : OmegaOne) :
    OmegaCovers (fun n ↦ ((stages S hSc hSd F V b).cover n : Set X))
      (S ∪ range (fun c ↦ (stages S hSc hSd F V c).point)) := by
  let p := stages S hSc hSd F V
  let T : Ici b → Set X := fun c ↦ S ∪ (fun d ↦ (p d).point) '' Iic c
  let : Nonempty (Ici b) := ⟨⟨b, by change b ≤ b; exact le_rfl⟩⟩
  have hT : Directed (· ⊆ ·) T := by
    intro c d
    refine ⟨⟨max c.val d.val, by
      change b ≤ max c.val d.val
      exact le_trans c.property (le_max_left _ _)⟩, ?_, ?_⟩
    · exact union_subset_union_right _ (image_mono (Iic_subset_Iic.mpr (le_max_left _ _)))
    · exact union_subset_union_right _ (image_mono (Iic_subset_Iic.mpr (le_max_right _ _)))
  have he : S ∪ range (fun c ↦ (p c).point) = ⋃ c, T c := by
    ext x
    constructor
    · rintro (hx | ⟨c, rfl⟩)
      · exact mem_iUnion.mpr ⟨⟨b, by change b ≤ b; exact le_rfl⟩, Or.inl hx⟩
      · exact mem_iUnion.mpr ⟨⟨max b c, by change b ≤ max b c; exact le_max_left _ _⟩,
          Or.inr ⟨c, by change c ≤ max b c; exact le_max_right _ _, rfl⟩⟩
    · intro hx
      obtain ⟨c, hc⟩ := mem_iUnion.mp hx
      rcases hc with hx | ⟨d, _, rfl⟩
      · exact Or.inl hx
      · exact Or.inr ⟨d, rfl⟩
  change OmegaCovers _ (S ∪ range (fun c ↦ (p c).point))
  rw [he]
  exact omegaCovers_iUnion T hT fun c ↦ stages_covers S hSc hSd F V c b c.property

/-- Surjective bookkeeping gives the selection principle for every ambient open sequence. -/
theorem stages_selection [T1Space X] [PerfectSpace X] [BaireSpace X] [Nonempty X]
    (S : Set X) (hSc : S.Countable) (hSd : Dense S)
    (F : OmegaOne → ClosedNowhereDense X) (V : OmegaOne → OpenSequences X)
    (hV : Function.Surjective V) (W : OpenSequences X)
    (hW : ∀ n, OmegaCovers (fun k ↦ (W n k : Set X))
      (S ∪ range (fun c ↦ (stages S hSc hSd F V c).point))) :
    ∃ k : ℕ → ℕ, OmegaCovers (fun n ↦ (W n (k n) : Set X))
      (S ∪ range (fun c ↦ (stages S hSc hSd F V c).point)) := by
  obtain ⟨a, rfl⟩ := hV W
  let p := stages S hSc hSd F V
  have hi : initialSet S a (fun b _ ↦ p b) ⊆ S ∪ range (fun b ↦ (p b).point) := by
    rintro x (hx | ⟨b, rfl⟩)
    · exact Or.inl hx
    · exact Or.inr ⟨b.val, rfl⟩
  have hWa : ∀ n, OmegaCovers (fun k ↦ (V a n k : Set X))
      (initialSet S a (fun b _ ↦ p b)) := fun n A hA ↦ hW n A (hA.trans hi)
  obtain ⟨k, hk⟩ := selectedCover_selection _ (countable_initialSet hSc a _) (V a) hWa
  have hc := stages_covers_total S hSc hSd F V a
  have he : ∀ n, (p a).cover n = V a n (k n) := by
    intro n
    rw [(stages_spec S hSc hSd F V a).1]
    exact hk n
  refine ⟨k, ?_⟩
  simpa only [← he] using hc

end TopologyByExample.LuzinGeneric
