/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteC2.Regions

/-!
# Closed-region tests and matching of labels

Closure of a region imposes the upper and both lower conditions for the
closed edges. Every pair of points on the corresponding closed edges
does belong to this closure. Localized versions of the conditions allow
one to read the label of each part of a disconnected member.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.NFoldCells

namespace TopologyByExample.DendriteC2

variable {X : Type*} [TopologicalSpace X] {K : Member X} {U V A B : Set X}
  {x y : X} {e f : Edge X}

/-- Two windows with a common member admit a matching of their labels. -/
theorem match_windows (h : K ∈ window U V) (h' : K ∈ window A B) :
    (U ∩ A).Nonempty ∧ (V ∩ B).Nonempty ∨ (U ∩ B).Nonempty ∧ (V ∩ A).Nonempty := by
  have aux {S T W : Set X} (hs : K ∈ Member.meets S) (ht : K ∈ window T W) :
      (S ∩ T).Nonempty ∨ (S ∩ W).Nonempty := by
    obtain ⟨z, hz, hz'⟩ := hs
    exact (ht.1 hz).imp (fun h ↦ ⟨z, hz', h⟩) (fun h ↦ ⟨z, hz', h⟩)
  apply match_two (aux h.2.1 h') (aux h.2.2 h')
  · rw [inter_comm U A, inter_comm V A]
    exact aux h'.2.1 h
  · rw [inter_comm U B, inter_comm V B]
    exact aux h'.2.2 h

private theorem limit_upper {S : Set (Member X)} (hk : K ∈ closure S)
    (hs : ∀ L ∈ S, L.val ⊆ U) : K.val ⊆ closure U := by
  intro z hz
  apply mem_closure_iff.mpr
  intro T ht hzt
  obtain ⟨L, ⟨a, ha, ha'⟩, hl⟩ :=
    mem_closure_iff.mp hk _ (Member.meets_open ht) ⟨z, hz, hzt⟩
  exact ⟨a, ha', hs _ hl ha⟩

private theorem limit_lower {S : Set (Member X)} (hk : K ∈ closure S)
    (hs : ∀ L ∈ S, (L.val ∩ U).Nonempty) : (K.val ∩ closure U).Nonempty := by
  by_contra hn
  have h : K.val ⊆ (closure U)ᶜ := fun z hz h ↦ hn ⟨z, hz, h⟩
  obtain ⟨L, hl, hs'⟩ := mem_closure_iff.mp hk _
    (Member.inside_open isClosed_closure.isOpen_compl) h
  obtain ⟨a, ha, ha'⟩ := hs _ hs'
  exact hl ha (subset_closure ha')

/-- The necessary conditions for incidence with a region. -/
theorem closed_window (hk : K ∈ closure (region e f)) :
    K ∈ window (closure e.val) (closure f.val) := by
  refine ⟨?_, limit_lower hk (fun _ h ↦ h.2.1), limit_lower hk (fun _ h ↦ h.2.2)⟩
  have h : K.val ⊆ closure (e.val ∪ f.val) := limit_upper hk (fun _ h ↦ h.1)
  rwa [closure_union] at h

variable [Tree X]

/-- A pair with one point on each closed edge lies in the region closure. -/
theorem pair_closed (hx : x ∈ closure e.val) (hy : y ∈ closure f.val) :
    Member.pair x y ∈ closure (region e f) := by
  have hm : MapsTo (fun p : X × X ↦ Member.pair p.1 p.2)
      (e.val ×ˢ f.val) (region e f) := fun _ h ↦ pair_in h.1 h.2
  exact hm.closure Member.continuous_pair
    (show (x, y) ∈ closure (e.val ×ˢ f.val) by rw [closure_prod_eq]; exact ⟨hx, hy⟩)

/-- A singleton is incident exactly when both closed edges contain its point. -/
theorem single_closed : Member.single x ∈ closure (region e f) ↔
    x ∈ closure e.val ∧ x ∈ closure f.val := by
  refine ⟨fun h ↦ ?_, fun h ↦ pair_closed h.1 h.2⟩
  have h' := (closed_window h).2
  simpa [Member.meets] using h'

/-- When a pair is incident, the labels may be ordered to fit it. -/
theorem pair_labels (h : Member.pair x y ∈ closure (region e f)) :
    x ∈ closure e.val ∧ y ∈ closure f.val ∨ x ∈ closure f.val ∧ y ∈ closure e.val := by
  simpa using match_windows (pair_in (mem_singleton x) (mem_singleton y)) (closed_window h)

private theorem split_sides (hw : K ∈ window U V) (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) (hx : Disjoint V e.val) (h : K ∈ region e f) :
    K.val ∩ U ⊆ e.val ∧ K.val ∩ V ⊆ f.val := by
  have hef : e.val = f.val ∨ Disjoint e.val f.val := by
    by_cases he : e = f
    · exact .inl (congrArg Subtype.val he)
    · exact .inr (Edge.disjoint he)
  obtain ⟨A, B, -, -, -, hb, he, ha, hs⟩ := split_window e.isOpen f.isOpen hef h
  obtain ⟨a, hak, hav⟩ := hw.2.2
  have hab := (he.subset hak).resolve_left (fun h ↦ disjoint_left.mp hx hav (ha h))
  have hbv : B ⊆ V := (hb.isPreconnected.subset_or_subset hu hv hd
    (subset_union_right.trans (he.symm.subset.trans hw.1))).resolve_left
      fun h ↦ disjoint_left.mp hd (h hab) hav
  exact ⟨fun _ h ↦ ha ((he.subset h.1).resolve_right fun h' ↦ disjoint_left.mp hd h.2 (hbv h')),
    fun _ h ↦ hs ((he.subset h.1).resolve_left fun h' ↦ disjoint_left.mp hx h.2 (ha h'))⟩

/-- In two disjoint open sets the piece on each side traces its own closed edge,
provided the second open set misses the first edge. -/
theorem local_sides (hw : K ∈ window U V) (hu : IsOpen U) (hv : IsOpen V)
    (hd : Disjoint U V) (hx : Disjoint V e.val) (h : K ∈ closure (region e f)) :
    K.val ∩ U ⊆ closure e.val ∧ K.val ∩ V ⊆ closure f.val := by
  have aux {T R : Set X} (ht : IsOpen T)
      (hr : ∀ L ∈ region e f, L ∈ window U V → L.val ∩ T ⊆ R) :
      K.val ∩ T ⊆ closure R := by
    rintro a ⟨ha, ha'⟩
    apply mem_closure_iff.mpr
    intro D hd' had
    obtain ⟨L, ⟨hl, b, hb, hb', hbd⟩, hm⟩ := mem_closure_iff.mp h _
      ((window_open hu hv).inter (Member.meets_open (ht.inter hd'))) ⟨hw, a, ha, ha', had⟩
    exact ⟨b, hbd, hr _ hm hl ⟨hb, hb'⟩⟩
  exact ⟨aux hu fun _ hm hl ↦ (split_sides hl hu hv hd hx hm).1,
    aux hv fun _ hm hl ↦ (split_sides hl hu hv hd hx hm).2⟩

end TopologyByExample.DendriteC2
