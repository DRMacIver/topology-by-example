/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DowkerBounded.Transport
public import TopologyByExample.Theorems.LeafBundle021

/-!
# Eventual simultaneous success of tail systems

For each unbounded set all sufficiently high restrictions of the same finite-to-one
functions admit simultaneous avoidance. This gives a family of systems in which every
sufficiently late system hits any given countable list of unbounded sets on a club.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Order

namespace TopologyByExample.DowkerBounded

open OpenProblems.Solutions.MooreLSpace

variable {e : Ω → Ω → ℕ} {L : Ω → Ω → Finset Ω} {I : Ω → Set UnitAddCircle}
    {z : Ω → UnitAddCircle} {U : Set Ω}

/-- Each unbounded set is positive for all sufficiently late restrictions. -/
theorem eventually_positive (he : CoherentFTO e) (hu : ¬BddAbove U) :
    ∃ b, ∀ r > b, Positive (restrict e r) (up r ⁻¹' U) := by
  obtain ⟨b, hb⟩ := OmegaOne.eventually_avoids_finite_coordinates hu he.finite_le
    (fun _ _ ↦ True) (by simp)
  refine ⟨b, fun r hr F n ↦ ?_⟩
  have h := hb r hr n (up r '' (F : Set Ω)) (F.finite_toSet.image _)
    (by rintro _ ⟨a, _, rfl⟩; exact le_up r a)
  intro hbd
  apply unbounded_preimage h r
  apply hbd.mono
  intro a ha
  exact ⟨ha.1, fun y hy hy' ↦ ha.2.2.2 _ (mem_image_of_mem _ hy) (up_mono r hy')⟩

/-- On each tail keep the original values of the coherent functions, and use the common
lower-trace rule on the reindexed ordinals. -/
def family (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω)
    (z : Ω → UnitAddCircle) (I : Ω → Set UnitAddCircle) (r : Ω) : Ω → Set Ω :=
  push r (selected (restrict e r) L z I)

theorem family_below (e : Ω → Ω → ℕ) (L : Ω → Ω → Finset Ω)
    (z : Ω → UnitAddCircle) (I : Ω → Set UnitAddCircle) (r b : Ω) :
    family e L z I r b ⊆ Iio b :=
  push_below (A := selected (restrict e r) L z I) (fun _ _ ha ↦ ha.2.1) r b

/-- The cutoff can be chosen before the tail and after the countable family of tests. -/
theorem eventual_family_hits (he : CoherentFTO e) (hL : LowerTraceAxioms L)
    (hz : LinearIndependent ℤ z) (ho : ∀ x, IsOpen (I x)) (hn : ∀ x, (I x).Nonempty)
    (hg : ∀ y, Gaps (I y) 1) {V : ℕ → Set Ω} (hu : ∀ i, ¬BddAbove (V i)) :
    ∃ b, ∀ r > b, OnClub fun d ↦ ∀ i, StrongHits (family e L z I r) e r d (V i) := by
  choose c hc using fun i ↦ eventually_positive he (hu i)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range c)
  refine ⟨b, fun r hr ↦ OnClub.all fun i ↦ tail_club ?_⟩
  exact positive_strong_hits (restrict_coherent he r) hL hz ho hn hg
    (hc i r ((hb (mem_range_self i)).trans_lt hr))

/-- In ZFC there is a family of systems with unrestricted finite deletions, successful
eventually for each countable sequence of unbounded sets. -/
theorem exists_late_systems :
    ∃ A : Ω → Ω → Set Ω, (∀ r b, A r b ⊆ Iio b) ∧
      ∀ V : ℕ → Set Ω, (∀ i, ¬BddAbove (V i)) →
        ∃ b, ∀ r > b, ∃ C : Set Ω, IsClub C ∧ ∀ d ∈ C, IsSuccLimit d ∧
          ∀ i, StrongHits (A r) OmegaOne.coherentSeq r d (V i) := by
  obtain ⟨z, hz⟩ := exists_linearIndependent_omegaOne
  obtain ⟨W, ho, hn, hg⟩ := exists_window 1
  exact ⟨family OmegaOne.coherentSeq lowerTrace z (fun _ ↦ W), family_below _ _ _ _,
    fun _ hu ↦ eventual_family_hits coherentFTO_coherentSeq lowerTraceAxioms hz
      (fun _ ↦ ho) (fun _ ↦ hn) (fun _ ↦ hg) hu⟩

end TopologyByExample.DowkerBounded
