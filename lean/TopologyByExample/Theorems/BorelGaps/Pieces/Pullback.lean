/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Separation.Ideals
public import Mathlib.Logic.Equiv.Set

/-!
# Restriction and sums over fibers

Images along injections describe a restriction followed by a change
of labels. If membership can be tested separately on each fiber of
a countable partition, this gives a direct sum after reindexing.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function

namespace TopologyByExample.Alpha.Transversal.Separation

variable {X Y : Type} {J : Set (Set X)} {f : Y → X}

/-- Pull a family back by testing the image of each set. -/
def traceAlong (f : Y → X) (J : Set (Set X)) : Set (Set Y) :=
  {A | f '' A ∈ J}

/-- On bipolar families restriction along an injection commutes with orthogonals. -/
theorem orth_traceAlong (hj : Bipolar J) (hf : Injective f) :
    orth (traceAlong f J) = traceAlong f (orth J) := by
  ext B
  constructor
  · intro hb A ha
    have ht : f ⁻¹' A ∈ traceAlong f J := hj.lower ha (image_preimage_subset _ _)
    have he := (hb _ ht).image f
    rwa [image_inter_preimage] at he
  intro hb A ha
  apply (finite_image_iff hf.injOn).mp
  rw [image_inter hf]
  exact hb _ ha

/-- Either side of a mutually orthogonal pair is bipolar. -/
theorem bipolar_of_mutual {I : Bool → Set (Set X)} (ho : ∀ i, orth (I i) = I (!i)) (i) :
    Bipolar (I i) := by
  unfold Bipolar
  rw [ho, ho, Bool.not_not]

/-- On a restriction, generation of one side implies generation of both. -/
theorem generated_traceAlong_pair {I : Bool → Set (Set X)}
    (ho : ∀ i, orth (I i) = I (!i)) (hf : Injective f) {i : Bool}
    (hg : Generated (traceAlong f (I i))) (j : Bool) :
    Generated (traceAlong f (I j)) := by
  have hd := hg.dual
  rw [orth_traceAlong (bipolar_of_mutual ho i) hf, ho] at hd
  cases i <;> cases j
  · exact hg
  · exact hd
  · exact hd
  exact hg

/-- A countable free summand belongs to the generated class. -/
theorem generated_univ (X : Type) [Countable X] : Generated (univ : Set (Set X)) := by
  rw [← orth_fin X]
  exact (Generated.fin X).dual

/-- Fiberwise membership and generation on each fiber suffice for generation. -/
theorem generated_of_fibers {ι : Type} [Countable ι] (g : X → ι)
    (hg : ∀ i, Generated (traceAlong (Subtype.val : {x // g x = i} → X) J))
    (ht : ∀ A : Set X, A ∈ J ↔ ∀ i, A ∩ g ⁻¹' {i} ∈ J) :
    Generated J := by
  let v (i : ι) : {x // g x = i} → X := Subtype.val
  let c (i : ι) (z : {x // g x = i}) : (Σ j, {x // g x = j}) := ⟨i, z⟩
  let K (i) := traceAlong (Subtype.val : {x // g x = i} → X) J
  let e := Equiv.sigmaFiberEquiv g
  have he : transport e.symm (directSum K) = J := by
    ext A
    change e.symm '' A ∈ directSum K ↔ A ∈ J
    rw [e.image_symm_eq_preimage, ht]
    change (∀ i, v i '' (c i ⁻¹' (e ⁻¹' A)) ∈ J) ↔ _
    apply forall_congr'
    intro i
    have eq : v i '' (c i ⁻¹' (e ⁻¹' A)) = A ∩ g ⁻¹' {i} := by
      ext x
      constructor
      · rintro ⟨y, hy, rfl⟩
        exact ⟨hy, y.property⟩
      exact fun h ↦ ⟨⟨x, h.2⟩, h.1, rfl⟩
    rw [eq]
  rw [← he]
  exact (Generated.sum hg).iso _

end TopologyByExample.Alpha.Transversal.Separation
