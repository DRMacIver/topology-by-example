/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallClasses

/-!
# Joining points inseparable by clopen sets

Fix two points a and b of a space X. Start with a root and one other
vertex. At every vertex w other than the root, attach a copy of X with
a at the root and b at w. The remaining points are new vertices, so the
vertices other than the root are indexed by finite lists of unmarked
points. Give the union the final topology for these copies.

If no clopen set separates a and b, then a clopen set agrees at every
vertex with its value at the root. Each copy is a closed subspace in the
T₁ case. If compact subsets of X are finite, a compact subset of the
union meets each copy in a finite set and is therefore discrete.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.ClopenTree

variable {X : Type*}

/-- Points of X other than the two marked ones. -/
abbrev Letter (a b : X) := {x : X // x ≠ a ∧ x ≠ b}

/-- A root and a tree of finite lists. -/
inductive Space (a b : X)
  /-- The common point of all copies. -/
  | root
  /-- A vertex reached by following the unmarked points in a finite list. -/
  | vertex (w : List (Letter a b))

open Space

variable {a b : X}

/-- The copy with marked vertices the root and w. -/
noncomputable def cell (w : List (Letter a b)) (x : X) : Space a b := by
  classical
  exact if ha : x = a then root else if hb : x = b then vertex w else
    vertex (⟨x, ha, hb⟩ :: w)

/-- The first marked point is sent to the root. -/
theorem cell_left (w : List (Letter a b)) : cell w a = root := by simp [cell]

/-- The second marked point is sent to the specified vertex. -/
theorem cell_right (h : a ≠ b) (w : List (Letter a b)) : cell w b = vertex w := by
  simp [cell, h.symm]

/-- The remaining points give new vertices. -/
theorem cell_letter (w : List (Letter a b)) (z : Letter a b) :
    cell w z.val = vertex (z :: w) := by simp [cell, z.prop.1, z.prop.2]

/-- Case distinction between the two marks and all remaining points. -/
theorem cases_point (a b x : X) : x = a ∨ x = b ∨ ∃ z : Letter a b, x = z.val := by
  by_cases ha : x = a
  · exact Or.inl ha
  by_cases hb : x = b
  · exact Or.inr (Or.inl hb)
  exact Or.inr (Or.inr ⟨⟨x, ha, hb⟩, rfl⟩)

private theorem injective (h : a ≠ b) (w : List (Letter a b)) :
    Function.Injective (cell w) := by
  intro x y he
  rcases cases_point a b x with hx | hx | ⟨u, hx⟩ <;>
    rcases cases_point a b y with hy | hy | ⟨v, hy⟩ <;>
    subst x <;> subst y <;>
    simp_all [cell_left, cell_right h, cell_letter]

variable [TopologicalSpace X]

instance : TopologicalSpace (Space a b) where
  IsOpen U := ∀ w, IsOpen (cell w ⁻¹' U)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ hu hv w := (hu w).inter (hv w)
  isOpen_sUnion _ h w := by
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ h U hu w

/-- Each copy maps continuously into the union. -/
theorem continuous_cell (w : List (Letter a b)) : Continuous (cell w) :=
  continuous_def.mpr fun _ h ↦ h w

private theorem closed_of_cells {S : Set (Space a b)}
    (h : ∀ w, IsClosed (cell w ⁻¹' S)) : IsClosed S :=
  isOpen_compl_iff.mp (show IsOpen Sᶜ from fun w ↦ (h w).isOpen_compl)

/-- Without a clopen separation of the marked points, the union is connected. -/
theorem preconnectedSpace (hne : a ≠ b) (h : ∀ U : Set X, IsClopen U → a ∈ U → b ∈ U) :
    PreconnectedSpace (Space a b) := by
  have he {U : Set (Space a b)} (hu : IsClopen U) (hr : root ∈ U) : U = univ := by
    refine eq_univ_of_forall ?_
    rintro (_ | w)
    · exact hr
    · have hm := h _ (hu.preimage (continuous_cell w))
        (show cell w a ∈ U by rw [cell_left]; exact hr)
      change cell w b ∈ U at hm
      rwa [cell_right hne] at hm
  refine preconnectedSpace_iff_clopen.mpr fun U hu ↦ ?_
  by_cases hr : root ∈ U
  · exact Or.inr (he hu hr)
  · exact Or.inl (compl_univ_iff.mp (he hu.compl hr))

variable [T1Space X]

/-- The T₁ axiom passes to the union. -/
theorem t1Space (h : a ≠ b) : T1Space (Space a b) :=
  ⟨fun z ↦ closed_of_cells fun w ↦
    ((finite_singleton z).preimage (injective h w).injOn).isClosed⟩

/-- Distinct copies meet in finitely many points, so each copy is closed embedded. -/
theorem closedEmbedding (h : a ≠ b) (w : List (Letter a b)) :
    IsClosedEmbedding (cell w) := by
  refine IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    ⟨continuous_cell w, injective h w, fun S hs ↦ closed_of_cells fun v ↦ ?_⟩
  by_cases he : v = w
  · rwa [he, preimage_image_eq _ (injective h w)]
  let F := {x | ∃ z : Letter a b, x = z.val ∧ w = z :: v}
  have hf : F.Subsingleton := by
    rintro _ ⟨z, rfl, rfl⟩ _ ⟨u, rfl, hu⟩
    exact congrArg Subtype.val (List.cons.inj hu).1
  apply Set.Finite.isClosed
  refine (((finite_singleton b).insert a).union hf.finite).subset ?_
  rintro x ⟨y, _, hy⟩
  rcases cases_point a b x with rfl | rfl | ⟨z, rfl⟩
  · exact Or.inl (mem_insert _ _)
  · exact Or.inl (Or.inr rfl)
  rw [cell_letter] at hy
  rcases cases_point a b y with rfl | rfl | ⟨u, rfl⟩
  · rw [cell_left] at hy
    cases hy
  · rw [cell_right h] at hy
    exact Or.inr ⟨z, rfl, vertex.inj hy⟩
  · rw [cell_letter] at hy
    exact (he (List.cons.inj (vertex.inj hy)).2.symm).elim

/-- If compact subsets of X are finite, the same holds for the union. -/
theorem anticompactSpace [AnticompactSpace X] (h : a ≠ b) :
    AnticompactSpace (Space a b) := by
  refine ⟨fun K hk ↦ ?_⟩
  have hc (S : Set (Space a b)) (hs : S ⊆ K) : IsClosed S :=
    closed_of_cells fun w ↦ ((AnticompactSpace.finite_of_isCompact _
      ((closedEmbedding h w).isCompact_preimage hk)).subset (preimage_mono hs)).isClosed
  let U (x : Space a b) := (K \ {x})ᶜ
  have ho (x) : IsOpen (U x) := (hc _ sdiff_subset).isOpen_compl
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover U ho fun x _ ↦
    mem_iUnion.mpr ⟨x, fun hx ↦ hx.2 rfl⟩
  refine F.finite_toSet.subset fun x hx ↦ ?_
  obtain ⟨y, hy, hu⟩ := mem_iUnion₂.mp (hf hx)
  have : x = y := not_not.mp fun hn ↦ hu ⟨hx, hn⟩
  exact this.symm ▸ hy

end TopologyByExample.ClopenTree
