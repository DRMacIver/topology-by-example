/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.K.Cap

/-!
# Compactifying a proper continuous family

A continuous family of maps from V to W extends over infinity if the
preimages of each compact set are contained in one compact set in V.
For a family admitting continuous left inverses this bound is automatic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.K

open scoped OnePoint

variable {X V W : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
  [TopologicalSpace V] [T2Space V] [LocallyCompactSpace V] [TopologicalSpace W] [T2Space W]

/-- Extend a parametric family by the value infinity. -/
def compactify (f : X × V → W) (p : X × OnePoint V) : OnePoint W :=
  p.2.elim ∞ (fun v ↦ f (p.1,v))

omit [TopologicalSpace X] [CompactSpace X] [T2Space X] [TopologicalSpace V]
  [T2Space V] [LocallyCompactSpace V] [TopologicalSpace W] [T2Space W] in
theorem compactify_preimage (f : X × V → W) {S : Set (OnePoint W)} (h : ∞ ∉ S) :
    compactify f ⁻¹' S = Prod.map id OnePoint.some '' (f ⁻¹' (OnePoint.some ⁻¹' S)) := by
  ext ⟨x,v⟩
  constructor
  · intro hv
    induction v using OnePoint.rec with
    | infty => exact (h hv).elim
    | coe v => exact ⟨(x, v), hv, rfl⟩
  · rintro ⟨⟨x,v⟩, hv, e⟩
    rw [← e]
    exact hv

theorem continuous_compactify {f : X × V → W} (hf : Continuous f)
    (hp : ∀ K : Set W, IsCompact K → ∃ L : Set V, IsCompact L ∧
      ∀ x v, f (x, v) ∈ K → v ∈ L) : Continuous (compactify f) := by
  apply continuous_def.mpr
  intro S h
  by_cases hi : ∞ ∈ S
  · rw [← isClosed_compl_iff, ← preimage_compl, compactify_preimage f (notMem_compl_iff.mpr hi)]
    have hk : IsCompact (OnePoint.some ⁻¹' Sᶜ) := ((OnePoint.isOpen_iff_of_mem hi).mp h).2
    obtain ⟨L, hl, he⟩ := hp _ hk
    have hs : f ⁻¹' (OnePoint.some ⁻¹' Sᶜ) ⊆ univ ×ˢ L :=
      fun p h ↦ ⟨mem_univ _, he p.1 p.2 h⟩
    exact (((isCompact_univ.prod hl).of_isClosed_subset (hk.isClosed.preimage hf) hs).image
      (continuous_id.prodMap OnePoint.continuous_coe)).isClosed
  · rw [compactify_preimage f hi]
    exact (IsOpenMap.id.prodMap OnePoint.isOpenMap_coe) _
      (hf.isOpen_preimage _ ((OnePoint.isOpen_iff_of_notMem hi).mp h))

theorem compactify_split {f : X × V → W} {p : X × W → V}
    (hf : Continuous f) (hp : Continuous p)
    (h : ∀ x v, p (x, f (x, v)) = v) : Continuous (compactify f) := by
  refine continuous_compactify hf fun K hk ↦ ⟨p '' (univ ×ˢ K),
    (isCompact_univ.prod hk).image hp, fun x v hv ↦ ?_⟩
  exact ⟨(x, f (x, v)), ⟨mem_univ _, hv⟩, h x v⟩

end TopologyByExample.MaltsevCompact.K
