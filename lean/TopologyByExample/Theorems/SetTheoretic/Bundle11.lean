/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Zorn
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.DiscreteSubset
public import TopologyByExample.Spaces.Polish.Bundle12
public import TopologyByExample.Spaces.General.Bundle06
public import TopologyByExample.Spaces.General.Bundle23
public import TopologyByExample.Spaces.SetTheoretic.Bundle04
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.General.Bundle12
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.MetricAndDimension.Bundle05
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.SeparationVariants
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.T1BiconnectedTPD

/-!
# `TopologyByExample.Theorems.SetTheoretic.Bundle11`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CHCommonPorts
section _Consolidated_001

/-!
# Common ports after finite deletion

In the planar carrier, two nondegenerate connected subsets meet in the core after any finite
set of core points is excluded from consideration. In the complete metric example this supplies
a common port different from a chosen port that will be replaced by a space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Conj5Carrier

open MillerPlane

/-- Both color classes can be tested using only the surviving dense core. -/
theorem exists_common_core_avoiding (D : Core) (colors : OmegaOne → Coloring D.points)
    (traces : OmegaOne → GoodTrace D.points) (htraces : Function.Surjective traces)
    (F : Set carrier) (hF : F.Finite) {S T : Set carrier}
    (hSM : S ⊆ carrierSet D colors traces) (hTM : T ⊆ carrierSet D colors traces)
    (hS : IsPreconnected S) (hT : IsPreconnected T)
    (hSn : ¬S.Subsingleton) (hTn : ¬T.Subsingleton) :
    (S ∩ T ∩ (D.points \ F)).Nonempty := by
  let K := D.points \ F
  let R := S ∩ K
  have hK : Dense K := D.dense.sdiff_finite hF
  rcases exists_locallyDense_of_dense_partition hK R inter_subset_right with hR | hB
  · obtain ⟨a, ha⟩ := htraces ⟨R, inter_subset_right.trans sdiff_subset, hR⟩
    obtain ⟨p, hpJ, hpT⟩ := (stages D colors traces a).curve.separating_carrier.inter_nonempty
      hT (dense_connected_subset D colors traces hTM hT hTn)
    have hpR := carrier_mem_of_mem_curve D colors traces a (hTM hpT) hpJ
    change p ∈ (traces a).val at hpR
    rw [ha] at hpR
    exact ⟨p, ⟨hpR.1, hpT⟩, hpR.2⟩
  · obtain ⟨a, ha⟩ := htraces ⟨K \ R, sdiff_subset.trans sdiff_subset, hB⟩
    obtain ⟨p, hpJ, hpS⟩ := (stages D colors traces a).curve.separating_carrier.inter_nonempty
      hS (dense_connected_subset D colors traces hSM hS hSn)
    have hpB := carrier_mem_of_mem_curve D colors traces a (hSM hpS) hpJ
    change p ∈ (traces a).val at hpB
    rw [ha] at hpB
    exact False.elim (hpB.2 ⟨hpS, hpB.1⟩)

end TopologyByExample.Conj5Carrier

namespace TopologyByExample.Conj5Complete

open MetricAmalgam

variable (hCH : continuum.{0} = aleph 1)

/-- The closed discrete ports of the complete metric example. -/
def ports : Set (Space hCH) := range (core (port hCH) (isometry_port hCH))

/-- Every subset of the ports is closed in the entire space. -/
theorem isClosed_of_subset_ports {A : Set (Space hCH)} (hA : A ⊆ ports hCH) :
    IsClosed A := by
  let j := core (port hCH) (isometry_port hCH)
  have he : Topology.IsClosedEmbedding j :=
    (isometry_core (port hCH) (isometry_port hCH)).isClosedEmbedding
  rw [← image_preimage_eq_of_subset hA]
  exact he.isClosedMap _ (isClosed_discrete _)

/-- The port family has infinitely many points. -/
theorem infinite_ports : (ports hCH).Infinite :=
  Set.infinite_range_of_injective (isometry_core (port hCH) (isometry_port hCH)).injective

/-- The carrier images of nondegenerate connected sets meet outside any one chosen core point. -/
theorem carrier_core_intersection_avoiding (k : Core) (A B : Set (Carrier hCH))
    (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hAn : ¬A.Subsingleton) (hBn : ¬B.Subsingleton) :
    ∃ l : Core, l ≠ k ∧ coreMap hCH l ∈ A ∧ coreMap hCH l ∈ B := by
  let e : Carrier hCH ≃ₜ Conj5Carrier.constructedSet hCH := BoundedMetric.homeomorph
  let f : Carrier hCH → MillerPlane.carrier := Subtype.val ∘ e
  have hf : Function.Injective f := Subtype.val_injective.comp e.injective
  have hfc : Continuous f := continuous_subtypeVal.comp e.continuous
  have hsub (S : Set (Carrier hCH)) : f '' S ⊆ Conj5Carrier.constructedSet hCH := by
    rintro _ ⟨x, _, rfl⟩
    exact (e x).property
  have hn (S : Set (Carrier hCH)) (hs : ¬ S.Subsingleton) : ¬ (f '' S).Subsingleton :=
    fun h ↦ hs fun x hx y hy ↦ hf (h (mem_image_of_mem f hx) (mem_image_of_mem f hy))
  obtain ⟨z, ⟨⟨x, hx, hxz⟩, ⟨y, hy, hyz⟩⟩, hz, hzk⟩ :=
    Conj5Carrier.exists_common_core_avoiding Conj5Carrier.core _ _
      (Conj5Carrier.exists_trace_enumeration Conj5Carrier.core hCH).choose_spec
      {f (coreMap hCH k)} (finite_singleton _) (hsub A) (hsub B)
      (hA.image f hfc.continuousOn) (hB.image f hfc.continuousOn) (hn A hAn) (hn B hBn)
  let l : Core := ⟨⟨z, hz⟩⟩
  have hl : f (coreMap hCH l) = z := rfl
  refine ⟨l, fun he ↦ hzk (he ▸ hl.symm), ?_, ?_⟩
  · rwa [hf (hl.trans hxz.symm)]
  · rwa [hf (hl.trans hyz.symm)]

/-- Nondegenerate connected subsets meet at a common port other than the specified one. -/
theorem common_port_avoiding (p : ports hCH) (A B : Set (Space hCH))
    (hA : IsPreconnected A) (hB : IsPreconnected B)
    (hAn : ¬A.Subsingleton) (hBn : ¬B.Subsingleton) :
    ∃ z ∈ ports hCH, z ≠ p.val ∧ z ∈ A ∧ z ∈ B := by
  obtain ⟨k, hk⟩ := p.property
  let hDM := Conj5Carrier.core_subset_constructedSet hCH
  let g := fun i : Copies hCH ↦ Conj5CompletePieces.map i.1 hDM
  let c := coreMap hCH
  let hg := fun i : Copies hCH ↦ Conj5CompletePieces.lipschitz_map i.1 hDM
  let hc := fun (i : Copies hCH) k ↦ Conj5CompletePieces.map_port i.1 hDM k
  let hs := fun (i : Copies hCH) x k ↦ Conj5CompletePieces.eq_port_of_map_eq i.1 hDM x k
  let f := map (port hCH) (isometry_port hCH) g c hg hc
  have hf : Continuous f := (lipschitz_map (port hCH) (isometry_port hCH) g c hg hc).continuous
  have ht := @isTotallyDisconnected_fiber (Copies hCH) Core (Carrier hCH) (Piece hCH)
    inferInstance inferInstance (fun _ ↦ inferInstance) inferInstance (port hCH)
    (isometry_port hCH) g c hg hc inferInstance inferInstance (fun _ ↦ inferInstance)
    (fun i ↦ Conj5CompletePieces.totallyDisconnectedSpace i.1) hs
  obtain ⟨l, hl, ⟨x, hx, hxl⟩, ⟨y, hy, hyl⟩⟩ :=
    carrier_core_intersection_avoiding hCH k (f '' A) (f '' B)
      (hA.image f hf.continuousOn) (hB.image f hf.continuousOn)
      (not_subsingleton_image_of_totallyDisconnected_fibers ht hA hAn)
      (not_subsingleton_image_of_totallyDisconnected_fibers ht hB hBn)
  have hxl' := (map_eq_core_iff (port hCH) (isometry_port hCH) g c hg hc hs x l).mp hxl
  have hyl' := (map_eq_core_iff (port hCH) (isometry_port hCH) g c hg hc hs y l).mp hyl
  refine ⟨_, mem_range_self l, ?_, hxl' ▸ hx, hyl' ▸ hy⟩
  rw [← hk]
  exact fun he ↦ hl ((isometry_core (port hCH) (isometry_port hCH)).injective he)

end TopologyByExample.Conj5Complete

end
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CountableSpread
section _Consolidated_002

/-!
# Countable spread

A family of points with a family of open sets isolating them is necessarily
countable in a space of countable spread.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- Every discrete subspace is countable. -/
class CountableSpread (X : Type*) [TopologicalSpace X] : Prop where
  /-- Countability of discrete subsets. -/
  out : ∀ s : Set X, IsDiscrete s → s.Countable

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable spread pulls back along embeddings. -/
theorem countableSpread_of_embedding [CountableSpread Y] {f : X → Y} (hf : IsEmbedding f) :
    CountableSpread X :=
  ⟨fun s hs ↦ ((CountableSpread.out _ (hs.image hf.isInducing)).preimage hf.injective).mono
    (subset_preimage_image f s)⟩

/-- Countable spread is invariant under homeomorphisms. -/
theorem Homeomorph.countableSpread_iff (e : X ≃ₜ Y) : CountableSpread X ↔ CountableSpread Y :=
  ⟨fun _ ↦ countableSpread_of_embedding e.symm.isEmbedding,
    fun _ ↦ countableSpread_of_embedding e.isEmbedding⟩

/-- A discrete Lindelöf space is countable. -/
theorem countableSpread_of_hereditarilyLindelof [HereditarilyLindelofSpace X] :
    CountableSpread X :=
  ⟨fun s hs ↦ (HereditarilyLindelofSpace.isLindelof s).countable_of_isDiscrete hs⟩

/-- A discrete separable space is countable. -/
theorem countableSpread_of_hereditarilySeparable [HereditarilySeparableSpace X] :
    CountableSpread X := by
  constructor
  intro s hs
  have := hs.to_subtype
  exact countable_coe_iff.mp (separableSpace_iff_countable.mp (HereditarilySeparableSpace.out s))

/-- Every discrete connected space is a subsingleton. -/
theorem countableSpread_of_hereditarilyConnected [HereditarilyConnectedSpace X] :
    CountableSpread X := by
  constructor
  intro s hs
  exact ((HereditarilyConnectedSpace.isPreconnected s).isDiscrete_iff_subsingleton.mp hs).countable

/-- Countable spread implies countable extent. -/
theorem countableExtent_of_countableSpread [CountableSpread X] :
    ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s) :=
  countableExtent_iff.mpr fun s _ hs ↦ CountableSpread.out s hs

/-- A family of points individually isolated by open sets has countable index set. -/
theorem CountableSpread.countable_index [CountableSpread X] {ι : Type*} (x : ι → X)
    (U : ι → Set X) (ho : ∀ i, IsOpen (U i)) (hx : ∀ i j, x j ∈ U i ↔ i = j) :
    Countable ι := by
  have hi : Function.Injective x := fun i j h ↦
    (hx i j).mp (h ▸ (hx i i).mpr rfl)
  have hd : IsDiscrete (range x) := by
    rw [isDiscrete_iff_forall_mem_exists_isOpen]
    rintro _ ⟨i, rfl⟩
    refine ⟨U i, ho i, subset_antisymm ?_ (singleton_subset_iff.mpr
      ⟨(hx i i).mpr rfl, mem_range_self i⟩)⟩
    rintro _ ⟨hy, j, rfl⟩
    exact congrArg x ((hx i j).mp hy).symm
  have hc := (CountableSpread.out _ hd).to_subtype
  exact (Equiv.ofInjective x hi).injective.countable

