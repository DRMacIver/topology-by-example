/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EdgeGraph.Order
public import TopologyByExample.Theorems.OrderRealizationCW
public import TopologyByExample.Theorems.PresentationAsphericity.Aspherical
public import TopologyByExample.Theorems.OrderTriangles.Coordinates
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# The order realization in dimensions at most two

The graph realization with its triangular disks attached is homeomorphic
to the union of the corresponding simplices in the barycentric order
realization. For height at most two this identifies the realization,
up to homotopy, with the edge-path presentation complex.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EdgeGraph.Realization

/-! ## The canonical map from the two-skeleton

The barycentric maps of the triangles agree with the prescribed
edge paths and descend to a continuous map into the order realization.
Every point in the domain lies on an open cell.
-/

section

open Function

open FinitePoset.EdgePath McCord.Realization PresentationMoves
open scoped unitInterval

variable {X : Type*} [PartialOrder X]

theorem halves (t : I) : ∃ u, t = early u ∨ t = late u := by
  rcases le_total t.val (1 / 2) with h | h
  · refine ⟨⟨2 * t.val, by constructor <;> linarith [t.property.1]⟩, .inl ?_⟩
    exact Subtype.ext (by simp only [early]; ring)
  refine ⟨⟨2 * t.val - 1, by constructor <;> linarith [t.property.2]⟩, .inr ?_⟩
  exact Subtype.ext (by simp only [late]; ring)

/-- The attaching circles. -/
abbrev boundary (s : Triangle X) := loop (triangle s)

/-- A vertex of the underlying graph. -/
def node (x : X) : Skeleton X := ConeFamily.incl boundary ((order X).vertex x)

/-- An edge of the underlying graph. -/
def line (e : Edge X) (t : I) : Skeleton X := ConeFamily.incl boundary ((order X).edge e t)

/-- The closed triangle with its natural diamond parametrization. -/
def tile (s : Triangle X) : C(Diamond, Skeleton X) :=
  Diamond.cone_quotient.lift (ConeFamily.cell boundary s) (by
    rintro ⟨t, u⟩ ⟨t', u'⟩ h
    obtain ⟨rfl, rfl | rfl⟩ := Diamond.cone_eq h
    · exact ConeFamily.vertex_eq _ _ _ _
    rfl)

@[simp] theorem tile_cone (s : Triangle X) (z : I × UnitAddCircle) :
    tile s (Diamond.cone z) = ConeFamily.cell boundary s z := by
  change ((tile s).comp Diamond.cone) z = _
  rw [tile, Diamond.cone_quotient.lift_comp]

