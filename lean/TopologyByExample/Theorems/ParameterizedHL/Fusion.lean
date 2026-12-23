/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParameterizedHL.Grid
public import Mathlib.Topology.Perfect
public import Mathlib.Data.Fintype.Pi

/-!
# Fusion of finite grids in Cantor space

Split each cylinder into two incompatible subcylinders, then apply one
coordinatewise refinement. Iterating this operation gives nonempty perfect
sets, and each box meeting their product comes from a box at the previous
stage of refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

noncomputable section

open Set PiNat Topology

namespace TopologyByExample.ParameterizedHL

variable {d : ℕ}

/-- A finite list of nodes in each factor. -/
abbrev Front (d : ℕ) := Fin d → Finset Node

/-- All boxes in a grid. -/
def boxes (F : Front d) : Finset (Box d) :=
  (Set.Finite.pi' (t := fun j ↦ (F j : Set Node))
    (fun j ↦ (F j).finite_toSet)).toFinset

theorem mem_boxes {u : Box d} {F : Front d} : u ∈ boxes F ↔ ∀ j, u j ∈ F j :=
  Set.Finite.mem_toFinset _

/-- The union of the cylinders at one stage in one factor. -/
def layer (S : Finset Node) : Set Path := ⋃ u ∈ S, cone u

theorem mem_layer {x : Path} {S : Finset Node} : x ∈ layer S ↔ ∃ u ∈ S, x ∈ cone u := by
  simp only [layer, mem_iUnion, exists_prop]

private theorem layer_closed (S : Finset Node) : IsClosed (layer S) :=
  isClosed_biUnion_finset fun _ _ ↦ cone_closed _

/-- A refinement that still splits every old cylinder and reduces the
diameters to at most the scale of level `n`. -/
structure Splits (n : ℕ) (S T : Finset Node) : Prop where
  /-- The closed layers decrease. -/
  sub : layer T ⊆ layer S
  /-- Some child avoids any one specified point. -/
  avoid : ∀ u ∈ S, ∀ x : Path, ∃ v ∈ T, v ≤ u ∧ x ∉ cone v
  /-- The children determine the initial segment of length `n`. -/
  small : ∀ v ∈ T, ∀ x ∈ cone v, cone v ⊆ cylinder x n

/-- Every cylinder splits beyond any given finite level. -/
theorem two_children (n : ℕ) (u : Node) :
    ∃ f : Bool → Node, (∀ b, f b ≤ u) ∧ (∀ x : Path, ∃ b, x ∉ cone (f b)) ∧
      ∀ b, ∀ x ∈ cone (f b), cone (f b) ⊆ cylinder x n := by
  obtain ⟨y, m, hm⟩ := u.property
  let k := max n m
  let f (b : Bool) := node (Function.update y k b) (k + 1)
  refine ⟨f, ?_, ?_, ?_⟩
  · intro b
    change cylinder (Function.update y k b) (k + 1) ⊆ u.val
    rw [hm]
    have hk : cylinder (Function.update y k b) k = cylinder y k :=
      mem_cylinder_iff_eq.mp (update_mem_cylinder y k b)
    exact (cylinder_anti _ (Nat.le_succ k)).trans
      (hk.symm ▸ cylinder_anti y (le_max_right n m))
  · intro x
    refine ⟨!(x k), fun h ↦ ?_⟩
    have heq : x k = Function.update y k (!(x k)) k := h k (Nat.lt_succ_self k)
    rw [Function.update_self] at heq
    exact (Bool.not_eq_self _).mp heq.symm
  · intro b x hx z hz l hl
    have hl' : l < k + 1 := Nat.lt_succ_of_le (hl.le.trans (le_max_left _ _))
    exact (hz l hl').trans (hx l hl').symm

/-- Two children fixing at least the first `n` coordinates. -/
def child (n : ℕ) (u : Node) : Bool → Node := (two_children n u).choose

/-- Split every member in every coordinate. -/
def split (n : ℕ) (F : Front d) : Front d := by
  classical
  exact fun j ↦ (F j ×ˢ (Finset.univ : Finset Bool)).image (fun p ↦ child n p.1 p.2)

/-- Apply one coordinatewise refinement to the grid. -/
def refineFront (F : Front d) (φ : Refinement d) : Front d := by
  classical
  exact fun j ↦ (F j).image (φ.act j)

theorem boxes_refineFront {F : Front d} {φ : Refinement d} {v : Box d}
    (hv : v ∈ boxes (refineFront F φ)) : ∃ u ∈ boxes F, φ.run u = v := by
  classical
  have h (j : Fin d) : ∃ w ∈ F j, φ.act j w = v j :=
    Finset.mem_image.mp (mem_boxes.mp hv j)
  choose u hu he using h
  exact ⟨u, mem_boxes.mpr hu, funext he⟩

theorem boxes_split {F : Front d} {n : ℕ} {v : Box d} (hv : v ∈ boxes (split n F)) :
    ∃ u ∈ boxes F, v ≤ u := by
  classical
  have h (j : Fin d) : ∃ w ∈ F j, v j ≤ w := by
    obtain ⟨⟨u, b⟩, hu, he⟩ := Finset.mem_image.mp (mem_boxes.mp hv j)
    rw [← he]
    exact ⟨u, (Finset.mem_product.mp hu).1, (two_children n u).choose_spec.1 b⟩
  choose u hu hle using h
  exact ⟨u, mem_boxes.mpr hu, hle⟩

