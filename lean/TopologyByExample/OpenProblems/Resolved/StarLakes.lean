/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.StarCube
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.ContinuousMap.Compact
import Mathlib.Topology.GDelta.Basic
import Mathlib.Tactic.Linarith

/-!
# Lakes of Wada for a star

We construct a map of the cube to a star which has the standard values on the boundary of the cube.
Near each point over the centre of the star every leg is reached, and the height in a leg has no
local extrema except at the peaks and on the side where the root coordinate is `1`.

The map is a generic element of the closure of the set of all maps which are obtained from the
standard one by a shift, by the Baire category theorem.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Metric TopologicalSpace

namespace TopologyByExample.StarCube

variable {L : Type*} [Fintype L] [DecidableEq L] {r : L}

/-- The composition of a shift with the standard map. -/
private noncomputable def shifted (r : L) (ψ : (L → ℝ) ≃ₜ (L → ℝ)) : C(cube L, L → ℝ) :=
  ⟨fun x ↦ base r (ψ x), by fun_prop⟩

private def Shifts (r : L) : Set C(cube L, L → ℝ) := {F | ∃ ψ, IsShift r ψ ∧ F = shifted r ψ}

private def Up (U V : Set (L → ℝ)) (j : L) : Set C(cube L, L → ℝ) :=
  {F | ∃ y : cube L, y.val ∈ V ∧ ∀ x : cube L, x.val ∈ closure U → F x j < F y j} ∪
    {F | ∀ x : cube L, x.val ∈ closure U → ∃ i, i ≠ j ∧ 0 < F x i}

private def Down (U V : Set (L → ℝ)) (j : L) : Set C(cube L, L → ℝ) :=
  {F | ∃ y : cube L, y.val ∈ V ∧ ∀ x : cube L, x.val ∈ closure U → F y j < F x j} ∪
    {F | ∃ y : cube L, y.val ∈ V ∧ ∃ i, i ≠ j ∧ 0 < F y i}

omit [Fintype L] [DecidableEq L] in
private theorem compactSpace_cube : CompactSpace (cube L) :=
  isCompact_iff_compactSpace.mp isCompact_cube

omit [Fintype L] [DecidableEq L] in
private theorem isOpen_less (U : Set (L → ℝ)) (y : cube L) (j : L) (c : ℝ) :
    IsOpen {F : C(cube L, L → ℝ) | ∀ x : cube L, x.val ∈ closure U → 0 < c * (F x j - F y j)} := by
  have := compactSpace_cube (L := L)
  let G (F : C(cube L, L → ℝ)) : C(cube L, ℝ) := ⟨fun x ↦ c * (F x j - F y j), by fun_prop⟩
  have hG : Continuous G := ContinuousMap.continuous_of_continuous_uncurry _ (by
    change Continuous fun p : C(cube L, L → ℝ) × cube L ↦ c * (p.1 p.2 j - p.1 y j)
    fun_prop)
  exact (ContinuousMap.isOpen_setOfPred_mapsTo
    (isClosed_closure.preimage continuous_subtypeVal).isCompact isOpen_Ioi).preimage hG

omit [Fintype L] [DecidableEq L] in
private theorem isOpen_up (U V : Set (L → ℝ)) (j : L) : IsOpen (Up U V j) := by
  have := compactSpace_cube (L := L)
  refine IsOpen.union ?_ ?_
  · have h1 : {F : C(cube L, L → ℝ) | ∃ y : cube L, y.val ∈ V ∧
        ∀ x : cube L, x.val ∈ closure U → F x j < F y j} = ⋃ y : cube L, ⋃ _ : y.val ∈ V,
          {F | ∀ x : cube L, x.val ∈ closure U → 0 < (-1) * (F x j - F y j)} := by
      ext F
      simp only [mem_ofPred_eq, mem_iUnion, exists_prop, neg_mul, one_mul, neg_sub, sub_pos]
    rw [h1]
    exact isOpen_iUnion fun y ↦ isOpen_iUnion fun _ ↦ isOpen_less U y j _
  · refine ContinuousMap.isOpen_setOfPred_mapsTo (K := {x : cube L | x.val ∈ closure U})
      (U := {z : L → ℝ | ∃ i, i ≠ j ∧ 0 < z i})
      (isClosed_closure.preimage continuous_subtypeVal).isCompact ?_
    simp only [ofPred_exists, ofPred_and]
    exact isOpen_iUnion fun i ↦ isOpen_const.inter
      (isOpen_lt continuous_const (continuous_apply i))

