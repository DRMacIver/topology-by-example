/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.ClubLabels.Guess
public import TopologyByExample.Spaces.OmegaOne
public import Mathlib.SetTheory.Cardinal.Cofinality.Club
import all TopologyByExample.OpenProblems.Resolved.LabelledEfimov.Ladders

/-!
# Reading the club guesses on the space of countable ordinals

Decode the lists as in the construction of labelled interval partitions.
Intersect the club of correct guesses with a club of limit points of the
smaller club. At these stages the guesses are cofinal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, adapting work directed by Deklan Webster.
-/

open Set Order

open scoped Cardinal Ordinal

public section

namespace TopologyByExample.OpenProblems.Resolved.ClubLabels

open Forcing EfimovResolution

private def decode (B : ZFSet.{0}) : Set OmegaOne :=
  {a | (spaceOmegaOneIso a : ZFSet.{0}) ∈ B}

private theorem code_decode {B : ZFSet.{0}}
    (h : B ⊆ aleph1In (univ : Set ZFSet.{0})) : codeSpaceClub (decode B) = B := by
  ext x
  by_cases hx : x ∈ aleph1In (univ : Set ZFSet.{0})
  · obtain ⟨a, rfl⟩ := exists_spaceOmegaOneIso_eq hx
    exact spaceOmegaOneIso_mem_codeSpaceClub_iff
  exact iff_of_false (fun h ↦ hx (codeSpaceClub_subset_aleph1In _ h)) (fun hb ↦ hx (h hb))

/-- Every club has a cofinal trace on the lists at club many stages. -/
theorem traces (hg : Guesses (univ : Set ZFSet.{0})) :
    ∃ G : OmegaOne → ℕ → Set OmegaOne, ∀ A : Set OmegaOne,
      IsClub A → ∃ C : Set OmegaOne, IsClub C ∧ ∀ b ∈ C,
        ∃ k, G b k ⊆ A ∧ ∀ a < b, ∃ t ∈ G b k, a < t ∧ t < b := by
  classical
  obtain ⟨D, -, hd, hg⟩ := hg
  choose G hG using fun b : OmegaOne ↦ countable_iff_exists_subset_range.mp
    (countable_family (hd _ (spaceOmegaOneIso b).property))
  refine ⟨G, fun A hA ↦ ?_⟩
  obtain ⟨B, -, hb, hba, C, -, hc, he⟩ :=
    hg _ (mem_univ _) (isClubIn_univ_codeSpaceClub_iff.mpr hA)
  have hC : IsClub (decode C) :=
    isClubIn_univ_codeSpaceClub_iff.mp (by rwa [code_decode hc.1])
  have hun (a : OmegaOne) : ∃ t ∈ decode B, a < t := by
    obtain ⟨x, hx, ha⟩ := hb.2.1 _ (spaceOmegaOneIso a).property
    obtain ⟨t, rfl⟩ := exists_spaceOmegaOneIso_eq (hb.1 hx)
    exact ⟨t, hx, spaceOmegaOneIso_mem_iff.mp ha⟩
  choose f hf hlt using hun
  let : IsRegularCardinalOrder OmegaOne := ⟨by
    change typeLT (ω₁ : Ordinal.{0}).ToType ≤ (Order.cof (ω₁ : Ordinal.{0}).ToType).ord
    rw [Ordinal.type_toType, Ordinal.cof_toType, Cardinal.cof_omega_one]
    simp⟩
  have hd : IsClub {b : OmegaOne | ∀ a < b, f a < b} :=
    IsClub.diag cof_ne fun a ↦ isClub_Ioi (f a)
  refine ⟨_, hC.inter cof_ne hd, fun b hb' ↦ ?_⟩
  let E := B ∩ (spaceOmegaOneIso b : ZFSet.{0})
  have hE := code_decode (B := E) fun _ hx ↦ hb.1 ((ZFSet.mem_inter.mp hx).1)
  obtain ⟨k, hk⟩ := hG b (show codeSpaceClub (decode E) ∈ Forcing.apply D (spaceOmegaOneIso b)
    from hE.symm ▸ he _ hb'.1)
  refine ⟨k, ?_⟩
  rw [hk]
  exact ⟨fun _ hx ↦ spaceOmegaOneIso_mem_codeSpaceClub_iff.mp
    (hba (ZFSet.mem_inter.mp hx).1), fun a ha ↦
      ⟨f a, ZFSet.mem_inter.mpr ⟨hf a, spaceOmegaOneIso_mem_iff.mpr (hb'.2 a ha)⟩,
        hlt a, hb'.2 a ha⟩⟩

end TopologyByExample.OpenProblems.Resolved.ClubLabels
