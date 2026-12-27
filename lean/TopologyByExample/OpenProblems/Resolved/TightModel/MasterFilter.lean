/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.OpenProblems.Resolved.TightModel.DenseIndex

/-!
# Recognizing a master condition in a given filter

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}

open ENS PartitionTight PPointLimit TreePromises

variable {θ K D R z δ S W₀ : ZFSet.{u}} {W : Set ZFSet.{u}} [TransitiveModel W]

namespace Prefix


/-- An internal family missed by the filter is avoided below some member. -/
theorem avoids (hg : IsGeneric P G) {U : ZFSet.{u} → Prop}
    (hd : Definable1 M.carrier U) (h : ∀ p ∈ G, ¬ U p) :
    ∃ q ∈ G, ∀ p, P.Le p q → ¬ U p := by
  have hp := P.P_mem
  have hl := P.le_mem
  have hd' : Definable1 M.carrier fun q ↦ U q ∨ ∀ p ∈ P.P, P.Le p q → ¬ U p := by
    unfold ForcingPoset.Le
    zfdef [hd]
  obtain ⟨q, hq, hu, _⟩ := hg.meets_definable_denseBelow hg.one_mem hd' (by
    intro q hq _
    by_cases hy : ∀ p ∈ P.P, P.Le p q → ¬ U p
    · exact ⟨q, hq, .refl hq, .inr hy⟩
    push Not at hy
    obtain ⟨p, h, hl, hu⟩ := hy
    exact ⟨p, h, hl, .inl hu⟩)
  exact ⟨q, hq, fun p hle ↦ (hu.resolve_left (h q hq)) _ hle.mem_left hle⟩

/-- If every dense set in K is met in K, one member of the filter is a master. -/
theorem master (hg : IsGeneric P G) (hk : K ∈ M.carrier)
    (h : ∀ D ∈ K, D ⊆ P.P → P.IsDense D → ∃ d ∈ G, d ∈ D ∧ d ∈ K) :
    ∃ q ∈ G, IsNGenericIn M.carrier P K q := by
  have hp := P.P_mem
  have hl := P.le_mem
  let Bad (q : ZFSet.{u}) := ∃ D ∈ K, D ⊆ P.P ∧ P.IsDense D ∧
    ∀ d ∈ D, d ∈ K → ¬ P.Compat q d
  have hd : Definable1 M.carrier Bad := by
    unfold Bad ForcingPoset.IsDense ForcingPoset.Compat ForcingPoset.Le
    zfdef
  obtain ⟨q, hq, hgood⟩ := avoids hg hd (by
    rintro q hq ⟨D, hk, hs, hd, hn⟩
    obtain ⟨d, hdg, hdd, hdk⟩ := h D hk hs hd
    obtain ⟨r, hr, hrq, hrd⟩ := hg.directed hq hdg
    exact hn d hdd hdk ⟨_, hg.subset hr, hrq, hrd⟩)
  refine ⟨q, hq, hg.subset hq, fun D hk hs hd r hr ↦ ?_⟩
  by_contra hn
  exact hgood r hr ⟨D, hk, hs, hd, fun d hd hk hh ↦
    hn ⟨d, ZFSet.mem_inter.mpr ⟨hd, hk⟩, hh⟩⟩

/-- A stronger condition is again a master. -/
theorem master_mono (h : IsNGenericIn M.carrier P K q) (hr : P.Le r q) :
    IsNGenericIn M.carrier P K r :=
  ⟨hr.mem_left, fun D hd hs h' p hp ↦ h.2 D hd hs h' p (hp.trans hr)⟩

end Prefix

end TopologyByExample.Forcing.TightIteration
