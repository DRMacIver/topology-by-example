/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteProperties
public import TopologyByExample.Theorems.CoverGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Clopen neighbourhoods of Menger zero sets

Finite selections from shrinking bands around a zero set give a clopen
neighbourhood. If one level between two functionally separated sets is
Menger, that level can be absorbed into one side of a clopen cut.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Independence

open Cardinal hiding univ

open CoverGames ZeroSets

variable {X : Type*} [TopologicalSpace X] [ZeroDimensionalSpace X]

/-- Inside an open set containing a Menger subspace, select clopens from each
of a prescribed sequence of neighbourhoods, covering the subspace in total. -/
private theorem clopen_selection {A : Set X} (hm : Wins .point .fin .sequence A)
    (U : ℕ → Set X) (hu : ∀ n, IsOpen (U n)) (ha : ∀ n, A ⊆ U n) :
    ∃ V : ℕ → Set X, (∀ n, IsClopen (V n)) ∧ (∀ n, V n ⊆ U n) ∧ A ⊆ ⋃ n, V n := by
  classical
  let W (n : ℕ) := {s : Set A | ∃ t : Set X, IsClopen t ∧ t ⊆ U n ∧ s = Subtype.val ⁻¹' t}
  have hw (n : ℕ) : Legal .point (W n) := by
    refine ⟨⟨_, ∅, isClopen_empty, empty_subset _, rfl⟩, ?_, fun h ↦ (h rfl).elim, ?_⟩
    · rintro _ ⟨t, ht, -, rfl⟩
      exact ht.isOpen.preimage continuous_subtypeVal
    · rintro _ ⟨x, rfl⟩
      obtain ⟨t, ht, hx, hs⟩ := exists_isClopen_mem_of_isOpen (hu n) (ha n x.property)
      exact ⟨_, ⟨t, ht, hs, rfl⟩, singleton_subset_iff.mpr hx⟩
  obtain ⟨F, _, hF⟩ := hm.out
  obtain ⟨hs, hc⟩ := hF W hw
  have hfin (n) : (F W n).Finite := (hs n).2
  have hfin' (n) : Finite (F W n) := (hfin n).to_subtype
  choose V hv hsub he using fun n (s : F W n) ↦ (hs n).1 s.property
  refine ⟨fun n ↦ ⋃ s, V n s, fun n ↦ isClopen_iUnion_of_finite (hv n),
    fun n ↦ iUnion_subset (hsub n), ?_⟩
  intro x hx
  obtain ⟨s, hs, hxs⟩ := hc {⟨x, hx⟩} ⟨⟨x, hx⟩, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hs
  have hx' : (⟨x, hx⟩ : A) ∈ s := hxs (mem_singleton _)
  exact mem_iUnion₂.mpr ⟨n, ⟨s, hn⟩, (he n ⟨s, hn⟩).le hx'⟩

/-- In a zero-dimensional space, a Menger zero set has a basis of clopen
neighbourhoods, even without normality of the ambient space. -/
theorem clopen_menger_zero {A U : Set X} (ha : IsZeroSet A) (hm : Wins .point .fin .sequence A)
    (hu : IsOpen U) (hs : A ⊆ U) : ∃ V : Set X, IsClopen V ∧ A ⊆ V ∧ V ⊆ U := by
  obtain ⟨f, hf, rfl⟩ := ha
  let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
  let W (n : ℕ) := U ∩ {x | |f x| < r n}
  have hw (n) : IsOpen (W n) := hu.inter (isOpen_lt hf.abs continuous_const)
  have hs' (n) : f ⁻¹' {0} ⊆ W n := by
    intro x hx
    refine ⟨hs hx, ?_⟩
    change |f x| < r n
    rw [show f x = 0 from hx, abs_zero]
    exact Nat.one_div_pos_of_nat
  obtain ⟨V, hv, hsub, hcov⟩ := clopen_selection hm W hw hs'
  refine ⟨⋃ n, V n, ⟨isOpen_compl_iff.mp ?_, isOpen_iUnion fun n ↦ (hv n).isOpen⟩,
    hcov, iUnion_subset fun n ↦ (hsub n).trans inter_subset_left⟩
  apply isOpen_iff_mem_nhds.mpr
  intro x hx
  have hne : f x ≠ 0 := fun h ↦ hx (hcov h)
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.mpr hne)
  have hc : IsClosed (⋃ i ∈ Finset.range n, V i) :=
    isClosed_biUnion_finset fun i _ ↦ (hv i).isClosed
  have ho : IsOpen ({y | r n < |f y|} \ ⋃ i ∈ Finset.range n, V i) :=
    (isOpen_lt continuous_const hf.abs).sdiff hc
  refine mem_of_superset (ho.mem_nhds ⟨hn, fun h ↦ hx ?_⟩) ?_
  · obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp h
    exact mem_iUnion.mpr ⟨i, hi⟩
  · rintro y ⟨hy, hy'⟩ h
    obtain ⟨m, hm⟩ := mem_iUnion.mp h
    rcases lt_or_ge m n with hlt | hle
    · exact hy' (mem_biUnion (Finset.mem_range.mpr hlt) hm)
    have hr : r m ≤ r n := one_div_le_one_div_of_le (by positivity) (by gcongr)
    exact ((hsub m hm).2.trans_le hr).not_ge (le_of_lt hy)


