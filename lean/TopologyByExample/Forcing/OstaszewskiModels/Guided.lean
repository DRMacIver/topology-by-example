/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiModels.Guess
public import TopologyByExample.Theorems.FanGuessing.Guided
import Mathlib.SetTheory.Cardinal.Arithmetic
import Mathlib.Data.Nat.Pairing

/-!
# Guessing finite sets from guided paths

Read each even letter as a finite set of ordinals and take successive unions. To catch a
function on finite sets at an index of a prescribed colour, choose the next even letter to
encode its value on the union so far. This gives a dense test on finite words.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.Capturing.Guided

private def collected (d : OrdinalCombinatorics.OmegaOne ≃ Finset OmegaOne)
    (p : Path) (n : ℕ) : Finset OmegaOne :=
  (Finset.range n).biUnion fun i ↦ d (p (2 * i))

private theorem collected_eq (d : OrdinalCombinatorics.OmegaOne ≃ Finset OmegaOne)
    {p q : Path} {n : ℕ} (h : Prefix (2 * n) p q) : collected d p n = collected d q n :=
  Finset.biUnion_congr rfl fun i hi ↦ congrArg d (h _ (Nat.mul_lt_mul_of_pos_left
    (Finset.mem_range.mp hi) (by decide)))

private def catchesAt (d : OrdinalCombinatorics.OmegaOne ≃ Finset OmegaOne)
    (F : Finset OmegaOne → Finset OmegaOne) (j : ℕ) (p : Path) (m : ℕ) : Prop :=
  ∃ n ≥ j.unpair.1, n.unpair.1 = j.unpair.2 ∧ m = 2 * n + 1 ∧
    F (collected d p n) = d (p (2 * n))

private theorem dense_catchesAt (d : OrdinalCombinatorics.OmegaOne ≃ Finset OmegaOne)
    (F : Finset OmegaOne → Finset OmegaOne) (j : ℕ) : Dense (catchesAt d F j) := by
  constructor
  · have h {p q : Path} {m : ℕ} (he : Prefix m p q) (hc : catchesAt d F j p m) :
        catchesAt d F j q m := by
      obtain ⟨n, hn, hj, rfl, hf⟩ := hc
      refine ⟨n, hn, hj, rfl, ?_⟩
      rwa [collected_eq d (p := p) (q := q) (n := n) (fun i hi ↦ he i (by omega)),
        he (2 * n) (by omega)] at hf
    exact fun _ _ _ he ↦ propext ⟨h he, h fun i hi ↦ (he i hi).symm⟩
  · intro p m
    let n := Nat.pair j.unpair.2 (m + j.unpair.1)
    have hn : m + j.unpair.1 ≤ n := Nat.right_le_pair _ _
    let q := Function.update p (2 * n) (d.symm (F (collected d p n)))
    have hp : Prefix (2 * n) p q := fun i hi ↦ (Function.update_of_ne hi.ne _ _).symm
    refine ⟨q, 2 * n + 1, by omega, fun i hi ↦ hp i (by omega), n, by omega,
      by simp [n], rfl, ?_⟩
    rw [← collected_eq d hp]
    simp [q]

/-- Prediction along paths implies the escaping guess for functions on finite sets. -/
theorem Principle.escapingGuess (h : Principle) : EscapingGuess := by
  have ho : Ordinal.type (α := OmegaOne) (· < ·) =
      Ordinal.type (α := OrdinalCombinatorics.OmegaOne) (· < ·) := by
    change Ordinal.type (α := (Ordinal.omega 1).ToType) (· < ·) =
      Ordinal.type (α := (Ordinal.omega _).ToType) (· < ·)
    simp [Ordinal.type_toType]
  obtain ⟨e⟩ := (Ordinal.type_eq.mp ho).map OrderIso.ofRelIsoLT
  obtain ⟨c⟩ : Nonempty (OmegaOne ≃ Finset OmegaOne) :=
    Cardinal.eq.mp (Cardinal.mk_finset_of_infinite OmegaOne).symm
  let d := e.symm.toEquiv.trans c
  choose g hg using fun α ↦ SplittingCompacta.exists_forall_lt
    (((d α).countable_toSet.image e).insert (d.symm {e.symm α}))
  obtain ⟨_, _, T, hT⟩ := h
  refine ⟨fun δ ↦ collected d (T (e δ)).path, fun n ↦ n.unpair.1, ?_, fun F ↦ ?_⟩
  · intro δ n x hx
    obtain ⟨i, hi, he⟩ := Finset.mem_biUnion.mp hx
    exact Finset.mem_biUnion.mpr ⟨i, Finset.range_mono (Nat.le_succ n) hi, he⟩
  · obtain ⟨δ, hv, hc, _, hd, _⟩ := hT (catchesAt d F) (dense_catchesAt d F)
      (fun _ _ ↦ ∅) (fun _ _ _ _ ↦ rfl) (fun _ _ ↦ Finset.empty_subset _) g (fun _ _ ↦ 0)
    refine ⟨e.symm δ, ?_⟩
    constructor
    · intro x
      simp only [e.apply_symm_apply, e.lt_symm_apply]
      constructor
      · rintro ⟨n, hx⟩
        obtain ⟨i, _, hi⟩ := Finset.mem_biUnion.mp hx
        exact (hg _ _ (Set.mem_insert_of_mem _ ⟨x, hi, rfl⟩)).trans (hc _ (hv.below i))
      · intro hx
        obtain ⟨i, hi⟩ := hv.lists _ ((hg _ _ (Set.mem_insert _ _)).trans (hc _ hx))
        refine ⟨i + 1, Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr (by omega), ?_⟩⟩
        simp [hi]
    · intro l m
      obtain ⟨_, n, hn, hl, _, hf⟩ := hd (Nat.pair m l)
      rw [Nat.unpair_pair] at hn hl
      refine ⟨n, hn, hl, fun x hx ↦ ?_⟩
      simp only [e.apply_symm_apply, hf] at hx ⊢
      exact Finset.mem_biUnion.mpr ⟨n, Finset.mem_range.mpr (by omega), hx⟩

end TopologyByExample.Capturing.Guided
