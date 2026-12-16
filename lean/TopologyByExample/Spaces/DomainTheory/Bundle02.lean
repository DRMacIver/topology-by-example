/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.NoetherianSpace
public import Mathlib.Topology.Order
public import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.Circle
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle05
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.DomainTheory.Bundle01
public import TopologyByExample.Theorems.DomainTheory.Bundle02
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Polish.Bundle02
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Spaces.DomainTheory.Bundle02`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.FortissimoSierpinski
section _Consolidated_001

/-!
# The fortissimo space glued to Sierpiński space

In this file we define `TopologyByExample.FortissimoSierpinski`: the points `pt a`, `a : ω₁`,
together with two further points `p` and `q`. Every point other than `p` is isolated, and a set
containing `p` is open when it contains `q` and all but countably many of the points `pt a`.

So `p` lies in the closure of the isolated point `q`, and the space is not R₀. Gluing the fortissimo
space on `ω₁` and Sierpiński space at their limit points gives this space: the map from their sum
sending both limit points to `p` is a quotient map, and it identifies no other points.

Every point but `p` is isolated, and `{p}` is not open, so the space is almost discrete. A set
containing `p` is closed, so an open set containing `p` is clopen; with the isolated singletons and
`{q}` (whose closure `{p, q}` has interior `{q}`) these form a base of regular open sets, and the
space is semiregular. Compact sets are finite, while the space is uncountable. The space is
Lindelöf and paracompact. Each `{pt a}` is clopen, so the space is not connected; the component of
`p` lies in `{p, q}`, which is not open, so it is not locally connected. The set of all points
`pt a` has `p` in its closure but contains no sequence converging to `p`, so the space is not
sequential; and a countably infinite set of points `pt a` has no accumulation point, so the space is
not limit point compact.

## Main definitions

* `TopologyByExample.FortissimoSierpinski`: the space.
* `TopologyByExample.FortissimoSierpinski.glue`: the gluing map from the sum of the fortissimo
  space on `ω₁` and Sierpiński space.

## Main statements

* `TopologyByExample.FortissimoSierpinski.isOpen_iff`: the open sets.
* `TopologyByExample.FortissimoSierpinski.not_r0Space`,
  `TopologyByExample.FortissimoSierpinski.almostDiscreteSpace`,
  `TopologyByExample.FortissimoSierpinski.anticompactSpace`,
  `TopologyByExample.FortissimoSierpinski.not_countable`,
  `TopologyByExample.FortissimoSierpinski.lindelofSpace`,
  `TopologyByExample.FortissimoSierpinski.not_preconnectedSpace`,
  `TopologyByExample.FortissimoSierpinski.not_locallyConnectedSpace`,
  `TopologyByExample.FortissimoSierpinski.semiregularSpace`,
  `TopologyByExample.FortissimoSierpinski.paracompactSpace`,
  `TopologyByExample.FortissimoSierpinski.not_sequentialSpace`,
  `TopologyByExample.FortissimoSierpinski.not_limitPointCompact`: the values of the space.
* `TopologyByExample.FortissimoSierpinski.isQuotientMap_glue`,
  `TopologyByExample.FortissimoSierpinski.glue_eq_glue_iff`,
  `TopologyByExample.FortissimoSierpinski.isQuotientMap_glue_and_glue_eq_glue_iff`: the gluing
  description.
* `TopologyByExample.FortissimoSierpinski.not_tendsto_p`: no sequence of points `pt a` converges
  to `p`.

## Tags

fortissimo space, Sierpiński space, gluing, not R₀, almost discrete, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The points of the fortissimo space glued to Sierpiński space: a point `pt a` for each countable
ordinal `a`, and two further points `p` and `q`. -/
inductive FortissimoSierpinski : Type
  /-- The isolated points indexed by the countable ordinals. -/
  | pt (a : OmegaOne)
  /-- The limit point. -/
  | p
  /-- The isolated point lying in every neighbourhood of `p`. -/
  | q

namespace FortissimoSierpinski

/-- The space has a point. -/
instance : Inhabited FortissimoSierpinski := ⟨p⟩

/-- No point `pt a` is `p`. -/
@[simp] theorem pt_ne_p (a : OmegaOne) : pt a ≠ p := nofun

/-- No point `pt a` is `q`. -/
@[simp] theorem pt_ne_q (a : OmegaOne) : pt a ≠ q := nofun

/-- The points `p` and `q` are distinct. -/
@[simp] theorem p_ne_q : p ≠ q := nofun

/-- The points `q` and `p` are distinct. -/
@[simp] theorem q_ne_p : q ≠ p := nofun

/-- The points `pt a` are distinct. -/
theorem pt_injective : Function.Injective pt := fun _ _ h ↦ pt.inj h

/-- A set is open if, whenever it contains `p`, it contains `q` and all but countably many of the
points `pt a`. -/
instance instTopologicalSpace : TopologicalSpace FortissimoSierpinski where
  IsOpen U := p ∈ U → q ∈ U ∧ {a | pt a ∉ U}.Countable
  isOpen_univ := by simp
  isOpen_inter s t hs ht h := by
    obtain ⟨hqs, hs⟩ := hs h.1
    obtain ⟨hqt, ht⟩ := ht h.2
    refine ⟨⟨hqs, hqt⟩, (hs.union ht).mono fun a ha ↦ ?_⟩
    by_contra h'
    simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h'
    exact ha ⟨h'.1, h'.2⟩
  isOpen_sUnion S hS h := by
    obtain ⟨t, ht, hpt⟩ := mem_sUnion.1 h
    obtain ⟨hq, hc⟩ := hS t ht hpt
    exact ⟨mem_sUnion.2 ⟨t, ht, hq⟩, hc.mono fun a ha ↦ by
      intro h'
      exact ha (mem_sUnion.2 ⟨t, ht, h'⟩)⟩

/-- The open sets of the space, by definition. -/
theorem isOpen_iff {U : Set FortissimoSierpinski} :
    IsOpen U ↔ (p ∈ U → q ∈ U ∧ {a | pt a ∉ U}.Countable) :=
  Iff.rfl

/-- A set not containing `p` is open. -/
theorem isOpen_of_p_notMem {U : Set FortissimoSierpinski} (h : p ∉ U) : IsOpen U :=
  fun h' ↦ absurd h' h

/-- A set containing `p` is closed. -/
theorem isClosed_of_p_mem {U : Set FortissimoSierpinski} (h : p ∈ U) : IsClosed U :=
  isOpen_compl_iff.1 (isOpen_of_p_notMem fun h' ↦ h' h)

/-- Every point other than `p` is isolated. -/
theorem isOpen_singleton_of_ne {x : FortissimoSierpinski} (hx : x ≠ p) : IsOpen {x} :=
  isOpen_of_p_notMem fun h ↦ hx (mem_singleton_iff.1 h).symm

/-- The singleton of `p` is not open. -/
theorem not_isOpen_singleton_p : ¬IsOpen ({p} : Set FortissimoSierpinski) :=
  fun h ↦ q_ne_p (h rfl).1

/-- Every neighbourhood of `p` contains `q`. -/
theorem q_mem_of_mem_nhds {U : Set FortissimoSierpinski} (hU : U ∈ 𝓝 p) : q ∈ U := by
  obtain ⟨V, hVU, hV, hpV⟩ := mem_nhds_iff.1 hU
  exact hVU (hV hpV).1

/-- The point `q` specializes to `p`: `p` lies in the closure of `{q}`. -/
theorem q_specializes_p : q ⤳ p :=
  specializes_iff_forall_open.2 fun _ hs hp ↦ (hs hp).1

/-- The space is not R₀: `p` lies in the closure of `{q}`, but `q` is isolated and so not in the
closure of `{p}`. -/
theorem not_r0Space : ¬R0Space FortissimoSierpinski := fun _ ↦ by
  have h : p ⤳ q := q_specializes_p.symm
  exact p_ne_q (mem_singleton_iff.1
    (specializes_iff_forall_open.1 h {q} (isOpen_singleton_of_ne q_ne_p) rfl))

/-- The space is almost discrete: `p` is its only point that is not isolated. -/
theorem almostDiscreteSpace : AlmostDiscreteSpace FortissimoSierpinski :=
  ⟨⟨p, not_isOpen_singleton_p, fun _ hx ↦ isOpen_singleton_of_ne hx⟩⟩

/-- The space is uncountable. -/
instance instUncountable : Uncountable FortissimoSierpinski :=
  pt_injective.uncountable

/-- The space is not countable. -/
theorem not_countable : ¬Countable FortissimoSierpinski :=
  _root_.not_countable

/-- A set of points `pt a` with countably many indices is closed. -/
theorem isClosed_image_pt {A : Set OmegaOne} (hA : A.Countable) : IsClosed (pt '' A) := by
  rw [← isOpen_compl_iff]
  intro _
  refine ⟨fun ⟨a, _, h⟩ ↦ pt_ne_q a h, hA.mono fun a ha ↦ ?_⟩
  simp only [mem_ofPred_eq, mem_compl_iff, not_not] at ha
  obtain ⟨b, hb, hba⟩ := ha
  exact pt_injective hba ▸ hb

/-- A set of points `pt a` is discrete. -/
theorem isDiscrete_image_pt (A : Set OmegaOne) : IsDiscrete (pt '' A) :=
  isDiscrete_iff_forall_mem_exists_isOpen.2 fun _ ⟨a, haA, ha⟩ ↦ by
    subst ha
    refine ⟨{pt a}, isOpen_singleton_of_ne (pt_ne_p a), ?_⟩
    ext z
    simp only [mem_inter_iff, mem_singleton_iff]
    constructor
    · exact fun h ↦ h.1
    · rintro rfl
      exact ⟨rfl, a, haA, rfl⟩

/-- The space is anticompact: its compact sets are finite. An infinite compact set would contain
infinitely many points `pt a`, and a countably infinite set of them is closed and discrete. -/
theorem anticompactSpace : AnticompactSpace FortissimoSierpinski := by
  refine ⟨fun K hK ↦ ?_⟩
  have hfin : (pt ⁻¹' K).Finite := by
    by_contra hinf
    obtain ⟨T, hTK, hTc, hTi⟩ := Set.Infinite.exists_subset_countable_infinite hinf
    have hsub : pt '' T ⊆ K := image_subset_iff.2 hTK
    exact hTi ((((hK.of_isClosed_subset (isClosed_image_pt hTc) hsub).finite
      (isDiscrete_image_pt T))).of_finite_image pt_injective.injOn)
  refine ((hfin.image pt).union (toFinite ({p, q} : Set FortissimoSierpinski))).subset
    fun x hx ↦ ?_
  cases x with
  | pt a => exact Or.inl ⟨a, hx, rfl⟩
  | p => exact Or.inr (Or.inl rfl)
  | q => exact Or.inr (Or.inr rfl)

/-- The space is Lindelöf: a member of an open cover containing `p` misses only countably many
points. -/
theorem lindelofSpace : LindelofSpace FortissimoSierpinski := by
  refine ⟨isLindelof_iff_countable_subcover.2 fun {ι} U hU hcover ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcover (mem_univ p))
  have hc : ((U i)ᶜ).Countable := by
    refine (((hU i hi).2).image pt).mono fun z hz ↦ ?_
    cases z with
    | pt a => exact ⟨a, hz, rfl⟩
    | p => exact absurd hi hz
    | q => exact absurd (hU i hi).1 hz
  obtain ⟨r, hr, hrU⟩ := hc.isLindelof.elim_countable_subcover U hU fun z _ ↦ hcover (mem_univ z)
  refine ⟨insert i r, hr.insert i, fun z _ ↦ ?_⟩
  by_cases hz : z ∈ U i
  · exact mem_iUnion₂.2 ⟨i, mem_insert _ _, hz⟩
  · obtain ⟨j, hj, hzj⟩ := mem_iUnion₂.1 (hrU hz)
    exact mem_iUnion₂.2 ⟨j, mem_insert_of_mem _ hj, hzj⟩

/-- Each point `pt a` is a clopen singleton. -/
theorem isClopen_singleton_pt (a : OmegaOne) : IsClopen ({pt a} : Set FortissimoSierpinski) :=
  ⟨isOpen_compl_iff.1 (fun _ ↦ ⟨fun h ↦ pt_ne_q a (mem_singleton_iff.1 h).symm,
    (countable_singleton a).mono fun b hb ↦ by
      simp only [mem_ofPred_eq, mem_compl_iff, not_not, mem_singleton_iff] at hb
      exact mem_singleton_iff.2 (pt_injective hb)⟩),
    isOpen_singleton_of_ne (pt_ne_p a)⟩

/-- The space is not connected: the singleton of a point `pt a` is clopen. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace FortissimoSierpinski := fun _ ↦ by
  rcases isClopen_iff.1 (isClopen_singleton_pt (Classical.arbitrary OmegaOne)) with h | h
  · exact (singleton_nonempty _).ne_empty h
  · exact pt_ne_p _ (mem_singleton_iff.1 (h ▸ mem_univ p)).symm

/-- The connected component of `p` contains no point `pt a`. -/
theorem pt_notMem_connectedComponent_p (a : OmegaOne) : pt a ∉ connectedComponent p := fun h ↦
  ((isClopen_singleton_pt a).compl.connectedComponent_subset (mem_compl_singleton_iff.2
    (pt_ne_p a).symm)) h rfl

/-- The space is not locally connected: the connected component of `p` is not open, since it
contains no point `pt a`. -/
theorem not_open_components : ¬∀ x : FortissimoSierpinski, IsOpen (connectedComponent x) := by
  intro h
  have hc := ((h p) mem_connectedComponent).2
  have : {a : OmegaOne | pt a ∉ connectedComponent p} = univ :=
    eq_univ_of_forall pt_notMem_connectedComponent_p
  rw [this] at hc
  exact not_countable_univ hc

/-- Local connectedness would make all components open. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace FortissimoSierpinski :=
  fun _ ↦ not_open_components fun _ ↦ isOpen_connectedComponent

/-- The closure of `{q}` is `{p, q}`, whose interior is `{q}`: so `{q}` is regular open. -/
theorem isRegularOpen_singleton_q : IsRegularOpen ({q} : Set FortissimoSierpinski) := by
  refine OpcSequentialFan.interior_closure_eq_of_subset (C := {p, q})
    (isOpen_singleton_of_ne q_ne_p) (isClosed_of_p_mem (mem_insert p _))
    (singleton_subset_iff.2 (mem_insert_of_mem _ rfl)) fun x hx ↦ ?_
  obtain ⟨O, hOC, hO, hxO⟩ := mem_interior.1 hx
  cases x with
  | pt a => exact absurd (hOC hxO) (by simp)
  | q => rfl
  | p =>
    exfalso
    have hc := (hO hxO).2
    have : {a : OmegaOne | pt a ∉ O} = univ :=
      eq_univ_of_forall fun a h ↦ by simpa using hOC h
    rw [this] at hc
    exact not_countable_univ hc

/-- The space is semiregular: the points other than `p` and `q` are clopen, `{q}` is regular open,
and an open set containing `p` is clopen. -/
theorem semiregularSpace : SemiregularSpace FortissimoSierpinski := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs.isOpen) ?_
  intro x u hx hu
  cases x with
  | pt a =>
    exact ⟨{pt a}, IsClopen.isRegularOpen (isClopen_singleton_pt a), rfl,
      singleton_subset_iff.2 hx⟩
  | q => exact ⟨{q}, isRegularOpen_singleton_q, rfl, singleton_subset_iff.2 hx⟩
  | p => exact ⟨u, IsClopen.isRegularOpen ⟨isClosed_of_p_mem hx, hu⟩, hx, subset_rfl⟩

/-- The index of the cover member chosen for each point, used to show paracompactness. -/
noncomputable def coverIndex {α : Type} (s : α → Set FortissimoSierpinski) (a₀ : α)
    (hcover : ⋃ a, s a = univ) (x : FortissimoSierpinski) : α :=
  open Classical in
  if x ∈ s a₀ then a₀ else (mem_iUnion.1 (hcover ▸ mem_univ x)).choose

/-- Each point lies in the cover member of its chosen index. -/
theorem mem_coverIndex {α : Type} (s : α → Set FortissimoSierpinski) (a₀ : α)
    (hcover : ⋃ a, s a = univ) (x : FortissimoSierpinski) : x ∈ s (coverIndex s a₀ hcover x) := by
  unfold coverIndex
  split_ifs with h
  · exact h
  · exact (mem_iUnion.1 (hcover ▸ mem_univ x)).choose_spec

/-- The space is paracompact: choosing for each point one member of the cover containing it, and
for all points of one member containing `p` that member, partitions the space into open sets
refining the cover. -/
theorem paracompactSpace : ParacompactSpace FortissimoSierpinski := by
  refine ⟨fun α s hs hcover ↦ ?_⟩
  obtain ⟨a₀, ha₀⟩ := mem_iUnion.1 (hcover ▸ mem_univ p)
  set c := coverIndex s a₀ hcover
  have hc₀ : ∀ x ∈ s a₀, c x = a₀ := fun x hx ↦ by simp [c, coverIndex, hx]
  refine ⟨α, fun a ↦ {x | c x = a}, fun a ↦ ?_, ?_, fun x ↦ ?_, fun a ↦ ⟨a, ?_⟩⟩
  · intro hp
    have ha : a = a₀ := (show c p = a from hp).symm.trans (hc₀ p ha₀)
    rw [ha]
    obtain ⟨hq, hcount⟩ := hs a₀ ha₀
    exact ⟨hc₀ q hq, hcount.mono fun b hb ↦ by
      intro h
      exact hb (hc₀ _ h)⟩
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨c x, rfl⟩
  · refine ⟨{y | c y = c x}, ?_, (finite_singleton (c x)).subset ?_⟩
    · refine (show IsOpen {y | c y = c x} from ?_).mem_nhds rfl
      intro hp
      have ha : c x = a₀ := hp.symm.trans (hc₀ p ha₀)
      obtain ⟨hq, hcount⟩ := hs a₀ ha₀
      refine ⟨(hc₀ q hq).trans ha.symm, hcount.mono fun b hb ↦ ?_⟩
      intro h
      exact hb ((hc₀ _ h).trans ha.symm)
    · rintro b ⟨y, hyb, hyx⟩
      exact (show c y = b from hyb).symm.trans hyx
  · rintro x rfl
    exact mem_coverIndex s a₀ hcover x

/-- No sequence of points `pt a` converges to `p`: its terms are missed by an open set containing
`p`. -/
theorem not_tendsto_p (u : ℕ → OmegaOne) : ¬Tendsto (fun n ↦ pt (u n)) atTop (𝓝 p) := by
  intro h
  have hU : IsOpen ((range fun n ↦ pt (u n))ᶜ) := by
    intro _
    refine ⟨fun ⟨n, hn⟩ ↦ pt_ne_q _ hn, (countable_range u).mono fun a ha ↦ ?_⟩
    simp only [mem_ofPred_eq, mem_compl_iff, not_not] at ha
    obtain ⟨n, hn⟩ := ha
    exact ⟨n, pt_injective hn⟩
  obtain ⟨n, hn⟩ := (h.eventually_mem (hU.mem_nhds (fun ⟨n, hn⟩ ↦ pt_ne_p _ hn))).exists
  exact hn ⟨n, rfl⟩

/-- The space is not sequential: the set of all points `pt a` is sequentially closed, since no
sequence of its points converges to `p` or to the isolated point `q`, but `p` lies in its closure.
-/
theorem not_sequentialSpace : ¬SequentialSpace FortissimoSierpinski := fun _ ↦ by
  have hseq : IsSeqClosed (range pt) := by
    intro x y hx hy
    choose u hu using hx
    have hxu : x = fun n ↦ pt (u n) := funext fun n ↦ (hu n).symm
    subst hxu
    cases y with
    | pt a => exact ⟨a, rfl⟩
    | p => exact absurd hy (not_tendsto_p u)
    | q =>
      obtain ⟨n, hn⟩ := (hy.eventually_mem
        ((isOpen_singleton_of_ne q_ne_p).mem_nhds rfl)).exists
      exact absurd (mem_singleton_iff.1 hn) (pt_ne_q _)
  have hp : p ∈ closure (range pt) := by
    rw [mem_closure_iff]
    intro O hO hpO
    have : ∃ a, pt a ∈ O := by
      by_contra hno
      push Not at hno
      exact not_countable_univ ((hO hpO).2.mono fun a _ ↦ hno a)
    obtain ⟨a, ha⟩ := this
    exact ⟨pt a, ha, a, rfl⟩
  obtain ⟨a, ha⟩ := (hseq.isClosed.closure_eq ▸ hp : p ∈ range pt)
  exact pt_ne_p a ha

/-- The space is not limit point compact: an infinite countable set of points `pt a` has no
accumulation point. -/
theorem not_limitPointCompact :
    ¬∀ s : Set FortissimoSierpinski, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro h
  obtain ⟨T, -, hTc, hTi⟩ := Set.Infinite.exists_subset_countable_infinite
    (infinite_univ (α := OmegaOne))
  obtain ⟨x, hx⟩ := h (pt '' T) (hTi.image pt_injective.injOn)
  have hcl : IsClosed (pt '' T) := isClosed_image_pt hTc
  cases x with
  | p =>
    obtain ⟨y, ⟨hyU, hyT⟩, -⟩ := accPt_iff_nhds.1 hx _ (hcl.isOpen_compl.mem_nhds
      fun ⟨a, _, ha⟩ ↦ pt_ne_p a ha)
    exact hyU hyT
  | pt a =>
    obtain ⟨y, ⟨hy, -⟩, hne⟩ := accPt_iff_nhds.1 hx _
      ((isOpen_singleton_of_ne (pt_ne_p a)).mem_nhds rfl)
    exact hne hy
  | q =>
    obtain ⟨y, ⟨hy, -⟩, hne⟩ := accPt_iff_nhds.1 hx _
      ((isOpen_singleton_of_ne q_ne_p).mem_nhds rfl)
    exact hne hy

/-! ### Gluing the fortissimo space and Sierpiński space -/

/-- The gluing map from the sum of the fortissimo space on `ω₁` and Sierpiński space: the new point
of the fortissimo space and the closed point `False` of Sierpiński space go to `p`, the open point
`True` to `q`, and each point `a` of `ω₁` to `pt a`. -/
noncomputable def glue : Fortissimo OmegaOne ⊕ Prop → FortissimoSierpinski
  | .inl z => Fortissimo.rec p pt z
  | .inr P => open Classical in if P then q else p

/-- The gluing map sends the new point of the fortissimo space to `p`. -/
@[simp] theorem glue_inl_point : glue (.inl Fortissimo.point) = p := rfl

/-- The gluing map sends a point `a` of `ω₁` to `pt a`. -/
@[simp] theorem glue_inl_some (a : OmegaOne) : glue (.inl (a : Fortissimo OmegaOne)) = pt a := rfl

/-- The gluing map sends the open point of Sierpiński space to `q`. -/
@[simp] theorem glue_inr_true : glue (.inr True) = q := by simp [glue]

/-- The gluing map sends the closed point of Sierpiński space to `p`. -/
@[simp] theorem glue_inr_false : glue (.inr False) = p := by simp [glue]

/-- The open sets of Sierpiński space: a set is open if it contains `True` whenever it contains
`False`. -/
theorem isOpen_prop_iff {t : Set Prop} : IsOpen t ↔ (False ∈ t → True ∈ t) := by
  refine ⟨fun h hf ↦ ?_, fun h ↦ isOpen_iff_mem_nhds.2 fun P hP ↦ ?_⟩
  · have : t ∈ 𝓝 False := h.mem_nhds hf
    rw [nhds_false, mem_top] at this
    exact this ▸ mem_univ True
  · by_cases hPt : P
    · rw [eq_true hPt, nhds_true, mem_pure]
      exact (eq_true hPt) ▸ hP
    · rw [eq_false hPt, nhds_false, mem_top]
      have hf : False ∈ t := (eq_false hPt) ▸ hP
      have ht := h hf
      exact eq_univ_of_forall fun Q ↦ by
        by_cases hQ : Q
        · exact (eq_true hQ) ▸ ht
        · exact (eq_false hQ) ▸ hf

/-- **Gluing.** The gluing map is a quotient map: the space is the sum of the fortissimo space on
`ω₁` and Sierpiński space with their limit points identified. -/
theorem isQuotientMap_glue : Topology.IsQuotientMap glue := by
  refine ⟨isCoinducing_iff.2 fun U ↦ ?_, fun x ↦ ?_⟩
  · rw [isOpen_sum_iff, Fortissimo.isOpen_iff, isOpen_prop_iff, isOpen_iff]
    simp only [mem_preimage, glue_inl_point, glue_inr_true, glue_inr_false]
    have hset : (Fortissimo.some ⁻¹' (Sum.inl ⁻¹' (glue ⁻¹' U)))ᶜ = {a | pt a ∉ U} := by
      ext a
      simp
    rw [hset]
    exact ⟨fun ⟨h1, h2⟩ hp ↦ ⟨h2 hp, h1 hp⟩, fun h ↦ ⟨fun hp ↦ (h hp).2, fun hp ↦ (h hp).1⟩⟩
  · cases x with
    | pt a => exact ⟨.inl a, rfl⟩
    | p => exact ⟨.inl Fortissimo.point, rfl⟩
    | q => exact ⟨.inr True, glue_inr_true⟩

/-- **Gluing.** The gluing map identifies only the two limit points: the new point of the
fortissimo space and the closed point of Sierpiński space. -/
theorem glue_eq_glue_iff {x y : Fortissimo OmegaOne ⊕ Prop} :
    glue x = glue y ↔ x = y ∨ (x = .inl Fortissimo.point ∧ y = .inr False) ∨
      (x = .inr False ∧ y = .inl Fortissimo.point) := by
  constructor
  · intro h
    rcases x with x | P <;> rcases y with y | Q
    · cases x <;> cases y <;> simp_all [pt_injective.eq_iff]
    · cases x with
      | point =>
        by_cases hQ : Q
        · simp [eq_true hQ] at h
        · simp [eq_false hQ]
      | coe a =>
        by_cases hQ : Q
        · simp [eq_true hQ] at h
        · simp [eq_false hQ] at h
    · cases y with
      | point =>
        by_cases hP : P
        · simp [eq_true hP] at h
        · simp [eq_false hP]
      | coe a =>
        by_cases hP : P
        · simp [eq_true hP] at h
        · simp [eq_false hP] at h
    · by_cases hP : P <;> by_cases hQ : Q <;> simp_all [eq_true, eq_false]
  · rintro (rfl | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩) <;> simp

/-- **Gluing.** The space is the fortissimo space on `ω₁` and Sierpiński space glued at their limit
points: the gluing map is a quotient map, and the only two points it identifies are the new point of
the fortissimo space and the closed point of Sierpiński space. -/
theorem isQuotientMap_glue_and_glue_eq_glue_iff :
    Topology.IsQuotientMap glue ∧ ∀ x y : Fortissimo OmegaOne ⊕ Prop,
      glue x = glue y ↔ x = y ∨ (x = .inl Fortissimo.point ∧ y = .inr False) ∨
        (x = .inr False ∧ y = .inl Fortissimo.point) :=
  ⟨isQuotientMap_glue, fun _ _ ↦ glue_eq_glue_iff⟩

end FortissimoSierpinski

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.KhalimskyLine
section _Consolidated_002

/-!
# The Khalimsky line

The *Khalimsky line* (or *digital line*) is the set of integers `ℤ` with the topology generated by
the singletons `{2i + 1}` of the odd integers and the triples `{2i - 1, 2i, 2i + 1}` around the
even ones. It is the upper set topology of the "zigzag" partial order on `ℤ` in which each even
integer lies below its two neighbours and there are no other relations: the smallest
neighbourhood of an odd integer is itself, and that of an even integer `n` is
`{n - 1, n, n + 1}`.

## Choice of type

`TopologyByExample.KhalimskyLine` is a structure wrapping an integer `toInt`, so that the usual
order of `ℤ` does not leak in. It carries the zigzag order
(`TopologyByExample.KhalimskyLine.le_def`) and the topology `Topology.upperSet`, with the instance
`Topology.IsUpperSet`.

## The values

* `instAlexandrovDiscrete` (by instance), `instCountable`;
* `preconnectedSpace`: a clopen set is both an upper and a lower set, so it contains the
  neighbours of each of its points;
* `scatteredSpace`: the order has no chain of more than two points;
* `semiregularSpace`: every smallest neighbourhood is regular open;
* `paracompactSpace`: the smallest neighbourhoods form a locally finite open cover;
* `locallyRelativelyCompactSpace`: smallest neighbourhoods are finite, and so are their closures;
* `not_limitPointCompact`: the even integers form an infinite set with no accumulation point.

## Results

* `TopologyByExample.KhalimskyLine.not_isPreconnected_compl_singleton`: removing any point
  disconnects the line.

## References

The space is π-Base's S000051 (CC BY 4.0).

## Tags

Khalimsky line, digital line, Alexandrov topology, upper set topology

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The Khalimsky line: the integers with the upper set topology of the zigzag order, in which
each even integer lies below its two neighbours. -/
@[ext]
structure KhalimskyLine : Type where
  /-- The integer. -/
  toInt : ℤ

namespace KhalimskyLine

/-- A point is determined by its integer. -/
theorem toInt_injective : Function.Injective toInt := fun _ _ ↦ KhalimskyLine.ext

/-- The zigzag order: `a ≤ b` iff `a = b`, or `a` is even and `b` is one of its neighbours. -/
instance : PartialOrder KhalimskyLine where
  le a b := a.toInt = b.toInt ∨
    (a.toInt % 2 = 0 ∧ (b.toInt = a.toInt + 1 ∨ b.toInt = a.toInt - 1))
  le_refl _ := Or.inl rfl
  le_trans _ _ _ := by omega
  le_antisymm a b h h' := KhalimskyLine.ext (by omega)

/-- The zigzag order, unfolded. -/
theorem le_def {a b : KhalimskyLine} : a ≤ b ↔ (a.toInt = b.toInt ∨
    (a.toInt % 2 = 0 ∧ (b.toInt = a.toInt + 1 ∨ b.toInt = a.toInt - 1))) := Iff.rfl

/-- In the zigzag order, `a < b` iff `a` is even and `b` is one of its neighbours. -/
theorem lt_def {a b : KhalimskyLine} : a < b ↔
    (a.toInt % 2 = 0 ∧ (b.toInt = a.toInt + 1 ∨ b.toInt = a.toInt - 1)) := by
  rw [lt_iff_le_and_ne, le_def, Ne, KhalimskyLine.ext_iff]
  omega

/-- The topology whose open sets are the upper sets of the zigzag order. -/
instance : TopologicalSpace KhalimskyLine := Topology.upperSet KhalimskyLine

/-- The topology is the upper set topology of the zigzag order. -/
instance : Topology.IsUpperSet KhalimskyLine := ⟨rfl⟩

/-- The Khalimsky line is nonempty. -/
instance : Nonempty KhalimskyLine := ⟨⟨0⟩⟩

/-- The Khalimsky line is countable. -/
instance instCountable : Countable KhalimskyLine := toInt_injective.countable

/-- The Khalimsky line is Alexandrov: its open sets are the upper sets. -/
instance instAlexandrovDiscrete : AlexandrovDiscrete KhalimskyLine := inferInstance

/-- The smallest neighbourhood `Ici a` of `a`: `a` itself, and its neighbours if `a` is even. -/
theorem mem_Ici {a b : KhalimskyLine} : b ∈ Ici a ↔ (a.toInt = b.toInt ∨
    (a.toInt % 2 = 0 ∧ (b.toInt = a.toInt + 1 ∨ b.toInt = a.toInt - 1))) := Iff.rfl

/-- The smallest neighbourhood `Ici a` of a point is open. -/
theorem isOpen_Ici (a : KhalimskyLine) : IsOpen (Ici a) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici a)

/-- The smallest neighbourhood of a point lies within distance one of it. -/
theorem toInt_sub_le_of_mem_Ici {a b : KhalimskyLine} (h : b ∈ Ici a) :
    |b.toInt - a.toInt| ≤ 1 := by
  rw [mem_Ici] at h
  rw [abs_le]
  omega

/-- The smallest neighbourhood of a point is finite. -/
theorem finite_Ici (a : KhalimskyLine) : (Ici a).Finite :=
  ((Set.finite_Icc (a.toInt - 1) (a.toInt + 1)).preimage toInt_injective.injOn).subset
    fun b hb ↦ by
      have := toInt_sub_le_of_mem_Ici hb
      rw [abs_le] at this
      exact ⟨by omega, by omega⟩

/-- A set that is both open and closed contains the two neighbours of each of its points. -/
theorem add_one_mem_and_sub_one_mem {s : Set KhalimskyLine} (hs : IsClopen s) {a : KhalimskyLine}
    (ha : a ∈ s) : (⟨a.toInt + 1⟩ : KhalimskyLine) ∈ s ∧ (⟨a.toInt - 1⟩ : KhalimskyLine) ∈ s := by
  have hu := Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hs.isOpen
  have hl := Topology.IsUpperSet.isClosed_iff_isLower.1 hs.isClosed
  rcases Int.emod_two_eq_zero_or_one a.toInt with h | h
  · exact ⟨hu (le_def.2 (Or.inr ⟨h, Or.inl rfl⟩)) ha, hu (le_def.2 (Or.inr ⟨h, Or.inr rfl⟩)) ha⟩
  · exact ⟨hl (le_def.2 (Or.inr ⟨by simp; omega, Or.inr (by simp)⟩)) ha,
      hl (le_def.2 (Or.inr ⟨by simp; omega, Or.inl (by simp)⟩)) ha⟩

/-- The Khalimsky line is connected: a nonempty clopen set contains the neighbours of each of its
points, so it is everything. -/
theorem preconnectedSpace : PreconnectedSpace KhalimskyLine := by
  refine preconnectedSpace_iff_clopen.2 fun s hs ↦ ?_
  rcases s.eq_empty_or_nonempty with h | ⟨a, ha⟩
  · exact Or.inl h
  refine Or.inr (eq_univ_of_forall fun b ↦ ?_)
  have key : ∀ n : ℕ,
      (⟨a.toInt + n⟩ : KhalimskyLine) ∈ s ∧ (⟨a.toInt - n⟩ : KhalimskyLine) ∈ s := by
    intro n
    induction n with
    | zero => simpa using ha
    | succ n ih =>
      refine ⟨?_, ?_⟩
      · have := (add_one_mem_and_sub_one_mem hs ih.1).1
        simpa [add_assoc] using this
      · have := (add_one_mem_and_sub_one_mem hs ih.2).2
        simpa [sub_sub] using this
  rcases le_total a.toInt b.toInt with h | h
  · have := (key (b.toInt - a.toInt).toNat).1
    rwa [Int.toNat_of_nonneg (by omega), add_sub_cancel] at this
  · have := (key (a.toInt - b.toInt).toNat).2
    rwa [Int.toNat_of_nonneg (by omega), sub_sub_cancel] at this

/-- The zigzag order has no strictly increasing sequence of more than two points. -/
instance : WellFoundedGT KhalimskyLine :=
  ⟨fun a ↦ Acc.intro a fun b hab ↦ Acc.intro b fun c hbc ↦ by
    have h1 := lt_def.1 hab
    have h2 := lt_def.1 hbc
    exfalso
    omega⟩

/-- The Khalimsky line is scattered: a maximal element of a nonempty set is isolated in it. -/
theorem scatteredSpace : ScatteredSpace KhalimskyLine := Topology.IsUpperSet.scatteredSpace

/-- The smallest neighbourhood of every point is regular open: the interior of its closure is
itself. -/
theorem interior_closure_Ici (a : KhalimskyLine) : interior (closure (Ici a)) = Ici a := by
  refine Subset.antisymm (fun x hx ↦ ?_) (interior_maximal subset_closure (isOpen_Ici a))
  rw [mem_interior_iff_mem_nhds, Topology.IsUpperSet.nhds_eq_principal_Ici, mem_principal,
    Topology.IsUpperSet.closure_eq_lowerClosure] at hx
  have hmem : ∀ y : KhalimskyLine, x ≤ y → ∃ w : KhalimskyLine, a ≤ w ∧ y ≤ w := fun y hy ↦ by
    obtain ⟨w, hw, hyw⟩ := mem_lowerClosure.1 (hx hy)
    exact ⟨w, hw, hyw⟩
  obtain ⟨w₀, ha₀, hx₀⟩ := hmem x le_rfl
  rw [le_def] at ha₀ hx₀
  rw [mem_Ici]
  rcases Int.emod_two_eq_zero_or_one x.toInt with hxe | hxo
  · obtain ⟨w₁, ha₁, hx₁⟩ := hmem ⟨x.toInt + 1⟩ (le_def.2 (Or.inr ⟨hxe, Or.inl rfl⟩))
    obtain ⟨w₂, ha₂, hx₂⟩ := hmem ⟨x.toInt - 1⟩ (le_def.2 (Or.inr ⟨hxe, Or.inr rfl⟩))
    rw [le_def] at ha₁ hx₁ ha₂ hx₂
    simp only at hx₁ hx₂
    omega
  · omega

/-- The Khalimsky line is semiregular: the smallest neighbourhoods, which form a base, are regular
open. -/
theorem semiregularSpace : SemiregularSpace KhalimskyLine := by
  refine ⟨TopologicalSpace.isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ ?_) ?_⟩
  · exact (show interior (closure s) = s from hs) ▸ isOpen_interior
  · intro a u hau hu
    exact ⟨Ici a, interior_closure_Ici a, self_mem_Ici,
      fun b hb ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hu hb hau⟩

/-- The Khalimsky line is paracompact: the smallest neighbourhoods refine every open cover, and
each of them meets the smallest neighbourhoods of at most five points. -/
theorem paracompactSpace : ParacompactSpace KhalimskyLine := by
  refine ⟨fun α s hso hsU ↦ ⟨KhalimskyLine, Ici, isOpen_Ici, ?_, fun x ↦ ?_, fun b ↦ ?_⟩⟩
  · exact eq_univ_of_forall fun x ↦ mem_iUnion.2 ⟨x, self_mem_Ici⟩
  · refine ⟨Ici x, (isOpen_Ici x).mem_nhds self_mem_Ici, ?_⟩
    refine ((Set.finite_Icc (x.toInt - 2) (x.toInt + 2)).preimage
      toInt_injective.injOn).subset ?_
    rintro b ⟨y, hyb, hyx⟩
    have h1 := toInt_sub_le_of_mem_Ici hyb
    have h2 := toInt_sub_le_of_mem_Ici hyx
    rw [abs_le] at h1 h2
    exact ⟨by omega, by omega⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.1 (hsU ▸ mem_univ b)
    exact ⟨i, fun y hy ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.1 (hso i) hy hi⟩

/-- The closure of the smallest neighbourhood of a point lies within distance two of it. -/
theorem closure_Ici_subset (a : KhalimskyLine) :
    closure (Ici a) ⊆ toInt ⁻¹' Icc (a.toInt - 2) (a.toInt + 2) := by
  rw [Topology.IsUpperSet.closure_eq_lowerClosure]
  intro b hb
  obtain ⟨w, hw, hbw⟩ := mem_lowerClosure.1 hb
  have h1 := toInt_sub_le_of_mem_Ici hw
  rw [abs_le] at h1
  rw [le_def] at hbw
  exact ⟨by omega, by omega⟩

/-- The Khalimsky line is locally relatively compact: the smallest neighbourhood of a point has
a finite closure. -/
theorem locallyRelativelyCompactSpace : LocallyRelativelyCompactSpace KhalimskyLine :=
  ⟨fun a ↦ ⟨Ici a, isOpen_Ici a, self_mem_Ici,
    (((Set.finite_Icc (a.toInt - 2) (a.toInt + 2)).preimage toInt_injective.injOn).subset
      (closure_Ici_subset a)).isCompact⟩⟩

/-- The even integers form an infinite set. -/
theorem infinite_setOf_even : {a : KhalimskyLine | a.toInt % 2 = 0}.Infinite :=
  infinite_of_injective_forall_mem (f := fun n : ℕ ↦ (⟨2 * (n : ℤ)⟩ : KhalimskyLine))
    (fun m n h ↦ by have := congrArg toInt h; simp at this; omega)
    fun n ↦ show 2 * (n : ℤ) % 2 = 0 by omega

/-- The Khalimsky line is not limit point compact: the even integers form an infinite set with no
accumulation point, since the smallest neighbourhood of any point contains at most one even
integer. -/
theorem not_limitPointCompact :
    ¬∀ s : Set KhalimskyLine, s.Infinite → ∃ x, AccPt x (𝓟 s) := fun h ↦ by
  obtain ⟨x, hx⟩ := h _ infinite_setOf_even
  obtain ⟨y, ⟨hy, hye⟩, hyx⟩ := accPt_iff_nhds.1 hx (Ici x) ((isOpen_Ici x).mem_nhds self_mem_Ici)
  rw [mem_Ici] at hy
  simp only [mem_ofPred_eq] at hye
  exact hyx (KhalimskyLine.ext (by omega))

/-- Every point of the Khalimsky line is a cut point: removing it leaves a space that is not
connected. -/
theorem not_isPreconnected_compl_singleton (x : KhalimskyLine) :
    ¬IsPreconnected ({x}ᶜ : Set KhalimskyLine) := by
  intro h
  have hne : ∀ n : ℤ, n ≠ 0 → (⟨x.toInt + n⟩ : KhalimskyLine) ∈ ({x}ᶜ : Set KhalimskyLine) :=
    fun n hn he ↦ hn (by have := congrArg toInt he; simpa using this)
  obtain ⟨z, hz, hzu, hzv⟩ := h {a | a.toInt < x.toInt + x.toInt % 2}
    {a | x.toInt - x.toInt % 2 < a.toInt}
    (Topology.IsUpperSet.isOpen_iff_isUpperSet.2 fun a b hab ha ↦ by
      rw [le_def] at hab
      simp only [mem_ofPred_eq] at ha ⊢
      omega)
    (Topology.IsUpperSet.isOpen_iff_isUpperSet.2 fun a b hab ha ↦ by
      rw [le_def] at hab
      simp only [mem_ofPred_eq] at ha ⊢
      omega)
    (fun y hy ↦ by
      have : y.toInt ≠ x.toInt := fun he ↦ hy (KhalimskyLine.ext he)
      simp only [mem_union, mem_ofPred_eq]
      omega)
    ⟨_, hne (-1) (by norm_num), show x.toInt + -1 < x.toInt + x.toInt % 2 by omega⟩
    ⟨_, hne 1 (by norm_num), show x.toInt - x.toInt % 2 < x.toInt + 1 by omega⟩
  have : z.toInt ≠ x.toInt := fun he ↦ hz (KhalimskyLine.ext he)
  simp only [mem_ofPred_eq] at hzu hzv
  omega

/-- The even integer `0` is a closed point of the Khalimsky line. -/
theorem hasClosedPoint : HasClosedPoint KhalimskyLine := by
  refine ⟨⟨0⟩, Topology.IsUpperSet.isClosed_iff_isLower.2 fun a b hab ha ↦ ?_⟩
  rw [mem_singleton_iff] at ha ⊢
  subst ha
  rw [le_def] at hab
  dsimp only at hab
  ext
  change b.toInt = 0
  omega

end KhalimskyLine

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.KhalimskyRank
section _Consolidated_003

/-!
# The two levels of the Khalimsky line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.KhalimskyLine

private theorem successor_in {x : KhalimskyLine} {s : Set KhalimskyLine}
    (hx : x ∈ cbDerivedSet s) : ∃ y ∈ s, x < y := by
  obtain ⟨y, hy, hys, hne⟩ := mem_closure_iff.mp hx.2 (Ici x) (isOpen_Ici x) self_mem_Ici
  exact ⟨y, hys, lt_of_le_of_ne hy (Ne.symm hne)⟩

/-- No two successive strict steps exist in the zigzag order. -/
theorem finiteRank : FiniteCantorBendixsonRankSpace KhalimskyLine := by
  refine ⟨2, eq_empty_iff_forall_notMem.mpr ?_⟩
  intro x hx
  obtain ⟨y, hy, hxy⟩ := successor_in hx
  obtain ⟨z, _, hyz⟩ := successor_in hy
  rw [lt_def] at hxy hyz
  omega

end TopologyByExample.KhalimskyLine

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.NoetherianMAD
section _Consolidated_004

/-!
# A countable nonsequential Noetherian space

Adjoin a point to the natural numbers. Use the singletons and the members of an infinite
maximal almost-disjoint family on the naturals as a closed subbasis. Each block has the
cofinite topology, so every subset of the space is compact. The naturals are dense, but
maximality prevents a sequence of natural numbers from converging to the added point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.NoetherianMAD

/-- The natural numbers with one additional point. -/
def Space := Option ℕ

/-- The inclusion of the natural numbers. -/
def nat : ℕ → Space := some

/-- The extra point. -/
def point : Space := none

instance : Nonempty Space := ⟨point⟩

private theorem injective_nat : Function.Injective nat := Option.some_injective _

/-- The space is infinite. -/
theorem not_finite : ¬Finite Space := not_finite_iff_infinite.mpr
  (Infinite.of_injective nat injective_nat)

/-- The underlying set is countable. -/
instance countable : Countable Space := inferInstanceAs (Countable (Option ℕ))

/-- Both the almost-disjoint blocks and singletons are used as closed subbasic sets. -/
def piece : (↥infiniteMADFamily ⊕ Space) → Set Space
  | .inl A => nat '' A.val
  | .inr x => {x}

private theorem finite_inter {i j} (hne : i ≠ j) : (piece i ∩ piece j).Finite := by
  cases i with
  | inr x => exact (finite_singleton x).subset inter_subset_left
  | inl A =>
    cases j with
    | inr y => exact (finite_singleton y).subset inter_subset_right
    | inl B =>
      have hab : A.val ≠ B.val := fun h ↦ hne (congrArg Sum.inl (Subtype.ext h))
      rw [piece, piece, ← image_inter injective_nat]
      exact (maximal_infiniteMADFamily.finite_inter A.property B.property hab).image _

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ F : Set (↥infiniteMADFamily ⊕ Space),
    F.Finite ∧ (∀ i ∈ F, x ∉ piece i) ∧ Uᶜ ⊆ ⋃ i ∈ F, piece i
  isOpen_univ _ _ := ⟨∅, finite_empty, by simp, by simp⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨F, hf, hxF, hF⟩ := hU x hx.1
    obtain ⟨G, hg, hxG, hG⟩ := hV x hx.2
    refine ⟨F ∪ G, hf.union hg, ?_, ?_⟩
    · exact fun i hi ↦ hi.elim (hxF i) (hxG i)
    · rw [compl_inter, biUnion_union]
      exact union_subset_union hF hG
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hu, hxU⟩ := hx
    obtain ⟨F, hf, hxF, hF⟩ := hS U hu x hxU
    exact ⟨F, hf, hxF, (compl_subset_compl.mpr (subset_sUnion_of_mem hu)).trans hF⟩

/-- All subbasic pieces are closed. -/
theorem isClosed_piece (i) : IsClosed (piece i) := by
  rw [← isOpen_compl_iff]
  intro x hx
  exact ⟨{i}, finite_singleton i, by simpa using hx, by simp⟩

/-- Singletons are closed. -/
instance t1Space : T1Space Space where
  t1 x := isClosed_piece (.inr x)

private theorem finite_sdiff {i} {U : Set Space} (hU : IsOpen U)
    {x : Space} (hx : x ∈ U) (hi : x ∈ piece i) : (piece i \ U).Finite := by
  obtain ⟨F, hf, hxF, hF⟩ := hU x hx
  refine (hf.biUnion fun j hj ↦ finite_inter (i := i) (j := j)
    fun he ↦ hxF j hj (he ▸ hi)).subset ?_
  intro y hy
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hF hy.2)
  exact mem_iUnion₂.mpr ⟨j, hj, hy.1, hyj⟩

private theorem compact_of_compact_remainders {K : Set Space}
    (h : ∀ U : Set Space, IsOpen U → ∀ x ∈ K, x ∈ U → IsCompact (K \ U)) :
    IsCompact K := by
  classical
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_iff_finite_subcover.mpr fun U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨t, ht⟩ := (h _ (hU i) x hx hi).elim_finite_subcover U hU
    (sdiff_subset.trans hcov)
  refine ⟨insert i t, fun y hy ↦ ?_⟩
  by_cases hiy : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hiy⟩
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (ht ⟨hy, hiy⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hyj⟩

private theorem compact_of_subset_piece {K : Set Space} {i} (hK : K ⊆ piece i) :
    IsCompact K :=
  compact_of_compact_remainders fun _ ho _ hx hu ↦
    ((finite_sdiff ho hu (hK hx)).subset (sdiff_subset_sdiff_left hK)).isCompact

/-- Each subspace is compact. One open set leaves only finitely many pieces to cover. -/
instance noetherianSpace : NoetherianSpace Space := by
  apply noetherianSpace_iff_isCompact.mpr
  intro K
  apply compact_of_compact_remainders
  intro U hU x _ hx
  obtain ⟨F, hf, _, hF⟩ := hU x hx
  have he : K \ U = ⋃ i ∈ F, (K \ U) ∩ piece i := by
    rw [← inter_iUnion₂]
    symm
    apply inter_eq_left.mpr
    exact fun _ h ↦ hF h.2
  rw [he]
  exact hf.isCompact_biUnion fun _ _ ↦ compact_of_subset_piece inter_subset_right

/-- Countability gives countable tightness. -/
theorem countablyTightSpace : CountablyTightSpace Space :=
  ⟨fun A _ hx ↦ ⟨A, subset_refl _, A.to_countable, hx⟩⟩

private theorem inter_piece_finite_of_tendsto {u : ℕ → Space} {x : Space}
    (ht : Tendsto u atTop (𝓝 x)) {i} (hi : x ∉ piece i) :
    (piece i ∩ range u).Finite := by
  obtain ⟨n, hn⟩ := eventually_atTop.mp
    (ht.eventually ((isClosed_piece i).isOpen_compl.mem_nhds hi))
  refine ((finite_lt_nat n).image u).subset ?_
  rintro _ ⟨hm, m, rfl⟩
  exact ⟨m, lt_of_not_ge (fun h ↦ hn m h hm), rfl⟩

/-- No sequence of natural numbers converges outside the naturals. -/
theorem isSeqClosed_range_nat : IsSeqClosed (range nat) := by
  intro u x hu ht
  by_contra hx
  have hi : (range u).Infinite := by
    intro hf
    exact hx (range_subset_iff.mpr hu (hf.isClosed.mem_of_tendsto ht
      (.of_forall fun n ↦ mem_range_self n)))
  have hpre : (nat ⁻¹' range u).Infinite := by
    intro hf
    exact hi (finite_of_finite_preimage hf (range_subset_iff.mpr hu))
  obtain ⟨A, hA, ha⟩ := maximal_infiniteMADFamily.meets_infinite _ hpre
  have hm := inter_piece_finite_of_tendsto ht (i := .inl ⟨A, hA⟩)
    (fun h ↦ hx (image_subset_range _ _ h))
  exact ha ((hm.preimage injective_nat.injOn).subset fun n hn ↦
    ⟨mem_image_of_mem nat hn.1, hn.2⟩)

/-- The added point adheres to the naturals since finitely many blocks miss all but finitely
many points of a further block. -/
theorem point_mem_closure : point ∈ closure (range nat) := by
  rw [mem_closure_iff]
  intro U hU hx
  obtain ⟨F, hf, _, hF⟩ := hU point hx
  have : Infinite ↥infiniteMADFamily := infinite_infiniteMADFamily.to_subtype
  have hf' : (Sum.inl ⁻¹' F).Finite := hf.preimage Sum.inl_injective.injOn
  obtain ⟨A, ha⟩ := hf'.exists_notMem
  let i : ↥infiniteMADFamily ⊕ Space := .inl A
  have hni : i ∉ F := ha
  have hi : (piece i).Infinite :=
    (maximal_infiniteMADFamily.infinite_members _ A.property).image injective_nat.injOn
  have hfin := hf.biUnion fun j hj ↦ finite_inter (i := i) (j := j) (fun he ↦ hni (he.symm ▸ hj))
  obtain ⟨y, hy, hny⟩ := hi.exists_notMem_finite hfin
  refine ⟨y, ?_, image_subset_range _ _ hy⟩
  by_contra hyU
  obtain ⟨j, hj, hyj⟩ := mem_iUnion₂.mp (hF hyU)
  exact hny (mem_iUnion₂.mpr ⟨j, hj, hy, hyj⟩)

/-- The natural numbers form a sequentially closed subset that is not closed. -/
theorem not_sequentialSpace : ¬SequentialSpace Space := by
  intro _
  have hp := point_mem_closure
  rw [isSeqClosed_range_nat.isClosed.closure_eq] at hp
  obtain ⟨n, hn⟩ := hp
  exact Option.some_ne_none n hn

end TopologyByExample.NoetherianMAD

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.SierpinskiCircle
section _Consolidated_005

/-!
# The Sierpiński circle

`TopologyByExample.SierpinskiCircle` is the unit circle `Circle` with the point `-1 : Circle`
blown up into a Sierpiński pair `{dup, of (-1)}`: `dup` is a closed point whose every open
neighbourhood also contains `of (-1)`, while `of : Circle → SierpinskiCircle` is an open
embedding onto `{dup}ᶜ`.

This gives a compact, T₀, non-T₁, completely normal, arc-connected, locally path-connected space
that is not locally arc connected and not strongly connected, and has a closed point.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace unitInterval
open scoped Real

namespace TopologyByExample

/-- The unit circle with `-1` blown up into a Sierpiński pair `{dup, of (-1)}`. -/
inductive SierpinskiCircle : Type where
  /-- The closed duplicate of `-1`. -/
  | dup : SierpinskiCircle
  /-- A point of the open copy of `Circle`. -/
  | of (z : Circle) : SierpinskiCircle

namespace SierpinskiCircle

/-- Retraction collapsing `{dup, of (-1)}` onto `-1 : Circle`. -/
def retract : SierpinskiCircle → Circle
  | dup => -1
  | of z => z

@[simp] theorem retract_dup : retract dup = -1 := rfl
@[simp] theorem retract_of (z : Circle) : retract (of z) = z := rfl

/-- `of : Circle → SierpinskiCircle` is injective. -/
theorem of_injective : Function.Injective of := fun _ _ h ↦ of.inj h

/-- `dup` is not in the range of `of`. -/
theorem dup_ne_of (z : Circle) : dup ≠ of z := fun h ↦ by cases h

/-- If `retract w ≠ -1`, then `w = of (retract w)`. -/
theorem eq_of_retract_ne {w : SierpinskiCircle} (hw : retract w ≠ -1) :
    w = of (retract w) := by
  cases w with
  | dup => exact (hw rfl).elim
  | of z => rfl

/-- `SierpinskiCircle` is nonempty. -/
instance nonempty : Nonempty SierpinskiCircle := ⟨dup⟩

/-- `SierpinskiCircle` is nontrivial. -/
instance nontrivial : Nontrivial SierpinskiCircle := ⟨⟨dup, of (-1), dup_ne_of (-1)⟩⟩

/-- Open-set predicate on `SierpinskiCircle`: `of ⁻¹' U` is open in `Circle`, and whenever
`dup ∈ U` we also have `of (-1) ∈ U`. -/
def IsOpenSet (U : Set SierpinskiCircle) : Prop :=
  IsOpen (of ⁻¹' U) ∧ (dup ∈ U → of (-1) ∈ U)

instance instTopologicalSpace : TopologicalSpace SierpinskiCircle where
  IsOpen := IsOpenSet
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ trivial⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun ⟨h1, h2⟩ ↦ ⟨hU.2 h1, hV.2 h2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun h ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · obtain ⟨U, hU, hd⟩ := mem_sUnion.1 h
      exact mem_sUnion.2 ⟨U, hU, (hS U hU).2 hd⟩

/-- Characterisation of open sets in `SierpinskiCircle`. -/
theorem isOpen_iff {U : Set SierpinskiCircle} : IsOpen U ↔ IsOpenSet U := Iff.rfl

/-- `retract : SierpinskiCircle → Circle` is continuous. -/
theorem continuous_retract : Continuous retract :=
  continuous_def.2 fun _ hW ↦ ⟨hW, fun h ↦ h⟩

/-- `of : Circle → SierpinskiCircle` is continuous. -/
theorem continuous_of : Continuous of :=
  continuous_def.2 fun _ hU ↦ hU.1

/-- `of : Circle → SierpinskiCircle` is an open embedding. -/
theorem isOpenEmbedding_of : IsOpenEmbedding of := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_of of_injective fun V hV ↦ ?_
  refine ⟨?_, fun h ↦ ?_⟩
  · rwa [preimage_image_eq V of_injective]
  · obtain ⟨z, _, hz⟩ := h
    exact (dup_ne_of z hz.symm).elim

/-- `{dup}` is closed in `SierpinskiCircle`. -/
theorem isClosed_singleton_dup : IsClosed ({dup} : Set SierpinskiCircle) := by
  rw [← isOpen_compl_iff]
  refine ⟨?_, fun h ↦ (h rfl).elim⟩
  have hpre : of ⁻¹' ({dup}ᶜ : Set SierpinskiCircle) = univ := by
    ext z
    simp
  rw [hpre]
  exact isOpen_univ

/-- `SierpinskiCircle` has a closed point, namely `dup`. -/
instance hasClosedPoint : HasClosedPoint SierpinskiCircle :=
  ⟨dup, isClosed_singleton_dup⟩

/-- `dup` lies in the closure of `{of (-1)}`. -/
theorem specializes_of_neg_one_dup : (of (-1) : SierpinskiCircle) ⤳ dup := by
  rw [specializes_iff_forall_open]
  intro U hU hd
  exact hU.2 hd

/-- `SierpinskiCircle` is `T₀`. -/
instance t0Space : T0Space SierpinskiCircle := by
  refine ⟨fun w₁ w₂ h ↦ ?_⟩
  cases w₁ with
  | dup =>
    cases w₂ with
    | dup => rfl
    | of z =>
      have hopen : IsOpen ({dup}ᶜ : Set SierpinskiCircle) := isClosed_singleton_dup.isOpen_compl
      have hd : dup ∈ ({dup}ᶜ : Set SierpinskiCircle) :=
        (h.mem_open_iff hopen).2 (dup_ne_of z).symm
      exact (hd rfl).elim
  | of z₁ =>
    cases w₂ with
    | dup =>
      have hopen : IsOpen ({dup}ᶜ : Set SierpinskiCircle) := isClosed_singleton_dup.isOpen_compl
      have hd : dup ∈ ({dup}ᶜ : Set SierpinskiCircle) :=
        (h.mem_open_iff hopen).1 (dup_ne_of z₁).symm
      exact (hd rfl).elim
    | of z₂ =>
      have hz : Inseparable z₁ z₂ :=
        (isOpenEmbedding_of.isEmbedding.isInducing.inseparable_iff).1 h
      exact congrArg of hz.eq

/-- `SierpinskiCircle` is not `T₁`. -/
theorem not_t1Space : ¬T1Space SierpinskiCircle := fun _ ↦
  (dup_ne_of (-1)) specializes_of_neg_one_dup.eq.symm

/-- `SierpinskiCircle` is compact. -/
instance compactSpace : CompactSpace SierpinskiCircle := by
  refine isCompact_univ_iff.1 (isCompact_iff_finite_subcover.2 fun U hU hcov ↦ ?_)
  have hcovC : (univ : Set Circle) ⊆ ⋃ i, of ⁻¹' (U i) := fun z _ ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ (of z)))
    exact mem_iUnion.2 ⟨i, hi⟩
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun i ↦ of ⁻¹' (U i))
    (fun i ↦ (hU i).1) hcovC
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (mem_univ dup))
  classical
  refine ⟨insert i₀ t, fun w _ ↦ ?_⟩
  cases w with
  | dup =>
    exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self i₀ t, hi₀⟩
  | of z =>
    obtain ⟨i, hi, hz⟩ := mem_iUnion₂.1 (ht (mem_univ z))
    exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hi, hz⟩

