/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# A compactness test for continuity of inversion

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter Function

namespace TopologyByExample

namespace CompactOpenHomeoGroup

/-- If inversion is continuous, every neighbourhood of a point admits
a compact test controlling the inverse image of that point. -/
theorem inverse_control {X : Type*} [TopologicalSpace X] [T2Space X]
    {p : X} (h : let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
      ContinuousAt (fun f : X ≃ₜ X ↦ f.symm p) (Homeomorph.refl X))
    {V : Set X} (ho : IsOpen V) (hp : p ∈ V) :
    ∃ K : Set X, IsCompact K ∧ ∃ U ∈ 𝓝 p, ∀ e : X ≃ₜ X,
      (∀ x ∈ K, e x = x ∨ x ∈ U ∧ e x ∈ U) → e.symm p ∈ V := by
  classical
  by_contra! ha
  let T := {K : Set X // IsCompact K} × {U : Set X // U ∈ 𝓝 p}
  let ks (a : T) := a.1.val
  let us (a : T) := a.2.val
  have hk (s : Finset T) : IsCompact (⋃ a ∈ s, ks a) :=
    s.finite_toSet.isCompact_biUnion fun a _ ↦ a.1.property
  have hu (s : Finset T) : (⋂ a ∈ s, us a) ∈ 𝓝 p :=
    (biInter_finset_mem _).mpr fun a _ ↦ a.2.property
  choose f hf he using fun s ↦ ha _ (hk s) _ (hu s)
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have ht : Tendsto f atTop (𝓝 (Homeomorph.refl X)) := by
    rw [nhds_induced, tendsto_comap_iff, ContinuousMap.tendsto_nhds_compactOpen]
    intro K hK W hW hKW
    let B := if p ∈ K then W else Kᶜ
    have hb : B ∈ 𝓝 p := by
      unfold B
      split
      · exact hW.mem_nhds (hKW ‹p ∈ K›)
      exact hK.isClosed.isOpen_compl.mem_nhds ‹p ∉ K›
    let a : T := (⟨K, hK⟩, ⟨B, hb⟩)
    filter_upwards [eventually_ge_atTop ({a} : Finset T)] with s hs x hx
    change f s x ∈ W
    have hm : a ∈ s := hs (Finset.mem_singleton_self a)
    rcases hf s x (mem_iUnion₂.mpr ⟨a, hm, hx⟩) with he | ⟨hy', hy⟩
    · rw [he]
      exact hKW hx
    have h₁ : x ∈ B := mem_iInter₂.mp hy' a hm
    have h₂ : f s x ∈ B := mem_iInter₂.mp hy a hm
    unfold B at h₁ h₂
    by_cases hpk : p ∈ K
    · rwa [ite_eq_left hpk] at h₂
    rw [ite_eq_right hpk] at h₁
    exact (h₁ hx).elim
  have hi : Tendsto (fun s ↦ (f s).symm p) atTop (𝓝 p) := h.tendsto.comp ht
  obtain ⟨s, hs⟩ := (hi.eventually (ho.mem_nhds hp)).exists
  exact he s hs

/-- Continuous inversion gives continuity of each inverse evaluation. -/
theorem inverse_evaluation {X : Type*} [TopologicalSpace X] [h : CompactOpenHomeoGroup X]
    (p : X) :
    let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    ContinuousAt (fun f : X ≃ₜ X ↦ f.symm p) (Homeomorph.refl X) := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  have he : Continuous (fun f : X ≃ₜ X ↦ f.toContinuousMap) := continuous_induced_dom
  exact ((continuous_eval_const (F := C(X, X)) p).comp (he.comp h.continuous_symm)).continuousAt

end CompactOpenHomeoGroup

end TopologyByExample
