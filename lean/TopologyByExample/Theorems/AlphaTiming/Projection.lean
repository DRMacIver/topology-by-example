/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTiming.Realize
import all TopologyByExample.Spaces.LeafBundle013
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The projection ideal separates a family of timing rules

Require the set of labels used by a converging set to be I-small.
If I does not reduce to J, take a transversal and thin its labels to an
I-small set while retaining a J-positive set of times. The first row
in each task can specify any one of continuum many ideal parameters.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function TallIdeal

namespace TopologyByExample.Alpha.Timing.Projection

open TopologyByExample.Alpha.Matrix

variable {I : Set (Set ℕ)} {J : Set ℕ → Set (Set ℕ)}

/-- A real encoded by membership in the even positions of the first fibre. -/
def tag (s : ℕ → Set D) : Set ℕ := {n | (0, 2 * n) ∈ s 0}

/-- Use the remaining rows for the actual request. -/
def request (J : Set ℕ → Set (Set ℕ)) (s : ℕ → Set D) (A : Set D) : Prop :=
  ∃ H ∉ J (tag s), ∀ n ∈ H, (s (n + 1) ∩ A).Nonempty

private theorem thin (hi : Law I) {K : Set (Set ℕ)} (hk : Law K) (hn : ¬ Below I K)
    (s : ℕ → Set D) (hs : ∀ n, (s n).Infinite) :
    ∃ A ⊆ ⋃ n, s n, A.Infinite ∧ Prod.fst '' A ∈ I ∧
      ∃ H ∉ K, ∀ n ∈ H, (s n ∩ A).Nonempty := by
  obtain ⟨u, hu, hm⟩ := choose_distinct s hs
  obtain ⟨H, hh, he⟩ := (not_below_iff hi hk).mp hn (Prod.fst ∘ u)
  have h : H.Infinite := fun hf ↦ hh (hk.finite hf)
  refine ⟨u '' H, ?_, h.image hu.injOn, by rwa [image_image], H, hh,
    fun n e ↦ ⟨u n, hm n, mem_image_of_mem u e⟩⟩
  rintro _ ⟨n, -, rfl⟩
  exact mem_iUnion.mpr ⟨n, hm n⟩

/-- The projection ideal contains complete fibres and can meet the
ordinary α₄ requirement using any one of the prescribed timing rules. -/
def plan (hi : Law I) (hj : ∀ b, Law (J b)) (hn : ∀ b, ¬ Below I (J b)) : Plan where
  yes := .four
  no := .two
  small A := Prod.fst '' A ∈ I
  mono h := hi.lower (image_mono h)
  union ha hb := by rw [image_union]; exact hi.union ha hb
  rows i := by
    apply hi.lower _ (hi.finite (finite_singleton i))
    rintro _ ⟨x, hx, rfl⟩
    exact hx
  thin s hs := by
    obtain ⟨A, ha, hi, hp, H, hh, hm⟩ := thin hi (hj ∅) (hn ∅) s hs.1
    have h : H.Infinite := fun hf ↦ hh ((hj ∅).finite hf)
    exact ⟨A, ha, hi, hp, h.mono hm⟩
  block A ha hc := by
    apply hi.proper
    apply hi.lower _ ha
    intro i _
    obtain ⟨x, hx, hm⟩ := (hc i).nonempty
    exact ⟨x, hm, hx⟩

/-- Choose the timing rule encoded by the first row, and solve the
remaining rows on arbitrary cofinite tails. -/
theorem feasible (hi : Law I) (hj : ∀ b, Law (J b)) (hn : ∀ b, ¬ Below I (J b)) :
    Feasible (plan hi hj hn) (request J) := by
  intro s hs U _ hu
  let t (n : ℕ) := s (n + 1) ∩ U
  have ht (n) : (t n).Infinite := by
    simpa only [t, _root_.sdiff_sdiff_right_self] using (hs (n + 1)).sdiff (hu (n + 1))
  obtain ⟨A, ha, hinf, hp, H, hh, hm⟩ := thin hi (hj (tag s)) (hn (tag s)) t ht
  have h : H.Infinite := fun hf ↦ hh ((hj (tag s)).finite hf)
  have he (n) (e : n ∈ H) : (s (n + 1) ∩ A).Nonempty :=
    (hm n e).mono (inter_subset_inter inter_subset_left Subset.rfl)
  refine ⟨A, ha.trans (iUnion_subset fun _ ↦ inter_subset_right), hinf, hp, ?_, H, hh, he⟩
  apply (h.image Nat.succ_injective.injOn).mono
  rintro _ ⟨n, hn, rfl⟩
  exact he n hn

end TopologyByExample.Alpha.Timing.Projection
