/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Fusion
public import TopologyByExample.Forcing.PointKept.Fusion
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Properties of the limit of a run

The limit of a run is generic for the submodel, and it forces that the point avoids the lists of
strings with a table in the submodel from some place on.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params
open MeasuredQSet RandomGuess PartitionTight Encodable ProperIteration Filter

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y H θ N q w d r : ZFSet.{u}} {l : ℕ → ℕ} {x : ℕ → Bool}
  {S F b G : ℕ → ZFSet.{u}} {L lv c : ℕ → ℕ}

/-- Late levels are large enough for the pruning. -/
theorem eventually_fit : ∀ᶠ i in atTop, (i + 1) * 2 ^ (i + 2) ≤ 2 ^ (Num.k i).sqrt := by
  filter_upwards [eventually_le_sqrt 2] with i hi
  calc (i + 1) * 2 ^ (i + 2) ≤ 2 ^ (i + 1) * 2 ^ (i + 2) :=
        Nat.mul_le_mul_right _ Nat.lt_two_pow_self.le
    _ = 2 ^ (i + 1 + (i + 2)) := (pow_add _ _ _).symm
    _ ≤ _ := Nat.pow_le_pow_right two_pos (le_trans (by nlinarith) hi)

namespace Run

variable {h : Setting D V T Y H θ N l}

