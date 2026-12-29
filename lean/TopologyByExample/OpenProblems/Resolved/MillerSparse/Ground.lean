/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.OmegaHitting
import TopologyByExample.Forcing.FormulaMeta.ElemTactic
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# A sparse family meeting sequences of infinite sets

A CH ground model can choose one set for every sequence of infinite rows. Its gaps
eventually contain two points of each set listed earlier on a second list. The construction
of the increasing sequence follows the countable diagonalization in
`FreeFilterIn.exists_pseudointersection`, written by Claude under the direction of
David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MillerSparse

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Two points of `Y` occur strictly between the two endpoints. -/
def Gap (Y m n : ZFSet.{u}) : Prop :=
  ∃ i ∈ Y, ∃ j ∈ Y, m ∈ i ∧ i ∈ j ∧ j ∈ n

/-- Each sufficiently late gap in `X` contains two points of `Y`. -/
def Thin (X Y : ZFSet.{u}) : Prop :=
  ∃ k ∈ ZFSet.omega, ∀ m ∈ X, ∀ n ∈ X, k ∈ m → m ∈ n → Gap Y m n

private def Rows (D : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D

private def Meets (X D : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ZFSet.pair n m ∈ D ∧ m ∈ X

private theorem gap_mono {Y m n p : ZFSet.{u}} (hp : p ∈ ZFSet.omega) (hg : Gap Y m n) (h : n ∈ p) :
    Gap Y m p := by
  obtain ⟨i, hi, j, hj, hmi, hij, hjn⟩ := hg
  exact ⟨i, hi, j, hj, hmi, hij, (isOrdinal_omega.mem hp).isTransitive _ h hjn⟩

private theorem choose_set {A B D : ZFSet.{u}} (ha : A ∈ V) (hb : B ∈ V) (hd : D ∈ V)
    (hc : IsCountableIn V A) (hi : ∀ i ∈ A, IsInfiniteSubOmega (apply B i)) :
    ∃ X ∈ powersetIn V ZFSet.omega, IsInfiniteSubOmega X ∧
      (∀ i ∈ A, Thin X (apply B i)) ∧ (Rows D → Meets X D) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨e, he, hei⟩ := hc
  let R (k m n : ZFSet.{u}) := m ∈ n ∧ (Rows D → ZFSet.pair k n ∈ D) ∧
    ∀ i ∈ A, ∀ j ∈ k, ZFSet.pair i j ∈ e → Gap (apply B i) m n
  have hR : Definable3 V R := by
    unfold R Gap Rows
    zfdef
  have hfin (m) (hm : m ∈ ZFSet.omega) (k : ℕ) :
      ∃ n ∈ ZFSet.omega, m ∈ n ∧ ∀ i ∈ A, ∀ j ∈ zfNat.{u} k,
        ZFSet.pair i j ∈ e → Gap (apply B i) m n := by
    induction k with
    | zero =>
      exact ⟨_, ZFSet.omega_succ hm, ZFSet.mem_insert _ _,
        fun _ _ j hj ↦ (ZFSet.notMem_empty j hj).elim⟩
    | succ k ih =>
      obtain ⟨n, hn, hmn, hs⟩ := ih
      obtain ⟨p, hp, hnp, ht⟩ : ∃ p ∈ ZFSet.omega, n ∈ p ∧
          ∀ i ∈ A, ZFSet.pair i (zfNat k) ∈ e → Gap (apply B i) m p := by
        by_cases h : ∃ i ∈ A, ZFSet.pair i (zfNat k) ∈ e
        · obtain ⟨i, hai, hie⟩ := h
          have hin := hi i hai
          obtain ⟨a, hia, hna⟩ := hin.2 n hn
          obtain ⟨b, hib, hab⟩ := hin.2 a (hin.1 hia)
          have hnb := (isOrdinal_omega.mem (hin.1 hib)).isTransitive _ hab hna
          refine ⟨_, ZFSet.omega_succ (hin.1 hib), ZFSet.mem_insert_of_mem _ hnb,
            fun i' hai' hie' ↦ ?_⟩
          obtain rfl := hei.2 i hai i' hai' _ (zfNat_mem_omega k) hie hie'
          exact ⟨a, hia, b, hib, (isOrdinal_omega.mem (hin.1 hia)).isTransitive _ hna hmn,
            hab, ZFSet.mem_insert _ _⟩
        · exact ⟨_, ZFSet.omega_succ hn, ZFSet.mem_insert _ _,
            fun i hai hie ↦ (h ⟨i, hai, hie⟩).elim⟩
      refine ⟨p, hp, (isOrdinal_omega.mem hp).isTransitive _ hnp hmn, fun i hai j hj hje ↦ ?_⟩
      rcases ZFSet.mem_insert_iff.mp (show j ∈ insert (zfNat k) (zfNat k) from hj) with rfl | hj
      · exact ht i hai hje
      exact gap_mono hp (hs i hai j hj hje) hnp
  obtain ⟨g, hg, hgf, -, hgR⟩ := exists_sequence_of_definable hw (zfNat_mem_omega 0) hR (by
    intro k hk m hm
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨n, hn, hmn, hs⟩ := hfin m hm k
    by_cases h : Rows D
    · obtain ⟨p, hp, hnp, hdp⟩ := h _ hk n hn
      exact ⟨p, hp, (isOrdinal_omega.mem hp).isTransitive _ hnp hmn, fun _ ↦ hdp,
        fun i hai j hj hje ↦ gap_mono hp (hs i hai j hj hje) hnp⟩
    exact ⟨n, hn, hmn, fun h' ↦ (h h').elim, hs⟩)
  have hgm (k : ℕ) : ∃ n : ℕ, apply g (zfNat k) = zfNat n :=
    mem_omega_iff.mp (apply_mem_codomain hgf (zfNat_mem_omega k))
  choose f hfg using hgm
  have hstep (k : ℕ) : f k < f (k + 1) := by
    have h := (hgR _ (zfNat_mem_omega k)).1
    rw [show insert (zfNat k) (zfNat k) = zfNat.{u} (k + 1) from rfl, hfg, hfg] at h
    exact zfNat_mem_iff.mp h
  have hmono : StrictMono f := strictMono_nat_of_lt_succ hstep
  have hran {x : ZFSet.{u}} : x ∈ ran g ↔ ∃ k, x = zfNat (f k) := by
    rw [mem_ran]
    constructor
    · rintro ⟨k, hk⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgf.1 hk)).1
      exact ⟨k, (apply_eq_of_mem (isFunction_of_isFunc hgf) hk).symm.trans (hfg k)⟩
    · rintro ⟨k, rfl⟩
      exact ⟨zfNat k, hfg k ▸ pair_apply_mem (isFunction_of_isFunc hgf)
        ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega k)⟩
  have hs : ran g ⊆ ZFSet.omega := by
    intro x hx
    obtain ⟨k, rfl⟩ := hran.mp hx
    exact zfNat_mem_omega _
  refine ⟨ran g, (mem_powersetIn hw).mpr ⟨ran_mem hg, hs⟩,
    ⟨hs, fun m hm ↦ ?_⟩, fun i hai ↦ ?_, fun h n hn ↦ ?_⟩
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨_, hran.mpr ⟨m + 1, rfl⟩,
      zfNat_mem_iff.mpr ((hmono.id_le (m + 1)).trans_lt' m.lt_succ_self)⟩
  · obtain ⟨j, hj⟩ := mem_omega_iff.mp (apply_mem_codomain hei.1 hai)
    have hij : ZFSet.pair i (zfNat j) ∈ e :=
      hj ▸ pair_apply_mem (isFunction_of_isFunc hei.1) ((dom_eq_of_isFunc hei.1).symm ▸ hai)
    refine ⟨zfNat (f j), zfNat_mem_omega _, fun m hm n hn hjm hmn ↦ ?_⟩
    obtain ⟨k, rfl⟩ := hran.mp hm
    obtain ⟨l, rfl⟩ := hran.mp hn
    have hjk := hmono.lt_iff_lt.mp (zfNat_mem_iff.mp hjm)
    have hkl := hmono.lt_iff_lt.mp (zfNat_mem_iff.mp hmn)
    have ht := (hgR _ (zfNat_mem_omega k)).2.2 i hai _ (zfNat_mem_iff.mpr hjk) hij
    rw [show insert (zfNat k) (zfNat k) = zfNat.{u} (k + 1) from rfl, hfg, hfg] at ht
    rcases (show k + 1 ≤ l from hkl).eq_or_lt with rfl | hl
    · exact ht
    exact gap_mono (zfNat_mem_omega _) ht
      (zfNat_mem_iff.mpr (hmono hl))
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  have ht := (hgR _ hn).2.1 h
  rw [show insert (zfNat k) (zfNat k) = zfNat.{u} (k + 1) from rfl, hfg] at ht
  exact ⟨_, zfNat_mem_omega _, ht, hran.mpr ⟨k + 1, rfl⟩⟩

/-- Thin a hitting family relative to a prescribed list of infinite sets. -/
theorem choose_family {B : ZFSet.{u}} (hc : CHIn V) (hb : B ∈ V)
    (hi : ∀ i ∈ aleph1In V, IsInfiniteSubOmega (apply B i)) :
    ∃ X ∈ V, ZFSet.IsFunc (aleph1In V) (powersetIn V ZFSet.omega) X ∧
      (∀ i ∈ aleph1In V, IsInfiniteSubOmega (apply X i)) ∧
      (∀ i ∈ aleph1In V, ∀ j ∈ insert i i, Thin (apply X i) (apply B j)) ∧
      OmegaHittingIn V (ran X) := by
  have hw : ZFSet.omega.{u} ∈ V := omega_mem
  have hp := prod_mem hw hw
  have hsmall := hasInjectionIn_trans (powersetIn_mem hp) (powersetIn_mem hw) aleph1In_mem
    (hasInjectionIn_powersetIn_of_hasInjectionIn hp hw hasInjectionIn_omega_prod_omega) hc
  obtain ⟨D, hd, hdf, hds⟩ := hasSurjectionIn_of_hasInjectionIn (powersetIn_mem hp)
    aleph1In_mem ((mem_powersetIn hp).mpr ⟨empty_mem V, ZFSet.empty_subset _⟩) hsmall
  let P (i x : ZFSet.{u}) := IsInfiniteSubOmega x ∧ (∀ j ∈ insert i i, Thin x (apply B j)) ∧
    (Rows (apply D i) → Meets x (apply D i))
  have hP : Definable2 V P := by
    unfold P IsInfiniteSubOmega Thin Gap Rows Meets
    zfdef
  obtain ⟨X, hx, hxf, hxP⟩ := exists_selector_of_definable aleph1In_mem (powersetIn_mem hw)
    hP fun i hi' ↦ by
      have hi'' := isLimitOrdinal_aleph1In.2.2 i hi'
      exact choose_set (trans aleph1In_mem hi'') hb (apply_mem hd (trans aleph1In_mem hi'))
        (isCountableIn_of_mem_aleph1In hi'') fun j hj ↦
          hi j (isOrdinal_aleph1In.isTransitive _ hi'' hj)
  refine ⟨X, hx, hxf, fun i hi ↦ (hxP i hi).1, fun i hi ↦ (hxP i hi).2.1,
    omegaHittingIn_iff_catchesRows.mpr ?_⟩
  intro E he hr
  obtain ⟨i, hi, hie⟩ := hds (E ∩ ZFSet.prod ZFSet.omega ZFSet.omega)
    ((mem_powersetIn hp).mpr ⟨inter_mem he hp, fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩)
  have hm := (hxP i hi).2.2
  rw [apply_eq_of_mem (isFunction_of_isFunc hdf) hie] at hm
  have hrows : Rows (E ∩ ZFSet.prod ZFSet.omega ZFSet.omega) := by
    intro n hn m hm
    obtain ⟨p, hp, hmp, hnp⟩ := hr n hn m hm
    exact ⟨p, hp, (ProperPreservation.mem_tailRows.mp hmp).2.2,
      ZFSet.mem_inter.mpr ⟨hnp, ZFSet.pair_mem_prod.mpr ⟨hn, hp⟩⟩⟩
  refine ⟨apply X i, mem_ran.mpr ⟨i, pair_apply_mem (isFunction_of_isFunc hxf)
    ((dom_eq_of_isFunc hxf).symm ▸ hi)⟩, fun n hn ↦ ?_⟩
  obtain ⟨m, hm, hnm, hx⟩ := hm hrows n hn
  exact ⟨m, hm, (ZFSet.mem_inter.mp hnm).1, hx⟩

end TopologyByExample.Forcing.MillerSparse