/-- Open cells exhaust the two-skeleton. -/
theorem cases {P : Skeleton X → Prop}
    (a : ∀ x, P (node x))
    (b : ∀ e t, 0 < (t : I).val → t.val < 1 → P (line e t))
    (c : ∀ s d, Coordinates.Interior d → P (tile s d))
    (z : Skeleton X) : P z := by
  have hg (x : (order X).Space) : P (ConeFamily.incl boundary x) := by
    induction x using Graph.cases (order X)
    · exact a _
    rename_i e t
    rcases t.property.1.eq_or_lt with h | h
    · rw [show t = 0 from Subtype.ext h.symm, Path.source]
      exact a _
    rcases t.property.2.eq_or_lt with h' | h'
    · rw [show t = 1 from Subtype.ext h', Path.target]
      exact a _
    exact b e t h h'
  refine ConeFamily.cases boundary hg (fun s y ↦ ?_) z
  rcases y with ⟨t, u⟩
  rcases t.property.1.eq_or_lt with h | h
  · rw [show t = 0 from Subtype.ext h.symm, ConeFamily.cell_zero]
    exact hg _
  rw [← tile_cone]
  exact c _ _ (by rw [Coordinates.Interior, Diamond.cone_norm]; linarith)

variable [Fintype X]

/-- Map each edge linearly to its segment. -/
def graph (X : Type*) [PartialOrder X] [Fintype X] :
    C((order X).Space, McCord.Realization X) :=
  (order X).paste vertex edgePath

@[simp] theorem graph_edge (e : Edge X) (t : I) :
    graph X ((order X).edge e t) = segment e t := rfl

theorem compatibility (s : Triangle X) (u : UnitAddCircle) :
    face s (Diamond.rim u) = graph X (boundary s u) := by
  obtain ⟨t, rfl | rfl⟩ := Diamond.arcs u
  · rw [Diamond.rim_upper, boundary, loop_apply, triangle, trans_early]
    obtain ⟨r, rfl | rfl⟩ := halves t
    · rw [trans_early, graph_edge]
      obtain ⟨h₁, h₂, h₃⟩ := Coordinates.upper_early r
      apply ext
      intro x
      simp only [face_weight, segment_weight, h₁, h₂, h₃, zero_mul, add_zero]
    rw [trans_late, graph_edge]
    obtain ⟨h₁, h₂, h₃⟩ := Coordinates.upper_late r
    apply ext
    intro x
    simp only [face_weight, segment_weight, h₁, h₂, h₃, zero_mul, zero_add]
  rw [Diamond.rim_lower, boundary, loop_apply, triangle, trans_late, Path.symm_apply,
    comp_apply, unitInterval.symm_symm, graph_edge]
  obtain ⟨h₁, h₂, h₃⟩ := Coordinates.lower t
  apply ext
  intro x
  simp only [face_weight, segment_weight, h₁, h₂, h₃, zero_mul, add_zero]

/-- Paste the segments and the barycentric triangle maps. -/
def assemble : C(Skeleton X, McCord.Realization X) :=
  ConeFamily.paste (p := boundary) (graph X) (fun s ↦ (face s).comp Diamond.cone)
    (fun s t ↦ by rw [ContinuousMap.comp_apply, Diamond.cone_zero, compatibility])
    (fun s t u ↦ by
      rw [ContinuousMap.comp_apply, ContinuousMap.comp_apply, Diamond.cone_one t u])

@[simp] theorem assemble_node (x : X) : assemble (node x) = vertex x := rfl

@[simp] theorem assemble_line (e : Edge X) (t : I) :
    assemble (line e t) = segment e t := rfl

@[simp] theorem assemble_tile (s : Triangle X) (d : Diamond) :
    assemble (tile s d) = face s d := by
  obtain ⟨z, rfl⟩ := Diamond.cone_onto d
  rw [tile_cone]
  rfl

end

/-! ## Distinct open cells have disjoint images

Positive barycentric coordinates determine both the open cell of
a point and the coordinates of that point within the cell.
-/

section

open Function

open FinitePoset.EdgePath McCord.Realization PresentationMoves

variable {X : Type*} [PartialOrder X] [Fintype X]

theorem injective : Injective (assemble (X := X)) := by
  intro x y h
  induction x using Realization.cases with
  | a x =>
    rw [assemble_node] at h
    induction y using Realization.cases with
    | a y =>
      rw [assemble_node] at h
      exact congrArg node ((ends_vertex x).unique (ends_vertex y) h).1
    | b e t ht ht' =>
      rw [assemble_line] at h
      exact (vertex_ne_segment x ht ht' h).elim
    | c s d hd =>
      rw [assemble_tile] at h
      exact (vertex_ne_face x hd h).elim
  | b e t ht ht' =>
    rw [assemble_line] at h
    induction y using Realization.cases with
    | a y =>
      rw [assemble_node] at h
      exact (vertex_ne_segment y ht ht' h.symm).elim
    | b e' u hu hu' =>
      rw [assemble_line] at h
      obtain ⟨rfl, rfl⟩ := segment_inj ht ht' hu hu' h
      rfl
    | c s d hd =>
      rw [assemble_tile] at h
      exact (segment_ne_face ht ht' hd h).elim
  | c s d hd =>
    rw [assemble_tile] at h
    induction y using Realization.cases with
    | a y =>
      rw [assemble_node] at h
      exact (vertex_ne_face y hd h.symm).elim
    | b e t ht ht' =>
      rw [assemble_line] at h
      exact (segment_ne_face ht ht' hd h.symm).elim
    | c s' d' hd' =>
      rw [assemble_tile] at h
      obtain ⟨rfl, rfl⟩ := face_inj hd hd' h
      rfl

end

/-! ## Points supported on at most three vertices

A point with no four comparable vertices in its support is the image
of a vertex, an edge point or a triangle point.
-/

section

open Function

open FinitePoset.EdgePath McCord.Realization PresentationMoves
open scoped unitInterval

variable {X : Type*} [PartialOrder X] [Fintype X]

/-- There is no strict four-element chain of positive weights. -/
def Small (w : McCord.Realization X) : Prop :=
  ∀ a b c d, a < b → b < c → c < d →
    0 < w.weight a → 0 < w.weight b → 0 < w.weight c → 0 < w.weight d → False

theorem exists_ends (w : McCord.Realization X) : ∃ a c, Ends w a c := by
  obtain ⟨c, hc, h⟩ := w.exists_greatest_vertex
  obtain ⟨a, _, ha⟩ := Finite.exists_le_maximal (α := Xᵒᵈ)
    (p := fun x ↦ 0 < w.weight x) hc
  refine ⟨a, c, ha.1, hc, fun x hx ↦ ⟨?_, h _ hx⟩⟩
  exact (w.weight_comparable ha.1 hx).elim id (ha.2 hx)

variable {w : McCord.Realization X}

theorem of_vertex {a : X} (h : Ends w a a) : ∃ z, assemble z = w := by
  classical
  have hx (x : X) (he : x ≠ a) : w.weight x = 0 := by
    refine le_antisymm (not_lt.mp fun hp ↦ he ?_) (w.weight_nonneg x)
    exact le_antisymm (h.bound _ hp).2 (h.bound _ hp).1
  have hw := w.sum_weight
  rw [Finset.sum_eq_single a (fun b _ hb ↦ hx b hb) (by simp)] at hw
  refine ⟨node a, ?_⟩
  rw [assemble_node]
  apply ext
  intro x
  by_cases he : x = a
  · simp [he, hw]
  simp [he, hx _ he]

theorem of_edge {a c : X} (hac : a < c) (h : ∀ x, 0 < w.weight x → x = a ∨ x = c) :
    ∃ z, assemble z = w := by
  classical
  have eqn (x : X) (ha : x ≠ a) (hc : x ≠ c) : w.weight x = 0 :=
    le_antisymm (not_lt.mp fun hp ↦ hc ((h x hp).resolve_left ha)) (w.weight_nonneg _)
  have hsum : w.weight a + w.weight c = 1 := by
    have ht : ∑ x ∈ ({a, c} : Finset X), w.weight x = ∑ x, w.weight x := by
      apply Finset.sum_subset (Finset.subset_univ _)
      intro x _ hx
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hx
      exact eqn x hx.1 hx.2
    simpa [hac.ne] using ht.trans w.sum_weight
  let t : I := ⟨w.weight c, w.weight_nonneg _, by linarith [w.weight_nonneg a]⟩
  let e : Edge X := ⟨(a, c), hac⟩
  refine ⟨line e t, ?_⟩
  rw [assemble_line]
  apply ext
  intro x
  by_cases ha : x = a
  · subst x
    exact (fst_weight e t).trans (show 1 - w.weight c = w.weight a by linarith)
  by_cases hc : x = c
  · subst x
    exact last_weight e t
  simp [segment_weight, e, ha, hc, eqn x ha hc]

theorem of_triangle {a b c : X} (hab : a < b) (hbc : b < c)
    (h : ∀ x, 0 < w.weight x → x = a ∨ x = b ∨ x = c) : ∃ z, assemble z = w := by
  classical
  have eqn (x : X) (ha : x ≠ a) (hb : x ≠ b) (hc : x ≠ c) : w.weight x = 0 :=
    le_antisymm (not_lt.mp fun hp ↦ hc (((h x hp).resolve_left ha).resolve_left hb))
      (w.weight_nonneg _)
  have hsum : w.weight a + w.weight b + w.weight c = 1 := by
    have ht : ∑ x ∈ ({a, b, c} : Finset X), w.weight x = ∑ x, w.weight x := by
      apply Finset.sum_subset (Finset.subset_univ _)
      intro x _ hx
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hx
      exact eqn x hx.1 hx.2.1 hx.2.2
    simpa [hab.ne, hbc.ne, (hab.trans hbc).ne, add_assoc] using ht.trans w.sum_weight
  obtain ⟨d, h₁, h₂, h₃⟩ := Coordinates.exists_point _ _ _ (w.weight_nonneg _)
    (w.weight_nonneg _) (w.weight_nonneg _) hsum
  let s : Triangle X := ⟨(a, b, c), hab, hbc⟩
  refine ⟨tile s d, ?_⟩
  rw [assemble_tile]
  apply ext
  intro x
  by_cases ha : x = a
  · subst x
    exact (weight_fst s d).trans h₁
  by_cases hb : x = b
  · subst x
    exact (weight_mid s d).trans h₂
  by_cases hc : x = c
  · subst x
    exact (weight_last s d).trans h₃
  simp [face_weight, s, ha, hb, hc, eqn x ha hb hc]

theorem of_small (hw : Small w) : ∃ z, assemble z = w := by
  obtain ⟨a, c, h⟩ := exists_ends w
  rcases (h.bound _ h.right).1.eq_or_lt with rfl | hac
  · exact of_vertex h
  by_cases he : ∀ x, 0 < w.weight x → x = a ∨ x = c
  · exact of_edge hac he
  push Not at he
  obtain ⟨b, hb, ha, hc⟩ := he
  have hab := lt_of_le_of_ne (h.bound _ hb).1 ha.symm
  have hbc := lt_of_le_of_ne (h.bound _ hb).2 hc
  refine of_triangle hab hbc ?_
  intro x hx
  by_contra! ne
  have hax := lt_of_le_of_ne (h.bound _ hx).1 ne.1.symm
  have hxc := lt_of_le_of_ne (h.bound _ hx).2 ne.2.2
  rcases w.weight_comparable hx hb with hxb | hbx
  · exact hw a x b c hax (lt_of_le_of_ne hxb ne.2.1) hbc h.left hx hb h.right
  exact hw a b x c hab (lt_of_le_of_ne hbx ne.2.1.symm) hxc h.left hb hx h.right

theorem small_of_three (p q r : X)
    (h : ∀ x, 0 < w.weight x → x = p ∨ x = q ∨ x = r) : Small w := by
  classical
  intro a b c d hab hbc hcd ha hb hc hd
  have hsub : ({a, b, c, d} : Finset X) ⊆ {p, q, r} := by
    intro x hx
    simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢
    rcases hx with rfl | rfl | rfl | rfl
    · exact h _ ha
    · exact h _ hb
    · exact h _ hc
    exact h _ hd
  have hleft : ({a, b, c, d} : Finset X).card = 4 := by
    simp [hab.ne, hbc.ne, hcd.ne, (hab.trans hbc).ne, (hbc.trans hcd).ne,
      ((hab.trans hbc).trans hcd).ne]
  have hright : ({p, q, r} : Finset X).card ≤ 3 := by
    have h₁ := Finset.card_insert_le p ({q, r} : Finset X)
    have h₂ := Finset.card_insert_le q ({r} : Finset X)
    rw [Finset.card_singleton] at h₂
    omega
  have := (Finset.card_le_card hsub).trans hright
  omega

theorem small_assemble (x : Skeleton X) : Small (assemble x) := by
  classical
  induction x using Realization.cases with
  | a a =>
    rw [assemble_node]
    refine small_of_three a a a ?_
    intro x h
    by_cases he : x = a
    · exact .inl he
    simp [he] at h
  | b e t _ _ =>
    rw [assemble_line]
    exact small_of_three e.val.1 e.val.2 e.val.2 fun _ h ↦
      (segment_support h).imp_right Or.inl
  | c s d _ =>
    rw [assemble_tile]
    exact small_of_three s.val.1 s.val.2.1 s.val.2.2 fun _ ↦ face_support

/-- The image is precisely the two-skeleton in barycentric coordinates. -/
theorem range_assemble : Set.range (assemble (X := X)) = {w | Small w} := by
  ext w
  exact ⟨by rintro ⟨z, rfl⟩; exact small_assemble z, of_small⟩

end

/-! ## Homotopy equivalence with the edge-path presentation complex

The union of all vertices, edges and triangles is exactly the graph
realization with the prescribed disks attached. When no four vertices
form a strict chain this accounts for the entire order realization.
-/

section

open Function

open FinitePoset.EdgePath McCord PresentationMoves PresentationHomology
open scoped ContinuousMap

variable {X : Type*} [PartialOrder X] [Fintype X]

/-- The two-skeleton with the subspace topology. -/
def homeomorph (X : Type*) [PartialOrder X] [Fintype X] :
    Skeleton X ≃ₜ {w : McCord.Realization X // Small w} := by
  letI : T2Space (McCord.Realization X) := McCord.Realization.t2Space
  let f : Skeleton X → {w : McCord.Realization X // Small w} :=
    fun x ↦ ⟨assemble x, small_assemble x⟩
  have hi : Injective f := fun _ _ h ↦ injective (congrArg Subtype.val h)
  have hs : Surjective f := by
    rintro ⟨w, hw⟩
    obtain ⟨x, hx⟩ := of_small hw
    exact ⟨x, Subtype.ext hx⟩
  exact Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f ⟨hi, hs⟩)
    (assemble.continuous.subtype_mk small_assemble)

theorem surjective (h : HeightTwo X) : Surjective (assemble (X := X)) :=
  fun _ ↦ of_small fun a b c d hab hbc hcd ↦ (h a b c d hab hbc hcd).elim

/-- On a poset of height at most two, the whole realization is obtained
by the triangular disk attachments. -/
def model (h : HeightTwo X) : Skeleton X ≃ₜ McCord.Realization X := by
  letI : T2Space (McCord.Realization X) := McCord.Realization.t2Space
  exact Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective assemble ⟨injective, surjective h⟩) assemble.continuous

@[simp] theorem model_apply (h : HeightTwo X) (x : Skeleton X) : model h x = assemble x := rfl

variable {o : X} (R : RootedTree o) [DecidableLT X]

/-- An equivalence with the indexed edge presentation complex, including
the tree letters and their one-letter relations. -/
theorem presentation (h : HeightTwo X) :
    Nonempty (McCord.Realization X ≃ₕ PresentationMoves.Complex R.relator) := by
  obtain ⟨f⟩ := Tree.presentation R
  exact ⟨(model h).symm.toHomotopyEquiv.trans f⟩

/-- An equivalence after deleting the tree letters. -/
theorem reduced (h : HeightTwo X) :
    Nonempty (McCord.Realization X ≃ₕ PresentationMoves.Complex (Tree.relator R)) := by
  obtain ⟨f⟩ := Tree.skeleton R
  exact ⟨(model h).symm.toHomotopyEquiv.trans f⟩

omit [DecidableLT X] in
/-- For the upper-set topology, any presentation complex homotopy
equivalent to the realization gives the same asphericity answer. -/
theorem aspherical_iff [TopologicalSpace X] [Topology.IsUpperSet X] {Y : Type*}
    [TopologicalSpace Y] (e : McCord.Realization X ≃ₕ Y) :
    AsphericalSpace X ↔ AsphericalSpace Y :=
  (Homeomorph.asphericalSpace_iff
    (Topology.IsUpperSet.WithUpperSetHomeomorph (α := X))).symm.trans
    (McCord.Realization.asphericalSpace_iff.symm.trans
      (CWComplexes.asphericalSpace_iff_of_homotopyEquiv e))

omit [Fintype X] in
/-- Asphericity of a finite upper-set space of height at most two is
equivalent to asphericity of its indexed edge presentation complex. -/
theorem aspherical_presentation [Finite X] [TopologicalSpace X] [Topology.IsUpperSet X]
    (h : HeightTwo X) :
    AsphericalSpace X ↔ AsphericalSpace (PresentationMoves.Complex R.relator) := by
  let := Fintype.ofFinite X
  exact aspherical_iff (Classical.choice (presentation R h))

end

end TopologyByExample.EdgeGraph.Realization
