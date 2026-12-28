/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LindelofCones.Coordinates

/-!
# Towers of closed sets in a product of `ℵ₁` two-point spaces

Let `K a` be a closed set for each countable ordinal `a` such that `K a` depends only on the
coordinates below `a`. The map `twist K` replaces the value of a point `w` at `a` by `false`
unless the new point belongs to `K a`. The image of the product measure is a measure `mass K`. At
each step it divides the measure on `K a` equally between the two values at `a`, and it leaves the
other points with the value `false`.

We assume that for each measure and each countable set of coordinates there are `ℵ₁` sequences of
open sets with measure tending to `0` which capture all such sequences (`SmallCovers`). Then the
sets `K a` can be chosen in such a way that every relatively open subset of `K a` has positive
measure, and that for each sequence of open sets `U k` which depend on a countable set of
coordinates and have measure tending to `0`, almost all `K a` are disjoint from some `U k`.

The construction follows the pattern of Kunen's compact L-space and of the work of Kunen and
van Mill on measures on Corson compact spaces, Fund. Math. 147 (1995), 61–72.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology MeasureTheory Filter
open scoped ENNReal

namespace TopologyByExample.ConeSpaces

/-! ### Recursion -/

/-- Recursion along `ω₁` for a property of the value at `a` which depends on the values below
`a`. -/
theorem exists_rec {X : Type*} [Nonempty X] (P : OmegaOne → (OmegaOne → X) → X → Prop)
    (hc : ∀ a K K' x, (∀ b < a, K b = K' b) → P a K x → P a K' x)
    (h : ∀ a K, (∀ b < a, P b K (K b)) → ∃ x, P a K x) : ∃ K, ∀ a, P a K (K a) := by
  classical
  let e (a : OmegaOne) (g : ∀ b, b < a → X) (b : OmegaOne) : X :=
    if hb : b < a then g b hb else Classical.arbitrary X
  let K : OmegaOne → X := WellFoundedLT.fix fun a g ↦ Classical.epsilon fun x ↦ P a (e a g) x
  have hK (a : OmegaOne) : K a = Classical.epsilon fun x ↦ P a (e a fun b _ ↦ K b) x :=
    WellFoundedLT.fix_eq _ a
  have he (a b : OmegaOne) (hb : b < a) : e a (fun b _ ↦ K b) b = K b := dite_eq_left hb
  refine ⟨K, fun a ↦ WellFoundedLT.induction (motive := fun a ↦ P a K (K a)) a fun a ih ↦ ?_⟩
  obtain ⟨x, hx⟩ := h a K ih
  refine hc a _ K _ (he a) ?_
  rw [hK a]
  exact Classical.epsilon_spec (p := fun x ↦ P a (e a fun b _ ↦ K b) x)
    ⟨x, hc a K _ x (fun b hb ↦ (he a b hb).symm) hx⟩

/-! ### The twisted measure -/

