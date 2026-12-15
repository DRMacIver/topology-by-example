/-
Copyright (c) 2026 David R. MacIver and contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Deklan Webster, Lucas Wiman
-/
module

public import Mathlib.MeasureTheory.Constructions.Polish.Basic
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Filter.Ultrafilter.Cardinality
import Mathlib.Tactic
import Mathlib.Topology.Baire.BaireMeasurable
import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.MetricSpace.Gluing
import Mathlib.Topology.Separation.Connected
import Mathlib.Topology.UrysohnsLemma
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.CoveringBridges
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.DefinitionBridges
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.NamedABC
public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.OpenProblems.FrontierMined.Polish
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Spaces.BiconnectedGroups.Submetrizable
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.DiscreteSupportExtension
import TopologyByExample.Spaces.DoubleUltrafilter
public import TopologyByExample.Spaces.FiniteSupportCocountable
public import TopologyByExample.Spaces.FiniteSupportFilters
public import TopologyByExample.Spaces.ForkPower
import TopologyByExample.Spaces.KnasterKuratowskiFan
public import TopologyByExample.Spaces.NovakSquare
public import TopologyByExample.Spaces.RigidCubeQuotient.Properties
import TopologyByExample.Spaces.RigidTreeAttachment
public import TopologyByExample.Spaces.RudinTree
import TopologyByExample.Spaces.TwoLimitSequence
import TopologyByExample.Theorems.AntiSequential
import TopologyByExample.Theorems.AnticompactCoherent
import TopologyByExample.Theorems.ChartCardinality
public import TopologyByExample.Theorems.ClopenTransversalSeedPorts
import TopologyByExample.Theorems.CompactBiconnectedAndIndiscreteTransfers
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CountableChainCondition
import TopologyByExample.Theorems.CountableComplementMetacompact
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.BoolValued
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.Metacompact
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.NotLindelof
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.NotRealcompact
import TopologyByExample.Theorems.CuratedPruningPass1
import TopologyByExample.Theorems.CuratedPruningPass2
import TopologyByExample.Theorems.DispersionPoint
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.DomainTheoryLandmarks
import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.ExtensionDispersion
import TopologyByExample.Theorems.FactorTransfers
import TopologyByExample.Theorems.FixedPointProperty
import TopologyByExample.Theorems.HomeomorphismGroupOperators
public import TopologyByExample.Theorems.HurewiczSquare.Main
import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.OnePointCompactlyGenerated
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesCore
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.RigidEnvelopeProperties
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.SizeThreeGapResolutions
import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SubmetrizableRadial
public import TopologyByExample.Theorems.TailCompactness
public import TopologyByExample.Theorems.UltraconnectedFixedPoints
import TopologyByExample.Theorems.WeakConvergence

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart07`

Consolidated from 23 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: SplitExtensions.lean
section _Consolidated_001

/-!
# Homogeneous and rigid extensions of a space with a doubled point

Use functions on X × ℕ taking each value in X countably infinitely often.
Permutations of the coordinates act transitively. Changing a single coordinate
embeds X, so the orbit retains obstructions to separation. The box topology
ensures that if convergent sequences in X are eventually constant, the same
holds in the orbit. Indeed in each coordinate one can exclude all the finitely
many values of the sequence different from that of the limit.

For the rigid examples use a tree attachment instead. We show that the
rigid envelope of the doubled ultrafilter space is totally disconnected.
Adding a single point whose only neighbourhood is the whole space produces
a rigid space with a dispersion point and a copy of βℕ. The two compact
sheets still have noncompact intersection. Applying the same one-point
operation to a rigid tree attachment to Cantor space gives examples of
cardinality continuum.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.OpenProblems.Solutions.SplitExtensions

open FrontierMined

noncomputable section

variable {X : Type}

private structure B (X : Type) where
  f : X × ℕ → X
  small : ∀ x, {i | f i = x}.Countable
  large : ∀ x, {i | f i = x}.Infinite

private theorem ext {p q : B X} (h : ∀ i, p.f i = q.f i) : p = q := by
  cases p
  cases q
  cases funext h
  rfl

private def initial (X : Type) : B X where
  f := Prod.fst
  small x := by
    refine Set.Countable.mono ?_ (countable_range fun n : ℕ ↦ (x, n))
    rintro ⟨y, n⟩ (rfl : y = x)
    exact ⟨n, rfl⟩
  large x := infinite_of_injective_forall_mem (f := fun n : ℕ ↦ (x, n))
    (fun _ _ e ↦ congrArg Prod.snd e) (fun _ ↦ rfl)

open Classical in
private def change (p : B X) (i : X × ℕ) (x : X) : B X where
  f j := if j = i then x else p.f j
  small y := ((p.small y).insert i).mono fun j hj ↦ by
    by_cases e : j = i
    · exact .inl e
    exact .inr (by simpa [e] using hj)
  large y := ((p.large y).sdiff (finite_singleton i)).mono fun j hj ↦ by
    simpa [show j ≠ i from hj.2] using hj.1

@[simp] private theorem at_change (p : B X) (i : X × ℕ) (x : X) :
    (change p i x).f i = x := by simp [change]

private def perm (e : Equiv.Perm (X × ℕ)) (p : B X) : B X where
  f i := p.f (e i)
  small x := (p.small x).preimage e.injective
  large x := (p.large x).preimage (fun _ _ ↦ e.surjective _)

variable [TopologicalSpace X]

private def box (U : X × ℕ → Set X) : Set (B X) := {p | ∀ i, p.f i ∈ U i}

private instance : TopologicalSpace (B X) where
  IsOpen S := ∀ p ∈ S, ∃ U, (∀ i, IsOpen (U i)) ∧ p ∈ box U ∧ box U ⊆ S
  isOpen_univ p _ := ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, fun _ ↦ trivial, subset_univ _⟩
  isOpen_inter _ _ h k p hp := by
    obtain ⟨U, hu, hpu, hU⟩ := h p hp.1
    obtain ⟨V, hv, hpv, hV⟩ := k p hp.2
    exact ⟨fun i ↦ U i ∩ V i, fun i ↦ (hu i).inter (hv i), fun i ↦ ⟨hpu i, hpv i⟩,
      fun _ hx ↦ ⟨hU fun i ↦ (hx i).1, hV fun i ↦ (hx i).2⟩⟩
  isOpen_sUnion _ h p hp := by
    obtain ⟨S, hs, hp⟩ := hp
    obtain ⟨U, hu, hpu, hU⟩ := h S hs p hp
    exact ⟨U, hu, hpu, hU.trans (subset_sUnion_of_mem hs)⟩

private theorem open_box {U : X × ℕ → Set X} (h : ∀ i, IsOpen (U i)) : IsOpen (box U) :=
  fun _ hp ↦ ⟨U, h, hp, Subset.rfl⟩

private theorem perm_cont (e : Equiv.Perm (X × ℕ)) : Continuous (perm e) := by
  apply continuous_def.mpr
  intro S h p hp
  obtain ⟨U, hu, hpu, hU⟩ := h _ hp
  refine ⟨U ∘ e.symm, fun i ↦ hu _, fun i ↦ ?_, fun q hq ↦ hU fun i ↦ ?_⟩
  · simpa [perm] using hpu (e.symm i)
  · simpa [perm] using hq (e i)

private instance : HomogeneousSpace (B X) where
  out p q := by
    have h (x : X) : Nonempty ({i // q.f i = x} ≃ {i // p.f i = x}) := by
      have := (p.small x).to_subtype
      have := (q.small x).to_subtype
      have := (p.large x).to_subtype
      have := (q.large x).to_subtype
      exact nonempty_equiv_of_countable
    let e := Equiv.ofFiberEquiv fun x ↦ (h x).some
    exact ⟨⟨⟨perm e, perm e.symm, fun a ↦ ext fun i ↦ by simp [perm],
      fun a ↦ ext fun i ↦ by simp [perm]⟩, perm_cont e, perm_cont e.symm⟩,
      ext (Equiv.ofFiberEquiv_map _ )⟩

private theorem ev (i : X × ℕ) : Continuous (fun p : B X ↦ p.f i) := by
  classical
  apply continuous_def.mpr
  intro U hu p hp
  refine ⟨fun j ↦ if j = i then U else univ, fun j ↦ ?_, fun j ↦ ?_, fun q hq ↦ ?_⟩
  · dsimp only
    split
    · exact hu
    exact isOpen_univ
  · dsimp only
    split
    · subst j; exact hp
    trivial
  simpa using hq i

private theorem axis (p : B X) (i : X × ℕ) : IsEmbedding (change p i) := by
  classical
  have hc : Continuous (change p i) := by
    apply continuous_def.mpr
    intro U hu
    apply isOpen_iff_forall_mem_open.mpr
    intro x hx
    obtain ⟨V, hv, hxv, hs⟩ := hu _ hx
    refine ⟨V i, fun y hy ↦ hs fun j ↦ ?_, hv i, by simpa using hxv i⟩
    by_cases e : j = i
    · simpa [e] using hy
    simpa [change, e] using hxv j
  exact .of_comp hc (ev i) (by simp only [Function.comp_def, at_change]; exact .id)

private instance [T1Space X] : T1Space (B X) where
  t1 p := by
    have he : {p} = ⋂ i, {q : B X | q.f i = p.f i} := by
      ext q
      exact ⟨fun h ↦ mem_iInter.mpr fun i ↦ congrArg (fun r : B X ↦ r.f i) h,
        fun h ↦ ext (mem_iInter.mp h)⟩
    rw [he]
    exact isClosed_iInter fun i ↦ (isClosed_singleton (x := p.f i)).preimage (ev i)

private instance [TotallyDisconnectedSpace X] : TotallyDisconnectedSpace (B X) where
  isTotallyDisconnected_univ _ _ hs _ hp _ hq := ext fun i ↦
    (hs.image _ (ev i).continuousOn).subsingleton (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)

private instance [T1Space X] [SequentiallyDiscreteSpace X] :
    SequentiallyDiscreteSpace (B X) where
  eventually_eq_of_tendsto u p h := by
    let A (i : X × ℕ) := (range fun n ↦ (u n).f i) \ {p.f i}
    have hf (i) : (A i).Finite := by
      obtain ⟨N, hN⟩ := eventually_atTop.1
        (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ (((ev i).tendsto p).comp h))
      apply ((finite_lt_nat N).image fun n ↦ (u n).f i).subset
      rintro _ ⟨⟨k, rfl⟩, hk⟩
      exact ⟨k, lt_of_not_ge fun e ↦ hk (hN k e), rfl⟩
    have ho := open_box (fun i ↦ (hf i).isClosed.isOpen_compl)
    filter_upwards [h.eventually (ho.mem_nhds (show p ∈ _ from fun i hi ↦ hi.2 rfl))]
      with n hn
    exact ext fun i ↦ by_contra fun e ↦ hn i ⟨mem_range_self n, e⟩

private abbrev D := DoubleUltrafilter.Space
private abbrev T := TwoLimitSequence

private instance : TotallyDisconnectedSpace D where
  isTotallyDisconnected_univ := by
    intro s _ hs
    have hp := (hs.image WithOrigins.proj WithOrigins.continuous_proj.continuousOn).subsingleton
    intro a ha b hb
    have hfin : s.Finite := by
      refine (finite_range (fun i : Bool ↦ WithOrigins.mk (p := DoubleUltrafilter.point)
        (WithOrigins.proj a) i)).subset ?_
      intro z hz
      obtain ⟨x, i, rfl⟩ := WithOrigins.exists_mk z
      have he := hp (mem_image_of_mem _ ha) (mem_image_of_mem _ hz)
      exact ⟨i, by rw [he, WithOrigins.proj_mk]⟩
    exact (hs.isDiscrete_iff_subsingleton.mp hfin.isDiscrete) ha hb

private instance : SequentiallyDiscreteSpace D := DoubleUltrafilter.sequentiallyDiscreteSpace

private instance : UniqueSequentialLimitsSpace (B D) :=
  uniqueSequentialLimitsSpace_of_sequentiallyDiscreteSpace

private theorem saturated (S : Set (B D)) : IsSaturated S := by
  refine Subset.antisymm ?_ (subset_saturation S)
  intro x hx
  by_contra hn
  exact (hx {x}ᶜ ⟨isOpen_compl_singleton, fun y hy he ↦ hn ((mem_singleton_iff.mp he) ▸ hy)⟩)
    (mem_singleton _)

private theorem incoherent : ¬CoherentSpace (B D) := by
  intro h
  apply DoubleUltrafilter.not_coherentSpace
  refine ⟨fun K L hk _ hl _ ↦ ?_⟩
  have he := axis (initial D) (WithOrigins.chart false DoubleUltrafilter.point, 0)
  rw [he.isCompact_iff, Set.image_inter he.injective]
  exact h.isCompact_inter _ _ (hk.image he.continuous) (saturated _)
    (hl.image he.continuous) (saturated _)

private theorem not_kc : ¬KCSpace (B D) := fun _ ↦ incoherent coherentSpace_of_kcSpace

private theorem not_hausdorff : ¬T2Space (B D) := fun _ ↦ not_kc kcSpace_of_t2Space

private theorem not_unique : ¬UniqueSequentialLimitsSpace (B T) := by
  intro h
  let i : T × ℕ := (TwoLimitSequence.lim false, 0)
  have he := axis (initial T) i
  have ht (b) := (he.continuous.tendsto _).comp (TwoLimitSequence.tendsto_nat b)
  have e := he.injective (h.eq_of_tendsto (ht false) (ht true))
  cases e

private instance : ContainsBetaNat (B D) := by
  obtain ⟨f, hf⟩ := DoubleUltrafilter.containsBetaNat
  exact ⟨_, (axis (initial D) (WithOrigins.chart false DoubleUltrafilter.point, 0)).comp hf⟩

open TwoLimitSequence in
private theorem not_semi : ¬SemiregularSpace (B T) := by
  classical
  intro h
  let i : T × ℕ := (lim false, 0)
  let p := initial T
  let q := change p i (lim true)
  have hp : p.f i = lim false := rfl
  have hq : q.f i = lim true := at_change _ _ _
  have hn : p ≠ q := fun e ↦ by
    have := hp.symm.trans ((congrArg (fun z : B T ↦ z.f i) e).trans hq)
    cases this
  obtain ⟨S, hs, hps, hS⟩ := h.isTopologicalBasis.mem_nhds_iff.mp
    (isOpen_compl_singleton.mem_nhds (show p ∈ {q}ᶜ from hn))
  obtain ⟨U, hu, hpu, hU⟩ := h.isTopologicalBasis.isOpen hs p hps
  let V (j : T × ℕ) := if j = i then insert (lim true) (U i) else U j
  have hv (j) : IsOpen (V j) := by
    unfold V
    split
    · apply isOpen_iff.mpr
      intro b hb
      rcases hb with he | he
      · exact ((isOpen_iff.mp (hu i)) false (hp ▸ hpu i)).mono fun _ hn ↦ .inr hn
      exact ((isOpen_iff.mp (hu i)) b he).mono fun _ hn ↦ .inr hn
    exact hu j
  have hqv : q ∈ box V := by
    intro j
    by_cases e : j = i
    · simp [e, V, hq]
    simpa [q, change, V, e] using hpu j
  suffices hqs : q ∈ S from hS hqs rfl
  rw [← show interior (closure S) = S from hs]
  apply mem_interior_iff_mem_nhds.mpr
  apply mem_of_superset ((open_box hv).mem_nhds hqv)
  intro z hz
  apply mem_closure_iff.mpr
  intro W hw hzw
  obtain ⟨R, hr, hzr, hR⟩ := hw z hzw
  have hvz : z.f i ∈ insert (lim true) (U i) := by simpa [V] using hz i
  by_cases hz' : z.f i = lim true
  · obtain ⟨x, hx, hy⟩ := nonempty_inter
      ((hu i).mem_nhds (hp ▸ hpu i)) ((hr i).mem_nhds (hz' ▸ hzr i))
    refine ⟨change z i x, hR fun j ↦ ?_, hU fun j ↦ ?_⟩
    · by_cases e : j = i
      · simpa [e] using hy
      simpa [change, e] using hzr j
    by_cases e : j = i
    · simpa [e] using hx
    simpa [change, V, e] using hz j
  exact ⟨z, hzw, hU fun j ↦ by
    by_cases e : j = i
    · subst j
      exact hvz.resolve_left hz'
    simpa [V, e] using hz j⟩

end

public section

/-- TBE-OP-8751. Homogeneous, sequentially discrete, not anticompact. -/
theorem op8751 : Curated100Frontier8751 :=
  ⟨B D, inferInstance, inferInstance, inferInstance,
    fun _ ↦ not_kc kcSpace_of_anticompactSpace_of_t1Space⟩

/-- TBE-OP-8774. Homogeneous, sequentially discrete, not coherent. -/
theorem op8774 : Curated100Frontier8774 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8777. Homogeneous, totally disconnected, not completely regular. -/
theorem op8777 : Curated100Frontier8777 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_hausdorff inferInstance⟩

/-- TBE-OP-8880. Homogeneous, totally disconnected, not KC. -/
theorem op8880 : Curated100Frontier8880 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-8917. Homogeneous, sequentially discrete, not KC. -/
theorem op8917 : Curated100Frontier8917 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-9036. Homogeneous, unique sequential limits, not KC. -/
theorem op9036 : Curated100Frontier9036 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-9067. Homogeneous, totally disconnected, not regular. -/
theorem op9067 : Curated100Frontier9067 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_hausdorff inferInstance⟩

/-- TBE-OP-9155. Homogeneous, totally disconnected, not Hausdorff. -/
theorem op9155 : Curated100Frontier9155 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, not_hausdorff⟩

/-- TBE-OP-9354. Homogeneous, totally disconnected, not functionally Hausdorff. -/
theorem op9354 : Curated100Frontier9354 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_hausdorff inferInstance⟩

/-- TBE-OP-9416. Homogeneous, totally disconnected, not Urysohn. -/
theorem op9416 : Curated100Frontier9416 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_hausdorff inferInstance⟩

/-- TBE-OP-9417. Homogeneous, sequentially discrete, not KC square. -/
theorem op9417 : Curated100Frontier9417 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_kc kcSpace_of_kcSquare⟩

/-- TBE-OP-9528. Homogeneous, totally disconnected, with a sequence having two limits. -/
theorem op9528 : Curated100Frontier9528 :=
  ⟨B T, inferInstance, inferInstance, inferInstance, not_unique⟩

/-- TBE-OP-9535. Homogeneous, totally disconnected, not coherent. -/
theorem op9535 : Curated100Frontier9535 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9753. Homogeneous, totally disconnected, not totally separated. -/
theorem op9753 : Curated100Frontier9753 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, fun _ ↦ not_hausdorff inferInstance⟩

/-- TBE-OP-10303. A homogeneous sequentially discrete space containing βℕ. -/
theorem op10303 : Curated100Frontier10303 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10336. Homogeneous, totally disconnected, not semiregular. -/
theorem op10336 : Curated100Frontier10336 :=
  ⟨B T, inferInstance, inferInstance, inferInstance, not_semi⟩

/-- TBE-OP-10497. Homogeneous, unique sequential limits, not coherent. -/
theorem op10497 : Curated100Frontier10497 :=
  ⟨B D, inferInstance, inferInstance, inferInstance, incoherent⟩

end

/-! ## Rigid extensions -/

namespace Rigid

open Cardinal hiding univ
open Spaces Spaces.RigidEnvelope Spaces.RigidEnvelope.Space

private instance : Fact (#D ≤ 2 ^ 𝔠) := by
  let g : Ultrafilter ℕ × Bool → D := fun x ↦ WithOrigins.mk x.1 x.2
  have hg : Function.Surjective g := by
    intro x
    obtain ⟨p, b, hp⟩ := WithOrigins.exists_mk x
    exact ⟨(p, b), hp⟩
  constructor
  refine (mk_le_of_surjective hg).trans ?_
  rw [mk_prod, lift_id, lift_id, mk_ultrafilter_of_infinite, mk_nat, two_power_aleph0, mk_bool]
  have h := aleph0_le_continuum.trans (cantor 𝔠).le
  exact (Cardinal.mul_eq_left h ((by simp : (2 : Cardinal) ≤ ℵ₀).trans h) (by simp)).le

private abbrev E := Space D

private theorem clopen (x : Tree) (hx : 0 < (Branch.val k x).length) :
    IsClopen ((node : Tree → E) '' Branch.basic k x ∅) := by
  have hc := Branch.basic_clopen k x ∅ (Branch.empty_lt k x)
  refine ⟨isOpen_compl_iff.mp ?_, treeEmbedding.isOpenMap _ hc.isOpen⟩
  constructor
  · have he : (base : D → E) ⁻¹' (node '' Branch.basic k x ∅)ᶜ = univ := by
      ext
      simp
    rw [he]
    exact isOpen_univ
  refine ⟨?_, fun z _ ↦ ?_⟩
  · rw [preimage_compl, preimage_image_eq _ treeEmbedding.injective]
    exact hc.isClosed.isOpen_compl
  · have he (r : ℝ) (hr : node (mark z r) ∉ ((node : Tree → E) '' Branch.basic k x ∅)ᶜ) :
        x = mark z r := by
      have hs := Branch.basic_suffix k (treeEmbedding.injective.mem_set_image.mp (not_not.mp hr))
      have hl : (Branch.val k x).length ≤ 1 := hs.length_le
      exact hs.eq_of_length (show (Branch.val k x).length = 1 from by omega)
    apply Set.Subsingleton.countable
    intro r hr s hs
    exact (mark_inj ((he r hr).symm.trans (he s hs))).2

private instance : TotallyDisconnectedSpace E where
  isTotallyDisconnected_univ S _ hs := by
    by_cases h : ∃ x : Tree, node x ∈ S ∧ 0 < (Branch.val k x).length
    · obtain ⟨x, hx, hpos⟩ := h
      have hi := hs.subset_isClopen (clopen x hpos)
        ⟨_, hx, mem_image_of_mem node (Branch.mem_basic k x ∅)⟩
      exact (treeEmbedding.isEmbedding.isTotallyDisconnected_range.mpr inferInstance) _
        (hi.trans (image_subset_range _ _)) hs
    let root : E := node (Branch.pt k [])
    have he (x : Tree) (hx : node x ∈ S) : node x = root := by
      have hn : (Branch.val k x).length = 0 :=
        Nat.eq_zero_of_not_pos fun hpos ↦ h ⟨x, hx, hpos⟩
      exact congrArg node (List.length_eq_zero_iff.mp hn)
    by_cases hr : root ∈ S
    · have ho := (treeEmbedding (Z := D)).isOpen_range
      have ht : S ⊆ range node ∪ {root}ᶜ := by
        intro y _
        by_cases hy : y = root
        · exact .inl (hy.symm ▸ mem_range_self _)
        exact .inr hy
      intro x hx y hy
      have hh (z : E) (hz : z ∈ S) : z = root := by
        by_contra hz'
        obtain ⟨w, hw, ⟨t, rfl⟩, hw'⟩ := hs _ _ ho isClosed_singleton.isOpen_compl ht
          ⟨root, hr, mem_range_self _⟩ ⟨z, hz, hz'⟩
        exact hw' (he t hw)
      exact (hh x hx).trans (hh y hy).symm
    refine (baseEmbedding.isEmbedding.isTotallyDisconnected_range.mpr inferInstance) _ ?_ hs
    rintro (z | x) hx
    · exact mem_range_self _
    exact (hr (he x hx ▸ hx)).elim

private abbrev Y := OpenExtension E

private instance : RigidSpace Y := HomeoGroups.openExtension_rigid_iff.mpr inferInstance

private instance : HasDispersionPoint Y := OpenExtension.hasDispersionPoint_iff.mpr inferInstance

private instance : ContainsBetaNat Y := by
  obtain ⟨g, hg⟩ := DoubleUltrafilter.containsBetaNat.out
  exact ⟨OpenExtension.some ∘ base ∘ g,
    OpenExtension.isEmbedding_some.comp (baseEmbedding.isEmbedding.comp hg)⟩

private theorem incoherent : ¬CoherentSpace Y :=
  fun h ↦ notCoherent DoubleUltrafilter.not_coherentSpace (OpenExtension.coherentSpace_iff.mp h)

private abbrev Cantor := ℕ → Bool
private abbrev W := RigidTreeAttachment.Space Cantor
private abbrev Z := OpenExtension W

private instance : RigidSpace Z := HomeoGroups.openExtension_rigid_iff.mpr inferInstance

private instance : HasDispersionPoint Z := OpenExtension.hasDispersionPoint_iff.mpr inferInstance

private theorem size : #Z = 𝔠 := by
  have h : #Cantor = 𝔠 := by simp [Cantor, two_power_aleph0]
  let g := Sum.elim (RigidTreeAttachment.Space.base : Cantor → W) RigidTreeAttachment.Space.tree
  have hg : Function.Surjective g := by
    rintro (c | t)
    · exact ⟨.inl c, rfl⟩
    · exact ⟨.inr t, rfl⟩
  have hk : #W = 𝔠 := by
    refine le_antisymm ((mk_le_of_surjective hg).trans ?_)
      (h.ge.trans (mk_le_of_injective RigidTreeAttachment.base_closedEmbedding.injective))
    rw [mk_sum, lift_id, lift_id, h]
    exact (add_le_add le_rfl mk_le_aleph0).trans_eq continuum_add_aleph0
  change #(Option W) = _
  rw [mk_option, hk, add_one_eq aleph0_le_continuum]

public section

/-- TBE-OP-7126. A rigid space containing βℕ and having a dispersion point. -/
theorem op7126 : Curated100Frontier7126 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-7828. A rigid biconnected space containing βℕ. -/
theorem op7828 : Curated100Frontier7828 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-7952. A rigid space containing βℕ and having the fixed-point property. -/
theorem op7952 : Curated100Frontier7952 :=
  ⟨Y, inferInstance, inferInstance, OpenExtension.fixedPointProperty, inferInstance⟩

/-- TBE-OP-8129. A rigid space with a dispersion point failing coherence. -/
theorem op8129 : Curated100Frontier8129 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-8173. A rigid biconnected space failing coherence. -/
theorem op8173 : Curated100Frontier8173 :=
  ⟨Y, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9117. A rigid space of cardinality continuum with a dispersion point. -/
theorem op9117 : Curated100Frontier9117 :=
  ⟨Z, inferInstance, size, inferInstance, inferInstance⟩

/-- TBE-OP-9676. A rigid biconnected space of cardinality continuum. -/
theorem op9676 : Curated100Frontier9676 :=
  ⟨Z, inferInstance, inferInstance, size, inferInstance⟩

end

end Rigid

end TopologyByExample.OpenProblems.Solutions.SplitExtensions

end _Consolidated_001

-- Source: SplitFan.lean
section _Consolidated_002

/-!
# A sequentially discrete space with a dispersion point and the fixed point property

Place a copy of the split ultrafilter space at each point of the product of
the rationals and Baire space. Allow countably many other copies to be
deleted from each ordinary product neighbourhood. Finally add a point whose
neighbourhoods contain all but countably many copies.

Every neighbourhood of the new point is dense. A continuous map moving
this point has finite image, since the ordinary points admit a continuous
finite-to-one projection to a Hausdorff space. The same projection gives
total disconnectedness away from the new point. The rational coordinate
makes the whole space meagre, while each copy retains its compact subsets
with noncompact intersection.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Solutions.SplitFan

open FrontierMined

private abbrev B := DoubleUltrafilter.Space
private abbrev P := ℕ → ℕ
private abbrev L := ℚ × P
private abbrev Row := L × B

private inductive X
  | old (z : Row)
  | tip

open X

private instance : TopologicalSpace X where
  IsOpen U :=
    (∀ z, old z ∈ U → ∃ W : Set Row, IsOpen W ∧ z ∈ W ∧
      ∃ E : Set L, E.Countable ∧ z.1 ∉ E ∧ ∀ y ∈ W, y.1 ∉ E → old y ∈ U) ∧
    (tip ∈ U → ∃ E : Set L, E.Countable ∧ ∀ y : Row, y.1 ∉ E → old y ∈ U)
  isOpen_univ := ⟨fun _ _ ↦ ⟨_, isOpen_univ, trivial, _, countable_empty, id,
    fun _ _ _ ↦ trivial⟩, fun _ ↦ ⟨_, countable_empty, fun _ _ ↦ trivial⟩⟩
  isOpen_inter U V hu hv := by
    constructor
    · intro z hz
      obtain ⟨W, hw, hzW, E, he, hze, hE⟩ := hu.1 z hz.1
      obtain ⟨A, ha, hzA, F, hf, hzf, hF⟩ := hv.1 z hz.2
      exact ⟨_, hw.inter ha, ⟨hzW, hzA⟩, _, he.union hf, fun h ↦ h.elim hze hzf,
        fun y h k ↦ ⟨hE y h.1 (fun e ↦ k (.inl e)), hF y h.2 (fun e ↦ k (.inr e))⟩⟩
    · intro h
      obtain ⟨E, he, hE⟩ := hu.2 h.1
      obtain ⟨F, hf, hF⟩ := hv.2 h.2
      exact ⟨_, he.union hf, fun y k ↦ ⟨hE y (fun e ↦ k (.inl e)), hF y (fun e ↦ k (.inr e))⟩⟩
  isOpen_sUnion A ha := by
    constructor
    · rintro z ⟨U, hu, hz⟩
      obtain ⟨W, hw, hzW, E, he, hze, hE⟩ := (ha U hu).1 z hz
      exact ⟨_, hw, hzW, _, he, hze, fun y h k ↦ mem_sUnion.mpr ⟨_, hu, hE y h k⟩⟩
    · rintro ⟨U, hu, hz⟩
      obtain ⟨E, he, hE⟩ := (ha U hu).2 hz
      exact ⟨_, he, fun y k ↦ mem_sUnion.mpr ⟨_, hu, hE y k⟩⟩

private theorem old_open {W : Set Row} (hw : IsOpen W) : IsOpen (old '' W) := by
  constructor
  · rintro z ⟨y, h, he⟩
    cases he
    exact ⟨_, hw, h, _, countable_empty, id, fun _ k _ ↦ mem_image_of_mem old k⟩
  · rintro ⟨y, _, h⟩
    cases h

private theorem old_closed {W : Set Row} (hw : IsClosed W) {l : L}
    (hl : ∀ z ∈ W, z.1 = l) : IsClosed (old '' W) := by
  apply isOpen_compl_iff.mp
  constructor
  · intro z hz
    refine ⟨_, hw.isOpen_compl, fun h ↦ hz (mem_image_of_mem _ h), _, countable_empty,
      id, ?_⟩
    rintro y h _ ⟨w, hw, he⟩
    cases he
    exact h hw
  · refine fun _ ↦ ⟨_, countable_singleton l, ?_⟩
    rintro y h ⟨w, hw, he⟩
    cases he
    exact h (hl _ hw)

private instance : T1Space X where
  t1 x := by
    cases x with
    | old z =>
      rw [← image_singleton]
      exact old_closed isClosed_singleton (l := z.1) (by rintro y rfl; rfl)
    | tip =>
      apply isOpen_compl_iff.mp
      convert old_open (isOpen_univ (X := Row)) using 1
      ext x
      cases x <;> simp

private noncomputable def forget : X → Row
  | old z => z
  | tip => (0, WithOrigins.mk DoubleUltrafilter.point true)

private theorem cont_forget (z : Row) : ContinuousAt forget (old z) := by
  intro V hv
  change (forget ⁻¹' V) ∈ 𝓝 (old z)
  obtain ⟨W, hw, ho, hz⟩ := mem_nhds_iff.mp hv
  exact mem_of_superset ((old_open ho).mem_nhds (mem_image_of_mem old (show z ∈ W from hz)))
    (by rintro _ ⟨y, h, rfl⟩; exact hw h)

private theorem labels_size : #P = 𝔠 := by
  rw [show #P = #(ℕ → ℕ) from rfl, mk_arrow, lift_id, mk_nat, aleph0_power_aleph0]

private theorem open_labels {U : Set P} (ho : IsOpen U) {p : P} (hp : p ∈ U) :
    𝔠 ≤ #U := by
  classical
  obtain ⟨s, u, hu, hs⟩ := isOpen_pi_iff.mp ho p hp
  obtain ⟨m, hm⟩ := s.finite_toSet.bddAbove
  let f (q : P) (i : ℕ) := if i ≤ m then p i else q (i - (m+1))
  have hf (q : P) : f q ∈ U := by
    apply hs
    intro i hi
    simpa [f, hm hi] using (hu i hi).2
  have hi : Injective (fun q ↦ (⟨f q, hf q⟩ : U)) := by
    intro q r h
    funext i
    have he : f q (i + (m+1)) = f r (i + (m+1)) := congrFun (congrArg Subtype.val h) _
    simpa [f, show ¬i + (m+1) ≤ m by omega] using he
  exact labels_size ▸ mk_le_of_injective hi

private theorem fresh {W : Set Row} (hw : IsOpen W) (hn : W.Nonempty)
    {E : Set L} (he : E.Countable) (q : ℚ) : ∃ z ∈ W, z.1 ∉ E ∧ z.1.1 ≠ q := by
  obtain ⟨⟨⟨a, p⟩, b⟩, h⟩ := hn
  have hc : Continuous (fun r : ℚ ↦ ((r, p), b)) :=
    (continuous_id.prodMk continuous_const).prodMk continuous_const
  obtain ⟨r, hr, hrq⟩ := (dense_compl_singleton q).inter_open_nonempty _
    (hw.preimage hc) ⟨a, h⟩
  have hd : Continuous (fun t : P ↦ ((r, t), b)) :=
    (continuous_const.prodMk continuous_id).prodMk continuous_const
  by_contra! h
  have hsub : (fun t : P ↦ ((r, t), b)) ⁻¹' W ⊆ Prod.snd '' E := by
    intro t ht
    exact ⟨(r, t), by_contra fun he ↦ hrq (h _ ht he), rfl⟩
  have := (he.image Prod.snd).mono hsub
  exact aleph0_lt_continuum.not_ge ((open_labels (hw.preimage hd) (p := p) hr).trans
    (mk_le_aleph0_iff.mpr this))

private theorem large {U : Set X} (hu : IsOpen U) (hn : U.Nonempty)
    {E : Set L} (he : E.Countable) (q : ℚ) :
    ∃ z : Row, old z ∈ U ∧ z.1 ∉ E ∧ z.1.1 ≠ q := by
  obtain ⟨x, hx⟩ := hn
  cases x with
  | old z =>
    obtain ⟨W, hw, hz, F, hf, _, hF⟩ := hu.1 z hx
    obtain ⟨y, hy, hyf, hyq⟩ := fresh hw ⟨_, hz⟩ (hf.union he) q
    exact ⟨_, hF y hy (fun h ↦ hyf (.inl h)), fun h ↦ hyf (.inr h), hyq⟩
  | tip =>
    obtain ⟨F, hf, hF⟩ := hu.2 hx
    obtain ⟨y, _, hyf, hyq⟩ := fresh isOpen_univ ⟨forget tip, trivial⟩ (hf.union he) q
    exact ⟨_, hF y (fun h ↦ hyf (.inl h)), fun h ↦ hyf (.inr h), hyq⟩

private theorem same {Y : Type} [TopologicalSpace Y] [T2Space Y]
    {f : X → Y} {x : X} (ht : ContinuousAt f tip) (hx : ContinuousAt f x) : f tip = f x := by
  by_contra h
  obtain ⟨U, V, hu, hv, htu, hxv, hd⟩ := t2_separation h
  obtain ⟨A, ha, hao, hat⟩ := mem_nhds_iff.mp (ht.preimage_mem_nhds (hu.mem_nhds htu))
  obtain ⟨D, hdv, hdo, hdx⟩ := mem_nhds_iff.mp (hx.preimage_mem_nhds (hv.mem_nhds hxv))
  obtain ⟨E, he, hE⟩ := hao.2 hat
  obtain ⟨z, hz, hze, _⟩ := large hdo ⟨_, hdx⟩ he 0
  exact disjoint_left.mp hd (ha (hE z hze)) (hdv hz)

private instance : StronglyConnectedSpace X where
  apply_eq_apply f x y :=
    (same f.continuous.continuousAt (x := x) f.continuous.continuousAt).symm.trans
      (same f.continuous.continuousAt (x := y) f.continuous.continuousAt)

private theorem meagre : IsMeagre (Set.univ : Set X) := by
  let U (q : ℚ) := old '' {z : Row | z.1.1 ≠ q}
  have hu (q) : IsOpen (U q) := old_open (isOpen_ne_fun continuous_fst.fst continuous_const)
  have hm (q) : IsNowhereDense (U q)ᶜ := by
    rw [IsNowhereDense, (hu q).isClosed_compl.closure_eq, interior_eq_empty_iff_dense_compl,
      compl_compl]
    refine dense_iff_inter_open.mpr fun V hv hn ↦ ?_
    obtain ⟨z, hz, _, hq⟩ := large hv hn countable_empty q
    exact ⟨_, hz, z, hq, rfl⟩
  refine (isMeagre_iUnion fun q ↦ (hm q).isMeagre).mono ?_
  rintro (z | _) _
  · exact mem_iUnion.mpr ⟨z.1.1, by rintro ⟨y, h, he⟩; cases he; exact h rfl⟩
  · exact mem_iUnion.mpr ⟨0, by rintro ⟨y, _, he⟩; cases he⟩

private noncomputable def project (x : X) : L × Ultrafilter ℕ :=
  ((forget x).1, WithOrigins.proj (forget x).2)

private theorem cont_project (x : X) (hx : x ≠ tip) : ContinuousAt project x := by
  cases x with
  | tip => contradiction
  | old z =>
    exact (cont_forget z).fst.prodMk
      (WithOrigins.continuous_proj.continuousAt.comp (cont_forget z).snd)

private theorem finite_fiber (a : L × Ultrafilter ℕ) : (insert tip (project ⁻¹' {a})).Finite := by
  let f (b : Bool) := old (a.1, WithOrigins.mk a.2 b)
  refine ((finite_range f).insert tip).subset ?_
  rintro x (h | h)
  · exact Or.inl h
  cases x with
  | tip => exact Or.inl rfl
  | old z =>
    obtain ⟨l, u⟩ := z
    obtain ⟨p, b, rfl⟩ := WithOrigins.exists_mk u
    change (l, p) = a at h
    subst a
    exact Or.inr ⟨b, rfl⟩

private theorem trivial_of_finite {S : Set X} (hc : IsPreconnected S) (hf : S.Finite) :
    S.Subsingleton :=
  not_nontrivial_iff.mp fun hn ↦ hc.infinite_of_nontrivial hn hf

private instance : HasDispersionPoint X where
  exists_point := by
    refine ⟨tip, fun S hs hc ↦ ?_⟩
    have hp : ContinuousOn project S :=
      fun x hx ↦ (cont_project x (hs hx)).continuousWithinAt
    have hd := TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
      (hc.image project hp)
    intro x hx y hy
    have hf : S.Finite := (finite_fiber (project x)).subset fun z hz ↦
      Or.inr (hd (mem_image_of_mem _ hz) (mem_image_of_mem _ hx))
    exact trivial_of_finite hc hf hx hy

private instance : FixedPointProperty X where
  out f hf := by
    by_cases h : f tip = tip
    · exact ⟨_, h⟩
    have hfin : (range f).Finite := by
      refine (finite_fiber (project (f tip))).subset ?_
      rintro _ ⟨x, rfl⟩
      by_cases hx : f x = tip
      · exact Or.inl hx
      exact Or.inr (same (f := project ∘ f) (x := x)
        ((cont_project _ h).comp hf.continuousAt)
        ((cont_project _ hx).comp hf.continuousAt)).symm
    exact ⟨f tip, trivial_of_finite (isPreconnected_range hf) hfin
      (mem_range_self _) (mem_range_self _)⟩

private def label : X → Option L
  | tip => none
  | old z => some z.1

private instance : SequentiallyDiscreteSpace X where
  eventually_eq_of_tendsto u x h := by
    let E := range (label ∘ u) \ {label x}
    let A := label ⁻¹' Eᶜ
    have he : (some ⁻¹' E).Countable :=
      ((countable_range _).mono sdiff_subset).preimage (Option.some_injective L)
    have ho : IsOpen A := by
      constructor
      · exact fun _ hz ↦ ⟨_, isOpen_univ, trivial, _, he, hz, fun _ _ k ↦ k⟩
      · exact fun _ ↦ ⟨_, he, fun _ k ↦ k⟩
    have hu : ∀ᶠ n in atTop, label (u n) = label x := by
      filter_upwards [h (ho.mem_nhds (show x ∈ A from fun hh ↦ hh.2 rfl))] with n hn
      exact by_contra fun hc ↦ hn ⟨⟨n, rfl⟩, hc⟩
    cases x with
    | tip =>
      filter_upwards [hu] with n hn
      cases hu : u n <;> simp [hu, label] at hn ⊢
    | old z =>
      have hb : Tendsto (fun n ↦ (forget (u n)).2) atTop (𝓝 z.2) :=
        (cont_forget z).snd.tendsto.comp h
      filter_upwards [hu, DoubleUltrafilter.sequentiallyDiscreteSpace.eventually_eq_of_tendsto
        _ _ hb] with n hn hm
      cases hu : u n with
      | tip => simp [hu, label] at hn
      | old y =>
        rw [hu] at hn hm
        exact congrArg old (Prod.ext (Option.some.inj hn) hm)

private instance : UniqueSequentialLimitsSpace X where
  eq_of_tendsto ha hb := by
    obtain ⟨_, h, k⟩ := ((SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ha).and
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hb)).exists
    exact h.symm.trans k

private def copyB (b : B) := old (0, b)

private theorem copy_closed : IsClosedEmbedding copyB := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
  · refine continuous_def.mpr fun U hu ↦ isOpen_iff_mem_nhds.mpr fun b hb ↦ ?_
    obtain ⟨W, hw, hz, _, _, hE, h⟩ := hu.1 (0, b) hb
    have hc : Continuous (fun y : B ↦ ((0 : L), y)) := continuous_const.prodMk continuous_id
    exact mem_of_superset ((hw.preimage hc).mem_nhds hz) fun y hy ↦ h (0, y) hy hE
  · intro x y h
    exact congrArg Prod.snd (old.inj h)
  · intro S hs
    have he : copyB '' S = old '' (({0} : Set L) ×ˢ S) := by
      ext x
      constructor
      · rintro ⟨b, hb, rfl⟩
        exact ⟨(0, b), ⟨rfl, hb⟩, rfl⟩
      · rintro ⟨⟨l, b⟩, ⟨hl, hb⟩, rfl⟩
        exact ⟨b, hb, by rw [show l = 0 from hl]; rfl⟩
    exact he.symm ▸ old_closed (isClosed_singleton.prod hs) (l := 0) fun _ h ↦ h.1

private instance : ContainsBetaNat X := by
  obtain ⟨f, hf⟩ := DoubleUltrafilter.containsBetaNat.out
  exact ⟨copyB ∘ f, copy_closed.isEmbedding.comp hf⟩

private theorem incoherent : ¬CoherentSpace X := by
  intro h
  have hs (S : Set X) : IsSaturated S := by
    refine isSaturated_iff_forall_specLE.2 fun a ha b hab ↦ ?_
    have he : a = b := by simpa [SpecLE] using hab
    exact he ▸ ha
  apply DoubleUltrafilter.not_coherentSpace
  refine ⟨fun A D ha _ hd _ ↦ ?_⟩
  have hi := h.isCompact_inter _ _ (ha.image copy_closed.continuous) (hs _)
    (hd.image copy_closed.continuous) (hs _)
  rw [← image_inter copy_closed.injective] at hi
  exact copy_closed.isInducing.isCompact_iff.mpr hi

private theorem not_kc : ¬KCSpace X :=
  fun _ ↦ incoherent coherentSpace_of_kcSpace

private theorem not_square : ¬KCSquare X :=
  fun _ ↦ not_kc kcSpace_of_kcSquare

private theorem not_anti : ¬AnticompactSpace X :=
  fun h ↦ not_kc ⟨fun K hk ↦ (h.finite_of_isCompact K hk).isClosed⟩

public section

/-- TBE-OP-6816. Sequentially discrete, not KC, meagre. -/
theorem op6816 : Curated100Frontier6816 :=
  ⟨X, inferInstance, inferInstance, not_kc, (not_not.mpr meagre)⟩

/-- TBE-OP-6870. Sequentially discrete, not KC square, meagre. -/
theorem op6870 : Curated100Frontier6870 :=
  ⟨X, inferInstance, inferInstance, not_square, (not_not.mpr meagre)⟩

/-- TBE-OP-6975. Dispersion point, sequentially discrete, not KC. -/
theorem op6975 : Curated100Frontier6975 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-6983. Dispersion point, sequentially discrete, not KC square. -/
theorem op6983 : Curated100Frontier6983 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_square⟩

/-- TBE-OP-6992. Dispersion point, sequentially discrete, not anticompact. -/
theorem op6992 : Curated100Frontier6992 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_anti⟩

/-- TBE-OP-7044. Dispersion point, sequentially discrete, not coherent. -/
theorem op7044 : Curated100Frontier7044 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-7597. Contains $βℕ$, dispersion point, sequentially discrete. -/
theorem op7597 : Curated100Frontier7597 :=
  ⟨X, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-8629. Biconnected, sequentially discrete, not anticompact. -/
theorem op8629 : Curated100Frontier8629 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_anti⟩

/-- TBE-OP-8678. Biconnected, sequentially discrete, not KC square. -/
theorem op8678 : Curated100Frontier8678 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_square⟩

/-- TBE-OP-8687. Biconnected, sequentially discrete, not KC. -/
theorem op8687 : Curated100Frontier8687 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-9007. Fixed-point property, sequentially discrete, not coherent. -/
theorem op9007 : Curated100Frontier9007 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-9299. Fixed-point property, sequentially discrete, not KC. -/
theorem op9299 : Curated100Frontier9299 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_kc⟩

/-- TBE-OP-9400. Fixed-point property, sequentially discrete, not KC square. -/
theorem op9400 : Curated100Frontier9400 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_square⟩

/-- TBE-OP-9429. Fixed-point property, sequentially discrete, not anticompact. -/
theorem op9429 : Curated100Frontier9429 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_anti⟩

/-- TBE-OP-9487. Contains $βℕ$, fixed-point property, sequentially discrete. -/
theorem op9487 : Curated100Frontier9487 :=
  ⟨X, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-9956. Dispersion point, unique sequential limits, not coherent. -/
theorem op9956 : Curated100Frontier9956 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10006. Biconnected, contains $βℕ$, sequentially discrete. -/
theorem op10006 : Curated100Frontier10006 :=
  ⟨X, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10304. Contains $βℕ$, sequentially discrete, strongly connected. -/
theorem op10304 : Curated100Frontier10304 :=
  ⟨X, inferInstance, inferInstance, inferInstance, inferInstance⟩

/-- TBE-OP-10623. Fixed-point property, $T_1$, not coherent. -/
theorem op10623 : Curated100Frontier10623 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

/-- TBE-OP-10883. Fixed-point property, unique sequential limits, not coherent. -/
theorem op10883 : Curated100Frontier10883 :=
  ⟨X, inferInstance, inferInstance, inferInstance, incoherent⟩

end

end TopologyByExample.OpenProblems.Solutions.SplitFan

end _Consolidated_002

-- Source: SubmetricBouquets.lean
section _Consolidated_003

/-!
# Submetrizable bouquets with a dispersion point

Start with the project's countable complement extension of the real
line. Delete a translate of the rationals by an irrational number.
The remainder is totally disconnected, yet the rational tails still
obstruct countable metacompactness. Countable sets are closed, and
regular open sets come from ordinary open sets.

Index copies of a pointed metric space by this remainder times the
rationals. Identify their distinguished points to form a bouquet with
the quotient topology. Scaling the two real coordinates of the index
by distance to the distinguished point gives a continuous injection
into a metrizable space. Away from this point one sees an open product
and, inside it, a closed copy of the remainder.

Use the Knaster–Kuratowski fan to obtain a dispersion point. Using
intervals instead gives a contractible space with the same obstructions.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.SubmetricBouquets

open FrontierMined CountableComplementExtension

private abbrev R := CountableComplementExtension
private noncomputable def cuts := range (fun q : ℚ ↦ Real.sqrt 2 + (q : ℝ))
private noncomputable def D : Set R := (toReal ⁻¹' cuts)ᶜ

private theorem open_D : IsOpen D :=
  (isClosed_preimage_of_countable (countable_range _)).isOpen_compl

private theorem tail_mem (n) : rationalTail n ⊆ D := by
  rintro _ ⟨q, _, rfl⟩ ⟨r, hr⟩
  exact (irrational_sqrt_two.add_ratCast r) ⟨q, by simpa using hr.symm⟩

private instance : Nonempty D :=
  ⟨_, tail_mem 0 ⟨0, Nat.zero_le _, rfl⟩⟩

private def val (x : D) := toReal x.val

private theorem inj : Function.Injective val := toReal.injective.comp Subtype.val_injective

private theorem cont : Continuous val := continuous_toReal.comp continuous_subtypeVal

private theorem submetric {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    [MetrizableSpace B] {f : A → B} (hi : Function.Injective f) (hc : Continuous f) :
    SubmetrizableSpace A := by
  refine ⟨_, continuous_iff_le_induced.mp hc, ?_⟩
  let : TopologicalSpace A := induced f inferInstance
  exact (IsEmbedding.induced hi).metrizableSpace

private instance : SubmetrizableSpace D := submetric inj cont

private instance : TotallyDisconnectedSpace D := by
  refine ⟨fun s _ hs ↦ ?_⟩
  have ht := hs.image val cont.continuousOn
  have le (x y : D) (hx : x ∈ s) (hy : y ∈ s) : val x ≤ val y := by
    by_contra! h
    obtain ⟨q, hq, hr⟩ := exists_rat_btwn (sub_lt_sub_right h (Real.sqrt 2))
    obtain ⟨z, _, hz⟩ := ht.Icc_subset (mem_image_of_mem val hy) (mem_image_of_mem val hx)
      (show Real.sqrt 2 + (q : ℝ) ∈ Icc _ _ from ⟨by linarith, by linarith⟩)
    exact z.property ⟨q, hz.symm⟩
  exact fun x hx y hy ↦ inj (le_antisymm (le x y hx hy) (le y x hy hx))

private theorem trace {W : Set D} (hw : IsOpen W) :
    ∃ U : Set ℝ, IsOpen U ∧ ∃ C : Set ℝ, C.Countable ∧ W = val ⁻¹' (U \ C) := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hw
  obtain ⟨U, hu, C, hc, rfl⟩ := CountableComplementExtension.isOpen_iff.mp hv
  exact ⟨U, hu, C, hc, rfl⟩

private theorem closed_countable {C : Set D} (hc : C.Countable) : IsClosed C := by
  have h : IsClosed (val ⁻¹' (val '' C)) :=
    (isClosed_preimage_of_countable (hc.image val)).preimage continuous_subtypeVal
  rwa [preimage_image_eq _ inj] at h

private theorem witness {U C : Set ℝ} (hu : IsOpen U) (hn : U.Nonempty) (hc : C.Countable) :
    ∃ x : D, val x ∈ U ∧ val x ∉ C := by
  obtain ⟨x, hx, hy⟩ := ((hc.union (show cuts.Countable from countable_range _)).dense_compl
    ℝ).inter_open_nonempty U hu hn
  refine ⟨⟨toReal.symm x, ?_⟩, ?_, ?_⟩
  · exact fun h ↦ hy (.inr (by simpa using (show toReal (toReal.symm x) ∈ cuts from h)))
  · simpa [val] using hx
  · simpa [val] using (show x ∉ C from fun h ↦ hy (.inl h))

private theorem thick {U C : Set ℝ} (hu : IsOpen U) (hc : C.Countable) :
    val ⁻¹' U ⊆ closure (val ⁻¹' (U \ C)) := by
  intro x hx
  refine mem_closure_iff.mpr ?_
  intro W hw hxw
  obtain ⟨V, hv, F, hf, rfl⟩ := trace hw
  obtain ⟨y, ⟨hyu, hyv⟩, hy⟩ := witness (hu.inter hv) ⟨_, hx, hxw.1⟩ (hc.union hf)
  exact ⟨y, ⟨hyv, fun h ↦ hy (.inr h)⟩, hyu, fun h ↦ hy (.inl h)⟩

private theorem not_semi : ¬SemiregularSpace D := by
  intro h
  let A := val ⁻¹' range ((↑) : ℚ → ℝ)
  have ha : A.Countable := (countable_range _).preimage inj
  obtain ⟨x, _, hx⟩ := witness isOpen_univ univ_nonempty (countable_range ((↑) : ℚ → ℝ))
  obtain ⟨V, hv, hxv, hs⟩ := h.isTopologicalBasis.isOpen_iff.mp
    (closed_countable ha).isOpen_compl x hx
  obtain ⟨U, hu, C, hc, rfl⟩ := trace (IsRegularOpen.isOpen hv)
  have sub := interior_maximal (thick hu hc) (hu.preimage cont)
  rw [show interior (closure _) = _ from hv] at sub
  obtain ⟨y, hy, q, rfl⟩ := Rat.denseRange_cast.inter_open_nonempty U hu ⟨_, hxv.1⟩
  let z : D := ⟨_, tail_mem 0 ⟨q, Nat.zero_le _, rfl⟩⟩
  have eq : val z = (q : ℝ) := by simp [z, val]
  exact hs (sub (show val z ∈ U from eq.symm ▸ hy)) ⟨q, eq.symm⟩

private theorem not_cm : ¬CountablyMetacompactSpace D := by
  have : BaireSpace R := CountableComplementExtension.baireSpace
  have : BaireSpace D := open_D.baireSpace
  let F (n : ℕ) := (Subtype.val : D → R) ⁻¹' rationalTail n
  refine not_countablyMetacompactSpace_of_dense_traces id continuous_id F
    (fun n ↦ (isClosed_rationalTail n).preimage continuous_subtypeVal)
    (fun _ _ h ↦ preimage_mono (antitone_rationalTail h)) ?_ ?_
  · simp [F, ← preimage_iInter, iInter_rationalTail]
  · intro n W hw hs
    change Dense W
    obtain ⟨U, hu, C, hc, rfl⟩ := trace hw
    have hd : Dense U := (dense_image_rationalTail n).mono (by
      rintro _ ⟨y, hy, rfl⟩
      exact (hs (show (⟨y, tail_mem n hy⟩ : D) ∈ F n from hy)).1)
    intro x
    refine mem_closure_iff.mpr ?_
    intro V hv hx
    obtain ⟨Z, hz, E, he, rfl⟩ := trace hv
    obtain ⟨y, hyz, hyu⟩ := hd.inter_open_nonempty Z hz ⟨_, hx.1⟩
    obtain ⟨z, ⟨hzu, hzz⟩, h⟩ := witness (hu.inter hz) ⟨y, hyu, hyz⟩ (hc.union he)
    exact ⟨z, ⟨hzz, fun k ↦ h (.inr k)⟩, hzu, fun k ↦ h (.inl k)⟩


private theorem not_tight : ¬CountablyTightSpace D := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty D)
  have hcl : x ∈ closure ({x}ᶜ : Set D) := by
    refine mem_closure_iff.mpr ?_
    intro U hu hx
    obtain ⟨V, hv, C, hc, rfl⟩ := trace hu
    obtain ⟨y, hy, hn⟩ := witness hv ⟨_, hx.1⟩ (hc.insert (val x))
    exact ⟨y, ⟨hy, fun h ↦ hn (.inr h)⟩, fun he ↦ hn (.inl (congrArg val he))⟩
  obtain ⟨C, hs, hc, hx⟩ := h.out _ _ hcl
  rw [(closed_countable hc).closure_eq] at hx
  exact hs hx rfl

private theorem not_sep : ¬SeparableSpace D := by
  intro h
  obtain ⟨C, hc, hd⟩ := exists_countable_dense D
  obtain ⟨x, _, hx⟩ := witness isOpen_univ univ_nonempty (hc.image val)
  exact hx (mem_image_of_mem val (show x ∈ C from (closed_countable hc).closure_eq ▸ hd x))

private instance : HereditarilyLindelofSpace D := by
  refine ⟨fun S _ ↦ isLindelof_iff_countable_subcover.mpr fun {ι} W hw hcov ↦ ?_⟩
  choose U hu C hc he using fun i ↦ trace (hw i)
  obtain ⟨T, ht, heq⟩ := isOpen_iUnion_countable U hu
  have hsmall : (S \ ⋃ i ∈ T, W i).Countable := by
    refine ((ht.biUnion fun i _ ↦ hc i).preimage inj).mono ?_
    rintro x ⟨hx, hn⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
    rw [he i] at hi
    have h : val x ∈ ⋃ i ∈ T, U i := by rw [heq]; exact mem_iUnion.mpr ⟨_, hi.1⟩
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
    refine mem_iUnion₂.mpr ⟨j, hj, ?_⟩
    by_contra h
    exact hn (mem_iUnion₂.mpr ⟨j, hj, by rw [he]; exact ⟨hxj, h⟩⟩)
  obtain ⟨T', ht', he'⟩ := hsmall.isLindelof.elim_countable_subcover W hw
    (sdiff_subset.trans hcov)
  refine ⟨T ∪ T', ht.union ht', fun x hx ↦ ?_⟩
  by_cases h : x ∈ ⋃ i ∈ T, W i
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨i, .inl hi, hxi⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (he' ⟨hx, h⟩)
  exact mem_iUnion₂.mpr ⟨i, .inr hi, hxi⟩

private abbrev Y := D × ℚ

variable {K : Type} [MetricSpace K] (p : K)

private inductive Bouquet (p : K)
  | apex
  | branch (z : Y × {x : K // x ≠ p})

namespace Bouquet

private noncomputable def q (z : Y × K) : Bouquet p :=
  open Classical in if h : z.2 = p then apex else branch (z.1, ⟨z.2, h⟩)

private noncomputable instance : TopologicalSpace (Bouquet p) :=
  coinduced (q p) inferInstance

omit [MetricSpace K] in
@[simp] private theorem q_apex (y : Y) : q p (y, p) = apex := by simp [q]

omit [MetricSpace K] in
private theorem q_branch (z : Y × {x : K // x ≠ p}) :
    q p (z.1, z.2.val) = branch z := by simp [q, z.2.property]

private theorem quot : IsQuotientMap (q p) := by
  refine ⟨⟨rfl⟩, ?_⟩
  rintro (_ | z)
  · obtain ⟨y⟩ := (inferInstance : Nonempty Y)
    exact ⟨(y, p), q_apex _ _⟩
  · exact ⟨_, q_branch p z⟩

private theorem branch_open : IsOpenEmbedding (branch (p := p)) := by
  let f := Prod.map (id : Y → Y) (Subtype.val : {x : K // x ≠ p} → K)
  have hf : IsOpenEmbedding f := IsOpenEmbedding.id.prodMap
    (isClosed_singleton (x := p)).isOpen_compl.isOpenEmbedding_subtypeVal
  have hc : Continuous (branch (p := p)) := by
    exact ((quot p).continuous.comp hf.continuous).congr (fun z ↦ q_branch p z)
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap hc
    (fun _ _ h ↦ by cases h; rfl) ?_
  intro U hu
  have he : q p ⁻¹' (branch '' U) = f '' U := by
    ext ⟨y,x⟩
    constructor
    · rintro ⟨z, hz, eq⟩
      by_cases h : x = p
      · subst x; rw [q_apex] at eq; cases eq
      rw [show q p (y,x) = branch (y, ⟨x,h⟩) from q_branch p (y, ⟨x,h⟩)] at eq
      cases eq
      exact ⟨_, hz, rfl⟩
    · rintro ⟨z, hz, hz'⟩
      rw [← hz']
      exact ⟨z, hz, (q_branch p z).symm⟩
  exact (quot p).isOpen_preimage.mp (by rw [he]; exact hf.isOpenMap _ hu)


private noncomputable def embed : Bouquet p → K × ℝ × ℝ
  | apex => (p, 0, 0)
  | branch z => (z.2.val, dist z.2.val p * val z.1.1, dist z.2.val p * (z.1.2 : ℝ))

private instance : SubmetrizableSpace (Bouquet p) := by
  refine submetric (f := embed p) ?_ ?_
  · rintro (_ | ⟨⟨a,b⟩, x⟩) (_ | ⟨⟨c,d⟩, y⟩) h
    · rfl
    · exact (y.property (congrArg Prod.fst h).symm).elim
    · exact (x.property (congrArg Prod.fst h)).elim
    · have e : x = y := Subtype.ext (congrArg Prod.fst h)
      subst y
      have hn := (dist_pos.mpr x.property).ne'
      have ea : a = c := inj (mul_left_cancel₀ hn (congrArg (fun z ↦ z.2.1) h))
      have eb : b = d := Rat.cast_injective (mul_left_cancel₀ hn (congrArg (fun z ↦ z.2.2) h))
      rw [ea, eb]
  · apply (quot p).continuous_iff.mpr
    have h : Continuous fun z : Y × K ↦
        (z.2, dist z.2 p * val z.1.1, dist z.2 p * (z.1.2 : ℝ)) := by
      have hv := cont
      fun_prop
    apply h.congr
    rintro ⟨y,x⟩
    by_cases e : x = p
    · subst x; simp [embed]
    · rw [Function.comp_apply, show q p (y,x) = branch (y, ⟨x,e⟩) from q_branch p (y, ⟨x,e⟩)]
      rfl

variable [Nontrivial K]

private theorem slice : ∃ f : D → Bouquet p, IsClosedEmbedding f := by
  obtain ⟨x, hx⟩ := exists_ne p
  let f (y : D) := branch (p := p) ((y, 0), ⟨x,hx⟩)
  have hf : IsEmbedding f := (branch_open p).isEmbedding.comp
    ((isEmbedding_prodMkLeft (⟨x,hx⟩ : {z : K // z ≠ p})).comp (isEmbedding_prodMkLeft 0))
  refine ⟨f, hf, (quot p).isClosed_preimage.mp ?_⟩
  have eq : q p ⁻¹' range f = (fun z : Y × K ↦ (z.1.2, z.2)) ⁻¹' {(0,x)} := by
    ext ⟨⟨a,b⟩,y⟩
    constructor
    · rintro ⟨d, hd⟩
      by_cases e : y = p
      · subst y; rw [q_apex] at hd; cases hd
      rw [show q p ((a,b),y) = branch ((a,b),⟨y,e⟩) from q_branch p ((a,b),⟨y,e⟩)] at hd
      cases hd
      rfl
    · intro h
      change (b,y) = (0,x) at h
      cases h
      exact ⟨a, (q_branch p ((a,0),⟨x,hx⟩)).symm⟩
  rw [eq]
  exact isClosed_singleton.preimage (continuous_fst.snd.prodMk continuous_snd)

private theorem nonsemiregular : ¬SemiregularSpace (Bouquet p) := by
  intro h
  obtain ⟨x,hx⟩ := exists_ne p
  have : Nonempty {x : K // x ≠ p} := ⟨x,hx⟩
  have : SemiregularSpace (Y × {x : K // x ≠ p}) :=
    SemiregularSpace.of_isOpenEmbedding (branch_open p)
  have : SemiregularSpace Y := Factors.Product.semiregular_left (Y := {x : K // x ≠ p})
  exact not_semi (Factors.Product.semiregular_left (Y := ℚ))

private theorem noncm : ¬CountablyMetacompactSpace (Bouquet p) := by
  intro h
  obtain ⟨_, hf⟩ := slice p
  exact not_cm hf.countablyMetacompactSpace

private theorem nontight : ¬CountablyTightSpace (Bouquet p) := by
  intro h
  obtain ⟨f, hf⟩ := slice p
  apply not_tight
  refine ⟨fun A x hx ↦ ?_⟩
  rw [hf.isInducing.closure_eq_preimage_closure_image] at hx
  obtain ⟨C, hs, hc, he⟩ := h.out _ _ hx
  refine ⟨f ⁻¹' C, (preimage_mono hs).trans (preimage_image_eq _ hf.injective).subset,
    hc.preimage hf.injective, ?_⟩
  rw [hf.isInducing.closure_eq_preimage_closure_image,
    image_preimage_eq_of_subset (hs.trans (image_subset_range _ _))]
  exact he


private instance : Nontrivial (Bouquet p) := by
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨x,hx⟩ := exists_ne p
  exact ⟨apex, branch (y,⟨x,hx⟩), by intro h; cases h⟩

omit [Nontrivial K] [MetricSpace K] in
private theorem punctured :
    branch '' (univ : Set (Y × {x : K // x ≠ p})) = ({apex}ᶜ : Set (Bouquet p)) := by
  ext z
  constructor
  · rintro ⟨_, _, rfl⟩ h
    cases h
  · intro h
    cases z with
    | apex => exact (h rfl).elim
    | branch z => exact ⟨z, trivial, rfl⟩

omit [Nontrivial K] in
private instance [PreconnectedSpace K] : PreconnectedSpace (Bouquet p) where
  isPreconnected_univ := by
    let f (y : Y) := fun x ↦ q p (y,x)
    have he : ⋃ y, range (f y) = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨⟨y,z⟩,rfl⟩ := (quot p).surjective x
      exact mem_iUnion.mpr ⟨y, z, rfl⟩
    rw [← he]
    exact isPreconnected_iUnion ⟨apex, mem_iInter.mpr fun y ↦ ⟨p, q_apex p y⟩⟩
      fun y ↦ isPreconnected_range
        ((quot p).continuous.comp (continuous_const.prodMk continuous_id))

omit [Nontrivial K] in
private theorem dispersion [PreconnectedSpace K] [TotallyDisconnectedSpace {x : K // x ≠ p}] :
    HasDispersionPoint (Bouquet p) where
  exists_point := by
    refine ⟨apex, ?_⟩
    rw [← punctured p]
    exact (branch_open p).isEmbedding.isTotallyDisconnected_image.mpr
      (isTotallyDisconnected_of_totallyDisconnectedSpace _)

private theorem meagre [PreconnectedSpace K] : IsMeagre (univ : Set (Bouquet p)) := by
  have hr : IsMeagre (univ : Set ℚ) := by
    have he : ⋃ x : ℚ, ({x} : Set ℚ) = univ :=
      eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x,rfl⟩
    rw [← he]
    refine isMeagre_iUnion fun x ↦ IsNowhereDense.isMeagre ?_
    rw [IsNowhereDense, isClosed_singleton.closure_eq, interior_singleton]
  have hm : IsMeagre ({apex}ᶜ : Set (Bouquet p)) := by
    rw [← punctured p]
    apply (branch_open p).isInducing.isMeagre_image
    exact hr.preimage_of_isOpenMap continuous_fst.snd (isOpenMap_snd.comp isOpenMap_fst)
  have ha : IsNowhereDense ({apex} : Set (Bouquet p)) := by
    rw [IsNowhereDense, isClosed_singleton.closure_eq]
    by_contra hn
    obtain ⟨x,hx⟩ := ne_empty_iff_nonempty.mp hn
    have ex : x = apex := interior_subset hx
    subst x
    have ho : IsOpen ({apex} : Set (Bouquet p)) :=
      isOpen_iff_mem_nhds.mpr (by rintro _ rfl; exact mem_interior_iff_mem_nhds.mp hx)
    have he := IsClopen.eq_univ (show IsClopen ({apex} : Set (Bouquet p)) from
      ⟨isClosed_singleton, ho⟩) (singleton_nonempty _)
    obtain ⟨y, hy⟩ := exists_ne (apex : Bouquet p)
    exact hy (show y ∈ ({apex} : Set (Bouquet p)) by rw [he]; trivial)
  simpa using ha.isMeagre.union hm

private theorem nonreg : ¬RegularSpace (Bouquet p) := fun _ ↦ nonsemiregular p inferInstance
private theorem noncr : ¬CompletelyRegularSpace (Bouquet p) := fun _ ↦ nonreg p inferInstance
private theorem nonreal : ¬RealcompactSpace (Bouquet p) := fun _ ↦ nonreg p inferInstance
private theorem nonnormal : ¬NormalSpace (Bouquet p) := fun _ ↦ nonreg p inferInstance
private theorem noncn : ¬CompletelyNormalSpace (Bouquet p) := fun _ ↦ nonnormal p inferInstance
private theorem nonpn : ¬PerfectlyNormalSpace (Bouquet p) := fun _ ↦ nonnormal p inferInstance
private theorem nonmetric : ¬MetrizableSpace (Bouquet p) := fun _ ↦ nonreg p inferInstance
private theorem nonmeta : ¬MetacompactSpace (Bouquet p) := fun _ ↦ noncm p inferInstance
private theorem nonpara : ¬ParacompactSpace (Bouquet p) := fun _ ↦ nonmeta p inferInstance
private theorem nonhp : ¬HereditarilyParacompactSpace (Bouquet p) :=
  fun _ ↦ nonpara p CompactHausdorff.hereditarilyParacompact_paracompact
private theorem noncp : ¬CountablyParacompactSpace (Bouquet p) := fun _ ↦ noncm p inferInstance
private theorem nonseq : ¬SequentialSpace (Bouquet p) :=
  fun _ ↦ nontight p CompactHausdorff.sequential_countablyTight
private theorem nonfu : ¬FrechetUrysohnSpace (Bouquet p) := fun _ ↦ nonseq p inferInstance
private theorem nonrad : ¬RadialSpace (Bouquet p) :=
  fun _ ↦ nonfu p RadialSpace.frechetUrysohn_of_submetrizable
private theorem nonfirst : ¬FirstCountableTopology (Bouquet p) := fun _ ↦ nonfu p inferInstance
private theorem nonsigma : ¬SigmaLocallyFiniteBase (Bouquet p) := fun _ ↦ nonfirst p inferInstance

end Bouquet

open Bouquet

private abbrev C := Bouquet (0 : I)

private instance : ContractibleSpace C := by
  let H (z : I × C) : C := match z.2 with
    | apex => apex
    | branch u => q 0 (u.1, unitInterval.symm z.1 * u.2.val)
  have eq (t : I) (z : Y × I) :
      H (t, q 0 z) = q 0 (z.1, unitInterval.symm t * z.2) := by
    rcases z with ⟨y,x⟩
    by_cases h : x = 0
    · subst x; simp [H]
    rw [show q 0 (y,x) = branch (y,⟨x,h⟩) from q_branch 0 (y,⟨x,h⟩)]
  have hc : Continuous H := by
    apply (quot (0 : I)).continuous_lift_prod_right
    simp_rw [eq]
    exact (quot (0 : I)).continuous.comp (continuous_snd.fst.prodMk
      ((unitInterval.continuous_symm.comp continuous_fst).mul continuous_snd.snd))
  refine (contractible_iff_id_nullhomotopic C).mpr ⟨apex, ⟨{
    toContinuousMap := ⟨H, hc⟩
    map_zero_left := ?_
    map_one_left := ?_ }⟩⟩
  · intro x
    obtain ⟨z,rfl⟩ := (quot (0 : I)).surjective x
    change H (0, q 0 z) = q 0 z
    rw [eq, unitInterval.symm_zero, one_mul]
  · intro x
    obtain ⟨z,rfl⟩ := (quot (0 : I)).surjective x
    change H (1, q 0 z) = apex
    rw [eq, unitInterval.symm_one, zero_mul, q_apex]

private instance : InjectivelyPathConnectedSpace C
    := injectivelyPathConnectedSpace_of_t2_pathPreconnected

open KnasterKuratowski

private abbrev F := Bouquet apexPt

private instance : PreconnectedSpace KnasterKuratowskiFan :=
  KnasterKuratowskiFan.preconnectedSpace

private instance : Nontrivial KnasterKuratowskiFan := by
  refine ⟨toFan baseParam, apexPt, ?_⟩
  change toFan baseParam ∈ ({apexPt}ᶜ : Set KnasterKuratowskiFan)
  rw [← range_toFan]
  exact mem_range_self _

private instance : HasDispersionPoint F := by
  have : TotallyDisconnectedSpace {x : KnasterKuratowskiFan // x ≠ apexPt} :=
    KnasterKuratowskiFan.totallyDisconnectedSpace_compl_apex
  exact dispersion _

private theorem nonbaire : ¬BaireSpace F :=
  fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty (meagre apexPt)

private theorem nonhs : ¬HereditarilySeparableSpace D :=
  fun _ ↦ not_sep CompactHausdorff.hereditarilySeparable_separable

public section

/-- TBE-OP-8145. With a dispersion point, submetrizable, not regular. -/
theorem op8145 : Curated100Frontier8145 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonreg apexPt⟩

/-- TBE-OP-8158. With a dispersion point, submetrizable, not completely regular. -/
theorem op8158 : Curated100Frontier8158 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncr apexPt⟩

/-- TBE-OP-8202. With a dispersion point, submetrizable, not normal. -/
theorem op8202 : Curated100Frontier8202 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonnormal apexPt⟩

/-- TBE-OP-8321. With a dispersion point, submetrizable, not semiregular. -/
theorem op8321 : Curated100Frontier8321 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonsemiregular apexPt⟩

/-- TBE-OP-8344. With a dispersion point, submetrizable, not metrizable. -/
theorem op8344 : Curated100Frontier8344 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonmetric apexPt⟩

/-- TBE-OP-8466. With a dispersion point, submetrizable, not paracompact. -/
theorem op8466 : Curated100Frontier8466 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonpara apexPt⟩

/-- TBE-OP-8481. Functionally Hausdorff, with a dispersion point, meagre. -/
theorem op8481 : Curated100Frontier8481 :=
  ⟨F, inferInstance, inferInstance, inferInstance, not_not.mpr (meagre apexPt)⟩

/-- TBE-OP-8529. Contractible, submetrizable, not semiregular. -/
theorem op8529 : Curated100Frontier8529 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-8590. With a dispersion point, submetrizable, not hereditarily paracompact. -/
theorem op8590 : Curated100Frontier8590 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonhp apexPt⟩

/-- TBE-OP-8599. Biconnected, submetrizable, not regular. -/
theorem op8599 : Curated100Frontier8599 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonreg apexPt⟩

/-- TBE-OP-8618. Biconnected, submetrizable, not completely regular. -/
theorem op8618 : Curated100Frontier8618 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncr apexPt⟩

/-- TBE-OP-8717. With a dispersion point, submetrizable, not countably metacompact. -/
theorem op8717 : Curated100Frontier8717 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncm apexPt⟩

/-- TBE-OP-8757. With a dispersion point, submetrizable, not countably paracompact. -/
theorem op8757 : Curated100Frontier8757 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncp apexPt⟩

/-- TBE-OP-8791. Biconnected, submetrizable, not semiregular. -/
theorem op8791 : Curated100Frontier8791 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonsemiregular apexPt⟩

/-- TBE-OP-8797. Contractible, functionally Hausdorff, not semiregular. -/
theorem op8797 : Curated100Frontier8797 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-8804. With a dispersion point, submetrizable, not metacompact. -/
theorem op8804 : Curated100Frontier8804 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonmeta apexPt⟩

/-- TBE-OP-8805. With a dispersion point, submetrizable, not sequential. -/
theorem op8805 : Curated100Frontier8805 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonseq apexPt⟩

/-- TBE-OP-8864. With a dispersion point, submetrizable, not Fréchet–Urysohn. -/
theorem op8864 : Curated100Frontier8864 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonfu apexPt⟩

/-- TBE-OP-8929. With a dispersion point, submetrizable, not completely normal. -/
theorem op8929 : Curated100Frontier8929 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncn apexPt⟩

/-- TBE-OP-8934. With a dispersion point, submetrizable, not first countable. -/
theorem op8934 : Curated100Frontier8934 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonfirst apexPt⟩

/-- TBE-OP-8987. With a dispersion point, submetrizable, not countably tight. -/
theorem op8987 : Curated100Frontier8987 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nontight apexPt⟩

/-- TBE-OP-9060. Contractible, Urysohn, not semiregular. -/
theorem op9060 : Curated100Frontier9060 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9095. Simply connected, submetrizable, not semiregular. -/
theorem op9095 : Curated100Frontier9095 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9119. Contractible, Hausdorff, not semiregular. -/
theorem op9119 : Curated100Frontier9119 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9124. With a dispersion point, submetrizable, not perfectly normal. -/
theorem op9124 : Curated100Frontier9124 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonpn apexPt⟩

/-- TBE-OP-9142. Simply connected, Hausdorff, not semiregular. -/
theorem op9142 : Curated100Frontier9142 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9242. With a dispersion point, submetrizable, not radial. -/
theorem op9242 : Curated100Frontier9242 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonrad apexPt⟩

/-- TBE-OP-9271. Biconnected, submetrizable, not countably metacompact. -/
theorem op9271 : Curated100Frontier9271 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncm apexPt⟩

/-- TBE-OP-9404. Functionally Hausdorff, simply connected, not semiregular. -/
theorem op9404 : Curated100Frontier9404 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9410. With a dispersion point, submetrizable, without a $σ$-locally finite base. -/
theorem op9410 : Curated100Frontier9410 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonsigma apexPt⟩

/-- TBE-OP-9460. Simply connected, Urysohn, not semiregular. -/
theorem op9460 : Curated100Frontier9460 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9621. With a dispersion point, submetrizable, meagre. -/
theorem op9621 : Curated100Frontier9621 :=
  ⟨F, inferInstance, inferInstance, inferInstance, not_not.mpr (meagre apexPt)⟩

/-- TBE-OP-9785. Biconnected, submetrizable, not realcompact. -/
theorem op9785 : Curated100Frontier9785 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonreal apexPt⟩

/-- TBE-OP-9818. Simply connected, submetrizable, not realcompact. -/
theorem op9818 : Curated100Frontier9818 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonreal (0 : I)⟩

/-- TBE-OP-9849. Contractible, submetrizable, not regular. -/
theorem op9849 : Curated100Frontier9849 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonreg (0 : I)⟩

/-- TBE-OP-9886. Simply connected, submetrizable, not completely regular. -/
theorem op9886 : Curated100Frontier9886 :=
  ⟨C, inferInstance, inferInstance, inferInstance, noncr (0 : I)⟩

/-- TBE-OP-9889. Hereditarily Lindelöf, Urysohn, not countably tight. -/
theorem op9889 : Curated100Frontier9889 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-9920. Functionally Hausdorff, hereditarily Lindelöf, not countably tight. -/
theorem op9920 : Curated100Frontier9920 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-9994. Hereditarily Lindelöf, Hausdorff, not countably tight. -/
theorem op9994 : Curated100Frontier9994 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10129. Contractible, submetrizable, not completely regular. -/
theorem op10129 : Curated100Frontier10129 :=
  ⟨C, inferInstance, inferInstance, inferInstance, noncr (0 : I)⟩

/-- TBE-OP-10144. Simply connected, submetrizable, not regular. -/
theorem op10144 : Curated100Frontier10144 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonreg (0 : I)⟩

/-- TBE-OP-10235. Biconnected, submetrizable, not Baire. -/
theorem op10235 : Curated100Frontier10235 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonbaire⟩

/-- TBE-OP-10283. Arc connected, submetrizable, not countably tight. -/
theorem op10283 : Curated100Frontier10283 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nontight (0 : I)⟩

/-- TBE-OP-10307. Contractible, submetrizable, not realcompact. -/
theorem op10307 : Curated100Frontier10307 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonreal (0 : I)⟩

/-- TBE-OP-10325. With a dispersion point, submetrizable, not realcompact. -/
theorem op10325 : Curated100Frontier10325 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonreal apexPt⟩

/-- TBE-OP-10380. Hereditarily Lindelöf, totally disconnected, not countably tight. -/
theorem op10380 : Curated100Frontier10380 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10463. Hereditarily Lindelöf, submetrizable, not countably tight. -/
theorem op10463 : Curated100Frontier10463 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10573. Contractible, submetrizable, not countably tight. -/
theorem op10573 : Curated100Frontier10573 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nontight (0 : I)⟩

/-- TBE-OP-10704. Simply connected, submetrizable, not countably tight. -/
theorem op10704 : Curated100Frontier10704 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nontight (0 : I)⟩

/-- TBE-OP-10757. Hereditarily Lindelöf, submetrizable, not hereditarily separable. -/
theorem op10757 : Curated100Frontier10757 :=
  ⟨D, inferInstance, inferInstance, inferInstance, nonhs⟩

/-- TBE-OP-10966. Contractible, submetrizable, not countably metacompact. -/
theorem op10966 : Curated100Frontier10966 :=
  ⟨C, inferInstance, inferInstance, inferInstance, noncm (0 : I)⟩

/-- TBE-OP-10997. Hereditarily Lindelöf, submetrizable, not separable. -/
theorem op10997 : Curated100Frontier10997 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_sep⟩

/-- TBE-OP-11055. Simply connected, submetrizable, not countably metacompact. -/
theorem op11055 : Curated100Frontier11055 :=
  ⟨C, inferInstance, inferInstance, inferInstance, noncm (0 : I)⟩

end

end TopologyByExample.OpenProblems.Solutions.SubmetricBouquets

end _Consolidated_003

-- Source: TailSweep.lean
section _Consolidated_004

/-!
# Separability and compactness of right-order tails

A neighbourhood of a tail point contains the original space and all earlier tail points.
Thus initial segments ending at tail points are compact neighbourhoods, and every sequence
converges to an upper bound in the tail. Adjoining the first tail point to a countable dense
subset of the original space gives a countable dense subset even when the original space is
empty. The extension of the Bernstein connected set combines these properties with local
connectedness and failure of local path connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TailSweep

open Filter Set Topology TopologicalSpace RightOrderOmegaOneTail FrontierMined

/-- TBE-OP-5683. The Bernstein set is a subspace of the second-countable plane. -/
theorem op5683 : PartialMatchOmegaOneTailBernsteinHasSeparable :=
  separable_iff.2 (inferInstance : SeparableSpace BernsteinPlane.carrier)

/-- TBE-OP-5684. The comb is a subspace of the second-countable plane. -/
theorem op5684 : PartialMatchOmegaOneTailCombHasSeparable :=
  separable_iff.2 (inferInstance : SeparableSpace CombSpace)

/-- TBE-OP-5685. The comb extension has compact neighbourhoods. -/
theorem op5685 : PartialMatchOmegaOneTailCombHasWeaklyLocallyCompact :=
  weaklyLocallyCompact (X := CombSpace)

/-- TBE-OP-5686. The open long ray is an open subspace failing the countable chain condition. -/
theorem op5686 : ¬ PartialMatchOmegaOneTailLongCircleHasSeparable := by
  intro h
  have : SeparableSpace (OnePoint OpenLongRay) := separable_iff.1 h
  have : SeparableSpace OpenLongRay := OnePoint.isOpenEmbedding_coe.separableSpace
  exact OpenLongRay.not_countableChainCondition countableChainCondition_of_separableSpace

open OmegaOneTailBernstein

/-- TBE-OP-5273. The Bernstein extension is completely normal and countably compact. -/
theorem op5273 :
    OtherPropertiesRowMUA7x151T0AndCompletelyNormalAndLocallyConnectedAndNotLHFB1B27 :=
  ⟨OmegaOneTailBernstein, inferInstance, inferInstance, inferInstance, not_lindelofSpace,
    locallyConnectedSpace, not_locallyPathConnectedSpace, op5683, inferInstance⟩

/-- TBE-OP-5316. The Bernstein extension is also connected and weakly locally compact. -/
theorem op5316 :
    OtherPropertiesRowMUA8x202NormalAndConnectedAndLocallyConnectedAndNotLocaHE61756 :=
  ⟨OmegaOneTailBernstein, inferInstance, inferInstance, inferInstance, not_lindelofSpace,
    locallyConnectedSpace, not_locallyPathConnectedSpace, inferInstance, op5683,
    weaklyLocallyCompact⟩

/-- TBE-OP-5337. The extension is path connected and sequentially compact but noncompact. -/
theorem op5337 :
    OtherPropertiesRowMUA8x223NormalAndPathConnectedAndLocallyConnectedAndNotHE772D9 :=
  ⟨OmegaOneTailBernstein, inferInstance, OmegaOneTailBernstein.not_compactSpace,
    locallyConnectedSpace, not_locallyPathConnectedSpace, inferInstance, inferInstance,
    op5683, seqCompact, weaklyLocallyCompact⟩

/-- TBE-OP-5345. The extension is also completely normal and T₀. -/
theorem op5345 :
    OtherPropertiesRowMUA7x232T0AndCompletelyNormalAndLocallyConnectedAndNotLH9E6AC0 :=
  ⟨OmegaOneTailBernstein, inferInstance, OmegaOneTailBernstein.not_compactSpace,
    inferInstance, locallyConnectedSpace, not_locallyPathConnectedSpace, op5683, seqCompact,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TailSweep

end
end _Consolidated_004

-- Source: TbeOp0036/Transfer.lean
section _Consolidated_005

/-!
# From Borel reductions to continuous families of distinct orbits

A Borel map from an uncountable Polish space to a second-countable space becomes continuous
for a finer Polish topology on the domain. A Cantor set in this finer topology gives a
continuous restriction of the original map. Applied to a Borel reduction of equality, this
produces a continuous family of pairwise inequivalent points.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Function TopologicalSpace
open TopologyByExample.OpenProblems.RecentProgress2
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook
  (TopologicalVaughtConjecture HasPerfectlyManyClasses)

namespace TopologyByExample.TierS.Op0036

/-- Every Borel map on an uncountable Polish space with second-countable target
is continuous on some continuously embedded copy of Cantor space. -/
theorem exists_continuous_cantor_restriction {X Y : Type*} [TopologicalSpace X] [PolishSpace X]
    [Uncountable X] [TopologicalSpace Y] [SecondCountableTopology Y] {f : X → Y}
    (hf : IsBorelMap f) :
    ∃ e : (ℕ → Bool) → X, Continuous e ∧ Injective e ∧ Continuous (f ∘ e) := by
  let : MeasurableSpace X := borel X
  let : MeasurableSpace Y := borel Y
  have : BorelSpace X := ⟨rfl⟩
  have : BorelSpace Y := ⟨rfl⟩
  have hm : Measurable f := by
    refine measurable_of_isOpen fun s hs => hf s hs {u | MeasurableSet u} ?_ ?_ ?_
    · exact fun _ hu => hu.measurableSet
    · exact fun u hu => MeasurableSet.compl (s := u) hu
    · exact fun u hu => MeasurableSet.iUnion (f := u) hu
  obtain ⟨t, ht, hc, hp⟩ := hm.exists_continuous
  obtain ⟨e, -, he, hi⟩ :=
    isClosed_univ.exists_nat_bool_injection_of_not_countable (α := X) not_countable_univ
  exact ⟨e, continuous_le_rng ht he, hi, hc.comp he⟩

/-- A Borel reduction of Cantor equality yields perfectly many classes. -/
theorem hasPerfectlyManyClasses_of_borelReduction {X : Type} [TopologicalSpace X]
    [SecondCountableTopology X] {E : X → X → Prop}
    (h : IsBorelReducible (fun a b : ℕ → Bool => a = b) E) : HasPerfectlyManyClasses E := by
  have : PolishSpace (ℕ → Bool) := {}
  have : Uncountable (ℕ → Bool) := by
    rw [uncountable_iff_forall_not_surjective]
    intro g hg
    obtain ⟨b, hb⟩ := exists_fixed_point_of_surjective g hg Bool.not
    simp at hb
  obtain ⟨f, hf, hE⟩ := h
  obtain ⟨e, -, hi, hc⟩ := exists_continuous_cantor_restriction hf
  exact ⟨f ∘ e, hc, fun a b hab hrel => hab (hi ((hE (e a) (e b)).mpr hrel))⟩

/-- Solecki's Borel dichotomy implies the topological Vaught conjecture. -/
theorem vaught_of_solecki (h : SoleckiTopologicalVaughtConjecture) :
    TopologicalVaughtConjecture := by
  intro G X _ _ _ act hG hpG hpX ha
  rcases h G X act hG hpG hpX ha with ⟨S, hS, hmeet⟩ | hred
  · refine Or.inl ⟨S, hS, fun x => ?_⟩
    obtain ⟨s, hs, g, rfl⟩ := hmeet x
    exact ⟨s, hs, g⁻¹, by rw [← ha.2.2, inv_mul_cancel, ha.2.1]⟩
  · exact Or.inr (hasPerfectlyManyClasses_of_borelReduction hred)

end TopologyByExample.TierS.Op0036

end
end _Consolidated_005

-- Source: TbeOp0223.lean
section _Consolidated_006

/-!
# Metacompactness of the pointwise function space on the compact ordinal interval

The finite cut tests give an open shrinking of each increasing open cover. Combined
with the σ-point-finite refinements for the ordinal space, they give metacompactness.
The initial segment indicators witness failure of the Lindelöf and realcompactness
conclusions, and also test the closed subspace of binary-valued functions.

The main result addresses Tkachuk's question on the ordinal interval. The mathematics is in
`TopologyByExample.Theorems.CpOmegaOnePlusOne`; this file applies it to the catalogue
statements. The proof uses the existing formalization of the Dow–Junnila–Pelant result.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open TopologyByExample.CpOrdinal TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0223

open CpTheoryAndFunctionSpaces

/-- TBE-OP-0223. -/
theorem proved0223 : CpOmegaOnePlusOneMetacompact := metacompact_cp

/-- TBE-OP-3111. The identity is already the required embedding. -/
theorem proved3111 : OmegaOnePlusOneEmbedsInMetacompactCp :=
  ⟨OnePoint OmegaOne, inferInstance, id, inferInstance, IsEmbedding.id, metacompact_cp⟩

/-- TBE-OP-0111. The initial segment indicators form an uncountable closed discrete set. -/
theorem disproved0111 : ¬ CpMetacompactImpliesLindelof :=
  fun h => not_lindelofSpace_cpSpace (h _ inferInstance metacompact_cp)

/-- TBE-OP-0304. The same domain is compact Hausdorff. -/
theorem disproved0304 : ¬ CpMetacompactCompactImpliesLindelof :=
  fun h => not_lindelofSpace_cpSpace (h _ inferInstance inferInstance inferInstance metacompact_cp)

private theorem not_tight : ¬CountablyTightSpace (OnePoint OmegaOne) :=
  not_countablyTightSpace_onePoint_of_omegaBounded OmegaOne.omegaBounded OmegaOne.not_compactSpace

/-- TBE-OP-0628. No countable set of ordinals accumulates at the extra point. -/
theorem disproved0628 : ¬ CpMetacompactCompactImpliesCountableTightness :=
  fun h => not_tight (h _ inferInstance inferInstance inferInstance metacompact_cp)

/-- TBE-OP-1857. -/
theorem disproved1857 : ¬ CpMetacompactImpliesCountableTightness :=
  fun h => not_tight (h _ inferInstance metacompact_cp)

/-- TBE-OP-3196. Restrict to the closed subspace of binary-valued functions.
All the initial segment indicators remain in that subspace. -/
theorem disproved3196 : ¬ CompactZdCpBoolMetacompactImpliesLindelof := fun h =>
  not_lindelofSpace_cpBool (h (OnePoint OmegaOne) inferInstance inferInstance inferInstance
    inferInstance metacompactSpace_cpBool)

/-- TBE-OP-2718. -/
theorem disproved2718 : ¬ CpMetacompactImpliesRealcompact :=
  fun h => not_realcompactSpace_cpSpace (h _ inferInstance metacompact_cp)

/-- TBE-OP-2747. -/
theorem disproved2747 : ¬ CompactCpMetacompactImpliesRealcompact :=
  fun h => not_realcompactSpace_cpSpace
    (h _ inferInstance inferInstance inferInstance metacompact_cp)

end TopologyByExample.OpenProblems.Solutions.TbeOp0223

end
end _Consolidated_006

-- Source: TbeOp0300.lean
section _Consolidated_007

/-!
# A monotonically normal space which is not a `K₀`-space

Van Douwen asked whether every monotonically normal space is a `K₀`-space (TBE-OP-0300; van Mill
and Reed, *Open Problems in Topology* (1990), Ch. 14, Section 3, p. 249). A space is `K₀` if every
closed subspace `F` has an operator `κ` from open subsets of `F` to open subsets of the space with
`κ U ∩ F = U`, `κ ∅ = ∅` and `κ (U ∩ V) = κ U ∩ κ V`. The answer is negative, as the title of
M. E. Rudin, *A cyclic monotonically normal space which is not `K₀`*, Proc. Amer. Math. Soc. 119
(1993), 303-307, announces. Her space `TopologyByExample.RudinTree` and both facts are formalized
in `TopologyByExample.Spaces.RudinTree`; this file applies them to the catalogue statement. No
novelty is claimed.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0300

/-- **TBE-OP-0300** (van Douwen's `K₀` problem for monotonically normal spaces) has a negative
answer: Rudin's space is monotonically normal and not a `K₀`-space. -/
theorem not_vanDouwenMonotonicallyNormalIsKZero :
    ¬ Opit1GeneralContinuaAlgCp.VanDouwenMonotonicallyNormalIsKZero := fun h =>
  RudinTree.not_kZeroSpace
    (h RudinTree (isMonotonicallyNormal_iff_monotonicallyNormalSpace.2 inferInstance))

end TopologyByExample.OpenProblems.Solutions.TbeOp0300

end
end _Consolidated_007

-- Source: TbeOp0419.lean
section _Consolidated_008

/-!
# A negative answer to the Michael–Nagami question (TBE-OP-0419)

H. Chen gave a negative answer to the Hausdorff question in
*Weak Neighborhoods and Michael-Nagami's Question*,
Houston Journal of Mathematics 25 (1999), 297–309. The proof below adapts a separate
informal argument developed for this formalization. We have not compared the construction
with Chen's.

Take a tree of finite words and infinite branches. Give each branch and each word a
separate metric fan, then glue the centre to the corresponding tree point. A leaf
belongs to both a branch fan and the fan at a prefix of that branch. Every fibre of
the resulting quotient has two points.

A compact lift for each branch and its rows of leaves would give an uncountable
discrete subspace of the closure of the fibres over the finite words. In a metrizable
domain with separable fibres this closure is separable, a contradiction.

The quotient is regular, and its two-point fibres are compact. This gives negative
answers to both parts of Lin's Question 2 on regular spaces (TBE-OP-3078 and TBE-OP-3079).

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.Op0419

open GeneralAndOrdered

/-! ## Metric fans -/

/-- A fan has one centre and a copy of the label set at each positive distance
`1 / (n + 1)` from it. -/
inductive Fan (α : Type) where
  | centre
  | point (n : ℕ) (label : α)

namespace Fan

variable {α : Type}

/-- Distance to the centre. -/
def radius : Fan α → ℝ
  | centre => 0
  | point n _ => 1 / (n + 1 : ℝ)

/-- The radius is nonnegative. -/
theorem radius_nonneg (x : Fan α) : 0 ≤ x.radius := by
  cases x with
  | centre => exact le_rfl
  | point n _ => unfold radius; positivity

/-- Only the centre has radius zero. -/
theorem eq_centre {x : Fan α} (hx : x.radius = 0) : x = centre := by
  cases x with
  | centre => rfl
  | point n a =>
    have h : 0 < (point n a).radius := by unfold radius; positivity
    exact (h.ne' hx).elim

open Classical in
/-- The distance between distinct points is the length of the path through the centre. -/
instance : MetricSpace (Fan α) where
  dist x y := if x = y then 0 else x.radius + y.radius
  dist_self _ := ite_eq_left rfl
  dist_comm x y := by simp [eq_comm, add_comm]
  dist_triangle x y z := by
    by_cases hxy : x = y
    · subst y; simp
    by_cases hyz : y = z
    · subst z; simp
    rw [ite_eq_right hxy, ite_eq_right hyz]
    split <;> linarith [radius_nonneg x, radius_nonneg y, radius_nonneg z]
  eq_of_dist_eq_zero := by
    intro x y h
    split at h
    · assumption
    have hx := radius_nonneg x
    have hy := radius_nonneg y
    exact (eq_centre (x := x) (by linarith)).trans (eq_centre (x := y) (by linarith)).symm

/-- The open sets are unrestricted off the centre. At the centre they contain
every sufficiently high level in its entirety. -/
theorem isOpen_iff {U : Set (Fan α)} :
    IsOpen U ↔ (centre ∈ U → ∀ᶠ n in atTop, ∀ a, point n a ∈ U) := by
  classical
  rw [Metric.isOpen_iff]
  constructor
  · intro h hc
    obtain ⟨ε, hε, hsub⟩ := h centre hc
    filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually
      (gt_mem_nhds hε)] with n hn
    intro a
    apply hsub
    rw [Metric.mem_ball]
    change (if point n a = centre then 0 else (point n a).radius + radius centre) < ε
    simpa [radius] using hn
  · rintro h (_ | ⟨n, a⟩) hx
    · obtain ⟨N, hN⟩ := eventually_atTop.1 (h hx)
      refine ⟨1 / (N + 1 : ℝ), by positivity, ?_⟩
      rintro (_ | ⟨m, a⟩) hm
      · exact hx
      · apply hN m _ a
        by_contra! hlt
        rw [Metric.mem_ball] at hm
        change (if point m a = centre then 0 else (point m a).radius + radius centre) <
          1 / (N + 1 : ℝ) at hm
        simp only [reduceCtorEq, ↓reduceIte, radius, add_zero] at hm
        exact hm.not_ge (one_div_le_one_div_of_le (by positivity)
          (add_le_add_left (Nat.cast_le.mpr hlt.le) 1))
    · refine ⟨(point n a).radius, by unfold radius; positivity, ?_⟩
      intro y hy
      rw [Metric.mem_ball] at hy
      change (if y = point n a then 0 else y.radius + (point n a).radius) <
        (point n a).radius at hy
      split at hy
      · rwa [‹y = point n a›]
      · exact (hy.not_ge (le_add_of_nonneg_left (radius_nonneg y))).elim

end Fan

/-! ## The tree of finite and infinite words -/

/-- Infinite sequences label the branches. -/
abbrev Branch := ℕ → ℕ

/-- Finite words form a countable set. -/
abbrev Word := Σ n : ℕ, Fin n → ℕ

/-- The initial word of length `n`. -/
def initial (a : Branch) (n : ℕ) : Word := ⟨n, fun i ↦ a i⟩

/-- The underlying tree, including its ends. -/
inductive Tree where
  | branch (a : Branch)
  | node (s : Word)

namespace Tree

/-- Use positive numbers to encode letters and zero as padding after the end. -/
def code : Tree → ℕ → ℕ
  | branch a, i => a i + 1
  | node ⟨n, w⟩, i => if h : i < n then w ⟨i, h⟩ + 1 else 0

/-- The padding determines the length and the other coordinates recover the letters. -/
theorem code_injective : Injective code := by
  rintro (a | ⟨n, w⟩) (b | ⟨m, v⟩) h
  · exact congrArg branch (funext fun i ↦ Nat.succ.inj (congrFun h i))
  · simpa [code] using congrFun h m
  · simpa [code] using congrFun h n
  · obtain hlt | rfl | hgt := lt_trichotomy n m
    · simpa [code, hlt] using congrFun h n
    · have hw : w = v := by
        funext i
        simpa [code, i.isLt] using congrFun h i
      rw [hw]
    · simpa [code, hgt] using congrFun h m

/-- Give the tree the topology of coordinatewise convergence of its codes. -/
instance : TopologicalSpace Tree := induced code inferInstance

/-- The code map is an embedding. -/
theorem embedding_code : IsEmbedding code := ⟨⟨rfl⟩, code_injective⟩

instance : MetrizableSpace Tree := embedding_code.metrizableSpace

/-- The successive prefixes of a branch converge to it. -/
theorem tendsto_initial (a : Branch) :
    Tendsto (fun n ↦ node (initial a n)) atTop (𝓝 (branch a)) := by
  rw [embedding_code.toIsInducing.tendsto_nhds_iff, tendsto_pi_nhds]
  intro i
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_gt_atTop i] with n hn
  simp [code, initial, hn]

end Tree

open Op0419.Tree

/-! ## The quotient -/

/-- A word fan has as labels the branches extending that word. -/
abbrev Extensions (s : Word) := {a : Branch // initial a s.1 = s}

/-- The disjoint sum of the tree, the branch fans and the word fans. -/
abbrev Source := Tree ⊕ (Σ _a : Branch, Fan ℕ) ⊕ (Σ s : Word, Fan (Extensions s))

/-- The sum is metrizable even though its family of components is uncountable. -/
theorem source_metrizable : MetrizableSpace Source := by
  let : MetricSpace Tree := metrizableSpaceMetric Tree
  let : MetricSpace (Σ _a : Branch, Fan ℕ) := Metric.Sigma.metricSpace
  let : MetricSpace (Σ s : Word, Fan (Extensions s)) := Metric.Sigma.metricSpace
  let : MetricSpace ((Σ _a : Branch, Fan ℕ) ⊕ (Σ s : Word, Fan (Extensions s))) :=
    Metric.metricSpaceSum
  let : MetricSpace Source := Metric.metricSpaceSum
  infer_instance

/-- A tree point is shared with one fan centre. A leaf is shared by two fans. -/
inductive Target where
  | base (t : Tree)
  | leaf (a : Branch) (n k : ℕ)

open Target

/-- Glue the leaf at level `n` with label `k` of branch `a` to the leaf at level
`k` with label `a` of its prefix of length `n`. -/
def glue : Source → Target
  | .inl t => base t
  | .inr (.inl ⟨a, .centre⟩) => base (branch a)
  | .inr (.inl ⟨a, .point n k⟩) => leaf a n k
  | .inr (.inr ⟨s, .centre⟩) => base (node s)
  | .inr (.inr ⟨s, .point k a⟩) => leaf a.val s.1 k

/-- First representative of each point. -/
def firstCopy : Target → Source
  | base t => .inl t
  | leaf a n k => .inr (.inl ⟨a, .point n k⟩)

/-- Second representative of each point. -/
def secondCopy : Target → Source
  | base (branch a) => .inr (.inl ⟨a, .centre⟩)
  | base (node s) => .inr (.inr ⟨s, .centre⟩)
  | leaf a n k => .inr (.inr ⟨initial a n, .point k ⟨a, rfl⟩⟩)

/-- Both copies represent the given point. -/
theorem copies_glue (y : Target) : glue (firstCopy y) = y ∧ glue (secondCopy y) = y := by
  rcases y with (a | s) | ⟨a, n, k⟩ <;> exact ⟨rfl, rfl⟩

/-- Each fibre consists of the two representatives. -/
theorem fibre (y : Target) : glue ⁻¹' {y} = {firstCopy y, secondCopy y} := by
  ext x
  change glue x = y ↔ x = firstCopy y ∨ x = secondCopy y
  constructor
  · rintro rfl
    rcases x with t | (⟨a, _ | ⟨n, k⟩⟩ | ⟨s, _ | ⟨k, ⟨a, ha⟩⟩⟩)
    · exact Or.inl rfl
    · exact Or.inr rfl
    · exact Or.inl rfl
    · exact Or.inr rfl
    · right
      obtain ⟨n, w⟩ := s
      change (⟨n, fun i ↦ a i⟩ : Word) = ⟨n, w⟩ at ha
      have hw : (fun i : Fin n ↦ a i) = w := by simpa using ha
      subst w
      rfl
  · rintro (rfl | rfl)
    · exact (copies_glue y).1
    · exact (copies_glue y).2

/-- The two representatives lie in distinct summands. -/
theorem ncard_fibre (y : Target) : (glue ⁻¹' {y}).ncard = 2 := by
  rw [fibre]
  apply ncard_pair
  rcases y with (a | s) | ⟨a, n, k⟩ <;> simp [firstCopy, secondCopy]

/-- The quotient topology. -/
instance : TopologicalSpace Target := coinduced glue inferInstance

/-- The quotient has separable fibres. -/
theorem fibre_separable (y : Target) : SeparableSpace (glue ⁻¹' {y}) := by
  rw [fibre]
  infer_instance

/-- The natural map is a quotient map. -/
theorem quotient_glue : IsQuotientMap glue :=
  ⟨⟨rfl⟩, fun y ↦ ⟨firstCopy y, (copies_glue y).1⟩⟩

/-- Open sets are open on the tree and contain the tails required by both kinds of fan. -/
theorem isOpen_target {U : Set Target} :
    IsOpen U ↔ IsOpen (base ⁻¹' U) ∧
      (∀ a, base (branch a) ∈ U → ∀ᶠ n in atTop, ∀ k, leaf a n k ∈ U) ∧
      (∀ s : Word, base (node s) ∈ U →
        ∀ᶠ k in atTop, ∀ a : Extensions s, leaf a.val s.1 k ∈ U) := by
  change IsOpen (glue ⁻¹' U) ↔ _
  simp only [isOpen_sum_iff, isOpen_sigma_iff, Fan.isOpen_iff, mem_preimage, glue]
  rfl

/-- The inclusion of the tree into the quotient is continuous. -/
theorem continuous_base : Continuous base :=
  continuous_def.mpr fun _ hU ↦ (isOpen_target.mp hU).1

/-- Sending a leaf to the corresponding word gives a retraction to the tree. -/
def project : Target → Tree
  | base t => t
  | leaf a n _ => node (initial a n)

/-- The projection is continuous since the words along a branch converge to it. -/
theorem continuous_project : Continuous project := by
  refine continuous_def.mpr fun U hU ↦ isOpen_target.mpr ⟨hU, ?_, ?_⟩
  · intro a ha
    filter_upwards [(tendsto_initial a).eventually (hU.mem_nhds ha)] with n hn
    exact fun _ ↦ hn
  · intro s hs
    refine Eventually.of_forall fun k a ↦ ?_
    change node (initial a.val s.1) ∈ U
    rwa [a.property]

/-- Each leaf is isolated, and its preimage is a closed pair in the metric domain. -/
theorem clopen_leaf (a : Branch) (n k : ℕ) : IsClopen ({leaf a n k} : Set Target) := by
  constructor
  · have := source_metrizable
    apply (isClosed_coinduced (f := glue)).mpr
    rw [fibre]
    exact (Set.finite_singleton _).insert _ |>.isClosed
  · refine isOpen_target.mpr ⟨?_, ?_, ?_⟩
    · convert isOpen_empty (X := Tree)
      ext
      simp
    · simp
    · simp

/-- Distinct tree points can be separated using the projection, and leaves are clopen. -/
instance : T2Space Target where
  t2 := by
    rintro (x | ⟨a, n, k⟩) y h
    · rcases y with y | ⟨b, m, l⟩
      · obtain ⟨U, V, hU, hV, hx, hy, hd⟩ := t2_separation
          (show x ≠ y from fun he ↦ h (congrArg base he))
        exact ⟨_, _, hU.preimage continuous_project, hV.preimage continuous_project,
          hx, hy, hd.preimage project⟩
      · have hc := clopen_leaf b m l
        exact ⟨_, _, hc.isClosed.isOpen_compl, hc.isOpen, h, rfl, disjoint_compl_left⟩
    · have hc := clopen_leaf a n k
      exact ⟨_, _, hc.isOpen, hc.isClosed.isOpen_compl, rfl, h.symm, disjoint_compl_right⟩

/-! ## The compact subsets that must lift -/

/-- The `n`th row converges to the word of length `n`. -/
theorem tendsto_row (a : Branch) (n : ℕ) :
    Tendsto (leaf a n) atTop (𝓝 (base (node (initial a n)))) := by
  refine tendsto_nhds.mpr fun U hU hs ↦ ?_
  filter_upwards [(isOpen_target.mp hU).2.2 (initial a n) hs] with k hk
  exact hk ⟨a, rfl⟩

/-- One row with its limit. -/
def row (a : Branch) (n : ℕ) : Set Target :=
  insert (base (node (initial a n))) (range (leaf a n))

/-- A branch together with all its rows and their limits. -/
def branchSet (a : Branch) : Set Target := insert (base (branch a)) (⋃ n, row a n)

/-- Each branch and all its rows together form a countable set. -/
theorem countable_branchSet (a : Branch) : (branchSet a).Countable :=
  (countable_iUnion fun n ↦ (countable_range (leaf a n)).insert _).insert _

/-- Every neighbourhood of a branch contains all but finitely many whole rows. -/
theorem eventually_row_subset {U : Set Target} (hU : IsOpen U)
    {a : Branch} (ha : base (branch a) ∈ U) : ∀ᶠ n in atTop, row a n ⊆ U := by
  obtain ⟨ht, hb, _⟩ := isOpen_target.mp hU
  filter_upwards [(tendsto_initial a).eventually (ht.mem_nhds ha), hb a ha] with n hn hk
  exact insert_subset hn (range_subset_iff.mpr hk)

/-- A single member of an open cover takes care of the tail of the rows, and
each of the finitely many remaining rows is a convergent sequence with its limit. -/
theorem isCompact_branchSet (a : Branch) : IsCompact (branchSet a) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun {ι} U hU hcover ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (mem_insert _ _))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (eventually_row_subset (hU i) hi)
  have hc : IsCompact (⋃ n ∈ Iio N, row a n) :=
    (finite_Iio N).isCompact_biUnion fun n _ ↦ (tendsto_row a n).isCompact_insert_range
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U hU (by
    intro x hx
    obtain ⟨n, _, hn⟩ := mem_iUnion₂.mp hx
    exact hcover (mem_insert_of_mem _ (mem_iUnion.mpr ⟨n, hn⟩)))
  refine ⟨insert i t, ?_⟩
  rintro x (rfl | hx)
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hi⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hx
  rcases lt_or_ge n N with h | h
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp (ht (mem_iUnion₂.mpr ⟨n, h, hn⟩))
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hxj⟩
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hN n h hn⟩

/-! ## What a compact lift implies -/

variable {Z : Type*} [TopologicalSpace Z]

/-- The part of the domain over the finite words. -/
def overWords (g : Z → Target) : Set Z := ⋃ s : Word, g ⁻¹' {base (node s)}

/-- Only the fibres over the finite words are needed for separability. -/
theorem separable_overWords {g : Z → Target}
    (hs : ∀ s, SeparableSpace (g ⁻¹' {base (node s)})) : IsSeparable (overWords g) :=
  IsSeparable.iUnion fun _ ↦ IsSeparable.of_subtype _

/-- A lift point over `a` sees leaves of `a` at arbitrarily high levels in
the image of every open neighbourhood. -/
def SeesLeaves (g : Z → Target) (a : Branch) (v : Z) : Prop :=
  ∀ U : Set Z, IsOpen U → v ∈ U → ∀ N : ℕ,
    ∃ n ≥ N, ∃ k, leaf a n k ∈ g '' U

/-- First take a subsequential limit in each row, then take a subsequential limit
of those limits. The first limits are over finite words and the last is over the branch. -/
theorem lift_point [FirstCountableTopology Z] {g : Z → Target} (hg : Continuous g)
    {a : Branch} {L : Set Z} (hL : IsCompact L) (he : g '' L = branchSet a) :
    ∃ v ∈ closure (overWords g), g v = base (branch a) ∧ SeesLeaves g a v := by
  have hleaf (n k : ℕ) : leaf a n k ∈ g '' L := by
    rw [he]
    exact mem_insert_of_mem _ (mem_iUnion.mpr
      ⟨n, mem_insert_of_mem _ (mem_range_self k)⟩)
  choose u hu hgu using hleaf
  choose w hw φ hφ ht using fun n ↦ hL.tendsto_subseq (hu n)
  have hgw (n : ℕ) : g (w n) = base (node (initial a n)) := by
    apply tendsto_nhds_unique (hg.continuousAt.tendsto.comp (ht n))
    apply ((tendsto_row a n).comp (hφ n).tendsto_atTop).congr'
    exact Eventually.of_forall fun k ↦ (hgu n (φ n k)).symm
  obtain ⟨v, _, ψ, hψ, hv⟩ := hL.tendsto_subseq hw
  refine ⟨v, mem_closure_of_tendsto hv ?_, ?_, ?_⟩
  · exact Eventually.of_forall fun j ↦ mem_iUnion.mpr ⟨initial a (ψ j), hgw (ψ j)⟩
  · apply tendsto_nhds_unique (hg.continuousAt.tendsto.comp hv)
    apply ((continuous_base.continuousAt.tendsto.comp (tendsto_initial a)).comp
      hψ.tendsto_atTop).congr'
    exact Eventually.of_forall fun j ↦ (hgw (ψ j)).symm
  · intro U hU hvU N
    obtain ⟨j, hj, hwj⟩ := ((hψ.tendsto_atTop.eventually (eventually_ge_atTop N)).and
      (hv.eventually (hU.mem_nhds hvU))).exists
    obtain ⟨k, hk⟩ := ((ht (ψ j)).eventually (hU.mem_nhds hwj)).exists
    exact ⟨ψ j, hj, φ (ψ j) k, _, hk, hgu _ _⟩

/-! ## An obstruction to convergence in the quotient -/

/-- If a sequence eventually avoids a given value, the corresponding subsequence
of levels is bounded. -/
theorem eventually_avoid {α : Type} {b : ℕ → α} {a : α}
    (hb : ∀ᶠ j in atTop, b j ≠ a) (n : ℕ → ℕ) :
    ∀ᶠ r in atTop, ∀ j, b j = a → n j ≠ r := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp hb
  obtain ⟨M, hM⟩ := ((finite_Iio N).image n).bddAbove
  filter_upwards [eventually_gt_atTop M] with r hr
  intro j hj
  have hjN : j < N := lt_of_not_ge fun h ↦ hN j h hj
  exact (lt_of_le_of_lt (hM (mem_image_of_mem n hjN)) hr).ne

/-- A sequence of leaves eventually avoiding each branch and each level has
closed range. Its preimage meets each fan in only finitely many points. -/
theorem closed_leaves {b : ℕ → Branch} {n : ℕ → ℕ}
    (hb : ∀ a, ∀ᶠ j in atTop, b j ≠ a) (hn : Tendsto n atTop atTop) (k : ℕ → ℕ) :
    IsClosed (range fun j ↦ leaf (b j) (n j) (k j)) := by
  rw [← isOpen_compl_iff, isOpen_target]
  refine ⟨?_, ?_, ?_⟩
  · convert isOpen_univ (X := Tree)
    ext
    simp
  · intro a _
    filter_upwards [eventually_avoid (hb a) n] with r hr
    rintro l ⟨j, hj⟩
    obtain ⟨hja, hjr, _⟩ := leaf.inj hj
    exact hr j hja hjr
  · intro s _
    filter_upwards [eventually_avoid (hn.eventually (eventually_ne_atTop s.1)) k] with r hr
    rintro a ⟨j, hj⟩
    obtain ⟨_, hjs, hjr⟩ := leaf.inj hj
    exact hr j hjs hjr

/-- Any family of points over the branches that see the corresponding leaves
is discrete. Otherwise one point would be the limit of a sequence of other points
in the family. Moving the terms by a vanishing distance would give a sequence
mapping to a closed set of leaves with its limit over a branch. -/
theorem discrete_lifts [MetrizableSpace Z] {g : Z → Target} (hg : Continuous g)
    (v : Branch → Z) (hv : ∀ a, g (v a) = base (branch a))
    (hsee : ∀ a, SeesLeaves g a (v a)) : DiscreteTopology (range v) := by
  let : MetricSpace Z := metrizableSpaceMetric Z
  apply discreteTopology_subtype_iff'.mpr
  rintro _ ⟨a, rfl⟩
  refine ⟨(closure (range v \ {v a}))ᶜ, isClosed_closure.isOpen_compl,
    eq_singleton_iff_unique_mem.mpr ⟨⟨?_, mem_range_self a⟩, ?_⟩⟩
  · intro h
    obtain ⟨u, hu, ht⟩ := mem_closure_iff_seq_limit.mp h
    choose b hb using fun j ↦ (hu j).1
    have havoid (c : Branch) : ∀ᶠ j in atTop, b j ≠ c := by
      by_cases hc : v a = v c
      · exact Eventually.of_forall fun j hj ↦ (hu j).2
          ((hb j).symm.trans ((congrArg v hj).trans hc.symm))
      filter_upwards [ht.eventually_ne hc] with j hj
      exact fun he ↦ hj ((hb j).symm.trans (congrArg v he))
    have hnear (j : ℕ) : ∃ n ≥ j, ∃ k,
        leaf (b j) n k ∈ g '' Metric.ball (u j) (1 / (j + 1 : ℝ)) :=
      hsee (b j) _ Metric.isOpen_ball ((hb j).symm ▸ Metric.mem_ball_self (by positivity)) j
    choose n hn k z hz he using hnear
    have hzt : Tendsto z atTop (𝓝 (v a)) := by
      refine ht.congr_dist (tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds
        tendsto_one_div_add_atTop_nhds_zero_nat (fun _ ↦ dist_nonneg) ?_)
      exact fun j ↦ (Metric.mem_ball'.mp (hz j)).le
    have hclosed := closed_leaves havoid (tendsto_atTop_mono hn tendsto_id) k
    obtain ⟨j, hj⟩ := hclosed.mem_of_tendsto (hg.continuousAt.tendsto.comp hzt)
      (Eventually.of_forall fun j ↦ ⟨j, (he j).symm⟩)
    rw [hv a] at hj
    contradiction
  · rintro x ⟨hx, hxr⟩
    by_contra hne
    exact hx (subset_closure ⟨hxr, hne⟩)

/-- Cantor's diagonal argument for the set of branches. -/
theorem uncountable_branches : ¬ Countable Branch := by
  intro h
  obtain ⟨f, hf⟩ := exists_surjective_nat Branch
  obtain ⟨n, hn⟩ := hf fun i ↦ f i i + 1
  exact (Nat.ne_of_lt (Nat.lt_succ_self (f n n))) (congrFun hn n)

/-- No continuous map from a metrizable space with separable fibres over the
words can lift all the compact branch sets. -/
theorem not_all_lifts [MetrizableSpace Z] {g : Z → Target} (hg : Continuous g)
    (hs : ∀ s, SeparableSpace (g ⁻¹' {base (node s)})) :
    ¬ ∀ a, ∃ L : Set Z, IsCompact L ∧ g '' L = branchSet a := by
  intro hlift
  choose L hL he using hlift
  choose v hmem hv hsee using fun a ↦ lift_point hg (hL a) (he a)
  have hsep : IsSeparable (range v) :=
    (separable_overWords hs).closure.mono (range_subset_iff.mpr hmem)
  have := discrete_lifts hg v hv hsee
  have : Countable (range v) := separableSpace_iff_countable.mp hsep.separableSpace
  have hinj : Injective v := by
    intro a b h
    exact branch.inj (base.inj ((hv a).symm.trans ((congrArg g h).trans (hv b))))
  exact uncountable_branches (rangeFactorization_injective.mpr hinj).countable

/-- In fact, even countable compact sets cannot all be lifted by such a map. -/
theorem not_countableCompactCovering [MetrizableSpace Z] (g : Z → Target)
    (hs : ∀ y, SeparableSpace (g ⁻¹' {y})) : ¬ IsCountableCompactCovering g := by
  intro h
  exact not_all_lifts h.1 (fun _ ↦ hs _) fun a ↦
    h.2.2 _ (isCompact_branchSet a) (countable_branchSet a)

/-- The Michael–Nagami question on compact-covering quotient s-images has a
negative answer. -/
theorem not_michaelNagamiQuotientSImageCompactCovering :
    ¬ MichaelNagamiQuotientSImageCompactCovering := by
  intro h
  obtain ⟨Z, t, g, hm, _, hc, hs⟩ := h Target inferInstance
    ⟨Source, inferInstance, glue, source_metrizable, quotient_glue, fibre_separable⟩
  exact not_countableCompactCovering g hs ⟨hc.1, hc.2.1, fun K hK _ ↦ hc.2.2 K hK⟩

/-! ## The regular version of the problem -/

/-- At a tree point, shrink the trace of the neighbourhood to a closed neighbourhood
in the tree and intersect the original set with its inverse image. All omitted points
of that inverse image are isolated leaves, so the intersection is closed. -/
instance : RegularSpace Target := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  rintro (x | ⟨a, n, k⟩) U hU
  · obtain ⟨C, hC, hCc, hCU⟩ := exists_mem_nhds_isClosed_subset
      (continuous_base.continuousAt.preimage_mem_nhds hU)
    have hp : project ⁻¹' C ∈ 𝓝 (base x) :=
      continuous_project.continuousAt.preimage_mem_nhds hC
    refine ⟨_, inter_mem hU hp, ?_, inter_subset_left⟩
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    rintro (y | ⟨b, m, l⟩) hy
    · have hyC : base y ∈ project ⁻¹' Cᶜ := fun hc ↦ hy ⟨hCU hc, hc⟩
      exact mem_of_superset ((hCc.isOpen_compl.preimage continuous_project).mem_nhds hyC)
        (fun _ hz hz' ↦ hz hz'.2)
    · exact mem_of_superset ((clopen_leaf b m l).isOpen.mem_nhds rfl) (singleton_subset_iff.mpr hy)
  · have hc := clopen_leaf a n k
    exact ⟨_, hc.isOpen.mem_nhds rfl, hc.isClosed, singleton_subset_iff.mpr (mem_of_mem_nhds hU)⟩

/-- Each two-point fibre is compact. -/
theorem compact_fibre (y : Target) : IsCompact (glue ⁻¹' {y}) := by
  rw [fibre]
  exact isCompact_singleton.insert _

open Opit2Ch57To70

/-- Lin's Question 2(b) (TBE-OP-3079) has a negative answer even for two-point fibres. -/
theorem not_linRegularQuotientCompactImageIsCompactCoveringSImage :
    ¬ LinRegularQuotientCompactImageIsCompactCoveringSImage := by
  intro h
  obtain ⟨Z, t, g, hm, hc, hs⟩ := h Target inferInstance inferInstance
    ⟨Source, inferInstance, glue, source_metrizable, quotient_glue, compact_fibre⟩
  exact not_all_lifts hc.1 (fun _ ↦ hs _) fun a ↦ hc.2.2 _ (isCompact_branchSet a)

/-- Lin's Question 2(a) (TBE-OP-3078) also fails since compact metrizable fibres are separable. -/
theorem not_linRegularQuotientCompactImageIsCompactCoveringCompact :
    ¬ LinRegularQuotientCompactImageIsCompactCoveringCompact := by
  intro h
  apply not_linRegularQuotientCompactImageIsCompactCoveringSImage
  intro Y t hr h₂ hq
  obtain ⟨Z, tz, g, hm, hc, hf⟩ := h Y hr h₂ hq
  exact ⟨Z, tz, g, hm, hc, fun y ↦ (hf y).isSeparable.separableSpace⟩

end TopologyByExample.OpenProblems.Solutions.Op0419

end
end
end _Consolidated_008

-- Source: TbeOp0648.lean
section _Consolidated_009

/-!
# Dense metrizable subspaces of monotonically monolithic compacta

These are the questions of V. V. Tkachuk, *Lifting the Collins–Roscoe property by condensations*,
Questions 4.8–4.10. We use the finite-set characterization and the Collins–Roscoe implication
of G. Gruenhage, *Monotonically monolithic spaces, Corson compacts, and D-spaces*, §3.

Successively refine disjoint open families with dense union. Each open carries finitely many
marks, including the marks of its ancestors. At step `n` its children decide the first `n + 1`
closed network sets for every subset of those marks. At points reached by all levels the
resulting opens form a neighborhood base. Under the countable chain condition the marks give
a countable dense subset and hence a countable network on the whole compactum.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace Filter
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0648

variable {X : Type*} [TopologicalSpace X]

/-- Any nonempty open set has a smaller one on whose closure finitely many closed-set
membership tests are constant. -/
private theorem refine_open [RegularSpace X] {ι : Type*} (C : ι → Set X) (s : Finset ι)
    {W : Set X} (ho : IsOpen W) (hne : W.Nonempty) :
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ closure V ⊆ W ∧
      ∀ i ∈ s, (closure V ∩ closure (C i)).Nonempty → V ⊆ closure (C i) := by
  classical
  induction s using Finset.induction_on generalizing W with
  | empty =>
    obtain ⟨x, hx⟩ := hne
    obtain ⟨K, hxK, hK, hKW⟩ := exists_mem_nhds_isClosed_subset (ho.mem_nhds hx)
    exact ⟨interior K, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.2 hxK⟩,
      (closure_minimal interior_subset hK).trans hKW, by simp⟩
  | @insert i s _ ih =>
    by_cases h : W ⊆ closure (C i)
    · obtain ⟨V, hVo, hVn, hVW, hV⟩ := ih ho hne
      refine ⟨V, hVo, hVn, hVW, fun j hj hhit ↦ ?_⟩
      rcases Finset.mem_insert.1 hj with rfl | hj
      · exact subset_closure.trans (hVW.trans h)
      · exact hV j hj hhit
    obtain ⟨x, hx, hxc⟩ := not_subset.1 h
    obtain ⟨V, hVo, hVn, hVW, hV⟩ :=
      ih (ho.inter isClosed_closure.isOpen_compl) ⟨x, hx, hxc⟩
    refine ⟨V, hVo, hVn, hVW.trans inter_subset_left, fun j hj hhit ↦ ?_⟩
    rcases Finset.mem_insert.1 hj with rfl | hj
    · obtain ⟨y, hy, hyC⟩ := hhit
      exact ((hVW hy).2 hyC).elim
    · exact hV j hj hhit

/-- A family refining every nonempty open set has a disjoint subfamily with dense union. -/
private theorem dense_disjoint {S : Set (Set X)}
    (href : ∀ W : Set X, IsOpen W → W.Nonempty → ∃ V ∈ S, V.Nonempty ∧ V ⊆ W) :
    ∃ M ⊆ S, M.PairwiseDisjoint id ∧ Dense (⋃₀ M) := by
  obtain ⟨M, ⟨hMS, hdis⟩, hmax⟩ :=
    zorn_subset {M : Set (Set X) | M ⊆ S ∧ M.PairwiseDisjoint id} fun c hc hchain ↦ by
      refine ⟨⋃₀ c, ⟨sUnion_subset fun T hT ↦ (hc hT).1, ?_⟩,
        fun T hT ↦ subset_sUnion_of_mem hT⟩
      intro U hU V hV hne
      obtain ⟨T, hT, hUT⟩ := mem_sUnion.1 hU
      obtain ⟨R, hR, hVR⟩ := mem_sUnion.1 hV
      rcases hchain.total hT hR with h | h
      · exact (hc hR).2 (h hUT) hVR hne
      · exact (hc hT).2 hUT (h hVR) hne
  refine ⟨M, hMS, hdis, dense_iff_inter_open.2 fun W ho hne ↦ ?_⟩
  obtain ⟨V, hVS, ⟨x, hx⟩, hVW⟩ := href W ho hne
  by_contra hmiss
  have hadd : (insert V M).PairwiseDisjoint id := by
    rw [pairwiseDisjoint_insert]
    refine ⟨hdis, fun U hU _ ↦ disjoint_left.2 fun y hy hyU ↦ ?_⟩
    exact hmiss ⟨y, hVW hy, mem_sUnion.2 ⟨U, hU, hyU⟩⟩
  have hVM : V ∈ M := hmax ⟨insert_subset hVS hMS, hadd⟩ (subset_insert V M) (mem_insert V M)
  exact hmiss ⟨x, hVW hx, mem_sUnion.2 ⟨V, hVM, hx⟩⟩

/-- The finite labels keep track of the points marked so far along each branch. -/
private structure Level (X : Type*) [TopologicalSpace X] where
  cells : Set (Set X)
  opened : ∀ U ∈ cells, IsOpen U
  disjoint : cells.PairwiseDisjoint id
  dense : Dense (⋃₀ cells)
  marks : cells → Finset X
  hit : ∀ U : cells, (U.val ∩ (marks U : Set X)).Nonempty

private theorem Level.unique (L : Level X) {U V : L.cells} {x : X}
    (hx : x ∈ U.val) (hy : x ∈ V.val) : U = V :=
  Subtype.ext (L.disjoint.elim U.property V.property fun h ↦ disjoint_left.1 h hx hy)

private noncomputable def root (X : Type*) [TopologicalSpace X] : Level X where
  cells := {U | U = univ ∧ U.Nonempty}
  opened := by rintro U ⟨rfl, _⟩; exact isOpen_univ
  disjoint := by rintro U ⟨rfl, _⟩ V ⟨rfl, _⟩ h; exact (h rfl).elim
  dense := fun x ↦ subset_closure <| mem_sUnion.2 ⟨univ, ⟨rfl, ⟨x, trivial⟩⟩, trivial⟩
  marks := fun U ↦ {U.property.2.choose}
  hit := fun U ↦ ⟨_, U.property.2.choose_spec, Finset.mem_singleton_self _⟩

/-- A child lies inside its parent and decides all currently scheduled tests. -/
private def Child (N : Finset X → ℕ → Set X) (n : ℕ) (L : Level X)
    (V : Set X) (U : L.cells) : Prop :=
  closure V ⊆ U.val ∧ ∀ F ⊆ L.marks U, ∀ i ≤ n,
    (closure V ∩ closure (N F i)).Nonempty → V ⊆ closure (N F i)

private def Step (N : Finset X → ℕ → Set X) (n : ℕ) (L M : Level X) : Prop :=
  ∀ V : M.cells, ∃ U : L.cells, Child N n L V.val U ∧ L.marks U ⊆ M.marks V

private theorem next_level [RegularSpace X] (N : Finset X → ℕ → Set X) (n : ℕ) (L : Level X) :
    ∃ M : Level X, Step N n L M := by
  classical
  let S : Set (Set X) := {V | IsOpen V ∧ V.Nonempty ∧ ∃ U, Child N n L V U}
  have href : ∀ W : Set X, IsOpen W → W.Nonempty → ∃ V ∈ S, V.Nonempty ∧ V ⊆ W := by
    intro W ho hne
    obtain ⟨x, hx, hxc⟩ := L.dense.inter_open_nonempty W ho hne
    obtain ⟨T, hT, hxT⟩ := mem_sUnion.1 hxc
    let U : L.cells := ⟨T, hT⟩
    obtain ⟨V, hVo, hVn, hVW, hV⟩ := refine_open (Function.uncurry N)
      ((L.marks U).powerset ×ˢ Finset.range (n + 1))
      (ho.inter (L.opened T hT)) ⟨x, hx, hxT⟩
    refine ⟨V, ⟨hVo, hVn, U, hVW.trans inter_subset_right, ?_⟩,
      hVn, subset_closure.trans (hVW.trans inter_subset_left)⟩
    intro F hF i hi
    exact hV (F, i) (Finset.mem_product.2
      ⟨Finset.mem_powerset.2 hF, Finset.mem_range.2 (Nat.lt_succ_of_le hi)⟩)
  obtain ⟨M, hMS, hdis, hdense⟩ := dense_disjoint href
  choose parent hp using fun V : M ↦ (hMS V.property).2.2
  choose a ha using fun V : M ↦ (hMS V.property).2.1
  refine ⟨⟨M, fun _ h ↦ (hMS h).1, hdis, hdense,
      fun V ↦ insert (a V) (L.marks (parent V)),
      fun V ↦ ⟨a V, ha V, Finset.mem_insert_self _ _⟩⟩,
    fun V ↦ ⟨parent V, hp V, Finset.subset_insert _ _⟩⟩

private theorem levels [RegularSpace X] (N : Finset X → ℕ → Set X) :
    ∃ L : ℕ → Level X, ∀ n, Step N n (L n) (L (n + 1)) := by
  choose grow hg using next_level N
  let L : ℕ → Level X := Nat.rec (root X) grow
  exact ⟨L, fun n ↦ hg n (L n)⟩

/-- Enumerated tests whose closures give external networks for the closures of arbitrary sets. -/
private def Networks (N : Finset X → ℕ → Set X) : Prop :=
  ∀ A : Set X, ∀ x ∈ closure A, ∀ W ∈ 𝓝 x, ∃ F : Finset X, (F : Set X) ⊆ A ∧
    ∃ i, x ∈ closure (N F i) ∧ closure (N F i) ⊆ W

private theorem networks [RegularSpace X] (h : TkachukCpVol4.IsMonotonicallyMonolithic X) :
    ∃ N : Finset X → ℕ → Set X, Networks N := by
  obtain ⟨G, hc, he⟩ := h
  choose N hN using fun F ↦ countable_iff_exists_subset_range.1 (hc F)
  refine ⟨N, fun A x hx W hW ↦ ?_⟩
  obtain ⟨K, hxK, hK, hKW⟩ := exists_mem_nhds_isClosed_subset hW
  obtain ⟨C, hC, hxc, hCK⟩ :=
    he A x hx (interior K) isOpen_interior (mem_interior_iff_mem_nhds.2 hxK)
  obtain ⟨F, hF⟩ := mem_iUnion.1 hC
  obtain ⟨i, rfl⟩ := hN F.val hF
  exact ⟨F.val, F.property, i, subset_closure hxc,
    (closure_minimal (hCK.trans interior_subset) hK).trans hKW⟩

/-- Compactness supplies a point both in every branch closure and in the closure of
the marks. Each neighborhood of this point contains an entire branch member. -/
private theorem branch_basis [CompactSpace X] [T2Space X]
    {N : Finset X → ℕ → Set X} (hN : Networks N)
    {L : ℕ → Level X} (hs : ∀ n, Step N n (L n) (L (n + 1)))
    (U : ∀ n, (L n).cells) {x : X} (hx : ∀ n, x ∈ (U n).val) :
    ∀ W ∈ 𝓝 x, ∃ n, (U n).val ⊆ W := by
  let B (n : ℕ) : Finset X := (L n).marks (U n)
  let A : Set X := ⋃ n, (B n : Set X)
  have hstep (n : ℕ) : Child N n (L n) (U (n + 1)).val (U n) ∧ B n ⊆ B (n + 1) := by
    obtain ⟨V, hV, hm⟩ := hs n (U (n + 1))
    have heq := (L n).unique (hV.1 (subset_closure (hx (n + 1)))) (hx n)
    subst V
    exact ⟨hV, hm⟩
  have hmono : Monotone B := monotone_nat_of_le_succ fun n ↦ (hstep n).2
  let K (n : ℕ) := closure A ∩ closure (U n).val
  have hclosed (n : ℕ) : IsClosed (K n) := isClosed_closure.inter isClosed_closure
  have hne (n : ℕ) : (K n).Nonempty := by
    obtain ⟨a, ha, haB⟩ := (L n).hit (U n)
    exact ⟨a, subset_closure (mem_iUnion.2 ⟨n, haB⟩), subset_closure ha⟩
  obtain ⟨p, hp⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed K
    (fun n ↦ inter_subset_inter_right _ ((hstep n).1.1.trans subset_closure))
    hne (hclosed 0).isCompact hclosed
  have hb (W : Set X) (hW : W ∈ 𝓝 p) : ∃ n, (U n).val ⊆ W := by
    obtain ⟨F, hF, i, hpi, hiW⟩ := hN A p (mem_iInter.1 hp 0).1 W hW
    have he : ∀ᶠ n in atTop, ∀ a ∈ F, a ∈ B n := by
      refine (eventually_all_finset F).2 fun a ha ↦ ?_
      obtain ⟨m, hm⟩ := mem_iUnion.1 (hF ha)
      exact (eventually_ge_atTop m).mono fun _ hmn ↦ hmono hmn hm
    obtain ⟨n, hFn, hin⟩ := (he.and (eventually_ge_atTop i)).exists
    exact ⟨n + 1, ((hstep n).1.2 F (fun _ ↦ hFn _) i hin
      ⟨p, (mem_iInter.1 hp (n + 1)).2, hpi⟩).trans hiW⟩
  have heq : p = x := by
    by_contra h
    obtain ⟨n, hn⟩ := hb {x}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds h)
    exact hn (hx n) rfl
  exact heq ▸ hb

private def core (L : ℕ → Level X) : Set X := ⋂ n, ⋃₀ (L n).cells

private theorem dense_core [BaireSpace X] (L : ℕ → Level X) : Dense (core L) :=
  dense_iInter_of_isOpen (fun n ↦ isOpen_sUnion (L n).opened) (fun n ↦ (L n).dense)

private theorem exists_branch {L : ℕ → Level X} (x : core L) (n : ℕ) :
    ∃ U : (L n).cells, x.val ∈ U.val := by
  obtain ⟨U, hU, hx⟩ := mem_sUnion.1 (mem_iInter.1 x.property n)
  exact ⟨⟨U, hU⟩, hx⟩

/-- On the dense intersection, branch coordinates are locally constant. By the basis
property, the coordinate cylinders generate the subspace topology. -/
private theorem core_metrizable [CompactSpace X] [T2Space X]
    {N : Finset X → ℕ → Set X} (hN : Networks N)
    {L : ℕ → Level X} (hs : ∀ n, Step N n (L n) (L (n + 1))) :
    MetrizableSpace (core L) := by
  choose U hU using exists_branch (L := L)
  let code : core L → ℕ → WithDiscreteTopology (Set X) :=
    fun x n ↦ WithTopology.toTopology ⊥ (U x n).val
  have hc : Continuous code := by
    refine continuous_pi fun n ↦ IsLocallyConstant.continuous ?_
    refine (IsLocallyConstant.iff_eventually_eq _).2 fun x ↦ ?_
    have hopen := ((L n).opened _ (U x n).property).preimage
      (continuous_subtypeVal (p := fun x ↦ x ∈ core L))
    filter_upwards [hopen.mem_nhds (hU x n)] with y hy
    exact congrArg (fun V : (L n).cells ↦ WithTopology.toTopology ⊥ V.val)
      ((L n).unique (hU y n) hy)
  have hi : IsInducing code := by
    refine isInducing_iff_nhds.2 fun x ↦ le_antisymm
      (tendsto_iff_comap.1 (hc.continuousAt (x := x))) ?_
    intro S hS
    obtain ⟨W, hW, hWS⟩ := (mem_nhds_subtype _ _ _).1 hS
    obtain ⟨n, hn⟩ := branch_basis hN hs (U x) (hU x) W hW
    let C : Set (ℕ → WithDiscreteTopology (Set X)) := {f | f n = code x n}
    have ho : IsOpen C := (isOpen_discrete {code x n}).preimage
      (continuous_apply n (A := fun _ : ℕ ↦ WithDiscreteTopology (Set X)))
    refine mem_comap.2 ⟨C, ho.mem_nhds rfl, fun y hy ↦ hWS (hn ?_)⟩
    have heq : (U y n).val = (U x n).val :=
      congrArg WithTopology.ofTopology (show code y n = code x n from hy)
    exact heq ▸ hU y n
  exact hi.isEmbedding.metrizableSpace

/-- The supremum defining cellularity is bounded even before imposing ccc. -/
private theorem countable_cells (hccc : topCellularity X ≤ ℵ₀) (L : Level X) :
    Countable L.cells := by
  apply Cardinal.mk_le_aleph0_iff.1
  refine le_trans (le_csSup ?_ ?_) hccc
  · refine ⟨#(Set X), ?_⟩
    rintro κ ⟨S, _, _, rfl⟩
    exact Cardinal.mk_set_le S
  · exact ⟨L.cells, fun U hU ↦ ⟨L.opened _ hU, (L.hit ⟨U, hU⟩).mono inter_subset_left⟩,
      L.disjoint, rfl⟩

/-- If each level is countable, all the marks together give a countable dense set. -/
private theorem dense_marks [CompactSpace X] [T2Space X]
    {N : Finset X → ℕ → Set X} (hN : Networks N)
    {L : ℕ → Level X} (hs : ∀ n, Step N n (L n) (L (n + 1)))
    (hccc : topCellularity X ≤ ℵ₀) :
    ∃ A : Set X, A.Countable ∧ Dense A := by
  let A : Set X := ⋃ (n : ℕ) (U : (L n).cells), ((L n).marks U : Set X)
  have hc : A.Countable := by
    refine countable_iUnion fun n ↦ ?_
    have := countable_cells hccc (L n)
    exact countable_iUnion fun U ↦ ((L n).marks U).finite_toSet.countable
  refine ⟨A, hc, dense_iff_inter_open.2 fun W ho hne ↦ ?_⟩
  obtain ⟨x, hxW, hx⟩ := (dense_core L).inter_open_nonempty W ho hne
  choose U hU using exists_branch (L := L) ⟨x, hx⟩
  obtain ⟨n, hn⟩ := branch_basis hN hs U hU W (ho.mem_nhds hxW)
  obtain ⟨a, haU, ha⟩ := (L n).hit (U n)
  exact ⟨a, hn haU, mem_iUnion.2 ⟨n, mem_iUnion.2 ⟨U n, ha⟩⟩⟩

/-- A countable dense set supplies countably many closed network sets. Urysohn functions
on disjoint pairs embed the compact space into a countable product of real lines. -/
private theorem metrizable_of_dense [CompactSpace X] [T2Space X]
    {N : Finset X → ℕ → Set X} (hN : Networks N)
    {A : Set X} (hc : A.Countable) (hd : Dense A) : MetrizableSpace X := by
  let S : Set (Finset X) := {F | (F : Set X) ⊆ A}
  have hS : S.Countable := by
    apply Set.Countable.mono _ ((countable_ofPred_finite_subset hc).preimage
      (f := fun F : Finset X ↦ (F : Set X)) Finset.coe_injective)
    intro F hF
    exact ⟨F.finite_toSet, hF⟩
  have := hS.to_subtype
  let I := S × ℕ
  let C (i : I) := closure (N i.1.val i.2)
  let J := {ij : I × I // Disjoint (C ij.1) (C ij.2)}
  choose f hf0 hf1 _ using fun j : J ↦
    exists_continuous_zero_one_of_isClosed isClosed_closure isClosed_closure j.property
  let e : X → J → ℝ := fun x j ↦ f j x
  have he : Continuous e := continuous_pi fun j ↦ (f j).continuous
  have hi : Function.Injective e := by
    intro x y hxy
    by_contra hne
    obtain ⟨U, V, hoU, hoV, hx, hy, hUV⟩ := t2_separation hne
    obtain ⟨F, hF, i, hxi, hiU⟩ := hN A x (hd x) U (hoU.mem_nhds hx)
    obtain ⟨G, hG, k, hyk, hkV⟩ := hN A y (hd y) V (hoV.mem_nhds hy)
    let j : J := ⟨((⟨F, hF⟩, i), (⟨G, hG⟩, k)), hUV.mono hiU hkV⟩
    exact zero_ne_one ((hf0 j hxi).symm.trans ((congrFun hxy j).trans (hf1 j hyk)))
  exact (he.isClosedEmbedding hi).isEmbedding.metrizableSpace

/-- Gruenhage's reduction of the Collins–Roscoe property to monotone monolithicity.
Assign to each finite set the union of its points' families. -/
private theorem of_collinsRoscoe (h : QagtPartQ2.IsCollinsRoscoeSpace X) :
    TkachukCpVol4.IsMonotonicallyMonolithic X := by
  obtain ⟨G, hc, hg⟩ := h
  refine ⟨fun F ↦ ⋃ y ∈ (F : Set X), G y,
    fun F ↦ F.finite_toSet.countable.biUnion fun y _ ↦ hc y, ?_⟩
  intro A x hx U ho hxU
  obtain ⟨V, hVo, hxV, _, hV⟩ := hg x U ho hxU
  obtain ⟨y, hyV, hy⟩ := mem_closure_iff.1 hx V hVo hxV
  obtain ⟨P, hP, hxP, hPU⟩ := hV y hyV
  refine ⟨P, mem_iUnion.2 ⟨⟨{y}, by simpa using hy⟩, ?_⟩, hxP, hPU⟩
  exact mem_iUnion.2 ⟨y, mem_iUnion.2 ⟨Finset.mem_singleton_self _, hP⟩⟩

public section

/-- TBE-OP-0648. A monotonically monolithic ccc compact Hausdorff space is metrizable. -/
theorem ccc_metrizable : TkachukCpVol4.MonotonicallyMonolithicCompactCccMetrizable := by
  intro X _ _ _ _ h hccc
  obtain ⟨N, hN⟩ := networks h
  obtain ⟨L, hs⟩ := levels N
  obtain ⟨A, hc, hd⟩ := dense_marks hN hs hccc
  exact metrizable_of_dense hN hc hd

/-- TBE-OP-1791. Every monotonically monolithic compact Hausdorff space has a dense
metrizable subspace. -/
theorem dense_metrizable : QagtPartQ2.TkachukMonotonicallyMonolithicCompactDenseMetrizable := by
  intro X _ _ _ h
  obtain ⟨N, hN⟩ := networks h
  obtain ⟨L, hs⟩ := levels N
  exact ⟨core L, dense_core L, core_metrizable hN hs⟩

/-- TBE-OP-0851. The dense subspace theorem with the book's standing Tychonoff assumption. -/
theorem dense_metrizable_cp : TkachukCpVol4.MonotonicallyMonolithicCompactDenseMetrizable :=
  fun X _ _ hK hT h ↦ dense_metrizable X hK hT h

/-- TBE-OP-2197. Every Collins–Roscoe compact Hausdorff space has a dense metrizable subspace. -/
theorem collinsRoscoe_dense_metrizable : QagtPartQ2.TkachukCollinsRoscoeCompactDenseMetrizable :=
  fun X _ hK hT h ↦ dense_metrizable X hK hT (of_collinsRoscoe h)

end

end TopologyByExample.OpenProblems.Solutions.TbeOp0648

end _Consolidated_009

-- Source: TbeOp0864.lean
section _Consolidated_010

/-!
# Closed embeddings into countably compact groups

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008),
Open Problem 9.12.3, ask whether every countably compact Tychonoff space embeds
as a closed subspace of a countably compact topological group.

Two sequences in a closed subspace of such a group must agree on the existence
of a limit along some free ultrafilter. Indeed the product sequence converges
along some free ultrafilter, and then either factor can be recovered from the
other by cancellation.

We adapt the partition of βℕ in J. Novák, *On the Cartesian Product of Two Compact
Spaces*, Fund. Math. 40 (1953), Theorem 3, pp. 110–111. Extend the selection in
`NovakSpace` to meet each free orbit of the adjacent-integer involution exactly
once. The sequences of principal points in the original and swapped order then
have complementary sets of free ultrafilters along which they converge.

The same example rules out the closed embeddings in Comfort's Question 1B.9.
The companion module answers both parts of his Question 1B.8 without assuming
closedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0864

open ArhangelskiiTkachenkoGroups2 Opit1GeneralContinuaAlgCp
open NovakAccumulation NovakSpace NovakInvolution

/-- A closed embedding preserves and reflects existence of a limit along an ultrafilter. -/
private theorem exists_limit_iff {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {e : X → Y} (he : IsClosedEmbedding e) (u : ℕ → X) (p : Ultrafilter ℕ) :
    (∃ x, Tendsto u p (𝓝 x)) ↔ ∃ y, Tendsto (e ∘ u) p (𝓝 y) := by
  constructor
  · rintro ⟨x, hx⟩
    exact ⟨e x, he.tendsto_nhds_iff.mp hx⟩
  · rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := he.isClosed_range.mem_of_tendsto hy
      (Eventually.of_forall fun n => mem_range_self (u n))
    exact ⟨x, he.tendsto_nhds_iff.mpr hy⟩

/-- In a closed subspace of a countably compact group, any two sequences agree
on existence of a limit along some free ultrafilter. -/
theorem exists_matching_limits {X G : Type*} [TopologicalSpace X] [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CountablyCompactSpace G]
    {e : X → G} (he : IsClosedEmbedding e) (a b : ℕ → X) :
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ atTop ∧
      ((∃ x, Tendsto a p (𝓝 x)) ↔ ∃ y, Tendsto b p (𝓝 y)) := by
  let u := e ∘ a
  let v := e ∘ b
  obtain ⟨g, _, hg⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (fun n => u n * v n) (Eventually.of_forall fun _ => mem_univ _)
  obtain ⟨p, hp, hprod⟩ := mapClusterPt_iff_ultrafilter.mp hg
  refine ⟨p, hp, ?_⟩
  rw [exists_limit_iff he a p, exists_limit_iff he b p]
  constructor
  · rintro ⟨h, hh⟩
    exact ⟨h⁻¹ * g, by simpa only [u, v, inv_mul_cancel_left] using hh.inv.mul hprod⟩
  · rintro ⟨k, hk⟩
    exact ⟨g * k⁻¹, by simpa only [u, v, mul_inv_cancel_right] using hprod.mul hk.inv⟩

/-- In each orbit missed by the original selection choose the point containing the evens. -/
private noncomputable def witness : Set (Ultrafilter ℕ) :=
  underlying ∪ {p | extension p ∉ underlying ∧ {n | n % 2 = 0} ∈ p}

/-- Novák's selection already provides accumulation points for infinite ambient subsets. -/
private theorem witness_countablyCompact : CountablyCompactSpace witness := by
  apply isCountablyCompact_iff_countablyCompactSpace.mp
  refine isCountablyCompact_iff_infinite_subset_has_accPt.mpr fun _ _ hB => ?_
  obtain ⟨p, hp, ha⟩ := NovakSpace.exists_accPt hB
  exact ⟨p, Or.inl hp, ha⟩

/-- Every free orbit contributes exactly one point. -/
private theorem extension_mem_witness {p : Ultrafilter ℕ} (hp : p ∉ principals) :
    extension p ∈ witness ↔ p ∉ witness := by
  have hdisj (h : p ∈ underlying) (hs : extension p ∈ underlying) : False :=
    disjoint_left.mp selected_disjoint_image
      (hs.resolve_left (mt (extension_mem_principals_iff p).mp hp))
      ⟨p, h.resolve_left hp, rfl⟩
  let E : Set ℕ := {n | n % 2 = 0}
  have hE : E ∈ extension p ↔ E ∉ p := by
    have hswap : swap ⁻¹' E = Eᶜ := Set.ext swap_even
    change swap ⁻¹' E ∈ p ↔ E ∉ p
    rw [hswap, Ultrafilter.compl_mem_iff_notMem]
  change (extension p ∈ underlying ∨ extension (extension p) ∉ underlying ∧ E ∈ extension p) ↔
    ¬ (p ∈ underlying ∨ extension p ∉ underlying ∧ E ∈ p)
  rw [extension_involutive, hE]
  tauto

/-- A sequence in a subspace of a Hausdorff space has a limit there exactly when
its given ambient limit belongs to the subspace. -/
private theorem exists_limit_subtype_iff {X : Type*} [TopologicalSpace X] [T2Space X]
    {S : Set X} {u : ℕ → S} {p : Ultrafilter ℕ} {x : X}
    (hu : Tendsto (fun n => (u n).val) p (𝓝 x)) :
    (∃ y, Tendsto u p (𝓝 y)) ↔ x ∈ S := by
  constructor
  · rintro ⟨y, hy⟩
    rw [tendsto_nhds_unique hu (tendsto_subtype_rng.mp hy)]
    exact y.property
  · exact fun hx => ⟨⟨x, hx⟩, tendsto_subtype_rng.mpr hu⟩

/-- The enlarged Novák space has no closed embedding into a countably compact group. -/
private theorem not_closedEmbedding {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CountablyCompactSpace G] (e : witness → G) :
    ¬ IsClosedEmbedding e := by
  intro he
  let a : ℕ → witness := fun n => ⟨pure n, Or.inl (Or.inl (mem_range_self n))⟩
  obtain ⟨p, hp, hab⟩ := exists_matching_limits he a (a ∘ swap)
  have hfree : p ∉ principals := by
    rintro ⟨n, rfl⟩
    exact lt_irrefl n (Ultrafilter.mem_pure.mp (hp (eventually_gt_atTop n)))
  have ha : Tendsto (fun n => (a n).val) p (𝓝 p) := p.tendsto_pure_self
  have hb : Tendsto (fun n => ((a ∘ swap) n).val) p (𝓝 (extension p)) := by
    simpa only [Function.comp_def, extension_pure, a] using
      (continuous_extension.tendsto p).comp p.tendsto_pure_self
  rw [exists_limit_subtype_iff ha, exists_limit_subtype_iff hb, extension_mem_witness hfree] at hab
  exact iff_not_self hab

/-- TBE-OP-0864. Some countably compact Tychonoff space has no closed embedding
into any countably compact Hausdorff topological group. -/
theorem disproved : ¬ CountablyCompactTychonoffClosedInCountablyCompactGroup := by
  intro h
  obtain ⟨G, _, _, e, _, _, _, he⟩ := h witness inferInstance witness_countablyCompact
  exact not_closedEmbedding e he

/-- TBE-OP-2828. A free countably compact abelian group with a closed copy of the
given countably compact Tychonoff space need not exist. -/
theorem not_freeClosed : ¬ ComfortVanMillFreeCountablyCompactAbelianGroupClosed := by
  intro h
  apply disproved
  intro X _ hX hc
  obtain ⟨G, _, _, i, hfree, hi⟩ := h X hX hc
  exact ⟨G, inferInstance, inferInstance, i, hfree.1, hfree.2.1, hfree.2.2.1, hi⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0864

end
end _Consolidated_010

-- Source: TbeOp1771.lean
section _Consolidated_011

/-!
# A Hurewicz set whose square is Menger and fails the Hurewicz property

The construction is
`TopologyByExample.HurewiczSquare.exists_hurewicz_set_menger_square_not_hurewicz`; this file
restates it with the catalogue's covering properties. This answers Samet and Tsaban,
SPM Bulletin 18, Problem 3.4 (https://arxiv.org/abs/math/0609401).

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open TopologyByExample.SelectionPrinciples

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1771

private theorem cat_menger {Z : Type} [TopologicalSpace Z] :
    OpenProblems.IsMengerSpace Z ↔ Menger Z := by
  classical
  constructor
  · intro hh U hU
    obtain ⟨F, hF, hcover⟩ := hh U hU
    refine ⟨fun n ↦ (hF n).1.toFinset, ?_, ?_⟩
    · simpa using fun n ↦ (hF n).2
    · simpa using hcover
  · intro hh U hU
    obtain ⟨F, hF, hcover⟩ := hh U hU
    exact ⟨fun n ↦ ↑(F n), fun n ↦ ⟨(F n).finite_toSet, hF n⟩, hcover⟩

/-- Under CH a Hurewicz set of reals can have a Menger square that fails the Hurewicz property. -/
theorem ch_hurewicz_square_menger_not_hurewicz :
    OpenProblems.SpmAndArxivSurveys.SpmChHurewiczSquareMengerNotHurewicz := by
  intro hCH
  obtain ⟨S, hS, hM, hn⟩ := HurewiczSquare.exists_hurewicz_set_menger_square_not_hurewicz hCH
  exact ⟨S, OpenProblems.isHurewiczSpace_iff_hurewicz.mpr hS, cat_menger.mpr hM,
    fun h ↦ hn (OpenProblems.isHurewiczSpace_iff_hurewicz.mp h)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1771

end
end _Consolidated_011

-- Source: TbeOp2275.lean
section _Consolidated_012

/-!
# TBE-OP-2275: a meta-Lindelöf `C_p(X)` need not be Lindelöf

Problem TBE-OP-2275 (V. V. Tkachuk, *Sixteen years of `C_p`-theory*, Questions Answers Gen.
Topology 35 (2017); also *A `C_p`-Theory Problem Book*, Vol. 2) asks: if `C_p(X)` is meta-Lindelöf
for a Tychonoff space `X`, must `C_p(X)` be Lindelöf? The question is taken from the catalogue's
statement.

The answer is no. A point-finite open refinement is point-countable, so a metacompact space is
meta-Lindelöf (`TopologyByExample.meta_of_metacompact`), and `C_p([0, ω₁])` is metacompact
(`TopologyByExample.CpOrdinal.metacompact_cp`) but not Lindelöf
(`TopologyByExample.CpOrdinal.not_lindelofSpace_cpSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2275

