/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MooreTraceSmall
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Order.Interval.Set.OrdConnected
public import Mathlib.Tactic.NormNum

/-!
# Adding a small family of continuous sublevel sets

One separating function for each available pair of basic neighbourhoods is
enough. Rational levels yield a countable family of open sets for each pair.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.MooreTraces

open Set Cardinal TopologicalSpace

variable {X : Type} [TopologicalSpace X] {B : Set (Set X)} {κ : Cardinal}

/-- Rational cut levels between a half and one. -/
abbrev Cuts := Ioo ((1 : ℚ) / 2) 1

theorem cuts_nontrivial : Nontrivial Cuts :=
  ⟨⟨⟨2 / 3, by norm_num [mem_Ioo]⟩, ⟨3 / 4, by norm_num [mem_Ioo]⟩,
    fun e ↦ (show (2 : ℚ) / 3 ≠ 3 / 4 by norm_num) (congrArg Subtype.val e)⟩⟩

/-- A family of nested opens through each point of each original basic open set. -/
def WithCuts (B E : Set (Set X)) : Prop :=
  ∀ x : X, ∀ U ∈ B, x ∈ U → ∃ V : Cuts → Set X,
    (∀ r, V r ∈ E ∧ x ∈ V r ∧ V r ⊆ U) ∧ ∀ r s, r < s → closure (V r) ⊆ V s

private def separates (V U : Set X) (f : X → ℝ) : Prop :=
  Continuous f ∧ (∀ y ∈ V, f y < 1 / 2) ∧ ∀ y ∉ U, f y = 1

private theorem exists_separator [CompletelyRegularSpace X] (hb : IsTopologicalBasis B)
    {x : X} {U : Set X} (hu : U ∈ B) (hx : x ∈ U) :
    ∃ V ∈ B, x ∈ V ∧ ∃ f, separates V U f := by
  obtain ⟨f, hf, hz, ho⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen x U (hb.isOpen hu) hx
  let g : X → ℝ := fun y ↦ f y
  have hg : Continuous g := continuous_subtypeVal.comp hf
  have h : g x < 1 / 2 := by simp [g, hz]
  obtain ⟨V, hv, hp, hs⟩ := hb.exists_subset_of_mem_open
    (show x ∈ {y | g y < 1 / 2} from h) (isOpen_lt hg continuous_const)
  refine ⟨V, hv, hp, g, hg, fun _ hy ↦ hs hy, fun y hy ↦ ?_⟩
  exact congrArg Subtype.val (ho (show y ∈ Uᶜ from hy))

theorem cuts_small [CompletelyRegularSpace X] (hb : IsTopologicalBasis B) (hs : #B ≤ κ)
    (hk : ℵ₀ ≤ κ) :
    ∃ E : Set (Set X), (∀ V ∈ E, IsOpen V) ∧ #E ≤ κ ∧ WithCuts B E := by
  let P := {p : B × B // ∃ f, separates p.1.val p.2.val f}
  choose f hf using fun p : P ↦ p.property
  let W (p : P) (r : Cuts) := {y | f p y < (r.val : ℝ)}
  refine ⟨range (fun a : P × Cuts ↦ W a.1 a.2), ?_, mk_range_le.trans ?_, ?_⟩
  · rintro _ ⟨a, rfl⟩
    exact isOpen_lt (hf a.1).1 continuous_const
  · rw [mk_prod, lift_id, lift_id]
    refine mul_le_of_le hk ?_ (mk_le_aleph0.trans hk)
    refine (mk_le_of_injective (f := fun p : P ↦ p.val) Subtype.val_injective).trans ?_
    rw [mk_prod, lift_id]
    exact mul_le_of_le hk hs hs
  intro x U hu hx
  obtain ⟨V, hv, hp, hvu⟩ := exists_separator hb hu hx
  let p : P := ⟨(⟨V, hv⟩, ⟨U, hu⟩), hvu⟩
  refine ⟨W p, fun r ↦ ⟨⟨(p, r), rfl⟩, ?_, ?_⟩, fun r s hrs ↦ ?_⟩
  · exact ((hf p).2.1 _ hp).trans (by
      simpa using (Rat.cast_lt (K := ℝ)).mpr r.property.1)
  · intro y hy
    by_contra hn
    have h : f p y < 1 := (show f p y < (r.val : ℝ) from hy).trans
      (by exact_mod_cast r.property.2)
    exact h.ne ((hf p).2.2 _ hn)
  refine (closure_minimal (fun y hy ↦ le_of_lt (show f p y < (r.val : ℝ) from hy))
    (isClosed_le (hf p).1 continuous_const)).trans ?_
  exact fun y hy ↦ lt_of_le_of_lt hy (Rat.cast_lt.mpr hrs)

end TopologyByExample.MooreTraces
