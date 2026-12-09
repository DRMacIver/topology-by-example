/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# Resolution of TBE-OP-3191

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3191

open Set Filter Function Topology
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.RecentProgress2

variable {X : Type}

lemma cp_tendsto_iff [TopologicalSpace X] {α : Type} {l : Filter α} (f : α → CpSpace X)
    (x : CpSpace X) :
    Tendsto f l (𝓝 x) ↔ ∀ p : X, Tendsto (fun a => (f a).val p) l (𝓝 (x.val p)) := by
  have h1 : Tendsto f l (𝓝 x) ↔ Tendsto (fun a => (f a).val) l (𝓝 x.val) :=
    tendsto_subtype_rng (p := fun g : X → ℝ => Continuous g)
  rw [h1, tendsto_pi_nhds]

/-- The filter of pairs `n < m` in `I` beyond `k`. -/
def pairFilter (I : Set ℕ) : Filter (ℕ × ℕ) :=
  ⨅ k : ℕ, 𝓟 {q : ℕ × ℕ | q.1 ∈ I ∧ q.2 ∈ I ∧ k < q.1 ∧ q.1 < q.2}

lemma pairFilter_basis (I : Set ℕ) :
    (pairFilter I).HasBasis (fun _ : ℕ => True)
      (fun k => {q : ℕ × ℕ | q.1 ∈ I ∧ q.2 ∈ I ∧ k < q.1 ∧ q.1 < q.2}) := by
  apply hasBasis_iInf_principal
  intro a b
  refine ⟨max a b, ?_, ?_⟩
  · rintro q ⟨h1, h2, h3, h4⟩
    exact ⟨h1, h2, lt_of_le_of_lt (le_max_left _ _) h3, h4⟩
  · rintro q ⟨h1, h2, h3, h4⟩
    exact ⟨h1, h2, lt_of_le_of_lt (le_max_right _ _) h3, h4⟩

lemma pair_iff_tendsto {Y : Type} [TopologicalSpace Y] (s : ℕ → ℕ → Y) (x : Y) (I : Set ℕ) :
    (∀ U ∈ 𝓝 x, ∃ k : ℕ, ∀ n ∈ I, ∀ m ∈ I, k < n → n < m → s n m ∈ U) ↔
      Tendsto (fun q : ℕ × ℕ => s q.1 q.2) (pairFilter I) (𝓝 x) := by
  rw [(pairFilter_basis I).tendsto_left_iff]
  constructor
  · intro h U hU
    obtain ⟨k, hk⟩ := h U hU
    exact ⟨k, trivial, fun q ⟨h1, h2, h3, h4⟩ => hk _ h1 _ h2 h3 h4⟩
  · intro h U hU
    obtain ⟨k, -, hk⟩ := h U hU
    exact ⟨k, fun n hn m hm h3 h4 => @hk (n, m) ⟨hn, hm, h3, h4⟩⟩

lemma pair_iff [TopologicalSpace X] (s : ℕ → ℕ → CpSpace X) (x : CpSpace X) (I : Set ℕ) :
    (∀ U ∈ 𝓝 x, ∃ k : ℕ, ∀ n ∈ I, ∀ m ∈ I, k < n → n < m → s n m ∈ U) ↔
      ∀ p : X, ∀ ε > 0, ∃ k : ℕ, ∀ n ∈ I, ∀ m ∈ I, k < n → n < m →
        |(s n m).val p - x.val p| < ε := by
  rw [pair_iff_tendsto, cp_tendsto_iff]
  refine forall_congr' fun p => ?_
  rw [(pairFilter_basis I).tendsto_iff Metric.nhds_basis_ball]
  constructor
  · intro h ε hε
    obtain ⟨k, -, hk⟩ := h ε hε
    refine ⟨k, fun n hn m hm h3 h4 => ?_⟩
    have := hk (n, m) ⟨hn, hm, h3, h4⟩
    rwa [Metric.mem_ball, Real.dist_eq] at this
  · intro h ε hε
    obtain ⟨k, hk⟩ := h ε hε
    refine ⟨k, trivial, fun q ⟨h1, h2, h3, h4⟩ => ?_⟩
    rw [Metric.mem_ball, Real.dist_eq]
    exact hk _ h1 _ h2 h3 h4

/-- Lemma A: distinct points taken from a convergent sequence converge to its limit. -/
lemma tendsto_of_injective_mem_range {Y : Type} [TopologicalSpace Y] {s : ℕ → Y} {x : Y}
    (hs : Tendsto s atTop (𝓝 x)) {a : ℕ → Y} (ha : Injective a) (hr : ∀ j, a j ∈ range s) :
    Tendsto a atTop (𝓝 x) := by
  rw [← Nat.cofinite_eq_atTop]
  intro U hU
  obtain ⟨M, hM⟩ := mem_atTop_sets.1 (hs hU)
  rw [mem_map, mem_cofinite]
  refine (((finite_Iio M).image s).preimage ha.injOn).subset ?_
  intro j hj
  obtain ⟨m, hm⟩ := hr j
  refine ⟨m, ?_, hm⟩
  by_contra hmM
  exact hj (show a j ∈ U from hm ▸ hM m (not_lt.1 hmM))

