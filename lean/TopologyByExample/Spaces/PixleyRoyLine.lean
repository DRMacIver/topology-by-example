/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesAdvanced
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.NormalCountablyMetacompact
import TopologyByExample.Theorems.SparseTwin059

/-!
# The Pixley–Roy space of the real line

The points are the nonempty finite sets of real numbers. A basic neighbourhood of `F` consists of
the finite sets `G` with `F ⊆ G ⊆ V`, where `V` is an open set of reals containing `F`. The space
is first countable, zero-dimensional and metacompact, it satisfies the countable chain condition,
and it is meagre in itself. It is neither separable nor Lindelöf nor countably paracompact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace TopologyByExample.Cardinals

namespace TopologyByExample.PixleyRoyLine

/-- The nonempty finite sets of reals with the Pixley–Roy topology. -/
abbrev Space := {F : PixleyRoy ℝ // F.toFinset.Nonempty}

/-- The underlying finite set of a point. -/
def points (F : Space) : Finset ℝ := F.val.toFinset

/-- The point given by a nonempty finite set. -/
def mk (F : Finset ℝ) (h : F.Nonempty) : Space := ⟨⟨F⟩, h⟩

theorem points_injective : Function.Injective points := by
  rintro ⟨⟨F⟩, _⟩ ⟨⟨G⟩, _⟩ h
  cases h
  rfl

/-- The finite sets between `F` and `V`. -/
def basic (F : Finset ℝ) (V : Set ℝ) : Set Space :=
  {G | F ⊆ points G ∧ (points G : Set ℝ) ⊆ V}

theorem isOpen_basic (F : Finset ℝ) {V : Set ℝ} (hV : IsOpen V) : IsOpen (basic F V) :=
  (PixleyRoy.isOpen_interval F hV).preimage continuous_subtypeVal

theorem mem_basic_self {F : Space} {V : Set ℝ} (h : (points F : Set ℝ) ⊆ V) :
    F ∈ basic (points F) V := ⟨subset_rfl, h⟩

theorem mem_nhds_iff {F : Space} {s : Set Space} : s ∈ 𝓝 F ↔
    ∃ V : Set ℝ, IsOpen V ∧ (points F : Set ℝ) ⊆ V ∧ basic (points F) V ⊆ s := by
  constructor
  · intro hs
    obtain ⟨t, hts, ht, hF⟩ := _root_.mem_nhds_iff.1 hs
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 ht
    obtain ⟨V, hV, hFV, hVO⟩ := PixleyRoy.isOpen_iff.1 hO _ hF
    exact ⟨V, hV, hFV, fun G hG ↦ hts (hVO hG)⟩
  · rintro ⟨V, hV, hFV, h⟩
    exact mem_of_superset ((isOpen_basic _ hV).mem_nhds (mem_basic_self hFV)) h

theorem isClosed_basic (F : Finset ℝ) (V : Set ℝ) : IsClosed (basic F V) := by
  refine isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun G hG ↦ mem_nhds_iff.2 ?_)
  by_cases hF : F ⊆ points G
  · refine ⟨univ, isOpen_univ, subset_univ _, fun H hH h ↦ hG ⟨hF, fun x hx ↦ ?_⟩⟩
    exact h.2 (hH.1 hx)
  · obtain ⟨x, hxF, hxG⟩ := Finset.not_subset.1 hF
    exact ⟨{x}ᶜ, isOpen_compl_singleton, fun y hy hyx ↦ hxG (hyx ▸ hy),
      fun H hH h ↦ hH.2 (h.1 hxF) rfl⟩

instance : Nonempty Space := ⟨mk {0} (Finset.singleton_nonempty 0)⟩

instance : ZeroDimensionalSpace Space := by
  refine .of_isTopologicalBasis (u := {s | IsClopen s}) (fun _ h ↦ h)
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen)
      fun F s hF hs ↦ ?_)
  obtain ⟨V, hV, hFV, h⟩ := mem_nhds_iff.1 (hs.mem_nhds hF)
  exact ⟨_, ⟨isClosed_basic _ V, isOpen_basic _ hV⟩, mem_basic_self hFV, h⟩