/-- A meta-Lindelöf function space need not be Lindelöf: `X = [0, ω₁]`. -/
theorem disproved : ¬ CpMetaLindelofImpliesLindelof := fun h ↦
  CpOrdinal.not_lindelofSpace_cpSpace (h (OnePoint OmegaOne) inferInstance
    (isMetaLindelof_iff_metaLindelofSpace.2
      (@meta_of_metacompact _ _ CpOrdinal.metacompact_cp)))

end TopologyByExample.OpenProblems.Solutions.TbeOp2275

end
end _Consolidated_012

-- Source: TbeOp2536/Presentations.lean
section _Consolidated_013

/-!
# Equivalent presentations of the Wijsman space and the strong Choquet game

The catalogue presents distance evaluations both by an initial topology and by two kinds
of subbasic open set. The history of a finite play can be specified by a list or a tuple.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Metric TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2536

open SpmAndArxivSurveys

private theorem eval_eq {X : Type} [MetricSpace X] (F : Set X) (hF : F.Nonempty) (x : X) :
    sInf (dist x '' F) = infDist x F :=
  (isGLB_infDist hF).csInf_eq (hF.image _)

private theorem above {X : Type} [MetricSpace X] (F : Set X) (hF : F.Nonempty) (x : X) (r : ℝ) :
    r < infDist x F ↔ ∃ ε : ℝ, 0 < ε ∧ ∀ z ∈ F, r + ε ≤ dist x z := by
  constructor
  · intro h
    refine ⟨infDist x F - r, sub_pos.mpr h, fun z hz ↦ ?_⟩
    linarith [infDist_le_dist_of_mem (x := x) hz]
  · rintro ⟨ε, h, hb⟩
    have := (le_infDist hF).mpr (fun _ hz ↦ hb _ hz)
    linarith

