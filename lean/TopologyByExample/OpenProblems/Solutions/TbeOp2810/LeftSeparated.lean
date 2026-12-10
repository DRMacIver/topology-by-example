/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import Mathlib.SetTheory.Cardinal.Order

/-!
# Left-separation from finitely supported coordinates

Let `X` be a topological space and `h : X → (X → Circle)` an injective map such that each
coordinate `x ↦ h x i` is continuous, each `h x` differs from `1` at only finitely many
coordinates, and all values of `h` lie in a fixed countable subset `D` of the circle. Then `X` is
left-separated: it carries a well-order whose initial segments `{y | y < x}` are closed.

Write `S(x)` for the finite support of `h x`. For a fixed finite set `S`, the points with
`S(x) = S` are determined by the restriction of `h x` to `S`, so there are countably many of them;
number them injectively by natural numbers `e(x)`. Order `X` lexicographically by the size of
`S(x)`, then by `S(x)` in a fixed well-order of the finite subsets, then by `e(x)`. Given `z`, the
set of `y` with `h y i ≠ 1` for every `i ∈ S(z)` and differing from the finitely many `w` with
`S(w) = S(z)` and `e(w) < e(z)` is an open neighbourhood of `z` contained in `{y | z ≤ y}`. Hence
every final segment `{y | x ≤ y}` is open.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) for Open
Problem 9.9.4 of Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008),
whose text was not consulted, and checked by the agents and by Lean. Not claimed as new; not
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Function Set
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2810.LeftSeparated

/-- A space admitting an injective map into `X → Circle` with continuous coordinates, finite
supports and values in a countable set is left-separated. -/
theorem isLeftSeparated_of_finite_support {X : Type*} [TopologicalSpace X] (h : X → X → Circle)
    (hinj : Injective h) (D : Set Circle) (hD : D.Countable) (hfin : ∀ x, {i | h x i ≠ 1}.Finite)
    (hval : ∀ x i, h x i ∈ D) (hcont : ∀ i, Continuous fun x => h x i) : IsLeftSeparated X := by
  classical
  set S : X → Finset X := fun x => (hfin x).toFinset with hS_def
  have hS : ∀ x i, i ∈ S x ↔ h x i ≠ 1 := fun x i => (hfin x).mem_toFinset
  -- Each fibre of `S` is countable.
  have hfib : ∀ T : Finset X, {x | S x = T}.Countable := by
    intro T
    refine MapsTo.countable_of_injOn (f := fun x (i : T) => h x i)
      (t := {g : T → Circle | ∀ i, g i ∈ D}) (fun x _ i => hval x i) ?_
      (countable_pi fun _ => hD)
    intro x hx y hy hxy
    apply hinj
    funext i
    by_cases hi : i ∈ T
    · exact congrFun hxy ⟨i, hi⟩
    · have hx' : h x i = 1 := by
        by_contra hne
        exact hi (hx ▸ (hS x i).2 hne)
      have hy' : h y i = 1 := by
        by_contra hne
        exact hi (hy ▸ (hS y i).2 hne)
      rw [hx', hy']
  choose E hE using fun T => countable_iff_exists_injOn.1 (hfib T)
  set e : X → ℕ := fun x => E (S x) x with he_def
  have he : ∀ x y, S x = S y → e x = e y → x = y := by
    intro x y hxy hexy
    refine hE (S x) rfl hxy.symm ?_
    simp only [he_def] at hexy
    rw [hxy] at hexy ⊢
    exact hexy
  set key : X → ℕ ×ₗ (Cardinal ×ₗ ℕ) :=
    fun x => toLex ((S x).card, toLex (embeddingToCardinal (S x), e x)) with hkey_def
  have hkey : Injective key := by
    intro x y hxy
    simp only [hkey_def, toLex_inj, Prod.mk.injEq] at hxy
    have hSxy := embeddingToCardinal.injective hxy.2.1
    exact he x y hSxy hxy.2.2
  let ord : LinearOrder X := LinearOrder.lift' key hkey
  have hle : ∀ a b : X, a ≤ b ↔ key a ≤ key b := fun _ _ => Iff.rfl
  have hwf : WellFoundedLT X := InvImage.wf key wellFounded_lt
  have hne : ∀ w : X, IsOpen {y | y ≠ w} := by
    intro w
    have : {y | y ≠ w} = ⋃ i, {y | h y i ≠ h w i} := by
      ext y
      simp only [mem_ofPred_eq, mem_iUnion, ← hinj.ne_iff, Function.ne_iff]
    rw [this]
    exact isOpen_iUnion fun i => isOpen_ne_fun (hcont i) continuous_const
  refine ⟨ord, hwf, fun x => ?_⟩
  rw [← isOpen_compl_iff]
  refine isOpen_iff_forall_mem_open.2 fun z hz => ?_
  simp only [mem_compl_iff, mem_ofPred_eq, not_lt] at hz
  set P : Set X := {w | S w = S z ∧ e w < e z} with hP_def
  have hPfin : P.Finite := by
    refine Set.Finite.of_finite_image (f := e) ((Set.finite_Iio (e z)).subset ?_) ?_
    · rintro _ ⟨w, hw, rfl⟩
      exact hw.2
    · intro a ha b hb hab
      exact he a b (ha.1.trans hb.1.symm) hab
  refine ⟨{y | ∀ i ∈ S z, h y i ≠ 1} ∩ {y | ∀ w ∈ P, y ≠ w}, ?_, ?_, ?_⟩
  · rintro y ⟨hy1, hy2⟩
    simp only [mem_compl_iff, mem_ofPred_eq, not_lt]
    refine hz.trans ?_
    have hsub : S z ⊆ S y := fun i hi => (hS y i).2 (hy1 i hi)
    rw [hle]
    rcases lt_or_eq_of_le (Finset.card_le_card hsub) with hcard | hcard
    · exact le_of_lt (Prod.Lex.toLex_lt_toLex.2 (Or.inl hcard))
    · have hSeq : S z = S y := Finset.eq_of_subset_of_card_le hsub hcard.ge
      have hezy : e z ≤ e y := by
        by_contra hlt'
        exact hy2 y ⟨hSeq.symm, lt_of_not_ge hlt'⟩ rfl
      simp only [hkey_def, hSeq]
      exact Prod.Lex.toLex_le_toLex.2 (Or.inr ⟨rfl, Prod.Lex.toLex_le_toLex.2 (Or.inr ⟨rfl, hezy⟩)⟩)
  · refine IsOpen.inter ?_ ?_
    · have : {y | ∀ i ∈ S z, h y i ≠ 1} = ⋂ i ∈ S z, {y | h y i ≠ 1} := by
        ext y
        simp
      rw [this]
      exact isOpen_biInter_finset fun i _ => isOpen_ne_fun (hcont i) continuous_const
    · have : {y | ∀ w ∈ P, y ≠ w} = ⋂ w ∈ P, {y | y ≠ w} := by
        ext y
        simp
      rw [this]
      exact hPfin.isOpen_biInter fun w _ => hne w
  · refine ⟨fun i hi => (hS z i).1 hi, fun w hw hzw => ?_⟩
    rw [← hzw] at hw
    exact lt_irrefl _ hw.2

end TopologyByExample.OpenProblems.Solutions.TbeOp2810.LeftSeparated
