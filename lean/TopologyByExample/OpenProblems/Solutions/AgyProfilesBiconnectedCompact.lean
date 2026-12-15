/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov

This file was written by Antigravity (Google's Gemini 4 Neon) working under
the direction of Evgenii Pavlov.
-/
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.Theorems.BiconnectedObstructions

/-!
# Limit-point-compact biconnected spaces are countably compact (`TBE-OP-8666`, `8947`, `9184`)

This module proves in ZFC that every limit-point-compact biconnected space is countably compact
(and hence countably paracompact and countably metacompact):

Suppose `X` is biconnected, limit-point compact (`∀ s, s.Infinite → ∃ x, AccPt x (𝓟 s)`), and not
countably compact. From a countable open cover `(V n)_{n : ℕ}` with no finite subcover, pass to an
increasing open cover `U n = ⋃ k ≤ n, V k` and recursively extract points
`x k ∈ U (m (k + 1)) \ U (m k)`. For any `k`, applying limit-point compactness to the tail
`{x j | j ≥ k}` yields an accumulation point `y` lying in some `U (m r)`; since `U (m r)` meets
the tail only in the finite set `{x j | k ≤ j < r}`, there exists `j ≥ k` with `y ≠ x j` and
`y ∈ closure {x j}`.

Applying this first at `k = 0` yields a non-singleton connected pair `{x j₀, y₀} ⊆ U (m r₀)`, and
applying it again at `k = r₀` yields a second non-singleton connected pair `{x j₁, y₁}` with
`x j₁ ∉ U (m r₀)` and `y₁ ∈ closure {x j₁} \ U (m r₀)` (since `U (m r₀)` is open and misses
`x j₁`). Thus `{x j₀, y₀}` and `{x j₁, y₁}` are disjoint non-singleton connected subsets of `X`,
contradicting `BiconnectedSpace.subsingleton_or_subsingleton`.

This disproves:
- `TBE-OP-8666`: biconnected, limit-point compact, not countably compact.
- `TBE-OP-8947`: biconnected, limit-point compact, not countably metacompact.
- `TBE-OP-9184`: biconnected, limit-point compact, not countably paracompact.
-/

open Set Filter Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesBiconnectedCompact

/-- Every limit-point-compact biconnected space is countably compact. -/
private theorem countablyCompactSpace_of_biconnected_of_limitPointCompact {X : Type*}
    [TopologicalSpace X] [BiconnectedSpace X]
    (hlpc : ∀ s : Set X, s.Infinite → ∃ x : X, AccPt x (𝓟 s)) :
    CountablyCompactSpace X := by
  classical
  rw [← isCountablyCompact_univ_iff]
  by_contra hnc
  rw [isCountablyCompact_iff_countable_open_cover] at hnc
  push Not at hnc
  obtain ⟨U, hUo, hUcov, hnofin⟩ := hnc
  let W : ℕ → Set X := fun n ↦ ⋃ k ≤ n, U k
  have hWo : ∀ n, IsOpen (W n) := fun n ↦
    isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ hUo k
  have hWmono : Monotone W := fun a b hab x hx ↦ by
    obtain ⟨k, hka, hxk⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨k, le_trans hka hab, hxk⟩
  have hWcov : ∀ x : X, ∃ n, x ∈ W n := fun x ↦ by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hUcov (mem_univ x))
    exact ⟨n, mem_iUnion₂.mpr ⟨n, le_rfl, hn⟩⟩
  have hWne : ∀ n, ∃ x : X, x ∉ W n := fun n ↦ by
    by_contra hall
    push Not at hall
    refine hnofin (Finset.range (n + 1)) fun x _ ↦ ?_
    obtain ⟨k, hkn, hxk⟩ := mem_iUnion₂.mp (hall x)
    exact mem_iUnion₂.mpr ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hkn), hxk⟩
  -- Recursively choose indices `idx k` and points `pts k` with `pts k ∉ W (idx k)` and
  -- `pts k ∈ W (idx (k + 1))`.
  let step : ℕ → ℕ × X := Nat.rec
    (0, (hWne 0).choose)
    (fun _ prev ↦
      let n' := max (prev.1 + 1) (hWcov prev.2).choose
      (n', (hWne n').choose))
  let idx : ℕ → ℕ := fun k ↦ (step k).1
  let pts : ℕ → X := fun k ↦ (step k).2
  have hidx_strict : StrictMono idx := strictMono_nat_of_lt_succ fun k ↦ by
    change (step k).1 < max ((step k).1 + 1) (hWcov (step k).2).choose
    exact Nat.lt_of_lt_of_le (Nat.lt_succ_self _) (le_max_left _ _)
  have hpts_out : ∀ k, pts k ∉ W (idx k) := fun k ↦ by
    cases k with
    | zero => exact (hWne 0).choose_spec
    | succ m => exact (hWne (max ((step m).1 + 1) (hWcov (step m).2).choose)).choose_spec
  have hpts_in : ∀ k, pts k ∈ W (idx (k + 1)) := fun k ↦ by
    have hmem : pts k ∈ W (hWcov (step k).2).choose := (hWcov (step k).2).choose_spec
    exact hWmono (le_max_right _ _) hmem
  have hpts_inj : Function.Injective pts := fun a b hab ↦ by
    by_contra hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hle : idx (a + 1) ≤ idx b := hidx_strict.monotone (Nat.succ_le_of_lt hlt)
      exact hpts_out b (hab ▸ hWmono hle (hpts_in a))
    · have hle : idx (b + 1) ≤ idx a := hidx_strict.monotone (Nat.succ_le_of_lt hgt)
      exact hpts_out a (hab.symm ▸ hWmono hle (hpts_in b))
  -- From any tail `{pts j | j ≥ k}`, extract a non-singleton pair `{pts j, y}` with
  -- `j ≥ k`, `y ≠ pts j`, `y ∈ closure {pts j}`, and `y ∉ W (idx k)`.
  have hpair : ∀ k : ℕ, ∃ j ≥ k, ∃ y : X,
      y ≠ pts j ∧ y ∈ closure ({pts j} : Set X) ∧ y ∉ W (idx k) := by
    intro k
    let T : Set X := pts '' Ici k
    have hTinf : T.Infinite := (Ici_infinite k).image hpts_inj.injOn
    obtain ⟨y, hyAcc⟩ := hlpc T hTinf
    obtain ⟨m, hym⟩ := hWcov y
    obtain ⟨r, hr⟩ : ∃ r : ℕ, m ≤ idx r := ⟨m, hidx_strict.id_le m⟩
    have hyWr : y ∈ W (idx r) := hWmono hr hym
    -- Show `y` lies in the closure of the finite set `F = (pts '' Ico k r) \ {y}`.
    let F : Set X := (pts '' Ico k r) \ {y}
    have hFfin : F.Finite := ((finite_Ico k r).image pts).sdiff
    have hyF : y ∈ closure F := by
      rw [mem_closure_iff]
      intro O hOo hyO
      have hOW : IsOpen (O ∩ W (idx r)) := hOo.inter (hWo (idx r))
      have hyOW : y ∈ O ∩ W (idx r) := ⟨hyO, hyWr⟩
      rw [accPt_principal_iff_clusterPt, clusterPt_principal_iff] at hyAcc
      obtain ⟨z, ⟨hzO, hzWr⟩, hzT, hzy⟩ := hyAcc (O ∩ W (idx r)) (hOW.mem_nhds hyOW)
      obtain ⟨j, hjk, rfl⟩ := hzT
      have hjr : j < r := by
        by_contra hge
        push Not at hge
        exact hpts_out j (hWmono (hidx_strict.monotone hge) hzWr)
      exact ⟨pts j, hzO, ⟨j, ⟨hjk, hjr⟩, rfl⟩, hzy⟩
    have hcl_eq : closure F = ⋃ z ∈ F, closure ({z} : Set X) := by
      have hFeq : F = ⋃ z ∈ F, ({z} : Set X) := by ext w; simp
      conv_lhs => rw [hFeq]
      exact hFfin.closure_biUnion (fun z ↦ ({z} : Set X))
    rw [hcl_eq] at hyF
    obtain ⟨z, hzF, hyz⟩ := mem_iUnion₂.mp hyF
    obtain ⟨⟨j, ⟨hjk, _⟩, rfl⟩, hne⟩ := hzF
    have hy_out : y ∉ W (idx k) := by
      intro hyWk
      obtain ⟨w, hwW, hwEq⟩ := mem_closure_iff.mp hyz (W (idx k)) (hWo (idx k)) hyWk
      rw [mem_singleton_iff.mp hwEq] at hwW
      exact hpts_out j (hWmono (hidx_strict.monotone hjk) hwW)
    exact ⟨j, hjk, y, Ne.symm hne, hyz, hy_out⟩
  obtain ⟨j₀, -, y₀, hne₀, hcl₀, -⟩ := hpair 0
  obtain ⟨m₀, hy₀m⟩ := hWcov y₀
  let k₁ : ℕ := max (j₀ + 1) (m₀ + 1)
  have hj₀_in : pts j₀ ∈ W (idx k₁) :=
    hWmono (hidx_strict.monotone (le_max_left _ _)) (hpts_in j₀)
  have hy₀_in : y₀ ∈ W (idx k₁) :=
    hWmono (le_trans (Nat.le_succ m₀) (le_trans (le_max_right _ _) (hidx_strict.id_le k₁))) hy₀m
  obtain ⟨j₁, hj₁k₁, y₁, hne₁, hcl₁, hy₁out⟩ := hpair k₁
  have hj₁out : pts j₁ ∉ W (idx k₁) := fun h ↦
    hpts_out j₁ (hWmono (hidx_strict.monotone hj₁k₁) h)
  let s : Set X := {pts j₀, y₀}
  let t : Set X := {pts j₁, y₁}
  have hs_conn : IsPreconnected s :=
    (isPreconnected_singleton (x := pts j₀)).subset_closure (by simp [s]) (by
      rintro z (rfl | rfl)
      · exact subset_closure rfl
      · exact hcl₀)
  have ht_conn : IsPreconnected t :=
    (isPreconnected_singleton (x := pts j₁)).subset_closure (by simp [t]) (by
      rintro z (rfl | rfl)
      · exact subset_closure rfl
      · exact hcl₁)
  have hdisj : Disjoint s t := by
    rw [Set.disjoint_left]
    rintro z (rfl | rfl) (h1 | h2)
    · exact hj₁out (h1 ▸ hj₀_in)
    · exact hy₁out (h2 ▸ hj₀_in)
    · exact hj₁out (h1 ▸ hy₀_in)
    · exact hy₁out (h2 ▸ hy₀_in)
  have hns : ¬s.Subsingleton := fun h ↦ hne₀ (h (Or.inr rfl) (Or.inl rfl))
  have hnt : ¬t.Subsingleton := fun h ↦ hne₁ (h (Or.inr rfl) (Or.inl rfl))
  exact (BiconnectedSpace.subsingleton_or_subsingleton hs_conn ht_conn hdisj).elim hns hnt

