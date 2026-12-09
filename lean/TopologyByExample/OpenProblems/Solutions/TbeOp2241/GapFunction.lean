/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Order.LeftRight
public import Mathlib.Order.Interval.Set.OrdConnectedComponent

/-!
# A gap function on a compact linearly ordered space

Let `X` be a compact linearly ordered topological space, `Y ⊆ X` a closed set with at least two
points whose complement consists of isolated points, and `γ : X → X` injective on `Yᶜ`. We
construct `f : X → X` sending each point of `Yᶜ` into `Y`, avoiding `γ`, such that for every
infinite `A ⊆ Yᶜ` the closures of `A` and of `f '' A` meet (`exists_gap_function`).

For `q ∉ Y` let `a q` be the greatest point of `Y` below `q` and `b q` the least point of `Y`
above `q` (when they exist), and let `c q` be a point chosen in the order-connected component of
`q` in `Yᶜ` (depending only on the component). Then `f q` is `a q` if `q ≤ c q` and `b q`
otherwise, except that `f q` must avoid `γ q`, in which case the other endpoint (or, failing that,
any point of `Y` other than `γ q`) is used. An infinite `A ⊆ Yᶜ` accumulates at some `x ∈ Y`,
from the left or from the right. If `Y` accumulates at `x` from the same side, the endpoints of
the gaps of points of `A` near `x` also tend to `x`; otherwise the points of `A` near `x` lie in a
single gap whose chosen point is on the far side, so `f` sends them to `x` itself.

This abstracts the map `f` and Claim 1 in the proof of Theorem 4.2 of J. Nikiel, S. Purisch,
L. B. Treybig, *Separable zero-dimensional spaces which are continuous images of ordered
compacta*, Houston J. Math. 24 (1998), no. 1, 45–56; the argument here (one-sided accumulation
instead of monotone sequences) is our own.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.NikielPurischTreybig

open Set Filter Topology

namespace GapFun

variable {X : Type*}

/-- A chosen point of `S` if `S` is nonempty, and `d` otherwise. -/
noncomputable def pick (S : Set X) (d : X) : X :=
  open Classical in if h : S.Nonempty then h.some else d

/-- `pick S d` lies in `S` when `S` is nonempty. -/
theorem pick_mem {S : Set X} (h : S.Nonempty) (d : X) : pick S d ∈ S := by
  rw [pick, dite_eq_left h]; exact h.some_mem

