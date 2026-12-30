/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Independence.PuncturedExtent
public import TopologyByExample.Theorems.Independence.TaggedDynamics
public import TopologyByExample.Theorems.CantorCopies

/-!
# Cardinalities of tagged spaces and their homeomorphism groups

Fixing the first tag of one vertex leaves a whole Cantor set.
Finite supports are dense and their images determine each
homeomorphism. Independent changes of rows give the matching
lower bound on the size of the group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CorsonCcc

namespace Punctured

variable {E : Type} {C : Set (Finset E)}

/-- Every punctured space on infinitely many vertices has a dense set
of size at most the number of vertices, consisting of finite supports. -/
theorem finite_dense [Infinite E] : ∃ D : Set (Space C), Dense D ∧ #D ≤ #E := by
  classical
  let D := {x : Space C | {i | bits x i = true}.Finite}
  refine ⟨D, dense_iff_inter_open.mpr ?_, ?_⟩
  · rintro U hu ⟨x, hx⟩
    obtain ⟨I, hI⟩ := cylinder hu hx
    obtain ⟨i, hi⟩ := x.property
    let F := insert i I
    let f (j : E) := if j ∈ F then bits x j else false
    have hf (j) : f j = true → j ∈ F ∧ bits x j = true := by simp [f]
    obtain ⟨y, hy⟩ := restrict_bits (x := x) f (fun j hj ↦ (hf j hj).2)
      ⟨i, by simp [f, F, bits, hi]⟩
    refine ⟨y, hI y (fun j hj ↦ ?_), F.finite_toSet.subset ?_⟩
    · rw [hy, show f j = _ from ite_eq_left (Finset.mem_insert_of_mem hj : j ∈ F)]
    exact fun j hj ↦ (hf j (hy ▸ hj)).1
  let f (x : D) := (show {i | bits x.val i = true}.Finite from x.property).toFinset
  have hi : Injective f := by
    intro x y he
    refine Subtype.ext (Subtype.ext (Subtype.ext (funext fun j ↦ Bool.eq_iff_iff.mpr ?_)))
    simpa only [f, Set.Finite.mem_toFinset, mem_ofPred_eq] using
      (show j ∈ f x ↔ j ∈ f y from he ▸ Iff.rfl)
  exact (mk_le_of_injective hi).trans_eq (mk_finset_of_infinite E)

/-- Finite supports determine homeomorphisms by continuity. -/
theorem homeomorphisms_le [Infinite E] : #(Space C ≃ₜ Space C) ≤ 2 ^ #E := by
  obtain ⟨D, hd, hD⟩ := finite_dense (C := C)
  let f (e : Space C ≃ₜ Space C) (p : D × E) := bits (e p.1) p.2
  have hi : Injective f := by
    intro e g he
    apply Homeomorph.ext
    exact hd.induction (P := fun x ↦ e x = g x) (fun x hx ↦
      Subtype.ext (Subtype.ext (funext fun i ↦ congrFun he (⟨x, hx⟩, i))))
      (isClosed_eq e.continuous g.continuous)
  refine (mk_le_of_injective hi).trans ?_
  rw [mk_arrow, lift_id, lift_id, mk_prod, lift_id, lift_id, mk_bool]
  exact power_le_power_left two_ne_zero
    ((mul_le_mul' hD le_rfl).trans_eq (Cardinal.mul_eq_self (aleph0_le_mk E)))

variable [DecidableEq E] (h : IsCccComplex C)

include h in
/-- Keeping tag zero at a single vertex and varying the remaining tags
gives a copy of the Cantor set. -/
theorem contains_cantor [Nonempty E] : ContainsCantorSet (Space (copies C)) := by
  obtain ⟨i⟩ := ‹Nonempty E›
  let f (z : ℕ → Bool) (p : E × ℕ) := if p.1 = i then Nat.casesOn p.2 true z else false
  have hf (z) : f z ∈ cccComplexCarrier (copies C) := by
    intro T ht
    refine h.hereditary (h.singleton_mem i) ?_
    intro j hj
    obtain ⟨p, hp, rfl⟩ := Finset.mem_image.mp hj
    by_contra hn
    have he : p.1 ≠ i := fun he ↦ hn (Finset.mem_singleton.mpr he)
    simpa [f, he] using ht p hp
  let g (z : ℕ → Bool) : Space (copies C) := ⟨⟨f z, hf z⟩, (i, 0), by simp [f]⟩
  have hc : Continuous g := by
    refine continuous_induced_rng.mpr (continuous_induced_rng.mpr (continuous_pi fun p ↦ ?_))
    change Continuous fun z ↦ f z p
    by_cases he : p.1 = i
    · simp only [f, he, ite_true]
      cases p.2 with
      | zero => exact continuous_const
      | succ n => exact continuous_apply n
    simpa only [f, ite_eq_right he] using
      (continuous_const (y := false) : Continuous fun _ : ℕ → Bool ↦ false)
  have hi : Injective g := by
    intro u v he
    funext n
    have hs : f u (i, n + 1) = f v (i, n + 1) := congrArg (fun x ↦ bits x (i, n + 1)) he
    simpa [f] using hs
  exact ⟨g, (hc.isClosedEmbedding hi).isEmbedding⟩

include h in
/-- The group of homeomorphisms has the maximal size allowed by the
number of vertices, already witnessed by the row transformations. -/
theorem homeomorphisms [Infinite E] :
    #(Space (copies C) ≃ₜ Space (copies C)) = 2 ^ #E := by
  refine le_antisymm (homeomorphisms_le.trans_eq ?_) ?_
  · rw [mk_prod, lift_id, lift_id, mk_nat, mk_mul_aleph0_eq]
  simpa only [mk_arrow, lift_id, mk_bool] using mk_le_of_injective (injective_dynamics h)

end Punctured

end TopologyByExample.Independence
