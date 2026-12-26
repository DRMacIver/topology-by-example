/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SymmetricRetract
public import TopologyByExample.Theorems.PolishSpacesProperties
import all TopologyByExample.OpenProblems.Resolved.SymmetricRetract
import all TopologyByExample.Theorems.DendriteLocal
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.Consolidated.Deep
import Mathlib.Tactic

/-!
# Small circles in the factor of a symmetric product

Let `Y` be a Peano continuum whose `n`-th symmetric product is locally contractible and has
dimension at most `n`. Then `Y` contains no arbitrarily small simple closed curves near a given
point (`exists_nhds_noCircle`): such a curve would bound a singular disc in a small set, and the
product of this disc with `n - 1` disjoint arcs would map to the symmetric product in such a way
that opposite faces of the cube `Iⁿ⁺¹` have disjoint images, contrary to the bound on the
dimension. A space without small simple closed curves is rim-finite (`rimFinite_of_noCircle`).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.DendriteTheory

namespace TopologyByExample.OpenProblems.Resolved.SymmetricProducts

variable {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z] {n : ℕ}

/-- If the symmetric product is locally connected, then so is the factor. -/
public theorem locallyConnectedSpace_factor [T2Space Y] [NeZero n]
    [LocallyConnectedSpace (SymmetricProductSpace Y n)] : LocallyConnectedSpace Y := by
  refine locallyConnectedSpace_iff_connected_subsets.2 fun y U hU ↦ ?_
  let s : Y → SymmetricProductSpace Y n := fun z ↦ tuple fun _ ↦ z
  have hs : Continuous s := continuous_tuple.comp (by fun_prop)
  have hsp : ∀ z, pts (s z) = {z} := fun z ↦ range_const
  have h1 : {A : SymmetricProductSpace Y n | pts A ⊆ interior U} ∈ 𝓝 (s y) :=
    (isOpen_subset isOpen_interior).mem_nhds (by
      rw [mem_ofPred_eq, hsp]
      exact singleton_subset_iff.2 (mem_interior_iff_mem_nhds.2 hU))
  obtain ⟨W, hW, hWc, hWU⟩ := locallyConnectedSpace_iff_connected_subsets.1 inferInstance _ _ h1
  refine ⟨⋃ A ∈ W, pts A, mem_of_superset (hs.continuousAt.preimage_mem_nhds hW) fun z hz ↦
    mem_iUnion₂.2 ⟨s z, hz, by rw [hsp]; rfl⟩, ?_,
    iUnion₂_subset fun A hA ↦ (hWU hA).trans interior_subset⟩
  have hyW : s y ∈ W := mem_of_mem_nhds hW
  have hyU : y ∈ ⋃ A ∈ W, pts A := mem_iUnion₂.2 ⟨s y, hyW, by rw [hsp]; rfl⟩
  -- a separation of the union gives a separation of `W`
  have key : ∀ G H : Set Y, IsOpen G → IsOpen H → (⋃ A ∈ W, pts A) ⊆ G ∪ H → y ∈ G →
      ((⋃ A ∈ W, pts A) ∩ H).Nonempty → ((⋃ A ∈ W, pts A) ∩ (G ∩ H)).Nonempty := by
    intro G H hG hH hc hyG ⟨z, hz, hzH⟩
    obtain ⟨A, hA, hzA⟩ := mem_iUnion₂.1 hz
    by_contra hne
    obtain ⟨B, hB, hB1, hB2⟩ := hWc _ _ (isOpen_subset hG) (isOpen_meets hH) (fun B hB ↦ by
        by_cases h : pts B ⊆ G
        · exact Or.inl h
        · obtain ⟨x, hx, hxG⟩ := not_subset.1 h
          exact Or.inr ⟨x, hx, (hc (mem_iUnion₂.2 ⟨B, hB, hx⟩)).resolve_left hxG⟩)
      ⟨s y, hyW, by rw [mem_ofPred_eq, hsp]; exact singleton_subset_iff.2 hyG⟩
      ⟨A, hA, z, hzA, hzH⟩
    obtain ⟨x, hx, hxH⟩ := hB2
    exact hne ⟨x, mem_iUnion₂.2 ⟨B, hB, hx⟩, hB1 hx, hxH⟩
  intro G H hG hH hc h2 h3
  rcases hc hyU with hy | hy
  · exact key G H hG hH hc hy h3
  · rw [inter_comm G H]
    exact key H G hH hG (by rwa [union_comm]) hy h2

