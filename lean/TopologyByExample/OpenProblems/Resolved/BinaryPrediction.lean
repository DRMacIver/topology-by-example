/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PredictionSentence
public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory

/-!
# The two prediction numbers can differ

The bounding number `𝔟` is at most the prediction number: given fewer than `𝔟` predictors, a
function which dominates all of them on almost all finite sequences defines, by recursion, a
sequence none of them predicts. In the iterated Laver extension of a model of CH, `ℵ₁` predictors
suffice for binary sequences, because finite sets of binary sequences split on few levels, while
`𝔟 = ℵ₂`. So it is consistent with ZFC that the binary prediction number is smaller than the full
prediction number. The two facts about the Laver model go back to Laver's paper *On the consistency
of Borel's conjecture* (1976), and prediction and evasion were introduced by Blass (1994).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Cardinal Filter

namespace TopologyByExample.OpenProblems.Resolved.BinaryPrediction

open Forcing Forcing.SmallPrediction PorterWoodsMonkSetTheory CardinalCharacteristics

/-- The finite sequences built by applying a function to the sequence reached so far. -/
private def run (Φ : List ℕ → ℕ) : ℕ → List ℕ
  | 0 => []
  | n + 1 => run Φ n ++ [Φ (run Φ n)]

private theorem run_eq (Φ : List ℕ → ℕ) (n : ℕ) :
    (List.range n).map (fun k ↦ Φ (run Φ k)) = run Φ n := by
  induction n with
  | zero => rfl
  | succ n ih => rw [List.range_succ, List.map_append, ih]; rfl

/-- A family of predictors which predicts all sequences of natural numbers has at least `𝔟`
members. -/
private theorem boundingNumber_le {P : Set (Set ℕ × (List ℕ → ℕ))} (hi : ∀ p ∈ P, p.1.Infinite)
    (h : ∀ f : ℕ → ℕ, ∃ p ∈ P, ∀ᶠ n in atTop, n ∈ p.1 → p.2 ((List.range n).map f) = f n) :
    CardinalCharacteristics.boundingNumber ≤ #P := by
  let F : Set (ℕ → ℕ) := (fun p k ↦ p.2 (Denumerable.ofNat (List ℕ) k)) '' P
  refine (IsUnbounded.boundingNumber_le (F := F) ?_).trans mk_image_le
  rintro ⟨g, hg⟩
  let Φ (l : List ℕ) : ℕ := g (Encodable.encode l) + 1
  obtain ⟨p, hp, hpf⟩ := h fun k ↦ Φ (run Φ k)
  have hinj : Function.Injective fun n ↦ Encodable.encode (run Φ n) := fun n m he ↦ by
    have := congrArg List.length (Encodable.encode_injective he)
    rwa [← run_eq, ← run_eq, List.length_map, List.length_map, List.length_range,
      List.length_range] at this
  have hev := hinj.nat_tendsto_atTop.eventually (hg _ ⟨p, hp, rfl⟩)
  obtain ⟨n, hn, h1, h2⟩ :=
    ((Nat.frequently_atTop_iff_infinite.mpr (hi p hp)).and_eventually (hpf.and hev)).exists
  have h1 := h1 hn
  rw [run_eq] at h1
  simp only [Denumerable.ofNat_encode, h1] at h2
  exact Nat.not_succ_le_self _ h2

private theorem code_one {f : ℕ → Bool} {i : ℕ} :
    OneAt ZFSet.omega (codeNatFun fun n ↦ (f n).toNat) (zfNat.{0} i) ↔ f i = true := by
  constructor
  · rintro ⟨v, -, hv, u, -, hu⟩
    obtain ⟨n, hn, rfl⟩ := pair_mem_codeNatFun_iff.mp hv
    obtain rfl := zfNat_injective hn
    by_contra hf
    rw [Bool.not_eq_true] at hf
    rw [hf] at hu
    exact ZFSet.notMem_empty _ hu
  · intro h
    refine ⟨_, zfNat_mem_omega _, pair_mem_codeNatFun_iff.mpr ⟨i, rfl, rfl⟩, zfNat 0,
      zfNat_mem_omega 0, zfNat_mem_iff.mpr ?_⟩
    simp [h]

private theorem code_binary (f : ℕ → Bool) :
    BinaryAt ZFSet.omega (codeNatFun fun n ↦ (f n).toNat) := by
  intro i _ v _ hv u hu t _ ht
  obtain ⟨n, -, rfl⟩ := pair_mem_codeNatFun_iff.mp hv
  cases hf : f n with
  | false =>
    rw [hf] at hu
    exact ZFSet.notMem_empty _ hu
  | true =>
    rw [hf] at hu
    obtain ⟨m, hm, rfl⟩ := mem_zfNat_nat_iff.mp hu
    obtain rfl : m = 0 := by simpa using hm
    exact ZFSet.notMem_empty _ ht

/-- The predictor coded by a set of places and a set of finite sequences. -/
private noncomputable def decode (q : ZFSet.{0} × ZFSet.{0}) : Set ℕ × (List Bool → Bool) :=
  open Classical in
  ({n | zfNat n ∈ q.1}, fun l ↦ decide (∃ s ∈ q.2, ZFSet.IsFunc (zfNat l.length) ZFSet.omega s ∧
    ∀ i, ∀ h : i < l.length, ZFSet.pair (zfNat i) (zfNat (l[i]).toNat) ∈ s))

