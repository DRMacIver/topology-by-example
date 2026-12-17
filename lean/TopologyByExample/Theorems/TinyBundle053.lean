/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Order.Compact
public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.SparseTwin025
public import TopologyByExample.Theorems.TinyBundle004
public import TopologyByExample.Theorems.TinyBundle050
public import TopologyByExample.Theorems.TinyBundle051
public import TopologyByExample.Theorems.TinyBundle052

/-!
# `TopologyByExample.Theorems.TinyBundle053`

Antichain bundle of 6 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ArcLikeCharacterization
section _Consolidated_001

/-!
# Arc-likeness and onto interval inverse limits

In a compact metric model of an interval inverse limit, projection fibers
become uniformly small. Otherwise compactness gives distinct points agreeing
in every coordinate. This supplies the converse to the constructed inverse
sequence representation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval
open TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.ArcLike

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Projection fibers shrink in every compact metric model of an interval inverse limit. -/
theorem exists_smallFibers_projection (f : ℕ → C(I, I))
    (e : X ≃ₜ Limit (X := fun _ ↦ I) f) {ε : ℝ} (hε : 0 < ε) :
    ∃ n, HasSmallFibers (fun x ↦ projection (X := fun _ ↦ I) f n (e x)) ε := by
  classical
  by_contra h
  have hfail : ∀ n, ∃ x y, projection (X := fun _ ↦ I) f n (e x) =
      projection (X := fun _ ↦ I) f n (e y) ∧ ε ≤ dist x y := by
    simpa only [HasSmallFibers, not_exists, not_forall, not_lt, exists_prop] using h
  let F : ℕ → Set (X × X) := fun n ↦ {p | ε ≤ dist p.1 p.2 ∧
    projection (X := fun _ ↦ I) f n (e p.1) = projection (X := fun _ ↦ I) f n (e p.2)}
  have hclosed (n : ℕ) : IsClosed (F n) :=
    (isClosed_le continuous_const (continuous_fst.dist continuous_snd)).inter
      (isClosed_eq ((projection (X := fun _ ↦ I) f n).continuous.comp
        (e.continuous.comp continuous_fst)) ((projection (X := fun _ ↦ I) f n).continuous.comp
        (e.continuous.comp continuous_snd)))
  have hne (n : ℕ) : (F n).Nonempty := by
    obtain ⟨x, y, he, hd⟩ := hfail n
    exact ⟨(x, y), hd, he⟩
  have hmono : Antitone F := by
    intro n m hnm p hp
    exact ⟨hp.1, projection_eq_of_le (X := fun _ ↦ I) f hnm hp.2⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    F hmono.directed_ge hne (fun n ↦ (hclosed n).isCompact) hclosed
  have he : e p.1 = e p.2 := by
    apply Subtype.ext
    funext n
    exact (mem_iInter.mp hp n).2
  have hd := (mem_iInter.mp hp 0).1
  rw [e.injective he, dist_self] at hd
  exact not_le_of_gt hε hd

/-- An onto interval inverse-limit representation gives arbitrarily small-fiber interval maps. -/
theorem hasIntervalMaps_of_inverse_limit_homeomorph (f : ℕ → C(I, I))
    (hf : ∀ n, Function.Surjective (f n)) (e : X ≃ₜ Limit (X := fun _ ↦ I) f) :
    HasIntervalMaps X := by
  intro ε hε
  obtain ⟨n, hn⟩ := exists_smallFibers_projection f e hε
  exact ⟨(projection (X := fun _ ↦ I) f n).comp e.toContinuousMap,
    (surjective_projection (X := fun _ ↦ I) f hf n).comp e.surjective, hn⟩

/-- Arc-likeness is equivalent to an actual interval inverse-limit representation
with onto bonds. -/
theorem hasIntervalMaps_iff_onto_inverse_limit : HasIntervalMaps X ↔
    ∃ f : ℕ → C(I, I), (∀ n, Function.Surjective (f n)) ∧
      Nonempty (X ≃ₜ Limit (X := fun _ ↦ I) f) := by
  refine ⟨HasIntervalMaps.exists_onto_inverse_limit_homeomorph, ?_⟩
  rintro ⟨f, hf, ⟨e⟩⟩
  exact hasIntervalMaps_of_inverse_limit_homeomorph f hf e

