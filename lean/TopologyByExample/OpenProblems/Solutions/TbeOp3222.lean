/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-!
# 2-pseudocompact paratopological groups of countable pseudocharacter are topological groups

We prove `ArhangelskiiTkachenkoGroups1.At232TwoPseudocompactT1ParaCountablePseudocharIsGroup`,
Open Problem 2.3.2 of Arhangel'skii--Tkachenko (Question B of Alas--Sanchis): every
2-pseudocompact `T₁` paratopological group `G` of countable pseudocharacter is a topological
group. The result and the argument below are due to Ravsky.

## Proof

Only continuity of inversion needs proof, and it suffices to prove it at `1`.

* For every open `V ∋ 1` we have `closure V⁻¹ ⊆ (V * V)⁻¹`: if `z ∈ closure V⁻¹`, the open
  neighbourhood `z V` of `z` meets `V⁻¹`, so `z⁻¹ ∈ V * V`.
* Countable pseudocharacter at `1` gives open sets `Pₙ ∋ 1` with `⋂ Pₙ = {1}`. Choose open
  `Vₙ ∋ 1` with `V₀ = P₀` and `Vₙ₊₁ * Vₙ₊₁ ⊆ Vₙ ∩ Pₙ₊₁`. By the previous point,
  `⋂ closure Vₙ⁻¹ = {1}`.
* If inversion is not continuous at `1`, there is an open `U ∋ 1` such that `U⁻¹` is not a
  neighbourhood of `1`. Pick an open `W ∋ 1` with `W * W ⊆ U`, so `closure W⁻¹ ⊆ U⁻¹`. The
  sets `Oₙ = Vₙ \ closure W⁻¹` are open, decreasing and nonempty, so by 2-pseudocompactness some
  `y` lies in the closure of every `Oₙ` for the conjugate topology; that is, `y⁻¹` lies in every
  `closure Oₙ⁻¹ ⊆ closure Vₙ⁻¹`. Hence `y⁻¹ = 1`, but the neighbourhood `W` of `1` misses
  `O₀⁻¹`, a contradiction.

## References

* A. Ravsky, *The topological and algebraical properties of paratopological groups*,
  arXiv:1003.5343v1, Proposition 5.
* T. Banakh, A. Ravsky, arXiv:1003.5343v9, Proposition 3.24.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Cardinal Pointwise

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3222

