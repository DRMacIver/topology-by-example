/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.Conj5PerfectCoreFunction
public import TopologyByExample.Wip.Conj5PerfectCoreIntervals
public import TopologyByExample.Wip.Conj5PerfectCoreNormalization
public import TopologyByExample.Wip.Conj5ClosedCoreMap

/-!
# Pulling back an uncountable real transversal

A bounded real function injective on a countable dispersion core gives a
closed totally disconnected set with uncountable trace on every nontrivial
connected subspace. Its intersection with the original core has at most
one point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace
open TopologyByExample.Conj5Restoration

namespace TopologyByExample.Conj5PerfectCore

variable {X : Type*} [TopologicalSpace X]

/-- A continuous map with totally disconnected restricted fibers pulls back a totally
disconnected set to a totally disconnected restricted preimage. -/
theorem totallyDisconnected_restricted_preimage {Y : Set X} {f : X → ℝ}
    (hf : Continuous f) (hft : ∀ a, IsTotallyDisconnected (Y ∩ f ⁻¹' {a}))
    {L : Set ℝ} (hL : IsTotallyDisconnected L) :
    IsTotallyDisconnected (Y ∩ f ⁻¹' L) := by
  intro C hC hCc x hx z hz
  have hi : (f '' C).Subsingleton := hL (f '' C)
    (by rintro y ⟨w, hw, rfl⟩; exact (hC hw).2) (hCc.image f hf.continuousOn)
  apply hft (f x) C _ hCc hx hz
  exact fun y hy ↦ ⟨(hC hy).1, hi (mem_image_of_mem f hy) (mem_image_of_mem f hx)⟩

/-- Infinite traces on a countable set give an uncountable closed transversal with
at most one common core point. -/
theorem exists_closed_transversal_uncountable_traces [NormalSpace X] [T1Space X]
    [BiconnectedSpace X] {Y D : Set X} (hYc : IsPreconnected Y) (hYn : Y.Nontrivial)
    (hD : D.Countable)
    (htrace : ∀ C : Set X, C ⊆ Y → IsPreconnected C → C.Nontrivial → (C ∩ D).Infinite) :
    ∃ K : Set X, IsClosed K ∧ IsTotallyDisconnected (Y ∩ K) ∧ (K ∩ D).Subsingleton ∧
      ∀ C : Set X, C ⊆ Y → IsPreconnected C → C.Nontrivial → ¬(C ∩ K).Countable := by
  classical
  obtain ⟨g, hgi⟩ := exists_boundedContinuous_injOn_countable hD
  let f := Real.arctan ∘ g
  have hf : Continuous f := Real.continuous_arctan.comp g.continuous
  have hfi : InjOn f D := fun x hx y hy he ↦ hgi hx hy (Real.arctan_injective he)
  have hft := totallyDisconnected_fibers_of_infinite_traces htrace hfi
  let ι := {C : Set X // C ⊆ Y ∧ IsPreconnected C ∧ C.Nontrivial}
  let : Nonempty ι := ⟨⟨Y, subset_rfl, hYc, hYn⟩⟩
  let s (i : ι) := f '' i.val
  have hc (i : ι) : IsPreconnected (s i) := i.property.2.1.image f hf.continuousOn
  have hn (i : ι) : (s i).Nontrivial := by
    by_contra h
    have hs : (s i).Subsingleton := Set.not_nontrivial_iff.mp h
    obtain ⟨x, hx⟩ := i.property.2.2.nonempty
    apply i.property.2.2.not_subsingleton
    apply hft (f x) i.val _ i.property.2.1
    exact fun y hy ↦ ⟨i.property.1 hy, hs (mem_image_of_mem f hy) (mem_image_of_mem f hx)⟩
  have hb (i : ι) : s i ⊆ Icc (-(Real.pi / 2)) (Real.pi / 2) := by
    rintro y ⟨x, _, rfl⟩
    exact ⟨(Real.neg_pi_div_two_lt_arctan _).le, (Real.arctan_lt_pi_div_two _).le⟩
  have hi (i j : ι) : (s i ∩ s j).Nonempty := by
    obtain ⟨x, hx, hy⟩ := nonempty_inter_of_preconnected_nontrivial
      i.property.2.1 j.property.2.1 i.property.2.2 j.property.2.2
    exact ⟨f x, mem_image_of_mem f hx, mem_image_of_mem f hy⟩
  obtain ⟨c, hcl⟩ := Conj5ClosedCoreMap.exists_common_closure s hc
    (fun i ↦ (hn i).nonempty) hb hi
  obtain ⟨L, hLc, hLt, hLA, hLu⟩ := exists_compact_uncountable_transversal c (hD.image f)
  refine ⟨f ⁻¹' L, hLc.isClosed.preimage hf,
    totallyDisconnected_restricted_preimage hf hft hLt, ?_, ?_⟩
  · intro x hx y hy
    apply hfi hx.2 hy.2
    exact (hLA ⟨hx.1, mem_image_of_mem f hx.2⟩).trans
      (hLA ⟨hy.1, mem_image_of_mem f hy.2⟩).symm
  · intro C hCY hCc hCn hcount
    let i : ι := ⟨C, hCY, hCc, hCn⟩
    apply hLu (s i) (hc i) (hn i) (hcl i)
    apply (hcount.image f).mono
    rintro y ⟨⟨x, hx, rfl⟩, hfL⟩
    exact ⟨x, ⟨hx, hfL⟩, rfl⟩

/-- The perfect kernel of a closed uncountable-trace transversal retains every trace. -/
theorem exists_perfect_dispersion_kernel [SecondCountableTopology X]
    {D K : Set X} (hD : Dense D) (hKc : IsClosed K) (hKt : IsTotallyDisconnected K)
    (hKD : Disjoint K D)
    (htrace : ∀ C : Set X, IsPreconnected C → C.Nontrivial → ¬(C ∩ K).Countable) :
    ∃ P : Set X, Perfect P ∧ IsClosed P ∧ IsNowhereDense P ∧ IsTotallyDisconnected P ∧
      IsTotallyDisconnected Pᶜ ∧ Disjoint P D ∧
      ∀ C : Set X, IsPreconnected C → C.Nontrivial → ¬(C ∩ P).Countable := by
  obtain ⟨V, P, hV, hP, hKP⟩ := exists_countable_union_perfect_of_isClosed hKc
  have hPK : P ⊆ K := hKP ▸ subset_union_right
  have hPD : Disjoint P D := hKD.mono_left hPK
  have hPt : IsTotallyDisconnected P := totallyDisconnected_mono hKt hPK
  have htraceP (C : Set X) (hCc : IsPreconnected C) (hCn : C.Nontrivial) :
      ¬(C ∩ P).Countable := by
    intro hp
    apply htrace C hCc hCn
    rw [hKP, inter_union_distrib_left]
    exact (hV.mono inter_subset_right).union hp
  have hdisp : IsTotallyDisconnected Pᶜ := by
    intro C hC hCc
    by_contra hn
    apply htraceP C hCc (Set.not_subsingleton_iff.mp hn)
    have he : C ∩ P = ∅ := disjoint_iff_inter_eq_empty.mp
      (disjoint_left.mpr fun x hx hp ↦ hC hx hp)
    rw [he]
    exact countable_empty
  have hPnow : IsNowhereDense P := by
    change interior (closure P) = ∅
    rw [hP.isClosed.closure_eq]
    apply subset_antisymm _ (empty_subset _)
    rw [← hD.interior_compl]
    exact interior_mono (disjoint_left.mp hPD)
  exact ⟨P, hP, hP.isClosed, hPnow, hPt, hdisp, hPD, htraceP⟩

end TopologyByExample.Conj5PerfectCore
