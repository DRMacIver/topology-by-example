/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinRepresentatives
public import TopologyByExample.Theorems.FortissimoPowers

/-!
# A quotient onto the Fortissimo space

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

variable {I : Type}

theorem hit (e : OmegaOne → I) :
    ∃ h : SumSpace I → Fortissimo OmegaOne, Continuous h ∧
      (∀ x, (∀ a, e a ∉ x.val) → h x = Fortissimo.point) ∧
      ∀ x a, e a ∈ x.val → (∀ b, e b ∈ x.val → a ≤ b) → h x = Fortissimo.some a := by
  classical
  have H (x : SumSpace I) : ∃ t : Fortissimo OmegaOne,
      (t = Fortissimo.point ∧ ∀ a, e a ∉ x.val) ∨
      ∃ a, t = Fortissimo.some a ∧ e a ∈ x.val ∧ ∀ b, e b ∈ x.val → a ≤ b := by
    by_cases hx : (e ⁻¹' x.val).Nonempty
    · obtain ⟨a, ha, hm⟩ := wellFounded_lt.has_min _ hx
      exact ⟨_, Or.inr ⟨a, rfl, ha, fun b hb ↦ le_of_not_gt (hm b hb)⟩⟩
    exact ⟨_, Or.inl ⟨rfl, fun a ha ↦ hx ⟨a, ha⟩⟩⟩
  choose h hh using H
  have hv (x : SumSpace I) (a : OmegaOne) (ha : e a ∈ x.val)
      (hm : ∀ b, e b ∈ x.val → a ≤ b) : h x = Fortissimo.some a := by
    rcases hh x with ⟨_, he⟩ | ⟨b, hb, ht, hu⟩
    · exact (he a ha).elim
    rwa [le_antisymm (hm b ht) (hu a ha)]
  refine ⟨h, ?_, ?_, hv⟩
  · apply continuous_def.mpr
    intro U hu
    apply RankedP.isOpen_iff.mpr
    intro x hx
    change h x ∈ U at hx
    rcases hh x with ⟨he, ha⟩ | ⟨a, he, ha, hm⟩
    · rw [he] at hx
      refine ⟨_, (Fortissimo.isOpen_iff.mp hu hx).image e, fun y hy ↦ ?_⟩
      change h y ∈ U
      rcases hh y with ⟨he', _⟩ | ⟨b, hb, ht, _⟩
      · rwa [he']
      rw [hb]
      by_contra hn
      exact ha b ((hy _ (mem_image_of_mem e hn)).mp ht)
    refine ⟨_, (OmegaOne.countable_Iic a).image e, fun y hy ↦ ?_⟩
    change h y ∈ U
    rw [hv y a ((hy _ (mem_image_of_mem e self_mem_Iic)).mpr ha) ?_, ← he]
    · exact hx
    intro b hb
    exact le_of_not_gt fun hba ↦ hba.not_ge (hm b ((hy _ (mem_image_of_mem e hba.le)).mp hb))
  intro x hx
  rcases hh x with ⟨he, _⟩ | ⟨a, _, ha, _⟩
  · exact he
  exact (hx a ha).elim

end TopologyByExample.Leptin
