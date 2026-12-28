/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpRowsObstruction
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Cardinals.TinyBundle006

/-!
# Lindelöf subspaces of the pointwise function space of βℕ

Tkachuk, A Cp-Theory Problem Book, volume 1, Problems 4.10.13–14.
The compact space βℕ maps onto the cube of weight ℵ₁, so the
cube obstruction applies directly to any point-separating family.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.BetaCp

open TkachukCpOpenProblems Cardinals

private theorem evaluation (a : Ultrafilter ℕ) :
    Continuous fun f : CpSpace (Ultrafilter ℕ) ↦ f.val a := by
  unfold CpSpace
  exact (continuous_apply a).comp continuous_subtypeVal

/-- A Lindelöf family of continuous functions on βℕ fails to separate two points. -/
theorem op1886 : ¬ CpBetaNatHasPointSeparatingLindelofSubspace := by
  rintro ⟨Y, hY, hy⟩
  have : SeparableSpace Cube :=
    Solutions.CompactAbelian.separableSpace_pi_of_injective address address.injective
  obtain ⟨p, hp, sp⟩ := Standard.exists_surjection_ultrafilter (X := ℕ) (Y := Cube)
    (by rw [Cardinal.mk_nat, density_eq_aleph0_iff.mpr this])
  refine no_cube (Y := ↥Y) hp sp (fun y : Y ↦ y.val.val) (fun y ↦ y.val.prop)
    (fun k ↦ (evaluation k).comp continuous_subtypeVal) ?_
  intro a b hab
  obtain ⟨f, hf, h⟩ := hy a b hab
  exact ⟨⟨f, hf⟩, h⟩

/-- Hereditary Lindelöfness also precludes point separation on βℕ. -/
theorem op2750 : ¬ CpBetaNatHasPointSeparatingHereditarilyLindelofSubspace := by
  rintro ⟨Y, hY, hy⟩
  exact op1886 ⟨Y, inferInstance, hy⟩

/-- A dense family separates points, so cannot be Lindelöf. -/
theorem op1451 : ¬ CpBetaNatHasDenseLindelofSubspace := by
  rintro ⟨Y, hd, hY⟩
  apply op1886
  refine ⟨Y, hY, fun a b hab ↦ ?_⟩
  by_contra! hn
  have eq : Y ⊆ {f : CpSpace (Ultrafilter ℕ) | f.val a = f.val b} := fun f hf ↦ hn f hf
  have hc : IsClosed {f : CpSpace (Ultrafilter ℕ) | f.val a = f.val b} :=
    isClosed_eq (evaluation a) (evaluation b)
  obtain ⟨f, hf, ha, hb⟩ := CompletelyRegularSpace.completely_regular a {b}
    isClosed_singleton hab
  let g : CpSpace (Ultrafilter ℕ) := ⟨_, continuous_subtypeVal.comp hf⟩
  have he : (f a : ℝ) = (f b : ℝ) := closure_minimal eq hc (hd g)
  simp [ha, hb (show b ∈ ({b} : Set (Ultrafilter ℕ)) from rfl)] at he

/-- There is no dense hereditarily Lindelöf subspace either. -/
theorem op2300 : ¬ CpBetaNatHasDenseHereditarilyLindelofSubspace := by
  rintro ⟨Y, hd, hY⟩
  exact op1451 ⟨Y, hd, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.BetaCp
