/-
Copyright (c) 2026 David R. MacIver et al. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster, Evgenii Pavlov
-/
module

import Mathlib.Data.Set.Card
import Mathlib.Order.Interval.Finset.Fin
public import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.IsUniformGroup.Basic
public import Mathlib.Topology.Algebra.OpenSubgroup
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Connected.PathConnected
public import Mathlib.Topology.Irreducible
import Mathlib.Topology.MetricSpace.Contracting
public import Mathlib.Topology.Metrizable.Basic
import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.LeftRightNhds
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Sober
public import Mathlib.Topology.Spectral.Prespectral
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart03
public import TopologyByExample.Operators.ConsolidatedPart05
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.RealAndMetric.Bundle05
public import TopologyByExample.Spaces.General.Bundle18
public import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
public import TopologyByExample.Spaces.CompactHausdorff.Bundle06
public import TopologyByExample.Spaces.General.Bundle13
public import TopologyByExample.Spaces.General.Bundle01
import TopologyByExample.Spaces.RealAndMetric.Bundle10
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle13
import all TopologyByExample.Spaces.OrderAndOrdinal.Bundle13
public import TopologyByExample.Spaces.RealAndMetric.Bundle12
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Compactness.Bundle07
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.General.Bundle08
public import TopologyByExample.Theorems.General.Bundle13
import TopologyByExample.Theorems.General.Bundle21
import TopologyByExample.Theorems.General.Bundle23
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle01
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle02
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle03
import all TopologyByExample.Theorems.HomeomorphismGroups.Bundle03
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle04
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle05
import TopologyByExample.Theorems.OrderAndOrdinal.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle07
public import TopologyByExample.Theorems.PiBase.Bundle01
public import TopologyByExample.Theorems.Polish.Bundle04
import all TopologyByExample.Theorems.Polish.Bundle04
public import TopologyByExample.Theorems.Polish.Bundle16
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.SetTheoretic.Bundle07
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.HomeomorphismGroups.Bundle07`

Consolidated from 19 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.AbelianOpenOrbits
section _Consolidated_001

/-!
# Abelian homeomorphism groups with open orbits

An element moving a point moves its whole orbit. Patching such elements
yields a fixed-point-free homeomorphism unless a singleton orbit exists.
Each orbit is uniquely homogeneous, which forces discreteness on a totally
disconnected space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set CdhLocallyCompact

variable {X : Type*} [TopologicalSpace X] [OpenOrbitsSpace X] [AbelianHomeomorphismGroup X]

/-- An abelian homeomorphism group with open orbits on a totally disconnected
space forces the discrete topology. -/
theorem discrete_of_abelian_openOrbits_totallyDisconnected [TotallyDisconnectedSpace X] :
    DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  have ho : IsClopen (orbit x) :=
    CdhOrbits.isClopen_of_invariant (fun e _ ↦ (map_mem_orbit_iff e).symm)
  have := abelianHomeomorphismGroup_of_isClopen ho
  have := CdhOrbits.homogeneous_orbit x
  have := homogeneous_abelian_uniquelyHomogeneous (X := orbit x)
  have : DiscreteTopology (orbit x) := by
    by_cases h : PreconnectedSpace (orbit x)
    · have : Subsingleton (orbit x) := subsingleton_of_preconnected_totallyDisconnected
      infer_instance
    exact uniquelyHomogeneous_disconnected_discrete h
  let y : orbit x := ⟨x, mem_orbit_self x⟩
  simpa [y] using ho.isOpen.isOpenMap_subtypeVal _ (isOpen_discrete ({y} : Set (orbit x)))

/-- Open orbits, commutativity and the homeomorphism fixed-point property
force an isolated point. -/
theorem hasIsolatedPoint_of_abelian_openOrbits_hfpp [HomeomorphismFixedPointProperty X] :
    HasIsolatedPoint X := by
  classical
  constructor
  by_contra! hn
  let q := Quotient.mk (homeoOrbitSetoid X)
  have ho (x) : IsOpen {y | q y = q x} := by
    have he : {y | q y = q x} = orbit x :=
      Set.ext fun _ ↦ ⟨fun h ↦ Quotient.exact (Eq.symm h), fun h ↦ (Quotient.sound h).symm⟩
    rw [he]
    exact OpenOrbitsSpace.out x
  have step (u : Quotient (homeoOrbitSetoid X)) : ∃ f : X ≃ₜ X, ∀ y, q y = u → f y ≠ y := by
    obtain ⟨x, rfl⟩ := Quotient.mk_surjective u
    obtain ⟨f, hf⟩ : ∃ f : X ≃ₜ X, f x ≠ x := by
      by_contra! h
      have he : orbit x = {x} := Subset.antisymm
        (by rintro _ ⟨e, rfl⟩; exact h e) (singleton_subset_iff.mpr (mem_orbit_self _))
      exact hn x (he ▸ (show IsOpen (orbit x) from OpenOrbitsSpace.out x))
    refine ⟨f, fun y hy ↦ ?_⟩
    obtain ⟨g, rfl⟩ := Quotient.exact hy.symm
    have he : f (g x) = g (f x) := congrArg (fun e : X ≃ₜ X ↦ e x)
      (AbelianHomeomorphismGroup.out g f)
    rw [he]
    exact fun h ↦ hf (g.injective h)
  choose f hf using step
  have hq (g : X ≃ₜ X) (x : X) : q (g x) = q x := Eq.symm (Quotient.sound ⟨g, rfl⟩)
  let e : X ≃ₜ X :=
    { toFun := fun x ↦ f (q x) x
      invFun := fun x ↦ (f (q x)).symm x
      left_inv := fun x ↦ by simp only [hq, Homeomorph.symm_apply_apply]
      right_inv := fun x ↦ by simp only [hq, Homeomorph.apply_symm_apply]
      continuous_toFun := continuous_choose q ho f
      continuous_invFun := continuous_choose q ho (fun u ↦ (f u).symm) }
  obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out e
  exact hf (q x) x rfl hx

end TopologyByExample.HomeoGroups

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactOpenBasisChoquet
section _Consolidated_002

/-!
# Quasi-sober spaces with a base of compact open sets are strongly Choquet

In a quasi-sober space a decreasing sequence of nonempty compact open sets has a common point
(a generic point of a minimal closed set meeting all of them). Answering every move of the strong
Choquet game with a compact open neighbourhood of the marked point inside the marked
neighbourhood therefore wins.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.SatM

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A decreasing sequence of nonempty compact open sets in a quasi-sober space has a common
point. -/
theorem exists_mem_iInter_of_antitone [QuasiSober X] {V : ℕ → Set X} (hV : Antitone V)
    (ho : ∀ n, IsOpen (V n)) (hc : ∀ n, IsCompact (V n)) (hn : ∀ n, (V n).Nonempty) :
    ∃ x, ∀ n, x ∈ V n := by
  let S : Set (Set X) := {F | IsClosed F ∧ ∀ n, (F ∩ V n).Nonempty}
  obtain ⟨F, hF⟩ : ∃ F, Minimal (· ∈ S) F := by
    refine zorn_superset S fun c hcS hch ↦ ?_
    rcases c.eq_empty_or_nonempty with rfl | hne
    · exact ⟨univ, ⟨isClosed_univ, fun n ↦ by simpa using hn n⟩, by simp⟩
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun F hF ↦ (hcS hF).1, fun n ↦ ?_⟩,
      fun F hF ↦ sInter_subset_of_mem hF⟩
    have : Nonempty c := hne.to_subtype
    have : CompactSpace (V n) := isCompact_iff_compactSpace.1 (hc n)
    let t : c → Set (V n) := fun F ↦ Subtype.val ⁻¹' (F : Set X)
    have hdir : Directed (· ⊇ ·) t := by
      intro F G
      rcases hch.total F.property G.property with h | h
      · exact ⟨F, subset_rfl, fun x hx ↦ h hx⟩
      · exact ⟨G, fun x hx ↦ h hx, subset_rfl⟩
    obtain ⟨⟨x, hxV⟩, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed t
      hdir (fun F ↦ by
        obtain ⟨y, hy, hyV⟩ := (hcS F.property).2 n
        exact ⟨⟨y, hyV⟩, hy⟩)
      (fun F ↦ (((hcS F.property).1).preimage continuous_subtypeVal).isCompact)
      (fun F ↦ ((hcS F.property).1).preimage continuous_subtypeVal)
    refine ⟨x, mem_sInter.2 fun G hG ↦ ?_, hxV⟩
    exact mem_iInter.1 hx ⟨G, hG⟩
  obtain ⟨hFc, hFn⟩ := hF.prop
  have hirr : IsIrreducible F := by
    refine ⟨?_, ?_⟩
    · obtain ⟨x, hx, -⟩ := hFn 0
      exact ⟨x, hx⟩
    · intro u v hu hv ⟨a, haF, hau⟩ ⟨b, hbF, hbv⟩
      by_contra hno
      rw [not_nonempty_iff_eq_empty] at hno
      have hmin {G : Set X} (hG : G ∈ S) (hGF : G ⊆ F) : F ⊆ G := hF.2 hG hGF
      have h1 : ∃ m, F ∩ uᶜ ∩ V m = ∅ := by
        by_contra hx
        push Not at hx
        have := hmin ⟨hFc.inter hu.isClosed_compl, hx⟩ inter_subset_left haF
        exact this.2 hau
      have h2 : ∃ m, F ∩ vᶜ ∩ V m = ∅ := by
        by_contra hx
        push Not at hx
        have := hmin ⟨hFc.inter hv.isClosed_compl, hx⟩ inter_subset_left hbF
        exact this.2 hbv
      obtain ⟨m₁, hm₁⟩ := h1
      obtain ⟨m₂, hm₂⟩ := h2
      obtain ⟨y, hyF, hyV⟩ := hFn (max m₁ m₂)
      have hy1 : y ∈ V m₁ := hV (le_max_left _ _) hyV
      have hy2 : y ∈ V m₂ := hV (le_max_right _ _) hyV
      by_cases hyu : y ∈ u
      · by_cases hyv : y ∈ v
        · exact (eq_empty_iff_forall_notMem.1 hno) y ⟨hyF, hyu, hyv⟩
        · exact (eq_empty_iff_forall_notMem.1 hm₂) y ⟨⟨hyF, hyv⟩, hy2⟩
      · exact (eq_empty_iff_forall_notMem.1 hm₁) y ⟨⟨hyF, hyu⟩, hy1⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr hFc
  refine ⟨x, fun n ↦ ?_⟩
  obtain ⟨y, hyF, hyV⟩ := hFn n
  rw [← hx.def] at hyF
  obtain ⟨z, hzV, hz⟩ := mem_closure_iff.1 hyF (V n) (ho n) hyV
  rwa [mem_singleton_iff.1 hz] at hzV

/-- A quasi-sober space with a base of compact open sets is strongly Choquet. -/
theorem stronglyChoquetSpace_of_prespectral_quasiSober [PrespectralSpace X] [QuasiSober X] :
    StronglyChoquetSpace X := by
  have hex : ∀ p : X × Set X, ∃ W : Set X, p.2 ∈ 𝓝 p.1 →
      IsOpen W ∧ IsCompact W ∧ p.1 ∈ W ∧ W ⊆ p.2 := by
    intro p
    by_cases hp : p.2 ∈ 𝓝 p.1
    · obtain ⟨W, ⟨hWo, hWc⟩, hxW, hWp⟩ :=
        (PrespectralSpace.isTopologicalBasis (X := X)).mem_nhds_iff.1 hp
      exact ⟨W, fun _ ↦ ⟨hWo, hWc, hxW, hWp⟩⟩
    · exact ⟨∅, fun h ↦ (hp h).elim⟩
  choose W hW using hex
  refine ⟨fun _ _ p ↦ W p, fun n t p hp ↦ ?_, fun p hp hr ↦ ?_⟩
  · obtain ⟨ho, -, hx, hs⟩ := hW p hp
    exact ⟨ho.mem_nhds hx, hs⟩
  · have hmono : Antitone fun n ↦ W (p n) := by
      refine antitone_nat_of_succ_le fun n ↦ ?_
      exact ((hW (p (n + 1)) (hp (n + 1))).2.2.2).trans (hr n)
    obtain ⟨x, hx⟩ := exists_mem_iInter_of_antitone hmono (fun n ↦ (hW _ (hp n)).1)
      (fun n ↦ (hW _ (hp n)).2.1) (fun n ↦ ⟨(p n).1, (hW _ (hp n)).2.2.1⟩)
    exact ⟨x, fun n ↦ (hW _ (hp n)).2.2.2 (hx n)⟩

end TopologyByExample.SatM

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompactOrbitCounts
section _Consolidated_003

/-!
# Finite orbit counts from isolated points and lifted actions

If only finitely many points are nonisolated, the specializations of each
isolated point to those exceptional points give a finite classification
sufficient for moving one isolated point to another. We also lift actions
to Alexandroff duplicates and one-point compactifications.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace HomeoGroups

private theorem move_of_same_trace (N : Set X)
    (ho : ∀ x ∉ N, IsOpen ({x} : Set X)) {x y : X} (hx : x ∉ N) (hy : y ∉ N)
    (he : ∀ z ∈ N, x ⤳ z ↔ y ⤳ z) : ∃ e : X ≃ₜ X, e x = y := by
  classical
  have hc : Continuous (Equiv.swap x y : X → X) := by
    rw [continuous_iff_continuousAt]
    intro z
    by_cases hz : z ∈ N
    · have hfix : Equiv.swap x y z = z :=
        Equiv.swap_apply_of_ne_of_ne (by rintro rfl; contradiction) (by rintro rfl; contradiction)
      rw [ContinuousAt, hfix]
      apply tendsto_nhds.mpr
      intro U hu hzU
      by_cases ht : x ⤳ z
      · filter_upwards [hu.mem_nhds hzU] with w hw
        change Equiv.swap x y w ∈ U
        by_cases hwx : w = x
        · rw [hwx, Equiv.swap_apply_left]
          exact ((he z hz).mp ht).mem_open hu hzU
        by_cases hwy : w = y
        · rw [hwy, Equiv.swap_apply_right]
          exact ht.mem_open hu hzU
        rwa [Equiv.swap_apply_of_ne_of_ne hwx hwy]
      have hn : ¬ y ⤳ z := mt (he z hz).mpr ht
      obtain ⟨V,hv,hzv,hxv⟩ := not_specializes_iff_exists_open.mp ht
      obtain ⟨W,hw,hzw,hyw⟩ := not_specializes_iff_exists_open.mp hn
      filter_upwards [hu.mem_nhds hzU, hv.mem_nhds hzv, hw.mem_nhds hzw] with a ha av aw
      change Equiv.swap x y a ∈ U
      rwa [Equiv.swap_apply_of_ne_of_ne (show a ≠ x from fun h ↦ hxv (h ▸ av))
        (show a ≠ y from fun h ↦ hyw (h ▸ aw))]
    rw [ContinuousAt, (isOpen_singleton_iff_nhds_eq_pure _).mp (ho z hz), tendsto_pure_left]
    exact fun _ h ↦ mem_of_mem_nhds h
  exact ⟨⟨Equiv.swap x y, hc, by simpa [Equiv.symm_swap] using hc⟩, Equiv.swap_apply_left _ _⟩

/-- Finitely many exceptional points suffice, without a separation assumption. -/
theorem finite_orbits_of_finite_exceptions (N : Set X) (hn : N.Finite)
    (ho : ∀ x ∉ N, IsOpen ({x} : Set X)) : FinitelyManyOrbitsSpace X := by
  classical
  have : Finite N := hn.to_subtype
  let code : X → N ⊕ Set N := fun x ↦
    if h : x ∈ N then .inl ⟨x,h⟩ else .inr {z | x ⤳ z.val}
  have same {x y : X} (h : code x = code y) : ∃ e : X ≃ₜ X, e x = y := by
    unfold code at h
    split_ifs at h with hx hy hy
    · exact ⟨Homeomorph.refl _, congrArg Subtype.val (Sum.inl.inj h)⟩
    · exact move_of_same_trace N ho hx hy fun z hz ↦
        Set.ext_iff.mp (Sum.inr.inj h) ⟨z,hz⟩
  refine ⟨Finite.of_injective (fun q : Quotient (homeoOrbitSetoid X) ↦ code q.out) ?_⟩
  intro q r h
  have he : Quotient.mk (homeoOrbitSetoid X) q.out = Quotient.mk _ r.out :=
    Quotient.sound (same h)
  simpa using he

/-- In an almost discrete space the isolated points fall into at most two orbits. -/
theorem finite_orbits_of_almostDiscrete [AlmostDiscreteSpace X] : FinitelyManyOrbitsSpace X := by
  obtain ⟨p,_,ho⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
  exact finite_orbits_of_finite_exceptions {p} (finite_singleton p) ho

end HomeoGroups

namespace OnePointActions

/-- The new point can be added to a finite set of orbit representatives. -/
theorem finiteOrbits [FinitelyManyOrbitsSpace X] : FinitelyManyOrbitsSpace (OnePoint X) := by
  obtain ⟨S,hs,he⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨insert OnePoint.infty (OnePoint.some '' S), (hs.image _).insert _, ?_⟩
  intro x
  induction x using OnePoint.rec with
  | infty => exact ⟨_,mem_insert _ _,Homeomorph.refl _,rfl⟩
  | coe x =>
    obtain ⟨s,h,e,rfl⟩ := he x
    exact ⟨_,mem_insert_of_mem _ (mem_image_of_mem _ h),e.onePointCongr,rfl⟩

theorem almostDiscrete (h : DiscreteTopology X) (hi : ¬ Finite X) :
    AlmostDiscreteSpace (OnePoint X) := by
  have : Infinite X := not_finite_iff_infinite.mp hi
  exact FortSpaces.almostDiscreteSpace

end OnePointActions

namespace AlexandroffDuplicate

private def liftEquiv (e : X ≃ₜ X) : Equiv (AlexandroffDuplicate X) (AlexandroffDuplicate X) :=
  Equiv.prodCongr e.toEquiv (Equiv.refl Bool)

private theorem continuous_lift (e : X ≃ₜ X) : Continuous (liftEquiv e) := by
  have he (y : X) : liftEquiv e ⁻¹' {outer y} = {outer (e.symm y)} := by
    ext z
    exact (liftEquiv e).eq_symm_apply.symm
  refine continuous_generateFrom_iff.mpr ?_
  rintro s ((⟨U,hU,rfl⟩ | ⟨y,rfl⟩) | ⟨y,rfl⟩)
  · exact isOpen_fst_preimage (hU.preimage e.continuous)
  · change IsOpen (liftEquiv e ⁻¹' {outer y})
    rw [he]
    exact isOpen_singleton_outer _
  · change IsOpen (liftEquiv e ⁻¹' {outer y}ᶜ)
    rw [preimage_compl, he]
    exact isOpen_compl_singleton_outer _

/-- Apply a base homeomorphism on both layers. -/
def liftHomeo (e : X ≃ₜ X) : AlexandroffDuplicate X ≃ₜ AlexandroffDuplicate X :=
  ⟨liftEquiv e, continuous_lift e, continuous_lift e.symm⟩

theorem finiteOrbits [FinitelyManyOrbitsSpace X] :
    FinitelyManyOrbitsSpace (AlexandroffDuplicate X) := by
  obtain ⟨S,hs,he⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp
    (inferInstance : FinitelyManyOrbitsSpace X)
  apply finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
  refine ⟨inner '' S ∪ outer '' S, (hs.image _).union (hs.image _), ?_⟩
  intro p
  induction p using induction with
  | inner x =>
    obtain ⟨s,h,e,rfl⟩ := he x
    exact ⟨_, .inl (mem_image_of_mem _ h), liftHomeo e, rfl⟩
  | outer x =>
    obtain ⟨s,h,e,rfl⟩ := he x
    exact ⟨_, .inr (mem_image_of_mem _ h), liftHomeo e, rfl⟩

theorem reflectHFPP (h : HomeomorphismFixedPointProperty (AlexandroffDuplicate X)) :
    HomeomorphismFixedPointProperty X := by
  refine ⟨fun e ↦ ?_⟩
  obtain ⟨z,hz⟩ := h.out (liftHomeo e)
  exact ⟨fst z, congrArg fst hz⟩

theorem discrete_of_openOrbits (ht : T1Space X)
    (h : OpenOrbitsSpace (AlexandroffDuplicate X)) : DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  obtain ⟨W,hw,hs⟩ := mem_nhds_inner_iff.mp
    ((h.out (inner x)).mem_nhds ⟨Homeomorph.refl _,rfl⟩)
  by_cases hx : ∃ y ∈ W, y ≠ x
  · obtain ⟨y,hy,hne⟩ := hx
    obtain ⟨e,he⟩ := hs (outer y) hy (mt outer_inj.mp hne)
    have hi := (isOpen_singleton_outer y).preimage (e.continuous.comp continuous_inner)
    have heq : (e ∘ inner) ⁻¹' {outer y} = {x} := by
      ext t
      simp [← he]
    rwa [heq] at hi
  push Not at hx
  exact isOpen_iff_mem_nhds.mpr fun y hy ↦ (show y = x from hy).symm ▸
    mem_of_superset hw (fun _ ha ↦ hx _ ha)

end AlexandroffDuplicate

namespace HomeoGroups

/-- Extending all homeomorphisms along an injection detects constraints
on the original action. -/
structure ExtendsAction (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] where
  /-- The injection of points. -/
  i : X → Y
  /-- Injectivity. -/
  inj : Function.Injective i
  /-- A choice of extension. -/
  lift : (X ≃ₜ X) → (Y ≃ₜ Y)
  /-- The extension agrees with the original on the image. -/
  comm : ∀ f : X ≃ₜ X, Function.Semiconj i f (lift f)

namespace ExtendsAction

variable {Y : Type*} [TopologicalSpace Y] (a : ExtendsAction X Y)
include a

theorem injective : Function.Injective a.lift := by
  intro f g h
  ext x
  exact a.inj (((a.comm f) x).trans (h.symm ▸ ((a.comm g) x).symm))

theorem rigid (h : RigidSpace Y) : RigidSpace X := by
  refine ⟨fun f ↦ ?_⟩
  ext x
  exact a.inj (((a.comm f) x).trans (congrArg (fun e : Y ≃ₜ Y ↦ e (a.i x)) (h.out _)))

theorem finiteGroup (h : FiniteHomeomorphismGroup Y) : FiniteHomeomorphismGroup X :=
  have := h.out
  ⟨Finite.of_injective _ a.injective⟩

theorem countableGroup (h : CountableHomeomorphismGroup Y) : CountableHomeomorphismGroup X :=
  have := h.out
  ⟨a.injective.countable⟩

theorem abelian (h : AbelianHomeomorphismGroup Y) : AbelianHomeomorphismGroup X := by
  refine ⟨fun f g ↦ ?_⟩
  ext x
  apply a.inj
  change a.i (g (f x)) = a.i (f (g x))
  rw [a.comm g, a.comm f, a.comm f, a.comm g]
  exact congrArg (fun e : Y ≃ₜ Y ↦ e (a.i x)) (h.out (a.lift f) (a.lift g))

theorem torsion (h : TorsionHomeomorphismGroup Y) : TorsionHomeomorphismGroup X := by
  refine ⟨fun f ↦ ?_⟩
  obtain ⟨n,hn,he⟩ := h.out (a.lift f)
  exact ⟨n,hn,funext fun x ↦ a.inj (((a.comm f).iterate_right n x).trans (congrFun he (a.i x)))⟩

end ExtendsAction

/-- Lifting an action by fixing infinity. -/
def onePointExtension (X : Type*) [TopologicalSpace X] : ExtendsAction X (OnePoint X) :=
  ⟨OnePoint.some,OnePoint.coe_injective,Homeomorph.onePointCongr,fun _ _ ↦ rfl⟩

/-- Lifting an action to the two layers of an Alexandroff duplicate. -/
def duplicateExtension (X : Type*) [TopologicalSpace X] :
    ExtendsAction X (AlexandroffDuplicate X) :=
  ⟨AlexandroffDuplicate.inner,AlexandroffDuplicate.innerEmbedding.injective,
    AlexandroffDuplicate.liftHomeo,fun _ _ ↦ rfl⟩

end HomeoGroups

namespace AlexandroffDuplicate

open Cardinal

omit [TopologicalSpace X] in
private theorem le_duplicate : #X ≤ #(AlexandroffDuplicate X) :=
  mk_le_of_injective (show Function.Injective (inner : X → AlexandroffDuplicate X)
    from fun _ _ h ↦ inner_inj.mp h)

omit [TopologicalSpace X] in
private theorem le_bound {κ : Cardinal} (h : ℵ₀ ≤ κ) :
    #(AlexandroffDuplicate X) ≤ κ ↔ #X ≤ κ := by
  refine ⟨fun he ↦ le_duplicate.trans he,fun hx ↦ ?_⟩
  change #(X × Bool) ≤ κ
  rw [mk_prod, lift_uzero, mk_bool, lift_ofNat]
  exact (mul_le_mul' hx ((show 2 < ℵ₀ from ofNat_lt_aleph0).le.trans h)).trans_eq (mul_eq_self h)

omit [TopologicalSpace X] in
theorem leContinuum_iff : #(AlexandroffDuplicate X) ≤ 𝔠 ↔ #X ≤ 𝔠 :=
  le_bound aleph0_le_continuum

omit [TopologicalSpace X] in
theorem ltContinuum_iff : #(AlexandroffDuplicate X) < 𝔠 ↔ #X < 𝔠 := by
  refine ⟨fun h ↦ le_duplicate.trans_lt h,fun hx ↦ ?_⟩
  exact (le_bound (X := X) (κ := max ℵ₀ (#X)) (le_max_left _ _)).mpr
    (le_max_right _ _) |>.trans_lt (max_lt aleph0_lt_continuum hx)

omit [TopologicalSpace X] in
theorem eqContinuum_iff : #(AlexandroffDuplicate X) = 𝔠 ↔ #X = 𝔠 := by
  rw [le_antisymm_iff,le_antisymm_iff (a := #X), leContinuum_iff,
    ← not_lt (a := #(AlexandroffDuplicate X)), ltContinuum_iff,not_lt]

omit [TopologicalSpace X] in
theorem lePowerContinuum_iff : #(AlexandroffDuplicate X) ≤ 2 ^ 𝔠 ↔ #X ≤ 2 ^ 𝔠 :=
  le_bound (aleph0_le_continuum.trans (cantor _).le)

end AlexandroffDuplicate

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.CompactOrbitExamples
section _Consolidated_004

/-!
# Examples of finite orbit counts

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample.HomeoGroups

theorem arensFort_almostDiscrete : AlmostDiscreteSpace ArensFort := by
  refine ⟨ArensFort.basePoint, ?_, fun _ h ↦ ArensFort.isOpen_singleton_of_ne h⟩
  intro ho
  obtain ⟨x,hx,hc⟩ := mem_closure_iff.mp ArensFort.basePoint_mem_closure_compl _ ho rfl
  exact hc hx

theorem fortTwoToC_almostDiscrete : AlmostDiscreteSpace FortTwoToC.Space := by
  have : Infinite (WithDiscreteTopology (Set ℝ)) :=
    Infinite.of_injective _ (WithTopology.equiv (Set ℝ) ⊥).symm.injective
  exact FortSpaces.almostDiscreteSpace

theorem sequence_finiteOrbits :
    FinitelyManyOrbitsSpace (OnePoint (OnePoint SequentialFan × ℕ)) := by
  have : FinitelyManyOrbitsSpace SequentialFan := finite_orbits_of_almostDiscrete
  have : FinitelyManyOrbitsSpace (OnePoint SequentialFan) := OnePointActions.finiteOrbits
  have : FinitelyManyOrbitsSpace ℕ :=
    finite_orbits_of_finite_exceptions ∅ finite_empty fun _ _ ↦ isOpen_discrete _
  have : FinitelyManyOrbitsSpace (OnePoint SequentialFan × ℕ) := prod_finitelyManyOrbits
  exact OnePointActions.finiteOrbits

end TopologyByExample.HomeoGroups

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.CorkscrewTreeHomeoFixed
section _Consolidated_005

/-!
# Fixed points of homeomorphisms of ultrafilter corkscrew trees

A prescribed ordinary point can be excluded by collapsing a clopen neighbourhood
of it to the lower end of its chart. This leaves the upper boundary unchanged,
so the same ultrafilter limit still gives connectedness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Filter Topology
open TopologyByExample.UltrafilterCorkscrew
open TopologyByExample.UltrafilterCorkscrew.HalfCorkscrew

namespace TopologyByExample.UltrafilterCorkscrewTree

variable {B : Type}

private def apexRoot : UltrafilterCorkscrewTree B → ℕ
  | .apex n => n
  | .base _ => 0
  | .child w _ => apexRoot w

variable [TopologicalSpace B]

private theorem reroute (w x : UltrafilterCorkscrewTree B) :
    ∃ φ : HalfCorkscrew → UltrafilterCorkscrewTree B, Continuous φ ∧ φ .neg = w ∧
      (∀ n, φ (topPt n) = apex n) ∧
      ∀ r : HalfCorkscrew.Ord, φ r.val = w ∨ (φ r.val = child w r ∧ child w r ≠ x) := by
  classical
  by_cases h : ∃ r, child w r = x
  · obtain ⟨r, rfl⟩ := h
    have hmem : r.val ∈ (topPts univ)ᶜ := by
      rintro ⟨n, _, he⟩
      exact r.property.2 n he.symm
    obtain ⟨W, hW, hr, hsub, hneg⟩ := exists_isClopen_subset_of_ne_neg r.property.1
      (isClosed_topPts univ).isOpen_compl hmem
    refine ⟨W.piecewise (fun _ ↦ w) (copy w), ?_, ?_, ?_, ?_⟩
    · exact Continuous.piecewise (by simp [hW.frontier_eq]) continuous_const (continuous_copy w)
    · rw [piecewise_eq_of_notMem _ _ _ hneg, copy_neg]
    · intro n
      have hn : topPt n ∉ W := fun h ↦ hsub h ⟨n, trivial, rfl⟩
      rw [piecewise_eq_of_notMem _ _ _ hn, copy_topPt]
    · intro q
      by_cases hq : q.val ∈ W
      · exact Or.inl (piecewise_eq_of_mem _ _ _ hq)
      · refine Or.inr ⟨?_, fun he ↦ ?_⟩
        · rw [piecewise_eq_of_notMem _ _ _ hq, copy_ord]
        · cases he
          exact hq hr
  · exact ⟨copy w, continuous_copy w, copy_neg w, copy_topPt w,
      fun r ↦ Or.inr ⟨copy_ord w r, fun he ↦ h ⟨r, he⟩⟩⟩

/-- Over a totally disconnected seed, every homeomorphism of the ultrafilter corkscrew
tree has a fixed point. -/
theorem homeomorphismFixedPointProperty [TotallyDisconnectedSpace B] :
    HomeomorphismFixedPointProperty (UltrafilterCorkscrewTree B) := by
  classical
  apply TreeFixedPoint.of_pruning apex apexRoot apex_injective
    (fun _ hD ↦ isTotallyDisconnected_compl_apex hD)
  intro D hD u hu
  let S := {w : UltrafilterCorkscrewTree B | apexRoot w ∈ D ∧ w ≠ u (apexRoot w)}
  have hmem (n : ℕ) (hn : n ∈ D) : apex n ∈ S := ⟨hn, (hu n).symm⟩
  refine ⟨S, isPreconnected_iff_preconnectedSpace.mpr ?_, hmem, fun _ h ↦ h⟩
  have hSC : StronglyConnectedSpace S := by
    refine ⟨fun f x y ↦ ?_⟩
    have hlim (w : S) :
        Tendsto (fun n : ℕ ↦ if hn : n ∈ D then f ⟨apex n, hmem n hn⟩ else 0)
          (freeU : Filter ℕ) (𝓝 (f w)) := by
      obtain ⟨g, hg, hneg, htop, hchild⟩ := reroute w.val (u (apexRoot w.val))
      let φ : {z : HalfCorkscrew // ∀ n, z = topPt n → n ∈ D} → S :=
        fun z ↦ ⟨g z.val, by
          rcases halfCorkscrew_cases z.val with hz | ⟨n, hz⟩ | ⟨q, hz⟩
          · rw [hz, hneg]
            exact w.property
          · rw [hz, htop]
            exact hmem n (z.property n hz)
          · rw [hz]
            rcases hchild q with he | ⟨he, hne⟩
            · rw [he]
              exact w.property
            · rw [he]
              exact ⟨w.property.1, hne⟩⟩
      have hφ : Continuous φ := (hg.comp continuous_subtypeVal).subtype_mk _
      have ht := tendsto_topPt_of_continuous hD (f.continuous.comp hφ)
      refine (ht.congr fun n ↦ ?_).trans (by
        have : φ ⟨.neg, fun n h ↦ (topPt_ne_neg n h.symm).elim⟩ = w := Subtype.ext hneg
        rw [Function.comp_apply, this])
      by_cases hn : n ∈ D
      · simp only [Function.comp_apply, dite_eq_left hn]
        exact congrArg f (Subtype.ext (htop n))
      · simp only [dite_eq_right hn]
    exact tendsto_nhds_unique (hlim x) (hlim y)
  infer_instance

end TopologyByExample.UltrafilterCorkscrewTree

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.FewOrbitActions
section _Consolidated_006

/-!
# Finite orbit spaces with countably many homeomorphisms

In a crowded open set, each nonempty clopen piece contains two points of
the same orbit. Swapping such points in locally finite disjoint pieces
permits a diagonal argument against any enumeration of homeomorphisms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set Filter Topology Function OpenProblems.Solutions.ClopenTranslationSwap

variable {X : Type*} [TopologicalSpace X]

variable [T2Space X] [ZeroDimensionalSpace X] [FinitelyManyOrbitsSpace X]

private theorem move_in_open (U : Set X) (ho : IsOpen U) (hne : U.Nonempty)
    (hn : ∀ x ∈ U, ¬ IsOpen ({x} : Set X)) (g : X ≃ₜ X) :
    ∃ f : X ≃ₜ X, (∀ x, x ∉ U → f x = x) ∧ ∃ x ∈ U, f x ≠ g x := by
  obtain ⟨z, hz⟩ := hne
  obtain ⟨V, hV, hzV, sub⟩ := exists_isClopen_mem_of_isOpen ho hz
  have hf : ¬ Finite V := by
    intro h
    have hc := (Set.toFinite (V \ {z})).isClosed
    have he : V ∩ (V \ {z})ᶜ = {z} := by ext; simp; grind
    exact hn z hz (he ▸ hV.isOpen.inter hc.isOpen_compl)
  have := FinitelyManyOrbitsSpace.out (X := X)
  let q : V → Quotient (homeoOrbitSetoid X) := fun x ↦ Quotient.mk _ x.val
  have hi : ¬ Injective q := fun h ↦ hf (Finite.of_injective _ h)
  unfold Injective at hi
  push Not at hi
  obtain ⟨⟨x, hx⟩, ⟨y, hy⟩, heq, hne⟩ := hi
  have hyx : y ≠ x := fun h ↦ hne (Subtype.ext h.symm)
  obtain ⟨e, hxy⟩ := Quotient.exact heq
  change e x = y at hxy
  by_cases he : g x = x
  · obtain ⟨A, hA, hxA, hyA⟩ := exists_isClopen_mem_of_isOpen
      (isClosed_singleton (X := X) (x := y)).isOpen_compl (show x ∈ ({y} : Set X)ᶜ from hyx.symm)
    have hyA : y ∉ A := fun h ↦ hyA h rfl
    let B := V ∩ A ∩ e ⁻¹' (V ∩ Aᶜ)
    have hB : IsClopen B := (hV.inter hA).inter ((hV.inter hA.compl).preimage e.continuous)
    have hxB : x ∈ B := ⟨⟨hx, hxA⟩, show e x ∈ V ∩ Aᶜ by rw [hxy]; exact ⟨hy, hyA⟩⟩
    have dis : ∀ z ∈ B, e z ∉ B := fun _ hz hz' ↦ hz.2.2 hz'.1.2
    refine ⟨clopenSwap e B hB dis, ?_, x, sub hx, ?_⟩
    · intro z hz
      apply clopenSwap_apply_of_not_mem
      · exact fun h ↦ hz (sub h.1.1)
      · exact fun h ↦ hz (sub (e.apply_symm_apply z ▸ (show e (e.symm z) ∈ V from h.2.1)))
    · rw [clopenSwap_apply_of_mem _ _ _ _ hxB, hxy, he]
      exact hyx
  · exact ⟨Homeomorph.refl X, fun _ _ ↦ rfl, x, sub hx, Ne.symm he⟩

/-- Finitely many isolated points suffice when the space has only finitely many orbits. -/
theorem finite_of_few_isolated [CountableHomeomorphismGroup X]
    (hf : {x : X | IsOpen ({x} : Set X)}.Finite) : Finite X := by
  have := countableHomeo_finitelyManyOrbits_countable (X := X)
  by_contra hinf
  let W := {x : X | IsOpen ({x} : Set X)}ᶜ
  have hne : W.Nonempty := by
    by_contra he
    have hu : {x : X | IsOpen ({x} : Set X)} = univ :=
      eq_univ_of_forall fun x ↦ by_contra fun h ↦ he ⟨x, h⟩
    exact hinf (finite_univ_iff.mp (hu ▸ hf))
  obtain ⟨U, hd, hl, hu⟩ := exists_locally_finite_pieces W hf.isClosed.isOpen_compl
    hne (fun _ hx ↦ hx)
  have := CountableHomeomorphismGroup.out (X := X)
  obtain ⟨e, he⟩ := exists_surjective_nat (X ≃ₜ X)
  choose f hfix hdiff using fun n ↦ move_in_open (U n) (hu n).1 (hu n).2.1
    (fun _ hx ↦ (hu n).2.2 hx) (e n)
  obtain ⟨g, hg⟩ := exists_locally_finite_patch U hd hl f hfix
  obtain ⟨n, rfl⟩ := he g
  obtain ⟨x, hx, hne⟩ := hdiff n
  exact hne (hg n hx).symm

/-- A zero-dimensional Hausdorff space with finitely many orbits and countably many
homeomorphisms is finite. -/
theorem finite_of_zeroDimensional_fewOrbits
    [CountableHomeomorphismGroup X] : Finite X := by
  have := countableHomeo_finitelyManyOrbits_countable (X := X)
  exact finite_of_few_isolated finite_isolated_of_countable_countableHomeomorphismGroup

end TopologyByExample.HomeoGroups

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.KTwoHausdorffCompactOpenBasis
section _Consolidated_007

/-!
# KC spaces with compact neighbourhoods; the depth construction

A KC space in which every point has a neighbourhood base of compact sets (in particular one with a
basis of compact open sets) is Hausdorff. A `k₂`-Hausdorff space with a basis of compact open sets,
in which the complement of some point is Hausdorff, is Hausdorff: the argument builds, from a point
`p` and a point `q` inseparable from it, two continuous maps on a compact Hausdorff space whose
coincidence set is not closed (`not_kTwoHausdorff_of_depth`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample.SatP

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A KC space with a neighbourhood base of compact sets is Hausdorff: a compact neighbourhood of
`x` missing `y` is closed, so its interior and complement separate the two points. -/
theorem t2_of_kc_locallyCompact [KCSpace X] [LocallyCompactSpace X] : T2Space X := by
  have := uniqueSequentialLimitsSpace_of_kcSpace (X := X)
  have h1 : T1Space X := t1Space_of_uniqueSequentialLimitsSpace (X := X)
  refine t2Space_iff_disjoint_nhds.2 fun x y hxy => ?_
  obtain ⟨K, hK, hKsub, hKc⟩ := local_compact_nhds (isOpen_compl_singleton.mem_nhds hxy)
  have hcl : IsClosed K := KCSpace.isClosed_of_isCompact K hKc
  refine Filter.disjoint_iff.2 ⟨K, hK, Kᶜ, hcl.isOpen_compl.mem_nhds ?_, disjoint_compl_right⟩
  intro hyK
  exact hKsub hyK rfl

/-- A space with a basis of compact open sets is locally compact. -/
theorem locallyCompact_of_prespectral [PrespectralSpace X] : LocallyCompactSpace X where
  local_compact_nhds x n hn := by
    obtain ⟨U, hUn, hU, hxU⟩ := mem_nhds_iff.1 hn
    obtain ⟨K, ⟨hKopen, hKcomp⟩, hxK, hKU⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hxU hU
    exact ⟨K, hKopen.mem_nhds hxK, hKU.trans hUn, hKcomp⟩

/-- A KC space with a basis of compact open sets is Hausdorff. -/
theorem t2_of_kc_prespectral [PrespectralSpace X] [KCSpace X] : T2Space X := by
  have := locallyCompact_of_prespectral (X := X)
  exact t2_of_kc_locallyCompact

section Depth

/-- **The depth construction.** Let `X` be `T₁`, let `C` be a compact Hausdorff neighbourhood of `q`
not containing `p`, and let `p` have a neighbourhood base `{p} ∪ O`, `O` in a filter base `𝒪` of
subsets of `X \ {p}` such that each `O \ O'` (for `O' ⊆ O`) is closed in `X \ {p}`. If `p` and `q`
are inseparable then `X` is not `k₂`-Hausdorff. The two maps are the projection of the closure `M`
of the graph of `w ↦ (O ↦ [w ∈ O])` in `C × 2^𝒪`, and the same map with the points that lie in
every `O` sent to `p`; they agree off the nonempty, nowhere dense closed set of such points. -/
theorem not_kTwoHausdorff_of_depth [T1Space X] {p q : X} {C : Set X} (hCc : IsCompact C)
    [T2Space C] (hCq : C ∈ 𝓝 q) (hpC : p ∉ C) {𝒪 : Set (Set X)}
    (hmem : ∀ O ∈ 𝒪, insert p O ∈ 𝓝 p) (hbase : ∀ N ∈ 𝓝 p, ∃ O ∈ 𝒪, insert p O ⊆ N)
    (hdir : ∀ O₁ ∈ 𝒪, ∀ O₂ ∈ 𝒪, ∃ O₃ ∈ 𝒪, O₃ ⊆ O₁ ∩ O₂)
    (hclosed : ∀ O ∈ 𝒪, ∀ O' ∈ 𝒪, O' ⊆ O → ∀ w, w ≠ p → w ∈ closure (O \ O') → w ∈ O \ O')
    (hinsep : ∀ N ∈ 𝓝 p, ∀ N' ∈ 𝓝 q, (N ∩ N').Nonempty) :
    ¬ CompactTests.KTwoHausdorff X := by
  intro hk
  classical
  have : CompactSpace C := isCompact_iff_compactSpace.1 hCc
  let D : C → (↥𝒪 → Bool) := fun w O => decide (w.val ∈ O.val)
  let e : C → C × (↥𝒪 → Bool) := fun w => (w, D w)
  let M : Set (C × (↥𝒪 → Bool)) := closure (range e)
  have : CompactSpace M := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  have hcoord : ∀ O : ↥𝒪, Continuous (fun m : M => m.val.2 O) := fun O =>
    (continuous_apply O).comp (continuous_snd.comp continuous_subtypeVal)
  have hcoord' : ∀ O : ↥𝒪, Continuous (fun z : C × (↥𝒪 → Bool) => z.2 O) := fun O =>
    (continuous_apply O).comp continuous_snd
  let g : M → X := fun m => m.val.1.val
  have hg : Continuous g :=
    continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal)
  let Z : Set M := {m | ∀ O : ↥𝒪, m.val.2 O = true}
  have hZc : IsClosed Z := by
    have : Z = ⋂ O : ↥𝒪, {m : M | m.val.2 O = true} := by ext m; simp [Z]
    rw [this]
    exact isClosed_iInter fun O => (isClosed_discrete ({true} : Set Bool)).preimage (hcoord O)
  have hpne : ∀ w : C, w.val ≠ p := fun w h => hpC (h ▸ w.property)
  -- monotonicity on the closure of the graph
  have hmono : ∀ O₁ O₂ : ↥𝒪, O₁.val ⊆ O₂.val → ∀ m : M, m.val.2 O₁ = true → m.val.2 O₂ = true := by
    intro O₁ O₂ h m h1
    have hS : IsClosed {z : C × (↥𝒪 → Bool) | z.2 O₁ = false ∨ z.2 O₂ = true} :=
      ((isClosed_discrete ({false} : Set Bool)).preimage (hcoord' O₁)).union
        ((isClosed_discrete ({true} : Set Bool)).preimage (hcoord' O₂))
    have hsub : range e ⊆ {z : C × (↥𝒪 → Bool) | z.2 O₁ = false ∨ z.2 O₂ = true} := by
      rintro _ ⟨c, rfl⟩
      by_cases hc : c.val ∈ O₁.val
      · right; simpa [e, D] using h hc
      · left; simpa [e, D] using hc
    rcases closure_minimal hsub hS m.property with h2 | h2
    · rw [h1] at h2; exact absurd h2 (by simp)
    · exact h2
  -- the point (q, 1)
  have hqC : q ∈ C := mem_of_mem_nhds hCq
  have hq0 : ((⟨q, hqC⟩ : C), fun _ => true) ∈ M := by
    refine mem_closure_iff_nhds.2 fun s hs => ?_
    rw [nhds_prod_eq, Filter.mem_prod_iff] at hs
    obtain ⟨t₁, ht₁, t₂, ht₂, hts⟩ := hs
    rw [nhds_pi, Filter.mem_pi'] at ht₂
    obtain ⟨J, t, ht, hJ⟩ := ht₂
    obtain ⟨u, hu, hut⟩ := mem_nhds_subtype _ _ _ |>.1 ht₁
    have hN : (⋂ O ∈ J, insert p O.val) ∈ 𝓝 p :=
      (Filter.biInter_finset_mem J).2 fun O _ => hmem O.val O.property
    obtain ⟨w, hwN, hwu, hwC⟩ := hinsep _ hN (u ∩ C) (inter_mem hu hCq)
    refine ⟨e ⟨w, hwC⟩, hts ⟨hut hwu, hJ ?_⟩, ⟨_, rfl⟩⟩
    intro O hO
    have hO' : O ∈ J := by simpa using hO
    have hwO : w ∈ O.val := by
      have := mem_iInter₂.1 hwN O hO'
      exact this.resolve_left (hpne ⟨w, hwC⟩)
    have : D ⟨w, hwC⟩ O = true := by simpa [D] using hwO
    rw [show e ⟨w, hwC⟩ = (⟨w, hwC⟩, D ⟨w, hwC⟩) from rfl]
    simp only
    rw [this]
    exact mem_of_mem_nhds (ht O)
  -- the graph misses Z
  have hgraph : ∀ c : C, ¬ ∀ O : ↥𝒪, D c O = true := by
    intro c hc
    obtain ⟨O, hO, hON⟩ := hbase {c.val}ᶜ (isOpen_compl_singleton.mem_nhds (hpne c).symm)
    have := hc ⟨O, hO⟩
    simp only [D, decide_eq_true_eq] at this
    exact hON (mem_insert_of_mem _ this) rfl
  let f : M → X := fun m => if m ∈ Z then p else g m
  have hf : Continuous f := by
    refine continuous_iff_continuousAt.2 fun m => ?_
    by_cases hm : m ∈ Z
    · have hfm : f m = p := by simp [f, hm]
      rw [ContinuousAt, hfm]
      refine Filter.tendsto_def.2 fun N hN => ?_
      obtain ⟨O, hO, hON⟩ := hbase N hN
      have hS : {m' : M | m'.val.2 ⟨O, hO⟩ = true} ∈ 𝓝 m :=
        ((isOpen_discrete ({true} : Set Bool)).preimage (hcoord ⟨O, hO⟩)).mem_nhds (hm _)
      refine Filter.mem_of_superset hS fun m' hm'S => ?_
      change f m' ∈ N
      by_cases hm'Z : m' ∈ Z
      · rw [show f m' = p from by simp [f, hm'Z]]; exact hON (mem_insert _ _)
      · rw [show f m' = g m' from by simp [f, hm'Z]]
        simp only [Z, mem_ofPred_eq, not_forall, Bool.not_eq_true] at hm'Z
        obtain ⟨O₂, hO₂⟩ := hm'Z
        obtain ⟨O₃, hO₃, hO₃sub⟩ := hdir O hO O₂.val O₂.property
        have h3 : m'.val.2 ⟨O₃, hO₃⟩ = false := by
          by_contra hne
          have := hmono ⟨O₃, hO₃⟩ O₂ (hO₃sub.trans inter_subset_right) m'
            (by simpa using hne)
          rw [hO₂] at this; exact absurd this (by simp)
        let A : Set C := {c | c.val ∈ O ∧ c.val ∉ O₃}
        have hT : IsOpen {z : C × (↥𝒪 → Bool) | z.2 ⟨O, hO⟩ = true ∧ z.2 ⟨O₃, hO₃⟩ = false} :=
          ((isOpen_discrete ({true} : Set Bool)).preimage (hcoord' ⟨O, hO⟩)).inter
            ((isOpen_discrete ({false} : Set Bool)).preimage (hcoord' ⟨O₃, hO₃⟩))
        have hwA : m'.val.1 ∈ closure A := by
          refine mem_closure_iff.2 fun V hV hwV => ?_
          obtain ⟨z, ⟨hzV, hzT⟩, c, rfl⟩ := mem_closure_iff.1 m'.property _
            ((hV.preimage continuous_fst).inter hT) ⟨hwV, hm'S, h3⟩
          refine ⟨c, hzV, ?_, ?_⟩
          · simpa [e, D] using hzT.1
          · simpa [e, D] using hzT.2
        have hwX : m'.val.1.val ∈ closure (O \ O₃) :=
          map_mem_closure continuous_subtypeVal hwA fun c hc => hc
        have := hclosed O hO O₃ hO₃ (hO₃sub.trans inter_subset_left) _ (hpne _) hwX
        exact hON (mem_insert_of_mem _ this.1)
    · have hev : f =ᶠ[𝓝 m] g :=
        Filter.eventuallyEq_of_mem (hZc.isOpen_compl.mem_nhds hm) fun m' hm' => by
          simp [f, show m' ∉ Z from hm']
      exact hg.continuousAt.congr hev.symm
  have hcl := hk.out M f g hf hg
  have hEq : {m : M | f m = g m} = Zᶜ := by
    ext m
    by_cases hm : m ∈ Z
    · simp only [mem_ofPred_eq, mem_compl_iff, hm, not_true_eq_false, iff_false]
      rw [show f m = p from by simp [f, hm]]
      exact fun h => hpne m.val.1 h.symm
    · simp only [mem_ofPred_eq, mem_compl_iff, hm, not_false_eq_true, iff_true]
      exact by simp [f, hm]
  rw [hEq, isClosed_compl_iff] at hcl
  have hm0 : (⟨((⟨q, hqC⟩ : C), fun _ => true), hq0⟩ : M) ∈ Z := fun _ => rfl
  obtain ⟨t, ht, htZ⟩ := Topology.IsInducing.subtypeVal.isOpen_iff.1 hcl
  have hm0t : ((⟨q, hqC⟩ : C), fun _ => (true : Bool)) ∈ t := by
    have : (⟨((⟨q, hqC⟩ : C), fun _ => true), hq0⟩ : M) ∈ Subtype.val ⁻¹' t := htZ ▸ hm0
    exact this
  obtain ⟨z, hzt, c, rfl⟩ := mem_closure_iff.1 hq0 t ht hm0t
  have hcZ : (⟨e c, subset_closure ⟨c, rfl⟩⟩ : M) ∈ Z := by
    rw [← htZ]; exact hzt
  exact hgraph c fun O => hcZ O

/-- In a space whose complement of `p` is Hausdorff, a point other than `p` in the closure of a
compact set missing `p` lies in that set. -/
theorem mem_of_mem_closure_of_isCompact {p w : X} [T2Space ↥({p}ᶜ : Set X)] {S : Set X}
    (hS : IsCompact S) (hSp : S ⊆ {p}ᶜ) (hw : w ≠ p) (hwS : w ∈ closure S) : w ∈ S := by
  have hS' : IsCompact (Subtype.val ⁻¹' S : Set ↥({p}ᶜ : Set X)) := by
    rw [Topology.IsInducing.subtypeVal.isCompact_iff, Subtype.image_preimage_coe,
      inter_eq_right.2 hSp]
    exact hS
  have hcl := hS'.isClosed
  have hw' : (⟨w, hw⟩ : ↥({p}ᶜ : Set X)) ∈ closure (Subtype.val ⁻¹' S : Set ↥({p}ᶜ : Set X)) := by
    rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image, mem_preimage,
      Subtype.image_preimage_coe, inter_eq_right.2 hSp]
    exact hwS
  rw [hcl.closure_eq] at hw'
  exact hw'

/-- A `k₂`-Hausdorff space with a basis of compact open sets in which the complement of some
point is Hausdorff is Hausdorff. -/
theorem t2_of_kTwoHausdorff_prespectral [CompactTests.KTwoHausdorff X] [PrespectralSpace X]
    (p : X) (hp : T2Space ↥({p}ᶜ : Set X)) : T2Space X := by
  have hT1 : T1Space X := by
    have := CompactTests.k2h_us (X := X)
    exact t1Space_of_uniqueSequentialLimitsSpace
  have hbasis : ∀ {x : X} {W : Set X}, IsOpen W → x ∈ W →
      ∃ V, IsOpen V ∧ IsCompact V ∧ x ∈ V ∧ V ⊆ W := by
    intro x W hW hx
    obtain ⟨K, ⟨hKo, hKc⟩, hxK, hKW⟩ :=
      PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open hx hW
    exact ⟨K, hKo, hKc, hxK, hKW⟩
  have key : ∀ q : X, q ≠ p → ¬ ∀ N ∈ 𝓝 p, ∀ N' ∈ 𝓝 q, (N ∩ N').Nonempty := by
    intro q hq hinsep
    obtain ⟨U, hUo, hUc, hqU, hUsub⟩ :=
      hbasis isOpen_compl_singleton (show q ∈ ({p}ᶜ : Set X) from hq)
    have : T2Space ↥U := (Topology.IsEmbedding.inclusion hUsub).t2Space
    let 𝒪 : Set (Set X) := {O | ∃ V, IsOpen V ∧ IsCompact V ∧ p ∈ V ∧ O = V \ {p}}
    refine not_kTwoHausdorff_of_depth (p := p) (q := q) (C := U) (𝒪 := 𝒪) hUc
      (hUo.mem_nhds hqU) (fun h => hUsub h rfl) ?_ ?_ ?_ ?_ hinsep inferInstance
    · rintro _ ⟨V, hVo, -, hpV, rfl⟩
      rw [insert_sdiff_singleton, insert_eq_of_mem hpV]
      exact hVo.mem_nhds hpV
    · intro N hN
      obtain ⟨W, hWN, hWo, hpW⟩ := mem_nhds_iff.1 hN
      obtain ⟨V, hVo, hVc, hpV, hVW⟩ := hbasis hWo hpW
      refine ⟨V \ {p}, ⟨V, hVo, hVc, hpV, rfl⟩, ?_⟩
      rw [insert_sdiff_singleton, insert_eq_of_mem hpV]
      exact hVW.trans hWN
    · rintro _ ⟨V₁, hV₁o, -, hpV₁, rfl⟩ _ ⟨V₂, hV₂o, -, hpV₂, rfl⟩
      obtain ⟨V, hVo, hVc, hpV, hV⟩ := hbasis (hV₁o.inter hV₂o) ⟨hpV₁, hpV₂⟩
      exact ⟨V \ {p}, ⟨V, hVo, hVc, hpV, rfl⟩,
        fun x hx => ⟨⟨(hV hx.1).1, hx.2⟩, ⟨(hV hx.1).2, hx.2⟩⟩⟩
    · rintro _ ⟨V, hVo, hVc, hpV, rfl⟩ _ ⟨V', hV'o, -, hpV', rfl⟩ hsub w hwp hw
      have hdiff : (V \ {p}) \ (V' \ {p}) = V \ V' := by
        ext x
        constructor
        · rintro ⟨⟨hxV, hxp⟩, hx'⟩
          exact ⟨hxV, fun h => hx' ⟨h, hxp⟩⟩
        · rintro ⟨hxV, hxV'⟩
          exact ⟨⟨hxV, fun h => hxV' (h ▸ hpV')⟩, fun h => hxV' h.1⟩
      rw [hdiff] at hw ⊢
      exact mem_of_mem_closure_of_isCompact (hVc.diff hV'o)
        (fun x hx h => hx.2 (by rw [mem_singleton_iff.1 h]; exact hpV')) hwp hw
  refine t2Space_iff_disjoint_nhds.2 fun a b hab => ?_
  by_contra hnd
  have hinsep : ∀ N ∈ 𝓝 a, ∀ N' ∈ 𝓝 b, (N ∩ N').Nonempty := by
    intro N hN N' hN'
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    exact hnd (Filter.disjoint_iff.2 ⟨N, hN, N', hN', Set.disjoint_iff_inter_eq_empty.2 h⟩)
  by_cases ha : a = p
  · subst ha
    exact key b hab.symm hinsep
  by_cases hb : b = p
  · subst hb
    exact key a ha fun N hN N' hN' => by rw [inter_comm]; exact hinsep N' hN' N hN
  have hHo : IsOpen ({p}ᶜ : Set X) := isOpen_compl_singleton
  obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ :=
    t2_separation (X := ↥({p}ᶜ : Set X)) (x := ⟨a, ha⟩) (y := ⟨b, hb⟩)
      (fun h => hab (congrArg Subtype.val h))
  obtain ⟨z, hzU, hzV⟩ := hinsep (Subtype.val '' U)
    ((hHo.isOpenMap_subtypeVal U hU).mem_nhds ⟨_, haU, rfl⟩) (Subtype.val '' V)
    ((hHo.isOpenMap_subtypeVal V hV).mem_nhds ⟨_, hbV, rfl⟩)
  obtain ⟨u, huU, rfl⟩ := hzU
  obtain ⟨v, hvV, hv⟩ := hzV
  have := Subtype.ext hv
  subst this
  exact Set.disjoint_left.1 hUV huU hvV

end Depth

end TopologyByExample.SatP

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.LinearHomeomorphisms
section _Consolidated_008

/-!
# Affine homeomorphisms of real topological vector spaces

A real topological vector space whose continuous linear functionals separate points is strongly
2-homogeneous: given distinct points `x₁, x₂` and distinct points `y₁, y₂`, a continuous linear
automorphism `A` with `A (x₂ - x₁) = y₂ - y₁` exists, and `z ↦ y₁ + A (z - x₁)` is the required
homeomorphism. We also record the structure of a real topological vector space with separating
dual on `RealDirectSum`, whose coordinate functionals are continuous.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.LinearHomeomorphisms

open TopologyByExample

/-- A real topological vector space with separating dual is strongly 2-homogeneous: the affine
map `z ↦ y₁ + A (z - x₁)`, with `A` a continuous linear automorphism sending `x₂ - x₁` to
`y₂ - y₁`, is a homeomorphism sending `x₁ ↦ y₁` and `x₂ ↦ y₂`. -/
theorem stronglyTwoHomogeneousSpace_of_separatingDual (E : Type*) [AddCommGroup E] [Module ℝ E]
    [TopologicalSpace E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E] [SeparatingDual ℝ E] :
    StronglyTwoHomogeneousSpace E := by
  refine ⟨fun x₁ x₂ y₁ y₂ hx hy ↦ ?_⟩
  obtain ⟨A, hA⟩ := SeparatingDual.exists_continuousLinearEquiv_apply_eq (R := ℝ)
    (sub_ne_zero.mpr hx.symm) (sub_ne_zero.mpr hy.symm)
  refine ⟨((Homeomorph.subRight x₁).trans A.toHomeomorph).trans (Homeomorph.addLeft y₁), ?_, ?_⟩
  · simp
  · simp [hA]

namespace RealDirectSum

/-- Scalar multiplication on `RealDirectSum` is jointly continuous. -/
instance instContinuousSMul : ContinuousSMul ℝ RealDirectSum :=
  ⟨TopologyByExample.RealDirectSum.continuous_smul⟩

/-- The `k`-th coordinate functional on `RealDirectSum`, as a continuous linear map. -/
noncomputable def evalCLM (k : ℕ) : RealDirectSum →L[ℝ] ℝ where
  toFun x := x k
  map_add' x y := TopologyByExample.RealDirectSum.add_apply x y k
  map_smul' c x := TopologyByExample.RealDirectSum.smul_apply c x k
  cont := TopologyByExample.RealDirectSum.continuous_eval k

/-- The coordinate functionals separate the points of `RealDirectSum`. -/
instance instSeparatingDual : SeparatingDual ℝ RealDirectSum := by
  refine ⟨fun x hx ↦ ?_⟩
  by_contra h
  push Not at h
  exact hx (TopologyByExample.RealDirectSum.ext fun k ↦ by
    rw [TopologyByExample.RealDirectSum.zero_apply]; exact h (evalCLM k))

end RealDirectSum

end TopologyByExample.OpenProblems.Solutions.LinearHomeomorphisms

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.MetricOrbitCounts
section _Consolidated_009

/-!
# Finitely many orbits in compact metric examples

Inversion identifies the punctured earring with countably many real lines.
The closure of the fourteen-set example decomposes into a convergent sequence,
one point and three compact intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Function
open scoped OnePoint

namespace TopologyByExample.HomeoGroups

private theorem nat_homogeneous : HomogeneousSpace ℕ := by
  refine ⟨fun a b ↦ ⟨(Equiv.swap a b).toHomeomorphOfContinuousOpen
    continuous_of_discreteTopology (fun s _ ↦ isOpen_discrete _),?_⟩⟩
  exact Equiv.swap_apply_left a b

open Earring

private noncomputable def circles (p : ℕ × ℝ) : HawaiianEarring :=
  ⟨lineMap p.1 p.2,mem_iUnion.mpr ⟨p.1,lineMap_mem_circle _ _⟩⟩

private theorem inv_circles (p : ℕ × ℝ) :
    inversion (circles p).val = (((p.1 : ℝ) + 1) / 2,p.2) :=
  inversion_inversion (fun h ↦ by
    have he : ((p.1 : ℝ) + 1) / 2 = 0 := congrArg Prod.fst h
    exact (by positivity : 0 < ((p.1 : ℝ) + 1) / 2).ne' he)

private theorem circles_range : range circles = {HawaiianEarring.origin}ᶜ := by
  ext x
  constructor
  · rintro ⟨p,rfl⟩ he
    have h := inv_circles p
    rw [he] at h
    have h0 : 0 = ((p.1 : ℝ) + 1) / 2 := by
      simpa [HawaiianEarring.origin,inversion] using congrArg Prod.fst h
    exact (by positivity : 0 < ((p.1 : ℝ) + 1) / 2).ne h0
  · intro hx
    obtain ⟨n,hn⟩ := mem_iUnion.mp x.property
    exact ⟨(n,(inversion x.val).2),Subtype.ext (eq_lineMap hn
      (fun h ↦ hx (Subtype.ext h))).symm⟩

private theorem circles_embedding : IsEmbedding circles := by
  let P : Set HawaiianEarring := {HawaiianEarring.origin}ᶜ
  let f : ℕ × ℝ → P := fun p ↦ ⟨circles p,circles_range.subset (mem_range_self p)⟩
  have hf : Continuous f := by
    apply Continuous.subtype_mk
    apply Continuous.subtype_mk
    apply continuous_iff_continuousAt.mpr
    intro p
    have h : (((p.1 : ℝ) + 1) / 2,p.2) ≠ (0,0) := fun he ↦
      (by positivity : 0 < ((p.1 : ℝ) + 1) / 2).ne' (congrArg Prod.fst he)
    exact (continuousAt_inversion h).comp (f := fun z : ℕ × ℝ ↦ (((z.1 : ℝ) + 1) / 2,z.2))
      (((continuous_of_discreteTopology (f := fun n : ℕ ↦ ((n : ℝ) + 1) / 2)).comp
        continuous_fst).prodMk continuous_snd).continuousAt
  let g (x : P) := (2 * (inversion x.val.val).1 - 1,(inversion x.val.val).2)
  have hg : Continuous g := by
    have hc : Continuous fun x : P ↦ inversion x.val.val := by
      rw [continuous_iff_continuousAt]
      exact fun x ↦ (continuousAt_inversion
        (show x.val.val ≠ (0,0) from fun he ↦ x.property (Subtype.ext he))).comp
          (f := fun y : P ↦ y.val.val)
          (continuous_subtypeVal.comp continuous_subtypeVal).continuousAt
    unfold g
    fun_prop
  have he : g ∘ f = Prod.map (fun n : ℕ ↦ (n : ℝ)) (id : ℝ → ℝ) := by
    funext p
    change (2 * (inversion (circles p).val).1 - 1,(inversion (circles p).val).2) =
      ((p.1 : ℝ),p.2)
    rw [inv_circles]
    exact Prod.ext (by dsimp; ring) rfl
  have hi : IsEmbedding (g ∘ f) := by
    rw [he]
    exact Nat.isClosedEmbedding_coe_real.isEmbedding.prodMap IsEmbedding.id
  exact IsEmbedding.subtypeVal.comp (IsEmbedding.of_comp hf hg hi)

/-- Inversion straightens the earring away from the origin. -/
noncomputable def earringHomeomorph : OnePoint (ℕ × ℝ) ≃ₜ HawaiianEarring :=
  OnePoint.equivOfIsEmbeddingOfRangeEq _ circles circles_embedding circles_range

/-- The Hawaiian earring has finitely many homeomorphism orbits. -/
theorem earring_finitelyManyOrbits : FinitelyManyOrbitsSpace HawaiianEarring := by
  have : HomogeneousSpace (ℕ × ℝ) := by
    refine ⟨fun x y ↦ ?_⟩
    obtain ⟨f,hf⟩ := nat_homogeneous.out x.1 y.1
    exact ⟨f.prodCongr (Homeomorph.addRight (y.2 - x.2)),Prod.ext hf (by
      change x.2 + (y.2 - x.2) = y.2
      ring)⟩
  have : FinitelyManyOrbitsSpace (ℕ × ℝ) := homogeneous_finitelyManyOrbits
  exact (Homeomorph.finitelyManyOrbitsSpace_iff earringHomeomorph).mp OnePointActions.finiteOrbits

open ClosureComplementSubsets

/-- The closure of the fourteen-set example has finitely many orbits. -/
theorem closureFourteen_finitelyManyOrbits : FinitelyManyOrbitsSpace ClosureSpace := by
  obtain ⟨e,_⟩ := FortSpaces.exists_homeomorph_harmonicSet (X := ℕ)
  have := nat_homogeneous
  have : FinitelyManyOrbitsSpace ℕ := homogeneous_finitelyManyOrbits
  have : FinitelyManyOrbitsSpace FortSpaces.harmonicSet :=
    (Homeomorph.finitelyManyOrbitsSpace_iff e).mp OnePointActions.finiteOrbits
  have := unitInterval_finitelyManyOrbits
  have : FinitelyManyOrbitsSpace (unitInterval ⊕ unitInterval) := sum_finitelyManyOrbits
  have : FinitelyManyOrbitsSpace (Icc (2 : ℝ) 4 ∪ Icc 5 6 : Set ℝ) :=
    (Homeomorph.finitelyManyOrbitsSpace_iff (FiniteRealIntervalSums.twoClosed
      2 4 5 6 (by norm_num) (by norm_num) (by norm_num))).mpr inferInstance
  have : FinitelyManyOrbitsSpace (Icc (7 : ℝ) 8) :=
    (Homeomorph.finitelyManyOrbitsSpace_iff (iccHomeoI 7 8 (by norm_num))).mpr inferInstance
  have : FinitelyManyOrbitsSpace ({9 / 2} : Set ℝ) := subsingleton_finitelyManyOrbitsSpace
  have : FinitelyManyOrbitsSpace ({9 / 2} ∪ Icc 7 8 : Set ℝ) := by
    apply (Homeomorph.finitelyManyOrbitsSpace_iff (SeparatedRealSubsets.cutHomeomorph
      {9 / 2} (Icc 7 8) 6 ?_ ?_)).mpr
    · exact sum_finitelyManyOrbits
    · norm_num
    · intro x hx
      exact (by norm_num : (6 : ℝ) < 7).trans_le hx.1
  have : FinitelyManyOrbitsSpace remainder := by
    let A : Set ℝ := {9 / 2} ∪ Icc 7 8
    let B : Set ℝ := Icc 2 4 ∪ Icc 5 6
    have hd : Disjoint A B := by
      rw [disjoint_left]
      rintro x (rfl|⟨hx,_⟩) (⟨ha,hb⟩|⟨ha,hb⟩) <;> norm_num at * <;> linarith
    have hc : IsClosed A := isClosed_singleton.union isClosed_Icc
    have hc' : IsClosed B := isClosed_Icc.union isClosed_Icc
    have hopen (S T : Set ℝ) (h : IsClosed T) (d : Disjoint S T)
        (hs : S ∪ T = A ∪ B) : IsOpen (Subtype.val ⁻¹' S : Set ↥(A ∪ B)) := by
      have he : (Subtype.val ⁻¹' S : Set ↥(A ∪ B)) = Subtype.val ⁻¹' Tᶜ := by
        ext x
        exact ⟨fun hx ↦ disjoint_left.mp d hx, fun ht ↦
          (hs.symm.subset x.property).resolve_right ht⟩
      rw [he]
      exact h.isOpen_compl.preimage continuous_subtypeVal
    exact (Homeomorph.finitelyManyOrbitsSpace_iff (SeparatedRealSubsets.unionHomeomorph
      A B hd (hopen A B hc' hd rfl) (hopen B A hc hd.symm (union_comm ..)))).mpr
        sum_finitelyManyOrbits
  exact (Homeomorph.finitelyManyOrbitsSpace_iff closureSplit).mpr sum_finitelyManyOrbits

end TopologyByExample.HomeoGroups

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.OrderableGroupParacompact
section _Consolidated_010

/-!
# Orderable topological groups are hereditarily paracompact

Let `G` be a topological group whose topology is the order topology of a linear order. We show that
every subspace of `G` is paracompact.

* If the neighbourhood filter of `1` is countably generated, then `G` is first countable, hence
  pseudometrizable, and so is every subspace.
* Suppose some neighbourhoods `W i` of `1` have an intersection contained in a subgroup `K` that is
  not open. If an interval `[1, b)` with `(1, b)` nonempty lay in every `W i`, then `K` would
  contain a nonempty open set and would be open. So the right "radii" of the `W i` tend to `1`,
  and likewise the left ones: the filter `𝓝[≥] 1` has a basis indexed by the `i`, and so has
  `𝓝[≤] 1` (`exists_nhds_basis_prod`).
* Applied to a sequence of neighbourhoods `T n` with `T (n + 1) * T (n + 1) ⊆ T n`, this shows that
  when `𝓝 1` is not countably generated, every countable intersection of neighbourhoods of `1` is a
  neighbourhood of `1`. Then every neighbourhood of `1` contains an open subgroup.
* Let `κ` be the least cardinality of a family of neighbourhoods of `1` whose intersection is not a
  neighbourhood. Applied to open subgroups inside a family of size `κ`, the second step gives a
  basis at `1` indexed by a set of size `κ`, hence by the initial ordinal of `κ`. Intersecting
  open subgroups along initial segments gives a decreasing well-ordered basis of open subgroups.
* Given such a basis, each point `y` of a subspace `Y` and an open cover of `Y`, take the first
  index `α y` whose coset `y H_{α y}` lies (within `Y`) in a member of the cover. These cosets are
  pairwise disjoint or equal, so they form a disjoint open refinement.

## Main results

* `TopologyByExample.OrderableGroup.hereditarilyParacompactSpace`

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal
open scoped Pointwise

universe u

namespace TopologyByExample

namespace OrderableGroup

section Group

variable {G : Type u} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

/-- Below any sequence of neighbourhoods of `1` there is a sequence of neighbourhoods of `1` whose
intersection is a subgroup. -/
theorem exists_subgroup_eq_iInter (V : ℕ → Set G) (hV : ∀ n, V n ∈ 𝓝 (1 : G)) :
    ∃ W : ℕ → Set G, (∀ n, W n ∈ 𝓝 (1 : G)) ∧ (∀ n, W n ⊆ V n) ∧
      ∃ K : Subgroup G, (K : Set G) = ⋂ n, W n := by
  have split : ∀ U ∈ 𝓝 (1 : G), ∃ T ∈ 𝓝 (1 : G), T * T ⊆ U := fun U hU ↦ by
    obtain ⟨T, hT, hTU⟩ := exists_nhds_one_split hU
    exact ⟨T, hT, by rintro _ ⟨a, ha, b, hb, rfl⟩; exact hTU a ha b hb⟩
  choose! sp hsp hspU using split
  let T : ℕ → Set G := fun n ↦ Nat.rec (V 0) (fun k Tk ↦ sp (Tk ∩ V (k + 1))) n
  have hT : ∀ n, T n ∈ 𝓝 (1 : G) := by
    intro n
    induction n with
    | zero => exact hV 0
    | succ k ih => exact hsp _ (inter_mem ih (hV (k + 1)))
  have hTT : ∀ n, T (n + 1) * T (n + 1) ⊆ T n ∩ V (n + 1) := fun n ↦
    hspU _ (inter_mem (hT n) (hV (n + 1)))
  have h1 : ∀ n, (1 : G) ∈ T n := fun n ↦ mem_of_mem_nhds (hT n)
  have hsub : ∀ n, T (n + 1) ⊆ T n ∩ V (n + 1) := fun n x hx ↦
    hTT n ⟨x, hx, 1, h1 (n + 1), mul_one x⟩
  have hTV : ∀ n, T n ⊆ V n := by
    intro n
    cases n with
    | zero => exact subset_rfl
    | succ k => exact (hsub k).trans inter_subset_right
  refine ⟨fun n ↦ T n ∩ (T n)⁻¹, fun n ↦ inter_mem (hT n) (inv_mem_nhds_one G (hT n)),
    fun n ↦ inter_subset_left.trans (hTV n), ?_⟩
  refine ⟨{ carrier := ⋂ n, T n ∩ (T n)⁻¹
            mul_mem' := ?_
            one_mem' := ?_
            inv_mem' := ?_ }, rfl⟩
  · intro a b ha hb
    simp only [mem_iInter, mem_inter_iff, Set.mem_inv] at ha hb ⊢
    intro n
    refine ⟨(hTT n ⟨a, (ha (n + 1)).1, b, (hb (n + 1)).1, rfl⟩).1, ?_⟩
    rw [mul_inv_rev]
    exact (hTT n ⟨b⁻¹, (hb (n + 1)).2, a⁻¹, (ha (n + 1)).2, rfl⟩).1
  · simp only [mem_iInter, mem_inter_iff, Set.mem_inv, inv_one]
    exact fun n ↦ ⟨h1 n, h1 n⟩
  · intro a ha
    simp only [mem_iInter, mem_inter_iff, Set.mem_inv, inv_inv] at ha ⊢
    exact fun n ↦ (ha n).symm

/-- If the open subgroups `H i` form a decreasing basis at `1` indexed by a well-order, then every
subspace is ultraparacompact: the first cosets that fit inside members of a cover are pairwise
disjoint or equal. -/
theorem ultraparacompactSpace_of_antitone_basis {ι : Type*} [LinearOrder ι] [WellFoundedLT ι]
    {H : ι → Subgroup G} (hHa : Antitone H) (hHo : ∀ i, IsOpen (H i : Set G))
    (hHb : ∀ s ∈ 𝓝 (1 : G), ∃ i, (H i : Set G) ⊆ s) (S : Set G) : UltraparacompactSpace S := by
  constructor
  intro U hUo hUc
  let I : S → Set ι := fun y ↦ {i | ∃ u ∈ U, ∀ z : S, (y : G)⁻¹ * z ∈ H i → z ∈ u}
  have hI : ∀ y, (I y).Nonempty := by
    intro y
    obtain ⟨u, hu, hyu⟩ := mem_sUnion.1 (hUc.symm ▸ mem_univ y)
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 (hUo u hu)
    have hmem : (fun g ↦ (y : G) * g) ⁻¹' O ∈ 𝓝 (1 : G) :=
      (continuous_id.const_mul (y : G)).continuousAt.preimage_mem_nhds
        (by simpa using hO.mem_nhds hyu)
    obtain ⟨i, hi⟩ := hHb _ hmem
    exact ⟨i, _, hu, fun z hz ↦ by simpa using hi hz⟩
  let α : S → ι := fun y ↦ wellFounded_lt.min (I y) (hI y)
  have hα : ∀ y, α y ∈ I y := fun y ↦ wellFounded_lt.min_mem _ _
  have hαle : ∀ y i, i ∈ I y → α y ≤ i := fun y i hi ↦
    not_lt.1 (wellFounded_lt.not_lt_min _ hi)
  let block : S → Set S := fun y ↦ {z | (y : G)⁻¹ * z ∈ H (α y)}
  have hcoset : ∀ (x y : S) (i : ι), (y : G)⁻¹ * x ∈ H i →
      ∀ z : S, ((x : G)⁻¹ * z ∈ H i ↔ (y : G)⁻¹ * z ∈ H i) := by
    intro x y i hxy z
    constructor
    · intro h
      simpa [mul_assoc] using (H i).mul_mem hxy h
    · intro h
      simpa [mul_assoc] using (H i).mul_mem ((H i).inv_mem hxy) h
  have hI_iff : ∀ (x y : S) (i : ι), (y : G)⁻¹ * x ∈ H i → (i ∈ I x ↔ i ∈ I y) := by
    intro x y i hxy
    simp only [I, mem_ofPred_eq, hcoset x y i hxy]
  have hblock : ∀ x y : S, x ∈ block y → block x = block y := by
    intro x y hx
    have h1 : α x ≤ α y := hαle x _ ((hI_iff x y _ hx).2 (hα y))
    have h2 : α y ≤ α x := hαle y _ ((hI_iff x y _ (hHa h1 hx)).1 (hα x))
    have he : α x = α y := le_antisymm h1 h2
    ext z
    simp only [block, mem_ofPred_eq, he]
    exact hcoset x y _ hx z
  refine ⟨fun _ ↦ range block, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨y, rfl⟩
    exact (hHo (α y)).preimage (continuous_const.mul continuous_subtypeVal)
  · refine eq_univ_of_forall fun y ↦ mem_sUnion.2 ⟨block y, mem_range_self y, ?_⟩
    change (y : G)⁻¹ * y ∈ H (α y)
    rw [inv_mul_cancel]
    exact one_mem _
  · rintro _ ⟨y, rfl⟩
    obtain ⟨u, hu, hsub⟩ := hα y
    exact ⟨u, hu, fun z hz ↦ hsub z hz⟩
  · intro x
    rintro _ ⟨⟨y, rfl⟩, hxy⟩ _ ⟨⟨y', rfl⟩, hxy'⟩
    rw [← hblock x y hxy, hblock x y' hxy']

end Group

section Order

variable {G : Type u} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LinearOrder G]
  [OrderTopology G]

/-- If the intersection of neighbourhoods `W i` of `1` lies in a subgroup that is not open, then
`𝓝[≥] 1` has a basis indexed by the `i`. -/
theorem exists_nhdsGE_basis {ι : Type*} [Nonempty ι] {W : ι → Set G}
    (hW : ∀ i, W i ∈ 𝓝 (1 : G)) {K : Subgroup G} (hK : ⋂ i, W i ⊆ K)
    (hKo : ¬IsOpen (K : Set G)) :
    ∃ R : ι → Set G, (∀ i, R i ∈ 𝓝[≥] (1 : G)) ∧ ∀ s ∈ 𝓝[≥] (1 : G), ∃ i, R i ⊆ s := by
  by_cases hp : ∀ b, (1 : G) < b → (Ioo 1 b).Nonempty
  · refine ⟨fun i ↦ {x | 1 ≤ x ∧ Icc 1 x ⊆ W i}, fun i ↦ ?_, fun s hs ↦ ?_⟩
    · by_cases hb : ∃ b, (1 : G) < b
      · obtain ⟨b, hb⟩ := hb
        obtain ⟨c, hc, hcW⟩ :=
          (mem_nhdsGE_iff_exists_Ico_subset' hb).1 (mem_nhdsWithin_of_mem_nhds (hW i))
        exact mem_of_superset (Ico_mem_nhdsGE hc) fun x hx ↦
          ⟨hx.1, fun y hy ↦ hcW ⟨hy.1, hy.2.trans_lt hx.2⟩⟩
      · simp only [not_exists, not_lt] at hb
        refine mem_of_superset self_mem_nhdsWithin fun x (hx : 1 ≤ x) ↦ ?_
        obtain rfl := le_antisymm (hb x) hx
        exact ⟨le_rfl, by rw [Icc_self]; exact singleton_subset_iff.2 (mem_of_mem_nhds (hW i))⟩
    · by_cases hb : ∃ b, (1 : G) < b
      · obtain ⟨b', hb'⟩ := hb
        obtain ⟨b, hb1, hbs⟩ := (mem_nhdsGE_iff_exists_Ico_subset' hb').1 hs
        by_contra hcon
        simp only [not_exists] at hcon
        obtain ⟨y, hy⟩ := hp b hb1
        refine hKo (K.isOpen_of_mem_nhds (g := y) (mem_of_superset (isOpen_Ioo.mem_nhds hy)
          fun z hz ↦ hK (mem_iInter.2 fun i ↦ ?_)))
        obtain ⟨x, ⟨hx1, hxW⟩, hxs⟩ := not_subset.1 (hcon i)
        have hbx : b ≤ x := not_lt.1 fun h ↦ hxs (hbs ⟨hx1, h⟩)
        exact hxW ⟨hz.1.le, hz.2.le.trans hbx⟩
      · simp only [not_exists, not_lt] at hb
        refine ⟨Classical.arbitrary ι, fun x hx ↦ ?_⟩
        obtain rfl := le_antisymm (hb x) hx.1
        exact mem_of_mem_nhdsWithin self_mem_Ici hs
  · simp only [not_forall] at hp
    obtain ⟨b, hb, hbe⟩ := hp
    have hsing : Ico (1 : G) b ⊆ {1} := fun x hx ↦ by
      by_contra hx1
      exact hbe ⟨x, lt_of_le_of_ne hx.1 (Ne.symm hx1), hx.2⟩
    exact ⟨fun _ ↦ {1}, fun _ ↦ mem_of_superset (Ico_mem_nhdsGE hb) hsing, fun s hs ↦
      ⟨Classical.arbitrary ι, singleton_subset_iff.2 (mem_of_mem_nhdsWithin self_mem_Ici hs)⟩⟩

/-- If the intersection of neighbourhoods `W i` of `1` lies in a subgroup that is not open, then
`𝓝[≤] 1` has a basis indexed by the `i`. -/
theorem exists_nhdsLE_basis {ι : Type*} [Nonempty ι] {W : ι → Set G}
    (hW : ∀ i, W i ∈ 𝓝 (1 : G)) {K : Subgroup G} (hK : ⋂ i, W i ⊆ K)
    (hKo : ¬IsOpen (K : Set G)) :
    ∃ L : ι → Set G, (∀ i, L i ∈ 𝓝[≤] (1 : G)) ∧ ∀ s ∈ 𝓝[≤] (1 : G), ∃ i, L i ⊆ s := by
  by_cases hp : ∀ a, a < (1 : G) → (Ioo a 1).Nonempty
  · refine ⟨fun i ↦ {x | x ≤ 1 ∧ Icc x 1 ⊆ W i}, fun i ↦ ?_, fun s hs ↦ ?_⟩
    · by_cases hb : ∃ a, a < (1 : G)
      · obtain ⟨a, ha⟩ := hb
        obtain ⟨c, hc, hcW⟩ :=
          (mem_nhdsLE_iff_exists_Ioc_subset' ha).1 (mem_nhdsWithin_of_mem_nhds (hW i))
        exact mem_of_superset (Ioc_mem_nhdsLE hc) fun x hx ↦
          ⟨hx.2, fun y hy ↦ hcW ⟨hx.1.trans_le hy.1, hy.2⟩⟩
      · simp only [not_exists, not_lt] at hb
        refine mem_of_superset self_mem_nhdsWithin fun x (hx : x ≤ 1) ↦ ?_
        obtain rfl := le_antisymm hx (hb x)
        exact ⟨le_rfl, by rw [Icc_self]; exact singleton_subset_iff.2 (mem_of_mem_nhds (hW i))⟩
    · by_cases hb : ∃ a, a < (1 : G)
      · obtain ⟨a', ha'⟩ := hb
        obtain ⟨a, ha1, has⟩ := (mem_nhdsLE_iff_exists_Ioc_subset' ha').1 hs
        by_contra hcon
        simp only [not_exists] at hcon
        obtain ⟨y, hy⟩ := hp a ha1
        refine hKo (K.isOpen_of_mem_nhds (g := y) (mem_of_superset (isOpen_Ioo.mem_nhds hy)
          fun z hz ↦ hK (mem_iInter.2 fun i ↦ ?_)))
        obtain ⟨x, ⟨hx1, hxW⟩, hxs⟩ := not_subset.1 (hcon i)
        have hax : x ≤ a := not_lt.1 fun h ↦ hxs (has ⟨h, hx1⟩)
        exact hxW ⟨hax.trans hz.1.le, hz.2.le⟩
      · simp only [not_exists, not_lt] at hb
        refine ⟨Classical.arbitrary ι, fun x hx ↦ ?_⟩
        obtain rfl := le_antisymm hx.1 (hb x)
        exact mem_of_mem_nhdsWithin self_mem_Iic hs
  · simp only [not_forall] at hp
    obtain ⟨a, ha, hae⟩ := hp
    have hsing : Ioc a (1 : G) ⊆ {1} := fun x hx ↦ by
      by_contra hx1
      exact hae ⟨x, hx.1, lt_of_le_of_ne hx.2 hx1⟩
    exact ⟨fun _ ↦ {1}, fun _ ↦ mem_of_superset (Ioc_mem_nhdsLE ha) hsing, fun s hs ↦
      ⟨Classical.arbitrary ι, singleton_subset_iff.2 (mem_of_mem_nhdsWithin self_mem_Iic hs)⟩⟩

/-- If the intersection of neighbourhoods `W i` of `1` lies in a subgroup that is not open, then
`𝓝 1` has a basis indexed by pairs of indices. -/
theorem exists_nhds_basis_prod {ι : Type*} [Nonempty ι] {W : ι → Set G}
    (hW : ∀ i, W i ∈ 𝓝 (1 : G)) {K : Subgroup G} (hK : ⋂ i, W i ⊆ K)
    (hKo : ¬IsOpen (K : Set G)) :
    ∃ B : ι × ι → Set G, (∀ p, B p ∈ 𝓝 (1 : G)) ∧ ∀ s ∈ 𝓝 (1 : G), ∃ p, B p ⊆ s := by
  obtain ⟨L, hL, hLb⟩ := exists_nhdsLE_basis hW hK hKo
  obtain ⟨R, hR, hRb⟩ := exists_nhdsGE_basis hW hK hKo
  refine ⟨fun p ↦ L p.1 ∪ R p.2, fun p ↦ ?_, fun s hs ↦ ?_⟩
  · rw [← nhdsLE_sup_nhdsGE]
    exact ⟨mem_of_superset (hL p.1) subset_union_left,
      mem_of_superset (hR p.2) subset_union_right⟩
  · rw [← nhdsLE_sup_nhdsGE] at hs
    obtain ⟨i, hi⟩ := hLb s hs.1
    obtain ⟨j, hj⟩ := hRb s hs.2
    exact ⟨(i, j), union_subset hi hj⟩

/-- A family of sets in a filter that is cofinal in it is a basis. -/
theorem hasBasis_of_forall {α ι : Type*} {f : Filter α} {B : ι → Set α} (hB : ∀ p, B p ∈ f)
    (hBb : ∀ s ∈ f, ∃ p, B p ⊆ s) : f.HasBasis (fun _ ↦ True) B :=
  ⟨fun t ↦ ⟨fun ht ↦ let ⟨p, hp⟩ := hBb t ht; ⟨p, trivial, hp⟩,
    fun ⟨p, _, hp⟩ ↦ mem_of_superset (hB p) hp⟩⟩

/-- If `𝓝 1` is not countably generated, countable intersections of neighbourhoods of `1` are
neighbourhoods of `1`. -/
theorem iInter_mem_nhds_one (hc : ¬(𝓝 (1 : G)).IsCountablyGenerated) (V : ℕ → Set G)
    (hV : ∀ n, V n ∈ 𝓝 (1 : G)) : ⋂ n, V n ∈ 𝓝 (1 : G) := by
  by_contra hVn
  obtain ⟨W, hW, hWV, K, hKW⟩ := exists_subgroup_eq_iInter V hV
  have hKo : ¬IsOpen (K : Set G) := fun hKo ↦
    hVn (mem_of_superset (hKo.mem_nhds K.one_mem) (hKW.le.trans (iInter_mono hWV)))
  obtain ⟨B, hB, hBb⟩ := exists_nhds_basis_prod hW hKW.ge hKo
  exact hc (hasBasis_of_forall hB hBb).isCountablyGenerated

/-- If `𝓝 1` is not countably generated, every neighbourhood of `1` contains an open subgroup. -/
theorem exists_isOpen_subgroup_subset (hc : ¬(𝓝 (1 : G)).IsCountablyGenerated) {U : Set G}
    (hU : U ∈ 𝓝 (1 : G)) : ∃ H : Subgroup G, IsOpen (H : Set G) ∧ (H : Set G) ⊆ U := by
  obtain ⟨W, hW, hWU, K, hKW⟩ := exists_subgroup_eq_iInter (fun _ ↦ U) fun _ ↦ hU
  have hK : (K : Set G) ∈ 𝓝 (1 : G) := hKW ▸ iInter_mem_nhds_one hc W hW
  exact ⟨K, K.isOpen_of_mem_nhds hK, hKW.le.trans ((iInter_subset _ 0).trans (hWU 0))⟩

/-- If `𝓝 1` is not countably generated, there is a cardinal `κ ≥ ℵ₀` such that fewer than `κ`
neighbourhoods of `1` always meet in a neighbourhood of `1`, and a basis of `𝓝 1` indexed by a
type of cardinality `κ`. -/
theorem exists_card_basis (hc : ¬(𝓝 (1 : G)).IsCountablyGenerated) :
    ∃ κ : Cardinal.{u}, ℵ₀ ≤ κ ∧
      (∀ F : Set (Set G), (∀ V ∈ F, V ∈ 𝓝 (1 : G)) → #F < κ → ⋂₀ F ∈ 𝓝 (1 : G)) ∧
      ∃ (β : Type u) (B : β → Set G), #β = κ ∧ (∀ p, B p ∈ 𝓝 (1 : G)) ∧
        ∀ s ∈ 𝓝 (1 : G), ∃ p, B p ⊆ s := by
  choose Hs hHso hHsU using fun U (hU : U ∈ 𝓝 (1 : G)) ↦ exists_isOpen_subgroup_subset hc hU
  let S : Set Cardinal.{u} := {c | ∃ F : Set (Set G), (∀ V ∈ F, V ∈ 𝓝 (1 : G)) ∧
    ⋂₀ F ∉ 𝓝 (1 : G) ∧ #F = c}
  have hSne : S.Nonempty := by
    refine ⟨_, (𝓝 (1 : G)).sets, fun V hV ↦ hV, fun hmem ↦ hc ?_, rfl⟩
    have : 𝓝 (1 : G) = 𝓟 (⋂₀ (𝓝 (1 : G)).sets) :=
      le_antisymm (le_principal_iff.2 hmem) fun s hs ↦ mem_principal.2 (sInter_subset_of_mem hs)
    rw [this]
    infer_instance
  obtain ⟨F₀, hF₀, hF₀n, hF₀κ⟩ := csInf_mem hSne
  have hsmall : ∀ F : Set (Set G), (∀ V ∈ F, V ∈ 𝓝 (1 : G)) → #F < sInf S →
      ⋂₀ F ∈ 𝓝 (1 : G) := fun F hF hlt ↦ by
    by_contra h
    exact hlt.not_ge (csInf_le' ⟨F, hF, h, rfl⟩)
  have hinf : ℵ₀ ≤ sInf S := by
    rw [← hF₀κ]
    by_contra h
    exact hF₀n ((sInter_mem (lt_aleph0_iff_set_finite.1 (not_le.1 h))).2 hF₀)
  obtain ⟨V₀, hV₀⟩ : F₀.Nonempty := Set.ne_empty_iff_nonempty.1 fun h ↦ hF₀n (by simp [h])
  have : Nonempty F₀ := ⟨⟨V₀, hV₀⟩⟩
  obtain ⟨B, hB, hBb⟩ := exists_nhds_basis_prod (ι := F₀)
    (W := fun V ↦ (Hs V.val (hF₀ V.val V.property) : Set G))
    (fun V ↦ (hHso _ _).mem_nhds (Hs _ _).one_mem)
    (K := ⨅ V : F₀, Hs V.val (hF₀ V.val V.property)) (by rw [Subgroup.coe_iInf])
    (fun hKo ↦ hF₀n (mem_of_superset (hKo.mem_nhds (one_mem _)) fun x hx ↦
      mem_sInter.2 fun V hV ↦ hHsU V (hF₀ V hV) ((Subgroup.mem_iInf.1 hx) ⟨V, hV⟩)))
  refine ⟨sInf S, hinf, hsmall, F₀ × F₀, B, ?_, hB, hBb⟩
  rw [mk_prod, lift_id, hF₀κ, mul_eq_self hinf]

/-- If `𝓝 1` is not countably generated, `𝓝 1` has a decreasing well-ordered basis of open
subgroups. -/
theorem exists_antitone_basis (hc : ¬(𝓝 (1 : G)).IsCountablyGenerated) :
    ∃ (ι : Type u) (_ : LinearOrder ι) (_ : WellFoundedLT ι) (H : ι → Subgroup G),
      Antitone H ∧ (∀ i, IsOpen (H i : Set G)) ∧ ∀ s ∈ 𝓝 (1 : G), ∃ i, (H i : Set G) ⊆ s := by
  obtain ⟨κ, hinf, hsmall, β, B, hβ, hB, hBb⟩ := exists_card_basis hc
  let ι := κ.ord.ToType
  obtain ⟨e⟩ := Cardinal.eq.1 ((mk_ord_toType κ).trans hβ.symm : #ι = #β)
  choose Hs hHso hHsU using fun U (hU : U ∈ 𝓝 (1 : G)) ↦ exists_isOpen_subgroup_subset hc hU
  let Gi : ι → Subgroup G := fun i ↦ Hs (B (e i)) (hB (e i))
  have hGi : ∀ i, (Gi i : Set G) ⊆ B (e i) := fun i ↦ hHsU _ _
  have hGio : ∀ i, IsOpen (Gi i : Set G) := fun i ↦ hHso _ _
  let H : ι → Subgroup G := fun j ↦ ⨅ (i : ι) (_ : i ≤ j), Gi i
  have hmemH : ∀ j x, x ∈ H j ↔ ∀ i ≤ j, x ∈ Gi i := fun j x ↦ by
    simp only [H, Subgroup.mem_iInf]
  have hIic : ∀ j : ι, #(Iic j) < κ := fun j ↦ by
    rw [← insert_Iio]
    refine mk_insert_le.trans_lt (add_lt_of_lt hinf ?_ (one_lt_aleph0.trans_le hinf))
    have := mk_Iio_lt (α := ι) j (by rw [mk_ord_toType, Ordinal.type_toType])
    rwa [mk_ord_toType] at this
  refine ⟨ι, inferInstance, inferInstance, H, ?_, fun j ↦ ?_, fun s hs ↦ ?_⟩
  · intro j j' h x hx
    exact (hmemH j x).2 fun i hi ↦ (hmemH j' x).1 hx i (hi.trans h)
  · refine (H j).isOpen_of_mem_nhds (g := 1) ?_
    have : (H j : Set G) = ⋂₀ ((fun i ↦ (Gi i : Set G)) '' Iic j) := by
      ext x
      simp only [SetLike.mem_coe, hmemH, sInter_image, mem_iInter, mem_Iic]
    rw [this]
    refine hsmall _ ?_ (mk_image_le.trans_lt (hIic j))
    rintro _ ⟨i, -, rfl⟩
    exact (hGio i).mem_nhds (one_mem _)
  · obtain ⟨p, hp⟩ := hBb s hs
    refine ⟨e.symm p, fun x hx ↦ hp ?_⟩
    have := hGi _ ((hmemH _ x).1 hx _ le_rfl)
    rwa [Equiv.apply_symm_apply] at this

/-- **Orderable topological groups are hereditarily paracompact.** A topological group whose
topology is the order topology of a linear order has every subspace paracompact. -/
theorem hereditarilyParacompactSpace : HereditarilyParacompactSpace G := by
  by_cases hc : (𝓝 (1 : G)).IsCountablyGenerated
  · have : FirstCountableTopology G :=
      ⟨fun x ↦ by rw [← map_mul_left_nhds_one x]; infer_instance⟩
    have := pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable (G := G)
    refine ⟨fun S ↦ ?_⟩
    let := TopologicalSpace.pseudoMetrizableSpacePseudoMetric S
    infer_instance
  obtain ⟨ι, _, _, H, hHa, hHo, hHb⟩ := exists_antitone_basis hc
  refine ⟨fun S ↦ ?_⟩
  have := ultraparacompactSpace_of_antitone_basis hHa hHo hHb S
  have := strong_of_ultra (X := S)
  exact paracompact_of_strong

end Order

end OrderableGroup

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.OrderedOrbitCountsPlus
section _Consolidated_011

/-!
# Orbits on the closed long ray of length continuum successor

The points strictly below the top with uncountable left cofinality form a
well-ordered set cofinal below the top. There are no points with uncountable
right coinitiality. Hence every homeomorphism is increasing and fixes each of
the indicated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal Prod.Lex

namespace TopologyByExample.ClosedLongRayCPlus

open ClosedOrdinalCPlus

private theorem large_interval (a : CPlus) :
    ∃ b : CPlus, ¬(Ioo a b).Countable := by
  have ht : #ℝ ≤ #(Ioi a) := by
    rw [mk_real]
    by_contra! h
    apply CPlus.not_card_le_continuum
    rw [← mk_univ, ← Iic_union_Ioi (a := a)]
    exact (mk_union_le _ _).trans ((add_le_add (CPlus.card_Iic_le_continuum a) h.le).trans_eq
      (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le))
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp ht
  let f := Subtype.val ∘ e
  have hi : Function.Injective f := Subtype.val_injective.comp e.injective
  obtain ⟨c, hc⟩ := CPlus.bddAbove_of_card_le_continuum
    ((Cardinal.mk_range_le (f := f)).trans_eq Cardinal.mk_real)
  obtain ⟨b, hb⟩ := exists_gt c
  refine ⟨b, fun h ↦ ?_⟩
  have hs : range f ⊆ Ioo a b := by
    rintro _ ⟨x, rfl⟩
    exact ⟨(e x).property, (hc (mem_range_self _)).trans_lt hb⟩
  have hm := Cardinal.mk_le_aleph0_iff.mpr (h.mono hs).to_subtype
  have hh : #ℝ ≤ #(range f) := Cardinal.mk_le_of_injective
    (f := Set.rangeFactorization f) (fun _ _ h ↦ hi (congrArg (fun z : range f ↦ z.val) h))
  rw [Cardinal.mk_real] at hh
  replace hm := hh.trans hm
  exact Cardinal.aleph0_lt_continuum.not_ge hm

private theorem large_cofinality (a : CPlus) :
    ∃ b : CPlus, a < b ∧ ∀ S : Set CPlus, S ⊆ Iio b → S.Countable →
      ∃ c < b, ∀ d ∈ S, d < c := by
  let L := {b : CPlus | ¬(Ioo a b).Countable}
  have hL : L.Nonempty := large_interval a
  let b := wellFounded_lt.min L hL
  have hb : ¬(Ioo a b).Countable := wellFounded_lt.min_mem L hL
  have hab : a < b := by
    by_contra! h
    exact hb (by rw [Ioo_eq_empty_of_le h]; exact countable_empty)
  refine ⟨b, hab, fun S hs hc ↦ ?_⟩
  by_contra! h
  have hm : (⋃ d ∈ S, Ioc a d).Countable := by
    apply hc.biUnion
    intro d hd
    have hd' : (Ioo a d).Countable := by
      by_contra hn
      exact wellFounded_lt.not_lt_min L (x := d) hn (hs hd : d < b)
    exact (hd'.insert d).mono fun y hy ↦ hy.2.eq_or_lt.imp_right (fun hl ↦ ⟨hy.1, hl⟩)
  apply hb
  refine hm.mono fun y hy ↦ ?_
  obtain ⟨d, hd, hyd⟩ := h y hy.2
  exact mem_iUnion₂.mpr ⟨d, hd, hy.1, hyd⟩

private def start (a : CPlus) : Space := (toLex (a, icoZero) : LongRayCPlus)

private theorem start_strict : StrictMono start :=
  fun _ _ h ↦ WithTop.coe_lt_coe.mpr (toLex_lt_toLex.mpr (.inl h))

private def exceptional : Set Space :=
  {x | x < ⊤ ∧ ∀ S : Set Space, S ⊆ Iio x → S.Countable → ∃ y < x, ∀ z ∈ S, z < y}

private theorem exceptional_above (a : CPlus) : ∃ b > a, start b ∈ exceptional := by
  obtain ⟨b, hb, h⟩ := large_cofinality a
  refine ⟨b, hb, WithTop.coe_lt_top _, fun S hs hc ↦ ?_⟩
  let T : Set LongRayCPlus := WithTop.some ⁻¹' S
  let f := fun p : LongRayCPlus ↦ (ofLex p).1
  have ht : f '' T ⊆ Iio b := by
    rintro _ ⟨p, hp, rfl⟩
    obtain ⟨⟨u, v⟩, rfl⟩ := toLex.surjective p
    rcases toLex_lt_toLex.mp (WithTop.coe_lt_coe.mp (hs hp : _ < start b)) with hl | he
    · exact hl
    exact ((icoZero_le v).not_gt he.2).elim
  obtain ⟨c, hcb, hsc⟩ := h _ ht ((hc.preimage WithTop.coe_injective).image _)
  refine ⟨start c, start_strict hcb, fun z hz ↦ ?_⟩
  obtain ⟨p, rfl⟩ := WithTop.ne_top_iff_exists.mp
    (show z ≠ ⊤ from (hs hz : z < start b).ne_top)
  exact WithTop.coe_lt_coe.mpr (toLex_lt_toLex.mpr (.inl (hsc _ (mem_image_of_mem f hz))))

private theorem exceptional_start {x : Space} (hx : x ∈ exceptional) :
    ∃ a, start a = x := by
  obtain ⟨p, rfl⟩ := WithTop.ne_top_iff_exists.mp hx.1.ne
  obtain ⟨⟨a, t⟩, rfl⟩ := toLex.surjective p
  rcases (icoZero_le t).eq_or_lt with rfl | h
  · exact ⟨a, rfl⟩
  obtain ⟨S, hs, hc, hd⟩ := exists_countable_cofinal_Iio t
  let f := fun u : Ico (0 : ℝ) 1 ↦ ((toLex (a, u) : LongRayCPlus) : Space)
  have hf : StrictMono f :=
    fun _ _ h ↦ WithTop.coe_lt_coe.mpr (toLex_lt_toLex.mpr (.inr ⟨rfl, h⟩))
  obtain ⟨y, hy, hS⟩ := hx.2 (f '' S) (image_subset_iff.mpr fun _ hu ↦ hf (hs hu))
    (hc.image _)
  obtain ⟨q, rfl⟩ := WithTop.ne_top_iff_exists.mp (ne_top_of_lt hy)
  obtain ⟨⟨b, v⟩, rfl⟩ := toLex.surjective q
  rcases toLex_lt_toLex.mp (WithTop.coe_lt_coe.mp hy) with hl | ⟨rfl, hv⟩
  · obtain ⟨u, hu, _⟩ := hd _ h
    apply ((hS _ (mem_image_of_mem f hu)).not_ge ?_).elim
    exact WithTop.coe_le_coe.mpr (toLex_le_toLex.mpr (.inl hl))
  obtain ⟨u, hu, hle⟩ := hd _ hv
  exact ((hS _ (mem_image_of_mem f hu)).not_ge (hf.monotone hle)).elim

private theorem right_countable {x : Space} (hx : x < ⊤) :
    ∃ S ⊆ Ioi x, S.Countable ∧ ∀ y > x, ∃ z ∈ S, z ≤ y := by
  obtain ⟨p, rfl⟩ := WithTop.ne_top_iff_exists.mp hx.ne
  obtain ⟨⟨a, t⟩, rfl⟩ := toLex.surjective p
  obtain ⟨S, hs, hc, hd⟩ := exists_countable_coinitial_Ioi t
  let f := fun u : Ico (0 : ℝ) 1 ↦ ((toLex (a, u) : LongRayCPlus) : Space)
  have hf : StrictMono f :=
    fun _ _ h ↦ WithTop.coe_lt_coe.mpr (toLex_lt_toLex.mpr (.inr ⟨rfl, h⟩))
  refine ⟨f '' S, image_subset_iff.mpr (fun _ hu ↦ hf (hs hu)), hc.image _, fun y hy ↦ ?_⟩
  obtain ⟨w, hw⟩ := exists_gt t
  obtain ⟨u, hu, _⟩ := hd _ hw
  cases y using WithTop.recTopCoe with
  | top => exact ⟨_, mem_image_of_mem f hu, le_top⟩
  | coe q =>
    obtain ⟨⟨b, v⟩, rfl⟩ := toLex.surjective q
    rcases toLex_lt_toLex.mp (WithTop.coe_lt_coe.mp hy) with hl | ⟨rfl, hv⟩
    · refine ⟨_, mem_image_of_mem f hu, WithTop.coe_le_coe.mpr ?_⟩
      exact toLex_le_toLex.mpr (.inl hl)
    obtain ⟨z, hz, hle⟩ := hd _ hv
    exact ⟨_, mem_image_of_mem f hz, hf.monotone hle⟩

private theorem increasing (e : Space ≃ₜ Space) : StrictMono e := by
  refine (e.continuous.strictMono_of_inj e.injective).resolve_right fun he ↦ ?_
  obtain ⟨b, hb, h⟩ := exceptional_above ⊥
  obtain ⟨S, hs, hc, hd⟩ := right_countable (lt_of_lt_of_le (he (start_strict hb)) le_top)
  obtain ⟨y, hy, hS⟩ := h.2 (e ⁻¹' S)
    (fun _ hu ↦ he.lt_iff_gt.mp (hs hu)) (hc.preimage e.injective)
  obtain ⟨z, hz, hle⟩ := hd _ (he hy)
  have hm : e.symm z ∈ e ⁻¹' S := by simpa using hz
  exact (he (hS _ hm)).not_ge (by simpa using hle)

private theorem maps_exceptional (e : Space ≃ₜ Space) : MapsTo e exceptional exceptional := by
  intro x hx
  have he := increasing e
  refine ⟨(he hx.1).trans_le le_top, fun S hs hc ↦ ?_⟩
  obtain ⟨y, hy, hS⟩ := hx.2 (e ⁻¹' S)
    (fun _ hu ↦ he.lt_iff_lt.mp (hs hu)) (hc.preimage e.injective)
  refine ⟨e y, he hy, fun z hz ↦ ?_⟩
  simpa using he (hS (e.symm z) (by simpa))

private theorem exceptional_fixed (e : Space ≃ₜ Space) {x : Space} (hx : x ∈ exceptional) :
    e x = x := by
  choose idx hi using fun p : exceptional ↦ exceptional_start p.property
  have hm : StrictMono idx := by
    intro p q hpq
    rw [← start_strict.lt_iff_lt, hi p, hi q]
    exact hpq
  have := hm.wellFoundedLT
  have bound (f : Space ≃ₜ Space) (z : Space) (hz : z ∈ exceptional) : z ≤ f z := by
    let g := fun p : exceptional ↦ (⟨f p, maps_exceptional f p.property⟩ : exceptional)
    have hg : StrictMono g := fun _ _ h ↦ increasing f h
    exact hg.le_apply (x := ⟨z, hz⟩)
  exact le_antisymm (by simpa using bound e.symm (e x) (maps_exceptional e hx)) (bound e x hx)

/-- The unbounded well-ordered family of points with uncountable left
cofinality gives infinitely many singleton orbits. -/
theorem not_finitelyManyOrbits : ¬ FinitelyManyOrbitsSpace Space := by
  intro h
  obtain ⟨S, hs, hr⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp h
  have hsub : exceptional ⊆ S := by
    intro x hx
    obtain ⟨y, hy, e, rfl⟩ := hr x
    have hh := exceptional_fixed e.symm hx
    rw [e.symm_apply_apply] at hh
    exact hh ▸ hy
  obtain ⟨a, ha⟩ := ((hs.subset hsub).preimage start_strict.injective.injOn).bddAbove
  obtain ⟨b, hb, hb'⟩ := exceptional_above a
  exact hb.not_ge (ha hb')

end TopologyByExample.ClosedLongRayCPlus

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.PunctiformActions
section _Consolidated_012

/-!
# Local compactness in punctiform spaces with restricted homeomorphism groups

A compact neighbourhood in a crowded second-countable Hausdorff punctiform space
contains a clopen copy of Cantor space. The homeomorphisms supported on this
copy rule out countability, commutativity and torsion for the full group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.HomeoGroups

open PolishSpaces

variable {X : Type*} [TopologicalSpace X]

private def restrictedAction (X : Type*) [TopologicalSpace X] : Prop :=
  CountableHomeomorphismGroup X ∨ AbelianHomeomorphismGroup X ∨ TorsionHomeomorphismGroup X

private theorem restrict_clopen (h : restrictedAction X) {C : Set X} (hc : IsClopen C) :
    restrictedAction C := by
  classical
  rcases h with h | h | h
  · exact .inl (countableHomeo_of_isClopen hc)
  · exact .inr (.inl (abelianHomeomorphismGroup_of_isClopen hc))
  let e : C ⊕ ↥(Cᶜ) ≃ₜ X := (Equiv.Set.sumCompl C).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨hc.isOpen.isOpenMap_subtypeVal, hc.compl.isOpen.isOpenMap_subtypeVal⟩)
  have : TorsionHomeomorphismGroup (C ⊕ ↥(Cᶜ)) :=
    (Homeomorph.torsionHomeomorphismGroup_iff e).mpr h
  exact .inr (.inr (sum_torsion_reflects (X := C) (Y := ↥(Cᶜ))).1)

private theorem no_cdh [Nonempty X] [SecondCountableTopology X] [T1Space X]
    [CountableDenseHomogeneousSpace X] (h : restrictedAction X)
    (hi : ¬HasIsolatedPoint X) : False := by
  have hd : ¬DiscreteTopology X := fun _ ↦
    hi ⟨Classical.arbitrary X, isOpen_discrete _⟩
  rcases h with h | h | h
  · have := separable_cdh_countableHomeo_countable (X := X)
    exact countable_not_discrete_not_cdh hd inferInstance
  · have := separable_cdh_abelian_countable (X := X)
    exact countable_not_discrete_not_cdh hd inferInstance
  exact hd separable_t1_cdh_torsion_discrete

private theorem compact_piece [PunctiformSpace X] [T2Space X]
    (h : ¬NowhereLocallyCompactSpace X) :
    ∃ C : Set X, C.Nonempty ∧ IsClopen C ∧ IsCompact C := by
  rw [nowhereLocallyCompactSpace_iff_no_compact_nhds] at h
  push Not at h
  obtain ⟨x,K,hx,hk⟩ := h
  have := isCompact_iff_compactSpace.mp hk
  have := punctiform_subtype K
  have : TotallyDisconnectedSpace K := locallyCompact_t2_punctiform_totallyDisconnected
  let y : K := ⟨x,mem_of_mem_nhds hx⟩
  obtain ⟨V,hv,hy,hs⟩ := exists_clopen_of_closed_subset_open (X := K)
    (isClosed_singleton (x := y)) (isOpen_interior (s := K) |>.preimage continuous_subtypeVal)
    (singleton_subset_iff.mpr (mem_interior_iff_mem_nhds.mpr hx))
  have hc := hv.isClosed.isCompact.image continuous_subtypeVal
  refine ⟨Subtype.val '' V,⟨x,y,hy rfl,rfl⟩,⟨hc.isClosed,?_⟩,hc⟩
  obtain ⟨U,hu,he⟩ := isOpen_induced_iff.mp hv.isOpen
  have heq : Subtype.val '' V = U ∩ interior K := by
    ext z
    constructor
    · rintro ⟨w,hw,rfl⟩
      exact ⟨show w ∈ Subtype.val ⁻¹' U by rwa [he],hs hw⟩
    rintro ⟨hz,hz'⟩
    exact ⟨⟨z,interior_subset hz'⟩,he ▸ hz,rfl⟩
  rw [heq]
  exact hu.inter isOpen_interior

private theorem crowded_clopen (hi : ¬HasIsolatedPoint X) {C : Set X} (ho : IsOpen C) :
    ¬HasIsolatedPoint C := by
  rintro ⟨x,hx⟩
  exact hi ⟨x.val,by simpa using ho.isOpenMap_subtypeVal _ hx⟩

private theorem nowhere [PunctiformSpace X] [T2Space X] [SecondCountableTopology X]
    (h : restrictedAction X) (hi : ¬HasIsolatedPoint X) : NowhereLocallyCompactSpace X := by
  by_contra hn
  obtain ⟨C,hne,hc,hk⟩ := compact_piece hn
  have := hne.to_subtype
  have := isCompact_iff_compactSpace.mp hk
  have := punctiform_subtype C
  have : ZeroDimensionalSpace C := sigmaCompact_regular_t1_punctiform_zeroDimensional
  have hi' := crowded_clopen hi hc.isOpen
  have := compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous hi'
  exact no_cdh (restrict_clopen h hc) hi'


private theorem finite_piece [T2Space X] (h : restrictedAction X) {D : Set X}
    (ho : ∀ x ∈ D, IsOpen ({x} : Set X))
    (hb : ∀ x ∉ D, ∀ U : Set X, IsOpen U → x ∈ U → Dᶜ ∈ 𝓝 x ∨ (D \ U).Finite) :
    D.Finite := by
  have he := extend_isolated ho hb
  have hd : IsDiscrete D := isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨_, ho x hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  have := isDiscrete_iff_discreteTopology.mp hd
  apply finite_coe_iff.mp
  rcases h with h | h | h
  · choose f hf using he
    have hinj : Function.Injective f := by
      intro e g heg
      ext x
      rw [← hf, heg, hf]
    have := CountableHomeomorphismGroup.out (X := X)
    have : CountableHomeomorphismGroup D := ⟨hinj.countable⟩
    exact discrete_countableHomeo_finite
  · have : AbelianHomeomorphismGroup D := by
      constructor
      intro e d
      obtain ⟨f,hf⟩ := he e
      obtain ⟨g,hg⟩ := he d
      ext x
      change (d (e x)).val = (e (d x)).val
      rw [← hg, ← hf, ← hf, ← hg]
      exact congrArg (fun u : X ≃ₜ X ↦ u x) (AbelianHomeomorphismGroup.out f g)
    exact discrete_abelianHomeo_finite
  have : TorsionHomeomorphismGroup D := by
    constructor
    intro e
    obtain ⟨f, hf⟩ := he e
    obtain ⟨n, hn, hn'⟩ := TorsionHomeomorphismGroup.out f
    have hs : Function.Semiconj (Subtype.val : D → X) e f := fun x ↦ (hf x).symm
    exact ⟨n, hn, funext fun x ↦ Subtype.ext ((hs.iterate_right n x).trans (congrFun hn' _))⟩
  exact discrete_torsionHomeo_finite

private theorem finite_isolates [T2Space X] [SequentialSpace X] (h : restrictedAction X) :
    {x : X | IsOpen ({x} : Set X)}.Finite := by
  let A := {x : X | IsOpen ({x} : Set X)}
  have hc : IsClosed A := by
    apply IsSeqClosed.isClosed
    intro u p hu ht
    by_contra hp
    have hpu : p ∉ range u := fun ⟨n, hn⟩ ↦ hp (hn ▸ hu n)
    have hr : (range u).Finite := by
      apply finite_piece h
      · rintro _ ⟨n, rfl⟩
        exact hu n
      intro x hx U ho hU
      by_cases he : x = p
      · subst x
        right
        obtain ⟨N, hN⟩ := eventually_atTop.mp (ht (ho.mem_nhds hU))
        apply ((finite_lt_nat N).image u).subset
        rintro _ ⟨⟨n, rfl⟩, hn⟩
        exact ⟨n, lt_of_not_ge fun g ↦ hn (hN n g), rfl⟩
      left
      have hm : x ∉ insert p (range u) := fun h ↦ h.elim he hx
      exact mem_of_superset (ht.isCompact_insert_range.isClosed.isOpen_compl.mem_nhds hm)
        (compl_subset_compl.mpr (subset_insert _ _))
    exact hpu (hr.isClosed.mem_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n))
  exact finite_piece h (D := A) (fun _ h ↦ h) fun _ h _ _ _ ↦ .inl (hc.isOpen_compl.mem_nhds h)

private theorem remainder [T2Space X] [SecondCountableTopology X] [PunctiformSpace X]
    (h : restrictedAction X) (hn : ¬Finite X) :
    ∃ C : Set X, C.Nonempty ∧ IsClopen C ∧ ¬HasIsolatedPoint C ∧ NowhereLocallyCompactSpace C := by
  let A := {x : X | IsOpen ({x} : Set X)}
  have hf := finite_isolates h
  have hc : IsClopen Aᶜ := IsClopen.compl ⟨hf.isClosed,
    isOpen_iff_forall_mem_open.2 fun x hx ↦ ⟨{x}, singleton_subset_iff.2 hx, hx, rfl⟩⟩
  have hne : Aᶜ.Nonempty := by
    by_contra he
    exact hn (finite_univ_iff.mp (hf.subset fun x _ ↦ by_contra fun hx ↦ he ⟨x,hx⟩))
  have hi : ¬HasIsolatedPoint ↥(Aᶜ) := by
    rintro ⟨x,hx⟩
    exact x.property (show IsOpen ({x.val} : Set X) by
      simpa using hc.isOpen.isOpenMap_subtypeVal _ hx)
  have := punctiform_subtype Aᶜ
  exact ⟨_,hne,hc,hi,nowhere (restrict_clopen h hc) hi⟩

private theorem finite_polish [IsCompletelyMetrizableSpace X] [SecondCountableTopology X]
    [ZeroDimensionalSpace X] (h : restrictedAction X) : Finite X := by
  have : PunctiformSpace X := totallyDisconnected_punctiform
  by_contra hn
  obtain ⟨C,hne,hc,hi,hnow⟩ := remainder h hn
  have := hne.to_subtype
  have := hc.isClosed.isCompletelyMetrizableSpace
  have : ZeroDimensionalSpace C := zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  have := nowhereLocallyCompact_zeroDimensional_polish_countableDenseHomogeneous (X := C)
  exact no_cdh (restrict_clopen h hc) hi


private theorem finite_baire [PunctiformSpace X] [T2Space X] [SecondCountableTopology X]
    [BaireSpace X] [SigmaCompactSpace X] (h : restrictedAction X) : Finite X := by
  by_contra hn
  obtain ⟨C,hne,hc,_,hnow⟩ := remainder h hn
  have := sigmaCompact_of_isClosed hc.isClosed
  have := baireSpace_of_isOpen hc.isOpen
  exact (sigmaCompact_t2_baire_nowhereLocallyCompact_isEmpty (X := C)).false
    (Classical.choice hne.to_subtype)

/-- A countable Hausdorff Baire space with countably many homeomorphisms is finite. -/
theorem countable_baire_countableHomeo_finite [Countable X] [T2Space X] [BaireSpace X]
    [CountableHomeomorphismGroup X] : Finite X :=
  finite_of_finite_isolated countable_baire_dense
    finite_isolated_of_countable_countableHomeomorphismGroup

/-- A countable sequential Hausdorff Baire space with torsion homeomorphism group is finite. -/
theorem countable_baire_sequential_torsion_finite [Countable X] [T2Space X] [BaireSpace X]
    [SequentialSpace X] [TorsionHomeomorphismGroup X] : Finite X :=
  finite_of_finite_isolated countable_baire_dense (finite_isolates (.inr (.inr inferInstance)))

/-- In a crowded second-countable Hausdorff punctiform space, a countable
homeomorphism group rules out compact neighbourhoods. -/
theorem punctiform_countableHomeo_nowhere [PunctiformSpace X] [T2Space X]
    [SecondCountableTopology X] [CountableHomeomorphismGroup X] (hi : ¬HasIsolatedPoint X) :
    NowhereLocallyCompactSpace X :=
  nowhere (.inl inferInstance) hi

/-- A zero-dimensional Polish space with a countable homeomorphism group is finite. -/
theorem polish_zeroDim_countableHomeo_finite [IsCompletelyMetrizableSpace X]
    [SecondCountableTopology X] [ZeroDimensionalSpace X] [CountableHomeomorphismGroup X] :
    Finite X :=
  finite_polish (.inl inferInstance)

/-- A second-countable Hausdorff σ-compact punctiform Baire space with a
countable homeomorphism group is finite. -/
theorem baire_punctiform_countableHomeo_finite [PunctiformSpace X] [T2Space X]
    [SecondCountableTopology X] [BaireSpace X] [SigmaCompactSpace X]
    [CountableHomeomorphismGroup X] : Finite X :=
  finite_baire (.inl inferInstance)

/-- In a crowded second-countable Hausdorff punctiform space, a commutative
homeomorphism group rules out compact neighbourhoods. -/
theorem punctiform_abelian_nowhere [PunctiformSpace X] [T2Space X] [SecondCountableTopology X]
    [AbelianHomeomorphismGroup X] (hi : ¬HasIsolatedPoint X) : NowhereLocallyCompactSpace X :=
  nowhere (.inr (.inl inferInstance)) hi

/-- A zero-dimensional Polish space with a commutative homeomorphism group is finite. -/
theorem polish_zeroDim_abelian_finite [IsCompletelyMetrizableSpace X] [SecondCountableTopology X]
    [ZeroDimensionalSpace X] [AbelianHomeomorphismGroup X] : Finite X :=
  finite_polish (.inr (.inl inferInstance))

/-- A second-countable Hausdorff σ-compact punctiform Baire space with a
commutative homeomorphism group is finite. -/
theorem baire_punctiform_abelian_finite [PunctiformSpace X] [T2Space X]
    [SecondCountableTopology X] [BaireSpace X] [SigmaCompactSpace X]
    [AbelianHomeomorphismGroup X] : Finite X :=
  finite_baire (.inr (.inl inferInstance))

/-- In a crowded second-countable Hausdorff punctiform space, a torsion
homeomorphism group rules out compact neighbourhoods. -/
theorem punctiform_torsion_nowhere [PunctiformSpace X] [T2Space X] [SecondCountableTopology X]
    [TorsionHomeomorphismGroup X] (hi : ¬HasIsolatedPoint X) : NowhereLocallyCompactSpace X :=
  nowhere (.inr (.inr inferInstance)) hi

/-- A zero-dimensional Polish space with a torsion homeomorphism group is finite. -/
theorem polish_zeroDim_torsion_finite [IsCompletelyMetrizableSpace X] [SecondCountableTopology X]
    [ZeroDimensionalSpace X] [TorsionHomeomorphismGroup X] : Finite X :=
  finite_polish (.inr (.inr inferInstance))

/-- A second-countable Hausdorff σ-compact punctiform Baire space with a
torsion homeomorphism group is finite. -/
theorem baire_punctiform_torsion_finite [PunctiformSpace X] [T2Space X]
    [SecondCountableTopology X] [BaireSpace X] [SigmaCompactSpace X]
    [TorsionHomeomorphismGroup X] : Finite X :=
  finite_baire (.inr (.inr inferInstance))

end TopologyByExample.HomeoGroups

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.RigidRetraction
section _Consolidated_013

/-!
# A rigid space retracting onto a nonempty separable Hausdorff space

Attach a different finite chain above each term of a dense sequence. The sizes
of the closure and least open neighbourhood of an added point determine both
the chain and the point in that chain.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.RigidRetraction

universe u

/-- The original space together with one chain of each positive finite size. -/
inductive Space (X : Type u) : Type u
  | base (x : X)
  | node (n : ℕ) (i : Fin (n + 1))

open Space

variable {X : Type u}

/-- The inclusion of the original space. -/
def includeBase : X → Space X := base

private theorem node_injective (n : ℕ) : Injective (node n : Fin (n + 1) → Space X) := by
  intro _ _ h
  cases h
  rfl

/-- The first chain already gives an inhabited space. -/
instance : Nonempty (Space X) := ⟨node 0 0⟩

variable [TopologicalSpace X] [Nonempty X] [SeparableSpace X]

/-- Collapse the chain of size `n + 1` to term `n` of the dense sequence. -/
def retract : Space X → X
  | base x => x
  | node n _ => denseSeq X n

/-- The collapse map fixes the original space pointwise. -/
theorem leftInverse : LeftInverse (retract (X := X)) includeBase := fun _ ↦ rfl

/-- Open sets have an open trace on the original space, are upward closed on
each chain, and contain any chain whose attachment point belongs to the trace. -/
instance : TopologicalSpace (Space X) where
  IsOpen U := IsOpen (includeBase ⁻¹' U) ∧
    (∀ n (i j : Fin (n + 1)), i ≤ j → node n i ∈ U → node n j ∈ U) ∧
    (∀ n, base (denseSeq X n) ∈ U → ∀ i, node n i ∈ U)
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ _ _ ↦ trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter _ _ hs ht :=
    ⟨hs.1.inter ht.1, fun n i j hij h ↦ ⟨hs.2.1 n i j hij h.1, ht.2.1 n i j hij h.2⟩,
      fun n h i ↦ ⟨hs.2.2 n h.1 i, ht.2.2 n h.2 i⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · intro n i j hij h
      obtain ⟨s, hs, hi⟩ := mem_sUnion.mp h
      exact mem_sUnion.mpr ⟨s, hs, (hS s hs).2.1 n i j hij hi⟩
    · intro n h i
      obtain ⟨s, hs, hx⟩ := mem_sUnion.mp h
      exact mem_sUnion.mpr ⟨s, hs, (hS s hs).2.2 n hx i⟩

/-- Inclusion is continuous by the open trace condition. -/
theorem continuous_includeBase : Continuous (includeBase (X := X)) :=
  continuous_def.mpr fun _ h ↦ h.1

/-- Inverse images under the collapse map include whole chains. -/
theorem continuous_retract : Continuous (retract (X := X)) :=
  continuous_def.mpr fun _ h ↦ ⟨h, fun _ _ _ _ hi ↦ hi, fun _ hx _ ↦ hx⟩

/-- The original space embeds as a closed subspace. -/
theorem isClosedEmbedding_includeBase : IsClosedEmbedding (includeBase (X := X)) := by
  refine ⟨IsEmbedding.of_comp continuous_includeBase continuous_retract IsEmbedding.id, ?_⟩
  apply isOpen_compl_iff.mp
  refine ⟨?_, ?_, ?_⟩
  · simp
  · intro n i j _ _
    simp [includeBase]
  · intro n h
    exact (h (mem_range_self (denseSeq X n))).elim

private theorem open_tail (n : ℕ) (i : Fin (n + 1)) :
    IsOpen ((node n : Fin (n + 1) → Space X) '' Ici i) := by
  refine ⟨?_, ?_, ?_⟩
  · convert (isOpen_empty : IsOpen (∅ : Set X)) using 1
    ext
    simp [includeBase]
  · intro m j k hjk hj
    obtain ⟨l, hl, he⟩ := hj
    cases he
    exact ⟨k, le_trans hl hjk, rfl⟩
  · intro m h
    simp at h

private theorem specializes_node {p : Space X} {n : ℕ} {i : Fin (n + 1)} :
    p ⤳ node n i ↔ p ∈ node n '' Ici i := by
  constructor
  · exact fun h ↦ specializes_iff_forall_open.mp h _ (open_tail n i)
      ⟨i, mem_Ici.mpr le_rfl, rfl⟩
  · rintro ⟨j, hj, rfl⟩
    exact specializes_iff_forall_open.mpr fun _ ho hi ↦ ho.2.1 n i j hj hi

private theorem node_specializes_base (n : ℕ) (i : Fin (n + 1)) :
    node n i ⤳ base (denseSeq X n) :=
  specializes_iff_forall_open.mpr fun _ ho hx ↦ ho.2.2 n hx i

/-- The singleton tops of the chains form a countable π-base. -/
theorem countablePiWeight : CountablePiWeight (Space X) := by
  let last : ℕ → Space X := fun n ↦ node n ⊤
  apply CountablePiWeight.of_isolated (countable_range last)
  rintro U ho ⟨p, hp⟩
  have pick : ∃ n, last n ∈ U := by
    cases p with
    | base x =>
      obtain ⟨n, hn⟩ := (denseRange_denseSeq X).exists_mem_open ho.1 ⟨x, hp⟩
      exact ⟨n, ho.2.2 n hn _⟩
    | node n i => exact ⟨n, ho.2.1 n i ⊤ le_top hp⟩
  obtain ⟨n, hn⟩ := pick
  refine ⟨last n, mem_range_self _, hn, ?_⟩
  simpa only [Ici_top, image_singleton] using open_tail (X := X) n ⊤

/-- Each added point specializes to a distinct point of the original space. -/
theorem not_t1Space : ¬ T1Space (Space X) := by
  intro h
  cases (node_specializes_base (X := X) 0 0).eq

private theorem tail_size (n : ℕ) (i : Fin (n + 1)) :
    {p : Space X | p ⤳ node n i}.ncard = n + 1 - i.val := by
  have he : {p : Space X | p ⤳ node n i} = node n '' Ici i :=
    Set.ext fun _ ↦ specializes_node
  rw [he, ncard_image_of_injective _ (node_injective n), ncard_eq_toFinset_card']
  simp

private theorem tail_size_map (e : Space X ≃ₜ Space X) (p : Space X) :
    {q | q ⤳ e p}.ncard = {q | q ⤳ p}.ncard := by
  have he : {q | q ⤳ e p} = e '' {q | q ⤳ p} := by
    ext q
    constructor
    · intro h
      refine ⟨e.symm q, ?_, e.apply_symm_apply q⟩
      simpa using (show q ⤳ e p from h).map e.symm.continuous
    · rintro ⟨r, hr, rfl⟩
      exact (show r ⤳ p from hr).map e.continuous
  rw [he, ncard_image_of_injective _ e.injective]

variable [T2Space X]

private theorem node_closure (n : ℕ) (i : Fin (n + 1)) :
    closure ({node n i} : Set (Space X)) =
      insert (base (denseSeq X n)) (node n '' Iic i) := by
  ext p
  rw [← specializes_iff_mem_closure]
  constructor
  · intro h
    cases p with
    | base x =>
      have he : denseSeq X n = x := (h.map continuous_retract).eq
      exact .inl (congrArg base he.symm)
    | node m j =>
      obtain ⟨k, hk, he⟩ := specializes_node.mp h
      cases he
      exact .inr ⟨j, hk, rfl⟩
  · rintro (rfl | ⟨j, hj, rfl⟩)
    · exact node_specializes_base n i
    · exact specializes_node.mpr ⟨i, hj, rfl⟩

private theorem closure_size (n : ℕ) (i : Fin (n + 1)) :
    (closure ({node n i} : Set (Space X))).ncard = i.val + 2 := by
  have hne : base (denseSeq X n) ∉ node n '' Iic i := by simp
  rw [node_closure, ncard_insert_of_notMem hne, ncard_image_of_injective _ (node_injective n),
    ncard_eq_toFinset_card']
  simp

private theorem closed_base (x : X) : IsClosed ({base x} : Set (Space X)) := by
  simpa [includeBase] using isClosedEmbedding_includeBase.isClosedMap {x} isClosed_singleton

private theorem fixed_node (e : Space X ≃ₜ Space X) (n : ℕ) (i : Fin (n + 1)) :
    e (node n i) = node n i := by
  have hc : (closure {e (node n i)}).ncard = i.val + 2 := by
    rw [← image_singleton, ← e.image_closure, ncard_image_of_injective _ e.injective,
      closure_size]
  have ht := tail_size_map e (node n i)
  rw [tail_size] at ht
  cases he : e (node n i) with
  | base x =>
    rw [he, (closed_base x).closure_eq, ncard_singleton] at hc
    omega
  | node m j =>
    rw [he, closure_size] at hc
    rw [he, tail_size] at ht
    have hmn : m = n := by omega
    subst m
    have hji : j = i := Fin.ext (by omega)
    rw [hji]

private theorem fixed_base (e : Space X ≃ₜ Space X) (x : X) : e (base x) = base x := by
  have heq : retract ∘ e ∘ includeBase = (id : X → X) := by
    refine (denseRange_denseSeq X).equalizer
      (continuous_retract.comp (e.continuous.comp continuous_includeBase)) continuous_id ?_
    funext n
    have hs := ((node_specializes_base (X := X) n 0).map e.continuous).map continuous_retract
    rw [fixed_node] at hs
    exact hs.eq.symm
  cases h : e (base x) with
  | base y =>
    have hx : retract (e (base x)) = x := congrFun heq x
    rw [h] at hx
    exact congrArg base hx
  | node n i =>
    have hn := e.injective (h.trans (fixed_node e n i).symm)
    cases hn

/-- Homeomorphisms fix all chain points, hence the dense sequence and its closure. -/
theorem rigid : RigidSpace (Space X) := by
  refine ⟨fun e ↦ ?_⟩
  ext p
  cases p with
  | base x => exact fixed_base e x
  | node n i => exact fixed_node e n i

/-- Distinct points are topologically distinguishable by rigidity. -/
theorem t0Space : T0Space (Space X) := by
  have := rigid (X := X)
  exact rigid_t0Space

/-- Every nonempty separable Hausdorff space is a closed retract of a rigid space. -/
theorem rigid_retraction : RigidSpace (Space X) ∧ IsClosedEmbedding (includeBase (X := X)) ∧
    Continuous (retract (X := X)) ∧ LeftInverse (retract (X := X)) includeBase ∧
    CountablePiWeight (Space X) ∧ T0Space (Space X) ∧ ¬ T1Space (Space X) :=
  ⟨rigid, isClosedEmbedding_includeBase, continuous_retract, leftInverse, countablePiWeight,
    t0Space, not_t1Space⟩

end TopologyByExample.RigidRetraction

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.RigidStarTree
section _Consolidated_014

/-!
# Uniquely homogeneous trees from rigid hyperconnected spaces

A coordinate test recognises the stars as the maximal hyperconnected subspaces
of a tree. Rigidity on each star then forces every homeomorphism to be a left
translation. To build suitable stars we adjoin a product with the real line
to a rigid hyperconnected core by prescribing limits of disjoint sequences.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RigidStarTree

open FreeGroup
open LargeBlockTrees (coord star)

variable {A B : Type}

/-- The tree of copies of a block B. The label of the centre is e none. -/
def Tree (_e : Option A ≃ B) := FreeGroup A

/-- Identify the vertices with words in the free group. -/
def vertex (e : Option A ≃ B) : FreeGroup A ≃ Tree e := Equiv.refl _

/-- Read a block along an outgoing star of the tree. -/
def arm (e : Option A ≃ B) (g : FreeGroup A) : B → Tree e := vertex e ∘ star g ∘ e.symm

/-- Projection to one block by the first step from its centre. -/
def project (e : Option A ≃ B) (g : FreeGroup A) : Tree e → B := e ∘ coord g ∘ (vertex e).symm

variable {e : Option A ≃ B}

/-- Each coordinate projection retracts onto the corresponding star. -/
theorem retract (e : Option A ≃ B) (g : FreeGroup A) :
    Function.LeftInverse (project e g) (arm e g) := by
  intro b
  simp [project, arm, LargeBlockTrees.own]

private theorem away {j g : FreeGroup A} (h : j ≠ g) (b : B) :
    project e j (arm e g b) = e (coord j g) := by
  simp [project, arm, LargeBlockTrees.away h]

private theorem separate {z w : Tree e} (h : ∀ g, project e g z = project e g w) : z = w :=
  (vertex e).symm.injective (LargeBlockTrees.distinguish fun g ↦ e.injective (h g))

instance (e : Option A ≃ B) [Nontrivial B] : Nontrivial (Tree e) :=
  (retract e 1).injective.nontrivial

variable [TopologicalSpace B]

instance (e : Option A ≃ B) : TopologicalSpace (Tree e) where
  IsOpen U := ∀ g, IsOpen (arm e g ⁻¹' U)
  isOpen_univ := fun _ ↦ isOpen_univ
  isOpen_inter _ _ hu hv := fun g ↦ (hu g).inter (hv g)
  isOpen_sUnion S hs := by
    intro g
    rw [preimage_sUnion]
    exact isOpen_biUnion fun U hu ↦ hs U hu g

private theorem op {U : Set (Tree e)} : IsOpen U ↔ ∀ g, IsOpen (arm e g ⁻¹' U) := Iff.rfl

/-- Inclusion of a star is continuous. -/
theorem arm_cont (e : Option A ≃ B) (g : FreeGroup A) : Continuous (arm e g) :=
  continuous_def.mpr fun _ hu ↦ op.mp hu g

/-- Each projection is continuous. -/
theorem project_cont (e : Option A ≃ B) (j : FreeGroup A) : Continuous (project e j) := by
  refine continuous_def.mpr fun U hu ↦ op.mpr fun g ↦ ?_
  rw [← preimage_comp]
  by_cases h : j = g
  · rw [h, (retract e g).id]
    exact hu
  rw [show project e j ∘ arm e g = fun _ ↦ e (coord j g) from funext (away h)]
  exact hu.preimage continuous_const

instance (e : Option A ≃ B) [T1Space B] : T1Space (Tree e) := by
  constructor
  intro z
  apply isOpen_compl_iff.mp
  refine op.mpr fun g ↦ ?_
  rw [preimage_compl]
  exact ((finite_singleton z).preimage (retract e g).injective.injOn).isClosed.isOpen_compl

section

variable [Nontrivial B] [T1Space B] [PreirreducibleSpace B]

private theorem single (f : B → Tree e) (hf : Continuous f) (hi : Function.Injective f) :
    ∃ j, ∀ b, arm e j (project e j (f b)) = f b := by
  obtain ⟨u, v, huv⟩ := exists_pair_ne B
  obtain ⟨j, hj⟩ := not_forall.mp (mt separate (hi.ne huv))
  refine ⟨j, fun b ↦ separate fun k ↦ ?_⟩
  by_cases h : k = j
  · rw [h, retract]
  rw [away h]
  by_contra hn
  have hm : ∃ a, project e j (f a) ≠ e (coord j k) := by
    by_contra! he
    exact hj ((he u).trans (he v).symm)
  obtain ⟨a, ha⟩ := hm
  obtain ⟨w, hw, hw'⟩ := nonempty_preirreducible_inter
    ((isClosed_singleton (x := e (coord j k))).isOpen_compl.preimage
      ((project_cont e j).comp hf))
    ((isClosed_singleton (x := e (coord k j))).isOpen_compl.preimage
      ((project_cont e k).comp hf)) ⟨a, ha⟩ ⟨b, Ne.symm hn⟩
  exact (LargeBlockTrees.pair (Ne.symm h) ((vertex e).symm (f w))).elim
    (fun he ↦ hw (congrArg e he)) (fun he ↦ hw' (congrArg e he))

variable [RigidSpace B]

private theorem along (f : Tree e ≃ₜ Tree e) (g : FreeGroup A) :
    ∃ j, ∀ b, f (arm e g b) = arm e j b := by
  obtain ⟨j, hj⟩ := single (f ∘ arm e g) (f.continuous.comp (arm_cont _ _))
    (f.injective.comp (retract _ _).injective)
  obtain ⟨k, hk⟩ := single (f.symm ∘ arm e j) (f.symm.continuous.comp (arm_cont _ _))
    (f.symm.injective.comp (retract _ _).injective)
  simp only [Function.comp_apply] at hj hk
  have he : g = k := by
    by_contra hn
    have all (b : B) : e (coord g k) = b := by
      have h := hk (project e j (f (arm e g b)))
      rw [hj, f.symm_apply_apply] at h
      simpa only [away hn, retract e g b] using congrArg (project e g) h
    obtain ⟨a, b, hab⟩ := exists_pair_ne B
    exact hab ((all a).symm.trans (all b))
  subst k
  let H : B ≃ₜ B :=
    { toFun := project e j ∘ f ∘ arm e g
      invFun := project e g ∘ f.symm ∘ arm e j
      left_inv := fun b ↦ by simp only [Function.comp_apply, hj, f.symm_apply_apply, retract e g b]
      right_inv := fun b ↦ by simp only [Function.comp_apply, hk, f.apply_symm_apply, retract e j b]
      continuous_toFun := (project_cont _ _).comp (f.continuous.comp (arm_cont _ _))
      continuous_invFun := (project_cont _ _).comp (f.symm.continuous.comp (arm_cont _ _)) }
  refine ⟨j, fun b ↦ ?_⟩
  have he : project e j (f (arm e g b)) = b :=
    DFunLike.congr_fun (RigidSpace.out H) b
  exact (hj b).symm.trans (congrArg _ he)

/-- Every homeomorphism acts by left translation on the free group. -/
theorem translations (f : Tree e ≃ₜ Tree e) (x y : FreeGroup A) :
    f (vertex e y) = vertex e ((vertex e).symm (f (vertex e x)) * x⁻¹ * y) := by
  let H (g : FreeGroup A) := (vertex e).symm (f (vertex e g))
  have h (g : FreeGroup A) (n : A) : H (g * of n) = H g * of n := by
    obtain ⟨j, hj⟩ := along f g
    have hh : H g = j := by
      simpa [H, arm, LargeBlockTrees.star] using congrArg (vertex e).symm (hj (e none))
    rw [hh]
    simpa [H, arm, LargeBlockTrees.star] using congrArg (vertex e).symm (hj (e (some n)))
  apply (vertex e).symm.injective
  rw [Equiv.symm_apply_apply]
  apply LargeBlockTrees.propagate (fun g ↦ H g = H x * x⁻¹ * g) _ (x := x) (by simp)
  intro g n
  rw [h, ← mul_assoc, mul_left_inj]

omit [Nontrivial B] [T1Space B] [PreirreducibleSpace B] [RigidSpace B] in
private theorem shift_cont (e : Option A ≃ B) (a : FreeGroup A) :
    Continuous (vertex e ∘ (a * ·) ∘ (vertex e).symm) := by
  refine continuous_def.mpr fun W hu ↦ op.mpr fun g ↦ ?_
  have he : (vertex e ∘ (a * ·) ∘ (vertex e).symm) ∘ arm e g = arm e (a*g) := by
    funext b
    simp only [Function.comp_apply, arm, Equiv.symm_apply_apply]
    cases e.symm b <;> simp [LargeBlockTrees.star, mul_assoc]
  rw [← preimage_comp, he]
  exact op.mp hu (a*g)

private def shift (e : Option A ≃ B) (a : FreeGroup A) : Tree e ≃ₜ Tree e where
  toFun := vertex e ∘ (a * ·) ∘ (vertex e).symm
  invFun := vertex e ∘ (a⁻¹ * ·) ∘ (vertex e).symm
  left_inv := by intro x; simp
  right_inv := by intro x; simp
  continuous_toFun := shift_cont _ _
  continuous_invFun := shift_cont _ _

/-- A tree of copies of a rigid hyperconnected T₁ block is uniquely homogeneous. -/
theorem unique (e : Option A ≃ B) : UniquelyHomogeneousSpace (Tree e) := by
  constructor
  intro x y
  obtain ⟨g, rfl⟩ := (vertex e).surjective x
  obtain ⟨k, rfl⟩ := (vertex e).surjective y
  refine ⟨shift e (k * g⁻¹), by simp [shift], fun f he ↦ ?_⟩
  refine Homeomorph.ext fun z ↦ ?_
  obtain ⟨w, rfl⟩ := (vertex e).surjective z
  simpa [he, shift] using translations f g w

end

/-- Core points and a cylinder on the given space. -/
inductive Block (X : Type)
  | core (a : Option ((X × ℝ) × ℕ))
  | tip (y : X × ℝ)

open Block
open LargeBlockTrees (BlockOpen)

variable {X : Type} [TopologicalSpace X] [Nonempty X]

local notation "Y" => X × ℝ
local notation "P" => Option ((X × ℝ) × ℕ)

/-- The sequence in the core assigned to y. -/
def marker (y : X × ℝ) (n : ℕ) : Block X := core (some (y, n))

/-- The cylinder and core keep their topologies and each sequence has
its prescribed limit in the cylinder. -/
structure Open (U : Set (Block X)) : Prop where
  /-- Trace on the core. -/
  inner : BlockOpen (core ⁻¹' U)
  /-- Trace on the added cylinder. -/
  outer : IsOpen (tip ⁻¹' U)
  /-- The convergence condition. -/
  limits : ∀ y, tip y ∈ U → ∀ᶠ n in atTop, marker y n ∈ U

instance : TopologicalSpace (Block X) where
  IsOpen := Open
  isOpen_univ :=
    ⟨⟨fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial,
        fun _ ↦ Eventually.of_forall fun _ ↦ Eventually.of_forall fun _ ↦ trivial⟩,
      isOpen_univ, fun _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := ⟨hu.inner.inter hv.inner, hu.outer.inter hv.outer,
    fun y hy ↦ (hu.limits y hy.1).and (hv.limits y hy.2)⟩
  isOpen_sUnion S hs := by
    constructor
    · constructor
      · rintro a ⟨U, hu, ha⟩
        exact ((hs _ hu).inner.inside a ha).mono fun _ h ↦ mem_sUnion_of_mem h hu
      rintro ⟨a, U, hu, ha⟩
      filter_upwards [(hs _ hu).inner.many ⟨a, ha⟩] with b hb
      exact hb.mono fun _ h ↦ mem_sUnion_of_mem h hu
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs _ hu).outer
    rintro y ⟨U, hu, hy⟩
    exact ((hs _ hu).limits _ hy).mono fun _ h ↦ mem_sUnion_of_mem h hu

private theorem open_iff {U : Set (Block X)} : IsOpen U ↔ Open U := Iff.rfl

instance : Nontrivial (Block X) :=
  ⟨core none, tip (Classical.arbitrary X, 0), by simp⟩

private theorem core_open (V : Set P) (hv : BlockOpen V) :
    IsOpen (core '' V : Set (Block X)) := by
  refine open_iff.mpr ⟨?_, ?_, ?_⟩
  · rwa [preimage_image_eq _ (show Function.Injective core from fun _ _ h ↦ core.inj h)]
  · rw [show tip ⁻¹' (core '' V) = (∅ : Set Y) by ext; simp]
    exact isOpen_empty
  simp

private theorem tip_cont : Continuous (tip : Y → Block X) :=
  continuous_def.mpr fun _ hu ↦ (open_iff.mp hu).outer

private theorem extra_open {V : Set Y} (hv : IsOpen V) :
    IsOpen (range core ∪ tip '' V : Set (Block X)) := by
  refine open_iff.mpr ⟨LargeBlockTrees.cc_open ?_, ?_, ?_⟩
  · simp
  · rw [show tip ⁻¹' (range core ∪ tip '' V) = V by ext; simp]
    exact hv
  exact fun _ _ ↦ Eventually.of_forall fun n ↦ Or.inl (mem_range_self _)

/-- The cylinder has its original subspace topology. -/
theorem tip_embedding : IsEmbedding (tip : Y → Block X) := by
  refine ⟨isInducing_iff_nhds.mpr ?_, fun _ _ h ↦ tip.inj h⟩
  intro y
  refine le_antisymm ((tendsto_iff_comap).mp (tip_cont.tendsto y)) ?_
  intro S hs
  obtain ⟨U, hu, ho, hy⟩ := mem_nhds_iff.mp hs
  exact mem_comap.mpr ⟨_, (extra_open ho).mem_nhds (Or.inr (mem_image_of_mem tip hy)),
    fun a ha ↦ hu (by simpa using ha)⟩

instance [T1Space X] : T1Space (Block X) := by
  constructor
  rintro (a | y)
  · refine isOpen_compl_iff.mp (open_iff.mpr ⟨LargeBlockTrees.cc_open ?_, ?_, ?_⟩)
    · rw [preimage_compl, compl_compl]
      exact (countable_singleton _).preimage (fun _ _ h ↦ core.inj h)
    · rw [preimage_compl, show tip ⁻¹' {core a} = (∅ : Set Y) by ext; simp]
      simp
    intro y _
    cases a with
    | none => simp [marker]
    | some p =>
      filter_upwards [eventually_gt_atTop p.2] with n hn
      exact fun h ↦ hn.ne (congrArg Prod.snd (Option.some.inj (core.inj h))).symm
  refine isOpen_compl_iff.mp (open_iff.mpr ⟨LargeBlockTrees.cc_open ?_, ?_, ?_⟩)
  · rw [preimage_compl, compl_compl, show core ⁻¹' {tip y} = (∅ : Set P) by ext; simp]
    exact countable_empty
  · rw [preimage_compl, show tip ⁻¹' {tip y} = {y} by ext; simp]
    exact isClosed_singleton.isOpen_compl
  simp [marker]

instance : PreirreducibleSpace (Block X) := by
  have meet {U : Set (Block X)} (ho : IsOpen U) (hn : U.Nonempty) :
      (core ⁻¹' U).Nonempty := by
    obtain ⟨a | y, h⟩ := hn
    · exact ⟨a, h⟩
    obtain ⟨n, hn⟩ := ((open_iff.mp ho).limits y h).exists
    exact ⟨_, hn⟩
  refine PreirreducibleSpace.of_forall_nonempty_inter fun U V hu hv hu' hv' ↦ ?_
  obtain ⟨a, ha⟩ := LargeBlockTrees.meet (open_iff.mp hu).inner (open_iff.mp hv).inner
    (meet hu hu') (meet hv hv')
  exact ⟨core a, ha⟩

/-- A continuous map on a preconnected first-countable domain that meets
the core is constant there and hence everywhere. -/
theorem trapped [T1Space X] {D : Type*} [TopologicalSpace D] [FirstCountableTopology D]
    [PreconnectedSpace D] (f : D → Block X) (hf : Continuous f) {d : D} {a : P}
    (h : f d = core a) (z : D) : f z = core a := by
  let S := f ⁻¹' {core a}
  have hc : IsClosed S := isClosed_singleton.preimage hf
  have ho : IsOpen S := by
    apply isClosed_compl_iff.mp
    apply isClosed_of_closure_subset
    intro y hy hm
    obtain ⟨s, hs, ht⟩ := mem_closure_iff_seq_limit.mp hy
    let V := core ⁻¹' range (f ∘ s)
    have hv : V.Countable := (countable_range _).preimage (fun _ _ h ↦ core.inj h)
    have h0 : a ∈ Vᶜ := by
      rintro ⟨n, hn⟩
      exact hs n hn
    have hU := core_open Vᶜ (LargeBlockTrees.cc_open (by simpa using hv))
    have he := (hf.continuousAt.tendsto.comp ht)
    rw [show f y = core a from hm] at he
    obtain ⟨n, b, hb, hn⟩ := (he.eventually (hU.eventually_mem (mem_image_of_mem core h0))).exists
    exact hb ⟨n, hn.symm⟩
  rcases preconnectedSpace_iff_clopen.mp (inferInstance : PreconnectedSpace D) S ⟨hc, ho⟩ with
    he | he
  · exact absurd he (ne_empty_iff_nonempty.mpr ⟨d, h⟩)
  exact show z ∈ S by rw [he]; trivial

private theorem core_image [T1Space X] (f : Block X ≃ₜ Block X) (a : P) :
    ∃ b, f (core a) = core b := by
  cases h : f (core a) with
  | core b => exact ⟨b, rfl⟩
  | tip y =>
    let u (t : ℝ) := f.symm (tip (y.1, t))
    have hu : Continuous u :=
      f.symm.continuous.comp (tip_cont.comp (continuous_const.prodMk continuous_id))
    have he : u y.2 = core a := f.symm_apply_eq.mpr h.symm
    have hn := f.symm.injective ((trapped u hu he (y.2 + 1)).trans he.symm)
    exact (one_ne_zero (add_eq_left.mp (congrArg Prod.snd (tip.inj hn)))).elim

private theorem core_fixed [T1Space X] (f : Block X ≃ₜ Block X) (a : P) :
    f (core a) = core a := by
  choose g hg using core_image f
  have hi : Function.Injective g := fun x y h ↦
    core.inj (f.injective (by rw [hg, hg, h]))
  have ho (V) (hv : BlockOpen V) : BlockOpen (g ⁻¹' V) := by
    have he : g ⁻¹' V = core ⁻¹' (f ⁻¹' (core '' V)) := by
      ext x
      simp [hg]
    rw [he]
    exact (open_iff.mp ((core_open V hv).preimage f.continuous)).inner
  rcases LargeBlockTrees.classify_block ho with ⟨t, ht⟩ | he
  · obtain ⟨x, y, hxy⟩ := exists_pair_ne P
    exact (hxy (hi ((ht x).trans (ht y).symm))).elim
  rw [hg, he, id_eq]

private theorem tip_fixed [T1Space X] (f : Block X ≃ₜ Block X) (y : Y) :
    f (tip y) = tip y := by
  cases h : f (tip y) with
  | core a => exact (f.injective (h.trans (core_fixed f a).symm)).symm
  | tip z =>
    by_cases e : z = y
    · rw [e]
    let U : Set (Block X) := (insert (tip y) (range (marker y)))ᶜ
    have ho : IsOpen U := by
      refine open_iff.mpr ⟨LargeBlockTrees.cc_open ?_, ?_, ?_⟩
      · unfold U
        rw [preimage_compl, compl_compl]
        exact ((countable_range _).insert _).preimage (fun _ _ h ↦ core.inj h)
      · rw [show tip ⁻¹' U = {y}ᶜ by ext; simp [U, marker]]
        exact isClosed_singleton.isOpen_compl
      intro w hw
      have hn : w ≠ y := fun he ↦ hw (Or.inl (congrArg tip he))
      exact Eventually.of_forall fun n ↦ by simp [U, marker, Ne.symm hn]
    have hz : f (tip y) ∈ U := by simp [h, U, marker, e]
    obtain ⟨n, hn⟩ := ((open_iff.mp (ho.preimage f.continuous)).limits y hz).exists
    change f (core _) ∈ U at hn
    rw [core_fixed] at hn
    exact (hn (Or.inr (mem_range_self n))).elim

instance [T1Space X] : RigidSpace (Block X) := by
  constructor
  intro f
  refine _root_.Homeomorph.ext ?_
  rintro (a | y)
  · exact core_fixed f a
  exact tip_fixed f y


/-- Adding the marked sequences yields a rigid hyperconnected T₁ block. -/
theorem block [T1Space X] : T1Space (Block X) ∧ PreirreducibleSpace (Block X) ∧
    RigidSpace (Block X) ∧ IsEmbedding (tip : X × ℝ → Block X) :=
  ⟨inferInstance, inferInstance, inferInstance, tip_embedding⟩

/-- Use the spare point of the core as the centre of a star. -/
def root (X : Type) : Block X := core none

open scoped Classical in
/-- Label the root by none and every other point by its own generator. -/
abbrev labeling (X : Type) := Equiv.optionSubtypeNe (root X)

/-- The tree built on the enlarged block. -/
abbrev Extension (X : Type) := Tree (labeling X)

/-- Each such extension of a nonempty T₁ space is uniquely homogeneous. -/
theorem homogeneous [T1Space X] : UniquelyHomogeneousSpace (Extension X) := unique _

/-- Inclusion at height zero in the star of the identity. -/
def includeX (X : Type) (x : X) : Extension X :=
  arm (labeling X) 1 (tip (x, 0))

/-- The original space is embedded in its extension. -/
theorem include_embedding : IsEmbedding (includeX X) := by
  let e := labeling X
  have ha : IsEmbedding (arm e 1) :=
    IsEmbedding.of_leftInverse (retract _ _) (project_cont _ _) (arm_cont _ _)
  exact ha.comp (tip_embedding.comp (IsEmbedding.of_leftInverse
    (fun _ ↦ rfl) continuous_fst (continuous_id.prodMk continuous_const)))

/-- Recover the X-coordinate on the cylinder, choosing a default elsewhere. -/
def read : Block X → X
  | core _ => Classical.arbitrary X
  | tip y => y.1

/-- Project to the star of the identity and then read the X-coordinate. -/
def returnX (X : Type) [Nonempty X] : Extension X → X :=
  read ∘ project (labeling X) 1

omit [TopologicalSpace X] in
/-- Reading on the inclusion recovers its argument. -/
theorem return_include (x : X) : returnX X (includeX X x) = x := by
  unfold returnX includeX
  rw [Function.comp_apply, retract]
  rfl

/-- Although the return map need not be continuous, its composite with any
continuous map from a preconnected first-countable source is continuous. -/
theorem return_cont [T1Space X] {D : Type*} [TopologicalSpace D] [FirstCountableTopology D]
    [PreconnectedSpace D] (f : D → Extension X) (hf : Continuous f) :
    Continuous (returnX X ∘ f) := by
  let g := project (labeling X) 1 ∘ f
  have hg : Continuous g := (project_cont _ _).comp hf
  change Continuous (read ∘ g)
  by_cases h : ∃ d a, g d = core a
  · obtain ⟨d, a, h⟩ := h
    rw [show g = fun _ ↦ core a from funext (trapped g hg h)]
    exact continuous_const
  have all (d : D) : ∃ y, g d = tip y := by
    cases e : g d with
    | core a => exact (h ⟨d, a, e⟩).elim
    | tip y => exact ⟨y, rfl⟩
  choose u hu using all
  have hc : Continuous u := tip_embedding.isInducing.continuous_iff.mpr
    (show Continuous (tip ∘ u) by rw [← show g = tip ∘ u from funext hu]; exact hg)
  rw [show g = tip ∘ u from funext hu]
  exact hc.fst

/-- An embedding in a uniquely homogeneous T₁ space with a left inverse
preserving continuity on preconnected first-countable sources. -/
theorem extension [T1Space X] :
    T1Space (Extension X) ∧ UniquelyHomogeneousSpace (Extension X) ∧
      IsEmbedding (includeX X) ∧ Function.LeftInverse (returnX X) (includeX X) ∧
      ∀ {D : Type} [TopologicalSpace D] [FirstCountableTopology D] [PreconnectedSpace D]
        (f : D → Extension X), Continuous f → Continuous (returnX X ∘ f) :=
  ⟨inferInstance, homogeneous, include_embedding, return_include, fun _ ↦ return_cont _⟩

end TopologyByExample.RigidStarTree

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.ScatteredOpenOrbits
section _Consolidated_015

/-!
# A scattered space with open homeomorphism orbits is discrete

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5591

/-- A scattered space with open homeomorphism orbits is discrete. -/
theorem discrete_of_scattered_open_orbits {X : Type*} [TopologicalSpace X] [ScatteredSpace X]
    [OpenOrbitsSpace X] : DiscreteTopology X := by
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  let s := {y : X | ∃ h : X ≃ₜ X, h x = y}
  have hs : IsOpen s := OpenOrbitsSpace.out x
  obtain ⟨y, ⟨h, hh⟩, U, hU, hUs⟩ := ScatteredSpace.exists_isolated (s := s)
    ⟨x, Homeomorph.refl X, rfl⟩
  have hy : y ∈ s := ⟨h, hh⟩
  have iso : IsOpen ({y} : Set X) := by
    apply isOpen_iff_mem_nhds.mpr
    rintro z rfl
    exact mem_of_superset (inter_mem hU (hs.mem_nhds hy)) hUs
  have he : h ⁻¹' ({y} : Set X) = {x} := by
    ext z
    simp [← hh]
  rw [← he]
  exact iso.preimage h.continuous

end TopologyByExample.OpenProblems.Solutions.TbeOp5591

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.TailActions
section _Consolidated_016

/-!
# Spaces with an ordered tail

The base and the added chain meet at a point comparable in the specialization
preorder to every point of the space. This suffices for contractibility.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

open scoped unitInterval

private noncomputable def relativeStep (p : X) {f g : C(X, X)} (he : f p = g p)
    (h : ∀ x, f x ⤳ g x) : f.HomotopyRel g {p} := by
  classical
  let S : Set (I × X) := Prod.fst ⁻¹' ({1} : Set I)
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  exact {
    toFun := S.piecewise (g ∘ Prod.snd) (f ∘ Prod.snd)
    continuous_toFun := hs.continuous_piecewise_of_specializes
      (g.continuous.comp continuous_snd) (f.continuous.comp continuous_snd) (fun q ↦ h q.2)
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise]
    prop' := by rintro t _ rfl; simp [Set.piecewise, he] }

/-- A point comparable with every other point gives a contraction in two stages. -/
noncomputable def pointedContractionOfComparable (p : X) (h : ∀ x, x ⤳ p ∨ p ⤳ x) :
    (ContinuousMap.const X p).HomotopyRel (ContinuousMap.id X) {p} := by
  classical
  let f : X → X := fun x ↦ if x ⤳ p then x else p
  have hf : Continuous f := by
    apply continuous_def.mpr
    intro U hu
    by_cases hp : p ∈ U
    · have e : f ⁻¹' U = univ := by
        apply eq_univ_of_forall
        intro x
        change (if x ⤳ p then x else p) ∈ U
        split
        · exact specializes_iff_forall_open.mp ‹x ⤳ p› U hu hp
        exact hp
      exact e.symm ▸ isOpen_univ
    have e : f ⁻¹' U = U := by
      ext x
      change (if x ⤳ p then x else p) ∈ U ↔ x ∈ U
      split
      · rfl
      exact iff_of_false hp fun hx ↦ hp (specializes_iff_forall_open.mp
        ((h x).resolve_left ‹¬ x ⤳ p›) U hu hx)
    exact e.symm ▸ hu
  let g : C(X, X) := ⟨f, hf⟩
  have he : g p = p := by simp [g, f]
  have hi : g.HomotopyRel (ContinuousMap.id X) {p} := by
    apply relativeStep p he
    intro x
    change (if x ⤳ p then x else p) ⤳ x
    split
    · exact specializes_rfl
    exact (h x).resolve_left ‹¬ x ⤳ p›
  refine (relativeStep p (f := g) (g := ContinuousMap.const X p) he ?_).symm.trans hi
  intro x
  change (if x ⤳ p then x else p) ⤳ p
  split
  · assumption
  exact specializes_rfl

namespace OpenNatExtension

/-- A natural-number tail gives a contractible extension. -/
private theorem comparable (x : OpenNatExtension X) : x ⤳ inr 0 ∨ inr 0 ⤳ x := by
  rcases x with x | n
  · exact Or.inl (specializes_iff_forall_open.mpr fun _ hu hx ↦ hu.2.2 ⟨0, hx⟩ x)
  exact Or.inr (specializes_iff_forall_open.mpr fun _ hu hx ↦ hu.2.1 n 0 (Nat.zero_le n) hx)

/-- Contract the extension onto the first point of the tail. -/
theorem contractible : ContractibleSpace (OpenNatExtension X) :=
  (contractible_iff_id_nullhomotopic _).mpr
    ⟨_, ⟨(pointedContractionOfComparable _ comparable).symm.toHomotopy⟩⟩

/-- The constant multiplication at the first point of the tail has a homotopy unit. -/
theorem admitsHSpace : AdmitsHSpaceStructure (OpenNatExtension X) :=
  admitsHSpace_of_pointed_contraction _ (pointedContractionOfComparable _ comparable)

/-- Every point lies inside a compact open initial segment. -/
theorem weaklyLocallyCompact : WeaklyLocallyCompactSpace (OpenNatExtension X) := by
  have hc (n : ℕ) : IsCompact (upTo (B := X) n) := by
    refine isCompact_iff_finite_subcover.mpr fun U hu hcov ↦ ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (show inr n ∈ upTo n from (le_rfl : n ≤ n)))
    refine ⟨{i}, fun x hx ↦ mem_biUnion (Finset.mem_singleton_self i) ?_⟩
    rcases x with x | m
    · exact (hu i).2.2 ⟨n, hi⟩ x
    exact (hu i).2.1 n m hx hi
  constructor
  rintro (x | n)
  · exact ⟨_, hc 0, (isOpen_upTo 0).mem_nhds trivial⟩
  exact ⟨_, hc n, (isOpen_upTo n).mem_nhds (le_rfl : n ≤ n)⟩

end OpenNatExtension

namespace RightOrderOmegaOneTail

/-- The first added ordinal is comparable with every point. -/
private theorem comparable (x : RightOrderOmegaOneTail X) : x ⤳ inr ⊥ ∨ inr ⊥ ⤳ x := by
  rcases x with x | α
  · exact Or.inl (specializes_inl_inr x ⊥)
  exact Or.inr (specializes_inr_inr bot_le)

/-- Contract the extension onto the first point of the tail. -/
theorem contractible : ContractibleSpace (RightOrderOmegaOneTail X) :=
  (contractible_iff_id_nullhomotopic _).mpr
    ⟨_, ⟨(pointedContractionOfComparable _ comparable).symm.toHomotopy⟩⟩

/-- The constant multiplication at the first point of the tail has a homotopy unit. -/
theorem admitsHSpace : AdmitsHSpaceStructure (RightOrderOmegaOneTail X) :=
  admitsHSpace_of_pointed_contraction _ (pointedContractionOfComparable _ comparable)

open Order

private def Previous (x y : RightOrderOmegaOneTail X) : Prop :=
  x ⤳ y ∧ x ≠ y ∧ ∀ z, z ⤳ y → z ≠ y → z ⤳ x

private theorem Previous.map {x y : RightOrderOmegaOneTail X} (h : Previous x y)
    (e : RightOrderOmegaOneTail X ≃ₜ RightOrderOmegaOneTail X) : Previous (e x) (e y) := by
  refine ⟨h.1.map e.continuous, e.injective.ne h.2.1, fun z hz hn ↦ ?_⟩
  have hs := hz.map e.symm.continuous
  rw [e.symm_apply_apply] at hs
  simpa using (h.2.2 _ hs (fun he ↦ hn (e.symm_apply_eq.mp he))).map e.continuous

private theorem tail_le {α β : OmegaOne} (h : (inr α : RightOrderOmegaOneTail X) ⤳ inr β) :
    α ≤ β :=
  specializes_iff_forall_open.mp h _ (isOpen_upTo β) (le_rfl : β ≤ β)

private theorem tail_of_above {x : RightOrderOmegaOneTail X} {α : OmegaOne}
    (h : inr α ⤳ x) : ∃ β, x = inr β := by
  rcases x with x | β
  · obtain ⟨y, hy⟩ := specializes_iff_forall_open.mp h _
      isOpenEmbedding_inl.isOpen_range ⟨x, rfl⟩
    exact (inl_ne_inr y α hy).elim
  exact ⟨β, rfl⟩

private theorem previous_succ (α : OmegaOne) :
    Previous (inr α : RightOrderOmegaOneTail X) (inr (succ α)) := by
  refine ⟨specializes_inr_inr (le_succ α), fun h ↦ (lt_succ α).ne (inr_injective h), ?_⟩
  rintro (x | β) h hn
  · exact specializes_inl_inr x α
  exact specializes_inr_inr (lt_succ_iff.mp ((tail_le h).lt_of_ne
    (fun he ↦ hn (congrArg inr he))))

private theorem previous_eq {x : RightOrderOmegaOneTail X} {α : OmegaOne}
    (h : Previous x (inr (succ α))) : x = inr α := by
  have hp := previous_succ (X := X) α
  have hs := h.2.2 _ hp.1 hp.2.1
  obtain ⟨β, rfl⟩ := tail_of_above hs
  exact congrArg inr ((tail_le (hp.2.2 _ h.1 h.2.1)).antisymm (tail_le hs))

private theorem no_previous {μ : OmegaOne} (hm : IsSuccLimit μ)
    {x : RightOrderOmegaOneTail X} (h : Previous x (inr μ)) : False := by
  have hs (β : OmegaOne) (hb : β < μ) : inr β ⤳ x :=
    h.2.2 _ (specializes_inr_inr hb.le) (fun he ↦ hb.ne (inr_injective he))
  obtain ⟨β, rfl⟩ := tail_of_above (hs ⊥ hm.bot_lt)
  have hb := (tail_le h.1).lt_of_ne (fun he ↦ h.2.1 (congrArg inr he))
  exact (lt_succ β).not_ge (tail_le (hs _ (hm.succ_lt hb)))

/-- Distinct finite distances above a limit ordinal distinguish infinitely many orbits. -/
theorem not_finitelyManyOrbits : ¬ FinitelyManyOrbitsSpace (RightOrderOmegaOneTail X) := by
  intro h
  obtain ⟨μ, hm, _⟩ := OmegaOne.exists_isSuccLimit_of_not_bddAbove
    not_bddAbove_univ not_bddAbove_univ
  let a : ℕ → OmegaOne := Nat.rec μ fun _ β ↦ succ β
  have := h.out
  refine @_root_.not_finite ℕ inferInstance ?_
  apply Finite.of_injective (fun n : ℕ ↦
    Quotient.mk (homeoOrbitSetoid (RightOrderOmegaOneTail X)) (inr (a n)))
  intro n m hq
  obtain ⟨e, he⟩ := Quotient.exact hq
  clear hq
  change e (inr (a n)) = inr (a m) at he
  induction n generalizing m with
  | zero =>
    cases m with
    | zero => rfl
    | succ m =>
      have hp := (previous_succ (a m)).map e.symm
      rw [show succ (a m) = a (m + 1) from rfl, ← he, e.symm_apply_apply] at hp
      exact (no_previous hm hp).elim
  | succ n ih =>
    have hp := (previous_succ (a n)).map e
    rw [show succ (a n) = a (n + 1) from rfl, he] at hp
    cases m with
    | zero => exact (no_previous hm hp).elim
    | succ m => exact congrArg Nat.succ (ih (m := m) (previous_eq (α := a m) hp))

end RightOrderOmegaOneTail

end TopologyByExample

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.VectorOrbits
section _Consolidated_017

/-!
# Strong local homogeneity of real topological vector spaces

A scalar bump can be regularised in the direction of any sufficiently
small displacement. The resulting perturbation of the identity has
an inverse given by a contraction on the real line, independently of
completeness or local convexity of the ambient vector space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RealVectorTopologySpace

variable {E : Type*} [TopologicalSpace E]

section Moves

variable [AddCommGroup E] [Module ℝ E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

/-- Adding a variable scalar multiple of v is a homeomorphism if the scalar has
Lipschitz constant at most one half along lines parametrised by v. -/
theorem bump (v : E) (f : E → ℝ) (hf : Continuous f)
    (hl : ∀ (x : E) (t s : ℝ), |f (x - t • v) - f (x - s • v)| ≤ |t - s| / 2) :
    ∃ h : E ≃ₜ E, ∀ x, h x = x + f x • v := by
  let T (y : E) (t : ℝ) := f (y - t • v)
  have ht (y : E) : ContractingWith (1 / 2 : NNReal) (T y) := by
    refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun t s ↦ ?_⟩
    rw [Real.dist_eq, Real.dist_eq]
    push_cast
    simpa only [T, div_eq_mul_inv, one_mul, mul_comm] using hl y t s
  let u (y : E) := ContractingWith.fixedPoint (T y) (ht y)
  have hu (y : E) : T y (u y) = u y := (ht y).fixedPoint_isFixedPt
  have hc : Continuous u := by
    rw [continuous_iff_continuousAt]
    intro x
    have hct : Continuous (fun y ↦ T y (u x)) :=
      hf.comp (continuous_id.sub continuous_const)
    have htend : Tendsto (fun y ↦ T y (u x)) (𝓝 x) (𝓝 (u x)) := by
      simpa only [hu] using hct.tendsto x
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    filter_upwards [Metric.tendsto_nhds.mp htend (ε / 2) (half_pos hε)] with y hy
    have h := (ht y).dist_fixedPoint_le (u x)
    change dist (u x) (u y) ≤ _ at h
    rw [dist_comm _ (u x)] at hy ⊢
    norm_num at h
    linarith
  let φ (x : E) := x + f x • v
  let ψ (y : E) := y - u y • v
  have left (x : E) : ψ (φ x) = x := by
    have he : f x = u (φ x) := (ht (φ x)).fixedPoint_unique
      (show T (φ x) (f x) = f x by simp [T, φ])
    unfold ψ
    rw [← he]
    exact add_sub_cancel_right x _
  have right (y : E) : φ (ψ y) = y := by
    change ψ y + T y (u y) • v = y
    rw [hu]
    exact sub_add_cancel _ _
  exact ⟨⟨⟨φ, ψ, left, right⟩, continuous_id.add (hf.smul continuous_const),
    continuous_id.sub (hc.smul continuous_const)⟩, fun _ ↦ rfl⟩

/-- Regularise a scalar function in one direction, preserving its peaks and vanishing
wherever the corresponding segment misses its support. -/
theorem regularize (v : E) (g : E → ℝ) (hg : Continuous g)
    (hr : ∀ x, g x ∈ Icc (0 : ℝ) 1) :
    ∃ f : E → ℝ, Continuous f ∧
      (∀ (x : E) (t s : ℝ), |f (x - t • v) - f (x - s • v)| ≤ |t - s| / 2) ∧
      (∀ x, g x = 1 → f x = 1) ∧
      ∀ x, (∀ t ∈ Icc (-2 : ℝ) 2, g (x + t • v) = 0) → f x = 0 := by
  let K := Icc (-2 : ℝ) 2
  have hk : IsCompact K := isCompact_Icc
  have hzero : (0 : ℝ) ∈ K := by norm_num [K]
  let F (x : E) (t : ℝ) := g (x + t • v) - |t| / 2
  let f (x : E) := sSup (F x '' K)
  have hc : Continuous (Function.uncurry F) := by
    exact (hg.comp (continuous_fst.add (continuous_snd.smul continuous_const))).sub
      (continuous_snd.abs.div_const _)
  have max_at (x : E) : ∃ t ∈ K, f x = F x t ∧ ∀ s ∈ K, F x s ≤ F x t :=
    hk.exists_sSup_image_eq_and_ge ⟨0, hzero⟩
      (show Continuous (F x) from hc.comp (Continuous.prodMk_right x)).continuousOn
  have lb (x : E) : g x ≤ f x := by
    obtain ⟨t, _, he, hm⟩ := max_at x
    rw [he]
    simpa [F] using hm 0 hzero
  have le (x : E) (t : ℝ) : F x t ≤ f x := by
    by_cases h : t ∈ K
    · obtain ⟨s, _, he, hm⟩ := max_at x
      rw [he]
      exact hm t h
    have ha : 2 < |t| := lt_of_not_ge fun h' ↦ h (abs_le.mp h')
    unfold F
    linarith [(hr x).1, lb x, (hr (x + t • v)).2]
  have shift (x : E) (t s : ℝ) : f (x - t • v) - f (x - s • v) ≤ |t - s| / 2 := by
    obtain ⟨r, _, he, _⟩ := max_at (x - t • v)
    rw [he]
    have h := le (x - s • v) (r - (t - s))
    have ha : |r - (t - s)| ≤ |r| + |t - s| := by
      simpa only [sub_zero, zero_sub, abs_neg] using abs_sub_le r 0 (t - s)
    have he' : x - s • v + (r - (t - s)) • v = x - t • v + r • v := by
      rw [sub_smul, sub_smul]
      abel
    unfold F at h ⊢
    rw [he'] at h
    linarith
  refine ⟨f, hk.continuous_sSup hc, fun x t s ↦ ?_, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · exact abs_sub_le_iff.mpr ⟨shift x t s, by rw [abs_sub_comm t]; exact shift x s t⟩
  · obtain ⟨t, _, he, _⟩ := max_at x
    apply le_antisymm _ (hx ▸ lb x)
    rw [he]
    exact (sub_le_self _ (div_nonneg (abs_nonneg t) zero_le_two)).trans (hr _).2
  · obtain ⟨t, ht, he, _⟩ := max_at x
    apply le_antisymm _ ((hr x).1.trans (lb x))
    rw [he]
    exact (sub_le_self _ (div_nonneg (abs_nonneg t) zero_le_two)).trans_eq (hx t ht)

private theorem moves [CompletelyRegularSpace E] {U : Set E} (hu : IsOpen U) (a : E) (ha : a ∈ U) :
    ∀ᶠ b in 𝓝 a, ∃ h : E ≃ₜ E, h a = b ∧ ∀ x ∉ U, h x = x := by
  have ho : IsOpen ((fun p : E × E ↦ p.1 - p.2) ⁻¹' U) :=
    hu.preimage (continuous_fst.sub continuous_snd)
  obtain ⟨V, hv, W, hw, hs⟩ := mem_nhds_prod_iff.mp
    (ho.mem_nhds (x := (a, 0)) (by simpa using ha))
  obtain ⟨g, hg, hga, hgz⟩ := CompletelyRegularSpace.completely_regular_isOpen a (interior V)
    isOpen_interior (mem_interior_iff_mem_nhds.mpr hv)
  let f : E → ℝ := fun x ↦ 1 - (g x).val
  have hf : Continuous f := continuous_const.sub (continuous_subtypeVal.comp hg)
  have hfr (x) : f x ∈ Icc (0 : ℝ) 1 :=
    ⟨sub_nonneg.mpr (g x).property.2, sub_le_self _ (g x).property.1⟩
  have hfa : f a = 1 := by simp [f, hga]
  have hsmo : IsOpen ((fun q : ℝ × E ↦ q.1 • q.2) ⁻¹' interior W) :=
    isOpen_interior.preimage (continuous_fst.smul continuous_snd)
  obtain ⟨I, D, _, hd, hi, hd0, hid⟩ := generalized_tube_lemma
    (isCompact_Icc (a := (-2 : ℝ)) (b := 2)) (isCompact_singleton (x := (0 : E))) hsmo (by
      rintro ⟨t, y⟩ ⟨_, e⟩
      change y = 0 at e
      subst y
      change t • (0 : E) ∈ interior W
      rw [smul_zero]
      exact mem_interior_iff_mem_nhds.mpr hw)
  have near : (fun b : E ↦ b - a) ⁻¹' D ∈ 𝓝 a :=
    (hd.preimage (continuous_id.sub continuous_const)).mem_nhds
      (by simpa using hd0 (mem_singleton (0 : E)))
  filter_upwards [near] with b hb
  let v := b - a
  obtain ⟨F, hF, hl, h1, h0⟩ := regularize v f hf hfr
  obtain ⟨e, he⟩ := bump v F hF hl
  refine ⟨e, by rw [he, h1 _ hfa, one_smul]; simp [v], fun x hx ↦ ?_⟩
  have hz : F x = 0 := by
    apply h0
    intro t ht
    have hn : x + t • v ∉ interior V := by
      intro hy
      have htv : t • v ∈ W := interior_subset (hid (a := (t, v)) ⟨hi ht, hb⟩)
      have hm : x + t • v - t • v ∈ U :=
        hs (a := (x + t • v, t • v)) ⟨interior_subset hy, htv⟩
      exact hx (by simpa using hm)
    have hgf : g (x + t • v) = 1 := hgz hn
    simp [f, hgf]
  simp [he, hz]

end Moves

/-- Every real topological vector space is strongly locally homogeneous. -/
theorem slh [h : RealVectorTopologySpace E] : StronglyLocallyHomogeneousSpace E := by
  have : AdmitsTopologicalGroupStructure E := group_of_vector
  have : CompletelyRegularSpace E := completelyRegularSpace_of_admitsGroup
  have : LocallyInjectivelyPathConnectedSpace E := locallyArcConnected_of_vector
  obtain ⟨g, m, ht, hs⟩ := h.out
  refine ⟨fun x W hw hx ↦ ?_⟩
  obtain ⟨U, ⟨hu, hxu, hc⟩, hsub⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (hw.mem_nhds hx)
  refine ⟨U, hu, hxu, hsub, fun a ha b hb ↦ ?_⟩
  refine hc.2.induction₂ (fun x y ↦ ∃ h : E ≃ₜ E, h x = y ∧ ∀ z ∉ U, h z = z)
    (fun y hy ↦ (moves hu y hy).filter_mono nhdsWithin_le_nhds) ?_ ?_ ha hb
  · rintro a b c _ _ _ ⟨f, hf, hf'⟩ ⟨g, hg, hg'⟩
    exact ⟨f.trans g, by simp [hf, hg], fun z hz ↦ by simp [hf' z hz, hg' z hz]⟩
  · rintro a b _ _ ⟨f, hf, hf'⟩
    exact ⟨f.symm, f.symm_apply_eq.mpr hf.symm, fun z hz ↦ f.symm_apply_eq.mpr (hf' z hz).symm⟩

end TopologyByExample.RealVectorTopologySpace

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.WGroupEmbeddings
section _Consolidated_018

/-!
# Separable subspaces of topological `W`-groups

A separable subspace of a topological group which is a `W`-space is pseudometrizable.
The subgroup generated by a countable dense subset is countable, so it is first countable at the
identity; its closure is then first countable at the identity as well, hence a pseudometrizable
topological group.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Pointwise

namespace TopologyByExample.SatD

universe u

/-- The subgroup generated by a countable set is countable. -/
theorem countable_closure_subgroup {G : Type*} [Group G] {S : Set G} (hS : S.Countable) :
    (Subgroup.closure S : Set G).Countable := by
  have hT : (S ∪ (fun x ↦ x⁻¹) '' S).Countable := hS.union (hS.image _)
  have := hT.to_subtype
  refine (countable_range fun l : List ↥(S ∪ (fun x ↦ x⁻¹) '' S) ↦ (l.map Subtype.val).prod).mono ?_
  intro x hx
  have hx' : x ∈ Submonoid.closure (S ∪ S⁻¹) := by
    rw [← Subgroup.closure_toSubmonoid]
    exact hx
  obtain ⟨l, hl, rfl⟩ := Submonoid.exists_list_of_mem_closure hx'
  have hl' : ∀ y ∈ l, y ∈ S ∪ (fun x ↦ x⁻¹) '' S := by
    intro y hy
    rcases hl y hy with h | h
    · exact Or.inl h
    · exact Or.inr ⟨y⁻¹, h, inv_inv y⟩
  refine ⟨l.attach.map fun y ↦ ⟨y.val, hl' y.val y.property⟩, ?_⟩
  simp [List.map_map, Function.comp_def]

section Group

variable {G : Type*} [TopologicalSpace G] [Group G] [IsTopologicalGroup G]

/-- If a dense subgroup `H` of a topological group `K` is first countable at the identity
(its neighbourhood filter at `1` within `H` is countably generated), so is the closure of `H`. -/
theorem isCountablyGenerated_nhds_one_closure (H : Subgroup G)
    (h : (𝓝[(H : Set G)] (1 : G)).IsCountablyGenerated) :
    (𝓝 (1 : H.topologicalClosure)).IsCountablyGenerated := by
  obtain ⟨A, hA⟩ := (𝓝[(H : Set G)] (1 : G)).exists_antitone_basis
  have hb : (𝓝 (1 : H.topologicalClosure)).HasBasis (fun _ : ℕ ↦ True)
      (fun n ↦ Subtype.val ⁻¹' closure (A n)) := by
    rw [hasBasis_iff]
    intro t
    constructor
    · intro ht
      rw [nhds_subtype] at ht
      obtain ⟨U, hU, hUt⟩ := ht
      obtain ⟨W, hW, hWc, hWU⟩ := exists_mem_nhds_isClosed_subset hU
      obtain ⟨n, hn⟩ := hA.mem_iff.mp (mem_nhdsWithin_of_mem_nhds hW)
      exact ⟨n, trivial, (preimage_mono ((closure_minimal hn hWc).trans hWU)).trans hUt⟩
    · rintro ⟨n, -, hn⟩
      refine mem_of_superset ?_ hn
      obtain ⟨V, hVo, hV, hVA⟩ := mem_nhdsWithin.mp (hA.mem n)
      refine mem_of_superset ((hVo.preimage continuous_subtypeVal).mem_nhds hV) ?_
      intro k hk
      have hkc : (k : G) ∈ closure (H : Set G) := k.property
      exact closure_mono hVA (hVo.inter_closure ⟨hk, hkc⟩)
  exact hb.isCountablyGenerated

end Group

/-- **Separable subspaces of topological `W`-groups are pseudometrizable.** -/
theorem embedsInWGroup_separable_pseudoMetrizable {X : Type u} [TopologicalSpace X]
    [EmbedsInWGroup X] [SeparableSpace X] : PseudoMetrizableSpace X := by
  obtain ⟨G, tG, hG, hW, e, he⟩ := EmbedsInWGroup.out (X := X)
  obtain ⟨g, htg⟩ := hG.out
  let : Group G := g
  have : IsTopologicalGroup G := htg
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense X
  let H : Subgroup G := Subgroup.closure (e '' D)
  have hHc : (H : Set G).Countable := countable_closure_subgroup (hDc.image e)
  have h1 : (𝓝[(H : Set G)] (1 : G)).IsCountablyGenerated :=
    WSpace.countably_generated (1 : G) H hHc
  have h2 := isCountablyGenerated_nhds_one_closure H h1
  let : UniformSpace H.topologicalClosure := IsTopologicalGroup.rightUniformSpace _
  have h3 : (uniformity H.topologicalClosure).IsCountablyGenerated := by
    change (Filter.comap (fun p : H.topologicalClosure × H.topologicalClosure ↦ p.2 * p.1⁻¹)
      (𝓝 (1 : H.topologicalClosure))).IsCountablyGenerated
    infer_instance
  have : PseudoMetrizableSpace H.topologicalClosure := UniformSpace.pseudoMetrizableSpace
  have hmem : ∀ x, e x ∈ H.topologicalClosure := fun x ↦ by
    have : e x ∈ closure (e '' D) := he.continuous.range_subset_closure_image_dense hDd
      (mem_range_self x)
    exact closure_mono (Subgroup.subset_closure : e '' D ⊆ H) this
  let f : X → H.topologicalClosure := fun x ↦ ⟨e x, hmem x⟩
  have hf : IsEmbedding f :=
    IsEmbedding.of_comp (he.continuous.subtype_mk hmem) continuous_subtypeVal he
  exact hf.isInducing.pseudoMetrizableSpace

end TopologyByExample.SatD

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.WedgeRigid
section _Consolidated_019

/-!
# Marking one point of a uniquely homogeneous space

Wedging a uniquely homogeneous T₁ space with Sierpiński space forces
all homeomorphisms to be trivial. Any nontrivial ultraconnected rigid
summand with a closed point has the same effect.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem restrict_embedding {e : X → Y} (he : IsEmbedding e)
    (h : Y ≃ₜ Y) (hs : h '' range e = range e) :
    ∃ f : X ≃ₜ X, ∀ x, e (f x) = h (e x) := by
  let i := he.toHomeomorph
  let f := i.trans ((h.image _).trans ((_root_.Homeomorph.setCongr hs).trans i.symm))
  refine ⟨f, fun x ↦ ?_⟩
  exact congrArg Subtype.val (i.apply_symm_apply
    ((_root_.Homeomorph.setCongr hs) ((h.image _) (i x))))

namespace WedgeAt

variable {x₀ : X} {y₀ : Y} [T1Space X] [UltraconnectedSpace Y]

local notation "W" => WedgeAt X Y x₀ y₀
local notation "L" => (inl : X → W)
local notation "R" => (inr : Y → W)

private theorem glue_closure (hy : IsClosed ({y₀} : Set Y)) (y : Y) :
    (glue : W) ∈ closure {R y} := by
  obtain ⟨z, hz, hz'⟩ := UltraconnectedSpace.closure_inter_closure_nonempty y₀ y
  rw [hy.closure_eq, mem_singleton_iff] at hz
  subst z
  rw [← image_singleton, closure_image_inr isClosed_singleton]
  exact ⟨y₀, hz', inr_base⟩

private theorem closed_points (hy : IsClosed ({y₀} : Set Y)) (z : W) :
    z ∈ range L ↔ IsClosed {z} := by
  constructor
  · rintro ⟨x, rfl⟩
    rw [← image_singleton]
    exact isClosed_image_inl hy isClosed_singleton
  intro h
  have hz : z ∈ range L ∪ range R := range_inl_union_range_inr.symm ▸ mem_univ _
  rcases hz with hz | ⟨y, rfl⟩
  · exact hz
  have he := glue_closure (x₀ := x₀) hy y
  rw [h.closure_eq, mem_singleton_iff] at he
  exact ⟨x₀, inl_base.trans he⟩

private theorem other_closure [Nontrivial Y] (hy : IsClosed ({y₀} : Set Y)) :
    closure (range L)ᶜ = range R := by
  have hr : (range L)ᶜ ⊆ range R := by
    intro z hz
    have h : z ∈ range L ∪ range R := range_inl_union_range_inr.symm ▸ mem_univ _
    exact h.resolve_left hz
  refine Subset.antisymm (closure_minimal hr
    (isClosedEmbedding_inr isClosed_singleton).isClosed_range) ?_
  intro z hz
  by_cases he : z ∈ range L
  · have hh : z ∈ range L ∩ range R := ⟨he, hz⟩
    rw [range_inl_inter_range_inr, mem_singleton_iff] at hh
    subst z
    obtain ⟨y, hne⟩ := exists_ne y₀
    refine closure_mono (singleton_subset_iff.mpr ?_) (glue_closure hy y)
    rintro ⟨x, hx⟩
    exact hne (inl_eq_inr_iff.mp hx).2
  exact subset_closure he

/-- In a wedge with a nontrivial rigid ultraconnected summand the T₁ summand
is invariant, and its attaching point is fixed. -/
theorem rigid_of_unique [Nontrivial Y] [RigidSpace Y] [UniquelyHomogeneousSpace X]
    (hy : IsClosed ({y₀} : Set Y)) : RigidSpace W := by
  constructor
  intro h
  have hl : h '' range L = range L := by
    ext z
    obtain ⟨w, rfl⟩ := h.surjective z
    rw [h.injective.mem_set_image, closed_points hy, closed_points hy, ← image_singleton,
      h.isClosed_image]
  have hr : h '' range R = range R := by
    rw [← other_closure hy, h.image_closure, image_compl_eq h.bijective, hl]
  obtain ⟨g, hg⟩ := restrict_embedding (isClosedEmbedding_inr isClosed_singleton).isEmbedding h hr
  rw [RigidSpace.out g] at hg
  obtain ⟨f, hf⟩ := restrict_embedding (isClosedEmbedding_inl hy).isEmbedding h hl
  have he : f x₀ = x₀ := by
    apply inl_injective (y₀ := y₀) (x₀ := x₀)
    rw [hf, inl_base, ← inr_base, ← hg]
    rfl
  have hid : f = _root_.Homeomorph.refl X :=
    (UniquelyHomogeneousSpace.out x₀ x₀).unique he rfl
  rw [hid] at hf
  apply Homeomorph.ext
  intro z
  have hz : z ∈ range L ∪ range R := range_inl_union_range_inr.symm ▸ mem_univ _
  rcases hz with ⟨x, rfl⟩ | ⟨y, rfl⟩
  · exact (hf x).symm
  exact (hg y).symm

end WedgeAt

namespace ClosedPointWedge

/-- A nontrivial ultraconnected rigid space marks the basepoint of a uniquely
homogeneous T₁ space. -/
theorem rigid_of_unique [HasClosedPoint X] [hy : HasClosedPoint Y]
    [T1Space X] [UniquelyHomogeneousSpace X] [UltraconnectedSpace Y] [Nontrivial Y]
    [RigidSpace Y] : RigidSpace (ClosedPointWedge X Y) :=
  (Homeomorph.rigidSpace_iff equivWedgeAt).mpr
    (WedgeAt.rigid_of_unique (isClosed_canonicalBasepoint hy))

end ClosedPointWedge

end TopologyByExample

end

end _Consolidated_019
