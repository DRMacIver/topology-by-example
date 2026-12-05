/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedCompletePieces

/-!
# Actual coloring obstructions in the padded complete pieces

Every finite-puncture binary core coloring selects a parametrized Cantor
witness. Its raw seed avoids the removed labels, so a continuous coloring
of the punctured padded piece would restrict to the prohibited coloring of
the whole raw seed.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.Conj5Complete

open Conj5Carrier Conj5ThinSeed MetricAmalgam

/-- All parametrized Cantor pieces in the actual CH carrier. -/
abbrev Index (hCH : continuum.{0} = aleph 1) (d : StripData) :=
  Parametrization d Conj5Carrier.core.points (constructedSet hCH)

/-- Every nonconstant coloring has an actual obstructing padded complete piece. -/
theorem exists_obstructing_piece (hCH : continuum.{0} = aleph 1) (d : StripData)
    (Q : Set (Conj5CompletePieces.Core Conj5Carrier.core.points)) (hQ : Q.Finite)
    (χ : Conj5CompletePieces.Core Conj5Carrier.core.points → Bool)
    (hχ : ∃ k ∉ Q, ∃ l ∉ Q, χ k ≠ χ l) :
    ∃ P : Index hCH d,
      ObstructsColor (fun P : Index hCH d ↦ Conj5CompletePieces.port P)
        (fun P ↦ Conj5CompletePieces.isometry_port P) P Q χ := by
  classical
  let Q₀ : Set Conj5Carrier.core.points := DiscreteCore.mk ⁻¹' Q
  have hQ₀ : Q₀.Finite := hQ.preimage (by
    intro x _ y _ he
    exact congrArg DiscreteCore.val he)
  have hχ₀ : ∃ k ∉ Q₀, ∃ l ∉ Q₀, χ ⟨k⟩ ≠ χ ⟨l⟩ := by
    obtain ⟨k, hk, l, hl, hkl⟩ := hχ
    exact ⟨k.val, hk, l.val, hl, hkl⟩
  obtain ⟨c, hcQ, hcχ⟩ := exists_coloring_of_bool Q₀ hQ₀ (fun k ↦ χ ⟨k⟩) hχ₀
  obtain ⟨P, hPQ, hobs⟩ := exists_obstructing_seed hCH d c
  have hQL : ∀ k ∈ Q, k.val ∉ P.labels := by
    intro k hk hkL
    apply hPQ.notMem_of_mem_left hkL
    rw [hcQ]
    exact ⟨k.val, hk, rfl⟩
  have hinc (x : d.Space) : Conj5CompletePieces.inclusion P x ∉
      Conj5CompletePieces.port P '' Q := by
    rintro ⟨⟨k⟩, hk, he⟩
    have hnot := hQL ⟨k⟩ hk
    change Padding.port P.labels (Conj5CompletePieces.normalizedPort P) ⟨k⟩ =
      UnitSum.inl ((Conj5CompletePieces.normalizedHomeomorph P).symm x) at he
    rw [Padding.port_notMem _ _ _ hnot] at he
    cases congrArg (fun z : Conj5CompletePieces.Space P ↦ z.val) he
  refine ⟨P, ?_⟩
  intro f hf hext
  let into : d.Space → ↥((Conj5CompletePieces.port P '' Q)ᶜ) :=
    fun x ↦ ⟨Conj5CompletePieces.inclusion P x, hinc x⟩
  have hinto : Continuous into := (Conj5CompletePieces.continuous_inclusion P).subtype_mk _
  apply hobs
  refine ⟨f ∘ into, hf.comp hinto, ?_⟩
  intro n
  obtain ⟨k, hk⟩ : d.boundaryPort n ∈ range P.port :=
    P.range_port.symm ▸ mem_range_self n
  have hkQ : (DiscreteCore.mk k.val) ∉ Q := fun h ↦ hQL ⟨k.val⟩ h k.property
  have hport : Conj5CompletePieces.port P ⟨k.val⟩ =
      Conj5CompletePieces.inclusion P (d.boundaryPort n) :=
    (Conj5CompletePieces.port_eq_inclusion P k).trans
      (congrArg (Conj5CompletePieces.inclusion P) hk)
  have hfport : f (into (d.boundaryPort n)) = χ ⟨k.val⟩ := by
    have he := hext ⟨⟨k.val⟩, hkQ⟩
    convert he using 1
    congr 1
    exact Subtype.ext hport.symm
  have hmap : (P.map (d.boundaryPort n)).val = k.val.val := by
    rw [← hk]
    exact P.map_port k
  change f (into (d.boundaryPort n)) = coreColor c (P.map (d.boundaryPort n)).val
  rw [hfport, hmap]
  exact (hcχ k.val hkQ).symm

/-- There is at least one parametrized piece in the actual family. -/
theorem nonempty_index (hCH : continuum.{0} = aleph 1) (d : StripData) :
    Nonempty (Index hCH d) := by
  let c := Classical.choice (nonempty_coloring Conj5Carrier.core)
  obtain ⟨P, _, _⟩ := exists_obstructing_seed hCH d c
  exact ⟨P⟩

end TopologyByExample.Conj5Complete
