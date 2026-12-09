/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Dimension.WageData
public import TopologyByExample.OpenProblems.Solutions.Dimension.WageInfConv
public import TopologyByExample.OpenProblems.Solutions.Dimension.WageFrontier

/-!
# The core of Wage's argument in the graph topology

`core`: for data `d : WageData`, a splitting of `A` into two parts, each contained in the
`rho`-closure of its trace on `D`, with the level `1/3` of `sup01` on one side and the level
`2/3` on the other, has uncountably many common `rho`-closure points of the two traces. Indeed
otherwise the complement of the closure of the second part would be a `rho`-open set containing
points of height `1/3`, no point of height `2/3`, and only countably many closure points outside
itself, contradicting `not_countable_closure_diff`.

Also defined here: the function `hfun` on pairs of points, equal to `sup01` on the diagonal and to
an inf-convolution of `sup01` off it.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Dimension.Wage

/-! ### A point of every height -/

theorem exists_sup01_eq {c : ℝ} (hc0 : 0 < c) (hc1 : c ≤ 1) : ∃ x, sup01 x = c := by
  classical
  refine ⟨fun n => decide (rat01 n < c), le_antisymm ?_ ?_⟩
  · exact sup01_le hc0.le fun n hn => (of_decide_eq_true hn).le
  · by_contra! hlt
    obtain ⟨n, -, hn⟩ := exists_rat01_mem (sup01_nonneg _) hlt hc1 0
    have := le_sup01 (x := fun n => decide (rat01 n < c)) (n := n) (decide_eq_true hn.2)
    linarith [hn.1]

/-! ### The core argument in the graph topology -/

theorem isClosed_rho_of_isClosed {K : Set (ℕ → Bool)} (hK : IsClosed K) : IsClosed[rho] K :=
  @IsClosed.mk _ rho K (rho_le _ hK.isOpen_compl)

/-- A splitting of `A` into two parts, each in the `rho`-closure of its trace on `D`, with the
levels `1/3` and `2/3` on different sides, has uncountably many common `rho`-closure points of the
traces. -/
theorem core (d : WageData) {U U' : Set (ℕ → Bool)} (hcover : d.A ⊆ U ∪ U')
    (hU : U ⊆ closure[rho] (U ∩ d.D)) (hU' : U' ⊆ closure[rho] (U' ∩ d.D))
    (h13 : ∀ x ∈ d.A, sup01 x = 1 / 3 → x ∈ U) (h23 : ∀ x ∈ d.A, sup01 x = 2 / 3 → x ∈ U') :
    ¬ (closure[rho] (U ∩ d.D) ∩ closure[rho] (U' ∩ d.D)).Countable := by
  intro hF
  set F := closure[rho] (U ∩ d.D) ∩ closure[rho] (U' ∩ d.D) with hFdef
  -- the level `2/3` lies in the closure of `U'`
  have hlev : ∀ z, sup01 z = 2 / 3 → z ∈ closure[rho] U' := by
    intro z hz
    rw [@mem_closure_iff_nhds _ rho]
    intro W hW
    obtain ⟨N, ε, hε, hsub⟩ := mem_nhds_rho_iff.mp hW
    obtain ⟨K, hKc, hKu, hK⟩ := exists_fat_level (y := z) (by rw [hz]; norm_num) N
    obtain ⟨w, ⟨hwA, hwK⟩, -⟩ := d.A_fat K (isClosed_rho_of_isClosed hKc) hKu ∅ countable_empty
    obtain ⟨hw1, hw2⟩ := hK w hwK
    refine ⟨w, hsub ⟨hw1, ?_⟩, h23 w hwA (hw2.trans hz)⟩
    rw [hw2, sub_self, abs_zero]; exact hε
  -- a point of height `1/3` in `A` outside `F`
  obtain ⟨x₀, hx₀⟩ := exists_sup01_eq (c := 1 / 3) (by norm_num) (by norm_num)
  have hlevel_closed : IsClosed[rho] (sup01 ⁻¹' {1 / 3}) :=
    (@IsClosed.preimage _ _ rho _ _ continuous_sup01_rho _ isClosed_singleton)
  have hlevel_unc : ¬ (sup01 ⁻¹' {(1 : ℝ) / 3}).Countable := by
    obtain ⟨K, -, hKu, hK⟩ := exists_fat_level (y := x₀) (by rw [hx₀]; norm_num) 0
    exact fun h => hKu (h.mono fun w hw => by
      rw [mem_preimage, mem_singleton_iff, (hK w hw).2, hx₀])
  obtain ⟨x, ⟨hxA, hx13⟩, hxF⟩ := d.A_fat _ hlevel_closed hlevel_unc F hF
  rw [mem_preimage, mem_singleton_iff] at hx13
  have hxU := h13 x hxA hx13
  -- closures of the parts
  have hclU' : closure[rho] U' ⊆ closure[rho] (U' ∩ d.D) :=
    @closure_minimal _ rho _ _ hU' (@isClosed_closure _ rho _)
  have hxW : x ∉ closure[rho] U' := fun h => hxF ⟨hU hxU, hclU' h⟩
  set W := (closure[rho] U')ᶜ with hWdef
  have hWo : IsOpen[rho] W := (@isClosed_closure _ rho _).isOpen_compl
  have hWb : ∀ z ∈ W, sup01 z ≠ 2 / 3 := fun z hz h => hz (hlev z h)
  have hWsub : W ⊆ closure[rho] (U ∩ d.D) := by
    intro w hw
    have hD : d.D ⊆ (U ∩ d.D) ∪ (U' ∩ d.D) := by
      intro y hy
      rcases hcover (d.D_subset hy) with h | h
      · exact Or.inl ⟨h, hy⟩
      · exact Or.inr ⟨h, hy⟩
    have hmono := @closure_mono _ rho _ _ hD
    have := hmono (d.D_dense w)
    rw [@closure_union _ rho] at this
    rcases this with h | h
    · exact h
    · have hmono' := @closure_mono _ rho _ _ (inter_subset_left (s := U') (t := d.D))
      exact absurd (hmono' h) hw
  have hfront : closure[rho] W \ W ⊆ F := by
    rintro z ⟨hz1, hz2⟩
    have hmin := @closure_minimal _ rho _ _ hWsub (@isClosed_closure _ rho _)
    refine ⟨hmin hz1, ?_⟩
    have : z ∈ closure[rho] U' := by simpa [hWdef] using hz2
    exact hclU' this
  exact not_countable_closure_diff hWo (by norm_num) hWb hxW (by rw [hx13]; norm_num)
    (by rw [hx13]; norm_num) (hF.mono hfront)

/-! ### The function on the product -/

open Classical in
/-- The function on pairs of points of the Cantor space: `sup01` on the diagonal, an
inf-convolution off it. The first argument is the refined coordinate. -/
def hfun (y x : ℕ → Bool) : ℝ := if x = y then sup01 x else convS (cdist x y) y

theorem hfun_self (x : ℕ → Bool) : hfun x x = sup01 x := by simp [hfun]

theorem hfun_le (y x : ℕ → Bool) : hfun y x ≤ sup01 y := by
  unfold hfun; split_ifs with h
  · rw [h]
  · exact convS_le_sup01 (cdist_pos h) y

end TopologyByExample.Dimension.Wage
