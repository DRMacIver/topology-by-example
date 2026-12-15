/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.Paracompact
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# The Khalimsky hedgehog of size `ℵ₁`

The *Khalimsky hedgehog* `H_{ω₁}` is formed from `ℵ₁` disjoint copies of the Khalimsky ray `ℕ`
(where odd points are open singletons and even points `n` have minimal neighbourhood
`{n - 1, n, n + 1} ∩ ℕ`) joined at a common point `center` whose neighbourhoods contain a tail of
every ray, with the tails chosen independently.

## Main results

* `KhalimskyHedgehogOmegaOne.instT0Space`: T₀.
* `KhalimskyHedgehogOmegaOne.not_t1Space`: not T₁.
* `KhalimskyHedgehogOmegaOne.instStronglyConnectedSpace`: strongly connected.
* `KhalimskyHedgehogOmegaOne.instHereditarilyParacompactSpace`: hereditarily paracompact.
* `KhalimskyHedgehogOmegaOne.not_lindelofSpace`: not Lindelöf.
* `KhalimskyHedgehogOmegaOne.not_countableChainCondition`: not ccc.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

/-- The Khalimsky hedgehog `H_{ω₁}`: a common point `center` together with `ω₁` disjoint copies of
the Khalimsky ray `ℕ`. -/
inductive KhalimskyHedgehogOmegaOne : Type
  | center
  | ray (i : OmegaOne) (n : ℕ)

namespace KhalimskyHedgehogOmegaOne

/-- The topology on `H_{ω₁}`: on each ray, an open set containing an even point contains its
immediate neighbours in `ℕ` (note `0 - 1 = 0` in `ℕ`); an open set containing `center` contains a
tail of every ray. -/
instance instTopologicalSpace : TopologicalSpace KhalimskyHedgehogOmegaOne where
  IsOpen U :=
    (∀ i n, n % 2 = 0 → ray i n ∈ U → ray i (n - 1) ∈ U ∧ ray i (n + 1) ∈ U) ∧
    (center ∈ U → ∀ i, ∃ N, ∀ n, N ≤ n → ray i n ∈ U)
  isOpen_univ := ⟨fun _ _ _ _ ↦ ⟨trivial, trivial⟩, fun _ _ ↦ ⟨0, fun _ _ ↦ trivial⟩⟩
  isOpen_inter s t hs ht :=
    ⟨fun i n hn hst ↦
      ⟨⟨(hs.1 i n hn hst.1).1, (ht.1 i n hn hst.2).1⟩,
       ⟨(hs.1 i n hn hst.1).2, (ht.1 i n hn hst.2).2⟩⟩,
     fun hc i ↦ by
      obtain ⟨N₁, hN₁⟩ := hs.2 hc.1 i
      obtain ⟨N₂, hN₂⟩ := ht.2 hc.2 i
      exact ⟨max N₁ N₂, fun n hn ↦ ⟨hN₁ n (le_of_max_le_left hn), hN₂ n (le_of_max_le_right hn)⟩⟩⟩
  isOpen_sUnion S hS :=
    ⟨fun i n hn ⟨t, htS, hnt⟩ ↦
      ⟨⟨t, htS, ((hS t htS).1 i n hn hnt).1⟩, ⟨t, htS, ((hS t htS).1 i n hn hnt).2⟩⟩,
     fun ⟨t, htS, hc⟩ i ↦ by
      obtain ⟨N, hN⟩ := (hS t htS).2 hc i
      exact ⟨N, fun n hn ↦ ⟨t, htS, hN n hn⟩⟩⟩

/-- `H_{ω₁}` is nonempty. -/
instance instNonempty : Nonempty KhalimskyHedgehogOmegaOne := ⟨center⟩

/-- `H_{ω₁}` has at least two points. -/
instance instNontrivial : Nontrivial KhalimskyHedgehogOmegaOne :=
  ⟨⟨center, ray (Classical.arbitrary OmegaOne) 0, by simp⟩⟩

/-! ### Basic open sets -/

