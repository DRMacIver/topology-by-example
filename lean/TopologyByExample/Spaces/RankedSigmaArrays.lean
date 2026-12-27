/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RankedSigmaCovers
public import TopologyByExample.Spaces.RankedPTopology

/-!
# The countable-test topology on arrays of admitted supports

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.RankedSigma

open RankedP

variable {A J : Type}

/-- In an array each slice is an admitted support. -/
def arrays (A J : Type) : Set (Set (J × Label A)) :=
  {S | ∀ j, Prod.mk j ⁻¹' S ∈ supports A}

theorem snd_small (h : #J ≤ 𝔠) : SmallFibres (@Prod.snd J (Label A)) := by
  intro B hb
  let f : (Prod.snd ⁻¹' B : Set (J × Label A)) → J × B :=
    fun x ↦ (x.val.1, ⟨x.val.2, x.property⟩)
  have hi : Function.Injective f := fun x y he ↦ Subtype.ext
    (Prod.ext (congrArg (@Prod.fst J B) he) (congrArg (fun a : J × B ↦ a.2.val) he))
  apply (mk_le_of_injective hi).trans
  simp only [mk_prod, lift_id]
  exact (mul_le_mul' h hb).trans_eq (mul_eq_self aleph0_le_continuum)

/-- Countable unions of supports let all slices share one set of label tests. -/
theorem array_bound (A J : Type) [Nonempty A] [Countable J] :
    CoverBound (Row (arrays A J)) 𝔠 := by
  apply cover_bound Prod.snd (snd_small (mk_le_aleph0.trans aleph0_le_continuum))
  · intro S hs
    apply restrict_mem (union_mem (f := fun j ↦ Prod.mk j ⁻¹' S) hs)
    rintro _ ⟨⟨j, d⟩, hd, rfl⟩
    exact mem_iUnion.mpr ⟨j, hd⟩
  exact fun _ hs _ j ↦ restrict_mem (hs j) fun _ h ↦ h.1

/-- Recover a tuple from the corresponding array. -/
def readArray (x : Row (arrays A J)) (j : J) : Space A :=
  ⟨Prod.mk j ⁻¹' x.val, x.mem j⟩

theorem read_surjective : Function.Surjective (readArray (A := A) (J := J)) := by
  intro x
  let S := {p : J × Label A | p.2 ∈ (x p.1).val}
  exact ⟨⟨S, fun j ↦ (x j).mem⟩, funext fun _ ↦ Row.ext rfl⟩

theorem read_continuous : Continuous (readArray (A := A) (J := J)) := by
  refine continuous_pi fun j ↦ continuous_def.mpr fun U hu ↦ RankedP.isOpen_iff.mpr ?_
  intro x hx
  obtain ⟨K, hk, hK⟩ := RankedP.isOpen_iff.mp hu (readArray x j) hx
  exact ⟨Prod.mk j '' K, hk.image _, fun y hy ↦
    hK (show readArray y j ∈ box (readArray x j) K from
      fun d hd ↦ hy _ (mem_image_of_mem _ hd))⟩

end TopologyByExample.RankedSigma