/-- Choose one point from each member of a disjoint family of nonempty open sets. -/
theorem ccc_of_countableSpread [CountableSpread X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S hs hd
  choose x hx using fun s : S ↦ (hs _ s.property).2
  refine countable_coe_iff.mp (CountableSpread.countable_index x Subtype.val
    (fun i ↦ (hs _ i.property).1) ?_)
  intro i j
  refine ⟨fun h ↦ ?_, by rintro rfl; exact hx _⟩
  by_contra hne
  exact disjoint_left.mp (hd i.property j.property (fun he ↦ hne (Subtype.ext he))) h (hx j)

/-- Novák's space has a discrete subspace of cardinality continuum. -/
theorem NovakSpace.not_countableSpread : ¬CountableSpread NovakSpace.Carrier := by
  intro h
  obtain ⟨s, hd, he⟩ := NovakSpace.exists_discrete_continuum
  have hc := (h.out s (isDiscrete_iff_discreteTopology.mpr hd)).to_subtype
  exact aleph0_lt_continuum.not_ge (he ▸ mk_le_aleph0_iff.mpr hc)

/-- Characteristic functions of singleton indices form a discrete subspace of a power. -/
theorem countable_of_countableSpread_power {ι : Type*} [T1Space X] [Nontrivial X]
    [CountableSpread (ι → X)] : Countable ι := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  refine CountableSpread.countable_index (fun i j ↦ if j = i then a else b)
    (fun i ↦ (fun f : ι → X ↦ f i) ⁻¹' {b}ᶜ)
    (fun i ↦ isClosed_singleton.isOpen_compl.preimage (continuous_apply i)) ?_
  intro i j
  by_cases h : i = j <;> simp [h, hab]

/-- The continuum cube does not have countable spread. -/
theorem ContinuumCube.not_countableSpread : ¬CountableSpread ContinuumCube := by
  intro h
  have hc : Countable unitInterval :=
    countable_of_countableSpread_power (X := unitInterval)
  exact aleph0_lt_continuum.not_ge (mk_unitInterval ▸ mk_le_aleph0_iff.mpr hc)

/-- The supercontinuum power of the naturals does not have countable spread. -/
theorem NaturalsSupercontinuumPower.not_countableSpread :
    ¬CountableSpread NaturalsSupercontinuumPower := by
  intro h
  have hc : Countable (Set unitInterval) := countable_of_countableSpread_power (X := ℕ)
  have hu := NaturalsSupercontinuumPower.singletonEmbedding.injective.countable
  exact aleph0_lt_continuum.not_ge (mk_unitInterval ▸ mk_le_aleph0_iff.mpr hu)

/-- The isolated layer of Solomon's scattered space is a copy of the underlying set of
the real open unit interval. -/
theorem SolomonScattered.not_countableSpread : ¬CountableSpread SolomonScattered := by
  intro h
  let f : SolomonInterval → SolomonScattered := SolomonSystem.Space.isolated
  have hc := CountableSpread.countable_index f (fun i ↦ {f i})
    (fun i ↦ SolomonSystem.Space.isOpen_singleton_isolated i) (fun i j ↦ by simp [f, eq_comm])
  exact aleph0_lt_continuum.not_ge
    (mk_Ioo_real (zero_lt_one : (0 : ℝ) < 1) ▸ mk_le_aleph0_iff.mpr hc)

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CountableSpreadGDelta
section _Consolidated_003

/-!
# Countable spread, locally finite families and hereditary separability

In a space of countable spread every locally finite family of nonempty sets is countable. Hence
a space of countable spread with a σ-locally finite network has a countable network, and is
hereditarily separable. A locally countable space of countable spread is hereditarily separable.
A space with the countable chain condition all of whose subspaces are paracompact has countable
spread.

The main combinatorial input is a free-set lemma for set mappings of finite order on an uncountable
set (proved with a maximal partial colouring), and a free-set lemma on `ω₁` for countable
set mappings that only point upwards.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.SatG

universe u

/-- A set mapping `F` on an uncountable set with `|F a| ≤ n` for every `a` has an uncountable free
set `D`: no member of `D` is sent to another member of `D`. -/
theorem exists_free_of_card_le {α : Type*} (hα : ¬ (univ : Set α).Countable) (n : ℕ)
    (F : α → Set α) (hF : ∀ a, (F a).Finite ∧ (F a).ncard ≤ n) :
    ∃ D : Set α, ¬ D.Countable ∧ ∀ x ∈ D, ∀ y ∈ D, x ≠ y → y ∉ F x := by
  classical
  let R (p q : α × Fin (n + 1)) : Prop := p.1 ≠ q.1 ∧ (p.2 = q.2 → q.1 ∉ F p.1)
  obtain ⟨s, hs⟩ := zorn_subset {s : Set (α × Fin (n + 1)) | s.Pairwise R} fun t ht hd =>
    ⟨⋃₀ t, (pairwise_sUnion hd.directedOn).2 ht, fun _ hu => subset_sUnion_of_mem hu⟩
  have hinj : InjOn Prod.fst s := fun p hp q hq he =>
    by_contra fun hne => (hs.1 hp hq hne).1 he
  have hDnc : ¬ (Prod.fst '' s).Countable := by
    intro hDc
    have hL : (⋃ y ∈ Prod.fst '' s, F y).Countable :=
      hDc.biUnion fun y _ => (hF y).1.countable
    obtain ⟨x, hx⟩ : ∃ x, x ∉ Prod.fst '' s ∪ ⋃ y ∈ Prod.fst '' s, F y := by
      by_contra! h
      exact hα ((hDc.union hL).mono fun a _ => h a)
    have hxD : x ∉ Prod.fst '' s := fun h => hx (Or.inl h)
    have hxL : ∀ y ∈ Prod.fst '' s, x ∉ F y := fun y hy hxy =>
      hx (Or.inr (mem_biUnion hy hxy))
    set T : Set (α × Fin (n + 1)) := {q | q ∈ s ∧ q.1 ∈ F x} with hT
    have hTfin : T.Finite :=
      Set.Finite.of_finite_image ((hF x).1.subset (by rintro _ ⟨q, hq, rfl⟩; exact hq.2))
        (hinj.mono fun q (hq : q ∈ T) => hq.1)
    have hTcard : T.ncard ≤ n :=
      (Set.ncard_le_ncard_of_injOn Prod.fst (fun (q : α × Fin (n + 1)) (hq : q ∈ T) => hq.2)
        (hinj.mono fun q (hq : q ∈ T) => hq.1)
        (hF x).1).trans (hF x).2
    obtain ⟨i, hi⟩ : ∃ i : Fin (n + 1), i ∉ Prod.snd '' T := by
      by_contra! h
      have : (univ : Set (Fin (n + 1))) ⊆ Prod.snd '' T := fun i _ => h i
      have h1 := Set.ncard_le_ncard this (hTfin.image _)
      have h2 := Set.ncard_image_le (f := Prod.snd) hTfin
      simp only [ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin] at h1
      omega
    have good : (insert (x, i) s).Pairwise R := by
      rintro p (rfl | hp) q (rfl | hq) hne
      · exact (hne rfl).elim
      · refine ⟨fun he => hxD ⟨q, hq, he.symm⟩, fun he hqF => hi ⟨q, ⟨hq, hqF⟩, he.symm⟩⟩
      · refine ⟨fun he => hxD ⟨p, hp, he⟩, fun _ hxp => hxL _ ⟨p, hp, rfl⟩ hxp⟩
      · exact hs.1 hp hq hne
    exact hxD ⟨(x, i), hs.2 good (subset_insert _ _) (mem_insert _ _), rfl⟩
  have : ∃ i : Fin (n + 1), ¬ {x | (x, i) ∈ s}.Countable := by
    by_contra! h
    refine hDnc ((countable_iUnion h).mono ?_)
    rintro _ ⟨⟨a, i⟩, hp, rfl⟩
    exact mem_iUnion.2 ⟨i, hp⟩
  obtain ⟨i, hi⟩ := this
  refine ⟨_, hi, fun x hx y hy hne => ?_⟩
  exact (hs.1 hx hy (fun h => hne (congrArg Prod.fst h))).2 rfl

/-- A set mapping of finite order on an uncountable set has an uncountable free set. -/
theorem exists_free_of_finite {α : Type*} (hα : ¬ (univ : Set α).Countable) (F : α → Set α)
    (hF : ∀ a, (F a).Finite) :
    ∃ D : Set α, ¬ D.Countable ∧ ∀ x ∈ D, ∀ y ∈ D, x ≠ y → y ∉ F x := by
  have : ∃ n : ℕ, ¬ {a | (F a).ncard = n}.Countable := by
    by_contra! h
    refine hα ((countable_iUnion h).mono fun a _ => mem_iUnion.2 ⟨(F a).ncard, rfl⟩)
  obtain ⟨n, hn⟩ := this
  let A : Set α := {a | (F a).ncard = n}
  have hA : ¬ (univ : Set A).Countable := by
    rw [countable_univ_iff, countable_coe_iff]; exact hn
  obtain ⟨D, hD, hfree⟩ := exists_free_of_card_le hA n (fun b => Subtype.val ⁻¹' F b.val)
    fun b => ⟨(hF b.val).preimage Subtype.val_injective.injOn,
      ((Set.ncard_le_ncard_of_injOn Subtype.val (fun a ha => ha) Subtype.val_injective.injOn
        (hF b.val))).trans b.property.le⟩
  refine ⟨Subtype.val '' D, fun hc => hD ?_, ?_⟩
  · exact (hc.preimage Subtype.val_injective).mono (subset_preimage_image _ _)
  · rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hne
    exact hfree a ha b hb (fun h => hne (congrArg Subtype.val h))

variable {X : Type u} [TopologicalSpace X]

/-- In a space of countable spread, every locally finite family of nonempty sets is countable. -/
theorem countable_of_locallyFinite [CountableSpread X] {ι : Type*} {f : ι → Set X}
    (hf : LocallyFinite f) (hne : ∀ i, (f i).Nonempty) : Countable ι := by
  by_contra hι
  choose x hx using hne
  choose t ht hfin using fun i => hf (x i)
  obtain ⟨D, hD, hfree⟩ := exists_free_of_finite (α := ι) (by rwa [countable_univ_iff])
    (fun i => {j | (f j ∩ t i).Nonempty}) hfin
  refine hD (countable_coe_iff.mp (CountableSpread.countable_index (fun d : D => x d)
    (fun d => interior (t d)) (fun _ => isOpen_interior) ?_))
  intro i j
  refine ⟨fun h => ?_, fun h => h ▸ mem_interior_iff_mem_nhds.2 (ht i)⟩
  by_contra hne'
  exact hfree i i.property j j.property (fun h => hne' (Subtype.ext h))
    ⟨x j, hx j, interior_subset h⟩

/-- A space of countable spread with a σ-locally finite network has a countable network, hence is
hereditarily separable. -/
theorem countableSpread_sigmaLocallyFiniteNetwork_hereditarilySeparable [CountableSpread X]
    [SigmaLocallyFiniteNetwork X] : HereditarilySeparableSpace X := by
  obtain ⟨B, hn, hfB⟩ := SigmaLocallyFiniteNetwork.out (X := X)
  have hc : (⋃ n, {b ∈ B n | b.Nonempty}).Countable := by
    refine countable_iUnion fun n => ?_
    have hlf : LocallyFinite (fun b : {b ∈ B n | b.Nonempty} => (b : Set X)) :=
      (hfB n).comp_injective (f := fun b : B n => (b : Set X))
        (g := fun b : {b ∈ B n | b.Nonempty} => (⟨b.val, b.property.1⟩ : B n))
        (fun a b h => Subtype.ext (by simpa using congrArg Subtype.val h))
    exact countable_coe_iff.mp (countable_of_locallyFinite hlf fun b => b.property.2)
  have : CountableNetwork X := ⟨⟨_, hc, fun x U hU hx => by
    obtain ⟨A, hA, hxA, hAU⟩ := hn x U hU hx
    obtain ⟨m, hm⟩ := mem_iUnion.1 hA
    exact ⟨A, mem_iUnion.2 ⟨m, hm, ⟨x, hxA⟩⟩, hxA, hAU⟩⟩⟩
  exact CountableNetwork.hereditarilySeparable

/-- A set mapping on `ω₁` with countable values lying strictly above the argument has an
uncountable free set. -/
theorem exists_free_forward (F : OmegaOne → Set OmegaOne) (hc : ∀ a, (F a).Countable)
    (hfw : ∀ a, F a ⊆ Ioi a) :
    ∃ D : Set OmegaOne, ¬ D.Countable ∧ ∀ x ∈ D, ∀ y ∈ D, x ≠ y → y ∉ F x := by
  obtain ⟨D, hD⟩ := zorn_subset
    {D : Set OmegaOne | ∀ x ∈ D, ∀ y ∈ D, x ≠ y → y ∉ F x} fun c hcS hch => by
    refine ⟨⋃₀ c, ?_, fun s hs => subset_sUnion_of_mem hs⟩
    rintro x ⟨s, hs, hx⟩ y ⟨t, ht, hy⟩ hne
    rcases hch.total hs ht with h | h
    · exact hcS ht x (h hx) y hy hne
    · exact hcS hs x hx y (h hy) hne
  refine ⟨D, fun hDc => ?_, hD.1⟩
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hDc.union (hDc.biUnion fun d _ => hc d))
  obtain ⟨a, hab⟩ := exists_gt b
  have haD : a ∉ D := fun h => (hb (Or.inl h)).not_gt hab
  have hgood : ∀ x ∈ D, x < a ∧ a ∉ F x := fun x hx =>
    ⟨(hb (Or.inl hx)).trans_lt hab, fun h => (hb (Or.inr (mem_biUnion hx h))).not_gt hab⟩
  have hins : ∀ x ∈ insert a D, ∀ y ∈ insert a D, x ≠ y → y ∉ F x := by
    rintro x (rfl | hx) y (rfl | hy) hne
    · exact (hne rfl).elim
    · exact fun h => (hgood y hy).1.not_gt (hfw _ h)
    · exact (hgood x hx).2
    · exact hD.1 x hx y hy hne
  exact haD (hD.2 hins (subset_insert _ _) (mem_insert _ _))

/-- Choosing a point outside the closure of a countable subset of a nonseparable subspace. -/
theorem exists_mem_not_mem_closure {S : Set X} (hS : ¬ SeparableSpace S) {T : Set X}
    (hTS : T ⊆ S) (hT : T.Countable) : ∃ p ∈ S, p ∉ closure T := by
  by_contra! h
  refine hS ⟨⟨Subtype.val ⁻¹' T, hT.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_closure_eq, IsInducing.subtypeVal.closure_eq_preimage_closure_image,
    Subtype.image_preimage_coe, inter_eq_right.2 hTS]
  exact eq_univ_of_forall fun p => h p.val p.property

/-- A locally countable space of countable spread is hereditarily separable. -/
theorem countableSpread_locallyCountable_hereditarilySeparable [CountableSpread X]
    [LocallyCountableSpace X] : HereditarilySeparableSpace X := by
  classical
  refine ⟨fun S => ?_⟩
  by_contra hS
  obtain ⟨p0, -⟩ : S.Nonempty := by
    by_contra h
    exact hS ⟨⟨∅, countable_empty, fun p => absurd ⟨p, p.property⟩ h⟩⟩
  have hg : ∀ T : Set X, ∃ p : X, T ⊆ S → T.Countable → p ∈ S ∧ p ∉ closure T := by
    intro T
    by_cases h : T ⊆ S ∧ T.Countable
    · obtain ⟨p, hp⟩ := exists_mem_not_mem_closure hS h.1 h.2
      exact ⟨p, fun _ _ => hp⟩
    · exact ⟨p0, fun h1 h2 => (h ⟨h1, h2⟩).elim⟩
  choose g hg using hg
  let y : OmegaOne → X := WellFounded.fix wellFounded_lt fun α ih =>
    g (range fun β : Iio α => ih β.val β.property)
  have hy : ∀ α, y α = g (y '' Iio α) := fun α => by
    change WellFounded.fix _ _ α = _
    rw [WellFounded.fix_eq]
    congr 1
    ext p
    simp [y]
  have hmem : ∀ α, y α ∈ S ∧ y α ∉ closure (y '' Iio α) := by
    intro α
    induction α using WellFoundedLT.induction with
    | _ α ih =>
      rw [hy α]
      refine hg _ ?_ ((OmegaOne.countable_Iio α).image y)
      rintro _ ⟨β, hβ, rfl⟩
      exact (ih β hβ).1
  have hinj : Function.Injective y := by
    have hlt : ∀ α β, β < α → y β ≠ y α := fun α β h he =>
      (hmem α).2 (subset_closure ⟨β, h, he⟩)
    intro a b h
    rcases lt_trichotomy a b with h' | h' | h'
    · exact (hlt b a h' h).elim
    · exact h'
    · exact (hlt a b h' h.symm).elim
  choose N hN hNc using fun x : X => LocallyCountableSpace.out x
  let V : OmegaOne → Set X := fun α =>
    interior (N (y α)) ∩ (closure (y '' Iio α))ᶜ
  have hVo : ∀ α, IsOpen (V α) := fun α => isOpen_interior.inter isClosed_closure.isOpen_compl
  have hVm : ∀ α, y α ∈ V α := fun α =>
    ⟨mem_interior_iff_mem_nhds.2 (hN _), (hmem α).2⟩
  have hVc : ∀ α, (V α).Countable := fun α =>
    (hNc _).mono (inter_subset_left.trans interior_subset)
  obtain ⟨D, hD, hfree⟩ := exists_free_forward (fun α => {β | α < β ∧ y β ∈ V α})
    (fun α => ((hVc α).preimage hinj).mono fun β hβ => hβ.2) (fun α β hβ => hβ.1)
  refine hD (countable_coe_iff.mp (CountableSpread.countable_index (fun d : D => y d)
    (fun d => V d) (fun d => hVo d) ?_))
  intro i j
  refine ⟨fun h => ?_, fun h => h ▸ hVm i⟩
  by_contra hne
  rcases lt_or_gt_of_ne (fun h => hne (Subtype.ext h) : (i : OmegaOne) ≠ j) with hlt | hlt
  · exact hfree i i.property j j.property (fun h => hne (Subtype.ext h)) ⟨hlt, h⟩
  · exact h.2 (subset_closure ⟨j, hlt, rfl⟩)

/-- In a space with the countable chain condition, every locally finite family of nonempty open
sets is countable. -/
theorem countable_of_locallyFinite_of_ccc
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) {ι : Type*} {v : ι → Set X} (hv : ∀ i, IsOpen (v i) ∧ (v i).Nonempty)
    (hf : LocallyFinite v) : Countable ι := by
  let G : Set (Set X) := {V | IsOpen V ∧ V.Nonempty ∧ {i | (V ∩ v i).Nonempty}.Finite}
  obtain ⟨M, hM⟩ := zorn_subset {M : Set (Set X) | M ⊆ G ∧ M.PairwiseDisjoint id} fun c hc hch => by
    refine ⟨⋃₀ c, ⟨sUnion_subset fun M hMc => (hc hMc).1, ?_⟩,
      fun M hMc => subset_sUnion_of_mem hMc⟩
    intro U₁ hU₁ U₂ hU₂ hne
    rcases mem_sUnion.1 hU₁ with ⟨M₁, hM₁, h₁⟩
    rcases mem_sUnion.1 hU₂ with ⟨M₂, hM₂, h₂⟩
    rcases hch.total hM₁ hM₂ with h | h
    · exact (hc hM₂).2 (h h₁) h₂ hne
    · exact (hc hM₁).2 h₁ (h h₂) hne
  have hMc : M.Countable := hccc M (fun s hs => ⟨(hM.1.1 hs).1, (hM.1.1 hs).2.1⟩) hM.1.2
  have hdense : ∀ i, ∃ m ∈ M, (m ∩ v i).Nonempty := by
    intro i
    by_contra! hi
    have hi' : ∀ m ∈ M, ¬ (m ∩ v i).Nonempty := fun m hm => not_nonempty_iff_eq_empty.2 (hi m hm)
    obtain ⟨p, hp⟩ := (hv i).2
    obtain ⟨t, ht, hfin⟩ := hf p
    have hVG : v i ∩ interior t ∈ G :=
      ⟨(hv i).1.inter isOpen_interior, ⟨p, hp, mem_interior_iff_mem_nhds.2 ht⟩,
        hfin.subset fun j ⟨q, hq⟩ => ⟨q, hq.2, interior_subset hq.1.2⟩⟩
    have hins : insert (v i ∩ interior t) M ∈
        {M : Set (Set X) | M ⊆ G ∧ M.PairwiseDisjoint id} := by
      refine ⟨insert_subset hVG hM.1.1, hM.1.2.insert fun m hm _ => ?_⟩
      refine disjoint_left.2 fun a ha ham => ?_
      exact hi' m hm ⟨a, ham, ha.1⟩
    have hVM : v i ∩ interior t ∈ M := hM.2 hins (subset_insert _ _) (mem_insert _ _)
    exact hi' _ hVM ⟨p, ⟨hp, mem_interior_iff_mem_nhds.2 ht⟩, hp⟩
  refine countable_univ_iff.1 ((hMc.biUnion fun m hm => (hM.1.1 hm).2.2.countable).mono ?_)
  intro i _
  obtain ⟨m, hm, hmi⟩ := hdense i
  exact mem_biUnion hm hmi

/-- A space with the countable chain condition in which every subspace is paracompact has
countable spread. -/
theorem ccc_hereditarilyParacompact_countableSpread
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) [HereditarilyParacompactSpace X] : CountableSpread X := by
  refine ⟨fun s hs => ?_⟩
  rw [isDiscrete_iff_forall_mem_exists_isOpen] at hs
  choose O hO hOs using hs
  let Y : Set X := ⋃ p : s, O p p.property
  have hYo : IsOpen Y := isOpen_iUnion fun p => hO p p.property
  have := HereditarilyParacompactSpace.out Y
  have hpt : ∀ (p : s) (k : s), (p : X) ∈ O k k.property → k = p := fun p k h => by
    have : (p : X) ∈ O k k.property ∩ s := ⟨h, p.property⟩
    rw [hOs k k.property] at this
    exact Subtype.ext this.symm
  obtain ⟨v, hvo, hvc, hvf, hvs⟩ := precise_refinement (X := Y)
    (fun p : s => Subtype.val ⁻¹' O p p.property)
    (fun p => (hO p p.property).preimage continuous_subtypeVal)
    (eq_univ_of_forall fun y => by
      obtain ⟨y, hy⟩ := y
      obtain ⟨p, hp⟩ := mem_iUnion.1 hy
      exact mem_iUnion.2 ⟨p, hp⟩)
  have hvne : ∀ p : s, (v p).Nonempty := by
    intro p
    have hpO : (p : X) ∈ O p p.property := by
      have : (p : X) ∈ ({(p : X)} : Set X) := mem_singleton _
      rw [← hOs p p.property] at this
      exact this.1
    have hpY : (p : X) ∈ Y := mem_iUnion.2 ⟨p, hpO⟩
    have hmem : (⟨p, hpY⟩ : Y) ∈ ⋃ k, v k := by rw [hvc]; trivial
    obtain ⟨k, hk⟩ := mem_iUnion.1 hmem
    have := hpt p k (hvs k hk)
    exact ⟨_, this ▸ hk⟩
  have hccY := ccc_of_isOpenEmbedding hYo.isOpenEmbedding_subtypeVal hccc
  exact countable_coe_iff.mp (countable_of_locallyFinite_of_ccc hccY
    (fun p => ⟨hvo p, hvne p⟩) hvf)

end TopologyByExample.SatG

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.MillerConeBlowUp
section _Consolidated_004

/-!
# Strong biconnectedness of Miller's set and the Miller cone blow-up functor

This file proves that under the continuum hypothesis, any two nondegenerate preconnected subsets
of `MillerBiconnectedSet` have infinite intersection, and uses this to construct a general functor
`MillerConeBlowUp hCH D` for any nonempty separable topological space `D`.

Given a fixed point `p ∈ MillerBiconnectedSet` and a countable dense sequence `q : ℕ → D`, we
define a continuous oscillating curve `oscCurve q : ℝ → UniformCone D` on `(0, ∞)` that travels
up and down the single cone ray over `q (visitIdx k)` on each interval `(1 / (k + 2), 1 / (k + 1)]`,
visiting every `q m` at height `1` infinitely often near `0`. Setting
`graphMap x = oscCurve q (dist x p)` on `M \ {p}`, the space `MillerConeBlowUp hCH D` is the
subspace of `MillerBiconnectedSet × UniformCone D` consisting of the graph of `graphMap` together
with `{p} × UniformCone.base '' univ`.

## Main results

* `TopologyByExample.MillerBiconnectedSet.infinite_inter_of_isPreconnected`:
  under CH, any two nondegenerate preconnected subsets of `MillerBiconnectedSet` have infinite
  intersection.
* `TopologyByExample.MillerConeBlowUp.isClosedEmbedding_fibre`:
  `D` embeds as a closed subspace of `MillerConeBlowUp hCH D`.
* `TopologyByExample.MillerConeBlowUp.isOpenEmbedding_graph`:
  `{x : MillerBiconnectedSet // x ≠ basePt hCH}` embeds as a dense open subspace.
* `TopologyByExample.MillerConeBlowUp.biconnectedSpace`,
  `TopologyByExample.MillerConeBlowUp.not_hasDispersionPoint`,
  `TopologyByExample.MillerConeBlowUp.not_stronglyConnectedSpace`:
  whenever `D` is nonempty, separable, and totally disconnected, `MillerConeBlowUp hCH D` is
  connected, biconnected, dispersion-free, and not strongly connected.
* Preservation of `T0Space`, `T1Space`, `T2Space`, `T25Space`, `FunctionallyHausdorffSpace`,
  `RegularSpace`, `CompletelyRegularSpace`, `NormalSpace`, and `CompletelyNormalSpace` from `D`.
* Reflection of closed-hereditary and hereditary failures from `D`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-! ### Strong biconnectedness of `MillerBiconnectedSet` -/

namespace MillerBiconnectedSet

/-- Removing a single point from a nontrivial `T₁` widely connected space leaves a widely
connected space. -/
theorem widelyConnectedSpace_compl_singleton {X : Type*} [TopologicalSpace X] [T1Space X]
    [WidelyConnectedSpace X] (p : X) : WidelyConnectedSpace ({p}ᶜ : Set X) where
  isPreconnected_univ :=
    (isPreconnected_iff_preconnectedSpace.mp
      (WidelyConnectedSpace.isPreconnected_puncture p)).isPreconnected_univ
  dense_of_preconnected S hS hSn := by
    apply IsInducing.subtypeVal.dense_iff.mpr
    have hnon : ¬(Subtype.val '' S : Set X).Subsingleton := by
      intro hsub
      apply hSn
      intro x hx y hy
      exact Subtype.ext (hsub (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
    have hd := WidelyConnectedSpace.dense_of_preconnected (Subtype.val '' S)
      (hS.image Subtype.val continuous_subtypeVal.continuousOn) hnon
    intro x
    exact hd x.val

/-- No singleton in `MillerPlane.carrier` is open. -/
private theorem not_isOpen_singleton_carrier (p : MillerPlane.carrier) :
    ¬IsOpen ({p} : Set MillerPlane.carrier) := by
  intro ho
  have hclop : IsClopen ({p} : Set MillerPlane.carrier) := ⟨isClosed_singleton, ho⟩
  have huniv : ({p} : Set MillerPlane.carrier) = Set.univ := hclop.eq_univ (singleton_nonempty p)
  let a : MillerPlane.carrier := MillerPlane.verticalPoint ⟨0, zero_mem_cantorSet⟩ ⟨-1, by norm_num⟩
  let b : MillerPlane.carrier := MillerPlane.verticalPoint ⟨0, zero_mem_cantorSet⟩ ⟨1, by norm_num⟩
  have ha : a = p := mem_singleton_iff.mp (huniv.symm ▸ mem_univ a)
  have hb : b = p := mem_singleton_iff.mp (huniv.symm ▸ mem_univ b)
  have h2 : a.val.2 = b.val.2 := congrArg (fun q : MillerPlane.carrier ↦ q.val.2) (ha.trans hb.symm)
  change (-1 : ℝ) = 1 at h2
  norm_num at h2

/-- Deleting a finite set from a locally dense trace subset in a strip preserves local density. -/
private theorem isLocallyDenseInStrip_sdiff_finite {δ F : Set MillerPlane.carrier}
    (hδ : MillerCH.IsLocallyDenseInStrip δ) (hF : F.Finite) :
    MillerCH.IsLocallyDenseInStrip (δ \ F) := by
  obtain ⟨x, l, r, c, d, hl, hr, hc, hcd, hd, hdense⟩ := hδ
  refine ⟨x, l, r, c, d, hl, hr, hc, hcd, hd, fun p hp ↦ ?_⟩
  let W : Set MillerPlane.carrier :=
    (Subtype.val : MillerPlane.carrier → ℝ × ℝ) ⁻¹' (Ioo l r ×ˢ Ioo c d)
  have hWo : IsOpen W := (isOpen_Ioo.prod isOpen_Ioo).preimage continuous_subtypeVal
  rw [mem_closure_iff]
  intro U hUo hpU
  have hUW : IsOpen (U ∩ W) := hUo.inter hWo
  have hpUW : p ∈ U ∩ W := ⟨hpU, hp⟩
  have hdiff_ne : ((U ∩ W) \ F).Nonempty := by
    by_contra hempty
    rw [Set.not_nonempty_iff_eq_empty] at hempty
    have hsubF : U ∩ W ⊆ F := sdiff_eq_empty.mp hempty
    have hfin : ((U ∩ W) \ {p}).Finite := (hF.subset hsubF).subset sdiff_subset
    have hopen_sing : IsOpen ({p} : Set MillerPlane.carrier) := by
      have heq : ({p} : Set MillerPlane.carrier) = (U ∩ W) \ ((U ∩ W) \ {p}) := by
        ext q
        simp only [mem_singleton_iff, Set.mem_sdiff, not_and, not_not]
        constructor
        · rintro rfl; exact ⟨hpUW, fun _ ↦ rfl⟩
        · rintro ⟨hq, hqp⟩; exact hqp hq
      rw [heq]
      exact hUW.sdiff hfin.isClosed
    exact not_isOpen_singleton_carrier p hopen_sing
  obtain ⟨q, hqUW, hqF⟩ := hdiff_ne
  have hopen_avoid : IsOpen ((U ∩ W) \ F) := hUW.sdiff hF.isClosed
  have hqcl : q ∈ closure δ := hdense q hqUW.2
  obtain ⟨z, ⟨⟨hzU, _⟩, hzF⟩, hzδ⟩ := mem_closure_iff.mp hqcl ((U ∩ W) \ F) hopen_avoid ⟨hqUW, hqF⟩
  exact ⟨z, hzU, hzδ, hzF⟩

/-- Under CH, any two nondegenerate preconnected subsets of `MillerBiconnectedSet` have infinite
intersection. -/
theorem infinite_inter_of_isPreconnected (hCH : continuum.{0} = aleph 1)
    {S T : Set MillerBiconnectedSet}
    (hS : IsPreconnected S) (hSn : ¬S.Subsingleton)
    (hT : IsPreconnected T) (hTn : ¬T.Subsingleton) :
    (S ∩ T).Infinite := by
  intro hfin
  set enumSep := (MillerCH.exists_separator_enumeration hCH).choose
  have hSep : Function.Surjective enumSep :=
    (MillerCH.exists_separator_enumeration hCH).choose_spec
  set enumTrace := (MillerCH.exists_trace_enumeration hCH).choose
  have hTrace : Function.Surjective enumTrace :=
    (MillerCH.exists_trace_enumeration hCH).choose_spec
  have hEq : millerBiconnectedSet = MillerCH.millerSetOf enumSep enumTrace :=
    millerBiconnectedSet_eq hCH
  let e : MillerBiconnectedSet ≃ₜ MillerCH.millerSetOf enumSep enumTrace :=
    Homeomorph.setCongr hEq
  let S' : Set (MillerCH.millerSetOf enumSep enumTrace) := e '' S
  let T' : Set (MillerCH.millerSetOf enumSep enumTrace) := e '' T
  have hS' : IsPreconnected S' := hS.image e e.continuous.continuousOn
  have hT' : IsPreconnected T' := hT.image e e.continuous.continuousOn
  have hS'n : ¬S'.Subsingleton := fun hsub ↦ hSn fun x hx y hy ↦
    e.injective (hsub (mem_image_of_mem e hx) (mem_image_of_mem e hy))
  have hT'n : ¬T'.Subsingleton := fun hsub ↦ hTn fun x hx y hy ↦
    e.injective (hsub (mem_image_of_mem e hx) (mem_image_of_mem e hy))
  have hfin' : (S' ∩ T').Finite := by
    have : S' ∩ T' = e '' (S ∩ T) := (image_inter e.injective).symm
    rw [this]
    exact hfin.image e
  have hMd : Dense (MillerCH.millerSetOf enumSep enumTrace) :=
    MillerCH.dense_millerSetOf enumSep enumTrace
  have hMc : IsPreconnected (MillerCH.millerSetOf enumSep enumTrace) :=
    MillerCH.isPreconnected_millerSetOf enumSep enumTrace hSep
  have hMcomp : ∀ q : MillerPlane.carrier,
      (MillerCH.millerSetOf enumSep enumTrace ∩ composant q).Countable :=
    MillerCH.countable_composant_inter_millerSetOf enumSep enumTrace
  let _ : WidelyConnectedSpace (MillerCH.millerSetOf enumSep enumTrace) :=
    widelyConnectedSpace_of_countable_composant_intersections hMc hMcomp
  have hS'd : Dense S' := WidelyConnectedSpace.dense_of_preconnected S' hS' hS'n
  have hT'd : Dense T' := WidelyConnectedSpace.dense_of_preconnected T' hT' hT'n
  let F : Set MillerPlane.carrier := Subtype.val '' (S' ∩ T')
  have hFfin : F.Finite := hfin'.image Subtype.val
  let D₁ : Set MillerPlane.carrier :=
    {p : MillerPlane.carrier | ∃ hp : p ∈ MillerCH.seed,
      (⟨p, Or.inl hp⟩ : MillerCH.millerSetOf enumSep enumTrace) ∈ S' \ T'}
  have hD₁ : D₁ ⊆ MillerCH.seed := fun _ ⟨hp, _⟩ ↦ hp
  rcases MillerCH.exists_locallyDense_of_seed_partition D₁ hD₁ with hloc₁ | hloc₂
  · obtain ⟨a, ha⟩ := hTrace ⟨D₁, hD₁, hloc₁⟩
    let B : Set (MillerCH.millerSetOf enumSep enumTrace) :=
      (Subtype.val : MillerCH.millerSetOf enumSep enumTrace → MillerPlane.carrier) ⁻¹'
        ((Subtype.val : MillerPlane.carrier → ℝ × ℝ) ⁻¹'
          (MillerCH.stages enumSep enumTrace a).curve.curve)
    have hBsep : MillerTheory.SeparatingSet B :=
      (MillerCH.stages enumSep enumTrace a).curve.separating_carrier.preimage_subtype hMd
    obtain ⟨z, hzB, hzT'⟩ := hBsep.inter_nonempty hT' hT'd
    have hzD₁ : z.val ∈ D₁ := by
      have h := MillerCH.mem_trace_of_mem_curve enumSep enumTrace a z.property hzB
      rwa [ha] at h
    obtain ⟨hpS, hpST⟩ := hzD₁
    have heq : (⟨z.val, Or.inl hpS⟩ : MillerCH.millerSetOf enumSep enumTrace) = z := Subtype.ext rfl
    rw [heq] at hpST
    exact hpST.2 hzT'
  · have hloc₂' : MillerCH.IsLocallyDenseInStrip ((MillerCH.seed \ D₁) \ F) :=
      isLocallyDenseInStrip_sdiff_finite hloc₂ hFfin
    obtain ⟨a, ha⟩ := hTrace ⟨(MillerCH.seed \ D₁) \ F, sdiff_subset.trans sdiff_subset, hloc₂'⟩
    let B : Set (MillerCH.millerSetOf enumSep enumTrace) :=
      (Subtype.val : MillerCH.millerSetOf enumSep enumTrace → MillerPlane.carrier) ⁻¹'
        ((Subtype.val : MillerPlane.carrier → ℝ × ℝ) ⁻¹'
          (MillerCH.stages enumSep enumTrace a).curve.curve)
    have hBsep : MillerTheory.SeparatingSet B :=
      (MillerCH.stages enumSep enumTrace a).curve.separating_carrier.preimage_subtype hMd
    obtain ⟨z, hzB, hzS'⟩ := hBsep.inter_nonempty hS' hS'd
    have hzD₂ : z.val ∈ (MillerCH.seed \ D₁) \ F := by
      have h := MillerCH.mem_trace_of_mem_curve enumSep enumTrace a z.property hzB
      rwa [ha] at h
    by_cases hzT' : z ∈ T'
    · exact hzD₂.2 ⟨z, ⟨hzS', hzT'⟩, rfl⟩
    · refine hzD₂.1.2 ⟨hzD₂.1.1, ?_⟩
      have heq : (⟨z.val, Or.inl hzD₂.1.1⟩ : MillerCH.millerSetOf enumSep enumTrace) = z :=
        Subtype.ext rfl
      rw [heq]
      exact ⟨hzS', hzT'⟩

/-- Under CH, `MillerBiconnectedSet` is infinite. -/
theorem infinite (hCH : continuum.{0} = aleph 1) : Infinite MillerBiconnectedSet := by
  let _ : Nontrivial MillerBiconnectedSet := nontrivial hCH
  let _ : PreconnectedSpace MillerBiconnectedSet :=
    (connectedSpace hCH).toPreconnectedSpace
  have h := infinite_inter_of_isPreconnected hCH isPreconnected_univ
    (fun hsub ↦ not_subsingleton MillerBiconnectedSet
      ⟨fun x y ↦ hsub (mem_univ x) (mem_univ y)⟩)
    isPreconnected_univ
    (fun hsub ↦ not_subsingleton MillerBiconnectedSet
      ⟨fun x y ↦ hsub (mem_univ x) (mem_univ y)⟩)
  rw [inter_self] at h
  exact Set.infinite_univ_iff.mp h

/-- Under CH, removing two points from `MillerBiconnectedSet` leaves a preconnected subset. -/
theorem isPreconnected_compl_pair (hCH : continuum.{0} = aleph 1)
    (p q : MillerBiconnectedSet) :
    IsPreconnected ({p, q}ᶜ : Set MillerBiconnectedSet) := by
  let _ : WidelyConnectedSpace MillerBiconnectedSet := widelyConnectedSpace hCH
  by_cases hpq : q = p
  · subst hpq
    simpa only [pair_eq_singleton] using WidelyConnectedSpace.isPreconnected_puncture q
  · let _ : WidelyConnectedSpace ({p}ᶜ : Set MillerBiconnectedSet) :=
      widelyConnectedSpace_compl_singleton p
    let q' : ({p}ᶜ : Set MillerBiconnectedSet) := ⟨q, hpq⟩
    have hpc : IsPreconnected ({q'}ᶜ : Set ({p}ᶜ : Set MillerBiconnectedSet)) :=
      WidelyConnectedSpace.isPreconnected_puncture q'
    have himg : Subtype.val '' ({q'}ᶜ : Set ({p}ᶜ : Set MillerBiconnectedSet)) =
        ({p, q}ᶜ : Set MillerBiconnectedSet) := by
      ext x
      simp only [mem_image, mem_compl_iff, mem_singleton_iff, mem_insert_iff, not_or]
      constructor
      · rintro ⟨⟨y, hyp⟩, hyq, rfl⟩
        exact ⟨hyp, fun h ↦ hyq (Subtype.ext h)⟩
      · rintro ⟨hxp, hxq⟩
        exact ⟨⟨x, hxp⟩, fun h ↦ hxq (congrArg Subtype.val h), rfl⟩
    rw [← himg]
    exact hpc.image Subtype.val continuous_subtypeVal.continuousOn

end MillerBiconnectedSet

/-! ### Oscillating curve into `UniformCone D` -/

namespace MillerConeBlowUp

/-- A fixed enumeration of `ℕ` hitting every natural number infinitely often. -/
def visitIdx (k : ℕ) : ℕ := (Nat.unpair k).1

/-- Every natural number appears in `visitIdx` at arbitrarily large indices. -/
theorem exists_visitIdx_ge (m N : ℕ) : ∃ k ≥ N, visitIdx k = m :=
  ⟨Nat.pair m N, Nat.right_le_pair m N, by simp [visitIdx, Nat.unpair_pair]⟩

/-- Left endpoint `1 / (k + 2)` of the `k`-th oscillation interval. -/
def leftEnd (k : ℕ) : ℝ := 1 / ((k : ℝ) + 2)

/-- Right endpoint `1 / (k + 1)` of the `k`-th oscillation interval. -/
def rightEnd (k : ℕ) : ℝ := 1 / ((k : ℝ) + 1)

theorem leftEnd_pos (k : ℕ) : 0 < leftEnd k := by unfold leftEnd; positivity
theorem rightEnd_pos (k : ℕ) : 0 < rightEnd k := by unfold rightEnd; positivity

theorem leftEnd_lt_rightEnd (k : ℕ) : leftEnd k < rightEnd k := by
  unfold leftEnd rightEnd
  exact one_div_lt_one_div_of_lt (by positivity) (by linarith)

theorem leftEnd_eq_rightEnd_succ (k : ℕ) : leftEnd k = rightEnd (k + 1) := by
  unfold leftEnd rightEnd; push_cast; ring

theorem rightEnd_zero : rightEnd 0 = 1 := by unfold rightEnd; norm_num

/-- Midpoint of the `k`-th oscillation interval. -/
def midPt (k : ℕ) : ℝ := (leftEnd k + rightEnd k) / 2

theorem leftEnd_lt_midPt (k : ℕ) : leftEnd k < midPt k := by
  unfold midPt; linarith [leftEnd_lt_rightEnd k]

theorem midPt_lt_rightEnd (k : ℕ) : midPt k < rightEnd k := by
  unfold midPt; linarith [leftEnd_lt_rightEnd k]

theorem midPt_pos (k : ℕ) : 0 < midPt k := (leftEnd_pos k).trans (leftEnd_lt_midPt k)

theorem midPt_lt_one (k : ℕ) : midPt k < 1 := by
  have h1 : rightEnd k ≤ 1 := by
    unfold rightEnd
    exact div_le_one_of_le₀ (by linarith) (by positivity)
  linarith [midPt_lt_rightEnd k]

/-- The index `k : ℕ` such that `leftEnd k < t ≤ rightEnd k` for `t ∈ (0, 1]`. -/
def slotOf (t : ℝ) : ℕ := Nat.floor (1 / t) - 1

theorem mem_Ioc_of_slotOf {t : ℝ} (ht0 : 0 < t) (ht1 : t ≤ 1) :
    leftEnd (slotOf t) < t ∧ t ≤ rightEnd (slotOf t) := by
  have h1t : 1 ≤ 1 / t := (one_le_div ht0).mpr ht1
  have hfl_ge : 1 ≤ Nat.floor (1 / t) := Nat.le_floor (by simpa using h1t)
  have hcast : ((slotOf t : ℕ) : ℝ) + 1 = (Nat.floor (1 / t) : ℝ) := by
    unfold slotOf
    rw [Nat.cast_sub hfl_ge]
    push_cast
    ring
  have hcast2 : ((slotOf t : ℕ) : ℝ) + 2 = (Nat.floor (1 / t) : ℝ) + 1 := by linarith
  have hle : (Nat.floor (1 / t) : ℝ) ≤ 1 / t := Nat.floor_le (by positivity)
  have hlt : 1 / t < (Nat.floor (1 / t) : ℝ) + 1 := Nat.lt_floor_add_one (1 / t)
  constructor
  · unfold leftEnd
    rw [hcast2, div_lt_iff₀ (by positivity)]
    have hmul := (div_lt_iff₀ ht0).mp hlt
    linarith
  · unfold rightEnd
    rw [hcast, le_div_iff₀ (by positivity)]
    have hmul := (le_div_iff₀ ht0).mp hle
    linarith

theorem slotOf_eq_of_mem_Ioc {k : ℕ} {t : ℝ} (hlo : leftEnd k < t) (hhi : t ≤ rightEnd k) :
    slotOf t = k := by
  have ht0 : 0 < t := (leftEnd_pos k).trans hlo
  have hge : ((k : ℝ) + 1) ≤ 1 / t := by
    rw [le_div_iff₀ ht0]
    unfold rightEnd at hhi
    have := (le_div_iff₀ (show (0 : ℝ) < (k : ℝ) + 1 by positivity)).mp hhi
    linarith
  have hlt : 1 / t < ((k : ℝ) + 1) + 1 := by
    rw [div_lt_iff₀ ht0]
    unfold leftEnd at hlo
    have := (div_lt_iff₀ (show (0 : ℝ) < (k : ℝ) + 2 by positivity)).mp hlo
    linarith
  have hfl : Nat.floor (1 / t) = k + 1 := by
    rw [Nat.floor_eq_iff (by positivity)]
    push_cast
    exact ⟨hge, hlt⟩
  unfold slotOf
  omega

/-- Piecewise linear tent height on `[leftEnd k, rightEnd k]`, peaking at `1` at `midPt k` and
vanishing at both endpoints. -/
def tent (k : ℕ) (t : ℝ) : ℝ :=
  max 0 (1 - |2 * ((t - leftEnd k) / (rightEnd k - leftEnd k)) - 1|)

theorem continuous_tent (k : ℕ) : Continuous (tent k) := by
  unfold tent
  fun_prop

theorem tent_nonneg (k : ℕ) (t : ℝ) : 0 ≤ tent k t := le_max_left _ _

theorem tent_le_one (k : ℕ) (t : ℝ) : tent k t ≤ 1 := by
  unfold tent
  exact max_le zero_le_one
    (by linarith [abs_nonneg (2 * ((t - leftEnd k) / (rightEnd k - leftEnd k)) - 1)])

theorem tent_leftEnd (k : ℕ) : tent k (leftEnd k) = 0 := by
  unfold tent
  simp

theorem tent_rightEnd (k : ℕ) : tent k (rightEnd k) = 0 := by
  unfold tent
  have hne : rightEnd k - leftEnd k ≠ 0 := sub_ne_zero.mpr (leftEnd_lt_rightEnd k).ne'
  rw [div_self hne]
  norm_num

theorem tent_midPt (k : ℕ) : tent k (midPt k) = 1 := by
  unfold tent midPt
  have hpos : 0 < rightEnd k - leftEnd k := sub_pos.mpr (leftEnd_lt_rightEnd k)
  have hratio : ((leftEnd k + rightEnd k) / 2 - leftEnd k) / (rightEnd k - leftEnd k) = 1 / 2 := by
    field_simp [hpos.ne']
    ring
  rw [hratio]
  norm_num

/-- Embedding a single ray `{d} × [0, 1]` continuously into `UniformCone D`. -/
def rayMap {D : Type*} (d : D) (r : ℝ) : UniformCone D :=
  if hr : 0 < r then
    UniformCone.of (d, ⟨min r 1, lt_min hr zero_lt_one, min_le_right _ _⟩)
  else UniformCone.apex

theorem height_rayMap {D : Type*} (d : D) (r : ℝ) :
    UniformCone.height (rayMap d r) = if 0 < r then min r 1 else 0 := by
  unfold rayMap
  split_ifs <;> rfl

theorem height_rayMap_le {D : Type*} (d : D) {r : ℝ} (hr : 0 ≤ r) :
    UniformCone.height (rayMap d r) ≤ r := by
  rw [height_rayMap]
  split_ifs
  · exact min_le_left _ _
  · exact hr

theorem rayMap_one {D : Type*} (d : D) : rayMap d 1 = UniformCone.base d := by
  unfold rayMap UniformCone.base
  simp

theorem rayMap_zero {D : Type*} (d : D) : rayMap d 0 = UniformCone.apex := by
  unfold rayMap
  simp

theorem continuous_rayMap {D : Type*} [TopologicalSpace D] (d : D) :
    Continuous (rayMap d) := by
  rw [continuous_iff_continuousAt]
  intro r
  by_cases hr : 0 < r
  · let f : Ioi (0 : ℝ) → UniformCone D := fun s ↦
      UniformCone.of (d, ⟨min s.val 1, lt_min s.property zero_lt_one, min_le_right _ _⟩)
    have hf : Continuous f :=
      UniformCone.continuous_of.comp
        (continuous_const.prodMk
          ((continuous_subtypeVal.min continuous_const).subtype_mk _))
    have hcontOn : ContinuousOn (rayMap d) (Ioi 0) := by
      rw [continuousOn_iff_continuous_domRestrict]
      have heq : (Ioi (0 : ℝ)).domRestrict (rayMap d) = f := by
        funext s
        change rayMap d s.val = f s
        have hs0 : 0 < s.val := s.property
        unfold rayMap f
        rw [dite_eq_left hs0]
      rw [heq]
      exact hf
    exact hcontOn.continuousAt (isOpen_Ioi.mem_nhds hr)
  · rw [ContinuousAt, rayMap, dite_eq_right hr, tendsto_nhds]
    intro U hUo haU
    obtain ⟨ε, hε, hstrip⟩ := UniformCone.exists_strip_subset (hUo.mem_nhds haU)
    have hlt : r < ε := lt_of_le_of_lt (le_of_not_gt hr) hε
    refine Filter.mem_of_superset (Iio_mem_nhds hlt) fun s hs ↦ hstrip ?_
    change UniformCone.height (rayMap d s) < ε
    rw [height_rayMap]
    split_ifs with hs0
    · exact lt_of_le_of_lt (min_le_left _ _) hs
    · exact hε

/-- The oscillating curve `ℝ → UniformCone D` visiting every point of `q` at height `1`
infinitely often near `0`. -/
def oscCurve {D : Type*} (q : ℕ → D) (t : ℝ) : UniformCone D :=
  if 0 < t ∧ t < 1 then
    rayMap (q (visitIdx (slotOf t))) (tent (slotOf t) t)
  else UniformCone.apex

theorem oscCurve_midPt {D : Type*} (q : ℕ → D) (k : ℕ) :
    oscCurve q (midPt k) = UniformCone.base (q (visitIdx k)) := by
  have hpos : 0 < midPt k := midPt_pos k
  have hlt1 : midPt k < 1 := midPt_lt_one k
  have hslot : slotOf (midPt k) = k :=
    slotOf_eq_of_mem_Ioc (leftEnd_lt_midPt k) (midPt_lt_rightEnd k).le
  simp [oscCurve, hpos, hlt1, hslot, tent_midPt, rayMap_one]

theorem oscCurve_eq_rayMap_of_mem_Ioo {D : Type*} (q : ℕ → D) {k : ℕ} {t : ℝ}
    (hlo : leftEnd k < t) (hhi : t < rightEnd k) :
    oscCurve q t = rayMap (q (visitIdx k)) (tent k t) := by
  have hpos : 0 < t := (leftEnd_pos k).trans hlo
  have hlt1 : t < 1 := by
    have h1 : rightEnd k ≤ 1 := by
      unfold rightEnd
      exact div_le_one_of_le₀ (by linarith) (by positivity)
    linarith
  have hslot : slotOf t = k := slotOf_eq_of_mem_Ioc hlo hhi.le
  simp [oscCurve, hpos, hlt1, hslot]

theorem oscCurve_eq_apex_of_rightEnd {D : Type*} (q : ℕ → D) (k : ℕ) :
    oscCurve q (rightEnd k) = UniformCone.apex := by
  by_cases hk : k = 0
  · subst hk
    simp [oscCurve, rightEnd_zero]
  · have hpos : 0 < rightEnd k := rightEnd_pos k
    have hlt1 : rightEnd k < 1 := by
      unfold rightEnd
      have hk1 : (1 : ℝ) < (k : ℝ) + 1 := by
        have : 1 ≤ k := Nat.one_le_iff_ne_zero.mpr hk
        exact_mod_cast Nat.lt_succ_of_le this
      exact (div_lt_one (by positivity)).mpr hk1
    have hslot : slotOf (rightEnd k) = k :=
      slotOf_eq_of_mem_Ioc (leftEnd_lt_rightEnd k) le_rfl
    simp [oscCurve, hpos, hlt1, hslot, tent_rightEnd, rayMap_zero]

theorem height_oscCurve_eq_zero_of_ge_one {D : Type*} (q : ℕ → D) {t : ℝ} (ht : 1 ≤ t) :
    UniformCone.height (oscCurve q t) = 0 := by
  have hnot : ¬(0 < t ∧ t < 1) := fun h ↦ not_lt.mpr ht h.2
  simp [oscCurve, hnot]

/-- `oscCurve q` is continuous at every strictly positive real number. -/
theorem continuousAt_oscCurve {D : Type*} [TopologicalSpace D] (q : ℕ → D)
    {t : ℝ} (ht : 0 < t) : ContinuousAt (oscCurve q) t := by
  rcases lt_trichotomy t 1 with ht1 | rfl | ht1
  · set k := slotOf t
    have hIoc := mem_Ioc_of_slotOf ht ht1.le
    rcases lt_or_eq_of_le hIoc.2 with hlt | heq
    · have hev : oscCurve q =ᶠ[𝓝 t] fun s ↦ rayMap (q (visitIdx k)) (tent k s) := by
        refine Filter.mem_of_superset (Ioo_mem_nhds hIoc.1 hlt) fun s hs ↦ ?_
        exact oscCurve_eq_rayMap_of_mem_Ioo q hs.1 hs.2
      exact (((continuous_rayMap (q (visitIdx k))).comp (continuous_tent k)).continuousAt).congr
        hev.symm
    · have heq' : t = rightEnd k := heq
      have hk_ne : k ≠ 0 := by
        intro hk0
        have : t = 1 := by simpa [hk0, rightEnd_zero] using heq'
        linarith
      obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero hk_ne
      have ht_eq : t = rightEnd (m + 1) := by simpa [hm] using heq'
      rw [ContinuousAt, ht_eq, oscCurve_eq_apex_of_rightEnd, tendsto_nhds]
      intro U hUo haU
      obtain ⟨ε, hε, hstrip⟩ := UniformCone.exists_strip_subset (hUo.mem_nhds haU)
      have h1 : {s : ℝ | tent (m + 1) s < ε} ∈ 𝓝 (rightEnd (m + 1)) :=
        (isOpen_lt (continuous_tent (m + 1)) continuous_const).mem_nhds
          (by simp [tent_rightEnd, hε])
      have h2 : {s : ℝ | tent m s < ε} ∈ 𝓝 (rightEnd (m + 1)) :=
        (isOpen_lt (continuous_tent m) continuous_const).mem_nhds
          (by change tent m (rightEnd (m + 1)) < ε
              rw [← leftEnd_eq_rightEnd_succ, tent_leftEnd]
              exact hε)
      have h3 : Ioo (leftEnd (m + 1)) (rightEnd m) ∈ 𝓝 (rightEnd (m + 1)) :=
        Ioo_mem_nhds (leftEnd_lt_rightEnd (m + 1))
          (by rw [← leftEnd_eq_rightEnd_succ]; exact leftEnd_lt_rightEnd m)
      refine Filter.mem_of_superset (inter_mem (inter_mem h1 h2) h3) fun s ⟨⟨hs1, hs2⟩, hs3⟩ ↦
        hstrip ?_
      change UniformCone.height (oscCurve q s) < ε
      by_cases hs_mid : s ≤ rightEnd (m + 1)
      · have hslot : slotOf s = m + 1 := slotOf_eq_of_mem_Ioc hs3.1 hs_mid
        have hs0 : 0 < s := (leftEnd_pos (m + 1)).trans hs3.1
        have hs_lt1 : s < 1 := by
          have : rightEnd m ≤ 1 := by
            unfold rightEnd; exact div_le_one_of_le₀ (by linarith) (by positivity)
          linarith [hs3.2]
        rw [oscCurve, ite_eq_left ⟨hs0, hs_lt1⟩, hslot]
        exact (height_rayMap_le _ (tent_nonneg (m + 1) s)).trans_lt hs1
      · push Not at hs_mid
        have hlo : leftEnd m < s := by rwa [leftEnd_eq_rightEnd_succ]
        have hslot : slotOf s = m := slotOf_eq_of_mem_Ioc hlo hs3.2.le
        have hs0 : 0 < s := (leftEnd_pos m).trans hlo
        have hs_lt1 : s < 1 := by
          have : rightEnd m ≤ 1 := by
            unfold rightEnd; exact div_le_one_of_le₀ (by linarith) (by positivity)
          linarith [hs3.2]
        rw [oscCurve, ite_eq_left ⟨hs0, hs_lt1⟩, hslot]
        exact (height_rayMap_le _ (tent_nonneg m s)).trans_lt hs2
  · rw [ContinuousAt, ← rightEnd_zero, oscCurve_eq_apex_of_rightEnd, tendsto_nhds]
    intro U hUo haU
    obtain ⟨ε, hε, hstrip⟩ := UniformCone.exists_strip_subset (hUo.mem_nhds haU)
    have h1 : {s : ℝ | tent 0 s < ε} ∈ 𝓝 (rightEnd 0) :=
      (isOpen_lt (continuous_tent 0) continuous_const).mem_nhds (by simp [tent_rightEnd, hε])
    have h2 : Ioi (leftEnd 0) ∈ 𝓝 (rightEnd 0) := Ioi_mem_nhds (leftEnd_lt_rightEnd 0)
    refine Filter.mem_of_superset (inter_mem h1 h2) fun s ⟨hs1, hs2⟩ ↦ hstrip ?_
    change UniformCone.height (oscCurve q s) < ε
    by_cases hs_lt1 : s < 1
    · have hs0 : 0 < s := (leftEnd_pos 0).trans hs2
      have hslot : slotOf s = 0 :=
        slotOf_eq_of_mem_Ioc hs2 (by rw [rightEnd_zero]; exact hs_lt1.le)
      rw [oscCurve, ite_eq_left ⟨hs0, hs_lt1⟩, hslot]
      exact (height_rayMap_le _ (tent_nonneg 0 s)).trans_lt hs1
    · rw [height_oscCurve_eq_zero_of_ge_one q (le_of_not_gt hs_lt1)]
      exact hε
  · have hev : oscCurve q =ᶠ[𝓝 t] fun _ ↦ UniformCone.apex := by
      refine Filter.mem_of_superset (Ioi_mem_nhds ht1) fun s hs ↦ ?_
      have hnot : ¬(0 < s ∧ s < 1) := fun h ↦ not_lt.mpr (le_of_lt hs) h.2
      change oscCurve q s = UniformCone.apex
      unfold oscCurve
      rw [ite_eq_right hnot]
    exact continuousAt_const.congr hev.symm

/-! ### The `MillerConeBlowUp` space -/

/-- A fixed basepoint of `MillerBiconnectedSet` under CH. -/
def basePt (hCH : continuum.{0} = aleph 1) : MillerBiconnectedSet :=
  (MillerBiconnectedSet.nonempty hCH).some

/-- The graph map `MillerBiconnectedSet → UniformCone D` driven by `dist · (basePt hCH)`. -/
def graphMap (hCH : continuum.{0} = aleph 1) (D : Type*) [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] (x : MillerBiconnectedSet) : UniformCone D :=
  oscCurve (TopologicalSpace.denseSeq D) (dist x (basePt hCH))

/-- The underlying subset of `MillerBiconnectedSet × UniformCone D`. -/
def carrier (hCH : continuum.{0} = aleph 1) (D : Type*) [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] : Set (MillerBiconnectedSet × UniformCone D) :=
  { z | (z.1 ≠ basePt hCH ∧ z.2 = graphMap hCH D z.1) ∨
        (z.1 = basePt hCH ∧ ∃ d : D, z.2 = UniformCone.base d) }

end MillerConeBlowUp

/-- The Miller cone blow-up of a nonempty separable space `D` under CH. -/
abbrev MillerConeBlowUp (hCH : continuum.{0} = aleph 1) (D : Type*) [TopologicalSpace D]
    [Nonempty D] [SeparableSpace D] : Type _ :=
  ↥(MillerConeBlowUp.carrier hCH D)

namespace MillerConeBlowUp

variable {hCH : continuum.{0} = aleph 1} {D : Type*} [TopologicalSpace D]
  [Nonempty D] [SeparableSpace D]

/-- Inclusion of the fibre `D` over `basePt hCH`. -/
def fibre (d : D) : MillerConeBlowUp hCH D :=
  ⟨(basePt hCH, UniformCone.base d), Or.inr ⟨rfl, d, rfl⟩⟩

/-- Inclusion of the punctured Miller set `{x // x ≠ basePt hCH}` onto the graph part. -/
def graph (x : ({basePt hCH}ᶜ : Set MillerBiconnectedSet)) : MillerConeBlowUp hCH D :=
  ⟨(x.val, graphMap hCH D x.val), Or.inl ⟨x.property, rfl⟩⟩

/-- Continuous projection onto `MillerBiconnectedSet`. -/
def proj (z : MillerConeBlowUp hCH D) : MillerBiconnectedSet := z.val.1

theorem continuous_proj : Continuous (proj (hCH := hCH) (D := D)) :=
  continuous_fst.comp continuous_subtypeVal

theorem fibre_injective : Function.Injective (fibre (hCH := hCH) (D := D)) := by
  intro d₁ d₂ h
  have h2 : UniformCone.base d₁ = UniformCone.base d₂ := congrArg (fun z ↦ z.val.2) h
  exact UniformCone.isEmbedding_base.injective h2

theorem graph_injective : Function.Injective (graph (hCH := hCH) (D := D)) := by
  intro x₁ x₂ h
  exact Subtype.ext (congrArg (fun z ↦ z.val.1) h)

theorem fibre_ne_graph (d : D) (x : ({basePt hCH}ᶜ : Set MillerBiconnectedSet)) :
    fibre (hCH := hCH) d ≠ graph (hCH := hCH) x := by
  intro h
  have h1 : basePt hCH = x.val := congrArg (fun z ↦ z.val.1) h
  exact x.property h1.symm

theorem mem_range_fibre_iff (z : MillerConeBlowUp hCH D) :
    z ∈ range (fibre (hCH := hCH) (D := D)) ↔ z.val.1 = basePt hCH := by
  constructor
  · rintro ⟨d, rfl⟩; rfl
  · intro h1
    rcases z.property with ⟨hne, _⟩ | ⟨_, d, hd⟩
    · exact (hne h1).elim
    · exact ⟨d, Subtype.ext (Prod.ext h1.symm hd.symm)⟩

theorem mem_range_graph_iff (z : MillerConeBlowUp hCH D) :
    z ∈ range (graph (hCH := hCH) (D := D)) ↔ z.val.1 ≠ basePt hCH := by
  constructor
  · rintro ⟨x, rfl⟩; exact x.property
  · intro hne
    rcases z.property with ⟨_, h2⟩ | ⟨heq, _⟩
    · exact ⟨⟨z.val.1, hne⟩, Subtype.ext (Prod.ext rfl h2.symm)⟩
    · exact (hne heq).elim

instance instNonempty : Nonempty (MillerConeBlowUp hCH D) :=
  ⟨fibre (Classical.arbitrary D)⟩

instance instNontrivial : Nontrivial (MillerConeBlowUp hCH D) := by
  let _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  obtain ⟨x, hx⟩ := exists_ne (basePt hCH)
  exact ⟨⟨fibre (Classical.arbitrary D), graph ⟨x, hx⟩, fibre_ne_graph _ _⟩⟩

theorem not_subsingleton : ¬Subsingleton (MillerConeBlowUp hCH D) :=
  not_subsingleton_iff_nontrivial.2 inferInstance

/-- The fibre map `D → MillerConeBlowUp hCH D` is a closed embedding. -/
theorem isClosedEmbedding_fibre : IsClosedEmbedding (fibre (hCH := hCH) (D := D)) := by
  have hcomp : ((↑) : MillerConeBlowUp hCH D → MillerBiconnectedSet × UniformCone D) ∘ fibre =
      fun d ↦ (basePt hCH, UniformCone.base d) := rfl
  have hemb_amb : IsEmbedding (fun d : D ↦ (basePt hCH, UniformCone.base d)) :=
    (isEmbedding_prodMkRight (basePt hCH)).comp UniformCone.isEmbedding_base
  have hemb : IsEmbedding (fibre (hCH := hCH) (D := D)) :=
    (IsEmbedding.of_comp_iff IsEmbedding.subtypeVal).mp (hcomp ▸ hemb_amb)
  refine ⟨hemb, ?_⟩
  have hrange : range (fibre (hCH := hCH) (D := D)) = proj ⁻¹' {basePt hCH} := by
    ext z
    exact mem_range_fibre_iff z
  rw [hrange]
  exact isClosed_singleton.preimage continuous_proj

/-- `graphMap` is continuous on `{basePt hCH}ᶜ`. -/
theorem continuous_graphMap_restrict :
    Continuous (fun x : ({basePt hCH}ᶜ : Set MillerBiconnectedSet) ↦ graphMap hCH D x.val) := by
  rw [continuous_iff_continuousAt]
  intro x
  have hd_pos : 0 < dist x.val (basePt hCH) := dist_pos.mpr x.property
  have hdist : ContinuousAt (fun y : ({basePt hCH}ᶜ : Set MillerBiconnectedSet) ↦
      dist y.val (basePt hCH)) x :=
    (continuous_subtypeVal.dist continuous_const).continuousAt
  exact ContinuousAt.comp (g := oscCurve (TopologicalSpace.denseSeq D))
    (f := fun y : ({basePt hCH}ᶜ : Set MillerBiconnectedSet) ↦ dist y.val (basePt hCH))
    (continuousAt_oscCurve (TopologicalSpace.denseSeq D) hd_pos) hdist

/-- The graph map `{basePt hCH}ᶜ → MillerConeBlowUp hCH D` is an open embedding. -/
theorem isOpenEmbedding_graph : IsOpenEmbedding (graph (hCH := hCH) (D := D)) := by
  have hcont : Continuous (graph (hCH := hCH) (D := D)) :=
    (continuous_subtypeVal.prodMk continuous_graphMap_restrict).subtype_mk _
  have hemb : IsEmbedding (graph (hCH := hCH) (D := D)) :=
    IsEmbedding.of_comp hcont continuous_proj IsEmbedding.subtypeVal
  refine ⟨hemb, ?_⟩
  have hrange : range (graph (hCH := hCH) (D := D)) = proj ⁻¹' {basePt hCH}ᶜ := by
    ext z
    exact mem_range_graph_iff z
  rw [hrange]
  exact isClosed_singleton.isOpen_compl.preimage continuous_proj

/-- The distance function `dist · (basePt hCH)` on `MillerBiconnectedSet` hits an entire interval
`(0, δ)`. -/
private theorem exists_dist_eq_of_lt (hCH : continuum.{0} = aleph 1) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ t ∈ Ioo (0 : ℝ) δ,
      ∃ x : MillerBiconnectedSet, x ≠ basePt hCH ∧ dist x (basePt hCH) = t := by
  let _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  let _ : PreconnectedSpace MillerBiconnectedSet :=
    (MillerBiconnectedSet.connectedSpace hCH).toPreconnectedSpace
  obtain ⟨q, hqp⟩ := exists_ne (basePt hCH)
  let δ := dist q (basePt hCH)
  have hδ : 0 < δ := dist_pos.mpr hqp
  refine ⟨δ, hδ, fun t ht ↦ ?_⟩
  let f : MillerBiconnectedSet → ℝ := fun x ↦ dist x (basePt hCH)
  have hf : Continuous f := continuous_id.dist continuous_const
  have h0 : (0 : ℝ) ∈ range f := ⟨basePt hCH, dist_self _⟩
  have hq : δ ∈ range f := ⟨q, rfl⟩
  have hIcc : Icc 0 δ ⊆ range f := (isPreconnected_range hf).Icc_subset h0 hq
  obtain ⟨x, hx⟩ := hIcc ⟨ht.1.le, ht.2.le⟩
  refine ⟨x, fun hxe ↦ ?_, hx⟩
  rw [hxe] at hx
  simp only [f, dist_self] at hx
  linarith [ht.1]

/-- The open graph part is dense in `MillerConeBlowUp hCH D`. -/
theorem denseRange_graph : DenseRange (graph (hCH := hCH) (D := D)) := by
  intro z
  rcases eq_or_ne z.val.1 (basePt hCH) with h1 | hne
  · obtain ⟨d, hd⟩ := (mem_range_fibre_iff z).mpr h1
    rw [← hd, mem_closure_iff]
    intro U hUo hfd
    obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hUo
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hpU₁, hbU₂, hprod⟩ := isOpen_prod_iff.mp hWo _ _ hfd
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hU₁o (basePt hCH) hpU₁
    have hpre_open : IsOpen (UniformCone.base ⁻¹' U₂) :=
      hU₂o.preimage UniformCone.continuous_base
    have hd_mem : d ∈ UniformCone.base ⁻¹' U₂ := hbU₂
    obtain ⟨m, hm⟩ := (TopologicalSpace.denseRange_denseSeq D).exists_mem_open hpre_open ⟨d, hd_mem⟩
    obtain ⟨δ, hδ, hdist⟩ := exists_dist_eq_of_lt hCH
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (lt_min hr hδ)
    obtain ⟨k, hkN, hvisit⟩ := exists_visitIdx_ge m N
    have hmid_lt : midPt k < min r δ := by
      have hle : rightEnd k ≤ 1 / ((N : ℝ) + 1) := by
        unfold rightEnd
        exact one_div_le_one_div_of_le (by positivity)
          (by exact_mod_cast Nat.add_le_add_right hkN 1)
      exact (midPt_lt_rightEnd k).trans_le (hle.trans hN.le)
    obtain ⟨x, hxp, hxdist⟩ :=
      hdist (midPt k) ⟨midPt_pos k, lt_of_lt_of_le hmid_lt (min_le_right _ _)⟩
    refine ⟨graph ⟨x, hxp⟩, ?_, mem_range_self _⟩
    apply hprod
    refine ⟨hball ?_, ?_⟩
    · change dist x (basePt hCH) < r
      rw [hxdist]
      exact lt_of_lt_of_le hmid_lt (min_le_left _ _)
    · change graphMap hCH D x ∈ U₂
      rw [graphMap, hxdist, oscCurve_midPt, hvisit]
      exact hm
  · exact subset_closure ((mem_range_graph_iff z).mpr hne)

/-! ### Connectedness, biconnectedness, and dispersion-freeness -/

/-- `MillerConeBlowUp hCH D` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace (MillerConeBlowUp hCH D) := by
  let _ : WidelyConnectedSpace MillerBiconnectedSet :=
    MillerBiconnectedSet.widelyConnectedSpace hCH
  have hpc_punc : IsPreconnected ({basePt hCH}ᶜ : Set MillerBiconnectedSet) :=
    WidelyConnectedSpace.isPreconnected_puncture (basePt hCH)
  let _ : PreconnectedSpace ({basePt hCH}ᶜ : Set MillerBiconnectedSet) :=
    isPreconnected_iff_preconnectedSpace.mp hpc_punc
  have hpc_range : IsPreconnected (range (graph (hCH := hCH) (D := D))) :=
    isPreconnected_range isOpenEmbedding_graph.continuous
  refine ⟨?_⟩
  rw [← denseRange_graph.closure_eq]
  exact hpc_range.closure

/-- `MillerConeBlowUp hCH D` is connected. -/
theorem connectedSpace : ConnectedSpace (MillerConeBlowUp hCH D) := by
  let _ : PreconnectedSpace (MillerConeBlowUp hCH D) := preconnectedSpace
  exact ⟨inferInstance⟩

/-- `MillerConeBlowUp hCH D` is biconnected whenever `D` is totally disconnected. -/
theorem biconnectedSpace [TotallyDisconnectedSpace D] :
    BiconnectedSpace (MillerConeBlowUp hCH D) where
  isPreconnected_univ := (preconnectedSpace (hCH := hCH) (D := D)).isPreconnected_univ
  partition_subsingleton A B hA hB hdisj _ := by
    by_cases hAs : A.Subsingleton
    · exact Or.inl hAs
    by_cases hBs : B.Subsingleton
    · exact Or.inr hBs
    exfalso
    have hproj_nontriv : ∀ S : Set (MillerConeBlowUp hCH D),
        IsPreconnected S → ¬S.Subsingleton → ¬(proj '' S).Subsingleton := by
      intro S hSc hSn hsub
      obtain ⟨z₁, hz₁, z₂, hz₂, hne⟩ := Set.not_subsingleton_iff.mp hSn
      have hproj_eq : proj z₁ = proj z₂ :=
        hsub (mem_image_of_mem proj hz₁) (mem_image_of_mem proj hz₂)
      by_cases hp : proj z₁ = basePt hCH
      · have hS_sub : S ⊆ range (fibre (hCH := hCH) (D := D)) := by
          intro w hw
          rw [mem_range_fibre_iff]
          exact (hsub (mem_image_of_mem proj hw) (mem_image_of_mem proj hz₁)).trans hp
        let S₀ : Set D := fibre ⁻¹' S
        have hS₀_img : fibre '' S₀ = S := by
          ext w
          constructor
          · rintro ⟨d, hd, rfl⟩; exact hd
          · intro hw
            obtain ⟨d, rfl⟩ := hS_sub hw
            exact ⟨d, hw, rfl⟩
        have hS₀_pc : IsPreconnected S₀ :=
          isClosedEmbedding_fibre.isInducing.isPreconnected_image.mp (hS₀_img.symm ▸ hSc)
        obtain ⟨d₁, rfl⟩ := hS_sub hz₁
        obtain ⟨d₂, rfl⟩ := hS_sub hz₂
        have hd_eq : d₁ = d₂ :=
          (isTotallyDisconnected_of_totallyDisconnectedSpace (univ : Set D))
            S₀ (subset_univ _) hS₀_pc hz₁ hz₂
        exact hne (congrArg fibre hd_eq)
      · have hz₁g := (mem_range_graph_iff z₁).mpr hp
        have hp₂ : z₂.val.1 ≠ basePt hCH := by
          change proj z₂ ≠ basePt hCH
          rw [← hproj_eq]
          exact hp
        have hz₂g := (mem_range_graph_iff z₂).mpr hp₂
        obtain ⟨x₁, rfl⟩ := hz₁g
        obtain ⟨x₂, rfl⟩ := hz₂g
        exact hne (congrArg graph (Subtype.ext hproj_eq))
    have hA' : IsPreconnected (proj '' A) := hA.image proj continuous_proj.continuousOn
    have hB' : IsPreconnected (proj '' B) := hB.image proj continuous_proj.continuousOn
    have hinf := MillerBiconnectedSet.infinite_inter_of_isPreconnected hCH
      hA' (hproj_nontriv A hA hAs) hB' (hproj_nontriv B hB hBs)
    have hsub_sing : (proj '' A) ∩ (proj '' B) ⊆ {basePt hCH} := by
      rintro x ⟨⟨a, ha, rfl⟩, ⟨b, hb, hba⟩⟩
      rw [mem_singleton_iff]
      by_contra hne
      obtain ⟨xa, rfl⟩ := (mem_range_graph_iff a).mpr hne
      have hnb : b.val.1 ≠ basePt hCH := by
        change proj b ≠ basePt hCH
        rw [hba]
        exact hne
      obtain ⟨xb, rfl⟩ := (mem_range_graph_iff b).mpr hnb
      have heq : xa = xb := Subtype.ext hba.symm
      subst heq
      exact disjoint_left.mp hdisj ha hb
    exact hinf ((finite_singleton (basePt hCH)).subset hsub_sing)

/-- `MillerConeBlowUp hCH D` has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint (MillerConeBlowUp hCH D) := by
  intro hdisp
  obtain ⟨z, hz⟩ := hdisp.exists_point
  let _ : Infinite MillerBiconnectedSet := MillerBiconnectedSet.infinite hCH
  let E : Set MillerBiconnectedSet := {basePt hCH, proj z}ᶜ
  have hE_pc : IsPreconnected E :=
    MillerBiconnectedSet.isPreconnected_compl_pair hCH (basePt hCH) (proj z)
  have hE_inf : E.Infinite :=
    (Set.toFinite ({basePt hCH, proj z} : Set MillerBiconnectedSet)).infinite_compl
  obtain ⟨x₁, hx₁E, x₂, hx₂E, hxne⟩ := hE_inf.nontrivial
  let E' : Set ({basePt hCH}ᶜ : Set MillerBiconnectedSet) := Subtype.val ⁻¹' E
  have hE'_img : Subtype.val '' E' = E := by
    ext x
    simp only [E', mem_image, mem_preimage, Subtype.exists, exists_and_right, exists_eq_right]
    exact ⟨fun ⟨_, hx⟩ ↦ hx, fun hx ↦ ⟨fun h ↦ hx (Or.inl h), hx⟩⟩
  have hE'_pc : IsPreconnected E' :=
    IsInducing.subtypeVal.isPreconnected_image.mp (hE'_img.symm ▸ hE_pc)
  let C : Set (MillerConeBlowUp hCH D) := graph '' E'
  have hC_pc : IsPreconnected C := hE'_pc.image graph isOpenEmbedding_graph.continuous.continuousOn
  have hC_sub : C ⊆ {z}ᶜ := by
    rintro _ ⟨x, hxE, rfl⟩ hzeq
    have hpx : x.val = proj z := congrArg proj hzeq
    exact hxE (Or.inr hpx)
  have hsub := hz C hC_sub hC_pc
  have hx₁_mem : graph (hCH := hCH) (D := D) ⟨x₁, fun h ↦ hx₁E (Or.inl h)⟩ ∈ C :=
    ⟨⟨x₁, fun h ↦ hx₁E (Or.inl h)⟩, hx₁E, rfl⟩
  have hx₂_mem : graph (hCH := hCH) (D := D) ⟨x₂, fun h ↦ hx₂E (Or.inl h)⟩ ∈ C :=
    ⟨⟨x₂, fun h ↦ hx₂E (Or.inl h)⟩, hx₂E, rfl⟩
  exact hxne (congrArg proj (hsub hx₁_mem hx₂_mem))

/-- `MillerConeBlowUp hCH D` is not strongly connected, since `dist (proj ·) (basePt hCH)` is a
nonconstant continuous real-valued function. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace (MillerConeBlowUp hCH D) := by
  intro hsc
  let _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  obtain ⟨x, hxp⟩ := exists_ne (basePt hCH)
  let f : C(MillerConeBlowUp hCH D, ℝ) :=
    ⟨fun z ↦ dist (proj z) (basePt hCH), continuous_proj.dist continuous_const⟩
  have heq : f (fibre (Classical.arbitrary D)) = f (graph ⟨x, hxp⟩) :=
    hsc.apply_eq_apply f _ _
  change dist (basePt hCH) (basePt hCH) = dist x (basePt hCH) at heq
  rw [dist_self] at heq
  exact (dist_pos.mpr hxp).ne heq

/-! ### Preservation of separation properties `T₀` through `CompletelyRegular` -/

instance t0Space [T0Space D] : T0Space (MillerConeBlowUp hCH D) := by
  let _ : T0Space (UniformCone D) := UniformCone.t0Space
  infer_instance

instance t1Space [T1Space D] : T1Space (MillerConeBlowUp hCH D) := by
  let _ : T1Space (UniformCone D) := UniformCone.t1Space
  infer_instance

instance t2Space [T2Space D] : T2Space (MillerConeBlowUp hCH D) := inferInstance

instance t25Space [T25Space D] : T25Space (MillerConeBlowUp hCH D) := by
  let _ : T25Space (UniformCone D) := UniformCone.t25Space
  exact IsEmbedding.subtypeVal.t25Space

instance functionallyHausdorffSpace [FunctionallyHausdorffSpace D] :
    FunctionallyHausdorffSpace (MillerConeBlowUp hCH D) := by
  let _ : FunctionallyHausdorffSpace (UniformCone D) := UniformCone.functionallyHausdorffSpace
  exact FunctionallyHausdorffSpace.of_injective_continuous Subtype.val_injective
    continuous_subtypeVal

instance regularSpace [RegularSpace D] : RegularSpace (MillerConeBlowUp hCH D) := inferInstance

instance completelyRegularSpace [CompletelyRegularSpace D] :
    CompletelyRegularSpace (MillerConeBlowUp hCH D) := by
  let _ : CompletelyRegularSpace (UniformCone D) := UniformCone.completelyRegularSpace
  exact IsInducing.subtypeVal.completelyRegularSpace

/-! ### Preservation of `NormalSpace` and `CompletelyNormalSpace` -/

/-- A basic collar around `(basePt hCH, base '' V)` of radius `ε` in `MillerConeBlowUp hCH D`. -/
private def collar (V : Set D) (ε : ℝ) : Set (MillerConeBlowUp hCH D) :=
  { z | dist z.val.1 (basePt hCH) < ε ∧
        ∃ (d : D) (t : ConeHeight), z.val.2 = UniformCone.of (d, t) ∧ d ∈ V ∧ 1 - ε < t.val }

private theorem isOpen_collar {V : Set D} (hV : IsOpen V) (ε : ℝ) :
    IsOpen (collar (hCH := hCH) V ε) := by
  let W₁ : Set (MillerBiconnectedSet × UniformCone D) :=
    { w | dist w.1 (basePt hCH) < ε }
  let S : Set (D × ConeHeight) := V ×ˢ { t : ConeHeight | 1 - ε < t.val }
  let W₂ : Set (MillerBiconnectedSet × UniformCone D) :=
    Prod.snd ⁻¹' (UniformCone.of '' S)
  have hW₁ : IsOpen W₁ := isOpen_lt (continuous_fst.dist continuous_const) continuous_const
  have hS : IsOpen S := hV.prod (isOpen_lt continuous_const continuous_subtypeVal)
  have hW₂ : IsOpen W₂ := (UniformCone.isOpen_image_of hS).preimage continuous_snd
  have heq : collar (hCH := hCH) V ε = Subtype.val ⁻¹' (W₁ ∩ W₂) := by
    ext z
    simp only [collar, mem_preimage, mem_inter_iff, W₁, W₂, S, mem_image, mem_prod, mem_ofPred_eq]
    constructor
    · rintro ⟨hd, d, t, h2, hdV, ht⟩
      exact ⟨hd, (d, t), ⟨hdV, ht⟩, h2.symm⟩
    · rintro ⟨hd, ⟨d, t⟩, ⟨hdV, ht⟩, h2⟩
      exact ⟨hd, d, t, h2.symm, hdV, ht⟩
  rw [heq]
  exact (hW₁.inter hW₂).preimage continuous_subtypeVal

private theorem fibre_mem_collar {V : Set D} {d : D} {ε : ℝ} (hd : d ∈ V) (hε : 0 < ε) :
    fibre (hCH := hCH) d ∈ collar (hCH := hCH) V ε := by
  refine ⟨by simpa [fibre, dist_self] using hε, d, ⟨1, by norm_num, le_rfl⟩, rfl, hd, by linarith⟩

/-- Every open neighbourhood of `fibre d` contains `collar V ε` for some open `V ∋ d` and
`0 < ε < 1 / 2`. -/
private theorem exists_collar_subset_of_isOpen {W : Set (MillerConeBlowUp hCH D)}
    (hWo : IsOpen W) {d : D} (hdW : fibre (hCH := hCH) d ∈ W) :
    ∃ (V : Set D) (ε : ℝ), IsOpen V ∧ d ∈ V ∧ 0 < ε ∧ ε < 1 / 2 ∧
      collar (hCH := hCH) V ε ⊆ W := by
  obtain ⟨O, hOo, rfl⟩ := isOpen_induced_iff.mp hWo
  obtain ⟨U₁, U₂, hU₁o, hU₂o, hpU₁, hbU₂, hprod⟩ := isOpen_prod_iff.mp hOo _ _ hdW
  obtain ⟨r₁, hr₁, hball⟩ := Metric.isOpen_iff.mp hU₁o (basePt hCH) hpU₁
  have hU₂pre : IsOpen (UniformCone.of ⁻¹' U₂) := hU₂o.preimage UniformCone.continuous_of
  obtain ⟨V, T, hVo, hTo, hdV, h1T, hVT⟩ :=
    isOpen_prod_iff.mp hU₂pre d ⟨1, by norm_num, le_rfl⟩ hbU₂
  obtain ⟨T₀, hT₀o, hT₀eq⟩ := isOpen_induced_iff.mp hTo
  have h1T₀ : (1 : ℝ) ∈ T₀ := by
    have : (⟨1, by norm_num, le_rfl⟩ : ConeHeight) ∈ Subtype.val ⁻¹' T₀ := by
      rwa [hT₀eq]
    exact this
  obtain ⟨r₂, hr₂, hball2⟩ := Metric.isOpen_iff.mp hT₀o 1 h1T₀
  let ε := min (min r₁ r₂) (1 / 4)
  have hε_pos : 0 < ε := lt_min (lt_min hr₁ hr₂) (by norm_num)
  have hε_lt : ε < 1 / 2 := (min_le_right _ _).trans_lt (by norm_num)
  refine ⟨V, ε, hVo, hdV, hε_pos, hε_lt, ?_⟩
  rintro z ⟨hdist, d', t', hz2, hd'V, ht'⟩
  apply hprod
  refine ⟨hball ?_, ?_⟩
  · rw [Metric.mem_ball]
    exact hdist.trans_le ((min_le_left _ _).trans (min_le_left _ _))
  · rw [hz2]
    apply hVT
    refine ⟨hd'V, ?_⟩
    rw [← hT₀eq]
    apply hball2
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    have hεr₂ : ε ≤ r₂ := (min_le_left _ _).trans (min_le_right _ _)
    constructor <;> linarith [t'.property.2]

/-- One-sided half-collar construction: given `A` disjoint from `closure B` and an open `U₀ ⊆ D`
containing `fibre ⁻¹' A`, there is an open set `G₀` containing `A ∩ range fibre`, contained in
`collar U₀ (1 / 4)`, and whose closure is disjoint from `B ∩ range graph`. -/
private theorem exists_halfCollar {A B : Set (MillerConeBlowUp hCH D)}
    (hAB : Disjoint A (closure B)) {U₀ : Set D} (hU₀o : IsOpen U₀)
    (hAU₀ : fibre (hCH := hCH) ⁻¹' A ⊆ U₀) :
    ∃ G₀ : Set (MillerConeBlowUp hCH D),
      IsOpen G₀ ∧
      A ∩ range (fibre (hCH := hCH) (D := D)) ⊆ G₀ ∧
      G₀ ⊆ collar (hCH := hCH) U₀ (1 / 4) ∧
      Disjoint (closure G₀) (B ∩ range (graph (hCH := hCH) (D := D))) := by
  classical
  have hex : ∀ d ∈ fibre (hCH := hCH) ⁻¹' A,
      ∃ (V : Set D) (ε : ℝ), IsOpen V ∧ d ∈ V ∧ V ⊆ U₀ ∧ 0 < ε ∧ ε < 1 / 2 ∧
        Disjoint (collar (hCH := hCH) V ε) B := by
    intro d hdA
    have hnot : fibre (hCH := hCH) d ∈ (closure B)ᶜ := disjoint_left.mp hAB hdA
    obtain ⟨V, ε, hVo, hdV, hε0, hεhalf, hsub⟩ :=
      exists_collar_subset_of_isOpen isClosed_closure.isOpen_compl hnot
    refine ⟨V ∩ U₀, ε, hVo.inter hU₀o, ⟨hdV, hAU₀ hdA⟩, inter_subset_right, hε0, hεhalf, ?_⟩
    rw [disjoint_left]
    intro z hz hzB
    have hzV : z ∈ collar (hCH := hCH) V ε := by
      rcases hz with ⟨hd1, d', t', h2, hd'VU, ht'⟩
      exact ⟨hd1, d', t', h2, hd'VU.1, ht'⟩
    exact hsub hzV (subset_closure hzB)
  choose V ε hVo hdV hVU₀ hε0 hεhalf hdisj using hex
  let G₀ : Set (MillerConeBlowUp hCH D) :=
    ⋃ (d : D) (hd : d ∈ fibre (hCH := hCH) ⁻¹' A), collar (hCH := hCH) (V d hd) (ε d hd / 2)
  refine ⟨G₀, ?_, ?_, ?_, ?_⟩
  · exact isOpen_iUnion fun d ↦ isOpen_iUnion fun hd ↦ isOpen_collar (hVo d hd) (ε d hd / 2)
  · rintro z ⟨hzA, d, rfl⟩
    exact mem_iUnion.mpr
      ⟨d, mem_iUnion.mpr ⟨hzA, fibre_mem_collar (hdV d hzA) (half_pos (hε0 d hzA))⟩⟩
  · intro z hz
    obtain ⟨d, hd, hdist, d', t', h2, hd'V, ht'⟩ := by
      simpa only [G₀, mem_iUnion, collar, mem_ofPred_eq] using hz
    have hlt : ε d hd / 2 < 1 / 4 := by linarith [hεhalf d hd]
    exact ⟨hdist.trans hlt, d', t', h2, hVU₀ d hd hd'V, by linarith⟩
  · rw [disjoint_left]
    rintro z hzcl ⟨hzB, x, rfl⟩
    have hG₀_dist : G₀ ⊆ { w : MillerConeBlowUp hCH D | dist w.val.1 (basePt hCH) ≤ 1 / 4 } := by
      intro w hw
      obtain ⟨d, hd, hdist, _⟩ := by
        simpa only [G₀, mem_iUnion, collar, mem_ofPred_eq] using hw
      change dist w.val.1 (basePt hCH) ≤ 1 / 4
      linarith [hεhalf d hd]
    have hG₀_height : G₀ ⊆ { w : MillerConeBlowUp hCH D | 3 / 4 ≤ UniformCone.height w.val.2 } := by
      intro w hw
      obtain ⟨d, hd, _, d', t', h2, _, ht'⟩ := by
        simpa only [G₀, mem_iUnion, collar, mem_ofPred_eq] using hw
      change 3 / 4 ≤ UniformCone.height w.val.2
      rw [h2, UniformCone.height_of]
      linarith [hεhalf d hd]
    have hx_dist_le : dist x.val (basePt hCH) ≤ 1 / 4 :=
      closure_minimal hG₀_dist
        (isClosed_le (continuous_proj.dist continuous_const) continuous_const) hzcl
    have hx_height_ge : 3 / 4 ≤ UniformCone.height (graphMap hCH D x.val) :=
      closure_minimal hG₀_height
        (isClosed_le continuous_const
          (UniformCone.continuous_height.comp (continuous_snd.comp continuous_subtypeVal))) hzcl
    set t := dist x.val (basePt hCH)
    have ht_pos : 0 < t := dist_pos.mpr x.property
    have ht_lt1 : t < 1 := by linarith
    set k := slotOf t
    have hIoc := mem_Ioc_of_slotOf ht_pos ht_lt1.le
    have ht_lt_right : t < rightEnd k := by
      rcases lt_or_eq_of_le hIoc.2 with hlt | heq
      · exact hlt
      · exfalso
        have hg : graphMap hCH D x.val = UniformCone.apex := by
          change oscCurve (TopologicalSpace.denseSeq D) t = UniformCone.apex
          rw [heq]
          exact oscCurve_eq_apex_of_rightEnd _ k
        rw [hg, UniformCone.height_apex] at hx_height_ge
        linarith
    set h := UniformCone.height (graphMap hCH D x.val)
    have hh_pos : 0 < h := by linarith
    have hh_le1 : h ≤ 1 := by
      have hosc : graphMap hCH D x.val =
          rayMap (TopologicalSpace.denseSeq D (visitIdx k)) (tent k t) :=
        oscCurve_eq_rayMap_of_mem_Ioo _ hIoc.1 ht_lt_right
      change UniformCone.height (graphMap hCH D x.val) ≤ 1
      rw [hosc, height_rayMap]
      split_ifs
      · exact min_le_right _ _
      · norm_num
    let N : Set (MillerConeBlowUp hCH D) :=
      { w | leftEnd k < dist w.val.1 (basePt hCH) } ∩
      { w | dist w.val.1 (basePt hCH) < rightEnd k } ∩
      { w | t / 2 < dist w.val.1 (basePt hCH) } ∩
      { w | 0 < UniformCone.height w.val.2 } ∩
      { w | h < 1 → UniformCone.height w.val.2 < 1 - (1 - h) / 2 }
    have hNo : IsOpen N := by
      have hdist_cont : Continuous (fun w : MillerConeBlowUp hCH D ↦ dist w.val.1 (basePt hCH)) :=
        continuous_proj.dist continuous_const
      have hht_cont : Continuous (fun w : MillerConeBlowUp hCH D ↦ UniformCone.height w.val.2) :=
        UniformCone.continuous_height.comp (continuous_snd.comp continuous_subtypeVal)
      refine ((((isOpen_lt continuous_const hdist_cont).inter
        (isOpen_lt hdist_cont continuous_const)).inter
        (isOpen_lt continuous_const hdist_cont)).inter
        (isOpen_lt continuous_const hht_cont)).inter ?_
      by_cases hh1 : h < 1
      · simpa only [hh1, true_implies] using isOpen_lt hht_cont continuous_const
      · simp only [hh1, false_implies]
        exact isOpen_univ
    have hgx_N : graph (hCH := hCH) (D := D) x ∈ N := by
      refine ⟨⟨⟨⟨hIoc.1, ht_lt_right⟩, ?_⟩, hh_pos⟩, fun hh1 ↦ ?_⟩
      · change t / 2 < t; linarith
      · change h < 1 - (1 - h) / 2; linarith
    obtain ⟨w, hwN, hwG₀⟩ := mem_closure_iff.mp hzcl N hNo hgx_N
    have hw_ne : w.val.1 ≠ basePt hCH := by
      intro heq
      have h0 : dist w.val.1 (basePt hCH) = 0 := by rw [heq, dist_self]
      have hlo : leftEnd k < dist w.val.1 (basePt hCH) := hwN.1.1.1.1
      linarith [leftEnd_pos k]
    obtain ⟨x', rfl⟩ := (mem_range_graph_iff w).mpr hw_ne
    obtain ⟨d, hd, hdist', d', t', h2', hd'V, ht'⟩ := by
      simpa only [G₀, mem_iUnion, collar, mem_ofPred_eq] using hwG₀
    have hx'_lo : leftEnd k < dist x'.val (basePt hCH) := hwN.1.1.1.1
    have hx'_hi : dist x'.val (basePt hCH) < rightEnd k := hwN.1.1.1.2
    have hx'_half : t / 2 < dist x'.val (basePt hCH) := hwN.1.1.2
    have hx'_htpos : 0 < UniformCone.height (graphMap hCH D x'.val) := hwN.1.2
    have hx'_htlt : h < 1 → UniformCone.height (graphMap hCH D x'.val) < 1 - (1 - h) / 2 := hwN.2
    have hosc_x : graphMap hCH D x.val =
        rayMap (TopologicalSpace.denseSeq D (visitIdx k)) (tent k t) :=
      oscCurve_eq_rayMap_of_mem_Ioo _ hIoc.1 ht_lt_right
    have hosc_x' : graphMap hCH D x'.val =
        rayMap (TopologicalSpace.denseSeq D (visitIdx k)) (tent k (dist x'.val (basePt hCH))) :=
      oscCurve_eq_rayMap_of_mem_Ioo _ hx'_lo hx'_hi
    have htent_x'_pos : 0 < tent k (dist x'.val (basePt hCH)) := by
      by_contra hle
      have hht0 : UniformCone.height (graphMap hCH D x'.val) = 0 := by
        rw [hosc_x', height_rayMap, ite_eq_right hle]
      linarith
    have htent_x_pos : 0 < tent k t := by
      by_contra hle
      have hht0 : UniformCone.height (graphMap hCH D x.val) = 0 := by
        rw [hosc_x, height_rayMap, ite_eq_right hle]
      linarith
    have hd'_eq : d' = TopologicalSpace.denseSeq D (visitIdx k) := by
      have hof : UniformCone.of (d', t') =
          UniformCone.of (TopologicalSpace.denseSeq D (visitIdx k),
            ⟨min (tent k (dist x'.val (basePt hCH))) 1,
              lt_min htent_x'_pos zero_lt_one, min_le_right _ _⟩) := by
        rw [← h2']
        change graphMap hCH D x'.val = _
        rw [hosc_x', rayMap, dite_eq_left htent_x'_pos]
      exact (Prod.mk.inj (UniformCone.of_injective hof)).1
    have ht'_val : t'.val = UniformCone.height (graphMap hCH D x'.val) := by
      change t'.val = UniformCone.height (graph (hCH := hCH) (D := D) x').val.2
      rw [h2', UniformCone.height_of]
    have hdist'_val : dist x'.val (basePt hCH) < ε d hd / 2 := hdist'
    have hgx_collar : graph (hCH := hCH) (D := D) x ∈ collar (hCH := hCH) (V d hd) (ε d hd) := by
      refine ⟨by change t < ε d hd; linarith,
        TopologicalSpace.denseSeq D (visitIdx k),
        ⟨min (tent k t) 1, lt_min htent_x_pos zero_lt_one, min_le_right _ _⟩,
        ?_, hd'_eq ▸ hd'V, ?_⟩
      · change graphMap hCH D x.val = _
        rw [hosc_x, rayMap, dite_eq_left htent_x_pos]
      · have hmin_eq : min (tent k t) 1 = h := by
          change min (tent k t) 1 = UniformCone.height (graphMap hCH D x.val)
          rw [hosc_x, height_rayMap, ite_eq_left htent_x_pos]
        change 1 - ε d hd < min (tent k t) 1
        rw [hmin_eq]
        rcases lt_or_eq_of_le hh_le1 with hh1 | hh1
        · have hlt' := hx'_htlt hh1
          linarith
        · rw [hh1]
          linarith [hε0 d hd]
    exact disjoint_left.mp (hdisj d hd) hgx_collar hzB

/-- Core separation lemma: separated subsets of `MillerConeBlowUp hCH D` whose fibre traces admit
disjoint open neighbourhoods in `D` admit disjoint open neighbourhoods in
`MillerConeBlowUp hCH D`. -/
private theorem exists_disjoint_open_of_separated_and_fibre_sep
    {A B : Set (MillerConeBlowUp hCH D)}
    (hAB : Disjoint (closure A) B) (hBA : Disjoint A (closure B))
    {U₀ V₀ : Set D} (hU₀o : IsOpen U₀) (hV₀o : IsOpen V₀) (hUV₀ : Disjoint U₀ V₀)
    (hAU₀ : fibre (hCH := hCH) ⁻¹' A ⊆ U₀) (hBV₀ : fibre (hCH := hCH) ⁻¹' B ⊆ V₀) :
    ∃ G_A G_B : Set (MillerConeBlowUp hCH D), IsOpen G_A ∧ IsOpen G_B ∧
      A ⊆ G_A ∧ B ⊆ G_B ∧ Disjoint G_A G_B := by
  obtain ⟨G_A0, hGA0o, hA_GA0, hGA0_sub, hGA0_cl⟩ :=
    exists_halfCollar hBA hU₀o hAU₀
  obtain ⟨G_B0, hGB0o, hB_GB0, hGB0_sub, hGB0_cl⟩ :=
    exists_halfCollar hAB.symm hV₀o hBV₀
  have hG0_disj : Disjoint G_A0 G_B0 := by
    rw [disjoint_left]
    intro z hzA hzB
    obtain ⟨_, d₁, t₁, h2₁, hd₁, _⟩ := hGA0_sub hzA
    obtain ⟨_, d₂, t₂, h2₂, hd₂, _⟩ := hGB0_sub hzB
    have hdeq : d₁ = d₂ := (Prod.mk.inj (UniformCone.of_injective (h2₁.symm.trans h2₂))).1
    exact disjoint_left.mp hUV₀ hd₁ (hdeq ▸ hd₂)
  have h1 : Disjoint (closure (graph (hCH := hCH) (D := D) ⁻¹' A)) (graph ⁻¹' B) :=
    (hAB.preimage graph).mono_left (isOpenEmbedding_graph.continuous.closure_preimage_subset A)
  have h2 : Disjoint (graph (hCH := hCH) (D := D) ⁻¹' A) (closure (graph ⁻¹' B)) :=
    (hBA.preimage graph).mono_right (isOpenEmbedding_graph.continuous.closure_preimage_subset B)
  obtain ⟨P, Q, hPo, hQo, hAP, hBQ, hPQ⟩ :=
    separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
  let H_A : Set (MillerConeBlowUp hCH D) := (graph '' P) \ closure G_B0
  let H_B : Set (MillerConeBlowUp hCH D) := (graph '' Q) \ closure G_A0
  have hHAo : IsOpen H_A := (isOpenEmbedding_graph.isOpenMap P hPo).sdiff isClosed_closure
  have hHBo : IsOpen H_B := (isOpenEmbedding_graph.isOpenMap Q hQo).sdiff isClosed_closure
  refine ⟨G_A0 ∪ H_A, G_B0 ∪ H_B, hGA0o.union hHAo, hGB0o.union hHBo, ?_, ?_, ?_⟩
  · intro z hzA
    by_cases h1' : z.val.1 = basePt hCH
    · exact Or.inl (hA_GA0 ⟨hzA, (mem_range_fibre_iff z).mpr h1'⟩)
    · obtain ⟨x, rfl⟩ := (mem_range_graph_iff z).mpr h1'
      refine Or.inr ⟨⟨x, hAP hzA, rfl⟩, ?_⟩
      exact disjoint_right.mp hGB0_cl ⟨hzA, mem_range_self x⟩
  · intro z hzB
    by_cases h1' : z.val.1 = basePt hCH
    · exact Or.inl (hB_GB0 ⟨hzB, (mem_range_fibre_iff z).mpr h1'⟩)
    · obtain ⟨x, rfl⟩ := (mem_range_graph_iff z).mpr h1'
      refine Or.inr ⟨⟨x, hBQ hzB, rfl⟩, ?_⟩
      exact disjoint_right.mp hGA0_cl ⟨hzB, mem_range_self x⟩
  · rw [disjoint_left]
    intro z hzA hzB
    rcases hzA with hzA0 | ⟨⟨x₁, hx₁P, rfl⟩, hznotB⟩
    · rcases hzB with hzB0 | ⟨_, hznotA⟩
      · exact disjoint_left.mp hG0_disj hzA0 hzB0
      · exact hznotA (subset_closure hzA0)
    · rcases hzB with hzB0 | ⟨⟨x₂, hx₂Q, hxeq⟩, _⟩
      · exact hznotB (subset_closure hzB0)
      · exact disjoint_left.mp hPQ hx₁P (graph_injective hxeq.symm ▸ hx₂Q)

/-- `MillerConeBlowUp hCH D` is normal whenever `D` is normal. -/
instance normalSpace [NormalSpace D] : NormalSpace (MillerConeBlowUp hCH D) where
  normal A B hA hB hAB := by
    have hA' : IsClosed (fibre (hCH := hCH) (D := D) ⁻¹' A) :=
      hA.preimage isClosedEmbedding_fibre.continuous
    have hB' : IsClosed (fibre (hCH := hCH) (D := D) ⁻¹' B) :=
      hB.preimage isClosedEmbedding_fibre.continuous
    obtain ⟨U₀, V₀, hU₀o, hV₀o, hAU₀, hBV₀, hUV₀⟩ :=
      normal_separation hA' hB' (hAB.preimage fibre)
    exact exists_disjoint_open_of_separated_and_fibre_sep
      (by rwa [hA.closure_eq]) (by rwa [hB.closure_eq]) hU₀o hV₀o hUV₀ hAU₀ hBV₀

/-- `MillerConeBlowUp hCH D` is completely normal whenever `D` is completely normal. -/
instance completelyNormalSpace [CompletelyNormalSpace D] :
    CompletelyNormalSpace (MillerConeBlowUp hCH D) where
  completely_normal A B hAB hBA := by
    have h1 : Disjoint (closure (fibre (hCH := hCH) (D := D) ⁻¹' A)) (fibre ⁻¹' B) :=
      (hAB.preimage fibre).mono_left (isClosedEmbedding_fibre.continuous.closure_preimage_subset A)
    have h2 : Disjoint (fibre (hCH := hCH) (D := D) ⁻¹' A) (closure (fibre ⁻¹' B)) :=
      (hBA.preimage fibre).mono_right (isClosedEmbedding_fibre.continuous.closure_preimage_subset B)
    obtain ⟨U₀, V₀, hU₀o, hV₀o, hAU₀, hBV₀, hUV₀⟩ :=
      separatedNhds_iff_disjoint.2 (completely_normal h1 h2)
    exact separatedNhds_iff_disjoint.1
      (exists_disjoint_open_of_separated_and_fibre_sep hAB hBA hU₀o hV₀o hUV₀ hAU₀ hBV₀)

/-! ### Reflection of closed-hereditary and hereditary failures from `D` -/

theorem not_t25Space_of_not (h : ¬T25Space D) : ¬T25Space (MillerConeBlowUp hCH D) := fun _ ↦
  h isClosedEmbedding_fibre.isEmbedding.t25Space

theorem not_functionallyHausdorffSpace_of_not (h : ¬FunctionallyHausdorffSpace D) :
    ¬FunctionallyHausdorffSpace (MillerConeBlowUp hCH D) := fun _ ↦
  h (FunctionallyHausdorffSpace.of_injective_continuous
    isClosedEmbedding_fibre.injective isClosedEmbedding_fibre.continuous)

theorem not_regularSpace_of_not (h : ¬RegularSpace D) :
    ¬RegularSpace (MillerConeBlowUp hCH D) := fun _ ↦
  h isClosedEmbedding_fibre.isInducing.regularSpace

theorem not_completelyRegularSpace_of_not (h : ¬CompletelyRegularSpace D) :
    ¬CompletelyRegularSpace (MillerConeBlowUp hCH D) := fun _ ↦
  h isClosedEmbedding_fibre.isInducing.completelyRegularSpace

theorem not_normalSpace_of_not (h : ¬NormalSpace D) :
    ¬NormalSpace (MillerConeBlowUp hCH D) := fun _ ↦
  h isClosedEmbedding_fibre.normalSpace

theorem not_completelyNormalSpace_of_not (h : ¬CompletelyNormalSpace D) :
    ¬CompletelyNormalSpace (MillerConeBlowUp hCH D) := fun _ ↦
  h isClosedEmbedding_fibre.isInducing.completelyNormalSpace

theorem not_countablyMetacompactSpace_of_not (h : ¬CountablyMetacompactSpace D) :
    ¬CountablyMetacompactSpace (MillerConeBlowUp hCH D) := fun _ ↦
  h isClosedEmbedding_fibre.countablyMetacompactSpace

end MillerConeBlowUp
end TopologyByExample

end

end _Consolidated_004
