/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.RootLimits

/-!
# The zero-cut kernel supplies all root corrections

The representation relation is constant on each of finitely many closed
sets covering the endpoint space. Each class is therefore clopen. Every
edge is represented by a singleton packet, so every class has zero cut.
A constant kernel forces just one class.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

open Filter Topology
open scoped Pointwise

variable {X I : Type*}

namespace Network

variable {d : Network X I}
variable [TopologicalSpace X]

namespace Potentials

variable (p : d.Potentials)

variable [FrechetUrysohnSpace X] {R : Set X}

theorem joins_clopen (hf : R.Finite) (hd : Dense (d.selected R)) (x : X) :
    IsClopen {y | p.Joins R x y} := by
  let U := {y | p.Joins R x y}
  have hc (A : Set X) (h : ∀ y z, p.Joins R y z → y ∈ A → z ∈ A) :
      ∀ r ∈ R, closure (d.part r ∩ A) ⊆ A := by
    intro r hr z hz
    obtain ⟨y, hy, hm⟩ := closure_nonempty_iff.mp ⟨z, hz⟩
    exact h y z (p.joins_same_closure hr (subset_closure hy)
      (closure_mono inter_subset_left hz)) hm
  have h₁ : ∀ r ∈ R, closure (d.part r ∩ U) ⊆ U :=
    hc U fun _ _ h ↦ h.right_iff.mp
  have h₂ : ∀ r ∈ R, closure (d.part r ∩ Uᶜ) ⊆ Uᶜ :=
    hc Uᶜ fun _ _ h ↦ (not_congr h.right_iff).mp
  have h₃ : IsClosed Uᶜ := closed_of_selected hf hd h₂ (by rwa [compl_compl])
  exact ⟨closed_of_selected hf hd h₁ h₂, isClosed_compl_iff.mp h₃⟩

theorem joins_all (hf : R.Finite) (hd : Dense (d.selected R)) (hk : d.Kernel)
    (x y : X) : p.Joins R x y := by
  classical
  let U := {z | p.Joins R x z}
  have hl (z w) (h : p.Joins R z w) : label U z = label U w := by
    rw [label_apply, label_apply]
    simp only [show z ∈ U ↔ w ∈ U from h.right_iff]
  have ht : d.Agrees (label U) :=
    fun z w h ↦ hl _ _ ⟨0, Model.equal (p.agree z w h)⟩
  have he : d.cuts (label U) = 0 := by
    funext i
    rw [cuts, hl _ _ ⟨_, p.model_edge R i⟩, ZModModule.add_self]
    rfl
  have hg := hk (label U) (label_continuous (p.joins_clopen hf hd x)) ht he x y
  rw [label_apply, label_apply, ite_eq_left (show x ∈ U from Joins.refl _ _ _)] at hg
  by_contra h
  rw [ite_eq_right (show y ∉ U from h)] at hg
  exact one_ne_zero hg

end Potentials

end Network

end TopologyByExample.ConnectedCuts.Boolean