/-- The coordinatewise and subbasic presentations of the Wijsman hyperspace are
homeomorphic by the identity on underlying closed sets. -/
theorem same_hyperspace (X : Type) [MetricSpace X] :
    Nonempty (@Homeomorph (VietorisHyperspace X) (NonemptyClosed X)
      (QagtPartQ2.wijsmanTopology X) (SpmAndArxivSurveys.wijsmanTopology X)) := by
  let f (F : VietorisHyperspace X) : NonemptyClosed X := ⟨F.val, F.property.2, F.property.1⟩
  let g (F : NonemptyClosed X) : VietorisHyperspace X := ⟨F.val, F.property.2, F.property.1⟩
  let : TopologicalSpace (VietorisHyperspace X) := QagtPartQ2.wijsmanTopology X
  let : TopologicalSpace (NonemptyClosed X) := SpmAndArxivSurveys.wijsmanTopology X
  have he (p : X) : Continuous (fun F : VietorisHyperspace X ↦ infDist p F.val) := by
    have hmap : Continuous (fun F : VietorisHyperspace X ↦ fun x ↦ sInf (dist x '' F.val)) :=
      continuous_induced_dom
    exact ((continuous_apply p).comp hmap).congr fun F ↦ eval_eq _ F.property.2 p
  refine ⟨{ toFun := f, invFun := g, left_inv := fun _ ↦ rfl, right_inv := fun _ ↦ rfl,
            continuous_toFun := ?_, continuous_invFun := ?_ }⟩
  · apply continuous_generateFrom_iff.mpr
    rintro _ (⟨x, r, rfl⟩ | ⟨x, r, rfl⟩)
    · convert (isOpen_lt (he x) (continuous_const (y := r))) using 1
      ext F
      exact (infDist_lt_iff F.property.2).symm
    · convert (isOpen_lt (continuous_const (y := r)) (he x)) using 1
      ext F
      exact (above _ F.property.2 x r).symm
  · apply continuous_induced_rng.mpr
    apply continuous_pi
    intro x
    apply Continuous.congr (f := fun F : NonemptyClosed X ↦ infDist x F.val) ?_
      (fun F ↦ (eval_eq _ F.property.1 x).symm)
    apply OrderTopology.continuous_iff.mpr
    intro r
    constructor
    · apply TopologicalSpace.GenerateOpen.basic
      apply Or.inr
      refine ⟨x, r, ?_⟩
      ext F
      exact above _ F.property.1 x r
    · apply TopologicalSpace.GenerateOpen.basic
      apply Or.inl
      refine ⟨x, r, ?_⟩
      ext F
      exact infDist_lt_iff F.property.1

