/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.FinitePosetDimension
public import TopologyByExample.Slices.FiniteT0.DecideOrder
public import TopologyByExample.Slices.FiniteT0.UpperBoundOrder

/-!
# Elementary valid clauses over the projected finite T₀ coordinates

Twenty-two valid clauses over the projected finite T₀ coordinates relating the size of the
space, discreteness, the separation properties and the connectedness properties. Each follows
from the order characterisations of these properties in a finite partial order with the
topology of upper sets: for instance a discrete order has no strict comparabilities, a
hereditarily connected finite order is a chain and so has a single maximal point, and an
ultraconnected finite order has a single minimal point and so is normal.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.UpperBound

open Set Topology

/-- A discrete space is not almost discrete. -/
theorem clause_discrete_almostDiscrete : ClauseValid [(0, false), (4, false)] := by
  intro X _ _ _
  clause_simp
  refine not_or_of_imp fun _ h ↦ ?_
  obtain ⟨p, hp, -⟩ := h.exists_not_isOpen_singleton
  exact hp (isOpen_discrete _)

/-- A discrete space is completely normal. -/
theorem clause_discrete_completelyNormal : ClauseValid [(0, false), (9, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine not_or_of_imp fun h ↦ ?_
    have hd := FiniteT0.discreteTopology_iff_le_eq.1 h
    exact FiniteT0.completelyNormalSpace_iff_comparable_below.2 fun x a b ha hb ↦
      Or.inl ((hd _ _ ha).trans (hd _ _ hb).symm).le

/-- A discrete space is semiregular. -/
theorem clause_discrete_semiregular : ClauseValid [(0, false), (10, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine not_or_of_imp fun h ↦ ?_
    have hd := FiniteT0.discreteTopology_iff_le_eq.1 h
    refine FiniteT0.semiregularSpace_iff_common_upper_bounds.2 fun x y hxy ↦ ?_
    obtain ⟨w, hxw, hyw⟩ := hxy y le_rfl
    exact ((hd _ _ hxw).trans (hd _ _ hyw).symm).le

/-- A discrete space is extremally disconnected. -/
theorem clause_discrete_extremallyDisconnected : ClauseValid [(0, false), (11, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine not_or_of_imp fun h ↦ ?_
    have hd := FiniteT0.discreteTopology_iff_le_eq.1 h
    exact FiniteT0.extremallyDisconnected_iff_unique_maximum_above.2 fun x a b _ _ ha hb ↦
      (hd _ _ ha).symm.trans (hd _ _ hb)

/-- A uniquely homogeneous finite T₀ space is discrete. -/
theorem clause_uniquelyHomogeneous_discrete : ClauseValid [(0, true), (5, false)] := by
  intro X _ _ _
  clause_simp
  exact (not_or_of_imp fun h ↦ (uniquelyHomogeneousSpace_iff.1 h).1).symm

/-- An indiscrete T₀ space has at most one point, so it is uniquely homogeneous. -/
theorem clause_indiscrete_uniquelyHomogeneous : ClauseValid [(1, false), (5, true)] := by
  intro X _ _ _
  clause_simp
  refine not_or_of_imp fun h ↦ ?_
  have := FiniteT0.indiscreteTopology_iff_subsingleton.1 h
  refine uniquelyHomogeneousSpace_iff.2 ⟨inferInstance, ?_⟩
  exact (Finite.card_le_one_iff_subsingleton.2 this).trans (by norm_num)

/-- An indiscrete T₀ space has at most one point, so it is biconnected. -/
theorem clause_indiscrete_biconnected : ClauseValid [(1, false), (17, true)] := by
  intro X _ _ _
  clause_simp
  refine not_or_of_imp fun h ↦ ?_
  have hs := FiniteT0.indiscreteTopology_iff_subsingleton.1 h
  let : PartialOrder X := specializationOrder X
  let : Topology.IsUpperSet X := FiniteT0.isUpperSet_specializationOrder X
  exact biconnectedSpace_iff.2
    ⟨inferInstance, Or.inl ((Finite.card_le_one_iff_subsingleton.2 hs).trans (by norm_num))⟩

/-- The empty space is indiscrete. -/
theorem clause_empty_indiscrete : ClauseValid [(1, true), (2, false)] := by
  intro X _ _ _
  clause_simp
  refine (not_or_of_imp fun h ↦ ?_).symm
  exact FiniteT0.indiscreteTopology_iff_subsingleton.2 (by have := h; infer_instance)

/-- A one-point space is indiscrete. -/
theorem clause_sizeOne_indiscrete : ClauseValid [(1, true), (3, false)] := by
  intro X _ _ _
  clause_simp
  refine (not_or_of_imp fun h ↦ ?_).symm
  exact FiniteT0.indiscreteTopology_iff_subsingleton.2
    (Finite.card_le_one_iff_subsingleton.1 h.le)

/-- A space with a dispersion point is nonempty. -/
theorem clause_empty_dispersion : ClauseValid [(2, false), (18, false)] := by
  intro X _ _ _
  clause_simp
  refine not_or_of_imp fun h hd ↦ ?_
  obtain ⟨p, -⟩ := hd.exists_point
  exact h.false p

/-- A one-point space has a dispersion point. -/
theorem clause_sizeOne_dispersion : ClauseValid [(3, false), (18, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine not_or_of_imp fun h ↦ ?_
    have hs : Subsingleton α := Finite.card_le_one_iff_subsingleton.1 h.le
    obtain ⟨p⟩ : Nonempty α := (Nat.card_pos_iff.1 (h ▸ Nat.one_pos)).1
    exact hasDispersionPoint_iff.2 ⟨inferInstance, p, fun x _ hx _ _ ↦ absurd (hs.elim x p) hx⟩

/-- An almost discrete finite T₀ space is completely normal. -/
theorem clause_almostDiscrete_completelyNormal : ClauseValid [(4, false), (9, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine not_or_of_imp fun h ↦ ?_
    obtain ⟨p, -, hp⟩ := almostDiscreteSpace_iff_isMax.1 h
    have key (a x : α) (hax : a ≤ x) : a = x ∨ a = p := by
      by_cases hap : a = p
      · exact Or.inr hap
      · exact Or.inl ((hp a hap).eq_of_le hax)
    refine FiniteT0.completelyNormalSpace_iff_comparable_below.2 fun x a b ha hb ↦ ?_
    rcases key a x ha with rfl | rfl
    · exact Or.inr hb
    rcases key b x hb with rfl | rfl
    · exact Or.inl ha
    · exact Or.inl le_rfl

/-- A normal finite T₀ space has covering dimension at most one. -/
theorem clause_normal_dimAtMostOne : ClauseValid [(8, false), (12, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine not_or_of_imp fun h ↦ ?_
    have hn := FiniteT0.normalSpace_iff_unique_minimum_below.1 h
    refine dimAtMostOneSpace_iff.2 fun x ↦ ?_
    have hsub : (minimalBelow x).Subsingleton := fun a ha b hb ↦ hn x a b ha.1 hb.1 ha.2 hb.2
    exact (Set.ncard_le_one_iff_subsingleton.2 hsub).trans (by norm_num)

/-- A completely normal space is normal. -/
theorem clause_completelyNormal_normal : ClauseValid [(8, true), (9, false)] := by
  intro X _ _ _
  clause_simp
  exact (not_or_of_imp fun h ↦ by have := h; infer_instance).symm

/-- An ultraconnected space is normal. -/
theorem clause_ultraconnected_normal : ClauseValid [(8, true), (16, false)] := by
  intro X _ _ _
  clause_simp
  exact (not_or_of_imp fun h ↦ by have := h; infer_instance).symm

/-- A hereditarily connected finite T₀ space is completely normal. -/
theorem clause_hereditarilyConnected_completelyNormal : ClauseValid [(9, true), (14, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine (not_or_of_imp fun h ↦ ?_).symm
    have hc := FiniteT0.hereditarilyConnectedSpace_iff_comparable.1 h
    exact FiniteT0.completelyNormalSpace_iff_comparable_below.2 fun _ a b _ _ ↦ hc a b

/-- A hyperconnected finite T₀ space is extremally disconnected. -/
theorem clause_hyperconnected_extremallyDisconnected : ClauseValid [(11, true), (15, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine (not_or_of_imp fun h ↦ ?_).symm
    have hm := FiniteT0.preirreducibleSpace_iff_maxima_subsingleton.1 h
    exact FiniteT0.extremallyDisconnected_iff_unique_maximum_above.2 fun _ a b ha hb _ _ ↦
      hm ha hb

/-- A hyperconnected space is connected. -/
theorem clause_hyperconnected_connected : ClauseValid [(13, true), (15, false)] := by
  intro X _ _ _
  clause_simp
  exact (not_or_of_imp fun h ↦ by have := h; infer_instance).symm

/-- An ultraconnected space is connected. -/
theorem clause_ultraconnected_connected : ClauseValid [(13, true), (16, false)] := by
  intro X _ _ _
  clause_simp
  exact (not_or_of_imp fun h ↦ by have := h; infer_instance).symm

/-- A biconnected space is connected. -/
theorem clause_biconnected_connected : ClauseValid [(13, true), (17, false)] := by
  intro X _ _ _
  clause_simp
  exact (not_or_of_imp fun h ↦ by have := h; infer_instance).symm

/-- A hereditarily connected finite T₀ space is hyperconnected. -/
theorem clause_hereditarilyConnected_hyperconnected : ClauseValid [(14, false), (15, true)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine not_or_of_imp fun h ↦ ?_
    have hc := FiniteT0.hereditarilyConnectedSpace_iff_comparable.1 h
    refine FiniteT0.preirreducibleSpace_iff_maxima_subsingleton.2 fun a ha b hb ↦ ?_
    rcases hc a b with hab | hba
    · exact ha.eq_of_le hab
    · exact (hb.eq_of_le hba).symm

/-- A space with a dispersion point is biconnected. -/
theorem clause_dispersion_biconnected : ClauseValid [(17, true), (18, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    refine (not_or_of_imp fun h ↦ ?_).symm
    obtain ⟨hc, hp⟩ := hasDispersionPoint_iff.1 h
    exact biconnectedSpace_iff.2 ⟨hc, Or.inr hp⟩

end TopologyByExample.FinitePoset.UpperBound
