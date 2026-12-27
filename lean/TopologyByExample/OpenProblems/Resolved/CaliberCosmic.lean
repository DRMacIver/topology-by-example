/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2
import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Data.Set.FiniteExhaustion
import TopologyByExample.OpenProblems.Resolved.CountableRecursion
import TopologyByExample.OpenProblems.Resolved.CpLindelofSigma

/-!
# Lindelöf `Σ`-spaces `C_p(X)` with caliber `ω₁`

If `X` is a Tychonoff space and `C_p(X)` is a Lindelöf `Σ`-space with caliber `ω₁`, then `X` is
cosmic, that is, it has a countable network.

Let `N` be the countable family of subsets of `C_p(X)` given by the definition of a Lindelöf
`Σ`-space. For each point `x` every function lies in a member of the family whose functions are
bounded at `x`. If the bounds at the points of a sequence eventually agree with those at a fixed
point, then all functions have limits along any ultrafilter on the sequence, and each countable set
of these limits is given by a point of `X`.

First we show that countably many functions separate the points of `X`. Otherwise there are pairs
`(x a, x' a)`, `a < ω₁`, such that `x a` and `x' a` are not separated by a countable set of
functions which approximates on the earlier points the members of each set in `N`. By the caliber
some `f` separates uncountably many of the pairs, and we may take a uniform distance of the values
and bounds as above. Let `p` and `p'` be the limits of the evaluations along an ultrafilter. For
each `a` the compact set of `f` contains a function `h a` which equals `f` on the points with
indices below `a` and with the same limits `p (h a) = p' (h a)`. So one of `p (h a)` and `p' (h
a)` stays away from the limit of `f` for uncountably many `a`. A choice of a sequence of such
functions and points and a double limit give a contradiction.

Finally, the sets on which finitely many of the bounds are fixed and finitely many of the
separating functions are near given rational numbers form a countable network.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Resolved.CaliberCosmic

variable {X : Type} [TopologicalSpace X]

private theorem isInducing_val : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩

private theorem continuous_eval (x : X) : Continuous fun g : CpSpace X ↦ g.val x :=
  (continuous_apply x).comp isInducing_val.continuous

