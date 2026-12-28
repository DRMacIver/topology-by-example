/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TauPuncture
public import TopologyByExample.OpenProblems.Opit2Ch01To17

/-!
# Splitting ω-covers into τ-covers splits large covers

If every open ω-cover of a set of reals can be split into two parts each containing a τ-cover,
then every open large cover can be split into two large covers. A τ-cover is formed from finite
unions of members of the large cover, its indices are grouped into blocks so that distant blocks
use disjoint sets of indices, and the blocks are then divided according to residues modulo four.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Function

namespace TopologyByExample.OpenProblems.Resolved.TauSelections

open SelectionPrinciples

variable {X : Type}

/-- Restricting a τ-family to indices almost below a point keeps it a τ-family. -/
theorem IsTauFamily.restrict {U : ℕ → Set X} (hU : IsTauFamily U) (z : X) {e : Set ℕ}
    (he : e.Finite) : IsTauFamily fun m : {m | z ∈ U m ∧ m ∉ e} ↦ U m := by
  refine ⟨fun y hfin ↦ ?_, fun y y' ↦ (hU.2 y y').imp (fun hs ↦ ?_) fun hs ↦ ?_⟩
  · refine ((hU.inter_infinite y z).sdiff he) ((hfin.image Subtype.val).subset fun m hm ↦ ?_)
    exact ⟨⟨m, hm.1.1, hm.2⟩, hm.1.2, rfl⟩
  · exact (hs.preimage Subtype.val_injective.injOn).subset fun m hm ↦ hm
  · exact (hs.preimage Subtype.val_injective.injOn).subset fun m hm ↦ hm