omit [Fintype L] [DecidableEq L] in
private theorem isOpen_down (U V : Set (L → ℝ)) (j : L) : IsOpen (Down U V j) := by
  refine IsOpen.union ?_ ?_
  · have h1 : {F : C(cube L, L → ℝ) | ∃ y : cube L, y.val ∈ V ∧
        ∀ x : cube L, x.val ∈ closure U → F y j < F x j} = ⋃ y : cube L, ⋃ _ : y.val ∈ V,
          {F | ∀ x : cube L, x.val ∈ closure U → 0 < 1 * (F x j - F y j)} := by
      ext F
      simp only [mem_ofPred_eq, mem_iUnion, exists_prop, one_mul, sub_pos]
    rw [h1]
    exact isOpen_iUnion fun y ↦ isOpen_iUnion fun _ ↦ isOpen_less U y j _
  · simp only [ofPred_exists, ofPred_and]
    exact isOpen_iUnion fun y ↦ isOpen_const.inter (isOpen_iUnion fun i ↦ isOpen_const.inter
      (isOpen_lt continuous_const (by fun_prop)))

private theorem IsShift.symm_mem_cube {ψ : (L → ℝ) ≃ₜ (L → ℝ)} (h : IsShift r ψ) {x : L → ℝ}
    (hx : x ∈ cube L) : ψ.symm x ∈ cube L := by
  by_cases h1 : ψ.symm x ∈ inner L
  · exact inner_subset h1
  · have h2 := h.out _ h1
    rw [ψ.apply_symm_apply] at h2
    rwa [← h2]

omit [Fintype L] [DecidableEq L] in
private theorem mem_nhds_symm (ψ : (L → ℝ) ≃ₜ (L → ℝ)) {V : Set (L → ℝ)} (hV : IsOpen V)
    {x : L → ℝ} (hx : x ∈ V) : ψ.symm ⁻¹' V ∈ 𝓝 (ψ x) :=
  (hV.preimage ψ.symm.continuous).mem_nhds (by rwa [mem_preimage, ψ.symm_apply_apply])

/-- The points of a set at which the height in the leg of `j` can be increased. -/
private def Free (r : L) (V : Set (L → ℝ)) (j : L) : Prop :=
  ∀ x ∈ V, x ∈ cube L → if j = r then x r < 1 else x ≠ peak j

private theorem improve {ψ : (L → ℝ) ≃ₜ (L → ℝ)} (h : IsShift r ψ) {U V : Set (L → ℝ)}
    (hV : IsOpen V) (hUV : closure U ⊆ V) {j : L} (hfree : Free r V j) {y : L → ℝ} (hy : y ∈ V)
    (hyc : y ∈ cube L) (hpos : 0 < base r (ψ y) j) : shifted r ψ ∈ Up U V j := by
  refine .inl ?_
  rcases (closure U ∩ cube L).eq_empty_or_nonempty with hemp | hne
  · exact ⟨⟨y, hyc⟩, hy, fun x hx ↦ (hemp.subset ⟨hx, x.property⟩).elim⟩
  obtain ⟨x, hx, hmax⟩ := (isCompact_cube.inter_left isClosed_closure).exists_isMaxOn hne
    (f := fun x ↦ base r (ψ x) j) (by fun_prop)
  rcases lt_or_ge (base r (ψ x) j) (base r (ψ y) j) with h1 | h1
  · exact ⟨⟨y, hyc⟩, hy, fun z hz ↦ (hmax ⟨hz, z.property⟩).trans_lt h1⟩
  have hxV := hUV hx.1
  have hfx := hfree x hxV hx.2
  have hx0 := hpos.trans_le h1
  obtain ⟨z, hz, hzc, hlt⟩ : ∃ z ∈ ψ.symm ⁻¹' V, z ∈ cube L ∧ base r (ψ x) j < base r z j := by
    by_cases hj : j = r
    · subst hj
      rw [ite_eq_left rfl] at hfx
      refine exists_up_root (h.mem_cube hx.2) ?_ hx0 (mem_nhds_symm ψ hV hxV)
      by_contra h2
      have h3 : ψ x ∉ inner L := fun h4 ↦ h2 (h4 j).2
      have h4 : ψ x = x := ψ.injective (h.out _ h3)
      exact h2 (h4.symm ▸ hfx)
    · rw [ite_eq_right hj] at hfx
      refine exists_up hj (h.mem_cube hx.2) (fun h2 ↦ hfx ?_) hx0 (mem_nhds_symm ψ hV hxV)
      have h3 : ψ (peak j) = peak j := h.out _ (peak_notMem hj)
      exact ψ.injective (h2.trans h3.symm)
  refine ⟨⟨ψ.symm z, h.symm_mem_cube hzc⟩, hz, fun u hu ↦ ?_⟩
  change base r (ψ u) j < base r (ψ (ψ.symm z)) j
  rw [ψ.apply_symm_apply]
  exact (hmax ⟨hu, u.property⟩).trans_lt hlt

