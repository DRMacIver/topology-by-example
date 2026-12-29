/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TrackSpace.Small
import Mathlib.Tactic

/-!
# The orbit topology on the labelled points

For each labelled point, sufficiently close points can be reached by
arbitrarily small homeomorphisms. It follows that the orbit topology
preserves the topology of the compact space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.TrackSpace

open Opit2Ch38To55
variable {X G : Type} [TopologicalSpace X] [CompactSpace X]

/-- The enlarged group, with the first component recording the original element. -/
abbrev Larger (G X : Type) [TopologicalSpace X] [CompactSpace X] :=
  G × (Arena X ≃ₜ Arena X)

variable [Group G] [TopologicalSpace G] {act : G → X → X}

/-- Change the distinguished track only. -/
def onArena (ha : IsGAction act) (g : G) (p : Arena X) : Arena X := (onLabels ha g p.1, p.2)

theorem arena_action (ha : IsGAction act) : IsGAction (onArena ha) := by
  have hl := labels_action ha
  exact ⟨(hl.1.comp (continuous_fst.prodMk continuous_snd.fst)).prodMk continuous_snd.snd,
    fun p ↦ Prod.ext (hl.2.1 p.1) rfl, fun g k p ↦ Prod.ext (hl.2.2 g k p.1) rfl⟩

/-- Graph of the action on the enlarged space. -/
def graph (ha : IsGAction act) : G →* Larger G X :=
  (MonoidHom.id G).prod (toHomeos (arena_action ha))

theorem graph_embedding (ha : IsGAction act) : IsEmbedding (graph ha : G → Larger G X) :=
  Function.LeftInverse.isEmbedding (f := Prod.fst) (fun _ ↦ rfl) continuous_fst
    (continuous_id.prodMk (continuous_toHomeos (arena_action ha)))

theorem graph_place (ha : IsGAction act) (g : G) (x : X) :
    (graph ha g).2 (place x) = place (act g x) := rfl

omit [TopologicalSpace G] in
theorem reachable (x y : X) : ∃ p : Larger G X, p.2 (place x) = place y := by
  refine ⟨(1, transfer ⟨∅, 1, one_pos⟩ (x, y, 0)), ?_⟩
  exact transfer_place _ x y 0 (by simp)

omit [CompactSpace X] in
theorem close_tests (x : X) (a : Test C(X, ℝ)) :
    ∀ᶠ y in 𝓝 x, ∀ f ∈ a.sample, |f x - f y| ≤ a.tol := by
  refine (eventually_all_finset _).mpr fun f _ ↦ ?_
  have hc : Continuous fun y ↦ |f x - f y| := by fun_prop
  exact (hc.continuousAt.eventually (gt_mem_nhds (by simpa using a.pos))).mono
    fun _ h ↦ le_of_lt h

theorem orbit_continuous [IsTopologicalGroup G] (b : X) {Q : Type} [TopologicalSpace Q]
    (q : Larger G X → Q) (hq : IsQuotientMap q) (e : X → Q)
    (he : ∀ x p, e x = q p ↔ place x = p.2 (place b)) : Continuous e := by
  rw [continuous_iff_continuousAt]
  intro x U hU
  change U ∈ 𝓝 (e x) at hU
  change ∀ᶠ y in 𝓝 x, e y ∈ U
  by_contra h
  obtain ⟨p, hp⟩ := hq.surjective (e x)
  have H (u : Index X) : ∃ y, e y ∉ U ∧ move x y u (place x) = place y := by
    obtain ⟨y, hy, hs⟩ :=
      ((not_eventually.mp h).and_eventually (close_tests x (probe u))).exists
    exact ⟨y, hy, transfer_place _ x y _ hs⟩
  choose y hy hm using H
  have ht : Tendsto (fun u ↦ ((1 : G), move x (y u) u) * p) (fine X) (𝓝 p) := by
    simpa only [show ((1 : G), (1 : Arena X ≃ₜ Arena X)) = (1 : Larger G X) from rfl,
      one_mul] using (tendsto_const_nhds (x := (1 : G)) |>.prodMk_nhds
        (tendsto_move x y)).mul_const p
  obtain ⟨u, hu⟩ := ((hq.continuous.continuousAt.tendsto.comp ht).eventually
    (show ∀ᶠ z in 𝓝 (q p), z ∈ U from hp.symm ▸ hU)).exists
  apply hy u
  have hv : e (y u) = q (((1 : G), move x (y u) u) * p) := by
    apply (he _ _).mpr
    change place (y u) = move x (y u) u (p.2 (place b))
    rw [← (he x p).mp hp.symm, hm]
  exact hv.symm ▸ hu

end TopologyByExample.OpenProblems.Resolved.TrackSpace
