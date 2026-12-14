/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.IncidenceExamples
import all TopologyByExample.Spaces.IncidenceTopology

/-!
# Incidence blocks on coordinate lines

Form the restricted direct product of the groups in a family of incidence
models. Each coordinate line carries a copy of the blocks of its model.
Changing the base point acts by a left translation on that coordinate, so
the family of blocks on a line is independent of the chosen base point.

Blocks on distinct lines intersect in at most one point. On the same line
distinct blocks meet in finitely many points by the choice of the labels.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Spaces.Incidence.Axes

variable {I : Type}

/-- The subgroup of tuples that equal the identity off a finite set. -/
def finiteSupport (M : I → Model) : Subgroup (∀ i, (M i).G) where
  carrier := {x | {i | x i ≠ 1}.Finite}
  one_mem' := by simp
  inv_mem' := by intro x hx; simpa using hx
  mul_mem' := by
    intro x y hx hy
    apply Set.Finite.subset (Set.Finite.union hx hy)
    exact fun i hi ↦ by_contra fun hn ↦ hi (by
      rw [Pi.mul_apply, by_contra fun h ↦ hn (Or.inl h), by_contra fun h ↦ hn (Or.inr h), one_mul])

/-- The restricted direct product of the groups of the models. -/
abbrev GroupOf (M : I → Model) := ↥(finiteSupport M)
variable {M : I → Model}

/-- Insert an element into one coordinate of the identity. -/
def put (i : I) (a : (M i).G) : GroupOf M := by
  classical
  refine ⟨Pi.mulSingle i a, (finite_singleton i).subset ?_⟩
  intro j hj
  by_contra h
  exact hj (by simp [show j ≠ i from h])

/-- Reading an inserted coordinate. -/
@[simp] theorem put_same (i : I) (a : (M i).G) : (put (M := M) i a).val i = a := by
  classical
  simp [put]

/-- All other coordinates of an insertion are trivial. -/
theorem put_other {i j : I} (hne : j ≠ i) (a : (M i).G) :
    (put (M := M) i a).val j = 1 := by
  classical
  simp [put, hne]

/-- Insertion preserves the identity. -/
@[simp] theorem put_one (i : I) : put (M := M) i 1 = 1 := by
  classical
  apply Subtype.ext
  simp [put]

/-- Insertion preserves multiplication. -/
theorem put_mul (i : I) (a b : (M i).G) :
    put (M := M) i (a * b) = put (M := M) i a * put (M := M) i b := by
  classical
  apply Subtype.ext
  exact Pi.mulSingle_mul (f := fun j ↦ (M j).G) i a b

/-- Insertion is injective. -/
theorem put_inj (i : I) : Injective (put (M := M) i) := by
  intro a b h
  simpa using congrArg (fun x : GroupOf M ↦ x.val i) h

/-- Single-coordinate insertions generate the restricted product. -/
theorem induction_put {P : GroupOf M → Prop} (h1 : P 1)
    (hs : ∀ x, P x → ∀ i a, P (x * put (M := M) i a)) (x : GroupOf M) : P x := by
  have aux (s : Set I) (hf : s.Finite) :
      ∀ y : GroupOf M, (∀ i ∉ s, y.val i = 1) → P y := by
    induction s, hf using Set.Finite.induction_on with
    | empty =>
      intro y hy
      have he : y = 1 := Subtype.ext (funext fun i ↦ hy i (notMem_empty i))
      rwa [he]
    | @insert i s _ _ ih =>
      intro y hy
      let a := put (M := M) i (y.val i)
      have hp : P (y * a⁻¹) := by
        apply ih
        intro j hj
        change y.val j * (a.val j)⁻¹ = 1
        by_cases he : j = i
        · subst j
          simp [a]
        rw [show a.val j = 1 from put_other he _, hy j (by simp [he, hj])]
        simp
      simpa [a] using hs _ hp i (y.val i)
  exact aux {i | x.val i ≠ 1} x.property x fun _ h ↦ not_not.mp h

/-- Distinct directions yield distinct tuples with one nonidentity coordinate. -/
instance [Uncountable I] : Uncountable (GroupOf M) := by
  choose a ha using fun i ↦ exists_ne (1 : (M i).G)
  apply Injective.uncountable (f := fun i ↦ put (M := M) i (a i))
  intro i j hij
  by_contra hn
  have he := congrArg (fun x : GroupOf M ↦ x.val i) hij
  exact ha i ((put_same (M := M) i _).symm.trans (he.trans (put_other hn _)))

/-- Parametrize the line through x varying only coordinate i. -/
def lineMap (x : GroupOf M) (i : I) (y : (M i).X) : GroupOf M := x * put (M := M) i y.val

/-- The incidence blocks on all coordinate lines. -/
def blocks (M : I → Model) : Set (Set (GroupOf M)) :=
  {B | ∃ x i a, B = lineMap x i '' block (M i).S a}

/-- The parameter is recovered from the varying coordinate. -/
theorem lineMap_inj (x : GroupOf M) (i : I) : Injective (lineMap x i) :=
  fun _ _ h ↦ Point.ext (put_inj (M := M) i (mul_left_cancel h))

/-- Parameter one gives the base point. -/
@[simp] theorem lineMap_one (x : GroupOf M) (i : I) : lineMap x i ⟨1⟩ = x := by
  simp [lineMap]

/-- A line contains its base point. -/
theorem self_mem_line (x : GroupOf M) (i : I) : x ∈ range (lineMap x i) :=
  ⟨⟨1⟩, lineMap_one _ _⟩