/-- Every countably compact space is countably paracompact. -/
private theorem countablyParacompactSpace_of_countablyCompact {X : Type*} [TopologicalSpace X]
    [CountablyCompactSpace X] : CountablyParacompactSpace X := by
  refine ⟨fun U hUcnt hUo hUcov ↦ ?_⟩
  obtain ⟨F, hFU, hFfin, hFcov⟩ :=
    CountablyCompactSpace.isCountablyCompact_univ.elim_finite_subcover_image hUcnt
      (U := id) hUo (by simp only [id_eq, ← sUnion_eq_biUnion, hUcov]; exact subset_rfl)
  have : Finite F := hFfin.to_subtype
  refine ⟨F, fun v hv ↦ hUo v (hFU hv),
    univ_subset_iff.mp (by simpa only [id_eq, ← sUnion_eq_biUnion] using hFcov), ?_,
    fun v hv ↦ ⟨v, hFU hv, subset_rfl⟩⟩
  intro x
  exact ⟨univ, univ_mem, toFinite _⟩

/-- Every countably compact space is countably metacompact. -/
private theorem countablyMetacompactSpace_of_countablyCompact {X : Type*} [TopologicalSpace X]
    [CountablyCompactSpace X] : CountablyMetacompactSpace X := by
  refine ⟨fun U hUcnt hUo hUcov ↦ ?_⟩
  obtain ⟨F, hFU, hFfin, hFcov⟩ :=
    CountablyCompactSpace.isCountablyCompact_univ.elim_finite_subcover_image hUcnt
      (U := id) hUo (by simp only [id_eq, ← sUnion_eq_biUnion, hUcov]; exact subset_rfl)
  have : Finite F := hFfin.to_subtype
  exact ⟨F, fun v hv ↦ hUo v (hFU hv),
    univ_subset_iff.mp (by simpa only [id_eq, ← sUnion_eq_biUnion] using hFcov),
    fun _ ↦ toFinite _, fun v hv ↦ ⟨v, hFU hv, subset_rfl⟩⟩

