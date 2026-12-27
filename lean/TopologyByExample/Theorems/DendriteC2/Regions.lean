/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Members
public import TopologyByExample.Theorems.DendriteC2.Edges

/-!
# Regions of regular hyperspace members

The two open edges met by a regular member determine a region, with
repetition when the member lies within one edge. Different labels
give disjoint regions up to exchanging the two edges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.NFoldCells

namespace TopologyByExample.DendriteC2

variable {X : Type*} [TopologicalSpace X] {K : Member X}

/-- A two-by-two incidence table with no empty row or column has a matching. -/
theorem match_two {a b c d : Prop} (h : a ∨ b) (h' : c ∨ d) (k : a ∨ c) (k' : b ∨ d) :
    a ∧ d ∨ b ∧ c := by
  by_cases ha : a
  · by_cases hd : d
    · exact .inl ⟨ha, hd⟩
    · exact .inr ⟨k'.resolve_right hd, h'.resolve_right hd⟩
  · exact .inr ⟨h.resolve_left ha, k.resolve_left ha⟩

/-- Members contained in the union of two sets and meeting each of them. -/
def window (U V : Set X) :=
  Member.inside (U ∪ V) ∩ (Member.meets U ∩ Member.meets V)

variable {U V : Set X}

/-- The window is a Vietoris open set for open arguments. -/
theorem window_open (hu : IsOpen U) (hv : IsOpen V) : IsOpen (window U V) :=
  (Member.inside_open (hu.union hv)).inter ((Member.meets_open hu).inter (Member.meets_open hv))

/-- Pieces on the two sides of a window. -/
theorem in_window {A B : Set X} (h : K.val = A ∪ B) (ha : A.Nonempty) (hb : B.Nonempty)
    (ha' : A ⊆ U) (hb' : B ⊆ V) : K ∈ window U V := by
  obtain ⟨x, hx⟩ := ha
  obtain ⟨y, hy⟩ := hb
  exact ⟨h.subset.trans (union_subset_union ha' hb'),
    ⟨x, h.symm.subset (.inl hx), ha' hx⟩, ⟨y, h.symm.subset (.inr hy), hb' hy⟩⟩

/-- Pairs are in the corresponding window. -/
theorem pair_in [T2Space X] {x y : X} (hx : x ∈ U) (hy : y ∈ V) :
    Member.pair x y ∈ window U V :=
  in_window (A := {x}) (B := {y}) rfl (singleton_nonempty _) (singleton_nonempty _)
    (singleton_subset_iff.mpr hx) (singleton_subset_iff.mpr hy)

/-- A member of a window on disjoint open sets has one piece on each side. -/
theorem split_window (hu : IsOpen U) (hv : IsOpen V) (hd : U = V ∨ Disjoint U V)
    (hk : K ∈ window U V) :
    ∃ A B, IsCompact A ∧ IsConnected A ∧ IsCompact B ∧ IsConnected B ∧
      K.val = A ∪ B ∧ A ⊆ U ∧ B ⊆ V := by
  obtain ⟨A, B, hA, ha, hB, hb, h⟩ := K.parts
  have sub : A ∪ B ⊆ U ∪ V := h.symm.subset.trans hk.1
  rcases hd with rfl | hd
  · rw [union_self] at sub
    exact ⟨A, B, hA, ha, hB, hb, h, subset_union_left.trans sub, subset_union_right.trans sub⟩
  have ha' := ha.isPreconnected.subset_or_subset hu hv hd (subset_union_left.trans sub)
  have hb' := hb.isPreconnected.subset_or_subset hu hv hd (subset_union_right.trans sub)
  have h₁ : A ⊆ U ∨ B ⊆ U := by
    obtain ⟨x, hx, hxu⟩ := hk.2.1
    rcases h.subset hx with hx | hx
    · exact .inl (ha'.resolve_right fun h' ↦ disjoint_left.mp hd hxu (h' hx))
    · exact .inr (hb'.resolve_right fun h' ↦ disjoint_left.mp hd hxu (h' hx))
  have h₂ : A ⊆ V ∨ B ⊆ V := by
    obtain ⟨x, hx, hxv⟩ := hk.2.2
    rcases h.subset hx with hx | hx
    · exact .inl (ha'.resolve_left fun h' ↦ disjoint_left.mp hd (h' hx) hxv)
    · exact .inr (hb'.resolve_left fun h' ↦ disjoint_left.mp hd (h' hx) hxv)
  rcases match_two ha' hb' h₁ h₂ with hab | hba
  · exact ⟨A, B, hA, ha, hB, hb, h, hab⟩
  · exact ⟨B, A, hB, hb, hA, ha, h.trans (union_comm _ _), hba.2, hba.1⟩

/-- The region supported on a given pair of open edges. -/
def region (e f : Edge X) := window e.val f.val

variable {e f g h : Edge X}

/-- Transposing a label has no effect. -/
theorem flip_region (e f : Edge X) : region e f = region f e := by
  unfold region window
  rw [union_comm, inter_comm (Member.meets e.val)]

/-- Every point in a region misses all the closed branching set. -/
theorem region_subset (hk : K ∈ region e f) : K.val ⊆ regular X :=
  (show K.val ⊆ e.val ∪ f.val from hk.1).trans (union_subset e.subset f.subset)

/-- Every member avoiding the closed branching set belongs to a region. -/
theorem in_region (hk : K.val ⊆ regular X) : ∃ e f, K ∈ region e f := by
  obtain ⟨A, B, -, ha, -, hb, h⟩ := K.parts
  obtain ⟨a, hA⟩ := ha.nonempty
  obtain ⟨b, hB⟩ := hb.nonempty
  have hs := h.symm.subset.trans hk
  have he := mem_edgeAt (hs (.inl hA))
  have hf := mem_edgeAt (hs (.inr hB))
  exact ⟨_, _, in_window h ha.nonempty hb.nonempty
    (Edge.contains he ha.isPreconnected hA (subset_union_left.trans hs))
    (Edge.contains hf hb.isPreconnected hB (subset_union_right.trans hs))⟩

/-- A common member determines the same unordered pair of edges. -/
theorem region_labels (hk : K ∈ region e f) (hl : K ∈ region g h) :
    e = g ∧ f = h ∨ e = h ∧ f = g := by
  have aux {a b c : Edge X} (ha : K ∈ Member.meets a.val) (h' : K ∈ region b c) :
      a = b ∨ a = c := by
    obtain ⟨x, hx, hxa⟩ := ha
    exact (h'.1 hx).imp (Edge.eq hxa) (Edge.eq hxa)
  exact match_two (aux hk.2.1 hl) (aux hk.2.2 hl) ((aux hl.2.1 hk).imp Eq.symm Eq.symm)
    ((aux hl.2.2 hk).imp Eq.symm Eq.symm)

/-- Regions that meet are equal. -/
theorem region_eq (hk : K ∈ region e f) (hl : K ∈ region g h) : region e f = region g h := by
  rcases region_labels hk hl with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · rfl
  · exact flip_region _ _

variable [Tree X]

/-- Regions are open. -/
theorem region_open (e f : Edge X) : IsOpen (region e f) := window_open e.isOpen f.isOpen

/-- Every pair of labels occurs. -/
theorem region_nonempty (e f : Edge X) : (region e f).Nonempty := by
  obtain ⟨x, hx⟩ := e.connected.nonempty
  obtain ⟨y, hy⟩ := f.connected.nonempty
  exact ⟨_, pair_in hx hy⟩

end TopologyByExample.DendriteC2
