/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.HClosedEnvelope
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.QuasiRegular
import Mathlib.Tactic.TypeStar

/-!
# The finite levels of the refined Stone–Čech product

The finite levels form a dense open subspace. They retain their original
topology and supply enough regular neighbourhoods for quasi-regularity.
The projection to the original product separates points by functions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology OnePoint

namespace TopologyByExample.HClosedEnvelope

variable {X : Type*} [TopologicalSpace X]

/-- The map into the original product separates points by functions. -/
theorem functionallyHausdorff : FunctionallyHausdorffSpace (HClosedEnvelope X) := by
  refine ⟨fun x y hne ↦ ?_⟩
  have h : x.val ≠ y.val := fun he ↦ hne (congrArg mk he)
  obtain ⟨f, hf, hx, hy⟩ := CompletelyRegularSpace.completely_regular
    x.val {y.val} isClosed_singleton h
  exact ⟨⟨_, hf.comp continuous_val⟩, hx, hy (mem_singleton y.val)⟩

/-- The copy of the Stone–Čech compactification at a finite level. -/
def level (n : ℕ) (x : StoneCech X) : HClosedEnvelope X := ⟨x, n⟩

private theorem level_outside (n : ℕ) (x : StoneCech X) :
    level n x ∈ outside X := by
  rintro ⟨y, hy⟩
  exact OnePoint.coe_ne_infty n (congrArg (fun z ↦ z.val.2) hy.symm)

/-- Each finite level is compact in the refinement. -/
theorem compact_level (n : ℕ) : IsCompact (range (level (X := X) n)) := by
  apply isCompact_range
  refine continuous_def.mpr fun W hw ↦ isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
  obtain ⟨U, hu, hm, hs⟩ := hw _ hx
  have hc : Continuous (fun y : StoneCech X ↦ (y, (n : OnePoint ℕ))) :=
    continuous_id.prodMk continuous_const
  exact Filter.mem_of_superset ((hu.preimage hc).mem_nhds hm)
    fun y hy ↦ hs _ hy (fun _ ↦ level_outside n y)

private theorem open_fin (n : ℕ) : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
  simpa only [image_singleton] using
    OnePoint.isOpenMap_coe ({n} : Set ℕ) (isOpen_discrete _)

/-- Each finite level is open in the refinement. -/
theorem open_level (n : ℕ) : IsOpen (range (level (X := X) n)) := by
  have he : range (level (X := X) n) =
      (fun z : HClosedEnvelope X ↦ z.val.2) ⁻¹' {(n : OnePoint ℕ)} := by
    ext z
    refine ⟨by rintro ⟨x, rfl⟩; rfl, fun hz ↦ ⟨z.val.1, ?_⟩⟩
    exact congrArg mk (Prod.ext rfl (Eq.symm hz))
  rw [he]
  exact (open_fin n).preimage (continuous_snd.comp continuous_val)

/-- Every nonempty refined open set contains an ordinary open piece on a finite level. -/
theorem quasiRegular : QuasiRegularSpace (HClosedEnvelope X) := by
  rintro W hw ⟨⟨x, t⟩, hx⟩
  obtain ⟨U, hu, hm, hs⟩ := hw _ hx
  have ho : IsOpen ((fun u : OnePoint ℕ ↦ (x, u)) ⁻¹' U) :=
    hu.preimage (continuous_const.prodMk continuous_id)
  have hd : Dense (range ((↑) : ℕ → OnePoint ℕ)) := OnePoint.denseRange_coe
  obtain ⟨_, ht, n, rfl⟩ := hd.inter_open_nonempty _ ho ⟨t, hm⟩
  obtain ⟨V, hv, ⟨⟨y, s⟩, hy⟩, hvU⟩ := QuasiRegularSpace.of_regular _
    (hu.inter ((open_fin n).preimage continuous_snd)) ⟨(x, n), ht, rfl⟩
  refine ⟨val ⁻¹' V, hv.preimage continuous_val, ⟨⟨y, s⟩, hy⟩, ?_⟩
  intro z hz
  have he := hvU (continuous_val.closure_preimage_subset _ hz)
  refine hs z he.1 (fun _ ↦ ?_)
  have hz' : z = level n z.val.1 := congrArg mk (Prod.ext rfl he.2)
  exact hz'.symm ▸ level_outside n z.val.1

end TopologyByExample.HClosedEnvelope
