/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeBranches
import TopologyByExample.OpenProblems.Resolved.TreeOrbits
import Mathlib.Topology.Separation.Regular

/-!
# Wandering points of maps of finite trees

Let `f` be a continuous self-map of a finite tree and let `x` be a point in the interior of an arc
which contains no periodic point. Suppose that the orbit of `x` under `f^[N]` converges to a fixed
point `q` of `f^[N]`, and that `x` is not a boundary point of one of the finitely many connected
sets swept out by the initial arcs of the branches at `q`. Then `x` is a wandering point
(`exists_wandering`).

Indeed, let `y` be close to `x` and suppose that `y` returns close to `x`. The orbit of `y` first
comes very close to `q` and then leaves a neighbourhood of `q`, so it climbs in some branch, whose
points are therefore all moved away from `q`. The orbit of `x` stays near `q`, so it is not in this
branch, and an image of the arc from `x` to `y` contains `q` and a point of the branch. Hence a
later image contains the initial arc of the branch, and a still later image contains the arc from
`x` to `y` itself. So there is a periodic point between `x` and `y`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.TreeMaps

variable {X : Type} [TopologicalSpace X]

/-- An arc which is covered by its image contains a fixed point. -/
theorem exists_fixed_of_cover {F : X → X} (hF : Continuous F) {h : X → ℝ} {γ : ℝ → X}
    (hh : Continuous h) (hγ : Continuous γ) {lo hi : ℝ} (hle : lo ≤ hi)
    (hhγ : ∀ s ∈ Icc lo hi, h (γ s) = s) (hfib : ∀ s ∈ Icc lo hi, ∀ w, h w = s → w = γ s)
    (hcov : γ '' Icc lo hi ⊆ F '' (γ '' Icc lo hi)) : ∃ s ∈ Icc lo hi, F (γ s) = γ s := by
  obtain ⟨_, ⟨s₁, hs₁, rfl⟩, h1⟩ := hcov ⟨lo, ⟨le_rfl, hle⟩, rfl⟩
  obtain ⟨_, ⟨s₂, hs₂, rfl⟩, h2⟩ := hcov ⟨hi, ⟨hle, le_rfl⟩, rfl⟩
  obtain ⟨s, hs, hs2⟩ := isPreconnected_Icc.intermediate_value₂ hs₁ hs₂
    ((hh.comp (hF.comp hγ)).continuousOn) continuousOn_id
    (show h (F (γ s₁)) ≤ s₁ by rw [h1, hhγ lo ⟨le_rfl, hle⟩]; exact hs₁.1)
    (show s₂ ≤ h (F (γ s₂)) by rw [h2, hhγ hi ⟨hle, le_rfl⟩]; exact hs₂.2)
  exact ⟨s, hs, hfib s hs _ hs2⟩

/-- The set swept out by the initial arc of a branch. -/
@[expose] public def sweep (f : X → X) (N : ℕ) {q : X} {ℓ : ℝ} (β : Branch q ℓ) (ρ : ℝ) (j : ℕ) :
    Set X := ⋃ i : ℕ, f^[j + i * N] '' (β.b '' Icc 0 ρ)

omit [TopologicalSpace X] in
theorem iterate_fix {f : X → X} {N : ℕ} {q : X} (hq : f^[N] q = q) (j i : ℕ) :
    f^[j + i * N] q = f^[j] q := by
  rw [Function.iterate_add_apply, mul_comm, Function.iterate_mul, Function.iterate_fixed hq]

theorem isPreconnected_piece {f : X → X} (hf : Continuous f) (N : ℕ) {q : X} {ℓ : ℝ}
    (β : Branch q ℓ) (ρ : ℝ) (j i : ℕ) :
    IsPreconnected (f^[j + i * N] '' (β.b '' Icc 0 ρ)) :=
  (isPreconnected_Icc.image _ β.contb.continuousOn).image _ (hf.iterate _).continuousOn

