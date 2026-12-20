/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.Theorems.BorelSelection
import TopologyByExample.Theorems.TinyBundle006
import TopologyByExample.Theorems.LeafBundle006
import TopologyByExample.Theorems.BorelWords

/-!
# Further consequences of the strong measure zero conjecture

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open Set Opit2Ch01To17 SelectionAndReals SpmAndArxivSurveys SelectionPrinciples

/-- For TBE-OP-0204 the conclusion already holds in the Laver model. -/
theorem op0204_of_borelConjecture (h : BorelConjecture) :
    EverySMZMeagreAdditiveImpliesBorelConjecture := fun _ ↦ h

/-- In TBE-OP-2161 the first conjunct fails under Borel's conjecture. -/
theorem not_op2161_of_borelConjecture (h : BorelConjecture) :
    ¬ KrawczykUncountableGammaSetsHausdorffDimZeroProduct := by
  rintro ⟨⟨X, hn, hg⟩, _⟩
  exact hn (countable_coe_iff.mp (GerlitsNagy.countable (X := X) hg h))

/-- The two properties in TBE-OP-2182 coincide on real domains under Borel's conjecture. -/
theorem op2182_of_borelConjecture (h : BorelConjecture) :
    TsabanS1OmegaOmegaEqualsUfinOpenOmegaInterRothberger := by
  intro X
  constructor
  · intro hx
    have hr := rothberger_of_sOne_omega_omega (X := X) hx
    have := hr.countable h
    refine ⟨?_, hr⟩
    intro U hu
    have hh := (GammaPair.gerlitsNagy_of_countable X).hurewicz
    obtain ⟨F, hf, hm⟩ := hh U (fun n ↦ (hu n).1) (fun n ↦ (hu n).2)
    exact ⟨fun n ↦ ↑(F n), fun n ↦ ⟨(F n).finite_toSet, hf n⟩,
      gammaCovers_subset_omegaCovers hm⟩
  · rintro ⟨_, hr⟩
    have := Rothberger.countable (X := X) hr h
    exact (GammaPair.gerlitsNagy_of_countable X).sOne_omega_omega

private theorem prefix_bounded (h : BorelConjecture) {G : Set (ℕ → ℤ)}
    (h0 : 0 ∈ G) (hs : ∀ m : ℕ → ℕ, ∃ c : ℕ → ℕ → ℤ, ∀ g ∈ G,
      ∃ n, ∀ k < m n, g k = c n k) :
    ∃ b : ℕ → ℕ, ∀ g ∈ G, EventuallyLeNat (fun k ↦ (g k).natAbs) b := by
  have hc := h.countable_of_prefixes hs
  obtain ⟨f, hf⟩ := (Set.countable_iff_exists_surjective ⟨0, h0⟩).mp hc
  refine ⟨fun n ↦ (Finset.range (n + 1)).sup fun i ↦ ((f i).val n).natAbs, fun g hg ↦ ?_⟩
  obtain ⟨i, hi⟩ := hf ⟨g, hg⟩
  refine ⟨i, fun k hk ↦ ?_⟩
  have he := Finset.le_sup (f := fun j ↦ ((f j).val k).natAbs)
    (Finset.mem_range.mpr (Nat.lt_succ_of_le hk))
  simpa only [hi] using he

/-- Strong measure zero precludes the unbounded group in TBE-OP-4092 under BC. -/
theorem not_op4092_of_borelConjecture (h : BorelConjecture) :
    ¬ SMZUnboundedNonMengerSubgroupOfIntPowNat := by
  rintro ⟨_, hg, hs, hu, _⟩
  obtain ⟨b, hb⟩ := prefix_bounded h hg.1 hs
  obtain ⟨g, hmem, he⟩ := hu b
  exact he (hb g hmem)

/-- The same bound rules out the Menger variant in TBE-OP-4288 under BC. -/
theorem not_op4288_of_borelConjecture (h : BorelConjecture) :
    ¬ SMZMengerUnboundedNonRothbergerSubgroupOfIntPowNat := by
  rintro ⟨_, hg, hs, _, hu, _⟩
  obtain ⟨b, hb⟩ := prefix_bounded h hg.1 hs
  obtain ⟨g, hmem, he⟩ := hu b
  exact he (hb g hmem)

end TopologyByExample.OpenProblems.Solutions
