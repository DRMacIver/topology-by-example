/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionTight.Closure
public import TopologyByExample.Forcing.RandomGuess.System
import TopologyByExample.Forcing.Model.Naturals
import TopologyByExample.Forcing.Submodels.CountableModel

/-!
# An uncountable set of points and slaloms for all countable submodels

Under the continuum hypothesis we construct points `x α` for `α < ω₁`, and a system of tests for
every countable ordinal, such that every countable elementary submodel which contains a certain
parameter is good for the system of its height `δ`, and such that `x α` passes the set of strings of
this system for all `α ≥ δ`. Moreover each set of strings of finite weight is passed by all but
countably many of the points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PartitionForcing PartitionTight CreatureQSet PPointLimit Encodable
open scoped ENNReal

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N ι r α β δ : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ}

/-- The sequence `r` of codes of stages, in which all earlier stages and all sets of natural numbers
with an earlier number are taken into account. -/
structure IsGround (V : Set ZFSet.{u}) [TransitiveModel V] (ι r : ZFSet.{u})
    (U : ZFSet.{u} → Set ℕ) : Prop where
  memι : ι ∈ V
  inj : IsInjection (powersetIn V ZFSet.omega) (aleph1In V) ι
  mem : r ∈ V
  func : ZFSet.IsFunc (aleph1In V) (powersetIn V ZFSet.omega) r
  real : ∀ α ∈ aleph1In V, U α ∈ reals V ∧ apply r α = natSet (U α)
  stage : ∀ α ∈ aleph1In V, ∃ G ∈ reals V, IsStage G (U α) ∧ (∀ β ∈ α, ∃ n, row G n = U β) ∧
    ∀ S ∈ reals V, ∀ ξ ∈ α, ZFSet.pair (natSet S) ξ ∈ ι → ∃ n, row G n = S

/-- **The construction under the continuum hypothesis.** -/
theorem exists_isGround (hCH : CHIn V) : ∃ ι r U, IsGround V ι r U := by
  obtain ⟨P, hP, hPi⟩ := definable_isStage (V := V)
  obtain ⟨ι, hι, hi, r, hr, hf, U, hU, hs⟩ := exists_recursion hCH hP hPi
    fun G hG ↦ exists_isStage hG
  exact ⟨ι, r, U, hι, hi, hr, hf, hU, hs⟩

namespace IsGround

/-- The system of tests at a countable ordinal. -/
@[expose] noncomputable def sys (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ)
    (δ : ZFSet.{u}) : TestSystem.{u} := tests V (ptY (U δ)) (setS (U δ)) δ

/-- The systems of tests at all countable ordinals. -/
@[expose] def systems (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u} → Set ℕ) :
    Set TestSystem.{u} := {T | ∃ δ ∈ aleph1In V, T = sys V U δ}

private theorem ar_row {S : Set ℕ} (hS : S ∈ reals V) (k : ℕ) :
    Ar (reals V) fun n : ℕ ↦ n ∈ row S k := by
  have hA := arithClosed_reals (V := V)
  have h := ar_mem hS
  simp only [row, Set.mem_ofPred_eq]
  arith hA [h, Primrec₂.natPair]

private theorem row_mem {S : Set ℕ} (hS : S ∈ reals V) (k : ℕ) : row S k ∈ reals V := by
  have h := ar_row hS k
  unfold Ar at h
  simpa using h

/-- The set of strings of a stage is arithmetical in the model. -/
theorem ar_setS (h : IsGround V ι r U) (hα : α ∈ aleph1In V) :
    Ar (reals V) fun s ↦ s ∈ setS (U α) := by
  have hA := arithClosed_reals (V := V)
  have h1 := ar_row (h.real α hα).1 1
  simp only [setS, strings, Set.mem_ofPred_eq]
  arith hA [h1]

/-- The set of strings of a stage has finite weight. -/
theorem small (h : IsGround V ι r U) (hα : α ∈ aleph1In V) : weight (setS (U α)) ≠ ∞ := by
  obtain ⟨G, -, hG, -⟩ := h.stage α hα
  exact hG.small

/-- The ones of a point form a set in the model. -/
theorem ones_mem (h : IsGround V ι r U) (hα : α ∈ aleph1In V) :
    {i | ptX (U α) i = true} ∈ reals V := by
  have := row_mem (h.real α hα).1 2
  simpa [ptX, pt] using this

