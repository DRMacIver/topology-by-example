/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WayBelowUltrafilter
public import TopologyByExample.Theorems.CozeroCompactTests
public import TopologyByExample.Theorems.PSpaceStars
import TopologyByExample.Theorems.CompactHausdorffClasses
import all TopologyByExample.Theorems.CompactHausdorffBatch3Transfers
import all TopologyByExample.Theorems.CozeroCompactTests
import all TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.AbelianClopens
import Mathlib.Tactic.TypeStar

/-!
# Closed cozero sets in core-compact F-spaces of countable tightness

At a point witnessing that a cozero set is not closed, any prescribed
neighbourhood contains the portion of a closed subspace needed to map
onto the Stone–Čech compactification of the naturals. Taking a neighbourhood
way below the whole space transfers countable tightness to the target,
a contradiction.

Countable tightness and closedness of all cozero sets make components
open. In particular a star-Lindelöf core-compact F-space of countable
tightness is functionally countable. The same conclusion holds for every
star-Lindelöf pseudoradial F-space since its cozero sets are also closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous map on a closed subspace transfers countable tightness to a
Hausdorff target if a set way below the whole space already covers the target. -/
theorem WayBelowOpen.countablyTight_of_image [CountablyTightSpace X] [T2Space Y]
    {V S : Set X} (hv : WayBelowOpen V univ) (hc : IsClosed S)
    {q : S → Y} (hq : Continuous q) (hs : ∀ y, ∃ z : S, z.val ∈ V ∧ q z = y) :
    CountablyTightSpace Y := by
  choose s hsV he using hs
  refine ⟨fun A y hy ↦ ?_⟩
  obtain ⟨p, hp, hpy⟩ := mem_closure_iff_ultrafilter.mp hy
  obtain ⟨x, -, ht⟩ := hv.ultrafilter (p := p.map (Subtype.val ∘ s))
    (show {z | (s z).val ∈ V} ∈ p from mem_of_superset univ_mem fun z _ ↦ hsV z)
  have htx : Tendsto (Subtype.val ∘ s) p (𝓝 x) := ht
  have hx : x ∈ S := hc.mem_of_tendsto htx (Eventually.of_forall fun z ↦ (s z).property)
  let t : S := ⟨x, hx⟩
  have hts : Tendsto s p (𝓝 t) := IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr htx
  have hqt : q t = y := by
    have h : Tendsto (q ∘ s) p (𝓝 y) := by
      rw [show q ∘ s = id from funext he]
      exact tendsto_id.mono_right hpy
    exact tendsto_nhds_unique ((hq.tendsto t).comp hts) h
  have htA : t ∈ closure (s '' A) :=
    mem_closure_of_tendsto hts (mem_of_superset hp fun z hz ↦ mem_image_of_mem s hz)
  have : CountablyTightSpace S :=
    CompactHausdorff.countablyTightSpace_of_embedding IsEmbedding.subtypeVal
  obtain ⟨D, hd, hcount, htD⟩ := CountablyTightSpace.out _ _ htA
  refine ⟨q '' D, image_subset_iff.mpr ?_, hcount.image _, ?_⟩
  · intro z hz
    obtain ⟨w, hw, rfl⟩ := hd hz
    exact show q (s w) ∈ A by rwa [he]
  exact hqt ▸ image_closure_subset_closure_image hq (mem_image_of_mem q htD)

