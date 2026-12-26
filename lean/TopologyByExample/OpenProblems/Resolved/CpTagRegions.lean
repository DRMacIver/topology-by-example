/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpTagBase
import all TopologyByExample.Theorems.CompactHausdorffBatch9Exclusions

/-!
# Finding a region of minimal π-weight

In a nonseparable ccc space, the open parts covered by closures of
countable sets have union contained in another such closure. In the
remaining open region choose a smaller one of minimal π-weight and
reserve a point outside it.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

open Set TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.CpTag

variable {X : Type} [TopologicalSpace X]

/-- Every nonempty open part avoids the closure of any countable set
at some point. -/
@[expose] public def Rich (U : Set X) : Prop :=
  ∀ V : Set X, IsOpen V → V.Nonempty → V ⊆ U →
    ∀ D : Set X, D.Countable → ¬V ⊆ closure D

/-- Every π-base of every nonempty open part has size at least κ. -/
@[expose] public def Lower (U : Set X) (κ : Cardinal.{0}) : Prop :=
  ∀ V : Set X, IsOpen V → V.Nonempty → V ⊆ U → ∀ P, Base V P → κ ≤ #P

private theorem rich_open
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    (hs : ¬ SeparableSpace X) : ∃ U : Set X, IsOpen U ∧ U.Nonempty ∧ Rich U := by
  let A := {U : Set X | IsOpen U ∧ ∃ D : Set X, D.Countable ∧ U ⊆ closure D}
  obtain ⟨C, hCA, hc, hsub⟩ :=
    CompactHausdorff.ccc_exists_countable_dense_subfamily_b9 hccc
      (show ∀ U ∈ A, IsOpen U from fun _ h ↦ h.1)
  have : Countable C := hc.to_subtype
  choose d hd hv using fun U : C ↦ (hCA U.property).2
  let D := ⋃ U, d U
  have hD : D.Countable := countable_iUnion hd
  have hcov : ⋃₀ A ⊆ closure D := by
    refine hsub.trans (closure_minimal (sUnion_subset fun U hu ↦ ?_) isClosed_closure)
    exact (hv ⟨U, hu⟩).trans (closure_mono (subset_iUnion d _))
  have hn : ¬ Dense D := fun h ↦ hs ⟨D, hD, h⟩
  obtain ⟨x, hx⟩ := not_forall.mp hn
  refine ⟨(closure D)ᶜ, isClosed_closure.isOpen_compl, ⟨x, hx⟩, ?_⟩
  rintro V hV ⟨y, hy⟩ hyV B hb hB
  exact hyV hy (hcov (mem_sUnion.mpr ⟨V, ⟨hV, B, hb, hB⟩, hy⟩))

public theorem rich_split [T2Space X] {U : Set X} (ho : IsOpen U) (hn : U.Nonempty)
    (h : Rich U) : ∃ A B : Set X, IsOpen A ∧ A.Nonempty ∧ A ⊆ U ∧
      IsOpen B ∧ B.Nonempty ∧ B ⊆ U ∧ Disjoint A B := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨y, hy, hne⟩ :=
    not_subset.mp (h U ho ⟨x, hx⟩ (Subset.refl U) {x} (countable_singleton x))
  obtain ⟨A, B, ha, hb, hay, hbx, hd⟩ :=
    t2_separation (show y ≠ x from fun he ↦ hne (subset_closure (mem_singleton_iff.mpr he)))
  exact ⟨U ∩ A, U ∩ B, ho.inter ha, ⟨y, hy, hay⟩, inter_subset_left, ho.inter hb,
    ⟨x, hx, hbx⟩, inter_subset_left, hd.mono inter_subset_right inter_subset_right⟩

public theorem regions [T2Space X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    (hs : ¬ SeparableSpace X) :
    ∃ (p : X) (G : Set X) (P : Set (Set X)), p ∉ G ∧ IsOpen G ∧ G.Nonempty ∧
      Rich G ∧ Base G P ∧ Lower G #P := by
  obtain ⟨U, hu, hn, h⟩ := rich_open hccc hs
  obtain ⟨A, B, ha, ⟨p, hp⟩, -, hb, hbn, hbu, hd⟩ := rich_split hu hn h
  let S := {κ : Cardinal.{0} | ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ V ⊆ B ∧
    ∃ P, Base V P ∧ #P = κ}
  let Q := {W : Set X | IsOpen W ∧ W.Nonempty ∧ W ⊆ B}
  have hq : Base B Q := ⟨fun _ hw ↦ hw, fun W hw hw' hs ↦ ⟨W, ⟨hw, hw', hs⟩, Subset.refl _⟩⟩
  have hS : S.Nonempty := ⟨#Q, B, hb, hbn, Subset.refl B, Q, hq, rfl⟩
  obtain ⟨G, hg, hgn, hgb, P, hP, he⟩ := csInf_mem hS
  refine ⟨p, G, P, fun hz ↦ disjoint_left.mp hd hp (hgb hz), hg, hgn,
    fun V hv hvn hvg ↦ h V hv hvn (hvg.trans (hgb.trans hbu)), hP, ?_⟩
  intro V hv hvn hvg T ht
  exact he.trans_le (csInf_le' (show #T ∈ S from ⟨V, hv, hvn, hvg.trans hgb, T, ht, rfl⟩))

end TopologyByExample.OpenProblems.Resolved.CpTag
