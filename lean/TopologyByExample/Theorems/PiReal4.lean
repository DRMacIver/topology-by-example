/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UltranormalAndRealcompact
public import TopologyByExample.Theorems.ParacompactRealcompactness
public import TopologyByExample.Theorems.DieudonneRealcompact
import all TopologyByExample.Theorems.EngelkingIntegration
import all TopologyByExample.Theorems.MetricRealcompactness
import all TopologyByExample.Cardinals.Inequalities
import Mathlib.Topology.Metrizable.Uniformity
import Mathlib.Topology.TietzeExtension

/-!
# Realcompactness below measurable cardinals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Filter Set Cardinal

namespace TopologyByExample.PiReal4

universe u

variable {X : Type u} [τ : TopologicalSpace X]

/-- A countably complete ultrafilter on a realcompact metrizable space converges
and contains the zero fibre of the distance to its limit. -/
theorem metric_small [MetrizableSpace X] [RealcompactSpace X] : BelowMeasurable X := by
  let := metrizableSpaceMetric X
  constructor
  intro F hF
  have hr : BelowMeasurable ℝ :=
    BelowMeasurable.two_continuum (mk_real.le.trans (cantor _).le)
  have h : RealConvergent (F : Filter X) := by
    intro f
    obtain ⟨r, h⟩ := BelowMeasurable.fiber F hF hr f
    exact ⟨r, tendsto_nhds_of_eventually_eq h⟩
  obtain ⟨x, hx⟩ := h.exists_tendsto_of_realcompactSpace continuous_id
  obtain ⟨r, he⟩ := BelowMeasurable.fiber F hF hr (fun y ↦ dist y x)
  have ht : Tendsto (fun y ↦ dist y x) (F : Filter X) (𝓝 r) := tendsto_nhds_of_eventually_eq he
  have hz : r = dist x x := tendsto_nhds_unique ht (hx.dist tendsto_const_nhds)
  rw [dist_self] at hz
  exact ⟨x, mem_of_superset he (fun y hy ↦ dist_eq_zero.mp ((show dist y x = r from hy).trans hz))⟩

/-- A coarser metrizable topology on each subspace gives hereditary realcompactness. -/
theorem submetric_real [SubmetrizableSpace X] [hX : BelowMeasurable X]
    (h : CompletelyRegularSpace X ∧ T2Space X) : HereditarilyRealcompactSpace X := by
  have := h.1
  refine ⟨fun D ↦ ?_⟩
  obtain ⟨t, hle, ht⟩ := (SatV3.submetrizableSpace_subtype D).exists_metrizable_le
  have hm : ∃ m : MetricSpace D, m.toUniformSpace.toTopologicalSpace = t :=
    ⟨@metrizableSpaceMetric D t ht, rfl⟩
  obtain ⟨m, rfl⟩ := hm
  have hr := @realcompactSpace_of_metrizable_of_belowMeasurable D
    m.toUniformSpace.toTopologicalSpace
    ht (BelowMeasurable.of_injective Subtype.val_injective hX)
  exact @realcompactSpace_of_continuous_injective_metric D _ D m hr _ id
    (@continuous_id_of_le D _ m.toUniformSpace.toTopologicalSpace hle) Function.injective_id

/-- Apply the paracompact realcompactness theorem to each subspace. -/
theorem para_real [HereditarilyParacompactSpace X] [T2Space X] [h : BelowMeasurable X] :
    HereditarilyRealcompactSpace X := by
  refine ⟨fun D ↦ ?_⟩
  have := HereditarilyParacompactSpace.out D
  exact realcompactSpace_of_paracompact_of_belowMeasurable
    (BelowMeasurable.of_injective Subtype.val_injective h)

