/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.OrdinalProfiles
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Analysis.Convex.PathConnected
import TopologyByExample.Theorems.ArcExampleCoverage
import TopologyByExample.Theorems.CofiniteTopologyHomeomorphisms
import TopologyByExample.Theorems.EmbeddedArcs
import all TopologyByExample.Theorems.HomologyPairs

/-!
# Properties of cofinite spaces determined by cardinality and paths

A space with the cofinite topology is determined up to homeomorphism by its cardinality. This file
decides the properties of such a space that depend on its size, and reduces the homotopical ones to
the existence of a nonconstant path. Below the continuum that existence is a question about
partitions of the unit interval into closed sets.

## Main statements

* `HasCofiniteTopology.countableDenseHomogeneous`, `HasCofiniteTopology.countableNetwork`,
  `HasCofiniteTopology.injectivelyPathConnected`,
  `HasCofiniteTopology.locallyInjectivelyPathConnected`, `HasCofiniteTopology.not_arcConnected`,
  `HasCofiniteTopology.not_locallyArcConnected`.
* `HasCofiniteTopology.pointedContraction`: a nonconstant path gives a contraction fixing any
  prescribed point.
* `HasCofiniteTopology.localContractible`: a nonconstant path gives a basis of contractible opens.
* `HasCofiniteTopology.not_totallyPathDisconnected`: a partition of the unit interval into `ℵ₁`
  nonempty closed sets gives a nonconstant path in every uncountable cofinite space.
* `HasCofiniteTopology.totallyPathDisconnected`: under Martin's axiom for `σ`-centred posets a
  cofinite space with fewer than continuum many points has only constant paths.
