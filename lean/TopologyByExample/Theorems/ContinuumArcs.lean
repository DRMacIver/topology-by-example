/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle052
import Mathlib.Topology.Subpath
import Mathlib.Analysis.Convex.PathConnected
import TopologyByExample.Theorems.PathToArc

/-!
# Arcs in spaces without simple closed curves

In a Hausdorff space containing no circle, every arc lies in every
path connected set that contains its endpoints. This gives a betweenness relation even
when the ambient space is neither compact nor locally connected.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample.ContinuumArcs

open unitInterval

variable {X : Type*} [TopologicalSpace X]

/-- The intersection of the path connected subsets joining two points. -/
def arc (a b : X) : Set X :=
  {x | ∀ S : Set X, IsPathConnected S → a ∈ S → b ∈ S → x ∈ S}

theorem left (a b : X) : a ∈ arc a b := fun _ _ ha _ ↦ ha

theorem right (a b : X) : b ∈ arc a b := fun _ _ _ hb ↦ hb

theorem swap (a b : X) : arc a b = arc b a := by
  ext
  exact ⟨fun h S hp hb ha ↦ h S hp ha hb, fun h S hp ha hb ↦ h S hp hb ha⟩

theorem arc_self (a : X) : arc a a = {a} :=
  subset_antisymm (fun _ hx ↦ hx _ (isPathConnected_singleton _) rfl rfl)
    (singleton_subset_iff.2 (left a a))

