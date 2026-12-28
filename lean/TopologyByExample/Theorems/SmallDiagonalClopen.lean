/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SmallDiagonalTests
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# A clopen trace criterion for a small diagonal

Suppose the complement of a closed discrete set has every subset
of size at most continuum as the trace of a clopen set. Code the relevant
points of that complement by countably many such sets. The discrete remainder
allows us to handle the pairs on which the codes agree.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function
open Cardinal hiding univ

namespace TopologyByExample.SmallDiagonal

variable {X : Type*} [TopologicalSpace X] {R : Set X}

private theorem clopen_codes (ht : ∀ A ⊆ Rᶜ, #A ≤ 𝔠 → ∃ U, IsClopen U ∧ U ∩ Rᶜ = A)
    {H : Set X} (hh : #H ≤ 𝔠) :
    ∃ f : X → Set ℕ, InjOn f (H \ R) ∧ ∀ n, IsClopen {x | n ∈ f x} := by
  have hle : Nonempty (H ↪ Set ℕ) := lift_mk_le'.mp (by
    simpa only [lift_uzero, mk_set, mk_nat, two_power_aleph0, lift_continuum] using hh)
  obtain ⟨e⟩ := hle
  let g := extend (Subtype.val : H → X) e (fun _ ↦ ∅)
  let A (n : ℕ) := {x ∈ H \ R | n ∈ g x}
  have hA (n : ℕ) : A n ⊆ H := fun _ hx ↦ hx.1.1
  choose U ho he using fun n ↦ ht (A n) (fun _ hx ↦ hx.1.2)
    ((mk_le_mk_of_subset (hA n)).trans hh)
  let f (x : X) := {n | x ∈ U n}
  have hf (x : H) (hx : x.val ∉ R) : f x.val = e x := by
    have hg : g x.val = e x := Subtype.val_injective.extend_apply _ _ x
    ext n
    rw [← hg]
    have hm := Set.ext_iff.mp (he n) x.val
    simp only [A, mem_inter_iff, mem_compl_iff, mem_sdiff, mem_ofPred_eq, x.property, hx,
      not_false_eq_true, and_true, true_and] at hm
    exact hm
  refine ⟨f, fun x hx y hy h ↦ ?_, ho⟩
  exact congrArg Subtype.val (e.injective
    (((hf ⟨x, hx.1⟩ hx.2).symm.trans h).trans (hf ⟨y, hy.1⟩ hy.2)))

private theorem different_codes (f : X → Set ℕ) (ho : ∀ n, IsClopen {x | n ∈ f x}) :
    On {p : X × X | f p.1 ≠ f p.2} := by
  let A (n : ℕ) := {x | n ∈ f x}
  let D n := (A n ×ˢ (A n)ᶜ) ∪ ((A n)ᶜ ×ˢ A n)
  have hp (n) : On (D n) := by
    have hc : IsClosed (A n)ᶜ := (ho n).isOpen.isClosed_compl
    apply On.of_closed (((ho n).isClosed.prod hc).union (hc.prod (ho n).isClosed))
    rintro ⟨x, y⟩ h (he : x = y)
    subst y
    exact h.elim (fun hh ↦ hh.2 hh.1) (fun hh ↦ hh.1 hh.2)
  refine (On.biUnion countable_univ (fun n _ ↦ hp n)).mono fun p h ↦ ?_
  obtain ⟨n, hn⟩ := not_forall.mp (mt Set.ext h)
  refine mem_iUnion₂.mpr ⟨n, mem_univ _, ?_⟩
  change (n ∈ f p.1 ∧ n ∉ f p.2) ∨ (n ∉ f p.1 ∧ n ∈ f p.2)
  tauto

variable [T1Space X]

private theorem same_codes (hc : IsClosed R) (hd : IsDiscrete R)
    {H : Set X} {f : X → Set ℕ} (hi : InjOn f (H \ R)) :
    On {p : X × X | p.1 ∈ H ∧ p.2 ∈ H ∧ p.1 ≠ p.2 ∧ f p.1 = f p.2} := by
  intro S hs hu
  refine ⟨S, subset_rfl, hu, ?_⟩
  rintro ⟨x, y⟩ hx (he : x = y)
  subst y
  have hc' := isClosed_of_subset_discrete_closed (sdiff_subset (t := {x})) hd hc
  let B := {z ∈ H \ R | f z = f x}
  have hB : B.Subsingleton := fun _ hy _ hz ↦ hi hy.1 hz.1 (hy.2.trans hz.2.symm)
  let U := ((R \ {x}) ∪ B)ᶜ
  have ho : IsOpen U := (hc'.union hB.finite.isClosed).isOpen_compl
  by_cases hr : x ∈ R
  · have hxU : x ∈ U := fun h ↦ h.elim (fun hh ↦ hh.2 rfl) (fun hh ↦ hh.1.2 hr)
    obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, ht⟩ := mem_closure_iff.mp hx _ (ho.prod ho) ⟨hxU, hxU⟩
    obtain ⟨hma, hmb, hn, hf⟩ := hs ht
    by_cases har : a ∈ R
    · have he : a = x := by_contra fun h ↦ ha (.inl ⟨har, h⟩)
      have hbr : b ∉ R := fun h ↦ hb (.inl ⟨h, fun h' ↦ hn (he.trans (Eq.symm h'))⟩)
      exact hb (.inr ⟨⟨hmb, hbr⟩, hf.symm.trans (congrArg f he)⟩)
    by_cases hbr : b ∈ R
    · have he : b = x := by_contra fun h ↦ hb (.inl ⟨hbr, h⟩)
      exact ha (.inr ⟨⟨hma, har⟩, hf.trans (congrArg f he)⟩)
    exact hn (hi ⟨hma, har⟩ ⟨hmb, hbr⟩ hf)
  obtain ⟨p, ⟨ha, hb⟩, ht⟩ := mem_closure_iff.mp hx _
    (hc.isOpen_compl.prod hc.isOpen_compl) ⟨hr, hr⟩
  obtain ⟨hma, hmb, hn, hf⟩ := hs ht
  exact hn (hi ⟨hma, ha⟩ ⟨hmb, hb⟩ hf)

