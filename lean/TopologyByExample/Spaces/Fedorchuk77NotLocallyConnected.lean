/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FedorchukNotLocallyConnected
public import TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77
import all TopologyByExample.Spaces.CompactHausdorffBatch8Fedorchuk77

/-!
# The connected compactum of Fedorchuk from 1977 is not locally connected

The space maps onto a space that resolves a point of a connected metrizable compactum into an
interval, where the new coordinate oscillates between `0` and `1` as a function of the distance
from that point.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Function

namespace TopologyByExample

open CardinalCharacteristics

namespace Fedorchuk77Internal

variable {Z F : Type} [TopologicalSpace Z] [TopologicalSpace F]

/-- The function `h p` extended by the identity on the fibre of `p` is continuous on the
resolution. -/
private theorem continuous_extend_resTop {h : Z → Z → F} [T1Space Z]
    (hh : ∀ p q, q ≠ p → ContinuousAt (h p) q) (p : Z) :
    @Continuous (Z × F) F (resTop h) _
      (fun x ↦ by classical exact if x.1 = p then x.2 else h p x.1) := by
  classical
  let : TopologicalSpace (Z × F) := resTop h
  rw [continuous_iff_continuousAt]
  rintro ⟨q, t⟩
  by_cases hq : q = p
  · subst hq
    refine fun V hV ↦ ?_
    simp only [↓reduceIte] at hV
    obtain ⟨W, hWV, hW, htW⟩ := mem_nhds_iff.1 hV
    refine Filter.mem_map.2 (mem_of_superset (resNbhd_mem_nhds isOpen_univ (mem_univ q) hW htW) ?_)
    rintro ⟨r, s⟩ (⟨hr, hs⟩ | ⟨-, hr, hs⟩)
    · simpa [show r = q from hr] using hWV hs
    · simpa [show r ≠ q from hr] using hWV hs
  · have h1 : ContinuousAt (fun x : Z × F ↦ h p x.1) (q, t) :=
      ContinuousAt.comp (f := (Prod.fst : Z × F → Z)) (hh p q hq)
        continuous_fst_resTop.continuousAt
    refine h1.congr ?_
    filter_upwards [(isOpen_compl_singleton.preimage continuous_fst_resTop).mem_nhds
      (show (q, t) ∈ Prod.fst ⁻¹' {p}ᶜ from hq)] with x hx
    exact (ite_eq_right hx).symm

private theorem exists_oscVal_eq {A : Set ℕ} (hA : A.Infinite) {c : ℝ} (hc : 0 < c) :
    ∃ n ∈ A, 1 / (2 * (n : ℝ) + 1) < c ∧ 0 < 1 / (2 * (n : ℝ) + 1) := by
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hc
  obtain ⟨n, hn, hNn⟩ := hA.exists_gt N
  refine ⟨n, hn, lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity) ?_) hN, by positivity⟩
  have : (N : ℝ) < n := by exact_mod_cast hNn
  linarith

private theorem oscVal_one_div (A : Set ℕ) (n : ℕ) :
    oscVal A false (1 / (2 * (n : ℝ) + 1)) = by classical exact if n ∈ A then 1 else 0 := by
  refine oscVal_eq_of_even_floor A false ?_
  rw [Int.floor_eq_iff]
  constructor <;> push_cast <;> simp

