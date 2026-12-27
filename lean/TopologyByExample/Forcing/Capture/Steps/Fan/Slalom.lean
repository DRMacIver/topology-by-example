/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Steps.Fan.Plan
public import TopologyByExample.Forcing.MixedIteration.Basic

/-!
# Pure localization of finite tables

For a coordinate of local width `r`, the final list consists of the answer at the stem
and at most `r - 1` local lists of length at most `r`. After pruning, induction along
each finite branch shows that the list contains every pure answer on that branch.
Consequently it covers every actual decision in the refined tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan

open TransitiveModel PartitionForcing

namespace System

variable {V : Set ZFSet.{u}} [TransitiveModel V] {F : System V} {s t T X D B ρ : ZFSet.{u}}
  {r c : ℕ → ℕ}

namespace Plan

variable (P : F.Plan s T X D B r)

/-- The answer at the stem and all permitted entries of local slaloms. -/
def slalom : ZFSet.{u} :=
  ZFSet.pairSep (fun j x ↦ F.Answer D T s j x ∨ ∃ t ∈ T, s ⊆ t ∧ P.Entry t j x) ZFSet.omega X

/-- The slalom belongs to the ground model. -/
theorem slalom_mem : P.slalom ∈ V := by
  have ht := trans F.poset.P_mem P.data.mem
  have hs := trans ht P.data.stem.1
  exact pairSep_mem (by zfdef [F.definable_answer P.data.table.mem ht, P.definable_entry])
    omega_mem P.data.table.set

private theorem bound (n : ℕ) (h : 1 ≤ n) : (n - 1) * n + 1 ≤ n ^ 2 := by
  cases n with
  | zero => omega
  | succ n => rw [Nat.add_sub_cancel, sq, add_mul, one_mul]; omega

/-- If the slalom widths are positive, squaring them suffices for the final slalom. -/
theorem slim (hr : ∀ n, 1 ≤ r n) : Slim V X (fun n ↦ r n ^ 2) P.slalom := by
  refine ⟨P.slalom_mem, Filling.pairSep_subset, fun n ↦ ?_⟩
  let L (i : ℕ) := {x | ∃ t ∈ T, s ⊆ t ∧ ZFSet.pair t (zfNat i) ∈ P.code ∧
    P.Entry t (zfNat n) x}
  have hl (i : ℕ) : (L i).encard ≤ r n := by
    rcases (L i).eq_empty_or_nonempty with h | ⟨x, t, ht, hst, hi, -⟩
    · simp [h]
    refine (Set.encard_le_encard ?_).trans ((P.good _ ht hst).1.bound n)
    rintro y ⟨u, hu, _, hi', he⟩
    obtain rfl := P.inj.2 t ht u hu _ (zfNat_mem_omega i) hi hi'
    exact ((P.entry_iff ht hst).mp he).2
  obtain ⟨y, _, _, hy⟩ := P.data.exists_answer P.data.stem.1 (fun _ h ↦ h) (zfNat_mem_omega n)
  have hsub : slice P.slalom n ⊆ insert y (⋃ i ∈ Finset.range (r n - 1), L i) := by
    intro x hx
    obtain ⟨_, _, h | ⟨t, ht, hst, he⟩⟩ := pair_mem_pairSep.mp hx
    · exact .inl (h.unique P.data.table hy)
    obtain ⟨i, hi, ht'⟩ := P.admit_code he.1
    exact .inr (Set.mem_biUnion (x := i) hi ⟨t, ht, hst, ht', he⟩)
  have hcard := encard_biUnion_le (Finset.range (r n - 1)) L fun i _ ↦ hl i
  refine (Set.encard_le_encard hsub).trans ((Set.encard_insert_le _ _).trans
    ((add_le_add hcard le_rfl).trans ?_))
  rw [Finset.card_range]
  norm_cast
  exact bound _ (hr n)

/-- After a single pruning every answer at every node is in the final slalom. -/
theorem capture :
    ∃ S, F.poset.Le S T ∧ F.Stem S s ∧
      ∀ t ∈ S, s ⊆ t → ∀ j ∈ ZFSet.omega.{u}, ∀ x ∈ X,
        F.Answer D T t j x → ZFSet.pair j x ∈ P.slalom := by
  obtain ⟨S, hle, hs, h⟩ := P.data.stem.prune P.data.mem P.definable_safe
    (fun _ ht hst ↦ P.large ht hst)
  refine ⟨S, hle, hs, fun t ht hst j hj ↦ ?_⟩
  refine hs.induct hle.mem_left
    (P := fun u ↦ ∀ x ∈ X, F.Answer D T u j x → ZFSet.pair j x ∈ P.slalom) ?_ ?_ ht hst
  · exact fun _ hx ha ↦ pair_mem_pairSep.mpr ⟨hj, hx, .inl ha⟩
  intro u hu hsu ih k hk huk x hx hchild
  rcases h u hu hsu k hk huk j hj x hx hchild with ha | he
  · exact ih x hx ha
  exact pair_mem_pairSep.mpr ⟨hj, hx,
    .inr ⟨u, (F.le_iff.mp hle).2.2 hu, hsu, he⟩⟩

/-- One pure extension makes the table hit the final slalom in every coordinate. -/
theorem hit :
    ∃ S, F.poset.Le S T ∧ F.Stem S s ∧
      ∀ j ∈ ZFSet.omega.{u}, Hit F.poset D S P.slalom j := by
  obtain ⟨S, hle, hs, h⟩ := P.capture
  exact ⟨S, hle, hs, fun j hj ↦ P.data.hit hle hj fun t ht hst ↦ h t ht hst j hj⟩

end Plan

/-- Local lists of width `r` give pure localization of a finite table at width `c`
whenever `r² ≤ c`. -/
theorem FiniteTable.pure_hit (H : F.FiniteTable s T X D B) (hr : Width V r ρ) (hg : Grows r)
    (hr1 : ∀ n, 1 ≤ r n) (hcr : ∀ n, r n ^ 2 ≤ c n)
    (h : ∀ t ∈ T, s ⊆ t →
      ∀ J ∈ V, Rows X B J → ∃ A S, Slim V X r S ∧ Lists (F.fan t) X J A S) :
    ∃ S, F.poset.Le S T ∧ F.Stem S s ∧
      ∃ L, Slim V X c L ∧ ∀ j ∈ ZFSet.omega.{u}, Hit F.poset D S L j := by
  obtain ⟨P⟩ := H.plan hr hg h
  obtain ⟨S, hle, hs, hhit⟩ := P.hit
  exact ⟨S, hle, hs, _, (P.slim hr1).mono hcr, hhit⟩

end System

end TopologyByExample.Forcing.CaptureFan