/-- Pairwise small fibers and strict fiber-diameter bounds give the same arc-like condition. -/
theorem hasIntervalMaps_iff_fiber_diameter : HasIntervalMaps X ↔
    ∀ ε > 0, ∃ g : C(X, I), Function.Surjective g ∧
      ∀ t, Metric.diam (g ⁻¹' {t}) < ε := by
  constructor
  · intro hX ε hε
    obtain ⟨g, hg, hsmall⟩ := hX (ε / 2) (half_pos hε)
    refine ⟨g, hg, fun t ↦ lt_of_le_of_lt ?_ (half_lt_self hε)⟩
    apply Metric.diam_le_of_forall_dist_le (half_pos hε).le
    intro x hx y hy
    exact (hsmall x y ((mem_singleton_iff.mp hx).trans (mem_singleton_iff.mp hy).symm)).le
  · intro h ε hε
    obtain ⟨g, hg, hdiam⟩ := h ε hε
    refine ⟨g, hg, fun x y he ↦ ?_⟩
    have hb : Bornology.IsBounded (g ⁻¹' {g x}) :=
      isCompact_univ.isBounded.subset (subset_univ _)
    exact (Metric.dist_le_diam_of_mem hb (by simp) (by simp [he])).trans_lt (hdiam (g x))

/-- Arbitrarily fine onto interval maps on a compact metric space force connectedness. -/
theorem HasIntervalMaps.connectedSpace (hX : HasIntervalMaps X) : ConnectedSpace X := by
  obtain ⟨f, ⟨e⟩⟩ := hX.exists_inverse_limit_homeomorph
  exact e.symm.surjective.connectedSpace e.symm.continuous

omit [CompactSpace X] in
/-- An onto interval map prevents degeneration to an empty space or a singleton. -/
theorem HasIntervalMaps.nontrivial (hX : HasIntervalMaps X) : Nontrivial X := by
  obtain ⟨g, hg, _⟩ := hX 1 zero_lt_one
  obtain ⟨x, hx⟩ := hg 0
  obtain ⟨y, hy⟩ := hg 1
  refine ⟨⟨x, y, fun he ↦ ?_⟩⟩
  exact zero_ne_one (hx.symm.trans ((congrArg g he).trans hy))

/-- The arc-like interval-map condition on a compact metric space produces
a nondegenerate continuum. -/
theorem HasIntervalMaps.continuum (hX : HasIntervalMaps X) : ConnectedSpace X ∧ Nontrivial X :=
  ⟨hX.connectedSpace, hX.nontrivial⟩

end TopologyByExample.ArcLike
end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.BetaNatRemainder
section _Consolidated_002

/-!
# The Stone–Čech remainder of the natural numbers

These definitions were written by Antigravity (Google's AI model) and factored out by
Codex (OpenAI's AI model) under the direction of David R. MacIver, who reviews this file
and is responsible for it.
-/

@[expose] public section

open TopologyByExample.SetTheory
open scoped Cardinal

namespace TopologyByExample.OpenProblems

universe u

/-- The Stone–Čech remainder `ℕ* = βℕ \ ℕ`, realized as the subspace of free ultrafilters on
`ℕ` inside `Ultrafilter ℕ`. -/
abbrev BetaNatRemainder : Type :=
  {U : Ultrafilter ℕ // IsFreeUltrafilter U}

end TopologyByExample.OpenProblems
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.DendriteArcs
section _Consolidated_003

/-!
# Intrinsic arcs and first-point gates in dendrites

The intersection of all connected sets containing two points is their
unique arc, with a singleton allowed when the endpoints coincide. These
intrinsic arcs give actual first-point gates onto a compact connected
subset, before continuity and finite-tree approximation are considered.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.DendriteTheory

variable {X : Type*} [TopologicalSpace X]

/-- The connected hull of two points, intrinsically specified without a parametrization. -/
def arcHull (a b : X) : Set X := ⋂₀ {S : Set X | IsPreconnected S ∧ a ∈ S ∧ b ∈ S}

/-- The first endpoint belongs to its intrinsic arc hull. -/
theorem left_mem_arcHull (a b : X) : a ∈ arcHull a b :=
  mem_sInter.mpr fun _ h ↦ h.2.1

/-- The second endpoint belongs to its intrinsic arc hull. -/
theorem right_mem_arcHull (a b : X) : b ∈ arcHull a b :=
  mem_sInter.mpr fun _ h ↦ h.2.2

/-- Every connected set containing the endpoints contains their intrinsic arc hull. -/
theorem arcHull_subset {a b : X} {S : Set X} (hS : IsPreconnected S) (ha : a ∈ S)
    (hb : b ∈ S) : arcHull a b ⊆ S := sInter_subset_of_mem ⟨hS, ha, hb⟩

/-- An intrinsic arc with equal endpoints is a singleton. -/
theorem arcHull_self (a : X) : arcHull a a = {a} :=
  (arcHull_subset isPreconnected_singleton rfl rfl).antisymm
    (singleton_subset_iff.mpr (left_mem_arcHull a a))

/-- Intrinsic arcs are symmetric in their endpoints. -/
theorem arcHull_comm (a b : X) : arcHull a b = arcHull b a := by
  unfold arcHull
  congr 1
  ext S
  simp only [mem_ofPred_eq, and_comm]

variable [T2Space X] [LocallyPathConnectedSpace X]

/-- In a space without circles, the range of an arc is the intrinsic hull of its endpoints. -/
theorem range_eq_arcHull (hX : NoSimpleClosedCurve X) {a b : X} (p : Path a b)
    (hp : Function.Injective p) : range p = arcHull a b := by
  apply Subset.antisymm
  · intro z hz
    apply mem_sInter.mpr
    intro S hS
    exact hX.arc_subset_of_isPreconnected hS.1 hS.2.1 hS.2.2 p hp hz
  · exact arcHull_subset (isPreconnected_range p.continuous) p.source_mem_range p.target_mem_range

variable [InjectivelyPathConnectedSpace X] (hX : NoSimpleClosedCurve X)

include hX in
/-- Intrinsic arcs are compact. -/
theorem isCompact_arcHull (a b : X) : IsCompact (arcHull a b) := by
  by_cases hab : a = b
  · subst b
    rw [arcHull_self]
    exact isCompact_singleton
  · obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path a b hab
    rw [← range_eq_arcHull hX p hp]
    exact isCompact_range p.continuous

include hX in
/-- Intrinsic arcs are connected, including singleton arcs. -/
theorem isPreconnected_arcHull (a b : X) : IsPreconnected (arcHull a b) := by
  by_cases hab : a = b
  · subst b
    rw [arcHull_self]
    exact isPreconnected_singleton
  · obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path a b hab
    rw [← range_eq_arcHull hX p hp]
    exact isPreconnected_range p.continuous

include hX in
/-- The arc from the first to the third point lies in the two arcs through the middle point. -/
theorem arcHull_triangle_subset (a b c : X) : arcHull a c ⊆ arcHull a b ∪ arcHull b c :=
  arcHull_subset ((isPreconnected_arcHull hX a b).union b (right_mem_arcHull a b)
    (left_mem_arcHull b c) (isPreconnected_arcHull hX b c))
    (Or.inl (left_mem_arcHull a b)) (Or.inr (right_mem_arcHull b c))

include hX in
/-- Intrinsic arcs between points of an arc stay in that arc. -/
theorem arcHull_subset_arcHull {a b x y : X} (hx : x ∈ arcHull a b) (hy : y ∈ arcHull a b) :
    arcHull x y ⊆ arcHull a b := arcHull_subset (isPreconnected_arcHull hX a b) hx hy

/-- A gate is the sole point of a target set on the arc from the starting point to it. -/
def IsGate (K : Set X) (x p : X) : Prop := p ∈ K ∧ arcHull x p ∩ K = {p}

omit [T2Space X] [LocallyPathConnectedSpace X] [InjectivelyPathConnectedSpace X] in
/-- A point already in the target set is its own gate. -/
theorem isGate_self {K : Set X} {x : X} (hx : x ∈ K) : IsGate K x x := by
  refine ⟨hx, ?_⟩
  rw [arcHull_self, singleton_inter_of_mem hx]

include hX in
/-- Connected target sets have at most one gate from a given point. -/
theorem IsGate.unique {K : Set X} (hK : IsPreconnected K) {x p q : X}
    (hp : IsGate K x p) (hq : IsGate K x q) : p = q := by
  have hKsub : arcHull p q ⊆ K := arcHull_subset hK hp.1 hq.1
  have hpair : arcHull p q ⊆ {p, q} := by
    intro z hz
    have htri := arcHull_triangle_subset hX p x q hz
    rcases htri with hzp | hzq
    · rw [arcHull_comm p x] at hzp
      have he : z = p := mem_singleton_iff.mp (hp.2 ▸ ⟨hzp, hKsub hz⟩)
      simp [he]
    · have he : z = q := mem_singleton_iff.mp (hq.2 ▸ ⟨hzq, hKsub hz⟩)
      simp [he]
  have hfinite := ((finite_singleton q).insert p).subset hpair
  have hsub := (isPreconnected_arcHull hX p q).isDiscrete_iff_subsingleton.mp hfinite.isDiscrete
  exact hsub (left_mem_arcHull p q) (right_mem_arcHull p q)

omit [T2Space X] [LocallyPathConnectedSpace X] in
/-- Every nonempty closed target set has a first gate along an arc to it. -/
theorem exists_gate {K : Set X} (hK : IsClosed K) (hne : K.Nonempty) (x : X) :
    ∃ p, IsGate K x p := by
  by_cases hx : x ∈ K
  · exact ⟨x, isGate_self hx⟩
  obtain ⟨y, hy⟩ := hne
  have hxy : x ≠ y := fun he ↦ hx (he ▸ hy)
  obtain ⟨γ, hγ⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  let T : Set I := γ ⁻¹' K
  have hTc : IsCompact T := (hK.preimage γ.continuous).isCompact
  have hTne : T.Nonempty := ⟨1, by simpa [T] using hy⟩
  obtain ⟨t, ht⟩ := hTc.exists_isLeast hTne
  have hfirst : γ t ∈ K := ht.1
  have hprefix : arcHull x (γ t) ⊆ γ '' Icc 0 t :=
    arcHull_subset (isPreconnected_Icc.image γ γ.continuous.continuousOn)
      ⟨0, ⟨le_rfl, bot_le⟩, γ.source⟩ ⟨t, ⟨bot_le, le_rfl⟩, rfl⟩
  refine ⟨γ t, hfirst, Subset.antisymm ?_ ?_⟩
  · rintro z ⟨hz, hzK⟩
    obtain ⟨u, hu, rfl⟩ := hprefix hz
    have htu : t ≤ u := ht.2 hzK
    exact mem_singleton_iff.mpr (congrArg γ (le_antisymm hu.2 htu))
  · exact singleton_subset_iff.mpr ⟨right_mem_arcHull x (γ t), hfirst⟩

end TopologyByExample.DendriteTheory
end
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.MillerBoundaries
section _Consolidated_004

/-!
# Separating sets and Miller's boundary obstruction

A separating set has complement partitioned into two nonempty open sets.
Every dense connected set meets it. Failure of property B for a family of
such separators therefore makes a widely connected space biconnected.
Together with the puncture theorem this gives Miller's final implication,
independently of the substantial geometric and transfinite construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerTheory

variable {X : Type*} [TopologicalSpace X]

/-- A closed set whose complement has a nontrivial open separation. -/
def SeparatingSet (F : Set X) : Prop :=
  ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ Disjoint U V ∧
    U.Nonempty ∧ V.Nonempty ∧ U ∪ V = Fᶜ

/-- Separating sets are closed. -/
theorem SeparatingSet.isClosed {F : Set X} (hF : SeparatingSet F) : IsClosed F := by
  obtain ⟨U, V, hU, hV, _, _, _, hcov⟩ := hF
  rw [← isOpen_compl_iff, ← hcov]
  exact hU.union hV

/-- A dense connected set meets every separating set. -/
theorem SeparatingSet.inter_nonempty {F S : Set X} (hF : SeparatingSet F)
    (hS : IsPreconnected S) (hd : Dense S) : (F ∩ S).Nonempty := by
  obtain ⟨U, V, hU, hV, hdis, hUne, hVne, hcov⟩ := hF
  by_contra h
  have hsub : S ⊆ U ∪ V := by
    intro x hx
    rw [hcov]
    exact fun hxF ↦ h ⟨x, hxF, hx⟩
  obtain ⟨u, huS, huU⟩ := hd.exists_mem_open hU hUne
  obtain ⟨v, hvS, hvV⟩ := hd.exists_mem_open hV hVne
  obtain ⟨x, _, hxU, hxV⟩ := hS U V hU hV hsub ⟨u, huS, huU⟩ ⟨v, hvS, hvV⟩
  exact disjoint_left.mp hdis hxU hxV

/-- Restricting a separator to a dense subspace still separates that subspace. -/
theorem SeparatingSet.preimage_subtype {F M : Set X} (hF : SeparatingSet F) (hM : Dense M) :
    SeparatingSet ((Subtype.val : M → X) ⁻¹' F) := by
  obtain ⟨U, V, hU, hV, hdis, hUne, hVne, hcov⟩ := hF
  obtain ⟨u, huM, huU⟩ := hM.exists_mem_open hU hUne
  obtain ⟨v, hvM, hvV⟩ := hM.exists_mem_open hV hVne
  refine ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hU.preimage continuous_subtypeVal,
    hV.preimage continuous_subtypeVal, hdis.preimage Subtype.val,
    ⟨⟨u, huM⟩, huU⟩, ⟨⟨v, hvM⟩, hvV⟩, ?_⟩
  rw [← preimage_union, hcov, preimage_compl]

/-- Property B is a two-colouring meeting each member of the family in both colours. -/
def HasPropertyB (F : Set (Set X)) : Prop :=
  ∃ Q : Set X, ∀ B ∈ F, (B ∩ Q).Nonempty ∧ (B \ Q).Nonempty

omit [TopologicalSpace X] in
/-- Failure of property B means every transversal exhausts a member of the family. -/
theorem not_hasPropertyB_iff (F : Set (Set X)) : ¬HasPropertyB F ↔
    ∀ Q : Set X, (∀ B ∈ F, (B ∩ Q).Nonempty) → ∃ B ∈ F, B ⊆ Q := by
  classical
  constructor
  · intro h Q hQ
    by_contra hn
    push Not at hn
    apply h
    refine ⟨Q, fun B hB ↦ ⟨hQ B hB, ?_⟩⟩
    obtain ⟨x, hxB, hxQ⟩ := not_subset.mp (hn B hB)
    exact ⟨x, hxB, hxQ⟩
  · intro h ⟨Q, hQ⟩
    obtain ⟨B, hB, hBQ⟩ := h Q fun B hB ↦ (hQ B hB).1
    obtain ⟨x, hxB, hxQ⟩ := (hQ B hB).2
    exact hxQ (hBQ hxB)

/-- A non-two-colourable family of separators forces wide connectedness to be biconnected. -/
theorem biconnectedSpace_of_not_hasPropertyB [WidelyConnectedSpace X]
    (F : Set (Set X)) (hF : ∀ B ∈ F, SeparatingSet B) (hB : ¬HasPropertyB F) :
    BiconnectedSpace X where
  isPreconnected_univ := isPreconnected_univ
  partition_subsingleton S T hS hT hdis _ := by
    by_cases hSn : S.Subsingleton
    · exact Or.inl hSn
    by_cases hTn : T.Subsingleton
    · exact Or.inr hTn
    apply False.elim
    apply hB
    refine ⟨S, fun B hmem ↦ ⟨(hF B hmem).inter_nonempty hS
      (WidelyConnectedSpace.dense_of_preconnected S hS hSn), ?_⟩⟩
    obtain ⟨x, hxB, hxT⟩ := (hF B hmem).inter_nonempty hT
      (WidelyConnectedSpace.dense_of_preconnected T hT hTn)
    exact ⟨x, hxB, fun hxS ↦ disjoint_left.mp hdis hxS hxT⟩

/-- Miller's boundary obstruction gives biconnectedness without a dispersion point. -/
theorem biconnected_no_dispersion [T1Space X] [Nontrivial X] [WidelyConnectedSpace X]
    (F : Set (Set X)) (hF : ∀ B ∈ F, SeparatingSet B) (hB : ¬HasPropertyB F) :
    BiconnectedSpace X ∧ ¬HasDispersionPoint X :=
  ⟨biconnectedSpace_of_not_hasPropertyB F hF hB, WidelyConnectedSpace.not_hasDispersionPoint⟩

end TopologyByExample.MillerTheory
end
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.SparseTwin026
section _Consolidated_005

/-!
# `TopologyByExample.Theorems.SparseTwin026`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BiconnectedBridgeTransfersSeparation
section _Consolidated_001

/-!
# Separation properties of the ultrafilter bridge tree

An interpolating function on the seed determines a separator on the whole tree.
Hereditary normality follows by the same interpolation on each open subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology unitInterval
open TopologyByExample.BiconnectedBridge

namespace TopologyByExample.BiconnectedBridgeTree

variable {B : Type} [TopologicalSpace B]
private abbrev Tree (B : Type) := BiconnectedBridgeTree B

private theorem treeContinuousOn {D : Set (Tree B)} (hD : IsOpen D) {f : Tree B → ℝ}
    (hs : ContinuousOn (f ∘ base) (base ⁻¹' D))
    (hc : ∀ w, ContinuousOn (f ∘ copy w) (copy w ⁻¹' D)) : ContinuousOn f D := by
  refine (continuousOn_open_iff hD).mpr fun U hU ↦ isOpen_iff.mpr ⟨?_, ?_⟩
  · exact hs.isOpen_inter_preimage (hD.preimage continuous_base) hU
  · exact fun w ↦ (hc w).isOpen_inter_preimage (hD.preimage (continuous_copy w)) hU

private theorem continuousInterpolate (K L : Set (Tree B)) (hK : IsClosed K) (hL : IsClosed L)
    (hd : Disjoint K L) (seed : C(B, ℝ)) (hz : EqOn seed 0 (base ⁻¹' K))
    (ho : EqOn seed 1 (base ⁻¹' L)) :
    ∃ f : C(Tree B, ℝ), EqOn f 0 K ∧ EqOn f 1 L := by
  obtain ⟨f, hbase, hcopy, hf₀, hf₁⟩ := interpolate K L hK hL hd seed hz ho
  have hcont : Continuous f := continuous_def.mpr fun U hU ↦ isOpen_iff.mpr
    ⟨(show Continuous (f ∘ base) from hbase ▸ seed.continuous).isOpen_preimage _ hU,
      fun w ↦ (hcopy w).isOpen_preimage _ hU⟩
  exact ⟨⟨f, hcont⟩, hf₀, hf₁⟩

private theorem separatedByReal {X : Type*} [TopologicalSpace X] {K L : Set X}
    (f : C(X, ℝ)) (hf₀ : EqOn f 0 K) (hf₁ : EqOn f 1 L) : SeparatedNhds K L := by
  refine ⟨f ⁻¹' Iio (1/2), f ⁻¹' Ioi (1/2), isOpen_Iio.preimage f.continuous,
    isOpen_Ioi.preimage f.continuous, ?_, ?_, ?_⟩
  · intro x hx
    change f x < 1/2
    rw [hf₀ hx]
    norm_num
  · intro x hx
    change 1/2 < f x
    rw [hf₁ hx]
    norm_num
  · exact Set.disjoint_left.mpr fun _ h₁ h₂ ↦ lt_asymm h₁ h₂

/-- Normality of the seed gives normality of the tree. -/
theorem normalSpace [NormalSpace B] : NormalSpace (BiconnectedBridgeTree B) := by
  refine ⟨fun K L hK hL hd ↦ ?_⟩
  obtain ⟨s, hs₀, hs₁, _⟩ := exists_continuous_zero_one_of_isClosed
    (hK.preimage continuous_base) (hL.preimage continuous_base) (hd.preimage base)
  obtain ⟨f, hf₀, hf₁⟩ := continuousInterpolate K L hK hL hd s hs₀ hs₁
  exact separatedByReal f hf₀ hf₁

private theorem seedSingletons [FunctionallyHausdorffSpace B] (x y : Tree B) (hxy : x ≠ y) :
    ∃ seed : C(B, ℝ), EqOn seed 0 (base ⁻¹' {x}) ∧ EqOn seed 1 (base ⁻¹' {y}) := by
  by_cases hx : x ∈ range (base (B := B))
  · obtain ⟨b, rfl⟩ := hx
    by_cases hy : y ∈ range (base (B := B))
    · obtain ⟨c, rfl⟩ := hy
      obtain ⟨s, hs₀, hs₁⟩ :=
        FunctionallyHausdorffSpace.exists_continuousMap b c (fun h ↦ hxy (congrArg base h))
      refine ⟨⟨fun t ↦ (s t : ℝ), continuous_subtypeVal.comp s.continuous⟩, ?_, ?_⟩
      · intro z hz
        rw [show z = b from base_injective hz]
        exact congrArg Subtype.val hs₀
      · intro z hz
        rw [show z = c from base_injective hz]
        exact congrArg Subtype.val hs₁
    · exact ⟨0, fun _ _ ↦ rfl, fun z hz ↦ (hy ⟨z, hz⟩).elim⟩
  · exact ⟨1, fun z hz ↦ (hx ⟨z, hz⟩).elim, fun _ _ ↦ rfl⟩

/-- Real functions on the tree separate points whenever they do on the seed. -/
theorem functionallyHausdorffSpace [FunctionallyHausdorffSpace B] :
    FunctionallyHausdorffSpace (BiconnectedBridgeTree B) := by
  have : T1Space (Tree B) := t1Space
  refine functionallyHausdorffSpace_iff_real.mpr fun x y hxy ↦ ?_
  obtain ⟨s, hz, ho⟩ := seedSingletons x y hxy
  obtain ⟨f, hf₀, hf₁⟩ := continuousInterpolate {x} {y} isClosed_singleton isClosed_singleton
    (by simpa using hxy) s hz ho
  exact ⟨f, (hf₀ (mem_singleton x)).trans_ne (zero_ne_one.trans_eq (hf₁ (mem_singleton y)).symm)⟩

/-- Complete regularity passes from a T₁ seed to its tree. -/
theorem completelyRegularSpace [T1Space B] [CompletelyRegularSpace B] :
    CompletelyRegularSpace (BiconnectedBridgeTree B) := by
  have : T1Space (Tree B) := t1Space
  refine ⟨fun x K hK hx ↦ ?_⟩
  obtain ⟨s, hz, ho⟩ : ∃ s : C(B, ℝ), EqOn s 0 (base ⁻¹' {x}) ∧ EqOn s 1 (base ⁻¹' K) := by
    by_cases hb : x ∈ range (base (B := B))
    · obtain ⟨b, rfl⟩ := hb
      obtain ⟨u, hu, hub, huK⟩ := CompletelyRegularSpace.completely_regular b _
        (hK.preimage continuous_base) hx
      refine ⟨⟨fun z ↦ (u z : ℝ), continuous_subtypeVal.comp hu⟩, ?_, ?_⟩
      · intro z hz
        rw [show z = b from base_injective hz]
        exact congrArg Subtype.val hub
      · exact fun _ hz ↦ congrArg Subtype.val (huK hz)
    · exact ⟨1, fun z hz ↦ (hb ⟨z, hz⟩).elim, fun _ _ ↦ rfl⟩
  obtain ⟨f, hf₀, hf₁⟩ := continuousInterpolate {x} K isClosed_singleton hK
    (disjoint_singleton_left.mpr hx) s hz ho
  refine ⟨fun z ↦ projIcc 0 1 zero_le_one (f z), continuous_projIcc.comp f.continuous, ?_, ?_⟩
  · simp [hf₀ (mem_singleton x)]
  · intro z hz
    simp [hf₁ hz]

/-- Hereditary normality of the seed gives hereditary normality of the tree. -/
theorem completelyNormalSpace [CompletelyNormalSpace B] :
    CompletelyNormalSpace (BiconnectedBridgeTree B) := by
  classical
  refine completelyNormalSpace_iff_forall_isOpen_normalSpace.mpr fun D hD ↦
    ⟨fun K L hK hL hd ↦ ?_⟩
  obtain ⟨K', hK', rfl⟩ := isClosed_induced_iff.mp hK
  obtain ⟨L', hL', rfl⟩ := isClosed_induced_iff.mp hL
  let V := base ⁻¹' D
  let j : V → Tree B := base ∘ Subtype.val
  have hj : Continuous j := continuous_base.comp continuous_subtypeVal
  have hdisj (x) (hx : x ∈ D) : x ∈ K' → x ∉ L' :=
    fun h₁ h₂ ↦ Set.disjoint_left.mp hd (show (⟨x, hx⟩ : D) ∈ Subtype.val ⁻¹' K' from h₁) h₂
  obtain ⟨v, hv₀, hv₁, _⟩ := exists_continuous_zero_one_of_isClosed (hK'.preimage hj)
    (hL'.preimage hj) (Set.disjoint_left.mpr fun x ↦ hdisj _ x.property)
  let seed : B → ℝ := fun b ↦ if hb : b ∈ V then v ⟨b, hb⟩ else 0
  have hsv (b : V) : seed b = v b := dite_eq_left b.property
  obtain ⟨f, hfb, hfc, hf₀, hf₁⟩ := interpolateOn D K' L' hK' hL' hdisj seed
    (fun b hb ↦ (hsv ⟨b, hb.1⟩).trans (hv₀ hb.2))
    (fun b hb ↦ (hsv ⟨b, hb.1⟩).trans (hv₁ hb.2))
  have hseed : ContinuousOn seed V := continuousOn_iff_continuous_domRestrict.mpr
    (v.continuous.congr fun b ↦ (hsv b).symm)
  have hcf := treeContinuousOn hD (f := f) (hfb ▸ hseed) hfc
  refine separatedByReal ⟨_, continuousOn_iff_continuous_domRestrict.mp hcf⟩
    (fun b hb ↦ hf₀ ⟨b.property, hb⟩) (fun b hb ↦ hf₁ ⟨b.property, hb⟩)

end TopologyByExample.BiconnectedBridgeTree

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.BiconnectedBridgeTreeRegularity
section _Consolidated_002

/-!
# Regularity of the tree of ultrafilter bridges

An open neighbourhood in the seed and its closed enlargement determine three levels of a
real function. Extending that function continuously on each bridge gives the required open
and closed neighbourhoods of a tree point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BiconnectedBridgeTree

variable {B : Type} [TopologicalSpace B] [T1Space B]

omit [T1Space B] in
private theorem seed_neighbourhoods [RegularSpace B] (x : BiconnectedBridgeTree B)
    (V : Set (BiconnectedBridgeTree B)) (hV : IsOpen V) (hx : x ∈ V) :
    ∃ U K : Set B, IsOpen U ∧ IsClosed K ∧ base ⁻¹' {x} ⊆ U ∧ U ⊆ K ∧ K ⊆ base ⁻¹' V := by
  by_cases h : ∃ b, x = base b
  · obtain ⟨b, rfl⟩ := h
    obtain ⟨K, hKn, hK, hKV⟩ := exists_mem_nhds_isClosed_subset
      ((hV.preimage continuous_base).mem_nhds (x := b) hx)
    obtain ⟨U, hUK, hU, hbU⟩ := mem_nhds_iff.mp hKn
    exact ⟨U, K, hU, hK, fun b' hb ↦ base_injective hb ▸ hbU, hUK, hKV⟩
  · refine ⟨∅, ∅, isOpen_empty, isClosed_empty, ?_, Subset.rfl, empty_subset _⟩
    exact fun b hb ↦ (h ⟨b, (show base b = x from hb).symm⟩).elim

/-- The tree over a regular T₁ seed is regular. -/
theorem regularSpace [RegularSpace B] : RegularSpace (BiconnectedBridgeTree B) := by
  classical
  let : T1Space (BiconnectedBridgeTree B) := t1Space
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x W hW
  obtain ⟨V, hVW, hV, hx⟩ := mem_nhds_iff.mp hW
  obtain ⟨U, K, hU, hK, hxU, hUK, hKV⟩ := seed_neighbourhoods x V hV hx
  let seed (b : B) : ℝ := if b ∈ U then 0 else if b ∈ K then 1 / 2 else 1
  obtain ⟨f,hf,hc,h₀,h₁⟩ := interpolate {x} Vᶜ isClosed_singleton hV.isClosed_compl
    (disjoint_singleton_left.mpr fun h ↦ h hx) seed
    (fun b hb ↦ ite_eq_left (hxU hb)) (fun b hb ↦ by
      have hbk : b ∉ K := fun hk ↦ hb (hKV hk)
      simp [seed, hbk, show b ∉ U from fun hu ↦ hbk (hUK hu)])
  have hsmall : seed ⁻¹' Iio (1 / 4) = U := by
    ext b
    by_cases hb : b ∈ U <;> by_cases hk : b ∈ K <;> norm_num [seed, hb, hk]
  have hlarge : seed ⁻¹' Iic (3 / 4) = K := by
    ext b
    by_cases hb : b ∈ U <;> by_cases hk : b ∈ K <;> norm_num [seed, hb, hk]
    exact hk (hUK hb)
  have hopen : IsOpen (f ⁻¹' Iio (1 / 4)) := isOpen_iff.mpr ⟨by
    rw [← preimage_comp, hf, hsmall]; exact hU, fun w ↦ isOpen_Iio.preimage (hc w)⟩
  have hclosed : IsClosed (f ⁻¹' Iic (3 / 4)) := isClosed_iff.mpr ⟨by
    rw [← preimage_comp, hf, hlarge]; exact hK, fun w ↦ isClosed_Iic.preimage (hc w)⟩
  have hfx : f x = 0 := h₀ rfl
  refine ⟨f ⁻¹' Iic (3 / 4), mem_of_superset (hopen.mem_nhds (x := x) ?_) ?_, hclosed, ?_⟩
  · change f x < 1 / 4; rw [hfx]; norm_num
  · intro y hy
    change f y < 1 / 4 at hy
    change f y ≤ 3 / 4
    linarith
  · intro y hy
    apply hVW
    by_contra h
    have hf1 : f y = 1 := h₁ h
    change f y ≤ 3 / 4 at hy
    linarith

/-- A continuous real function distinguishes two apexes. -/
theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace (BiconnectedBridgeTree B) := by
  let : T1Space (BiconnectedBridgeTree B) := t1Space
  have h01 : (apex 0 : BiconnectedBridgeTree B) ≠ apex 1 :=
    fun h ↦ Nat.zero_ne_one (apex_injective h)
  obtain ⟨f,hf,hc,h₀,h₁⟩ := interpolate {apex 0} {apex 1} isClosed_singleton isClosed_singleton
    (disjoint_singleton.mpr h01) 0 (fun _ _ ↦ rfl) (fun b hb ↦ by
      change base b = apex 1 at hb
      cases hb)
  have hcont : Continuous f := continuous_def.mpr fun V hV ↦ isOpen_iff.mpr ⟨by
    rw [← preimage_comp, hf]; exact hV.preimage continuous_const, fun w ↦ hV.preimage (hc w)⟩
  intro h
  have hh := h.apply_eq_apply (⟨f,hcont⟩ : C(_,ℝ)) (apex 0) (apex 1)
  change f (apex 0) = f (apex 1) at hh
  have ha : f (apex 0) = 0 := h₀ rfl
  have hb : f (apex 1) = 1 := h₁ rfl
  linarith

end TopologyByExample.BiconnectedBridgeTree

end
end _Consolidated_002

end _Consolidated_005

-- Source: TopologyByExample.Theorems.CompactSupportBounds
section _Consolidated_006

/-!
# `TopologyByExample.Theorems.CompactSupportBounds`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ScaleCardinality
section _Consolidated_001

/-!
# Cardinality of the bounding-scale space

Strict eventual increase makes the scale injective. Its increasing-function
range codes remain injective, and adjoining the countable finite-support
set preserves the exact cardinality b.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- A strictly eventually increasing family on a linear order is injective. -/
theorem injective_of_strict_eventual_increase {J : Type*} [LinearOrder J]
    (f : J → ℕ → ℕ) (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) :
    Function.Injective f := by
  intro a b he
  rcases lt_trichotomy a b with hab | hab | hba
  · obtain ⟨n, hn⟩ := (hi a b hab).exists
    exact False.elim ((ne_of_lt hn) (congrFun he n))
  · exact hab
  · obtain ⟨n, hn⟩ := (hi b a hba).exists
    exact False.elim ((ne_of_lt hn) (congrFun he.symm n))

/-- Range coding preserves injectivity of a family of increasing functions. -/
theorem injective_scale_codes {J : Type*} (f : J → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a)) (hi : Function.Injective f) :
    Function.Injective (fun a ↦ rangeCode (f a)) := by
  intro a b h
  exact hi (rangeCode_injective_on_strictMono (hf a) (hf b) h)

/-- The scale plus every finite-support point has cardinality exactly b. -/
theorem cardinal_withFiniteSupport (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n) :
    #(withFiniteSupport f) = boundingNumber := by
  have hc : #(range (fun a ↦ rangeCode (f a))) = boundingNumber :=
    (mk_range_eq _ (injective_scale_codes f hf
      (injective_of_strict_eventual_increase f hi))).trans cardinal_boundingIndex
  apply le_antisymm
  · calc
      #(withFiniteSupport f) ≤ #finiteSupport + #(range (fun a ↦ rangeCode (f a))) :=
        mk_union_le _ _
      _ ≤ ℵ₀ + boundingNumber := add_le_add
        (le_aleph0_iff_set_countable.mpr countable_finiteSupport) hc.le
      _ = boundingNumber := Cardinal.add_eq_right aleph0_lt_boundingNumber.le
        aleph0_lt_boundingNumber.le
  · rw [← hc]
    exact mk_le_mk_of_subset subset_union_right

end TopologyByExample.ScaleSets

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactSupportBounds
section _Consolidated_002

/-!
# Compact support bounds and concentration of bounding scales

A compact set of infinite-support binary sequences gives a pointwise bound
on their increasing enumerations. Compactness of the finite-support cores
proves this directly from finite prefixes. It follows that the scale space
is b-concentrated on its countable finite-support subset.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- Every compact set in an open Cantor set admits a common prefix depth. -/
theorem exists_uniform_cylinder {K U : Set (ℕ → Bool)} (hK : IsCompact K)
    (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ n, ∀ x ∈ K, PiNat.cylinder x n ⊆ U := by
  let e := Homeomorph.piUnique (fun _ : Fin 1 ↦ ℕ → Bool)
  obtain ⟨n, hn⟩ := IsCompact.exists_uniform_prefix
    (e.isClosedEmbedding.isCompact_preimage hK) (hU.preimage e.continuous)
    (fun _ hx ↦ hKU hx)
  refine ⟨n, ?_⟩
  intro x hx y hy
  exact hn (e.symm x) hx (show e.symm y ∈ prefixBox (e.symm x) n from fun _ ↦ hy)

/-- Compactness away from finite supports bounds all increasing enumerations pointwise. -/
theorem exists_bound_of_compact_disjoint_finiteSupport {K : Set (ℕ → Bool)}
    (hK : IsCompact K) (hdisj : Disjoint K finiteSupport) :
    ∃ g : ℕ → ℕ, ∀ f : ℕ → ℕ, StrictMono f → rangeCode f ∈ K → ∀ n, f n ≤ g n := by
  have hcore (n : ℕ) : supportBound n ⊆ Kᶜ := by
    intro x hx hxK
    exact Set.disjoint_left.mp hdisj hxK (supportBound_subset_finiteSupport n hx)
  choose g hg using fun n ↦ exists_uniform_cylinder (isCompact_supportBound n)
    hK.isClosed.isOpen_compl (hcore n)
  refine ⟨g, ?_⟩
  intro f hf hfk n
  by_contra! hfn
  have ht : truncate (rangeCode f) (g n) ∈ supportBound n :=
    truncate_mem_supportBound (rangeCode_sparse_prefix hf hfn)
  exact hg n _ ht (fun k hk ↦ (truncate_apply_of_lt _ hk).symm) hfk

/-- Concentration means every open superset of the specified core leaves fewer than κ points. -/
def ConcentratedOn (A Q : Set (ℕ → Bool)) (κ : Cardinal) : Prop :=
  ∀ U : Set (ℕ → Bool), IsOpen U → Q ⊆ U → #(A \ U : Set (ℕ → Bool)) < κ

/-- A bounding scale with finite supports is b-concentrated on those finite-support points. -/
theorem concentrated_withFiniteSupport (f : BoundingIndex → ℕ → ℕ)
    (hf : ∀ a, StrictMono (f a))
    (hi : ∀ a b, a < b → ∀ᶠ n in atTop, f a n < f b n)
    (hu : IsUnbounded (range f)) :
    ConcentratedOn (withFiniteSupport f) finiteSupport boundingNumber := by
  intro U hU hQU
  have hd : Disjoint Uᶜ finiteSupport := Set.disjoint_left.mpr fun _ hx hq ↦ hx (hQU hq)
  obtain ⟨g, hg⟩ := exists_bound_of_compact_disjoint_finiteSupport hU.isClosed_compl.isCompact hd
  obtain ⟨a, ha⟩ : ∃ a, ¬f a ≤ᶠ[atTop] g := by
    by_contra! h
    exact hu ⟨g, by rintro _ ⟨a, rfl⟩; exact h a⟩
  have hs : withFiniteSupport f \ U ⊆ range (fun b : Iio a ↦ rangeCode (f b.val)) := by
    rintro x ⟨hxf, hxU⟩
    rcases hxf with hfin | ⟨b, rfl⟩
    · exact False.elim (hxU (hQU hfin))
    · have hbg : f b ≤ᶠ[atTop] g := Eventually.of_forall (hg _ (hf b) hxU)
      have hba : b < a := by
        by_contra! hab
        apply ha
        rcases hab.eq_or_lt with he | hlt
        · exact he ▸ hbg
        · have hab : f a ≤ᶠ[atTop] f b := (hi a b hlt).mono fun _ hn ↦ hn.le
          exact hab.trans hbg
      exact ⟨⟨b, hba⟩, rfl⟩
  exact (mk_le_mk_of_subset hs).trans_lt (mk_range_le.trans_lt (cardinal_initial_boundingIndex a))

end TopologyByExample.ScaleSets

end
end _Consolidated_002

end _Consolidated_006
