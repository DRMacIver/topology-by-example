/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.ReflexiveRepresentability.Shuffle
public import TopologyByExample.OpenProblems.Opit2Ch38To55

/-!
# A criterion for groups that are not reflexively representable

We transfer the shuffle property of `TopologyByExample.ReflexiveRepresentability.Shuffle` to the
notion `IsReflexivelyRep` of reflexive representability used in the open-problem modules (a
topological embedding into the surjective linear isometries of a reflexive real Banach space,
with the strong operator topology), and derive a criterion for subgroups of spaces `C(K, ℝ)`.

Let `G` embed, additively and topologically, into `C(K, ℝ)` for a compact space `K`. Suppose that
there are functions `fₙ : K → [0, 1]`, increasing in `n`, such that for `m < l` some point has
`fₘ = 0` and `fₗ = 1`, and that the image of `G` contains every `k⁻¹ • fₙ`. With
`sₙ = k⁻¹ • fₙ`, the alternating sums `-s n₁ + s n₂ - s n₃ + ⋯` (`k` pairs, `n₁ < n₂ < ⋯`) have
norm at most `1 / k`, while the block sums `-(s m₁ + ⋯ + s mₖ) + s mₖ₊₁ + ⋯ + s m₂ₖ` have norm
at least `1`. The shuffle property then shows that `G` is not reflexively representable. This is
the argument of Ferri and Galindo for `c₀`, which we apply to `c₀` and to `C([0, 1])`.

## Main results

* `exists_mem_nhds_shuffle_of_isReflexivelyRep`: the shuffle property of reflexively representable
  groups.
