/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.PairedCubes.Groups
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# A nonsequential product of pseudocompact sequential groups

Under diamond, both subgroups are pseudocompact and Fréchet–Urysohn.
Pairs of generating rows disagree on all sufficiently late nonmarker
coordinates. Such disagreement is sequentially closed, but the pairs
of rows have zero in their closure.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.PairedCubes

open OrdinalCombinatorics

variable {R : Seeds} {A : I → Col}

/-- Pairs that disagree at all sufficiently late nonmarker coordinates. -/
def separate (R : Seeds) (A : I → Col) : Set (group R A false × group R A true) :=
  {z | ∃ a : I, ∀ b > a, z.1.val (b, true) ≠ z.2.val (b, true)}

/-- The two entries on any old row are complementary. -/
theorem pair_mem (R : Seeds) (A : I → Col) (i : I) :
    (row R A false i, row R A true i) ∈ separate R A := by
  refine ⟨i, fun b hb ↦ ?_⟩
  change (row R A false i).val (b, true) ≠ (row R A true i).val (b, true)
  simp [row_apply, column, hb, signed]

/-- A countable set of thresholds has a strict upper bound, so disagreement
persists at the limit of every convergent sequence in this set. -/
theorem separate_seqClosed (R : Seeds) (A : I → Col) : IsSeqClosed (separate R A) := by
  intro u z hu hz
  choose a ha using hu
  obtain ⟨c, hc⟩ := exists_bound_of_countable (countable_range a)
  refine ⟨c, fun b hb ↦ ?_⟩
  have h1 := tendsto_subtype_rng.mp ((continuous_fst.tendsto z).comp hz)
  have h2 := tendsto_subtype_rng.mp ((continuous_snd.tendsto z).comp hz)
  have ht := (tendsto_pi_nhds.mp h1 (b, true)).prodMk_nhds (tendsto_pi_nhds.mp h2 (b, true))
  exact (isClosed_discrete {p : K × K | p.1 ≠ p.2}).mem_of_tendsto ht
    (Eventually.of_forall fun n ↦ ha n b (lt_trans (hc (mem_range_self n)) hb))

/-- The two factors have common zero prescriptions arbitrarily far out. -/
theorem zero_mem (h : Full R) (A : I → Col) :
    (0, 0) ∈ closure (separate R A) := by
  refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
  obtain ⟨V, hv, W, hw, hsub⟩ := mem_nhds_prod_iff.mp hu
  obtain ⟨F, hf⟩ := cylinder 0 hv
  obtain ⟨E, he⟩ := cylinder 0 hw
  obtain ⟨b, hb⟩ := exists_bound_of_countable
    ((F.countable_toSet.union E.countable_toSet).image Prod.fst)
  obtain ⟨i, hi, hq⟩ := h b 0
  have hy (s : Bool) (p : Coord) (hp : p ∈ (F : Set Coord) ∪ ↑E) :
      (row R A s i).val p = 0 := by
    have hp' : p.1 < b := hb (mem_image_of_mem _ hp)
    exact (row_early R A s i p (hp'.trans hi)).trans (hq _ hp')
  exact ⟨_, hsub ⟨hf _ (fun p hp ↦ hy false p (.inl hp)),
    he _ (fun p hp ↦ hy true p (.inr hp))⟩, pair_mem R A i⟩

/-- TBE-OP-1954. Under diamond two pseudocompact Fréchet–Urysohn groups
can have a nonsequential product. -/
theorem op1954 (h : Diamond) :
    ¬ ArhangelskiiTkachenkoGroups2.ProductTwoSequentialPseudocompactGroupsSequential := by
  obtain ⟨d⟩ := h
  obtain ⟨R, hr⟩ := exists_full d
  obtain ⟨A, ha⟩ := exists_realizing d R
  have hs (s : Bool) : SequentialSpace (group R A s) := by
    have : FrechetUrysohnSpace (group R A s) := frechet (ha s)
    infer_instance
  have hp (s : Bool) : PseudocompactSpace (group R A s) :=
    pseudocompact _ (hr.projects A s)
  intro hh
  have : SequentialSpace (group R A false × group R A true) :=
    hh (Multiplicative (group R A false)) (Multiplicative (group R A true))
      inferInstance (inferInstanceAs (T2Space (group R A false))) (hp false) (hs false)
      inferInstance (inferInstanceAs (T2Space (group R A true))) (hp true) (hs true)
  have hz := (separate_seqClosed R A).isClosed.closure_eq.subset (zero_mem hr A)
  obtain ⟨a, ha'⟩ := hz
  obtain ⟨b, hb⟩ := exists_gt a
  exact ha' b hb rfl

end TopologyByExample.OpenProblems.Resolved.PairedCubes
