/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Reals.AtOmega
import TopologyByExample.Forcing.FormulaMeta.InModel
import TopologyByExample.Forcing.Combinatorics.InfiniteSets
import TopologyByExample.Forcing.Model.ChoiceRecursion
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Principles.Sentences

/-!
# Detecting agreement of maps by preimages inside a model

For two finite-to-one maps on ω, testing agreement of their preimages on the sets
in the model suffices. Otherwise choose an increasing sequence of disagreements
with both new values greater than both old values at every step. The range of the
first map on that sequence belongs to the model and separates the two preimages.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Internal

open Filter TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {f g : ZFSet.{u}}

/-- On a definable part of ω, eventual agreement on preimages of every set in the
model implies eventual agreement of the two maps themselves. -/
theorem eventually_eq_of_preimages {P : ZFSet.{u} → Prop} (hP : Definable1 M P)
    (hf : f ∈ omegaFunsIn M) (hg : g ∈ omegaFunsIn M)
    (htf : Tendsto (apply f) atOmega atOmega) (htg : Tendsto (apply g) atOmega atOmega)
    (he : ∀ X ∈ powersetIn M ZFSet.omega, ∀ᶠ i in atOmega,
      P i → (apply f i ∈ X ↔ apply g i ∈ X)) :
    ∀ᶠ i in atOmega, P i → apply f i = apply g i := by
  by_contra h
  have hd : ∃ᶠ i in atOmega, P i ∧ apply f i ≠ apply g i := by
    intro h'
    exact h (h'.mono fun i hi hp ↦ of_not_not fun hn ↦ hi ⟨hp, hn⟩)
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  obtain ⟨hfM, hff⟩ := mem_omegaFunsIn.mp hf
  obtain ⟨hgM, hgf⟩ := mem_omegaFunsIn.mp hg
  obtain ⟨a, had, ha⟩ := (hd.and_eventually eventually_mem_omega).exists
  obtain ⟨L, hLM, hLf, h0, hstep⟩ := exists_sequence_of_definable hw ha
    (R := fun _ i j ↦ (P j ∧ apply f j ≠ apply g j) ∧ i ∈ j ∧
      (apply f i ∈ apply f j ∧ apply g i ∈ apply f j) ∧
      (apply f i ∈ apply g j ∧ apply g i ∈ apply g j))
    (by zfdef [hP]) fun _ _ i hi ↦ by
      have h1 := eventually_above (apply_mem_codomain hff hi)
      have h2 := eventually_above (apply_mem_codomain hgf hi)
      obtain ⟨j, hjd, hj, hij, hf', hg'⟩ := (hd.and_eventually (eventually_mem_omega.and
        ((eventually_above hi).and ((htf.eventually (h1.and h2)).and
          (htg.eventually (h1.and h2)))))).exists
      exact ⟨j, hj, hjd, hij, hf', hg'⟩
  have hm (n) := apply_mem_codomain hLf (zfNat_mem_omega n)
  have hgood (n : ℕ) : P (apply L (zfNat n)) ∧
      apply f (apply L (zfNat n)) ≠ apply g (apply L (zfNat n)) := by
    cases n with
    | zero => exact h0.symm ▸ had
    | succ n => exact (hstep _ (zfNat_mem_omega n)).1
  have hcross (n m : ℕ) (hnm : n < m) :
      apply f (apply L (zfNat n)) ∈ apply g (apply L (zfNat m)) ∧
      apply g (apply L (zfNat n)) ∈ apply f (apply L (zfNat m)) := by
    induction m, hnm using Nat.le_induction with
    | base =>
      have hs := (hstep _ (zfNat_mem_omega n)).2.2
      exact ⟨hs.2.1, hs.1.2⟩
    | succ m _ ih =>
      have hs := (hstep _ (zfNat_mem_omega m)).2.2
      exact ⟨(isOrdinal_omega.mem (apply_mem_codomain hgf (hm (m + 1)))).isTransitive _ hs.2.2 ih.1,
        (isOrdinal_omega.mem (apply_mem_codomain hff (hm (m + 1)))).isTransitive _ hs.1.1 ih.2⟩
  have ht : Tendsto (apply L) atOmega atOmega := by
    obtain ⟨l, hl, hl'⟩ := exists_strictMono_of_step (f := apply L)
      (fun _ hi ↦ apply_mem_codomain hLf hi) fun _ hi ↦ (hstep _ hi).2.1
    refine tendsto_atOmega hLf fun k hk ↦ ?_
    filter_upwards [eventually_mem_omega, eventually_above hk] with i hi hki
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    rw [hl']
    exact zfNat_subset_iff.mpr (hl.id_le i) hki
  let X := ZFSet.sep (fun x ↦ ∃ i ∈ ZFSet.omega, x = apply f (apply L i)) ZFSet.omega
  have hX : X ∈ M := by unfold X; in_model
  obtain ⟨i, hi, he'⟩ := (eventually_mem_omega.and
    (ht.eventually (he X ((mem_powersetIn hw).mpr ⟨hX, ZFSet.sep_subset⟩)))).exists
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
  have hgi := (he' (hgood i).1).mp (ZFSet.mem_sep.mpr ⟨apply_mem_codomain hff (hm i), _, hi, rfl⟩)
  obtain ⟨-, j, hj, heq⟩ := ZFSet.mem_sep.mp hgi
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  rcases lt_trichotomy i j with h | rfl | h
  · exact ZFSet.mem_irrefl _ (heq ▸ (hcross i j h).2)
  · exact (hgood _).2 heq.symm
  · exact ZFSet.mem_irrefl _ (heq ▸ (hcross j i h).1)

end TopologyByExample.Forcing.Internal
