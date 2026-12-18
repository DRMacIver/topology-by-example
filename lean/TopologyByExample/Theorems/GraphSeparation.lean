/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GraphPatches
public import TopologyByExample.Theorems.CurveRankTest
import TopologyByExample.Theorems.DispersionSupport
import TopologyByExample.Theorems.CompactCircleLocal

/-!
# Recovering the topology of a finite graph from its paths

After subdividing at two given points, remove the midpoint of every edge.
The open path components of the remaining set separate the given points.
Compact factorisation makes the closed half edges closed on every path,
even when compact subsets of the target are not known to be closed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Function Set Topology
open scoped unitInterval

namespace TopologyByExample.GraphRecognition

open CurveRank

variable {X : Type*} [TopologicalSpace X]

theorem t1 (h : Test X) : T1Space X := by
  rcases h with ⟨hw, _⟩ | ⟨hu, _⟩
  · exact t1_of_weakHausdorff
  · exact t1Space_of_uniqueSequentialLimitsSpace

/-- Compact parts of a parametrised edge are closed when tested on paths. -/
theorem closed_on_path (h : Test X) {x y : X} (p : Path x y) (e : C(I, X))
    {S : Set I} (hs : IsClosed S) : IsClosed (p ⁻¹' (e '' S)) := by
  let f : C(I ⊕ I, X) := ⟨Sum.elim p e, continuous_sum_dom.mpr ⟨p.continuous, e.continuous⟩⟩
  have : FirstCountableTopology (I ⊕ I) := DispersionCompact.firstCountable_sum
  obtain ⟨K, _, _, _, _, g, i, hi, hfg⟩ := h.factor f
  have he : p ⁻¹' (e '' S) = (g ∘ Sum.inl) ⁻¹' ((g ∘ Sum.inr) '' S) := by
    ext t
    change (∃ z ∈ S, f (.inr z) = f (.inl t)) ↔ ∃ z ∈ S, g (.inr z) = g (.inl t)
    rw [← hfg]
    simp only [ContinuousMap.comp_apply, hi.eq_iff]
  rw [he]
  exact (hs.isCompact.image (g.continuous.comp continuous_inr)).isClosed.preimage
    (g.continuous.comp continuous_inl)

theorem Patch.closed_on_path {s : Set X} (hs : Patch s) (h : Test X) {x y : X}
    (p : Path x y) : IsClosed (p ⁻¹' s) := by
  obtain ⟨A, hA⟩ := hs _ finite_empty
  have he : p ⁻¹' s = ⋃ e ∈ A, p ⁻¹' (e '' univ) := by
    ext t
    simp only [image_univ, mem_iUnion, mem_preimage, hA.cover, exists_prop]
  rw [he]
  exact hA.finite.isClosed_biUnion fun e _ ↦ GraphRecognition.closed_on_path h p e isClosed_univ

private def side (S : Set X) (m : I) (e : C(I, X)) : Set I :=
  {t | (e 0 ∈ S ∧ t ≤ m) ∨ (e 1 ∈ S ∧ m ≤ t)}

private def region (A : Set C(I, X)) (S : Set X) (m : I) : Set X :=
  ⋃ e ∈ A, e '' side S m e

private theorem closed_region (h : Test X) {x y : X} (p : Path x y)
    {A : Set C(I, X)} (ha : A.Finite) (S : Set X) (m : I) :
    IsClosed (p ⁻¹' region A S m) := by
  simp only [region, preimage_iUnion]
  refine ha.isClosed_biUnion fun e _ ↦ closed_on_path h p e ?_
  have he : side S m e = ({t | e 0 ∈ S} ∩ Iic m) ∪ ({t | e 1 ∈ S} ∩ Ici m) := rfl
  rw [he]
  exact ((isClosed_const).inter isClosed_Iic).union (isClosed_const.inter isClosed_Ici)

private theorem side_at_vertex {A : Set C(I, X)} {F : Set X} (d : Drawing univ F A)
    {x : X} (hx : x ∈ F) {S : Set X} (hs : x ∈ S) (m : I) : x ∈ region A S m := by
  obtain ⟨e, he, u, rfl⟩ := (d.cover x).mp trivial
  refine mem_iUnion₂.mpr ⟨e, he, u, ?_, rfl⟩
  by_cases h : u = 0
  · subst u; exact .inl ⟨hs, bot_le⟩
  by_cases h' : u = 1
  · subst u; exact .inr ⟨hs, le_top⟩
  exact (d.avoid e he u h h' hx).elim


private theorem covered {A : Set C(I, X)} {F : Set X} (d : Drawing univ F A)
    (S : Set X) (m : I) (x : X) : x ∈ region A S m ∪ region A Sᶜ m := by
  obtain ⟨e, he, t, rfl⟩ := (d.cover x).mp trivial
  rcases le_total t m with ht | ht
  · by_cases hs : e 0 ∈ S
    · exact .inl (mem_iUnion₂.mpr ⟨e, he, t, .inl ⟨hs, ht⟩, rfl⟩)
    · exact .inr (mem_iUnion₂.mpr ⟨e, he, t, .inl ⟨hs, ht⟩, rfl⟩)
  · by_cases hs : e 1 ∈ S
    · exact .inl (mem_iUnion₂.mpr ⟨e, he, t, .inr ⟨hs, ht⟩, rfl⟩)
    · exact .inr (mem_iUnion₂.mpr ⟨e, he, t, .inr ⟨hs, ht⟩, rfl⟩)

private theorem at_endpoint {A : Set C(I, X)} {F : Set X} (d : Drawing univ F A)
    {m : I} (hm : 0 < m) (hn : m < 1) {S : Set X} {e f : C(I, X)}
    (he : e ∈ A) (hf : f ∈ A) (hne : e ≠ f) {t : I}
    (ht : t ∈ side S m e) (hr : e t ∈ range f) : e t ∈ S := by
  by_cases h : t = 0
  · subst t; exact (ht.resolve_right fun h ↦ hm.not_ge h.2).1
  by_cases h' : t = 1
  · subst t; exact (ht.resolve_left fun h ↦ hn.not_ge h.2).1
  exact (hne (d.clean e he t h h' f hf hr)).elim

private theorem boundary {A : Set C(I, X)} {F : Set X} (d : Drawing univ F A)
    {m : I} (hm : 0 < m) (hn : m < 1) {S : Set X} :
    region A S m ∩ region A Sᶜ m ⊆ (fun e : C(I, X) ↦ e m) '' A := by
  rintro x ⟨hx, hy⟩
  obtain ⟨e, he, t, ht, rfl⟩ := mem_iUnion₂.mp hx
  obtain ⟨f, hf, u, hu, h⟩ := mem_iUnion₂.mp hy
  by_cases hef : e = f
  · subst f
    obtain rfl := d.inj e he h
    refine ⟨e, he, congrArg e ?_⟩
    rcases ht with ht | ht <;> rcases hu with hu | hu
    · exact (hu.1 ht.1).elim
    · exact le_antisymm hu.2 ht.2
    · exact le_antisymm ht.2 hu.2
    · exact (hu.1 ht.1).elim
  have hx := at_endpoint d hm hn he hf hef ht ⟨u, h⟩
  have hy := at_endpoint d hm hn hf he (Ne.symm hef) hu ⟨t, h.symm⟩
  exact (hy (h.symm ▸ hx)).elim

/-- A locally path connected space covered by a finite graph has the Hausdorff
property as soon as it passes either compact test. -/
theorem Patch.hausdorff [LocallyPathConnectedSpace X] (hs : Patch (univ : Set X))
    (h : Test X) : T2Space X := by
  have : T1Space X := t1 h
  constructor
  intro x y hxy
  let F : Set X := {x, y}
  obtain ⟨A, d⟩ := hs F (by simp [F])
  obtain ⟨m, hm, hn⟩ := exists_between (show (0 : I) < 1 from zero_lt_one)
  let M := (fun e : C(I, X) ↦ e m) '' A
  have ho : IsOpen Mᶜ := (d.finite.image _).isClosed.isOpen_compl
  have hv : F ⊆ Mᶜ := by
    rintro _ hx ⟨e, he, rfl⟩
    exact d.avoid e he m hm.ne' hn.ne hx
  have hx : x ∈ F := .inl rfl
  have hy : y ∈ F := .inr rfl
  refine ⟨_, _, ho.pathComponentIn x, ho.pathComponentIn y, mem_pathComponentIn_self (hv hx),
    mem_pathComponentIn_self (hv hy), disjoint_left.mpr ?_⟩
  intro z (hz : JoinedIn Mᶜ x z) (hz' : JoinedIn Mᶜ y z)
  obtain ⟨p, hp⟩ := hz.trans hz'.symm
  obtain ⟨t, _, ht⟩ := isPreconnected_closed_iff.mp isPreconnected_univ _ _
    (closed_region h p d.finite {x} m) (closed_region h p d.finite {x}ᶜ m)
    (fun t _ ↦ covered d {x} m (p t))
    ⟨0, trivial, show p 0 ∈ _ by rw [p.source]; exact side_at_vertex d hx (S := {x}) rfl m⟩
    ⟨1, trivial, show p 1 ∈ _ by rw [p.target]; exact side_at_vertex d hy (S := {x}ᶜ) hxy.symm m⟩
  exact hp t (boundary d hm hn (S := {x}) ht)

end TopologyByExample.GraphRecognition
