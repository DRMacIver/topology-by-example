/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.BundlePart01
public import TopologyByExample.Slices.FiniteT0.BundlePart04
public import TopologyByExample.Slices.FiniteT0.BundlePart05

/-!
# `TopologyByExample.Slices.FiniteT0.UpperBoundMaps`

Finite T₀ upper-bound self-map and exclusion clauses.

This file was refactored by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Slices.FiniteT0.UpperBoundMaps
section _Consolidated_001

/-!
# Valid clauses about self-maps of finite T₀ spaces

Eight valid clauses over the projected finite T₀ coordinates involving self-maps and
homeomorphisms.

Several hold in every topological space: a rigid space has an abelian homeomorphism group, the
fixed-point property implies the homeomorphism fixed-point property and connectedness (a
nontrivial clopen set `U` gives the fixed-point-free continuous map sending `U` to a point
outside it and its complement to a point inside it), a rigid nonempty space has the
homeomorphism fixed-point property, and so does an almost discrete space, since a homeomorphism
sends its only non-isolated point to a non-isolated point.

The others use the specialization order. An order automorphism of a finite chain fixes every
point, so a hereditarily connected finite T₀ space is rigid. In a completely normal, semiregular
finite T₀ space that is not discrete, a point `p` maximal among the non-maximal points lies
below two maximal points, and exchanging them is an order automorphism (`exists_swap`), so the
space is not rigid. The last clause is
`discreteTopology_of_not_homeomorphismFixedPointProperty`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset

open Set Topology

section Order

variable {α : Type*} [PartialOrder α]

/-- An order automorphism of a finite chain is the identity. -/
theorem orderRigid_of_comparable [Finite α] (h : ∀ a b : α, a ≤ b ∨ b ≤ a) :
    OrderRigid α := by
  intro e he a
  rcases h (e a) a with hle | hle
  · exact he.eq_of_apply_le hle
  · have := he.symm.eq_of_apply_le (p := e a) (by simpa only [Equiv.symm_apply_apply] using hle)
    rw [Equiv.symm_apply_apply] at this
    exact this.symm

/-- In a finite poset where any two points below a common point are comparable and the
semiregularity test holds, a strict comparability gives two distinct points whose exchange is an
order automorphism. -/
theorem exists_swap [Finite α] [DecidableEq α]
    (hcn : ∀ x a b : α, a ≤ x → b ≤ x → a ≤ b ∨ b ≤ a)
    (hsr : ∀ x y : α, (∀ z, y ≤ z → ∃ w, x ≤ w ∧ z ≤ w) → x ≤ y)
    {a b : α} (hab : a < b) : ∃ c d : α, c ≠ d ∧ PreservesOrder (Equiv.swap c d) := by
  classical
  obtain ⟨p, -, hp⟩ := Finite.exists_le_maximal (p := fun x : α ↦ ¬ IsMax x) (a := a)
    (not_isMax_iff.2 ⟨b, hab⟩)
  have hmax (q : α) (hpq : p < q) : IsMax q := by
    by_contra hq
    exact hpq.not_ge (hp.2 hq hpq.le)
  have hbelow (c : α) (hpc : p < c) (z : α) (hzc : z < c) : z ≤ p := by
    rcases hcn c z p hzc.le hpc.le with h | h
    · exact h
    · rcases h.eq_or_lt with h | h
      · exact h.ge
      · exact absurd hzc ((hmax z h).not_lt)
  obtain ⟨c, hpc⟩ := not_isMax_iff.1 hp.1
  obtain ⟨d, hpd, hdc⟩ : ∃ d, p < d ∧ d ≠ c := by
    by_contra! h
    refine hpc.not_ge (hsr c p fun z hz ↦ ⟨c, le_rfl, ?_⟩)
    rcases hz.eq_or_lt with rfl | hz
    · exact hpc.le
    · exact (h z hz).le
  have hmono (x y : α) (hxy : x ≤ y) : Equiv.swap c d x ≤ Equiv.swap c d y := by
    by_cases hxc : x = c
    · rw [hxc] at hxy ⊢
      rw [← (hmax c hpc).eq_of_le hxy]
    by_cases hxd : x = d
    · rw [hxd] at hxy ⊢
      rw [← (hmax d hpd).eq_of_le hxy]
    rw [Equiv.swap_apply_of_ne_of_ne hxc hxd]
    by_cases hyc : y = c
    · rw [hyc] at hxy ⊢
      rw [Equiv.swap_apply_left]
      exact (hbelow c hpc x (hxy.lt_of_ne hxc)).trans hpd.le
    by_cases hyd : y = d
    · rw [hyd] at hxy ⊢
      rw [Equiv.swap_apply_right]
      exact (hbelow d hpd x (hxy.lt_of_ne hxd)).trans hpc.le
    rwa [Equiv.swap_apply_of_ne_of_ne hyc hyd]
  exact ⟨c, d, hdc.symm, fun x y ↦ ⟨fun h ↦ by simpa using hmono _ _ h, hmono x y⟩⟩

