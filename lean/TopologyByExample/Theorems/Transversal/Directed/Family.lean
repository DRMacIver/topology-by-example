/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Directed.Joint
public import TopologyByExample.Theorems.Transversal.Product.Inducing
public import TopologyByExample.Theorems.Transversal.Groupwise.Reduction.Diagonal
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaJoins.Refinements
import all TopologyByExample.Spaces.LeafBundle013

/-!
# The two diagonal tests

One family of ideals gives an obstruction in a mixed product. Number
the points on each grid in the same way. The very same grid then gives
an obstruction at the constant zero tuple of a single power.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.DirectedIdeals

open Cardinal hiding univ
open CardinalCharacteristics

open TopologyByExample.Alpha.Matrix Reduction

namespace Bounds

variable {J : Set (Set ℕ)} (B : Bounds J) (P : Supply)

/-- Number the points of the grid. -/
abbrev back : ℕ → B.X P := Nat.pairEquiv.symm

/-- The topology induced by this numbering. -/
@[instance_reducible] def numbered : TopologicalSpace ℕ :=
  induced (B.back P) inferInstance

theorem embed :
    @IsEmbedding ℕ (B.X P) (B.numbered P) _ (B.back P) := by
  let := B.numbered P
  exact ⟨.induced _, Nat.pairEquiv.symm.injective⟩

theorem zero : B.back P 0 = B.apex P := by
  change Nat.pairEquiv.symm (Nat.pairEquiv (0, 0)) = (0, 0)
  exact Nat.pairEquiv.symm_apply_apply _

theorem numbered_iff (A : Set D) :
    @Converges ℕ (B.numbered P) 0 (Nat.pairEquiv '' A) ↔ Converges (B.apex P) A := by
  let := B.numbered P
  rw [← converges_image_iff (B.embed P) (B.zero P), image_image]
  have he : (B.back P ∘ Nat.pairEquiv) = (id : D → D) :=
    funext Nat.pairEquiv.symm_apply_apply
  change Converges (B.apex P) ((B.back P ∘ Nat.pairEquiv) '' A) ↔ _
  have hh : (B.back P ∘ Nat.pairEquiv) '' A = A :=
    (congrArg (fun f : D → D ↦ f '' A) he).trans (image_id A)
  exact iff_of_eq (congrArg (Converges (B.apex P)) hh)

theorem numbered_positive (hj : Good J) :
    let := B.numbered P
    UnrestrictedFullAt (0 : ℕ) ∧ Selects .three (0 : ℕ) ∧
      ∃ A, A.Infinite ∧ Converges (0 : ℕ) A := by
  let := B.numbered P
  have hu : UnrestrictedFullAt (B.back P 0) := (B.positive P hj).2.2.out _
  exact ⟨hu.of_inducing (B.embed P).isInducing,
    (B.three_at P hj).of_embedding (B.embed P) (B.zero P),
    _, (row_infinite 0).image Nat.pairEquiv.injective.injOn,
    (B.numbered_iff P _).mpr (B.rows P 0).2.2⟩

end Bounds

variable {I : Type} [Nonempty I] {J : I → Set (Set ℕ)}
    (B : ∀ i, Bounds (J i)) (P : Supply)
    (hj : ∀ i, Good (J i)) (hf : ∀ E, (∀ i, E ∈ J i) → E.Finite)

include hj hf

/-- In the mixed product both tests fail at the tuple of grid origins. -/
theorem mixed :
    let x (i) := (B i).apex P
    ¬FullAt x ∧ ¬PartialAt x := by
  let x (i) := (B i).apex P
  let e (i) : D → (B i).X P := id
  obtain ⟨j⟩ := ‹Nonempty I›
  refine obstruction B P (p := fun d i ↦ e i d) (fun _ _ h ↦ congrFun h j) ?_ hj hf
  intro A
  refine (converges_coordinates x (e := e) (fun _ ↦ injective_id) A).trans ?_
  apply forall_congr'
  intro i
  exact iff_of_eq (congrArg (Converges (x i)) (image_id A))

/-- The same two failures occur at a constant tuple in the branch sum. -/
theorem power (C : Branches I) :
    let := C.top (fun i ↦ (B i).numbered P) 0
    ¬FullAt (fun _ : I ↦ (0 : ℕ)) ∧ ¬PartialAt (fun _ : I ↦ (0 : ℕ)) := by
  let T (i) := (B i).numbered P
  let := C.top T 0
  obtain ⟨j⟩ := ‹Nonempty I›
  let e (d : D) (i) := C.code i (Nat.pairEquiv d)
  refine obstruction B P (p := e) (fun _ _ h ↦
    Nat.pairEquiv.injective (C.inj j (congrFun h j))) ?_ hj hf
  intro A
  have he : e '' A = (fun n i ↦ C.code i n) '' (Nat.pairEquiv '' A) := by
    rw [image_image]
  rw [he, C.diagonal_iff, jointConvergence_iInf 0 T]
  exact forall_congr' fun i ↦ (B i).numbered_iff P A

end TopologyByExample.Alpha.Transversal.DirectedIdeals
