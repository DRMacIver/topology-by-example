/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

/-!
# Topology on a finite wedge

The three copies embed as coordinate axes in a finite power. Compactness shows
that a set is open precisely when all three inverse images are open.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section
noncomputable section
open Set Function Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge

variable {X : Type} (p : X)

/-- The space of three copies of a pointed space joined at their base points. -/
def Space := Nodes p

/-- The embedding coordinates on the finite wedge. -/
def coords : Space p → Fin 3 → X
  | none, _ => p
  | some (j, a), i => if i = j then a.val else p

theorem coords_put (i j : Fin 3) (x : X) :
    coords p (put p i x) j = if j = i then x else p := by
  classical
  by_cases h : x = p <;> simp [put, coords, h]

theorem coords_injective : Injective (coords p) := by
  intro u v h
  obtain ⟨i, a, rfl⟩ := exists_put (p := p) u
  obtain ⟨j, b, rfl⟩ := exists_put (p := p) v
  apply put_eq.mpr
  have hi := congrFun h i
  have hj := congrFun h j
  by_cases hij : i = j
  · subst j
    exact ⟨by simpa [coords_put] using hi, Or.inl rfl⟩
  · have ha : a = p := by simpa [coords_put, hij] using hi
    have hb : p = b := by simpa [coords_put, Ne.symm hij] using hj
    exact ⟨ha.trans hb, Or.inr ha⟩

variable [TopologicalSpace X]

instance : TopologicalSpace (Space p) := TopologicalSpace.induced (coords p) inferInstance

theorem coords_embedding : IsEmbedding (coords p) := (coords_injective p).isEmbedding_induced

instance [T2Space X] : T2Space (Space p) := (coords_embedding p).t2Space

instance [MetrizableSpace X] : MetrizableSpace (Space p) := (coords_embedding p).metrizableSpace

/-- Inclusion of one branch in the finite wedge. -/
def branch (i : Fin 3) (x : X) : Space p := put p i x

theorem continuous_put (i : Fin 3) : Continuous (branch p i) := by
  apply (coords_embedding p).continuous_iff.mpr
  apply continuous_pi
  intro j
  change Continuous (fun x => coords p (put p i x) j)
  by_cases h : j = i
  · simp only [coords_put, ite_eq_left h]
    fun_prop
  · simp only [coords_put, ite_eq_right h]
    fun_prop

/-- Parameterization of the wedge by its three branches. -/
def branchMap (q : Fin 3 × X) : Space p := put p q.1 q.2

theorem continuous_branchMap : Continuous (branchMap p) :=
  continuous_prod_of_discrete_left.mpr (continuous_put p)

omit [TopologicalSpace X] in
theorem surjective_branchMap : Surjective (branchMap p) := by
  intro z
  obtain ⟨i, a, ha⟩ := exists_put (p := p) z
  exact ⟨(i, a), ha⟩

instance [CompactSpace X] : CompactSpace (Space p) :=
  (surjective_branchMap p).compactSpace (continuous_branchMap p)

instance [Nontrivial X] : Nontrivial (Space p) :=
  Function.Injective.nontrivial (f := fun x : X => (put p 0 x : Space p))
    (fun _ _ h => (put_eq.mp h).1)

theorem quotient_branchMap [CompactSpace X] [T2Space X] : IsQuotientMap (branchMap p) :=
  IsQuotientMap.of_surjective_continuous (surjective_branchMap p) (continuous_branchMap p)

theorem isOpen_wedge_iff [CompactSpace X] [T2Space X] (S : Set (Space p)) :
    IsOpen S ↔ ∀ i, IsOpen ((fun x => (put p i x : Space p)) ⁻¹' S) := by
  constructor
  · exact fun h i => h.preimage (continuous_put p i)
  · intro h
    rw [← (quotient_branchMap p).isOpen_preimage]
    have heq : branchMap p ⁻¹' S =
        ⋃ i : Fin 3, ({i} : Set (Fin 3)) ×ˢ ((fun x => (put p i x : Space p)) ⁻¹' S) := by
      ext q
      simp [branchMap]; rfl
    rw [heq]
    exact isOpen_iUnion fun i => (isOpen_discrete _).prod (h i)

end TopologyByExample.OpenProblems.Solutions.TbeOp4041.Wedge
