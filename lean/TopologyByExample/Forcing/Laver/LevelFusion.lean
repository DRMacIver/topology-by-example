/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.Laver.AxiomA
public import TopologyByExample.Forcing.Laver.Fusion
public import TopologyByExample.Forcing.Laver.InitialSuccessors
public import TopologyByExample.Forcing.Laver.Trees
public import TopologyByExample.Forcing.Sequence.Append

/-!
# Fusion with eventual preservation of each level

An internal descending sequence of Laver trees has a lower bound if every
level is preserved on some tail. Take the least possible starting indices
above the corresponding levels, which makes the subsequence internal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

omit [TransitiveModel M] in
/-- A level extension of Laver conditions is a subtree. -/
theorem LaverLeAt.subset {n S T : ZFSet.{u}} (h : LaverLeAt M n S T) : S ⊆ T :=
  h.2.2.1

/-- Forgetting the level gives the ordinary forcing order. -/
theorem LaverLeAt.le {n S T : ZFSet.{u}} (h : LaverLeAt M n S T) :
    (laverPoset M).Le S T :=
  laverPoset_le_iff.mpr ⟨h.1, h.2.1, h.subset⟩

/-- The full sequence of Laver fusion orders gives a definable ternary relation. -/
theorem definable3_laverLevel :
    Definable3 M (fun n S T ↦ n ∈ ZFSet.omega ∧ LaverLeAt M n S T) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h : DefinablePred M (fun ρ ↦ ρ 0 ∈ ZFSet.omega ∧
      ∃ R ∈ M, ZFSet.pair (ρ 0) R ∈ laverLeSeq M ∧ ZFSet.pair (ρ 1) (ρ 2) ∈ R) :=
    (DefinablePred.mem_const hw 0).and (DefinablePred.ex
      (((Delta0Pred.pair_mem_const ht he laverLeSeq_mem 1 0).and
        (Delta0Pred.pair_mem ht he 2 3 0)).toDefinable))
  obtain ⟨hf, hd, happ⟩ := laverLeSeq_isFunction (M := M)
  refine h.of_iff fun ρ _ ↦ and_congr_right fun hn ↦ ?_
  constructor
  · rintro ⟨R, _, hp, hR⟩
    have heq := (apply_eq_of_mem hf hp).symm.trans (happ _ hn)
    exact pair_mem_laverLeAtSet.mp (heq ▸ hR)
  intro hle
  exact ⟨_, laverLeAtSet_mem (ht hw hn),
    happ _ hn ▸ pair_apply_mem hf (hd.symm ▸ hn), pair_mem_laverLeAtSet.mpr hle⟩

private theorem definable2_laver_tail {f : ZFSet.{u}} (hf : f ∈ M)
    (hF : ZFSet.IsFunc ZFSet.omega (laverP M) f) :
    Definable2 M (fun n m ↦ n ⊆ m ∧ ∀ j ∈ ZFSet.omega, m ⊆ j →
      n ∈ ZFSet.omega ∧ LaverLeAt M n (apply f (insert j j)) (apply f j)) := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h : DefinablePred M (fun ρ ↦
      ∃ k ∈ M, k = insert (ρ 0) (ρ 0) ∧ ∃ R ∈ M, ZFSet.pair k R ∈ f ∧
      ∃ Q ∈ M, ZFSet.pair (ρ 0) Q ∈ f ∧ ρ 1 ∈ ZFSet.omega ∧ LaverLeAt M (ρ 1) R Q) :=
    DefinablePred.ex ((PureDelta0.isSucc 1 0).toDefinablePred.and
      (DefinablePred.ex ((Delta0Pred.pair_mem_const ht he hf 1 0).toDefinable.and
        (DefinablePred.ex ((Delta0Pred.pair_mem_const ht he hf 3 0).toDefinable.and
          ((definable3_laverLevel (M := M)).reindex (fun | 0 => 4 | 1 => 1 | _ => 0)))))))
  refine ((Delta0Pred.subset ht he 0 1).toDefinable.and
    (DefinablePred.ball_const ht hw ((Delta0Pred.subset ht he 2 0).toDefinable.imp h))).of_iff
      fun ρ _ ↦ and_congr_right fun _ ↦ forall_congr' fun j ↦
      imp_congr_right fun hj ↦ imp_congr_right fun _ ↦ ?_
  have hfn := isFunction_of_isFunc hF
  constructor
  · rintro ⟨k, _, rfl, R, _, hr, Q, _, hq, h'⟩
    simp only [envCons_zero] at hr hq
    rw [apply_eq_of_mem hfn hr, apply_eq_of_mem hfn hq]
    exact h'
  intro h'
  have hk := ZFSet.omega_succ hj
  have hp (l) (hl : l ∈ ZFSet.omega) :=
    pair_apply_mem hfn ((dom_eq_of_isFunc hF).symm ▸ hl)
  exact ⟨_, ht hw hk, rfl, _, apply_mem hf (ht hw hk), hp _ hk,
    _, apply_mem hf (ht hw hj), hp _ hj, h'⟩