private theorem not_locallyConnectedSpace_of_resTop {X : Type} [TopologicalSpace X] [CompactSpace X]
    [T1Space Z] [PreconnectedSpace Z] [Nontrivial Z] {h : Z → Z → unitInterval}
    (hh : ∀ p q, q ≠ p → ContinuousAt (h p) q) {π : X → Z × unitInterval}
    (hπ : @Continuous _ _ _ (resTop h) π) (hs : Surjective (Prod.fst ∘ π)) {p : Z}
    {d : Z → unitInterval} (hd : Continuous d) (hd0 : ∀ q, d q = 0 ↔ q = p) {A : Set ℕ}
    (hA : A.Infinite) (hAc : Aᶜ.Infinite)
    (hp : ∀ q, q ≠ p → h p q = oscVal A false (d q : ℝ)) : ¬ LocallyConnectedSpace X := by
  classical
  obtain ⟨q₀, hq₀⟩ := exists_ne p
  have hdp : ((d p : unitInterval) : ℝ) = 0 := congrArg Subtype.val ((hd0 p).2 rfl)
  have hdpos (q : Z) (hq : q ≠ p) : 0 < ((d q : unitInterval) : ℝ) :=
    lt_of_le_of_ne (d q).property.1 fun h0 ↦ hq ((hd0 q).1 (Subtype.ext h0.symm))
  have hfst : Continuous fun x ↦ (π x).1 := by
    let : TopologicalSpace (Z × unitInterval) := resTop h
    exact continuous_fst_resTop.comp hπ
  have hg : Continuous fun x ↦ if (π x).1 = p then (π x).2 else h p (π x).1 := by
    let : TopologicalSpace (Z × unitInterval) := resTop h
    exact (continuous_extend_resTop hh p).comp hπ
  have hval (ε : ℝ) (hε : 0 < ε) (B : Set ℕ) (hB : B.Infinite) : ∃ n ∈ B, ∃ x,
      0 < ((d (π x).1 : unitInterval) : ℝ) ∧ ((d (π x).1 : unitInterval) : ℝ) < ε ∧
        (if (π x).1 = p then (π x).2 else h p (π x).1) = if n ∈ A then 1 else 0 := by
    obtain ⟨n, hn, hlt, h0⟩ := exists_oscVal_eq hB (lt_min hε (hdpos q₀ hq₀))
    obtain ⟨z, hz⟩ := mem_range_of_exists_le_of_exists_ge (continuous_subtypeVal.comp hd)
      ⟨p, hdp.trans_le h0.le⟩ ⟨q₀, (hlt.trans_le (min_le_right _ _)).le⟩
    replace hz : ((d z : unitInterval) : ℝ) = 1 / (2 * (n : ℝ) + 1) := hz
    obtain ⟨x, rfl⟩ := hs z
    have hne : (π x).1 ≠ p := fun h ↦ by
      rw [comp_apply, h, hdp] at hz
      exact h0.ne hz
    refine ⟨n, hn, x, hdpos _ hne, ?_, ?_⟩
    · exact hz.trans_lt (hlt.trans_le (min_le_left _ _))
    · rw [ite_eq_right hne, hp _ hne]
      exact (congrArg _ hz).trans (oscVal_one_div A n)
  refine not_locallyConnectedSpace_of_oscillation
    (δ := fun x ↦ ((d (π x).1 : unitInterval) : ℝ))
    (g := fun x ↦ ((if (π x).1 = p then (π x).2 else h p (π x).1 : unitInterval) : ℝ))
    (continuous_subtypeVal.comp (hd.comp hfst)) (continuous_subtypeVal.comp hg)
    (fun x y hx hxy ↦ ?_) (zero_ne_one (α := ℝ)) (fun ε hε ↦ ?_) fun ε hε ↦ ?_
  · have hx' : (π x).1 ≠ p := fun h ↦ by simp [h, hdp] at hx
    have hy' : (π y).1 ≠ p := fun h ↦ by simp [hxy, h, hdp] at hx
    simp only [hx', hy', ↓reduceIte, hp _ hx', hp _ hy', hxy]
  · obtain ⟨n, hn, x, h1, h2, h3⟩ := hval ε hε Aᶜ hAc
    exact ⟨x, h1, h2, by simp only [h3, ite_eq_right hn, Set.Icc.coe_zero]⟩
  · obtain ⟨n, hn, x, h1, h2, h3⟩ := hval ε hε A hA
    exact ⟨x, h1, h2, by simp only [h3, ite_eq_left hn, Set.Icc.coe_one]⟩

end Fedorchuk77Internal

namespace Fedorchuk77Conn

open Fedorchuk77Internal

/-- The connected compactum of Fedorchuk from 1977 is not locally connected. -/
theorem not_locallyConnectedSpace (hs : splittingNumber = Cardinal.aleph 1)
    (h2 : (2 : Cardinal.{0}) ^ (Cardinal.aleph 1 : Cardinal.{0}) = Cardinal.continuum) :
    ¬ LocallyConnectedSpace (Space hs h2) := by
  classical
  obtain ⟨ξ, hξ⟩ := splittingFamily_splits hs infinite_univ
  let γ := eTagConn (Sum.inl (ξ, false))
  let β := pair (⊥, γ)
  have hβ : unpair β = (⊥, γ) := unpair_pair _
  obtain ⟨hK, hT, hF, hP, -⟩ := connStage_invariants hs (unpair β).1
  let τ : TopologicalSpace (Carrier unitInterval unitInterval (unpair β).1) :=
    stageTop (connStepH hs) (unpair β).1
  let p : Carrier unitInterval unitInterval (unpair β).1 := (0, fun _ ↦ 0)
  have : Nontrivial (Carrier unitInterval unitInterval (unpair β).1) :=
    ⟨p, (1, fun _ ↦ 0), fun h ↦ zero_ne_one (congrArg Prod.fst h)⟩
  have hsur : Surjective (restrictTop (X₀ := unitInterval) (F := unitInterval) (unpair β).1) :=
    restrictTop_surjective _
  obtain ⟨hd, hd0⟩ := connDist_spec (unpair β).1 τ hK hT hF p
  refine not_locallyConnectedSpace_of_resTop (X := Space hs h2) (p := p)
    (A := splittingFamily hs ξ)
    (connStepH_continuousAt hs (unpair β).1 (unpair β).2 τ hK hT hF)
    (π := toResTop β ∘ Space.toProd)
    (continuous_comp_top _ (topTop (connStepH hs)) _ (connTop_continuous_toResTop hs β)
      continuous_induced_dom) (fun z ↦ ?_) hd hd0 ?_ ?_ fun q hq ↦ ?_
  · obtain ⟨x, hx⟩ := hsur z
    exact ⟨⟨x⟩, hx⟩
  · exact hξ.infinite_left
  · exact compl_eq_univ_sdiff (splittingFamily hs ξ) ▸ hξ.2
  · have hγ : eTagConn.symm (unpair β).2 = Sum.inl (ξ, false) := by simp [hβ, γ]
    simp only [connStepH, hγ, hq, ↓reduceIte]

end Fedorchuk77Conn

end TopologyByExample
