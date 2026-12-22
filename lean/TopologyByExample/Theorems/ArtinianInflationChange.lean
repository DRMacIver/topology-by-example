/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianInflationSeparation
public import TopologyByExample.Theorems.ArtinianInflationActions

/-!
# Enlargement above the continuum at bounded weight

If an Artinian space has at most continuum many distinct least
neighbourhoods but more than continuum many points, some fibre of the
Kolmogorov quotient has size strictly greater than the continuum. Replace
all fibres of that one size by a new larger size.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function
open Cardinal hiding univ

namespace TopologyByExample.IndiscreteFibres

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {m : X → Cardinal.{u}} {p : Y → X}

/-- The spaces have the same Kolmogorov quotient up to homeomorphism,
and agree on the listed tests involving the sizes of its fibres. -/
structure Agreement (Y Z : Type u) [TopologicalSpace Y] [TopologicalSpace Z] : Prop where
  /-- The base spaces are homeomorphic. -/
  quotient : Nonempty (SeparationQuotient Y ≃ₜ SeparationQuotient Z)
  /-- Agreement on local injective path connectedness. -/
  paths : LocallyInjectivelyPathConnectedSpace Y ↔ LocallyInjectivelyPathConnectedSpace Z
  /-- Agreement on the existence of an isolated point. -/
  isolated : HasIsolatedPoint Y ↔ HasIsolatedPoint Z
  /-- Agreement on the existence of a closed point. -/
  closed : HasClosedPoint Y ↔ HasClosedPoint Z
  /-- Agreement on the existence of a cut point. -/
  cut : HasCutPoint Y ↔ HasCutPoint Z
  /-- Agreement on the homeomorphism fixed-point property. -/
  fixed : HomeomorphismFixedPointProperty Y ↔ HomeomorphismFixedPointProperty Z
  /-- Agreement on homogeneity. -/
  homogeneous : HomogeneousSpace Y ↔ HomogeneousSpace Z
  /-- Agreement on the D-space property. -/
  dSpace : VanDouwenDSpace Y ↔ VanDouwenDSpace Z
  /-- Agreement on collectionwise Hausdorffness. -/
  cwh : CollectionwiseHausdorffSpace Y ↔ CollectionwiseHausdorffSpace Z
  /-- Agreement on pseudonormality. -/
  pseudo : PseudonormalSpace Y ↔ PseudonormalSpace Z
  /-- Agreement on local finiteness. -/
  locallyFinite : LocallyFiniteSpace Y ↔ LocallyFiniteSpace Z
  /-- Agreement on local countability. -/
  locallyCountable : LocallyCountableSpace Y ↔ LocallyCountableSpace Z

/-- Two assignments with the same equality pattern, singleton, finiteness,
countability and continuum tests agree on all these properties. -/
theorem agreement [T0Space X] [ArtinianSpace X] (h : IndiscreteFibres m p)
    {Z : Type u} [TopologicalSpace Z] {n : X → Cardinal.{u}} {q : Z → X}
    (k : IndiscreteFibres n q) (he : ∀ x z, m x = m z ↔ n x = n z)
    (hs : ∀ x, m x = 1 ↔ n x = 1) (hf : ∀ x, m x < ℵ₀ ↔ n x < ℵ₀)
    (hc : ∀ x, m x ≤ ℵ₀ ↔ n x ≤ ℵ₀) (hb : ∀ x, m x < 𝔠 ↔ n x < 𝔠) :
    Agreement Y Z := by
  obtain ⟨hfix, hhom⟩ := h.change_sizes k hs he
  exact {
    quotient := ⟨h.quotientHomeomorph.trans k.quotientHomeomorph.symm⟩
    paths := by simp only [h.local_paths_iff, k.local_paths_iff, hb, hs]
    isolated := by simp only [h.endpoints.1, k.endpoints.1, hs]
    closed := by simp only [h.endpoints.2, k.endpoints.2, hs]
    cut := by simp only [h.cut_iff, k.cut_iff, hs]
    fixed := hfix
    homogeneous := hhom
    dSpace := by simp only [h.dSpace_iff, k.dSpace_iff, hs]
    cwh := by simp only [h.collectionwiseHausdorff_iff, k.collectionwiseHausdorff_iff, hs]
    pseudo := by simp only [h.pseudonormal_iff, k.pseudonormal_iff, hc]
    locallyFinite := by simp only [h.locallyFinite_iff, k.locallyFinite_iff, hf]
    locallyCountable := by simp only [h.locallyCountable_iff, k.locallyCountable_iff, hc]
  }

