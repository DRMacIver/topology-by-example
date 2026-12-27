/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShoreSets.Approximation

/-!
# No continuum avoiding both levels can reach two distinct tips

Every arm has an unfolded level. A continuum spanning an arm must meet that level.
Two open sets beyond the last possible folds force an approximating continuum
to meet distinct arms and hence to contain the common root.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ShoreSets

/-- The points high on arms with prescribed first bit. -/
def tipOpen (b : Bool) : Set Space :=
  (sector arm {s | s 0 ≠ b} ∪
    (fun p : Index × ℝ ↦ point p.1 p.2) '' (univ ×ˢ Icc 0 (7 / 2)))ᶜ

/-- The test regions are open because both excluded pieces are closed. -/
theorem isOpen_tipOpen (b : Bool) : IsOpen (tipOpen b) := by
  have hc : IsClosed {s : Index | s 0 ≠ b} :=
    ((isClopen_discrete {b}).preimage (continuous_apply 0)).isOpen.isClosed_compl
  exact ((bouquet.closed hc).union
    ((isCompact_univ.prod isCompact_Icc).image continuous_point).isClosed).isOpen_compl

/-- Tips have unique representatives, even when the arm has a nontrivial fold. -/
theorem tip_unique {s z : Index} {u : ℝ} (hu : u ∈ Parameter) (he : point s 4 = point z u) :
    s = z ∧ u = 4 := by
  have ht : (4 : ℝ) ∈ Parameter := ⟨by norm_num, le_rfl⟩
  rcases (point_eq_iff ht hu).mp he with h | ⟨hs, h | h⟩
  · norm_num at h
  · exact ⟨hs, h.symm⟩
  · linarith [h.bounds.2]

/-- Each region contains at least the tip of the constant arm. -/
theorem nonempty_tipOpen (b : Bool) : (tipOpen b).Nonempty := by
  refine ⟨point (fun _ ↦ b) 4, ?_⟩
  rintro (⟨s, hs, t, ht, he⟩ | ⟨⟨s, t⟩, ⟨-, ht⟩, he⟩)
  · exact hs (congrFun (tip_unique ht he.symm).1.symm 0)
  · have ht' : t ∈ Parameter := ⟨ht.1, by linarith [ht.2]⟩
    linarith [(tip_unique ht' he.symm).2, ht.2]

/-- The two requirements defining the test regions are necessary for every representative. -/
theorem mem_tipOpen {b : Bool} {x : Space} (hx : x ∈ tipOpen b) :
    ∃ s : Index, ∃ t ∈ Parameter, x = point s t ∧ s 0 = b ∧ 7 / 2 < t := by
  obtain ⟨s, t, ht, rfl⟩ := exists_point x
  refine ⟨s, t, ht, rfl, ?_, ?_⟩
  · by_contra hs
    exact hx (Or.inl ⟨s, hs, t, ht, rfl⟩)
  · by_contra! h
    exact hx (Or.inr ⟨(s, t), ⟨mem_univ _, ht.1, h⟩, rfl⟩)

/-- No reflected pair straddles a level without a positive admissible radius. -/
theorem reflected_no_cross {s : Index} {b : Bool} {t u : ℝ}
    (hb : ∀ d, Allowed s b d → d ≤ 0) (ht : t ≤ level b) (hu : level b ≤ u)
    (h : Reflected s t u) : t = level b := by
  obtain ⟨a, he, ha⟩ := h
  by_cases hab : a = b
  · subst a
    linarith [(abs_le.mp (hb _ ha)).1]
  · have hd := abs_le.mp ha.1
    cases a <;> cases b <;> first | contradiction | norm_num [level] at ht hu he hd ⊢; linarith

/-- A continuum containing the root and a high point must meet at least one marked level. -/
theorem meets_marks {K : Set Space} (hc : IsCompact K) (hk : IsPreconnected K)
    (hr : root ∈ K) {s : Index} {t : ℝ} (ht : t ∈ Parameter) (hh : 7 / 2 < t)
    (hx : point s t ∈ K) : (K ∩ (marks false ∪ marks true)).Nonempty := by
  obtain ⟨b, hb⟩ := exists_unfolded s
  have hd := bouquet.intersect_arm hc hk s
  let L := point s '' Icc 0 (level b)
  let R := point s '' Icc (level b) 4
  have hcov : K ∩ arm s ⊆ L ∪ R := by
    rintro _ ⟨-, u, hu, rfl⟩
    rcases le_total u (level b) with h | h
    · exact Or.inl ⟨u, ⟨hu.1, h⟩, rfl⟩
    · exact Or.inr ⟨u, ⟨h, hu.2⟩, rfl⟩
  have h₁ := level_mem b
  have h₂ := level_bounds b
  obtain ⟨_, hD, ⟨v, hv, rfl⟩, w, hw, he⟩ := isPreconnected_closed_iff.mp hd L R
    (isCompact_Icc.image (continuous_arm s)).isClosed
    (isCompact_Icc.image (continuous_arm s)).isClosed hcov
    ⟨root, ⟨hr, root_mem s⟩, 0, left_mem_Icc.mpr h₁.1, point_zero s⟩
    ⟨point s t, ⟨hx, t, ht, rfl⟩, t, ⟨by linarith, ht.2⟩, rfl⟩
  have hv' : v ∈ Parameter := ⟨hv.1, hv.2.trans h₁.2⟩
  have hw' : w ∈ Parameter := ⟨h₁.1.trans hw.1, hw.2⟩
  have hm : v = level b := by
    rcases (point_eq_iff hv' hw').mp he.symm with h | ⟨-, h | h⟩
    · linarith [h.2, hw.1]
    · linarith [hv.2, hw.1]
    · exact reflected_no_cross hb hv.2 hw.1 h
  have hm' := (point_mem_marks_iff (s := s) hv' b).mpr hm
  refine ⟨_, hD.1, ?_⟩
  cases b
  · exact Or.inl hm'
  · exact Or.inr hm'

/-- The union of the two disjoint closed shore sets is not a shore set. -/
theorem not_isShoreSet_union : ¬ @IsShoreSet Space metric (marks false ∪ marks true) := by
  let _ := metric
  intro h
  obtain ⟨K, hc, hk, hd, ⟨x, hx, hu⟩, ⟨y, hy, hv⟩⟩ :=
    h.meets_pair (isOpen_tipOpen false) (isOpen_tipOpen true)
      (nonempty_tipOpen false) (nonempty_tipOpen true)
  obtain ⟨s, t, ht, rfl, hs, hh⟩ := mem_tipOpen hu
  obtain ⟨z, u, hz, rfl, hu, -⟩ := mem_tipOpen hv
  have hne : s ≠ z := fun e ↦ Bool.false_ne_true (hs.symm.trans ((congrFun e 0).trans hu))
  have hr := bouquet.root_mem hk.isPreconnected hne hx ⟨t, ht, rfl⟩ hy ⟨u, hz, rfl⟩
  obtain ⟨_, h₁, h₂⟩ := meets_marks hc hk.isPreconnected hr ht hh hx
  exact Set.disjoint_left.mp hd h₁ h₂

end TopologyByExample.ShoreSets
