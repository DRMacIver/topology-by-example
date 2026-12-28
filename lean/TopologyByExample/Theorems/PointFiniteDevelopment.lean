/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.SeparationMore

/-!
# Developments from a σ-point-finite base

In each layer, the points covered by fewer than a given number of members form
a closed set. A countable family of open approximations to that set lets the
intersection of the basic neighbourhoods at each point appear as a star.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HasSigmaPointFiniteBase

variable {X : Type*} [TopologicalSpace X]

/-- A Gδ space with a σ-point-finite base is developable. -/
theorem developable (hb : HasSigmaPointFiniteBase X) [hg : GDeltaSpace X] :
    Develop.Developable X := by
  classical
  obtain ⟨B, ht, hf⟩ := hb
  let S (n : ℕ) (x : X) := {U ∈ B n | x ∈ U}
  have ho (n : ℕ) (x : X) : IsOpen (⋂₀ S n x) :=
    (hf n x).isOpen_sInter fun _ hu ↦ ht.isOpen (mem_iUnion.mpr ⟨n, hu.1⟩)
  have hx (n : ℕ) (x : X) : x ∈ ⋂₀ S n x := mem_sInter.mpr fun _ hu ↦ hu.2
  have hs (n : ℕ) (x y : X) (hy : y ∈ ⋂₀ S n x) : S n x ⊆ S n y :=
    fun _ hu ↦ ⟨hu.1, mem_sInter.mp hy _ hu⟩
  have hc (n k : ℕ) : IsClosed {x | (S n x).ncard < k} := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    exact fun x h ↦ Filter.mem_of_superset ((ho n x).mem_nhds (hx n x))
      fun y hy hy' ↦ h (lt_of_le_of_lt (ncard_le_ncard (hs n x y hy) (hf n y)) hy')
  choose E he heq using fun n k ↦ (hg.out (hc n k)).eq_iInter_nat
  let V (i : ℕ × ℕ × ℕ) (x : X) :=
    if (S i.1 x).ncard < i.2.1 then E i.1 i.2.1 i.2.2 else ⋂₀ S i.1 x
  let e : ℕ × ℕ × ℕ ≃ ℕ :=
    (Equiv.prodCongr (Equiv.refl ℕ) Nat.pairEquiv).trans Nat.pairEquiv
  refine ⟨V ∘ e.symm, ?_, ?_⟩
  · intro i x
    simp only [Function.comp_apply, V]
    split
    · rename_i h
      refine ⟨he _ _ _, mem_iInter.mp ?_ _⟩
      rw [← heq]
      exact h
    exact ⟨ho _ _, hx _ _⟩
  intro x U hu
  obtain ⟨W, hw, hxw, hsub⟩ := ht.mem_nhds_iff.mp hu
  obtain ⟨n, hn⟩ := mem_iUnion.mp hw
  let k := (S n x).ncard
  obtain ⟨m, hm⟩ : ∃ m, x ∉ E n k m := by
    by_contra! h
    have he' := mem_iInter.mpr h
    rw [← heq] at he'
    exact (lt_irrefl k) he'
  refine ⟨e (n, k, m), fun y ↦ ?_⟩
  simp only [Function.comp_apply, e.symm_apply_apply, V]
  split
  · exact fun h ↦ (hm h).elim
  rename_i h
  intro hy
  have he' := eq_of_subset_of_ncard_le (hs n y x hy) (le_of_not_gt h) (hf n x)
  rw [he']
  exact (sInter_subset_of_mem (show W ∈ S n x from ⟨hn, hxw⟩)).trans hsub

end TopologyByExample.HasSigmaPointFiniteBase
