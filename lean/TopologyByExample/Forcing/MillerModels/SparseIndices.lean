/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterMiller.PPoint
public import TopologyByExample.Forcing.FilterMiller.Windows

/-!
# Sparse sets of indices for a P-point

Let `F j` be members of a P-point and let `T j n` be a relation such that each `n` is related to
only finitely many `j`. Then there is an infinite set of indices `j` such that a single member of
the P-point is contained, for all these `j`, in the union of `F j` and the complement of the set of
all `n` related to `j`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FilterMiller

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {U : ZFSet.{u}}

/-- For members `F j` of a P-point and a relation `T` relating every number to finitely many
indices, some infinite set of indices `j` and some member `X` of the P-point satisfy
`n ∈ F j` for all `n` in `X` related to `j`. -/
theorem exists_sparse_indices (hu : IsPPointIn V U) {F : ℕ → Set ℕ}
    (hF : DefinablePred V (fun ρ ↦ de ℕ (ρ 0) ∈ F (de ℕ (ρ 1)))) (hFU : ∀ j, st (F j) ∈ U)
    {T : ℕ → ℕ → Prop} (hT : DefinablePred V (fun ρ ↦ T (de ℕ (ρ 0)) (de ℕ (ρ 1))))
    (hTf : ∀ m, ∃ i, ∀ j ≥ i, ∀ n < m, ¬ T j n) :
    ∃ X J : Set ℕ, st X ∈ U ∧ Real V J ∧ (∀ i, ∃ j ∈ J, i ≤ j) ∧
      ∀ n ∈ X, ∀ j ∈ J, T j n → n ∈ F j := by
  obtain ⟨X, hX, hXF⟩ := st_pseudo hu (F := fun s ↦ F (code s)) (by
    have h1 : Term V (fun ρ ↦ Coded.enc (de (Finset ℕ) (ρ 1))) := .enc (.ofDef (.var 1))
    exact rel2 (R := fun n j ↦ n ∈ F j) hF (.ofDef (.var 0)) h1) fun s ↦ hFU _
  have hXF' (j : ℕ) : ∃ k, ∀ n ∈ X, k ≤ n → n ∈ F j := by
    simpa only [code_fs] using hXF (fs j)
  have hXV : Real V X := hu.mem_model hX
  -- choose the indices so that the numbers related to later indices are large
  let R (i j : ℕ) : Prop := i < j ∧ ∃ k, (∀ n ∈ X, k ≤ n → n ∈ F i) ∧
    ∀ l, j ≤ l → ∀ n < k, ¬ T l n
  have hRd : DefinablePred V (fun ρ ↦ R (de ℕ (ρ 1)) (de ℕ (ρ 2))) := by
    have h1 : DefinablePred V (fun ρ ↦ de ℕ (ρ 0) ∈ F (de ℕ (ρ 2))) :=
      (hF.reindex (fun | 0 => 0 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl
    have h2 : DefinablePred V (fun ρ ↦ T (de ℕ (ρ 1)) (de ℕ (ρ 0))) :=
      (hT.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
    have h3 : DefinablePred V (fun ρ ↦ de ℕ (ρ 0) ∈ F (de ℕ (ρ 3))) :=
      (hF.reindex (fun | 0 => 0 | _ => 3)).of_iff fun _ _ ↦ Iff.rfl
    unfold R
    rdef [h1, h2, h3]
  obtain ⟨f, -, hf, hfd⟩ := exists_natSeq (R := fun _ i j ↦ R i j) hRd 0 fun _ i ↦ by
    obtain ⟨k, hk⟩ := hXF' i
    obtain ⟨j, hj⟩ := hTf k
    exact ⟨max j (i + 1), by omega, k, hk, fun l hl ↦ hj l ((le_max_left _ _).trans hl)⟩
  have hfm : StrictMono f := strictMono_nat_of_lt_succ fun i ↦ (hf i).1
  have key {i i' n : ℕ} (hii : i < i') (hn : n ∈ X) (hni : n ∉ F (f i)) : ¬ T (f i') n := by
    obtain ⟨-, k, hk, hkT⟩ := hf i
    exact hkT _ (hfm.monotone (Nat.succ_le_of_lt hii)) n
      (not_le.mp fun h ↦ hni (hk n hn h))
  -- the numbers which are bad for an index of the given parity
  let E (e : ℕ) : Set ℕ := {n | ∃ i, T (f (2 * i + e)) n ∧ n ∉ F (f (2 * i + e))}
  let J (e : ℕ) : Set ℕ := {j | ∃ i, j = f (2 * i + e)}
  have ht (e : ℕ) : Term V (fun ρ ↦ f (2 * (de ℕ (ρ 0)) + e)) := by
    have h2 (n : ℕ) : Term V (fun ρ ↦ 2 * de ℕ (ρ 0) + n) := by
      induction n with
      | zero =>
        have h : Term V (fun ρ ↦ Nat.rec (motive := fun _ ↦ ℕ) 0 (fun _ v ↦ v + 1 + 1)
            (de ℕ (ρ 0))) :=
          Term.natRec (b := fun _ ↦ 0) (s := fun _ v _ ↦ v + 1 + 1) (.const 0)
            (.succ (.succ (.ofDef (.var 1)))) (.ofDef (.var 0))
        refine DefinablePred.of_iff h fun ρ _ ↦ ?_
        have : ∀ n : ℕ, Nat.rec (motive := fun _ ↦ ℕ) 0 (fun _ v ↦ v + 1 + 1) n = 2 * n + 0 := by
          intro n
          induction n with
          | zero => rfl
          | succ n ih => simp only at ih ⊢; omega
        exact iff_of_eq (congrArg (de ℕ (ρ 0) = ·) (this _))
      | succ n ih => exact .succ ih
    exact Term.at hfd (h2 e)
  have hJ (e : ℕ) : Real V (J e) := STerm.real (by
    have h := (ht e).shift
    have h1 : DefinablePred V (fun ρ ↦ ∃ i, de ℕ (ρ 0) = f (2 * i + e)) :=
      ex_coded (P := fun i ρ ↦ de ℕ (ρ 0) = f (2 * i + e))
        (Term.eq (.ofDef (.var 1)) (ht e))
    exact h1)
  have hE (e : ℕ) : Real V (E e) := STerm.real (by
    have h1 : DefinablePred V (fun ρ ↦ ∃ j ∈ J e, T j (de ℕ (ρ 0)) ∧ de ℕ (ρ 0) ∉ F j) := by
      have h2 : DefinablePred V (fun ρ ↦ de ℕ (ρ 1) ∈ F (de ℕ (ρ 0))) :=
        (hF.reindex (fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ Iff.rfl
      have h3 := hJ e
      rdef [hT, h2]
    refine h1.of_iff fun ρ _ ↦ ⟨?_, ?_⟩
    · rintro ⟨_, ⟨i, rfl⟩, h⟩
      exact ⟨i, h⟩
    · rintro ⟨i, h⟩
      exact ⟨_, ⟨i, rfl⟩, h⟩)
  have hfin {e : ℕ} (h : st (E e)ᶜ ∈ U) : ∃ X J : Set ℕ, st X ∈ U ∧ Real V J ∧
      (∀ i, ∃ j ∈ J, i ≤ j) ∧ ∀ n ∈ X, ∀ j ∈ J, T j n → n ∈ F j := by
    refine ⟨(E e)ᶜ, J e, h, hJ e, fun i ↦ ⟨_, ⟨i, rfl⟩, ?_⟩, ?_⟩
    · exact (by omega : i ≤ 2 * i + e).trans hfm.le_apply
    · rintro n hn _ ⟨i, rfl⟩ hTn
      by_contra hnF
      exact hn ⟨i, hTn, hnF⟩
  rcases st_dichotomy hu (hE 0) with h | h
  · refine hfin (e := 1) (st_mono hu (st_inter hu hX h) (STerm.real ?_) ?_)
    · exact (STerm.const (hE 1)).not
    · rintro n ⟨hn, i, hTi, hni⟩ ⟨i', hTi', hni'⟩
      rcases lt_or_gt_of_ne (show 2 * i + 0 ≠ 2 * i' + 1 by omega) with h | h
      · exact key h hn hni hTi'
      · exact key h hn hni' hTi
  · exact hfin h

end TopologyByExample.Forcing.FilterMiller
