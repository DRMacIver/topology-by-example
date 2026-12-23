/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LayeredSpaces

/-!
# Properties of layered topologies

We collect the properties of the layered topology of a spread function `ℓ : X → P`, where `X` is a
nonempty Tychonoff space without isolated points and `P` is a countable partially ordered set with
more than one element in which any two elements are joined by a chain of comparabilities. The
additional hypotheses concern either the order of `P` or the topology of `X` alone.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-! ### Spaces with a spread function -/

section Spread

variable {X P : Type} [TopologicalSpace X] [T2Space X] (ℓ : X → P) [Spread ℓ]

include ℓ in
theorem Spread.countablyCompact [Nonempty P] : CountablyCompactSpace X := by
  refine isCountablyCompact_univ_iff.1
    (isCountablyCompact_iff_infinite_subset_has_accPt.2 fun B _ hB ↦ ?_)
  obtain ⟨p⟩ := ‹Nonempty P›
  obtain ⟨x, -, hx⟩ := Spread.exists_accPt (ℓ := ℓ) B hB p
  exact ⟨x, mem_univ x, hx⟩

include ℓ in
/-- An infinite set has at least two accumulation points, so no sequence of distinct points
converges. -/
theorem Spread.sequentiallyDiscrete [Nontrivial P] : SequentiallyDiscreteSpace X := by
  refine CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete ?_
  rintro ⟨u, x, hu, hx⟩
  obtain ⟨p, hp⟩ := exists_ne (ℓ x)
  obtain ⟨y, hy, hac⟩ := Spread.exists_accPt (ℓ := ℓ) (range u) (infinite_range_of_injective hu) p
  obtain ⟨V, W, hV, hW, hyV, hxW, hd⟩ := t2_separation fun h : y = x ↦ hp (h ▸ hy.symm)
  refine Set.Infinite.of_accPt (hac.nhds_inter (hV.mem_nhds hyV)) ?_
  obtain ⟨N, hN⟩ := (hx.eventually (hW.mem_nhds hxW)).exists_forall_of_atTop
  refine ((finite_lt_nat N).image u).subset ?_
  rintro _ ⟨hz, n, rfl⟩
  exact ⟨n, not_le.1 fun hn ↦ disjoint_left.1 hd hz (hN n hn), rfl⟩

end Spread

namespace LayerBases

