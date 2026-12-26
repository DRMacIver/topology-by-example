/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.CichonDiagram
public import TopologyByExample.Theorems.FanGuessing.Guessing
import TopologyByExample.Theorems.LeafBundle030
import TopologyByExample.Theorems.PolishSpacesOperators

/-!
# The fan guessing principle and the ideal of meagre sets

The fan guessing principle implies `non(ℳ) = ℵ₁` and `cov(ℳ) = cov(𝒩) = ℵ₁`.

For a function `h` let the task at `k` be to guess the value `h k` and a number `n ≥ k`. The guesses
give `ℵ₁` functions such that every `h` agrees infinitely often with one of them, so
`non(ℳ) = ℵ₁`. For a set `u` of natural numbers the principle also gives sets `V n` such that `u`
belongs to the closed set of all `y` with `y ∩ n ∈ V n` for all `n`. At infinitely many `n` the set
`V n` has fewer than `n` members, up to two exponentials, so this closed set has no inner points.
Hence `ℵ₁` nowhere dense sets cover the space of all sets of natural numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set

namespace TopologyByExample

namespace CardinalCharacteristics

variable {ι : Type}

/-- **Bartoszyński.** If every function agrees infinitely often with a member of an infinite family,
then the family has at least `non(ℳ)` members. -/
theorem meagreUniformityNumber_le_of_frequently_eq (hι : ℵ₀ ≤ #ι) (s : ι → ℕ → ℕ)
    (h : ∀ f : ℕ → ℕ, ∃ a, ∃ᶠ n in atTop, f n = s a n) : meagreUniformityNumber ≤ #ι := by
  open RearrangementNumber in
  obtain ⟨F, hF, hFc⟩ := slalom_cover_to_strong_coincidence (fun n ↦ n + 1) (fun n ↦ n.succ_pos)
    (range fun a ↦ ⟨fun n ↦ {s a n}, fun n ↦ by simp⟩) fun f ↦ by
      obtain ⟨a, ha⟩ := h f
      exact ⟨_, ⟨a, rfl⟩, ha.mono fun n hn ↦ Finset.mem_singleton.mpr hn⟩
  obtain ⟨B, hB, hBm, hBg⟩ := exists_gap_unbounded_family
  have hb : RearrangementNumber.boundingNumber ≤ #ι := by
    refine (RearrangementNumber.boundingRelation.norm_le
      (s := range fun a n ↦ s a n + 1) fun f ↦ ?_).trans mk_range_le
    obtain ⟨a, ha⟩ := h f
    exact ⟨_, ⟨a, rfl⟩, ha.mono fun n hn ↦ Nat.lt_succ_of_le hn.le⟩
  calc
    meagreUniformityNumber = nonM := meagreUniformityNumberOf_real.symm
    _ ≤ nonMeagreCardinal (ℕ → Bool) := nonM_le_nonMeagreCardinal_bool
    _ ≤ #B * #F := nonMeagreCardinal_le_product_of_gap_and_coincidence ⟨hBm, hBg⟩ hFc
    _ ≤ #ι * #ι := mul_le_mul' (hB.trans hb) (hF.trans mk_range_le)
    _ = #ι := mul_eq_self hι

end CardinalCharacteristics

namespace Capturing

open CardinalCharacteristics
open SplittingCompacta (exists_forall_lt)

private theorem mk_omegaOne : #OrdinalCombinatorics.OmegaOne = ℵ₁ := by
  simp [OrdinalCombinatorics.OmegaOne, RudinDowker.Index]

/-- The task: guess a value of a function at `k`, and a number which is at least `k`. -/
private def valueTask (e : ℕ → OrdinalCombinatorics.OmegaOne) : Task where
  enum _ _ := e
  bad _ _ k r := if k ≤ r.1 then {q | Nat.pair k r.2 < q.1 ∧ Nat.pair k r.2 ∉ q.2} else {(0, ∅)}
  congr _ _ _ _ := ⟨rfl, rfl⟩

private theorem admits_iff {e : ℕ → OrdinalCombinatorics.OmegaOne}
    {d : OrdinalCombinatorics.OmegaOne} {T : OrdinalCombinatorics.OmegaOne → Guess} {k : ℕ}
    {r : ℕ × ℕ} {y : Set ℕ} :
    Admits ((valueTask e).bad d T k r) y ↔ k ≤ r.1 ∧ Nat.pair k r.2 ∈ y := by
  unfold Admits valueTask
  dsimp only
  split_ifs with h
  · simp only [mem_ofPred_eq, mem_part, not_and, h, true_and]
    exact ⟨fun h ↦ by_contra fun hy ↦ h _ (Nat.lt_succ_self _) fun _ ↦ hy, fun h n hn hy ↦ hy hn h⟩
  · simp only [h, false_and, iff_false, not_forall, not_not]
    exact ⟨0, by simp [part]⟩

/-- **What the fan guessing principle says about natural numbers.** There are `ℵ₁` guesses such that
for every function `h` and every set `u` some guess gives infinitely many values of `h`, and
contains all initial parts of `u`. -/
private theorem FanGuessing.exists_guesses (hF : FanGuessing) :
    ∃ T : OrdinalCombinatorics.OmegaOne → Guess, ∀ (h : ℕ → ℕ) (u : Set ℕ), ∃ d,
      (∃ᶠ k in atTop, k ≤ ((T d).1 k).1 ∧ h k = ((T d).1 k).2) ∧
        (∀ n, part u n ∈ (T d).2 n) ∧ Narrow (T d).2 fun k ↦ ((T d).1 k).1 := by
  classical
  have : Infinite OrdinalCombinatorics.OmegaOne := not_finite_iff_infinite.mp fun h ↦ by
    obtain ⟨b, hb⟩ := exists_forall_lt (finite_univ (α := OrdinalCombinatorics.OmegaOne)).countable
    exact (hb b (mem_univ _)).false
  let e : ℕ ↪ OrdinalCombinatorics.OmegaOne := Infinite.natEmbedding OrdinalCombinatorics.OmegaOne
  obtain ⟨c, hc⟩ := exists_forall_lt (countable_range e)
  obtain ⟨T, hT⟩ := hF (valueTask e)
  refine ⟨T, fun h u ↦ ?_⟩
  let p (y : Set ℕ) : Point := Function.extend e (fun i ↦ decide (i ∈ y)) fun _ ↦ false
  obtain ⟨d, ⟨ξ, hξ⟩, hd, hC⟩ := hT (p (range fun k ↦ Nat.pair k (h k))) (p u) fun _ ↦ c
  have hr (y : Set ℕ) : reading ((valueTask e).enum d T) d (p y) = y := by
    ext i
    rw [mem_reading]
    change e i < d ∧ Function.extend e _ _ (e i) = true ↔ _
    rw [e.injective.extend_apply, decide_eq_true_iff]
    exact and_iff_right ((hc _ ⟨i, rfl⟩).trans (hd ξ hξ))
  have he := hC.event
  have hp := hC.part_mem
  simp only [hr, admits_iff] at he hp
  refine ⟨d, (he fun k ↦ ⟨(k, h k), le_rfl, k, rfl⟩).mono fun k ⟨hk, j, hj⟩ ↦ ⟨hk, ?_⟩, hp,
    hC.narrow d le_rfl⟩
  obtain ⟨rfl, h'⟩ := Nat.pair_eq_pair.mp hj
  exact h'

variable (hF : FanGuessing)
include hF

/-- **The fan guessing principle implies `non(ℳ) = ℵ₁`.** -/
theorem FanGuessing.meagreUniformityNumber_eq : meagreUniformityNumber = ℵ₁ := by
  obtain ⟨T, hT⟩ := hF.exists_guesses
  have h1 := mk_omegaOne
  refine le_antisymm (h1 ▸ meagreUniformityNumber_le_of_frequently_eq
    (h1 ▸ aleph0_lt_aleph_one.le) (fun a k ↦ ((T a).1 k).2) fun h ↦ ?_)
    aleph_one_le_meagreUniformityNumber
  obtain ⟨d, hd, -⟩ := hT h ∅
  exact ⟨d, hd.mono fun k hk ↦ hk.2⟩

/-- **The fan guessing principle implies `cov(𝒩) = ℵ₁`.** -/
theorem FanGuessing.nullCoveringNumber_eq : nullCoveringNumber = ℵ₁ :=
  le_antisymm (nullCoveringNumber_le_meagreUniformityNumber.trans_eq hF.meagreUniformityNumber_eq)
    aleph_one_le_nullCoveringNumber

omit hF

/-- The points all of whose initial parts are given by the finite sets. -/
private def body (V : ℕ → Finset (Finset ℕ)) : Set (ℕ → Bool) :=
  {x | ∀ n, part {i | x i = true} n ∈ V n}

private theorem part_congr {x y : ℕ → Bool} {n : ℕ} (h : ∀ i < n, x i = y i) :
    part {i | x i = true} n = part {i | y i = true} n := by
  ext i
  simp only [mem_part, mem_ofPred_eq]
  exact and_congr_right fun hi ↦ by rw [h i hi]

private theorem isClosed_body (V : ℕ → Finset (Finset ℕ)) : IsClosed (body V) := by
  simp only [body, ofPred_forall]
  refine isClosed_iInter fun n ↦ ?_
  have hc : Continuous fun x : ℕ → Bool ↦ fun i : Fin n ↦ x i :=
    continuous_pi fun i ↦ continuous_apply _
  have he : {x : ℕ → Bool | part {i | x i = true} n ∈ V n} = (fun x (i : Fin n) ↦ x i) ⁻¹'
      ((fun x (i : Fin n) ↦ x i) '' {x : ℕ → Bool | part {i | x i = true} n ∈ V n}) := by
    refine (subset_preimage_image _ _).antisymm ?_
    rintro x ⟨y, hy, hxy⟩
    have := part_congr (x := y) (y := x) (n := n) fun i hi ↦ congrFun hxy ⟨i, hi⟩
    exact (congrArg (· ∈ V n) this).mp hy
  rw [he]
  exact (isClosed_discrete _).preimage hc

/-- If the finite sets are small infinitely often, then the closed set is nowhere dense. -/
private theorem isNowhereDense_body {V : ℕ → Finset (Finset ℕ)} {N : ℕ → ℕ}
    (hN : ∃ᶠ k in atTop, k ≤ N k) (hV : Narrow V N) : IsNowhereDense (body V) := by
  classical
  rw [(isClosed_body V).isNowhereDense_iff, eq_empty_iff_forall_notMem]
  intro x hx
  obtain ⟨t, u, hu, hs⟩ := isOpen_pi_iff.mp isOpen_interior x hx
  obtain ⟨n, hn⟩ : ∃ n, ∀ i ∈ t, i < n := ⟨t.sup id + 1, fun i hi ↦
    Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)⟩
  obtain ⟨k, hkN, hk, hnk⟩ := (hN.and_eventually (hV.and (eventually_ge_atTop (2 * n + 1)))).exists
  replace hk := (hk hkN).trans hkN
  -- All sets between `n` and `N k` occur.
  have hle : 2 ^ (N k - n) ≤ (V (N k)).card := by
    rw [← Nat.card_Ico, ← Finset.card_powerset]
    refine Finset.card_le_card_of_injOn
      (fun a ↦ part {i | (if i < n then x i else decide (i ∈ a)) = true} (N k)) (fun a _ ↦ ?_)
      fun a ha b hb hab ↦ ?_
    · refine interior_subset (hs fun i hi ↦ ?_) (N k)
      simpa only [ite_eq_left (hn i hi)] using (hu i hi).2
    · have ha := Finset.mem_powerset.mp ha
      have hb := Finset.mem_powerset.mp hb
      ext i
      by_cases hi : n ≤ i ∧ i < N k
      · simpa [mem_part, hi.1.not_gt, hi.2] using Finset.ext_iff.mp hab i
      · exact iff_of_false (fun h ↦ hi (Finset.mem_Ico.mp (ha h)))
          fun h ↦ hi (Finset.mem_Ico.mp (hb h))
  have h1 : N k - n < (V (N k)).card := Nat.lt_two_pow_self.trans_le hle
  have h2 : (V (N k)).card < 2 ^ (V (N k)).card := Nat.lt_two_pow_self
  have h3 : 2 * 2 ^ (V (N k)).card ≤ 2 ^ 2 ^ (V (N k)).card := by
    have h : 2 ^ (V (N k)).card < 2 ^ 2 ^ (V (N k)).card := Nat.lt_two_pow_self
    obtain ⟨j, hj⟩ : ∃ j, 2 ^ (V (N k)).card = j + 1 := ⟨_, (Nat.succ_pred_eq_of_pos
      (Nat.two_pow_pos _)).symm⟩
    rw [hj, pow_succ']
    exact Nat.mul_le_mul_left 2 Nat.lt_two_pow_self
  omega

include hF

/-- **The fan guessing principle implies `cov(ℳ) = ℵ₁`.** -/
theorem FanGuessing.meagreCoveringNumber_eq : meagreCoveringNumber = ℵ₁ := by
  obtain ⟨T, hT⟩ := hF.exists_guesses
  refine le_antisymm ?_ aleph_one_le_meagreCoveringNumber
  have : PolishSpace (ℕ → Bool) := {}
  rw [← meagreCoveringNumberOf_eq_baire (ℕ → Bool)
    PolishSpaces.piNat_not_hasIsolatedPoint]
  let 𝒵 : Set (Set (ℕ → Bool)) := {Z | IsNowhereDense Z ∧ Z ∈ range fun d ↦ body (T d).2}
  have hc : ⋃₀ 𝒵 = Set.univ := eq_univ_of_forall fun x ↦ by
    obtain ⟨d, hd, hx, hV⟩ := hT id {i | x i = true}
    exact ⟨_, ⟨isNowhereDense_body (hd.mono fun k hk ↦ hk.1) hV, d, rfl⟩, hx⟩
  have h𝒵 : 𝒵 ⊆ range fun d ↦ body (T d).2 := fun _ h ↦ h.2
  calc
    meagreCoveringNumberOf (ℕ → Bool) ≤ #𝒵 := csInf_le' ⟨𝒵, fun _ hZ ↦ hZ.1.isMeagre, hc, rfl⟩
    _ ≤ ℵ₁ := (mk_le_mk_of_subset h𝒵).trans (mk_range_le.trans_eq mk_omegaOne)

end Capturing

end TopologyByExample
