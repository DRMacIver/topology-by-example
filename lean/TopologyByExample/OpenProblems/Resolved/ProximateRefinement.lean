/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Tactic
import Mathlib.Topology.Separation.Connected

/-!
# Proximate refinements of a map of an arc onto a star

Every continuous map of the unit interval onto a metric space which is nowhere locally constant
is a uniform limit of (discontinuous) surjections with small fibres which carry subcontinua to
sets close to subcontinua. The interval is a `θ₂`-continuum, while a star with five legs is not a
`θ₄`-continuum. So the catalogue's form of Grace's question on proximately refinable images of
`θ_n`-continua has a negative answer. The definition of a proximately refinable map of
Grace and Vought (Topology Proc. 15 (1990), 39–51) is more restrictive: it asks for small preimages
of neighbourhoods. The path used here does not satisfy it.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology unitInterval

namespace TopologyByExample.OpenProblems.Resolved.ProximateRefinement

/-- Distinct points can be chosen in finitely many infinite sets. -/
private theorem exists_injective_choice {Y : Type} [Nonempty Y] (n : ℕ) (A : ℕ → Set Y)
    (hA : ∀ i, i < n → (A i).Infinite) :
    ∃ y : ℕ → Y, (∀ i, i < n → y i ∈ A i) ∧ ∀ i j, i < n → j < n → y i = y j → i = j := by
  classical
  induction n with
  | zero => exact ⟨fun _ ↦ Classical.arbitrary Y, by simp, by simp⟩
  | succ n ih =>
    obtain ⟨y, hy, hinj⟩ := ih fun i hi ↦ hA i (by omega)
    obtain ⟨z, hz, hz'⟩ := (hA n (by omega)).exists_notMem_finset ((Finset.range n).image y)
    have hz2 : ∀ i, i < n → y i ≠ z := fun i hi h ↦
      hz' (Finset.mem_image.2 ⟨i, Finset.mem_range.2 hi, h⟩)
    refine ⟨fun i ↦ if i = n then z else y i, fun i hi ↦ ?_, fun i j hi hj h ↦ ?_⟩
    · by_cases h : i = n
      · subst h; simpa using hz
      · simpa [h] using hy i (by omega)
    · by_cases h1 : i = n <;> by_cases h2 : j = n
      · exact h1.trans h2.symm
      · simp only [h1, h2, ite_true, ite_false] at h
        exact (hz2 j (by omega) h.symm).elim
      · simp only [h1, h2, ite_true, ite_false] at h
        exact (hz2 i (by omega) h).elim
      · simp only [h1, h2, ite_false] at h
        exact hinj i j (by omega) (by omega) h

/-- The piece of a decomposition of the interval into `N` pieces which contains `x`. -/
private noncomputable def idx (N : ℕ) (x : I) : ℕ := min ⌊x.val * N⌋₊ (N - 1)

private theorem idx_lt {N : ℕ} (hN : 0 < N) (x : I) : idx N x < N :=
  (min_le_right _ _).trans_lt (by omega)

private theorem idx_bounds {N : ℕ} (hN : 0 < N) (x : I) :
    (idx N x : ℝ) ≤ x.val * N ∧ x.val * N ≤ idx N x + 1 := by
  have h0 : 0 ≤ x.val * N := mul_nonneg x.property.1 (Nat.cast_nonneg N)
  constructor
  · exact (Nat.cast_le.2 (min_le_left _ _)).trans (Nat.floor_le h0)
  · rcases le_total ⌊x.val * N⌋₊ (N - 1) with h | h
    · rw [idx, min_eq_left h]; exact (Nat.lt_floor_add_one _).le
    · rw [idx, min_eq_right h, Nat.cast_sub hN]
      have := mul_le_mul_of_nonneg_right x.property.2 (Nat.cast_nonneg (α := ℝ) N)
      push_cast; linarith

/-- The closed pieces. -/
private def J (N i : ℕ) : Set I := {x | (i : ℝ) ≤ x.val * N ∧ x.val * N ≤ i + 1}