/-- A map from a cube to a space of smaller dimension identifies two points of opposite faces. -/
theorem exists_face_eq [NormalSpace Z] [T2Space Z] (hZ : TopologyByExample.CoveringDimLe Z n)
    {f : (Fin (n + 1) → I) → Z} (hf : Continuous f) :
    ∃ i, ∃ x y, x i = 0 ∧ y i = 1 ∧ f x = f y := by
  by_contra h
  push Not at h
  have hcl : ∀ (i : Fin (n + 1)) (c : I), IsClosed (f '' {x | x i = c}) := fun i c ↦
    ((isClosed_eq (continuous_apply i) continuous_const).isCompact.image hf).isClosed
  obtain ⟨L, hL, hL0⟩ :=
    Solutions.Deep1PolishHighDimTD.exists_empty_iInter_partitions_of_coveringDimLe hZ
      (fun i ↦ f '' {x | x i = 0}) (fun i ↦ f '' {x | x i = 1}) fun i ↦
      ⟨hcl i 0, hcl i 1, disjoint_left.2 (by
        rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, hxy⟩
        exact h i x y hx hy hxy.symm)⟩
  obtain ⟨x, hx⟩ := PolishSpaces.cube_partition_nonempty_iInter (n + 1)
    (fun i ↦ f ⁻¹' L i) fun i ↦ by
    obtain ⟨h1, U, V, hU, hV, hd, hA, hB, hUV⟩ := hL i
    exact ⟨h1.preimage hf, f ⁻¹' U, f ⁻¹' V, hU.preimage hf, hV.preimage hf, hd.preimage f,
      image_subset_iff.1 hA, image_subset_iff.1 hB, by rw [← preimage_union, hUV, preimage_compl]⟩
  have h1 : f x ∈ ⋂ i, L i := mem_iInter.2 fun i ↦ mem_iInter.1 hx i
  rw [hL0] at h1
  exact h1

/-- The entries of a tuple of points of given disjoint sets are determined by the set of the
entries. -/
theorem tuple_eq [T1Space Y] [NeZero n] {U : Fin n → Set Y}
    (hU : ∀ i j, i ≠ j → Disjoint (U i) (U j)) {u v : Fin n → Y} (hu : ∀ i, u i ∈ U i)
    (hv : ∀ i, v i ∈ U i) (h : tuple u = tuple v) : u = v := by
  funext i
  have h1 : u i ∈ pts (tuple v) := by
    rw [← h]
    exact mem_range_self i
  obtain ⟨j, hj⟩ := h1
  by_cases hij : i = j
  · subst hij
    exact hj.symm
  · exact (disjoint_left.1 (hU i j hij) (hu i) (hj ▸ hv j)).elim

/-- A null-homotopic simple closed curve gives a map from the square such that opposite sides have
disjoint images. -/
theorem exists_square {H : I × Circle → Y} (hH : Continuous H) {p : Y} (h1 : ∀ z, H (1, z) = p)
    (h0 : Function.Injective fun z ↦ H (0, z)) : ∃ φ : I × I → Y, Continuous φ ∧
      range φ ⊆ range H ∧ (∀ s t, φ (0, s) ≠ φ (1, t)) ∧ ∀ s t, φ (s, 0) ≠ φ (t, 1) := by
  let D : ℂ → Y := fun w ↦ H (σ (projIcc 0 1 zero_le_one ‖w‖), radial w)
  have hD0 : D 0 = p := by simp [D, h1]
  have hDc : Continuous D := by
    refine continuous_iff_continuousAt.2 fun w ↦ ?_
    have h2 : Continuous fun w : ℂ ↦ σ (projIcc 0 1 zero_le_one ‖w‖) :=
      continuous_symm.comp (continuous_projIcc.comp continuous_norm)
    by_cases hw : w = 0
    · subst hw
      rw [ContinuousAt, hD0]
      intro N hN
      obtain ⟨N', hN', hNo, hpN⟩ := mem_nhds_iff.1 hN
      obtain ⟨u, v, hu, -, h1u, hvu, huv⟩ := generalized_tube_lemma (s := {(1 : I)})
        isCompact_singleton (t := (univ : Set Circle)) isCompact_univ (hNo.preimage hH) (by
          rintro ⟨_, z⟩ ⟨rfl, -⟩
          rw [mem_preimage, h1]
          exact hpN)
      have h3 : (fun w : ℂ ↦ σ (projIcc 0 1 zero_le_one ‖w‖)) ⁻¹' u ∈ 𝓝 0 :=
        h2.continuousAt.preimage_mem_nhds (hu.mem_nhds (h1u (by simp)))
      change D ⁻¹' N ∈ 𝓝 0
      exact mem_of_superset h3 fun w hw ↦
        hN' (huv (show (σ (projIcc 0 1 zero_le_one ‖w‖), radial w) ∈ u ×ˢ v from
          ⟨hw, hvu (mem_univ _)⟩))
    · exact hH.continuousAt.comp (f := fun w : ℂ ↦ (σ (projIcc 0 1 zero_le_one ‖w‖), radial w))
        (h2.continuousAt.prodMk (continuousOn_radial.continuousAt
          (isOpen_compl_singleton.mem_nhds hw)))
  have hD1 : ∀ w : ℂ, 1 ≤ ‖w‖ → D w = H (0, radial w) := fun w hw ↦ by
    dsimp only [D]
    rw [projIcc_of_right_le zero_le_one hw]
    congr 2
    exact unitInterval.symm_one
  have hrad : ∀ w : ℂ, (‖w‖ : ℂ) * radial w = w := fun w ↦ Complex.norm_mul_exp_arg_mul_I w
  have hre : ∀ w : ℂ, ‖w‖ * (radial w : ℂ).re = w.re := fun w ↦ by
    conv_rhs => rw [← hrad w]
    rw [Complex.re_ofReal_mul]
  have him : ∀ w : ℂ, ‖w‖ * (radial w : ℂ).im = w.im := fun w ↦ by
    conv_rhs => rw [← hrad w]
    rw [Complex.im_ofReal_mul]
  let c : I × I → ℂ := fun q ↦ ⟨2 * (q.1 : ℝ) - 1, 2 * (q.2 : ℝ) - 1⟩
  have hc : Continuous c := by
    have h2 : c = fun q ↦
        ((2 * (q.1 : ℝ) - 1 : ℝ) : ℂ) + ((2 * (q.2 : ℝ) - 1 : ℝ) : ℂ) * Complex.I :=
      funext fun q ↦ Complex.mk_eq_add_mul_I _ _
    rw [h2]
    fun_prop
  have hn1 : ∀ w : ℂ, |w.re| = 1 → 1 ≤ ‖w‖ := fun w h ↦ h ▸ Complex.abs_re_le_norm w
  have hn2 : ∀ w : ℂ, |w.im| = 1 → 1 ≤ ‖w‖ := fun w h ↦ h ▸ Complex.abs_im_le_norm w
  refine ⟨D ∘ c, hDc.comp hc, ?_, fun s t h ↦ ?_, fun s t h ↦ ?_⟩
  · rintro _ ⟨q, rfl⟩
    exact mem_range_self _
  · have h2 : (c (0, s)).re = -1 := by simp [c]
    have h3 : (c (1, t)).re = 1 := by simp [c]; norm_num
    have h4 := hn1 _ (by rw [h2]; simp)
    have h5 := hn1 _ (by rw [h3]; simp)
    rw [Function.comp_apply, Function.comp_apply, hD1 _ h4, hD1 _ h5] at h
    have h6 := h0 h
    have h7 := hre (c (0, s))
    have h8 := hre (c (1, t))
    rw [h2, h6] at h7
    rw [h3] at h8
    nlinarith
  · have h2 : (c (s, 0)).im = -1 := by simp [c]
    have h3 : (c (t, 1)).im = 1 := by simp [c]; norm_num
    have h4 := hn2 _ (by rw [h2]; simp)
    have h5 := hn2 _ (by rw [h3]; simp)
    rw [Function.comp_apply, Function.comp_apply, hD1 _ h4, hD1 _ h5] at h
    have h6 := h0 h
    have h7 := him (c (s, 0))
    have h8 := him (c (t, 1))
    rw [h2, h6] at h7
    rw [h3] at h8
    nlinarith

