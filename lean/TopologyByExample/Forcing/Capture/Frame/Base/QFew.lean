/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.QArrange
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
import Mathlib.Algebra.Order.Ring.Nat
import Mathlib.Algebra.BigOperators.Group.Finset.Lemmas

/-!
# Bounding the answers on the samples

At column `n`, a piece from a later level contributes at most one answer
by homogeneity. All labels from a single earlier level still contribute
at most the product of the alphabet sizes up to `n`. The number of
pieces to consider is at most the cutoff.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

open Trace CreatureQSet CreatureQSet.Params PartitionForcing
open Filter (atTop)

namespace Coding

variable {M V : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel V]
  {S X B Y a δ z q i j l d e O : ZFSet.{u}} {D : Params M}
  {R : ZFSet.{u} → Prop}

variable {H : ZFSet.{u}}
variable {b : ℕ → ℕ} {s t u₀ E : ZFSet.{u}}
  {Γ : ZFSet.{u} → ZFSet.{u} → Prop} {v : ZFSet.{u} → Prop}
variable {r : ZFSet.{u}}

/-- The answers at one input and column from a piece. -/
def values (E u : ZFSet.{u}) (j n : ℕ) (O : ZFSet.{u}) : Set ZFSet.{u} :=
  {x | ∃ d ∈ nums O, x ∈ ZFSet.omega ∧ entry E u (letter j d) (zfNat n) x}

/-- A homogeneous piece contributes few answers at any single column. -/
theorem values_bound (hm : Matrix S B b E) (hu : u₀ ∈ S) {j k : ℕ}
    (hg : D.BigAt j k (nums O)) (hs : Stable E u₀ j (nums O)) (n : ℕ) :
    (values E u₀ j n O).encard ≤ D.W n := by
  have hpos : 0 < ∏ i ∈ Finset.range (n + 1), D.N i :=
    Finset.prod_pos fun i _ ↦ D.N_pos i
  rcases lt_or_ge n j with h | h
  · refine le_trans ?_ (Nat.cast_le.mpr (show 1 ≤ D.W n from hpos.trans_le (D.prod_le_W n)))
    rw [Nat.cast_one]
    refine Set.encard_le_one_iff.mpr ?_
    rintro x y ⟨d, hd, hx, he⟩ ⟨d', hd', hy, he'⟩
    exact hm.unique _ hu _ (letter_mem _ _) _ (zfNat_mem_omega _) x hx y hy
      (hs d hd d' hd' n h x hx he) he'
  · have hN := Nat.le_of_dvd hpos (Finset.dvd_prod_of_mem D.N
      (Finset.mem_range.mpr (Nat.lt_succ_of_le h)))
    have hk : (nums O).encard ≤ D.N j := by
      refine (Set.encard_le_encard (t := (↑(Finset.range (D.N j)) : Set ℕ))
        (fun d hd ↦ Finset.mem_range.mpr (D.sys.lt hg d hd))).trans ?_
      rw [Set.encard_coe_eq_coe_finsetCard, Finset.card_range]
    have hh (d : ℕ) (_hd : d ∈ nums O) :
        {x | x ∈ ZFSet.omega ∧ entry E u₀ (letter j d) (zfNat n) x}.encard ≤ (1 : ℕ∞) :=
      Set.encard_le_one_iff.mpr fun x y hx hy ↦ hm.unique _ hu _ (letter_mem _ _)
        _ (zfNat_mem_omega _) x hx.1 y hy.1 hx.2 hy.2
    refine (collect_bound (m := 1) (R := fun d x ↦ x ∈ ZFSet.omega ∧
      entry E u₀ (letter j d) (zfNat n) x) hk (by simpa only [Nat.cast_one] using hh)).trans ?_
    rw [Nat.mul_one]
    exact Nat.cast_le.mpr (hN.trans (D.prod_le_W _))

/-- All answers from the prescription numbered `i`. -/
def atIndex (V : Set ZFSet.{u}) [TransitiveModel V] (D : Params M)
    (Y e H δ r E z q u : ZFSet.{u}) (n : ℕ) (i x : ZFSet.{u}) : Prop :=
  ∃ a ∈ finSubsetsIn V δ, row r a i ∧ ∃ j O,
    Chosen V D Y e H a z q (ZFSet.pair (zfNat j) O) ∧ x ∈ values E u j n O

