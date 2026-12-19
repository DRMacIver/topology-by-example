/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphSeparation
import all TopologyByExample.Theorems.PeanoRecognitionExtraCircle
import TopologyByExample.Theorems.DispersionSupport
import TopologyByExample.Theorems.PathToArc
import Mathlib.Topology.Subpath

/-!
# Adjoining arcs in the absence of cut points

A path from an exterior point first meets a finite graph at some point a.
A second path avoiding a gives a second point of attachment. Erasing loops
produces an arc meeting the graph just at its endpoints. It creates a circle
which has a point outside the old graph.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology
open scoped unitInterval

namespace TopologyByExample.GraphRecognition

open CurveRank PolishSpaces

variable {X : Type*} [TopologicalSpace X] {x y : X} {S : Set X}

/-- Erase loops in the Hausdorff quotient of a path image. -/
theorem erase (ht : Test X) (p : Path x y) (hne : x ≠ y) :
    ∃ q : Path x y, Injective q ∧ range q ⊆ range p := by
  obtain ⟨K, _, _, _, _, g, i, hi, he⟩ := ht.factor p.toContinuousMap
  have h (t : I) : i (g t) = p t := DFunLike.congr_fun he t
  have h₀ := (h 0).trans p.source
  have h₁ := (h 1).trans p.target
  have hne' : g 0 ≠ g 1 := fun h' ↦ hne (h₀.symm.trans ((congrArg i h').trans h₁))
  let u : Path (g 0) (g 1) := ⟨g, rfl, rfl⟩
  obtain ⟨q, hq, hs⟩ := PathLoopErasure.path_contains_injective u hne'
  refine ⟨(q.map i.continuous).cast h₀.symm h₁.symm, hi.comp hq, ?_⟩
  rintro _ ⟨t, rfl⟩
  obtain ⟨s, hs⟩ := hs (mem_range_self t)
  exact ⟨s, (h s).symm.trans (congrArg i hs)⟩

private theorem first_contact (ht : Test X) (hs : Patch S) (p : Path x y) (hy : y ∈ S) :
    ∃ a ∈ S, ∃ q : Path x a, range q ⊆ range p ∧ ∀ w ∈ range q, w ∈ S → w = a := by
  obtain ⟨t, ht, hmin⟩ := (hs.closed_on_path ht p).isCompact.exists_isLeast
    ⟨1, show p 1 ∈ S by rwa [p.target]⟩
  let q := (p.subpath 0 t).cast p.source.symm rfl
  have hr : range q = p '' Icc 0 t := p.range_subpath_of_le 0 t bot_le
  refine ⟨p t, ht, q, hr.subset.trans (image_subset_range _ _), ?_⟩
  intro w hw h
  obtain ⟨u, hu, rfl⟩ := hr.subset hw
  exact congrArg p (le_antisymm hu.2 (hmin h))

private theorem new_circle (ht : Test X) (p q : Path x y)
    (hp : Injective p) (hq : Injective q) (hs : range q ⊆ S)
    (ha : ∀ z ∈ range p, z ∈ S → z ∈ range q) (hn : ¬range p ⊆ S) :
    ∃ e : C(Circle, X), Injective e ∧ range e ⊆ S ∪ range p ∧ ∃ t, e t ∉ S := by
  let f : C(I ⊕ I, X) := ⟨Sum.elim p q, continuous_sum_dom.mpr ⟨p.continuous, q.continuous⟩⟩
  have : FirstCountableTopology (I ⊕ I) := DispersionCompact.firstCountable_sum
  obtain ⟨K, _, _, _, _, g, i, hi, he⟩ := ht.factor f
  have h (t : I) : i (g (.inl t)) = p t := DFunLike.congr_fun he (.inl t)
  have k (t : I) : i (g (.inr t)) = q t := DFunLike.congr_fun he (.inr t)
  let u : Path (g (.inl 0)) (g (.inl 1)) :=
    ⟨⟨_, g.continuous.comp continuous_inl⟩, rfl, rfl⟩
  let v : Path (g (.inl 0)) (g (.inl 1)) :=
    ⟨⟨_, g.continuous.comp continuous_inr⟩,
      hi (((k 0).trans q.source).trans ((h 0).trans p.source).symm),
      hi (((k 1).trans q.target).trans ((h 1).trans p.target).symm)⟩
  have hu : Injective u := fun a b e ↦ hp ((h a).symm.trans ((congrArg i e).trans (h b)))
  have hv : Injective v := fun a b e ↦ hq ((k a).symm.trans ((congrArg i e).trans (k b)))
  have hu' : ¬range u ⊆ range v := by
    intro he'
    apply hn
    rintro _ ⟨t, rfl⟩
    obtain ⟨s, hs'⟩ := he' (mem_range_self t)
    exact hs ⟨s, (k s).symm.trans ((congrArg i hs').trans (h t))⟩
  obtain ⟨e, hei, hsub⟩ := circle_in_union u v hu hv hu'
  refine ⟨i.comp e, hi.comp hei, ?_, ?_⟩
  · rintro _ ⟨t, rfl⟩
    rcases hsub (mem_range_self t) with ⟨s, hs'⟩ | ⟨s, hs'⟩
    · exact .inr ⟨s, (h s).symm.trans (congrArg i hs')⟩
    · exact .inl (hs ⟨s, (k s).symm.trans (congrArg i hs')⟩)
  · by_contra! hall
    apply circle_not_subset_arc e hei v hv
    rintro _ ⟨t, rfl⟩
    rcases hsub (mem_range_self t) with ⟨s, hs'⟩ | hs'
    · obtain ⟨w, hw⟩ := ha _ ⟨s, (h s).symm.trans (congrArg i hs')⟩ (hall t)
      exact ⟨w, hi ((k w).trans hw)⟩
    · exact hs'



/-- A proper path connected patch can be enlarged by an arc, creating a
circle with a marked point outside the original patch. -/
theorem extend [PathConnectedSpace X] [LocallyPathConnectedSpace X] (ht : Test X)
    (hc : ¬HasCutPoint X) (hs : Patch S) (hp : IsPathConnected S)
    (hn : S.Nontrivial) (hproper : S ≠ univ) :
    ∃ U : Set X, Patch U ∧ IsPathConnected U ∧ S ⊆ U ∧
      ∃ e : C(Circle, X), Injective e ∧ range e ⊆ U ∧ ∃ z, e z ∉ S := by
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have : PathConnectedSpace I := PathConnectedSpace.of_locallyPathConnectedSpace
  have : T1Space X := t1 ht
  obtain ⟨x, hx⟩ := not_forall.mp (mt Set.eq_univ_of_forall hproper)
  obtain ⟨y, hy⟩ := hp.nonempty
  obtain ⟨u⟩ := PathConnectedSpace.joined x y
  obtain ⟨a, ha, p, _, hpa⟩ := first_contact ht hs u hy
  obtain ⟨b, hb, hba⟩ := hn.exists_ne a
  have hxa : x ≠ a := fun h ↦ hx (h.symm ▸ ha)
  have hconn : IsConnected ({a} : Set X)ᶜ :=
    ⟨⟨x, hxa⟩, by_contra fun h ↦ hc ⟨a, h⟩⟩
  obtain ⟨v, hv⟩ :=
    (isClosed_singleton.isOpen_compl.isConnected_iff_isPathConnected.mp hconn).joinedIn x hxa b hba
  obtain ⟨c, hc', q, hq, hqc⟩ := first_contact ht hs v hb
  have hca : c ≠ a := range_subset_iff.mpr hv (hq q.target_mem_range)
  obtain ⟨r, hr, hr'⟩ := erase ht (p.symm.trans q) hca.symm
  rw [Path.trans_range, Path.symm_range] at hr'
  have cross : S ∩ range r ⊆ {a, c} := by
    rintro z ⟨hz, hrz⟩
    exact (hr' hrz).imp (fun h ↦ hpa z h hz) (fun h ↦ hqc z h hz)
  refine ⟨_, hs.union (patch_range r hr) ((finite_singleton c).insert a |>.subset cross),
    hp.union (isPathConnected_range r.continuous) ⟨a, ha, r.source_mem_range⟩,
    subset_union_left, ?_⟩
  obtain ⟨w, hw⟩ := hp.joinedIn a ha c hc'
  obtain ⟨l, hl, hl'⟩ := erase ht w hca.symm
  refine new_circle ht r l hr hl (hl'.trans (range_subset_iff.mpr hw)) ?_ ?_
  · intro z hz hz'
    exact (cross ⟨hz', hz⟩).elim (fun h ↦ h.symm ▸ l.source_mem_range)
      (fun h ↦ (mem_singleton_iff.mp h).symm ▸ l.target_mem_range)
  · intro hall
    obtain ⟨t, h₀, h₁⟩ := exists_between (show (0 : I) < 1 from zero_lt_one)
    have hm := mem_range_self (f := ⇑r) t
    rcases cross ⟨hall hm, hm⟩ with h | h
    · exact h₀.ne (hr (r.source.trans h.symm))
    · exact h₁.ne (hr ((mem_singleton_iff.mp h).trans r.target.symm))

end TopologyByExample.GraphRecognition
