/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.LimitReadTab
public import TopologyByExample.Forcing.CaptureTheta.DetCodeSub

/-!
# Single-coordinate reading codes for `S`, `L`, and `C_l ↾ B` steps

Following `notes/forcing/eight-models/extensions.md` (lines 75–92), we
provide the three concrete deterministic Cantor reading-code constructors
feeding `LimitReadTab.PairIter.exists_limit_read_table`:

1. `boolCode W₀ n P`: for any pure `W₀`-decidable condition `P` (such as a
   Case 1 Souslin-tree region membership test `b_j ∈ R_e`, decided entirely
   inside `W₀ = M[G₀]`!), returns `topCode W₀ n` if `P` holds and
   `emptyCode W₀ n` otherwise, with exact `HasEval` and `evalCodeOn` proofs.
2. `branchTreeCode W₀ n F`: for a Laver-fan (`L`) step with generic branch
   `b_j ∈ W₀` and codes `F m` deciding `(b_j ↾ m) ∈ T_e` at each length `m`,
   `interCode W₀ n F` evaluates to `b_j ∈ [T_e]` in every extension `W ⊇ W₀`.
3. `substBorelCode l n w_j D`: for a Case 2 `C_l ↾ B` step with generic
   `l`-tuple `w_j ∈ W₀` and `(l + n)`-ary deterministic code `D ∈ W₀`,
   `DetCodeSub.substFirstCode l n w_j D` evaluates to `D(w_j, z)` in every
   extension `W ⊇ W₀`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CaptureBorelStep CaptureTheta

variable {W₀ W : Set ZFSet.{u}} [TransitiveModel W₀] [TransitiveModel W] {n l : ℕ}

/-! ### 1. Pure `W₀`-truth reading code (Case 1 `S` steps) -/

/-- Helper: `topCode W₀ n` evaluates to the full Cantor tuple space in every
extension `W ⊇ W₀` (`0 < n`). -/
theorem hasEval_topCode_lift (hsub : W₀ ⊆ W) (hn : 0 < n) :
    HasEval W (cantorRealsIn W) (zfNat n) (topCode W₀ n)
      (tuples W (cantorRealsIn W) (zfNat n)) := by
  have hω : ZFSet.omega.{u} ∈ W₀ := omega_mem
  have h0m : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega 0)
  have hcb₀ : codeBase.{u} (zfNat n) ∈ W₀ :=
    codeBase_mem (TransitiveModel.trans hω (zfNat_mem_omega n))
  have hcb_w : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  have hc_s : ∀ (b : ℕ), cylCode 0 0 b ⊆ codeBase (zfNat n) := fun b w hw ↦ by
    rw [cylCode, ZFSet.mem_singleton] at hw; subst hw
    refine ZFSet.pair_mem_prod.mpr ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
      ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩,
      ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
          ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hn,
            ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, zfNat_mem_omega b⟩⟩⟩,
         zfNat 0, zfNat_mem_iff.mpr hn, zfNat 0, zfNat_mem_omega 0,
         zfNat b, zfNat_mem_omega b, rfl⟩))⟩
  have hc_m : ∀ (b : ℕ), cylCode 0 0 b ∈ W₀ := fun b ↦
    singleton_mem (pair_mem (empty_mem W₀) (pair_mem
      (TransitiveModel.trans hω (zfNat_mem_omega 2))
      (pair_mem h0m (pair_mem h0m (TransitiveModel.trans hω (zfNat_mem_omega b))))))
  have hneg_s : ∀ {R : ZFSet.{u}}, R ⊆ codeBase (zfNat n) →
      negCode R ⊆ codeBase (zfNat n) := fun hR w hw ↦ by
    rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
    · exact ZFSet.pair_mem_prod.mpr
        ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
          ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
            fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩,
          ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
    · obtain ⟨_, _, _, _, rfl, s, _, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hsh
      obtain ⟨s', hsf, y', hy', hp⟩ := ZFSet.mem_prod.mp (hR hsy)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hsf (zfNat_mem_omega 0), hy'⟩
  have heq_e : emptyCode W₀ n = emptyCode W n := by
    unfold emptyCode pairInterCode pairUnionCode
    refine congrArg (fun u ↦ negCode (unionCode n u)) (ZFSet.ext fun w ↦ ?_)
    simp only [ZFSet.mem_pairSep]
    refine exists_congr fun k ↦ and_congr_right fun _ ↦ exists_congr fun C ↦ ?_
    constructor
    · rintro ⟨hCp, heq, hcond⟩
      obtain ⟨hCm, hCs⟩ := (mem_powersetIn hcb₀).mp hCp
      exact ⟨(mem_powersetIn hcb_w).mpr ⟨hsub hCm, hCs⟩, heq, hcond⟩
    · rintro ⟨hCp, heq, hcond⟩
      refine ⟨(mem_powersetIn hcb₀).mpr ?_, heq, hcond⟩
      rcases hcond with ⟨_, rfl⟩ | ⟨_, rfl⟩
      · exact ⟨negCode_mem (hc_m 0), hneg_s (hc_s 0)⟩
      · exact ⟨negCode_mem (hc_m 1), hneg_s (hc_s 1)⟩
  have h1 := hasEval_negCode (V := W) (X := cantorRealsIn W) cantorRealsIn_mem
    (hasEval_emptyCode (V := W) (X := cantorRealsIn W) cantorRealsIn_mem hn)
  have heq_s : tuples W (cantorRealsIn W) (zfNat n) \ ∅ =
      tuples W (cantorRealsIn W) (zfNat n) := by ext x; simp
  rw [heq_s] at h1
  change HasEval W (cantorRealsIn W) (zfNat n) (negCode (emptyCode W₀ n)) _
  rwa [heq_e]

