/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.OpenAlgebras
import Mathlib.Tactic.TypeStar

/-!
# Cellular sequences and irreducible components

An open set which cannot be covered by finitely many irreducible
components can be split, up to a nowhere dense set, into two nonempty
opens. At least one of the pieces still has no such cover. The pieces
set aside in successive splittings form a cellular sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A space contains no sequence of disjoint nonempty open sets. -/
def NoCellularSequence (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ U : ℕ → Set X, (∀ n, IsOpen (U n)) → (∀ n, (U n).Nonempty) →
    Pairwise (fun i j ↦ Disjoint (U i) (U j)) → False

variable {X : Type*} [TopologicalSpace X]

namespace NoCellularSequence

private def Covered (U : Set X) : Prop :=
  ∃ F : Set (Set X), F.Finite ∧ F ⊆ irreducibleComponents X ∧ U ⊆ ⋃₀ F

private theorem Covered.union_closure {U V : Set X} (hu : Covered U) (hv : Covered V) :
    Covered (closure U ∪ V) := by
  obtain ⟨F, hf, hF, hu⟩ := hu
  obtain ⟨G, hg, hG, hv⟩ := hv
  refine ⟨F ∪ G, hf.union hg, union_subset hF hG, ?_⟩
  rw [sUnion_union]
  exact union_subset_union
    (closure_minimal hu (hf.isClosed_sUnion fun s hs ↦
      isClosed_of_mem_irreducibleComponents s (hF hs))) hv

private theorem Covered.mono {U V : Set X} (hv : Covered V) (h : U ⊆ V) : Covered U := by
  obtain ⟨F, hf, hF, hv⟩ := hv
  exact ⟨F, hf, hF, h.trans hv⟩

private theorem covered_of_preirreducible {U : Set X} (hu : IsPreirreducible U) :
    Covered U := by
  rcases U.eq_empty_or_nonempty with rfl | hne
  · exact ⟨∅, finite_empty, empty_subset _, empty_subset _⟩
  obtain ⟨Z, hz, h⟩ := exists_mem_irreducibleComponents_subset_of_isIrreducible U ⟨hne, hu⟩
  exact ⟨{Z}, finite_singleton _, singleton_subset_iff.mpr hz, by rwa [sUnion_singleton]⟩

private theorem split (U : {U : Set X // IsOpen U ∧ ¬Covered U}) :
    ∃ (V : {U : Set X // IsOpen U ∧ ¬Covered U}) (W : Set X),
      V.val ⊆ U.val ∧ W ⊆ U.val ∧ IsOpen W ∧ W.Nonempty ∧ Disjoint W V.val := by
  have hn : ¬IsPreirreducible U.val := mt covered_of_preirreducible U.property.2
  rw [IsPreirreducible] at hn
  push Not at hn
  obtain ⟨A, B, ha, hb, hna, ⟨x, hxu, hxb⟩, hdis⟩ := hn
  let V := U.val ∩ A
  let W := U.val \ closure V
  have hv : IsOpen V := U.property.1.inter ha
  have hw : IsOpen W := U.property.1.sdiff isClosed_closure
  have hne : W.Nonempty := by
    refine ⟨x, hxu, fun hx ↦ ?_⟩
    obtain ⟨y, hyb, hyu, hya⟩ := mem_closure_iff_nhds.mp hx B (hb.mem_nhds hxb)
    exact (show (U.val ∩ (A ∩ B)).Nonempty from ⟨y, hyu, hya, hyb⟩).ne_empty hdis
  have hd : Disjoint W V := disjoint_left.mpr fun _ h h' ↦ h.2 (subset_closure h')
  by_cases hc : Covered V
  · have hnw : ¬Covered W := fun h ↦ U.property.2 ((hc.union_closure h).mono
      fun x hx ↦ or_iff_not_imp_left.mpr fun hno ↦ ⟨hx, hno⟩)
    exact ⟨⟨W, hw, hnw⟩, V, sdiff_subset, inter_subset_left, hv, hna, hd.symm⟩
  exact ⟨⟨V, hv, hc⟩, W, inter_subset_left, sdiff_subset, hw, hne, hd⟩

/-- The absence of a cellular sequence forces finiteness of the irreducible components. -/
theorem finite_components (h : NoCellularSequence X) :
    (irreducibleComponents X).Finite := by
  suffices Covered (univ : Set X) by
    obtain ⟨F, hf, hF, hu⟩ := this
    exact hf.subset fun Z hz ↦
      mem_of_subset_sUnion_irreducibleComponents Z hz F hf hF ((subset_univ Z).trans hu)
  by_contra hbad
  let T := {U : Set X // IsOpen U ∧ ¬Covered U}
  choose step W ha hb ho hn hd using fun U : T ↦ split U
  let seq : ℕ → T := Nat.rec ⟨univ, isOpen_univ, hbad⟩ (fun _ s ↦ step s)
  have hanti : Antitone fun n ↦ (seq n).val := antitone_nat_of_succ_le fun n ↦ ha (seq n)
  have hlt (i j : ℕ) (hij : i < j) : Disjoint (W (seq i)) (W (seq j)) :=
    (hd (seq i)).mono_right ((hb (seq j)).trans (hanti (Nat.succ_le_of_lt hij)))
  refine h (fun n ↦ W (seq n)) (fun n ↦ ho _) (fun n ↦ hn _) ?_
  intro i j hij
  exact (lt_or_gt_of_ne hij).elim (hlt i j) fun hji ↦ (hlt j i hji).symm

end NoCellularSequence

end TopologyByExample