/-- If all continuous real functions have finite limits along a filter of points, then each
countable set of these limits is given by a point of the space. -/
private theorem exists_represent {B : Type} {U : Filter B} [NeBot U] (z : B → X) (p : CpSpace X → ℝ)
    (hp : ∀ g : CpSpace X, Tendsto (fun β ↦ g.val (z β)) U (𝓝 (p g))) {A : Set (CpSpace X)}
    (hA : A.Countable) : ∃ x, ∀ g ∈ A, g.val x = p g := by
  by_contra! h
  obtain ⟨β⟩ : Nonempty B := U.nonempty_of_neBot
  obtain ⟨g, rfl⟩ := hA.exists_eq_range (let ⟨g, hg, _⟩ := h (z β); ⟨g, hg⟩)
  let t (n : ℕ) (x : X) : ℝ := (1 / 2) ^ n * min 1 |(g n).val x - p (g n)|
  have ht0 (n x) : 0 ≤ t n x := by positivity
  have ht (n x) : t n x ≤ (1 / 2) ^ n :=
    mul_le_of_le_one_right (by positivity) (min_le_left _ _)
  have htn (n x) : ‖t n x‖ ≤ (1 / 2) ^ n := by
    rw [Real.norm_of_nonneg (ht0 n x)]
    exact ht n x
  let k (x : X) : ℝ := ∑' n, t n x
  have hk : Continuous k := continuous_tsum (fun n ↦ continuous_const.mul
    (continuous_const.min ((g n).property.sub continuous_const).abs)) summable_geometric_two htn
  have hk0 (x : X) : 0 < k x := by
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := h x
    refine (Summable.of_nonneg_of_le (ht0 · x) (ht · x) summable_geometric_two).tsum_pos (ht0 · x) n
      ?_
    exact mul_pos (by positivity) (lt_min one_pos (abs_pos.mpr (sub_ne_zero.mpr hn)))
  have hlim : Tendsto (fun β ↦ k (z β)) U (𝓝 0) := by
    have h := tendsto_tsum_of_dominated_convergence (𝓕 := U) (f := fun β n ↦ t n (z β))
      (g := fun _ ↦ 0) summable_geometric_two (fun n ↦ ?_) (.of_forall fun β n ↦ htn n (z β))
    · simpa using h
    have h := ((tendsto_const_nhds (x := (1 : ℝ))).min
      ((hp (g n)).sub_const (p (g n))).abs).const_mul ((1 / 2 : ℝ) ^ n)
    simpa [t] using h
  have hone := (hp ⟨fun x ↦ (k x)⁻¹, hk.inv₀ fun x ↦ (hk0 x).ne'⟩).mul hlim
  have h1 : (fun β ↦ (k (z β))⁻¹ * k (z β)) = fun _ ↦ 1 :=
    funext fun β ↦ inv_mul_cancel₀ (hk0 _).ne'
  rw [mul_zero] at hone
  exact one_ne_zero (tendsto_nhds_unique (h1 ▸ tendsto_const_nhds) hone)

/-- Bounded evaluations have limits along an ultrafilter. -/
private theorem exists_limit {B : Type} (U : Ultrafilter B) (a : B → ℝ) {m : ℝ}
    (h : ∀ᶠ β in U, |a β| ≤ m) : ∃ c, Tendsto a U (𝓝 c) := by
  obtain ⟨c, -, hc⟩ := (isCompact_Icc (a := -m) (b := m)).ultrafilter_le_nhds (U.map a)
    (le_principal_iff.mpr (h.mono fun _ ↦ abs_le.mp))
  exact ⟨c, hc⟩

/-- The main step. Points `z β` with bounded evaluations converge to `p` along an ultrafilter. If
the functions `h a` in a compact set agree with `f` at more and more of these points, then the
limits of `h a` cannot stay away from the limit of `f`. -/
private theorem contradiction {ι B : Type} [LinearOrder ι] (U : Ultrafilter B) (z : B → X)
    (Q : ℕ → B → Prop) (hQ : ∀ n, ∀ᶠ β in U, Q n β)
    (hb : ∀ g : CpSpace X, ∃ (n : ℕ) (m : ℝ), ∀ k, n ≤ k → ∀ β, Q k β → |g.val (z β)| ≤ m)
    (f : CpSpace X) (h : ι → CpSpace X) {C : Set (CpSpace X)} (hC : IsCompact C)
    (hCh : ∀ a, h a ∈ C) (b : B → ι) (hh : ∀ a β, b β < a → (h a).val (z β) = f.val (z β))
    (p : CpSpace X → ℝ) (hp : ∀ g : CpSpace X, Tendsto (fun β ↦ g.val (z β)) U (𝓝 (p g)))
    {r : ℝ} (hr : 0 < r) (hA : ∀ c, ∃ a, c < a ∧ 4 * r ≤ |p (h a) - p f|) : False := by
  classical
  have hclose (g : CpSpace X) : ∀ᶠ β in U, |g.val (z β) - p g| < r :=
    (hp g).eventually (Metric.ball_mem_nhds _ hr)
  obtain ⟨s, hs, hsr⟩ := exists_seq_of_forall_finset_exists (α := ℕ × ι × B)
    (fun q ↦ Q q.1 q.2.2 ∧ 4 * r ≤ |p (h q.2.1) - p f| ∧ |f.val (z q.2.2) - p f| < r)
    (fun q q' ↦ q.1 < q'.1 ∧ b q.2.2 < q'.2.1 ∧
      |(h q.2.1).val (z q'.2.2) - p (h q.2.1)| < r) fun t _ ↦ by
    obtain ⟨β₀⟩ : Nonempty B := (U : Filter B).nonempty_of_neBot
    have : Nonempty ι := ⟨b β₀⟩
    obtain ⟨c, hc⟩ := (t.image fun q ↦ b q.2.2).exists_le
    obtain ⟨a, hca, ha⟩ := hA c
    obtain ⟨β, hβ, hβf, hβt⟩ := ((hQ (t.sup Prod.fst + 1)).and ((hclose f).and
      ((Finset.eventually_all t).mpr fun q _ ↦ hclose (h q.2.1)))).exists
    exact ⟨(t.sup Prod.fst + 1, a, β), ⟨hβ, ha, hβf⟩, fun q hq ↦
      ⟨Nat.lt_succ_of_le (Finset.le_sup (f := Prod.fst) hq),
        (hc _ (Finset.mem_image_of_mem _ hq)).trans_lt hca, hβt q hq⟩⟩
  have hmono : StrictMono fun n ↦ (s n).1 := fun m n hmn ↦ (hsr m n hmn).1
  let V : Ultrafilter ℕ := Ultrafilter.of atTop
  have hV : (V : Filter ℕ) ≤ atTop := Ultrafilter.of_le _
  let y (j : ℕ) : X := z (s j).2.2
  let H (j : ℕ) : CpSpace X := h (s j).2.1
  have hlim (g : CpSpace X) : ∃ c, Tendsto (fun j ↦ g.val (y j)) V (𝓝 c) := by
    obtain ⟨n, m, hm⟩ := hb g
    exact exists_limit V _ (((eventually_ge_atTop n).filter_mono hV).mono fun j hj ↦
      hm _ (hj.trans (hmono.id_le j)) _ (hs j).1)
  choose q hq using hlim
  obtain ⟨l, -, hl⟩ := hC.ultrafilter_le_nhds (V.map H)
    (le_principal_iff.mpr (Ultrafilter.mem_map.mpr (univ_mem' fun j ↦ hCh _)))
  have hl' (x : X) : Tendsto (fun j ↦ (H j).val x) V (𝓝 (l.val x)) :=
    ((continuous_eval x).tendsto l).comp hl
  have hly (j : ℕ) : l.val (y j) = f.val (y j) := by
    refine tendsto_nhds_unique (hl' (y j)) (tendsto_const_nhds.congr' ?_)
    filter_upwards [hV (eventually_gt_atTop j)] with i hi
    exact (hh _ _ (hsr j i hi).2.1).symm
  have hql : q l = q f := tendsto_nhds_unique (hq l) (by simpa only [hly] using hq f)
  have hqf : |q f - p f| ≤ r :=
    le_of_tendsto ((hq f).sub_const _).abs (.of_forall fun j ↦ (hs j).2.2.le)
  have hqH (i : ℕ) : |q (H i) - p (H i)| ≤ r := by
    refine le_of_tendsto ((hq (H i)).sub_const _).abs ?_
    filter_upwards [hV (eventually_gt_atTop i)] with j hj
    exact (hsr i j hj).2.2.le
  obtain ⟨x, hx⟩ := exists_represent y q hq (((countable_range H).insert f).insert l)
  have hxl : l.val x = q f := (hx l (mem_insert _ _)).trans hql
  have hfar : 3 * r ≤ |l.val x - p f| := by
    refine ge_of_tendsto ((hl' x).sub_const _).abs (.of_forall fun i ↦ ?_)
    rw [hx (H i) (mem_insert_of_mem _ (mem_insert_of_mem _ (mem_range_self i)))]
    have h1 := abs_sub_le (p (H i)) (q (H i)) (p f)
    rw [abs_sub_comm (p (H i)) (q (H i))] at h1
    linarith [(hs i).2.1, hqH i]
  rw [hxl] at hfar
  linarith

/-- An uncountable family of functions into a countable set has a member of which every finite
part agrees with uncountably many members. -/
private theorem exists_accumulation {I J D : Type} [Countable J] [Countable D] (t : I → J → D)
    {S : Set I} (hS : ¬ S.Countable) :
    ∃ a ∈ S, ∀ τ : Finset J, ¬ {b ∈ S | ∀ σ ∈ τ, t b σ = t a σ}.Countable := by
  classical
  by_contra! h
  choose! τ hτ using h
  let P : Set (Finset (J × D)) := {p | {b ∈ S | ∀ q ∈ p, t b q.1 = q.2}.Countable}
  have hsub : S ⊆ ⋃ p ∈ P, {b ∈ S | ∀ q ∈ p, t b q.1 = q.2} := by
    intro a ha
    refine mem_iUnion₂.mpr ⟨(τ a).image fun σ ↦ (σ, t a σ), ?_, ha, fun q hq ↦ ?_⟩
    · refine (hτ a ha).mono fun b hb ↦ ?_
      exact ⟨hb.1, fun σ hσ ↦ hb.2 _ (Finset.mem_image_of_mem _ hσ)⟩
    · obtain ⟨σ, -, rfl⟩ := Finset.mem_image.mp hq
      rfl
  exact hS (((to_countable P).biUnion fun p hp ↦ hp).mono hsub)

/-- The least natural bound of the values at a point of the functions in a set, if there is one. -/
private noncomputable def bound (N : Set (CpSpace X)) (x : X) : Option ℕ := by
  classical
  exact if h : ∃ m : ℕ, ∀ k ∈ N, |k.val x| ≤ m then some (Nat.find h) else none

private theorem bound_spec {N : Set (CpSpace X)} {x : X} {m : ℕ} (h : bound N x = some m) :
    ∀ k ∈ N, |k.val x| ≤ m := by
  classical
  unfold bound at h
  split_ifs at h with h'
  exact Option.some.inj h ▸ Nat.find_spec h'

private theorem exists_bound {N : Set (CpSpace X)} {x : X}
    (h : ∃ m : ℕ, ∀ k ∈ N, |k.val x| ≤ m) : ∃ m, bound N x = some m := by
  classical
  unfold bound
  exact ⟨_, dite_eq_left_of_eq_true (eq_true h)⟩

/-- The property of a countable family in a Lindelöf `Σ`-space of functions. -/
private def IsFamily (N : Finset ℕ → Set (CpSpace X)) : Prop :=
  ∀ z, ∃ (C : Set (CpSpace X)) (u : ℕ → Finset ℕ), IsCompact C ∧
    Antitone (fun n ↦ N (u n)) ∧ (∀ n, z ∈ N (u n)) ∧
    ∀ (V : Ultrafilter ℕ) (g : ℕ → CpSpace X), (∀ n, ∀ᶠ j in V, g j ∈ N (u n)) →
      ∃ l ∈ C, Tendsto g V (𝓝 l)

/-- Each function lies in a member of the family which is bounded at a given point. -/
private theorem IsFamily.exists_bounded {N : Finset ℕ → Set (CpSpace X)} (hN : IsFamily N) (x : X)
    (g : CpSpace X) : ∃ σ m, g ∈ N σ ∧ bound (N σ) x = some m := by
  obtain ⟨C, u, -, hanti, hu, hlim⟩ := hN g
  suffices h : ∃ n, ∃ m : ℕ, ∀ k ∈ N (u n), |k.val x| ≤ m by
    obtain ⟨n, h⟩ := h
    obtain ⟨m, hm⟩ := exists_bound h
    exact ⟨u n, m, hu n, hm⟩
  by_contra! h
  choose k hk hkn using fun n ↦ h n n
  let V : Ultrafilter ℕ := Ultrafilter.of atTop
  have hV : (V : Filter ℕ) ≤ atTop := Ultrafilter.of_le _
  obtain ⟨l, -, hl⟩ := hlim V k fun n ↦
    ((eventually_ge_atTop n).filter_mono hV).mono fun j hj ↦ hanti hj (hk j)
  have h1 : Tendsto (fun j ↦ |(k j).val x|) V (𝓝 |l.val x|) :=
    (((continuous_eval x).tendsto l).comp hl).abs
  refine not_tendsto_nhds_of_tendsto_atTop ?_ _ h1
  exact tendsto_atTop_mono (fun n ↦ (hkn n).le) (tendsto_natCast_atTop_atTop.mono_left hV)

/-- Points at which the bounds eventually agree with those at a given point have bounded
evaluations. -/
private theorem IsFamily.exists_uniform {N : Finset ℕ → Set (CpSpace X)} (hN : IsFamily N) (x : X)
    (g : CpSpace X) : ∃ (n : ℕ) (m : ℝ), ∀ k, n ≤ k → ∀ y : X,
      (∀ σ, Encodable.encode σ < k → bound (N σ) y = bound (N σ) x) → |g.val y| ≤ m := by
  obtain ⟨σ, m, hg, hm⟩ := hN.exists_bounded x g
  exact ⟨Encodable.encode σ + 1, m, fun k hk y hy ↦ bound_spec ((hy σ hk).trans hm) g hg⟩

/-- For a countable set `E` of points there is a countable set of functions which approximate on
finite subsets of `E` the members of each set of the family. -/
private theorem exists_approx (N : Finset ℕ → Set (CpSpace X)) :
    ∃ G : Set X → Set (CpSpace X), Monotone G ∧ (∀ E, E.Countable → (G E).Countable) ∧
      ∀ E σ (s : Finset X) (f : CpSpace X) (n : ℕ), (s : Set X) ⊆ E → f ∈ N σ →
        ∃ g ∈ G E ∩ N σ, ∀ x ∈ s, |g.val x - f.val x| < 2 / (n + 1) := by
  classical
  let A (q : Finset ℕ × Finset (X × ℚ) × ℕ) : Set (CpSpace X) :=
    {g | g ∈ N q.1 ∧ ∀ r ∈ q.2.1, |g.val r.1 - r.2| < 1 / ((q.2.2 : ℝ) + 1)}
  let c (q : Finset ℕ × Finset (X × ℚ) × ℕ) : CpSpace X :=
    if h : (A q).Nonempty then h.some else ⟨fun _ ↦ 0, continuous_const⟩
  have hc {q} (h : (A q).Nonempty) : c q ∈ A q := by
    simp only [c, h, ↓reduceDIte]
    exact h.some_mem
  refine ⟨fun E ↦ c '' {q | (q.2.1 : Set (X × ℚ)) ⊆ E ×ˢ univ}, fun E E' h ↦
    image_mono fun q hq ↦ hq.trans (prod_mono_left h), fun E hE ↦ ?_, fun E σ s f n hs hf ↦ ?_⟩
  · have h1 : {φ : Finset (X × ℚ) | (φ : Set (X × ℚ)) ⊆ E ×ˢ univ}.Countable := by
      have h := (countable_ofPred_finite_subset (hE.prod (to_countable (univ : Set ℚ)))).preimage
        (Finset.coe_injective (α := X × ℚ))
      exact h.mono fun φ hφ ↦ (⟨φ.finite_toSet, hφ⟩ : _ ∧ _)
    have h2 := (to_countable (univ : Set (Finset ℕ))).prod (h1.prod (to_countable (univ : Set ℕ)))
    have h3 : {q : Finset ℕ × Finset (X × ℚ) × ℕ | (q.2.1 : Set (X × ℚ)) ⊆ E ×ˢ univ} ⊆
        univ ×ˢ ({φ : Finset (X × ℚ) | (φ : Set (X × ℚ)) ⊆ E ×ˢ univ} ×ˢ univ) :=
      fun q hq ↦ ⟨mem_univ _, hq, mem_univ _⟩
    exact (h2.mono h3).image c
  · choose r hr using fun x ↦ exists_rat_near (f.val x) (Nat.one_div_pos_of_nat (α := ℝ) (n := n))
    let q : Finset ℕ × Finset (X × ℚ) × ℕ := (σ, s.image fun x ↦ (x, r x), n)
    have hq : (A q).Nonempty := by
      refine ⟨f, hf, fun p hp ↦ ?_⟩
      obtain ⟨x, -, rfl⟩ := Finset.mem_image.mp hp
      exact hr x
    refine ⟨c q, ⟨mem_image_of_mem c fun p hp ↦ ?_, (hc hq).1⟩, fun x hx ↦ ?_⟩
    · obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp hp
      exact ⟨hs hx, mem_univ _⟩
    · have h1 := (hc hq).2 (x, r x) (Finset.mem_image_of_mem _ hx)
      have h2 := abs_sub_le ((c q).val x) (r x) (f.val x)
      have h3 := hr x
      rw [abs_sub_comm] at h3
      change |(c q).val x - r x| < 1 / ((n : ℝ) + 1) at h1
      have h4 : (2 : ℝ) / (n + 1) = 1 / (n + 1) + 1 / (n + 1) := by ring
      rw [h4]
      linarith

/-- A function agrees on a countable set with a limit of functions from the countable set of
approximations, and this limit lies in the given compact set. -/
private theorem exists_copy {N : Finset ℕ → Set (CpSpace X)} {G : Set X → Set (CpSpace X)}
    (hG : ∀ E σ (s : Finset X) (f : CpSpace X) (n : ℕ), (s : Set X) ⊆ E → f ∈ N σ →
        ∃ g ∈ G E ∩ N σ, ∀ x ∈ s, |g.val x - f.val x| < 2 / (n + 1))
    {f : CpSpace X} {C : Set (CpSpace X)} {u : ℕ → Finset ℕ} (hu : Antitone fun n ↦ N (u n))
    (hf : ∀ n, f ∈ N (u n)) (hlim : ∀ (V : Ultrafilter ℕ) (g : ℕ → CpSpace X),
      (∀ n, ∀ᶠ j in V, g j ∈ N (u n)) → ∃ l ∈ C, Tendsto g V (𝓝 l))
    {E : Set X} (hE : E.Countable) :
    ∃ l ∈ C, (∀ x ∈ E, l.val x = f.val x) ∧ ∃ (V : Ultrafilter ℕ) (g : ℕ → CpSpace X),
      (∀ n, g n ∈ G E) ∧ Tendsto g V (𝓝 l) := by
  let e := Set.Countable.finiteExhaustion hE
  have he (n : ℕ) : e n ⊆ E := (subset_iUnion e n).trans e.iUnion_eq.subset
  choose g hg hgx using fun n ↦ hG E (u n) (e.finite n).toFinset f n
    (by rw [Finite.coe_toFinset]; exact he n) (hf n)
  let V : Ultrafilter ℕ := Ultrafilter.of atTop
  have hV : (V : Filter ℕ) ≤ atTop := Ultrafilter.of_le _
  obtain ⟨l, hlC, hl⟩ := hlim V g fun n ↦
    ((eventually_ge_atTop n).filter_mono hV).mono fun j hj ↦ hu hj (hg j).2
  refine ⟨l, hlC, fun x hx ↦ ?_, V, g, fun n ↦ (hg n).1, hl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (e.iUnion_eq.symm ▸ hx : x ∈ ⋃ n, e n)
  have h1 : Tendsto (fun j ↦ |(g j).val x - f.val x|) V (𝓝 |l.val x - f.val x|) :=
    ((((continuous_eval x).tendsto l).comp hl).sub_const _).abs
  have h2 : Tendsto (fun j : ℕ ↦ (2 : ℝ) / (j + 1)) V (𝓝 0) := by
    have h := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul 2
    simp only [mul_one_div, mul_zero] at h
    exact h.mono_left hV
  refine sub_eq_zero.mp (abs_nonpos_iff.mp (le_of_tendsto_of_tendsto h1 h2 ?_))
  filter_upwards [(eventually_ge_atTop n).filter_mono hV] with j hj
  exact (hgx j x ((e.finite j).mem_toFinset.mpr (e.mono hj hn))).le

/-- If `C_p(X)` is a Lindelöf `Σ`-space with caliber `ω₁`, then countably many functions separate
the points of `X`. -/
private theorem exists_separating {N : Finset ℕ → Set (CpSpace X)} (hN : IsFamily N)
    (hcal : ∀ U : OmegaOne → Set (CpSpace X), (∀ i, IsOpen (U i) ∧ (U i).Nonempty) →
      ∃ S : Set OmegaOne, ¬ S.Countable ∧ (⋂ i ∈ S, U i).Nonempty)
    (hX : ∀ x y : X, x ≠ y → ∃ g : CpSpace X, g.val x ≠ g.val y) :
    ∃ A : Set (CpSpace X), A.Countable ∧ ∀ x y, (∀ g ∈ A, g.val x = g.val y) → x = y := by
  classical
  by_contra! h
  obtain ⟨G, hGm, hGc, hG⟩ := exists_approx N
  obtain ⟨w, hw⟩ := CountableRecursion.exists_seq (fun (s : Set (X × X)) q ↦
      (∀ g ∈ G (Prod.fst '' s ∪ Prod.snd '' s), g.val q.1 = g.val q.2) ∧ q.1 ≠ q.2) fun s hs ↦ by
    obtain ⟨x, y, hxy⟩ := h _ (hGc _ ((hs.image _).union (hs.image _)))
    exact ⟨(x, y), hxy⟩
  let E (a : OmegaOne) : Set X := Prod.fst '' (w '' Iio a) ∪ Prod.snd '' (w '' Iio a)
  have hEm : Monotone E := fun a a' h ↦ union_subset_union
    (image_mono (image_mono (Iio_subset_Iio h))) (image_mono (image_mono (Iio_subset_Iio h)))
  have hEc (a) : (E a).Countable :=
    have h := (OmegaOne.countable_Iio a).image w
    (h.image _).union (h.image _)
  obtain ⟨S, hS, f, hf⟩ := hcal (fun a ↦ {g | g.val (w a).1 ≠ g.val (w a).2}) fun a ↦
    ⟨isOpen_ne_fun (continuous_eval _) (continuous_eval _), hX _ _ (hw a).2⟩
  -- Pass to an uncountable set on which the two values of `f` have a uniform distance.
  obtain ⟨n, hn⟩ : ∃ n : ℕ,
      ¬ {a ∈ S | 1 / ((n : ℝ) + 1) < |f.val (w a).1 - f.val (w a).2|}.Countable := by
    by_contra! h
    refine hS ((countable_iUnion h).mono fun a ha ↦ ?_)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt
      (abs_pos.mpr (sub_ne_zero.mpr (mem_iInter₂.mp hf a ha)))
    exact mem_iUnion.mpr ⟨n, ha, hn⟩
  obtain ⟨r, hr, hrn⟩ : ∃ r : ℝ, 0 < r ∧ 8 * r = 1 / ((n : ℝ) + 1) :=
    ⟨1 / ((n : ℝ) + 1) / 8, by positivity, by ring⟩
  obtain ⟨a₀, -, ha₀⟩ := exists_accumulation
    (fun a σ ↦ (bound (N σ) (w a).1, bound (N σ) (w a).2)) hn
  let B := Finset (Finset ℕ) × OmegaOne
  have hpick (β : B) : ∃ c, β.2 < c ∧ 8 * r < |f.val (w c).1 - f.val (w c).2| ∧
      ∀ σ ∈ β.1, bound (N σ) (w c).1 = bound (N σ) (w a₀).1 ∧
        bound (N σ) (w c).2 = bound (N σ) (w a₀).2 := by
    by_contra! h
    refine ha₀ β.1 ((OmegaOne.countable_Iic β.2).mono fun c hc ↦ ?_)
    by_contra hcb
    obtain ⟨σ, hσ, h1⟩ := h c (not_le.mp hcb) (hrn ▸ hc.1.2)
    exact h1 (congrArg Prod.fst (hc.2 σ hσ)) (congrArg Prod.snd (hc.2 σ hσ))
  choose b hb hbf hbσ using hpick
  have : Nonempty B := ⟨(∅, a₀)⟩
  let U : Ultrafilter B := Ultrafilter.of atTop
  have hU : (U : Filter B) ≤ atTop := Ultrafilter.of_le _
  let Q (n : ℕ) (β : B) : Prop := ∀ σ : Finset ℕ, Encodable.encode σ < n → σ ∈ β.1
  have hQ (n) : ∀ᶠ β in U, Q n β := by
    have hfin : {σ : Finset ℕ | Encodable.encode σ < n}.Finite :=
      (finite_Iio n).preimage Encodable.encode_injective.injOn
    filter_upwards [(eventually_ge_atTop (hfin.toFinset, a₀)).filter_mono hU] with β hβ σ hσ
    exact hβ.1 (hfin.mem_toFinset.mpr hσ)
  have hb₁ (g : CpSpace X) : ∃ (n : ℕ) (m : ℝ), ∀ k, n ≤ k → ∀ β, Q k β →
      |g.val (w (b β)).1| ≤ m := by
    obtain ⟨n, m, h⟩ := hN.exists_uniform (w a₀).1 g
    exact ⟨n, m, fun k hk β hβ ↦ h k hk _ fun σ hσ ↦ (hbσ β σ (hβ σ hσ)).1⟩
  have hb₂ (g : CpSpace X) : ∃ (n : ℕ) (m : ℝ), ∀ k, n ≤ k → ∀ β, Q k β →
      |g.val (w (b β)).2| ≤ m := by
    obtain ⟨n, m, h⟩ := hN.exists_uniform (w a₀).2 g
    exact ⟨n, m, fun k hk β hβ ↦ h k hk _ fun σ hσ ↦ (hbσ β σ (hβ σ hσ)).2⟩
  choose p hp using fun g ↦ let ⟨n, m, h⟩ := hb₁ g
    exists_limit U (fun β ↦ g.val (w (b β)).1) ((hQ n).mono fun β hβ ↦ h n le_rfl β hβ)
  choose p' hp' using fun g ↦ let ⟨n, m, h⟩ := hb₂ g
    exists_limit U (fun β ↦ g.val (w (b β)).2) ((hQ n).mono fun β hβ ↦ h n le_rfl β hβ)
  have hff : 8 * r ≤ |p f - p' f| :=
    ge_of_tendsto ((hp f).sub (hp' f)).abs (.of_forall fun β ↦ (hbf β).le)
  obtain ⟨C, u, hC, hu, hfu, hlim⟩ := hN f
  choose l hlC hlf V g hg hgl using fun a ↦ exists_copy hG hu hfu hlim (hEc a)
  have hGp (a) : ∀ k ∈ G (E a), p k = p' k := fun k hk ↦ by
    refine tendsto_nhds_unique (hp k) ((hp' k).congr' ?_)
    filter_upwards [(eventually_ge_atTop ((∅, a) : B)).filter_mono hU] with β hβ
    exact ((hw (b β)).1 k (hGm (hEm (hβ.2.trans (hb β).le)) hk)).symm
  have hpl (a) : p (l a) = p' (l a) := by
    have hc : (insert (l a) (range (g a))).Countable := (countable_range _).insert _
    obtain ⟨x, hx⟩ := exists_represent (U := (U : Filter B)) (fun β ↦ (w (b β)).1) p hp hc
    obtain ⟨y, hy⟩ := exists_represent (U := (U : Filter B)) (fun β ↦ (w (b β)).2) p' hp' hc
    rw [← hx _ (mem_insert _ _), ← hy _ (mem_insert _ _)]
    refine tendsto_nhds_unique (((continuous_eval x).tendsto _).comp (hgl a))
      ((((continuous_eval y).tendsto _).comp (hgl a)).congr fun j ↦ ?_)
    change (g a j).val y = (g a j).val x
    rw [hx _ (mem_insert_of_mem _ (mem_range_self j)),
      hy _ (mem_insert_of_mem _ (mem_range_self j)), hGp a _ (hg a j)]
  have hor (a) : 4 * r ≤ |p (l a) - p f| ∨ 4 * r ≤ |p' (l a) - p' f| := by
    by_contra! h
    have h1 := abs_sub_le (p f) (p (l a)) (p' f)
    rw [abs_sub_comm (p f) (p (l a)), hpl a] at h1
    rw [hpl a] at h
    linarith [h.1, h.2]
  by_cases hc : ∀ c, ∃ a, c < a ∧ 4 * r ≤ |p (l a) - p f|
  · exact contradiction U _ Q hQ hb₁ f l hC hlC b (fun a β hβ ↦ hlf a _
      (.inl (mem_image_of_mem _ (mem_image_of_mem w hβ)))) p hp hr hc
  · push Not at hc
    obtain ⟨c, hc⟩ := hc
    refine contradiction U _ Q hQ hb₂ f l hC hlC b (fun a β hβ ↦ hlf a _
      (.inr (mem_image_of_mem _ (mem_image_of_mem w hβ)))) p' hp' hr fun c' ↦ ?_
    obtain ⟨a, ha⟩ := exists_gt (max c c')
    exact ⟨a, (le_max_right _ _).trans_lt ha,
      (hor a).resolve_left (not_le.mpr (hc a ((le_max_left _ _).trans_lt ha)))⟩

/-- If countably many functions separate the points of `X` and `C_p(X)` is a Lindelöf `Σ`-space,
then `X` has a countable network. -/
private theorem exists_network [CompletelyRegularSpace X] {N : Finset ℕ → Set (CpSpace X)}
    (hN : IsFamily N) {A : Set (CpSpace X)} (hA : A.Countable)
    (hsep : ∀ x y, (∀ g ∈ A, g.val x = g.val y) → x = y) :
    ∃ P : Set (Set X), P.Countable ∧ IsNetwork P := by
  classical
  have : Countable A := hA.to_subtype
  obtain ⟨e, he⟩ := exists_injective_nat A
  let P (q : Finset (Finset ℕ × ℕ) × Finset (A × ℚ × ℕ)) : Set X :=
    {x | (∀ r ∈ q.1, bound (N r.1) x = some r.2) ∧
      ∀ r ∈ q.2, |r.1.val.val x - r.2.1| < 1 / ((r.2.2 : ℝ) + 1)}
  refine ⟨range P, countable_range P, fun W hW x hx ↦ ?_⟩
  by_contra! hn
  choose q hq using fun (g : A) (n : ℕ) ↦
    exists_rat_near (g.val.val x) (Nat.one_div_pos_of_nat (α := ℝ) (n := n))
  have hfin (j : ℕ) : {σ : Finset ℕ | Encodable.encode σ < j}.Finite :=
    (finite_Iio j).preimage Encodable.encode_injective.injOn
  have hfinA (j : ℕ) : {g : A | e g < j}.Finite := (finite_Iio j).preimage he.injOn
  let ρ (j : ℕ) : Finset (Finset ℕ × ℕ) :=
    ((hfin j).toFinset.filter fun σ ↦ ∃ m, bound (N σ) x = some m).image
      fun σ ↦ (σ, (bound (N σ) x).getD 0)
  let τ (j : ℕ) : Finset (A × ℚ × ℕ) := (hfinA j).toFinset.image fun g ↦ (g, q g j, j)
  have hy (j : ℕ) : ∃ y ∈ P (ρ j, τ j), y ∉ W := by
    refine not_subset.mp (hn _ (mem_range_self _) ⟨fun r hr ↦ ?_, fun r hr ↦ ?_⟩)
    · obtain ⟨σ, hσ, rfl⟩ := Finset.mem_image.mp hr
      obtain ⟨m, hm⟩ := (Finset.mem_filter.mp hσ).2
      simp [hm]
    · obtain ⟨g, -, rfl⟩ := Finset.mem_image.mp hr
      exact hq g j
  choose y hyP hyW using hy
  let V : Ultrafilter ℕ := Ultrafilter.of atTop
  have hV : (V : Filter ℕ) ≤ atTop := Ultrafilter.of_le _
  have hlim (g : CpSpace X) : ∃ c, Tendsto (fun j ↦ g.val (y j)) V (𝓝 c) := by
    obtain ⟨σ, m, hg, hm⟩ := hN.exists_bounded x g
    refine exists_limit V _ (m := m) (((eventually_gt_atTop (Encodable.encode σ)).filter_mono
      hV).mono fun j hj ↦ ?_)
    refine bound_spec ((hyP j).1 (σ, m) (Finset.mem_image.mpr ⟨σ, ?_, by simp [hm]⟩)) g hg
    exact Finset.mem_filter.mpr ⟨(hfin j).mem_toFinset.mpr hj, m, hm⟩
  choose p hp using hlim
  have hpA (g : A) : p g.val = g.val.val x := by
    have h1 : Tendsto (fun j ↦ |g.val.val (y j) - g.val.val x|) V (𝓝 |p g.val - g.val.val x|) :=
      ((hp g.val).sub_const _).abs
    have h2 : Tendsto (fun j : ℕ ↦ (2 : ℝ) * (1 / (j + 1))) V (𝓝 0) := by
      have h := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).const_mul 2
      rw [mul_zero] at h
      exact h.mono_left hV
    refine sub_eq_zero.mp (abs_nonpos_iff.mp (le_of_tendsto_of_tendsto h1 h2 ?_))
    filter_upwards [(eventually_gt_atTop (e g)).filter_mono hV] with j hj
    have h3 := (hyP j).2 (g, q g j, j)
      (Finset.mem_image_of_mem _ ((hfinA j).mem_toFinset.mpr hj))
    have h4 := hq g j
    have h5 := abs_sub_le (g.val.val (y j)) (q g j) (g.val.val x)
    rw [abs_sub_comm (g.val.val x)] at h4
    change |g.val.val (y j) - q g j| < 1 / ((j : ℝ) + 1) at h3
    linarith
  obtain ⟨k, hk, hkx, hkW⟩ := CompletelyRegularSpace.completely_regular x Wᶜ hW.isClosed_compl
    (not_not_intro hx)
  let k' : CpSpace X := ⟨fun z ↦ (k z : ℝ), continuous_subtypeVal.comp hk⟩
  obtain ⟨z, hz⟩ := exists_represent (U := (V : Filter ℕ)) y p hp (hA.insert k')
  have hzx : z = x := hsep z x fun g hg ↦
    (hz g (mem_insert_of_mem _ hg)).trans (hpA ⟨g, hg⟩)
  have h0 : p k' = 0 := by
    rw [← hz k' (mem_insert _ _), hzx]
    exact congrArg Subtype.val hkx
  have h1 : p k' = 1 := tendsto_nhds_unique (hp k')
    (tendsto_const_nhds.congr fun j ↦ (congrArg Subtype.val (hkW (hyW j))).symm)
  exact zero_ne_one (h0.symm.trans h1)

/-- TBE-OP-2740: a Tychonoff space `X` for which `C_p(X)` is a Lindelöf `Σ`-space with caliber `ω₁`
is cosmic. -/
public theorem op2740 : RecentProgress2.GruenhageCpLindelofSigmaCaliberAlephOneImpliesCosmic := by
  intro X _ hX hL hcal
  obtain ⟨N, hN⟩ := LindelofSigma.exists_family hL
  have hcard : Cardinal.mk OrdinalCombinatorics.OmegaOne = Cardinal.aleph 1 := by
    simp only [RudinDowker.cardinal_index, Nat.cast_zero, zero_add]
  have hcard' : Cardinal.mk OmegaOne = Cardinal.aleph 1 := by
    change Cardinal.mk (Ordinal.omega.{0} 1).ToType = _
    rw [Cardinal.mk_toType, Ordinal.card_omega]
  obtain ⟨e⟩ := Cardinal.eq.mp (hcard.trans hcard'.symm)
  obtain ⟨A, hA, hsep⟩ := exists_separating hN (fun U hU ↦ by
    obtain ⟨S, hS, g, hg⟩ := hcal (U ∘ e) fun i ↦ hU (e i)
    refine ⟨e '' S, fun hc ↦ ?_, g, mem_iInter₂.mpr ?_⟩
    · have h := (countable_of_injective_of_countable_image e.injective.injOn hc).le_aleph0
      rw [hS, hcard] at h
      exact absurd h (not_le.mpr Cardinal.aleph0_lt_aleph_one)
    · rintro _ ⟨i, hi, rfl⟩
      exact mem_iInter₂.mp hg i hi) fun x y hxy ↦ by
    obtain ⟨k, hk, hkx, hky⟩ := CompletelyRegularSpace.completely_regular x {y} isClosed_singleton
      hxy
    refine ⟨⟨fun z ↦ (k z : ℝ), continuous_subtypeVal.comp hk⟩, ?_⟩
    change (k x : ℝ) ≠ k y
    rw [hkx, hky rfl]
    simp
  exact ⟨inferInstance, inferInstance, exists_network hN hA hsep⟩

end TopologyByExample.OpenProblems.Resolved.CaliberCosmic
