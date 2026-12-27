/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RetractionSteps

/-!
# Finiteness along a chain from a separating map into `c₀`

Let `C` be a chain of a system on a compact Hausdorff space `X`, and let `f` be a family of
continuous functions which is `c₀` at each point and separates `u` from the value at `u` of the
retraction for `L β`, if these points are different. For a function `g` living on step `α` of the
chain and `ε > 0` there are a finite set `F` and a number `m` such that for all `β ≤ α` and all `u`
with `|g u| ≥ ε` some function `f γ`, `γ ∈ F`, varies by more than `1 / (m + 1)` between `u` and the
value of the retraction. If `m` and the size of `F` are constant, then at each point only finitely
many steps have a function `g` of absolute value at least `ε`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Retractions

namespace System

variable {X : Type} [TopologicalSpace X] [CompactSpace X] {𝒮 : System X} {A : Set X}

/-- The finite set and the number for one function. -/
theorem Chain.exists_finite_separators (C : 𝒮.Chain A) {Δ : Type} {f : Δ → X → ℝ}
    (hf : ∀ γ, Continuous (f γ))
    (hsep : ∀ β u, 𝒮.ret (C.L β) u ≠ u → ∃ γ, f γ (𝒮.ret (C.L β) u) ≠ f γ u)
    {α : C.I} {g : X → ℝ} (hg : Continuous g) (hgL : ∀ x, g (𝒮.ret (C.L α) x) = 0)
    {ε : ℝ} (hε : 0 < ε) : ∃ (m : ℕ) (F : Finset Δ), ∀ β ≤ α, ∀ u, ε ≤ |g u| →
      ∃ γ ∈ F, 1 / ((m : ℝ) + 1) < |f γ u - f γ (𝒮.ret (C.L β) u)| := by
  classical
  by_contra hcon
  push Not at hcon
  choose β hβ u hu hne using hcon
  let 𝒲 : Ultrafilter (ℕ × Finset Δ) := Ultrafilter.of atTop
  have h𝒲 : (𝒲 : Filter (ℕ × Finset Δ)) ≤ atTop := Ultrafilter.of_le atTop
  let U : ℕ × Finset Δ → X := fun p ↦ u p.1 p.2
  let B : ℕ × Finset Δ → C.I := fun p ↦ β p.1 p.2
  let V : ℕ × Finset Δ → X := fun p ↦ 𝒮.ret (C.L (B p)) (U p)
  have hlim (h : ℕ × Finset Δ → X) : ∃ z, Tendsto h 𝒲 (𝓝 z) := by
    obtain ⟨z, -, hz⟩ := isCompact_univ.ultrafilter_le_nhds (𝒲.map h) (by simp)
    exact ⟨z, hz⟩
  obtain ⟨z, hz⟩ := hlim U
  obtain ⟨v, hv⟩ := hlim V
  have hne' : {b | ∀ᶠ p in 𝒲, B p ≤ b}.Nonempty := ⟨α, Eventually.of_forall fun p ↦ hβ p.1 p.2⟩
  let b := wellFounded_lt.min _ hne'
  have hb : ∀ᶠ p in 𝒲, B p ≤ b := wellFounded_lt.min_mem _ hne'
  have hb' (j : C.I) (hj : j < b) : ∀ᶠ p in 𝒲, j < B p := by
    have h1 : ¬ ∀ᶠ p in 𝒲, B p ≤ j := fun h ↦
      wellFounded_lt.not_lt_min {b | ∀ᶠ p in 𝒲, B p ≤ b} h hj
    simpa only [not_le] using Ultrafilter.eventually_not.2 h1
  have hbα : b ≤ α := not_lt.1 (wellFounded_lt.not_lt_min
    {b | ∀ᶠ p in 𝒲, B p ≤ b} (Eventually.of_forall fun p ↦ hβ p.1 p.2))
  have hvb : 𝒮.ret (C.L b) z = v := by
    refine ret_eq (C.closed_L b) ?_ fun t ht ↦ ?_
    · refine isClosed_closure.mem_of_tendsto hv (hb.mono fun p hp ↦ ?_)
      exact closure_mono (C.L_mono hp) (ret_mem (C.closed_L _) _)
    · have h1 : ∀ᶠ p in 𝒲, (𝒮.supp t : Set X) ⊆ C.L (B p) := by
        rcases C.subset_L b _ ht with h | ⟨j, hj, h⟩
        · exact Eventually.of_forall fun p ↦ h.trans (C.Z_subset_L _)
        · exact (hb' j hj).mono fun p hp ↦ h.trans (C.R_subset_L hp)
      have h2 : Tendsto (fun p ↦ 𝒮.fn t (V p)) 𝒲 (𝓝 (𝒮.fn t v)) :=
        ((𝒮.continuous_fn t).tendsto v).comp hv
      have h3 : Tendsto (fun p ↦ 𝒮.fn t (V p)) 𝒲 (𝓝 (𝒮.fn t z)) :=
        (((𝒮.continuous_fn t).tendsto z).comp hz).congr'
          (h1.mono fun p hp ↦ (fn_ret (C.closed_L _) hp _).symm)
      exact tendsto_nhds_unique h2 h3
  have hgz : ε ≤ |g z| := ge_of_tendsto (((hg.abs).tendsto z).comp hz)
    (Eventually.of_forall fun p ↦ hu p.1 p.2)
  have hgv : g v = 0 := by
    have h1 : 𝒮.ret (C.L α) v = v := by
      rw [← hvb]
      exact ret_ret_of_superset (C.closed_L b) (C.closed_L α) (C.L_mono hbα) z
    rw [← h1, hgL]
  have hzv : 𝒮.ret (C.L b) z ≠ z := by
    rw [hvb]
    rintro rfl
    rw [hgv, abs_zero] at hgz
    exact absurd hgz (not_le.2 hε)
  obtain ⟨γ, hγ⟩ := hsep b z hzv
  rw [hvb] at hγ
  obtain ⟨m, hm⟩ := exists_nat_one_div_lt (abs_pos.2 (sub_ne_zero.2 hγ.symm))
  have h4 : Tendsto (fun p ↦ |f γ (U p) - f γ (V p)|) 𝒲 (𝓝 |f γ z - f γ v|) :=
    ((((hf γ).tendsto z).comp hz).sub (((hf γ).tendsto v).comp hv)).abs
  obtain ⟨p, hp, hpm⟩ := ((h4.eventually_const_lt hm).and
    (h𝒲 (eventually_ge_atTop (m, {γ})))).exists
  have h5 := hne p.1 p.2 γ (hpm.2 (Finset.mem_singleton_self γ))
  have h6 : 1 / ((p.1 : ℝ) + 1) ≤ 1 / ((m : ℝ) + 1) := Nat.one_div_le_one_div hpm.1
  exact absurd (hp.trans_le (h5.trans h6)) (lt_irrefl _)

/-- Finiteness for functions `g γ`, each living on one step of the chain, if the numbers `m` and
the sizes of the finite sets are constant. -/
theorem Chain.finite_steps_of_separators (C : 𝒮.Chain A) {Δ Γ : Type} {f : Δ → X → ℝ}
    (hf : ∀ γ, Continuous (f γ)) (hc₀ : ∀ x, ∀ ε > 0, {γ | ε ≤ |f γ x|}.Finite)
    {a : Γ → C.I} {g : Γ → X → ℝ} (hgR : ∀ γ x, g γ (𝒮.ret (C.R (a γ)) x) = g γ x)
    {ε : ℝ} {m k : ℕ} {F : Γ → Fin k → Δ}
    (hF : ∀ i, ∀ β ≤ a i, ∀ u, ε ≤ |g i u| →
      ∃ r, 1 / ((m : ℝ) + 1) < |f (F i r) u - f (F i r) (𝒮.ret (C.L β) u)|) (x : X) :
    (a '' {γ | ε ≤ |g γ x|}).Finite := by
  classical
  by_contra hinf
  obtain ⟨α, hα, hmem⟩ := exists_strictMono_of_infinite hinf
  choose s hs hsα using hmem
  let 𝒰 : Ultrafilter ℕ := hyperfilter ℕ
  let M : ℕ → Set X := fun m ↦ C.L (α m)
  have hM (m : ℕ) : 𝒮.Closed (M m) := C.closed_L _
  have hMmono : Monotone M := C.L_mono.comp hα.monotone
  have hU : 𝒮.Closed (⋃ m, M m) := 𝒮.closed_iUnion hM hMmono.directed_le
  let z := 𝒮.ret (⋃ m, M m) x
  let y : ℕ → X := fun j ↦ 𝒮.ret (M j) x
  have hδ : (0 : ℝ) < 1 / ((m : ℝ) + 1) := by positivity
  set δ : ℝ := 1 / ((m : ℝ) + 1) with hδdef
  have hgz (i : ℕ) : g (s i) z = g (s i) x := by
    have hR : C.R (α i) ⊆ ⋃ m, M m :=
      (C.R_subset_L (hα i.lt_succ_self)).trans (subset_iUnion M (i + 1))
    rw [← hgR, hsα, ret_ret_of_subset (C.closed_R _) hU hR, ← hsα, hgR]
  let E : ℕ → Set Δ := fun j ↦ {γ | δ < |f γ z - f γ (y j)|}
  have hE (j : ℕ) : (E j).Finite := by
    refine ((hc₀ z (δ / 2) (half_pos hδ)).union (hc₀ (y j) (δ / 2) (half_pos hδ))).subset
      fun γ hγ ↦ ?_
    by_contra hcon
    simp only [mem_union, mem_ofPred_eq, not_or, not_le] at hcon
    have h1 : δ < |f γ z - f γ (y j)| := hγ
    have h2 := abs_sub (f γ z) (f γ (y j))
    linarith [hcon.1, hcon.2]
  have hFE (j : ℕ) : ∀ᶠ i in 𝒰, ∃ r, F (s i) r ∈ E j := by
    have hge : ∀ᶠ i in 𝒰, j ≤ i := by
      have h : ∀ᶠ i in (atTop : Filter ℕ), j ≤ i := eventually_ge_atTop j
      rw [← Nat.cofinite_eq_atTop] at h
      exact hyperfilter_le_cofinite h
    refine hge.mono fun i hi ↦ ?_
    obtain ⟨r, hr⟩ := hF (s i) (α j) (by rw [hsα]; exact hα.monotone hi) z (by
      rw [hgz]
      exact hs i)
    refine ⟨r, ?_⟩
    have h1 : 𝒮.ret (C.L (α j)) z = y j := ret_ret_of_subset (hM j) hU (subset_iUnion M j) x
    rw [h1] at hr
    exact hr
  have hlim (j : ℕ) : ∃ r : Fin k, ∃ γ ∈ E j, ∀ᶠ i in 𝒰, F (s i) r = γ := by
    obtain ⟨r, hr⟩ := Ultrafilter.eventually_exists_iff.1 (hFE j)
    obtain ⟨γ, hγ, h⟩ := (Ultrafilter.eventually_exists_mem_iff (hE j)).1
      (hr.mono fun i hi ↦ (⟨F (s i) r, hi, rfl⟩ : ∃ γ ∈ E j, F (s i) r = γ))
    exact ⟨r, γ, hγ, h⟩
  let G : Set Δ := {γ | ∃ r, ∀ᶠ i in 𝒰, F (s i) r = γ}
  have hG : G.Finite := by
    have h1 : G ⊆ ⋃ r : Fin k, {γ | ∀ᶠ i in 𝒰, F (s i) r = γ} := fun γ ⟨r, hr⟩ ↦
      mem_iUnion.2 ⟨r, hr⟩
    refine (finite_iUnion fun r ↦ Set.Subsingleton.finite fun γ hγ γ' hγ' ↦ ?_).subset h1
    obtain ⟨i, hi, hi'⟩ := (hγ.and hγ').exists
    exact hi.symm.trans hi'
  let O : Set X := ⋂ γ ∈ G, {w | |f γ z - f γ w| < δ}
  have hO : IsOpen O := hG.isOpen_biInter fun γ _ ↦
    isOpen_lt ((continuous_const.sub (hf γ)).abs) continuous_const
  have hzO : z ∈ O := mem_iInter₂.2 fun γ _ ↦ by simpa using hδ
  obtain ⟨j, -, hj⟩ := exists_ret_mem hM hMmono x hO hzO 0
  obtain ⟨r, γ, hγ, hr⟩ := hlim j
  have h1 : |f γ z - f γ (y j)| < δ := mem_iInter₂.1 hj γ ⟨r, hr⟩
  exact absurd (h1.trans hγ) (lt_irrefl _)

end System

end TopologyByExample.OpenProblems.Resolved.Retractions

end