open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- In a group with continuous multiplication, `closure V⁻¹ ⊆ (V * V)⁻¹` for every open
`V ∋ 1`. -/
theorem closure_inv_subset_inv_mul [ContinuousMul G] {V : Set G} (hV : IsOpen V)
    (h1 : (1 : G) ∈ V) : closure V⁻¹ ⊆ (V * V)⁻¹ := by
  intro z hz
  have ho : IsOpen ((fun x ↦ z⁻¹ * x) ⁻¹' V) := hV.preimage (continuous_const.mul continuous_id)
  obtain ⟨x, hxV, hxinv⟩ :=
    mem_closure_iff.1 hz _ ho (by simpa only [mem_preimage, inv_mul_cancel] using h1)
  rw [Set.mem_inv]
  exact ⟨_, hxV, _, Set.mem_inv.1 hxinv, by group⟩

/-- In a group with continuous multiplication, inversion is continuous as soon as it is
continuous at `1`. -/
theorem continuous_inv_of_tendsto_one [ContinuousMul G]
    (h : Tendsto (fun x : G ↦ x⁻¹) (𝓝 1) (𝓝 1)) : Continuous (fun x : G ↦ x⁻¹) := by
  refine continuous_iff_continuousAt.2 fun x ↦ ?_
  have h₁ : Tendsto (fun y : G ↦ x⁻¹ * y) (𝓝 x) (𝓝 1) := by
    have h : Tendsto (fun y : G ↦ x⁻¹ * y) (𝓝 x) (𝓝 (x⁻¹ * x)) :=
      tendsto_const_nhds.mul tendsto_id
    rwa [inv_mul_cancel] at h
  have h₂ := (h.comp h₁).mul_const x⁻¹
  rw [one_mul] at h₂
  refine h₂.congr fun y ↦ ?_
  simp only [Function.comp_apply]
  group

/-- A `T₁` space of countable pseudocharacter: the point `1` is the intersection of a sequence of
open sets. -/
theorem exists_seq_of_topPseudocharacter_le [T1Space G]
    (h : topPseudocharacter G ≤ ℵ₀) :
    ∃ P : ℕ → Set G, (∀ n, IsOpen (P n)) ∧ (⋂ n, P n) = {1} := by
  set S : Set Cardinal := {κ | ∃ 𝒰 : Set (Set G), (∀ U ∈ 𝒰, IsOpen U) ∧ ⋂₀ 𝒰 = {1} ∧ #𝒰 = κ}
  have hS : S.Nonempty := by
    refine ⟨_, {U | ∃ y : G, y ≠ 1 ∧ U = {y}ᶜ}, ?_, ?_, rfl⟩
    · rintro U ⟨y, -, rfl⟩
      exact isOpen_compl_singleton
    · ext x
      simp only [mem_sInter, mem_ofPred_eq, mem_singleton_iff]
      refine ⟨fun hx ↦ ?_, ?_⟩
      · by_contra hx1
        exact hx _ ⟨x, hx1, rfl⟩ rfl
      · rintro rfl U ⟨y, hy, rfl⟩
        exact (mem_compl_singleton_iff).2 hy.symm
  have hle : sInf S ≤ ℵ₀ :=
    (le_ciSup (Cardinal.bddAbove_of_small) (1 : G)).trans h
  obtain ⟨𝒰, hopen, hinter, hcard⟩ := csInf_mem hS
  have hcount : (insert Set.univ 𝒰).Countable :=
    (Cardinal.le_aleph0_iff_set_countable.1 (hcard.trans_le hle)).insert Set.univ
  obtain ⟨P, hP⟩ := hcount.exists_eq_range (insert_nonempty _ _)
  refine ⟨P, fun n ↦ ?_, ?_⟩
  · have hn : P n ∈ insert Set.univ 𝒰 := hP ▸ mem_range_self n
    rcases hn with hn | hn
    · exact hn ▸ isOpen_univ
    · exact hopen _ hn
  · rw [← sInter_range, ← hP, sInter_insert, univ_inter, hinter]

/-- The answer to Open Problem 2.3.2 of Arhangel'skii--Tkachenko is positive. -/
theorem proved : At232TwoPseudocompactT1ParaCountablePseudocharIsGroup := by
  intro G _ _ hmul _ h2pc hψ
  have : ContinuousMul G := ⟨hmul⟩
  obtain ⟨P, hPo, hPinter⟩ := exists_seq_of_topPseudocharacter_le hψ
  -- a square root of every open neighbourhood of `1`
  have hsq : ∀ U : Set G, ∃ W : Set G, IsOpen W ∧ (1 : G) ∈ W ∧
      (IsOpen U ∧ (1 : G) ∈ U → W * W ⊆ U) := by
    intro U
    by_cases hU : IsOpen U ∧ (1 : G) ∈ U
    · obtain ⟨W, hWo, hW1, hWW⟩ := exists_open_nhds_one_mul_subset (hU.1.mem_nhds hU.2)
      exact ⟨W, hWo, hW1, fun _ ↦ hWW⟩
    · exact ⟨univ, isOpen_univ, mem_univ _, fun h ↦ absurd h hU⟩
  choose sq hsqo hsq1 hsqsq using hsq
  have hP1 : ∀ n, (1 : G) ∈ P n := fun n ↦ by
    have : (1 : G) ∈ ⋂ n, P n := hPinter ▸ rfl
    exact mem_iInter.1 this n
  let V : ℕ → Set G := fun n ↦ Nat.rec (P 0) (fun n Vn ↦ sq (Vn ∩ P (n + 1))) n
  have hV : ∀ n, IsOpen (V n) ∧ (1 : G) ∈ V n := by
    intro n
    induction n with
    | zero => exact ⟨hPo 0, hP1 0⟩
    | succ n ih => exact ⟨hsqo _, hsq1 _⟩
  have hVsq : ∀ n, V (n + 1) * V (n + 1) ⊆ V n ∩ P (n + 1) := fun n ↦
    hsqsq _ ⟨(hV n).1.inter (hPo _), (hV n).2, hP1 _⟩
  have hself : ∀ {A : Set G}, (1 : G) ∈ A → A ⊆ A * A := fun h1 x hx ↦
    ⟨x, hx, 1, h1, mul_one x⟩
  have hVanti : Antitone V := antitone_nat_of_succ_le fun n ↦
    (hself (hV (n + 1)).2).trans ((hVsq n).trans inter_subset_left)
  have hVP : ∀ n, V n ⊆ P n := fun n ↦ by
    cases n with
    | zero => exact subset_rfl
    | succ n => exact (hself (hV (n + 1)).2).trans ((hVsq n).trans inter_subset_right)
  -- the closures of the `Vₙ⁻¹` meet in `{1}`
  have hVinter : ∀ z : G, (∀ n, z ∈ closure (V n)⁻¹) → z = 1 := by
    intro z hz
    have : z⁻¹ ∈ ⋂ n, P n := mem_iInter.2 fun n ↦ by
      have h := closure_inv_subset_inv_mul (hV (n + 1)).1 (hV (n + 1)).2 (hz (n + 1))
      exact hVP n (((hVsq n).trans inter_subset_left) (Set.mem_inv.1 h))
    rw [hPinter, mem_singleton_iff] at this
    exact inv_eq_one.1 this
  -- inversion is continuous at `1`
  have hinv1 : Tendsto (fun x : G ↦ x⁻¹) (𝓝 1) (𝓝 1) := by
    refine tendsto_nhds.2 fun U hUo hU1 ↦ ?_
    by_contra hU
    obtain ⟨W, hWo, hW1, hWW⟩ := exists_open_nhds_one_mul_subset (hUo.mem_nhds hU1)
    set C := closure W⁻¹
    have hCU : C ⊆ U⁻¹ := (closure_inv_subset_inv_mul hWo hW1).trans (inv_subset_inv.2 hWW)
    let O : ℕ → Set G := fun n ↦ V n \ C
    have hO : ∀ n, IsOpen (O n) ∧ (O n).Nonempty := fun n ↦ by
      refine ⟨(hV n).1.sdiff isClosed_closure, ?_⟩
      by_contra hne
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hne
      exact hU (mem_of_superset ((hV n).1.mem_nhds (hV n).2) (hne.trans hCU))
    obtain ⟨y, hy⟩ := h2pc.1 O (fun m n hmn ↦ sdiff_subset_sdiff_left (hVanti hmn)) hO
    rw [mem_iInter] at hy
    have hyc : ∀ n, y⁻¹ ∈ closure ((fun x : G ↦ x⁻¹) '' O n) := fun n ↦
      closure_induced.1 (hy n)
    have hy1 : y⁻¹ = 1 := hVinter _ fun n ↦ closure_mono (by
      rw [image_inv_eq_inv]
      exact inv_subset_inv.2 sdiff_subset) (hyc n)
    obtain ⟨w, hwW, x, ⟨-, hxC⟩, rfl⟩ :=
      mem_closure_iff.1 (hyc 0) W hWo (hy1 ▸ hW1)
    exact hxC (subset_closure (by simpa only [Set.mem_inv] using hwW))
  exact { toContinuousMul := ⟨hmul⟩
          toContinuousInv := ⟨continuous_inv_of_tendsto_one hinv1⟩ }

end TopologyByExample.OpenProblems.Solutions.TbeOp3222
