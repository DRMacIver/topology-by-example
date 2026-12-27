/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.DoublePoints.PointedTime
public import TopologyByExample.Theorems.CellLike.DoublePoints.CubeExtension
import Mathlib.Topology.UrysohnsLemma

/-!
# Pointed contractions in open neighborhoods

Slow the contraction to a stop near the basepoint, interpolate
with the track of the basepoint, then follow that track backwards.
Only points close to the basepoint need linear interpolation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.CellLike

open scoped unitInterval

namespace Pointed

variable {X : Type*} [TopologicalSpace X] {U : Set Cube}

theorem tube {H : X × I → Cube} (hc : Continuous H) (hu : IsOpen U)
    (hs : ∀ z, H z ∈ U) (o : X) :
    ∃ V : Set X, IsOpen V ∧ o ∈ V ∧
      ∀ x ∈ V, ∀ t r : I, line (H (x, t)) (H (o, t)) r ∈ U := by
  let F := fun z : X × I × I ↦ line (H (z.1, z.2.1)) (H (o, z.2.1)) z.2.2
  have hh : Continuous F := line_cont
    (hc.comp (continuous_fst.prodMk continuous_snd.fst))
    (hc.comp (continuous_const.prodMk continuous_snd.fst)) continuous_snd.snd
  have h : ({o} : Set X) ×ˢ univ ⊆ F ⁻¹' U := by
    rintro ⟨x, t, r⟩ ⟨hx, -⟩
    change x = o at hx
    subst x
    simpa [F] using hs (o, t)
  obtain ⟨V, _, hv, -, hl, hr, hj⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ (hu.preimage hh) h
  exact ⟨V, hv, hl rfl, fun x hx t r ↦ hj (a := (x, t, r)) ⟨hx, hr (mem_univ (t, r))⟩⟩

end Pointed

open Pointed

theorem Compactum.pointed {X : Type*} [TopologicalSpace X] [T4Space X]
    (hx : Compactum X) {e : X → Cube} (he : Continuous e)
    {U : Set Cube} (hu : IsOpen U) (hs : range e ⊆ U) (o : X) :
    ∃ H : X × I → Cube, Continuous H ∧ (∀ z, H z ∈ U) ∧
      (∀ x, H (x, 0) = e x) ∧ (∀ x, H (x, 1) = e o) ∧ (∀ t, H (o, t) = e o) := by
  obtain ⟨p, H, -, hc, hh, h₀, h₁⟩ := hx.contracts he hu hs
  obtain ⟨V, hv, ho, ht⟩ := tube hc hu hh o
  obtain ⟨g, hg, hg', hk⟩ := exists_continuous_zero_one_of_isClosed isClosed_singleton
    hv.isClosed_compl (show Disjoint {o} Vᶜ by simpa using ho)
  let a := fun x ↦ (⟨g x, hk x⟩ : I)
  have ha : Continuous a := g.continuous.subtype_mk _
  have hao : a o = 0 := Subtype.ext (hg rfl)
  have hav (x : X) (hx : x ∉ V) : a x = 1 := Subtype.ext (hg' hx)
  let b := fun z : X × I ↦ a z.1 * time z.2
  have hb : Continuous b := (ha.comp continuous_fst).mul (time_cont.comp continuous_snd)
  let F := fun z : X × I ↦ line (H (z.1, b z)) (H (o, b z)) (ratio z.2)
  refine ⟨F, line_cont (hc.comp (continuous_fst.prodMk hb))
    (hc.comp (continuous_const.prodMk hb)) (ratio_cont.comp continuous_snd), ?_, ?_, ?_, ?_⟩
  · rintro ⟨x, t⟩
    change line (H (x, b (x, t))) (H (o, b (x, t))) (ratio t) ∈ U
    by_cases h : x ∈ V
    · exact ht x h _ _
    rcases split_time t with r | r | r
    · rw [r, line_zero]
      exact hh _
    · rw [r, line_one]
      exact hh _
    · have hb' : b (x, t) = 1 := by simp [b, hav x h, r]
      rw [hb', h₁, h₁, line_self]
      exact h₁ o ▸ hh (o, 1)
  · intro x
    simp [F, b, h₀]
  · intro x
    simp [F, b, h₀]
  · intro t
    simp [F, b, hao, h₀]

end TopologyByExample.CellLike
