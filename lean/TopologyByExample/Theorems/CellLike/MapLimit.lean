/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.CochainLimit
public import TopologyByExample.Theorems.CellLike.AttachmentProduct

/-!
# Limits into degreewise finite simplicial sets

Maps from members of a capturing family determine a limiting
map on the full object. No agreement on intersections is needed,
since values stabilize along one common ultrafilter.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Filter

namespace Captures

variable {I : Type} {L : Ultrafilter I} {E : I → SSet.{0}}
  {X Y : SSet.{0}} {e : ∀ i, E i ⟶ X} (D : Captures L E e)

include D

theorem under (K : SSet.{0}) :
    Captures L (fun i ↦ K ⊗ E i) (fun i ↦ K ◁ e i) := by
  refine ⟨fun i ↦ @mono_prod_left (E i) X (e i) (D.mono i) K, ?_⟩
  rintro n ⟨k, x⟩
  filter_upwards [D.cover x] with i hi
  obtain ⟨y, rfl⟩ := hi
  exact ⟨(k, y), rfl⟩

theorem value (hf : ∀ n, Finite (Y.obj n)) (u : ∀ i, E i ⟶ Y) {n : SimplexCategoryᵒᵖ}
    (x : X.obj n) :
    ∃ z, ∀ᶠ i in L, ∀ y, (e i).app n y = x → (u i).app n y = z := by
  let := hf n
  apply (Ultrafilter.eventually_exists_iff (f := L)
    (P := fun z i ↦ ∀ y, (e i).app n y = x → (u i).app n y = z)).mp
  filter_upwards [D.cover x] with i hi
  obtain ⟨y, rfl⟩ := hi
  let := D.mono i
  exact ⟨(u i).app n y, fun y' he ↦
    congrArg _ ((mono_iff_injective ((e i).app _)).mp inferInstance he)⟩

theorem limit (hf : ∀ n, Finite (Y.obj n)) (u : ∀ i, E i ⟶ Y) :
    ∃ w : X ⟶ Y, ∀ n (x : X.obj n), ∀ᶠ i in L,
      ∀ y, (e i).app n y = x → (u i).app n y = w.app n x := by
  choose w hw using fun n (x : X.obj n) ↦ D.value hf u x
  refine ⟨⟨fun n ↦ ↾(w n), ?_⟩, hw⟩
  intro n m d
  apply ConcreteCategory.hom_ext
  intro x
  obtain ⟨i, ⟨y, hy⟩, ha, hb⟩ :=
    ((D.cover x).and ((hw n x).and (hw m (X.map d x)))).exists
  have hd : (e i).app _ ((E i).map d y) = X.map d x := by
    rw [NatTrans.naturality_apply, hy]
  change w m (X.map d x) = Y.map d (w n x)
  rw [← hb _ hd, ← ha y hy, NatTrans.naturality_apply]

end Captures

end TopologyByExample.CellLike