/-- `H k m = x + ∑_{j ≤ k} |g j m - y j| + δ m`. -/
def H [TopologicalSpace X] (x : CpSpace X) (g : ℕ → ℕ → CpSpace X) (y : ℕ → CpSpace X)
    (δ : ℕ → ℝ) (k m : ℕ) : CpSpace X :=
  ⟨fun p => x.val p + (∑ j ∈ Finset.range (k + 1), |(g j m).val p - (y j).val p|) + δ m,
    (x.property.add
      (continuous_finsetSum _ fun j _ => ((g j m).property.sub (y j).property).abs)).add
      continuous_const⟩

lemma H_bound [TopologicalSpace X] (x : CpSpace X) (g : ℕ → ℕ → CpSpace X) (y : ℕ → CpSpace X)
    (δ : ℕ → ℝ) {a k : ℕ} (hak : a ≤ k) (m : ℕ) (p : X) :
    |(g a m).val p - (y a).val p| ≤ (H x g y δ k m).val p - x.val p - δ m := by
  have : (H x g y δ k m).val p - x.val p - δ m =
      ∑ j ∈ Finset.range (k + 1), |(g j m).val p - (y j).val p| := by
    simp only [H]; ring
  rw [this]
  exact Finset.single_le_sum (f := fun j => |(g j m).val p - (y j).val p|)
    (fun j _ => abs_nonneg _) (Finset.mem_range.2 (Nat.lt_succ_of_le hak))

lemma H_tendsto [TopologicalSpace X] (x : CpSpace X) (g : ℕ → ℕ → CpSpace X)
    (y : ℕ → CpSpace X) (δ : ℕ → ℝ) (hg : ∀ j, Tendsto (g j) atTop (𝓝 (y j)))
    (hδ : Tendsto δ atTop (𝓝 0)) (k : ℕ) : Tendsto (H x g y δ k) atTop (𝓝 x) := by
  rw [cp_tendsto_iff]
  intro p
  have hgp : ∀ j, Tendsto (fun m => (g j m).val p) atTop (𝓝 ((y j).val p)) :=
    fun j => (cp_tendsto_iff _ _).1 (hg j) p
  have : Tendsto
      (fun m => x.val p + (∑ j ∈ Finset.range (k + 1), |(g j m).val p - (y j).val p|) + δ m)
      atTop (𝓝 (x.val p + (∑ j ∈ Finset.range (k + 1), |(y j).val p - (y j).val p|) + 0)) :=
    (tendsto_const_nhds.add (tendsto_finsetSum _ fun j _ =>
      ((hgp j).sub tendsto_const_nhds).abs)).add hδ
  simpa [H] using this

