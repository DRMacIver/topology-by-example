/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitTreeTraces
public import TopologyByExample.Theorems.FunctionallyCountable

/-!
# Real images of the family space of branches and thin sets

An infinite family of branches has a convergent subsequence of distinct branches.
By choosing one sufficiently long initial segment of each, avoiding their limit
branch, we produce an infinite thin set. Consequently every neighbourhood of the
common real value at the thin traces misses only finitely many branch values
outside its closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function
open TopologyByExample.PsiSpace TopologyByExample.StoneCechNaturals

namespace TopologyByExample.SplitTreeTraces

/-- Branches meeting a given set infinitely often. -/
def frequentBranches (D : Set ℕ) := {b | (D ∩ branch b).Infinite}

private theorem nearby_branch {B : Set (ℕ → Bool)} {x : ℕ → Bool} (hx : AccPt x (𝓟 B))
    (n : ℕ) : ∃ b ∈ B, b ≠ x ∧ ∀ k < n, b k = x k := by
  let U (k : ℕ) := (fun b : ℕ → Bool ↦ b k) ⁻¹' {x k}
  have ho (k : ℕ) : IsOpen (U k) :=
    (isOpen_discrete ({x k} : Set Bool)).preimage (continuous_apply k)
  have h := (finite_Iio n).isOpen_biInter fun k _ ↦ ho k
  obtain ⟨b, ⟨hb, hb'⟩, hne⟩ := accPt_iff_nhds.mp hx _
    (h.mem_nhds (mem_iInter₂.mpr fun _ _ ↦ rfl))
  exact ⟨b, hb', hne, fun k hk ↦ mem_iInter₂.mp hb k hk⟩

private theorem pick_node {x b : ℕ → Bool} {D : Set ℕ} (hb : b ∈ frequentBranches D)
    (hne : b ≠ x) (n : ℕ) :
    ∃ m > n, n < code b m ∧ code b m ∈ D ∧ code b m ∉ branch x := by
  have he := ((finite_branch_inter hne).union (finite_Iic n)).union
    ((finite_Iic n).image (code b))
  obtain ⟨_, ⟨hd, m, rfl⟩, h⟩ := (Set.Infinite.sdiff hb he).nonempty
  exact ⟨m, not_le.mp fun hl ↦ h (Or.inr ⟨m, hl, rfl⟩),
    not_le.mp fun hl ↦ h (Or.inl (Or.inr hl)), hd,
    fun hm ↦ h (Or.inl (Or.inl ⟨mem_range_self m, hm⟩))⟩

/-- Infinitely many infinite intersections give an infinite thin subset. -/
theorem exists_infinite_thin {D : Set ℕ} (hD : (frequentBranches D).Infinite) :
    ∃ E ⊆ D, E.Infinite ∧ Thin E := by
  obtain ⟨x, -, hx⟩ := isCompact_univ.isCountablyCompact.exists_accPt_of_infinite
    (subset_univ _) hD
  choose b hb hne he using nearby_branch hx
  choose m hmn hgt hd hn using fun n ↦ pick_node (hb n) (hne n) n
  let e (n : ℕ) := code (b n) (m n)
  refine ⟨range e, range_subset_iff.mpr hd, ?_, ?_⟩
  · intro hf
    obtain ⟨k, hk⟩ := hf.bddAbove
    exact (hgt k).not_ge (hk (mem_range_self k))
  intro z
  by_cases h : x = z
  · subst z
    refine finite_empty.subset ?_
    rintro _ ⟨⟨n, rfl⟩, hz⟩
    exact (hn n hz).elim
  obtain ⟨k, hk⟩ := Function.ne_iff.mp h
  refine ((finite_Iic k).image e).subset ?_
  rintro _ ⟨⟨n, rfl⟩, j, hj⟩
  refine ⟨n, ?_, rfl⟩
  apply mem_Iic.mpr
  apply not_lt.mp
  intro hkn
  have hc : branchCode z j = branchCode (b n) (m n) :=
    Nat.eq_of_mul_eq_mul_left (by decide : 0 < 2) hj
  exact hk ((he n k hkn).symm.trans ((eq_of_branchCode_eq hc).2 k (hkn.trans (hmn n))).symm)

