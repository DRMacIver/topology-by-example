/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.RecentProgress3Part2
import Mathlib.Order.Filter.Ultrafilter.Defs

/-!
# Initially `ℵ₁`-compact paratopological groups under the continuum hypothesis

Under the continuum hypothesis every `T₁` paratopological group all of whose open covers of size at
most `ℵ₁` have finite subcovers is a topological group. This is the positive side of
M. Tkachenko, *Paratopological and semitopological groups versus topological groups*, Recent
Progress in General Topology III, Problem 3.7.

Fix a free ultrafilter `p` on the natural numbers. It has at most `𝔠 = ℵ₁` members, so every
sequence has a limit along `p`. Limits along `p` are multiplicative and the constant sequence `1`
has the only limit `1`, so limits of `xₙ` and of `xₙ⁻¹` are inverse to each other. If inversion
were discontinuous at `1`, there would be `uₙ` in smaller and smaller neighbourhoods `Oₙ` of `1`
with inverses outside a fixed neighbourhood; the limit `u` lies in `H = ⋂ Oₙ`, and `H` is closed
under inverses by a recurrence argument, which gives a contradiction.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal
open TopologyByExample.OpenProblems.RecentProgress3Part2

namespace TopologyByExample.OpenProblems.Resolved.InitiallyCompactParatop

variable {G : Type} [Group G] [TopologicalSpace G]