/-- Ramsey implies `α₂` in `C_p(X)`. -/
theorem ramsey_imp_alpha2 [TopologicalSpace X] (hR : HasRamseyProperty (CpSpace X)) :
    IsAlpha2Space (CpSpace X) := by
  intro x s hs
  let f : ℕ → ℕ → CpSpace X := fun n j => ((hs n).2.natEmbedding _ j : CpSpace X)
  have hf_inj : ∀ n, Injective (f n) := fun n =>
    Subtype.val_injective.comp ((hs n).2.natEmbedding _).injective
  have hf_mem : ∀ n j, f n j ∈ range (s n) := fun n j => ((hs n).2.natEmbedding _ j).property
  have hf_tend : ∀ n, Tendsto (f n) atTop (𝓝 x) := fun n =>
    tendsto_of_injective_mem_range (hs n).1 (hf_inj n) (hf_mem n)
  obtain ⟨I, hI, hconv⟩ := hR x (H x f (fun _ => x) 0) (fun _ => x)
    (H_tendsto x f (fun _ => x) 0 hf_tend tendsto_const_nhds) tendsto_const_nhds
  rw [pair_iff] at hconv
  let e : ℕ → ℕ := Nat.nth (· ∈ I)
  have he_mono : StrictMono e := Nat.nth_strictMono hI
  have he_mem : ∀ b, e b ∈ I := fun b => Nat.nth_mem_of_infinite hI b
  have he_ge : ∀ b, b ≤ e b := fun b => he_mono.id_le b
  let t : ℕ → CpSpace X := fun q =>
    if (Nat.unpair q).1 ≤ (Nat.unpair q).2 then f (Nat.unpair q).1 (e ((Nat.unpair q).2 + 1))
    else x
  refine ⟨t, ?_, ?_⟩
  · rw [cp_tendsto_iff]
    intro p
    rw [Metric.tendsto_nhds, ← Nat.cofinite_eq_atTop]
    intro ε hε
    obtain ⟨k, hk⟩ := hconv p ε hε
    rw [eventually_cofinite]
    refine (((finite_Iic k).prod (finite_Iic k)).preimage
      Nat.pairEquiv.symm.injective.injOn).subset ?_
    intro q hq
    simp only [mem_ofPred_eq] at hq
    simp only [mem_preimage, Nat.pairEquiv_symm_apply, mem_prod, mem_Iic]
    by_cases hab : (Nat.unpair q).1 ≤ (Nat.unpair q).2
    · by_contra hbad
      apply hq
      have hbk : k < (Nat.unpair q).2 := by
        by_contra h'
        exact hbad ⟨hab.trans (not_lt.1 h'), not_lt.1 h'⟩
      simp only [t, hab, ↓reduceIte, Real.dist_eq]
      set a := (Nat.unpair q).1
      set b := (Nat.unpair q).2
      have h1 := H_bound x f (fun _ => x) 0 (hab.trans (he_ge b)) (e (b + 1)) p
      have h2 := hk (e b) (he_mem b) (e (b + 1)) (he_mem (b + 1))
        (lt_of_lt_of_le hbk (he_ge b)) (he_mono (Nat.lt_succ_self b))
      simp only [Pi.zero_apply, sub_zero] at h1
      exact lt_of_le_of_lt h1 (lt_of_le_of_lt (le_abs_self _) h2)
    · exfalso
      apply hq
      simp only [t, hab, ↓reduceIte, dist_self]
      exact hε
  · intro n
    let φ : ℕ → CpSpace X := fun b => f n (e (b + n + 1))
    have hφ : Injective φ := fun b1 b2 h => by
      have := he_mono.injective (hf_inj n h)
      omega
    refine (infinite_range_of_injective hφ).mono ?_
    rintro _ ⟨b, rfl⟩
    refine ⟨hf_mem n _, Nat.pair n (b + n), ?_⟩
    simp only [t, Nat.unpair_pair, φ]
    simp only [show n ≤ b + n by omega, ↓reduceIte]

/-- `α₂` implies Ramsey in `C_p(X)`. -/
theorem alpha2_imp_ramsey [TopologicalSpace X] (hA : IsAlpha2Space (CpSpace X)) :
    HasRamseyProperty (CpSpace X) := by
  intro x s y hs hy
  by_cases hX : Nonempty X
  swap
  · refine ⟨univ, infinite_univ, fun U hU => ⟨0, fun n _ m _ _ _ => ?_⟩⟩
    have : s n m = x := Subtype.ext (funext fun p => (hX ⟨p⟩).elim)
    rw [this]
    exact mem_of_mem_nhds hU
  obtain ⟨p0⟩ := hX
  let δ : ℕ → ℝ := fun m => 1 / ((m : ℝ) + 1)
  have hδpos : ∀ m, 0 < δ m := fun m => by positivity
  have hδ : Tendsto δ atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
  let h : ℕ → ℕ → CpSpace X := H x s y δ
  have hrow : ∀ k, Tendsto (h k) atTop (𝓝 x) := H_tendsto x s y δ hs hδ
  have hinf : ∀ k, (range (h k)).Infinite := by
    intro k hfin
    let v : ℕ → ℝ := fun m => (h k m).val p0 - x.val p0
    have hvpos : ∀ m, 0 < v m := by
      intro m
      have h1 := H_bound x s y δ (le_refl k) m p0
      have h2 := abs_nonneg ((s k m).val p0 - (y k).val p0)
      have h3 := hδpos m
      simp only [v, h]
      linarith
    have hvfin : (range v).Finite := by
      have : range v = (fun g : CpSpace X => g.val p0 - x.val p0) '' range (h k) := by
        rw [← range_comp]; rfl
      rw [this]; exact hfin.image _
    obtain ⟨μ, ⟨m0, rfl⟩, hμ⟩ := exists_min_image (range v) id hvfin ⟨_, mem_range_self 0⟩
    have hvt : Tendsto v atTop (𝓝 0) := by
      have := ((cp_tendsto_iff _ _).1 (hrow k) p0).sub_const (x.val p0)
      simpa [v] using this
    obtain ⟨N, hN⟩ := (Metric.tendsto_atTop.1 hvt) (v m0) (hvpos m0)
    have := hN N le_rfl
    rw [Real.dist_eq, sub_zero, abs_of_pos (hvpos N)] at this
    exact absurd (hμ _ (mem_range_self N)) (not_le.2 this)
  obtain ⟨t, ht, hint⟩ := hA x h fun k => ⟨hrow k, hinf k⟩
  have step : ∀ k M J : ℕ, ∃ m' : ℕ, M < m' ∧ ∃ j' : ℕ, J < j' ∧ h k m' = t j' := by
    intro k M J
    have hA' : ((h k '' Iic M) ∪ (t '' Iic J)).Finite :=
      ((finite_Iic M).image _).union ((finite_Iic J).image _)
    obtain ⟨v, ⟨⟨m', rfl⟩, ⟨j', hj'⟩⟩, hvA⟩ := ((hint k).sdiff hA').nonempty
    refine ⟨m', ?_, j', ?_, hj'.symm⟩
    · by_contra hc
      exact hvA (Or.inl ⟨m', not_lt.1 hc, rfl⟩)
    · by_contra hc
      exact hvA (Or.inr ⟨j', not_lt.1 hc, hj'⟩)
  choose mF hmF jF hjF hEq using step
  let P : ℕ → ℕ × ℕ := fun n =>
    Nat.rec (0, 0) (fun _ q => (mF q.1 q.1 q.2, jF q.1 q.1 q.2)) n
  let m : ℕ → ℕ := fun n => (P n).1
  let j : ℕ → ℕ := fun n => (P n).2
  have hm_succ : ∀ n, m (n + 1) = mF (m n) (m n) (j n) := fun n => rfl
  have hj_succ : ∀ n, j (n + 1) = jF (m n) (m n) (j n) := fun n => rfl
  have hm : StrictMono m := strictMono_nat_of_lt_succ fun n => by
    rw [hm_succ]; exact hmF _ _ _
  have hj : StrictMono j := strictMono_nat_of_lt_succ fun n => by
    rw [hj_succ]; exact hjF _ _ _
  have hkey : ∀ n, h (m n) (m (n + 1)) = t (j (n + 1)) := fun n => by
    rw [hm_succ, hj_succ]; exact hEq _ _ _
  refine ⟨range m, infinite_range_of_injective hm.injective, ?_⟩
  rw [pair_iff]
  intro p ε hε
  have htj : Tendsto (fun n => (t (j n)).val p) atTop (𝓝 (x.val p)) :=
    (cp_tendsto_iff _ _).1 (ht.comp hj.tendsto_atTop) p
  have hyp : Tendsto (fun n => (y n).val p) atTop (𝓝 (x.val p)) := (cp_tendsto_iff _ _).1 hy p
  obtain ⟨N, hN⟩ := Metric.tendsto_atTop.1 htj (ε / 2) (by positivity)
  obtain ⟨K, hK⟩ := Metric.tendsto_atTop.1 hyp (ε / 2) (by positivity)
  refine ⟨max K (m N), ?_⟩
  rintro a ⟨i, rfl⟩ b ⟨i', rfl⟩ hka hab
  have hii' : i < i' := hm.lt_iff_lt.1 hab
  obtain ⟨n, rfl⟩ : ∃ n, i' = n + 1 := ⟨i' - 1, by omega⟩
  have hin : i ≤ n := by omega
  have hNi : N < i := hm.lt_iff_lt.1 (lt_of_le_of_lt (le_max_right _ _) hka)
  have h1 := H_bound x s y δ (hm.monotone hin) (m (n + 1)) p
  have h2 := hN (n + 1) (by omega)
  have h3 := hK (m i) (le_trans (le_max_left _ _) hka.le)
  rw [Real.dist_eq] at h2 h3
  have hkey' : (h (m n) (m (n + 1))).val p = (t (j (n + 1))).val p := by rw [hkey n]
  have h4 := hδpos (m (n + 1))
  have h5 : (h (m n) (m (n + 1))).val p - x.val p < ε / 2 := by
    rw [hkey']; exact lt_of_le_of_lt (le_abs_self _) h2
  calc |(s (m i) (m (n + 1))).val p - x.val p|
      = |((s (m i) (m (n + 1))).val p - (y (m i)).val p) +
          ((y (m i)).val p - x.val p)| := by ring_nf
    _ ≤ |(s (m i) (m (n + 1))).val p - (y (m i)).val p| +
          |(y (m i)).val p - x.val p| := abs_add_le _ _
    _ < ε / 2 + ε / 2 := by
        apply add_lt_add_of_le_of_lt _ h3
        simp only [h] at h5
        linarith
    _ = ε := by ring

/-- Verified resolution of TBE-OP-3191. -/
public theorem proved : ShakhmatovCpRamseyEquivAlpha2 :=
  fun _ _ _ => ⟨ramsey_imp_alpha2, alpha2_imp_ramsey⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3191
