/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LuzinBooleanSelections
public import TopologyByExample.Theorems.LuzinSets
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Rothberger selection for Luzin subsets of separable Baire groups

Choose a translate of a countable dense sequence meeting a prescribed dense
open set at each step. This allows one set from each of the even covers to
leave only an ambient nowhere dense remainder. The odd covers handle that
remainder.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.LuzinBoolean

open CoverGames

variable {X : Type*} [TopologicalSpace X] [AddGroup X] [IsTopologicalAddGroup X]
  [SeparableSpace X] [BaireSpace X] {S : Set X}

/-- Right translations impose countably many dense open conditions on a single
element. Left translation by that element preserves density of the sequence. -/
theorem dense_sequence_in (D : ℕ → Set X) (ho : ∀ n, IsOpen (D n)) (hd : ∀ n, Dense (D n)) :
    ∃ z : ℕ → X, DenseRange z ∧ ∀ n, z n ∈ D n := by
  let d := denseSeq X
  have h : Dense (⋂ n, (fun x ↦ x + d n) ⁻¹' D n) :=
    dense_iInter_of_isOpen (fun n ↦ (ho n).preimage (continuous_id.add continuous_const))
      (fun n ↦ (hd n).preimage (isOpenMap_add_right _))
  obtain ⟨x, hx⟩ := h.nonempty
  exact ⟨fun n ↦ x + d n, (add_left_surjective x).denseRange.comp (denseRange_denseSeq X)
    (continuous_const.add continuous_id), mem_iInter.mp hx⟩

/-- Selection on every ambient nowhere dense remainder suffices. -/
theorem selects_of_nowhereDense
    (h : ∀ M : Set X, IsNowhereDense M → Selects (S ∩ M)) : Selects S := by
  intro A ha U hn ho hc
  let B := (closure A)ᶜ
  let D (n) := B ∪ ⋃₀ U (2 * n)
  have hopen (n) : IsOpen (D n) :=
    isClosed_closure.isOpen_compl.union (isOpen_sUnion (ho _))
  have hd (n) : Dense (D n) := by
    intro x
    by_cases hx : x ∈ closure A
    · exact closure_mono ((hc _).trans subset_union_right) hx
    exact subset_closure (Or.inl hx)
  obtain ⟨z, hz, hm⟩ := dense_sequence_in D hopen hd
  have aux (n) : ∃ V ∈ U (2 * n), z n ∈ B ∪ V := by
    rcases hm n with h' | h'
    · obtain ⟨V, hv⟩ := hn (2 * n)
      exact ⟨V, hv, Or.inl h'⟩
    obtain ⟨V, hv, hx⟩ := mem_sUnion.mp h'
    exact ⟨V, hv, Or.inr hx⟩
  choose V hv hx using aux
  let W := B ∪ ⋃ n, V n
  have hw : IsOpen W :=
    isClosed_closure.isOpen_compl.union (isOpen_iUnion fun n ↦ ho _ _ (hv n))
  have he : Dense W := by
    apply Dense.mono _ (show Dense (range z) from hz)
    apply range_subset_iff.mpr
    intro n
    exact (hx n).imp_right fun h ↦ mem_iUnion.mpr ⟨n, h⟩
  have hs := h _ (isClosed_compl_and_isNowhereDense_compl.mpr ⟨hw, he⟩).2
  obtain ⟨T, ht, hsub⟩ := hs (A ∩ Wᶜ) (inter_subset_inter_left _ ha)
    (fun n ↦ U (2 * n + 1)) (fun _ ↦ hn _) (fun _ ↦ ho _)
    (fun _ ↦ inter_subset_left.trans (hc _))
  let F (k : ℕ) := if k % 2 = 0 then V (k / 2) else T (k / 2)
  refine ⟨F, fun k ↦ ?_, fun x hxa ↦ ?_⟩
  · unfold F
    split
    · simpa only [show 2 * (k / 2) = k by omega] using hv (k / 2)
    simpa only [show 2 * (k / 2) + 1 = k by omega] using ht (k / 2)
  by_cases hxw : x ∈ W
  · obtain ⟨n, hxn⟩ := mem_iUnion.mp (hxw.resolve_left (fun h ↦ h (subset_closure hxa)))
    refine mem_iUnion.mpr ⟨2 * n, ?_⟩
    unfold F
    rw [ite_eq_left (by omega), show 2 * n / 2 = n by omega]
    exact hxn
  obtain ⟨n, hxn⟩ := mem_iUnion.mp (hsub ⟨hxa, hxw⟩)
  refine mem_iUnion.mpr ⟨2 * n + 1, ?_⟩
  unfold F
  rw [ite_eq_right (by omega), show (2 * n + 1) / 2 = n by omega]
  exact hxn

/-- Every subspace of a Luzin subset of a separable Baire group is Rothberger. -/
theorem rothberger_of_luzin (h : IsLuzinSet S) {Y : Type*} [TopologicalSpace Y]
    {e : Y → X} (he : IsEmbedding e) (hs : range e ⊆ S) : Wins .point .one .sequence Y :=
  (selects_of_nowhereDense fun M hm ↦
    Selects.of_countable (h.countable_inter M hm.isMeagre)).rothberger he hs

end TopologyByExample.LuzinBoolean
