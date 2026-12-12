/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Presentation.Cover
public import TopologyByExample.OpenProblems.Solutions.Presentation.Walk
public import TopologyByExample.OpenProblems.Solutions.Presentation.Petals

/-!
# Numbering lifts of paths in the figure eight

Use the permutations (01)(23) and (124) on five labels. An edge lifts
to five paths whose endpoints agree with its permutation. A second real
coordinate keeps their interiors apart, even when the endpoints cross.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.Presentation


open Bouquet Function

namespace Five

/-- The common basepoint of the two circles. -/
abbrev o : Bouquet Bool := center

/-- Monodromy of the labelled petal. -/
def stepPerm : Bool → Equiv.Perm (Fin 5)
  | false => Equiv.swap 0 1 * Equiv.swap 2 3
  | true => Equiv.swap 1 2 * Equiv.swap 2 4

/-- The five positions at the common vertex. -/
def pos (i : Fin 5) : ℝ × ℝ := (i.val, 0)

private theorem pos_inj : Injective pos := by
  intro i j h
  exact Fin.ext (Nat.cast_injective (R := ℝ) (congrArg Prod.fst h))

/-- Continuously labelled positions along a petal. -/
def edge (j : Bool) (t : I) (i : Fin 5) : ℝ × ℝ :=
  ((1 - t.val) * i.val + t.val * (stepPerm j i).val, t.val * (1 - t.val) * i.val)

@[simp] theorem edge_zero (j : Bool) (i : Fin 5) : edge j 0 i = pos i := by
  simp [edge, pos]

@[simp] theorem edge_one (j : Bool) (i : Fin 5) : edge j 1 i = pos (stepPerm j i) := by
  simp [edge, pos]

theorem edge_continuous (j : Bool) (i : Fin 5) : Continuous fun t ↦ edge j t i := by
  unfold edge
  fun_prop

theorem edge_injective (j : Bool) (t : I) : Injective (edge j t) := by
  intro i k h
  by_cases ht : t = 0
  · subst t
    simp only [edge_zero] at h
    exact pos_inj h
  by_cases ht' : t = 1
  · subst t
    simp only [edge_one] at h
    exact (stepPerm j).injective (pos_inj h)
  have hn : t.val * (1 - t.val) ≠ 0 :=
    mul_ne_zero (fun e ↦ ht (Subtype.ext e))
      (sub_ne_zero.mpr fun e ↦ ht' (Subtype.ext e.symm))
  exact Fin.ext (Nat.cast_injective (R := ℝ) (mul_left_cancel₀ hn (congrArg Prod.snd h)))

/-- The unordered configuration of the graph covering. -/
def points : Bouquet Bool → Set (ℝ × ℝ)
  | Bouquet.center => range pos
  | pt j r => range (edge j ⟨r.val, r.property.1.le, r.property.2.le⟩)

theorem edge_range (j : Bool) (t : I) : range (edge j t) = points (petal j t) := by
  by_cases ht : t = 0
  · subst t
    rw [petal_zero, show edge j 0 = pos from funext (edge_zero j)]
    rfl
  by_cases ht' : t = 1
  · subst t
    rw [petal_one, show edge j 1 = pos ∘ stepPerm j from funext (edge_one j),
      (stepPerm j).surjective.range_comp]
    rfl
  rw [petal_of_mem_Ioo j (lt_of_le_of_ne t.property.1 fun h ↦ ht (Subtype.ext h.symm))
    (lt_of_le_of_ne t.property.2 fun h ↦ ht' (Subtype.ext h))]
  rfl

/-- Lift of the vertex. -/
def tip (i : Fin 5) : Sheets points := ⟨(o, pos i), mem_range_self i⟩

/-- The lifted petal paths. -/
def generator (j : Bool) : Walk tip where
  perm := stepPerm j
  path i := {
    toFun := fun t ↦ ⟨(petal j t, edge j t i), (edge_range j t) ▸ mem_range_self i⟩
    continuous_toFun := ((continuous_petal j).prodMk (edge_continuous j i)).subtype_mk _
    source' := Subtype.ext (Prod.ext (petal_zero j) (edge_zero j i))
    target' := Subtype.ext (Prod.ext (petal_one j) (edge_one j i)) }

/-- At each time the paths enumerate the full configuration over the given loop. -/
structure Lifts (p : Walk tip) (γ : Path o o) : Prop where
  /-- The path lies over the given loop. -/
  over : ∀ i t, (p.path i t).val.1 = γ t
  /-- No two lifts meet. -/
  inj : ∀ t, Injective fun i ↦ (p.path i t).val.2
  /-- The lifts exhaust the sheets. -/
  full : ∀ t, range (fun i ↦ (p.path i t).val.2) = points (γ t)

theorem lifts_generator (j : Bool) : Lifts (generator j) (petalLoop j) :=
  ⟨fun _ _ ↦ rfl, edge_injective j, edge_range j⟩

variable {a b : Walk tip} {p q : Path o o}

/-- Reversal permutes the enumeration by the inverse permutation. -/
theorem Lifts.rev (h : Lifts a p) : Lifts a.rev p.symm := by
  refine ⟨fun i t ↦ h.over (a.perm.symm i) (unitInterval.symm t),
    fun t ↦ (h.inj (unitInterval.symm t)).comp a.perm.symm.injective, fun t ↦ ?_⟩
  exact (a.perm.symm.surjective.range_comp
    (fun i ↦ (a.path i (unitInterval.symm t)).val.2)).trans (h.full _)

private theorem seq_apply (i : Fin 5) (t : I) :
    (a.seq b).path i t = ((a.path i).trans (b.path (a.perm i))) t := rfl

/-- Concatenation preserves the enumeration. -/
theorem Lifts.seq (h : Lifts a p) (k : Lifts b q) : Lifts (a.seq b) (p.trans q) := by
  constructor
  · intro i t
    simp only [seq_apply, Path.trans_apply]
    split
    · apply h.over
    · apply k.over
  · intro t
    simp only [seq_apply, Path.trans_apply]
    split
    · apply h.inj
    · exact (k.inj _).comp a.perm.injective
  · intro t
    simp only [seq_apply, Path.trans_apply]
    split
    · apply h.full
    · exact (a.perm.surjective.range_comp _).trans (k.full _)

end Five

end TopologyByExample.Presentation
