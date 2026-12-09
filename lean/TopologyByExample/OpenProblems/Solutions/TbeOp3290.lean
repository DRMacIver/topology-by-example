/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
import Mathlib.Data.Nat.Nth
import Mathlib.Data.Nat.Pairing

/-!
# TBE-OP-3290: equivalence of `α_{1.5}` and `α₁` in all Hausdorff topological groups

Formalizes the theorem of B. Tsaban and L. Zdomskyy (*Arhangel'skii sheaf amalgamations in
topological groups*, Fundamenta Mathematicae 232 (2016), no. 3, 281–293, Theorem 1.2) that every
`α_{1.5}` topological group is an `α₁`-space, resolving Shakhmatov's question (in Hušek and
van Mill, *Recent Progress in General Topology II*, Ch. 17, after Theorem 3.7, p. 468).

The implication `α₁ → α_{1.5}` is immediate. For `α_{1.5} → α₁`, translate a countable sheaf of
convergent sequences to the identity `1`. If no sequence with infinite range converges to `1`, then
in a Hausdorff group every sequence converging to `1` is eventually constant, so the constant
sequence witnesses `α₁`. Otherwise, pick an injective sequence `r → 1`, perturb an enumeration of
all terms of all given sequences by a strictly increasing subsequence of `r` so that the products
`u_k = r_{p_k} · a_{n_k, m_k}` are pairwise distinct, group them into pairwise disjoint convergent
sequences `S'_j → 1` whose `j`-th row covers all `a_{i, m}` for `i ≤ j`, apply `α_{1.5}` to obtain
`t' → 1`, and multiply back by `r_{p_k}⁻¹` on the infinite index set pulled back from `range t'`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3290

open Set Filter Function Topology
open TopologyByExample.OpenProblems.RecentProgress2

/-- Explicit bijection `(ℕ × ℕ × ℕ) → ℕ` via `Nat.pair`. -/
private def code (n m j : ℕ) : ℕ := Nat.pair (Nat.pair n m) j

private def decodeN (k : ℕ) : ℕ := (Nat.unpair (Nat.unpair k).1).1
private def decodeM (k : ℕ) : ℕ := (Nat.unpair (Nat.unpair k).1).2
private def decodeJ (k : ℕ) : ℕ := (Nat.unpair k).2

@[simp] private lemma decodeN_code (n m j : ℕ) : decodeN (code n m j) = n := by
  simp [decodeN, code]

@[simp] private lemma decodeM_code (n m j : ℕ) : decodeM (code n m j) = m := by
  simp [decodeM, code]

@[simp] private lemma decodeJ_code (n m j : ℕ) : decodeJ (code n m j) = j := by
  simp [decodeJ, code]