private theorem graph [T35Space X] {M : Type u} [TopologicalSpace M] [MetrizableSpace M]
    {f : X → M} (hf : Continuous f) (hi : Function.Injective f) :
    IsClosedEmbedding (fun x ↦ (f x, realEvaluation x)) := by
  let e (x : X) := (f x, realEvaluation x)
  refine ⟨IsEmbedding.of_comp (hf.prodMk continuous_realEvaluation) continuous_snd
    isEmbedding_realEvaluation, isClosed_of_closure_subset ?_⟩
  rintro ⟨y, z⟩ hz
  have : NeBot (comap e (𝓝 (y, z))) := by
    apply comap_neBot
    intro U hU
    obtain ⟨_, hy, x, rfl⟩ := mem_closure_iff_nhds.mp hz U hU
    exact ⟨x, hy⟩
  let F := Ultrafilter.of (comap e (𝓝 (y, z)))
  have ht : Tendsto e (F : Filter X) (𝓝 (y, z)) := tendsto_iff_comap.mpr (Ultrafilter.of_le _)
  have he : Tendsto realEvaluation (F : Filter X) (𝓝 z) := ht.snd_nhds
  have hr : RealConvergent (F : Filter X) := fun g ↦ ⟨z g, tendsto_pi_nhds.mp he g⟩
  have htf : Tendsto f (F : Filter X) (𝓝 y) := ht.fst_nhds
  obtain ⟨x, rfl⟩ := hr.mem_range_of_tendsto hf htf
  refine ⟨x, Prod.ext rfl (funext fun g ↦ ?_)⟩
  have hg : Tendsto g (F : Filter X) (𝓝 (z g)) := tendsto_pi_nhds.mp he g
  obtain ⟨w, hw⟩ := hr.mem_range_of_tendsto (hf.prodMk g.continuous) (htf.prodMk_nhds hg)
  obtain rfl := hi (congrArg Prod.fst hw)
  exact congrArg Prod.snd hw

private theorem complete_graph [T35Space X] {M : Type u} [TopologicalSpace M] [MetrizableSpace M]
    {f : X → M} (hf : Continuous f) (hi : Function.Injective f) : DieudonneCompleteSpace X := by
  have : ParacompactSpace M := paracompactSpace_of_pseudoMetrizableSpace
  obtain ⟨u, he, hu⟩ := (SatC.dieudonneComplete_of_paracompact_t2 (X := M)).out
  cases he
  let := u
  have h := graph hf hi
  let e (x : X) := (f x, realEvaluation x)
  let v := UniformSpace.comap e inferInstance
  refine ⟨v, h.isEmbedding.eq_induced.symm, ?_⟩
  let := v
  have hv : IsUniformInducing e := ⟨rfl⟩
  exact hv.completeSpace h.isClosed_range.isComplete

/-- Adjoining an injective metric coordinate to real evaluation gives a closed embedding
into a product admitting a complete uniformity. -/
theorem submetric_dieudonne [hs : SubmetrizableSpace X] (h : CompletelyRegularSpace X ∧ T2Space X) :
    DieudonneCompleteSpace X := by
  obtain ⟨hr, ht⟩ := h
  have : T35Space X := ⟨⟩
  obtain ⟨t, hle, hm⟩ := hs.exists_metrizable_le
  exact @complete_graph X τ _ X t hm id (@continuous_id_of_le X τ t hle) Function.injective_id

omit τ in
private theorem indexed_small [h : BelowMeasurable X] (A : Set (Set X))
    (hn : ∀ a ∈ A, a.Nonempty) (hd : A.PairwiseDisjoint id) : BelowMeasurable A := by
  choose p hp using fun a : A ↦ hn _ a.property
  apply BelowMeasurable.of_injective (f := p) _ h
  intro a b he
  by_contra hne
  exact disjoint_left.mp (hd a.property b.property (fun e ↦ hne (Subtype.ext e)))
    (hp a) (he.symm ▸ hp b)

