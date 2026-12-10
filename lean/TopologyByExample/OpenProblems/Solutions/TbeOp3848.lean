/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# Monotonically dually countable GO-spaces have character at most `ℵ₁`

Problem TBE-OP-3848 (Porter, Question 7) asks whether a monotonically dually countable GO-space
can have character at least `ℵ₂`. The answer is no: `topCharacter_le_aleph_one_of_isGOSpace_of_mdc`
shows that every monotonically dually countable GO-space has character at most `ℵ₁`.

Fix a point `p`. If the set `L` of points below `p` had no cofinal subset of size at most `ℵ₁`,
then every subset of `L` of size at most `ℵ₁` would have a strict upper bound in `L`. Choose
`b x ∈ L` above each `x ∈ L`, and for `a ∈ L` consider the neighbourhood assignment `U a` sending
`x < p` to `(-∞, b x)`, `x > p` to `(p, ∞)` and `p` to `(a, ∞)`. These assignments shrink as `a`
grows, so the sets `s (U a)` grow; their union `D` is countable, since otherwise `ℵ₁` of its
points would already lie in a single `s (U a)`. The countable set of values `b x` for `x ∈ D`
below `p` has a strict upper bound `a ∈ L`, and `a` is then covered by no `U a x` with
`x ∈ s (U a)`, a contradiction. Hence `L` has a cofinal subset of size at most `ℵ₁`, and dually the
points above `p` have a coinitial subset of size at most `ℵ₁`. The open rays determined by these
two subsets, together with `[p, ∞)` and `(-∞, p]`, give by intersection a neighbourhood base at
`p` of size at most `ℵ₁`, using a convex basic neighbourhood inside any given neighbourhood.

## Main results

* `topCharacter_le_aleph_one_of_isGOSpace_of_mdc`: the character of a monotonically dually
  countable GO-space is at most `ℵ₁`.
* `disproved`: there is no monotonically dually countable GO-space of character at least `ℵ₂`.

## References and sources

* J. E. Porter, "Monotone properties defined by open neighborhood assignments", *Questions and
  Answers in General Topology* 28 (2010), 161–166, Definition 2, Theorem 6 and Question 7 (read).
  Porter shows that `ω₂ + 1` is not monotonically dually countable and leaves the general
  question open; no published source recording its answer was found.

The argument here, which extends the idea of Porter's Theorem 6 to the two sides of an arbitrary
point of a GO-space, was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help
on this problem, and checked by the agents and by Lean. Not claimed as new; not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3848

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ1

section Order

variable {X : Type} [TopologicalSpace X] [LinearOrder X]

