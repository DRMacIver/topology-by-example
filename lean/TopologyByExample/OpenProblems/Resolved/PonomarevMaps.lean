/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17
import TopologyByExample.Spaces.MADPsiSpace
import Mathlib.SetTheory.Cardinal.Finsupp

/-!
# Two degrees of star-refinement paracompactness in a Ψ-space

Let `𝒜` be an infinite maximal almost disjoint family and `X` its Ψ-space. For every open cover
some finite set of natural numbers has second star equal to `X`, so `X` is `2`-sr-paracompact. On
the other hand every locally finite family of nonempty open subsets of `X` is finite. Attach to
every pair consisting of a finite subfamily `s` and a finite set `N` of numbers its own member
`b ∉ s`, and give `b` the neighbourhood that omits its finite intersection with `N ∪ ⋃ s`. In the
cover by these neighbourhoods and the isolated singletons, finitely many stars of members never
cover `X`, so `X` is not `1½`-sr-paracompact. This settles TBE-OP-3827, a question of Ponomarev
recorded by Bonanzinga and Matveev.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace
open scoped Cardinal
open TopologyByExample.PsiSpace

namespace TopologyByExample.OpenProblems.Resolved.PonomarevStars

variable {𝒜 : Set (Set ℕ)}

private theorem exists_nat_mem (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) {U : Set (PsiSpace 𝒜)}
    (hU : IsOpen U) (hne : U.Nonempty) : ∃ n, nat n ∈ U := by
  obtain ⟨_, hx, n, rfl⟩ := (denseRange_nat h𝒜.infinite_members).inter_open_nonempty U hU hne
  exact ⟨n, hx⟩

