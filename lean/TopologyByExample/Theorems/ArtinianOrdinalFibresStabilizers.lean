/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.HasClosedPoint
public import Mathlib.Topology.Separation.AlexandrovDiscrete
import TopologyByExample.Theorems.RigidT0
import Mathlib.Tactic.TypeStar

/-!
# Two constraints on point stabilizers

The generic and focal classes can support two disjoint transpositions.
Conversely, on a three-point space with exactly one indistinguishable pair,
fixing one point of the pair forces the identity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.PointStabilizers

variable {X : Type*} [TopologicalSpace X]

private theorem swap_away {a b x : X} (hab : Inseparable a b) (hne : a ≠ b)
    (hx : ¬Inseparable x a) :
    ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  classical
  have hxa : x ≠ a := fun he ↦ hx (he ▸ Inseparable.rfl)
  have hxb : x ≠ b := fun he ↦ hx (he ▸ hab.symm)
  refine ⟨RigidT0.swapHomeomorph hab, Equiv.swap_apply_of_ne_of_ne hxa hxb, fun he ↦ ?_⟩
  have h : Equiv.swap a b a = a := congrArg (fun e : X ≃ₜ X ↦ e a) he
  rw [Equiv.swap_apply_left] at h
  exact hne h.symm

/-- In a non-indiscrete Alexandrov space with generic and focal points,
the absence of both isolated and closed points gives nontrivial point
stabilizers everywhere. -/
theorem of_generic_focal [AlexandrovDiscrete X] [HasGenericPoint X] [HasFocalPoint X]
    (hd : ¬IndiscreteTopology X) (hi : ¬HasIsolatedPoint X) (hc : ¬HasClosedPoint X) :
    ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X := by
  obtain ⟨a, ha⟩ := HasGenericPoint.out (X := X)
  obtain ⟨b, hb⟩ := HasFocalPoint.out (X := X)
  have hab : ¬Inseparable a b := by
    intro he
    exact hd (indiscrete_iff_forall_inseparable.mpr fun x y ↦
      ((hb x).trans (he.symm.specializes.trans (ha y))).antisymm
        ((hb y).trans (he.symm.specializes.trans (ha x))))
  obtain ⟨c, hac, hca⟩ : ∃ c, Inseparable a c ∧ a ≠ c := by
    by_contra! hn
    have he : nhdsKer {a} = {a} := by
      refine subset_antisymm (fun c h ↦ ?_) subset_nhdsKer
      exact (hn c ((ha c).antisymm (mem_nhdsKer_singleton.mp h))).symm
    exact hi ⟨a, he ▸ isOpen_nhdsKer⟩
  obtain ⟨d, hbd, hdb⟩ : ∃ d, Inseparable b d ∧ b ≠ d := by
    by_contra! hn
    refine hc ⟨b, isClosed_of_closure_subset fun d h ↦ ?_⟩
    exact (hn d ((specializes_iff_mem_closure.mpr h).antisymm (hb d))).symm
  intro x
  by_cases hx : Inseparable x a
  · exact swap_away hbd hdb fun he ↦ hab (hx.symm.trans he)
  exact swap_away hac hca hx

omit [TopologicalSpace X] in
private theorem four_of_distinct {a b c d : X}
    (hab : a ≠ b) (hac : a ≠ c) (had : a ≠ d)
    (hbc : b ≠ c) (hbd : b ≠ d) (hcd : c ≠ d) : 4 ≤ #X := by
  have h : #({a, b, c, d} : Set X) = 4 := by
    rw [mk_insert (by simp [hab, hac, had]), mk_insert (by simp [hbc, hbd]),
      mk_insert (by simp [hcd]), mk_singleton]
    norm_num
  exact h.symm.trans_le (mk_set_le _)

/-- A non-T₀, non-indiscrete space with nontrivial stabilizers at every
point has at least four points. -/
theorem four_of_not_t0_not_indiscrete (ht : ¬T0Space X) (hd : ¬IndiscreteTopology X)
    (hs : ∀ x : X, ∃ e : X ≃ₜ X, e x = x ∧ e ≠ Homeomorph.refl X) : 4 ≤ #X := by
  rw [t0Space_iff_inseparable] at ht
  push Not at ht
  obtain ⟨a, b, hab, hne⟩ := ht
  obtain ⟨c, hc⟩ : ∃ c, ¬Inseparable a c := by
    by_contra! h
    exact hd (indiscrete_iff_forall_inseparable.mpr fun x y ↦ (h x).symm.trans (h y))
  obtain ⟨e, ha, he⟩ := hs a
  by_cases hb : e b = b
  · obtain ⟨x, hx⟩ : ∃ x, e x ≠ x := by
      by_contra! h
      exact he (_root_.Homeomorph.ext h)
    have hax : a ≠ x := by rintro rfl; exact hx ha
    have hbx : b ≠ x := by rintro rfl; exact hx hb
    exact four_of_distinct hne hax (ha.symm.trans_ne (e.injective.ne hax))
      hbx (hb.symm.trans_ne (e.injective.ne hbx)) hx.symm
  have hab' : Inseparable a (e b) := ha ▸ hab.map e.continuous
  exact four_of_distinct hne (ha.symm.trans_ne (e.injective.ne hne))
    (fun h ↦ hc (h ▸ Inseparable.rfl)) (Ne.symm hb)
    (fun h ↦ hc (h ▸ hab)) (fun h ↦ hc (h ▸ hab'))

end TopologyByExample.PointStabilizers
