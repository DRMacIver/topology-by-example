/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapCycle
public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapSubdivision
import Mathlib.Tactic

/-!
# A compact space with two distinguished three-element covers

Glue six copies of a product of triangles by keeping the row and column
weights and recording each mixed difference multiplied by the corresponding
four weights. The resulting compactum lies in a finite product of real lines.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.Gap

open Convexity Set Topology

/-- A staircase simplex is indexed by a sheet and a path. -/
abbrev Index := Fin 6 × Fin 6

/-- Row and column weights. -/
abbrev Vec := Fin 3 → ℝ

/-- Ambient finite-dimensional Euclidean space with the supremum norm. -/
abbrev Ambient := Vec × Vec × (Fin 3 → Fin 3 → Fin 3 → Fin 3 → ℝ)

/-- Suppress coefficients outside the support. -/
def stamp (s : Fin 6) (u v : Vec) : Ambient :=
  (u, v, fun i j k l ↦ u i * u j * v k * v l * ((box s i j k l).val : ℝ))

/-- Weights projected to a triangle. -/
def project {n : ℕ} (v : Fin n → Fin 3) (t : StdSimplex ℝ (Fin n)) : Vec :=
  fun i ↦ (t.map v).weights i

/-- The image of one staircase simplex. -/
def block (a : Index) (t : Domain) : Ambient :=
  stamp a.1 (project (Prod.fst ∘ path a.2) t) (project (Prod.snd ∘ path a.2) t)

private theorem continuous_project (v : Fin 5 → Fin 3) : Continuous (project v) :=
  continuous_pi fun i ↦
    (continuous_stdSimplex_weights_apply (n := 2) i).comp (StdSimplex.continuous_map ℝ v)

/-- All coordinates of a block vary continuously. -/
theorem continuous_block (a : Index) : Continuous (block a) := by
  unfold block stamp
  have hu := continuous_project (Prod.fst ∘ path a.2)
  have hv := continuous_project (Prod.snd ∘ path a.2)
  fun_prop

/-- The base compactum. -/
def base : Set Ambient := ⋃ a : Index, range (block a)

/-- The base is a finite union of compact sets. -/
theorem compact_base : IsCompact base :=
  isCompact_iUnion fun a ↦ isCompact_range (continuous_block a)

/-- The space of points of the base. -/
abbrev Z := ↥base

/-- Compactness of the glued base. -/
instance compactSpaceBase : CompactSpace Z := isCompact_iff_compactSpace.mp compact_base

/-- The canonical maps of the staircase simplices into the base. -/
def cell (a : Index) (t : Domain) : Z :=
  ⟨block a t, mem_iUnion.mpr ⟨a, mem_range_self t⟩⟩

/-- Continuity of each cell. -/
theorem continuous_cell (a : Index) : Continuous (cell a) :=
  (continuous_block a).subtype_mk _

/-- Every point comes from at least one of the staircase simplices. -/
theorem exists_cell (x : Z) : ∃ a t, cell a t = x := by
  obtain ⟨a, t, h⟩ := mem_iUnion.mp x.property
  exact ⟨a, t, Subtype.ext h⟩

/-- Every nonzero coordinate comes from a vertex. -/
theorem project_support {n : ℕ} (v : Fin n → Fin 3) (t : StdSimplex ℝ (Fin n))
    (i : Fin 3) (hi : project v t i ≠ 0) : ∃ j, v j = i := by
  have h : i ∈ (t.map v).weights.support := Finsupp.mem_support_iff.mpr hi
  rw [StdSimplex.weights_map] at h
  obtain ⟨j, _, e⟩ := Finset.mem_image.mp (Finsupp.mapDomain_support h)
  exact ⟨j, e⟩

private theorem stamp_agree (s t : Fin 6) (u v : Vec)
    (h : ∀ i j k l, u i ≠ 0 → u j ≠ 0 → v k ≠ 0 → v l ≠ 0 →
      box s i j k l = box t i j k l) : stamp s u v = stamp t u v := by
  unfold stamp
  refine Prod.ext rfl (Prod.ext rfl ?_)
  funext i j k l
  by_cases hz : u i * u j * v k * v l = 0
  · simp only [hz, zero_mul]
  simp only [mul_eq_zero, not_or] at hz
  simp only [h i j k l hz.1.1.1 hz.1.1.2 hz.1.2 hz.2]

