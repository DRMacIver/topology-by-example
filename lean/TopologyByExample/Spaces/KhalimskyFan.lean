/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.PathConnected
public import TopologyByExample.Theorems.GridProperties

/-!
# The Khalimsky fan

The *Khalimsky fan* consists of countably many copies of the Khalimsky ray `ℕ` (where even points
are open singletons and odd points `n` have minimal neighbourhood `{n - 1, n, n + 1}`) together with
a common limit point `top`, whose neighbourhoods contain a tail `[N_i, ∞)` of each ray `i`.

## Main results

* `KhalimskyFan.instCountable`: countable.
* `KhalimskyFan.instScatteredSpace`: scattered.
* `KhalimskyFan.not_firstCountableTopology`: not first countable (by diagonalisation at `top`).
* `KhalimskyFan.instLocallyPathConnectedSpace`: locally path connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

/-- The Khalimsky fan: a limit point `top` together with countably many Khalimsky rays `ray i n`
(`i, n : ℕ`), where even `n` are open singletons and odd `n` have minimal neighbourhood
`{n - 1, n, n + 1}`. -/
inductive KhalimskyFan : Type
  | top
  | ray (i n : ℕ)
  deriving DecidableEq

namespace KhalimskyFan

/-- The topology on the Khalimsky fan: on each ray, any open set containing an odd point contains
its two neighbours; any open set containing `top` contains a tail of every ray. -/
instance instTopologicalSpace : TopologicalSpace KhalimskyFan where
  IsOpen U :=
    (∀ i n, n % 2 = 1 → ray i n ∈ U → ray i (n - 1) ∈ U ∧ ray i (n + 1) ∈ U) ∧
    (top ∈ U → ∀ i, ∃ N, ∀ n, N ≤ n → ray i n ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ ⟨trivial, trivial⟩, fun _ _ ↦ ⟨0, fun _ _ ↦ trivial⟩⟩
  isOpen_inter s t hs ht :=
    ⟨fun i n hn hst ↦
      ⟨⟨(hs.1 i n hn hst.1).1, (ht.1 i n hn hst.2).1⟩,
       ⟨(hs.1 i n hn hst.1).2, (ht.1 i n hn hst.2).2⟩⟩,
     fun htop i ↦ by
      obtain ⟨N₁, hN₁⟩ := hs.2 htop.1 i
      obtain ⟨N₂, hN₂⟩ := ht.2 htop.2 i
      exact ⟨max N₁ N₂, fun n hn ↦ ⟨hN₁ n (le_of_max_le_left hn), hN₂ n (le_of_max_le_right hn)⟩⟩⟩
  isOpen_sUnion S hS :=
    ⟨fun i n hn ⟨t, htS, hnt⟩ ↦
      ⟨⟨t, htS, ((hS t htS).1 i n hn hnt).1⟩, ⟨t, htS, ((hS t htS).1 i n hn hnt).2⟩⟩,
     fun ⟨t, htS, htop⟩ i ↦ by
      obtain ⟨N, hN⟩ := (hS t htS).2 htop i
      exact ⟨N, fun n hn ↦ ⟨t, htS, hN n hn⟩⟩⟩

/-- The Khalimsky fan is nonempty. -/
instance instNonempty : Nonempty KhalimskyFan := ⟨top⟩

/-- The Khalimsky fan has at least two points. -/
instance instNontrivial : Nontrivial KhalimskyFan := ⟨⟨top, ray 0 0, by simp⟩⟩

/-- The Khalimsky fan is countable. -/
instance instCountable : Countable KhalimskyFan := by
  let f : KhalimskyFan → Option (ℕ × ℕ)
    | top => none
    | ray i n => some (i, n)
  have hf : Function.Injective f := by
    intro x y h
    cases x <;> cases y <;> simp_all [f]
  exact hf.countable

/-! ### Basic open sets -/

/-- Even ray points are isolated. -/
lemma isOpen_singleton_even (i n : ℕ) (hn : n % 2 = 0) :
    IsOpen ({ray i n} : Set KhalimskyFan) := by
  refine ⟨fun j m hm hmem ↦ ?_, fun htop ↦ ?_⟩
  · simp only [mem_singleton_iff, ray.injEq] at hmem
    omega
  · simp at htop

/-- The minimal open neighbourhood `{ray i (n - 1), ray i n, ray i (n + 1)}` of an odd ray point. -/
def oddNbhd (i n : ℕ) : Set KhalimskyFan := {ray i (n - 1), ray i n, ray i (n + 1)}

lemma isOpen_oddNbhd (i n : ℕ) (hn : n % 2 = 1) : IsOpen (oddNbhd i n) := by
  refine ⟨fun j m hm hmem ↦ ?_, fun htop ↦ ?_⟩
  · simp only [oddNbhd, mem_insert_iff, mem_singleton_iff, ray.injEq] at hmem
    rcases hmem with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · omega
    · exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
    · omega
  · simp [oddNbhd] at htop

/-- The basic open neighbourhood of `top` determined by `f : ℕ → ℕ`: `top` together with the tail
`[2 * f i, ∞)` of each ray `i`. -/
def topNbhd (f : ℕ → ℕ) : Set KhalimskyFan :=
  {x | x = top ∨ ∃ i n, x = ray i n ∧ 2 * f i ≤ n}

lemma top_mem_topNbhd (f : ℕ → ℕ) : top ∈ topNbhd f := Or.inl rfl

lemma isOpen_topNbhd (f : ℕ → ℕ) : IsOpen (topNbhd f) := by
  refine ⟨fun i n hn hmem ↦ ?_, fun _ i ↦ ⟨2 * f i, fun n hn ↦ Or.inr ⟨i, n, rfl, hn⟩⟩⟩
  rcases hmem with htop | ⟨j, m, heq, hle⟩
  · simp at htop
  · simp only [ray.injEq] at heq
    obtain ⟨rfl, rfl⟩ := heq
    exact ⟨Or.inr ⟨i, n - 1, rfl, by omega⟩, Or.inr ⟨i, n + 1, rfl, by omega⟩⟩

/-! ### Scattered -/

/-- The Khalimsky fan is scattered. -/
instance instScatteredSpace : ScatteredSpace KhalimskyFan := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hne
  have hno_even : ∀ i n, n % 2 = 0 → ray i n ∉ s := by
    intro i n hn hmem
    have hacc := hs (ray i n) hmem
    rw [accPt_iff_nhds] at hacc
    obtain ⟨y, ⟨hyU, _⟩, hyne⟩ := hacc {ray i n} ((isOpen_singleton_even i n hn).mem_nhds rfl)
    exact hyne hyU
  have hno_odd : ∀ i n, n % 2 = 1 → ray i n ∉ s := by
    intro i n hn hmem
    have hacc := hs (ray i n) hmem
    rw [accPt_iff_nhds] at hacc
    obtain ⟨y, ⟨hyU, hys⟩, hyne⟩ :=
      hacc (oddNbhd i n) ((isOpen_oddNbhd i n hn).mem_nhds (Or.inr (Or.inl rfl)))
    rcases hyU with rfl | rfl | rfl
    · exact hno_even i (n - 1) (by omega) hys
    · exact hyne rfl
    · exact hno_even i (n + 1) (by omega) hys
  obtain ⟨x, hxs⟩ := ne_empty_iff_nonempty.1 hne
  cases x with
  | ray i n =>
    rcases Nat.mod_two_eq_zero_or_one n with h0 | h1
    · exact hno_even i n h0 hxs
    · exact hno_odd i n h1 hxs
  | top =>
    have hacc := hs top hxs
    rw [accPt_iff_nhds] at hacc
    obtain ⟨y, ⟨_, hys⟩, hyne⟩ := hacc univ univ_mem
    cases y with
    | top => exact hyne rfl
    | ray i n =>
      rcases Nat.mod_two_eq_zero_or_one n with h0 | h1
      · exact hno_even i n h0 hys
      · exact hno_odd i n h1 hys

/-! ### Not first countable -/

/-- The Khalimsky fan is not first countable, by diagonalisation at `top`. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology KhalimskyFan := by
  intro hfc
  obtain ⟨U, hU⟩ := (𝓝 (top : KhalimskyFan)).exists_antitone_basis
  have hU_tail : ∀ i, ∃ N, ∀ n, N ≤ n → ray i n ∈ U i := fun i ↦ by
    obtain ⟨V, hVU, hVopen, hVtop⟩ := mem_nhds_iff.1 (hU.mem i)
    obtain ⟨N, hN⟩ := hVopen.2 hVtop i
    exact ⟨N, fun n hn ↦ hVU (hN n hn)⟩
  choose N hN using hU_tail
  let f : ℕ → ℕ := fun i ↦ N i + 1
  have hf_nhds : topNbhd f ∈ 𝓝 (top : KhalimskyFan) :=
    (isOpen_topNbhd f).mem_nhds (top_mem_topNbhd f)
  obtain ⟨i, hi⟩ := hU.mem_iff.1 hf_nhds
  have hmem : ray i (N i) ∈ topNbhd f := hi (hN i (N i) le_rfl)
  rcases hmem with htop | ⟨j, m, heq, hle⟩
  · simp at htop
  · simp only [ray.injEq] at heq
    obtain ⟨rfl, rfl⟩ := heq
    simp only [f] at hle
    omega

/-! ### Locally path connected -/

section LocallyPathConnected

/-- The discrete Khalimsky map `κ : ℝ → ℕ`: maps positive integers `k` to the odd integer
`2 * k - 1` and all other nonnegative reals `x` to the even integer `2 * ⌊x⌋₊`. -/
private def kappa (x : ℝ) : ℕ :=
  if x = (⌊x⌋₊ : ℝ) ∧ 0 < ⌊x⌋₊ then 2 * ⌊x⌋₊ - 1 else 2 * ⌊x⌋₊

private lemma kappa_ge {x : ℝ} {k : ℕ} (hx : (k : ℝ) < x) : 2 * k ≤ kappa x := by
  have hfl : k ≤ ⌊x⌋₊ := Nat.le_floor hx.le
  unfold kappa
  split_ifs with h
  · have hlt : k < ⌊x⌋₊ := by
      have : (k : ℝ) < (⌊x⌋₊ : ℝ) := h.1 ▸ hx
      exact_mod_cast this
    omega
  · omega

private lemma kappa_of_nonneg_int_add_half (k : ℕ) : kappa ((k : ℝ) + 1 / 2) = 2 * k := by
  have hfl : ⌊(k : ℝ) + 1 / 2⌋₊ = k := by
    rw [Nat.floor_eq_iff (by positivity)]
    constructor <;> linarith
  have hne : (k : ℝ) + 1 / 2 ≠ (⌊(k : ℝ) + 1 / 2⌋₊ : ℝ) := by
    rw [hfl]; linarith
  unfold kappa
  rw [hfl]
  simp

private lemma kappa_of_pos_nat (k : ℕ) : kappa ((k + 1 : ℕ) : ℝ) = 2 * k + 1 := by
  have hfl : ⌊((k + 1 : ℕ) : ℝ)⌋₊ = k + 1 := Nat.floor_natCast (k + 1)
  unfold kappa
  rw [hfl]
  have hcond : ((k + 1 : ℕ) : ℝ) = ((k + 1 : ℕ) : ℝ) ∧ 0 < k + 1 := ⟨rfl, Nat.succ_pos k⟩
  rw [ite_eq_left hcond]
  omega

/-- For each ray `i`, `x ↦ ray i (kappa x)` is continuous on `[0, ∞)`. -/
private lemma continuousOn_ray_kappa (i : ℕ) :
    ContinuousOn (fun x : ℝ ↦ ray i (kappa x)) (Ici 0) := by
  intro x hx
  rw [ContinuousWithinAt, tendsto_nhds]
  intro U hU hmem
  by_cases hcond : x = (⌊x⌋₊ : ℝ) ∧ 0 < ⌊x⌋₊
  · have hk : kappa x = 2 * ⌊x⌋₊ - 1 := by unfold kappa; exact ite_eq_left hcond
    have hodd : (2 * ⌊x⌋₊ - 1) % 2 = 1 := by omega
    have hmem' : ray i (2 * ⌊x⌋₊ - 1) ∈ U := hk ▸ hmem
    have hnb := hU.1 i (2 * ⌊x⌋₊ - 1) hodd hmem'
    have hlt1 : ((⌊x⌋₊ - 1 : ℕ) : ℝ) < x := by
      conv_rhs => rw [hcond.1]
      exact_mod_cast Nat.sub_lt hcond.2 Nat.one_pos
    have hlt2 : x < ((⌊x⌋₊ + 1 : ℕ) : ℝ) := by
      conv_lhs => rw [hcond.1]
      exact_mod_cast Nat.lt_succ_self ⌊x⌋₊
    refine mem_nhdsWithin_of_mem_nhds (mem_of_superset (Ioo_mem_nhds hlt1 hlt2) fun y hy ↦ ?_)
    have hy0 : 0 ≤ y := le_trans (Nat.cast_nonneg _) hy.1.le
    rcases lt_trichotomy y x with hyx | rfl | hxy
    · have hfly : ⌊y⌋₊ = ⌊x⌋₊ - 1 := by
        rw [Nat.floor_eq_iff hy0]
        refine ⟨hy.1.le, ?_⟩
        have : (((⌊x⌋₊ - 1 : ℕ) : ℝ) + 1) = (⌊x⌋₊ : ℝ) := by
          have := hcond.2
          exact_mod_cast Nat.sub_add_cancel this
        rw [this, ← hcond.1]
        exact hyx
      have hne : y ≠ (⌊y⌋₊ : ℝ) := by rw [hfly]; exact ne_of_gt hy.1
      have hky : kappa y = 2 * ⌊x⌋₊ - 1 - 1 := by
        unfold kappa
        rw [ite_eq_right (fun h ↦ hne h.1), hfly]
        omega
      change ray i (kappa y) ∈ U
      rw [hky]
      exact hnb.1
    · exact hmem
    · have hfly : ⌊y⌋₊ = ⌊x⌋₊ := by
        rw [Nat.floor_eq_iff hy0]
        refine ⟨hcond.1 ▸ hxy.le, ?_⟩
        exact_mod_cast hy.2
      have hne : y ≠ (⌊y⌋₊ : ℝ) := by rw [hfly, ← hcond.1]; exact ne_of_gt hxy
      have hky : kappa y = 2 * ⌊x⌋₊ - 1 + 1 := by
        unfold kappa
        rw [ite_eq_right (fun h ↦ hne h.1), hfly]
        omega
      change ray i (kappa y) ∈ U
      rw [hky]
      exact hnb.2
  · have hlt2 : x < ((⌊x⌋₊ + 1 : ℕ) : ℝ) := by exact_mod_cast Nat.lt_floor_add_one x
    by_cases hx0 : x = 0
    · subst hx0
      refine mem_nhdsWithin.2 ⟨Iio 1, isOpen_Iio, by norm_num, fun y ⟨hy1, hy0⟩ ↦ ?_⟩
      have hfly : ⌊y⌋₊ = 0 := Nat.floor_eq_zero.2 hy1
      have hky : kappa y = kappa 0 := by
        unfold kappa
        simp [hfly]
      change ray i (kappa y) ∈ U
      rw [hky]
      exact hmem
    · have hgt : (⌊x⌋₊ : ℝ) < x := by
        rcases lt_or_eq_of_le (Nat.floor_le hx) with hlt | heq
        · exact hlt
        · have hfl0 : ⌊x⌋₊ = 0 := by
            by_contra hpos
            exact hcond ⟨heq.symm, Nat.pos_of_ne_zero hpos⟩
          rw [hfl0] at heq
          exact absurd heq.symm (by simpa using hx0)
      refine mem_nhdsWithin_of_mem_nhds (mem_of_superset (Ioo_mem_nhds hgt hlt2) fun y hy ↦ ?_)
      have hy0 : 0 ≤ y := le_trans (Nat.cast_nonneg _) hy.1.le
      have hfly : ⌊y⌋₊ = ⌊x⌋₊ := by
        rw [Nat.floor_eq_iff hy0]
        exact ⟨hy.1.le, by exact_mod_cast hy.2⟩
      have hne : y ≠ (⌊y⌋₊ : ℝ) := by rw [hfly]; exact ne_of_gt hy.1
      have hky : kappa y = kappa x := by
        unfold kappa
        rw [ite_eq_right (fun h ↦ hne h.1), ite_eq_right hcond, hfly]
      change ray i (kappa y) ∈ U
      rw [hky]
      exact hmem

/-- A step path from an odd ray point `ray i n` to its neighbour `ray i m` (where `m = n - 1` or
`m = n + 1`), staying inside `oddNbhd i n`. -/
private lemma joinedIn_oddNbhd (i n : ℕ) (hn : n % 2 = 1) (m : ℕ)
    (hm : m = n - 1 ∨ m = n + 1) : JoinedIn (oddNbhd i n) (ray i n) (ray i m) := by
  let γ : unitInterval → KhalimskyFan := fun t ↦ if t = 0 then ray i n else ray i m
  have hcont : Continuous γ := by
    rw [continuous_def]
    intro U hU
    by_cases h1 : ray i n ∈ U
    · have h2 : ray i m ∈ U := by
        rcases hm with rfl | rfl
        · exact (hU.1 i n hn h1).1
        · exact (hU.1 i n hn h1).2
      have : γ ⁻¹' U = univ := by
        ext t; simp only [mem_preimage, mem_univ, iff_true, γ]
        split_ifs <;> assumption
      rw [this]; exact isOpen_univ
    · by_cases h2 : ray i m ∈ U
      · have : γ ⁻¹' U = ({0} : Set unitInterval)ᶜ := by
          ext t
          simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, γ]
          by_cases ht : t = 0
          · simp [ht, h1]
          · simp [ht, h2]
        rw [this]; exact isClosed_singleton.isOpen_compl
      · have : γ ⁻¹' U = ∅ := by
          ext t
          simp only [mem_preimage, mem_empty_iff_false, iff_false, γ]
          split_ifs <;> assumption
        rw [this]; exact isOpen_empty
  refine ⟨⟨⟨γ, hcont⟩, by simp [γ], by simp [γ]⟩, fun t ↦ ?_⟩
  simp only [Path.coe_mk_mk, γ]
  split_ifs
  · exact Or.inr (Or.inl rfl)
  · rcases hm with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (Or.inr rfl)

