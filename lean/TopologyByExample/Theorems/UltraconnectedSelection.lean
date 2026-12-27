/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GerlitsNagyDelta
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Operators.CoverSelection
import all TopologyByExample.Theorems.CoverGames

/-!
# Cover properties of ultraconnected spaces

If closing a cover under lower limits fails to give the whole space, we can keep
this failure while restricting each successive coordinate to a finite set.
Common specializations in the factors then give a contradiction to openness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.SelectionPrinciples

open CoverGames TopologicalSpace

variable {X : Type*} [TopologicalSpace X]

private theorem common_specialization [Nonempty X] [UltraconnectedSpace X] (F : Finset X) :
    ∃ z : X, ∀ x ∈ F, x ⤳ z := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨Classical.arbitrary X, by simp⟩
  | @insert x F _ ih =>
    obtain ⟨y, hy⟩ := ih
    obtain ⟨z, hx, hz⟩ := UltraconnectedSpace.exists_specializes x y
    refine ⟨z, fun a ha ↦ ?_⟩
    rcases Finset.mem_insert.mp ha with rfl | h
    · exact hx
    exact (hy a h).trans hz

private theorem nonempty_of_legal_omega {U : Set (Set X)} (hu : Legal .omega U) :
    Nonempty X := by
  obtain ⟨A, ha⟩ := hu.1
  obtain ⟨x, -⟩ := (ne_univ_iff_exists_notMem _).mp fun he : A = univ ↦
    hu.2.2.1 (by nofun) (he ▸ ha)
  exact ⟨x⟩

/-- In an ultraconnected space every countable open subcover of an ω-cover
is already an ω-subcover. -/
theorem omegaLindelof_of_ultraconnected (hu : UltraconnectedSpace X)
    (hl : LindelofSpace X) : CountableSubcover .omega X := by
  constructor
  intro U hU
  have := nonempty_of_legal_omega hU
  have hc : univ ⊆ ⋃ A : U, (A.val : Set X) := by
    intro x _
    obtain ⟨A, ha, hx⟩ := hU.2.2.2 {x} (finite_singleton x)
    exact mem_iUnion.mpr ⟨⟨A, ha⟩, hx rfl⟩
  obtain ⟨V, hv, hm⟩ := isLindelof_univ.elim_countable_subcover
    (fun A : U ↦ A.val) (fun A ↦ hU.2.1 _ A.property) hc
  refine ⟨_, image_subset_iff.mpr (fun A _ ↦ A.property), hv.image Subtype.val, ?_⟩
  intro F hF
  change F.Finite at hF
  obtain ⟨z, hz⟩ := common_specialization hF.toFinset
  obtain ⟨A, ha, hx⟩ := mem_iUnion₂.mp (hm (mem_univ z))
  exact ⟨A.val, mem_image_of_mem _ ha, fun x h ↦
    (hz _ (hF.mem_toFinset.mpr h)).mem_open (hU.2.1 _ A.property) hx⟩

