/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.MetricSpace.Perfect
public import TopologyByExample.Operators.Product
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle04
public import TopologyByExample.Theorems.Polish.Bundle09

/-!
# `TopologyByExample.Spaces.Polish.Bundle10`

Consolidated from 3 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.GenericLuzinSpace
section _Consolidated_001

/-!
# The generic Luzin subset of the real line

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample
namespace LuzinGeneric

/-- The real construction starts with a fixed countable dense seed. -/
def realSeed : Set ℝ := range (fun q : ℚ ↦ (q : ℝ))

/-- The seed is countable. -/
theorem realSeed_countable : realSeed.Countable := countable_range _

/-- The seed is dense. -/
theorem realSeed_dense : Dense realSeed := Rat.denseRange_cast

/-- The real subset obtained from the persistent-cover recursion under CH. -/
def constructedRealSet (hCH : continuum.{0} = aleph 1) : Set ℝ :=
  let F := (LuzinCH.exists_enumeration (X := ℝ) hCH).choose
  let V := (exists_openSequences_enumeration (Y := ℝ) hCH).choose
  realSeed ∪ range (fun a ↦ (stages realSeed realSeed_countable realSeed_dense F V a).point)

/-- The directly constructed real subset is Luzin. -/
theorem constructedRealSet_isLuzin (hCH : continuum.{0} = aleph 1) :
    IsLuzinSet (constructedRealSet hCH) :=
  stages_isLuzinSet realSeed realSeed_countable realSeed_dense _
    (LuzinCH.exists_enumeration hCH).choose_spec _

/-- Every sequence of countable open omega-covers admits a diagonal omega-cover selection. -/
theorem constructedRealSet_selection (hCH : continuum.{0} = aleph 1)
    (W : OpenSequences ℝ)
    (hW : ∀ n, OmegaCovers (fun k ↦ (W n k : Set ℝ)) (constructedRealSet hCH)) :
    ∃ k : ℕ → ℕ, OmegaCovers (fun n ↦ (W n (k n) : Set ℝ)) (constructedRealSet hCH) :=
  stages_selection realSeed realSeed_countable realSeed_dense _ _
    (exists_openSequences_enumeration hCH).choose_spec W hW

end LuzinGeneric

/-- The generic Luzin set, defined by its CH construction. -/
def genericLuzinSet : Set ℝ := by
  classical
  exact if h : continuum.{0} = aleph 1 then LuzinGeneric.constructedRealSet h else ∅

/-- The generic Luzin subspace of the real line. -/
abbrev GenericLuzinSpace := genericLuzinSet

namespace GenericLuzinSpace

/-- The chosen subset is Luzin under CH. -/
theorem isLuzinSet (hCH : continuum.{0} = aleph 1) : IsLuzinSet genericLuzinSet := by
  simp only [genericLuzinSet, dite_eq_left hCH]
  exact LuzinGeneric.constructedRealSet_isLuzin hCH

/-- The generic Luzin space is uncountable under CH. -/
theorem not_countable (hCH : continuum.{0} = aleph 1) : ¬Countable GenericLuzinSpace :=
  (isLuzinSet hCH).not_countable_type

/-- The generic Luzin space has at least two points under CH. -/
theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial GenericLuzinSpace := by
  by_contra h
  let : Subsingleton GenericLuzinSpace := not_nontrivial_iff_subsingleton.mp h
  exact not_countable hCH inferInstance

/-- The generic Luzin space is nonempty under CH. -/
theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty GenericLuzinSpace := by
  let := nontrivial hCH
  infer_instance

/-- The inherited topology is metrizable. -/
theorem metrizableSpace : MetrizableSpace GenericLuzinSpace := inferInstance

/-- The inherited topology has a countable basis. -/
theorem secondCountableTopology : SecondCountableTopology GenericLuzinSpace := inferInstance

/-- Intervals with endpoints outside the Luzin set give a clopen basis. -/
theorem zeroDimensionalSpace (hCH : continuum.{0} = aleph 1) :
    ZeroDimensionalSpace GenericLuzinSpace := LuzinRealSubsets.zeroDimensionalSpace (isLuzinSet hCH)