/-- A winning strategy written for list histories gives a winning strategy for histories
indexed by a finite ordinal. -/
theorem tuple_strategy {X : Type} [TopologicalSpace X] (h : IsStronglyChoquetSpace X) :
    QagtPartQ2.IsStronglyChoquet X := by
  obtain ⟨σ, hσ⟩ := h
  refine ⟨fun _ l ↦ σ (List.ofFn l), fun x U ↦ ?_⟩
  have he (n : ℕ) : List.ofFn (fun i : Fin (n + 1) ↦ (x i.val, U i.val)) =
      (List.range (n + 1)).map fun j ↦ (x j, U j) := by
    apply List.ext_getElem (by simp)
    intro i _ _
    simp only [List.getElem_ofFn, List.getElem_map, List.getElem_range]
  simp only [he]
  refine ⟨(hσ x U).1, fun hlegal hnext ↦ ?_⟩
  obtain ⟨z, hz⟩ := (hσ x U).2 hlegal hnext
  exact ⟨z, mem_iInter.mpr fun i ↦ hnext i (mem_iInter.mp hz (i + 1))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2536

end
end _Consolidated_013

-- Source: TbeOp5563.lean
section _Consolidated_014

/-!
# Nonhomogeneity of the compact-transversal Cantor strip

The vertical fibres are intrinsic: clopen sets separate different Cantor coordinates, and
every continuous binary function is constant on each fibre. A boundary port is isolated in
its fibre, while above a generic Cantor coordinate the surviving heights are dense in an
open ray. These two kinds of points therefore belong to different homeomorphism orbits.

