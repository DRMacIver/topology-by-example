/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CohenRowTraces.Representatives
public import TopologyByExample.Theorems.GroupableHurewicz
import all TopologyByExample.Theorems.CoverGames

/-!
# Single selections from ω-covers under the Cohen trace hypothesis

Find representatives for all the sets in a sequence of countable ω-covers
at once. With the covering number of category above ℵ₁, a single selection
can cover every finite set of representatives.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Cardinal Ordinal Set Filter

namespace TopologyByExample.CoverGames

open SelectionPrinciples SetTheory.CohenRowTraces

variable {X : Type*} [TopologicalSpace X]

open CardinalCharacteristics

private theorem small_selection (h : Hypothesis) (hr : Wins .point .one .sequence X)
    (hb : BoundedCovers X) (hne : Nonempty X)
    (V : ℕ → ℕ → Set X) (ho : ∀ n j, IsOpen (V n j))
    (hc : ∀ n (s : Finset X), ∃ j, (s : Set X) ⊆ V n j) :
    ∃ g : ℕ → ℕ, ∀ s : Finset X, ∃ n, (s : Set X) ⊆ V n (g n) := by
  classical
  obtain ⟨I, p, hi, hrep⟩ := exists_open_representatives h hr hb hne
    (fun j ↦ V j.unpair.1 j.unpair.2) (fun _ ↦ ho _ _)
  choose q hq using hrep
  have hf : #(Finset I) ≤ ℵ₁ := by
    have hle : #(Finset I) ≤ #(List I) := mk_le_of_surjective List.toFinset_surjective
    exact (hle.trans (mk_list_le_max I)).trans (max_le aleph0_lt_aleph_one.le hi)
  choose f hcov using fun (s : Finset I) n ↦ hc n (s.image p)
  obtain ⟨g, hg⟩ := hasCommonMatch_iff.mpr h.2.2 _ hf f
  refine ⟨g, fun s ↦ ?_⟩
  obtain ⟨n, hn⟩ := hg (s.image q)
  refine ⟨n, fun x hx ↦ ?_⟩
  have hpx : p (q x) ∈ V n (g n) := by
    rw [hn]
    exact hcov _ n (Finset.mem_image_of_mem p (Finset.mem_image_of_mem q hx))
  have hstep := hq x (Nat.pair n (g n))
  rw [Nat.unpair_pair] at hstep
  exact hstep hpx

/-- In the Cohen model, a Rothberger space with bounded countable covers
and countable ω-subcovers is ω-Rothberger. -/
theorem omegaRothberger_of_cohen_bounded (h : Hypothesis) (hr : Wins .point .one .sequence X)
    (hb : BoundedCovers X) (hl : CountableSubcover .omega X) :
    Wins .omega .one .sequence X := by
  classical
  apply of_sOne_omega
  intro U hu
  have hne : Nonempty X := by
    by_contra hempty
    obtain ⟨u, hu'⟩ := (hu 0).1.nonempty
    have he : u = Set.univ := eq_univ_of_forall fun x ↦ (hempty ⟨x⟩).elim
    exact (hu 0).1.not_univ (he ▸ hu')
  have thin (n) : ∃ v : ℕ → Set X, (∀ j, v j ∈ U n) ∧
      ∀ s : Finset X, ∃ j, (s : Set X) ⊆ v j := by
    have legal : Legal .omega (U n) := by
      refine ⟨(hu n).1.nonempty, (hu n).1.isOpen, fun _ ↦ (hu n).1.not_univ, fun s hs ↦ ?_⟩
      change s.Finite at hs
      simpa only [hs.coe_toFinset] using (hu n).2.finite_subset hs.toFinset
    obtain ⟨B, hsub, hb, hc⟩ := hl.out _ legal
    obtain ⟨u, hm, -⟩ := hc ∅ finite_empty
    obtain ⟨v, rfl⟩ := hb.exists_eq_range ⟨u, hm⟩
    refine ⟨v, fun j ↦ hsub (mem_range_self j), fun s ↦ ?_⟩
    obtain ⟨_, ⟨j, rfl⟩, hj⟩ := hc s s.finite_toSet
    exact ⟨j, hj⟩
  choose V hv hc using thin
  obtain ⟨g, hg⟩ := small_selection h hr hb hne V
    (fun n j ↦ (hu n).1.isOpen _ (hv n j)) hc
  refine ⟨fun n ↦ V n (g n), fun n ↦ hv _ _, mem_omegaCovers_of_forall_finset_subset
    (forall_mem_range.mpr fun n ↦ (hu n).1.isOpen _ (hv n _)) ?_ (fun s ↦ ?_)⟩
  · rintro ⟨n, hn⟩
    exact (hu n).1.not_univ (hn ▸ hv n _)
  obtain ⟨n, hn⟩ := hg s
  exact ⟨_, mem_range_self n, hn⟩

/-- With the Cohen trace hypothesis, Rothberger selection, ω-Menger selection
and groupable ω-subcovers together imply ω-Rothberger selection. -/
theorem omegaRothberger_of_cohen_groupable (h : Hypothesis)
    (hr : Wins .point .one .sequence X) (hm : Wins .omega .fin .sequence X)
    (hg : OmegaChooseGroupable X) : Wins .omega .one .sequence X :=
  omegaRothberger_of_cohen_bounded h hr (hg.boundedCovers hm) hm.countable

end TopologyByExample.CoverGames
