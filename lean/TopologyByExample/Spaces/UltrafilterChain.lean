/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Cofinality.Ordinal
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Separation.Regular
public import TopologyByExample.Theorems.AlmostDisjointnessPrinciples

/-!
# The ultrafilter chain

Adjoin a chain of points indexed by the initial ordinal of the continuum to a discrete
copy of the naturals. Each new point has to see the traces of all earlier ultrafilters.
No subsequence of the naturals converges, since fewer than continuum many free ultrafilters
cannot meet every member of an almost disjoint family of size continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- Isolated naturals and a chain of specializations indexed by the continuum. -/
inductive UltrafilterChain
  | isolated (n : ℕ)
  | stage (i : (𝔠 : Cardinal.{0}).ord.ToType)

namespace UltrafilterChain

/-- Indices for the nonisolated points. -/
abbrev Index := (𝔠 : Cardinal.{0}).ord.ToType

/-- Choose free ultrafilters covering all infinite subsets of ℕ. -/
theorem exists_family :
    ∃ F : Index → Ultrafilter ℕ, (∀ i, (F i : Filter ℕ) ≤ cofinite) ∧
      ∀ A : Set ℕ, A.Infinite → ∃ i, A ∈ F i := by
  have hex (A : Set ℕ) :
      ∃ U : Ultrafilter ℕ, (U : Filter ℕ) ≤ cofinite ∧ (A.Infinite → A ∈ U) := by
    by_cases ha : A.Infinite
    · have := ha.cofinite_inf_principal_neBot
      let L := cofinite ⊓ 𝓟 A
      exact ⟨Ultrafilter.of L, (Ultrafilter.of_le L).trans inf_le_left,
        fun _ ↦ Ultrafilter.of_le L (mem_inf_of_right (mem_principal_self A))⟩
    · exact ⟨hyperfilter ℕ, hyperfilter_le_cofinite, fun h ↦ (ha h).elim⟩
  choose U hU hm using hex
  have hcard : #Index = #(Set ℕ) := by simp [Index, mk_set]
  obtain ⟨e⟩ := Cardinal.eq.mp hcard
  refine ⟨U ∘ e, fun i ↦ hU _, fun A h ↦ ⟨e.symm A, ?_⟩⟩
  simpa using hm A h

/-- A family of free ultrafilters containing every infinite subset of the naturals
in at least one of its members. -/
def family : Index → Ultrafilter ℕ := exists_family.choose

/-- An open set containing a stage contains every earlier stage. Its trace on the
naturals belongs to all the corresponding ultrafilters. -/
instance : TopologicalSpace UltrafilterChain where
  IsOpen U := ∀ i, stage i ∈ U → ∀ j ≤ i, stage j ∈ U ∧ isolated ⁻¹' U ∈ family j
  isOpen_univ := fun _ _ _ _ ↦ ⟨trivial, Filter.univ_mem⟩
  isOpen_inter U V hu hv i hi j hj := by
    obtain ⟨h₁, h₂⟩ := hu i hi.1 j hj
    obtain ⟨h₃, h₄⟩ := hv i hi.2 j hj
    exact ⟨⟨h₁, h₃⟩, Filter.inter_mem h₂ h₄⟩
  isOpen_sUnion S hs i hi j hj := by
    obtain ⟨U, hU, hi⟩ := mem_sUnion.mp hi
    obtain ⟨h₁, h₂⟩ := hs U hU i hi j hj
    exact ⟨mem_sUnion_of_mem h₁ hU, Filter.mem_of_superset h₂
      (preimage_mono (subset_sUnion_of_mem hU))⟩

private theorem stage_mem_closure {A : Set UltrafilterChain} {i j : Index}
    (h : i ≤ j) (hi : stage i ∈ A) : stage j ∈ closure A := by
  rw [mem_closure_iff]
  exact fun U ho hj ↦ ⟨stage i, (ho j hj i h).1, hi⟩

/-- A later stage is in the closure of the singleton consisting of an earlier stage. -/
theorem not_t1Space : ¬ T1Space UltrafilterChain := by
  intro h
  have : Nontrivial Index := Cardinal.one_lt_iff_nontrivial.mp
    (by simpa [Index] using Cardinal.one_lt_aleph0.trans aleph0_lt_continuum)
  obtain ⟨i, j, hij⟩ := exists_pair_lt Index
  have hm := stage_mem_closure hij.le (mem_singleton (stage i))
  rw [closure_singleton] at hm
  exact hij.ne' (stage.inj hm)

/-- Two separated sets cannot both meet the chain, so at least one of them is open. -/
theorem completelyNormalSpace : CompletelyNormalSpace UltrafilterChain := by
  refine ⟨fun s t hst hts ↦ separatedNhds_iff_disjoint.mp ?_⟩
  by_cases hs : ∃ i, stage i ∈ s
  · obtain ⟨i, hi⟩ := hs
    have ht : IsOpen t := by
      intro j hj
      rcases le_total i j with h | h
      · exact (disjoint_left.mp hst (stage_mem_closure h hi) hj).elim
      · exact (disjoint_left.mp hts hi (stage_mem_closure h hj)).elim
    exact ⟨(closure t)ᶜ, t, isClosed_closure.isOpen_compl, ht,
      hts.subset_compl_right, Subset.rfl, disjoint_compl_left.mono_right subset_closure⟩
  · have ho : IsOpen s := fun i hi ↦ (hs ⟨i, hi⟩).elim
    exact ⟨s, (closure s)ᶜ, ho, isClosed_closure.isOpen_compl, Subset.rfl,
      hst.symm.subset_compl_right, disjoint_compl_right.mono_left subset_closure⟩

