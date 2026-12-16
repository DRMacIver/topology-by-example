/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.InnerProductSpace.Continuous
public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.Topology.LocallyFinite
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Spaces.CollapsedErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinity
public import TopologyByExample.Spaces.CompleteErdosInfinityProperties
public import TopologyByExample.Spaces.CompleteErdosTruncation
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# `TopologyByExample.Theorems.ErdosInfinityFixed`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClopenPiBaseObstruction
section _Consolidated_001

/-!
# Diagonal obstructions to countable clopen algebra pi-bases

A continuous height admitting nonempty clopen patches arbitrarily far up
inside every nonempty clopen defeats any countable proposed clopen pi-base.
Complete dyadic Erdős space already satisfies this criterion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped lp

namespace TopologyByExample

/-- Arbitrarily high clopen patches defeat a countable clopen algebra pi-base. -/
theorem exists_clopen_avoiding_countable_refinement {X : Type*} [TopologicalSpace X]
    (h : X → ℝ) (hh : Continuous h) (a : X)
    (hpatch : ∀ U : Set X, IsClopen U → U.Nonempty → ∀ R : ℝ,
      ∃ W : Set X, IsClopen W ∧ W.Nonempty ∧ W ⊆ U ∧ ∀ x ∈ W, R < h x)
    (H : ℕ → Set X) (hH : ∀ n, IsClopen (H n)) (hne : ∀ n, (H n).Nonempty) :
    ∃ U : Set X, IsClopen U ∧ U.Nonempty ∧ ∀ n, ¬H n ⊆ U := by
  choose W hW hWn hWH hWh using fun n ↦ hpatch (H n) (hH n) (hne n) (n + h a)
  have hloc : LocallyFinite W := by
    intro x
    obtain ⟨N, hN⟩ := exists_nat_gt (h x + 1 - h a)
    refine ⟨h ⁻¹' Iio (h x + 1),
      (isOpen_Iio.preimage hh).mem_nhds (by simp), ?_⟩
    apply (finite_lt_nat N).subset
    intro n hn
    obtain ⟨y, hyW, hyh⟩ := hn
    have hny := hWh n y hyW
    have hnN : (n : ℝ) < N := by
      change h y < h x + 1 at hyh
      linarith
    exact_mod_cast hnN
  let V := ⋃ n, W n
  have hV : IsClopen V :=
    ⟨hloc.isClosed_iUnion (fun n ↦ (hW n).isClosed), isOpen_iUnion fun n ↦ (hW n).isOpen⟩
  refine ⟨Vᶜ, hV.compl, ⟨a, ?_⟩, ?_⟩
  · intro ha
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    have hh := hWh n a hn
    have hn0 : (0 : ℝ) ≤ n := Nat.cast_nonneg _
    linarith
  · intro n hsub
    obtain ⟨x, hx⟩ := hWn n
    exact hsub (hWH n hx) (mem_iUnion.mpr ⟨n, hx⟩)

namespace CompleteErdosSpace

/-- The finite rational coordinate vector, regarded as a Hilbert vector. -/
def finiteVector (s : Finset ℕ) (v : s → ℚ) : ℓ²(ℕ, ℝ) :=
  ∑ i : s, lp.single 2 i.val (v i : ℝ)

/-- The finite-vector map is continuous. -/
theorem continuous_finiteVector (s : Finset ℕ) : Continuous (finiteVector s) := by
  apply continuous_finsetSum
  intro i _
  exact (lp.isometry_single (p := 2) i.val).continuous.comp
    (Rat.continuous_coe_real.comp (continuous_apply i))

/-- The finite coordinate map into a finite product of rationals. -/
def finiteCoordinates (s : Finset ℕ) (x : CompleteErdosSpace) : s → ℚ :=
  fun i ↦ ErdosSpace.coordinate (inclusion x) i.val

/-- Finite rational coordinate maps are continuous. -/
theorem continuous_finiteCoordinates (s : Finset ℕ) : Continuous (finiteCoordinates s) := by
  apply continuous_pi
  intro i
  apply Rat.isEmbedding_coe_real.isInducing.continuous_iff.mpr
  simpa only [Function.comp_def, finiteCoordinates, ErdosSpace.coordinate_cast] using
    (ErdosSpace.continuous_coordinate i.val).comp isometry_inclusion.continuous