This file was written by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
-/

open Set Topology
namespace TopologyByExample.OpenProblems.Solutions
namespace CantorStripOrbits

open ClopenTransversalSeed Conj5ThinSeed Conj5CantorCenters

/-- Self-homeomorphisms of the strip send each horizontal-projection fibre into a fibre. -/
public theorem preserves_fibres (e : Space ≃ₜ Space) {x y : Space}
    (h : projection x = projection y) : projection (e x) = projection (e y) := by
  apply cantorSetHomeomorphNatToBool.injective
  funext n
  let f := fun z : Space ↦ cantorSetHomeomorphNatToBool (projection (e z)) n
  have hf : Continuous f := (continuous_apply n).comp
    (cantorSetHomeomorphNatToBool.continuous.comp (continuous_projection.comp e.continuous))
  exact (binary_factor f hf x).trans ((congrArg (f ∘ sectionMap) h).trans
    (binary_factor f hf y).symm)

/-- A point isolated in its own horizontal-projection fibre. -/
public def IsolatedInFibre (p : Space) : Prop :=
  ∃ U : Set Space, IsOpen U ∧ p ∈ U ∧ ∀ z ∈ U, projection z = projection p → z = p

/-- Being isolated in one's own fibre is a topological invariant. -/
public theorem IsolatedInFibre.map {p : Space} (hp : IsolatedInFibre p) (e : Space ≃ₜ Space) :
    IsolatedInFibre (e p) := by
  obtain ⟨U, hU, hpU, hi⟩ := hp
  refine ⟨e '' U, e.isOpenMap _ hU, mem_image_of_mem _ hpU, ?_⟩
  rintro _ ⟨z, hz, rfl⟩ he
  apply congrArg e
  exact hi z hz (by simpa using preserves_fibres e.symm he)