end Order

namespace UpperBound

/-- A rigid space has an abelian homeomorphism group. -/
theorem abelianHomeomorphismGroup_of_rigidSpace (X : Type*) [TopologicalSpace X]
    [h : RigidSpace X] : AbelianHomeomorphismGroup X :=
  ⟨fun f g ↦ by rw [h.out f, h.out g]⟩

/-- The fixed-point property implies the homeomorphism fixed-point property. -/
theorem homeomorphismFixedPointProperty_of_fixedPointProperty (X : Type*) [TopologicalSpace X]
    [h : FixedPointProperty X] : HomeomorphismFixedPointProperty X :=
  ⟨fun e ↦ h.out e e.continuous⟩

/-- A space with the fixed-point property is preconnected. -/
theorem preconnectedSpace_of_fixedPointProperty (X : Type*) [TopologicalSpace X]
    [h : FixedPointProperty X] : PreconnectedSpace X := by
  classical
  rw [preconnectedSpace_iff_clopen]
  intro U hU
  by_contra hne
  push Not at hne
  obtain ⟨a, ha⟩ := hne.1
  obtain ⟨b, hb⟩ : ∃ b, b ∉ U := by
    by_contra! hall
    exact hne.2 (eq_univ_of_forall hall)
  obtain ⟨x, hx⟩ := h.out (fun x ↦ if x ∈ U then b else a)
    (continuous_piecewise (by simp [hU.frontier_eq]) continuousOn_const continuousOn_const)
  by_cases hxU : x ∈ U
  · simp only [hxU, ite_true] at hx
    exact hb (hx ▸ hxU)
  · simp only [hxU, ite_false] at hx
    exact hxU (hx ▸ ha)

/-- A rigid nonempty space has the homeomorphism fixed-point property. -/
theorem homeomorphismFixedPointProperty_of_rigidSpace (X : Type*) [TopologicalSpace X]
    [h : RigidSpace X] [Nonempty X] : HomeomorphismFixedPointProperty X :=
  ⟨fun e ↦ ⟨Classical.arbitrary X, by rw [h.out e]; rfl⟩⟩

/-- An almost discrete space has the homeomorphism fixed-point property: a homeomorphism sends
the only non-isolated point to a non-isolated point. -/
theorem homeomorphismFixedPointProperty_of_almostDiscreteSpace (X : Type*) [TopologicalSpace X]
    [h : AlmostDiscreteSpace X] : HomeomorphismFixedPointProperty X := by
  obtain ⟨p, hp, hother⟩ := h.exists_not_isOpen_singleton
  refine ⟨fun e ↦ ⟨p, by_contra fun hne ↦ hp ?_⟩⟩
  have hpre : e ⁻¹' {e p} = {p} := by
    ext x
    simp [e.injective.eq_iff]
  exact hpre ▸ (hother _ hne).preimage e.continuous

/-- An almost discrete finite T₀ space has the homeomorphism fixed-point property. -/
theorem clause_almostDiscrete_hfpp : ClauseValid [(4, false), (20, true)] := by
  intro X _ _ _
  clause_simp
  by_cases h : AlmostDiscreteSpace X
  · exact Or.inr (homeomorphismFixedPointProperty_of_almostDiscreteSpace X)
  · exact Or.inl h