/-- The point used for avoiding strings belongs to the model. -/
theorem ptY_mem (h : IsGround V ι r U) (hδ : δ ∈ aleph1In V) :
    {i | ptY (U δ) i = true} ∈ reals V := by
  simpa [ptY, pt] using row_mem (h.real δ hδ).1 0

/-- The systems belong to the model. -/
theorem isIn (h : IsGround V ι r U) {T : TestSystem.{u}} (hT : T ∈ systems V U) : T.IsIn V := by
  obtain ⟨δ, hδ, rfl⟩ := hT
  exact isIn_tests (h.ptY_mem hδ) (h.ar_setS hδ) (trans aleph1In_mem hδ)

/-- **Late points pass the sets of strings of all stages.** -/
theorem passes_setS (h : IsGround V ι r U) (hδ : δ ∈ aleph1In V) (hα : α ∈ aleph1In V)
    (hδα : α ∉ δ) : Passes (ptX (U α)) (setS (U δ)) := by
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨G, -, hG, hGe, -⟩ := h.stage α hα
  rcases (ho.mem hα).mem_trichotomous (ho.mem hδ) with hlt | rfl | hlt
  · exact (hδα hlt).elim
  · have he : targets G (row (U α) 1) (Nat.pair 3 0) = setS (U α) := by
      ext s
      simp [targets, setS, strings]
    exact he ▸ hG.passX (Nat.pair 3 0) (he ▸ hG.small)
  · obtain ⟨n, hn⟩ := hGe δ hlt
    have he : targets G (row (U α) 1) (Nat.pair 1 n) = setS (U δ) := by
      ext s
      simp [targets, setS, strings, hn]
    exact he ▸ hG.passX (Nat.pair 1 n) (he ▸ h.small hδ)

private theorem weight_segs (x : ℕ → Bool) : weight {s | s = seg x s.length} ≠ ∞ := by
  have h1 : {s | s = seg x s.length} = ⋃ k, {seg x k} := by
    ext s
    simp only [Set.mem_ofPred_eq, Set.mem_iUnion, Set.mem_singleton_iff]
    exact ⟨fun h ↦ ⟨_, h⟩, by rintro ⟨k, rfl⟩; simp⟩
  have h2 (k : ℕ) : weight {seg x k} ≤ 2⁻¹ ^ (k + (0 + 1)) * 2 := by
    unfold weight
    rw [tsum_eq_single (seg x k) (by
      intro s hs
      exact Set.indicator_of_notMem (by simpa using hs) _)]
    rw [Set.indicator_of_mem (by simp), length_seg, zero_add, pow_succ, mul_assoc,
      ENNReal.inv_mul_cancel (by simp) (by simp), mul_one]
  rw [h1]
  refine ne_top_of_le_ne_top ?_ ((weight_iUnion_le _).trans (tsum_le_tsum h2))
  rw [ENNReal.tsum_mul_right, tsum_pow_add]
  simp

/-- The points are pairwise different. -/
theorem ptX_ne (h : IsGround V ι r U) (hα : α ∈ aleph1In V) (hβ : β ∈ α) :
    ptX (U α) ≠ ptX (U β) := by
  intro he
  obtain ⟨G, -, hG, hGe, -⟩ := h.stage α hα
  obtain ⟨n, hn⟩ := hGe β hβ
  have ht : targets G (row (U α) 1) (Nat.pair 2 n) = {s | s = seg (ptX (U β)) s.length} := by
    ext s
    simp [targets, hn, pre_iff, ptX]
  have hp := hG.passX (Nat.pair 2 n) (ht ▸ weight_segs _)
  rw [ht, he] at hp
  obtain ⟨m, hm⟩ := hp
  exact hm m le_rfl (by simp)

/-- **The points form a Sierpiński set.** Every set of strings of finite weight in the model is
passed by all but countably many points. -/
theorem passes_late (h : IsGround V ι r U) {T : Set Str} (hT : Ar (reals V) fun s ↦ s ∈ T)
    (hw : weight T ≠ ∞) : ∃ β ∈ aleph1In V, ∀ α ∈ aleph1In V, β ∈ α →
      Passes (ptX (U α)) T := by
  have hTV := image_mem hT
  obtain ⟨β, hβ, -⟩ := h.inj.1.2 _
    ((mem_powersetIn omega_mem).mpr ⟨hTV, natSet_subset.{u} _⟩)
  refine ⟨β, (ZFSet.pair_mem_prod.mp (h.inj.1.1 hβ)).2, fun α hα hβα ↦ ?_⟩
  obtain ⟨G, -, hG, -, hGr⟩ := h.stage α hα
  obtain ⟨n, hn⟩ := hGr _ hTV β hβα hβ
  have ht : targets G (row (U α) 1) (Nat.pair 0 n) = T := by
    ext s
    simp [targets, hn]
  exact ht ▸ hG.passX (Nat.pair 0 n) (ht ▸ hw)