/-- Any injective sequence whose terms all lie in the range of a convergent sequence `t' → x`
also converges to `x`. -/
private lemma tendsto_of_injective_mem_range {X : Type*} [TopologicalSpace X] {x : X}
    {t' v : ℕ → X} (ht' : Tendsto t' atTop (𝓝 x)) (hv : Injective v)
    (hmem : ∀ l, v l ∈ range t') : Tendsto v atTop (𝓝 x) := by
  rw [tendsto_atTop']
  intro U hU
  obtain ⟨N, hN⟩ := (tendsto_atTop'.mp ht') U hU
  have hfin : {l : ℕ | v l ∉ U}.Finite := by
    refine (((Set.finite_Iio N).image t').preimage hv.injOn).subset ?_
    intro l hl
    obtain ⟨d, hd⟩ := hmem l
    refine ⟨d, ?_, hd⟩
    by_contra hlt
    exact hl (hd ▸ hN d (le_of_not_gt hlt))
  obtain ⟨L, hL⟩ := hfin.bddAbove
  refine ⟨L + 1, fun l hl => ?_⟩
  by_contra hnot
  exact absurd (hL hnot) (by omega)

/-- Any convergent sequence with infinite range admits an injective subsequence converging to the
same limit. -/
private lemma exists_injective_tendsto_of_infinite_range {X : Type*} [TopologicalSpace X] {x : X}
    {r₀ : ℕ → X} (hr₀ : Tendsto r₀ atTop (𝓝 x)) (hinf : (range r₀).Infinite) :
    ∃ r : ℕ → X, Injective r ∧ Tendsto r atTop (𝓝 x) := by
  classical
  have hstep : ∀ (bound : ℕ) (S : Finset X), ∃ i, bound < i ∧ r₀ i ∉ S := by
    intro bound S
    have hinf_tail : (r₀ '' Set.Ioi bound).Infinite := by
      by_contra hfin
      rw [Set.not_infinite] at hfin
      have hsub : range r₀ ⊆ r₀ '' Set.Iic bound ∪ r₀ '' Set.Ioi bound := by
        rintro _ ⟨i, rfl⟩
        rcases le_or_gt i bound with h | h
        · exact Or.inl ⟨i, h, rfl⟩
        · exact Or.inr ⟨i, h, rfl⟩
      exact hinf ((((Set.finite_Iic bound).image r₀).union hfin).subset hsub)
    obtain ⟨_, ⟨i, hi, rfl⟩, hyS⟩ := (hinf_tail.sdiff S.finite_toSet).nonempty
    exact ⟨i, hi, hyS⟩
  let state : ℕ → ℕ × Finset X := Nat.rec (0, {r₀ 0}) fun _ p =>
    let i := (hstep p.1 p.2).choose
    (i, insert (r₀ i) p.2)
  let f : ℕ → ℕ := fun k => (state k).1
  have hf_lt : ∀ k, f k < f (k + 1) := fun k => (hstep (state k).1 (state k).2).choose_spec.1
  have hf_mono : StrictMono f := strictMono_nat_of_lt_succ hf_lt
  have hmem : ∀ k j, j ≤ k → r₀ (f j) ∈ (state k).2 := by
    intro k
    induction k with
    | zero =>
      intro j hj
      obtain rfl : j = 0 := Nat.eq_zero_of_le_zero hj
      simp [state, f]
    | succ k ih =>
      intro j hj
      rcases eq_or_lt_of_le hj with rfl | hlt
      · exact Finset.mem_insert_self _ _
      · exact Finset.mem_insert_of_mem (ih j (Nat.lt_succ_iff.mp hlt))
  have hnotmem : ∀ k, r₀ (f (k + 1)) ∉ (state k).2 :=
    fun k => (hstep (state k).1 (state k).2).choose_spec.2
  refine ⟨r₀ ∘ f, ?_, hr₀.comp hf_mono.tendsto_atTop⟩
  intro j k hjk
  dsimp at hjk
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have h1 : r₀ (f j) ∈ (state (k - 1)).2 := hmem (k - 1) j (by omega)
    have h2 : r₀ (f k) ∉ (state (k - 1)).2 := by
      have hk : k - 1 + 1 = k := by omega
      simpa [hk] using hnotmem (k - 1)
    rw [hjk] at h1
    exact h2 h1
  · have h1 : r₀ (f k) ∈ (state (j - 1)).2 := hmem (j - 1) k (by omega)
    have h2 : r₀ (f j) ∉ (state (j - 1)).2 := by
      have hj : j - 1 + 1 = j := by omega
      simpa [hj] using hnotmem (j - 1)
    rw [← hjk] at h1
    exact h2 h1

/-- Given an injective sequence `r` in a group `G` and any sequence `b : ℕ → G`, there is a
strictly increasing `p : ℕ → ℕ` making `k ↦ r (p k) * b k` injective. -/
private lemma exists_strictMono_mul_injective {G : Type*} [Group G]
    {r : ℕ → G} (hr : Injective r) (b : ℕ → G) :
    ∃ p : ℕ → ℕ, StrictMono p ∧ Injective (fun k => r (p k) * b k) := by
  classical
  have hstep : ∀ (bound : ℕ) (S : Finset G) (g : G), ∃ i, bound < i ∧ r i * g ∉ S := by
    intro bound S g
    have hinj : Injective (fun i => r i * g) := fun _ _ h => hr (mul_right_cancel h)
    have hinf : ((fun i => r i * g) '' Set.Ioi bound).Infinite :=
      (Set.Ioi_infinite bound).image hinj.injOn
    obtain ⟨_, ⟨i, hi, rfl⟩, hyS⟩ := (hinf.sdiff S.finite_toSet).nonempty
    exact ⟨i, hi, hyS⟩
  let state : ℕ → ℕ × Finset G := Nat.rec (0, {r 0 * b 0}) fun k p =>
    let i := (hstep p.1 p.2 (b (k + 1))).choose
    (i, insert (r i * b (k + 1)) p.2)
  let p : ℕ → ℕ := fun k => (state k).1
  have hp_lt : ∀ k, p k < p (k + 1) :=
    fun k => (hstep (state k).1 (state k).2 (b (k + 1))).choose_spec.1
  have hp_mono : StrictMono p := strictMono_nat_of_lt_succ hp_lt
  have hmem : ∀ k j, j ≤ k → r (p j) * b j ∈ (state k).2 := by
    intro k
    induction k with
    | zero =>
      intro j hj
      obtain rfl : j = 0 := Nat.eq_zero_of_le_zero hj
      simp [state, p]
    | succ k ih =>
      intro j hj
      rcases eq_or_lt_of_le hj with rfl | hlt
      · exact Finset.mem_insert_self _ _
      · exact Finset.mem_insert_of_mem (ih j (Nat.lt_succ_iff.mp hlt))
  have hnotmem : ∀ k, r (p (k + 1)) * b (k + 1) ∉ (state k).2 :=
    fun k => (hstep (state k).1 (state k).2 (b (k + 1))).choose_spec.2
  refine ⟨p, hp_mono, fun j k hjk => ?_⟩
  dsimp at hjk
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have h1 := hmem (k - 1) j (by omega)
    have h2 : r (p k) * b k ∉ (state (k - 1)).2 := by
      have hk : k - 1 + 1 = k := by omega
      simpa [hk] using hnotmem (k - 1)
    rw [hjk] at h1
    exact h2 h1
  · have h1 := hmem (j - 1) k (by omega)
    have h2 : r (p j) * b j ∉ (state (j - 1)).2 := by
      have hj : j - 1 + 1 = j := by omega
      simpa [hj] using hnotmem (j - 1)
    rw [← hjk] at h1
    exact h2 h1

/-- Any injective function `ℕ → ℕ` tends to `atTop`. -/
private lemma tendsto_atTop_of_injective {f : ℕ → ℕ} (hf : Injective f) :
    Tendsto f atTop atTop := by
  rw [tendsto_atTop_atTop]
  intro B
  have hfin : (f ⁻¹' Set.Iio B).Finite := (Set.finite_Iio B).preimage hf.injOn
  obtain ⟨N, hN⟩ := hfin.bddAbove
  refine ⟨N + 1, fun q hq => ?_⟩
  by_contra hlt
  exact absurd (hN (show q ∈ f ⁻¹' Set.Iio B from not_le.mp hlt)) (by omega)

/-- Every `α₁`-space is an `α_{1.5}`-space. -/
private lemma isAlphaThreeHalvesSpace_of_isAlpha1Space {X : Type*} [TopologicalSpace X]
    (h1 : IsAlpha1Space X) : IsAlphaThreeHalvesSpace X := by
  intro x s hs _
  obtain ⟨t, ht_lim, ht_cov⟩ := h1 x s (fun n => (hs n).1)
  refine ⟨t, ht_lim, ?_⟩
  have huniv : {n : ℕ | ∃ N : ℕ, ∀ k ≥ N, s n k ∈ range t} = univ :=
    eq_univ_of_forall ht_cov
  rw [huniv]
  exact Set.infinite_univ

/-- Every Hausdorff `α_{1.5}` topological group is an `α₁`-space
(Tsaban--Zdomskyy 2016, Theorem 1.2). -/
private lemma isAlpha1Space_of_isAlphaThreeHalvesSpace {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [T2Space G] (h32 : IsAlphaThreeHalvesSpace G) :
    IsAlpha1Space G := by
  classical
  intro x s hs
  let a : ℕ → ℕ → G := fun n k => x⁻¹ * s n k
  have ha : ∀ n, Tendsto (a n) atTop (𝓝 (1 : G)) := fun n => by
    simpa [a] using (tendsto_const_nhds (x := x⁻¹)).mul (hs n)
  by_cases h_ex : ∃ r₀ : ℕ → G, Tendsto r₀ atTop (𝓝 (1 : G)) ∧ (range r₀).Infinite
  · obtain ⟨r₀, hr₀_lim, hr₀_inf⟩ := h_ex
    obtain ⟨r, hr_inj, hr_lim⟩ := exists_injective_tendsto_of_infinite_range hr₀_lim hr₀_inf
    let b : ℕ → G := fun k => a (decodeN k) (decodeM k)
    obtain ⟨p, hp_mono, hu_inj⟩ := exists_strictMono_mul_injective hr_inj b
    let t : ℕ → G := fun k => r (p k)
    have ht_lim : Tendsto t atTop (𝓝 (1 : G)) := hr_lim.comp hp_mono.tendsto_atTop
    let u : ℕ → G := fun k => t k * b k
    let idx : ℕ → ℕ → ℕ := fun j q => code (q % (j + 1)) (q / (j + 1)) j
    have hidx_inj : ∀ j, Injective (idx j) := by
      intro j q₁ q₂ hEq
      have hmod : q₁ % (j + 1) = q₂ % (j + 1) := by
        simpa [idx] using congrArg decodeN hEq
      have hdiv : q₁ / (j + 1) = q₂ / (j + 1) := by
        simpa [idx] using congrArg decodeM hEq
      rw [← Nat.div_add_mod q₁ (j + 1), ← Nat.div_add_mod q₂ (j + 1), hmod, hdiv]
    let S' : ℕ → ℕ → G := fun j q => u (idx j q)
    have hS'_lim : ∀ j, Tendsto (S' j) atTop (𝓝 (1 : G)) := by
      intro j
      have ht_idx : Tendsto (fun q => t (idx j q)) atTop (𝓝 (1 : G)) :=
        ht_lim.comp (tendsto_atTop_of_injective (hidx_inj j))
      have ha_idx : Tendsto (fun q => a (q % (j + 1)) (q / (j + 1))) atTop (𝓝 (1 : G)) := by
        rw [tendsto_atTop']
        intro U hU
        have hM : ∀ i : Fin (j + 1), ∃ M : ℕ, ∀ m ≥ M, a i.val m ∈ U :=
          fun i => (tendsto_atTop'.mp (ha i.val)) U hU
        choose M hM using hM
        let M₀ : ℕ := Finset.univ.sup M
        refine ⟨M₀ * (j + 1), fun q hq => ?_⟩
        have hlt : q % (j + 1) < j + 1 := Nat.mod_lt q (Nat.succ_pos j)
        have hle : M ⟨q % (j + 1), hlt⟩ ≤ M₀ := Finset.le_sup (f := M) (Finset.mem_univ _)
        have hdiv : M₀ ≤ q / (j + 1) := (Nat.le_div_iff_mul_le (Nat.succ_pos j)).mpr hq
        exact hM ⟨q % (j + 1), hlt⟩ (q / (j + 1)) (le_trans hle hdiv)
      have hmul := ht_idx.mul ha_idx
      rw [one_mul] at hmul
      refine hmul.congr fun q => ?_
      simp [S', u, b, idx]
    have hS'_inf : ∀ j, (range (S' j)).Infinite := fun j =>
      Set.infinite_range_of_injective (hu_inj.comp (hidx_inj j))
    have hS'_disj : Pairwise (fun j₁ j₂ => Disjoint (range (S' j₁)) (range (S' j₂))) := by
      intro j₁ j₂ hne
      rw [Set.disjoint_left]
      rintro _ ⟨q₁, rfl⟩ ⟨q₂, hEq⟩
      have hidx_eq : idx j₁ q₁ = idx j₂ q₂ := hu_inj hEq.symm
      have hj : j₁ = j₂ := by simpa [idx] using congrArg decodeJ hidx_eq
      exact hne hj
    obtain ⟨t', ht'_lim, hI_inf⟩ := h32 1 S' (fun j => ⟨hS'_lim j, hS'_inf j⟩) hS'_disj
    let I : Set ℕ := {j : ℕ | ∃ N : ℕ, ∀ q ≥ N, S' j q ∈ range t'}
    let K : Set ℕ := {k : ℕ | u k ∈ range t'}
    have hK_inf : K.Infinite := by
      obtain ⟨j₀, N₀, hN₀⟩ := hI_inf.nonempty
      refine ((Set.Ici_infinite N₀).image (hidx_inj j₀).injOn).mono ?_
      rintro _ ⟨q, hq, rfl⟩
      exact hN₀ q hq
    let e : ℕ → ℕ := Nat.nth (· ∈ K)
    have he_mem : ∀ l, e l ∈ K := fun l => Nat.nth_mem_of_infinite hK_inf l
    have he_mono : StrictMono e := Nat.nth_strictMono hK_inf
    let w : ℕ → G := fun l => b (e l)
    have hw_lim : Tendsto w atTop (𝓝 (1 : G)) := by
      have hinv : Tendsto (fun l => (t (e l))⁻¹) atTop (𝓝 (1 : G)) := by
        simpa using (ht_lim.comp he_mono.tendsto_atTop).inv
      have hu_lim : Tendsto (fun l => u (e l)) atTop (𝓝 (1 : G)) :=
        tendsto_of_injective_mem_range ht'_lim (hu_inj.comp he_mono.injective) he_mem
      have hmul := hinv.mul hu_lim
      rw [one_mul] at hmul
      refine hmul.congr fun l => ?_
      simp [w, u]
    refine ⟨fun l => x * w l, ?_, ?_⟩
    · simpa using (tendsto_const_nhds (x := x)).mul hw_lim
    · intro i
      obtain ⟨j, hjI, hij⟩ := hI_inf.exists_gt i
      obtain ⟨N, hN⟩ := hjI
      refine ⟨N, fun m hm => ?_⟩
      let q : ℕ := (j + 1) * m + i
      have hqN : N ≤ q := le_trans hm (le_trans (Nat.le_mul_of_pos_left m (Nat.succ_pos j))
        (Nat.le_add_right _ _))
      have hq_mod : q % (j + 1) = i := by
        rw [Nat.mul_add_mod, Nat.mod_eq_of_lt (by omega)]
      have hq_div : q / (j + 1) = m := by
        rw [Nat.mul_add_div (Nat.succ_pos j), Nat.div_eq_of_lt (by omega), add_zero]
      have hidx_eq : idx j q = code i m j := by
        simp [idx, hq_mod, hq_div]
      have hmemK : code i m j ∈ K := by
        have hSq := hN q hqN
        simpa [K, S', hidx_eq] using hSq
      let l : ℕ := Nat.count (· ∈ K) (code i m j)
      have hel : e l = code i m j := Nat.nth_count hmemK
      refine ⟨l, ?_⟩
      have hwl : w l = a i m := by
        simp [w, hel, b]
      simp [hwl, a]
  · refine ⟨fun _ => x, tendsto_const_nhds, fun n => ?_⟩
    have hfin : (range (a n)).Finite := by
      by_contra hinf
      exact h_ex ⟨a n, ha n, hinf⟩
    have hopen : IsOpen ((range (a n) \ {1})ᶜ) :=
      (hfin.sdiff (t := {1})).isClosed.isOpen_compl
    have h1mem : (1 : G) ∈ (range (a n) \ {1})ᶜ := fun h => h.2 rfl
    obtain ⟨N, hN⟩ := (tendsto_atTop'.mp (ha n)) _ (hopen.mem_nhds h1mem)
    refine ⟨N, fun k hk => ?_⟩
    have hak : a n k = 1 := by
      by_contra hne
      exact hN k hk ⟨⟨k, rfl⟩, hne⟩
    refine ⟨0, ?_⟩
    have hs_eq : s n k = x := by
      have := congrArg (x * ·) hak
      simpa [a] using this
    exact hs_eq.symm

/-- Verified resolution of TBE-OP-3290: in every Hausdorff topological group, `α_{1.5}` and `α₁`
are equivalent (Tsaban--Zdomskyy 2016, Theorem 1.2). -/
public theorem proved : ShakhmatovAlphaThreeHalvesEquivAlphaOneForAllGroups := by
  intro G _ _ hG hT2
  have := hG
  have := hT2
  exact ⟨isAlpha1Space_of_isAlphaThreeHalvesSpace, isAlphaThreeHalvesSpace_of_isAlpha1Space⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3290