/-- A rigid finite T₀ space has an abelian homeomorphism group. -/
theorem clause_rigid_abelian : ClauseValid [(6, false), (7, true)] := by
  intro X _ _ _
  clause_simp
  by_cases h : RigidSpace X
  · exact Or.inr (abelianHomeomorphismGroup_of_rigidSpace X)
  · exact Or.inl h

/-- A hereditarily connected finite T₀ space is rigid. -/
theorem clause_hereditarilyConnected_rigid : ClauseValid [(6, true), (14, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    by_cases h : HereditarilyConnectedSpace α
    · exact Or.inl (rigidSpace_iff.2 (orderRigid_of_comparable
        (FiniteT0.hereditarilyConnectedSpace_iff_comparable.1 h)))
    · exact Or.inr h

/-- A finite T₀ space with the fixed-point property is connected. -/
theorem clause_fpp_connected : ClauseValid [(13, true), (19, false)] := by
  intro X _ _ _
  clause_simp
  by_cases h : FixedPointProperty X
  · exact Or.inl (preconnectedSpace_of_fixedPointProperty X)
  · exact Or.inr h

/-- The fixed-point property implies the homeomorphism fixed-point property. -/
theorem clause_fpp_hfpp : ClauseValid [(19, false), (20, true)] := by
  intro X _ _ _
  clause_simp
  by_cases h : FixedPointProperty X
  · exact Or.inr (homeomorphismFixedPointProperty_of_fixedPointProperty X)
  · exact Or.inl h

/-- A rigid finite T₀ space that is not indiscrete has the homeomorphism fixed-point
property. -/
theorem clause_rigid_indiscrete_hfpp : ClauseValid [(1, true), (6, false), (20, true)] := by
  intro X _ _ _
  clause_simp
  by_cases hX : Nonempty X
  · by_cases h : RigidSpace X
    · exact Or.inr (Or.inr (homeomorphismFixedPointProperty_of_rigidSpace X))
    · exact Or.inr (Or.inl h)
  · rw [not_nonempty_iff] at hX
    exact Or.inl inferInstance

/-- A completely normal, semiregular, rigid finite T₀ space is discrete. -/
theorem clause_completelyNormal_semiregular_rigid_discrete :
    ClauseValid [(0, true), (6, false), (9, false), (10, false)] :=
  ClauseValid.of_poset fun α _ _ _ _ ↦ by
    clause_simp
    classical
    by_contra! h
    obtain ⟨hd, hr, hcn, hsr⟩ := h
    rw [FiniteT0.discreteTopology_iff_le_eq] at hd
    push Not at hd
    obtain ⟨a, b, hab, hne⟩ := hd
    obtain ⟨c, d, hcd, hswap⟩ := exists_swap
      (FiniteT0.completelyNormalSpace_iff_comparable_below.1 hcn)
      (FiniteT0.semiregularSpace_iff_common_upper_bounds.1 hsr) (hab.lt_of_ne hne)
    have := rigidSpace_iff.1 hr _ hswap c
    rw [Equiv.swap_apply_left] at this
    exact hcd this.symm

/-- A completely normal, semiregular finite T₀ space with an abelian homeomorphism group is
discrete or has the homeomorphism fixed-point property. -/
theorem clause_completelyNormal_semiregular_abelian_hfpp :
    ClauseValid [(0, true), (7, false), (9, false), (10, false), (20, true)] := by
  intro X _ _ _
  clause_simp
  by_contra! h
  obtain ⟨hd, ha, hcn, hsr, hh⟩ := h
  have := ha
  have := hcn
  have := hsr
  exact hd (discreteTopology_of_not_homeomorphismFixedPointProperty X hh)

end UpperBound

end TopologyByExample.FinitePoset

end

end _Consolidated_001

-- Source: TopologyByExample.Slices.FiniteT0.UpperBoundClauses
section _Consolidated_002

/-!
# At most 230 projected finite T₀ rows

Each of the 52 clauses is valid for all finite T₀ spaces. Together with the
decision tree this bounds the number of realised projections.

Generated by `tools/gen_finite_t0_upper_bound.py`.
The generator was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.FinitePoset.UpperBound

open Slices.Sparse

private theorem forall_cons {P : List (Slices.Sparse.Literal 23) → Prop}
    {a : List (Slices.Sparse.Literal 23)} {l : List (List (Slices.Sparse.Literal 23))}
    (ha : P a) (hl : ∀ x ∈ l, P x) : ∀ x ∈ a :: l, P x :=
  List.forall_mem_cons.mpr ⟨ha, hl⟩

/-- Every clause of the upper bound is valid for finite T₀ spaces. -/
theorem upperClauses_valid : ∀ cl ∈ upperClauses, ClauseValid cl :=
  forall_cons clause_discrete_almostDiscrete <|
  forall_cons clause_discrete_completelyNormal <|
  forall_cons clause_discrete_semiregular <|
  forall_cons clause_discrete_extremallyDisconnected <|
  forall_cons clause_uniquelyHomogeneous_discrete <|
  forall_cons clause_indiscrete_uniquelyHomogeneous <|
  forall_cons clause_indiscrete_biconnected <|
  forall_cons clause_empty_indiscrete <|
  forall_cons clause_sizeOne_indiscrete <|
  forall_cons clause_empty_dispersion <|
  forall_cons clause_empty_eulerZero <|
  forall_cons clause_sizeOne_dispersion <|
  forall_cons clause_almostDiscrete_completelyNormal <|
  forall_cons clause_almostDiscrete_hfpp <|
  forall_cons clause_uniquelyHomogeneous_abelian <|
  forall_cons clause_rigid_abelian <|
  forall_cons clause_hereditarilyConnected_rigid <|
  forall_cons clause_normal_dimAtMostOne <|
  forall_cons clause_completelyNormal_normal <|
  forall_cons clause_ultraconnected_normal <|
  forall_cons clause_hereditarilyConnected_completelyNormal <|
  forall_cons clause_hyperconnected_extremallyDisconnected <|
  forall_cons clause_hyperconnected_connected <|
  forall_cons clause_ultraconnected_connected <|
  forall_cons clause_biconnected_connected <|
  forall_cons clause_fpp_connected <|
  forall_cons clause_hereditarilyConnected_hyperconnected <|
  forall_cons clause_dispersion_biconnected <|
  forall_cons clause_fpp_hfpp <|
  forall_cons clause_discrete_hfpp_sizeOne <|
  forall_cons clause_discrete_abelian_uniquelyHomogeneous <|
  forall_cons clause_normal_eulerZero_discrete <|
  forall_cons clause_semiregular_extremallyDisconnected_discrete <|
  forall_cons clause_extremallyDisconnected_discrete_hSpace <|
  forall_cons clause_rigid_indiscrete_hfpp <|
  forall_cons clause_normal_empty_hSpace <|
  forall_cons clause_extremallyDisconnected_eulerZero_empty <|
  forall_cons clause_almostDiscrete_semiregular_extremallyDisconnected <|
  forall_cons clause_almostDiscrete_ultraconnected_dispersion <|
  forall_cons clause_biconnected_almostDiscrete_extremallyDisconnected <|
  forall_cons clause_dispersion_rigid_hereditarilyConnected <|
  forall_cons clause_dispersion_abelian_dimAtMostOne <|
  forall_cons clause_normal_connected_ultraconnected <|
  forall_cons clause_completelyNormal_hyperconnected_hereditarilyConnected <|
  forall_cons clause_biconnected_completelyNormal_dispersion <|
  forall_cons clause_extremallyDisconnected_connected_hyperconnected <|
  forall_cons clause_connected_hSpace_fpp <|
  forall_cons clause_connected_hSpace_eulerZero <|
  forall_cons clause_normal_dispersion_discrete_almostDiscrete <|
  forall_cons clause_completelyNormal_semiregular_rigid_discrete <|
  forall_cons clause_dispersion_dimAtMostOne_abelian_normal <|
  forall_cons clause_completelyNormal_semiregular_abelian_hfpp <|
  fun _ h ↦ absurd h List.not_mem_nil

/-- **At most 230 projected rows are realised by finite T₀ spaces.** -/
theorem ncard_realisedProjections_le : realisedProjections.ncard ≤ 230 :=
  ncard_realisedProjections_le_of_valid upperClauses_valid

end TopologyByExample.FinitePoset.UpperBound

end

end _Consolidated_002

