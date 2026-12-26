/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Spaces.CoherentTraces

/-!
# One choice from each ω-cover of the coherent trace space

For each finite set in each inning fix a cover member containing it, with
a common ordinal bound and a common value bound on basic neighbourhoods of
its points. Enlarge a countable initial segment to include the ordinal bounds
of one such choice for each possible set of traces and each value bound.
Repeat countably many times.

For any finite set, at its assigned value bound only finitely many entries
occur. At some step the enlargement adds none of these. The representative
chosen at that step then covers every point matching one of the original
traces on the final segment of coordinates. There are only countably many
finite sets of such traces, so each can be handled in a separate inning.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Topology

namespace TopologyByExample.CoherentTraces

open OmegaOne CoverGames

private theorem tube {U : Set (Set Point)} (hu : Legal .omega U) (F : Finset Point) :
    ∃ V ∈ U, ∃ (n : ℕ) (b : OmegaOne), ∀ x ∈ F, basic x b n ⊆ V := by
  classical
  obtain ⟨V, hv, hF⟩ := hu.2.2.2 _ F.finite_toSet
  have hV := hu.2.1 _ hv
  choose! b n h using fun x (hx : x ∈ F) ↦ hV x (hF hx)
  obtain ⟨c, hc⟩ := (F.finite_toSet.image b).bddAbove
  obtain ⟨m, hm⟩ := (F.finite_toSet.image n).bddAbove
  exact ⟨V, hv, m, c, fun x hx ↦ (basic_anti (hc (mem_image_of_mem _ hx))
    (hm (mem_image_of_mem _ hx))).trans (h x hx)⟩

private def profiles (a : OmegaOne) (F : Finset Point) := trace a '' (F : Set Point)

private theorem countable_profiles (a : OmegaOne) : (range (profiles a)).Countable := by
  refine (countable_ofPred_finite_subset (countable_trace a)).mono ?_
  rintro _ ⟨F, rfl⟩
  exact ⟨F.finite_toSet.image _, image_subset_range _ _⟩

/-- One countable enlargement suffices for all the current traces. -/
private theorem extend_bound (n : ℕ → Finset Point → ℕ) (b : ℕ → Finset Point → OmegaOne)
    (a : OmegaOne) :
    ∃ c, a ≤ c ∧ ∀ m F, ∃ G, b m G ≤ c ∧ n m G = n m F ∧ profiles a G = profiles a F := by
  let key (p : ℕ × Finset Point) := (p.1, n p.1 p.2, profiles a p.2)
  have hc : (range key).Countable := by
    refine (countable_univ.prod (countable_univ.prod (countable_profiles a))).mono ?_
    rintro _ ⟨p, rfl⟩
    exact ⟨trivial, trivial, mem_range_self _⟩
  have := hc.to_subtype
  choose r hr using fun y : range key ↦ y.property
  obtain ⟨c, h⟩ := bddAbove_of_countable
    ((countable_range fun y : range key ↦ b (r y).1 (r y).2).insert a)
  refine ⟨c, h (mem_insert _ _), fun m F ↦ ?_⟩
  let y : range key := ⟨key (m, F), mem_range_self _⟩
  have he : key (r y) = key (m, F) := hr y
  have hm : (r y).1 = m := (Prod.mk.inj he).1
  have hbc : b (r y).1 (r y).2 ≤ c := h (mem_insert_of_mem _ (mem_range_self y))
  have hpair : (n (r y).1 (r y).2, profiles a (r y).2) = (n m F, profiles a F) :=
    (Prod.mk.inj he).2
  rw [hm] at hbc hpair
  exact ⟨(r y).2, hbc, Prod.mk.inj hpair⟩

private theorem common_bound (U : ℕ → Set (Set Point)) (hu : ∀ m, Legal .omega (U m)) :
    ∃ d, ∀ m F, ∃ W ∈ U m, ∀ y, trace d y ∈ profiles d F → y ∈ W := by
  choose V hv n b h using fun m F ↦ tube (hu m) F
  choose step hstep hrep using extend_bound n b
  obtain ⟨d, hd⟩ := stable_bound step hstep
  refine ⟨d, fun m F ↦ ?_⟩
  obtain ⟨a, ha, hk⟩ := hd _
    (F.finite_toSet.biUnion fun x _ ↦ finite_low (n m F) x)
  obtain ⟨G, hg, hn, he⟩ := hrep a m F
  refine ⟨V m G, hv m G, fun y hy ↦ ?_⟩
  obtain ⟨x, hx, hxy⟩ := hy
  obtain ⟨z, hz, hzx⟩ : trace a x ∈ profiles a G := by
    rw [he]
    exact mem_image_of_mem _ hx
  apply h m G z hz
  intro t ht
  have ht' : t ∈ below (step a) := lt_of_lt_of_le ht.2 hg
  have hd' : t ∈ below d := lt_of_lt_of_le ht' ha
  have htx : t ∈ graph x := (show t ∈ trace d x by rw [hxy]; exact ⟨ht.1.1, hd'⟩).1
  have hlow : t ∈ low (n m F) x := ⟨htx, hn ▸ ht.1.2⟩
  have htk := hk ⟨mem_iUnion₂.mpr ⟨x, hx, hlow⟩, ht'⟩
  exact (show t ∈ trace a z by rw [hzx]; exact ⟨htx, htk⟩).1

private theorem select (U : ℕ → Set (Set Point)) (hu : ∀ m, Legal .omega (U m)) :
    ∃ W : ℕ → Set Point, (∀ m, W m ∈ U m) ∧ Covers .omega (range W) := by
  obtain ⟨d, hd⟩ := common_bound U hu
  obtain ⟨e, he⟩ := (countable_profiles d).exists_eq_range (range_nonempty _)
  choose F hf using fun m ↦
    (show e m ∈ range (profiles d) by rw [he]; exact mem_range_self m)
  choose W hw h using fun m ↦ hd m (F m)
  refine ⟨W, hw, fun A ha ↦ ?_⟩
  change A.Finite at ha
  obtain ⟨m, hm⟩ : profiles d ha.toFinset ∈ range e := by rw [← he]; exact mem_range_self _
  refine ⟨W m, mem_range_self _, fun y hy ↦ h m y ?_⟩
  rw [hf, hm]
  exact mem_image_of_mem _ (ha.mem_toFinset.mpr hy)

/-- The marked coherent graphs form an ω-Rothberger space in ZFC. -/
public theorem omegaRothberger : Wins .omega .one .sequence Point := by
  classical
  choose! f hf hw using select
  refine ⟨fun U n ↦ {f U n}, ?_, ?_⟩
  · intro U V n he
    rw [show U = V from funext fun i ↦ he i trivial]
  · intro U hu
    refine ⟨fun n ↦ ⟨singleton_subset_iff.mpr (hf U hu n), _, rfl⟩, fun A ha ↦ ?_⟩
    obtain ⟨_, ⟨n, rfl⟩, hA⟩ := hw U hu A ha
    exact ⟨_, mem_iUnion.mpr ⟨n, rfl⟩, hA⟩

end TopologyByExample.CoherentTraces