/-- A number selects at most one piece. -/
theorem atIndex_bound (h : Domain S) (hm : Matrix S B b E)
    (hi : IsInjection (pool V) ZFSet.omega e) (hf : IsInjection (finSubsetsIn V δ) ZFSet.omega r)
    (ha : Arranged S Γ E v H) (hz : z ∈ S) (hu : u₀ ∈ (unpack z).2) (D : Params M)
    (Y q : ZFSet.{u}) (n : ℕ) (i : ZFSet.{u}) :
    {x | atIndex V D Y e H δ r E z q u₀ n i x}.encard ≤ D.W n := by
  rcases {x | atIndex V D Y e H δ r E z q u₀ n i x}.eq_empty_or_nonempty with he | he
  · rw [he]; simp
  obtain ⟨x, a, hA, hr, j, O, hw, -⟩ := he
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hw.1.1
  have hg := (piece_iff.mp hw.piece.2.2).2.2.1
  refine (Set.encard_le_encard ?_).trans (values_bound hm (h.trans (h.projections hz).2 hu)
    hg ((hw.realizes h ha hz).2 _ hu) n)
  rintro y ⟨a', hA', hr', j', O', hw', hy⟩
  obtain rfl := hf.2 a hA a' hA' i (ZFSet.pair_mem_prod.mp (hf.1.1 hr)).2 hr hr'
  obtain ⟨hj, rfl⟩ := ZFSet.pair_inj.mp (hw.unique hw' hi)
  obtain rfl := zfNat_injective hj
  exact hy

/-- Counting all the pieces up to the cutoff gives a bound eventually below
every admissible budget. -/
theorem sample_few (h : Domain S) (hm : Matrix S B b E)
    (hi : IsInjection (pool V) ZFSet.omega e) (hf : IsInjection (finSubsetsIn V δ) ZFSet.omega r)
    (ha : Arranged S Γ E v H) (hz : z ∈ S) (D : Params M) (Y : ZFSet.{u})
    {c : ℕ → ℕ} (hc : Budget M c) :
    ∀ᶠ n in atTop, ∀ q ∈ ZFSet.omega, q ⊆ zfNat n → ∀ u ∈ (unpack z).2,
      (outputs E (sample V D Y e H δ r) z q u (zfNat n)).encard ≤ c n := by
  filter_upwards [D.W_le hc.wide] with n hn
  intro q _ hq u hu
  have hk : {i | i ∈ zfNat.{u} (n+1)}.encard ≤ ((n+1 : ℕ) : ℕ∞) := (size_zfNat (n+1)).le
  have hh := collect_bound hk (fun i _ ↦ atIndex_bound h hm hi hf ha hz hu D Y q n i)
  refine (Set.encard_le_encard ?_).trans (hh.trans (Nat.cast_le.mpr hn))
  rintro x ⟨hx, l, -, ⟨j, hj, O, -, ⟨a, hA, ⟨i, hq', hr⟩, hw⟩,
    d, hd, -, hd', -, rfl⟩, he⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨d, rfl⟩ := mem_omega_iff.mp hd'
  exact ⟨i, ZFSet.mem_insert_iff.mpr (.inr (hq hq')), a, hA, hr, j, O, hw, d, hd, hx, he⟩

/-- Adjoining the common list requirement preserves positivity for Q-set coding. -/
theorem adds_lists (hmv : M ⊆ V) (F : Frame V S X B) (hs : Stored V S B)
    (hl : Localizes M V S B) (hv : D.Valid V Num.s') (hy : Y ∈ V) :
    AddsLists M V S B (Large D Y) := by
  intro c hc b hb E hm Γ hΓ v hv' hd
  obtain ⟨H, hH, ha⟩ := arrange F hs hm hΓ.test hv'
  obtain ⟨e, he, hi⟩ := pool_countable (V := V)
  obtain ⟨δ, hδ⟩ := exists_closed hmv F hs hl hv hy he hi hH
  have hδ' : δ ∈ aleph1In V := hv.aleph1.symm ▸ hδ.count
  have hmδ := trans aleph1In_mem hδ'
  obtain ⟨r, hr, hf⟩ := isCountableIn_finSubsetsIn hmδ (isCountableIn_of_mem_aleph1In hδ')
  have hp := positive hmv F hs hl hv hy
  have ht : Samples M S B (Large D Y) Γ E v (sample V D Y e H δ r) := by
    refine ⟨sample_test hmv F hs D hy he hi hH hδ' hr hf,
      fun _ hz _ hq _ _ ↦ sample_meets F.alg.toDomain ha hz hq, ?_,
      fun _ hw _ hz ↦ sample_few F.alg.toDomain hm hi hf ha hz D Y hw⟩
    intro t s ht hs R hh
    refine sample_tail hδ (F.alg.pair (ht.mem F.alg.toDomain) (hs.mem F.alg.toDomain))
      hmδ hf (fun a hA ↦ ?_) hh
    exact arranged_choice F.alg.toDomain hp hb hm hΓ hd hi ha ht hs
      ⟨hA.1, fun _ hx ↦ isOrdinal_aleph1In.isTransitive _ hδ.count (hA.2 hx)⟩
  exact ht.lists hmv F hl hc hb hm

end Coding

end TopologyByExample.Forcing.Capture
