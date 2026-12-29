/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.Theorems.MillerConsequences
import TopologyByExample.Theorems.MillerConsequencesGamma
import TopologyByExample.Theorems.LeafBundle006

/-!
# Eventual domination by finite maxima under Menger productivity

For a fixed number of factors, cutoff and initial bound, the downward closure
is the image of a finite power times a Cantor cube. Menger productivity and a
countable union therefore give ω-Menger selection on the entire closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MillerMax

open SelectionPrinciples CoverGames

private def decode (p : ℕ × (ℕ → Bool)) : ℕ :=
  (Finset.range (p.1 + 1)).sup fun j ↦ if p.2 j then j else 0

private theorem decode_le (k : ℕ) (z : ℕ → Bool) : decode (k, z) ≤ k := by
  refine Finset.sup_le fun i hi ↦ ?_
  split
  · exact Nat.le_of_lt_succ (Finset.mem_range.mp hi)
  · exact Nat.zero_le _

private theorem decode_eq {k j : ℕ} (h : j ≤ k) :
    decode (k, fun i ↦ decide (i = j)) = j := by
  refine le_antisymm (Finset.sup_le fun i _ ↦ ?_) ?_
  · dsimp
    split
    · exact le_of_eq (of_decide_eq_true ‹_›)
    · exact Nat.zero_le _
  · exact Finset.le_sup_of_le (Finset.mem_range.mpr (Nat.lt_succ_of_le h)) (by simp)

private theorem continuous_decode : Continuous decode := by
  apply continuous_prod_of_discrete_left.mpr
  intro k
  let D (z : Fin (k + 1) → Bool) :=
    Finset.univ.sup fun j : Fin (k + 1) ↦ if z j then j.val else 0
  have hc : Continuous fun z : ℕ → Bool ↦ D (fun i ↦ z i) :=
    (continuous_of_discreteTopology (f := D)).comp (continuous_pi fun i ↦ continuous_apply _)
  refine hc.congr fun z ↦ le_antisymm ?_ ?_
  · exact Finset.sup_le fun i _ ↦ Finset.le_sup (f := fun j ↦ if z j then j else 0)
      (Finset.mem_range.mpr i.isLt)
  · exact Finset.sup_le fun i hi ↦
      Finset.le_sup (f := fun i : Fin (k + 1) ↦ if z i then i.val else 0)
        (Finset.mem_univ (⟨i, Finset.mem_range.mp hi⟩ : Fin (k + 1)))

variable {X : Type} [TopologicalSpace X]

private def block (φ : X → ℕ → ℕ) (m N k : ℕ)
    (p : (Fin (m + 1) → X) × (ℕ → ℕ → Bool)) (n : ℕ) : ℕ :=
  decode (if n < N then k else Finset.univ.sup (fun i ↦ φ (p.1 i) n), p.2 n)

private theorem continuous_block {φ : X → ℕ → ℕ} (h : Continuous φ) (m N k : ℕ) :
    Continuous (block φ m N k) := by
  refine continuous_pi fun n ↦ continuous_decode.comp
    (Continuous.prodMk ?_ ((continuous_apply n).comp continuous_snd))
  have hs : Continuous (fun y : Fin (m + 1) → ℕ ↦ if n < N then k else Finset.univ.sup y) :=
    continuous_of_discreteTopology
  exact hs.comp (continuous_pi fun i ↦
    (continuous_apply n).comp (h.comp ((continuous_apply i).comp continuous_fst)))

omit [TopologicalSpace X] in
private theorem blocks (φ : X → ℕ → ℕ) :
    {g : ℕ → ℕ | ∃ F : Finset X, ∃ N : ℕ, ∀ n ≥ N, ∃ x ∈ F, g n ≤ φ x n} =
    ⋃ a : ℕ × ℕ × ℕ, range (block φ a.1 a.2.1 a.2.2) := by
  classical
  refine Subset.antisymm ?_ (iUnion_subset ?_)
  · rintro g ⟨F, N, h⟩
    obtain ⟨x, hx, -⟩ := h N le_rfl
    obtain ⟨m, hm⟩ := Nat.exists_eq_succ_of_ne_zero
      (Finset.card_pos.mpr ⟨x, hx⟩).ne'
    let e := (F.equivFinOfCardEq hm).symm
    let k := (Finset.range N).sup g
    refine mem_iUnion.mpr ⟨(m, N, k),
      ⟨(fun i ↦ (e i).val), fun n i ↦ decide (i = g n)⟩, funext fun n ↦ decode_eq ?_⟩
    dsimp only
    split
    · exact Finset.le_sup (Finset.mem_range.mpr ‹_›)
    · obtain ⟨y, hy, hle⟩ := h n (le_of_not_gt ‹_›)
      obtain ⟨i, hi⟩ := e.surjective ⟨y, hy⟩
      exact Finset.le_sup_of_le (Finset.mem_univ i) (by simpa only [hi] using hle)
  · rintro ⟨m, N, k⟩ _ ⟨p, rfl⟩
    refine ⟨Finset.univ.image p.1, N, fun n hn ↦ ?_⟩
    obtain ⟨i, hi, hsup⟩ := Finset.univ.exists_mem_eq_sup Finset.univ_nonempty
      (fun i ↦ φ (p.1 i) n)
    refine ⟨_, Finset.mem_image_of_mem p.1 hi, ?_⟩
    simpa only [block, ite_eq_right (not_lt.mpr hn), hsup] using
      decode_le (φ (p.1 i) n) (p.2 n)

/-- TBE-OP-4790 holds under productivity of the Menger property. -/
theorem of_productive (hp : MengerProductive) :
    SelectionAndReals.UfinOpenOmegaClosedUnderFiniteMaxDomination := by
  intro A φ hc hA
  have h : UFinite (openCovers A) (omegaCovers A) := by
    intro U hu hn
    obtain ⟨F, hf, hw⟩ := hA U fun n ↦ ⟨hu n, hn n⟩
    refine ⟨fun n ↦ (hf n).1.toFinset, fun n ↦ ?_, ?_⟩
    · simpa only [Finite.coe_toFinset] using (hf n).2
    simpa only [Finite.coe_toFinset] using hw
  have hm := of_menger_selection (menger_of_uFinite_open_omega h)
  dsimp only
  rw [blocks]
  have hg := hp.omega_iUnion (fun a : ℕ × ℕ × ℕ ↦ range (block φ a.1 a.2.1 a.2.2))
    fun a ↦ SatX3.wins_of_surjective
      (continuous_block hc _ _ _).rangeFactorization Set.rangeFactorization_surjective
      (SatX3.wins_prod_compact (hp.powers hm _))
  intro U hu
  obtain ⟨F, hf, hw⟩ := uFinite_open_omega_of_sFinite_gamma_omega hg.sFinite_gammaOmega U
    (fun n ↦ (hu n).1) (fun n ↦ (hu n).2)
  exact ⟨fun n ↦ F n, fun n ↦ ⟨(F n).finite_toSet, hf n⟩, hw⟩

/-- The Miller principles give the positive consistency direction of TBE-OP-4790. -/
theorem op4790 (h : MillerPrinciples) :
    SelectionAndReals.UfinOpenOmegaClosedUnderFiniteMaxDomination :=
  of_productive (mengerProductive_of_miller h)

end TopologyByExample.OpenProblems.Resolved.MillerMax
