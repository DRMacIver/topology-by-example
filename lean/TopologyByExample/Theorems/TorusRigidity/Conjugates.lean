/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusRigidity.Pullback
public import TopologyByExample.Theorems.TorusRigidity.LiftedLoops

/-!
# Finite conjugacy classes in deck groups

For a regular covering of a space with a compact transitive group of symmetries,
consider the possible endpoints of all translates of a given loop, lifted from
a variable initial point. Any prescribed deck transformation either occurs over
every initial point or over none. Over a single initial point compactness and the
discreteness of the fibre allow only finitely many endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function Topology

namespace TopologyByExample.TorusRigidity

variable {X E Γ : Type*} [TopologicalSpace X] [T2Space X]
    [TopologicalSpace E] [PathConnectedSpace E] [Group Γ] [MulAction Γ E] {p : E → X}

/-- The deck group of a path-connected regular covering over a transitive compact group
space has finite conjugacy classes. -/
theorem finite_conjugates (G : Type*) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [MulAction G X] [ContinuousSMul G X] [MulAction.IsPretransitive G X]
    (hp : IsQuotientCoveringMap p Γ) (s : Γ) :
    (range fun k : Γ ↦ k * s * k⁻¹).Finite := by
  obtain ⟨e⟩ := (inferInstance : Nonempty E)
  let Z := {z : G × E // z.1 • p e = p z.2}
  let q (z : Z) := z.val.2
  have hq : Continuous q := continuous_subtypeVal.snd
  obtain ⟨ho, hc⟩ := pullback_orbit G (p e) hp.continuous
  obtain ⟨F, hF, h₁⟩ := exists_endpoint G hp e s
  let L := {g : G // g • p e = p e}
  have : CompactSpace L := isCompact_iff_compactSpace.mp
    (isClosed_eq (continuous_id.smul continuous_const) continuous_const).isCompact
  let j (g : L) : Z := ⟨(g.val, e), g.property⟩
  have hj : Continuous j := (continuous_subtypeVal.prodMk continuous_const).subtype_mk _
  have hfin : (range (F ∘ j)).Finite := by
    have hcov : IsCoveringMap p := hp.isCoveringMap
    have hd : IsDiscrete (p ⁻¹' {p e}) := ⟨(hcov (p e)).1⟩
    exact (isCompact_range (F.continuous.comp hj)).finite
      (hd.mono (range_subset_iff.mpr fun g ↦ hF (j g)))
  have := hp.isCancelSMul
  apply Set.Finite.of_finite_image (f := fun d : Γ ↦ d • e) _ (fun _ _ _ _ h ↦
    IsCancelSMul.right_cancel _ _ e h)
  apply hfin.subset
  rintro _ ⟨_, ⟨k, rfl⟩, rfl⟩
  let d := k * s * k⁻¹
  let A := {z : Z | F z = d • q z}
  have hd : Continuous fun z ↦ d • q z := (hp.continuous_const_smul d).comp hq
  have he : p ∘ F = p ∘ (fun z ↦ d • q z) :=
    funext fun z ↦ (hF z).trans (hp.map_smul d).symm
  have ha : IsClopen A :=
    ⟨hp.isCoveringMap.isSeparatedMap.isClosed_eqLocus F.continuous hd he,
      hp.isCoveringMap.isLocalHomeomorph.isLocallyInjective.isOpen_eqLocus F.continuous hd he⟩
  let z : Z := ⟨(1, k • e), (one_smul G (p e)).trans (hp.map_smul k).symm⟩
  have hz : z ∈ A := by
    change F z = (k * s * k⁻¹) • (k • e)
    rw [h₁ k z rfl, mul_smul, inv_smul_smul, mul_smul]
  have hall : q '' A = univ :=
    IsClopen.eq_univ ⟨hc _ ha.1, ho _ ha.2⟩ ⟨_, z, hz, rfl⟩
  obtain ⟨⟨⟨g, u⟩, hg⟩, h, hu⟩ := (show e ∈ q '' A by rw [hall]; trivial)
  change u = e at hu
  subst u
  exact ⟨⟨g, hg⟩, h⟩

end TopologyByExample.TorusRigidity
