/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveClosed
public import TopologyByExample.Theorems.CompleteCoverMenger
public import TopologyByExample.Theorems.TinyBundle062
import all TopologyByExample.Theorems.CompleteCoverMenger
import all TopologyByExample.Theorems.TinyBundle062

/-!
# Detecting a non-Menger image from a closed Gδ subset

An interval projection can have a closed Gδ part mapping onto the
irrationals, even though the whole interval has the Menger property.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.RudinDiagonal

open TopologicalSpace

private theorem baire : ¬ CoverGames.Wins .point .fin .sequence (ℕ → ℕ) := by
  intro h
  let U (n m : ℕ) := {x : ℕ → ℕ | x n < m}
  obtain ⟨b, hb⟩ := CompleteCovers.menger_bounds h U
    (fun n m ↦ isOpen_lt (continuous_apply n) (continuous_const (y := m)))
    (fun n x ↦ ⟨x n + 1, Nat.lt_succ_self _⟩)
    (fun _ _ _ h _ ht ↦ lt_of_lt_of_le ht h)
  obtain ⟨n, hn⟩ := hb b
  exact (lt_irrefl (b n)) hn

/-- A closed Gδ subset mapping onto an irrational interval obstructs
the projective Menger property in a normal space. -/
theorem irrational_obstruction {X : Type*} [TopologicalSpace X] [NormalSpace X]
    {p : X → Ioo (0 : ℝ) 1 × ℝ} (hp : Continuous p)
    (hs : ∀ x, ∃ z, p z = (x, 0))
    (ho : ∀ z, (p z).2 = 0 → ¬ Irrational (p z).1.val →
      ∃ U, IsOpen U ∧ z ∈ U ∧ ∀ w ∈ U, (p w).2 = 0 → (p w).1 = (p z).1) :
    ¬ ProjectivelyMenger X := by
  let S := {z | (p z).2 = 0 ∧ Irrational (p z).1.val}
  have hc : IsClosed S := by
    refine isClosed_of_closure_subset fun z hz ↦ ?_
    have h₀ : (p z).2 = 0 :=
      closure_minimal (show S ⊆ {x | (p x).2 = 0} from fun _ hx ↦ hx.1)
        (isClosed_eq hp.snd continuous_const) hz
    refine ⟨h₀, of_not_not fun hn ↦ ?_⟩
    obtain ⟨U, hu, hz', he⟩ := ho z h₀ hn
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hz U hu hz'
    exact hn ((he w hw hw'.1) ▸ hw'.2)
  have hg : IsGδ S := (isClosed_singleton.isGδ.preimage hp.snd).inter
    (IsGδ.setOfPred_irrational.preimage (continuous_subtypeVal.comp hp.fst))
  let T := Ioo (0 : ℝ) 1 ∩ {x | Irrational x}
  let f : S → T := fun z ↦ ⟨(p z).1.val, (p z).1.property, z.property.2⟩
  have hf : Continuous f :=
    (continuous_subtypeVal.comp (hp.fst.comp continuous_subtypeVal)).subtype_mk _
  have sur : Surjective f := by
    rintro ⟨x, hx, hi⟩
    obtain ⟨z, hz⟩ := hs ⟨x, hx⟩
    have h : z ∈ S := by
      change (p z).2 = 0 ∧ Irrational (p z).1.val
      rw [hz]
      exact ⟨rfl, hi⟩
    exact ⟨⟨z, h⟩, Subtype.ext (congrArg (fun d ↦ d.1.val) hz)⟩
  obtain ⟨e⟩ := HomeoGroups.irrational_interval_homeomorph zero_lt_one
  intro h
  have ht := Projectively.menger_closed.closed_gdelta h hc hg
  exact baire (ht _ (e ∘ f) (e.continuous.comp hf) (e.surjective.comp sur))

end TopologyByExample.RudinDiagonal