private theorem family_at [T2Space X] {x : X} (hx : ¬ IsOpen ({x} : Set X)) :
    ∃ A : Set (Set X), A.PairwiseDisjoint id ∧
      (∀ a ∈ A, IsOpen a ∧ a.Nonempty ∧ x ∉ closure a) ∧ x ∈ closure (⋃₀ A) := by
  obtain ⟨A, ha, hd, hm⟩ := Cardinals.exists_maximal_pairwiseDisjoint_subset
    {a : Set X | IsOpen a ∧ a.Nonempty ∧ x ∉ closure a}
  refine ⟨A, hd, fun _ h ↦ ha h, ?_⟩
  by_contra hn
  obtain ⟨y, hy, hyx⟩ := not_subset.mp (show ¬ (closure (⋃₀ A))ᶜ ⊆ {x} from
    fun hs ↦ hx ((subset_antisymm hs (singleton_subset_iff.mpr hn)) ▸
      isClosed_closure.isOpen_compl))
  obtain ⟨u, v, hu, hv, hyu, hxv, huv⟩ := t2_separation (show y ≠ x from hyx)
  let w := u ∩ (closure (⋃₀ A))ᶜ
  have hc : x ∉ closure w := fun he ↦ closure_minimal
    (show w ⊆ vᶜ from fun _ h ↦ disjoint_left.mp huv h.1)
    hv.isClosed_compl he hxv
  have hw : w ∈ A := hm _ ⟨hu.inter isClosed_closure.isOpen_compl, ⟨y, hyu, hy⟩, hc⟩
    fun a h ↦ disjoint_left.mpr fun _ hz hz' ↦ hz.2 (subset_closure ⟨a, h, hz'⟩)
  exact hy (subset_closure ⟨w, hw, hyu, hy⟩)

/-- A disjoint family accumulating at a nonisolated point would carry a free
countably complete ultrafilter. -/
theorem extremal_discrete [T2Space X] [ExtremallyDisconnected X] [PSpace X]
    [BelowMeasurable X] : DiscreteTopology X := by
  classical
  apply discreteTopology_iff_isOpen_singleton.mpr
  intro x
  by_contra hx
  obtain ⟨A, hd, ha, hc⟩ := family_at hx
  obtain ⟨F, hF, hl⟩ := mem_closure_iff_ultrafilter.mp hc
  obtain ⟨y, a, hy, -⟩ := Filter.nonempty_of_mem (show ⋃₀ A ∈ (F : Filter X) from hF)
  have : Nonempty A := ⟨⟨a, hy⟩⟩
  have hm (y : X) (hy : y ∈ ⋃₀ A) : ∃ a : A, y ∈ a.val := by
    obtain ⟨a, ha, hya⟩ := hy
    exact ⟨⟨a, ha⟩, hya⟩
  choose! p hp using hm
  let G := F.map p
  let V (s : Set A) := ⋃ i ∈ s, i.val
  have ho (s : Set A) : IsOpen (closure (V s)) :=
    ExtremallyDisconnected.open_closure _ (isOpen_biUnion fun i _ ↦ (ha _ i.property).1)
  have hg (s : Set A) (hs : s ∈ G) : x ∈ closure (V s) := by
    apply mem_closure_iff_ultrafilter.mpr
    refine ⟨F, ?_, hl⟩
    exact mem_of_superset (inter_mem hF (Ultrafilter.mem_map.mp hs)) fun z hz ↦
      mem_iUnion₂.mpr ⟨p z, hz.2, hp _ hz.1⟩
  have meet (S : Set (Set A)) (hs : S.Countable) (hm : ∀ s ∈ S, s ∈ G) :
      (⋂₀ S).Nonempty := by
    have := hs.to_subtype
    have hW : IsOpen (⋂ s : S, closure (V s)) :=
      PSpace.isOpen_of_isGδ _ (IsGδ.iInter fun s ↦ (ho s).isGδ)
    obtain ⟨z, hz, b, hb, hzb⟩ := mem_closure_iff_nhds.mp hc _
      (hW.mem_nhds (mem_iInter.mpr fun s ↦ hg _ (hm _ s.property)))
    refine ⟨⟨b, hb⟩, mem_sInter.mpr fun s hs ↦ ?_⟩
    obtain ⟨w, hw, hw'⟩ := mem_closure_iff_nhds.mp (mem_iInter.mp hz ⟨s, hs⟩) _
      ((ha b hb).1.mem_nhds hzb)
    obtain ⟨c, hcs, hwc⟩ := mem_iUnion₂.mp hw'
    have he : c = ⟨b, hb⟩ := Subtype.ext (by
      by_contra hn
      exact disjoint_left.mp (hd c.property hb hn) hwc hw)
    exact he ▸ hcs
  have ci : CountableInterFilter (G : Filter A) := by
    constructor
    intro S hs hm
    by_contra hn
    obtain ⟨b, hb⟩ := meet (insert (⋂₀ S)ᶜ S) (hs.insert _) (by
      rintro _ (rfl | h)
      · exact Ultrafilter.compl_mem_iff_notMem.mpr hn
      exact hm _ h)
    rw [sInter_insert] at hb
    exact hb.1 hb.2
  obtain ⟨b, hb⟩ := (indexed_small A (fun _ h ↦ (ha _ h).2.1) hd).out G ci
  exact (ha _ b.property).2.2 (by simpa only [V, biUnion_singleton] using hg _ hb)