/-- Every `oddNbhd i n` (for `n` odd) is path-connected. -/
private lemma isPathConnected_oddNbhd (i n : ℕ) (hn : n % 2 = 1) :
    IsPathConnected (oddNbhd i n) := by
  refine ⟨ray i n, Or.inr (Or.inl rfl), fun y hy ↦ ?_⟩
  rcases hy with rfl | rfl | rfl
  · exact joinedIn_oddNbhd i n hn (n - 1) (Or.inl rfl)
  · exact JoinedIn.refl (Or.inr (Or.inl rfl))
  · exact joinedIn_oddNbhd i n hn (n + 1) (Or.inr rfl)

/-- Every basic open neighbourhood `topNbhd f` of `top` is path-connected. -/
private lemma isPathConnected_topNbhd (f : ℕ → ℕ) : IsPathConnected (topNbhd f) := by
  refine ⟨top, top_mem_topNbhd f, fun y hy ↦ ?_⟩
  rcases hy with rfl | ⟨i, m, rfl, hle⟩
  · exact JoinedIn.refl (top_mem_topNbhd f)
  · -- Choose `x₀ > f i` with `kappa x₀ = m`.
    have hex : ∃ x₀ : ℝ, (f i : ℝ) < x₀ ∧ kappa x₀ = m := by
      rcases Nat.mod_two_eq_zero_or_one m with hm0 | hm1
      · refine ⟨((m / 2 : ℕ) : ℝ) + 1 / 2, ?_, ?_⟩
        · have : (f i : ℝ) ≤ ((m / 2 : ℕ) : ℝ) := by
            exact_mod_cast (show f i ≤ m / 2 by omega)
          linarith
        · rw [kappa_of_nonneg_int_add_half]; omega
      · refine ⟨(((m / 2) + 1 : ℕ) : ℝ), ?_, ?_⟩
        · have : f i < m / 2 + 1 := by omega
          exact_mod_cast this
        · rw [kappa_of_pos_nat]; omega
    obtain ⟨x₀, hx₀_gt, hx₀_eq⟩ := hex
    let g : ℝ → ℝ := fun t ↦ x₀ + (1 / t - 1)
    let γ : unitInterval → KhalimskyFan := fun t ↦
      if t.val = 0 then top else ray i (kappa (g t.val))
    have hcont : Continuous γ := by
      rw [continuous_iff_continuousAt]
      intro t
      by_cases ht : t.val = 0
      · rw [ContinuousAt, tendsto_nhds]
        intro U hU hmem
        have htop : top ∈ U := by
          have : γ t = top := ite_eq_left ht
          rwa [this] at hmem
        obtain ⟨N, hN⟩ := hU.2 htop i
        let δ : ℝ := 1 / ((N + 3 : ℕ) : ℝ)
        have hδpos : 0 < δ := by positivity
        have hopen : IsOpen {s : unitInterval | s.val < δ} :=
          isOpen_Iio.preimage continuous_subtypeVal
        refine mem_of_superset (hopen.mem_nhds (by simpa [ht] using hδpos)) fun s hs ↦ ?_
        change γ s ∈ U
        by_cases hs0 : s.val = 0
        · rw [show γ s = top from ite_eq_left hs0]; exact htop
        · rw [show γ s = ray i (kappa (g s.val)) from ite_eq_right hs0]
          have hspos : 0 < s.val := lt_of_le_of_ne s.property.1 (Ne.symm hs0)
          have hinv : ((N + 3 : ℕ) : ℝ) < 1 / s.val := by
            rw [lt_div_iff₀ hspos]
            have hlt : s.val < 1 / ((N + 3 : ℕ) : ℝ) := hs
            have h1 := (lt_div_iff₀ (by positivity : (0 : ℝ) < ((N + 3 : ℕ) : ℝ))).1 hlt
            linarith
          have hgx : ((N + 1 : ℕ) : ℝ) < g s.val := by
            have hx0_nonneg : (0 : ℝ) ≤ x₀ := le_trans (Nat.cast_nonneg _) hx₀_gt.le
            simp only [g]
            push_cast at hinv ⊢
            linarith
          have hkN : N ≤ kappa (g s.val) := by
            have := kappa_ge hgx
            omega
          exact hN _ hkN
      · have htpos : 0 < t.val := lt_of_le_of_ne t.property.1 (Ne.symm ht)
        have hg_cont : ContinuousAt (fun s : unitInterval ↦ g s.val) t := by
          have h1 : ContinuousAt (fun r : ℝ ↦ x₀ + (1 / r - 1)) t.val :=
            continuousAt_const.add
              ((continuousAt_const.div continuousAt_id ht).sub continuousAt_const)
          exact h1.comp continuous_subtypeVal.continuousAt
        have hg_nonneg : 0 ≤ g t.val := by
          have h1 : 1 ≤ 1 / t.val := one_le_one_div htpos t.property.2
          have hx0_nonneg : (0 : ℝ) ≤ x₀ := le_trans (Nat.cast_nonneg _) hx₀_gt.le
          simp only [g]; linarith
        have hopen_pos : IsOpen {s : unitInterval | 0 < s.val} :=
          isOpen_Ioi.preimage continuous_subtypeVal
        have hmaps : MapsTo (fun s : unitInterval ↦ g s.val) {s : unitInterval | 0 < s.val}
            (Ici 0) := fun s hs ↦ by
          have h1 : 1 ≤ 1 / s.val := one_le_one_div hs s.property.2
          have hx0_nonneg : (0 : ℝ) ≤ x₀ := le_trans (Nat.cast_nonneg _) hx₀_gt.le
          simp only [g, mem_Ici]; linarith
        have hcomp_within : ContinuousWithinAt
            ((fun r : ℝ ↦ ray i (kappa r)) ∘ (fun s : unitInterval ↦ g s.val))
            {s : unitInterval | 0 < s.val} t :=
          ContinuousWithinAt.comp (g := fun r : ℝ ↦ ray i (kappa r))
            ((continuousOn_ray_kappa i).continuousWithinAt hg_nonneg)
            (hg_cont.continuousWithinAt (s := {s : unitInterval | 0 < s.val})) hmaps
        have hcomp : ContinuousAt (fun s : unitInterval ↦ ray i (kappa (g s.val))) t :=
          hcomp_within.continuousAt (hopen_pos.mem_nhds htpos)
        refine hcomp.congr ?_
        filter_upwards [hopen_pos.mem_nhds htpos] with s hs
        simp only [γ, ite_eq_right (ne_of_gt hs)]
    refine ⟨⟨⟨γ, hcont⟩, by simp [γ], by
      simp only [γ, Set.Icc.coe_one, one_ne_zero, ↓reduceIte, g, div_one, sub_self, add_zero,
        hx₀_eq]⟩, fun t ↦ ?_⟩
    simp only [Path.coe_mk_mk, γ]
    by_cases ht : t.val = 0
    · simp [ht, top_mem_topNbhd]
    · simp only [ite_eq_right ht]
      have htpos : 0 < t.val := lt_of_le_of_ne t.property.1 (Ne.symm ht)
      have h1 : 1 ≤ 1 / t.val := one_le_one_div htpos t.property.2
      have hgt : (f i : ℝ) < g t.val := by simp only [g]; linarith
      exact Or.inr ⟨i, kappa (g t.val), rfl, kappa_ge hgt⟩