/-- The minimal open neighbourhood of a ray point `ray i n`: `{ray i n}` if `n` is odd, and
`{ray i (n - 1), ray i n, ray i (n + 1)}` if `n` is even. -/
def minNbhd (i : OmegaOne) (n : ℕ) : Set KhalimskyHedgehogOmegaOne :=
  if n % 2 = 1 then {ray i n} else {ray i (n - 1), ray i n, ray i (n + 1)}

lemma mem_minNbhd (i : OmegaOne) (n : ℕ) : ray i n ∈ minNbhd i n := by
  unfold minNbhd
  split_ifs
  · exact mem_singleton _
  · exact Or.inr (Or.inl rfl)

lemma isOpen_minNbhd (i : OmegaOne) (n : ℕ) : IsOpen (minNbhd i n) := by
  unfold minNbhd
  split_ifs with hodd
  · refine ⟨fun j m hm hmem ↦ ?_, fun hc ↦ by simp at hc⟩
    simp only [mem_singleton_iff, ray.injEq] at hmem
    omega
  · refine ⟨fun j m hm hmem ↦ ?_, fun hc ↦ by simp at hc⟩
    simp only [mem_insert_iff, mem_singleton_iff, ray.injEq] at hmem
    rcases hmem with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · by_cases hn0 : n = 0
      · subst hn0
        exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
      · omega
    · exact ⟨Or.inl rfl, Or.inr (Or.inr rfl)⟩
    · omega

lemma minNbhd_subset_of_isOpen {U : Set KhalimskyHedgehogOmegaOne} (hU : IsOpen U)
    {i : OmegaOne} {n : ℕ} (hmem : ray i n ∈ U) : minNbhd i n ⊆ U := by
  unfold minNbhd
  split_ifs with hodd
  · exact singleton_subset_iff.2 hmem
  · have heven : n % 2 = 0 := by omega
    have hnb := hU.1 i n heven hmem
    intro x hx
    rcases hx with rfl | rfl | rfl
    · exact hnb.1
    · exact hmem
    · exact hnb.2

lemma minNbhd_ray_mem {i j : OmegaOne} {n m : ℕ} (h : ray j m ∈ minNbhd i n) :
    j = i ∧ m ≤ n + 1 ∧ n ≤ m + 1 := by
  unfold minNbhd at h
  split_ifs at h
  · simp only [mem_singleton_iff, ray.injEq] at h
    obtain ⟨rfl, rfl⟩ := h
    exact ⟨rfl, by omega, by omega⟩
  · simp only [mem_insert_iff, mem_singleton_iff, ray.injEq] at h
    rcases h with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> exact ⟨rfl, by omega, by omega⟩

lemma center_notMem_minNbhd (i : OmegaOne) (n : ℕ) : center ∉ minNbhd i n := by
  unfold minNbhd
  split_ifs <;> simp

/-- The basic open neighbourhood of `center` determined by `g : OmegaOne → ℕ`: `center` together
with the odd-starting tail `[2 * g i + 1, ∞)` of each ray `i`. -/
def centerNbhd (g : OmegaOne → ℕ) : Set KhalimskyHedgehogOmegaOne :=
  {x | x = center ∨ ∃ i n, x = ray i n ∧ 2 * g i + 1 ≤ n}

lemma center_mem_centerNbhd (g : OmegaOne → ℕ) : center ∈ centerNbhd g := Or.inl rfl

lemma isOpen_centerNbhd (g : OmegaOne → ℕ) : IsOpen (centerNbhd g) := by
  refine ⟨fun i n hn hmem ↦ ?_, fun _ i ↦ ⟨2 * g i + 1, fun n hle ↦ Or.inr ⟨i, n, rfl, hle⟩⟩⟩
  rcases hmem with hc | ⟨j, m, heq, hle⟩
  · simp at hc
  · simp only [ray.injEq] at heq
    obtain ⟨rfl, rfl⟩ := heq
    exact ⟨Or.inr ⟨i, n - 1, rfl, by omega⟩, Or.inr ⟨i, n + 1, rfl, by omega⟩⟩

/-! ### Separation axioms -/

