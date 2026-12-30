/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import Mathlib.Analysis.SpecialFunctions.Pow.Real
public import Mathlib.Analysis.SpecificLimits.Normed
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# A meet-continuous dcpo with a core-compact and non-sober Scott space

We refute the statement that every meet-continuous dcpo with a core-compact Scott space is sober.
The example and the strategy are due to Yuxu Chen, *A non-sober core-compact meet-continuous
dcpo*, arXiv:2610.22033.

The ambient poset consists of pairs `(t, A)` of a height `t ∈ [0, 1]` and a sequence of subsets
`A j` of a set with `2 ^ 2 ^ j` elements, where positive height bounds the number of omitted points
by `2 ^ ((1 - t) j) - 1`. Its Scott topology has a countable base and is locally compact. A
transfinite recursion, indexed by the least size of a family of slaloms of width `2 ^ j` which
captures every branch, selects a sub-dcpo `D` which is dense from below and has no greatest element.
Restriction identifies the Scott topologies of the ambient poset and of `D`, so `D` is
meet-continuous and core-compact, while `D` itself is an irreducible closed set with no generic
point.

The formal proof shortens some steps of the paper: the lattice operations and Lawson's theorem on
compact semilattices are not used, and the neighbourhood base of the Scott topology is obtained by
a direct diagonal argument.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal
open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.SpmAndArxivSurveys

namespace TopologyByExample.OpenProblems.Resolved.TbeOp2271

/-! ### The ambient poset -/

private abbrev dd (j : ℕ) : ℕ := 2 ^ 2 ^ j

private abbrev Conf := (j : ℕ) → Fin (dd j) → Bool

private def om {m : ℕ} (a : Fin m → Bool) : ℕ := (Finset.univ.filter fun z => a z = false).card

private def Fits (t : ℝ) (a : Conf) : Prop :=
  t = 0 ∨ ∀ j : ℕ, (om (a j) : ℝ) + 1 ≤ 2 ^ ((1 - t) * j)

private def Amb : Set (ℝ × Conf) := {x | 0 ≤ x.1 ∧ x.1 ≤ 1 ∧ Fits x.1 x.2}

private abbrev L := Amb

private abbrev ht (x : L) : ℝ := x.val.1

private abbrev cf (x : L) : Conf := x.val.2

private def mk (t : ℝ) (a : Conf) (h0 : 0 ≤ t) (h1 : t ≤ 1) (h : Fits t a) : L :=
  ⟨(t, a), h0, h1, h⟩

private lemma ht_nonneg (x : L) : 0 ≤ ht x := x.property.1

private lemma ht_le_one (x : L) : ht x ≤ 1 := x.property.2.1