/-- In an ultraconnected space any winning open-cover strategy also works
against ω-covers, with the same selection size and information. -/
theorem omegaWins_of_ultraconnected (hu : UltraconnectedSpace X) {r : Size} {m : Memory}
    (h : Wins .point r m X) : Wins .omega r m X := by
  obtain ⟨G, hg, hw⟩ := h.out
  refine ⟨G, hg, fun U hU ↦ ?_⟩
  have := nonempty_of_legal_omega (hU 0)
  have hl (n : ℕ) : Legal .point (U n) := by
    refine ⟨(hU n).1, (hU n).2.1, fun he ↦ (he rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    exact (hU n).2.2.2 _ (finite_singleton x)
  obtain ⟨hs, hc⟩ := hw U hl
  refine ⟨hs, ?_⟩
  intro F hF
  change F.Finite at hF
  obtain ⟨z, hz⟩ := common_specialization hF.toFinset
  obtain ⟨A, ha, hA⟩ := hc {z} ⟨z, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp ha
  exact ⟨A, ha, fun x hx ↦ (hz _ (hF.mem_toFinset.mpr hx)).mem_open
    ((hU n).2.1 _ ((hs n).1 hn)) (hA rfl)⟩

/-- For an ultraconnected space, eventual coverage of the diagonal gives
eventual coverage of every finite tuple. -/
theorem omegaHurewicz_of_ultraconnected (hu : UltraconnectedSpace X)
    (h : Hurewicz X) : OmegaHurewicz X := by
  rcases isEmpty_or_nonempty X with he | he
  · exact OmegaGamma.of_countable.omegaHurewicz
  intro k
  apply Hurewicz.of_select
  intro U hU
  let d (x : X) : Fin k → X := fun _ ↦ x
  have hd : Continuous d := continuous_pi fun _ ↦ continuous_id
  have hc (n : ℕ) (x : X) : ∃ A : U n, x ∈ d ⁻¹' A.val := by
    obtain ⟨A, ha, hx⟩ := (hU n).covers (d x)
    exact ⟨⟨A, ha⟩, hx⟩
  obtain ⟨F, hF⟩ := h.select (fun n (A : U n) ↦ d ⁻¹' A.val)
    (fun n A ↦ ((hU n).isOpen _ A.property).preimage hd) hc
  refine ⟨F, fun t ↦ ?_⟩
  obtain ⟨z, hz⟩ := common_specialization (finite_range t).toFinset
  have ht : t ⤳ d z := specializes_pi.mpr fun i ↦
    hz _ ((finite_range t).mem_toFinset.mpr (mem_range_self i))
  filter_upwards [hF z] with n ⟨A, ha, hx⟩
  exact ⟨A, ha, ht.mem_open ((hU n).isOpen _ A.property) hx⟩

/-- The countable power of a countable ultraconnected space has the Gerlits–Nagy δ property. -/
theorem GerlitsNagyDelta.countable_power (hc : Countable X)
    (hu : UltraconnectedSpace X) :
    GerlitsNagyDelta (ℕ → X) := by
  classical
  intro U hu L hl hlim
  obtain ⟨A, ha⟩ := hu.1.nonempty
  obtain ⟨a, _⟩ := (ne_univ_iff_exists_notMem _).mp fun he : A = univ ↦ hu.1.not_univ (he ▸ ha)
  have : Nonempty X := ⟨a 0⟩
  obtain ⟨e, he⟩ := Countable.exists_injective_nat X
  let F (n : ℕ) := (Finset.range n).preimage e he.injOn
  let Bad (S : Set (ℕ → X)) := ¬∃ A ∈ L, S ⊆ A
  let cut (S : Set (ℕ → X)) (n k : ℕ) := {x ∈ S | x n ∈ F k}
  have hcut (S : Set (ℕ → X)) (n : ℕ) (hS : Bad S) : ∃ k, Bad (cut S n k) := by
    by_contra h
    have hgood (k : ℕ) : ∃ A ∈ L, cut S n k ⊆ A :=
      Classical.byContradiction fun hk ↦ h ⟨k, hk⟩
    choose V hv hs using hgood
    refine hS ⟨_, hlim V hv, fun x hx ↦ ?_⟩
    exact mem_iUnion.mpr ⟨e (x n) + 1, mem_iInter.mpr fun k ↦
      hs k.val ⟨hx, Finset.mem_preimage.mpr (Finset.mem_range.mpr k.property)⟩⟩
  choose! k hk using hcut
  let S : ℕ → Set (ℕ → X) := Nat.rec univ fun n s ↦ cut s n (k s n)
  have hS (n : ℕ) : S (n + 1) = cut (S n) n (k (S n) n) := rfl
  have hm : Antitone S := antitone_nat_of_succ_le fun n x hx ↦ hx.1
  by_contra h
  have hb (n : ℕ) : Bad (S n) := by
    induction n with
    | zero =>
      rintro ⟨V, hv, hs⟩
      exact h (univ_subset_iff.mp hs ▸ hv)
    | succ n ih => exact hk (S n) n ih
  choose z hz using fun n ↦ common_specialization (F (k (S n) n))
  obtain ⟨W, hw, hzw⟩ := hu.1.covers z
  obtain ⟨I, V, hv, hs⟩ := isOpen_pi_iff.mp (hu.1.isOpen _ hw) z hzw
  refine hb (I.sup id + 1) ⟨W, hl hw, fun x hx ↦ hs fun i hi ↦ ?_⟩
  have hxi : x ∈ S (i + 1) :=
    hm (Nat.succ_le_succ (Finset.le_sup (f := id) hi)) hx
  rw [hS] at hxi
  exact (hz i _ hxi.2).mem_open (hv i hi).1 (hv i hi).2

end TopologyByExample.SelectionPrinciples
