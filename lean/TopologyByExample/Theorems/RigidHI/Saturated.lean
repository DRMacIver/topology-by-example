/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidHI.Fibre
import Mathlib.Topology.Order.IntermediateValue

/-!
# Saturation and irreducibility

Any compact set whose projected distances from a marked point
cover a nontrivial initial interval contains the entire fibre.
This applies both to continua crossing fibres and to closed sets
mapping onto the entire base.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

open scoped unitInterval
open Filter

namespace Condensation

variable {ι B C : Type*} [MetricSpace B] [TopologicalSpace C] (D : Condensation ι B C)

variable {K : Set D.Space}

theorem contains_mark (hk : IsCompact K) (i : ι) {R : ℝ} (hr : 0 < R)
    (he : Ioc 0 R ⊆ (fun b ↦ dist b (D.a i)) '' (D.p '' K)) :
    D.p ⁻¹' {D.a i} ⊆ K := by
  let f := fun x ↦ (dist (D.p x) (D.a i), D.q i x)
  have hf : Continuous f :=
    (D.p.continuous.dist continuous_const).prodMk (D.q i).continuous
  have h (r) (hr : r ∈ Ioc 0 R) : (r, D.W.w r) ∈ f '' K := by
    obtain ⟨b, ⟨x, hx, rfl⟩, he⟩ := he hr
    have hp : 0 < dist (D.p x) (D.a i) := he.trans_gt hr.1
    exact ⟨x, hx, Prod.ext he ((D.fixed (dist_pos.mp hp)).trans (congrArg D.W.w he))⟩
  intro y hy
  obtain ⟨x, hx, ex⟩ := D.W.cluster _ (hk.image hf).isClosed R hr h _ (D.in_range (i := i) hy)
  have hxy := D.fibre_ext (dist_eq_zero.mp (congrArg Prod.fst ex))
    (show D.p y = D.a i from hy) (congrArg Prod.snd ex)
  exact hxy ▸ hx

theorem saturated (hk : IsCompact K) (hp : IsPreconnected (D.p '' K))
    (hn : (D.p '' K).Nontrivial) : D.p ⁻¹' (D.p '' K) = K := by
  refine Subset.antisymm ?_ (subset_preimage_image _ _)
  intro z hz
  by_cases h : D.p z ∈ range D.a
  · obtain ⟨i, hi⟩ := h
    have ha : D.a i ∈ D.p '' K := hi.symm ▸ (show D.p z ∈ D.p '' K from hz)
    obtain ⟨b, hb, he⟩ := hn.exists_ne (D.a i)
    have hs := hp.intermediate_value ha hb
      (continuous_id.dist (continuous_const (y := D.a i))).continuousOn
    simp only [id_eq, dist_self] at hs
    exact D.contains_mark hk i (dist_pos.mpr he) (Ioc_subset_Icc_self.trans hs) hi.symm
  · obtain ⟨x, hx, he⟩ := hz
    exact (D.one_point he.symm h).symm ▸ hx

variable [Nontrivial B] [ConnectedSpace B]

theorem proper_image (hk : IsCompact K) (he : K ≠ univ) : D.p '' K ≠ univ := by
  intro h
  have e := D.saturated hk (h.symm ▸ isPreconnected_univ) (h.symm ▸ Set.nontrivial_univ)
  rw [h, preimage_univ] at e
  exact he e.symm

theorem open_below [CompactSpace B] [CompactSpace C] {U : Set D.Space}
    (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ V : Set B, IsOpen V ∧ V.Nonempty ∧ D.p ⁻¹' V ⊆ U := by
  have he := D.proper_image ho.isClosed_compl.isCompact
    (show Uᶜ ≠ univ by simp [hu.ne_empty])
  refine ⟨(D.p '' Uᶜ)ᶜ, (D.p.continuous.isClosedMap _ ho.isClosed_compl).isOpen_compl,
    ne_empty_iff_nonempty.mp (by simp [he]), fun x hx ↦ ?_⟩
  exact by_contra fun h ↦ hx ⟨x, h, rfl⟩

end Condensation

end TopologyByExample.RigidHI
