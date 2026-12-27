/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Invariant

/-!
# Rigidity of the complement of the first attachment

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoreCube

/-- Every invariant embedded subspace inherits all ambient homeomorphisms. -/
theorem exists_restriction {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsEmbedding f) (h : ∀ e : Y ≃ₜ Y, ∀ x, e (f x) ∈ range f)
    (e : Y ≃ₜ Y) : ∃ g : X ≃ₜ X, ∀ x, f (g x) = e (f x) := by
  choose g hg using h e
  choose k hk using h e.symm
  have cg : Continuous g := by
    rw [hf.isInducing.continuous_iff]
    convert e.continuous.comp hf.continuous using 1
    exact funext hg
  have ck : Continuous k := by
    rw [hf.isInducing.continuous_iff]
    convert e.symm.continuous.comp hf.continuous using 1
    exact funext hk
  have hkg : LeftInverse k g := by
    intro x
    apply hf.injective
    rw [hk, hg, e.symm_apply_apply]
  have hgk : RightInverse k g := by
    intro x
    apply hf.injective
    rw [hg, hk, e.apply_symm_apply]
  exact ⟨⟨⟨g, k, hkg, hgk⟩, cg, ck⟩, hg⟩

open CoreBase

namespace Space

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]


variable [T0Space A.B] (M : Marking A S T) (e : Space A S T ≃ₜ Space A S T)

include M

theorem base_fixed (b : A.B) : e (base b) = base b := by
  obtain ⟨g, hg⟩ := exists_restriction embedding_base (maps_base M) e
  have he := M.rigid g (fun x hx ↦ embedding_base.injective
    ((hg x).trans (site_fixed M.toChainData e ⟨x, hx⟩)))
  rw [← hg, he]
  rfl

theorem right_fixed [RigidSpace T] (t : T) : e (right t) = right t := by
  obtain ⟨g, hg⟩ := exists_restriction closed_right.isEmbedding (maps_right M) e
  rw [← hg, RigidSpace.out g]
  rfl

theorem off_left_fixed [RigidSpace T] (x : Space A S T) (hx : x ∉ range left) :
    e x = x := by
  cases x with
  | base b => exact base_fixed M e b
  | row r i => exact row_fixed M.toChainData e r i
  | left s => exact (hx (mem_range_self s)).elim
  | right t => exact right_fixed M e t

end Space

end TopologyByExample.CoreCube
