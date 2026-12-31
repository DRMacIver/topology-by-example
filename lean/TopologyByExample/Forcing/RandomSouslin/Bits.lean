/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomSouslin.Random
import TopologyByExample.Forcing.Random.FairCoin
import TopologyByExample.Forcing.RandomExtension.Model
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Conditions specifying a single random bit

For each coordinate of the random poset, the cylinders prescribing its two
possible values have conditions in the ground model. The predicate describing
such a condition is definable uniformly in the coordinate and the value.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel MeasureTheory

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}

/-- The condition `p` says that the coin at `γ` is `y`. -/
@[expose] def IsRndBit (M : Set ZFSet.{u}) (γ y p : ZFSet.{u}) : Prop :=
  ∃ e ∈ M, ∃ T ∈ M, p = ZFSet.pair e T ∧ ∃ i ∈ ZFSet.omega, ZFSet.pair i γ ∈ e ∧
    ∀ t ∈ rndBinSeqs, t ∈ T ↔ (i ∈ dom t → ZFSet.pair i y ∈ t)

/-- Definability of the single-coordinate condition. -/
theorem definable3_isRndBit : Definable3 M (IsRndBit M) := by
  have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ZFSet.pair (ρ 0) (ρ 6) ∈ ρ 5 ∧
      ∀ t ∈ ρ 1, t ∈ ρ 4 ↔ (ρ 0 ∈ dom t → ZFSet.pair (ρ 0) (ρ 2) ∈ t)) :=
    (PureDelta0.pair_mem 0 6 5).and (PureDelta0.ball 1 ((PureDelta0.mem 0 5).iff
      ((PureDelta0.mem_dom 1 0).imp (PureDelta0.pair_mem 1 3 0))))
  have h' : DefinablePred M (fun ρ ↦ ZFSet.pair (ρ 0) (ρ 3) ∈ ρ 2 ∧
      ∀ t ∈ rndBinSeqs, t ∈ ρ 1 ↔ (ρ 0 ∈ dom t → ZFSet.pair (ρ 0) (ρ 4) ∈ t)) := by
    have h2 := (h.toDefinablePred (M := M)).reindex
      (fun | 0 => 1 | 1 => 0 | 2 => 5 | 3 => 0 | 4 => 2 | 5 => 3 | _ => 4)
    exact (h2.spec rndBinSeqs_mem).of_iff fun _ _ ↦ Iff.rfl
  exact DefinablePred.ex (DefinablePred.ex ((PureDelta0.isPair 1 0 4).toDefinablePred.and
    (DefinablePred.bex_const trans omega_mem h')))

/-- The set for a value of a coin. -/
@[expose] def rndBit (b : Bool) : ZFSet.{u} := zfNat b.toNat

private theorem bit_eq (b : Bool) : rndBit.{u} b = if b then zfNat 1 else ∅ := by
  cases b <;> rfl

private theorem bit_injective : Function.Injective rndBit.{u} := fun b c h ↦ by
  have := zfNat_injective h
  cases b <;> cases c <;> simp_all

private theorem branches_bit {e T γ : ZFSet.{u}} {k : ℕ} (hk : place e k = γ) {b : Bool}
    (h : ∀ t ∈ rndBinSeqs, t ∈ T ↔ (zfNat k ∈ dom t → ZFSet.pair (zfNat k) (rndBit b) ∈ t)) :
    branches (place e) T = {x | x γ = b} := by
  have hw (x : ZFSet.{u} → Bool) (n : ℕ) :
      rndOfFinBool (fun i : Fin n ↦ x (place e i)) ∈ rndBinSeqs.{u} :=
    mem_finSeqs.mpr ⟨_, zfNat_mem_omega n, rndOfFinBool_isFunc _⟩
  ext x
  constructor
  · intro hx
    have h1 := (h _ (hw x _)).mp (hx (k + 1)) (by
      rw [dom_eq_of_isFunc (rndOfFinBool_isFunc _)]
      exact zfNat_mem_iff.mpr (Nat.lt_succ_self k))
    obtain ⟨j, hj, hb⟩ := (pair_mem_rndOfFinBool_iff _ _ _).mp h1
    rw [← zfNat_injective hj, hk, ← bit_eq] at hb
    exact (bit_injective hb).symm
  · intro hx n
    refine (h _ (hw x n)).mpr fun hd ↦ ?_
    rw [dom_eq_of_isFunc (rndOfFinBool_isFunc _)] at hd
    refine (pair_mem_rndOfFinBool_iff _ _ _).mpr ⟨⟨k, zfNat_mem_iff.mp hd⟩, rfl, ?_⟩
    simp only [hk]
    rw [← bit_eq]
    exact congrArg rndBit (Eq.symm hx)

/-- A single-coordinate condition represents the corresponding cylinder. -/
theorem IsRndBit.randomSet (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) {γ p : ZFSet.{u}} {b : Bool}
    (hp : p ∈ (randomPoset M κ hκ hω).P) (h : IsRndBit M γ (rndBit b) p) :
    randomSet p = {x | x γ = b} := by
  obtain ⟨_, -, _, -, rfl, hi, -⟩ := (mem_randomPoset_P hκ hω).mp hp
  obtain ⟨e, -, T, -, he, i, hiω, hiγ, h⟩ := h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hiω
  exact (randomSet_pair _ _).trans
    (branches_bit (apply_eq_of_mem (isFunction_of_isFunc hi.1) hiγ) h)

private theorem bit_mem_two (b : Bool) : rndBit.{u} b ∈ zfNat.{u} 2 :=
  zfNat_mem_iff.mpr (Bool.toNat_lt b)

/-- Each of the two cylinders has a ground condition. -/
theorem exists_isRndBit (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) {γ : ZFSet.{u}} (hγ : γ ∈ κ)
    (b : Bool) : ∃ p ∈ (randomPoset M κ hκ hω).P, IsRndBit M γ (rndBit b) p := by
  have hγM := trans hκ hγ
  have hB : rndBinSeqs.{u} ∈ M := rndBinSeqs_mem
  obtain ⟨e, he, hi, hr⟩ := rnd_exists_enum_of_isCountableIn hκ (insert_mem hγM omega_mem)
    (fun _ h ↦ ZFSet.mem_insert_of_mem _ h)
    (fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hγ) fun h ↦ hω h)
    (isCountableIn_insert hγM omega_mem isCountableIn_omega)
  have heM := ((mem_funsIn omega_mem hκ).mp he).1
  obtain ⟨i, hiγ⟩ := mem_ran.mp (hr.symm ▸ ZFSet.mem_insert γ _)
  have hiω := (ZFSet.pair_mem_prod.mp (hi.1.1 hiγ)).1
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hiω
  have hbM : rndBit.{u} b ∈ M := trans omega_mem (zfNat_mem_omega _)
  let T := ZFSet.sep (fun t ↦ zfNat k ∈ dom t → ZFSet.pair (zfNat k) (rndBit b) ∈ t) rndBinSeqs
  have hT : T ∈ M := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ 1 ∈ dom (ρ 0) →
        ZFSet.pair (ρ 1) (ρ 2) ∈ ρ 0) := (PureDelta0.mem_dom 1 0).imp (PureDelta0.pair_mem 1 2 0)
    exact sep_mem_of_definable ((h.toDefinable1 (M := M) [zfNat k, rndBit b]
      (by simp [hbM, trans omega_mem hiω])).of_iff fun _ _ ↦ Iff.rfl) hB
  have hTi (t : ZFSet.{u}) (ht : t ∈ rndBinSeqs) :
      t ∈ T ↔ (zfNat k ∈ dom t → ZFSet.pair (zfNat k) (rndBit b) ∈ t) := by
    rw [ZFSet.mem_sep, and_iff_right ht]
  have hTt : rndIsTree T := by
    refine ⟨ZFSet.sep_subset, fun s hs l hl hd ↦ ?_⟩
    obtain ⟨hs, h⟩ := ZFSet.mem_sep.mp hs
    refine ZFSet.mem_sep.mpr ⟨rndBinSeqs_isPrunedTree.1.2 s hs l hl hd, fun hk ↦ ?_⟩
    obtain ⟨b, hb⟩ := mem_dom.mp hk
    obtain ⟨hbs, j, hj, y, hjy⟩ := mem_restrict.mp hb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hjy
    exact mem_restrict.mpr ⟨h (mem_dom.mpr ⟨_, hbs⟩), _, hj, _, rfl⟩
  have hTp : rndIsPrunedTree T := by
    refine ⟨hTt, ZFSet.mem_sep.mpr ⟨rndBinSeqs_isPrunedTree.2.1, fun h ↦ ?_⟩, fun s hs ↦ ?_⟩
    · obtain ⟨b, hb⟩ := mem_dom.mp h
      exact (ZFSet.notMem_empty _ hb).elim
    · obtain ⟨hs, h⟩ := ZFSet.mem_sep.mp hs
      obtain ⟨n, hn, hf⟩ := mem_finSeqs.mp hs
      have h12 := bit_mem_two.{u} b
      rw [dom_eq_of_isFunc hf] at h ⊢
      have hf' := insert_bin_isFunc (isOrdinal_omega.mem hn) hf h12
      refine ⟨_, h12, ZFSet.mem_sep.mpr ⟨mem_finSeqs.mpr ⟨_, ZFSet.omega_succ hn, hf'⟩,
        fun hk ↦ ?_⟩⟩
      rw [dom_eq_of_isFunc hf'] at hk
      rcases ZFSet.mem_insert_iff.mp hk with hk | hk
      · exact ZFSet.mem_insert_iff.mpr (.inl (hk ▸ rfl))
      · exact ZFSet.mem_insert_iff.mpr (.inr (h hk))
  have hpos : 0 < rndMeas T := by
    have hk : place e k = γ := apply_eq_of_mem (isFunction_of_isFunc hi.1) hiγ
    rw [← coinMeasure_branches (place_injective hi) hTt, branches_bit hk hTi]
    have he : {x : ZFSet.{u} → Bool | x γ = b} =
        {x | (fun _ : Fin 1 ↦ x γ) = fun _ ↦ b} := by
      ext x
      simp [funext_iff]
    rw [he, measureReal_def, coinMeasure_word (a := fun _ : Fin 1 ↦ γ)
      (Function.injective_of_subsingleton _)]
    norm_num
  exact ⟨_, (mem_randomPoset_P hκ hω).mpr ⟨e, he, T, (mem_powersetIn hB).mpr
    ⟨hT, ZFSet.sep_subset⟩, rfl, hi, fun x hx ↦ hr.symm ▸ ZFSet.mem_insert_of_mem _ hx, hTp, hpos⟩,
    e, heM, T, hT, rfl, _, hiω, hiγ, hTi⟩

/-- The condition `p` says that the coin at `γ` is `1`. -/
@[expose] def IsCoin (M : Set ZFSet.{u}) (γ p : ZFSet.{u}) : Prop :=
  IsRndBit M γ (rndBit true) p

/-- Definability of the condition for heads. -/
theorem definable2_isCoin : Definable2 M (IsCoin M) := by
  have h : DefinablePred M (fun ρ ↦ IsRndBit M (ρ 1) (ρ 0) (ρ 2)) :=
    (definable3_isRndBit (M := M)).reindex (fun | 0 => 1 | 1 => 0 | _ => 2)
  exact (h.spec (trans omega_mem (zfNat_mem_omega 1))).of_iff fun _ _ ↦ Iff.rfl

/-- A condition for heads represents the cylinder of that event. -/
theorem IsCoin.randomSet (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) {γ p : ZFSet.{u}}
    (hp : p ∈ (randomPoset M κ hκ hω).P) (h : IsCoin M γ p) :
    randomSet p = {x | x γ = true} :=
  IsRndBit.randomSet hκ hω hp (b := true) h

/-- Each coordinate has a condition prescribing heads. -/
theorem exists_isCoin (hκ : κ ∈ M) (hω : ZFSet.omega ⊆ κ) {γ : ZFSet.{u}} (hγ : γ ∈ κ) :
    ∃ p ∈ (randomPoset M κ hκ hω).P, IsCoin M γ p :=
  exists_isRndBit hκ hω hγ true

end TopologyByExample.Forcing