open Classical in
private theorem decode_predicts {D P : ZFSet.{0}} {f : ℕ → Bool}
    (h : PredictsAt ZFSet.omega D P (codeNatFun fun n ↦ (f n).toNat)) {n : ℕ}
    (hn : n ∈ (decode (D, P)).1) : (decode (D, P)).2 ((List.range n).map f) = f n := by
  rw [Bool.eq_iff_iff, ← code_one, h _ hn]
  unfold decode
  rw [decide_eq_true_iff]
  refine exists_congr fun s ↦ and_congr_right fun _ ↦ ?_
  simp only [List.length_map, List.length_range, List.getElem_map, List.getElem_range]
  refine and_congr_right fun hs ↦ ?_
  constructor
  · intro hp z hz
    obtain ⟨i, hi, v, -, rfl⟩ := ZFSet.mem_prod.mp (hs.1 hz)
    obtain ⟨i, hin, rfl⟩ := mem_zfNat_nat_iff.mp hi
    obtain rfl := (isFunction_of_isFunc hs).2 _ _ _ hz (hp i hin)
    exact pair_mem_codeNatFun_iff.mpr ⟨i, rfl, rfl⟩
  · intro hp i hi
    obtain ⟨v, hv, -⟩ := hs.2 _ (zfNat_mem_iff.mpr hi)
    obtain ⟨j, hj, rfl⟩ := pair_mem_codeNatFun_iff.mp (hp hv)
    obtain rfl := zfNat_injective hj
    exact hv

/-- The internal statement provides `ℵ₁` predictors for all binary sequences. -/
private theorem exists_predictors (h : FewPredictorsIn (univ : Set ZFSet.{0})) :
    ∃ P : Set (Set ℕ × (List Bool → Bool)), #P ≤ ℵ₁ ∧ (∀ p ∈ P, p.1.Infinite) ∧
      ∀ f : ℕ → Bool, ∃ p ∈ P, ∀ᶠ n in atTop, n ∈ p.1 → p.2 ((List.range n).map f) = f n := by
  obtain ⟨A, -, B, -, hA, hB, hD, hp⟩ := h
  rw [hasInjectionIn_univ_iff, card_aleph1In_univ] at hA hB
  have hs {X : ZFSet.{0}} (hX : ZFSet.card X ≤ ℵ₁) : #(X : Set ZFSet.{0}) ≤ ℵ₁ := by
    have h2 : #(X : Set ZFSet.{0}) = Cardinal.lift.{1, 0} (ZFSet.card X) :=
      ZFSet.cardinalMk_coe_sort
    rw [h2]
    simpa using Cardinal.lift_le.{1}.mpr hX
  refine ⟨decode '' ((A : Set ZFSet.{0}) ×ˢ (B : Set ZFSet.{0})), ?_, ?_, fun f ↦ ?_⟩
  · have h1 := mk_image_le_lift (f := decode) (s := (A : Set ZFSet.{0}) ×ˢ (B : Set ZFSet.{0}))
    rw [mk_setProd] at h1
    have h2 := h1.trans (lift_le.mpr (mul_le_mul' (hs hA) (hs hB)))
    rw [aleph_mul_aleph, max_self] at h2
    simpa using h2
  · rintro _ ⟨q, hq, rfl⟩
    refine infinite_of_forall_exists_gt fun k ↦ ?_
    obtain ⟨hs, hu⟩ := hD q.1 hq.1
    obtain ⟨n, hn, hk⟩ := hu _ (zfNat_mem_omega k)
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hs hn)
    exact ⟨n, hn, zfNat_mem_iff.mp hk⟩
  · obtain ⟨D, hDA, P, hPB, h⟩ := hp _ (codeNatFun_mem_omegaFunsIn fun n ↦ (f n).toNat)
      (code_binary f)
    exact ⟨_, ⟨(D, P), ⟨hDA, hPB⟩, rfl⟩, Eventually.of_forall fun n ↦ decode_predicts h⟩

/-- If there are few predictors of binary sequences and `𝔟 ≠ ℵ₁`, then the binary prediction number
is smaller than the full prediction number. -/
theorem op4045 (H : FewBinaryPredictors) : ¬ BinaryPredictionNumberEqualsPredictionNumber := by
  obtain ⟨P, hP, hi, hf⟩ := exists_predictors H.1
  have hb : ℵ₁ < CardinalCharacteristics.boundingNumber := lt_of_le_of_ne
    aleph_one_le_boundingNumber fun h ↦ H.2 (boundingNumberEqAleph1In_univ_iff.mpr h.symm)
  intro he
  unfold BinaryPredictionNumberEqualsPredictionNumber at he
  simp only at he
  have h1 := he.symm.le.trans (le_trans (csInf_le' (by exact ⟨P, rfl, hi, hf⟩)) hP)
  refine (hb.trans_le (le_csInf ?_ ?_)).not_ge h1
  · exact ⟨_, range fun f : ℕ → ℕ ↦ (univ, fun l ↦ f l.length), rfl,
      by rintro _ ⟨f, rfl⟩; exact infinite_univ,
      fun f ↦ ⟨_, ⟨f, rfl⟩, Eventually.of_forall fun n _ ↦ by simp⟩⟩
  · rintro _ ⟨Q, rfl, hQ, hg⟩
    exact boundingNumber_le hQ hg

end TopologyByExample.OpenProblems.Resolved.BinaryPrediction
