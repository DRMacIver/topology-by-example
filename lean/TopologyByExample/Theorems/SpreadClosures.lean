/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlmostHereditarilyLindelof
public import TopologyByExample.Theorems.SpreadLindelofPFA
import all TopologyByExample.Theorems.NoSTopology
import all TopologyByExample.Theorems.SpreadLindelofPFA
import Mathlib.Tactic.TypeStar

/-!
# Countably many closures under PFA

Failure to cover an open union by the closures of countably many of its
members gives a sequence of right-separating closed neighbourhoods. The
free-set argument for regular spaces of countable spread then applies
without any separation hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.NoS

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

private theorem escape_closures (V : ι → Set X)
    (hn : ∀ D : Set ι, D.Countable → ¬ (⋃ i, V i) ⊆ ⋃ i ∈ D, closure (V i)) :
    ∃ f : OmegaOne → ι, ∃ x : OmegaOne → X, (∀ i, x i ∈ V (f i)) ∧
      ∀ i j, j < i → x i ∉ closure (V (f j)) := by
  classical
  have step (D : Set ι) (hD : D.Countable) :
      ∃ i, ∃ x ∈ V i, ∀ j ∈ D, x ∉ closure (V j) := by
    obtain ⟨x, hx, hy⟩ := not_subset.mp (hn D hD)
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact ⟨i, x, hi, fun j hj h ↦ hy <| mem_iUnion₂.mpr ⟨j, hj, h⟩⟩
  let next (a : OmegaOne) (g : ∀ j < a, ι) : ι := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    exact (step (range fun j : Iio a ↦ g j j.property) (countable_range _)).choose
  let f : OmegaOne → ι := wellFounded_lt.fix next
  have witness (a : OmegaOne) : ∃ x ∈ V (f a), ∀ j < a, x ∉ closure (V (f j)) := by
    have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
    let D := range fun j : Iio a ↦ f j
    have he : f a = (step D (countable_range _)).choose := wellFounded_lt.fix_eq next a
    obtain ⟨x, hx, hh⟩ := (step D (countable_range _)).choose_spec
    exact ⟨x, he.symm ▸ hx, fun j hj ↦ hh _ ⟨⟨j, hj⟩, rfl⟩⟩
  choose x hx hl using witness
  exact ⟨f, x, hx, hl⟩

/-- Under PFA in a space of countable spread, the closures of countably many
members of any open family cover its union. -/
theorem pfa_closures [CountableSpread X] (hPFA : SetTheory.PFA)
    (V : ι → Set X) (ho : ∀ i, IsOpen (V i)) :
    ∃ D : Set ι, D.Countable ∧ (⋃ i, V i) ⊆ ⋃ i ∈ D, closure (V i) := by
  classical
  by_contra! hn
  obtain ⟨f, x, hx, hl⟩ := escape_closures V hn
  obtain ⟨R, hR⟩ := requests
  let U (i : OmegaOne) := V (f i) \ ⋃ j ∈ (R i).filter (· < i), closure (V (f j))
  have hu (i : OmegaOne) : IsOpen (U i) :=
    (ho _).sdiff (isClosed_biUnion_finset fun _ _ ↦ isClosed_closure)
  have hm (i : OmegaOne) : x i ∈ U i := by
    refine ⟨hx i, fun h ↦ ?_⟩
    obtain ⟨j, hj, hh⟩ := mem_iUnion₂.mp h
    exact hl i j (Finset.mem_filter.mp hj).2 hh
  let W (i : OmegaOne) := closure (U i)
  have hr (i j : OmegaOne) (hij : i < j) : x j ∉ W i :=
    fun h ↦ hl j i hij (closure_mono sdiff_subset h)
  have hw (i : OmegaOne) : x i ∈ interior (W i) :=
    interior_maximal subset_closure (hu i) (hm i)
  have hf (A : Set OmegaOne) (hA : A.Countable) (F : Finset OmegaOne) :
      ∃ i ∉ A, ∀ j ∈ F, x j ∉ W i := by
    obtain ⟨i, hi, hnot, he⟩ := hR A hA F
    refine ⟨i, hi, fun j hj ↦ ?_⟩
    rcases lt_or_gt_of_ne (show j ≠ i from fun e ↦ hnot (e ▸ hj)) with hji | hij
    · intro h
      obtain ⟨y, hy, -, hn⟩ := mem_closure_iff.mp h _ (ho _) (hx j)
      exact hn <| mem_iUnion₂.mpr
        ⟨j, Finset.mem_filter.mpr ⟨he.symm ▸ hj, hji⟩, subset_closure hy⟩
    · exact hr i j hij
  obtain ⟨D, hD, hd⟩ := omega_free hPFA (fun i ↦ x ⁻¹' W i)
    (countable_selection x W (fun _ ↦ isClosed_closure) hw hr) hf
  apply hD
  refine countable_coe_iff.mp (CountableSpread.countable_index
    (fun i : D ↦ x i) (fun i ↦ U i) (fun _ ↦ hu _) ?_)
  intro i j
  refine ⟨fun hij ↦ ?_, by rintro rfl; exact hm _⟩
  apply Subtype.ext
  rcases lt_trichotomy i.val j.val with h | h | h
  · exact (hr _ _ h (subset_closure hij)).elim
  · exact h
  · exact (hd _ j.property _ i.property h (subset_closure hij)).elim

/-- The Proper Forcing Axiom gives almost hereditary Lindelöfness from countable
spread, without any separation hypothesis. -/
theorem pfa_almostHereditarilyLindelof (hPFA : SetTheory.PFA) [CountableSpread X] :
    AlmostHereditarilyLindelof X := by
  intro U ho
  obtain ⟨D, hc, hs⟩ := pfa_closures hPFA (fun i : U ↦ i.val) (fun i ↦ ho _ i.property)
  refine ⟨Subtype.val '' D, image_subset_iff.mpr (fun i _ ↦ i.property), hc.image _, ?_⟩
  intro x hx
  obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp hx
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (hs <| mem_iUnion.mpr ⟨⟨u, hu⟩, hxu⟩)
  exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hi, hxi⟩

end TopologyByExample.NoS
