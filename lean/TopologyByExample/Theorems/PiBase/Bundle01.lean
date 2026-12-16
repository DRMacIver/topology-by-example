/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ApproximatesLinearOn
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Geometry.Manifold.SmoothApprox
public import Mathlib.Order.CountableDenseLinearOrder
import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.GDelta.Basic
import Mathlib.Topology.MetricSpace.HausdorffDimension
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Spectral.Basic
import Mathlib.Topology.TietzeExtension
import TopologyByExample.Axioms.ConsolidatedPart02
public import TopologyByExample.Cardinals.ConsolidatedPart01
public import TopologyByExample.Cardinals.Inequalities
import all TopologyByExample.Cardinals.Inequalities
public import TopologyByExample.Spaces.General.Bundle05
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Spaces.General.Bundle23
public import TopologyByExample.Spaces.RealAndMetric.Bundle09
public import TopologyByExample.Theorems.CWComplexes.Bundle01
import all TopologyByExample.Theorems.CWComplexes.Bundle01
import TopologyByExample.Theorems.CompactHausdorff.Bundle02
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.DomainTheory.Bundle01
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle07
import all TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle08
import TopologyByExample.Theorems.General.Bundle12
public import TopologyByExample.Theorems.General.Bundle13
public import TopologyByExample.Theorems.General.Bundle14
import all TopologyByExample.Theorems.General.Bundle14
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.MetricAndDimension.Bundle03
public import TopologyByExample.Theorems.MetricAndDimension.Bundle06
import all TopologyByExample.Theorems.MetricAndDimension.Bundle06
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle06
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Sapirovskii.Bundle01
public import TopologyByExample.Theorems.Separation.Bundle04
import TopologyByExample.Theorems.SetTheoretic.Bundle01
import TopologyByExample.Theorems.SetTheoretic.Bundle03
public import TopologyByExample.Theorems.SetTheoretic.Bundle07
public import TopologyByExample.Theorems.SetTheoretic.Bundle11
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# `TopologyByExample.Theorems.PiBase.Bundle01`

Consolidated from 20 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.PiAlexandrov
section _Consolidated_001

/-!
# Local finiteness and chain conditions on open sets

Artinian spaces supply minimal open sets meeting a given subspace. In a quasi-sober
Noetherian Alexandrov space one can remove the indistinguishability class of a generic
point and use induction on closed subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Each nonempty subspace meets a finite open scattered subspace. -/
theorem LocallyFiniteSpace.scattered [LocallyFiniteSpace X] [T0Space X] : ScatteredSpace X := by
  refine scatteredSpace_iff_exists_isolated.mpr fun s hs ↦ ?_
  obtain ⟨x, hx⟩ := hs
  obtain ⟨K, hk, hf⟩ := LocallyFiniteSpace.out x
  have : Finite (interior K) := hf.subset interior_subset
  exact ScatteredSpace.exists_isolated_of_isOpenEmbedding isOpen_interior.isOpenEmbedding_subtypeVal
    ⟨x, hx, ⟨⟨x, mem_interior_iff_mem_nhds.mpr hk⟩, rfl⟩⟩

/-- The singleton network is locally finite. -/
theorem LocallyFiniteSpace.network [LocallyFiniteSpace X] : SigmaLocallyFiniteNetwork X := by
  let B := range (fun x : X ↦ ({x} : Set X))
  refine ⟨fun _ ↦ B, fun x U _ hx ↦
    ⟨{x}, mem_iUnion.mpr ⟨0, mem_range_self x⟩, rfl, singleton_subset_iff.mpr hx⟩, ?_⟩
  intro n x
  obtain ⟨K, hk, hf⟩ := LocallyFiniteSpace.out x
  refine ⟨K, hk, ((hf.image (fun x ↦ ({x} : Set X))).preimage
    Subtype.val_injective.injOn).subset ?_⟩
  rintro ⟨_, y, rfl⟩ ⟨z, rfl, hz⟩
  exact mem_image_of_mem _ hz

/-- A minimal open set meeting an irreducible set meets it only in generic points. -/
theorem ArtinianSpace.quasiSober [h : ArtinianSpace X] : QuasiSober X where
  sober {S} hs hc := by
    obtain ⟨U, ⟨x, hxs, hx⟩, hm⟩ := h.exists_minimal {U : Opens X | (S ∩ (U : Set X)).Nonempty}
      ⟨⊤, hs.1.mono (subset_inter subset_rfl (subset_univ _))⟩
    refine ⟨x, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hxs) hc) ?_⟩
    intro y hy
    refine mem_closure_iff.mpr fun V hv hyv ↦ ?_
    have hi := hs.2 _ _ U.isOpen hv ⟨x, hxs, hx⟩ ⟨y, hy, hyv⟩
    have hle : U ≤ U ⊓ ⟨V, hv⟩ := hm hi inf_le_left
    exact ⟨x, (hle hx).2, rfl⟩

/-- The complement of a dispersion point is a finite dense set in itself. -/
theorem ArtinianSpace.finite_of_dispersion [ArtinianSpace X] [HasDispersionPoint X] : Finite X := by
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  let S := ({p}ᶜ : Set X)
  have : TotallyDisconnectedSpace S := totallyDisconnectedSpace_subtype_iff.mpr hp
  have : T1Space S := CoherentTotallyDisconnected.t1Space_of_totallyDisconnectedSpace
  obtain ⟨F, hf, hfin, hd⟩ := ArtinianSpace.finite_dense S
  have hs : S ⊆ F := by
    intro y hy
    have hy' : (⟨y, hy⟩ : S) ∈ closure (Subtype.val ⁻¹' F : Set S) := by
      apply closure_subtype.mpr
      rw [image_preimage_eq_of_subset (by simpa using hf : F ⊆ range (Subtype.val : S → X))]
      exact hd hy
    rw [(hfin.preimage Subtype.val_injective.injOn).isClosed.closure_eq] at hy'
    exact hy'
  apply finite_univ_iff.mp
  exact (hfin.insert p).subset (by unfold S at hs; grind)

/-- Sober Alexandrov spaces are scattered by maximality in the specialisation order. -/
theorem scattered_of_sober_alexandrov [SoberSpace X] [AlexandrovDiscrete X] :
    ScatteredSpace X := by
  have : WellFilteredSpace X := wellFilteredSpace_of_soberSpace
  have : DSpace X := dSpace_of_wellFilteredSpace
  exact AlexandrovDSpace.scatteredSpace_of_alexandrov_dSpace

private theorem finite_classes [QuasiSober X] [AlexandrovDiscrete X] [NoetherianSpace X]
    (s : Closeds X) : (SeparationQuotient.mk '' (s : Set X)).Finite := by
  apply wellFounded_lt.induction s
  intro t ih
  by_cases hn : (t : Set X).Nonempty
  · by_cases hir : IsPreirreducible (t : Set X)
    · obtain ⟨x, hx⟩ := QuasiSober.sober ⟨hn, hir⟩ t.isClosed
      let d : Closeds X := ⟨(t : Set X) \ nhdsKer {x}, t.isClosed.sdiff isOpen_nhdsKer⟩
      have hlt : d < t := lt_of_le_not_ge sdiff_subset fun h ↦
        (show x ∈ (d : Set X) from h hx.mem).2 (subset_nhdsKer rfl)
      refine ((ih d hlt).insert (SeparationQuotient.mk x)).subset ?_
      rintro _ ⟨y, hy, rfl⟩
      by_cases h : y ∈ nhdsKer {x}
      · exact .inl (SeparationQuotient.mk_eq_mk.mpr
          ((mem_nhdsKer_singleton.mp h).antisymm ((isGenericPoint_iff_specializes.mp hx y).mpr hy)))
      exact .inr (mem_image_of_mem _ (show y ∈ (d : Set X) from ⟨hy, h⟩))
    · simp only [isPreirreducible_iff_isClosed_union_isClosed, not_forall, not_or] at hir
      obtain ⟨a, b, ha, hb, hc, hna, hnb⟩ := hir
      have h₁ := ih (t ⊓ ⟨a, ha⟩) (inf_lt_left.mpr hna)
      have h₂ := ih (t ⊓ ⟨b, hb⟩) (inf_lt_left.mpr hnb)
      refine (h₁.union h₂).subset ?_
      rintro _ ⟨x, hx, rfl⟩
      exact (hc hx).imp (fun h ↦ ⟨x, ⟨hx, h⟩, rfl⟩) (fun h ↦ ⟨x, ⟨hx, h⟩, rfl⟩)
  · rw [not_nonempty_iff_eq_empty.mp hn, image_empty]
    exact finite_empty

/-- Noetherian induction gives only finitely many distinguishable points and hence opens. -/
theorem finite_opens_of_quasiSober_alexandrov_noetherian [QuasiSober X] [AlexandrovDiscrete X]
    [NoetherianSpace X] : Finite (Opens X) := by
  have h : (Set.univ : Set (SeparationQuotient X)).Finite := by
    simpa [SeparationQuotient.surjective_mk.range_eq] using finite_classes (⊤ : Closeds X)
  have : Finite (SeparationQuotient X) := finite_univ_iff.mp h
  apply Finite.of_injective (fun U : Opens X ↦ SeparationQuotient.mk '' (U : Set X))
  intro U V he
  ext x
  change SeparationQuotient.mk '' (U : Set X) = SeparationQuotient.mk '' (V : Set X) at he
  constructor
  · intro hx
    obtain ⟨y, hy, hyx⟩ :=
      he ▸ (mem_image_of_mem SeparationQuotient.mk (show x ∈ (U : Set X) from hx))
    exact ((SeparationQuotient.mk_eq_mk.mp hyx).mem_open_iff V.isOpen).mp hy
  · intro hx
    obtain ⟨y, hy, hyx⟩ :=
      he.symm ▸ (mem_image_of_mem SeparationQuotient.mk (show x ∈ (V : Set X) from hx))
    exact ((SeparationQuotient.mk_eq_mk.mp hyx).mem_open_iff U.isOpen).mp hy

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.PiBases
section _Consolidated_002

/-!
# Small π-bases and density

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology TopologicalSpace Cardinal Set Filter

namespace TopologyByExample

open Cardinals Sapirovskii

/-- A countable family refining every nonempty open set from inside. -/
class CountablePiWeight (X : Type*) [TopologicalSpace X] : Prop where
  /-- Choose a countable π-base. -/
  out : ∃ B : Set (Set X), IsPiBase B ∧ B.Countable

/-- Each point has a countable family refining its neighbourhoods from inside. -/
class CountablePiCharacter (X : Type*) [TopologicalSpace X] : Prop where
  /-- Choose a countable local π-base at each point. -/
  out : ∀ x : X, ∃ B : Set (Set X), IsLocalPiBase x B ∧ B.Countable

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace CountablePiWeight

/-- Comparison with the cardinal invariant. -/
theorem iff : CountablePiWeight X ↔ piWeight X ≤ ℵ₀ := by
  rw [piWeight_le_iff le_rfl]
  simp only [le_aleph0_iff_set_countable]
  exact ⟨fun h ↦ h.out, fun h ↦ ⟨h⟩⟩

/-- An open continuous surjection carries a π-base to a π-base. -/
theorem map [h : CountablePiWeight X] {f : X → Y}
    (ho : IsOpenMap f) (hc : Continuous f) (hs : Function.Surjective f) :
    CountablePiWeight Y := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out
  refine ⟨_, ⟨?_, ?_⟩, hn.image (Set.image f)⟩
  · rintro _ ⟨b, hbb, rfl⟩
    exact ⟨ho _ (hb b hbb).1, (hb b hbb).2.image f⟩
  · rintro u hu ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨b, hbb, hsub⟩ := hr _ (hu.preimage hc) ⟨x, hy⟩
    exact ⟨_, mem_image_of_mem _ hbb, image_subset_iff.mpr hsub⟩

/-- Countable π-weight is a topological invariant. -/
theorem congr (e : X ≃ₜ Y) : CountablePiWeight X ↔ CountablePiWeight Y :=
  ⟨fun _ ↦ map e.isOpenMap e.continuous e.surjective,
    fun _ ↦ map e.symm.isOpenMap e.symm.continuous e.symm.surjective⟩

/-- A countable basis suffices. -/
theorem of_second [SecondCountableTopology X] : CountablePiWeight X :=
  iff.mpr ((piWeight_le_weight X).trans_eq (weight_eq_aleph0_iff.mpr inferInstance))

/-- A countable π-base yields a countable dense set. -/
theorem separable [h : CountablePiWeight X] : SeparableSpace X :=
  density_eq_aleph0_iff.mp ((density_le_piWeight X).trans (iff.mp h) |>.antisymm
    (aleph0_le_density X))

/-- The same family works at every point. -/
theorem character [h : CountablePiWeight X] : CountablePiCharacter X := by
  obtain ⟨B, ⟨ho, hr⟩, hc⟩ := h.out
  exact ⟨fun x ↦ ⟨B, ⟨ho, fun u hu hx ↦ hr u hu ⟨x, hx⟩⟩, hc⟩⟩

/-- A countable set of isolated points meeting every nonempty open set suffices. -/
theorem of_isolated {D : Set X} (hd : D.Countable)
    (h : ∀ u : Set X, IsOpen u → u.Nonempty → ∃ x ∈ D, x ∈ u ∧ IsOpen {x}) :
    CountablePiWeight X := by
  refine ⟨_, ⟨?_, ?_⟩, (hd.mono (inter_subset_left (t := {x : X | IsOpen {x}}))).image
    (fun x ↦ ({x} : Set X))⟩
  · rintro _ ⟨x, ⟨_, hx⟩, rfl⟩
    exact ⟨hx, singleton_nonempty x⟩
  · intro u hu hn
    obtain ⟨x, hx, hxu, ho⟩ := h u hu hn
    exact ⟨_, mem_image_of_mem _ ⟨hx, ho⟩, singleton_subset_iff.mpr hxu⟩

/-- In a scattered space every nonempty open set contains an isolated point. -/
theorem of_scattered [ScatteredSpace X] [h : SeparableSpace X] : CountablePiWeight X := by
  obtain ⟨D, hd, hD⟩ := h.exists_countable_dense
  refine of_isolated hd fun u hu hn ↦ ?_
  obtain ⟨x, hx, v, hv, hs⟩ := ScatteredSpace.exists_isolated hn
  have ho : IsOpen ({x} : Set X) := isOpen_iff_mem_nhds.mpr (by
    rintro _ rfl
    exact mem_of_superset (inter_mem hv (hu.mem_nhds hx)) hs)
  obtain ⟨y, rfl, hxd⟩ := hD.inter_open_nonempty _ ho (singleton_nonempty x)
  exact ⟨y, hxd, hx, ho⟩

end CountablePiWeight

namespace CountablePiCharacter

/-- Push local π-bases through homeomorphisms. -/
theorem map (e : X ≃ₜ Y) [h : CountablePiCharacter X] : CountablePiCharacter Y := by
  constructor
  intro y
  obtain ⟨x, rfl⟩ := e.surjective y
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out x
  refine ⟨_, ⟨?_, ?_⟩, hn.image (Set.image e)⟩
  · rintro _ ⟨b, hbb, rfl⟩
    exact ⟨e.isOpenMap _ (hb b hbb).1, (hb b hbb).2.image e⟩
  · intro u hu hy
    obtain ⟨b, hbb, hsub⟩ := hr _ (hu.preimage e.continuous) hy
    exact ⟨_, mem_image_of_mem _ hbb, image_subset_iff.mpr hsub⟩

/-- Homeomorphism invariance. -/
theorem congr (e : X ≃ₜ Y) : CountablePiCharacter X ↔ CountablePiCharacter Y :=
  ⟨fun _ ↦ map e, fun _ ↦ map e.symm⟩

/-- A countable local basis suffices. -/
theorem of_first [FirstCountableTopology X] : CountablePiCharacter X := by
  constructor
  intro x
  obtain ⟨B, ho, hb, hc⟩ := exists_nhds_basis_mk_eq_localCharacter x
  exact ⟨B, ⟨fun b h ↦ ⟨(ho b h).1, x, (ho b h).2⟩, hb⟩,
    le_aleph0_iff_set_countable.mp (hc.le.trans ((localCharacter_le_character x).trans_eq
      (character_eq_aleph0_iff.mpr inferInstance)))⟩

end CountablePiCharacter

namespace CountablePiWeight

/-- Products of two countable π-bases give a countable π-base. -/
theorem prod (h : CountablePiWeight X) (k : CountablePiWeight Y) :
    CountablePiWeight (X × Y) := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out
  obtain ⟨C, ⟨hc, hs⟩, hm⟩ := k.out
  refine ⟨_, ⟨?_, ?_⟩, (hn.prod hm).image (fun p ↦ p.1 ×ˢ p.2)⟩
  · rintro _ ⟨⟨b, c⟩, ⟨hbb, hcc⟩, rfl⟩
    exact ⟨(hb b hbb).1.prod (hc c hcc).1, (hb b hbb).2.prod (hc c hcc).2⟩
  · rintro u hu ⟨⟨x, y⟩, hy⟩
    obtain ⟨v, w, hv, hw, hxv, hyw, hsub⟩ := isOpen_prod_iff.mp hu x y hy
    obtain ⟨b, hbb, hbs⟩ := hr _ hv ⟨x, hxv⟩
    obtain ⟨c, hcc, hcs⟩ := hs _ hw ⟨y, hyw⟩
    exact ⟨_, mem_image_of_mem _ (show (b, c) ∈ B ×ˢ C from ⟨hbb, hcc⟩),
      (prod_mono hbs hcs).trans hsub⟩