/-- The gap between a boundary port and the upper ray isolates the port in its own fibre. -/
public theorem childPort_isolated (k : ℕ) : IsolatedInFibre (childPort k) := by
  let c := data.coordinate (0, k)
  refine ⟨{z | z.val.2 < data.upper 0 c},
    isOpen_lt (continuous_snd.comp continuous_subtypeVal) continuous_const,
    data.midpoint_lt_upper (0, k), ?_⟩
  intro z hz hc
  change z.val.2 < data.upper 0 c at hz
  change z.val.1 = c at hc
  rcases z.property with ⟨j, hj⟩ | hu
  · have he : (0, j) = (0, k) := data.coordinate_injective
      ((congrArg Prod.fst hj).trans hc)
    have hjk : j = k := congrArg Prod.snd he
    exact Subtype.ext (hjk ▸ hj.symm)
  · have ht : data.upper 0 z.val.1 < z.val.2 := hu.2
    rw [hc] at ht
    exact (lt_asymm hz ht).elim

/-- The section above a generic Cantor coordinate is a limit of other points in its fibre. -/
public theorem section_not_isolated {c : Horizontal} (hc : c ∈ data.genericCoordinates ∅) :
    ¬IsolatedInFibre (sectionMap c) := by
  rintro ⟨U, hU, hqU, hi⟩
  obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.mp hU
  let V : Set ℝ := (fun t : ℝ ↦ (c, t)) ⁻¹' O ∩ Ioi (data.upper 0 c)
  have hV : IsOpen V := (hO.preimage (continuous_const.prodMk continuous_id)).inter isOpen_Ioi
  have hqV : sectionHeight c ∈ V := ⟨hqU, (section_mem_upper c).2⟩
  obtain ⟨a, b, hab, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hV.mem_nhds hqV)
  obtain ⟨s, hs, hsid⟩ := (data.dense_generic_fiber hc).exists_mem_open isOpen_Ioo
    (nonempty_Ioo.mpr hab.2)
  have hsV := hsub (show s ∈ Ioo a b from ⟨hab.1.trans hsid.1, hsid.2⟩)
  let z : Space := ⟨(c, s), Or.inr ⟨hs, hsV.2⟩⟩
  have he := hi z hsV.1 rfl
  exact hsid.1.ne (congrArg (fun p : Space ↦ p.val.2) he).symm

