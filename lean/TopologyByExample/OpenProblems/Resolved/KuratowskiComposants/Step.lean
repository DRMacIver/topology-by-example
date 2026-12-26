/-
Copyright (c) 2026 Conrad Conrad. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Conrad Conrad
-/
module

public import TopologyByExample.OpenProblems.Resolved.KuratowskiComposants.Walk
import Mathlib.Tactic.LinearCombination


/-!
# The extension lemma

One step of the construction, stated abstractly.  At level `n` we are given, for `j ≤ n`,
closed sets `F j ⊆ [0,1]` (the points whose itinerary avoids the marked set above level `j`)
and maps `q j` (the projection to level `j`), satisfying

* `hInv`: every point of `F j` lies in an interval inside `F j` which `q j` maps onto `[0,1]`;
* `hSep`: two points outside `F j` with different `q j`-values span an interval which
  `q j` maps onto `[0,1]`.

For any `x ∈ [0,1]` we produce a new bonding map `f`, equal to `x` outside `[1/4, 3/4]`,
such that both properties persist for the sets `[1/4,3/4] ∩ f ⁻¹' (F j)` and maps `q j ∘ f`.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Conrad Conrad.
-/

@[expose] public section


open Set

namespace TopologyByExample.OpenProblems.Resolved.KuratowskiComposants

/-- The maximal interval around `x` inside a closed bounded set `F`. -/
lemma exists_maximal_interval {F : Set ℝ} (hF : IsClosed F) (hFI : F ⊆ Icc 0 1) {x : ℝ}
    (hx : x ∈ F) :
    ∃ a b, a ≤ x ∧ x ≤ b ∧ Icc a b ⊆ F ∧
      ∀ c d z, Icc c d ⊆ F → z ∈ Icc c d → z ∈ Icc a b → Icc c d ⊆ Icc a b := by
  set C := connectedComponentIn F x with hCdef
  have hxC : x ∈ C := mem_connectedComponentIn hx
  have hCF : C ⊆ F := connectedComponentIn_subset F x
  have hCconn : IsConnected C := isConnected_connectedComponentIn_iff.mpr hx
  have hCcl : IsClosed C := by
    have : closure C ⊆ C := hCconn.isPreconnected.closure.subset_connectedComponentIn
      (subset_closure hxC) (closure_minimal hCF hF)
    exact closure_subset_iff_isClosed.mp this
  have hbb : BddBelow C := (bddBelow_Icc : BddBelow (Icc (0 : ℝ) 1)).mono (hCF.trans hFI)
  have hba : BddAbove C := (bddAbove_Icc : BddAbove (Icc (0 : ℝ) 1)).mono (hCF.trans hFI)
  have hC : C = Icc (sInf C) (sSup C) :=
    eq_Icc_csInf_csSup_of_connected_bdd_closed hCconn hbb hba hCcl
  have hx' : x ∈ Icc (sInf C) (sSup C) := hC ▸ hxC
  refine ⟨sInf C, sSup C, hx'.1, hx'.2, hC ▸ hCF, ?_⟩
  intro c d z hcd hz hzC
  rw [← hC] at hzC ⊢
  have : connectedComponentIn F x = connectedComponentIn F z := connectedComponentIn_eq hzC
  rw [hCdef, this]
  exact isPreconnected_Icc.subset_connectedComponentIn hz hcd

/-- The maximal intervals `[a, b]` around `x` in each `F k` (degenerate if `x ∉ F k`). -/
lemma exists_intervals (n : ℕ) (F : ℕ → Set ℝ) (hFcl : ∀ j, j ≤ n → IsClosed (F j))
    (hFI : ∀ j, j ≤ n → F j ⊆ Icc 0 1) (x : ℝ) :
    ∀ k, ∃ a b : ℝ, k ≤ n → (a ≤ x ∧ x ≤ b ∧ (x ∈ F k → Icc a b ⊆ F k) ∧
      (x ∉ F k → a = x ∧ b = x) ∧
      ∀ c d z, Icc c d ⊆ F k → z ∈ Icc c d → z ∈ Icc a b → Icc c d ⊆ Icc a b) := by
  intro k
  by_cases hk : k ≤ n
  · by_cases hxk : x ∈ F k
    · obtain ⟨a, b, h1, h2, h3, h4⟩ := exists_maximal_interval (hFcl k hk) (hFI k hk) hxk
      exact ⟨a, b, fun _ => ⟨h1, h2, fun _ => h3, fun h => absurd hxk h, h4⟩⟩
    · refine ⟨x, x, fun _ => ⟨le_rfl, le_rfl, fun h => absurd h hxk, fun _ => ⟨rfl, rfl⟩, ?_⟩⟩
      intro c d z hcd hz hzx
      have : z = x := le_antisymm hzx.2 hzx.1
      exact absurd (hcd (this ▸ hz)) hxk
  · exact ⟨0, 0, fun h => absurd h hk⟩

