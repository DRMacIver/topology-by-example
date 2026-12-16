/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.Floor.Ring
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Data.Int.Basic
public import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.Order.ConditionallyCompleteLattice.Basic
public import Mathlib.Order.Filter.Ultrafilter.Basic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Constructions.SumProd
public import Mathlib.Topology.ContinuousOn
public import Mathlib.Topology.Covering.Quotient
public import Mathlib.Topology.DenseEmbedding
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.MetricSpace.Closeds
public import Mathlib.Topology.MetricSpace.Lipschitz
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.IntermediateValue
public import Mathlib.Topology.Order.OrderClosed
public import Mathlib.Topology.Perfect
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Sequences

/-!
# `TopologyByExample.Theorems.SparseTwin006`

Sparse DAG bundle of 13 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BoundedClosedHausdorff
section _Consolidated_001

/-!
# Hausdorff metric on nonempty bounded closed subsets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Metric TopologicalSpace Bornology
namespace TopologyByExample.BoundedClosedHausdorff

variable (X : Type*) [MetricSpace X]

/-- All nonempty bounded closed subsets, without a compactness assumption. -/
def Space := {s : Closeds X // (s : Set X).Nonempty ∧ IsBounded (s : Set X)}

variable {X}

/-- The underlying subset. -/
def carrier (s : Space X) : Set X := s.val

/-- Hausdorff extended distance is finite on this carrier. -/
theorem finite_distance (s t : Space X) : hausdorffEDist (carrier s) (carrier t) ≠ ⊤ :=
  hausdorffEDist_ne_top_of_nonempty_of_bounded s.property.1 t.property.1
    s.property.2 t.property.2

/-- The restriction of the Hausdorff extended metric to the exact source carrier. -/
instance : EMetricSpace (Space X) := inferInstanceAs (EMetricSpace
  {s : Closeds X // (s : Set X).Nonempty ∧ IsBounded (s : Set X)})

/-- Finiteness makes the restricted extended metric a metric. -/
instance : MetricSpace (Space X) := EMetricSpace.toMetricSpace finite_distance

/-- Its distance is the Hausdorff distance between the underlying sets. -/
theorem dist_eq (s t : Space X) : dist s t = hausdorffDist (carrier s) (carrier t) := rfl

/-- The directed distance between two nonempty bounded closed sets. -/
def directed (s t : Space X) : ℝ := sSup ((fun x ↦ infDist x (carrier t)) '' carrier s)

/-- The directed-distance supremum is over a bounded set. -/
theorem directed_bddAbove (s t : Space X) :
    BddAbove ((fun x ↦ infDist x (carrier t)) '' carrier s) := by
  refine ⟨hausdorffDist (carrier s) (carrier t), ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  exact infDist_le_hausdorffDist_of_mem hx (finite_distance s t)

/-- Each point-to-set distance is bounded by the directed distance. -/
theorem infDist_le_directed (s t : Space X) {x : X} (hx : x ∈ carrier s) :
    infDist x (carrier t) ≤ directed s t :=
  le_csSup (directed_bddAbove s t) ⟨x, hx, rfl⟩

/-- The directed distance is nonnegative. -/
theorem directed_nonneg (s t : Space X) : 0 ≤ directed s t := by
  obtain ⟨x, hx⟩ := s.property.1
  exact infDist_nonneg.trans (infDist_le_directed s t hx)

/-- Each directed distance is bounded by Hausdorff distance. -/
theorem directed_le_distance (s t : Space X) : directed s t ≤ dist s t := by
  apply csSup_le (s.property.1.image _)
  rintro _ ⟨x, hx, rfl⟩
  exact infDist_le_hausdorffDist_of_mem hx (finite_distance s t)

/-- The metric is exactly the maximum of the two directed distances. -/
theorem dist_eq_max (s t : Space X) : dist s t = max (directed s t) (directed t s) := by
  apply le_antisymm
  · apply hausdorffDist_le_of_infDist ((directed_nonneg s t).trans (le_max_left _ _))
    · intro x hx
      exact (infDist_le_directed s t hx).trans (le_max_left _ _)
    · intro x hx
      exact (infDist_le_directed t s hx).trans (le_max_right _ _)
  · exact max_le (directed_le_distance s t)
      (by simpa only [dist_comm] using directed_le_distance t s)

/-- Point-to-set distance has the exact infimum formula. -/
theorem infDist_formula (x : X) (s : Space X) :
    infDist x (carrier s) = ⨅ y : carrier s, dist x y := infDist_eq_iInf

/-- The complete supremum-of-infima formula for the source metric. -/
theorem dist_formula (s t : Space X) :
    dist s t = max
      (sSup ((fun x : X ↦ ⨅ y : carrier t, dist x (y : X)) '' carrier s))
      (sSup ((fun y : X ↦ ⨅ x : carrier s, dist y (x : X)) '' carrier t)) := by
  simp only [dist_eq_max, directed, infDist_eq_iInf]

/-- An empty ambient space has an empty hyperspace. -/
instance [IsEmpty X] : IsEmpty (Space X) := ⟨fun s ↦ by
  obtain ⟨x, _⟩ := s.property.1
  exact isEmptyElim x⟩

end TopologyByExample.BoundedClosedHausdorff

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CWTorsionIntermediate
section _Consolidated_002

/-!
# Intermediate coverings

If a regular covering has group $G$, the orbit space for any subgroup $H$ of $G$
is an intermediate cover, even if $H$ is not normal. Its sheets are the images
of the original sheets, with equal images counted only once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function

namespace TopologyByExample.CWComplexes

universe u

variable {E X B G : Type u} [TopologicalSpace E] [TopologicalSpace X] [TopologicalSpace B]
    [Group G] [MulAction G E] {p : E → X} {q : E → B} {r : B → X}

private lemma covering_sheets (ho : IsOpenMap r) (hc : Continuous r) {V : Set X} (hv : IsOpen V)
    {x : X} (hx : x ∈ V) (S : G → Set B) (hs : ∀ g, IsOpen (S g))
    (hi : ∀ g, InjOn r (S g)) (hu : ∀ g, SurjOn r (S g) V)
    (hd : ∀ g h, (S g ∩ S h).Nonempty → S g = S h)
    (he : r ⁻¹' V ⊆ ⋃ g, S g) : IsEvenlyCovered r x (r ⁻¹' {x}) := by
  have : Nonempty (X → B) := by
    obtain ⟨b, _, _⟩ := hu 1 hx
    exact ⟨fun _ ↦ b⟩
  let ι := ↥(range S)
  let : TopologicalSpace ι := ⊥
  have : DiscreteTopology ι := ⟨rfl⟩
  have : Nonempty ι := ⟨⟨_, 1, rfl⟩⟩
  let U : ι → Set B := fun i ↦ i.val
  have hti (i : ι) : InjOn r (U i) := by
    obtain ⟨s, g, rfl⟩ := i
    exact hi g
  have htu (i : ι) : SurjOn r (U i) V := by
    obtain ⟨s, g, rfl⟩ := i
    exact hu g
  have hw (i : ι) {W : Set X} (hW : W ⊆ V) : IsOpen W ↔ IsOpen (r ⁻¹' W ∩ U i) := by
    constructor
    · obtain ⟨s, g, rfl⟩ := i
      exact fun h ↦ (h.preimage hc).inter (hs g)
    · intro h
      have e : r '' (r ⁻¹' W ∩ U i) = W := by
        refine Subset.antisymm ?_ ?_
        · rintro _ ⟨b, ⟨hb, _⟩, rfl⟩
          exact hb
        · intro y hy
          obtain ⟨b, hb, rfl⟩ := htu i (hW hy)
          exact ⟨b, ⟨hy, hb⟩, rfl⟩
      exact e ▸ ho _ h
  have hdis : Pairwise (onFun Disjoint U) := by
    rintro ⟨_, g, rfl⟩ ⟨_, h, rfl⟩ hne
    exact disjoint_left.mpr fun x hx hy ↦ hne (Subtype.ext (hd g h ⟨x, hx, hy⟩))
  have hex : r ⁻¹' V ⊆ ⋃ i, U i := by
    intro b hb
    obtain ⟨g, hg⟩ := mem_iUnion.mp (he hb)
    exact mem_iUnion.mpr ⟨⟨S g, g, rfl⟩, hg⟩
  let t := IsOpen.trivializationDiscrete (f := r) U V hv hw hti htu hdis hex
  exact (IsEvenlyCovered.of_trivialization (t := t) hx).to_isEvenlyCovered_preimage

/-- A factor of a regular cover by a subgroup of its group is again a cover. -/
theorem covering_factor (H : Subgroup G) (hp : IsQuotientCoveringMap p G)
    (hq : IsQuotientCoveringMap q H) (hr : ∀ e, r (q e) = p e) : IsCoveringMap r := by
  have := hp.toContinuousConstSMul
  have := hp.isCancelSMul
  have hc : Continuous r := hq.toIsQuotientMap.continuous_iff.mpr
    ((show r ∘ q = p from funext hr).symm ▸ hp.continuous)
  have ho : IsOpenMap r := by
    intro W hw
    have e : r '' W = p '' (q ⁻¹' W) := by
      rw [← show r ∘ q = p from funext hr, image_comp, image_preimage_eq _ hq.surjective]
    rw [e]
    exact hp.isCoveringMap.isOpenMap _ (hw.preimage hq.continuous)
  intro x
  obtain ⟨a, rfl⟩ := hp.surjective x
  obtain ⟨D, ha, hd⟩ := hp.disjoint a
  let U := interior D
  have hinj : InjOn p U := by
    intro b hb c hc he
    obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp he
    have hg1 := hd g ⟨b, ⟨c, interior_subset hc, hg⟩, interior_subset hb⟩
    rw [hg1] at hg
    exact hg.symm.trans (one_smul G _)
  let S : G → Set B := fun g ↦ (fun b ↦ q (g • b)) '' U
  have hS (g : G) (b : E) : r (q (g • b)) = p b := (hr _).trans (hp.map_smul g)
  refine covering_sheets ho hc (hp.isCoveringMap.isOpenMap U isOpen_interior)
    ⟨a, mem_interior_iff_mem_nhds.mpr ha, rfl⟩ S ?_ ?_ ?_ ?_ ?_
  · intro g
    exact (hq.isCoveringMap.isOpenMap.comp (Homeomorph.smul g).isOpenMap) U isOpen_interior
  · rintro g _ ⟨b, hb, rfl⟩ _ ⟨c, hc, rfl⟩ he
    exact congrArg (fun b ↦ q (g • b)) (hinj hb hc ((hS _ _).symm.trans (he.trans (hS _ _))))
  · rintro g _ ⟨b, hb, rfl⟩
    exact ⟨_, ⟨b, hb, rfl⟩, hS g b⟩
  · rintro g k ⟨_, ⟨b, hb, rfl⟩, ⟨c, hc, he⟩⟩
    have hcb := hinj hc hb ((hS k c).symm.trans ((congrArg r he).trans (hS g b)))
    subst c
    obtain ⟨h, hh⟩ := hq.apply_eq_iff_mem_orbit.mp he
    have hk : h.val * g = k := IsCancelSMul.right_cancel _ _ b ((mul_smul _ _ _).trans hh)
    have heq : (fun b ↦ q (k • b)) = fun b ↦ q (g • b) := by
      funext b
      rw [← hk, mul_smul]
      exact hq.map_smul h
    exact congrArg (fun f ↦ f '' U) heq.symm
  · intro b hb
    obtain ⟨c, rfl⟩ := hq.surjective b
    obtain ⟨d, hd, he⟩ := hb
    obtain ⟨g, hg⟩ := hp.apply_eq_iff_mem_orbit.mp ((hr c).symm.trans he.symm)
    exact mem_iUnion.mpr ⟨g, d, hd, congrArg q hg⟩

/-- The intermediate quotient exists for every subgroup, including infinite ones. -/
theorem intermediate_cover (H : Subgroup G) (hp : IsQuotientCoveringMap p G) :
    ∃ (B : Type u) (_ : TopologicalSpace B) (q : E → B) (r : B → X),
      IsQuotientCoveringMap q H ∧ IsCoveringMap r ∧ r ∘ q = p := by
  have := hp.toContinuousConstSMul
  let B := Quotient (MulAction.orbitRel H E)
  let q : E → B := Quotient.mk _
  have hq : IsQuotientCoveringMap q H := by
    refine { toIsQuotientMap := isQuotientMap_quotient_mk'
             apply_eq_iff_mem_orbit := Quotient.eq''
             continuous_const_smul := fun g ↦ continuous_const_smul g.val
             disjoint := ?_ }
    intro e
    obtain ⟨U, hu, hd⟩ := hp.disjoint e
    exact ⟨U, hu, fun g hg ↦ Subtype.ext (hd g.val hg)⟩
  let r : B → X := Quotient.lift p (by
    rintro a b ⟨g, hg⟩
    exact (congrArg p hg).symm.trans (hp.map_smul g.val))
  exact ⟨B, inferInstance, q, r, hq, covering_factor H hp hq (r := r) (fun _ ↦ rfl), rfl⟩

end TopologyByExample.CWComplexes

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CardinalityAlephOne
section _Consolidated_003

/-!
# Spaces of cardinality aleph one

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal

namespace TopologyByExample.CardinalityAlephOne

universe u v
variable {X : Type u} {Y : Type v}

/-- Homeomorphisms preserve cardinality aleph one. -/
theorem invariant [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) :
    #X = aleph 1 ↔ #Y = aleph 1 := by
  have h : (lift.{v} #X = lift.{v} (aleph.{u} 1)) ↔
      (lift.{u} #Y = lift.{u} (aleph.{v} 1)) := by
    rw [e.toEquiv.lift_cardinal_eq, lift_aleph, lift_aleph, Ordinal.lift_one, Ordinal.lift_one]
  simpa only [lift_inj] using h

/-- A set of cardinality aleph one is uncountable. -/
theorem not_countable (h : #X = aleph 1) : ¬ Countable X := by
  rw [← mk_le_aleph0_iff, h]
  exact aleph0_lt_aleph_one.not_ge

/-- A set of cardinality aleph one has size at most continuum. -/
theorem atMostContinuum (h : #X = aleph 1) : #X ≤ 𝔠 :=
  h.le.trans aleph_one_le_continuum

/-- Adding a single point preserves cardinality aleph one. -/
theorem onePoint (h : #X = aleph 1) : #(OnePoint X) = aleph 1 := by
  change #(Option X) = aleph 1
  rw [mk_option, h]
  exact add_eq_left (aleph0_le_aleph _) (one_le_aleph0.trans (aleph0_le_aleph _))

/-- A product of two sets of size aleph one has size aleph one. -/
theorem prod (h : #X = aleph 1) (k : #Y = aleph 1) : #(X × Y) = aleph 1 := by
  rw [mk_prod, h, k, lift_aleph, lift_aleph, Ordinal.lift_one, Ordinal.lift_one,
    mul_eq_self (aleph0_le_aleph _)]

/-- Multiplication by a nonempty countable set preserves cardinality aleph one. -/
theorem prod_countable (h : #X = aleph 1) (k : Countable Y) :
    IsEmpty Y ∨ #(X × Y) = aleph 1 := by
  rcases isEmpty_or_nonempty Y with he | hn
  · exact .inl he
  right
  rw [mk_prod, h, lift_aleph, Ordinal.lift_one]
  exact mul_eq_left (aleph0_le_aleph _)
    ((show lift.{u} #Y ≤ ℵ₀ by simp).trans (aleph0_le_aleph _)) (by simp [mk_ne_zero Y])

/-- Aleph two strictly exceeds aleph one. -/
theorem ne_of_alephTwo (h : #X = aleph 2) : #X ≠ aleph 1 := by
  rw [h]
  exact (aleph.strictMono one_lt_two).ne'

/-- A power set of a set of size aleph one has larger cardinality. -/
theorem ne_of_power (h : #X = 2 ^ aleph 1) : #X ≠ aleph 1 := by
  rw [h]
  exact (cantor _).ne'

/-- The cardinality of sequences of elements of aleph omega exceeds aleph one. -/
theorem ne_of_sequences (h : #X = aleph Ordinal.omega0 ^ ℵ₀) : #X ≠ aleph 1 := by
  rw [h]
  exact ((aleph.strictMono Ordinal.one_lt_omega0).trans_le (self_le_power _ one_le_aleph0)).ne'

end TopologyByExample.CardinalityAlephOne

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompactCountablyCompact
section _Consolidated_004

/-!
# Compact factors and countable compactness

Proper maps lift cluster points, so their inverse images preserve countable
compactness. Applying this to the projections gives the compact-factor product
theorem without any separation hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Filter Topology
namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The inverse image of a countably compact set under a proper map is countably compact. -/
theorem isCountablyCompact_preimage_of_isProperMap {s : Set Y} (hs : IsCountablyCompact s)
    {f : X → Y} (hf : IsProperMap f) : IsCountablyCompact (f ⁻¹' s) := by
  intro l _ _ hl
  have hmap : map f l ≤ 𝓟 s := by
    rwa [map_le_iff_le_comap, comap_principal]
  obtain ⟨y, hy, hyc⟩ := hs hmap
  obtain ⟨x, hxy, hx⟩ := hf.clusterPt_of_mapClusterPt hyc
  exact ⟨x, show f x ∈ s from hxy.symm ▸ hy, hx⟩

/-- The product of a compact space and a countably compact space is countably compact. -/
theorem countablyCompactSpace_prod_of_compact_left
    [CompactSpace X] [CountablyCompactSpace Y] : CountablyCompactSpace (X × Y) := by
  apply isCountablyCompact_univ_iff.mp
  simpa using isCountablyCompact_preimage_of_isProperMap
    (X := X × Y) (Y := Y) CountablyCompactSpace.isCountablyCompact_univ
    isProperMap_snd_of_compactSpace

/-- The product of a countably compact space and a compact space is countably compact. -/
theorem countablyCompactSpace_prod_of_compact_right
    [CountablyCompactSpace X] [CompactSpace Y] : CountablyCompactSpace (X × Y) := by
  apply isCountablyCompact_univ_iff.mp
  simpa using isCountablyCompact_preimage_of_isProperMap
    (X := X × Y) (Y := X) CountablyCompactSpace.isCountablyCompact_univ
    isProperMap_fst_of_compactSpace

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.CountablyCompactGDelta
section _Consolidated_005

/-!
# Countably compact spaces whose closed sets are Gδ

In a countably compact space in which every closed set is a Gδ, a family of open sets
with a system of distinguished points, each lying in exactly one member, is countable.
Hence every family of pairwise disjoint nonempty open sets is countable, and so is every
discrete subspace. Neither normality nor any separation axiom is used.

The proof writes the union of the family as a countable union of closed sets. A closed
set is countably compact, and a countable open cover built from countably many members
together with the union of all the others has a finite subcover, so the closed set
contains only finitely many distinguished points.

The same argument works relative to a countably compact subset of a space whose closed
sets are Gδ: the subset meets only countably many members of a pairwise disjoint open
family. In particular an open set with countably compact closure has the countable chain
condition as a subspace.

## Main statements

* `IsCountablyCompact.finite_setOf_mem_of_isOpen`: a countably compact set covered by an
  open family contains the distinguished points of only finitely many members.
* `IsCountablyCompact.countable_of_isOpen_of_isClosed_isGδ`: the indexed form of the
  countability statement, relative to a countably compact set.
* `IsCountablyCompact.countable_of_pairwiseDisjoint_isOpen`: a countably compact set meets
  only countably many members of a pairwise disjoint open family.
* `countable_of_pairwiseDisjoint_isOpen`: a countably compact space with closed Gδ sets
  has the countable chain condition.
* `countable_of_pairwiseDisjoint_isOpen_subtype`: the countable chain condition for an open
  subspace with countably compact closure.
* `countable_of_discreteTopology`: every discrete subspace of such a space is countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- Let an open family cover a countably compact set, and let each index have a point
lying in no other member. Then only finitely many of these points lie in the set. -/
theorem _root_.IsCountablyCompact.finite_setOf_mem_of_isOpen {F : Set X}
    (hF : IsCountablyCompact F) {U : ι → Set X} (hU : ∀ i, IsOpen (U i)) (hFU : F ⊆ ⋃ i, U i)
    {x : ι → X} (hx : ∀ i j, x i ∈ U j → i = j) : {i | x i ∈ F}.Finite := by
  by_contra hinf
  let f : ℕ ↪ {i | x i ∈ F} := Set.Infinite.natEmbedding _ hinf
  let g : ℕ → ι := fun k ↦ (f k : ι)
  have hg : Function.Injective g := Subtype.val_injective.comp f.injective
  let V : ℕ → Set X := fun m ↦ (⋃ i ∈ (range g)ᶜ, U i) ∪ ⋃ k ∈ Iic m, U (g k)
  have hVo (m : ℕ) : IsOpen (V m) :=
    (isOpen_biUnion fun i _ ↦ hU i).union (isOpen_biUnion fun k _ ↦ hU (g k))
  have hVm : Monotone V := fun a b hab ↦
    union_subset_union_right _ (biUnion_subset_biUnion_left (Iic_subset_Iic.mpr hab))
  have hFV : F ⊆ ⋃ m, V m := fun y hy ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hFU hy)
    by_cases hr : i ∈ range g
    · obtain ⟨k, rfl⟩ := hr
      exact mem_iUnion.mpr ⟨k, Or.inr (mem_biUnion (mem_Iic.mpr le_rfl) hi)⟩
    · exact mem_iUnion.mpr ⟨0, Or.inl (mem_biUnion hr hi)⟩
  obtain ⟨m, hm⟩ := hF.elim_directed_cover V hVo hFV hVm.directed_le
  rcases hm (f (m + 1)).property with h | h
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h
    exact hi ⟨m + 1, hx _ _ hxi⟩
  · obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp h
    have := hg (hx _ _ hxk)
    have hk' : k ≤ m := hk
    omega

/-- The intersection of a countably compact set with a closed set is countably compact. -/
theorem _root_.IsCountablyCompact.inter_right {K C : Set X} (hK : IsCountablyCompact K)
    (hC : IsClosed C) : IsCountablyCompact (K ∩ C) := fun _ _ _ hle ↦
  let ⟨a, haK, hac⟩ := hK (hle.trans (principal_mono.mpr inter_subset_left))
  ⟨a, ⟨haK, isClosed_iff_clusterPt.mp hC a
    (hac.mono (hle.trans (principal_mono.mpr inter_subset_right)))⟩, hac⟩

/-- In a space whose closed sets are Gδ, let an open family have a system of points, each
lying in its own member and in no other, and all lying in one countably compact set. Then
the family is countable. -/
theorem _root_.IsCountablyCompact.countable_of_isOpen_of_isClosed_isGδ {K : Set X}
    (hK : IsCountablyCompact K) (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h) {U : ι → Set X}
    (hU : ∀ i, IsOpen (U i)) {x : ι → X} (hxK : ∀ i, x i ∈ K) (hxU : ∀ i, x i ∈ U i)
    (hx : ∀ i j, x i ∈ U j → i = j) : Countable ι := by
  obtain ⟨G, hGo, hGe⟩ := isGδ_iff_eq_iInter_nat.mp (hG (isOpen_iUnion hU).isClosed_compl)
  have hsub (n : ℕ) : K ∩ (G n)ᶜ ⊆ ⋃ i, U i := by
    refine inter_subset_right.trans ?_
    rw [compl_subset_comm, hGe]
    exact iInter_subset _ n
  have hfin (n : ℕ) : {i | x i ∈ K ∩ (G n)ᶜ}.Finite :=
    (hK.inter_right (hGo n).isClosed_compl).finite_setOf_mem_of_isOpen hU (hsub n) hx
  have hcov : (univ : Set ι) ⊆ ⋃ n, {i | x i ∈ K ∩ (G n)ᶜ} := fun i _ ↦ by
    have hi : x i ∉ ⋂ n, G n := by
      rw [← hGe]
      exact fun h ↦ h (mem_iUnion.mpr ⟨i, hxU i⟩)
    obtain ⟨n, hn⟩ := not_forall.mp (fun h ↦ hi (mem_iInter.mpr h))
    exact mem_iUnion.mpr ⟨n, hxK i, hn⟩
  exact countable_univ_iff.mp ((countable_iUnion fun n ↦ (hfin n).countable).mono hcov)

/-- In a space whose closed sets are Gδ, a countably compact set meets only countably many
members of a family of pairwise disjoint open sets. -/
theorem _root_.IsCountablyCompact.countable_of_pairwiseDisjoint_isOpen {K : Set X}
    (hK : IsCountablyCompact K) (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h) {S : Set (Set X)}
    (hS : ∀ s ∈ S, IsOpen s ∧ (s ∩ K).Nonempty) (hd : S.PairwiseDisjoint id) :
    S.Countable := by
  choose x hx using fun s : S ↦ (hS s s.property).2
  refine countable_coe_iff.mp (hK.countable_of_isOpen_of_isClosed_isGδ hG
    (U := fun s : S ↦ (s : Set X)) (fun s ↦ (hS s s.property).1) (fun s ↦ (hx s).2)
    (fun s ↦ (hx s).1) fun s t hst ↦ ?_)
  by_contra hne
  exact disjoint_left.mp (hd s.property t.property fun h ↦ hne (Subtype.ext h)) (hx s).1 hst

/-- In a space whose closed sets are Gδ, an open set with countably compact closure has the
countable chain condition as a subspace. -/
theorem countable_of_pairwiseDisjoint_isOpen_subtype {V : Set X} (hV : IsOpen V)
    (hK : IsCountablyCompact (closure V)) (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h)
    {S : Set (Set V)} (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) :
    S.Countable := by
  have hinj : Function.Injective (image Subtype.val : Set V → Set X) :=
    image_injective.mpr Subtype.val_injective
  refine countable_of_injective_of_countable_image hinj.injOn
    (hK.countable_of_pairwiseDisjoint_isOpen hG ?_ ?_)
  · rintro _ ⟨s, hs, rfl⟩
    obtain ⟨y, hy⟩ := (hS s hs).2
    exact ⟨hV.isOpenMap_subtypeVal s (hS s hs).1,
      y, mem_image_of_mem _ hy, subset_closure y.property⟩
  · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne
    exact (disjoint_image_iff Subtype.val_injective).mpr
      (hd hs ht fun h ↦ hne (congrArg _ h))

/-- In a countably compact space whose closed sets are Gδ, an open family with a system of
points, each lying in its own member and in no other, is countable. -/
theorem countable_of_isOpen_of_isClosed_isGδ [CountablyCompactSpace X]
    (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h) {U : ι → Set X} (hU : ∀ i, IsOpen (U i))
    {x : ι → X} (hxU : ∀ i, x i ∈ U i) (hx : ∀ i j, x i ∈ U j → i = j) : Countable ι :=
  CountablyCompactSpace.isCountablyCompact_univ.countable_of_isOpen_of_isClosed_isGδ hG hU
    (fun _ ↦ mem_univ _) hxU hx

/-- A countably compact space whose closed sets are Gδ has the countable chain condition:
every family of pairwise disjoint nonempty open sets is countable. -/
theorem countable_of_pairwiseDisjoint_isOpen [CountablyCompactSpace X]
    (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h) {S : Set (Set X)}
    (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) : S.Countable := by
  choose x hx using fun s : S ↦ (hS s s.property).2
  refine countable_coe_iff.mp (countable_of_isOpen_of_isClosed_isGδ hG
    (U := fun s : S ↦ (s : Set X)) (fun s ↦ (hS s s.property).1) hx fun s t hst ↦ ?_)
  by_contra hne
  exact disjoint_left.mp (hd s.property t.property fun h ↦ hne (Subtype.ext h)) (hx s) hst

/-- A countably compact perfectly normal space has the countable chain condition. -/
theorem countable_of_pairwiseDisjoint_isOpen_of_perfectlyNormalSpace [CountablyCompactSpace X]
    [PerfectlyNormalSpace X] {S : Set (Set X)} (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) : S.Countable :=
  countable_of_pairwiseDisjoint_isOpen (fun _ h ↦ h.isGδ) hS hd

/-- Every discrete subspace of a countably compact space whose closed sets are Gδ is
countable. -/
theorem countable_of_discreteTopology [CountablyCompactSpace X]
    (hG : ∀ ⦃h : Set X⦄, IsClosed h → IsGδ h) {D : Set X} [DiscreteTopology D] :
    D.Countable := by
  choose U hUo hUD using discreteTopology_subtype_iff'.mp ‹DiscreteTopology D›
  refine countable_coe_iff.mp (countable_of_isOpen_of_isClosed_isGδ hG
    (U := fun d : D ↦ U d d.property) (x := fun d : D ↦ (d : X)) (fun d ↦ hUo d d.property)
    (fun d ↦ ?_) fun d e hde ↦ ?_)
  · have : (d : X) ∈ U d d.property ∩ D := by
      rw [hUD d d.property]
      rfl
    exact this.1
  · have : (d : X) ∈ U e e.property ∩ D := ⟨hde, d.property⟩
    rw [hUD e e.property] at this
    exact Subtype.ext this

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.CrookedWalks
section _Consolidated_006

/-!
# Finite crooked traversals

The recursive traversal goes up almost to the top, returns almost to the
bottom, then goes up to the top. Every sufficiently long vertical passage
contains a pair of visits in the opposite order.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.PseudoArcChains

/-- An upward passage makes a downward return to within one unit of its ends. -/
def UpTurn (w : ℕ → ℤ) (i j : ℕ) : Prop :=
  ∃ k l, i ≤ k ∧ k ≤ l ∧ l ≤ j ∧ w j - 1 ≤ w k ∧ w l ≤ w i + 1

/-- A downward passage makes an upward return to within one unit of its ends. -/
def DownTurn (w : ℕ → ℤ) (i j : ℕ) : Prop :=
  ∃ k l, i ≤ k ∧ k ≤ l ∧ l ≤ j ∧ w k ≤ w j + 1 ∧ w i - 1 ≤ w l

/-- Every passage of height greater than two contains an opposite return. -/
def CrookedOn (w : ℕ → ℤ) (a b : ℕ) : Prop :=
  ∀ i j, a ≤ i → i ≤ j → j ≤ b →
    (w i + 2 < w j → UpTurn w i j) ∧ (w j + 2 < w i → DownTurn w i j)

/-- Restriction to an interval preserves crookedness. -/
theorem CrookedOn.mono {w : ℕ → ℤ} {a b c d : ℕ} (h : CrookedOn w a b)
    (hac : a ≤ c) (hdb : d ≤ b) : CrookedOn w c d := by
  intro i j hci hij hjd
  exact h i j (hac.trans hci) hij (hjd.trans hdb)

/-- Crookedness depends only on values on the specified interval. -/
theorem CrookedOn.congr {u v : ℕ → ℤ} {a b : ℕ} (h : CrookedOn u a b)
    (he : ∀ i, a ≤ i → i ≤ b → u i = v i) : CrookedOn v a b := by
  intro i j hai hij hjb
  have hi := he i hai (hij.trans hjb)
  have hj := he j (hai.trans hij) hjb
  constructor
  · intro hgap
    obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := (h i j hai hij hjb).1 (by omega)
    have hk' := he k (hai.trans hik) (hkl.trans (hlj.trans hjb))
    have hl' := he l (hai.trans (hik.trans hkl)) (hlj.trans hjb)
    exact ⟨k, l, hik, hkl, hlj, by omega, by omega⟩
  · intro hgap
    obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := (h i j hai hij hjb).2 (by omega)
    have hk' := he k (hai.trans hik) (hkl.trans (hlj.trans hjb))
    have hl' := he l (hai.trans (hik.trans hkl)) (hlj.trans hjb)
    exact ⟨k, l, hik, hkl, hlj, by omega, by omega⟩

/-- A vertical translation preserves crookedness. -/
theorem CrookedOn.translate {w : ℕ → ℤ} {a b : ℕ} (h : CrookedOn w a b) (n : ℤ) :
    CrookedOn (fun i ↦ n + w i) a b := by
  intro i j hai hij hjb
  dsimp only [UpTurn, DownTurn]
  constructor
  · intro hgap
    obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := (h i j hai hij hjb).1 (by omega)
    exact ⟨k, l, hik, hkl, hlj, by omega, by omega⟩
  · intro hgap
    obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := (h i j hai hij hjb).2 (by omega)
    exact ⟨k, l, hik, hkl, hlj, by omega, by omega⟩

/-- A vertical reflection exchanges upward and downward turns. -/
theorem CrookedOn.reflect {w : ℕ → ℤ} {a b : ℕ} (h : CrookedOn w a b) (n : ℤ) :
    CrookedOn (fun i ↦ n - w i) a b := by
  intro i j hai hij hjb
  dsimp only [UpTurn, DownTurn]
  constructor
  · intro hgap
    obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := (h i j hai hij hjb).2 (by omega)
    exact ⟨k, l, hik, hkl, hlj, by omega, by omega⟩
  · intro hgap
    obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := (h i j hai hij hjb).1 (by omega)
    exact ⟨k, l, hik, hkl, hlj, by omega, by omega⟩

/-- Translate the parameter interval of a crooked walk. -/
theorem CrookedOn.shift {w : ℕ → ℤ} {b : ℕ} (h : CrookedOn w 0 b) (a : ℕ) :
    CrookedOn (fun i ↦ w (i - a)) a (a + b) := by
  intro i j hai hij hjb
  have hi' : i - a ≤ j - a := by omega
  have hj' : j - a ≤ b := by omega
  constructor
  · intro hgap
    obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ :=
      (h (i - a) (j - a) (Nat.zero_le _) hi' hj').1 hgap
    refine ⟨a + k, a + l, by omega, by omega, by omega, ?_, ?_⟩
    · simpa using hk
    · simpa using hl
  · intro hgap
    obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ :=
      (h (i - a) (j - a) (Nat.zero_le _) hi' hj').2 hgap
    refine ⟨a + k, a + l, by omega, by omega, by omega, ?_, ?_⟩
    · simpa using hk
    · simpa using hl

/-- The witnesses of an upward turn occur strictly between the endpoints. -/
theorem UpTurn.strict {w : ℕ → ℤ} {i j : ℕ} (h : UpTurn w i j)
    (hgap : w i + 2 < w j) :
    ∃ k l, i < k ∧ k < l ∧ l < j ∧ w j - 1 ≤ w k ∧ w l ≤ w i + 1 := by
  obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := h
  refine ⟨k, l, ?_, ?_, ?_, hk, hl⟩
  · by_contra! h
    have : k = i := by omega
    subst k
    omega
  · by_contra! h
    have : l = k := by omega
    subst l
    omega
  · by_contra! h
    have : j = l := by omega
    subst j
    omega

/-- Three overlapping height ranges support the recursive crooked traversal. -/
theorem crookedOn_three_pieces (w : ℕ → ℤ) {a b c : ℕ} {n : ℤ}
    (hab : a ≤ b) (_hbc : b ≤ c)
    (hleft : ∀ i ≤ a, 0 ≤ w i ∧ w i ≤ n - 1)
    (hmiddle : ∀ i, a ≤ i → i ≤ b → 1 ≤ w i ∧ w i ≤ n - 1)
    (hright : ∀ i, b ≤ i → i ≤ c → 1 ≤ w i ∧ w i ≤ n)
    (ha : w a = n - 1) (hb : w b = 1)
    (h₁ : CrookedOn w 0 a) (h₂ : CrookedOn w a b) (h₃ : CrookedOn w b c) :
    CrookedOn w 0 c := by
  intro i j _ hij hjc
  by_cases hia : i ≤ a
  · by_cases hja : j ≤ a
    · exact h₁ i j (Nat.zero_le i) hij hja
    · by_cases hjb : j ≤ b
      · have haj : a ≤ j := by omega
        have hi := hleft i hia
        have hj := hmiddle j haj hjb
        constructor
        · intro hgap
          obtain ⟨k, l, hik, hkl, hla, hk, hl⟩ :=
            (h₁ i a (Nat.zero_le i) hia le_rfl).1 (by omega)
          exact ⟨k, l, hik, hkl, by omega, by omega, hl⟩
        · intro hgap
          obtain ⟨k, l, hak, hkl, hlj, hk, hl⟩ :=
            (h₂ a j le_rfl haj hjb).2 (by omega)
          exact ⟨k, l, by omega, hkl, hlj, hk, by omega⟩
      · have hbj : b ≤ j := by omega
        have hi := hleft i hia
        have hj := hright j hbj hjc
        constructor
        · intro _
          exact ⟨a, b, hia, hab, hbj, by omega, by omega⟩
        · intro hgap
          obtain ⟨k, l, hak, hkl, hlb, hk, hl⟩ :=
            (h₂ a b le_rfl hab le_rfl).2 (by omega)
          exact ⟨k, l, by omega, hkl, by omega, by omega, by omega⟩
  · by_cases hib : i ≤ b
    · have hai : a ≤ i := by omega
      by_cases hjb : j ≤ b
      · exact h₂ i j hai hij hjb
      · have hbj : b ≤ j := by omega
        have hi := hmiddle i hai hib
        have hj := hright j hbj hjc
        constructor
        · intro hgap
          obtain ⟨k, l, hbk, hkl, hlj, hk, hl⟩ :=
            (h₃ b j le_rfl hbj hjc).1 (by omega)
          exact ⟨k, l, by omega, hkl, hlj, hk, by omega⟩
        · intro hgap
          obtain ⟨k, l, hik, hkl, hlb, hk, hl⟩ :=
            (h₂ i b hai hib le_rfl).2 (by omega)
          exact ⟨k, l, hik, hkl, by omega, by omega, hl⟩
    · exact h₃ i j (by omega) hij hjc

/-- A finite integer walk, allowed to pause but never to jump over an integer. -/
structure LatticeWalk where
  /-- The number of steps. -/
  length : ℕ
  /-- Values beyond the final step are immaterial. -/
  value : ℕ → ℤ
  /-- Consecutive values differ by at most one. -/
  step : ∀ i < length, |value (i + 1) - value i| ≤ 1

/-- Join walks whose endpoints agree. -/
def LatticeWalk.append (u v : LatticeWalk) (h : u.value u.length = v.value 0) : LatticeWalk where
  length := u.length + v.length
  value i := if i ≤ u.length then u.value i else v.value (i - u.length)
  step i hi := by
    by_cases hlt : i < u.length
    · simpa only [ite_eq_left (show i + 1 ≤ u.length by omega), ite_eq_left hlt.le]
        using u.step i hlt
    · by_cases heq : i = u.length
      · subst i
        simpa [h] using v.step 0 (by omega)
      · have hgt : ¬i ≤ u.length := by omega
        have hgt' : ¬i + 1 ≤ u.length := by omega
        rw [ite_eq_right hgt', ite_eq_right hgt,
          show i + 1 - u.length = (i - u.length) + 1 by omega]
        exact v.step (i - u.length) (by omega)

/-- The initial part of an appended walk is unchanged. -/
theorem LatticeWalk.append_at_left (u v : LatticeWalk) (h : u.value u.length = v.value 0)
    (i : ℕ) (hi : i ≤ u.length) : (u.append v h).value i = u.value i := by
  simp [append, hi]

/-- The final part of an appended walk is a translate of the second walk's indices. -/
theorem LatticeWalk.append_at_right (u v : LatticeWalk) (h : u.value u.length = v.value 0)
    (i : ℕ) (hi : u.length ≤ i) : (u.append v h).value i = v.value (i - u.length) := by
  by_cases heq : i = u.length
  · subst i
    simp [append, h]
  · simp [append, show ¬i ≤ u.length by omega]

/-- Reflect the heights of a walk about half of `n`. -/
def LatticeWalk.reflect (u : LatticeWalk) (n : ℤ) : LatticeWalk where
  length := u.length
  value i := n - u.value i
  step i hi := by
    convert u.step i hi using 1
    rw [show n - u.value (i + 1) - (n - u.value i) = -(u.value (i + 1) - u.value i) by ring,
      abs_neg]

/-- Translate the heights of a walk. -/
def LatticeWalk.translate (u : LatticeWalk) (n : ℤ) : LatticeWalk where
  length := u.length
  value i := n + u.value i
  step i hi := by simpa only [add_sub_add_left_eq_sub] using u.step i hi

/-- Unit steps cannot skip an integer level between two upward endpoint values. -/
theorem LatticeWalk.intermediate_up (w : LatticeWalk) {i j : ℕ} (hij : i ≤ j)
    (hj : j ≤ w.length) {z : ℤ} (hi : w.value i ≤ z) (hz : z ≤ w.value j) :
    ∃ k, i ≤ k ∧ k ≤ j ∧ w.value k = z := by
  induction j, hij using Nat.le_induction with
  | base => exact ⟨i, le_rfl, le_rfl, by omega⟩
  | succ j hij ih =>
    by_cases hzj : z ≤ w.value j
    · obtain ⟨k, hik, hkj, hk⟩ := ih (by omega) hzj
      exact ⟨k, hik, by omega, hk⟩
    · have hs := (abs_le.mp (w.step j (by omega))).2
      exact ⟨j + 1, by omega, le_rfl, by omega⟩

/-- Unit steps cannot skip an integer level between two downward endpoint values. -/
theorem LatticeWalk.intermediate_down (w : LatticeWalk) {i j : ℕ} (hij : i ≤ j)
    (hj : j ≤ w.length) {z : ℤ} (hi : z ≤ w.value i) (hz : w.value j ≤ z) :
    ∃ k, i ≤ k ∧ k ≤ j ∧ w.value k = z := by
  obtain ⟨k, hik, hkj, hk⟩ := (w.reflect 0).intermediate_up hij hj
    (z := -z) (by dsimp [reflect]; omega) (by dsimp [reflect]; omega)
  exact ⟨k, hik, hkj, by dsimp [reflect] at hk; omega⟩

/-- Crooked upward passages visit the two required integer levels in reversed order. -/
theorem LatticeWalk.exact_up_turn (w : LatticeWalk) {i j : ℕ} (hj : j ≤ w.length)
    (hturn : UpTurn w.value i j) (hgap : w.value i + 2 < w.value j) :
    ∃ k l, i < k ∧ k < l ∧ l < j ∧ w.value k = w.value j - 1 ∧
      w.value l = w.value i + 1 := by
  obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := hturn
  obtain ⟨a, hia, hak, ha⟩ := w.intermediate_up hik (by omega) (by omega) hk
  obtain ⟨b, hkb, hbl, hb⟩ := w.intermediate_down hkl (by omega) (by omega) hl
  refine ⟨a, b, ?_, ?_, ?_, ha, hb⟩
  · by_contra! h
    have : a = i := by omega
    subst a
    omega
  · by_contra! h
    have : a = b := by omega
    subst a
    omega
  · by_contra! h
    have : b = j := by omega
    subst b
    omega

/-- A crooked unit-step traversal from zero to a specified nonnegative height. -/
structure CrookedWalk (n : ℕ) extends LatticeWalk where
  /-- The first value is zero. -/
  start : value 0 = 0
  /-- The last value is the specified height. -/
  finish : value length = n
  /-- All values remain between the endpoints. -/
  bounds : ∀ i ≤ length, 0 ≤ value i ∧ value i ≤ n
  /-- Every long passage has a reversed pair of near-endpoint visits. -/
  crooked : CrookedOn value 0 length

/-- Traversals of height at most two are crooked without any return condition. -/
def CrookedWalk.small (n : ℕ) (hn : n ≤ 2) : CrookedWalk n where
  length := n
  value i := i
  step i _ := by simp
  start := by simp
  finish := rfl
  bounds i hi := by exact_mod_cast And.intro (Nat.zero_le i) hi
  crooked := by
    intro i j _ hij hjn
    constructor <;> intro hgap <;> dsimp only at hgap <;> omega

/-- The recursive three-piece construction increases the traversed height by one. -/
def CrookedWalk.next (n : ℕ) (u : CrookedWalk (n + 2)) (v : CrookedWalk (n + 1)) :
    CrookedWalk (n + 3) := by
  let m := v.toLatticeWalk.reflect (n + 2)
  let t := u.toLatticeWalk.translate 1
  have h₁ : u.value u.length = m.value 0 := by
    simp [m, LatticeWalk.reflect, u.finish, v.start]
  let q := u.toLatticeWalk.append m h₁
  have hq : q.length = u.length + v.length := rfl
  have h₂ : q.value q.length = t.value 0 := by
    rw [LatticeWalk.append_at_right _ _ h₁ _ (by omega)]
    simp [q, m, t, LatticeWalk.append, LatticeWalk.reflect, LatticeWalk.translate,
      v.finish, u.start]
  let w := q.append t h₂
  have hw : w.length = u.length + v.length + u.length := rfl
  have wa (i : ℕ) (hi : i ≤ u.length) : w.value i = u.value i := by
    rw [LatticeWalk.append_at_left _ _ h₂ _ (by omega),
      LatticeWalk.append_at_left _ _ h₁ _ hi]
  have wb (i : ℕ) (ha : u.length ≤ i) (hb : i ≤ u.length + v.length) :
      w.value i = (n + 2 : ℤ) - v.value (i - u.length) := by
    rw [LatticeWalk.append_at_left _ _ h₂ _ (by exact hb),
      LatticeWalk.append_at_right _ _ h₁ _ ha]
    rfl
  have wc (i : ℕ) (hi : u.length + v.length ≤ i) :
      w.value i = 1 + u.value (i - (u.length + v.length)) := by
    rw [LatticeWalk.append_at_right _ _ h₂ _ hi]
    rfl
  have hleft (i : ℕ) (hi : i ≤ u.length) :
      0 ≤ w.value i ∧ w.value i ≤ (n + 3 : ℤ) - 1 := by
    rw [wa i hi]
    have h := u.bounds i hi
    push_cast at h
    omega
  have hmiddle (i : ℕ) (ha : u.length ≤ i) (hb : i ≤ u.length + v.length) :
      1 ≤ w.value i ∧ w.value i ≤ (n + 3 : ℤ) - 1 := by
    rw [wb i ha hb]
    have h := v.bounds (i - u.length) (by omega)
    push_cast at h
    omega
  have hright (i : ℕ) (ha : u.length + v.length ≤ i) (hb : i ≤ w.length) :
      1 ≤ w.value i ∧ w.value i ≤ (n + 3 : ℤ) := by
    rw [wc i ha]
    have h := u.bounds (i - (u.length + v.length)) (by omega)
    push_cast at h
    omega
  refine
    { w with
      start := ?_
      finish := ?_
      bounds := ?_
      crooked := ?_ }
  · rw [wa 0 (Nat.zero_le _), u.start]
  · rw [wc w.length (by omega)]
    have hl : w.length - (u.length + v.length) = u.length := by omega
    rw [hl, u.finish]
    push_cast
    omega
  · intro i hi
    by_cases hia : i ≤ u.length
    · have h := hleft i hia
      push_cast
      omega
    · by_cases hib : i ≤ u.length + v.length
      · have h := hmiddle i (by omega) hib
        push_cast
        omega
      · have h := hright i (by omega) hi
        push_cast
        omega
  · apply crookedOn_three_pieces w.value
      (a := u.length) (b := u.length + v.length) (n := (n + 3 : ℤ))
      (by omega) (by omega) hleft hmiddle hright
    · rw [wa u.length le_rfl, u.finish]
      push_cast
      omega
    · rw [wb (u.length + v.length) (by omega) le_rfl]
      simp [v.finish]
    · exact u.crooked.congr fun i _ hi ↦ (wa i hi).symm
    · exact ((v.crooked.reflect (n + 2)).shift u.length).congr
        fun i hi hj ↦ (wb i hi hj).symm
    · have h := ((u.crooked.translate 1).shift (u.length + v.length)).congr
        (v := w.value) fun i hi _ ↦ (wc i hi).symm
      exact h

/-- A finite crooked integer traversal exists for every height. -/
def crookedWalk : (n : ℕ) → CrookedWalk n
  | 0 => CrookedWalk.small 0 (by omega)
  | 1 => CrookedWalk.small 1 (by omega)
  | 2 => CrookedWalk.small 2 (by omega)
  | n + 3 => CrookedWalk.next n (crookedWalk (n + 2)) (crookedWalk (n + 1))

/-- Every passage has reversed visits within two integer levels of its endpoints. -/
theorem CrookedWalk.return_levels {n : ℕ} (w : CrookedWalk n) {i j : ℕ}
    (hij : i ≤ j) (hj : j ≤ w.length) :
    ∃ k l, i ≤ k ∧ k ≤ l ∧ l ≤ j ∧
      |w.value k - w.value j| ≤ 2 ∧ |w.value l - w.value i| ≤ 2 := by
  by_cases hup : w.value i + 2 < w.value j
  · obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := w.toLatticeWalk.exact_up_turn hj
      ((w.crooked i j (Nat.zero_le _) hij hj).1 hup) hup
    exact ⟨k, l, hik.le, hkl.le, hlj.le, abs_le.mpr ⟨by omega, by omega⟩,
      abs_le.mpr ⟨by omega, by omega⟩⟩
  · by_cases hdown : w.value j + 2 < w.value i
    · have hc := w.crooked.reflect 0
      obtain ⟨k, l, hik, hkl, hlj, hk, hl⟩ := (w.toLatticeWalk.reflect 0).exact_up_turn hj
        ((hc i j (Nat.zero_le _) hij hj).1 (by dsimp; omega))
        (by dsimp [LatticeWalk.reflect]; omega)
      dsimp [LatticeWalk.reflect] at hk hl
      exact ⟨k, l, hik.le, hkl.le, hlj.le, abs_le.mpr ⟨by omega, by omega⟩,
        abs_le.mpr ⟨by omega, by omega⟩⟩
    · exact ⟨i, j, le_rfl, hij, le_rfl, abs_le.mpr ⟨by omega, by omega⟩,
        abs_le.mpr ⟨by omega, by omega⟩⟩

end TopologyByExample.PseudoArcChains

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.CrookedWalkRealization
section _Consolidated_007

/-!
# Continuous realizations of finite crooked walks

The real-valued Lipschitz extension theorem realizes an integer walk without
developing a separate piecewise-linear interpolation API. Clamping the extension
to the walk's height interval preserves its Lipschitz constant and all vertices.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set NNReal

namespace TopologyByExample.PseudoArcChains

/-- The distance between two values is bounded by the number of intervening steps. -/
theorem LatticeWalk.abs_sub_le (w : LatticeWalk) (i j : ℕ)
    (hi : i ≤ w.length) (hj : j ≤ w.length) :
    |w.value i - w.value j| ≤ |(i : ℤ) - j| := by
  have forward (a b : ℕ) (hab : a ≤ b) (hb : b ≤ w.length) :
      |w.value b - w.value a| ≤ (b : ℤ) - a := by
    induction b, hab using Nat.le_induction with
    | base => simp
    | succ b hab ih =>
      have hs := w.step b (by omega)
      have hprev := ih (by omega)
      calc
        |w.value (b + 1) - w.value a| ≤
            |w.value (b + 1) - w.value b| + |w.value b - w.value a| := _root_.abs_sub_le _ _ _
        _ ≤ (b + 1 : ℕ) - (a : ℤ) := by push_cast; omega
  rcases le_total i j with hij | hji
  · rw [abs_sub_comm (w.value i), abs_of_nonpos (show (i : ℤ) - j ≤ 0 by omega)]
    have h := forward i j hij hj
    omega
  · rw [abs_of_nonneg (show 0 ≤ (i : ℤ) - j by omega)]
    exact forward j i hji hi

/-- A finite lattice walk admits a real 1-Lipschitz extension through its vertices. -/
theorem LatticeWalk.exists_real_extension (w : LatticeWalk) :
    ∃ p : ℝ → ℝ, LipschitzWith 1 p ∧ ∀ i ≤ w.length, p i = w.value i := by
  let s : Set ℝ := {x | ∃ i ≤ w.length, x = i}
  let f : ℝ → ℝ := fun x ↦ (w.value ⌊x⌋₊ : ℝ)
  have hf : LipschitzOnWith 1 f s := by
    apply LipschitzOnWith.of_dist_le_mul
    rintro _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩
    simp only [f, Nat.floor_natCast, NNReal.coe_one, one_mul, Real.dist_eq]
    exact_mod_cast w.abs_sub_le i j hi hj
  obtain ⟨p, hp, he⟩ := hf.extend_real
  refine ⟨p, hp, ?_⟩
  intro i hi
  simpa [f] using (he ⟨i, hi, rfl⟩).symm

/-- The extension may be kept inside the same height interval as the crooked walk. -/
theorem CrookedWalk.exists_bounded_real_extension {n : ℕ} (w : CrookedWalk n) :
    ∃ p : ℝ → ℝ, LipschitzWith 1 p ∧ (∀ x, p x ∈ Icc (0 : ℝ) n) ∧
      ∀ i ≤ w.length, p i = w.value i := by
  obtain ⟨g, hg, he⟩ := w.toLatticeWalk.exists_real_extension
  refine ⟨fun x ↦ max 0 (min n (g x)), (hg.const_min n).const_max 0, ?_, ?_⟩
  · intro x
    exact ⟨le_max_left _ _, max_le (by positivity) (min_le_left _ _)⟩
  · intro i hi
    dsimp only
    rw [he i hi]
    have h := w.bounds i hi
    have h₀ : 0 ≤ (w.value i : ℝ) := by exact_mod_cast h.1
    have h₁ : (w.value i : ℝ) ≤ n := by exact_mod_cast h.2
    rw [min_eq_right h₁, max_eq_right h₀]

/-- A selected bounded real realization of the finite crooked walk. -/
def CrookedWalk.realization {n : ℕ} (w : CrookedWalk n) : ℝ → ℝ :=
  w.exists_bounded_real_extension.choose

/-- The chosen real realization is 1-Lipschitz. -/
theorem CrookedWalk.lipschitz_realization {n : ℕ} (w : CrookedWalk n) :
    LipschitzWith 1 w.realization := w.exists_bounded_real_extension.choose_spec.1

/-- The chosen real realization stays in the walk's height interval. -/
theorem CrookedWalk.realization_mem {n : ℕ} (w : CrookedWalk n) (x : ℝ) :
    w.realization x ∈ Icc (0 : ℝ) n := w.exists_bounded_real_extension.choose_spec.2.1 x

/-- The chosen real realization passes through every vertex of the walk. -/
theorem CrookedWalk.realization_vertex {n : ℕ} (w : CrookedWalk n) (i : ℕ)
    (hi : i ≤ w.length) : w.realization i = w.value i :=
  w.exists_bounded_real_extension.choose_spec.2.2 i hi

/-- A positive-height walk has positive length. -/
theorem CrookedWalk.length_pos {n : ℕ} (w : CrookedWalk n) (hn : 0 < n) : 0 < w.length := by
  by_contra! h
  have he : w.length = 0 := by omega
  have hs := w.start
  have hf := w.finish
  rw [he, hs] at hf
  omega

/-- Rescale both coordinates so the traversal starts at zero and ends at one. -/
def CrookedWalk.normalized {n : ℕ} (w : CrookedWalk n) : ℝ → ℝ :=
  fun t ↦ w.realization (w.length * t) / n

/-- The normalized traversal is continuous. -/
theorem CrookedWalk.continuous_normalized {n : ℕ} (w : CrookedWalk n) :
    Continuous w.normalized :=
  (w.lipschitz_realization.continuous.comp (continuous_const.mul continuous_id)).div_const n

/-- Normalization preserves the left endpoint. -/
@[simp] theorem CrookedWalk.normalized_zero {n : ℕ} (w : CrookedWalk n) : w.normalized 0 = 0 := by
  have h₀ : w.realization 0 = 0 := by
    simpa [w.start] using w.realization_vertex 0 (Nat.zero_le _)
  simp [normalized, h₀]

/-- Normalization preserves the right endpoint when the height is positive. -/
@[simp] theorem CrookedWalk.normalized_one {n : ℕ} (w : CrookedWalk n) (hn : 0 < n) :
    w.normalized 1 = 1 := by
  simp [normalized, w.realization_vertex w.length le_rfl, w.finish, Nat.ne_zero_of_lt hn]

/-- Every value of the normalized traversal lies in the unit interval. -/
theorem CrookedWalk.normalized_mem {n : ℕ} (w : CrookedWalk n) (hn : 0 < n) (t : ℝ) :
    w.normalized t ∈ Icc (0 : ℝ) 1 := by
  have h := w.realization_mem (w.length * t)
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  exact ⟨div_nonneg h.1 hn'.le, (div_le_one hn').mpr h.2⟩

/-- Values at the normalized parameter vertices are the normalized integer heights. -/
theorem CrookedWalk.normalized_vertex {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    (i : ℕ) (hi : i ≤ w.length) : w.normalized (i / (w.length : ℝ)) = w.value i / (n : ℝ) := by
  have hL : (w.length : ℝ) ≠ 0 := by exact_mod_cast (w.length_pos hn).ne'
  simp [normalized, mul_div_cancel₀ _ hL, w.realization_vertex i hi]

/-- The normalized traversal has the expected global Lipschitz bound. -/
theorem CrookedWalk.lipschitz_normalized {n : ℕ} (w : CrookedWalk n) (hn : 0 < n) :
    LipschitzWith ⟨(w.length : ℝ) / n, by positivity⟩ w.normalized := by
  apply LipschitzWith.of_dist_le_mul
  intro x y
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have hg := w.lipschitz_realization.dist_le_mul (w.length * x) (w.length * y)
  simp only [NNReal.coe_one, one_mul, Real.dist_eq] at hg
  change |w.realization (w.length * x) / n - w.realization (w.length * y) / n| ≤
    (w.length : ℝ) / n * |x - y|
  rw [div_sub_div_same, abs_div, abs_of_pos hn']
  calc
    |w.realization (w.length * x) - w.realization (w.length * y)| / n ≤
        |(w.length : ℝ) * x - w.length * y| / n := div_le_div_of_nonneg_right hg hn'.le
    _ = (w.length : ℝ) / n * |x - y| := by
      rw [← mul_sub, abs_mul, abs_of_nonneg (Nat.cast_nonneg w.length)]
      ring

/-- Near a vertex, the horizontal error is bounded by the unnormalized parameter error. -/
theorem CrookedWalk.normalized_vertex_bound {n : ℕ} (w : CrookedWalk n) (hn : 0 < n)
    (i : ℕ) (hi : i ≤ w.length) (t : ℝ) :
    |w.normalized t - (w.value i : ℝ) / n| ≤ |(w.length : ℝ) * t - i| / n := by
  have hn' : (0 : ℝ) < n := by exact_mod_cast hn
  have h := w.lipschitz_realization.dist_le_mul (w.length * t) i
  rw [w.realization_vertex i hi] at h
  simp only [NNReal.coe_one, one_mul, Real.dist_eq] at h
  dsimp only [normalized]
  rw [div_sub_div_same, abs_div, abs_of_pos hn']
  exact div_le_div_of_nonneg_right h hn'.le

end TopologyByExample.PseudoArcChains

end
end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.DenseCompleteGDelta
section _Consolidated_008

/-!
# Dense completely metrizable subspaces are G-delta

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample

/-- A dense completely metrizable subspace of a Hausdorff space is G-delta. -/
theorem isGδ_of_dense_of_completelyMetrizable {X : Type*} [TopologicalSpace X] [T2Space X]
    {S : Set X} (hS : Dense S) [IsCompletelyMetrizableSpace S] : IsGδ S := by
  let := upgradeIsCompletelyMetrizable S
  have hU : ∀ (n : ℕ) (y : S), ∃ U : Set X, IsOpen U ∧
      ((↑) : S → X) ⁻¹' U = Metric.ball y (1 / (n + 1 : ℝ)) := by
    intro n y
    exact Topology.IsInducing.subtypeVal.isOpen_iff.mp Metric.isOpen_ball
  choose U hUopen hUeq using hU
  have he : S = ⋂ n, ⋃ y : S, U n y := by
    ext x
    constructor
    · intro hx
      apply mem_iInter.mpr
      intro n
      apply mem_iUnion.mpr
      refine ⟨⟨x, hx⟩, ?_⟩
      have hm : (⟨x, hx⟩ : S) ∈ Metric.ball ⟨x, hx⟩ (1 / (n + 1 : ℝ)) :=
        Metric.mem_ball_self (by positivity)
      rwa [← hUeq n ⟨x, hx⟩] at hm
    · intro hx
      let L : Filter S := comap ((↑) : S → X) (𝓝 x)
      have : L.NeBot := hS.comap_val_nhds_neBot x
      have hc : Cauchy L := by
        apply Metric.cauchy_iff.mpr
        refine ⟨inferInstance, ?_⟩
        intro ε hε
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
        obtain ⟨y, hy⟩ := mem_iUnion.mp (mem_iInter.mp hx n)
        refine ⟨((↑) : S → X) ⁻¹' U n y, ?_, ?_⟩
        · exact preimage_mem_comap ((hUopen n y).mem_nhds hy)
        · intro a ha b hb
          rw [hUeq n y] at ha hb
          have hab := dist_triangle a y b
          have ha' := Metric.mem_ball.mp ha
          have hb' := Metric.mem_ball.mp hb
          rw [dist_comm y b] at hab
          linarith
      obtain ⟨y, hy⟩ := cauchy_iff_exists_le_nhds.mp hc
      have he : (y : X) = x := tendsto_nhds_unique
        (continuous_subtypeVal.continuousAt.tendsto.mono_left hy) tendsto_comap
      exact he ▸ y.property
  rw [he]
  exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_iUnion (hUopen n)

end TopologyByExample

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.KatetovUltrafilter
section _Consolidated_009

/-!
# Katětov's theorem on ultrafilters fixed by a self-map of `ℕ`

If a map `g : ℕ → ℕ` fixes an ultrafilter `U` (`U.map g = U`), then `g n = n` for `U`-almost all `n`
(`TopologyByExample.KatetovUltrafilter.fixed_mem`). Otherwise `g` moves `U`-almost every point
downwards or `U`-almost every point upwards. In each case a parity colouring of `ℕ` (of the
length of a descending chain, or of the index of a block of an increasing sequence of blocks) is
changed by `g` at `U`-almost every point, which is impossible since `U.map g = U`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter

namespace TopologyByExample.KatetovUltrafilter

variable {U : Ultrafilter ℕ} {g : ℕ → ℕ}

/-- If `g` fixes `U`, then `g` cannot change a two-colouring at `U`-almost every point. -/
theorem false_of_colouring (hU : U.map g = U) {W : Set ℕ} (hW : W ∈ U) (c : ℕ → Bool)
    (hc : ∀ n ∈ W, c (g n) ≠ c n) : False := by
  have key : ∀ b : Bool, {n | c n = b} ∈ U → False := fun b h ↦ by
    have h2 : g ⁻¹' {n | c n = b} ∈ U := by
      have : {n | c n = b} ∈ U.map g := by rw [hU]; exact h
      exact Ultrafilter.mem_map.1 this
    obtain ⟨n, ⟨hnW, hn1⟩, hn2⟩ := Ultrafilter.nonempty_of_mem (inter_mem (inter_mem hW h) h2)
    simp only [mem_ofPred_eq, mem_preimage] at hn1 hn2
    exact hc n hnW (hn2.trans hn1.symm)
  rcases U.mem_or_compl_mem {n | c n = true} with h | h
  · exact key true h
  · exact key false (by
      convert h using 1
      ext n
      simp)

/-- The length of the descent of `n` along `g` while the measure `μ` decreases. -/
def descLen (g μ : ℕ → ℕ) (n : ℕ) : ℕ :=
  if h : μ (g n) < μ n then descLen g μ (g n) + 1 else 0
termination_by μ n
decreasing_by exact h

/-- One step of descent. -/
theorem descLen_of_lt {μ : ℕ → ℕ} {n : ℕ} (h : μ (g n) < μ n) :
    descLen g μ n = descLen g μ (g n) + 1 := by
  rw [descLen]
  simp only [h, ↓reduceDIte]

/-- If `g` fixes `U`, it cannot decrease a measure at `U`-almost every point. -/
theorem false_of_decreasing (hU : U.map g = U) {W : Set ℕ} (hW : W ∈ U) (μ : ℕ → ℕ)
    (hμ : ∀ n ∈ W, μ (g n) < μ n) : False := by
  refine false_of_colouring hU hW (fun n ↦ (descLen g μ n).bodd) fun n hn ↦ ?_
  simp only [descLen_of_lt (hμ n hn), Nat.bodd_succ]
  cases (descLen g μ (g n)).bodd <;> simp

/-- The block endpoints: every `i < b k` has `g i < b (k + 1)`. -/
def blocks (g : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | k + 1 => blocks g k + 1 + ∑ i ∈ Finset.range (blocks g k), g i

/-- Each block endpoint is smaller than the next. -/
theorem blocks_succ_gt (k : ℕ) : blocks g k < blocks g (k + 1) := by
  simp only [blocks]
  omega

/-- The block endpoints are strictly increasing. -/
theorem blocks_mono : StrictMono (blocks g) := strictMono_nat_of_lt_succ blocks_succ_gt

/-- The `k`-th block endpoint is at least `k`. -/
theorem le_blocks (k : ℕ) : k ≤ blocks g k := blocks_mono.le_apply

/-- A point before the `k`-th block endpoint is sent before the next one. -/
theorem apply_lt_blocks {i k : ℕ} (hi : i < blocks g k) : g i < blocks g (k + 1) := by
  have : g i ≤ ∑ j ∈ Finset.range (blocks g k), g j :=
    Finset.single_le_sum (fun _ _ ↦ Nat.zero_le _) (Finset.mem_range.2 hi)
  simp only [blocks]
  omega

/-- Every natural number lies before some block endpoint. -/
theorem exists_lt_blocks (n : ℕ) : ∃ k, n < blocks g (k + 1) :=
  ⟨n, (le_blocks n).trans_lt (blocks_succ_gt n)⟩

/-- The index of the block containing `n`. -/
def blockOf (g : ℕ → ℕ) (n : ℕ) : ℕ := Nat.find (exists_lt_blocks (g := g) n)

/-- A number lies before the end of its block. -/
theorem lt_blocks_blockOf (n : ℕ) : n < blocks g (blockOf g n + 1) :=
  Nat.find_spec (exists_lt_blocks n)

/-- A number lies at or after the start of its block. -/
theorem blocks_blockOf_le (n : ℕ) : blocks g (blockOf g n) ≤ n := by
  rcases h : blockOf g n with _ | k
  · simp [blocks]
  · have := Nat.find_min (exists_lt_blocks (g := g) n) (m := k)
      (by unfold blockOf at h; omega)
    omega

/-- If `g` fixes `U`, it cannot increase `U`-almost every point. -/
theorem false_of_increasing (hU : U.map g = U) {W : Set ℕ} (hW : W ∈ U)
    (hgt : ∀ n ∈ W, n < g n) : False := by
  have hge : ∀ n ∈ W, blockOf g n ≤ blockOf g (g n) := fun n hn ↦ by
    by_contra h
    push Not at h
    have h1 := lt_blocks_blockOf (g := g) (g n)
    have h2 := (blocks_mono (g := g)).monotone (show blockOf g (g n) + 1 ≤ blockOf g n by omega)
    have h3 := blocks_blockOf_le (g := g) n
    have := hgt n hn
    omega
  have hle : ∀ n ∈ W, blockOf g (g n) ≤ blockOf g n + 1 := fun n _ ↦
    Nat.find_min' _ (apply_lt_blocks (lt_blocks_blockOf n))
  have hsplit : {n ∈ W | blockOf g (g n) = blockOf g n} ∪
      {n ∈ W | blockOf g (g n) = blockOf g n + 1} ∈ U := by
    refine mem_of_superset hW fun n hn ↦ ?_
    rcases (hge n hn).eq_or_lt with h | h
    · exact Or.inl ⟨hn, h.symm⟩
    · exact Or.inr ⟨hn, le_antisymm (hle n hn) h⟩
  rcases Ultrafilter.union_mem_iff.1 hsplit with h | h
  · refine false_of_decreasing hU h (fun n ↦ blocks g (blockOf g n + 1) - n) fun n hn ↦ ?_
    have h1 := lt_blocks_blockOf (g := g) (g n)
    rw [hn.2] at h1
    have := hgt n hn.1
    simp only [hn.2]
    omega
  · refine false_of_colouring hU h (fun n ↦ (blockOf g n).bodd) fun n hn ↦ ?_
    simp only [hn.2, Nat.bodd_succ]
    cases (blockOf g n).bodd <;> simp

/-- Katětov's theorem: a self-map of `ℕ` fixing an ultrafilter `U` is the identity on a member
of `U`. -/
theorem fixed_mem (hU : U.map g = U) : {n | g n = n} ∈ U := by
  by_contra h
  have hW : {n | g n < n} ∪ {n | n < g n} ∈ U := by
    refine mem_of_superset (Ultrafilter.compl_mem_iff_notMem.2 h) fun n hn ↦ ?_
    rcases lt_or_gt_of_ne (show g n ≠ n from hn) with h' | h'
    · exact Or.inl h'
    · exact Or.inr h'
  rcases Ultrafilter.union_mem_iff.1 hW with h' | h'
  · exact false_of_decreasing hU h' id fun n hn ↦ hn
  · exact false_of_increasing hU h' fun n hn ↦ hn

end TopologyByExample.KatetovUltrafilter

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.LocallyConnectedOrder
section _Consolidated_010

/-!
# Connected and locally connected linearly ordered spaces are locally compact

We prove that every preconnected linearly ordered topological space (LOTS) is locally compact
(`locallyCompactSpace_of_preconnectedSpace_orderTopology`), and more generally that every locally
connected LOTS is locally compact (`locallyCompactSpace_of_locallyConnectedSpace_orderTopology`).

A preconnected LOTS is densely ordered and order-complete (every nonempty bounded-above subset has
a least upper bound, and dually for greatest lower bounds), so it carries a
`ConditionallyCompleteLinearOrder` compatible with its topology; hence every closed interval
`[a, b]` is compact and forms a local base of compact neighborhoods. For a locally connected LOTS,
every point has an open connected (hence order-convex) neighborhood whose subspace topology
coincides with its induced order topology.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

private theorem denselyOrdered_of_preconnectedSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] : DenselyOrdered X := by
  refine ⟨fun a b hab ↦ ?_⟩
  by_contra h
  push Not at h
  have hIic_eq : Iic a = Iio b := by
    ext x
    simp only [mem_Iic, mem_Iio]
    exact ⟨fun hx ↦ lt_of_le_of_lt hx hab, fun hx ↦ not_lt.mp fun hax ↦ not_le_of_gt hx (h x hax)⟩
  have hIci_eq : Ici b = Ioi a := by
    ext x
    simp only [mem_Ici, mem_Ioi]
    exact ⟨fun hx ↦ lt_of_lt_of_le hab hx, fun hx ↦ h x hx⟩
  have hU : IsOpen (Iic a) := hIic_eq ▸ isOpen_Iio
  have hV : IsOpen (Ici b) := hIci_eq ▸ isOpen_Ioi
  have hcov : univ ⊆ Iic a ∪ Ici b := by
    intro x _
    by_cases hxa : x ≤ a
    · exact Or.inl hxa
    · exact Or.inr (h x (lt_of_not_ge hxa))
  have hne1 : (univ ∩ Iic a).Nonempty := ⟨a, trivial, le_rfl⟩
  have hne2 : (univ ∩ Ici b).Nonempty := ⟨b, trivial, le_rfl⟩
  obtain ⟨c, _, hca, hbc⟩ :=
    PreconnectedSpace.isPreconnected_univ (Iic a) (Ici b) hU hV hcov hne1 hne2
  exact not_lt_of_ge (hbc.trans hca) hab

private theorem exists_isLUB_of_preconnectedSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] {S : Set X} (hne : S.Nonempty) (hbdd : BddAbove S) :
    ∃ s : X, IsLUB S s := by
  by_cases hmax : ∃ m ∈ S, ∀ s ∈ S, s ≤ m
  · obtain ⟨m, hmS, hm⟩ := hmax
    exact ⟨m, hm, fun y hy ↦ hy hmS⟩
  push Not at hmax
  by_contra hnolub
  let A : Set X := {y | ∃ s ∈ S, y ≤ s}
  let B : Set X := {y | ∀ s ∈ S, s < y}
  have hA_open : IsOpen A := by
    rw [isOpen_iff_mem_nhds]
    intro y ⟨s, hsS, hys⟩
    obtain ⟨s', hs'S, hss'⟩ := hmax s hsS
    refine Filter.mem_of_superset (isOpen_Iio.mem_nhds (lt_of_le_of_lt hys hss')) ?_
    intro z hz
    exact ⟨s', hs'S, hz.le⟩
  have hB_open : IsOpen B := by
    rw [isOpen_iff_mem_nhds]
    intro y hy
    have hyub : y ∈ upperBounds S := fun s hs ↦ (hy s hs).le
    have hnotlub : ¬ IsLUB S y := fun h ↦ hnolub ⟨y, h⟩
    have hnotlb : ¬ y ∈ lowerBounds (upperBounds S) := fun h ↦ hnotlub ⟨hyub, h⟩
    rw [mem_lowerBounds] at hnotlb
    push Not at hnotlb
    obtain ⟨z, hzub, hzy⟩ := hnotlb
    refine Filter.mem_of_superset (isOpen_Ioi.mem_nhds hzy) ?_
    intro w hw s hs
    exact lt_of_le_of_lt (hzub hs) hw
  have hcov : univ ⊆ A ∪ B := by
    intro y _
    by_cases h : ∀ s ∈ S, s < y
    · exact Or.inr h
    · push Not at h
      exact Or.inl h
  have hneA : (univ ∩ A).Nonempty := by
    obtain ⟨s, hs⟩ := hne
    exact ⟨s, trivial, s, hs, le_rfl⟩
  have hneB : (univ ∩ B).Nonempty := by
    obtain ⟨u, hu⟩ := hbdd
    refine ⟨u, trivial, fun s hs ↦ ?_⟩
    obtain ⟨s', hs'S, hss'⟩ := hmax s hs
    exact lt_of_lt_of_le hss' (hu hs'S)
  obtain ⟨c, _, ⟨s, hsS, hcs⟩, hcB⟩ :=
    PreconnectedSpace.isPreconnected_univ A B hA_open hB_open hcov hneA hneB
  exact not_lt_of_ge hcs (hcB s hsS)

private theorem exists_isGLB_of_preconnectedSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] {S : Set X} (hne : S.Nonempty) (hbdd : BddBelow S) :
    ∃ s : X, IsGLB S s := by
  have : PreconnectedSpace Xᵒᵈ :=
    ⟨fun U V hU hV hcov hne1 hne2 ↦
      PreconnectedSpace.isPreconnected_univ (α := X) U V hU hV hcov hne1 hne2⟩
  have hne' : (OrderDual.ofDual ⁻¹' S).Nonempty := hne
  have hbdd' : BddAbove (OrderDual.ofDual ⁻¹' S) := hbdd
  obtain ⟨s, hs⟩ := exists_isLUB_of_preconnectedSpace_orderTopology (X := Xᵒᵈ) hne' hbdd'
  exact ⟨OrderDual.ofDual s, hs⟩

private theorem isCompact_Icc_of_preconnected
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] [Nonempty X] (a b : X) : IsCompact (Icc a b) := by
  classical
  let x₀ : X := Classical.arbitrary X
  let c : ConditionallyCompleteLinearOrder X := {
    (inferInstance : LinearOrder X), (inferInstance : Lattice X) with
    sSup S := if h : S.Nonempty ∧ BddAbove S then
      (exists_isLUB_of_preconnectedSpace_orderTopology h.1 h.2).choose else x₀
    sInf S := if h : S.Nonempty ∧ BddBelow S then
      (exists_isGLB_of_preconnectedSpace_orderTopology h.1 h.2).choose else x₀
    isLUB_csSup S hne hbdd := by
      have h : S.Nonempty ∧ BddAbove S := ⟨hne, hbdd⟩
      simp only [h]
      exact (exists_isLUB_of_preconnectedSpace_orderTopology h.1 h.2).choose_spec
    isGLB_csInf S hne hbdd := by
      have h : S.Nonempty ∧ BddBelow S := ⟨hne, hbdd⟩
      simp only [h]
      exact (exists_isGLB_of_preconnectedSpace_orderTopology h.1 h.2).choose_spec
    csSup_of_not_bddAbove S h := by
      have h' : ¬ (S.Nonempty ∧ BddAbove S) := fun h1 ↦ h h1.2
      simp [h']
    csInf_of_not_bddBelow S h := by
      have h' : ¬ (S.Nonempty ∧ BddBelow S) := fun h1 ↦ h h1.2
      simp [h']
  }
  exact @isCompact_Icc X _ c.toPreorder
    (@ConditionallyCompleteLinearOrder.toCompactIccSpace X c _ _) a b

/-- Every preconnected linearly ordered topological space is locally compact. -/
theorem locallyCompactSpace_of_preconnectedSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [PreconnectedSpace X] : LocallyCompactSpace X := by
  by_cases hneX : Nonempty X
  · have : DenselyOrdered X := denselyOrdered_of_preconnectedSpace_orderTopology
    have hcomp : ∀ a b : X, IsCompact (Icc a b) := isCompact_Icc_of_preconnected
    refine ⟨fun x s hs ↦ ?_⟩
    by_cases hlt : ∃ a : X, a < x <;> by_cases hgt : ∃ b : X, x < b
    · obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hs hlt
      obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds hs hgt
      obtain ⟨l', hll', hl'x⟩ := exists_between hlx
      obtain ⟨u', hxu', hu'u⟩ := exists_between hxu
      refine ⟨Icc l' u',
        Filter.mem_of_superset (isOpen_Ioo.mem_nhds ⟨hl'x, hxu'⟩) Ioo_subset_Icc_self,
        ?_, hcomp l' u'⟩
      intro y ⟨hly, hyu⟩
      rcases le_total y x with hyx | hxy
      · exact hIoc ⟨lt_of_lt_of_le hll' hly, hyx⟩
      · exact hIco ⟨hxy, lt_of_le_of_lt hyu hu'u⟩
    · obtain ⟨l, hlx, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hs hlt
      obtain ⟨l', hll', hl'x⟩ := exists_between hlx
      have hmax : ∀ y : X, y ≤ x := fun y ↦ not_lt.mp fun hy ↦ hgt ⟨y, hy⟩
      refine ⟨Icc l' x, Filter.mem_of_superset (isOpen_Ioi.mem_nhds hl'x)
        (fun y hy ↦ ⟨hy.le, hmax y⟩), ?_, hcomp l' x⟩
      intro y ⟨hly, hyx⟩
      exact hIoc ⟨lt_of_lt_of_le hll' hly, hyx⟩
    · obtain ⟨u, hxu, hIco⟩ := exists_Ico_subset_of_mem_nhds hs hgt
      obtain ⟨u', hxu', hu'u⟩ := exists_between hxu
      have hmin : ∀ y : X, x ≤ y := fun y ↦ not_lt.mp fun hy ↦ hlt ⟨y, hy⟩
      refine ⟨Icc x u', Filter.mem_of_superset (isOpen_Iio.mem_nhds hxu')
        (fun y hy ↦ ⟨hmin y, hy.le⟩), ?_, hcomp x u'⟩
      intro y ⟨hxy, hyu⟩
      exact hIco ⟨hxy, lt_of_le_of_lt hyu hu'u⟩
    · have hsub : ∀ y : X, y = x := fun y ↦
        le_antisymm (not_lt.mp fun hy ↦ hgt ⟨y, hy⟩) (not_lt.mp fun hy ↦ hlt ⟨y, hy⟩)
      refine ⟨{x}, Filter.mem_of_superset univ_mem (fun y _ ↦ hsub y),
        singleton_subset_iff.mpr (mem_of_mem_nhds hs), isCompact_singleton⟩
  · refine ⟨fun x _ _ ↦ (hneX ⟨x⟩).elim⟩

private theorem orderTopology_subtype_of_isOpen_ordConnected
    {X : Type*} [τ : TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    {V : Set X} (hVopen : IsOpen V) (hVconv : V.OrdConnected) :
    OrderTopology V := by
  constructor
  apply le_antisymm
  · change _ ≤ TopologicalSpace.generateFrom _
    rw [TopologicalSpace.le_generateFrom_iff_subset_isOpen]
    rintro s ⟨a, rfl | rfl⟩
    · exact isOpen_Ioi.preimage continuous_subtypeVal
    · exact isOpen_Iio.preimage continuous_subtypeVal
  · intro S hS
    let tOrd : TopologicalSpace V :=
      TopologicalSpace.generateFrom {s | ∃ a : V, s = Ioi a ∨ s = Iio a}
    change @IsOpen V tOrd S
    have hV_val_open : IsOpen (Subtype.val '' S) :=
      hVopen.isOpenMap_subtypeVal S hS
    rw [@isOpen_iff_mem_nhds V tOrd]
    intro v hvS
    have hmem : Subtype.val '' S ∈ 𝓝 v.val :=
      hV_val_open.mem_nhds ⟨v, hvS, rfl⟩
    have hleft : ∃ L : Set V, @IsOpen V tOrd L ∧ v ∈ L ∧ ∀ w ∈ L, w ≤ v → w ∈ S := by
      by_cases hlt : (Iio v.val).Nonempty
      · obtain ⟨l, hlv, hIoc⟩ := exists_Ioc_subset_of_mem_nhds hmem hlt
        by_cases hlV : l ∈ V
        · refine ⟨Ioi ⟨l, hlV⟩, TopologicalSpace.isOpen_generateFrom_of_mem ⟨⟨l, hlV⟩, Or.inl rfl⟩,
            hlv, fun w hw hwv ↦ ?_⟩
          obtain ⟨u, huS, huw⟩ := hIoc ⟨hw, hwv⟩
          exact Subtype.ext huw ▸ huS
        · refine ⟨univ, @isOpen_univ V tOrd, trivial, fun w _ hwv ↦ ?_⟩
          have hlw : l < w.val := by
            by_contra hwl
            have hwl' : w.val ≤ l := not_lt.mp hwl
            exact hlV (hVconv.out w.property v.property ⟨hwl', hlv.le⟩)
          obtain ⟨u, huS, huw⟩ := hIoc ⟨hlw, hwv⟩
          exact Subtype.ext huw ▸ huS
      · refine ⟨univ, @isOpen_univ V tOrd, trivial, fun w _ hwv ↦ ?_⟩
        have hweq : w = v := Subtype.ext (le_antisymm hwv (not_lt.mp fun h ↦ hlt ⟨w.val, h⟩))
        exact hweq ▸ hvS
    have hright : ∃ R : Set V, @IsOpen V tOrd R ∧ v ∈ R ∧ ∀ w ∈ R, v ≤ w → w ∈ S := by
      by_cases hgt : (Ioi v.val).Nonempty
      · obtain ⟨u, hvu, hIco⟩ := exists_Ico_subset_of_mem_nhds hmem hgt
        by_cases huV : u ∈ V
        · refine ⟨Iio ⟨u, huV⟩, TopologicalSpace.isOpen_generateFrom_of_mem ⟨⟨u, huV⟩, Or.inr rfl⟩,
            hvu, fun w hw hvw ↦ ?_⟩
          obtain ⟨z, hzS, hzw⟩ := hIco ⟨hvw, hw⟩
          exact Subtype.ext hzw ▸ hzS
        · refine ⟨univ, @isOpen_univ V tOrd, trivial, fun w _ hvw ↦ ?_⟩
          have hwu : w.val < u := by
            by_contra huw
            have huw' : u ≤ w.val := not_lt.mp huw
            exact huV (hVconv.out v.property w.property ⟨hvu.le, huw'⟩)
          obtain ⟨z, hzS, hzw⟩ := hIco ⟨hvw, hwu⟩
          exact Subtype.ext hzw ▸ hzS
      · refine ⟨univ, @isOpen_univ V tOrd, trivial, fun w _ hvw ↦ ?_⟩
        have hweq : w = v := Subtype.ext (le_antisymm (not_lt.mp fun h ↦ hgt ⟨w.val, h⟩) hvw)
        exact hweq ▸ hvS
    obtain ⟨L, hLo, hvL, hLS⟩ := hleft
    obtain ⟨R, hRo, hvR, hRS⟩ := hright
    refine Filter.mem_of_superset ((@IsOpen.inter V tOrd L R hLo hRo).mem_nhds ⟨hvL, hvR⟩) ?_
    intro w ⟨hwL, hwR⟩
    rcases le_total w v with hwv | hvw
    · exact hLS w hwL hwv
    · exact hRS w hwR hvw

/-- Every locally connected linearly ordered topological space is locally compact. -/
theorem locallyCompactSpace_of_locallyConnectedSpace_orderTopology
    {X : Type*} [TopologicalSpace X] [LinearOrder X] [OrderTopology X]
    [LocallyConnectedSpace X] : LocallyCompactSpace X := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨V, ⟨hVopen, hxV, hVconn⟩, hVs⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp hs
  have hVord : OrderTopology V :=
    orderTopology_subtype_of_isOpen_ordConnected hVopen hVconn.isPreconnected.ordConnected
  have hVpre : PreconnectedSpace V :=
    Subtype.preconnectedSpace hVconn.isPreconnected
  have hVlc : LocallyCompactSpace V :=
    locallyCompactSpace_of_preconnectedSpace_orderTopology (X := V)
  obtain ⟨K, hKnhds, _, hKcomp⟩ :=
    hVlc.local_compact_nhds ⟨x, hxV⟩ univ univ_mem
  refine ⟨Subtype.val '' K, ?_, ?_, hKcomp.image continuous_subtypeVal⟩
  · rw [mem_nhds_iff] at hKnhds ⊢
    obtain ⟨W, hWK, hWopen, hxW⟩ := hKnhds
    exact ⟨Subtype.val '' W, image_mono hWK, hVopen.isOpenMap_subtypeVal W hWopen,
      ⟨⟨x, hxV⟩, hxW, rfl⟩⟩
  · rintro _ ⟨w, _, rfl⟩
    exact hVs w.property

end TopologyByExample

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.RefinementSequence
section _Consolidated_011

/-!
# Convergent sequences for dense-open refinements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section
open Set Filter Topology
namespace TopologyByExample

/-- Every point of a first-countable perfect Baire space is approached by a countable
set with dense complement, whose only possible missing limit is that point. -/
theorem exists_refinement_sequence_set {X : Type*} [TopologicalSpace X]
    [T2Space X] [FirstCountableTopology X] [PerfectSpace X] [BaireSpace X] (p : X) :
    ∃ K : Set X, K.Countable ∧ p ∉ K ∧ p ∈ closure K ∧
      IsClosed (insert p K) ∧ Dense Kᶜ := by
  obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp ((dense_compl_singleton p) p)
  refine ⟨range u, countable_range u, ?_, ?_, ht.isCompact_insert_range.isClosed, ?_⟩
  · rintro ⟨n, hn⟩
    exact hu n (by simpa using hn)
  · exact mem_closure_of_tendsto ht (Eventually.of_forall fun n => mem_range_self n)
  · have hd : Dense (⋂ n, ({u n}ᶜ : Set X)) :=
      dense_iInter_of_isOpen (fun _ => isOpen_compl_singleton)
        (fun n => dense_compl_singleton (u n))
    simpa only [← compl_iUnion, iUnion_singleton_eq_range] using hd

end TopologyByExample

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.SelectionCovers
section _Consolidated_012

/-!
# Cover families for selection principles

Covers are sets of subsets, so repeated enumerated members do not count as
new members. Nontrivial covers exclude the whole space. We also require a
cover family to be nonempty: this makes the usual selection properties
vacuous on the empty space. Omega covers cover each finite subset; gamma
covers are infinite with only finitely many members missing each point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.SelectionPrinciples

universe u
variable {X : Type u}

/-- A nonempty nontrivial cover family of a set's entire ambient type. -/
structure IsCover (𝒰 : Set (Set X)) : Prop where
  /-- Empty families are excluded, including for the empty space. -/
  nonempty : 𝒰.Nonempty
  /-- Every point is covered. -/
  covers : ∀ x, ∃ U ∈ 𝒰, x ∈ U
  /-- The entire space is not a member. -/
  not_univ : univ ∉ 𝒰

/-- A cover is open if every member is open. -/
structure IsOpenCover [TopologicalSpace X] (𝒰 : Set (Set X)) : Prop extends IsCover 𝒰 where
  /-- All members of the cover are open sets. -/
  isOpen : ∀ U ∈ 𝒰, IsOpen U

/-- An omega cover contains a member covering each finite set. -/
structure IsOmegaCover (𝒰 : Set (Set X)) : Prop extends IsCover 𝒰 where
  /-- Every finite subset is contained in some member. -/
  finite_subset : ∀ F : Finset X, ∃ U ∈ 𝒰, (↑F : Set X) ⊆ U

/-- A gamma cover is infinite and each point misses only finitely many members. -/
structure IsGammaCover (𝒰 : Set (Set X)) : Prop extends IsCover 𝒰 where
  /-- Infinitely many distinct sets occur. -/
  infinite : 𝒰.Infinite
  /-- Each point belongs to all but finitely many members of the family. -/
  finite_missing : ∀ x, {U ∈ 𝒰 | x ∉ U}.Finite

/-- A cover family has no finite subcover. -/
def NoFiniteSubcover (𝒰 : Set (Set X)) : Prop :=
  ∀ F : Finset (Set X), (↑F : Set (Set X)) ⊆ 𝒰 → ⋃₀ (↑F : Set (Set X)) ≠ univ

/-- A gamma cover is an omega cover, using its distinct members. -/
theorem IsGammaCover.isOmegaCover {𝒰 : Set (Set X)} (h𝒰 : IsGammaCover 𝒰) :
    IsOmegaCover 𝒰 := by
  classical
  refine ⟨h𝒰.toIsCover, ?_⟩
  intro F
  let bad : Set (Set X) := ⋃ x ∈ F, {U ∈ 𝒰 | x ∉ U}
  have hb : bad.Finite := F.finite_toSet.biUnion (fun x _ ↦ h𝒰.finite_missing x)
  obtain ⟨U, hU, hnot⟩ := (h𝒰.infinite.sdiff hb).nonempty
  refine ⟨U, hU, ?_⟩
  intro x hx
  by_contra h
  exact hnot (mem_iUnion₂.mpr ⟨x, hx, hU, h⟩)

/-- Nontrivial omega covers must have infinitely many distinct members. -/
theorem IsOmegaCover.infinite {𝒰 : Set (Set X)} (h𝒰 : IsOmegaCover 𝒰) : 𝒰.Infinite := by
  classical
  intro hfin
  have hproper : ∀ U : 𝒰, ∃ x : X, x ∉ U.val := by
    intro U
    exact not_forall.mp (fun h ↦ h𝒰.not_univ ((eq_univ_iff_forall.mpr h) ▸ U.property))
  choose x hx using hproper
  let : Fintype 𝒰 := hfin.fintype
  obtain ⟨U, hU, hsub⟩ := h𝒰.finite_subset (Finset.univ.image x)
  exact hx ⟨U, hU⟩ (hsub (Finset.mem_image.mpr ⟨⟨U, hU⟩, Finset.mem_univ _, rfl⟩))

/-- Removing finitely many members of an omega cover preserves its finite-set condition. -/
theorem IsOmegaCover.finite_subset_avoid {𝒰 : Set (Set X)} (h𝒰 : IsOmegaCover 𝒰)
    (F : Finset X) {𝒱 : Set (Set X)} (h𝒱 : 𝒱.Finite) :
    ∃ U ∈ 𝒰 \ 𝒱, (↑F : Set X) ⊆ U := by
  classical
  let 𝒲 := 𝒰 ∩ 𝒱
  have hwfin : 𝒲.Finite := h𝒱.subset inter_subset_right
  have hproper : ∀ U : 𝒲, ∃ x : X, x ∉ U.val := by
    intro U
    exact not_forall.mp (fun h ↦ h𝒰.not_univ ((eq_univ_iff_forall.mpr h) ▸ U.property.1))
  choose x hx using hproper
  let : Fintype 𝒲 := hwfin.fintype
  obtain ⟨U, hU, hsub⟩ := h𝒰.finite_subset (F ∪ Finset.univ.image x)
  refine ⟨U, ⟨hU, ?_⟩, fun y hy ↦ hsub (Finset.mem_union_left _ hy)⟩
  intro hv
  exact hx ⟨U, hU, hv⟩ (hsub (Finset.mem_union_right _
    (Finset.mem_image.mpr ⟨⟨U, hU, hv⟩, Finset.mem_univ _, rfl⟩)))

/-- The class of nontrivial open covers. -/
def openCovers (X : Type u) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 | IsOpenCover 𝒰}

/-- The class of open omega covers. -/
def omegaCovers (X : Type u) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 | IsOpenCover 𝒰 ∧ IsOmegaCover 𝒰}

/-- The class of open gamma covers. -/
def gammaCovers (X : Type u) [TopologicalSpace X] : Set (Set (Set X)) :=
  {𝒰 | IsOpenCover 𝒰 ∧ IsGammaCover 𝒰}

/-- Every open gamma cover is an open omega cover. -/
theorem gammaCovers_subset_omegaCovers [TopologicalSpace X] :
    gammaCovers X ⊆ omegaCovers X := fun _ h ↦ ⟨h.1, h.2.isOmegaCover⟩

/-- Every open omega cover is an open cover. -/
theorem omegaCovers_subset_openCovers [TopologicalSpace X] :
    omegaCovers X ⊆ openCovers X := fun _ h ↦ h.1

end TopologyByExample.SelectionPrinciples

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.VanMillEberleinGlue
section _Consolidated_013

/-!
# Gluing homeomorphisms

General tools used for van Mill's homogeneous compactum.

* `nonempty_homeomorph_union`: if `Z ⊕ Z ≃ₜ Z`, `Z` is compact, and two disjoint subsets of a
  Hausdorff space are each homeomorphic to `Z`, so is their union.
* `nonempty_homeomorph_biUnion`: the same for a nonempty finite pairwise disjoint family.
* `nonempty_homeomorph_of_range`: a continuous injection from a compact space into a Hausdorff
  space is a homeomorphism onto its range.
* `exists_homeomorph_of_annuli`: in a compact Hausdorff space, if `x` and `y` have decreasing
  clopen neighbourhood bases starting at the whole space whose successive differences
  ("annuli") are pairwise homeomorphic, then some autohomeomorphism maps `x` to `y`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.VanMillEberlein

variable {X Z : Type*} [TopologicalSpace X] [TopologicalSpace Z]

/-- A continuous injection from a compact space into a Hausdorff space is a homeomorphism onto
any set equal to its range. -/
theorem nonempty_homeomorph_of_range [CompactSpace Z] [T2Space X] {f : Z → X}
    (hf : Continuous f) (hinj : Function.Injective f) {A : Set X} (hA : range f = A) :
    Nonempty (Z ≃ₜ A) :=
  ⟨(hf.isClosedEmbedding hinj).isEmbedding.toHomeomorph.trans (Homeomorph.setCongr hA)⟩

/-- Two disjoint subsets, each homeomorphic to a compact `Z` with `Z ⊕ Z ≃ₜ Z`, have union
homeomorphic to `Z`. -/
theorem nonempty_homeomorph_union [CompactSpace Z] [T2Space X] (hZ : Nonempty (Z ⊕ Z ≃ₜ Z))
    {A B : Set X} (hAB : Disjoint A B) (eA : Nonempty (A ≃ₜ Z)) (eB : Nonempty (B ≃ₜ Z)) :
    Nonempty (↥(A ∪ B) ≃ₜ Z) := by
  obtain ⟨eA⟩ := eA
  obtain ⟨eB⟩ := eB
  obtain ⟨hZ⟩ := hZ
  let F : Z ⊕ Z → X := Sum.elim (fun z => (eA.symm z : X)) (fun z => (eB.symm z : X))
  have hF : Continuous F :=
    (continuous_subtypeVal.comp eA.symm.continuous).sumElim
      (continuous_subtypeVal.comp eB.symm.continuous)
  have hinj : Function.Injective F := by
    rintro (a | a) (b | b) h
    · exact congrArg Sum.inl (eA.symm.injective (Subtype.ext h))
    · simp only [F, Sum.elim_inl, Sum.elim_inr] at h
      have hb := (eB.symm b).property
      rw [← h] at hb
      exact absurd hb (Set.disjoint_left.1 hAB (eA.symm a).property)
    · simp only [F, Sum.elim_inl, Sum.elim_inr] at h
      have hb := (eA.symm b).property
      rw [← h] at hb
      exact absurd (eB.symm a).property (Set.disjoint_left.1 hAB hb)
    · exact congrArg Sum.inr (eB.symm.injective (Subtype.ext h))
  have hrange : range F = A ∪ B := by
    ext w
    constructor
    · rintro ⟨a | a, rfl⟩
      · exact Or.inl (eA.symm a).property
      · exact Or.inr (eB.symm a).property
    · rintro (hw | hw)
      · exact ⟨Sum.inl (eA ⟨w, hw⟩), by simp [F]⟩
      · exact ⟨Sum.inr (eB ⟨w, hw⟩), by simp [F]⟩
  obtain ⟨e⟩ := nonempty_homeomorph_of_range hF hinj hrange
  exact ⟨e.symm.trans hZ⟩

/-- A nonempty finite pairwise disjoint union of sets homeomorphic to a compact `Z` with
`Z ⊕ Z ≃ₜ Z` is homeomorphic to `Z`. -/
theorem nonempty_homeomorph_biUnion {ι : Type*} [CompactSpace Z] [T2Space X]
    (hZ : Nonempty (Z ⊕ Z ≃ₜ Z)) {A : ι → Set X} {I : Finset ι} (hI : I.Nonempty)
    (hd : (I : Set ι).PairwiseDisjoint A) (he : ∀ i ∈ I, Nonempty (A i ≃ₜ Z)) :
    Nonempty (↥(⋃ i ∈ I, A i) ≃ₜ Z) := by
  classical
  induction hI using Finset.Nonempty.cons_induction with
  | singleton a =>
    obtain ⟨e⟩ := he a (Finset.mem_singleton_self a)
    exact ⟨(Homeomorph.setCongr (by simp)).trans e⟩
  | cons a s ha hs ih =>
    have hd' : (s : Set ι).PairwiseDisjoint A :=
      hd.subset (by simp)
    have ih' := ih hd' fun i hi => he i (Finset.mem_cons_of_mem hi)
    have hdisj : Disjoint (A a) (⋃ i ∈ s, A i) := by
      refine Set.disjoint_iUnion₂_right.2 fun i hi => ?_
      exact hd (by simp) (by simp [hi]) (fun h => ha (h ▸ hi))
    obtain ⟨e⟩ := nonempty_homeomorph_union hZ hdisj (he a (Finset.mem_cons_self a s)) ih'
    exact ⟨(Homeomorph.setCongr (by simp [Finset.cons_eq_insert])).trans e⟩

/-- A function continuous on a clopen set and on its complement is continuous. -/
theorem continuous_of_continuousOn_isClopen {Y : Type*} [TopologicalSpace Y] {f : X → Y}
    {s : Set X} (hs : IsClopen s) (h₁ : ContinuousOn f s) (h₂ : ContinuousOn f sᶜ) :
    Continuous f :=
  continuous_iff_continuousAt.2 fun x => by
    by_cases hx : x ∈ s
    · exact h₁.continuousAt (hs.isOpen.mem_nhds hx)
    · exact h₂.continuousAt (hs.isClosed.isOpen_compl.mem_nhds hx)

/-! ### Gluing along annuli -/

section Annuli

/-- The index of the annulus `V k \ V (k + 1)` containing `z`. -/
noncomputable def annulusIndex (V : ℕ → Set X) (z : X) : ℕ := by
  classical
  exact if h : ∃ k, z ∉ V (k + 1) then Nat.find h else 0

omit [TopologicalSpace X] in
theorem annulusIndex_eq {V : ℕ → Set X} (hV : Antitone V) {z : X} {k : ℕ} (hz : z ∈ V k)
    (hz' : z ∉ V (k + 1)) : annulusIndex V z = k := by
  classical
  have h : ∃ k, z ∉ V (k + 1) := ⟨k, hz'⟩
  unfold annulusIndex
  rw [dite_eq_left h, Nat.find_eq_iff]
  refine ⟨hz', fun m hm hzm => hzm (hV (by omega : m + 1 ≤ k) hz)⟩

omit [TopologicalSpace X] in
theorem exists_mem_annulus {V : ℕ → Set X} (hV0 : V 0 = univ) {z : X} (h : ∃ m, z ∉ V m) :
    ∃ k, z ∈ V k ∧ z ∉ V (k + 1) := by
  classical
  have hpos : Nat.find h ≠ 0 := fun h0 => (Nat.find_spec h) (h0 ▸ hV0 ▸ mem_univ z)
  refine ⟨Nat.find h - 1, ?_, ?_⟩
  · by_contra hz
    exact Nat.find_min h (by omega) hz
  · rw [Nat.sub_add_cancel (Nat.pos_of_ne_zero hpos)]
    exact Nat.find_spec h

/-- Gluing homeomorphisms between corresponding annuli of two clopen neighbourhood bases. -/
theorem exists_homeomorph_of_annuli [CompactSpace X] [T2Space X] {x y : X} {V W : ℕ → Set X}
    (hV0 : V 0 = univ) (hW0 : W 0 = univ) (hV : Antitone V) (hW : Antitone W)
    (hVc : ∀ k, IsClopen (V k))
    (hxV : ∀ k, x ∈ V k) (hyW : ∀ k, y ∈ W k)
    (hVb : ∀ U ∈ 𝓝 x, ∃ k, V k ⊆ U) (hWb : ∀ U ∈ 𝓝 y, ∃ k, W k ⊆ U)
    (f : ∀ k, ↥(V k \ V (k + 1)) ≃ₜ ↥(W k \ W (k + 1))) : ∃ h : X ≃ₜ X, h x = y := by
  classical
  -- every point other than `x` lies in a unique annulus
  have hVann : ∀ z, z ≠ x → z ∈ V (annulusIndex V z) ∧ z ∉ V (annulusIndex V z + 1) := by
    intro z hz
    obtain ⟨m, hm⟩ := hVb {z}ᶜ (isOpen_compl_singleton.mem_nhds (Ne.symm hz))
    obtain ⟨k, hk, hk'⟩ := exists_mem_annulus hV0 ⟨m, fun h => hm h rfl⟩
    rw [annulusIndex_eq hV hk hk']
    exact ⟨hk, hk'⟩
  have hWann : ∀ w, w ≠ y → w ∈ W (annulusIndex W w) ∧ w ∉ W (annulusIndex W w + 1) := by
    intro w hw
    obtain ⟨m, hm⟩ := hWb {w}ᶜ (isOpen_compl_singleton.mem_nhds (Ne.symm hw))
    obtain ⟨k, hk, hk'⟩ := exists_mem_annulus hW0 ⟨m, fun h => hm h rfl⟩
    rw [annulusIndex_eq hW hk hk']
    exact ⟨hk, hk'⟩
  let F : ℕ → X → X := fun k z =>
    if hz : z ∈ V k \ V (k + 1) then (f k ⟨z, hz⟩ : X) else z
  let G : ℕ → X → X := fun k w =>
    if hw : w ∈ W k \ W (k + 1) then ((f k).symm ⟨w, hw⟩ : X) else w
  let H : X → X := fun z => if z = x then y else F (annulusIndex V z) z
  let K : X → X := fun w => if w = y then x else G (annulusIndex W w) w
  -- `H` on an annulus
  have hH : ∀ k z (hz : z ∈ V k \ V (k + 1)), H z = (f k ⟨z, hz⟩ : X) := by
    intro k z hz
    have hzx : z ≠ x := fun h => hz.2 (h ▸ hxV (k + 1))
    have hk : annulusIndex V z = k := annulusIndex_eq hV hz.1 hz.2
    subst hk
    simp only [H, ite_eq_right hzx, F, dite_eq_left hz]
  have hK : ∀ k w (hw : w ∈ W k \ W (k + 1)), K w = ((f k).symm ⟨w, hw⟩ : X) := by
    intro k w hw
    have hwy : w ≠ y := fun h => hw.2 (h ▸ hyW (k + 1))
    have hk : annulusIndex W w = k := annulusIndex_eq hW hw.1 hw.2
    subst hk
    simp only [K, ite_eq_right hwy, G, dite_eq_left hw]
  have hKH : ∀ z, K (H z) = z := by
    intro z
    by_cases hzx : z = x
    · subst hzx
      simp [H, K]
    · have hz := hVann z hzx
      rw [hH _ z hz]
      rw [hK _ _ (f _ ⟨z, hz⟩).property]
      simp
  have hHK : ∀ w, H (K w) = w := by
    intro w
    by_cases hwy : w = y
    · subst hwy
      simp [H, K]
    · have hw := hWann w hwy
      rw [hK _ w hw]
      rw [hH _ _ ((f _).symm ⟨w, hw⟩).property]
      simp
  have hcont : Continuous H := by
    refine continuous_iff_continuousAt.2 fun z => ?_
    by_cases hzx : z = x
    · rw [hzx]
      refine tendsto_def.2 fun U hU => ?_
      have hU' : U ∈ 𝓝 y := by simpa [H] using hU
      obtain ⟨k, hk⟩ := hWb U hU'
      refine mem_of_superset ((hVc k).isOpen.mem_nhds (hxV k)) fun w hw => hk ?_
      by_cases hw' : w = x
      · rw [hw']
        simpa [H] using hyW k
      · obtain ⟨hw1, hw2⟩ := hVann w hw'
        set j := annulusIndex V w
        have hjk : k ≤ j := by
          by_contra hjk
          exact hw2 (hV (by omega : j + 1 ≤ k) hw)
        rw [hH j w ⟨hw1, hw2⟩]
        exact hW hjk (f j ⟨w, hw1, hw2⟩).property.1
    · obtain ⟨hz1, hz2⟩ := hVann z hzx
      set k := annulusIndex V z
      have hopen : IsOpen (V k \ V (k + 1)) := (hVc k).isOpen.sdiff (hVc (k + 1)).isClosed
      have hon : ContinuousOn H (V k \ V (k + 1)) := by
        rw [continuousOn_iff_continuous_domRestrict]
        have : (V k \ V (k + 1)).domRestrict H = fun w => (f k w : X) := by
          funext w
          exact hH k w w.property
        rw [this]
        exact continuous_subtypeVal.comp (f k).continuous
      exact hon.continuousAt (hopen.mem_nhds ⟨hz1, hz2⟩)
  let e : X ≃ X := ⟨H, K, hKH, hHK⟩
  exact ⟨Continuous.homeoOfEquivCompactToT2 (f := e) hcont, show H x = y by simp [H]⟩

end Annuli

end TopologyByExample.VanMillEberlein

end
end _Consolidated_013
