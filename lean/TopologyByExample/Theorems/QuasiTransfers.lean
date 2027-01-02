/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiDefs

/-!
# Sums, products and subspaces of quasi-metrizable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CompatibleQuasiMetric

/-- Restriction along a topological embedding. -/
def pullback (q : CompatibleQuasiMetric Y) {f : X → Y} (hf : IsEmbedding f) :
    CompatibleQuasiMetric X where
  d x y := q.d (f x) (f y)
  nonneg x y := q.nonneg _ _
  self x := q.self _
  sep x y h k := hf.injective (q.sep _ _ h k)
  triangle x y z := q.triangle _ _ _
  basis x := by
    rw [hf.nhds_eq_comap]
    exact (q.basis _).comap _

/-- Symmetric limits of sequences in a closed subspace stay in the subspace. -/
theorem SmythComplete.pullback {q : CompatibleQuasiMetric Y} (hq : q.SmythComplete)
    {f : X → Y} (hf : IsClosedEmbedding f) : (q.pullback hf.toIsEmbedding).SmythComplete := by
  intro u hu
  obtain ⟨y, hy⟩ := hq (f ∘ u) hu
  have ht : Tendsto (f ∘ u) atTop (𝓝 y) :=
    (q.basis y).tendsto_right_iff.mpr fun ε hε ↦ (hy ε hε).mono fun _ h ↦ h.1
  obtain ⟨x, rfl⟩ := hf.isClosed_range.mem_of_tendsto ht
    (Eventually.of_forall fun i ↦ mem_range_self (f := f) (u i))
  exact ⟨x, hy⟩

/-- Maximum of the two coordinate distances. -/
noncomputable def prod (q : CompatibleQuasiMetric X) (r : CompatibleQuasiMetric Y) :
    CompatibleQuasiMetric (X × Y) where
  d x y := max (q.d x.1 y.1) (r.d x.2 y.2)
  nonneg x y := le_max_of_le_left (q.nonneg _ _)
  self x := by simp [q.self, r.self]
  sep x y h k := by
    have aux {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : max a b = 0) :
        a = 0 ∧ b = 0 := by
      obtain ⟨h₁, h₂⟩ := max_le_iff.mp h.le
      exact ⟨h₁.antisymm ha, h₂.antisymm hb⟩
    obtain ⟨h₁, h₂⟩ := aux (q.nonneg _ _) (r.nonneg _ _) h
    obtain ⟨k₁, k₂⟩ := aux (q.nonneg _ _) (r.nonneg _ _) k
    exact Prod.ext (q.sep _ _ h₁ k₁) (r.sep _ _ h₂ k₂)
  triangle x y z := max_le
    ((q.triangle _ _ _).trans (add_le_add (le_max_left _ _) (le_max_left _ _)))
    ((r.triangle _ _ _).trans (add_le_add (le_max_right _ _) (le_max_right _ _)))
  basis x := by
    constructor
    intro s
    rw [mem_nhds_prod_iff]
    constructor
    · rintro ⟨u, hu, v, hv, huv⟩
      obtain ⟨a, ha, hua⟩ := (q.basis _).mem_iff.mp hu
      obtain ⟨b, hb, hvb⟩ := (r.basis _).mem_iff.mp hv
      refine ⟨min a b, lt_min ha hb, fun y hy ↦ ?_⟩
      change max (q.d x.1 y.1) (r.d x.2 y.2) < min a b at hy
      refine huv ⟨hua ?_, hvb ?_⟩
      · exact ((max_lt_iff.mp hy).1.trans_le (min_le_left _ _))
      · exact ((max_lt_iff.mp hy).2.trans_le (min_le_right _ _))
    · rintro ⟨ε, hε, h⟩
      exact ⟨_, (q.basis _).mem_of_mem hε, _, (r.basis _).mem_of_mem hε,
        fun y hy ↦ h (show max (q.d x.1 y.1) (r.d x.2 y.2) < ε from max_lt hy.1 hy.2)⟩

