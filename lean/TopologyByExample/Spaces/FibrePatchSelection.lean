/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FibrePatchSample

/-!
# One-sided selections

Add a dummy side with a different label but the same code.
Every uncountable closed target contains a copy of Cantor space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches.System

open Set Filter Topology TopologicalSpace PiNat
open TwinPatches (cyl_clopen)

variable {Y : Type} [TopologicalSpace Y] [FirstCountableTopology Y] [Nontrivial Y]
  {M : System Y}

/-- Uncountably many common code limits suffice for a convergent selection. -/
theorem Rich.selection (h : M.Rich) {A : ℕ → Set M.Space} {y : Y}
    (hs : ∀ n, ∀ x ∈ A n, M.label x ∈ base y n)
    (hu : ¬(⋂ n, closure (M.code '' A n)).Countable) :
    ∃ (u : ℕ → M.Space) (a : Code), (∀ n, u n ∈ A n) ∧
      (∀ n, M.code (u n) ≠ a) ∧ Tendsto u atTop (𝓝 (M.point (a, y))) := by
  have hne (n : ℕ) : (A n).Nonempty := by
    by_contra hn
    apply hu
    apply Countable.mono (iInter_subset _ n)
    simp [not_nonempty_iff_eq_empty.mp hn]
  choose f hf hd using fun n ↦ sample_image M.code (hne n)
  obtain ⟨z, hz⟩ := exists_ne y
  let label : Bool → Y := fun b ↦ if b then z else y
  let r : Table Y := fun n i b ↦ if b then (M.code (f n i), z) else (f n i).val
  have hr (n i : ℕ) (b : Bool) : (r n i b).2 ∈ base (label b) n := by
    cases b
    · exact hs n _ (hf _ _)
    · exact base_mem z n
  have hc : IsClosed (⋂ n, closure (M.code '' A n)) := isClosed_iInter fun _ ↦ isClosed_closure
  have : PolishSpace (ℕ → Bool) := {}
  obtain ⟨g, hg, _, hi⟩ := hc.exists_nat_bool_injection_of_not_countable hu
  have he : Eligible label r := by
    refine ⟨fun t _ ↦ g t, fun _ ↦ hi, fun t ↦ ⟨fun e ↦ hz (congrArg Prod.snd e.symm), ?_⟩⟩
    intro n m
    have hp := hd n (mem_iInter.mp (hg (mem_range_self t)) n)
    obtain ⟨_, hy, i, rfl⟩ := mem_closure_iff_nhds.mp hp _
      ((cyl_clopen (g t) m).2.mem_nhds (self_mem_cylinder _ _))
    exact ⟨i, fun b ↦ by cases b <;> exact hy⟩
  obtain ⟨i, a, _, hh⟩ := h ⟨label, r, hr, he⟩
  exact ⟨fun n ↦ f n (i n), a false, fun n ↦ hf n _, hh false⟩

variable [Countable Y]

omit [FirstCountableTopology Y] [Nontrivial Y] in
theorem large_image {S : Set M.Space} (hs : ¬S.Countable) : ¬(M.code '' S).Countable := by
  intro hc
  refine hs (((hc.prod (countable_univ : (univ : Set Y).Countable)).image M.point).mono ?_)
  intro p hp
  exact ⟨p.val, ⟨mem_image_of_mem M.code hp, mem_univ _⟩, rfl⟩

theorem Rich.sequence (h : M.Rich) {S : Set M.Space} (hs : ¬S.Countable) :
    ∃ (x : M.Space) (u : ℕ → M.Space),
      (∀ n, u n ∈ S) ∧ (∀ n, u n ≠ x) ∧ Tendsto u atTop (𝓝 x) := by
  obtain ⟨y, hy⟩ := monochrome hs M.label
  let B := {x ∈ S | M.label x = y}
  have hu : ¬(⋂ _n : ℕ, closure (M.code '' B)).Countable := by
    rw [iInter_const]
    exact fun hc ↦ large_image hy (hc.mono subset_closure)
  have hh (n : ℕ) (x) (hx : x ∈ B) : M.label x ∈ base y n :=
    hx.2.symm ▸ base_mem y n
  obtain ⟨u, a, hu, hn, ht⟩ := h.selection (A := fun _ ↦ B) hh hu
  exact ⟨M.point (a, y), u, fun n ↦ (hu n).1, fun n e ↦ hn n (congrArg M.code e), ht⟩

theorem Rich.extent (h : M.Rich) (S : Set M.Space) (hs : ¬S.Countable) :
    ∃ x, AccPt x (𝓟 S) := by
  obtain ⟨x, u, hu, hn, ht⟩ := h.sequence hs
  exact ⟨x, accumulation hu hn ht⟩

end TopologyByExample.FibrePatches.System