private theorem finite_compl_of_covers_stages {U : Set UltrafilterChain} (ho : IsOpen U)
    (h : ∀ i, stage i ∈ U) : Uᶜ.Finite := by
  have hf : (isolated ⁻¹' U)ᶜ.Finite := by
    by_contra ha
    obtain ⟨i, hi⟩ := exists_family.choose_spec.2 _ ha
    exact compl_notMem (ho i (h i) i le_rfl).2 hi
  apply (hf.image isolated).subset
  rintro (n | i) hx
  · exact ⟨n, hx, rfl⟩
  · exact (hx (h i)).elim

/-- Some member of any countable open cover contains the whole chain and therefore
misses only finitely many isolated points. -/
theorem countablyCompactSpace : CountablyCompactSpace UltrafilterChain := by
  refine isCountablyCompact_univ_iff.mp (isCountablyCompact_iff_countable_open_cover.mpr ?_)
  intro U ho hc
  have hex : ∃ n, ∀ i, stage i ∈ U n := by
    by_contra! hn
    choose f hf using hn
    have hcf : ℵ₀ < Order.cof Index := by
      unfold Index
      rw [Ordinal.cof_toType, ← two_power_aleph0]
      exact Cardinal.lt_cof_ord_power le_rfl (by simp)
    have hb : BddAbove (range f) :=
      .of_not_isCofinal fun h ↦ hcf.not_ge ((Order.cof_le h).trans (countable_range f).le_aleph0)
    obtain ⟨i, hi⟩ := hb
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hc (mem_univ (stage i)))
    exact hf n (ho n i hn (f n) (hi (mem_range_self n))).1
  obtain ⟨n, hn⟩ := hex
  obtain ⟨t, ht⟩ := (finite_compl_of_covers_stages (ho n) hn).isCompact.elim_finite_subcover U ho
    ((subset_univ _).trans hc)
  refine ⟨insert n t, fun x _ ↦ ?_⟩
  by_cases hx : x ∈ U n
  · exact mem_iUnion₂.mpr ⟨n, Finset.mem_insert_self _ _, hx⟩
  · obtain ⟨m, hm, hxm⟩ := mem_iUnion₂.mp (ht hx)
    exact mem_iUnion₂.mpr ⟨m, Finset.mem_insert_of_mem hm, hxm⟩

private theorem omitted_subset (i : Index) (A : Set ℕ) (ha : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ ∀ j ≤ i, Bᶜ ∈ family j := by
  obtain ⟨b, hb, hd⟩ := AlmostDisjointnessPrinciples.exists_ad_family_continuum_subset ha
  suffices ∃ x, ∀ j ≤ i, (b x)ᶜ ∈ family j by
    obtain ⟨x, hx⟩ := this
    exact ⟨b x, (hb x).1, (hb x).2, hx⟩
  by_contra! h
  have hex (x : ℕ → Bool) : ∃ j : Iic i, b x ∈ family j := by
    obtain ⟨j, hj, he⟩ := h x
    exact ⟨⟨j, hj⟩, (Ultrafilter.mem_or_compl_mem _ _).resolve_right he⟩
  choose f hf using hex
  have hin : Function.Injective f := by
    intro x y he
    by_contra hxy
    have hx := hf x
    rw [he] at hx
    have hfin : (b x ∩ b y).Finite := hd x y hxy
    exact compl_notMem (Filter.inter_mem hx (hf y))
      (exists_family.choose_spec.1 _ hfin.compl_mem_cofinite)
  have hlt : #(Iic i) < #Index :=
    Cardinal.mk_Iic_lt i (by simp [Index]) (by simpa [Index] using aleph0_le_continuum)
  exact hlt.not_ge ((show #Index = #(ℕ → Bool) by simp [Index]).le.trans
    (mk_le_of_injective hin))

/-- The sequence of isolated points has no convergent subsequence. -/
theorem not_seqCompactSpace : ¬ SeqCompactSpace UltrafilterChain := by
  intro h
  obtain ⟨x, -, f, hf, hc⟩ := isSeqCompact_univ (x := isolated) (fun _ ↦ mem_univ _)
  cases x with
  | isolated n =>
    have ho : IsOpen ({isolated n} : Set UltrafilterChain) :=
      fun _ h ↦ by cases h
    obtain ⟨m, hm, hnm⟩ := ((hc.eventually (ho.eventually_mem (mem_singleton _))).and
      (hf.tendsto_atTop.eventually (eventually_gt_atTop n))).exists
    exact hnm.ne' (isolated.inj hm)
  | stage i =>
    obtain ⟨B, hB, hi, hu⟩ := omitted_subset i (range f) (infinite_range_of_injective hf.injective)
    let U := (stage '' Iic i) ∪ (isolated '' Bᶜ)
    have ho : IsOpen U := by
      rintro j (⟨k, hk, he⟩ | ⟨n, -, he⟩) l hl
      · cases he
        have hli := hl.trans hk
        refine ⟨Or.inl (mem_image_of_mem _ hli), Filter.mem_of_superset (hu l hli) ?_⟩
        exact fun n hn ↦ Or.inr (mem_image_of_mem _ hn)
      · cases he
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hc.eventually
      (ho.eventually_mem (Or.inl (mem_image_of_mem _ (mem_Iic.mpr le_rfl)))))
    apply hi
    apply ((finite_lt_nat N).image f).subset
    intro n hn
    obtain ⟨m, rfl⟩ := hB hn
    refine ⟨m, show m < N from lt_of_not_ge fun hm ↦ ?_, rfl⟩
    rcases hN m hm with ⟨k, -, he⟩ | ⟨k, hk, he⟩
    · cases he
    · exact hk (isolated.inj he ▸ hn)

end UltrafilterChain
end TopologyByExample
