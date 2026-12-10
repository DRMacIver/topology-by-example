/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp3190.Stage
public import TopologyByExample.Theorems.BernsteinRecursion
public import TopologyByExample.Theorems.CardinalityBounds
public import TopologyByExample.OpenProblems.Solutions.TbeOp4000.BernsteinCompact

/-!
# The construction of `X`

`exists_kernel` gives a set `K ⊆ ℝ` containing the rationals that meets every compact set of
size continuum and whose complement has size continuum, a modification of a Bernstein set.
Every `G_δ` set containing `K` then has countable complement (`compl_countable_of_kernel`).

`exists_construction` is the transfinite recursion of length continuum: at stage `a` it adds to
`K` and the points chosen so far one new point outside `K` lying in all `G_δ` sets and avoiding
all countable forbidden sets prescribed so far. The `G_δ` sets contain `K`, so they miss only
countably many points, and fewer than continuum many points are excluded at each stage.

`exists_space` combines this with `stage`: the resulting `X ⊇ ℚ` has no good code `c` with
`ℚ ⊆ range c.d ⊆ X`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3190

open TopologyByExample.BernsteinRecursion

/-- A set meeting every compact set of size continuum misses only countably many points of
the complement of any `G_δ` superset. -/
theorem compl_countable_of_kernel {K : Set ℝ} (hK : TbeOp4000.HitsCompact K) {G : Set ℝ}
    (hG : IsGδ G) (hKG : K ⊆ G) : Gᶜ.Countable := by
  obtain ⟨T, hTo, hTc, rfl⟩ := hG
  rw [compl_sInter]
  refine hTc.image _ |>.sUnion ?_
  rintro _ ⟨t, ht, rfl⟩
  have hcl : IsClosed tᶜ := (hTo t ht).isClosed_compl
  let := hcl.polishSpace
  have hc : Countable (tᶜ : Set ℝ) := by
    refine TbeOp4000.countable_of_hitsCompact hK continuous_subtypeVal
      Subtype.val_injective ?_
    convert countable_empty
    ext ⟨y, hy⟩
    simp only [mem_preimage, mem_empty_iff_false, iff_false]
    exact fun hyK ↦ hy (hKG hyK t ht)
  exact countable_coe_iff.mp hc

