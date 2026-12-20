/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.CutPoints
import Mathlib.Tactic.TypeStar

/-!
# Cardinality of cut-point spaces from density

For a point outside a dense set, two subsets of that set determine the point:
their closures meet exactly there. The subsets come from the two sides of a
separation after deleting the point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.CutPointSpace

universe u

variable {X : Type u} [TopologicalSpace X] [CutPointSpace X] {D : Set X}

private theorem closure_of_side {x : X} {A B : Set X} (ha : IsOpen A) (hb : IsOpen B)
    (hne : A.Nonempty) (hd : Disjoint A B) (hc : {x}ᶜ ⊆ A ∪ B) : x ∈ closure A := by
  by_contra hx
  have h : univ ⊆ A ∪ (B ∪ (closure A)ᶜ) := by
    intro z _
    by_cases he : z = x
    · subst z
      exact Or.inr (Or.inr hx)
    exact (hc he).imp_right Or.inl
  obtain ⟨z, -, hz, hzb | hzc⟩ := isPreconnected_univ _ _ ha
    (hb.union isClosed_closure.isOpen_compl) h (by rwa [univ_inter])
    ⟨x, mem_univ _, Or.inr hx⟩
  · exact disjoint_left.mp hd hz hzb
  exact hzc (subset_closure hz)

/-- Two traces in a dense set recover a cut point outside that set, even when
the space is not Hausdorff. -/
theorem exists_closure_inter (hD : Dense D) {x : X} (hx : x ∉ D) :
    ∃ A B : Set D, closure (Subtype.val '' A) ∩ closure (Subtype.val '' B) = {x} := by
  have h := cut x
  unfold IsPreconnected at h
  push Not at h
  obtain ⟨A, B, ha, hb, hc, ⟨a, -, ha'⟩, ⟨b, -, hb'⟩, hd⟩ := h
  have hdis : Disjoint A B := by
    apply disjoint_left.mpr
    intro y hya hyb
    obtain ⟨z, hz, hzab⟩ := hD.exists_mem_open (ha.inter hb) ⟨y, hya, hyb⟩
    have hh : z ∈ ({x} : Set X)ᶜ ∩ (A ∩ B) :=
      ⟨fun he ↦ hx ((show z = x from he) ▸ hz), hzab⟩
    rw [hd] at hh
    exact hh
  have he (U : Set X) (hu : IsOpen U) :
      closure (Subtype.val '' ((Subtype.val : D → X) ⁻¹' U)) = closure U := by
    have hi : Subtype.val '' ((Subtype.val : D → X) ⁻¹' U) = U ∩ D := by
      rw [image_preimage_eq_inter_range, Subtype.range_val]
    rw [hi]
    exact le_antisymm (closure_mono inter_subset_left)
      (closure_minimal (hD.open_subset_closure_inter hu) isClosed_closure)
  refine ⟨Subtype.val ⁻¹' A, Subtype.val ⁻¹' B, ?_⟩
  rw [he A ha, he B hb]
  refine Subset.antisymm ?_ (singleton_subset_iff.mpr ?_)
  · intro z hz
    by_contra hn
    rcases hc hn with hza | hzb
    · obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hz.2 A ha hza
      exact disjoint_left.mp hdis hw hw'
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hz.1 B hb hzb
    exact disjoint_left.mp hdis hw' hw
  exact ⟨closure_of_side ha hb ⟨a, ha'⟩ hdis hc,
    closure_of_side hb ha ⟨b, hb'⟩ hdis.symm (hc.trans (union_comm A B).subset)⟩

/-- A dense set of size at most an infinite cardinal bounds the size of a
cut-point space by the corresponding power set. -/
theorem mk_le_of_dense (hD : Dense D) {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) (hs : #D ≤ κ) :
    #X ≤ 2 ^ κ := by
  let F : D ⊕ (Set D × Set D) → Set X :=
    Sum.elim (fun d ↦ {d.val})
      (fun p ↦ closure (Subtype.val '' p.1) ∩ closure (Subtype.val '' p.2))
  have h (x : X) : ∃ c, F c = {x} := by
    by_cases hx : x ∈ D
    · exact ⟨Sum.inl ⟨x, hx⟩, rfl⟩
    obtain ⟨A, B, he⟩ := exists_closure_inter hD hx
    exact ⟨Sum.inr (A, B), he⟩
  choose c hc using h
  have hi : Function.Injective c := by
    intro x y he
    exact singleton_injective ((hc x).symm.trans ((congrArg F he).trans (hc y)))
  have ht := hκ.trans (cantor κ).le
  have hp := power_le_power_left two_ne_zero hs
  refine (mk_le_of_injective hi).trans ?_
  simp only [mk_sum, mk_prod, lift_id, mk_set]
  exact Cardinal.add_le_of_le ht (hs.trans (cantor κ).le) (Cardinal.mul_le_of_le ht hp hp)

/-- A separable cut-point space has cardinality at most the continuum. -/
theorem cardinality_of_separable [SeparableSpace X] : #X ≤ 𝔠 := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  exact (mk_le_of_dense hd le_rfl (mk_le_aleph0_iff.mpr hc.to_subtype)).trans_eq
    two_power_aleph0

/-- A cut-point space of density at most the continuum has cardinality at
most two to the power of the continuum. -/
theorem cardinality_of_small_density (h : Cardinals.density X ≤ 𝔠) : #X ≤ 2 ^ 𝔠 := by
  obtain ⟨D, hd, hs⟩ := Cardinals.exists_dense_mk_le_density X
  exact mk_le_of_dense hd aleph0_le_continuum (hs.trans h)

end TopologyByExample.CutPointSpace