/-- `H_{ω₁}` is T₀. -/
instance instT0Space : T0Space KhalimskyHedgehogOmegaOne := by
  rw [t0Space_iff_inseparable]
  intro x y hxy
  cases x with
  | center =>
    cases y with
    | center => rfl
    | ray j m =>
      have := (hxy.mem_open_iff (isOpen_minNbhd j m)).2 (mem_minNbhd j m)
      exact (center_notMem_minNbhd j m this).elim
  | ray i n =>
    cases y with
    | center =>
      have := (hxy.mem_open_iff (isOpen_minNbhd i n)).1 (mem_minNbhd i n)
      exact (center_notMem_minNbhd i n this).elim
    | ray j m =>
      have h1 := (hxy.mem_open_iff (isOpen_minNbhd i n)).1 (mem_minNbhd i n)
      have h2 := (hxy.mem_open_iff (isOpen_minNbhd j m)).2 (mem_minNbhd j m)
      obtain ⟨rfl, hle1, hle2⟩ := minNbhd_ray_mem h1
      by_cases hnm : n = m
      · rw [hnm]
      · rcases Nat.mod_two_eq_zero_or_one n with hn0 | hn1
        · rcases Nat.mod_two_eq_zero_or_one m with hm0 | hm1
          · omega
          · simp only [minNbhd, hm1, ↓reduceIte, mem_singleton_iff, ray.injEq] at h2
            exact (hnm h2.2).elim
        · simp only [minNbhd, hn1, ↓reduceIte, mem_singleton_iff, ray.injEq] at h1
          exact (hnm h1.2.symm).elim

/-- `H_{ω₁}` is not T₁: `ray i 0` lies in the closure of `{ray i 1}`. -/
theorem not_t1Space : ¬ T1Space KhalimskyHedgehogOmegaOne := by
  intro hT1
  let i₀ := Classical.arbitrary OmegaOne
  have hopen : IsOpen ({ray i₀ 1}ᶜ : Set KhalimskyHedgehogOmegaOne) :=
    (isClosed_singleton (x := ray i₀ 1)).isOpen_compl
  have h0 : ray i₀ 0 ∈ ({ray i₀ 1}ᶜ : Set KhalimskyHedgehogOmegaOne) := by simp
  have h1 := (hopen.1 i₀ 0 (by omega) h0).2
  exact h1 rfl

/-! ### Strongly connected -/