/-- Allow one additional point outside an open copy. -/
theorem extend [h : CountablePiWeight X] {f : X → Y} (hf : IsOpenEmbedding f)
    (y : Y) (hy : ∀ z, z = y ∨ z ∈ range f) : CountablePiWeight Y := by
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := h.out
  let C := {s : Set Y | s = {y} ∧ IsOpen s}
  have hc : C.Countable := (countable_singleton {y}).mono fun _ h ↦ h.1
  refine ⟨_, ⟨?_, ?_⟩, (hn.image (Set.image f)).union hc⟩
  · rintro _ (⟨b, hbb, rfl⟩ | ⟨rfl, ho⟩)
    · exact ⟨hf.isOpenMap _ (hb b hbb).1, (hb b hbb).2.image f⟩
    · exact ⟨ho, singleton_nonempty _⟩
  · intro u hu hn
    by_cases hh : (f ⁻¹' u).Nonempty
    · obtain ⟨b, hbb, hbu⟩ := hr _ (hu.preimage hf.continuous) hh
      exact ⟨_, Or.inl (mem_image_of_mem _ hbb), image_subset_iff.mpr hbu⟩
    · have he : u = {y} := by
        have hsub : u ⊆ {y} := fun z hz ↦
          (hy z).resolve_right (by rintro ⟨x, rfl⟩; exact hh ⟨x, hz⟩)
        obtain ⟨x, hx⟩ := hn
        exact hsub.antisymm (singleton_subset_iff.mpr ((mem_singleton_iff.mp (hsub hx)) ▸ hx))
      exact ⟨u, Or.inr ⟨he, hu⟩, Subset.rfl⟩

/-- The one-point compactification adds only one point to an open copy. -/
theorem opc (h : CountablePiWeight X) : CountablePiWeight (OnePoint X) := by
  let := h
  exact extend (X := X) OnePoint.isOpenEmbedding_coe OnePoint.infty (by
    intro z
    cases z using OnePoint.rec with
    | infty => exact .inl rfl
    | coe x => exact .inr ⟨x, rfl⟩)

/-- Ordinary real intervals refine open sets meeting the real part. -/
theorem reals : CountablePiWeight RealsCocountablePoint := by
  have : CountablePiWeight ℝ := of_second
  exact extend RealsCocountablePoint.isOpenEmbedding_ofReal RealsCocountablePoint.infty
    (by
      intro z
      cases z with
      | none => exact .inl rfl
      | some x => exact .inr ⟨x, rfl⟩)

private theorem principal_open (n : ℕ) : IsOpen ({pure n} : Set (Ultrafilter ℕ)) := by
  have he : ({pure n} : Set (Ultrafilter ℕ)) = {u | {n} ∈ u} := by
    ext u
    exact ⟨by rintro rfl; exact Ultrafilter.mem_pure.mpr rfl,
      KatetovSubspace.eq_pure_of_singleton_mem⟩
  rw [he]
  exact ultrafilter_isOpen_basic _

/-- Principal ultrafilters are isolated and dense. -/
theorem stone : CountablePiWeight (Ultrafilter ℕ) := by
  refine of_isolated (countable_range pure) fun u hu hn ↦ ?_
  obtain ⟨_, hx, ⟨n, rfl⟩⟩ := denseRange_pure.inter_open_nonempty _ hu hn
  exact ⟨_, mem_range_self n, hx, principal_open n⟩

/-- Principal ultrafilters remain isolated and dense in the Katětov subspace. -/
theorem katetov {v : Ultrafilter ℕ} : CountablePiWeight (KatetovSubspace v) := by
  have hd : Dense (range (KatetovSubspace.nat v)) := by
    apply Subtype.dense_iff.mpr
    rw [← range_comp]
    exact fun _ _ ↦ denseRange_pure.closure_range ▸ mem_univ _
  refine of_isolated (countable_range (KatetovSubspace.nat v)) fun u hu hn ↦ ?_
  obtain ⟨_, hx, ⟨n, rfl⟩⟩ := hd.inter_open_nonempty _ hu hn
  refine ⟨_, mem_range_self n, hx, ?_⟩
  have he : {KatetovSubspace.nat v n} =
      (Subtype.val ⁻¹' ({pure n} : Set (Ultrafilter ℕ)) : Set (KatetovSubspace v)) := by
    ext
    simp [KatetovSubspace.nat, Subtype.ext_iff]
  rw [he]
  exact (principal_open n).preimage continuous_subtypeVal

/-- The noninteger part of the line is open and dense before the identification. -/
theorem bouquet : CountablePiWeight CountableBouquet := by
  let f := Collapse.mk integerPoints
  have : CountablePiWeight ℝ := of_second
  obtain ⟨B, ⟨hb, hr⟩, hn⟩ := this.out
  let D := {s : Set ℝ | s ⊆ integerPointsᶜ}
  refine ⟨_, ⟨?_, ?_⟩, (hn.mono (inter_subset_left (t := D))).image (Set.image f)⟩
  · rintro _ ⟨b, ⟨hbb, hd⟩, rfl⟩
    exact ⟨Collapse.isOpen_image_mk (hb b hbb).1 (fun x hx he ↦ (hd hx he).elim),
      (hb b hbb).2.image f⟩
  · rintro u hu ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := Collapse.surjective_mk (A := integerPoints) y
    have ho : IsOpen (f ⁻¹' u) := hu.preimage Collapse.continuous_mk
    have hd := interior_eq_empty_iff_dense_compl.mp interior_integerPoints
    obtain ⟨b, hbb, hs⟩ := hr _ (ho.inter isClosed_integerPoints.isOpen_compl)
      (hd.inter_open_nonempty _ ho ⟨x, hy⟩)
    exact ⟨_, mem_image_of_mem _ (show b ∈ B ∩ D from ⟨hbb, hs.trans inter_subset_right⟩),
      image_subset_iff.mpr (hs.trans inter_subset_left)⟩

end CountablePiWeight

namespace SmallDensity

universe u v

private theorem transport {A : Type u} {B : Type v} [TopologicalSpace A] [TopologicalSpace B]
    (e : A ≃ₜ B) (h : density A ≤ 𝔠) : density B ≤ 𝔠 := by
  obtain ⟨D, hd, hn⟩ := (density_le_iff aleph0_le_continuum).mp h
  refine (density_le_iff aleph0_le_continuum).mpr
    ⟨_, e.surjective.denseRange.dense_image e.continuous hd, ?_⟩
  apply Cardinal.lift_le.{u}.mp
  refine mk_image_le_lift.trans ?_
  simpa only [lift_continuum] using Cardinal.lift_le.{v}.mpr hn


/-- Homeomorphism invariance. -/
theorem congr (e : X ≃ₜ Y) : density X ≤ 𝔠 ↔ density Y ≤ 𝔠 :=
  ⟨transport e, transport e.symm⟩

/-- A countable dense set suffices. -/
theorem of_separable [SeparableSpace X] : density X ≤ 𝔠 :=
  (density_eq_aleph0_iff.mpr inferInstance).le.trans aleph0_le_continuum

/-- The whole space is dense. -/
theorem of_card (h : #X ≤ 𝔠) : density X ≤ 𝔠 :=
  (density_le_card X).trans (max_le aleph0_le_continuum h)

/-- The product of two dense sets is dense. -/
theorem prod {A B : Type u} [TopologicalSpace A] [TopologicalSpace B]
    (ha : density A ≤ 𝔠) (hb : density B ≤ 𝔠) : density (A × B) ≤ 𝔠 :=
  (density_prod_le A B).trans (max_le ha hb)

/-- Label traces on a finite test set to realize arbitrary finite coordinate assignments. -/
theorem naturals : density NaturalsSupercontinuumPower ≤ 𝔠 := by
  classical
  let code (F : Finset unitInterval) (s : Set unitInterval) := F.filter (· ∈ s)
  let φ : Finset unitInterval × Finset (Finset unitInterval × ℕ) → NaturalsSupercontinuumPower :=
    fun p s ↦ p.2.sup fun a ↦ if a.1 = code p.1 s then a.2 else 0
  refine (density_le_iff aleph0_le_continuum).mpr ⟨range φ, ?_, mk_range_le.trans ?_⟩
  · rw [dense_iff_inter_open]
    rintro U hU ⟨f, hf⟩
    obtain ⟨I, t, ht, hsub⟩ := isOpen_pi_iff.mp hU f hf
    have hdiff : ∀ s t : Set unitInterval, ∃ x : unitInterval, (x ∈ s ↔ x ∈ t) → s = t := by
      intro s t
      by_contra! h
      exact (h 0).2 (Set.ext fun x ↦ (h x).1)
    choose c hc using hdiff
    let F := I.biUnion fun s ↦ I.image (c s)
    let T := I.image fun s ↦ (code F s, f s)
    refine ⟨φ (F, T), hsub fun i hi ↦ ?_, mem_range_self _⟩
    have he : φ (F, T) i = f i := by
      apply le_antisymm
      · apply Finset.sup_le
        intro a ha
        obtain ⟨j, hj, rfl⟩ := Finset.mem_image.mp ha
        change (if code F j = code F i then f j else 0) ≤ f i
        split
        · rename_i heq
          have hx : c j i ∈ F :=
            Finset.mem_biUnion.mpr ⟨j, hj, Finset.mem_image_of_mem _ hi⟩
          have hji := hc j i (by
            have := Finset.ext_iff.mp heq (c j i)
            simpa only [code, Finset.mem_filter, hx, true_and] using this)
          exact (congrArg f hji).le
        · exact Nat.zero_le _
      · refine le_trans ?_ (Finset.le_sup (f := fun a : Finset unitInterval × ℕ ↦
          if a.1 = code F i then a.2 else 0)
          (show (code F i, f i) ∈ T from Finset.mem_image_of_mem _ hi))
        simp
    rw [he]
    exact (ht i hi).2
  · have : Infinite unitInterval :=
      aleph0_le_mk_iff.mp (mk_unitInterval.symm ▸ aleph0_le_continuum)
    simp only [mk_prod, lift_id, mk_finset_of_infinite, mk_unitInterval, mk_nat,
      mul_eq_left aleph0_le_continuum aleph0_le_continuum aleph0_ne_zero,
      mul_eq_self aleph0_le_continuum, le_refl]

end SmallDensity

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.PiBounds
section _Consolidated_003

/-!
# Cardinality bounds by closing under countable operations

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.PiBounds

open CardinalFunctions.SuccessorStages

universe u

variable {X : Type u}

private theorem seq_size (h : #X ≤ 𝔠) : #(ℕ → X) ≤ 𝔠 := by
  rw [mk_arrow, lift_id', mk_nat, lift_aleph0]
  exact (power_le_power_right h).trans_eq continuum_power_aleph0

private theorem union_size {ι : Type u} (h : #ι ≤ 𝔠) (A : ι → Set X)
    (ha : ∀ i, #(A i) ≤ 𝔠) : #(⋃ i, A i) ≤ 𝔠 :=
  (mk_iUnion_le A).trans ((mul_le_mul' h (ciSup_le' ha)).trans_eq
    (mul_eq_self aleph0_le_continuum))

private theorem close_countable (S : Set X) (hs : #S ≤ 𝔠)
    (f : (ℕ → X) → (ℕ → ℕ × ℕ) → X) :
    ∃ D : Set X, S ⊆ D ∧ #D ≤ 𝔠 ∧ ∀ x : ℕ → X, (∀ n, x n ∈ D) → ∀ k, f x k ∈ D := by
  classical
  let step (A : Set X) := S ∪ range (fun p : (ℕ → A) × (ℕ → ℕ × ℕ) ↦
    f (fun n ↦ (p.1 n).val) p.2)
  have hb (A : Set X) (ha : #A ≤ 𝔠) : #(step A) ≤ 𝔠 := by
    have hp : #((ℕ → A) × (ℕ → ℕ × ℕ)) ≤ 𝔠 := by
      rw [mk_prod, lift_uzero]
      exact (mul_le_mul' (seq_size ha)
        ((Cardinal.lift_le.mpr (seq_size
          (mk_le_aleph0.trans aleph0_le_continuum : #(ℕ × ℕ) ≤ 𝔠))).trans_eq
          lift_continuum)).trans_eq (mul_eq_self aleph0_le_continuum)
    exact (mk_union_le _ _).trans ((add_le_add hs (mk_range_le.trans hp)).trans_eq
      (add_eq_self aleph0_le_continuum))
  let I := Stage (ℵ₀ : Cardinal.{u})
  let A : I → Set X := wellFounded_lt.fix fun a old ↦ step (⋃ b : Iio a, old b.val b.property)
  let B (a : I) := ⋃ b : Iio a, A b.val
  have he (a : I) : A a = step (B a) := by
    unfold A
    rw [WellFounded.fix_eq]
  have hA (a : I) : #(A a) ≤ 𝔠 := by
    induction a using (wellFounded_lt : WellFounded ((· < ·) : I → _ → Prop)).induction with
    | h a ih =>
      rw [he]
      exact hb _ (union_size ((cardinal_Iio_le a).trans aleph0_le_continuum)
        _ (fun b ↦ ih b.val b.property))
  have hi : #I ≤ 𝔠 := (cardinal_stage _).trans_le (Order.succ_le_of_lt aleph0_lt_continuum)
  refine ⟨⋃ a, A a, ?_, union_size hi A hA, ?_⟩
  · obtain ⟨a⟩ := nonempty_stage (le_refl (ℵ₀ : Cardinal.{u}))
    exact (show S ⊆ A a by rw [he]; exact subset_union_left).trans (subset_iUnion A a)
  · intro x hx k
    choose g hg using fun n ↦ mem_iUnion.mp (hx n)
    obtain ⟨a, ha⟩ := exists_strict_upper_bound le_rfl
      (show #(range g) ≤ ℵ₀ from le_aleph0_iff_set_countable.mpr (countable_range g)) Subtype.val
    have hx' (n : ℕ) : x n ∈ B a := mem_iUnion.mpr
      ⟨⟨g n, ha ⟨g n, mem_range_self n⟩⟩, hg n⟩
    refine mem_iUnion.mpr ⟨a, ?_⟩
    rw [he]
    exact Or.inr ⟨⟨fun n ↦ ⟨x n, hx' n⟩, k⟩, rfl⟩

variable [TopologicalSpace X]

/-- Unique limits keep the sequential closure of a small dense set small. -/
theorem sequential [SequentialSpace X] [UniqueSequentialLimitsSpace X]
    (h : Cardinals.density X ≤ 𝔠) : #X ≤ 𝔠 := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · simp
  obtain ⟨S, hd, hs⟩ := Cardinals.exists_dense_mk_le_density X
  choose! l hl using fun (u : ℕ → X) (hu : ∃ p : X, Tendsto u atTop (𝓝 p)) ↦ hu
  obtain ⟨D, hsd, hc, hf⟩ := close_countable S (hs.trans h) (fun u _ ↦ l u)
  have hcl : IsClosed D := by
    apply SequentialSpace.isClosed_of_seq
    intro u p hu hp
    have he : l u = p := UniqueSequentialLimitsSpace.eq_of_tendsto (hl u ⟨p, hp⟩) hp
    exact he ▸ hf u hu (fun _ ↦ (0, 0))
  rw [← hcl.closure_eq, (hd.mono hsd).closure_eq, mk_univ] at hc
  exact hc

private theorem pattern {X : Type u} [Nonempty X] (c : X → X → ℕ × ℕ)
    (h : ¬ #X ≤ 𝔠) :
    ∃ (x : Stage (ℵ₀ : Cardinal.{u}) → X) (y : X),
      (∀ i, x i ≠ y) ∧ ∀ i j, i < j → x i ≠ x j ∧ c (x i) (x j) = c (x i) y := by
  classical
  let z := Classical.arbitrary X
  choose! f hf using fun (u : ℕ → X) (k : ℕ → ℕ × ℕ)
    (hk : ∃ y, ∀ n, u n ≠ y ∧ c (u n) y = k n) ↦ hk
  obtain ⟨D, hz, hc, hd⟩ := close_countable {z}
    ((mk_singleton z).trans_le (one_le_aleph0.trans aleph0_le_continuum)) f
  obtain ⟨y, hy⟩ := not_forall.mp (show ¬ ∀ y, y ∈ D from fun e ↦
    h (by rwa [eq_univ_of_forall e, mk_univ] at hc))
  let I := Stage (ℵ₀ : Cardinal.{u})
  have hex (a : I) (p : Iio a → D) : ∃ t : D,
      ∀ b : Iio a, (p b : X) ≠ t.val ∧ c (p b) t = c (p b) y := by
    rcases isEmpty_or_nonempty (Iio a) with he | he
    · exact ⟨⟨z, hz rfl⟩, fun b ↦ isEmptyElim b⟩
    have : Countable (Iio a) := le_aleph0_iff_set_countable.mp (cardinal_Iio_le a) |>.to_subtype
    obtain ⟨e, he⟩ := exists_surjective_nat (Iio a)
    let u (n : ℕ) : X := p (e n)
    let k (n : ℕ) := c (u n) y
    refine ⟨⟨f u k, hd u (fun n ↦ (p (e n)).property) k⟩, fun b ↦ ?_⟩
    obtain ⟨n, rfl⟩ := he b
    exact hf u k ⟨y, fun i ↦ ⟨fun eq ↦ hy (eq ▸ (p (e i)).property), rfl⟩⟩ n
  choose pick hp using hex
  let x : I → D := wellFounded_lt.fix fun a old ↦ pick a (fun b ↦ old b.val b.property)
  have he (j : I) : x j = pick j (fun b ↦ x b.val) := by
    unfold x
    rw [WellFounded.fix_eq]
  refine ⟨fun i ↦ x i, y, fun i h ↦ hy (h ▸ (x i).property), fun i j hij ↦ ?_⟩
  dsimp only
  rw [he j]
  exact hp j (fun b ↦ x b.val) ⟨i, hij⟩

private theorem open_sequence (h : ∀ x : X, IsGδ ({x} : Set X)) :
    ∃ U : X → ℕ → Set X, (∀ x n, IsOpen (U x n)) ∧ (∀ x n, x ∈ U x n) ∧
      ∀ x y, x ≠ y → ∃ n, y ∉ U x n := by
  choose U ho he using fun x ↦ (h x).eq_iInter_nat
  refine ⟨U, ho, fun x ↦ mem_iInter.mp ((he x) ▸ (mem_singleton x) :
    x ∈ ⋂ n, U x n), fun x y hn ↦ ?_⟩
  by_contra! h'
  exact hn (show y ∈ ({x} : Set X) from (he x).symm ▸ mem_iInter.mpr h').symm

/-- The two indices separating a pair of points yield an uncountable discrete
subspace if the size of the space exceeds the continuum. -/
theorem spread (h : ∀ x : X, IsGδ ({x} : Set X)) [CountableSpread X] : #X ≤ 𝔠 := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · simp
  by_contra hn
  obtain ⟨U, ho, hx, hs⟩ := open_sequence h
  choose! k hk using hs
  let c (x y : X) := (k x y, k y x)
  obtain ⟨x, y, hy, hc⟩ := pattern c hn
  let I := Stage (ℵ₀ : Cardinal.{u})
  let A (p : ℕ × ℕ) := {i : I | c (x i) y = p}
  have ha (p : ℕ × ℕ) : (A p).Countable := by
    apply countable_coe_iff.mp
    apply CountableSpread.countable_index (fun i : A p ↦ x i)
      (fun i ↦ U (x i) p.1 ∩ U (x i) p.2) (fun _ ↦ (ho _ _).inter (ho _ _))
    have he (i j : A p) (hij : i < j) : c (x i) (x j) = p := (hc _ _ hij).2.trans i.property
    have ne (i j : A p) (hij : i < j) : x i ≠ x j := (hc _ _ hij).1
    intro i j
    refine ⟨fun h ↦ ?_, by rintro rfl; exact ⟨hx _ _, hx _ _⟩⟩
    rcases lt_trichotomy i j with hij | hij | hij
    · have h' := h.1
      rw [← congrArg Prod.fst (he i j hij)] at h'
      exact (hk _ _ (ne i j hij) h').elim
    · exact hij
    · have h' := h.2
      rw [← congrArg Prod.snd (he j i hij)] at h'
      exact (hk _ _ (ne j i hij).symm h').elim
  have hall : (univ : Set I).Countable := (countable_iUnion ha).mono fun i _ ↦
    mem_iUnion.mpr ⟨c (x i) y, rfl⟩
  have hle := le_aleph0_iff_set_countable.mpr hall
  rw [mk_univ, cardinal_stage] at hle
  exact (Order.lt_succ _).not_ge hle

private theorem thin (B : X → ℕ → Set X)
    (hb : ∀ x, Sapirovskii.IsLocalPiBase x (range (B x)))
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (D V : Set X) (hv : IsOpen V) (hne : (V ∩ D).Nonempty) :
    ∃ p : ℕ → D × ℕ, (⋃ n, B (p n).1 (p n).2) ⊆ V ∧
      V ∩ D ⊆ closure (⋃ n, B (p n).1 (p n).2) := by
  classical
  let C := {U : Set X | U ⊆ V ∧ ∃ p : D × ℕ, B p.1 p.2 = U}
  obtain ⟨A, ha, hd, hm⟩ := Cardinals.exists_maximal_pairwiseDisjoint_subset C
  have hA : A.Countable := by
    apply hccc A _ hd
    intro U hu
    obtain ⟨p, rfl⟩ := (ha hu).2
    exact (hb p.1).1 _ (mem_range_self _)
  have hc : V ∩ D ⊆ closure (⋃₀ A) := by
    intro x hx
    by_contra hn
    obtain ⟨U, ⟨n, rfl⟩, hs⟩ := (hb x).2 _ (hv.inter isClosed_closure.isOpen_compl)
      ⟨hx.1, hn⟩
    have hmem : B x n ∈ A := hm _ ⟨hs.trans inter_subset_left, ⟨⟨x, hx.2⟩, n⟩, rfl⟩
      (fun W hw ↦ disjoint_left.mpr fun _ hy hy' ↦ (hs hy).2 (subset_closure ⟨W, hw, hy'⟩))
    obtain ⟨y, hy⟩ := ((hb x).1 _ (mem_range_self n)).2
    exact (hs hy).2 (subset_closure ⟨_, hmem, hy⟩)
  have hn : A.Nonempty := by
    by_contra! h
    simpa [h] using hne.mono hc
  obtain ⟨f, rfl⟩ := hA.exists_eq_range hn
  choose p hp using fun n ↦ (ha (mem_range_self (f := f) n)).2
  refine ⟨p, ?_⟩
  simpa only [hp, sUnion_range] using
    And.intro (sUnion_subset fun _ hu ↦ (ha hu).1) hc

/-- Countable local π-bases suffice for the continuum bound in a regular ccc space
with Gδ points. -/
theorem piCharacter [RegularSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) (h : ∀ x : X, IsGδ ({x} : Set X)) [CountablePiCharacter X] : #X ≤ 𝔠 := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · simp
  have hex (x : X) : ∃ B : ℕ → Set X, Sapirovskii.IsLocalPiBase x (range B) := by
    obtain ⟨B, hb, hc⟩ := CountablePiCharacter.out x
    obtain ⟨U, hu, -⟩ := hb.2 univ isOpen_univ (mem_univ x)
    obtain ⟨f, rfl⟩ := hc.exists_eq_range ⟨U, hu⟩
    exact ⟨f, hb⟩
  choose B hb using hex
  choose! f hf using fun (x : ℕ → X) (k : ℕ → ℕ × ℕ)
    (ht : ∃ y, y ∉ closure (⋃ n, B (x n) (k n).1)) ↦ ht
  let z := hX.some
  obtain ⟨D, hz, hc, hd⟩ := close_countable {z}
    ((mk_singleton z).trans_le (one_le_aleph0.trans aleph0_le_continuum)) f
  have hD : Dense D := by
    intro x
    by_contra hn
    obtain ⟨K, hk, hcl, hs⟩ := exists_mem_nhds_isClosed_subset
      (isClosed_closure.isOpen_compl.mem_nhds hn)
    have hsub : D ⊆ Kᶜ := fun _ hy hk' ↦ hs hk' (subset_closure hy)
    obtain ⟨p, hp, hcov⟩ := thin B hb hccc D Kᶜ hcl.isOpen_compl ⟨z, hsub (hz rfl), hz rfl⟩
    have hm : x ∉ closure (⋃ n, B (p n).1 (p n).2) :=
      fun he ↦ closure_minimal (hp.trans (compl_subset_compl.mpr interior_subset))
        isOpen_interior.isClosed_compl he (mem_interior_iff_mem_nhds.mpr hk)
    have hmem := hd (fun n ↦ (p n).1) (fun n ↦ (p n).1.property) (fun n ↦ ((p n).2, 0))
    exact hf (fun n ↦ (p n).1) (fun n ↦ ((p n).2, 0)) ⟨x, hm⟩ (hcov ⟨hsub hmem, hmem⟩)
  obtain ⟨U, ho, hx, hs⟩ := open_sequence h
  let W (p : ℕ → D × ℕ) := closure (⋃ n, B (p n).1 (p n).2)
  have hcode (x : X) (n : ℕ) : ∃ p, x ∈ W p ∧ W p ⊆ U x n := by
    obtain ⟨K, hk, hcl, hs⟩ := exists_mem_nhds_isClosed_subset ((ho x n).mem_nhds (hx x n))
    have hi : x ∈ interior K := mem_interior_iff_mem_nhds.mpr hk
    obtain ⟨p, hp, hcov⟩ := thin B hb hccc D _ isOpen_interior
      (hD.inter_open_nonempty _ isOpen_interior ⟨x, hi⟩)
    refine ⟨p, ?_, (closure_minimal (hp.trans interior_subset) hcl).trans hs⟩
    exact closure_minimal hcov isClosed_closure (hD.open_subset_closure_inter isOpen_interior hi)
  choose p hp hsub using hcode
  have hinj : Function.Injective p := by
    intro x y he
    by_contra hn
    obtain ⟨n, hn⟩ := hs x y hn
    exact hn (hsub x n (he.symm ▸ hp y n))
  apply (mk_le_of_injective hinj).trans
  apply seq_size
  apply seq_size
  rw [mk_prod, lift_uzero, mk_nat, lift_aleph0]
  exact (mul_le_mul' hc aleph0_le_continuum).trans_eq (mul_eq_self aleph0_le_continuum)

end TopologyByExample.PiBounds

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.PiCWLocal
section _Consolidated_004

/-!
# Contractible open neighbourhoods in CW complexes

A partial family of paths is continuous on its open domain. We extend the family over
successive skeleta by pushing a collar of each attaching sphere radially outward.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Metric Filter ContinuousMap
open scoped unitInterval

namespace TopologyByExample.CWComplexes.Local

open WeakContraction RelCWComplex

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private inductive Slot (X : Type*)
  | empty
  | full (x : X)

open Slot

private instance : TopologicalSpace (Slot X) where
  IsOpen s := (empty ∈ s → s = univ) ∧ IsOpen (full ⁻¹' s)
  isOpen_univ := ⟨fun _ ↦ rfl, isOpen_univ⟩
  isOpen_inter s t hs ht :=
    ⟨fun h ↦ by rw [hs.1 h.1, ht.1 h.2, inter_univ], hs.2.inter ht.2⟩
  isOpen_sUnion s hs := by
    constructor
    · intro h
      obtain ⟨t, ht, he⟩ := mem_sUnion.mp h
      exact eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨t, ht, by rw [(hs _ ht).1 he]; trivial⟩
    rw [preimage_sUnion]
    exact isOpen_biUnion fun t ht ↦ (hs _ ht).2

private def live (F : Y → Slot X) := {y | ∃ p, F y = full p}

private def get (c : X) : Slot X → X
  | empty => c
  | full p => p

private theorem opened {F : Y → Slot X} (h : Continuous F) : IsOpen (live F) := by
  have ho : IsOpen (range (full : X → Slot X)) := by
    refine ⟨fun he ↦ ?_, ?_⟩
    · obtain ⟨_, he⟩ := he
      contradiction
    · rw [preimage_range]
      exact isOpen_univ
  have e : live F = F ⁻¹' range full := by ext; simp [live, eq_comm]
  exact e.symm ▸ ho.preimage h

private theorem get_cont (c : X) : ContinuousOn (get c) (range full) := by
  rw [continuousOn_iff_continuous_domRestrict, continuous_def]
  intro U hu
  refine isOpen_induced_iff.mpr ⟨full '' U, ⟨?_, ?_⟩, ?_⟩
  · rintro ⟨_, _, h⟩
    contradiction
  · rwa [preimage_image_eq _ (show Function.Injective (full : X → Slot X) from
      fun _ _ h ↦ Slot.full.inj h)]
  ext ⟨_, x, rfl⟩
  simp [get]

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem get_eq {F : Y → Slot X} (c : X) {x : Y} (hx : x ∈ live F) :
    full (get c (F x)) = F x := by
  obtain ⟨p, hp⟩ := hx
  rw [hp]
  rfl

private theorem pack {D : Set Y} (hd : IsOpen D) (P : Y → I → X)
    (hp : ContinuousOn (Function.uncurry P) (D ×ˢ univ)) :
    ∃ F : C(Y, Slot C(I, X)), live F = D ∧
      ∀ y ∈ D, ∀ c : C(I, X), ∀ t, get c (F y) t = P y t := by
  classical
  let Q : C(D × I, X) := ⟨fun p ↦ P p.1.val p.2,
    hp.comp_continuous ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_snd)
      fun p ↦ ⟨p.1.property, trivial⟩⟩
  let F (y : Y) := if h : y ∈ D then full (Q.curry ⟨y, h⟩) else empty
  have hc : Continuous F := by
    rw [continuous_def]
    intro U hu
    by_cases h : empty ∈ U
    · rw [hu.1 h, preimage_univ]
      exact isOpen_univ
    have he : F ⁻¹' U = Subtype.val '' (Q.curry ⁻¹' (full ⁻¹' U)) := by
      ext y
      constructor
      · intro hy
        change F y ∈ U at hy
        unfold F at hy
        split at hy
        · next hy' => exact ⟨⟨y, hy'⟩, hy, rfl⟩
        exact (h hy).elim
      rintro ⟨z, hz, rfl⟩
      change F z.val ∈ U
      rw [show F z.val = full (Q.curry z) from dite_eq_left z.property]
      exact hz
    rw [he]
    exact hd.isOpenMap_subtypeVal _ (hu.2.preimage Q.curry.continuous)
  refine ⟨⟨F, hc⟩, ?_, fun y hy c t ↦ ?_⟩
  · ext y
    change (∃ p, F y = full p) ↔ y ∈ D
    by_cases hy : y ∈ D <;> simp [F, hy]
  change get c (F y) t = _
  unfold F
  rw [dite_eq_left hy]
  rfl

omit [TopologicalSpace X] [TopologicalSpace Y] in
private theorem live_iff {F : Y → Slot X} {y : Y} :
    y ∈ live F ↔ F y ≠ empty := by
  change (∃ p, F y = full p) ↔ _
  cases F y <;> simp

omit [TopologicalSpace X] in
private theorem slot_eq {p q : Slot X} (c : X) (he : p ≠ empty ↔ q ≠ empty)
    (h : p ≠ empty → get c p = get c q) : p = q := by
  cases p <;> cases q <;> simp_all [get]

private def path (c : X) (p : Slot C(I, X)) := get (ContinuousMap.const I c) p

private theorem trace_cont {F : Y → Slot C(I, X)} {S : Set Y} (c : X)
    (h : ContinuousOn F S) (hs : S ⊆ live F) :
    ContinuousOn (fun y ↦ path c (F y)) S :=
  (get_cont _).comp h fun _ hy ↦ ⟨_, get_eq (ContinuousMap.const I c) (hs hy)⟩

private noncomputable def ramp (a b t : I) : I :=
  projIcc 0 1 zero_le_one ((t.val - a.val) / (b.val - a.val))

private theorem ramp_cont (a b : I) : Continuous (ramp a b) :=
  continuous_projIcc.comp ((continuous_subtypeVal.sub continuous_const).div_const _)

private theorem ramp_lo {a b t : I} (hab : a < b) (ht : t ≤ a) : ramp a b t = 0 := by
  have h : (t.val - a.val) / (b.val - a.val) ≤ 0 :=
    div_nonpos_of_nonpos_of_nonneg (sub_nonpos.mpr ht) (sub_nonneg.mpr hab.le)
  ext
  simp [ramp, projIcc, h]

private theorem ramp_hi {a b t : I} (hab : a < b) (ht : b ≤ t) : ramp a b t = 1 := by
  have h : 1 ≤ (t.val - a.val) / (b.val - a.val) :=
    (one_le_div (sub_pos.mpr (show a.val < b.val from hab))).mpr
      (sub_le_sub_right (show b.val ≤ t.val from ht) a.val)
  ext
  simp [ramp, projIcc, min_eq_left h]

section Build

variable [T2Space X] [CWComplex (univ : Set X)] {c : X} {U : Set X} {n : ℕ}

private structure Family (c : X) (U : Set X) (n : ℕ) where
  F : X → Slot C(I, X)
  a : I
  pos : 0 < a
  cont : ContinuousOn F (sk X n)
  inside : ∀ y ∈ sk X n, y ∈ live F → y ∈ U
  start : ∀ y ∈ sk X n, y ∈ live F → ∀ t ≤ a, path c (F y) t = y
  stop : ∀ y ∈ sk X n, y ∈ live F → path c (F y) 1 = c
  stays : ∀ y ∈ sk X n, y ∈ live F → ∀ t, path c (F y) t ∈ sk X n ∩ live F

private structure Piece (s : Family c U n) (b : I) (j : Cell X n) where
  H : C(Disk n, Slot C(I, X))
  edge : ∀ v ∈ rim n, H v = s.F (charMap j v)
  inside : ∀ v ∈ live H, charMap j v ∈ U
  start : ∀ v ∈ live H, ∀ t ≤ b, path c (H v) t = charMap j v
  stop : ∀ v ∈ live H, path c (H v) 1 = c
  stays : ∀ v ∈ live H, ∀ t, path c (H v) t ∈ sk X n ∩ live s.F ∨
    ∃ w ∈ live H, charMap j w = path c (H v) t
private lemma extend_cells (s : Family c U n) {b : I} (A : ∀ j : Cell X n, Piece s b j) :
    ∃ F : X → Slot C(I, X), EqOn F s.F (sk X n) ∧ ∀ j v, F (charMap j v) = (A j).H v := by
  classical
  let rep := fun y : X ↦ ∃ j : Cell X n, ∃ v : Disk n, v.val ∈ ball 0 1 ∧ charMap j v = y
  let F : X → Slot C(I, X) := fun y ↦
    if h : rep y then (A h.choose).H h.choose_spec.choose else s.F y
  have hsk : EqOn F s.F (sk X n) := by
    intro y hy
    have hn : ¬ rep y := by
      rintro ⟨j, v, hv, rfl⟩
      exact Set.disjoint_left.mp (disjoint_skeletonLT_openCell (j := j) le_rfl) hy
        ⟨v.val, hv, rfl⟩
    exact dite_eq_right hn
  refine ⟨F, hsk, ?_⟩
  intro j v
  by_cases hv : v.val ∈ ball 0 1
  · have he : rep (charMap j v) := ⟨j, v, hv, rfl⟩
    unfold F
    rw [dite_eq_left he]
    suffices ∀ i : Cell X n, ∀ w : Disk n, w.val ∈ ball 0 1 → charMap i w = charMap j v →
        (A i).H w = (A j).H v from
      this _ _ he.choose_spec.choose_spec.1 he.choose_spec.choose_spec.2
    intro i w hw heq
    have hji : i = j := by
      have h := eq_of_not_disjoint_openCell (j := i) (i := j)
        (Set.not_disjoint_iff.mpr ⟨charMap j v, ⟨w.val, hw, heq⟩, ⟨v.val, hv, rfl⟩⟩)
      simpa using h
    subst i
    have hwv : w = v := Subtype.ext ((RelCWComplex.map n j).injOn
      (by rw [source_eq]; exact hw) (by rw [source_eq]; exact hv) heq)
    rw [hwv]
  · have hvs : v ∈ rim n := by
      change v.val ∈ sphere (0 : Fin n → ℝ) 1
      apply mem_sphere.mpr
      exact le_antisymm (mem_closedBall.mp v.property) (not_lt.mp (mt mem_ball.mpr hv))
    exact (hsk (charMap_rim j hvs)).trans ((A j).edge v hvs).symm

private theorem advance (s : Family c U n) {b : I} (hb : 0 < b) (hle : b ≤ s.a)
    (A : ∀ j : Cell X n, Piece s b j) :
    ∃ s' : Family c U (n + 1), EqOn s'.F s.F (sk X n) ∧
      ∀ j v, s'.F (charMap j v) = (A j).H v := by
  obtain ⟨F, hF, hFA⟩ := extend_cells s A
  have old {x : X} (hx : x ∈ sk X n) : x ∈ live F ↔ x ∈ live s.F := by
    rw [live_iff, live_iff, hF hx]
  have new (j : Cell X n) (v : Disk n) : charMap j v ∈ live F ↔ v ∈ live (A j).H := by
    rw [live_iff, live_iff, hFA]
  have incl : sk X n ∩ live s.F ⊆ sk X (n + 1) ∩ live F :=
    fun _ h ↦ ⟨sk_mono (Nat.le_succ _) h.1, (old h.1).mpr h.2⟩
  refine ⟨⟨F, b, hb, continuousOn_sk _ _ ?_, ?_, ?_, ?_, ?_⟩, hF, hFA⟩
  · intro m hm j
    rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hm) with hmn | rfl
    · exact (s.cont.congr hF).comp_continuous (charMap j).continuous fun v ↦
        sk_mono hmn (charMap_mem j v)
    exact (show F ∘ charMap j = (A j).H from funext (hFA j)).symm ▸ (A j).H.continuous
  · intro y hy hl
    rcases sk_succ y hy with hy | ⟨j, v, rfl⟩
    · exact s.inside _ hy ((old hy).mp hl)
    exact (A j).inside _ ((new j v).mp hl)
  · intro y hy hl t ht
    rcases sk_succ y hy with hy | ⟨j, v, rfl⟩
    · rw [hF hy]
      exact s.start _ hy ((old hy).mp hl) t (ht.trans hle)
    rw [hFA]
    exact (A j).start _ ((new j v).mp hl) _ ht
  · intro y hy hl
    rcases sk_succ y hy with hy | ⟨j, v, rfl⟩
    · rw [hF hy]
      exact s.stop _ hy ((old hy).mp hl)
    rw [hFA]
    exact (A j).stop _ ((new j v).mp hl)
  · intro y hy hl t
    rcases sk_succ y hy with hy | ⟨j, v, rfl⟩
    · rw [hF hy]
      exact incl (s.stays _ hy ((old hy).mp hl) t)
    rw [hFA]
    rcases (A j).stays _ ((new j v).mp hl) t with h | ⟨w, hw, he⟩
    · exact incl h
    rw [← he]
    exact ⟨charMap_mem j w, (new j w).mpr hw⟩

end Build

private theorem run_compact {U : Set X} (hu : IsOpen U) (p : Y × I → X)
    (hc : ContinuousOn p (univ ×ˢ univ)) : IsOpen {y | ∀ t, p (y, t) ∈ U} := by
  rw [univ_prod_univ, continuousOn_univ] at hc
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  obtain ⟨A, B, ha, _, hay, hb, h⟩ := generalized_tube_lemma isCompact_singleton
    isCompact_univ (hu.preimage hc) (show {y} ×ˢ univ ⊆ p ⁻¹' U from by
      rintro ⟨_, t⟩ ⟨rfl, _⟩; exact hy t)
  exact mem_of_superset (ha.mem_nhds (hay rfl)) fun z hz t ↦ h ⟨hz, hb (mem_univ t)⟩

section Collar

variable {k : ℕ}

private abbrev Punct (k : ℕ) := {v : Disk (k + 1) // v.val ≠ 0}

private noncomputable def push (v : Punct k) (t : I) : Disk (k + 1) :=
  ⟨radialPush (t, v.val.val), radialPush_mem t v.val.property v.property⟩

private theorem cont_push : Continuous (Function.uncurry (push (k := k))) := by
  have hn : ∀ p : Punct k × I, ‖p.1.val.val‖ ≠ 0 :=
    fun p ↦ norm_ne_zero_iff.mpr p.1.property
  unfold Function.uncurry push radialPush
  fun_prop (disch := exact hn _)

private theorem push_one (v : Punct k) : push v 1 ∈ rim (k + 1) :=
  radialPush_one_sphere v.property

private theorem push_zero (v : Punct k) : push v 0 = v.val :=
  Subtype.ext (radialPush_zero _)

private theorem push_add (v : Punct k) (s t : I) :
    let w : Punct k := ⟨push v s, radialPush_ne s v.property⟩
    ∃ r : I, push w t = push v r ∧ (t = 1 → r = 1) := by
  let r : I := ⟨s.val + t.val * (1 - s.val), by
    constructor <;> nlinarith [s.property.1, s.property.2, t.property.1, t.property.2]⟩
  refine ⟨r, Subtype.ext ?_, fun ht ↦ by subst t; ext; simp [r]⟩
  change radialPush (t, radialPush (s, v.val.val)) = radialPush (r, v.val.val)
  have ha := norm_ne_zero_iff.mpr v.property
  have hb := norm_ne_zero_iff.mpr (radialPush_ne s v.property)
  rw [radialPush_norm s v.property] at hb
  unfold radialPush
  dsimp only [r]
  rw [show ‖((1 - s.val) + s.val / ‖v.val.val‖) • v.val.val‖ =
    (1 - s.val) * ‖v.val.val‖ + s.val from radialPush_norm s v.property, smul_smul]
  congr 1
  field_simp
  ring

private def collar (f : C(Disk (k + 1), X)) (F : X → Slot C(I, X)) (U : Set X) :=
  {v : Punct k | f (push v 1) ∈ live F ∧ ∀ t, f (push v t) ∈ U}

private theorem collar_stays {f : C(Disk (k + 1), X)} {F : X → Slot C(I, X)}
    {U : Set X} {v : Punct k} (hv : v ∈ collar f F U) (t : I) :
    (⟨push v t, radialPush_ne t v.property⟩ : Punct k) ∈ collar f F U := by
  constructor
  · obtain ⟨r, hr, h1⟩ := push_add v t 1
    rw [hr, h1 rfl]
    exact hv.1
  · intro u
    obtain ⟨r, hr, _⟩ := push_add v t u
    rw [hr]
    exact hv.2 r

private theorem extend_open {D : Set Y} (hd : IsOpen D) (f : C(D, Slot X)) :
    ∃ g : C(Y, Slot X), (∀ y : D, g y = f y) ∧ ∀ y ∈ live g, y ∈ D := by
  classical
  let g (y : Y) := if h : y ∈ D then f ⟨y, h⟩ else empty
  have he (y : D) : g y = f y := dite_eq_left y.property
  have hmiss (y : Y) (hy : y ∉ D) : g y = empty := dite_eq_right hy
  have hc : Continuous g := by
    rw [continuous_def]
    intro T ht
    by_cases h : empty ∈ T
    · rw [ht.1 h, preimage_univ]; exact isOpen_univ
    have eq : g ⁻¹' T = Subtype.val '' (f ⁻¹' T) := by
      ext y
      constructor
      · intro hy
        by_cases hd' : y ∈ D
        · exact ⟨⟨y, hd'⟩, show f ⟨y, hd'⟩ ∈ T by rw [← he]; exact hy, rfl⟩
        exact (h (hmiss y hd' ▸ (show g y ∈ T from hy))).elim
      rintro ⟨y, hy, rfl⟩
      exact show g y ∈ T by rw [he]; exact hy
    rw [eq]
    exact hd.isOpenMap_subtypeVal _ (ht.preimage f.continuous)
  exact ⟨⟨g, hc⟩, he, fun y hy ↦ of_not_not fun h ↦ live_iff.mp hy (hmiss y h)⟩

variable [T2Space X] [CWComplex (univ : Set X)] {c : X} {U : Set X}

private theorem attach (s : Family c U (k + 1)) (hu : IsOpen U) {b : I} (hb : b < s.a)
    (j : Cell X (k + 1)) : Nonempty (Piece s b j) := by
  let f := charMap j
  let g (v : Punct k) := f (push v 1)
  have hg : Continuous g :=
    f.continuous.comp (cont_push.comp (continuous_id.prodMk continuous_const))
  have hm (v : Punct k) : g v ∈ sk X (k + 1) := charMap_rim j (push_one v)
  have hfg := s.cont.comp_continuous hg hm
  let D := collar f s.F U
  have hd : IsOpen D := (opened hfg).inter
    (run_compact hu _ (f.continuous.comp cont_push).continuousOn)
  let L (v : Punct k) (t : I) := f (push v (ramp b s.a t))
  let R (v : Punct k) := path c (s.F (g v))
  let P (v : Punct k) (t : I) := if t ≤ s.a then L v t else R v t
  have hl : Continuous (Function.uncurry L) :=
    f.continuous.comp (cont_push.comp
      (continuous_fst.prodMk ((ramp_cont _ _).comp continuous_snd)))
  have hr : ContinuousOn R D :=
    trace_cont c hfg.continuousOn (fun v hv ↦ hv.1)
  have hp : ContinuousOn (Function.uncurry P) (D ×ˢ univ) := by
    apply ContinuousOn.if (p := fun p : Punct k × I ↦ p.2 ≤ s.a)
    · rintro ⟨v, t⟩ ⟨⟨hv, _⟩, hfront⟩
      have ht : t = s.a :=
        frontier_le_subset_eq continuous_snd continuous_const hfront
      subst t
      change f (push v (ramp b s.a s.a)) = R v s.a
      rw [ramp_hi hb le_rfl]
      exact (s.start _ (hm v) hv.1 _ le_rfl).symm
    · exact hl.continuousOn
    exact ((hr.comp continuousOn_fst (s := D ×ˢ univ) fun _ h ↦ h.1).eval
      continuousOn_snd).mono inter_subset_left
  obtain ⟨H, hD, hH⟩ := pack hd P hp
  have ho : IsOpen {v : Disk (k + 1) | v.val ≠ 0} :=
    isOpen_ne_fun continuous_subtypeVal continuous_const
  obtain ⟨G, he, hsub⟩ := extend_open ho H
  have iff' (v : Punct k) : v.val ∈ live G ↔ v ∈ D := by
    rw [← hD, live_iff, live_iff, he]
  have eq (v : Punct k) (hv : v ∈ D) (t : I) : path c (G v.val) t = P v t := by
    rw [he]
    exact hH v hv _ t
  have old (v : Punct k) (hv : v.val ∈ rim (k + 1)) (t : I) : push v t = v.val :=
    Subtype.ext (radialPush_sphere_fix _ hv)
  refine ⟨⟨G, ?_, ?_, ?_, ?_, ?_⟩⟩
  · intro v hv
    have hn : v.val ≠ 0 := norm_ne_zero_iff.mp
      ((mem_sphere_zero_iff_norm.mp hv).trans_ne one_ne_zero)
    let w : Punct k := ⟨v, hn⟩
    have hw : v ∈ live G ↔ f v ∈ live s.F := by
      rw [iff' w]
      change (g w ∈ live s.F ∧ ∀ t, f (push w t) ∈ U) ↔ _
      simp only [g, old w hv]
      exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, fun _ ↦ s.inside _ (charMap_rim j hv) h⟩⟩
    refine slot_eq (ContinuousMap.const I c) (by rw [← live_iff, ← live_iff]; exact hw) ?_
    intro h
    have hm' := hw.mp (live_iff.mpr h)
    apply ContinuousMap.ext
    intro t
    change path c (G w.val) t = path c (s.F (f w.val)) t
    rw [eq w ((iff' w).mp (live_iff.mpr h))]
    unfold P L R g
    simp only [old w hv]
    split
    · next ht => exact (s.start _ (charMap_rim j hv) hm' _ ht).symm
    rfl
  · intro v hv
    let w : Punct k := ⟨v, hsub v hv⟩
    have hh := ((iff' w).mp hv).2 0
    rwa [push_zero] at hh
  · intro v hv t ht
    let w : Punct k := ⟨v, hsub v hv⟩
    change path c (G w.val) t = _
    rw [eq w ((iff' w).mp hv), show P w t = L w t from ite_eq_left (ht.trans hb.le)]
    unfold L
    rw [ramp_lo hb ht, push_zero]
  · intro v hv
    let w : Punct k := ⟨v, hsub v hv⟩
    have hw := (iff' w).mp hv
    change path c (G w.val) 1 = c
    rw [eq w hw]
    unfold P
    split
    · next ht =>
      unfold L
      rw [ramp_hi hb (show s.a ≤ 1 from s.a.property.2)]
      exact (s.start _ (hm w) hw.1 1 ht).symm.trans (s.stop _ (hm w) hw.1)
    exact s.stop _ (hm w) hw.1
  · intro v hv t
    let w : Punct k := ⟨v, hsub v hv⟩
    have hw := (iff' w).mp hv
    have hh : path c (G v) t = P w t := eq w hw t
    rw [hh]
    unfold P
    split
    · exact Or.inr ⟨_, (iff' _).mpr (collar_stays hw (ramp b s.a t)), rfl⟩
    exact Or.inl (s.stays _ (hm w) hw.1 t)

end Collar

section Initial

variable [T2Space X] [cw : CWComplex (univ : Set X)] {c : X} {U : Set X} {n : ℕ}

private def blank (c : X) (U : Set X) (n : ℕ) : Family c U n where
  F := fun _ ↦ empty
  a := 1
  pos := zero_lt_one
  cont := continuousOn_const
  inside := fun _ _ h ↦ (live_iff.mp h rfl).elim
  start := fun _ _ h ↦ (live_iff.mp h rfl).elim
  stop := fun _ _ h ↦ (live_iff.mp h rfl).elim
  stays := fun _ _ h ↦ (live_iff.mp h rfl).elim

private def skip (c : X) (U : Set X) (b : I) (j : Cell X n) : Piece (blank c U n) b j where
  H := ContinuousMap.const _ empty
  edge := fun _ _ ↦ rfl
  inside := fun _ h ↦ (live_iff.mp h rfl).elim
  start := fun _ h ↦ (live_iff.mp h rfl).elim
  stop := fun _ h ↦ (live_iff.mp h rfl).elim
  stays := fun _ h ↦ (live_iff.mp h rfl).elim

private theorem first (hu : IsOpen U) (hc : c ∈ U) (j : Cell X n) {v₀ : Disk n}
    (hv : v₀.val ∈ ball 0 1) (he : charMap j v₀ = c) {b : I} (hb : b < 1) :
    ∃ p : Piece (blank c U n) b j, v₀ ∈ live p.H := by
  let f := cw.map n j
  have hf : ContinuousOn f (ball 0 1) :=
    (cw.continuousOn n j).mono ball_subset_closedBall
  have hnh : f ⁻¹' U ∩ ball 0 1 ∈ 𝓝 v₀.val :=
    inter_mem ((hf.continuousAt (isOpen_ball.mem_nhds hv)).preimage_mem_nhds
      (hu.mem_nhds (show charMap j v₀ ∈ U by rwa [he]))) (isOpen_ball.mem_nhds hv)
  obtain ⟨ε, hε, hsub⟩ := Metric.mem_nhds_iff.mp hnh
  let D := {v : Disk n | v.val ∈ ball v₀.val ε}
  have hd : IsOpen D := isOpen_ball.preimage continuous_subtypeVal
  have hd₀ : v₀ ∈ D := mem_ball_self hε
  let z (v : Disk n) (t : I) :=
    (1 - (ramp b 1 t).val) • v.val + (ramp b 1 t).val • v₀.val
  have hz (v : Disk n) (h : v ∈ D) (t : I) : z v t ∈ ball v₀.val ε :=
    convex_ball _ _ h hd₀ (sub_nonneg.mpr (ramp b 1 t).property.2)
      (ramp b 1 t).property.1 (sub_add_cancel _ _)
  have hzc : Continuous (Function.uncurry z) := by
    have ht := ramp_cont b 1
    unfold Function.uncurry z
    fun_prop
  obtain ⟨H, hD, hH⟩ := pack hd (fun v t ↦ f (z v t))
    (hf.comp hzc.continuousOn (s := D ×ˢ univ) fun p h ↦ (hsub (hz p.1 h.1 p.2)).2)
  have eq (v : Disk n) (h : v ∈ live H) (t : I) : path c (H v) t = f (z v t) :=
    hH v (hD ▸ h) _ t
  refine ⟨⟨H, ?_, fun v h ↦ (hsub (show v ∈ D by rwa [← hD])).1, ?_, ?_, ?_⟩,
    hD.symm ▸ hd₀⟩
  · intro v h
    change H v = empty
    by_contra he'
    have hv' : v ∈ D := hD ▸ live_iff.mpr he'
    exact (mem_ball.mp (hsub hv').2).ne (mem_sphere.mp h)
  · intro v h t ht
    rw [eq v h]
    simp [z, ramp_lo hb ht]
    rfl
  · intro v h
    rw [eq v h]
    change f v₀.val = c at he
    simpa [z, ramp_hi hb le_rfl] using he
  · intro v h t
    have hzt := hz v (hD ▸ h) t
    rw [eq v h]
    exact Or.inr ⟨⟨_, ball_subset_closedBall (hsub hzt).2⟩, hD.symm ▸ hzt, rfl⟩

private theorem initial (hu : IsOpen U) (hc : c ∈ U) :
    ∃ n, ∃ s : Family c U (n + 1), c ∈ sk X (n + 1) ∩ live s.F := by
  classical
  have hx : c ∈ ⋃ n, ⋃ j : Cell X n, openCell n j := by
    rw [CWComplex.iUnion_openCell_eq_complex]; trivial
  obtain ⟨n, j, v, hv, he⟩ := mem_iUnion₂.mp hx
  obtain ⟨b, hb, hb'⟩ := exists_between (zero_lt_one : (0 : I) < 1)
  let v₀ : Disk n := ⟨v, ball_subset_closedBall hv⟩
  obtain ⟨p, hp⟩ := first hu hc j (v₀ := v₀) hv he hb'
  let A : ∀ i : Cell X n, Piece (blank c U n) b i :=
    Function.update (skip c U b) j p
  obtain ⟨s, _, h⟩ := advance (blank c U n) hb hb'.le A
  have he' : charMap j v₀ = c := he
  refine ⟨n, s, he' ▸ charMap_mem j v₀, ?_⟩
  rw [live_iff, ← congrArg s.F he', h, show A j = p from Function.update_self ..]
  exact live_iff.mp hp

end Initial

section Limit

variable [T2Space X] [CWComplex (univ : Set X)] {c : X} {U : Set X}

private theorem step (hu : IsOpen U) (n : ℕ) (s : Family c U (n + 1)) :
    ∃ s' : Family c U (n + 2), EqOn s'.F s.F (sk X (n + 1)) := by
  obtain ⟨b, hb, hba⟩ := exists_between s.pos
  obtain ⟨s', h, _⟩ := advance s hb hba.le fun j ↦ (attach s hu hba j).some
  exact ⟨s', h⟩

private theorem neighbourhood (hu : IsOpen U) (hc : c ∈ U) :
    ∃ V ∈ 𝓝 c, IsOpen V ∧ V ⊆ U ∧ ContractibleSpace V := by
  classical
  obtain ⟨k, s, hcs⟩ := initial hu hc
  choose next hn using step (c := c) hu
  let S : (n : ℕ) → Family c U (k + n + 1) :=
    Nat.rec s fun n a ↦ next (k + n) a
  have compat {n m : ℕ} (h : n ≤ m) :
      EqOn (S m).F (S n).F (sk X (k + n + 1)) := by
    induction m, h using Nat.le_induction with
    | base => exact fun _ _ ↦ rfl
    | succ m h ih =>
      intro y hy
      exact (hn (k + m) (S m) (sk_mono (show k + n + 1 ≤ k + m + 1 by omega) hy)).trans
        (ih hy)
  have hex (x : X) : ∃ n, x ∈ sk X (k + n + 1) := by
    have ht : x ∈ ⋃ n, sk X n := by
      unfold sk
      rw [iUnion_skeletonLT_eq_complex]
      exact mem_univ _
    obtain ⟨n, hx⟩ := mem_iUnion.mp ht
    exact ⟨n, sk_mono (by omega : n ≤ k + n + 1) hx⟩
  choose d hd using hex
  let F (x : X) := (S (d x)).F x
  have he (n : ℕ) : EqOn F (S n).F (sk X (k + n + 1)) := by
    intro x hx
    rcases le_total n (d x) with h | h
    · exact compat h hx
    exact (compat h (hd x)).symm
  have hF : Continuous F := by
    rw [continuous_iff_isClosed]
    intro T ht
    rw [CWComplex.closed univ _ (subset_univ _)]
    intro n j
    exact closed_inter F j (((S n).cont.congr (he n)).comp_continuous
      (charMap j).continuous (fun v ↦ sk_mono (by omega : n + 1 ≤ k + n + 1)
        (charMap_mem j v))) ht
  let V := live F
  have hv : IsOpen V := opened hF
  have hcv : c ∈ V := by
    rw [show V = live F from rfl, live_iff, he 0 hcs.1]
    exact live_iff.mp hcs.2
  have inside (x : V) : x.val ∈ U := (S (d x)).inside _ (hd x) x.property
  have stay (x : V) (t : I) : path c (F x) t ∈ V := by
    have h := (S (d x)).stays _ (hd x) x.property t
    exact live_iff.mpr fun heq ↦ live_iff.mp h.2 ((he (d x) h.1).symm.trans heq)
  refine ⟨V, hv.mem_nhds hcv, hv, fun x hx ↦ inside ⟨x, hx⟩,
    (contractible_iff_id_nullhomotopic V).mpr ⟨⟨c, hcv⟩, ⟨?_⟩⟩⟩
  have hpath : Continuous (fun x : V ↦ path c (F x)) :=
    (trace_cont c hF.continuousOn (S := V) subset_rfl).domRestrict
  exact {
    toFun := fun p ↦ ⟨_, stay p.2 p.1⟩
    continuous_toFun := ((hpath.comp continuous_snd).eval continuous_fst).subtype_mk _
    map_zero_left := fun x ↦ Subtype.ext ((S (d x)).start _ (hd x) x.property 0
      (S (d x)).pos.le)
    map_one_left := fun x ↦ Subtype.ext ((S (d x)).stop _ (hd x) x.property) }

end Limit

/-- Every CW complex has a neighbourhood basis of contractible open sets. -/
theorem localContractible [h : CWComplexSpace X] : LocalHomotopy.LocalContractible X := by
  have := h.t2
  obtain ⟨cw⟩ := h.cw
  intro x U hu
  obtain ⟨V, hv, ho, hs, hc⟩ := neighbourhood isOpen_interior
    (mem_interior_iff_mem_nhds.mpr hu)
  exact ⟨V, hv, ho, hs.trans interior_subset, hc⟩

end TopologyByExample.CWComplexes.Local

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.PiChains
section _Consolidated_005

/-!
# Chains of open sets and Noetherian spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Cardinal Topology Filter TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

namespace HereditarilyConnectedSpace

variable [HereditarilyConnectedSpace X]

private structure Neighbourhood (x : X) where
  val : Set X
  property : IsOpen val ∧ x ∈ val

/-- Keep the first neighbourhood in an auxiliary well-order below each given neighbourhood. -/
theorem wellBased : RadialMore.WellBased X where
  out x := by
    let B := Neighbourhood x
    obtain ⟨o, hw⟩ := exists_wellFoundedLT B
    let := o
    let := hw
    let R := {U : B | ∀ V : B, V < U → U.val ⊆ V.val}
    have aux (U : B) : ∃ V : R, V.val.val ⊆ U.val := by
      obtain ⟨V, hv, hm⟩ := wellFounded_lt.has_min {V : B | V.val ⊆ U.val} ⟨U, fun _ h ↦ h⟩
      refine ⟨⟨V, fun W hw ↦ ?_⟩, hv⟩
      exact (isChain_isOpen.total V.property.1 W.property.1).resolve_right
        fun h ↦ hm W (h.trans hv) hw
    have : Nonempty R := (aux ⟨Set.univ, isOpen_univ, mem_univ _⟩).nonempty
    apply RadialMore.based (B := fun V : R ↦ V.val.val)
    refine ⟨hasBasis_iff.mpr fun W ↦ ⟨fun hw ↦ ?_, ?_⟩, ?_⟩
    · obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hw
      obtain ⟨V, hv⟩ := aux ⟨U, ho, hx⟩
      exact ⟨V, trivial, hv.trans hu⟩
    · rintro ⟨V, _, hv⟩
      exact mem_of_superset (V.val.property.1.mem_nhds V.val.property.2) hv
    · intro V W h
      rcases h.eq_or_lt with rfl | h
      · exact subset_rfl
      exact W.property V.val h

private theorem bound (κ : Cardinal.{u}) (hk : ℵ₀ ≤ κ) (hX : κ ≤ #X)
    (h : ∀ x : X, ∃ U ∈ 𝓝 x, #U < κ) : #X ≤ κ := by
  obtain ⟨A, ha⟩ := le_mk_iff_exists_set.mp hX
  choose U hu hc using h
  let V (x : X) := interior (U x)
  have hx (x : X) : x ∈ V x := mem_interior_iff_mem_nhds.mpr (hu x)
  have hv (x : X) : #(V x) < κ := (mk_le_mk_of_subset interior_subset).trans_lt (hc x)
  have he : (⋃ y : A, V y) = Set.univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have hne : ¬ A ⊆ V x := fun hs ↦ (hv x).not_ge (ha.ge.trans (mk_le_mk_of_subset hs))
    obtain ⟨y, hy, hyn⟩ := not_subset.mp hne
    have hs : V x ⊆ V y := (isChain_isOpen.total isOpen_interior isOpen_interior).resolve_right
      fun h ↦ hyn (h (hx y))
    exact mem_iUnion.mpr ⟨⟨y, hy⟩, hs (hx x)⟩
  have hle := (mk_iUnion_le (fun y : A ↦ V y)).trans
    (mul_le_mul' ha.le (ciSup_le' fun y ↦ (hv y).le))
  simpa only [he, mk_univ, mul_eq_self hk] using hle

/-- A chain of finite neighbourhoods covers at most countably many points. -/
theorem countable_of_locallyFinite [LocallyFiniteSpace X] : Countable X := by
  cases finite_or_infinite X with
  | inl h => infer_instance
  | inr h =>
    refine mk_le_aleph0_iff.mp (bound ℵ₀ le_rfl (aleph0_le_mk X) fun x ↦ ?_)
    obtain ⟨U, hu, hf⟩ := LocallyFiniteSpace.out x
    exact ⟨U, hu, mk_lt_aleph0_iff.mpr hf⟩

/-- An uncountable union of a chain of countable sets has size ℵ₁. -/
theorem alephOne_of_locallyCountable [LocallyCountableSpace X] (h : ¬ Countable X) :
    #X = ℵ₁ := by
  have hc : ℵ₁ ≤ #X := aleph_one_le_iff.mpr (not_le.mp (mt mk_le_aleph0_iff.mp h))
  refine le_antisymm (bound ℵ₁ (aleph_one_le_iff.mp le_rfl).le hc fun x ↦ ?_) hc
  obtain ⟨U, hu, hs⟩ := LocallyCountableSpace.out x
  exact ⟨U, hu, hs.le_aleph0.trans_lt (aleph_one_le_iff.mp le_rfl)⟩

omit [HereditarilyConnectedSpace X] in
private theorem smaller {W : Set X} (ho : IsOpen W) (hn : ¬IsCompact W) {x : X} (hx : x ∈ W) :
    ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ V ⊂ W := by
  by_contra he
  apply hn
  refine isCompact_of_finite_subcover fun U hu hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc hx)
  refine ⟨{i}, ?_⟩
  have hs : W ⊆ U i := fun y hy ↦ by
    by_contra h
    exact he ⟨W ∩ U i, ho.inter (hu i), ⟨hx, hi⟩, inter_subset_left, fun hh ↦ h (hh hy).2⟩
  simpa using hs

private theorem many_points [SoberSpace X] (V : ℚ → Set X) (hv : StrictMono V)
    (ho : ∀ q, IsOpen (V q)) : 𝔠 ≤ #X := by
  let W (r : ℝ) := ⋃ q : ℚ, ⋃ (_ : (q : ℝ) < r), V q
  have hle (r : ℝ) (q : ℚ) (h : r < q) : W r ⊆ V q := by
    refine iUnion₂_subset fun p hp ↦ (hv ?_).le
    exact_mod_cast (show (p : ℝ) < q from hp.trans h)
  have hw : StrictMono W := by
    intro r s hrs
    obtain ⟨p, hr, hp⟩ := exists_rat_btwn hrs
    obtain ⟨q, hq, hs⟩ := exists_rat_btwn hp
    have hpq : p < q := by exact_mod_cast hq
    exact lt_of_le_of_lt (hle r p hr) ((hv hpq).trans_le
      (show V q ⊆ W s from fun _ h ↦ mem_iUnion₂.mpr ⟨q, hs, h⟩))
  have hir (r : ℝ) : IsIrreducible (W r)ᶜ := by
    constructor
    · obtain ⟨x, -, hx⟩ := not_subset.mp (hw (lt_add_one r)).not_ge
      exact ⟨x, hx⟩
    · rintro A B ha hb ⟨a, har, ha'⟩ ⟨b, hbr, hb'⟩
      rcases isChain_isOpen.total ha hb with h | h
      · exact ⟨a, har, ha', h ha'⟩
      · exact ⟨b, hbr, h hb', hb'⟩
  have hc (r : ℝ) : IsClosed (W r)ᶜ :=
    (isOpen_iUnion fun q ↦ isOpen_iUnion fun _ ↦ ho q).isClosed_compl
  have hinj : Function.Injective (fun r ↦ (hir r).genericPoint) := by
    intro r s h
    apply hw.injective
    apply compl_injective
    rw [← (hir r).closure_genericPoint (hc r), ← (hir s).closure_genericPoint (hc s)]
    rw [show (hir r).genericPoint = (hir s).genericPoint from h]
  have h : Nonempty (ℝ ↪ X) := ⟨⟨_, hinj⟩⟩
  rwa [← lift_mk_le', mk_real, lift_continuum, lift_uzero] at h

/-- A missing compact open neighbourhood would give a dense interval of open sets,
and sobriety would realise its real cuts by distinct points. -/
theorem spectral_of_small [CompactSpace X] [SoberSpace X] (hc : #X < 𝔠) : SpectralSpace X := by
  classical
  have : QuasiSeparatedSpace X := by
    constructor
    intro A B ha hca hb hcb
    rcases isChain_isOpen.total ha hb with h | h
    · rwa [inter_eq_left.mpr h]
    · rwa [inter_eq_right.mpr h]
  have : PrespectralSpace X := by
    refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hx hu ↦ ?_⟩
    by_contra hn
    let P := {V : Set X | IsOpen V ∧ x ∈ V ∧ V ⊆ U}
    have hnc (V : P) : ¬ IsCompact V.val := fun hk ↦
      hn ⟨V.val, ⟨V.property.1, hk⟩, V.property.2⟩
    have hchain : IsChain (· < ·) P := by
      intro A hA B hB hne
      exact (isChain_isOpen.total hA.1 hB.1).imp (fun h ↦ lt_of_le_of_ne h hne)
        fun h ↦ lt_of_le_of_ne h hne.symm
    let := hchain.linearOrder
    have : Nontrivial P := by
      let top : P := ⟨U, hu, hx, subset_rfl⟩
      obtain ⟨V, ho, hv, hs⟩ := smaller hu (hnc top) hx
      exact ⟨top, ⟨V, ho, hv, hs.1⟩, fun e ↦ hs.2 (congrArg Subtype.val e).subset⟩
    have : DenselyOrdered P := by
      constructor
      intro A B hab
      obtain ⟨y, hy, hya⟩ := not_subset.mp (show ¬ B.val ⊆ A.val from hab.not_ge)
      obtain ⟨V, ho, hv, hs⟩ := smaller B.property.1 (hnc B) hy
      have ha : A.val ⊆ V := (isChain_isOpen.total A.property.1 ho).resolve_right fun h ↦ hya (h hv)
      exact ⟨⟨V, ho, ha A.property.2.1, hs.1.trans B.property.2.2⟩,
        ⟨ha, fun h ↦ hya (h hv)⟩, hs⟩
    obtain ⟨f⟩ := Order.embedding_from_countable_to_dense (α := ℚ) (β := P)
    exact hc.not_ge (many_points (fun q ↦ (f q).val) (fun _ _ h ↦ f.strictMono h)
      (fun q ↦ (f q).property.1))
  exact {}

end HereditarilyConnectedSpace

/-- Minimise the closure of a point specializing to its image. -/
theorem fixedPoint_of_noetherian_generic [NoetherianSpace X] [HasGenericPoint X] [T0Space X] :
    FixedPointProperty X where
  out f hf := by
    have : WellFoundedLT (Closeds X) :=
      ((noetherianSpace_tfae X).out 1 2).mp ‹NoetherianSpace X›
    obtain ⟨p, hp⟩ := HasGenericPoint.out (X := X)
    let C (x : X) : Closeds X := ⟨closure {x}, isClosed_closure⟩
    obtain ⟨_, ⟨x, hx, rfl⟩, hm⟩ := wellFounded_lt.has_min
      (C '' {x | x ⤳ f x}) ⟨C p, p, hp _, rfl⟩
    change x ⤳ f x at hx
    have hs : C (f x) ≤ C x :=
      closure_minimal (singleton_subset_iff.mpr (specializes_iff_mem_closure.mp hx))
        isClosed_closure
    have ht := hm (C (f x)) ⟨f x, hx.map hf, rfl⟩
    have hy : f x ⤳ x := specializes_iff_mem_closure.mpr
      (show x ∈ (C (f x) : Set X) from (hs.eq_or_lt.resolve_right ht).ge
        (show x ∈ (C x : Set X) from subset_closure rfl))
    exact ⟨x, (hy.antisymm hx).eq⟩

/-- Every open set in a Noetherian space is a finite union of k-network members. -/
theorem secondCountable_of_noetherian_network [NoetherianSpace X] [CountableKNetwork X] :
    SecondCountableTopology X := by
  obtain ⟨N, hc, hn⟩ := CountableKNetwork.out (X := X)
  have hb : IsTopologicalBasis {U : Set X | IsOpen U} :=
    isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h) fun _ U hx ho ↦ ⟨U, ho, hx, subset_rfl⟩
  refine hb.secondCountableTopology (((countable_ofPred_finite_subset hc).image sUnion).mono ?_)
  intro U hu
  obtain ⟨F, hf, hfin, he, he'⟩ := hn U (NoetherianSpace.isCompact U) U hu subset_rfl
  exact ⟨F, ⟨hfin, hf⟩, Subset.antisymm he' he⟩

/-- Each point has an indiscrete open neighbourhood. -/
theorem partition_of_local_countable_pseudo [LocallyCountableSpace X]
    [LocallyPseudoMetrizableSpace X] [LocallyConnectedSpace X] : PartitionTopologySpace X where
  closed U ho := by
    refine isClosed_of_closure_subset fun x hx ↦ ?_
    obtain ⟨A, ha, hc⟩ := LocallyCountableSpace.out x
    obtain ⟨B, hb, hB⟩ := LocallyPseudoMetrizableSpace.out x
    obtain ⟨V, hv, hvo, hxv, hvc⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp inferInstance x _ (inter_mem ha hb)
    have := (hc.mono (hv.trans inter_subset_left)).to_subtype
    have : PseudoMetrizableSpace V :=
      (IsEmbedding.inclusion (hv.trans inter_subset_right)).isInducing.pseudoMetrizableSpace
    have := isPreconnected_iff_preconnectedSpace.mp hvc.isPreconnected
    have := stronglyConnectedSpace_of_preconnectedSpace_of_countable (X := V)
    have := indiscreteTopology_of_stronglyConnectedSpace_of_completelyRegularSpace (X := V)
    obtain ⟨y, hy, hyu⟩ := mem_closure_iff.mp hx V hvo hxv
    exact (Inseparable.all (⟨x, hxv⟩ : V) ⟨y, hy⟩).mem_open_iff
      (ho.preimage continuous_subtypeVal) |>.mpr hyu

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.PiCharacter
section _Consolidated_006

/-!
# Local π-bases and closed countable sets

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample

/-- A countable local π-base at a nonisolated point yields a countable nonclosed set. -/
theorem CountableSetsClosed.discreteTopology_of_countablePiCharacter
    {X : Type*} [TopologicalSpace X] [CountableSetsClosed X] [CountablePiCharacter X] :
    DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  by_contra hx
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := CountablePiCharacter.out x
  have he : ∀ V : B, ∃ y ∈ V.val, y ≠ x := by
    intro V
    by_contra! h
    obtain ⟨ho, y, hy⟩ := hb _ V.property
    have eq : V.val = {x} := Subset.antisymm
      (fun z hz ↦ mem_singleton_iff.mpr (h z hz)) (singleton_subset_iff.mpr (h y hy ▸ hy))
    exact hx (eq ▸ ho)
  choose f hf hn using he
  have := hc.to_subtype
  have ho := (CountableSetsClosed.out _ (countable_range f)).isOpen_compl
  obtain ⟨V, hV, hs⟩ := hr _ ho (fun ⟨i, hi⟩ ↦ hn i hi)
  exact hs (hf ⟨V, hV⟩) (mem_range_self _)

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.PiCharts
section _Consolidated_007

/-!
# Euclidean charts with boundary

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LocalModels

variable {X M N : Type*} [TopologicalSpace X] [TopologicalSpace M] [TopologicalSpace N]

private theorem change_open {x : X} (hx : At x M) {f : M → N} (hf : IsOpenEmbedding f) :
    At x N := by
  obtain ⟨e, he⟩ := hx
  have : Nonempty M := ⟨e x⟩
  exact ⟨e.trans (hf.toOpenPartialHomeomorph f), by simp [he]⟩

private theorem ray_embedding : ∃ f : ℝ → Ici (0 : ℝ), IsOpenEmbedding f := by
  have hi := IsOpenEmbedding.inclusion (Ioi_subset_Ici_self (a := (0 : ℝ)))
    (isOpen_Ioi.preimage continuous_subtypeVal)
  exact ⟨_, hi.comp Real.expOrderIso.toHomeomorph.isOpenEmbedding⟩

/-- A real chart is a chart into the interior of the closed ray. -/
theorem charts_ray (h : Charts X ℝ) : Charts X (Ici (0 : ℝ)) := by
  obtain ⟨_, hf⟩ := ray_embedding
  exact ⟨fun x ↦ change_open (h.out x) hf⟩

private theorem boundary_at {x : X} {n : ℕ} (hx : ModelAt false x n) : ModelAt true x n := by
  cases n with
  | zero => exact hx
  | succ k =>
    obtain ⟨_, hf⟩ := ray_embedding
    change At x (Fin (k + 1) → ℝ) at hx
    change At x ((Fin k → ℝ) × Ici (0 : ℝ))
    exact change_open (hx.change (Fin.appendHomeomorph k 1).symm)
      (IsOpenEmbedding.id.prodMap (hf.comp (Homeomorph.funUnique (Fin 1) ℝ).isOpenEmbedding))

/-- Allowing boundary preserves each chart dimension. -/
theorem Fixed.withBoundary (h : Fixed false X) : Fixed true X := by
  obtain ⟨n, hn⟩ := h.out
  exact ⟨n, fun x ↦ boundary_at (hn x)⟩

/-- The conversion to half-space charts works point by point. -/
theorem Variable.withBoundary (h : Variable false X) : Variable true X := by
  constructor
  intro x
  obtain ⟨n, hn⟩ := h.out x
  exact ⟨n, boundary_at hn⟩

/-- A manifold can be regarded as a manifold with boundary. -/
theorem Manifold.withBoundary (h : Manifold false X) : Manifold true X :=
  ⟨h.1.withBoundary, h.2⟩

/-- A discrete space admits charts of dimension zero. -/
theorem fixed_zero [DiscreteTopology X] : Fixed false X := by
  refine ⟨0, fun x ↦ ?_⟩
  let y : ({x} : Set X) := ⟨x, rfl⟩
  have h : At y (Fin 0 → ℝ) := (self y).change (Homeomorph.homeomorphOfUnique _ _)
  exact h.push (isOpen_discrete _).isOpenEmbedding_subtypeVal

/-- The empty space has real charts vacuously. -/
theorem empty_charts [IsEmpty X] : Charts X ℝ := ⟨fun x ↦ isEmptyElim x⟩

private theorem ray_not_isolated (z : Ici (0 : ℝ)) : ¬IsOpen ({z} : Set (Ici (0 : ℝ))) := by
  have : PreconnectedSpace (Ici (0 : ℝ)) := isPreconnected_iff_preconnectedSpace.mp
    isPreconnected_Ici
  intro hz
  have he := (show IsClopen ({z} : Set (Ici (0 : ℝ))) from
    ⟨isClosed_singleton, hz⟩).eq_univ (singleton_nonempty _)
  obtain ⟨w, hw⟩ := exists_ne z
  exact hw (mem_singleton_iff.mp (he ▸ mem_univ w : w ∈ ({z} : Set (Ici (0 : ℝ)))))

private theorem image_isolated {x : X} (hx : IsOpen ({x} : Set X)) (h : At x M) :
    ∃ y : M, IsOpen ({y} : Set M) := by
  obtain ⟨e, he⟩ := h
  exact ⟨e x, by simpa using e.isOpen_image_of_subset_source hx (singleton_subset_iff.mpr he)⟩

/-- Even the endpoint of a half-line is not isolated. -/
theorem charts_no_isolated (h : Charts X (Ici (0 : ℝ))) : ¬HasIsolatedPoint X := by
  rintro ⟨x, hx⟩
  obtain ⟨y, hy⟩ := image_isolated hx (h.out x)
  exact ray_not_isolated y hy

/-- An isolated point forces the common chart dimension to be zero. -/
theorem Fixed.discrete_of_isolated (h : Fixed true X) [HasIsolatedPoint X] :
    DiscreteTopology X := by
  obtain ⟨n, hn⟩ := h.out
  cases n with
  | zero =>
    apply discreteTopology_iff_isOpen_singleton.mpr
    intro x
    obtain ⟨e, he⟩ := (show At x (Fin 0 → ℝ) from hn x)
    have eq : e.source = {x} := Set.Subset.antisymm
      (fun y hy ↦ e.injOn hy he (Subsingleton.elim _ _)) (singleton_subset_iff.mpr he)
    exact eq ▸ e.open_source
  | succ k =>
    obtain ⟨x, hx⟩ := HasIsolatedPoint.exists_isOpen_singleton (X := X)
    obtain ⟨y, hy⟩ := image_isolated hx (show At x ((Fin k → ℝ) × Ici (0 : ℝ)) from hn x)
    exact (ray_not_isolated y.2 (by simpa using isOpenMap_snd _ hy)).elim

private theorem exists_interior_chart {x : X} {n : ℕ} (h : ModelAt true x n) :
    ∃ y : X, At y (Fin n → ℝ) := by
  cases n with
  | zero => exact ⟨x, h⟩
  | succ k =>
    obtain ⟨e, he⟩ := (show At x ((Fin k → ℝ) × Ici (0 : ℝ)) from h)
    obtain ⟨y, hy, hp⟩ : ∃ y ∈ e.target, 0 < y.2.val := by
      by_contra! hn
      let z : Ici (0 : ℝ) := ⟨0, le_rfl⟩
      have hz (y) (hy : y ∈ e.target) : Prod.snd y = z :=
        Subtype.ext (le_antisymm (hn y hy) y.2.property)
      have heq : Prod.snd '' e.target = {z} :=
        Set.Subset.antisymm (image_subset_iff.mpr hz)
          (singleton_subset_iff.mpr ⟨_, e.map_source he, hz _ (e.map_source he)⟩)
      exact ray_not_isolated z (heq ▸ isOpenMap_snd _ e.open_target)
    let a : Ioi (0 : ℝ) := ⟨y.2.val, hp⟩
    have hi := IsOpenEmbedding.inclusion (Ioi_subset_Ici_self (a := (0 : ℝ)))
      (isOpen_Ioi.preimage continuous_subtypeVal)
    have hr : At y.2 (Fin 1 → ℝ) := ((self a).change
      (Real.expOrderIso.toHomeomorph.symm.trans (Homeomorph.funUnique (Fin 1) ℝ).symm)).push hi
    obtain ⟨g, hg⟩ := ((self y.1).prod hr).change (Fin.appendHomeomorph k 1)
    refine ⟨e.symm y, e.trans g, ?_⟩
    rw [OpenPartialHomeomorph.trans_source]
    exact ⟨e.map_target hy, by simpa only [mem_preimage, e.right_inv hy] using hg⟩

/-- Transport a chart at an interior point to every point using homogeneity. -/
theorem Variable.fixed_of_homogeneous (h : Variable true X) [HomogeneousSpace X] :
    Fixed false X := by
  cases isEmpty_or_nonempty X with
  | inl he => exact ⟨0, fun x ↦ isEmptyElim x⟩
  | inr he =>
    obtain ⟨x⟩ := he
    obtain ⟨n, hn⟩ := h.out x
    obtain ⟨z, hz⟩ := exists_interior_chart hn
    refine ⟨n, fun y ↦ ?_⟩
    obtain ⟨e, rfl⟩ := HomogeneousSpace.out z y
    exact hz.map e

private theorem chart_base [SecondCountableTopology M] {x : X} (h : At x M) :
    ∃ U : Set X, x ∈ U ∧ IsOpen U ∧ SecondCountableTopology U := by
  obtain ⟨e, he⟩ := h
  exact ⟨_, he, e.open_source, e.toHomeomorphSourceTarget.secondCountableTopology⟩

/-- Countably many chart domains suffice in a Lindelöf space. -/
theorem Variable.second_countable (h : Variable true X) [LindelofSpace X] :
    SecondCountableTopology X := by
  have step (x : X) : ∃ U : Set X, x ∈ U ∧ IsOpen U ∧ SecondCountableTopology U := by
    obtain ⟨n, hn⟩ := h.out x
    cases n <;> simp only [ModelAt, ↓reduceIte] at hn <;> exact chart_base hn
  choose U hx ho hb using step
  obtain ⟨s, hs, hc⟩ := isLindelof_iff_countable_subcover.mp isLindelof_univ U ho
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hx x⟩)
  have := hs.to_subtype
  have : ∀ i : s, SecondCountableTopology (U i) := fun i ↦ hb i
  apply secondCountableTopology_of_countable_cover (U := fun i : s ↦ U i) (fun i ↦ ho i)
  simpa only [iUnion_subtype] using eq_univ_of_univ_subset hc

private theorem compact_at [LocallyCompactSpace M] {x : X} (h : At x M)
    {U : Set X} (hu : U ∈ 𝓝 x) : ∃ K ∈ 𝓝 x, K ⊆ U ∧ IsCompact K := by
  obtain ⟨e, he⟩ := h
  have hm := e.image_mem_nhds he (Filter.inter_mem hu (e.open_source.mem_nhds he))
  obtain ⟨K, hk, hs, hc⟩ := local_compact_nhds hm
  have ht : K ⊆ e.target := fun _ hy ↦ by
    obtain ⟨z, hz, rfl⟩ := hs hy
    exact e.map_source hz.2
  refine ⟨_, ?_, ?_, hc.image_of_continuousOn (e.continuousOn_symm.mono ht)⟩
  · simpa only [e.left_inv he] using e.symm.image_mem_nhds (e.map_source he) hk
  · rintro _ ⟨y, hy, rfl⟩
    obtain ⟨z, hz, rfl⟩ := hs hy
    rw [e.left_inv hz.2]
    exact hz.1

/-- Compact neighbourhoods in the models give compact neighbourhood bases in the space. -/
theorem Variable.locally_compact (h : Variable true X) : LocallyCompactSpace X := by
  have : LocallyCompactSpace (Ici (0 : ℝ)) := isClosed_Ici.locallyCompactSpace
  constructor
  intro x U hu
  obtain ⟨n, hn⟩ := h.out x
  cases n <;> simp only [ModelAt, ↓reduceIte] at hn <;> exact compact_at hn hu

end TopologyByExample.LocalModels

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.PiCharts4
section _Consolidated_008

/-!
# Dimension, cut points and homogeneity of locally Euclidean spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.LocalModels

open Metric Filter

private abbrev Sphere (n : ℕ) := Metric.sphere (0 : Fin (n + 1) → ℝ) 1
private abbrev Punctured (n : ℕ) :=
  {v : Metric.ball (0 : Fin (n + 1) → ℝ) 1 // v.val ≠ 0}

private theorem dimRetract {m n : ℕ} (hm : 1 ≤ m) (hn : 1 ≤ n)
    (f : C(Sphere m, Punctured n)) (g : C(Punctured n, Sphere m))
    (he : g.comp f = ContinuousMap.id _) : m = n := by
  by_contra h
  have := singularHomology_euclSphere_subsingleton ℤ n hn m (by omega) h
  let d := (homotopyEquivSingularHomologyEquiv ℤ
    (CWComplexes.puncturedBallHomotopyEquivSphere n) m).trans
      (Homeomorph.singularHomologyEquiv ℤ (CWComplexes.piSphereHomeomorphEuclSphere n) m)
  have : Subsingleton (SingularHomology ℤ (Punctured n) m) := d.toEquiv.subsingleton
  have hs : Subsingleton (SingularHomology ℤ (Sphere m) m) := by
    constructor
    intro x y
    have hfg := congrArg (fun z ↦ singularHomologyMap ℤ g m z)
      (Subsingleton.elim (singularHomologyMap ℤ f m x) (singularHomologyMap ℤ f m y))
    have eq := singularHomologyMap_comp ℤ g f m
    rw [he, singularHomologyMap_id] at eq
    have heq (z : SingularHomology ℤ (Sphere m) m) :
        singularHomologyMap ℤ g m (singularHomologyMap ℤ f m z) = z :=
      congrArg (fun w ↦ w z) eq.symm
    rwa [heq, heq] at hfg
  let e := (Homeomorph.singularHomologyEquiv ℤ (CWComplexes.piSphereHomeomorphEuclSphere m) m
    ).trans (singularHomologyEuclSphereTopEquiv ℤ m hm)
  exact zero_ne_one (e.symm.injective (hs.elim (e.symm 0) (e.symm 1)))

private theorem overlap {m n : ℕ} (hm : 1 ≤ m) (hn : 1 ≤ n)
    (e : OpenPartialHomeomorph (Fin (m + 1) → ℝ) (Fin (n + 1) → ℝ))
    {x : Fin (m + 1) → ℝ} (hx : x ∈ e.source) : m = n := by
  obtain ⟨r, hr, hrt⟩ := Metric.mem_nhds_iff.mp (e.open_target.mem_nhds (e.map_source hx))
  obtain ⟨s, hs, hss⟩ := Metric.mem_nhds_iff.mp (inter_mem (e.open_source.mem_nhds hx)
    (e.continuousAt hx (ball_mem_nhds (e x) hr)))
  let a := s / 2
  have ha : 0 < a := half_pos hs
  let u (z : Sphere m) := a • z.val + x
  have hu (z : Sphere m) : u z ∈ e.source ∩ e ⁻¹' ball (e x) r := by
    apply hss
    rw [mem_ball, dist_eq_norm, show u z = _ from rfl, add_sub_cancel_right, norm_smul,
      Real.norm_of_nonneg ha.le, mem_sphere_zero_iff_norm.mp z.property, mul_one]
    exact half_lt_self hs
  let v (z : Sphere m) := r⁻¹ • (e (u z) - e x)
  have hv (z : Sphere m) : v z ∈ ball 0 1 := by
    rw [mem_ball, dist_zero_right, show v z = _ from rfl, norm_smul, norm_inv,
      Real.norm_of_nonneg hr.le, inv_mul_lt_iff₀ hr, mul_one, ← dist_eq_norm]
    exact (hu z).2
  have hv0 (z : Sphere m) : v z ≠ 0 := by
    apply smul_ne_zero (inv_ne_zero hr.ne')
    intro h
    have hz := e.injOn (hu z).1 hx (sub_eq_zero.mp h)
    have hz' : a • z.val = 0 := add_right_cancel (hz.trans (zero_add x).symm)
    exact (smul_ne_zero ha.ne' (norm_ne_zero_iff.mp
      ((mem_sphere_zero_iff_norm.mp z.property).trans_ne one_ne_zero))) hz'
  let w (y : Punctured n) := r • y.val.val + e x
  have hw (y : Punctured n) : w y ∈ e.target := by
    apply hrt
    rw [mem_ball, dist_eq_norm, show w y = _ from rfl, add_sub_cancel_right, norm_smul,
      Real.norm_of_nonneg hr.le]
    exact mul_lt_of_lt_one_right hr (mem_ball_zero_iff.mp y.val.property)
  let d (y : Punctured n) := e.symm (w y) - x
  have hd (y : Punctured n) : ‖d y‖ ≠ 0 := by
    apply norm_ne_zero_iff.mpr
    intro h
    have he : w y = e x := (e.right_inv (hw y)).symm.trans (congrArg e (sub_eq_zero.mp h))
    exact (smul_ne_zero hr.ne' y.property) (add_right_cancel (he.trans (zero_add (e x)).symm))
  have hg (y : Punctured n) : ‖d y‖⁻¹ • d y ∈ Sphere m := by
    rw [Sphere, mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (hd y)]
  let f : C(Sphere m, Punctured n) := ⟨fun z ↦ ⟨⟨v z, hv z⟩, hv0 z⟩, by
    have hc : Continuous u := by unfold u; fun_prop
    have he := e.continuousOn.comp_continuous hc (fun z ↦ (hu z).1)
    have hv' : Continuous v := by
      change Continuous fun z ↦ r⁻¹ • ((e ∘ u) z - e x)
      exact (continuous_const (y := r⁻¹)).smul (he.sub (continuous_const (y := e x)))
    exact (hv'.subtype_mk _).subtype_mk _⟩
  have hw' : Continuous w := by unfold w; fun_prop
  have hdc : Continuous d := (e.symm.continuousOn.comp_continuous hw' hw).sub continuous_const
  let g : C(Punctured n, Sphere m) := ⟨fun y ↦ ⟨_, hg y⟩,
    ((hdc.norm.inv₀ hd).smul hdc).subtype_mk _⟩
  apply dimRetract hm hn f g
  apply ContinuousMap.ext
  intro z
  apply Subtype.ext
  change ‖d (f z)‖⁻¹ • d (f z) = z.val
  have hwf : w (f z) = e (u z) := by
    change r • r⁻¹ • (e (u z) - e x) + e x = e (u z)
    rw [smul_inv_smul₀ hr.ne', sub_add_cancel]
  have he : d (f z) = a • z.val := by
    unfold d
    rw [hwf, e.left_inv (hu z).1]
    exact add_sub_cancel_right _ _
  rw [he, norm_smul, Real.norm_of_nonneg ha.le, mem_sphere_zero_iff_norm.mp z.property,
    mul_one, inv_smul_smul₀ ha.ne']

variable {X : Type*} [TopologicalSpace X]

private theorem euclideanUnique {m n : ℕ} {x : X}
    (hm : At x (Fin m → ℝ)) (hn : At x (Fin n → ℝ)) : m = n := by
  let base := self (0 : Fin 2 → ℝ)
  obtain ⟨f, hf⟩ := (hm.prod base).change (Fin.appendHomeomorph m 2)
  obtain ⟨g, hg⟩ := (hn.prod base).change (Fin.appendHomeomorph n 2)
  have hx : f (x, 0) ∈ (f.symm.trans g).source := by
    rw [OpenPartialHomeomorph.trans_source]
    exact ⟨f.map_source hf, by simpa only [mem_preimage, f.left_inv hf] using hg⟩
  exact Nat.succ.inj (overlap (m := m + 1) (n := n + 1) (by omega) (by omega) _ hx)

private theorem interiorMeet {m n : ℕ} {x : X}
    (hm : ModelAt true x m) (hn : ModelAt true x n) :
    ∃ y : X, ModelAt true y m ∧ At y (Fin n → ℝ) := by
  have aux : ∃ U ∈ 𝓝 x, ∀ y ∈ U, ModelAt true y m := by
    cases m with
    | zero =>
      obtain ⟨e, he⟩ := (show At x (Fin 0 → ℝ) from hm)
      exact ⟨e.source, e.open_source.mem_nhds he, fun _ h ↦ ⟨e, h⟩⟩
    | succ k =>
      obtain ⟨e, he⟩ := (show At x ((Fin k → ℝ) × Ici (0 : ℝ)) from hm)
      exact ⟨e.source, e.open_source.mem_nhds he, fun _ h ↦ ⟨e, h⟩⟩
  obtain ⟨U, hu, hs⟩ := aux
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  have h : ModelAt true (⟨x, hx⟩ : V) n := by
    cases n with
    | zero => exact At.pull ho.isOpenEmbedding_subtypeVal hn
    | succ n => exact At.pull ho.isOpenEmbedding_subtypeVal hn
  obtain ⟨y, hy⟩ := exists_interior_chart h
  exact ⟨y.val, hs _ (hv y.property), hy.push ho.isOpenEmbedding_subtypeVal⟩

private theorem halfUnique {m n : ℕ} {x : X}
    (hm : ModelAt true x m) (hn : ModelAt true x n) : m = n := by
  obtain ⟨y, hy, e, he⟩ := interiorMeet hm hn
  have h : ModelAt true (⟨y, he⟩ : e.source) m := by
    cases m with
    | zero => exact At.pull e.open_source.isOpenEmbedding_subtypeVal hy
    | succ m => exact At.pull e.open_source.isOpenEmbedding_subtypeVal hy
  obtain ⟨z, hz⟩ := exists_interior_chart h
  exact euclideanUnique (hz.push e.open_source.isOpenEmbedding_subtypeVal) ⟨e, z.property⟩

private theorem commonDimension {b : Bool} (h : Variable b X) [PreconnectedSpace X] :
    Fixed b X := by
  have localChart (n : ℕ) : IsOpen {x : X | ModelAt b x n} := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    change ModelAt b x n at hx
    cases b with
    | false =>
      obtain ⟨e, he⟩ := (show At x (Fin n → ℝ) from hx)
      exact mem_of_superset (e.open_source.mem_nhds he) fun _ h ↦ ⟨e, h⟩
    | true =>
      cases n with
      | zero =>
        obtain ⟨e, he⟩ := (show At x (Fin 0 → ℝ) from hx)
        exact mem_of_superset (e.open_source.mem_nhds he) fun _ h ↦ ⟨e, h⟩
      | succ k =>
        obtain ⟨e, he⟩ := (show At x ((Fin k → ℝ) × Ici (0 : ℝ)) from hx)
        exact mem_of_superset (e.open_source.mem_nhds he) fun _ h ↦ ⟨e, h⟩
  cases isEmpty_or_nonempty X with
  | inl he => exact ⟨0, fun x ↦ isEmptyElim x⟩
  | inr he =>
    obtain ⟨x⟩ := he
    obtain ⟨n, hn⟩ := h.out x
    let S := {y : X | ModelAt b y n}
    have hc : IsClosed S := by
      refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_)
      obtain ⟨m, hm⟩ := h.out y
      refine mem_of_superset ((localChart m).mem_nhds hm) fun z hz hz' ↦ hy ?_
      have eq : m = n := by
        cases b with
        | false => exact euclideanUnique hz hz'
        | true => exact halfUnique hz hz'
      exact show ModelAt b y n from eq ▸ hm
    have heq := IsClopen.eq_univ ⟨hc, localChart n⟩ ⟨x, hn⟩
    exact ⟨n, fun y ↦ show y ∈ S from heq.symm ▸ mem_univ _⟩

/-- Dimension is locally constant on spaces with Euclidean charts. -/
theorem fixedConnected (h : Variable false X) [PreconnectedSpace X] : Fixed false X :=
  commonDimension h

/-- Overlapping half-space charts have overlapping Euclidean interiors. -/
theorem fixedConnectedBoundary (h : Variable true X) [PreconnectedSpace X] : Fixed true X :=
  commonDimension h

private theorem punctured [PreconnectedSpace X] [T1Space X] {p : X} {W : Set X}
    (hw : IsOpen W) (hp : p ∈ W) (hc : IsPreconnected (W \ {p})) :
    IsPreconnected ({p}ᶜ : Set X) := by
  intro U V hu hv hcov hU hV
  by_contra hn
  have meets (A B : Set X) (ha : IsOpen A) (hb : IsOpen B)
      (h : ({p}ᶜ : Set X) ⊆ A ∪ B) (ha' : ({p}ᶜ ∩ A).Nonempty)
      (hd : ¬({p}ᶜ ∩ (A ∩ B)).Nonempty) : ((W \ {p}) ∩ A).Nonempty := by
    obtain ⟨z, hz⟩ := ha'
    obtain ⟨w, _, ⟨hw1, hw2⟩, hw3⟩ := isPreconnected_univ ({p}ᶜ ∩ A) (B ∪ W)
      (isClosed_singleton.isOpen_compl.inter ha) (hb.union hw) (by grind)
      ⟨z, mem_univ _, hz⟩ ⟨p, mem_univ _, .inr hp⟩
    exact ⟨w, ⟨hw3.resolve_left (fun hh ↦ hd ⟨w, hw1, hw2, hh⟩), hw1⟩, hw2⟩
  obtain ⟨x, hx, hx'⟩ := hc U V hu hv (fun _ h ↦ hcov h.2)
    (meets U V hu hv hcov hU hn)
    (meets V U hv hu (union_comm U V ▸ hcov) hV (by rwa [inter_comm V U]))
  exact hn ⟨x, hx.2, hx'⟩

/-- A cut point in a locally Euclidean space of fixed dimension forces line charts. -/
theorem cutOne (h : Fixed false X) [HasCutPoint X] : Charts X ℝ := by
  have := h.variable.local_metric_space
  have := LocallyMetrizableSpace.locally_hausdorff (X := X)
  have := LocallyHausdorffSpace.t1 (X := X)
  obtain ⟨n, hn⟩ := h.out
  by_cases h1 : n = 1
  · subst n
    exact ⟨fun x ↦ (show At x (Fin 1 → ℝ) from hn x).change (Homeomorph.funUnique (Fin 1) ℝ)⟩
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  obtain ⟨e, he⟩ := (show At p (Fin n → ℝ) from hn p)
  obtain ⟨r, hr, hs⟩ := Metric.mem_nhds_iff.mp (e.open_target.mem_nhds (e.map_source he))
  let f := OpenPartialHomeomorph.univBall (e p) r
  let g := f.trans e.symm
  have hg (x) : x ∈ g.source := by
    have hx : x ∈ f.source := by simp [f]
    refine ⟨hx, hs ?_⟩
    rw [← OpenPartialHomeomorph.univBall_target _ hr]
    exact f.map_source hx
  have h0 : g 0 = p := by
    change e.symm (f 0) = p
    rw [show f 0 = e p from OpenPartialHomeomorph.univBall_apply_zero _ _, e.left_inv he]
  have hpc : IsPreconnected ({0}ᶜ : Set (Fin n → ℝ)) := by
    by_cases hn0 : n = 0
    · subst n
      exact Set.Subsingleton.isPreconnected Set.subsingleton_of_subsingleton
    have hrank : 1 < Module.rank ℝ (Fin n → ℝ) :=
      Module.one_lt_rank_of_one_lt_finrank (by simp; omega)
    exact (isPathConnected_compl_singleton_of_one_lt_rank hrank 0).isConnected.isPreconnected
  refine (hp (punctured g.open_target (h0 ▸ g.map_source (hg 0)) ?_)).elim
  have him : g '' ({0}ᶜ : Set (Fin n → ℝ)) = g.target \ {p} := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨g.map_source (hg x), fun h ↦ hx (g.injOn (hg x) (hg 0) (h.trans h0.symm))⟩
    · rintro ⟨hy, hne⟩
      exact ⟨g.symm y, fun h ↦ hne ((g.right_inv hy).symm.trans
        ((congrArg g h).trans h0)), g.right_inv hy⟩
  rw [← him]
  exact hpc.image g (g.continuousOn.mono fun _ _ ↦ hg _)

private theorem moveInBall {n : ℕ} (p q : Fin n → ℝ) {r : ℝ} (hr : 0 < r)
    (hq : q ∈ ball p r) : ∃ f : (Fin n → ℝ) ≃ₜ (Fin n → ℝ),
      f p = q ∧ ∀ z ∉ closedBall p r, f z = z := by
  let v := r⁻¹ • (q - p)
  let d := fun z ↦ max (r - dist z p) 0
  let f := fun z ↦ z + d z • v
  have hd : LipschitzWith 1 d := by
    apply LipschitzWith.max_const
    apply LipschitzWith.of_dist_le_mul
    intro x y
    rw [Real.dist_eq, sub_sub_sub_cancel_left, abs_sub_comm, NNReal.coe_one, one_mul]
    exact abs_dist_sub_le x y p
  have hv : ‖v‖ < 1 := by
    rw [show v = _ from rfl, norm_smul, Real.norm_eq_abs, abs_inv, abs_of_pos hr,
      inv_mul_lt_iff₀ hr, mul_one, ← dist_eq_norm]
    exact hq
  let L := ContinuousLinearEquiv.refl ℝ (Fin n → ℝ)
  have hf : ApproximatesLinearOn f (L : _ →L[ℝ] _) univ ‖v‖₊ := by
    intro x _ y _
    change ‖x + d x • v - (y + d y • v) - (x - y)‖ ≤ ‖v‖ * ‖x - y‖
    rw [show x + d x • v - (y + d y • v) - (x - y) = (d x - d y) • v by
          rw [sub_smul]; abel, norm_smul, mul_comm]
    exact mul_le_mul_of_nonneg_left (by
      simpa only [dist_eq_norm, NNReal.coe_one, one_mul] using hd.dist_le_mul x y) (norm_nonneg _)
  have hc : Subsingleton (Fin n → ℝ) ∨
      ‖v‖₊ < ‖(L.symm : (Fin n → ℝ) →L[ℝ] (Fin n → ℝ))‖₊⁻¹ := by
    cases subsingleton_or_nontrivial (Fin n → ℝ) with
    | inl h => exact .inl h
    | inr h =>
      right
      change ‖v‖₊ < ‖ContinuousLinearMap.id ℝ (Fin n → ℝ)‖₊⁻¹
      rw [ContinuousLinearMap.nnNorm_id, inv_one]
      exact hv
  refine ⟨hf.toHomeomorph f hc, ?_, ?_⟩
  · change f p = q
    simp [f, d, v, max_eq_left hr.le, smul_inv_smul₀ hr.ne']
  · intro z hz
    change f z = z
    simp [f, d, max_eq_right (sub_nonpos.mpr (not_le.mp (mt mem_closedBall.mpr hz)).le)]

private theorem transfer [T2Space X] {Y : Type*} [TopologicalSpace Y]
    (e : OpenPartialHomeomorph X Y) {K : Set Y} (hk : IsCompact K) (hs : K ⊆ e.target)
    (f : Y ≃ₜ Y) (hf : ∀ y ∉ K, f y = y) :
    ∃ g : X ≃ₜ X, ∀ x ∈ e.source, g x = e.symm (f (e x)) := by
  classical
  let F := fun (a : Y ≃ₜ Y) x ↦ if x ∈ e.source then e.symm (a (e x)) else x
  have maps (a : Y ≃ₜ Y) (ha : ∀ y ∉ K, a y = y) {x} (hx : x ∈ e.source) :
      a (e x) ∈ e.target := by
    by_contra hn
    have he := a.injective (ha (a (e x)) (mt (@hs _) hn))
    exact hn (he.symm ▸ e.map_source hx)
  have cont (a : Y ≃ₜ Y) (ha : ∀ y ∉ K, a y = y) : Continuous (F a) := by
    refine continuous_iff_continuousAt.mpr fun x ↦ ?_
    by_cases hx : x ∈ e.source
    · apply ((e.symm.continuousAt (maps a ha hx)).comp (x := x) (f := a ∘ e)
        (a.continuous.continuousAt.comp (e.continuousAt hx))).congr
      filter_upwards [e.open_source.mem_nhds hx] with y hy
      simp [F, hy]
    · have hc := (hk.image_of_continuousOn (e.symm.continuousOn.mono hs)).isClosed
      have hn : x ∉ e.symm '' K := by
        rintro ⟨y, hy, rfl⟩
        exact hx (e.map_target (hs hy))
      apply continuousAt_id.congr
      filter_upwards [hc.isOpen_compl.mem_nhds hn] with y hy
      by_cases he : y ∈ e.source
      · have hm : e y ∉ K := fun h ↦ hy ⟨e y, h, e.left_inv he⟩
        simp [F, he, ha _ hm, e.left_inv he]
      · simp [F, he]
  have inv (a : Y ≃ₜ Y) (ha : ∀ y ∉ K, a y = y) : Function.LeftInverse (F a.symm) (F a) := by
    intro x
    by_cases hx : x ∈ e.source
    · have ht := maps a ha hx
      simp [F, hx, e.map_target ht, e.right_inv ht, e.left_inv hx]
    · simp [F, hx]
  have hi : ∀ y ∉ K, f.symm y = y := fun y hy ↦ f.symm_apply_eq.mpr (hf _ hy).symm
  exact ⟨⟨⟨F f, F f.symm, inv f hf, inv f.symm hi⟩, cont f hf, cont f.symm hi⟩,
    fun x hx ↦ ite_eq_left hx⟩

/-- Chart-supported homeomorphisms move every point to any sufficiently nearby point. -/
theorem homogeneous (h : Fixed false X) [PreconnectedSpace X] [T2Space X] :
    HomogeneousSpace X := by
  obtain ⟨n, hn⟩ := h.out
  suffices OpenOrbitsSpace X from HomeoGroups.openOrbits_connected_homogeneous
  refine ⟨fun x ↦ isOpen_iff_mem_nhds.mpr ?_⟩
  rintro y ⟨a, ha⟩
  obtain ⟨e, he⟩ := (show At y (Fin n → ℝ) from hn y)
  obtain ⟨r, hr, hs⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
    (e.open_target.mem_nhds (e.map_source he))
  filter_upwards [e.open_source.mem_nhds he,
    (e.continuousAt he).preimage_mem_nhds (ball_mem_nhds (e y) hr)] with z hz hz'
  obtain ⟨f, hf, hf'⟩ := moveInBall (e y) (e z) hr hz'
  obtain ⟨g, hg⟩ := transfer e (isCompact_closedBall _ _) hs f hf'
  exact ⟨a.trans g, by rw [Homeomorph.trans_apply, ha, hg y he, hf, e.left_inv hz]⟩

end TopologyByExample.LocalModels

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.PiClass4
section _Consolidated_009

/-!
# Well orders on countable compact Hausdorff spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Set Filter

namespace TopologyByExample.OrdinalTopologySpace

universe u

variable {X : Type u} [τ : TopologicalSpace X]

private theorem of_cuts [CompactSpace X] {Y : Type*} [LinearOrder Y] [WellFoundedLT Y]
    (f : X → Y) (hf : Function.Injective f)
    (ho : ∀ x, IsOpen {y | f y < f x} ∧ IsOpen {y | f x < f y}) :
    OrdinalTopologySpace X := by
  let o := LinearOrder.lift' f hf
  let : LinearOrder X := o
  let t := Preorder.topology X
  have ht : @OrderTopology X t o.toPreorder := ⟨rfl⟩
  have hc : @Continuous X X τ t id := by
    apply continuous_generateFrom_iff.mpr
    rintro _ ⟨x, rfl | rfl⟩
    · exact (ho x).2
    · exact (ho x).1
  have hh : @T2Space X t := by
    let := t
    infer_instance
  let hb := @Continuous.homeoOfEquivCompactToT2 X X τ t _ hh (Equiv.refl X) hc
  have he : τ = t := by
    have h : @Continuous X X t τ id := @Homeomorph.continuous_invFun X X τ t hb
    exact le_antisymm (continuous_id_iff_le.mp hc) (continuous_id_iff_le.mp h)
  clear ht hh hb hc
  unfold t at he
  clear t
  exact ⟨o, InvImage.wf f wellFounded_lt, ⟨he⟩⟩

private theorem rank {U : Set X} (hu : IsOpen U) (h : OrdinalTopologySpace U) :
    ∃ f : X → Ordinal.{u}, U.InjOn f ∧ ∀ x ∈ U,
      IsOpen {y ∈ U | f y < f x} ∧ IsOpen {y ∈ U | f x < f y} := by
  classical
  obtain ⟨o, hw, ht⟩ := h.out
  have : IsWellOrder U (· < ·) := { wf := hw }
  let r (x : U) := Ordinal.typein (· < ·) x
  let f (x : X) := if h : x ∈ U then r ⟨x,h⟩ else 0
  have he (x : U) : f x = r x := by simp [f, x.property]
  refine ⟨f, fun x hx y hy e ↦ ?_, fun x hx ↦ ?_⟩
  · exact congrArg Subtype.val (Ordinal.typein_injective (α := U) (· < ·)
      ((he ⟨x,hx⟩).symm.trans (e.trans (he ⟨y,hy⟩))))
  · have left : {y ∈ U | f y < f x} = Subtype.val '' Iio (⟨x,hx⟩ : U) := by
      ext y
      by_cases hy : y ∈ U
      · simp [f, r, hx, hy]
      · simp [hy]
    have right : {y ∈ U | f x < f y} = Subtype.val '' Ioi (⟨x,hx⟩ : U) := by
      ext y
      by_cases hy : y ∈ U
      · simp [f, r, hx, hy]
      · simp [hy]
    rw [left, right]
    exact ⟨hu.isOpenMap_subtypeVal _ isOpen_Iio, hu.isOpenMap_subtypeVal _ isOpen_Ioi⟩

private def good (x : X) := ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ OrdinalTopologySpace U

private theorem patch [CompactSpace X] [T2Space X] [Countable X] [ZeroDimensionalSpace X]
    {K : Set X} (hk : IsClopen K) {p : X} (_hp : p ∈ K)
    (h : ∀ x ∈ K, x ≠ p → good x) : OrdinalTopologySpace K := by
  classical
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isClosed.isCompact
  have : Nonempty X := ⟨p⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have piece (n : ℕ) : ∃ (T : Set X) (r : X → Ordinal.{u}), IsClopen T ∧ p ∉ T ∧
      (e n ∈ K → e n ≠ p → e n ∈ T) ∧ T.InjOn r ∧ ∀ x ∈ T,
      IsOpen {y ∈ T | r y < r x} ∧ IsOpen {y ∈ T | r x < r y} := by
    by_cases hn : e n ∈ K ∧ e n ≠ p
    · obtain ⟨U, hu, hx, ho⟩ := h _ hn.1 hn.2
      obtain ⟨T, ht, hxt, hs⟩ := isTopologicalBasis_isClopen.exists_subset_of_mem_open
        (show e n ∈ U \ {p} from ⟨hx, hn.2⟩) (hu.isOpen.sdiff isClosed_singleton)
      obtain ⟨r, hi, hc⟩ := rank hu.isOpen ho
      have ht' : IsClopen T := ht
      have hsub : T ⊆ U := hs.trans sdiff_subset
      refine ⟨T, r, ht', fun h ↦ (hs h).2 rfl, fun _ _ ↦ hxt, hi.mono hsub, fun x hx ↦ ?_⟩
      obtain ⟨hl, hr⟩ := hc _ (hsub hx)
      have eq (P : X → Prop) : {y ∈ T | P y} = T ∩ {y ∈ U | P y} :=
        Set.ext fun _ ↦ ⟨fun h ↦ ⟨h.1, hsub h.1, h.2⟩, fun h ↦ ⟨h.1, h.2.2⟩⟩
      rw [eq, eq]
      exact ⟨ht'.isOpen.inter hl, ht'.isOpen.inter hr⟩
    · exact ⟨∅, fun _ ↦ 0, isClopen_empty, notMem_empty _, fun h h' ↦ (hn ⟨h,h'⟩).elim,
        injOn_empty _, fun _ h ↦ h.elim⟩
  choose T r ht _hpt het hi hc using piece
  let S (n : ℕ) := T n \ ⋃ i ∈ Iio n, T i
  have hs (n : ℕ) : IsClopen (S n) :=
    (ht n).inter ((finite_Iio n).isClopen_biUnion fun i _ ↦ ht i).compl
  have unique {x : X} {i j : ℕ} (hi : x ∈ S i) (hj : x ∈ S j) : i = j :=
    le_antisymm (le_of_not_gt fun h ↦ hi.2 (mem_iUnion₂.mpr ⟨j, h, hj.1⟩))
      (le_of_not_gt fun h ↦ hj.2 (mem_iUnion₂.mpr ⟨i, h, hi.1⟩))
  have cover (x : X) (hx : x ∈ K) (hxp : x ≠ p) : ∃ n, x ∈ S n := by
    have hex : ∃ n, x ∈ T n := by
      obtain ⟨n, rfl⟩ := he x
      exact ⟨n, het n hx hxp⟩
    refine ⟨Nat.find hex, Nat.find_spec hex, ?_⟩
    intro h
    obtain ⟨k, hk, h'⟩ := mem_iUnion₂.mp h
    exact Nat.find_min hex hk h'
  let key (x : X) : WithTop ℕ ×ₗ Ordinal.{u} :=
    if h : ∃ i, x ∈ S i then toLex (↑h.choose, r h.choose x) else toLex (⊤, 0)
  have val {x : X} {i : ℕ} (hx : x ∈ S i) : key x = toLex (↑i, r i x) := by
    have hex : ∃ n, x ∈ S n := ⟨i, hx⟩
    simp only [key, dite_eq_left hex, unique hex.choose_spec hx]
  have top {x : X} (hx : ¬∃ n, x ∈ S n) : key x = toLex (⊤,0) := by simp [key, hx]
  apply of_cuts (fun x : K ↦ key x.val)
  · intro x y hxy
    change key x.val = key y.val at hxy
    apply Subtype.ext
    by_cases hx : ∃ i, x.val ∈ S i
    · obtain ⟨i, hi'⟩ := hx
      rw [val hi'] at hxy
      by_cases hy : ∃ j, y.val ∈ S j
      · obtain ⟨j, hj⟩ := hy
        rw [val hj] at hxy
        simp only [EmbeddingLike.apply_eq_iff_eq, Prod.mk.injEq, Nat.cast_inj] at hxy
        obtain ⟨rfl, e⟩ := hxy
        exact hi _ hi'.1 hj.1 e
      rw [top hy] at hxy
      simp at hxy
    have hx' := not_not.mp (mt (cover _ x.property) hx)
    refine hx'.trans (not_not.mp (mt (cover _ y.property) ?_)).symm
    rintro ⟨i, hi⟩
    rw [top hx, val hi] at hxy
    simp at hxy
  · intro x
    suffices IsOpen {y | key y < key x.val} ∧ IsOpen {y | key x.val < key y} from
      ⟨this.1.preimage continuous_subtypeVal, this.2.preimage continuous_subtypeVal⟩
    by_cases hx : ∃ i, x.val ∈ S i
    · obtain ⟨i, hxi⟩ := hx
      obtain ⟨hl, hr⟩ := hc _ _ hxi.1
      have left : {y | key y < key x.val} =
          (⋃ j ∈ Iio i, S j) ∪ (S i ∩ {y ∈ T i | r i y < r i x.val}) := by
        ext y
        rw [mem_ofPred, val hxi, mem_union, mem_iUnion₂]
        by_cases hy : ∃ j, y ∈ S j
        · obtain ⟨j, hy⟩ := hy
          rw [val hy, Prod.Lex.toLex_lt_toLex]
          refine (or_congr WithTop.coe_lt_coe (and_congr WithTop.coe_eq_coe Iff.rfl)).trans ?_
          simp only [mem_Iio, mem_inter_iff, mem_ofPred]
          constructor
          · rintro (hj | ⟨rfl, he⟩)
            · exact Or.inl ⟨j, hj, hy⟩
            · exact Or.inr ⟨hy, hy.1, he⟩
          · rintro (⟨k, hk, hyk⟩ | ⟨hi, -, hh⟩)
            · exact Or.inl (unique hyk hy ▸ hk)
            · obtain rfl := unique hi hy
              exact Or.inr ⟨rfl, hh⟩
        · rw [top hy]
          simp [Prod.Lex.toLex_lt_toLex, show ∀ j, y ∉ S j from not_exists.mp hy]
      have right : {y | key x.val < key y} =
          (⋃ j ∈ Iic i, S j)ᶜ ∪ (S i ∩ {y ∈ T i | r i x.val < r i y}) := by
        ext y
        rw [mem_ofPred, val hxi, mem_union, mem_compl_iff, mem_iUnion₂]
        by_cases hy : ∃ j, y ∈ S j
        · obtain ⟨j, hy⟩ := hy
          rw [val hy, Prod.Lex.toLex_lt_toLex]
          refine (or_congr WithTop.coe_lt_coe (and_congr WithTop.coe_eq_coe Iff.rfl)).trans ?_
          simp only [mem_Iic, mem_inter_iff, mem_ofPred]
          constructor
          · rintro (hj | ⟨rfl, he⟩)
            · refine Or.inl ?_
              rintro ⟨k, hk, hyk⟩
              exact hj.not_ge (unique hyk hy ▸ hk)
            · exact Or.inr ⟨hy, hy.1, he⟩
          · rintro (h | ⟨hi, -, hh⟩)
            · exact Or.inl (lt_of_not_ge fun h' ↦ h ⟨j,h',hy⟩)
            · obtain rfl := unique hi hy
              exact Or.inr ⟨rfl, hh⟩
        · rw [top hy]
          simp [Prod.Lex.toLex_lt_toLex, show ∀ j, y ∉ S j from not_exists.mp hy]
      rw [left, right]
      exact ⟨(isOpen_biUnion fun j _ ↦ (hs j).isOpen).union ((hs i).isOpen.inter hl),
        ((finite_Iic i).isClosed_biUnion fun j _ ↦ (hs j).isClosed).isOpen_compl.union
          ((hs i).isOpen.inter hr)⟩
    · have left : {y | key y < key x.val} = ⋃ i, S i := by
        ext y
        rw [mem_ofPred, top hx, mem_iUnion]
        by_cases hy : ∃ j, y ∈ S j
        · obtain ⟨j, hj⟩ := hy
          rw [val hj]
          exact iff_of_true (Prod.Lex.toLex_lt_toLex.mpr (Or.inl (WithTop.coe_lt_top _)))
            ⟨j, hj⟩
        · simp [top hy, hy]
      have right : {y | key x.val < key y} = ∅ := by
        apply eq_empty_of_forall_notMem
        intro y
        rw [mem_ofPred, top hx]
        by_cases hy : ∃ j, y ∈ S j
        · obtain ⟨j, hj⟩ := hy
          simp [val hj, Prod.Lex.toLex_lt_toLex]
        · simp [top hy]
      rw [left, right]
      exact ⟨isOpen_iUnion fun i ↦ (hs i).isOpen, isOpen_empty⟩

/-- Every countable compact Hausdorff space admits a compatible well order. -/
theorem countableCompact [CompactSpace X] [T2Space X] [Countable X] :
    OrdinalTopologySpace X := by
  classical
  rcases isEmpty_or_nonempty X with he | ⟨x⟩
  · exact of_cuts (fun _ ↦ (0 : ℕ)) (fun x ↦ isEmptyElim x) (fun x ↦ isEmptyElim x)
  have : ScatteredSpace X := CompactHausdorff.compact_t2_countable_scattered
  have : TotallyDisconnectedSpace X := inferInstance
  have : ZeroDimensionalSpace X := inferInstance
  have hall : ∀ y : X, good y := by
    by_contra! h
    obtain ⟨y, hy⟩ := h
    obtain ⟨p, hp, U, hu, hs⟩ :=
      ScatteredSpace.exists_isolated (s := {y | ¬good y}) ⟨y,hy⟩
    obtain ⟨K, hk, hpk, hku⟩ := isTopologicalBasis_isClopen.mem_nhds_iff.mp hu
    exact hp ⟨K, hk, hpk, patch hk hpk fun z hz hzp ↦
      Classical.byContradiction fun he ↦ hzp (hs ⟨hku hz, he⟩)⟩
  exact (Homeomorph.ordinalTopology_iff (Homeomorph.Set.univ X)).mp
    (patch isClopen_univ (mem_univ x.some) fun y _ _ ↦ hall y)

end TopologyByExample.OrdinalTopologySpace

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.PiClopens
section _Consolidated_010

/-!
# Separating fibres by clopen sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem split_fibres [StronglyZeroDimensionalSpace X] (f : C(X, ℝ)) {x y : X}
    (h : f x ≠ f y) : ∃ U : Set X, IsClopen U ∧ x ∈ U ∧ y ∈ Uᶜ := by
  have hz (a : X) : ZeroSets.IsZeroSet {z | f z = f a} :=
    ⟨fun z ↦ f z - f a, f.continuous.sub continuous_const, by ext; simp [sub_eq_zero]⟩
  obtain ⟨U, hu, hx, hy⟩ := StronglyZeroDimensionalSpace.out _ _ (hz x) (hz y)
    (disjoint_left.mpr fun _ ha hb ↦ h (Eq.trans (Eq.symm ha) hb))
  exact ⟨U, hu, hx rfl, hy rfl⟩

/-- Clopen separation of fibres gives total separation. -/
theorem totallySeparated_of_functional_strong [FunctionallyHausdorffSpace X]
    [StronglyZeroDimensionalSpace X] : TotallySeparatedSpace X := by
  apply totallySeparatedSpace_iff_exists_isClopen.mpr
  intro x y h
  obtain ⟨f, hf⟩ := functionallyHausdorffSpace_iff_real.mp inferInstance x y h
  exact split_fibres f hf

/-- All real functions are constant if clopens are trivial and separate disjoint zero sets. -/
theorem stronglyConnected_of_strong_zero [PreconnectedSpace X]
    [StronglyZeroDimensionalSpace X] : StronglyConnectedSpace X := by
  refine ⟨fun f x y ↦ ?_⟩
  by_contra h
  obtain ⟨U, hu, hx, hy⟩ := split_fibres f h
  exact hy ((hu.eq_univ ⟨x, hx⟩).symm ▸ mem_univ y)

/-- Disjoint point closures in an ultranormal space give a nontrivial clopen. -/
theorem ultraconnected_of_ultranormal [PreconnectedSpace X] [UltranormalSpace X] :
    UltraconnectedSpace X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra h
  obtain ⟨U, hu, hx, hy⟩ := UltranormalSpace.out _ _ isClosed_closure isClosed_closure
    (Set.disjoint_iff_inter_eq_empty.mpr (not_nonempty_iff_eq_empty.mp h))
  have he := hu.eq_univ ⟨x, hx (subset_closure rfl)⟩
  exact hy (subset_closure (mem_singleton y)) (he.symm ▸ mem_univ y)

/-- A missing ratio gives a clopen separator of disjoint zero sets. -/
theorem strong_zero_of_small (h : #X < 𝔠) : StronglyZeroDimensionalSpace X := by
  refine ⟨fun A B ⟨f, hf, hA⟩ ⟨g, hg, hB⟩ hd ↦ ?_⟩
  subst A B
  obtain ⟨t, ht, hm⟩ : ∃ t ∈ Ioo (0 : ℝ) 1, t ∉ range (fun x ↦ |f x| / |g x|) := by
    by_contra! hn
    choose u hu using fun t : Ioo (0 : ℝ) 1 ↦ hn t t.property
    have hi : Function.Injective u := fun a b e ↦ Subtype.ext
      ((hu a).symm.trans ((congrArg (fun x ↦ |f x| / |g x|) e).trans (hu b)))
    have hl := lift_mk_le_lift_mk_of_injective hi
    rw [mk_Ioo_real zero_lt_one, lift_continuum, lift_uzero] at hl
    exact h.not_ge hl
  have ne (x : X) : |f x| ≠ t * |g x| := by
    intro he
    by_cases hz : g x = 0
    · exact disjoint_left.mp hd (show x ∈ f ⁻¹' {0} from by simpa [hz] using he) hz
    exact hm ⟨x, (div_eq_iff (abs_ne_zero.mpr hz)).mpr he⟩
  refine ⟨{x | |f x| < t * |g x|}, ⟨?_, isOpen_lt hf.abs (continuous_const.mul hg.abs)⟩, ?_, ?_⟩
  · have he : {x | |f x| < t * |g x|} = {x | |f x| ≤ t * |g x|} := by
      ext x
      simp only [mem_ofPred_eq]
      exact ⟨le_of_lt, fun hle ↦ lt_of_le_of_ne hle (ne x)⟩
    rw [he]
    exact isClosed_le hf.abs (continuous_const.mul hg.abs)
  · intro x hx
    exact lt_of_le_of_ne (by rw [show f x = 0 from hx, abs_zero]
                             exact mul_nonneg ht.1.le (abs_nonneg _)) (ne x)
  · intro x hx
    change ¬ |f x| < t * |g x|
    rw [show g x = 0 from hx, abs_zero, mul_zero]
    exact not_lt.mpr (abs_nonneg _)

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.PiCollection
section _Consolidated_011

/-!
# Disjoint expansions of discrete sets and families

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A closed discrete pair admits disjoint open neighbourhoods. -/
theorem CollectionwiseHausdorffSpace.t2Space [CollectionwiseHausdorffSpace X] [T1Space X] :
    T2Space X where
  t2 x y hxy := by
    have hf : ({x, y} : Set X).Finite := (finite_singleton y).insert x
    obtain ⟨U, ho, hu, hd⟩ := CollectionwiseHausdorffSpace.expand _ hf.isClosed hf.isDiscrete
    let a : ↥({x, y} : Set X) := ⟨x, by simp⟩
    let b : ↥({x, y} : Set X) := ⟨y, by simp⟩
    exact ⟨U a, U b, ho a, ho b, hu a, hu b, hd (fun h : a = b ↦ hxy (congrArg Subtype.val h))⟩

/-- Countable compactness reduces disjoint expansion to finite sets. -/
theorem collectionwiseHausdorff_of_countablyCompact [CountablyCompactSpace X] [T2Space X] :
    CollectionwiseHausdorffSpace X where
  expand D hc hd := by
    have hf : D.Finite := by
      by_contra hi
      obtain ⟨x, _, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
        (subset_univ D) hi
      exact isClosed_and_isDiscrete_iff_forall_not_accPt.mp ⟨hc, hd⟩ x hx
    obtain ⟨U, ho, hp⟩ := hf.t2_separation
    exact ⟨fun i ↦ U i.val, fun i ↦ (ho i.val).2, fun i ↦ (ho i.val).1,
      fun i j hij ↦ hp i.property j.property (Subtype.val_injective.ne hij)⟩

/-- Without closed points every closed discrete subset is empty. -/
theorem collectionwiseHausdorff_of_no_closed_point (h : ¬ HasClosedPoint X) :
    CollectionwiseHausdorffSpace X where
  expand D hc hd := by
    have he (i : D) : False := h ⟨i.val,
      isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr i.property) hd hc⟩
    exact ⟨fun _ ↦ ∅, fun _ ↦ isOpen_empty, fun i ↦ (he i).elim, fun i ↦ (he i).elim⟩

private theorem expand_countable [NormalSpace X] {ι : Type*} [Countable ι]
    (F : ι → Set X) (hc : ∀ i, IsClosed (F i)) (hd : IsDiscreteFamily F) :
    ∃ U : ι → Set X, (∀ i, IsOpen (U i)) ∧ (∀ i, F i ⊆ U i) ∧
      Pairwise (fun i j ↦ Disjoint (U i) (U j)) := by
  obtain ⟨e, he⟩ := Countable.exists_injective_nat ι
  have hs (i : ι) : F i ⊆ (⋃ j ∈ ({i} : Set ι)ᶜ, F j)ᶜ := by
    intro x hx h
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
    exact disjoint_left.mp (hd.pairwiseDisjoint (show j ≠ i from hj)) hxj hx
  choose U ho hu hv using fun i ↦ normal_exists_closure_subset (hc i)
    (hd.isClosed_biUnion hc _).isOpen_compl (hs i)
  let L (i : ι) := e ⁻¹' Iio (e i)
  let V (i : ι) := U i \ ⋃ j ∈ L i, closure (U j)
  refine ⟨V, fun i ↦ (ho i).sdiff (((finite_Iio (e i)).preimage he.injOn).isClosed_biUnion
    fun _ _ ↦ isClosed_closure), ?_, ?_⟩
  · intro i x hx
    refine ⟨hu i hx, ?_⟩
    intro h
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
    exact hv j hxj (mem_iUnion₂.mpr ⟨i, (show e j < e i from hj).ne.symm ∘ congrArg e, hx⟩)
  · have aux {i j : ι} (h : e i < e j) : Disjoint (V i) (V j) :=
      disjoint_left.mpr fun _ hi hj ↦ hj.2 (mem_iUnion₂.mpr ⟨i, h, subset_closure hi.1⟩)
    intro i j hij
    exact (lt_or_gt_of_ne (he.ne hij)).elim aux fun h ↦ (aux h).symm

private theorem collectionwise_of_selectors [NormalSpace X]
    (h : ∀ D : Set X, IsDiscrete D → (T1Space X → IsClosed D) → D.Countable) :
    CollectionwiseNormalSpace X where
  expand S hc hd := by
    let I := S \ {∅}
    choose x hx using fun i : I ↦ ne_empty_iff_nonempty.mp (show i.val ≠ ∅ from i.property.2)
    let f (i : I) : S := ⟨i.val, i.property.1⟩
    have hf : Function.Injective f := fun _ _ he ↦ Subtype.ext (congrArg (fun s : S ↦ s.val) he)
    have hi : Function.Injective x := by
      intro i j he
      by_contra hn
      exact disjoint_left.mp (hd.pairwiseDisjoint (hf.ne hn)) (hx i) (he.symm ▸ hx j)
    have hd' : IsDiscreteFamily (fun i : I ↦ ({x i} : Set X)) := by
      intro y
      obtain ⟨U, ho, hy, hu⟩ := hd y
      refine ⟨U, ho, hy, ?_⟩
      rintro i j ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩
      exact hf (hu (f i) (f j) ⟨_, ha, hx i⟩ ⟨_, hb, hx j⟩)
    have hr : IsDiscrete (range x) := by
      rw [isDiscrete_iff_forall_mem_exists_isOpen]
      rintro _ ⟨i, rfl⟩
      obtain ⟨U, ho, hu, hp⟩ := hd' (x i)
      refine ⟨U, ho, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨hu, mem_range_self i⟩)⟩
      rintro _ ⟨hj, j, rfl⟩
      exact congrArg x (hp j i ⟨_, hj, rfl⟩ ⟨_, hu, rfl⟩)
    have hcl : T1Space X → IsClosed (range x) := by
      intro ht
      simpa using hd'.locallyFinite.isClosed_iUnion (fun _ ↦ isClosed_singleton)
    have := (h _ hr hcl).to_subtype
    have hI : I.Countable := countable_coe_iff.mp (Equiv.ofInjective x hi).injective.countable
    have := ((hI.insert ∅).mono (show S ⊆ insert ∅ I by
      intro s hs
      by_cases he : s = ∅
      · exact Or.inl he
      · exact Or.inr ⟨hs, he⟩)).to_subtype
    exact expand_countable (fun s : S ↦ s.val) (fun s ↦ hc _ s.property) hd

/-- Countable spread bounds the size of discrete families of nonempty sets. -/
theorem collectionwiseNormal_of_countableSpread [CountableSpread X] [NormalSpace X] :
    CollectionwiseNormalSpace X :=
  collectionwise_of_selectors fun D hd _ ↦ CountableSpread.out D hd

/-- Under the T₁ axiom a discrete family of points has closed union. -/
theorem collectionwiseNormal_of_countableExtent
    (he : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) (hn : NormalSpace X ∧ T2Space X) :
    CollectionwiseNormalSpace X := by
  have := hn.1
  have := hn.2
  exact collectionwise_of_selectors fun D hd hc ↦ countableExtent_iff.mp he D (hc inferInstance) hd

/-- Countable spread and complete normality both pass to arbitrary subspaces. -/
theorem hereditaryCollectionwiseNormal_of_countableSpread [CountableSpread X]
    [CompletelyNormalSpace X] : HereditarilyCollectionwiseNormalSpace X where
  subspace D := by
    have := countableSpread_of_embedding (X := D) IsEmbedding.subtypeVal
    exact collectionwiseNormal_of_countableSpread

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.PiCollectionMore
section _Consolidated_012

/-!
# Collectionwise separation in subspaces and in Alexandrov spaces

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Paracompact R₁ spaces have open point-star refinements. -/
theorem fullyT4_of_r1_paracompact [R1Space X] [ParacompactSpace X] : FullyT4Space X :=
  fullyT4Space_of_normalSpace_of_paracompactSpace

/-- The R₁ separation property is hereditary. -/
theorem hereditaryCollectionwise_of_r1_hereditaryParacompact [R1Space X]
    [HereditarilyParacompactSpace X] : HereditarilyCollectionwiseNormalSpace X where
  subspace S := by
    have := HereditarilyParacompactSpace.out S
    have := fullyT4_of_r1_paracompact (X := S)
    infer_instance

/-- A discrete family in any subspace has at most one member needing enlargement. -/
theorem hereditaryCollectionwise_of_almostDiscrete [AlmostDiscreteSpace X] :
    HereditarilyCollectionwiseNormalSpace X where
  subspace D := by
    classical
    obtain ⟨p, -, hp⟩ := AlmostDiscreteSpace.exists_not_isOpen_singleton (X := X)
    constructor
    intro S hc hd
    have hex (s : S) (h : ¬ IsOpen s.val) : ∃ x ∈ s.val, x.val = p := by
      by_contra! hn
      refine h (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
      have ho : IsOpen ({x} : Set D) := by
        have he : ({x} : Set D) = Subtype.val ⁻¹' ({x.val} : Set X) := by
          ext y
          exact Subtype.ext_iff
        rw [he]
        exact (hp x.val (hn x hx)).preimage continuous_subtypeVal
      exact Filter.mem_of_superset (ho.mem_nhds rfl) (singleton_subset_iff.mpr hx)
    let W (s : S) := (⋃ t ∈ ({s} : Set S)ᶜ, t.val)ᶜ
    have hw {s t : S} (hne : s ≠ t) : Disjoint (W s) t.val :=
      disjoint_left.mpr fun _ hx hy ↦ hx (mem_iUnion₂.mpr ⟨t, hne.symm, hy⟩)
    refine ⟨fun s ↦ if IsOpen s.val then s.val else W s, ?_, ?_, ?_⟩
    · intro s
      dsimp only
      split_ifs with h
      · exact h
      · exact (hd.isClosed_biUnion (fun i ↦ hc _ i.property) _).isOpen_compl
    · intro s
      dsimp only
      split_ifs
      · exact Subset.rfl
      · intro x hx h
        obtain ⟨t, ht, hxt⟩ := mem_iUnion₂.mp h
        exact disjoint_left.mp (hd.pairwiseDisjoint (show t ≠ s from ht)) hxt hx
    · intro s t hst
      dsimp only
      split_ifs with hs ht ht
      · exact hd.pairwiseDisjoint hst
      · exact (hw hst.symm).symm
      · exact hw hst
      · obtain ⟨x, hx, he⟩ := hex s hs
        obtain ⟨y, hy, hf⟩ := hex t ht
        have hxy : x = y := Subtype.ext (he.trans hf.symm)
        exact (disjoint_left.mp (hd.pairwiseDisjoint hst) hx (hxy.symm ▸ hy)).elim

/-- Every point has a closed specialization in a locally relatively compact T₀ space. -/
theorem closed_specialization [LocallyRelativelyCompactSpace X] [T0Space X] (a : X) :
    ∃ p : X, IsClosed ({p} : Set X) ∧ a ⤳ p := by
  obtain ⟨U, -, ha, hc⟩ := LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure a
  have hk := hc.of_isClosed_subset isClosed_closure (closure_mono (singleton_subset_iff.mpr ha))
  have := isCompact_iff_compactSpace.mp hk
  have : Nonempty ↥(closure ({a} : Set X)) := ⟨⟨a, subset_closure rfl⟩⟩
  obtain ⟨p, hp⟩ := (hasClosedPoint_of_compactSpace_t0Space
    (X := ↥(closure ({a} : Set X)))).exists_isClosed
  refine ⟨p.val, ?_, specializes_iff_mem_closure.mpr p.property⟩
  simpa using isClosed_closure.isClosedEmbedding_subtypeVal.isClosedMap _ hp

/-- Separate disjoint closed sets by their least open neighbourhoods. -/
theorem normal_of_collectionwise_alexandrov [CollectionwiseHausdorffSpace X]
    [LocallyRelativelyCompactSpace X] [AlexandrovDiscrete X] [T0Space X] : NormalSpace X where
  normal A B ha hb hab := by
    refine ⟨nhdsKer A, nhdsKer B, isOpen_nhdsKer, isOpen_nhdsKer,
      subset_nhdsKer, subset_nhdsKer, disjoint_left.mpr ?_⟩
    intro z hza hzb
    obtain ⟨a, hA, hza⟩ := mem_nhdsKer_iff_specializes.mp hza
    obtain ⟨b, hB, hzb⟩ := mem_nhdsKer_iff_specializes.mp hzb
    obtain ⟨p, hp, hap⟩ := closed_specialization a
    obtain ⟨q, hq, hbq⟩ := closed_specialization b
    have hn : p ≠ q := fun e ↦ disjoint_left.mp hab (hap.mem_closed ha hA)
      (e.symm ▸ hbq.mem_closed hb hB)
    let D : Set X := {p, q}
    have hd : IsDiscrete D := by
      rw [isDiscrete_iff_forall_mem_exists_isOpen]
      intro x hx
      rcases (show x = p ∨ x = q from hx) with rfl | rfl
      · exact ⟨_, hq.isOpen_compl, by ext; simp [D]; grind⟩
      · exact ⟨_, hp.isOpen_compl, by ext; simp [D]; grind⟩
    obtain ⟨U, ho, hu, hu'⟩ := CollectionwiseHausdorffSpace.expand D (hp.union hq) hd
    let i : D := ⟨p, by simp [D]⟩
    let j : D := ⟨q, by simp [D]⟩
    exact disjoint_left.mp (hu' (show i ≠ j from fun e ↦ hn (congrArg Subtype.val e)))
      ((hza.trans hap).mem_open (ho i) (hu i)) ((hzb.trans hbq).mem_open (ho j) (hu j))

end TopologyByExample

end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.PiClosedPoints
section _Consolidated_013

/-!
# Existence and absence of closed points

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a nonempty locally relatively compact T₀ space, specialise any point to a closed one. -/
theorem hasClosedPoint_of_locallyRelativelyCompact [LocallyRelativelyCompactSpace X] [T0Space X]
    (hne : ¬ IsEmpty X) : HasClosedPoint X := by
  obtain ⟨x⟩ := not_isEmpty_iff.mp hne
  obtain ⟨p, hp, -⟩ := closed_specialization x
  exact ⟨p, hp⟩

/-- With no closed points, there are no nonempty closed discrete subsets. -/
theorem limitPointCompact_of_no_closed_point (hn : ¬ HasClosedPoint X) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  by_contra! h
  obtain ⟨hc, hd⟩ := isClosed_and_isDiscrete_iff_forall_not_accPt.mpr h
  obtain ⟨x, hx⟩ := hs.nonempty
  exact hn ⟨x, isClosed_of_subset_discrete_closed (singleton_subset_iff.mpr hx) hd hc⟩

end TopologyByExample

end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.PiCompactF
section _Consolidated_014

/-!
# Nonhomogeneity of infinite compact Hausdorff F-spaces

Prescribing the row projection in a linked matrix construction supplies a
weak P-point outside the images of a fixed ultrafilter on the naturals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Cardinal TopologicalSpace Filter

namespace TopologyByExample.ZeroSetFSpace

open LinkedFilters LinkedMatrix SpecialPoints

private theorem project (v : Ultrafilter ℕ) :
    ∃ p : StoneCechRemainder, IsWeakPPoint p ∧ ∃ g : ℕ → ℕ, p.val.map g = v := by
  let F := (v : Filter ℕ).bind fun r ↦ Filter.map (Prod.mk r) (cofinite : Filter Node)
  have hi : Independent rowEntry F univ := by
    intro p _
    apply frequently_mem_iff_neBot.mp
    apply frequently_iff_forall_eventually_exists_and.mpr
    intro W hw
    change ∀ᶠ r in (v : Filter ℕ), (Prod.mk r ⁻¹' {z | W z})ᶜ.Finite at hw
    obtain ⟨r, hr⟩ := hw.exists
    obtain ⟨z, hz, h⟩ := ((row_pattern_infinite r p.columns p.rows p.degree
      p.admissible).sdiff hr).nonempty
    exact ⟨(r, z), hz, not_not.mp h⟩
  obtain ⟨u, hu, hok⟩ := exists_ok_ultrafilter rowEntry
    (fun x y _ _ h ↦ rowEntry_mono x y h) row_finite_excess_intersection F hi cardinal_index
  let e : Ground ≃ ℕ := Classical.choice (Cardinal.eq.mp
    ((mk_eq_aleph0 Ground).trans mk_nat.symm))
  have hf : (u.map e : Filter ℕ) ≤ cofinite := by
    intro S hs
    change e ⁻¹' S ∈ u
    apply hu
    change ∀ᶠ r in (v : Filter ℕ), ((e ∘ Prod.mk r) ⁻¹' S)ᶜ.Finite
    refine Eventually.of_forall fun r ↦ ?_
    exact (mem_cofinite.mp hs).preimage (e.injective.comp
      (fun _ _ h ↦ (Prod.mk.inj h).2 : Function.Injective (Prod.mk r : Node → Ground))).injOn
  let p : StoneCechRemainder := ⟨u.map e, by
    rintro ⟨n, hn⟩
    have h := hf (finite_singleton n).compl_mem_cofinite
    rw [← hn] at h
    simp at h⟩
  have : Uncountable Index := aleph0_lt_mk_iff.mp
    (by rw [cardinal_index]; exact aleph0_lt_continuum)
  have hp : IsOKPoint Index p := (hok.map_equiv e).isOKPoint
  refine ⟨p, hp.isWeakPPoint, Prod.fst ∘ e.symm, ?_⟩
  apply Ultrafilter.coe_le_coe.mp
  intro S hs
  change e ⁻¹' ((Prod.fst ∘ e.symm) ⁻¹' S) ∈ u
  apply hu
  change ∀ᶠ r in (v : Filter ℕ), ∀ᶠ z in (cofinite : Filter Node), (e.symm (e (r,z))).1 ∈ S
  exact (show ∀ᶠ r in (v : Filter ℕ), r ∈ S from hs).mono fun r hr ↦
    Eventually.of_forall fun z ↦ by simpa using hr

private theorem different (q : StoneCechRemainder) :
    ∃ p : StoneCechRemainder, IsWeakPPoint p ∧ ∀ f : ℕ → ℕ, q.val.map f ≠ p.val := by
  by_contra! h
  have hs : Function.Surjective (fun f : ℕ → ℕ ↦ q.val.map f) := by
    intro v
    obtain ⟨p, hp, g, rfl⟩ := project v
    obtain ⟨f, hf⟩ := h p hp
    exact ⟨g ∘ f, (Ultrafilter.map_map q.val f g).symm.trans (congrArg (Ultrafilter.map g) hf)⟩
  have hle := mk_le_of_surjective hs
  rw [UltrafilterCardinalities.stoneCech, mk_arrow, lift_id, mk_nat] at hle
  exact (cantor 𝔠).not_ge (hle.trans aleph0_power_aleph0.le)

variable {X : Type*} [TopologicalSpace X]

private def points (e : Ultrafilter ℕ → X) := range (fun i : ℕ ↦ e (pure i))

private theorem outside {q : StoneCechRemainder} (hq : IsWeakPPoint q)
    {f : Ultrafilter ℕ → X} (hf : IsEmbedding f) {A : Set X} (ha : A.Countable)
    (hz : f q.val ∉ A) (hp : f q.val ∉ closure (A ∩ points f)) :
    f q.val ∉ closure (A ∩ range f) := by
  let g (u : StoneCechRemainder) := f u.val
  have hg : IsEmbedding g := hf.comp IsEmbedding.subtypeVal
  have hh := hq (g ⁻¹' A) (ha.preimage hg.injective) hz
  rw [hg.closure_eq_preimage_closure_image] at hh
  have hs : A ∩ range f ⊆ (A ∩ points f) ∪ g '' (g ⁻¹' A) := by
    rintro _ ⟨hx, t, rfl⟩
    by_cases ht : t ∈ range (pure : ℕ → Ultrafilter ℕ)
    · obtain ⟨i, rfl⟩ := ht
      exact .inl ⟨hx, i, rfl⟩
    exact .inr ⟨⟨t, ht⟩, hx, rfl⟩
  intro hc
  have := closure_mono hs hc
  rw [closure_union] at this
  exact hh (this.resolve_left hp)

private theorem common [T2Space X] {p q : StoneCechRemainder}
    (h : ∀ f : ℕ → ℕ, q.val.map f ≠ p.val)
    {f g : Ultrafilter ℕ → X} (hf : IsEmbedding f) (hg : IsEmbedding g)
    (he : f p.val = g q.val) : g q.val ∉ closure (points f ∩ points g) := by
  classical
  let S := {n : ℕ | g (pure n) ∈ points f}
  choose! k hk using fun n (hn : n ∈ S) ↦ show ∃ m : ℕ, f (pure m) = g (pure n) from hn
  have ht : EqOn (f ∘ Ultrafilter.map k) g ((pure : ℕ → Ultrafilter ℕ) '' S) := by
    rintro _ ⟨n, hn, rfl⟩
    rw [Function.comp_apply, Ultrafilter.map_pure]
    exact hk n hn
  have hs : points f ∩ points g ⊆ g '' ((pure : ℕ → Ultrafilter ℕ) '' S) := by
    rintro _ ⟨hx, n, rfl⟩
    exact ⟨pure n, ⟨n, hx, rfl⟩, rfl⟩
  intro hz
  apply h k
  apply hf.injective
  rw [he]
  apply ht.closure (hf.continuous.comp (StoneCechNaturals.continuous_map_nat k)) hg.continuous
  rw [hg.closure_eq_preimage_closure_image]
  exact closure_mono hs hz

private theorem bump [CompletelyRegularSpace X] {A B : Set X} (ha : A.Countable)
    (hb : IsClosed B) :
    ∃ k : C(X, ℝ), (∀ x ∈ A \ B, k x ≠ 0) ∧ ∀ x ∈ B, k x = 0 := by
  have := (ha.mono (sdiff_subset (s := A) (t := B))).to_subtype
  have aux (x : ↥(A \ B)) : ∃ U : Set X, IsCozero U ∧ x.val ∈ U ∧ Disjoint U B := by
    obtain ⟨f, hf, h0, h1⟩ := CompletelyRegularSpace.completely_regular x.val B hb x.property.2
    let k : C(X, ℝ) := ⟨fun y ↦ (f y : ℝ) - 1, (continuous_subtypeVal.comp hf).sub continuous_const⟩
    refine ⟨_, cozero_ne k, by simp [k, h0], disjoint_left.mpr fun y hy hy' ↦ hy ?_⟩
    have he : f y = 1 := h1 hy'
    simp [k, he]
  choose U hu hx hd using aux
  obtain ⟨k, hk⟩ := cozero_repr (isCozero_sUnion (countable_range U)
    (by rintro _ ⟨x, rfl⟩; exact hu x))
  refine ⟨k, fun x h ↦ ?_, fun x h ↦ ?_⟩
  · exact (Set.ext_iff.mp hk x).mpr ⟨_, mem_range_self _, hx ⟨x, h⟩⟩
  by_contra hn
  obtain ⟨_, ⟨y, rfl⟩, hy⟩ := (Set.ext_iff.mp hk x).mp hn
  exact disjoint_left.mp (hd y) hy h

private theorem avoid {p q : StoneCechRemainder}
    (hq : IsWeakPPoint q) {f g : Ultrafilter ℕ → X} (hf : IsEmbedding f) (hg : IsEmbedding g)
    (he : f p.val = g q.val) (h : g q.val ∉ closure (points f ∩ points g)) :
    f p.val ∈ closure (points f \ range g) := by
  have hz : g q.val ∉ points f := by
    rintro ⟨i, hi⟩
    exact p.property ⟨i, hf.injective (hi.trans he.symm)⟩
  have hout := outside hq hg (countable_range _) hz h
  rw [← he] at hout
  have hd : f p.val ∈ closure (points f) := by
    have hs := image_closure_subset_closure_image hf.continuous
      (mem_image_of_mem f (denseRange_pure p.val))
    rwa [← range_comp] at hs
  have hs : points f ⊆ (points f \ range g) ∪ (points f ∩ range g) := by grind
  have := closure_mono hs hd
  rw [closure_union] at this
  exact this.resolve_right hout

private theorem incompatible [CompactSpace X] [T2Space X] [FSpace X]
    {p q : StoneCechRemainder} (hp : IsWeakPPoint p) (hq : IsWeakPPoint q)
    (h : ∀ f : ℕ → ℕ, q.val.map f ≠ p.val)
    {f g : Ultrafilter ℕ → X} (hf : IsEmbedding f) (hg : IsEmbedding g)
    (he : f p.val = g q.val) : False := by
  have hc := common h hf hg he
  have hx := avoid hq hf hg he hc
  rw [← he, inter_comm] at hc
  have hy := avoid hp hg hf he.symm hc
  rw [← he] at hy
  obtain ⟨a, ha, ha'⟩ := bump (A := points f) (countable_range _)
    (isCompact_range hg.continuous).isClosed
  obtain ⟨b, hb, hb'⟩ := bump (A := points g) (countable_range _)
    (isCompact_range hf.continuous).isClosed
  let c : C(X, ℝ) := ⟨fun x ↦ max (|a x| - |b x|) 0,
    (a.continuous.abs.sub b.continuous.abs).max continuous_const⟩
  let d : C(X, ℝ) := ⟨fun x ↦ max (|b x| - |a x|) 0,
    (b.continuous.abs.sub a.continuous.abs).max continuous_const⟩
  have hd : Disjoint {x | c x ≠ 0} {x | d x ≠ 0} := by
    refine disjoint_left.mpr fun x hc hd ↦ ?_
    rcases le_total |a x| |b x| with h | h
    · exact hc (max_eq_right (sub_nonpos.mpr h))
    exact hd (max_eq_right (sub_nonpos.mpr h))
  refine disjoint_left.mp (FSpace.out c d hd) (closure_mono ?_ hx) (closure_mono ?_ hy)
  · rintro _ ⟨⟨n, rfl⟩, hn⟩
    have h := ha _ ⟨⟨n, rfl⟩, hn⟩
    have he := hb' _ (mem_range_self (pure n))
    change c (f (pure n)) ≠ 0
    simp [c, he, h]
  · rintro _ ⟨⟨n, rfl⟩, hn⟩
    have h := hb _ ⟨⟨n, rfl⟩, hn⟩
    have he := ha' _ (mem_range_self (pure n))
    change d (g (pure n)) ≠ 0
    simp [d, he, h]

/-- Two weak P-points of different types obstruct homogeneity. -/
theorem not_homogeneous [CompactSpace X] [T2Space X] [ZeroSetFSpace X] (h : ¬Finite X) :
    ¬HomogeneousSpace X := by
  intro hh
  have : FSpace X := zeroSetF_fSpace
  obtain ⟨f, hf⟩ := (CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat h).out
  obtain ⟨p, hp, hn⟩ := different weakNonPPoint
  obtain ⟨e, he⟩ := hh.out (f weakNonPPoint.val) (f p.val)
  exact incompatible hp weakNonPPoint_isWeakPPoint hn hf (e.isEmbedding.comp hf) he.symm

end TopologyByExample.ZeroSetFSpace

end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.PiCompactHL
section _Consolidated_015

/-!
# Sequential compactness without separation assumptions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.SequenceLimits

open CardinalCharacteristics

variable {X : Type*} [TopologicalSpace X]

private abbrev Indices := {s : Set ℕ // s.Infinite}

private def omitted (u : ℕ → X) (s : Indices) : Set X :=
  {x | ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ s.val ⊆* (u ⁻¹' W)ᶜ}

private theorem omitted_open (u : ℕ → X) (s : Indices) : IsOpen (omitted u s) := by
  apply isOpen_iff_forall_mem_open.mpr
  rintro x ⟨W, hw, hx, hs⟩
  exact ⟨W, fun y hy ↦ ⟨W, hw, hy, hs⟩, hw, hx⟩

private theorem omitted_mono (u : ℕ → X) {s t : Indices} (h : t.val ⊆* s.val) :
    omitted u s ⊆ omitted u t := by
  rintro x ⟨W, hw, hx, hs⟩
  exact ⟨W, hw, hx, h.trans hs⟩

private theorem omitted_proper [CompactSpace X] (u : ℕ → X) (s : Indices) :
    ∃ x, x ∉ omitted u s := by
  by_contra! h
  unfold omitted at h
  simp only [mem_ofPred_eq] at h
  choose W ho hx ha using h
  obtain ⟨F, hf⟩ := isCompact_univ.elim_finite_subcover W ho fun x _ ↦
    mem_iUnion.mpr ⟨x, hx x⟩
  have hi := (almostSubset_biInter F.finite_toSet fun x _ ↦ ha x).infinite s.property
  obtain ⟨n, hn⟩ := hi.nonempty
  obtain ⟨x, hx, hw⟩ := mem_iUnion₂.mp (hf (mem_univ (u n)))
  exact mem_iInter₂.mp hn x hx hw

private def refines (u : ℕ → X) (s t : Indices) : Prop :=
  t.val ⊆* s.val ∧ omitted u s ⊂ omitted u t

private theorem below_chain (u : ℕ → X) (C : Set Indices) (hc : IsChain (refines u) C)
    (f : ℕ → C) : ∃ t : Indices, ∀ n, t.val ⊆* (f n).val.val := by
  classical
  let g (n : ℕ) := (f n).val.val
  have hd (s t : C) : s.val.val ⊆* t.val.val ∨ t.val.val ⊆* s.val.val := by
    by_cases he : s.val = t.val
    · rw [he]
      exact Or.inl .rfl
    exact (hc s.property t.property he).elim (fun h ↦ .inr h.1) (fun h ↦ .inl h.1)
  have hmin (F : Finset (Set ℕ)) (hf : ↑F ⊆ range g) :
      ∃ s : C, ∀ a ∈ F, s.val.val ⊆* a := by
    induction F using Finset.induction_on with
    | empty => exact ⟨f 0, by simp⟩
    | @insert a F _ ih =>
      obtain ⟨n, rfl⟩ := hf (Finset.mem_insert_self a F)
      obtain ⟨s, hs⟩ := ih (fun _ h ↦ hf (Finset.mem_insert_of_mem h))
      rcases hd s (f n) with h | h
      · exact ⟨s, (Finset.forall_mem_insert _ _ _).mpr ⟨h, hs⟩⟩
      exact ⟨f n, (Finset.forall_mem_insert _ _ _).mpr ⟨.rfl, fun b hb ↦ h.trans (hs b hb)⟩⟩
  have hi : HasSFIP (range g) := by
    intro F hf
    obtain ⟨s, hs⟩ := hmin F hf
    exact (almostSubset_biInter F.finite_toSet hs).infinite s.val.property
  obtain ⟨t, ht, ht'⟩ := hasPseudoIntersection_of_countable hi (countable_range g)
  exact ⟨⟨t, ht⟩, fun n ↦ ht' _ (mem_range_self n)⟩

private theorem minimal [HereditarilyLindelofSpace X] (u : ℕ → X) :
    ∃ s : Indices, ∀ t : Indices, t.val ⊆* s.val → omitted u t ⊆ omitted u s := by
  have : Nonempty Indices := ⟨⟨univ, infinite_univ⟩⟩
  by_contra! h
  have hb (C : Set Indices) (hc : IsChain (refines u) C) (hne : C.Nonempty) :
      ∃ t, ∀ s ∈ C, refines u s t := by
    have := hne.to_subtype
    let U (s : C) := omitted u s.val
    obtain ⟨f, hf⟩ := (HereditarilyLindelofSpace.isLindelof (⋃ s, U s)).indexed_countable_subcover
      U (fun _ ↦ omitted_open _ _) Subset.rfl
    obtain ⟨t, ht⟩ := below_chain u C hc f
    have hsub (s) (hs : s ∈ C) : omitted u s ⊆ omitted u t :=
      (subset_iUnion U (⟨s, hs⟩ : C)).trans (hf.trans
        (iUnion_subset fun n ↦ omitted_mono u (ht n)))
    by_cases he : ∃ a ∈ C, ∀ z ∈ C, omitted u z ⊆ omitted u a
    · obtain ⟨a, ha, ha'⟩ := he
      obtain ⟨d, hd, hd'⟩ := h a
      refine ⟨d, fun z hz ↦ ⟨hd.trans ?_, (ha' z hz).trans (omitted_mono u hd),
        fun h ↦ hd' (h.trans (ha' z hz))⟩⟩
      by_cases hza : z = a
      · rw [hza]
      exact (hc hz ha hza).elim (fun h ↦ h.1)
        (fun h ↦ (h.2.2 (ha' z hz)).elim)
    push Not at he
    refine ⟨t, fun s hs ↦ ⟨?_, hsub s hs, ?_⟩⟩
    · obtain ⟨z, hz, hn⟩ := he s hs
      obtain ⟨x, hx, hx'⟩ := not_subset.mp hn
      obtain ⟨n, hn⟩ := mem_iUnion.mp (hf (mem_iUnion.mpr ⟨⟨z, hz⟩, hx⟩))
      have hne : s ≠ (f n).val := by
        intro e
        rw [e] at hx'
        exact hx' hn
      exact (ht n).trans ((hc hs (f n).property hne).elim (fun h ↦ h.1)
        (fun h ↦ (hx' (h.2.1 hn)).elim))
    obtain ⟨z, hz, hn⟩ := he s hs
    exact fun h ↦ hn ((hsub z hz).trans h)
  obtain ⟨s, hs⟩ := exists_maximal_of_nonempty_chains_bounded hb
    (fun h k ↦ ⟨k.1.trans h.1, h.2.trans k.2⟩)
  obtain ⟨b, hb, hb'⟩ := h s
  exact hb' (hs b ⟨hb, omitted_mono u hb, hb'⟩).2.1

/-- A compact hereditarily Lindelöf space is sequentially compact. -/
theorem compactHL [CompactSpace X] [HereditarilyLindelofSpace X] : SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨s, hs⟩ := minimal u
  obtain ⟨x, hx⟩ := omitted_proper u s
  refine ⟨x, mem_univ _, exists_strictMono_tendsto_of_finite s.property ?_⟩
  intro W hw hxw
  by_contra hn
  let t : Indices := ⟨{n | n ∈ s.val ∧ u n ∉ W}, hn⟩
  exact hx (hs t (almostSubset_of_subset (fun _ h ↦ h.1))
    ⟨W, hw, hxw, almostSubset_of_subset (fun _ h ↦ h.2)⟩)

end TopologyByExample.SequenceLimits

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.PiCountable
section _Consolidated_016

/-!
# Countable neighbourhoods and closed countable sets

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A countable neighbourhood localises any closure witness. -/
theorem LocallyCountableSpace.countablyTightSpace [LocallyCountableSpace X] :
    CountablyTightSpace X where
  out A x hx := by
    obtain ⟨U, hU, hc⟩ := LocallyCountableSpace.out x
    refine ⟨U ∩ A, inter_subset_right, hc.mono inter_subset_left, mem_closure_iff_nhds.mpr ?_⟩
    intro V hV
    obtain ⟨y, ⟨hy, hyU⟩, hyA⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hV hU)
    exact ⟨y, hy, hyU, hyA⟩

/-- In a locally countable P-space arbitrary intersections of open sets are open. -/
theorem LocallyCountableSpace.alexandrovDiscrete [LocallyCountableSpace X] [PSpace X] :
    AlexandrovDiscrete X where
  isOpen_sInter S hS := by
    refine isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_
    obtain ⟨U, hU, hc⟩ := LocallyCountableSpace.out x
    have := (hc.mono (sdiff_subset : U \ ⋂₀ S ⊆ U)).to_subtype
    have hex : ∀ y : ↥(U \ ⋂₀ S), ∃ V ∈ S, y.val ∉ V := by
      intro y
      simpa using y.property.2
    choose V hV hy using hex
    have ho := PSpace.isOpen_iInter V fun i ↦ hS _ (hV i)
    have hxV : x ∈ ⋂ i, V i := mem_iInter.mpr fun i ↦ mem_sInter.mp hx _ (hV i)
    refine mem_of_superset (inter_mem hU (ho.mem_nhds hxV)) fun y h ↦ ?_
    by_contra hys
    exact hy ⟨y, h.1, hys⟩ (mem_iInter.mp h.2 _)

/-- If countable sets are closed, a countable dense set exhausts the space. -/
theorem CountableSetsClosed.countable [SeparableSpace X] [CountableSetsClosed X] :
    Countable X := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  exact countable_univ_iff.mp (hc.mono fun x _ ↦ (CountableSetsClosed.out D hc).closure_subset
    (hd x))

end TopologyByExample

end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.PiCut
section _Consolidated_017

/-!
# Open and closed cut points

A closed separation of the punctured space lifts to two closed sets. They either meet
at the cut point, or miss it altogether. In the second case the cut point is isolated.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Cardinal

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

omit [TopologicalSpace X] in
private theorem eq_singleton_of_misses_compl {p : X} {s : Set X}
    (h : ({p}ᶜ : Set X) ∩ s = ∅) (hs : s.Nonempty) : s = {p} := by
  obtain ⟨x, hx⟩ := hs
  have hsub : s ⊆ {p} := fun y hy ↦ by_contra fun hn ↦
    (show y ∈ (∅ : Set X) from h ▸ ⟨hn, hy⟩)
  exact Subset.antisymm hsub (singleton_subset_iff.mpr ((mem_singleton_iff.mp (hsub hx)) ▸ hx))

/-- A cut point of a connected space is closed or isolated. -/
theorem isClosed_or_isOpen_of_cut [PreconnectedSpace X] {p : X}
    (hp : ¬IsPreconnected ({p}ᶜ : Set X)) : IsClosed ({p} : Set X) ∨ IsOpen ({p} : Set X) := by
  rw [isPreconnected_closed_iff] at hp
  push Not at hp
  obtain ⟨U, V, hu, hv, hcov, ⟨x, -, hx⟩, ⟨y, -, hy⟩, hd⟩ := hp
  by_cases h : p ∈ U ∪ V
  · have hc : Set.univ ⊆ U ∪ V := fun z _ ↦ by
      by_cases hz : z = p
      · exact hz ▸ h
      exact hcov hz
    obtain ⟨z, -, hz⟩ := isPreconnected_closed_iff.mp isPreconnected_univ U V hu hv hc
      ⟨x, trivial, hx⟩ ⟨y, trivial, hy⟩
    exact .inl (eq_singleton_of_misses_compl hd ⟨z, hz⟩ ▸ hu.inter hv)
  · have he : (U ∪ V)ᶜ = {p} := by grind
    exact .inr (he ▸ (hu.union hv).isOpen_compl)

/-- A cut point in a space without closed points is isolated. -/
theorem HasCutPoint.hasIsolatedPoint [h : HasCutPoint X] (hn : ¬ HasClosedPoint X) :
    HasIsolatedPoint X := by
  obtain ⟨p, hp⟩ := h.exists_point
  exact ⟨p, (isClosed_or_isOpen_of_cut hp).resolve_left fun hc ↦ hn ⟨p, hc⟩⟩

/-- A cut-point space cannot have all points isolated. -/
theorem CutPointSpace.hasClosedPoint [CutPointSpace X] : HasClosedPoint X := by
  by_contra hn
  have : DiscreteTopology X := discreteTopology_iff_isOpen_singleton.mpr fun p ↦
    (isClosed_or_isOpen_of_cut (CutPointSpace.cut p)).resolve_left fun hc ↦ hn ⟨p, hc⟩
  exact hn ⟨Classical.arbitrary X, isClosed_discrete _⟩

/-- In a hyperconnected space the two open sets separating a puncture meet at the cut point. -/
theorem HasCutPoint.isolated_of_hyperconnected [PreirreducibleSpace X] [h : HasCutPoint X] :
    HasIsolatedPoint X := by
  obtain ⟨p, hp⟩ := h.exists_point
  unfold IsPreconnected at hp
  push Not at hp
  obtain ⟨U, V, hu, hv, -, ⟨x, -, hx⟩, ⟨y, -, hy⟩, hd⟩ := hp
  have he := eq_singleton_of_misses_compl hd (nonempty_preirreducible_inter hu hv ⟨x, hx⟩ ⟨y, hy⟩)
  exact ⟨p, he ▸ hu.inter hv⟩

/-- In an ultraconnected space the two closed sets separating a puncture meet at the cut point. -/
theorem HasCutPoint.closed_of_ultraconnected [UltraconnectedSpace X] [h : HasCutPoint X] :
    HasClosedPoint X := by
  obtain ⟨p, hp⟩ := h.exists_point
  rw [isPreconnected_closed_iff] at hp
  push Not at hp
  obtain ⟨U, V, hu, hv, -, ⟨x, -, hx⟩, ⟨y, -, hy⟩, hd⟩ := hp
  obtain ⟨z, hzx, hzy⟩ := UltraconnectedSpace.closure_inter_closure_nonempty x y
  have he := eq_singleton_of_misses_compl hd ⟨z,
    closure_minimal (singleton_subset_iff.mpr hx) hu hzx,
    closure_minimal (singleton_subset_iff.mpr hy) hv hzy⟩
  exact ⟨p, he ▸ hu.inter hv⟩

/-- Removing a dispersion point from a space with at least three points disconnects it. -/
theorem HasDispersionPoint.hasCutPoint [h : HasDispersionPoint X] (hs : 3 ≤ #X) :
    HasCutPoint X := by
  obtain ⟨p, hp⟩ := h.exists_point
  refine { exists_point := ⟨p, fun hc ↦ ?_⟩ }
  have he : insert p ({p}ᶜ : Set X) = Set.univ := by simp [← Set.singleton_union]
  rw [← mk_univ, ← he, mk_insert (by simp)] at hs
  have hb := mk_le_one_iff_set_subsingleton.mpr (hp _ Subset.rfl hc)
  exact (by norm_num : ¬ (3 : Cardinal) ≤ 1 + 1) (hs.trans (add_le_add_left hb _))

/-- A dispersion point cannot coexist with every other point being a cut point. -/
theorem HasDispersionPoint.not_cutPointSpace [h : HasDispersionPoint X] : ¬ CutPointSpace X := by
  intro hcut
  have : HasCutPoint X := CutPointSpace.hasCutPoint
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp
    (SmallCardinalities.not_subsingleton SmallCardinalities.three_of_hasCutPoint)
  obtain ⟨p, hp⟩ := h.exists_point
  obtain ⟨q, hq⟩ := exists_ne p
  obtain ⟨a, b, ha, hb, he, hd⟩ := exists_separatedPair (hcut.cut q)
  have aux {u v : Set X} (hu : u.Nonempty) (he : v ∪ u = {q}ᶜ) (hd : SeparatedPair v u)
      (hpu : p ∉ u) : False := by
    have hs : insert q u ⊆ ({p}ᶜ : Set X) := by grind
    obtain ⟨x, hx⟩ := hu
    have heq := hp _ hs (isPreconnected_insert_of_separatedPair he hd)
      (mem_insert_of_mem q hx) (mem_insert q u)
    have : x ∈ ({q}ᶜ : Set X) := he ▸ Or.inr hx
    exact this heq
  by_cases hpb : p ∈ b
  · exact aux ha ((union_comm b a).trans he) ⟨hd.2, hd.1⟩ fun hpa ↦
      disjoint_left.mp hd.1 hpa (subset_closure hpb)
  exact aux hb he hd hpb

end TopologyByExample

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.PiCompactCuts
section _Consolidated_018

/-!
# A compact space cannot consist of cut points

Use only closed cut points in the family of closed sets ordered by reverse
inclusion. Every nonempty proper closed set contains such a point, since
otherwise it would be open as well.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter

namespace TopologyByExample.ForbiddenTriples

variable {X : Type*} [TopologicalSpace X] [CutPointSpace X]

private theorem closed_member {F : Set X} (hf : IsClosed F) (hne : F.Nonempty) (h : F ≠ univ) :
    ∃ x ∈ F, IsClosed ({x} : Set X) := by
  by_contra! hn
  have ho : IsOpen F := isOpen_iff_mem_nhds.mpr fun x hx ↦
    mem_of_superset (((isClosed_or_isOpen_of_cut (CutPointSpace.cut x)).resolve_left
      (hn x hx)).mem_nhds (mem_singleton _)) (singleton_subset_iff.mpr hx)
  exact h (IsClopen.eq_univ ⟨hf, ho⟩ hne)

private theorem Split.far_closed_member {r p : X} (a : Split r p) :
    ∃ x ∈ a.far, IsClosed ({x} : Set X) := by
  obtain ⟨q, hq⟩ := a.other
  rcases isClosed_or_isOpen_of_cut (CutPointSpace.cut q) with h | h
  · exact ⟨q, hq, h⟩
  have cut := CutPointSpace.cut q
  rw [isPreconnected_closed_iff] at cut
  push Not at cut
  obtain ⟨U, V, hu, hv, hcov, hnu, hnv, hd⟩ := cut
  have hs : a.farᶜ ⊆ ({q}ᶜ : Set X) := fun x hx he ↦ hx ((show x = q from he).symm ▸ hq)
  have aux (W : Set X) (hw : IsClosed W) (hn : ({q}ᶜ ∩ W).Nonempty)
      (he : ¬(a.farᶜ ∩ W).Nonempty) : ∃ x ∈ a.far, IsClosed ({x} : Set X) := by
    obtain ⟨x, hx, hc⟩ := closed_member (h.isClosed_compl.inter hw) hn
      (fun e ↦ (show q ∈ {q}ᶜ ∩ W by rw [e]; trivial).1 rfl)
    exact ⟨x, by_contra fun hx' ↦ he ⟨x, hx', hx.2⟩, hc⟩
  by_cases h₁ : (a.farᶜ ∩ U).Nonempty
  · by_cases h₂ : (a.farᶜ ∩ V).Nonempty
    · obtain ⟨x, hx, hx'⟩ := isPreconnected_closed_iff.mp a.near_connected U V hu hv
        (hs.trans hcov) h₁ h₂
      exact ((not_nonempty_iff_eq_empty.mpr hd) ⟨x, hs hx, hx'⟩).elim
    exact aux _ hv hnv h₂
  exact aux _ hu hnu h₁

private theorem closed_split {r p : X} (h : p ≠ r) (hp : IsClosed ({p} : Set X)) :
    Nonempty (Split r p) := by
  have cut := CutPointSpace.cut p
  unfold IsPreconnected at cut
  push Not at cut
  obtain ⟨U, V, hU, hV, hc, hu, hv, hd⟩ := cut
  let S := ({p}ᶜ : Set X)
  have hs : IsOpen S := hp.isOpen_compl
  have cov : S ⊆ (S ∩ U) ∪ (S ∩ V) := by
    intro x hx
    exact (hc hx).imp (fun h ↦ ⟨hx, h⟩) fun h ↦ ⟨hx, h⟩
  have dis : Disjoint (S ∩ U) (S ∩ V) :=
    disjoint_left.mpr fun {x} hx hy ↦
      (not_nonempty_iff_eq_empty.mpr hd) ⟨x, hx.1, hx.2, hy.2⟩
  have om : ∀ W : Set X, p ∉ S ∩ W := fun _ hp ↦ hp.1 rfl
  rcases cov h.symm with hru | hrv
  · exact ⟨⟨_, _, hs.inter hU, hs.inter hV, dis, cov, om _, om _, hru, hv⟩⟩
  · exact ⟨⟨_, _, hs.inter hV, hs.inter hU, dis.symm, union_comm _ _ ▸ cov,
      om _, om _, hrv, hu⟩⟩

/-- No cut-point space is compact, even without separation assumptions. -/
theorem not_compact_of_cutPointSpace : ¬CompactSpace X := by
  classical
  intro h
  obtain ⟨p₀, hp₀⟩ := (CutPointSpace.hasClosedPoint (X := X)).exists_isClosed
  have hne : ({p₀}ᶜ : Set X).Nonempty := by
    by_contra h
    apply CutPointSpace.cut p₀
    rw [not_nonempty_iff_eq_empty.mp h]
    exact isPreconnected_empty
  obtain ⟨r, hr⟩ := hne
  let I := {p : X // p ≠ r ∧ IsClosed ({p} : Set X)}
  let a (p : I) : Split r p.val := Classical.choice (closed_split p.property.1 p.property.2)
  let B (p : I) := (a p).nearᶜ
  have closed (p : I) : IsClosed (B p) := (a p).near_open.isClosed_compl
  have mem (p : I) : p.val ∈ B p := (a p).near_omit
  have nested (q p : I) (h : q.val ∈ B p) : B q ⊆ B p := by
    by_cases he : q.val ∈ (a p).far
    · exact ((a p).nested (a q) he).1
    · rw [show q = p from Subtype.ext ((a p).only h he)]
  have lb : ∀ c ⊆ range B, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ F ∈ range B, ∀ G ∈ c, F ⊆ G := by
    intro c hsub hch hn
    have hc : ∀ F ∈ c, IsClosed F := by
      intro F hF
      obtain ⟨p, rfl⟩ := hsub hF
      exact closed p
    have hdir : DirectedOn (· ⊇ ·) c := fun U hu V hv ↦ by
      rcases hch.total hu hv with h | h
      · exact ⟨U, hu, Subset.rfl, h⟩
      · exact ⟨V, hv, h, Subset.rfl⟩
    have hne' : ∀ F ∈ c, F.Nonempty := by
      intro F hF
      obtain ⟨p, rfl⟩ := hsub hF
      exact ⟨_, mem p⟩
    have : Nonempty c := hn.to_subtype
    have hinter := IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
      hdir hne' (fun F hF ↦ (hc F hF).isCompact) hc
    have hroot : r ∉ ⋂₀ c := by
      obtain ⟨F, hf⟩ := hn
      obtain ⟨p, rfl⟩ := hsub hf
      exact fun h ↦ mem_sInter.mp h _ hf (a p).root
    obtain ⟨z, hz, hzc⟩ := closed_member (isClosed_sInter hc) hinter
      (fun e ↦ hroot (by rw [e]; trivial))
    have hzr : z ≠ r := fun e ↦ hroot (e ▸ hz)
    refine ⟨_, mem_range_self (f := B) ⟨z, hzr, hzc⟩, ?_⟩
    intro F hF
    obtain ⟨p, rfl⟩ := hsub hF
    exact nested _ _ (mem_sInter.mp hz _ hF)
  obtain ⟨M, -, ⟨p, rfl⟩, hmin⟩ :=
    zorn_superset_nonempty (range B) lb _ (mem_range_self ⟨p₀, Ne.symm hr, hp₀⟩)
  obtain ⟨y, hy, hyc⟩ := (a p).far_closed_member
  have hyr : y ≠ r := fun he ↦ disjoint_left.mp (a p).disjoint (he.symm ▸ (a p).root) hy
  obtain ⟨hs, hout⟩ := (a p).nested (a ⟨y, hyr, hyc⟩) hy
  exact hout (hmin (mem_range_self ⟨y, hyr, hyc⟩) hs (mem p))

end TopologyByExample.ForbiddenTriples

end

end _Consolidated_018

-- Source: TopologyByExample.Theorems.PiDiagonal
section _Consolidated_019

/-!
# Submetrization from diagonal neighbourhoods

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.DiagonalMetric

variable {X : Type*} [τ : TopologicalSpace X]

omit τ in
private theorem metric (u : UniformSpace X) (hc : (uniformity X).IsCountablyGenerated)
    (ht : ∀ x y : X, (∀ r ∈ uniformity X, (x, y) ∈ r) → x = y) :
    @MetrizableSpace X u.toTopologicalSpace := by
  have : @T0Space X u.toTopologicalSpace := t0Space_iff_uniformity.mpr ht
  exact UniformSpace.metrizableSpace

/-- Square roots of diagonal neighbourhoods produce a countably based separating uniformity. -/
theorem submetrizable [StronglyCollectionwiseNormalSpace X] (hg : IsGδ (diagonal X)) :
    SubmetrizableSpace X := by
  classical
  obtain ⟨G, ho, he⟩ := hg.eq_iInter_nat
  let D := {R : Set (X × X) // DiagonalNeighbourhood fun x y ↦ (x, y) ∈ R}
  have step (n : ℕ) (R : D) : ∃ S : D, S.val ⊆ R.val ∧ S.val ⊆ G n ∧
      (∀ x y, (x, y) ∈ S.val → (y, x) ∈ S.val) ∧
      ∀ x y z, (x, y) ∈ S.val → (y, z) ∈ S.val → (x, z) ∈ R.val := by
    obtain ⟨T, ht, hs⟩ := StronglyCollectionwiseNormalSpace.root _ R.property
    let P (x y : X) := (x, y) ∈ R.val ∧ (x, y) ∈ G n ∧ T x y
    refine ⟨⟨{p | P p.1 p.2 ∧ P p.2 p.1}, ?_⟩, fun _ h ↦ h.1.1, fun _ h ↦ h.1.2.1,
      fun _ _ h ↦ ⟨h.2, h.1⟩, fun x y z h k ↦ hs x y z h.1.2.2 k.1.2.2⟩
    intro x
    obtain ⟨U, hu, hx, hr⟩ := R.property x
    obtain ⟨V, hv, hV, hT⟩ := ht x
    have hxg : (x, x) ∈ G n := mem_iInter.mp (he ▸ (show (x, x) ∈ diagonal X from rfl)) n
    obtain ⟨a, ha, b, hb, hab⟩ := mem_nhds_prod_iff.mp ((ho n).mem_nhds hxg)
    obtain ⟨W, hw, hwo, hxw⟩ := mem_nhds_iff.mp (inter_mem ha hb)
    refine ⟨U ∩ V ∩ W, (hu.inter hv).inter hwo, ⟨⟨hx, hV⟩, hxw⟩, ?_⟩
    have hp : ∀ y ∈ U ∩ V ∩ W, ∀ z ∈ U ∩ V ∩ W, P y z :=
      fun y hy z hz ↦ ⟨hr y hy.1.1 z hz.1.1, hab ⟨(hw hy.2).1, (hw hz.2).2⟩,
        hT y hy.1.2 z hz.1.2⟩
    exact fun y hy z hz ↦ ⟨hp y hy z hz, hp z hz y hy⟩
  choose f hf hG hsym hcomp using step
  let R : ℕ → D := Nat.rec ⟨univ, fun _ ↦
    ⟨univ, isOpen_univ, trivial, fun _ _ _ _ ↦ trivial⟩⟩ f
  let B (n : ℕ) := (R n).val
  have hm : Antitone B := antitone_nat_of_succ_le fun n ↦ hf n (R n)
  let L := ⨅ n, 𝓟 (B n)
  have hb : L.HasBasis (fun _ ↦ True) B := hasBasis_iInf_principal hm.directed_ge
  let u : UniformSpace X := UniformSpace.ofCore
    { uniformity := L
      refl := by
        refine principal_le_iff.mpr fun s h ↦ ?_
        obtain ⟨n, _, hn⟩ := hb.mem_iff.mp h
        rintro ⟨x, y⟩ (rfl : x = y)
        obtain ⟨_, _, hx, hr⟩ := (R n).property x
        exact hn (hr x hx x hx)
      symm := by
        intro s h
        obtain ⟨n, _, hn⟩ := hb.mem_iff.mp h
        exact hb.mem_iff.mpr ⟨n + 1, trivial, fun p hp ↦
          hn (hf n (R n) (hsym n (R n) p.1 p.2 hp))⟩
      comp := by
        intro s h
        obtain ⟨n, _, hn⟩ := hb.mem_iff.mp h
        rw [mem_lift'_sets (fun _ _ h ↦ SetRel.comp_subset_comp h h)]
        refine ⟨B (n + 1), hb.mem_iff.mpr ⟨n + 1, trivial, subset_rfl⟩, ?_⟩
        rintro ⟨x, z⟩ ⟨y, hxy, hyz⟩
        exact hn (hcomp n (R n) x y z hxy hyz) }
  refine ⟨u.toTopologicalSpace, (le_iff_nhds _ _).mpr ?_, metric u hb.isCountablyGenerated ?_⟩
  · intro x
    have hn : @nhds X u.toTopologicalSpace x = comap (Prod.mk x) L := by
      let := u
      rw [nhds_eq_comap_uniformity]
      rfl
    rw [hn]
    intro s hs
    obtain ⟨t, ht, hts⟩ := mem_comap.mp hs
    obtain ⟨n, _, hnt⟩ := hb.mem_iff.mp ht
    obtain ⟨V, hv, hx, hV⟩ := (R n).property x
    exact mem_of_superset (hv.mem_nhds hx) fun y hy ↦ hts (hnt (hV x hx y hy))
  · intro x y h
    change (x, y) ∈ diagonal X
    rw [he]
    exact mem_iInter.mpr fun n ↦ hG n (R n)
      (h (B (n + 1)) (hb.mem_iff.mpr ⟨n + 1, trivial, subset_rfl⟩))

end TopologyByExample.DiagonalMetric

end

end _Consolidated_019

-- Source: TopologyByExample.Theorems.PiEmbed4
section _Consolidated_020

/-!
# Euclidean embeddings of topological manifolds

We separate pairs of compact chart pieces by a Baire category argument.
The smooth approximations take place in the model space alone.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Metric

namespace TopologyByExample.LocalModels

variable {X : Type*} [TopologicalSpace X] {n : ℕ}

private abbrev Rn (n : ℕ) := Fin n → ℝ

private def Patch (n : ℕ) (A : Set X) : Prop :=
  IsCompact A ∧ ∃ i : A → Rn n, Continuous i ∧ Function.Injective i

private theorem smoothOnPatch {A : Set X} (h : Patch n A) (f : C(X, Rn (n + n + 1)))
    {ε : ℝ} (hε : 0 < ε) :
    ∃ (i : A → Rn n) (g : Rn n → Rn (n + n + 1)), Continuous i ∧ Differentiable ℝ g ∧
      ∀ x : A, dist (g (i x)) (f x) < ε := by
  obtain ⟨hc, i, hi, hinj⟩ := h
  let := isCompact_iff_compactSpace.mp hc
  obtain ⟨F, hF⟩ := (f.restrict A).exists_extension' (hi.isClosedEmbedding hinj)
  obtain ⟨g, hg, hgf, -⟩ :=
    F.continuous.exists_contDiff_approx 1 continuous_const (fun _ ↦ hε)
  refine ⟨i, g, hi, hg.differentiable (by simp), fun x ↦ ?_⟩
  have hx : F (i x) = f x := congrFun hF x
  exact hx ▸ hgf (i x)

private def separates (m : ℕ) (A B : Set X) : Set C(X, Rn m) :=
  {f | Disjoint (f '' A) (f '' B)}

private theorem open_separates (m : ℕ) {A B : Set X} (hA : IsCompact A) (hB : IsCompact B) :
    IsOpen (separates m A B) := by
  refine isOpen_iff_mem_nhds.mpr fun f hf ↦ ?_
  obtain ⟨U, V, ho, ho', hU, hV, hd⟩ :=
    SeparatedNhds.of_isCompact_isCompact (hA.image f.continuous) (hB.image f.continuous) hf
  filter_upwards [(ContinuousMap.isOpen_setOfPred_mapsTo hA ho).mem_nhds
    (show MapsTo f A U from mapsTo_iff_image_subset.mpr hU),
    (ContinuousMap.isOpen_setOfPred_mapsTo hB ho').mem_nhds
      (show MapsTo f B V from mapsTo_iff_image_subset.mpr hV)] with g hg hg'
  exact hd.mono (mapsTo_iff_image_subset.mp hg) (mapsTo_iff_image_subset.mp hg')

private theorem dense_separates [CompactSpace X] [T2Space X] {A B : Set X}
    (hA : Patch n A) (hB : Patch n B) (hd : Disjoint A B) :
    Dense (separates (n + n + 1) A B) := by
  refine Metric.dense_iff.mpr fun f ε hε ↦ ?_
  obtain ⟨i, g, hi, hg, hgf⟩ := smoothOnPatch hA f (half_pos hε)
  obtain ⟨j, h, hj, hh, hhf⟩ := smoothOnPatch hB f (half_pos hε)
  have hdif : Differentiable ℝ (fun p : Rn n × Rn n ↦ h p.2 - g p.1) :=
    (hh.comp differentiable_snd).sub (hg.comp differentiable_fst)
  have hdim : Module.finrank ℝ (Rn n × Rn n) < Module.finrank ℝ (Rn (n + n + 1)) := by
    simp [Rn, Module.finrank_prod]
  obtain ⟨v, hv, hv'⟩ := Metric.dense_iff.mp
    (hdif.dense_compl_range_of_finrank_lt_finrank hdim) 0 _ (half_pos hε)
  let := isCompact_iff_compactSpace.mp hA.1
  let := isCompact_iff_compactSpace.mp hB.1
  let e : A ⊕ B → X := Sum.elim Subtype.val Subtype.val
  have he : IsClosedEmbedding e := by
    refine Continuous.isClosedEmbedding (continuous_sum_dom.mpr
      ⟨continuous_subtypeVal, continuous_subtypeVal⟩) (Sum.elim_injective.mpr
        ⟨Subtype.val_injective, Subtype.val_injective, fun a b hab ↦ ?_⟩)
    exact disjoint_left.mp hd a.property (hab.symm ▸ b.property)
  let δ : C(A ⊕ B, Rn (n + n + 1)) :=
    ⟨Sum.elim (fun x ↦ g (i x) + v - f x) (fun y ↦ h (j y) - f y), continuous_sum_dom.mpr
      ⟨((hg.continuous.comp hi).add continuous_const).sub (f.continuous.comp continuous_subtypeVal),
       (hh.continuous.comp hj).sub (f.continuous.comp continuous_subtypeVal)⟩⟩
  have hδ : ∀ z, δ z ∈ ball 0 ε := by
    rintro (x | y)
    · change dist (g (i x) + v - f x) 0 < ε
      rw [dist_zero_right, ← dist_eq_norm]
      have hv'' : dist v 0 < ε / 2 := hv
      apply lt_of_le_of_lt (dist_triangle _ (g (i x)) _)
      simpa using (add_lt_add hv'' (hgf x)).trans_le (add_halves ε).le
    · change dist (h (j y) - f y) 0 < ε
      rw [dist_zero_right, ← dist_eq_norm]
      exact (hhf y).trans (half_lt_self hε)
  let : TietzeExtension (ball (0 : Rn (n + n + 1)) ε) := by
    have e' := (OpenPartialHomeomorph.univBall (0 : Rn (n + n + 1)) ε).toHomeomorphSourceTarget
    rw [OpenPartialHomeomorph.univBall_source, OpenPartialHomeomorph.univBall_target _ hε] at e'
    exact .of_homeo (e'.symm.trans (Homeomorph.Set.univ _))
  obtain ⟨d, hd', heq⟩ := δ.exists_extension_forall_mem he hδ
  refine ⟨f + d, ?_, ?_⟩
  · apply (ContinuousMap.dist_lt_iff hε).mpr
    intro x
    simpa [dist_comm] using (show dist (d x) 0 < ε from hd' x)
  · apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, hyx⟩
    have hdx : d x = g (i ⟨x, hx⟩) + v - f x :=
      DFunLike.congr_fun heq (Sum.inl (⟨x, hx⟩ : A))
    have hdy : d y = h (j ⟨y, hy⟩) - f y :=
      DFunLike.congr_fun heq (Sum.inr (⟨y, hy⟩ : B))
    simp only [ContinuousMap.add_apply, hdx, hdy, add_sub_cancel] at hyx
    apply hv'
    refine ⟨(i ⟨x, hx⟩, j ⟨y, hy⟩), ?_⟩
    exact sub_eq_iff_eq_add'.mpr hyx

private theorem compact_embedding [CompactSpace X] [T2Space X] {S : Set (Set X)}
    (hc : S.Countable) (hp : ∀ A ∈ S, Patch n A)
    (hb : ∀ x : X, ∀ U, x ∈ U → IsOpen U → ∃ A ∈ S, x ∈ A ∧ A ⊆ U) :
    EuclideanEmbeddable X := by
  let := hc.to_subtype
  let I := {p : S × S // Disjoint p.1.val p.2.val}
  let D : I → Set C(X, Rn (n + n + 1)) :=
    fun p ↦ separates _ p.val.1.val p.val.2.val
  have hD : Dense (⋂ p, D p) :=
    dense_iInter_of_isOpen (fun p ↦ open_separates _ (hp _ p.val.1.property).1
      (hp _ p.val.2.property).1) (fun p ↦ dense_separates (hp _ p.val.1.property)
      (hp _ p.val.2.property) p.property)
  obtain ⟨f, hf⟩ := hD.nonempty
  refine ⟨Fin (n + n + 1), inferInstance, f, (f.continuous.isClosedEmbedding ?_).isEmbedding⟩
  intro x y hxy
  by_contra h
  obtain ⟨U, V, ho, ho', hx, hy, hd⟩ := t2_separation h
  obtain ⟨A, hA, ha, hau⟩ := hb x U hx ho
  obtain ⟨B, hB, hb', hbv⟩ := hb y V hy ho'
  have hdis : Disjoint (f '' A) (f '' B) :=
    mem_iInter.mp hf ⟨(⟨A, hA⟩, ⟨B, hB⟩), hd.mono hau hbv⟩
  exact disjoint_left.mp hdis ⟨x, ha, rfl⟩ ⟨y, hb', hxy.symm⟩

/-- Every second-countable Hausdorff topological manifold embeds in Euclidean space. -/
theorem Manifold.euclideanEmbeddable (h : Manifold false X) : EuclideanEmbeddable X := by
  have : T2Space X := h.2.1
  have : SecondCountableTopology X := h.2.2
  have : LocallyCompactSpace X := h.withBoundary.1.variable.locally_compact
  obtain ⟨n, hn⟩ := h.1.out
  let c : X → OnePoint X := (↑)
  have hc : IsEmbedding c := OnePoint.isOpenEmbedding_coe.isEmbedding
  let F : Set (Set (OnePoint X)) :=
    insert {OnePoint.infty} ((fun V ↦ c '' closure V) '' countableBasis X)
  have hF : F.Countable := ((countable_countableBasis X).image _).insert _
  refine EuclideanEmbeddable.of_embedding hc
    (compact_embedding (S := {A ∈ F | Patch n A}) (hF.mono (sep_subset _ _))
      (fun A hA ↦ hA.2) ?_)
  intro z U hz ho
  cases z with
  | infty =>
    refine ⟨{OnePoint.infty}, ⟨mem_insert _ _, isCompact_singleton,
      fun _ ↦ 0, continuous_const, ?_⟩, rfl, singleton_subset_iff.mpr hz⟩
    exact fun _ _ _ ↦ Subsingleton.elim _ _
  | coe x =>
    obtain ⟨e, he⟩ := (show At x (Rn n) from hn x)
    obtain ⟨K, hK, hx, hk⟩ := exists_compact_subset
      (e.open_source.inter (ho.preimage hc.continuous)) (show x ∈ _ from ⟨he, hz⟩)
    obtain ⟨V, hV, hxv, hv⟩ :=
      (isBasis_countableBasis X).exists_subset_of_mem_open hx isOpen_interior
    have hVK := closure_minimal (hv.trans interior_subset) hK.isClosed
    have hs := hVK.trans (hk.trans inter_subset_left)
    refine ⟨c '' closure V, ⟨mem_insert_of_mem _ ⟨V, hV, rfl⟩,
      (hK.of_isClosed_subset isClosed_closure hVK).image hc.continuous, ?_⟩,
      ⟨x, subset_closure hxv, rfl⟩, image_subset_iff.mpr (hVK.trans (hk.trans inter_subset_right))⟩
    let i := (hc.homeomorphImage (closure V)).symm
    refine ⟨fun z ↦ e (i z), (continuousOn_iff_continuous_domRestrict.mp
      (e.continuousOn.mono hs)).comp i.continuous, ?_⟩
    intro a b hab
    exact i.injective (Subtype.ext (e.injOn (hs (i a).property) (hs (i b).property) hab))

end TopologyByExample.LocalModels

end

end _Consolidated_020
