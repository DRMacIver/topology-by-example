/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CurveGdelta
public import TopologyByExample.Theorems.LocalSimpleNonNormal
public import TopologyByExample.Theorems.MonotoneCircle
public import TopologyByExample.Theorems.ArcConnectedness
import TopologyByExample.Theorems.GDeltaProperties
import TopologyByExample.Theorems.LightDimension
import TopologyByExample.Theorems.TinyBundle052
import TopologyByExample.Theorems.VectorQuotient
import all TopologyByExample.Theorems.LocalSimpleNonNormal
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.PeanoRecognitionLocal

/-!
# Simple connectivity and separation from factorizations of squares

A path homotopy that factors through a tree with a light map to the target
lifts to a homotopy relative to the endpoints. In particular a null loop
contracts in its image and every path homotopic to an injective path contains
that path's image. These properties give local simple connectivity and, under
local injective path connectivity, Hausdorff neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.MonotoneLight

variable {X : Type*} [TopologicalSpace X]

/-- Each square map factors through a Hausdorff space without circles,
with a light map to the target. -/
@[expose] def SquareTest (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ f : C(I × I, X), ∃ (Y : Type) (_ : TopologicalSpace Y) (_ : T2Space Y)
    (_ : NoSimpleClosedCurve Y) (g : C(I × I, Y)) (q : C(Y, X)),
    (∀ x, IsTotallyDisconnected (q ⁻¹' {x})) ∧ q.comp g = f

namespace SquareTest

private theorem no_circle {Y : Type} [TopologicalSpace Y] [T2Space Y] [DimAtMostOneSpace Y]
    (g : C(I × I, Y)) (hs : Surjective g) (hc : HasConnectedFibers g) :
    NoSimpleClosedCurve Y := by
  have : ContractibleSpace I := (convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩
  exact noSimpleClosedCurve_of_monotone g hs hc

/-- Dimension at most one with Gδ points suffices for the square test. -/
theorem of_gdelta [DimAtMostOneSpace X] (hg : ∀ x : X, IsGδ ({x} : Set X)) :
    SquareTest X := by
  intro f
  obtain ⟨Y, t, -, h₂, -, hd, g, q, hs, hc, hl, he⟩ := CurveGdelta.factor hg f
  exact ⟨Y, t, h₂, no_circle g hs hc, g, q, hl, he⟩

/-- A countable dispersion set and countable contact sets suffice for the
square test in a T₁ space. -/
theorem of_contacts [T1Space X] [HasCountableDispersionSet X] (h : CountableContacts X) :
    SquareTest X := by
  intro f
  obtain ⟨Y, t, hk, h₂, g, q, hs, hc, hl, he⟩ := factorization_of_contacts h f
  have := dimension q hl
  exact ⟨Y, t, h₂, no_circle g hs hc, g, q, hl, he⟩

/-- A compact curve mapping injectively into the target gives a square
factorization by taking the components of the fibres in that curve. -/
theorem of_curve (h : CurveRank.Test X) : SquareTest X := by
  intro f
  obtain ⟨K, _, _, _, hd, g, i, hi, hg⟩ := h.factor f
  obtain ⟨Y, t, h₂, p, q, hs, hc, hl, he⟩ := factorization g
  have : CompactSpace Y := hs.compactSpace p.continuous
  have : DimAtMostOneSpace Y := ⟨coveringDimLe_of_light q hl hd.out⟩
  refine ⟨Y, t, h₂, no_circle p hs hc, p, i.comp q, ?_, (congrArg i.comp he).trans hg⟩
  intro x S hS hconn a ha b hb
  have hsub : S ⊆ q ⁻¹' {q a} := fun z hz ↦
    hi ((show i (q z) = x from hS hz).trans (show i (q a) = x from hS ha).symm)
  exact hl _ S hsub hconn ha hb

private theorem const_of_light {Y : Type} [TopologicalSpace Y] (q : C(Y, X))
    (hl : ∀ x, IsTotallyDisconnected (q ⁻¹' {x})) (g : I → Y) (hg : Continuous g)
    (x : X) (he : ∀ t, q (g t) = x) (t u : I) : g t = g u := by
  exact hl x (range g) (range_subset_iff.mpr he) (isPreconnected_range hg)
    (mem_range_self t) (mem_range_self u)

private theorem lift (h : SquareTest X) {a b : X} {p r : Path a b} (hr : p.Homotopic r) :
    ∃ (Y : Type) (_ : TopologicalSpace Y) (_ : T2Space Y) (_ : NoSimpleClosedCurve Y)
      (x y : Y) (P R : Path x y) (q : C(Y, X)), (∀ z, IsTotallyDisconnected (q ⁻¹' {z})) ∧
      (∀ t, q (P t) = p t) ∧ ∀ t, q (R t) = r t := by
  obtain ⟨H⟩ := hr
  obtain ⟨Y, t, h₂, hn, g, q, hl, he⟩ := h H.toContinuousMap
  have heq (s t : I) : q (g (s, t)) = H (s, t) := DFunLike.congr_fun he (s, t)
  have hfix (t : I) (ht : t ∈ ({0, 1} : Set I)) : g (1, t) = g (0, t) :=
    const_of_light q hl (fun s ↦ g (s, t)) (g.continuous.comp (continuous_id.prodMk
      continuous_const)) (p t) (fun s ↦ (heq s t).trans (H.prop' s t ht)) 1 0
  let P : Path (g (0, 0)) (g (0, 1)) :=
    ⟨⟨fun t ↦ g (0, t), g.continuous.comp (continuous_const.prodMk continuous_id)⟩, rfl, rfl⟩
  let R : Path (g (0, 0)) (g (0, 1)) :=
    ⟨⟨fun t ↦ g (1, t), g.continuous.comp (continuous_const.prodMk continuous_id)⟩,
      hfix 0 (Or.inl rfl), hfix 1 (Or.inr rfl)⟩
  exact ⟨Y, t, h₂, hn, _, _, P, R, q, hl, fun t ↦ (heq 0 t).trans (H.map_zero_left t),
    fun t ↦ (heq 1 t).trans (H.map_one_left t)⟩

/-- A loop in any subspace that contracts in the ambient space already
contracts in the subspace. -/
theorem contract_loop (h : SquareTest X) {U : Set X} {x : U} (p : Path x x)
    (hp : (p.map continuous_subtypeVal).Homotopic (Path.refl x.val)) :
    p.Homotopic (Path.refl x) := by
  obtain ⟨Y, _, _, hn, a, b, P, R, q, hl, he, hr⟩ := h.lift hp
  have hab : a = b := R.source.symm.trans
    ((const_of_light q hl R R.continuous x.val hr 0 1).trans R.target)
  subst b
  have hn' : NoSimpleClosedCurve (range P) := fun e hi ↦
    hn ((ContinuousMap.subtypeVal _).comp e) (Subtype.val_injective.comp hi)
  let z : range P := ⟨a, P.source_mem_range⟩
  let Q : Path z z :=
    ⟨⟨_, P.continuous.rangeFactorization⟩, Subtype.ext P.source, Subtype.ext P.target⟩
  have hz := (hn'.subsingleton_fundamentalGroup z).elim (.of ⟦Q⟧) 1
  have hm (y : range P) : q y.val ∈ U := by
    obtain ⟨t, ht⟩ := y.property
    rw [← ht, he t]
    exact (p t).property
  let j : C(range P, U) :=
    ⟨fun y ↦ ⟨_, hm y⟩, (q.continuous.comp continuous_subtypeVal).subtype_mk hm⟩
  exact LocalHomotopy.loop_map Q p j
    (Subtype.ext ((congrArg Subtype.val p.source.symm).trans
      ((he 0).symm.trans (congrArg q P.source))))
    (Quotient.exact (congrArg CategoryTheory.End.asHom hz)) fun t ↦ Subtype.ext (he t).symm

/-- Any path homotopic to an injective path passes through every point of
the injective path. -/
theorem range_subset (h : SquareTest X) {a b : X} {p r : Path a b} (hp : Injective p)
    (hr : p.Homotopic r) : range p ⊆ range r := by
  obtain ⟨Y, _, _, hn, x, y, P, R, q, -, he, hf⟩ := h.lift hr
  have hi : Injective P :=
    fun u v huv ↦ hp ((he u).symm.trans ((congrArg q huv).trans (he v)))
  have hxy : x ≠ y := fun e ↦ zero_ne_one (hi (P.source.trans (e.trans P.target.symm)))
  obtain ⟨S, hs, hsub⟩ := PathLoopErasure.path_contains_injective R hxy
  have hpr : range P ⊆ range R := (hn.range_eq P S hi hs).subset.trans hsub
  rintro _ ⟨t, rfl⟩
  obtain ⟨u, hu⟩ := hpr (mem_range_self t)
  exact ⟨u, (hf u).symm.trans ((congrArg q hu).trans (he t))⟩

/-- Under the square test, open path connected neighbourhoods in which
loops contract in the ambient space are simply connected. -/
theorem localSimple (ht : SquareTest X) [LocallyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) : LocalHomotopy.LocalSimple X := by
  intro x W hw
  obtain ⟨U, ho, hx, hh⟩ := PolishSpaces.trivial_paths h x
  obtain ⟨S, hs, hsopen, hxs⟩ := mem_nhds_iff.mp (Filter.inter_mem hw (ho.mem_nhds hx))
  let V := pathComponentIn S x
  have hv : V ⊆ W ∩ U := pathComponentIn_subset.trans hs
  have hvx : x ∈ V := mem_pathComponentIn_self hxs
  have hvo : IsOpen V := hsopen.pathComponentIn x
  refine ⟨V, hvo.mem_nhds hvx, hvo, hv.trans inter_subset_left,
    simply_connected_iff_loops_nullhomotopic.mpr
      ⟨isPathConnected_iff_pathConnectedSpace.mp (isPathConnected_pathComponentIn hxs), ?_⟩⟩
  intro y p
  exact ht.contract_loop p (hh _ _ (fun t ↦ (hv (p t).property).2) (fun _ ↦ (hv y.property).2))

/-- In a locally path connected T₁ space, a neighbourhood in which injective
paths exist and are unavoidable is Hausdorff. -/
private theorem hausdorff [LocallyPathConnectedSpace X] [T1Space X]
    [InjectivelyPathConnectedSpace X]
    (h : ∀ {a b : X} (p r : Path a b), Injective p → range p ⊆ range r) : T2Space X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨p, hp⟩ := InjectivelyPathConnectedSpace.exists_injective_path x y hxy
  obtain ⟨t, ht₀, ht₁⟩ := exists_between (zero_lt_one : (0 : I) < 1)
  let V := ({p t} : Set X)ᶜ
  have hV : IsOpen V := isClosed_singleton.isOpen_compl
  have hx : x ∈ V := fun e ↦ ht₀.ne (hp (p.source.trans e))
  have hy : y ∈ V := fun e ↦ ht₁.ne' (hp (p.target.trans e))
  refine ⟨_, _, hV.pathComponentIn x, hV.pathComponentIn y, mem_pathComponentIn_self hx,
    mem_pathComponentIn_self hy, disjoint_left.mpr ?_⟩
  intro z hxz hyz
  obtain ⟨r, hr⟩ := JoinedIn.trans hxz (JoinedIn.symm hyz)
  obtain ⟨s, hs⟩ := h p r hp (mem_range_self t)
  exact hr s hs

/-- Local injective path connectivity upgrades the conclusion to a basis
of Hausdorff neighbourhoods. -/
theorem locallyHausdorff (ht : SquareTest X) [T1Space X]
    [LocallyInjectivelyPathConnectedSpace X] (h : LocalHomotopy.SemiSimple X) :
    LocallyHausdorffSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, ho, hx, hh⟩ := PolishSpaces.trivial_paths h x
  obtain ⟨V, hv, hxv, hsub, hi⟩ := LocallyInjectivelyPathConnectedSpace.exists_open x U ho hx
  have := hv.locallyPathConnectedSpace
  refine ⟨V, hv.mem_nhds hxv, hausdorff ?_⟩
  intro a b p r hp
  have hpr : (p.map continuous_subtypeVal).Homotopic (r.map continuous_subtypeVal) :=
    hh _ _ (fun t ↦ hsub (p t).property) (fun t ↦ hsub (r t).property)
  have hs := ht.range_subset (Subtype.val_injective.comp hp) hpr
  rintro _ ⟨t, rfl⟩
  obtain ⟨s, he⟩ := hs (mem_range_self t)
  exact ⟨s, Subtype.ext he⟩

end SquareTest

/-- Local simple connectivity in dimension one with Gδ points. -/
theorem localSimple_of_gdelta [DimAtMostOneSpace X] [LocallyPathConnectedSpace X]
    (hg : ∀ x : X, IsGδ ({x} : Set X)) (h : LocalHomotopy.SemiSimple X) :
    LocalHomotopy.LocalSimple X :=
  (SquareTest.of_gdelta hg).localSimple h

/-- Hausdorff neighbourhoods in dimension one with Gδ points. -/
theorem locallyHausdorff_of_gdelta [DimAtMostOneSpace X]
    [LocallyInjectivelyPathConnectedSpace X] (hg : ∀ x : X, IsGδ ({x} : Set X))
    (h : LocalHomotopy.SemiSimple X) : LocallyHausdorffSpace X := by
  have := t1Space_of_gdeltaPoints hg
  exact (SquareTest.of_gdelta hg).locallyHausdorff h

/-- Local simple connectivity under finite dimension and countable dispersion. -/
theorem localSimple_of_dimension [R0Space X] [FiniteDimensionalSpace X]
    [HasCountableDispersionSet X] [LocallyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) : LocalHomotopy.LocalSimple X := by
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have := KolmogorovQuotient.finiteDimensional_iff.mpr (inferInstance : FiniteDimensionalSpace X)
  have := KolmogorovQuotient.hasCountableDispersionSet_of (X := X)
  have := LocalSimpleNonNormal.locallyPathConnected_quotient (X := X)
  exact LocalSimpleNonNormal.localSimple_of_quotient
    ((SquareTest.of_contacts contacts_of_dimension).localSimple
      (LocalSimpleNonNormal.semiSimple_quotient h))

/-- Hausdorff neighbourhoods under finite dimension and countable dispersion. -/
theorem locallyHausdorff_of_dimension [T1Space X] [FiniteDimensionalSpace X]
    [HasCountableDispersionSet X] [LocallyInjectivelyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) : LocallyHausdorffSpace X :=
  (SquareTest.of_contacts contacts_of_dimension).locallyHausdorff h

/-- Local simple connectivity under hereditary paracompactness and countable dispersion. -/
theorem localSimple_of_hereditarilyParacompact [T1Space X] [HereditarilyParacompactSpace X]
    [HasCountableDispersionSet X] [LocallyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) : LocalHomotopy.LocalSimple X :=
  (SquareTest.of_contacts contacts_of_dispersion).localSimple h

/-- Hausdorff neighbourhoods under hereditary paracompactness and countable dispersion. -/
theorem locallyHausdorff_of_hereditarilyParacompact [T1Space X] [HereditarilyParacompactSpace X]
    [HasCountableDispersionSet X] [LocallyInjectivelyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) : LocallyHausdorffSpace X :=
  (SquareTest.of_contacts contacts_of_dispersion).locallyHausdorff h

/-- The compact curve test permits loop erasure inside each open set. -/
private theorem local_injective_of_curve (ht : CurveRank.Test X)
    [LocallyPathConnectedSpace X] : LocallyInjectivelyPathConnectedSpace X := by
  refine ⟨fun x U ho hx ↦ ?_⟩
  let V := pathComponentIn U x
  have hV : IsPathConnected V := isPathConnected_pathComponentIn hx
  refine ⟨V, ho.pathComponentIn x, mem_pathComponentIn_self hx, pathComponentIn_subset,
    ⟨fun a b hab ↦ ?_⟩⟩
  obtain ⟨p, hp⟩ := hV.joinedIn a.val a.property b.val b.property
  obtain ⟨K, _, _, _, _, g, i, hi, he⟩ := ht.factor p.toContinuousMap
  have heq (t : I) : i (g t) = p t := DFunLike.congr_fun he t
  have ha : i (g 0) = a.val := (heq 0).trans p.source
  have hb : i (g 1) = b.val := (heq 1).trans p.target
  have hne : g 0 ≠ g 1 := fun e ↦
    hab (Subtype.ext (ha.symm.trans ((congrArg i e).trans hb)))
  let q : Path (g 0) (g 1) := ⟨g, rfl, rfl⟩
  obtain ⟨r, hr, hs⟩ := PathLoopErasure.path_contains_injective q hne
  have hm (t : I) : i (r t) ∈ V := by
    obtain ⟨u, hu⟩ := hs (mem_range_self t)
    exact (show i (r t) = p u from (congrArg i hu.symm).trans (heq u)).symm ▸ hp u
  refine ⟨⟨⟨fun t ↦ ⟨_, hm t⟩, (i.continuous.comp r.continuous).subtype_mk hm⟩,
    Subtype.ext ((congrArg i r.source).trans ha),
    Subtype.ext ((congrArg i r.target).trans hb)⟩, ?_⟩
  exact fun _ _ e ↦ hr (hi (congrArg Subtype.val e))

/-- Local path and semilocal simple connectivity suffice for Hausdorff
neighbourhoods under the compact curve test. -/
theorem locallyHausdorff_of_curve (ht : CurveRank.Test X) [LocallyPathConnectedSpace X]
    (h : LocalHomotopy.SemiSimple X) : LocallyHausdorffSpace X := by
  have : T1Space X := by
    rcases ht with ⟨_, _⟩ | ⟨_, _⟩
    · exact t1_of_weakHausdorff
    · exact t1Space_of_uniqueSequentialLimitsSpace
  have := local_injective_of_curve ht
  exact (SquareTest.of_curve ht).locallyHausdorff h

end TopologyByExample.MonotoneLight
