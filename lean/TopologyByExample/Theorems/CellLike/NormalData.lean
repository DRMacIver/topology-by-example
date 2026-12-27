/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.FilteredEq

/-!
# Coordinates of normalized cochains

A homogeneous normalized cochain is an arbitrary function on the
nondegenerate simplices of its degree. We keep these cochains in the
ambient complex, remembering degree and normalization together.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

variable {X Y : SSet.{0}} {p q : ℕ} {a b : Co X}

/-- A normalized cochain of a specified degree. -/
structure Normal (p : ℕ) (a : Co X) : Prop where
  pure : Pure p a
  nrm : Nrm a

namespace Normal

theorem zero (p : ℕ) : Normal p (0 : Co X) :=
  ⟨fun _ _ ↦ rfl, fun _ _ ↦ rfl⟩

theorem add (h : Normal p a) (g : Normal p b) : Normal p (a + b) :=
  ⟨h.pure.add g.pure, h.nrm.add g.nrm⟩

theorem smul (h : Normal p a) (r : F) : Normal p (r • a) := by
  rcases F_cases r with e | e
  · rw [e, zero_smul]
    exact zero _
  · rw [e, one_smul]
    exact h

theorem diff (h : Normal p a) : Normal (p + 1) (d a) := ⟨h.pure.d, h.nrm.d⟩

theorem cup (h : Normal p a) (g : Normal q b) : Normal (p + q) (CellLike.cup a b) :=
  ⟨h.pure.on_cup g.pure, h.nrm.on_cup g.nrm⟩

theorem pull (h : Normal p a) (f : Y ⟶ X) : Normal p (CellLike.pull f a) :=
  ⟨h.pure.pull f, h.nrm.pull f⟩

theorem sum {ι : Type*} {s : Finset ι} {t : ι → Co X}
    (h : ∀ i ∈ s, Normal p (t i)) : Normal p (∑ i ∈ s, t i) := by
  classical
  induction s using Finset.induction_on with
  | empty => rw [Finset.sum_empty]; exact zero _
  | @insert i s hi ih =>
    rw [Finset.sum_insert hi]
    exact (h _ (Finset.mem_insert_self _ _)).add (ih fun j hj ↦ h _ (Finset.mem_insert_of_mem hj))

theorem ext (ha : Normal p a) (hb : Normal p b)
    (h : ∀ x : X.nonDegenerate p, a (.mk x.val) = b (.mk x.val)) : a = b := by
  funext z
  obtain ⟨n, x, rfl⟩ := z.mk_surjective
  by_cases hm : n = p
  · subst n
    by_cases hx : x ∈ X.degenerate p
    · rw [ha.nrm _ hx, hb.nrm _ hx]
    · exact h ⟨x, hx⟩
  · rw [ha.pure _ hm, hb.pure _ hm]

theorem from_class {x : H X} (hx : Pure p x.val) : Normal p x.val := ⟨hx, x.normal⟩

theorem one (X : SSet.{0}) : Normal 0 (unitCo X) := ⟨pure_part _ _, nrm_unitCo _⟩

theorem primitive {p : ℕ} (h : Normal (p + 1) a) (hd : d a = 0) (hz : cl a = 0) :
    ∃ b, Normal p b ∧ d b = a := by
  obtain ⟨b, he⟩ := (cl_eq_zero_iff hd).mp hz
  refine ⟨normCo (part p b), ⟨(pure_part _ _).on_normCo, nrm_normCo _⟩, ?_⟩
  rw [d_normCo, ← part_d, ← he, h.pure.part_eq, h.nrm.normCo_eq]

theorem degree_zero_exact (h : Normal 0 a) (hd : d a = 0) (hz : cl a = 0) : a = 0 := by
  obtain ⟨b, he⟩ := (cl_eq_zero_iff hd).mp hz
  rw [← h.pure.part_eq, he, part_zero_d]

end Normal

/-- Extend arbitrarily specified values on the nondegenerate p-simplices by zero. -/
def ndCo (v : X.nonDegenerate p → F) : Co X :=
  Function.extend (fun t : X.nonDegenerate p ↦ SSet.S.mk t.val) v 0

theorem ndCo_apply (v : X.nonDegenerate p → F) (t : X.nonDegenerate p) :
    ndCo v (.mk t.val) = v t := by
  have hi : Injective (fun t : X.nonDegenerate p ↦ SSet.S.mk t.val) :=
    fun _ _ h ↦ Subtype.ext ((SSet.S.ext_iff _ _).mp h)
  exact hi.extend_apply v 0 t

theorem normal_ndCo (v : X.nonDegenerate p → F) : Normal p (ndCo v) := by
  constructor
  · intro t ht
    apply Function.extend_apply'
    rintro ⟨x, rfl⟩
    exact ht rfl
  · intro t ht
    apply Function.extend_apply'
    rintro ⟨x, rfl⟩
    exact x.property ht

end TopologyByExample.CellLike