/-- Forward Cauchy sequences have coordinatewise symmetric limits. -/
theorem SmythComplete.prod {q : CompatibleQuasiMetric X} {r : CompatibleQuasiMetric Y}
    (hq : q.SmythComplete) (hr : r.SmythComplete) : (q.prod r).SmythComplete := by
  intro u hu
  have h (ε : ℝ) (hε : 0 < ε) := hu ε hε
  simp only [CompatibleQuasiMetric.prod, max_lt_iff] at h
  obtain ⟨x, hx⟩ := hq (Prod.fst ∘ u) fun ε hε ↦
    (h ε hε).imp fun _ h i hi j hj ↦ (h i hi j hj).1
  obtain ⟨y, hy⟩ := hr (Prod.snd ∘ u) fun ε hε ↦
    (h ε hε).imp fun _ h i hi j hj ↦ (h i hi j hj).2
  exact ⟨(x, y), fun ε hε ↦ ((hx ε hε).and (hy ε hε)).mono fun _ h ↦
    ⟨max_lt h.1.1 h.2.1, max_lt h.1.2 h.2.2⟩⟩

end CompatibleQuasiMetric

/-- Any subspace of a quasi-metrizable space is quasi-metrizable. -/
theorem QuasiMetrizableSpace.of_embedding (h : QuasiMetrizableSpace Y) {f : X → Y}
    (hf : IsEmbedding f) : QuasiMetrizableSpace X :=
  h.map fun q ↦ q.pullback hf

/-- Closed subspaces inherit complete quasi-metrizability. -/
theorem CompletelyQuasiMetrizableSpace.of_closedEmbedding (h : CompletelyQuasiMetrizableSpace Y)
    {f : X → Y} (hf : IsClosedEmbedding f) : CompletelyQuasiMetrizableSpace X :=
  h.elim fun q hq ↦ ⟨q.pullback hf.toIsEmbedding, hq.pullback hf⟩

/-- Quasi-metrizability is invariant under homeomorphism. -/
theorem QuasiMetrizableSpace.invariant (e : X ≃ₜ Y) :
    QuasiMetrizableSpace X ↔ QuasiMetrizableSpace Y :=
  ⟨fun h ↦ h.of_embedding e.symm.isEmbedding, fun h ↦ h.of_embedding e.isEmbedding⟩

/-- Complete quasi-metrizability is invariant under homeomorphism. -/
theorem CompletelyQuasiMetrizableSpace.invariant (e : X ≃ₜ Y) :
    CompletelyQuasiMetrizableSpace X ↔ CompletelyQuasiMetrizableSpace Y :=
  ⟨fun h ↦ h.of_closedEmbedding e.symm.isClosedEmbedding,
   fun h ↦ h.of_closedEmbedding e.isClosedEmbedding⟩

/-- Products preserve quasi-metrizability. -/
theorem QuasiMetrizableSpace.prod (h : QuasiMetrizableSpace X) (k : QuasiMetrizableSpace Y) :
    QuasiMetrizableSpace (X × Y) :=
  h.elim fun q ↦ k.elim fun r ↦ ⟨q.prod r⟩

/-- The factors embed if both are nonempty. -/
theorem QuasiMetrizableSpace.prod_iff [Nonempty X] [Nonempty Y] :
    QuasiMetrizableSpace (X × Y) ↔ QuasiMetrizableSpace X ∧ QuasiMetrizableSpace Y :=
  ⟨fun h ↦ ⟨h.of_embedding (isEmbedding_prodMkLeft (Classical.arbitrary Y)),
    h.of_embedding (isEmbedding_prodMkRight (Classical.arbitrary X))⟩,
   fun h ↦ h.1.prod h.2⟩

/-- Products preserve complete quasi-metrizability. -/
theorem CompletelyQuasiMetrizableSpace.prod (h : CompletelyQuasiMetrizableSpace X)
    (k : CompletelyQuasiMetrizableSpace Y) : CompletelyQuasiMetrizableSpace (X × Y) :=
  h.elim fun q hq ↦ k.elim fun r hr ↦ ⟨q.prod r, hq.prod hr⟩

namespace CompatibleQuasiMetric

private theorem cut_triangle {a b c t : ℝ} (hb : 0 ≤ b) (hc : 0 ≤ c) (ht : 0 ≤ t)
    (h : a ≤ b + c) : min a t ≤ min b t + min c t := by
  rcases le_total t b with h₁ | h₁
  · exact (min_le_right _ _).trans (le_add_of_le_of_nonneg (le_min h₁ le_rfl) (le_min hc ht))
  rcases le_total t c with h₂ | h₂
  · exact (min_le_right _ _).trans (le_add_of_nonneg_of_le (le_min hb ht) (le_min h₂ le_rfl))
  rw [min_eq_left h₁, min_eq_left h₂]
  exact (min_le_left _ _).trans h