/-- Fuse an internal decreasing sequence that eventually preserves each level. -/
theorem laver_eventual_fusion {f : ZFSet.{u}} (hf : f ∈ M)
    (hF : ZFSet.IsFunc ZFSet.omega (laverP M) f)
    (hd : ∀ j : ℕ, (laverPoset M).Le (apply f (zfNat (j + 1))) (apply f (zfNat j)))
    (he : ∀ n : ℕ, ∃ m : ℕ, ∀ j ≥ m,
      LaverLeAt M (zfNat n) (apply f (zfNat (j + 1))) (apply f (zfNat j))) :
    ∃ S, ∀ j ∈ ZFSet.omega, (laverPoset M).Le S (apply f j) := by
  classical
  have ht := TransitiveModel.trans (M := M)
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  let T (j : ℕ) := apply f (zfNat j)
  let C (n m : ZFSet.{u}) := n ⊆ m ∧ ∀ j ∈ ZFSet.omega, m ⊆ j →
    n ∈ ZFSet.omega ∧ LaverLeAt M n (apply f (insert j j)) (apply f j)
  have hdC : Definable2 M C := definable2_laver_tail hf hF
  have hC (n m : ℕ) : C (zfNat n) (zfNat m) ↔ n ≤ m ∧
      ∀ j ≥ m, LaverLeAt M (zfNat n) (T (j + 1)) (T j) := by
    refine and_congr zfNat_subset_iff ⟨fun h j hj ↦ (h _ (zfNat_mem_omega j)
      (zfNat_subset_iff.mpr hj)).2, fun h j hj hm ↦ ?_⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hj
    exact ⟨zfNat_mem_omega n, h k (zfNat_subset_iff.mp hm)⟩
  have hex (n : ℕ) : ∃ m : ℕ, C (zfNat n) (zfNat m) := by
    obtain ⟨m, hm⟩ := he n
    exact ⟨max n m, (hC _ _).mpr ⟨le_max_left _ _,
      fun j hj ↦ hm j ((le_max_right _ _).trans hj)⟩⟩
  let b (n : ℕ) := Nat.find (hex n)
  have hb (n) := (hC n (b n)).mp (Nat.find_spec (hex n))
  have hmono (n) : b n ≤ b (n + 1) := by
    refine Nat.find_min' (hex n) ((hC _ _).mpr
      ⟨(Nat.le_succ _).trans (hb _).1, fun j hj ↦ ?_⟩)
    exact ((hb _).2 j hj).mono (zfNat_mem_omega n) (zfNat_mem_omega (n + 1))
      (zfNat_subset_iff.mpr (Nat.le_succ _))
  let Q (n R : ZFSet.{u}) := ∃ m ∈ ZFSet.omega, C n m ∧ (∀ l ∈ m, ¬ C n l) ∧ ZFSet.pair m R ∈ f
  have hQ : Definable2 M Q :=
    DefinablePred.bex_const ht hw ((hdC.reindex (fun | 0 => 1 | _ => 0)).and
      ((DefinablePred.ball ht 0 (hdC.reindex (fun | 0 => 2 | _ => 0)).not).and
        (Delta0Pred.pair_mem_const ht TransitiveModel.nonempty hf 0 2).toDefinable))
  have hq (n : ℕ) (R) : Q (zfNat n) R ↔ R = T (b n) := by
    constructor
    · rintro ⟨m, hm, hc, hmin, hp⟩
      obtain ⟨d, rfl⟩ := mem_omega_iff.mp hm
      have heq : d = b n := le_antisymm (le_of_not_gt fun hlt ↦
        hmin _ (zfNat_mem_iff.mpr hlt) (Nat.find_spec (hex n))) (Nat.find_min' (hex n) hc)
      subst d
      exact (apply_eq_of_mem (isFunction_of_isFunc hF) hp).symm
    rintro rfl
    refine ⟨_, zfNat_mem_omega (b n), Nat.find_spec (hex n), fun l hl ↦ ?_,
      pair_apply_mem (isFunction_of_isFunc hF) ((dom_eq_of_isFunc hF).symm ▸
        zfNat_mem_omega (b n))⟩
    obtain ⟨d, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (b n)) hl)
    exact Nat.find_min (hex n) (zfNat_mem_iff.mp hl)
  obtain ⟨g, hg, hG, hqg⟩ := exists_selector_of_definable hw laverP_mem hQ fun n hn ↦ by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    exact ⟨_, apply_mem_codomain hF (zfNat_mem_omega (b i)), (hq i _).mpr rfl⟩
  have happ (n : ℕ) := (hq n _).mp (hqg _ (zfNat_mem_omega n))
  have htree (n) : IsLaverTree M (T n) :=
    mem_laverP.mp (apply_mem_codomain hF (zfNat_mem_omega n))
  have hstep (n) (hn : n ∈ ZFSet.omega) :
      LaverLeAt M n (apply g (insert n n)) (apply g n) := by
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hn
    change LaverLeAt M (zfNat i) (apply g (zfNat (i + 1))) (apply g (zfNat i))
    rw [happ, happ]
    suffices ∀ k ≥ b i, LaverLeAt M (zfNat i) (T k) (T (b i)) from this _ (hmono i)
    intro k hk
    induction k, hk using Nat.le_induction with
    | base => exact .refl (htree _)
    | succ k hk ih => exact LaverLeAt.trans hn ((hb i).2 k hk) ih
  obtain ⟨S, -, hS⟩ := laver_fusion hg hG hstep
  refine ⟨S, fun j hj ↦ ?_⟩
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp hj
  have hle := (hS _ hj).le
  rw [happ] at hle
  apply hle.trans
  suffices ∀ k ≥ i, (laverPoset M).Le (T k) (T i) from this _ (hb i).1
  intro k hk
  induction k, hk using Nat.le_induction with
  | base => exact .refl (mem_laverP.mpr (htree i))
  | succ k _ ih => exact (hd k).trans ih

end TopologyByExample.Forcing
