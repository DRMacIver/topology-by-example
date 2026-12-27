/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FlagSamples
public import TopologyByExample.Theorems.CellLike.PointedExtension

/-!
# Acyclicity from order contractions on finite subposets

Each finite subposet may be contracted in a different way.
Including one fixed vertex in the samples allows comparison
with a single constant map on the full order complex.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Flags

variable {P : Type} [PartialOrder P]

/-- Every finite subposet can be moved upwards by a monotone map
until its image has a common lower bound. -/
def Cones (P : Type) [PartialOrder P] : Prop :=
  ∀ s : Finset P, ∃ (p : P) (w : s →o P), includeOrder s ≤ w ∧ OrderHom.const _ p ≤ w

namespace Cones

variable (h : Cones P)

include h

theorem restrict (p : P) (x : H (Flags P)) (s : Finset P) (hp : p ∈ s) :
    act (incl s) x = act (toPoint _ ≫ pt p) x := by
  obtain ⟨q, w, hw, hq⟩ := h s
  have e : act (incl s) x = act (toPoint _ ≫ pt q) x :=
    (compare_act hw x).trans (compare_act hq x).symm
  have ep : act (pt p) x = act (pt q) x := by
    have eq := congrArg (act (pt (⟨p, hp⟩ : s))) e
    rw [← act_comp, ← act_comp, ← Category.assoc, SSet.stdSimplex.ext₀
      (f := pt (⟨p, hp⟩ : s) ≫ toPoint _) (g := 𝟙 _), Category.id_comp] at eq
    exact eq
  rw [e, act_comp, act_comp, ep]

theorem constant (p : P) (x : H (Flags P)) :
    x = act (toPoint _ ≫ pt p) x := by
  classical
  apply eq_of_sum_zero
  apply (captures (fun s ↦ insert p s) (fun _ ↦ Finset.subset_insert _ _)).detect
  intro s
  rw [map_add, h.restrict p x _ (Finset.mem_insert_self _ _), ← act_comp, ← Category.assoc]
  have he : incl (insert p s) ≫ toPoint _ = toPoint _ := SSet.stdSimplex.ext₀
  rw [he, twice_zero]

theorem acyclic : Acyclic (Flags P) := by
  obtain ⟨p, _⟩ := h ∅
  refine ⟨⟨pt p⟩, ⟨H.one_ne_zero (OrderHom.const _ p), ?_⟩, ?_⟩
  · intro x hx
    rw [h.constant p x, act_comp]
    rcases (Simplex.acyclic 0).scalar.scalar (pure_act (pt p) hx) with he | he
    · exact Or.inl (by rw [he, map_zero])
    · exact Or.inr (by rw [he, act_one])
  · rw [positiveAcyclic_iff]
    intro n a ha _
    rw [h.constant p (cl a), act_comp,
      (Simplex.acyclic 0).zero (pure_act (pt p) ha.on_cl) (Nat.succ_pos _), map_zero]

end Cones

theorem acyclic_of_top (P : Type) [PartialOrder P] [OrderTop P] : Acyclic (Flags P) :=
  Cones.acyclic (fun _ ↦ ⟨⊤, OrderHom.const _ ⊤, fun _ ↦ le_top, le_rfl⟩)

end Flags

end TopologyByExample.CellLike