private theorem finite_star (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜)
    (𝒰 : Set (Set (PsiSpace 𝒜))) (ho : ∀ U ∈ 𝒰, IsOpen U) (hc : ⋃₀ 𝒰 = univ) :
    ∃ N : ℕ, ∀ x, ∃ k ≤ N, x ∈ starSet (starSet {nat k} 𝒰) 𝒰 := by
  by_contra! hn
  choose x hx using hn
  have hU (n : ℕ) : ∃ U ∈ 𝒰, x n ∈ U := by
    have := (hc.symm ▸ mem_univ (x n) : x n ∈ ⋃₀ 𝒰)
    exact this
  choose U hU𝒰 hxU using hU
  have hdis (n k : ℕ) (hk : k ≤ n) : Disjoint (U n) (starSet {nat k} 𝒰) := by
    refine disjoint_left.mpr fun y hy hys => hx n k hk ?_
    exact mem_sUnion.mpr ⟨U n, ⟨hU𝒰 n, ⟨y, hys, hy⟩⟩, hxU n⟩
  choose k hk using fun n => exists_nat_mem h𝒜 (ho _ (hU𝒰 n)) ⟨x n, hxU n⟩
  have hlt (n : ℕ) : n < k n := by
    by_contra h
    refine disjoint_left.mp (hdis n (k n) (not_lt.mp h)) (hk n) ?_
    obtain ⟨W, hW, hkW⟩ := (hc.symm ▸ mem_univ (nat (k n)) : nat (k n) ∈ ⋃₀ 𝒰)
    exact mem_sUnion.mpr ⟨W, ⟨hW, ⟨_, rfl, hkW⟩⟩, hkW⟩
  have hinf : (range k).Infinite := by
    refine infinite_of_not_bddAbove fun ⟨M, hM⟩ => ?_
    exact absurd (hM ⟨M, rfl⟩) (not_le.mpr (hlt M))
  obtain ⟨A, hA, hAi⟩ := h𝒜.meets_infinite _ hinf
  obtain ⟨W, hW, hAW⟩ := (hc.symm ▸ mem_univ (point ⟨A, hA⟩) : point ⟨A, hA⟩ ∈ ⋃₀ 𝒰)
  have hfin := isOpen_iff.mp (ho W hW) ⟨A, hA⟩ hAW
  obtain ⟨j, ⟨hjA, -⟩, hjW⟩ := hAi.exists_notMem_finite hfin
  have hjW' : nat j ∈ W := by
    by_contra h
    exact hjW ⟨hjA, h⟩
  obtain ⟨m, ⟨hmA, n, rfl⟩, hm⟩ := hAi.exists_notMem_finite
    (hfin.union ((finite_Iio j).image k))
  have hmW : nat (k n) ∈ W := by
    by_contra h
    exact hm (Or.inl ⟨hmA, h⟩)
  have hjn : j ≤ n := by
    by_contra h
    exact hm (Or.inr ⟨n, not_le.mp h, rfl⟩)
  exact disjoint_left.mp (hdis n j hjn) (hk n) (mem_sUnion.mpr ⟨W, ⟨hW, ⟨_, rfl, hjW'⟩⟩, hmW⟩)

private theorem isOpen_starSet {X : Type} [TopologicalSpace X] {𝒰 : Set (Set X)}
    (ho : ∀ U ∈ 𝒰, IsOpen U) (A : Set X) : IsOpen (starSet A 𝒰) :=
  isOpen_sUnion fun U hU => ho U hU.1

private theorem two_sr (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) :
    Opit2Ch01To17.IsIntSrParacompact (PsiSpace 𝒜) 2 := by
  intro 𝒰 ho hc
  obtain ⟨N, hN⟩ := finite_star h𝒜 𝒰 ho hc
  refine ⟨Fin (N + 1), fun i => starSet (starSet {nat i} 𝒰) 𝒰, locallyFinite_of_finite _,
    fun i => ⟨isOpen_starSet ho _, nat i, Subset.rfl⟩, ?_⟩
  refine eq_univ_of_forall fun x => ?_
  obtain ⟨k, hk, hx⟩ := hN x
  exact mem_iUnion.mpr ⟨⟨k, Nat.lt_succ_of_le hk⟩, hx⟩

private theorem finite_of_locallyFinite (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) {ι : Type}
    {V : ι → Set (PsiSpace 𝒜)} (hV : LocallyFinite V) (ho : ∀ i, IsOpen (V i)) :
    {i | (V i).Nonempty}.Finite := by
  classical
  by_contra hinf
  have hk (i : ι) : ∃ n, (V i).Nonempty → nat n ∈ V i := by
    by_cases h : (V i).Nonempty
    · exact (exists_nat_mem h𝒜 (ho i) h).imp fun n hn _ => hn
    · exact ⟨0, fun h' => (h h').elim⟩
  choose k hk using hk
  have hK : (k '' {i | (V i).Nonempty}).Infinite := by
    intro hfin
    refine hinf ((hfin.biUnion (t := fun n => {i | nat n ∈ V i})
      fun n _ => hV.point_finite (nat n)).subset fun i hi => ?_)
    exact mem_biUnion (mem_image_of_mem k hi) (hk i hi)
  obtain ⟨A, hA, hAi⟩ := h𝒜.meets_infinite _ hK
  obtain ⟨W, hW, hWf⟩ := hV (point ⟨A, hA⟩)
  obtain ⟨F, hF⟩ := mem_nhds_point_iff.mp hW
  refine hAi (((hWf.image k).union F.finite_toSet).subset ?_)
  rintro _ ⟨hnA, i, hi, rfl⟩
  by_cases h : k i ∈ F
  · exact Or.inr h
  · exact Or.inl ⟨i, ⟨nat (k i), hk i hi, hF (inl_mem_basic_iff.mpr ⟨hnA, h⟩)⟩, rfl⟩