theorem mem_piece {f : X → X} {N : ℕ} {q : X} (hq : f^[N] q = q) {ℓ : ℝ}
    (β : Branch q ℓ) {ρ : ℝ} (hρ : 0 ≤ ρ) (j i : ℕ) :
    f^[j] q ∈ f^[j + i * N] '' (β.b '' Icc 0 ρ) :=
  ⟨q, ⟨0, ⟨le_rfl, hρ⟩, β.zero⟩, iterate_fix hq j i⟩

public theorem isPreconnected_sweep {f : X → X} (hf : Continuous f) {N : ℕ} {q : X}
    (hq : f^[N] q = q) {ℓ : ℝ} (β : Branch q ℓ) {ρ : ℝ} (hρ : 0 ≤ ρ) (j : ℕ) :
    IsPreconnected (sweep f N β ρ j) :=
  isPreconnected_iUnion ⟨f^[j] q, mem_iInter.2 fun i ↦ mem_piece hq β hρ j i⟩
    fun i ↦ isPreconnected_piece hf N β ρ j i

/-- A point which is not fixed by the first iterates has a neighbourhood without early returns. -/
theorem exists_no_early_return [T2Space X] {f : X → X} (hf : Continuous f) {x : X}
    (hx : ∀ n, 0 < n → f^[n] x ≠ x) (T : ℕ) :
    ∃ U ∈ 𝓝 x, ∀ y ∈ U, ∀ n, 0 < n → n ≤ T → f^[n] y ∉ U := by
  have h1 : ∀ n : ℕ, ∃ U ∈ 𝓝 x, 0 < n → ∀ y ∈ U, f^[n] y ∉ U := by
    intro n
    rcases n.eq_zero_or_pos with rfl | hn
    · exact ⟨univ, univ_mem, fun h ↦ absurd h (lt_irrefl 0)⟩
    obtain ⟨A, B, hA, hB, hAx, hBx, hAB⟩ := t2_separation (hx n hn).symm
    exact ⟨A ∩ f^[n] ⁻¹' B, inter_mem (hA.mem_nhds hAx)
      ((hf.iterate n).continuousAt.preimage_mem_nhds (hB.mem_nhds hBx)),
      fun _ y hy hy2 ↦ disjoint_left.1 hAB hy2.1 hy.2⟩
  choose U hU h2 using h1
  refine ⟨⋂ n ∈ Finset.range (T + 1), U n, (Filter.biInter_finset_mem _).2 fun n _ ↦ hU n,
    fun y hy n hn hnT hy2 ↦ ?_⟩
  have h3 : n ∈ Finset.range (T + 1) := Finset.mem_range.2 (by omega)
  exact h2 n hn y (mem_iInter₂.1 hy n h3) (mem_iInter₂.1 hy2 n h3)

/-- Near a point which is not on the boundary of any of finitely many sets, membership is
constant. -/
theorem eventually_mem_or {κ : Type} [Finite κ] {D : κ → Set X} {x : X}
    (hD : ∀ k, x ∉ frontier (D k)) :
    ∃ U ∈ 𝓝 x, ∀ k, ∀ y ∈ U, y ∈ D k → U ⊆ D k := by
  have h1 : ∀ k, ∃ U ∈ 𝓝 x, ∀ y ∈ U, y ∈ D k → U ⊆ D k := by
    intro k
    by_cases h2 : x ∈ closure (D k)
    · have h3 : x ∈ interior (D k) := by
        by_contra h
        exact hD k ⟨h2, h⟩
      exact ⟨D k, mem_interior_iff_mem_nhds.1 h3, fun _ _ _ ↦ subset_rfl⟩
    · exact ⟨(closure (D k))ᶜ, isClosed_closure.isOpen_compl.mem_nhds h2,
        fun y hy hy2 ↦ absurd (subset_closure hy2) hy⟩
  choose U hU h2 using h1
  exact ⟨⋂ k, U k, iInter_mem.2 hU, fun k y hy hyD ↦
    (iInter_subset U k).trans (h2 k y (mem_iInter.1 hy k) hyD)⟩

