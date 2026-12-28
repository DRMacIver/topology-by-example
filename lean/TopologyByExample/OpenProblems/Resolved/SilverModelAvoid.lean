/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelRefine

/-!
# The dense requirements excluding P-points

Decide the parity of the test intervals without changing the row. Then
decide the set of positions compatible with the unshifted counts, again
without changing the row. The opposite refinement contradicts localization.
This is the two-case argument of Chodounský and Guzmán, *There are no
P-points in Silver extensions*.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.TransitiveModel
open ZFSet (pair)

open Forcing.PartitionTight Forcing.PointKept Forcing.MeasuredModel Forcing.PartitionForcing

variable {V : CTM.{u}} {κ i τ p S g : ZFSet.{u}} {hk : κ ∈ V.carrier}
  {W X : Set ℕ} {a c : ℕ → ℕ}

/-- Membership in the name for any ground real can be decided off this row. -/
def Fresh (V : CTM.{u}) {κ : ZFSet.{u}} (hk : κ ∈ V.carrier) (i τ : ZFSet.{u}) :=
  ∀ p ∈ (product hk).P, ∀ A ∈ V.carrier, A ⊆ ZFSet.omega →
    ∃ q, (product hk).Le q p ∧ (∀ d, pair i d ∈ q ↔ pair i d ∈ p) ∧
      ∃ b : Prop, ∀ G, IsGeneric (product hk) G → q ∈ G → (A ∈ val G τ ↔ b)

/-- The given slalom and thresholds cannot localize any member of this putative P-point. -/
def Avoids (V : CTM.{u}) {κ : ZFSet.{u}} (hk : κ ∈ V.carrier) (τ i S g p : ZFSet.{u}) :=
  ∀ G, ∀ hg : IsGeneric (product hk) G, p ∈ G → IsPPointIn (V.extend _ hg).carrier (val G τ) →
    ∀ Z ∈ val G τ, (∀ n k : ℕ, zfNat k ∈ Z → apply g (zfNat n) ∈ zfNat k →
      hit S (n, tally (read (real hk G i)) k)) → False

/-- Positions in test intervals for which the unshifted prediction is possible. -/
def predicted (S : ZFSet.{u}) (X : Set ℕ) (a c : ℕ → ℕ) (k : ℕ) : Prop :=
  ∀ n, c n ≤ k → k < a (n + 1) → ∃ j < n + 2, hit S (n, tally X k + j)

private theorem predicted_mem (hs : S ∈ V.carrier) (hx : Ar (reals V.carrier) (· ∈ X))
    (hb : Blocks (reals V.carrier) W g a c) :
    natSet.{u} {k | predicted S X a c k} ∈ V.carrier := by
  have h := arithClosed_reals (V := V.carrier)
  have hl := hb.left
  have hr := hb.right
  have ht := graph_tally h hx
  unfold Graph at hl hr ht
  have hh := ar_hit hs
  have aux : Ar (reals V.carrier) fun k : ℕ ↦ ∀ n b d x : ℕ, At c (n, b) →
      At a (n + 1, d) → At (tally X) (k, x) → b ≤ k → k < d →
      ∃ j < n + 2, hit S (n, x + j) := by arith h [hl, hr, ht, hh]
  exact natSet_mem (aux.of_iff fun k ↦ by simp [At, predicted])