theorem splits_refine (n : ℕ) (F : Front d) (φ : Refinement d) (j : Fin d) :
    Splits n (F j) (refineFront (split n F) φ j) := by
  classical
  have extract (v) (hv : v ∈ refineFront (split n F) φ j) :
      ∃ u ∈ F j, ∃ b, v ≤ child n u b := by
    obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hv
    obtain ⟨⟨u, b⟩, hu, rfl⟩ := Finset.mem_image.mp hw
    exact ⟨u, (Finset.mem_product.mp hu).1, b, φ.le _ _⟩
  constructor
  · intro x hx
    obtain ⟨v, hv, hxv⟩ := mem_layer.mp hx
    obtain ⟨u, hu, b, hle⟩ := extract v hv
    exact mem_layer.mpr ⟨u, hu, cone_mono (hle.trans ((two_children n u).choose_spec.1 b)) hxv⟩
  · intro u hu x
    obtain ⟨b, hb⟩ := (two_children n u).choose_spec.2.1 x
    have hmem : child n u b ∈ split n F j :=
      Finset.mem_image.mpr ⟨(u, b), Finset.mem_product.mpr ⟨hu, Finset.mem_univ _⟩, rfl⟩
    exact ⟨_, Finset.mem_image_of_mem (φ.act j) hmem,
      (φ.le j _).trans ((two_children n u).choose_spec.1 b), fun h ↦ hb (cone_mono (φ.le j _) h)⟩
  · intro v hv x hx
    obtain ⟨u, _, b, hle⟩ := extract v hv
    exact (cone_mono hle).trans ((two_children n u).choose_spec.2.2 b x (cone_mono hle hx))

variable {F : ℕ → Finset Node}

/-- The set of infinite branches through the successive layers. -/
def branches (F : ℕ → Finset Node) : Set Path := ⋂ n, layer (F n)

private theorem surviving (h : ∀ n, Splits n (F n) (F (n + 1)))
    {n : ℕ} {v : Node} (hv : v ∈ F n) : (cone v ∩ branches F).Nonempty := by
  have anti : Antitone (fun m ↦ layer (F m)) :=
    antitone_nat_of_succ_le fun m ↦ (h m).sub
  have hmeet (m : ℕ) : (cone v ∩ layer (F m)).Nonempty := by
    rcases le_total m n with hmn | hnm
    · obtain ⟨x, hx⟩ := cone_nonempty v
      exact ⟨x, hx, anti hmn (mem_layer.mpr ⟨v, hv, hx⟩)⟩
    · have hdesc : ∃ w ∈ F m, w ≤ v := by
        induction m, hnm using Nat.le_induction with
        | base => exact ⟨v, hv, le_rfl⟩
        | succ m _ ih =>
          obtain ⟨u, hu, huv⟩ := ih
          obtain ⟨w, hw, hwu, _⟩ := (h m).avoid u hu default
          exact ⟨w, hw, hwu.trans huv⟩
      obtain ⟨w, hw, hwv⟩ := hdesc
      obtain ⟨x, hx⟩ := cone_nonempty w
      exact ⟨x, cone_mono hwv hx, mem_layer.mpr ⟨w, hw, hx⟩⟩
  have hc (m) := (cone_closed v).inter (layer_closed (F m))
  rw [branches, inter_iInter]
  exact IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed _
    (fun m ↦ inter_subset_inter_right _ (h m).sub) hmeet (hc 0).isCompact hc

/-- The fusion of nonempty splitting fronts is nonempty and perfect. -/
theorem branches_perfect (h₀ : (F 0).Nonempty) (h : ∀ n, Splits n (F n) (F (n + 1))) :
    (branches F).Nonempty ∧ Perfect (branches F) := by
  obtain ⟨v, hv⟩ := h₀
  refine ⟨(surviving h hv).mono inter_subset_right, isClosed_iInter (fun _ ↦ layer_closed _),
    preperfect_iff_nhds.mpr ?_⟩
  intro x hx U hU
  obtain ⟨n, hn⟩ := exists_node_in_open isOpen_interior (mem_interior_iff_mem_nhds.mpr hU)
  obtain ⟨s, hs, hxs⟩ := mem_layer.mp (mem_iInter.mp hx (n + 1))
  obtain ⟨t, ht, hts, hxt⟩ := (h (n + 1)).avoid s hs x
  obtain ⟨y, hyt, hy⟩ := surviving h ht
  refine ⟨y, ⟨interior_subset (hn ((h n).small s hs x hxs (cone_mono hts hyt))), hy⟩, ?_⟩
  exact fun he ↦ hxt (he ▸ hyt)

/-- A tuple of surviving paths passes through a box at every stage. -/
theorem exists_box_for_paths (F : Front d) (x : Fin d → Path)
    (hx : ∀ j, x j ∈ layer (F j)) :
    ∃ u ∈ boxes F, ∀ j, x j ∈ cone (u j) := by
  choose u hu hmem using fun j ↦ mem_layer.mp (hx j)
  exact ⟨u, mem_boxes.mpr hu, hmem⟩

end TopologyByExample.ParameterizedHL