/-- The Khalimsky fan is locally path connected. -/
instance instLocallyPathConnectedSpace : LocallyPathConnectedSpace KhalimskyFan := by
  refine ⟨fun x ↦ ?_⟩
  refine ⟨fun s ↦ ?_⟩
  constructor
  · intro hs
    obtain ⟨U, hUs, hUopen, hxU⟩ := mem_nhds_iff.1 hs
    cases x with
    | ray i n =>
      rcases Nat.mod_two_eq_zero_or_one n with hn0 | hn1
      · refine ⟨{ray i n}, ⟨(isOpen_singleton_even i n hn0).mem_nhds rfl,
          isPathConnected_singleton _⟩, singleton_subset_iff.2 (hUs hxU)⟩
      · refine ⟨oddNbhd i n, ⟨(isOpen_oddNbhd i n hn1).mem_nhds (Or.inr (Or.inl rfl)),
          isPathConnected_oddNbhd i n hn1⟩, ?_⟩
        intro y hy
        have hnb := hUopen.1 i n hn1 hxU
        rcases hy with rfl | rfl | rfl
        · exact hUs hnb.1
        · exact hUs hxU
        · exact hUs hnb.2
    | top =>
      choose N hN using hUopen.2 hxU
      let f : ℕ → ℕ := N
      refine ⟨topNbhd f, ⟨(isOpen_topNbhd f).mem_nhds (top_mem_topNbhd f),
        isPathConnected_topNbhd f⟩, ?_⟩
      intro y hy
      rcases hy with rfl | ⟨i, n, rfl, hle⟩
      · exact hUs hxU
      · exact hUs (hN i n (by simp only [f] at hle; omega))
  · rintro ⟨t, ⟨ht, _⟩, hts⟩
    exact mem_of_superset ht hts

end LocallyPathConnected

end KhalimskyFan

end TopologyByExample
