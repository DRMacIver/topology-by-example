/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Theorems.DispersionPoint
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.TietzeExtension
import TopologyByExample.Theorems.ConnectedCuts.Conj5IntersectionDispersionPair

/-!
# A Polish example from the 2-adic odometer

The odometer fan is a Gδ subspace of Euclidean three-space. It stays
connected after every finite deletion and has no dispersion point. It
carries a countably infinite family of pairwise disjoint dispersion sets
with closed discrete union. Each set still disperses after losing any
compact subset. Every pairwise disjoint family of countable dispersion
sets in this space is countable.

Use the Cantor set as the space of binary sequences, with the least
significant bit first. A continuous closed map pinches pairs in the
clopen transversal seed along the two involutions given by bitwise
complement and 2-adic negation. Their composition is addition of one.
The finite-prefix dynamics force continuous binary colourings to be
constant. Deleting selected pinch points makes it possible to separate
the remaining labels.

There are two disjoint countable sets, each of which protects
connectedness against countable deletions missing it. The complements
of these sets are nontrivial Polish subspaces, each still connected
after every countable deletion from their intersection. The Polish
intersection obstruction therefore rules out biconnectedness. The
example shows why the other conditions above alone cannot rule out
a candidate in Lipham's question.

This file was written by Gemini (Google's AI model) via Antigravity and Codex
(OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section
noncomputable section

open Set Metric Topology TopologicalSpace Filter
open TopologyByExample.Conj5ThinSeed
open TopologyByExample.Conj5CantorCenters
open TopologyByExample.ClopenTransversalSeed

namespace TopologyByExample.Conj5ApexOdometerCounterexample

/-! ## Explicit 2-adic odometer involutions and barrier maps on `ℕ → Bool` -/

/-- Bitwise complement on `ℕ → Bool`, corresponding to `x ↦ -1 - x` in `ℤ₂`. -/
def invFlip (x : ℕ → Bool) : ℕ → Bool := fun i ↦ !(x i)

/-- Two's-complement negation on `ℕ → Bool`, corresponding to `x ↦ -x` in `ℤ₂`:
keeps all leading `false` bits and the first `true` bit, and flips every bit strictly after. -/
def invNeg (x : ℕ → Bool) : ℕ → Bool :=
  fun i ↦ if ∃ j < i, x j = true then !(x i) else x i

/-- The 2-adic odometer `x ↦ x + 1` on `ℕ → Bool`, given by `invNeg ∘ invFlip`. -/
def odomSucc (x : ℕ → Bool) : ℕ → Bool := invNeg (invFlip x)

private theorem invFlip_invFlip (x : ℕ → Bool) : invFlip (invFlip x) = x := by
  ext i; simp [invFlip]

private theorem continuous_invFlip : Continuous invFlip :=
  continuous_pi fun i ↦ (continuous_of_discreteTopology).comp (continuous_apply i)

private theorem invNeg_exists_lt_iff (x : ℕ → Bool) :
    ∀ i, (∃ j < i, invNeg x j = true) ↔ (∃ j < i, x j = true) := by
  intro i
  induction i with
  | zero => simp
  | succ k ih =>
    constructor
    · rintro ⟨j, hjk, hj⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hjk with hlt | rfl
      · obtain ⟨r, hrk, hr⟩ := ih.mp ⟨j, hlt, hj⟩
        exact ⟨r, Nat.lt_succ_of_lt hrk, hr⟩
      · by_cases hex : ∃ r < j, x r = true
        · obtain ⟨r, hrj, hr⟩ := hex
          exact ⟨r, Nat.lt_succ_of_lt hrj, hr⟩
        · simp only [invNeg, hex, ↓reduceIte] at hj
          exact ⟨j, Nat.lt_succ_self j, hj⟩
    · rintro ⟨j, hjk, hj⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hjk with hlt | rfl
      · obtain ⟨r, hrk, hr⟩ := ih.mpr ⟨j, hlt, hj⟩
        exact ⟨r, Nat.lt_succ_of_lt hrk, hr⟩
      · by_cases hex : ∃ r < j, x r = true
        · obtain ⟨r, hrj, hr⟩ := ih.mpr hex
          exact ⟨r, Nat.lt_succ_of_lt hrj, hr⟩
        · refine ⟨j, Nat.lt_succ_self j, ?_⟩
          simp [invNeg, hex, hj]

private theorem invNeg_invNeg (x : ℕ → Bool) : invNeg (invNeg x) = x := by
  ext i
  by_cases h : ∃ j < i, x j = true
  · have h' : ∃ j < i, invNeg x j = true := (invNeg_exists_lt_iff x i).mpr h
    have h1 : invNeg (invNeg x) i = !(invNeg x i) := by
      change (if ∃ j < i, invNeg x j = true then !(invNeg x i) else invNeg x i) = _
      simp only [h', ↓reduceIte]
    have h2 : invNeg x i = !(x i) := by
      change (if ∃ j < i, x j = true then !(x i) else x i) = _
      simp only [h, ↓reduceIte]
    rw [h1, h2, Bool.not_not]
  · have h' : ¬∃ j < i, invNeg x j = true := fun hm ↦ h ((invNeg_exists_lt_iff x i).mp hm)
    have h1 : invNeg (invNeg x) i = invNeg x i := by
      change (if ∃ j < i, invNeg x j = true then !(invNeg x i) else invNeg x i) = _
      simp only [h', ↓reduceIte]
    have h2 : invNeg x i = x i := by
      change (if ∃ j < i, x j = true then !(x i) else x i) = _
      simp only [h, ↓reduceIte]
    rw [h1, h2]

private theorem continuous_invNeg : Continuous invNeg := by
  refine continuous_pi fun i ↦ ?_
  rw [continuous_iff_continuousAt]
  intro x
  let U : Set (ℕ → Bool) := {y | ∀ j ≤ i, y j = x j}
  have hUo : IsOpen U := by
    have hEq : U = ⋂ j : Fin (i + 1), (fun y : ℕ → Bool ↦ y j.val) ⁻¹' {x j.val} := by
      ext y
      simp only [U, Set.mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
      exact ⟨fun h j ↦ h j.val (Nat.le_of_lt_succ j.isLt),
        fun h j hj ↦ h ⟨j, Nat.lt_succ_of_le hj⟩⟩
    rw [hEq]
    exact isOpen_iInter_of_finite fun j ↦
      (isOpen_discrete _).preimage (continuous_apply j.val)
  have hxU : x ∈ U := fun _ _ ↦ rfl
  refine ContinuousAt.congr (f := fun _ ↦ invNeg x i) continuousAt_const ?_
  filter_upwards [hUo.mem_nhds hxU] with y hy
  simp only [invNeg]
  have heq : (∃ j < i, y j = true) ↔ (∃ j < i, x j = true) := by
    constructor <;>
      (rintro ⟨j, hji, hj⟩; exact ⟨j, hji, by rw [hy j (Nat.le_of_lt hji)] at *; exact hj⟩)
  simp only [heq, hy i le_rfl]

private theorem odomSucc_apply (x : ℕ → Bool) (i : ℕ) :
    odomSucc x i = if ∀ j < i, x j = true then !(x i) else x i := by
  change (if ∃ j < i, !(x j) = true then !(!(x i)) else !(x i)) =
    if ∀ j < i, x j = true then !(x i) else x i
  split_ifs with h1 h2 h2
  · obtain ⟨j, hji, hj⟩ := h1; rw [h2 j hji] at hj; simp at hj
  · exact Bool.not_not (x i)
  · rfl
  · exfalso; apply h2; intro j hji
    cases hxj : x j
    · exact (h1 ⟨j, hji, by simp [hxj]⟩).elim
    · rfl

/-- Binary expansion of `n : ℕ` inside `ℕ → Bool`. -/
def ofNatBits (n : ℕ) : ℕ → Bool := fun i ↦ n.testBit i

/-- Bitwise complement of `ofNatBits n`, representing `-1 - n` in `ℤ₂`. -/
def ofNegBits (n : ℕ) : ℕ → Bool := invFlip (ofNatBits n)

private theorem testBit_eq_false_of_lt {m k : ℕ} (h : m < 2 ^ k) : m.testBit k = false := by
  rw [Nat.testBit, Nat.shiftRight_eq_div_pow, Nat.div_eq_of_lt h]; rfl

private theorem testBit_add_mul_two_pow {m k N i : ℕ} (hi : i < k) :
    (m + 2 ^ k * N).testBit i = m.testBit i := by
  rw [Nat.testBit, Nat.testBit, Nat.shiftRight_eq_div_pow, Nat.shiftRight_eq_div_pow]
  have hpow : 2 ^ k = 2 ^ i * 2 ^ (k - i) := by rw [← pow_add, Nat.add_sub_of_le (le_of_lt hi)]
  have hshift : (m + 2 ^ k * N) / 2 ^ i = m / 2 ^ i + 2 ^ (k - i) * N := by
    rw [hpow, mul_assoc, Nat.add_mul_div_left _ _ (by positivity)]
  rw [hshift]
  have heven : 2 ∣ 2 ^ (k - i) * N :=
    dvd_mul_of_dvd_left (dvd_pow_self 2 (Nat.sub_ne_zero_of_lt hi)) N
  obtain ⟨t, ht⟩ := heven
  rw [ht]
  have hmod : (m / 2 ^ i + 2 * t) % 2 = (m / 2 ^ i) % 2 := by omega
  rw [Nat.one_and_eq_mod_two, Nat.one_and_eq_mod_two, hmod]

private theorem testBit_add_two_pow_self {m r : ℕ} (hm : m < 2 ^ r) :
    (m + 2 ^ r).testBit r = true := by
  rw [Nat.testBit, Nat.shiftRight_eq_div_pow,
    Nat.add_div_right _ (by positivity : 0 < 2 ^ r), Nat.div_eq_of_lt hm]
  rfl

private theorem ofNatBits_succ (n : ℕ) : ofNatBits (n + 1) = odomSucc (ofNatBits n) := by
  ext i
  rw [odomSucc_apply]
  change (n + 1).testBit i = if ∀ j < i, n.testBit j = true then !(n.testBit i) else n.testBit i
  induction i generalizing n with
  | zero =>
    simp only [Nat.testBit_zero]
    have hmod : (n + 1) % 2 = 1 - n % 2 := by omega
    by_cases h1 : n % 2 = 1
    · simp [hmod, h1]
    · have h0' : n % 2 = 0 := by omega
      simp [hmod, h0']
  | succ k ih =>
    have hbit : ∀ m : ℕ, (m.testBit (k + 1)) = (m / 2).testBit k := fun m ↦ by
      rw [Nat.testBit_succ]
    rw [hbit (n + 1), hbit n]
    by_cases h0 : n % 2 = 1
    · have hdiv : (n + 1) / 2 = n / 2 + 1 := by omega
      rw [hdiv, ih (n / 2)]
      have hiff : (∀ j < k, (n / 2).testBit j = true) ↔ (∀ j < k + 1, n.testBit j = true) := by
        constructor
        · intro h j hj
          cases j with
          | zero => simp [Nat.testBit_zero, h0]
          | succ r => rw [Nat.testBit_succ]; exact h r (Nat.lt_of_succ_lt_succ hj)
        · intro h r hr
          rw [← Nat.testBit_succ]; exact h (r + 1) (Nat.succ_lt_succ hr)
      by_cases h1 : ∀ j < k, (n / 2).testBit j = true
      · rw [ite_eq_left h1, ite_eq_left (hiff.mp h1)]
      · rw [ite_eq_right h1, ite_eq_right (fun h ↦ h1 (hiff.mpr h))]
    · have hdiv : (n + 1) / 2 = n / 2 := by omega
      have h0f : n.testBit 0 = false := by simp [Nat.testBit_zero]; omega
      have hnot : ¬∀ j < k + 1, n.testBit j = true := fun h ↦ by
        have := h 0 (Nat.zero_lt_succ k); rw [h0f] at this; exact Bool.false_ne_true this
      rw [hdiv, ite_eq_right hnot]

private theorem ofNatBits_ne_ofNegBits (m n : ℕ) : ofNatBits m ≠ ofNegBits n := by
  intro h
  let k := max m n + 1
  have hm : ofNatBits m k = false := testBit_eq_false_of_lt
    (lt_of_le_of_lt (le_max_left m n) (Nat.lt_pow_self (by norm_num : 1 < 2) |>.trans_le'
      (Nat.le_of_lt (Nat.lt_succ_self _))))
  have hn : ofNatBits n k = false := testBit_eq_false_of_lt
    (lt_of_le_of_lt (le_max_right m n) (Nat.lt_pow_self (by norm_num : 1 < 2) |>.trans_le'
      (Nat.le_of_lt (Nat.lt_succ_self _))))
  have heq := congrFun h k
  simp only [ofNegBits, invFlip, hm, hn] at heq
  exact Bool.false_ne_true heq

private theorem ofNatBits_eq_of_prefix (x : ℕ → Bool) (k N : ℕ) :
    ∃ n ≥ N, ∀ i < k, ofNatBits n i = x i := by
  have hex : ∀ r : ℕ, ∃ m < 2 ^ r, ∀ i < r, m.testBit i = x i := by
    intro r
    induction r with
    | zero => exact ⟨0, by norm_num, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩
    | succ r ih =>
      obtain ⟨m, hm, hbits⟩ := ih
      let m' := m + if x r then 2 ^ r else 0
      refine ⟨m', ?_, fun i hi ↦ ?_⟩
      · cases hxr : x r <;> simp [m', hxr, pow_succ] <;> omega
      · rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | hEq
        · cases hxr : x r
          · simp [m', hxr, hbits i hlt]
          · have heq : m' = m + 2 ^ r * 1 := by simp [m', hxr]
            rw [heq, testBit_add_mul_two_pow hlt]
            exact hbits i hlt
        · subst hEq
          cases hxr : x i
          · have heq : m' = m := by simp [m', hxr]
            rw [heq]
            exact testBit_eq_false_of_lt hm
          · have heq : m' = m + 2 ^ i := by simp [m', hxr]
            rw [heq]
            exact testBit_add_two_pow_self hm
  obtain ⟨m, _, hbits⟩ := hex k
  let n := m + 2 ^ k * N
  have hge : n ≥ N := by
    have h1 : 1 ≤ 2 ^ k := Nat.one_le_two_pow
    have h2 : N ≤ 2 ^ k * N := Nat.le_mul_of_pos_left N (by omega)
    omega
  refine ⟨n, hge, fun i hi ↦ ?_⟩
  simp only [ofNatBits, n]
  rw [testBit_add_mul_two_pow hi]
  exact hbits i hi

private theorem dense_ofNatBits_ge (N : ℕ) :
    Dense {x : ℕ → Bool | ∃ n ≥ N, x = ofNatBits n} := by
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨x, hxU⟩ := hUne
  rw [isOpen_pi_iff] at hUo
  obtain ⟨I, u, hu, hIU⟩ := hUo x hxU
  let k : ℕ := I.sup id + 1
  obtain ⟨n, hnN, hbits⟩ := ofNatBits_eq_of_prefix x k N
  refine ⟨ofNatBits n, hIU fun i hi ↦ ?_, ⟨n, hnN, rfl⟩⟩
  have hik : i < k := Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)
  rw [hbits i hik]
  exact (hu i hi).2

/-- Shift right by `k` bits. -/
def tailBits (k : ℕ) (x : ℕ → Bool) : ℕ → Bool := fun j ↦ x (j + k)

/-- Add `2^k` in `ℤ₂` (leaves bits `< k` unchanged and applies `odomSucc` to the `k`-tail). -/
def addTwoPow (k : ℕ) (x : ℕ → Bool) : ℕ → Bool :=
  fun i ↦ if i < k then x i else odomSucc (tailBits k x) (i - k)

/-- Continuous canonical representative for `invFlip` orbits (`{z, invFlip z}`). -/
def canonFlip (z : ℕ → Bool) : ℕ → Bool := if z 0 then invFlip z else z

private theorem continuous_canonFlip : Continuous canonFlip := by
  refine Continuous.if ?_ continuous_invFlip continuous_id
  intro z hz
  have hcl : IsClopen {w : ℕ → Bool | w 0 = true} :=
    (isClopen_discrete ({true} : Set Bool)).preimage (continuous_apply 0)
  rw [hcl.frontier_eq] at hz
  exact hz.elim

private theorem canonFlip_invFlip (z : ℕ → Bool) : canonFlip (invFlip z) = canonFlip z := by
  cases h : z 0
  · simp [canonFlip, invFlip, h, invFlip_invFlip]
  · simp [canonFlip, invFlip, h]

private theorem finite_preimage_canonFlip (w : ℕ → Bool) : (canonFlip ⁻¹' {w}).Finite := by
  refine ((finite_singleton w).insert (invFlip w)).subset fun z hz ↦ ?_
  change canonFlip z = w at hz
  cases h : z 0
  · simp only [canonFlip, h, Bool.false_eq_true, ↓reduceIte] at hz; exact Or.inr hz
  · simp only [canonFlip, h, ↓reduceIte] at hz; left; rw [← hz, invFlip_invFlip]

/-- Continuous canonical representative for `invNeg` orbits (`{z, invNeg z}`).
Maps `0` to `0`, and on `z ≠ 0` with first `true` index `m`, chooses the unique element of
`{z, invNeg z}` whose bit at `m + 1` is `false`. -/
def canonNeg (z : ℕ → Bool) : ℕ → Bool :=
  fun i ↦
    if h : ∃ j < i, z j = true then
      let m := Nat.find h
      if z (m + 1) then invNeg z i else z i
    else z i

private theorem canonNeg_eq_self_or_invNeg (z : ℕ → Bool) :
    canonNeg z = z ∨ canonNeg z = invNeg z := by
  classical
  by_cases h : ∃ j, z j = true
  · let m := Nat.find h
    have hm_true : z m = true := Nat.find_spec h
    have hm_min : ∀ j < m, z j = false := fun j hj ↦ by
      cases hzj : z j
      · rfl
      · exact (Nat.find_min h hj hzj).elim
    by_cases hm1 : z (m + 1) = true
    · right
      ext i
      simp only [canonNeg]
      by_cases hi : ∃ j < i, z j = true
      · have hfind : Nat.find hi = m := by
          apply le_antisymm
          · exact Nat.find_le ⟨by
              obtain ⟨j, hji, hzj⟩ := hi
              exact lt_of_le_of_lt (Nat.find_min' h hzj) hji, hm_true⟩
          · exact Nat.find_min' h (Nat.find_spec hi).2
        simp [hi, hfind, hm1]
      · simp [hi, invNeg]
    · left
      ext i
      simp only [canonNeg]
      by_cases hi : ∃ j < i, z j = true
      · have hfind : Nat.find hi = m := by
          apply le_antisymm
          · exact Nat.find_le ⟨by
              obtain ⟨j, hji, hzj⟩ := hi
              exact lt_of_le_of_lt (Nat.find_min' h hzj) hji, hm_true⟩
          · exact Nat.find_min' h (Nat.find_spec hi).2
        simp [hi, hfind, hm1]
      · simp [hi]
  · left
    ext i
    have hnot : ¬∃ j < i, z j = true := fun ⟨j, _, hj⟩ ↦ h ⟨j, hj⟩
    simp [canonNeg, hnot]

private theorem canonNeg_invNeg (z : ℕ → Bool) : canonNeg (invNeg z) = canonNeg z := by
  ext i
  unfold canonNeg
  by_cases hi : ∃ j < i, z j = true
  · have hi' : ∃ j < i, invNeg z j = true := (invNeg_exists_lt_iff z i).mpr hi
    have hfind : Nat.find hi' = Nat.find hi := by
      apply le_antisymm
      · refine Nat.find_le ⟨(Nat.find_spec hi).1, ?_⟩
        have hnone : ¬∃ r < Nat.find hi, z r = true := fun ⟨r, hr, hzr⟩ ↦
          Nat.find_min hi hr ⟨lt_trans hr (Nat.find_spec hi).1, hzr⟩
        change (if ∃ r < Nat.find hi, z r = true then !(z (Nat.find hi))
          else z (Nat.find hi)) = true
        simp only [hnone, ↓reduceIte, (Nat.find_spec hi).2]
      · refine Nat.find_le ⟨(Nat.find_spec hi').1, ?_⟩
        have hnone : ¬∃ r < Nat.find hi', invNeg z r = true := fun ⟨r, hr, hzr⟩ ↦
          Nat.find_min hi' hr ⟨lt_trans hr (Nat.find_spec hi').1, hzr⟩
        have hnonez : ¬∃ r < Nat.find hi', z r = true :=
          fun h ↦ hnone ((invNeg_exists_lt_iff z _).mpr h)
        have hsp := (Nat.find_spec hi').2
        change (if ∃ r < Nat.find hi', z r = true then !(z (Nat.find hi'))
          else z (Nat.find hi')) = true at hsp
        simpa only [hnonez, ↓reduceIte] using hsp
    have hlt_find : ∃ r < Nat.find hi + 1, z r = true :=
      ⟨Nat.find hi, Nat.lt_succ_self _, (Nat.find_spec hi).2⟩
    have hflip : invNeg z (Nat.find hi + 1) = !(z (Nat.find hi + 1)) := by
      change (if ∃ r < Nat.find hi + 1, z r = true then _ else _) = _
      simp only [hlt_find, ↓reduceIte]
    simp only [hi', hi, ↓reduceDIte, hfind, hflip]
    cases hz : z (Nat.find hi + 1)
    · simp only [Bool.not_false, ↓reduceIte, Bool.false_eq_true, invNeg_invNeg]
    · simp only [Bool.not_true, Bool.false_eq_true, ↓reduceIte]
  · have hi' : ¬∃ j < i, invNeg z j = true := fun h ↦ hi ((invNeg_exists_lt_iff z i).mp h)
    simp only [hi', hi, ↓reduceDIte]
    change (if ∃ j < i, z j = true then !(z i) else z i) = z i
    simp only [hi, ↓reduceIte]

private theorem continuous_canonNeg : Continuous canonNeg := by
  refine continuous_pi fun i ↦ ?_
  rw [continuous_iff_continuousAt]
  intro z
  let U : Set (ℕ → Bool) := {w | ∀ j ≤ i, w j = z j}
  have hUo : IsOpen U := by
    have hEq : U = ⋂ j : Fin (i + 1), (fun w : ℕ → Bool ↦ w j.val) ⁻¹' {z j.val} := by
      ext w
      simp only [U, Set.mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
      exact ⟨fun h j ↦ h j.val (Nat.le_of_lt_succ j.isLt),
        fun h j hj ↦ h ⟨j, Nat.lt_succ_of_le hj⟩⟩
    rw [hEq]
    exact isOpen_iInter_of_finite fun j ↦
      (isOpen_discrete _).preimage (continuous_apply j.val)
  refine ContinuousAt.congr (f := fun _ ↦ canonNeg z i) continuousAt_const ?_
  filter_upwards [hUo.mem_nhds (fun _ _ ↦ rfl)] with w hw
  simp only [canonNeg]
  have hiff : (∃ j < i, w j = true) ↔ (∃ j < i, z j = true) := by
    constructor <;>
      (rintro ⟨j, hji, hj⟩; exact ⟨j, hji, by rw [hw j (Nat.le_of_lt hji)] at *; exact hj⟩)
  by_cases hz : ∃ j < i, z j = true
  · have hwz : ∃ j < i, w j = true := hiff.mpr hz
    have hfind : Nat.find hwz = Nat.find hz := by
      apply le_antisymm
      · exact Nat.find_le ⟨(Nat.find_spec hz).1, by
          rw [hw _ (Nat.le_of_lt (Nat.find_spec hz).1)]; exact (Nat.find_spec hz).2⟩
      · exact Nat.find_le ⟨(Nat.find_spec hwz).1, by
          rw [← hw _ (Nat.le_of_lt (Nat.find_spec hwz).1)]; exact (Nat.find_spec hwz).2⟩
    have hm_le : Nat.find hz + 1 ≤ i := Nat.succ_le_of_lt (Nat.find_spec hz).1
    have hneg : invNeg w i = invNeg z i := by
      simp only [invNeg, hwz, hz, ↓reduceIte, hw i le_rfl]
    simp [hz, hwz, hfind, hw _ hm_le, hw i le_rfl, hneg]
  · have hwz : ¬∃ j < i, w j = true := fun h ↦ hz (hiff.mp h)
    simp [hz, hwz, hw i le_rfl]

private theorem finite_preimage_canonNeg (w : ℕ → Bool) : (canonNeg ⁻¹' {w}).Finite := by
  refine ((finite_singleton w).insert (invNeg w)).subset fun z hz ↦ ?_
  change canonNeg z = w at hz
  rcases canonNeg_eq_self_or_invNeg z with h1 | h2
  · right; exact h1.symm.trans hz
  · left; rw [← hz, h2, invNeg_invNeg]

/-- Barrier coordinate `q_k(x) := tail (k + 1) (x + 2^k)` for the `k`-th valuation slice `D k`. -/
def barrierTail (k : ℕ) (x : ℕ → Bool) : ℕ → Bool :=
  tailBits (k + 1) (addTwoPow k x)

/-- Barrier invariant `ψ_k := canonNeg ∘ barrierTail k : (ℕ → Bool) → (ℕ → Bool)`. -/
def barrierMap (k : ℕ) (x : ℕ → Bool) : ℕ → Bool :=
  canonNeg (barrierTail k x)

private theorem barrierTail_apply (k : ℕ) (x : ℕ → Bool) (j : ℕ) :
    barrierTail k x j =
      if ∀ r ≤ j, x (r + k) = true then !(x (j + k + 1)) else x (j + k + 1) := by
  simp only [barrierTail, tailBits, addTwoPow]
  have hge : ¬(j + (k + 1) < k) := by omega
  simp only [hge, ↓reduceIte]
  have hsub : j + (k + 1) - k = j + 1 := by omega
  rw [hsub, odomSucc_apply]
  have hiff : (∀ r < j + 1, tailBits k x r = true) ↔ (∀ r ≤ j, x (r + k) = true) := by
    simp only [tailBits, Nat.lt_succ_iff]
  have hval : tailBits k x (j + 1) = x (j + k + 1) := by
    change x (j + 1 + k) = x (j + k + 1)
    congr 1; omega
  rw [hval]
  by_cases h1 : ∀ r ≤ j, x (r + k) = true
  · rw [ite_eq_left (hiff.mpr h1), ite_eq_left h1]
  · rw [ite_eq_right (fun h ↦ h1 (hiff.mp h)), ite_eq_right h1]

private theorem barrierTail_invFlip (k : ℕ) (x : ℕ → Bool) :
    barrierTail k (invFlip x) = invNeg (barrierTail k x) := by
  ext j
  rw [barrierTail_apply, invNeg, barrierTail_apply]
  have hiff_pos : (∃ r < j, barrierTail k x r = true) ↔
      (∃ r ≤ j, x (r + k) = true) ∧ ¬(∀ r ≤ j, x (r + k) = true) := by
    constructor
    · rintro ⟨r, hrj, hr⟩
      rw [barrierTail_apply] at hr
      split_ifs at hr with hall
      · have hxf : x (r + k + 1) = false := by cases h : x (r + k + 1) <;> simp_all
        refine ⟨⟨0, Nat.zero_le j, hall 0 (Nat.zero_le r)⟩, fun hA ↦ ?_⟩
        have := hA (r + 1) (Nat.succ_le_of_lt hrj)
        have heq : r + 1 + k = r + k + 1 := by omega
        rw [heq, hxf] at this; exact Bool.false_ne_true this
      · push Not at hall
        obtain ⟨s, hsr, hxs⟩ := hall
        refine ⟨⟨r + 1, Nat.succ_le_of_lt hrj, by
          have heq : r + 1 + k = r + k + 1 := by omega
          rwa [heq]⟩, fun hA ↦ ?_⟩
        exact hxs (hA s (le_trans hsr (Nat.le_of_lt hrj)))
    · rintro ⟨⟨r₁, hr₁j, hxr₁⟩, hnotA⟩
      push Not at hnotA
      obtain ⟨r₂, hr₂j, hxr₂⟩ := hnotA
      have htrans : ∃ s < j, ((∀ t ≤ s, x (t + k) = true) ∧ x (s + k + 1) = false) ∨
          ((¬∀ t ≤ s, x (t + k) = true) ∧ x (s + k + 1) = true) := by
        by_cases h0 : x (0 + k) = true
        · have hex_f : ∃ r ≤ j, x (r + k) = false :=
            ⟨r₂, hr₂j, by cases h : x (r₂ + k) <;> simp_all⟩
          let m := Nat.find hex_f
          have hm_spec := Nat.find_spec hex_f
          have hm_pos : 0 < m := Nat.pos_of_ne_zero fun h0m ↦ by
            have hm2 : x (m + k) = false := hm_spec.2
            rw [h0m, h0] at hm2
            exact Bool.false_ne_true hm2.symm
          refine ⟨m - 1, by omega, Or.inl ⟨fun t ht ↦ ?_, ?_⟩⟩
          · by_contra hnt
            have hf : x (t + k) = false := by cases h : x (t + k) <;> simp_all
            exact Nat.find_min hex_f (by omega) ⟨by omega, hf⟩
          · have heq : m - 1 + k + 1 = m + k := by omega
            rw [heq]; exact hm_spec.2
        · have hr₁_pos : 0 < r₁ := Nat.pos_of_ne_zero fun h0r ↦ by
            rw [h0r] at hxr₁; exact h0 hxr₁
          refine ⟨r₁ - 1, by omega, Or.inr ⟨fun hall ↦ h0 (hall 0 (Nat.zero_le _)), ?_⟩⟩
          have heq : r₁ - 1 + k + 1 = r₁ + k := by omega
          rw [heq]; exact hxr₁
      obtain ⟨s, hsj, ⟨hA, hf⟩ | ⟨hnot, ht⟩⟩ := htrans
      · refine ⟨s, hsj, ?_⟩
        rw [barrierTail_apply, ite_eq_left hA, hf]
        rfl
      · refine ⟨s, hsj, ?_⟩
        rw [barrierTail_apply, ite_eq_right hnot]
        exact ht
  by_cases h1 : ∀ r ≤ j, invFlip x (r + k) = true
  · rw [ite_eq_left h1]
    have hxf : ∀ r ≤ j, x (r + k) = false := fun r hr ↦ by
      have := h1 r hr; simp only [invFlip] at this; cases hx : x (r + k) <;> simp_all
    have hnot_ex : ¬∃ r ≤ j, x (r + k) = true := fun ⟨r, hr, ht⟩ ↦ by
      rw [hxf r hr] at ht; exact Bool.false_ne_true ht
    have hnot_bt : ¬∃ r < j, barrierTail k x r = true := fun h ↦ hnot_ex (hiff_pos.mp h).1
    have hnot_all : ¬∀ r ≤ j, x (r + k) = true := fun h ↦
      hnot_ex ⟨0, Nat.zero_le j, h 0 (Nat.zero_le j)⟩
    rw [ite_eq_right hnot_bt, ite_eq_right hnot_all]
    simp [invFlip]
  · rw [ite_eq_right h1]
    have hex_t : ∃ r ≤ j, x (r + k) = true := by
      by_contra hnone; push Not at hnone
      apply h1; intro r hr
      have hrf : x (r + k) = false := by cases hx : x (r + k) <;> simp_all
      simp [invFlip, hrf]
    by_cases h3 : ∀ r ≤ j, x (r + k) = true
    · have hnot_bt : ¬∃ r < j, barrierTail k x r = true := fun h ↦ (hiff_pos.mp h).2 h3
      rw [ite_eq_right hnot_bt, ite_eq_left h3]
      simp [invFlip]
    · have hbt : ∃ r < j, barrierTail k x r = true := hiff_pos.mpr ⟨hex_t, h3⟩
      rw [ite_eq_left hbt, ite_eq_right h3]
      simp [invFlip]

private theorem barrierTail_invNeg_of_not_val (k : ℕ) (x : ℕ → Bool)
    (hnot : ¬((∀ i < k, x i = false) ∧ x k = true)) :
    barrierTail k (invNeg x) = invNeg (barrierTail k x) := by
  by_cases hlow : ∃ i < k, x i = true
  · -- Some bit `< k` is `true`, so `invNeg x` flips every bit `≥ k`, agreeing with `invFlip x`.
    have hEq : barrierTail k (invNeg x) = barrierTail k (invFlip x) := by
      ext j
      rw [barrierTail_apply, barrierTail_apply]
      have hge : ∀ r : ℕ, invNeg x (r + k) = invFlip x (r + k) := fun r ↦ by
        obtain ⟨i, hik, hi⟩ := hlow
        simp [invNeg, invFlip, show ∃ m < r + k, x m = true from ⟨i, by omega, hi⟩]
      have hge1 : invNeg x (j + k + 1) = invFlip x (j + k + 1) := by
        have heq : j + k + 1 = (j + 1) + k := by omega
        rw [heq, hge (j + 1)]
      simp only [hge, hge1]
    rw [hEq, barrierTail_invFlip]
  · -- All bits `< k` are `false`, so by `hnot` we have `x k = false`.
    have hlow_f : ∀ i < k, x i = false := fun i hi ↦ by
      cases hx : x i
      · rfl
      · exact (hlow ⟨i, hi, hx⟩).elim
    have hxk_f : x k = false := by
      cases hx : x k
      · rfl
      · exact (hnot ⟨hlow_f, hx⟩).elim
    -- Since `x k = false`, both `barrierTail` evaluations reduce to shifting by `k + 1`:
    have hbt_x : ∀ j, barrierTail k x j = x (j + k + 1) := fun j ↦ by
      rw [barrierTail_apply]
      have h0 : ¬∀ r ≤ j, x (r + k) = true := fun h ↦ by
        have := h 0 (Nat.zero_le j); simp [hxk_f] at this
      simp only [h0, ↓reduceIte]
    have hneg_k : invNeg x k = false := by
      simp [invNeg, hlow, hxk_f]
    have hbt_neg : ∀ j, barrierTail k (invNeg x) j = invNeg x (j + k + 1) := fun j ↦ by
      rw [barrierTail_apply]
      have h0 : ¬∀ r ≤ j, invNeg x (r + k) = true := fun h ↦ by
        have := h 0 (Nat.zero_le j); simp [hneg_k] at this
      simp only [h0, ↓reduceIte]
    ext j
    rw [hbt_neg, invNeg, invNeg, hbt_x]
    have hiff : (∃ r < j + k + 1, x r = true) ↔ (∃ r < j, barrierTail k x r = true) := by
      constructor
      · rintro ⟨r, hr, hxr⟩
        have hrgt : k < r := by
          by_contra hle
          rcases Nat.lt_or_eq_of_le (Nat.le_of_not_lt hle) with hlt | rfl
          · rw [hlow_f r hlt] at hxr; exact Bool.false_ne_true hxr
          · rw [hxk_f] at hxr; exact Bool.false_ne_true hxr
        refine ⟨r - (k + 1), by omega, ?_⟩
        rw [hbt_x]
        have heq : r - (k + 1) + k + 1 = r := by omega
        rwa [heq]
      · rintro ⟨r, hrj, hxr⟩
        rw [hbt_x] at hxr
        exact ⟨r + k + 1, by omega, hxr⟩
    simp only [hiff]

private theorem continuous_barrierMap (k : ℕ) : Continuous (barrierMap k) := by
  refine continuous_canonNeg.comp (continuous_pi fun j ↦ ?_)
  rw [continuous_iff_continuousAt]
  intro x
  let U : Set (ℕ → Bool) := {y | ∀ i ≤ j + k + 1, y i = x i}
  have hUo : IsOpen U := by
    have hEq : U = ⋂ i : Fin (j + k + 2), (fun y : ℕ → Bool ↦ y i.val) ⁻¹' {x i.val} := by
      ext y
      simp only [U, Set.mem_ofPred_eq, mem_iInter, mem_preimage, mem_singleton_iff]
      exact ⟨fun h i ↦ h i.val (Nat.le_of_lt_succ i.isLt),
        fun h i hi ↦ h ⟨i, Nat.lt_succ_of_le hi⟩⟩
    rw [hEq]
    exact isOpen_iInter_of_finite fun i ↦
      (isOpen_discrete _).preimage (continuous_apply i.val)
  refine ContinuousAt.congr (f := fun _ ↦ barrierTail k x j) continuousAt_const ?_
  filter_upwards [hUo.mem_nhds (fun _ _ ↦ rfl)] with y hy
  rw [barrierTail_apply, barrierTail_apply]
  have hiff : (∀ r ≤ j, y (r + k) = true) ↔ (∀ r ≤ j, x (r + k) = true) := by
    constructor
    · intro h r hr; rw [← hy (r + k) (by omega)]; exact h r hr
    · intro h r hr; rw [hy (r + k) (by omega)]; exact h r hr
  simp only [hiff, hy (j + k + 1) le_rfl]

private theorem barrierMap_invFlip (k : ℕ) (x : ℕ → Bool) :
    barrierMap k (invFlip x) = barrierMap k x := by
  simp only [barrierMap, barrierTail_invFlip, canonNeg_invNeg]

private theorem barrierMap_invNeg_of_not_val (k : ℕ) (x : ℕ → Bool)
    (hnot : ¬((∀ i < k, x i = false) ∧ x k = true)) :
    barrierMap k (invNeg x) = barrierMap k x := by
  simp only [barrierMap, barrierTail_invNeg_of_not_val k x hnot, canonNeg_invNeg]

private theorem finite_preimage_barrierMap (k : ℕ) (w : ℕ → Bool) :
    (barrierMap k ⁻¹' {w}).Finite := by
  have h1 : (canonNeg ⁻¹' {w}).Finite := finite_preimage_canonNeg w
  -- Each `z ∈ canonNeg ⁻¹' {w}` has at most `2^(k+1)` preimages under `barrierTail k`:
  have h2 : ∀ z : ℕ → Bool, (barrierTail k ⁻¹' {z}).Finite := fun z ↦ by
    let proj : (barrierTail k ⁻¹' {z} : Set (ℕ → Bool)) → (Fin (k + 1) → Bool) :=
      fun x i ↦ x.val i.val
    have hinj : Function.Injective proj := by
      intro x y hxy
      apply Subtype.ext
      have hprefix : ∀ i ≤ k, x.val i = y.val i := fun i hi ↦
        congrFun hxy ⟨i, Nat.lt_succ_of_le hi⟩
      have hbt : barrierTail k x.val = barrierTail k y.val :=
        (show barrierTail k x.val = z from x.property).trans
          (show barrierTail k y.val = z from y.property).symm
      ext i
      by_cases hi : i ≤ k
      · exact hprefix i hi
      · -- Strong induction on `i - (k + 1)`:
        obtain ⟨j, rfl⟩ : ∃ j, i = j + k + 1 := ⟨i - (k + 1), by omega⟩
        induction j using Nat.strong_induction_on with
        | ind j ih =>
          have hrel : ∀ r ≤ j, x.val (r + k) = y.val (r + k) := fun r hr ↦ by
            cases r with
            | zero => simpa using hprefix k le_rfl
            | succ r' =>
              have heq : r' + 1 + k = r' + k + 1 := by omega
              rw [heq]; exact ih r' (by omega) (by omega)
          have hEqj := congrFun hbt j
          rw [barrierTail_apply, barrierTail_apply] at hEqj
          have hiff : (∀ r ≤ j, x.val (r + k) = true) ↔ (∀ r ≤ j, y.val (r + k) = true) := by
            constructor
            · intro h r hr; rw [← hrel r hr]; exact h r hr
            · intro h r hr; rw [hrel r hr]; exact h r hr
          simp only [hiff] at hEqj
          split_ifs at hEqj
          · exact Bool.not_inj hEqj
          · exact hEqj
    exact Set.finite_coe_iff.mp (Finite.of_injective proj hinj)
  have hEq : barrierMap k ⁻¹' {w} = ⋃ z ∈ (canonNeg ⁻¹' {w}), barrierTail k ⁻¹' {z} := by
    ext x; simp [barrierMap]
  rw [hEq]
  exact h1.biUnion fun z _ ↦ h2 z

/-! ## Finite-pair quotients of `ℕ → Bool` are totally separated -/

/-- Equivalence relation on `ℕ → Bool` generated by a finite set of pairs `L`. -/
def finitePairSetoid (L : Finset ((ℕ → Bool) × (ℕ → Bool))) : Setoid (ℕ → Bool) where
  r := Relation.EqvGen fun a b ↦ (a, b) ∈ L
  iseqv := Relation.EqvGen.equivalence _

private theorem finitePairSetoid_eq_or_mem (L : Finset ((ℕ → Bool) × (ℕ → Bool)))
    {x y : ℕ → Bool} (h : (finitePairSetoid L).r x y) :
    x = y ∨ ((∃ p ∈ L, p.1 = x ∨ p.2 = x) ∧ (∃ p ∈ L, p.1 = y ∨ p.2 = y)) := by
  induction h with
  | rel a b hab => exact Or.inr ⟨⟨(a, b), hab, Or.inl rfl⟩, ⟨(a, b), hab, Or.inr rfl⟩⟩
  | refl => exact Or.inl rfl
  | symm _ _ _ ih =>
    rcases ih with rfl | ⟨h1, h2⟩
    · exact Or.inl rfl
    · exact Or.inr ⟨h2, h1⟩
  | trans _ _ _ _ _ ih1 ih2 =>
    rcases ih1 with rfl | ⟨h1, _⟩
    · exact ih2
    · rcases ih2 with rfl | ⟨_, h2⟩
      · exact Or.inr ⟨h1, by assumption⟩
      · exact Or.inr ⟨h1, h2⟩

private theorem finite_preimage_finitePairQuot (L : Finset ((ℕ → Bool) × (ℕ → Bool)))
    (q : Quotient (finitePairSetoid L)) :
    (Quotient.mk (finitePairSetoid L) ⁻¹' {q}).Finite := by
  classical
  refine Quotient.inductionOn q fun x ↦ ?_
  let W : Finset (ℕ → Bool) := insert x (L.image Prod.fst ∪ L.image Prod.snd)
  refine W.finite_toSet.subset fun z hz ↦ ?_
  change Quotient.mk (finitePairSetoid L) z = Quotient.mk (finitePairSetoid L) x at hz
  rcases finitePairSetoid_eq_or_mem L (Quotient.exact hz) with rfl | ⟨⟨p, hpL, hp1 | hp2⟩, _⟩
  · exact Finset.mem_coe.mpr (Finset.mem_insert_self _ _)
  · exact Finset.mem_coe.mpr (Finset.mem_insert_of_mem
      (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨p, hpL, hp1⟩)))
  · exact Finset.mem_coe.mpr (Finset.mem_insert_of_mem
      (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨p, hpL, hp2⟩)))

private theorem exists_isClopen_sep_finite_cantor {A B : Set (ℕ → Bool)}
    (hA : A.Finite) (hB : B.Finite) (hAB : Disjoint A B) :
    ∃ U : Set (ℕ → Bool), IsClopen U ∧ A ⊆ U ∧ Disjoint U B := by
  classical
  have hpt : ∀ a ∈ A, ∃ U : Set (ℕ → Bool), IsClopen U ∧ a ∈ U ∧ Disjoint U B := by
    intro a ha
    have hpair : ∀ b ∈ B, ∃ U : Set (ℕ → Bool), IsClopen U ∧ a ∈ U ∧ b ∉ U := fun b hb ↦ by
      have hne : a ≠ b := fun h ↦ Set.disjoint_left.mp hAB ha (h ▸ hb)
      have hdiff : ∃ i, a i ≠ b i := by
        by_contra hall; push Not at hall; exact hne (funext hall)
      obtain ⟨i, hi⟩ := hdiff
      refine ⟨(fun x : ℕ → Bool ↦ x i) ⁻¹' {a i},
        (isClopen_discrete _).preimage (continuous_apply i), rfl, fun h ↦ hi h.symm⟩
    choose U hUcl haU hbU using hpair
    refine ⟨⋂ (b : B), U b.val b.property, ?_,
      Set.mem_iInter.mpr fun b ↦ haU b.val b.property,
      disjoint_left.mpr fun z hzU hzB ↦ hbU z hzB (Set.mem_iInter.mp hzU ⟨z, hzB⟩)⟩
    have : Finite B := hB.to_subtype
    exact isClopen_iInter_of_finite fun b ↦ hUcl b.val b.property
  choose U hUcl haU hUB using hpt
  refine ⟨⋃ (a : A), U a.val a.property, ?_,
    fun a ha ↦ Set.mem_iUnion.mpr ⟨⟨a, ha⟩, haU a ha⟩,
    disjoint_left.mpr fun z hzU hzB ↦ by
      obtain ⟨a, hza⟩ := Set.mem_iUnion.mp hzU
      exact Set.disjoint_left.mp (hUB a.val a.property) hza hzB⟩
  have : Finite A := hA.to_subtype
  exact isClopen_iUnion_of_finite fun a ↦ hUcl a.val a.property

private theorem totallyDisconnectedSpace_finitePairQuot
    (L : Finset ((ℕ → Bool) × (ℕ → Bool))) :
    TotallyDisconnectedSpace (Quotient (finitePairSetoid L)) := by
  classical
  let S := finitePairSetoid L
  have hTS : TotallySeparatedSpace (Quotient S) := by
    rw [totallySeparatedSpace_iff_exists_isClopen]
    intro q₁ q₂ hne
    let C₁ : Set (ℕ → Bool) := Quotient.mk S ⁻¹' {q₁}
    let C₂ : Set (ℕ → Bool) := Quotient.mk S ⁻¹' {q₂}
    let W : Set (ℕ → Bool) := (L.image Prod.fst ∪ L.image Prod.snd : Finset (ℕ → Bool))
    have hC₁ : C₁.Finite := finite_preimage_finitePairQuot L q₁
    have hB : ((W \ C₁) ∪ C₂).Finite :=
      ((Finset.finite_toSet _).subset sdiff_subset).union (finite_preimage_finitePairQuot L q₂)
    have hdisj : Disjoint C₁ ((W \ C₁) ∪ C₂) := disjoint_union_right.mpr
      ⟨disjoint_left.mpr fun _ h1 h2 ↦ h2.2 h1,
        disjoint_left.mpr fun z h1 h2 ↦ hne (h1.symm.trans h2)⟩
    obtain ⟨U, hUcl, hC₁U, hUB⟩ := exists_isClopen_sep_finite_cantor hC₁ hB hdisj
    have hmemW : ∀ {a : ℕ → Bool}, (∃ p ∈ L, p.1 = a ∨ p.2 = a) → a ∈ W := by
      rintro a ⟨p, hpL, hp1 | hp2⟩
      · exact Finset.mem_coe.mpr (Finset.mem_union_left _ (Finset.mem_image.mpr ⟨p, hpL, hp1⟩))
      · exact Finset.mem_coe.mpr (Finset.mem_union_right _ (Finset.mem_image.mpr ⟨p, hpL, hp2⟩))
    have hsat : ∀ a b, S.r a b → (a ∈ U ↔ b ∈ U) := fun a b hab ↦ by
      rcases finitePairSetoid_eq_or_mem L hab with rfl | ⟨ha, hb⟩
      · rfl
      · have haW : a ∈ W := hmemW ha
        have hbW : b ∈ W := hmemW hb
        constructor
        · intro haU
          have haC₁ : a ∈ C₁ := by
            by_contra hnot
            exact Set.disjoint_left.mp hUB haU (Or.inl ⟨haW, hnot⟩)
          have hbC₁ : b ∈ C₁ := by
            change Quotient.mk S b = q₁
            exact (Quotient.sound hab).symm.trans haC₁
          exact hC₁U hbC₁
        · intro hbU
          have hbC₁ : b ∈ C₁ := by
            by_contra hnot
            exact Set.disjoint_left.mp hUB hbU (Or.inl ⟨hbW, hnot⟩)
          have haC₁ : a ∈ C₁ := by
            change Quotient.mk S a = q₁
            exact (Quotient.sound hab).trans hbC₁
          exact hC₁U haC₁
    let V : Set (Quotient S) := Quotient.mk S '' U
    have hpreV : Quotient.mk S ⁻¹' V = U := by
      ext z
      constructor
      · rintro ⟨w, hwU, hwEq⟩
        exact (hsat w z (Quotient.exact hwEq)).mp hwU
      · intro hzU; exact ⟨z, hzU, rfl⟩
    have hVcl : IsClopen V := by
      refine ⟨?_, ?_⟩
      · rw [isClosed_coinduced]; exact hpreV.symm ▸ hUcl.isClosed
      · rw [isOpen_coinduced]; exact hpreV.symm ▸ hUcl.isOpen
    refine ⟨V, hVcl, ?_, ?_⟩
    · obtain ⟨x, rfl⟩ := Quotient.exists_rep q₁
      exact ⟨x, hC₁U rfl, rfl⟩
    · intro hq₂
      obtain ⟨u, huU, huEq⟩ := hq₂
      exact Set.disjoint_left.mp hUB huU (Or.inr huEq)
  exact hTS.totallyDisconnectedSpace

/-! ## Explicit glue pairs in `ClopenTransversalSeed` and the pinch map `Φ` -/

/-- Homeomorphism between the horizontal Cantor set `Horizontal` and `ℕ → Bool`. -/
def horizToBits : Horizontal ≃ₜ (ℕ → Bool) := cantorSetHomeomorphNatToBool

/-- Horizontal endpoints `(u m, v m)` of the `m`-th glue pair:
even `m = 2 * n` glues `ofNatBits n` to `ofNegBits n` (`invFlip`);
odd `m = 2 * n + 1` glues `ofNegBits n` to `ofNatBits (n + 1)` (`invNeg`). -/
def gluePairHoriz (m : ℕ) : Horizontal × Horizontal :=
  if m % 2 = 0 then
    (horizToBits.symm (ofNatBits (m / 2)), horizToBits.symm (ofNegBits (m / 2)))
  else
    (horizToBits.symm (ofNegBits (m / 2)), horizToBits.symm (ofNatBits (m / 2 + 1)))

private theorem gluePairHoriz_ne (m : ℕ) : (gluePairHoriz m).1 ≠ (gluePairHoriz m).2 := by
  simp only [gluePairHoriz]
  split_ifs
  · intro h
    exact ofNatBits_ne_ofNegBits _ _ (horizToBits.symm.injective h)
  · intro h
    exact ofNatBits_ne_ofNegBits _ _ (horizToBits.symm.injective h).symm

/-- Uniform bound on `|cantorTilt c| + ∑' j, actualWeight j`, at least `1`. -/
theorem exists_heightBound :
    ∃ B : ℝ, 1 ≤ B ∧ ∀ c : Horizontal, |cantorTilt c| + ∑' j, actualWeight j ≤ B := by
  have : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
  obtain ⟨M, hM⟩ := isCompact_univ.exists_bound_of_continuousOn
    (f := cantorTilt) continuous_cantorTilt.continuousOn
  refine ⟨max 1 (M + ∑' j, actualWeight j), le_max_left _ _, fun c ↦ ?_⟩
  have hc : |cantorTilt c| ≤ M := by simpa [Real.norm_eq_abs] using hM c (mem_univ c)
  have hle : M + ∑' j, actualWeight j ≤ max 1 (M + ∑' j, actualWeight j) := le_max_right _ _
  linarith

/-- Fixed uniform height-perturbation bound `B ≥ 1`. -/
def heightBound : ℝ := exists_heightBound.choose

private theorem one_le_heightBound : 1 ≤ heightBound := exists_heightBound.choose_spec.1

private theorem heightBound_spec (c : Horizontal) :
    |cantorTilt c| + ∑' j, actualWeight j ≤ heightBound :=
  exists_heightBound.choose_spec.2 c

/-- Vertical spacing between consecutive glue intervals. -/
def glueStep : ℝ := 10 * heightBound + 10

/-- Center height of the `m`-th glue interval. -/
def glueCenter (m : ℕ) : ℝ := max (rowHeight 0) 0 + ((m : ℝ) + 1) * glueStep

theorem exists_glueLevel (m : ℕ) :
    ∃ q : ℝ, glueCenter m < q ∧ q < glueCenter m + 1 ∧ q ∉ range rowHeight := by
  obtain ⟨q, hq, hIoo⟩ := ((countable_range rowHeight).dense_compl (𝕜 := ℝ)).exists_mem_open
    (U := Ioo (glueCenter m) (glueCenter m + 1)) isOpen_Ioo
    ⟨glueCenter m + 1 / 2, by linarith, by linarith⟩
  exact ⟨q, hIoo.1, hIoo.2, hq⟩

/-- Chosen input level avoiding `range rowHeight` in `(glueCenter m, glueCenter m + 1)`. -/
def glueLevel (m : ℕ) : ℝ := (exists_glueLevel m).choose

private theorem glueLevel_spec (m : ℕ) :
    glueCenter m < glueLevel m ∧ glueLevel m < glueCenter m + 1 ∧ glueLevel m ∉ range rowHeight :=
  (exists_glueLevel m).choose_spec

private theorem rowHeight_zero_lt_glueLevel (m : ℕ) : rowHeight 0 < glueLevel m := by
  have hB := one_le_heightBound
  have h1 := (glueLevel_spec m).1
  have h2 : rowHeight 0 ≤ max (rowHeight 0) 0 := le_max_left _ _
  have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg m
  unfold glueCenter glueStep at h1
  nlinarith

/-- Point on the output section at input level `q` over horizontal coordinate `c`. -/
def sectionAt (q : ℝ) (c : Horizontal) : Ambient :=
  (c, heightTransform actualCenter actualWeight (c, q + cantorTilt c))

private theorem sectionAt_notMem_row {q : ℝ} (hqr : q ∉ range rowHeight) (c : Horizontal) (n : ℕ) :
    sectionAt q c ∉ data.row n := by
  have hne : ∀ j : ℕ, ((c : ℝ), q + cantorTilt c) ≠ actualCenter j := by
    intro j h
    have hc : c = centerFamily (Nat.unpair j) := Subtype.ext (congrArg Prod.fst h)
    have ht := congrArg Prod.snd h
    have he : q = rowHeight (Nat.unpair j).1 := by
      simpa only [actualCenter, actualBase, cantorTilt, toInterval, hc, add_left_inj] using ht
    exact hqr ⟨_, he.symm⟩
  intro hn
  change actualLower n c ≤ (sectionAt q c).2 ∧ (sectionAt q c).2 ≤ actualUpper n c at hn
  rcases lt_or_gt_of_ne (fun he ↦ hqr ⟨n, he.symm⟩) with hlt | hgt
  · have hlt' := upperHeight_lt_lowerHeight actualCenter actualWeight_nonneg
      summable_actualWeight (c : ℝ)
      (t := q + cantorTilt c) (u := rowHeight n + cantorTilt c) (by linarith)
    change upperHeight actualCenter actualWeight ((c : ℝ), q + cantorTilt c) <
      actualLower n c at hlt'
    rw [upperHeight_eq_of_ne actualCenter actualWeight hne] at hlt'
    exact (not_lt_of_ge hn.1) hlt'
  · have hlt' := upperHeight_lt_lowerHeight actualCenter actualWeight_nonneg
      summable_actualWeight (c : ℝ)
      (t := rowHeight n + cantorTilt c) (u := q + cantorTilt c) (by linarith)
    change actualUpper n c <
      lowerHeight actualCenter actualWeight ((c : ℝ), q + cantorTilt c) at hlt'
    rw [lowerHeight_eq_of_ne actualCenter actualWeight hne] at hlt'
    exact (not_lt_of_ge hn.2) hlt'

private theorem sectionAt_mem_upper {q : ℝ} (hq0 : rowHeight 0 < q) (hqr : q ∉ range rowHeight)
    (c : Horizontal) : sectionAt q c ∈ data.strip ∩ data.upperDomain := by
  have hne : ∀ j : ℕ, ((c : ℝ), q + cantorTilt c) ≠ actualCenter j := by
    intro j h
    have hc : c = centerFamily (Nat.unpair j) := Subtype.ext (congrArg Prod.fst h)
    have ht := congrArg Prod.snd h
    have he : q = rowHeight (Nat.unpair j).1 := by
      simpa only [actualCenter, actualBase, cantorTilt, toInterval, hc, add_left_inj] using ht
    exact hqr ⟨_, he.symm⟩
  refine ⟨?_, ?_⟩
  · intro h
    obtain ⟨n, hn, _⟩ := mem_iUnion.mp h
    exact sectionAt_notMem_row hqr c n hn
  · have hlt' := upperHeight_lt_lowerHeight actualCenter actualWeight_nonneg
      summable_actualWeight (c : ℝ)
      (t := rowHeight 0 + cantorTilt c) (u := q + cantorTilt c) (by linarith)
    change actualUpper 0 c <
      lowerHeight actualCenter actualWeight ((c : ℝ), q + cantorTilt c) at hlt'
    rw [lowerHeight_eq_of_ne actualCenter actualWeight hne] at hlt'
    exact hlt'

private theorem sectionAt_mem_carrier {q : ℝ} (hq0 : rowHeight 0 < q) (hqr : q ∉ range rowHeight)
    (c : Horizontal) : sectionAt q c ∈ carrier :=
  Or.inr (sectionAt_mem_upper hq0 hqr c)

private theorem continuous_sectionAt {q : ℝ} (hqr : q ∉ range rowHeight) :
    Continuous (sectionAt q) := by
  have hne : ∀ (c : Horizontal) (j : ℕ), ((c : ℝ), q + cantorTilt c) ≠ actualCenter j := by
    intro c j h
    have hc : c = centerFamily (Nat.unpair j) := Subtype.ext (congrArg Prod.fst h)
    have ht := congrArg Prod.snd h
    have he : q = rowHeight (Nat.unpair j).1 := by
      simpa only [actualCenter, actualBase, cantorTilt, toInterval, hc, add_left_inj] using ht
    exact hqr ⟨_, he.symm⟩
  refine continuous_id.prodMk ?_
  rw [continuous_iff_continuousAt]
  intro c
  have h1 : ContinuousAt (heightTransform actualCenter actualWeight) ((c : ℝ), q + cantorTilt c) :=
    continuousAt_heightTransform actualCenter actualWeight_nonneg summable_actualWeight
      (fun j ↦ Or.inr (hne c j))
  have h2 : Continuous (fun x : Horizontal ↦ ((x : ℝ), q + cantorTilt x)) :=
    continuous_subtypeVal.prodMk (continuous_const.add continuous_cantorTilt)
  exact ContinuousAt.comp (g := heightTransform actualCenter actualWeight)
    (f := fun x : Horizontal ↦ ((x : ℝ), q + cantorTilt x)) h1 h2.continuousAt

private theorem sectionAt_abs_sub_le (q : ℝ) (c : Horizontal) :
    |(sectionAt q c).2 - q| ≤ heightBound := by
  have h1 : |heightTransform actualCenter actualWeight ((c : ℝ), q + cantorTilt c) -
      (q + cantorTilt c)| ≤ ∑' j, actualWeight j :=
    heightTransform_displacement actualCenter actualWeight_nonneg summable_actualWeight
      ((c : ℝ), q + cantorTilt c)
  have h2 := heightBound_spec c
  have htri : |(sectionAt q c).2 - q| ≤
      |heightTransform actualCenter actualWeight ((c : ℝ), q + cantorTilt c) -
        (q + cantorTilt c)| + |cantorTilt c| := by
    have heq : (sectionAt q c).2 - q =
        (heightTransform actualCenter actualWeight ((c : ℝ), q + cantorTilt c) -
          (q + cantorTilt c)) + cantorTilt c := by
      dsimp only [sectionAt]; ring
    rw [heq]; exact abs_add_le _ _
  linarith

/-- First ambient point of the `m`-th glued pair. -/
def glueA (m : ℕ) : Ambient := sectionAt (glueLevel m) (gluePairHoriz m).1

/-- Second ambient point of the `m`-th glued pair. -/
def glueB (m : ℕ) : Ambient := sectionAt (glueLevel m) (gluePairHoriz m).2

theorem glueA_mem_carrier (m : ℕ) : glueA m ∈ carrier :=
  sectionAt_mem_carrier (rowHeight_zero_lt_glueLevel m) (glueLevel_spec m).2.2 _

theorem glueB_mem_carrier (m : ℕ) : glueB m ∈ carrier :=
  sectionAt_mem_carrier (rowHeight_zero_lt_glueLevel m) (glueLevel_spec m).2.2 _

private theorem glueA_ne_glueB (m : ℕ) : glueA m ≠ glueB m := fun h ↦
  gluePairHoriz_ne m (congrArg Prod.fst h)

private theorem glueA_snd_near (m : ℕ) : |(glueA m).2 - glueCenter m| ≤ 2 * heightBound := by
  dsimp only [glueA]
  have h1 := sectionAt_abs_sub_le (glueLevel m) (gluePairHoriz m).1
  have h2 := (glueLevel_spec m).1
  have h3 := (glueLevel_spec m).2.1
  have hB := one_le_heightBound
  have htri : |(sectionAt (glueLevel m) (gluePairHoriz m).1).2 - glueCenter m| ≤
      |(sectionAt (glueLevel m) (gluePairHoriz m).1).2 - glueLevel m| +
        |glueLevel m - glueCenter m| := by
    have heq : (sectionAt (glueLevel m) (gluePairHoriz m).1).2 - glueCenter m =
        ((sectionAt (glueLevel m) (gluePairHoriz m).1).2 - glueLevel m) +
          (glueLevel m - glueCenter m) := by ring
    rw [heq]; exact abs_add_le _ _
  have h4 : |glueLevel m - glueCenter m| ≤ 1 := by
    rw [abs_of_pos (by linarith)]; linarith
  linarith

private theorem glueB_snd_near (m : ℕ) : |(glueB m).2 - glueCenter m| ≤ 2 * heightBound := by
  dsimp only [glueB]
  have h1 := sectionAt_abs_sub_le (glueLevel m) (gluePairHoriz m).2
  have h2 := (glueLevel_spec m).1
  have h3 := (glueLevel_spec m).2.1
  have hB := one_le_heightBound
  have htri : |(sectionAt (glueLevel m) (gluePairHoriz m).2).2 - glueCenter m| ≤
      |(sectionAt (glueLevel m) (gluePairHoriz m).2).2 - glueLevel m| +
        |glueLevel m - glueCenter m| := by
    have heq : (sectionAt (glueLevel m) (gluePairHoriz m).2).2 - glueCenter m =
        ((sectionAt (glueLevel m) (gluePairHoriz m).2).2 - glueLevel m) +
          (glueLevel m - glueCenter m) := by ring
    rw [heq]; exact abs_add_le _ _
  have h4 : |glueLevel m - glueCenter m| ≤ 1 := by
    rw [abs_of_pos (by linarith)]; linarith
  linarith

/-- Closed support interval of the `m`-th pinch. -/
def glueInterval (m : ℕ) : Set ℝ :=
  Icc (glueCenter m - 4 * heightBound) (glueCenter m + 4 * heightBound)

private theorem glueInterval_disjoint {m n : ℕ} (hmn : m ≠ n) :
    Disjoint (glueInterval m) (glueInterval n) := by
  have hB := one_le_heightBound
  rw [disjoint_left]
  intro t htm htn
  have hstep : glueStep = 10 * heightBound + 10 := rfl
  rcases lt_or_gt_of_ne hmn with hlt | hgt
  · have hcast : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast Nat.succ_le_of_lt hlt
    have hdiff : glueCenter n - glueCenter m ≥ glueStep := by
      unfold glueCenter; nlinarith
    linarith [htm.2, htn.1]
  · have hcast : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast Nat.succ_le_of_lt hgt
    have hdiff : glueCenter m - glueCenter n ≥ glueStep := by
      unfold glueCenter; nlinarith
    linarith [htm.1, htn.2]

private theorem glueInterval_unique {m n : ℕ} {t : ℝ}
    (hm : t ∈ glueInterval m) (hn : t ∈ glueInterval n) : m = n := by
  by_contra hne
  exact Set.disjoint_left.mp (glueInterval_disjoint hne) hm hn

/-- Local pinch formula on the `m`-th interval `Horizontal × glueInterval m`. -/
def localPinch (m : ℕ) (p : Ambient) : ℝ × ℝ × ℝ :=
  let s : ℝ := max 0 (min 1 ((4 * heightBound - |p.2 - glueCenter m|) / (2 * heightBound)))
  let w : ℝ := min 1 (dist p (glueA m) * dist p (glueB m))
  let lam : ℝ := 1 - s * (1 - w)
  let c₀ : ℝ := (((gluePairHoriz m).1 : ℝ) + ((gluePairHoriz m).2 : ℝ)) / 2
  (glueCenter m + lam * (p.2 - glueCenter m), c₀ + lam * ((p.1 : ℝ) - c₀), lam)

private theorem continuous_localPinch (m : ℕ) : Continuous (localPinch m) := by
  have hs : Continuous (fun p : Ambient ↦
      max 0 (min 1 ((4 * heightBound - |p.2 - glueCenter m|) / (2 * heightBound)))) :=
    continuous_const.max (continuous_const.min
      ((continuous_const.sub (continuous_snd.sub continuous_const).abs).div_const _))
  have hw : Continuous (fun p : Ambient ↦
      min 1 (dist p (glueA m) * dist p (glueB m))) :=
    continuous_const.min ((continuous_id.dist continuous_const).mul
      (continuous_id.dist continuous_const))
  have hlam : Continuous (fun p : Ambient ↦
      1 - max 0 (min 1 ((4 * heightBound - |p.2 - glueCenter m|) / (2 * heightBound))) *
        (1 - min 1 (dist p (glueA m) * dist p (glueB m)))) :=
    continuous_const.sub (hs.mul (continuous_const.sub hw))
  refine (continuous_const.add (hlam.mul (continuous_snd.sub continuous_const))).prodMk
    ((continuous_const.add (hlam.mul
      ((continuous_subtypeVal.comp continuous_fst).sub continuous_const))).prodMk hlam)

private theorem localPinch_eq_default_of_ge (m : ℕ) {p : Ambient}
    (hge : 4 * heightBound ≤ |p.2 - glueCenter m|) :
    localPinch m p = (p.2, (p.1 : ℝ), 1) := by
  have hB : 0 < 2 * heightBound := by linarith [one_le_heightBound]
  have hdiv : (4 * heightBound - |p.2 - glueCenter m|) / (2 * heightBound) ≤ 0 :=
    div_nonpos_of_nonpos_of_nonneg (by linarith) hB.le
  have hs : max 0 (min 1 ((4 * heightBound - |p.2 - glueCenter m|) / (2 * heightBound))) = 0 := by
    rw [min_eq_right (by linarith), max_eq_left hdiv]
  simp only [localPinch, hs, zero_mul, sub_zero, one_mul, add_sub_cancel]

private theorem localPinch_lam_bounds (m : ℕ) (p : Ambient) :
    0 ≤ (localPinch m p).2.2 ∧ (localPinch m p).2.2 ≤ 1 := by
  have hs0 : 0 ≤ max 0 (min 1 ((4 * heightBound - |p.2 - glueCenter m|) / (2 * heightBound))) :=
    le_max_left _ _
  have hs1 : max 0 (min 1 ((4 * heightBound - |p.2 - glueCenter m|) / (2 * heightBound))) ≤ 1 :=
    max_le zero_le_one (min_le_left _ _)
  have hw0 : 0 ≤ min 1 (dist p (glueA m) * dist p (glueB m)) :=
    le_min zero_le_one (mul_nonneg dist_nonneg dist_nonneg)
  have hw1 : min 1 (dist p (glueA m) * dist p (glueB m)) ≤ 1 := min_le_left _ _
  change 0 ≤ 1 - _ ∧ 1 - _ ≤ 1
  constructor <;> nlinarith

private theorem localPinch_fst_mem_interval (m : ℕ) {p : Ambient} (hp : p.2 ∈ glueInterval m) :
    (localPinch m p).1 ∈ glueInterval m := by
  obtain ⟨hlam0, hlam1⟩ := localPinch_lam_bounds m p
  change glueCenter m - 4 * heightBound ≤ glueCenter m + (localPinch m p).2.2 * (p.2 - glueCenter m)
    ∧ glueCenter m + (localPinch m p).2.2 * (p.2 - glueCenter m) ≤ glueCenter m + 4 * heightBound
  constructor <;> nlinarith [hp.1, hp.2]

private theorem localPinch_lam_eq_zero_iff (m : ℕ) (p : Ambient) :
    (localPinch m p).2.2 = 0 ↔ p = glueA m ∨ p = glueB m := by
  have hB : 0 < 2 * heightBound := by linarith [one_le_heightBound]
  constructor
  · intro hlam
    have hs0 : 0 ≤ max 0 (min 1 ((4 * heightBound - |p.2 - glueCenter m|) / (2 * heightBound))) :=
      le_max_left _ _
    have hs1 : max 0 (min 1 ((4 * heightBound - |p.2 - glueCenter m|) / (2 * heightBound))) ≤ 1 :=
      max_le zero_le_one (min_le_left _ _)
    have hw0 : 0 ≤ min 1 (dist p (glueA m) * dist p (glueB m)) :=
      le_min zero_le_one (mul_nonneg dist_nonneg dist_nonneg)
    have hw1 : min 1 (dist p (glueA m) * dist p (glueB m)) ≤ 1 := min_le_left _ _
    change 1 - _ = 0 at hlam
    have hw : min 1 (dist p (glueA m) * dist p (glueB m)) = 0 := by nlinarith
    have hmul : dist p (glueA m) * dist p (glueB m) = 0 := by
      rcases min_cases 1 (dist p (glueA m) * dist p (glueB m)) with ⟨h1, _⟩ | ⟨h2, _⟩
      · linarith
      · linarith
    rcases mul_eq_zero.mp hmul with hA | hB'
    · exact Or.inl (dist_eq_zero.mp hA)
    · exact Or.inr (dist_eq_zero.mp hB')
  · rintro (rfl | rfl)
    · have hnear := glueA_snd_near m
      have hdiv : 1 ≤ (4 * heightBound - |(glueA m).2 - glueCenter m|) / (2 * heightBound) := by
        rw [le_div_iff₀ hB]; linarith
      have hs : max 0 (min 1 ((4 * heightBound - |(glueA m).2 - glueCenter m|) /
          (2 * heightBound))) = 1 := by
        rw [min_eq_left hdiv, max_eq_right zero_le_one]
      simp [localPinch, hs]
    · have hnear := glueB_snd_near m
      have hdiv : 1 ≤ (4 * heightBound - |(glueB m).2 - glueCenter m|) / (2 * heightBound) := by
        rw [le_div_iff₀ hB]; linarith
      have hs : max 0 (min 1 ((4 * heightBound - |(glueB m).2 - glueCenter m|) /
          (2 * heightBound))) = 1 := by
        rw [min_eq_left hdiv, max_eq_right zero_le_one]
      simp [localPinch, hs]

/-- Global proper continuous pinch map `Φ : Horizontal × ℝ → ℝ × ℝ × ℝ`. -/
def pinchMap (p : Ambient) : ℝ × ℝ × ℝ :=
  letI := Classical.propDecidable (∃ m, p.2 ∈ glueInterval m)
  if h : ∃ m, p.2 ∈ glueInterval m then localPinch (Classical.choose h) p
  else (p.2, (p.1 : ℝ), 1)

private theorem pinchMap_eq_localPinch {m : ℕ} {p : Ambient} (hp : p.2 ∈ glueInterval m) :
    pinchMap p = localPinch m p := by
  have hex : ∃ n, p.2 ∈ glueInterval n := ⟨m, hp⟩
  simp only [pinchMap, hex, ↓reduceDIte]
  rw [glueInterval_unique (Classical.choose_spec hex) hp]

private theorem pinchMap_eq_default {p : Ambient} (hp : ∀ m, p.2 ∉ glueInterval m) :
    pinchMap p = (p.2, (p.1 : ℝ), 1) := by
  have hnot : ¬∃ m, p.2 ∈ glueInterval m := fun ⟨m, hm⟩ ↦ hp m hm
  simp [pinchMap, hnot]

private theorem pinchMap_fst_bound (p : Ambient) : |(pinchMap p).1 - p.2| ≤ 8 * heightBound := by
  by_cases h : ∃ m, p.2 ∈ glueInterval m
  · obtain ⟨m, hm⟩ := h
    rw [pinchMap_eq_localPinch hm]
    have h1 := localPinch_fst_mem_interval m hm
    rw [abs_le]
    constructor <;> linarith [hm.1, hm.2, h1.1, h1.2]
  · push Not at h
    rw [pinchMap_eq_default h]
    simp only [sub_self, abs_zero]
    linarith [one_le_heightBound]

private theorem continuous_pinchMap : Continuous pinchMap := by
  rw [continuous_iff_continuousAt]
  intro p
  by_cases h : ∃ m, p.2 ∈ glueInterval m
  · obtain ⟨m, hm⟩ := h
    -- Open buffer `Ioo (glueCenter m - 5 * B) (glueCenter m + 5 * B)` misses all other intervals:
    let W : Set Ambient := Prod.snd ⁻¹' Ioo (glueCenter m - 5 * heightBound)
      (glueCenter m + 5 * heightBound)
    have hWo : IsOpen W := isOpen_Ioo.preimage continuous_snd
    have hpW : p ∈ W := by
      change glueCenter m - 5 * heightBound < p.2 ∧ p.2 < glueCenter m + 5 * heightBound
      exact ⟨by linarith [hm.1, one_le_heightBound], by linarith [hm.2, one_le_heightBound]⟩
    refine ContinuousAt.congr (continuous_localPinch m).continuousAt ?_
    filter_upwards [hWo.mem_nhds hpW] with q hq
    have hq1 : glueCenter m - 5 * heightBound < q.2 := hq.1
    have hq2 : q.2 < glueCenter m + 5 * heightBound := hq.2
    by_cases hqm : q.2 ∈ glueInterval m
    · exact (pinchMap_eq_localPinch hqm).symm
    · have hno : ∀ n, q.2 ∉ glueInterval n := by
        intro n hqn
        by_cases hnm : n = m
        · exact hqm (hnm ▸ hqn)
        · have hB := one_le_heightBound
          have hstep_pos : 0 < glueStep := by unfold glueStep; linarith
          have hqn1 : glueCenter n - 4 * heightBound ≤ q.2 := hqn.1
          have hqn2 : q.2 ≤ glueCenter n + 4 * heightBound := hqn.2
          rcases lt_or_gt_of_ne hnm with hlt | hgt
          · have hcast : (n : ℝ) + 1 ≤ (m : ℝ) := by exact_mod_cast Nat.succ_le_of_lt hlt
            have hdiff : glueCenter m - glueCenter n ≥ glueStep := by
              unfold glueCenter; nlinarith
            unfold glueStep at hdiff
            linarith [hq1, hqn2]
          · have hcast : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast Nat.succ_le_of_lt hgt
            have hdiff : glueCenter n - glueCenter m ≥ glueStep := by
              unfold glueCenter; nlinarith
            unfold glueStep at hdiff
            linarith [hq2, hqn1]
      rw [pinchMap_eq_default hno]
      have hge : 4 * heightBound ≤ |q.2 - glueCenter m| := by
        by_contra hlt; push Not at hlt
        rw [abs_lt] at hlt
        exact hqm ⟨by linarith, by linarith⟩
      exact localPinch_eq_default_of_ge m hge
  · push Not at h
    -- Show the union of all `glueInterval m` is closed (locally finite in `ℝ`).
    have hcl_union : IsClosed (⋃ m, glueInterval m) := by
      have hlf : LocallyFinite glueInterval := by
        intro t
        refine ⟨Ioo (t - 1) (t + 1), isOpen_Ioo.mem_nhds ⟨by linarith, by linarith⟩, ?_⟩
        -- Only finitely many `m` have `glueCenter m - 4*B ≤ t + 1`:
        obtain ⟨N, hN⟩ := exists_nat_gt ((t + 1 + 4 * heightBound - max (rowHeight 0) 0) / glueStep)
        refine (Set.finite_lt_nat N).subset fun m ⟨u, hum, huI⟩ ↦ ?_
        by_contra hge
        have hmN : (N : ℝ) ≤ m := by exact_mod_cast Nat.le_of_not_lt hge
        have hstep_pos : 0 < glueStep := by unfold glueStep; linarith [one_le_heightBound]
        have h1 : t + 1 + 4 * heightBound - max (rowHeight 0) 0 < (N : ℝ) * glueStep :=
          (div_lt_iff₀ hstep_pos).mp hN
        have h2 : glueCenter m - 4 * heightBound > t + 1 := by
          unfold glueCenter; nlinarith
        linarith [hum.1, huI.2]
      exact hlf.isClosed_iUnion fun _ ↦ isClosed_Icc
    let W : Set Ambient := Prod.snd ⁻¹' (⋃ m, glueInterval m)ᶜ
    have hWo : IsOpen W := hcl_union.isOpen_compl.preimage continuous_snd
    have hpW : p ∈ W := fun hmem ↦ by obtain ⟨m, hm⟩ := Set.mem_iUnion.mp hmem; exact h m hm
    have hdef : Continuous (fun q : Ambient ↦ (q.2, (q.1 : ℝ), (1 : ℝ))) :=
      continuous_snd.prodMk ((continuous_subtypeVal.comp continuous_fst).prodMk continuous_const)
    refine ContinuousAt.congr hdef.continuousAt ?_
    filter_upwards [hWo.mem_nhds hpW] with q hq
    exact (pinchMap_eq_default fun m hm ↦ hq (Set.mem_iUnion.mpr ⟨m, hm⟩)).symm

private theorem pinchMap_eq_iff (p q : Ambient) :
    pinchMap p = pinchMap q ↔
      p = q ∨ ∃ m, (p = glueA m ∧ q = glueB m) ∨ (p = glueB m ∧ q = glueA m) := by
  constructor
  · intro heq
    by_cases hp : ∃ m, p.2 ∈ glueInterval m
    · obtain ⟨m, hpm⟩ := hp
      rw [pinchMap_eq_localPinch hpm] at heq
      have hfst_in : (pinchMap q).1 ∈ glueInterval m :=
        heq ▸ localPinch_fst_mem_interval m hpm
      have hqm : q.2 ∈ glueInterval m := by
        by_cases hq : ∃ n, q.2 ∈ glueInterval n
        · obtain ⟨n, hqn⟩ := hq
          rw [pinchMap_eq_localPinch hqn] at hfst_in
          have hnm := glueInterval_unique hfst_in (localPinch_fst_mem_interval n hqn)
          exact hnm ▸ hqn
        · push Not at hq
          rw [pinchMap_eq_default hq] at hfst_in
          exact (hq m hfst_in).elim
      rw [pinchMap_eq_localPinch hqm] at heq
      have hlam : (localPinch m p).2.2 = (localPinch m q).2.2 := congrArg (fun z ↦ z.2.2) heq
      by_cases hlam0 : (localPinch m p).2.2 = 0
      · have hpAB := (localPinch_lam_eq_zero_iff m p).mp hlam0
        have hqAB := (localPinch_lam_eq_zero_iff m q).mp (hlam.symm.trans hlam0)
        rcases hpAB with rfl | rfl <;> rcases hqAB with rfl | rfl
        · exact Or.inl rfl
        · exact Or.inr ⟨m, Or.inl ⟨rfl, rfl⟩⟩
        · exact Or.inr ⟨m, Or.inr ⟨rfl, rfl⟩⟩
        · exact Or.inl rfl
      · left
        have h1 : glueCenter m + (localPinch m p).2.2 * (p.2 - glueCenter m) =
            glueCenter m + (localPinch m q).2.2 * (q.2 - glueCenter m) := congrArg Prod.fst heq
        have h2 : (((gluePairHoriz m).1 : ℝ) + ((gluePairHoriz m).2 : ℝ)) / 2 +
            (localPinch m p).2.2 * ((p.1 : ℝ) -
              (((gluePairHoriz m).1 : ℝ) + ((gluePairHoriz m).2 : ℝ)) / 2) =
            (((gluePairHoriz m).1 : ℝ) + ((gluePairHoriz m).2 : ℝ)) / 2 +
            (localPinch m q).2.2 * ((q.1 : ℝ) -
              (((gluePairHoriz m).1 : ℝ) + ((gluePairHoriz m).2 : ℝ)) / 2) :=
          congrArg (fun z ↦ z.2.1) heq
        rw [← hlam] at h1 h2
        have hp2 : p.2 = q.2 := by
          have hmul : (localPinch m p).2.2 * (p.2 - glueCenter m) =
              (localPinch m p).2.2 * (q.2 - glueCenter m) := by linarith
          linarith [mul_left_cancel₀ hlam0 hmul]
        have hp1 : (p.1 : ℝ) = (q.1 : ℝ) := by
          have hmul : (localPinch m p).2.2 * ((p.1 : ℝ) -
              (((gluePairHoriz m).1 : ℝ) + ((gluePairHoriz m).2 : ℝ)) / 2) =
              (localPinch m p).2.2 * ((q.1 : ℝ) -
              (((gluePairHoriz m).1 : ℝ) + ((gluePairHoriz m).2 : ℝ)) / 2) := by linarith
          linarith [mul_left_cancel₀ hlam0 hmul]
        exact Prod.ext (Subtype.ext hp1) hp2
    · push Not at hp
      rw [pinchMap_eq_default hp] at heq
      have hq : ∀ n, q.2 ∉ glueInterval n := by
        intro n hqn
        have h1 : p.2 = (pinchMap q).1 := congrArg Prod.fst heq
        rw [pinchMap_eq_localPinch hqn] at h1
        exact hp n (h1 ▸ localPinch_fst_mem_interval n hqn)
      rw [pinchMap_eq_default hq] at heq
      left
      exact Prod.ext (Subtype.ext (congrArg (fun z ↦ z.2.1) heq)) (congrArg Prod.fst heq)
  · rintro (rfl | ⟨m, (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)⟩)
    · rfl
    · have hAm : (glueA m).2 ∈ glueInterval m := by
        have h := glueA_snd_near m; rw [abs_le] at h
        exact ⟨by linarith [one_le_heightBound], by linarith [one_le_heightBound]⟩
      have hBm : (glueB m).2 ∈ glueInterval m := by
        have h := glueB_snd_near m; rw [abs_le] at h
        exact ⟨by linarith [one_le_heightBound], by linarith [one_le_heightBound]⟩
      rw [pinchMap_eq_localPinch hAm, pinchMap_eq_localPinch hBm]
      have hA0 : (localPinch m (glueA m)).2.2 = 0 :=
        (localPinch_lam_eq_zero_iff m (glueA m)).mpr (Or.inl rfl)
      have hB0 : (localPinch m (glueB m)).2.2 = 0 :=
        (localPinch_lam_eq_zero_iff m (glueB m)).mpr (Or.inr rfl)
      change (glueCenter m + (localPinch m (glueA m)).2.2 * _, _ + (localPinch m (glueA m)).2.2 * _,
        (localPinch m (glueA m)).2.2) =
        (glueCenter m + (localPinch m (glueB m)).2.2 * _, _ + (localPinch m (glueB m)).2.2 * _,
        (localPinch m (glueB m)).2.2)
      rw [hA0, hB0]; simp
    · have hAm : (glueA m).2 ∈ glueInterval m := by
        have h := glueA_snd_near m; rw [abs_le] at h
        exact ⟨by linarith [one_le_heightBound], by linarith [one_le_heightBound]⟩
      have hBm : (glueB m).2 ∈ glueInterval m := by
        have h := glueB_snd_near m; rw [abs_le] at h
        exact ⟨by linarith [one_le_heightBound], by linarith [one_le_heightBound]⟩
      rw [pinchMap_eq_localPinch hAm, pinchMap_eq_localPinch hBm]
      have hA0 : (localPinch m (glueA m)).2.2 = 0 :=
        (localPinch_lam_eq_zero_iff m (glueA m)).mpr (Or.inl rfl)
      have hB0 : (localPinch m (glueB m)).2.2 = 0 :=
        (localPinch_lam_eq_zero_iff m (glueB m)).mpr (Or.inr rfl)
      change (glueCenter m + (localPinch m (glueB m)).2.2 * _, _ + (localPinch m (glueB m)).2.2 * _,
        (localPinch m (glueB m)).2.2) =
        (glueCenter m + (localPinch m (glueA m)).2.2 * _, _ + (localPinch m (glueA m)).2.2 * _,
        (localPinch m (glueA m)).2.2)
      rw [hA0, hB0]; simp

private theorem isClosedMap_pinchMap : IsClosedMap pinchMap := by
  intro F hFc
  rw [← isSeqClosed_iff_isClosed]
  intro u y hu hy
  choose p hpF hpu using hu
  have hfst : Tendsto (fun n ↦ (u n).1) atTop (𝓝 y.1) := continuous_fst.continuousAt.tendsto.comp hy
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.mp hfst 1 zero_lt_one
  let R : ℝ := max (|y.1| + 1) (Finset.sup' (Finset.range (N + 1))
    ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ N)⟩ (fun n ↦ |(u n).1|))
  have hu_bd : ∀ n, |(u n).1| ≤ R := fun n ↦ by
    by_cases hn : n < N + 1
    · exact (Finset.le_sup' (f := fun k ↦ |(u k).1|)
        (Finset.mem_range.mpr hn)).trans (le_max_right _ _)
    · have h1 := hN n (by omega)
      rw [Real.dist_eq] at h1
      have h2 : |(u n).1| ≤ |y.1| + 1 := by linarith [(abs_sub_abs_le_abs_sub (u n).1 y.1)]
      exact h2.trans (le_max_left _ _)
  let K : Set Ambient := Set.univ ×ˢ Icc (-(R + 8 * heightBound)) (R + 8 * heightBound)
  have hKcomp : IsCompact K := by
    have : CompactSpace Horizontal := isCompact_iff_compactSpace.mp isCompact_cantorSet
    exact isCompact_univ.prod isCompact_Icc
  have hpK : ∀ n, p n ∈ K := fun n ↦ by
    refine ⟨mem_univ _, ?_⟩
    have h1 := pinchMap_fst_bound (p n)
    have h2 := hu_bd n
    rw [hpu n] at h1
    rw [abs_le] at h1 h2
    exact ⟨by linarith, by linarith⟩
  obtain ⟨p₀, _, φ, hφ, hpφ⟩ := hKcomp.tendsto_subseq hpK
  have hp₀F : p₀ ∈ F := hFc.mem_of_tendsto hpφ (Eventually.of_forall fun n ↦ hpF (φ n))
  have hlim1 : Tendsto (fun n ↦ pinchMap (p (φ n))) atTop (𝓝 (pinchMap p₀)) :=
    continuous_pinchMap.continuousAt.tendsto.comp hpφ
  have hlim2 : Tendsto (fun n ↦ pinchMap (p (φ n))) atTop (𝓝 y) := by
    have heq : (fun n ↦ pinchMap (p (φ n))) = fun n ↦ u (φ n) := funext fun n ↦ hpu (φ n)
    rw [heq]; exact hy.comp hφ.tendsto_atTop
  exact ⟨p₀, hp₀F, tendsto_nhds_unique hlim1 hlim2⟩

private theorem carrier_saturated {p q : Ambient} (hp : p ∈ carrier)
    (heq : pinchMap p = pinchMap q) :
    q ∈ carrier := by
  rcases (pinchMap_eq_iff p q).mp heq with rfl | ⟨m, (⟨_, rfl⟩ | ⟨_, rfl⟩)⟩
  · exact hp
  · exact glueB_mem_carrier m
  · exact glueA_mem_carrier m

/-! ## `OdometerFan` (`PolishSpace`, closed discrete `S₁`, `S₂`, `D k`) -/

/-- The carrier of the 2-adic Odometer Fan in `ℝ × ℝ × ℝ`. -/
def odometerCarrier : Set (ℝ × ℝ × ℝ) := pinchMap '' carrier

/-- The 2-adic Odometer Fan, with its subspace topology from `ℝ × ℝ × ℝ`. -/
abbrev OdometerFan := ↥odometerCarrier

/-- The canonical surjection `ClopenTransversalSeed.Space → OdometerFan`. -/
def toOdometer (x : ClopenTransversalSeed.Space) : OdometerFan :=
  ⟨pinchMap x.val, ⟨x.val, x.property, rfl⟩⟩

theorem continuous_toOdometer : Continuous toOdometer :=
  (continuous_pinchMap.comp continuous_subtypeVal).subtype_mk _

theorem surjective_toOdometer : Function.Surjective toOdometer := fun ⟨_, p, hp, rfl⟩ ↦
  ⟨⟨p, hp⟩, rfl⟩

theorem isGδ_odometerCarrier : IsGδ odometerCarrier := by
  obtain ⟨U, hUo, hUc, hUeq⟩ := isGδ_carrier
  have hrange : IsClosed (range pinchMap) := by
    simpa only [image_univ] using isClosedMap_pinchMap Set.univ isClosed_univ
  have hEq : odometerCarrier = range pinchMap ∩ ⋂ s ∈ U, (pinchMap '' sᶜ)ᶜ := by
    ext y
    constructor
    · rintro ⟨p, hp, rfl⟩
      refine ⟨⟨p, rfl⟩, Set.mem_iInter₂.mpr fun s hs ⟨q, hqs, hqp⟩ ↦ ?_⟩
      have hqc : q ∈ ⋂₀ U := hUeq ▸ carrier_saturated hp hqp.symm
      exact hqs (Set.mem_sInter.mp hqc s hs)
    · rintro ⟨⟨p, rfl⟩, hy⟩
      refine ⟨p, ?_, rfl⟩
      rw [hUeq]
      refine Set.mem_sInter.mpr fun s hs ↦ ?_
      by_contra hps
      exact Set.mem_iInter₂.mp hy s hs ⟨p, hps, rfl⟩
  rw [hEq]
  exact hrange.isGδ.inter (IsGδ.biInter hUc fun s hs ↦
    (isClosedMap_pinchMap sᶜ (hUo s hs).isClosed_compl).isOpen_compl.isGδ)

instance : PolishSpace OdometerFan := isGδ_odometerCarrier.polishSpace

/-- The `m`-th glued point in `OdometerFan`. -/
def gluePt (m : ℕ) : OdometerFan := toOdometer ⟨glueA m, glueA_mem_carrier m⟩

private theorem gluePt_fst (m : ℕ) : (gluePt m).val.1 = glueCenter m := by
  have hAm : (glueA m).2 ∈ glueInterval m := by
    have h := glueA_snd_near m; rw [abs_le] at h
    exact ⟨by linarith [one_le_heightBound], by linarith [one_le_heightBound]⟩
  have hA0 : (localPinch m (glueA m)).2.2 = 0 :=
    (localPinch_lam_eq_zero_iff m (glueA m)).mpr (Or.inl rfl)
  change (pinchMap (glueA m)).1 = glueCenter m
  rw [pinchMap_eq_localPinch hAm]
  change glueCenter m + (localPinch m (glueA m)).2.2 * ((glueA m).2 - glueCenter m) = glueCenter m
  rw [hA0]; ring

private theorem gluePt_eq_glueB (m : ℕ) :
    gluePt m = toOdometer ⟨glueB m, glueB_mem_carrier m⟩ :=
  Subtype.ext ((pinchMap_eq_iff (glueA m) (glueB m)).mpr (Or.inr ⟨m, Or.inl ⟨rfl, rfl⟩⟩))

private theorem gluePt_injective : Function.Injective gluePt := by
  intro m n h
  have hfst : glueCenter m = glueCenter n := by
    rw [← gluePt_fst m, ← gluePt_fst n, h]
  have hstep_pos : 0 < glueStep := by unfold glueStep; linarith [one_le_heightBound]
  unfold glueCenter at hfst
  have hcast : (m : ℝ) = (n : ℝ) := by nlinarith
  exact_mod_cast hcast

/-- All glued points (`S₁ ∪ S₂`) in `OdometerFan`. -/
def allGlue : Set OdometerFan := range gluePt

/-- First closed discrete dispersion set (`invFlip` gluings `n ↔ -1 - n`). -/
def dispS1 : Set OdometerFan := {x | ∃ n : ℕ, x = gluePt (2 * n)}

/-- Second closed discrete dispersion set (`invNeg` gluings `-1 - n ↔ n + 1`). -/
def dispS2 : Set OdometerFan := {x | ∃ n : ℕ, x = gluePt (2 * n + 1)}

/-- The `k`-th closed discrete dispersion slice inside `dispS2` (valuation `v₂(n + 1) = k`). -/
def dispSlice (k : ℕ) : Set OdometerFan :=
  {x | ∃ n : ℕ, (n + 1) % 2 ^ (k + 1) = 2 ^ k ∧ x = gluePt (2 * n + 1)}

theorem locallyFinite_gluePt : LocallyFinite (fun m : ℕ ↦ ({gluePt m} : Set OdometerFan)) := by
  intro y
  let W : Set OdometerFan := {z | |z.val.1 - y.val.1| < 1}
  have hWo : IsOpen W :=
    (isOpen_Iio.preimage ((continuous_fst.comp continuous_subtypeVal).sub continuous_const).abs)
  have hyW : y ∈ W := by simp [W]
  obtain ⟨N, hN⟩ := exists_nat_gt ((y.val.1 + 1 - max (rowHeight 0) 0) / glueStep)
  refine ⟨W, hWo.mem_nhds hyW, (Set.finite_lt_nat N).subset fun m ⟨z, hzEq, hzW⟩ ↦ ?_⟩
  subst hzEq
  by_contra hge
  have hmN : (N : ℝ) ≤ m := by exact_mod_cast Nat.le_of_not_lt hge
  have hstep_pos : 0 < glueStep := by unfold glueStep; linarith [one_le_heightBound]
  have h1 : y.val.1 + 1 - max (rowHeight 0) 0 < (N : ℝ) * glueStep := (div_lt_iff₀ hstep_pos).mp hN
  have h2 : y.val.1 + 1 < glueCenter m := by unfold glueCenter; nlinarith
  have h3 : (gluePt m).val.1 - y.val.1 < 1 := (abs_lt.mp hzW).2
  rw [gluePt_fst] at h3
  linarith

/-- Every subset of `allGlue` is closed, discrete, and countable in `OdometerFan`. -/
theorem isClosed_and_isDiscrete_of_subset_allGlue {A : Set OdometerFan} (hA : A ⊆ allGlue) :
    IsClosed A ∧ IsDiscrete A ∧ A.Countable := by
  classical
  have hcl : ∀ S : Set OdometerFan, S ⊆ allGlue → IsClosed S := fun S hS ↦ by
    have hEq : S = ⋃ m : ℕ, if gluePt m ∈ S then ({gluePt m} : Set OdometerFan) else ∅ := by
      ext z
      simp only [mem_iUnion]
      constructor
      · intro hz
        obtain ⟨m, rfl⟩ := hS hz
        exact ⟨m, by simp [hz]⟩
      · rintro ⟨m, hm⟩
        split_ifs at hm with hmem
        · exact hm ▸ hmem
        · exact hm.elim
    rw [hEq]
    refine (locallyFinite_gluePt.subset fun m ↦ ?_).isClosed_iUnion fun m ↦ ?_
    · split_ifs
      · exact Subset.rfl
      · exact empty_subset _
    · split_ifs
      · exact isClosed_singleton
      · exact isClosed_empty
  refine ⟨hcl A hA, ?_, (countable_range gluePt).mono hA⟩
  rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_forall_isClosed]
  intro S
  have hSub : Subtype.val '' S ⊆ allGlue := by rintro _ ⟨z, _, rfl⟩; exact hA z.property
  have hclImg : IsClosed (Subtype.val '' S) := hcl _ hSub
  have hEq : S = Subtype.val ⁻¹' (Subtype.val '' S) :=
    (Set.preimage_image_eq S Subtype.val_injective).symm
  rw [hEq]
  exact hclImg.preimage continuous_subtypeVal

theorem dispS1_closed_discrete : IsClosed dispS1 ∧ IsDiscrete dispS1 ∧ dispS1.Countable :=
  isClosed_and_isDiscrete_of_subset_allGlue fun _ ⟨n, h⟩ ↦ ⟨2 * n, h.symm⟩

theorem dispS2_closed_discrete : IsClosed dispS2 ∧ IsDiscrete dispS2 ∧ dispS2.Countable :=
  isClosed_and_isDiscrete_of_subset_allGlue fun _ ⟨n, h⟩ ↦ ⟨2 * n + 1, h.symm⟩

theorem dispSlice_closed_discrete (k : ℕ) :
    IsClosed (dispSlice k) ∧ IsDiscrete (dispSlice k) ∧ (dispSlice k).Countable :=
  isClosed_and_isDiscrete_of_subset_allGlue fun _ ⟨n, _, h⟩ ↦ ⟨2 * n + 1, h.symm⟩

theorem disjoint_dispS1_dispS2 : Disjoint dispS1 dispS2 := by
  rw [disjoint_left]
  rintro _ ⟨m, rfl⟩ ⟨n, h⟩
  have heq := gluePt_injective h
  omega

theorem pairwise_disjoint_dispSlice :
    Pairwise (fun j k ↦ Disjoint (dispSlice j) (dispSlice k)) := by
  intro j k hjk
  rw [disjoint_left]
  rintro _ ⟨m, hm, rfl⟩ ⟨n, hn, hEq⟩
  have hmn : m = n := by have := gluePt_injective hEq; omega
  subst hmn
  rcases lt_or_gt_of_ne hjk with hlt | hgt
  · have hdvd : 2 ^ (j + 1) ∣ 2 ^ (k + 1) := pow_dvd_pow 2 (Nat.succ_le_succ hlt.le)
    have hmod : (m + 1) % 2 ^ (j + 1) = (2 ^ k) % 2 ^ (j + 1) := by
      rw [← hn, Nat.mod_mod_of_dvd _ hdvd]
    have hzero : (2 ^ k) % 2 ^ (j + 1) = 0 :=
      Nat.mod_eq_zero_of_dvd (pow_dvd_pow 2 (Nat.succ_le_of_lt hlt))
    rw [hm, hzero] at hmod
    exact (pow_ne_zero j (by norm_num : 2 ≠ 0)) hmod
  · have hdvd : 2 ^ (k + 1) ∣ 2 ^ (j + 1) := pow_dvd_pow 2 (Nat.succ_le_succ hgt.le)
    have hmod : (m + 1) % 2 ^ (k + 1) = (2 ^ j) % 2 ^ (k + 1) := by
      rw [← hm, Nat.mod_mod_of_dvd _ hdvd]
    have hzero : (2 ^ j) % 2 ^ (k + 1) = 0 :=
      Nat.mod_eq_zero_of_dvd (pow_dvd_pow 2 (Nat.succ_le_of_lt hgt))
    rw [hn, hzero] at hmod
    exact (pow_ne_zero k (by norm_num : 2 ≠ 0)) hmod

theorem dispSlice_subset_dispS2 (k : ℕ) : dispSlice k ⊆ dispS2 := by
  rintro _ ⟨n, _, rfl⟩
  exact ⟨n, rfl⟩

theorem dispSlice_infinite (k : ℕ) : (dispSlice k).Infinite := by
  let f : ℕ → OdometerFan := fun t ↦ gluePt (2 * ((2 * t + 1) * 2 ^ k - 1) + 1)
  have hfinj : Function.Injective f := by
    intro t₁ t₂ hEq
    have h1 := gluePt_injective hEq
    have hpow : 0 < 2 ^ k := by positivity
    have h2 : (2 * t₁ + 1) * 2 ^ k = (2 * t₂ + 1) * 2 ^ k := by
      have : (2 * t₁ + 1) * 2 ^ k - 1 = (2 * t₂ + 1) * 2 ^ k - 1 := by omega
      have hp1 : 1 ≤ (2 * t₁ + 1) * 2 ^ k := Nat.mul_pos (by omega) hpow
      have hp2 : 1 ≤ (2 * t₂ + 1) * 2 ^ k := Nat.mul_pos (by omega) hpow
      omega
    have h3 : 2 * t₁ + 1 = 2 * t₂ + 1 := Nat.eq_of_mul_eq_mul_right hpow h2
    omega
  refine (Set.infinite_range_of_injective hfinj).mono ?_
  rintro _ ⟨t, rfl⟩
  refine ⟨(2 * t + 1) * 2 ^ k - 1, ?_, rfl⟩
  have hpow : 0 < 2 ^ k := by positivity
  have hge : 1 ≤ (2 * t + 1) * 2 ^ k := Nat.mul_pos (by omega) hpow
  have hadd : (2 * t + 1) * 2 ^ k - 1 + 1 = 2 ^ k + t * 2 ^ (k + 1) := by
    rw [Nat.sub_add_cancel hge, pow_succ]
    ring
  rw [hadd, Nat.add_mul_mod_self_right, Nat.mod_eq_of_lt (Nat.pow_lt_pow_right (by norm_num)
    (Nat.lt_succ_self k))]

/-- The slices `dispSlice k` form a discrete family in `OdometerFan`: every point has a
neighborhood meeting at most one slice `dispSlice k`. -/
theorem discrete_family_dispSlice (y : OdometerFan) :
    ∃ W ∈ 𝓝 y, ({k : ℕ | (dispSlice k ∩ W).Nonempty}).Subsingleton := by
  let S : Set OdometerFan := allGlue \ {y}
  have hScl : IsClosed S := (isClosed_and_isDiscrete_of_subset_allGlue sdiff_subset).1
  refine ⟨Sᶜ, hScl.isOpen_compl.mem_nhds (fun h ↦ h.2 rfl), fun j hj k hk ↦ ?_⟩
  obtain ⟨zj, hzjD, hzjW⟩ := hj
  obtain ⟨zk, hzkD, hzkW⟩ := hk
  have hzj : zj = y := by
    by_contra hne
    exact hzjW ⟨⟨_, (dispSlice_subset_dispS2 j hzjD).choose_spec.symm⟩, hne⟩
  have hzk : zk = y := by
    by_contra hne
    exact hzkW ⟨⟨_, (dispSlice_subset_dispS2 k hzkD).choose_spec.symm⟩, hne⟩
  by_contra hjk
  exact Set.disjoint_left.mp (pairwise_disjoint_dispSlice hjk) (hzj ▸ hzjD) (hzk ▸ hzkD)

theorem locallyFinite_dispSlice : LocallyFinite dispSlice := by
  intro y
  obtain ⟨W, hWnhds, hsub⟩ := discrete_family_dispSlice y
  exact ⟨W, hWnhds, hsub.finite⟩

/-! ## Connectedness after finite deletions (`ConnectedSpace`, `¬HasDispersionPoint`) -/

private theorem glueA_snd_mem_glueInterval (m : ℕ) : (glueA m).2 ∈ glueInterval m := by
  have h := glueA_snd_near m; rw [abs_le] at h
  exact ⟨by linarith [one_le_heightBound], by linarith [one_le_heightBound]⟩

private theorem glueB_snd_mem_glueInterval (m : ℕ) : (glueB m).2 ∈ glueInterval m := by
  have h := glueB_snd_near m; rw [abs_le] at h
  exact ⟨by linarith [one_le_heightBound], by linarith [one_le_heightBound]⟩

private theorem finite_preimage_pinchMap (y : ℝ × ℝ × ℝ) : (pinchMap ⁻¹' {y}).Finite := by
  by_cases hne : (pinchMap ⁻¹' {y}).Nonempty
  · obtain ⟨p₀, hp₀⟩ := hne
    by_cases hA : ∃ m, p₀ = glueA m
    · obtain ⟨m, rfl⟩ := hA
      refine ((finite_singleton (glueA m)).insert (glueB m)).subset fun q hq ↦ ?_
      have heq : pinchMap (glueA m) = pinchMap q := hp₀.trans hq.symm
      rcases (pinchMap_eq_iff (glueA m) q).mp heq with rfl | ⟨n, ⟨h1, rfl⟩ | ⟨h1, rfl⟩⟩
      · exact Or.inr rfl
      · have hmn : m = n :=
          glueInterval_unique (glueA_snd_mem_glueInterval m) (h1 ▸ glueA_snd_mem_glueInterval n)
        subst hmn; exact Or.inl rfl
      · have hmn : m = n :=
          glueInterval_unique (glueA_snd_mem_glueInterval m) (h1 ▸ glueB_snd_mem_glueInterval n)
        subst hmn; exact (glueA_ne_glueB m h1).elim
    · by_cases hB : ∃ m, p₀ = glueB m
      · obtain ⟨m, rfl⟩ := hB
        refine ((finite_singleton (glueB m)).insert (glueA m)).subset fun q hq ↦ ?_
        have heq : pinchMap (glueB m) = pinchMap q := hp₀.trans hq.symm
        rcases (pinchMap_eq_iff (glueB m) q).mp heq with rfl | ⟨n, ⟨h1, rfl⟩ | ⟨h1, rfl⟩⟩
        · exact Or.inr rfl
        · have hmn : m = n :=
            glueInterval_unique (glueB_snd_mem_glueInterval m) (h1 ▸ glueA_snd_mem_glueInterval n)
          subst hmn; exact (glueA_ne_glueB m h1.symm).elim
        · have hmn : m = n :=
            glueInterval_unique (glueB_snd_mem_glueInterval m) (h1 ▸ glueB_snd_mem_glueInterval n)
          subst hmn; exact Or.inl rfl
      · refine (finite_singleton p₀).subset fun q hq ↦ ?_
        have heq : pinchMap p₀ = pinchMap q := hp₀.trans hq.symm
        rcases (pinchMap_eq_iff p₀ q).mp heq with rfl | ⟨n, ⟨h1, _⟩ | ⟨h1, _⟩⟩
        · rfl
        · exact (hA ⟨n, h1⟩).elim
        · exact (hB ⟨n, h1⟩).elim
  · rw [Set.not_nonempty_iff_eq_empty.mp hne]; exact finite_empty

private theorem no_localized_generic_interface_of_dense_ports
    {F : Set Ambient} (hFc : F.Countable)
    (hports : ∀ n : ℕ, n ≠ 0 →
      Dense {c : Horizontal | ∃ k : ℕ, data.port (n, k) ∉ F ∧ data.coordinate (n, k) = c})
    {A B : Set Ambient} (hA : IsClosed A) (hB : IsClosed B)
    (hcover : data.upperDomain ⊆ A ∪ B)
    (havoid : Disjoint (data.thin \ F) (A ∩ B))
    {n : ℕ} (hn : n ≠ 0) {c : Horizontal} (hcG : c ∈ data.genericCoordinates F)
    {t : ℝ} (hrow : (c, t) ∈ data.row n)
    {U : Set Horizontal} (hU : IsOpen U) (hcU : c ∈ U) {α β : ℝ}
    (hαt : α < t) (htβ : t < β) (hupper : U ×ˢ Ioo α β ⊆ data.upperDomain)
    (hinterface : ∀ p ∈ U ×ˢ Ioo α β, p.1 ∈ data.genericCoordinates F →
      p ∈ A ∩ B → p ∈ data.row n)
    (hpA : ((⟨c, hcG⟩, t) : ↥(data.genericCoordinates F) × ℝ) ∈
      closure (data.genericEmbedding F ⁻¹' (A \ B)))
    (hpB : ((⟨c, hcG⟩, t) : ↥(data.genericCoordinates F) × ℝ) ∈
      closure (data.genericEmbedding F ⁻¹' (B \ A))) : False := by
  let G := data.genericCoordinates F
  let emb := data.genericEmbedding F
  let g : G → ℝ := fun x ↦ data.lower n x
  let UG : Set G := Subtype.val ⁻¹' U
  let cg : G := ⟨c, hcG⟩
  have hceq : data.lower n c = t :=
    le_antisymm hrow.1 (by simpa only [data.lower_eq_upper_of_generic hcG n] using hrow.2)
  have hgc : g cg = t := hceq
  have hg : ContinuousAt g cg :=
    (data.continuousAt_lower_of_eq (data.lower_eq_upper_of_generic hcG n)).comp
      continuous_subtypeVal.continuousAt
  obtain ⟨a, hαa, hat⟩ := exists_between hαt
  obtain ⟨b, htb, hbβ⟩ := exists_between htβ
  have hcovG : UG ×ˢ Ioo α β ⊆ emb ⁻¹' A ∪ emb ⁻¹' B :=
    fun p hp ↦ hcover (hupper ⟨hp.1, hp.2⟩)
  have hintG : ∀ p ∈ UG ×ˢ Ioo α β, p ∈ emb ⁻¹' A ∩ emb ⁻¹' B → p.2 = g p.1 := by
    intro p hp h
    have hr := hinterface (emb p) ⟨hp.1, hp.2⟩ p.1.property h
    have hr' : data.lower n p.1.val ≤ p.2 ∧ p.2 ≤ data.upper n p.1.val := hr
    rw [← data.lower_eq_upper_of_generic p.1.property n] at hr'
    exact (le_antisymm hr'.1 hr'.2).symm
  obtain ⟨V, hV, hcV, _, hbands⟩ := opposite_bands_of_graph_interface
    (hA.preimage (data.isEmbedding_genericEmbedding F).continuous)
    (hB.preimage (data.isEmbedding_genericEmbedding F).continuous)
    (hU.preimage continuous_subtypeVal) (show cg ∈ UG from hcU) hg hαa
    (hgc ▸ hat) (hgc ▸ htb) hbβ hcovG hintG
    (show (cg, g cg) ∈ closure (emb ⁻¹' A \ emb ⁻¹' B) by simpa [hgc, emb] using hpA)
    (show (cg, g cg) ∈ closure (emb ⁻¹' B \ emb ⁻¹' A) by simpa [hgc, emb] using hpB)
  obtain ⟨W, hW, hWV⟩ := isOpen_induced_iff.mp hV
  have hcW : c ∈ W := by
    change cg ∈ Subtype.val ⁻¹' W
    rw [hWV]
    exact hcV
  let O : Set Horizontal := W ∩ U ∩ {x | a < data.lower n x} ∩ {x | data.upper n x < b}
  have hO : IsOpen O := ((hW.inter hU).inter
    ((data.lower_semicontinuous n).isOpen_preimage a)).inter
    ((data.upper_semicontinuous n).isOpen_preimage b)
  have hcO : c ∈ O := by
    refine ⟨⟨⟨hcW, hcU⟩, ?_⟩, ?_⟩
    · change a < data.lower n c; rw [hceq]; exact hat
    · change data.upper n c < b; rw [← data.lower_eq_upper_of_generic hcG n, hceq]; exact htb
  obtain ⟨_, ⟨k, hkNotF, rfl⟩, hkO⟩ := (hports n hn).exists_mem_open hO ⟨c, hcO⟩
  have hkW : data.coordinate (n, k) ∈ W := hkO.1.1.1
  have hkm : data.midpoint (n, k) ∈ Ioo a b :=
    ⟨hkO.1.2.trans (data.lower_lt_midpoint _), (data.midpoint_lt_upper _).trans hkO.2⟩
  have hport : data.port (n, k) ∈ data.thin \ F := by
    refine ⟨Or.inr ⟨⟨data.port_mem_strip _,
      hupper ⟨hkO.1.1.2, hαa.trans hkm.1, hkm.2.trans hbβ⟩⟩, ?_⟩, hkNotF⟩
    rintro ⟨l, hl⟩
    exact hn (congrArg Prod.fst (data.coordinate_injective hl).symm)
  have hGdense : Dense G := data.dense_genericCoordinates hFc
  have hband_transfer {C D : Set Ambient} (hC : IsClosed C) (hD : IsClosed D)
      (hbands : OppositeBands (emb ⁻¹' C) (emb ⁻¹' D) V g a b) :
      data.port (n, k) ∈ C ∩ D := by
    have hVmem (x : Horizontal) (hxG : x ∈ G) (hxW : x ∈ W) : (⟨x, hxG⟩ : G) ∈ V := by
      rw [← hWV]; exact hxW
    refine ⟨data.port_mem_of_lower_region hGdense hW hkW hC ?_,
      data.port_mem_of_upper_region hGdense hW hkW hD ?_⟩
    · intro x hxG hxW hx
      exact hbands.1 ⟨x, hxG⟩ (hVmem x hxG hxW) _ hkm hx
    · intro x hxG hxW hx
      have hx' : g ⟨x, hxG⟩ < data.midpoint (n, k) :=
        (data.lower_le_upper n x).trans_lt hx
      exact hbands.2 ⟨x, hxG⟩ (hVmem x hxG hxW) _ hkm hx'
  apply disjoint_left.mp havoid hport
  rcases hbands with h | h
  · exact hband_transfer hA hB h
  · exact (hband_transfer hB hA h).symm

private theorem generic_ray_constant_of_dense_ports {F : Set Ambient} (hFc : F.Countable)
    (hports : ∀ n : ℕ, n ≠ 0 →
      Dense {c : Horizontal | ∃ k : ℕ, data.port (n, k) ∉ F ∧ data.coordinate (n, k) = c})
    (f : ↥(data.thin \ F) → Bool) (hf : Continuous f) (x y : ↥(data.thin \ F))
    (hx : x.val.1 ∈ data.genericCoordinates F) (hxy : x.val.1 = y.val.1) : f x = f y := by
  by_contra hne
  have hxp := data.mem_genericPoints_of_mem_thin x.property.1 hx
  have hyp := data.mem_genericPoints_of_mem_thin y.property.1 (hxy ▸ hx)
  have hH := data.genericInterface_nonempty_of_ne hFc f hxp hyp hxy hne
  obtain ⟨n, hn, p, hp, U, α, β, hU, hpU, hpI, hupper, hlocal⟩ :=
    data.exists_interface_rectangle hFc f hf hH
  have hrow := hlocal p ⟨hpU, hpI⟩ hp.2.2 hp.1
  apply no_localized_generic_interface_of_dense_ports hFc hports isClosed_closure isClosed_closure
    (data.upperDomain_subset_colorClosure_union hFc f)
    (data.colorClosure_inter_avoids f hf).symm hn hp.2.2 hrow hU hpU hpI.1 hpI.2 hupper hlocal
  · exact data.generic_colorClosure_regular f hf false
      (show data.genericEmbedding F (⟨p.1, hp.2.2⟩, p.2) ∈ data.colorClosure f false from hp.1.1)
  · exact data.generic_colorClosure_regular f hf true
      (show data.genericEmbedding F (⟨p.1, hp.2.2⟩, p.2) ∈ data.colorClosure f true from hp.1.2)

private theorem binary_factor_sdiff_countable_dense_ports {F₀ : Set Ambient} (hF₀c : F₀.Countable)
    (hports : ∀ n : ℕ, n ≠ 0 →
      Dense {c : Horizontal | ∃ k : ℕ, data.port (n, k) ∉ F₀ ∧ data.coordinate (n, k) = c}) :
    ∃ (q : ℝ) (hq0 : rowHeight 0 < q) (hqr : q ∉ range rowHeight)
      (hqNotF : ∀ c : Horizontal, sectionAt q c ∉ F₀),
      ∀ (f : ↥(carrier \ F₀) → Bool), Continuous f →
        ∀ x : ↥(carrier \ F₀),
          f x = f ⟨sectionAt q x.val.1,
            sectionAt_mem_carrier hq0 hqr x.val.1, hqNotF x.val.1⟩ := by
  let Bad : Set ℝ := range rowHeight ∪
    ⋃ p ∈ F₀, {q : ℝ | (sectionAt q p.1).2 = p.2}
  have hBad_c : Bad.Countable := by
    refine (countable_range rowHeight).union (hF₀c.biUnion fun p _ ↦ ?_)
    refine Set.Subsingleton.countable fun q₁ hq₁ q₂ hq₂ ↦ ?_
    have hsm := strictMono_heightTransform actualCenter actualWeight_nonneg summable_actualWeight
      (p.1 : ℝ)
    have hEq : heightTransform actualCenter actualWeight ((p.1 : ℝ), q₁ + cantorTilt p.1) =
        heightTransform actualCenter actualWeight ((p.1 : ℝ), q₂ + cantorTilt p.1) :=
      hq₁.trans hq₂.symm
    linarith [hsm.injective hEq]
  obtain ⟨q, hqNotBad, hqGt⟩ := (hBad_c.dense_compl (𝕜 := ℝ)).exists_mem_open isOpen_Ioi
    (show (Ioi (rowHeight 0)).Nonempty from ⟨rowHeight 0 + 1, by simp⟩)
  have hqr : q ∉ range rowHeight := fun h ↦ hqNotBad (Or.inl h)
  have hqNotF : ∀ c : Horizontal, sectionAt q c ∉ F₀ := fun c hc ↦
    hqNotBad (Or.inr (Set.mem_biUnion hc rfl))
  refine ⟨q, hqGt, hqr, hqNotF, fun f hf x ↦ ?_⟩
  let sec : Horizontal → ↥(carrier \ F₀) := fun c ↦
    ⟨sectionAt q c, sectionAt_mem_carrier hqGt hqr c, hqNotF c⟩
  have hsec_cont : Continuous sec := (continuous_sectionAt hqr).subtype_mk _
  let into : ↥(data.thin \ F₀) → ↥(carrier \ F₀) := fun z ↦
    ⟨z.val, thin_subset_carrier z.property.1, z.property.2⟩
  have hinto_cont : Continuous into := continuous_subtypeVal.subtype_mk _
  have hEqOn : EqOn f (fun z ↦ f (sec z.val.1))
      {z : ↥(carrier \ F₀) | z.val ∈ data.genericPoints F₀} := by
    intro z hz
    have hthin_z : z.val ∈ data.thin \ F₀ :=
      ⟨(data.genericPoints_subset hz).1, z.property.2⟩
    have hthin_s : sectionAt q z.val.1 ∈ data.thin \ F₀ :=
      ⟨Or.inr ⟨sectionAt_mem_upper hqGt hqr z.val.1,
        fun h ↦ hz.2.2 (Or.inl (by obtain ⟨k, hk⟩ := h; exact ⟨(0, k), hk⟩))⟩, hqNotF z.val.1⟩
    exact generic_ray_constant_of_dense_ports hF₀c hports (f ∘ into) (hf.comp hinto_cont)
      ⟨z.val, hthin_z⟩ ⟨sectionAt q z.val.1, hthin_s⟩ hz.2.2 rfl
  have hdense : Dense {z : ↥(carrier \ F₀) | z.val ∈ data.genericPoints F₀} := by
    rw [IsInducing.subtypeVal.dense_iff]
    have himg : (Subtype.val : ↥(carrier \ F₀) → Ambient) ''
        {z : ↥(carrier \ F₀) | z.val ∈ data.genericPoints F₀} = data.genericPoints F₀ := by
      ext p
      constructor
      · rintro ⟨z, hz, rfl⟩; exact hz
      · intro hp
        have hnotF : p ∉ F₀ := fun hF ↦ hp.2.2 (Or.inr ⟨p, hF, rfl⟩)
        exact ⟨⟨p, thin_subset_carrier (data.genericPoints_subset hp).1, hnotF⟩, hp, rfl⟩
    rw [himg]
    intro z
    rcases z.property.1 with hport | hup
    · exact data.thin_subset_closure_genericPoints hF₀c (Or.inl hport)
    · exact data.upperDomain_subset_closure_genericPoints hF₀c hup.2
  exact hEqOn.closure hf
    (hf.comp (hsec_cont.comp (continuous_fst.comp continuous_subtypeVal))) (hdense x)

private theorem isPreconnected_compl_of_dense_half
    {A : Set ℕ} (hdenseA : Dense {b : ℕ → Bool | ∃ n ∈ A, b = ofNatBits n})
    {K : ℕ → Set ℕ}
    (hdenseK : ∀ n : ℕ, n ≠ 0 → Dense ((fun k ↦ data.coordinate (n, k)) '' K n))
    {S : Set OdometerFan} (hSc : S.Countable)
    (hSglue : ∀ n ∈ A, gluePt (2 * n) ∉ S ∧ gluePt (2 * n + 1) ∉ S)
    (hSports : ∀ n : ℕ, n ≠ 0 → ∀ k ∈ K n,
      data.port (n, k) ∉ pinchMap ⁻¹' (Subtype.val '' S)) :
    IsPreconnected Sᶜ := by
  rw [isPreconnected_iff_preconnectedSpace, preconnectedSpace_iff_clopen]
  have hconst : ∀ g : ↥Sᶜ → Bool, Continuous g → ∀ x y : ↥Sᶜ, g x = g y := by
    intro g hg
    let F₀ : Set Ambient := pinchMap ⁻¹' (Subtype.val '' S)
    have hF₀c : F₀.Countable := by
      have hEq : F₀ = ⋃ y ∈ (Subtype.val '' S), pinchMap ⁻¹' {y} := by
        ext p; simp [F₀]
      rw [hEq]
      exact (hSc.image Subtype.val).biUnion fun y _ ↦ (finite_preimage_pinchMap y).countable
    have hports : ∀ n : ℕ, n ≠ 0 →
        Dense {c : Horizontal | ∃ k : ℕ, data.port (n, k) ∉ F₀ ∧ data.coordinate (n, k) = c} :=
      fun n hn ↦ (hdenseK n hn).mono (by
        rintro c ⟨k, hkK, hkEq⟩
        exact ⟨k, hSports n hn k hkK, hkEq⟩)
    obtain ⟨q, hq0, hqr, hqNotF, hfactor⟩ :=
      binary_factor_sdiff_countable_dense_ports hF₀c hports
    let lift : ↥(carrier \ F₀) → ↥Sᶜ := fun z ↦
      ⟨toOdometer ⟨z.val, z.property.1⟩, fun hmem ↦ z.property.2 ⟨_, hmem, rfl⟩⟩
    have hlift_cont : Continuous lift :=
      (continuous_pinchMap.comp continuous_subtypeVal).subtype_mk _ |>.subtype_mk _
    have hlift_surj : Function.Surjective lift := by
      rintro ⟨y, hyNotS⟩
      obtain ⟨p, hp, hpEq⟩ := y.property
      refine ⟨⟨p, hp, fun ⟨z, hzS, hzEq⟩ ↦ hyNotS ?_⟩, Subtype.ext (Subtype.ext hpEq)⟩
      exact (Subtype.ext (hzEq.trans hpEq) : z = y) ▸ hzS
    let hbits : (ℕ → Bool) → Bool := fun b ↦
      (g ∘ lift) ⟨sectionAt q (horizToBits.symm b),
        sectionAt_mem_carrier hq0 hqr _, hqNotF _⟩
    have hhbits_cont : Continuous hbits :=
      (hg.comp hlift_cont).comp
        (((continuous_sectionAt hqr).comp horizToBits.symm.continuous).subtype_mk _)
    have hagree : ∀ z : ↥(carrier \ F₀), g (lift z) = hbits (horizToBits z.val.1) := fun z ↦ by
      have hf := hfactor (g ∘ lift) (hg.comp hlift_cont) z
      simpa only [hbits, Function.comp_apply, Homeomorph.symm_apply_apply] using hf
    have hsucc_on : EqOn (hbits ∘ odomSucc) hbits
        {b : ℕ → Bool | ∃ n ∈ A, b = ofNatBits n} := by
      rintro _ ⟨n, hnA, rfl⟩
      have hnot1 : gluePt (2 * n) ∉ S := (hSglue n hnA).1
      have hnot2 : gluePt (2 * n + 1) ∉ S := (hSglue n hnA).2
      have h1 : hbits (ofNatBits n) = hbits (ofNegBits n) := by
        let zA : ↥(carrier \ F₀) := ⟨glueA (2 * n), glueA_mem_carrier _,
          fun ⟨w, hwS, hwEq⟩ ↦ hnot1 ((Subtype.ext hwEq : w = gluePt (2 * n)) ▸ hwS)⟩
        let zB : ↥(carrier \ F₀) := ⟨glueB (2 * n), glueB_mem_carrier _,
          fun ⟨w, hwS, hwEq⟩ ↦ hnot1 ((Subtype.ext (hwEq.trans
            (congrArg Subtype.val (gluePt_eq_glueB (2 * n)).symm)) : w = gluePt (2 * n)) ▸ hwS)⟩
        have hA := hagree zA
        have hB := hagree zB
        have h1' : horizToBits zA.val.1 = ofNatBits n := by
          simp [zA, glueA, sectionAt, gluePairHoriz]
        have h2' : horizToBits zB.val.1 = ofNegBits n := by
          simp [zB, glueB, sectionAt, gluePairHoriz]
        rw [h1'] at hA; rw [h2'] at hB
        exact hA.symm.trans ((congrArg g (Subtype.ext (gluePt_eq_glueB (2 * n)))).trans hB)
      have h2 : hbits (ofNegBits n) = hbits (ofNatBits (n + 1)) := by
        let zA : ↥(carrier \ F₀) := ⟨glueA (2 * n + 1), glueA_mem_carrier _,
          fun ⟨w, hwS, hwEq⟩ ↦ hnot2 ((Subtype.ext hwEq : w = gluePt (2 * n + 1)) ▸ hwS)⟩
        let zB : ↥(carrier \ F₀) := ⟨glueB (2 * n + 1), glueB_mem_carrier _,
          fun ⟨w, hwS, hwEq⟩ ↦ hnot2 ((Subtype.ext (hwEq.trans
            (congrArg Subtype.val (gluePt_eq_glueB (2 * n + 1)).symm)) :
              w = gluePt (2 * n + 1)) ▸ hwS)⟩
        have hA := hagree zA
        have hB := hagree zB
        have hmod : (2 * n + 1) % 2 ≠ 0 := by omega
        have hdiv : (2 * n + 1) / 2 = n := by omega
        have h1' : horizToBits zA.val.1 = ofNegBits n := by
          simp only [zA, glueA, sectionAt, gluePairHoriz, hmod, ↓reduceIte, hdiv,
            Homeomorph.apply_symm_apply]
        have h2' : horizToBits zB.val.1 = ofNatBits (n + 1) := by
          simp only [zB, glueB, sectionAt, gluePairHoriz, hmod, ↓reduceIte, hdiv,
            Homeomorph.apply_symm_apply]
        rw [h1'] at hA; rw [h2'] at hB
        exact hA.symm.trans ((congrArg g (Subtype.ext (gluePt_eq_glueB (2 * n + 1)))).trans hB)
      change hbits (odomSucc (ofNatBits n)) = hbits (ofNatBits n)
      rw [← ofNatBits_succ]
      exact (h1.trans h2).symm
    have hsucc_all : ∀ b : ℕ → Bool, hbits (odomSucc b) = hbits b := fun b ↦
      hsucc_on.closure (hhbits_cont.comp (continuous_invNeg.comp continuous_invFlip))
        hhbits_cont (hdenseA b)
    have hnat_const : ∀ n : ℕ, hbits (ofNatBits n) = hbits (ofNatBits 0) := by
      intro n
      induction n with
      | zero => rfl
      | succ k ih => rw [ofNatBits_succ, hsucc_all, ih]
    have hbits_const : ∀ b : ℕ → Bool, hbits b = hbits (ofNatBits 0) := fun b ↦
      (show EqOn hbits (fun _ ↦ hbits (ofNatBits 0)) {x | ∃ n ≥ 0, x = ofNatBits n} from by
        rintro _ ⟨n, -, rfl⟩; exact hnat_const n).closure hhbits_cont continuous_const
        (dense_ofNatBits_ge 0 b)
    intro x y
    obtain ⟨zx, rfl⟩ := hlift_surj x
    obtain ⟨zy, rfl⟩ := hlift_surj y
    rw [hagree zx, hagree zy, hbits_const (horizToBits zx.val.1),
      hbits_const (horizToBits zy.val.1)]
  intro U hUcl
  by_cases hU : U.Nonempty
  · right
    obtain ⟨x, hx⟩ := hU
    ext y
    simp only [mem_univ, iff_true]
    have hEq := hconst U.boolIndicator ((continuous_boolIndicator_iff_isClopen U).mpr hUcl) y x
    exact (U.mem_iff_boolIndicator y).mpr (hEq.trans ((U.mem_iff_boolIndicator x).mp hx))
  · left
    exact Set.not_nonempty_iff_eq_empty.mp hU

/-- Finite deletions preserve a dense tail of glue labels and a dense set
of horizontal coordinates of surviving ports in every internal row. -/
theorem isPreconnected_compl_finite_odometerFan {F : Set OdometerFan} (hF : F.Finite) :
    IsPreconnected Fᶜ := by
  let : PerfectSpace Horizontal := Conj5CantorCenters.cantor_perfectSpace
  let F₀ := pinchMap ⁻¹' (Subtype.val '' F)
  have hF₀ : F₀.Finite :=
    (hF.image Subtype.val).preimage' fun y _ ↦ finite_preimage_pinchMap y
  let K (n : ℕ) := {k : ℕ | data.port (n, k) ∉ F₀}
  have hdense (n : ℕ) : Dense ((fun k ↦ data.coordinate (n, k)) '' K n) := by
    have hd : Dense (range fun k ↦ data.coordinate (n, k)) := data.dense_coordinate n
    refine (hd.sdiff_finite (hF₀.image Prod.fst)).mono ?_
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    exact ⟨k, fun h ↦ hk ⟨data.port (n, k), h, rfl⟩, rfl⟩
  have hfin : {m : ℕ | gluePt m ∈ F}.Finite := hF.preimage gluePt_injective.injOn
  obtain ⟨N, hN⟩ := hfin.bddAbove
  refine isPreconnected_compl_of_dense_half (A := Ici (N + 1)) (dense_ofNatBits_ge (N + 1))
    (K := K) (fun n _ ↦ hdense n) hF.countable ?_ (fun _ _ _ hk ↦ hk)
  intro n hn
  change N + 1 ≤ n at hn
  exact ⟨fun h ↦ (show N < 2 * n by omega).not_ge (hN h),
    fun h ↦ (show N < 2 * n + 1 by omega).not_ge (hN h)⟩

instance : Nontrivial OdometerFan :=
  ⟨⟨gluePt 0, gluePt 1, fun h ↦ by have := gluePt_injective h; omega⟩⟩

instance : ConnectedSpace OdometerFan where
  toPreconnectedSpace := preconnectedSpace_iff_univ.mpr (by
    have h := isPreconnected_compl_finite_odometerFan (F := ∅) finite_empty
    rwa [compl_empty] at h)
  toNonempty := ⟨gluePt 0⟩

theorem not_hasDispersionPoint_odometerFan : ¬HasDispersionPoint OdometerFan := by
  intro hd
  obtain ⟨p, hptd⟩ := hd.exists_point
  have hconn : IsPreconnected ({p}ᶜ : Set OdometerFan) :=
    isPreconnected_compl_finite_odometerFan (finite_singleton p)
  -- Pick two distinct glue points different from `p`:
  have hnt : ({p}ᶜ : Set OdometerFan).Nontrivial := by
    by_cases h0 : gluePt 0 = p
    · exact ⟨gluePt 1, fun h ↦ by have := gluePt_injective (h.trans h0.symm); omega,
        gluePt 2, fun h ↦ by have := gluePt_injective (h.trans h0.symm); omega,
        fun h ↦ by have := gluePt_injective h; omega⟩
    · by_cases h1 : gluePt 1 = p
      · exact ⟨gluePt 0, h0, gluePt 2,
          fun h ↦ by have := gluePt_injective (h.trans h1.symm); omega,
          fun h ↦ by have := gluePt_injective h; omega⟩
      · exact ⟨gluePt 0, h0, gluePt 1, h1, fun h ↦ by have := gluePt_injective h; omega⟩
  obtain ⟨x, hx, y, hy, hxy⟩ := hnt
  exact hxy (hptd _ Subset.rfl hconn hx hy)

/-! ## Compact-avoiding dispersion of `dispS1`, `dispS2`, and `dispSlice k` -/

/-- Helper: in any `T₁` space, if `A` and `B` are closed totally disconnected sets with finite
intersection, then `A ∪ B` is totally disconnected. -/
private theorem isTotallyDisconnected_union_of_closed_finite_inter {Y : Type*} [TopologicalSpace Y]
    [T1Space Y] {A B : Set Y} (hAc : IsClosed A) (hBc : IsClosed B)
    (hAtd : IsTotallyDisconnected A) (hBtd : IsTotallyDisconnected B)
    (hfin : (A ∩ B).Finite) : IsTotallyDisconnected (A ∪ B) := by
  intro M hMsub hMconn
  by_contra hnotSub
  have hMnt : M.Nontrivial := Set.not_subsingleton_iff.mp hnotSub
  have : PreconnectedSpace M := isPreconnected_iff_preconnectedSpace.mp hMconn
  have : Nontrivial M := Set.nontrivial_coe_sort.mpr hMnt
  let AM : Set M := Subtype.val ⁻¹' A
  let BM : Set M := Subtype.val ⁻¹' B
  have hAMc : IsClosed AM := hAc.preimage continuous_subtypeVal
  have hBMc : IsClosed BM := hBc.preimage continuous_subtypeVal
  have hcov : AM ∪ BM = Set.univ := by
    ext z; exact ⟨fun _ ↦ mem_univ _, fun _ ↦ hMsub z.property⟩
  have hAMtd : IsTotallyDisconnected AM := fun S hS hSc x hx y hy ↦
    Subtype.ext (hAtd (Subtype.val '' S) (image_subset_iff.mpr hS)
      (hSc.image Subtype.val continuous_subtypeVal.continuousOn) ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)
  have hBMtd : IsTotallyDisconnected BM := fun S hS hSc x hx y hy ↦
    Subtype.ext (hBtd (Subtype.val '' S) (image_subset_iff.mpr hS)
      (hSc.image Subtype.val continuous_subtypeVal.continuousOn) ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)
  have hABfin : (AM ∩ BM).Finite := hfin.preimage Subtype.val_injective.injOn
  -- In a connected nontrivial `T₁` space, `M` is infinite, so `(AM ∩ BM)ᶜ` is nonempty:
  have hMinf : Infinite M := by
    by_contra hfinM
    have : Finite M := not_infinite_iff_finite.mp hfinM
    have : DiscreteTopology M := Finite.instDiscreteTopology
    obtain ⟨x, y, hxy⟩ := exists_pair_ne M
    have hcl : IsClopen ({x} : Set M) := isClopen_discrete {x}
    rcases isClopen_iff.mp hcl with hempty | huniv
    · exact (Set.singleton_nonempty x).ne_empty hempty
    · exact hxy (Set.mem_singleton_iff.mp (huniv ▸ mem_univ y)).symm
  obtain ⟨z₀, hz₀⟩ := hABfin.infinite_compl.nonempty
  -- Helper: if `x ∈ AM \ BM`, derive a contradiction using minimal clopen trace on `AM ∩ BM`:
  have hkill : ∀ {P Q : Set M}, IsClosed P → IsClosed Q → P ∪ Q = Set.univ →
      IsTotallyDisconnected P → (P ∩ Q).Finite → ∀ z : M, z ∈ P → z ∉ Q → False := by
    intro P Q hPc hQc hPQ hPtd hPQfin z hzP hzQ
    let F : Set P := Subtype.val ⁻¹' (P ∩ Q)
    have hFfin : F.Finite := hPQfin.preimage Subtype.val_injective.injOn
    have hhit : ∀ U : Set P, IsClopen U → U.Nonempty → (U ∩ F).Nonempty := by
      intro U hUcl hUne
      by_contra hdisj
      rw [Set.not_nonempty_iff_eq_empty] at hdisj
      let V : Set M := Subtype.val '' U
      have hVc : IsClosed V :=
        (hPc.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed).mp hUcl.isClosed
      have hVo : IsOpen V := by
        obtain ⟨W, hWo, hWU⟩ := isOpen_induced_iff.mp hUcl.isOpen
        have hVeq : V = W ∩ Qᶜ := by
          ext w
          constructor
          · rintro ⟨u, huU, rfl⟩
            exact ⟨by rwa [← hWU] at huU, fun huQ ↦ by
              have : u ∈ U ∩ F := ⟨huU, u.property, huQ⟩
              rwa [hdisj] at this⟩
          · rintro ⟨hwW, hwQ⟩
            have hwP : w ∈ P := (hPQ ▸ mem_univ w : w ∈ P ∪ Q).resolve_right hwQ
            exact ⟨⟨w, hwP⟩, hWU ▸ hwW, rfl⟩
        rw [hVeq]; exact hWo.inter hQc.isOpen_compl
      have hVne : V.Nonempty := hUne.image Subtype.val
      have hVuniv : V = Set.univ := (isClopen_iff.mp ⟨hVc, hVo⟩).resolve_left hVne.ne_empty
      -- Then `M ⊆ P`, contradicting `P` totally disconnected and `M` nontrivial connected.
      obtain ⟨a, b, hab⟩ := exists_pair_ne M
      exact hab (hPtd Set.univ (fun w _ ↦ by
        obtain ⟨u, _, rfl⟩ := hVuniv ▸ mem_univ w; exact u.property) isPreconnected_univ
        (mem_univ a) (mem_univ b))
    -- Pick a clopen `U ⊆ P` with `(U \ F).Nonempty` minimizing `(U ∩ F).ncard`:
    classical
    let S : Set ℕ := {k | ∃ U : Set P, IsClopen U ∧ (U \ F).Nonempty ∧ (U ∩ F).ncard = k}
    have hSne : S.Nonempty := ⟨(Set.univ ∩ F).ncard, Set.univ, isClopen_univ,
      ⟨⟨z, hzP⟩, mem_univ _, fun h ↦ hzQ h.2⟩, rfl⟩
    let n₀ := Nat.find hSne
    obtain ⟨U, hUcl, hUFne, hUcard⟩ := Nat.find_spec hSne
    have hUnt : U.Nontrivial := by
      obtain ⟨a, haU, haNotF⟩ := hUFne
      obtain ⟨b, hbU, hbF⟩ := hhit U hUcl ⟨a, haU⟩
      exact ⟨a, haU, b, hbU, fun h ↦ haNotF (h ▸ hbF)⟩
    have hUconn : IsPreconnected U := by
      by_contra hnotConn
      have hnotSp : ¬PreconnectedSpace U := fun h ↦
        hnotConn (isPreconnected_iff_preconnectedSpace.mpr h)
      rw [preconnectedSpace_iff_clopen] at hnotSp
      push Not at hnotSp
      obtain ⟨V, hVcl, hVne, hVneU⟩ := hnotSp
      let U₁ : Set P := Subtype.val '' V
      let U₂ : Set P := Subtype.val '' Vᶜ
      have hU₁cl : IsClopen U₁ :=
        ⟨(hUcl.isClosed.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed).mp hVcl.isClosed,
          hUcl.isOpen.isOpenMap_subtypeVal V hVcl.isOpen⟩
      have hU₂cl : IsClopen U₂ :=
        ⟨(hUcl.isClosed.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed).mp
          hVcl.compl.isClosed,
          hUcl.isOpen.isOpenMap_subtypeVal Vᶜ hVcl.compl.isOpen⟩
      have hU₁ne : U₁.Nonempty := hVne.image Subtype.val
      have hU₂ne : U₂.Nonempty := (Set.nonempty_compl.mpr hVneU).image Subtype.val
      have hU₁sub : U₁ ⊆ U := by rintro _ ⟨u, _, rfl⟩; exact u.property
      have hU₂sub : U₂ ⊆ U := by rintro _ ⟨u, _, rfl⟩; exact u.property
      have hdisj12 : Disjoint U₁ U₂ := disjoint_left.mpr (by
        rintro _ ⟨u₁, h1, rfl⟩ ⟨u₂, h2, hEq⟩; exact h2 (Subtype.ext hEq ▸ h1))
      obtain ⟨a, haU, haNotF⟩ := hUFne
      by_cases haV : (⟨a, haU⟩ : U) ∈ V
      · obtain ⟨b, hb2, hbF⟩ := hhit U₂ hU₂cl hU₂ne
        have hss : U₁ ∩ F ⊂ U ∩ F := ⟨inter_subset_inter_left F hU₁sub, fun hsub ↦
          Set.disjoint_left.mp hdisj12 (hsub ⟨hU₂sub hb2, hbF⟩).1 hb2⟩
        have hlt : (U₁ ∩ F).ncard < n₀ := by
          change (U₁ ∩ F).ncard < Nat.find hSne
          rw [← hUcard]; exact Set.ncard_lt_ncard hss (hFfin.subset inter_subset_right)
        exact Nat.find_min hSne hlt ⟨U₁, hU₁cl, ⟨a, ⟨⟨a, haU⟩, haV, rfl⟩, haNotF⟩, rfl⟩
      · obtain ⟨b, hb1, hbF⟩ := hhit U₁ hU₁cl hU₁ne
        have hss : U₂ ∩ F ⊂ U ∩ F := ⟨inter_subset_inter_left F hU₂sub, fun hsub ↦
          Set.disjoint_left.mp hdisj12 hb1 (hsub ⟨hU₁sub hb1, hbF⟩).1⟩
        have hlt : (U₂ ∩ F).ncard < n₀ := by
          change (U₂ ∩ F).ncard < Nat.find hSne
          rw [← hUcard]; exact Set.ncard_lt_ncard hss (hFfin.subset inter_subset_right)
        exact Nat.find_min hSne hlt ⟨U₂, hU₂cl, ⟨a, ⟨⟨a, haU⟩, haV, rfl⟩, haNotF⟩, rfl⟩
    obtain ⟨a, ha, b, hb, hab⟩ := hUnt
    exact hab (Subtype.ext (hPtd (Subtype.val '' U) (by rintro _ ⟨u, _, rfl⟩; exact u.property)
      (hUconn.image Subtype.val continuous_subtypeVal.continuousOn) ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩))
  rcases (hcov ▸ mem_univ z₀ : z₀ ∈ AM ∪ BM) with hzA | hzB
  · exact hkill hAMc hBMc hcov hAMtd hABfin z₀ hzA (fun h ↦ hz₀ ⟨hzA, h⟩)
  · exact hkill hBMc hAMc (union_comm AM BM ▸ hcov) hBMtd (inter_comm AM BM ▸ hABfin) z₀ hzB
      (fun h ↦ hz₀ ⟨h, hzB⟩)

/-- A single horizontal fiber `{c} × ℝ ∩ carrier` maps to a closed totally disconnected subset of
`OdometerFan`. -/
private theorem verticalFiber_closed_td (c : Horizontal) :
    let F : Set OdometerFan := Subtype.val ⁻¹' (pinchMap '' (carrier ∩ {p : Ambient | p.1 = c}))
    IsClosed F ∧ IsTotallyDisconnected F := by
  intro F
  have hFcl : IsClosed F := by
    have hEq : F = Subtype.val ⁻¹' (pinchMap '' {p : Ambient | p.1 = c}) := by
      ext z
      constructor
      · rintro ⟨p, ⟨_, hp1⟩, hpEq⟩; exact ⟨p, hp1, hpEq⟩
      · rintro ⟨p, hp1, hpEq⟩
        obtain ⟨q, hqc, hqEq⟩ := z.property
        exact ⟨p, ⟨carrier_saturated hqc (hqEq.trans hpEq.symm), hp1⟩, hpEq⟩
    rw [hEq]
    exact (isClosedMap_pinchMap _ (isClosed_singleton.preimage continuous_fst)).preimage
      continuous_subtypeVal
  refine ⟨hFcl, ?_⟩
  -- `pinchMap` is injective on `{p | p.1 = c}` (since `gluePairHoriz m` has distinct endpoints!):
  let S : Set Ambient := carrier ∩ {p : Ambient | p.1 = c}
  have hinj : InjOn pinchMap S := by
    intro p hp q hq heq
    rcases (pinchMap_eq_iff p q).mp heq with rfl | ⟨m, (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)⟩
    · rfl
    · exact (gluePairHoriz_ne m (hp.2.trans hq.2.symm)).elim
    · exact (gluePairHoriz_ne m (hq.2.trans hp.2.symm)).elim
  -- In fact, `pinchMap` restricts to a homeomorphism from `S` onto `F`:
  intro M hMF hMconn
  let N : Set Ambient := S ∩ pinchMap ⁻¹' (Subtype.val '' M)
  have himg : pinchMap '' N = Subtype.val '' M := by
    ext y
    constructor
    · rintro ⟨p, ⟨_, hpM⟩, rfl⟩; exact hpM
    · rintro ⟨z, hzM, rfl⟩
      obtain ⟨p, hpS, hpEq⟩ := hMF hzM
      exact ⟨p, ⟨hpS, ⟨z, hzM, hpEq.symm⟩⟩, hpEq⟩
  have hNconn : IsPreconnected N := by
    rw [isPreconnected_iff_subset_of_disjoint_closed]
    intro K₁ K₂ hK₁c hK₂c hNsub hdisj
    have hK₁img : IsClosed (pinchMap '' (K₁ ∩ {p : Ambient | p.1 = c})) :=
      isClosedMap_pinchMap _ (hK₁c.inter (isClosed_singleton.preimage continuous_fst))
    have hK₂img : IsClosed (pinchMap '' (K₂ ∩ {p : Ambient | p.1 = c})) :=
      isClosedMap_pinchMap _ (hK₂c.inter (isClosed_singleton.preimage continuous_fst))
    have hMsub : Subtype.val '' M ⊆
        pinchMap '' (K₁ ∩ {p : Ambient | p.1 = c}) ∪
        pinchMap '' (K₂ ∩ {p : Ambient | p.1 = c}) := by
      rw [← himg]
      rintro _ ⟨p, hpN, rfl⟩
      rcases hNsub hpN with h1 | h2
      · exact Or.inl ⟨p, ⟨h1, hpN.1.2⟩, rfl⟩
      · exact Or.inr ⟨p, ⟨h2, hpN.1.2⟩, rfl⟩
    have hMdisj : Subtype.val '' M ∩
        (pinchMap '' (K₁ ∩ {p : Ambient | p.1 = c}) ∩
          pinchMap '' (K₂ ∩ {p : Ambient | p.1 = c})) = ∅ := by
      apply Set.eq_empty_of_subset_empty
      rintro y ⟨hyM, ⟨p₁, ⟨hp₁K, hp₁c⟩, rfl⟩, ⟨p₂, ⟨hp₂K, hp₂c⟩, hp₂Eq⟩⟩
      obtain ⟨z, hzM, hzEq⟩ := hyM
      obtain ⟨q, hqc, hqEq⟩ := z.property
      have hp₁S : p₁ ∈ S := ⟨carrier_saturated hqc (hqEq.trans hzEq), hp₁c⟩
      have hp₂S : p₂ ∈ S := ⟨carrier_saturated hqc (hqEq.trans (hzEq.trans hp₂Eq.symm)), hp₂c⟩
      have hp12 : p₁ = p₂ := hinj hp₁S hp₂S hp₂Eq.symm
      have hp₁N : p₁ ∈ N := ⟨hp₁S, ⟨z, hzM, hzEq⟩⟩
      have hbad : p₁ ∈ N ∩ (K₁ ∩ K₂) := ⟨hp₁N, hp₁K, hp12 ▸ hp₂K⟩
      exact Set.notMem_empty p₁ (hdisj ▸ hbad)
    rcases (isPreconnected_iff_subset_of_disjoint_closed.mp
      (hMconn.image Subtype.val continuous_subtypeVal.continuousOn)
      _ _ hK₁img hK₂img hMsub hMdisj) with h1 | h2
    · left
      intro p hpN
      have hpM : pinchMap p ∈ Subtype.val '' M := himg ▸ ⟨p, hpN, rfl⟩
      obtain ⟨q, ⟨hqK, hqc⟩, hqEq⟩ := h1 hpM
      have hqS : q ∈ S := ⟨carrier_saturated hpN.1.1 hqEq.symm, hqc⟩
      exact (hinj hqS hpN.1 hqEq) ▸ hqK
    · right
      intro p hpN
      have hpM : pinchMap p ∈ Subtype.val '' M := himg ▸ ⟨p, hpN, rfl⟩
      obtain ⟨q, ⟨hqK, hqc⟩, hqEq⟩ := h2 hpM
      have hqS : q ∈ S := ⟨carrier_saturated hpN.1.1 hqEq.symm, hqc⟩
      exact (hinj hqS hpN.1 hqEq) ▸ hqK
  have hNsub : N.Subsingleton :=
    data.isTotallyDisconnected_strip N
      (inter_subset_left.trans (inter_subset_left.trans carrier_subset_strip)) hNconn
  intro x hx y hy
  obtain ⟨px, hpxN, hpxEq⟩ := (show x.val ∈ pinchMap '' N from himg.symm ▸ ⟨x, hx, rfl⟩)
  obtain ⟨py, hpyN, hpyEq⟩ := (show y.val ∈ pinchMap '' N from himg.symm ▸ ⟨y, hy, rfl⟩)
  exact Subtype.ext (hpxEq.symm.trans ((congrArg pinchMap (hNsub hpxN hpyN)).trans hpyEq))

/-- Any finite union of vertical fibers in `OdometerFan` is closed and totally disconnected. -/
private theorem finite_verticalFibers_td (E : Finset Horizontal) :
    let F : Set OdometerFan :=
      Subtype.val ⁻¹' (pinchMap '' (carrier ∩ {p : Ambient | p.1 ∈ E}))
    IsClosed F ∧ IsTotallyDisconnected F := by
  classical
  induction E using Finset.induction_on with
  | empty =>
    refine ⟨?_, ?_⟩
    · convert isClosed_empty; ext z; simp
    · convert isTotallyDisconnected_empty; ext z; simp
  | insert c E hcE ih =>
    let Fc : Set OdometerFan :=
      Subtype.val ⁻¹' (pinchMap '' (carrier ∩ {p : Ambient | p.1 = c}))
    let FE : Set OdometerFan :=
      Subtype.val ⁻¹' (pinchMap '' (carrier ∩ {p : Ambient | p.1 ∈ E}))
    have hEq : (Subtype.val ⁻¹' (pinchMap '' (carrier ∩ {p : Ambient | p.1 ∈ insert c E})) :
        Set OdometerFan) = Fc ∪ FE := by
      ext z
      simp only [Fc, FE, mem_union, mem_preimage, mem_image, mem_inter_iff, Set.mem_ofPred_eq,
        Finset.mem_insert]
      constructor
      · rintro ⟨p, ⟨hpc, rfl | hpE⟩, hpEq⟩
        · exact Or.inl ⟨p, ⟨hpc, rfl⟩, hpEq⟩
        · exact Or.inr ⟨p, ⟨hpc, hpE⟩, hpEq⟩
      · rintro (⟨p, ⟨hpc, rfl⟩, hpEq⟩ | ⟨p, ⟨hpc, hpE⟩, hpEq⟩)
        · exact ⟨p, ⟨hpc, Or.inl rfl⟩, hpEq⟩
        · exact ⟨p, ⟨hpc, Or.inr hpE⟩, hpEq⟩
    rw [hEq]
    have hFc := verticalFiber_closed_td c
    refine ⟨hFc.1.union ih.1, isTotallyDisconnected_union_of_closed_finite_inter hFc.1 ih.1
      hFc.2 ih.2 ?_⟩
    -- `Fc ∩ FE` can only contain glue points `gluePt m` with one endpoint equal to `c`.
    -- For fixed `c : Horizontal`, at most 4 indices `m : ℕ` have an endpoint at `c`:
    have hfin_m : {m : ℕ | (gluePairHoriz m).1 = c ∨ (gluePairHoriz m).2 = c}.Finite := by
      let b := horizToBits c
      have hnat : {n : ℕ | ofNatBits n = b}.Finite := Set.Subsingleton.finite fun n₁ h1 n₂ h2 ↦ by
        have heq : ofNatBits n₁ = ofNatBits n₂ := h1.trans h2.symm
        apply Nat.eq_of_testBit_eq; intro i; exact congrFun heq i
      have hneg : {n : ℕ | ofNegBits n = b}.Finite := Set.Subsingleton.finite fun n₁ h1 n₂ h2 ↦ by
        have heq : ofNatBits n₁ = ofNatBits n₂ := by
          have := congrArg invFlip (h1.trans h2.symm)
          simpa only [ofNegBits, invFlip_invFlip] using this
        apply Nat.eq_of_testBit_eq; intro i; exact congrFun heq i
      have hsub : {m : ℕ | (gluePairHoriz m).1 = c ∨ (gluePairHoriz m).2 = c} ⊆
          ((fun n ↦ 2 * n) '' {n | ofNatBits n = b}) ∪
          ((fun n ↦ 2 * n) '' {n | ofNegBits n = b}) ∪
          ((fun n ↦ 2 * n + 1) '' {n | ofNegBits n = b}) ∪
          ((fun n ↦ 2 * (n - 1) + 1) '' {n | ofNatBits n = b}) := by
        intro m hm
        change (gluePairHoriz m).1 = c ∨ (gluePairHoriz m).2 = c at hm
        dsimp only [gluePairHoriz] at hm
        split_ifs at hm with hev
        · rcases hm with h1 | h2
          · left; left; left
            refine ⟨m / 2, ?_, by dsimp only; omega⟩
            exact (horizToBits.symm_apply_eq).mp h1
          · left; left; right
            refine ⟨m / 2, ?_, by dsimp only; omega⟩
            exact (horizToBits.symm_apply_eq).mp h2
        · rcases hm with h1 | h2
          · left; right
            refine ⟨m / 2, ?_, by dsimp only; omega⟩
            exact (horizToBits.symm_apply_eq).mp h1
          · right
            refine ⟨m / 2 + 1, ?_, by dsimp only; omega⟩
            exact (horizToBits.symm_apply_eq).mp h2
      exact ((((hnat.image _).union (hneg.image _)).union (hneg.image _)).union
        (hnat.image _)).subset hsub
    refine (hfin_m.image gluePt).subset fun z ⟨⟨p, ⟨_, hpc⟩, hpEq⟩, ⟨q, ⟨_, hqE⟩, hqEq⟩⟩ ↦ ?_
    have hpc' : p.1 = c := hpc
    have hpq : pinchMap p = pinchMap q := hpEq.trans hqEq.symm
    rcases (pinchMap_eq_iff p q).mp hpq with rfl | ⟨m, (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)⟩
    · exact (hcE (hpc' ▸ hqE)).elim
    · exact ⟨m, Or.inl hpc', Subtype.ext hpEq⟩
    · exact ⟨m, Or.inr hpc', Subtype.ext ((congrArg Subtype.val (gluePt_eq_glueB m)).trans hpEq)⟩

/-- Core dispersion criterion: if `g : (ℕ → Bool) → T` is continuous into a totally disconnected
space `T` with finite fibers, and `g` agrees on the horizontal endpoints of every glue point
outside `R ⊆ OdometerFan`, then `Rᶜ` is totally disconnected. -/
private theorem isTotallyDisconnected_compl_of_factor {T : Type*} [TopologicalSpace T]
    [TotallyDisconnectedSpace T] {R : Set OdometerFan}
    (g : (ℕ → Bool) → T) (hg : Continuous g) (hfib : ∀ t : T, (g ⁻¹' {t}).Finite)
    (hglue : ∀ m : ℕ, gluePt m ∉ R →
      g (horizToBits (gluePairHoriz m).1) = g (horizToBits (gluePairHoriz m).2)) :
    IsTotallyDisconnected Rᶜ := by
  let W : Set Ambient := carrier \ (pinchMap ⁻¹' (Subtype.val '' R))
  have hWsat : ∀ p q : Ambient, p ∈ W → pinchMap p = pinchMap q → q ∈ W := fun p q hp heq ↦
    ⟨carrier_saturated hp.1 heq, fun hqR ↦ hp.2 (by rwa [Set.mem_preimage, heq])⟩
  let h : Ambient → T := fun p ↦ g (horizToBits p.1)
  have hh_cont : Continuous h := hg.comp (horizToBits.continuous.comp continuous_fst)
  have hh_const : ∀ p q : Ambient, p ∈ W → q ∈ W → pinchMap p = pinchMap q → h p = h q := by
    intro p q hp _ heq
    rcases (pinchMap_eq_iff p q).mp heq with rfl | ⟨m, (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)⟩
    · rfl
    · exact hglue m fun hmR ↦ hp.2 ⟨gluePt m, hmR, rfl⟩
    · exact (hglue m fun hmR ↦ hp.2 ⟨gluePt m, hmR,
        congrArg Subtype.val (gluePt_eq_glueB m)⟩).symm
  -- Descend `h` to `G : Rᶜ → T` using closedness of `pinchMap` and saturation of `W`:
  have hsurj : ∀ z : ↥Rᶜ, ∃ p ∈ W, pinchMap p = z.val.val := fun z ↦ by
    obtain ⟨p, hpc, hpEq⟩ := z.val.property
    refine ⟨p, ⟨hpc, fun ⟨w, hwR, hwEq⟩ ↦ z.property ?_⟩, hpEq⟩
    exact (Subtype.ext (hwEq.trans hpEq) : w = z.val) ▸ hwR
  let G : ↥Rᶜ → T := fun z ↦ h (Classical.choose (hsurj z))
  have hG_cont : Continuous G := by
    rw [continuous_iff_isClosed]
    intro C hCc
    have hEq : G ⁻¹' C =
        (Subtype.val ∘ Subtype.val : ↥Rᶜ → ℝ × ℝ × ℝ) ⁻¹' (pinchMap '' (h ⁻¹' C)) := by
      ext z
      simp only [mem_preimage, Function.comp_apply]
      constructor
      · intro hz
        exact ⟨Classical.choose (hsurj z), hz, (Classical.choose_spec (hsurj z)).2⟩
      · rintro ⟨p, hpC, hpEq⟩
        have hsp := Classical.choose_spec (hsurj z)
        have hpW : p ∈ W := hWsat _ p hsp.1 (hsp.2.trans hpEq.symm)
        have hEqh : h (Classical.choose (hsurj z)) = h p :=
          hh_const _ p hsp.1 hpW (hsp.2.trans hpEq.symm)
        change h (Classical.choose (hsurj z)) ∈ C
        rwa [hEqh]
    rw [hEq]
    exact (isClosedMap_pinchMap _ (hCc.preimage hh_cont)).preimage
      (continuous_subtypeVal.comp continuous_subtypeVal)
  intro M hMR hMconn
  by_cases hMne : M.Nonempty
  · obtain ⟨z₀, hz₀M⟩ := hMne
    let M' : Set ↥Rᶜ := Subtype.val ⁻¹' M
    have hM'conn : IsPreconnected M' := by
      rw [← IsInducing.subtypeVal.isPreconnected_image]
      have himg : Subtype.val '' M' = M := image_preimage_eq_of_subset fun z hz ↦ ⟨⟨z, hMR hz⟩, rfl⟩
      rwa [himg]
    let t₀ : T := G ⟨z₀, hMR hz₀M⟩
    have hGt : ∀ z ∈ M', G z = t₀ := fun z hz ↦
      TotallyDisconnectedSpace.isTotallyDisconnected_univ (G '' M') (subset_univ _)
        (hM'conn.image G hG_cont.continuousOn) ⟨z, hz, rfl⟩ ⟨⟨z₀, hMR hz₀M⟩, hz₀M, rfl⟩
    let Efin : Set Horizontal := horizToBits ⁻¹' (g ⁻¹' {t₀})
    have hEfin : Efin.Finite := (hfib t₀).preimage horizToBits.injective.injOn
    let E : Finset Horizontal := hEfin.toFinset
    have hMsub : M ⊆ Subtype.val ⁻¹' (pinchMap '' (carrier ∩ {p : Ambient | p.1 ∈ E})) := by
      intro z hzM
      let p := Classical.choose (hsurj ⟨z, hMR hzM⟩)
      have hsp := Classical.choose_spec (hsurj ⟨z, hMR hzM⟩)
      refine ⟨p, ⟨hsp.1.1, hEfin.mem_toFinset.mpr (hGt ⟨z, hMR hzM⟩ hzM)⟩, hsp.2⟩
    exact (finite_verticalFibers_td E).2 M hMsub hMconn
  · rw [Set.not_nonempty_iff_eq_empty.mp hMne]; exact subsingleton_empty

/-- Helper: upgrading a base factor `g₀ : (ℕ → Bool) → (ℕ → Bool)` (with finite fibers) to also
respect finitely many restored glue points `F_idx : Finset ℕ`. -/
private theorem isTotallyDisconnected_compl_sdiff_compact_of_base
    {S K : Set OdometerFan} (hS : S ⊆ allGlue) (hKc : IsCompact K)
    (g₀ : (ℕ → Bool) → (ℕ → Bool)) (hg₀ : Continuous g₀)
    (hfib₀ : ∀ w : ℕ → Bool, (g₀ ⁻¹' {w}).Finite)
    (hglue₀ : ∀ m : ℕ, gluePt m ∉ S →
      g₀ (horizToBits (gluePairHoriz m).1) = g₀ (horizToBits (gluePairHoriz m).2)) :
    IsTotallyDisconnected (S \ K)ᶜ := by
  classical
  -- Since `S` is closed discrete and `K` is compact, `S ∩ K` is finite.
  have hScl := isClosed_and_isDiscrete_of_subset_allGlue hS
  have hSK_fin : (S ∩ K).Finite := by
    have hcomp : IsCompact (S ∩ K) := hKc.inter_left hScl.1
    have hdisc : IsDiscrete (S ∩ K) := hScl.2.1.mono inter_subset_left
    have : CompactSpace ↥(S ∩ K) := isCompact_iff_compactSpace.mp hcomp
    have : DiscreteTopology ↥(S ∩ K) := isDiscrete_iff_discreteTopology.mp hdisc
    exact Set.finite_coe_iff.mp finite_of_compact_of_discrete
  have hIdx_fin : {m : ℕ | gluePt m ∈ S ∩ K}.Finite := hSK_fin.preimage gluePt_injective.injOn
  let L : Finset ((ℕ → Bool) × (ℕ → Bool)) :=
    hIdx_fin.toFinset.image fun m ↦
      (g₀ (horizToBits (gluePairHoriz m).1), g₀ (horizToBits (gluePairHoriz m).2))
  let q := Quotient.mk (finitePairSetoid L)
  have hTD : TotallyDisconnectedSpace (Quotient (finitePairSetoid L)) :=
    totallyDisconnectedSpace_finitePairQuot L
  refine @isTotallyDisconnected_compl_of_factor _ _ hTD (S \ K) (q ∘ g₀)
    (continuous_quot_mk.comp hg₀) ?_ ?_
  · intro t
    have hqfin : (q ⁻¹' {t}).Finite := finite_preimage_finitePairQuot L t
    have hEq : (q ∘ g₀) ⁻¹' {t} = ⋃ w ∈ (q ⁻¹' {t}), g₀ ⁻¹' {w} := by ext x; simp
    rw [hEq]
    exact hqfin.biUnion fun w _ ↦ hfib₀ w
  · intro m hmNot
    by_cases hmS : gluePt m ∈ S
    · have hmK : gluePt m ∈ K := by
        by_contra hnotK; exact hmNot ⟨hmS, hnotK⟩
      have hmL : (g₀ (horizToBits (gluePairHoriz m).1),
          g₀ (horizToBits (gluePairHoriz m).2)) ∈ L :=
        Finset.mem_image.mpr ⟨m, hIdx_fin.mem_toFinset.mpr ⟨hmS, hmK⟩, rfl⟩
      exact Quotient.sound (Relation.EqvGen.rel _ _ hmL)
    · exact congrArg q (hglue₀ m hmS)

/-- **Compact-Avoiding Dispersion for `dispS1`:**
for every compact `K ⊆ OdometerFan`, `(dispS1 \ K)ᶜ` is totally disconnected (and `dispS1 \ K`
remains closed, discrete, and countable by `isClosed_and_isDiscrete_of_subset_allGlue`). -/
theorem isTotallyDisconnected_compl_dispS1_sdiff_compact {K : Set OdometerFan} (hK : IsCompact K) :
    IsTotallyDisconnected (dispS1 \ K)ᶜ := by
  refine isTotallyDisconnected_compl_sdiff_compact_of_base
    (fun _ ⟨n, h⟩ ↦ ⟨2 * n, h.symm⟩) hK canonNeg continuous_canonNeg finite_preimage_canonNeg ?_
  intro m hm
  by_cases hev : m % 2 = 0
  · exfalso; exact hm ⟨m / 2, by congr 1; omega⟩
  · simp only [gluePairHoriz, hev, ↓reduceIte, Homeomorph.apply_symm_apply]
    rw [ofNatBits_succ, odomSucc, ofNegBits, canonNeg_invNeg]

/-- **Compact-Avoiding Dispersion for `dispS2`:**
for every compact `K ⊆ OdometerFan`, `(dispS2 \ K)ᶜ` is totally disconnected (and `dispS2 \ K`
remains closed, discrete, and countable by `isClosed_and_isDiscrete_of_subset_allGlue`). -/
theorem isTotallyDisconnected_compl_dispS2_sdiff_compact {K : Set OdometerFan} (hK : IsCompact K) :
    IsTotallyDisconnected (dispS2 \ K)ᶜ := by
  refine isTotallyDisconnected_compl_sdiff_compact_of_base
    (fun _ ⟨n, h⟩ ↦ ⟨2 * n + 1, h.symm⟩) hK canonFlip continuous_canonFlip
    finite_preimage_canonFlip ?_
  intro m hm
  by_cases hev : m % 2 = 0
  · simp only [gluePairHoriz, hev, ↓reduceIte, Homeomorph.apply_symm_apply, ofNegBits,
      canonFlip_invFlip]
  · exfalso; exact hm ⟨m / 2, by congr 1; omega⟩

/-- **Compact-Avoiding Dispersion for Every Slice `dispSlice k`:**
for every `k : ℕ` and every compact `K ⊆ OdometerFan`, `(dispSlice k \ K)ᶜ` is totally
disconnected (and `dispSlice k \ K` remains closed, discrete, and countable by
`isClosed_and_isDiscrete_of_subset_allGlue`). -/
theorem isTotallyDisconnected_compl_dispSlice_sdiff_compact (k : ℕ)
    {K : Set OdometerFan} (hK : IsCompact K) :
    IsTotallyDisconnected (dispSlice k \ K)ᶜ := by
  refine isTotallyDisconnected_compl_sdiff_compact_of_base
    (fun _ ⟨n, _, h⟩ ↦ ⟨2 * n + 1, h.symm⟩) hK (barrierMap k) (continuous_barrierMap k)
    (finite_preimage_barrierMap k) ?_
  intro m hm
  by_cases hev : m % 2 = 0
  · simp only [gluePairHoriz, hev, ↓reduceIte, Homeomorph.apply_symm_apply, ofNegBits,
      barrierMap_invFlip]
  · simp only [gluePairHoriz, hev, ↓reduceIte, Homeomorph.apply_symm_apply]
    have hnot : ¬((∀ i < k, ofNatBits (m / 2 + 1) i = false) ∧
        ofNatBits (m / 2 + 1) k = true) := by
      rintro ⟨hlow, hk⟩
      apply hm
      refine ⟨m / 2, ?_, by congr 1; omega⟩
      -- `(m / 2 + 1) % 2^(k+1) = 2^k` from its first `k + 1` bits.
      have hmod_lt : (m / 2 + 1) % 2 ^ (k + 1) < 2 ^ (k + 1) := Nat.mod_lt _ (by positivity)
      apply Nat.eq_of_testBit_eq
      intro i
      by_cases hi : i < k + 1
      · rw [Nat.testBit_mod_two_pow, decide_eq_true hi, Bool.true_and, Nat.testBit_two_pow]
        rcases lt_or_eq_of_le (Nat.lt_succ_iff.mp hi) with hlt | rfl
        · rw [decide_eq_false (ne_of_gt hlt)]; exact hlow i hlt
        · simp only [decide_true]; exact hk
      · rw [testBit_eq_false_of_lt (lt_of_lt_of_le hmod_lt (Nat.pow_le_pow_right (by norm_num)
          (Nat.le_of_not_lt hi))),
          testBit_eq_false_of_lt (lt_of_lt_of_le (Nat.pow_lt_pow_right (by norm_num)
            (Nat.lt_succ_self k)) (Nat.pow_le_pow_right (by norm_num) (Nat.le_of_not_lt hi)))]
    have hneg_eq : ofNegBits (m / 2) = invNeg (ofNatBits (m / 2 + 1)) := by
      rw [ofNatBits_succ, odomSucc, invNeg_invNeg]; rfl
    rw [hneg_eq, barrierMap_invNeg_of_not_val k _ hnot]

theorem isTotallyDisconnected_compl_dispS1 : IsTotallyDisconnected dispS1ᶜ := by
  simpa only [sdiff_empty] using isTotallyDisconnected_compl_dispS1_sdiff_compact isCompact_empty

theorem isTotallyDisconnected_compl_dispS2 : IsTotallyDisconnected dispS2ᶜ := by
  simpa only [sdiff_empty] using isTotallyDisconnected_compl_dispS2_sdiff_compact isCompact_empty

theorem isTotallyDisconnected_compl_dispSlice (k : ℕ) : IsTotallyDisconnected (dispSlice k)ᶜ := by
  simpa only [sdiff_empty] using
    isTotallyDisconnected_compl_dispSlice_sdiff_compact k isCompact_empty

/-- Every compact subset of `OdometerFan` is totally disconnected. -/
theorem isTotallyDisconnected_of_isCompact_odometerFan {K : Set OdometerFan} (hK : IsCompact K) :
    IsTotallyDisconnected K := fun M hMK hMconn ↦
  isTotallyDisconnected_compl_dispS1_sdiff_compact hK M
    (hMK.trans fun _ hxK hx ↦ hx.2 hxK) hMconn

/-- `OdometerFan` is locally totally disconnected (`dispS1ᶜ ∪ dispS2ᶜ = univ`). -/
theorem locallyTotallyDisconnected_odometerFan (x : OdometerFan) :
    ∃ U : Set OdometerFan, IsOpen U ∧ x ∈ U ∧ IsTotallyDisconnected U := by
  by_cases hx : x ∈ dispS1
  · refine ⟨dispS2ᶜ, dispS2_closed_discrete.1.isOpen_compl,
      fun h2 ↦ Set.disjoint_left.mp disjoint_dispS1_dispS2 hx h2,
      isTotallyDisconnected_compl_dispS2⟩
  · exact ⟨dispS1ᶜ, dispS1_closed_discrete.1.isOpen_compl, hx,
      isTotallyDisconnected_compl_dispS1⟩

/-- `OdometerFan` is nowhere locally compact: no point admits a compact neighborhood. -/
theorem not_exists_compact_nhds_odometerFan (x : OdometerFan) (K : Set OdometerFan)
    (hK : IsCompact K) : K ∉ 𝓝 x := by
  intro hKnhds
  obtain ⟨U, hUK, hUo, hxU⟩ := _root_.mem_nhds_iff.mp hKnhds
  have hKtd : IsTotallyDisconnected K := isTotallyDisconnected_of_isCompact_odometerFan hK
  let : CompactSpace K := isCompact_iff_compactSpace.mp hK
  let : TotallyDisconnectedSpace K := totallyDisconnectedSpace_subtype_iff.mpr hKtd
  let U_K : Set K := Subtype.val ⁻¹' U
  obtain ⟨W, hWclop, hxW, hWU⟩ := exists_isClopen_mem_of_isOpen
    (hUo.preimage continuous_subtypeVal) (show (⟨x, hUK hxU⟩ : K) ∈ U_K from hxU)
  let V : Set OdometerFan := Subtype.val '' W
  have hVcl : IsClosed V :=
    hK.isClosed.isClosedEmbedding_subtypeVal.isClosed_iff_image_isClosed.mp hWclop.isClosed
  have hVop : IsOpen V := by
    obtain ⟨G, hGo, hGW⟩ := isOpen_induced_iff.mp hWclop.isOpen
    have hVG : V = G ∩ U := by
      ext z
      constructor
      · rintro ⟨w, hwW, rfl⟩
        exact ⟨by rw [← hGW] at hwW; exact hwW, hWU hwW⟩
      · rintro ⟨hzG, hzU⟩
        refine ⟨⟨z, hUK hzU⟩, ?_, rfl⟩
        rw [← hGW]; exact hzG
    rw [hVG]
    exact hGo.inter hUo
  have hVuniv : V = Set.univ := IsClopen.eq_univ ⟨hVcl, hVop⟩ ⟨x, ⟨x, hUK hxU⟩, hxW, rfl⟩
  have hKuniv : K = Set.univ := Set.eq_univ_of_univ_subset (hVuniv ▸ Subtype.coe_image_subset K W)
  obtain ⟨a, b, hab⟩ := exists_pair_ne OdometerFan
  exact hab (hKtd Set.univ (by rw [hKuniv]) isPreconnected_univ (mem_univ a) (mem_univ b))

/-- `OdometerFan` admits continuous unbounded `ℝ`-surjection and dense `(ℕ → ℝ)`-map acting on
every nondegenerate connected subset (and on `OdometerFan` itself). -/
theorem exists_unbounded_and_dense_maps_odometerFan :
    (∃ f : OdometerFan → ℝ, Continuous f ∧ Set.range f = Set.univ ∧
      ∀ M : Set OdometerFan, IsPreconnected M → M.Nontrivial → f '' M = Set.univ) ∧
    (∃ F : OdometerFan → (ℕ → ℝ), Continuous F ∧ Dense (Set.range F) ∧
      ∀ M : Set OdometerFan, IsPreconnected M → M.Nontrivial → Dense (F '' M)) := by
  classical
  let Z : Set OdometerFan := ⋃ n, dispSlice n
  have hsub : Z ⊆ allGlue := iUnion_subset fun _ _ ⟨n, _, h⟩ ↦ ⟨2 * n + 1, h.symm⟩
  obtain ⟨hUnion_cl, hUnion_dis, _⟩ := isClosed_and_isDiscrete_of_subset_allGlue hsub
  have hidx : ∀ z : Z, ∃ n, z.val ∈ dispSlice n := fun z ↦ Set.mem_iUnion.mp z.property
  let idx (z : Z) : ℕ := Classical.choose (hidx z)
  have hidx_mem : ∀ z : Z, z.val ∈ dispSlice (idx z) := fun z ↦ Classical.choose_spec (hidx z)
  have hidx_eq : ∀ {z : Z} {n : ℕ}, z.val ∈ dispSlice n → idx z = n := fun {z n} hzn ↦ by
    by_contra hne
    exact Set.disjoint_left.mp (pairwise_disjoint_dispSlice hne) (hidx_mem z) hzn
  have hidx_cont : Continuous idx := by
    let : DiscreteTopology Z := isDiscrete_iff_discreteTopology.mp hUnion_dis
    exact continuous_of_discreteTopology
  have hit (M : Set OdometerFan) (hMc : IsPreconnected M) (hMnt : M.Nontrivial) (n : ℕ) :
      (M ∩ dispSlice n).Nonempty := by
    by_contra hEmpty
    obtain ⟨a, ha, b, hb, hab⟩ := hMnt
    exact hab (isTotallyDisconnected_compl_dispSlice n M
      (fun z hzM hzn ↦ hEmpty ⟨z, hzM, hzn⟩) hMc ha hb)
  -- Part 1: unbounded `f : OdometerFan → ℝ`:
  let g₁ : C(Z, ℝ) :=
    ⟨fun z ↦ if idx z % 2 = 0 then (idx z : ℝ) else -(idx z : ℝ),
      (continuous_of_discreteTopology (f := fun n : ℕ ↦
        if n % 2 = 0 then (n : ℝ) else -(n : ℝ))).comp hidx_cont⟩
  obtain ⟨fC, hfC⟩ := g₁.exists_restrict_eq hUnion_cl
  have hfonto : ∀ M : Set OdometerFan, IsPreconnected M → M.Nontrivial → fC '' M = Set.univ := by
    intro M hMc hMnt
    have hMhit := hit M hMc hMnt
    have hMconn : IsPreconnected (fC '' M) := hMc.image fC fC.continuous.continuousOn
    ext r
    simp only [mem_univ, iff_true]
    obtain ⟨k, hk⟩ := exists_nat_gt |r|
    obtain ⟨x, hxM, hxD⟩ := hMhit (2 * k)
    obtain ⟨y, hyM, hyD⟩ := hMhit (2 * k + 1)
    have hfx : fC x = (2 * k : ℝ) := by
      have hxZ : x ∈ Z := Set.mem_iUnion.mpr ⟨2 * k, hxD⟩
      have h1 := congrArg (fun φ : C(Z, ℝ) ↦ φ ⟨x, hxZ⟩) hfC
      have hix : idx ⟨x, hxZ⟩ = 2 * k := hidx_eq (z := ⟨x, hxZ⟩) hxD
      simp only [ContinuousMap.restrict_apply, g₁, ContinuousMap.coe_mk, hix,
        Nat.mul_mod_right, ↓reduceIte, Nat.cast_mul, Nat.cast_ofNat] at h1
      exact h1
    have hfy : fC y = -((2 * k + 1 : ℕ) : ℝ) := by
      have hyZ : y ∈ Z := Set.mem_iUnion.mpr ⟨2 * k + 1, hyD⟩
      have h1 := congrArg (fun φ : C(Z, ℝ) ↦ φ ⟨y, hyZ⟩) hfC
      have hiy : idx ⟨y, hyZ⟩ = 2 * k + 1 := hidx_eq (z := ⟨y, hyZ⟩) hyD
      simp only [ContinuousMap.restrict_apply, g₁, ContinuousMap.coe_mk, hiy,
        show (2 * k + 1) % 2 ≠ 0 by omega, ↓reduceIte] at h1
      exact h1
    have hr_le : r ≤ fC x := by rw [hfx]; linarith [(abs_le.mp (le_of_lt hk)).2]
    have hfy_le : fC y ≤ r := by
      rw [hfy]; push_cast; linarith [(abs_le.mp (le_of_lt hk)).1]
    exact hMconn.Icc_subset ⟨y, hyM, rfl⟩ ⟨x, hxM, rfl⟩ ⟨hfy_le, hr_le⟩
  -- Part 2: dense `F : OdometerFan → (ℕ → ℝ)`:
  obtain ⟨seq, hseq_dense⟩ := TopologicalSpace.exists_dense_seq (ℕ → ℝ)
  let g₂ : C(Z, ℕ → ℝ) := ⟨fun z ↦ seq (idx z), continuous_of_discreteTopology.comp hidx_cont⟩
  obtain ⟨FC, hFC⟩ := g₂.exists_restrict_eq hUnion_cl
  have hFdense : ∀ M : Set OdometerFan, IsPreconnected M → M.Nontrivial → Dense (FC '' M) := by
    intro M hMc hMnt
    have hMhit := hit M hMc hMnt
    have hsub : range seq ⊆ FC '' M := by
      rintro _ ⟨n, rfl⟩
      obtain ⟨x, hxM, hxD⟩ := hMhit n
      have hxZ : x ∈ Z := Set.mem_iUnion.mpr ⟨n, hxD⟩
      have h1 := congrArg (fun φ : C(Z, ℕ → ℝ) ↦ φ ⟨x, hxZ⟩) hFC
      have hix : idx ⟨x, hxZ⟩ = n := hidx_eq (z := ⟨x, hxZ⟩) hxD
      simp only [ContinuousMap.restrict_apply, g₂, ContinuousMap.coe_mk, hix] at h1
      exact ⟨x, hxM, h1⟩
    exact hseq_dense.mono hsub
  refine ⟨⟨fC, fC.continuous,
      by rw [← image_univ]; exact hfonto univ isPreconnected_univ nontrivial_univ, hfonto⟩,
    ⟨FC, FC.continuous,
      by rw [← image_univ]; exact hFdense univ isPreconnected_univ nontrivial_univ, hFdense⟩⟩

/-! ## `OdometerFan` is not biconnected (`¬BiconnectedSpace OdometerFan`) -/

private theorem exists_two_dense_subsequences {X : Type*} [TopologicalSpace X] [T1Space X]
    [SecondCountableTopology X] [PerfectSpace X] [Nonempty X] (u : ℕ → X)
    (hu_dense : Dense (range u)) :
    ∃ K₁ K₂ : Set ℕ, Disjoint K₁ K₂ ∧ Dense (u '' K₁) ∧ Dense (u '' K₂) := by
  classical
  obtain ⟨ℬ, hℬc, _, hℬ⟩ := TopologicalSpace.exists_countable_basis X
  let Nℬ := {U : Set X // U ∈ ℬ ∧ U.Nonempty}
  have : Countable Nℬ :=
    (hℬc.mono (s₁ := {U : Set X | U ∈ ℬ ∧ U.Nonempty}) fun _ h ↦ h.1).to_subtype
  have : Nonempty Nℬ := by
    obtain ⟨U, hUℬ, hxU, _⟩ := hℬ.mem_nhds_iff.mp
      (isOpen_univ.mem_nhds (mem_univ (Classical.arbitrary X)))
    exact ⟨⟨U, hUℬ, _, hxU⟩⟩
  obtain ⟨enum, henum⟩ := exists_surjective_nat Nℬ
  have hstep : ∀ (r : ℕ) (S : Finset ℕ),
      ∃ p : ℕ × ℕ, p.1 ∉ S ∧ p.2 ∉ S ∧ p.1 ≠ p.2 ∧
        u p.1 ∈ (enum r).val ∧ u p.2 ∈ (enum r).val := fun r S ↦ by
    have hUo : IsOpen (enum r).val := hℬ.isOpen (enum r).property.1
    have hUne : (enum r).val.Nonempty := (enum r).property.2
    obtain ⟨_, ⟨⟨a, rfl⟩, haS⟩, haU⟩ :=
      (hu_dense.sdiff_finite (S.finite_toSet.image u)).exists_mem_open hUo hUne
    obtain ⟨_, ⟨⟨b, rfl⟩, hbS⟩, hbU⟩ :=
      (hu_dense.sdiff_finite ((insert a S).finite_toSet.image u)).exists_mem_open hUo hUne
    refine ⟨(a, b), fun h ↦ haS ⟨a, h, rfl⟩,
      fun h ↦ hbS ⟨b, Finset.mem_insert_of_mem h, rfl⟩,
      fun h ↦ hbS ⟨a, Finset.mem_insert_self a S, congrArg u h⟩, haU, hbU⟩
  let recPair : ℕ → ℕ × ℕ × Finset ℕ := fun r ↦ Nat.rec
    (let p := (hstep 0 ∅).choose; (p.1, p.2, {p.1, p.2}))
    (fun k prev ↦ let p := (hstep (k + 1) prev.2.2).choose
      (p.1, p.2, insert p.1 (insert p.2 prev.2.2))) r
  have hrec_spec : ∀ r, (recPair r).1 ≠ (recPair r).2.1 ∧
      u (recPair r).1 ∈ (enum r).val ∧ u (recPair r).2.1 ∈ (enum r).val ∧
      (∀ k < r, (recPair r).1 ∉ (recPair k).2.2 ∧ (recPair r).2.1 ∉ (recPair k).2.2) := by
    have hmono : ∀ a b, a ≤ b → (recPair a).2.2 ⊆ (recPair b).2.2 := by
      intro a b hab
      induction b, hab using Nat.le_induction with
      | base => exact Finset.Subset.rfl
      | succ k _ ih =>
        intro x hx
        exact Finset.mem_insert_of_mem (Finset.mem_insert_of_mem (ih hx))
    intro r
    cases r with
    | zero =>
      have hs := (hstep 0 ∅).choose_spec
      exact ⟨hs.2.2.1, hs.2.2.2.1, hs.2.2.2.2, fun k hk ↦ (Nat.not_lt_zero k hk).elim⟩
    | succ m =>
      have hs := (hstep (m + 1) (recPair m).2.2).choose_spec
      refine ⟨hs.2.2.1, hs.2.2.2.1, hs.2.2.2.2, fun k hk ↦ ?_⟩
      have hsub := hmono k m (Nat.lt_succ_iff.mp hk)
      exact ⟨fun h ↦ hs.1 (hsub h), fun h ↦ hs.2.1 (hsub h)⟩
  have hmem_self : ∀ r, (recPair r).1 ∈ (recPair r).2.2 ∧ (recPair r).2.1 ∈ (recPair r).2.2 := by
    intro r
    cases r with
    | zero => simp [recPair]
    | succ m =>
      exact ⟨Finset.mem_insert_self _ _, Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)⟩
  let K₁ : Set ℕ := range (fun r ↦ (recPair r).1)
  let K₂ : Set ℕ := range (fun r ↦ (recPair r).2.1)
  refine ⟨K₁, K₂, ?_, ?_, ?_⟩
  · rw [Set.disjoint_left]
    rintro _ ⟨i, rfl⟩ ⟨j, hj⟩
    have hj' : (recPair j).2.1 = (recPair i).1 := hj
    rcases lt_trichotomy i j with hlt | rfl | hgt
    · exact ((hrec_spec j).2.2.2 i hlt).2 (hj' ▸ (hmem_self i).1)
    · exact (hrec_spec i).1 hj'.symm
    · exact ((hrec_spec i).2.2.2 j hgt).1 (hj'.symm ▸ (hmem_self j).2)
  · apply dense_iff_inter_open.mpr
    intro V hV hne
    obtain ⟨x, hx⟩ := hne
    obtain ⟨U, hUℬ, hxU, hUV⟩ := hℬ.exists_subset_of_mem_open hx hV
    obtain ⟨r, hr⟩ := henum ⟨U, hUℬ, x, hxU⟩
    exact ⟨u (recPair r).1, hUV (by simpa [hr] using (hrec_spec r).2.1),
      ⟨(recPair r).1, ⟨r, rfl⟩, rfl⟩⟩
  · apply dense_iff_inter_open.mpr
    intro V hV hne
    obtain ⟨x, hx⟩ := hne
    obtain ⟨U, hUℬ, hxU, hUV⟩ := hℬ.exists_subset_of_mem_open hx hV
    obtain ⟨r, hr⟩ := henum ⟨U, hUℬ, x, hxU⟩
    exact ⟨u (recPair r).2.1, hUV (by simpa [hr] using (hrec_spec r).2.2.1),
      ⟨(recPair r).2.1, ⟨r, rfl⟩, rfl⟩⟩

private theorem pinchMap_port_ne_glue (n k m : ℕ) :
    pinchMap (data.port (n, k)) ≠ (gluePt m).val := by
  intro hEq
  rcases (pinchMap_eq_iff (data.port (n, k)) (glueA m)).mp hEq with
    h | ⟨r, ⟨h, _⟩ | ⟨h, _⟩⟩
  · exact sectionAt_notMem_row (glueLevel_spec m).2.2 _ n (h ▸ data.port_mem_row (n, k))
  · exact sectionAt_notMem_row (glueLevel_spec r).2.2 _ n (h ▸ data.port_mem_row (n, k))
  · exact sectionAt_notMem_row (glueLevel_spec r).2.2 _ n (h ▸ data.port_mem_row (n, k))

private theorem pinchMap_port_injective {n₁ k₁ n₂ k₂ : ℕ}
    (h : pinchMap (data.port (n₁, k₁)) = pinchMap (data.port (n₂, k₂))) :
    n₁ = n₂ ∧ k₁ = k₂ := by
  rcases (pinchMap_eq_iff _ _).mp h with hEq | ⟨r, ⟨hA, _⟩ | ⟨hB, _⟩⟩
  · have hc : data.coordinate (n₁, k₁) = data.coordinate (n₂, k₂) := congrArg Prod.fst hEq
    exact Prod.mk.inj (data.coordinate_injective hc)
  · exact (sectionAt_notMem_row (glueLevel_spec r).2.2 _ n₁ (hA ▸ data.port_mem_row (n₁, k₁))).elim
  · exact (sectionAt_notMem_row (glueLevel_spec r).2.2 _ n₁ (hB ▸ data.port_mem_row (n₁, k₁))).elim

/-- Two disjoint countable sets each protect connectedness against any countable
deletion disjoint from that set. Each contains at least two points. -/
theorem exists_disjoint_countable_cut_supports :
    ∃ S T : Set OdometerFan, S.Countable ∧ T.Countable ∧ S.Nontrivial ∧ T.Nontrivial ∧
      Disjoint S T ∧ ∀ A : Set OdometerFan, A.Countable →
        (Disjoint A S ∨ Disjoint A T) → IsPreconnected Aᶜ := by
  let : PerfectSpace Horizontal := Conj5CantorCenters.cantor_perfectSpace
  let : Nonempty Horizontal := ⟨horizToBits.symm (ofNatBits 0)⟩
  let u : ℕ → Horizontal := horizToBits.symm ∘ ofNatBits
  have hNat : DenseRange ofNatBits := by
    refine (dense_ofNatBits_ge 0).mono fun b hb ↦ ?_
    obtain ⟨n, _, hn⟩ := (show ∃ n : ℕ, n ≥ 0 ∧ b = ofNatBits n from hb)
    exact ⟨n, hn.symm⟩
  have hu : DenseRange u :=
    horizToBits.symm.surjective.denseRange.comp hNat horizToBits.symm.continuous
  obtain ⟨A₁, A₂, hAdisj, hA₁, hA₂⟩ := exists_two_dense_subsequences u hu
  have hbits {A : Set ℕ} (hA : Dense (u '' A)) :
      Dense {b : ℕ → Bool | ∃ n ∈ A, b = ofNatBits n} := by
    apply (horizToBits.surjective.denseRange.dense_image horizToBits.continuous hA).mono
    rintro _ ⟨c, ⟨n, hn, rfl⟩, rfl⟩
    exact ⟨n, hn, horizToBits.apply_symm_apply _⟩
  have hK : ∀ n : ℕ, ∃ K₁ K₂ : Set ℕ, Disjoint K₁ K₂ ∧
      Dense ((fun k ↦ data.coordinate (n, k)) '' K₁) ∧
      Dense ((fun k ↦ data.coordinate (n, k)) '' K₂) := fun n ↦
    exists_two_dense_subsequences (fun k ↦ data.coordinate (n, k)) (data.dense_coordinate n)
  choose K₁ K₂ hKdisj hK₁ hK₂ using hK
  let G (A : Set ℕ) : Set OdometerFan :=
    {z | ∃ n ∈ A, z = gluePt (2 * n) ∨ z = gluePt (2 * n + 1)}
  let P (K : ℕ → Set ℕ) : Set OdometerFan :=
    {z | ∃ n : ℕ, n ≠ 0 ∧ ∃ k ∈ K n, z.val = pinchMap (data.port (n, k))}
  let support (A : Set ℕ) (K : ℕ → Set ℕ) := G A ∪ P K
  have countable (A : Set ℕ) (K : ℕ → Set ℕ) : (support A K).Countable := by
    apply ((countable_range gluePt).union
      ((countable_range (fun p : ℕ × ℕ ↦ pinchMap (data.port p))).preimage
        Subtype.val_injective)).mono
    rintro z (⟨n, _, rfl | rfl⟩ | ⟨n, _, k, _, h⟩)
    · exact Or.inl ⟨2 * n, rfl⟩
    · exact Or.inl ⟨2 * n + 1, rfl⟩
    · exact Or.inr ⟨(n, k), h.symm⟩
  have nontrivial {A : Set ℕ} (hA : Dense (u '' A)) (K : ℕ → Set ℕ) :
      (support A K).Nontrivial := by
    obtain ⟨_, ⟨n, hn, rfl⟩, _⟩ := hA.exists_mem_open isOpen_univ univ_nonempty
    refine ⟨gluePt (2 * n), Or.inl ⟨n, hn, Or.inl rfl⟩,
      gluePt (2 * n + 1), Or.inl ⟨n, hn, Or.inr rfl⟩, ?_⟩
    intro h
    have := gluePt_injective h
    omega
  have disj : Disjoint (support A₁ K₁) (support A₂ K₂) := by
    apply disjoint_left.mpr
    rintro z (⟨n, hn, he⟩ | ⟨n, _, k, hk, he⟩) (⟨m, hm, hf⟩ | ⟨m, _, l, hl, hf⟩)
    · have hnm : n = m := by
        rcases he with rfl | rfl <;> rcases hf with h | h <;>
          have := gluePt_injective h <;> omega
      exact disjoint_left.mp hAdisj hn (hnm ▸ hm)
    · rcases he with rfl | rfl
      · exact pinchMap_port_ne_glue m l (2 * n) hf.symm
      · exact pinchMap_port_ne_glue m l (2 * n + 1) hf.symm
    · rcases hf with rfl | rfl
      · exact pinchMap_port_ne_glue n k (2 * m) he.symm
      · exact pinchMap_port_ne_glue n k (2 * m + 1) he.symm
    · obtain ⟨rfl, rfl⟩ := pinchMap_port_injective (he.symm.trans hf)
      exact disjoint_left.mp (hKdisj n) hk hl
  have robust {A : Set ℕ} (hA : Dense (u '' A)) {K : ℕ → Set ℕ}
      (hK : ∀ n, Dense ((fun k ↦ data.coordinate (n, k)) '' K n))
      {D : Set OdometerFan} (hD : D.Countable) (he : Disjoint D (support A K)) :
      IsPreconnected Dᶜ := by
    refine isPreconnected_compl_of_dense_half (hbits hA) (fun n _ ↦ hK n) hD ?_ ?_
    · intro n hn
      exact ⟨fun h ↦ disjoint_left.mp he h (Or.inl ⟨n, hn, Or.inl rfl⟩),
        fun h ↦ disjoint_left.mp he h (Or.inl ⟨n, hn, Or.inr rfl⟩)⟩
    · rintro n hn k hk ⟨z, hz, hEq⟩
      exact disjoint_left.mp he hz (Or.inr ⟨n, hn, k, hk, hEq⟩)
  refine ⟨support A₁ K₁, support A₂ K₂, countable _ _, countable _ _,
    nontrivial hA₁ K₁, nontrivial hA₂ K₂, disj, ?_⟩
  intro D hD hd
  exact hd.elim (robust hA₁ hK₁ hD) (robust hA₂ hK₂ hD)

/-- The complements of the two supports are Polish subspaces that each
remain connected after every countable deletion from their overlap. -/
theorem not_biconnectedSpace_odometerFan : ¬BiconnectedSpace OdometerFan := by
  intro hbic
  obtain ⟨S, T, hS, hT, hSn, hTn, hST, hcuts⟩ := exists_disjoint_countable_cut_supports
  have : PolishSpace ↥Tᶜ := hT.isGδ_compl.polishSpace
  have : PolishSpace ↥Sᶜ := hS.isGδ_compl.polishSpace
  have nontrivial {V W : Set OdometerFan} (hn : V.Nontrivial) (hd : Disjoint V W) :
      Nontrivial ↥Wᶜ := by
    obtain ⟨x, hx, y, hy, he⟩ := hn
    exact ⟨⟨⟨x, fun h ↦ disjoint_left.mp hd hx h⟩,
      ⟨y, fun h ↦ disjoint_left.mp hd hy h⟩, fun h ↦ he (congrArg Subtype.val h)⟩⟩
  have : Nontrivial ↥Tᶜ := nontrivial hSn hST
  have : Nontrivial ↥Sᶜ := nontrivial hTn hST.symm
  have robust {V W : Set OdometerFan} (hW : W.Countable) (hd : Disjoint W V)
      (h : ∀ A : Set OdometerFan, A.Countable → Disjoint A V → IsPreconnected Aᶜ)
      (A : Set ↥Wᶜ) (hA : A.Countable)
      (hAV : Subtype.val '' A ⊆ range (Subtype.val : ↥Vᶜ → OdometerFan)) :
      IsPreconnected Aᶜ := by
    have hDisj : Disjoint (Subtype.val '' A) V := by
      rw [Subtype.range_coe] at hAV
      exact disjoint_left.mpr fun _ hz hV ↦ hAV hz hV
    apply IsInducing.subtypeVal.isPreconnected_image.mp
    rw [image_compl_eq_range_sdiff_image Subtype.val_injective, Subtype.range_coe,
      sdiff_eq, ← compl_union]
    exact h _ (hW.union (hA.image Subtype.val)) (disjoint_union_left.mpr ⟨hd, hDisj⟩)
  exact Conj5IntersectionDispersion.not_robust_pair
    (Subtype.val : ↥Tᶜ → OdometerFan) (Subtype.val : ↥Sᶜ → OdometerFan)
    IsEmbedding.subtypeVal IsEmbedding.subtypeVal
    (robust hT hST.symm (fun _ hc hd ↦ hcuts _ hc (Or.inl hd)))
    (robust hS hST (fun _ hc hd ↦ hcuts _ hc (Or.inr hd)))

/-- Any pairwise disjoint family of countable dispersion sets in this
space is countable. Thus the family given by `dispSlice` attains the bound. -/
theorem countable_of_disjoint_countable_dispersions {ι : Type*} (D : ι → Set OdometerFan)
    (hc : ∀ i, (D i).Countable) (hp : Pairwise fun i j ↦ Disjoint (D i) (D j))
    (ht : ∀ i, IsTotallyDisconnected (D i)ᶜ) : Countable ι := by
  obtain ⟨S, _, hs, _, hn, _, _, hcut⟩ := exists_disjoint_countable_cut_supports
  have hit (i) : ∃ x : S, x.val ∈ D i := by
    by_contra h
    have hd : Disjoint (D i) S := disjoint_left.mpr fun x hx hy ↦ h ⟨⟨x, hy⟩, hx⟩
    have hs' : S ⊆ (D i)ᶜ := fun _ hy hx ↦ disjoint_left.mp hd hx hy
    exact (hn.mono hs').not_subsingleton
      (ht i _ subset_rfl (hcut _ (hc i) (Or.inl hd)))
  choose f hf using hit
  have : Countable S := hs.to_subtype
  exact Function.Injective.countable (f := f) fun i j h ↦
    by_contra fun hne ↦ disjoint_left.mp (hp hne) (hf i) (h.symm ▸ hf j)

end TopologyByExample.Conj5ApexOdometerCounterexample