/-- **The point avoids the lists with a table which is considered.** -/
theorem avoids (R : Run h x S F b G L lv c) (hs : Stages (fun n t ↦ node t ∈ S n)
    (fun n ↦ labs l (c n) (S n) (F n)) (fun n ↦ rds l (c n) (S n) (F n))
      (fun n ↦ levs l (c n) (S n) (F n)) (fun n ↦ readWidth (c n) (c n))
        (fun j ↦ seg x (l j)) L lv)
    (hq : ∀ u, node u ∈ q → Pruned (BigIn D T)
      (fun n ↦ labs l (c n) (S n) (F n)) (fun n ↦ rds l (c n) (S n) (F n))
        (fun n ↦ levs l (c n) (S n) (F n)) (fun j ↦ seg x (l j)) L u)
    {n k i j : ℕ} {G' : ZFSet.{u}} (hG : ZFSet.pair (zfNat k) G' ∈ F n) (hk : k ≤ j)
    (hj : L 0 ≤ j) (hij : i ≤ j) (hw : w ∈ D.conds V T Y) (hwq : w ⊆ q) {a : ZFSet.{u}}
    (ha : ZFSet.pair w (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat j)) a) ∈ G') :
    a ∉ (pointSystem.{u} x).bad := by
  have hB := thins_bigIn h.thins T
  have hm := hs.strictMono
  have hF {m : ℕ} (hm : n ≤ m) : ZFSet.pair (zfNat k) G' ∈ F m := by
    induction m, hm using Nat.le_induction with
    | base => exact hG
    | succ m _ ih => exact ((R.good m).mem _).mpr (.inl ih)
  -- A late stage.
  let m := max n j
  have hjm : j < L (m + 1) := (le_max_right n j).trans_lt
    ((Nat.lt_succ_self m).trans_le hm.le_apply)
  have hFm := hF (le_max_left n j : n ≤ m)
  obtain ⟨e, he⟩ := R.readable m
  have hGt := (he.isTable hFm).1
  obtain ⟨a, rfl⟩ := hGt.exists_nat ha
  have hwc := ((mem_conds_of_valid h.sub h.valid).mp hw).2
  obtain ⟨v, hvw, -, hvl⟩ := hwc.tree.exists_above hwc.ne (n := lv (m + 1))
    (by rw [lh_empty]; exact Nat.zero_le _)
  obtain ⟨v, rfl⟩ := exists_node (hwc.tree.seq hvw)
  rw [lh_node] at hvl
  have hvq := hq v (hwq hvw)
  have hwS : w ⊆ S (m + 1) := fun t ht ↦ by
    obtain ⟨t, rfl⟩ := exists_node (hwc.tree.seq ht)
    exact hs.mem_of_pruned hB (hq t (hwq ht)) (m + 1)
  have hd := ((R.decidesAt hjm hFm).2 i hij).mono h.valid hGt (R.mem_conds m) (R.mem_conds (m + 1))
    (R.good m).step.sub le_rfl
  obtain ⟨a', h1, h2⟩ := hd.exists_value h.valid hGt (R.mem_conds (m + 1)) hw hwS hvw hvl.ge
  have h3 := hGt.down ((poset_le h.sub h.T_mem h.Y_mem).mpr
    ⟨cone_mem_conds h.sub h.valid hw hvw, hw, subtreeAt_subset⟩) ha
  obtain rfl := zfNat_injective (hGt.unique h1 h3)
  have hnot := hs.notMem hB hvq (hvl ▸ (hs.lt m).le) (hvl ▸ hs.next_level (m + 1)) hj
    (hvl ▸ (hjm.trans (hs.lt m)).le) (hvl ▸ hs.level' m j hjm)
  rw [mem_bad]
  intro hit
  obtain ⟨t, rfl, -, ht, -⟩ := mem_rate.mp (mem_wide.mp (hGt.small ha)).2.2.2
  refine hnot ?_
  rw [R.rds_eq]
  exact ⟨encode t, ⟨hwS hvw, k, hk, G', hF ((le_max_left n j).trans (Nat.le_succ _)), i, hij, h2⟩,
    t, rfl, (hits_iff ht).mp hit⟩

end Run

/-- **Dense sets give tables.** -/
theorem Setting.exists_dense_table (h : Setting D V T Y H θ N l) (hd : d ∈ N)
    (hP : Has N (D.poset h.sub h.T_mem h.Y_mem)) (hds : d ⊆ D.conds V T Y)
    (hdd : (D.poset h.sub h.T_mem h.Y_mem).IsDense d) : ∃ G ∈ N,
      IsTable l 0 (D.poset h.sub h.T_mem h.Y_mem) G ∧
        ∀ w y, ZFSet.pair w y ∈ G → ∃ a ∈ d, w ⊆ a := by
  have hN := h.model
  have hne := hN.nonempty
  have hω := hN.omega
  have hC : codeSet.{u} ∈ N := h.env.code
  have hgr := PPointLimit.Model.prod_mem hN.model hω hω
  have hgC := PPointLimit.Model.prod_mem hN.model hgr hC
  have hPc := hP.carrier
  have hle := hP.order
  let Q := D.poset h.sub h.T_mem h.Y_mem
  let o : ZFSet.{u} := zfNat (encode ([] : List Str))
  have ho : o ∈ N := hN.nat _
  have hoC : o ∈ codeSet.{u} := zfNat_mem_natSet.mpr ⟨[], rfl⟩
  have hG := sep_mem_model hN.model (PPointLimit.Model.prod_mem hN.model hPc hgC) (R := fun z ↦
    ∃ w ∈ Q.P, ∃ y ∈ ZFSet.prod natPairs codeSet, z = ZFSet.pair w y ∧ (∃ x ∈ natPairs,
      y = ZFSet.pair x o) ∧ ∃ a ∈ d, ZFSet.pair w a ∈ Q.le) (by bdef hne)
  have hmem {w y : ZFSet.{u}} : ZFSet.pair w y ∈ ZFSet.sep (fun z ↦
      ∃ w ∈ Q.P, ∃ y ∈ ZFSet.prod natPairs codeSet, z = ZFSet.pair w y ∧ (∃ x ∈ natPairs,
        y = ZFSet.pair x o) ∧ ∃ a ∈ d, ZFSet.pair w a ∈ Q.le) (ZFSet.prod Q.P
          (ZFSet.prod natPairs codeSet)) ↔ (∃ x ∈ natPairs, y = ZFSet.pair x o) ∧ ∃ a ∈ d,
          Q.Le w a := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, w', -, y', -, he, h1⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact h1
    · rintro ⟨⟨x, hx, rfl⟩, a, ha, hwa⟩
      have hy : ZFSet.pair x o ∈ ZFSet.prod natPairs codeSet := ZFSet.pair_mem_prod.mpr ⟨hx, hoC⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hwa.mem_left, hy⟩, w, hwa.mem_left, _, hy, rfl,
        ⟨x, hx, rfl⟩, a, ha, hwa⟩
  refine ⟨_, hG, ⟨ZFSet.sep_subset, fun {p q x} hqp hp ↦ ?_, fun {p x a a'} ha ha' ↦ ?_,
    fun {p x a} hp ↦ ?_, fun p hp x hx ↦ ?_⟩, fun w y hw ↦ ?_⟩
  · obtain ⟨h1, a, ha, h2⟩ := hmem.mp hp
    exact hmem.mpr ⟨h1, a, ha, hqp.trans h2⟩
  · obtain ⟨⟨_, -, h1⟩, -⟩ := hmem.mp ha
    obtain ⟨⟨_, -, h2⟩, -⟩ := hmem.mp ha'
    exact (ZFSet.pair_inj.mp h1).2.trans (ZFSet.pair_inj.mp h2).2.symm
  · obtain ⟨⟨x', hx, h1⟩, -⟩ := hmem.mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact mem_wide.mpr ⟨hi, hj, hoC, mem_rate.mpr isTest_nil⟩
  · obtain ⟨a, ha, hap⟩ := hdd p hp
    exact ⟨a, o, hap, hmem.mpr ⟨⟨x, hx, rfl⟩, a, ha, .refl (hds ha)⟩⟩
  · obtain ⟨-, a, ha, h1⟩ := hmem.mp hw
    exact ⟨a, ha, ((poset_le h.sub h.T_mem h.Y_mem).mp h1).2.2⟩

namespace Run

variable {h : Setting D V T Y H θ N l}

/-- **The limit of a run is generic for the submodel.** -/
theorem generic (R : Run h x S F b G L lv c) (hP : Has N (D.poset h.sub h.T_mem h.Y_mem))
    (hq : q ∈ D.conds V T Y) (hqS : ∀ n, q ⊆ S n) :
    IsNGenericIn V (D.poset h.sub h.T_mem h.Y_mem) N q := by
  have hN := h.model.model
  refine ⟨hq, fun d hdN hds hdd r hr ↦ ?_⟩
  obtain ⟨G', hG'N, hG', hGd⟩ := h.exists_dense_table hdN hP hds hdd
  obtain ⟨n, rfl⟩ := R.tables G' hG'N 0 hG'
  obtain ⟨m, hm⟩ := (R.good n).all 0 0
  obtain ⟨hrC, -, hrq⟩ := (poset_le h.sub h.T_mem h.Y_mem).mp hr
  obtain ⟨hrV, hrc⟩ := (mem_conds_of_valid h.sub h.valid).mp hrC
  obtain ⟨v, hvr, -, hvl⟩ := hrc.tree.exists_above hrc.ne (n := m)
    (by rw [lh_empty]; exact Nat.zero_le _)
  have hrS : r ⊆ S (n + 1) := fun _ h ↦ hqS _ (hrq h)
  have hSN := R.mem (n + 1)
  have hvS := hrS hvr
  obtain ⟨o, -, ho⟩ := hm v hvS hvl
  obtain ⟨a, ha, hva⟩ := hGd _ _ ho
  -- The member of the dense set can be found in the submodel.
  have hSc : IsCountableIn V (S (n + 1)) := isCountableIn_of_subset (hN.trans hSN)
    (finSeqs_mem_of_mem omega_mem) (fun _ h ↦ (R.isCond (n + 1)).tree.seq h)
    isCountableIn_finSeqs_omega
  have hvN : v ∈ N := hN.countable_subset hSN hSc hvS
  have hne := h.model.nonempty
  obtain ⟨a, haN, ha⟩ := hN.pick (sep_mem_model hN hdN (R := fun a ↦ ∀ x ∈ S (n + 1),
    ((∀ y ∈ x, y ∈ v) ∨ ∀ y ∈ v, y ∈ x) → x ∈ a) (by bdef hne))
    ⟨a, ZFSet.mem_sep.mpr ⟨ha, fun x hx h1 ↦ hva (mem_subtreeAt.mpr ⟨hx, h1.imp
      (fun h _ h' ↦ h _ h') fun h _ h' ↦ h _ h'⟩)⟩⟩
  obtain ⟨ha, hSa⟩ := ZFSet.mem_sep.mp ha
  have hcC := cone_mem_conds h.sub h.valid hrC hvr
  refine ⟨a, ZFSet.mem_inter.mpr ⟨ha, haN⟩, subtreeAt r v, hcC,
    (poset_le h.sub h.T_mem h.Y_mem).mpr ⟨hcC, hrC, subtreeAt_subset⟩,
    (poset_le h.sub h.T_mem h.Y_mem).mpr ⟨hcC, hds ha, fun x hx ↦ ?_⟩⟩
  obtain ⟨hx, hxv⟩ := mem_subtreeAt.mp hx
  exact hSa x (hrS hx) (hxv.imp (fun h _ h' ↦ h h') fun h _ h' ↦ h h')

end Run

end TopologyByExample.Forcing.PointKept
