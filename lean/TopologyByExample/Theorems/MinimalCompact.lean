/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCompactClosedPoints
public import TopologyByExample.Theorems.MinimalSeparation
import all TopologyByExample.Theorems.NetworkMultiplicity
import TopologyByExample.Theorems.TinyBundle057
import Mathlib.Tactic.TypeStar

/-!
# Compact neighbourhoods from countable closed classes

If the closure of each point contains a countable closed indistinguishability class,
pseudonormality lets us shrink an open set containing that class to a neighbourhood
of the original point. Starting with the interior of a compact neighbourhood, or
an open set way below the whole space, ensures the new neighbourhood has compact
closure.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.MinimalCompact

variable {X : Type*} [TopologicalSpace X]

/-- Each point specialises to a point whose closure is a countable
indistinguishability class. -/
def SmallClasses (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ y ∈ closure ({x} : Set X), (closure ({y} : Set X)).Countable ∧
    ∀ z ∈ closure ({y} : Set X), Inseparable z y

/-- Take a minimal closed set inside the compact closure of each singleton. -/
theorem smallClasses (hc : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : SmallClasses X := by
  intro x
  obtain ⟨y, F, hy, hF, hFx, hs⟩ := MinimalSeparation.minimal x (hc x)
  have hsub := closure_minimal (singleton_subset_iff.mpr hy) hF
  have hi : ∀ z ∈ closure ({y} : Set X), Inseparable z y := fun z hz ↦ hs z (hsub hz)
  exact ⟨y, hFx hy, (hf y).mono (fun z hz ↦ hi z hz), hi⟩

variable [PseudonormalSpace X]

private theorem shrink (h : SmallClasses X)
    (hs : ∀ y : X, ∃ U : Set X, IsOpen U ∧ y ∈ U ∧ ∀ F ⊆ U, IsClosed F → IsCompact F) :
    LocallyRelativelyCompactSpace X := by
  constructor
  intro x
  obtain ⟨y, hxy, hc, hi⟩ := h x
  obtain ⟨U, ho, hy, hU⟩ := hs y
  have hsub : closure ({y} : Set X) ⊆ U := fun z hz ↦ ((hi z hz).mem_open_iff ho).mpr hy
  obtain ⟨V, W, hv, hw, hyv, huw, hd⟩ := PseudonormalSpace.out hc isClosed_closure
    ho.isClosed_compl (disjoint_compl_right.mono_left hsub)
  refine ⟨V, hv, (specializes_iff_mem_closure.mpr hxy).mem_open hv
    (hyv (subset_closure (mem_singleton y))), hU _ ?_ isClosed_closure⟩
  simpa only [compl_compl] using ((hd.closure_left hw).mono_right huw).subset_compl_right

/-- Shrink the interior of a compact neighbourhood of a closed class. -/
theorem weak [WeaklyLocallyCompactSpace X] (h : SmallClasses X) :
    LocallyRelativelyCompactSpace X := by
  refine shrink h fun y ↦ ?_
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds y
  exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hn,
    fun _ hF hc ↦ hk.of_isClosed_subset hc (hF.trans interior_subset)⟩

/-- Shrink an open neighbourhood of a closed class way below the whole space. -/
theorem core [CoreCompactSpace X] (h : SmallClasses X) :
    LocallyRelativelyCompactSpace X := by
  refine shrink h fun y ↦ ?_
  obtain ⟨U, ho, hy, hU⟩ := CoreCompactSpace.exists_wayBelowOpen univ isOpen_univ y (mem_univ y)
  exact ⟨U, ho, hy, fun _ hF hc ↦ SatQ.isCompact_of_wayBelowOpen hU hF (isOpen_univ.sdiff hc)⟩

omit [PseudonormalSpace X] in
private theorem small_t0 [T0Space X] (x : X) : {y : X | Inseparable y x}.Countable :=
  (countable_singleton x).mono fun _ h ↦ (show Inseparable _ x from h).eq

section Submetacompact

variable [SubmetacompactSpace X]

omit [PseudonormalSpace X] in
private theorem submeta (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : SmallClasses X :=
  smallClasses isCompact_closure_singleton_of_submetacompact hf

/-- Submetacompactness and T₀ give a closed point in every point closure. -/
theorem weak_submeta_t0 [WeaklyLocallyCompactSpace X] [T0Space X] :
    LocallyRelativelyCompactSpace X :=
  weak (submeta small_t0)

/-- Weak local compactness with a countable homeomorphism group and submetacompactness. -/
theorem weak_submeta_countable [WeaklyLocallyCompactSpace X] [CountableHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  weak (submeta NetworkMultiplicity.countable)

/-- Core-compactness with a countable homeomorphism group and submetacompactness. -/
theorem core_submeta_countable [CoreCompactSpace X] [CountableHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  core (submeta NetworkMultiplicity.countable)

/-- Weak local compactness with an abelian homeomorphism group and submetacompactness. -/
theorem weak_submeta_abelian [WeaklyLocallyCompactSpace X] [AbelianHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  weak (submeta NetworkMultiplicity.abelian)

/-- Core-compactness with an abelian homeomorphism group and submetacompactness. -/
theorem core_submeta_abelian [CoreCompactSpace X] [AbelianHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  core (submeta NetworkMultiplicity.abelian)

/-- Weak local compactness with a torsion homeomorphism group and submetacompactness. -/
theorem weak_submeta_torsion [WeaklyLocallyCompactSpace X] [TorsionHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  weak (submeta NetworkMultiplicity.torsion)

/-- Core-compactness with a torsion homeomorphism group and submetacompactness. -/
theorem core_submeta_torsion [CoreCompactSpace X] [TorsionHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  core (submeta NetworkMultiplicity.torsion)

/-- The weakly locally compact submetacompact case without injective convergent sequences. -/
theorem weak_submeta_sequence [WeaklyLocallyCompactSpace X]
    (h : ¬HasNontrivialConvergentSequence X) : LocallyRelativelyCompactSpace X :=
  weak (submeta (NetworkMultiplicity.sequence h))

/-- The core-compact submetacompact case without injective convergent sequences. -/
theorem core_submeta_sequence [CoreCompactSpace X]
    (h : ¬HasNontrivialConvergentSequence X) : LocallyRelativelyCompactSpace X :=
  core (submeta (NetworkMultiplicity.sequence h))

end Submetacompact

section MetaLindelof

variable [MetaLindelofSpace X] [CountablyMetacompactSpace X]

omit [PseudonormalSpace X] in
private theorem meta_countable (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) :
    SmallClasses X :=
  smallClasses isCompact_closure_singleton_of_meta_countablyMetacompact hf

/-- Closed specialisations in countably metacompact meta-Lindelöf T₀ spaces. -/
theorem weak_meta_t0 [WeaklyLocallyCompactSpace X] [T0Space X] :
    LocallyRelativelyCompactSpace X :=
  weak (meta_countable small_t0)

/-- Weak local compactness in the meta-Lindelöf case with a countable homeomorphism group. -/
theorem weak_meta_countable [WeaklyLocallyCompactSpace X] [CountableHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  weak (meta_countable NetworkMultiplicity.countable)

/-- Core-compactness in the meta-Lindelöf case with a countable homeomorphism group. -/
theorem core_meta_countable [CoreCompactSpace X] [CountableHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  core (meta_countable NetworkMultiplicity.countable)

/-- Weak local compactness in the meta-Lindelöf case with an abelian homeomorphism group. -/
theorem weak_meta_abelian [WeaklyLocallyCompactSpace X] [AbelianHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  weak (meta_countable NetworkMultiplicity.abelian)

/-- Core-compactness in the meta-Lindelöf case with an abelian homeomorphism group. -/
theorem core_meta_abelian [CoreCompactSpace X] [AbelianHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  core (meta_countable NetworkMultiplicity.abelian)

/-- Weak local compactness in the meta-Lindelöf case with a torsion homeomorphism group. -/
theorem weak_meta_torsion [WeaklyLocallyCompactSpace X] [TorsionHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  weak (meta_countable NetworkMultiplicity.torsion)

/-- Core-compactness in the meta-Lindelöf case with a torsion homeomorphism group. -/
theorem core_meta_torsion [CoreCompactSpace X] [TorsionHomeomorphismGroup X] :
    LocallyRelativelyCompactSpace X :=
  core (meta_countable NetworkMultiplicity.torsion)

/-- The weakly locally compact meta-Lindelöf case without injective convergent sequences. -/
theorem weak_meta_sequence [WeaklyLocallyCompactSpace X]
    (h : ¬HasNontrivialConvergentSequence X) : LocallyRelativelyCompactSpace X :=
  weak (meta_countable (NetworkMultiplicity.sequence h))

/-- The core-compact meta-Lindelöf case without injective convergent sequences. -/
theorem core_meta_sequence [CoreCompactSpace X]
    (h : ¬HasNontrivialConvergentSequence X) : LocallyRelativelyCompactSpace X :=
  core (meta_countable (NetworkMultiplicity.sequence h))

end MetaLindelof

end TopologyByExample.MinimalCompact