/-- Increase the size of an Artinian space above the continuum while
keeping its quotient and its fibre-dependent properties. -/
theorem enlarge [ArtinianSpace Y] [WeightAtMostContinuum Y]
    (hy : 𝔠 < #Y) {κ : Cardinal.{u}} (hk : #Y < κ) :
    ∃ (Z : Type u) (_ : TopologicalSpace Z), #Z = κ ∧ ArtinianSpace Z ∧
      WeightAtMostContinuum Z ∧ Agreement Y Z := by
  classical
  let m (x : SeparationQuotient Y) := #{y : Y // SeparationQuotient.mk y = x}
  have h : IndiscreteFibres m (SeparationQuotient.mk : Y → SeparationQuotient Y) := quotient Y
  have : ArtinianSpace (SeparationQuotient Y) := h.artinian_iff.mp inferInstance
  have : AlexandrovDiscrete (SeparationQuotient Y) := ArtinianSpace.alexandrov
  have hw := h.weight_iff.mp inferInstance
  obtain ⟨a, ha⟩ : ∃ a, 𝔠 < m a := by
    by_contra! hn
    exact hy.not_ge ((h.cardinality_le aleph0_le_continuum).mpr ⟨hw, hn⟩)
  let n (x : SeparationQuotient Y) := if m x = m a then κ else m x
  have hl := hy.trans hk
  have hu (x) : m x < κ := (h.fibre_le x).trans_lt hk
  have hn (x) : 0 < n x := by
    dsimp [n]
    split
    · exact (h.positive x).trans (hu x)
    · exact h.positive x
  obtain ⟨Z, t, q, k⟩ := exists_with_sizes n hn
  have hsize : #Z = κ := by
    refine le_antisymm ((k.cardinality_le (aleph0_le_continuum.trans hl.le)).mpr
      ⟨hw.trans hl.le, fun x ↦ ?_⟩) ?_
    · dsimp [n]
      split
      · exact le_rfl
      · exact (hu x).le
    · simpa [n] using k.fibre_le a
  refine ⟨Z, t, hsize, k.artinian_iff.mpr inferInstance, k.weight_iff.mpr hw,
    h.agreement k ?_ ?_ ?_ ?_ ?_⟩
  · intro x z
    dsimp [n]
    split <;> split <;> rename_i hx hz
    · exact iff_of_true (hx.trans hz.symm) rfl
    · exact iff_of_false (fun e ↦ hz (e.symm.trans hx)) (hu z).ne'
    · exact iff_of_false (fun e ↦ hx (e.trans hz)) (hu x).ne
    · exact Iff.rfl
  · intro x
    dsimp [n]
    split
    · rename_i he
      rw [he]
      have hb : 1 < (𝔠 : Cardinal.{u}) := one_lt_aleph0.trans_le aleph0_le_continuum
      exact iff_of_false (hb.trans ha).ne' (hb.trans hl).ne'
    · exact Iff.rfl
  · intro x
    dsimp [n]
    split
    · rename_i he
      rw [he]
      exact iff_of_false (aleph0_le_continuum.trans ha.le).not_gt
        (aleph0_le_continuum.trans hl.le).not_gt
    · exact Iff.rfl
  · intro x
    dsimp [n]
    split
    · rename_i he
      rw [he]
      exact iff_of_false (aleph0_le_continuum.trans_lt ha).not_ge
        (aleph0_le_continuum.trans_lt hl).not_ge
    · exact Iff.rfl
  · intro x
    dsimp [n]
    split
    · rename_i he
      rw [he]
      exact iff_of_false ha.not_gt hl.not_gt
    · exact Iff.rfl

end TopologyByExample.IndiscreteFibres
