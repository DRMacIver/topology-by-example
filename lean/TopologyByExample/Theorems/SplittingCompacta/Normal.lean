/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplittingCompacta.Separable
public import TopologyByExample.Theorems.CompactHausdorffCore

/-!
# A completely normal compactum without convergent sequences

The space of a splitting system is completely normal. Given two separated sets, let `P` be the
intersection of their closures. Countable dense subsets of the two sets and of `P` show that `P`
is determined by the restrictions to some countable ordinal, so `P` is a `G_δ` set. Its complement
is `σ`-compact, hence normal, and contains the two sets, whose closures in it are disjoint.

An infinite set of points converging to `x` would have an infinite set of levels at the
restrictions of `x`, and at one which is not exceptional the real of the node sends infinitely
many of the points to the wrong side.

So the splitting principle gives a hereditarily separable, completely normal compact Hausdorff
space without nontrivial convergent sequences.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Filter Topology

namespace TopologyByExample.SplittingCompacta

open OrdinalCombinatorics

namespace System

variable {S : System}

/-- Beyond some countable ordinal, a countable set has no exceptional nodes, and its members are
separated. -/
private theorem exists_uniform (hS : S.IsSplitting) {Y : Set S.Space} (hY : Y.Countable) :
    ∃ g, ∀ a, g ≤ a → (∀ y, S.IsLimitAt Y y a → y ∈ closure Y) ∧
      ∀ z ∈ Y, ∀ z' ∈ Y, AgreeBelow z z' a → z = z' := by
  choose e he using fun p : S.Space × S.Space ↦ exists_forall_not_agreeBelow p.1 p.2
  obtain ⟨δ, hδ⟩ := exists_forall_lt ((hY.prod hY).image e)
  have hsep {a} (ha : δ ≤ a) (z) (hz : z ∈ Y) (z') (hz' : z' ∈ Y) (h : AgreeBelow z z' a) :
      z = z' := by
    by_contra hne
    exact he (z, z') hne (h.mono ((hδ _ ⟨(z, z'), ⟨hz, hz'⟩, rfl⟩).le.trans ha))
  obtain ⟨E, hEc, hE⟩ := hS.countable Y hY δ
  obtain ⟨g, hg⟩ := exists_forall_lt ((hEc.image Prod.fst).insert δ)
  have hgδ : δ < g := hg δ (mem_insert _ _)
  refine ⟨g, fun a ha ↦ ⟨fun y hy ↦ ?_, hsep (hgδ.le.trans ha)⟩⟩
  refine hy.mem_closure (δ := δ) (fun z hz z' hz' h h' ↦ hsep le_rfl z hz z' hz' (h.symm.trans h'))
    (hgδ.le.trans ha) fun b hb ↦ hE b (hgδ.le.trans (ha.trans hb)) y fun p hp hpb ↦ ?_
  exact ((hg p.1 (mem_insert_of_mem _ ⟨p, hp, rfl⟩)).trans_le (ha.trans hb)).ne hpb |>.elim

/-- A point of the closure of a set without the restriction of a member is a limit. -/
private theorem isAdherentAt_of_mem_closure {Y : Set S.Space} {y : S.Space} (hy : y ∈ closure Y)
    (a : OmegaOne) : S.IsAdherentAt Y y a := by
  refine or_iff_not_imp_right.mpr fun h t _ ↦ ?_
  obtain ⟨z, hz, hzY⟩ := mem_closure_iff_nhds.mp hy _
    ((biInter_finset_mem t).mpr fun b _ ↦ nb_mem_nhds y b)
  exact ⟨z, hzY, fun h' ↦ h ⟨z, hzY, h'⟩, mem_iInter₂.mp hz⟩