private lemma fits (x : L) (h : 0 < ht x) (j : ℕ) :
    (om (cf x j) : ℝ) + 1 ≤ 2 ^ ((1 - ht x) * j) :=
  (x.property.2.2.resolve_left h.ne') j

private lemma le_iff (x y : L) : x ≤ y ↔ ht x ≤ ht y ∧ cf x ≤ cf y := Iff.rfl

private lemma bool_le {a b : Bool} : a ≤ b ↔ (a = true → b = true) := by
  cases a <;> cases b <;> decide

private lemma conf_le {m : ℕ} {a b : Fin m → Bool} : a ≤ b ↔ ∀ z, a z = true → b z = true :=
  forall_congr' fun _ => bool_le

private lemma om_le_of_subset {m : ℕ} {a : Fin m → Bool} {s : Finset (Fin m)}
    (h : ∀ z, a z = false → z ∈ s) : om a ≤ s.card :=
  Finset.card_le_card fun z hz => h z (by simpa using hz)

private lemma om_anti {m : ℕ} {a b : Fin m → Bool} (h : a ≤ b) : om b ≤ om a := by
  refine om_le_of_subset fun z hz => ?_
  have := conf_le.1 h z
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  cases ha : a z
  · rfl
  · simp [this ha] at hz

/-! ### Suprema and the Scott topology -/

private lemma exists_lub (E : Set L) (hE : E.Nonempty) :
    ∃ s : L, IsLUB E s ∧ ht s = sSup (ht '' E) ∧
      ∀ j z, cf s j z = true ↔ ∃ e ∈ E, cf e j z = true := by
  classical
  have hne : (ht '' E).Nonempty := hE.image _
  have hbdd : BddAbove (ht '' E) := ⟨1, by
    rintro _ ⟨e, -, rfl⟩
    exact ht_le_one e⟩
  set t := sSup (ht '' E) with ht_def
  set a : Conf := fun j z => decide (∃ e ∈ E, cf e j z = true) with ha_def
  have ha : ∀ j z, a j z = true ↔ ∃ e ∈ E, cf e j z = true := by
    intro j z
    simp [ha_def]
  have h0 : 0 ≤ t := by
    obtain ⟨e, he⟩ := hE
    exact (ht_nonneg e).trans (le_csSup hbdd ⟨e, he, rfl⟩)
  have h1 : t ≤ 1 := csSup_le hne (by
    rintro _ ⟨e, -, rfl⟩
    exact ht_le_one e)
  have hfit : Fits t a := by
    rcases h0.eq_or_lt with h | h
    · exact Or.inl h.symm
    refine Or.inr fun j => ?_
    have hc : Continuous fun r : ℝ => (2 : ℝ) ^ ((1 - r) * j) :=
      (Real.continuous_const_rpow two_ne_zero).comp (by fun_prop)
    refine ge_of_tendsto (hc.continuousWithinAt (s := Iio t) (x := t)) ?_
    filter_upwards [Ioo_mem_nhdsLT h] with r hr
    obtain ⟨_, ⟨e, he, rfl⟩, hre⟩ := exists_lt_of_lt_csSup hne hr.2
    have hpos : 0 < ht e := hr.1.trans hre
    have hom : om (a j) ≤ om (cf e j) :=
      om_anti (conf_le.2 fun z hz => (ha j z).2 ⟨e, he, hz⟩)
    calc (om (a j) : ℝ) + 1 ≤ (om (cf e j) : ℝ) + 1 := by gcongr
      _ ≤ 2 ^ ((1 - ht e) * j) := fits e hpos j
      _ ≤ 2 ^ ((1 - r) * j) := by
        apply Real.rpow_le_rpow_of_exponent_le one_le_two
        exact mul_le_mul_of_nonneg_right (by linarith) j.cast_nonneg
  refine ⟨mk t a h0 h1 hfit, ⟨fun e he => ?_, fun w hw => ?_⟩, rfl, ha⟩
  · exact ⟨le_csSup hbdd ⟨e, he, rfl⟩,
      fun j => conf_le.2 fun z hz => (ha j z).2 ⟨e, he, hz⟩⟩
  · refine ⟨csSup_le hne ?_, fun j => conf_le.2 fun z hz => ?_⟩
    · rintro _ ⟨e, he, rfl⟩
      exact (hw he).1
    · obtain ⟨e, he, hz'⟩ := (ha j z).1 hz
      exact conf_le.1 ((hw he).2 j) z hz'

private lemma lub_spec {E : Set L} (hE : E.Nonempty) {s : L} (hs : IsLUB E s) :
    ht s = sSup (ht '' E) ∧ ∀ j z, cf s j z = true ↔ ∃ e ∈ E, cf e j z = true := by
  obtain ⟨s', hs', h⟩ := exists_lub E hE
  rwa [hs.unique hs']

private lemma finite_bound {ι : Type} {E : Set L} (hE : E.Nonempty)
    (hd : DirectedOn (· ≤ ·) E) (F : Finset ι) (g : ι → L) (hg : ∀ i ∈ F, g i ∈ E) :
    ∃ e ∈ E, ∀ i ∈ F, g i ≤ e := by
  classical
  induction F using Finset.induction_on with
  | empty =>
    obtain ⟨e, he⟩ := hE
    exact ⟨e, he, by simp⟩
  | insert i F _ ih =>
    obtain ⟨e, he, h⟩ := ih fun k hk => hg k (Finset.mem_insert_of_mem hk)
    obtain ⟨e', he', h1, h2⟩ := hd _ (hg i (Finset.mem_insert_self _ _)) _ he
    refine ⟨e', he', fun k hk => ?_⟩
    rcases Finset.mem_insert.1 hk with rfl | hk
    · exact h1
    · exact (h k hk).trans h2

private lemma approx {E : Set L} (hE : E.Nonempty) (hd : DirectedOn (· ≤ ·) E) {s : L}
    (hs : IsLUB E s) {r : ℝ} (hr : r < ht s) (n : ℕ) :
    ∃ e ∈ E, r < ht e ∧ ∀ j < n, cf s j ≤ cf e j := by
  classical
  obtain ⟨hh, hc⟩ := lub_spec hE hs
  rw [hh] at hr
  obtain ⟨_, ⟨e1, he1, rfl⟩, hre⟩ := exists_lt_of_lt_csSup (hE.image _) hr
  let F : Finset (Σ j : Fin n, Fin (dd j)) := Finset.univ.filter fun p => cf s p.1 p.2 = true
  have : ∀ p : Σ j : Fin n, Fin (dd j), ∃ e ∈ E, p ∈ F → cf e p.1 p.2 = true := by
    intro p
    by_cases hp : p ∈ F
    · obtain ⟨e, he, h⟩ := (hc _ _).1 (Finset.mem_filter.1 hp).2
      exact ⟨e, he, fun _ => h⟩
    · exact ⟨e1, he1, fun h => absurd h hp⟩
  choose g hg hg' using this
  obtain ⟨e2, he2, h2⟩ := finite_bound hE hd F g fun p _ => hg p
  obtain ⟨e, he, h1e, h2e⟩ := hd _ he1 _ he2
  refine ⟨e, he, hre.trans_le h1e.1, fun j hj => conf_le.2 fun z hz => ?_⟩
  have hp : (⟨⟨j, hj⟩, z⟩ : Σ j : Fin n, Fin (dd j)) ∈ F := by simpa [F] using hz
  exact conf_le.1 (((h2 _ hp).trans h2e).2 j) z (hg' _ hp)

private def Near (n : ℕ) (r : ℝ) (x y : L) : Prop := r < ht y ∧ ∀ j < n, cf x j ≤ cf y j

private lemma near_scott (n : ℕ) (r : ℝ) (x : L) : IsScottOpen {y | Near n r x y} := by
  refine ⟨fun y hy w hyw => ?_, fun D hD hdir s hs hsm => ?_⟩
  · exact ⟨hy.1.trans_le hyw.1, fun j hj => (hy.2 j hj).trans (hyw.2 j)⟩
  · obtain ⟨e, he, h1, h2⟩ := approx hD hdir hs hsm.1 n
    exact ⟨e, he, h1, fun j hj => (hsm.2 j hj).trans (h2 j hj)⟩

private lemma two_pow_le (k : ℕ) : (k : ℝ) + 2 ≤ 2 ^ ((k : ℝ) + 1) := by
  have h : k + 2 ≤ 2 ^ (k + 1) := Nat.lt_two_pow_self (n := k + 1)
  have : ((k + 2 : ℕ) : ℝ) ≤ ((2 ^ (k + 1) : ℕ) : ℝ) := by exact_mod_cast h
  rw [show (k : ℝ) + 1 = ((k + 1 : ℕ) : ℝ) by push_cast; ring, Real.rpow_natCast]
  exact_mod_cast this

/-- The sets `{y | Near n r x y}` form a neighbourhood base at `x` for the Scott topology. -/
private lemma basis {U : Set L} (hU : IsScottOpen U) {x : L} (hx : x ∈ U) :
    ∃ n : ℕ, ∃ r < ht x, ∀ y, Near n r x y → y ∈ U := by
  classical
  by_contra hcon
  push Not at hcon
  set t := ht x with htx
  have hpos : ∀ k : ℕ, (0 : ℝ) < 1 / ((k : ℝ) + 1) := fun k => by positivity
  choose y hy hyU using fun k : ℕ =>
    hcon ((k + 1) ^ 2) (t - 1 / ((k : ℝ) + 1)) (by linarith [hpos k])
  set c : ℕ → Conf := fun m j z =>
    decide (cf x j z = true ∧ ∀ k, m ≤ k → cf (y k) j z = true) with hc_def
  have hc : ∀ m j z, c m j z = true ↔ cf x j z = true ∧ ∀ k, m ≤ k → cf (y k) j z = true := by
    intro m j z
    simp [hc_def]
  set u : ℕ → ℝ := fun m => max 0 (t - 2 / ((m : ℝ) + 1)) with hu_def
  have h2 : ∀ m : ℕ, (2 : ℝ) / (m + 1) = 1 / (m + 1) + 1 / (m + 1) := fun m => by ring
  have hu1 : ∀ m, u m ≤ 1 := by
    intro m
    have : t ≤ 1 := ht_le_one x
    have := hpos m
    refine max_le zero_le_one ?_
    rw [h2]
    linarith
  have hfit : ∀ m, Fits (u m) (c m) := by
    intro m
    by_cases hum : u m = 0
    · exact Or.inl hum
    refine Or.inr fun j => ?_
    have hu : u m = t - 2 / ((m : ℝ) + 1) := by
      rcases max_choice (0 : ℝ) (t - 2 / ((m : ℝ) + 1)) with h | h
      · exact absurd h hum
      · exact h
    have hu0 : 0 < u m := lt_of_le_of_ne (le_max_left _ _) (Ne.symm hum)
    have htpos : 0 < ht x := by
      have := hpos m
      rw [h2] at hu
      rw [← htx]
      linarith
    set δ : ℝ := 1 / ((m : ℝ) + 1) with hδ
    have hδ0 : 0 < δ := hpos m
    set Y : ℝ := 2 ^ ((1 - u m - δ) * j) with hY
    have hxY : (om (cf x j) : ℝ) + 1 ≤ Y := by
      refine (fits x htpos j).trans (Real.rpow_le_rpow_of_exponent_le one_le_two ?_)
      refine mul_le_mul_of_nonneg_right ?_ j.cast_nonneg
      rw [h2] at hu
      rw [← htx]
      linarith
    set K := (Finset.Ico m (j + 1)).filter fun k => (k + 1) ^ 2 ≤ j with hK
    have hyY : ∀ k ∈ K, (om (cf (y k) j) : ℝ) + 1 ≤ Y := by
      intro k hk
      have hmk : m ≤ k := (Finset.mem_Ico.1 (Finset.mem_filter.1 hk).1).1
      have hkδ : 1 / ((k : ℝ) + 1) ≤ δ :=
        one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hmk 1)
      have hyk : u m + δ < ht (y k) := by
        have := (hy k).1
        rw [h2] at hu
        linarith
      refine (fits (y k) (by linarith) j).trans
        (Real.rpow_le_rpow_of_exponent_le one_le_two ?_)
      exact mul_le_mul_of_nonneg_right (by linarith) j.cast_nonneg
    have hom : om (c m j) ≤ om (cf x j) + ∑ k ∈ K, om (cf (y k) j) := by
      let Z : (Fin (dd j) → Bool) → Finset (Fin (dd j)) := fun a =>
        Finset.univ.filter fun z => a z = false
      have : om (c m j) ≤ (Z (cf x j) ∪ K.biUnion fun k => Z (cf (y k) j)).card := by
        refine om_le_of_subset fun z hz => ?_
        rw [Finset.mem_union, Finset.mem_biUnion]
        cases hxz : cf x j z
        · exact Or.inl (by simp [Z, hxz])
        right
        have : ¬ ∀ k, m ≤ k → cf (y k) j z = true := fun h => by
          rw [(hc m j z).2 ⟨hxz, h⟩] at hz
          exact Bool.noConfusion hz
        push Not at this
        obtain ⟨k, hmk, hk⟩ := this
        have hkj : (k + 1) ^ 2 ≤ j := by
          by_contra h
          exact hk (conf_le.1 ((hy k).2 j (not_le.1 h)) z hxz)
        have hk2 : k + 1 ≤ (k + 1) ^ 2 := Nat.le_self_pow two_ne_zero _
        refine ⟨k, Finset.mem_filter.2 ⟨Finset.mem_Ico.2 ⟨hmk, by omega⟩, hkj⟩, ?_⟩
        simpa [Z] using hk
      exact this.trans <| (Finset.card_union_le _ _).trans <|
        Nat.add_le_add_left Finset.card_biUnion_le _
    have hcount : (K.card : ℝ) + 1 ≤ 2 ^ (δ * j) := by
      rcases K.eq_empty_or_nonempty with h | h
      · rw [h]
        simpa using Real.one_le_rpow (one_le_two (α := ℝ)) (mul_nonneg hδ0.le j.cast_nonneg)
      set k := K.max' h with hk
      have hkK : k ∈ K := K.max'_mem h
      have hmk : m ≤ k := (Finset.mem_Ico.1 (Finset.mem_filter.1 hkK).1).1
      have hkj : (k + 1) ^ 2 ≤ j := (Finset.mem_filter.1 hkK).2
      have hcard : K.card ≤ k + 1 := by
        have : K ⊆ Finset.range (k + 1) := fun i hi =>
          Finset.mem_range.2 (Nat.lt_succ_of_le (K.le_max' i hi))
        simpa using Finset.card_le_card this
      have hle : (k : ℝ) + 1 ≤ δ * j := by
        rw [hδ, one_div_mul_eq_div, le_div_iff₀ (by positivity)]
        have : (k + 1) * (m + 1) ≤ j :=
          (Nat.mul_le_mul_left _ (Nat.add_le_add_right hmk 1)).trans (by rwa [sq] at hkj)
        exact_mod_cast this
      calc (K.card : ℝ) + 1 ≤ (k : ℝ) + 2 := by
            have : (K.card : ℝ) ≤ (k : ℝ) + 1 := by exact_mod_cast hcard
            linarith
        _ ≤ 2 ^ ((k : ℝ) + 1) := two_pow_le k
        _ ≤ 2 ^ (δ * j) := Real.rpow_le_rpow_of_exponent_le one_le_two hle
    calc (om (c m j) : ℝ) + 1
        ≤ ((om (cf x j) : ℝ) + 1) + ∑ k ∈ K, ((om (cf (y k) j) : ℝ) + 1) := by
          have : (om (c m j) : ℝ) ≤ om (cf x j) + ∑ k ∈ K, (om (cf (y k) j) : ℝ) := by
            exact_mod_cast hom
          have : ∑ k ∈ K, (om (cf (y k) j) : ℝ) ≤ ∑ k ∈ K, ((om (cf (y k) j) : ℝ) + 1) :=
            Finset.sum_le_sum fun _ _ => by linarith
          linarith
      _ ≤ Y + ∑ _k ∈ K, Y := add_le_add hxY (Finset.sum_le_sum hyY)
      _ = ((K.card : ℝ) + 1) * Y := by
          rw [Finset.sum_const, nsmul_eq_mul]
          ring
      _ ≤ 2 ^ (δ * j) * Y := mul_le_mul_of_nonneg_right hcount (by positivity)
      _ = 2 ^ ((1 - u m) * j) := by
          rw [hY, ← Real.rpow_add two_pos]
          ring_nf
  set z : ℕ → L := fun m => mk (u m) (c m) (le_max_left _ _) (hu1 m) (hfit m) with hz_def
  have hmono : Monotone z := by
    intro a b hab
    refine ⟨max_le_max le_rfl ?_, fun j => conf_le.2 fun i hi => ?_⟩
    · have : (2 : ℝ) / (b + 1) ≤ 2 / (a + 1) :=
        div_le_div_of_nonneg_left two_pos.le (by positivity)
          (by exact_mod_cast Nat.add_le_add_right hab 1)
      linarith
    · have := (hc a j i).1 hi
      exact (hc b j i).2 ⟨this.1, fun k hk => this.2 k (hab.trans hk)⟩
  have hlub : IsLUB (range z) x := by
    refine ⟨?_, fun w hw => ?_⟩
    · rintro _ ⟨m, rfl⟩
      refine ⟨max_le (ht_nonneg x) ?_, fun j => conf_le.2 fun i hi => ((hc m j i).1 hi).1⟩
      have : (0 : ℝ) ≤ 2 / (m + 1) := by positivity
      change t - 2 / ((m : ℝ) + 1) ≤ t
      linarith
    · refine ⟨?_, fun j => conf_le.2 fun i hi => ?_⟩
      · have htend : Tendsto (fun m : ℕ => t - 2 * (1 / ((m : ℝ) + 1))) atTop (𝓝 (t - 2 * 0)) :=
          (tendsto_one_div_add_atTop_nhds_zero_nat.const_mul 2).const_sub t
        rw [mul_zero, sub_zero] at htend
        refine le_of_tendsto' htend fun m => ?_
        rw [mul_one_div]
        exact (le_max_right _ _).trans (hw ⟨m, rfl⟩).1
      · refine conf_le.1 ((hw ⟨j, rfl⟩).2 j) i ((hc j j i).2 ⟨hi, fun k hk => ?_⟩)
        have hk2 : k + 1 ≤ (k + 1) ^ 2 := Nat.le_self_pow two_ne_zero _
        exact conf_le.1 ((hy k).2 j (by omega)) i hi
  obtain ⟨_, ⟨m, rfl⟩, hm⟩ := hU.2 (range z) (range_nonempty z) hmono.directed_le.directedOn_range
    x hlub hx
  refine hyU m (hU.1 _ hm _ ⟨max_le (ht_nonneg _) ?_, fun j => conf_le.2 fun i hi => ?_⟩)
  · have := (hy m).1
    have := hpos m
    change t - 2 / ((m : ℝ) + 1) ≤ ht (y m)
    rw [h2]
    linarith
  · exact ((hc m j i).1 hi).2 m le_rfl

private lemma isOpen_near (n : ℕ) (r : ℝ) (x : L) : IsOpen {y : L | Near n r x y} := by
  have h : {y : L | Near n r x y} =
      {y | r < ht y} ∩ ⋂ j ∈ Iio n, (fun y : L => cf y j) ⁻¹' {a | cf x j ≤ a} := by
    ext y
    simp [Near]
  rw [h]
  refine (isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter ?_
  refine (finite_Iio n).isOpen_biInter fun j _ => (isOpen_discrete _).preimage ?_
  exact (continuous_apply j).comp (continuous_snd.comp continuous_subtypeVal)

private lemma scott_isOpen {U : Set L} (hU : IsScottOpen U) : IsOpen U := by
  refine isOpen_iff_forall_mem_open.2 fun x hx => ?_
  obtain ⟨n, r, hr, h⟩ := basis hU hx
  exact ⟨_, fun y hy => h y hy, isOpen_near n r x, hr, fun _ _ => le_rfl⟩

private lemma isClosed_amb : IsClosed Amb := by
  have h : Amb = {x : ℝ × Conf | 0 ≤ x.1} ∩ {x | x.1 ≤ 1} ∩
      ({x | x.1 = 0} ∪ ⋂ j : ℕ, {x | (om (x.2 j) : ℝ) + 1 ≤ 2 ^ ((1 - x.1) * j)}) := by
    ext x
    simp [Amb, Fits, and_assoc]
  rw [h]
  refine ((isClosed_le continuous_const continuous_fst).inter
    (isClosed_le continuous_fst continuous_const)).inter
    ((isClosed_eq continuous_fst continuous_const).union (isClosed_iInter fun j => ?_))
  refine isClosed_le ?_ ?_
  · have : Continuous fun x : ℝ × Conf => (om (x.2 j) : ℝ) :=
      (continuous_of_discreteTopology (f := fun a : Fin (dd j) → Bool => (om a : ℝ))).comp
        ((continuous_apply j).comp continuous_snd)
    exact this.add continuous_const
  · exact (Real.continuous_const_rpow two_ne_zero).comp (by fun_prop)

private lemma compactSpace_L : CompactSpace L := by
  refine isCompact_iff_compactSpace.1 ?_
  refine IsCompact.of_isClosed_subset ((isCompact_Icc (a := (0 : ℝ)) (b := 1)).prod
    (isCompact_univ (X := Conf))) isClosed_amb ?_
  rintro x ⟨h0, h1, -⟩
  exact ⟨⟨h0, h1⟩, trivial⟩

/-- The Scott topology of the ambient poset is locally compact. -/
private lemma local_compact {U : Set L} (hU : IsScottOpen U) {x : L} (hx : x ∈ U) :
    ∃ V K : Set L, IsScottOpen V ∧ x ∈ V ∧ V ⊆ K ∧ IsCompact K ∧ K ⊆ U := by
  obtain ⟨n, r, hr, h⟩ := basis hU hx
  have := compactSpace_L
  set r' := (r + ht x) / 2 with hr'
  have h1 : r < r' := by rw [hr']; linarith
  have h2 : r' < ht x := by rw [hr']; linarith
  refine ⟨{y | Near n r' x y}, {y | r' ≤ ht y ∧ ∀ j < n, cf x j ≤ cf y j},
    near_scott n r' x, ⟨h2, fun _ _ => le_rfl⟩, fun y hy => ⟨hy.1.le, hy.2⟩, ?_,
    fun y hy => h y ⟨h1.trans_le hy.1, hy.2⟩⟩
  refine IsClosed.isCompact ?_
  have he : {y : L | r' ≤ ht y ∧ ∀ j < n, cf x j ≤ cf y j} =
      {y | r' ≤ ht y} ∩ ⋂ j ∈ Iio n, (fun y : L => cf y j) ⁻¹' {a | cf x j ≤ a} := by
    ext y
    simp
  rw [he]
  refine (isClosed_le continuous_const (continuous_fst.comp continuous_subtypeVal)).inter ?_
  refine isClosed_biInter fun j _ => (isClosed_discrete _).preimage ?_
  exact (continuous_apply j).comp (continuous_snd.comp continuous_subtypeVal)

/-! ### Slaloms -/

private abbrev Slalom :=
  {ψ : (j : ℕ) → Finset (Fin (dd j)) // ∀ j, (ψ j).card ≤ 2 ^ j}

private def Captures (F : Set Slalom) : Prop :=
  ∀ f : (j : ℕ) → Fin (dd j), ∃ ψ ∈ F, ∀ᶠ j in atTop, f j ∈ ψ.val j

private lemma dd_pos (j : ℕ) : 0 < dd j := Nat.two_pow_pos _

private lemma exists_min :
    ∃ F : Set Slalom, Captures F ∧ ∀ G : Set Slalom, Captures G → #F ≤ #G := by
  have hu : Captures univ := fun f =>
    ⟨⟨fun j => {f j}, fun j => by simpa using Nat.one_le_two_pow⟩, mem_univ _,
      Eventually.of_forall fun j => Finset.mem_singleton_self _⟩
  obtain ⟨F, hF, hmin⟩ := (InvImage.wf (fun F : Set Slalom => #F) Cardinal.lt_wf).has_min
    {F | Captures F} ⟨univ, hu⟩
  exact ⟨F, hF, fun G hG => not_lt.1 (hmin G hG)⟩

private lemma aleph0_lt_of_captures {F : Set Slalom} (hF : Captures F) : ℵ₀ < #F := by
  classical
  by_contra h
  have hc : F.Countable := le_aleph0_iff_set_countable.1 (not_lt.1 h)
  have hne : F.Nonempty := by
    obtain ⟨ψ, hψ, -⟩ := hF fun j => ⟨0, dd_pos j⟩
    exact ⟨ψ, hψ⟩
  obtain ⟨e, he⟩ := hc.exists_eq_range hne
  have : ∀ j : ℕ, ∃ z : Fin (dd j), z ∉ (e (Nat.unpair j).1).val j := by
    intro j
    by_contra h
    push Not at h
    have h1 : dd j ≤ ((e (Nat.unpair j).1).val j).card := by
      have := Finset.card_le_card
        (fun z (_ : z ∈ (Finset.univ : Finset (Fin (dd j)))) => h z)
      simpa using this
    have h2 : 2 ^ j < dd j := Nat.pow_lt_pow_right one_lt_two Nat.lt_two_pow_self
    exact absurd (h1.trans ((e (Nat.unpair j).1).property j)) (not_le.2 h2)
  choose f hf using this
  obtain ⟨ψ, hψ, hev⟩ := hF f
  rw [he] at hψ
  obtain ⟨m, rfl⟩ := hψ
  obtain ⟨J, hJ⟩ := eventually_atTop.1 hev
  have h1 := hJ (Nat.pair m J) (Nat.right_le_pair m J)
  have h2 := hf (Nat.pair m J)
  rw [Nat.unpair_pair] at h2
  exact h2 h1

/-- A family of positive-height points smaller than a minimal capturing family can be avoided by
a single branch. -/
private lemma avoid {F : Set Slalom} (hmin : ∀ G : Set Slalom, Captures G → #F ≤ #G)
    (H : Set L) (hH : #H < #F) (hpos : ∀ x ∈ H, 0 < ht x) :
    ∃ f : (j : ℕ) → Fin (dd j), ∀ x ∈ H, ∃ᶠ j in atTop, cf x j (f j) = true := by
  have hcard : ∀ (x : H) (j : ℕ),
      (Finset.univ.filter fun z => cf x.val j z = false).card ≤ 2 ^ j := by
    intro x j
    have h1 : (om (cf x.val j) : ℝ) + 1 ≤ 2 ^ (j : ℝ) := by
      refine (fits x.val (hpos _ x.property) j).trans
        (Real.rpow_le_rpow_of_exponent_le one_le_two ?_)
      exact mul_le_of_le_one_left j.cast_nonneg (by linarith [hpos _ x.property])
    rw [Real.rpow_natCast] at h1
    have h2 : om (cf x.val j) + 1 ≤ 2 ^ j := by exact_mod_cast h1
    exact (Nat.le_succ _).trans h2
  let σ : H → Slalom := fun x =>
    ⟨fun j => Finset.univ.filter fun z => cf x.val j z = false, hcard x⟩
  have hn : ¬ Captures (range σ) := fun h =>
    absurd ((hmin _ h).trans mk_range_le) (not_le.2 hH)
  unfold Captures at hn
  push Not at hn
  obtain ⟨f, hf⟩ := hn
  refine ⟨f, fun x hx => ?_⟩
  refine (hf (σ ⟨x, hx⟩) ⟨_, rfl⟩).mono fun j hj => ?_
  simpa [σ] using hj

/-! ### Reducing the width of a capturing family -/

private abbrev Small (j : ℕ) := {E : Finset (Fin (dd j)) // E.card ≤ 2 ^ j}

private lemma card_small (j : ℕ) : Fintype.card (Small j) ≤ dd (2 * j + 1) := by
  classical
  let g : (Fin (2 ^ j) → Option (Fin (dd j))) → Small j := fun f =>
    if h : (Finset.univ.filter fun z => ∃ i, f i = some z).card ≤ 2 ^ j then ⟨_, h⟩
    else ⟨∅, by simp⟩
  have hg : Function.Surjective g := by
    rintro ⟨E, hE⟩
    let f : Fin (2 ^ j) → Option (Fin (dd j)) := fun i =>
      if h : i.val < E.card then some (E.orderEmbOfFin rfl ⟨i.val, h⟩) else none
    have hf : (Finset.univ.filter fun z => ∃ i, f i = some z) = E := by
      ext z
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      constructor
      · rintro ⟨i, hi⟩
        simp only [f] at hi
        split at hi
        · rw [← Option.some.inj hi]
          exact E.orderEmbOfFin_mem rfl _
        · exact absurd hi (by simp)
      · intro hz
        have : z ∈ range (E.orderEmbOfFin rfl) := by
          rw [E.range_orderEmbOfFin rfl]
          exact hz
        obtain ⟨i, hi⟩ := this
        refine ⟨⟨i.val, i.isLt.trans_le hE⟩, ?_⟩
        simp only [f, i.isLt, dite_eq_left]
        exact congrArg some hi
    refine ⟨f, ?_⟩
    simp only [g]
    rw [dite_eq_left (by rw [hf]; exact hE)]
    exact Subtype.ext hf
  refine (Fintype.card_le_of_surjective g hg).trans ?_
  rw [Fintype.card_fun, Fintype.card_option, Fintype.card_fin, Fintype.card_fin]
  have h1 : dd j + 1 ≤ 2 ^ (2 ^ j + 1) := by
    rw [pow_succ]
    have : 1 ≤ dd j := dd_pos j
    change dd j + 1 ≤ dd j * 2
    omega
  refine (Nat.pow_le_pow_left h1 _).trans ?_
  rw [← pow_mul]
  refine Nat.pow_le_pow_right two_pos ?_
  have h2 : 2 ^ (2 * j + 1) = 2 * (2 ^ j * 2 ^ j) := by
    rw [pow_succ, two_mul, pow_add]
    ring
  rw [h2, add_one_mul, two_mul (2 ^ j * 2 ^ j)]
  exact Nat.add_le_add_left (Nat.le_mul_of_pos_left _ (Nat.two_pow_pos j)) _

private lemma extend_branch (m : ℕ → ℕ) (hm : Function.Injective m)
    (v : (j : ℕ) → Fin (dd (m j))) :
    ∃ z : (i : ℕ) → Fin (dd i), ∀ j, z (m j) = v j := by
  have : ∀ i, ∃ w : Fin (dd i), ∀ j, m j = i → w.val = (v j).val := by
    intro i
    by_cases h : ∃ j, m j = i
    · obtain ⟨j0, rfl⟩ := h
      exact ⟨v j0, fun j hj => by rw [hm hj]⟩
    · exact ⟨⟨0, dd_pos i⟩, fun j hj => absurd ⟨j, hj⟩ h⟩
  choose z hz using this
  exact ⟨z, fun j => Fin.ext (hz _ j rfl)⟩

/-- A capturing family of width `2 ^ j` yields an equally large family of polynomial width which
captures every sequence of sets with at most `2 ^ j` elements. -/
private lemma narrow (F : Set Slalom) (hF : Captures F) :
    ∃ S : F → F → (j : ℕ) → Finset (Small j),
      (∀ φ χ j, j ≠ 0 → (S φ χ j).card ≤ 4 * j ^ 2) ∧
      ∀ E : (j : ℕ) → Small j, ∃ φ χ, ∀ᶠ j in atTop, E j ∈ S φ χ j := by
  classical
  have hcode : ∀ j, Nonempty (Small j ↪ Fin (dd (2 * j + 1))) := fun j =>
    Function.Embedding.nonempty_of_card_le (by simpa using card_small j)
  let code := fun j => (hcode j).some
  let T : F → (j : ℕ) → Finset (Small j) := fun φ j =>
    Finset.univ.filter fun E => code j E ∈ φ.val.val (2 * j + 1)
  have hT : ∀ φ j, (T φ j).card ≤ 2 ^ (2 * j + 1) := by
    intro φ j
    refine le_trans ?_ (φ.val.property (2 * j + 1))
    exact Finset.card_le_card_of_injOn (code j) (fun E hE => (Finset.mem_filter.1 hE).2)
      (code j).injective.injOn
  let I : ℕ → Finset ℕ := fun n => Finset.Ico (2 ^ n) (2 ^ (n + 1))
  let P : F → (n : ℕ) → Finset ((j : ℕ) → j ∈ I n → Small j) := fun φ n => (I n).pi (T φ)
  have hP : ∀ φ n, (P φ n).card ≤ dd (2 * n + 2) := by
    intro φ n
    rw [Finset.card_pi]
    refine (Finset.prod_le_prod fun j _ => hT φ j).trans ?_
    rw [Finset.prod_pow_eq_pow_sum]
    refine Nat.pow_le_pow_right two_pos ?_
    have hsq : ∀ N : ℕ, ∑ j ∈ Finset.range N, (2 * j + 1) = N ^ 2 := by
      intro N
      induction N with
      | zero => simp
      | succ N ih =>
        rw [Finset.sum_range_succ, ih]
        ring
    refine (Finset.sum_le_sum_of_subset (s := I n) (t := Finset.range (2 ^ (n + 1)))
      fun j hj => Finset.mem_range.2 (Finset.mem_Ico.1 hj).2).trans_eq ?_
    rw [hsq, ← pow_mul]
    congr 1
    omega
  have hη : ∀ φ n, Nonempty (P φ n ↪ Fin (dd (2 * n + 2))) := fun φ n =>
    Function.Embedding.nonempty_of_card_le (by simpa using hP φ n)
  let η := fun φ n => (hη φ n).some
  let S : F → F → (j : ℕ) → Finset (Small j) := fun φ χ j =>
    if h : j ∈ I (Nat.log 2 j) then
      ((Finset.univ : Finset (P φ (Nat.log 2 j))).filter fun v =>
        η φ (Nat.log 2 j) v ∈ χ.val.val (2 * Nat.log 2 j + 2)).image fun v => v.val j h
    else ∅
  refine ⟨S, fun φ χ j hj => ?_, fun E => ?_⟩
  · simp only [S]
    split
    · refine Finset.card_image_le.trans ?_
      have h1 : ((Finset.univ : Finset (P φ (Nat.log 2 j))).filter fun v =>
          η φ (Nat.log 2 j) v ∈ χ.val.val (2 * Nat.log 2 j + 2)).card
            ≤ (χ.val.val (2 * Nat.log 2 j + 2)).card :=
        Finset.card_le_card_of_injOn (η φ (Nat.log 2 j))
          (fun v hv => (Finset.mem_filter.1 hv).2) (η φ _).injective.injOn
      refine h1.trans ((χ.val.property _).trans ?_)
      have h2 : 2 ^ (2 * Nat.log 2 j + 2) = 4 * (2 ^ Nat.log 2 j) ^ 2 := by
        rw [pow_add, ← pow_mul, mul_comm 2]
        ring
      rw [h2]
      exact Nat.mul_le_mul_left _ (Nat.pow_le_pow_left (Nat.pow_log_le_self 2 hj) 2)
    · simp
  · obtain ⟨z, hz⟩ := extend_branch (fun j => 2 * j + 1) (fun a b h => by simpa using h)
      fun j => code j (E j)
    obtain ⟨φ, hφ, hev⟩ := hF z
    have hev' : ∀ᶠ j in atTop, E j ∈ T ⟨φ, hφ⟩ j := by
      have ht' : Tendsto (fun j : ℕ => 2 * j + 1) atTop atTop :=
        tendsto_atTop_mono (fun j => show j ≤ 2 * j + 1 by omega) tendsto_id
      filter_upwards [ht'.eventually hev] with j hj
      rw [hz j] at hj
      exact Finset.mem_filter.2 ⟨Finset.mem_univ _, hj⟩
    obtain ⟨J, hJ⟩ := eventually_atTop.1 hev'
    have hw : ∀ n, ∃ c : Fin (dd (2 * n + 2)),
        ∀ h : (fun j (_ : j ∈ I n) => E j) ∈ P ⟨φ, hφ⟩ n, c = η ⟨φ, hφ⟩ n ⟨_, h⟩ := by
      intro n
      by_cases h : (fun j (_ : j ∈ I n) => E j) ∈ P ⟨φ, hφ⟩ n
      · exact ⟨η ⟨φ, hφ⟩ n ⟨_, h⟩, fun _ => rfl⟩
      · exact ⟨⟨0, dd_pos _⟩, fun h' => absurd h' h⟩
    choose w hw using hw
    obtain ⟨z', hz'⟩ := extend_branch (fun n => 2 * n + 2) (fun a b h => by simpa using h) w
    obtain ⟨χ, hχ, hev2⟩ := hF z'
    have ht' : Tendsto (fun n : ℕ => 2 * n + 2) atTop atTop :=
      tendsto_atTop_mono (fun n => show n ≤ 2 * n + 2 by omega) tendsto_id
    obtain ⟨N, hN⟩ := eventually_atTop.1 (ht'.eventually hev2)
    refine ⟨⟨φ, hφ⟩, ⟨χ, hχ⟩, eventually_atTop.2 ⟨2 ^ (max N J), fun j hj => ?_⟩⟩
    have hj0 : j ≠ 0 := by
      have := Nat.two_pow_pos (max N J)
      omega
    have hlog : max N J ≤ Nat.log 2 j := Nat.le_log_of_pow_le one_lt_two hj
    have hjI : j ∈ I (Nat.log 2 j) :=
      Finset.mem_Ico.2 ⟨Nat.pow_log_le_self 2 hj0, Nat.lt_pow_succ_log_self one_lt_two j⟩
    have hv : (fun i (_ : i ∈ I (Nat.log 2 j)) => E i) ∈ P ⟨φ, hφ⟩ (Nat.log 2 j) := by
      refine Finset.mem_pi.2 fun i hi => hJ i ?_
      have h1 : J < 2 ^ Nat.log 2 j :=
        Nat.lt_two_pow_self.trans_le (Nat.pow_le_pow_right two_pos ((le_max_right _ _).trans hlog))
      exact h1.le.trans (Finset.mem_Ico.1 hi).1
    have hmem := hN (Nat.log 2 j) ((le_max_left _ _).trans hlog)
    rw [hz', hw _ hv] at hmem
    simp only [S, dite_eq_left hjI]
    exact Finset.mem_image.2
      ⟨⟨_, hv⟩, Finset.mem_filter.2 ⟨Finset.mem_univ _, hmem⟩, rfl⟩

/-! ### A small family which is dense from below -/

private lemma eventually_width {h k : ℝ} (hk : h < k) (h1 : h < 1) :
    ∀ᶠ j : ℕ in atTop,
      4 * (j : ℝ) ^ 2 * 2 ^ ((1 - k) * j) + 1 ≤ 2 ^ ((1 - h) * j) := by
  set a : ℝ := 2 ^ (-(k - h)) with ha
  set b : ℝ := 2 ^ (-(1 - h)) with hb
  have ha1 : a < 1 := Real.rpow_lt_one_of_one_lt_of_neg one_lt_two (by linarith)
  have hb1 : b < 1 := Real.rpow_lt_one_of_one_lt_of_neg one_lt_two (by linarith)
  have ha0 : 0 ≤ a := by positivity
  have hb0 : 0 ≤ b := by positivity
  have htend : Tendsto (fun j : ℕ => 4 * ((j : ℝ) ^ 2 * a ^ j) + b ^ j) atTop (𝓝 (4 * 0 + 0)) :=
    ((tendsto_pow_const_mul_const_pow_of_lt_one 2 ha0 ha1).const_mul 4).add
      (tendsto_pow_atTop_nhds_zero_of_lt_one hb0 hb1)
  rw [mul_zero, add_zero] at htend
  filter_upwards [htend.eventually (gt_mem_nhds zero_lt_one)] with j hj
  have hpa : (2 : ℝ) ^ ((1 - k) * j) = a ^ j * 2 ^ ((1 - h) * j) := by
    rw [ha, ← Real.rpow_mul_natCast two_pos.le, ← Real.rpow_add two_pos]
    ring_nf
  have hpb : b ^ j * 2 ^ ((1 - h) * j) = 1 := by
    rw [hb, ← Real.rpow_mul_natCast two_pos.le, ← Real.rpow_add two_pos,
      show -(1 - h) * (j : ℝ) + (1 - h) * j = 0 by ring, Real.rpow_zero]
  have hmul := mul_le_mul_of_nonneg_right hj.le
    (show (0 : ℝ) ≤ 2 ^ ((1 - h) * j) by positivity)
  rw [hpa]
  linear_combination hmul + (-1 : ℝ) * hpb

/-- There is a family of positive-height points, no larger than a capturing family, which is dense
from below among the positive-height points. -/
private lemma dense_family (F : Set Slalom) (hF : Captures F) :
    ∃ R : Set L, #R ≤ #F ∧ (∀ b ∈ R, 0 < ht b) ∧
      ∀ p : L, 0 < ht p → ∀ n : ℕ, ∀ r < ht p, ∃ b ∈ R, b ≤ p ∧ Near n r p b := by
  classical
  obtain ⟨S, hS, hcap⟩ := narrow F hF
  let H : F → F → ℚ → (j : ℕ) → Finset (Fin (dd j)) := fun φ χ k j =>
    ((S φ χ j).filter fun E => (E.val.card : ℝ) ≤ 2 ^ ((1 - (k : ℝ)) * j)).biUnion fun E => E.val
  let C := ℚ × ℚ × Σ M : ℕ, (j : Fin M) → Fin (dd j) → Bool
  let g : F × F × C → ℝ × Conf := fun q =>
    ((q.2.2.1 : ℝ), fun j =>
      if h : j < q.2.2.2.2.1 then q.2.2.2.2.2 ⟨j, h⟩
      else fun z => decide (z ∉ H q.1 q.2.1 q.2.2.2.1 j))
  let R : Set L := {b | b.val ∈ range g ∧ 0 < ht b}
  have hinf : ℵ₀ ≤ #F := (aleph0_lt_of_captures hF).le
  refine ⟨R, ?_, fun b hb => hb.2, fun p hp n r hr => ?_⟩
  · have h1 : #R ≤ #(range g) :=
      mk_le_of_injective (f := fun b : R => (⟨b.val.val, b.property.1⟩ : range g)) fun a b h => by
        have h' := congrArg (fun q : range g => q.val) h
        exact Subtype.ext (Subtype.ext h')
    refine h1.trans (mk_range_le.trans ?_)
    have hC : #C ≤ #F := (mk_le_aleph0 (α := C)).trans hinf
    simp only [mk_prod, lift_id]
    refine (mul_le_mul' le_rfl (mul_le_mul' le_rfl hC)).trans_eq ?_
    rw [mul_eq_self hinf, mul_eq_self hinf]
  · obtain ⟨h, hh1, hh2⟩ := exists_rat_btwn (show max r 0 < ht p from max_lt hr hp)
    obtain ⟨k, hk1, hk2⟩ := exists_rat_btwn hh2
    have h0 : (0 : ℝ) < h := (le_max_right _ _).trans_lt hh1
    have hp1 : ht p ≤ 1 := ht_le_one p
    let Z : (j : ℕ) → Finset (Fin (dd j)) := fun j =>
      Finset.univ.filter fun z => cf p j z = false
    have hZk : ∀ j : ℕ, ((Z j).card : ℝ) + 1 ≤ 2 ^ ((1 - (k : ℝ)) * j) := fun j =>
      (fits p hp j).trans (Real.rpow_le_rpow_of_exponent_le one_le_two
        (mul_le_mul_of_nonneg_right (by linarith) j.cast_nonneg))
    have hZ : ∀ j, (Z j).card ≤ 2 ^ j := by
      intro j
      have h1 : ((Z j).card : ℝ) + 1 ≤ 2 ^ (j : ℝ) :=
        (hZk j).trans (Real.rpow_le_rpow_of_exponent_le one_le_two
          (mul_le_of_le_one_left j.cast_nonneg (by linarith)))
      rw [Real.rpow_natCast] at h1
      have h2 : (Z j).card + 1 ≤ 2 ^ j := by exact_mod_cast h1
      exact (Nat.le_succ _).trans h2
    obtain ⟨φ, χ, hev⟩ := hcap fun j => ⟨Z j, hZ j⟩
    have hwidth := eventually_width hk1 (hh2.trans_le hp1)
    obtain ⟨M, hM⟩ := eventually_atTop.1
      (hev.and (hwidth.and ((eventually_ge_atTop n).and (eventually_ne_atTop 0))))
    have hMn : n ≤ M := (hM M le_rfl).2.2.1
    set a : Conf := fun j => if j < M then cf p j else fun z => decide (z ∉ H φ χ k j) with ha
    have hfit : Fits (h : ℝ) a := by
      refine Or.inr fun j => ?_
      by_cases hj : j < M
      · simp only [ha, ite_eq_left hj]
        exact (fits p hp j).trans (Real.rpow_le_rpow_of_exponent_le one_le_two
          (mul_le_mul_of_nonneg_right (by linarith) j.cast_nonneg))
      obtain ⟨-, hw, -, hj0⟩ := hM j (not_lt.1 hj)
      have h1 : om (a j) ≤ (H φ χ k j).card := by
        refine om_le_of_subset fun z hz => ?_
        simpa [ha, ite_eq_right hj] using hz
      have h2 : ((H φ χ k j).card : ℝ) ≤ 4 * (j : ℝ) ^ 2 * 2 ^ ((1 - (k : ℝ)) * j) := by
        set G := (S φ χ j).filter fun E => (E.val.card : ℝ) ≤ 2 ^ ((1 - (k : ℝ)) * j) with hG
        have hGc : (G.card : ℝ) ≤ 4 * (j : ℝ) ^ 2 := by
          have : G.card ≤ 4 * j ^ 2 := (Finset.card_filter_le _ _).trans (hS φ χ j hj0)
          exact_mod_cast this
        have h3 : ((H φ χ k j).card : ℝ) ≤ ∑ E ∈ G, (E.val.card : ℝ) := by
          exact_mod_cast (Finset.card_biUnion_le (s := G) (t := fun E => E.val))
        refine h3.trans ((Finset.sum_le_card_nsmul G (fun E => (E.val.card : ℝ)) _
          fun E hE => (Finset.mem_filter.1 hE).2).trans ?_)
        rw [nsmul_eq_mul]
        exact mul_le_mul_of_nonneg_right hGc (by positivity)
      have h1' : (om (a j) : ℝ) ≤ (H φ χ k j).card := by exact_mod_cast h1
      linarith
    let b : L := mk h a h0.le (by linarith) hfit
    have hbp : cf b ≤ cf p := by
      intro j
      refine conf_le.2 fun z hz => ?_
      change a j z = true at hz
      by_cases hj : j < M
      · simpa [ha, ite_eq_left hj] using hz
      simp only [ha, ite_eq_right hj, decide_eq_true_eq] at hz
      by_contra hpz
      refine hz (Finset.mem_biUnion.2 ⟨⟨Z j, hZ j⟩, Finset.mem_filter.2
        ⟨(hM j (not_lt.1 hj)).1, ?_⟩, by simpa [Z] using hpz⟩)
      exact le_of_add_le_of_nonneg_left (hZk j) zero_le_one
    refine ⟨b, ⟨⟨(φ, χ, h, k, ⟨M, fun j => cf p j⟩), ?_⟩, h0⟩, ⟨hh2.le, hbp⟩,
      (le_max_left _ _).trans_lt hh1, fun j hj => ?_⟩
    · refine Prod.ext rfl (funext fun j => ?_)
      change (if h : j < M then cf p j else _) = a j
      simp only [ha, dite_eq_ite]
    · change cf p j ≤ a j
      simp only [ha, ite_eq_left (hj.trans_le hMn), le_refl]

/-! ### Inserting points -/

private def top : L :=
  mk 1 (fun _ _ => true) zero_le_one le_rfl (Or.inr fun j => by simp [om])

private lemma le_top' (x : L) : x ≤ top :=
  ⟨ht_le_one x, fun _ => conf_le.2 fun _ _ => rfl⟩

private def del (a : Conf) (f : (j : ℕ) → Fin (dd j)) (M : ℕ) : Conf :=
  fun j z => a j z && !(decide (M ≤ j ∧ z = f j))

private lemma del_apply (a : Conf) (f : (j : ℕ) → Fin (dd j)) (M j : ℕ) (z : Fin (dd j)) :
    del a f M j z = true ↔ a j z = true ∧ ¬ (M ≤ j ∧ z = f j) := by
  simp only [del, Bool.and_eq_true, Bool.not_eq_true', decide_eq_false_iff_not]

private lemma del_le (a : Conf) (f : (j : ℕ) → Fin (dd j)) (M : ℕ) : del a f M ≤ a :=
  fun _ => conf_le.2 fun _ h => ((del_apply _ _ _ _ _).1 h).1

private lemma del_eq (a : Conf) (f : (j : ℕ) → Fin (dd j)) {M j : ℕ} (h : j < M) :
    a j ≤ del a f M j :=
  conf_le.2 fun _ hz => (del_apply _ _ _ _ _).2 ⟨hz, fun h' => absurd h'.1 (not_le.2 h)⟩

private lemma om_del (a : Conf) (f : (j : ℕ) → Fin (dd j)) (M j : ℕ) :
    om (del a f M j) ≤ om (a j) + 1 := by
  classical
  have : om (del a f M j)
      ≤ (insert (f j) (Finset.univ.filter fun z => a j z = false)).card := by
    refine om_le_of_subset fun z hz => ?_
    rw [Finset.mem_insert, Finset.mem_filter]
    by_cases h : z = f j
    · exact Or.inl h
    refine Or.inr ⟨Finset.mem_univ _, ?_⟩
    simpa [del, h] using hz
  exact this.trans (Finset.card_insert_le _ _)

private lemma not_le_del {x : L} {f : (j : ℕ) → Fin (dd j)}
    (h : ∃ᶠ j in atTop, cf x j (f j) = true) (a : Conf) (M : ℕ) : ¬ cf x ≤ del a f M := by
  intro hle
  obtain ⟨j, hj, hM⟩ := (h.and_eventually (eventually_ge_atTop M)).exists
  exact ((del_apply _ _ _ _ _).1 (conf_le.1 (hle j) _ hj)).2 ⟨hM, rfl⟩

private lemma double_width {t u : ℝ} {j : ℕ} (h : 1 ≤ (t - u) * j) :
    2 * (2 : ℝ) ^ ((1 - t) * j) ≤ 2 ^ ((1 - u) * j) := by
  have : (2 : ℝ) * 2 ^ ((1 - t) * j) = 2 ^ (1 + (1 - t) * j) := by
    rw [Real.rpow_add two_pos, Real.rpow_one]
  rw [this]
  exact Real.rpow_le_rpow_of_exponent_le one_le_two (by linear_combination h)

private lemma insert_point {f : (j : ℕ) → Fin (dd j)} {H : Set L}
    (hf : ∀ x ∈ H, ∃ᶠ j in atTop, cf x j (f j) = true) (b : L) (n : ℕ) (r : ℝ)
    (hr : r < ht b) (hb : 0 < ht b) :
    ∃ s : L, s ≤ b ∧ Near n r b s ∧ 0 < ht s ∧ ht s < 1 ∧ ∀ x ∈ H, ¬ x ≤ s := by
  obtain ⟨u, hu1, hu2⟩ := exists_between (show max r 0 < ht b from max_lt hr hb)
  have hu0 : 0 < u := (le_max_right _ _).trans_lt hu1
  have hb1 : ht b ≤ 1 := ht_le_one b
  obtain ⟨N, hN⟩ := exists_nat_ge (1 / (ht b - u))
  set M := max n N with hM
  have hfit : Fits u (del (cf b) f M) := by
    refine Or.inr fun j => ?_
    by_cases hj : j < M
    · have h1 : om (del (cf b) f M j) ≤ om (cf b j) := om_anti (del_eq _ _ hj)
      have h1' : (om (del (cf b) f M j) : ℝ) ≤ om (cf b j) := by exact_mod_cast h1
      refine le_trans (by linarith) ((fits b hb j).trans
        (Real.rpow_le_rpow_of_exponent_le one_le_two ?_))
      exact mul_le_mul_of_nonneg_right (by linarith) j.cast_nonneg
    have h1 : (om (del (cf b) f M j) : ℝ) ≤ om (cf b j) + 1 := by
      exact_mod_cast om_del (cf b) f M j
    have h2 := fits b hb j
    have h3 : (0 : ℝ) ≤ om (cf b j) := Nat.cast_nonneg _
    have h4 : 1 ≤ (ht b - u) * j := by
      have h5 : (N : ℝ) ≤ j := by
        exact_mod_cast (le_max_right n N).trans (not_lt.1 hj)
      have h6 := hN.trans h5
      rw [div_le_iff₀ (by linarith)] at h6
      linear_combination h6
    have h7 := double_width h4
    linarith
  refine ⟨mk u (del (cf b) f M) hu0.le (by linarith) hfit, ⟨hu2.le, del_le _ _ _⟩,
    ⟨(le_max_left _ _).trans_lt hu1, fun j hj => del_eq _ _ (hj.trans_le (le_max_left _ _))⟩,
    hu0, hu2.trans_le hb1, fun x hx hle => ?_⟩
  exact not_le_del (hf x hx) _ _ hle.2

private lemma insert_seq {f : (j : ℕ) → Fin (dd j)} {H : Set L}
    (hf : ∀ x ∈ H, ∃ᶠ j in atTop, cf x j (f j) = true) (p b : L) (hp : 0 < ht p)
    (hpb : ht p ≤ ht b) :
    ∃ g : ℕ → L, Monotone g ∧ IsLUB (range g) p ∧ (∀ m, 0 < ht (g m) ∧ ht (g m) < ht p) ∧
      (∀ x ∈ H, ∀ m, ¬ x ≤ g m) ∧
      ∀ E : Set L, E.Nonempty → DirectedOn (· ≤ ·) E → ∀ s, IsLUB E s → p ≤ s →
        ∀ e0 ∈ E, b ≤ e0 → ∀ m, ∃ e ∈ E, g m ≤ e := by
  set t := ht p with htp
  have hp1 : t ≤ 1 := ht_le_one p
  obtain ⟨N, hN⟩ := exists_nat_ge (2 / t)
  have hNt : 2 ≤ (N : ℝ) * t := (div_le_iff₀ hp).1 hN
  have hN1 : 1 ≤ N := by
    rcases Nat.eq_zero_or_pos N with h | h
    · rw [h, Nat.cast_zero, zero_mul] at hNt
      linarith
    · exact h
  let M : ℕ → ℕ := fun m => N * 2 ^ (m + 1)
  have hMmono : Monotone M := fun a c h =>
    Nat.mul_le_mul_left _ (Nat.pow_le_pow_right two_pos (by omega))
  have hMm : ∀ m, m < M m := fun m => by
    have h1 : m + 1 < 2 ^ (m + 1) := Nat.lt_two_pow_self
    have h2 : 2 ^ (m + 1) ≤ N * 2 ^ (m + 1) := Nat.le_mul_of_pos_left _ hN1
    change m < N * 2 ^ (m + 1)
    omega
  let q : ℕ → ℝ := fun m => (1 / 2) ^ (m + 1)
  have hq0 : ∀ m, 0 < q m := fun m => by positivity
  have hq1 : ∀ m, q m < 1 := fun m => pow_lt_one₀ (by positivity) (by norm_num) (by omega)
  let u : ℕ → ℝ := fun m => t * (1 - q m)
  have hu0 : ∀ m, 0 < u m := fun m => mul_pos hp (by linarith [hq1 m])
  have hut : ∀ m, u m < t := fun m => by
    have := mul_pos hp (hq0 m)
    change t * (1 - q m) < t
    linear_combination this
  have humono : Monotone u := fun a c h => by
    have : q c ≤ q a := pow_le_pow_of_le_one (by positivity) (by norm_num) (by omega)
    exact mul_le_mul_of_nonneg_left (by linarith) hp.le
  let a : Conf := fun j z => cf p j z && cf b j z
  have hap : a ≤ cf p := fun j => conf_le.2 fun z h => by
    simp only [a, Bool.and_eq_true] at h
    exact h.1
  have hab : a ≤ cf b := fun j => conf_le.2 fun z h => by
    simp only [a, Bool.and_eq_true] at h
    exact h.2
  let c : ℕ → Conf := fun m j => if j < M m then cf p j else del a f (M m) j
  have hcp : ∀ m, c m ≤ cf p := by
    intro m j
    simp only [c]
    split
    · exact le_rfl
    · exact (del_le _ _ _ j).trans (hap j)
  have hfit : ∀ m, Fits (u m) (c m) := by
    intro m
    refine Or.inr fun j => ?_
    by_cases hj : j < M m
    · simp only [c, ite_eq_left hj]
      exact (fits p hp j).trans (Real.rpow_le_rpow_of_exponent_le one_le_two
        (mul_le_mul_of_nonneg_right (by linarith [hut m]) j.cast_nonneg))
    have hb0 : 0 < ht b := hp.trans_le hpb
    have hom : om (a j) ≤ om (cf p j) + om (cf b j) := by
      refine (om_le_of_subset (s := (Finset.univ.filter fun z => cf p j z = false) ∪
        (Finset.univ.filter fun z => cf b j z = false)) fun z hz => ?_).trans
        (Finset.card_union_le _ _)
      simpa [a, imp_iff_not_or] using hz
    have h1 : om (c m j) ≤ om (cf p j) + om (cf b j) + 1 := by
      simp only [c, ite_eq_right hj]
      exact (om_del _ _ _ _).trans (Nat.add_le_add_right hom 1)
    have h1' : (om (c m j) : ℝ) ≤ om (cf p j) + om (cf b j) + 1 := by exact_mod_cast h1
    have h2 := fits p hp j
    have h3 : (om (cf b j) : ℝ) + 1 ≤ 2 ^ ((1 - t) * j) :=
      (fits b hb0 j).trans (Real.rpow_le_rpow_of_exponent_le one_le_two
        (mul_le_mul_of_nonneg_right (by linarith) j.cast_nonneg))
    have h4 : 1 ≤ (t - u m) * j := by
      have h5 : (M m : ℝ) ≤ j := by exact_mod_cast not_lt.1 hj
      have h6 : (t - u m) * (M m : ℝ) = (N : ℝ) * t := by
        have h7 : q m * 2 ^ (m + 1) = 1 := by
          simp only [q]
          rw [← mul_pow]
          norm_num
        have h8 : (M m : ℝ) = N * 2 ^ (m + 1) := by simp [M]
        rw [h8]
        change (t - t * (1 - q m)) * ((N : ℝ) * 2 ^ (m + 1)) = N * t
        linear_combination (N : ℝ) * t * h7
      have := mul_le_mul_of_nonneg_left h5 (show 0 ≤ t - u m by linarith [hut m])
      linarith
    have h9 := double_width h4
    linarith
  let g : ℕ → L := fun m => mk (u m) (c m) (hu0 m).le (by linarith [hut m]) (hfit m)
  have hcfix : ∀ m j, j < M m → c m j = cf p j := fun m j h => ite_eq_left h
  have hmono : Monotone g := by
    intro x y hxy
    refine ⟨humono hxy, fun j => ?_⟩
    change c x j ≤ c y j
    by_cases hj : j < M y
    · rw [hcfix y j hj]
      exact hcp x j
    have hjx : ¬ j < M x := fun h => hj (h.trans_le (hMmono hxy))
    simp only [c, ite_eq_right hj, ite_eq_right hjx]
    refine conf_le.2 fun z hz => ?_
    rw [del_apply] at hz ⊢
    exact ⟨hz.1, fun h => hz.2 ⟨(hMmono hxy).trans h.1, h.2⟩⟩
  refine ⟨g, hmono, ⟨?_, fun w hw => ?_⟩, fun m => ⟨hu0 m, hut m⟩, fun x hx m hle => ?_, ?_⟩
  · rintro _ ⟨m, rfl⟩
    exact ⟨(hut m).le, hcp m⟩
  · refine ⟨?_, fun j => ?_⟩
    · have htend : Tendsto u atTop (𝓝 (t * (1 - 0))) :=
        (((tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by positivity)
          (by norm_num)).comp (tendsto_add_atTop_nat 1)).const_sub 1).const_mul t
      rw [sub_zero, mul_one] at htend
      exact le_of_tendsto' htend fun m => (hw ⟨m, rfl⟩).1
    · have h := (hw ⟨j, rfl⟩).2 j
      change c j j ≤ cf w j at h
      rwa [hcfix j j (hMm j)] at h
  · have h : cf x ≤ c m := hle.2
    have hle' : cf x ≤ del (cf p) f (M m) := by
      intro j
      refine conf_le.2 fun z hz => ?_
      have hcz := conf_le.1 (h j) z hz
      rw [del_apply]
      refine ⟨conf_le.1 (hcp m j) z hcz, fun hbad => ?_⟩
      simp only [c, ite_eq_right (not_lt.2 hbad.1)] at hcz
      exact ((del_apply _ _ _ _ _).1 hcz).2 hbad
    exact not_le_del (hf x hx) _ _ hle'
  · intro E hE hd s hs hps e0 he0 hbe m
    obtain ⟨e1, he1, h1, h2⟩ := approx hE hd hs ((hut m).trans_le hps.1) (M m)
    obtain ⟨e, he, h1e, h0e⟩ := hd _ he1 _ he0
    refine ⟨e, he, h1.le.trans h1e.1, fun j => ?_⟩
    change c m j ≤ cf e j
    by_cases hj : j < M m
    · rw [hcfix m j hj]
      exact (hps.2 j).trans ((h2 j hj).trans (h1e.2 j))
    simp only [c, ite_eq_right hj]
    exact (del_le _ _ _ j).trans ((hab j).trans ((hbe.2 j).trans (h0e.2 j)))

/-! ### The sub-dcpo -/

/-- The data produced by the transfinite recursion: at each stage nothing or a monotone sequence
of points is inserted, in such a way that no earlier point lies below a later one. -/
private structure Stages (R : Set L) where
  W : Type
  [order : LinearOrder W]
  [wf : WellFoundedLT W]
  seq : W → Option (ℕ → L)
  mono : ∀ α g, seq α = some g → Monotone g
  height : ∀ α g, seq α = some g → ∀ m, 0 < ht (g m) ∧ ht (g m) < 1
  stage : ∀ β α f g, seq β = some f → seq α = some g → β < α → ∀ k m, ¬ f k ≤ g m
  lub : ∀ α g, seq α = some g → ∃ β f k, seq β = some f ∧ IsLUB (range g) (f k)
  point : ∀ b ∈ R, ∀ (n : ℕ) (r : ℚ), (r : ℝ) < ht b →
    ∃ α g, seq α = some g ∧ g 0 ≤ b ∧ Near n r b (g 0)
  sequence : ∀ β f k, ∀ b ∈ insert top R, seq β = some f → ht (f k) ≤ ht b →
    ∃ α g, seq α = some g ∧ IsLUB (range g) (f k) ∧ (∀ m, ht (g m) < ht (f k)) ∧
      ∀ E : Set L, E.Nonempty → DirectedOn (· ≤ ·) E → ∀ s, IsLUB E s → f k ≤ s →
        ∀ e0 ∈ E, b ≤ e0 → ∀ m, ∃ e ∈ E, g m ≤ e

private lemma exists_stages {F : Set Slalom} (hmin : ∀ G : Set Slalom, Captures G → #F ≤ #G)
    (hunc : ℵ₀ < #F) (R : Set L) (hRc : #R ≤ #F) (hRpos : ∀ b ∈ R, 0 < ht b) :
    Nonempty (Stages R) := by
  classical
  have hinf : ℵ₀ ≤ #F := hunc.le
  let W := (#F).ord.ToType
  have hW : #W = #F := mk_ord_toType _
  have hWinf : Infinite W := infinite_iff.2 (hW ▸ hinf)
  have hIio : ∀ α : W, #(Iio α) < #F := fun α =>
    (mk_Iio_lt α (by rw [hW, Ordinal.type_toType])).trans_eq hW
  let RT : Set L := insert top R
  have hRT : #RT ≤ #F := mk_insert_le.trans
    ((add_le_add hRc (one_le_aleph0.trans hinf)).trans_eq (add_eq_self hinf))
  let Req := (R × ℕ × ℚ) ⊕ ((W × ℕ) × RT)
  have hReq : #Req ≤ #F := by
    have h1 : #(R × ℕ × ℚ) ≤ #F := by
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' hRc ((mk_le_aleph0 (α := ℕ × ℚ)).trans hinf)).trans_eq
        (mul_eq_self hinf)
    have h2 : #((W × ℕ) × RT) ≤ #F := by
      have h3 : #(W × ℕ) ≤ #F := by
        rw [mk_prod, lift_id, lift_id, hW]
        exact (mul_le_mul' le_rfl ((mk_le_aleph0 (α := ℕ)).trans hinf)).trans_eq
          (mul_eq_self hinf)
      rw [mk_prod, lift_id, lift_id]
      exact (mul_le_mul' h3 hRT).trans_eq (mul_eq_self hinf)
    rw [mk_sum, lift_id, lift_id]
    exact (add_le_add h1 h2).trans_eq (add_eq_self hinf)
  have hsched : ∃ req : W → Req, ∀ q, ∀ α, ∃ β, α < β ∧ req β = q := by
    have : Nonempty Req := ⟨Sum.inr ((Classical.arbitrary W, 0), ⟨top, mem_insert _ _⟩)⟩
    have h1 : #W = #(W × Req) := by
      rw [mk_prod, lift_id, lift_id, hW]
      exact (mul_eq_left hinf hReq (mk_ne_zero _)).symm
    obtain ⟨e⟩ := Cardinal.eq.1 h1
    refine ⟨fun w => (e w).2, fun q α => ?_⟩
    by_contra h
    have h2 : range (fun w => e.symm (w, q)) ⊆ insert α (Iio α) := by
      rintro _ ⟨w, rfl⟩
      rcases lt_trichotomy (e.symm (w, q)) α with h3 | h3 | h3
      · exact Or.inr h3
      · exact Or.inl h3
      · exact absurd ⟨_, h3, by simp⟩ h
    have h3 : #F ≤ #(insert α (Iio α) : Set W) := by
      have hinj : Function.Injective fun w => e.symm (w, q) :=
        fun a c h => (Prod.ext_iff.1 (e.symm.injective h)).1
      exact hW.symm.le.trans ((mk_range_eq _ hinj).symm.le.trans (mk_le_mk_of_subset h2))
    exact absurd (h3.trans mk_insert_le)
      (not_le.2 (add_lt_of_lt hinf (hIio α) (one_lt_aleph0.trans hunc)))
  obtain ⟨req, hreq⟩ := hsched
  let old : (α : W) → ((β : W) → β < α → Option (ℕ → L)) → Set L := fun α prev =>
    {x | ∃ β, ∃ h : β < α, ∃ g, prev β h = some g ∧ ∃ m, g m = x}
  let Good : (α : W) → ((β : W) → β < α → Option (ℕ → L)) → (ℕ → L) → Prop := fun α prev g =>
    Monotone g ∧ (∀ m, 0 < ht (g m) ∧ ht (g m) < 1) ∧ (∀ x ∈ old α prev, ∀ m, ¬ x ≤ g m) ∧
      Sum.elim (fun q : R × ℕ × ℚ => (∀ m, g m = g 0) ∧ g 0 ≤ q.1.val ∧
          Near q.2.1 q.2.2 q.1.val (g 0))
        (fun q : (W × ℕ) × RT => ∃ h : q.1.1 < α, ∃ f, prev q.1.1 h = some f ∧
          IsLUB (range g) (f q.1.2) ∧ (∀ m, ht (g m) < ht (f q.1.2)) ∧
          ∀ E : Set L, E.Nonempty → DirectedOn (· ≤ ·) E → ∀ s, IsLUB E s → f q.1.2 ≤ s →
            ∀ e0 ∈ E, q.2.val ≤ e0 → ∀ m, ∃ e ∈ E, g m ≤ e) (req α)
  let seq : W → Option (ℕ → L) := wellFounded_lt.fix fun α prev =>
    if h : ∃ g, Good α prev g then some h.choose else none
  have hseq : ∀ α, seq α =
      if h : ∃ g, Good α (fun β _ => seq β) g then some h.choose else none := fun α =>
    wellFounded_lt.fix_eq _ α
  have hgood : ∀ α g, seq α = some g → Good α (fun β _ => seq β) g := by
    intro α g hg
    rw [hseq] at hg
    split at hg
    · rename_i h
      rw [← Option.some.inj hg]
      exact h.choose_spec
    · exact absurd hg (by simp)
  have hex : ∀ α, (∃ g, Good α (fun β _ => seq β) g) →
      ∃ g, seq α = some g ∧ Good α (fun β _ => seq β) g := fun α h =>
    ⟨h.choose, by rw [hseq, dite_eq_left h], h.choose_spec⟩
  have havoid : ∀ α, ∃ f : (j : ℕ) → Fin (dd j),
      ∀ x ∈ old α (fun β _ => seq β), ∃ᶠ j in atTop, cf x j (f j) = true := by
    intro α
    refine avoid hmin _ ?_ ?_
    · have h1 : old α (fun β _ => seq β) ⊆
          range fun q : Iio α × ℕ => (seq q.1.val).elim top fun g => g q.2 := by
        rintro x ⟨β, h, g, hg, m, rfl⟩
        exact ⟨(⟨β, h⟩, m), by simp [hg]⟩
      refine (mk_le_mk_of_subset h1).trans_lt (mk_range_le.trans_lt ?_)
      rw [mk_prod, lift_id, lift_id, mk_nat]
      exact mul_lt_of_lt hinf (hIio α) hunc
    · rintro x ⟨β, _h, g, hg, m, rfl⟩
      exact ((hgood β g hg).2.1 m).1
  -- insertion of a single point
  have hpoint : ∀ (b : R) (n : ℕ) (r : ℚ), (r : ℝ) < ht b.val →
      ∃ α g, seq α = some g ∧ g 0 ≤ b.val ∧ Near n r b.val (g 0) := by
    intro b n r hr
    obtain ⟨α, -, hα⟩ := hreq (Sum.inl (b, n, r)) (Classical.arbitrary W)
    obtain ⟨f, hf⟩ := havoid α
    obtain ⟨s, hsb, hsn, hs0, hs1, hsH⟩ := insert_point hf b.val n r hr (hRpos _ b.property)
    have : ∃ g, Good α (fun β _ => seq β) g := by
      refine ⟨fun _ => s, monotone_const, fun _ => ⟨hs0, hs1⟩, fun x hx _ => hsH x hx, ?_⟩
      rw [hα]
      exact ⟨fun _ => rfl, hsb, hsn⟩
    obtain ⟨g, hg, hG⟩ := hex α this
    have h := hG.2.2.2
    rw [hα] at h
    exact ⟨α, g, hg, h.2.1, h.2.2⟩
  -- insertion of a sequence below an old point
  have hsequence : ∀ β f k (b : RT), seq β = some f → ht (f k) ≤ ht b.val →
      ∃ α g, seq α = some g ∧ IsLUB (range g) (f k) ∧ (∀ m, ht (g m) < ht (f k)) ∧
        ∀ E : Set L, E.Nonempty → DirectedOn (· ≤ ·) E → ∀ s, IsLUB E s → f k ≤ s →
          ∀ e0 ∈ E, b.val ≤ e0 → ∀ m, ∃ e ∈ E, g m ≤ e := by
    intro β f k b hf hkb
    obtain ⟨α, hβα, hα⟩ := hreq (Sum.inr ((β, k), b)) β
    obtain ⟨c, hc⟩ := havoid α
    have hk := (hgood β f hf).2.1 k
    obtain ⟨g, hmono, hlub, hht, havd, happ⟩ := insert_seq hc (f k) b.val hk.1 hkb
    have : ∃ g, Good α (fun β _ => seq β) g := by
      refine ⟨g, hmono, fun m => ⟨(hht m).1, (hht m).2.trans hk.2⟩, havd, ?_⟩
      rw [hα]
      exact ⟨hβα, f, hf, hlub, fun m => (hht m).2, happ⟩
    obtain ⟨g', hg', hG⟩ := hex α this
    have h := hG.2.2.2
    rw [hα] at h
    obtain ⟨_h, f', hf', h'⟩ := h
    have : f' = f := Option.some.inj (hf'.symm.trans hf)
    subst this
    exact ⟨α, g', hg', h'⟩
  have hstage : ∀ β α f g, seq β = some f → seq α = some g → β < α → ∀ k m, ¬ f k ≤ g m :=
    fun β α f g hf hg h k m => (hgood α g hg).2.2.1 _ ⟨β, h, f, hf, k, rfl⟩ m
  have hlub : ∀ α g, seq α = some g → ∃ β f k, seq β = some f ∧ IsLUB (range g) (f k) := by
    intro α g hg
    have h := (hgood α g hg).2.2.2
    cases hq : req α with
    | inl q =>
      rw [hq] at h
      have hr : range g = {g 0} := by
        ext x
        constructor
        · rintro ⟨m, rfl⟩
          exact h.1 m
        · rintro rfl
          exact ⟨0, rfl⟩
      exact ⟨α, g, 0, hg, hr ▸ isLUB_singleton⟩
    | inr q =>
      rw [hq] at h
      obtain ⟨_h, f, hf, hlub, -⟩ := h
      exact ⟨q.1.1, f, q.1.2, hf, hlub⟩
  exact ⟨{
    W := W
    seq := seq
    mono := fun α g hg => (hgood α g hg).1
    height := fun α g hg => (hgood α g hg).2.1
    stage := hstage
    lub := hlub
    point := fun b hb n r hr => hpoint ⟨b, hb⟩ n r hr
    sequence := fun β f k b hb hf h => hsequence β f k ⟨b, hb⟩ hf h }⟩

/-- There is a sub-dcpo of the ambient poset which omits the top, is dense from below, and
satisfies a relative form of meet-continuity. -/
private lemma exists_subdcpo :
    ∃ D : Set L, (∃ x, x ∈ D) ∧ top ∉ D ∧
      (∀ E ⊆ D, E.Nonempty → DirectedOn (· ≤ ·) E → ∀ s, IsLUB E s → s ∈ D) ∧
      (∀ V : Set L, IsScottOpen V → ∀ p ∈ V, ∃ d ∈ D, d ∈ V ∧ d ≤ p) ∧
      (∀ U : Set D, IsScottOpen U → ∀ q ∈ U, ∀ E : Set L, E.Nonempty →
        DirectedOn (· ≤ ·) E → ∀ s, IsLUB E s → q.val ≤ s →
          ∃ u ∈ U, u ≤ q ∧ ∃ e ∈ E, u.val ≤ e) := by
  classical
  obtain ⟨F, hF, hmin⟩ := exists_min
  obtain ⟨R, hRc, hRpos, hRd⟩ := dense_family F hF
  obtain ⟨T⟩ := exists_stages hmin (aleph0_lt_of_captures hF) R hRc hRpos
  let := T.order
  have := T.wf
  let D : Set L := {x | ht x = 0 ∨ ∃ α g m, T.seq α = some g ∧ g m = x}
  have hmemD : ∀ α g m, T.seq α = some g → g m ∈ D := fun α g m h => Or.inr ⟨α, g, m, h, rfl⟩
  have hsel : ∀ x ∈ D, 0 < ht x → ∃ α g m, T.seq α = some g ∧ g m = x := fun x hx h =>
    hx.resolve_left h.ne'
  have hlubD : ∀ α g, T.seq α = some g → ∃ p ∈ D, IsLUB (range g) p := by
    intro α g hg
    obtain ⟨β, f, k, hf, h⟩ := T.lub α g hg
    exact ⟨f k, hmemD β f k hf, h⟩
  have htop : top ∉ D := by
    rintro (h | ⟨α, g, m, hg, h⟩)
    · exact one_ne_zero (show (1 : ℝ) = 0 from h)
    · have := (T.height α g hg m).2
      rw [h] at this
      exact lt_irrefl (1 : ℝ) this
  have hzero : ∀ x : L, ht x = 0 → x ∈ D := fun x h => Or.inl h
  refine ⟨D, ⟨mk 0 (fun _ _ => false) le_rfl zero_le_one (Or.inl rfl), hzero _ rfl⟩, htop,
    ?_, ?_, ?_⟩
  · intro E hED hE hd s hs
    by_cases hall : ∀ x ∈ E, ht x = 0
    · refine hzero s ?_
      rw [(lub_spec hE hs).1]
      have : ht '' E = {0} := by
        ext r
        constructor
        · rintro ⟨x, hx, rfl⟩
          exact hall x hx
        · rintro rfl
          obtain ⟨x, hx⟩ := hE
          exact ⟨x, hx, hall x hx⟩
      rw [this, csSup_singleton]
    push Not at hall
    obtain ⟨x0, hx0, hx0'⟩ := hall
    have hx0pos : 0 < ht x0 := lt_of_le_of_ne (ht_nonneg _) hx0'.symm
    let A : Set T.W := {α | ∃ g m, T.seq α = some g ∧ g m ∈ E ∧ 0 < ht (g m)}
    have hA : A.Nonempty := by
      obtain ⟨α, g, m, hg, h⟩ := hsel x0 (hED hx0) hx0pos
      exact ⟨α, g, m, hg, h ▸ hx0, h ▸ hx0pos⟩
    obtain ⟨α, ⟨g, m, hg, hxE, hxpos⟩, hαmin⟩ := wellFounded_lt.has_min A hA
    set x := g m with hx
    let Ex : Set L := {y | y ∈ E ∧ x ≤ y}
    have hExne : Ex.Nonempty := ⟨x, hxE, le_rfl⟩
    have hExd : DirectedOn (· ≤ ·) Ex := by
      rintro a ⟨ha, hxa⟩ c ⟨hc, -⟩
      obtain ⟨e, he, h1, h2⟩ := hd a ha c hc
      exact ⟨e, ⟨he, hxa.trans h1⟩, h1, h2⟩
    have hExs : IsLUB Ex s := by
      refine ⟨fun y hy => hs.1 hy.1, fun w hw => hs.2 fun y hy => ?_⟩
      obtain ⟨e, he, h1, h2⟩ := hd x hxE y hy
      exact h2.trans (hw ⟨he, h1⟩)
    have hExg : ∀ y ∈ Ex, ∃ k, g k = y := by
      intro y hy
      have hypos : 0 < ht y := hxpos.trans_le hy.2.1
      obtain ⟨β, f, k, hf, hk⟩ := hsel y (hED hy.1) hypos
      have hβ : β ∈ A := ⟨f, k, hf, hk ▸ hy.1, hk ▸ hypos⟩
      rcases lt_trichotomy α β with h | h | h
      · exact absurd (hk ▸ hy.2) (T.stage α β g f hg hf h m k)
      · rw [← h, hg] at hf
        exact ⟨k, Option.some.inj hf ▸ hk⟩
      · exact absurd h (hαmin β hβ)
    have hmono : Monotone g := T.mono α g hg
    by_cases hcof : ∀ n, ∃ y ∈ Ex, g n ≤ y
    · obtain ⟨p, hpD, hp⟩ := hlubD α g hg
      have : s = p := by
        refine le_antisymm (hExs.2 fun y hy => ?_) (hp.2 ?_)
        · obtain ⟨k, rfl⟩ := hExg y hy
          exact hp.1 ⟨k, rfl⟩
        · rintro _ ⟨n, rfl⟩
          obtain ⟨y, hy, h⟩ := hcof n
          exact h.trans (hExs.1 hy)
      exact this ▸ hpD
    · push Not at hcof
      obtain ⟨n, hn⟩ := hcof
      let I : Set ℕ := {k | g k ∈ Ex}
      have hIfin : I.Finite := (finite_Iio n).subset fun k hk => by
        by_contra h
        exact hn _ hk (hmono (not_lt.1 h))
      have hIne : I.Nonempty := by
        obtain ⟨y, hy⟩ := hExne
        obtain ⟨k, rfl⟩ := hExg y hy
        exact ⟨k, hy⟩
      obtain ⟨k, hk, hkmax⟩ := hIfin.exists_maximalFor id I hIne
      have hgreatest : IsGreatest Ex (g k) := by
        refine ⟨hk, fun y hy => ?_⟩
        obtain ⟨e, he, h1, h2⟩ := hExd y hy (g k) hk
        obtain ⟨i, rfl⟩ := hExg e he
        have : i ≤ k := by
          rcases le_total i k with h | h
          · exact h
          · exact hkmax he h
        exact h1.trans (hmono this)
      exact hExs.unique hgreatest.isLUB ▸ hmemD α g k hg
  · intro V hV p hp
    rcases (ht_nonneg p).eq_or_lt with h0 | h0
    · exact ⟨p, hzero p h0.symm, hp, le_rfl⟩
    obtain ⟨n, r, hr, hb⟩ := basis hV hp
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hr
    obtain ⟨q', hq'1, hq'2⟩ := exists_rat_btwn hq2
    obtain ⟨b, hbR, hbp, hbn⟩ := hRd p h0 n q' hq'2
    obtain ⟨α, g, hg, hdb, hdn⟩ := T.point b hbR n q (hq'1.trans hbn.1)
    refine ⟨g 0, hmemD α g 0 hg,
      hb (g 0) ⟨hq1.trans hdn.1, fun j hj => (hbn.2 j hj).trans (hdn.2 j hj)⟩, hdb.trans hbp⟩
  · intro U hU q hqU E hE hd s hs hqs
    have hinacc : ∀ (G : Set L) (hG : G ⊆ D), G.Nonempty → DirectedOn (· ≤ ·) G →
        ∀ p : D, p ∈ U → IsLUB G p.val → ∃ y : D, y.val ∈ G ∧ y ∈ U := by
      intro G hG hne hdir p hpU hlub
      let G' : Set D := {y | y.val ∈ G}
      have hne' : G'.Nonempty := by
        obtain ⟨y, hy⟩ := hne
        exact ⟨⟨y, hG hy⟩, hy⟩
      have hdir' : DirectedOn (· ≤ ·) G' := by
        intro a ha c hc
        obtain ⟨e, he, h1, h2⟩ := hdir a.val ha c.val hc
        exact ⟨⟨e, hG he⟩, he, h1, h2⟩
      have hlub' : IsLUB G' p :=
        ⟨fun y hy => hlub.1 hy, fun w hw => hlub.2 fun y hy =>
          hw (show (⟨y, hG hy⟩ : D) ∈ G' from hy)⟩
      exact hU.2 G' hne' hdir' p hlub' hpU
    rcases (ht_nonneg q.val).eq_or_lt with h0 | h0
    · let meet : L → L := fun e => mk 0 (fun j z => cf q.val j z && cf e j z)
        le_rfl zero_le_one (Or.inl rfl)
      have hmeetq : ∀ e, meet e ≤ q.val := fun e =>
        ⟨ht_nonneg _, fun j => conf_le.2 fun z h => by
          change (cf q.val j z && cf e j z) = true at h
          rw [Bool.and_eq_true] at h
          exact h.1⟩
      have hmeete : ∀ e, meet e ≤ e := fun e =>
        ⟨ht_nonneg _, fun j => conf_le.2 fun z h => by
          change (cf q.val j z && cf e j z) = true at h
          rw [Bool.and_eq_true] at h
          exact h.2⟩
      have hmeetmono : Monotone meet := fun a c h =>
        ⟨le_rfl, fun j => conf_le.2 fun z hz => by
          change (cf q.val j z && cf a j z) = true at hz
          change (cf q.val j z && cf c j z) = true
          rw [Bool.and_eq_true] at hz ⊢
          exact ⟨hz.1, conf_le.1 (h.2 j) z hz.2⟩⟩
      have hlub : IsLUB (meet '' E) q.val := by
        refine ⟨?_, fun w hw => ⟨h0.symm.le.trans (ht_nonneg w), fun j => conf_le.2 fun z hz => ?_⟩⟩
        · rintro _ ⟨e, -, rfl⟩
          exact hmeetq e
        obtain ⟨e, he, hez⟩ := ((lub_spec hE hs).2 j z).1 (conf_le.1 (hqs.2 j) z hz)
        refine conf_le.1 ((hw ⟨e, he, rfl⟩).2 j) z ?_
        change (cf q.val j z && cf e j z) = true
        rw [Bool.and_eq_true]
        exact ⟨hz, hez⟩
      have hdir : DirectedOn (· ≤ ·) (meet '' E) := by
        rintro _ ⟨a, ha, rfl⟩ _ ⟨c, hc, rfl⟩
        obtain ⟨e, he, h1, h2⟩ := hd a ha c hc
        exact ⟨meet e, ⟨e, he, rfl⟩, hmeetmono h1, hmeetmono h2⟩
      obtain ⟨y, ⟨e, he, hey⟩, hyU⟩ := hinacc (meet '' E)
        (by
          rintro _ ⟨e, -, rfl⟩
          exact hzero _ rfl)
        (hE.image _) hdir q hqU hlub
      refine ⟨y, hyU, ?_, e, he, hey ▸ hmeete e⟩
      exact Subtype.coe_le_coe.1 (hey ▸ hmeetq e)
    · obtain ⟨β, f, k, hf, hfk⟩ := hsel q.val q.property h0
      obtain ⟨α, g, hg, hlub, hht, -⟩ := T.sequence β f k top (mem_insert _ _) hf (ht_le_one _)
      rw [hfk] at hlub hht
      have hgD : range g ⊆ D := by
        rintro _ ⟨m, rfl⟩
        exact hmemD α g m hg
      have hmono : Monotone g := T.mono α g hg
      obtain ⟨p, ⟨m, hm⟩, hpU⟩ := hinacc (range g) hgD (range_nonempty g)
        hmono.directed_le.directedOn_range q hqU hlub
      have hp0 : 0 < ht p.val := hm ▸ (T.height α g hg m).1
      have hpq : ht p.val < ht q.val := hm ▸ hht m
      obtain ⟨r, hr1, hr2⟩ := exists_between (hpq.trans_le hqs.1)
      obtain ⟨e0, he0, hre0, -⟩ := approx hE hd hs hr2 0
      have he0pos : 0 < ht e0 := hp0.trans (hr1.trans hre0)
      obtain ⟨b, hbR, hbe, hbn⟩ := hRd e0 he0pos 0 r hre0
      have hpb : ht (g m) ≤ ht b := by
        rw [hm]
        exact (hr1.trans hbn.1).le
      obtain ⟨α', g', hg', hlub', -, happ⟩ :=
        T.sequence α g m b (mem_insert_of_mem _ hbR) hg hpb
      rw [hm] at hlub' happ
      have hg'D : range g' ⊆ D := by
        rintro _ ⟨i, rfl⟩
        exact hmemD α' g' i hg'
      have hmono' : Monotone g' := T.mono α' g' hg'
      obtain ⟨u, ⟨i, hi⟩, huU⟩ := hinacc (range g') hg'D (range_nonempty g')
        hmono'.directed_le.directedOn_range p hpU hlub'
      have hup : u.val ≤ p.val := hlub'.1 ⟨i, hi⟩
      have hpq' : p.val ≤ q.val := hlub.1 ⟨m, hm⟩
      obtain ⟨e, he, h⟩ := happ E hE hd s hs (hpq'.trans hqs) e0 he0 hbe i
      exact ⟨u, huU, Subtype.coe_le_coe.1 (hup.trans hpq'), e, he, hi ▸ h⟩

/-! ### The counterexample -/

/-- Not every meet-continuous dcpo with a core-compact Scott space is sober. -/
theorem disproved : ¬ XuZhaoMeetContinuousCoreCompactScottSober := by
  intro hconj
  obtain ⟨D, ⟨x0, hx0⟩, htop, hsub, hdense, htrans⟩ := exists_subdcpo
  -- suprema in `D` agree with ambient suprema
  have hval : ∀ E : Set D, E.Nonempty → DirectedOn (· ≤ ·) E →
      ∃ s : D, IsLUB E s ∧ IsLUB (Subtype.val '' E) s.val := by
    intro E hE hd
    have hd' : DirectedOn (· ≤ ·) (Subtype.val '' E) := by
      rintro _ ⟨a, ha, rfl⟩ _ ⟨c, hc, rfl⟩
      obtain ⟨e, he, h1, h2⟩ := hd a ha c hc
      exact ⟨e.val, mem_image_of_mem _ he, h1, h2⟩
    obtain ⟨s, hs, -⟩ := exists_lub _ (hE.image Subtype.val)
    have hsD : s ∈ D := hsub _ (by
      rintro _ ⟨y, -, rfl⟩
      exact y.property) (hE.image _) hd' s hs
    exact ⟨⟨s, hsD⟩, ⟨fun y hy => hs.1 (mem_image_of_mem _ hy), fun w hw => hs.2 (by
      rintro _ ⟨y, hy, rfl⟩
      exact hw hy)⟩, hs⟩
  have hlub : ∀ E : Set D, E.Nonempty → DirectedOn (· ≤ ·) E → ∀ s : D, IsLUB E s →
      IsLUB (Subtype.val '' E) s.val := by
    intro E hE hd s hs
    obtain ⟨s', hs', h⟩ := hval E hE hd
    rwa [hs.unique hs']
  have hdir : ∀ E : Set D, DirectedOn (· ≤ ·) E → DirectedOn (· ≤ ·) (Subtype.val '' E) := by
    rintro E hd _ ⟨a, ha, rfl⟩ _ ⟨c, hc, rfl⟩
    obtain ⟨e, he, h1, h2⟩ := hd a ha c hc
    exact ⟨e.val, mem_image_of_mem _ he, h1, h2⟩
  have hres : ∀ V : Set L, IsScottOpen V → IsScottOpen (Subtype.val ⁻¹' V : Set D) := by
    intro V hV
    refine ⟨fun x hx y hxy => hV.1 _ hx _ hxy, fun E hE hd s hs hsV => ?_⟩
    obtain ⟨_, ⟨y, hy, rfl⟩, hyV⟩ :=
      hV.2 _ (hE.image _) (hdir E hd) s.val (hlub E hE hd s hs) hsV
    exact ⟨y, hy, hyV⟩
  let up : Set D → Set L := fun U => {y | ∃ u ∈ U, u.val ≤ y}
  have hext : ∀ U : Set D, IsScottOpen U → IsScottOpen (up U) := by
    intro U hU
    refine ⟨fun x ⟨u, hu, hux⟩ y hxy => ⟨u, hu, hux.trans hxy⟩,
      fun E hE hd s hs ⟨u, hu, hus⟩ => ?_⟩
    obtain ⟨u', hu', -, e, he, h⟩ := htrans U hU u hu E hE hd s hs hus
    exact ⟨e, he, u', hu', h⟩
  have hback : ∀ U : Set D, IsScottOpen U → ∀ y : D, y.val ∈ up U → y ∈ U :=
    fun U hU y ⟨u, hu, h⟩ => hU.1 u hu y h
  let t : TopologicalSpace D :=
    { IsOpen := fun U => IsScottOpen U
      isOpen_univ := ⟨fun _ _ _ _ => trivial, fun E hE _ _ _ _ => by simpa using hE⟩
      isOpen_inter := fun U V hU hV => by
        refine ⟨fun x hx y hxy => ⟨hU.1 x hx.1 y hxy, hV.1 x hx.2 y hxy⟩,
          fun E hE hd s hs hsm => ?_⟩
        obtain ⟨a, ha, haU⟩ := hU.2 E hE hd s hs hsm.1
        obtain ⟨c, hc, hcV⟩ := hV.2 E hE hd s hs hsm.2
        obtain ⟨e, he, h1, h2⟩ := hd a ha c hc
        exact ⟨e, he, hU.1 a haU e h1, hV.1 c hcV e h2⟩
      isOpen_sUnion := fun 𝒰 h => by
        refine ⟨fun x ⟨U, hU, hx⟩ y hxy => ⟨U, hU, (h U hU).1 x hx y hxy⟩,
          fun E hE hd s hs ⟨U, hU, hsU⟩ => ?_⟩
        obtain ⟨e, he, heU⟩ := (h U hU).2 E hE hd s hs hsU
        exact ⟨e, he, U, hU, heU⟩ }
  have hdcpo : IsDCPO D := fun E hE hd => by
    obtain ⟨s, hs, -⟩ := hval E hE hd
    exact ⟨s, hs⟩
  have hmeet : IsMeetContinuousDCPO D := by
    refine ⟨hdcpo, fun x E s hE hd hs hxs U hU hxU => ?_⟩
    obtain ⟨u, hu, hux, e, ⟨d, hd', rfl⟩, hue⟩ :=
      htrans U hU x hxU _ (hE.image _) (hdir E hd) s.val (hlub E hE hd s hs) hxs
    exact ⟨u, hu, hux, d, hd', hue⟩
  have hcore : @IsCoreCompactSpace D t := by
    intro x U hU hxU
    obtain ⟨V, K, hV, hxV, hVK, hK, hKU⟩ :=
      local_compact (hext U hU) (x := x.val) ⟨x, hxU, le_rfl⟩
    refine ⟨Subtype.val ⁻¹' V, hres V hV, hxV, fun y hy => hback U hU y (hKU (hVK hy)), ?_⟩
    intro 𝒰 h𝒰 hcov
    have hopen : ∀ W : 𝒰, IsOpen (up W.val) := fun W => scott_isOpen (hext _ (h𝒰 _ W.property))
    have hKcov : K ⊆ ⋃ W : 𝒰, up W.val := by
      intro y hy
      obtain ⟨u, hu, huy⟩ := hKU hy
      obtain ⟨W, hW, huW⟩ := hcov hu
      exact mem_iUnion.2 ⟨⟨W, hW⟩, u, huW, huy⟩
    obtain ⟨F, hF⟩ := hK.elim_finite_subcover (fun W : 𝒰 => up W.val) hopen hKcov
    classical
    refine ⟨F.image Subtype.val, fun W hW => ?_, fun y hy => ?_⟩
    · obtain ⟨W', -, rfl⟩ := Finset.mem_image.1 hW
      exact W'.property
    · obtain ⟨W, hW, hyW⟩ := mem_iUnion₂.1 (hF (hVK hy))
      exact mem_iUnion₂.2 ⟨W.val, Finset.mem_image_of_mem _ hW, hback _ (h𝒰 _ W.property) y hyW⟩
  have hsober := hconj D t hmeet (fun _ => Iff.rfl) hcore
  have hirr : IsIrreducible (univ : Set D) := by
    refine ⟨⟨⟨x0, hx0⟩, trivial⟩, fun U V hU hV ⟨a, _, ha⟩ ⟨c, _, hc⟩ => ?_⟩
    have hUV : IsScottOpen (up U ∩ up V) := by
      have h1 := hext U hU
      have h2 := hext V hV
      refine ⟨fun x hx y hxy => ⟨h1.1 x hx.1 y hxy, h2.1 x hx.2 y hxy⟩,
        fun E hE hd s hs hsm => ?_⟩
      obtain ⟨a, ha, haU⟩ := h1.2 E hE hd s hs hsm.1
      obtain ⟨c, hc, hcV⟩ := h2.2 E hE hd s hs hsm.2
      obtain ⟨e, he, h3, h4⟩ := hd a ha c hc
      exact ⟨e, he, h1.1 a haU e h3, h2.1 c hcV e h4⟩
    obtain ⟨d, hdD, hdUV, -⟩ := hdense _ hUV top
      ⟨⟨a, ha, le_top' _⟩, ⟨c, hc, le_top' _⟩⟩
    exact ⟨⟨d, hdD⟩, trivial, hback U hU ⟨d, hdD⟩ hdUV.1, hback V hV ⟨d, hdD⟩ hdUV.2⟩
  obtain ⟨g, hg, -⟩ := hsober univ isClosed_univ hirr
  have hV : IsScottOpen {y : L | ¬ y ≤ g.val} := by
    refine ⟨fun x hx y hxy h => hx (hxy.trans h), fun E _ _ s hs hsg => ?_⟩
    by_contra h
    refine hsg (hs.2 fun e he => ?_)
    by_contra h'
    exact h ⟨e, he, h'⟩
  obtain ⟨d, hdD, hdg, -⟩ := hdense _ hV top fun h => by
    have : top = g.val := le_antisymm h (le_top' _)
    exact htop (this ▸ g.property)
  have hmem : (⟨d, hdD⟩ : D) ∈ closure ({g} : Set D) := hg ▸ mem_univ _
  obtain ⟨y, hy, rfl : y = g⟩ := mem_closure_iff.1 hmem _ (hres _ hV) hdg
  exact hy le_rfl

end TopologyByExample.OpenProblems.Resolved.TbeOp2271
