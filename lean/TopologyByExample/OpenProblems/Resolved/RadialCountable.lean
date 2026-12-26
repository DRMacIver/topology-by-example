/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.RadialBase
public import Mathlib.Topology.Homeomorph.Defs
import Mathlib.Data.Finsupp.Encodable

/-!
# Countable tests for a radial topology

Every countable set lies in an ordinarily closed countable coordinate
subspace. This suffices to recover ordinary convergence along a family
of one-coordinate changes after applying any homeomorphism.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.OpenProblems.Resolved.Radial

variable {I : Type} {X : Set (V I)}

/-- Points supported on the given set of coordinates. -/
def slab (X : Set (V I)) (D : Set I) : Set X := {x | ∀ j ∉ D, x.val j = 0}

theorem slab_countable {D : Set I} (hD : D.Countable) : (slab X D).Countable := by
  have := hD.to_subtype
  let f (x : slab X D) : D →₀ ZMod 2 :=
    Finsupp.comapDomain Subtype.val x.val.val Subtype.val_injective.injOn
  apply countable_coe_iff.mp
  refine Function.Injective.countable (f := f) ?_
  intro x y e
  refine Subtype.ext (Subtype.ext (Finsupp.ext fun j ↦ ?_))
  by_cases hj : j ∈ D
  · exact DFunLike.congr_fun e ⟨j, hj⟩
  exact (x.property j hj).trans (y.property j hj).symm

theorem slab_ordinary (D : Set I) : Ordinary (slab X D) := by
  intro x hx
  obtain ⟨j, hj⟩ := not_forall.mp hx
  obtain ⟨hj, hn⟩ := not_imp.mp hj
  exact ⟨{j}, fun y hy e ↦ hn ((e j (by simp)).trans (hy j hj))⟩

theorem Ordinary.inter {F G : Set X} (h : Ordinary F) (k : Ordinary G) :
    Ordinary (F ∩ G) := by
  intro x hx
  by_cases he : x ∈ F
  · obtain ⟨s, hs⟩ := k x fun hg ↦ hx ⟨he, hg⟩
    exact ⟨s, fun _ hy ↦ hs _ hy.2⟩
  obtain ⟨s, hs⟩ := h x he
  exact ⟨s, fun _ hy ↦ hs _ hy.1⟩

theorem supported {A : Set X} (hA : A.Countable) :
    ∃ D : Set I, D.Countable ∧ A ⊆ slab X D := by
  let D := ⋃ x ∈ A, (x.val.support : Set I)
  refine ⟨D, hA.biUnion (fun x _ ↦ x.val.support.countable_toSet), ?_⟩
  intro x hx j hj
  by_contra hn
  exact hj (mem_iUnion₂.mpr ⟨x, hx, Finsupp.mem_support_iff.mpr hn⟩)

theorem axis_apply (i : I) : axis i i = 1 := Finsupp.single_eq_same

theorem axis_away {i j : I} (h : j ≠ i) : axis i j = 0 := Finsupp.single_eq_of_ne h

theorem change_exists (full : ∀ x : V I, x ≠ 0 → x ∈ X) (y : X) :
    ∃ w : I → X, ∀ i ∉ y.val.support, (w i).val = y.val + axis i := by
  classical
  have h (i : I) (hi : i ∉ y.val.support) : y.val + axis i ∈ X := by
    apply full
    intro he
    have hi' : y.val i = 0 := not_ne_iff.mp (mt Finsupp.mem_support_iff.mpr hi)
    have := DFunLike.congr_fun he i
    simp [hi', axis_apply] at this
  exact ⟨fun i ↦ if hi : i ∉ y.val.support then ⟨_, h i hi⟩ else y,
    fun i hi ↦ by simp [hi]⟩

namespace Layout

variable (L : Layout I)

theorem finite_changes (e : @Homeomorph X X (L.topology X) (L.topology X))
    (y : X) (w : I → X) (hw : ∀ i ∉ y.val.support, (w i).val = y.val + axis i) (j : I) :
    {i | (e (w i)).val j ≠ (e y).val j}.Finite := by
  classical
  let _ := L.topology X
  by_contra hinf
  obtain ⟨A, ha, hc, hi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
  obtain ⟨D, hd, hs⟩ := supported (hc.image (fun i ↦ e (w i)))
  let G := {x : X | x.val j ≠ (e y).val j}
  have hg : Ordinary G := by
    intro x hx
    have he : x.val j = (e y).val j := not_ne_iff.mp hx
    exact ⟨{j}, fun z hz he' ↦ hz ((he' j (by simp)).symm.trans he)⟩
  have hF : IsClosed (slab X D ∩ G) := L.closed_iff.mpr (.inr
    ⟨(slab_ordinary D).inter hg, L.small_countable ((slab_countable hd).mono inter_subset_left)⟩)
  have hpre := L.closed_ordinary (L.closed_iff.mp (hF.preimage e.continuous))
  obtain ⟨s, ht⟩ := hpre y fun h ↦ h.2 rfl
  obtain ⟨i, hi', h⟩ := hi.exists_notMem_finset (s ∪ y.val.support)
  rw [Finset.mem_union, not_or] at h
  apply ht (w i) ⟨hs ⟨i, hi', rfl⟩, ha hi'⟩
  intro k hk
  rw [hw i h.2, Finsupp.add_apply, axis_away (show k ≠ i by rintro rfl; exact h.1 hk),
    add_zero]

end Layout

end TopologyByExample.OpenProblems.Resolved.Radial