/-- Helper for complete normality when `dup ∈ A` and `A, B` are separated. -/
private theorem separatedNhds_of_mem_dup {A B : Set SierpinskiCircle}
    (hdA : dup ∈ A) (hAB : Disjoint (closure A) B) (hBA : Disjoint A (closure B)) :
    Disjoint (𝓝ˢ A) (𝓝ˢ B) := by
  have hdB : dup ∉ B := fun h ↦ disjoint_left.1 hAB (subset_closure hdA) h
  have hm1B : of (-1) ∉ B := fun h ↦
    disjoint_left.1 hBA hdA
      (closure_mono (singleton_subset_iff.2 h) specializes_of_neg_one_dup.mem_closure)
  have hBsub : ∀ w ∈ B, retract w ≠ -1 := fun w hw ↦ by
    cases w with
    | dup => exact (hdB hw).elim
    | of z =>
      intro hz
      exact hm1B (hz ▸ hw)
  have hsep1 : Disjoint (closure (retract '' A)) (retract '' B) := by
    rw [disjoint_left]
    rintro z hzA ⟨w, hwB, rfl⟩
    have hwne : retract w ≠ -1 := hBsub w hwB
    have hwA : w ∉ closure A := fun h ↦ disjoint_left.1 hAB h hwB
    rw [mem_closure_iff] at hwA
    push Not at hwA
    obtain ⟨W, hW, hwW, hWA⟩ := hwA
    have hopen : IsOpen (of ⁻¹' W \ {-1}) := hW.1.sdiff isClosed_singleton
    have hmem : retract w ∈ of ⁻¹' W \ {-1} := by
      refine ⟨?_, hwne⟩
      change of (retract w) ∈ W
      rwa [← eq_of_retract_ne hwne]
    obtain ⟨u, ⟨huW, hune⟩, ⟨a, haA, rfl⟩⟩ :=
      mem_closure_iff.1 hzA (of ⁻¹' W \ {-1}) hopen hmem
    have haeq : a = of (retract a) := eq_of_retract_ne hune
    exact Set.eq_empty_iff_forall_notMem.1 hWA a ⟨haeq.symm ▸ huW, haA⟩
  have hsep2 : Disjoint (retract '' A) (closure (retract '' B)) := by
    rw [disjoint_left]
    rintro z ⟨a, haA, rfl⟩ hzB
    have haB : a ∉ closure B := fun h ↦ disjoint_left.1 hBA haA h
    rw [mem_closure_iff] at haB
    push Not at haB
    obtain ⟨W, hW, haW, hWB⟩ := haB
    by_cases hane : retract a = -1
    · have hm1W : (-1 : Circle) ∈ of ⁻¹' W := by
        cases a with
        | dup => exact hW.2 haW
        | of z => exact hane ▸ haW
      obtain ⟨u, huW, ⟨b, hbB, rfl⟩⟩ := mem_closure_iff.1 hzB (of ⁻¹' W) hW.1 (hane ▸ hm1W)
      have hbeq : b = of (retract b) := eq_of_retract_ne (hBsub b hbB)
      exact Set.eq_empty_iff_forall_notMem.1 hWB b ⟨hbeq.symm ▸ huW, hbB⟩
    · have hopen : IsOpen (of ⁻¹' W \ {-1}) := hW.1.sdiff isClosed_singleton
      have hmem : retract a ∈ of ⁻¹' W \ {-1} := by
        refine ⟨?_, hane⟩
        change of (retract a) ∈ W
        rwa [← eq_of_retract_ne hane]
      obtain ⟨u, ⟨huW, hune⟩, ⟨b, hbB, rfl⟩⟩ :=
        mem_closure_iff.1 hzB (of ⁻¹' W \ {-1}) hopen hmem
      have hbeq : b = of (retract b) := eq_of_retract_ne hune
      exact Set.eq_empty_iff_forall_notMem.1 hWB b ⟨hbeq.symm ▸ huW, hbB⟩
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 (completely_normal hsep1 hsep2)
  exact separatedNhds_iff_disjoint.1 ⟨retract ⁻¹' U, retract ⁻¹' V,
    hU.preimage continuous_retract, hV.preimage continuous_retract,
    fun a ha ↦ hAU ⟨a, ha, rfl⟩, fun b hb ↦ hBV ⟨b, hb, rfl⟩,
    hUV.preimage retract⟩

/-- `SierpinskiCircle` is completely normal. -/
instance completelyNormalSpace : CompletelyNormalSpace SierpinskiCircle := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  by_cases hdA : dup ∈ A
  · exact separatedNhds_of_mem_dup hdA hAB hBA
  · by_cases hdB : dup ∈ B
    · exact (separatedNhds_of_mem_dup hdB hBA.symm hAB.symm).symm
    · have hsep1 : Disjoint (closure (of ⁻¹' A)) (of ⁻¹' B) :=
        (hAB.preimage of).mono_left (continuous_of.closure_preimage_subset A)
      have hsep2 : Disjoint (of ⁻¹' A) (closure (of ⁻¹' B)) :=
        (hBA.preimage of).mono_right (continuous_of.closure_preimage_subset B)
      obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
        separatedNhds_iff_disjoint.2 (completely_normal hsep1 hsep2)
      refine separatedNhds_iff_disjoint.1 ⟨of '' U, of '' V,
        isOpenEmbedding_of.isOpenMap U hU, isOpenEmbedding_of.isOpenMap V hV, ?_, ?_,
        disjoint_image_of_injective of_injective hUV⟩
      · intro a ha
        cases a with
        | dup => exact (hdA ha).elim
        | of z => exact ⟨z, hAU ha, rfl⟩
      · intro b hb
        cases b with
        | dup => exact (hdB hb).elim
        | of z => exact ⟨z, hBV hb, rfl⟩

/-- Helper: `Circle.exp π = -1`. -/
private theorem circle_exp_pi : Circle.exp π = -1 := by
  apply Subtype.ext
  rw [Circle.coe_exp, Complex.exp_mul_I]
  simp

/-- Helper: `Circle.exp θ₁ = Circle.exp θ₂` iff `θ₁ - θ₂` is an integer multiple of `2π`. -/
private theorem circle_exp_eq_exp_iff {θ₁ θ₂ : ℝ} :
    Circle.exp θ₁ = Circle.exp θ₂ ↔ ∃ k : ℤ, θ₁ = θ₂ + k * (2 * π) := by
  constructor
  · intro h
    have hc : Complex.exp (θ₁ * Complex.I) = Complex.exp (θ₂ * Complex.I) := by
      simpa [Circle.coe_exp] using congrArg (fun z : Circle ↦ (z : ℂ)) h
    rw [Complex.exp_eq_exp_iff_exists_int] at hc
    obtain ⟨k, hk⟩ := hc
    refine ⟨k, ?_⟩
    have him := congrArg Complex.im hk
    simp only [Complex.add_im, Complex.mul_im, Complex.mul_re, Complex.ofReal_re, Complex.ofReal_im,
      Complex.I_re, Complex.I_im, Complex.intCast_re, Complex.intCast_im,
      Complex.re_ofNat, Complex.im_ofNat] at him
    linarith
  · rintro ⟨k, rfl⟩
    apply Subtype.ext
    rw [Circle.coe_exp, Circle.coe_exp]
    push_cast
    rw [add_mul, Complex.exp_add]
    have hk : Complex.exp (↑k * (2 * ↑π) * Complex.I) = 1 := by
      rw [show (↑k : ℂ) * (2 * ↑π) * Complex.I = ↑k * (2 * ↑π * Complex.I) by ring]
      exact Complex.exp_int_mul_two_pi_mul_I k
    rw [hk, mul_one]

/-- Helper: continuous `Circle` path lifted to `SierpinskiCircle` starting at `dup` when
`α 0 = -1` and `α` is injective. -/
private theorem exists_path_from_dup_of_circle (α : unitInterval → Circle) (hα : Continuous α)
    (hα0 : α 0 = -1) (hα_inj : Function.Injective α) :
    ∃ p : Path dup (of (α 1)), Function.Injective p := by
  let g : unitInterval → SierpinskiCircle := fun t ↦ if t.val = 0 then dup else of (α t)
  have hg_cont : Continuous g := by
    rw [continuous_def]
    intro W hW
    by_cases hdW : dup ∈ W
    · have hpre : g ⁻¹' W = α ⁻¹' (of ⁻¹' W) := by
        ext t
        simp only [mem_preimage, g]
        split_ifs with h0
        · have ht0 : t = 0 := Subtype.ext h0
          rw [ht0, hα0]
          exact ⟨fun _ ↦ hW.2 hdW, fun _ ↦ hdW⟩
        · rfl
      rw [hpre]
      exact hW.1.preimage hα
    · have hpre : g ⁻¹' W = { t : unitInterval | 0 < t.val } ∩ α ⁻¹' (of ⁻¹' W) := by
        ext t
        simp only [mem_preimage, mem_inter_iff, mem_ofPred_eq, g]
        split_ifs with h0
        · exact ⟨fun h ↦ (hdW h).elim, fun ⟨h, _⟩ ↦ (h.ne' h0).elim⟩
        · exact ⟨fun h ↦ ⟨lt_of_le_of_ne t.property.1 (Ne.symm h0), h⟩, fun ⟨_, h⟩ ↦ h⟩
      rw [hpre]
      exact (isOpen_lt continuous_const continuous_subtypeVal).inter (hW.1.preimage hα)
  have hg_inj : Function.Injective g := by
    intro t₁ t₂ h
    by_cases h1 : t₁.val = 0 <;> by_cases h2 : t₂.val = 0
    · exact Subtype.ext (h1.trans h2.symm)
    · simp only [g, h1, h2, ↓reduceIte] at h
      exact (dup_ne_of _ h).elim
    · simp only [g, h1, h2, ↓reduceIte] at h
      exact (dup_ne_of _ h.symm).elim
    · simp only [g, h1, h2, ↓reduceIte] at h
      exact hα_inj (of_injective h)
  exact ⟨{ toFun := g
           continuous_toFun := hg_cont
           source' := by simp [g]
           target' := by simp [g] }, hg_inj⟩

/-- Helper: injective path in `SierpinskiCircle` from `dup` to `of (-1)` going around `Circle`. -/
private theorem exists_path_dup_of_neg_one :
    ∃ p : Path dup (of (-1)), Function.Injective p := by
  let α : unitInterval → Circle := fun t ↦ Circle.exp (π + 2 * π * t.val)
  have hα : Continuous α :=
    Circle.exp.continuous.comp (continuous_const.add (continuous_const.mul continuous_subtypeVal))
  have hα0 : α 0 = -1 := by
    change Circle.exp (π + 2 * π * 0) = -1
    simpa using circle_exp_pi
  have hα1 : α 1 = -1 := by
    change Circle.exp (π + 2 * π * 1) = -1
    apply Subtype.ext
    rw [Circle.coe_exp, show (π + 2 * π * 1 : ℝ) = π + 2 * π by ring]
    push_cast
    rw [add_mul, Complex.exp_add, Complex.exp_two_pi_mul_I, mul_one, Complex.exp_mul_I]
    simp
  let g : unitInterval → SierpinskiCircle := fun t ↦ if t.val = 0 then dup else of (α t)
  have hg_cont : Continuous g := by
    rw [continuous_def]
    intro W hW
    by_cases hdW : dup ∈ W
    · have hpre : g ⁻¹' W = α ⁻¹' (of ⁻¹' W) := by
        ext t
        simp only [mem_preimage, g]
        split_ifs with h0
        · have ht0 : t = 0 := Subtype.ext h0
          rw [ht0, hα0]
          exact ⟨fun _ ↦ hW.2 hdW, fun _ ↦ hdW⟩
        · rfl
      rw [hpre]
      exact hW.1.preimage hα
    · have hpre : g ⁻¹' W = { t : unitInterval | 0 < t.val } ∩ α ⁻¹' (of ⁻¹' W) := by
        ext t
        simp only [mem_preimage, mem_inter_iff, mem_ofPred_eq, g]
        split_ifs with h0
        · exact ⟨fun h ↦ (hdW h).elim, fun ⟨h, _⟩ ↦ (h.ne' h0).elim⟩
        · exact ⟨fun h ↦ ⟨lt_of_le_of_ne t.property.1 (Ne.symm h0), h⟩, fun ⟨_, h⟩ ↦ h⟩
      rw [hpre]
      exact (isOpen_lt continuous_const continuous_subtypeVal).inter (hW.1.preimage hα)
  have hg_inj : Function.Injective g := by
    intro t₁ t₂ h
    by_cases h1 : t₁.val = 0 <;> by_cases h2 : t₂.val = 0
    · exact Subtype.ext (h1.trans h2.symm)
    · simp only [g, h1, h2, ↓reduceIte] at h
      exact (dup_ne_of _ h).elim
    · simp only [g, h1, h2, ↓reduceIte] at h
      exact (dup_ne_of _ h.symm).elim
    · simp only [g, h1, h2, ↓reduceIte] at h
      have hEq : α t₁ = α t₂ := of_injective h
      have h1pos : 0 < t₁.val := lt_of_le_of_ne t₁.property.1 (Ne.symm h1)
      have h2pos : 0 < t₂.val := lt_of_le_of_ne t₂.property.1 (Ne.symm h2)
      have h1mem : π + 2 * π * t₁.val ∈ Set.Ioc π (π + 2 * π) :=
        ⟨by nlinarith [Real.pi_pos], by nlinarith [Real.pi_pos, t₁.property.2]⟩
      have h2mem : π + 2 * π * t₂.val ∈ Set.Ioc π (π + 2 * π) :=
        ⟨by nlinarith [Real.pi_pos], by nlinarith [Real.pi_pos, t₂.property.2]⟩
      have harg : π + 2 * π * t₁.val = π + 2 * π * t₂.val := by
        rw [circle_exp_eq_exp_iff] at hEq
        obtain ⟨k, hk⟩ := hEq
        have hk0 : (k : ℝ) = 0 := by
          have hlt1 : (k : ℝ) * (2 * π) < 2 * π := by linarith [h1mem.2, h2mem.1]
          have hlt2 : -(2 * π) < (k : ℝ) * (2 * π) := by linarith [h1mem.1, h2mem.2]
          have h2pi : 0 < 2 * π := by positivity
          have hk1 : (k : ℝ) < 1 := by nlinarith
          have hk2 : (-1 : ℝ) < (k : ℝ) := by nlinarith
          have : k = 0 := by
            have hk1' : k < 1 := by exact_mod_cast hk1
            have hk2' : (-1 : ℤ) < k := by exact_mod_cast hk2
            omega
          exact_mod_cast this
        rw [hk0, zero_mul, add_zero] at hk
        exact hk
      have hpi : 2 * π ≠ 0 := by positivity
      exact Subtype.ext (mul_left_cancel₀ hpi (by linarith))
  exact ⟨{ toFun := g
           continuous_toFun := hg_cont
           source' := by simp [g]
           target' := by simp [g, hα1] }, hg_inj⟩

/-- Helper: injective path in `Circle` between any two distinct points. -/
private theorem circle_exists_injective_path (z₁ z₂ : Circle) (hne : z₁ ≠ z₂) :
    ∃ α : Path z₁ z₂, Function.Injective α := by
  let w : Circle := z₁⁻¹ * z₂
  have hw_ne : w ≠ 1 := fun h ↦ hne (by
    have := congrArg (z₁ * ·) h
    simpa [w] using this.symm)
  let θ : ℝ := Complex.arg (w : ℂ)
  have hθ_ne : θ ≠ 0 := by
    intro h0
    apply hw_ne
    apply Subtype.ext
    have hnorm : ‖(w : ℂ)‖ = 1 := Circle.norm_coe w
    have hEq := Complex.norm_mul_exp_arg_mul_I (w : ℂ)
    rw [hnorm, show Complex.arg (w : ℂ) = 0 from h0] at hEq
    simpa using hEq.symm
  have hθ_mem : θ ∈ Ioc (-π) π := Complex.arg_mem_Ioc (w : ℂ)
  have hexp_w : Circle.exp θ = w := by
    apply Subtype.ext
    rw [Circle.coe_exp]
    have hnorm : ‖(w : ℂ)‖ = 1 := Circle.norm_coe w
    have hEq := Complex.norm_mul_exp_arg_mul_I (w : ℂ)
    rw [hnorm] at hEq
    simpa [θ] using hEq
  let f : unitInterval → Circle := fun t ↦ z₁ * Circle.exp (t.val * θ)
  have hf_cont : Continuous f :=
    continuous_const.mul (Circle.exp.continuous.comp (continuous_subtypeVal.mul continuous_const))
  have hf_inj : Function.Injective f := by
    intro t₁ t₂ h
    have hEq : Circle.exp (t₁.val * θ) = Circle.exp (t₂.val * θ) := mul_left_cancel h
    rw [circle_exp_eq_exp_iff] at hEq
    obtain ⟨k, hk⟩ := hEq
    have hdiff : |(t₁.val - t₂.val) * θ| ≤ π := by
      have habs : |t₁.val - t₂.val| ≤ 1 := by
        rw [abs_le]
        constructor <;> linarith [t₁.property.1, t₁.property.2, t₂.property.1, t₂.property.2]
      have hθabs : |θ| ≤ π := abs_le.2 ⟨hθ_mem.1.le, hθ_mem.2⟩
      rw [abs_mul]
      calc |t₁.val - t₂.val| * |θ| ≤ 1 * π :=
            mul_le_mul habs hθabs (abs_nonneg _) zero_le_one
        _ = π := one_mul π
    have hk0 : k = 0 := by
      have hkabs : |(k : ℝ) * (2 * π)| ≤ π := by
        have : (k : ℝ) * (2 * π) = (t₁.val - t₂.val) * θ := by linarith
        rwa [this]
      rw [abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 * π)] at hkabs
      have h1 : |(k : ℝ)| < 1 := by nlinarith [Real.pi_pos]
      have h2 : (-1 : ℝ) < (k : ℝ) ∧ (k : ℝ) < 1 := abs_lt.1 h1
      have hlt1 : k < 1 := by exact_mod_cast h2.2
      have hlt2 : (-1 : ℤ) < k := by exact_mod_cast h2.1
      omega
    have hmul : (t₁.val - t₂.val) * θ = 0 := by
      have hk0' : (k : ℝ) = 0 := by exact_mod_cast hk0
      rw [hk0', zero_mul, add_zero] at hk
      linarith
    exact Subtype.ext (by
      rcases mul_eq_zero.1 hmul with h0 | h0
      · linarith
      · exact (hθ_ne h0).elim)
  exact ⟨{ toFun := f
           continuous_toFun := hf_cont
           source' := by simp [f]
           target' := by simp [f, hexp_w, w] }, hf_inj⟩

/-- `SierpinskiCircle` is arc connected. -/
instance injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace SierpinskiCircle := by
  refine ⟨fun w₁ w₂ hne ↦ ?_⟩
  cases w₁ with
  | dup =>
    cases w₂ with
    | dup => exact (hne rfl).elim
    | of z =>
      by_cases hz : z = -1
      · subst hz
        exact exists_path_dup_of_neg_one
      · obtain ⟨α, hα⟩ := circle_exists_injective_path (-1) z (Ne.symm hz)
        obtain ⟨p, hp⟩ := exists_path_from_dup_of_circle α α.continuous α.source hα
        exact ⟨p.cast rfl (by simp [α.target]), hp⟩
  | of z₁ =>
    cases w₂ with
    | dup =>
      by_cases hz : z₁ = -1
      · subst hz
        obtain ⟨p, hp⟩ := exists_path_dup_of_neg_one
        exact ⟨p.symm, fun t₁ t₂ h ↦ by
          have h1 := congrArg Subtype.val (hp h)
          change 1 - t₁.val = 1 - t₂.val at h1
          exact Subtype.ext (by linarith)⟩
      · obtain ⟨α, hα⟩ := circle_exists_injective_path (-1) z₁ (Ne.symm hz)
        obtain ⟨p, hp⟩ := exists_path_from_dup_of_circle α α.continuous α.source hα
        exact ⟨(p.cast rfl (by simp [α.target])).symm, fun t₁ t₂ h ↦ by
          have h1 := congrArg Subtype.val (hp h)
          change 1 - t₁.val = 1 - t₂.val at h1
          exact Subtype.ext (by linarith)⟩
    | of z₂ =>
      have hz : z₁ ≠ z₂ := fun h ↦ hne (congrArg of h)
      obtain ⟨α, hα⟩ := circle_exists_injective_path z₁ z₂ hz
      exact ⟨α.map continuous_of, of_injective.comp hα⟩

/-- `SierpinskiCircle` is locally path connected. -/
instance locallyPathConnectedSpace : LocallyPathConnectedSpace SierpinskiCircle := by
  let _ : LocallyPathConnectedSpace Circle := TopologyByExample.Circle.locallyPathConnectedSpace
  refine ⟨fun w ↦ ?_⟩
  rw [hasBasis_self]
  intro S hS
  obtain ⟨W, hWS, hW, hwW⟩ := mem_nhds_iff.1 hS
  cases w with
  | of z =>
    obtain ⟨V, hVnhds, hVpc, hVW⟩ :=
      (hasBasis_self.1 (LocallyPathConnectedSpace.path_connected_basis z)) (of ⁻¹' W)
        (hW.1.mem_nhds hwW)
    refine ⟨of '' V, ?_, hVpc.image continuous_of, ?_⟩
    · rw [← isOpenEmbedding_of.map_nhds_eq z]
      exact Filter.image_mem_map hVnhds
    · rintro _ ⟨u, hu, rfl⟩
      exact hWS (hVW hu)
  | dup =>
    have hm1W : (-1 : Circle) ∈ of ⁻¹' W := hW.2 hwW
    obtain ⟨V, hVnhds, hVpc, hVW⟩ :=
      (hasBasis_self.1 (LocallyPathConnectedSpace.path_connected_basis (-1 : Circle)))
        (of ⁻¹' W) (hW.1.mem_nhds hm1W)
    have hm1V : (-1 : Circle) ∈ V := mem_of_mem_nhds hVnhds
    refine ⟨retract ⁻¹' V, continuous_retract.continuousAt.preimage_mem_nhds hVnhds, ?_, ?_⟩
    · refine ⟨dup, hm1V, fun u hu ↦ ?_⟩
      have hjoin_m1 : JoinedIn (retract ⁻¹' V) dup (of (-1)) :=
        (specializes_of_neg_one_dup.joinedIn (F := retract ⁻¹' V) hm1V hm1V).symm
      cases u with
      | dup =>
        exact JoinedIn.refl hm1V
      | of z =>
        have hjoin_z : JoinedIn (retract ⁻¹' V) (of (-1)) (of z) := by
          obtain ⟨p, hpV⟩ := hVpc.joinedIn (-1) hm1V z hu
          exact ⟨p.map continuous_of, fun t ↦ hpV t⟩
        exact hjoin_m1.trans hjoin_z
    · intro u hu
      cases u with
      | dup => exact hWS hwW
      | of z => exact hWS (hVW hu)

/-- Helper: on the open left semicircle `re < 0`, imaginary part determines the point. -/
private theorem circle_eq_of_im_eq_of_re_neg {c₁ c₂ : Circle}
    (h1 : (c₁ : ℂ).re < 0) (h2 : (c₂ : ℂ).re < 0) (him : (c₁ : ℂ).im = (c₂ : ℂ).im) :
    c₁ = c₂ := by
  have hn1 : (c₁ : ℂ).re ^ 2 + (c₁ : ℂ).im ^ 2 = 1 := by
    have h := Complex.normSq_eq_norm_sq (c₁ : ℂ)
    rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at h
    nlinarith
  have hn2 : (c₂ : ℂ).re ^ 2 + (c₂ : ℂ).im ^ 2 = 1 := by
    have h := Complex.normSq_eq_norm_sq (c₂ : ℂ)
    rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at h
    nlinarith
  have hsq : (c₁ : ℂ).re ^ 2 = (c₂ : ℂ).re ^ 2 := by rw [him] at hn1; linarith
  have hre : (c₁ : ℂ).re = (c₂ : ℂ).re := by nlinarith
  exact Subtype.ext (Complex.ext hre him)

/-- `SierpinskiCircle` is not locally arc connected: no arc-connected open neighbourhood of `dup`
lies inside the open left semicircle `retract ⁻¹' {c | c.re < 0}`. -/
theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace
    SierpinskiCircle := by
  intro hLAC
  let S : Set Circle := { c : Circle | (c : ℂ).re < 0 }
  have hSopen : IsOpen S :=
    isOpen_lt (Complex.continuous_re.comp continuous_subtypeVal) continuous_const
  have hm1S : (-1 : Circle) ∈ S := by change ((-1 : ℂ).re < 0); norm_num
  let W : Set SierpinskiCircle := retract ⁻¹' S
  have hWopen : IsOpen W := hSopen.preimage continuous_retract
  obtain ⟨V, hVopen, hdV, hVW, hVarc⟩ := hLAC.exists_open dup W hWopen hm1S
  have hm1V : of (-1) ∈ V := hVopen.2 hdV
  obtain ⟨p, hp⟩ := hVarc.exists_injective_path ⟨dup, hdV⟩ ⟨of (-1), hm1V⟩
    (fun h ↦ dup_ne_of (-1) (congrArg Subtype.val h))
  let γ : Path dup (of (-1)) := p.map continuous_subtypeVal
  have hγ_inj : Function.Injective γ := Subtype.val_injective.comp hp
  have hγS : ∀ t : unitInterval, ((retract (γ t) : Circle) : ℂ).re < 0 := fun t ↦
    hVW (p t).property
  let f : ℝ → ℝ := fun x ↦
    ((retract (γ (projIcc 0 1 zero_le_one x)) : Circle) : ℂ).im
  have hf_cont : Continuous f :=
    Complex.continuous_im.comp
      (continuous_subtypeVal.comp (continuous_retract.comp (γ.continuous.comp continuous_projIcc)))
  have hf0 : f 0 = 0 := by simp [f, γ.source]
  have hf1 : f 1 = 0 := by simp [f, γ.target]
  let mid : unitInterval := ⟨1 / 2, by norm_num, by norm_num⟩
  have hmid0 : mid ≠ 0 := by intro e; have := congrArg Subtype.val e; norm_num [mid] at this
  have hmid1 : mid ≠ 1 := by intro e; have := congrArg Subtype.val e; norm_num [mid] at this
  have hne_dup : γ mid ≠ dup := fun e ↦ hmid0 (hγ_inj (e.trans γ.source.symm))
  have hne_of : γ mid ≠ of (-1) := fun e ↦ hmid1 (hγ_inj (e.trans γ.target.symm))
  have hret_mid : retract (γ mid) ≠ -1 := by
    cases h : γ mid with
    | dup => exact (hne_dup h).elim
    | of z =>
      intro hz
      exact hne_of (h.trans (congrArg of hz))
  have hfmid_eq : f (1 / 2) = ((retract (γ mid) : Circle) : ℂ).im := by
    have hproj : projIcc 0 1 zero_le_one (1 / 2 : ℝ) = mid :=
      Set.projIcc_of_mem zero_le_one ⟨mid.property.1, mid.property.2⟩
    dsimp only [f]
    rw [hproj]
  have hfmid_ne : f (1 / 2) ≠ 0 := by
    intro h0
    rw [hfmid_eq] at h0
    exact hret_mid (circle_eq_of_im_eq_of_re_neg (hγS mid) hm1S (by simpa using h0))
  let y : ℝ := f (1 / 2) / 2
  have hy_def : y = f (1 / 2) / 2 := rfl
  have hy_ne : y ≠ 0 := div_ne_zero hfmid_ne two_ne_zero
  have hpair : ∃ x₁ ∈ Ioo (0 : ℝ) (1 / 2), ∃ x₂ ∈ Ioo (1 / 2 : ℝ) 1,
      f x₁ = y ∧ f x₂ = y := by
    rcases lt_or_gt_of_ne hfmid_ne with hneg | hpos
    · have hy1 : y ∈ Ioo (f (1 / 2)) (f 0) := ⟨by linarith, by linarith⟩
      have hy2 : y ∈ Ioo (f (1 / 2)) (f 1) := ⟨by linarith, by linarith⟩
      obtain ⟨x₁, hx₁, hfx₁⟩ := intermediate_value_Ioo' (by norm_num : (0 : ℝ) ≤ 1 / 2)
        hf_cont.continuousOn hy1
      obtain ⟨x₂, hx₂, hfx₂⟩ := intermediate_value_Ioo (by norm_num : (1 / 2 : ℝ) ≤ 1)
        hf_cont.continuousOn hy2
      exact ⟨x₁, hx₁, x₂, hx₂, hfx₁, hfx₂⟩
    · have hy1 : y ∈ Ioo (f 0) (f (1 / 2)) := ⟨by linarith, by linarith⟩
      have hy2 : y ∈ Ioo (f 1) (f (1 / 2)) := ⟨by linarith, by linarith⟩
      obtain ⟨x₁, hx₁, hfx₁⟩ := intermediate_value_Ioo (by norm_num : (0 : ℝ) ≤ 1 / 2)
        hf_cont.continuousOn hy1
      obtain ⟨x₂, hx₂, hfx₂⟩ := intermediate_value_Ioo' (by norm_num : (1 / 2 : ℝ) ≤ 1)
        hf_cont.continuousOn hy2
      exact ⟨x₁, hx₁, x₂, hx₂, hfx₁, hfx₂⟩
  obtain ⟨x₁, hx₁, x₂, hx₂, hfx₁, hfx₂⟩ := hpair
  let t₁ : unitInterval := ⟨x₁, hx₁.1.le, hx₁.2.le.trans (by norm_num)⟩
  let t₂ : unitInterval := ⟨x₂, (by norm_num : (0 : ℝ) ≤ 1 / 2).trans hx₂.1.le, hx₂.2.le⟩
  have hp1 : projIcc 0 1 zero_le_one x₁ = t₁ :=
    Set.projIcc_of_mem zero_le_one ⟨t₁.property.1, t₁.property.2⟩
  have hp2 : projIcc 0 1 zero_le_one x₂ = t₂ :=
    Set.projIcc_of_mem zero_le_one ⟨t₂.property.1, t₂.property.2⟩
  have him1 : ((retract (γ t₁) : Circle) : ℂ).im = y := by simpa [f, hp1] using hfx₁
  have him2 : ((retract (γ t₂) : Circle) : ℂ).im = y := by simpa [f, hp2] using hfx₂
  have hret_eq : retract (γ t₁) = retract (γ t₂) :=
    circle_eq_of_im_eq_of_re_neg (hγS t₁) (hγS t₂) (him1.trans him2.symm)
  have hne1 : retract (γ t₁) ≠ -1 := fun h ↦ hy_ne (by simpa [h] using him1.symm)
  have hne2 : retract (γ t₂) ≠ -1 := hret_eq ▸ hne1
  have hγ_eq : γ t₁ = γ t₂ :=
    (eq_of_retract_ne hne1).trans ((congrArg of hret_eq).trans (eq_of_retract_ne hne2).symm)
  have ht_eq : t₁ = t₂ := hγ_inj hγ_eq
  have hx_eq : x₁ = x₂ := congrArg Subtype.val ht_eq
  linarith [hx₁.2, hx₂.1]

/-- `SierpinskiCircle` is not strongly connected: `z ↦ (retract z).re` is continuous and
nonconstant. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace SierpinskiCircle := by
  intro h
  let f : C(SierpinskiCircle, ℝ) :=
    ⟨fun w ↦ ((retract w : Circle) : ℂ).re,
      Complex.continuous_re.comp (continuous_subtypeVal.comp continuous_retract)⟩
  have heq := h.apply_eq_apply f dup (of 1)
  have h1 : f dup = -1 := by simp [f]
  have h2 : f (of 1) = 1 := by simp [f]
  linarith

end SierpinskiCircle

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.OpenNatSierpinskiCircle
section _Consolidated_006

/-!
# The open-natural extension of the Sierpiński circle

Applying `OpenNatExtension` to `SierpinskiCircle` yields a ZFC example of a T₀, non-T₁,
completely normal, ultraconnected (hence strongly connected), arc-connected, locally path-connected
space that is not locally arc connected and not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The open-natural extension of the Sierpiński circle. -/
abbrev OpenNatSierpinskiCircle : Type := OpenNatExtension SierpinskiCircle

namespace OpenNatSierpinskiCircle

/-- `OpenNatSierpinskiCircle` is nonempty. -/
theorem nonempty : Nonempty OpenNatSierpinskiCircle := inferInstance

/-- `OpenNatSierpinskiCircle` is nontrivial. -/
theorem nontrivial : Nontrivial OpenNatSierpinskiCircle := inferInstance

/-- `OpenNatSierpinskiCircle` is T₀. -/
theorem t0Space : T0Space OpenNatSierpinskiCircle := inferInstance

/-- `OpenNatSierpinskiCircle` is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace OpenNatSierpinskiCircle := inferInstance

/-- `OpenNatSierpinskiCircle` is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace OpenNatSierpinskiCircle := inferInstance

/-- `OpenNatSierpinskiCircle` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace OpenNatSierpinskiCircle
    := inferInstance

/-- `OpenNatSierpinskiCircle` is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace OpenNatSierpinskiCircle :=
  OpenNatExtension.locallyPathConnectedSpace_iff.2 inferInstance

/-- `OpenNatSierpinskiCircle` is not locally arc connected. -/
theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace
    OpenNatSierpinskiCircle :=
  OpenNatExtension.not_locallyInjectivelyPathConnectedSpace_of_not
    SierpinskiCircle.not_locallyInjectivelyPathConnectedSpace

/-- `OpenNatSierpinskiCircle` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace OpenNatSierpinskiCircle :=
  OpenNatExtension.not_countablyMetacompactSpace

end OpenNatSierpinskiCircle

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.UncountableJohnstone
section _Consolidated_007

/-!
# TBE-OP-0427: A well-filtered dcpo whose Scott space is not sober

We prove `SpmAndArxivSurveys.XuZhaoWellFilteredDcpoNotSober` (Heckmann's problem; Xu–Zhao 2020,
Section 4, p. 5; first resolved by Kou 2001, with a countable example later given by Jia 2018):
there exists a dcpo `P` whose Scott space `Σ P` is well-filtered yet not sober.

## Construction

We lift Johnstone's non-sober dcpo to `ω₁`: let `UncountableJohnstone` be the disjoint union of
`ω₁ × ω₁` (`fin α β`) and `ω₁` (`top γ`), ordered by
* `fin α β ≤ fin α' β' ↔ α = α' ∧ β ≤ β'`,
* `fin α β ≤ top γ ↔ α = γ ∨ β ≤ γ`,
* `top γ ≤ top γ' ↔ γ = γ'`,
and no `top` element lies below any `fin` element.

1. Every nonempty directed subset either contains a maximal element `top γ` or lies inside a single
   column `{fin α β | β < ω₁}`, where it has a least upper bound `fin α (sSup B)` if bounded and
   `top α` if unbounded. Thus `UncountableJohnstone` is a dcpo.
2. Every nonempty Scott-open set contains `top γ` for all sufficiently large `γ < ω₁`, so `univ`
   is irreducible; yet distinct maximal elements `top ⊥` and `top γ` have no common upper bound, so
   `univ` is not the closure of any singleton. Hence the Scott space is not sober.
3. Uncountable cofinality of `ω₁` forces every compact saturated subset `K` to meet only finitely
   many columns in `ω₁ × ω₁`, and any compact subset of `ω₁ × {∞}` (or `K \ U` when `K \ U` misses
   `ω₁ × ω₁`) to be finite. A short case analysis then shows that the Scott space is well-filtered.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0427

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SpmAndArxivSurveys
open Set

/-- The uncountable Johnstone dcpo `ω₁ × (ω₁ ∪ {∞})`. -/
inductive UncountableJohnstone : Type
  | fin (α β : OmegaOne) : UncountableJohnstone
  | top (α : OmegaOne) : UncountableJohnstone

namespace UncountableJohnstone

/-- The partial order on `UncountableJohnstone`. -/
def le : UncountableJohnstone → UncountableJohnstone → Prop
  | .fin α β, .fin α' β' => α = α' ∧ β ≤ β'
  | .fin α β, .top γ => α = γ ∨ β ≤ γ
  | .top _, .fin _ _ => False
  | .top γ, .top γ' => γ = γ'

instance instPartialOrder : PartialOrder UncountableJohnstone where
  le := le
  le_refl x := by
    cases x with
    | fin _ _ => exact ⟨rfl, le_rfl⟩
    | top _ => exact rfl
  le_trans a b c hab hbc := by
    cases a with
    | fin α β =>
      cases b with
      | fin α' β' =>
        cases c with
        | fin α'' β'' => exact ⟨hab.1.trans hbc.1, hab.2.trans hbc.2⟩
        | top γ =>
          rcases hbc with rfl | hle
          · exact Or.inl hab.1
          · exact Or.inr (hab.2.trans hle)
      | top γ =>
        cases c with
        | fin _ _ => exact False.elim hbc
        | top γ' =>
          cases hbc
          exact hab
    | top γ =>
      cases b with
      | fin _ _ => exact False.elim hab
      | top γ' =>
        cases hab
        exact hbc
  le_antisymm a b hab hba := by
    cases a with
    | fin α β =>
      cases b with
      | fin α' β' =>
        cases hab.1
        exact congrArg (fin α) (le_antisymm hab.2 hba.2)
      | top _ => exact False.elim hba
    | top γ =>
      cases b with
      | fin _ _ => exact False.elim hab
      | top γ' => exact congrArg top hab

@[simp] lemma fin_le_fin {α β α' β' : OmegaOne} :
    fin α β ≤ fin α' β' ↔ α = α' ∧ β ≤ β' := Iff.rfl

@[simp] lemma fin_le_top {α β γ : OmegaOne} :
    fin α β ≤ top γ ↔ α = γ ∨ β ≤ γ := Iff.rfl

@[simp] lemma not_top_le_fin {γ α β : OmegaOne} : ¬ (top γ ≤ fin α β) := id

@[simp] lemma top_le_top {γ γ' : OmegaOne} : top γ ≤ top γ' ↔ γ = γ' := Iff.rfl

lemma eq_top_of_top_le {γ : OmegaOne} {x : UncountableJohnstone} (h : top γ ≤ x) :
    x = top γ := by
  cases x with
  | fin _ _ => exact False.elim h
  | top γ' => exact congrArg top h.symm

/-- Every nonempty directed subset without a `top` element lies in a single column. -/
lemma directed_col {D : Set UncountableJohnstone} (hDdir : DirectedOn (· ≤ ·) D)
    (hnotop : ∀ γ, top γ ∉ D) {α₀ β₀ : OmegaOne} (h0 : fin α₀ β₀ ∈ D) :
    ∀ x ∈ D, ∃ β : OmegaOne, x = fin α₀ β := by
  intro x hx
  obtain ⟨z, hzD, h0z, hxz⟩ := hDdir (fin α₀ β₀) h0 x hx
  cases z with
  | top γ => exact False.elim (hnotop γ hzD)
  | fin α' β' =>
    have hα' : α₀ = α' := h0z.1
    cases x with
    | top γ => exact False.elim (not_top_le_fin hxz)
    | fin α β =>
      have hα : α = α' := hxz.1
      exact ⟨β, by rw [hα, hα']⟩

/-- `UncountableJohnstone` is a dcpo. -/
lemma isDCPO : IsDCPO UncountableJohnstone := by
  intro D hDne hDdir
  by_cases htop : ∃ γ, top γ ∈ D
  · obtain ⟨γ, hγD⟩ := htop
    refine ⟨top γ, ?_, fun u hu ↦ hu hγD⟩
    intro x hx
    obtain ⟨z, _, hγz, hxz⟩ := hDdir (top γ) hγD x hx
    rw [eq_top_of_top_le hγz] at hxz
    exact hxz
  · push Not at htop
    obtain ⟨x₀, hx₀D⟩ := hDne
    cases x₀ with
    | top γ => exact False.elim (htop γ hx₀D)
    | fin α₀ β₀ =>
      have hcol := directed_col hDdir htop hx₀D
      let B : Set OmegaOne := {β | fin α₀ β ∈ D}
      have hBne : B.Nonempty := ⟨β₀, hx₀D⟩
      by_cases hBbdd : BddAbove B
      · let s : OmegaOne := sSup B
        have hsLUB : IsLUB B s := isLUB_csSup hBne hBbdd
        refine ⟨fin α₀ s, ?_, ?_⟩
        · intro x hx
          obtain ⟨β, rfl⟩ := hcol x hx
          exact ⟨rfl, hsLUB.1 hx⟩
        · intro u hu
          cases u with
          | fin α' β' =>
            have h0le : fin α₀ β₀ ≤ fin α' β' := hu hx₀D
            have hα' : α₀ = α' := h0le.1
            refine ⟨hα', hsLUB.2 fun β hβ ↦ ?_⟩
            exact (hu hβ).2
          | top γ =>
            by_cases hαγ : α₀ = γ
            · exact Or.inl hαγ
            · refine Or.inr (hsLUB.2 fun β hβ ↦ ?_)
              rcases hu hβ with h | h
              · exact False.elim (hαγ h)
              · exact h
      · refine ⟨top α₀, ?_, ?_⟩
        · intro x hx
          obtain ⟨β, rfl⟩ := hcol x hx
          exact Or.inl rfl
        · intro u hu
          cases u with
          | fin α' β' =>
            exfalso
            apply hBbdd
            exact ⟨β', fun β hβ ↦ (hu hβ).2⟩
          | top γ =>
            by_contra hne
            have hγub : γ ∈ upperBounds B := by
              intro β hβ
              rcases hu hβ with h | h
              · exact False.elim (hne h)
              · exact h
            exact hBbdd ⟨γ, hγub⟩

/-- The Scott topology on `UncountableJohnstone`. -/
@[instance_reducible]
def scottTopology : TopologicalSpace UncountableJohnstone where
  IsOpen := IsScottOpen
  isOpen_univ := ⟨fun _ _ _ _ ↦ trivial, fun _ ⟨x, hx⟩ _ _ _ _ ↦ ⟨x, hx, trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun x hx y hxy ↦ ⟨hU.1 x hx.1 y hxy, hV.1 x hx.2 y hxy⟩, ?_⟩
    intro D hDne hDdir s hsLUB hsUV
    obtain ⟨d₁, hd₁D, hd₁U⟩ := hU.2 D hDne hDdir s hsLUB hsUV.1
    obtain ⟨d₂, hd₂D, hd₂V⟩ := hV.2 D hDne hDdir s hsLUB hsUV.2
    obtain ⟨d₃, hd₃D, h13, h23⟩ := hDdir d₁ hd₁D d₂ hd₂D
    exact ⟨d₃, hd₃D, hU.1 d₁ hd₁U d₃ h13, hV.1 d₂ hd₂V d₃ h23⟩
  isOpen_sUnion 𝒮 h𝒮 := by
    refine ⟨fun x ⟨U, hU𝒮, hxU⟩ y hxy ↦ ⟨U, hU𝒮, (h𝒮 U hU𝒮).1 x hxU y hxy⟩, ?_⟩
    intro D hDne hDdir s hsLUB ⟨U, hU𝒮, hsU⟩
    obtain ⟨d, hdD, hdU⟩ := (h𝒮 U hU𝒮).2 D hDne hDdir s hsLUB hsU
    exact ⟨d, hdD, U, hU𝒮, hdU⟩

lemma isScottTopology_scottTopology : IsScottTopology scottTopology :=
  fun _ ↦ Iff.rfl

/-- Every Scott-open set containing `top α` meets column `α` at some `fin α β`. -/
lemma exists_fin_mem_of_top_mem {U : Set UncountableJohnstone} (hU : IsScottOpen U)
    {α : OmegaOne} (hα : top α ∈ U) : ∃ β : OmegaOne, fin α β ∈ U := by
  let D : Set UncountableJohnstone := range (fin α)
  have hDne : D.Nonempty := ⟨fin α ⊥, ⊥, rfl⟩
  have hDdir : DirectedOn (· ≤ ·) D := by
    rintro _ ⟨β₁, rfl⟩ _ ⟨β₂, rfl⟩
    exact ⟨fin α (max β₁ β₂), ⟨max β₁ β₂, rfl⟩, ⟨rfl, le_max_left _ _⟩, ⟨rfl, le_max_right _ _⟩⟩
  have hDLUB : IsLUB D (top α) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨β, rfl⟩
      exact Or.inl rfl
    · intro u hu
      cases u with
      | fin α' β' =>
        obtain ⟨β'', hβ''⟩ := exists_gt β'
        have hle : fin α β'' ≤ fin α' β' := hu ⟨β'', rfl⟩
        exact False.elim (not_lt_of_ge hle.2 hβ'')
      | top γ =>
        obtain ⟨β'', hβ''⟩ := exists_gt γ
        rcases hu ⟨β'', rfl⟩ with h | h
        · exact h
        · exact False.elim (not_lt_of_ge h hβ'')
  obtain ⟨_, ⟨β, rfl⟩, hβU⟩ := hU.2 D hDne hDdir (top α) hDLUB hα
  exact ⟨β, hβU⟩

/-- Principal downsets are Scott-closed. -/
lemma isClosed_Iic (x : UncountableJohnstone) :
    @IsClosed UncountableJohnstone scottTopology {y | y ≤ x} := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  rw [← isOpen_compl_iff]
  change IsScottOpen {y | y ≤ x}ᶜ
  refine ⟨fun a ha b hab hbx ↦ ha (hab.trans hbx), ?_⟩
  intro D _ _ s hsLUB hs
  by_contra hD
  push Not at hD
  have hub : x ∈ upperBounds D := fun d hd ↦ by
    by_contra hdx
    have hmem : d ∈ D ∩ {y | y ≤ x}ᶜ := ⟨hd, hdx⟩
    rw [hD] at hmem
    exact hmem
  exact hs (hsLUB.2 hub)

/-- The Scott space of `UncountableJohnstone` is not sober. -/
lemma not_isSoberSpace : ¬ @IsSoberSpace UncountableJohnstone scottTopology := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  intro hsober
  have hirr : IsIrreducible (univ : Set UncountableJohnstone) := by
    refine ⟨⟨top ⊥, trivial⟩, ?_⟩
    intro U V hUo hVo hUne hVne
    obtain ⟨u, _, huU⟩ := hUne
    obtain ⟨v, _, hvV⟩ := hVne
    have hUtop : ∃ α₁, top α₁ ∈ U := by
      cases u with
      | fin α β => exact ⟨α, hUo.1 _ huU _ (Or.inl rfl)⟩
      | top α => exact ⟨α, huU⟩
    have hVtop : ∃ α₂, top α₂ ∈ V := by
      cases v with
      | fin α β => exact ⟨α, hVo.1 _ hvV _ (Or.inl rfl)⟩
      | top α => exact ⟨α, hvV⟩
    obtain ⟨α₁, hα₁U⟩ := hUtop
    obtain ⟨α₂, hα₂V⟩ := hVtop
    obtain ⟨β₁, hβ₁U⟩ := exists_fin_mem_of_top_mem hUo hα₁U
    obtain ⟨β₂, hβ₂V⟩ := exists_fin_mem_of_top_mem hVo hα₂V
    refine ⟨top (max β₁ β₂), trivial, ?_, ?_⟩
    · exact hUo.1 _ hβ₁U _ (Or.inr (le_max_left β₁ β₂))
    · exact hVo.1 _ hβ₂V _ (Or.inr (le_max_right β₁ β₂))
  obtain ⟨x, hx, _⟩ := hsober univ isClosed_univ hirr
  have hsub : closure ({x} : Set UncountableJohnstone) ⊆ {y | y ≤ x} :=
    closure_minimal (singleton_subset_iff.mpr (le_rfl : x ≤ x)) (isClosed_Iic x)
  rw [hx] at hsub
  obtain ⟨γ, hγ⟩ := exists_gt (⊥ : OmegaOne)
  have h1 : top ⊥ ≤ x := hsub trivial
  have h2 : top γ ≤ x := hsub trivial
  rw [eq_top_of_top_le h1] at h2
  exact hγ.ne h2.symm

/-- First family of test Scott-open sets: `V δ S` contains all `top` points, all `fin α β` with
`β > δ`, and all `fin α β` with `α ∉ S`. -/
def openV (δ : OmegaOne) (S : Set OmegaOne) : Set UncountableJohnstone :=
  {x | match x with
    | .fin α β => δ < β ∨ α ∉ S
    | .top _ => True}

lemma isScottOpen_openV (δ : OmegaOne) (S : Set OmegaOne) : IsScottOpen (openV δ S) := by
  refine ⟨?_, ?_⟩
  · intro x hx y hxy
    cases x with
    | fin α β =>
      cases y with
      | fin α' β' =>
        rcases hx with hβ | hα
        · exact Or.inl (lt_of_lt_of_le hβ hxy.2)
        · exact Or.inr (hxy.1 ▸ hα)
      | top _ => trivial
    | top _ =>
      cases y with
      | fin _ _ => exact False.elim hxy
      | top _ => trivial
  · intro D hDne hDdir s hsLUB hsV
    by_cases htop : ∃ γ, top γ ∈ D
    · obtain ⟨γ, hγD⟩ := htop
      exact ⟨top γ, hγD, trivial⟩
    · push Not at htop
      obtain ⟨x₀, hx₀D⟩ := hDne
      cases x₀ with
      | top γ => exact False.elim (htop γ hx₀D)
      | fin α₀ β₀ =>
        have hcol := directed_col hDdir htop hx₀D
        let B : Set OmegaOne := {β | fin α₀ β ∈ D}
        cases s with
        | top γ =>
          have hnotbdd : ¬ BddAbove B := by
            intro ⟨b, hb⟩
            have hle : top γ ≤ fin α₀ b := hsLUB.2 fun x hx ↦ by
              obtain ⟨β, rfl⟩ := hcol x hx
              exact ⟨rfl, hb hx⟩
            exact not_top_le_fin hle
          have hnotub : ¬ δ ∈ upperBounds B := fun h ↦ hnotbdd ⟨δ, h⟩
          simp only [upperBounds, mem_ofPred_eq, not_forall, not_le] at hnotub
          obtain ⟨β, hβB, hδβ⟩ := hnotub
          exact ⟨fin α₀ β, hβB, Or.inl hδβ⟩
        | fin α lam =>
          have hα : α₀ = α := (hsLUB.1 hx₀D).1
          subst hα
          rcases hsV with hδlam | hαS
          · by_contra hno
            push Not at hno
            have hle : fin α₀ lam ≤ fin α₀ δ := hsLUB.2 fun x hx ↦ by
              obtain ⟨β, rfl⟩ := hcol x hx
              refine ⟨rfl, le_of_not_gt fun hδβ ↦ ?_⟩
              have hmem : fin α₀ β ∈ D ∩ openV δ S := ⟨hx, Or.inl hδβ⟩
              rw [hno] at hmem
              exact hmem
            exact not_lt_of_ge hle.2 hδlam
          · exact ⟨fin α₀ β₀, hx₀D, Or.inr hαS⟩

/-- Second family of test Scott-closed sets: `F δ S` consists of all `fin α β` with `β ≤ δ` or
`α ∈ S`, and all `top γ` with `γ ∈ S`, assuming every `γ ∈ S` satisfies `γ ≤ δ`. -/
def closedF (δ : OmegaOne) (S : Set OmegaOne) : Set UncountableJohnstone :=
  {x | match x with
    | .fin α β => β ≤ δ ∨ α ∈ S
    | .top γ => γ ∈ S}

lemma isScottOpen_compl_closedF {δ : OmegaOne} {S : Set OmegaOne} (hS : ∀ γ ∈ S, γ ≤ δ) :
    IsScottOpen (closedF δ S)ᶜ := by
  refine ⟨fun x hx y hxy hyF ↦ hx ?_, ?_⟩
  · cases x with
    | fin α β =>
      cases y with
      | fin α' β' =>
        rcases hyF with hβ' | hα'
        · exact Or.inl (hxy.2.trans hβ')
        · exact Or.inr (hxy.1.symm ▸ hα')
      | top γ =>
        rcases hxy with rfl | hβγ
        · exact Or.inr hyF
        · exact Or.inl (hβγ.trans (hS γ hyF))
    | top γ =>
      cases y with
      | fin _ _ => exact False.elim hxy
      | top γ' => exact hxy ▸ hyF
  · intro D hDne hDdir s hsLUB hs
    by_contra hno
    push Not at hno
    have hDF : ∀ x ∈ D, x ∈ closedF δ S := fun x hx ↦ by
      by_contra hxc
      have hmem : x ∈ D ∩ (closedF δ S)ᶜ := ⟨hx, hxc⟩
      rw [hno] at hmem
      exact hmem
    by_cases htop : ∃ γ, top γ ∈ D
    · obtain ⟨γ, hγD⟩ := htop
      have hsEq : s = top γ := eq_top_of_top_le (hsLUB.1 hγD)
      exact hs (hsEq ▸ hDF (top γ) hγD)
    · push Not at htop
      obtain ⟨x₀, hx₀D⟩ := hDne
      cases x₀ with
      | top γ => exact False.elim (htop γ hx₀D)
      | fin α₀ β₀ =>
        have hcol := directed_col hDdir htop hx₀D
        by_cases hα₀S : α₀ ∈ S
        · cases s with
          | fin α β =>
            have hα : α₀ = α := (hsLUB.1 hx₀D).1
            exact hs (Or.inr (hα ▸ hα₀S))
          | top γ =>
            have hle : top γ ≤ top α₀ := hsLUB.2 fun x hx ↦ by
              obtain ⟨β, rfl⟩ := hcol x hx
              exact Or.inl rfl
            exact hs (hle ▸ hα₀S)
        · have hub : fin α₀ δ ∈ upperBounds D := fun x hx ↦ by
            obtain ⟨β, rfl⟩ := hcol x hx
            rcases hDF (fin α₀ β) hx with hβδ | hαS
            · exact ⟨rfl, hβδ⟩
            · exact False.elim (hα₀S hαS)
          have hsle : s ≤ fin α₀ δ := hsLUB.2 hub
          cases s with
          | fin α β => exact hs (Or.inl hsle.2)
          | top _ => exact not_top_le_fin hsle

/-- Saturated sets in the Scott topology are upward closed. -/
lemma saturated_upper {K : Set UncountableJohnstone}
    (hK : @IsSaturatedSet UncountableJohnstone scottTopology K)
    {x y : UncountableJohnstone} (hx : x ∈ K) (hxy : x ≤ y) : y ∈ K := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  rw [hK]
  intro U ⟨hUo, hKU⟩
  exact hUo.1 x (hKU hx) y hxy

/-- For any compact `K` and any bound `δ`, only finitely many columns meet `K` at height `≤ δ`. -/
lemma finite_cols_le {K : Set UncountableJohnstone}
    (hKc : @IsCompact UncountableJohnstone scottTopology K) (δ : OmegaOne) :
    {α : OmegaOne | ∃ β ≤ δ, fin α β ∈ K}.Finite := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  by_contra hinf
  have hinf' : {α : OmegaOne | ∃ β ≤ δ, fin α β ∈ K}.Infinite := hinf
  let emb := hinf'.natEmbedding
  let g : ℕ → OmegaOne := fun n ↦ (emb n).val
  have hg_inj : Function.Injective g := Subtype.val_injective.comp emb.injective
  have hg_mem : ∀ n, ∃ β ≤ δ, fin (g n) β ∈ K := fun n ↦ (emb n).property
  let U : ℕ → Set UncountableJohnstone := fun n ↦ openV δ {α | ∃ m ≥ n, g m = α}
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ isScottOpen_openV δ _
  have hUcov : K ⊆ ⋃ n, U n := by
    intro x _
    cases x with
    | top _ => exact mem_iUnion.mpr ⟨0, trivial⟩
    | fin α β =>
      by_cases h : ∃ m, g m = α
      · obtain ⟨m, rfl⟩ := h
        refine mem_iUnion.mpr ⟨m + 1, Or.inr ?_⟩
        rintro ⟨k, hkm, hgk⟩
        have hk : k = m := hg_inj hgk
        omega
      · refine mem_iUnion.mpr ⟨0, Or.inr ?_⟩
        rintro ⟨k, _, hgk⟩
        exact h ⟨k, hgk⟩
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover U hUo hUcov
  let N : ℕ := t.sup id + 1
  obtain ⟨βN, hβNle, hfinN⟩ := hg_mem N
  have hmem := ht hfinN
  simp only [mem_iUnion, exists_prop] at hmem
  obtain ⟨n, hnt, hUn⟩ := hmem
  rcases hUn with hlt | hnotS
  · exact not_lt_of_ge hβNle hlt
  · have hnle : n ≤ N := le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _)
    exact hnotS ⟨N, hnle, rfl⟩

/-- Any compact subset `K` meets only finitely many columns in `ω₁ × ω₁`. -/
lemma finite_cols {K : Set UncountableJohnstone}
    (hKc : @IsCompact UncountableJohnstone scottTopology K) :
    {α : OmegaOne | ∃ β : OmegaOne, fin α β ∈ K}.Finite := by
  by_contra hinf
  have hinf' : {α : OmegaOne | ∃ β : OmegaOne, fin α β ∈ K}.Infinite := hinf
  let emb := hinf'.natEmbedding
  let g : ℕ → OmegaOne := fun n ↦ (emb n).val
  have hg_inj : Function.Injective g := Subtype.val_injective.comp emb.injective
  have hg_mem : ∀ n, ∃ β : OmegaOne, fin (g n) β ∈ K := fun n ↦ (emb n).property
  choose β hβ using hg_mem
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (countable_range β)
  have hsub : range g ⊆ {α : OmegaOne | ∃ β ≤ δ, fin α β ∈ K} := by
    rintro _ ⟨n, rfl⟩
    exact ⟨β n, hδ ⟨n, rfl⟩, hβ n⟩
  exact (Set.infinite_range_of_injective hg_inj) ((finite_cols_le hKc δ).subset hsub)

/-- If `K` is compact and `K \ U` contains no `fin` elements (for open `U`), then `K \ U` is
finite. -/
lemma finite_diff_of_no_fin {K U : Set UncountableJohnstone}
    (hKc : @IsCompact UncountableJohnstone scottTopology K)
    (hUo : @IsOpen UncountableJohnstone scottTopology U)
    (hnofin : ∀ α β, fin α β ∈ K → fin α β ∈ U) : (K \ U).Finite := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  by_contra hinf
  have hinfTop : {γ : OmegaOne | top γ ∈ K \ U}.Infinite := by
    intro hfin
    apply hinf
    refine (hfin.image top).subset ?_
    intro x hx
    cases x with
    | fin α β => exact False.elim (hx.2 (hnofin α β hx.1))
    | top γ => exact ⟨γ, hx, rfl⟩
  let emb := hinfTop.natEmbedding
  let g : ℕ → OmegaOne := fun n ↦ (emb n).val
  have hg_inj : Function.Injective g := Subtype.val_injective.comp emb.injective
  have hg_mem : ∀ n, top (g n) ∈ K \ U := fun n ↦ (emb n).property
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (countable_range g)
  let W : ℕ → Set UncountableJohnstone :=
    fun n ↦ U ∪ (closedF δ {γ | ∃ m ≥ n, g m = γ})ᶜ
  have hWo : ∀ n, IsOpen (W n) := fun n ↦
    hUo.union (isScottOpen_compl_closedF fun γ ⟨m, _, hm⟩ ↦ hm ▸ hδ ⟨m, rfl⟩)
  have hWcov : K ⊆ ⋃ n, W n := by
    intro x hx
    cases x with
    | fin α β => exact mem_iUnion.mpr ⟨0, Or.inl (hnofin α β hx)⟩
    | top γ =>
      by_cases h : ∃ m, g m = γ
      · obtain ⟨m, rfl⟩ := h
        refine mem_iUnion.mpr ⟨m + 1, Or.inr ?_⟩
        rintro ⟨k, hkm, hgk⟩
        have hk : k = m := hg_inj hgk
        omega
      · refine mem_iUnion.mpr ⟨0, Or.inr ?_⟩
        rintro ⟨k, _, hgk⟩
        exact h ⟨k, hgk⟩
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover W hWo hWcov
  let N : ℕ := t.sup id + 1
  have htopN : top (g N) ∈ K \ U := hg_mem N
  have hmem := ht htopN.1
  simp only [mem_iUnion, exists_prop] at hmem
  obtain ⟨n, hnt, hWn⟩ := hmem
  rcases hWn with hU | hnotF
  · exact htopN.2 hU
  · have hnle : n ≤ N := le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _)
    exact hnotF ⟨N, hnle, rfl⟩

/-- A downward-directed family of nonempty subsets of a finite set has nonempty intersection. -/
lemma nonempty_sInter_of_finite {α : Type*} {ℱ : Set (Set α)} {A : Set α}
    (hAfin : A.Finite) (hℱne : ℱ.Nonempty)
    (hℱsub : ∀ K ∈ ℱ, (K ∩ A).Nonempty)
    (hℱdir : ∀ K₁ ∈ ℱ, ∀ K₂ ∈ ℱ, ∃ K₃ ∈ ℱ, K₃ ⊆ K₁ ∩ K₂) :
    (⋂₀ ℱ ∩ A).Nonempty := by
  by_contra hemp
  rw [not_nonempty_iff_eq_empty] at hemp
  have hcov : ∀ a ∈ A, ∃ K ∈ ℱ, a ∉ K := by
    intro a ha
    by_contra h
    push Not at h
    have : a ∈ ⋂₀ ℱ ∩ A := ⟨h, ha⟩
    rw [hemp] at this
    exact this
  choose K hKℱ haK using hcov
  have hfin : ∃ K₀ ∈ ℱ, ∀ a ∈ A, a ∉ K₀ := by
    classical
    suffices h : ∀ s : Finset α, (∀ a ∈ s, a ∈ A) → ∃ K₀ ∈ ℱ, ∀ a ∈ s, a ∉ K₀ by
      obtain ⟨K₀, hK₀, hdisj⟩ := h hAfin.toFinset (fun a ha ↦ hAfin.mem_toFinset.mp ha)
      exact ⟨K₀, hK₀, fun a ha ↦ hdisj a (hAfin.mem_toFinset.mpr ha)⟩
    intro s
    refine Finset.induction_on s ?_ ?_
    · intro _
      obtain ⟨K₀, hK₀⟩ := hℱne
      exact ⟨K₀, hK₀, fun _ h ↦ False.elim (Finset.notMem_empty _ h)⟩
    · intro a s _ ih hsA
      obtain ⟨K₁, hK₁ℱ, hsK₁⟩ := ih fun b hb ↦ hsA b (Finset.mem_insert_of_mem hb)
      have haA : a ∈ A := hsA a (Finset.mem_insert_self a s)
      obtain ⟨K₂, hK₂ℱ, hK₂sub⟩ := hℱdir K₁ hK₁ℱ (K a haA) (hKℱ a haA)
      refine ⟨K₂, hK₂ℱ, fun b hb ↦ ?_⟩
      rcases Finset.mem_insert.mp hb with rfl | hbs
      · exact fun h ↦ haK b haA (hK₂sub h).2
      · exact fun h ↦ hsK₁ b hbs (hK₂sub h).1
  obtain ⟨K₀, hK₀ℱ, hK₀disj⟩ := hfin
  obtain ⟨a, haK₀, haA⟩ := hℱsub K₀ hK₀ℱ
  exact hK₀disj a haA haK₀

/-- The Scott space of `UncountableJohnstone` is well-filtered. -/
lemma isWellFilteredSpace : @IsWellFilteredSpace UncountableJohnstone scottTopology := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  intro ℱ U hℱne hUo hℱcs hℱdir hsub
  by_contra hno
  push Not at hno
  have hKdiffne : ∀ K ∈ ℱ, (K \ U).Nonempty := fun K hK ↦
    Set.sdiff_nonempty.mpr (hno K hK)
  let B : Set UncountableJohnstone → Set OmegaOne :=
    fun K ↦ {α : OmegaOne | ∃ β : OmegaOne, fin α β ∈ K \ U}
  by_cases hBempty : ∃ K₁ ∈ ℱ, B K₁ = ∅
  · obtain ⟨K₁, hK₁ℱ, hBK₁⟩ := hBempty
    have hnofin : ∀ α β, fin α β ∈ K₁ → fin α β ∈ U := fun α β hmem ↦ by
      by_contra hnotU
      have : α ∈ B K₁ := ⟨β, hmem, hnotU⟩
      rw [hBK₁] at this
      exact this
    have hfin : (K₁ \ U).Finite := finite_diff_of_no_fin (hℱcs K₁ hK₁ℱ).1 hUo hnofin
    have hmeet : ∀ K ∈ ℱ, (K ∩ (K₁ \ U)).Nonempty := by
      intro K hKℱ
      obtain ⟨K', hK'ℱ, hK'sub⟩ := hℱdir K hKℱ K₁ hK₁ℱ
      obtain ⟨x, hxK', hxU⟩ := hKdiffne K' hK'ℱ
      exact ⟨x, (hK'sub hxK').1, (hK'sub hxK').2, hxU⟩
    obtain ⟨x, hxInter, _, hxU⟩ := nonempty_sInter_of_finite hfin hℱne hmeet hℱdir
    exact hxU (hsub hxInter)
  · push Not at hBempty
    obtain ⟨K₀, hK₀ℱ⟩ := hℱne
    have hBK₀fin : (B K₀).Finite :=
      (finite_cols (hℱcs K₀ hK₀ℱ).1).subset fun α ⟨β, h⟩ ↦ ⟨β, h.1⟩
    let ℬ : Set (Set OmegaOne) := B '' ℱ
    have hℬne : ℬ.Nonempty := ⟨B K₀, K₀, hK₀ℱ, rfl⟩
    have hℬdir : ∀ S₁ ∈ ℬ, ∀ S₂ ∈ ℬ, ∃ S₃ ∈ ℬ, S₃ ⊆ S₁ ∩ S₂ := by
      rintro _ ⟨K₁, hK₁, rfl⟩ _ ⟨K₂, hK₂, rfl⟩
      obtain ⟨K₃, hK₃, hK₃sub⟩ := hℱdir K₁ hK₁ K₂ hK₂
      exact ⟨B K₃, ⟨K₃, hK₃, rfl⟩, fun α ⟨β, hβK₃, hβU⟩ ↦
        ⟨⟨β, (hK₃sub hβK₃).1, hβU⟩, ⟨β, (hK₃sub hβK₃).2, hβU⟩⟩⟩
    have hℬmeet : ∀ S ∈ ℬ, (S ∩ B K₀).Nonempty := by
      rintro _ ⟨K, hK, rfl⟩
      obtain ⟨K', hK', hK'sub⟩ := hℱdir K hK K₀ hK₀ℱ
      obtain ⟨α, β, hβK', hβU⟩ := hBempty K' hK'
      exact ⟨α, ⟨β, (hK'sub hβK').1, hβU⟩, ⟨β, (hK'sub hβK').2, hβU⟩⟩
    obtain ⟨α₁, hα₁Inter, _⟩ := nonempty_sInter_of_finite hBK₀fin hℬne hℬmeet hℬdir
    have hα₁all : ∀ K ∈ ℱ, ∃ β : OmegaOne, fin α₁ β ∈ K \ U := fun K hK ↦
      hα₁Inter (B K) ⟨K, hK, rfl⟩
    have htopMem : top α₁ ∈ ⋂₀ ℱ := by
      intro K hK
      obtain ⟨β, hβK, _⟩ := hα₁all K hK
      exact saturated_upper (hℱcs K hK).2 hβK (Or.inl rfl)
    obtain ⟨β₁, hβ₁U⟩ := exists_fin_mem_of_top_mem hUo (hsub htopMem)
    let M : Set OmegaOne := {m | ∃ K ∈ ℱ,
      fin α₁ m ∈ K ∧ ∀ β : OmegaOne, fin α₁ β ∈ K → m ≤ β}
    have hMne : M.Nonempty := by
      obtain ⟨β, hβK₀, _⟩ := hα₁all K₀ hK₀ℱ
      let S := {β : OmegaOne | fin α₁ β ∈ K₀}
      have hSne : S.Nonempty := ⟨β, hβK₀⟩
      exact ⟨WellFounded.min wellFounded_lt S hSne, K₀, hK₀ℱ,
        WellFounded.min_mem wellFounded_lt S hSne,
        fun γ hγ ↦ le_of_not_gt (WellFounded.not_lt_min wellFounded_lt S hγ)⟩
    have hMnotU : ∀ m ∈ M, fin α₁ m ∉ U := by
      rintro m ⟨K, hK, _, hmmin⟩ hmU
      obtain ⟨β, hβK, hβU⟩ := hα₁all K hK
      exact hβU (hUo.1 _ hmU _ ⟨rfl, hmmin β hβK⟩)
    have hMbdd : BddAbove M := by
      refine ⟨β₁, fun m hm ↦ le_of_not_gt fun hlt ↦ ?_⟩
      exact hMnotU m hm (hUo.1 _ hβ₁U _ ⟨rfl, hlt.le⟩)
    let lam : OmegaOne := sSup M
    have hlamLUB : IsLUB M lam := isLUB_csSup hMne hMbdd
    have hlamInter : fin α₁ lam ∈ ⋂₀ ℱ := by
      intro K hK
      obtain ⟨β, hβK, _⟩ := hα₁all K hK
      let S := {γ : OmegaOne | fin α₁ γ ∈ K}
      have hSne : S.Nonempty := ⟨β, hβK⟩
      let mK := WellFounded.min wellFounded_lt S hSne
      have hmK_mem : mK ∈ M := ⟨K, hK, WellFounded.min_mem wellFounded_lt S hSne,
        fun γ hγ ↦ le_of_not_gt (WellFounded.not_lt_min wellFounded_lt S hγ)⟩
      exact saturated_upper (hℱcs K hK).2 (WellFounded.min_mem wellFounded_lt S hSne)
        ⟨rfl, hlamLUB.1 hmK_mem⟩
    have hlamU : fin α₁ lam ∈ U := hsub hlamInter
    by_cases hlamM : lam ∈ M
    · exact hMnotU lam hlamM hlamU
    · let D : Set UncountableJohnstone := {x | ∃ m ∈ M, x = fin α₁ m}
      have hDne : D.Nonempty := by
        obtain ⟨m, hm⟩ := hMne
        exact ⟨fin α₁ m, m, hm, rfl⟩
      have hDdir : DirectedOn (· ≤ ·) D := by
        rintro _ ⟨m₁, hm₁, rfl⟩ _ ⟨m₂, hm₂, rfl⟩
        rcases le_total m₁ m₂ with h12 | h21
        · exact ⟨fin α₁ m₂, ⟨m₂, hm₂, rfl⟩, ⟨rfl, h12⟩, le_rfl⟩
        · exact ⟨fin α₁ m₁, ⟨m₁, hm₁, rfl⟩, le_rfl, ⟨rfl, h21⟩⟩
      have hDLUB : IsLUB D (fin α₁ lam) := by
        refine ⟨?_, ?_⟩
        · rintro _ ⟨m, hm, rfl⟩
          exact ⟨rfl, hlamLUB.1 hm⟩
        · intro u hu
          obtain ⟨m₀, hm₀⟩ := hMne
          cases u with
          | fin α' β' =>
            have h0le : fin α₁ m₀ ≤ fin α' β' := hu ⟨m₀, hm₀, rfl⟩
            exact ⟨h0le.1, hlamLUB.2 fun m hm ↦ (hu ⟨m, hm, rfl⟩).2⟩
          | top γ =>
            by_cases hαγ : α₁ = γ
            · exact Or.inl hαγ
            · refine Or.inr (hlamLUB.2 fun m hm ↦ ?_)
              rcases hu ⟨m, hm, rfl⟩ with h | h
              · exact False.elim (hαγ h)
              · exact h
      obtain ⟨_, ⟨m, hmM, rfl⟩, hmU⟩ := hUo.2 D hDne hDdir (fin α₁ lam) hDLUB hlamU
      exact hMnotU m hmM hmU

/-- `UncountableJohnstone` is uncountable. -/
theorem not_countable : ¬ Countable UncountableJohnstone := by
  intro h
  have htop : Function.Injective top := fun _ _ h ↦ by injection h
  have : Countable OmegaOne := htop.countable
  exact _root_.not_countable (α := OmegaOne) this

/-- `UncountableJohnstone` with its Scott topology is not compact. -/
theorem not_compactSpace : ¬ @CompactSpace UncountableJohnstone scottTopology := by
  intro hc
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  have hfin := finite_cols (isCompact_univ (X := UncountableJohnstone))
  have huniv :
      {α : OmegaOne | ∃ β : OmegaOne, fin α β ∈ (univ : Set UncountableJohnstone)} = univ :=
    eq_univ_of_forall fun α ↦ ⟨⊥, trivial⟩
  rw [huniv] at hfin
  exact Set.infinite_univ hfin

/-- Principal upper sets are compact in the Scott topology. -/
private lemma isCompact_Ici_scott (x : UncountableJohnstone) :
    @IsCompact UncountableJohnstone scottTopology (Ici x) := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  refine isCompact_of_finite_subcover fun {ι} U hUo hUcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov (le_refl x))
  refine ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, (hUo i).1 _ hi _ hy⟩⟩

/-- Principal upper sets are saturated in the Scott topology. -/
private lemma isSaturated_Ici_scott (x : UncountableJohnstone) :
    @TopologyByExample.IsSaturated UncountableJohnstone scottTopology (Ici x) := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  refine Subset.antisymm (fun y hy ↦ ?_) (TopologyByExample.subset_saturation _)
  by_contra hnot
  have hopen : IsOpen (Iic y)ᶜ := (isClosed_Iic y).isOpen_compl
  have hsub : Ici x ⊆ (Iic y)ᶜ := fun z (hxz : x ≤ z) (hzy : z ≤ y) ↦ hnot (le_trans hxz hzy)
  exact hy (Iic y)ᶜ ⟨hopen, hsub⟩ (le_refl y)

/-- `UncountableJohnstone` with its Scott topology is not coherent. -/
theorem not_coherentSpace : ¬ @CoherentSpace UncountableJohnstone scottTopology := by
  intro hcoh
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  let α₀ : OmegaOne := ⊥
  let α₁ : OmegaOne := Order.succ (⊥ : OmegaOne)
  have hne : α₀ ≠ α₁ := ne_of_lt (Order.lt_succ (⊥ : OmegaOne))
  have hK : IsCompact (Ici (fin α₀ ⊥) ∩ Ici (fin α₁ ⊥)) :=
    hcoh.isCompact_inter _ _ (isCompact_Ici_scott _) (isSaturated_Ici_scott _)
      (isCompact_Ici_scott _) (isSaturated_Ici_scott _)
  have hfin := finite_diff_of_no_fin hK isOpen_empty fun α β hmem ↦ by
    exact (hne (hmem.1.1.trans hmem.2.1.symm)).elim
  rw [sdiff_empty] at hfin
  have hrange : range top ⊆ Ici (fin α₀ ⊥) ∩ Ici (fin α₁ ⊥) := by
    rintro _ ⟨γ, rfl⟩
    exact ⟨Or.inr bot_le, Or.inr bot_le⟩
  exact (Set.infinite_range_of_injective (fun _ _ h ↦ by injection h)) (hfin.subset hrange)

/-- `UncountableJohnstone` with its Scott topology is a Baire space. -/
theorem baireSpace : @BaireSpace UncountableJohnstone scottTopology := by
  let _ : TopologicalSpace UncountableJohnstone := scottTopology
  refine ⟨fun f hfo hfd ↦ ?_⟩
  have hex (U : Set UncountableJohnstone) (hU : IsOpen U) (hne : U.Nonempty) :
      ∃ β : OmegaOne, ∀ γ, β ≤ γ → top γ ∈ U := by
    obtain ⟨x, hx⟩ := hne
    cases x with
    | fin α β => exact ⟨β, fun γ hβγ ↦ hU.1 _ hx _ (Or.inr hβγ)⟩
    | top α =>
      obtain ⟨β, hβ⟩ := exists_fin_mem_of_top_mem hU hx
      exact ⟨β, fun γ hβγ ↦ hU.1 _ hβ _ (Or.inr hβγ)⟩
  choose β hβ using fun n ↦ hex (f n) (hfo n) ((hfd n).nonempty_iff.mpr ⟨top ⊥⟩)
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (countable_range β)
  rw [dense_iff_inter_open]
  intro V hVo hVne
  obtain ⟨βV, hβV⟩ := hex V hVo hVne
  refine ⟨top (max δ βV), hβV _ (le_max_right _ _), mem_iInter.mpr fun n ↦ ?_⟩
  exact hβ n _ (le_trans (hδ ⟨n, rfl⟩) (le_max_left _ _))

end UncountableJohnstone

end TopologyByExample.OpenProblems.Solutions.TbeOp0427

end

end _Consolidated_007
