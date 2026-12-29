/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArcAvoidance.Single
public import TopologyByExample.Theorems.ArcAvoidance.Pieces
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import all TopologyByExample.Theorems.FixedPointCancellation.Strip.Thin
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Compacta on chart lines

After a linear change of chart, each individual affine line is the
first axis in a product of a line and a complex plane. Break up a
compact union before making these changes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric

namespace TopologyByExample.FixedPointIndex.ArcAvoidance

local notation "V" => Fin 3 → ℝ

variable {X : Type} [MetricSpace X] {A B : Set X} {e : V → X} {K : Set V}

/-- Points on a line in a product chart. -/
def OnAxis (A : Set X) : Prop :=
  ∃ j : ℝ × ℂ → X, IsOpenEmbedding j ∧ A ⊆ range fun t ↦ j (t, 0)

theorem OnAxis.separablePair (ha : IsCompact A) (hb : IsCompact B)
    (hA : OnAxis A) (hB : OnAxis B) : SeparablePair A B := by
  obtain ⟨j,hj,hja⟩ := hA
  obtain ⟨k,hk,hkb⟩ := hB
  intro e f O ho hs ε hε
  let g (t : ℝ) := e (j (t, 0))
  have hg : IsEmbedding g :=
    e.isEmbedding.comp (hj.isEmbedding.comp (isEmbedding_prodMkLeft _))
  have hs' : e '' A ⊆ range g := by
    rintro _ ⟨x,hx,rfl⟩
    obtain ⟨t,ht⟩ := hja hx
    exact ⟨t,congrArg e ht⟩
  have ht : f '' B ⊆ range fun t ↦ f (k (t, 0)) := by
    rintro _ ⟨x,hx,rfl⟩
    obtain ⟨t,ht⟩ := hkb hx
    exact ⟨t,congrArg f ht⟩
  have hc := hg.isInducing.isCompact_preimage' (ha.image e.continuous) hs'
  have heq : g '' (g ⁻¹' (e '' A)) = e '' A := image_preimage_eq_of_subset hs'
  rw [← heq] at hs ⊢
  exact separate (e.isOpenEmbedding.comp hj)
    (f.isEmbedding.comp (hk.isEmbedding.comp (isEmbedding_prodMkLeft _)))
    hc (hb.image f.continuous) ht ho hs hε

private theorem direction_vector (M : Submodule ℝ V) (hm : Module.finrank ℝ M ≤ 1) :
    ∃ v : V, v ≠ 0 ∧ M ≤ Submodule.span ℝ {v} := by
  by_cases h : M = ⊥
  · exact ⟨1,one_ne_zero, h ▸ bot_le⟩
  obtain ⟨v,hv,hne⟩ := Submodule.exists_mem_ne_zero_of_ne_bot h
  have hpos : 0 < Module.finrank ℝ M := by
    exact Module.finrank_pos_iff_exists_ne_zero.mpr
      ⟨⟨v,hv⟩,fun he ↦ hne (congrArg Subtype.val he)⟩
  exact ⟨v,hne,(eq_span_singleton_of_mem_of_finrank_eq_one (by omega) hv hne).le⟩

private theorem change_axis {u : V} (hu : u ≠ 0) :
    ∃ L : (ℝ × ℂ) ≃L[ℝ] V, L (1, 0) = u := by
  let T : (ℝ × ℂ) ≃L[ℝ] V := ContinuousLinearEquiv.ofFinrankEq (by
    simp [Module.finrank_prod,Complex.finrank_real_complex])
  have h : T (1, 0) ≠ 0 := by simp
  obtain ⟨L,hL⟩ := Cancellation.send_vector h hu
  exact ⟨T.trans L.toContinuousLinearEquiv,hL⟩

private theorem axis (he : IsOpenEmbedding e) (a : V)
    (M : Submodule ℝ V) (hm : Module.finrank ℝ M ≤ 1)
    (hs : ∀ x ∈ K, x - a ∈ M) : OnAxis (e '' K) := by
  obtain ⟨v,hv,hM⟩ := direction_vector M hm
  obtain ⟨L,hL⟩ := change_axis hv
  let f := L.toHomeomorph.trans (Homeomorph.addRight a)
  refine ⟨e ∘ f,he.comp f.isOpenEmbedding,?_⟩
  rintro _ ⟨x,hx,rfl⟩
  obtain ⟨t,ht⟩ := Submodule.mem_span_singleton.mp (hM (hs x hx))
  refine ⟨t,congrArg e ?_⟩
  change L (t, 0) + a = x
  rw [show ((t, 0) : ℝ × ℂ) = t • ((1, 0) : ℝ × ℂ) by simp, map_smul, hL, ht]
  exact sub_add_cancel _ _

/-- A compact subset of finitely many chart lines can be treated one
compact axial piece at a time. -/
theorem onLines (he : IsOpenEmbedding e) (hk : IsCompact K) (hl : OnFlats 1 K)
    (hb : IsCompact B) (h : ∀ A, IsCompact A → OnAxis A → SeparablePair A B) :
    SeparablePair (e '' K) B := by
  obtain ⟨T,hT,hm,hk'⟩ := hl
  let D (p : V × Submodule ℝ V) := K ∩ {x | x - p.1 ∈ p.2}
  have hd (p) : IsCompact (D p) := hk.inter_right
    (p.2.isClosed_of_finiteDimensional.preimage (continuous_id.sub continuous_const))
  have heq : K = ⋃ p ∈ T, D p := by
    ext x
    simp only [mem_iUnion, D, mem_inter_iff, mem_ofPred_eq]
    exact ⟨fun hx ↦ by
      obtain ⟨p,hp,h'⟩ := hk' x hx
      exact ⟨p,hp,hx,h'⟩,fun ⟨_,_,hx,_⟩ ↦ hx⟩
  rw [heq,image_iUnion₂]
  apply SeparablePair.biUnion hT hb (fun p _ ↦ (hd p).image he.continuous)
  exact fun p hp ↦ h _ ((hd p).image he.continuous)
    (axis he _ p.2 (hm p hp) (fun _ hx ↦ hx.2))

assert_standard_axioms onLines

end TopologyByExample.FixedPointIndex.ArcAvoidance
