/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MichaelMaps.Projection
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Order.Compact

/-!
# Extending compact lifts over unrestricted fibers

Take every available value at every nearest point of the lifted part.
This produces a compact graph and preserves the specified values over
the original part. The fibers elsewhere are unrestricted.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.MichaelMaps

variable {A B : Type} [MetricSpace A] [TopologicalSpace B]

/-- Pairs of a point and a nearest point of the given graph, measuring
distance only in the base. -/
def near (L : Set (A × B)) : Set (A × (A × B)) :=
  {p | ∀ w ∈ L, dist p.1 p.2.1 ≤ dist p.1 w.1}

theorem near_closed (L : Set (A × B)) : IsClosed (near L) := by
  unfold near
  simp only [ofPred_forall]
  exact isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
    isClosed_le (continuous_fst.dist (continuous_fst.comp continuous_snd))
      (continuous_fst.dist continuous_const)

variable {R : Set (A × B)} {K S : Set A}

/-- Extend a lift from `K ∩ S` to `K` if the whole fiber is available off `S`. -/
theorem Lifts.extend [Nonempty B] (hk : IsCompact K) (h : Lifts R (K ∩ S))
    (hf : ∀ a ∉ S, ∀ b, (a, b) ∈ R) : Lifts R K := by
  obtain ⟨L, hl, hs, he⟩ := h
  rcases L.eq_empty_or_nonempty with rfl | hn
  · let b := Classical.ofNonempty (α := B)
    refine ⟨(fun a ↦ (a, b)) '' K, hk.image (continuous_id.prodMk continuous_const), ?_, ?_⟩
    · rintro _ ⟨a, ha, rfl⟩
      refine hf a (fun has ↦ ?_) b
      obtain ⟨_, hx, _⟩ := he.symm.subset ⟨ha, has⟩
      exact hx
    · simp only [image_image, image_id']
  let Q := (K ×ˢ L) ∩ near L
  have hq : IsCompact Q := (hk.prod hl).inter_right (near_closed L)
  let v (p : A × (A × B)) := (p.1, p.2.2)
  have hv : Continuous v := continuous_fst.prodMk (continuous_snd.comp continuous_snd)
  refine ⟨v '' Q, hq.image hv, ?_, Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨⟨a, u, b⟩, ⟨⟨ha, hu⟩, hm⟩, rfl⟩
    by_cases has : a ∈ S
    · obtain ⟨w, hw, hew⟩ := he.symm.subset ⟨ha, has⟩
      have hd : dist a u ≤ dist a w.1 := hm w hw
      rw [hew, dist_self] at hd
      have : a = u := dist_le_zero.mp hd
      subst u
      exact hs hu
    · exact hf a has b
  · rintro _ ⟨_, ⟨p, hp, rfl⟩, rfl⟩
    exact hp.1.1
  · intro a ha
    obtain ⟨w, hw, hw'⟩ := hl.exists_isMinOn hn
      (f := fun w ↦ dist a w.1) (continuous_const.dist continuous_fst).continuousOn
    exact ⟨v (a, w), ⟨(a, w), ⟨⟨ha, hw⟩, fun _ ht ↦ hw' ht⟩, rfl⟩, rfl⟩

end TopologyByExample.MichaelMaps
