/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EventualSigns
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
import TopologyByExample.Theorems.ConnectednessExtremes
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Distinct finite multiplicities on the Kolmogorov quotient of eventual signs

The repeated points keep the same homotopy type and force every
homeomorphism to preserve each inseparability class.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function Topology

namespace TopologyByExample.RepeatedSigns

open CWComplexes

/-- Identify the indistinguishable eventual sign patterns. -/
abbrev Base := SeparationQuotient EventualSigns.Space

theorem countable_base : Countable Base := by
  have := EventualSigns.countable
  exact SeparationQuotient.surjective_mk.countable

attribute [local instance] countable_base

/-- The number of extra copies of each point. -/
def code : Base → ℕ := (Countable.exists_injective_nat Base).choose

theorem code_injective : Injective code := (Countable.exists_injective_nat Base).choose_spec

/-- Give each point of the quotient a distinct positive finite multiplicity. -/
structure Space where
  /-- The underlying point of the quotient. -/
  point : Base
  /-- An index among its copies. -/
  index : Fin (code point + 1)

instance : TopologicalSpace Space := TopologicalSpace.induced Space.point inferInstance

private theorem inducing : IsInducing Space.point := ⟨rfl⟩

private theorem onto : Surjective Space.point := fun b ↦ ⟨⟨b, 0⟩, rfl⟩

/-- Each point has a first copy. -/
theorem nonempty : Nonempty Space := by
  obtain ⟨s⟩ := EventualSigns.nonempty
  exact ⟨⟨SeparationQuotient.mk s, 0⟩⟩

/-- Lift a common specialization of two quotient points to any copy. -/
theorem ultraconnected : UltraconnectedSpace Space := by
  have := EventualSigns.ultraconnected
  have : UltraconnectedSpace Base :=
    ultraconnectedSpace_of_surjective SeparationQuotient.surjective_mk
      SeparationQuotient.continuous_mk
  apply ultraconnectedSpace_iff_exists_specializes.mpr
  intro p q
  obtain ⟨b, hp, hq⟩ := UltraconnectedSpace.exists_specializes p.point q.point
  exact ⟨⟨b, 0⟩, inducing.specializes_iff.mp hp, inducing.specializes_iff.mp hq⟩

private def inducedEquiv {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hi : IsInducing f) (hs : Surjective f) :
    ContinuousMap.HomotopyEquiv X Y := by
  let g := surjInv hs
  have he : f ∘ g = id := funext (surjInv_eq hs)
  have hg : Continuous g := hi.continuous_iff.mpr (he.symm ▸ continuous_id)
  let q : C(X, Y) := ⟨f, hi.continuous⟩
  let i : C(Y, X) := ⟨g, hg⟩
  refine ⟨q, i, ?_, ?_⟩
  · apply SpecializationContractions.homotopic_of_specializes
    intro x
    apply hi.specializes_iff.mp
    change f (g (f x)) ⤳ f x
    rw [show f (g (f x)) = f x from surjInv_eq hs (f x)]
  · rw [show q.comp i = ContinuousMap.id Y from ContinuousMap.ext (surjInv_eq hs)]

private def equiv : ContinuousMap.HomotopyEquiv Space EventualSigns.Space :=
  (inducedEquiv inducing onto).trans
    (inducedEquiv SeparationQuotient.isInducing_mk SeparationQuotient.surjective_mk).symm

/-- Changing the multiplicities preserves asphericity. -/
theorem aspherical : AsphericalSpace Space :=
  (asphericalSpace_iff_of_homotopyEquiv equiv).mpr EventualSigns.aspherical

/-- The sign change still supplies torsion in the fundamental group. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space :=
  fun h ↦ EventualSigns.not_torsionFreeFundamentalGroup
    ((torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv equiv).mp h)

private theorem same_point {p q : Space} :
    Inseparable p q ↔ p.point = q.point :=
  inducing.inseparable_iff.symm.trans inseparable_iff_eq

private def copies (p : Space) :
    Fin (code p.point + 1) ≃ ↥{z : Space | Inseparable z p} := by
  refine Equiv.ofBijective (fun i ↦ ⟨⟨p.point, i⟩, same_point.mpr rfl⟩) ⟨?_, ?_⟩
  · intro i j h
    exact Fin.ext (congrArg (fun z : Space ↦ z.index.val) (congrArg Subtype.val h))
  · rintro ⟨⟨b, i⟩, h⟩
    have he : b = p.point := same_point.mp h
    subst b
    exact ⟨i, rfl⟩

/-- Homeomorphisms preserve the size of each inseparability class,
which determines its point in the quotient. -/
theorem preserves_class (e : Space ≃ₜ Space) (p : Space) : Inseparable (e p) p := by
  let d : ↥{z : Space | Inseparable z p} ≃ ↥{z : Space | Inseparable z (e p)} :=
    e.toEquiv.subtypeEquiv fun _ ↦ e.isInducing.inseparable_iff.symm
  have he := Fintype.card_congr ((copies p).trans (d.trans (copies (e p)).symm))
  apply same_point.mpr
  apply code_injective
  simpa using he.symm

/-- In the compact-open topology all homeomorphisms are inseparable from
the identity, so both operations are continuous. -/
theorem compactOpen : CompactOpenHomeoGroup Space := by
  let : TopologicalSpace (Space ≃ₜ Space) := compactOpenHomeoTopology Space
  have test {T : Type} [TopologicalSpace T] (f : T → Space ≃ₜ Space) : Continuous f := by
    apply continuous_induced_rng.mpr
    refine (continuous_congr_of_inseparable (g := fun _ ↦ ContinuousMap.id Space) ?_).mpr
      continuous_const
    exact fun t ↦ ContinuousMap.inseparable_coe.mp (inseparable_pi.mpr (preserves_class (f t)))
  exact ⟨test _, test _⟩

end TopologyByExample.RepeatedSigns