/-- The generic Luzin space is of second category. -/
theorem secondCategory (hCH : continuum.{0} = aleph 1) :
    ¬IsMeagre (Set.univ : Set GenericLuzinSpace) := (isLuzinSet hCH).not_isMeagre_univ

/-- Every compact subset of the generic Luzin space is countable. -/
theorem compact_countable (hCH : continuum.{0} = aleph 1) {K : Set GenericLuzinSpace}
    (hK : IsCompact K) : K.Countable := LuzinRealSubsets.compact_countable (isLuzinSet hCH) hK

/-- The generic Luzin space is not sigma-compact. -/
theorem not_sigmaCompactSpace (hCH : continuum.{0} = aleph 1) :
    ¬SigmaCompactSpace GenericLuzinSpace := by
  intro h
  obtain ⟨K, hK, hcover⟩ := SigmaCompactSpace.exists_compact_covering (X := GenericLuzinSpace)
  have hc := countable_iUnion fun n ↦ compact_countable hCH (hK n)
  rw [hcover] at hc
  exact not_countable hCH (countable_univ_iff.mp hc)

/-- No complete compatible metric exists. -/
theorem not_isCompletelyMetrizableSpace (hCH : continuum.{0} = aleph 1) :
    ¬IsCompletelyMetrizableSpace GenericLuzinSpace := by
  intro h
  obtain ⟨f, _, hf, hfi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    (α := GenericLuzinSpace) (by simpa only [countable_univ_iff] using not_countable hCH)
  have hc := compact_countable hCH (isCompact_range hf)
  apply LuzinRealSubsets.not_countable_cantor
  exact countable_of_injective_of_countable_image hfi.injOn
    (by simpa only [image_univ] using hc)

/-- Under CH its cardinality is continuum. -/
theorem cardinalityContinuum (hCH : continuum.{0} = aleph 1) :
    CardinalityContinuum GenericLuzinSpace := (isLuzinSet hCH).cardinalityContinuum_of_ch hCH

/-- The chosen subset retains the diagonal open-cover selection property. -/
theorem selection (hCH : continuum.{0} = aleph 1) (W : LuzinGeneric.OpenSequences ℝ)
    (hW : ∀ n, LuzinGeneric.OmegaCovers (fun k ↦ (W n k : Set ℝ)) genericLuzinSet) :
    ∃ k : ℕ → ℕ, LuzinGeneric.OmegaCovers (fun n ↦ (W n (k n) : Set ℝ)) genericLuzinSet := by
  simp only [genericLuzinSet, dite_eq_left hCH] at hW ⊢
  exact LuzinGeneric.constructedRealSet_selection hCH W hW

end GenericLuzinSpace
end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.GenericLuzinSelection
section _Consolidated_002

/-!
# The generic Luzin set satisfies the standard omega selection principle

The existing CH recursion preserves countable ambient-open omega covers.
Countable omega subcovers and the subspace open-set representation turn that
proved interface into the usual family-based `SOne (omegaCovers X) (omegaCovers X)`.
No second Luzin construction or stronger unproved selection property is added.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.GenericLuzinSpace

open SelectionPrinciples