/-- It suffices to have a Menger intermediate fibre for every real function. -/
theorem strong_of_intermediate_menger
    (h : ∀ k : X → ℝ, Continuous k → ∃ r ∈ Ioo (0 : ℝ) 1,
      Wins .point .fin .sequence (k ⁻¹' {r})) :
    StronglyZeroDimensionalSpace X := by
  constructor
  rintro _ _ ⟨f, hf, rfl⟩ ⟨g, hg, rfl⟩ hd
  let k (x) := |f x| / (|f x| + |g x|)
  have hk : Continuous k := by
    refine hf.abs.div (hf.abs.add hg.abs) fun x ↦ ?_
    by_cases hx : f x = 0
    · simpa [hx] using (show g x ≠ 0 from disjoint_left.mp hd hx)
    exact (add_pos_of_pos_of_nonneg (abs_pos.mpr hx) (abs_nonneg _)).ne'
  obtain ⟨r, ⟨hr, hr'⟩, hm⟩ := h k hk
  have hz : IsZeroSet (k ⁻¹' {r}) := by
    refine ⟨fun x ↦ k x - r, hk.sub continuous_const, ?_⟩
    ext
    simp [sub_eq_zero]
  obtain ⟨V, hv, hs, ht⟩ := clopen_menger_zero hz hm (isOpen_lt hk (continuous_const (y := 1)))
    (fun x (hx : k x = r) ↦ lt_of_eq_of_lt hx hr')
  refine ⟨V ∪ {x | k x < r},
    ⟨isOpen_compl_iff.mp ?_, hv.isOpen.union (isOpen_lt hk continuous_const)⟩, ?_, ?_⟩
  · have he : (V ∪ {x | k x < r})ᶜ = Vᶜ ∩ {x | r < k x} := by
      ext x
      change ¬ (x ∈ V ∨ k x < r) ↔ x ∉ V ∧ r < k x
      rw [not_or, not_lt]
      exact ⟨fun hx ↦ ⟨hx.1, lt_of_le_of_ne hx.2 fun e ↦ hx.1 (hs e.symm)⟩,
        fun hx ↦ ⟨hx.1, hx.2.le⟩⟩
    rw [he]
    exact hv.compl.isOpen.inter (isOpen_lt continuous_const hk)
  · intro x hx
    exact Or.inr (show k x < r by simpa [k, show f x = 0 from hx] using hr)
  · intro x hx
    have hne : f x ≠ 0 := disjoint_left.mp hd.symm hx
    have he : k x = 1 := by simp [k, show g x = 0 from hx, hne]
    exact fun h ↦ h.elim (fun hvx ↦ he.not_lt (ht hvx))
      (fun hl ↦ he.not_lt (lt_trans hl hr'))

end TopologyByExample.Independence
