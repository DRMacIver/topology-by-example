/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.LocallyCountableSpace
import Mathlib.Tactic

/-!
# Regular spaces with a σ-locally countable base

The space of `LocallyCountableSpace` is zero-dimensional and `T₁` and has a `σ`-locally
countable base. Choose a basic neighbourhood of each lower point. Then there are infinitely many
lower points with different first terms such that the chosen neighbourhoods have a common upper
point. This has the following consequences.

* The closed set of lower points is not a `G_δ`-set.
* The cover by the set of upper points and the basic neighbourhoods of index `1` has no point-finite
  open refinement and no `σ`-disjoint open refinement. So the space is not metacompact and has no
  `σ`-disjoint base.
* The space is not a `p`-space in the sense of Arhangel'skii.

The space has the cardinality of the continuum, so under the continuum hypothesis it has the
cardinality `ℵ₁`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Function Topology TopologicalSpace Filter Cardinal

namespace TopologyByExample.OpenProblems.Resolved.LocallyCountableBase

theorem isLocallyCountable_base (n : ℕ) : IsLocallyCountable fun W : base n ↦ W.val := fun x ↦ by
  obtain ⟨V, hV, hxV, hc⟩ := base_locallyCountable n x
  refine ⟨V, hV, hxV, (hc.preimage (f := Subtype.val) Subtype.val_injective).mono ?_⟩
  exact fun W hW ↦ ⟨W.property, hW⟩

/-- The closed set of lower points. -/
def lower : Set Space := range Sum.inr

theorem isClosed_lower : IsClosed lower := by
  refine isOpen_compl_iff.1 (isOpen_iff.2 ⟨fun p _ ↦ ⟨0, ?_⟩, fun y hy ↦ (hy ⟨y, rfl⟩).elim⟩)
  rintro _ hx ⟨y, rfl⟩
  exact hx

theorem exists_tube_subset {W : Set Space} (hW : IsOpen W) (y : Lower)
    (hy : (Sum.inr y : Space) ∈ W) : ∃ m, 0 < m ∧ tube y.val m ⊆ W := by
  obtain ⟨m, hm⟩ := (isOpen_iff.1 hW).2 y hy
  exact ⟨m + 1, m.succ_pos, (tube_anti _ (Nat.le_succ m)).trans hm⟩

/-- The set of lower points is not a `G_δ`-set. -/
theorem not_isGδ_lower : ¬ IsGδ lower := by
  intro h
  obtain ⟨O, hO, h⟩ := isGδ_iff_eq_iInter_nat.1 h
  have hmem : ∀ (y : Lower) j, (Sum.inr y : Space) ∈ O j := fun y j ↦
    mem_iInter.1 (h.subset ⟨y, rfl⟩) j
  choose m hm hmO using fun j y ↦ exists_tube_subset (hO j) y (hmem y j)
  obtain ⟨y, p, hp, -⟩ := exists_common_of_choice m hm fun _ ↦ 0
  obtain ⟨z, hz⟩ := h.symm.subset (mem_iInter.2 fun j ↦ hmO j _ (inl_mem_tube.2 (hp j)))
  exact Sum.inr_ne_inl hz

theorem not_metacompactSpace : ¬ MetacompactSpace Space := by
  intro h
  obtain ⟨𝒱, h𝒱, hc, hf, hr⟩ := h.pointFinite_refinement
    (insert lowerᶜ (range fun y : Lower ↦ tube y.val 1)) (by
      rintro _ (rfl | ⟨y, rfl⟩)
      exacts [isClosed_lower.isOpen_compl, isOpen_tube _ _]) (eq_univ_of_forall fun x ↦ by
      rcases x with p | y
      · refine ⟨_, mem_insert _ _, ?_⟩
        rintro ⟨y, hy⟩
        exact Sum.inr_ne_inl hy
      · exact ⟨_, mem_insert_of_mem _ ⟨y, rfl⟩, mem_tube_self y 1⟩)
  -- a member of the refinement containing a given lower point
  have hH : ∀ y : Lower, ∃ H ∈ 𝒱, (Sum.inr y : Space) ∈ H ∧
      ∀ z : Lower, (Sum.inr z : Space) ∈ H → z.val 0 = y.val 0 := fun y ↦ by
    obtain ⟨H, hH, hy⟩ := hc.symm.subset (mem_univ (Sum.inr y : Space))
    refine ⟨H, hH, hy, fun z hz ↦ ?_⟩
    obtain ⟨_, rfl | ⟨w, rfl⟩, hU⟩ := hr H hH
    · exact (hU hy ⟨y, rfl⟩).elim
    · exact (hU hz 0 one_pos).trans (hU hy 0 one_pos).symm
  choose H hH hyH hHz using hH
  choose m hm hmH using fun y ↦ exists_tube_subset (h𝒱 _ (hH y)) y (hyH y)
  obtain ⟨y, p, hp, hi, -⟩ := exists_common_of_choice (fun _ ↦ m) (fun _ ↦ hm) fun _ ↦ 0
  have := (hf (Sum.inl p)).to_subtype
  refine not_injective_infinite_finite (fun j ↦ (⟨⟨H (y j), hH _⟩, hmH _ (hp j)⟩ :
    {v : 𝒱 | (Sum.inl p : Space) ∈ v.val})) fun i j hij ↦ hi ?_
  have h : H (y i) = H (y j) := congrArg (fun v ↦ v.val.val) hij
  exact hHz _ _ (h ▸ hyH (y i))