/-- Clopen traces on the complement of a closed discrete set suffice for a
small diagonal in a T₁ space. -/
theorem of_clopen_traces (hc : IsClosed R) (hd : IsDiscrete R)
    (ht : ∀ A ⊆ Rᶜ, #A ≤ 𝔠 → ∃ U, IsClopen U ∧ U ∩ Rᶜ = A) : SmallDiagonal X := by
  intro S hu hs
  have hle := aleph_one_le_iff.mpr (lt_of_not_ge (mt le_aleph0_iff_set_countable.mp hu))
  obtain ⟨T, hT, he⟩ := le_mk_iff_exists_subset.mp hle
  let H := Prod.fst '' T ∪ Prod.snd '' T
  have ht' : #T ≤ 𝔠 := he.trans_le aleph_one_le_continuum
  have hh : #H ≤ 𝔠 := (mk_union_le _ _).trans (add_le_of_le aleph0_le_continuum
    (mk_image_le.trans ht') (mk_image_le.trans ht'))
  obtain ⟨f, hi, ho⟩ := clopen_codes ht hh
  have hp := (different_codes f ho).union (same_codes hc hd hi)
  have hu' : ¬ T.Countable := fun h ↦ aleph0_lt_aleph_one.not_ge (he.symm.trans_le h.le_aleph0)
  obtain ⟨U, hm, hn, hw⟩ := hp T (fun p h ↦ or_iff_not_imp_left.mpr fun hf ↦
    ⟨.inl (mem_image_of_mem _ h), .inr (mem_image_of_mem _ h), hs p (hT h), not_not.mp hf⟩) hu'
  exact ⟨U, hm.trans hT, hn, fun _ hx ↦ hw hx⟩

end TopologyByExample.SmallDiagonal