/-- Every compact subset of the strip has empty interior. Over a generic coordinate,
each open vertical interval meets both the surviving heights and the missing row heights. -/
public theorem nowhere_locally_compact : NowhereLocallyCompactSpace Space := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hne
  obtain ⟨p, hp, hpK⟩ := dense_generic.exists_mem_open isOpen_interior
    (ne_empty_iff_nonempty.mp hne)
  obtain ⟨O, hO, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := K))
  let c := projection p
  let V : Set ℝ := (fun t : ℝ ↦ (c, t)) ⁻¹' O ∩ Ioi (data.upper 0 c)
  have hV : IsOpen V := (hO.preimage (continuous_const.prodMk continuous_id)).inter isOpen_Ioi
  have hpO : p ∈ Subtype.val ⁻¹' O := he.symm ▸ hpK
  have hpV : p.val.2 ∈ V := ⟨hpO, hp.2.1⟩
  obtain ⟨a, b, hab, hIV⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hV.mem_nhds hpV)
  obtain ⟨n, t, htI, htrow⟩ := data.vertical_dense c a b (hab.1.trans hab.2)
  let C : Set ℝ := (fun s : ℝ ↦ (c, s)) ⁻¹' (Subtype.val '' K)
  have hC : IsClosed C := ((hK.image continuous_subtypeVal).isClosed).preimage
    (continuous_const.prodMk continuous_id)
  have htC : t ∈ C := by
    by_contra hn
    obtain ⟨s, hs, hsV, hsC⟩ := (data.dense_generic_fiber hp.2.2).exists_mem_open
      (hV.inter hC.isOpen_compl) ⟨t, hIV htI, hn⟩
    let z : Space := ⟨(c, s), Or.inr ⟨hs, hsV.2⟩⟩
    have hzO : z ∈ Subtype.val ⁻¹' O := hsV.1
    have hz : z ∈ interior K := he ▸ hzO
    exact hsC ⟨z, interior_subset hz, rfl⟩
  obtain ⟨z, _, hz⟩ := htC
  have hstrip := hz ▸ carrier_subset_strip z.property
  obtain ⟨k, hk⟩ := data.mem_ports_of_mem_strip_row hstrip htrow
  exact hp.2.2 (Or.inl ⟨(n, k), congrArg Prod.fst hk⟩)

end CantorStripOrbits

open ClopenTransversalSeed CantorStripOrbits FrontierMined

/-- A boundary port and a point on a generic section fibre have different orbits. -/
public theorem TbeOp5564.disproved :
    ¬FrontierMined.PartialMatchCompactClopenTransversalHasHomogeneous := by
  intro h
  obtain ⟨c, hc⟩ := (data.dense_genericCoordinates (F := ∅) countable_empty).nonempty
  obtain ⟨e, he⟩ := h.out (childPort 0) (sectionMap c)
  exact section_not_isolated hc (he ▸ (childPort_isolated 0).map e)

/-- Consequently the strip is not bihomogeneous. -/
public theorem TbeOp5563.disproved :
    ¬FrontierMined.PartialMatchCompactClopenTransversalHasBihomogeneous := by
  intro h
  let : BihomogeneousSpace Space := h
  exact TbeOp5564.disproved PolishSpaces.bihomogeneous_homogeneous

/-- The Cantor strip is totally disconnected without being totally separated or homogeneous. -/
public theorem TbeOp5430.proved :
    PolishSpacesRowMUA3x078TotallyDisconnectedAndNotTotallySeparatedAndNotHomHE4BAD9 :=
  ⟨Space, inferInstance, inferInstance, TbeOp5564.disproved, inferInstance, inferInstance,
    not_totallySeparatedSpace⟩

/-- The same strip realizes the corresponding failure of bihomogeneity. -/
public theorem TbeOp5440.proved :
    PolishSpacesRowMUA3x088TotallyDisconnectedAndNotTotallySeparatedAndNotBihH2AB7AF :=
  ⟨Space, inferInstance, TbeOp5563.disproved, inferInstance, inferInstance, inferInstance,
    not_totallySeparatedSpace⟩

/-- The strip is a nowhere locally compact, totally disconnected, nonhomogeneous Polish space. -/
public theorem TbeOp5487.proved :
    PolishSpacesRowMUA3x136TotallyDisconnectedAndNowhereLocallyCompactAndNotHH6D7F01 :=
  ⟨Space, inferInstance, inferInstance, TbeOp5564.disproved, nowhere_locally_compact, inferInstance,
    inferInstance⟩

end TopologyByExample.OpenProblems.Solutions

end _Consolidated_014

-- Source: TbeOp6655/Cocountable.lean
section _Consolidated_015

/-!
# Further properties of the finite support extension of the cocountable reals

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.Cocountable

open FrontierMined FiniteSupportExtension

private theorem has_anticompact : AnticompactSpace CocountableReals := inferInstance

private theorem has_ultraconnected : UltraconnectedSpace CocountableReals := inferInstance

private theorem no_nontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence
    CocountableReals) :=
  not_hasNontrivialConvergentSequence_of_anticompactSpace

/-- TBE-OP-7514 follows from the finite support extension of the cocountable reals. -/
theorem op7514 : Curated100Frontier7514 :=
  ⟨CocountableReals, inferInstance, has_anticompact, has_ultraconnected,
    CocountableReals.not_countablyTightSpace⟩

/-- TBE-OP-9086 follows from the finite support extension of the cocountable reals. -/
theorem op9086 : Curated100Frontier9086 :=
  ⟨CocountableReals, inferInstance, has_ultraconnected,
    CocountableReals.not_countablyTightSpace, no_nontrivialConvergentSequence⟩

/-- TBE-OP-11012 follows from the finite support extension of the cocountable reals. -/
theorem op11012 : Curated100Frontier11012 :=
  ⟨CocountableReals, inferInstance, CocountableReals.pSpace, has_ultraconnected,
    CocountableReals.not_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.Cocountable

end
end _Consolidated_015

-- Source: TbeOp6655/Crowded.lean
section _Consolidated_016

/-!
# Further properties of the finite support extension of a crowded ultrafilter space

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.Crowded

open FrontierMined FiniteSupportExtension

private theorem has_ultraconnected : UltraconnectedSpace CrowdedFilter := inferInstance

private theorem has_pathConnected : PathPreconnectedSpace CrowdedFilter :=
  inferInstance

/-- TBE-OP-8290 follows from the finite support extension of a crowded ultrafilter space. -/
theorem op8290 : Curated100Frontier8290 :=
  ⟨CrowdedFilter, inferInstance, CrowdedFilter.anticompactSpace, has_ultraconnected,
    CrowdedFilter.not_baireSpace⟩

/-- TBE-OP-9254 follows from the finite support extension of a crowded ultrafilter space. -/
theorem op9254 : Curated100Frontier9254 :=
  ⟨CrowdedFilter, inferInstance, has_pathConnected, CrowdedFilter.not_baireSpace,
    CrowdedFilter.not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-9283 follows from the finite support extension of a crowded ultrafilter space. -/
theorem op9283 : Curated100Frontier9283 :=
  ⟨CrowdedFilter, inferInstance, has_ultraconnected, CrowdedFilter.not_baireSpace,
    CrowdedFilter.not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-9830 follows from the finite support extension of a crowded ultrafilter space. -/
theorem op9830 : Curated100Frontier9830 :=
  ⟨CrowdedFilter, inferInstance, CrowdedFilter.anticompactSpace, has_pathConnected,
    CrowdedFilter.not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.Crowded

end
end _Consolidated_016

-- Source: TbeOp6655/Discrete.lean
section _Consolidated_017

/-!
# Further properties of the finite support extension of a large discrete space

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete

open FrontierMined FiniteSupportExtension Cardinal

private abbrev Labels := WithDiscreteTopology (Set (Set ℝ))

private abbrev Space := FiniteSupportExtension Labels

private theorem large_labels : 2 ^ 𝔠 < #Labels := by
  rw [mk_congr (WithTopology.equiv (Set (Set ℝ)) ⊥), mk_set, mk_set, mk_real]
  exact cantor _

private theorem many_labels : Uncountable Labels :=
  aleph0_lt_mk_iff.mp ((aleph0_le_continuum.trans_lt (cantor _)).trans large_labels)

attribute [local instance] many_labels

private theorem large : ¬ #Space ≤ 2 ^ 𝔠 := by
  rw [mk_eq]
  exact large_labels.not_ge

private theorem noWeight : ¬ WeightAtMostContinuum Space :=
  not_weight_of_discrete ((cantor _).trans large_labels)

private theorem anti : AnticompactSpace Space := anticompact_of_discrete

private theorem has_ultraconnected : UltraconnectedSpace Space := inferInstance

private theorem no_secondCountable : ¬(SecondCountableTopology Space) := by
  intro h
  apply not_lindelof (Y := Labels)
  exact inferInstance

private theorem no_nontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence Space) := by
  have := anti
  exact not_hasNontrivialConvergentSequence_of_anticompactSpace

private theorem no_sigmaCompact : ¬(SigmaCompactSpace Space) := by
  intro h
  apply not_lindelof (Y := Labels)
  exact inferInstance

private theorem no_sigmaLocallyCompact : ¬(SigmaCompactSpace Space ∧ WeaklyLocallyCompactSpace
    Space) := by
  intro h
  apply no_sigmaCompact
  exact sigmaCompactSpace_of_sigmaLocallyCompact h

private theorem no_countable : ¬(Countable Space) := by
  intro h
  apply not_lindelof (Y := Labels)
  exact inferInstance

private theorem no_separable : ¬(SeparableSpace Space) := by
  intro h
  apply not_ccc_of_discrete (Y := Labels)
  exact countableChainCondition_of_separableSpace

private theorem no_cardinalityLessThanC : ¬(Cardinal.mk Space < Cardinal.continuum) := by
  intro h
  apply large
  exact cardinalityLessThanContinuum_atMost h

private theorem no_sequentiallyCompact : ¬(SeqCompactSpace Space) := by
  intro h
  apply not_countablyCompact_of_discrete (Y := Labels)
  exact inferInstance

private theorem no_hereditarilySeparable : ¬(HereditarilySeparableSpace Space) := by
  intro h
  apply no_separable
  exact CompactHausdorff.hereditarilySeparable_separable

private theorem no_hereditarilyLindelof : ¬(HereditarilyLindelofSpace Space) := by
  intro h
  apply not_lindelof (Y := Labels)
  exact inferInstance

private theorem has_pathConnected : PathPreconnectedSpace Space :=
  inferInstance

private theorem no_countablyMetacompact : ¬(CountablyMetacompactSpace Space) := by
  intro h
  apply not_countablyCompact_of_discrete (Y := Labels)
  exact countablyCompactSpace_of_ultraconnectedSpace_of_countablyMetacompactSpace

private theorem has_locallyCompact : LocallyCompactSpace Space := by
  have := alexandrov_of_discrete (Y := Labels)
  exact inferInstance

private theorem has_weaklyLocallyCompact : WeaklyLocallyCompactSpace Space := by
  have := has_locallyCompact
  exact weaklyLocallyCompactSpace_of_locallyCompactSpace

private theorem no_compact : ¬(CompactSpace Space) := by
  intro h
  apply not_countablyCompact_of_discrete (Y := Labels)
  exact inferInstance

private theorem no_locallyRelativelyCompact : ¬(LocallyRelativelyCompactSpace Space) := by
  intro h
  apply no_compact
  exact SizeThreeGapResolutions.compactSpace_of_locallyRelativelyCompact_ultraconnected

private theorem no_countablyParacompact : ¬(CountablyParacompactSpace Space) := by
  intro h
  apply no_countablyMetacompact
  exact inferInstance

private theorem no_paracompact : ¬(ParacompactSpace Space) := by
  intro h
  apply no_countablyParacompact
  exact inferInstance

private theorem no_hereditarilyParacompact : ¬(HereditarilyParacompactSpace Space) := by
  intro h
  apply no_paracompact
  exact CompactHausdorff.hereditarilyParacompact_paracompact

private theorem has_coreCompact : CoreCompactSpace Space := by
  have := has_locallyCompact
  exact coreCompactSpace_of_locallyCompactSpace

private theorem no_metacompact : ¬(MetacompactSpace Space) := by
  intro h
  apply no_countablyMetacompact
  exact inferInstance

/-- TBE-OP-7202 follows from the finite support extension of a large discrete space. -/
theorem op7202 : Curated100Frontier7202 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, no_secondCountable⟩

/-- TBE-OP-7349 follows from the finite support extension of a large discrete space. -/
theorem op7349 : Curated100Frontier7349 :=
  ⟨Space, inferInstance, has_ultraconnected, no_nontrivialConvergentSequence,
    no_secondCountable⟩

/-- TBE-OP-7409 follows from the finite support extension of a large discrete space. -/
theorem op7409 : Curated100Frontier7409 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, no_sigmaLocallyCompact⟩

/-- TBE-OP-7451 follows from the finite support extension of a large discrete space. -/
theorem op7451 : Curated100Frontier7451 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, no_countable⟩

/-- TBE-OP-7689 follows from the finite support extension of a large discrete space. -/
theorem op7689 : Curated100Frontier7689 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, not_ccc_of_discrete⟩

/-- TBE-OP-7722 follows from the finite support extension of a large discrete space. -/
theorem op7722 : Curated100Frontier7722 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, no_separable⟩

/-- TBE-OP-7824 follows from the finite support extension of a large discrete space. -/
theorem op7824 : Curated100Frontier7824 :=
  ⟨Space, inferInstance, has_ultraconnected, no_countable, no_nontrivialConvergentSequence⟩

/-- TBE-OP-7886 follows from the finite support extension of a large discrete space. -/
theorem op7886 : Curated100Frontier7886 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, no_cardinalityLessThanC⟩

/-- TBE-OP-8069 follows from the finite support extension of a large discrete space. -/
theorem op8069 : Curated100Frontier8069 :=
  ⟨Space, inferInstance, semiregular_of_discrete, has_ultraconnected,
    not_countablyCompact_of_discrete⟩

/-- TBE-OP-8076 follows from the finite support extension of a large discrete space. -/
theorem op8076 : Curated100Frontier8076 :=
  ⟨Space, inferInstance, semiregular_of_discrete, has_ultraconnected, no_sequentiallyCompact⟩

/-- TBE-OP-8105 follows from the finite support extension of a large discrete space. -/
theorem op8105 : Curated100Frontier8105 :=
  ⟨Space, inferInstance, has_ultraconnected, no_nontrivialConvergentSequence,
    no_sigmaLocallyCompact⟩

/-- TBE-OP-8195 follows from the finite support extension of a large discrete space. -/
theorem op8195 : Curated100Frontier8195 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, large⟩

/-- TBE-OP-8196 follows from the finite support extension of a large discrete space. -/
theorem op8196 : Curated100Frontier8196 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, not_lindelof⟩

/-- TBE-OP-8222 follows from the finite support extension of a large discrete space. -/
theorem op8222 : Curated100Frontier8222 :=
  ⟨Space, inferInstance, has_ultraconnected, no_nontrivialConvergentSequence,
    no_sigmaCompact⟩

/-- TBE-OP-8402 follows from the finite support extension of a large discrete space. -/
theorem op8402 : Curated100Frontier8402 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, no_hereditarilySeparable⟩

/-- TBE-OP-8568 follows from the finite support extension of a large discrete space. -/
theorem op8568 : Curated100Frontier8568 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, no_hereditarilyLindelof⟩

/-- TBE-OP-8664 follows from the finite support extension of a large discrete space. -/
theorem op8664 : Curated100Frontier8664 :=
  ⟨Space, inferInstance, anti, has_pathConnected, no_separable⟩

/-- TBE-OP-8896 follows from the finite support extension of a large discrete space. -/
theorem op8896 : Curated100Frontier8896 :=
  ⟨Space, inferInstance, has_ultraconnected, no_nontrivialConvergentSequence,
    no_hereditarilySeparable⟩

/-- TBE-OP-8897 follows from the finite support extension of a large discrete space. -/
theorem op8897 : Curated100Frontier8897 :=
  ⟨Space, inferInstance, semiregular_of_discrete, has_ultraconnected, not_lindelof⟩

/-- TBE-OP-8990 follows from the finite support extension of a large discrete space. -/
theorem op8990 : Curated100Frontier8990 :=
  ⟨Space, inferInstance, has_pathConnected, no_nontrivialConvergentSequence, no_separable⟩

/-- TBE-OP-9012 follows from the finite support extension of a large discrete space. -/
theorem op9012 : Curated100Frontier9012 :=
  ⟨Space, inferInstance, anti, has_ultraconnected, noWeight⟩

/-- TBE-OP-9084 follows from the finite support extension of a large discrete space. -/
theorem op9084 : Curated100Frontier9084 :=
  ⟨Space, inferInstance, has_ultraconnected, not_ccc_of_discrete,
    no_nontrivialConvergentSequence⟩

/-- TBE-OP-9161 follows from the finite support extension of a large discrete space. -/
theorem op9161 : Curated100Frontier9161 :=
  ⟨Space, inferInstance, has_ultraconnected, no_cardinalityLessThanC,
    no_nontrivialConvergentSequence⟩

/-- TBE-OP-9168 follows from the finite support extension of a large discrete space. -/
theorem op9168 : Curated100Frontier9168 :=
  ⟨Space, inferInstance, has_ultraconnected, no_nontrivialConvergentSequence,
    no_hereditarilyLindelof⟩

/-- TBE-OP-9181 follows from the finite support extension of a large discrete space. -/
theorem op9181 : Curated100Frontier9181 :=
  ⟨Space, inferInstance, anti, has_pathConnected, not_ccc_of_discrete⟩

/-- TBE-OP-9358 follows from the finite support extension of a large discrete space. -/
theorem op9358 : Curated100Frontier9358 :=
  ⟨Space, inferInstance, has_ultraconnected, no_nontrivialConvergentSequence, no_separable⟩

/-- TBE-OP-9582 follows from the finite support extension of a large discrete space. -/
theorem op9582 : Curated100Frontier9582 :=
  ⟨Space, inferInstance, has_pathConnected, not_ccc_of_discrete,
    no_nontrivialConvergentSequence⟩

/-- TBE-OP-9590 follows from the finite support extension of a large discrete space. -/
theorem op9590 : Curated100Frontier9590 :=
  ⟨Space, inferInstance, has_ultraconnected, no_nontrivialConvergentSequence, not_lindelof⟩

/-- TBE-OP-9781 follows from the finite support extension of a large discrete space. -/
theorem op9781 : Curated100Frontier9781 :=
  ⟨Space, inferInstance, alexandrov_of_discrete, semiregular_of_discrete,
    no_countablyMetacompact⟩

/-- TBE-OP-9880 follows from the finite support extension of a large discrete space. -/
theorem op9880 : Curated100Frontier9880 :=
  ⟨Space, inferInstance, has_ultraconnected, large, no_nontrivialConvergentSequence⟩

/-- TBE-OP-9941 follows from the finite support extension of a large discrete space. -/
theorem op9941 : Curated100Frontier9941 :=
  ⟨Space, inferInstance, semiregular_of_discrete, has_weaklyLocallyCompact,
    no_locallyRelativelyCompact⟩

/-- TBE-OP-9954 follows from the finite support extension of a large discrete space. -/
theorem op9954 : Curated100Frontier9954 :=
  ⟨Space, inferInstance, has_locallyCompact, semiregular_of_discrete,
    no_locallyRelativelyCompact⟩

/-- TBE-OP-10049 follows from the finite support extension of a large discrete space. -/
theorem op10049 : Curated100Frontier10049 :=
  ⟨Space, inferInstance, has_ultraconnected, no_nontrivialConvergentSequence, noWeight⟩

/-- TBE-OP-10278 follows from the finite support extension of a large discrete space. -/
theorem op10278 : Curated100Frontier10278 :=
  ⟨Space, inferInstance, alexandrov_of_discrete, semiregular_of_discrete, no_paracompact⟩

/-- TBE-OP-10422 follows from the finite support extension of a large discrete space. -/
theorem op10422 : Curated100Frontier10422 :=
  ⟨Space, inferInstance, alexandrov_of_discrete, semiregular_of_discrete,
    no_hereditarilyParacompact⟩

/-- TBE-OP-10544 follows from the finite support extension of a large discrete space. -/
theorem op10544 : Curated100Frontier10544 :=
  ⟨Space, inferInstance, alexandrov_of_discrete, semiregular_of_discrete,
    no_locallyRelativelyCompact⟩

/-- TBE-OP-10579 follows from the finite support extension of a large discrete space. -/
theorem op10579 : Curated100Frontier10579 :=
  ⟨Space, inferInstance, has_coreCompact, semiregular_of_discrete, no_locallyRelativelyCompact⟩

/-- TBE-OP-10650 follows from the finite support extension of a large discrete space. -/
theorem op10650 : Curated100Frontier10650 :=
  ⟨Space, inferInstance, alexandrov_of_discrete, semiregular_of_discrete,
    no_countablyParacompact⟩

/-- TBE-OP-10651 follows from the finite support extension of a large discrete space. -/
theorem op10651 : Curated100Frontier10651 :=
  ⟨Space, inferInstance, alexandrov_of_discrete, semiregular_of_discrete, no_metacompact⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.Discrete

end
end _Consolidated_017

-- Source: TbeOp6655/DiscreteReals.lean
section _Consolidated_018

/-!
# Further properties of the finite support extension of the discrete reals

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.DiscreteReals

open FrontierMined FiniteSupportExtension Cardinal

private abbrev Space := FiniteSupportExtension (WithDiscreteTopology ℝ)

private theorem size : #Space = 𝔠 :=
  mk_eq.trans ((mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real)

private theorem anti : AnticompactSpace Space := anticompact_of_discrete

private theorem has_ultraconnected : UltraconnectedSpace Space := inferInstance

private theorem no_nontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence Space) := by
  have := anti
  exact not_hasNontrivialConvergentSequence_of_anticompactSpace