/-- There are no small simple closed curves near a point. -/
public theorem exists_nhds_noCircle [CompactSpace Y] [T2Space Y] [Infinite Y] [NeZero n]
    (harc : ∀ U : Set Y, IsOpen U → U.Nonempty →
      ∃ J : I → Y, Continuous J ∧ Function.Injective J ∧ range J ⊆ U)
    (hd : TopologyByExample.CoveringDimLe (SymmetricProductSpace Y n) n)
    (hlc : LocallyContractibleSpace (SymmetricProductSpace Y n)) (y : Y) :
    ∃ U ∈ 𝓝 y, NoSimpleClosedCurve U := by
  classical
  by_contra hcon
  push Not at hcon
  -- distinct points, one of them `y`
  obtain ⟨S, hyS, hS⟩ := Infinite.exists_superset_card_eq {y} n
    (by rw [Finset.card_singleton]; exact NeZero.one_le)
  let t : Fin n ≃ S := (S.equivFinOfCardEq hS).symm
  let i₀ := t.symm ⟨y, hyS (Finset.mem_singleton_self y)⟩
  have ht₀ : (t i₀ : Y) = y := by rw [Equiv.apply_symm_apply]
  have hti : ∀ i j, i ≠ j → (t i : Y) ≠ t j := fun i j hij h ↦ hij (t.injective (Subtype.ext h))
  obtain ⟨O, hO, hOd⟩ := S.finite_toSet.t2_separation
  let U : Fin n → Set Y := fun i ↦ O (t i)
  have hUo : ∀ i, IsOpen (U i) := fun i ↦ (hO _).2
  have hUd : ∀ i j, i ≠ j → Disjoint (U i) (U j) := fun i j hij ↦
    hOd (t i).property (t j).property (hti i j hij)
  have htU : ∀ i, (t i : Y) ∈ U i := fun i ↦ (hO _).1
  let W : Set (SymmetricProductSpace Y n) :=
    {A | pts A ⊆ ⋃₀ range U ∧ ∀ V ∈ range U, (pts A ∩ V).Nonempty}
  have hW : IsOpen W := isOpen_family (finite_range U) (by
    rintro _ ⟨i, rfl⟩
    exact hUo i)
  have hupd : ∀ z ∈ U i₀, ∀ i, Function.update (fun i ↦ (t i : Y)) i₀ z i ∈ U i := by
    intro z hz i
    by_cases hi : i = i₀
    · rw [hi, Function.update_self]
      exact hz
    · rw [Function.update_of_ne hi]
      exact htU i
  have hWmem : ∀ u : Fin n → Y, (∀ i, u i ∈ U i) → tuple u ∈ W := fun u hu ↦
    ⟨by rintro _ ⟨i, rfl⟩; exact ⟨U i, ⟨i, rfl⟩, hu i⟩,
      by rintro _ ⟨i, rfl⟩; exact ⟨u i, ⟨i, rfl⟩, hu i⟩⟩
  -- the element of a set of `W` in the neighbourhood of `y`
  have hone : ∀ A ∈ W, ∃ z, pts A ∩ U i₀ = {z} := by
    intro A hA
    choose u huA huU using fun i ↦ hA.2 (U i) ⟨i, rfl⟩
    have hinj : Function.Injective u := fun i j h ↦ by
      by_contra hij
      exact disjoint_left.1 (hUd i j hij) (huU i) (h ▸ huU j)
    have h2 : (range u).ncard = n := by
      rw [← Nat.card_coe_set_eq, Nat.card_range_of_injective hinj, Nat.card_fin]
    have h3 : range u = pts A := eq_of_subset_of_ncard_le (range_subset_iff.2 huA)
      ((pts_ncard A).trans h2.ge) (pts_finite A)
    refine ⟨u i₀, Subset.antisymm ?_ (singleton_subset_iff.2 ⟨huA i₀, huU i₀⟩)⟩
    rw [← h3]
    rintro _ ⟨⟨i, rfl⟩, hi⟩
    by_cases hii : i = i₀
    · rw [hii]
      rfl
    · exact (disjoint_left.1 (hUd i i₀ hii) (huU i) hi).elim
  choose q hq using fun A : W ↦ hone A.val A.property
  have hqm : ∀ A : W, q A ∈ pts A.val ∧ q A ∈ U i₀ := fun A ↦ by
    have : q A ∈ pts A.val ∩ U i₀ := by rw [hq A]; rfl
    exact this
  have hqc : Continuous q := by
    refine continuous_def.2 fun V hV ↦ ?_
    have h2 : q ⁻¹' V = Subtype.val ⁻¹' {A | (pts A ∩ (V ∩ U i₀)).Nonempty} := by
      ext A
      constructor
      · exact fun h ↦ ⟨q A, (hqm A).1, h, (hqm A).2⟩
      · rintro ⟨z, hz, hzV, hzU⟩
        have : z ∈ pts A.val ∩ U i₀ := ⟨hz, hzU⟩
        rw [hq A, mem_singleton_iff] at this
        rw [this] at hzV
        exact hzV
    rw [h2]
    exact (isOpen_meets (hV.inter (hUo i₀))).preimage continuous_subtypeVal
  have hqt : ∀ z (hz : z ∈ U i₀) (h : tuple (Function.update (fun i ↦ (t i : Y)) i₀ z) ∈ W),
      q ⟨_, h⟩ = z := by
    intro z hz h
    have h2 : z ∈ pts (tuple (Function.update (fun i ↦ (t i : Y)) i₀ z)) ∩ U i₀ :=
      ⟨⟨i₀, Function.update_self ..⟩, hz⟩
    have h3 := hq ⟨_, h⟩
    dsimp only at h3
    rw [h3] at h2
    exact h2.symm
  -- a small neighbourhood contracts in `W`
  let s : Y → SymmetricProductSpace Y n := fun z ↦ tuple (Function.update (fun i ↦ (t i : Y)) i₀ z)
  have hs : Continuous s := continuous_tuple.comp (continuous_const.update i₀ continuous_id)
  have hyU : y ∈ U i₀ := ht₀ ▸ htU i₀
  obtain ⟨N, hNW, hN, w, ⟨G⟩⟩ := hlc (s y) W (hW.mem_nhds (hWmem _ (hupd y hyU)))
  obtain ⟨e, he⟩ : ∃ e : C(Circle, ↥(s ⁻¹' N ∩ U i₀)), Function.Injective e := by
    have h2 := hcon _ (inter_mem (hs.continuousAt.preimage_mem_nhds hN) ((hUo i₀).mem_nhds hyU))
    unfold NoSimpleClosedCurve at h2
    push Not at h2
    exact h2
  let H : I × Circle → Y := fun p ↦ q (G (p.1, ⟨s (e p.2), (e p.2).property.1⟩))
  have hH : Continuous H := hqc.comp (G.continuous.comp (continuous_fst.prodMk
    ((hs.comp (continuous_subtypeVal.comp (e.continuous.comp continuous_snd))).subtype_mk _)))
  have hHU : range H ⊆ U i₀ := by
    rintro _ ⟨p, rfl⟩
    exact (hqm _).2
  obtain ⟨φ, hφ, hφH, hφ1, hφ2⟩ := exists_square hH (p := q w) (fun z ↦ by
      dsimp only [H]
      rw [G.apply_one]
      rfl) (fun z z' h ↦ by
      dsimp only [H] at h
      rw [G.apply_zero, G.apply_zero] at h
      have h3 := (hqt _ (e z).property.2 (hNW (e z).property.1)).symm.trans
        (h.trans (hqt _ (e z').property.2 (hNW (e z').property.1)))
      exact he (Subtype.ext h3))
  -- the product with disjoint arcs
  choose J hJ hJi hJU using fun i ↦ harc (U i) (hUo i) ⟨_, htU i⟩
  let g : (Fin (n + 1) → I) → Fin n → Y := fun x i ↦
    if i = i₀ then φ (x i₀.castSucc, x (Fin.last n)) else J i (x i.castSucc)
  have hgc : Continuous g := continuous_pi fun i ↦ by
    by_cases hi : i = i₀
    · simp only [g, hi, ↓reduceIte]
      exact hφ.comp (by fun_prop)
    · simp only [g, hi, ↓reduceIte]
      exact (hJ i).comp (continuous_apply _)
  have hgU : ∀ x i, g x i ∈ U i := fun x i ↦ by
    by_cases hi : i = i₀
    · simp only [g, hi, ↓reduceIte]
      exact hHU (hφH (mem_range_self _))
    · simp only [g, hi, ↓reduceIte]
      exact hJU i (mem_range_self _)
  obtain ⟨i, x, x', hx, hx', hxx⟩ := exists_face_eq hd (continuous_tuple.comp hgc)
  have h2 : g x = g x' := tuple_eq hUd (hgU x) (hgU x') hxx
  have h3 : φ (x i₀.castSucc, x (Fin.last n)) = φ (x' i₀.castSucc, x' (Fin.last n)) := by
    have := congrFun h2 i₀
    simpa only [g, ↓reduceIte] using this
  induction i using Fin.lastCases with
  | last =>
    rw [hx, hx'] at h3
    exact hφ2 _ _ h3
  | cast i =>
    by_cases hi : i = i₀
    · subst hi
      rw [hx, hx'] at h3
      exact hφ1 _ _ h3
    · have h4 := congrFun h2 i
      simp only [g, hi, ↓reduceIte, hx, hx'] at h4
      exact zero_ne_one (hJi i h4)

/-- A compact locally path connected space without small simple closed curves is rim-finite. -/
public theorem rimFinite_of_noCircle [CompactSpace Y] [T2Space Y] [LocallyPathConnectedSpace Y]
    (h : ∀ y : Y, ∃ U ∈ 𝓝 y, NoSimpleClosedCurve U) : RimFinite Y := by
  intro y U hU
  obtain ⟨V, hV, ho, hVU, hp, hn⟩ := LocalHomotopy.basis_of_local_no_circle h y U hU
  have := isPathConnected_iff_pathConnectedSpace.mp hp
  have := ho.locallyPathConnectedSpace
  have : InjectivelyPathConnectedSpace V :=
    injectivelyPathConnectedSpace_of_t2_pathPreconnected
  let y' : V := ⟨y, mem_of_mem_nhds hV⟩
  obtain ⟨W, hWo, hyW, hWV⟩ : ∃ W, IsOpen W ∧ y ∈ W ∧ closure W ⊆ V := by
    obtain ⟨K, hK, hKc, hKV⟩ := exists_mem_nhds_isClosed_subset hV
    exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.2 hK,
      (closure_mono interior_subset).trans (hKc.closure_eq.subset.trans hKV)⟩
  let F : Set V := Subtype.val ⁻¹' frontier W
  have hF : IsCompact F := by
    rw [Subtype.isCompact_iff, Subtype.image_preimage_coe,
      inter_eq_right.2 (frontier_subset_closure.trans hWV)]
    exact isClosed_frontier.isCompact
  have hyF : ∀ z ∈ F, y' ≠ z := by
    rintro z hz rfl
    have h1 : y ∈ frontier W := hz
    rw [frontier, hWo.interior_eq] at h1
    exact h1.2 hyW
  have h1 : ∀ z : F, ∃ c : V, c ≠ y' ∧ c ≠ z.val ∧ y' ∉ connectedComponentIn {c}ᶜ z.val := by
    intro z
    obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path y' z.val
      (hyF z z.property)
    have h0 : p ⟨1 / 2, by norm_num, by norm_num⟩ ≠ y' := fun h ↦ by
      have := congrArg Subtype.val (hp (h.trans p.source.symm))
      norm_num at this
    have h1 : p ⟨1 / 2, by norm_num, by norm_num⟩ ≠ z.val := fun h ↦ by
      have := congrArg Subtype.val (hp (h.trans p.target.symm))
      norm_num at this
    refine ⟨_, h0, h1, fun h2 ↦ ?_⟩
    refine connectedComponentIn_subset _ _ (arcHull_subset isPreconnected_connectedComponentIn h2
      (mem_connectedComponentIn (F := {p ⟨1 / 2, by norm_num, by norm_num⟩}ᶜ) h1.symm) ?_) rfl
    rw [← range_eq_arcHull hn p hp]
    exact mem_range_self _
  choose c hcy hcz hc using h1
  obtain ⟨T, hT⟩ := hF.elim_finite_subcover (fun z ↦ connectedComponentIn {c z}ᶜ z.val)
    (fun z ↦ isOpen_compl_singleton.connectedComponentIn) fun z hz ↦
      mem_iUnion.2 ⟨⟨z, hz⟩, mem_connectedComponentIn (hcz ⟨z, hz⟩).symm⟩
  let Q : Set V := c '' T
  have hQ : Q.Finite := T.finite_toSet.image c
  have hyQ : y' ∈ Qᶜ := by
    rintro ⟨z, -, hz⟩
    exact hcy z hz
  let D := connectedComponentIn Qᶜ y'
  have hDo : IsOpen D := hQ.isClosed.isOpen_compl.connectedComponentIn
  have hyD : y' ∈ D := mem_connectedComponentIn hyQ
  have hDF : Disjoint D F := by
    refine disjoint_left.2 fun z hz hzF ↦ ?_
    obtain ⟨i, hi, hzi⟩ := mem_iUnion₂.1 (hT hzF)
    have h3 : D ⊆ connectedComponentIn {c i}ᶜ z :=
      isPreconnected_connectedComponentIn.subset_connectedComponentIn hz
        ((connectedComponentIn_subset _ _).trans
          (compl_subset_compl.2 (singleton_subset_iff.2 ⟨i, hi, rfl⟩)))
    refine hc i ?_
    rw [connectedComponentIn_eq hzi]
    exact h3 hyD
  have hDW : Subtype.val '' D ⊆ W := by
    have h3 : IsPreconnected (Subtype.val '' D) :=
      isPreconnected_connectedComponentIn.image _ continuous_subtypeVal.continuousOn
    refine h3.subset_left_of_subset_union hWo isClosed_closure.isOpen_compl
      (disjoint_compl_right.mono_left subset_closure) ?_ ⟨y, ⟨y', hyD, rfl⟩, hyW⟩
    rintro _ ⟨z, hz, rfl⟩
    by_cases hzW : z.val ∈ W
    · exact Or.inl hzW
    · refine Or.inr fun h4 ↦ disjoint_left.1 hDF hz ⟨h4, ?_⟩
      rwa [hWo.interior_eq]
  refine ⟨Subtype.val '' D, hDW.trans ((subset_closure.trans hWV).trans hVU),
    ho.isOpenMap_subtypeVal _ hDo, ⟨y', hyD, rfl⟩, (hQ.image Subtype.val).subset ?_⟩
  intro z hz
  have hzV : z ∈ V := hWV (closure_mono hDW hz.1)
  have h3 : (⟨z, hzV⟩ : V) ∈ closure D := by
    rw [closure_subtype]
    exact hz.1
  by_contra hzQ
  have h4 : (⟨z, hzV⟩ : V) ∈ Qᶜ := fun h ↦ hzQ ⟨_, h, rfl⟩
  obtain ⟨x, hx, hxD⟩ := mem_closure_iff.1 h3 _ hQ.isClosed.isOpen_compl.connectedComponentIn
    (mem_connectedComponentIn h4)
  have h5 : (⟨z, hzV⟩ : V) ∈ D := by
    change _ ∈ connectedComponentIn Qᶜ y'
    rw [connectedComponentIn_eq hxD, ← connectedComponentIn_eq hx]
    exact mem_connectedComponentIn h4
  refine hz.2 ?_
  rw [(ho.isOpenMap_subtypeVal _ hDo).interior_eq]
  exact ⟨_, h5, rfl⟩

end TopologyByExample.OpenProblems.Resolved.SymmetricProducts
