/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiDefs
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.Door

/-!
# Convergent play in C-spaces

Respond with the interior of a principal upper set about the mark and
inside the move. The generators of these upper sets increase, each lying in
the interior of the upper set of its predecessor. A generic point of their
closure belongs to all the moves and makes them converge. Conversely a
prescribed sequence of such generators can itself be played as the marks,
forcing any winning strategy to produce a generic point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace

namespace TopologyByExample.ConvergentlyStronglyChoquetSpace

variable {X : Type*} [TopologicalSpace X]

private theorem step {x y : X} (h : y ∈ interior (saturation {x})) : SpecLE x y := by
  have hy := interior_subset h
  rwa [saturation_singleton_eq] at hy

private theorem ascending {u : ℕ → X} (h : ∀ n, u (n + 1) ∈ interior (saturation {u n}))
    {i j : ℕ} (hij : i ≤ j) : SpecLE (u i) (u j) := by
  induction hij with
  | refl => exact specLE_refl _
  | step _ ih => exact ih.trans (step (h _))

private theorem choose_lower [CSpace X] (p : X × Set X) :
    ∃ y, p.2 ∈ 𝓝 p.1 → y ∈ interior p.2 ∧ p.1 ∈ interior (saturation {y}) := by
  by_cases hp : p.2 ∈ 𝓝 p.1
  · obtain ⟨y, hy⟩ := CSpace.exists_mem_interior_saturation _ isOpen_interior _
      (mem_interior_iff_mem_nhds.mpr hp)
    exact ⟨y, fun _ ↦ hy⟩
  · exact ⟨p.1, fun h ↦ (hp h).elim⟩

/-- In a C-space one can play principal upper sets if the increasing chains
of generators admit upper bounds belonging to their closures. -/
theorem of_chains [CSpace X] (h : ∀ u : ℕ → X,
    (∀ n, u (n + 1) ∈ interior (saturation {u n})) →
    ∃ x ∈ closure (range u), ∀ n, SpecLE (u n) x) :
    ConvergentlyStronglyChoquetSpace X := by
  choose y hy using choose_lower (X := X)
  refine ⟨fun _ _ p ↦ interior (saturation {y p}), fun _ _ p hp ↦
    ⟨isOpen_interior.mem_nhds (hy p hp).2, fun z hz ↦
      interior_subset ((specLE_iff_specializes.mp (step hz)).mem_open isOpen_interior
        (hy p hp).1)⟩, ?_⟩
  intro p hp hn
  obtain ⟨x, hcl, hub⟩ := h (fun n ↦ y (p n)) fun n ↦
    hn n (interior_subset (hy _ (hp _)).1)
  refine ⟨x, fun n ↦ interior_subset ((specLE_iff_specializes.mp (hub n)).mem_open
    isOpen_interior (hy _ (hp _)).1), ?_⟩
  intro U hU
  obtain ⟨_, hz, ⟨n, rfl⟩⟩ := mem_closure_iff.mp hcl _ isOpen_interior
    (mem_interior_iff_mem_nhds.mpr hU)
  exact ⟨n + 1, fun z h ↦ interior_subset
    ((specLE_iff_specializes.mp (step (hn n h))).mem_open isOpen_interior hz)⟩

/-- Increasing chains are irreducible, so quasi-sobriety supplies their
generic points. In a C-space this yields a convergent strategy. -/
theorem of_cSpace [CSpace X] [QuasiSober X] : ConvergentlyStronglyChoquetSpace X := by
  refine of_chains fun u hu ↦ ?_
  have hirr : IsIrreducible (range u) := by
    refine ⟨range_nonempty _, ?_⟩
    rintro V W hv hw ⟨_, ⟨i, rfl⟩, hi⟩ ⟨_, ⟨j, rfl⟩, hj⟩
    exact ⟨u (max i j), mem_range_self _,
      (specLE_iff_specializes.mp (ascending hu (le_max_left _ _))).mem_open hv hi,
      (specLE_iff_specializes.mp (ascending hu (le_max_right _ _))).mem_open hw hj⟩
  obtain ⟨x, hx⟩ := QuasiSober.sober hirr.closure isClosed_closure
  exact ⟨x, hx.mem, fun n ↦ specLE_iff_specializes.mpr
    (hx.specializes (subset_closure (mem_range_self n)))⟩

