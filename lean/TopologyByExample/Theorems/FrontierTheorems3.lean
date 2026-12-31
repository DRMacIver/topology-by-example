/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.CompactlyGeneratedSpace
public import Mathlib.Topology.Order.OrderClosed
public import TopologyByExample.Theorems.AlphaProperties
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.LocalOrder
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.QuotientFunctionSets
public import TopologyByExample.Theorems.QuotientPointProperties
import Mathlib.Tactic.TypeStar

/-!
# GO-spaces and locally orderable spaces with path-connected neighbourhoods

Proves that locally orderable locally path-connected spaces and GO-spaces with
contractible neighbourhoods are locally metrizable (hence first-countable and
compactly generated). It also proves that Hausdorff spaces with half-line charts
are countable-dimensional and that completely regular F-spaces are `α₁`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-! ### 7. GO-spaces and locally orderable spaces with path-connected neighbourhoods -/

set_option linter.longDeclaration false in
/-- A point in a GO-space with a path-connected neighbourhood has a compact metrizable
(hence second-countable) neighbourhood. -/
private theorem exists_metrizable_nhds_of_go_of_pathConnected_nhds
    {Y : Type*} [τY : TopologicalSpace Y] [T1Space Y] [LinearOrder Y]
    (hconv : ∀ x : Y, ∀ U ∈ 𝓝 x, ∃ V ∈ 𝓝 x, OrdConnected V ∧ V ⊆ U)
    (x : Y) (N : Set Y) (hN : N ∈ 𝓝 x) (hNpc : IsPathConnected N) :
    ∃ M ∈ 𝓝 x, MetrizableSpace M := by
  have hIio_open : ∀ a : Y, IsOpen[τY] (Iio a) := fun a ↦ by
    rw [isOpen_iff_forall_mem_open]
    intro y hy
    have : {a}ᶜ ∈ 𝓝 y := isClosed_singleton.isOpen_compl.mem_nhds (ne_of_lt hy)
    obtain ⟨V, hVnhds, hVconv, hVsub⟩ := hconv y {a}ᶜ this
    refine ⟨interior V, ?_, isOpen_interior, mem_interior_iff_mem_nhds.mpr hVnhds⟩
    intro z hz
    by_contra hge
    exact hVsub (hVconv.out (mem_of_mem_nhds hVnhds) (interior_subset hz)
      ⟨hy.le, le_of_not_gt hge⟩) rfl
  have hIoi_open : ∀ a : Y, IsOpen[τY] (Ioi a) := fun a ↦ by
    rw [isOpen_iff_forall_mem_open]
    intro y hy
    have : {a}ᶜ ∈ 𝓝 y := isClosed_singleton.isOpen_compl.mem_nhds (ne_of_gt hy)
    obtain ⟨V, hVnhds, hVconv, hVsub⟩ := hconv y {a}ᶜ this
    refine ⟨interior V, ?_, isOpen_interior, mem_interior_iff_mem_nhds.mpr hVnhds⟩
    intro z hz
    by_contra hle
    exact hVsub (hVconv.out (interior_subset hz) (mem_of_mem_nhds hVnhds)
      ⟨le_of_not_gt hle, hy.le⟩) rfl
  have hIoo_open : ∀ a b : Y, IsOpen (Ioo a b) := fun a b ↦
    (hIoi_open a).inter (hIio_open b)
  have hIcc_closed : ∀ a b : Y, IsClosed (Icc a b) := fun a b ↦ by
    rw [← isOpen_compl_iff]
    have heq : (Icc a b)ᶜ = Iio a ∪ Ioi b := by
      ext z; simp only [mem_compl_iff, mem_Icc, mem_union, mem_Iio, mem_Ioi, not_and_or, not_le]
    rw [heq]; exact (hIio_open a).union (hIoi_open b)
  obtain ⟨C, hCnhds, _, hCN⟩ := hconv x N hN
  -- Reusable lemma: if a ≤ b in C, [a, b] is compact and second-countable (hence metrizable).
  have hIcc_met : ∀ a b : Y, a ∈ C → b ∈ C → a ≤ b → MetrizableSpace (Icc a b) := by
    intro a b ha hb _
    obtain ⟨γ, _⟩ := hNpc.joinedIn a (hCN ha) b (hCN hb)
    have hsub_range : Icc a b ⊆ range γ := by
      intro z hz
      by_contra hzr
      have hza : a < z := lt_of_le_of_ne hz.1 fun h ↦ hzr ⟨0, by simp [h]⟩
      have hzb : z < b := lt_of_le_of_ne hz.2 fun h ↦ hzr ⟨1, by simp [h]⟩
      obtain ⟨u, _, h1, h2⟩ := isPreconnected_univ (γ ⁻¹' Iio z) (γ ⁻¹' Ioi z)
        ((hIio_open z).preimage γ.continuous) ((hIoi_open z).preimage γ.continuous)
        (fun u _ ↦ (lt_trichotomy (γ u) z).elim Or.inl fun h ↦
          h.elim (fun he ↦ (hzr ⟨u, he⟩).elim) Or.inr)
        ⟨0, trivial, by change γ 0 < z; simpa using hza⟩
        ⟨1, trivial, by change z < γ 1; simpa using hzb⟩
      exact lt_asymm h1 h2
    have hcomp : IsCompact (Icc a b) :=
      (isCompact_range γ.continuous).of_isClosed_subset (hIcc_closed a b) hsub_range
    have : CompactSpace (Icc a b) := isCompact_iff_compactSpace.mp hcomp
    have hT2_Y : T2Space Y := by
      refine ⟨fun u v huv ↦ ?_⟩
      rcases lt_or_gt_of_ne huv with h | h
      · by_cases hm : ∃ w : Y, u < w ∧ w < v
        · obtain ⟨w, h1, h2⟩ := hm
          exact ⟨Iio w, Ioi w, hIio_open w, hIoi_open w, h1, h2,
            Set.disjoint_left.mpr fun _ ha hb ↦ lt_asymm ha hb⟩
        · push Not at hm
          exact ⟨Iio v, Ioi u, hIio_open v, hIoi_open u, h, h,
            Set.disjoint_left.mpr fun z hz1 hz2 ↦ not_le_of_gt hz1 (hm z hz2)⟩
      · by_cases hm : ∃ w : Y, v < w ∧ w < u
        · obtain ⟨w, h1, h2⟩ := hm
          exact ⟨Ioi w, Iio w, hIoi_open w, hIio_open w, h2, h1,
            Set.disjoint_left.mpr fun _ ha hb ↦ lt_asymm hb ha⟩
        · push Not at hm
          exact ⟨Ioi v, Iio u, hIoi_open v, hIio_open u, h, h,
            Set.disjoint_left.mpr fun z hz1 hz2 ↦ not_le_of_gt hz2 (hm z hz1)⟩
    have : T2Space (Icc a b) := inferInstance
    let Q : Set unitInterval := Subtype.val ⁻¹' range (fun q : ℚ ↦ (q : ℝ))
    have hQc : Q.Countable := (countable_range _).preimage Subtype.val_injective
    let D : Set (Icc a b) := {z | z.val ∈ γ '' Q}
    have hDc : D.Countable := (hQc.image γ).preimage Subtype.val_injective
    have hD_dense : ∀ u v : Icc a b, u < v → ∃ d ∈ D, u < d ∧ d < v := by
      intro u v huv
      have hioo_ne : ∃ w : Y, u.val < w ∧ w < v.val := by
        by_contra hnone; push Not at hnone
        obtain ⟨t, _, h1, h2⟩ := isPreconnected_univ (γ ⁻¹' Iio v.val) (γ ⁻¹' Ioi u.val)
          ((hIio_open v.val).preimage γ.continuous) ((hIoi_open u.val).preimage γ.continuous)
          (fun t _ ↦ by
            rcases lt_or_ge (γ t) v.val with h | h
            · exact Or.inl h
            · exact Or.inr (lt_of_lt_of_le huv h))
          ⟨0, trivial, by change γ 0 < v.val; rw [γ.source]; exact lt_of_le_of_lt u.property.1 huv⟩
          ⟨1, trivial, by change u.val < γ 1; rw [γ.target]; exact lt_of_lt_of_le huv v.property.2⟩
        exact not_le_of_gt h1 (hnone (γ t) h2)
      obtain ⟨w, huw, hwv⟩ := hioo_ne
      obtain ⟨t₀, ht₀⟩ := hsub_range ⟨u.property.1.trans huw.le, hwv.le.trans v.property.2⟩
      have hopen : IsOpen (γ ⁻¹' Ioo u.val v.val) := (hIoo_open u.val v.val).preimage γ.continuous
      have hQdense : Dense Q := by
        rw [dense_iff_inter_open]
        intro U hUo hUne
        obtain ⟨t, htU⟩ := hUne
        obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hUo t htU
        obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn
          (show max (0 : ℝ) (t.val - ε) < min 1 (t.val + ε) by
            simp only [max_lt_iff, lt_min_iff]
            exact ⟨⟨zero_lt_one, by linarith [t.property.2]⟩,
              ⟨by linarith [t.property.1], by linarith⟩⟩)
        have hqI : (q : ℝ) ∈ unitInterval :=
          ⟨(le_max_left 0 _).trans hq1.le, hq2.le.trans (min_le_left 1 _)⟩
        have hqB : (⟨q, hqI⟩ : unitInterval) ∈ Metric.ball t ε := by
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
          have hlo : t.val - ε < (q : ℝ) := (le_max_right 0 _).trans_lt hq1
          have hhi : (q : ℝ) < t.val + ε := lt_of_lt_of_le hq2 (min_le_right 1 _)
          exact ⟨by linarith, by linarith⟩
        exact ⟨⟨q, hqI⟩, hball hqB, ⟨q, rfl⟩⟩
      obtain ⟨q, hq_mem, hqQ⟩ := hQdense.inter_open_nonempty _ hopen
        ⟨t₀, by change u.val < γ t₀ ∧ γ t₀ < v.val; rw [ht₀]; exact ⟨huw, hwv⟩⟩
      have hγq : γ q ∈ Icc a b := ⟨u.property.1.trans hq_mem.1.le, hq_mem.2.le.trans v.property.2⟩
      exact ⟨⟨γ q, hγq⟩, ⟨q, hqQ, rfl⟩, hq_mem.1, hq_mem.2⟩
    let B : Set (Set (Icc a b)) :=
      ((fun d : D ↦ Subtype.val ⁻¹' Iio d.val.val) '' univ) ∪
      ((fun d : D ↦ Subtype.val ⁻¹' Ioi d.val.val) '' univ)
    have : Countable D := hDc.to_subtype
    have hBc : B.Countable := (countable_univ.image _).union (countable_univ.image _)
    let τ_sub : TopologicalSpace (Icc a b) := inferInstance
    let τB : TopologicalSpace (Icc a b) := generateFrom B
    have hBopen : ∀ s ∈ B, IsOpen[τ_sub] s := by
      rintro _ (⟨d, _, rfl⟩ | ⟨d, _, rfl⟩)
      · exact @IsOpen.preimage (Icc a b) Y τ_sub τY Subtype.val continuous_subtypeVal _
          (hIio_open d.val.val)
      · exact @IsOpen.preimage (Icc a b) Y τ_sub τY Subtype.val continuous_subtypeVal _
          (hIoi_open d.val.val)
    have hτB_le : τ_sub ≤ τB := le_generateFrom hBopen
    have hτB_T2 : @T2Space (Icc a b) τB := by
      refine ⟨fun u v huv ↦ ?_⟩
      rcases lt_or_gt_of_ne huv with h | h
      · obtain ⟨d, hd, h1, h2⟩ := hD_dense u v h
        exact ⟨Subtype.val ⁻¹' Iio d.val, Subtype.val ⁻¹' Ioi d.val,
          @isOpen_generateFrom_of_mem _ B _ (Or.inl ⟨⟨d, hd⟩, trivial, rfl⟩),
          @isOpen_generateFrom_of_mem _ B _ (Or.inr ⟨⟨d, hd⟩, trivial, rfl⟩),
          h1, h2, Set.disjoint_left.mpr fun _ ha hb ↦ lt_asymm ha hb⟩
      · obtain ⟨d, hd, h1, h2⟩ := hD_dense v u h
        exact ⟨Subtype.val ⁻¹' Ioi d.val, Subtype.val ⁻¹' Iio d.val,
          @isOpen_generateFrom_of_mem _ B _ (Or.inr ⟨⟨d, hd⟩, trivial, rfl⟩),
          @isOpen_generateFrom_of_mem _ B _ (Or.inl ⟨⟨d, hd⟩, trivial, rfl⟩),
          h2, h1, Set.disjoint_left.mpr fun _ ha hb ↦ lt_asymm hb ha⟩
    have hτ_eq_B : τ_sub = τB := by
      refine le_antisymm hτB_le ?_
      have hcont : Continuous[τ_sub, τB] id := by
        rw [continuous_def]; intro s hs; exact hτB_le s hs
      have hclosed_map : @IsClosedMap (Icc a b) (Icc a b) τ_sub τB id :=
        fun s hs ↦ @IsCompact.isClosed (Icc a b) τB hτB_T2 _ (by
          have hcs : @IsCompact (Icc a b) τ_sub s := @IsClosed.isCompact _ τ_sub _ _ hs
          have hcf : @IsCompact (Icc a b) τB (id '' s) :=
            @IsCompact.image _ _ τ_sub τB s id hcs hcont
          simpa using hcf)
      rw [TopologicalSpace.le_def]
      intro U hUo
      rw [← @isClosed_compl_iff (Icc a b) τB]
      have hcl : @IsClosed (Icc a b) τ_sub Uᶜ := (@isClosed_compl_iff (Icc a b) τ_sub).mpr hUo
      simpa using hclosed_map Uᶜ hcl
    have hSC : SecondCountableTopology (Icc a b) := by
      let B' : Set (Set (Icc a b)) := (fun F : Finset B ↦ ⋂ s ∈ F, s.val) '' univ
      have hsubB : @IsTopologicalBasis (Icc a b) τB B' := by
        refine @isTopologicalBasis_of_isOpen_of_nhds (Icc a b) τB _ ?_ ?_
        · rintro _ ⟨F, _, rfl⟩
          exact @isOpen_biInter_finset (Icc a b) B τB F (fun s ↦ s.val) fun s _ ↦
            @isOpen_generateFrom_of_mem _ B _ s.property
        · intro z U hzU hUo
          induction hUo with
          | basic s hs =>
            exact ⟨s, ⟨{⟨s, hs⟩}, trivial, by simp⟩, hzU, by intro w hw; exact hw⟩
          | univ =>
            exact ⟨univ, ⟨∅, trivial, by simp⟩, trivial, fun _ _ ↦ trivial⟩
          | inter s t _ _ ihs iht =>
            obtain ⟨_, ⟨Fs, _, rfl⟩, hzs, hsubS⟩ := ihs hzU.1
            obtain ⟨_, ⟨Ft, _, rfl⟩, hzt, hsubT⟩ := iht hzU.2
            refine ⟨⋂ u ∈ Fs ∪ Ft, u.val, ⟨Fs ∪ Ft, trivial, rfl⟩,
              mem_iInter₂.mpr fun u hu ↦ (Finset.mem_union.mp hu).elim
                (fun h ↦ mem_iInter₂.mp hzs u h) (fun h ↦ mem_iInter₂.mp hzt u h),
              fun w hw ↦ ⟨hsubS (mem_iInter₂.mpr fun u hu ↦
                  mem_iInter₂.mp hw u (Finset.mem_union_left _ hu)),
                hsubT (mem_iInter₂.mpr fun u hu ↦
                  mem_iInter₂.mp hw u (Finset.mem_union_right _ hu))⟩⟩
          | sUnion S _ ih =>
            obtain ⟨s, hsS, hzs⟩ := mem_sUnion.mp hzU
            obtain ⟨V, hVB, hzV, hVs⟩ := ih s hsS hzs
            exact ⟨V, hVB, hzV, hVs.trans (subset_sUnion_of_mem hsS)⟩
      have : Countable B := hBc.to_subtype
      exact ⟨⟨B', countable_univ.image _, hτ_eq_B.symm ▸ hsubB.eq_generateFrom⟩⟩
    have hNorm : @NormalSpace (Icc a b) τ_sub :=
      @NormalSpace.of_compactSpace_r1Space _ τ_sub _ inferInstance
    have hT4 : @T4Space (Icc a b) τ_sub :=
      @T4Space.mk _ τ_sub inferInstance hNorm
    have hT3 : @T3Space (Icc a b) τ_sub := @T4Space.t3Space _ τ_sub hT4
    exact @metrizableSpace_of_t3_secondCountable (Icc a b) τ_sub hT3 (hτ_eq_B.symm ▸ hSC)
  by_cases hl : ∃ a ∈ C, a < x
  · obtain ⟨a, haC, hax⟩ := hl
    by_cases hr : ∃ b ∈ C, x < b
    · obtain ⟨b, hbC, hxb⟩ := hr
      refine ⟨Icc a b, Filter.mem_of_superset ((hIoo_open a b).mem_nhds ⟨hax, hxb⟩)
        Ioo_subset_Icc_self, hIcc_met a b haC hbC (hax.trans hxb).le⟩
    · push Not at hr
      refine ⟨Icc a x, Filter.mem_of_superset (inter_mem hCnhds ((hIoi_open a).mem_nhds hax))
        fun y ⟨hyC, hay⟩ ↦ ⟨hay.le, hr y hyC⟩, hIcc_met a x haC (mem_of_mem_nhds hCnhds) hax.le⟩
  · push Not at hl
    by_cases hr : ∃ b ∈ C, x < b
    · obtain ⟨b, hbC, hxb⟩ := hr
      refine ⟨Icc x b, Filter.mem_of_superset (inter_mem hCnhds ((hIio_open b).mem_nhds hxb))
        fun y ⟨hyC, hby⟩ ↦ ⟨hl y hyC, hby.le⟩, hIcc_met x b (mem_of_mem_nhds hCnhds) hbC hxb.le⟩
    · push Not at hr
      have hsing : C = {x} := Subset.antisymm (fun y hy ↦ le_antisymm (hr y hy) (hl y hy))
        (singleton_subset_iff.mpr (mem_of_mem_nhds hCnhds))
      refine ⟨{x}, hsing ▸ hCnhds, inferInstance⟩

/-- Every GO-space in which every point has a contractible neighbourhood is locally
metrizable. -/
theorem locallyMetrizable_of_go_of_weakLocalContractible
    [hGO : GeneralizedOrderedSpace X] (hWC : LocalHomotopy.WeakLocalContractible X) :
    LocallyMetrizableSpace X := by
  obtain ⟨o, hconv⟩ := hGO.out
  let := o
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨N, hN, hNc⟩ := hWC x
  have : ContractibleSpace N := hNc
  have hNpc : IsPathConnected N := isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  exact exists_metrizable_nhds_of_go_of_pathConnected_nhds hconv x N hN hNpc

/-- Every GO-space in which every point has a contractible neighbourhood is first-countable. -/
theorem firstCountable_of_go_of_weakLocalContractible
    [GeneralizedOrderedSpace X] (hWC : LocalHomotopy.WeakLocalContractible X) :
    FirstCountableTopology X := by
  have hLM : LocallyMetrizableSpace X := locallyMetrizable_of_go_of_weakLocalContractible hWC
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨M, hM, hMmet⟩ := hLM.out x
  have : MetrizableSpace M := hMmet
  have : FirstCountableTopology M := inferInstance
  have hmap : map (Subtype.val : M → X) (𝓝 ⟨x, mem_of_mem_nhds hM⟩) = 𝓝 x := by
    rw [map_nhds_subtypeVal, nhdsWithin_eq_nhds.mpr hM]
  rw [← hmap]
  exact inferInstance

/-- Every GO-space in which every point has a contractible neighbourhood is compactly
generated (`k₂`-space). -/
theorem compactlyGenerated_of_go_of_weakLocalContractible
    [GeneralizedOrderedSpace X] (hWC : LocalHomotopy.WeakLocalContractible X) :
    CompactlyGeneratedSpace X := by
  have : FirstCountableTopology X := firstCountable_of_go_of_weakLocalContractible hWC
  infer_instance

/-- Every locally orderable locally path-connected space is locally metrizable. -/
theorem locallyMetrizable_of_locallyOrderable_of_locallyPathConnected
    [hLO : LocallyOrderableSpace X] [hLP : LocallyPathConnectedSpace X] :
    LocallyMetrizableSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, hU, o, hO⟩ := hLO.out x
  let := o
  have := hO
  obtain ⟨V, ⟨hVnhds, hVpc⟩, hVU⟩ := (path_connected_basis x).mem_iff.mp hU
  have hconv : ∀ y : U, ∀ W ∈ 𝓝 y, ∃ C ∈ 𝓝 y, OrdConnected C ∧ C ⊆ W := fun y W hW ↦ by
    obtain ⟨O, hOW, hOo, hyO⟩ := mem_nhds_iff.mp hW
    have hgen : IsOpen[Preorder.topology U] O := by
      rwa [← OrderTopology.topology_eq_generate_intervals (α := U)]
    change IsOpen[generateFrom {s : Set U | ∃ a : U, s = Ioi a ∨ s = Iio a}] O at hgen
    suffices h : ∀ S : Set U,
        IsOpen[generateFrom {s : Set U | ∃ a : U, s = Ioi a ∨ s = Iio a}] S →
        y ∈ S → ∃ C ∈ 𝓝 y, OrdConnected C ∧ C ⊆ S by
      obtain ⟨C, hC, hcC, hCS⟩ := h O hgen hyO
      exact ⟨C, hC, hcC, hCS.trans hOW⟩
    intro S hSo hyS
    induction hSo with
    | basic s hs =>
      rcases hs with ⟨u, rfl | rfl⟩
      · exact ⟨Ioi u, isOpen_Ioi.mem_nhds hyS, ordConnected_Ioi, Subset.rfl⟩
      · exact ⟨Iio u, isOpen_Iio.mem_nhds hyS, ordConnected_Iio, Subset.rfl⟩
    | univ => exact ⟨univ, univ_mem, ordConnected_univ, Subset.rfl⟩
    | inter s t _ _ ihs iht =>
      obtain ⟨C₁, h1, hc1, hs1⟩ := ihs hyS.1
      obtain ⟨C₂, h2, hc2, hs2⟩ := iht hyS.2
      exact ⟨C₁ ∩ C₂, inter_mem h1 h2, hc1.inter hc2, fun z hz ↦ ⟨hs1 hz.1, hs2 hz.2⟩⟩
    | sUnion S _ ih =>
      obtain ⟨s, hsS, hys⟩ := mem_sUnion.mp hyS
      obtain ⟨C, hC, hcC, hsC⟩ := ih s hsS hys
      exact ⟨C, hC, hcC, hsC.trans (subset_sUnion_of_mem hsS)⟩
  have hV_sub : IsPathConnected (Subtype.val ⁻¹' V : Set U) := by
    obtain ⟨v₀, hv₀⟩ := hVpc.nonempty
    refine ⟨⟨v₀, hVU hv₀⟩, hv₀, fun y hy ↦ ?_⟩
    obtain ⟨γ, hγ⟩ := hVpc.joinedIn v₀ hv₀ y.val hy
    refine ⟨⟨⟨fun t ↦ ⟨γ t, hVU (hγ t)⟩, γ.continuous.subtype_mk _⟩,
      Subtype.ext γ.source, Subtype.ext γ.target⟩, fun t ↦ hγ t⟩
  have hT1U : T1Space U := inferInstance
  obtain ⟨M, hM, hMmet⟩ := exists_metrizable_nhds_of_go_of_pathConnected_nhds
    hconv ⟨x, mem_of_mem_nhds hU⟩ (Subtype.val ⁻¹' V)
    (continuous_subtypeVal.continuousAt.preimage_mem_nhds hVnhds) hV_sub
  refine ⟨Subtype.val '' M, ?_, ?_⟩
  · obtain ⟨W, hWM, hWo, hxW⟩ := mem_nhds_iff.mp hM
    obtain ⟨O, hOo, hOeq⟩ := isOpen_induced_iff.mp hWo
    have hxO : x ∈ O := by
      change (⟨x, mem_of_mem_nhds hU⟩ : U) ∈ Subtype.val ⁻¹' O
      rw [hOeq]; exact hxW
    exact Filter.mem_of_superset
      (inter_mem (hOo.mem_nhds hxO) (interior_mem_nhds.mpr hU))
      fun y ⟨hyO, hyU⟩ ↦ by
        refine ⟨⟨y, interior_subset hyU⟩, hWM ?_, rfl⟩
        rw [← hOeq]; exact hyO
  · have : MetrizableSpace M := hMmet
    exact (IsEmbedding.subtypeVal.homeomorphImage M).symm.isEmbedding.metrizableSpace

/-! ### 8. Countable-dimensionality of Hausdorff locally half-line spaces -/

/-- A topological space covered by pairwise-disjoint open sets, each admitting a continuous
open-image coordinate map to a subset of `ℝ` missing a dense set `D`, is zero-dimensional. -/
private theorem zeroDimensional_of_disjoint_clopen_real
    {Y : Type*} [TopologicalSpace Y] {ι : Type*} (V : ι → Set Y)
    (hVo : ∀ i, IsOpen (V i)) (hVdisj : Pairwise fun i j ↦ Disjoint (V i) (V j))
    (hVcov : (⋃ i, V i) = univ)
    (D : Set ℝ) (hDdense : Dense D)
    (hchart : ∀ i, ∃ f : V i → ℝ, IsEmbedding f ∧ ∀ y : V i, f y ∉ D) :
    ZeroDimensionalSpace Y := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro y W hyW hWo
  obtain ⟨i, hyi⟩ := mem_iUnion.mp (hVcov.symm ▸ mem_univ y)
  have hVcl : IsClosed (V i) := by
    rw [← isOpen_compl_iff]
    have heq : (V i)ᶜ = ⋃ j ∈ ({j : ι | j ≠ i}), V j := by
      ext z; simp only [mem_compl_iff, mem_iUnion, mem_ofPred_eq]
      constructor
      · intro hzi
        obtain ⟨j, hzj⟩ := mem_iUnion.mp (hVcov.symm ▸ mem_univ z)
        exact ⟨j, fun he ↦ hzi (he ▸ hzj), hzj⟩
      · rintro ⟨j, hji, hzj⟩ hzi
        exact Set.disjoint_left.mp (hVdisj hji) hzj hzi
    rw [heq]
    exact isOpen_biUnion fun j _ ↦ hVo j
  obtain ⟨f, hfemb, hfmiss⟩ := hchart i
  have hsub_open : IsOpen (Subtype.val ⁻¹' W : Set (V i)) := hWo.preimage continuous_subtypeVal
  obtain ⟨O, hOo, hOeq⟩ := hfemb.isInducing.isOpen_iff.mp hsub_open
  have hfyO : f ⟨y, hyi⟩ ∈ O := by
    change (⟨y, hyi⟩ : V i) ∈ f ⁻¹' O
    rw [hOeq]; exact hyW
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hOo (f ⟨y, hyi⟩) hfyO
  obtain ⟨a, haI, haD⟩ := hDdense.inter_open_nonempty
    (Ioo (f ⟨y, hyi⟩ - ε) (f ⟨y, hyi⟩)) isOpen_Ioo ⟨f ⟨y, hyi⟩ - ε / 2, by linarith, by linarith⟩
  obtain ⟨b, hbI, hbD⟩ := hDdense.inter_open_nonempty
    (Ioo (f ⟨y, hyi⟩) (f ⟨y, hyi⟩ + ε)) isOpen_Ioo ⟨f ⟨y, hyi⟩ + ε / 2, by linarith, by linarith⟩
  let C : Set Y := Subtype.val '' (f ⁻¹' Ioo a b)
  have hCo : IsOpen C :=
    (hVo i).isOpenMap_subtypeVal _ (isOpen_Ioo.preimage hfemb.continuous)
  have hC_eq_Icc : C = Subtype.val '' (f ⁻¹' Icc a b) := by
    ext z; constructor
    · rintro ⟨p, hp, rfl⟩; exact ⟨p, ⟨hp.1.le, hp.2.le⟩, rfl⟩
    · rintro ⟨p, hp, rfl⟩
      refine ⟨p, ⟨lt_of_le_of_ne hp.1 fun h ↦ hfmiss p (h ▸ haD),
        lt_of_le_of_ne hp.2 fun h ↦ hfmiss p (h ▸ hbD)⟩, rfl⟩
  have hCcl : IsClosed C := by
    rw [hC_eq_Icc]
    exact hVcl.isClosedEmbedding_subtypeVal.isClosedMap _ (isClosed_Icc.preimage hfemb.continuous)
  refine ⟨C, ⟨hCcl, hCo⟩, ⟨⟨y, hyi⟩, ⟨haI.2, hbI.1⟩, rfl⟩, ?_⟩
  rintro _ ⟨p, hp, rfl⟩
  have hfp : f p ∈ O := hball (by
    rw [Metric.mem_ball, Real.dist_eq, abs_lt]
    exact ⟨by linarith [haI.1, hp.1], by linarith [hbI.2, hp.2]⟩)
  change p ∈ Subtype.val ⁻¹' W
  rw [← hOeq]; exact hfp

set_option linter.longDeclaration false in
/-- Every Hausdorff space locally homeomorphic to the half-line `[0, ∞)` is
countable-dimensional (in fact, a union of three zero-dimensional subspaces). -/
theorem countableDimensional_of_locallyHalfLine_of_t2
    [T2Space X] (hM : LocalModels.Charts X (Ici (0 : ℝ))) :
    CountableDimensionalSpace X := by
  classical
  let IsIntervalChart (U : Set X) : Prop :=
    IsOpen U ∧ U.Nonempty ∧ Nonempty (U ≃ₜ Ioo (0 : ℝ) 1)
  let Good (ℱ : Set (Set X)) : Prop :=
    (∀ U ∈ ℱ, IsIntervalChart U) ∧ ℱ.PairwiseDisjoint id
  have hchain : ∀ c : Set (Set (Set X)), c ⊆ {ℱ | Good ℱ} → IsChain (· ⊆ ·) c →
      ∃ ub ∈ {ℱ | Good ℱ}, ∀ ℱ ∈ c, ℱ ⊆ ub := by
    intro c hc hch
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun ℱ hℱ ↦ subset_sUnion_of_mem hℱ⟩
    · rintro U ⟨ℱ, hℱc, hUℱ⟩
      exact (hc hℱc).1 U hUℱ
    · rintro U₁ ⟨ℱ₁, h₁, hU₁⟩ U₂ ⟨ℱ₂, h₂, hU₂⟩ hne
      rcases hch.total h₁ h₂ with hsub | hsub
      · exact (hc h₂).2 (hsub hU₁) hU₂ hne
      · exact (hc h₁).2 hU₁ (hsub hU₂) hne
  obtain ⟨ℱ, hℱ_good, hℱ_max⟩ := zorn_subset {ℱ | Good ℱ} hchain
  have hchart_of_mem : ∀ U : ℱ, ∃ φ : U.val ≃ₜ Ioo (0 : ℝ) 1, True := fun U ↦ by
    obtain ⟨φ⟩ := (hℱ_good.1 U.val U.property).2.2
    exact ⟨φ, trivial⟩
  choose φ _ using hchart_of_mem
  let Q : Set ℝ := range (fun q : ℚ ↦ (q : ℝ))
  let Ir : Set ℝ := Qᶜ
  have hQdense : Dense Q := Rat.denseRange_cast
  have hIrdense : Dense Ir := by
    rw [dense_iff_inter_open]
    intro O hOo hOne
    obtain ⟨r, hrO⟩ := hOne
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hOo r hrO
    by_contra hnone; push Not at hnone
    have hsub : Ioo (r - ε) (r + ε) ⊆ Q := fun s hs ↦ by
      by_contra hsIr
      have hsO : s ∈ O :=
        hball (by rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith [hs.1, hs.2])
      exact Set.eq_empty_iff_forall_notMem.mp hnone s ⟨hsO, hsIr⟩
    have hct : (Ioo (r - ε) (r + ε)).Countable := (countable_range _).mono hsub
    have hunct : ¬(Ioo (r - ε) (r + ε)).Countable := fun hc ↦
      (not_le_of_gt (by
        simpa [Cardinal.mk_Ioo_real (show r - ε < r + ε by linarith)] using
          Cardinal.aleph0_lt_continuum)) hc.le_aleph0
    exact hunct hct
  let A₀ : Set X := ⋃ U : ℱ, Subtype.val '' ((fun y : U.val ↦ (φ U y).val) ⁻¹' Q)
  let A₁ : Set X := ⋃ U : ℱ, Subtype.val '' ((fun y : U.val ↦ (φ U y).val) ⁻¹' Ir)
  let A₂ : Set X := (⋃ U : ℱ, U.val)ᶜ
  have hA₀_zd : ZeroDimensionalSpace A₀ := by
    let V (U : ℱ) : Set A₀ := Subtype.val ⁻¹' U.val
    refine zeroDimensional_of_disjoint_clopen_real V
      (fun U ↦ (hℱ_good.1 U.val U.property).1.preimage continuous_subtypeVal)
      (fun U₁ U₂ hne ↦ Set.disjoint_left.mpr fun z h1 h2 ↦
        Set.disjoint_left.mp
          (hℱ_good.2 U₁.property U₂.property (Subtype.val_injective.ne hne)) h1 h2)
      (by ext z; simp only [V, mem_iUnion, mem_preimage, mem_univ, iff_true]
          obtain ⟨U, p, _, hp⟩ := mem_iUnion.mp z.property
          exact ⟨U, hp ▸ p.property⟩)
      Ir hIrdense fun U ↦ ?_
    let f : V U → ℝ := fun z ↦ (φ U ⟨z.val.val, z.property⟩).val
    refine ⟨f, ?_, fun z hz ↦ ?_⟩
    · have hcomp : IsEmbedding
          ((Subtype.val : U.val → X) ∘ (fun z : V U ↦ (⟨z.val.val, z.property⟩ : U.val))) :=
        (IsEmbedding.subtypeVal (p := (· ∈ A₀))).comp
          (IsEmbedding.subtypeVal (p := (· ∈ V U)))
      have h1 : IsEmbedding (fun z : V U ↦ (⟨z.val.val, z.property⟩ : U.val)) :=
        (IsEmbedding.subtypeVal (p := (· ∈ U.val))).of_comp_iff.mp hcomp
      exact (IsEmbedding.subtypeVal.comp (φ U).isEmbedding).comp h1
    · obtain ⟨U', p, hpQ, hp⟩ := mem_iUnion.mp z.val.property
      have hUeq : U' = U := by
        by_contra hne
        exact Set.disjoint_left.mp (hℱ_good.2 U'.property U.property (Subtype.val_injective.ne hne))
          (hp ▸ p.property) z.property
      subst U'
      have hpeq : p = ⟨z.val.val, z.property⟩ := Subtype.ext hp
      exact hz (by
        have h1 : (φ U p).val = f z := by
          change (φ U p).val = (φ U ⟨z.val.val, z.property⟩).val
          rw [hpeq]
        exact h1 ▸ hpQ)
  have hA₁_zd : ZeroDimensionalSpace A₁ := by
    let V (U : ℱ) : Set A₁ := Subtype.val ⁻¹' U.val
    refine zeroDimensional_of_disjoint_clopen_real V
      (fun U ↦ (hℱ_good.1 U.val U.property).1.preimage continuous_subtypeVal)
      (fun U₁ U₂ hne ↦ Set.disjoint_left.mpr fun z h1 h2 ↦
        Set.disjoint_left.mp
          (hℱ_good.2 U₁.property U₂.property (Subtype.val_injective.ne hne)) h1 h2)
      (by ext z; simp only [V, mem_iUnion, mem_preimage, mem_univ, iff_true]
          obtain ⟨U, p, _, hp⟩ := mem_iUnion.mp z.property
          exact ⟨U, hp ▸ p.property⟩)
      Q hQdense fun U ↦ ?_
    let f : V U → ℝ := fun z ↦ (φ U ⟨z.val.val, z.property⟩).val
    refine ⟨f, ?_, fun z hz ↦ ?_⟩
    · have hcomp : IsEmbedding
          ((Subtype.val : U.val → X) ∘ (fun z : V U ↦ (⟨z.val.val, z.property⟩ : U.val))) :=
        (IsEmbedding.subtypeVal (p := (· ∈ A₁))).comp
          (IsEmbedding.subtypeVal (p := (· ∈ V U)))
      have h1 : IsEmbedding (fun z : V U ↦ (⟨z.val.val, z.property⟩ : U.val)) :=
        (IsEmbedding.subtypeVal (p := (· ∈ U.val))).of_comp_iff.mp hcomp
      exact (IsEmbedding.subtypeVal.comp (φ U).isEmbedding).comp h1
    · obtain ⟨U', p, hpIr, hp⟩ := mem_iUnion.mp z.val.property
      have hUeq : U' = U := by
        by_contra hne
        exact Set.disjoint_left.mp (hℱ_good.2 U'.property U.property (Subtype.val_injective.ne hne))
          (hp ▸ p.property) z.property
      subst hUeq
      have hpeq : p = ⟨z.val.val, z.property⟩ := Subtype.ext hp
      exact hpIr (hpeq.symm ▸ hz)
  -- `A₂` has empty interior by maximality of `ℱ`.
  have hA₂_nwd : interior A₂ = ∅ := by
    by_contra hne
    obtain ⟨x, hx⟩ := Set.ne_empty_iff_nonempty.mp hne
    obtain ⟨e, hxe⟩ := hM.out x
    let T : Set (Ici (0 : ℝ)) := e.target ∩ e.symm ⁻¹' interior A₂
    have hTo : IsOpen T :=
      e.continuousOn_symm.isOpen_inter_preimage e.open_target isOpen_interior
    have hex_mem : e x ∈ T := ⟨e.map_source hxe, by simpa [e.left_inv hxe] using hx⟩
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hTo (e x) hex_mem
    let a : ℝ := (e x).val + r / 4
    let b : ℝ := (e x).val + 3 * r / 4
    have hab : a < b := by dsimp [a, b]; linarith
    have ha_pos : 0 < a := by
      have hx0 : (0 : ℝ) ≤ (e x).val := (e x).property
      dsimp [a]; linarith
    let W : Set X := e.symm '' (Subtype.val ⁻¹' Ioo a b)
    have hIoo_sub_T : (Subtype.val ⁻¹' Ioo a b : Set (Ici (0 : ℝ))) ⊆ T := by
      intro t ht
      apply hball
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
      dsimp [a, b] at ht
      exact ⟨by linarith [ht.1], by linarith [ht.2]⟩
    have hW_sub_A₂ : W ⊆ A₂ := by
      rintro _ ⟨t, ht, rfl⟩
      exact interior_subset (hIoo_sub_T ht).2
    have hW_open : IsOpen W := by
      have hsrc : W = e.source ∩ e ⁻¹' (Subtype.val ⁻¹' Ioo a b) := by
        ext z; constructor
        · rintro ⟨t, ht, rfl⟩
          exact ⟨e.map_target (hIoo_sub_T ht).1, by simpa [e.right_inv (hIoo_sub_T ht).1] using ht⟩
        · rintro ⟨hzs, hzt⟩
          exact ⟨e z, hzt, e.left_inv hzs⟩
      rw [hsrc]
      exact e.continuousOn.isOpen_inter_preimage e.open_source
        ((isOpen_Ioo (a := a) (b := b)).preimage continuous_subtypeVal)
    have hW_ne : W.Nonempty := by
      let m : Ici (0 : ℝ) := ⟨(a + b) / 2, by change (0 : ℝ) ≤ _; linarith⟩
      exact ⟨e.symm m, m, ⟨by dsimp [m]; linarith, by dsimp [m]; linarith⟩, rfl⟩
    let ψ : W ≃ₜ Ioo (0 : ℝ) 1 :=
      { toFun := fun z ↦
          let t := (e z.val).val
          have ht : t ∈ Ioo a b := by
            obtain ⟨s, hs, hseq⟩ := z.property
            have : e z.val = s := by rw [← hseq, e.right_inv (hIoo_sub_T hs).1]
            change (e z.val).val ∈ Ioo a b
            rw [this]; exact hs
          ⟨(t - a) / (b - a), div_pos (by linarith [ht.1]) (by linarith),
            (div_lt_one (by linarith)).mpr (by linarith [ht.2])⟩
        invFun := fun u ↦
          let t : Ici (0 : ℝ) :=
            ⟨a + u.val * (b - a), by change (0 : ℝ) ≤ _; nlinarith [u.property.1]⟩
          ⟨e.symm t, t, ⟨by dsimp [t]; nlinarith [u.property.1],
            by dsimp [t]; nlinarith [u.property.2]⟩, rfl⟩
        left_inv := fun z ↦ by
          obtain ⟨s, hs, hseq⟩ := z.property
          apply Subtype.ext
          have hes : e z.val = s := by rw [← hseq, e.right_inv (hIoo_sub_T hs).1]
          change e.symm ⟨a + ((e z.val).val - a) / (b - a) * (b - a), _⟩ = z.val
          have hval : a + ((e z.val).val - a) / (b - a) * (b - a) = s.val := by
            rw [hes]; field_simp; ring
          have hsub_eq : (⟨a + ((e z.val).val - a) / (b - a) * (b - a),
              by change (0 : ℝ) ≤ _; have h0 : (0 : ℝ) ≤ s.val := s.property; linarith⟩ :
                Ici (0 : ℝ)) = s := Subtype.ext hval
          have : e.symm s = z.val := hseq
          convert this using 2
        right_inv := fun u ↦ by
          apply Subtype.ext
          let t : Ici (0 : ℝ) :=
            ⟨a + u.val * (b - a), by change (0 : ℝ) ≤ _; nlinarith [u.property.1]⟩
          have htT : t ∈ T := hIoo_sub_T ⟨by dsimp [t]; nlinarith [u.property.1],
            by dsimp [t]; nlinarith [u.property.2]⟩
          change ((e (e.symm t)).val - a) / (b - a) = u.val
          rw [e.right_inv htT.1]
          dsimp [t]; field_simp; ring
        continuous_toFun := by
          refine Continuous.subtype_mk ?_ _
          refine ((continuous_subtypeVal.comp (e.continuousOn.comp_continuous continuous_subtypeVal
            fun z ↦ by
              obtain ⟨s, hs, hseq⟩ := z.property
              exact hseq ▸ e.map_target (hIoo_sub_T hs).1)).sub continuous_const).div_const _
        continuous_invFun := by
          refine Continuous.subtype_mk ?_ _
          have hc : Continuous (fun u : Ioo (0 : ℝ) 1 ↦
              (⟨a + u.val * (b - a), by change (0 : ℝ) ≤ _; nlinarith [u.property.1]⟩ :
                Ici (0 : ℝ))) :=
            (continuous_const.add (continuous_subtypeVal.mul continuous_const)).subtype_mk _
          exact e.continuousOn_symm.comp_continuous hc fun u ↦
            (hIoo_sub_T ⟨by dsimp; nlinarith [u.property.1],
              by dsimp; nlinarith [u.property.2]⟩).1 }
    have hgood' : Good (insert W ℱ) := by
      refine ⟨?_, ?_⟩
      · rintro U (rfl | hU)
        · exact ⟨hW_open, hW_ne, ⟨ψ⟩⟩
        · exact hℱ_good.1 U hU
      · rintro U₁ (rfl | h₁) U₂ (rfl | h₂) hne
        · exact (hne rfl).elim
        · exact Set.disjoint_left.mpr fun z hzW hzU ↦
            hW_sub_A₂ hzW (mem_iUnion.mpr ⟨⟨U₂, h₂⟩, hzU⟩)
        · exact Set.disjoint_left.mpr fun z hzU hzW ↦
            hW_sub_A₂ hzW (mem_iUnion.mpr ⟨⟨U₁, h₁⟩, hzU⟩)
        · exact hℱ_good.2 h₁ h₂ hne
    have hW_in : W ∈ ℱ := (hℱ_max hgood' (subset_insert W ℱ)) (mem_insert W ℱ)
    obtain ⟨w, hwW⟩ := hW_ne
    exact hW_sub_A₂ hwW (mem_iUnion.mpr ⟨⟨W, hW_in⟩, hwW⟩)
  -- `A₂` is zero-dimensional by cutting half-line charts at gaps outside `A₂`.
  have hA₂_zd : ZeroDimensionalSpace A₂ := by
    rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
    intro x W hxW hWo
    obtain ⟨O, hOo, hOeq⟩ := isOpen_induced_iff.mp hWo
    have hxO : x.val ∈ O := by change x ∈ Subtype.val ⁻¹' O; rw [hOeq]; exact hxW
    obtain ⟨e, hxe⟩ := hM.out x.val
    let T : Set (Ici (0 : ℝ)) := e.target ∩ e.symm ⁻¹' O
    have hTo : IsOpen T := e.continuousOn_symm.isOpen_inter_preimage e.open_target hOo
    have hxT : e x.val ∈ T := ⟨e.map_source hxe, by simpa [e.left_inv hxe] using hxO⟩
    obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hTo (e x.val) hxT
    have hex_gap : ∀ (l u : ℝ) (hl : 0 ≤ l), l < u →
        (∀ t : ℝ, (ht : l < t ∧ t < u) →
          (⟨t, by change (0 : ℝ) ≤ t; linarith [hl, ht.1]⟩ : Ici (0 : ℝ)) ∈ T) →
        ∃ g ∈ Ioo l u,
          ∃ hg : (0 : ℝ) ≤ g, e.symm ⟨g, hg⟩ ∉ A₂ := by
      intro l u hl hlu hsubT
      by_contra hnone; push Not at hnone
      let V : Set X := e.symm '' (Subtype.val ⁻¹' Ioo l u)
      have hVo : IsOpen V := by
        have hsrc : V = e.source ∩ e ⁻¹' (Subtype.val ⁻¹' Ioo l u) := by
          ext z; constructor
          · rintro ⟨t, ht, rfl⟩
            have htT := hsubT t.val ht
            refine ⟨e.map_target htT.1, ?_⟩
            change (e (e.symm t)).val ∈ Ioo l u
            rw [e.right_inv htT.1]; exact ht
          · rintro ⟨hzs, hzt⟩; exact ⟨e z, hzt, e.left_inv hzs⟩
        rw [hsrc]
        exact e.continuousOn.isOpen_inter_preimage e.open_source
          ((isOpen_Ioo (a := l) (b := u)).preimage continuous_subtypeVal)
      have hVA : V ⊆ A₂ := by
        rintro _ ⟨t, ht, rfl⟩
        exact hnone t.val ht t.property
      have hm_in : e.symm ⟨(l + u) / 2, by change (0 : ℝ) ≤ _; linarith⟩ ∈ V :=
        ⟨⟨(l + u) / 2, by change (0 : ℝ) ≤ _; linarith⟩, ⟨by linarith, by linarith⟩, rfl⟩
      have hm_mem : e.symm ⟨(l + u) / 2, by change (0 : ℝ) ≤ _; linarith⟩ ∈ interior A₂ :=
        interior_mono hVA (hVo.interior_eq.symm ▸ hm_in)
      exact Set.eq_empty_iff_forall_notMem.mp hA₂_nwd _ hm_mem
    obtain ⟨b, hbI, hb_nn, hb_not⟩ := hex_gap (e x.val).val ((e x.val).val + r) (e x.val).property
      (by linarith) fun t ht ↦ hball (by
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
        exact ⟨by linarith [ht.1], by linarith [ht.2]⟩)
    by_cases hx0 : (e x.val).val = 0
    · let K : Set X := e.symm '' (Subtype.val ⁻¹' Icc 0 b)
      let V : Set X := e.symm '' (Subtype.val ⁻¹' Iio b)
      have hIcc_T : (Subtype.val ⁻¹' Icc 0 b : Set (Ici (0 : ℝ))) ⊆ T := fun t ht ↦ hball (by
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt, hx0]
        exact ⟨by linarith [ht.1], by linarith [hbI.2, ht.2]⟩)
      have hKc : IsCompact K :=
        (IsEmbedding.subtypeVal.isCompact_iff.mpr (by
          have hEq : (Subtype.val : Ici (0 : ℝ) → ℝ) '' (Subtype.val ⁻¹' Icc 0 b) = Icc 0 b := by
            ext t; constructor
            · rintro ⟨s, hs, rfl⟩; exact hs
            · intro ht; exact ⟨⟨t, ht.1⟩, ht, rfl⟩
          exact hEq.symm ▸ isCompact_Icc)).image_of_continuousOn
          (e.continuousOn_symm.mono fun t ht ↦ (hIcc_T ht).1)
      have hVo : IsOpen V := by
        have hsrc : V = e.source ∩ e ⁻¹' (Subtype.val ⁻¹' Iio b) := by
          ext z; constructor
          · rintro ⟨t, ht, rfl⟩
            have htT := hIcc_T ⟨t.property, ht.le⟩
            exact ⟨e.map_target htT.1, by simpa [e.right_inv htT.1] using ht⟩
          · rintro ⟨hzs, hzt⟩; exact ⟨e z, hzt, e.left_inv hzs⟩
        rw [hsrc]
        exact e.continuousOn.isOpen_inter_preimage e.open_source
          ((isOpen_Iio (a := b)).preimage continuous_subtypeVal)
      let C : Set A₂ := Subtype.val ⁻¹' V
      have hC_eq : C = Subtype.val ⁻¹' K := by
        ext z; constructor
        · rintro ⟨t, ht, hteq⟩; exact ⟨t, ⟨t.property, ht.le⟩, hteq⟩
        · rintro ⟨t, ht, hteq⟩
          refine ⟨t, lt_of_le_of_ne ht.2 fun htb ↦ hb_not ?_, hteq⟩
          have hb_nn : (0 : ℝ) ≤ b := by have := (e x.val).property; linarith [hbI.1]
          have : t = ⟨b, hb_nn⟩ := Subtype.ext htb
          exact (this ▸ hteq) ▸ z.property
      refine ⟨C, ⟨hC_eq ▸ hKc.isClosed.preimage continuous_subtypeVal,
        hVo.preimage continuous_subtypeVal⟩,
        ⟨e x.val, hbI.1, e.left_inv hxe⟩, ?_⟩
      intro z hz
      obtain ⟨t, ht, hteq⟩ := hz
      rw [← hOeq]
      change z.val ∈ O
      rw [← hteq]
      exact (hIcc_T ⟨t.property, ht.le⟩).2
    · have hxpos : 0 < (e x.val).val := lt_of_le_of_ne (e x.val).property (Ne.symm hx0)
      let l₀ : ℝ := max 0 ((e x.val).val - r / 2)
      obtain ⟨a, haI, ha_nn, ha_not⟩ := hex_gap l₀ (e x.val).val (le_max_left _ _)
        (max_lt hxpos (by linarith)) fun t ht ↦ hball (by
          rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
          exact ⟨by linarith [(le_max_right 0 _).trans ht.1.le], by linarith [ht.2]⟩)
      let K : Set X := e.symm '' (Subtype.val ⁻¹' Icc a b)
      let V : Set X := e.symm '' (Subtype.val ⁻¹' Ioo a b)
      have ha_pos : 0 < a := lt_of_le_of_lt (le_max_left _ _) haI.1
      have hIcc_T : (Subtype.val ⁻¹' Icc a b : Set (Ici (0 : ℝ))) ⊆ T := fun t ht ↦ hball (by
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
        exact ⟨by linarith [(le_max_right 0 _).trans haI.1.le, ht.1], by linarith [hbI.2, ht.2]⟩)
      have hKc : IsCompact K :=
        (IsEmbedding.subtypeVal.isCompact_iff.mpr (by
          have hEq : (Subtype.val : Ici (0 : ℝ) → ℝ) '' (Subtype.val ⁻¹' Icc a b) = Icc a b := by
            ext t; constructor
            · rintro ⟨s, hs, rfl⟩; exact hs
            · intro ht; exact ⟨⟨t, ha_pos.le.trans ht.1⟩, ht, rfl⟩
          exact hEq.symm ▸ isCompact_Icc)).image_of_continuousOn
          (e.continuousOn_symm.mono fun t ht ↦ (hIcc_T ht).1)
      have hVo : IsOpen V := by
        have hsrc : V = e.source ∩ e ⁻¹' (Subtype.val ⁻¹' Ioo a b) := by
          ext z; constructor
          · rintro ⟨t, ht, rfl⟩
            have htT := hIcc_T ⟨ht.1.le, ht.2.le⟩
            exact ⟨e.map_target htT.1, by simpa [e.right_inv htT.1] using ht⟩
          · rintro ⟨hzs, hzt⟩; exact ⟨e z, hzt, e.left_inv hzs⟩
        rw [hsrc]
        exact e.continuousOn.isOpen_inter_preimage e.open_source
          ((isOpen_Ioo (a := a) (b := b)).preimage continuous_subtypeVal)
      let C : Set A₂ := Subtype.val ⁻¹' V
      have hC_eq : C = Subtype.val ⁻¹' K := by
        ext z; constructor
        · rintro ⟨t, ht, hteq⟩; exact ⟨t, ⟨ht.1.le, ht.2.le⟩, hteq⟩
        · rintro ⟨t, ht, hteq⟩
          refine ⟨t, ⟨lt_of_le_of_ne ht.1 fun hta ↦ ha_not ?_,
            lt_of_le_of_ne ht.2 fun htb ↦ hb_not ?_⟩, hteq⟩
          · have : t = ⟨a, ha_pos.le⟩ := Subtype.ext hta.symm
            exact (this ▸ hteq) ▸ z.property
          · have hb_nn : (0 : ℝ) ≤ b := by have := (e x.val).property; linarith [hbI.1]
            have : t = ⟨b, hb_nn⟩ := Subtype.ext htb
            exact (this ▸ hteq) ▸ z.property
      refine ⟨C, ⟨hC_eq ▸ hKc.isClosed.preimage continuous_subtypeVal,
        hVo.preimage continuous_subtypeVal⟩,
        ⟨e x.val, ⟨haI.2, hbI.1⟩, e.left_inv hxe⟩, ?_⟩
      intro z hz
      obtain ⟨t, ht, hteq⟩ := hz
      rw [← hOeq]
      change z.val ∈ O
      rw [← hteq]
      exact (hIcc_T ⟨ht.1.le, ht.2.le⟩).2
  refine ⟨⟨fun n ↦ match n with | 0 => A₀ | 1 => A₁ | _ => A₂, ?_, ?_⟩⟩
  · ext x; simp only [mem_iUnion, mem_univ, iff_true]
    by_cases hx : x ∈ ⋃ U : ℱ, U.val
    · obtain ⟨U, hxU⟩ := mem_iUnion.mp hx
      by_cases hq : (φ U ⟨x, hxU⟩).val ∈ Q
      · exact ⟨0, mem_iUnion.mpr ⟨U, ⟨x, hxU⟩, hq, rfl⟩⟩
      · exact ⟨1, mem_iUnion.mpr ⟨U, ⟨x, hxU⟩, hq, rfl⟩⟩
    · exact ⟨2, hx⟩
  · intro n
    match n with
    | 0 => exact hA₀_zd
    | 1 => exact hA₁_zd
    | _ + 2 => exact hA₂_zd

/-! ### 9. Completely regular F-spaces are `α₁` -/

/-- Every completely regular `F`-space has property `α₁` (since its Kolmogorov quotient is
a Tychonoff `F`-space and hence contains no nontrivial convergent sequence). -/
theorem alphaOne_of_completelyRegular_of_fSpace
    [CompletelyRegularSpace X] [FSpace X] : Alpha.Space .one X := by
  have : CompletelyRegularSpace (SeparationQuotient X) :=
    (KolmogorovQuotient.completelyRegularSpace_iff (X := X)).mpr inferInstance
  have : T2Space (SeparationQuotient X) := inferInstance
  have : FSpace (SeparationQuotient X) :=
    (KolmogorovQuotient.fSpace_iff (X := X)).mpr inferInstance
  have hno :=
    CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence
      (X := SeparationQuotient X)
  exact (KolmogorovQuotient.alphaOne_iff (X := X)).mp (Alpha.of_no_sequence hno)

end TopologyByExample