/-- Under the stated conditions, `γ s₀` is a wandering point. -/
public theorem exists_wandering [CompactSpace X] [T2Space X] {f : X → X} (hf : Continuous f)
    {h : X → ℝ} {γ : ℝ → X} (hh : Continuous h) (hγ : Continuous γ) {s₀ r : ℝ} (hr : 0 < r)
    (hhγ : ∀ s ∈ Metric.ball s₀ r, h (γ s) = s)
    (hfib : ∀ s ∈ Metric.ball s₀ r, ∀ w, h w = s → w = γ s)
    (hper : ∀ s ∈ Metric.ball s₀ r, ∀ n, 0 < n → f^[n] (γ s) ≠ γ s) {N : ℕ} (hN : 0 < N) {q : X}
    (hq : f^[N] q = q) (hconv : Tendsto (fun n ↦ f^[N]^[n] (γ s₀)) atTop (𝓝 q)) {ℓ : ℝ}
    {ι : Type} [Finite ι] (β : ι → Branch q ℓ)
    (hcov : ∀ w, w ≠ q → ∃ i, 0 < (β i).h w)
    (hdis : ∀ i j w, 0 < (β i).h w → 0 < (β j).h w → i = j) {ρ : ℝ} (hρ : 0 < ρ) (hρℓ : ρ < ℓ)
    (hρP : ∀ σ, ∀ s ∈ Ioc 0 ρ, ∀ n, 0 < n → f^[n] ((β σ).b s) ≠ (β σ).b s)
    (hD : ∀ σ, ∀ j < N, γ s₀ ∉ frontier (sweep f N (β σ) ρ j)) :
    ∃ U ∈ 𝓝 (γ s₀), ∀ y ∈ U, ∀ n, 0 < n → f^[n] y ∉ U := by
  have hℓ : 0 < ℓ := hρ.trans hρℓ
  have hg : Continuous f^[N] := hf.iterate N
  have hs₀ : s₀ ∈ Metric.ball s₀ r := Metric.mem_ball_self hr
  have hgper : ∀ (z : X) k, 0 < k → f^[N]^[k] z = z → ∃ n, 0 < n ∧ f^[n] z = z := fun z k hk hz ↦
    ⟨N * k, Nat.mul_pos hN hk, by rw [Function.iterate_mul]; exact hz⟩
  have hqj : ∀ j, f^[N] (f^[j] q) = f^[j] q := fun j ↦ by
    rw [← Function.iterate_add_apply, add_comm, Function.iterate_add_apply, hq]
  -- a neighbourhood of `γ s₀` which the images of a neighbourhood of `q` avoid
  obtain ⟨W, hW, ρ₁, hρ₁, hρ₁ρ, hWρ⟩ : ∃ W ∈ 𝓝 (γ s₀), ∃ ρ₁ > 0, ρ₁ ≤ ρ ∧
      ∀ w ∈ Near β ρ₁, ∀ j < N, f^[j] w ∉ W := by
    have h1 : ∀ j, γ s₀ ≠ f^[j] q := fun j h ↦ hper s₀ hs₀ N hN (by rw [h, hqj])
    choose A B hA hB hAx hBx hAB using fun j ↦ t2_separation (h1 j)
    have h2 : IsOpen (⋂ j ∈ Finset.range N, f^[j] ⁻¹' B j) :=
      isOpen_biInter_finset fun j _ ↦ (hB j).preimage (hf.iterate j)
    obtain ⟨e, he, h3⟩ := exists_near_subset β hcov h2 (mem_iInter₂.2 fun j _ ↦ hBx j)
    refine ⟨⋂ j ∈ Finset.range N, A j,
      (Filter.biInter_finset_mem _).2 fun j _ ↦ (hA j).mem_nhds (hAx j), min e ρ,
      lt_min he hρ, min_le_right _ _, fun w hw j hj hjW ↦ ?_⟩
    have hj' := Finset.mem_range.2 hj
    exact disjoint_left.1 (hAB j) (mem_iInter₂.1 hjW j hj')
      (mem_iInter₂.1 (h3 fun i ↦ (hw i).trans_le (min_le_left _ _)) j hj')
  obtain ⟨δ, hδ, hclimb⟩ := exists_climb β hℓ hcov hdis hg hq hρ₁
  obtain ⟨t, ht0, ht⟩ : ∃ t, 0 < t ∧ ∀ k, t ≤ k →
      f^[N]^[k] (γ s₀) ∈ Near β δ ∧ f^[N]^[k] (γ s₀) ∈ Near β ρ := by
    obtain ⟨t, ht⟩ := eventually_atTop.1 (hconv
      (((isOpen_near β δ).inter (isOpen_near β ρ)).mem_nhds
        ⟨mem_near β hℓ hδ, mem_near β hℓ hρ⟩))
    exact ⟨t + 1, t.succ_pos, fun k hk ↦ ht k (t.le_succ.trans hk)⟩
  obtain ⟨U₁, hU₁, hearly⟩ := exists_no_early_return hf (hper s₀ hs₀) (N * t)
  obtain ⟨U₂, hU₂, hsweep⟩ := eventually_mem_or (D := fun k : ι × Fin N ↦ sweep f N (β k.1) ρ k.2)
    (x := γ s₀) fun k ↦ hD k.1 k.2 k.2.isLt
  obtain ⟨η, hη, hηr, hηU⟩ : ∃ η > 0, η ≤ r ∧ ∀ s ∈ Metric.ball s₀ η, γ s ∈ U₂ := by
    obtain ⟨e, he, h1⟩ := Metric.mem_nhds_iff.1 (hγ.continuousAt.preimage_mem_nhds hU₂)
    exact ⟨min e r, lt_min he hr, min_le_right _ _, fun s hs ↦
      h1 (Metric.ball_subset_ball (min_le_left _ _) hs)⟩
  have hball := Metric.ball_subset_ball hηr (x := s₀)
  have hU₃ : h ⁻¹' Metric.ball s₀ η ∈ 𝓝 (γ s₀) := by
    refine hh.continuousAt.preimage_mem_nhds ?_
    rw [hhγ s₀ hs₀]
    exact Metric.ball_mem_nhds s₀ hη
  have hU₄ : f^[N]^[t] ⁻¹' Near β δ ∈ 𝓝 (γ s₀) :=
    (hg.iterate t).continuousAt.preimage_mem_nhds ((isOpen_near β δ).mem_nhds (ht t le_rfl).1)
  refine ⟨W ∩ U₁ ∩ U₂ ∩ h ⁻¹' Metric.ball s₀ η ∩ f^[N]^[t] ⁻¹' Near β δ,
    inter_mem (inter_mem (inter_mem (inter_mem hW hU₁) hU₂) hU₃) hU₄, ?_⟩
  rintro y ⟨⟨⟨⟨-, hy₁⟩, -⟩, hy₃⟩, hy₄⟩ n hn ⟨⟨⟨⟨hnW, hn₁⟩, hn₂⟩, hn₃⟩, -⟩
  have hnt : N * t < n := by
    by_contra hcon
    exact hearly y hy₁ n hn (not_lt.1 hcon) hn₁
  -- write `n = N * (t + m) + j`
  obtain ⟨m, j, hj, hnm⟩ : ∃ m j, j < N ∧ n = j + N * (t + m) := by
    refine ⟨(n - N * t) / N, (n - N * t) % N, Nat.mod_lt _ hN, ?_⟩
    have h1 := Nat.mod_add_div (n - N * t) N
    rw [mul_add]
    omega
  let z : ℕ → X := fun i ↦ f^[N]^[t + i] y
  have hz : ∀ i, z (i + 1) = f^[N] (z i) := fun i ↦ Function.iterate_succ_apply' _ _ _
  have hzadd : ∀ i k, z (i + k) = f^[N]^[k] (z i) := fun i k ↦ by
    change f^[N]^[t + (i + k)] y = f^[N]^[k] (f^[N]^[t + i] y)
    rw [← Function.iterate_add_apply, show k + (t + i) = t + (i + k) by omega]
  have hnz : f^[n] y = f^[j] (z m) := by
    rw [hnm, Function.iterate_add_apply, Function.iterate_mul]
  have hzm : ∃ i, z i ∉ Near β ρ₁ := ⟨m, fun h1 ↦ hWρ _ h1 j hj (hnz ▸ hnW)⟩
  classical
  let n' := Nat.find hzm
  have hn'm : n' ≤ m := Nat.find_min' hzm fun h1 ↦ hWρ _ h1 j hj (hnz ▸ hnW)
  obtain ⟨a, b, σ, hab, hbn, ha0, hclb⟩ := hclimb z n' hz hy₄ (Nat.find_spec hzm)
  have haρ : z a ∈ Near β ρ₁ := not_not.1 (Nat.find_min hzm (hab.trans_le hbn))
  let c := b - a
  have hc : 0 < c := Nat.sub_pos_of_lt hab
  let G : X → X := f^[N]^[c]
  have hG : Continuous G := hg.iterate c
  have hGq : G q = q := Function.iterate_fixed hq c
  have hsa : (β σ).h (z a) ∈ Ioc 0 ρ := ⟨ha0, (haρ σ).le.trans hρ₁ρ⟩
  have hza : z a = (β σ).b ((β σ).h (z a)) := (β σ).fib _ ha0 (hsa.2.trans_lt hρℓ) _ rfl
  have hexp : ∀ s ∈ Ioc 0 ρ, s < (β σ).h (G ((β σ).b s)) := by
    intro s hs
    refine moves_same_side hg (β σ).cont (β σ).contb isPreconnected_Ioc
      (fun s hs ↦ (β σ).fib s hs.1 (hs.2.trans_lt hρℓ))
      (fun s hs k hk hk2 ↦ ?_) hc hsa hs ?_
    · obtain ⟨i, hi, hi2⟩ := hgper _ k hk hk2
      exact hρP σ s hs i hi hi2
    · rw [← hza, ← hzadd, Nat.add_sub_cancel' hab.le]
      exact hclb
  -- the orbit of `γ s₀` is not in the branch `σ`
  have hx0 : (β σ).h (f^[N]^[t + a] (γ s₀)) = 0 := by
    by_contra hne
    have h1 := lt_of_le_of_ne ((β σ).nonneg _) (Ne.symm hne)
    have h2 : (β σ).h (f^[N]^[t + a] (γ s₀)) ≤ ρ := ((ht (t + a) (by omega)).2 σ).le
    obtain ⟨e, he⟩ := exists_escape (β σ) hG hρℓ hexp ⟨h1, h2⟩
    rw [← (β σ).fib _ h1 (h2.trans_lt hρℓ) _ rfl, ← Function.iterate_mul,
      ← Function.iterate_add_apply] at he
    exact absurd ((ht (c * e + (t + a)) (by omega)).2 σ) he.not_gt
  -- the arc from `γ s₀` to `y`
  let lo := min s₀ (h y)
  let hi := max s₀ (h y)
  have hs₀η : s₀ ∈ Metric.ball s₀ η := Metric.mem_ball_self hη
  have hIcc : Icc lo hi ⊆ Metric.ball s₀ η := by
    rw [Real.ball_eq_Ioo] at hs₀η hy₃ ⊢
    exact fun s hs ↦ ⟨(lt_min hs₀η.1 hy₃.1).trans_le hs.1, hs.2.trans_lt (max_lt hs₀η.2 hy₃.2)⟩
  have hlohi : lo ≤ hi := min_le_max
  let A : Set X := γ '' Icc lo hi
  have hA : IsPreconnected A := isPreconnected_Icc.image _ hγ.continuousOn
  have hxA : γ s₀ ∈ A := ⟨s₀, ⟨min_le_left _ _, le_max_left _ _⟩, rfl⟩
  have hyA : y ∈ A := ⟨h y, ⟨min_le_right _ _, le_max_right _ _⟩,
    (hfib _ (hball hy₃) y rfl).symm⟩
  have hZ : IsPreconnected (f^[N]^[t + a] '' A) := hA.image _ (hg.iterate _).continuousOn
  have hqZ : q ∈ f^[N]^[t + a] '' A :=
    (β σ).mem_of_connected hZ (mem_image_of_mem _ hxA) (mem_image_of_mem _ hyA) hx0 ha0
  obtain ⟨e, he⟩ := exists_escape (β σ) hG hρℓ hexp hsa
  rw [← hza] at he
  have harc : (β σ).b '' Icc 0 ρ ⊆ G^[e] '' (f^[N]^[t + a] '' A) :=
    (β σ).arc_subset (hZ.image _ (hG.iterate e).continuousOn)
      ⟨q, hqZ, Function.iterate_fixed hGq e⟩ hρℓ
      (mem_image_of_mem _ (mem_image_of_mem _ hyA)) he.le
  -- the ball around `γ s₀` is contained in the swept out set
  have hDy : f^[n] y ∈ sweep f N (β σ) ρ j := by
    refine mem_iUnion.2 ⟨m - a, z a, ⟨_, ⟨hsa.1.le, hsa.2⟩, hza.symm⟩, ?_⟩
    rw [hnz, Function.iterate_add_apply, mul_comm, Function.iterate_mul, ← hzadd,
      Nat.add_sub_cancel' ((hab.le.trans hbn).trans hn'm)]
  have hU₂D : U₂ ⊆ sweep f N (β σ) ρ j := hsweep (σ, ⟨j, hj⟩) _ hn₂ hDy
  have hκ : h (f^[j] q) ∉ Metric.ball s₀ η := fun h1 ↦
    hper _ (hball h1) N hN (by rw [← hfib _ (hball h1) _ rfl, hqj])
  obtain ⟨i, hi⟩ : ∃ i, A ⊆ f^[j + i * N] '' ((β σ).b '' Icc 0 ρ) := by
    have hlo' : lo ∈ Icc lo hi := ⟨le_rfl, hlohi⟩
    have hhi' : hi ∈ Icc lo hi := ⟨hlohi, le_rfl⟩
    rcases lt_or_ge (h (f^[j] q)) lo with h1 | h1
    · obtain ⟨i, hi⟩ := mem_iUnion.1 (hU₂D (hηU hi (hIcc hhi')))
      refine ⟨i, ?_⟩
      rintro _ ⟨s, hs, rfl⟩
      obtain ⟨w, hw, hws⟩ := (isPreconnected_piece hf N (β σ) ρ j i).intermediate_value
        (mem_piece hq (β σ) hρ.le j i) hi hh.continuousOn
        ⟨h1.le.trans hs.1, hs.2.trans (hhγ _ (hball (hIcc hhi'))).ge⟩
      exact hfib s (hball (hIcc hs)) w hws ▸ hw
    · have h2 : hi < h (f^[j] q) := by
        by_contra h2
        exact hκ (hIcc ⟨h1, not_lt.1 h2⟩)
      obtain ⟨i, hi⟩ := mem_iUnion.1 (hU₂D (hηU lo (hIcc hlo')))
      refine ⟨i, ?_⟩
      rintro _ ⟨s, hs, rfl⟩
      obtain ⟨w, hw, hws⟩ := (isPreconnected_piece hf N (β σ) ρ j i).intermediate_value
        hi (mem_piece hq (β σ) hρ.le j i) hh.continuousOn
        ⟨(hhγ _ (hball (hIcc hlo'))).le.trans hs.1, hs.2.trans h2.le⟩
      exact hfib s (hball (hIcc hs)) w hws ▸ hw
  -- so an iterate of `f` covers the arc
  let M := j + i * N + (N * (c * e) + N * (t + a))
  have hM : 0 < M := Nat.add_pos_right _ (Nat.add_pos_right _ (Nat.mul_pos hN (by omega)))
  have hcover : A ⊆ f^[M] '' A := by
    refine hi.trans ((image_mono harc).trans ?_)
    rintro _ ⟨_, ⟨_, ⟨w, hw, rfl⟩, rfl⟩, rfl⟩
    refine ⟨w, hw, ?_⟩
    rw [Function.iterate_add_apply f (j + i * N), Function.iterate_add_apply f (N * (c * e)),
      Function.iterate_mul f N, Function.iterate_mul f N, Function.iterate_mul f^[N] c]
  obtain ⟨s, hs, hs2⟩ := exists_fixed_of_cover (hf.iterate M) hh hγ hlohi
    (fun s hs ↦ hhγ s (hball (hIcc hs))) (fun s hs ↦ hfib s (hball (hIcc hs))) hcover
  exact hper s (hball (hIcc hs)) M hM hs2

end TopologyByExample.OpenProblems.Resolved.TreeMaps