/-- Membership is preserved under homeomorphisms. -/
theorem map_mem (e : X ≃ₜ X) {a b x : X} (hx : x ∈ arc a b) : e x ∈ arc (e a) (e b) :=
  fun S hp ha hb ↦ hx (e ⁻¹' S) (e.isPathConnected_preimage.mpr hp) ha hb

private local instance : PathConnectedSpace I :=
  isPathConnected_iff_pathConnectedSpace.mp ((convex_Icc (0 : ℝ) 1).isPathConnected
    ⟨0, le_rfl, zero_le_one⟩)

variable [T2Space X] (hu : NoSimpleClosedCurve X)

include hu in
theorem arc_eq_range {p : I → X} (hp : IsEmbedding p) :
    arc (p 0) (p 1) = range p := by
  refine subset_antisymm (fun _ h ↦ h _ (isPathConnected_range hp.continuous)
    ⟨0, rfl⟩ ⟨1, rfl⟩) ?_
  intro x hx S hs ha hb
  let q : Path (p 0) (p 1) := ⟨⟨p, hp.continuous⟩, rfl, rfl⟩
  have j := hs.joinedIn _ ha _ hb
  obtain ⟨r, hr, hsub⟩ := PathLoopErasure.path_contains_injective j.somePath
    (hp.injective.ne zero_ne_one)
  have eq : range p = range r := hu.range_eq q r hp.injective hr
  rw [eq] at hx
  exact range_subset_iff.mpr j.somePath_mem (hsub hx)

variable [PathConnectedSpace X] {a b c d x : X}

/-- A nondegenerate arc has an interval parametrization in the given direction. -/
theorem parametrization (hne : a ≠ b) :
    ∃ p : I → X, IsEmbedding p ∧ p 0 = a ∧ p 1 = b := by
  obtain ⟨p, hp⟩ := injectivelyPathConnectedSpace_of_t2_pathPreconnected.exists_injective_path
    a b hne
  exact ⟨p, (p.continuous.isClosedEmbedding hp).isEmbedding, p.source, p.target⟩

include hu

theorem connected (a b : X) : IsPathConnected (arc a b) := by
  by_cases h : a = b
  · rw [h, arc_self]
    exact isPathConnected_singleton _
  obtain ⟨p, hp, rfl, rfl⟩ := parametrization h
  rw [arc_eq_range hu hp]
  exact isPathConnected_range hp.continuous

theorem compact (a b : X) : IsCompact (arc a b) := by
  by_cases h : a = b
  · rw [h, arc_self]
    exact isCompact_singleton
  obtain ⟨p, hp, rfl, rfl⟩ := parametrization h
  rw [arc_eq_range hu hp]
  exact isCompact_range hp.continuous

theorem subarc (ha : a ∈ arc c d) (hb : b ∈ arc c d) : arc a b ⊆ arc c d :=
  fun _ hx ↦ hx _ (connected hu c d) ha hb

theorem triangle (b : X) (hx : x ∈ arc a c) : x ∈ arc a b ∨ x ∈ arc b c :=
  hx _ ((connected hu a b).union (connected hu b c) ⟨b, right _ _, left _ _⟩)
    (Or.inl (left _ _)) (Or.inr (right _ _))

theorem median (a b c : X) : ∃ x, x ∈ arc a b ∧ x ∈ arc b c ∧ x ∈ arc a c := by
  obtain ⟨x, hx, hax, hbx⟩ := isPreconnected_closed_iff.mp
    (connected hu a b).isConnected.isPreconnected
    (arc a c) (arc c b) (compact hu _ _).isClosed (compact hu _ _).isClosed (fun _ ↦ triangle hu c)
    ⟨a, left _ _, left _ _⟩ ⟨b, right _ _, right _ _⟩
  exact ⟨x, hx, swap c b ▸ hbx, hax⟩


omit [T2Space X] [PathConnectedSpace X] hu in
private theorem subinterval {p : I → X} (hp : IsEmbedding p) (s t : I) (hst : s ≤ t) :
    IsPathConnected (p '' Icc s t) := by
  let q : Path (p 0) (p 1) := ⟨⟨p, hp.continuous⟩, rfl, rfl⟩
  have h := isPathConnected_range (q.subpath s t).continuous
  rw [Path.range_subpath_of_le q s t hst] at h
  exact h

/-- Initial subarcs are exactly the initial intervals in the parametrization. -/
theorem initial {p : I → X} (hp : IsEmbedding p) (s : I) :
    arc (p 0) (p s) = p '' Icc 0 s := by
  have hs : arc (p 0) (p s) ⊆ p '' Icc 0 s :=
    fun _ h ↦ h _ (subinterval hp _ _ s.property.1) ⟨0, left_mem_Icc.mpr s.property.1, rfl⟩
      ⟨s, right_mem_Icc.mpr s.property.1, rfl⟩
  have h := (connected hu (p 0) (p s)).isConnected.isPreconnected.preimage_of_isClosedMap
    hp.injective hp.continuous.isClosedMap (hs.trans (image_subset_range _ _))
  refine subset_antisymm hs ?_
  rintro _ ⟨t, ht, rfl⟩
  exact h.ordConnected.out (show (0 : I) ∈ p ⁻¹' arc (p 0) (p s) from left _ _)
    (show s ∈ p ⁻¹' arc (p 0) (p s) from right _ _) ht

/-- Splitting an arc at a point leaves just that point in common. -/
theorem split (hb : b ∈ arc a c) (hl : x ∈ arc a b) (hr : x ∈ arc b c) : x = b := by
  by_cases h : a = c
  · rw [h, arc_self] at hb
    have he : b = c := hb
    rw [he, arc_self, mem_singleton_iff] at hr
    exact hr.trans he.symm
  obtain ⟨p, hp, rfl, rfl⟩ := parametrization h
  rw [arc_eq_range hu hp] at hb
  obtain ⟨s, rfl⟩ := hb
  rw [initial hu hp] at hl
  obtain ⟨t, ht, rfl⟩ := hl
  obtain ⟨u, hu', he⟩ := hr _ (subinterval hp s 1 s.property.2)
    ⟨s, left_mem_Icc.mpr s.property.2, rfl⟩ ⟨1, right_mem_Icc.mpr s.property.2, rfl⟩
  exact congrArg p (le_antisymm ht.2 ((hp.injective he) ▸ hu'.1))

theorem between (hx : x ∈ arc a b) (hb : b ∈ arc a c) : b ∈ arc x c := by
  rcases triangle hu x hb with h | h
  · have e := split hu hx h (right _ _)
    rw [e]
    exact left _ _
  · exact h

theorem comparable (ha : a ∈ arc x c) (hb : b ∈ arc x c) :
    a ∈ arc x b ∨ b ∈ arc x a := by
  by_contra! hn
  have h := (triangle hu b ha).resolve_left hn.1
  have k := (triangle hu a hb).resolve_left hn.2
  have he := split hu h (left _ _) k
  exact hn.2 (he.symm ▸ right x b)

/-- A nondegenerate arc has an interior point. -/
theorem exists_between (hne : a ≠ b) : ∃ t, t ∈ arc a b ∧ t ≠ a ∧ t ≠ b := by
  obtain ⟨p, hp, rfl, rfl⟩ := parametrization hne
  obtain ⟨t, ht, ht'⟩ := exists_between (show (0 : I) < 1 by exact zero_lt_one)
  rw [arc_eq_range hu hp]
  exact ⟨p t, mem_range_self _, hp.injective.ne ht.ne', hp.injective.ne ht'.ne⟩

/-- A closed subset of an arc containing the first point has a last point. -/
theorem last {S : Set X} (hs : IsClosed S) (ha : a ∈ S) (hb : S ⊆ arc a b) :
    ∃ z ∈ S, S ⊆ arc a z := by
  by_cases h : a = b
  · subst b
    exact ⟨a, ha, hb⟩
  obtain ⟨p, hp, rfl, rfl⟩ := parametrization h
  obtain ⟨s, hsp, hm⟩ := (hs.preimage hp.continuous).isCompact.exists_isMaxOn ⟨0, ha⟩
    continuousOn_id
  refine ⟨p s, hsp, ?_⟩
  rw [initial hu hp]
  rw [arc_eq_range hu hp] at hb
  intro x hx
  obtain ⟨t, rfl⟩ := hb hx
  exact ⟨t, ⟨t.property.1, hm (show t ∈ p ⁻¹' S from hx)⟩, rfl⟩

end TopologyByExample.ContinuumArcs