/-- Existence of the walk used on the middle half of the new bonding map. -/
theorem walk_exists (n : ℕ) (F : ℕ → Set ℝ) (q : ℕ → ℝ → ℝ)
    (hFmono : ∀ j k, j ≤ k → k ≤ n → F j ⊆ F k)
    (hFn : F n = Icc 0 1)
    (hFcl : ∀ j, j ≤ n → IsClosed (F j))
    (hInv : ∀ j, j ≤ n → ∀ y ∈ F j, ∃ a b, a ≤ y ∧ y ≤ b ∧ Icc a b ⊆ F j ∧
      SurjOn (q j) (Icc a b) (Icc 0 1))
    (x : ℝ) (hx : x ∈ Icc (0 : ℝ) 1) :
    ∃ (N : ℕ) (γ : ℝ → ℝ), 0 < N ∧ Continuous γ ∧ (∀ t : ℝ, t ≤ 0 → γ t = x) ∧
      (∀ t : ℝ, t ≤ N → γ t ∈ Icc (0 : ℝ) 1) ∧ Icc (0 : ℝ) 1 ⊆ γ '' Icc 0 N ∧
      (∀ j, j ≤ n → x ∈ F j → ∀ t : ℝ, 0 ≤ t → t ≤ N → γ t ∉ F j →
        SurjOn (q j) (γ '' Icc 0 t) (Icc 0 1)) ∧
      (∀ j, j ≤ n → ∀ t : ℝ, 0 ≤ t → t ≤ N → γ t ∈ F j →
        ∃ a b, 0 ≤ a ∧ a ≤ t ∧ t ≤ b ∧ b ≤ N ∧ γ '' Icc a b ⊆ F j ∧
          SurjOn (q j) (γ '' Icc a b) (Icc 0 1)) := by
  have hG := exists_intervals n F hFcl (fun j hj => hFn ▸ hFmono j n hj le_rfl) x
  choose a b hab using hG
  have hax : ∀ k, k ≤ n → a k ≤ x := fun k hk => (hab k hk).1
  have hxb : ∀ k, k ≤ n → x ≤ b k := fun k hk => (hab k hk).2.1
  have hsub : ∀ k, k ≤ n → x ∈ F k → Icc (a k) (b k) ⊆ F k := fun k hk => (hab k hk).2.2.1
  have hdeg : ∀ k, k ≤ n → x ∉ F k → a k = x ∧ b k = x := fun k hk => (hab k hk).2.2.2.1
  have hmax : ∀ k, k ≤ n → ∀ c d z, Icc c d ⊆ F k → z ∈ Icc c d → z ∈ Icc (a k) (b k) →
      Icc c d ⊆ Icc (a k) (b k) := fun k hk => (hab k hk).2.2.2.2
  have hxG : ∀ k, k ≤ n → x ∈ Icc (a k) (b k) := fun k hk => ⟨hax k hk, hxb k hk⟩
  have hnest : ∀ k k', k ≤ k' → k' ≤ n → a k' ≤ a k ∧ b k ≤ b k' := by
    intro k k' hkk' hk'
    have hk : k ≤ n := hkk'.trans hk'
    by_cases hxk : x ∈ F k
    · have h := hmax k' hk' (a k) (b k) x ((hsub k hk hxk).trans (hFmono k k' hkk' hk'))
        (hxG k hk) (hxG k' hk')
      have hle : a k ≤ b k := (hax k hk).trans (hxb k hk)
      exact ⟨(h (left_mem_Icc.mpr hle)).1, (h (right_mem_Icc.mpr hle)).2⟩
    · obtain ⟨h1, h2⟩ := hdeg k hk hxk
      rw [h1, h2]
      exact ⟨hax k' hk', hxb k' hk'⟩
  have hxn : x ∈ F n := hFn ▸ hx
  have hn : a n = 0 ∧ b n = 1 := by
    have h1 := hmax n le_rfl 0 1 x hFn.ge hx (hxG n le_rfl)
    have h2 : Icc (a n) (b n) ⊆ Icc 0 1 := hFn ▸ hsub n le_rfl hxn
    have hle : a n ≤ b n := (hax n le_rfl).trans (hxb n le_rfl)
    have h01 : (0 : ℝ) ≤ 1 := zero_le_one
    exact ⟨le_antisymm (h1 (left_mem_Icc.mpr h01)).1 (h2 (left_mem_Icc.mpr hle)).1,
      le_antisymm (h2 (right_mem_Icc.mpr hle)).2 (h1 (right_mem_Icc.mpr h01)).2⟩
  have hfull : ∀ k, k ≤ n → x ∈ F k → SurjOn (q k) (Icc (a k) (b k)) (Icc 0 1) := by
    intro k hk hxk
    obtain ⟨c, d, hc, hd, hcd, hsurj⟩ := hInv k hk x hxk
    exact hsurj.mono (hmax k hk c d x hcd ⟨hc, hd⟩ (hxG k hk)) subset_rfl
  -- the vertices
  let V : ℕ → ℝ := fun i => if i = 0 then x else if i % 2 = 1 then a (i / 2) else b (i / 2 - 1)
  have hV0 : V 0 = x := by simp [V]
  have hVo : ∀ k, V (2 * k + 1) = a k := by
    intro k
    have h2 : (2 * k + 1) / 2 = k := by omega
    change (if 2 * k + 1 = 0 then x else if (2 * k + 1) % 2 = 1 then a ((2 * k + 1) / 2)
      else b ((2 * k + 1) / 2 - 1)) = a k
    rw [ite_eq_right (by omega), ite_eq_left (by omega), h2]
  have hVe : ∀ k, V (2 * k + 2) = b k := by
    intro k
    have h2 : (2 * k + 2) / 2 - 1 = k := by omega
    change (if 2 * k + 2 = 0 then x else if (2 * k + 2) % 2 = 1 then a ((2 * k + 2) / 2)
      else b ((2 * k + 2) / 2 - 1)) = b k
    rw [ite_eq_right (by omega), ite_eq_right (by omega), h2]
  have hVmem : ∀ k, k ≤ n → ∀ i, i ≤ 2 * k + 2 → V i ∈ Icc (a k) (b k) := by
    intro k hk i hi
    rcases Nat.even_or_odd' i with ⟨l, rfl | rfl⟩
    · rcases Nat.eq_zero_or_pos l with rfl | hl
      · rw [hV0]; exact hxG k hk
      · obtain ⟨l', rfl⟩ : ∃ l', l = l' + 1 := Nat.exists_eq_succ_of_ne_zero hl.ne'
        have hl'k : l' ≤ k := by omega
        rw [show 2 * (l' + 1) = 2 * l' + 2 by ring, hVe]
        exact ⟨(hax k hk).trans (hxb l' (hl'k.trans hk)), (hnest l' k hl'k hk).2⟩
    · have hlk : l ≤ k := by omega
      rw [hVo]
      exact ⟨(hnest l k hlk hk).1, (hax l (hlk.trans hk)).trans (hxb k hk)⟩
  set N : ℕ := 2 * n + 2 with hN
  set γ : ℝ → ℝ := walk V N with hγ
  have hcont : Continuous γ := continuous_walk V N
  have hhull : ∀ k, k ≤ n → ∀ t : ℝ, t ≤ 2 * k + 2 → γ t ∈ Icc (a k) (b k) := by
    intro k hk t ht
    exact walk_mem_hull V (m := 2 * k + 2) (by omega) (hVmem k hk) (by push_cast; exact ht)
  have hγo : ∀ k, k ≤ n → γ (2 * k + 1) = a k := by
    intro k hk
    have := walk_vertex V (N := N) (i := 2 * k + 1) (by omega)
    push_cast at this
    rw [hγ, this, hVo]
  have hγe : ∀ k, k ≤ n → γ (2 * k + 2) = b k := by
    intro k hk
    have := walk_vertex V (N := N) (i := 2 * k + 2) (by omega)
    push_cast at this
    rw [hγ, this, hVe]
  have hcover : ∀ k, k ≤ n → Icc (a k) (b k) ⊆ γ '' Icc (2 * k + 1 : ℝ) (2 * k + 2) := by
    intro k hk
    have := intermediate_value_Icc (show (2 * k + 1 : ℝ) ≤ 2 * k + 2 by linarith)
      (hcont.continuousOn (s := Icc (2 * k + 1 : ℝ) (2 * k + 2)))
    rwa [hγo k hk, hγe k hk] at this
  have hNr : (N : ℝ) = 2 * n + 2 := by rw [hN]; push_cast; ring
  refine ⟨N, γ, by omega, hcont, fun t ht => ?_, fun t ht => ?_, ?_, ?_, ?_⟩
  · rw [hγ, walk_nonpos V N t ht, hV0]
  · have := hhull n le_rfl t (by rw [← hNr]; exact ht)
    rwa [hn.1, hn.2] at this
  · have := hcover n le_rfl
    rw [hn.1, hn.2] at this
    refine this.trans (image_mono (Icc_subset_Icc ?_ ?_))
    · positivity
    · rw [hNr]
  · -- once the walk leaves `F j`, it has already covered the interval `[a j, b j]`
    intro j hj hxj t ht0 htN htF
    have hlt : (2 * j + 2 : ℝ) < t := by
      by_contra h
      exact htF (hsub j hj hxj (hhull j hj t (not_lt.mp h)))
    refine ((hfull j hj hxj).mono ((hcover j hj).trans (image_mono (Icc_subset_Icc ?_ ?_)))
      subset_rfl)
    · positivity
    · exact hlt.le
  · intro j hj t ht0 htN htF
    by_cases htj : t ≤ 2 * j + 2
    · by_cases hxj : x ∈ F j
      · have hjN : (2 * j + 2 : ℝ) ≤ N := by
          rw [hNr]; have : (j : ℝ) ≤ n := by exact_mod_cast hj
          linarith
        refine ⟨0, 2 * j + 2, le_rfl, ht0, htj, hjN, ?_, ?_⟩
        · rintro _ ⟨s, hs, rfl⟩
          exact hsub j hj hxj (hhull j hj s hs.2)
        · refine (hfull j hj hxj).mono ((hcover j hj).trans (image_mono (Icc_subset_Icc ?_ ?_)))
            subset_rfl
          · positivity
          · exact le_rfl
      · exfalso
        have h := hhull j hj t htj
        obtain ⟨h1, h2⟩ := hdeg j hj hxj
        rw [h1, h2] at h
        have : γ t = x := le_antisymm h.2 h.1
        exact hxj (this ▸ htF)
    · have htj' : (2 * j + 2 : ℝ) < t := not_le.mp htj
      have ht0' : (0 : ℝ) < t := lt_of_le_of_lt (by positivity) htj'
      obtain ⟨i, hiN, hit, hti⟩ := exists_lap ht0' htN
      have hij : 2 * j + 2 ≤ i := by
        have : (2 * j + 2 : ℝ) < i + 1 := lt_of_lt_of_le htj' hti
        have : 2 * j + 2 < i + 1 := by exact_mod_cast this
        omega
      obtain ⟨c, d, hc, hd, hcdF, hsurj⟩ := hInv j hj (γ t) htF
      have hcd : c ≤ d := hc.trans hd
      -- the lap `i` belongs to sweep `k > j`
      obtain ⟨k, hk⟩ := Nat.even_or_odd' i
      have hkn : k ≤ n := by omega
      have hjk : j < k := by omega
      have htk : t ≤ 2 * k + 2 := by
        have : ((i : ℕ) : ℝ) + 1 ≤ 2 * k + 2 := by
          have : i + 1 ≤ 2 * k + 2 := by omega
          exact_mod_cast this
        linarith
      have hyk : γ t ∈ Icc (a k) (b k) := hhull k hkn t htk
      have hcdk : Icc c d ⊆ Icc (a k) (b k) :=
        hmax k hkn c d (γ t) (hcdF.trans (hFmono j k hjk.le hkn)) ⟨hc, hd⟩ hyk
      have hack : a k ≤ c := (hcdk (left_mem_Icc.mpr hcd)).1
      have hdbk : d ≤ b k := (hcdk (right_mem_Icc.mpr hcd)).2
      have hrange : c ∈ uIcc (V i) (V (i + 1)) ∧ d ∈ uIcc (V i) (V (i + 1)) := by
        rcases hk with rfl | rfl
        · -- down lap, from `V (2k)` to `a k`
          have hVi1 : V (2 * k + 1) = a k := hVo k
          have hVi : V (2 * k) ∈ Icc (a k) (b k) := hVmem k hkn _ (by omega)
          have hyle : γ t ≤ V (2 * k) := by
            have := walk_lap V hiN hit hti
            rw [hγ, this, hVi1]
            have h1 : (0 : ℝ) ≤ t - (2 * k : ℕ) := by linarith
            nlinarith [mul_nonneg h1 (sub_nonneg.mpr hVi.1)]
          have hdle : d ≤ V (2 * k) := by
            by_contra hlt
            have hlt : V (2 * k) < d := not_le.mp hlt
            have heI : V (2 * k) ∈ Icc c d := ⟨hc.trans hyle, hlt.le⟩
            obtain ⟨k', rfl⟩ : ∃ k', k = k' + 1 := Nat.exists_eq_succ_of_ne_zero (by omega)
            have hk'n : k' ≤ n := by omega
            have hVe' : V (2 * (k' + 1)) = b k' := by
              rw [show 2 * (k' + 1) = 2 * k' + 2 by ring, hVe]
            have hle' : a k' ≤ b k' := (hax k' hk'n).trans (hxb k' hk'n)
            have := hmax k' hk'n c d (V (2 * (k' + 1)))
              (hcdF.trans (hFmono j k' (by omega) hk'n)) heI
              (by rw [hVe']; exact right_mem_Icc.mpr hle')
            have := (this (right_mem_Icc.mpr hcd)).2
            rw [hVe'] at hlt
            linarith
          rw [hVi1, uIcc_of_ge hVi.1]
          exact ⟨⟨hack, hcd.trans hdle⟩, ⟨hack.trans hcd, hdle⟩⟩
        · -- up lap, from `a k` to `b k`
          have hle' : a k ≤ b k := (hax k hkn).trans (hxb k hkn)
          rw [hVo, show 2 * k + 1 + 1 = 2 * k + 2 by ring, hVe, uIcc_of_le hle']
          exact ⟨⟨hack, hcd.trans hdbk⟩, ⟨hack.trans hcd, hdbk⟩⟩
      obtain ⟨u, v, hiu, hut, htv, hvi, himg, hcov⟩ :=
        lap_interval V hiN hit hti hc hd hrange.1 hrange.2
      have hvN : v ≤ N := by
        have : ((i : ℕ) : ℝ) + 1 ≤ N := by exact_mod_cast hiN
        linarith
      refine ⟨u, v, le_trans (Nat.cast_nonneg i) hiu, hut, htv, hvN, himg.trans hcdF,
        hsurj.mono hcov subset_rfl⟩

/-- The tent reparametrization of `[1/4, 3/4]` over `[0, N]`, traversed up and then down. -/
lemma reparam {N : ℕ} (hNpos : 0 < N) :
    ∃ (c : ℝ) (φ : ℝ → ℝ), 0 < c ∧ 4 * N * c = 1 ∧ Continuous φ ∧ (∀ s, φ s ≤ N) ∧
      (∀ s, s ≤ 1 / 4 ∨ 3 / 4 ≤ s → φ s ≤ 0) ∧ (∀ s ∈ Icc (1 / 4 : ℝ) (3 / 4), 0 ≤ φ s) ∧
      (∀ s, φ s ≤ N * (4 * s - 1)) ∧ (∀ s, φ s ≤ N * (3 - 4 * s)) ∧
      (∀ t : ℝ, 0 ≤ t → t ≤ N → φ (1 / 4 + c * t) = t) ∧
      (∀ t : ℝ, 0 ≤ t → t ≤ N → φ (3 / 4 - c * t) = t) ∧
      (∀ s, s ≤ 1 / 2 → s = 1 / 4 + c * φ s) ∧ (∀ s, 1 / 2 ≤ s → s = 3 / 4 - c * φ s) := by
  have hN0 : (0 : ℝ) < N := by exact_mod_cast hNpos
  set c : ℝ := 1 / (4 * N) with hcdef
  have hc0 : 0 < c := by positivity
  have hc : 4 * N * c = 1 := by rw [hcdef]; field_simp
  set φ : ℝ → ℝ := fun s => N * (1 - 4 * |s - 1 / 2|) with hφdef
  have hφcont : Continuous φ := by rw [hφdef]; fun_prop
  have hφle : ∀ s, φ s ≤ N := by
    intro s
    have := abs_nonneg (s - 1 / 2)
    simp only [hφdef]
    nlinarith
  have hφnonpos : ∀ s, s ≤ 1 / 4 ∨ 3 / 4 ≤ s → φ s ≤ 0 := by
    intro s hs
    have h : 1 / 4 ≤ |s - 1 / 2| := by
      rcases hs with hs | hs
      · rw [abs_of_nonpos (by linarith)]; linarith
      · rw [abs_of_nonneg (by linarith)]; linarith
    simp only [hφdef]
    nlinarith
  have hφnonneg : ∀ s, s ∈ Icc (1 / 4 : ℝ) (3 / 4) → 0 ≤ φ s := by
    intro s hs
    have h : |s - 1 / 2| ≤ 1 / 4 := by
      rw [abs_le]; constructor <;> linarith [hs.1, hs.2]
    simp only [hφdef]
    nlinarith
  -- upper bounds for `φ` used to locate preimages on either side
  have hφl' : ∀ s, φ s ≤ N * (4 * s - 1) := by
    intro s
    have := neg_abs_le (s - 1 / 2)
    simp only [hφdef]
    nlinarith
  have hφr' : ∀ s, φ s ≤ N * (3 - 4 * s) := by
    intro s
    have := le_abs_self (s - 1 / 2)
    simp only [hφdef]
    nlinarith
  have hφl : ∀ t : ℝ, 0 ≤ t → t ≤ N → φ (1 / 4 + c * t) = t := by
    intro t h0 h1
    have h2 : c * t ≤ 1 / 4 := by nlinarith
    have h3 : 0 ≤ c * t := by positivity
    simp only [hφdef]
    rw [abs_of_nonpos (by linarith)]
    linear_combination t * hc
  have hφr : ∀ t : ℝ, 0 ≤ t → t ≤ N → φ (3 / 4 - c * t) = t := by
    intro t h0 h1
    have h2 : c * t ≤ 1 / 4 := by nlinarith
    have h3 : 0 ≤ c * t := by positivity
    simp only [hφdef]
    rw [abs_of_nonneg (by linarith)]
    linear_combination t * hc
  refine ⟨c, φ, hc0, hc, hφcont, hφle, hφnonpos, hφnonneg, hφl', hφr', hφl, hφr, ?_, ?_⟩
  · intro s hs2
    simp only [hφdef]
    rw [abs_of_nonpos (by linarith)]
    linear_combination (-(4 * s - 1) / 4) * hc
  · intro s hs2
    simp only [hφdef]
    rw [abs_of_nonneg (by linarith)]
    linear_combination ((3 - 4 * s) / 4) * hc

/-- **Extension lemma.** -/
theorem step (n : ℕ) (F : ℕ → Set ℝ) (q : ℕ → ℝ → ℝ)
    (hFmono : ∀ j k, j ≤ k → k ≤ n → F j ⊆ F k)
    (hFn : F n = Icc 0 1)
    (hFcl : ∀ j, j ≤ n → IsClosed (F j))
    (hInv : ∀ j, j ≤ n → ∀ y ∈ F j, ∃ a b, a ≤ y ∧ y ≤ b ∧ Icc a b ⊆ F j ∧
      SurjOn (q j) (Icc a b) (Icc 0 1))
    (hSep : ∀ j, j ≤ n → ∀ u v, u ∈ Icc (0 : ℝ) 1 → v ∈ Icc (0 : ℝ) 1 → u ∉ F j → v ∉ F j →
      q j u ≠ q j v → SurjOn (q j) (uIcc u v) (Icc 0 1))
    (x : ℝ) (hx : x ∈ Icc (0 : ℝ) 1) :
    ∃ f : ℝ → ℝ, Continuous f ∧ (∀ s, f s ∈ Icc (0 : ℝ) 1) ∧
      SurjOn f (Icc (1 / 4) (3 / 4)) (Icc 0 1) ∧
      (∀ s, s ≤ 1 / 4 → f s = x) ∧ (∀ s, 3 / 4 ≤ s → f s = x) ∧
      (∀ j, j ≤ n → ∀ s ∈ Icc (1 / 4 : ℝ) (3 / 4), f s ∈ F j →
        ∃ a b, a ≤ s ∧ s ≤ b ∧ Icc a b ⊆ Icc (1 / 4) (3 / 4) ∩ f ⁻¹' (F j) ∧
          SurjOn (q j ∘ f) (Icc a b) (Icc 0 1)) ∧
      (∀ j, j ≤ n → ∀ u v, u ∉ Icc (1 / 4 : ℝ) (3 / 4) ∩ f ⁻¹' (F j) →
        v ∉ Icc (1 / 4 : ℝ) (3 / 4) ∩ f ⁻¹' (F j) → q j (f u) ≠ q j (f v) →
        SurjOn (q j ∘ f) (uIcc u v) (Icc 0 1)) := by
  obtain ⟨N, γ, hNpos, hcont, hγ0, hγI, hγsurj, hW2, hW3⟩ :=
    walk_exists n F q hFmono hFn hFcl hInv x hx
  obtain ⟨c, φ, hc0, hc, hφcont, hφle, hφnonpos, hφnonneg, hφl', hφr', hφl, hφr, hsφl, hsφr⟩ :=
    reparam hNpos
  set f : ℝ → ℝ := fun s => γ (φ s) with hfdef
  have hfcont : Continuous f := hcont.comp hφcont
  have hfI : ∀ s, f s ∈ Icc (0 : ℝ) 1 := fun s => hγI _ (hφle s)
  have hfout : ∀ s, s ≤ 1 / 4 ∨ 3 / 4 ≤ s → f s = x := fun s hs => hγ0 _ (hφnonpos s hs)
  -- every image of a time interval of the walk is the image of an interval on either side
  have hleft : ∀ t : ℝ, 0 ≤ t → t ≤ N → 1 / 4 + c * t ∈ Icc (1 / 4 : ℝ) (3 / 4) ∧
      f (1 / 4 + c * t) = γ t := by
    intro t h0 h1
    have h2 : c * t ≤ 1 / 4 := by nlinarith
    have h3 : 0 ≤ c * t := by positivity
    exact ⟨⟨by linarith, by linarith⟩, by simp only [hfdef]; rw [hφl t h0 h1]⟩
  have hright : ∀ t : ℝ, 0 ≤ t → t ≤ N → 3 / 4 - c * t ∈ Icc (1 / 4 : ℝ) (3 / 4) ∧
      f (3 / 4 - c * t) = γ t := by
    intro t h0 h1
    have h2 : c * t ≤ 1 / 4 := by nlinarith
    have h3 : 0 ≤ c * t := by positivity
    exact ⟨⟨by linarith, by linarith⟩, by simp only [hfdef]; rw [hφr t h0 h1]⟩
  refine ⟨f, hfcont, hfI, ?_, fun s hs => hfout s (Or.inl hs), fun s hs => hfout s (Or.inr hs),
    ?_, ?_⟩
  · intro y hy
    obtain ⟨t, ht, rfl⟩ := hγsurj hy
    exact ⟨1 / 4 + c * t, (hleft t ht.1 ht.2).1, (hleft t ht.1 ht.2).2⟩
  · -- persistence of `hInv`
    intro j hj s hs hsF
    obtain ⟨a', b', ha0, hat, htb, hbN, himg, hsurj⟩ :=
      hW3 j hj (φ s) (hφnonneg s hs) (hφle s) hsF
    rcases le_total s (1 / 2) with hs2 | hs2
    · -- left half: `s = 1/4 + c * φ s`
      have hsφ : s = 1 / 4 + c * φ s := hsφl s hs2
      refine ⟨1 / 4 + c * a', 1 / 4 + c * b', ?_, ?_, ?_, ?_⟩
      · rw [hsφ]; nlinarith [mul_le_mul_of_nonneg_left hat hc0.le]
      · rw [hsφ]; nlinarith [mul_le_mul_of_nonneg_left htb hc0.le]
      · intro r hr
        set τ : ℝ := 4 * N * (r - 1 / 4) with hτ
        have hrτ : r = 1 / 4 + c * τ := by rw [hτ]; linear_combination (-(r - 1 / 4)) * hc
        have hτa : a' ≤ τ := by
          have := hr.1
          rw [hrτ] at this
          have : c * a' ≤ c * τ := by linarith
          exact le_of_mul_le_mul_left this hc0
        have hτb : τ ≤ b' := by
          have := hr.2
          rw [hrτ] at this
          have : c * τ ≤ c * b' := by linarith
          exact le_of_mul_le_mul_left this hc0
        have h := hleft τ (ha0.trans hτa) (hτb.trans hbN)
        rw [← hrτ] at h
        exact ⟨h.1, show f r ∈ F j from h.2 ▸ himg ⟨τ, ⟨hτa, hτb⟩, rfl⟩⟩
      · intro y hy
        obtain ⟨_, ⟨τ, hτ, rfl⟩, hqy⟩ := hsurj hy
        have h := hleft τ (ha0.trans hτ.1) (hτ.2.trans hbN)
        refine ⟨1 / 4 + c * τ, ⟨?_, ?_⟩, ?_⟩
        · nlinarith [mul_le_mul_of_nonneg_left hτ.1 hc0.le]
        · nlinarith [mul_le_mul_of_nonneg_left hτ.2 hc0.le]
        · change q j (f (1 / 4 + c * τ)) = y
          rw [h.2, hqy]
    · -- right half: `s = 3/4 - c * φ s`
      have hsφ : s = 3 / 4 - c * φ s := hsφr s hs2
      refine ⟨3 / 4 - c * b', 3 / 4 - c * a', ?_, ?_, ?_, ?_⟩
      · rw [hsφ]; nlinarith [mul_le_mul_of_nonneg_left htb hc0.le]
      · rw [hsφ]; nlinarith [mul_le_mul_of_nonneg_left hat hc0.le]
      · intro r hr
        set τ : ℝ := 4 * N * (3 / 4 - r) with hτ
        have hrτ : r = 3 / 4 - c * τ := by rw [hτ]; linear_combination (3 / 4 - r) * hc
        have hτa : a' ≤ τ := by
          have := hr.2
          rw [hrτ] at this
          have : c * a' ≤ c * τ := by linarith
          exact le_of_mul_le_mul_left this hc0
        have hτb : τ ≤ b' := by
          have := hr.1
          rw [hrτ] at this
          have : c * τ ≤ c * b' := by linarith
          exact le_of_mul_le_mul_left this hc0
        have h := hright τ (ha0.trans hτa) (hτb.trans hbN)
        rw [← hrτ] at h
        exact ⟨h.1, show f r ∈ F j from h.2 ▸ himg ⟨τ, ⟨hτa, hτb⟩, rfl⟩⟩
      · intro y hy
        obtain ⟨_, ⟨τ, hτ, rfl⟩, hqy⟩ := hsurj hy
        have h := hright τ (ha0.trans hτ.1) (hτ.2.trans hbN)
        refine ⟨3 / 4 - c * τ, ⟨?_, ?_⟩, ?_⟩
        · nlinarith [mul_le_mul_of_nonneg_left hτ.2 hc0.le]
        · nlinarith [mul_le_mul_of_nonneg_left hτ.1 hc0.le]
        · change q j (f (3 / 4 - c * τ)) = y
          rw [h.2, hqy]
  · -- persistence of `hSep`
    intro j hj
    have key : ∀ u v, f u ∈ F j → u ∉ Icc (1 / 4 : ℝ) (3 / 4) ∩ f ⁻¹' (F j) →
        v ∉ Icc (1 / 4 : ℝ) (3 / 4) ∩ f ⁻¹' (F j) → q j (f u) ≠ q j (f v) →
        SurjOn (q j ∘ f) (uIcc u v) (Icc 0 1) := by
      intro u v hfu hu hv hne
      have huL : u ∉ Icc (1 / 4 : ℝ) (3 / 4) := fun h => hu ⟨h, hfu⟩
      have hu' : u < 1 / 4 ∨ 3 / 4 < u := by
        by_contra h
        exact huL ⟨not_lt.mp fun h1 => h (Or.inl h1), not_lt.mp fun h2 => h (Or.inr h2)⟩
      have hfux : f u = x := hfout u (hu'.imp le_of_lt le_of_lt)
      have hxF : x ∈ F j := hfux ▸ hfu
      have hvL : v ∈ Icc (1 / 4 : ℝ) (3 / 4) := by
        by_contra h
        have hv' : v ≤ 1 / 4 ∨ 3 / 4 ≤ v := by
          by_contra h'
          exact h ⟨le_of_lt (not_le.mp fun h1 => h' (Or.inl h1)),
            le_of_lt (not_le.mp fun h2 => h' (Or.inr h2))⟩
        exact hne (by rw [hfux, hfout v hv'])
      have hfv : f v ∉ F j := fun h => hv ⟨hvL, h⟩
      have hsurj := hW2 j hj hxF (φ v) (hφnonneg v hvL) (hφle v) hfv
      intro y hy
      obtain ⟨_, ⟨τ, hτ, rfl⟩, hqy⟩ := hsurj hy
      have hτN : τ ≤ N := hτ.2.trans (hφle v)
      rcases hu' with hu1 | hu1
      · have h := hleft τ hτ.1 hτN
        have hle : 1 / 4 + c * τ ≤ v := by
          have h1 : c * τ ≤ c * (N * (4 * v - 1)) :=
            mul_le_mul_of_nonneg_left (hτ.2.trans (hφl' v)) hc0.le
          have h2 : c * (N * (4 * v - 1)) = v - 1 / 4 := by
            linear_combination ((4 * v - 1) / 4) * hc
          linarith
        refine ⟨1 / 4 + c * τ, mem_uIcc.mpr (Or.inl ⟨?_, hle⟩), ?_⟩
        · linarith [h.1.1]
        · change q j (f (1 / 4 + c * τ)) = y
          rw [h.2, hqy]
      · have h := hright τ hτ.1 hτN
        have hle : v ≤ 3 / 4 - c * τ := by
          have h1 : c * τ ≤ c * (N * (3 - 4 * v)) :=
            mul_le_mul_of_nonneg_left (hτ.2.trans (hφr' v)) hc0.le
          have h2 : c * (N * (3 - 4 * v)) = 3 / 4 - v := by
            linear_combination ((3 - 4 * v) / 4) * hc
          linarith
        refine ⟨3 / 4 - c * τ, mem_uIcc.mpr (Or.inr ⟨hle, ?_⟩), ?_⟩
        · linarith [h.1.2]
        · change q j (f (3 / 4 - c * τ)) = y
          rw [h.2, hqy]
    intro u v hu hv hne
    by_cases hfu : f u ∈ F j
    · exact key u v hfu hu hv hne
    · by_cases hfv : f v ∈ F j
      · have := key v u hfv hv hu hne.symm
        rwa [uIcc_comm] at this
      · have h1 := hSep j hj (f u) (f v) (hfI u) (hfI v) hfu hfv hne
        have h2 : uIcc (f u) (f v) ⊆ f '' uIcc u v :=
          intermediate_value_uIcc hfcont.continuousOn
        intro y hy
        obtain ⟨z, hz, hqz⟩ := h1 hy
        obtain ⟨r, hr, rfl⟩ := h2 hz
        exact ⟨r, hr, hqz⟩

end TopologyByExample.OpenProblems.Resolved.KuratowskiComposants
