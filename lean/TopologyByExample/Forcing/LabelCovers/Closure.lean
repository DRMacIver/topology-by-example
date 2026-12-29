/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Bounds
public import TopologyByExample.Forcing.LabelCovers.Lists
public import TopologyByExample.Forcing.Combinatorics.Club

/-!
# Closure by agreement on high finite sets

The definition uses only a bounded initial segment of a list. Bounds for further approximations
of the terms on that segment can be combined into a single bound. In particular the collection
of tuples approximated by a fixed list is closed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {B H n f g I J a b c ξ η D : ZFSet.{u}}

/-- A bound witnessing approximation. -/
def ApproxAt (V : Set ZFSet.{u}) [TransitiveModel V] (H n f I b ξ : ZFSet.{u}) : Prop :=
  ∀ D ∈ finSubsetsIn V (aleph1In V), (∀ d ∈ D, d ∉ ξ) →
    ∃ i ∈ I, i ∈ ξ ∧ Agree H n D b (apply f i)

/-- Closure under approximations by lists of tuples. -/
def Closed (V : Set ZFSet.{u}) [TransitiveModel V] (B H n : ZFSet.{u})
    (P : ZFSet.{u} → Prop) : Prop :=
  ∀ I ∈ V, I ⊆ aleph1In V → ∀ f ∈ V, (∀ i ∈ I, apply f i ∈ funsIn V n B) →
    ∀ b ∈ funsIn V n B, (∀ i ∈ I, P (apply f i)) → Approx V H n f I b → P b

theorem def_approxAt (hH : H ∈ V) (hn : n ∈ V) (hf : f ∈ V) :
    Definable3 V (ApproxAt V H n f) := by
  have ha := def_agree hH hn
  have hfin := finSubsetsIn_mem (aleph1In_mem (M := V))
  unfold ApproxAt
  zfdef [ha]

theorem Agree.trans (h : Agree H n D a b) (h' : Agree H n D b c) :
    Agree H n D a c := fun d hd j hj ↦ (h d hd j hj).trans (h' d hd j hj)

theorem Approx.mono (h : Approx V H n f I b) (hs : I ⊆ J) : Approx V H n f J b := by
  obtain ⟨ξ, hξ, he⟩ := h
  refine ⟨ξ, hξ, fun D hD hd ↦ ?_⟩
  obtain ⟨i, hi, hxi, ha⟩ := he D hD hd
  exact ⟨i, hs hi, hxi, ha⟩

theorem Approx.of_mem (hs : I ⊆ aleph1In V) {i : ZFSet.{u}} (hi : i ∈ I) :
    Approx V H n f I (apply f i) :=
  ⟨_, succ_mem_aleph1 (hs hi), fun _ _ _ ↦ ⟨i, hi, ZFSet.mem_insert _ _, fun _ _ _ _ ↦ rfl⟩⟩

theorem Approx.of_restrict (h : Approx V H n (restrict f I) J b)
    {K X : ZFSet.{u}} (hf : ZFSet.IsFunc K X f) (his : I ⊆ K) (hs : J ⊆ I) :
    Approx V H n f J b := by
  obtain ⟨ξ, hξ, he⟩ := h
  refine ⟨ξ, hξ, fun D hD hd ↦ ?_⟩
  obtain ⟨j, hj, hji, ha⟩ := he D hD hd
  rw [at_restrict hf his (hs hj)] at ha
  exact ⟨j, hj, hji, ha⟩

/-- A common bound for a definable choice at each of the countably many matching terms. -/
theorem Approx.bound (h : Approx V H n f I b) (hI : I ∈ V)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (hr : ∀ i ∈ I, ∃ η ∈ aleph1In V, R i η) :
    ∃ θ ∈ aleph1In V, ∀ D ∈ finSubsetsIn V (aleph1In V), (∀ d ∈ D, d ∉ θ) →
      ∃ i ∈ I, ∃ η ∈ θ, R i η ∧ Agree H n D b (apply f i) := by
  obtain ⟨ξ, hξ, hw⟩ := h
  have hξV := trans aleph1In_mem hξ
  have hc := isCountableIn_of_subset (inter_mem hI hξV) hξV
    (fun _ hx ↦ (ZFSet.mem_inter.mp hx).2) (isCountableIn_of_mem_aleph1In hξ)
  obtain ⟨δ, hδ, hd⟩ := exists_countable_bound (inter_mem hI hξV) hc hR fun i hi ↦
    hr i (ZFSet.mem_inter.mp hi).1
  obtain ⟨θ, hθ, hξθ, hδθ⟩ := bound_pair hξ hδ
  refine ⟨θ, hθ, fun D hD he ↦ ?_⟩
  obtain ⟨i, hi, hiξ, ha⟩ := hw D hD fun d hd hx ↦ he d hd (mem_aleph1In_trans hθ hx hξθ)
  obtain ⟨η, hη, hr⟩ := hd i (ZFSet.mem_inter.mpr ⟨hi, hiξ⟩)
  exact ⟨i, hi, η, mem_aleph1In_trans hθ hη hδθ, hr, ha⟩

/-- The tuples approximated by a fixed list form a closed set. -/
theorem closed_approx (hH : H ∈ V) (hn : n ∈ V) (hf : f ∈ V) (hI : I ∈ V) :
    Closed V B H n (Approx V H n f I) := by
  intro J hJ _ g hg _ b _ hh he
  have ha := def_approxAt hH hn hf
  obtain ⟨θ, hθ, hw⟩ := he.bound hJ (R := fun j η ↦ ApproxAt V H n f I (apply g j) η)
    (by zfdef [ha]) hh
  refine ⟨θ, hθ, fun D hD hd ↦ ?_⟩
  obtain ⟨j, -, η, hη, he, hb⟩ := hw D hD hd
  obtain ⟨i, hi, hiη, hc⟩ := he D hD fun d hd' hx ↦ hd d hd' (mem_aleph1In_trans hθ hx hη)
  exact ⟨i, hi, mem_aleph1In_trans hθ hiη hη, hb.trans hc⟩

end TopologyByExample.Forcing.LabelCovers
