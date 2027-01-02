/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Topology.UrysohnsLemma

/-!
# Corson compacta via point-countable families

Forcing arguments can use a family of closed sets inside open sets.
No coding of the real numbers or infinite products is needed. The
countable basis of the real line supplies the family in one direction,
and Urysohn functions give the embedding in the other.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.Internal

open Set Topology TopologicalSpace

variable {X : Type} [TopologicalSpace X] {ι : Type}

/-- A closed-open pair singles out one of any two distinct points. -/
def SeparatingFamily (F U : ι → Set X) : Prop :=
  (∀ i, IsClosed (F i) ∧ IsOpen (U i) ∧ F i ⊆ U i) ∧
    (∀ x, {i | x ∈ U i}.Countable) ∧
    ∀ x y, x ≠ y → ∃ i, (x ∈ F i ∧ y ∉ U i) ∨ (y ∈ F i ∧ x ∉ U i)

/-- Each pair gives one continuous coordinate supported inside its open set. -/
theorem SeparatingFamily.corson [CompactSpace X] [T2Space X] {F U : ι → Set X}
    (h : SeparatingFamily F U) : CorsonCompactSpace X := by
  have hf (i : ι) : ∃ f : C(X, ℝ), (∀ x ∉ U i, f x = 0) ∧ ∀ x ∈ F i, f x = 1 := by
    obtain ⟨hc, ho, hs⟩ := h.1 i
    obtain ⟨f, h₀, h₁, -⟩ := exists_continuous_zero_one_of_isClosed ho.isClosed_compl hc
      (Set.disjoint_left.mpr fun _ hu hx ↦ hu (hs hx))
    exact ⟨f, fun _ hx ↦ h₀ hx, fun _ hx ↦ h₁ hx⟩
  choose f h₀ h₁ using hf
  let e (x : X) (i : ι) := f i x
  have hc : Continuous e := continuous_pi fun i ↦ (f i).continuous
  have hi : Function.Injective e := by
    intro x y he
    by_contra hne
    obtain ⟨i, hxy | hyx⟩ := h.2.2 x y hne
    · exact one_ne_zero ((h₁ i x hxy.1).symm.trans ((congrFun he i).trans (h₀ i y hxy.2)))
    · exact one_ne_zero ((h₁ i y hyx.1).symm.trans ((congrFun he.symm i).trans (h₀ i x hyx.2)))
  refine ⟨inferInstance, inferInstance, ι, e, (hc.isClosedEmbedding hi).isEmbedding, fun x ↦ ?_⟩
  exact (h.2.1 x).mono fun i hi ↦ by_contra fun hn ↦ hi (h₀ i x hn)

private abbrev BasicPair :=
  {p : countableBasis ℝ × countableBasis ℝ //
    closure p.1.val ⊆ p.2.val ∧ (0 : ℝ) ∉ p.2.val}

private theorem separates_real {x y : ℝ} (h : x ≠ y) (hn : x ≠ 0) :
    ∃ b : BasicPair, x ∈ closure b.val.1.val ∧ y ∉ b.val.2.val := by
  have ho : IsOpen ({y, 0} : Set ℝ)ᶜ := (Set.finite_singleton 0 |>.insert y).isClosed.isOpen_compl
  have hx : x ∈ ({y, 0} : Set ℝ)ᶜ := by simp [h, hn]
  obtain ⟨V, hv, hxv, hv'⟩ := (isBasis_countableBasis ℝ).exists_closure_subset (ho.mem_nhds hx)
  obtain ⟨U, hu, hxu, hu'⟩ := (isBasis_countableBasis ℝ).exists_closure_subset
    ((isOpen_of_mem_countableBasis hv).mem_nhds hxv)
  have hs : V ⊆ ({y, 0} : Set ℝ)ᶜ := subset_closure.trans hv'
  exact ⟨⟨(⟨U, hu⟩, ⟨V, hv⟩), hu', fun h ↦ hs h (by simp)⟩, subset_closure hxu,
    fun h ↦ hs h (by simp)⟩

/-- Each nonzero coordinate contributes countably many pairs at each point. -/
theorem separatingFamily_of_corson (h : CorsonCompactSpace X) :
    ∃ (ι : Type) (F U : ι → Set X), SeparatingFamily F U := by
  obtain ⟨-, -, Γ, e, he, hs⟩ := h.out
  let proj (γ : Γ) (x : X) := e x γ
  have hc (γ : Γ) : Continuous (proj γ) := (continuous_apply γ).comp he.continuous
  let F (i : Γ × BasicPair) := proj i.1 ⁻¹' closure i.2.val.1.val
  let U (i : Γ × BasicPair) := proj i.1 ⁻¹' i.2.val.2.val
  refine ⟨Γ × BasicPair, F, U, fun i ↦ ⟨isClosed_closure.preimage (hc i.1),
    (isOpen_of_mem_countableBasis i.2.val.2.property).preimage (hc i.1),
    preimage_mono i.2.property.1⟩, fun x ↦ ?_, fun x y hxy ↦ ?_⟩
  · refine ((hs x).prod (countable_univ (α := BasicPair))).mono ?_
    intro i hi
    refine ⟨?_, mem_univ _⟩
    change e x i.1 ≠ 0
    intro heq
    change e x i.1 ∈ i.2.val.2.val at hi
    rw [heq] at hi
    exact i.2.property.2 hi
  · obtain ⟨γ, hγ⟩ : ∃ γ, e x γ ≠ e y γ := by
      by_contra! hh
      exact hxy (he.injective (funext hh))
    by_cases hn : e x γ = 0
    · obtain ⟨b, hb⟩ := separates_real hγ.symm (fun hy ↦ hγ (hn.trans hy.symm))
      exact ⟨(γ, b), Or.inr hb⟩
    · obtain ⟨b, hb⟩ := separates_real hγ hn
      exact ⟨(γ, b), Or.inl hb⟩

end TopologyByExample.Forcing.Internal
