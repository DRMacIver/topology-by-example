/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairAlphaSlice
public import TopologyByExample.Theorems.NoInfiniteDiscreteSubspace
import all TopologyByExample.Theorems.AlphaProperties

/-!
# The zero-labelled family as closed sets

Delete the point zero from every zero-labelled member of a maximal
almost-disjoint family, and make these sets and the singletons closed.
The resulting space has only finite discrete subspaces. At zero the
convergence of sets is just that of the labelled almost-disjoint example.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.LabelledClosed

open MADSlicing Alpha.Slice Alpha.Orthogonal

/-- A copy of the natural numbers. -/
def Point := ℕ

instance : Countable Point := inferInstanceAs (Countable ℕ)
instance : Nonempty Point := inferInstanceAs (Nonempty ℕ)
instance : Nontrivial Point := inferInstanceAs (Nontrivial ℕ)

/-- A basic open set deletes finitely many points and finitely many
zero-labelled sets punctured at zero. -/
@[instance_reducible] def topology : TopologicalSpace ℕ where
  IsOpen U := ∀ x ∈ U, ∃ F ⊆ part 0, F.Finite ∧
    (x ≠ (0 : ℕ) → x ∉ ⋃₀ F) ∧ (Uᶜ \ ⋃₀ F).Finite
  isOpen_univ := fun _ _ ↦ ⟨∅, empty_subset _, finite_empty, by simp, by simp⟩
  isOpen_inter U V hu hv x hx := by
    obtain ⟨F, hf, hfin, hm, hr⟩ := hu x hx.1
    obtain ⟨G, hg, hgin, hn, hs⟩ := hv x hx.2
    refine ⟨F ∪ G, union_subset hf hg, hfin.union hgin, ?_, (hr.union hs).subset ?_⟩
    · rw [sUnion_union]
      exact fun h h' ↦ h'.elim (hm h) (hn h)
    rw [sUnion_union]
    intro y hy
    by_cases h : y ∈ U
    · exact .inr ⟨fun h' ↦ hy.1 ⟨h, h'⟩, fun h' ↦ hy.2 (.inr h')⟩
    exact .inl ⟨h, fun h' ↦ hy.2 (.inl h')⟩
  isOpen_sUnion S hs x hx := by
    obtain ⟨U, hu, hx⟩ := hx
    obtain ⟨F, hf, hfin, hm, hr⟩ := hs U hu x hx
    exact ⟨F, hf, hfin, hm, hr.subset
      (sdiff_subset_sdiff_left (compl_subset_compl.mpr (subset_sUnion_of_mem hu)))⟩

instance : TopologicalSpace Point := topology

/-- Singletons are closed. -/
theorem t1 : T1Space Point := by
  refine ⟨fun {x} ↦ isOpen_compl_iff.mp fun _ _ ↦
    ⟨∅, empty_subset _, finite_empty, by simp, ?_⟩⟩
  exact (finite_singleton x).subset fun _ h ↦ not_not.mp h.1

private theorem missed {F : Set (Set ℕ)} {U S : Set Point} (hf : F.Finite)
    (hr : (Uᶜ \ ⋃₀ F).Finite) (hs : ∀ A ∈ F, (S ∩ A).Finite) : (S \ U).Finite := by
  have ht := hf.biUnion (t := fun A ↦ S ∩ A) hs
  refine (hr.union ht).subset fun y hy ↦ ?_
  by_cases h : y ∈ ⋃₀ F
  · obtain ⟨A, ha, hm⟩ := h
    exact .inr (mem_iUnion₂.mpr ⟨A, ha, hy.1, hm⟩)
  exact .inl ⟨hy.2, h⟩

/-- Nonempty open sets contain almost all of any set orthogonal to the
zero-labelled family. -/
theorem missed_of_avoids {S U : Set Point} (hs : Avoids (part 0) S)
    (ho : IsOpen U) (hu : U.Nonempty) : (S \ U).Finite := by
  obtain ⟨x, hx⟩ := hu
  obtain ⟨F, hf, hfin, _, hr⟩ := ho x hx
  exact missed hfin hr fun A ha ↦ hs A (hf ha)