/-- Helper: `emptyCode W₀ n` evaluates to `∅` in every extension `W ⊇ W₀` (`0 < n`). -/
theorem hasEval_emptyCode_lift (hsub : W₀ ⊆ W) (hn : 0 < n) :
    HasEval W (cantorRealsIn W) (zfNat n) (emptyCode W₀ n) ∅ := by
  have hω : ZFSet.omega.{u} ∈ W₀ := omega_mem
  have h0m : zfNat.{u} 0 ∈ W₀ := TransitiveModel.trans hω (zfNat_mem_omega 0)
  have hcb₀ : codeBase.{u} (zfNat n) ∈ W₀ :=
    codeBase_mem (TransitiveModel.trans hω (zfNat_mem_omega n))
  have hcb_w : codeBase.{u} (zfNat n) ∈ W :=
    codeBase_mem (TransitiveModel.trans (M := W) omega_mem (zfNat_mem_omega n))
  have hc_s : ∀ (b : ℕ), cylCode 0 0 b ⊆ codeBase (zfNat n) := fun b w hw ↦ by
    rw [cylCode, ZFSet.mem_singleton] at hw; subst hw
    refine ZFSet.pair_mem_prod.mpr ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
      ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩,
      ZFSet.mem_union.mpr (.inr (ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 2,
          ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr hn,
            ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 0, zfNat_mem_omega b⟩⟩⟩,
         zfNat 0, zfNat_mem_iff.mpr hn, zfNat 0, zfNat_mem_omega 0,
         zfNat b, zfNat_mem_omega b, rfl⟩))⟩
  have hc_m : ∀ (b : ℕ), cylCode 0 0 b ∈ W₀ := fun b ↦
    singleton_mem (pair_mem (empty_mem W₀) (pair_mem
      (TransitiveModel.trans hω (zfNat_mem_omega 2))
      (pair_mem h0m (pair_mem h0m (TransitiveModel.trans hω (zfNat_mem_omega b))))))
  have hneg_s : ∀ {R : ZFSet.{u}}, R ⊆ codeBase (zfNat n) →
      negCode R ⊆ codeBase (zfNat n) := fun hR w hw ↦ by
    rcases ZFSet.mem_insert_iff.mp hw with rfl | hsh
    · exact ZFSet.pair_mem_prod.mpr
        ⟨mem_finSeqs.mpr ⟨zfNat 0, zfNat_mem_omega 0,
          ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim,
            fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩⟩,
          ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))⟩
    · obtain ⟨_, _, _, _, rfl, s, _, rfl, hsy⟩ := ZFSet.mem_pairSep.mp hsh
      obtain ⟨s', hsf, y', hy', hp⟩ := ZFSet.mem_prod.mp (hR hsy)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨consSeq_mem_finSeqs hsf (zfNat_mem_omega 0), hy'⟩
  have heq_e : emptyCode W₀ n = emptyCode W n := by
    unfold emptyCode pairInterCode pairUnionCode
    refine congrArg (fun u ↦ negCode (unionCode n u)) (ZFSet.ext fun w ↦ ?_)
    simp only [ZFSet.mem_pairSep]
    refine exists_congr fun k ↦ and_congr_right fun _ ↦ exists_congr fun C ↦ ?_
    constructor
    · rintro ⟨hCp, heq, hcond⟩
      obtain ⟨hCm, hCs⟩ := (mem_powersetIn hcb₀).mp hCp
      exact ⟨(mem_powersetIn hcb_w).mpr ⟨hsub hCm, hCs⟩, heq, hcond⟩
    · rintro ⟨hCp, heq, hcond⟩
      refine ⟨(mem_powersetIn hcb₀).mpr ?_, heq, hcond⟩
      rcases hcond with ⟨_, rfl⟩ | ⟨_, rfl⟩
      · exact ⟨negCode_mem (hc_m 0), hneg_s (hc_s 0)⟩
      · exact ⟨negCode_mem (hc_m 1), hneg_s (hc_s 1)⟩
  rw [heq_e]
  exact hasEval_emptyCode (V := W) (X := cantorRealsIn W) cantorRealsIn_mem hn

