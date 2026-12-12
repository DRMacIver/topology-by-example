/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Refinement
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Discrete
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Pseudo
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Cover

/-!
# Weiss's compactness theorem inside a transitive model

Suppose that 𝔭 = 𝔠 > ℵ₁ in the model. On each closed piece of an open union,
a countable set is covered by finitely many members of a given cover of size
at most ℵ₁. Otherwise a pseudo-intersection produces an infinite subset meeting
each member in a finite set, contrary to countable compactness. Applying this to
a refinement controls the closure of the countable set. The discrete family
argument then gives a countable subcover on the whole closed piece.

All families chosen in the proof, including the pseudo-intersection and the
two long sequences used in the cover arguments, belong to the model.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M] {X T A : ZFSet.{0}}

/-- A countable subset of a closed piece admits a finite subcover from the small cover
of that piece. -/
theorem finite_on_countable {V D : ZFSet.{0}} (hx : X ∈ M) (ht : T ∈ M)
    (hb : BaseIn M X T) (hp : PseudoIntersectionNumberEqContinuumIn M) (hn : ¬ CHIn M)
    (ha : A ∈ M) (hao : A ⊆ T) (hi : HasInjectionIn M A (aleph1In M))
    (hv : V ∈ T) (hcov : X \ V ⊆ ZFSet.sUnion A) (hd : D ∈ M) (hdf : D ⊆ X \ V)
    (hc : IsCountableIn M D) :
    ∃ B ∈ M, B ⊆ A ∧ IsFiniteIn M B ∧ Covers D B := by
  by_contra h
  obtain ⟨P, hm, hpd, hinf, hthin⟩ := thin_set hp hn hd hc ha hi
    (fun _ hy ↦ ZFSet.mem_sUnion.mp (hcov (hdf hy)))
    (fun B hB hba hf hu ↦ h ⟨B, hB, hba, hf, hu⟩)
  exact hinf (finite_thin hx ht hb ha hao hv (fun _ hy ↦ (ZFSet.mem_sdiff.mp (hdf (hpd hy))).1)
    hm (fun _ hy ↦ (ZFSet.mem_sdiff.mp (hdf (hpd hy))).2)
    (fun _ hxx hxv ↦ ZFSet.mem_sUnion.mp (hcov (ZFSet.mem_sdiff.mpr ⟨hxx, hxv⟩))) hthin)

/-- In a model of 𝔭 = 𝔠 > ℵ₁, every perfectly normal countably compact space is compact. -/
theorem weiss (hp : PseudoIntersectionNumberEqContinuumIn M) (hn : ¬ CHIn M)
    (hx : X ∈ M) (ht : T ∈ M) (hb : BaseIn M X T) : CompactIn M X T false := by
  by_contra hnc
  obtain ⟨A, ha, hao, hi, hbad⟩ := small_bad_cover hx ht hb hnc
  obtain ⟨B, hm, hbo, hbi, hsub, hsh⟩ := shrink_family hx ht hb ha hao hi
  suffices ∃ C ∈ M, C ⊆ A ∧ IsCountableIn M C ∧ ZFSet.sUnion A ⊆ ZFSet.sUnion C by
    obtain ⟨C, hc, hca, hcc, hcov⟩ := this
    exact hbad C hc hca hcc hcov
  apply countable_subfamily hx hb ha hao
  intro V hv hcov
  have hfx : X \ V ⊆ X := fun _ hy ↦ (ZFSet.mem_sdiff.mp hy).1
  apply discrete_cover hx ht hb ha hao (sdiff_mem hx (trans ht hv)) hfx hcov
  intro D hd hdf hc
  obtain ⟨C, hC, hcb, hfin, hdc⟩ :=
    finite_on_countable hx ht hb hp hn hm hbo hbi hv (hcov.trans hsub) hd hdf hc
  obtain ⟨E, he, hea, hec, hew⟩ :=
    separate_countable hx ht hb ha hC hfin hdc (fun _ hw ↦ hsh _ (hcb hw))
  exact ⟨E, he, hea, hec, fun x hy ↦ hew x (hfx hy)⟩

/-- The internal hypotheses rule out the first-order sentence, uniformly in the model. -/
theorem not_sentence4864 (hp : PseudoIntersectionNumberEqContinuumIn M) (hn : ¬ CHIn M) :
    ¬ Satisfies M sentence4864 := by
  rw [satisfies4864]
  rintro ⟨X, hx, T, ht, hb, hnc⟩
  exact hnc (weiss hp hn hx ht hb)

/-- In particular the Solovay–Tennenbaum model refutes the noncompactness sentence.
The extra hypotheses are retained to allow reuse of this model for other exclusions. -/
theorem model4_refutes_4864 :
    ∃ N : CTM.{0}, MartinAxiomAleph1In N.carrier ∧ ContinuumEqAleph2In N.carrier ∧
      ¬ Satisfies N.carrier sentence4864 := by
  obtain ⟨N, hn, h2, _, _, _, _, _, _, _, _, _, _, hma⟩ := exists_ctm_model4_ma_aleph1_profile.{0}
  have hs := martinAxiomAleph1In_and_continuumEqAleph2In_implies_martinAxiomSigmaCentredIn hma h2
  have hp := martinAxiomSigmaCentredIn_implies_pseudoIntersectionNumberEqContinuumIn hs
  exact ⟨N, hma, h2, not_sentence4864 hp hn⟩

/-- The calculus of the forcing library cannot prove this existence sentence from ZFC. -/
theorem not_provable_4864 : ¬ Provable zfcTheory sentence4864 := by
  obtain ⟨N, _, _, hn⟩ := model4_refutes_4864
  exact not_provable_of_exists_ctm_not ⟨N, hn⟩

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