private theorem dist_shifted_le [CompactSpace (cube L)] {ψ ψ' : (L → ℝ) ≃ₜ (L → ℝ)} {ε : ℝ}
    (hε : 0 < ε) (h : ∀ y i, |base r (ψ' y) i - base r (ψ y) i| ≤ ε) :
    dist (shifted r ψ') (shifted r ψ) ≤ ε :=
  (ContinuousMap.dist_le hε.le).mpr fun x ↦ (dist_pi_le_iff hε.le).mpr fun i ↦ h x i

private theorem exists_near_up [CompactSpace (cube L)] {F : C(cube L, L → ℝ)} (hF : F ∈ Shifts r)
    {U V : Set (L → ℝ)} (hV : IsOpen V) (hUV : closure U ⊆ V) {j : L} (hfree : Free r V j) {ε : ℝ}
    (hε : 0 < ε) : ∃ F' ∈ Shifts r, dist F' F ≤ ε ∧ F' ∈ Up U V j := by
  obtain ⟨ψ, hψ, rfl⟩ := hF
  by_cases hz : ∃ x ∈ closure U, x ∈ cube L ∧ ∀ i, base r (ψ x) i = 0
  · obtain ⟨x, hx, hxc, hx0⟩ := hz
    obtain ⟨ψ', hψ', hd, y, hy, hyc, hpos⟩ := hψ.exists_step j hxc hx0 hV (hUV hx) hε
    exact ⟨_, ⟨ψ', hψ', rfl⟩, dist_shifted_le hε hd, improve hψ' hV hUV hfree hy hyc hpos⟩
  refine ⟨_, ⟨ψ, hψ, rfl⟩, (dist_self _).trans_le hε.le, ?_⟩
  by_cases hy : ∃ y ∈ V, y ∈ cube L ∧ 0 < base r (ψ y) j
  · obtain ⟨y, hy, hyc, hpos⟩ := hy
    exact improve hψ hV hUV hfree hy hyc hpos
  · push Not at hz hy
    refine .inr fun x hx ↦ ?_
    obtain ⟨i, hi⟩ := hz x hx x.property
    refine ⟨i, ?_, (base_nonneg _ _).lt_of_ne' hi⟩
    rintro rfl
    exact hi (le_antisymm (hy x (hUV hx) x.property) (base_nonneg _ _))

private theorem exists_near_down [Nontrivial L] [CompactSpace (cube L)] {F : C(cube L, L → ℝ)}
    (hF : F ∈ Shifts r) {U V : Set (L → ℝ)} (hV : IsOpen V) (hUV : closure U ⊆ V)
    (hne : (closure U ∩ cube L).Nonempty) (j : L) {ε : ℝ} (hε : 0 < ε) :
    ∃ F' ∈ Shifts r, dist F' F ≤ ε ∧ F' ∈ Down U V j := by
  obtain ⟨ψ, hψ, rfl⟩ := hF
  by_cases hz : ∃ x ∈ closure U, x ∈ cube L ∧ ∀ i, base r (ψ x) i = 0
  · obtain ⟨x, hx, hxc, hx0⟩ := hz
    obtain ⟨i, hi⟩ := exists_ne j
    obtain ⟨ψ', hψ', hd, y, hy, hyc, hpos⟩ := hψ.exists_step i hxc hx0 hV (hUV hx) hε
    exact ⟨_, ⟨ψ', hψ', rfl⟩, dist_shifted_le hε hd, .inr ⟨⟨y, hyc⟩, hy, i, hi, hpos⟩⟩
  refine ⟨_, ⟨ψ, hψ, rfl⟩, (dist_self _).trans_le hε.le, ?_⟩
  push Not at hz
  by_cases hx : ∃ x ∈ closure U, x ∈ cube L ∧ base r (ψ x) j = 0
  · obtain ⟨x, hx, hxc, hxj⟩ := hx
    obtain ⟨i, hi⟩ := hz x hx hxc
    exact .inr ⟨⟨x, hxc⟩, hUV hx, i, by rintro rfl; exact hi hxj,
      (base_nonneg _ _).lt_of_ne' hi⟩
  push Not at hx
  obtain ⟨x, hxU, hmin⟩ := (isCompact_cube.inter_left isClosed_closure).exists_isMinOn hne
    (f := fun x ↦ base r (ψ x) j) (by fun_prop)
  obtain ⟨z, hz, hzc, hlt⟩ := exists_down (hψ.mem_cube hxU.2)
    ((base_nonneg _ _).lt_of_ne' (hx x hxU.1 hxU.2)) (mem_nhds_symm ψ hV (hUV hxU.1))
  refine .inl ⟨⟨ψ.symm z, hψ.symm_mem_cube hzc⟩, hz, fun u hu ↦ ?_⟩
  change base r (ψ (ψ.symm z)) j < base r (ψ u) j
  rw [ψ.apply_symm_apply]
  exact hlt.trans_le (hmin ⟨hu, u.property⟩)

private theorem eventually_residual [CompactSpace (cube L)] {O : Set C(cube L, L → ℝ)}
    (hO : IsOpen O) (h : ∀ F ∈ Shifts r, ∀ ε > 0, ∃ F' ∈ Shifts r, dist F' F ≤ ε ∧ F' ∈ O) :
    ∀ᶠ F in residual (closure (Shifts r)), F.val ∈ O := by
  refine residual_of_dense_open (hO.preimage continuous_subtypeVal) fun F ↦ ?_
  refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
  obtain ⟨F₁, hF₁, hd₁⟩ := Metric.mem_closure_iff.mp F.property (ε / 2) (half_pos hε)
  obtain ⟨F₂, hF₂, hd₂, hF₂O⟩ := h F₁ hF₁ (ε / 3) (by linarith)
  refine ⟨⟨F₂, subset_closure hF₂⟩, hF₂O, ?_⟩
  rw [dist_comm] at hd₂
  change dist F.val F₂ < ε
  linarith [dist_triangle F.val F₁ F₂]

/-- A map of the cube to a star with legs of heights `f x i`, which has the standard values on the
boundary. Over the centre of the star each leg is reached nearby. The height in a leg has no
other local maxima than those of the standard map on the boundary, and no local minima. -/
theorem exists_lakes [Nontrivial L] (r : L) : ∃ f : (L → ℝ) → L → ℝ, Continuous f ∧
    (∀ x ∈ cube L, ∀ i, 0 ≤ f x i ∧ f x i ≤ x i) ∧
    (∀ x ∈ cube L, ∀ i j, i ≠ j → 0 < f x i → f x j = 0) ∧
    (∀ x ∈ cube L, ∀ i, i ≠ r → f x i ≤ 1 / 8) ∧
    (∀ x ∈ cube L, x ∉ inner L → f x = base r x) ∧
    (∀ x ∈ cube L, ∀ j, (if j = r then x r < 1 else x ≠ peak j) → (∀ i, i ≠ j → f x i = 0) →
      ∀ D ∈ 𝓝 x, ∃ y ∈ D, y ∈ cube L ∧ f x j < f y j) ∧
    ∀ x ∈ cube L, ∀ j, 0 < f x j → ∀ D ∈ 𝓝 x, ∃ y ∈ D, y ∈ cube L ∧ f y j < f x j := by
  have := compactSpace_cube (L := L)
  have : CompleteSpace (closure (Shifts r)) := isClosed_closure.completeSpace_coe
  have : Nonempty (closure (Shifts r)) :=
    ⟨⟨_, subset_closure ⟨Homeomorph.refl _, isShift_refl, rfl⟩⟩⟩
  let ℬ := countableBasis (L → ℝ)
  have hℬ : IsTopologicalBasis ℬ := isBasis_countableBasis _
  have hup : ∀ᶠ F in residual (closure (Shifts r)), ∀ U ∈ ℬ, ∀ V ∈ ℬ, ∀ j,
      closure U ⊆ V → Free r V j → F.val ∈ Up U V j := by
    refine (eventually_countable_ball (countable_countableBasis _)).mpr fun U _ ↦
      (eventually_countable_ball (countable_countableBasis _)).mpr fun V hV ↦
        eventually_all.mpr fun j ↦ ?_
    by_cases h : closure U ⊆ V ∧ Free r V j
    · filter_upwards [eventually_residual (r := r) (isOpen_up U V j) fun F hF ε hε ↦
        exists_near_up hF (hℬ.isOpen hV) h.1 h.2 hε] with F hF _ _
      exact hF
    · exact .of_forall fun F h1 h2 ↦ (h ⟨h1, h2⟩).elim
  have hdown : ∀ᶠ F in residual (closure (Shifts r)), ∀ U ∈ ℬ, ∀ V ∈ ℬ, ∀ j,
      closure U ⊆ V → (closure U ∩ cube L).Nonempty → F.val ∈ Down U V j := by
    refine (eventually_countable_ball (countable_countableBasis _)).mpr fun U _ ↦
      (eventually_countable_ball (countable_countableBasis _)).mpr fun V hV ↦
        eventually_all.mpr fun j ↦ ?_
    by_cases h : closure U ⊆ V ∧ (closure U ∩ cube L).Nonempty
    · filter_upwards [eventually_residual (r := r) (isOpen_down U V j) fun F hF ε hε ↦
        exists_near_down hF (hℬ.isOpen hV) h.1 h.2 j hε] with F hF _ _
      exact hF
    · exact .of_forall fun F h1 h2 ↦ (h ⟨h1, h2⟩).elim
  obtain ⟨F, hFup, hFdown⟩ := (dense_of_mem_residual (hup.and hdown)).nonempty
  have hclosed (x : cube L) : (∀ i, 0 ≤ F.val x i ∧ F.val x i ≤ x.val i) ∧
      (∀ i j, i ≠ j → F.val x i * F.val x j = 0) ∧ (∀ i, i ≠ r → F.val x i ≤ 1 / 8) ∧
      (x.val ∉ inner L → F.val x = base r x) := by
    have hev (i : L) : Continuous fun F : C(cube L, L → ℝ) ↦ F x i := by fun_prop
    have hmem (Q : Set C(cube L, L → ℝ)) (hQ : IsClosed Q)
        (h : ∀ ψ, IsShift r ψ → shifted r ψ ∈ Q) : F.val ∈ Q :=
      closure_minimal (by rintro _ ⟨ψ, hψ, rfl⟩; exact h ψ hψ) hQ F.property
    refine ⟨fun i ↦ ⟨?_, ?_⟩, fun i j hij ↦ ?_, fun i hi ↦ ?_, fun hx ↦ ?_⟩
    · exact hmem {F | 0 ≤ F x i} (isClosed_le continuous_const (hev i)) fun ψ _ ↦ base_nonneg _ _
    · exact hmem {F | F x i ≤ x.val i} (isClosed_le (hev i) continuous_const) fun ψ hψ ↦
        hψ.low x x.property i
    · refine hmem {F | F x i * F x j = 0} (isClosed_eq ((hev i).mul (hev j)) continuous_const)
        fun ψ _ ↦ ?_
      rcases (base_nonneg (r := r) (ψ x) i).eq_or_lt with h | h
      · exact mul_eq_zero_of_left h.symm _
      · exact mul_eq_zero_of_right _ (base_mul _ hij h)
    · exact hmem {F | F x i ≤ 1 / 8} (isClosed_le (hev i) continuous_const) fun ψ _ ↦
        base_le_eighth hi _
    · refine hmem {F | F x = base r x} (isClosed_eq (by fun_prop) continuous_const) fun ψ hψ ↦ ?_
      change base r (ψ x) = base r x
      rw [hψ.out x hx]
  let g (x : L → ℝ) : cube L := ⟨fun i ↦ projIcc (0 : ℝ) 1 zero_le_one (x i), fun i ↦
    (projIcc (0 : ℝ) 1 zero_le_one (x i)).property⟩
  have hg {x : L → ℝ} (hx : x ∈ cube L) : g x = ⟨x, hx⟩ := Subtype.ext (funext fun i ↦ by
    change ((projIcc (0 : ℝ) 1 zero_le_one (x i) : Icc (0 : ℝ) 1) : ℝ) = x i
    rw [projIcc_of_mem _ (hx i)])
  have hf {x : L → ℝ} (hx : x ∈ cube L) : F.val (g x) = F.val ⟨x, hx⟩ := by rw [hg hx]
  have hpair {x : L → ℝ} {V : Set (L → ℝ)} (hV : V ∈ 𝓝 x) : ∃ U ∈ ℬ, ∃ W ∈ ℬ, x ∈ U ∧
      closure U ⊆ W ∧ W ⊆ V := by
    obtain ⟨W, hW, hxW, hWV⟩ := hℬ.mem_nhds_iff.mp hV
    obtain ⟨t, ht, htc, htW⟩ := exists_mem_nhds_isClosed_subset ((hℬ.isOpen hW).mem_nhds hxW)
    obtain ⟨U, hU, hxU, hUt⟩ := hℬ.mem_nhds_iff.mp ht
    exact ⟨U, hU, W, hW, hxU, (closure_minimal hUt htc).trans htW, hWV⟩
  refine ⟨fun x ↦ F.val (g x), by fun_prop, fun x hx ↦ ?_, fun x hx i j hij hi ↦ ?_,
    fun x hx ↦ ?_, fun x hx hxi ↦ ?_, fun x hx j hfree h0 D hD ↦ ?_, fun x hx j hpos D hD ↦ ?_⟩
  · dsimp only
    rw [hf hx]
    exact (hclosed ⟨x, hx⟩).1
  · dsimp only at hi ⊢
    rw [hf hx] at hi ⊢
    exact (mul_eq_zero.mp ((hclosed ⟨x, hx⟩).2.1 i j hij)).resolve_left hi.ne'
  · dsimp only
    rw [hf hx]
    exact (hclosed ⟨x, hx⟩).2.2.1
  · dsimp only
    rw [hf hx]
    exact (hclosed ⟨x, hx⟩).2.2.2 hxi
  · dsimp only at h0 ⊢
    rw [hf hx] at h0 ⊢
    have hopen : {y : L → ℝ | if j = r then y r < 1 else y ≠ peak j} ∈ 𝓝 x := by
      split_ifs at hfree ⊢ with hj
      · exact (isOpen_lt (continuous_apply r) continuous_const).mem_nhds hfree
      · exact isOpen_ne.mem_nhds hfree
    obtain ⟨U, hU, V, hV, hxU, hUV, hVD⟩ := hpair (inter_mem hD hopen)
    rcases hFup U hU V hV j hUV fun y hy _ ↦ (hVD hy).2 with ⟨y, hy, h1⟩ | h1
    · refine ⟨y, (hVD hy).1, y.property, ?_⟩
      rw [hf y.property]
      exact h1 ⟨x, hx⟩ (subset_closure hxU)
    · obtain ⟨i, hi, hpos⟩ := h1 ⟨x, hx⟩ (subset_closure hxU)
      exact absurd (h0 i hi) hpos.ne'
  · dsimp only at hpos ⊢
    rw [hf hx] at hpos ⊢
    obtain ⟨U, hU, V, hV, hxU, hUV, hVD⟩ := hpair hD
    rcases hFdown U hU V hV j hUV ⟨x, subset_closure hxU, hx⟩ with ⟨y, hy, h1⟩ | ⟨y, hy, i, hi, h1⟩
    · refine ⟨y, hVD hy, y.property, ?_⟩
      rw [hf y.property]
      exact h1 ⟨x, hx⟩ (subset_closure hxU)
    · refine ⟨y, hVD hy, y.property, ?_⟩
      rw [hf y.property]
      have h2 := (mul_eq_zero.mp ((hclosed y).2.1 i j hi)).resolve_left h1.ne'
      exact h2.trans_lt hpos

end TopologyByExample.StarCube
