/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanLuzin.Powers
public import TopologyByExample.Theorems.BooleanLuzin.Separability
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.PiBases

/-!
# Category in the topology of clopen traces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BooleanLuzin

variable {A : Type} [TopologicalSpace A] (q : Direction A) {S : Set A}

/-- A countable π-base of open tests gives a countable π-base of traces. -/
theorem countablePiWeight (h : CountablePiWeight A) (hd : Dense S) :
    CountablePiWeight (Space q S) := by
  obtain ⟨B, ⟨hb, hr⟩, hc⟩ := h.out
  refine ⟨_, ⟨?_, ?_⟩, hc.image (model q S).trace⟩
  · rintro _ ⟨U, hu, rfl⟩
    obtain ⟨x, hx, hs⟩ := hd.inter_open_nonempty U (hb U hu).1 (hb U hu).2
    exact ⟨(model q S).isOpen_trace (hb U hu).1, ⟨⟨⟨x, hs⟩⟩, mem_trace (hb U hu).1 hx⟩⟩
  rintro W hw ⟨x, hx⟩
  obtain ⟨V, hv, hm, hs⟩ := (model q S).isOpen_iff.mp hw x hx
  obtain ⟨U, hu, hi⟩ := hr V hv (nonempty_of_mem hm)
  exact ⟨_, mem_image_of_mem _ hu, ((model q S).trace_mono hi).trans hs⟩

/-- An ordinary open patch in the closure of the projection would
pull back to a refined open patch in the closure of the original set. -/
theorem nowhereDense_image [RegularSpace A] (hd : Dense S) {D : Set (Space q S)}
    (hn : IsNowhereDense D) :
    IsNowhereDense (project '' D) := by
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro x hx
  obtain ⟨a, ha, hs⟩ := hd.inter_open_nonempty _ isOpen_interior ⟨x, hx⟩
  have hm : (⟨⟨a, hs⟩⟩ : Space q S) ∈ interior (closure D) :=
    interior_maximal (fun _ h ↦ (hasOpenShadows q S).mem_closure h)
      (isOpen_interior.preimage continuous_project) ha
  exact (show _ ∉ interior (closure D) from by rw [hn]; exact notMem_empty _) hm

/-- If each chosen ultrafilter contains open sets whose closures lie in a given
dense open set, except possibly for the centre, the refinement is nodec. -/
theorem nodec_of_remote [RegularSpace A] (hd : Dense S)
    (hr : ∀ x ∈ S, ∀ D : Set A, IsOpen D → Dense D →
      ∃ V ∈ q.point x, IsOpen V ∧ closure V ⊆ insert x D) :
    NodecSpace (Space q S) := by
  intro E hn
  have h := nowhereDense_image q hd hn
  have ho := isClosed_closure (s := project '' E) |>.isOpen_compl
  have hd' := interior_eq_empty_iff_dense_compl.mp h
  refine isOpen_compl_iff.mp ((model q S).isOpen_iff.mpr fun x hx ↦ ?_)
  obtain ⟨V, hv, hv', hs⟩ := hr (project x) x.val.property _ ho hd'
  refine ⟨V, hv', hv, fun z hz ha ↦ ?_⟩
  rcases hs (BooleanLuzin.mem_closure hz) with he | hm
  · exact hx (project_injective he ▸ ha)
  exact hm (subset_closure (mem_image_of_mem _ ha))

/-- Every nowhere dense subset of the refinement of a dense Luzin set
is countable. -/
theorem countable_nowhereDense [RegularSpace A] (hd : Dense S) (hl : IsLuzinSet S)
    {D : Set (Space q S)} (hn : IsNowhereDense D) : D.Countable := by
  have hc := hl.countable_inter _ (nowhereDense_image q hd hn).isMeagre
  apply (hc.preimage (project_injective (q := q) (S := S))).mono
  intro x hx
  exact ⟨x.val.property, mem_image_of_mem _ hx⟩

/-- If every nonempty ordinary open set meets the original Luzin set
uncountably, every nonempty refined open set is also uncountable. -/
theorem uncountable_open
    (h : ∀ U : Set A, IsOpen U → U.Nonempty → ¬ (S ∩ U).Countable)
    {W : Set (Space q S)} (ho : IsOpen W) (hn : W.Nonempty) : ¬ W.Countable := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨V, hv, hm, hs⟩ := (model q S).isOpen_iff.mp ho x hx
  intro hc
  apply h V hv (nonempty_of_mem hm)
  apply (hc.image project).mono
  intro a ha
  exact ⟨⟨⟨a, ha.1⟩⟩, hs (mem_trace hv ha.2), rfl⟩

/-- The refinement of an everywhere uncountable Luzin set is Baire. -/
theorem baire [RegularSpace A] (hd : Dense S) (hl : IsLuzinSet S)
    (h : ∀ U : Set A, IsOpen U → U.Nonempty → ¬ (S ∩ U).Countable) :
    BaireSpace (Space q S) := by
  apply baireSpace_iff_interior_iUnion_eq_empty.mpr
  intro D _ hn
  apply Set.eq_empty_iff_forall_notMem.mpr
  intro x hx
  exact uncountable_open q h isOpen_interior ⟨x, hx⟩
    ((countable_iUnion fun i ↦ countable_nowhereDense q hd hl (hn i)).mono interior_subset)

/-- The refinement of an everywhere uncountable Luzin set is Baire, its nonempty
open sets are uncountable and its nowhere dense subsets are countable. -/
theorem luzin_refinement [RegularSpace A] (hl : IsLuzinSet S)
    (h : ∀ U : Set A, IsOpen U → U.Nonempty → ¬ (S ∩ U).Countable) :
    BaireSpace (Space q S) ∧
      (∀ W : Set (Space q S), IsOpen W → W.Nonempty → ¬ W.Countable) ∧
      ∀ D : Set (Space q S), IsNowhereDense D → D.Countable := by
  have hd : Dense S := dense_iff_inter_open.mpr fun U ho hn ↦ by
    by_contra he
    rw [Set.not_nonempty_iff_eq_empty, inter_comm] at he
    exact h U ho hn (by rw [he]; exact countable_empty)
  exact ⟨baire q hd hl h, fun _ ho hn ↦ uncountable_open q h ho hn,
    fun _ hn ↦ countable_nowhereDense q hd hl hn⟩

end TopologyByExample.BooleanLuzin
