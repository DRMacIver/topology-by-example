/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.StageDescent
public import TopologyByExample.Theorems.CellLike.ExtensionDescent

/-!
# Descent along bundles with pointed good fibre

Glue the finite stages of a descent, first for the original
target and then for each function space over it. It follows
that the pointed extension property transfers from the base
and the fibre to the total space.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Charts

variable {A B E X Z : SSet.{0}} {f : E ⟶ B} {p : Simplex 0 ⟶ X}

theorem descend (C : Charts f X) (hp : Good Z p) (hz : Moves Z) (u : E ⟶ Z) :
    ∃ v : B ⟶ Z, Nonempty (Track u (f ≫ v)) := by
  obtain ⟨a, ha⟩ := StageDescent.stages C hp hz u
  obtain ⟨v, hv⟩ := (baseStages B).glue (fun n ↦ (a n).base) (fun n ↦ (ha n).1)
  obtain ⟨t, ht⟩ := ((totalStages f).under (Simplex 1)).glue
    (fun n ↦ (a n).track.hom) (fun n ↦ (ha n).2)
  have he (i : Fin 2) (n : ℕ) :
      (totalStages f).incl n ≫ along i E ≫ t = along i _ ≫ (a n).track.hom := by
    rw [← Category.assoc, ← along_map, Category.assoc]
    exact congrArg (fun w ↦ along i _ ≫ w) (ht n)
  refine ⟨v, ⟨⟨t, (totalStages f).ext fun n ↦ (he 0 n).trans (a n).track.start,
    (totalStages f).ext ?_⟩⟩⟩
  intro n
  rw [he, (a n).track.finish, ← Category.assoc, ← stageMap_incl, Category.assoc, hv]

theorem descends (C : Charts f X) (hp : Good Z p) (hz : Moves Z) : Descends Z f :=
  fun K u ↦ C.descend (hp.power K) (hz.power K) u

theorem good (C : Charts f X) (hp : Good Z p) (hz : Moves Z)
    {e : A ⟶ E} [Mono e] (h : Good Z (e ≫ f)) : Good Z e :=
  h.descend hz (C.descends hp hz)

end Charts

end TopologyByExample.CellLike