/-- Disproof of `TBE-OP-8666`: every limit-point-compact biconnected space is countably compact. -/
theorem not_op8666 : ¬Curated100Frontier8666 := by
  rintro ⟨X, _, hbic, hlpc, hnc⟩
  exact hnc (countablyCompactSpace_of_biconnected_of_limitPointCompact hlpc)

/-- Disproof of `TBE-OP-8947`: every limit-point-compact biconnected space is countably
metacompact. -/
theorem not_op8947 : ¬Curated100Frontier8947 := by
  rintro ⟨X, _, hbic, hlpc, hncm⟩
  have : CountablyCompactSpace X := countablyCompactSpace_of_biconnected_of_limitPointCompact hlpc
  exact hncm countablyMetacompactSpace_of_countablyCompact

/-- Disproof of `TBE-OP-9184`: every limit-point-compact biconnected space is countably
paracompact. -/
theorem not_op9184 : ¬Curated100Frontier9184 := by
  rintro ⟨X, _, hbic, hlpc, hncp⟩
  have : CountablyCompactSpace X := countablyCompactSpace_of_biconnected_of_limitPointCompact hlpc
  exact hncp countablyParacompactSpace_of_countablyCompact

end TopologyByExample.OpenProblems.Solutions.AgyProfilesBiconnectedCompact