/-- Under CH every sequence in an initially `ℵ₁`-compact space converges along every ultrafilter
on the natural numbers. -/
theorem exists_tendsto {X : Type} [TopologicalSpace X] (hCH : 𝔠 = (ℵ₁ : Cardinal.{0}))
    (hX : IsInitiallyKappaCompact X ℵ₁) (p : Ultrafilter ℕ) (x : ℕ → X) :
    ∃ z, Tendsto x p (𝓝 z) := by
  by_contra! hcon
  let 𝒰 : Set (Set X) := range fun B : {B : Set ℕ // B ∈ p} ↦ (closure (x '' B.val))ᶜ
  obtain ⟨F, hF, hFu⟩ := hX 𝒰 (by rintro _ ⟨B, rfl⟩; exact isClosed_closure.isOpen_compl)
    (by
      refine eq_univ_of_forall fun z ↦ ?_
      obtain ⟨O, hO, hOp⟩ := not_tendsto_iff_exists_frequently_notMem.1 (hcon z)
      obtain ⟨V, hVO, hV, hzV⟩ := mem_nhds_iff.1 hO
      have hB : {n | x n ∉ O} ∈ p := Ultrafilter.frequently_iff_eventually.1 hOp
      refine ⟨_, ⟨⟨_, hB⟩, rfl⟩, fun hz ↦ ?_⟩
      obtain ⟨_, hy, n, hn, rfl⟩ := mem_closure_iff.1 hz V hV hzV
      exact hn (hVO hy))
    (mk_range_le.trans ((mk_subtype_le _).trans (by simp [← hCH])))
  have hmem : ∀ U ∈ F, {n | x n ∉ U} ∈ p := fun U hU ↦ by
    obtain ⟨B, rfl⟩ := hF hU
    exact mem_of_superset B.property fun n hn h ↦ h (subset_closure (mem_image_of_mem x hn))
  obtain ⟨n, hn⟩ := p.nonempty_of_mem ((biInter_finset_mem F).2 hmem)
  have : x n ∈ ⋃ U ∈ F, U := hFu ▸ mem_univ _
  obtain ⟨U, hU, hxU⟩ := mem_iUnion₂.1 this
  exact mem_iInter₂.1 hn U hU hxU

/-- Products of limits are limits of products in a paratopological group. -/
theorem tendsto_mul {ι : Type*} (hG : IsParatopologicalGroup G) {l : Filter ι} {x y : ι → G}
    {a b : G} (hx : Tendsto x l (𝓝 a)) (hy : Tendsto y l (𝓝 b)) :
    Tendsto (fun n ↦ x n * y n) l (𝓝 (a * b)) :=
  (hG.tendsto (a, b)).comp (hx.prodMk_nhds hy)

/-- Limits of `xₙ` and of `xₙ⁻¹` along an ultrafilter are inverse to each other. -/
theorem limit_inv [T1Space G] (hG : IsParatopologicalGroup G) {p : Ultrafilter ℕ} {x : ℕ → G}
    {z w : G} (hz : Tendsto x p (𝓝 z)) (hw : Tendsto (fun n ↦ (x n)⁻¹) p (𝓝 w)) : w = z⁻¹ := by
  have h := tendsto_mul hG hz hw
  simp only [mul_inv_cancel] at h
  exact eq_inv_of_mul_eq_one_right (tendsto_const_nhds_iff.1 h).symm

/-- Every neighbourhood of `1` contains the cube of one. -/
theorem exists_cube (hG : IsParatopologicalGroup G) {O : Set G} (hO : O ∈ 𝓝 (1 : G)) :
    ∃ V ∈ 𝓝 (1 : G), ∀ a ∈ V, ∀ b ∈ V, ∀ c ∈ V, a * b * c ∈ O := by
  have h : Tendsto (fun q : G × G × G ↦ q.1 * q.2.1 * q.2.2) (𝓝 (1, 1, 1)) (𝓝 1) := by
    have h1 := tendsto_mul hG (tendsto_mul hG (tendsto_fst (f := 𝓝 (1 : G))
      (g := 𝓝 ((1 : G), (1 : G)))) (tendsto_fst.comp tendsto_snd |>.mono_left
      (by rw [nhds_prod_eq]))) (tendsto_snd.comp tendsto_snd |>.mono_left
      (by rw [nhds_prod_eq] : 𝓝 (1 : G) ×ˢ 𝓝 ((1 : G), (1 : G)) ≤ 𝓝 1 ×ˢ (𝓝 1 ×ˢ 𝓝 1)))
    simpa [nhds_prod_eq] using h1
  have h2 := h hO
  rw [mem_map, nhds_prod_eq, nhds_prod_eq] at h2
  obtain ⟨A, hA, B, hB, hAB⟩ := mem_prod_iff.1 h2
  obtain ⟨C, hC, D, hD, hCD⟩ := mem_prod_iff.1 hB
  exact ⟨A ∩ (C ∩ D), inter_mem hA (inter_mem hC hD), fun a ha b hb c hc ↦
    hAB (mk_mem_prod ha.1 (hCD (mk_mem_prod hb.2.1 hc.2.2)))⟩

/-- **Under CH initially `ℵ₁`-compact `T₁` paratopological groups are topological groups.** -/
theorem isTopologicalGroup_of_ch [T1Space G] (hCH : 𝔠 = (ℵ₁ : Cardinal.{0}))
    (hG : IsParatopologicalGroup G) (hc : IsInitiallyKappaCompact G ℵ₁) :
    IsTopologicalGroup G := by
  let _ : ContinuousMul G := ⟨hG⟩
  let p : Ultrafilter ℕ := hyperfilter ℕ
  have hlim := exists_tendsto hCH hc p
  have hbig : ∀ k, {n | k ≤ n} ∈ p := fun k ↦
    (hyperfilter_le_cofinite (α := ℕ)) (by rw [Nat.cofinite_eq_atTop]; exact mem_atTop k)
  have hfreq : ∀ S ∈ p, ∀ k, ∃ n ∈ S, k ≤ n := fun S hS k ↦
    p.nonempty_of_mem (inter_mem hS (hbig k))
  have hinv : Tendsto (fun x : G ↦ x⁻¹) (𝓝 1) (𝓝 1) := by
    by_contra hcon
    obtain ⟨W', hW', hWf'⟩ := not_tendsto_iff_exists_frequently_notMem.1 hcon
    obtain ⟨W, hWW, hWo, hW1⟩ := mem_nhds_iff.1 hW'
    have hW : W ∈ 𝓝 (1 : G) := hWo.mem_nhds hW1
    have hWf := hWf'.mono fun a ha h ↦ ha (hWW h)
    choose! c hc1 hc2 using fun (O : Set G) (hO : O ∈ 𝓝 (1 : G)) ↦ exists_cube hG hO
    let O : ℕ → Set G := fun n ↦ Nat.rec W (fun _ V ↦ c V) n
    have hO : ∀ n, O n ∈ 𝓝 (1 : G) := fun n ↦ by
      induction n with
      | zero => exact hW
      | succ n ih => exact hc1 _ ih
    have hO3 : ∀ n, ∀ a ∈ O (n + 1), ∀ b ∈ O (n + 1), ∀ d ∈ O (n + 1), a * b * d ∈ O n :=
      fun n ↦ hc2 _ (hO n)
    have h1 : ∀ n, (1 : G) ∈ O n := fun n ↦ mem_of_mem_nhds (hO n)
    have hO2 : ∀ n, ∀ a ∈ O (n + 1), ∀ b ∈ O (n + 1), a * b ∈ O n := fun n a ha b hb ↦ by
      simpa using hO3 n a ha b hb 1 (h1 (n + 1))
    have hanti : Antitone O := antitone_nat_of_succ_le fun n a ha ↦ by
      simpa using hO2 n a ha 1 (h1 (n + 1))
    have hstep : ∀ h : G, (∀ n, h ∈ O n) → ∀ n, h⁻¹ ∈ O n := fun h hh k ↦ by
      have hpow : ∀ m n : ℕ, h ^ m ∈ O n := fun m ↦ by
        induction m with
        | zero => intro n; simpa using h1 n
        | succ m ih => intro n; rw [pow_succ]; exact hO2 n _ (ih (n + 1)) _ (hh (n + 1))
      obtain ⟨z, hz⟩ := hlim fun n ↦ h ^ n
      obtain ⟨w, hw⟩ := hlim fun n ↦ (h ^ n)⁻¹
      have hwz := limit_inv hG hz hw
      have e1 : ∀ᶠ n in p, z⁻¹ * h ^ n ∈ O (k + 1) := by
        have := tendsto_mul hG (tendsto_const_nhds (x := z⁻¹)) hz
        rw [inv_mul_cancel] at this
        exact this (hO (k + 1))
      have e2 : ∀ᶠ n in p, (h ^ n)⁻¹ * z ∈ O (k + 1) := by
        have := tendsto_mul hG hw (tendsto_const_nhds (x := z))
        rw [hwz, inv_mul_cancel] at this
        exact this (hO (k + 1))
      obtain ⟨n, ⟨hn1, -⟩, -⟩ := hfreq _ (inter_mem e1 e2) 0
      obtain ⟨m, ⟨-, hm⟩, hnm⟩ := hfreq _ (inter_mem e1 e2) (n + 1)
      have := hO3 k _ hm _ hn1 _ (hpow (m - n - 1) (k + 1))
      have e : (h ^ m)⁻¹ * z * (z⁻¹ * h ^ n) * h ^ (m - n - 1) = h⁻¹ := by
        have : h ^ m = h ^ n * h ^ (m - n - 1) * h := by
          rw [← pow_add, ← pow_succ]; congr 1; omega
        rw [this]
        have hcomm : h ^ (m - n - 1) * h ^ n = h ^ n * h ^ (m - n - 1) := by
          rw [← pow_add, ← pow_add, add_comm]
        have hc' : h * (h ^ n * h ^ (m - n - 1)) = h ^ n * h ^ (m - n - 1) * h := by
          rw [← pow_add, ← pow_succ, ← pow_succ']
        rw [← hc']; group
      rwa [e] at this
    choose u hu huW using fun n ↦ (hWf.and_eventually (hO n)).exists.imp fun a ha ↦ ha.symm
    obtain ⟨a, ha⟩ := hlim u
    obtain ⟨y, hy⟩ := hlim fun n ↦ (u n)⁻¹
    have hya := limit_inv hG ha hy
    have haH : ∀ k, a ∈ O k := fun k ↦ by
      have e1 : ∀ᶠ n in p, a * (u n)⁻¹ ∈ O (k + 1) := by
        have := tendsto_mul hG (tendsto_const_nhds (x := a)) hy
        rw [hya, mul_inv_cancel] at this
        exact this (hO (k + 1))
      obtain ⟨n, hn, hkn⟩ := hfreq _ e1 (k + 1)
      simpa using hO2 k _ hn _ (hanti hkn (hu n))
    have hyW : W ∈ 𝓝 y := hWo.mem_nhds (hya ▸ hstep a haH 0)
    obtain ⟨n, hn, -⟩ := hfreq _ (hy hyW) 0
    exact huW n hn
  refine { continuous_mul := hG, continuous_inv := continuous_iff_continuousAt.2 fun x ↦ ?_ }
  have h1 : Tendsto (fun y : G ↦ x⁻¹ * y) (𝓝 x) (𝓝 1) := by
    simpa using tendsto_mul hG (tendsto_const_nhds (x := x⁻¹)) (tendsto_id (x := 𝓝 x))
  simpa [ContinuousAt] using
    tendsto_mul hG (hinv.comp h1) (tendsto_const_nhds (x := x⁻¹))

/-- TBE-OP-2871 under the continuum hypothesis. -/
theorem op2871_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    TkachenkoHausdorffInitiallyAlephOneCompactParatopIsTopGroup :=
  fun _ _ _ hG _ hc ↦ isTopologicalGroup_of_ch hCH hG hc

/-- TBE-OP-3305 under the continuum hypothesis. -/
theorem op3305_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) :
    TkachenkoT1InitiallyAlephOneCompactParatopIsTopGroup :=
  fun _ _ _ hG _ hc ↦ isTopologicalGroup_of_ch hCH hG hc

end TopologyByExample.OpenProblems.Resolved.InitiallyCompactParatop
