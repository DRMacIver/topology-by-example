/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointChains.Bound
import TopologyByExample.Forcing.TreePoset.Fusion

/-!
# Fusion inside a set of conditions

A task can be meeting a dense set, or producing a condition generic
for an earlier member of a chain. Each task can be carried out while
respecting the current row. At each move we also go farther down the
rows to ensure the survival of a promise, or to pass some prescribed row.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.PointProduct.Single

open TransitiveModel TreePoset PPointLimit
open FarRelationRows (fst fst_pair fst_mem definable_fst)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {X τ φ J ξ t A K y p q m z : ZFSet.{u}}
variable {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The tasks `R` can be performed in `A` near `t`, and commitments to a
further row of `t` suffice to keep any previous promise. -/
structure Work (V : Set ZFSet.{u}) [TransitiveModel V] (X J ξ t K A : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  mem : A ∈ V
  sub : A ⊆ K
  tasks : Definable2 V R
  nat : ZFSet.omega ⊆ K
  pair : ∀ p ∈ A, ∀ O ∈ pro p, ZFSet.pair p O ∈ K
  move : ∀ z ∈ K, ∀ p ∈ A, ∀ m ∈ ZFSet.omega, ∃ q ∈ A,
    CondLe V X q p ∧ Within V ξ (row t m) p q ∧ R z q
  keep : ∀ q ∈ A, ∀ p ∈ A, CondLe V X q p → ∀ O ∈ pro p, ∃ k ∈ ZFSet.omega,
    Keeps V X J ξ p O q (row t k)

private def Step (V : Set ZFSet.{u}) [TransitiveModel V] (X J ξ t A : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (z x y : ZFSet.{u}) : Prop :=
  ∃ p ∈ A, ∃ m ∈ ZFSet.omega, ∃ q ∈ A, ∃ k ∈ ZFSet.omega, x = ZFSet.pair p m ∧
    y = ZFSet.pair q k ∧ CondLe V X q p ∧ Within V ξ (row t m) p q ∧ R z q ∧ m ⊆ k ∧
    (z ∈ ZFSet.omega → z ⊆ k) ∧ ∀ r ∈ A, ∀ O ∈ pro r,
      z = ZFSet.pair r O → CondLe V X q r → Keeps V X J ξ r O q (row t k)

theorem definable_row (ht : t ∈ V) : Definable2 V fun a m ↦ a = row t m := by
  have h : Definable2 V fun a m ↦ (∀ j ∈ a, j ∈ ZFSet.omega ∧ ZFSet.pair m j ∈ t) ∧
      ∀ j ∈ ZFSet.omega, ZFSet.pair m j ∈ t → j ∈ a := by zfdef
  refine h.of_iff fun ρ _ ↦ ⟨fun ⟨h₁, h₂⟩ ↦ ZFSet.ext fun j ↦ ?_, fun he ↦ ?_⟩
  · rw [row, ZFSet.mem_sep]
    exact ⟨h₁ j, fun h ↦ h₂ j h.1 h.2⟩
  · change ρ 0 = _ at he
    rw [he]
    exact ⟨fun _ h ↦ ZFSet.mem_sep.mp h, fun _ h h' ↦ ZFSet.mem_sep.mpr ⟨h, h'⟩⟩

theorem row_mem_model (ht : t ∈ V) (hm : m ∈ V) : row t m ∈ V :=
  sep_mem_of_definable (by zfdef) omega_mem

private theorem definable_step (hX : X ∈ V) (hJ : J ∈ V) (hξ : ξ ∈ V)
    (ht : t ∈ V) (hA : A ∈ V) (hR : Definable2 V R) : Definable3 V (Step V X J ξ t A R) := by
  have hr := realsIn_mem (V := V)
  have hs := rlsq_mem (V := V)
  have hc := definable_condLe hX
  have hf := definable_fits hX
  have hm := definable_row ht
  unfold Step Within NearIn Keeps
  zfdef [hR, hc, hf, hm, definable_sup, definable_pro] <;>
    first | exact fun _ ↦ sup_mem | exact fun _ ↦ pro_mem | exact fun _ ↦ row_mem_model ht

variable (S : Single V X τ φ J ξ)

include S

private theorem next (ht : t ∈ sec V natPairs τ ξ) (h : Work V X J ξ t K A R)
    (hz : z ∈ K) (hp : p ∈ A) (hm : m ∈ ZFSet.omega) :
    ∃ w ∈ ZFSet.prod A ZFSet.omega, Step V X J ξ t A R z (ZFSet.pair p m) w := by
  obtain ⟨q, hq, h₁, h₂, h₃⟩ := h.move z hz p hp m hm
  obtain ⟨i, hi, hmi, hzi⟩ : ∃ i ∈ ZFSet.omega, m ⊆ i ∧ (z ∈ ZFSet.omega → z ⊆ i) := by
    by_cases hx : z ∈ ZFSet.omega
    · obtain ⟨i, hi, hmi, hzi⟩ := Fams.max_omega hm hx
      exact ⟨i, hi, ((isOrdinal_omega.mem hm).subset_iff_eq_or_mem (isOrdinal_omega.mem hi)).mpr
        hmi, fun _ ↦ ((isOrdinal_omega.mem hx).subset_iff_eq_or_mem
          (isOrdinal_omega.mem hi)).mpr hzi⟩
    · exact ⟨m, hm, fun _ h ↦ h, fun h ↦ (hx h).elim⟩
  obtain ⟨k, hk, hik, he⟩ : ∃ k ∈ ZFSet.omega, i ⊆ k ∧ ∀ r ∈ A, ∀ O ∈ pro r,
      z = ZFSet.pair r O → CondLe V X q r → Keeps V X J ξ r O q (row t k) := by
    by_cases hx : ∃ r ∈ A, ∃ O ∈ pro r, z = ZFSet.pair r O ∧ CondLe V X q r
    · obtain ⟨r, hr, O, hO, rfl, hqr⟩ := hx
      obtain ⟨j, hj, hh⟩ := h.keep q hq r hr hqr O hO
      obtain ⟨k, hk, hik, hjk⟩ := Fams.max_omega hi hj
      refine ⟨k, hk, ((isOrdinal_omega.mem hi).subset_iff_eq_or_mem (isOrdinal_omega.mem hk)).mpr
        hik, fun _ _ _ _ h _ ↦ ?_⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      exact hh.mono (S.row_mono ht hk hjk)
    · exact ⟨i, hi, fun _ h ↦ h, fun r hr O hO he hl ↦ (hx ⟨r, hr, O, hO, he, hl⟩).elim⟩
  exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hq, hk⟩, p, hp, m, hm, q, hq, k, hk, rfl, rfl, h₁, h₂, h₃,
    fun _ h ↦ hik (hmi h), fun h _ h' ↦ hik (hzi h h'), he⟩

/-- **Fusion.** Solve all the tasks in the countable set, adding only points
near a prescribed row. -/
theorem fusion (hK : K ∈ V) (hc : IsCountableIn V K) (h : Work V X J ξ t K A R)
    (hs : A ⊆ S.poset.P) (hy : y ∈ pts V X τ) (ht : Picks y ξ t)
    (htT : t ∈ sec V natPairs τ ξ) (hp : p ∈ A) (hm : m ∈ ZFSet.omega) :
    ∃ q, S.poset.Le q p ∧ Within V ξ (row t m) p q ∧
      ∀ z ∈ K, ∃ r ∈ A, S.poset.Le q r ∧ R z r := by
  obtain ⟨θ, M, hM, hKM⟩ := exists_model_list [K] (by simpa using hK)
  have hsub := hM.countable_subset (hKM K (by simp)) hc
  obtain ⟨f, hf, -, s, v, hran, hmem, hs0, hstep, hv⟩ := TreePoset.exists_run
    (prod_mem h.mem omega_mem) (ZFSet.pair_mem_prod.mpr ⟨hp, hm⟩) hK hc (h.sub hp)
    (definable_step S.fams.index_mem S.ideal.mem (trans S.fams.index_mem S.mem)
      (trans S.points_mem htT) h.mem h.tasks) fun z hz x hx ↦ by
        obtain ⟨p, hp, m, hm, rfl⟩ := ZFSet.mem_prod.mp hx
        exact S.next htT h hz hp hm
  choose Q hQ k hk he using fun n ↦ ZFSet.mem_prod.mp (hmem n)
  have hst (n) : CondLe V X (Q (n + 1)) (Q n) ∧ Within V ξ (row t (k n)) (Q n) (Q (n + 1)) ∧
      R (v n) (Q (n + 1)) ∧ k n ⊆ k (n + 1) ∧ (v n ∈ ZFSet.omega → v n ⊆ k (n + 1)) ∧
      ∀ r ∈ A, ∀ O ∈ pro r, v n = ZFSet.pair r O → CondLe V X (Q (n + 1)) r →
        Keeps V X J ξ r O (Q (n + 1)) (row t (k (n + 1))) := by
    obtain ⟨_, _, _, _, _, _, _, _, he₁, he₂, h'⟩ := hstep n
    rw [he] at he₁ he₂
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    exact h'
  have hle (n) := S.le_iff.mpr ⟨hs (hQ (n + 1)), hs (hQ n), (hst n).1⟩
  have hmono {i j : ℕ} (hij : i ≤ j) : S.poset.Le (Q j) (Q i) ∧ k i ⊆ k j := by
    induction j, hij using Nat.le_induction with
    | base => exact ⟨.refl (hs (hQ i)), fun _ h ↦ h⟩
    | succ j _ ih => exact ⟨(hle j).trans ih.1, fun _ h ↦ (hst j).2.2.2.1 (ih.2 h)⟩
  have future (i) : Future V ξ Q i (row t (k i)) := fun j hij ↦ (hst j).2.1.mono
    (S.row_mono htT (hk j) (((isOrdinal_omega.mem (hk i)).subset_iff_eq_or_mem
      (isOrdinal_omega.mem (hk j))).mp (hmono hij).2))
  have hA : ZFSet.sep (fun q ↦ ∃ x ∈ ran f, q = fst x) A ∈ V := by
    have hr := ran_mem hf
    exact sep_mem_of_definable (by zfdef [definable_fst]) h.mem
  have hr (z) : z ∈ ZFSet.sep (fun q ↦ ∃ x ∈ ran f, q = fst x) A ↔ ∃ n, z = Q n := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, x, hx, rfl⟩
      obtain ⟨n, rfl⟩ := (hran x).mp hx
      exact ⟨n, by rw [he, fst_pair]⟩
    · rintro ⟨n, rfl⟩
      exact ⟨hQ n, s n, (hran _).mpr ⟨n, rfl⟩, by rw [he, fst_pair]⟩
  obtain ⟨q, -, hl, hwithin⟩ := S.bound hM hA hr hy ht (fun n ↦ hs (hQ n))
    (fun n ↦ hsub (h.sub (hQ n))) hle (fun j hj ↦ by
      obtain ⟨n, -, hn⟩ := hv j (h.nat hj) 0
      have hh := (hst n).2.2.2.2.1
      rw [hn] at hh
      exact ⟨n + 1, (future _).mono (S.row_mono htT (hk _) (((isOrdinal_omega.mem hj
        ).subset_iff_eq_or_mem (isOrdinal_omega.mem (hk _))).mp (hh hj)))⟩)
    fun n O hO ↦ by
      obtain ⟨l, hnl, hv⟩ := hv _ (h.pair _ (hQ n) O hO) n
      have hn : n ≤ l + 1 := le_trans hnl.le l.le_succ
      exact ⟨l + 1, hn, _, hk _, (hst l).2.2.2.2.2 _ (hQ n) O hO hv
        (S.le_iff.mp (hmono hn).1).2.2, future _⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((he 0).symm.trans hs0)
  refine ⟨q, hl 0, hwithin _ (future 0), fun z hz ↦ ?_⟩
  obtain ⟨n, -, rfl⟩ := hv z hz 0
  exact ⟨_, hQ _, hl (n + 1), (hst n).2.2.1⟩

end TopologyByExample.Forcing.PointProduct.Single