private theorem exists_label (hi : 𝒜.Infinite) :
    ∃ b : Finset 𝒜 × Finset ℕ → 𝒜, Function.Injective b ∧ ∀ p, b p ∉ p.1 := by
  have : Infinite 𝒜 := hi.to_subtype
  have hcard : #((Finset 𝒜 × Finset ℕ) × 𝒜) ≤ #𝒜 := by
    have h1 : ℵ₀ ≤ #𝒜 := Cardinal.aleph0_le_mk 𝒜
    simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_finset_of_infinite, Cardinal.mk_nat]
    rw [Cardinal.mul_aleph0_eq h1, Cardinal.mul_eq_self h1]
  obtain ⟨j⟩ := hcard
  have hex (p : Finset 𝒜 × Finset ℕ) : ∃ m, j (p, m) ∉ p.1 := by
    by_contra! h
    have hr : (range fun m => j (p, m)).Finite := p.1.finite_toSet.subset (range_subset_iff.mpr h)
    exact infinite_range_of_injective
      (fun a b hab => (Prod.mk.inj (j.injective hab)).2) hr
  choose m hm using hex
  exact ⟨fun p => j (p, m p), fun p q hpq => (Prod.mk.inj (j.injective hpq)).1, hm⟩

private theorem exists_tails (hi : 𝒜.Infinite) (h𝒜 : IsAlmostDisjointFamily 𝒜) :
    ∃ F : 𝒜 → Finset ℕ, ∀ (s : Finset 𝒜) (N : Finset ℕ), ∃ b ∉ s, ∀ n ∈ b.val, n ∉ F b →
      n ∉ N ∧ ∀ a ∈ s, n ∉ a.val := by
  classical
  obtain ⟨b, hb, hbs⟩ := exists_label hi
  have hfin (p : Finset 𝒜 × Finset ℕ) :
      ((b p).val ∩ (p.2 ∪ ⋃ a ∈ p.1, a.val)).Finite := by
    rw [inter_union_distrib_left]
    refine (p.2.finite_toSet.subset inter_subset_right).union ?_
    rw [inter_iUnion₂]
    refine p.1.finite_toSet.biUnion fun a ha => ?_
    exact h𝒜.finite_inter (b p).property a.property
      fun he => hbs p ((Subtype.ext he : b p = a) ▸ ha)
  refine ⟨fun a => if h : ∃ p, b p = a then (hfin h.choose).toFinset else ∅, fun s N => ?_⟩
  refine ⟨b (s, N), hbs (s, N), fun n hn hnF => ?_⟩
  have h : ∃ p, b p = b (s, N) := ⟨_, rfl⟩
  beta_reduce at hnF
  rw [dite_eq_left h, hb h.choose_spec] at hnF
  have hnF' : ¬ (n ∈ (b (s, N)).val ∧ (n ∈ N ∨ ∃ a ∈ s, n ∈ a.val)) := by
    simpa using hnF
  constructor
  · exact fun h => hnF' ⟨hn, Or.inl h⟩
  · exact fun a ha h => hnF' ⟨hn, Or.inr ⟨a, ha, h⟩⟩