* `not_isReflexivelyRep_of_continuousMap`: the criterion.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology Function NormedSpace Set
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.ReflexiveRepresentability

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- A surjective linear isometry, as a continuous linear map. -/
noncomputable def LinIsoOp.toCLM (T : LinIsoOp V) : V →L[ℝ] V :=
  LinearMap.mkContinuous
    { toFun := T.val
      map_add' := T.property.1
      map_smul' := T.property.2.1 } 1 fun x => by simp [T.property.2.2.2 x]

@[simp] theorem LinIsoOp.toCLM_apply (T : LinIsoOp V) (x : V) : LinIsoOp.toCLM T x = T.val x :=
  rfl

/-- A reflexively representable group has the shuffle property: for countably many pairs of
commuting sequences `a i`, `b i` and a neighbourhood `U` of `1`, there is a neighbourhood `N` of
`1` such that, if all alternating products `b n₁ * a n₂ * ⋯` (`k` pairs, increasing indices) lie
in `N`, then some block product `b m₁ * ⋯ * b mₖ * a mₖ₊₁ * ⋯ * a m₂ₖ` (increasing indices) lies
in `U`. -/
theorem exists_mem_nhds_shuffle_of_isReflexivelyRep {G : Type} [Group G] [TopologicalSpace G]
    (hG : IsReflexivelyRep G) {κ : Type*} [Countable κ] (a b : κ → ℕ → G)
    (hab : ∀ i n m, Commute (a i n) (b i m)) {U : Set G} (hU : U ∈ 𝓝 1) :
    ∃ N ∈ 𝓝 (1 : G), ∀ i k, (∀ ns : List ℕ, ns.length = 2 * k → ns.Pairwise (· < ·) →
      wordProd (altWord (b i) (a i) k) ns ∈ N) →
      ∃ ns : List ℕ, ns.length = 2 * k ∧ ns.Pairwise (· < ·) ∧
        wordProd (blockWord (b i) (a i) k) ns ∈ U := by
  obtain ⟨V, _, _, h, ⟨_, hrefl⟩, ⟨hcont, hone, hmul⟩, hemb⟩ := hG
  have hV : Surjective (inclusionInDoubleDual ℝ V) := fun Φ => by
    obtain ⟨v, hv⟩ := hrefl Φ
    exact ⟨v, ContinuousLinearMap.ext fun φ => (hv φ).symm⟩
  let ρ : G →* (V →L[ℝ] V) :=
    { toFun := fun g => LinIsoOp.toCLM (h g)
      map_one' := ContinuousLinearMap.ext fun x => by simp [hone]
      map_mul' := fun g₁ g₂ => ContinuousLinearMap.ext fun x => by simp [hmul] }
  have hρ : ∀ g x, ρ g x = (h g).val x := fun _ _ => rfl
  have hiso : ∀ g x, ‖ρ g x‖ = ‖x‖ := fun g x => (h g).property.2.2.2 x
  have hcont' : ∀ x, Continuous fun g => ρ g x := fun x =>
    (continuous_apply x).comp (continuous_subtypeVal.comp hcont)
  have hemb' : ∀ U ∈ 𝓝 (1 : G), ∃ F : Finset V, ∃ η > 0,
      ∀ g, (∀ v ∈ F, ‖ρ g v - v‖ < η) → g ∈ U := by
    intro U hU
    have hemb2 : IsEmbedding fun g => (h g).val := IsEmbedding.subtypeVal.comp hemb
    rw [hemb2.isInducing.nhds_eq_comap, mem_comap] at hU
    obtain ⟨W', hW', hW'U⟩ := hU
    rw [nhds_pi, Filter.mem_pi] at hW'
    obtain ⟨I, hI, t, ht, hIt⟩ := hW'
    have hball : ∀ᶠ η in 𝓝[>] (0 : ℝ), ∀ v ∈ I, Metric.ball v η ⊆ t v := by
      refine (hI.eventually_all).2 fun v _ => ?_
      have htv : t v ∈ 𝓝 v := by simpa [hone] using ht v
      obtain ⟨r, hr, hrt⟩ := Metric.mem_nhds_iff.1 htv
      filter_upwards [Ioo_mem_nhdsGT hr] with η hη
      exact (Metric.ball_subset_ball hη.2.le).trans hrt
    obtain ⟨η, hηI, hη⟩ := (hball.and self_mem_nhdsWithin).exists
    refine ⟨hI.toFinset, η, hη, fun g hg => hW'U (hIt fun v hv => hηI v hv ?_)⟩
    rw [Metric.mem_ball, dist_eq_norm]
    exact hg v (hI.mem_toFinset.2 hv)
  exact ReflexiveRepresentability.exists_mem_nhds_shuffle hV ρ hiso hcont' hemb' a b hab hU

theorem wordProd_append {M : Type*} [Monoid M] (w₁ w₂ : List (ℕ → M)) (ns : List ℕ) :
    wordProd (w₁ ++ w₂) ns = wordProd w₁ ns * wordProd w₂ (ns.drop w₁.length) := by
  induction w₁ generalizing ns with
  | nil => simp
  | cons s w ih =>
    cases ns with
    | nil => simp [wordProd]
    | cons n ns => simp [ih, mul_assoc]

/-- **Criterion for non-representability.** Let `G` embed topologically and additively into
`C(K, ℝ)`, `K` compact. Suppose that `fₙ : K → [0, 1]` is increasing in `n`, that for `m < l`
some point has `fₘ = 0` and `fₗ = 1`, and that every `k⁻¹ • fₙ` lies in the image of `G`. Then
`G` is not reflexively representable. -/
theorem not_isReflexivelyRep_of_continuousMap {G : Type} [Group G] [TopologicalSpace G]
    {K : Type*} [TopologicalSpace K] [CompactSpace K] (ι : G → C(K, ℝ)) (hι : IsEmbedding ι)
    (hmul : ∀ x y, ι (x * y) = ι x + ι y) (f : ℕ → C(K, ℝ)) (h0 : ∀ n x, 0 ≤ f n x)
    (h1 : ∀ n x, f n x ≤ 1) (hmono : ∀ x, Monotone fun n => f n x)
    (hsep : ∀ m l, m < l → ∃ x, f m x = 0 ∧ f l x = 1)
    (hsurj : ∀ (k : ℕ) n, ∃ γ, ι γ = (k : ℝ)⁻¹ • f n) : ¬ IsReflexivelyRep G := by
  intro hG
  have hι1 : ι 1 = 0 := by
    have := hmul 1 1
    rw [mul_one] at this
    simpa using this
  have hιinv : ∀ x, ι x⁻¹ = -ι x := fun x => by
    have := hmul x⁻¹ x
    rw [inv_mul_cancel, hι1] at this
    exact (neg_eq_of_add_eq_zero_left this.symm).symm
  have hcomm : ∀ x y : G, Commute x y := fun x y =>
    hι.injective (by rw [hmul, hmul, add_comm])
  choose γ hγ using hsurj
  let a : ℕ → ℕ → G := γ
  let b : ℕ → ℕ → G := fun k n => (γ k n)⁻¹
  -- the neighbourhood `U` of norm less than `1`
  set U := ι ⁻¹' Metric.ball 0 1 with hUdef
  have hU : U ∈ 𝓝 (1 : G) := hι.continuous.continuousAt.preimage_mem_nhds (by
    rw [hι1]; exact Metric.ball_mem_nhds _ one_pos)
  obtain ⟨N, hN, hshuffle⟩ :=
    exists_mem_nhds_shuffle_of_isReflexivelyRep hG a b (fun _ _ _ => hcomm _ _) hU
  rw [hι.isInducing.nhds_eq_comap, mem_comap, hι1] at hN
  obtain ⟨W, hW, hWN⟩ := hN
  obtain ⟨r, hr, hrW⟩ := Metric.mem_nhds_iff.1 hW
  obtain ⟨k₀, hk₀⟩ := exists_nat_one_div_lt hr
  set k := k₀ + 1 with hk
  set c : ℝ := (k : ℝ)⁻¹ with hc
  have hkpos : (0 : ℝ) < k := by positivity
  have hcpos : 0 < c := inv_pos.2 hkpos
  have hcr : c < r := by
    calc c = 1 / ((k₀ : ℝ) + 1) := by simp [hc, hk]
      _ < r := hk₀
  have hia : ∀ n x, ι (a k n) x = c * f n x := fun n x => by simp [a, hγ, hc]
  have hib : ∀ n x, ι (b k n) x = -(c * f n x) := fun n x => by simp [b, hιinv, hγ, hc]
  -- alternating products are small
  have halt_bound : ∀ (x : K) (j : ℕ) (ns : List ℕ) (M : ℕ), ns.length = 2 * j →
      ns.Pairwise (· < ·) → (∀ n ∈ ns, M ≤ n) →
      0 ≤ ι (wordProd (altWord (b k) (a k) j) ns) x ∧
        ι (wordProd (altWord (b k) (a k) j) ns) x ≤ c * (1 - f M x) := by
    intro x j
    induction j with
    | zero =>
      intro ns M _ _ _
      simp only [altWord, wordProd_nil, hι1, ContinuousMap.zero_apply, le_refl, true_and]
      exact mul_nonneg hcpos.le (by linarith [h1 M x])
    | succ j ih =>
      intro ns M hlen hpw hM
      match ns, hlen with
      | n₁ :: n₂ :: rest, hlen =>
        simp only [List.length_cons] at hlen
        have hrest : rest.length = 2 * j := by omega
        simp only [List.pairwise_cons, List.mem_cons, forall_eq_or_imp] at hpw
        obtain ⟨⟨h12, _⟩, h2r, hpwr⟩ := hpw
        obtain ⟨ih0, ih1⟩ := ih rest n₂ hrest hpwr fun n hn => (h2r n hn).le
        have m1 := hmono x (hM n₁ (by simp))
        have m2 := hmono x h12.le
        simp only at m1 m2
        simp only [altWord, wordProd_cons_cons, hmul, ContinuousMap.add_apply, hia, hib]
        constructor <;> nlinarith
  have halt : ∀ ns : List ℕ, ns.length = 2 * k → ns.Pairwise (· < ·) →
      wordProd (altWord (b k) (a k) k) ns ∈ N := by
    intro ns hlen hpw
    refine hWN (hrW ?_)
    rw [mem_ball_zero_iff]
    refine lt_of_le_of_lt ((ContinuousMap.norm_le _ hcpos.le).2 fun x => ?_) hcr
    obtain ⟨e0, e1⟩ := halt_bound x k ns 0 hlen hpw fun n _ => Nat.zero_le n
    rw [Real.norm_eq_abs, abs_le]
    constructor <;> nlinarith [h0 0 x]
  -- but no block product is in `U`
  obtain ⟨ns, hlen, hpw, hmem⟩ := hshuffle k k halt
  have hlenb : (List.replicate k (b k)).length = k := List.length_replicate
  have hrep : ∀ (s : ℕ → G) (g : ℕ → ℝ) (x : K), (∀ n, ι (s n) x = g n) →
      ∀ (j : ℕ) (ms : List ℕ), ι (wordProd (List.replicate j s) ms) x =
        ((ms.take j).map g).sum := by
    intro s g x hs j
    induction j with
    | zero => intro ms; simp [hι1]
    | succ j ih =>
      intro ms
      cases ms with
      | nil => simp [wordProd, hι1]
      | cons n ms => simp [List.replicate_succ, hmul, hs, ih]
  set ms := ns.take k with hms
  set ls := ns.drop k with hls
  have hns : ns = ms ++ ls := (List.take_append_drop k ns).symm
  have hmslen : ms.length = k := by simp [hms, hlen]; omega
  have hlslen : ls.length = k := by simp [hls, hlen]; omega
  have hpw' := hpw
  rw [hns, List.pairwise_append] at hpw'
  obtain ⟨-, -, hcross⟩ := hpw'
  have hmsne : ms.toFinset.Nonempty := by
    rw [List.toFinset_nonempty_iff, ← List.length_pos_iff_ne_nil, hmslen]; omega
  have hlsne : ls.toFinset.Nonempty := by
    rw [List.toFinset_nonempty_iff, ← List.length_pos_iff_ne_nil, hlslen]; omega
  set mM := ms.toFinset.max' hmsne
  set lm := ls.toFinset.min' hlsne
  have hmM : mM ∈ ms := List.mem_toFinset.1 (Finset.max'_mem _ _)
  have hlm : lm ∈ ls := List.mem_toFinset.1 (Finset.min'_mem _ _)
  obtain ⟨x, hx0, hx1⟩ := hsep mM lm (hcross mM hmM lm hlm)
  have hms0 : ∀ n ∈ ms, f n x = 0 := fun n hn => by
    have := hmono x (Finset.le_max' _ n (List.mem_toFinset.2 hn))
    simp only at this
    linarith [h0 n x]
  have hls1 : ∀ n ∈ ls, f n x = 1 := fun n hn => by
    have := hmono x (Finset.min'_le _ n (List.mem_toFinset.2 hn))
    simp only at this
    linarith [h1 n x]
  have hval : ι (wordProd (blockWord (b k) (a k) k) ns) x = 1 := by
    rw [blockWord, wordProd_append, hmul, ContinuousMap.add_apply, hlenb,
      hrep (b k) (fun n => -(c * f n x)) x (hib · x) k ns,
      hrep (a k) (fun n => c * f n x) x (hia · x) k (ns.drop k), ← hms, ← hls,
      List.take_of_length_le hlslen.le]
    have hs1 : (ms.map fun n => -(c * f n x)).sum = 0 := by
      rw [List.map_congr_left (g := fun _ => (0 : ℝ)) fun n hn => by simp [hms0 n hn]]
      simp
    have hs2 : (ls.map fun n => c * f n x).sum = k * c := by
      rw [List.map_congr_left (g := fun _ => c) fun n hn => by simp [hls1 n hn]]
      simp [hlslen]
    rw [hs1, hs2, hc]
    field_simp
    simp
  have := ContinuousMap.norm_coe_le_norm (ι (wordProd (blockWord (b k) (a k) k) ns)) x
  rw [hval] at this
  have h' : ‖ι (wordProd (blockWord (b k) (a k) k) ns)‖ < 1 := by
    simpa [hUdef] using hmem
  norm_num at this
  linarith

end TopologyByExample.ReflexiveRepresentability