/-- If ω-covers split into two parts containing τ-covers, then the index set of any open
τ-family splits into two parts each meeting the index set of every point infinitely often. -/
theorem exists_split_chain [TopologicalSpace X]
    (h : ∀ 𝒰 ∈ omegaCovers X, ∃ 𝒰₁ 𝒰₂ : Set (Set X), Disjoint 𝒰₁ 𝒰₂ ∧ 𝒰₁ ∪ 𝒰₂ = 𝒰 ∧
      (∃ 𝒱₁ ⊆ 𝒰₁, 𝒱₁ ∈ tauCovers X) ∧ ∃ 𝒱₂ ⊆ 𝒰₂, 𝒱₂ ∈ tauCovers X)
    {O : ℕ → Set X} (ho : ∀ t, IsOpen (O t)) (hO : IsTauFamily O) :
    ∃ C : Set ℕ, ∀ x, {t ∈ C | x ∈ O t}.Infinite ∧ {t | t ∉ C ∧ x ∈ O t}.Infinite := by
  by_cases hp : HasGammaPart O univ
  · obtain ⟨A, hA, hAf⟩ := hp
    have : Infinite A := hA.to_subtype
    let ν := Nat.nth (· ∈ A)
    have hν : StrictMono ν := Nat.nth_strictMono hA
    have hνA (m) : ν m ∈ A := Nat.nth_mem_of_infinite hA m
    refine ⟨range fun m ↦ ν (2 * m), fun x ↦ ⟨?_, ?_⟩⟩
    · have hi : (range fun m ↦ ν (2 * m)).Infinite :=
        infinite_range_of_injective fun a b hab ↦ by simpa using hν.injective hab
      refine (hi.sdiff (hAf x (mem_univ x))).mono ?_
      rintro _ ⟨⟨m, rfl⟩, hm⟩
      exact ⟨mem_range_self m, by_contra fun hx ↦ hm ⟨hνA _, hx⟩⟩
    · have hi : (range fun m ↦ ν (2 * m + 1)).Infinite :=
        infinite_range_of_injective fun a b hab ↦ by simpa using hν.injective hab
      refine (hi.sdiff (hAf x (mem_univ x))).mono ?_
      rintro _ ⟨⟨m, rfl⟩, hm⟩
      refine ⟨?_, by_contra fun hx ↦ hm ⟨hνA _, hx⟩⟩
      rintro ⟨n, hn⟩
      have := hν.injective hn
      omega
  · have hX : Nonempty X := by
      by_contra hne
      rw [not_nonempty_iff] at hne
      exact hp ⟨univ, infinite_univ, fun y ↦ (hne.false y).elim⟩
    let e : Set ℕ := {t | O t = univ}
    have he : e.Finite := by
      by_contra hi
      refine hp ⟨e, hi, fun y _ ↦ finite_empty.subset fun t ht ↦ ht.2 ?_⟩
      exact ht.1 ▸ mem_univ y
    have hout (t : {t // t ∉ e}) : ∃ x, x ∉ O t := (ne_univ_iff_exists_notMem _).mp t.property
    choose x hx using hout
    obtain ⟨z, hz⟩ := hO.exists_lower hp (countable_range x)
    let M : Set ℕ := {m | z ∈ O m ∧ m ∉ e}
    let W (m : M) : Set X := O m
    have hWf (E : Set X) : {m | W m = E}.Finite := by
      rcases {m | W m = E}.eq_empty_or_nonempty with h0 | ⟨n, rfl⟩
      · exact h0 ▸ finite_empty
      · refine ((hz _ (mem_range_self ⟨n, n.property.2⟩)).preimage
          Subtype.val_injective.injOn).subset fun m hm ↦ ⟨m.property.1, fun hxm ↦ ?_⟩
        have hxm' : x ⟨n, n.property.2⟩ ∈ W m := hxm
        rw [hm] at hxm'
        exact hx ⟨n, n.property.2⟩ hxm'
    have hWr : range W ∈ tauCovers X :=
      range_mem_tauCovers hWf (fun m ↦ ho m) (fun m ↦ m.property.2) (hO.restrict z he)
    obtain ⟨A, B, hAB, hu, ⟨A', hA', hAτ⟩, B', hB', hBτ⟩ := h _ (tauCovers_subset_omegaCovers hWr)
    have hbig (S S' : Set (Set X)) (hS : S ⊆ range W) (hS' : S' ⊆ S) (hSτ : S' ∈ tauCovers X)
        (x : X) : {t | t ∈ M ∧ O t ∈ S ∧ x ∈ O t}.Infinite := by
      have h1 : {u ∈ range W | u ∈ S ∧ x ∈ u}.Infinite :=
        (hSτ.2.1 x).mono (by
          rintro u ⟨hu, hxu⟩
          exact ⟨hS (hS' hu), hS' hu, hxu⟩)
      have h2 := (infinite_range_iff hWf fun u ↦ u ∈ S ∧ x ∈ u).mp h1
      refine (h2.image Subtype.val_injective.injOn).mono ?_
      rintro _ ⟨m, hm, rfl⟩
      exact ⟨m.property, hm⟩
    refine ⟨{t | t ∈ M ∧ O t ∈ A}, fun x ↦ ⟨?_, ?_⟩⟩
    · refine (hbig A A' (hu ▸ subset_union_left) hA' hAτ x).mono ?_
      exact fun t ht ↦ ⟨⟨ht.1, ht.2.1⟩, ht.2.2⟩
    · refine (hbig B B' (hu ▸ subset_union_right) hB' hBτ x).mono ?_
      exact fun t ht ↦ ⟨fun hc ↦ hAB.le_bot ⟨hc.2, ht.2.1⟩, ht.2.2⟩

/-- Grouping indices along a map with finite fibres preserves τ-families. -/
theorem IsTauFamily.coarsen {V : ℕ → Set X} (hV : IsTauFamily V) {b : ℕ → ℕ}
    (hb : ∀ i, {l | b l = i}.Finite) : IsTauFamily fun i ↦ ⋃ l ∈ {l | b l = i}, V l := by
  refine ⟨fun x hfin ↦ hV.1 x ?_, fun x y ↦ (hV.2 x y).imp (fun hs ↦ ?_) fun hs ↦ ?_⟩
  · refine (hfin.preimage' (f := b) fun i _ ↦ hb i).subset fun l hl ↦ ?_
    exact mem_iUnion₂.mpr ⟨l, rfl, hl⟩
  all_goals
    refine (hs.image b).subset ?_
    rintro i ⟨hx, hy⟩
    obtain ⟨l, rfl, hl⟩ := mem_iUnion₂.mp hx
    exact ⟨l, ⟨hl, fun hyl ↦ hy (mem_iUnion₂.mpr ⟨l, rfl, hyl⟩)⟩, rfl⟩

/-- A point-finite sequence of finite sets of numbers can be grouped into finite blocks so that
sets in blocks at distance at least two are disjoint. -/
theorem exists_blocks (F : ℕ → Finset ℕ) (hF : ∀ n, {l | n ∈ F l}.Finite) :
    ∃ b : ℕ → ℕ, (∀ i, {l | b l = i}.Finite) ∧
      ∀ l l', b l + 2 ≤ b l' → Disjoint (F l) (F l') := by
  have hN (K : ℕ) : ∃ N, ∀ l' ≥ N, ∀ l < K, Disjoint (F l) (F l') := by
    have hfin : (⋃ l ∈ Iio K, ⋃ n ∈ (F l : Set ℕ), {l' | n ∈ F l'}).Finite :=
      (finite_Iio K).biUnion fun l _ ↦ (F l).finite_toSet.biUnion fun n _ ↦ hF n
    obtain ⟨N, hN⟩ := hfin.bddAbove
    refine ⟨N + 1, fun l' hl' l hl ↦ Finset.disjoint_left.mpr fun n hn hn' ↦ ?_⟩
    have := hN (mem_iUnion₂.mpr ⟨l, hl, mem_iUnion₂.mpr ⟨n, hn, hn'⟩⟩)
    omega
  choose N hN using hN
  let k (i : ℕ) : ℕ := Nat.rec 0 (fun _ K ↦ max (K + 1) (N K)) i
  have hks (i) : k (i + 1) = max (k i + 1) (N (k i)) := rfl
  have hk : StrictMono k := strictMono_nat_of_lt_succ fun i ↦ by
    rw [hks]
    exact (Nat.lt_succ_self _).trans_le (le_max_left _ _)
  have hb (l : ℕ) : ∃ i, k i ≤ l ∧ l < k (i + 1) := by
    have hex : ∃ i, l < k i := ⟨l + 1, (Nat.lt_succ_self l).trans_le (hk.id_le _)⟩
    classical
    have h0 : Nat.find hex ≠ 0 := fun h0 ↦ by
      have := Nat.find_spec hex
      rw [h0] at this
      exact Nat.not_lt_zero _ this
    obtain ⟨i, hi⟩ := Nat.exists_eq_succ_of_ne_zero h0
    have hs := Nat.find_spec hex
    rw [hi] at hs
    exact ⟨i, not_lt.mp (Nat.find_min hex (by omega)), hs⟩
  choose b hb₁ hb₂ using hb
  refine ⟨b, fun i ↦ (finite_Iio (k (i + 1))).subset fun l hl ↦ ?_, fun l l' hll ↦ ?_⟩
  · rw [mem_ofPred_eq] at hl
    exact hl ▸ hb₂ l
  · refine hN (k (b l + 1)) l' ?_ l (hb₂ l)
    calc N (k (b l + 1)) ≤ k (b l + 2) := by rw [hks (b l + 1)]; exact le_max_right _ _
      _ ≤ k (b l') := hk.monotone hll
      _ ≤ l' := hb₁ l'

/-- Two null index sets of a τ-family have a null union. -/
theorem IsTauFamily.null_union {E : ℕ → Set X} (hE : IsTauFamily E) {A B : Set ℕ}
    (hA : ∃ x, {i ∈ A | x ∈ E i}.Finite) (hB : ∃ x, {i ∈ B | x ∈ E i}.Finite) :
    ∃ x, {i ∈ A ∪ B | x ∈ E i}.Finite := by
  obtain ⟨x, hx⟩ := hA
  obtain ⟨y, hy⟩ := hB
  rcases hE.2 x y with hs | hs
  · refine ⟨x, ((hx.union hy).union hs).subset ?_⟩
    rintro i ⟨hi | hi, hxi⟩
    · exact Or.inl (Or.inl ⟨hi, hxi⟩)
    · by_cases hyi : y ∈ E i
      · exact Or.inl (Or.inr ⟨hi, hyi⟩)
      · exact Or.inr ⟨hxi, hyi⟩
  · refine ⟨y, ((hx.union hy).union hs).subset ?_⟩
    rintro i ⟨hi | hi, hyi⟩
    · by_cases hxi : x ∈ E i
      · exact Or.inl (Or.inl ⟨hi, hxi⟩)
      · exact Or.inr ⟨hyi, hxi⟩
    · exact Or.inl (Or.inr ⟨hi, hyi⟩)

/-- A τ-family of open sets admits two sets of indices at distance at least two, each meeting the
index set of every point infinitely often, provided τ-families can be split. -/
theorem exists_separated [TopologicalSpace X]
    (hsplit : ∀ O : ℕ → Set X, (∀ t, IsOpen (O t)) → IsTauFamily O →
      ∃ C : Set ℕ, ∀ x, {t ∈ C | x ∈ O t}.Infinite ∧ {t | t ∉ C ∧ x ∈ O t}.Infinite)
    {E : ℕ → Set X} (ho : ∀ i, IsOpen (E i)) (hE : IsTauFamily E) :
    ∃ A B : Set ℕ, (∀ i ∈ A, ∀ j ∈ B, i + 2 ≤ j ∨ j + 2 ≤ i) ∧
      ∀ x, {i ∈ A | x ∈ E i}.Infinite ∧ {i ∈ B | x ∈ E i}.Infinite := by
  let R (r : ℕ) : Set ℕ := {i | i % 4 = r}
  by_cases h02 : (∀ x, {i ∈ R 0 | x ∈ E i}.Infinite) ∧ ∀ x, {i ∈ R 2 | x ∈ E i}.Infinite
  · refine ⟨R 0, R 2, fun i hi j hj ↦ ?_, fun x ↦ ⟨h02.1 x, h02.2 x⟩⟩
    have hi' : i % 4 = 0 := hi
    have hj' : j % 4 = 2 := hj
    omega
  by_cases h13 : (∀ x, {i ∈ R 1 | x ∈ E i}.Infinite) ∧ ∀ x, {i ∈ R 3 | x ∈ E i}.Infinite
  · refine ⟨R 1, R 3, fun i hi j hj ↦ ?_, fun x ↦ ⟨h13.1 x, h13.2 x⟩⟩
    have hi' : i % 4 = 1 := hi
    have hj' : j % 4 = 3 := hj
    omega
  -- all but a null set of indices lies in the pairs `{4t + c, 4t + c + 1}`
  have hnull : ∃ c z, {i | z ∈ E i ∧ ∀ t, i ≠ 4 * t + c ∧ i ≠ 4 * t + c + 1}.Finite := by
    have hc (c r s : ℕ) (hrs : ∀ i ≥ c, (∀ t, i ≠ 4 * t + c ∧ i ≠ 4 * t + c + 1) →
        i % 4 = r ∨ i % 4 = s) (hr : ∃ x, {i ∈ R r | x ∈ E i}.Finite)
        (hs : ∃ x, {i ∈ R s | x ∈ E i}.Finite) :
        ∃ c z, {i | z ∈ E i ∧ ∀ t, i ≠ 4 * t + c ∧ i ≠ 4 * t + c + 1}.Finite := by
      obtain ⟨z, hz⟩ := hE.null_union hr hs
      refine ⟨c, z, (hz.union (finite_Iio c)).subset fun i hi ↦ ?_⟩
      rcases lt_or_ge i c with hic | hic
      · exact Or.inr hic
      · exact Or.inl ⟨hrs i hic hi.2, hi.1⟩
    have key (i c : ℕ) (hic : c ≤ i) (ht : ∀ t, i ≠ 4 * t + c ∧ i ≠ 4 * t + c + 1) :
        (i - c) % 4 = 2 ∨ (i - c) % 4 = 3 := by
      have := ht ((i - c) / 4)
      omega
    simp only [not_and_or, not_forall, not_infinite] at h02 h13
    rcases h02 with h0 | h2 <;> rcases h13 with h1 | h3
    · exact hc 2 0 1 (fun i hi ht ↦ by have := key i 2 hi ht; omega) h0 h1
    · exact hc 1 0 3 (fun i hi ht ↦ by have := key i 1 hi ht; omega) h0 h3
    · exact hc 3 2 1 (fun i hi ht ↦ by have := key i 3 hi ht; omega) h2 h1
    · exact hc 0 2 3 (fun i hi ht ↦ by have := key i 0 hi ht; omega) h2 h3
  obtain ⟨c, z, hz⟩ := hnull
  let O (t : ℕ) : Set X := E (4 * t + c) ∪ E (4 * t + c + 1)
  let q (i : ℕ) : ℕ := (i - c) / 4
  have hq (t) : q (4 * t + c) = t ∧ q (4 * t + c + 1) = t := by
    constructor <;> simp only [q] <;> omega
  have hO : IsTauFamily O := by
    refine ⟨fun x hfin ↦ ?_, fun x y ↦ (hE.2 x y).imp (fun hs ↦ ?_) fun hs ↦ ?_⟩
    · refine ((hE.inter_infinite x z).sdiff hz) ?_
      refine ((hfin.image fun t ↦ 4 * t + c).union (hfin.image fun t ↦ 4 * t + c + 1)).subset ?_
      rintro i ⟨⟨hzi, hxi⟩, hi⟩
      have : ∃ t, i = 4 * t + c ∨ i = 4 * t + c + 1 := by
        by_contra! hc
        exact hi ⟨hzi, hc⟩
      obtain ⟨t, rfl | rfl⟩ := this
      · exact Or.inl ⟨t, Or.inl hxi, rfl⟩
      · exact Or.inr ⟨t, Or.inr hxi, rfl⟩
    all_goals
      refine (hs.image q).subset ?_
      rintro t ⟨ha | ha, hb⟩
      · exact ⟨_, ⟨ha, fun hc ↦ hb (Or.inl hc)⟩, (hq t).1⟩
      · exact ⟨_, ⟨ha, fun hc ↦ hb (Or.inr hc)⟩, (hq t).2⟩
  obtain ⟨C, hC⟩ := hsplit O (fun t ↦ (ho _).union (ho _)) hO
  have hinf (C : Set ℕ) (x : X) (hx : {t | t ∈ C ∧ x ∈ O t}.Infinite) :
      {i ∈ {i | ∃ t ∈ C, i = 4 * t + c ∨ i = 4 * t + c + 1} | x ∈ E i}.Infinite := by
    intro hfin
    refine hx ((hfin.image q).subset ?_)
    rintro t ⟨ht, hx | hx⟩
    · exact ⟨_, ⟨⟨t, ht, Or.inl rfl⟩, hx⟩, (hq t).1⟩
    · exact ⟨_, ⟨⟨t, ht, Or.inr rfl⟩, hx⟩, (hq t).2⟩
  refine ⟨{i | ∃ t ∈ C, i = 4 * t + c ∨ i = 4 * t + c + 1},
    {i | ∃ t ∈ Cᶜ, i = 4 * t + c ∨ i = 4 * t + c + 1}, ?_,
    fun x ↦ ⟨hinf C x (hC x).1, hinf Cᶜ x (hC x).2⟩⟩
  rintro i ⟨t, ht, hi⟩ j ⟨s, hs, hj⟩
  have hts : t ≠ s := fun h ↦ hs (h ▸ ht)
  omega

/-- Two disjoint index sets, each covering every point infinitely often, obtained from a τ-family
of finite unions. -/
theorem exists_disjoint_large [TopologicalSpace X]
    (hsplit : ∀ O : ℕ → Set X, (∀ t, IsOpen (O t)) → IsTauFamily O →
      ∃ C : Set ℕ, ∀ x, {t ∈ C | x ∈ O t}.Infinite ∧ {t | t ∉ C ∧ x ∈ O t}.Infinite)
    {U : ℕ → Set X} (ho : ∀ n, IsOpen (U n)) (F : ℕ → Finset ℕ)
    (hF : ∀ n, {l | n ∈ F l}.Finite) (hτ : IsTauFamily fun l ↦ ⋃ n ∈ F l, U n) :
    ∃ A B : Set ℕ, Disjoint A B ∧
      ∀ x, {n ∈ A | x ∈ U n}.Infinite ∧ {n ∈ B | x ∈ U n}.Infinite := by
  obtain ⟨b, hb, hbd⟩ := exists_blocks F hF
  obtain ⟨S, T, hST, hinf⟩ := exists_separated hsplit
    (fun i ↦ isOpen_biUnion fun l _ ↦ isOpen_biUnion fun n _ ↦ ho n) (hτ.coarsen hb)
  have key (S : Set ℕ) (x : X)
      (hx : {i ∈ S | x ∈ ⋃ l ∈ {l | b l = i}, ⋃ n ∈ F l, U n}.Infinite) :
      {n ∈ {n | ∃ l, n ∈ F l ∧ b l ∈ S} | x ∈ U n}.Infinite := by
    intro hfin
    refine hx (((hfin.biUnion fun n _ ↦ hF n).image b).subset ?_)
    rintro i ⟨hi, hxi⟩
    obtain ⟨l, rfl, hl⟩ := mem_iUnion₂.mp hxi
    obtain ⟨n, hn, hxn⟩ := mem_iUnion₂.mp hl
    exact ⟨l, mem_iUnion₂.mpr ⟨n, ⟨⟨l, hn, hi⟩, hxn⟩, hn⟩, rfl⟩
  refine ⟨_, _, disjoint_left.mpr ?_, fun x ↦ ⟨key S x (hinf x).1, key T x (hinf x).2⟩⟩
  rintro n ⟨l, hl, hls⟩ ⟨l', hl', hlt⟩
  rcases hST _ hls _ hlt with h | h
  · exact Finset.disjoint_left.mp (hbd l l' h) hl hl'
  · exact Finset.disjoint_left.mp (hbd l' l h) hl' hl

/-- In second countable `T₁` spaces, if ω-covers split into parts containing τ-covers, then large
covers split into parts containing large covers. -/
theorem split_large [TopologicalSpace X] [T1Space X] [SecondCountableTopology X]
    (h : ∀ 𝒰 ∈ omegaCovers X, ∃ 𝒰₁ 𝒰₂ : Set (Set X), Disjoint 𝒰₁ 𝒰₂ ∧ 𝒰₁ ∪ 𝒰₂ = 𝒰 ∧
      (∃ 𝒱₁ ⊆ 𝒰₁, 𝒱₁ ∈ tauCovers X) ∧ ∃ 𝒱₂ ⊆ 𝒰₂, 𝒱₂ ∈ tauCovers X)
    {𝒰 : Set (Set X)} (h𝒰 : 𝒰 ∈ largeCovers X) :
    ∃ 𝒰₁ 𝒰₂ : Set (Set X), Disjoint 𝒰₁ 𝒰₂ ∧ 𝒰₁ ∪ 𝒰₂ = 𝒰 ∧
      (∃ 𝒱₁ ⊆ 𝒰₁, 𝒱₁ ∈ largeCovers X) ∧ ∃ 𝒱₂ ⊆ 𝒰₂, 𝒱₂ ∈ largeCovers X := by
  classical
  have hX : Nonempty X := h𝒰.1.toIsCover.nonempty_type
  obtain ⟨V, hV, hVl, hVc⟩ := largeCovers_countable h𝒰
  have : Countable V := hVc.to_subtype
  have : Infinite V := ((hVl.2 hX.some).mono (sep_subset _ _)).to_subtype
  obtain ⟨e⟩ : Nonempty (ℕ ≃ V) := nonempty_equiv_of_countable
  let U (n : ℕ) : Set X := e n
  have hUinj : Injective U := Subtype.val_injective.comp e.injective
  have hUV (n) : U n ∈ V := (e n).property
  have ho (n) : IsOpen (U n) := hVl.1.isOpen _ (hUV n)
  have hφ (x : X) : {n | x ∈ U n}.Infinite := by
    refine fun hfin ↦ hVl.2 x ((hfin.image U).subset fun u hu ↦ ?_)
    obtain ⟨n, hn⟩ := e.surjective ⟨u, hu.1⟩
    have hn' : U n = u := congrArg Subtype.val hn
    exact ⟨n, (hn' ▸ hu.2 : x ∈ U n), hn'⟩
  -- a τ-family of finite unions using every index finitely often
  have hF : ∃ F : ℕ → Finset ℕ, (∀ n, {l | n ∈ F l}.Finite) ∧
      IsTauFamily fun l ↦ ⋃ n ∈ F l, U n := by
    by_cases hA : ∀ m, ∃ F : Finset ℕ, (∀ n ∈ F, m ≤ n) ∧ ⋃ n ∈ F, U n = univ
    · choose F hF hFu using hA
      refine ⟨F, fun n ↦ (finite_Iic n).subset fun l hl ↦ hF l n hl, ?_⟩
      simp only [hFu]
      exact ⟨fun x ↦ by simpa using infinite_univ, fun x y ↦ by simp⟩
    · push Not at hA
      obtain ⟨m₀, hm₀⟩ := hA
      have hω (m : ℕ) : {u | ∃ F : Finset ℕ, (∀ n ∈ F, m₀ + m ≤ n) ∧ u = ⋃ n ∈ F, U n} ∈
          omegaCovers X := by
        refine mem_omegaCovers_of_forall_finset_subset ?_ ?_ fun G ↦ ?_
        · rintro _ ⟨F, -, rfl⟩
          exact isOpen_biUnion fun n _ ↦ ho n
        · rintro ⟨F, hF, hu⟩
          exact hm₀ F (fun n hn ↦ (Nat.le_add_right _ _).trans (hF n hn)) hu.symm
        · choose n hn hxn using fun x ↦ (hφ x).exists_gt (m₀ + m)
          refine ⟨_, ⟨G.image n, fun i hi ↦ ?_, rfl⟩, fun x hx ↦ ?_⟩
          · obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hi
            exact (hxn x).le
          · exact mem_iUnion₂.mpr ⟨n x, Finset.mem_image_of_mem n hx, hn x⟩
      have hsfin := sfin_omegaTau fun 𝒲 h𝒲 ↦ by
        obtain ⟨A, B, -, hu, ⟨A', hA', hAτ⟩, -⟩ := h 𝒲 h𝒲
        exact ⟨A', hA'.trans (hu ▸ subset_union_left), hAτ⟩
      obtain ⟨ℱ, hℱ, hℱτ⟩ := hsfin _ hω
      have hci : (⋃ m, ℱ m).Countable := countable_iUnion fun m ↦ (hℱ m).1.countable
      have : Countable ↥(⋃ m, ℱ m) := hci.to_subtype
      have : Infinite ↥(⋃ m, ℱ m) := ((hℱτ.2.1 hX.some).mono (sep_subset _ _)).to_subtype
      obtain ⟨e'⟩ : Nonempty (ℕ ≃ ↥(⋃ m, ℱ m)) := nonempty_equiv_of_countable
      let W (l : ℕ) : Set X := e' l
      have hWinj : Injective W := Subtype.val_injective.comp e'.injective
      have hWr : range W = ⋃ m, ℱ m := by
        rw [show W = Subtype.val ∘ e' from rfl, e'.surjective.range_comp, Subtype.range_coe]
      have hWτ : IsTauFamily W := isTauFamily_of_range
        (fun E ↦ Set.Subsingleton.finite fun i hi j hj ↦ hWinj (hi.trans hj.symm)) (by rwa [hWr])
      choose m hm using fun l ↦ mem_iUnion.mp (e' l).property
      choose F hF hFW using fun l ↦ (hℱ (m l)).2 (hm l)
      refine ⟨F, fun n ↦ ?_, by
        convert hWτ using 2 with l
        exact (hFW l).symm⟩
      refine (((finite_Iic n).biUnion fun j _ ↦ (hℱ j).1).preimage hWinj.injOn).subset
        fun l hl ↦ ?_
      have := hF l n hl
      exact mem_iUnion₂.mpr ⟨m l, by rw [mem_Iic]; omega, hm l⟩
  obtain ⟨F, hF, hFτ⟩ := hF
  obtain ⟨A, B, hAB, hinf⟩ := exists_disjoint_large
    (fun O hO hOτ ↦ exists_split_chain h hO hOτ) ho F hF hFτ
  have hlarge (S : Set ℕ) (hS : ∀ x, {n ∈ S | x ∈ U n}.Infinite) : U '' S ∈ largeCovers X := by
    have hi (x : X) : {u ∈ U '' S | x ∈ u}.Infinite := by
      refine ((hS x).image hUinj.injOn).mono ?_
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨mem_image_of_mem U hn.1, hn.2⟩
    refine ⟨⟨⟨(hi hX.some).nonempty.imp fun _ hu ↦ hu.1, fun x ↦ (hi x).nonempty, ?_⟩, ?_⟩, hi⟩
    · rintro ⟨n, -, hn⟩
      exact hVl.1.not_univ (hn ▸ hUV n)
    · rintro _ ⟨n, -, rfl⟩
      exact ho n
  refine ⟨U '' A, 𝒰 \ U '' A, disjoint_sdiff_right, union_sdiff_cancel ?_,
    ⟨_, subset_rfl, hlarge A fun x ↦ (hinf x).1⟩, U '' B, ?_, hlarge B fun x ↦ (hinf x).2⟩
  · rintro _ ⟨n, -, rfl⟩
    exact hV (hUV n)
  · rintro _ ⟨n, hn, rfl⟩
    refine ⟨hV (hUV n), ?_⟩
    rintro ⟨m, hm, hmn⟩
    exact hAB.le_bot ⟨hm, hUinj hmn ▸ hn⟩

/-- TBE-OP-3021. For sets of reals `Split(Ω, Τ)` implies `Split(Λ, Λ)`. -/
theorem op3021 : Opit2Ch01To17.TsabanSplitOmegaTauImpliesSplitLambdaLambda :=
  fun _ h _ h𝒰 ↦ split_large h h𝒰

end TopologyByExample.OpenProblems.Resolved.TauSelections