/-! ### Submodels are good -/

/-- Sets in the submodel are taken into account in the stage of its height. -/
private theorem exists_row (h : IsGround V ι r U) (hm : Model V θ N) (hι : ι ∈ N)
    (h1 : aleph1In V ∈ N) {G S : Set ℕ}
    (hG : ∀ S ∈ reals V, ∀ ξ ∈ N ∩ aleph1In V, ZFSet.pair (natSet S) ξ ∈ ι → ∃ n, row G n = S)
    (hS : S ∈ reals N) : ∃ n, row G n = S := by
  have hSN : natSet.{u} S ∈ N := hS
  have hSP : natSet.{u} S ∈ powersetIn V ZFSet.omega :=
    (mem_powersetIn omega_mem).mpr ⟨hm.trans hSN, natSet_subset _⟩
  obtain ⟨ξ', hξ', -⟩ := h.inj.1.2 _ hSP
  obtain ⟨ξ, hξN, hξ⟩ := hm.pick (hm.section_mem h1 hι hSN)
    ⟨ξ', ZFSet.mem_sep.mpr ⟨(ZFSet.pair_mem_prod.mp (h.inj.1.1 hξ')).2, hξ'⟩⟩
  obtain ⟨hξ1, hξ⟩ := ZFSet.mem_sep.mp hξ
  exact hG S (hm.trans hSN) ξ (ZFSet.mem_inter.mpr ⟨hξN, hξ1⟩) hξ

