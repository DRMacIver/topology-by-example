/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Spaces.OmegaOnePlusOne
public import TopologyByExample.Spaces.SparseTwin033
public import TopologyByExample.Theorems.OrdinalSums

/-!
# Dense subspaces of closed ordinals

The isolated points of an infinite initial ordinal form a dense discrete set
of its full size. For the first uncountable ordinal, adjoining the point at
infinity to this set gives the Fortissimo topology. A countable set of
isolated points is bounded, and every bounded set is countable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample.Subspaces

private theorem isolated_points (A X : Type) [TopologicalSpace X] [LinearOrder X]
    [WellFoundedLT X] [OrderTopology X] [NoMaxOrder X] (h : #A = #X) :
    ∃ f : A → X, Function.Injective f ∧ (∀ x, IsOpen {f x}) ∧ DenseRange f := by
  let D : Set X := {x | IsOpen {x}}
  have hd : Dense D := by
    intro x
    refine mem_closure_iff.mpr fun U hu hx ↦ ?_
    obtain ⟨m, hm, hmin⟩ := wellFounded_lt.has_min U ⟨x, hx⟩
    have he : U ∩ Iic m = {m} := by
      exact Subset.antisymm (fun y hy ↦ le_antisymm hy.2 (le_of_not_gt (hmin y hy.1)))
        (singleton_subset_iff.mpr ⟨hm, le_rfl⟩)
    refine ⟨m, hm, show IsOpen {m} from ?_⟩
    rw [← he]
    exact hu.inter (WellOrderTopology.open_initial m)
  let : SuccOrder X := SuccOrder.ofLinearWellFoundedLT X
  have hs (x : X) : Order.succ x ∈ D := by
    change IsOpen {Order.succ x}
    rw [← (Order.covBy_succ x).Ioc_eq]
    exact SuccOrder.isOpen_Ioc
  have hc : #A = #D := by
    rw [h]
    let g (x : X) : D := ⟨Order.succ x, hs x⟩
    have hi : Function.Injective g := fun _ _ e ↦ Order.succ_injective (congrArg Subtype.val e)
    exact le_antisymm (mk_le_of_injective hi) (mk_subtype_le _)
  obtain ⟨e⟩ := Cardinal.eq.mp hc
  refine ⟨fun x ↦ (e x).val, Subtype.val_injective.comp e.injective,
    fun x ↦ (e x).property, hd.mono ?_⟩
  intro x hx
  exact ⟨e.symm ⟨x, hx⟩, congrArg Subtype.val (e.apply_symm_apply _)⟩

/-- The discrete reals embed as an open dense proper subset of the closed
initial ordinal of the continuum. -/
theorem discrete_reals_closed_ordinal :
    ∃ f : WithDiscreteTopology ℝ → OnePoint (InitialOrdinal 𝔠),
      IsOpenEmbedding f ∧ Dense (range f) ∧ range f ≠ Set.univ := by
  have : NoMaxOrder (InitialOrdinal 𝔠) := by
    refine ⟨fun x ↦ ?_⟩
    by_contra! h
    have ht := InitialOrdinal.mk_Iic_lt aleph0_le_continuum x
    rw [show Iic x = Set.univ from eq_univ_of_forall h, mk_univ, InitialOrdinal.cardinality] at ht
    exact lt_irrefl _ ht
  have : NoncompactSpace (InitialOrdinal 𝔠) := by
    have : Nonempty (InitialOrdinal 𝔠) :=
      mk_ne_zero_iff.mp (InitialOrdinal.cardinality.trans_ne continuum_pos.ne')
    refine ⟨fun h ↦ ?_⟩
    obtain ⟨b, hb⟩ := h.bddAbove
    obtain ⟨x, hx⟩ := exists_gt b
    exact hx.not_ge (hb (mem_univ x))
  obtain ⟨f, hi, ho, hd⟩ := isolated_points (WithDiscreteTopology ℝ) (InitialOrdinal 𝔠)
    (((mk_congr (WithTopology.equiv ℝ ⊥)).trans mk_real).trans InitialOrdinal.cardinality.symm)
  have he : IsOpenEmbedding f := by
    refine IsOpenEmbedding.of_continuous_injective_isOpenMap continuous_of_discreteTopology hi ?_
    intro U _
    apply isOpen_iff_forall_mem_open.mpr
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨_, singleton_subset_iff.mpr (mem_image_of_mem _ hx), ho x, rfl⟩
  refine ⟨_, OnePoint.isOpenEmbedding_coe.comp he,
    OnePoint.denseRange_coe.comp hd OnePoint.continuous_coe, ?_⟩
  exact (ne_univ_iff_exists_notMem _).mpr ⟨OnePoint.infty,
    fun ⟨x, hx⟩ ↦ OnePoint.coe_ne_infty _ hx⟩

section Fortissimo

variable {A : Type} (f : A → OmegaOne)

private def extend : Fortissimo A → OnePoint OmegaOne :=
  Fortissimo.rec OnePoint.infty (fun x ↦ (f x : OnePoint OmegaOne))

private theorem extend_injective (hi : Function.Injective f) : Function.Injective (extend f) := by
  intro x y he
  cases x <;> cases y
  · rfl
  · exact (OnePoint.infty_ne_coe _ he).elim
  · exact (OnePoint.coe_ne_infty _ he).elim
  exact Fortissimo.some_inj.mpr (hi (OnePoint.coe_injective he))

private theorem extend_embedding (hi : Function.Injective f) (ho : ∀ x, IsOpen {f x}) :
    IsEmbedding (extend f) := by
  refine IsEmbedding.mk' _ (extend_injective f hi) ?_
  intro z
  cases z with
  | coe x =>
    have h : IsOpen {extend f (Fortissimo.some x)} := by
      change IsOpen {(f x : OnePoint OmegaOne)}
      rw [← image_singleton]
      exact OnePoint.isOpen_image_coe.mpr (ho x)
    rw [Fortissimo.nhds_some, (isOpen_singleton_iff_nhds_eq_pure _).mp h, comap_pure,
      ← image_singleton, preimage_image_eq _ (extend_injective f hi), principal_singleton]
  | point =>
    change comap (extend f) (𝓝 OnePoint.infty) = _
    ext s
    rw [Fortissimo.mem_nhds_point_iff, mem_comap]
    constructor
    · rintro ⟨V, hv, hs⟩
      obtain ⟨K, ⟨-, hk⟩, htail⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp hv
      obtain ⟨b, hb⟩ := hk.bddAbove
      refine ⟨hs (show OnePoint.infty ∈ V from mem_of_mem_nhds hv),
        ((OmegaOne.countable_Iic b).preimage hi).mono fun x hx ↦ hb ?_⟩
      exact by_contra fun he ↦ hx (hs (htail (Or.inl (mem_image_of_mem _ he))))
    · rintro ⟨hp, hc⟩
      obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.image f)
      have h := OnePoint.isOpen_compl_image_coe.mpr ⟨isClosed_Iic, OmegaOne.isCompact_Iic b⟩
      refine ⟨_, h.mem_nhds OnePoint.infty_notMem_image_coe, ?_⟩
      intro z hz
      cases z with
      | point => exact hp
      | coe x =>
        by_contra hn
        exact hz (mem_image_of_mem _ (show f x ∈ Iic b from hb (mem_image_of_mem _ hn)))

private theorem extend_not_open (ho : ∀ x, IsOpen {f x}) : ¬IsOpen (range (extend f)) := by
  intro h
  have htop : OnePoint.infty ∈ range (extend f) := ⟨Fortissimo.point, rfl⟩
  obtain ⟨b, hb⟩ := ((OnePoint.isOpen_iff_of_mem htop).mp h).2.bddAbove
  obtain ⟨m, hm⟩ := exists_gt b
  have hiso (y : OmegaOne) (hy : y ∈ Ici m) : IsOpen {y} := by
    have hmem : (y : OnePoint OmegaOne) ∈ range (extend f) :=
      by_contra fun hn ↦ (hm.trans_le hy).not_ge (hb hn)
    obtain ⟨z, hz⟩ := hmem
    cases z with
    | point => exact (OnePoint.infty_ne_coe _ hz).elim
    | coe x => exact (show f x = y from OnePoint.coe_injective hz) ▸ ho x
  obtain ⟨z, hz⟩ := OmegaOne.bddAbove_of_isClosed isClosed_Ici hiso
  obtain ⟨u, hu⟩ := exists_gt (max m z)
  exact (le_max_right _ _ |>.trans_lt hu).not_ge (hz ((le_max_left _ _).trans hu.le))

end Fortissimo

/-- Keeping the isolated countable ordinals and the endpoint gives a dense
Fortissimo space of cardinality ℵ₁. Its image is neither open nor closed. -/
theorem fortissimo_aleph_one_omega_one_plus_one :
    ∃ f : Fortissimo FortissimoCardinalities.AlephOne → OnePoint OmegaOne,
      IsEmbedding f ∧ Dense (range f) ∧ ¬IsOpen (range f) ∧ ¬IsClosed (range f) := by
  obtain ⟨f, hi, ho, hd⟩ := isolated_points FortissimoCardinalities.AlephOne OmegaOne rfl
  have h : Dense (range (extend f)) := DenseRange.of_comp (g := Fortissimo.some)
    (OnePoint.denseRange_coe.comp hd OnePoint.continuous_coe)
  have hn := extend_not_open f ho
  refine ⟨extend f, extend_embedding f hi ho, h, hn, fun hc ↦ hn ?_⟩
  rw [← hc.closure_eq, h.closure_eq]
  exact isOpen_univ

end TopologyByExample.Subspaces
