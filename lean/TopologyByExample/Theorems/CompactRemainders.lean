/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.GDelta.Basic
import TopologyByExample.Theorems.OrdinalCardinalities

/-!
# Countably compact subsets at cardinality ℵ₁

In a space of size ℵ₁ with Gδ points, a countably compact subset of a Lindelöf
subspace is compact. The recursion retains a remainder for which the original
cover still has no finite subcover.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.CompactRemainders

variable {X ι : Type*} [TopologicalSpace X] {H : Set X} {U : ι → Set X}

private def Bad (H : Set X) (U : ι → Set X) (W : Set X) : Prop :=
  IsOpen W ∧ ∀ s : Finset ι, ¬ H ⊆ W ∪ ⋃ i ∈ s, U i

private theorem enlarge (hc : IsCountablyCompact H) (ho : ∀ i, IsOpen (U i))
    (hcov : H ⊆ ⋃ i, U i) {K : Set X} (x : X)
    (hg : x ∈ K → x ∉ H → ∃ G : ℕ → Set X, (∀ n, IsOpen (G n)) ∧
      (∀ n, x ∈ G n) ∧ ∀ y ∈ H, ¬ ∀ n, y ∈ G n)
    {W : Set X} (hw : Bad H U W) : ∃ V, Bad H U V ∧ W ⊆ V ∧ (x ∈ K → x ∈ V) := by
  classical
  by_cases hK : x ∉ K
  · exact ⟨W, hw, Subset.rfl, fun h ↦ (hK h).elim⟩
  by_cases hx : x ∈ H
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
    refine ⟨W ∪ U i, ⟨hw.1.union (ho i), fun s hs ↦ hw.2 (insert i s) ?_⟩,
      subset_union_left, fun _ ↦ .inr hi⟩
    simpa only [Finset.set_biUnion_insert, union_assoc] using hs
  obtain ⟨G, hG, he, hmiss⟩ := hg (not_not.mp hK) hx
  suffices ∃ n, ∀ s : Finset ι, ¬ H ⊆ (W ∪ G n) ∪ ⋃ i ∈ s, U i by
    obtain ⟨n, hn⟩ := this
    exact ⟨_, ⟨hw.1.union (hG n), hn⟩, subset_union_left,
      fun _ ↦ .inr (he n)⟩
  by_contra! hn
  choose s hs using hn
  let V (n : ℕ) := W ∪ ⋃ i ∈ s n, U i
  have hV : H ⊆ ⋃ n, V n := by
    intro y hy
    obtain ⟨n, hny⟩ := not_forall.mp (hmiss y hy)
    refine mem_iUnion.mpr ⟨n, ?_⟩
    rcases hs n hy with (hW | hG') | hU
    · exact .inl hW
    · exact (hny hG').elim
    exact .inr hU
  obtain ⟨F, hF⟩ := hc.elim_finite_subcover (U := V)
    (fun _ ↦ hw.1.union (isOpen_biUnion fun i _ ↦ ho i)) hV
  apply hw.2 (F.biUnion s)
  intro y hy
  obtain ⟨n, hn, hny⟩ := mem_iUnion₂.mp (hF hy)
  rcases hny with hw | hu
  · exact .inl hw
  obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hu
  exact .inr (mem_iUnion₂.mpr ⟨i, Finset.mem_biUnion.mpr ⟨n, hn, hi⟩, hi'⟩)

private theorem combine (hc : IsCountablyCompact H) (ho : ∀ i, IsOpen (U i))
    (he : Bad H U ∅) {a : OmegaOne} {V : OmegaOne → Set X}
    (hb : ∀ b < a, Bad H U (V b)) (hm : ∀ b < a, ∀ c < b, V c ⊆ V b) :
    Bad H U (⋃ b < a, V b) := by
  refine ⟨isOpen_iUnion fun b ↦ isOpen_iUnion fun h ↦ (hb b h).1, fun s hs ↦ ?_⟩
  rcases isEmpty_or_nonempty (Iio a) with hn | hn
  · apply he.2 s
    intro y hy
    rcases hs hy with h | h
    · obtain ⟨b, hba, _⟩ := mem_iUnion₂.mp h
      exact isEmptyElim (⟨b, hba⟩ : Iio a)
    exact .inr h
  have : Countable (Iio a) := OmegaOne.countable_Iio a
  let W (b : Iio a) := V b ∪ ⋃ i ∈ s, U i
  have hW : H ⊆ ⋃ b, W b := by
    intro y hy
    rcases hs hy with h | h
    · obtain ⟨b, hba, hyb⟩ := mem_iUnion₂.mp h
      exact mem_iUnion.mpr ⟨⟨b, hba⟩, .inl hyb⟩
    exact mem_iUnion.mpr ⟨Classical.choice hn, .inr h⟩
  have mono : Monotone W := by
    intro b c h
    rcases h.eq_or_lt with rfl | h
    · exact Subset.rfl
    exact union_subset_union_left _ (hm c c.property b h)
  obtain ⟨b, h⟩ := hc.elim_directed_cover W
    (fun b ↦ (hb b b.property).1.union (isOpen_biUnion fun i _ ↦ ho i)) hW mono.directed_le
  exact (hb b b.property).2 s h

/-- At size ℵ₁ a countably compact subset of a Lindelöf subspace is compact
if every remaining point of that subspace lies in a Gδ missing the subset. -/
theorem compact_of_separated (hsize : Cardinal.mk X = Cardinal.aleph 1)
    {K : Set X} (hg : ∀ x ∈ K, x ∉ H → ∃ G : ℕ → Set X, (∀ n, IsOpen (G n)) ∧
      (∀ n, x ∈ G n) ∧ ∀ y ∈ H, ¬ ∀ n, y ∈ G n) (hk : IsLindelof K)
    (hs : H ⊆ K) (hc : IsCountablyCompact H) : IsCompact H := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun {ι} U ho hcov ↦ ?_
  by_contra h
  have he : Bad H U ∅ := ⟨isOpen_empty, fun s hs ↦ h ⟨s, by simpa using hs⟩⟩
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ X) := Cardinal.lift_mk_eq'.mp (by
    rw [OrdinalCardinalities.omegaOne, hsize, Cardinal.lift_aleph, Cardinal.lift_aleph,
      Ordinal.lift_one, Ordinal.lift_one])
  choose! f hf hs' hx using fun a W hw ↦ enlarge hc ho hcov (e a) (hg _) (W := W) hw
  let V : OmegaOne → Set X := (wellFounded_lt (α := OmegaOne)).fix
    (fun a rec ↦ f a (⋃ b, ⋃ h : b < a, rec b h))
  have hV (a : OmegaOne) : V a = f a (⋃ b < a, V b) := WellFounded.fix_eq _ _ _
  have step (a) : Bad H U (V a) ∧ (∀ b < a, V b ⊆ V a) ∧ (e a ∈ K → e a ∈ V a) := by
    induction a using WellFounded.induction (wellFounded_lt (α := OmegaOne)) with
    | h a ih =>
      have hw := combine hc ho he (a := a) (V := V) (fun b hb ↦ (ih b hb).1)
        (fun b hb ↦ (ih b hb).2.1)
      rw [hV a]
      exact ⟨hf a _ hw, fun b hb y hy ↦ hs' a _ hw (mem_iUnion₂.mpr ⟨b, hb, hy⟩), hx a _ hw⟩
  have hK : K ⊆ ⋃ a, V a := by
    intro x hxK
    obtain ⟨a, rfl⟩ := e.surjective x
    exact mem_iUnion.mpr ⟨a, (step a).2.2 hxK⟩
  obtain ⟨S, hS, hcov'⟩ := hk.elim_countable_subcover V (fun a ↦ (step a).1.1) hK
  obtain ⟨a, ha⟩ := OmegaOne.bddAbove_of_countable hS
  apply (step a).1.2 ∅
  intro y hy
  obtain ⟨b, hb, hyb⟩ := mem_iUnion₂.mp (hcov' (hs hy))
  rcases (ha hb).eq_or_lt with rfl | hba
  · exact .inl hyb
  exact .inl ((step a).2.1 b hba hyb)

/-- In a space of size ℵ₁ with Gδ points, countably compact subsets of Lindelöf
subspaces are compact. -/
theorem compact (hsize : Cardinal.mk X = Cardinal.aleph 1)
    (hg : ∀ x : X, IsGδ ({x} : Set X)) {K : Set X} (hk : IsLindelof K)
    (hs : H ⊆ K) (hc : IsCountablyCompact H) : IsCompact H := by
  refine compact_of_separated hsize (fun x _ hx ↦ ?_) hk hs hc
  obtain ⟨G, ho, he⟩ := (hg x).eq_iInter_nat
  refine ⟨G, ho, mem_iInter.mp (he ▸ mem_singleton x), fun y hy h ↦ ?_⟩
  have hm : y ∈ ({x} : Set X) := by rw [he]; exact mem_iInter.mpr h
  exact hx (mem_singleton_iff.mp hm ▸ hy)

end TopologyByExample.CompactRemainders
