/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Criteria
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Restricting lists of labels to an unbounded set

The set of finite tuples from a fixed family is unchanged in extensions. The label properties
also apply to the active part of a longer list, with the original function kept in the conclusion.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W]
  {B H I J f X n i : ZFSet.{u}}

/-- Membership in a model's set of finite tuples. -/
theorem mem_tuples (hB : B ∈ V) (hn : n ∈ ZFSet.omega) :
    f ∈ funsIn V n B ↔ ZFSet.IsFunc n B f := by
  rw [mem_funsIn (trans omega_mem hn) hB]
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  exact ⟨And.right, fun h ↦ ⟨mem_of_isFunc_zfNat hB h, h⟩⟩

/-- Two models containing the same family have the same tuples of a fixed finite length. -/
theorem tuples_eq (hB : B ∈ V) (hB' : B ∈ W) (hn : n ∈ ZFSet.omega) :
    funsIn V n B = funsIn W n B :=
  ZFSet.ext fun _ ↦ (mem_tuples hB hn).trans (mem_tuples hB' hn).symm

theorem at_restrict (h : ZFSet.IsFunc I X f) (hs : J ⊆ I) (hi : i ∈ J) :
    apply (restrict f J) i = apply f i :=
  apply_restrict (isFunction_of_isFunc h) ((dom_eq_of_isFunc h).symm ▸ hs hi) hi

theorem HasCover.of_restrict (hf : ZFSet.IsFunc I B f) (hs : J ⊆ I)
    (h : HasCover V J (restrict f J)) : HasCover V J f := by
  obtain ⟨i, hi, F, hF, hfi, hc⟩ := h
  rw [at_restrict hf hs hi] at hc
  refine ⟨i, hi, F, hF, hfi, fun x hx ↦ ?_⟩
  obtain ⟨j, hj, hxj⟩ := hc x hx
  rw [at_restrict hf hs (ZFSet.mem_inter.mp (hfi hj)).1] at hxj
  exact ⟨j, hj, hxj⟩

theorem Many.of_restrict {S : ZFSet.{u} → ZFSet.{u} → Prop} (hf : ZFSet.IsFunc I X f)
    (hs : J ⊆ I) (h : Many V S H n J (restrict f J)) : Many V S H n J f := by
  obtain ⟨i, hi, ξ, hξ, h⟩ := h
  refine ⟨i, hi, ξ, hξ, fun D hD hd F hF ↦ ?_⟩
  obtain ⟨j, hj, hjξ, hij, hjF, hm⟩ := h D hD hd F hF
  rw [at_restrict hf hs hi, at_restrict hf hs hj] at hm
  exact ⟨j, hj, hjξ, hij, hjF, hm⟩

/-- The coverage test on a cofinal subset of the domain of a list. -/
theorem Good.cover_subset (h : Good V B H) (hJ : J ∈ V) (hs : J ⊆ aleph1In V)
    (hu : IsCofinalAleph1In V J) (_hI : I ∈ V) (hIJ : J ⊆ I)
    (hf : f ∈ V) (hff : ZFSet.IsFunc I B f) (hh : ∀ i ∈ J, apply f i ⊆ apply H i) :
    HasCover V J f := by
  refine HasCover.of_restrict hff hIJ (h.cover J hJ hs hu _ (restrict_mem hf hJ)
    (isFunc_restrict_of_subset hff hIJ) fun i hi ↦ ?_)
  rw [at_restrict hff hIJ hi]
  exact hh i hi

end TopologyByExample.Forcing.LabelCovers
