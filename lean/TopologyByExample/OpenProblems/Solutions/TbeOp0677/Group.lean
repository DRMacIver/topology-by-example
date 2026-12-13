/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0838.Patterns
public import TopologyByExample.OpenProblems.Solutions.TbeOp0434.Tightness
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Algebra.Group.Subgroup
public import TopologyByExample.Theorems.OmegaBounded
import Mathlib.Analysis.Real.Cardinality

/-!
# An ω-bounded Boolean group from a matrix

Encode each entry above the diagonal as a nonzero pair of bits. The two bit rows
at each index are elements of the group. In general an element is obtained by
applying an additive functional to every column. We require the functional to
depend on a countable set of rows, but it need not be continuous. The elements
with a given countable support form a compact set.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section
open Set Cardinal Topology
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0677
open TbeOp0838

/-- Each entry of the matrix is a pair of bits. -/
abbrev Pair := ZMod 2 × ZMod 2

/-- The three possible entries above the diagonal. -/
abbrev Color := {z : Pair // z ≠ 0}

/-- The interval admits a surjection onto the three colors. -/
theorem exists_decode : ∃ q : unitInterval → Color, Function.Surjective q := by
  have : Nonempty Color := ⟨⟨(1, 0), by decide⟩⟩
  obtain ⟨e⟩ : Nonempty (Color ↪ unitInterval) :=
    (Cardinal.le_def _ _).mp (mk_le_aleph0.trans (aleph0_lt_continuum.le.trans_eq
      mk_unitInterval.symm))
  exact ⟨_, (Function.leftInverse_invFun e.injective).surjective⟩

/-- Decode the interval values of the pattern theorem into nonzero pairs. -/
def decode : unitInterval → Color := exists_decode.choose

/-- Each nonzero pair is represented by an interval value. -/
theorem decode_surjective : Function.Surjective decode := exists_decode.choose_spec

variable (c : Index → Index → unitInterval)

/-- Below and on the diagonal, both bits vanish. -/
def column (β α : Index) : Pair := if α < β then decode (c α β) else 0

/-- The elements represented by additive functionals depending only on rows in `S`. -/
def piece (S : Set Index) : Set (Index → ZMod 2) :=
  {x | ∃ f : (Index → Pair) →+ ZMod 2,
    (∀ u v, EqOn u v S → f u = f v) ∧ ∀ β, x β = f (column c β)}

/-- Enlarging a support preserves every represented group element. -/
theorem piece_mono {R S : Set Index} (h : R ⊆ S) : piece c R ⊆ piece c S := by
  rintro x ⟨f, hf, he⟩
  exact ⟨f, fun u v huv ↦ hf u v (huv.mono h), he⟩

/-- The defining equations on functionals are closed in the topology of pointwise
convergence. Evaluating at the columns preserves compactness. -/
theorem compact_piece (S : Set Index) : IsCompact (piece c S) := by
  let F : Set ((Index → Pair) → ZMod 2) :=
    {f | (∀ u v, f (u + v) = f u + f v) ∧ (∀ u v, EqOn u v S → f u = f v)}
  have hF : IsClosed F := by
    have eval (u : Index → Pair) : Continuous fun f : (Index → Pair) → ZMod 2 ↦ f u :=
      continuous_apply u
    simp only [F, ofPred_and, ofPred_forall]
    refine IsClosed.inter ?_ ?_
    · exact (isClosed_iInter fun u ↦ isClosed_iInter fun v ↦
        isClosed_eq (eval _) ((eval u).add (eval v)))
    · exact (isClosed_iInter fun u ↦ isClosed_iInter fun v ↦ isClosed_iInter fun _ ↦
        isClosed_eq (eval u) (eval v))
  let ev := fun f : (Index → Pair) → ZMod 2 ↦ fun β ↦ f (column c β)
  have he : piece c S = ev '' F := by
    ext x
    constructor
    · rintro ⟨f, hf, hx⟩
      exact ⟨f, ⟨map_add f, hf⟩, (funext hx).symm⟩
    · rintro ⟨f, ⟨ha, hf⟩, rfl⟩
      exact ⟨AddMonoidHom.mk' f ha, hf, fun _ ↦ rfl⟩
  rw [he]
  exact hF.isCompact.image (continuous_pi fun _ ↦ continuous_apply _)

/-- The union of the compact pieces over countable supports. -/
def subgroup : AddSubgroup (Index → ZMod 2) where
  carrier := {x | ∃ S : Set Index, S.Countable ∧ x ∈ piece c S}
  zero_mem' := ⟨∅, countable_empty, 0, fun _ _ _ ↦ rfl, fun _ ↦ rfl⟩
  neg_mem' := by
    rintro x ⟨S, hs, f, hf, hx⟩
    exact ⟨S, hs, -f, fun u v h ↦ congrArg Neg.neg (hf u v h),
      fun β ↦ congrArg Neg.neg (hx β)⟩
  add_mem' := by
    rintro x y ⟨S, hs, f, hf, hx⟩ ⟨T, ht, g, hg, hy⟩
    refine ⟨S ∪ T, hs.union ht, f + g, fun u v huv ↦ ?_, fun β ↦ congrArg₂ (· + ·) (hx β) (hy β)⟩
    exact congrArg₂ (· + ·) (hf u v (huv.mono subset_union_left))
      (hg u v (huv.mono subset_union_right))

/-- The Boolean group with its subspace topology. -/
abbrev G := ↥(subgroup c)

/-- Every countable set lies in a compact piece. -/
theorem omegaBounded (A : Set (G c)) (hA : A.Countable) : IsCompact (closure A) := by
  have := hA.to_subtype
  choose S hs hx using fun x : A ↦
    (show ∃ S : Set Index, S.Countable ∧ x.val.val ∈ piece c S from x.val.property)
  let T := ⋃ x : A, S x
  have ht : T.Countable := countable_iUnion hs
  let C : Set (G c) := Subtype.val ⁻¹' piece c T
  have hc : IsCompact C := by
    apply IsEmbedding.subtypeVal.isCompact_iff.mpr
    have he : Subtype.val '' C = piece c T := by
      refine Subset.antisymm (image_preimage_subset _ _) ?_
      exact fun x h ↦ ⟨⟨x, T, ht, h⟩, h, rfl⟩
    rw [he]
    exact compact_piece c T
  have ha : A ⊆ C := fun x h ↦ piece_mono c (subset_iUnion S ⟨x, h⟩) (hx ⟨x, h⟩)
  exact hc.of_isClosed_subset isClosed_closure (closure_minimal ha hc.isClosed)

/-- Countable compactness follows from the compactness of countable closures. -/
theorem countablyCompact : CountablyCompactSpace (G c) :=
  countablyCompactSpace_of_omegaBounded (omegaBounded c)

/-- Every neighbourhood contains all group elements agreeing with its centre
on a suitable finite set of coordinates. -/
theorem finite_test {U : Set (G c)} (hu : IsOpen U) {x : G c} (hx : x ∈ U) :
    ∃ F : Finset Index, ∀ y : G c, EqOn y.val x.val F → y ∈ U := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hu
  obtain ⟨F, u, h, hf⟩ := isOpen_pi_iff.mp hv x.val hx
  refine ⟨F, fun y hy ↦ hf ?_⟩
  intro j hj
  rw [hy hj]
  exact (h j hj).2

end TopologyByExample.OpenProblems.Solutions.TbeOp0677
