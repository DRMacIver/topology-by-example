/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.VanKampenLocalSystem

/-!
# The action on a covering space defined by discrete transitions

The bundle given by left translations of a discrete group admits the commuting
action by right translations. With inverse in the right translation, the result
is a left action by the original group, and its orbit map is the bundle map.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.FinitePoset.DiscreteTransitionSystem

universe u v w

variable {X : Type u} [TopologicalSpace X] {ι : Type v} {G : Type w} [Group G]
  [TopologicalSpace G] [DiscreteTopology G] (T : DiscreteTransitionSystem X ι G)

/-- The fiber coordinate in the chart preferred at the basepoint of the element. -/
def fiberValue (e : T.bundle.TotalSpace) : G := e.snd

/-- Deck transformations act by right translation by the inverse. -/
@[instance_reducible]
def deckAction : MulAction G T.bundle.TotalSpace where
  smul g e := ⟨e.proj, T.fiberValue e * g⁻¹⟩
  one_smul e := by
    change (⟨e.proj, T.fiberValue e * (1 : G)⁻¹⟩ : T.bundle.TotalSpace) = e
    rw [inv_one, mul_one]
    rfl
  mul_smul g h e := by
    change (⟨e.proj, T.fiberValue e * (g * h)⁻¹⟩ : T.bundle.TotalSpace) =
      ⟨e.proj, T.fiberValue e * h⁻¹ * g⁻¹⟩
    simp [mul_inv_rev, mul_assoc]

section

/-- The action used when proving regularity of the projection. -/
local instance : MulAction G T.bundle.TotalSpace := T.deckAction

@[simp]
theorem proj_smul (g : G) (e : T.bundle.TotalSpace) : T.bundle.proj (g • e) = T.bundle.proj e :=
  rfl

private theorem localTriv_deck (i : ι) (g : G) (e : T.bundle.TotalSpace) :
    T.bundle.localTriv i (g • e) =
      ((T.bundle.localTriv i e).1, (T.bundle.localTriv i e).2 * g⁻¹) := by
  let a := T.transition (T.index e.proj) i e.proj
  change (e.proj, a * (T.fiberValue e * g⁻¹)) = (e.proj, (a * T.fiberValue e) * g⁻¹)
  rw [mul_assoc]

/-- Projection realizes the total space as a regular covering by the discrete deck group. -/
theorem isQuotientCoveringMap_bundle : IsQuotientCoveringMap T.bundle.proj G where
  toIsQuotientMap := T.isCoveringMap_bundle.isQuotientMap (fun x ↦ ⟨⟨x, (1 : G)⟩, rfl⟩)
  continuous_const_smul g := by
    refine continuous_iff_continuousAt.mpr fun e ↦ ?_
    let L := T.bundle.localTrivAt (T.bundle.proj e)
    have hs : e ∈ L.source := T.mem_chart_index e.proj
    apply (L.toOpenPartialHomeomorph.continuousAt_iff_continuousAt_comp_left
      (f := fun z ↦ g • z) (show L.source ∈ 𝓝 e from L.open_source.mem_nhds hs)).mpr
    have hM : Continuous (fun a : G ↦ a * g⁻¹) := continuous_of_discreteTopology
    have hR : Continuous (fun q : X × G ↦ (q.1, q.2 * g⁻¹)) :=
      continuous_fst.prodMk (hM.comp continuous_snd)
    have hp := hR.continuousAt.comp (L.continuousOn.continuousAt (L.open_source.mem_nhds hs))
    exact hp.congr_of_eventuallyEq (Filter.Eventually.of_forall fun z ↦ T.localTriv_deck _ g z)
  apply_eq_iff_mem_orbit := by
    rintro ⟨x, a⟩ ⟨y, b⟩
    constructor
    · intro h
      change x = y at h
      subst y
      let a' : G := a
      let b' : G := b
      refine ⟨a'⁻¹ * b', ?_⟩
      change (⟨x, b' * (a'⁻¹ * b')⁻¹⟩ : T.bundle.TotalSpace) = ⟨x, a'⟩
      simp [mul_inv_rev]
    · rintro ⟨g, h⟩
      exact (congrArg T.bundle.proj h).symm
  disjoint e := by
    let L := T.bundle.localTrivAt (T.bundle.proj e)
    let U := L.source ∩ L ⁻¹' (univ ×ˢ {(L e).2})
    have hs : e ∈ L.source := T.mem_chart_index e.proj
    have hU : IsOpen U :=
      (continuousOn_open_iff L.open_source).mp L.continuousOn _
        (isOpen_univ.prod (isOpen_discrete _))
    refine ⟨U, hU.mem_nhds ⟨hs, mem_univ _, rfl⟩, fun g hg ↦ ?_⟩
    obtain ⟨_, ⟨z, hz, rfl⟩, hz'⟩ := hg
    have h₁ : (L z).2 = (L e).2 := hz.2.2
    have h₂ : (L (g • z)).2 = (L e).2 := hz'.2.2
    have h₃ : (L (g • z)).2 = (L z).2 * g⁻¹ :=
      congrArg Prod.snd (T.localTriv_deck _ g z)
    rw [h₃, h₁] at h₂
    exact inv_eq_one.mp (mul_left_cancel (h₂.trans (mul_one _).symm))

end

end TopologyByExample.FinitePoset.DiscreteTransitionSystem
