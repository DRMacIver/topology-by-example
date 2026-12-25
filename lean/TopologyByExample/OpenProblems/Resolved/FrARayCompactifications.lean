/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
import all TopologyByExample.OpenProblems.Resolved.RayPairs
import all TopologyByExample.OpenProblems.Resolved.PieceCarrier
import TopologyByExample.Theorems.PathToArc
import Mathlib.Analysis.Real.Pi.Bounds
import Mathlib.Analysis.SpecialFunctions.Complex.CircleMap
import Mathlib.Tactic

/-!
# Symmetric products of compactifications of the ray

Let `X` be a compactification of `[0, ∞)`, let `n ≥ 2` and let `Y` be a metric continuum such that
the `n`-th symmetric products of `X` and `Y` are homeomorphic. Then `Y` is a compactification of
`[0, ∞)` (`op4011`). This is a theorem of A. Illanes and J. M. Martínez-Montejano
(*Compactifications of [0,∞) with unique hyperspace F_n(X)*).

The subsets of the ray with `n` elements correspond to an open and dense set of finite subsets of
`Y`. Their union is a connected space in which every arc is a neighbourhood of its inner points. We
show that it has an end, so it contains a dense open ray.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace unitInterval
open TopologyByExample.OpenProblems.Opit2Ch18To37
open TopologyByExample.DendriteTheory
open TopologyByExample.OpenProblems.Resolved.SymmetricProducts

namespace TopologyByExample.OpenProblems.Resolved.RayCompactifications

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {j : Ici (0 : ℝ) → X}
  [T2Space X] [CompactSpace X] [T2Space Y] [CompactSpace Y] [MetrizableSpace Y] [ConnectedSpace Y]
  [Nontrivial Y]