private theorem small_uniformity {Y : Type*} [u : UniformSpace Y] {V : Set (Y × Y)}
    (hv : V ∈ uniformity Y) :
    ∃ v : UniformSpace Y, u.uniformity ≤ v.uniformity ∧ V ∈ v.uniformity ∧
      v.uniformity.IsCountablyGenerated := by
  let I := {s : Set (Y × Y) // s ∈ uniformity Y}
  have step (s : I) : ∃ t : I, t.val ⊆ s.val ∧ t.val ⊆ Prod.swap ⁻¹' s.val ∧
      SetRel.comp t.val t.val ⊆ s.val := by
    obtain ⟨t, ht, hs, hc⟩ := comp_symm_of_uniformity s.property
    have hsub : t ⊆ s.val := fun ⟨a,b⟩ h ↦ hc ⟨b, h, refl_mem_uniformity ht⟩
    exact ⟨⟨t, ht⟩, hsub, fun ⟨a,b⟩ h ↦ hsub (hs h), hc⟩
  choose next hle hsym hcomp using step
  let U : ℕ → I := Nat.rec ⟨V, hv⟩ (fun _ ↦ next)
  let B (n : ℕ) := (U n).val
  have ha : Antitone B := antitone_nat_of_succ_le fun n ↦ hle (U n)
  let b : FilterBasis (Y × Y) := ⟨range B, range_nonempty _, by
    rintro _ _ ⟨i,rfl⟩ ⟨j,rfl⟩
    exact ⟨_, mem_range_self (max i j), subset_inter (ha (le_max_left _ _))
      (ha (le_max_right _ _))⟩⟩
  let c := UniformSpace.Core.mkOfBasis b
    (by rintro _ ⟨i,rfl⟩ y; exact refl_mem_uniformity (U i).property)
    (by rintro _ ⟨i,rfl⟩; exact ⟨_, mem_range_self (i+1), hsym (U i)⟩)
    (by rintro _ ⟨i,rfl⟩; exact ⟨_, mem_range_self (i+1), hcomp (U i)⟩)
  have hb : b.filter.HasBasis (fun _ ↦ True) B := by
    apply hasBasis_iff.mpr
    intro W
    rw [b.hasBasis.mem_iff]
    exact ⟨by rintro ⟨_, ⟨i,rfl⟩, hi⟩; exact ⟨i, trivial, hi⟩,
      by rintro ⟨i, -, hi⟩; exact ⟨_, mem_range_self i, hi⟩⟩
  exact ⟨UniformSpace.ofCore c, hb.ge_iff.mpr (fun i _ ↦ (U i).property),
    hb.mem_iff.mpr ⟨0, trivial, Subset.rfl⟩, hb.isCountablyGenerated⟩

private theorem countable_cauchy {Y : Type*} [UniformSpace Y]
    [(uniformity Y).IsCountablyGenerated] [h : BelowMeasurable Y] {F : Filter Y}
    [F.NeBot] (hf : RealConvergent F) : Cauchy F := by
  have : (uniformity (SeparationQuotient Y)).IsCountablyGenerated := by
    rw [SeparationQuotient.uniformity_eq]
    infer_instance
  have : MetrizableSpace (SeparationQuotient Y) := UniformSpace.metrizableSpace
  have : RealcompactSpace (SeparationQuotient Y) :=
    realcompactSpace_of_metrizable_of_belowMeasurable
      (BelowMeasurable.of_injective (Function.injective_surjInv SeparationQuotient.surjective_mk) h)
  obtain ⟨_, ht⟩ := hf.exists_tendsto_of_realcompactSpace SeparationQuotient.continuous_mk
  have hu : IsUniformInducing (SeparationQuotient.mk : Y → _) :=
    ⟨SeparationQuotient.comap_mk_uniformity⟩
  exact hu.cauchy_map_iff.mp ht.cauchy_map

private theorem map_real {Y Z : Type*} [UniformSpace Y] [UniformSpace Z] {F : Filter Y}
    (h : RealConvergent F) {f : Y → Z} (hf : UniformContinuous f) :
    RealConvergent (F.map f) := fun g ↦ h ⟨g ∘ f, g.continuous.comp hf.continuous⟩

private theorem uniform_real {Y : Type*} [u : UniformSpace Y] [CompleteSpace Y] [T0Space Y]
    [h : BelowMeasurable Y] : RealcompactSpace Y := by
  have : T35Space Y := ⟨⟩
  refine RealcompactSpace.of_real_ultrafilters fun F hf ↦ ?_
  apply cauchy_iff_exists_le_nhds.mp
  refine cauchy_iff.mpr ⟨inferInstance, fun V hv ↦ ?_⟩
  obtain ⟨v, hle, hm, hg⟩ := small_uniformity hv
  have hu : @UniformContinuous Y Y u v id := by
    change Tendsto id u.uniformity v.uniformity
    exact tendsto_id.mono_right hle
  have hr : @RealConvergent Y v.toTopologicalSpace (F : Filter Y) :=
    @map_real Y Y u v _ hf id hu
  exact (@cauchy_iff Y v (F : Filter Y) |>.mp
    (@countable_cauchy Y v hg h _ _ hr)).2 _ hm

/-- A complete uniformity detects realcompactness below every measurable cardinal. -/
theorem real_of_complete [T0Space X] [BelowMeasurable X] [h : DieudonneCompleteSpace X] :
    RealcompactSpace X := by
  obtain ⟨u, he, hu⟩ := h.out
  cases he
  let := u
  exact uniform_real

private theorem near_countable {ι : Type*} [Countable ι] {p : C(X, ℝ) → ℝ}
    (hp : p ∈ closure (range realEvaluation)) (A : ι → Set X) (ha : ∀ x, ∃ i, x ∈ A i) :
    ∃ i, p ∈ closure (realEvaluation '' A i) := by
  by_contra! hn
  choose g hg hz ho using fun i ↦ CompletelyRegularSpace.completely_regular_isOpen p
    _ isClosed_closure.isOpen_compl (hn i)
  obtain ⟨F, hf⟩ := exists_real_ultrafilter_of_mem_evaluation_closure hp
  have hr : RealConvergent (F : Filter X) := fun f ↦ ⟨p f, tendsto_pi_nhds.mp hf f⟩
  let f (x : X) (i : ι) := (g i (realEvaluation x) : ℝ)
  have hfc : Continuous f := continuous_pi fun i ↦
    continuous_subtypeVal.comp ((hg i).comp continuous_realEvaluation)
  have ht : Tendsto f (F : Filter X) (𝓝 (fun i ↦ (g i p : ℝ))) :=
    tendsto_pi_nhds.mpr fun i ↦ ((continuous_subtypeVal.comp (hg i)).tendsto p).comp hf
  obtain ⟨x, hx⟩ := hr.mem_range_of_tendsto hfc ht
  obtain ⟨i, hi⟩ := ha x
  have h1 := ho i (show realEvaluation x ∈ ((closure (realEvaluation '' A i))ᶜ)ᶜ from
    not_not.mpr (subset_closure (mem_image_of_mem _ hi)))
  have he : g i (realEvaluation x) = g i p := Subtype.ext (congrFun hx i)
  exact one_ne_zero (h1.symm.trans (he.trans (hz i)))

private def low (V : Set (Set X)) (k : ℕ) : Set X :=
  {x | ∀ s : Finset (Set X), (∀ v ∈ s, v ∈ V ∧ x ∈ v) → s.card ≤ k}

private theorem low_closed {V : Set (Set X)} (ho : ∀ v ∈ V, IsOpen v) (k : ℕ) :
    IsClosed (low V k) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  change ¬ ∀ s : Finset (Set X), (∀ v ∈ s, v ∈ V ∧ x ∈ v) → s.card ≤ k at hx
  push Not at hx
  obtain ⟨s, hs, hgt⟩ := hx
  have hm : (⋂ v ∈ s, v) ∈ 𝓝 x := (isOpen_biInter_finset fun v hv ↦
    ho _ (hs v hv).1).mem_nhds (mem_iInter₂.mpr fun v hv ↦ (hs v hv).2)
  exact mem_of_superset hm fun y hy h ↦ hgt.not_ge
    (h s fun v hv ↦ ⟨(hs v hv).1, mem_iInter₂.mp hy v hv⟩)

private theorem exact_level {V : Set (Set X)} (ho : ∀ v ∈ V, IsOpen v)
    {k : ℕ} {H : Set X} (h : H ⊆ low V (k + 1)) (hn : ∀ x ∈ H, x ∉ low V k) :
    IsLocallyConstant (fun x : H ↦ {v ∈ V | x.val ∈ v}) := by
  classical
  rw [IsLocallyConstant.iff_isOpen_fiber]
  intro W
  rw [isOpen_iff_mem_nhds]
  intro x hx
  have he := hn x x.property
  change ¬ ∀ s : Finset (Set X), (∀ v ∈ s, v ∈ V ∧ x.val ∈ v) → s.card ≤ k at he
  push Not at he
  obtain ⟨s, hs, hgt⟩ := he
  have hs' (y : H) (hy : ∀ v ∈ s, y.val ∈ v) : {v ∈ V | y.val ∈ v} = ↑s := by
    ext v
    refine ⟨fun hv ↦ ?_, fun hv ↦ ⟨(hs v hv).1, hy v hv⟩⟩
    by_contra hne
    have hle := h y.property (insert v s) (by
      intro w hw
      rcases Finset.mem_insert.mp hw with rfl | h'
      · exact hv
      exact ⟨(hs _ h').1, hy _ h'⟩)
    rw [Finset.card_insert_of_notMem hne] at hle
    omega
  have hm : (⋂ v ∈ s, v) ∈ 𝓝 x.val := (isOpen_biInter_finset fun v hv ↦
    ho _ (hs v hv).1).mem_nhds (mem_iInter₂.mpr fun v hv ↦ (hs v hv).2)
  refine mem_of_superset (continuous_subtypeVal.continuousAt.preimage_mem_nhds hm) fun y hy ↦ ?_
  exact (hs' y (mem_iInter₂.mp hy)).trans ((hs' x (fun _ h ↦ (hs _ h).2)).symm.trans hx)

private theorem large_fiber {Y : Type*} (hy : BelowMeasurable Y) {f : X → Y}
    (hc : IsLocallyConstant f) {F : Filter X} [F.NeBot] (hf : RealConvergent F) :
    ∃ y, {x | f x = y} ∈ F := by
  let : TopologicalSpace Y := ⊥
  have : DiscreteTopology Y := ⟨rfl⟩
  have : RealcompactSpace Y := realcompactSpace_iff_belowMeasurable_of_discrete.mpr hy
  obtain ⟨y, ht⟩ := hf.exists_tendsto_of_realcompactSpace hc.continuous
  exact ⟨y, ht (isOpen_discrete _ |>.mem_nhds (mem_singleton y))⟩

private theorem near_member [NormalSpace X] [hb : BelowMeasurable X]
    {p : C(X, ℝ) → ℝ} {V : Set (Set X)} (ho : ∀ v ∈ V, IsOpen v)
    (hv : ⋃₀ V = Set.univ) (hn : ∃ k, p ∈ closure (realEvaluation '' low V k)) :
    ∃ v ∈ V, p ∈ closure (realEvaluation '' v) := by
  classical
  have hz : low V 0 = ∅ := by
    apply eq_empty_of_forall_notMem
    intro x hx
    obtain ⟨v, h, h'⟩ := mem_sUnion.mp (hv.symm ▸ mem_univ x)
    have he := hx {v} (by simpa using And.intro h h')
    simp at he
  have hp := Nat.find_spec hn
  have hm := fun k (h : k < Nat.find hn) ↦ Nat.find_min hn h
  generalize Nat.find hn = n at hm hp
  cases n with
  | zero => simp [hz] at hp
  | succ k =>
    obtain ⟨K, hk, hcl, hsub⟩ := exists_mem_nhds_isClosed_subset
      (isClosed_closure.isOpen_compl.mem_nhds (hm k (Nat.lt_succ_self k)))
    let H := low V (k + 1) ∩ realEvaluation ⁻¹' K
    have hh : IsClosed H := (low_closed ho _).inter (hcl.preimage continuous_realEvaluation)
    have hne : ∀ x ∈ H, x ∉ low V k := fun x hx he ↦
      hsub hx.2 (subset_closure (mem_image_of_mem _ he))
    let e (x : H) := realEvaluation x.val
    have : NeBot (comap e (𝓝 p)) := by
      apply comap_neBot
      intro W hw
      obtain ⟨_, ⟨hw', hk'⟩, x, hx, rfl⟩ := mem_closure_iff_nhds.mp hp _ (inter_mem hw hk)
      exact ⟨⟨x, hx, hk'⟩, hw'⟩
    let F := comap e (𝓝 p)
    have ht : Tendsto e F (𝓝 p) := tendsto_comap
    have hr : RealConvergent F := by
      intro f
      obtain ⟨g, rfl⟩ := ContinuousMap.exists_restrict_eq hh f
      exact ⟨p g, tendsto_pi_nhds.mp ht g⟩
    obtain ⟨S, hs⟩ := large_fiber hb.powerset.powerset (exact_level ho inter_subset_left hne) hr
    obtain ⟨x, hx⟩ := Filter.nonempty_of_mem hs
    obtain ⟨v, h, h'⟩ := mem_sUnion.mp (hv.symm ▸ mem_univ x.val)
    have hm : v ∈ S := (show {w ∈ V | x.val ∈ w} = S from hx) ▸ And.intro h h'
    refine ⟨v, h, mem_closure_iff_nhds.mpr fun W hw ↦ ?_⟩
    obtain ⟨y, hy, hy'⟩ := Filter.nonempty_of_mem (inter_mem hs (ht hw))
    have he : {w ∈ V | y.val ∈ w} = S := hy
    exact ⟨_, hy', y.val, (show v ∈ {w ∈ V | y.val ∈ w} by rwa [he]).2, rfl⟩

/-- Finite multiplicity in one refinement gives a locally constant membership
pattern on a closed set approaching the prescribed evaluation limit. -/
theorem real_of_submeta (h : NormalSpace X ∧ T2Space X) [hs : SubmetacompactSpace X]
    [BelowMeasurable X] : RealcompactSpace X := by
  classical
  obtain ⟨hn, ht⟩ := h
  have : T4Space X := ⟨⟩
  refine ⟨⟨isEmbedding_realEvaluation, isClosed_of_closure_subset ?_⟩⟩
  intro p hp
  by_contra he
  let U := {u : Set X | IsOpen u ∧ p ∉ closure (realEvaluation '' u)}
  have hc : ⋃₀ U = Set.univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨u, v, hu, hv, hx, hy, hd⟩ := t2_separation
      (show realEvaluation x ≠ p from fun e ↦ he ⟨x, e⟩)
    refine ⟨_, ⟨hu.preimage continuous_realEvaluation, fun hh ↦ ?_⟩, hx⟩
    exact closure_minimal ((image_preimage_subset _ _).trans
      (show u ⊆ vᶜ from fun _ h ↦ disjoint_left.mp hd h)) hv.isClosed_compl hh hy
  obtain ⟨V, hv, hfin⟩ := hs.refineCover U (fun _ h ↦ h.1) hc
  obtain ⟨⟨n,k⟩, hnk⟩ := near_countable hp (fun i : ℕ × ℕ ↦ low (V i.1) i.2) (by
    intro x
    obtain ⟨n, h⟩ := hfin x
    exact ⟨(n, h.toFinset.card), fun s hs ↦ Finset.card_le_card
      (fun v hv ↦ h.mem_toFinset.mpr (hs v hv))⟩)
  obtain ⟨v, hv', hp'⟩ := near_member (hv n).isOpen (hv n).cover ⟨k, hnk⟩
  obtain ⟨u, hu, hs⟩ := (hv n).refines v hv'
  exact hu.2 (closure_mono (image_mono hs) hp')

end TopologyByExample.PiReal4