private theorem stamp_eq (s t : Fin 6) (v : Fin 4 → Vertex) (h : Agree s t v)
    (w : StdSimplex ℝ (Fin 4)) :
    stamp s (project (Prod.fst ∘ v) w) (project (Prod.snd ∘ v) w) =
    stamp t (project (Prod.fst ∘ v) w) (project (Prod.snd ∘ v) w) := by
  refine stamp_agree s t _ _ ?_
  intro i j k l hi hj hk hl
  obtain ⟨i', ei⟩ := project_support _ _ _ hi
  obtain ⟨j', ej⟩ := project_support _ _ _ hj
  obtain ⟨k', ek⟩ := project_support _ _ _ hk
  obtain ⟨l', el⟩ := project_support _ _ _ hl
  rw [← ei, ← ej, ← ek, ← el]
  exact h i' j' k' l'

/-- Projection commutes with restriction to a facet. -/
theorem project_facet (v : Fin 5 → Fin 3) (i : Fin 5) (w : StdSimplex ℝ (Fin 4)) :
    project v (facet i w) = project (v ∘ i.succAbove) w := by
  have hf : facet i = stdFaceMap i := by
    have h := affineSimplex_comp_stdFaceMap corners i
    unfold corners at h
    rw [affineSimplex_stdVertex, ContinuousMap.id_comp] at h
    exact h.symm
  rw [hf]
  unfold project
  rw [StdSimplex.map_comp]
  rfl

/-- Matched three-faces coincide as maps of the entire three-simplex. -/
theorem cell_mate (a : Index) (i : Fin 5) (w : StdSimplex ℝ (Fin 4)) :
    cell a (facet i w) = cell (mate i a) (facet i w) := by
  apply Subtype.ext
  change block a _ = block (mate i a) _
  obtain ⟨he, ha⟩ := mate_face i a
  simp only [block, project_facet, Function.comp_assoc, he]
  exact stamp_eq _ _ _ ha _

/-- Row weights. -/
def row (x : Z) : Vec := x.val.1

/-- Column weights. -/
def col (x : Z) : Vec := x.val.2.1

/-- Row coordinates are continuous. -/
theorem continuous_row : Continuous row := continuous_subtypeVal.fst

/-- Column coordinates are continuous. -/
theorem continuous_col : Continuous col := continuous_subtypeVal.snd.fst

private theorem positive_max (v : Fin 5 → Fin 3) (t : Domain) :
    ∃ i, 0 < project v t i ∧ ∀ j, project v t j ≤ project v t i := by
  obtain ⟨i, _, hi⟩ := Finset.exists_max_image Finset.univ (project v t) Finset.univ_nonempty
  refine ⟨i, ?_, fun j ↦ hi j (Finset.mem_univ _)⟩
  by_contra! h
  have e := (t.map v).total_of_fintype
  have hle : ∑ j, (t.map v).weights j ≤ 0 :=
    Finset.sum_nonpos fun j hj ↦ (hi j hj).trans h
  linarith

/-- A pair of positive maximal coordinates exists. -/
theorem exists_label (x : Z) :
    ∃ l : Vertex, (0 < row x l.1 ∧ ∀ i, row x i ≤ row x l.1) ∧
      (0 < col x l.2 ∧ ∀ i, col x i ≤ col x l.2) := by
  obtain ⟨a, t, rfl⟩ := exists_cell x
  obtain ⟨i, hi⟩ := positive_max (Prod.fst ∘ path a.2) t
  obtain ⟨j, hj⟩ := positive_max (Prod.snd ∘ path a.2) t
  exact ⟨(i, j), hi, hj⟩

/-- A maximal row coordinate and a maximal column coordinate. -/
def label (x : Z) : Vertex := (exists_label x).choose

/-- Maximal coordinates are positive. -/
theorem label_spec (x : Z) :
    (0 < row x (label x).1 ∧ ∀ i, row x i ≤ row x (label x).1) ∧
    (0 < col x (label x).2 ∧ ∀ i, col x i ≤ col x (label x).2) :=
  (exists_label x).choose_spec

private theorem project_single (v : Fin 5 → Fin 3) (i : Fin 5) (j : Fin 3)
    (hj : 0 < project v (corners i) j) : j = v i := by
  by_contra h
  simp [project, corners, Ne.symm h] at hj

/-- At an original vertex both choices are forced. -/
theorem label_corners (a : Index) (i : Fin 5) :
    label (cell a (corners i)) = path a.2 i := by
  have h := label_spec (cell a (corners i))
  exact Prod.ext (project_single (Prod.fst ∘ path a.2) i _ h.1.1)
    (project_single (Prod.snd ∘ path a.2) i _ h.2.1)

end TopologyByExample.OpenProblems.Resolved.Gap
