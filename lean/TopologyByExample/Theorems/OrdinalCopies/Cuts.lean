/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Support
public import TopologyByExample.Theorems.PfaFilterLimits
public import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Closed pieces of small character in a compact space

Intersect a fixed closed set with at most ℵ₁ open sets, retaining the
intersections that are closed and nonempty. Below every such piece
one can either form conditions for the pseudoradiality argument or
find an image point whose every neighbourhood meets the image of
every further piece.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Order

namespace TopologyByExample.OrdinalCopies

open SetTheory

open Cardinal hiding univ
open PfaPseudoradial

universe u

variable {K X : Type u} [TopologicalSpace K] [TopologicalSpace X] {T : Set K}

theorem reindex_small {J : Type} [Nonempty J] (hJ : #J ≤ ℵ₁)
    (U : J → Set K) (ho : ∀ j, IsOpen (U j)) :
    ∃ V : OmegaOne → Set K, (∀ i, IsOpen (V i)) ∧ (⋂ i, V i) = ⋂ j, U j := by
  obtain ⟨e⟩ : Nonempty (J ↪ OmegaOne) := hJ.trans_eq OrdinalCardinalities.omegaOne.symm
  exact ⟨_, fun i ↦ ho (Function.invFun e i),
    (Function.invFun_surjective e.injective).iInter_comp U⟩

/-- A closed nonempty intersection of a fixed set with ℵ₁ open sets. -/
def Cut (T : Set K) := {A : Set K // IsClosed A ∧ A.Nonempty ∧
  ∃ U : OmegaOne → Set K, (∀ i, IsOpen (U i)) ∧ A = T ∩ ⋂ i, U i}

namespace Cut

instance : PartialOrder (Cut T) := Subtype.partialOrder _

theorem base (ht : IsClosed T) (hn : T.Nonempty) : Nonempty (Cut T) :=
  ⟨⟨T, ht, hn, fun _ ↦ univ, fun _ ↦ isOpen_univ, by simp⟩⟩

theorem sub (p : Cut T) : p.val ⊆ T := by
  obtain ⟨_, _, he⟩ := p.property.2.2
  exact he.subset.trans inter_subset_left

theorem lower [CompactSpace K] {J : Type} [Nonempty J] (hJ : #J ≤ ℵ₁)
    (f : J → Cut T) (hf : Directed (· ≥ ·) f) : ∃ p, ∀ j, p ≤ f j := by
  have hn := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun j ↦ (f j).val) hf (fun j ↦ (f j).property.2.1)
    (fun j ↦ (f j).property.1.isCompact) (fun j ↦ (f j).property.1)
  refine ⟨⟨_, isClosed_iInter (fun j ↦ (f j).property.1), hn, ?_⟩, fun j ↦ iInter_subset _ j⟩
  choose U ho he using fun j ↦ (f j).property.2.2
  have hb : #(J × OmegaOne) ≤ ℵ₁ := by
    rw [mk_prod, lift_id, lift_id, OrdinalCardinalities.omegaOne]
    exact mul_le_of_le aleph0_lt_aleph_one.le hJ le_rfl
  obtain ⟨V, hv, hve⟩ := reindex_small hb (fun p ↦ U p.1 p.2) (fun p ↦ ho _ _)
  refine ⟨V, hv, ?_⟩
  rw [hve]
  ext x
  simp only [he, mem_iInter, mem_inter_iff, Prod.forall, forall_and, forall_const]

theorem trim [RegularSpace K] (p : Cut T) {O : Set K} (ho : IsOpen O)
    (hm : (p.val ∩ O).Nonempty) : ∃ q ≤ p, q.val ⊆ O := by
  obtain ⟨x, hx, hxo⟩ := hm
  let S := {V : Set K // IsOpen V ∧ x ∈ V}
  have step (s : S) : ∃ t : S, closure t.val ⊆ s.val := by
    obtain ⟨N, hn, hc, hs⟩ := exists_mem_nhds_isClosed_subset
      (s.property.1.mem_nhds s.property.2)
    exact ⟨⟨interior N, isOpen_interior, mem_interior_iff_mem_nhds.mpr hn⟩,
      (closure_minimal interior_subset hc).trans hs⟩
  choose t ht using step
  let f : ℕ → S := Nat.rec ⟨O, ho, hxo⟩ (fun _ s ↦ t s)
  let D := ⋂ i, (f i).val
  have hc : IsClosed D := by
    refine isClosed_of_closure_subset (subset_iInter fun i ↦ ?_)
    exact (closure_mono (iInter_subset _ (i + 1))).trans (ht (f i))
  refine ⟨⟨p.val ∩ D, p.property.1.inter hc,
    ⟨x, hx, mem_iInter.mpr fun i ↦ (f i).property.2⟩, ?_⟩, inter_subset_left,
    inter_subset_right.trans (iInter_subset _ 0)⟩
  obtain ⟨U, hu, hpe⟩ := p.property.2.2
  have hb : #(OmegaOne ⊕ ℕ) ≤ ℵ₁ := by
    rw [mk_sum, lift_id, lift_id, OrdinalCardinalities.omegaOne, mk_nat]
    exact add_le_of_le aleph0_lt_aleph_one.le le_rfl aleph0_lt_aleph_one.le
  obtain ⟨V, hv, hve⟩ := reindex_small hb (Sum.elim U (fun i ↦ (f i).val))
    (by
      rintro (i | i)
      · exact hu i
      · exact (f i).property.1)
  refine ⟨V, hv, ?_⟩
  rw [hve, hpe]
  ext y
  simp only [D, mem_iInter, mem_inter_iff, Sum.forall, Sum.elim_inl, Sum.elim_inr, and_assoc]

/-- An image point whose neighbourhoods meet all further pieces. -/
def Persistent (p : Cut T) (g : K → X) (x : X) : Prop :=
  ∀ U, IsOpen U → x ∈ U → ∀ q ≤ p, ∃ b ∈ q.val, g b ∈ U

theorem Persistent.mono {p q : Cut T} {g : K → X} {x : X}
    (h : p.Persistent g x) (hle : q ≤ p) : q.Persistent g x :=
  fun U hu hx r hr ↦ h U hu hx r (hr.trans hle)

theorem persistent [CompactSpace K] [RegularSpace K] {g : K → X}
    (hn : ∀ C : Conditions.{u, u} g, Nonempty C.P → False) (p : Cut T) :
    ∃ q ≤ p, ∃ a ∈ q.val, q.Persistent g (g a) := by
  by_contra! h
  refine hn { P := Set.Iic p, st := fun q ↦ q.val.val,
              isClosed := fun q ↦ q.val.property.1,
              nonempty := fun q ↦ q.val.property.2.1, anti := fun h ↦ h,
              restrict := ?_, escape := ?_, lower := ?_ } ⟨⟨p, mem_Iic.mpr le_rfl⟩⟩
  · intro q O ho hm
    obtain ⟨r, hr, hs⟩ := trim q.val ho hm
    exact ⟨⟨r, hr.trans q.property⟩, hr, hs⟩
  · intro q a ha
    have he := h q.val q.property a ha
    unfold Persistent at he
    push Not at he
    obtain ⟨U, hu, hau, r, hr, hn⟩ := he
    exact ⟨U, hu, hau, ⟨r, hr.trans q.property⟩, hr, hn⟩
  · intro J hne hJ f hf
    obtain ⟨r, hr⟩ := lower hJ (fun j ↦ (f j).val) hf
    obtain ⟨j⟩ := hne
    exact ⟨⟨r, (hr j).trans (f j).property⟩, hr⟩

end Cut

end TopologyByExample.OrdinalCopies