/-- Reassembling finite coordinates gives the corresponding finite Hilbert sum. -/
theorem finiteVector_finiteCoordinates (s : Finset ℕ) (x : CompleteErdosSpace) :
    finiteVector s (finiteCoordinates s x) = ∑ i ∈ s, lp.single 2 i (x.val i) := by
  simp only [finiteVector, finiteCoordinates, ErdosSpace.coordinate_cast]
  exact Finset.sum_coe_sort s (fun i ↦ lp.single 2 i (x.val i))

/-- A finite coordinate vector cannot have larger norm than the whole vector. -/
theorem norm_finiteVector_le (s : Finset ℕ) (x : CompleteErdosSpace) :
    ‖finiteVector s (finiteCoordinates s x)‖ ≤ ‖x.val‖ := by
  rw [finiteVector_finiteCoordinates]
  apply lp.norm_mono (by norm_num : (2 : ENNReal) ≠ 0)
  intro i
  simp only [lp.coeFn_sum, Finset.sum_apply, lp.single_apply]
  by_cases hi : i ∈ s <;> simp [hi]

/-- A large norm is witnessed by a clopen finite-coordinate condition. -/
theorem exists_clopen_norm_gt {x : CompleteErdosSpace} {R : ℝ} (hx : R < ‖x.val‖) :
    ∃ W : Set CompleteErdosSpace, IsClopen W ∧ x ∈ W ∧ ∀ y ∈ W, R < ‖y.val‖ := by
  have hlim := (continuous_norm.tendsto x.val).comp
    (lp.hasSum_single (p := 2) (by norm_num) x.val)
  obtain ⟨s, hs⟩ := (hlim.eventually (Ioi_mem_nhds hx)).exists
  let V : Set (s → ℚ) := {v | R < ‖finiteVector s v‖}
  have hV : IsOpen V := isOpen_lt continuous_const (continuous_finiteVector s).norm
  have hxV : finiteCoordinates s x ∈ V := by
    change R < ‖finiteVector s (finiteCoordinates s x)‖
    rwa [finiteVector_finiteCoordinates]
  have : CompletelyRegularSpace ℚ := inferInstance
  have : CompletelyRegularSpace (s → ℚ) := inferInstance
  have : Countable (s → ℚ) := inferInstance
  have : ZeroDimensionalSpace (s → ℚ) := inferInstance
  obtain ⟨U, hU, hxU, hUV⟩ := exists_isClopen_mem_of_isOpen hV hxV
  refine ⟨finiteCoordinates s ⁻¹' U, hU.preimage (continuous_finiteCoordinates s), hxU, ?_⟩
  intro y hy
  exact (hUV hy).trans_le (norm_finiteVector_le s y)

/-- Every nonempty clopen contains a nonempty clopen patch of arbitrarily large norm. -/
theorem exists_high_clopen_patch (U : Set CompleteErdosSpace) (hU : IsClopen U)
    (hne : U.Nonempty) (R : ℝ) :
    ∃ W : Set CompleteErdosSpace, IsClopen W ∧ W.Nonempty ∧ W ⊆ U ∧
      ∀ x ∈ W, R < ‖x.val‖ := by
  obtain ⟨x, hx, hnorm⟩ := exists_norm_gt_of_isClopen hU hne R
  obtain ⟨W, hW, hxW, hWh⟩ := exists_clopen_norm_gt hnorm
  exact ⟨U ∩ W, hU.inter hW, ⟨x, hx, hxW⟩, inter_subset_left, fun _ h ↦ hWh _ h.2⟩

/-- No sequence of nonempty clopen sets refines every nonempty clopen of complete Erdős space. -/
theorem no_countable_clopen_pi_base (H : ℕ → Set CompleteErdosSpace)
    (hH : ∀ n, IsClopen (H n)) (hne : ∀ n, (H n).Nonempty) :
    ∃ U : Set CompleteErdosSpace, IsClopen U ∧ U.Nonempty ∧ ∀ n, ¬H n ⊆ U :=
  exists_clopen_avoiding_countable_refinement (fun x ↦ ‖x.val‖)
    continuous_subtypeVal.norm 0 exists_high_clopen_patch H hH hne

end CompleteErdosSpace

namespace CompleteErdosInfinity