/-- The basic sets given by the metric thickenings of a finite set form a neighbourhood base. -/
theorem exists_thickening {F : Space} {s : Set Space} (hs : s ∈ 𝓝 F) :
    ∃ n : ℕ, basic (points F) (Metric.thickening (1 / (n + 1 : ℝ)) (points F)) ⊆ s := by
  obtain ⟨V, hV, hFV, hVs⟩ := mem_nhds_iff.1 hs
  obtain ⟨δ, hδ, hδV⟩ :=
    (points F).finite_toSet.isCompact.exists_thickening_subset_open hV hFV
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hδ
  exact ⟨n, fun G hG ↦ hVs ⟨hG.1, hG.2.trans ((Metric.thickening_mono hn.le _).trans hδV)⟩⟩

theorem thickening_mem_nhds (F : Space) {δ : ℝ} (hδ : 0 < δ) :
    basic (points F) (Metric.thickening δ (points F)) ∈ 𝓝 F :=
  (isOpen_basic _ Metric.isOpen_thickening).mem_nhds
    (mem_basic_self (Metric.self_subset_thickening hδ _))

instance : FirstCountableTopology Space := ⟨fun F ↦
  (HasCountableBasis.mk (p := fun _ : ℕ ↦ True)
    ⟨fun _ ↦ ⟨fun hs ↦ (exists_thickening hs).imp fun _ h ↦ ⟨trivial, h⟩,
      fun ⟨_, _, h⟩ ↦ mem_of_superset (thickening_mem_nhds F Nat.one_div_pos_of_nat) h⟩⟩
    (to_countable _)).isCountablyGenerated⟩

/-- Every point lies in only finitely many members of the refinement, since a finite set has only
finitely many subsets. -/
instance : MetacompactSpace Space := by
  refine ⟨fun U hUo hU ↦ ?_⟩
  have h : ∀ F : Space, ∃ V : Set ℝ, IsOpen V ∧ (points F : Set ℝ) ⊆ V ∧
      ∃ u ∈ U, basic (points F) V ⊆ u := fun F ↦ by
    obtain ⟨u, hu, hF⟩ := mem_sUnion.1 (hU ▸ mem_univ F)
    obtain ⟨V, hV, hFV, h⟩ := mem_nhds_iff.1 ((hUo u hu).mem_nhds hF)
    exact ⟨V, hV, hFV, u, hu, h⟩
  choose V hV hFV hVu using h
  refine ⟨range fun F ↦ basic (points F) (V F), ?_, eq_univ_of_forall fun F ↦ ?_, fun G ↦ ?_, ?_⟩
  · rintro _ ⟨F, rfl⟩
    exact isOpen_basic _ (hV F)
  · exact ⟨_, ⟨F, rfl⟩, mem_basic_self (hFV F)⟩
  · have hf : {F : Space | points F ⊆ points G}.Finite :=
      ((points G).powerset.finite_toSet.preimage points_injective.injOn).subset fun F hF ↦
        Finset.mem_coe.2 (Finset.mem_powerset.2 hF)
    refine Finite.of_finite_image (f := Subtype.val)
      ((hf.image fun F ↦ basic (points F) (V F)).subset ?_) Subtype.val_injective.injOn
    rintro _ ⟨⟨_, F, rfl⟩, hG, rfl⟩
    exact ⟨F, hG.1, rfl⟩
  · rintro _ ⟨F, rfl⟩
    exact hVu F

theorem not_separableSpace : ¬SeparableSpace Space := by
  intro _
  obtain ⟨D, hD, hd⟩ := exists_countable_dense Space
  have hc : (⋃ F ∈ D, (points F : Set ℝ)).Countable :=
    hD.biUnion fun F _ ↦ (points F).countable_toSet
  obtain ⟨x, -, hx⟩ := not_subset.1 fun h ↦ Cardinal.not_countable_real (hc.mono h)
  obtain ⟨F, hF, hFD⟩ := hd.inter_open_nonempty (basic {x} univ) (isOpen_basic _ isOpen_univ)
    ⟨mk {x} (Finset.singleton_nonempty x), subset_rfl, subset_univ _⟩
  exact hx (mem_biUnion hFD (hF.1 (Finset.mem_singleton_self x)))