private theorem cut_sep (q : CompatibleQuasiMetric X) (x y : X)
    (h : min (q.d x y) 1 = 0) (k : min (q.d y x) 1 = 0) : x = y := by
  have aux (z w : X) (h : min (q.d z w) 1 = 0) : q.d z w = 0 :=
    ((min_le_iff.mp h.le).resolve_right (not_le.mpr zero_lt_one)).antisymm (q.nonneg _ _)
  exact q.sep x y (aux x y h) (aux y x k)

private noncomputable def disjoint (q : CompatibleQuasiMetric X)
    (r : CompatibleQuasiMetric Y) : X ⊕ Y → X ⊕ Y → ℝ
  | .inl x, .inl y => min (q.d x y) 1
  | .inr x, .inr y => min (r.d x y) 1
  | _, _ => 1

/-- Truncate distances at one and put distinct summands one unit apart. -/
noncomputable def sum (q : CompatibleQuasiMetric X) (r : CompatibleQuasiMetric Y) :
    CompatibleQuasiMetric (X ⊕ Y) where
  d := disjoint q r
  nonneg x y := by
    cases x <;> cases y <;> simp [disjoint, q.nonneg, r.nonneg]
  self x := by cases x <;> simp [disjoint, q.self, r.self]
  sep x y h k := by
    cases x <;> cases y <;> simp only [disjoint, Sum.inl.injEq, Sum.inr.injEq] at *
    · exact cut_sep q _ _ h k
    · exact (one_ne_zero h).elim
    · exact (one_ne_zero h).elim
    · exact cut_sep r _ _ h k
  triangle x y z := by
    cases x <;> cases y <;> cases z <;>
      simp only [disjoint, min_le_iff, le_add_iff_nonneg_left, le_add_iff_nonneg_right,
        le_inf_iff, q.nonneg, r.nonneg, zero_le_one, and_self, or_true]
    · exact min_le_iff.mp <|
        cut_triangle (q.nonneg _ _) (q.nonneg _ _) zero_le_one (q.triangle _ _ _)
    · exact min_le_iff.mp <|
        cut_triangle (r.nonneg _ _) (r.nonneg _ _) zero_le_one (r.triangle _ _ _)
  basis x := by
    constructor
    intro s
    cases x with
    | inl x =>
      rw [nhds_inl, mem_map, (q.basis _).mem_iff]
      constructor
      · rintro ⟨ε, hε, h⟩
        refine ⟨min ε 1, lt_min hε zero_lt_one, fun y hy ↦ ?_⟩
        cases y <;> simp only [disjoint, lt_min_iff, mem_ofPred_eq, min_lt_iff,
          lt_self_iff_false, or_false, and_false] at hy
        exact h (hy.1.elim id (hy.2.trans ·))
      · rintro ⟨ε, hε, h⟩
        exact ⟨ε, hε, fun y hy ↦ h (show disjoint q r (.inl x) (.inl y) < ε from
          lt_of_le_of_lt (min_le_left (q.d x y) 1) hy)⟩
    | inr x =>
      rw [nhds_inr, mem_map, (r.basis _).mem_iff]
      constructor
      · rintro ⟨ε, hε, h⟩
        refine ⟨min ε 1, lt_min hε zero_lt_one, fun y hy ↦ ?_⟩
        cases y <;> simp only [disjoint, lt_min_iff, mem_ofPred_eq, min_lt_iff,
          lt_self_iff_false, or_false, and_false] at hy
        exact h (hy.1.elim id (hy.2.trans ·))
      · rintro ⟨ε, hε, h⟩
        exact ⟨ε, hε, fun y hy ↦ h (show disjoint q r (.inr x) (.inr y) < ε from
          lt_of_le_of_lt (min_le_left (r.d x y) 1) hy)⟩