/-- The puncture of the dispersion extension is homeomorphic to complete Erdős space. -/
def punctureHomeomorph : CompleteErdosSpace ≃ₜ {z : CompleteErdosInfinity // z ≠ point} where
  toFun x := ⟨ofErdos x, ofErdos_ne_point x⟩
  invFun := punctureRecover
  left_inv _ := ofErdos_injective (ofErdos_punctureRecover _)
  right_inv z := Subtype.ext (ofErdos_punctureRecover z)
  continuous_toFun := continuous_ofErdos.subtype_mk _
  continuous_invFun := continuous_punctureRecover

/-- The puncture of the Polish dispersion extension has no countable clopen algebra pi-base. -/
theorem puncture_no_countable_clopen_pi_base
    (H : ℕ → Set {z : CompleteErdosInfinity // z ≠ point})
    (hH : ∀ n, IsClopen (H n)) (hne : ∀ n, (H n).Nonempty) :
    ∃ U : Set {z : CompleteErdosInfinity // z ≠ point},
      IsClopen U ∧ U.Nonempty ∧ ∀ n, ¬H n ⊆ U := by
  let e := punctureHomeomorph
  obtain ⟨U, hU, hUn, hUH⟩ := CompleteErdosSpace.no_countable_clopen_pi_base
    (fun n ↦ e ⁻¹' H n) (fun n ↦ (hH n).preimage e.continuous)
    (fun n ↦ (hne n).preimage e.surjective)
  refine ⟨e.symm ⁻¹' U, hU.preimage e.symm.continuous, hUn.preimage e.symm.surjective, ?_⟩
  intro n hsub
  apply hUH n
  intro x hx
  have h := hsub hx
  simpa only [mem_preimage, e.symm_apply_apply] using h

end CompleteErdosInfinity

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.ErdosCylinders
section _Consolidated_002

/-!
# Clopen cylinders in complete Erdős space

Near a point of almost maximal norm, finitely many rational coordinates
control Hilbert distance. Conversely, in any clopen neighbourhood we can
increase the norm a little while staying near its centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Filter Topology TopologicalSpace
open scoped lp InnerProductSpace

namespace TopologyByExample.CompleteErdosSpace

private theorem cylinder (x : CompleteErdosSpace) {δ : ℝ} (hd : 0 < δ) :
    ∃ W : Set CompleteErdosSpace, IsClopen W ∧ x ∈ W ∧
      ∀ y ∈ W, ‖y.val‖ ^ 2 ≤ ‖x.val‖ ^ 2 + δ ^ 2 / 16 → dist y x < δ := by
  obtain ⟨n, hn⟩ := (Metric.tendsto_atTop.mp (tendsto_truncate x)) (δ / 4) (by positivity)
  let b := (truncate n x).val
  have hb : ‖x.val - b‖ < δ / 4 := by
    rw [← dist_eq_norm, dist_comm]
    exact hn n le_rfl
  let s := Finset.range n
  let f (v : s → ℚ) := ‖x.val‖ ^ 2 + δ ^ 2 / 16 -
    2 * inner ℝ (finiteVector s v) b + ‖b‖ ^ 2
  have hf : Continuous f := by
    unfold f
    exact (continuous_const.sub (continuous_const.mul
      ((continuous_finiteVector s).inner continuous_const))).add continuous_const
  have he (y : CompleteErdosSpace) : f (finiteCoordinates s y) =
      ‖x.val‖ ^ 2 + δ ^ 2 / 16 - 2 * inner ℝ y.val b + ‖b‖ ^ 2 := by
    have heq : inner ℝ (finiteVector s (finiteCoordinates s y)) b = inner ℝ y.val b := by
      rw [finiteVector_finiteCoordinates]
      change inner ℝ (truncate n y).val (∑ i ∈ Finset.range n, lp.single 2 i (x.val i)) =
        inner ℝ y.val (∑ i ∈ Finset.range n, lp.single 2 i (x.val i))
      simp only [inner_sum, lp.inner_single_right]
      refine Finset.sum_congr rfl fun i hi ↦ ?_
      rw [truncate_apply, ite_eq_left (Finset.mem_range.mp hi)]
    unfold f
    rw [heq]
  have hx : f (finiteCoordinates s x) < (δ / 2) ^ 2 := by
    rw [he]
    nlinarith [norm_sub_sq_real x.val b, norm_nonneg (x.val - b)]
  have : CompletelyRegularSpace ℚ := inferInstance
  have : CompletelyRegularSpace (s → ℚ) := inferInstance
  have : Countable (s → ℚ) := inferInstance
  have : ZeroDimensionalSpace (s → ℚ) := inferInstance
  obtain ⟨U, hU, hxU, hsub⟩ := exists_isClopen_mem_of_isOpen
    (isOpen_lt hf (continuous_const (y := (δ / 2) ^ 2))) (x := finiteCoordinates s x) hx
  refine ⟨finiteCoordinates s ⁻¹' U, hU.preimage (continuous_finiteCoordinates s), hxU, ?_⟩
  intro y hy hy'
  have ht : f (finiteCoordinates s y) < (δ / 2) ^ 2 := hsub hy
  rw [he] at ht
  have hly : ‖y.val - b‖ < δ / 2 := by
    nlinarith [norm_sub_sq_real y.val b, norm_nonneg (y.val - b)]
  change dist y.val x.val < δ
  refine (dist_triangle y.val b x.val).trans_lt ?_
  rw [dist_comm b x.val, dist_eq_norm, dist_eq_norm]
  linarith

/-- A bounded subset meets a clopen refinement in a nonempty set of arbitrarily
small diameter. -/
theorem exists_clopen_small_diam {A V : Set CompleteErdosSpace}
    (hb : ∃ M : ℝ, ∀ x ∈ A, ‖x.val‖ ≤ M) (hv : IsClopen V) (hne : (A ∩ V).Nonempty)
    {ε : ℝ} (he : 0 < ε) :
    ∃ W : Set CompleteErdosSpace, IsClopen W ∧ W ⊆ V ∧ (A ∩ W).Nonempty ∧
      ∀ x ∈ A ∩ W, ∀ y ∈ A ∩ W, dist x y < ε := by
  let S := (fun x : CompleteErdosSpace ↦ ‖x.val‖ ^ 2) '' (A ∩ V)
  obtain ⟨M, hM⟩ := hb
  have hb' : BddAbove S := by
    refine ⟨M ^ 2, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    exact pow_le_pow_left₀ (norm_nonneg _) (hM x hx.1) _
  obtain ⟨_, ⟨x, hx, rfl⟩, hsup⟩ := exists_lt_of_lt_csSup (show S.Nonempty from hne.image _)
    (sub_lt_self (sSup S) (show 0 < (ε / 2) ^ 2 / 16 by positivity))
  obtain ⟨U, hU, hxU, hu⟩ := cylinder x (show 0 < ε / 2 by positivity)
  refine ⟨V ∩ U, hv.inter hU, inter_subset_left, ⟨x, hx.1, hx.2, hxU⟩, ?_⟩
  have near (z : CompleteErdosSpace) (hz : z ∈ A ∩ (V ∩ U)) : dist z x < ε / 2 := by
    have hz' : ‖z.val‖ ^ 2 ≤ sSup S := le_csSup hb' ⟨z, ⟨hz.1, hz.2.1⟩, rfl⟩
    exact hu z hz.2.2 (by linarith)
  intro z hz y hy
  exact (dist_triangle z x y).trans_lt (by rw [dist_comm x y]; linarith [near z hz, near y hy])

/-- A uniform gain in norm near the centre is possible inside every clopen
neighbourhood, however small. -/
theorem exists_growth (x : CompleteErdosSpace) {δ : ℝ} (hd : 0 < δ) :
    ∃ r : ℝ, ‖x.val‖ < r ∧ ∀ W : Set CompleteErdosSpace, IsClopen W → x ∈ W →
      ∃ y ∈ W, dist y x < δ ∧ r < ‖y.val‖ := by
  obtain ⟨U, hU, hxU, hu⟩ := cylinder x hd
  let b := ‖x.val‖ ^ 2 + δ ^ 2 / 16
  have hb : ‖x.val‖ < Real.sqrt b :=
    (Real.lt_sqrt (norm_nonneg _)).mpr (by unfold b; nlinarith)
  obtain ⟨r, hr, hr'⟩ := exists_between hb
  refine ⟨r, hr, fun W hw hx ↦ ?_⟩
  by_contra! h
  let D := (W ∩ U) ∩ {y : CompleteErdosSpace | ‖y.val‖ ≤ r}
  have hD : IsClopen D := by
    have hc : Continuous (fun y : CompleteErdosSpace ↦ ‖y.val‖) := continuous_subtypeVal.norm
    refine ⟨(hw.isClosed.inter hU.isClosed).inter (isClosed_le hc continuous_const), ?_⟩
    have he : D = (W ∩ U) ∩ {y : CompleteErdosSpace | ‖y.val‖ < Real.sqrt b} := by
      refine Subset.antisymm (fun y hy ↦ ⟨hy.1, lt_of_le_of_lt hy.2 hr'⟩) ?_
      rintro y ⟨hy, hy'⟩
      have hsq := (Real.lt_sqrt (norm_nonneg y.val)).mp hy'
      exact ⟨hy, h y hy.1 (hu y hy.2 hsq.le)⟩
    rw [he]
    exact (hw.isOpen.inter hU.isOpen).inter (isOpen_lt hc continuous_const)
  exact not_clopen_bounded hD ⟨x, ⟨hx, hxU⟩, hr.le⟩ r (fun _ hy ↦ hy.2)

end TopologyByExample.CompleteErdosSpace

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.ErdosInfinityFixed
section _Consolidated_003

/-!
# Fixed points on the dyadic Erdős dispersion space

Nested clopen patches shrink the fibre over infinity to a point but allow
growth of the norm just outside that fibre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter Metric

namespace TopologyByExample.CompleteErdosInfinity

private theorem bounded_away {U : Set CompleteErdosInfinity} (hu : IsOpen U) (hp : point ∈ U) :
    ∃ M : ℝ, ∀ x : CompleteErdosSpace, ofErdos x ∉ U → ‖x.val‖ ≤ M := by
  obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hu point hp
  refine ⟨r⁻¹, fun x hx ↦ ?_⟩
  have hd : r ≤ dist (ofErdos x) point := le_of_not_gt fun h ↦ hx (hball h)
  rw [dist_ofErdos_point] at hd
  have hi := (inv_le_inv₀ (NormInfinity.height_pos x.val) hr).mpr hd
  have hb : 1 + ‖x.val‖ ≤ r⁻¹ := by simpa [NormInfinity.height] using hi
  linarith

private theorem patch_connected {W : Set CompleteErdosSpace} (hw : IsClopen W) :
    IsPreconnected (insert point (ofErdos '' W)) := by
  let S := insert point (ofErdos '' W)
  have aux (U V : Set CompleteErdosInfinity) (hu : IsOpen U) (hv : IsOpen V)
      (hp : point ∈ U) (hcov : S ⊆ U ∪ V) (hne : (S ∩ V).Nonempty)
      (hd : ∀ z ∈ S, z ∈ U → z ∉ V) : False := by
    obtain ⟨M, hm⟩ := bounded_away hu hp
    let B := W ∩ ofErdos ⁻¹' V
    have hc : IsClopen B := by
      refine ⟨isOpen_compl_iff.mp ?_, hw.isOpen.inter (hv.preimage continuous_ofErdos)⟩
      have he : Bᶜ = Wᶜ ∪ ofErdos ⁻¹' U := by
        ext x
        by_cases hx : x ∈ W
        · have hs : ofErdos x ∈ S := Or.inr ⟨x, hx, rfl⟩
          have hc := hcov hs
          simp only [B, mem_compl_iff, mem_inter_iff, mem_preimage, mem_union, hx, true_and,
            not_true_eq_false, false_or]
          exact ⟨fun h ↦ hc.resolve_right h, hd _ hs⟩
        simp [B, hx]
      rw [he]
      exact hw.compl.isOpen.union (hu.preimage continuous_ofErdos)
    have hn : B.Nonempty := by
      obtain ⟨z, hz, hzv⟩ := hne
      rcases hz with rfl | ⟨x, hx, rfl⟩
      · exact (hd _ (mem_insert _ _) hp hzv).elim
      exact ⟨x, hx, hzv⟩
    exact CompleteErdosSpace.not_clopen_bounded hc hn M fun x hx ↦
      hm x fun h ↦ hd _ (Or.inr ⟨x, hx.1, rfl⟩) h hx.2
  intro U V hu hv hcov hne hne'
  by_contra h
  rcases hcov (mem_insert _ _) with hp | hp
  · exact aux U V hu hv hp hcov hne' (fun z hz h1 h2 ↦ h ⟨z, hz, h1, h2⟩)
  exact aux V U hv hu hp (by rwa [union_comm]) hne
    (fun z hz h1 h2 ↦ h ⟨z, hz, h2, h1⟩)

variable {Y : Type*} [TopologicalSpace Y] {p : Y}

private theorem constant_on_patch (ht : IsTotallyDisconnected ({p}ᶜ : Set Y))
    {f : CompleteErdosInfinity → Y}
    (hf : Continuous f) (hp : f point ≠ p)
    {W : Set CompleteErdosSpace} (hw : IsClopen W)
    (ha : ∀ x ∈ W, f (ofErdos x) ≠ p) {x : CompleteErdosSpace} (hx : x ∈ W) :
    f (ofErdos x) = f point := by
  have h := (patch_connected hw).image f hf.continuousOn
  refine ht _ ?_ h
    (mem_image_of_mem f (Or.inr ⟨x, hx, rfl⟩)) (mem_image_of_mem f (mem_insert _ _))
  rintro _ ⟨z, hz, rfl⟩
  rcases hz with rfl | ⟨y, hy, rfl⟩
  · exact hp
  exact ha y hy

open CompleteErdosSpace

private theorem fibre_patch {A : Set CompleteErdosSpace} (hc : IsClosed A)
    (hne : A.Nonempty) (hb : ∃ M : ℝ, ∀ x ∈ A, ‖x.val‖ ≤ M) :
    ∃ x ∈ A, ∀ ε : ℝ, 0 < ε → ∃ W : Set CompleteErdosSpace, IsClopen W ∧
      x ∈ W ∧ ∀ y ∈ A ∩ W, dist y x < ε := by
  let D := {V : Set CompleteErdosSpace // IsClopen V ∧ (A ∩ V).Nonempty}
  let r := fun n : ℕ ↦ 1 / ((n : ℝ) + 1)
  have step (n : ℕ) (V : D) : ∃ W : D, W.val ⊆ V.val ∧
      ∀ x ∈ A ∩ W.val, ∀ y ∈ A ∩ W.val, dist x y < r n := by
    obtain ⟨W, hw, hsub, hn, hd⟩ := exists_clopen_small_diam hb V.property.1 V.property.2
      (show 0 < r n by unfold r; positivity)
    exact ⟨⟨W, hw, hn⟩, hsub, hd⟩
  choose next hs hd using step
  let W : ℕ → D := Nat.rec ⟨univ, isClopen_univ, by simpa using hne⟩ next
  have hm : Antitone fun n ↦ (W n).val := antitone_nat_of_succ_le fun n ↦ hs n (W n)
  choose u hu using fun n ↦ (W n).property.2
  have small (ε : ℝ) (he : 0 < ε) : ∃ n, r n < ε :=
    ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually (gt_mem_nhds he)).exists
  have hcu : CauchySeq u := by
    refine Metric.cauchySeq_iff.mpr fun ε he ↦ ?_
    obtain ⟨n, hn⟩ := small ε he
    refine ⟨n+1, fun i hi j hj ↦ lt_trans ?_ hn⟩
    exact hd n (W n) _ ⟨(hu i).1, hm hi (hu i).2⟩ _ ⟨(hu j).1, hm hj (hu j).2⟩
  obtain ⟨x, hx⟩ := cauchySeq_tendsto_of_complete hcu
  have hxa := hc.mem_of_tendsto hx (Eventually.of_forall fun n ↦ (hu n).1)
  have hxw (n : ℕ) : x ∈ (W n).val :=
    (W n).property.1.isClosed.mem_of_tendsto hx
      ((eventually_ge_atTop n).mono fun i hi ↦ hm hi (hu i).2)
  refine ⟨x, hxa, fun ε he ↦ ?_⟩
  obtain ⟨n, hn⟩ := small ε he
  exact ⟨_, (W (n+1)).property.1, hxw (n+1), fun y hy ↦
    lt_trans (hd n (W n) y hy _ ⟨hxa, hxw (n+1)⟩) hn⟩

/-- A nonconstant map to a T₁ dispersion space must send infinity to the dispersion point. -/
theorem constant_of_moves_point [T1Space Y] (ht : IsTotallyDisconnected ({p}ᶜ : Set Y))
    {f : CompleteErdosInfinity → Y} (hf : Continuous f) (hp : f point ≠ p)
    (z : CompleteErdosInfinity) : f z = f point := by
  let A := (f ∘ ofErdos) ⁻¹' {p}
  have hc : IsClosed A := isClosed_singleton.preimage (hf.comp continuous_ofErdos)
  by_cases hn : A.Nonempty
  · obtain ⟨M, hm⟩ := bounded_away (U := f ⁻¹' {p}ᶜ)
      (isClosed_singleton.isOpen_compl.preimage hf) hp
    have hb : ∃ M : ℝ, ∀ x ∈ A, ‖x.val‖ ≤ M :=
      ⟨M, fun x hx ↦ hm x fun h ↦ h hx⟩
    obtain ⟨x, hx, hpatch⟩ := fibre_patch hc hn hb
    have ho := (isClosed_singleton (x := f point)).isOpen_compl.preimage
      (hf.comp continuous_ofErdos)
    have hne : f (ofErdos x) ≠ f point := fun h ↦ hp (h.symm.trans hx)
    obtain ⟨δ, hd, hball⟩ := Metric.isOpen_iff.mp ho x hne
    obtain ⟨r, hr, hg⟩ := exists_growth x hd
    obtain ⟨W, hw, hxw, hs⟩ := hpatch _ (sub_pos.mpr hr)
    obtain ⟨y, hy, hdist, hyr⟩ := hg W hw hxw
    obtain ⟨V, hv, hyv, hh⟩ := exists_clopen_norm_gt hyr
    exfalso
    apply hball hdist
    refine constant_on_patch ht hf hp (hw.inter hv) (fun z hz h ↦ ?_) ⟨hy, hyv⟩
    have h1 := hs z ⟨h, hz.1⟩
    have h2 := hh z hz.2
    have h3 := norm_sub_norm_le z.val x.val
    rw [← dist_eq_norm] at h3
    change _ ≤ dist z x at h3
    linarith
  obtain rfl | ⟨x, rfl⟩ := eq_point_or_mem_range z
  · rfl
  exact constant_on_patch ht hf hp isClopen_univ (fun y _ h ↦ hn ⟨y, h⟩) (mem_univ x)

/-- Jointly surjective continuous branches meeting at the dispersion point suffice. -/
theorem fixed_of_branches [T1Space Y] (ht : IsTotallyDisconnected ({p}ᶜ : Set Y))
    {ι : Type*} (b : ι → CompleteErdosInfinity → Y) (hc : ∀ i, Continuous (b i))
    (hp : ∀ i, b i point = p) (hs : ∀ y, ∃ i x, b i x = y) : FixedPointProperty Y := by
  constructor
  intro f hf
  by_cases he : f p = p
  · exact ⟨p, he⟩
  obtain ⟨i, x, hx⟩ := hs (f p)
  have h := constant_of_moves_point ht (hf.comp (hc i)) (by simpa [Function.comp, hp]) x
  exact ⟨f p, by simpa only [Function.comp_apply, hx, hp] using h⟩

/-- Every continuous self-map of the complete Erdős dispersion space has a fixed point. -/
theorem fixedPointProperty : FixedPointProperty CompleteErdosInfinity :=
  fixed_of_branches isTotallyDisconnected_compl_point (fun _ : Unit ↦ id)
    (fun _ ↦ continuous_id) (fun _ ↦ rfl) (fun x ↦ ⟨(), x, rfl⟩)

open CollapsedErdosInfinity

/-- The quotient collapsing a countable closed set containing infinity also has fixed points. -/
theorem collapsed_fixedPointProperty : FixedPointProperty CollapsedErdosInfinity :=
  fixed_of_branches (Collapse.isTotallyDisconnected_compl_collapsed
    collapsedSet_spec.2.2.2.1 collapsedSet_spec.1 isTotallyDisconnected_compl_point)
    (fun _ : Unit ↦ Collapse.mk collapsedSet) (fun _ ↦ Collapse.continuous_mk)
    (fun _ ↦ rfl) fun y ↦ ⟨(), Collapse.surjective_mk y⟩

end TopologyByExample.CompleteErdosInfinity

end
end _Consolidated_003