/-- The constructed CH Luzin set has single omega-to-omega selection for arbitrary open families. -/
theorem sOne_omega_omega (hCH : continuum.{0} = aleph 1) :
    SOne (omegaCovers GenericLuzinSpace) (omegaCovers GenericLuzinSpace) := by
  classical
  intro 𝒰 h𝒰
  choose U hU hω using fun n ↦ exists_omegaCover_enumeration (h𝒰 n).1 (h𝒰 n).2
  have hopen (n k : ℕ) : IsOpen (U n k) := (h𝒰 n).1.isOpen _ (hU n k)
  have hamb : ∀ n k, ∃ W : Set ℝ, IsOpen W ∧
      (Subtype.val : GenericLuzinSpace → ℝ) ⁻¹' W = U n k := by
    intro n k
    exact isOpen_induced_iff.mp (hopen n k)
  choose W hW hWU using hamb
  let V : LuzinGeneric.OpenSequences ℝ := fun n k ↦ ⟨W n k, hW n k⟩
  have hfinite : ∀ n, LuzinGeneric.OmegaCovers
      (fun k ↦ (V n k : Set ℝ)) genericLuzinSet := by
    intro n F hF
    let G : Finset GenericLuzinSpace := F.attach.image
      (fun x ↦ (⟨x.val, hF x.property⟩ : GenericLuzinSpace))
    obtain ⟨k, hk⟩ := hω n G
    refine ⟨k, ?_⟩
    intro x hx
    have hxG : (⟨x, hF hx⟩ : GenericLuzinSpace) ∈ G :=
      Finset.mem_image.mpr ⟨⟨x, hx⟩, Finset.mem_attach F _, rfl⟩
    have hm := hk hxG
    rw [← hWU n k] at hm
    exact hm
  obtain ⟨k, hk⟩ := selection hCH V hfinite
  let T : ℕ → Set GenericLuzinSpace := fun n ↦ U n (k n)
  have hT : ∀ n, T n ∈ 𝒰 n := fun n ↦ hU n (k n)
  have hTf : ∀ F : Finset GenericLuzinSpace, ∃ n, (↑F : Set GenericLuzinSpace) ⊆ T n := by
    intro F
    have hF : (↑(F.image Subtype.val) : Set ℝ) ⊆ genericLuzinSet := by
      rintro x hx
      obtain ⟨y, _, rfl⟩ := Finset.mem_image.mp hx
      exact y.property
    obtain ⟨n, hn⟩ := hk (F.image Subtype.val) hF
    refine ⟨n, ?_⟩
    intro x hx
    have hm : x.val ∈ W n (k n) := hn (Finset.mem_image.mpr ⟨x, hx, rfl⟩)
    change x ∈ U n (k n)
    rw [← hWU n (k n)]
    exact hm
  have hc : IsCover (range T) := by
    refine ⟨range_nonempty T, ?_, ?_⟩
    · intro x
      obtain ⟨n, hn⟩ := hTf {x}
      exact ⟨T n, mem_range_self n, hn (Finset.mem_singleton_self x)⟩
    · rintro ⟨n, hn⟩
      exact (h𝒰 n).1.not_univ (hn ▸ hT n)
  refine ⟨T, hT, ⟨⟨hc, ?_⟩, ⟨hc, ?_⟩⟩⟩
  · rintro O ⟨n, rfl⟩
    exact (h𝒰 n).1.isOpen _ (hT n)
  · intro F
    obtain ⟨n, hn⟩ := hTf F
    exact ⟨T n, mem_range_self n, hn⟩

/-- Every finite power of the actual CH generic Luzin set is Rothberger. -/
theorem rothberger_finite_power (hCH : continuum.{0} = aleph 1) (n : ℕ) :
    Rothberger (Fin n → GenericLuzinSpace) :=
  rothberger_finite_power_of_sOne_omega_omega (sOne_omega_omega hCH)

/-- Every finite power of the actual CH generic Luzin set is Menger. -/
theorem menger_finite_power (hCH : continuum.{0} = aleph 1) (n : ℕ) :
    Menger (Fin n → GenericLuzinSpace) := (rothberger_finite_power hCH n).menger

end TopologyByExample.GenericLuzinSpace

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.SpecialLuzinSpace
section _Consolidated_003

/-!
# The special Luzin space under CH

The chosen subset of integer sequences has full sumset. Its construction and
uncountability require CH; the carrier is empty if CH fails.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Cardinal TopologicalSpace
namespace TopologyByExample

/-- The special Luzin subset supplied by the CH construction. -/
def specialLuzinSet : Set (ℕ → ℤ) :=
  if h : continuum.{0} = aleph 1 then LuzinSpecial.constructedSet h else ∅

/-- The special Luzin subspace of integer sequences. -/
abbrev SpecialLuzinSpace := specialLuzinSet