/-- **Complete normality.** -/
theorem IsSplitting.completelyNormalSpace (hS : S.IsSplitting) : CompletelyNormalSpace S.Space := by
  refine ⟨fun H K hHK hKH ↦ separatedNhds_iff_disjoint.mp ?_⟩
  let P : Set S.Space := closure H ∩ closure K
  have hP : IsClosed P := isClosed_closure.inter isClosed_closure
  obtain ⟨H₀, hH₀, hHc, hHd⟩ := hS.exists_countable_dense H
  obtain ⟨K₀, hK₀, hKc, hKd⟩ := hS.exists_countable_dense K
  obtain ⟨P₀, hP₀, hPc, hPd⟩ := hS.exists_countable_dense P
  obtain ⟨g₁, h₁⟩ := exists_uniform hS hHc
  obtain ⟨g₂, h₂⟩ := exists_uniform hS hKc
  obtain ⟨g₃, h₃⟩ := exists_uniform hS hPc
  let g := max g₁ (max g₂ g₃)
  replace h₁ := h₁ g (le_max_left _ _)
  replace h₂ := h₂ g ((le_max_left _ _).trans (le_max_right _ _))
  replace h₃ := h₃ g ((le_max_right _ _).trans (le_max_right _ _))
  -- A point with the restriction of a point of `P₀` belongs to the closure of each set.
  have side_mem {A A₀ : Set S.Space} (hA : A₀ ⊆ A) (hd : A ⊆ closure A₀)
      (hu : (∀ y, S.IsLimitAt A₀ y g → y ∈ closure A₀) ∧
        ∀ z ∈ A₀, ∀ z' ∈ A₀, AgreeBelow z z' g → z = z')
      {p y : S.Space} (hp : p ∈ closure A) (hpA : p ∉ A) (hpy : AgreeBelow p y g) :
      y ∈ closure A := by
    have hcl : closure A = closure A₀ :=
      subset_antisymm (closure_minimal hd isClosed_closure) (closure_mono hA)
    rw [hcl] at hp ⊢
    refine hu.1 y (IsLimitAt.congr (fun t _ ↦ ?_) hpy)
    by_cases hz₀ : ∃ z₀ ∈ A₀, AgreeBelow p z₀ g
    · obtain ⟨z₀, hz₀, h₀⟩ := hz₀
      have hne : p ≠ z₀ := fun h ↦ hpA (h ▸ hA hz₀)
      obtain ⟨z, ⟨hzt, hzz⟩, hz⟩ := mem_closure_iff_nhds.mp hp _
        (inter_mem ((biInter_finset_mem t).mpr fun b _ ↦ nb_mem_nhds p b)
          (isOpen_ne.mem_nhds hne))
      exact ⟨z, hz, fun h ↦ hzz (hu.2 z hz z₀ hz₀ (h.symm.trans h₀)), mem_iInter₂.mp hzt⟩
    · obtain ⟨z, hzt, hz⟩ := mem_closure_iff_nhds.mp hp _
        ((biInter_finset_mem t).mpr fun b _ ↦ nb_mem_nhds p b)
      exact ⟨z, hz, fun h ↦ hz₀ ⟨z, hz, h⟩, mem_iInter₂.mp hzt⟩
  have hsat : saturation S P g ⊆ P := by
    rintro y ⟨p, hp, hpy⟩
    rcases (isAdherentAt_of_mem_closure (hPd hp) g).congr hpy with h | ⟨q, hq, hyq⟩
    · exact hP.closure_subset_iff.mpr hP₀ (h₃.1 y h)
    · obtain ⟨hqH, hqK⟩ := hP₀ hq
      exact ⟨side_mem hH₀ hHd h₁ hqH (fun h ↦ disjoint_left.mp hKH h hqK) hyq.symm,
        side_mem hK₀ hKd h₂ hqK (fun h ↦ disjoint_left.mp hHK hqH h) hyq.symm⟩
  obtain ⟨T, hTo, hTc, hT⟩ := hS.isGδ g P hP hsat
  have hσ : IsLindelof Pᶜ := by
    rw [hT, compl_sInter]
    refine (hTc.image _).isLindelof_sUnion ?_
    rintro _ ⟨U, hU, rfl⟩
    exact (hTo U hU).isClosed_compl.isLindelof
  have : LindelofSpace ↥(Pᶜ) := isLindelof_iff_lindelofSpace.mp hσ
  have hdis : Disjoint ((↑) ⁻¹' closure H : Set ↥(Pᶜ)) ((↑) ⁻¹' closure K) :=
    disjoint_left.mpr fun x hx hx' ↦ x.property ⟨hx, hx'⟩
  obtain ⟨U, V, hU, hV, hHU, hKV, hUV⟩ := normal_separation
    (isClosed_closure.preimage continuous_subtypeVal)
    (isClosed_closure.preimage continuous_subtypeVal) hdis
  have hPo : IsOpen Pᶜ := hP.isOpen_compl
  refine ⟨(↑) '' U, (↑) '' V, hPo.isOpenMap_subtypeVal _ hU, hPo.isOpenMap_subtypeVal _ hV,
    fun x hx ↦ ?_, fun x hx ↦ ?_, disjoint_image_of_injective Subtype.val_injective hUV⟩
  · exact ⟨⟨x, fun h ↦ disjoint_left.mp hKH hx h.2⟩, hHU (subset_closure hx), rfl⟩
  · exact ⟨⟨x, fun h ↦ disjoint_left.mp hHK h.1 hx⟩, hKV (subset_closure hx), rfl⟩

/-- **No nontrivial convergent sequences.** -/
theorem IsSplitting.not_hasNontrivialConvergentSequence (hS : S.IsSplitting) :
    ¬ HasNontrivialConvergentSequence S.Space := by
  rintro ⟨u, x, hu, hux⟩
  choose e he using fun n ↦ exists_forall_not_agreeBelow x (u n)
  obtain ⟨δ, hδ⟩ := exists_forall_lt (countable_range e)
  let Y : Set S.Space := range u \ {x}
  obtain ⟨E, hEc, hE⟩ := hS.countable Y ((countable_range u).mono sdiff_subset) δ
  obtain ⟨a, ha⟩ := exists_forall_lt ((hEc.image Prod.fst).insert δ)
  have haδ : δ < a := ha δ (mem_insert _ _)
  have hδY (z) (hz : z ∈ Y) : ¬ AgreeBelow x z δ := by
    obtain ⟨⟨n, rfl⟩, hne⟩ := hz
    exact fun h ↦ he n (Ne.symm hne) (h.mono (hδ _ ⟨n, rfl⟩).le)
  have hgood : S.GoodAt Y δ x a := hE a haδ.le x fun p hp hpa ↦
    ((ha p.1 (mem_insert_of_mem _ ⟨p, hp, rfl⟩)).ne hpa).elim
  have hnear (b : OmegaOne) : {z ∈ Y | z ∉ nb S x b}.Finite := by
    have h : {n | u n ∉ nb S x b}.Finite := by
      have := hux (nb_mem_nhds x b)
      rwa [← Nat.cofinite_eq_atTop] at this
    refine (h.image u).subset ?_
    rintro z ⟨⟨⟨n, rfl⟩, -⟩, hz⟩
    exact ⟨n, hz, rfl⟩
  have hYinf : Y.Infinite := (infinite_range_of_injective hu).sdiff (finite_singleton x)
  have hl : S.IsLimitAt Y x a := by
    intro t _
    have hfin : (⋃ b ∈ t, {z ∈ Y | z ∉ nb S x b}).Finite :=
      t.finite_toSet.biUnion fun b _ ↦ hnear b
    obtain ⟨z, hz, hzt⟩ := (hYinf.sdiff hfin).nonempty
    refine ⟨z, hz, fun h ↦ hδY z hz (h.mono haδ.le), fun b hb ↦ ?_⟩
    by_contra hzb
    exact hzt (mem_iUnion₂.mpr ⟨b, hb, hz, hzb⟩)
  have hinf := hgood (hl.infinite_levels hδY haδ.le) (!x a)
  refine hinf (((hnear a).image fun z ↦
    open Classical in if h : ∃ d < δ, IsDiff x z d then S.level x a h.choose else 0).subset ?_)
  rintro n ⟨⟨z, hz, d, hd, hdz, rfl⟩, hn⟩
  have hex : ∃ d < δ, IsDiff x z d := ⟨d, hd, hdz⟩
  refine ⟨z, ⟨hz, fun h ↦ ?_⟩, ?_⟩
  · have := (side_of_isDiff (S := S) hdz (hd.trans haδ)).symm.trans h
    rw [hn] at this
    exact Bool.not_ne_self _ this
  · exact (dite_eq_left hex).trans (by rw [hex.choose_spec.2.unique hdz])

instance infinite_space : Infinite S.Space := by
  have : Infinite OmegaOne := not_finite_iff_infinite.mp fun h ↦ by
    obtain ⟨b, hb⟩ := exists_forall_lt (finite_univ (α := OmegaOne)).countable
    exact (hb b (mem_univ _)).false
  classical
  refine Infinite.of_injective (fun a : OmegaOne ↦ (fun b ↦ decide (b = a) : Branch)) fun a b h ↦ ?_
  simpa using congrFun h a

end System

/-- **The splitting principle** gives a hereditarily separable, completely normal compact Hausdorff
space without nontrivial convergent sequences. -/
theorem SplittingPrinciple.exists_compactum (h : SplittingPrinciple) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧ CompletelyNormalSpace X ∧
      HereditarilySeparableSpace X ∧ Infinite X ∧ ¬ HasNontrivialConvergentSequence X :=
  let ⟨S, hS⟩ := h
  ⟨S.Space, inferInstance, inferInstance, inferInstance, hS.completelyNormalSpace,
    hS.hereditarilySeparableSpace, inferInstance, hS.not_hasNontrivialConvergentSequence⟩

end TopologyByExample.SplittingCompacta