/-- The open fibres of a real function form a partition to which a star
selection applies. -/
theorem FunctionallyCountable.of_closed_cozero_starLindelof
    (h : ∀ U : Set X, IsCozero U → IsClosed U) (hs : StarCover.StarLindelof X) :
    FunctionallyCountable X := by
  intro f hf
  apply hs.countable_range
  refine IsLocallyConstant.iff_isOpen_fiber.mpr fun r ↦ ?_
  rw [← isClosed_compl_iff]
  have he : (f ⁻¹' {r})ᶜ = {x | f x - r ≠ 0} := by
    ext x
    simp [sub_eq_zero]
  rw [he]
  exact h _ (cozero_ne ⟨fun x ↦ f x - r, hf.sub continuous_const⟩)

namespace FSpace

open AbelianClopens

/-- In a countably tight space where cozero sets are closed, complements of
quasicomponents are closed, so components are open. -/
theorem openComponents_of_countablyTight_closed_cozero [CountablyTightSpace X]
    (h : ∀ U : Set X, IsCozero U → IsClosed U) : LocalHomotopy.OpenComponents X := by
  refine LocalHomotopy.components_iff.mpr fun x ↦ open_component ?_
  rw [← isClosed_compl_iff]
  refine isClosed_of_closure_subset fun y hy ↦ ?_
  obtain ⟨C, hC, hc, hcy⟩ := CountablyTightSpace.out _ _ hy
  have hex (z : C) : ∃ U : Set X, IsClopen U ∧ x ∉ U ∧ z.val ∈ U := by
    obtain ⟨V, hv, hx, hz⟩ : ∃ V : Set X, IsClopen V ∧ x ∈ V ∧ z.val ∉ V := by
      simpa [quasi] using hC z.property
    exact ⟨Vᶜ, hv.compl, fun h' ↦ h' hx, hz⟩
  choose U hu hx hz using hex
  have := hc.to_subtype
  have hd : IsClosed (⋃₀ range U) := h _ (isCozero_sUnion (countable_range U)
    (forall_mem_range.mpr fun z ↦ clopen_zero (hu z).compl))
  have hsub : C ⊆ ⋃₀ range U := fun z hzc ↦
    mem_sUnion.mpr ⟨_, mem_range_self (⟨z, hzc⟩ : C), hz _⟩
  obtain ⟨_, ⟨z, rfl⟩, hyz⟩ := mem_sUnion.mp (closure_minimal hsub hd hcy)
  exact fun hq ↦ hq (U z)ᶜ (hu z).compl (hx z) hyz

/-- Countable tightness makes components open in a pseudoradial F-space. -/
theorem openComponents_of_pseudoradial_tight [FSpace X] [RadialMore.Pseudo X]
    [CountablyTightSpace X] : LocalHomotopy.OpenComponents X :=
  openComponents_of_countablyTight_closed_cozero fun _ ↦ closed_of_pseudoradial

/-- Every continuous real image of a star-Lindelöf pseudoradial F-space is countable. -/
theorem functionallyCountable_of_pseudoradial_starLindelof [FSpace X] [RadialMore.Pseudo X]
    (hs : StarCover.StarLindelof X) : FunctionallyCountable X :=
  FunctionallyCountable.of_closed_cozero_starLindelof (fun _ ↦ closed_of_pseudoradial) hs

variable [FSpace X] [CoreCompactSpace X]

/-- At a boundary point outside a cozero set there is a closed subspace
mapping continuously onto βℕ, with all values attained already inside
the given neighbourhood of the point. -/
theorem surjection_in_nhds_of_coreCompact {C : Set X} (hC : IsCozero C)
    {x : X} (hx : x ∈ closure C) (hn : x ∉ C) {V : Set X} (hv : V ∈ 𝓝 x) :
    ∃ S : Set X, IsClosed S ∧ ∃ q : S → Ultrafilter ℕ, Continuous q ∧
      ∀ p, ∃ z : S, z.val ∈ V ∧ q z = p := by
  obtain ⟨U, hu, hxu, h⟩ := CoreCompactSpace.exists_wayBelowOpen (interior V)
    isOpen_interior x (mem_interior_iff_mem_nhds.mpr hv)
  have hn' : ¬ IsClosed ((Subtype.val : U → X) ⁻¹' C) := by
    intro hc
    have ha : (⟨x, hxu⟩ : U) ∈ closure ((Subtype.val : U → X) ⁻¹' C) := by
      refine closure_subtype.mpr (mem_closure_iff_nhds.mpr fun W hh ↦ ?_)
      obtain ⟨z, ⟨hz, hzU⟩, hzC⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hh (hu.mem_nhds hxu))
      exact ⟨z, hz, ⟨z, hzU⟩, hzC, rfl⟩
    rw [hc.closure_eq] at ha
    exact hn ha
  obtain ⟨u, hs⟩ := separated_sequence continuous_subtypeVal hC hn'
  let v := Subtype.val ∘ u
  obtain ⟨q, hq, he⟩ := ultrafilter_of_separated (u := v) hs
  refine ⟨closure (range v), isClosed_closure, q, hq, fun p ↦ ?_⟩
  obtain ⟨y, hy, hty⟩ := h.ultrafilter (p := p.map v)
    (show {n | v n ∈ U} ∈ p from mem_of_superset univ_mem fun n _ ↦ (u n).property)
  have ht : Tendsto v p (𝓝 y) := hty
  have hym : y ∈ closure (range v) := mem_closure_of_tendsto ht
    (Eventually.of_forall mem_range_self)
  exact ⟨⟨y, hym⟩, interior_subset hy, he _ p ht⟩

variable [CountablyTightSpace X]

/-- A nonclosed cozero set would give a map onto βℕ which transfers
countable tightness to βℕ. -/
theorem closed_of_coreCompact_tight {C : Set X} (hC : IsCozero C) : IsClosed C := by
  refine isClosed_of_closure_subset fun x hx ↦ ?_
  by_contra hn
  obtain ⟨V, hv, hxv, hw⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ x (mem_univ _)
  obtain ⟨S, hc, q, hq, hs⟩ := surjection_in_nhds_of_coreCompact hC hx hn (hv.mem_nhds hxv)
  have : ContainsBetaNat (Ultrafilter ℕ) := ⟨id, IsEmbedding.id⟩
  exact CompactHausdorff.containsBetaNat_not_countablyTight (hw.countablyTight_of_image hc hq hs)

/-- A core-compact F-space of countable tightness is basically disconnected. -/
theorem basicallyDisconnected_of_coreCompact_tight : BasicallyDisconnectedSpace X := by
  constructor
  intro C hC
  rw [(closed_of_coreCompact_tight hC).closure_eq]
  exact hC.isOpen

/-- Components of a core-compact F-space of countable tightness are open. -/
theorem openComponents_of_coreCompact_tight : LocalHomotopy.OpenComponents X :=
  openComponents_of_countablyTight_closed_cozero fun _ ↦ closed_of_coreCompact_tight

/-- Every continuous real image of a star-Lindelöf core-compact F-space
of countable tightness is countable. -/
theorem functionallyCountable_of_coreCompact_tight_starLindelof
    (hs : StarCover.StarLindelof X) : FunctionallyCountable X :=
  FunctionallyCountable.of_closed_cozero_starLindelof (fun _ ↦ closed_of_coreCompact_tight) hs

end FSpace

end TopologyByExample