/-- Deterministic Cantor code representing a pure `W₀`-truth value `P`
(used for Case 1 Souslin-tree region membership tests). -/
def boolCode (W₀ : Set ZFSet.{u}) [TransitiveModel W₀] (n : ℕ) (P : Prop) : ZFSet.{u} :=
  have := Classical.propDecidable P
  if P then topCode W₀ n else emptyCode W₀ n

/-- `boolCode W₀ n P` lies in `W₀` and evaluates to `P` on every `z ∈ (2^ω)^n`
in every extension `W ⊇ W₀`. -/
theorem evalCodeOn_boolCode (hsub : W₀ ⊆ W) (hn : 0 < n) {P : Prop} {z : ZFSet.{u}}
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W n (boolCode W₀ n P) z ↔ P := by
  classical
  unfold boolCode
  by_cases hP : P
  · simp only [hP, ↓reduceIte, iff_true]
    exact (evalCodeOn_iff_of_hasEval (hasEval_topCode_lift hsub hn)).mpr hz
  · simp only [hP, ↓reduceIte, iff_false]
    intro hev
    exact ZFSet.notMem_empty z
      ((evalCodeOn_iff_of_hasEval (hasEval_emptyCode_lift hsub hn)).mp hev)

/-! ### 2. Countable-intersection branch code (Laver-fan `L` steps) -/

/-- `interCode W₀ n F` reads a Laver-fan tree membership test `b_j ∈ [T_e]`
from a sequence `F` of deterministic codes checking `b_j ↾ m ∈ T_e`. -/
theorem evalCodeOn_branchTreeCode {F z : ZFSet.{u}}
    (hsub : W₀ ⊆ W) (hFm : F ∈ W₀)
    (hFsub : ∀ k ∈ ZFSet.omega.{u}, apply F k ⊆ codeBase (zfNat n))
    {A : ZFSet.{u} → ZFSet.{u}}
    (hev : ∀ k ∈ ZFSet.omega.{u}, HasEval W (cantorRealsIn W) (zfNat n) (apply F k) (A k))
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    evalCodeOn W n (interCode W₀ n F) z ↔
      ∀ k ∈ ZFSet.omega.{u}, evalCodeOn W n (apply F k) z :=
  evalCodeOn_interCode_of_sub hsub hFm hFsub hev hz

/-! ### 3. Parameter-substituted Borel code (Case 2 `C_l ↾ B` steps) -/

/-- Substituting a fixed generic `l`-tuple `w_j ∈ W₀` into an `(l + n)`-ary
deterministic code `D ∈ W₀` yields a deterministic `n`-ary code in `W₀`
evaluating to `D(w_j, z)` in every extension `W ⊇ W₀`. -/
theorem evalCodeOn_substBorelCode {w_j D A z : ZFSet.{u}}
    (hn : 0 < n) (hsub : W₀ ⊆ W) (hDm : D ∈ W₀)
    (hwj : w_j ∈ tuples W₀ (cantorRealsIn W₀) (zfNat l))
    (hEv : HasEval W₀ (cantorRealsIn W₀) (zfNat (l + n)) D A)
    (hz : z ∈ tuples W (cantorRealsIn W) (zfNat n)) :
    substFirstCode l n w_j D ∈ W₀ ∧
    substFirstCode l n w_j D ⊆ codeBase (zfNat n) ∧
    (evalCodeOn W n (substFirstCode l n w_j D) z ↔
      evalCodeOn W (l + n) D (concatTuple l n w_j z)) := by
  obtain ⟨hm, hcs, _, heval⟩ := hasEval_substFirstCode hn hDm hwj hEv
  exact ⟨hm, hcs, heval W hsub z hz⟩

end TopologyByExample.Forcing.CaptureWideModels
