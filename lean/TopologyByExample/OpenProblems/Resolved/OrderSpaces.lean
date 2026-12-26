/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples03

/-!
# Two spaces built from chains

* The nonempty sets of real numbers, where a set of points is open if it contains all nonempty
  subsets of its members. Principal ideals are compact, open and regular open. A zero-dimensional
  subspace contains no two comparable points, and the space contains an uncountable chain.
* A well-ordered set of order type the successor of the continuum, where `U` is open if it contains
  all but countably many of the points above each of its points. Countable sets are closed, so
  compact sets are finite and the space is well-filtered; it is hereditarily Lindelöf, and a dense
  set is unbounded.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.OrderSpaces

/-! ### Nonempty sets of reals -/

private def Sets : Type := {s : Set ℝ // s.Nonempty}

private instance : TopologicalSpace Sets where
  IsOpen U := ∀ a ∈ U, ∀ b : Sets, b.val ⊆ a.val → b ∈ U
  isOpen_univ := fun _ _ _ _ ↦ trivial
  isOpen_inter _ _ hU hV := fun a ha b hb ↦ ⟨hU a ha.1 b hb, hV a ha.2 b hb⟩
  isOpen_sUnion _ hS := fun a ⟨U, hU, ha⟩ b hb ↦ ⟨U, hU, hS U hU a ha b hb⟩

private theorem isOpen_sets {U : Set Sets} :
    IsOpen U ↔ ∀ a ∈ U, ∀ b : Sets, b.val ⊆ a.val → b ∈ U := Iff.rfl

/-- The principal ideal of a set. -/
private def Below (a : Sets) : Set Sets := {b | b.val ⊆ a.val}

private theorem mem_below (a : Sets) : a ∈ Below a := show a.val ⊆ a.val from subset_rfl

private theorem isOpen_below (a : Sets) : IsOpen (Below a) :=
  isOpen_sets.mpr fun _ hb _ hc ↦ hc.trans hb

private theorem below_subset {a : Sets} {U : Set Sets} (hU : IsOpen U) (ha : a ∈ U) :
    Below a ⊆ U := fun b hb ↦ isOpen_sets.mp hU a ha b hb

private theorem isCompact_below (a : Sets) : IsCompact (Below a) := by
  refine isCompact_of_finite_subcover fun U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_below a))
  exact ⟨{i}, fun b hb ↦ mem_biUnion (Finset.mem_singleton_self i) (below_subset (hU i) hi hb)⟩

private theorem basis {S : Set (Set Sets)} (hS : ∀ U ∈ S, IsOpen U) (h : ∀ a, Below a ∈ S) :
    IsTopologicalBasis S :=
  isTopologicalBasis_of_isOpen_of_nhds hS fun a _ ha hU ↦
    ⟨Below a, h a, mem_below a, below_subset hU ha⟩

private theorem prespectral : PrespectralSpace Sets :=
  ⟨basis (fun _ h ↦ h.1) fun a ↦ ⟨isOpen_below a, isCompact_below a⟩⟩

private theorem semiregular : SemiregularSpace Sets := by
  refine ⟨basis (fun _ hU ↦ ?_) fun a ↦ ?_⟩
  · rw [← show interior (closure _) = _ from hU]
    exact isOpen_interior
  · refine subset_antisymm (fun b hb r hr ↦ ?_)
      (interior_maximal subset_closure (isOpen_below a))
    let p : Sets := ⟨{r}, singleton_nonempty r⟩
    have hr' : p ∈ closure (Below a) :=
      interior_subset (below_subset isOpen_interior hb (singleton_subset_iff.mpr hr))
    obtain ⟨c, hc, hca⟩ := mem_closure_iff.mp hr' _ (isOpen_below p) (mem_below p)
    obtain ⟨x, hx⟩ := c.property
    have : x = r := hc hx
    exact this ▸ hca hx

