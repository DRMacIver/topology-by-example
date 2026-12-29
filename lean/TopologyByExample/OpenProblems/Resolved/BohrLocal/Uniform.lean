/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Stages

/-!
# Uniform bounds and persistence in the bounded case

Baire gives a single bound on the number of tests for all characters.
In a countable source group one can arrange that every valid finite
set of constraints at any of finitely many translates persists in
a neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {r : D → E} {N : ℕ} [NeZero N]

theorem uniform (hD : ∀ x : D, N • x = 0) (h : Matches r) (hr : r 0 = 0) :
    ∃ m, ∀ b : Dual E, ∃ y : Fin m → Dual D, Good r b y := by
  have hcov : ⋃ n, stage r n ∅ = Set.univ :=
    eq_univ_of_forall fun b ↦ mem_iUnion.mpr (at_zero h hr b)
  obtain ⟨n, a, ha⟩ := nonempty_interior_of_iUnion_of_closed
    (fun n ↦ closed_stage hD r n ∅) hcov
  let V (b : Dual E) := {z | z - b ∈ interior (stage r n ∅)}
  have ho (b) : IsOpen (V b) := isOpen_interior.preimage (continuous_id.sub continuous_const)
  have hV : Set.univ ⊆ ⋃ b, V b := by
    intro z _
    exact mem_iUnion.mpr ⟨z - a, show z - (z - a) ∈ _ from by rwa [sub_sub_cancel]⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover V ho hV
  choose k hk using at_zero h hr
  refine ⟨n + s.sup k, fun b ↦ ?_⟩
  obtain ⟨c, hc, hbc⟩ := mem_iUnion₂.mp (hs (mem_univ b))
  have hh := stage_add (show b - c ∈ stage r n ∅ from interior_subset hbc)
    (stage_mono (Finset.le_sup hc) (hk c))
  rw [sub_add_cancel] at hh
  obtain ⟨y, hy, -⟩ := hh
  exact ⟨y, hy⟩

/-- At a persistent parameter, every finite specification already achieved
by a test of the given length can still be achieved for nearby parameters. -/
def Persistent (r : D → E) (n : ℕ) (b : Dual E) :=
  ∀ S : Finset D, b ∈ stage r n S → stage r n S ∈ 𝓝 b

theorem persistent_shifts [Countable D] (hD : ∀ x : D, N • x = 0)
    (r : D → E) (n : ℕ) {I : Type} [Countable I] (s : I → Dual E) :
    ∃ b, ∀ i, Persistent r n (b + s i) := by
  by_contra hn
  let T (j : I × Finset D) := stage r n j.2
  let e (i : I) := Homeomorph.addRight (s i)
  let F (j : I × Finset D) := e j.1 ⁻¹' (T j \ interior (T j))
  have hc (j) : IsClosed (F j) := ((closed_stage hD r n j.2).sdiff
    isOpen_interior).preimage (e j.1).continuous
  have hcov : ⋃ j, F j = Set.univ := by
    refine eq_univ_of_forall fun b ↦ ?_
    unfold Persistent at hn
    push Not at hn
    obtain ⟨i, S, hs, hnot⟩ := hn b
    exact mem_iUnion.mpr ⟨(i, S), hs, fun h ↦ hnot (mem_interior_iff_mem_nhds.mp h)⟩
  obtain ⟨j, x, hx⟩ := nonempty_interior_of_iUnion_of_closed hc hcov
  have hsub : (e j.1) '' interior (F j) ⊆ T j := by
    rintro _ ⟨_, hy, rfl⟩
    have hm := interior_subset hy
    exact hm.1
  have ho := (e j.1).isOpenMap (interior (F j)) isOpen_interior
  have hm : e j.1 x ∈ T j \ interior (T j) := (show x ∈ F j from interior_subset hx)
  exact hm.2 (interior_maximal hsub ho (mem_image_of_mem _ hx))

end TopologyByExample.OpenProblems.Resolved.BohrLocal
