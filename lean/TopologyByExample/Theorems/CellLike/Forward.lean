/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.EntryBoundary
public import TopologyByExample.Theorems.CellLike.BasisTransport

/-!
# Cohomology basis from transgressions

Suppose the fibre has a basis of square-free products of transgressive
generators times classes with closed extensions. Suppose further that
the base is free over the polynomial algebra on their transgressions.
The products left over after the matching form a basis on the total
space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

variable {B E X : SSet.{0}} {f : E ⟶ B} {C : Charts f X}
  {I J K : Type*} {V : Family X I} {L : Lifts C V}

/-- Classes of the chosen extensions in the total space. -/
def Lifts.classes (L : Lifts C V) : Family E I :=
  ⟨V.deg, fun i ↦ cl (L.b i), fun i ↦ (L.normal i).pure.on_cl⟩

namespace Transgressive

variable [LinearOrder K] (T : Transgressive C K) (U : Family B J)
  (hT : Monotone T.deg) (hL : L.Closed)

/-- The surviving terms are indexed by the factors outside the matching. -/
def survivors : (J × I) ≃ {z // (T.matching U V).Free z} where
  toFun z := ⟨((z.1, 0), ∅, z.2), (T.free_iff U V).mpr ⟨rfl, rfl⟩⟩
  invFun z := (z.val.1.1, z.val.2.2)
  left_inv _ := rfl
  right_inv := by
    rintro ⟨⟨⟨j, m⟩, s, i⟩, h⟩
    have e : m = 0 ∧ s = ∅ := (T.free_iff U V).mp h
    obtain ⟨rfl, rfl⟩ := e
    rfl

omit [LinearOrder K] in
theorem survivor_degree (z : J × I) :
    (T.extended U).deg (z.1, 0) + (T.attached V).deg (∅, z.2) = U.deg z.1 + V.deg z.2 := by
  rw [Family.times_deg, Family.times_deg]
  simp only [Family.powers_deg_zero, Family.simple_deg_empty, add_zero, zero_add]

include hL in
theorem survivor_class (z : J × I) :
    cl (T.entry U L ((z.1, 0), ∅, z.2)) = act f (U.val z.1) * cl (L.b z.2) := by
  have hv : (T.extended U).val (z.1, 0) = U.val z.1 := by
    rw [Family.times_val]
    simp only [Family.powers_val_zero, mul_one]
  unfold entry Lifts.product
  dsimp only
  rw [hv, T.lifts_empty, act_def, H.cl_mul (by rw [d_pull, H.d_val, map_zero]) (hL _)]

include hT hL in
/-- The basis theorem for a family of transgressions. -/
theorem forward (hF : (T.attached V).LocallyFinite) (hV : (T.attached V).Basis)
    (hU : (T.extended U).Basis) : ((U.pull f).times L.classes).Basis := by
  let g := T.compatible U L hT hL
  have hb := g.permanent_basis hV hF hU
  refine hb.transport (T.survivors U (V := V)) (T.survivor_degree U (V := V)) ?_
  intro z
  let w : Row J K I := ((z.1, 0), ∅, z.2)
  have hz : (T.matching U V).Free w := (T.free_iff U V).mpr ⟨rfl, rfl⟩
  change cl ((T.matching U V).term (T.lifts L) w) = act f (U.val z.1) * cl (L.b z.2)
  rw [(T.matching U V).term_of_not_target hz.2]
  exact T.survivor_class U hL z

end Transgressive

end TopologyByExample.CellLike
