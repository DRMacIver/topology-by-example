/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiDefs

/-!
# Countable products in the convergent strong Choquet game

Start each coordinate game at its own round, using the projections of
the marked neighbourhoods. Refine every reply into a box and impose all
active coordinate replies. Only finitely many coordinates are active at
any round. Each projected limit belongs to every projected move, even
before that coordinate started. The boxes ensure that the tuple of limits
belongs to every marked neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Topology Set Filter TopologicalSpace Function

namespace TopologyByExample.ConvergentlyStronglyChoquetSpace

variable {ι : Type*} {X : ι → Type*} [∀ i, TopologicalSpace (X i)]

private abbrev Mark (Y : Type*) := Y × Set Y

private def project (i : ι) (p : Mark (∀ i, X i)) : Mark (X i) :=
  (p.1 i, eval i '' p.2)

private theorem project_mem (i : ι) {p : Mark (∀ i, X i)} (hp : p.2 ∈ 𝓝 p.1) :
    (project i p).2 ∈ 𝓝 (project i p).1 :=
  (isOpenMap_eval i).image_mem_nhds hp

private theorem box_refinement (p : Mark (∀ i, X i)) :
    ∃ A ∈ 𝓝 p.1, p.2 ∈ 𝓝 p.1 → ∀ x : ∀ i, X i, (∀ i, x i ∈ eval i '' A) → x ∈ p.2 := by
  by_cases hp : p.2 ∈ 𝓝 p.1
  · rw [nhds_pi, Filter.mem_pi'] at hp
    obtain ⟨I, t, ht, hsub⟩ := hp
    refine ⟨_, set_pi_mem_nhds I.finite_toSet (fun i _ ↦ ht i), fun _ x hx ↦ ?_⟩
    refine hsub fun i hi ↦ ?_
    obtain ⟨y, hy, he⟩ := hx i
    rw [← he]
    exact hy i hi
  · exact ⟨univ, univ_mem, fun h ↦ (hp h).elim⟩

/-- Countable products preserve convergent strong Choquet strategies. -/
theorem pi [Countable ι] (h : ∀ i, ConvergentlyStronglyChoquetSpace (X i)) :
    ConvergentlyStronglyChoquetSpace (∀ i, X i) := by
  obtain ⟨r, hr⟩ := exists_injective_nat ι
  choose V hv hw using h
  choose A ha hs using box_refinement (X := X)
  let R (n : ℕ) (t : Fin n → Mark (∀ i, X i)) (p : Mark (∀ i, X i)) (i : ι) :=
    V i (n - r i) (fun j ↦ project i (t ⟨r i + j, by omega⟩)) (project i p)
  let I (n : ℕ) := r ⁻¹' Iic n
  refine ⟨fun n t p ↦ A p ∩ (I n).pi (R n t p), ?_, ?_⟩
  · intro n t p hp
    have hI : (I n).Finite := (finite_Iic n).preimage hr.injOn
    refine ⟨inter_mem (ha p) (set_pi_mem_nhds hI fun i _ ↦ ?_), ?_⟩
    · exact (hv i _ _ _ (project_mem i hp)).1
    · exact fun x hx ↦ hs p hp x fun i ↦ mem_image_of_mem _ hx.1
  intro p hp hn
  have hanti : Antitone (fun n ↦ (p n).2) := by
    refine antitone_nat_of_succ_le fun n x hx ↦ ?_
    exact hs _ (hp n) x fun i ↦ mem_image_of_mem _ (hn n hx).1
  let play (i : ι) (n : ℕ) := project i (p (r i + n))
  have legal (i : ι) (n : ℕ) :
      (play i (n + 1)).2 ⊆ V i n (fun j ↦ play i j) (play i n) := by
    rintro _ ⟨x, hx, rfl⟩
    rw [← Nat.add_assoc] at hx
    have hx' := (hn (r i + n) hx).2 i (show r i ≤ r i + n from Nat.le_add_right _ _)
    change x i ∈ V i (r i + n - r i) (fun j ↦ play i j) (play i n) at hx'
    rwa [Nat.add_sub_cancel_left] at hx'
  choose x hx hbase using fun i ↦ hw i (play i) (fun n ↦ project_mem i (hp _)) (legal i)
  have hall (i : ι) (n : ℕ) : x i ∈ eval i '' (p n).2 :=
    image_mono (hanti (Nat.le_add_left n (r i))) (hx i n)
  refine ⟨x, fun n ↦ hs _ (hp n) x fun i ↦ ?_, ?_⟩
  · exact image_mono (fun y hy ↦ (hn n hy).1) (hall i (n + 1))
  intro U hU
  rw [nhds_pi, Filter.mem_pi'] at hU
  obtain ⟨J, t, ht, hsub⟩ := hU
  have hcoord (i) : ∀ᶠ n in atTop, eval i '' (p n).2 ⊆ t i := by
    obtain ⟨m, hm⟩ := hbase i _ (ht i)
    exact eventually_atTop.2 ⟨r i + m, fun n hn ↦ (image_mono (hanti hn)).trans hm⟩
  obtain ⟨n, hN⟩ := ((eventually_all_finset J).2 (fun i _ ↦ hcoord i)).exists
  exact ⟨n, fun y hy ↦ hsub fun i hi ↦ hN i hi (mem_image_of_mem _ hy)⟩

/-- Countable powers preserve convergent strong Choquet strategies. -/
theorem power {Y : Type*} [TopologicalSpace Y] (h : ConvergentlyStronglyChoquetSpace Y) :
    ConvergentlyStronglyChoquetSpace (ℕ → Y) :=
  pi fun _ ↦ h

end TopologyByExample.ConvergentlyStronglyChoquetSpace
