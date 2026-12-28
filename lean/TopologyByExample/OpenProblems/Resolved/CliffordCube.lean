/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.IsolatedArrows
import TopologyByExample.OpenProblems.Resolved.Helpers.FreeBoolean
import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces

/-!
# A separable Clifford part in a compact inverse semigroup with uncountable cellularity

Partial identities are parametrised by two Cantor cubes. Any other
element fails to commute with the identity on the left points of all
pairs. Each forward arrow is isolated, as specifying this arrow in its
own coordinate forces all other coordinates to be empty.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology Cardinal TopologicalSpace
open TopologyByExample.OpenProblems.Opit2Ch57To70

namespace TopologyByExample.OpenProblems.Resolved.IsolatedArrows

private def bit : Bool × Bool → Piece
  | (false, false) => .none
  | (true, false) => .left
  | (false, true) => .right
  | (true, true) => .both

private theorem bit_id (p : Bool × Bool) : bit p * bit p = bit p := by
  rcases p with ⟨a, b⟩
  cases a <;> cases b <;> rfl

private theorem bit_exists (x : Piece) (hx : x * x = x) : ∃ p, bit p = x := by
  cases x with
  | none => exact ⟨(false, false), rfl⟩
  | both => exact ⟨(true, true), rfl⟩
  | left => exact ⟨(true, false), rfl⟩
  | right => exact ⟨(false, true), rfl⟩
  | flip => exact False.elim ((by decide : Piece.flip * .flip ≠ .flip) hx)
  | forward => exact False.elim ((by decide : Piece.forward * .forward ≠ .forward) hx)
  | backward => exact False.elim ((by decide : Piece.backward * .backward ≠ .backward) hx)

private abbrev Cube := (ℝ → Bool) × (ℝ → Bool)

private def diag (x : Cube) : S :=
  ⟨fun i => bit (x.1 i, x.2 i), fun _ _ _ => Or.inl (bit_id _)⟩

private def param (x : Cube) : ↥(maxCliffordSet S) := by
  refine ⟨diag x, fun e he => Subtype.ext (funext fun i => ?_)⟩
  exact Piece.idem_comm (bit (x.1 i, x.2 i)) (e.val i) (bit_id _)
    (congrFun (congrArg Subtype.val he) i)

private theorem sep : SeparableSpace ↥(maxCliffordSet S) := by
  have : SeparableSpace (ℝ → Bool) := CantorCubeContinuum.separableSpace
  have hc : Continuous param := by
    apply Continuous.subtype_mk
    apply Continuous.subtype_mk
    refine continuous_pi fun i => ?_
    exact (show Continuous bit from continuous_of_discreteTopology).comp
      (((continuous_apply i).comp continuous_fst).prodMk ((continuous_apply i).comp continuous_snd))
  have hp : Function.Surjective param := by
    intro x
    let e : S := ⟨fun _ => Piece.left, fun _ _ _ => Or.inl rfl⟩
    have he : e * e = e := Subtype.ext (funext fun _ => rfl)
    have hc : x.val * e = e * x.val := x.property e he
    choose p hp using fun i => bit_exists (x.val.val i)
      (Piece.of_comm_left _ (congrFun (congrArg Subtype.val hc) i))
    exact ⟨(fun i => (p i).1, fun i => (p i).2), Subtype.ext (Subtype.ext (funext hp))⟩
  exact hp.denseRange.separableSpace hc

private noncomputable def arrow (i : ℝ) : S := by
  classical
  refine ⟨fun j => if j = i then Piece.forward else Piece.none, ?_⟩
  intro j k h
  by_cases he : j = i
  · right
    exact ite_eq_right (show k ≠ i by rwa [← he])
  · left
    simpa only [ite_eq_right he] using (show Piece.none * .none = .none from rfl)

private theorem value (i : ℝ) : (arrow i).val i = Piece.forward := by simp [arrow]

private theorem isolated (i : ℝ) : IsOpen ({arrow i} : Set S) := by
  have h : ({arrow i} : Set S) = {x : S | x.val i = Piece.forward} := by
    ext x
    constructor
    · rintro rfl
      exact value _
    intro hx
    apply Subtype.ext
    funext j
    by_cases he : j = i
    · subst j
      exact (show x.val i = Piece.forward from hx).trans (value i).symm
    have hne : x.val i * x.val i ≠ x.val i := by
      rw [show x.val i = Piece.forward from hx]
      decide
    exact ((x.property i j he).resolve_left hne).trans (ite_eq_right he).symm
  rw [h]
  have hcont : Continuous (fun x : S => x.val i) :=
    (continuous_apply i).comp continuous_subtypeVal
  exact (isOpen_discrete {Piece.forward}).preimage hcont

private theorem large : ¬ topCellularity S ≤ ℵ₀ := by
  let U (i : ℝ) : Set S := {arrow i}
  have hi : Function.Injective U := by
    intro i j h
    have he : arrow i = arrow j := Set.singleton_injective h
    by_contra hne
    have h' : (arrow j).val i = Piece.none := ite_eq_right hne
    rw [← he, value i] at h'
    contradiction
  have ho : ∀ A ∈ range U, IsOpen A ∧ A.Nonempty := by
    rintro _ ⟨i, rfl⟩
    exact ⟨isolated i, singleton_nonempty _⟩
  have hd : (range U).PairwiseDisjoint id := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    exact Set.disjoint_singleton.mpr fun he => hne (congrArg singleton he)
  have hle : #(range U) ≤ topCellularity S := by
    refine le_csSup ⟨#(Set S), ?_⟩ ⟨range U, ho, hd, rfl⟩
    rintro _ ⟨T, _, _, rfl⟩
    exact mk_set_le T
  rw [mk_range_eq U hi, mk_real] at hle
  exact fun h => aleph0_lt_continuum.not_ge (hle.trans h)

/-- TBE-OP-4178. A separable Clifford part cannot ensure countable cellularity. -/
public theorem op4178 : ¬ LvivCompactInverseSemigroupCccFromClifford := by
  have := sep
  exact fun h => large (h S compactInverse (topCellularity_le_aleph0_of_separableSpace _))

/-- TBE-OP-4179. The same example also refutes transfer of separability. -/
public theorem op4179 : ¬ LvivCompactInverseSemigroupSeparableFromClifford := by
  intro h
  have := h S compactInverse sep
  exact large (topCellularity_le_aleph0_of_separableSpace S)

end TopologyByExample.OpenProblems.Resolved.IsolatedArrows