theorem not_lindelofSpace : ¬LindelofSpace Space := by
  intro _
  obtain ⟨t, ht, hU⟩ := isLindelof_univ.elim_countable_subcover (fun x : ℝ ↦ basic {x} univ)
    (fun _ ↦ isOpen_basic _ isOpen_univ) fun F _ ↦
      have ⟨x, hx⟩ := F.property
      mem_iUnion.2 ⟨x, Finset.singleton_subset_iff.2 hx, subset_univ _⟩
  obtain ⟨y, -, hy⟩ := not_subset.1 fun h ↦ Cardinal.not_countable_real (ht.mono h)
  obtain ⟨x, hx, hxy⟩ :=
    mem_iUnion₂.1 (hU (mem_univ (mk {y} (Finset.singleton_nonempty y))))
  have : x = y := Finset.mem_singleton.1 (hxy.1 (Finset.mem_singleton_self x))
  exact hy (this ▸ hx)

/-- The countable chain condition, by counting finite unions of members of a countable base. -/
theorem countable_of_pairwiseDisjoint (S : Set (Set Space))
    (hS : ∀ s ∈ S, IsOpen s ∧ s.Nonempty) (hd : S.PairwiseDisjoint id) : S.Countable := by
  classical
  obtain ⟨b, hb, -, hbb⟩ := exists_countable_basis ℝ
  have h : ∀ s : S, ∃ (F : Finset ℝ) (T : Finset b), F.Nonempty ∧
      (F : Set ℝ) ⊆ ⋃ t ∈ T, t.val ∧ basic F (⋃ t ∈ T, t.val) ⊆ s.val := fun s ↦ by
    obtain ⟨F, hF⟩ := (hS s s.property).2
    obtain ⟨V, hV, hFV, hVs⟩ := mem_nhds_iff.1 ((hS s s.property).1.mem_nhds hF)
    have hx : ∀ x : points F, ∃ t : b, x.val ∈ t.val ∧ t.val ⊆ V := fun x ↦ by
      obtain ⟨t, ht, hxt, htV⟩ := hbb.exists_subset_of_mem_open (hFV x.property) hV
      exact ⟨⟨t, ht⟩, hxt, htV⟩
    choose t hxt htV using hx
    refine ⟨points F, Finset.univ.image t, F.property, fun x hx ↦ ?_, fun G hG ↦
      hVs ⟨hG.1, hG.2.trans (iUnion₂_subset fun u hu ↦ ?_)⟩⟩
    · exact mem_iUnion₂.2 ⟨t ⟨x, hx⟩, Finset.mem_image_of_mem t (Finset.mem_univ _), hxt ⟨x, hx⟩⟩
    · obtain ⟨x, -, rfl⟩ := Finset.mem_image.1 hu
      exact htV x
  choose F T hF hFT hs using h
  have : Countable b := hb.to_subtype
  have hinj : Function.Injective T := fun s u hsu ↦ by
    by_contra hne
    have hU : ((F s ∪ F u : Finset ℝ) : Set ℝ) ⊆ ⋃ t ∈ T s, t.val := by
      rw [Finset.coe_union]
      exact union_subset (hFT s) (hsu ▸ hFT u)
    exact disjoint_left.1 (hd s.property u.property fun h ↦ hne (Subtype.ext h))
      (hs s (show mk (F s ∪ F u) ((hF s).mono Finset.subset_union_left) ∈ _ from
        ⟨Finset.subset_union_left, hU⟩))
      (hs u ⟨Finset.subset_union_right, hsu ▸ hU⟩)
  exact countable_coe_iff.1 hinj.countable

