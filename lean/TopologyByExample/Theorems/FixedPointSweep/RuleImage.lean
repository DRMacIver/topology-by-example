/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointSweep.RuleOperations

/-!
# Finite unions of flats under products and affine selections

A finite family of affine choices on a set cannot increase the
bound on the dimension of a finite family of flats carrying the
set. Apply this also to graphs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Module

namespace TopologyByExample.FixedPointIndex.Sweep

variable {X Y Z : Type*} [AddCommGroup X] [Module ℝ X]
  [AddCommGroup Y] [Module ℝ Y] [AddCommGroup Z] [Module ℝ Z]
  {S U : Set X} {T : Set Y} {f : X → Y} {g : X → Z}

variable {k l : ℕ} [FiniteDimensional ℝ X]

omit [FiniteDimensional ℝ X] in
theorem flats_all (S : Set X) : OnFlats (finrank ℝ X) S :=
  OnFlats.of_submodule 0 (M := ⊤) (by simp) (fun _ _ ↦ Submodule.mem_top)

theorem flats_prod [FiniteDimensional ℝ Y] (hs : OnFlats k S) (ht : OnFlats l T) :
    OnFlats (k + l) (S ×ˢ T) := by
  obtain ⟨F, hF, hd, h⟩ := hs
  obtain ⟨G, hG, he, h'⟩ := ht
  let a (p : X × Submodule ℝ X) (q : Y × Submodule ℝ Y) :=
    ((p.1, q.1), p.2.prod q.2)
  refine ⟨_, hF.biUnion (fun p _ ↦ hG.image (a p)), ?_, ?_⟩
  · intro r hr
    obtain ⟨p, hp, q, hq, rfl⟩ := mem_iUnion₂.mp hr
    change finrank ℝ (p.2.prod q.2) ≤ _
    rw [(p.2.prodEquiv q.2).finrank_eq, Module.finrank_prod]
    exact Nat.add_le_add (hd p hp) (he q hq)
  · intro z hz
    obtain ⟨p, hp, hx⟩ := h _ hz.1
    obtain ⟨q, hq, hy⟩ := h' _ hz.2
    exact ⟨a p q, mem_iUnion₂.mpr ⟨p, hp, mem_image_of_mem _ hq⟩, hx, hy⟩

namespace Rules

theorem image (hf : Rules S f) (hs : OnFlats k S) : OnFlats k (f '' S) := by
  obtain ⟨F, hF, h⟩ := hf
  have hd := OnFlats.biUnion hF fun a _ ↦ (hs.linear_image a.1).translate a.2
  apply hd.mono
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨a, ha, he⟩ := h x hx
  exact mem_iUnion₂.mpr ⟨a, ha, _, mem_image_of_mem _ hx, he.symm⟩

theorem graph (hf : Rules S f) (hs : OnFlats k S) :
    OnFlats k ((fun x ↦ (x, f x)) '' S) :=
  ((identity S).pair hf).image hs

end Rules

end TopologyByExample.FixedPointIndex.Sweep
