/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BasisMultiplicity
public import TopologyByExample.Theorems.ClosureCovers
public import TopologyByExample.Cardinals.OpenAlgebras

/-!
# Clopen sets in a quasi-H-closed space with a σ-disjoint basis

A clopen set can be tested by finitely many basic sets with dense
union, each contained in it or in its complement. Induct on the
finite set of layers allowed in these tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.HasSigmaDisjointBase

variable {X : Type*} [TopologicalSpace X]

private def traces (B : ℕ → Set (Set X)) (K : Finset ℕ) (U : Set X) : Set (Set X) :=
  {T | ∃ A, IsClopen A ∧ T = U ∩ A ∧ ∃ F : ℕ → Set (Set X),
    (∀ i, (F i).Finite ∧ F i ⊆ B i ∧ ∀ V ∈ F i, V ⊆ A ∨ V ⊆ Aᶜ) ∧
    ∀ x ∈ U, ∃ i ∈ K, ∃ V ∈ F i, x ∈ closure V}

private theorem trace_subset {U A D : Set X} (hu : IsOpen U) (ha : IsClopen A)
    (hd : IsClopen D) {G : Set (Set X)} (hg : ∀ x ∈ U, ∃ V ∈ G, x ∈ closure V)
    (he : ∀ V ∈ G, U ∩ A ∩ V = U ∩ D ∩ V) : U ∩ A ⊆ U ∩ D := by
  rintro x ⟨hx, hxa⟩
  refine ⟨hx, ?_⟩
  by_contra h
  obtain ⟨V, hv, hm⟩ := hg x hx
  obtain ⟨y, ⟨hy, hy'⟩, hyv⟩ := mem_closure_iff.mp hm _
    ((hu.inter ha.isOpen).inter hd.isClosed.isOpen_compl) ⟨⟨hx, hxa⟩, h⟩
  exact hy' ((he V hv).subset ⟨hy, hyv⟩).1.2

private theorem countable_of_restrictions {B : ℕ → Set (Set X)} {K : Finset ℕ}
    {U : Set X} (hu : IsOpen U) (G : Set (Set X)) (hf : G.Finite)
    (hg : ∀ x ∈ U, ∃ V ∈ G, x ∈ closure V)
    (hc : ∀ V ∈ G, ((fun T ↦ T ∩ V) '' traces B K U).Countable) :
    (traces B K U).Countable := by
  let f (T : Set X) (V : G) := T ∩ V.val
  refine countable_of_injective_of_countable_image (f := f) ?_ ?_
  · rintro _ ⟨A, ha, rfl, -⟩ _ ⟨D, hd, rfl, -⟩ he
    exact Subset.antisymm
      (trace_subset hu ha hd hg fun V hv ↦ congrFun he ⟨V, hv⟩)
      (trace_subset hu hd ha hg fun V hv ↦ congrFun he.symm ⟨V, hv⟩)
  · have := hf.to_subtype
    refine (countable_pi (π := fun _ : G ↦ Set X) (fun V ↦ hc V.val V.property)).mono ?_
    rintro _ ⟨T, ht, rfl⟩ V
    exact mem_image_of_mem _ ht

private theorem countable_traces {B : ℕ → Set (Set X)}
    (hb : IsTopologicalBasis (⋃ i, B i)) (hd : ∀ i, (B i).PairwiseDisjoint id)
    (K : Finset ℕ) {U : Set X} (hu : IsOpen U) : (traces B K U).Countable := by
  induction K using Finset.strongInductionOn generalizing U with
  | _ K ih =>
    rcases (traces B K U).eq_empty_or_nonempty with h | ⟨_, _, _, _, F, hf, hg⟩
    · exact h.symm ▸ countable_empty
    refine countable_of_restrictions hu (⋃ i ∈ K, F i)
      (K.finite_toSet.biUnion fun i _ ↦ (hf i).1) ?_ ?_
    · intro x hx
      obtain ⟨i, hi, V, hv, hm⟩ := hg x hx
      exact ⟨V, mem_iUnion₂.mpr ⟨i, hi, hv⟩, hm⟩
    intro V hv
    obtain ⟨i, hi, hv⟩ := mem_iUnion₂.mp hv
    have hbi := (hf i).2.1 hv
    have ho := hb.isOpen (mem_iUnion.mpr ⟨i, hbi⟩)
    have hc := ih _ (Finset.erase_ssubset hi) (hu.inter ho)
    refine ((hc.insert (U ∩ V)).insert ∅).mono ?_
    rintro _ ⟨_, ⟨A, ha, rfl, T, ht, hs⟩, rfl⟩
    by_cases hv' : V ∈ T i
    · rcases (ht i).2.2 V hv' with h | h
      · exact .inr (.inl (Subset.antisymm (fun _ hx ↦ ⟨hx.1.1, hx.2⟩)
          (fun _ hx ↦ ⟨⟨hx.1, h hx.2⟩, hx.2⟩)))
      exact .inl (eq_empty_of_forall_notMem fun _ hx ↦ h hx.2 hx.1.2)
    refine .inr (.inr ⟨A, ha, inter_right_comm _ _ _, T, ht, ?_⟩)
    rintro x ⟨hx, hxv⟩
    obtain ⟨j, hj, W, hw, hm⟩ := hs x hx
    refine ⟨j, Finset.mem_erase.mpr ⟨?_, hj⟩, W, hw, hm⟩
    rintro rfl
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hm V ho hxv
    exact disjoint_left.mp (hd _ hbi ((ht _).2.1 hw) (fun e ↦ hv' (e.symm ▸ hw))) hy hy'

/-- Quasi-H-closedness and a σ-disjoint basis give a countable clopen algebra. -/
theorem countablyManyClopens (h : HasSigmaDisjointBase X) (hq : QuasiHClosedSpace X) :
    CountablyManyClopenSets X := by
  obtain ⟨B, hd, hb⟩ := h
  refine Set.countable_coe_iff.mpr ?_
  refine (countable_iUnion fun K ↦ countable_traces hb hd K isOpen_univ).mono ?_
  intro A ha
  change IsClopen A at ha
  let C := {V ∈ ⋃ i, B i | V ⊆ A ∨ V ⊆ Aᶜ}
  have he : ⋃₀ C = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ A
    · obtain ⟨V, hv, hm, hs⟩ := hb.exists_subset_of_mem_open hx ha.isOpen
      exact mem_sUnion.mpr ⟨V, ⟨hv, .inl hs⟩, hm⟩
    obtain ⟨V, hv, hm, hs⟩ := hb.exists_subset_of_mem_open hx ha.isClosed.isOpen_compl
    exact mem_sUnion.mpr ⟨V, ⟨hv, .inr hs⟩, hm⟩
  obtain ⟨F, hs, hf, hc⟩ := hq C (fun _ hv ↦ hb.isOpen hv.1) he
  choose! j hj using fun V (hv : V ∈ F) ↦ mem_iUnion.mp (hs hv).1
  refine mem_iUnion.mpr ⟨(hf.image j).toFinset, A, ha, (univ_inter A).symm,
    fun i ↦ F ∩ B i, fun i ↦ ⟨hf.inter_of_left _, inter_subset_right,
      fun _ hv ↦ (hs hv.1).2⟩, fun x _ ↦ ?_⟩
  obtain ⟨V, hv, hm⟩ := hc x
  exact ⟨j V, (hf.image j).mem_toFinset.mpr (mem_image_of_mem _ hv), V, ⟨hv, hj V hv⟩, hm⟩

end TopologyByExample.HasSigmaDisjointBase