/-- Changing the base point translates the parameters on the left. -/
theorem lineMap_shift (x : GroupOf M) (i : I) (a b : (M i).X) :
    lineMap (lineMap x i a) i b = lineMap x i (left (M i).S a.val b) := by
  change x * put (M := M) i a.val * put (M := M) i b.val =
    x * put (M := M) i (a.val * b.val)
  rw [put_mul, mul_assoc]

/-- A change of base point does not change the line. -/
theorem line_of_mem {x y : GroupOf M} {i : I} (h : y ∈ range (lineMap x i)) :
    range (lineMap y i) = range (lineMap x i) := by
  obtain ⟨a, rfl⟩ := h
  ext z
  constructor
  · rintro ⟨b, rfl⟩
    exact ⟨_, (lineMap_shift _ _ _ _).symm⟩
  · rintro ⟨b, rfl⟩
    refine ⟨(left (M i).S a.val).symm b, ?_⟩
    rw [lineMap_shift, Homeomorph.apply_symm_apply]

/-- Every other coordinate is constant along a line. -/
theorem line_coord {x y : GroupOf M} {i j : I} (hy : y ∈ range (lineMap x i))
    (hji : j ≠ i) : y.val j = x.val j := by
  obtain ⟨a, rfl⟩ := hy
  change x.val j * (put (M := M) i a.val).val j = x.val j
  rw [put_other hji, mul_one]

private theorem cross {x y : GroupOf M} {i j : I} (hne : i ≠ j) :
    (range (lineMap x i) ∩ range (lineMap y j)).Subsingleton := by
  intro a ha b hb
  apply Subtype.ext
  funext k
  by_cases h : k = i
  · subst k
    exact (line_coord ha.2 hne).trans (line_coord hb.2 hne).symm
  exact (line_coord ha.1 h).trans (line_coord hb.1 h).symm

/-- Distinct lines meet in at most one point. -/
theorem line_inter {x y : GroupOf M} {i j : I}
    (h : range (lineMap x i) ≠ range (lineMap y j)) :
    (range (lineMap x i) ∩ range (lineMap y j)).Subsingleton := by
  by_cases hij : i = j
  · subst j
    intro a ha
    exact (h ((line_of_mem ha.1).symm.trans (line_of_mem ha.2))).elim
  exact cross hij

/-- Equal lines have the same direction. -/
theorem direction_eq {x y : GroupOf M} {i j : I}
    (h : range (lineMap x i) = range (lineMap y j)) : i = j := by
  by_contra hn
  have hf := (cross (x := x) (y := y) hn).finite
  rw [← h, inter_self] at hf
  exact infinite_range_of_injective (lineMap_inj x i) hf

/-- Each block is an infinite image of the given label set. -/
theorem block_infinite {B : Set (GroupOf M)} (h : B ∈ blocks M) : B.Infinite := by
  obtain ⟨x, i, a, rfl⟩ := h
  exact (block_inf (M i).labels a).image (lineMap_inj x i).injOn

/-- The blocks are countable even when there are uncountably many coordinates. -/
theorem block_countable {B : Set (GroupOf M)} (h : B ∈ blocks M) : B.Countable := by
  obtain ⟨x, i, a, rfl⟩ := h
  exact (Set.to_countable _).image _

/-- A block can be described from any base point on its line. -/
theorem block_of_subset {x : GroupOf M} {i : I} {B : Set (GroupOf M)}
    (hb : B ∈ blocks M) (h : B ⊆ range (lineMap x i)) :
    ∃ a, B = lineMap x i '' block (M i).S a := by
  have hi := block_infinite hb
  obtain ⟨y, j, a, rfl⟩ := hb
  have he : range (lineMap y j) = range (lineMap x i) := by
    by_contra hn
    exact hi ((line_inter hn).finite.subset (subset_inter (image_subset_range _ _) h))
  obtain rfl := direction_eq he
  obtain ⟨b, rfl⟩ := (show y ∈ range (lineMap x j) by rw [← he]; exact self_mem_line _ _)
  obtain ⟨c, hc⟩ := map_block (M j).labels (M j).fc (left (M j).S b.val) a
  refine ⟨c, ?_⟩
  rw [← hc, image_image]
  simp only [← lineMap_shift]

/-- Distinct blocks intersect in a finite set, whether or not they share a line. -/
theorem distinct_finite {B C : Set (GroupOf M)} (hb : B ∈ blocks M) (hc : C ∈ blocks M)
    (hne : B ≠ C) : (B ∩ C).Finite := by
  obtain ⟨x, i, a, rfl⟩ := hb
  by_cases h : C ⊆ range (lineMap x i)
  · obtain ⟨b, rfl⟩ := block_of_subset hc h
    rw [← image_inter (lineMap_inj x i)]
    exact (block_inter (M i).labels (M i).fc
      (show a ≠ b by rintro rfl; exact hne rfl)).image _
  obtain ⟨y, j, b, rfl⟩ := hc
  have hd : range (lineMap x i) ≠ range (lineMap y j) :=
    fun e ↦ h (by rw [e]; exact image_subset_range _ _)
  exact (line_inter hd).finite.subset (inter_subset_inter
    (image_subset_range _ _) (image_subset_range _ _))

/-- Left translations carry incidence blocks to incidence blocks. -/
theorem left_block (g : GroupOf M) {B : Set (GroupOf M)} (hb : B ∈ blocks M) :
    (g * ·) '' B ∈ blocks M := by
  obtain ⟨x, i, a, rfl⟩ := hb
  refine ⟨g * x, i, a, ?_⟩
  rw [image_image]
  exact congrArg (fun f ↦ f '' block (M i).S a)
    (funext fun z ↦ (mul_assoc g x (put (M := M) i z.val)).symm)

end TopologyByExample.Spaces.Incidence.Axes
