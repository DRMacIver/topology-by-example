/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Recursion

/-!
# A weaker invariant for α₁

For α₁ we no longer want to rule out common almost unions of the original
rows. Retain only the heights, allowing a promise if after its addition
every nonempty open set of labels is still visited infinitely often,
modulo finitely many earlier promises. This is exactly the original
invariant on the promises replicated on every row. Choosing a trace above
the diagonal and projecting to heights gives an infinite trace for this
new problem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.BranchPromises.Heights

open PsiPartitions CardinalCharacteristics

/-- The height of a matrix point. -/
def height (p : ℕ) := (Nat.unpair p).2

/-- Replicate a set of heights on every row. -/
def copy (C : Set ℕ) := height ⁻¹' C

/-- The same Cantor label, now on the heights alone. -/
def tag (n : ℕ) := (FullTree.repr n).1

variable {I : Type} {P : I → Set ℕ} {C : Set ℕ}

/-- The invariant on promises on the heights. -/
def Available (P : I → Set ℕ) (C : Set ℕ) : Prop :=
  ∀ U, IsOpen U → U.Nonempty → ∀ J : Finset I,
    (tag ⁻¹' U \ (C ∪ block P J)).Infinite

private theorem row_eq (P : I → Set ℕ) (C : Set ℕ) (U : Set Bits) (J : Finset I) (m : ℕ) :
    residual (copy ∘ P) (copy C) U J m = Nat.pair m '' (tag ⁻¹' U \ (C ∪ block P J)) := by
  ext z
  constructor
  · rintro ⟨⟨⟨n, rfl⟩, h⟩, hn⟩
    exact ⟨n, by simpa [label, copy, height, tag, block] using And.intro h hn, rfl⟩
  rintro ⟨n, hn, rfl⟩
  simp only [residual, mem_sdiff, mem_inter_iff]
  exact ⟨⟨mem_range_self _, by simpa [label, tag] using hn.1⟩,
    by simpa [copy, height, block] using hn.2⟩

/-- The old invariant on replicated promises is exactly availability. -/
theorem available_iff : Available P C ↔ Rich (copy ∘ P) (copy C) := by
  constructor
  · intro h U ho hu J k
    refine ⟨k, le_rfl, ?_⟩
    rw [row_eq]
    have hi : Injective (Nat.pair k) := fun _ _ he ↦ (Nat.pair_eq_pair.mp he).2
    exact (h U ho hu J).image hi.injOn
  intro h U ho hu J
  obtain ⟨m, _, hm⟩ := h U ho hu J 0
  rw [row_eq] at hm
  exact .of_image _ hm

/-- Trace conditions on the heights. -/
structure Choice (P : I → Set ℕ) (v : I → Bits) (C : Set ℕ)
    (x : Bits) (A : Set ℕ) : Prop where
  /-- The limit label is new. -/
  fresh : x ∉ range v
  /-- Infinitely many heights are chosen. -/
  infinite : A.Infinite
  /-- Convergence of the labels along the trace. -/
  limit : ∀ U, IsOpen U → x ∈ U → (A \ tag ⁻¹' U).Finite
  /-- Orthogonality to the current promise. -/
  current : (C ∩ A).Finite
  /-- Orthogonality to all earlier promises. -/
  previous : ∀ i, (P i ∩ A).Finite

private theorem projected {v : I → Bits} {x : Bits} {A : Set ℕ}
    (h : NewTrace (copy ∘ P) v id (copy C) x A) :
    Choice P v C x (height '' A) := by
  have ho {S : Set ℕ} (hs : (copy S ∩ A).Finite) : (S ∩ height '' A).Finite := by
    refine (hs.image height).subset ?_
    rintro _ ⟨hz, p, hp, rfl⟩
    exact ⟨p, ⟨hz, hp⟩, rfl⟩
  refine ⟨h.fresh, ?_, ?_, ho h.current, fun i ↦ ho (h.previous i)⟩
  · intro hf
    obtain ⟨m, hm⟩ := hf.bddAbove
    refine h.infinite (((finite_Iio m).biUnion (t := fun i ↦ row i ∩ A)
      (fun i _ ↦ h.rows i)).subset fun p hp ↦ ?_)
    exact mem_iUnion₂.mpr ⟨(Nat.unpair p).1,
      lt_of_lt_of_le (h.below hp) (hm (mem_image_of_mem height hp)), ⟨_, Nat.pair_unpair p⟩, hp⟩
  intro U hoU hx
  refine ((h.limit _ hoU hx).image height).subset ?_
  rintro _ ⟨⟨p, hp, rfl⟩, hn⟩
  exact ⟨p, ⟨hp, hn⟩, rfl⟩

/-- A rejected promise can be met by a whole trace. -/
theorem choose_inside (hi : #I < pseudoIntersectionNumber) (hr : Available P C)
    (v : I → Bits) {T : Set ℕ} (hT : ¬Available P T) :
    ∃ x A, A ⊆ T ∧ Choice P v C x A := by
  obtain ⟨x, A, hA, ha⟩ := exists_new_trace hi (available_iff.mp hr) v id
    (T := copy T) (mt available_iff.mpr hT)
  exact ⟨x, _, image_subset_iff.mpr hA, projected ha⟩

/-- Without a target, any unused label is possible. -/
theorem choose_label (hi : #I < pseudoIntersectionNumber) (hr : Available P C)
    (v : I → Bits) (y : Bits) :
    ∃ x A, Choice P v C x A ∧ (y ∉ range v → x = y) := by
  obtain ⟨x, A, ha, hy⟩ := exists_trace_with_request hi (available_iff.mp hr) v id y
  exact ⟨x, _, projected ha, hy⟩

end TopologyByExample.Alpha.BranchPromises.Heights
