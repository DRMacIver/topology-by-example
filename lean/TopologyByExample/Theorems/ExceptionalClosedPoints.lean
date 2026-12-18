/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.ClosedPointCovering
public import TopologyByExample.Theorems.InseparableActions
public import TopologyByExample.Theorems.CountableDispersionSet

/-!
# Closed point tests with exceptions

A compact point closure either meets an exceptional set or lies entirely
in its complement. If the complement is T₀, the latter alternative supplies
a closed point. Countability of the homeomorphism group makes the exceptional
set finite. A countable dispersion set gives a countable exceptional set.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Topology Filter

namespace TopologyByExample.ExceptionalClosedPoints

variable {X : Type*} [TopologicalSpace X]

/-- A compact point closure can be tested off any set whose removal leaves
a T₀ subspace. The separation condition is stated in the ambient space. -/
public theorem test {E : Set X}
    (h : ∀ a b : X, a ∉ E → b ∉ E → Inseparable a b → a = b)
    (x : X) (hc : IsCompact (closure ({x} : Set X))) :
    ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) ∨ y ∈ E := by
  let K := closure ({x} : Set X)
  by_cases he : ∃ y ∈ K, y ∈ E
  · obtain ⟨y, hy, he⟩ := he
    exact ⟨y, hy, Or.inr he⟩
  have avoid (y : K) : y.val ∉ E := fun hy ↦ he ⟨y, y.property, hy⟩
  have : T0Space K := (t0Space_iff_inseparable K).mpr fun a b hab ↦
    Subtype.ext (h _ _ (avoid a) (avoid b) (hab.map continuous_subtypeVal))
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  have : Nonempty K := ⟨⟨x, subset_closure (mem_singleton x)⟩⟩
  obtain ⟨y, hy⟩ := (hasClosedPoint_of_compactSpace_t0Space (X := K)).exists_isClosed
  refine ⟨y, y.property, Or.inl ?_⟩
  have hK : IsClosed K := isClosed_closure
  simpa only [image_singleton] using hK.isClosedMap_subtypeVal _ hy

private abbrev exceptions (X : Type*) [TopologicalSpace X] :=
  {x : X | ∃ y ≠ x, Inseparable x y}

private theorem testHomeo (x : X) (hc : IsCompact (closure ({x} : Set X))) :
    ∃ y ∈ closure ({x} : Set X), IsClosed ({y} : Set X) ∨ y ∈ exceptions X :=
  test (E := exceptions X)
    (fun _ b ha _ h ↦ Classical.byContradiction fun hn ↦ ha ⟨b, Ne.symm hn, h⟩) x hc

variable [CountableHomeomorphismGroup X]

/-- Finitely many exceptions can be covered before applying the accumulation point test. -/
public theorem compact_of_submetacompact [SubmetacompactSpace X]
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CompactSpace X := by
  have : CountablyCompactSpace X :=
    countablyCompact_of_limitPointCompact_closedPoints HomeoGroups.finite_inseparable_points
      (fun x ↦ testHomeo x (isCompact_closure_singleton_of_submetacompact x)) hl
  exact compactSpace_of_submeta

/-- Local relative compactness also makes point closures compact. -/
public theorem countablyCompact_of_local [LocallyRelativelyCompactSpace X]
    (hl : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) : CountablyCompactSpace X :=
  countablyCompact_of_limitPointCompact_closedPoints HomeoGroups.finite_inseparable_points
    (fun x ↦ testHomeo x (isCompact_closure_singleton_of_locallyRelativelyCompact x)) hl

private theorem compact_of_no_closed_point
    (hc : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (hn : ¬ HasClosedPoint X) : CompactSpace X := by
  refine ⟨isCompact_of_finite_subcover fun U ho hu ↦ ?_⟩
  obtain ⟨t, ht⟩ := (HomeoGroups.finite_inseparable_points (X := X)).isCompact.elim_finite_subcover
    U ho ((subset_univ _).trans hu)
  refine ⟨t, fun x _ ↦ ?_⟩
  obtain ⟨y, hy, he⟩ := testHomeo x (hc x)
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (ht (he.resolve_left fun h ↦ hn ⟨y, h⟩))
  exact mem_iUnion₂.mpr ⟨i, hi, (specializes_iff_mem_closure.mpr hy).mem_open (ho i) hyi⟩

/-- Without closed points every cover is controlled by the finite exceptional set. -/
public theorem compact_of_submetacompact_no_closed_point [SubmetacompactSpace X]
    (hn : ¬ HasClosedPoint X) : CompactSpace X :=
  compact_of_no_closed_point isCompact_closure_singleton_of_submetacompact hn

/-- Without closed points every cover is controlled by the finite exceptional set. -/
public theorem compact_of_local_no_closed_point [LocallyRelativelyCompactSpace X]
    (hn : ¬ HasClosedPoint X) : CompactSpace X :=
  compact_of_no_closed_point isCompact_closure_singleton_of_locallyRelativelyCompact hn


/-- The exceptional set is finite for a countable homeomorphism group. -/
public theorem lindelof_of_countable_homeo [SubmetacompactSpace X]
    (hl : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X :=
  lindelof_of_submetacompact_countableExtent_closedPoints
    HomeoGroups.finite_inseparable_points.countable
    (fun x ↦ testHomeo x (isCompact_closure_singleton_of_submetacompact x)) hl

omit [CountableHomeomorphismGroup X] in
/-- A countable dispersion set is enough for the countable extent test. -/
public theorem lindelof_of_dispersion [SubmetacompactSpace X] [h : HasCountableDispersionSet X]
    (hl : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) : LindelofSpace X := by
  obtain ⟨D, hd, ht⟩ := h.exists_set
  have sep (a b : X) (ha : a ∉ D) (hb : b ∉ D) (he : Inseparable a b) : a = b := by
    have sub : ({a, b} : Set X) ⊆ Dᶜ := insert_subset ha (singleton_subset_iff.mpr hb)
    refine ht _ sub ?_ (by simp) (by simp)
    intro U V hu hv _ hU hV
    have both (W : Set X) (hw : IsOpen W) (hW : (({a,b} : Set X) ∩ W).Nonempty) : a ∈ W := by
      obtain ⟨z, hz, hwz⟩ := hW
      rcases (show z = a ∨ z = b from hz) with rfl | rfl
      · exact hwz
      · exact (he.mem_open_iff hw).mpr hwz
    exact ⟨a, by simp, both U hu hU, both V hv hV⟩
  exact lindelof_of_submetacompact_countableExtent_closedPoints hd
    (fun x ↦ test sep x (isCompact_closure_singleton_of_submetacompact x)) hl

end TopologyByExample.ExceptionalClosedPoints