theorem not_hasSigmaDisjointBase : ¬ HasSigmaDisjointBase Space := by
  rintro ⟨B, hB, hb⟩
  have hH : ∀ y : Lower, ∃ i, ∃ H ∈ B i, (Sum.inr y : Space) ∈ H ∧ H ⊆ tube y.val 1 := fun y ↦ by
    obtain ⟨H, hH, hy, hHt⟩ :=
      hb.exists_subset_of_mem_open (mem_tube_self y 1) (isOpen_tube y.val 1)
    obtain ⟨i, hi⟩ := mem_iUnion.1 hH
    exact ⟨i, H, hi, hy, hHt⟩
  choose c H hH hyH hHt using hH
  choose m hm hmH using fun y ↦
    exists_tube_subset (hb.isOpen (mem_iUnion.2 ⟨_, hH y⟩)) y (hyH y)
  obtain ⟨y, p, hp, hi, hc⟩ := exists_common_of_colour m hm c
  have h : H (y 0) = H (y 1) := by
    by_contra hne
    exact Set.disjoint_left.1 (hB _ (hH (y 0)) (hc 0 1 ▸ hH (y 1)) hne)
      (hmH (y 0) (inl_mem_tube.2 (hp 0))) (hmH (y 1) (inl_mem_tube.2 (hp 1)))
  exact zero_ne_one (hi (inr_mem_tube.1 (hHt (y 1) (h ▸ hyH (y 0))) 0 one_pos))

/-! ### The space is not a p-space -/

/-- The upper point with another first coordinate. -/
def Upper.move (p : Upper) (β : Obj) (h : ∀ i, β ∈ seen ((p.val.2 0).val i).1) : Upper :=
  ⟨(β, p.val.2), h, p.property.2⟩

