/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Threshold.ThresholdReports

/-!
# Avoiding every colour class along one play

The coherence of later colourings preserves a guessed play.
Each exceptional ordinal appears only finitely often because the inputs
to the play eventually exclude it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Threshold

open OrdinalCombinatorics Opit2Ch01To17 Order

local notation "Ω" => OrdinalCombinatorics.OmegaOne

variable {q : ℕ}

/-- Avoid the individual ordinal b and colour i in the row at b. -/
def Allowed (c : Ω → Ω → Fin q) (i : Fin q) (b x : Ω) : Prop :=
  x ≠ b ∧ (x < b → c b x ≠ i)

/-- Every finite-valued report respecting the requested exclusions and
using fewer than all colours has some play eventually respecting every exclusion. -/
def Escapes (c : Ω → Ω → Fin q) : Prop :=
  ∀ H : Report q, (∀ n v i, (H n v i).Finite) →
    (∃ j, ∀ n v, H n v j = ∅) →
    (∀ n v i, ∀ x ∈ H n v i, ∀ b ∈ v (Fin.last n), Allowed c i b x) →
    ∃ u : ℕ → Finset Ω, ∀ i b, ∀ᶠ n in atTop, ∀ x ∈ readAt H u n i, Allowed c i b x

theorem exists_escape [NeZero q] (d : DiamondSequence) : ∃ c : Ω → Ω → Fin q, Escapes c := by
  classical
  obtain ⟨R, hr⟩ := guess_reports d q
  obtain ⟨c, hc, ha⟩ := avoid_requirements R
  refine ⟨c, ?_⟩
  intro H hf hmiss hh
  obtain ⟨a, he, hsub⟩ := hr H hf
  have hmem (i) (n) : readAt H (feed a) n i ⊆ R a i := by
    rw [he]
    exact subset_iUnion (fun n ↦ readAt H (feed a) n i) n
  have havoid (i : Fin q) (b : Ω) (hb : b < a) :
      ∀ᶠ n in atTop, ∀ x ∈ readAt H (feed a) n i, Allowed c i b x :=
    (eventually_feed hb).mono fun n hn x hx ↦ hh n _ i x hx b hn
  have hm : ∃ j, R a j = ∅ := by
    obtain ⟨j, hj⟩ := hmiss
    exact ⟨j, by simp [he, reported, readAt, hj]⟩
  have hp (b) (hb : b < a) : Avoids b (R a) (c b) := by
    intro i
    obtain ⟨m, hm⟩ := eventually_atTop.mp (havoid i b hb)
    refine ((finite_lt_nat m).biUnion fun n _ ↦ hf n (fun j ↦ feed a j.val) i).subset ?_
    rintro x ⟨hx, hr, heq⟩
    rw [he] at hr
    obtain ⟨n, hn⟩ := mem_iUnion.mp hr
    exact mem_biUnion (show n ∈ {n | n < m} from
      lt_of_not_ge fun h ↦ (hm n h x hn).2 hx heq) hn
  have hne := ha a hm hp
  refine ⟨feed a, fun i b ↦ ?_⟩
  rcases lt_or_ge b a with hb | hb
  · exact havoid i b hb
  let T := {x | x < a ∧ c a x ≠ c b x}
  have ht : T.Finite := hc _ _ hb
  have ht' : ∀ᶠ n in atTop, ∀ x ∈ T, x ∈ feed a n :=
    ht.eventually_all.mpr fun _ h ↦ eventually_feed h.1
  filter_upwards [ht'] with n hn x hx
  have h := hmem i n hx
  have hx' : x < a := hsub i h
  refine ⟨(hx'.trans_le hb).ne, fun _ heq ↦ ?_⟩
  have hT : x ∈ T := ⟨hx', fun h' ↦ hne i x h (h'.trans heq)⟩
  exact (hh n (fun j ↦ feed a j.val) i x hx x (hn x hT)).1 rfl

end TopologyByExample.OpenProblems.Resolved.Threshold