private theorem limit_of_eventually {q : CompatibleQuasiMetric X} (hq : q.SmythComplete)
    {r : CompatibleQuasiMetric Y} {u : ℕ → Y} (hu : r.ForwardCauchy u)
    (f : X → Y) (hd : ∀ x y, r.d (f x) (f y) = min (q.d x y) 1)
    (h : ∀ᶠ i in atTop, ∃ x, u i = f x) :
    ∃ y, ∀ ε : ℝ, 0 < ε → ∀ᶠ i in atTop, r.d y (u i) < ε ∧ r.d (u i) y < ε := by
  obtain ⟨N, hN⟩ := eventually_atTop.1 h
  obtain ⟨x, _⟩ := hN N le_rfl
  have h' (i : ℕ) : ∃ z, N ≤ i → u i = f z := by
    by_cases hi : N ≤ i
    · exact (hN i hi).imp fun _ he _ ↦ he
    exact ⟨x, fun h ↦ (hi h).elim⟩
  choose v hv using h'
  have hc : q.ForwardCauchy v := by
    intro ε hε
    obtain ⟨M, hM⟩ := hu (min ε 1) (lt_min hε zero_lt_one)
    refine ⟨max N M, fun i hi j hj ↦ ?_⟩
    have he := hM i (le_of_max_le_right hi) j hj
    have hNi := le_of_max_le_left hi
    rw [hv i hNi, hv j (hNi.trans hj), hd] at he
    exact (min_lt_iff.mp he).elim (fun h ↦ h.trans_le (min_le_left _ _))
      (fun h ↦ (not_lt.mpr (min_le_right _ _) h).elim)
  obtain ⟨z, hz⟩ := hq v hc
  refine ⟨f z, fun ε hε ↦ ?_⟩
  filter_upwards [hz ε hε, eventually_ge_atTop N] with i hi hNi
  rw [hv i hNi, hd, hd]
  exact ⟨lt_of_le_of_lt (min_le_left _ _) hi.1, lt_of_le_of_lt (min_le_left _ _) hi.2⟩

/-- Forward Cauchy sequences eventually stay in one summand. -/
theorem SmythComplete.sum {q : CompatibleQuasiMetric X} {r : CompatibleQuasiMetric Y}
    (hq : q.SmythComplete) (hr : r.SmythComplete) : (q.sum r).SmythComplete := by
  intro u hu
  obtain ⟨N, hN⟩ := hu 1 zero_lt_one
  cases h : u N with
  | inl x =>
    refine limit_of_eventually hq hu Sum.inl (fun _ _ ↦ rfl) ?_
    filter_upwards [eventually_ge_atTop N] with i hi
    have ht := hN N le_rfl i hi
    rw [h] at ht
    cases he : u i with
    | inl y => exact ⟨y, rfl⟩
    | inr y => rw [he] at ht; exact (lt_irrefl (1 : ℝ) ht).elim
  | inr x =>
    refine limit_of_eventually hr hu Sum.inr (fun _ _ ↦ rfl) ?_
    filter_upwards [eventually_ge_atTop N] with i hi
    have ht := hN N le_rfl i hi
    rw [h] at ht
    cases he : u i with
    | inl y => rw [he] at ht; exact (lt_irrefl (1 : ℝ) ht).elim
    | inr y => exact ⟨y, rfl⟩

end CompatibleQuasiMetric

/-- Disjoint sums preserve and reflect quasi-metrizability. -/
theorem QuasiMetrizableSpace.sum_iff :
    QuasiMetrizableSpace (X ⊕ Y) ↔ QuasiMetrizableSpace X ∧ QuasiMetrizableSpace Y :=
  ⟨fun h ↦ ⟨h.of_embedding .inl, h.of_embedding .inr⟩,
   fun ⟨⟨q⟩, ⟨r⟩⟩ ↦ ⟨q.sum r⟩⟩

/-- Disjoint sums preserve and reflect complete quasi-metrizability. -/
theorem CompletelyQuasiMetrizableSpace.sum_iff :
    CompletelyQuasiMetrizableSpace (X ⊕ Y) ↔
      CompletelyQuasiMetrizableSpace X ∧ CompletelyQuasiMetrizableSpace Y :=
  ⟨fun h ↦ ⟨h.of_closedEmbedding .inl, h.of_closedEmbedding .inr⟩,
   fun ⟨⟨q, hq⟩, ⟨r, hr⟩⟩ ↦ ⟨q.sum r, hq.sum hr⟩⟩

end TopologyByExample