/-- `H_{ω₁}` is strongly connected: every continuous real-valued function is constant. -/
instance instStronglyConnectedSpace : StronglyConnectedSpace KhalimskyHedgehogOmegaOne where
  apply_eq_apply f x y := by
    have hspec : ∀ a b : KhalimskyHedgehogOmegaOne,
        (∀ U, IsOpen U → a ∈ U → b ∈ U) → f a = f b := by
      intro a b hab
      by_contra hne
      have hopen : IsOpen (f ⁻¹' ({f b}ᶜ : Set ℝ)) :=
        isClosed_singleton.isOpen_compl.preimage f.continuous
      exact hab _ hopen hne rfl
    have hray : ∀ i n, f (ray i n) = f (ray i 0) := by
      intro i n
      induction n with
      | zero => rfl
      | succ k ih =>
        rw [← ih]
        rcases Nat.mod_two_eq_zero_or_one k with hk0 | hk1
        · exact (hspec (ray i k) (ray i (k + 1)) fun U hU hkU ↦ (hU.1 i k hk0 hkU).2).symm
        · exact hspec (ray i (k + 1)) (ray i k) fun U hU hkU ↦ (hU.1 i (k + 1) (by omega) hkU).1
    have hcenter : ∀ i, f (ray i 0) = f center := by
      intro i
      by_contra hne
      have hopen : IsOpen (f ⁻¹' ({f (ray i 0)}ᶜ : Set ℝ)) :=
        isClosed_singleton.isOpen_compl.preimage f.continuous
      obtain ⟨N, hN⟩ := hopen.2 (Ne.symm hne) i
      exact hN N le_rfl (hray i N)
    have hval : ∀ z, f z = f center := by
      intro z
      cases z with
      | center => rfl
      | ray i n => rw [hray i n, hcenter i]
    rw [hval x, hval y]

/-! ### Hereditarily paracompact -/

/-- `H_{ω₁}` is hereditarily paracompact. -/
instance instHereditarilyParacompactSpace :
    HereditarilyParacompactSpace KhalimskyHedgehogOmegaOne where
  out S := by
    classical
    refine ⟨fun {ι} u hu hcov ↦ ?_⟩
    by_cases hcS : center ∈ S
    · obtain ⟨k₀, hk₀⟩ := mem_iUnion.1 (hcov.symm ▸ mem_univ (⟨center, hcS⟩ : S))
      obtain ⟨U₀, hU₀_open, hU₀_eq⟩ := isOpen_induced_iff.1 (hu k₀)
      have hcU₀ : center ∈ U₀ := by
        have : (⟨center, hcS⟩ : S) ∈ Subtype.val ⁻¹' U₀ := hU₀_eq.symm ▸ hk₀
        exact this
      choose N hN using hU₀_open.2 hcU₀
      let g : OmegaOne → ℕ := N
      have hcg_sub : centerNbhd g ⊆ U₀ := by
        rintro x (rfl | ⟨i, n, rfl, hle⟩)
        · exact hcU₀
        · exact hN i n (by dsimp [g] at hle; omega)
      let t : S → Set S := fun x ↦
        match x.val with
        | center => Subtype.val ⁻¹' centerNbhd g
        | ray i n => if n < 2 * g i + 1 then Subtype.val ⁻¹' minNbhd i n else ∅
      refine ⟨S, t, ?_, ?_, ?_, ?_⟩
      · rintro ⟨x, hx⟩
        cases x with
        | center => exact (isOpen_centerNbhd g).preimage continuous_subtypeVal
        | ray i n =>
          change IsOpen (if n < 2 * g i + 1 then Subtype.val ⁻¹' minNbhd i n else ∅)
          split_ifs
          · exact (isOpen_minNbhd i n).preimage continuous_subtypeVal
          · exact isOpen_empty
      · refine eq_univ_of_forall fun ⟨x, hx⟩ ↦ mem_iUnion.2 ?_
        cases x with
        | center =>
          exact ⟨⟨center, hcS⟩, center_mem_centerNbhd g⟩
        | ray i n =>
          by_cases hlt : n < 2 * g i + 1
          · refine ⟨⟨ray i n, hx⟩, ?_⟩
            change (⟨ray i n, hx⟩ : S) ∈
              if n < 2 * g i + 1 then Subtype.val ⁻¹' minNbhd i n else ∅
            rw [ite_eq_left hlt]
            exact mem_minNbhd i n
          · exact ⟨⟨center, hcS⟩, Or.inr ⟨i, n, rfl, by omega⟩⟩
      · rintro ⟨y, hy⟩
        cases y with
        | center =>
          let V : Set S := Subtype.val ⁻¹' centerNbhd (fun i ↦ g i + 1)
          refine ⟨V, ((isOpen_centerNbhd _).preimage continuous_subtypeVal).mem_nhds
            (center_mem_centerNbhd _), ?_⟩
          refine (finite_singleton (⟨center, hcS⟩ : S)).subset fun ⟨x, hx⟩ hmeet ↦ ?_
          obtain ⟨⟨z, hz⟩, hzt, hzV⟩ := hmeet
          cases x with
          | center => exact mem_singleton_iff.2 rfl
          | ray i n =>
            change (⟨z, hz⟩ : S) ∈
              (if n < 2 * g i + 1 then Subtype.val ⁻¹' minNbhd i n else ∅) at hzt
            split_ifs at hzt with hlt
            · rcases hzV with rfl | ⟨j, m, rfl, hle⟩
              · exact (center_notMem_minNbhd i n hzt).elim
              · obtain ⟨rfl, hle1, _⟩ := minNbhd_ray_mem hzt
                dsimp at hle
                omega
            · exact hzt.elim
        | ray j m =>
          let V : Set S := Subtype.val ⁻¹' minNbhd j m
          refine ⟨V, ((isOpen_minNbhd j m).preimage continuous_subtypeVal).mem_nhds
            (mem_minNbhd j m), ?_⟩
          have hfin :
              (Subtype.val ⁻¹' ({center} ∪ (fun n ↦ ray j n) '' Iic (m + 2)) : Set S).Finite :=
            ((finite_singleton center).union ((finite_Iic (m + 2)).image _)).preimage
              Subtype.val_injective.injOn
          refine hfin.subset fun ⟨x, hx⟩ hmeet ↦ ?_
          obtain ⟨⟨z, hz⟩, hzt, hzV⟩ := hmeet
          cases x with
          | center => exact Or.inl rfl
          | ray i n =>
            change (⟨z, hz⟩ : S) ∈
              (if n < 2 * g i + 1 then Subtype.val ⁻¹' minNbhd i n else ∅) at hzt
            split_ifs at hzt with hlt
            · cases z with
              | center => exact (center_notMem_minNbhd j m hzV).elim
              | ray k l =>
                obtain ⟨rfl, hle1, _⟩ := minNbhd_ray_mem hzV
                obtain ⟨rfl, _, hle2⟩ := minNbhd_ray_mem hzt
                exact Or.inr ⟨n, by change n ≤ m + 2; omega, rfl⟩
            · exact hzt.elim
      · rintro ⟨x, hx⟩
        cases x with
        | center =>
          refine ⟨k₀, ?_⟩
          change Subtype.val ⁻¹' centerNbhd g ⊆ u k₀
          rw [← hU₀_eq]
          exact preimage_mono hcg_sub
        | ray i n =>
          change ∃ k, (if n < 2 * g i + 1 then Subtype.val ⁻¹' minNbhd i n else ∅) ⊆ u k
          split_ifs with hlt
          · obtain ⟨k, hk⟩ := mem_iUnion.1 (hcov.symm ▸ mem_univ (⟨ray i n, hx⟩ : S))
            obtain ⟨U, hU_open, hU_eq⟩ := isOpen_induced_iff.1 (hu k)
            have hxU : ray i n ∈ U := by
              have : (⟨ray i n, hx⟩ : S) ∈ Subtype.val ⁻¹' U := hU_eq.symm ▸ hk
              exact this
            exact ⟨k, hU_eq ▸ preimage_mono (minNbhd_subset_of_isOpen hU_open hxU)⟩
          · exact ⟨k₀, empty_subset _⟩
    · let t : S → Set S := fun x ↦
        match x.val with
        | center => ∅
        | ray i n => Subtype.val ⁻¹' minNbhd i n
      refine ⟨S, t, ?_, ?_, ?_, ?_⟩
      · rintro ⟨x, hx⟩
        cases x with
        | center => exact (hcS hx).elim
        | ray i n => exact (isOpen_minNbhd i n).preimage continuous_subtypeVal
      · refine eq_univ_of_forall fun ⟨x, hx⟩ ↦ mem_iUnion.2 ?_
        cases x with
        | center => exact (hcS hx).elim
        | ray i n => exact ⟨⟨ray i n, hx⟩, mem_minNbhd i n⟩
      · rintro ⟨y, hy⟩
        cases y with
        | center => exact (hcS hy).elim
        | ray j m =>
          let V : Set S := Subtype.val ⁻¹' minNbhd j m
          refine ⟨V, ((isOpen_minNbhd j m).preimage continuous_subtypeVal).mem_nhds
            (mem_minNbhd j m), ?_⟩
          have hfin : (Subtype.val ⁻¹' ((fun n ↦ ray j n) '' Iic (m + 2)) : Set S).Finite :=
            ((finite_Iic (m + 2)).image _).preimage Subtype.val_injective.injOn
          refine hfin.subset fun ⟨x, hx⟩ hmeet ↦ ?_
          obtain ⟨⟨z, hz⟩, hzt, hzV⟩ := hmeet
          cases x with
          | center => exact (hcS hx).elim
          | ray i n =>
            change z ∈ minNbhd i n at hzt
            cases z with
            | center => exact (center_notMem_minNbhd j m hzV).elim
            | ray k l =>
              obtain ⟨rfl, hle1, _⟩ := minNbhd_ray_mem hzV
              obtain ⟨rfl, _, hle2⟩ := minNbhd_ray_mem hzt
              exact ⟨n, by change n ≤ m + 2; omega, rfl⟩
      · rintro ⟨x, hx⟩
        cases x with
        | center => exact (hcS hx).elim
        | ray i n =>
          obtain ⟨k, hk⟩ := mem_iUnion.1 (hcov.symm ▸ mem_univ (⟨ray i n, hx⟩ : S))
          obtain ⟨U, hU_open, hU_eq⟩ := isOpen_induced_iff.1 (hu k)
          have hxU : ray i n ∈ U := by
            have : (⟨ray i n, hx⟩ : S) ∈ Subtype.val ⁻¹' U := hU_eq.symm ▸ hk
            exact this
          exact ⟨k, hU_eq ▸ preimage_mono (minNbhd_subset_of_isOpen hU_open hxU)⟩

/-! ### Not Lindelöf and not ccc -/

/-- `H_{ω₁}` is not Lindelöf. -/
theorem not_lindelofSpace : ¬ LindelofSpace KhalimskyHedgehogOmegaOne := by
  intro hL
  let U : Option OmegaOne → Set KhalimskyHedgehogOmegaOne
    | none => centerNbhd (fun _ ↦ 0)
    | some i => minNbhd i 0
  have hU_open : ∀ a, IsOpen (U a)
    | none => isOpen_centerNbhd _
    | some i => isOpen_minNbhd i 0
  have hcov : univ ⊆ ⋃ a, U a := by
    intro x _
    cases x with
    | center => exact mem_iUnion.2 ⟨none, center_mem_centerNbhd _⟩
    | ray i n =>
      cases n with
      | zero => exact mem_iUnion.2 ⟨some i, mem_minNbhd i 0⟩
      | succ k => exact mem_iUnion.2 ⟨none, Or.inr ⟨i, k + 1, rfl, by dsimp; omega⟩⟩
  obtain ⟨t, ht_count, htcov⟩ := hL.isLindelof_univ.elim_countable_subcover U hU_open hcov
  have hsub : range (Option.some : OmegaOne → Option OmegaOne) ⊆ t := by
    rintro _ ⟨i, rfl⟩
    obtain ⟨a, hat, ha⟩ := mem_iUnion₂.1 (htcov (mem_univ (ray i 0)))
    cases a with
    | none =>
      rcases ha with hc | ⟨j, m, heq, hle⟩
      · simp at hc
      · simp only [ray.injEq] at heq
        omega
    | some j =>
      obtain ⟨rfl, _, _⟩ := minNbhd_ray_mem ha
      exact hat
  have : Countable (range (Option.some : OmegaOne → Option OmegaOne)) :=
    (ht_count.mono hsub).to_subtype
  have hcount : Countable OmegaOne :=
    Countable.of_equiv _ (Equiv.ofInjective Option.some (Option.some_injective OmegaOne)).symm
  exact not_countable hcount

/-- `H_{ω₁}` does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬ (∀ S : Set (Set KhalimskyHedgehogOmegaOne),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  let f : OmegaOne → Set KhalimskyHedgehogOmegaOne := fun i ↦ {ray i 1}
  have hf_inj : Injective f := by
    intro i j h
    have hmem : ray i 1 ∈ ({ray j 1} : Set KhalimskyHedgehogOmegaOne) := by
      change ray i 1 ∈ f j
      rw [← h]
      exact mem_singleton _
    simpa [ray.injEq] using hmem
  have hS_open : ∀ s ∈ range f, IsOpen s ∧ s.Nonempty := by
    rintro _ ⟨i, rfl⟩
    refine ⟨?_, singleton_nonempty _⟩
    have heq : f i = minNbhd i 1 := by simp [f, minNbhd]
    rw [heq]
    exact isOpen_minNbhd i 1
  have hS_disj : (range f).PairwiseDisjoint id := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    have hij : i ≠ j := fun h ↦ hne (congrArg f h)
    exact disjoint_singleton.2 (by simpa [ray.injEq] using hij)
  have : Countable (range f) := (hccc (range f) hS_open hS_disj).to_subtype
  have hω : Countable OmegaOne :=
    Countable.of_equiv _ (Equiv.ofInjective f hf_inj).symm
  exact not_countable hω

end KhalimskyHedgehogOmegaOne

end TopologyByExample