/-- A neighbourhood containing a nonzero point of a family member
contains cofinitely many points of that member. -/
theorem missed_of_hit {M : Set ℕ} (hm : M ∈ labelledFamily.family)
    {U : Set Point} (ho : IsOpen U) {x : Point} (hx : x ∈ U) (hx₀ : x ≠ (0 : ℕ))
    (hxm : x ∈ M) : (M \ U).Finite := by
  obtain ⟨F, hf, hfin, hn, hr⟩ := ho x hx
  exact missed hfin hr fun A ha ↦ labelledFamily.maximal.finite_inter hm (hf ha).1
    fun he ↦ hn hx₀ ⟨A, ha, he ▸ hxm⟩

/-- Every discrete subspace has finite traces on the family members, so
each of its isolating neighbourhoods already contains almost all of it. -/
theorem noInfiniteDiscrete : NoInfiniteDiscreteSubspace Point := by
  constructor
  intro D hd
  have hi := isDiscrete_iff_forall_mem_exists_isOpen.mp hd
  have ha : Avoids (part 0) D := by
    intro M hm
    by_cases h : D ∩ M ⊆ {(0 : ℕ)}
    · exact (finite_singleton _).subset h
    obtain ⟨x, ⟨hx, hxm⟩, hx₀⟩ := not_subset.mp h
    obtain ⟨U, hu, he⟩ := hi x hx
    have hf := missed_of_hit hm.1 hu (he.ge (mem_singleton x)).1 hx₀ hxm
    refine (hf.insert x).subset fun y hy ↦ ?_
    exact or_iff_not_imp_left.mpr fun hn ↦ ⟨hy.2, fun h ↦ hn (he.le ⟨h, hy.1⟩)⟩
  rcases D.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact finite_empty
  obtain ⟨U, hu, he⟩ := hi x hx
  have hf := missed_of_avoids ha hu ⟨x, (he.ge (mem_singleton x)).1⟩
  refine (hf.insert x).subset fun y hy ↦ ?_
  exact or_iff_not_imp_left.mpr fun hn ↦ ⟨hy, fun h ↦ hn (he.le ⟨h, hy⟩)⟩

private theorem avoids_of_converges {D : Set Point} (h : Alpha.Converges (X := Point) (0 : ℕ) D) :
    Avoids (part 0) D := by
  intro M hm
  let U : Set Point := insert (0 : ℕ) Mᶜ
  have ho : IsOpen U := by
    refine fun x hx ↦ ⟨{M}, singleton_subset_iff.mpr hm, finite_singleton _, ?_, ?_⟩
    · rw [sUnion_singleton]
      exact fun hn ↦ (mem_insert_iff.mp hx).resolve_left hn
    rw [sUnion_singleton]
    exact finite_empty.subset fun _ h ↦ (h.1 (Or.inr h.2)).elim
  refine ((h U (ho.mem_nhds (mem_insert _ _))).insert (0 : ℕ)).subset fun y hy ↦ ?_
  exact or_iff_not_imp_left.mpr fun hn ↦ ⟨hy.1, fun hu ↦
    (mem_insert_iff.mp hu).elim hn (fun h ↦ h hy.2)⟩

/-- A sequence of distinct one-labelled members witnesses failure of α₃. -/
theorem not_three : ¬Alpha.Space .three Point := by
  let h := pair (m := 0) (n := 1) zero_ne_one
  let f := h.many.natEmbedding _
  let s : ℕ → Set Point := fun i ↦ (f i).val
  have hi : Injective s := fun _ _ h' ↦ f.injective (Subtype.ext h')
  intro h'
  have hs (i : ℕ) : Alpha.Converges (X := Point) (0 : ℕ) (s i) := by
    intro U hu
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
    exact (missed_of_avoids (h.orthogonal _ (f i).property) ho ⟨_, hx⟩).subset
      (sdiff_subset_sdiff Subset.rfl hv)
  obtain ⟨Y, _, _, _, hy, hc⟩ := h'.out (0 : ℕ) s (fun i ↦
    ⟨to_countable _, h.infinite _ (f i).property, hs i⟩) (by simp)
  apply hc
  exact ((h.right Y (avoids_of_converges hy)).preimage hi.injOn).subset
    fun i h' ↦ ⟨(f i).property, h'⟩

end TopologyByExample.LabelledClosed
