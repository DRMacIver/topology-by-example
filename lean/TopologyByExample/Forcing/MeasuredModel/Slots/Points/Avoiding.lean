/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MeasuredModel.Slots.Points.Supply
import TopologyByExample.Forcing.Arithmetic.Submodel
import TopologyByExample.Forcing.MeasuredModel.Family
import Mathlib.Data.Fintype.Card
import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset

/-!
# Avoidance of narrow slaloms from the digit points

For each value in a narrow slalom, take all its digits in the first `q+1` slots.
For each of these digits take all strings of length `k q` ending in the corresponding
block. The earlier blocks have so few possibilities that the list is still narrow.
If the digit point avoids these lists, then the slalom is eventually contained in
the record's slalom. Thus later members of the family eventually miss it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MeasuredModel.Slots

open TransitiveModel PartitionTight RandomGuess CreatureQSet PointKept Filter SuppliedRates
open MeasuredQSet (Narrow narrow_nodes narrow_succ nodes mul_C_le_patt labels_pos)
open PartitionForcing (Slim)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {ι r : ZFSet.{u}} {U : ZFSet.{u} → Set ℕ}

/-- The part of the string before the last digit has only a narrow number of possibilities. -/
theorem narrow_prefixes : Narrow fun q ↦ 2 ^ Num.prev q := by
  refine narrow_nodes.mono ?_
  filter_upwards [eventually_ge_atTop 1] with q hq
  refine (Num.two_pow_prev_le q).trans ((Nat.le_mul_of_pos_left _ hq).trans
    ((mul_C_le_patt q).trans ?_))
  rw [nodes, mul_assoc, mul_left_comm]
  exact Nat.le_mul_of_pos_right _
    (Nat.mul_pos (Finset.prod_pos fun i _ ↦ labels_pos i) (Nat.succ_pos _))

/-- Once the digit is fixed only the earlier prefix is free. -/
theorem encard_endsWithDigit (q d : ℕ) :
    {s | EndsWithDigit q s d}.encard ≤ (2 ^ Num.prev q : ℕ) := by
  let f (s : Str) (i : Fin (Num.prev q)) := decide (s[i.val]? = some true)
  have hf : Set.InjOn f {s | EndsWithDigit q s d} := by
    intro s hs t ht h
    refine List.ext_getElem (hs.1.trans ht.1.symm) fun i hi hi' ↦ ?_
    have he : s[i]? = some true ↔ t[i]? = some true := by
      rcases Nat.lt_or_ge i (Num.prev q) with hlt | hle
      · simpa [f] using Bool.eq_iff_iff.mp (congrFun h ⟨i, hlt⟩)
      have hik : i < Num.k q := hi.trans_eq hs.1
      exact (hs.2.2 i hle hik).trans (ht.2.2 i hle hik).symm
    rw [List.getElem?_eq_getElem hi, List.getElem?_eq_getElem hi', Option.some.injEq,
      Option.some.injEq] at he
    exact Bool.eq_iff_iff.mpr he
  refine (Set.encard_le_encard_of_injOn (fun _ _ ↦ Set.mem_univ _) hf).trans ?_
  rw [Set.encard_univ, ENat.card_eq_coe_fintype_card, Fintype.card_fun, Fintype.card_bool,
    Fintype.card_fin]

/-- All strings ending in a digit of a value from the given slice. -/
private def stringsFor (q : ℕ) (H : Set ℕ) : Set Str :=
  {s | ∃ v ∈ H, ∃ i ≤ q, EndsWithDigit q s (digit q v i)}

private theorem stringsFor_bound {q w : ℕ} {H : Set ℕ} (hw : H.encard ≤ w) :
    (stringsFor q H).encard ≤ (w * ((q + 1) * 2 ^ Num.prev q) : ℕ) := by
  have hs : stringsFor q H ⊆ ⋃ v ∈ H, ⋃ i ∈ {i | i < q + 1},
      {s | EndsWithDigit q s (digit q v i)} := by
    rintro _ ⟨v, hv, i, hi, hs⟩
    exact Set.mem_iUnion₂.mpr ⟨v, hv, Set.mem_iUnion₂.mpr ⟨i, Nat.lt_succ_of_le hi, hs⟩⟩
  exact (Set.encard_le_encard hs).trans (encard_biUnion_le_mul hw fun _ _ ↦
    encard_biUnion_le_mul (Set.Nat.encard_range _).le fun _ _ ↦ encard_endsWithDigit ..)

