/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016
import TopologyByExample.OpenProblems.Resolved.SetTheoryMulti

/-!
# Countable families and the continuum hypothesis

A countable family of predictors on any nontrivial countable alphabet misses a
sequence. Assign a different coordinate to each predictor and each threshold, then
disagree with the assigned prediction at that coordinate. Under CH this determines
both prediction numbers. The corresponding bounds on the independence number also
determine its cofinality under CH.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.CountablePredictionFamilies

open PorterWoodsMonkSetTheory

variable {α : Type} [Nontrivial α]

private theorem diagonal (p : ℕ → List α → α) :
    ∃ f : ℕ → α, ∀ n, p n ((List.range n).map f) ≠ f n := by
  choose d hd using fun x : α => exists_ne x
  let step (n : ℕ) (prev : ∀ m < n, α) :=
    d (p n ((List.range n).attach.map fun m => prev m.val (List.mem_range.mp m.property)))
  let f : ℕ → α := WellFoundedLT.fix step
  refine ⟨f, fun n => ?_⟩
  have he : f n = step n (fun m _ => f m) := by
    conv_lhs => unfold f; rw [WellFoundedLT.fix_eq]
  rw [he]
  simpa [step] using (hd (p n ((List.range n).map f))).symm

private def possible (α : Type) :=
  {κ : Cardinal.{0} | ∃ P : Set (Set ℕ × (List α → α)), #P = κ ∧
    (∀ p ∈ P, p.1.Infinite) ∧
    ∀ f : ℕ → α, ∃ p ∈ P, ∀ᶠ n in atTop, n ∈ p.1 → p.2 ((List.range n).map f) = f n}

private theorem lower {κ : Cardinal.{0}} (hk : κ ∈ possible α) : ℵ₁ ≤ κ := by
  classical
  obtain ⟨P, rfl, hinf, hc⟩ := hk
  by_contra! h
  have : Countable P := mk_le_aleph0_iff.mp (lt_aleph_one_iff.mp h)
  obtain ⟨p, hp, _⟩ := hc (fun _ => Classical.arbitrary α)
  have : Nonempty P := ⟨⟨p, hp⟩⟩
  obtain ⟨e, he⟩ := exists_surjective_nat (P × ℕ)
  let B (k : ℕ) := (e k).1.val.1 \ Iio (e k).2
  have hb (k : ℕ) : (B k).Infinite :=
    (hinf _ (e k).1.property).sdiff (finite_Iio _)
  obtain ⟨n, hn, hm⟩ := SumPowerCdh.exists_injective_mem hb
  let q := Function.extend n (fun k => (e k).1.val.2) (fun _ => p.2)
  obtain ⟨f, hf⟩ := diagonal q
  obtain ⟨a, ha, hv⟩ := hc f
  obtain ⟨N, hN⟩ := eventually_atTop.mp hv
  obtain ⟨k, hk⟩ := he (⟨a, ha⟩, N)
  have hmem := hm k
  unfold B at hmem
  rw [hk] at hmem
  have heq : q (n k) = a.2 := by
    unfold q
    rw [hn.extend_apply, hk]
  apply hf (n k)
  rw [heq]
  exact hN _ (not_lt.mp hmem.2) hmem.1

private theorem prediction [Countable α] (h : (𝔠 : Cardinal.{0}) = ℵ₁) :
    sInf (possible α) = ℵ₁ := by
  let g (f : ℕ → α) : Set ℕ × (List α → α) := (Set.univ, fun l => f l.length)
  have hw : #(range g) ∈ possible α := by
    refine ⟨range g, rfl, ?_, fun f => ⟨g f, mem_range_self f, ?_⟩⟩
    · rintro _ ⟨_, rfl⟩
      exact infinite_univ
    · exact Eventually.of_forall fun n _ => by simp [g]
  refine le_antisymm ((csInf_le' hw).trans (mk_range_le.trans ?_))
    (le_csInf ⟨_, hw⟩ fun _ => lower)
  rw [mk_arrow, lift_id, lift_id, mk_nat, ← h]
  exact (power_le_power_right mk_le_aleph0).trans_eq aleph0_power_aleph0

/-- TBE-OP-4045. Under CH both prediction numbers equal the first uncountable cardinal. -/
theorem binary (h : (𝔠 : Cardinal.{0}) = ℵ₁) : BinaryPredictionNumberEqualsPredictionNumber :=
  (prediction (α := Bool) h).trans (prediction (α := ℕ) h).symm

/-- TBE-OP-1664. Under CH the independence number is regular and uncountable. -/
theorem cofinality (h : (𝔠 : Cardinal.{0}) = ℵ₁) : ¬ CofIndependenceNumberCountableConsistent := by
  have hl := Solutions.AgySetTheoryCardinalsCh.aleph_one_le_independenceNumber
  have hu : independenceNumber ≤ 𝔠 := by
    unfold independenceNumber
    generalize hs : {κ : Cardinal.{0} | _} = S
    rcases S.eq_empty_or_nonempty with he | ⟨κ, hk⟩
    · rw [he, Cardinal.sInf_empty]
      exact zero_le
    apply (csInf_le' hk).trans
    rw [← hs] at hk
    obtain ⟨A, _, _, _, rfl⟩ := hk
    exact (mk_set_le A).trans_eq mk_set_nat
  unfold CofIndependenceNumberCountableConsistent
  rw [le_antisymm (hu.trans h.le) hl, isRegular_aleph_one.cof_ord]
  exact aleph0_lt_aleph_one.ne'

end TopologyByExample.OpenProblems.Resolved.CountablePredictionFamilies
