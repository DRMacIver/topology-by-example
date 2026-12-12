/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CozeroComplements
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.Telophase
public import TopologyByExample.Spaces.ModifiedTelophase
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.OmegaOnePlusOneDoubledEndpoint
public import TopologyByExample.Spaces.OmegaOnePlusOnePlusReverseOmega
public import TopologyByExample.Spaces.OpcArensFort
public import TopologyByExample.Spaces.TwoLimitLattice
public import TopologyByExample.Spaces.MysiorPlane
public import TopologyByExample.Spaces.MichaelLine
public import TopologyByExample.Spaces.ModifiedFort
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.LongCircle
public import TopologyByExample.Spaces.LongLine
public import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.LexicographicHilbertCube
public import TopologyByExample.Spaces.DeletedTychonoffPlank
import Mathlib.Topology.Algebra.Module.Cardinality
import Mathlib.Topology.Order.Separable
import all TopologyByExample.Theorems.CozeroComplements

/-!
# Cozero complementation in examples

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology Set Filter TopologicalSpace Function OnePoint

namespace TopologyByExample.CozeroMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem along {g : Y → X} (hg : Continuous g) (hd : DenseRange g)
    (h : ∀ U : Set Y, IsCozero U → ∃ V : Set X, IsCozero V ∧
      Disjoint U (g ⁻¹' V) ∧ Dense (U ∪ g ⁻¹' V)) : CozeroComplementedSpace X := by
  constructor
  intro A ha
  obtain ⟨V, hv, he, ht⟩ := h _ (ha.preimage hg)
  refine ⟨V, hv, disjoint_iff_inter_eq_empty.mpr (eq_empty_of_forall_notMem fun x hx ↦ ?_), ?_⟩
  · obtain ⟨_, ho, ⟨a, rfl⟩⟩ := dense_iff_inter_open.mp hd _ (ha.isOpen.inter hv.isOpen) ⟨x, hx⟩
    exact disjoint_left.mp he (show a ∈ g ⁻¹' A from ho.1) ho.2
  · intro x
    refine closure_minimal (range_subset_iff.mpr fun y ↦ ?_) isClosed_closure (hd x)
    exact (closure_mono (image_preimage_subset g (A ∪ V)))
      (image_closure_subset_closure_image hg ⟨y, ht y, rfl⟩)

private theorem section_of {g : Y → X} {f : X → Y} (hg : Continuous g) (hd : DenseRange g)
    (hf : Continuous f) (he : LeftInverse f g) (hc : CozeroComplementedSpace Y) :
    CozeroComplementedSpace X := by
  apply along hg hd
  intro U hu
  obtain ⟨V, hv, he', ht⟩ := hc.out _ hu
  refine ⟨_, hv.preimage hf, ?_⟩
  rw [← preimage_comp, he.id, preimage_id]
  exact ⟨he', ht⟩

/-- Splitting one non-isolated point preserves cozero complementation. -/
theorem origins [T1Space Y] {p : Y} {I : Type*} [Nonempty I] [(𝓝[≠] p).NeBot]
    (hc : CozeroComplementedSpace Y) : CozeroComplementedSpace (WithOrigins Y p I) :=
  section_of (WithOrigins.continuous_chart (Classical.arbitrary I))
    (WithOrigins.denseRange_chart _) WithOrigins.continuous_proj (fun _ ↦ rfl) hc


/-- Lines with any nonempty set of origins. -/
theorem lines {I : Type*} [Nonempty I] : CozeroComplementedSpace (LineWithOrigins I) :=
  origins perfectlyNormal_cozeroComplemented

/-- The telophase space. -/
theorem telo : CozeroComplementedSpace Telophase :=
  origins perfectlyNormal_cozeroComplemented

/-- Circle with doubled origin. -/
theorem circle : CozeroComplementedSpace CircleTwoOrigins :=
  origins perfectlyNormal_cozeroComplemented

open EverywhereDoubledLine in
/-- The lower copy is a dense section. -/
theorem doubled : CozeroComplementedSpace EverywhereDoubledLine :=
  section_of continuous_lower dense_range_lower continuous_coord (fun _ ↦ rfl)
    perfectlyNormal_cozeroComplemented

private theorem via_open {Z : Type*} [TopologicalSpace Z] [PerfectlyNormalSpace Z]
    {g : Y → X} {f : X → Z} (hg : Continuous g) (hd : DenseRange g) (hf : Continuous f)
    (ho : IsOpenEmbedding (f ∘ g)) : CozeroComplementedSpace X := by
  apply along hg hd
  intro U hu
  let V := (closure U)ᶜ
  have hv : IsCozero ((f ∘ g) '' V) :=
    isZeroSet_of_closed_perfectlyNormal
      (ho.isOpenMap _ isClosed_closure.isOpen_compl).isClosed_compl
  refine ⟨_, hv.preimage hf, ?_⟩
  rw [← preimage_comp, preimage_image_eq _ ho.injective]
  refine ⟨disjoint_left.mpr fun _ ha hb ↦ hb (subset_closure ha), fun x ↦ ?_⟩
  rw [closure_union]
  exact (em (x ∈ closure U)).imp_right fun hx ↦ subset_closure hx

open ModifiedTelophase in
/-- The finite part is dense and projects openly onto a half-line. -/
theorem modifiedTelo : CozeroComplementedSpace ModifiedTelophase :=
  via_open continuous_emb dense_range_emb continuous_coord ENNReal.isOpenEmbedding_coe

private theorem dense_iso (hs : ScatteredSpace X) : Dense {x : X | IsOpen ({x} : Set X)} := by
  refine dense_iff_inter_open.mpr fun s ho hn ↦ ?_
  obtain ⟨x, hx, U, hu, ht⟩ := scatteredSpace_iff_exists_isolated.mp hs s hn
  exact ⟨x, hx, isOpen_iff_mem_nhds.mpr (by
    rintro _ rfl
    exact mem_of_superset (inter_mem hu (ho.mem_nhds hx)) ht)⟩

private theorem isolated [T1Space X] {D : Set X} (hd : D.Countable)
    (hi : ∀ x ∈ D, IsOpen ({x} : Set X)) : IsCozero D := by
  simpa using isCozero_sUnion (hd.image (fun x ↦ ({x} : Set X))) (by
    rintro _ ⟨x, hx, rfl⟩
    exact clopen_zero (IsClopen.compl ⟨isClosed_singleton, hi x hx⟩))

private theorem scattered [T1Space X] [Countable X] (hs : ScatteredSpace X) :
    CozeroComplementedSpace X := by
  constructor
  intro U _
  refine ⟨_, isolated (to_countable ({x : X | IsOpen ({x} : Set X)} \ U)) (fun _ h ↦ h.1),
    disjoint_left.mpr fun _ hu hv ↦ hv.2 hu, (dense_iso hs).mono ?_⟩
  exact fun x hx ↦ (em (x ∈ U)).imp_right fun h ↦ ⟨hx, h⟩

/-- Countable scattered lattice. -/
theorem lattice : CozeroComplementedSpace TwoLimitLattice :=
  scattered TwoLimitLattice.scatteredSpace


/-- A dense set of countably many isolated points suffices. -/
theorem opc : CozeroComplementedSpace (OnePoint ArensFort) := by
  have : NoncompactSpace ArensFort := ⟨fun h ↦ ArensFort.not_compactSpace ⟨h⟩⟩
  let D := OnePoint.some '' {x : ArensFort | IsOpen ({x} : Set ArensFort)}
  have hd : Dense D := fun x ↦ by
    refine closure_minimal (range_subset_iff.mpr fun y ↦ ?_) isClosed_closure
      (OnePoint.denseRange_coe x)
    exact image_closure_subset_closure_image OnePoint.continuous_coe
      ⟨y, dense_iso ArensFort.scatteredSpace y, rfl⟩
  constructor
  intro U _
  refine ⟨_, isolated (((to_countable _).image OnePoint.some : D.Countable).mono
    (sdiff_subset (t := U))) ?_, disjoint_left.mpr fun _ hu hv ↦ hv.2 hu,
    hd.mono fun x hx ↦ (em (x ∈ U)).imp_right fun h ↦ ⟨hx, h⟩⟩
  rintro _ ⟨⟨x, hx, rfl⟩, _⟩
  simpa using OnePoint.isOpenEmbedding_coe.isOpenMap {x} hx

open MysiorPlane in
/-- Every subset off the axis is a countable union of clopen sets. -/
theorem mysior : CozeroComplementedSpace MysiorPlane := by
  have hd : Dense {x : MysiorPlane | vertical x ≠ 0} := by
    refine (dense_iso inferInstance).mono fun x hx he ↦ ?_
    rw [eq_axis_of_vertical_eq_zero he] at hx
    obtain ⟨ε, hε, hs⟩ := (hasBasis_axis _).mem_iff.mp
      ((show IsOpen _ from hx).mem_nhds rfl)
    have ht := hs (show point (horizontal x) (ε / 2) ∈ basic _ ε from
      Or.inl ⟨rfl, by change |ε / 2| < ε; rw [abs_of_pos (by positivity)]; linarith⟩)
    have := congrArg vertical (mem_singleton_iff.mp ht)
    change ε / 2 = 0 at this
    linarith
  constructor
  intro U _
  let D := {x : MysiorPlane | vertical x ≠ 0} \ U
  let S (n : ℕ) := {x ∈ D | 1 / ((n : ℝ) + 1) ≤ |vertical x|}
  refine ⟨D, ?_, disjoint_left.mpr fun _ hu hv ↦ hv.2 hu,
    hd.mono fun x hx ↦ (em (x ∈ U)).imp_right fun h ↦ ⟨hx, h⟩⟩
  have he : D = ⋃₀ range S := by
    ext x
    simp only [sUnion_range, mem_iUnion, S, mem_ofPred_eq]
    exact ⟨fun h ↦ (exists_nat_one_div_lt (abs_pos.mpr h.1)).imp fun _ hn ↦
      ⟨h, hn.le⟩, fun ⟨_, h, _⟩ ↦ h⟩
  rw [he]
  apply isCozero_sUnion (countable_range _)
  rintro _ ⟨n, rfl⟩
  apply clopen_zero
  apply IsClopen.compl
  exact ⟨isClosed_of_vertical_bound (show 0 < 1 / ((n : ℝ) + 1) by positivity)
    fun _ hx ↦ hx.2, isOpen_iff_mem_nhds.mpr fun x hx ↦ mem_of_superset
      ((isOpen_singleton hx.1.1).mem_nhds rfl) (singleton_subset_iff.mpr hx)⟩


open TopologyByExample.KTopology in
/-- Away from zero the ordinary topology suffices. -/
theorem kLine : CozeroComplementedSpace KTopology := by
  let g : ({0}ᶜ : Set ℝ) → KTopology := fun x ↦ toReal.symm x
  have hg : Continuous g := continuous_iff_continuousAt.mpr fun x ↦
    (continuousAt_toReal_symm x.property).comp continuous_subtypeVal.continuousAt
  refine via_open hg ?_ continuous_toReal isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal
  refine dense_iff_inter_open.mpr fun s ho hn ↦ ?_
  obtain ⟨U, hu, B, hb, rfl⟩ := isOpen_iff.mp ho
  obtain ⟨x, hx, hk⟩ := dense_iff_inter_open.mp
    ((countable_kSet.insert 0).dense_compl ℝ) U hu
    ⟨_, hn.choose_spec.1⟩
  exact ⟨toReal.symm x, ⟨hx, fun h ↦ hk (.inr (hb h))⟩, ⟨⟨x, fun he ↦ hk (.inl he)⟩, rfl⟩⟩

private theorem gdelta {U : Set X} (h : IsCozero U) : IsGδ Uᶜ := by
  obtain ⟨f, hf, he⟩ := h
  rw [← he]
  exact isClosed_singleton.isGδ.preimage hf

private theorem union {U V : Set X} (hu : IsCozero U) (hv : IsCozero V) :
    IsCozero (U ∪ V) := by
  unfold IsCozero
  rw [compl_union]
  exact ZeroSets.IsZeroSet.inter hu hv

private theorem closed_cover {U : Set X} (h : IsCozero U) :
    ∃ S : Set (Set X), S.Countable ∧ (∀ s ∈ S, IsClosed s) ∧ ⋃₀ S = U := by
  obtain ⟨T, ho, hc, he⟩ := gdelta h
  refine ⟨compl '' T, hc.image _, ?_, ?_⟩
  · rintro _ ⟨t, ht, rfl⟩
    exact (ho t ht).isClosed_compl
  · rw [← compl_sInter, ← he, compl_compl]

private theorem miss {U V : Set X} {p : X} (h : Disjoint U V) (hv : IsCozero V)
    (hp : p ∈ closure U) : p ∉ V := by
  intro h'
  obtain ⟨x, hx, he⟩ := mem_closure_iff.mp hp V hv.isOpen h'
  exact disjoint_left.mp h he hx

open MichaelLine in
/-- A countable family of isolated irrationals accumulating at every rational. -/
theorem michael : ¬CozeroComplementedSpace MichaelLine := by
  intro h
  obtain ⟨D, hi, hc, hd⟩ :=
    (IsSeparable.of_separableSpace {x | Irrational x}).exists_countable_dense_subset
  let U := toReal.symm '' D
  have hu : IsCozero U := by
    apply isolated (hc.image _)
    rintro _ ⟨x, hx, rfl⟩
    exact isOpen_singleton (hi hx)
  obtain ⟨V, hv, he, ht⟩ := h.out U hu
  apply not_isGδ_rationals
  convert gdelta (union hu hv) using 1
  ext x
  constructor
  · intro hx
    have ha : x ∈ closure U := by
      refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
      obtain ⟨T, ht, hT⟩ := (mem_nhds_of_not_irrational hx).mp hw
      obtain ⟨y, hy, hyD⟩ := mem_closure_iff_nhds.mp
        (closure_minimal hd isClosed_closure (dense_irrational (toReal x))) T ht
      exact ⟨_, hT (show toReal.symm y ∈ _ from hy), ⟨y, hyD, rfl⟩⟩
    exact fun hmem ↦ hmem.elim (by rintro ⟨y, hy, rfl⟩; exact hx (hi hy)) (miss he hv ha)
  · intro hx hi'
    obtain ⟨_, rfl, hm⟩ := mem_closure_iff.mp (ht x) _ (isOpen_singleton hi') rfl
    exact hx hm


private theorem fort_like {ι : Type*} [Uncountable ι] [T1Space X] {e : ι → X} {p : X}
    (hi : ∀ x, IsOpen {e x}) (hne : ∀ x, e x ≠ p) (ht : Tendsto e cofinite (𝓝 p)) :
    ¬CozeroComplementedSpace X := by
  intro h
  let f := Infinite.natEmbedding ι
  let U := range (e ∘ f)
  have hu : IsCozero U := by
    apply isolated (countable_range _)
    rintro _ ⟨n, rfl⟩
    exact hi _
  have hp : p ∈ closure U := mem_closure_of_tendsto (ht.comp f.injective.tendsto_cofinite)
    (Eventually.of_forall fun n ↦ mem_range_self n)
  obtain ⟨V, hv, he, hd⟩ := h.out U hu
  obtain ⟨S, hc, hs, hS⟩ := closed_cover (union hu hv)
  have hmiss : p ∉ ⋃₀ S := by
    rw [hS]
    exact fun hm ↦ hm.elim (by rintro ⟨n, hn⟩; exact hne _ hn) (miss he hv hp)
  have hct : (⋃ s ∈ S, e ⁻¹' s).Countable := by
    refine hc.biUnion fun s h ↦ ?_
    have h' : sᶜ ∈ 𝓝 p := (hs s h).isOpen_compl.mem_nhds fun hx ↦
      hmiss (subset_sUnion_of_mem h hx)
    simpa using (mem_cofinite.mp (ht h')).countable
  apply (not_countable_univ (α := ι))
  refine hct.mono fun x _ ↦ ?_
  obtain ⟨_, rfl, hx⟩ := mem_closure_iff.mp (hd (e x)) _ (hi x) rfl
  rw [← hS] at hx
  obtain ⟨s, h, he⟩ := mem_sUnion.mp hx
  exact mem_iUnion₂.mpr ⟨s, h, he⟩

private theorem fort_map [DiscreteTopology Y] [Uncountable Y] [T1Space X]
    {f : OnePoint Y → X} (hf : IsOpenEmbedding f) : ¬CozeroComplementedSpace X := by
  apply fort_like (e := fun y : Y ↦ f y) (p := f ∞)
  · intro y
    simpa using (hf.comp OnePoint.isOpenEmbedding_coe).isOpenMap _ (isOpen_discrete ({y} : Set Y))
  · exact fun y ↦ hf.injective.ne (OnePoint.coe_ne_infty y)
  · have ht := OnePoint.tendsto_coe_infty (X := Y)
    rw [coclosedCompact_eq_cocompact, cocompact_eq_cofinite] at ht
    exact hf.continuous.continuousAt.tendsto.comp ht

/-- Uncountable Fort spaces. -/
theorem fort [DiscreteTopology X] [Uncountable X] :
    ¬CozeroComplementedSpace (OnePoint X) :=
  fort_map IsOpenEmbedding.id

/-- The modified Fort has cofinite neighbourhoods at either special point. -/
theorem modified : ¬CozeroComplementedSpace (ModifiedFort ℝ) :=
  fort_like ModifiedFort.isOpen_singleton_some (fun x ↦ ModifiedFort.some_ne_infty x false)
    fun _ h ↦ mem_cofinite.mpr (ModifiedFort.mem_nhds_infty_iff.mp h).2

/-- An open Fort row in the Thomas plank. -/
theorem thomas : ¬CozeroComplementedSpace ThomasPlank :=
  fort_map (ThomasPlank.isOpenEmbedding_mkNat 0)


private theorem separate [NormalSpace X] {A B : Set X} (ha : IsClosed A) (hb : IsClosed B)
    (hd : Disjoint A B) : ∃ V : Set X, IsCozero V ∧ Disjoint A V ∧ B ⊆ V := by
  obtain ⟨f, h0, h1, _⟩ := exists_continuous_zero_one_of_isClosed ha hb hd
  exact ⟨_, cozero_ne f, disjoint_left.mpr fun _ h k ↦ k (h0 h),
    fun x h ↦ (show f x = 1 from h1 h).trans_ne one_ne_zero⟩

private theorem cover [NormalSpace X] [T1Space X] {D W : Set X}
    (hc : D.Countable) (ho : IsOpen W) (hs : D ⊆ W) :
    ∃ V : Set X, IsCozero V ∧ V ⊆ W ∧ D ⊆ V := by
  choose V hv hdisj hsub using fun x : D ↦ separate ho.isClosed_compl
    (isClosed_singleton (x := x.val)) (disjoint_singleton_right.mpr (not_not.mpr (hs x.property)))
  have := hc.to_subtype
  refine ⟨_, isCozero_sUnion (countable_range V) (forall_mem_range.mpr hv), ?_, ?_⟩
  · refine sUnion_subset fun s h ↦ ?_
    obtain ⟨x, rfl⟩ := h
    exact fun y hy ↦ by_contra fun h ↦ disjoint_left.mp (hdisj x) h hy
  · exact fun x hx ↦ subset_sUnion_of_mem (mem_range_self (f := V) ⟨x, hx⟩)
      (hsub ⟨x, hx⟩ rfl)

private theorem finish [NormalSpace X] [T1Space X] {U V D : Set X} (hv : IsCozero V)
    (he : Disjoint U V) (hc : D.Countable) (hd : Dense ((U ∪ V) ∪ D)) :
    ∃ W : Set X, IsCozero W ∧ Disjoint U W ∧ Dense (U ∪ W) := by
  obtain ⟨B, hb, hs, ht⟩ := cover (hc.mono (inter_subset_left (t := (closure U)ᶜ)))
    isClosed_closure.isOpen_compl inter_subset_right
  refine ⟨_, union hv hb, disjoint_union_right.mpr ⟨he, disjoint_left.mpr fun _ hu hx ↦
    hs hx (subset_closure hu)⟩, fun x ↦ ?_⟩
  refine closure_minimal ?_ isClosed_closure (hd x)
  rintro y ((hu | hv) | hy)
  · exact subset_closure (.inl hu)
  · exact subset_closure (.inr (.inl hv))
  · by_cases hy' : y ∈ closure U
    · exact closure_mono subset_union_left hy'
    exact subset_closure (.inr (.inr (ht ⟨hy, hy'⟩)))

section Ordered

variable {A : Type*} [LinearOrder A]
  (hb : ∀ s : Set A, s.Countable → BddAbove s)

include hb in
private theorem bounded {U : Set X} (hu : IsCozero U) (e : A → X)
    (h : ∀ K : Set X, IsClosed K → K ⊆ U → BddAbove (e ⁻¹' K)) :
    BddAbove (e ⁻¹' U) := by
  obtain ⟨S, hc, hs, hS⟩ := closed_cover hu
  choose b hbound using fun s : S ↦ h s (hs _ s.property)
    (hS ▸ subset_sUnion_of_mem s.property)
  have := hc.to_subtype
  obtain ⟨a, ha⟩ := hb _ (countable_range b)
  refine ⟨a, fun x hx ↦ ?_⟩
  obtain ⟨s, h, hy⟩ := mem_sUnion.mp (hS.symm ▸ (show e x ∈ U from hx))
  exact (hbound ⟨s, h⟩ hy).trans (ha (mem_range_self _))


private theorem disjoint_bounded [ConditionallyCompleteLinearOrder Y] [OrderTopology Y]
    [Nonempty Y] (hb : ∀ s : Set Y, s.Countable → BddAbove s)
    {U V : Set Y} (hu : IsClosed U) (hv : IsClosed V) (he : Disjoint U V)
    (h : ¬BddAbove V) : BddAbove U := by
  by_contra h'
  choose f hf hlf using not_bddAbove_iff.mp h'
  choose g hg hlg using not_bddAbove_iff.mp h
  let a : ℕ → Y := Nat.rec (f (Classical.arbitrary Y)) (fun _ t ↦ f (g t))
  have ha : range a ⊆ U := by
    rintro _ ⟨_ | n, rfl⟩ <;> apply hf
  have hc := isLUB_csSup (range_nonempty a) (hb _ (countable_range a))
  have hd : IsLUB (range (g ∘ a)) (sSup (range a)) := by
    constructor
    · rintro _ ⟨n, rfl⟩
      exact (hlf (g (a n))).le.trans (hc.1 (mem_range_self (n + 1)))
    · intro b h
      refine hc.2 ?_
      rintro _ ⟨n, rfl⟩
      exact (hlg (a n)).le.trans (h (mem_range_self n))
  exact disjoint_left.mp he
    (closure_minimal ha hu (hc.mem_closure (range_nonempty _)))
    (closure_minimal (range_subset_iff.mpr fun n ↦ hg (a n)) hv
      (hd.mem_closure (range_nonempty _)))

private theorem tail [ConditionallyCompleteLinearOrder Y] [OrderTopology Y] [Nonempty Y]
    [NoMaxOrder Y] (hb : ∀ s : Set Y, s.Countable → BddAbove s)
    {U : Set Y} (hu : IsCozero U) :
    ∃ (V : Set Y) (b : Y), IsCozero V ∧ Disjoint U V ∧ Ici b ⊆ U ∪ V := by
  by_cases h : BddAbove Uᶜ
  · obtain ⟨a, ha⟩ := h
    obtain ⟨b, hab⟩ := exists_gt a
    exact ⟨∅, b, clopen_zero isClopen_empty.compl, disjoint_empty _, fun x hx ↦
      .inl (by_contra fun h ↦ hab.not_ge (le_trans hx (ha h)))⟩
  have ht : BddAbove U := bounded hb hu id fun K hk hs ↦
    disjoint_bounded hb hk hu.isOpen.isClosed_compl
      (disjoint_left.mpr fun _ hx hy ↦ hy (hs hx)) h
  obtain ⟨a, ha⟩ := ht
  obtain ⟨b, hab⟩ := exists_gt a
  obtain ⟨V, hv, he, hs⟩ := separate (isClosed_Iic (a := a)) (isClosed_Ici (a := b))
    (disjoint_left.mpr fun _ h k ↦ hab.not_ge (le_trans k h))
  exact ⟨V, b, hv, he.mono_left fun _ h ↦ ha h, hs.trans subset_union_right⟩

private theorem ray [ConditionallyCompleteLinearOrder Y] [OrderTopology Y] [Nonempty Y]
    [NoMaxOrder Y] (hb : ∀ s : Set Y, s.Countable → BddAbove s)
    (hd : ∀ b : Y, ∃ D : Set Y, D.Countable ∧
      ∀ x y, x < y → y ≤ b → ∃ d ∈ D, x < d ∧ d < y) : CozeroComplementedSpace Y := by
  constructor
  intro U hu
  obtain ⟨V, b, hv, he, hs⟩ := tail hb hu
  obtain ⟨D, hc, ht⟩ := hd b
  refine finish hv he hc (dense_iff_inter_open.mpr fun W ho ⟨x, hx⟩ ↦ ?_)
  rcases le_or_gt b x with h | h
  · exact ⟨x, hx, .inl (hs h)⟩
  obtain ⟨y, hy, hyw⟩ := exists_Ico_subset_of_mem_nhds' (ho.mem_nhds hx) h
  obtain ⟨d, hD, h1, h2⟩ := ht x y hy.1 hy.2
  exact ⟨d, hyw ⟨h1.le, h2⟩, .inr hD⟩

/-- The long ray. -/
theorem longRay : CozeroComplementedSpace LongRay :=
  ray (fun _ ↦ LongRay.bddAbove_of_countable) LongRay.exists_countable_dense_Iic

/-- The open long ray. -/
theorem openRay : CozeroComplementedSpace OpenLongRay :=
  ray (fun _ ↦ OpenLongRay.bddAbove_of_countable) OpenLongRay.exists_countable_dense_Iic

/-- Apply the tail argument at both ends. -/
theorem longLine : CozeroComplementedSpace LongLine := by
  constructor
  intro U hu
  obtain ⟨V, b, hv, he, hs⟩ := tail (Y := LongLine)
    (fun _ hc ↦ (LongLine.bddAbove_bddBelow_of_countable hc).1) hu
  obtain ⟨Z, a, hz, hf, ht⟩ := tail (Y := LongLineᵒᵈ)
    (fun _ hc ↦ (LongLine.bddAbove_bddBelow_of_countable hc).2) hu
  obtain ⟨D, hc, hd⟩ := LongLine.exists_countable_dense a b
  refine finish (union hv hz) (disjoint_union_right.mpr ⟨he, hf⟩) hc
    (dense_iff_inter_open.mpr fun W ho ⟨x, hx⟩ ↦ ?_)
  rcases le_or_gt b x with h | h
  · exact ⟨x, hx, .inl ((union_subset_union_right U subset_union_left) (hs h))⟩
  rcases le_or_gt x (OrderDual.ofDual a) with k | k
  · exact ⟨x, hx, .inl ((union_subset_union_right U subset_union_right) (ht k))⟩
  obtain ⟨y, hy, hyw⟩ := exists_Ico_subset_of_mem_nhds' (ho.mem_nhds hx) h
  obtain ⟨d, hD, h1, h2⟩ := hd x y k.le hy.1 hy.2
  exact ⟨d, hyw ⟨h1.le, h2⟩, .inr hD⟩


variable [TopologicalSpace A] [OrderTopology A] [Nonempty A]

private theorem bounded_infty {K : Set (OnePoint A)} (hk : IsClosed K) (hm : ∞ ∉ K) :
    BddAbove (OnePoint.some ⁻¹' K) := by
  obtain ⟨s, ⟨_, hs⟩, he⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.mp
    (hk.isOpen_compl.mem_nhds hm)
  exact hs.bddAbove.mono fun x hx ↦ by_contra fun h ↦ he (.inl ⟨x, h, rfl⟩) hx

include hb in
private theorem onePoint [NoMaxOrder A] [NoncompactSpace A] [LocallyCompactSpace A]
    (hk : ∀ a : A, IsCompact (Iic a))
    (hd : ∀ a : A, ∃ D : Set A, D.Countable ∧ Iic a ⊆ closure D) :
    CozeroComplementedSpace (OnePoint A) := by
  constructor
  intro U hu
  have h : ∃ (V : Set (OnePoint A)) (b : A), IsCozero V ∧ Disjoint U V ∧
      ∀ x : A, b < x → (x : OnePoint A) ∈ U ∪ V := by
    by_cases h : ∞ ∈ U
    · obtain ⟨b, hb⟩ := bounded_infty hu.isOpen.isClosed_compl (not_not.mpr h)
      exact ⟨∅, b, clopen_zero isClopen_empty.compl, disjoint_empty _, fun x hx ↦
        .inl (by_contra fun h ↦ hx.not_ge (hb h))⟩
    obtain ⟨b, ht⟩ := bounded hb hu OnePoint.some
      fun _ hc hs ↦ bounded_infty hc (fun hx ↦ h (hs hx))
    have hs : U ⊆ OnePoint.some '' Iic b := by
      rintro (_ | x) hx
      · exact (h hx).elim
      exact ⟨x, ht hx, rfl⟩
    obtain ⟨V, hv, he, hv'⟩ := separate (OnePoint.isClosed_image_coe.mpr ⟨isClosed_Iic, hk b⟩)
      (isClosed_singleton (x := (∞ : OnePoint A))) (by simp [disjoint_singleton_right])
    obtain ⟨a, ha⟩ := bounded_infty hv.isOpen.isClosed_compl (not_not.mpr (hv' rfl))
    exact ⟨V, a, hv, he.mono_left hs, fun x hx ↦
      .inr (by_contra fun h ↦ hx.not_ge (ha h))⟩
  obtain ⟨V, b, hv, he, ht⟩ := h
  obtain ⟨D, hc, hs⟩ := hd b
  refine finish hv he (hc.image OnePoint.some) fun x ↦
    closure_minimal (range_subset_iff.mpr fun y ↦ ?_) isClosed_closure
      (OnePoint.denseRange_coe x)
  rcases le_or_gt y b with hy | hy
  · exact closure_mono subset_union_right
      (image_closure_subset_closure_image OnePoint.continuous_coe ⟨y, hs hy, rfl⟩)
  exact subset_closure (.inl (ht y hy))

/-- The endpoint compactification of the long ray. -/
theorem closedRay : CozeroComplementedSpace (OnePoint LongRay) := by
  apply onePoint (fun _ ↦ LongRay.bddAbove_of_countable)
    (fun a ↦ by simpa using (isCompact_Icc (a := (⊥ : LongRay)) (b := a)))
  intro a
  obtain ⟨b, h⟩ := exists_gt a
  obtain ⟨D, hc, hd⟩ := LongRay.exists_countable_dense_Iic b
  refine ⟨D, hc, fun x hx ↦ mem_closure_iff_nhds.mpr fun W hw ↦ ?_⟩
  obtain ⟨y, hy, hyw⟩ := exists_Ico_subset_of_mem_nhds' hw (lt_of_le_of_lt hx h)
  obtain ⟨d, hD, h1, h2⟩ := hd x y hy.1 hy.2
  exact ⟨d, hyw ⟨h1.le, h2⟩, hD⟩

/-- The compact ordinal interval. -/
theorem ordinal : CozeroComplementedSpace (OnePoint OmegaOne) :=
  onePoint (fun _ ↦ OmegaOne.bddAbove_of_countable) OmegaOne.isCompact_Iic
    fun a ↦ ⟨Iic a, OmegaOne.countable_Iic a, subset_closure⟩

/-- Splitting the last ordinal still gives a dense section. -/
theorem doubleOrdinal : CozeroComplementedSpace OmegaOnePlusOneDoubledEndpoint :=
  origins ordinal

end Ordered

open LongCircle in
/-- The short end accumulates at infinity but any cozero complement would
have to be bounded on the long end. -/
theorem longCircle : ¬CozeroComplementedSpace (OnePoint OpenLongRay) := by
  intro h
  let a := Classical.arbitrary OpenLongRay
  obtain ⟨D, hc, hd⟩ := OpenLongRay.exists_countable_dense_Iic a
  let W := OnePoint.some '' Iio a
  have ho : IsOpen W := OnePoint.isOpenEmbedding_coe.isOpenMap _ isOpen_Iio
  obtain ⟨U, hu, hs, ht⟩ := cover ((hc.mono (inter_subset_left (t := Iio a))).image
    OnePoint.some) ho (image_mono inter_subset_right)
  have hp : ∞ ∈ closure U := by
    refine closure_minimal ?_ isClosed_closure (infty_mem_closure_Iio a)
    rintro _ ⟨x, hx, rfl⟩
    apply closure_mono ht
    apply image_closure_subset_closure_image OnePoint.continuous_coe
    refine ⟨x, mem_closure_iff_nhds.mpr fun S hS ↦ ?_, rfl⟩
    obtain ⟨y, hy, hyw⟩ := exists_Ico_subset_of_mem_nhds' hS hx
    obtain ⟨d, hD, h1, h2⟩ := hd x y hy.1 hy.2
    exact ⟨d, hyw ⟨h1.le, h2⟩, hD, h2.trans_le hy.2⟩
  obtain ⟨V, hv, he, hd⟩ := h.out U hu
  obtain ⟨b, hb⟩ := bounded (fun _ ↦ OpenLongRay.bddAbove_of_countable) hv OnePoint.some
    fun _ hk hs ↦ bounded_infty hk (fun hx ↦ miss he hv hp (hs hx))
  obtain ⟨_, ⟨x, hx, rfl⟩, hm⟩ := dense_iff_inter_open.mp hd _
    (OnePoint.isOpenEmbedding_coe.isOpenMap (Ioi (max a b)) isOpen_Ioi)
    (nonempty_Ioi.image _)
  change max a b < x at hx
  rcases hm with hu | hv
  · obtain ⟨y, hy, hxy⟩ := hs hu
    obtain rfl := OnePoint.coe_injective hxy
    exact (show y < a from hy).not_ge ((le_max_left a b).trans hx.le)
  exact hx.not_ge ((hb hv).trans (le_max_right _ _))


open OmegaOnePlusOnePlusReverseOmega in
/-- The reversed sequence converges to the last ordinal. -/
theorem reverseOmega : ¬CozeroComplementedSpace OmegaOnePlusOnePlusReverseOmega := by
  intro h
  have hu : IsCozero (range ofNat) := by
    apply isolated (countable_range _)
    rintro _ ⟨n, rfl⟩
    exact isOpen_singleton_ofNat n
  have hp : ofTop ⊤ ∈ closure (range ofNat) :=
    mem_closure_of_tendsto tendsto_ofNat (Eventually.of_forall mem_range_self)
  obtain ⟨V, hv, he, hd⟩ := h.out _ hu
  let f (a : OmegaOne) := ofTop a
  have ht : BddAbove (f ⁻¹' V) := by
    apply bounded (fun _ ↦ OmegaOne.bddAbove_of_countable) hv
    intro K hk hs
    obtain ⟨b, hb, hs'⟩ := exists_Ioc_subset_of_mem_nhds
      (hk.isOpen_compl.mem_nhds (fun hx ↦ miss he hv hp (hs hx)))
      ⟨f ⊥, ofTop_lt_ofTop.mpr (WithTop.coe_lt_top _)⟩
    obtain ⟨a, ha⟩ : ∃ a, b < f a := by
      by_contra! hh
      exact hb.not_ge (isLUB_countableOrdinals.2 (by rintro _ ⟨x, rfl⟩; exact hh x))
    refine ⟨a, fun x hx ↦ le_of_not_gt fun h ↦ ?_⟩
    exact hs' ⟨ha.trans (ofTop_lt_ofTop.mpr (WithTop.coe_lt_coe.mpr h)),
      ofTop_le_ofTop.mpr le_top⟩ hx
  obtain ⟨b, hb⟩ := ht
  obtain ⟨a, ha⟩ := exists_gt b
  obtain ⟨x, ⟨hx, hy⟩, hm⟩ := dense_iff_inter_open.mp hd (Ioo (f b) (ofTop ⊤)) isOpen_Ioo
    ⟨f a, ofTop_lt_ofTop.mpr (WithTop.coe_lt_coe.mpr ha), ofTop_lt_ofTop.mpr (WithTop.coe_lt_top _)⟩
  rcases hm with ⟨n, rfl⟩ | hv
  · exact (ofTop_lt_ofNat _ _).not_gt hy
  rcases eq_ofTop_or_eq_ofNat x with ⟨_ | x, rfl⟩ | ⟨n, rfl⟩
  · exact lt_irrefl _ hy
  · exact (WithTop.coe_lt_coe.mp (ofTop_lt_ofTop.mp hx)).not_ge (hb hv)
  exact (ofTop_lt_ofNat _ _).not_gt hy

open DeletedTychonoffPlank in
/-- Use the compact ordinal in each clopen row. -/
theorem deleted : CozeroComplementedSpace DeletedTychonoffPlank := by
  constructor
  intro U hu
  choose V hv he hd using fun n : ℕ ↦ ordinal.out _ (hu.preimage (continuous_mkNat n))
  let W (n : ℕ) := {x : DeletedTychonoffPlank | x.val.2 = (n : OnePoint ℕ)} ∩
    (fun x : DeletedTychonoffPlank ↦ x.val.1) ⁻¹' V n
  have hw (n : ℕ) : IsCozero (W n) := by
    have hc : IsClopen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) :=
      ⟨isClosed_singleton, by
        simpa using OnePoint.isOpenEmbedding_coe.isOpenMap _ (isOpen_discrete ({n} : Set ℕ))⟩
    unfold W IsCozero
    rw [compl_inter]
    exact ZeroSets.IsZeroSet.union
      (clopen_zero (hc.preimage (continuous_snd.comp continuous_subtypeVal)).compl)
      ((hv n).preimage (continuous_fst.comp continuous_subtypeVal))
  refine ⟨_, isCozero_sUnion (countable_range W) (forall_mem_range.mpr hw), ?_, ?_⟩
  · refine disjoint_sUnion_right.mpr (forall_mem_range.mpr fun n ↦ disjoint_left.mpr ?_)
    intro x hx hy
    have h' : mkNat x.val.1 n = x := Subtype.ext (Prod.ext rfl hy.1.symm)
    exact disjoint_left.mp (he n) (show x.val.1 ∈ _ from h' ▸ hx) hy.2
  · have hrow (n : ℕ) (x : OnePoint OmegaOne) :
        mkNat x n ∈ closure (U ∪ ⋃₀ range W) := by
      refine closure_mono ?_ (image_closure_subset_closure_image (continuous_mkNat n)
        ⟨x, hd n x, rfl⟩)
      rintro _ ⟨y, hy | hy, rfl⟩
      · exact .inl hy
      exact .inr (subset_sUnion_of_mem (mem_range_self n) ⟨rfl, hy⟩)
    rintro ⟨⟨x, _ | n⟩, h⟩
    · cases x with
      | infty => exact (h rfl).elim
      | coe a =>
        refine closure_minimal ?_ isClosed_closure
          (image_closure_subset_closure_image (continuous_mkCoe_right a)
            ⟨∞, OnePoint.denseRange_coe ∞, rfl⟩)
        rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
        exact hrow n a
    exact hrow n x


private theorem countable_projection [CompactSpace X] {ι : Type*} {c : X → ι} {V : Set X}
    (hv : IsCozero V) (h : ∀ x ∈ V, x ∈ interior (c ⁻¹' {c x})) :
    (c '' V).Countable := by
  obtain ⟨S, hc, hs, hS⟩ := closed_cover hv
  have hp (K : Set X) (hk : K ∈ S) : (c '' K).Countable := by
    obtain ⟨T, ht⟩ := (hs K hk).isCompact.elim_finite_subcover
      (fun t ↦ interior (c ⁻¹' {t})) (fun _ ↦ isOpen_interior)
      (fun x hx ↦ mem_iUnion.mpr ⟨c x, h _ (hS ▸ subset_sUnion_of_mem hk hx)⟩)
    refine T.countable_toSet.mono ?_
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨i, hi, h'⟩ := mem_iUnion₂.mp (ht hx)
    exact (show c x = i from interior_subset h').symm ▸ hi
  refine (hc.biUnion hp).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨s, h, hx⟩ := mem_sUnion.mp (hS.symm ▸ hx)
  exact mem_iUnion₂.mpr ⟨s, h, ⟨x, hx, rfl⟩⟩

private theorem not_lex [LinearOrder X] [OrderTopology X] [CompactSpace X] [DenselyOrdered X]
    (c : X → unitInterval) (l r : unitInterval → X)
    (h₃ : ∀ t, l t < r t) (hl : ∀ w t, w < l t ↔ c w < t)
    (hr : ∀ t w, r t < w ↔ t < c w) : ¬CozeroComplementedSpace X := by
  intro h
  have hc (t : unitInterval) (x : X) (hx : x ∈ Ioo (l t) (r t)) : c x = t :=
    le_antisymm (le_of_not_gt fun h ↦ hx.2.not_ge ((hr _ _).mpr h).le)
      (le_of_not_gt fun h ↦ hx.1.not_ge ((hl _ _).mpr h).le)
  obtain ⟨D, hd, ht⟩ := exists_countable_dense unitInterval
  choose p hp hq using fun t ↦ exists_between (h₃ t)
  let W := ⋃ t ∈ D, Ioo (l t) (r t)
  obtain ⟨U, hu, hs, hu'⟩ := cover (hd.image p)
    (show IsOpen W from isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ isOpen_Ioo) (by
      rintro _ ⟨t, ht, rfl⟩
      exact mem_iUnion₂.mpr ⟨t, ht, hp t, hq t⟩)
  obtain ⟨V, hv, he, hdense⟩ := h.out U hu
  have hV : (c '' V).Countable := by
    apply countable_projection hv
    intro x hx
    obtain ⟨B, ho, hb, hx, hB⟩ := exists_isOpen_ordConnected_mem_subset hv.isOpen hx
    have hle (a b : X) (ha : a ∈ B) (hb' : b ∈ B) : c b ≤ c a := by
      by_contra! h
      obtain ⟨t, hD, ha', hb''⟩ := ht.exists_between h
      exact disjoint_left.mp he (hu' ⟨t, hD, rfl⟩)
        (hB (hb.out ha hb' ⟨((hl _ _).mpr ha').le.trans (hp t).le,
          (hq t).le.trans ((hr _ _).mpr hb'').le⟩))
    exact interior_maximal (fun y hy ↦ le_antisymm (hle x y hx hy) (hle y x hy hx)) ho hx
  apply (not_countable_univ (α := unitInterval))
  refine (hd.union hV).mono fun t _ ↦ ?_
  obtain ⟨x, hx, hm⟩ := dense_iff_inter_open.mp hdense _ isOpen_Ioo
    (nonempty_Ioo.mpr (h₃ t))
  rcases hm with h | h
  · obtain ⟨s, hs, hx'⟩ := mem_iUnion₂.mp (hs h)
    exact .inl (((hc s x hx').symm.trans (hc t x hx)) ▸ hs)
  exact .inr ⟨x, h, hc t x hx⟩

/-- Vertical intervals of the lexicographic square. -/
theorem not_lex_square : ¬CozeroComplementedSpace LexicographicSquare := by
  refine not_lex (fun p ↦ (ofLex p).1) (fun t ↦ toLex (t, 0)) (fun t ↦ toLex (t, 1))
    (fun _ ↦ Prod.Lex.toLex_lt_toLex.mpr (.inr ⟨rfl, zero_lt_one⟩))
    (fun w t ↦ ?_) (fun t w ↦ ?_)
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective w
    exact Prod.Lex.toLex_lt_toLex.trans ⟨fun h ↦ h.resolve_right fun h ↦
      unitInterval.nonneg'.not_gt h.2, Or.inl⟩
  · obtain ⟨⟨x, y⟩, rfl⟩ := toLex.surjective w
    exact Prod.Lex.toLex_lt_toLex.trans ⟨fun h ↦ h.resolve_right fun h ↦
      unitInterval.le_one'.not_gt h.2, Or.inl⟩

open LexicographicHilbertCube in
/-- Constant zero and constant one tails supply the two edges. -/
theorem not_lex_cube : ¬CozeroComplementedSpace LexicographicHilbertCube := by
  refine not_lex (fun p : LexicographicHilbertCube ↦ p 0) (fun t ↦ prefixPoint ⊥ 0 t 0)
    (fun t ↦ prefixPoint ⊥ 0 t 1)
    (fun _ ↦ prefixPoint_tail_lt _ _ _ zero_lt_one) (fun w t ↦ ?_) (fun t w ↦ ?_)
  · refine ⟨?_, fun h ↦ ⟨0, by simp, h⟩⟩
    rintro ⟨_ | n, -, h⟩
    · exact h
    simp only [prefixPoint, Pi.toLex_apply, Nat.not_lt_zero, ite_false,
      Nat.succ_ne_zero] at h
    exact (unitInterval.nonneg'.not_gt h).elim
  · refine ⟨?_, fun h ↦ ⟨0, by simp, h⟩⟩
    rintro ⟨_ | n, -, h⟩
    · exact h
    simp only [prefixPoint, Pi.toLex_apply, Nat.not_lt_zero, ite_false,
      Nat.succ_ne_zero] at h
    exact (unitInterval.le_one'.not_gt h).elim

end TopologyByExample.CozeroMore
