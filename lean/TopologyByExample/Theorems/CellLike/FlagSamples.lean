/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.Flags
public import TopologyByExample.Theorems.CellLike.CochainLimit

/-!
# Restricting flags to finite subposets

An ultrafilter refining the tail filter on finite subsets
captures every simplex. We may also require every sample to
contain one fixed vertex.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Filter

namespace Flags

variable {P : Type} [PartialOrder P]

/-- Inclusion of a finite subposet. -/
def includeOrder (s : Finset P) : s →o P := ⟨Subtype.val, fun _ _ h ↦ h⟩

/-- Inclusion of the full finite subcomplex. -/
def incl (s : Finset P) : Flags s ⟶ Flags P := map (includeOrder s)

instance (s : Finset P) : Mono (incl s) := mono (show Injective (includeOrder s) from
  Subtype.val_injective)

/-- The filter of samples containing every required finite subset. -/
def samples (P : Type) : Ultrafilter (Finset P) := by
  classical
  exact Ultrafilter.of atTop

theorem captures (s : Finset P → Finset P) (hs : ∀ t, t ⊆ s t) :
    Captures (samples P) (fun t ↦ Flags (s t)) (fun t ↦ incl (s t)) := by
  classical
  refine ⟨fun _ ↦ inferInstance, ?_⟩
  intro k x
  change Vtx k →o P at x
  have h : ∀ᶠ t in samples P, Finset.univ.image x ⊆ t :=
    (eventually_ge_atTop _).filter_mono (Ultrafilter.of_le _)
  filter_upwards [h] with t ht
  exact ⟨⟨fun i ↦ ⟨x i, hs t (ht (Finset.mem_image_of_mem _ (Finset.mem_univ i)))⟩,
    fun _ _ h ↦ x.monotone h⟩, rfl⟩

theorem detect {x : H (Flags P)} (h : ∀ s : Finset P, act (incl s) x = 0) : x = 0 :=
  (captures id (fun _ ↦ Finset.Subset.refl _)).detect h

theorem compare_act {Q : Type} [PartialOrder Q] {f g : Q →o P} (h : f ≤ g)
    (x : H (Flags P)) : act (map f) x = act (map g) x := by
  have he := act_homotopy (compare f g h).hom x
  rwa [(compare f g h).start, (compare f g h).finish] at he

end Flags

end TopologyByExample.CellLike
