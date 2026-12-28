/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderDuality.Aspherical
public import TopologyByExample.Theorems.OrderDuality.Deck
public import TopologyByExample.Slices.FiniteT0.PromotedCorePart01
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A finite incidence criterion for asphericity in dimension three

For a finite poset with infinite one-ended fundamental group, check the
incidence and link hypotheses on the base alone. Lifting them produces
a locally finite simply connected order complex in which integral cycles
bound in every positive degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.FinitePoset.Dual

open TopologyByExample.FiniteT0.Lefschetz (Chain)

universe u

theorem alexandrov_of_finite_open {E : Type*} [TopologicalSpace E]
    (small : ∀ x : E, ∃ V : Set E, IsOpen V ∧ x ∈ V ∧ V.Finite) : AlexandrovDiscrete E where
  isOpen_sInter S hs := by
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨V, ho, hv, fin⟩ := small x
    have : Finite V := fin.to_subtype
    have sub : IsOpen ((Subtype.val : V → E) ⁻¹' ⋂₀ S) := by
      rw [Set.preimage_sInter]
      exact isOpen_iInter fun t ↦ isOpen_iInter fun ht ↦
        (hs t ht).preimage continuous_subtypeVal
    have op := ho.isOpenMap_subtypeVal _ sub
    exact Filter.mem_of_superset (op.mem_nhds ⟨⟨x, hv⟩, hx, rfl⟩) (image_preimage_subset _ _)

variable {Q : Type u} [PartialOrder Q] [TopologicalSpace Q] [Topology.IsUpperSet Q]
  [Finite Q] [T0Space Q] [PathConnectedSpace Q]

/-- The only infinite input is the condition on almost invariant functions on
the fundamental group. All the combinatorial hypotheses refer to the base. -/
theorem aspherical_of_links (o : Q) [Infinite (FundamentalGroup Q o)]
    (ends : ∀ u : FundamentalGroup Q o → ℤ,
      (∀ h, {g | u g ≠ u (g * h)}.Finite) → ∃ k, {g | u g ≠ k}.Finite)
    (height : FiniteT0.NoSpecializationChain Q 4)
    (D : Chambers Q (Chain Q 4) (Chain Q 3)) (d : D.Genuine) (links : D.Links)
    (sgn : Chain Q 4 → ℤ) (unit : ∀ t, sgn t * sgn t = 1)
    (opp : ∀ r, incidence r (D.left r) * sgn (D.left r) =
      -(incidence r (D.right r) * sgn (D.right r)))
    (solved : ∀ x : Q, LinkCheck.Resolved x) : AsphericalSpace Q := by
  let A := regularUniversalCoverOfFiniteT0 o
  let E := A.TotalSpace
  have hp := A.isQuotientCoveringMap
  have inj : ∀ y, ∃ V ∈ 𝓝 y, InjOn A.proj V := by
    intro y
    obtain ⟨V, ho, hy, hi⟩ := hp.isCoveringMap.isLocalHomeomorph.isLocallyInjective y
    exact ⟨V, ho.mem_nhds hy, hi⟩
  have small := exists_finite_open_of_locallyInjective inj
  have : T0Space E := t0Space_of_locallyInjective hp.continuous inj
  have : AlexandrovDiscrete E := alexandrov_of_finite_open small
  have : SimplyConnectedSpace E := A.simplyConnectedSpace
  let : PartialOrder E := specializationOrder E
  have : Topology.IsUpperSet E := FiniteT0.isUpperSet_specializationOrder E
  let h : OrderCover A.proj := OrderCover.regular hp
  obtain ⟨U, L⟩ := h.lift_chambers d
  let O := L.orientation sgn unit opp
  let data : ThreeCover E (FundamentalGroup Q o) := {
    small := small
    height := height.of_locallyInjective hp.continuous inj
    facets := U
    links := L.links d links
    orient := O
    deck := deck hp L.genuine
    localExact := fun z hz x ↦ L.genuine.local_exact O x (h.lift_resolved x (solved _)) z hz }
  exact data.aspherical hp.isCoveringMap hp.surjective ends

assert_standard_axioms aspherical_of_links

end TopologyByExample.FinitePoset.Dual
