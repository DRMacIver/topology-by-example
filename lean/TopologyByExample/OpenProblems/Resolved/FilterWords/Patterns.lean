/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FilterWords.Cofinite

/-!
# Preserving countably many open sets under a collapse

Each open set of the countable power is a countable union of basic
rectangles. This follows by choosing one rectangle for each restriction
of a point to finitely many coordinates. A single member of the filter
almost contained in each resulting neighbourhood of infinity suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/


@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.FilterWords

open TopologicalSpace

open PointFilterSpace

variable {I J W : Type} [Countable I] [Countable J] [Countable W] {l : Filter I}

theorem preserve (hd : Diagonal l) (U : W → Set (J → Pt l)) (ho : ∀ w, IsOpen (U w)) :
    ∃ A ∈ l, ∀ w, IsOpen ((fun p : J → C I ↦ collapse l A ∘ p) ⁻¹' U w) := by
  classical
  have : Countable (Pt l) := inferInstanceAs (Countable (Option I))
  let R := W × (Σ s : Finset J, s → Pt l)
  let fits (r : R) (V : J → Set (Pt l)) :=
    (∀ j ∈ r.2.1, IsOpen (V j)) ∧
      (∀ j : ↥(r.2.1), r.2.2 j ∈ V j.val) ∧ (r.2.1 : Set J).pi V ⊆ U r.1
  let Q := {r : R // ∃ V, fits r V}
  choose V hv using fun q : Q ↦ q.property
  let S := ⋃ q : Q, V q '' (q.val.2.1 : Set J)
  have hs : S.Countable :=
    countable_iUnion fun q ↦ (q.val.2.1.finite_toSet.image _).countable
  have hop (D : Set (Pt l)) (hd : D ∈ S) : IsOpen D := by
    obtain ⟨q,j,hj,rfl⟩ := mem_iUnion.mp hd
    exact (hv q).1 _ hj
  let T := (fun D : Set (Pt l) ↦ pt ⁻¹' D) '' {D ∈ S | infty ∈ D}
  have ht : T.Countable := (hs.mono (sep_subset _ _)).image _
  have hm (B) (hb : B ∈ T) : B ∈ l := by
    obtain ⟨D,hD,rfl⟩ := hb
    exact PointFilterSpace.isOpen_iff.mp (hop _ hD.1) hD.2
  obtain ⟨A, ha, h⟩ := hd T ht hm
  refine ⟨A, ha, fun w ↦ isOpen_pi_iff.mpr ?_⟩
  intro p hp
  obtain ⟨s,D,hD,hU⟩ := isOpen_pi_iff.mp (ho w) (collapse l A ∘ p) hp
  let r : R := (w, ⟨s, fun j ↦ collapse l A (p j)⟩)
  have hr : fits r D :=
    ⟨fun j hj ↦ (hD _ hj).1, fun j ↦ (hD _ j.property).2, hU⟩
  let q : Q := ⟨r, D, hr⟩
  refine ⟨s, fun j ↦ collapse l A ⁻¹' V q j, fun j hj ↦ ⟨?_, (hv q).2.1 ⟨j,hj⟩⟩,
    fun x hx ↦ (hv q).2.2 (fun j hj ↦ hx j hj)⟩
  exact opens fun hi ↦ h _ ⟨V q j, ⟨mem_iUnion.mpr ⟨q, j, hj, rfl⟩, hi⟩, rfl⟩

end TopologyByExample.OpenProblems.Resolved.FilterWords