private theorem select_band (fresh : Fresh V hk i τ) (hp : p ∈ (product hk).P)
    (hr : Row p i W X) (hw : ∀ n : ℕ, ∃ k > n, k ∈ W)
    (ha : Ar (reals V.carrier) (· ∈ W)) (hg : g ∈ omegaFunsIn V.carrier) :
    ∃ q a c, (product hk).Le q p ∧ Row q i W X ∧ Blocks (reals V.carrier) W g a c ∧
      ∀ G, ∀ hG : IsGeneric (product hk) G, q ∈ G →
        IsPPointIn (V.extend _ hG).carrier (val G τ) → natSet {k | band a c k} ∈ val G τ := by
  obtain ⟨a, c, a', c', hb, hb', K, hK⟩ := blocks hw ha hg
  have h := arithClosed_reals (V := V.carrier)
  have ho := natSet_mem (S := {k | band a c k}) (ar_band h hb.left hb.right)
  obtain ⟨q, hq, he, b, hd⟩ := fresh _ hp _ ho (natSet_subset _)
  by_cases hyes : b
  · exact ⟨q, a, c, hq, hr.congr he, hb, fun G hG hqG _ ↦ (hd G hG hqG).mpr hyes⟩
  refine ⟨q, a', c', hq, hr.congr he, hb', fun G hG hqG hu ↦ ?_⟩
  have sub : V.carrier ⊆ (V.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  rcases hu.dichotomy (sub ho) (natSet_subset _) with hy | hn
  · exact (hyes ((hd G hG hqG).mp hy)).elim
  apply hu.upward (hu.tail hn (zfNat_mem_omega K))
    (sub (natSet_mem (ar_band h hb'.left hb'.right))) (natSet_subset _)
  intro k hk
  obtain ⟨hw, hlt⟩ := ZFSet.mem_sdiff.mp hk
  obtain ⟨hkw, hnot⟩ := ZFSet.mem_sdiff.mp hw
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hkw
  exact zfNat_mem_natSet.mpr (hK k (le_of_not_gt (mt zfNat_mem_iff.mpr hlt))
    (fun h ↦ hnot (zfNat_mem_natSet.mpr h)))

/-- The conditions excluding the proposed localization are dense. -/
theorem dense_avoid (hi : i ∈ κ) (fresh : Fresh V hk i τ)
    (hs : Slim V.carrier ZFSet.omega (fun n ↦ n + 1) S) (hg : g ∈ omegaFunsIn V.carrier)
    (p) (hp : p ∈ (product hk).P) :
    ∃ q, (product hk).Le q p ∧ Avoids V hk τ i S g q := by
  obtain ⟨W, X, hr, hw, hx, hu⟩ := row hk hi ((mem_conditions hk).mp hp)
  obtain ⟨q, a, c, hq, hr, hb, hband⟩ := select_band fresh hp hr hu hw hg
  let H := {k | predicted S X a c k}
  have hh : natSet H ∈ V.carrier := predicted_mem hs.mem hx hb
  obtain ⟨s, hs', he, b, hd⟩ := fresh _ hq.mem_left _ hh (natSet_subset _)
  have hsc := (mem_conditions hk).mp hs'.mem_left
  have hrow := hr.congr he
  have bound (n k : ℕ) (hl : c n ≤ k) : apply g (zfNat n) ∈ zfNat k := by
    obtain ⟨_, hf⟩ := mem_omegaFunsIn.mp hg
    obtain ⟨m, hm⟩ := mem_omega_iff.mp (apply_mem_codomain hf (zfNat_mem_omega n))
    have h := hb.bound n
    rw [hm] at h ⊢
    exact zfNat_mem_iff.mpr ((zfNat_mem_iff.mp h).trans_le hl)
  by_cases hyes : b
  · obtain ⟨t, ht, h0, hstep⟩ := shifts hs
    have ht' (n) := And.intro (hstep n).1 (hstep n).2.1
    obtain ⟨u, hle, hfol⟩ := refine_row (hk := hk) hi hsc hrow hw hb ht ht'
    refine ⟨u, (hle.trans hs').trans hq, fun G hG huG hU Z hz hhit ↦ ?_⟩
    have hsG := hG.upward huG hle.mem_right hle
    have hH := (hd G hG hsG).mpr hyes
    have hA := hband G hG (hG.upward hsG hs'.mem_right hs') hU
    obtain ⟨k, hk, hk'⟩ := hU.inter_nonempty (hU.inter hz hA) hH
    obtain ⟨hkZ, hkA⟩ := ZFSet.mem_inter.mp hk
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hU.subset hz hkZ)
    obtain ⟨n, hl, hr⟩ := zfNat_mem_natSet.mp hkA
    obtain ⟨j, hj, hj'⟩ := (zfNat_mem_natSet.mp hk') n hl hr
    obtain ⟨l, hl', e⟩ := count hb (hfol G hG huG) h0 ht' n k hl hr.le
    have h := hhit n k hkZ (bound n k hl)
    rw [e] at h
    exact (hstep n).2.2 ⟨_, j, l, hj, hl', hj', h⟩
  have ht : Graph (reals V.carrier) (fun _ ↦ 0) := by
    have h := arithClosed_reals (V := V.carrier)
    unfold Graph At
    arith h
  have ht' (n : ℕ) : 0 ≤ (0 : ℕ) ∧ 0 ≤ 0 + modulus n := ⟨le_rfl, Nat.zero_le _⟩
  obtain ⟨u, hle, hfol⟩ := refine_row (hk := hk) hi hsc hrow hw hb ht ht'
  refine ⟨u, (hle.trans hs').trans hq, fun G hG huG hU Z hz hhit ↦ ?_⟩
  have hsG := hG.upward huG hle.mem_right hle
  apply hyes
  apply (hd G hG hsG).mp
  apply hU.upward hz (subset_genericExtension _ hG.one_mem hh) (natSet_subset _)
  intro k hk
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp (hU.subset hz hk)
  refine zfNat_mem_natSet.mpr fun n hl hr ↦ ?_
  obtain ⟨j, hj, he⟩ := count hb (hfol G hG huG) rfl ht' n k hl hr.le
  exact ⟨j, hj, he ▸ hhit n k hk (bound n k hl)⟩

end TopologyByExample.OpenProblems.Resolved.Silver