/-- The second coordinate sequence of the paired recursion is injective. -/
theorem second_injective {X : Type} (C : Index → Set X) (hC : ∀ a, #(C a) = continuum) :
    Function.Injective (fun a ↦ (pairs C hC a).2) := by
  intro a b he
  rcases lt_trichotomy a b with h | h | h
  · exact False.elim (((pairs_spec C hC b).2.2.2 a h).2.2.2 he.symm)
  · exact h
  · exact False.elim (((pairs_spec C hC a).2.2.2 b h).2.2.2 he)

/-- A modified Bernstein set: it contains the rationals, meets every compact set of size
continuum, and its complement has size continuum. -/
theorem exists_kernel : ∃ K : Set ℝ, range ((↑) : ℚ → ℝ) ⊆ K ∧ TbeOp4000.HitsCompact K ∧
    #(Kᶜ : Set ℝ) = continuum := by
  classical
  let F := {L : NonemptyCompacts ℝ // continuum ≤ #(L : Set ℝ)}
  have hne : Nonempty F := by
    refine ⟨⟨⟨⟨Icc 0 1, isCompact_Icc⟩, nonempty_Icc.mpr zero_le_one⟩, ?_⟩⟩
    change continuum ≤ #(Icc (0 : ℝ) 1)
    rw [Cardinal.mk_Icc_real zero_lt_one]
  have hcard : #F ≤ #Index := by
    rw [cardinal_index]
    exact (mk_subtype_le _).trans cardinal_mk_le_continuum_of_secondCountable_t0
  obtain ⟨e⟩ := hcard
  let enum := Function.invFun e
  have hon : Function.Surjective enum := (Function.leftInverse_invFun e.injective).surjective
  let C (a : Index) : Set ℝ := ((enum a).val : Set ℝ)
  have hC (a : Index) : #(C a) = continuum :=
    le_antisymm ((mk_set_le _).trans Cardinal.mk_real.le) (enum a).property
  let p := pairs C hC
  refine ⟨range (fun a ↦ (p a).1) ∪ range ((↑) : ℚ → ℝ), subset_union_right, ?_, ?_⟩
  · intro L hL
    obtain ⟨a, ha⟩ := hon ⟨L, hL⟩
    have he : C a = L := congrArg (fun t : F ↦ ((t.val : NonemptyCompacts ℝ) : Set ℝ)) ha
    exact ⟨(p a).1, Or.inl ⟨a, rfl⟩, he ▸ (pairs_spec C hC a).1⟩
  · refine le_antisymm ((mk_set_le _).trans Cardinal.mk_real.le) ?_
    let R := range (fun a ↦ (p a).2)
    have hR : #R = continuum := by
      rw [mk_range_eq _ (second_injective C hC), cardinal_index]
    have hsub : R \ range ((↑) : ℚ → ℝ) ⊆ (range (fun a ↦ (p a).1) ∪ range ((↑) : ℚ → ℝ))ᶜ := by
      rintro y ⟨hyR, hyQ⟩ (hy | hy)
      · exact disjoint_left.mp (disjoint_ranges C hC) hy hyR
      · exact hyQ hy
    refine le_trans ?_ (mk_le_mk_of_subset hsub)
    by_contra hlt
    push Not at hlt
    have hQ : #(range ((↑) : ℚ → ℝ)) < continuum :=
      mk_range_le.trans_lt (by simp [Cardinal.aleph0_lt_continuum])
    have : #R < continuum := by
      calc #R ≤ #((R \ range ((↑) : ℚ → ℝ)) ∪ range ((↑) : ℚ → ℝ) : Set ℝ) :=
            mk_le_mk_of_subset (fun y hy ↦ by
              by_cases h : y ∈ range ((↑) : ℚ → ℝ)
              · exact Or.inr h
              · exact Or.inl ⟨hy, h⟩)
        _ ≤ #(R \ range ((↑) : ℚ → ℝ) : Set ℝ) + #(range ((↑) : ℚ → ℝ)) := mk_union_le _ _
        _ < continuum := add_lt_of_lt aleph0_le_continuum hlt hQ
    exact this.ne hR

/-- Every initial segment `Iic a` has fewer than continuum many elements. -/
theorem cardinal_Iic_lt (a : Index) : #(Iic a) < continuum := by
  rw [← insert_Iio]
  exact mk_insert_le.trans_lt (add_one_lt_of_lt aleph0_le_continuum (cardinal_initial a))

/-- The points available at a stage: those of the earlier stages, below a given stage. -/
def prevSet (K : Set ℝ) {a : Index} (old : ∀ b, b < a → ℝ) (b : Index) : Set ℝ :=
  K ∪ {y | ∃ c, ∃ hc : c < a, c < b ∧ old c hc = y}

section Recursion

variable (K : Set ℝ) (st : Index → Set ℝ → Set ℝ × Set ℝ)

/-- The step of the recursion: a point outside `K` and outside a set of size below continuum. -/
theorem exists_step (hK : ∀ G, IsGδ G → K ⊆ G → Gᶜ.Countable) (hKc : #(Kᶜ : Set ℝ) = continuum)
    (hst : ∀ a A, K ⊆ A → IsGδ (st a A).1 ∧ A ⊆ (st a A).1 ∧ (st a A).2.Countable)
    (a : Index) (old : ∀ b, b < a → ℝ) :
    ∃ x, x ∉ K ∧ (∀ b ≤ a, x ∈ (st b (prevSet K old b)).1 ∧ x ∉ (st b (prevSet K old b)).2) ∧
      ∀ c (hc : c < a), x ≠ old c hc := by
  let M : Set ℝ := (⋃ b : Iic a, ((st b (prevSet K old b)).1ᶜ ∪ (st b (prevSet K old b)).2)) ∪
    range (fun c : Iio a ↦ old c c.property)
  have hKp (b : Index) : K ⊆ prevSet K old b := subset_union_left
  have hcount (b : Index) :
      #(((st b (prevSet K old b)).1ᶜ ∪ (st b (prevSet K old b)).2 : Set ℝ)) ≤ ℵ₀ := by
    obtain ⟨hG, hAG, hT⟩ := hst b _ (hKp b)
    exact mk_le_aleph0_iff.mpr ((hK _ hG ((hKp b).trans hAG)).union hT).to_subtype
  have hM : #M < continuum := by
    refine (mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum ?_
      (mk_range_le.trans_lt (cardinal_initial a)))
    calc _ ≤ Cardinal.sum (fun b : Iic a ↦
          #(((st b (prevSet K old b)).1ᶜ ∪ (st b (prevSet K old b)).2 : Set ℝ))) :=
          mk_iUnion_le_sum_mk
      _ ≤ Cardinal.sum (fun _ : Iic a ↦ ℵ₀) := sum_le_sum _ _ fun b ↦ hcount b
      _ = #(Iic a) * ℵ₀ := by rw [sum_const, lift_id, lift_aleph0]
      _ < continuum := mul_lt_of_lt aleph0_le_continuum (cardinal_Iic_lt a)
          aleph0_lt_continuum
  obtain ⟨x, hxK, hxM⟩ := exists_outside hKc hM
  refine ⟨x, hxK, fun b hb ↦ ?_, fun c hc he ↦ hxM (Or.inr ⟨⟨c, hc⟩, he.symm⟩)⟩
  have h := fun h' ↦ hxM (Or.inl (mem_iUnion.mpr ⟨⟨b, hb⟩, h'⟩))
  simp only [mem_union, mem_compl_iff] at h
  tauto

/-- The transfinite construction: a set `X ⊇ K` that, for each stage `a`, is a proper
enlargement of some `A ⊇ K` inside the prescribed `G_δ` set and avoiding the prescribed
countable set. -/
theorem exists_construction (hK : ∀ G, IsGδ G → K ⊆ G → Gᶜ.Countable)
    (hKc : #(Kᶜ : Set ℝ) = continuum)
    (hst : ∀ a A, K ⊆ A → IsGδ (st a A).1 ∧ A ⊆ (st a A).1 ∧ (st a A).2.Countable ∧
      Disjoint A (st a A).2) :
    ∃ X : Set ℝ, K ⊆ X ∧ ∀ a, ∃ A, K ⊆ A ∧ A ⊆ X ∧ (∃ x ∈ X, x ∉ A) ∧ X ⊆ (st a A).1 ∧
      Disjoint X (st a A).2 := by
  have hst' : ∀ a A, K ⊆ A → IsGδ (st a A).1 ∧ A ⊆ (st a A).1 ∧ (st a A).2.Countable :=
    fun a A h ↦ ⟨(hst a A h).1, (hst a A h).2.1, (hst a A h).2.2.1⟩
  let x : Index → ℝ := wellFounded_lt.fix fun a old ↦ (exists_step K st hK hKc hst' a old).choose
  have hx (a : Index) : x a = (exists_step K st hK hKc hst' a (fun b _ ↦ x b)).choose := by
    simp only [x]; rw [WellFounded.fix_eq]
  let A (b : Index) : Set ℝ := K ∪ x '' Iio b
  have hprev {a b : Index} (hb : b ≤ a) : prevSet K (fun c (_ : c < a) ↦ x c) b = A b := by
    ext y
    simp only [prevSet, A, mem_union, mem_ofPred_eq, mem_image, mem_Iio]
    constructor
    · rintro (h | ⟨c, _, hcb, rfl⟩)
      · exact Or.inl h
      · exact Or.inr ⟨c, hcb, rfl⟩
    · rintro (h | ⟨c, hcb, rfl⟩)
      · exact Or.inl h
      · exact Or.inr ⟨c, hcb.trans_le hb, hcb, rfl⟩
  have hspec (a : Index) : x a ∉ K ∧ (∀ b ≤ a, x a ∈ (st b (A b)).1 ∧ x a ∉ (st b (A b)).2) ∧
      ∀ c < a, x a ≠ x c := by
    have h := (exists_step K st hK hKc hst' a (fun b _ ↦ x b)).choose_spec
    rw [← hx] at h
    refine ⟨h.1, fun b hb ↦ ?_, fun c hc ↦ h.2.2 c hc⟩
    rw [← hprev hb]
    exact h.2.1 b hb
  refine ⟨K ∪ range x, subset_union_left, fun a ↦ ⟨A a, subset_union_left, ?_, ?_, ?_, ?_⟩⟩
  · exact union_subset_union_right _ (image_subset_range _ _)
  · refine ⟨x a, Or.inr ⟨a, rfl⟩, ?_⟩
    rintro (h | ⟨c, hc, he⟩)
    · exact (hspec a).1 h
    · exact (hspec a).2.2 c hc he.symm
  · obtain ⟨_, hAG, _, _⟩ := hst a (A a) subset_union_left
    rintro y (hy | ⟨b, rfl⟩)
    · exact hAG (Or.inl hy)
    · rcases lt_or_ge b a with hba | hab
      · exact hAG (Or.inr ⟨b, hba, rfl⟩)
      · exact ((hspec b).2.1 a hab).1
  · obtain ⟨_, _, _, hAT⟩ := hst a (A a) subset_union_left
    rw [disjoint_left]
    rintro y (hy | ⟨b, rfl⟩)
    · exact disjoint_left.mp hAT (Or.inl hy)
    · rcases lt_or_ge b a with hba | hab
      · exact disjoint_left.mp hAT (Or.inr ⟨b, hba, rfl⟩)
      · exact ((hspec b).2.1 a hab).2

end Recursion

/-- There is a set `X ⊆ ℝ` containing the rationals for which no code `c` with
`ℚ ⊆ range c.d ⊆ X` is good. -/
theorem exists_space : ∃ X : Set ℝ, range ((↑) : ℚ → ℝ) ⊆ X ∧ ∀ c : Code,
    range c.d ⊆ X → range ((↑) : ℚ → ℝ) ⊆ range c.d → ¬ Good c X := by
  classical
  obtain ⟨K, hQK, hK, hKc⟩ := exists_kernel
  have hKd : ∀ A, K ⊆ A → Dense A := fun A hA ↦
    Rat.denseRange_cast.mono (hQK.trans hA)
  have hcode : Nonempty Code :=
    ⟨⟨fun _ ↦ 0, fun _ ↦ ∅, ∅, MeasurableSet.empty⟩⟩
  have hcard : #Code ≤ #Index := by rw [cardinal_index]; exact cardinal_code_le
  obtain ⟨e⟩ := hcard
  let enum := Function.invFun e
  have hon : Function.Surjective enum := (Function.leftInverse_invFun e.injective).surjective
  let st (a : Index) (A : Set ℝ) : Set ℝ × Set ℝ :=
    if h : Dense A then ((stage (enum a) h).choose, (stage (enum a) h).choose_spec.choose)
    else (univ, ∅)
  have hst (a : Index) (A : Set ℝ) (hA : K ⊆ A) : st a A =
      ((stage (enum a) (hKd A hA)).choose, (stage (enum a) (hKd A hA)).choose_spec.choose) := by
    simp only [st, hKd A hA, dite_true]
  obtain ⟨X, hKX, hX⟩ := exists_construction K st (fun G hG hKG ↦
    compl_countable_of_kernel hK hG hKG) hKc (fun a A hA ↦ by
      rw [hst a A hA]
      exact ⟨(stage (enum a) (hKd A hA)).choose_spec.choose_spec.1,
        (stage (enum a) (hKd A hA)).choose_spec.choose_spec.2.1,
        (stage (enum a) (hKd A hA)).choose_spec.choose_spec.2.2.1,
        (stage (enum a) (hKd A hA)).choose_spec.choose_spec.2.2.2.1⟩)
  refine ⟨X, hQK.trans hKX, fun c hdX hQd ↦ ?_⟩
  obtain ⟨a, rfl⟩ := hon c
  obtain ⟨A, hKA, hAX, hnew, hXG, hXT⟩ := hX a
  rw [hst a A hKA] at hXG hXT
  exact (stage (enum a) (hKd A hKA)).choose_spec.choose_spec.2.2.2.2 X hAX hXG hXT hnew hdX hQd

end TopologyByExample.OpenProblems.Solutions.TbeOp3190