/-- In a monotonically dually countable linearly ordered space with open rays, the points below
`p` have a cofinal subset of cardinality at most `ℵ₁`. -/
theorem exists_cofinal_Iio_mk_le_aleph_one (hlt : ∀ c : X, IsOpen (Iio c))
    (hgt : ∀ c : X, IsOpen (Ioi c)) (hM : IsMonotonicallyDuallyCountable X) (p : X) :
    ∃ C ⊆ Iio p, #C ≤ ℵ₁ ∧ ∀ x < p, ∃ c ∈ C, x ≤ c := by
  obtain ⟨s, hsc, hsm⟩ := hM
  by_contra hne
  -- every subset of `Iio p` of size at most `ℵ₁` has a strict upper bound below `p`
  have hub : ∀ S ⊆ Iio p, #S ≤ ℵ₁ → ∃ a < p, ∀ y ∈ S, y < a := by
    intro S hS hSc
    by_contra h
    push Not at h
    exact hne ⟨S, hS, hSc, h⟩
  have hb : ∀ x, ∃ y, x < p → x < y ∧ y < p := by
    intro x
    by_cases hx : x < p
    · obtain ⟨a, ha, hxa⟩ := hub {x} (by simpa using hx)
        (by simpa using (aleph0_lt_aleph_one.trans' one_lt_aleph0).le)
      exact ⟨a, fun _ => ⟨hxa x rfl, ha⟩⟩
    · exact ⟨x, fun h => (hx h).elim⟩
  choose b hb using hb
  let U : X → X → Set X := fun a x =>
    if x < p then Iio (b x) else if p < x then Ioi p else Ioi a
  have hU : ∀ a < p, ∀ x, IsOpen (U a x) ∧ x ∈ U a x := by
    intro a ha x
    simp only [U]
    split_ifs with h1 h2
    · exact ⟨hlt _, (hb x h1).1⟩
    · exact ⟨hgt _, h2⟩
    · have : x = p := le_antisymm (not_lt.mp h2) (not_lt.mp h1)
      exact ⟨hgt _, this ▸ ha⟩
  have hmono : ∀ a a', a < p → a' < p → a ≤ a' → s (U a) ⊆ s (U a') := by
    intro a a' ha ha' haa'
    refine hsm _ _ (hU a ha) (hU a' ha') fun x => ?_
    simp only [U]
    split_ifs
    · exact le_rfl
    · exact le_rfl
    · exact Ioi_subset_Ioi haa'
  let D : Set X := ⋃ a ∈ Iio p, s (U a)
  have hD : D.Countable := by
    by_contra hDc
    have h1 : ℵ₁ ≤ #D := by
      rw [← le_aleph0_iff_set_countable] at hDc
      exact not_lt.mp fun h => hDc (lt_aleph_one_iff.mp h)
    obtain ⟨E, hED, hE⟩ := le_mk_iff_exists_subset.mp h1
    have hex : ∀ e : E, ∃ a, a < p ∧ (e : X) ∈ s (U a) := by
      intro e
      have := hED e.property
      simp only [D, mem_iUnion] at this
      obtain ⟨a, ha, he⟩ := this
      exact ⟨a, ha, he⟩
    choose f hf using hex
    obtain ⟨a, ha, hfa⟩ := hub (range f) (by rintro _ ⟨e, rfl⟩; exact (hf e).1)
      (mk_range_le.trans hE.le)
    have hEs : E ⊆ s (U a) := fun e he =>
      hmono _ _ (hf ⟨e, he⟩).1 ha (hfa _ ⟨⟨e, he⟩, rfl⟩).le (hf ⟨e, he⟩).2
    have := (mk_le_mk_of_subset hEs).trans
      (le_aleph0_iff_set_countable.mpr (hsc _ (hU a ha)).1)
    rw [hE] at this
    exact absurd this (not_le.mpr aleph0_lt_aleph_one)
  obtain ⟨a, ha, hSa⟩ := hub (b '' (D ∩ Iio p)) (by rintro _ ⟨x, hx, rfl⟩; exact (hb x hx.2).2)
    ((le_aleph0_iff_set_countable.mpr ((hD.mono inter_subset_left).image b)).trans
      aleph0_lt_aleph_one.le)
  have hcov := (hsc _ (hU a ha)).2
  have : a ∈ ⋃ x ∈ s (U a), U a x := hcov ▸ mem_univ a
  simp only [mem_iUnion] at this
  obtain ⟨x, hxs, hax⟩ := this
  have hxD : x ∈ D := mem_biUnion (show a ∈ Iio p from ha) hxs
  simp only [U] at hax
  split_ifs at hax with h1 h2
  · exact lt_asymm hax (hSa _ ⟨x, ⟨hxD, h1⟩, rfl⟩)
  · exact lt_asymm ha hax
  · exact lt_irrefl a hax

/-- In a monotonically dually countable linearly ordered space with open rays, for each point `p`
there are at most `ℵ₁` open sets containing `p` such that every open convex set `V` containing `p`
contains the part below `p` of one of them. -/
theorem exists_left_family (hlt : ∀ c : X, IsOpen (Iio c)) (hgt : ∀ c : X, IsOpen (Ioi c))
    (hM : IsMonotonicallyDuallyCountable X) (p : X) :
    ∃ 𝓛 : Set (Set X), #𝓛 ≤ ℵ₁ ∧ ∀ V : Set X, IsOpen V → V.OrdConnected → p ∈ V →
      ∃ Λ ∈ 𝓛, IsOpen Λ ∧ p ∈ Λ ∧ ∀ w ∈ Λ, w ≤ p → w ∈ V := by
  obtain ⟨C, hCp, hCc, hC⟩ := exists_cofinal_Iio_mk_le_aleph_one hlt hgt hM p
  refine ⟨Ioi '' C ∪ {Ici p}, ?_, ?_⟩
  · refine (mk_union_le _ _).trans (add_le_of_le aleph0_lt_aleph_one.le
      (mk_image_le.trans hCc) ?_)
    rw [mk_singleton]
    exact (aleph0_lt_aleph_one.trans' one_lt_aleph0).le
  · intro V hV hVc hpV
    by_cases h : ∃ z ∈ V, z < p
    · obtain ⟨z, hzV, hzp⟩ := h
      obtain ⟨c, hcC, hzc⟩ := hC z hzp
      refine ⟨Ioi c, Or.inl ⟨c, hcC, rfl⟩, hgt c, hCp hcC, fun w hw hwp => ?_⟩
      exact hVc.out hzV hpV ⟨hzc.trans (le_of_lt hw), hwp⟩
    · push Not at h
      refine ⟨Ici p, Or.inr rfl, ?_, mem_Ici.mpr le_rfl, fun w hw hwp => ?_⟩
      · have : Ici p = V ∪ Ioi p := by
          ext w
          simp only [mem_Ici, mem_union, mem_Ioi]
          constructor
          · intro hw
            rcases hw.lt_or_eq with hw | rfl
            · exact Or.inr hw
            · exact Or.inl hpV
          · rintro (hw | hw)
            · exact h w hw
            · exact hw.le
        rw [this]
        exact hV.union (hgt p)
      · rwa [le_antisymm hwp hw]

/-- A monotonically dually countable linearly ordered space with open rays and a basis of convex
sets has character at most `ℵ₁` at every point. -/
theorem topCharacterAt_le_aleph_one (hlt : ∀ c : X, IsOpen (Iio c))
    (hgt : ∀ c : X, IsOpen (Ioi c)) (hM : IsMonotonicallyDuallyCountable X)
    {B : Set (Set X)} (hB : TopologicalSpace.IsTopologicalBasis B)
    (hconv : ∀ U ∈ B, OrdConnected U) (p : X) : topCharacterAt X p ≤ ℵ₁ := by
  obtain ⟨𝓛, h𝓛c, h𝓛⟩ := exists_left_family hlt hgt hM p
  obtain ⟨𝓡, h𝓡c, h𝓡⟩ := exists_left_family (X := Xᵒᵈ) (fun c => hgt (OrderDual.ofDual c))
    (fun c => hlt (OrderDual.ofDual c)) hM (OrderDual.toDual p)
  let 𝓡' : Set (Set X) := 𝓡
  let ℬ : Set (Set X) := {W ∈ image2 (· ∩ ·) 𝓛 𝓡' | IsOpen W ∧ p ∈ W}
  have hℬc : #ℬ ≤ ℵ₁ := by
    calc #ℬ ≤ #(image2 (· ∩ ·) 𝓛 𝓡') := mk_le_mk_of_subset fun W hW => hW.1
      _ ≤ #𝓛 * #𝓡' := mk_image2_le
      _ ≤ ℵ₁ * ℵ₁ := mul_le_mul' h𝓛c h𝓡c
      _ = ℵ₁ := mul_eq_self aleph0_lt_aleph_one.le
  unfold topCharacterAt
  refine (csInf_le' ?_).trans hℬc
  refine ⟨ℬ, fun W hW => hW.2, fun U hU hpU => ?_, rfl⟩
  obtain ⟨V, hVB, hpV, hVU⟩ := hB.exists_subset_of_mem_open hpU hU
  have hVo := hB.isOpen hVB
  have hVc := hconv V hVB
  obtain ⟨Λ, hΛ, hΛo, hpΛ, hΛV⟩ := h𝓛 V hVo hVc hpV
  have hVc' : @OrdConnected Xᵒᵈ _ V :=
    ⟨fun x hx y hy _ hz => hVc.out hy hx ⟨hz.2, hz.1⟩⟩
  obtain ⟨Ρ, hΡ, hΡo, hpΡ, hΡV⟩ := h𝓡 V hVo hVc' hpV
  refine ⟨Λ ∩ Ρ, ⟨⟨Λ, hΛ, Ρ, hΡ, rfl⟩, hΛo.inter hΡo, hpΛ, hpΡ⟩, fun w hw => hVU ?_⟩
  rcases le_total w p with hwp | hpw
  · exact hΛV w hw.1 hwp
  · exact hΡV (OrderDual.toDual w) hw.2 hpw

end Order

/-- In a GO-space the open rays `{z | z < c}` are open. -/
theorem isOpen_Iio_of_basis {X : Type} [TopologicalSpace X] [LinearOrder X] [T1Space X]
    {B : Set (Set X)} (hB : TopologicalSpace.IsTopologicalBasis B)
    (hconv : ∀ U ∈ B, OrdConnected U) (c : X) : IsOpen (Iio c) := by
  refine isOpen_iff_forall_mem_open.mpr fun x hx => ?_
  obtain ⟨V, hVB, hxV, hVc⟩ :=
    hB.exists_subset_of_mem_open (show x ∈ ({c}ᶜ : Set X) from (ne_of_lt hx))
      isClosed_singleton.isOpen_compl
  refine ⟨V, fun v hv => ?_, hB.isOpen hVB, hxV⟩
  by_contra hcv
  exact hVc ((hconv V hVB).out hxV hv ⟨le_of_lt hx, not_lt.mp hcv⟩) rfl

/-- In a GO-space the open rays `{z | c < z}` are open. -/
theorem isOpen_Ioi_of_basis {X : Type} [TopologicalSpace X] [LinearOrder X] [T1Space X]
    {B : Set (Set X)} (hB : TopologicalSpace.IsTopologicalBasis B)
    (hconv : ∀ U ∈ B, OrdConnected U) (c : X) : IsOpen (Ioi c) := by
  refine isOpen_iff_forall_mem_open.mpr fun x hx => ?_
  obtain ⟨V, hVB, hxV, hVc⟩ :=
    hB.exists_subset_of_mem_open (show x ∈ ({c}ᶜ : Set X) from (ne_of_gt hx))
      isClosed_singleton.isOpen_compl
  refine ⟨V, fun v hv => ?_, hB.isOpen hVB, hxV⟩
  by_contra hcv
  exact hVc ((hconv V hVB).out hv hxV ⟨not_lt.mp hcv, le_of_lt hx⟩) rfl

/-- Every monotonically dually countable GO-space has character at most `ℵ₁`. -/
theorem topCharacter_le_aleph_one_of_isGOSpace_of_mdc {X : Type} [TopologicalSpace X]
    (hGO : IsGOSpace X) (hM : IsMonotonicallyDuallyCountable X) : topCharacter X ≤ ℵ₁ := by
  obtain ⟨_, _, B, hB, hconv⟩ := hGO
  exact ciSup_le' fun p => topCharacterAt_le_aleph_one (isOpen_Iio_of_basis hB hconv)
    (isOpen_Ioi_of_basis hB hconv) hM hB hconv p

/-- Porter's Question 7 has a negative answer: no monotonically dually countable GO-space has
character at least `ℵ₂`. -/
theorem disproved : ¬ PorterMonotonicallyDuallyCountableGOCharGeAlephTwo := by
  rintro ⟨X, _, hGO, hM, hle⟩
  have h := hle.trans (topCharacter_le_aleph_one_of_isGOSpace_of_mdc hGO hM)
  rw [aleph_le_aleph] at h
  exact absurd h (by norm_num)

end TopologyByExample.OpenProblems.Solutions.TbeOp3848