namespace SpecialLuzinSpace

/-- Under CH the chosen set is Luzin. -/
theorem isLuzinSet (hCH : continuum.{0} = aleph 1) : IsLuzinSet specialLuzinSet := by
  simp only [specialLuzinSet, dite_eq_left hCH]
  exact (LuzinSpecial.constructedSet_spec hCH).1

/-- Every integer sequence is the sum of two members of the chosen set. -/
theorem full_sumset (hCH : continuum.{0} = aleph 1) (z : ℕ → ℤ) :
    ∃ x ∈ specialLuzinSet, ∃ y ∈ specialLuzinSet, x + y = z := by
  simp only [specialLuzinSet, dite_eq_left hCH]
  exact (LuzinSpecial.constructedSet_spec hCH).2 z

/-- The special Luzin space is uncountable under CH. -/
theorem not_countable (hCH : continuum.{0} = aleph 1) : ¬Countable SpecialLuzinSpace :=
  (isLuzinSet hCH).not_countable_type

/-- The special Luzin space is nonempty under CH. -/
theorem nonempty (hCH : continuum.{0} = aleph 1) : Nonempty SpecialLuzinSpace := by
  obtain ⟨x, hx, _, _, _⟩ := full_sumset hCH 0
  exact ⟨⟨x, hx⟩⟩

/-- The special Luzin space has at least two points under CH. -/
theorem nontrivial (hCH : continuum.{0} = aleph 1) : Nontrivial SpecialLuzinSpace := by
  by_contra h
  let : Subsingleton SpecialLuzinSpace := not_nontrivial_iff_subsingleton.mp h
  exact not_countable hCH inferInstance

/-- The special Luzin space is of second category. -/
theorem secondCategory (hCH : continuum.{0} = aleph 1) :
    ¬IsMeagre (Set.univ : Set SpecialLuzinSpace) :=
  (isLuzinSet hCH).not_isMeagre_univ

/-- The special Luzin space is not sigma-compact. -/
theorem not_sigmaCompactSpace (hCH : continuum.{0} = aleph 1) :
    ¬SigmaCompactSpace SpecialLuzinSpace :=
  LuzinIntegerPower.not_sigmaCompactSpace (isLuzinSet hCH)

/-- No complete compatible metric exists on the special Luzin space. -/
theorem not_isCompletelyMetrizableSpace (hCH : continuum.{0} = aleph 1) :
    ¬IsCompletelyMetrizableSpace SpecialLuzinSpace := by
  intro h
  obtain ⟨f, _, hf, hfi⟩ := isClosed_univ.exists_nat_bool_injection_of_not_countable
    (α := SpecialLuzinSpace) (by simpa only [countable_univ_iff] using not_countable hCH)
  have hc := LuzinIntegerPower.compact_countable (isLuzinSet hCH) (isCompact_range hf)
  have hu : (Set.univ : Set (ℕ → Bool)).Countable :=
    countable_of_injective_of_countable_image hfi.injOn
    (by simpa only [image_univ] using hc)
  have hb := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp hu)
  have hc : continuum ≤ aleph0 := by simpa [Cardinal.mk_arrow] using hb
  exact Cardinal.aleph0_lt_continuum.not_ge hc

/-- Its cardinality is continuum under CH. -/
theorem cardinalityContinuum (hCH : continuum.{0} = aleph 1) :
    CardinalityContinuum SpecialLuzinSpace :=
  (isLuzinSet hCH).cardinalityContinuum_of_ch hCH

/-- The inherited topology is metrizable. -/
theorem metrizableSpace : MetrizableSpace SpecialLuzinSpace := inferInstance

/-- The inherited topology has a countable basis. -/
theorem secondCountableTopology : SecondCountableTopology SpecialLuzinSpace := inferInstance

/-- Cylinder sets give a clopen basis. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace SpecialLuzinSpace :=
  zeroDimensionalSpace_of_isInducing Topology.IsInducing.subtypeVal

end SpecialLuzinSpace
end TopologyByExample

end

end _Consolidated_003
