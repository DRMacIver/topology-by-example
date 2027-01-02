/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpFan
import all TopologyByExample.Theorems.CoverGames

/-!
# A convergent diagonal with unspecified limit

In a sequential space countable fan tightness guarantees a convergent
selection on strictly increasing rows whenever the row closures have
a common point. The limit of the resulting selection is allowed to be
different from that point. Using the closures of individual selected
points makes this work without any separation axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.FanTightness

variable {X : Type*} [TopologicalSpace X]

/-- In a sequential space of countable fan tightness one can make a
convergent selection from infinitely many rows with a common closure
point, without specifying the limit of the selection. -/
theorem diagonal_somewhere [SequentialSpace X] (h : FanTightness .fin X)
    {A : ℕ → Set X} {x : X} (hx : ∀ n, x ∈ closure (A n)) :
    ∃ (y : X) (r : ℕ → ℕ) (u : ℕ → X), StrictMono r ∧
      (∀ n, u n ∈ A (r n)) ∧ Tendsto u atTop (𝓝 y) := by
  by_cases hs : ∃ᶠ n in atTop, ∃ b ∈ A n, x ∈ closure ({b} : Set X)
  · obtain ⟨r, hr, hm⟩ := extraction_of_frequently_atTop hs
    choose u hu ht using hm
    exact ⟨x, r, u, hr, hu, tendsto_nhds.mpr fun V ho hv ↦
      Eventually.of_forall fun n ↦ (specializes_iff_mem_closure.mpr (ht n)).mem_open ho hv⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (not_frequently.mp hs)
  obtain ⟨B, hb, hf, hx'⟩ := h.out x (fun n ↦ A (N + n)) fun _ ↦ hx _
  change ∀ n, (B n).Finite at hf
  let C n := ⋃ b ∈ B n, closure ({b} : Set X)
  have hc n : IsClosed (C n) := (hf n).isClosed_biUnion fun _ _ ↦ isClosed_closure
  have hn : x ∉ ⋃ n, C n := by
    intro hx
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    obtain ⟨b, hb', he⟩ := mem_iUnion₂.mp hn
    exact hN _ (Nat.le_add_right N n) ⟨b, hb n hb', he⟩
  by_contra hno
  have hclosed : IsSeqClosed (⋃ n, C n) := by
    intro u y hu ht
    by_contra hy
    choose r hr using fun n ↦ mem_iUnion.mp (hu n)
    have hrt : Tendsto r atTop atTop := by
      refine tendsto_atTop.mpr fun m ↦ ?_
      have hF : IsClosed (⋃ i < m, C i) := (finite_Iio m).isClosed_biUnion fun i _ ↦ hc i
      have hout : y ∈ (⋃ i < m, C i)ᶜ := fun h ↦ hy (iUnion₂_subset
        (fun i _ ↦ subset_iUnion C i) h)
      exact (ht.eventually (hF.isOpen_compl.eventually_mem hout)).mono fun n hn ↦
        le_of_not_gt fun h ↦ hn (mem_iUnion₂.mpr ⟨r n, h, hr n⟩)
    choose v hv hh using fun n ↦ mem_iUnion₂.mp (hr n)
    have hv' : Tendsto v atTop (𝓝 y) := by
      refine tendsto_nhds.mpr fun V ho hV ↦ ?_
      exact (ht.eventually (ho.eventually_mem hV)).mono fun n hn ↦
        (specializes_iff_mem_closure.mpr (hh n)).mem_open ho hn
    obtain ⟨φ, hφ, hrφ⟩ := strictMono_subseq_of_tendsto_atTop hrt
    exact hno ⟨y, fun n ↦ N + r (φ n), v ∘ φ, fun _ _ h ↦ Nat.add_lt_add_left (hrφ h) N,
      fun n ↦ hb _ (hv (φ n)), hv'.comp hφ.tendsto_atTop⟩
  exact hn (closure_minimal (iUnion_mono fun n b h ↦
    mem_iUnion₂.mpr ⟨b, h, subset_closure rfl⟩) hclosed.isClosed hx')

end TopologyByExample.FanTightness