* `CofiniteOrdinals`: the cardinalities of the cofinite spaces on `ω₁` and `ω₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Cardinal unitInterval

namespace TopologyByExample

universe u

private local instance : LocallyPathConnectedSpace I :=
  (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace

private local instance : PathConnectedSpace I := PathConnectedSpace.of_locallyPathConnectedSpace

/-- The unit interval is the disjoint union of `ℵ₁` nonempty closed sets. -/
def IntervalAlephOnePartition : Prop :=
  ∃ S : Set (Set I), #S = ℵ₁ ∧ (∀ s ∈ S, IsClosed s ∧ s.Nonempty) ∧
    S.PairwiseDisjoint id ∧ ⋃₀ S = Set.univ

/-- Under Martin's axiom for `σ`-centred posets a nonempty second countable compact Hausdorff space
is not covered by fewer than continuum many closed sets with empty interior. -/
theorem exists_notMem_of_martinsAxiomSigmaCentred (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    {B : Type} [TopologicalSpace B] [CompactSpace B] [T2Space B] [SecondCountableTopology B]
    [Nonempty B] {ι : Type*} (hι : #ι < 𝔠) (F : ι → Set B) (hc : ∀ i, IsClosed (F i))
    (hF : ∀ i, interior (F i) = ∅) : ∃ b, ∀ i, b ∉ F i := by
  classical
  let P := {U : Set B // U ∈ TopologicalSpace.countableBasis B}ᵒᵈ
  have hb := TopologicalSpace.isBasis_countableBasis B
  have hn (p : P) : (OrderDual.ofDual p).val.Nonempty :=
    TopologicalSpace.nonempty_of_mem_countableBasis (OrderDual.ofDual p).prop
  have hcP : Countable P := (TopologicalSpace.countable_countableBasis B).to_subtype
  have : Nonempty P := by
    obtain ⟨b⟩ := ‹Nonempty B›
    obtain ⟨U, hU, -⟩ := hb.exists_subset_of_mem_open (mem_univ b) isOpen_univ
    exact ⟨OrderDual.toDual ⟨U, hU⟩⟩
  have hP : SetTheory.IsSigmaCentred P := by
    refine ⟨range fun p : P ↦ {p}, countable_range _, ?_, ?_⟩
    · rintro _ ⟨p, rfl⟩ F hF
      exact ⟨p, fun q hq ↦ (mem_singleton_iff.mp (hF hq)).le⟩
    · exact eq_univ_of_forall fun p ↦ ⟨{p}, ⟨p, rfl⟩, rfl⟩
  let D (i : ι) : Set P := {p | Disjoint (closure (OrderDual.ofDual p).val) (F i)}
  have hD : #(range D) < 𝔠 := by
    have := (mk_range_le_lift (f := D)).trans_lt (lift_lt.mpr hι)
    simpa using this
  obtain ⟨G, ⟨hG, hd, -⟩, hm⟩ := hMA _ hD P hP (range D) (by
    rintro _ ⟨i, rfl⟩
    refine ⟨fun p q hpq hp ↦ Disjoint.mono_left (closure_mono hpq) hp, fun p ↦ ?_⟩
    have hs : ¬ (OrderDual.ofDual p).val ⊆ F i := fun h ↦ by
      have := interior_maximal h (hb.isOpen (OrderDual.ofDual p).prop)
      rw [hF i, subset_empty_iff] at this
      exact (hn p).ne_empty this
    obtain ⟨b, hbp, hbF⟩ := not_subset.mp hs
    obtain ⟨V, hV, hVc, hVs⟩ := exists_mem_nhds_isClosed_subset
      (((hb.isOpen (OrderDual.ofDual p).prop).inter (hc i).isOpen_compl).mem_nhds ⟨hbp, hbF⟩)
    obtain ⟨W, hW, -, hWV⟩ := hb.mem_nhds_iff.mp hV
    have hcl : closure W ⊆ V := closure_minimal hWV hVc
    exact ⟨OrderDual.toDual ⟨W, hW⟩,
      disjoint_left.mpr fun x hx ↦ (hVs (hcl hx)).2,
      fun x hx ↦ (hVs (hWV hx)).1⟩) le_rfl
  have : Nonempty G := hG.to_subtype
  obtain ⟨b, hbG⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun p : G ↦ closure (OrderDual.ofDual p.val).val)
    (fun p q ↦ by
      obtain ⟨r, hr, hpr, hqr⟩ := hd p p.prop q q.prop
      exact ⟨⟨r, hr⟩, closure_mono hpr, closure_mono hqr⟩)
    (fun p ↦ (hn p).closure) (fun p ↦ isClosed_closure.isCompact) fun p ↦ isClosed_closure
  refine ⟨b, fun i hi ↦ ?_⟩
  obtain ⟨p, hp, hpD⟩ := hm _ ⟨i, rfl⟩
  exact disjoint_left.mp hpD (mem_iInter.mp hbG ⟨p, hp⟩) hi

/-- Under the continuum hypothesis the partition of the unit interval into points has `ℵ₁` classes,
all of them closed. -/
theorem intervalAlephOnePartition_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    IntervalAlephOnePartition := by
  refine ⟨range fun t : I ↦ {t}, ?_, ?_, ?_, ?_⟩
  · rw [mk_range_eq _ singleton_injective, ← h]
    exact mk_Icc_real zero_lt_one
  · rintro _ ⟨t, rfl⟩
    exact ⟨isClosed_singleton, singleton_nonempty t⟩
  · rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hst
    exact disjoint_singleton.mpr fun h ↦ hst (congrArg _ h)
  · exact eq_univ_of_forall fun t ↦ ⟨{t}, ⟨t, rfl⟩, rfl⟩

namespace HasCofiniteTopology

variable {X : Type*} [TopologicalSpace X] [HasCofiniteTopology X]

variable (X) in
private noncomputable def model : X ≃ₜ _root_.CofiniteTopology X :=
  have := canonical (A := X)
  homeomorph _root_.CofiniteTopology.of

/-- Uncountable cofinite spaces are countable dense homogeneous. -/
theorem countableDenseHomogeneous (h : ¬ Countable X) : CountableDenseHomogeneousSpace X := by
  have : Uncountable X := not_countable_iff.mp h
  exact (Homeomorph.countableDenseHomogeneousSpace_iff (model X)).mpr
    CofiniteTopology.countableDenseHomogeneousSpace

/-- Cofinite spaces of at least continuum size are injectively path connected. -/
theorem injectivelyPathConnected (h : ¬ #X < 𝔠) : InjectivelyPathConnectedSpace X :=
  (Homeomorph.injectivelyPathConnectedSpace_iff (model X)).mpr
    (ArcExampleCoverage.cofinite_arc (not_lt.mp h))

/-- Cofinite spaces of at least continuum size are locally injectively path connected. -/
theorem locallyInjectivelyPathConnected (h : ¬ #X < 𝔠) : LocallyInjectivelyPathConnectedSpace X :=
  (Homeomorph.locallyInjectivelyPathConnectedSpace_iff (model X)).mpr
    (ArcExampleCoverage.cofinite_local (not_lt.mp h))

/-- Infinite cofinite spaces contain no embedded arc. -/
theorem not_arcConnected (h : ¬ Finite X) : ¬ ArcConnectedSpace X := by
  have : Infinite X := not_finite_iff_infinite.mp h
  exact fun ha ↦ EmbeddedArcs.cofinite ((EmbeddedArcs.connected_iff (model X)).mp ha)

/-- Infinite cofinite spaces are not locally arc connected. -/
theorem not_locallyArcConnected (h : ¬ Finite X) : ¬ LocallyArcConnectedSpace X := by
  have : Infinite X := not_finite_iff_infinite.mp h
  exact fun ha ↦ EmbeddedArcs.cofinite_local ((EmbeddedArcs.local_iff (model X)).mp ha)

/-- Cofinite spaces of at most continuum size have a countable network. -/
theorem countableNetwork (h : #X ≤ 𝔠) : CountableNetwork X := by
  have hl : lift.{0} #X ≤ lift #ℝ := by simpa [mk_real] using h
  obtain ⟨f⟩ := lift_mk_le'.mp hl
  refine ⟨(preimage f) '' TopologicalSpace.countableBasis ℝ,
    (TopologicalSpace.countable_countableBasis ℝ).image _, ?_⟩
  intro x U hU hx
  have hf : (f '' Uᶜ).Finite := ((out U).mp hU ⟨x, hx⟩).image f
  obtain ⟨B, hB, hxB, hs⟩ := (TopologicalSpace.isBasis_countableBasis ℝ).exists_subset_of_mem_open
    (show f x ∈ (f '' Uᶜ)ᶜ by rintro ⟨y, hy, he⟩; exact hy (f.injective he ▸ hx))
    hf.isClosed.isOpen_compl
  exact ⟨_, mem_image_of_mem _ hB, hxB, fun y hy ↦ by_contra fun hn ↦ hs hy ⟨y, hn, rfl⟩⟩

omit [HasCofiniteTopology X] in
private theorem exists_path (h : ¬ TotallyPathDisconnectedSpace X) :
    ∃ f : C(I, X), f 0 ≠ f 1 := by
  rw [totallyPathDisconnectedSpace_iff] at h
  push Not at h
  obtain ⟨x, y, ⟨p⟩, hxy⟩ := h
  exact ⟨p.toContinuousMap, by simpa using hxy⟩

/-- A cofinite space with a nonconstant path contracts to each point, keeping that point fixed. -/
theorem pointedContraction (h : ¬ TotallyPathDisconnectedSpace X) (p : X) :
    (ContinuousMap.id X).HomotopicRel (ContinuousMap.const X p) {p} := by
  classical
  have : T1Space X := t1
  obtain ⟨f, hf⟩ := exists_path h
  have hi : Infinite X := by
    by_contra hn
    have : Finite X := not_infinite_iff_finite.mp hn
    exact hf ((isPreconnected_range f.continuous).subsingleton ⟨0, rfl⟩ ⟨1, rfl⟩)
  obtain ⟨e⟩ : Nonempty (X × X ≃ X) := Cardinal.eq.mp (by simp [mul_eq_self (aleph0_le_mk X)])
  let g (z : X × X) : X := if z.2 = f 0 then z.1 else if z.1 = p ∨ z.2 = f 1 then p else e z
  have hg : Continuous g := by
    refine continuous_of_closed_fibres fun y ↦ ?_
    have hs : IsClosed {z : X × X | z.2 ≠ f 0 ∧ ¬(z.1 = p ∨ z.2 = f 1) ∧ e z = y} :=
      Subsingleton.isClosed fun a ha b hb ↦ e.injective (ha.2.2.trans hb.2.2.symm)
    have hu : IsClosed (({y} ×ˢ {f 0} : Set (X × X)) ∪ {z | y = p ∧ (z.1 = p ∨ z.2 = f 1)}) := by
      refine (isClosed_singleton.prod isClosed_singleton).union ?_
      by_cases hy : y = p
      · simp only [hy, true_and]
        exact (isClosed_singleton.preimage continuous_fst).union
          (isClosed_singleton.preimage continuous_snd)
      · simp [hy]
    convert hu.union hs using 1
    ext ⟨x, s⟩
    have hne : f 1 ≠ f 0 := hf.symm
    simp only [g, mem_preimage, mem_singleton_iff, mem_union, mem_prod, mem_ofPred_eq]
    by_cases hs : s = f 0
    · subst hs
      grind
    · grind
  refine ⟨⟨⟨⟨fun z ↦ g (z.2, f z.1), by fun_prop⟩, fun x ↦ by simp [g], fun x ↦ ?_⟩, ?_⟩⟩
  · simp [g, hf.symm]
  · rintro t x rfl
    simp [g]

/-- A cofinite space with a nonconstant path is contractible. -/
theorem contractible (h : ¬ TotallyPathDisconnectedSpace X) : ContractibleSpace X := by
  obtain ⟨f, -⟩ := exists_path h
  exact (contractible_iff_id_nullhomotopic X).mpr
    ⟨f 0, (pointedContraction h (f 0)).homotopic⟩

/-- In a cofinite space with a nonconstant path every nonempty open set is contractible. -/
theorem localContractible (h : ¬ TotallyPathDisconnectedSpace X) :
    LocalHomotopy.LocalContractible X := by
  have := contractible h
  obtain ⟨f, hf⟩ := exists_path h
  have : T1Space X := t1
  have hi : Infinite X := by
    by_contra hn
    have : Finite X := not_infinite_iff_finite.mp hn
    exact hf ((isPreconnected_range f.continuous).subsingleton ⟨0, rfl⟩ ⟨1, rfl⟩)
  intro x u hu
  obtain ⟨s, hsu, hs, hx⟩ := mem_nhds_iff.mp hu
  refine ⟨s, hs.mem_nhds hx, hs, hsu, ?_⟩
  have hc : #s = #X := by
    simpa only [compl_compl] using
      mk_compl_of_infinite sᶜ (((out s).mp hs ⟨x, hx⟩).lt_aleph0.trans_le (aleph0_le_mk X))
  obtain ⟨e⟩ := Cardinal.eq.mp hc
  have : HasCofiniteTopology s := of_embedding IsEmbedding.subtypeVal
  exact (homeomorph e).contractibleSpace_iff.mpr inferInstance

/-- A partition of the unit interval into `ℵ₁` nonempty closed sets gives a nonconstant path in
every uncountable cofinite space. -/
theorem not_totallyPathDisconnected (hp : IntervalAlephOnePartition) (h : ¬ Countable X) :
    ¬ TotallyPathDisconnectedSpace X := by
  classical
  obtain ⟨S, hc, hS, hd, hu⟩ := hp
  have hle : lift #S ≤ lift.{0} #X := by
    rw [hc]
    have : ℵ₀ < #X := not_le.mp (mk_le_aleph0_iff.not.mpr h)
    simpa [← succ_aleph0] using Order.succ_le_of_lt this
  obtain ⟨j⟩ := lift_mk_le'.mp hle
  have hm (t : I) : ∃ s : S, t ∈ s.val := by
    obtain ⟨s, hs, ht⟩ := mem_sUnion.mp (hu ▸ mem_univ t)
    exact ⟨⟨s, hs⟩, ht⟩
  choose c hcm using hm
  have hcu (t : I) (s : S) (ht : t ∈ s.val) : c t = s :=
    Subtype.ext (hd.elim_set (c t).prop s.prop t (hcm t) ht)
  have hf : Continuous (j ∘ c) := by
    refine continuous_of_closed_fibres fun x ↦ ?_
    by_cases hx : ∃ s, j s = x
    · obtain ⟨s, rfl⟩ := hx
      convert (hS s.val s.prop).1 using 1
      ext t
      simp only [mem_preimage, Function.comp_apply, mem_singleton_iff, j.injective.eq_iff]
      exact ⟨fun h ↦ h ▸ hcm t, hcu t s⟩
    · convert isClosed_empty using 1
      ext t
      simpa using fun h ↦ hx ⟨_, h⟩
  intro hX
  have hall (s t : I) : c s = c t :=
    j.injective (hX.eq_of_joined _ _ ((PathConnectedSpace.joined s t).map hf))
  have : Subsingleton S := ⟨fun s t ↦ by
    obtain ⟨a, ha⟩ := (hS s.val s.prop).2
    obtain ⟨b, hb⟩ := (hS t.val t.prop).2
    rw [← hcu a s ha, ← hcu b t hb, hall]⟩
  exact (one_lt_aleph0.trans (aleph0_lt_aleph_one)).not_ge (hc ▸ le_one_iff_subsingleton.mpr this)

/-- Under Martin's axiom for `σ`-centred posets a cofinite space with fewer than continuum many
points has only constant paths. -/
theorem totallyPathDisconnected (hMA : SetTheory.MartinsAxiomSigmaCentredFull) (h : #X < 𝔠) :
    TotallyPathDisconnectedSpace X := by
  classical
  have : T1Space X := t1
  by_contra hX
  obtain ⟨f, hf⟩ := exists_path hX
  have hF (x : X) : IsClosed (f ⁻¹' {x}) := isClosed_singleton.preimage f.continuous
  have key (J : Set I) (hJ : IsPreconnected J) (hJo : IsOpen J) (y : X)
      (hy : J ∩ f ⁻¹' {y} ⊆ interior (f ⁻¹' {y})) (hn : (J ∩ f ⁻¹' {y}).Nonempty) :
      J ⊆ f ⁻¹' {y} := by
    refine hJ.subset_of_closure_inter_subset isOpen_interior ?_ ?_ |>.trans interior_subset
    · obtain ⟨t, ht⟩ := hn
      exact ⟨t, ht.1, hy ht⟩
    · rintro t ⟨ht, htJ⟩
      exact hy ⟨htJ, closure_minimal interior_subset (hF y) ht⟩
  let B : Set I := (⋃ x, interior (f ⁻¹' {x}))ᶜ
  have hBc : IsClosed B := (isOpen_iUnion fun _ ↦ isOpen_interior).isClosed_compl
  have hint {t : I} (ht : t ∉ B) : t ∈ interior (f ⁻¹' {f t}) := by
    obtain ⟨x, hx⟩ := mem_iUnion.mp (notMem_compl_iff.mp ht)
    have : f t = x := interior_subset hx
    rwa [this]
  have hBn : B.Nonempty := by
    by_contra hn
    rw [not_nonempty_iff_eq_empty] at hn
    have := key univ isPreconnected_univ isOpen_univ (f 0)
      (by rintro t ⟨-, ht⟩; rw [← show f t = f 0 from ht]; exact hint (by simp [hn])) ⟨0, by simp⟩
    exact hf (this (mem_univ 1)).symm
  have : Nonempty B := hBn.to_subtype
  have : CompactSpace B := isCompact_iff_compactSpace.mp hBc.isCompact
  obtain ⟨b, hb⟩ := exists_notMem_of_martinsAxiomSigmaCentred hMA h
    (fun x ↦ (Subtype.val : B → I) ⁻¹' (f ⁻¹' {x})) (fun x ↦ (hF x).preimage continuous_subtypeVal)
    (fun x ↦ by
      refine eq_empty_of_forall_notMem fun b hb ↦ ?_
      obtain ⟨V, hVs, hV, hbV⟩ := mem_interior.mp hb
      obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hV
      obtain ⟨J, hJW, hJo, hbJ, hJc⟩ :=
        locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance b.val W
          (hW.mem_nhds hbV)
      have hJB (t : I) (ht : t ∈ J) (htB : t ∈ B) : f t = x := hVs (a := ⟨t, htB⟩) (hJW ht)
      have hJx : J ⊆ f ⁻¹' {x} := by
        by_contra hn
        obtain ⟨t, ht, htx⟩ := not_subset.mp hn
        have := key J hJc.isPreconnected hJo (f t) (by
          rintro s ⟨hs, hst⟩
          rw [← show f s = f t from hst]
          exact hint fun hsB ↦ htx ((show f s = f t from hst).symm.trans (hJB s hs hsB)))
          ⟨t, ht, rfl⟩
        exact htx ((show f b.val = f t from this hbJ).symm.trans (hJB _ hbJ b.prop))
      exact b.prop (mem_iUnion.mpr ⟨x, interior_maximal hJx hJo hbJ⟩))
  exact hb _ rfl

end HasCofiniteTopology

namespace CofiniteOrdinals

/-- The set of countable ordinals is uncountable. -/
theorem omega_one_uncountable : Uncountable OmegaOne := by
  rw [← aleph0_lt_mk_iff]
  change _ < #(Ordinal.omega 1 : Ordinal.{0}).ToType
  rw [Cardinal.mk_toType, Ordinal.card_omega]
  exact aleph0_lt_aleph_one

/-- The cofinite space of countable ordinals has cardinality `ℵ₁`. -/
theorem omega_one_cardinality : #(_root_.CofiniteTopology OmegaOne) = ℵ₁ :=
  (mk_congr _root_.CofiniteTopology.of.symm).trans <| by
    change #(Ordinal.omega 1 : Ordinal.{0}).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- The set `ω₂` is uncountable. -/
theorem aleph_two_uncountable : Uncountable (InitialOrdinal (aleph 2)) := by
  rw [← aleph0_lt_mk_iff, InitialOrdinal.cardinality, ← aleph_zero]
  exact aleph_lt_aleph.mpr two_pos

private theorem mk_eq : #(_root_.CofiniteTopology (InitialOrdinal (aleph 2))) =
    #(InitialOrdinal (aleph 2)) := mk_congr _root_.CofiniteTopology.of.symm

/-- The cardinality of the cofinite space differs from `ℵ₁`. -/
theorem aleph_two_ne_aleph_one : #(_root_.CofiniteTopology (InitialOrdinal (aleph 2))) ≠ ℵ₁ :=
  mk_eq ▸ InitialOrdinal.aleph_two_ne_aleph_one

/-- The cardinality of the cofinite space is at most `2 ^ 𝔠`. -/
theorem aleph_two_le_power : #(_root_.CofiniteTopology (InitialOrdinal (aleph 2))) ≤ 2 ^ 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_le_power

/-- The cardinality is less than the continuum if `ℵ₂ < 𝔠`. -/
theorem aleph_two_lt (h : (aleph 2 : Cardinal.{0}) < 𝔠) :
    #(_root_.CofiniteTopology (InitialOrdinal (aleph 2))) < 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_lt h

/-- The cardinality is not less than the continuum if `𝔠 ≤ ℵ₂`. -/
theorem aleph_two_not_lt (h : ¬ (aleph 2 : Cardinal.{0}) < 𝔠) :
    ¬ #(_root_.CofiniteTopology (InitialOrdinal (aleph 2))) < 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_not_lt h

/-- The cardinality exceeds the continuum under the continuum hypothesis. -/
theorem aleph_two_not_le_of_ch (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    ¬ #(_root_.CofiniteTopology (InitialOrdinal (aleph 2))) ≤ 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_not_le_of_ch h

/-- The cardinality is at most the continuum if the continuum hypothesis fails. -/
theorem aleph_two_le_of_not_ch (h : ¬ (𝔠 : Cardinal.{0}) = ℵ₁) :
    #(_root_.CofiniteTopology (InitialOrdinal (aleph 2))) ≤ 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_le_of_not_ch h

/-- The cardinality is `2 ^ 𝔠` under the generalized continuum hypothesis. -/
theorem aleph_two_not_lt_of_gch (h : Cardinals.GCH.{u}) :
    ¬ #(_root_.CofiniteTopology (InitialOrdinal (aleph 2))) < 2 ^ 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_not_lt_of_gch h

/-- The cardinality is less than `2 ^ 𝔠` if `ℵ_ω ≤ 2 ^ 𝔠`. -/
theorem aleph_two_lt_power (h : aleph.{0} Ordinal.omega0 ≤ 2 ^ 𝔠) :
    #(_root_.CofiniteTopology (InitialOrdinal (aleph 2))) < 2 ^ 𝔠 :=
  mk_eq ▸ InitialOrdinal.aleph_two_lt_power h

end CofiniteOrdinals

end TopologyByExample