/-- For nonempty `S`, `pick S d` does not depend on `d`. -/
theorem pick_congr {S : Set X} (h : S.Nonempty) (d d' : X) : pick S d = pick S d' := by
  rw [pick, pick, dite_eq_left h, dite_eq_left h]

variable [LinearOrder X]

/-- The chosen point of the order-connected component of `q` in `Yᶜ`. -/
noncomputable def cpt (Y : Set X) (q : X) : X := pick (ordConnectedComponent Yᶜ q) q

/-- The greatest point of `Y` below `q`, when there is one. -/
noncomputable def below (Y : Set X) (q : X) : X := pick {y | IsGreatest (Y ∩ Iic q) y} q

/-- The least point of `Y` above `q`, when there is one. -/
noncomputable def above (Y : Set X) (q : X) : X := pick {y | IsLeast (Y ∩ Ici q) y} q

/-- The gap function: an endpoint of the gap of `q` in `Y`, avoiding `γ q`. The points `y₀`, `y₁`
are two distinct points of `Y` used as a last resort. -/
noncomputable def gapFun (Y : Set X) (γ : X → X) (y₀ y₁ : X) (q : X) : X :=
  open Classical in
  if q ≤ cpt Y q then
    (if (Y ∩ Iic q).Nonempty ∧ below Y q ≠ γ q then below Y q
     else if (Y ∩ Ici q).Nonempty ∧ above Y q ≠ γ q then above Y q
     else if γ q = y₀ then y₁ else y₀)
  else
    (if (Y ∩ Ici q).Nonempty ∧ above Y q ≠ γ q then above Y q
     else if (Y ∩ Iic q).Nonempty ∧ below Y q ≠ γ q then below Y q
     else if γ q = y₀ then y₁ else y₀)

/-- Points of the same component of `Yᶜ` have the same chosen point. -/
theorem cpt_eq {Y : Set X} {q₀ q : X} (hq₀ : q₀ ∉ Y) (h : uIcc q₀ q ⊆ Yᶜ) :
    cpt Y q = cpt Y q₀ := by
  rw [cpt, cpt, ← ordConnectedComponent_eq h]
  exact pick_congr (nonempty_ordConnectedComponent.2 hq₀) _ _

/-- For `q ∉ Y`, the chosen point lies in the component of `q` in `Yᶜ`. -/
theorem cpt_mem {Y : Set X} {q : X} (hq : q ∉ Y) : cpt Y q ∈ ordConnectedComponent Yᶜ q :=
  pick_mem (nonempty_ordConnectedComponent.2 hq) _

/-- If `q ≤ cpt Y q`, the gap function prefers the lower endpoint. -/
theorem gapFun_of_le {Y : Set X} {γ : X → X} {y₀ y₁ q : X} (hc : q ≤ cpt Y q)
    (hA : (Y ∩ Iic q).Nonempty) (hγ : below Y q ≠ γ q) : gapFun Y γ y₀ y₁ q = below Y q := by
  rw [gapFun, ite_eq_left hc, ite_eq_left ⟨hA, hγ⟩]

/-- If `cpt Y q < q`, the gap function prefers the upper endpoint. -/
theorem gapFun_of_not_le {Y : Set X} {γ : X → X} {y₀ y₁ q : X} (hc : ¬ q ≤ cpt Y q)
    (hB : (Y ∩ Ici q).Nonempty) (hγ : above Y q ≠ γ q) : gapFun Y γ y₀ y₁ q = above Y q := by
  rw [gapFun, ite_eq_right hc, ite_eq_left ⟨hB, hγ⟩]

variable [TopologicalSpace X] [OrderTopology X] [CompactSpace X]

/-- `below Y q` is the greatest point of `Y` below `q`, when one exists. -/
theorem isGreatest_below {Y : Set X} (hY : IsClosed Y) {q : X} (h : (Y ∩ Iic q).Nonempty) :
    IsGreatest (Y ∩ Iic q) (below Y q) :=
  pick_mem (S := {y | IsGreatest (Y ∩ Iic q) y})
    ((hY.inter isClosed_Iic).isCompact.exists_isGreatest h) q

/-- `above Y q` is the least point of `Y` above `q`, when one exists. -/
theorem isLeast_above {Y : Set X} (hY : IsClosed Y) {q : X} (h : (Y ∩ Ici q).Nonempty) :
    IsLeast (Y ∩ Ici q) (above Y q) :=
  pick_mem (S := {y | IsLeast (Y ∩ Ici q) y}) ((hY.inter isClosed_Ici).isCompact.exists_isLeast h) q

/-- For `q ∉ Y`, the lower endpoint is strictly below `q`. -/
theorem below_lt {Y : Set X} (hY : IsClosed Y) {q : X} (hq : q ∉ Y) (h : (Y ∩ Iic q).Nonempty) :
    below Y q < q := by
  obtain ⟨⟨h1, h2⟩, -⟩ := isGreatest_below hY h
  exact lt_of_le_of_ne h2 fun he => hq (he ▸ h1)

/-- For `q ∉ Y`, the upper endpoint is strictly above `q`. -/
theorem lt_above {Y : Set X} (hY : IsClosed Y) {q : X} (hq : q ∉ Y) (h : (Y ∩ Ici q).Nonempty) :
    q < above Y q := by
  obtain ⟨⟨h1, h2⟩, -⟩ := isLeast_above hY h
  exact lt_of_le_of_ne h2 fun he => hq (he ▸ h1)

/-- The gap function takes values in `Y` avoiding `γ`. -/
theorem gapFun_mem {Y : Set X} (hY : IsClosed Y) {γ : X → X} {y₀ y₁ : X} (h₀ : y₀ ∈ Y)
    (h₁ : y₁ ∈ Y) (h₀₁ : y₀ ≠ y₁) (q : X) :
    gapFun Y γ y₀ y₁ q ∈ Y ∧ gapFun Y γ y₀ y₁ q ≠ γ q := by
  rw [gapFun]
  split_ifs with hc hA hB he hB' hA' he'
  · exact ⟨(isGreatest_below hY hA.1).1.1, hA.2⟩
  · exact ⟨(isLeast_above hY hB.1).1.1, hB.2⟩
  · exact ⟨h₁, fun h => h₀₁ (he.symm.trans h.symm)⟩
  · exact ⟨h₀, fun h => he h.symm⟩
  · exact ⟨(isLeast_above hY hB'.1).1.1, hB'.2⟩
  · exact ⟨(isGreatest_below hY hA'.1).1.1, hA'.2⟩
  · exact ⟨h₁, fun h => h₀₁ (he'.symm.trans h.symm)⟩
  · exact ⟨h₀, fun h => he' h.symm⟩

/-- When both endpoints exist, the gap function picks one of them. -/
theorem gapFun_eq_or {Y : Set X} (hY : IsClosed Y) {γ : X → X} {y₀ y₁ q : X} (hq : q ∉ Y)
    (hA : (Y ∩ Iic q).Nonempty) (hB : (Y ∩ Ici q).Nonempty) :
    gapFun Y γ y₀ y₁ q = below Y q ∨ gapFun Y γ y₀ y₁ q = above Y q := by
  have hne : below Y q ≠ above Y q := (below_lt hY hq hA).trans (lt_above hY hq hB) |>.ne
  have key : below Y q ≠ γ q ∨ above Y q ≠ γ q := by
    by_contra h
    push Not at h
    exact hne (h.1.trans h.2.symm)
  rw [gapFun]
  split_ifs <;> first
    | exact Or.inl rfl
    | exact Or.inr rfl
    | (exfalso; rcases key with k | k <;> simp_all)

/-- If a set `A ⊆ Yᶜ` accumulates at `x ∈ Y` from the left, then `x` lies in the
closure of its image under the gap function. -/
theorem mem_closure_image_of_left {Y : Set X} (hY : IsClosed Y) {γ : X → X}
    (hγ : InjOn γ Yᶜ) (y₀ y₁ : X) {A : Set X} (hAY : A ⊆ Yᶜ) {x : X} (hx : x ∈ Y)
    (hfr : ∃ᶠ z in 𝓝[<] x, z ∈ A) : x ∈ closure (gapFun Y γ y₀ y₁ '' A) := by
  have hex : ∀ w < x, ∃ z ∈ A, z ∈ Ioo w x := fun w hw =>
    (hfr.and_eventually (Ioo_mem_nhdsLT hw)).exists
  obtain ⟨z₀, -, hz₀⟩ := (hfr.and_eventually self_mem_nhdsWithin).exists
  by_cases hC : ∀ v < x, (Y ∩ Ioo v x).Nonempty
  · rw [mem_closure_iff_nhds]
    intro t ht
    obtain ⟨l, hl, hlt⟩ := exists_Ioc_subset_of_mem_nhds ht ⟨z₀, hz₀⟩
    obtain ⟨u, huY, hu⟩ := hC l hl
    obtain ⟨q, hqA, hq⟩ := hex u hu.2
    have hqY := hAY hqA
    have hA : (Y ∩ Iic q).Nonempty := ⟨u, huY, hq.1.le⟩
    have hB : (Y ∩ Ici q).Nonempty := ⟨x, hx, hq.2.le⟩
    have ha := isGreatest_below hY hA
    have hb := isLeast_above hY hB
    refine ⟨gapFun Y γ y₀ y₁ q, hlt ?_, q, hqA, rfl⟩
    rcases gapFun_eq_or hY hqY hA hB (γ := γ) (y₀ := y₀) (y₁ := y₁) with h | h <;> rw [h]
    · exact ⟨hu.1.trans_le (ha.2 ⟨huY, hq.1.le⟩), (below_lt hY hqY hA).le.trans hq.2.le⟩
    · exact ⟨hu.1.trans (hq.1.trans (lt_above hY hqY hB)), hb.2 ⟨hx, hq.2.le⟩⟩
  · push Not at hC
    obtain ⟨v, hv, hvY⟩ := hC
    have hvY' : ∀ y ∈ Y, y ∉ Ioo v x := fun y hy hyI =>
      eq_empty_iff_forall_notMem.1 hvY y ⟨hy, hyI⟩
    obtain ⟨q₀, hq₀A, hq₀⟩ := hex v hv
    have hc₀ := cpt_mem (hAY hq₀A)
    have hc₀x : cpt Y q₀ < x := by
      by_contra h
      push Not at h
      exact mem_ordConnectedComponent.1 hc₀ (mem_uIcc.2 (Or.inl ⟨hq₀.2.le, h⟩)) hx
    have key : ∀ q ∈ A, max v (cpt Y q₀) < q → q < x → γ q ≠ x → gapFun Y γ y₀ y₁ q = x := by
      intro q hqA hvq hqx hγq
      have hq : q ∈ Ioo v x := ⟨(le_max_left _ _).trans_lt hvq, hqx⟩
      have hsub : uIcc q₀ q ⊆ Yᶜ := fun y hy hyY =>
        hvY' y hyY (ordConnected_Ioo.uIcc_subset hq₀ hq hy)
      have hc : ¬ q ≤ cpt Y q := by
        rw [cpt_eq (hAY hq₀A) hsub, not_le]
        exact (le_max_right _ _).trans_lt hvq
      have hB : (Y ∩ Ici q).Nonempty := ⟨x, hx, hqx.le⟩
      have hb := isLeast_above hY hB
      have hbx : above Y q = x := by
        refine le_antisymm (hb.2 ⟨hx, hqx.le⟩) (not_lt.1 fun h => hvY' _ hb.1.1 ⟨?_, h⟩)
        exact hq.1.trans_le hb.1.2
      rw [gapFun_of_not_le hc hB (hbx ▸ hγq.symm), hbx]
    obtain ⟨q₁, hq₁A, hq₁⟩ := hex _ (max_lt hv hc₀x)
    by_cases hγ₁ : γ q₁ = x
    · obtain ⟨q₂, hq₂A, hq₂⟩ := hex q₁ hq₁.2
      have hγ₂ : γ q₂ ≠ x := fun h =>
        hq₂.1.ne' (hγ (hAY hq₂A) (hAY hq₁A) (h.trans hγ₁.symm))
      exact subset_closure ⟨q₂, hq₂A, key q₂ hq₂A (hq₁.1.trans hq₂.1) hq₂.2 hγ₂⟩
    · exact subset_closure ⟨q₁, hq₁A, key q₁ hq₁A hq₁.1 hq₁.2 hγ₁⟩

/-- If a set `A ⊆ Yᶜ` accumulates at `x ∈ Y` from the right, then `x` lies in the closure of its
image under the gap function. -/
theorem mem_closure_image_of_right {Y : Set X} (hY : IsClosed Y) {γ : X → X}
    (hγ : InjOn γ Yᶜ) (y₀ y₁ : X) {A : Set X} (hAY : A ⊆ Yᶜ) {x : X} (hx : x ∈ Y)
    (hfr : ∃ᶠ z in 𝓝[>] x, z ∈ A) : x ∈ closure (gapFun Y γ y₀ y₁ '' A) := by
  have hex : ∀ w, x < w → ∃ z ∈ A, z ∈ Ioo x w := fun w hw =>
    (hfr.and_eventually (Ioo_mem_nhdsGT hw)).exists
  obtain ⟨z₀, -, hz₀⟩ := (hfr.and_eventually self_mem_nhdsWithin).exists
  by_cases hC : ∀ w, x < w → (Y ∩ Ioo x w).Nonempty
  · rw [mem_closure_iff_nhds]
    intro t ht
    obtain ⟨l, hl, hlt⟩ := exists_Ico_subset_of_mem_nhds ht ⟨z₀, hz₀⟩
    obtain ⟨u, huY, hu⟩ := hC l hl
    obtain ⟨q, hqA, hq⟩ := hex u hu.1
    have hqY := hAY hqA
    have hA : (Y ∩ Iic q).Nonempty := ⟨x, hx, hq.1.le⟩
    have hB : (Y ∩ Ici q).Nonempty := ⟨u, huY, hq.2.le⟩
    have ha := isGreatest_below hY hA
    have hb := isLeast_above hY hB
    refine ⟨gapFun Y γ y₀ y₁ q, hlt ?_, q, hqA, rfl⟩
    rcases gapFun_eq_or hY hqY hA hB (γ := γ) (y₀ := y₀) (y₁ := y₁) with h | h <;> rw [h]
    · exact ⟨ha.2 ⟨hx, hq.1.le⟩, ((below_lt hY hqY hA).trans hq.2).trans hu.2⟩
    · exact ⟨hq.1.le.trans (lt_above hY hqY hB).le, (hb.2 ⟨huY, hq.2.le⟩).trans_lt hu.2⟩
  · push Not at hC
    obtain ⟨w, hw, hwY⟩ := hC
    have hwY' : ∀ y ∈ Y, y ∉ Ioo x w := fun y hy hyI =>
      eq_empty_iff_forall_notMem.1 hwY y ⟨hy, hyI⟩
    obtain ⟨q₀, hq₀A, hq₀⟩ := hex w hw
    have hc₀ := cpt_mem (hAY hq₀A)
    have hc₀x : x < cpt Y q₀ := by
      by_contra h
      push Not at h
      exact mem_ordConnectedComponent.1 hc₀ (mem_uIcc.2 (Or.inr ⟨h, hq₀.1.le⟩)) hx
    have key : ∀ q ∈ A, x < q → q < min w (cpt Y q₀) → γ q ≠ x → gapFun Y γ y₀ y₁ q = x := by
      intro q hqA hxq hqw hγq
      have hq : q ∈ Ioo x w := ⟨hxq, hqw.trans_le (min_le_left _ _)⟩
      have hsub : uIcc q₀ q ⊆ Yᶜ := fun y hy hyY =>
        hwY' y hyY (ordConnected_Ioo.uIcc_subset hq₀ hq hy)
      have hc : q ≤ cpt Y q := by
        rw [cpt_eq (hAY hq₀A) hsub]
        exact (hqw.trans_le (min_le_right _ _)).le
      have hA : (Y ∩ Iic q).Nonempty := ⟨x, hx, hxq.le⟩
      have ha := isGreatest_below hY hA
      have hax : below Y q = x := by
        refine le_antisymm (not_lt.1 fun h => hwY' _ ha.1.1 ⟨h, ?_⟩) (ha.2 ⟨hx, hxq.le⟩)
        exact ha.1.2.trans_lt hq.2
      rw [gapFun_of_le hc hA (hax ▸ hγq.symm), hax]
    obtain ⟨q₁, hq₁A, hq₁⟩ := hex _ (lt_min hw hc₀x)
    by_cases hγ₁ : γ q₁ = x
    · obtain ⟨q₂, hq₂A, hq₂⟩ := hex q₁ hq₁.1
      have hγ₂ : γ q₂ ≠ x := fun h =>
        hq₂.2.ne (hγ (hAY hq₂A) (hAY hq₁A) (h.trans hγ₁.symm))
      exact subset_closure ⟨q₂, hq₂A, key q₂ hq₂A hq₂.1 (hq₂.2.trans hq₁.2) hγ₂⟩
    · exact subset_closure ⟨q₁, hq₁A, key q₁ hq₁A hq₁.1 hq₁.2 hγ₁⟩

end GapFun

open GapFun in
/-- **Gap function.** In a compact linearly ordered space, let `Y` be a closed set with at least two
points whose complement consists of isolated points, and let `γ` be injective on `Yᶜ`. Then there
is `f : X → X` sending each point `x ∉ Y` to a point of `Y` other than `γ x`, such that for every
infinite `A ⊆ Yᶜ` the closures of `A` and of `f '' A` meet. -/
theorem exists_gap_function {X : Type*} [LinearOrder X] [TopologicalSpace X] [OrderTopology X]
    [CompactSpace X] {Y : Set X} (hY : IsClosed Y) (hiso : ∀ x ∉ Y, IsOpen ({x} : Set X))
    (γ : X → X) (hγ : Set.InjOn γ Yᶜ) (hY2 : ∃ a ∈ Y, ∃ b ∈ Y, a ≠ b) :
    ∃ f : X → X, (∀ x ∉ Y, f x ∈ Y ∧ f x ≠ γ x) ∧
      ∀ A ⊆ Yᶜ, A.Infinite → (closure A ∩ closure (f '' A)).Nonempty := by
  obtain ⟨y₀, h₀, y₁, h₁, h₀₁⟩ := hY2
  refine ⟨gapFun Y γ y₀ y₁, fun x _ => gapFun_mem hY h₀ h₁ h₀₁ x, fun A hAY hA => ?_⟩
  obtain ⟨x, hx⟩ := hA.exists_accPt_principal
  have hcl : x ∈ closure A := mem_closure_iff_clusterPt.2 hx.clusterPt
  rw [accPt_iff_frequently_nhdsNE] at hx
  have hxY : x ∈ Y := by
    by_contra hxY
    refine hx ?_
    filter_upwards [nhdsWithin_le_nhds ((hiso x hxY).mem_nhds rfl), self_mem_nhdsWithin]
      with y h1 h2 using absurd h1 h2
  rw [← nhdsLT_sup_nhdsGT, frequently_sup] at hx
  rcases hx with hx | hx
  · exact ⟨x, hcl, mem_closure_image_of_left hY hγ y₀ y₁ hAY hxY hx⟩
  · exact ⟨x, hcl, mem_closure_image_of_right hY hγ y₀ y₁ hAY hxY hx⟩

end TopologyByExample.NikielPurischTreybig
