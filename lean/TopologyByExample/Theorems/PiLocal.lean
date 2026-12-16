/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.RadialMore
public import TopologyByExample.Theorems.Develop

/-!
# Compact neighbourhoods, local separation and countable spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace SeparationQuotient

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Compact neighbourhoods and separation of distinguishable points give complete regularity. -/
theorem completelyRegular_of_weak_r1 [WeaklyLocallyCompactSpace X] [R1Space X] :
    CompletelyRegularSpace X :=
  completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace

/-- Countable intersections describing point closures suffice in the presence of compact
neighbourhoods. -/
theorem first_of_weak_r1_gdelta [WeaklyLocallyCompactSpace X] [R1Space X] [GDeltaSpace X] :
    FirstCountableTopology X :=
  firstCountableTopology_of_regularSpace_of_isGδ_closure
    (fun _ ↦ GDeltaSpace.out isClosed_closure) fun x ↦
      let ⟨K, hK, hKx⟩ := exists_compact_mem_nhds x
      ⟨K, hKx, hK.isCountablyCompact⟩

/-- Pseudometrizable open neighbourhoods form a quasi-sober cover. -/
theorem quasiSober_of_local_pseudo [h : LocallyPseudoMetrizableSpace X] : QuasiSober X := by
  let S := {U : Set X | IsOpen U ∧ PseudoMetrizableSpace U}
  have : ∀ U : S, QuasiSober U := by
    intro U
    have := U.property.2
    infer_instance
  refine quasiSober_of_open_cover S (fun U ↦ U.property.1) (eq_univ_of_forall fun x ↦ ?_)
  obtain ⟨s, hs, ht⟩ := h.out x
  obtain ⟨U, hUs, ho, hxu⟩ := mem_nhds_iff.mp hs
  exact mem_sUnion.mpr ⟨U, ⟨ho, (IsEmbedding.inclusion hUs).isInducing.pseudoMetrizableSpace⟩, hxu⟩

/-- The fibres of the Kolmogorov quotient give a countable closed partition. -/
theorem not_sigma_of_countable [Countable X] [R0Space X] (h : ¬ IndiscreteTopology X) :
    ¬ RadialMore.SigmaConnected X := by
  intro hs
  have : Countable (SeparationQuotient X) := surjective_mk.countable
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat (SeparationQuotient X)
  have : T1Space (SeparationQuotient X) := SeparationQuotient.t1Space_iff.mpr inferInstance
  have hc (n : ℕ) : IsClosed {x : X | f (mk x) = n} :=
    ((finite_singleton n).preimage hf.injOn).isClosed.preimage continuous_mk
  apply h
  exact IndiscreteTopology.of_forall_inseparable fun x y ↦
    mk_eq_mk.mp (hf (hs.out (f ∘ mk) hc x y))

/-- Enumerate pairs of points and basic neighbourhoods, excluding the point closure from
all other members at the corresponding level. -/
theorem developable_of_countable [SecondCountableTopology X] [Countable X] [R0Space X] :
    Develop.Developable X := by
  classical
  cases isEmpty_or_nonempty X with
  | inl h => exact ⟨fun _ _ ↦ univ, fun _ x ↦ isEmptyElim x, fun x ↦ isEmptyElim x⟩
  | inr h =>
    obtain ⟨B, hc, -, hb⟩ := exists_countable_basis X
    have := hc.to_subtype
    let I := {p : X × B // p.1 ∈ p.2.val}
    have : Nonempty I := by
      obtain ⟨x⟩ := h
      obtain ⟨U, hu, hx, -⟩ := hb.mem_nhds_iff.mp (univ_mem (f := 𝓝 x))
      exact ⟨⟨(x, ⟨U, hu⟩), hx⟩⟩
    obtain ⟨e, he⟩ := exists_surjective_nat I
    let V (p : I) (y : X) := if y ∈ p.val.2.val then p.val.2.val else (closure {p.val.1})ᶜ
    refine ⟨fun n ↦ V (e n), fun n y ↦ ?_, fun x U hu ↦ ?_⟩
    · dsimp only [V]
      split
      · exact ⟨hb.isOpen (e n).val.2.property, by assumption⟩
      · rename_i hy
        refine ⟨isClosed_closure.isOpen_compl, fun hcl ↦ hy ?_⟩
        exact (specializes_iff_mem_closure.mpr hcl).symm.mem_open
          (hb.isOpen (e n).val.2.property) (e n).property
    · obtain ⟨W, hw, hx, hs⟩ := hb.mem_nhds_iff.mp hu
      obtain ⟨n, hn⟩ := he ⟨(x, ⟨W, hw⟩), hx⟩
      refine ⟨n, fun y ↦ ?_⟩
      dsimp only
      rw [hn]
      simp only [V]
      split
      · exact fun _ ↦ hs
      · exact fun h ↦ (h (subset_closure rfl)).elim

end TopologyByExample