/-- An infinite compact subset of an extremally disconnected compact Hausdorff space has at least
`2 ^ 𝔠` points. -/
private theorem finite_of_isCompact {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]
    [ExtremallyDisconnected K] {E : Set K} (hE : IsCompact E) (hc : #E ≤ 𝔠) : E.Finite := by
  by_contra hi
  exact ((two_pow_le_of_infinite_subset hi fun x hx ↦
    hE.isClosed.closure_eq ▸ hx.clusterPt.mem_closure).trans hc).not_gt (cantor _)

variable (K : Type) [TopologicalSpace K] [Ground K]

theorem SmallBase.anticompact : AnticompactSpace (SmallBase K) := by
  refine ⟨fun E hE ↦ ?_⟩
  have h : (Subtype.val '' E : Set K).Finite := finite_of_isCompact
    (hE.image continuous_subtypeVal) (mk_image_le.trans ((mk_set_le E).trans
      (SmallBase.mk_eq K).le))
  exact h.of_finite_image Subtype.val_injective.injOn

theorem SmallBase.extremallyDisconnected : ExtremallyDisconnected (SmallBase K) :=
  TopologyByExample.ExtremallyDisconnected.of_dense (small_base K).choose_spec.2.1

theorem Fan.anticompact : AnticompactSpace (Fan K false) := by
  refine ⟨fun E hE ↦ ?_⟩
  have := noncompact_prod (K := K)
  have hEc : IsCompact (Subtype.val '' E : Set (OnePoint (K × Tail))) :=
    hE.image continuous_subtypeVal
  have h : (Subtype.val '' E : Set (OnePoint (K × Tail))).Finite := by
    by_contra hi
    have h₁ := (fan_exists K false).choose_spec.2.1.two_pow_le_accPt tail_compact
      (Subtype.coe_image_subset _ _) hi
    have h₂ := h₁.trans (mk_le_mk_of_subset fun x hx ↦
      hEc.isClosed.closure_eq ▸ hx.clusterPt.mem_closure)
    exact ((h₂.trans mk_image_le).trans ((mk_set_le E).trans
      (Fan.mk_eq K false).le)).not_gt (cantor _)
  exact h.of_finite_image Subtype.val_injective.injOn

/-- The spaces with a dispersion point, described inside the one-point compactification of the
product. -/
theorem exists_dispersion_graph [CountableChain K] (b : Bool) :
    ∃ (ℓ : OnePoint (K × Tail) → ℤ) (Y : Set (OnePoint (K × Tail))),
      OnePoint.infty ∈ Y ∧
      (∀ k t t', (((k, t) : K × Tail) : OnePoint (K × Tail)) ∈ Y →
        (((k, t') : K × Tail) : OnePoint (K × Tail)) ∈ Y → t = t') ∧
      SpreadOn ℓ Y ∧ Dense Y ∧ PreconnectedSpace Y ∧ HasDispersionPoint Y ∧
      ¬ CountablyTightSpace Y ∧ #Y = fanSize b := by
  have h := (fan_exists K b).choose_spec
  have := h.preconnectedSpace CountableChain.out
  exact ⟨_, _, h.2.1.infty_mem, h.2.1.graph, h.1, h.dense, this, h.2.1.hasDispersionPoint,
    h.not_countablyTight, h.2.2.2⟩

end LayerBases

namespace Layered

variable {X P : Type} [TopologicalSpace X] [T35Space X] [PerfectSpace X] [Nonempty X]
  [PartialOrder P] [Countable P] [ConnectedOrder P] {ℓ : X → P} [Spread ℓ]

/-! ### All layered topologies -/

omit [TopologicalSpace X] [T35Space X] [PerfectSpace X] [PartialOrder P] [Countable P]
  [ConnectedOrder P] [Spread ℓ] in
instance : Nonempty (Layered ℓ) := ‹Nonempty X›.map mk

omit [PerfectSpace X] [Nonempty X] [Countable P] [ConnectedOrder P] [Spread ℓ] in
theorem value_functionallyHausdorff : FunctionallyHausdorffSpace (Layered ℓ) :=
  have : FunctionallyHausdorffSpace X :=
    functionallyHausdorffSpace_of_completelyRegularSpace_of_t0Space
  functionallyHausdorff

omit [Countable P] in
theorem value_not_regular : ¬ RegularSpace (Layered ℓ) := by
  obtain ⟨p, q, h⟩ := ConnectedOrder.exists_lt P
  exact not_regular h.le h.not_ge

omit [Countable P] in
theorem value_nontrivial : Nontrivial (Layered ℓ) :=
  not_subsingleton_iff_nontrivial.1 fun _ ↦ value_not_regular (ℓ := ℓ) inferInstance

omit [PerfectSpace X] [Nonempty X] [Countable P] in
theorem value_anticompact : AnticompactSpace (Layered ℓ) := by
  obtain ⟨p, q, h⟩ := ConnectedOrder.exists_lt P
  exact anticompact h.not_ge

omit [Nonempty X] [Countable P] in
theorem value_pseudocompact : PseudocompactSpace (Layered ℓ) := by
  have := Spread.countablyCompact ℓ
  have : PseudocompactSpace X := .of_countablyCompactSpace
  exact pseudocompact ConnectedOrder.connected

/-! ### Conditions on the order -/

omit [PerfectSpace X] [Nonempty X] [Countable P] [ConnectedOrder P] in
theorem value_countablyCompact (h : ∃ p : P, ∀ q, p ≤ q) : CountablyCompactSpace (Layered ℓ) :=
  h.elim fun _ ↦ countablyCompact

omit [Countable P] [ConnectedOrder P] in
theorem value_not_countablyCompact
    (h : ∃ p : ℕ → P, Injective p ∧ ∀ q, {n | q ≤ p n}.Finite) :
    ¬ CountablyCompactSpace (Layered ℓ) :=
  h.elim fun _ h ↦ not_countablyCompact h.1 h.2

omit [PerfectSpace X] [Nonempty X] [Countable P] [ConnectedOrder P] in
theorem value_countablyParacompact (h : ∃ D : Set P, (∀ q, ∃ p ∈ D, p ≤ q) ∧
    ∀ q, {p ∈ D | ∃ r, p ≤ r ∧ q ≤ r}.Finite) : CountablyParacompactSpace (Layered ℓ) :=
  h.elim fun D h ↦ countablyParacompact D h.1 h.2

omit [Countable P] [ConnectedOrder P] in
theorem value_not_countablyMetacompact (h : ∃ (t : P) (Q : ℕ → Set P),
    (∀ n, IsUpperSet (Q n)) ∧ Monotone Q ∧ (∀ p, ∃ n, p ∈ Q n) ∧ ∀ n, ∃ p ≤ t, p ∉ Q n) :
    ¬ CountablyMetacompactSpace (Layered ℓ) := by
  obtain ⟨t, Q, h₁, h₂, h₃, h₄⟩ := h
  exact not_countablyMetacompact (t := t) h₁ h₂ h₃ h₄

omit [Countable P] in
theorem value_not_metacompact (h : ∃ p : P, IsMin p) : ¬ MetacompactSpace (Layered ℓ) := by
  obtain ⟨p, hp⟩ := h
  obtain ⟨q, hq⟩ := exists_ne p
  exact not_metacompact hp fun h ↦ hq (hp.eq_of_le h)

omit [Countable P] in
theorem value_not_lindelof (h : ∃ p : P, IsMin p) : ¬ LindelofSpace (Layered ℓ) := by
  obtain ⟨p, hp⟩ := h
  obtain ⟨q, hq⟩ := exists_ne p
  exact not_lindelof hp fun h ↦ hq (hp.eq_of_le h)

omit [Countable P] [ConnectedOrder P] in
theorem value_secondCategory (h : ∃ p : P, IsMax p) : ¬ IsMeagre (univ : Set (Layered ℓ)) :=
  h.elim fun _ ↦ secondCategory

omit [Countable P] [ConnectedOrder P] in
theorem value_not_semiregular (h : ∃ p q : P, ¬ p ≤ q ∧ ∀ r, q ≤ r → ∃ s, p ≤ s ∧ r ≤ s) :
    ¬ SemiregularSpace (Layered ℓ) := by
  obtain ⟨p, q, h, h'⟩ := h
  exact not_semiregular h h'

omit [Countable P] [ConnectedOrder P] in
theorem value_not_extremallyDisconnected
    (h : ∃ p q r : P, p ≤ q ∧ p ≤ r ∧ ∀ s, q ≤ s → ¬ r ≤ s) :
    ¬ ExtremallyDisconnected (Layered ℓ) := by
  obtain ⟨p, q, r, hq, hr, h⟩ := h
  exact not_extremallyDisconnected hq hr h

/-! ### Conditions on the space -/

omit [Nonempty X] [Countable P] in
theorem value_hasDispersionPoint [HasDispersionPoint X] : HasDispersionPoint (Layered ℓ) :=
  hasDispersionPoint ConnectedOrder.connected

omit [TopologicalSpace X] [T35Space X] [PerfectSpace X] [Nonempty X] [PartialOrder P]
  [Countable P] [ConnectedOrder P] [Spread ℓ] in
theorem mk_eq : #(Layered ℓ) = #X := mk_congr (equiv ℓ)

end Layered

end TopologyByExample