variable {K K' : OmegaOne → Set Pt} {A : Set Pt}

/-- Replace the values of a point from `a` on by `false`. -/
noncomputable def cut (a : OmegaOne) (x : Pt) : Pt := fun b ↦ if b < a then x b else false

theorem cut_of_lt {a b : OmegaOne} (h : b < a) (x : Pt) : cut a x b = x b := ite_eq_left h

open Classical in
/-- Replace the value of a point at `a` by `false` unless the new point belongs to `K a`. -/
noncomputable def twist (K : OmegaOne → Set Pt) (w : Pt) : Pt :=
  WellFoundedLT.fix fun a g ↦
    w a && decide ((fun b ↦ if h : b < a then g b h else false) ∈ K a)

theorem twist_eq (K : OmegaOne → Set Pt) (w : Pt) (a : OmegaOne) :
    twist K w a = true ↔ w a = true ∧ cut a (twist K w) ∈ K a := by
  classical
  have h : twist K w a = (w a && decide (cut a (twist K w) ∈ K a)) := WellFoundedLT.fix_eq _ a
  rw [h, Bool.and_eq_true, decide_eq_true_iff]

theorem twist_iff {a : OmegaOne} (h : Det (Iio a) (K a)) (w : Pt) :
    twist K w a = true ↔ w a = true ∧ twist K w ∈ K a :=
  (twist_eq K w a).trans (and_congr_right fun _ ↦ h.iff fun _ hb ↦ cut_of_lt hb _)

/-- The twisted point below `a` depends only on the point and the sets below `a`. -/
theorem twist_congr {a : OmegaOne} (hK : ∀ b < a, K b = K' b) {w w' : Pt}
    (hw : ∀ b < a, w b = w' b) : ∀ b < a, twist K w b = twist K' w' b := fun b ↦
  WellFoundedLT.induction (motive := fun b ↦ b < a → twist K w b = twist K' w' b) b fun b ih hb ↦ by
    have hc : cut b (twist K w) = cut b (twist K' w') := by
      funext c
      simp only [cut]
      split_ifs with h
      · exact ih c h (h.trans hb)
      · rfl
    rw [Bool.eq_iff_iff, twist_eq, twist_eq, hc, hK b hb, hw b hb]

theorem measurable_twist (hK : ∀ a, MeasurableSet (K a)) : Measurable (twist K) := by
  classical
  refine Measurable.of_eval fun a ↦ ?_
  refine WellFoundedLT.induction (motive := fun a ↦ Measurable fun w ↦ twist K w a) a fun a ih ↦ ?_
  have hc : Measurable fun w ↦ cut a (twist K w) := Measurable.of_eval fun b ↦ by
    by_cases h : b < a
    · simpa only [cut_of_lt h] using ih b h
    · simp only [cut, ite_eq_right h, measurable_const]
  refine measurable_to_bool ?_
  have he : (fun w ↦ twist K w a) ⁻¹' {true} =
      {w | w a = true} ∩ (fun w ↦ cut a (twist K w)) ⁻¹' K a := by
    ext w
    exact twist_eq K w a
  rw [he]
  exact (measurableSet_eq_fun (measurable_pi_apply a) measurable_const).inter (hc (hK a))

/-- The image of the product measure under the twist. -/
noncomputable def mass (K : OmegaOne → Set Pt) : Measure Pt := coins.map (twist K)

instance : IsProbabilityMeasure (mass K) :=
  inferInstanceAs (IsProbabilityMeasure (coins.map (twist K)))

/-- The measure of a set which depends on the coordinates below `a` is determined by the sets
below `a`. -/
theorem mass_congr (hK : ∀ a, MeasurableSet (K a)) (hK' : ∀ a, MeasurableSet (K' a))
    {a : OmegaOne} (h : ∀ b < a, K b = K' b) (hA : MeasurableSet A) (hd : Det (Iio a) A) :
    mass K A = mass K' A := by
  rw [mass, mass, Measure.map_apply (measurable_twist hK) hA,
    Measure.map_apply (measurable_twist hK') hA]
  congr 1
  ext w
  exact hd.iff (twist_congr h fun _ _ ↦ rfl)

theorem det_preimage {a : OmegaOne} (hd : Det (Iio a) A) : Det (Iio a) (twist K ⁻¹' A) :=
  fun _ _ hxy hx ↦ hd (twist_congr (fun _ _ ↦ rfl) hxy) hx

/-- The value `true` at `a` receives at most half of the measure. -/
theorem two_mul_mass_le (hK : ∀ a, MeasurableSet (K a)) (hA : MeasurableSet A) {a : OmegaOne}
    (hd : Det (Iio a) A) : 2 * mass K (A ∩ {x | x a = true}) ≤ mass K A := by
  have ht := measurable_twist hK
  have hm : MeasurableSet {x : Pt | x a = true} :=
    measurableSet_eq_fun (measurable_pi_apply a) measurable_const
  rw [mass, Measure.map_apply ht (hA.inter hm), Measure.map_apply ht hA,
    ← two_mul_coins (ht hA) (det_preimage hd) (lt_irrefl a) true]
  have hsub : twist K ⁻¹' (A ∩ {x | x a = true}) ⊆ twist K ⁻¹' A ∩ {w | w a = true} :=
    fun w hw ↦ ⟨hw.1, ((twist_eq K w a).1 hw.2).1⟩
  exact mul_le_mul_right (measure_mono hsub) _

/-- The value `false` at `a` receives at least half of the measure. -/
theorem mass_false_ne_zero (hK : ∀ a, MeasurableSet (K a)) (hA : MeasurableSet A) {a : OmegaOne}
    (hd : Det (Iio a) A) (h : mass K A ≠ 0) : mass K (A ∩ {x | x a = false}) ≠ 0 := by
  have ht := measurable_twist hK
  have hm : MeasurableSet {x : Pt | x a = false} :=
    measurableSet_eq_fun (measurable_pi_apply a) measurable_const
  rw [mass, Measure.map_apply ht hA, ← two_mul_coins (ht hA) (det_preimage hd) (lt_irrefl a)
    false] at h
  rw [mass, Measure.map_apply ht (hA.inter hm)]
  refine fun h0 ↦ h ?_
  rw [mul_eq_zero]
  refine Or.inr (measure_mono_null (t := twist K ⁻¹' (A ∩ {x | x a = false}))
    (fun w hw ↦ ⟨hw.1, ?_⟩) h0)
  change twist K w a = false
  rw [← Bool.not_eq_true, twist_eq]
  exact fun h ↦ Bool.false_ne_true (hw.2.symm.trans h.1)

/-- On `K a` the value `true` at `a` receives half of the measure. -/
theorem mass_true_ne_zero (hK : ∀ a, MeasurableSet (K a)) (hA : MeasurableSet A) {a : OmegaOne}
    (hKa : Det (Iio a) (K a)) (hd : Det (Iio a) A) (hAK : A ⊆ K a) (h : mass K A ≠ 0) :
    mass K (A ∩ {x | x a = true}) ≠ 0 := by
  have ht := measurable_twist hK
  have hm : MeasurableSet {x : Pt | x a = true} :=
    measurableSet_eq_fun (measurable_pi_apply a) measurable_const
  rw [mass, Measure.map_apply ht hA, ← two_mul_coins (ht hA) (det_preimage hd) (lt_irrefl a)
    true] at h
  rw [mass, Measure.map_apply ht (hA.inter hm)]
  refine fun h0 ↦ h ?_
  rw [mul_eq_zero]
  exact Or.inr (measure_mono_null (t := twist K ⁻¹' (A ∩ {x | x a = true}))
    (fun w hw ↦ ⟨hw.1, (twist_iff hKa w).2 ⟨hw.2, hAK hw.1⟩⟩) h0)

/-! ### Choosing the closed sets -/

/-- The sequences `V ξ` of open sets with measure tending to `0` capture all sequences of
this kind. All sets depend on the coordinates in `s`. -/
structure Captures (μ : Measure Pt) (s : Set OmegaOne) (V : OmegaOne → ℕ → Set Pt) : Prop where
  isOpen : ∀ ξ j, IsOpen (V ξ j)
  det : ∀ ξ j, Det s (V ξ j)
  tendsto : ∀ ξ, Tendsto (fun j ↦ μ (V ξ j)) atTop (𝓝 0)
  capture : ∀ U : ℕ → Set Pt, (∀ k, IsOpen (U k)) → (∀ k, Det s (U k)) →
    Tendsto (fun k ↦ μ (U k)) atTop (𝓝 0) → ∃ ξ, ∀ j, ∃ k, U k ⊆ V ξ j

/-- For each probability measure and each countable set of coordinates there are `ℵ₁` sequences of
open sets with measure tending to `0` which capture all sequences of this kind. -/
def SmallCovers : Prop :=
  ∀ (μ : Measure Pt) (s : Set OmegaOne), IsProbabilityMeasure μ → s.Countable →
    ∃ V, Captures μ s V

/-- The support of a measure on a closed set which avoids a member of each of countably many
sequences of small open sets. -/
theorem exists_support (μ : Measure Pt) [IsProbabilityMeasure μ] {s : Set OmegaOne}
    (hs : s.Countable) {ι : Type*} [Countable ι] (W : ι → ℕ → Set Pt) (hW : ∀ i j, IsOpen (W i j))
    (hd : ∀ i j, Det s (W i j)) (h0 : ∀ i, Tendsto (fun j ↦ μ (W i j)) atTop (𝓝 0)) :
    ∃ L : Set Pt, IsClosed L ∧ Det s L ∧ (∀ c ∈ Clop s, (c ∩ L).Nonempty → μ (c ∩ L) ≠ 0) ∧
      μ L ≠ 0 ∧ ∀ i, ∃ j, Disjoint L (W i j) := by
  obtain ⟨ε, hε, hε1⟩ := ENNReal.exists_pos_sum_of_countable' one_ne_zero ι
  choose j hj using fun i ↦ (((h0 i).eventually_lt_const (hε i)).exists)
  let O := ⋃ i, W i (j i)
  have hO : IsOpen O := isOpen_iUnion fun i ↦ hW i _
  have hOd : Det s O := .iUnion fun i ↦ hd i _
  have hO1 : μ O < 1 :=
    (measure_iUnion_le _).trans_lt ((tsum_le_tsum fun i ↦ (hj i).le).trans_lt hε1)
  have hOc : μ Oᶜ ≠ 0 := by
    intro h
    refine hO1.not_ge ?_
    have hu := measure_union_le (μ := μ) O Oᶜ
    rwa [union_compl_self, measure_univ, h, add_zero] at hu
  let N : Set (Set Pt) := {c ∈ Clop s | μ (c ∩ Oᶜ) = 0}
  have hNc : N.Countable := (countable_clop hs).mono (sep_subset _ _)
  have hN : μ (⋃₀ N ∩ Oᶜ) = 0 := by
    rw [sUnion_eq_biUnion, iUnion₂_inter]
    exact (measure_biUnion_null_iff hNc).2 fun c hc ↦ hc.2
  have hsub (c : Set Pt) : μ (c ∩ (Oᶜ \ ⋃₀ N)) = 0 → μ (c ∩ Oᶜ) = 0 := by
    refine fun h ↦ measure_mono_null (fun x hx ↦ ?_) (measure_union_null h hN)
    by_cases hxN : x ∈ ⋃₀ N
    · exact Or.inr ⟨hxN, hx.2⟩
    · exact Or.inl ⟨hx.1, hx.2, hxN⟩
  refine ⟨Oᶜ \ ⋃₀ N, hO.isClosed_compl.sdiff (isOpen_sUnion fun c hc ↦
    (isClopen_of_mem_clop hc.1).isOpen), hOd.compl.diff (.sUnion fun c hc ↦ Clop.det hc.1),
    fun c hc hne h ↦ ?_, fun h ↦ hOc ?_, fun i ↦ ⟨j i, disjoint_left.2 fun x hx hxW ↦
      hx.1 (mem_iUnion.2 ⟨i, hxW⟩)⟩⟩
  · obtain ⟨x, hxc, -, hxN⟩ := hne
    exact hxN ⟨c, ⟨hc, hsub c h⟩, hxc⟩
  · have := hsub univ
    rw [univ_inter, univ_inter] at this
    exact this h

/-- Replace the sets from `a` on by the whole space. -/
noncomputable def trunc (a : OmegaOne) (K : OmegaOne → Set Pt) (b : OmegaOne) : Set Pt :=
  if b < a then K b else univ

theorem trunc_of_lt {a b : OmegaOne} (h : b < a) (K : OmegaOne → Set Pt) : trunc a K b = K b :=
  ite_eq_left h

theorem trunc_congr {a : OmegaOne} (h : ∀ b < a, K b = K' b) : trunc a K = trunc a K' := by
  funext b
  simp only [trunc]
  split_ifs with hb
  · exact h b hb
  · rfl

/-- A sequence of closed sets for the construction of cones with a small measure. -/
structure Tower (K : OmegaOne → Set Pt) : Prop where
  closed : ∀ a, IsClosed (K a)
  det : ∀ a, Det (Iio a) (K a)
  support : ∀ a, ∀ c ∈ Clop (Iio a), (c ∩ K a).Nonempty → mass K (c ∩ K a) ≠ 0
  ne_zero : ∀ a, mass K (K a) ≠ 0
  avoid : ∀ b, ∀ U : ℕ → Set Pt, (∀ k, IsOpen (U k)) → (∀ k, Det (Iio b) (U k)) →
    Tendsto (fun k ↦ mass K (U k)) atTop (𝓝 0) → ∃ a', ∀ a ≥ a', ∃ k, Disjoint (K a) (U k)

theorem Tower.measurableSet (h : Tower K) (a : OmegaOne) : MeasurableSet (K a) :=
  measurableSet_of_isClosed (OmegaOne.countable_Iio a) (h.closed a) (h.det a)

/-- If small open sets are captured by `ℵ₁` sequences, then there is a tower. -/
theorem SmallCovers.exists_tower (h : SmallCovers) : ∃ K, Tower K := by
  classical
  have hV (μ : Measure Pt) (b : OmegaOne) :
      ∃ V, IsProbabilityMeasure μ → Captures μ (Iio b) V := by
    by_cases hμ : IsProbabilityMeasure μ
    · obtain ⟨V, hV⟩ := h μ (Iio b) hμ (OmegaOne.countable_Iio b)
      exact ⟨V, fun _ ↦ hV⟩
    · exact ⟨fun _ _ ↦ ∅, fun h ↦ (hμ h).elim⟩
  choose V hV using hV
  let P (a : OmegaOne) (K : OmegaOne → Set Pt) (L : Set Pt) : Prop :=
    IsClosed L ∧ Det (Iio a) L ∧
      (∀ c ∈ Clop (Iio a), (c ∩ L).Nonempty → mass (trunc a K) (c ∩ L) ≠ 0) ∧
      mass (trunc a K) L ≠ 0 ∧
      ∀ b ≤ a, ∀ ξ ≤ a, ∃ j, Disjoint L (V (mass (trunc b K)) b ξ j)
  have hmt (K : OmegaOne → Set Pt) (a : OmegaOne)
      (hK : ∀ b < a, IsClosed (K b) ∧ Det (Iio b) (K b)) (b : OmegaOne) :
      MeasurableSet (trunc a K b) := by
    by_cases hb : b < a
    · rw [trunc_of_lt hb]
      exact measurableSet_of_isClosed (OmegaOne.countable_Iio b) (hK b hb).1 (hK b hb).2
    · simp only [trunc, ite_eq_right hb, MeasurableSet.univ]
  obtain ⟨K, hK⟩ : ∃ K, ∀ a, P a K (K a) := by
    refine exists_rec P (fun a K K' L hKK h ↦ ?_) fun a K hK ↦ ?_
    · obtain ⟨h1, h2, h3, h4, h5⟩ := h
      rw [trunc_congr hKK] at h3 h4
      refine ⟨h1, h2, h3, h4, fun b hb ξ hξ ↦ ?_⟩
      rw [← trunc_congr fun c hc ↦ hKK c (hc.trans_le hb)]
      exact h5 b hb ξ hξ
    · have hm := hmt K
      have hK' (b : OmegaOne) (hb : b ≤ a) : ∀ c < b, IsClosed (K c) ∧ Det (Iio c) (K c) :=
        fun c hc ↦ ⟨(hK c (hc.trans_le hb)).1, (hK c (hc.trans_le hb)).2.1⟩
      have hcap (b : Iic a) : Captures (mass (trunc b K)) (Iio b.val) (V (mass (trunc b K)) b) :=
        hV _ _ inferInstance
      have : Countable (Iic a) := (OmegaOne.countable_Iic a).to_subtype
      obtain ⟨L, h1, h2, h3, h4, h5⟩ := exists_support (mass (trunc a K))
        (OmegaOne.countable_Iio a) (ι := Iic a × Iic a)
        (fun i j ↦ V (mass (trunc i.1 K)) i.1 i.2 j) (fun i j ↦ (hcap i.1).isOpen _ _)
        (fun i j ↦ ((hcap i.1).det _ _).mono (Iio_subset_Iio i.1.property)) fun i ↦ by
          refine ((hcap i.1).tendsto i.2).congr fun j ↦ ?_
          refine mass_congr (hm _ (hK' _ i.1.property)) (hm a (hK' a le_rfl)) (a := i.1)
            (fun c hc ↦ ?_) (measurableSet_of_isOpen (OmegaOne.countable_Iio _)
              ((hcap i.1).isOpen _ _) ((hcap i.1).det _ _)) ((hcap i.1).det _ _)
          rw [trunc_of_lt hc, trunc_of_lt (hc.trans_le i.1.property)]
      exact ⟨L, h1, h2, h3, h4, fun b hb ξ hξ ↦ h5 (⟨b, hb⟩, ⟨ξ, hξ⟩)⟩
  have hm (a : OmegaOne) := hmt K a fun b _ ↦ ⟨(hK b).1, (hK b).2.1⟩
  have hmK (a : OmegaOne) : MeasurableSet (K a) :=
    measurableSet_of_isClosed (OmegaOne.countable_Iio a) (hK a).1 (hK a).2.1
  have he (a : OmegaOne) {A : Set Pt} (hA : MeasurableSet A) (hd : Det (Iio a) A) :
      mass (trunc a K) A = mass K A := mass_congr (hm a) hmK (fun b hb ↦ trunc_of_lt hb K) hA hd
  refine ⟨K, fun a ↦ (hK a).1, fun a ↦ (hK a).2.1, fun a c hc hne ↦ ?_, fun a ↦ ?_,
    fun b U hU hUd hU0 ↦ ?_⟩
  · rw [← he a ((measurableSet_of_mem_clop hc).inter (hmK a)) ((Clop.det hc).inter (hK a).2.1)]
    exact (hK a).2.2.1 c hc hne
  · rw [← he a (hmK a) (hK a).2.1]
    exact (hK a).2.2.2.1
  · have hcap := hV (mass (trunc b K)) b inferInstance
    obtain ⟨ξ, hξ⟩ := hcap.capture U hU hUd (hU0.congr fun k ↦ (he b
      (measurableSet_of_isOpen (OmegaOne.countable_Iio b) (hU k) (hUd k)) (hUd k)).symm)
    refine ⟨max b ξ, fun a ha ↦ ?_⟩
    obtain ⟨j, hj⟩ := (hK a).2.2.2.2 b ((le_max_left _ _).trans ha) ξ ((le_max_right _ _).trans ha)
    obtain ⟨k, hk⟩ := hξ j
    exact ⟨k, hj.mono_right hk⟩

end TopologyByExample.ConeSpaces