omit [CompactSpace X] in
/-- If the remainder has two points, then the part of `Y` corresponding to the ray
contains no simple closed curve. -/
theorem noCircle_carrier (hj : IsEmbedding j) (ho : IsOpen (range j)) (hjd : Dense (range j))
    (Φ : SymmetricProductSpace X 2 ≃ₜ SymmetricProductSpace Y 2) {k k' : X} (hk : k ∉ range j)
    (hk' : k' ∉ range j) (hkk : k ≠ k') :
    NoSimpleClosedCurve (carrier (Φ '' raySets 2 j)) := by
  have hW : IsPiece 2 (Φ '' raySets 2 j) := (isPiece_raySets hj ho hjd).map Φ
  intro e he
  -- the circle is open and closed, so it is the whole space
  let f : Circle → Y := fun c ↦ e c
  have hf : Continuous f := continuous_subtypeVal.comp e.continuous
  have hfi : Function.Injective f := Subtype.val_injective.comp he
  have h1 : IsOpen (range f) := isOpen_iff_mem_nhds.2 (by
    rintro _ ⟨c, rfl⟩
    obtain ⟨J, h1, h2, h3, h4⟩ := exists_line_of_injOn (f := fun t : ℝ ↦ f (c * Circle.exp t))
      (a := -1) (b := 1) (t := 0) (by norm_num) (by fun_prop) (by
        intro s hs t ht h
        have h1 := mul_left_cancel (hfi h)
        have hπ : 3 < Real.pi := Real.pi_gt_three
        rw [← Circle.arg_exp (x := s) (by linarith [hs.1]) (by linarith [hs.2]), h1,
          Circle.arg_exp (x := t) (by linarith [ht.1]) (by linarith [ht.2])])
    have h5 : f c ∈ carrier (Φ '' raySets 2 j) := (e c).property
    refine mem_of_superset (ordinary_of_mem_carrier hW h5 J h1 h2 (by simpa using h3))
      (h4.trans ?_)
    rintro _ ⟨t, -, rfl⟩
    exact mem_range_self _)
  have h2 : range f = univ :=
    IsClopen.eq_univ ⟨(isCompact_range hf).isClosed, h1⟩ (range_nonempty f)
  have : LocallyConnectedSpace Circle :=
    (Circle.isCoveringMap_exp.isQuotientMap (fun z ↦ ⟨_, Circle.exp_arg z⟩)).locallyConnectedSpace
  have : LocallyConnectedSpace Y :=
    (hf.isClosedMap.isQuotientMap hf (range_eq_univ.1 h2)).isCoinducing.locallyConnectedSpace
  have hq : IsQuotientMap (Φ.symm ∘ tuple (X := Y) (n := 2)) :=
    Φ.symm.isQuotientMap.comp (continuous_tuple.isClosedMap.isQuotientMap continuous_tuple
      surjective_tuple)
  have : LocallyConnectedSpace (SymmetricProductSpace X 2) := hq.isCoinducing.locallyConnectedSpace
  exact not_locallyConnectedSpace hj ho hjd hk hk' hkk (locallyConnectedSpace_factor (n := 2))

omit [CompactSpace X] in
/-- The case `n = 2` with a remainder that has two points. -/
theorem exists_isEnd_two (hj : IsEmbedding j) (ho : IsOpen (range j)) (hjd : Dense (range j))
    (Φ : SymmetricProductSpace X 2 ≃ₜ SymmetricProductSpace Y 2) {k k' : X} (hk : k ∉ range j)
    (hk' : k' ∉ range j) (hkk : k ≠ k') : ∃ y ∈ carrier (Φ '' raySets 2 j), IsEnd y := by
  have hjo : IsOpenEmbedding j := ⟨hj, ho⟩
  have hW : IsPiece 2 (Φ '' raySets 2 j) := (isPiece_raySets hj ho hjd).map Φ
  have hnc := noCircle_carrier hj ho hjd Φ hk hk' hkk
  by_contra hno
  push Not at hno
  obtain ⟨θ, hθ, hθi, hθp, hθc⟩ := exists_theta hj ho hjd Φ hno
  set 𝒲 := Φ '' raySets 2 j
  let o : Ici (0 : ℝ) := ⟨0, le_refl 0⟩
  -- a neighbourhood `U` of `θ k` whose complement is a neighbourhood of `θ k'`
  obtain ⟨U, U', hU, hU', hkU, hkU', hd⟩ := t2_separation (hθi.ne hkk)
  -- a neighbourhood of `{j 0, k}`
  have hok : j o ≠ k := fun h ↦ hk ⟨o, h⟩
  have hy : Function.Injective ![j o, k] := by
    intro a b h
    fin_cases a <;> fin_cases b
    · rfl
    · exact (hok h).elim
    · exact (hok h.symm).elim
    · rfl
  obtain ⟨V, hV, hyV, hVd, hVU⟩ := exists_box hy (𝒪 := Φ ⁻¹' {B | pts B ⊆ U})
    (((isOpen_subset hU).preimage Φ.continuous).mem_nhds (by
      rw [mem_preimage, mem_ofPred_eq, hθp]
      exact singleton_subset_iff.2 hkU))
  obtain ⟨ε, hε, hεV⟩ : ∃ ε > 0, ∀ s : Ici (0 : ℝ), (s : ℝ) < ε → j s ∈ V 0 := by
    obtain ⟨ε, hε, h1⟩ := Metric.isOpen_iff.1 ((hV 0).preimage hj.continuous) o (hyV 0)
    refine ⟨ε, hε, fun s hs ↦ h1 ?_⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, sub_zero, abs_of_nonneg s.property]
    exact hs
  let V' : Fin 2 → Set X := ![j '' {s | (s : ℝ) < ε}, V 1]
  have hV'o : ∀ i, IsOpen (V' i) := fun i ↦ by
    fin_cases i
    · exact hjo.isOpenMap _ (isOpen_lt continuous_subtypeVal continuous_const)
    · exact hV 1
  have hV'V : ∀ i, V' i ⊆ V i := fun i ↦ by
    fin_cases i
    · rintro _ ⟨s, hs, rfl⟩
      exact hεV s hs
    · exact subset_rfl
  have hV'd : ∀ a b, a ≠ b → Disjoint (V' a) (V' b) := fun a b h ↦
    (hVd a b h).mono (hV'V a) (hV'V b)
  let 𝒩 := family (n := 2) V'
  have hN : IsOpen (Φ '' 𝒩) := Φ.isOpenMap _ (isOpen_family' hV'o)
  have hNk : Φ (tuple ![j o, k]) ∈ Φ '' 𝒩 := ⟨_, tuple_mem_family fun i ↦ by
    fin_cases i
    · exact ⟨o, hε, rfl⟩
    · exact hyV 1, rfl⟩
  -- the pairs of points of the curve close to `θ k`
  have hpair : Continuous fun p : X × X ↦ tuple ![θ p.1, θ p.2] :=
    continuous_tuple.comp (continuous_pi fun i ↦ by
      fin_cases i
      · exact hθ.comp continuous_fst
      · exact hθ.comp continuous_snd)
  have hkk2 : tuple ![θ k, θ k] = Φ (tuple ![j o, k]) := pts_injective (by
    rw [hθp, pts_tuple, Matrix.range_cons, Matrix.range_cons, Matrix.range_empty, union_empty,
      union_self])
  obtain ⟨O₁, O₂, hO₁, hkO₁, hO₂, hkO₂, hOO⟩ := mem_nhds_prod_iff'.1
    (hpair.continuousAt.preimage_mem_nhds (x := (k, k)) (by
      dsimp only
      rw [hkk2]
      exact hN.mem_nhds hNk))
  obtain ⟨s₁, hs₁, hs₁O⟩ := exists_late hj.continuous hjd hk
    (hO₁.inter (hU.preimage hθ)) ⟨hkO₁, hkU⟩ 1
  obtain ⟨s, hs, hsU'⟩ := exists_late hj.continuous hjd hk' (hU'.preimage hθ) hkU' s₁
  obtain ⟨s₂, hs₂, hs₂O⟩ := exists_late hj.continuous hjd hk
    (hO₂.inter (hU.preimage hθ)) ⟨hkO₂, hkU⟩ s
  have hG : ∀ s : Ici (0 : ℝ), 1 < (s : ℝ) → θ (j s) ∈ carrier 𝒲 := fun s hs ↦
    hθc s (by linarith)
  obtain ⟨C₁, hC₁, hC₁c, hC₁U⟩ := exists_connected_nhds hW (hG s₁ hs₁) (hU.mem_nhds hs₁O.2)
  obtain ⟨C₂, hC₂, hC₂c, hC₂U⟩ := exists_connected_nhds hW (hG s₂ (by linarith))
    (hU.mem_nhds hs₂O.2)
  -- a member of the piece close to the pair
  obtain ⟨B, ⟨⟨⟨A, hAN, rfl⟩, hB₁⟩, hB₂⟩, A', hA', hAA'⟩ := hW.dense.inter_open_nonempty _
    ((hN.inter (isOpen_meets (n := 2) (isOpen_interior (s := C₁)))).inter
      (isOpen_meets (n := 2) (isOpen_interior (s := C₂))))
    ⟨tuple ![θ (j s₁), θ (j s₂)], ⟨hOO (show (j s₁, j s₂) ∈ O₁ ×ˢ O₂ from ⟨hs₁O.1, hs₂O.1⟩),
      ⟨_, ⟨0, rfl⟩, mem_interior_iff_mem_nhds.2 hC₁⟩⟩, ⟨_, ⟨1, rfl⟩,
      mem_interior_iff_mem_nhds.2 hC₂⟩⟩
  obtain rfl := Φ.injective hAA'
  obtain ⟨z₁, hz₁, hz₁C⟩ := hB₁
  obtain ⟨z₂, hz₂, hz₂C⟩ := hB₂
  obtain ⟨q, -, hqV, hqr, -⟩ := exists_coords hV'o hV'd
  obtain ⟨t, ht, htq⟩ : q 0 A' ∈ j '' {s | (s : ℝ) < ε} := hqV A' hAN 0
  have hb : q 1 A' ∈ V 1 := hqV A' hAN 1
  set b := q 1 A'
  have hA'p : A' = tuple ![j t, b] := pts_injective (by
    rw [hqr A' hAN, pts_tuple]
    congr 1
    funext i
    fin_cases i
    · exact htq.symm
    · rfl)
  have hbj : b ∈ range j := hA'.1 (by
    rw [hA'p]
    exact ⟨1, rfl⟩)
  -- push the first element to the end of the ray
  let F : I → SymmetricProductSpace Y 2 := fun τ ↦
    Φ (tuple ![j ⟨τ * t, mul_nonneg τ.property.1 t.property⟩, b])
  have hF : Continuous F := Φ.continuous.comp (continuous_tuple.comp (continuous_pi fun i ↦ by
    fin_cases i
    · exact hj.continuous.comp ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
    · exact continuous_const))
  have hτ : ∀ τ : I, (τ : ℝ) * t < ε := fun τ ↦
    (mul_le_of_le_one_left t.property τ.property.2).trans_lt ht
  have hF0 : pts (F 0) = {θ b} := by
    rw [← hθp b]
    refine congrArg (fun x ↦ pts (Φ (tuple ![x, b]))) (congrArg j (Subtype.ext ?_))
    simp
  have hF1 : F 1 = Φ A' := by
    rw [hA'p]
    refine congrArg (fun x ↦ Φ (tuple ![x, b])) (congrArg j (Subtype.ext ?_))
    simp
  let D := ⋃ τ ∈ (univ : Set I), pts (F τ)
  have hD : IsPreconnected D := isPreconnected_union hF isPreconnected_univ (mem_univ 0) hF0
  have hDU : D ⊆ U ∩ carrier 𝒲 := by
    refine iUnion₂_subset fun τ _ ↦ subset_inter ?_ (subset_carrier (𝒲 := 𝒲) ⟨_, ⟨?_, ?_⟩, rfl⟩)
    · refine hVU _ fun i ↦ ?_
      fin_cases i
      · exact hεV _ (hτ τ)
      · exact hb
    · rintro _ ⟨i, rfl⟩
      fin_cases i
      · exact mem_range_self _
      · exact hbj
    · rw [pts_tuple, Matrix.range_cons, Matrix.range_cons, Matrix.range_empty, union_empty,
        singleton_union]
      exact ncard_pair fun h ↦ disjoint_left.1 (hVd 0 1 (by simp)) (hεV _ (hτ τ)) (h ▸ hb)
  -- a connected set in `U` joining the two points of the curve
  let S := C₁ ∪ D ∪ C₂
  have hz₁D : z₁ ∈ D := mem_iUnion₂.2 ⟨1, trivial, hF1 ▸ hz₁⟩
  have hz₂D : z₂ ∈ D := mem_iUnion₂.2 ⟨1, trivial, hF1 ▸ hz₂⟩
  have hS : IsPreconnected S := by
    refine IsPreconnected.union z₂ (Or.inr hz₂D) (interior_subset hz₂C) ?_ hC₂c
    exact IsPreconnected.union z₁ (interior_subset hz₁C) hz₁D hC₁c hD
  have hSU : S ⊆ U ∩ carrier 𝒲 := union_subset (union_subset hC₁U hDU) hC₂U
  -- it contains the arc of the curve between the two points
  have := isConnected_iff_connectedSpace.1 (isConnected_carrier hW)
  have := locallyPathConnectedSpace_carrier hW
  have : PathConnectedSpace (carrier 𝒲) := pathConnectedSpace_iff_connectedSpace.2 inferInstance
  have : InjectivelyPathConnectedSpace (carrier 𝒲) :=
    injectivelyPathConnectedSpace_of_t2_pathPreconnected
  have h12 : (s₁ : ℝ) < s₂ := hs.trans hs₂
  have hpar : ∀ τ : I, 1 < (s₁ : ℝ) + τ * (s₂ - s₁) := fun τ ↦ by
    have := mul_nonneg τ.property.1 (sub_nonneg.2 h12.le)
    linarith
  let c : I → Ici (0 : ℝ) := fun τ ↦ ⟨s₁ + τ * (s₂ - s₁), (zero_lt_one.trans (hpar τ)).le⟩
  have hc : Continuous c :=
    (by fun_prop : Continuous fun τ : I ↦ (s₁ : ℝ) + τ * (s₂ - s₁)).subtype_mk _
  have hc0 : c 0 = s₁ := Subtype.ext (by simp [c])
  have hc1 : c 1 = s₂ := Subtype.ext (by simp [c])
  let p : Path (⟨θ (j s₁), hG s₁ hs₁⟩ : carrier 𝒲) ⟨θ (j s₂), hG s₂ (by linarith)⟩ :=
    { toFun := fun τ ↦ ⟨θ (j (c τ)), hG _ (hpar τ)⟩
      continuous_toFun := (hθ.comp (hj.continuous.comp hc)).subtype_mk _
      source' := Subtype.ext (congrArg (fun s ↦ θ (j s)) hc0)
      target' := Subtype.ext (congrArg (fun s ↦ θ (j s)) hc1) }
  have hp : Function.Injective p := by
    intro τ τ' h
    have h1 : (s₁ : ℝ) + τ * (s₂ - s₁) = s₁ + τ' * (s₂ - s₁) :=
      congrArg Subtype.val (hj.injective (hθi (congrArg Subtype.val h)))
    exact Subtype.ext (mul_right_cancel₀ (sub_pos.2 h12).ne' (add_left_cancel h1))
  have h1 : (⟨θ (j s), hG s (by linarith)⟩ : carrier 𝒲) ∈
      arcHull ⟨θ (j s₁), hG s₁ hs₁⟩ ⟨θ (j s₂), hG s₂ (by linarith)⟩ := by
    rw [← range_eq_arcHull hnc p hp]
    refine ⟨⟨(s - s₁) / (s₂ - s₁), div_nonneg (by linarith) (by linarith),
      (div_le_one (sub_pos.2 h12)).2 (by linarith)⟩,
        Subtype.ext (congrArg (fun s ↦ θ (j s)) (Subtype.ext ?_))⟩
    change (s₁ : ℝ) + (s - s₁) / (s₂ - s₁) * (s₂ - s₁) = s
    rw [div_mul_cancel₀ _ (sub_pos.2 h12).ne', add_sub_cancel]
  have h2 : IsPreconnected (Subtype.val ⁻¹' S : Set (carrier 𝒲)) := by
    rw [← IsInducing.subtypeVal.isPreconnected_image, Subtype.image_preimage_coe,
      inter_eq_right.2 (hSU.trans inter_subset_right)]
    exact hS
  have h3 : θ (j s) ∈ S := arcHull_subset h2 (Or.inl (Or.inl (mem_of_mem_nhds hC₁)))
    (Or.inr (mem_of_mem_nhds hC₂)) h1
  exact disjoint_left.1 hd (hSU h3).1 hsU'

/-- **Symmetric products of compactifications of the ray** (A. Illanes and
J. M. Martínez-Montejano). -/
public theorem op4011 : IllanesSymmetricProductPreservesRayCompactification := by
  intro X Y _ _ n hn ⟨⟨⟨hntX, hcX, hconX, hT2X⟩, hmX⟩, j, hj, hjd, ho⟩ hY ⟨Φ⟩
  refine ⟨hY, ?_⟩
  obtain ⟨⟨hnt, hcY, hconY, hT2Y⟩, hmY⟩ := hY
  have : NeZero n := ⟨by omega⟩
  have hW : IsPiece n (Φ '' raySets n j) := (isPiece_raySets hj ho hjd).map Φ
  rcases hn.eq_or_lt with rfl | hn3
  · -- the remainder is not empty, as the ray is not compact
    obtain ⟨k, hk⟩ : ∃ k, k ∉ range j := by
      by_contra h
      push Not at h
      have h1 : CompactSpace (Ici (0 : ℝ)) :=
        (hj.toHomeomorphOfSurjective h).symm.surjective.compactSpace
          (hj.toHomeomorphOfSurjective h).symm.continuous
      exact not_bddAbove_Ici (0 : ℝ) (isCompact_iff_compactSpace.2 h1).bddAbove
    by_cases hK : ∀ x, x ∉ range j → x = k
    · exact exists_ray_of_point_remainder hj ho hjd Φ hk hK
    · push Not at hK
      obtain ⟨k', hk', hkk⟩ := hK
      obtain ⟨y, hy, hye⟩ := exists_isEnd_two hj ho hjd Φ hk hk' hkk.symm
      exact exists_ray_of_isEnd hW hy hye
  · obtain ⟨y, hy, hye⟩ := exists_isEnd hn3 hj ho hjd Φ
    exact exists_ray_of_isEnd hW hy hye

end TopologyByExample.OpenProblems.Resolved.RayCompactifications
