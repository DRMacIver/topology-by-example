/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RelativeCompactTraces
import all TopologyByExample.Theorems.CompactGameBounds
import all TopologyByExample.Theorems.CompactIdealLayers
import all TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.LeafBundle027
import TopologyByExample.Theorems.SparseTwin081

/-!
# Countable spaces with a winning strategy in the k-Menger game

At each history, retain one next move for each point the strategy can miss.
The points the strategy must cover have a compact bound. The resulting
countable tree gives a cofinal family of compact subsets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames

open SatE CompactTests

variable {X : Type*} [TopologicalSpace X]

private def unavoidable (F : (ℕ → Set (Set X)) → ℕ → Set (Set X))
    (p : ℕ → Set (Set X)) (n : ℕ) : Set X :=
  {x | ∀ U, Legal .compact U → x ∈ ⋃₀ F (extend p n U) n}

private theorem relative_unavoidable {F : (ℕ → Set (Set X)) → ℕ → Set (Set X)}
    (hw : ∀ U : ℕ → Set (Set X), (∀ n, Legal .compact (U n)) →
      ∀ n, F U n ⊆ U n ∧ (F U n).Finite)
    {p : ℕ → Set (Set X)} {n : ℕ} (hp : ∀ i < n, Legal .compact (p i)) :
    WayBelowOpen (unavoidable F p n) univ := by
  refine ⟨subset_univ _, fun U ho hc ↦ ?_⟩
  by_cases h : univ ∈ unions U
  · obtain ⟨V, hv, hf, he⟩ := h
    exact ⟨V, hv, hf, he.symm ▸ subset_univ _⟩
  have hU : Legal .point U := by
    refine ⟨?_, ho, fun hn ↦ (hn rfl).elim, ?_⟩
    · by_contra he
      exact h ⟨U, Subset.rfl, by simp [not_nonempty_iff_eq_empty.mp he],
        eq_univ_of_forall fun x ↦ hc (mem_univ x)⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨u, hu, hx⟩ := hc (mem_univ x)
    exact ⟨u, hu, singleton_subset_iff.mpr hx⟩
  have hl := unions_legal (k := .compact) (fun _ hs ↦ hs) hU h
  have legal (i) : Legal .compact (extend p n (unions U) i) := by
    rcases lt_or_ge i n with hi | hi
    · rw [extend_of_lt hi]
      exact hp i hi
    rw [extend_of_le hi]
    exact hl
  obtain ⟨hs, hf⟩ := hw _ legal n
  rw [extend_of_le le_rfl] at hs
  obtain ⟨V, hv, hfin, hsub⟩ := flatten_finite hs hf
  exact ⟨V, hv, hfin, fun _ hx ↦ hsub (hx _ hl)⟩

/-- A countable strategically k-Menger space is hemicompact. -/
theorem hemi_of_countable_strategicallyKMenger [Countable X]
    (h : Wins .compact .fin .history X) : Hemicompact X := by
  classical
  have sigma : SigmaCompactSpace X := by
    refine SigmaCompactSpace.of_countable (range fun x : X ↦ {x}) (countable_range _) ?_ ?_
    · rintro _ ⟨_, rfl⟩
      exact isCompact_singleton
    · exact eq_univ_of_forall fun x ↦ ⟨{x}, mem_range_self x, rfl⟩
  obtain ⟨F, hF, hw⟩ := h.out
  have bound {p n} (hp : ∀ i < n, Legal .compact (p i)) :
      ∃ K : Set X, IsCompact K ∧ unavoidable F p n ⊆ K :=
    StrategicBounds.of_sigmaCompact h _ (relative_unavoidable (fun U hu ↦ (hw U hu).1) hp)
  let D := {U : Set (Set X) // Legal .compact U}
  rcases isEmpty_or_nonempty D with hD | hD
  · obtain ⟨K, hk, hs⟩ := bound (p := fun _ ↦ ∅) (n := 0) (by simp)
    exact ⟨fun _ ↦ K, fun _ ↦ hk, fun _ _ ↦
      ⟨0, fun _ _ ↦ hs fun U hu ↦ isEmptyElim (α := D) ⟨U, hu⟩⟩⟩
  have : Nonempty X := by
    obtain ⟨U, hU⟩ := hD
    obtain ⟨u, hu, -⟩ := hU.2.2.2 ∅ isCompact_empty
    by_contra! he
    exact hU.2.2.1 (by simp) ((eq_univ_of_forall fun x ↦ isEmptyElim x : u = univ) ▸ hu)
  obtain ⟨x, hx⟩ := exists_surjective_nat X
  have step (p : ℕ → Set (Set X)) (n k : ℕ) : ∃ U, Legal .compact U ∧
      (x k ∉ unavoidable F p n → x k ∉ ⋃₀ F (extend p n U) n) := by
    by_cases ha : x k ∈ unavoidable F p n
    · exact ⟨hD.some.val, hD.some.property, fun h ↦ (h ha).elim⟩
    unfold unavoidable at ha
    simp only [mem_ofPred_eq, not_forall] at ha
    obtain ⟨U, hu, hmiss⟩ := ha
    exact ⟨U, hu, fun _ ↦ hmiss⟩
  choose c legal miss using step
  choose K hk hs using fun s : List ℕ ↦ bound (legal_node legal s)
  obtain ⟨a, ha⟩ := exists_surjective_nat (List ℕ)
  refine ⟨K ∘ a, fun n ↦ hk (a n), fun C hC ↦ ?_⟩
  by_contra! hn
  have outside (s : List ℕ) : ∃ k, x k ∈ C ∧ x k ∉ K s := by
    obtain ⟨n, rfl⟩ := ha s
    obtain ⟨y, hy, he⟩ := not_subset.mp (hn n)
    obtain ⟨k, rfl⟩ := hx y
    exact ⟨k, hy, he⟩
  choose g hg hout using outside
  have hp (n : ℕ) : Legal .compact (play c g n) := by
    rw [play_def]
    exact legal _ _ _
  obtain ⟨u, hu, hcu⟩ := (hw (play c g) hp).2 C hC
  obtain ⟨n, hn⟩ := mem_iUnion.mp hu
  rw [response_play (fun U V n he ↦ hF U V n he) g n,
    play_def (c := c) (g := g) (n := n)] at hn
  have hm := miss _ _ _ (mt (fun h ↦ hs (path g n) h) (hout (path g n)))
  rw [length_path] at hm
  exact hm ⟨u, hn, hcu (hg _)⟩

end TopologyByExample.CoverGames

end