theorem isMeagre_univ : IsMeagre (univ : Set Space) := by
  have hn : ∀ n : ℕ, IsNowhereDense {F : Space | (points F).card ≤ n} := fun n ↦ by
    have hc : IsClosed {F : Space | (points F).card ≤ n} :=
      isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2 fun F hF ↦ mem_nhds_iff.2
        ⟨univ, isOpen_univ, subset_univ _, fun G hG h ↦
          hF ((Finset.card_le_card hG.1).trans h)⟩)
    refine hc.isNowhereDense_iff.2 (eq_empty_of_forall_notMem fun F hF ↦ ?_)
    obtain ⟨V, hV, hFV, h⟩ := mem_nhds_iff.1 (mem_interior_iff_mem_nhds.1 hF)
    obtain ⟨x, hx⟩ := F.property
    have hinf : V.Infinite := infinite_of_mem_nhds x (hV.mem_nhds (hFV hx))
    obtain ⟨G, hGV, hG⟩ := hinf.exists_subset_card_eq (n + 1)
    have hmem : mk (points F ∪ G) (F.property.mono Finset.subset_union_left) ∈
        basic (points F) V := by
      refine ⟨Finset.subset_union_left, ?_⟩
      change ((points F ∪ G : Finset ℝ) : Set ℝ) ⊆ V
      rw [Finset.coe_union]
      exact union_subset hFV hGV
    have hle : (points F ∪ G).card ≤ n := h hmem
    have := Finset.card_le_card (Finset.subset_union_right (s₁ := points F) (s₂ := G))
    lia
  exact (isMeagre_iUnion fun n ↦ (hn n).isMeagre).mono fun F _ ↦
    mem_iUnion.2 ⟨(points F).card, le_refl (points F).card⟩

theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := by
  intro _
  obtain ⟨e⟩ : Nonempty (ℕ ≃ ℚ) := (nonempty_equiv_of_countable)
  let q : ℕ → ℝ := fun n ↦ ((e n : ℚ) : ℝ)
  have hqi : Function.Injective q :=
    Rat.cast_injective.comp e.injective
  have hqd : DenseRange q :=
    Rat.denseRange_cast.comp e.surjective.denseRange Rat.continuous_coe_real
  have hq : ∀ n, Dense (q '' Ici n) := fun n ↦ by
    refine (hqd.sdiff_finite ((finite_Iio n).image q)).mono ?_
    rintro _ ⟨⟨k, rfl⟩, hk⟩
    exact ⟨k, mem_Ici.2 (not_lt.1 fun h ↦ hk ⟨k, h, rfl⟩), rfl⟩
  let E : ℕ → Set Space := fun n ↦ {F | ∃ k ≥ n, points F = {q k}}
  have hEc : ∀ n, IsClosed (E n) := fun n ↦ isOpen_compl_iff.1 (isOpen_iff_mem_nhds.2
    fun F hF ↦ mem_nhds_iff.2 ⟨univ, isOpen_univ, subset_univ _,
      fun G hG ⟨k, hk, hGk⟩ ↦ hF ⟨k, hk, by
      have h := hG.1
      rw [hGk, Finset.subset_singleton_iff] at h
      exact h.resolve_left F.property.ne_empty⟩⟩)
  have hEa : Antitone E := fun m n h F ⟨k, hk, hF⟩ ↦ ⟨k, h.trans hk, hF⟩
  have hE : ⋂ n, E n = ∅ := eq_empty_of_forall_notMem fun F hF ↦ by
    obtain ⟨k, -, hk⟩ := mem_iInter.1 hF 0
    obtain ⟨l, hl, hl'⟩ := mem_iInter.1 hF (k + 1)
    have := hqi (Finset.singleton_injective (hk.symm.trans hl'))
    lia
  obtain ⟨G, hGo, hEG, -, hG⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hEc hEa hE
  have hδ : ∀ n k : ℕ, ∃ δ : ℝ, 0 < δ ∧ δ ≤ 1 / (k + 1 : ℝ) ∧
      (n ≤ k → basic {q k} (Metric.ball (q k) δ) ⊆ G n) := fun n k ↦ by
    by_cases hnk : n ≤ k
    · obtain ⟨V, hV, hqV, h⟩ := mem_nhds_iff.1 ((hGo n).mem_nhds
        (hEG n ⟨k, hnk, rfl⟩ : mk {q k} (Finset.singleton_nonempty _) ∈ G n))
      obtain ⟨δ, hδ, hδV⟩ := Metric.isOpen_iff.1 hV (q k) (hqV (Finset.mem_singleton_self _))
      exact ⟨min δ (1 / (k + 1 : ℝ)), lt_min hδ Nat.one_div_pos_of_nat, min_le_right _ _,
        fun _ F hF ↦ h ⟨hF.1, hF.2.trans ((Metric.ball_subset_ball (min_le_left _ _)).trans hδV)⟩⟩
    · exact ⟨_, Nat.one_div_pos_of_nat, le_rfl, fun h ↦ (hnk h).elim⟩
  choose δ hδ0 hδk hδG using hδ
  let W : ℕ × ℕ → Set ℝ := fun p ↦ ⋃ k ≥ max p.1 p.2, Metric.ball (q k) (δ p.1 k)
  obtain ⟨x, hx⟩ := (dense_iInter_of_isOpen (f := W)
    (fun p ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦ Metric.isOpen_ball) fun p ↦
      (hq (max p.1 p.2)).mono (by
        rintro _ ⟨k, hk, rfl⟩
        exact mem_iUnion₂.2 ⟨k, hk, Metric.mem_ball_self (hδ0 _ _)⟩)).nonempty
  have hmem : mk {x} (Finset.singleton_nonempty x) ∈ ⋂ n, closure (G n) := by
    refine mem_iInter.2 fun n ↦ mem_closure_iff_nhds.2 fun s hs ↦ ?_
    obtain ⟨m, hm⟩ := exists_thickening hs
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.1 (mem_iInter.1 hx (n, m))
    have hxk' : dist x (q k) < δ n k := hxk
    have hkm : dist x (q k) < 1 / (m + 1 : ℝ) := hxk'.trans_le ((hδk n k).trans
      (Nat.one_div_le_one_div (le_of_max_le_right hk)))
    refine ⟨mk {x, q k} (Finset.insert_nonempty _ _), hm ⟨?_, ?_⟩,
      hδG n k (le_of_max_le_left hk) ⟨?_, ?_⟩⟩
    · exact Finset.singleton_subset_iff.2 (Finset.mem_insert_self _ _)
    · intro y hy
      refine Metric.mem_thickening_iff.2 ⟨x, Finset.mem_singleton_self x, ?_⟩
      rcases Finset.mem_insert.1 (Finset.mem_coe.1 hy) with rfl | hy
      · simpa using Nat.one_div_pos_of_nat (α := ℝ) (n := m)
      · rw [Finset.mem_singleton.1 hy, dist_comm]
        exact hkm
    · exact Finset.singleton_subset_iff.2 (Finset.mem_insert_of_mem (Finset.mem_singleton_self _))
    · intro y hy
      rcases Finset.mem_insert.1 (Finset.mem_coe.1 hy) with rfl | hy
      · exact hxk
      · rw [Finset.mem_singleton.1 hy]
        exact Metric.mem_ball_self (hδ0 _ _)
  rw [hG] at hmem
  exact hmem

theorem not_normalSpace : ¬NormalSpace Space := fun _ ↦
  not_countablyParacompactSpace countablyParacompactSpace_of_normal_countablyMetacompact

theorem mk_space : Cardinal.mk Space = Cardinal.continuum := by
  refine le_antisymm ((Cardinal.mk_le_of_injective points_injective).trans_eq ?_) ?_
  · rw [Cardinal.mk_finset_of_infinite, Cardinal.mk_real]
  · rw [← Cardinal.mk_real]
    refine Cardinal.mk_le_of_injective (f := fun x : ℝ ↦ mk {x} (Finset.singleton_nonempty x))
      fun x y h ↦ Finset.singleton_injective (congrArg points h)

end TopologyByExample.PixleyRoyLine
