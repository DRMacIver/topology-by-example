/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeanChainable.Transport
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import Mathlib.Topology.Connected.Basic

/-!
# A rectangle obstruction for connected products

We transport parity labels between the two opposite horizontal sides.
The two factors need not be the same space. Local exactness at each
point suffices by compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

open MeanChainable Metric

variable {X Y : Type*} [MetricSpace X] [MetricSpace Y]

theorem uniform_exact [CompactSpace X] {E : X → X → Bit}
    (h : ∀ x, ∃ U ∈ 𝓝 x, ExactOn E U) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ S, Mesh δ S → ExactOn E S := by
  choose U hu he using h
  have hcov : univ ⊆ ⋃ x, interior (U x) :=
    fun x _ ↦ mem_iUnion.mpr ⟨x, mem_interior_iff_mem_nhds.mpr (hu x)⟩
  obtain ⟨δ, hδ, hc⟩ := lebesgue_number_lemma_of_metric isCompact_univ
    (fun x ↦ isOpen_interior (s := U x)) hcov
  refine ⟨δ, hδ, fun S hs ↦ ?_⟩
  rcases S.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact ⟨fun _ ↦ 0, by simp⟩
  obtain ⟨y, hy⟩ := hc x (mem_univ x)
  have hu' : S ⊆ U y :=
    fun z hz ↦ interior_subset (hy (mem_ball.mpr (hs z hz x hx)))
  obtain ⟨g, hg⟩ := he y
  exact ⟨g, fun u h₁ v h₂ ↦ hg u (hu' h₁) v (hu' h₂)⟩

/-- Local exactness on a connected rectangle forbids a single nonzero
crossing on the boundary. -/
theorem no_rectangle [CompactSpace X] [CompactSpace Y] [ConnectedSpace X] [ConnectedSpace Y]
    {a b : X} {c d : Y} {J : X × Y → X × Y → Bit} {e : X → Bit}
    (he : e a ≠ e b) (h : ∀ x, ∃ U ∈ 𝓝 x, ExactOn J U)
    (hl : ∀ y y', J (a, y) (a, y') = 0) (hr : ∀ y y', J (b, y) (b, y') = 0)
    (hb : ∀ x x', J (x, d) (x', d) = 0)
    (ht : ∀ x x', J (x, c) (x', c) = e x + e x') : False := by
  let p (u : (X × Y) × (X × Y)) := (u.1.1, u.2.2)
  let K (u v : (X × Y) × (X × Y)) := J (p u) (p v)
  have hp : Continuous p := continuous_fst.fst.prodMk continuous_snd.snd
  have hk (u) : ∃ U ∈ 𝓝 u, ExactOn K U := by
    obtain ⟨V, hv, g, hg⟩ := h (p u)
    exact ⟨p ⁻¹' V, hp.continuousAt.preimage_mem_nhds hv, g ∘ p,
      fun _ hx _ hy ↦ hg _ hx _ hy⟩
  obtain ⟨δ, hδ, hu⟩ := uniform_exact hk
  exact no_square (a := (a, d)) (b := (b, c)) (e := e ∘ Prod.fst) he hδ hu
    (fun _ _ ↦ hl _ _) (fun _ _ ↦ hr _ _) (fun _ _ ↦ hb _ _) (fun _ _ ↦ ht _ _)

end TopologyByExample.BellamyPower
