/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
import TopologyByExample.OpenProblems.Resolved.RemainderStars
import Mathlib.Topology.TietzeExtension
import Mathlib.SetTheory.Ordinal.Topology

/-!
# Characteristic functions of initial segments and operators into `C(ℕ*)`

For a bounded linear map on the continuous functions on an ordinal segment `[0, δ]`, the images of
the characteristic functions of initial segments have bounded variation at every point. If the map
goes into `C(ℕ*)`, the two-column principle for subsets of `ℕ` shows that near every point of `ℕ*`
and for each pair `r < r'`, cofinally many of these images stay below `r'` or cofinally many stay
above `r`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.OrdinalChains

open CompactaAndHomogeneity RemainderStars

/-- The space `[0, δ]` of ordinals. -/
abbrev Segment (δ : Ordinal.{0}) : Type 1 := Set.Iic δ

/-- The characteristic function of the initial segment `[0, α]`. -/
noncomputable def step (δ α : Ordinal.{0}) : C(Segment δ, ℝ) where
  toFun := (Subtype.val ⁻¹' Iic α).indicator 1
  continuous_toFun := by
    refine IsClopen.continuous_indicator ⟨isClosed_Iic.preimage continuous_subtypeVal, ?_⟩
      continuous_const
    have : Iic α = Iio (Order.succ α) := (Order.Iio_succ α).symm
    rw [this]
    exact isOpen_Iio.preimage continuous_subtypeVal

theorem step_of_le {δ α : Ordinal.{0}} {x : Segment δ} (h : x.val ≤ α) : step δ α x = 1 :=
  indicator_of_mem (s := Subtype.val ⁻¹' Iic α) h 1

theorem step_of_lt {δ α : Ordinal.{0}} {x : Segment δ} (h : α < x.val) : step δ α x = 0 :=
  indicator_of_notMem (s := Subtype.val ⁻¹' Iic α) h.not_ge 1

theorem step_mono {δ α β : Ordinal.{0}} (h : α ≤ β) (x : Segment δ) : step δ α x ≤ step δ β x := by
  rcases le_or_gt x.val α with hx | hx
  · rw [step_of_le hx, step_of_le (hx.trans h)]
  · rw [step_of_lt hx]
    exact indicator_nonneg (fun _ _ ↦ zero_le_one) x

theorem step_nonneg {δ α : Ordinal.{0}} (x : Segment δ) : 0 ≤ step δ α x :=
  indicator_nonneg (fun _ _ ↦ zero_le_one) x

theorem step_le_one {δ α : Ordinal.{0}} (x : Segment δ) : step δ α x ≤ 1 := by
  rcases le_or_gt x.val α with hx | hx
  · rw [step_of_le hx]
  · rw [step_of_lt hx]; exact zero_le_one

/-- The data extracted from a bounded linear map: linearity and the bound. -/
structure Operator (K L : Type*) [TopologicalSpace K] [TopologicalSpace L] where
  /-- the linear map -/
  map : C(K, ℝ) →ₗ[ℝ] C(L, ℝ)
  /-- a bound for its norm -/
  bound : ℝ
  /-- the bound for the supremum norm -/
  bound_spec : ∀ (f : C(K, ℝ)) (r : ℝ), 0 ≤ r → (∀ x, |f x| ≤ r) → ∀ y, |map f y| ≤ bound * r

variable {δ : Ordinal.{0}} {L : Type*} [TopologicalSpace L] (T : Operator (Segment δ) L)

/-- Along an increasing sequence of ordinals, the images of the characteristic functions of
initial segments have bounded variation at every point. -/
theorem Operator.variation {a : ℕ → Ordinal.{0}} (ha : StrictMono a) (n : ℕ) (u : L) :
    ∑ s ∈ Finset.range n, |T.map (step δ (a (s + 1))) u - T.map (step δ (a s)) u| ≤ T.bound := by
  let e (s : ℕ) : ℝ := SignType.sign (T.map (step δ (a (s + 1))) u - T.map (step δ (a s)) u)
  have he (s : ℕ) : |e s| ≤ 1 := by
    rcases lt_trichotomy 0 (T.map (step δ (a (s + 1))) u - T.map (step δ (a s)) u) with h | h | h
    · simp [e, sign_pos h]
    · simp [e, ← h]
    · simp [e, sign_neg h]
  let f := ∑ s ∈ Finset.range n, e s • (step δ (a (s + 1)) - step δ (a s))
  have hf : ∀ x, |f x| ≤ 1 := by
    intro x
    have h1 : f x = ∑ s ∈ Finset.range n, e s * (step δ (a (s + 1)) x - step δ (a s) x) := by
      simp [f, ContinuousMap.sum_apply]
    rw [h1]
    refine (Finset.abs_sum_le_sum_abs _ _).trans ?_
    calc _ ≤ ∑ s ∈ Finset.range n, (step δ (a (s + 1)) x - step δ (a s) x) := by
          refine Finset.sum_le_sum fun s _ ↦ ?_
          have h0 := sub_nonneg.mpr (step_mono (δ := δ) (ha (Nat.lt_succ_self s)).le x)
          rw [abs_mul, abs_of_nonneg h0]
          exact mul_le_of_le_one_left h0 (he s)
      _ = step δ (a n) x - step δ (a 0) x := Finset.sum_range_sub (fun s ↦ step δ (a s) x) n
      _ ≤ 1 := by linarith [step_le_one (α := a n) x, step_nonneg (α := a 0) x]
  have h := T.bound_spec f 1 zero_le_one hf u
  rw [mul_one] at h
  refine le_trans (le_of_eq ?_) ((le_abs_self _).trans h)
  simp only [f, map_sum, map_smul, map_sub, ContinuousMap.sum_apply, ContinuousMap.smul_apply,
    ContinuousMap.sub_apply, smul_eq_mul]
  exact Finset.sum_congr rfl fun s _ ↦ (sign_mul_self _).symm

/-- A continuous function on `ℕ*` is the limit of a function on `ℕ` along every free
ultrafilter. -/
theorem exists_lift (F : C(BetaNatRemainder, ℝ)) :
    ∃ f : ℕ → ℝ, ∀ u : BetaNatRemainder, Tendsto f u.val (𝓝 (F u)) := by
  have hc : IsClosedEmbedding (Subtype.val : BetaNatRemainder → Ultrafilter ℕ) :=
    continuous_subtypeVal.isClosedEmbedding Subtype.val_injective
  obtain ⟨G, hG⟩ := ContinuousMap.exists_extension hc F
  refine ⟨fun n ↦ G (pure n), fun u ↦ ?_⟩
  have h1 : F u = G u.val := (DFunLike.congr_fun hG u).symm
  rw [h1]
  exact (G.continuous.tendsto _).comp (Ultrafilter.tendsto_pure_self u.val)

section Types

variable {δ : Ordinal.{0}} (T : Operator (Segment δ) BetaNatRemainder)
  {I : Type} [LinearOrder I] {g : I → Ordinal.{0}}

/-- The two-column principle for the index set `I`. -/
abbrev Columns (I : Type) [LinearOrder I] : Prop :=
  ∀ (A B : I → Set ℕ) (L : Filter ℕ), L.NeBot →
    (∀ E : Set ℕ, (∀ i, ∃ j ≥ i, A j ⊆ E ∨ B j ⊆ E) → E ∈ L) →
    ∃ u : Set ℕ → I, ∀ F G : Finset (Set ℕ), Disjoint F G →
      ∃ n : ℕ, (∀ S ∈ F, n ∈ A (u S)) ∧ ∀ S ∈ G, n ∈ B (u S)

/-- Independent rows of disjoint pairs give, for one increasing sequence of ordinals, all
patterns at infinitely many places. -/
theorem exists_alternating {A B : Ordinal.{0} → Set ℕ} (hAB : ∀ α, Disjoint (A α) (B α))
    {w : Set ℕ → Ordinal.{0}} (hw : ∀ F G : Finset (Set ℕ), Disjoint F G →
      ∃ n : ℕ, (∀ S ∈ F, n ∈ A (w S)) ∧ ∀ S ∈ G, n ∈ B (w S)) :
    ∃ a : ℕ → Ordinal.{0}, StrictMono a ∧ range a ⊆ range w ∧
      ∀ m : ℕ, {n | ∀ s < m, n ∈ if Even s then A (a s) else B (a s)}.Infinite := by
  classical
  have hinj : Function.Injective w := by
    intro S S' he
    by_contra hne
    obtain ⟨n, h1, h2⟩ := hw {S} {S'} (by simpa using hne)
    have h1 := h1 S (Finset.mem_singleton_self _)
    have h2 := h2 S' (Finset.mem_singleton_self _)
    exact (hAB _).notMem_of_mem_left (he ▸ h1) h2
  obtain ⟨S, hS⟩ : ∃ S : ℕ → Set ℕ, StrictMono (w ∘ S) := by
    let t := Infinite.natEmbedding (Set ℕ)
    obtain ⟨q, hq | hq⟩ := exists_increasing_or_nonincreasing_subseq (· < ·) (w ∘ t)
    · exact ⟨t ∘ q, fun m n h ↦ hq m n h⟩
    · have hanti : ∀ n, w (t (q (n + 1))) < w (t (q n)) := fun n ↦
        lt_of_le_of_ne (not_lt.mp (hq n (n + 1) n.lt_succ_self)) fun h ↦ by
          have := q.injective (t.injective (hinj h))
          omega
      exact absurd (strictAnti_nat_of_succ_lt (f := fun n ↦ w (t (q n))) hanti)
        (not_strictAnti_of_wellFoundedLT _)
  have hSi : Function.Injective S := fun m n h ↦ hS.injective (congrArg w h)
  have key (p : ℕ → Prop) (m : ℕ) : ∃ n, ∀ s < m, n ∈ if p s then A (w (S s)) else B (w (S s)) := by
    obtain ⟨n, h1, h2⟩ := hw (((Finset.range m).filter p).image S)
      (((Finset.range m).filter fun s ↦ ¬ p s).image S) (by
        rw [Finset.disjoint_image hSi]
        exact Finset.disjoint_filter_filter_not _ _ p)
    refine ⟨n, fun s hs ↦ ?_⟩
    split_ifs with hp
    · exact h1 _ (Finset.mem_image_of_mem S (by simp [hs, hp]))
    · exact h2 _ (Finset.mem_image_of_mem S (by simp [hs, hp]))
  refine ⟨w ∘ S, hS, range_comp_subset_range S w, fun m ↦ infinite_of_not_bddAbove ?_⟩
  rintro ⟨N, hN⟩
  obtain ⟨n, hn⟩ := key (fun s ↦ if s < m then Even s else s - m ∉ A (w (S s))) (m + N + 1)
  have hnN : n ≤ N := hN fun s hs ↦ by
    have := hn s (by omega)
    change n ∈ if Even s then A (w (S s)) else B (w (S s))
    simpa only [hs, ite_true] using this
  have h := hn (m + n) (by omega)
  simp only [Nat.not_lt.mpr (Nat.le_add_right m n), ite_false, Nat.add_sub_cancel_left] at h
  split_ifs at h with h'
  · exact (hAB _).notMem_of_mem_left h' h
  · exact h' h

/-- Around every point of `ℕ*` and for each gap, one side of the gap is kept by cofinally many of
the images of the characteristic functions. -/
theorem Operator.one_side (hI : Columns I) (u : BetaNatRemainder) {r r' : ℝ}
    (hr : r < r') : ∃ U ∈ u.val,
      (∀ i, ∃ j ≥ i, ∀ v : BetaNatRemainder, U ∈ v.val → T.map (step δ (g j)) v ≤ r') ∨
      (∀ i, ∃ j ≥ i, ∀ v : BetaNatRemainder, U ∈ v.val → r ≤ T.map (step δ (g j)) v) := by
  classical
  by_contra! hno
  choose f hf using fun α ↦ exists_lift (T.map (step δ α))
  let A (α : Ordinal.{0}) : Set ℕ := {n | r' < f α n}
  let B (α : Ordinal.{0}) : Set ℕ := {n | f α n < r}
  have hAB (α) : Disjoint (A α) (B α) :=
    disjoint_left.mpr fun n (h1 : _ < _) (h2 : _ < _) ↦ (h1.trans h2).not_gt hr
  obtain ⟨h, hh⟩ := hI (fun i ↦ A (g i)) (fun i ↦ B (g i)) u.val inferInstance (by
    intro E hE
    by_contra hEu
    obtain ⟨⟨i₁, h₁⟩, i₂, h₂⟩ := hno Eᶜ (Ultrafilter.compl_mem_iff_notMem.mpr hEu)
    obtain ⟨j, hj, hs | hs⟩ := hE (max i₁ i₂)
    · obtain ⟨v, hv, hlt⟩ := h₁ j ((le_max_left _ _).trans hj)
      exact hlt.not_ge (le_of_tendsto (hf _ v) (mem_of_superset hv fun n hn ↦
        not_lt.mp fun h ↦ hn (hs h)))
    · obtain ⟨v, hv, hlt⟩ := h₂ j ((le_max_right _ _).trans hj)
      exact hlt.not_ge (ge_of_tendsto (hf _ v) (mem_of_superset hv fun n hn ↦
        not_lt.mp fun h ↦ hn (hs h))))
  obtain ⟨a, ha, -, hinf⟩ := exists_alternating hAB (w := g ∘ h) hh
  obtain ⟨n, hn⟩ := exists_nat_gt (T.bound / (r' - r))
  obtain ⟨v, hv⟩ := star_nonempty (hinf (n + 1))
  have hv' (s : ℕ) (hs : s < n + 1) : (if Even s then A (a s) else B (a s)) ∈ v.val :=
    mem_of_superset hv fun k hk ↦ hk s hs
  have hd (s : ℕ) (hs : s < n) :
      r' - r ≤ |T.map (step δ (a (s + 1))) v - T.map (step δ (a s)) v| := by
    have h1 := hv' s (by omega)
    have h2 := hv' (s + 1) (by omega)
    rcases Nat.even_or_odd s with he | he
    · rw [ite_eq_left he] at h1
      rw [ite_eq_right (Nat.not_even_iff_odd.mpr he.add_one)] at h2
      have h1 := ge_of_tendsto (hf _ v) (mem_of_superset h1 fun k (hk : _ < _) ↦ hk.le)
      have h2 := le_of_tendsto (hf _ v) (mem_of_superset h2 fun k (hk : _ < _) ↦ hk.le)
      rw [abs_sub_comm]
      exact (by linarith : _ ≤ _).trans (le_abs_self _)
    · rw [ite_eq_right (Nat.not_even_iff_odd.mpr he)] at h1
      rw [ite_eq_left he.add_one] at h2
      have h1 := le_of_tendsto (hf _ v) (mem_of_superset h1 fun k (hk : _ < _) ↦ hk.le)
      have h2 := ge_of_tendsto (hf _ v) (mem_of_superset h2 fun k (hk : _ < _) ↦ hk.le)
      exact (by linarith : _ ≤ _).trans (le_abs_self _)
  have hsum := Finset.card_nsmul_le_sum (Finset.range n) _ (r' - r)
    fun s hs ↦ hd s (Finset.mem_range.mp hs)
  rw [Finset.card_range, nsmul_eq_mul] at hsum
  have := (div_lt_iff₀ (sub_pos.mpr hr)).mp hn
  linarith [T.variation ha n v]

end Types

end TopologyByExample.OpenProblems.Resolved.OrdinalChains