private theorem not_countableDimensional : ¬ CountableDimensionalSpace Sets := by
  rintro ⟨A, hA, hz⟩
  let c : ℝ → Sets := fun r ↦ ⟨Iic r, r, le_rfl⟩
  have hn : ∀ r, ∃ n, c r ∈ A n := fun r ↦ mem_iUnion.mp (hA ▸ mem_univ _)
  choose n hn using hn
  have key : ∀ r r', r < r' → n r ≠ n r' := by
    intro r r' hr he
    have := hz (n r)
    have hr' : c r' ∈ A (n r) := he ▸ hn r'
    have hbasis := isTopologicalBasis_isClopen (X := A (n r))
    obtain ⟨V, hV, hrV, hVs⟩ := hbasis.exists_subset_of_mem_open
      (show (⟨c r, hn r⟩ : A (n r)) ∈ Subtype.val ⁻¹' Below (c r) from
        (mem_below (c r))) ((isOpen_below _).preimage continuous_subtypeVal)
    have hr'V : (⟨c r', hr'⟩ : A (n r)) ∈ V := by
      by_contra h
      obtain ⟨O, hO, hOV⟩ := isOpen_induced_iff.mp hV.compl.isOpen
      have h₁ : c r' ∈ O := by
        have : (⟨c r', hr'⟩ : A (n r)) ∈ Subtype.val ⁻¹' O := hOV ▸ h
        exact this
      have h₂ : (⟨c r, hn r⟩ : A (n r)) ∈ Subtype.val ⁻¹' O :=
        below_subset hO h₁ (Iic_subset_Iic.mpr hr.le)
      rw [hOV] at h₂
      exact h₂ hrV
    exact hr.not_ge (Iic_subset_Iic.mp (hVs hr'V))
  have hinj : Function.Injective n := fun r r' h ↦ by
    by_contra hne
    obtain h' | h' := lt_or_gt_of_ne hne
    · exact key r r' h' h
    · exact key r' r h' h.symm
  exact not_countable (α := ℝ) hinj.countable

open FrontierMined in
/-- A semiregular space with a base of compact open sets need not be countable-dimensional. -/
theorem op11389 : RankedTriple0587 :=
  ⟨Sets, inferInstance, prespectral, not_countableDimensional, semiregular⟩

/-! ### Final segments minus countable sets -/

section Final

variable {W : Type} [LinearOrder W]

/-- `U` is open if it contains all but countably many points above each of its points. -/
@[implicit_reducible]
private def finalTopology (W : Type) [LinearOrder W] : TopologicalSpace W where
  IsOpen U := ∀ x ∈ U, (Ici x \ U).Countable
  isOpen_univ := fun x _ ↦ by simp
  isOpen_inter U V hU hV := fun x hx ↦ by
    refine Set.Countable.mono ?_ ((hU x hx.1).union (hV x hx.2))
    intro y hy
    by_cases h : y ∈ U
    · exact Or.inr ⟨hy.1, fun h' ↦ hy.2 ⟨h, h'⟩⟩
    · exact Or.inl ⟨hy.1, h⟩
  isOpen_sUnion S hS := fun x ⟨U, hU, hx⟩ ↦ by
    refine Set.Countable.mono ?_ (hS U hU x hx)
    exact fun _ hy ↦ ⟨hy.1, fun h ↦ hy.2 ⟨U, hU, h⟩⟩

attribute [local instance] finalTopology

private theorem isOpen_final {U : Set W} : IsOpen U ↔ ∀ x ∈ U, (Ici x \ U).Countable := Iff.rfl

private theorem isClosed_countable {C : Set W} (hC : C.Countable) : IsClosed C := by
  rw [← isOpen_compl_iff, isOpen_final]
  exact fun x _ ↦ hC.mono fun y hy ↦ not_not.mp hy.2

private theorem compact_finite {K : Set W} (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  obtain ⟨E, hEK, hEc, hE⟩ := (show K.Infinite from hinf).exists_subset_countable_infinite
  have hc : IsCompact E := hK.of_isClosed_subset (isClosed_countable hEc) hEK
  have : DiscreteTopology E := by
    refine discreteTopology_subtype_iff'.mpr fun x hx ↦
      ⟨(E \ {x})ᶜ, (isClosed_countable (hEc.mono sdiff_subset)).isOpen_compl, ?_⟩
    ext y
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · by_contra hne
      exact h.1 ⟨h.2, hne⟩
    · obtain rfl : y = x := h
      exact ⟨fun h ↦ h.2 rfl, hx⟩
  exact hE (hc.finite ⟨this⟩)

private theorem wellFiltered : WellFilteredSpace W := by
  refine ⟨fun 𝒦 hne hdir hK U _ hU ↦ ?_⟩
  obtain ⟨K, hK𝒦, hmin⟩ := WellFounded.has_min (measure fun K : Set W ↦ K.ncard).wf 𝒦 hne
  refine ⟨K, hK𝒦, (subset_sInter fun L hL ↦ ?_).trans hU⟩
  obtain ⟨M, hM, hMK, hML⟩ := hdir K hK𝒦 L hL
  have : M = K := eq_of_subset_of_ncard_le hMK (not_lt.mp (hmin M hM))
    (compact_finite (hK K hK𝒦).1)
  exact this ▸ hML

private theorem hereditarilyLindelof [WellFoundedLT W] : HereditarilyLindelofSpace W := by
  refine .of_forall_isOpen fun S _ ↦ isLindelof_of_countable_subcover fun U hU hcov ↦ ?_
  obtain rfl | hne := S.eq_empty_or_nonempty
  · exact ⟨∅, countable_empty, empty_subset _⟩
  obtain ⟨m, hm, hmin⟩ := WellFounded.has_min (wellFounded_lt (α := W)) S hne
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hm)
  have hc : (S \ U i).Countable := by
    refine Set.Countable.mono ?_ (isOpen_final.mp (hU i) m hi)
    exact fun x hx ↦ ⟨not_lt.mp (hmin x hx.1), hx.2⟩
  have hj : ∀ x : (S \ U i : Set W), ∃ j, x.val ∈ U j := fun x ↦
    mem_iUnion.mp (hcov x.property.1)
  choose j hj using hj
  have := hc.to_subtype
  refine ⟨insert i (range j), (countable_range j).insert i, fun x hx ↦ ?_⟩
  by_cases h : x ∈ U i
  · exact mem_biUnion (mem_insert _ _) h
  · exact mem_biUnion (mem_insert_of_mem _ (mem_range_self ⟨x, hx, h⟩)) (hj ⟨x, hx, h⟩)

end Final

open FrontierMined in
/-- A hereditarily Lindelöf well-filtered space can have density greater than the continuum. -/
theorem op11431 : RankedTriple0710 := by
  obtain ⟨W, _, _, hcard, hseg⟩ : ∃ (W : Type) (_ : LinearOrder W) (_ : WellFoundedLT W),
      #W = Order.succ 𝔠 ∧ ∀ w : W, #(Iio w) < Order.succ 𝔠 := by
    obtain ⟨o, w, hord⟩ := Cardinal.exists_ord_eq_type_lt (Order.succ 𝔠 : Cardinal.{0}).out
    refine ⟨_, o, w, Cardinal.mk_out _, fun x ↦ ?_⟩
    simpa using Cardinal.mk_Iio_lt x hord
  let _ : TopologicalSpace W := finalTopology W
  refine ⟨W, inferInstance, fun hd ↦ ?_, hereditarilyLindelof, wellFiltered⟩
  obtain ⟨D, hD, hDc⟩ : ∃ D : Set W, Dense D ∧ #D ≤ 𝔠 := by
    have hne : {κ : Cardinal | ∃ D : Set W, Dense D ∧ #D = κ}.Nonempty :=
      ⟨_, univ, dense_univ, rfl⟩
    obtain ⟨D, hD, h⟩ := csInf_mem hne
    exact ⟨D, hD, h ▸ (le_max_right _ _).trans hd⟩
  obtain ⟨w, hw⟩ : ∃ w : W, ∀ d ∈ D, d < w := by
    by_contra! h
    have hs : ∀ d : W, #(Iic d) ≤ 𝔠 := by
      intro d
      have h₁ : #(Iio d) ≤ 𝔠 := Order.lt_succ_iff.mp (hseg d)
      have h₂ : Iic d ⊆ insert d (Iio d) := fun x hx ↦ le_iff_eq_or_lt.mp hx
      refine (Cardinal.mk_le_mk_of_subset h₂).trans (Cardinal.mk_insert_le.trans ?_)
      exact (add_le_add h₁ (Cardinal.one_le_aleph0.trans Cardinal.aleph0_le_continuum)).trans
        (Cardinal.add_eq_self Cardinal.aleph0_le_continuum).le
    have hc : #(⋃ d ∈ D, Iic d) ≤ 𝔠 := by
      refine (Cardinal.mk_biUnion_le _ _).trans ?_
      exact (mul_le_mul' hDc (ciSup_le' fun d : D ↦ hs d.val)).trans
        (Cardinal.mul_eq_self Cardinal.aleph0_le_continuum).le
    have hu : (univ : Set W) ⊆ ⋃ d ∈ D, Iic d := fun w _ ↦ by
      obtain ⟨d, hd, hdw⟩ := h w
      exact mem_biUnion hd hdw
    have := (Cardinal.mk_univ (α := W) ▸ Cardinal.mk_le_mk_of_subset hu).trans hc
    rw [hcard] at this
    exact (Order.lt_succ 𝔠).not_ge this
  obtain ⟨d, hd, hdD⟩ := hD.inter_open_nonempty (Ici w)
    (isOpen_final.mpr fun x hx ↦ countable_empty.mono fun y hy ↦ hy.2 (le_trans hx hy.1))
    ⟨w, self_mem_Ici⟩
  exact (hw d hdD).not_ge hd

end TopologyByExample.OpenProblems.Resolved.OrderSpaces
