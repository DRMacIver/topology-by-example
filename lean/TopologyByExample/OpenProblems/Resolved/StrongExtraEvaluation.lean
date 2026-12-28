/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.StrongExtraColumns

/-!
# Rows as points of a Cantor cube

A rich matrix gives a subspace with uncountable intersection with each
nonempty open set in the cube. The original columns separate the rows.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology
open Cardinal hiding univ

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.StrongExtra

variable {A : Set (Set Row)}

/-- Regard a row as a binary function on the set of columns. -/
def point (A : Set (Set Row)) (x : Row) (c : A) : Bool := bit c.val x

/-- The original columns recover the members of the finite set. -/
theorem point_injective (hc : range col ⊆ A) : Function.Injective (point A) := by
  intro x y h
  ext i
  have he := congrFun h ⟨col i, hc (mem_range_self i)⟩
  unfold point bit at he
  rw [decide_eq_decide] at he
  exact he

/-- Every nonempty open set contains a row avoiding any countable list. -/
theorem hit (ha : Rich A) {U : Set (A → Bool)} (ho : IsOpen U) (hu : U.Nonempty)
    (T : Set Row) (ht : T.Countable) : ∃ x ∉ T, point A x ∈ U := by
  classical
  obtain ⟨y, hy⟩ := hu
  obtain ⟨F, u, hf, hsub⟩ := isOpen_pi_iff.mp ho y hy
  let b (c : Set Row) := if h : c ∈ A then y ⟨c, h⟩ else false
  have hF : (↑(F.image Subtype.val) : Set (Set Row)) ⊆ A := by
    intro c hc
    obtain ⟨a, _, rfl⟩ := Finset.mem_image.mp hc
    exact a.property
  obtain ⟨x, hx, h⟩ := ha _ hF b T ht
  refine ⟨x, hx, hsub fun a ha' => ?_⟩
  have he : point A x a = y a := by
    simpa only [point, b, dite_eq_left a.property] using
      h a.val (Finset.mem_image_of_mem Subtype.val ha')
  rw [he]
  exact (hf a ha').2

/-- The open set specifying a finite pattern in the matrix. -/
def cylinder (A : Set (Set Row)) (s : Finset (Set Row)) (b : Set Row → Bool) :
    Set (A → Bool) := ⋂ a ∈ (Subtype.val ⁻¹' (s : Set (Set Row)) : Set A),
      {y | y a = b a.val}

/-- A cylinder prescribes finitely many clopen conditions. -/
theorem cylinder_open (s : Finset (Set Row)) (b : Set Row → Bool) :
    IsOpen (cylinder A s b) := by
  exact (s.finite_toSet.preimage (Subtype.val_injective (p := (· ∈ A))).injOn).isOpen_biInter
    fun a _ => by
      change IsOpen ((fun y : A → Bool => y a) ⁻¹' {b a.val})
      exact (isOpen_discrete _).preimage (continuous_apply a)

/-- Reading a cylinder on the row set returns exactly the requested bits. -/
theorem mem_cylinder {s : Finset (Set Row)} (hs : (s : Set (Set Row)) ⊆ A)
    {b : Set Row → Bool} {x : Row} :
    point A x ∈ cylinder A s b ↔ ∀ c ∈ s, bit c x = b c := by
  simp only [cylinder, mem_iInter, mem_preimage, Finset.mem_coe, mem_ofPred_eq]
  exact ⟨fun h c hc => h ⟨c, hs hc⟩ hc, fun h a ha => h a.val ha⟩

end TopologyByExample.OpenProblems.Resolved.StrongExtra
