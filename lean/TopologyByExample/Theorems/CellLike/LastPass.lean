/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.LastDomain
public import TopologyByExample.Theorems.CellLike.FaceTest
public import TopologyByExample.Theorems.CellLike.FinitePass
public import TopologyByExample.Theorems.CellLike.DeckTower

/-!
# The last-vertex map preserves the sphere obstruction

Cover the original order complex by its faces. Inverse images
are acyclic above nonempty faces. The test therefore passes
on all the corresponding pieces and on their finite union.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

namespace Poly

variable {P : Type} [PartialOrder P] [Fintype P] {s : Finset P}

theorem above_inf [DecidableEq P] (s t : Finset P) :
    Flags.small (above (s ⊓ t)) = Flags.small (above s) ⊓ Flags.small (above t) := by
  classical
  rw [← Flags.small_inf]
  congr 1
  ext A
  simp [mem_above]

theorem above_cover (P : Type) [PartialOrder P] [Fintype P] :
    (Flags.faces P).sup (fun s ↦ Flags.small (above s)) = ⊤ := by
  rw [← top_le_iff]
  intro k x _
  change Vtx k →o Faces P at x
  let y := (lastVertex P).comp x
  refine (Finset.le_sup (f := fun s ↦ Flags.small (above s))
    (Flags.mem_faces.mpr (Flags.face_vertices y))) k ?_
  exact fun i ↦ mem_above.mpr (Flags.mem_vertices.mpr ⟨i, rfl⟩)

theorem above_preimage (s : Finset P) :
    Flags.small (above s) ≤ (Flags.small s).preimage (Flags.map (lastVertex P)) :=
  fun _ _ h i ↦ mem_above.mp (h i)

variable {m : ℕ} (T : Adams.Tower m) (hm : 2 ≤ m)

include hm in
theorem local_last (hs : Flags.Face s) :
    PassesOn T.target (Flags.map (lastVertex P)) (Flags.small (above s)) (Flags.small s) := by
  refine ⟨above_preimage s, ?_⟩
  rcases s.eq_empty_or_nonempty with rfl | he
  · exact Passes.of_empty Flags.small_empty
  obtain ⟨q⟩ := (acyclic_above hs he).point
  let p := q ≫ (Flags.smallIso (above s)).hom
  let := point_mono p
  have hp : Good T.target p :=
    (T.point_acyclic hm (acyclic_above hs he) (p ≫ (Flags.smallIso (above s)).inv)).retract _
      (Flags.smallIso (above s)).inv_hom_id
  exact Passes.of_point (fun _ ↦ T.point_simplex hm _ _) hp (hs.good he T hm _)

include hm in
theorem passes_last (P : Type) [PartialOrder P] [Fintype P] :
    Passes T.target (Flags.map (lastVertex P)) := by
  classical
  have h : Moves T.target := fun _ ↦ T.point_simplex hm _ _
  refine PassesOn.cover (f := Flags.map (lastVertex P)) h (fun s ↦ Flags.small (above s))
    Flags.small above_inf Flags.small_inf (Flags.faces P) ?_ (above_cover P) (Flags.small_cover P)
  intro i hi _ hj
  exact local_last T hm ((Flags.mem_faces.mp hi).mono hj)

end Poly

end TopologyByExample.CellLike