/-- The trace consisting of the odd numbers. -/
noncomputable def spine : family := ⟨odds, Or.inr ⟨Subset.rfl, thin_odds⟩⟩

variable {f : Space → ℝ}

private theorem finite_exceptions (hf : Continuous f) (A : family)
    {U : Set ℝ} (hU : IsOpen U) (ha : f (point A) ∈ U) :
    (A.val \ (f ∘ nat) ⁻¹' U).Finite :=
  isOpen_iff.mp (hU.preimage hf) A ha

/-- All traces through the odds have the same real value. -/
theorem value_at_spine (hf : Continuous f) (A : family) (ha : odds ⊆ A.val) :
    f (point A) = f (point spine) := by
  by_contra h
  obtain ⟨U, V, hU, hV, hu, hv, hd⟩ := t2_separation h
  apply infinite_trace _ spine.property
  apply ((finite_exceptions hf A hU hu).union (finite_exceptions hf spine hV hv)).subset
  intro n hn
  by_cases hmem : f (nat n) ∈ U
  · exact Or.inr ⟨hn, disjoint_left.mp hd hmem⟩
  · exact Or.inl ⟨ha hn, hmem⟩

private theorem finite_bad_branches (hf : Continuous f) {V : Set ℝ} (hV : IsOpen V)
    (hv : f (point spine) ∈ V) :
    (frequentBranches ((f ∘ nat) ⁻¹' Vᶜ)).Finite := by
  by_contra h
  obtain ⟨E, he, hi, ht⟩ := exists_infinite_thin h
  let A : family := ⟨_, thin_union_odds ht⟩
  have ha : f (point A) ∈ V := by
    rw [value_at_spine hf A subset_union_right]
    exact hv
  exact hi ((finite_exceptions hf A hV ha).subset fun _ hn ↦ ⟨Or.inl hn, he hn⟩)

/-- Only countably many branches can take a value distinct from the common value. -/
theorem countable_exceptional (hf : Continuous f) :
    {b | f (point (trace b)) ≠ f (point spine)}.Countable := by
  let V (n : ℕ) := Metric.ball (f (point spine)) (1 / (n + 1 : ℝ))
  have hc (n : ℕ) : (frequentBranches ((f ∘ nat) ⁻¹' (V n)ᶜ)).Countable :=
    (finite_bad_branches hf Metric.isOpen_ball (Metric.mem_ball_self (by positivity))).countable
  refine (countable_iUnion hc).mono ?_
  intro b hb
  obtain ⟨U, W, hU, hW, hu, hw, hd⟩ := t2_separation (show
    f (point (trace b)) ≠ f (point spine) from hb)
  obtain ⟨n, -, hn⟩ := Metric.nhds_basis_ball_inv_nat_succ.mem_iff.mp (hW.mem_nhds hw)
  refine mem_iUnion.mpr ⟨n, ?_⟩
  apply ((infinite_branch b).sdiff (finite_exceptions hf (trace b) hU hu)).mono
  intro i hi
  have hm : f (nat i) ∈ U := by
    by_contra h
    exact hi.2 ⟨hi.1, h⟩
  exact ⟨fun h ↦ disjoint_left.mp hd hm (hn h), hi.1⟩

/-- Every continuous real image is countable. -/
theorem functionallyCountable : FunctionallyCountable Space := by
  intro f hf
  have hc := (countable_exceptional hf).image fun b ↦ f (point (trace b))
  refine ((countable_range (f ∘ nat)).union (hc.insert (f (point spine)))).mono ?_
  rintro _ ⟨x, rfl⟩
  rcases x with n | ⟨D, ⟨b, rfl⟩ | ⟨ho, -⟩⟩
  · exact Or.inl ⟨n, rfl⟩
  · by_cases h : f (point (trace b)) = f (point spine)
    · exact Or.inr (Or.inl h)
    · exact Or.inr (Or.inr ⟨b, h, rfl⟩)
  · exact Or.inr (Or.inl (value_at_spine hf _ ho))

end TopologyByExample.SplitTreeTraces
