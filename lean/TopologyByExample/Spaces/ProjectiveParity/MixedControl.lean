/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ProjectiveParity.Cones
public import TopologyByExample.Theorems.ProjectiveParity.Relations

/-!
# Countable selections in a product of two projections

Reflect the relation of pairs of rows whose cones form a rectangle
contained in a family member. Simultaneous refinement provides
the two extension tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ProjectiveParity

open SuslinLine

open ProjectiveFree ProjectiveTree OpenProblems.Resolved.FreeTree

local notation "Ω" => OrdinalCombinatorics.OmegaOne

namespace Family

variable (P : Family)

variable {i j : Fin 3}

/-- A countable selection covers the high part of every open family
in a mixed product. Even all sufficiently high predecessors of a
covered pair are contained in the selected family member. -/
theorem mixed_control (h : i ≠ j) {ι : Type*}
    (U : ι → Set (P.X i × P.X j)) (ho : ∀ k, IsOpen (U k)) :
    ∃ b, ∃ J : Set ι, J.Countable ∧ ∀ (x : P.X i) (y : P.X j),
      b ≤ (P.part i).tree.height x → b ≤ (P.part j).tree.height y →
      (x,y) ∈ ⋃ k, U k → ∃ k ∈ J, ∀ (z : P.X i) (w : P.X j),
        (P.part i).tree.Prefix z x → (P.part j).tree.Prefix w y →
        b ≤ (P.part i).tree.height z → b ≤ (P.part j).tree.height w → (z,w) ∈ U k := by
  let R := {p : Node × Node | ∃ k, P.cone i p.1 ×ˢ P.cone j p.2 ⊆ U k}
  obtain ⟨a,-,hr⟩ := reflect_rel P.free R (levels.symm ⊥)
  let L := {u : Node | u.1 < a}
  have hc : L.Countable := by
    refine ((to_countable (Iio a)).prod (countable_univ (α := ℕ))).mono ?_
    exact fun u hu ↦ ⟨hu,mem_univ _⟩
  have := hc.to_subtype
  let I := {p : L × L // (p.1.val,p.2.val) ∈ R}
  choose f hf using fun p : I ↦ p.property
  refine ⟨levels a,range f,countable_range f,fun x y hx hy hm ↦ ?_⟩
  obtain ⟨u,rfl⟩ := P.pt_onto i x
  obtain ⟨v,rfl⟩ := P.pt_onto j y
  rw [P.pt_height,levels.le_iff_le] at hx hy
  obtain ⟨k,hk⟩ := mem_iUnion.mp hm
  obtain ⟨V,W,hv,hw,hx',hy',hs⟩ := isOpen_prod_iff.mp (ho k) _ _ hk
  have h₁ : ∃ s t, Le P.rows u s ∧ Le P.rows v t ∧ (s,t) ∈ R := by
    obtain ⟨s,hs',hs'',-⟩ := P.simultaneous h (P.pt_mem i u) (P.pt_mem j u)
      hv isOpen_univ hx' trivial
    obtain ⟨t,ht,-,ht'⟩ := P.simultaneous h (P.pt_mem i v) (P.pt_mem j v)
      isOpen_univ hw trivial hy'
    exact ⟨s,t,hs',ht,k,(Set.prod_mono hs'' ht').trans hs⟩
  have h₂ (r) (hu : Le P.rows r u) (hv' : Le P.rows r v) :
      ∃ w, Le P.rows r w ∧ (w,w) ∈ R := by
    obtain ⟨w,h₀,h₁,h₂⟩ := P.simultaneous h (P.pt_prefix i hu) (P.pt_prefix j hv')
      hv hw hx' hy'
    exact ⟨w,h₀,k,(Set.prod_mono h₁ h₂).trans hs⟩
  obtain ⟨p,hp,hl,hu,hv⟩ := hr u v hx hy h₁ h₂
  let q : I := ⟨(⟨p.1,hl.1⟩,⟨p.2,hl.2⟩),hp⟩
  refine ⟨f q,mem_range_self _,fun z w hz hw hz' hw' ↦ hf q ⟨?_,?_⟩⟩
  · have hle := (levels.monotone hl.1.le).trans hz'
    rw [← P.pt_height i] at hle
    exact (P.part i).presentation.tree.compare (P.pt_prefix i hu) hz hle
  have hle := (levels.monotone hl.2.le).trans hw'
  rw [← P.pt_height j] at hle
  exact (P.part j).presentation.tree.compare (P.pt_prefix j hv) hw hle

end Family

end TopologyByExample.ProjectiveParity