/-- **Submodels are good for the system at their height.** -/
theorem good (h : IsGround V ι r U) (hm : ArithModel V θ N) (hι : ι ∈ N)
    (h1 : aleph1In V ∈ N) : (sys V U (N ∩ aleph1In V)).Good N := by
  have hδ : N ∩ aleph1In V ∈ aleph1In V := hm.model.height_mem
  obtain ⟨G, -, hG, -, hGr⟩ := h.stage _ hδ
  have hrow {S : Set ℕ} (hS : S ∈ reals N) := h.exists_row hm.model hι h1 hGr hS
  have hA := hm.arithClosed
  have hne := hm.nonempty
  have hω := hm.omega
  refine .of_double (fun g hg hD ↦ ?_) (fun t ht hS k ↦ ?_) fun x hx ↦ ?_
  · -- all lists after the diagonal together have finite weight
    have hval (i m : ℕ) : ∃ a : ℕ, apply g (ZFSet.pair (zfNat i) (zfNat m)) = zfNat a ∧
        (∃ l : List Str, encode l = a) ∧ weight (listSet a) ≤ 2⁻¹ ^ m := by
      have ha := apply_mem_codomain hD.func (ZFSet.pair_mem_prod.mpr
        ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩)
      obtain ⟨a, ha⟩ := mem_omega_iff.mp (natSet_subset _ ha)
      exact ⟨a, ha, mem_testsW.mp (ha ▸ hD.small i m)⟩
    choose a ha hal haw using hval
    have hgn := isFunction_of_isFunc hD.func
    have hgm (i m b : ℕ) : ZFSet.pair (ZFSet.pair (zfNat i) (zfNat m)) (zfNat b) ∈ g ↔
        b = a i m := by
      have hp := pair_apply_mem hgn (a := ZFSet.pair (zfNat i) (zfNat m)) (by
        rw [dom_eq_of_isFunc hD.func]
        exact ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩)
      rw [ha] at hp
      exact ⟨fun h ↦ zfNat_injective (hgn.2 _ _ _ h hp), fun h ↦ h ▸ hp⟩
    obtain ⟨π, hπ⟩ := exists_program.{u} (Primrec.nat_iff.mp (Primrec.fst.comp .unpair))
    obtain ⟨π', hπ'⟩ := exists_program.{u} (Primrec.nat_iff.mp (Primrec.snd.comp .unpair))
    have hπN := hm.nat π
    have hπN' := hm.nat π'
    have hp := hm.prim
    have hgr := hm.real (R := fun q ↦ ∃ i ∈ ZFSet.omega.{u}, ∃ w ∈ ZFSet.omega.{u},
      ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair (zfNat π) (ZFSet.pair q i) ∈ primSet ∧
      ZFSet.pair (zfNat π') (ZFSet.pair q w) ∈ primSet ∧
      ZFSet.pair (zfNat π) (ZFSet.pair w m) ∈ primSet ∧
      ZFSet.pair (zfNat π') (ZFSet.pair w b) ∈ primSet ∧
      ∃ v ∈ g, ∃ c ∈ v, ∃ p ∈ c, v = ZFSet.pair p b ∧ p = ZFSet.pair i m) (by bdef hne)
    have hv (p b : ZFSet.{u}) : (∃ v ∈ g, ∃ c ∈ v, ∃ p' ∈ c, v = ZFSet.pair p' b ∧ p' = p) ↔
        ZFSet.pair p b ∈ g := by
      constructor
      · rintro ⟨_, hv, c, -, _, -, rfl, rfl⟩
        exact hv
      · exact fun h ↦ ⟨_, h, {p}, by simp [ZFSet.pair], p, by simp, rfl, rfl⟩
    simp only [exists_mem_omega, hπ, hπ', hv, hgm] at hgr
    have hga := ar_mem hgr
    let E : Set Str := {s | ∃ i m : ℕ, i ≤ m ∧ s ∈ listSet (a i m)}
    have hE : Ar (reals N) fun s ↦ s ∈ E := by
      have hl : Ar (reals N) fun p : ℕ × Str ↦ p.2 ∈ listSet p.1 := by
        simp only [listSet, Set.mem_ofPred_eq]
        arith hA
      have : Ar (reals N) fun s : Str ↦ ∃ i m b : ℕ, i ≤ m ∧
          Nat.pair i (Nat.pair m b) ∈ {q : ℕ | ∃ i w m b : ℕ, i = q.unpair.1 ∧ w = q.unpair.2 ∧
            m = w.unpair.1 ∧ b = w.unpair.2 ∧ b = a i m} ∧ s ∈ listSet b := by
        obtain ⟨Q, hQ, h⟩ : ∃ Q : ℕ × Str → Prop, Ar (reals N) Q ∧
          ∀ b s, s ∈ listSet b ↔ Q (b, s) := ⟨_, hl, fun _ _ ↦ Iff.rfl⟩
        simp only [h]
        obtain ⟨Q', hQ', h'⟩ : ∃ Q : ℕ → Prop, Ar (reals N) Q ∧ ∀ q, (∃ i w m b : ℕ,
          i = q.unpair.1 ∧ w = q.unpair.2 ∧ m = w.unpair.1 ∧ b = w.unpair.2 ∧ b = a i m) ↔ Q q :=
            ⟨_, hga, fun _ ↦ Iff.rfl⟩
        simp only [Set.mem_ofPred_eq, h']
        arith hA [hQ, hQ', Primrec₂.natPair]
      refine this.of_iff fun s ↦ exists_congr fun i ↦ exists_congr fun m ↦ ?_
      constructor
      · rintro ⟨b, him, ⟨i', w, m', b', rfl, rfl, rfl, rfl, hb⟩, hs⟩
        simp only [Nat.unpair_pair] at hb
        exact ⟨him, hb ▸ hs⟩
      · exact fun ⟨him, hs⟩ ↦ ⟨a i m, him, ⟨_, _, _, _, rfl, rfl, rfl, rfl, by simp⟩, hs⟩
    have hEw : weight E ≠ ∞ := by
      have h1 : E ⊆ ⋃ i, ⋃ k, listSet (a i (i + k)) := by
        rintro s ⟨i, m, him, hs⟩
        obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le him
        exact Set.mem_iUnion.mpr ⟨i, Set.mem_iUnion.mpr ⟨k, hs⟩⟩
      have h2 (i : ℕ) : weight (⋃ k, listSet (a i (i + k))) ≤ 2⁻¹ ^ i * 2 := by
        refine (weight_iUnion_le _).trans ((tsum_le_tsum fun k ↦ haw i (i + k)).trans ?_)
        simp only [pow_add]
        rw [ENNReal.tsum_mul_left]
        refine mul_le_mul_right ?_ _
        have := tsum_pow_add 0
        simp only [zero_add, pow_zero, pow_succ] at this
        rw [ENNReal.tsum_mul_right] at this
        rw [← mul_one (∑' _, _), ← ENNReal.inv_mul_cancel (a := 2) (by simp) (by simp),
          ← mul_assoc, this, one_mul]
      have h3 : ∑' i : ℕ, (2⁻¹ : ℝ≥0∞) ^ i * 2 ≠ ∞ := by
        have : ∑' i : ℕ, (2⁻¹ : ℝ≥0∞) ^ i * 2 = (∑' i : ℕ, 2⁻¹ ^ (i + (0 + 1))) * 4 := by
          rw [← ENNReal.tsum_mul_right]
          refine tsum_congr fun i ↦ ?_
          rw [zero_add, pow_succ, mul_assoc, show (4 : ℝ≥0∞) = 2 * 2 by norm_num, ← mul_assoc 2⁻¹,
            ENNReal.inv_mul_cancel (by simp) (by simp), one_mul]
        rw [this, tsum_pow_add]
        simp
      exact ne_top_of_le_ne_top h3 ((weight_mono h1).trans
        ((weight_iUnion_le _).trans (tsum_le_tsum h2)))
    have hEN : {n | ∃ s : Str, encode s = n ∧ s ∈ E} ∈ reals N := by
      have : Ar (reals N) fun n : ℕ ↦ ∃ s : Str, encode s = n ∧ s ∈ E := by arith hA [hE]
      unfold Ar at this
      simpa using this
    obtain ⟨n, hn⟩ := hrow hEN
    have hs : strings (row G n) = E := by
      ext s
      simp [strings, hn]
    obtain ⟨k, hk⟩ := hG.passY n (hs ▸ hEw)
    rw [hs] at hk
    refine ⟨k, fun i hi m hm hb ↦ ?_⟩
    rw [ha] at hb
    obtain ⟨s, hs, hsy⟩ := mem_testsBad.mp hb
    have hl : m ≤ s.length := by
      have h1 := (le_weight hs).trans (haw i m)
      by_contra! hlt
      have h2 : (2⁻¹ : ℝ≥0∞) ^ m < 2⁻¹ ^ s.length := by
        simp only [← ENNReal.inv_pow]
        exact ENNReal.inv_lt_inv.mpr (by exact_mod_cast Nat.pow_lt_pow_right (by omega) hlt)
      exact absurd h1 (not_le.mpr h2)
    exact hk s.length (hi.trans (hm.trans hl)) (hsy ▸ ⟨i, m, hm, hs⟩)
  · -- a sequence is caught at some index above every bound
    have hval (n : ℕ) : ∃ T : Set ℕ, apply t (zfNat n) = natSet T ∧
        ∀ c, weight (valueAt T c) ≤ 2⁻¹ ^ n := by
      have ha := apply_mem_codomain hS.func (zfNat_mem_omega n)
      obtain ⟨T, hT⟩ := exists_natSet ((mem_powersetIn omega_mem).mp ha).2
      have := hS.small n
      rw [← hT] at this
      exact ⟨T, hT.symm, (mem_testsU.mp this).2⟩
    choose T hT hTw using hval
    have htn := isFunction_of_isFunc hS.func
    have htm (n b : ℕ) : (∃ v ∈ t, ∃ c ∈ v, ∃ w ∈ c, v = ZFSet.pair (zfNat n) w ∧
        zfNat b ∈ w) ↔ b ∈ T n := by
      have hp := pair_apply_mem htn (a := zfNat n) (by
        rw [dom_eq_of_isFunc hS.func]
        exact zfNat_mem_omega n)
      rw [hT] at hp
      constructor
      · rintro ⟨v, hv, c, -, w, -, rfl, hb⟩
        exact zfNat_mem_natSet.mp (htn.2 _ _ _ hp hv ▸ hb)
      · exact fun h ↦ ⟨_, hp, {zfNat n, natSet (T n)}, by simp [ZFSet.pair], _, by simp, rfl,
          zfNat_mem_natSet.mpr h⟩
    obtain ⟨π, hπ⟩ := exists_program.{u} (Primrec.nat_iff.mp (Primrec.fst.comp .unpair))
    obtain ⟨π', hπ'⟩ := exists_program.{u} (Primrec.nat_iff.mp (Primrec.snd.comp .unpair))
    have hπN := hm.nat π
    have hπN' := hm.nat π'
    have hp := hm.prim
    have hgr := hm.real (R := fun q ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ b ∈ ZFSet.omega.{u},
      ZFSet.pair (zfNat π) (ZFSet.pair q n) ∈ primSet ∧
      ZFSet.pair (zfNat π') (ZFSet.pair q b) ∈ primSet ∧
      ∃ v ∈ t, ∃ c ∈ v, ∃ w ∈ c, v = ZFSet.pair n w ∧ b ∈ w) (by bdef hne)
    simp only [exists_mem_omega, hπ, hπ', htm] at hgr
    obtain ⟨a, ha⟩ := hrow hgr
    have hr : row (row G a) (Nat.pair a k) = T (Nat.pair a k) := by
      ext b
      rw [ha]
      simp [row]
    refine ⟨Nat.pair a k, Nat.right_le_pair a k, ?_⟩
    rw [hT]
    refine mem_testsHit.mpr ⟨?_, ?_⟩
    · have := apply_mem_codomain hS.func (zfNat_mem_omega (Nat.pair a k))
      rw [hT] at this
      exact ((mem_powersetIn omega_mem).mp this).1
    · have h2 := hG.catch_ (Nat.pair a k)
      simp only [Nat.unpair_pair, hr] at h2
      exact h2 (weight_value_le (hTw _) _)
  · exact ⟨fun h ↦ ZFSet.mem_inter.mpr ⟨h, hx⟩, fun h ↦ (ZFSet.mem_inter.mp h).1⟩

/-- **The ground model.** There is a parameter such that every countable elementary submodel which
contains it is good for some system of the class, and contains the parameters of this system. -/
theorem exists_param (h : IsGround V ι r U) (Z : ZFSet.{u}) (hZ : Z ∈ V) : ∃ z ∈ V,
    ∀ θ N, Model V θ N → z ∈ N → ArithModel V θ N ∧ Z ∈ N ∧ r ∈ N ∧ aleph1In V ∈ N ∧
      (sys V U (N ∩ aleph1In V)).Mem N ∧ (sys V U (N ∩ aleph1In V)).Good N := by
  have h1 := aleph1In_mem (M := V)
  have h0 : ∅ ∈ aleph1In V := isOrdinal_aleph1In.isTransitive.mem_trans ZFSet.omega_zero
    omega_mem_aleph1In
  have hi := h.isIn ⟨∅, h0, rfl⟩
  refine ⟨ZFSet.pair (ZFSet.pair primSet ι) (ZFSet.pair (ZFSet.pair (aleph1In V) Z)
    (ZFSet.pair r (ZFSet.pair (ZFSet.pair (sys V U ∅).A (sys V U ∅).W)
      (ZFSet.pair (sys V U ∅).B (sys V U ∅).U)))),
    pair_mem (pair_mem primSet_mem h.memι) (pair_mem (pair_mem h1 hZ) (pair_mem h.mem
      (pair_mem (pair_mem hi.A hi.W) (pair_mem hi.B hi.U)))), fun θ N hm hX ↦ ?_⟩
  have hp {x y} (h : ZFSet.pair x y ∈ N) := elemSubmodel_pair_proj_mem hm.mem hm.regular
    hm.elem.2.2 h
  obtain ⟨h₁, h₂⟩ := hp hX
  obtain ⟨hprim, hι⟩ := hp h₁
  obtain ⟨h₃, h₄⟩ := hp h₂
  obtain ⟨h1N, hZN⟩ := hp h₃
  obtain ⟨hr, h₅⟩ := hp h₄
  obtain ⟨h₆, h₇⟩ := hp h₅
  have hm' : ArithModel V θ N := ⟨hm, hprim⟩
  exact ⟨hm', hZN, hr, h1N, ⟨(hp h₆).1, (hp h₆).2, (hp h₇).1, (hp h₇).2, h1N⟩, h.good hm' hι h1N⟩

/-- Every element of the model belongs to a good submodel. -/
theorem supplied (h : IsGround V ι r U) : Supplied V (systems V U) := fun x hx ↦ by
  obtain ⟨z, hz, H⟩ := h.exists_param x hx
  obtain ⟨θ, N, hm, hN⟩ := exists_model (singleton_mem hz) (isCountableIn_singleton hz)
  obtain ⟨-, hxN, -, -, hT, hG⟩ := H θ N hm (hN (ZFSet.mem_singleton.mpr rfl))
  exact ⟨θ, hm.mem, hm.regular, hm.large, N, hm.elem, hxN, _, ⟨_, hm.height_mem, rfl⟩, hT, hG⟩

end IsGround

end TopologyByExample.Forcing.RandomGuess
