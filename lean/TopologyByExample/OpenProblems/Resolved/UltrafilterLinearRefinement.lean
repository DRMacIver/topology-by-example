/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
import TopologyByExample.Theorems.TinyBundle006

/-!
# Linear refinements of free ultrafilters

If a free ultrafilter admits a linear refinement, each refined set belongs to the
ultrafilter. A countable list of refined sets cannot be coinitial, since a
pseudointersection of the list would then work for the whole ultrafilter.
Thus the list admits a lower bound in the ultrafilter. Row tails supply a
counterexample, bounding the linear refinement cardinal by the continuum.

This file was written by GPT-6.3 Astra (OpenAI's AI model) via Codex working under
the direction of Deklan Webster.
-/

open Filter Set
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.UltrafilterLinearRefinement

open CardinalCharacteristics SelectionAndReals LinkedMatrix

private def Refines (F : Set (Set ℕ)) : Prop :=
  ∃ r : Set ℕ → Set ℕ,
    (∀ A ∈ F, r A ⊆ A ∧ (r A).Infinite) ∧
    ∀ A ∈ F, ∀ B ∈ F, (r A \ r B).Finite ∨ (r B \ r A).Finite

private theorem bound (u : Ultrafilter ℕ) (hu : (u : Filter ℕ) ≤ cofinite)
    (hr : Refines (u : Filter ℕ).sets) (T : ℕ → Set ℕ) (ht : ∀ n, T n ∈ u) :
    ∃ H ∈ u, ∀ n, (H \ T n).Finite := by
  obtain ⟨r, hr, hc⟩ := hr
  have hm (A : Set ℕ) (ha : A ∈ u) : r A ∈ u := by
    rcases u.mem_or_compl_mem (r A) with h | h
    · exact h
    obtain ⟨hs, hi⟩ := hr _ h
    rcases hc _ ha _ h with hf | hf
    · exact ((hr _ ha).2 (hf.subset (by grind))).elim
    · exact (hi (hf.subset (by grind))).elim
  have hs : HasSFIP (range fun n => r (T n)) := by
    intro G hg
    apply hasSFIP_ultrafilter_sets hu G
    intro A hA
    obtain ⟨n, rfl⟩ := hg hA
    exact hm _ (ht n)
  obtain ⟨Y, hy, hp⟩ := hasPseudoIntersection_of_countable hs (countable_range _)
  obtain ⟨B, hb, hn⟩ : ∃ B ∈ u, ¬ (Y \ B).Finite := by
    by_contra! hf
    exact not_hasPseudoIntersection_ultrafilter_sets u ⟨Y, hy, hf⟩
  refine ⟨r B, hm _ hb, fun n => ?_⟩
  have ht' : r (T n) ⊆ T n := (hr _ (ht n)).1
  rcases hc _ hb _ (ht n) with h | h
  · exact h.subset (by grind)
  · have hy' : (Y \ r (T n)).Finite := hp _ ⟨n, rfl⟩
    have hb' := (hr _ hb).1
    exact (hn ((hy'.union h).subset (by grind))).elim

private theorem witness : ∃ F, HasSFIP F ∧ ¬ Refines F := by
  obtain ⟨u, hu, _⟩ := exists_row_ok_ultrafilter
  obtain ⟨e⟩ : Nonempty (Ground ≃ ℕ) :=
    Cardinal.eq.mp ((Cardinal.mk_eq_aleph0 Ground).trans Cardinal.mk_nat.symm)
  have he : (u.map e : Filter ℕ) ≤ cofinite :=
    e.injective.tendsto_cofinite.mono_left (hu.trans rowFilter_le_cofinite)
  refine ⟨_, hasSFIP_ultrafilter_sets he, fun hr => ?_⟩
  let T (n : ℕ) := {i : ℕ | n ≤ (e.symm i).1}
  have ht (n : ℕ) : T n ∈ u.map e := by
    change e ⁻¹' T n ∈ u
    simpa [T, preimage] using hu (row_tail_mem n)
  obtain ⟨H, hH, htH⟩ := bound _ he hr T ht
  apply no_row_pseudointersection hu
  refine ⟨e ⁻¹' H, hH, fun n => ?_⟩
  have heq : e ⁻¹' T n = {z : Ground | n ≤ z.1} := by ext; simp [T]
  rw [← heq, ← preimage_sdiff]
  exact (htH n).preimage e.injective.injOn

/-- Under CH the linear refinement cardinal and the pseudointersection number
are both ℵ₁, giving the positive side of TBE-OP-2626. -/
public theorem equality (hc : (𝔠 : Cardinal.{0}) = ℵ₁) :
    PseudoIntersectionEqualsLinearlyRefinablePStar := by
  obtain ⟨F, hs, hn⟩ := witness
  change pseudoIntersectionNumber =
    sInf {κ : Cardinal.{0} | ∃ G, HasSFIP G ∧ ¬ Refines G ∧ #G = κ}
  apply le_antisymm
  · refine le_csInf ⟨#F, F, hs, hn, rfl⟩ ?_
    rintro _ ⟨G, hG, hN, rfl⟩
    apply pseudoIntersectionNumber_le_of_witness hG
    rintro ⟨X, hi, hx⟩
    apply hN
    refine ⟨fun A => X ∩ A, fun A ha => ⟨inter_subset_right, ?_⟩, fun A _ B hb => ?_⟩
    · exact (hi.sdiff (hx _ ha)).mono (by grind)
    · exact Or.inl ((show (X \ B).Finite from hx _ hb).subset (by grind))
  · refine le_trans (b := #F) (csInf_le' ⟨F, hs, hn, rfl⟩) ?_
    rw [pseudoIntersectionNumber_eq_aleph_one_of_ch hc, ← hc]
    exact (Cardinal.mk_set_le _).trans_eq Cardinal.mk_set_nat

end TopologyByExample.OpenProblems.Resolved.UltrafilterLinearRefinement