private theorem ar_stringsFor {𝒩 : Set (Set ℕ)} (ha : ArithClosed 𝒩) {H : ℕ → Set ℕ}
    (h : Ar 𝒩 fun p : ℕ × ℕ ↦ p.2 ∈ H p.1) :
    Ar 𝒩 fun p : ℕ × Str ↦ p.2 ∈ stringsFor p.1 (H p.1) := by
  obtain ⟨E, hE, he⟩ : ∃ E : ℕ × ℕ → Prop, Ar 𝒩 E ∧ ∀ q v, v ∈ H q ↔ E (q, v) :=
    ⟨_, h, fun _ _ ↦ Iff.rfl⟩
  simp only [stringsFor, Set.mem_ofPred_eq, he, EndsWithDigit, digit,
    Nat.testBit_eq_decide_div_mod_eq, decide_eq_true_iff, iff_def]
  arith ha [hE, primrec_radix, primrec_prev, Num.primrec_k', Num.primrec_pow, Primrec.nat_sub,
    Primrec.nat_div, Primrec.nat_mod]

/-- Every narrow slalom in the submodel is eventually contained in the record's slalom. -/
theorem Record.eventually_contains {G A : Set ℕ} (h : Record G A) {θ N S : ZFSet.{u}} {d : ℕ → ℕ}
    (hm : ArithModel W θ N) (hc : Covers (reals N) Num.k (digitPoint A))
    (hS : Slim W ZFSet.omega d S) (hSN : S ∈ N) (hd : Narrow d) :
    ∀ᶠ q in atTop, ∀ v, ZFSet.pair (zfNat q) (zfNat v) ∈ S → v ∈ slalom A q := by
  let H (q : ℕ) := {v | ZFSet.pair (zfNat q) (zfNat v) ∈ S}
  have hw (q : ℕ) : (H q).encard ≤ d q :=
    le_trans (Set.encard_le_encard_of_injOn (f := zfNat) (fun _ hv ↦ hv) zfNat_injective.injOn)
      (hS.bound q)
  have ha := hm.arithClosed
  have hc' := hc.avoid ha (ar_isTest_of ha (by arith ha [Num.primrec_k']))
    (ar_stringsFor (H := H) ha (ar_pair_mem hm hSN)) (hd.mul (narrow_succ.mul narrow_prefixes))
    (by rintro _ _ ⟨_, _, _, _, hs⟩; exact hs.1)
    (.of_forall fun q ↦ stringsFor_bound (hw q))
  filter_upwards [hc'] with q hq v hv
  obtain ⟨r, hr⟩ := h.reports q
  refine (h.cover q v).mpr ((covered_iff hr).mpr (mem_slit hr.1 ?_ (slot_le _ _)))
  intro i hi he
  exact hq ⟨v, hv, i, hi, he.symm ▸ endsWithDigit_seg hr⟩

/-- **Avoidance at every narrow width from the point systems alone.** -/
theorem avoiding_of_points (h : Ground V ι r U) (h1 : aleph1In W = aleph1In V)
    (hs : SuppliedR W (pointSystems V U) (rates Num.k)) (d : ℕ → ℕ) (hd : Narrow d) :
    Avoiding W d (functions V U) := by
  intro S hS
  obtain ⟨θ, hθ, hθr, hθ1, N, hN, hxN, _, ⟨δ, hδ, rfl⟩, -, -, hg⟩ :=
    hs (ZFSet.pair S primSet) (TransitiveModel.pair_mem hS.mem primSet_mem)
  obtain ⟨hSN, hpN⟩ := elemSubmodel_pair_proj_mem hθ hθr hN.2.2 hxN
  have hm : ArithModel W θ N := ⟨⟨hθ, hθr, hθ1, hN⟩, hpN⟩
  have ha := hm.arithClosed
  have hc := (goodR_iff_covers hm (ar_isTest_of ha (by arith ha [Num.primrec_k']))).mp hg
  obtain ⟨_, hr, _⟩ := h.records _ hδ
  have hc' := hr.eventually_contains hm hc hS hSN hd
  rw [h1]
  refine ⟨δ, hδ, fun l hl hδl ↦ ?_⟩
  filter_upwards [hc', h.misses_slalom hδ hl (fun hlδ ↦ ZFSet.mem_irrefl _ (hδl hlδ))]
    with q hq hmiss a ha haS
  obtain ⟨-, v, hv, rfl⟩ := mem_functions.mp ha
  exact hmiss v hv (hq v haS)

end TopologyByExample.Forcing.MeasuredModel.Slots