private theorem not_half_sr (hi : 𝒜.Infinite) (h𝒜 : IsMaximalAlmostDisjointFamily 𝒜) :
    ¬ Opit2Ch01To17.IsHalfSrParacompact (PsiSpace 𝒜) 1 := by
  classical
  intro h
  obtain ⟨F, hF⟩ := exists_tails hi h𝒜.toIsAlmostDisjointFamily
  let 𝒰 : Set (Set (PsiSpace 𝒜)) := range (fun a => basic a (F a)) ∪ range fun n => {nat n}
  have ho : ∀ U ∈ 𝒰, IsOpen U := by
    rintro _ (⟨a, rfl⟩ | ⟨n, rfl⟩)
    · exact isOpen_basic a _
    · exact isOpen_singleton_nat n
  have hc : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun x => ?_
    cases x with
    | nat n => exact ⟨_, Or.inr ⟨n, rfl⟩, rfl⟩
    | point a => exact ⟨_, Or.inl ⟨a, rfl⟩, mem_basic a _⟩
  obtain ⟨ι, V, hV, hVo, hVc⟩ := h 𝒰 ho hc
  have hfin := finite_of_locallyFinite h𝒜 hV fun i => (hVo i).1
  have hsub (i : ι) : ∃ (s : Finset 𝒜) (N : Finset ℕ),
      V i ⊆ starSet ((⋃ a ∈ s, basic a ∅) ∪ nat '' N) 𝒰 := by
    obtain ⟨U, hU, hVU⟩ := (hVo i).2
    have hmono {A B : Set (PsiSpace 𝒜)} (hAB : A ⊆ B) : starSet A 𝒰 ⊆ starSet B 𝒰 := by
      rintro x ⟨W, ⟨hW, y, hy, hyW⟩, hx⟩
      exact ⟨W, ⟨hW, y, hAB hy, hyW⟩, hx⟩
    rcases hU with ⟨a, rfl⟩ | ⟨n, rfl⟩
    · refine ⟨{a}, ∅, hVU.trans (hmono ?_)⟩
      intro y hy
      refine Or.inl (mem_iUnion₂.mpr ⟨a, Finset.mem_singleton_self a, ?_⟩)
      cases y with
      | nat n => exact inl_mem_basic_iff.mpr ⟨(inl_mem_basic_iff.mp hy).1, by simp⟩
      | point c => exact inr_mem_basic_iff.mpr (inr_mem_basic_iff.mp hy)
    · refine ⟨∅, {n}, hVU.trans (hmono ?_)⟩
      rintro _ rfl
      exact Or.inr ⟨n, by simp, rfl⟩
  choose s N hsN using hsub
  obtain ⟨b, hbs, hb⟩ := hF (hfin.toFinset.biUnion s) (hfin.toFinset.biUnion N)
  obtain ⟨i, hbi⟩ := mem_iUnion.mp (hVc.symm ▸ mem_univ (point b) : point b ∈ ⋃ i, V i)
  have hi' : i ∈ hfin.toFinset := hfin.mem_toFinset.mpr ⟨_, hbi⟩
  obtain ⟨W, ⟨hW, y, hy, hyW⟩, hbW⟩ := hsN i hbi
  rcases hW with ⟨a, rfl⟩ | ⟨n, rfl⟩
  · obtain rfl : b = a := inr_mem_basic_iff.mp hbW
    rcases hy with hy | ⟨n, hn, rfl⟩
    · obtain ⟨a, ha, hya⟩ := mem_iUnion₂.mp hy
      have ha' : a ∈ hfin.toFinset.biUnion s := Finset.mem_biUnion.mpr ⟨i, hi', ha⟩
      cases y with
      | nat n =>
        have h1 := inl_mem_basic_iff.mp hyW
        exact (hb n h1.1 h1.2).2 a ha' (inl_mem_basic_iff.mp hya).1
      | point c =>
        obtain rfl := inr_mem_basic_iff.mp hya
        obtain rfl := inr_mem_basic_iff.mp hyW
        exact hbs ha'
    · have h1 := inl_mem_basic_iff.mp hyW
      exact (hb n h1.1 h1.2).1 (Finset.mem_biUnion.mpr ⟨i, hi', hn⟩)
  · cases hbW

/-- There is a Tychonoff `2`-sr-paracompact space that is not `1½`-sr-paracompact: the Ψ-space of
any infinite maximal almost disjoint family. -/
theorem op3827 : Opit2Ch01To17.PonomarevTwoSrParacompactNotThreeHalvesSrParacompact := by
  have h := maximal_infiniteMADFamily
  have := PsiSpace.t2Space h.finite_inter
  have := PsiSpace.zeroDimensionalSpace h.finite_inter
  exact ⟨PsiSpace infiniteMADFamily, inferInstance, inferInstance, two_sr h,
    not_half_sr infinite_infiniteMADFamily h⟩

end TopologyByExample.OpenProblems.Resolved.PonomarevStars
