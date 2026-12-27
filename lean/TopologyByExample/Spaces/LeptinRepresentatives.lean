/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeptinPatterns
public import TopologyByExample.Spaces.RankedPHeights

/-!
# Representatives for countable sets of columns

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Leptin

open RankedP

variable {I J D : Type}

theorem omega_size : #OmegaOne = ℵ₁ := by
  change #((Ordinal.omega 1 : Ordinal.{0}).ToType) = _
  rw [mk_toType, Ordinal.card_omega]

theorem prior_countable {f : Set I → Set I}
    (hf : ∀ S : Set I, S.Countable → (f S).Countable) (r : OmegaOne) :
    (before f r).Countable := by
  have h (s : OmegaOne) : (stage f s).Countable := by
    induction s using WellFoundedLT.induction with
    | ind s ih =>
      have : Countable (Iio s) := (OmegaOne.countable_Iio s).to_subtype
      have hb : (before f s).Countable := countable_iUnion fun t ↦ ih t.val t.property
      rw [stage_eq]
      exact hb.union (hf _ hb)
  have : Countable (Iio r) := (OmegaOne.countable_Iio r).to_subtype
  exact countable_iUnion fun _ ↦ h _

/-- Select one point for each restricted pattern on finitely many rows. -/
theorem sample [Countable J] (x : D → Power I J) (S : Set I) :
    ∃ E : Set D, (S.Countable → E.Countable) ∧
      ∀ d R, ∃ e ∈ E, x e ∈ window (x d) R S := by
  let t (R) (d : D) := pattern (x d) R ∩ (Set.univ ×ˢ S)
  choose r hr using fun R (z : range (t R)) ↦ show ∃ d, t R d = z.val from z.property
  refine ⟨⋃ R, range (r R), fun hs ↦ countable_iUnion fun R ↦ ?_, fun d R ↦ ?_⟩
  · have hc : (range (t R)).Countable := by
      apply (countable_ofPred_finite_subset ((countable_univ (α := J)).prod hs)).mono
      rintro _ ⟨d, rfl⟩
      exact ⟨(pattern_finite _ _).inter_of_left _, inter_subset_right⟩
    have := hc.to_subtype
    exact countable_range _
  let z : range (t R) := ⟨t R d, mem_range_self d⟩
  refine ⟨r R z, mem_iUnion.mpr ⟨R, mem_range_self z⟩, fun j hj i hi ↦ ?_⟩
  have h := Set.ext_iff.mp (hr R z) (j, i)
  exact ⟨fun he ↦ (h.mp ⟨⟨hj, he⟩, mem_univ _, hi⟩).1.2,
    fun hd ↦ (h.mpr ⟨⟨hj, hd⟩, mem_univ _, hi⟩).1.2⟩

/-- Accept countably many tests at each chosen point. They all
belong to a common set admitting representatives on each countable
subset of it, for tests in any finite set of rows. -/
theorem representatives [Countable J] (x : D → Power I J) (L : D → Set I)
    (hc : ∀ d, (L d).Countable) :
    ∃ (M : Set I) (E : Set D), #E ≤ ℵ₁ ∧ (∀ e ∈ E, L e ⊆ M) ∧
      ∀ K ⊆ M, K.Countable → ∀ d R, ∃ e ∈ E, x e ∈ window (x d) R K := by
  choose B hb hs using sample x
  let f (S : Set I) := ⋃ d ∈ B S, L d
  have hf (S : Set I) (h : S.Countable) : (f S).Countable :=
    (hb S h).biUnion fun _ _ ↦ hc _
  let M := ⋃ r : OmegaOne, stage f r
  let E := ⋃ r : OmegaOne, B (before f r)
  refine ⟨M, E, ?_, ?_, fun K hk hK d R ↦ ?_⟩
  · apply (mk_iUnion_le _).trans
    exact mul_le_of_le aleph0_lt_aleph_one.le omega_size.le (ciSup_le' fun r ↦
      (hb _ (prior_countable hf r)).le_aleph0.trans aleph0_lt_aleph_one.le)
  · intro e he
    obtain ⟨r, hr⟩ := mem_iUnion.mp he
    refine Subset.trans ?_ (subset_iUnion (stage f) r)
    rw [stage_eq]
    exact fun _ hi ↦ Or.inr (mem_biUnion hr hi)
  have := hK.to_subtype
  obtain ⟨r, hr⟩ := stage_capture hk bound_countable
  obtain ⟨e, he, ha⟩ := hs (before f r) d R
  exact ⟨e, mem_iUnion.mpr ⟨r, he⟩, fun j hj ↦ (ha j hj).mono hr⟩

end TopologyByExample.Leptin