private theorem mem_J {N : ℕ} (hN : 0 < N) (x : I) : x ∈ J N (idx N x) := idx_bounds hN x

private theorem ordConnected_J (N i : ℕ) : (J N i).OrdConnected := by
  refine ⟨fun x hx y hy z hz ↦ ⟨?_, ?_⟩⟩
  · exact hx.1.trans (mul_le_mul_of_nonneg_right (Subtype.coe_le_coe.2 hz.1) (Nat.cast_nonneg N))
  · exact (mul_le_mul_of_nonneg_right (Subtype.coe_le_coe.2 hz.2) (Nat.cast_nonneg N)).trans hy.2

private theorem isClosed_J (N i : ℕ) : IsClosed (J N i) := by
  have h : Continuous fun x : I ↦ x.val * N := by fun_prop
  exact (isClosed_le continuous_const h).inter (isClosed_le h continuous_const)

private theorem dist_J {N i : ℕ} (hN : 0 < N) {x y : I} (hx : x ∈ J N i) (hy : y ∈ J N i) :
    dist x y ≤ 1 / N := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  rw [Subtype.dist_eq, Real.dist_eq, abs_le, le_div_iff₀ hN', neg_le, ← sub_nonneg]
  constructor
  · rw [sub_nonneg, le_div_iff₀ hN']; linarith [hx.1, hy.2]
  · linarith [hx.2, hy.1]

/-- The points of the interval belonging to a given piece form a set of the cardinality of the
continuum, which can be mapped onto any nonempty set of at most that size. -/
private theorem piece_card {N i : ℕ} (hN : 0 < N) (hi : i < N) :
    Cardinal.mk {x : I // idx N x = i} = Cardinal.continuum := by
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN
  have hi' : (i : ℝ) + 1 ≤ N := by exact_mod_cast hi
  refine le_antisymm ?_ ?_
  · refine (Cardinal.mk_subtype_le _).trans ?_
    refine (Cardinal.mk_subtype_le _).trans ?_
    exact Cardinal.mk_real.le
  · rw [← Cardinal.mk_Ioo_real (div_lt_div_of_pos_right (lt_add_one (i : ℝ)) hN')]
    have key (x : Ioo ((i : ℝ) / N) ((i + 1) / N)) :
        0 ≤ x.val ∧ x.val ≤ 1 ∧ ⌊x.val * N⌋₊ = i := by
      have h1 := (div_lt_iff₀ hN').1 x.property.1
      have h2 := (lt_div_iff₀ hN').1 x.property.2
      have h0 : 0 ≤ x.val := le_trans (by positivity) x.property.1.le
      refine ⟨h0, ?_, (Nat.floor_eq_iff (by positivity)).2 ⟨h1.le, h2⟩⟩
      exact x.property.2.le.trans ((div_le_one hN').2 hi')
    refine Cardinal.mk_le_of_injective (f := fun x ↦
      (⟨⟨x.val, (key x).1, (key x).2.1⟩, ?_⟩ : {x : I // idx N x = i})) ?_
    · rw [idx, (key x).2.2]; omega
    · intro x y h
      exact Subtype.ext (congrArg (fun z : {x : I // idx N x = i} ↦ z.val.val) h)

/-- The approximation of a nowhere locally constant surjection of the interval. -/
private theorem exists_refinement {Y : Type} [MetricSpace Y] {f : I → Y} (hf : Continuous f)
    (hsurj : Function.Surjective f)
    (hnc : ∀ a b : I, a < b → ∃ s ∈ Icc a b, ∃ t ∈ Icc a b, f s ≠ f t) (ε : ℝ) (hε : 0 < ε) :
    ∃ g : I → Y, Function.Surjective g ∧ (∀ x, dist (f x) (g x) < ε) ∧
      (∀ y x₁ x₂, g x₁ = y → g x₂ = y → dist x₁ x₂ < ε) ∧
      ∀ K : Set I, IsCompact K → IsConnected K →
        ∃ L : Set Y, IsCompact L ∧ IsConnected L ∧ g '' K ⊆ L ∧
          ∀ y ∈ L, ∃ x ∈ K, dist (g x) y < ε := by
  classical
  have : Nonempty Y := ⟨f 0⟩
  obtain ⟨δ, hδ, huc⟩ := Metric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous hf) ε hε
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / min ε δ)
  have hmin : 0 < min ε δ := lt_min hε hδ
  have hN0 : 0 < N := by
    have : (0 : ℝ) < N := (by positivity : 0 < 1 / min ε δ).trans hN
    exact_mod_cast this
  have hN' : (0 : ℝ) < N := by exact_mod_cast hN0
  have hsmall : 1 / (N : ℝ) < min ε δ := (one_div_lt hN' hmin).2 hN
  have near {i : ℕ} {x y : I} (hx : x ∈ J N i) (hy : y ∈ J N i) : dist (f x) (f y) < ε :=
    huc (((dist_J hN0 hx hy).trans_lt hsmall).trans_le (min_le_right _ _))
  -- the images of the pieces are infinite
  have hinf : ∀ i, i < N → (f '' J N i).Infinite := by
    intro i hi
    have hi' : (i : ℝ) + 1 ≤ N := by exact_mod_cast hi
    let a : I := ⟨i / N, by positivity, (div_le_one hN').2 (by linarith)⟩
    let b : I := ⟨(i + 1) / N, by positivity, (div_le_one hN').2 hi'⟩
    have hab : a < b := Subtype.mk_lt_mk.2 (div_lt_div_of_pos_right (lt_add_one _) hN')
    have ha : a ∈ J N i := by
      simp only [J, mem_ofPred_eq, a, div_mul_cancel₀ _ hN'.ne']; constructor <;> linarith
    have hb : b ∈ J N i := by
      simp only [J, mem_ofPred_eq, b, div_mul_cancel₀ _ hN'.ne']; constructor <;> linarith
    obtain ⟨s, hs, t, ht, hst⟩ := hnc a b hab
    have hsub := (ordConnected_J N i).out ha hb
    refine ((ordConnected_J N i).isPreconnected.image f hf.continuousOn).infinite_of_nontrivial ?_
    exact ⟨f s, mem_image_of_mem f (hsub hs), f t, mem_image_of_mem f (hsub ht), hst⟩
  obtain ⟨y, hy, hinj⟩ := exists_injective_choice N _ hinf
  -- each point of the target is assigned to one piece
  have assign (z : Y) : ∃ i, i < N ∧ z ∈ f '' J N i ∧ ∀ j, j < N → y j = z → j = i := by
    by_cases h : ∃ j, j < N ∧ y j = z
    · obtain ⟨j, hj, rfl⟩ := h
      exact ⟨j, hj, hy j hj, fun k hk h ↦ hinj k j hk hj h⟩
    · obtain ⟨x, rfl⟩ := hsurj z
      exact ⟨idx N x, idx_lt hN0 x, mem_image_of_mem f (mem_J hN0 x),
        fun j hj h' ↦ (h ⟨j, hj, h'⟩).elim⟩
  choose a haN haJ hay using assign
  have hYc : Cardinal.mk Y ≤ Cardinal.continuum := by
    refine (Cardinal.mk_le_of_surjective hsurj).trans ?_
    exact (Cardinal.mk_subtype_le _).trans Cardinal.mk_real.le
  have onto (i : ℕ) (hi : i < N) :
      ∃ g : {x : I // idx N x = i} → {z : Y // a z = i}, Function.Surjective g := by
    have : Nonempty {z : Y // a z = i} := ⟨⟨y i, (hay _ i hi rfl).symm⟩⟩
    obtain ⟨e⟩ : Nonempty ({z : Y // a z = i} ↪ {x : I // idx N x = i}) := by
      rw [← Cardinal.le_def, piece_card hN0 hi]
      exact (Cardinal.mk_subtype_le _).trans hYc
    exact ⟨Function.invFun e, Function.invFun_surjective e.injective⟩
  choose G hG using onto
  let g (x : I) : Y := (G (idx N x) (idx_lt hN0 x) ⟨x, rfl⟩).val
  have hga (x : I) : a (g x) = idx N x := (G (idx N x) (idx_lt hN0 x) ⟨x, rfl⟩).property
  have hgJ (x : I) : g x ∈ f '' J N (idx N x) := hga x ▸ haJ (g x)
  refine ⟨g, fun z ↦ ?_, fun x ↦ ?_, fun z x₁ x₂ h₁ h₂ ↦ ?_, fun K hK hKc ↦ ?_⟩
  · obtain ⟨⟨x, hx⟩, hxz⟩ := hG (a z) (haN z) ⟨z, rfl⟩
    refine ⟨x, ?_⟩
    have : ∀ i (hi : i < N) (h : idx N x = i),
        (G (idx N x) (idx_lt hN0 x) ⟨x, rfl⟩).val = (G i hi ⟨x, h⟩).val := by
      rintro i hi rfl; rfl
    exact (this _ (haN z) hx).trans (congrArg Subtype.val hxz)
  · obtain ⟨u, hu, hux⟩ := hgJ x
    rw [← hux]
    exact near (mem_J hN0 x) hu
  · have : idx N x₁ = idx N x₂ := by rw [← hga, ← hga, h₁, h₂]
    exact ((dist_J hN0 (this ▸ mem_J hN0 x₁) (mem_J hN0 x₂)).trans_lt hsmall).trans_le
      (min_le_left _ _)
  · let T : Set ℕ := {i | i < N ∧ ∃ x ∈ K, idx N x = i}
    have hT : T.Finite := (finite_Iio N).subset fun i hi ↦ hi.1
    have hsub {i : ℕ} (hi : i ∈ T) : f '' J N i ⊆ ⋃ i ∈ T, f '' J N i :=
      subset_biUnion_of_mem (u := fun i ↦ f '' J N i) hi
    have hKT : f '' K ⊆ ⋃ i ∈ T, f '' J N i := by
      rintro _ ⟨x, hx, rfl⟩
      exact hsub ⟨idx_lt hN0 x, x, hx, rfl⟩ (mem_image_of_mem f (mem_J hN0 x))
    obtain ⟨k, hk⟩ := hKc.nonempty
    refine ⟨⋃ i ∈ T, f '' J N i,
      hT.isCompact_biUnion fun i _ ↦ (isClosed_J N i).isCompact.image hf,
      ⟨⟨f k, hKT (mem_image_of_mem f hk)⟩, ?_⟩, ?_, ?_⟩
    · refine isPreconnected_of_forall (f k) fun z hz ↦ ?_
      obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.1 hz
      obtain ⟨-, x, hxK, hxi⟩ := id hi
      refine ⟨f '' K ∪ f '' J N i, union_subset hKT (hsub hi),
        Or.inl (mem_image_of_mem f hk), Or.inr hzi, ?_⟩
      exact IsPreconnected.union (f x) (mem_image_of_mem f hxK)
        (mem_image_of_mem f (hxi ▸ mem_J hN0 x)) (hKc.isPreconnected.image f hf.continuousOn)
        ((ordConnected_J N i).isPreconnected.image f hf.continuousOn)
    · rintro _ ⟨x, hx, rfl⟩
      exact hsub ⟨idx_lt hN0 x, x, hx, rfl⟩ (hgJ x)
    · intro z hz
      obtain ⟨i, ⟨-, x, hxK, rfl⟩, u, hu, rfl⟩ := mem_iUnion₂.1 hz
      obtain ⟨w, hw, hwx⟩ := hgJ x
      exact ⟨x, hxK, by rw [← hwx]; exact near hw hu⟩

/-- The path running once along each leg of a star with five legs. -/
private noncomputable def path (t : I) : Fin 5 → ℝ :=
  fun i ↦ max 0 (1 - |10 * t.val - (2 * (i.val : ℝ) + 1)|)

private theorem continuous_path : Continuous path := by unfold path; fun_prop

/-- The star with five legs. -/
private abbrev Star : Type := range path

private theorem path_pos {t : I} {i : Fin 5} (h : 0 < path t i) :
    2 * (i.val : ℝ) < 10 * t.val ∧ 10 * t.val < 2 * i.val + 2 := by
  have h1 : 0 < 1 - |10 * t.val - (2 * (i.val : ℝ) + 1)| := by
    by_contra h2
    rw [path, max_eq_left (not_lt.1 h2)] at h
    exact lt_irrefl _ h
  have h2 := abs_lt.1 (sub_pos.1 h1)
  constructor <;> linarith [h2.1, h2.2]

private theorem path_unique {t : I} {i j : Fin 5} (h : 0 < path t i) (h' : 0 < path t j) :
    i = j := by
  have h1 := path_pos h
  have h2 := path_pos h'
  have h3 : (i.val : ℝ) < j.val + 1 := by linarith
  have h4 : (j.val : ℝ) < i.val + 1 := by linarith
  have h5 : i.val < j.val + 1 := by exact_mod_cast h3
  have h6 : j.val < i.val + 1 := by exact_mod_cast h4
  exact Fin.ext (by omega)

private theorem path_nonconstant (a b : I) (hab : a < b) :
    ∃ s ∈ Icc a b, ∃ t ∈ Icc a b, path s ≠ path t := by
  have hab' : a.val < b.val := hab
  have ha := a.property.1
  have ha1 : a.val < 1 := hab'.trans_le b.property.2
  let k := ⌊10 * a.val⌋₊
  have hk1 : (k : ℝ) ≤ 10 * a.val := Nat.floor_le (by linarith)
  have hk2 : 10 * a.val < k + 1 := Nat.lt_floor_add_one _
  have hk3 : k < 10 := by
    have : (k : ℝ) < 10 := by linarith
    exact_mod_cast this
  let v : ℝ := min b.val ((k + 1) / 10)
  have hv1 : a.val < v := lt_min hab' (by linarith)
  have hv2 : v ≤ b.val := min_le_left _ _
  have hv3 : 10 * v ≤ k + 1 := by have := min_le_right b.val (((k : ℝ) + 1) / 10); linarith
  refine ⟨a, ⟨le_rfl, hab.le⟩, ⟨v, by linarith, hv2.trans b.property.2⟩,
    ⟨hv1.le, hv2⟩, fun h ↦ ?_⟩
  have h' := congrFun h ⟨k / 2, by omega⟩
  simp only [path] at h'
  have hdiv := Nat.div_add_mod k 2
  rcases Nat.mod_two_eq_zero_or_one k with hm | hm
  · have hk : (k : ℝ) = 2 * ((k / 2 : ℕ) : ℝ) := by
      have : k = 2 * (k / 2) := by omega
      exact_mod_cast this
    rw [abs_of_nonpos (by linarith), abs_of_nonpos (by linarith), max_eq_right (by linarith),
      max_eq_right (by linarith)] at h'
    linarith
  · have hk : (k : ℝ) = 2 * ((k / 2 : ℕ) : ℝ) + 1 := by
      have : k = 2 * (k / 2) + 1 := by omega
      exact_mod_cast this
    rw [abs_of_nonneg (by linarith), abs_of_nonneg (by linarith), max_eq_right (by linarith),
      max_eq_right (by linarith)] at h'
    linarith

/-- The complement of a subcontinuum of the interval has at most two components. -/
private theorem interval_components (K : Set I) (hK : IsConnected K) :
    Cardinal.mk {C : Set ↥(Kᶜ) | ∃ x : ↥(Kᶜ), C = connectedComponent x} ≤ ((2 : ℕ) : Cardinal) := by
  classical
  obtain ⟨k, hk⟩ := hK.nonempty
  have hord := hK.isPreconnected.ordConnected
  have same (x y : ↥(Kᶜ)) (h : Icc x.val y.val ⊆ Kᶜ) (hxy : x.val ≤ y.val) :
      connectedComponent x = connectedComponent y := by
    apply connectedComponent_eq
    have hc : IsPreconnected (Subtype.val ⁻¹' Icc x.val y.val : Set ↥(Kᶜ)) := by
      rw [← Topology.IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe,
        inter_eq_right.2 h]
      exact isPreconnected_Icc
    exact hc.subset_connectedComponent (x := x) ⟨le_rfl, hxy⟩ ⟨hxy, le_rfl⟩
  have low (x y : ↥(Kᶜ)) (hx : x.val < k) (hy : y.val < k) :
      connectedComponent x = connectedComponent y := by
    wlog hxy : x.val ≤ y.val generalizing x y
    · exact (this y x hy hx (le_of_not_ge hxy)).symm
    exact same x y (fun z hz hzK ↦ y.property (hord.out hzK hk ⟨hz.2, hy.le⟩)) hxy
  have high (x y : ↥(Kᶜ)) (hx : k < x.val) (hy : k < y.val) :
      connectedComponent x = connectedComponent y := by
    wlog hxy : x.val ≤ y.val generalizing x y
    · exact (this y x hy hx (le_of_not_ge hxy)).symm
    exact same x y (fun z hz hzK ↦ x.property (hord.out hk hzK ⟨hx.le, hz.1⟩)) hxy
  have hinj : Function.Injective fun C : {C : Set ↥(Kᶜ) | ∃ x : ↥(Kᶜ), C = connectedComponent x} ↦
      decide (C.property.choose.val < k) := by
    intro C D h
    have hC := C.property.choose_spec
    have hD := D.property.choose_spec
    have hne (x : ↥(Kᶜ)) : x.val ≠ k := fun h ↦ x.property (h ▸ hk)
    refine Subtype.ext (hC.trans (Eq.trans ?_ hD.symm))
    have h' := decide_eq_decide.1 h
    by_cases h1 : C.property.choose.val < k
    · exact low _ _ h1 (h'.1 h1)
    · exact high _ _ (lt_of_le_of_ne (not_lt.1 h1) (hne _).symm)
        (lt_of_le_of_ne (not_lt.1 fun h2 ↦ h1 (h'.2 h2)) (hne _).symm)
  refine (Cardinal.mk_le_of_injective hinj).trans ?_
  simp

/-- The image of a `θ_n`-continuum under a proximately refinable map, in the sense of the
catalogue, need not be a `θ_{2n}`-continuum. -/
public theorem op4689 : ¬ PearlTopologyProceedings1.PearlG28ProximatelyRefinableImageThetaN := by
  classical
  intro H
  have hsurj : Function.Surjective (rangeFactorization path) := rangeFactorization_surjective
  have hcont : Continuous (rangeFactorization path) := continuous_path.subtype_mk _
  have hcomp : CompactSpace Star := isCompact_iff_compactSpace.1 (isCompact_range continuous_path)
  have hconn : ConnectedSpace Star :=
    isConnected_iff_connectedSpace.1 (isConnected_range continuous_path)
  -- the end points of the legs
  let e (i : Fin 5) : Star := rangeFactorization path
    ⟨(2 * i.val + 1) / 10, by positivity, by
      have : (i.val : ℝ) ≤ 4 := by exact_mod_cast Nat.lt_succ_iff.1 i.isLt
      linarith⟩
  have he (i : Fin 5) : (e i).val i = 1 := by
    change max 0 (1 - |10 * ((2 * (i.val : ℝ) + 1) / 10) - (2 * (i.val : ℝ) + 1)|) = 1
    rw [mul_div_cancel₀ _ (by norm_num : (10 : ℝ) ≠ 0)]; simp
  let v : Star := rangeFactorization path 0
  have hv : v.val = 0 := by
    funext i
    change max 0 (1 - |10 * (0 : ℝ) - (2 * (i.val : ℝ) + 1)|) = 0
    rw [max_eq_left]
    rw [abs_of_nonpos (by linarith [Nat.cast_nonneg (α := ℝ) i.val])]
    linarith [Nat.cast_nonneg (α := ℝ) i.val]
  have hev (i : Fin 5) : e i ∈ ({v} : Set Star)ᶜ := by
    intro h
    have := he i
    rw [mem_singleton_iff.1 h, hv] at this
    simp at this
  have hne : Nontrivial Star := ⟨e 0, v, hev 0⟩
  have hX : IsMetricContinuum I :=
    ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩
  have hY : IsMetricContinuum Star := ⟨⟨hne, hcomp, hconn, inferInstance⟩, inferInstance⟩
  have hθ := (H 2 I Star (rangeFactorization path)
    ⟨hX, fun K _ hKc ↦ interval_components K hKc⟩ hY hcont hsurj
    (exists_refinement hcont hsurj fun a b hab ↦ by
      obtain ⟨s, hs, t, ht, h⟩ := path_nonconstant a b hab
      exact ⟨s, hs, t, ht, fun h' ↦ h (congrArg Subtype.val h')⟩)).2 {v} isCompact_singleton
    isConnected_singleton
  -- the end points lie in different components
  have sep (i j : Fin 5) (hij : connectedComponent (⟨e i, hev i⟩ : ↥(({v} : Set Star)ᶜ)) =
      connectedComponent ⟨e j, hev j⟩) : i = j := by
    let U : Set ↥(({v} : Set Star)ᶜ) := {x | 0 < x.val.val i}
    have hcoord (k : Fin 5) : Continuous fun x : ↥(({v} : Set Star)ᶜ) ↦ x.val.val k :=
      (continuous_apply k).comp (continuous_subtypeVal.comp continuous_subtypeVal)
    have hU : IsOpen U := isOpen_lt continuous_const (hcoord i)
    have hUc : Uᶜ = ⋃ k : {k : Fin 5 // k ≠ i}, {x | 0 < x.val.val k.val} := by
      ext ⟨⟨_, t, rfl⟩, hx⟩
      simp only [U, mem_compl_iff, mem_ofPred_eq, mem_iUnion]
      constructor
      · intro h0
        by_contra hk
        push Not at hk
        refine hx (Subtype.ext ?_)
        rw [hv]
        funext k
        refine le_antisymm ?_ (le_max_left _ _)
        by_cases hki : k = i
        · subst hki; exact not_lt.1 h0
        · exact hk ⟨k, hki⟩
      · rintro ⟨k, hk⟩ h0
        exact k.property (path_unique hk h0)
    have hUcl : IsClopen U := by
      refine ⟨⟨?_⟩, hU⟩
      rw [hUc]
      exact isOpen_iUnion fun k ↦ isOpen_lt continuous_const (hcoord k)
    have h1 : (⟨e i, hev i⟩ : ↥(({v} : Set Star)ᶜ)) ∈ U := by
      change 0 < (e i).val i
      rw [he]; exact one_pos
    have h2 := hUcl.connectedComponent_subset h1 (hij.symm ▸ mem_connectedComponent)
    have h3 : 0 < (e j).val j := by rw [he]; exact one_pos
    exact path_unique h2 h3
  have h5 : Cardinal.mk (Fin 5) ≤ ((2 * 2 : ℕ) : Cardinal) := by
    refine (Cardinal.mk_le_of_injective (f := fun i : Fin 5 ↦
      (⟨connectedComponent ⟨e i, hev i⟩, _, rfl⟩ :
        {C : Set ↥(({v} : Set Star)ᶜ) | ∃ x : ↥(({v} : Set Star)ᶜ), C = connectedComponent x}))
      fun i j h ↦ sep i j (congrArg Subtype.val h)).trans hθ
  rw [Cardinal.mk_fin] at h5
  have h6 : 5 ≤ 2 * 2 := by exact_mod_cast h5
  omega

end TopologyByExample.OpenProblems.Resolved.ProximateRefinement