theorem not_isArhangelskiiPSpace : ¬ QagtPartQ2.IsArhangelskiiPSpace Space := by
  rintro ⟨-, 𝒰, h𝒰, hst⟩
  let e : Space → StoneCech Space := stoneCechUnit
  have he : IsEmbedding e := isEmbedding_stoneCechUnit
  have hO : ∀ (j : ℕ) (y : Lower), ∃ m, 0 < m ∧ ∃ U ∈ 𝒰 j, closure (e '' tube y.val m) ⊆ U :=
    fun j y ↦ by
      obtain ⟨U, hU, hy⟩ := (h𝒰 j).2 ⟨Sum.inr y, rfl⟩
      obtain ⟨W, hW, hyW, hWU⟩ := normal_exists_closure_subset isClosed_singleton
        ((h𝒰 j).1 U hU) (singleton_subset_iff.2 hy)
      obtain ⟨m, hm, hmW⟩ := exists_tube_subset (hW.preimage he.continuous) y (hyW rfl)
      exact ⟨m, hm, U, hU, (closure_mono (image_subset_iff.2 hmW)).trans hWU⟩
  choose m hm U hU hmU using hO
  -- the constant functions are different codes
  obtain ⟨y, p, hp, hi, hξ⟩ := exists_common_of_choice m hm (code fun t _ ↦ t)
  let x (t : ℕ) : Upper := p.move (fun _ ↦ t) fun i ↦ mem_seen_of_code (hξ i) t
  have hinj : Injective fun t : ℕ ↦ (fun _ ↦ t : Obj) := fun s t h ↦ congrFun h 0
  have hx : ∀ j, ∀ᶠ t in atTop, (Sum.inl (x t) : Space) ∈ tube (y j).val (m j (y j)) := fun j ↦ by
    have hseen : ∀ t : ℕ, (fun _ ↦ t : Obj) ∈ seen ((y j).val 0) := fun t ↦ by
      obtain ⟨i, hi, -⟩ := (hp j).1 0 (hm j _)
      rw [← hi]
      exact mem_seen_of_code (hξ i) t
    have hinj' : Injective fun t : ℕ ↦ idx ((y j).val 0) fun _ ↦ t := fun s t h ↦
      hinj (injOn_idx _ (hseen s) (hseen t) h)
    have h := (Nat.cofinite_eq_atTop ▸ hinj'.tendsto_cofinite).eventually
      (eventually_ge_atTop (m j (y j)))
    filter_upwards [h] with t ht
    exact ⟨(hp j).1, ht⟩
  obtain ⟨z, hz⟩ := exists_clusterPt_of_compactSpace (map (fun t ↦ e (Sum.inl (x t))) atTop)
  have hzc : ∀ j, z ∈ closure (e '' tube (y j).val (m j (y j))) := fun j ↦
    hz.mem_closure_of_mem _ (mem_map.2 ((hx j).mono fun t ht ↦ mem_image_of_mem e ht))
  -- the cluster point is in the space
  obtain ⟨w, rfl⟩ : z ∈ range e := hst (Sum.inl p) (mem_iInter.2 fun j ↦
    ⟨U j (y j), ⟨hU _ _, hmU _ _ (subset_closure (mem_image_of_mem e (hp j)))⟩, hmU _ _ (hzc j)⟩)
  have hw : MapClusterPt w atTop fun t ↦ (Sum.inl (x t) : Space) := by
    refine mapClusterPt_iff_frequently.2 fun s hs ↦ ?_
    obtain ⟨S, hS, hSs⟩ := (he.isInducing.nhds_eq_comap w ▸ hs : s ∈ comap e (𝓝 (e w)))
    exact ((mapClusterPt_iff_frequently.1 hz) S hS).mono fun t ht ↦ hSs ht
  rcases w with q | w
  · have h := hw.frequently ((isOpen_cone q 0).mem_nhds (mem_cone_self q 0))
    obtain ⟨s, -, hs⟩ := frequently_atTop.1 h 0
    obtain ⟨t, hst', ht⟩ := frequently_atTop.1 h (s + 1)
    have : s = t := hinj (hs.1.trans ht.1.symm)
    omega
  · have hwy : ∀ j, w.val 0 = (y j).val 0 := fun j ↦ by
      have h := hw.mem_closure_of_mem _ (mem_map.2 (hx j))
      rw [(isClosed_tube (y j).val (m j (y j))).closure_eq] at h
      exact h 0 (hm j _)
    exact zero_ne_one (hi ((hwy 0).symm.trans (hwy 1)))

/-! ### The questions -/

/-- TBE-OP-4328: a regular `T₁` space with a `σ`-locally countable base need not have a
`σ`-disjoint base. -/
theorem op4328 : ¬ PearlTopologyProceedings1.PearlB18RegularSigmaLocCountableBaseSigmaDisjoint :=
  fun h ↦ not_hasSigmaDisjointBase (h Space inferInstance inferInstance
    ⟨base, isLocallyCountable_base, isTopologicalBasis_base⟩)

/-- TBE-OP-2246: a Tychonoff space with a `σ`-locally countable base need not be a `p`-space. -/
theorem op2246 : ¬ QagtPartQ2.ArhangelskiiTokgozSigmaLocallyCountableBaseIsPSpace :=
  fun h ↦ not_isArhangelskiiPSpace (h Space inferInstance
    ⟨fun n ↦ base n, fun n W ↦ W.val, isLocallyCountable_base, by
      simpa only [Subtype.range_coe] using isTopologicalBasis_base⟩)

/-- TBE-OP-2027: under the continuum hypothesis there is a regular `T₁` space of cardinality `ℵ₁`
with a `σ`-locally countable base and a closed subset which is not a `G_δ`-set. -/
theorem op2027 (hCH : (𝔠 : Cardinal.{0}) = aleph 1) :
    HoustonAndNadlerContinua.FleissnerReedSizeAlephOneSigmaLocallyCountableNotPerfect :=
  ⟨Space, inferInstance, inferInstance, inferInstance, mk_space.trans hCH,
    ⟨base, isLocallyCountable_base, isTopologicalBasis_base⟩, lower, isClosed_lower, not_isGδ_lower⟩

/-- TBE-OP-2026: under the continuum hypothesis there is a regular `T₁` space of cardinality `ℵ₁`
with a `σ`-locally countable base which is not metacompact. -/
theorem op2026 (hCH : (𝔠 : Cardinal.{0}) = aleph 1) :
    HoustonAndNadlerContinua.FleissnerReedSizeAlephOneSigmaLocallyCountableNotMetacompact :=
  ⟨Space, inferInstance, inferInstance, inferInstance, mk_space.trans hCH,
    ⟨base, isLocallyCountable_base, isTopologicalBasis_base⟩, not_metacompactSpace⟩

end TopologyByExample.OpenProblems.Resolved.LocallyCountableBase
