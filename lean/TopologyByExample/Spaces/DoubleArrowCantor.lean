/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch4Independence
public import TopologyByExample.Spaces.DoubleArrow
public import TopologyByExample.Theorems.CantorCopies
import all TopologyByExample.Spaces.CompactHausdorffBatch4Independence

/-!
# Second-countable subspaces of split intervals

Both double arrows have open closed rays on one side of each point.
This bounds the size of a subspace by twice the size of a base for it,
since every point occurs as a first or last element of a basic open set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample

variable {X S : Type*} [TopologicalSpace X] [TopologicalSpace S] [LinearOrder S]

/-- An injection from a second-countable space into an ordered space with a one-sided
neighbourhood at each point has countable domain if continuous. -/
theorem countable_of_open_rays [SecondCountableTopology X] {f : X → S}
    (hf : Continuous f) (hi : Function.Injective f)
    (ho : ∀ s : S, IsOpen (Iic s) ∨ IsOpen (Ici s)) : Countable X := by
  classical
  have : Countable (countableBasis X) := countable_countableBasis X
  let ray (s : S) (b : Bool) := if b then Iic s else Ici s
  have hex (x : X) : ∃ c : countableBasis X × Bool,
      x ∈ c.1.val ∧ c.1.val ⊆ f ⁻¹' ray (f x) c.2 := by
    obtain ⟨b, hb⟩ : ∃ b, IsOpen (ray (f x) b) :=
      (ho (f x)).elim (fun h ↦ ⟨true, h⟩) (fun h ↦ ⟨false, h⟩)
    have hm : x ∈ f ⁻¹' ray (f x) b := by cases b <;> exact le_rfl
    obtain ⟨B, hB, hx, hsub⟩ := (isBasis_countableBasis X).exists_subset_of_mem_open
      hm (hb.preimage hf)
    exact ⟨(⟨B, hB⟩, b), hx, hsub⟩
  choose c hc using hex
  refine Function.Injective.countable (f := c) fun x y he ↦ hi ?_
  have hx := hc x
  rw [he] at hx
  have hy := hc y
  have hxy : f x ∈ ray (f y) (c y).2 := hy.2 hx.1
  have hyx : f y ∈ ray (f x) (c y).2 := hx.2 hy.1
  cases hb : (c y).2 <;> rw [hb] at hxy hyx
  · exact le_antisymm hyx hxy
  · exact le_antisymm hxy hyx

private theorem no_cantor_of_open_rays
    (ho : ∀ s : S, IsOpen (Iic s) ∨ IsOpen (Ici s)) : ¬ ContainsCantorSet S := by
  rintro ⟨f, hf⟩
  have he : #(ℕ → Bool) = 𝔠 := by simp
  have := countable_of_open_rays hf.continuous hf.injective ho
  have hb := mk_le_aleph0 (α := ℕ → Bool)
  rw [he] at hb
  exact aleph0_lt_continuum.not_ge hb

namespace DoubleArrow

/-- Each point is the endpoint of a closed ray that is also open. -/
theorem open_ray (p : DoubleArrow) : IsOpen (Iic p) ∨ IsOpen (Ici p) := by
  induction p using induction with
  | lower x hx =>
    left
    rcases (unitInterval.le_one' (t := x)).lt_or_eq with h | rfl
    · rw [← (lower_covBy_upper (hx := hx) (hx' := h)).Iio_eq]
      exact isOpen_Iio
    · exact (show Iic (lower 1 hx) = univ from eq_univ_of_forall fun q ↦ q.property.2) ▸
        isOpen_univ
  | upper x hx =>
    right
    rcases (unitInterval.nonneg' (t := x)).lt_or_eq with h | rfl
    · rw [← (lower_covBy_upper (hx := h) (hx' := hx)).Ioi_eq]
      exact isOpen_Ioi
    · exact (show Ici (upper 0 hx) = univ from eq_univ_of_forall fun q ↦ q.property.1) ▸
        isOpen_univ

/-- A continuous map from any second-countable space to the double
arrow has countable image. Restrict to one point of each fibre. -/
theorem countable_range_of_continuous [SecondCountableTopology X]
    {f : X → DoubleArrow} (hf : Continuous f) : (range f).Countable := by
  have hs : SurjOn f univ (range f) := by rw [SurjOn, image_univ]
  obtain ⟨U, -, hi, he⟩ := hs.exists_subset_injOn_image_eq
  have hc : Countable U := countable_of_open_rays (hf.comp continuous_subtypeVal)
    (fun _ _ eq ↦ Subtype.ext (hi (Subtype.property _) (Subtype.property _) eq)) open_ray
  exact he ▸ (countable_coe_iff.mp hc).image f

/-- The double arrow has no subspace homeomorphic to Cantor space. -/
theorem not_containsCantorSet : ¬ ContainsCantorSet DoubleArrow :=
  no_cantor_of_open_rays open_ray

end DoubleArrow

namespace SuslinDoubleArrow

variable (L : SuslinLine.StandardLine)

/-- The Suslin double arrow has no subspace homeomorphic to Cantor space. -/
theorem not_containsCantorSet : ¬ ContainsCantorSet (Space L) := by
  apply no_cantor_of_open_rays
  intro p
  induction p using induction L with
  | lower x hx =>
    left
    rcases (le_top (a := x)).lt_or_eq with h | rfl
    · rw [← (lower_covBy_upper L (hx := hx) (hx' := h)).Iio_eq]
      exact isOpen_Iio
    · exact (show Iic (lower L ⊤ hx) = univ from eq_univ_of_forall fun q ↦ q.property.2) ▸
        isOpen_univ
  | upper x hx =>
    right
    rcases (bot_le (a := x)).lt_or_eq with h | rfl
    · rw [← (lower_covBy_upper L (hx := h) (hx' := hx)).Ioi_eq]
      exact isOpen_Ioi
    · exact (show Ici (upper L ⊥ hx) = univ from eq_univ_of_forall fun q ↦ q.property.1) ▸
        isOpen_univ

/-- Every nonempty open subset of the Suslin double arrow meets two different fibres. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint (Space L) := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_isOpen_singleton
  obtain ⟨a, b, hab, hs⟩ := exists_proj_preimage_Ioo_subset L hp (singleton_nonempty p)
  obtain ⟨c, hac, hcb⟩ := exists_between hab
  obtain ⟨d, hcd, hdb⟩ := exists_between hcb
  obtain ⟨x, rfl⟩ := surjective_proj L c
  obtain ⟨y, rfl⟩ := surjective_proj L d
  have hx : x = p := hs (show x ∈ proj L ⁻¹' Ioo a b from ⟨hac, hcb⟩)
  have hy : y = p := hs (show y ∈ proj L ⁻¹' Ioo a b from ⟨hac.trans hcd, hdb⟩)
  exact hcd.ne (congrArg (proj L) (hx.trans hy.symm))

namespace Conditional

variable {h : SuslinLine.ExistsBinarySouslinTree}

/-- The conditional Suslin double arrow contains no Cantor set. -/
theorem not_containsCantorSet : ¬ ContainsCantorSet (ConditionalSpace h) :=
  SuslinDoubleArrow.not_containsCantorSet (SuslinLine.chosenLine h)

/-- The conditional Suslin double arrow has no isolated point. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint (ConditionalSpace h) :=
  SuslinDoubleArrow.not_hasIsolatedPoint (SuslinLine.chosenLine h)

end Conditional

end SuslinDoubleArrow

end TopologyByExample