/-- A C-space that is also a d-space admits a convergent strategy. -/
theorem of_dSpace [CSpace X] [DSpace X] : ConvergentlyStronglyChoquetSpace X := by
  have := soberSpace_of_cSpace_of_dSpace (X := X)
  exact of_cSpace

/-- In an Artinian space the chain of principal open neighbourhoods has a
least member, so its generator is an upper bound. -/
theorem of_artinian [h : ArtinianSpace X] : ConvergentlyStronglyChoquetSpace X := by
  have := ArtinianSpace.alexandrov (X := X)
  have := bSpace_of_alexandrovDiscrete (X := X)
  have := cSpace_of_bSpace (X := X)
  refine of_chains fun u hu ↦ ?_
  let S (n : ℕ) : Opens X := ⟨saturation {u n}, isOpen_sInter fun _ hW ↦ hW.1⟩
  obtain ⟨_, ⟨⟨n, rfl⟩, hmin⟩⟩ := h.exists_minimal (range S) (range_nonempty _)
  refine ⟨u n, subset_closure (mem_range_self _), fun i ↦ ?_⟩
  rcases le_total i n with hi | hi
  · exact ascending hu hi
  have hsub : S i ≤ S n := by
    intro x hx
    change x ∈ saturation {u i} at hx
    change x ∈ saturation {u n}
    rw [saturation_singleton_eq] at hx ⊢
    exact (ascending hu hi).trans hx
  have hz : u n ∈ saturation {u i} :=
    hmin (mem_range_self _) hsub (mem_saturation_singleton _)
  rwa [saturation_singleton_eq] at hz

/-- A convergent strategy must realize any chain for which each generator
lies in the interior of the preceding principal upper set. -/
theorem chains (h : ConvergentlyStronglyChoquetSpace X) (u : ℕ → X)
    (hu : ∀ n, u (n + 1) ∈ interior (saturation {u n})) :
    ∃ x ∈ closure (range u), ∀ n, SpecLE (u n) x := by
  obtain ⟨V, hv, hw⟩ := h
  let F (n : ℕ) (t : ∀ i < n, Set X) : Set X :=
    match n with
    | 0 => univ
    | n + 1 => saturation {u n} ∩ V n
        (fun i ↦ (u i, t i (i.isLt.trans n.lt_succ_self))) (u n, t n n.lt_succ_self)
  let U := Nat.lt_wfRel.wf.fix F
  let p (n : ℕ) := (u n, U n)
  have he (n : ℕ) :
      U (n + 1) = saturation {u n} ∩ V n (fun i ↦ p i) (p n) := by
    have eq : U (n + 1) = F (n + 1) (fun i _ ↦ U i) := WellFounded.fix_eq _ _ _
    exact eq
  have hp (n) : U n ∈ 𝓝 (u n) := by
    induction n with
    | zero =>
      have eq : U 0 = F 0 (fun i _ ↦ U i) := WellFounded.fix_eq _ _ _
      rw [eq]
      exact univ_mem
    | succ n ih =>
      rw [he]
      exact inter_mem (mem_interior_iff_mem_nhds.mp (hu n))
        ((specLE_iff_specializes.mp (step (hu n)))
          (hv n (fun i ↦ p i) (p n) ih).1)
  obtain ⟨x, hx, hb⟩ := hw p hp fun n ↦ (he n).subset.trans inter_subset_right
  refine ⟨x, mem_closure_iff.mpr fun W hW hxW ↦ ?_, fun n ↦ ?_⟩
  · obtain ⟨n, hn⟩ := hb W (hW.mem_nhds hxW)
    exact ⟨u n, hn (mem_of_mem_nhds (hp n)), mem_range_self _⟩
  · have hz : x ∈ saturation {u n} := ((he n).subset (hx (n + 1))).1
    rwa [saturation_singleton_eq] at hz

/-- The chain criterion characterizes convergent play in C-spaces. -/
theorem iff_chains [CSpace X] : ConvergentlyStronglyChoquetSpace X ↔
    ∀ u : ℕ → X, (∀ n, u (n + 1) ∈ interior (saturation {u n})) →
      ∃ x ∈ closure (range u), ∀ n, SpecLE (u n) x :=
  ⟨chains, of_chains⟩

end TopologyByExample.ConvergentlyStronglyChoquetSpace