/-- TBE-OP-8194 follows from the finite support extension of the discrete reals. -/
theorem op8194 : Curated100Frontier8194 :=
  ⟨Space, inferInstance, anti, size, has_ultraconnected⟩

/-- TBE-OP-9840 follows from the finite support extension of the discrete reals. -/
theorem op9840 : Curated100Frontier9840 :=
  ⟨Space, inferInstance, size, has_ultraconnected, no_nontrivialConvergentSequence⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.DiscreteReals

end
end _Consolidated_018

-- Source: TbeOp6655/Obstructions.lean
section _Consolidated_019

/-!
# Restrictions on ultraconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions

open FrontierMined UltraconnectedSpace

/-- TBE-OP-7321 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op7321 : ¬ Curated100Frontier7321 := by
  rintro ⟨X, _, _, _, h⟩
  have : ContractibleSpace X := contractibleSpace_of_fixedPointProperty
  exact h inferInstance

/-- TBE-OP-7881 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op7881 : ¬ Curated100Frontier7881 := by
  rintro ⟨X, _, _, _, h⟩
  exact h fullyT4_of_fixedPointProperty

/-- TBE-OP-8571 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op8571 : ¬ Curated100Frontier8571 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h inferInstance

/-- TBE-OP-9402 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9402 : ¬ Curated100Frontier9402 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h seqCompactSpace_of_compactSpace_of_ultraconnectedSpace

/-- TBE-OP-9403 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9403 : ¬ Curated100Frontier9403 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h ⟨inferInstance, inferInstance⟩

/-- TBE-OP-9618 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9618 : ¬ Curated100Frontier9618 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h inferInstance

/-- TBE-OP-9742 is ruled out by countable compactness and ultraconnectedness. -/
theorem op9742 : ¬ Curated100Frontier9742 := by
  rintro ⟨X, _, _, _, h⟩
  exact h seqCompact_of_countablyCompact

/-- TBE-OP-9794 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9794 : ¬ Curated100Frontier9794 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h inferInstance

/-- TBE-OP-9887 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9887 : ¬ Curated100Frontier9887 := by
  rintro ⟨X, _, _, _, h⟩
  exact h contractibleSpace_of_fixedPointProperty

/-- TBE-OP-9976 is ruled out by the fixed-point property and ultraconnectedness. -/
theorem op9976 : ¬ Curated100Frontier9976 := by
  rintro ⟨X, _, _, _, h⟩
  have : CompactSpace X := compact_of_fixedPointProperty
  exact h inferInstance

/-- TBE-OP-10169 is ruled out by a countable dispersion set and ultraconnectedness. -/
theorem op10169 : ¬ Curated100Frontier10169 := by
  rintro ⟨X, _, _, _, h⟩
  have : SigmaCompactSpace X := sigmaCompact_of_countableDispersion
  exact h inferInstance

/-- TBE-OP-10405 is ruled out by a countable dispersion set and ultraconnectedness. -/
theorem op10405 : ¬ Curated100Frontier10405 := by
  rintro ⟨X, _, _, _, h⟩
  exact h sigmaCompact_of_countableDispersion

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.Obstructions

end
end _Consolidated_019

-- Source: TbeOp6655/Single.lean
section _Consolidated_020

/-!
# Further properties of the finite support extension of the single ultrafilter space

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single

open FrontierMined FiniteSupportExtension

private theorem has_ultraconnected : UltraconnectedSpace SingleFilter := inferInstance

private theorem no_locallyPathConnected : ¬(LocallyPathConnectedSpace SingleFilter) := by
  intro h
  apply SingleFilter.not_locallyConnectedSpace
  exact inferInstance

private theorem no_locallyCompact : ¬(LocallyCompactSpace SingleFilter) := by
  intro h
  apply SingleFilter.not_weaklyLocallyCompactSpace
  exact weaklyLocallyCompactSpace_of_locallyCompactSpace

private theorem has_wellFiltered : WellFilteredSpace SingleFilter := by
  have := SingleFilter.anticompactSpace
  exact anticompact_wellFilteredSpace

private theorem no_coreCompact : ¬(CoreCompactSpace SingleFilter) := by
  intro h
  have := has_wellFiltered
  apply no_locallyCompact
  exact locallyCompactSpace_of_wellFiltered_of_coreCompact

private theorem has_coherent : CoherentSpace SingleFilter := by
  have := SingleFilter.anticompactSpace
  exact coherentSpace_of_anticompactSpace

private theorem has_pathConnected : PathPreconnectedSpace SingleFilter :=
  inferInstance

private theorem has_countable : Countable SingleFilter := inferInstance

private theorem has_hasCountableDispersionSet : HasCountableDispersionSet SingleFilter :=
  inferInstance

private theorem no_sigmaLocallyCompact : ¬(SigmaCompactSpace SingleFilter ∧
    WeaklyLocallyCompactSpace SingleFilter) := by
  intro h
  apply SingleFilter.not_weaklyLocallyCompactSpace
  exact weaklyLocallyCompactSpace_of_sigmaLocallyCompact h

private theorem has_sigmaCompact : SigmaCompactSpace SingleFilter :=
  sigmaCompactSpace_of_countable

private theorem has_cardinalityLessThanC : Cardinal.mk SingleFilter < Cardinal.continuum :=
  countable_cardinalityLessThanContinuum

/-- TBE-OP-6846 follows from the finite support extension of the single ultrafilter space. -/
theorem op6846 : Curated100Frontier6846 :=
  ⟨SingleFilter, inferInstance, SingleFilter.anticompactSpace, has_ultraconnected,
    SingleFilter.not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-7519 follows from the finite support extension of the single ultrafilter space. -/
theorem op7519 : Curated100Frontier7519 :=
  ⟨SingleFilter, inferInstance, has_ultraconnected, SingleFilter.not_firstCountableTopology,
    SingleFilter.not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-7533 follows from the finite support extension of the single ultrafilter space. -/
theorem op7533 : Curated100Frontier7533 :=
  ⟨SingleFilter, inferInstance, SingleFilter.anticompactSpace, has_ultraconnected,
    no_locallyPathConnected⟩

/-- TBE-OP-7663 follows from the finite support extension of the single ultrafilter space. -/
theorem op7663 : Curated100Frontier7663 :=
  ⟨SingleFilter, inferInstance, SingleFilter.anticompactSpace, has_ultraconnected,
    SingleFilter.not_locallyConnectedSpace⟩

/-- TBE-OP-8025 follows from the finite support extension of the single ultrafilter space. -/
theorem op8025 : Curated100Frontier8025 :=
  ⟨SingleFilter, inferInstance, has_ultraconnected,
    SingleFilter.not_hasNontrivialConvergentSequence, no_locallyCompact⟩

/-- TBE-OP-8046 follows from the finite support extension of the single ultrafilter space. -/
theorem op8046 : Curated100Frontier8046 :=
  ⟨SingleFilter, inferInstance, has_ultraconnected, no_coreCompact,
    SingleFilter.not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-8048 follows from the finite support extension of the single ultrafilter space. -/
theorem op8048 : Curated100Frontier8048 :=
  ⟨SingleFilter, inferInstance, has_ultraconnected,
    SingleFilter.not_hasNontrivialConvergentSequence,
    SingleFilter.not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-8226 follows from the finite support extension of the single ultrafilter space. -/
theorem op8226 : Curated100Frontier8226 :=
  ⟨SingleFilter, inferInstance, has_coherent, has_ultraconnected,
    SingleFilter.not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-8496 follows from the finite support extension of the single ultrafilter space. -/
theorem op8496 : Curated100Frontier8496 :=
  ⟨SingleFilter, inferInstance, SingleFilter.anticompactSpace, has_ultraconnected,
    SingleFilter.not_pSpace⟩

/-- TBE-OP-8497 follows from the finite support extension of the single ultrafilter space. -/
theorem op8497 : Curated100Frontier8497 :=
  ⟨SingleFilter, inferInstance, SingleFilter.anticompactSpace, has_ultraconnected,
    SingleFilter.not_radialSpace⟩

/-- TBE-OP-8665 follows from the finite support extension of the single ultrafilter space. -/
theorem op8665 : Curated100Frontier8665 :=
  ⟨SingleFilter, inferInstance, SingleFilter.anticompactSpace, has_pathConnected,
    no_locallyPathConnected⟩

/-- TBE-OP-8671 follows from the finite support extension of the single ultrafilter space. -/
theorem op8671 : Curated100Frontier8671 :=
  ⟨SingleFilter, inferInstance, has_countable, has_ultraconnected,
    SingleFilter.not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-8991 follows from the finite support extension of the single ultrafilter space. -/
theorem op8991 : Curated100Frontier8991 :=
  ⟨SingleFilter, inferInstance, has_pathConnected,
    SingleFilter.not_hasNontrivialConvergentSequence, no_locallyPathConnected⟩

/-- TBE-OP-9091 follows from the finite support extension of the single ultrafilter space. -/
theorem op9091 : Curated100Frontier9091 :=
  ⟨SingleFilter, inferInstance, has_ultraconnected,
    SingleFilter.not_hasNontrivialConvergentSequence, SingleFilter.not_locallyConnectedSpace⟩

/-- TBE-OP-9137 follows from the finite support extension of the single ultrafilter space. -/
theorem op9137 : Curated100Frontier9137 :=
  ⟨SingleFilter, inferInstance, has_ultraconnected,
    SingleFilter.not_hasNontrivialConvergentSequence, no_locallyPathConnected⟩

/-- TBE-OP-9182 follows from the finite support extension of the single ultrafilter space. -/
theorem op9182 : Curated100Frontier9182 :=
  ⟨SingleFilter, inferInstance, SingleFilter.anticompactSpace, has_pathConnected,
    SingleFilter.not_locallyConnectedSpace⟩

/-- TBE-OP-9356 follows from the finite support extension of the single ultrafilter space. -/
theorem op9356 : Curated100Frontier9356 :=
  ⟨SingleFilter, inferInstance, has_ultraconnected,
    SingleFilter.not_hasNontrivialConvergentSequence, SingleFilter.not_pSpace⟩

/-- TBE-OP-9357 follows from the finite support extension of the single ultrafilter space. -/
theorem op9357 : Curated100Frontier9357 :=
  ⟨SingleFilter, inferInstance, has_ultraconnected,
    SingleFilter.not_hasNontrivialConvergentSequence, SingleFilter.not_radialSpace⟩

/-- TBE-OP-9405 follows from the finite support extension of the single ultrafilter space. -/
theorem op9405 : Curated100Frontier9405 :=
  ⟨SingleFilter, inferInstance, has_hasCountableDispersionSet, has_ultraconnected,
    no_sigmaLocallyCompact⟩

/-- TBE-OP-9477 follows from the finite support extension of the single ultrafilter space. -/
theorem op9477 : Curated100Frontier9477 :=
  ⟨SingleFilter, inferInstance, has_sigmaCompact, has_ultraconnected,
    SingleFilter.not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-9591 follows from the finite support extension of the single ultrafilter space. -/
theorem op9591 : Curated100Frontier9591 :=
  ⟨SingleFilter, inferInstance, has_pathConnected,
    SingleFilter.not_hasNontrivialConvergentSequence, SingleFilter.not_locallyConnectedSpace⟩

/-- TBE-OP-9930 follows from the finite support extension of the single ultrafilter space. -/
theorem op9930 : Curated100Frontier9930 :=
  ⟨SingleFilter, inferInstance, has_cardinalityLessThanC, has_ultraconnected,
    no_sigmaLocallyCompact⟩

/-- TBE-OP-9945 follows from the finite support extension of the single ultrafilter space. -/
theorem op9945 : Curated100Frontier9945 :=
  ⟨SingleFilter, inferInstance, has_cardinalityLessThanC, has_ultraconnected,
    SingleFilter.not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-9951 follows from the finite support extension of the single ultrafilter space. -/
theorem op9951 : Curated100Frontier9951 :=
  ⟨SingleFilter, inferInstance, has_hasCountableDispersionSet, has_ultraconnected,
    SingleFilter.not_weaklyLocallyCompactSpace⟩

/-- TBE-OP-11081 follows from the finite support extension of the single ultrafilter space. -/
theorem op11081 : Curated100Frontier11081 :=
  ⟨SingleFilter, inferInstance, SingleFilter.scatteredSpace, has_ultraconnected,
    SingleFilter.not_weaklyLocallyCompactSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.Single

end
end _Consolidated_020

-- Source: TbeOp6663.lean
section _Consolidated_021

/-!
# TBE-OP-6663 and further properties of a rigid dyadic continuum

The labelled interval quotient has cardinality greater than the size of the power set of
the reals. Thus its weight exceeds the continuum. A dyadic compactum of this weight
contains an embedded copy of the Stone–Čech compactification of the natural numbers.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6663

open FrontierMined CompactHausdorff RigidCubeQuotient RigidCubeQuotient.Continuum

private abbrev X := RigidCubeQuotient.Continuum

private theorem no_weight : ¬WeightAtMostContinuum X := not_weightAtMostContinuum

private theorem no_sep : ¬SeparableSpace X := not_separableSpace

private theorem no_second : ¬SecondCountableTopology X := not_secondCountableTopology

private theorem beta : ContainsBetaNat X := containsBetaNat

private theorem no_seqCompact : ¬SeqCompactSpace X :=
  have : ContainsBetaNat X := beta
  containsBetaNat_t2_not_seqCompact

private theorem no_cn : ¬CompletelyNormalSpace X :=
  have : ContainsBetaNat X := beta
  containsBetaNat_not_completelyNormal

private theorem no_hp : ¬HereditarilyParacompactSpace X :=
  fun _ ↦ no_cn hereditarilyParacompact_t2_completelyNormal

private theorem no_ct : ¬CountablyTightSpace X :=
  have : ContainsBetaNat X := beta
  containsBetaNat_not_countablyTight

private theorem no_sequential : ¬SequentialSpace X :=
  fun _ ↦ no_ct sequential_countablyTight

private theorem no_frechet : ¬FrechetUrysohnSpace X :=
  fun _ ↦ no_sequential inferInstance

private theorem no_radial : ¬RadialSpace X :=
  have : ContainsBetaNat X := beta
  containsBetaNat_not_radialSpace

private theorem arc : InjectivelyPathConnectedSpace X := injectivelyPathConnectedSpace

private theorem local_arc : LocallyInjectivelyPathConnectedSpace X
    := locallyInjectivelyPathConnectedSpace

/-- TBE-OP-6663 follows from the labelled interval quotient. -/
theorem op6663 : Curated100Frontier6663 :=
  ⟨X, inferInstance, dyadic, rigid, no_second⟩

/-- TBE-OP-6788 follows from the labelled interval quotient. -/
theorem op6788 : Curated100Frontier6788 :=
  ⟨X, inferInstance, dyadic, rigid, no_sep⟩

/-- TBE-OP-6860 follows from the labelled interval quotient. -/
theorem op6860 : Curated100Frontier6860 :=
  ⟨X, inferInstance, beta, dyadic, rigid⟩

/-- TBE-OP-6916 follows from the labelled interval quotient. -/
theorem op6916 : Curated100Frontier6916 :=
  ⟨X, inferInstance, dyadic, rigid, large.not_ge⟩

/-- TBE-OP-6952 follows from the labelled interval quotient. -/
theorem op6952 : Curated100Frontier6952 :=
  ⟨X, inferInstance, dyadic, rigid, no_seqCompact⟩

/-- TBE-OP-7235 follows from the labelled interval quotient. -/
theorem op7235 : Curated100Frontier7235 :=
  ⟨X, inferInstance, inferInstance, rigid, large.not_ge⟩

/-- TBE-OP-7379 follows from the labelled interval quotient. -/
theorem op7379 : Curated100Frontier7379 :=
  ⟨X, inferInstance, beta, inferInstance, rigid⟩

/-- TBE-OP-7426 follows from the labelled interval quotient. -/
theorem op7426 : Curated100Frontier7426 :=
  ⟨X, inferInstance, inferInstance, rigid, no_ct⟩

/-- TBE-OP-7949 follows from the labelled interval quotient. -/
theorem op7949 : Curated100Frontier7949 :=
  ⟨X, inferInstance, rigid, no_hp, no_sep⟩

/-- TBE-OP-8015 follows from the labelled interval quotient. -/
theorem op8015 : Curated100Frontier8015 :=
  ⟨X, inferInstance, beta, rigid, no_sep⟩

/-- TBE-OP-8102 follows from the labelled interval quotient. -/
theorem op8102 : Curated100Frontier8102 :=
  ⟨X, inferInstance, rigid, no_ct, no_dispersion⟩

/-- TBE-OP-8300 follows from the labelled interval quotient. -/
theorem op8300 : Curated100Frontier8300 :=
  ⟨X, inferInstance, coreCompactSpace_of_locallyCompactSpace, rigid, no_ct⟩

/-- TBE-OP-8776 follows from the labelled interval quotient. -/
theorem op8776 : Curated100Frontier8776 :=
  ⟨X, inferInstance, rigid, no_cn, no_sep⟩

/-- TBE-OP-8818 follows from the labelled interval quotient. -/
theorem op8818 : Curated100Frontier8818 :=
  ⟨X, inferInstance, beta, rigid, large.not_ge⟩

/-- TBE-OP-9227 follows from the labelled interval quotient. -/
theorem op9227 : Curated100Frontier9227 :=
  ⟨X, inferInstance, (haveI := arc; .of_injectivelyPathConnectedSpace), beta, rigid⟩

/-- TBE-OP-9235 follows from the labelled interval quotient. -/
theorem op9235 : Curated100Frontier9235 :=
  ⟨X, inferInstance, beta, (haveI := local_arc; .of_locallyInjectivelyPathConnectedSpace), rigid⟩

/-- TBE-OP-9274 follows from the labelled interval quotient. -/
theorem op9274 : Curated100Frontier9274 :=
  ⟨X, inferInstance, beta, rigid, no_dispersion⟩

/-- TBE-OP-9352 follows from the labelled interval quotient. -/
theorem op9352 : Curated100Frontier9352 :=
  ⟨X, inferInstance, (haveI := local_arc; .of_locallyInjectivelyPathConnectedSpace), rigid,
      no_frechet⟩

/-- TBE-OP-9388 follows from the labelled interval quotient. -/
theorem op9388 : Curated100Frontier9388 :=
  ⟨X, inferInstance, beta, rigid, no_weight⟩

/-- TBE-OP-9605 follows from the labelled interval quotient. -/
theorem op9605 : Curated100Frontier9605 :=
  ⟨X, inferInstance, (haveI := arc; .of_injectivelyPathConnectedSpace), rigid, no_ct⟩

/-- TBE-OP-9633 follows from the labelled interval quotient. -/
theorem op9633 : Curated100Frontier9633 :=
  ⟨X, inferInstance, (haveI := local_arc; .of_locallyInjectivelyPathConnectedSpace), rigid, no_ct⟩

/-- TBE-OP-9675 follows from the labelled interval quotient. -/
theorem op9675 : Curated100Frontier9675 :=
  ⟨X, inferInstance, (haveI := arc; .of_injectivelyPathConnectedSpace), rigid, no_frechet⟩

/-- TBE-OP-9698 follows from the labelled interval quotient. -/
theorem op9698 : Curated100Frontier9698 :=
  ⟨X, inferInstance, (haveI := local_arc; .of_locallyInjectivelyPathConnectedSpace), rigid,
      no_radial⟩

/-- TBE-OP-9845 follows from the labelled interval quotient. -/
theorem op9845 : Curated100Frontier9845 :=
  ⟨X, inferInstance, beta, coreCompactSpace_of_locallyCompactSpace, rigid⟩

/-- TBE-OP-9898 follows from the labelled interval quotient. -/
theorem op9898 : Curated100Frontier9898 :=
  ⟨X, inferInstance, (haveI := arc; .of_injectivelyPathConnectedSpace), rigid, no_sequential⟩

/-- TBE-OP-9911 follows from the labelled interval quotient. -/
theorem op9911 : Curated100Frontier9911 :=
  ⟨X, inferInstance, (haveI := local_arc; .of_locallyInjectivelyPathConnectedSpace), rigid,
      no_sequential⟩

/-- TBE-OP-10005 follows from the labelled interval quotient. -/
theorem op10005 : Curated100Frontier10005 :=
  ⟨X, inferInstance, (haveI := arc; .of_injectivelyPathConnectedSpace), rigid, no_radial⟩

/-- TBE-OP-10199 follows from the labelled interval quotient. -/
theorem op10199 : Curated100Frontier10199 :=
  ⟨X, inferInstance, (haveI := arc; .of_injectivelyPathConnectedSpace), rigid, no_hp⟩

/-- TBE-OP-10260 follows from the labelled interval quotient. -/
theorem op10260 : Curated100Frontier10260 :=
  ⟨X, inferInstance, (haveI := local_arc; .of_locallyInjectivelyPathConnectedSpace), rigid, no_hp⟩

/-- TBE-OP-10723 follows from the labelled interval quotient. -/
theorem op10723 : Curated100Frontier10723 :=
  ⟨X, inferInstance, (haveI := arc; .of_injectivelyPathConnectedSpace), rigid, no_cn⟩

/-- TBE-OP-10784 follows from the labelled interval quotient. -/
theorem op10784 : Curated100Frontier10784 :=
  ⟨X, inferInstance, (haveI := local_arc; .of_locallyInjectivelyPathConnectedSpace), rigid, no_cn⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6663

end
end _Consolidated_021

-- Source: TbeOp6664/RadialCases.lean
section _Consolidated_022

/-!
# Radiality and a coarser metrizable topology

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6664.RadialCases

open FrontierMined BiconnectedGroups

/-- TBE-OP-9340. A radial submetrizable space is sequential. -/
theorem op9340 : ¬Curated100Frontier9340 := by
  rintro ⟨X, t, hr, hs, hn⟩
  have : FrechetUrysohnSpace X := RadialSpace.frechetUrysohn_of_submetrizable
  exact hn inferInstance

/-- TBE-OP-9837. Uncountable tightness rules out radiality for the biconnected group. -/
theorem op9837 : Curated100Frontier9837 := by
  refine ⟨Example, inferInstance, inferInstance, inferInstance, ?_⟩
  intro h
  have : FrechetUrysohnSpace Example := RadialSpace.frechetUrysohn_of_submetrizable
  exact not_countablyTight_example CompactHausdorff.sequential_countablyTight

end TopologyByExample.OpenProblems.Solutions.TbeOp6664.RadialCases

end
end _Consolidated_022

-- Source: TbeOp6680/Powers.lean
section _Consolidated_023

/-!
# Further properties of the finite support space over the three-point fork

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.ForkPowerExamples

open FrontierMined ForkPower

private theorem not_second_category : ¬¬IsMeagre (Set.univ : Set ForkPower) :=
  not_not.mpr meagre

private theorem has_anticompact : AnticompactSpace ForkPower := inferInstance

private theorem has_contractible : ContractibleSpace ForkPower := inferInstance

private theorem has_simplyConnected : SimplyConnectedSpace ForkPower := inferInstance

private theorem no_hasNontrivialConvergentSequence : ¬(HasNontrivialConvergentSequence
    ForkPower) :=
  not_hasNontrivialConvergentSequence_of_anticompactSpace

private theorem has_locallyPathConnected : LocallyPathConnectedSpace ForkPower := inferInstance

/-- TBE-OP-9223 follows from the finite support space over the three-point fork. -/
theorem op9223 : Curated100Frontier9223 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_contractible, not_ccc⟩

/-- TBE-OP-9513 follows from the finite support space over the three-point fork. -/
theorem op9513 : Curated100Frontier9513 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_contractible, not_second_category⟩

/-- TBE-OP-9549 follows from the finite support space over the three-point fork. -/
theorem op9549 : Curated100Frontier9549 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_simplyConnected, not_ccc⟩

/-- TBE-OP-9577 follows from the finite support space over the three-point fork. -/
theorem op9577 : Curated100Frontier9577 :=
  ⟨ForkPower, inferInstance, has_simplyConnected, not_baire, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-9593 follows from the finite support space over the three-point fork. -/
theorem op9593 : Curated100Frontier9593 :=
  ⟨ForkPower, inferInstance, has_simplyConnected, no_hasNontrivialConvergentSequence,
    not_separable⟩

/-- TBE-OP-9826 follows from the finite support space over the three-point fork. -/
theorem op9826 : Curated100Frontier9826 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_contractible, not_separable⟩

/-- TBE-OP-9829 follows from the finite support space over the three-point fork. -/
theorem op9829 : Curated100Frontier9829 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_contractible, not_baire⟩

/-- TBE-OP-9832 follows from the finite support space over the three-point fork. -/
theorem op9832 : Curated100Frontier9832 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_simplyConnected, not_second_category⟩

/-- TBE-OP-9846 follows from the finite support space over the three-point fork. -/
theorem op9846 : Curated100Frontier9846 :=
  ⟨ForkPower, inferInstance, has_contractible, not_ccc, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10015 follows from the finite support space over the three-point fork. -/
theorem op10015 : Curated100Frontier10015 :=
  ⟨ForkPower, inferInstance, has_contractible, no_hasNontrivialConvergentSequence,
    not_second_category⟩

/-- TBE-OP-10060 follows from the finite support space over the three-point fork. -/
theorem op10060 : Curated100Frontier10060 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_simplyConnected, not_baire⟩

/-- TBE-OP-10062 follows from the finite support space over the three-point fork. -/
theorem op10062 : Curated100Frontier10062 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_simplyConnected, not_separable⟩

/-- TBE-OP-10079 follows from the finite support space over the three-point fork. -/
theorem op10079 : Curated100Frontier10079 :=
  ⟨ForkPower, inferInstance, has_contractible, no_hasNontrivialConvergentSequence,
    not_separable⟩

/-- TBE-OP-10118 follows from the finite support space over the three-point fork. -/
theorem op10118 : Curated100Frontier10118 :=
  ⟨ForkPower, inferInstance, has_contractible, not_baire, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10131 follows from the finite support space over the three-point fork. -/
theorem op10131 : Curated100Frontier10131 :=
  ⟨ForkPower, inferInstance, has_simplyConnected, not_ccc, no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10139 follows from the finite support space over the three-point fork. -/
theorem op10139 : Curated100Frontier10139 :=
  ⟨ForkPower, inferInstance, has_simplyConnected, no_hasNontrivialConvergentSequence,
    not_second_category⟩

/-- TBE-OP-10770 follows from the finite support space over the three-point fork. -/
theorem op10770 : Curated100Frontier10770 :=
  ⟨ForkPower, inferInstance, has_locallyPathConnected, not_baire,
    no_hasNontrivialConvergentSequence⟩

/-- TBE-OP-10927 follows from the finite support space over the three-point fork. -/
theorem op10927 : Curated100Frontier10927 :=
  ⟨ForkPower, inferInstance, has_anticompact, has_locallyPathConnected, not_baire⟩

end TopologyByExample.OpenProblems.Solutions.ForkPowerExamples

end
end _Consolidated_023
