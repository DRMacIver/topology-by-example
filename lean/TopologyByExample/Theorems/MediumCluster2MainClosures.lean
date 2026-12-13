/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import TopologyByExample.Spaces.CompactUltrafilterSpaces
public import TopologyByExample.Spaces.DeletedFortCube
public import TopologyByExample.Spaces.HeDcpo
public import TopologyByExample.Spaces.HewittStarDoubledCircle
public import TopologyByExample.Spaces.HewittTelophase
public import TopologyByExample.Spaces.NyikosPart03
public import TopologyByExample.Spaces.PuncturedFedorchuk
public import TopologyByExample.Spaces.RationalIntervalsUpperSetSpace
public import TopologyByExample.Spaces.RudinPart04
public import TopologyByExample.Spaces.ScatteredOmegaOneInterval
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.MediumCluster1MainClosures
public import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Main-property closures for medium-cluster-2 base spaces

This file closes unknown main properties for the 17 base spaces in:
- `RationalIntervalsUpperSetSpace`
- `CompactUltrafilterSpaces`
- `DeletedFortCube`
- `ScatteredOmegaOneInterval`
- `HeDcpo`
- `PuncturedFedorchuk`
- `RudinPart04`
- `NyikosPart03`
- `HewittStarDoubledCircle`
- `HewittTelophase`

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample

private theorem not_mem_hyperfilter_of_finite {α : Type*} [Infinite α] {s : Set α}
    (hs : s.Finite) (h : s ∈ (hyperfilter α : Filter α)) : False := by
  have hc : sᶜ ∈ (hyperfilter α : Filter α) :=
    hyperfilter_le_cofinite (mem_cofinite.mpr (by simpa using hs))
  have hempty : (∅ : Set α) ∈ (hyperfilter α : Filter α) := by
    simpa [inter_compl_self] using Filter.inter_mem h hc
  exact Filter.empty_notMem _ hempty

private theorem isPreconnected_pair_of_specializes {X : Type*} [TopologicalSpace X] {x y : X}
    (h : x ⤳ y) : IsPreconnected ({x, y} : Set X) := by
  apply (isPreconnected_singleton (x := x)).subset_closure (by simp)
  apply insert_subset (subset_closure (mem_singleton x))
  exact singleton_subset_iff.mpr (specializes_iff_mem_closure.mp h)

/-! ## 1. `RationalIntervalsUpperSetSpace` -/

namespace Spaces.RationalIntervalsUpperSetSpace

private theorem isOpen_Ici (x : Interval) : IsOpen (Ici x) :=
  Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (_root_.IsUpperSet.Ici x)

private theorem isCompact_Ici (x : Interval) : IsCompact (Ici x) := by
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hUcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov self_mem_Ici)
  refine ⟨{i}, fun y hy ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
  exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hUo i)) hy hi

private def joinInterval (x y : Interval) : Interval :=
  ⟨min x.l y.l, max x.r y.r, (min_le_left x.l y.l).trans_lt (x.lt.trans_le (le_max_left x.r y.r))⟩

private theorem le_joinInterval_left (x y : Interval) : x ≤ joinInterval x y :=
  ⟨min_le_left _ _, le_max_left _ _⟩

private theorem le_joinInterval_right (x y : Interval) : y ≤ joinInterval x y :=
  ⟨min_le_right _ _, le_max_right _ _⟩

private theorem ici_inter_ici (x y : Interval) : Ici x ∩ Ici y = Ici (joinInterval x y) := by
  ext z
  simp only [mem_inter_iff, mem_Ici]
  constructor
  · rintro ⟨hx, hy⟩
    exact ⟨le_min hx.1 hy.1, max_le hx.2 hy.2⟩
  · intro h
    exact ⟨(le_joinInterval_left x y).trans h, (le_joinInterval_right x y).trans h⟩

private theorem countable_interval : Countable Interval := by
  refine Function.Injective.countable (f := fun x : Interval ↦ (x.l, x.r)) ?_
  intro x y h
  exact endpoints (Prod.mk.inj h).1 (Prod.mk.inj h).2

/-- The rational open intervals upper-set space is second countable. -/
theorem secondCountableTopology : SecondCountableTopology Interval := by
  have : Countable Interval := countable_interval
  refine ⟨⟨range Ici, countable_range Ici, ?_⟩⟩
  refine TopologicalSpace.ext_iff.mpr fun U ↦ ⟨fun hU ↦ ?_, fun hU ↦ ?_⟩
  · have hopen : IsOpen U := hU
    have hEq : U = ⋃ x ∈ U, Ici x := by
      ext y
      simp only [mem_iUnion, mem_Ici, exists_prop]
      exact ⟨fun hy ↦ ⟨y, hy, le_rfl⟩,
        fun ⟨x, hxU, hxy⟩ ↦ (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hopen) hxy hxU⟩
    rw [hEq]
    refine GenerateOpen.sUnion _ fun V hV ↦ ?_
    rcases mem_range.mp hV with ⟨x, rfl⟩
    exact GenerateOpen.sUnion _ fun W hW ↦ by
      rcases mem_range.mp hW with ⟨_, rfl⟩
      exact GenerateOpen.basic _ ⟨x, rfl⟩
  · refine GenerateOpen.recOn hU ?_ isOpen_univ (fun _ _ _ _ h1 h2 ↦ h1.inter h2)
      (fun _ _ hS ↦ isOpen_sUnion hS)
    rintro _ ⟨x, rfl⟩
    exact isOpen_Ici x

/-- The rational open intervals upper-set space is hyperconnected. -/
theorem preirreducibleSpace : PreirreducibleSpace Interval := by
  refine ⟨fun U V hU hV ⟨x, _, hxU⟩ ⟨y, _, hyV⟩ ↦ ?_⟩
  refine ⟨joinInterval x y, mem_univ _,
    (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hU) (le_joinInterval_left x y) hxU,
    (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hV) (le_joinInterval_right x y) hyV⟩

private theorem joinedIn_of_le {U : Set Interval} {x y : Interval}
    (hxU : x ∈ U) (hyU : y ∈ U) (hxy : x ≤ y) : JoinedIn U x y := by
  classical
  refine ⟨⟨⟨fun t ↦ if t = 0 then x else y, ?_⟩, by simp, by simp⟩, fun t ↦ ?_⟩
  · rw [continuous_def]
    intro W hW
    have hWup := Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hW
    by_cases hyW : y ∈ W
    · by_cases hxW : x ∈ W
      · have : (fun t : I ↦ if t = 0 then x else y) ⁻¹' W = univ := by
          ext t; by_cases ht : t = 0 <;> simp [ht, hxW, hyW]
        rw [this]; exact isOpen_univ
      · have : (fun t : I ↦ if t = 0 then x else y) ⁻¹' W = {0}ᶜ := by
          ext t; by_cases ht : t = 0 <;> simp [ht, hxW, hyW]
        rw [this]; exact isClosed_singleton.isOpen_compl
    · have hxW : x ∉ W := fun hx ↦ hyW (hWup hxy hx)
      have : (fun t : I ↦ if t = 0 then x else y) ⁻¹' W = ∅ := by
        ext t; by_cases ht : t = 0 <;> simp [ht, hxW, hyW]
      rw [this]; exact isOpen_empty
  · by_cases ht : t = 0 <;> simp [ht, hxU, hyU]

/-- The rational open intervals upper-set space is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace Interval := by
  refine ⟨fun x ↦ ?_⟩
  refine ⟨fun U ↦ ⟨fun hU ↦ ?_, ?_⟩⟩
  · obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hU
    refine ⟨Ici x, ⟨(isOpen_Ici x).mem_nhds self_mem_Ici, ?_⟩,
      fun y hy ↦ hVU ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hVo) hy hxV)⟩
    refine ⟨x, self_mem_Ici, fun y hy ↦ joinedIn_of_le self_mem_Ici hy hy⟩
  · rintro ⟨V, ⟨hVnhds, _⟩, hVU⟩
    exact mem_of_superset hVnhds hVU

/-- The rational open intervals upper-set space is not normal. -/
theorem not_normalSpace : ¬NormalSpace Interval := by
  intro h
  have : PreirreducibleSpace Interval := preirreducibleSpace
  let a : Interval := ⟨0, 1, by norm_num⟩
  let b : Interval := ⟨2, 3, by norm_num⟩
  have hA : IsClosed (Iic a) := by
    rw [← isOpen_compl_iff]
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (_root_.IsLowerSet.Iic a).compl
  have hB : IsClosed (Iic b) := by
    rw [← isOpen_compl_iff]
    exact Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr (_root_.IsLowerSet.Iic b).compl
  have hdisj : Disjoint (Iic a) (Iic b) := by
    rw [Set.disjoint_left]
    intro z hza hzb
    have h1 : (0 : ℚ) ≤ z.l := hza.1
    have h2 : z.r ≤ 1 := hza.2
    have h3 : (2 : ℚ) ≤ z.l := hzb.1
    linarith [z.lt]
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ := normal_separation hA hB hdisj
  obtain ⟨z, _, hzU, hzV⟩ := PreirreducibleSpace.isPreirreducible_univ U V hUo hVo
    ⟨a, mem_univ _, hAU self_mem_Iic⟩ ⟨b, mem_univ _, hBV self_mem_Iic⟩
  exact Set.disjoint_left.mp hUV hzU hzV

/-- The rational open intervals upper-set space is limit point compact. -/
theorem limitPointCompact : ∀ s : Set Interval, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  obtain ⟨y, hy⟩ := hs.nonempty
  let x : Interval := ⟨y.l, (y.l + y.r) / 2, by linarith [y.lt]⟩
  have hxy : x ≤ y := ⟨le_rfl, by dsimp [x]; linarith [y.lt]⟩
  have hne : y ≠ x := by
    intro h
    have hr := congrArg Interval.r h
    dsimp [x] at hr
    linarith [y.lt]
  refine ⟨x, ?_⟩
  rw [accPt_iff_nhds]
  intro U hU
  obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hU
  exact ⟨y, ⟨hVU ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hVo) hxy hxV), hy⟩, hne⟩

/-- The rational open intervals upper-set space is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace Interval := by
  refine ⟨fun x U hU ↦ ?_⟩
  obtain ⟨V, hVU, hVo, hxV⟩ := mem_nhds_iff.mp hU
  refine ⟨Ici x, (isOpen_Ici x).mem_nhds self_mem_Ici,
    fun y hy ↦ hVU ((Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hVo) hy hxV), isCompact_Ici x⟩

private theorem isCompact_and_isSaturated_iff {K : Set Interval} :
    IsCompact K ∧ IsSaturated K ↔ ∃ F : Finset Interval, K = ⋃ x ∈ F, Ici x := by
  constructor
  · rintro ⟨hK, hsat⟩
    have hup : IsUpperSet K := by
      intro x y hxy hxK
      exact isSaturated_iff_forall_specLE.mp hsat x hxK y
        (specLE_iff_specializes.mpr (Topology.IsUpperSet.specializes_iff_le.mpr hxy))
    have hcov : K ⊆ ⋃ x : K, Ici x.val := fun x hx ↦ mem_iUnion.mpr ⟨⟨x, hx⟩, self_mem_Ici⟩
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun x : K ↦ Ici x.val)
      (fun x ↦ isOpen_Ici x.val) hcov
    classical
    refine ⟨t.image Subtype.val, Subset.antisymm ?_ ?_⟩
    · intro y hy
      obtain ⟨x, hxt, hyx⟩ := mem_iUnion₂.mp (ht hy)
      exact mem_iUnion₂.mpr ⟨x.val, Finset.mem_image_of_mem _ hxt, hyx⟩
    · intro y hy
      obtain ⟨x, hxF, hyx⟩ := mem_iUnion₂.mp hy
      obtain ⟨z, _, rfl⟩ := Finset.mem_image.mp hxF
      exact hup hyx z.property
  · rintro ⟨F, rfl⟩
    refine ⟨F.isCompact_biUnion fun x _ ↦ isCompact_Ici x, ?_⟩
    exact IsOpen.isSaturated (isOpen_biUnion fun x _ ↦ isOpen_Ici x)

/-- The rational open intervals upper-set space is coherent. -/
theorem coherentSpace : CoherentSpace Interval := by
  refine ⟨fun K₁ K₂ hK₁ hsat₁ hK₂ hsat₂ ↦ ?_⟩
  obtain ⟨F₁, rfl⟩ := isCompact_and_isSaturated_iff.mp ⟨hK₁, hsat₁⟩
  obtain ⟨F₂, rfl⟩ := isCompact_and_isSaturated_iff.mp ⟨hK₂, hsat₂⟩
  have hEq : (⋃ x ∈ F₁, Ici x) ∩ (⋃ y ∈ F₂, Ici y) =
      ⋃ p ∈ F₁ ×ˢ F₂, Ici (joinInterval p.1 p.2) := by
    ext z
    simp only [mem_inter_iff, mem_iUnion, Finset.mem_product, exists_prop, Prod.exists]
    constructor
    · rintro ⟨⟨x, hx, hzx⟩, ⟨y, hy, hzy⟩⟩
      refine ⟨x, y, ⟨hx, hy⟩, ?_⟩
      rw [← ici_inter_ici]
      exact ⟨hzx, hzy⟩
    · rintro ⟨x, y, ⟨hx, hy⟩, hz⟩
      rw [← ici_inter_ici] at hz
      exact ⟨⟨x, hx, hz.1⟩, ⟨y, hy, hz.2⟩⟩
  rw [hEq]
  exact (F₁ ×ˢ F₂).isCompact_biUnion fun p _ ↦ isCompact_Ici (joinInterval p.1 p.2)

/-- The rational open intervals upper-set space is not anticompact. -/
theorem not_anticompactSpace : ¬AnticompactSpace Interval := by
  intro h
  let x₀ : Interval := ⟨0, 1, by norm_num⟩
  have hfin : (Ici x₀).Finite := h.finite_of_isCompact (Ici x₀) (isCompact_Ici x₀)
  let f : ℕ → Interval := fun n ↦ ⟨0, (n : ℚ) + 1, by positivity⟩
  have hfin_range : (range f).Finite := hfin.subset <| by
    rintro _ ⟨n, rfl⟩
    exact ⟨le_rfl, by dsimp [x₀, f]; linarith⟩
  have hinj : Function.Injective f := by
    intro m n hmn
    have hr := congrArg Interval.r hmn
    dsimp [f] at hr
    exact_mod_cast (by linarith : (m : ℚ) = (n : ℚ))
  exact (infinite_range_of_injective hinj) hfin_range

/-- The rational open intervals upper-set space is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace Interval := by
  let a₁ : Interval := ⟨0, 1, by norm_num⟩
  let a₂ : Interval := ⟨0, 2, by norm_num⟩
  let b₁ : Interval := ⟨3, 4, by norm_num⟩
  let b₂ : Interval := ⟨3, 5, by norm_num⟩
  have ha : a₂ ⤳ a₁ := by
    rw [specializes_iff_forall_open]
    intro U hUo ha₂U
    exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hUo)
      (show a₁ ≤ a₂ from ⟨le_rfl, by norm_num [a₁, a₂]⟩) ha₂U
  have hb : b₂ ⤳ b₁ := by
    rw [specializes_iff_forall_open]
    intro U hUo hb₂U
    exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp hUo)
      (show b₁ ≤ b₂ from ⟨le_rfl, by norm_num [b₁, b₂]⟩) hb₂U
  apply not_biconnected_of_specialization_pairs ha hb
  simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, List.nodup_nil,
    and_true, not_or]
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩, ?_, not_false⟩
  · intro h; have hr := congrArg Interval.r h; norm_num [a₁, a₂] at hr
  · intro h; have hl := congrArg Interval.l h; norm_num [a₂, b₂] at hl
  · intro h; have hl := congrArg Interval.l h; norm_num [a₂, b₁] at hl
  · intro h; have hl := congrArg Interval.l h; norm_num [a₁, b₂] at hl
  · intro h; have hl := congrArg Interval.l h; norm_num [a₁, b₁] at hl
  · intro h; have hr := congrArg Interval.r h; norm_num [b₁, b₂] at hr

/-- The rational open intervals upper-set space is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Interval := by
  intro h
  let U : ℕ → Set Interval := fun n ↦ {x | 1 / ((n : ℚ) + 1) < x.r - x.l}
  have hUo (n : ℕ) : IsOpen (U n) := by
    refine Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr fun x y hxy hx ↦ ?_
    change 1 / ((n : ℚ) + 1) < y.r - y.l
    linarith [hxy.1, hxy.2, show 1 / ((n : ℚ) + 1) < x.r - x.l from hx]
  have hcov : ⋃₀ range U = univ := by
    ext x
    simp only [mem_sUnion, mem_range, exists_exists_eq_and, mem_univ, iff_true]
    obtain ⟨n, hn⟩ := exists_nat_gt (1 / (x.r - x.l))
    refine ⟨n, ?_⟩
    change 1 / ((n : ℚ) + 1) < x.r - x.l
    have hpos : 0 < x.r - x.l := sub_pos.mpr x.lt
    have hn' : 1 / (x.r - x.l) < (n : ℚ) + 1 := by linarith
    rw [div_lt_iff₀ (by positivity : (0 : ℚ) < (n : ℚ) + 1)]
    rw [div_lt_iff₀ hpos] at hn'
    linarith
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := h.pointFinite_refinement (range U) (countable_range U)
    (by rintro _ ⟨n, rfl⟩; exact hUo n) hcov
  let a : ℕ → Interval := fun n ↦ ⟨0, 1 / ((n : ℚ) + 1), by positivity⟩
  let top : Interval := ⟨0, 1, by norm_num⟩
  have hatop (n : ℕ) : a n ≤ top := by
    refine ⟨le_rfl, ?_⟩
    change 1 / ((n : ℚ) + 1) ≤ 1
    exact div_le_one_of_le₀ (by linarith) (by positivity)
  have hex (n : ℕ) : ∃ v : V, a n ∈ (v : Set Interval) := by
    have : a n ∈ ⋃₀ V := hVcov.symm ▸ mem_univ _
    obtain ⟨v, hvV, hav⟩ := mem_sUnion.mp this
    exact ⟨⟨v, hvV⟩, hav⟩
  choose v hv using hex
  have htop_mem (n : ℕ) : top ∈ (v n : Set Interval) :=
    (Topology.IsUpperSet.isOpen_iff_isUpperSet.mp (hVo _ (v n).property)) (hatop n) (hv n)
  have hfin : (range v).Finite :=
    (hVpf top).subset (by rintro _ ⟨n, rfl⟩; exact htop_mem n)
  have : Finite (range v) := hfin.to_subtype
  obtain ⟨w, hw_inf⟩ :=
    Finite.exists_infinite_fiber (f := fun n : ℕ ↦ (⟨v n, mem_range_self n⟩ : range v))
  obtain ⟨_, ⟨k, rfl⟩, hwk⟩ := hVref w.val.val w.val.property
  have hgt : ∃ n : ℕ, k < n ∧ v n = w.val := by
    obtain ⟨n, hn, hnk⟩ := ((Set.infinite_coe_iff.mp hw_inf).sdiff (finite_Iic k)).nonempty
    exact ⟨n, not_le.mp hnk, Subtype.ext_iff.mp hn⟩
  obtain ⟨n, hkn, hvn⟩ := hgt
  have han : a n ∈ U k := hwk (hvn ▸ hv n)
  change 1 / ((k : ℚ) + 1) < 1 / ((n : ℚ) + 1) - 0 at han
  rw [sub_zero] at han
  have hle : 1 / ((n : ℚ) + 1) ≤ 1 / ((k : ℚ) + 1) := by
    gcongr
  linarith

end Spaces.RationalIntervalsUpperSetSpace

/-! ## 2. `CompactUltrafilterTopology` -/

namespace CompactUltrafilterTopology

private theorem exists_injective_subseq_nat {a : ℕ → ℕ}
    (hfin : ∀ m : ℕ, ∀ᶠ n in atTop, a n ≠ m) :
    ∃ g : ℕ → ℕ, StrictMono g ∧ Function.Injective (a ∘ g) := by
  have step : ∀ N : ℕ, ∀ S : Finset ℕ, ∃ n > N, a n ∉ S := fun N S ↦ by
    have h1 : ∀ᶠ n in atTop, N < n := eventually_gt_atTop N
    have h2 : ∀ᶠ n in atTop, ∀ m ∈ S, a n ≠ m :=
      (eventually_all_finset S).mpr fun m _ ↦ hfin m
    obtain ⟨n, hn1, hn2⟩ := (h1.and h2).exists
    exact ⟨n, hn1, fun hmem ↦ hn2 _ hmem rfl⟩
  let build : ℕ → ℕ := Nat.rec 0 fun n prev ↦
    (step prev ((Finset.range (n + 1)).image (fun i ↦ a (Nat.rec 0
      (fun k p ↦ (step p ((Finset.range (k + 1)).image fun _ ↦ 0)).choose) i)))).choose
  -- Simpler: use `Nat.rec` carrying the prefix finset!
  let pairBuild : ℕ → ℕ × Finset ℕ :=
    Nat.rec (0, {a 0}) fun _ p ↦
      let next := (step p.1 p.2).choose
      (next, insert (a next) p.2)
  let g : ℕ → ℕ := fun n ↦ (pairBuild n).1
  have hg_mono : StrictMono g := strictMono_nat_of_lt_succ fun n ↦
    (step (pairBuild n).1 (pairBuild n).2).choose_spec.1
  have hmem_fin : ∀ i j, i ≤ j → a (g i) ∈ (pairBuild j).2 := by
    intro i j hij
    induction j with
    | zero =>
      obtain rfl : i = 0 := Nat.eq_zero_of_le_zero hij
      exact Finset.mem_singleton_self _
    | succ j ih =>
      rcases eq_or_lt_of_le hij with rfl | hlt
      · exact Finset.mem_insert_self _ _
      · exact Finset.mem_insert_of_mem (ih (Nat.lt_succ_iff.mp hlt))
  have hg_inj : Function.Injective (a ∘ g) := by
    intro i j hij
    rcases lt_trichotomy i j with hlt | rfl | hgt
    · exfalso
      cases j with
      | zero => exact (Nat.not_lt_zero i hlt).elim
      | succ j' =>
        have hnot : a (g (j' + 1)) ∉ (pairBuild j').2 :=
          (step (pairBuild j').1 (pairBuild j').2).choose_spec.2
        have hmem := hmem_fin i j' (Nat.lt_succ_iff.mp hlt)
        change a (g i) = a (g (j' + 1)) at hij
        rw [hij] at hmem
        exact hnot hmem
    · rfl
    · exfalso
      cases i with
      | zero => exact (Nat.not_lt_zero j hgt).elim
      | succ i' =>
        have hnot : a (g (i' + 1)) ∉ (pairBuild i').2 :=
          (step (pairBuild i').1 (pairBuild i').2).choose_spec.2
        have hmem := hmem_fin j i' (Nat.lt_succ_iff.mp hgt)
        change a (g (i' + 1)) = a (g j) at hij
        rw [← hij] at hmem
        exact hnot hmem
  exact ⟨g, hg_mono, hg_inj⟩

private theorem eventually_eq_of_tendsto_nat {u : ℕ → CompactUltrafilterTopology} {k : ℕ}
    (hu : Tendsto u atTop (𝓝 (nat k))) : ∀ᶠ n in atTop, u n = nat k := by
  by_contra h
  have hfreq : ∃ᶠ n in atTop, u n ≠ nat k := not_eventually.mp h
  have hnot_inf : ∀ᶠ n in atTop, u n ≠ infty :=
    hu.eventually (isClosed_singleton.isOpen_compl.mem_nhds (nat_ne_infty k))
  have hfreq' : ∃ᶠ n in atTop, u n ≠ nat k ∧ u n ≠ infty :=
    hfreq.and_eventually hnot_inf
  obtain ⟨f, hf_tend, hf⟩ := frequently_iff_seq_forall.mp hfreq'
  have hnat (n : ℕ) : ∃ m : ℕ, u (f n) = nat m := by
    cases h : u (f n) with
    | mk o =>
      cases o with
      | none => exact ((hf n).2 h).elim
      | some m => exact ⟨m, rfl⟩
  choose a ha using hnat
  have ha_ne (n : ℕ) : a n ≠ k := fun h ↦ (hf n).1 (by rw [ha n, h])
  have hfin_pre (m : ℕ) : ∀ᶠ n in atTop, a n ≠ m := by
    by_cases hmk : m = k
    · exact Eventually.of_forall fun n ↦ hmk ▸ ha_ne n
    · have hne : nat k ≠ nat m := fun he ↦ hmk (nat_injective he).symm
      have hev := (hu.comp hf_tend).eventually
        (isClosed_singleton.isOpen_compl.mem_nhds hne)
      exact hev.mono fun n hn he ↦ hn (by simp [ha n, he])
  obtain ⟨g, hg_mono, hginj⟩ := exists_injective_subseq_nat hfin_pre
  let E : Set ℕ := range (fun n ↦ a (g (2 * n)))
  let O : Set ℕ := range (fun n ↦ a (g (2 * n + 1)))
  have hdisj : Disjoint E O := by
    rw [Set.disjoint_left]
    rintro _ ⟨m, rfl⟩ ⟨n, hmn⟩
    have := hginj hmn
    omega
  have hnot_both : ¬(E ∈ (hyperfilter ℕ : Filter ℕ) ∧ O ∈ (hyperfilter ℕ : Filter ℕ)) := by
    rintro ⟨hE, hO⟩
    obtain ⟨m, hmE, hmO⟩ := Filter.nonempty_of_mem (Filter.inter_mem hE hO)
    exact Set.disjoint_left.mp hdisj hmE hmO
  have hcompl_or : Eᶜ ∈ (hyperfilter ℕ : Filter ℕ) ∨ Oᶜ ∈ (hyperfilter ℕ : Filter ℕ) := by
    rcases (hyperfilter ℕ).mem_or_compl_mem E with hE | hEc
    · rcases (hyperfilter ℕ).mem_or_compl_mem O with hO | hOc
      · exact (hnot_both ⟨hE, hO⟩).elim
      · exact Or.inr hOc
    · exact Or.inl hEc
  rcases hcompl_or with hEc | hOc
  · let U : Set CompactUltrafilterTopology := nat '' (Eᶜ ∪ {k})
    have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset hEc fun m hm ↦ ⟨m, Or.inl hm, rfl⟩,
      fun ⟨m, _, hm⟩ ↦ (nat_ne_infty m hm).elim⟩
    have hkU : nat k ∈ U := ⟨k, Or.inr rfl, rfl⟩
    have hev := ((hu.comp hf_tend).comp hg_mono.tendsto_atTop).eventually
      (hUo.mem_nhds hkU)
    obtain ⟨N, hN⟩ := eventually_atTop.mp hev
    have hmem := hN (2 * N) (by omega)
    rcases hmem with ⟨m, hm | hmk, hmEq⟩
    · change nat m = u (f (g (2 * N))) at hmEq
      have hEq : m = a (g (2 * N)) := nat_injective (hmEq.trans (ha (g (2 * N))))
      exact hm (hEq ▸ mem_range_self N)
    · rw [mem_singleton_iff] at hmk
      subst hmk
      change nat m = u (f (g (2 * N))) at hmEq
      exact ha_ne (g (2 * N)) (nat_injective ((ha (g (2 * N))).symm.trans hmEq.symm))
  · let U : Set CompactUltrafilterTopology := nat '' (Oᶜ ∪ {k})
    have hUo : IsOpen U := Or.inr ⟨Filter.mem_of_superset hOc fun m hm ↦ ⟨m, Or.inl hm, rfl⟩,
      fun ⟨m, _, hm⟩ ↦ (nat_ne_infty m hm).elim⟩
    have hkU : nat k ∈ U := ⟨k, Or.inr rfl, rfl⟩
    have hev := ((hu.comp hf_tend).comp hg_mono.tendsto_atTop).eventually
      (hUo.mem_nhds hkU)
    obtain ⟨N, hN⟩ := eventually_atTop.mp hev
    have hmem := hN (2 * N + 1) (by omega)
    rcases hmem with ⟨m, hm | hmk, hmEq⟩
    · change nat m = u (f (g (2 * N + 1))) at hmEq
      have hEq : m = a (g (2 * N + 1)) := nat_injective (hmEq.trans (ha (g (2 * N + 1))))
      exact hm (hEq ▸ mem_range_self N)
    · rw [mem_singleton_iff] at hmk
      subst hmk
      change nat m = u (f (g (2 * N + 1))) at hmEq
      exact ha_ne (g (2 * N + 1)) (nat_injective ((ha (g (2 * N + 1))).symm.trans hmEq.symm))

/-- `CompactUltrafilterTopology` has unique sequential limits. -/
theorem uniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace CompactUltrafilterTopology := by
  refine ⟨fun {u a b} ha hb ↦ ?_⟩
  cases a with | mk oa =>
  cases b with | mk ob =>
  cases oa with
  | some k =>
    have hev := eventually_eq_of_tendsto_nat ha
    have hconst : Tendsto (fun _ : ℕ ↦ nat k) atTop (𝓝 ⟨ob⟩) :=
      hb.congr' hev
    exact tendsto_const_nhds_iff.mp hconst
  | none =>
    cases ob with
    | none => rfl
    | some k =>
      have hev := eventually_eq_of_tendsto_nat hb
      have hconst : Tendsto (fun _ : ℕ ↦ nat k) atTop (𝓝 infty) :=
        ha.congr' hev
      exact (tendsto_const_nhds_iff.mp hconst).symm

private theorem isCompact_of_mem_infty {K : Set CompactUltrafilterTopology} (hinf : infty ∈ K) :
    IsCompact K := by
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hUcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov hinf)
  rcases hUo i₀ with hemp | ⟨_, hfin⟩
  · exact (hemp ▸ hi₀).elim
  · have hfin_pts : (nat '' {n : ℕ | nat n ∉ U i₀} ∩ K).Finite :=
      ((hfin hi₀).image nat).subset inter_subset_left
    obtain ⟨s, hs⟩ := hfin_pts.isCompact.elim_finite_subcover U hUo fun x hx ↦ hUcov hx.2
    classical
    refine ⟨insert i₀ s, fun x hxK ↦ ?_⟩
    cases x with | mk ox =>
    cases ox with
    | none => exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    | some n =>
      by_cases hn : nat n ∈ U i₀
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hn⟩
      · obtain ⟨i, hi, hni⟩ := mem_iUnion₂.mp (hs ⟨⟨n, hn, rfl⟩, hxK⟩)
        exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hi, hni⟩

private theorem finite_of_isCompact_notMem_infty {K : Set CompactUltrafilterTopology}
    (hK : IsCompact K) (hinf : infty ∉ K) : K.Finite := by
  by_contra hKinf
  have hsub : K ⊆ range nat := by
    intro x hx
    cases x with | mk ox =>
    cases ox with
    | none => exact (hinf hx).elim
    | some n => exact ⟨n, rfl⟩
  let S : Set ℕ := nat ⁻¹' K
  have hSinf : S.Infinite := by
    intro hSf
    apply hKinf
    exact (hSf.image nat).subset fun x hx ↦ by
      obtain ⟨n, rfl⟩ := hsub hx
      exact ⟨n, hx, rfl⟩
  obtain ⟨f, hf_inj, hf_mem⟩ : ∃ f : ℕ → ℕ, Function.Injective f ∧ ∀ n, f n ∈ S := by
    have : Infinite S := hSinf.to_subtype
    let e := Infinite.natEmbedding S
    exact ⟨fun n ↦ (e n).val, fun _ _ h ↦ e.injective (Subtype.ext h), fun n ↦ (e n).property⟩
  let S₁ : Set ℕ := range (fun n ↦ f (2 * n))
  let S₂ : Set ℕ := range (fun n ↦ f (2 * n + 1))
  have hdisj : Disjoint S₁ S₂ := by
    rw [Set.disjoint_left]
    rintro _ ⟨m, rfl⟩ ⟨n, hmn⟩
    have := hf_inj hmn
    omega
  have hcompl_or : S₁ᶜ ∈ (hyperfilter ℕ : Filter ℕ) ∨ S₂ᶜ ∈ (hyperfilter ℕ : Filter ℕ) := by
    rcases (hyperfilter ℕ).mem_or_compl_mem S₁ with h1 | h1c
    · rcases (hyperfilter ℕ).mem_or_compl_mem S₂ with h2 | h2c
      · obtain ⟨m, hm1, hm2⟩ := Filter.nonempty_of_mem (Filter.inter_mem h1 h2)
        exact (Set.disjoint_left.mp hdisj hm1 hm2).elim
      · exact Or.inr h2c
    · exact Or.inl h1c
  have kill : ∀ (A : Set ℕ), A ⊆ S → A.Infinite → Aᶜ ∈ (hyperfilter ℕ : Filter ℕ) → False := by
    intro A hAS hAinf hAc
    let U : A → Set CompactUltrafilterTopology := fun a ↦ nat '' (Aᶜ ∪ {a.val})
    have hUo (a : A) : IsOpen (U a) :=
      Or.inr ⟨Filter.mem_of_superset hAc fun m hm ↦ ⟨m, Or.inl hm, rfl⟩,
        fun ⟨m, _, hm⟩ ↦ (nat_ne_infty m hm).elim⟩
    have hcov : K ⊆ ⋃ a : A, U a := by
      intro x hxK
      obtain ⟨n, rfl⟩ := hsub hxK
      by_cases hnA : n ∈ A
      · exact mem_iUnion.mpr ⟨⟨n, hnA⟩, ⟨n, Or.inr rfl, rfl⟩⟩
      · obtain ⟨a₀, ha₀⟩ := hAinf.nonempty
        exact mem_iUnion.mpr ⟨⟨a₀, ha₀⟩, ⟨n, Or.inl hnA, rfl⟩⟩
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo hcov
    have hsub_t : A ⊆ t.image Subtype.val := by
      intro n hnA
      have hxK : nat n ∈ K := hAS hnA
      obtain ⟨a, hat, ⟨m, hm | rfl, hmEq⟩⟩ := mem_iUnion₂.mp (ht hxK)
      · exact (hm (nat_injective hmEq ▸ hnA)).elim
      · exact Finset.mem_image.mpr ⟨a, hat, nat_injective hmEq⟩
    exact hAinf (Finset.finite_toSet _ |>.subset hsub_t)
  rcases hcompl_or with h1c | h2c
  · exact kill S₁ (by rintro _ ⟨n, rfl⟩; exact hf_mem _)
      (infinite_range_of_injective fun m n h ↦ by have := hf_inj h; omega) h1c
  · exact kill S₂ (by rintro _ ⟨n, rfl⟩; exact hf_mem _)
      (infinite_range_of_injective fun m n h ↦ by have := hf_inj h; omega) h2c

/-- `CompactUltrafilterTopology` is not a KC space. -/
theorem not_kcSpace : ¬KCSpace CompactUltrafilterTopology := by
  intro h
  have hK : IsCompact ({nat 0}ᶜ : Set CompactUltrafilterTopology) :=
    isCompact_of_mem_infty (fun he ↦ nat_ne_infty 0 he.symm)
  have hcl : IsClosed ({nat 0}ᶜ : Set CompactUltrafilterTopology) := h.isClosed_of_isCompact _ hK
  have hop : IsOpen ({nat 0} : Set CompactUltrafilterTopology) := by
    simpa only [compl_compl] using hcl.isOpen_compl
  rcases hop with hemp | ⟨hu, _⟩
  · exact (Set.singleton_nonempty (nat 0)).ne_empty hemp
  · have hEq : {n : ℕ | nat n ∈ ({nat 0} : Set CompactUltrafilterTopology)} = {0} := by
      ext n; simp [nat_injective.eq_iff]
    rw [hEq] at hu
    exact not_mem_hyperfilter_of_finite (finite_singleton 0) hu

/-- `CompactUltrafilterTopology` is not locally compact. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace CompactUltrafilterTopology := by
  intro h
  have hnhds : ({infty}ᶜ : Set CompactUltrafilterTopology) ∈ 𝓝 (nat 0) :=
    isClosed_singleton.isOpen_compl.mem_nhds (nat_ne_infty 0)
  obtain ⟨K, hKnhds, hKsub, hKcomp⟩ := h.local_compact_nhds (nat 0) _ hnhds
  have hKfin : K.Finite := finite_of_isCompact_notMem_infty hKcomp fun hinf ↦ hKsub hinf rfl
  obtain ⟨U, hUK, hUo, h0U⟩ := mem_nhds_iff.mp hKnhds
  rcases hUo with rfl | ⟨hu, _⟩
  · exact h0U
  · have hfin_nat : {n : ℕ | nat n ∈ U}.Finite :=
      (hKfin.subset hUK).preimage nat_injective.injOn
    exact not_mem_hyperfilter_of_finite hfin_nat hu

/-- `CompactUltrafilterTopology` is coherent. -/
theorem coherentSpace : CoherentSpace CompactUltrafilterTopology := by
  refine ⟨fun K₁ K₂ hK₁ _ hK₂ _ ↦ ?_⟩
  by_cases h1 : infty ∈ K₁
  · by_cases h2 : infty ∈ K₂
    · exact isCompact_of_mem_infty ⟨h1, h2⟩
    · exact ((finite_of_isCompact_notMem_infty hK₂ h2).subset inter_subset_right).isCompact
  · exact ((finite_of_isCompact_notMem_infty hK₁ h1).subset inter_subset_left).isCompact

end CompactUltrafilterTopology

/-! ## 3. `CompactUltrafilterDoubledCantor` -/

namespace CompactUltrafilterDoubledCantor

private theorem isOpen_range_nat : IsOpen (range nat : Set CompactUltrafilterDoubledCantor) := by
  rw [isOpen_iff]
  refine ⟨fun _ ↦ Filter.mem_of_superset Filter.univ_mem fun n _ ↦ ⟨n, rfl⟩,
    fun h ↦ (by rcases h with ⟨n, hn⟩; cases hn), ?_,
    fun c h ↦ (by rcases h with ⟨n, hn⟩; cases hn)⟩
  have : base ⁻¹' (range nat) = ∅ := by ext c; simp
  rw [this]; exact isOpen_empty

private theorem isOpen_range_base : IsOpen (range base : Set CompactUltrafilterDoubledCantor) := by
  rw [isOpen_iff]
  refine ⟨fun h ↦ (by rcases h with ⟨n, ⟨c, hc⟩⟩; cases hc),
    fun h ↦ (by rcases h with ⟨c, hc⟩; cases hc), ?_,
    fun c h ↦ (by rcases h with ⟨c', hc'⟩; cases hc')⟩
  have : base ⁻¹' (range base) = univ := by ext c; simp
  rw [this]; exact isOpen_univ

private theorem isOpen_range_nat_union_infty :
    IsOpen (range nat ∪ {infty} : Set CompactUltrafilterDoubledCantor) := by
  rw [isOpen_iff]
  refine ⟨fun _ ↦ Filter.mem_of_superset Filter.univ_mem fun n _ ↦ Or.inl ⟨n, rfl⟩,
    fun _ ↦ by
      have : {n : ℕ | nat n ∉ (range nat ∪ {infty} : Set CompactUltrafilterDoubledCantor)} = ∅ := by
        ext n; simp
      rw [this]; exact finite_empty,
    ?_, fun c hc ↦ (by
      rcases hc with ⟨n, hn⟩ | h
      · cases hn
      · rw [mem_singleton_iff] at h; cases h)⟩
  have : base ⁻¹' (range nat ∪ {infty}) = ∅ := by ext c; simp
  rw [this]; exact isOpen_empty

private theorem isOpenEmbedding_base :
    IsOpenEmbedding (base : (ℕ → Bool) → CompactUltrafilterDoubledCantor) where
  injective := fun _ _ h ↦ by cases h; rfl
  eq_induced := by
    refine TopologicalSpace.ext_iff.mpr fun W ↦ ⟨fun hW ↦ ?_, fun hW ↦ ?_⟩
    · refine ⟨base '' W, ?_, preimage_image_eq W (fun _ _ h ↦ by cases h; rfl)⟩
      rw [isOpen_iff]
      refine ⟨fun h ↦ (by rcases h with ⟨n, ⟨c, _, hc⟩⟩; cases hc),
        fun h ↦ (by rcases h with ⟨c, _, hc⟩; cases hc), ?_,
        fun c h ↦ (by rcases h with ⟨c', _, hc'⟩; cases hc')⟩
      rwa [preimage_image_eq W (fun _ _ h ↦ by cases h; rfl)]
    · rcases hW with ⟨U, hUo, rfl⟩
      exact hUo.2.2.1
  isOpen_range := isOpen_range_base

/-- `CompactUltrafilterDoubledCantor` is separable. -/
theorem separableSpace : SeparableSpace CompactUltrafilterDoubledCantor := by
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense (ℕ → Bool)
  refine ⟨⟨range nat ∪ base '' D, (countable_range nat).union (hDc.image base), ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨x, hxU⟩ := hUne
  cases x with
  | infty =>
    have hfin := hUo.2.1 hxU
    have hmem : {n : ℕ | nat n ∈ U} ∈ (hyperfilter ℕ : Filter ℕ) :=
      hyperfilter_le_cofinite (mem_cofinite.mpr hfin)
    obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hmem
    exact ⟨nat n, hn, Or.inl ⟨n, rfl⟩⟩
  | nat k =>
    exact ⟨nat k, hxU, Or.inl ⟨k, rfl⟩⟩
  | base c =>
    obtain ⟨c', hc'U, hc'D⟩ := hDd.inter_open_nonempty (base ⁻¹' U) hUo.2.2.1 ⟨c, hxU⟩
    exact ⟨base c', hc'U, Or.inr ⟨c', hc'D, rfl⟩⟩
  | dup c =>
    obtain ⟨_, _, _, _, _, hu⟩ := hUo.2.2.2 c hxU
    obtain ⟨n, hn⟩ := Filter.nonempty_of_mem hu
    exact ⟨nat n, hn, Or.inl ⟨n, rfl⟩⟩

/-- `CompactUltrafilterDoubledCantor` does not have unique sequential limits. -/
theorem not_uniqueSequentialLimitsSpace :
    ¬UniqueSequentialLimitsSpace CompactUltrafilterDoubledCantor := by
  intro h
  let c₀ : ℕ → Bool := fun _ ↦ false
  let seq : ℕ → (ℕ → Bool) := fun n k ↦ decide (k = n)
  have hseq_ne (n : ℕ) : seq n ≠ c₀ := by
    intro he
    have := congrFun he n
    simp [seq, c₀] at this
  have hseq_tend : Tendsto seq atTop (𝓝 c₀) := by
    rw [tendsto_pi_nhds]
    intro k
    refine tendsto_atTop_of_eventually_const (i₀ := k + 1) fun n hn ↦ ?_
    simp only [seq, c₀, decide_eq_false_iff_not]
    omega
  have h1 : Tendsto (fun n ↦ base (seq n)) atTop (𝓝 (base c₀)) :=
    continuous_base.continuousAt.tendsto.comp hseq_tend
  have h2 : Tendsto (fun n ↦ base (seq n)) atTop (𝓝 (dup c₀)) := by
    rw [tendsto_nhds]
    intro U hUo hdupU
    obtain ⟨W, hWo, hc₀W, _, hbW, _⟩ := hUo.2.2.2 c₀ hdupU
    exact (hseq_tend.eventually (hWo.mem_nhds hc₀W)).mono fun n hn ↦ hbW (seq n) hn (hseq_ne n)
  have heq := h.eq_of_tendsto h1 h2
  cases heq

private theorem exists_strictMono_of_infinite {S : Set ℕ} (hS : S.Infinite) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∀ n, φ n ∈ S := by
  have step : ∀ N : ℕ, ∃ n > N, n ∈ S := fun N ↦ by
    obtain ⟨n, hnS, hnN⟩ := (hS.sdiff (finite_Iic N)).nonempty
    exact ⟨n, not_le.mp hnN, hnS⟩
  let φ : ℕ → ℕ := Nat.rec (hS.nonempty.choose) fun _ prev ↦ (step prev).choose
  refine ⟨φ, strictMono_nat_of_lt_succ fun n ↦ (step (φ n)).choose_spec.1, fun n ↦ ?_⟩
  cases n with
  | zero => exact hS.nonempty.choose_spec
  | succ n => exact (step (φ n)).choose_spec.2

/-- `CompactUltrafilterDoubledCantor` is sequentially compact. -/
theorem seqCompactSpace : SeqCompactSpace CompactUltrafilterDoubledCantor := by
  rw [← isSeqCompact_univ_iff]
  intro u _
  have hcov : (univ : Set ℕ) =
      {n | u n = infty} ∪ {n | ∃ k, u n = nat k} ∪
      {n | ∃ c, u n = base c} ∪ {n | ∃ c, u n = dup c} := by
    ext n
    simp only [mem_univ, mem_union, mem_ofPred_eq, true_iff]
    cases u n with
    | infty => exact Or.inl (Or.inl (Or.inl rfl))
    | nat k => exact Or.inl (Or.inl (Or.inr ⟨k, rfl⟩))
    | base c => exact Or.inl (Or.inr ⟨c, rfl⟩)
    | dup c => exact Or.inr ⟨c, rfl⟩
  have hinf_or :
      {n | u n = infty}.Infinite ∨ {n | ∃ k, u n = nat k}.Infinite ∨
      {n | ∃ c, u n = base c}.Infinite ∨ {n | ∃ c, u n = dup c}.Infinite := by
    by_contra h
    push Not at h
    rcases h with ⟨h1, h2, h3, h4⟩
    exact infinite_univ (hcov ▸ ((h1.union h2).union h3).union h4)
  rcases hinf_or with h1 | h2 | h3 | h4
  · obtain ⟨φ, hφ_mono, hφ⟩ := exists_strictMono_of_infinite h1
    refine ⟨infty, mem_univ _, φ, hφ_mono, ?_⟩
    exact tendsto_const_nhds.congr fun n ↦ (hφ n).symm
  · obtain ⟨φ, hφ_mono, hφ⟩ := exists_strictMono_of_infinite h2
    choose a ha using hφ
    by_cases hrep : ∃ m : ℕ, {n | a n = m}.Infinite
    · obtain ⟨m, hm⟩ := hrep
      obtain ⟨ψ, hψ_mono, hψ⟩ := exists_strictMono_of_infinite hm
      refine ⟨nat m, mem_univ _, φ ∘ ψ, hφ_mono.comp hψ_mono, ?_⟩
      exact tendsto_const_nhds.congr fun n ↦ by
        change nat m = u (φ (ψ n))
        rw [ha (ψ n), hψ n]
    · push Not at hrep
      refine ⟨infty, mem_univ _, φ, hφ_mono, ?_⟩
      rw [tendsto_nhds]
      intro U hUo hinfU
      have hfin : {k : ℕ | nat k ∉ U}.Finite := hUo.2.1 hinfU
      have hfin_n : {n : ℕ | nat (a n) ∉ U}.Finite := by
        have hEq : {n : ℕ | nat (a n) ∉ U} = ⋃ k ∈ {k | nat k ∉ U}, {n | a n = k} := by
          ext n; simp
        rw [hEq]
        exact hfin.biUnion fun k _ ↦ hrep k
      obtain ⟨N, hN⟩ := hfin_n.bddAbove
      exact eventually_atTop.mpr ⟨N + 1, fun n hn ↦ by
        rw [Function.comp, ha n]
        by_contra hnot
        have : n ≤ N := hN hnot
        omega⟩
  · obtain ⟨φ, hφ_mono, hφ⟩ := exists_strictMono_of_infinite h3
    choose c hc using hφ
    obtain ⟨c₀, _, ψ, hψ_mono, hψ⟩ := isSeqCompact_univ (x := c) fun _ ↦ mem_univ _
    refine ⟨base c₀, mem_univ _, φ ∘ ψ, hφ_mono.comp hψ_mono, ?_⟩
    have hcont := continuous_base.continuousAt.tendsto.comp hψ
    exact hcont.congr fun n ↦ (hc (ψ n)).symm
  · obtain ⟨φ, hφ_mono, hφ⟩ := exists_strictMono_of_infinite h4
    choose c hc using hφ
    obtain ⟨c₀, _, ψ, hψ_mono, hψ⟩ := isSeqCompact_univ (x := c) fun _ ↦ mem_univ _
    refine ⟨dup c₀, mem_univ _, φ ∘ ψ, hφ_mono.comp hψ_mono, ?_⟩
    have hcont := continuous_dup.continuousAt.tendsto.comp hψ
    exact hcont.congr fun n ↦ (hc (ψ n)).symm

private theorem eventually_eq_of_tendsto_nat {u : ℕ → CompactUltrafilterDoubledCantor} {k : ℕ}
    (hu : Tendsto u atTop (𝓝 (nat k))) : ∀ᶠ n in atTop, u n = nat k := by
  have hev_nat : ∀ᶠ n in atTop, u n ∈ range nat :=
    hu.eventually (isOpen_range_nat.mem_nhds ⟨k, rfl⟩)
  let proj : CompactUltrafilterDoubledCantor → CompactUltrafilterTopology
    | .infty => .infty
    | .nat n => .nat n
    | .base _ => .infty
    | .dup _ => .infty
  have hcont : ContinuousAt proj (nat k) := by
    rw [ContinuousAt, tendsto_nhds]
    intro V hVo hkV
    rcases hVo with rfl | ⟨huV, _⟩
    · exact hkV.elim
    · let W : Set CompactUltrafilterDoubledCantor :=
        nat '' {n | CompactUltrafilterTopology.nat n ∈ V}
      have hWo : IsOpen W := by
        rw [isOpen_iff]
        refine ⟨fun _ ↦ Filter.mem_of_superset huV fun n hn ↦ ⟨n, hn, rfl⟩,
          fun h ↦ (by rcases h with ⟨_, _, h⟩; cases h), ?_,
          fun _ h ↦ (by rcases h with ⟨_, _, h⟩; cases h)⟩
        have : base ⁻¹' W = ∅ := by ext c; simp [W]
        rw [this]; exact isOpen_empty
      exact Filter.mem_of_superset (hWo.mem_nhds ⟨k, hkV, rfl⟩) fun x ⟨n, hn, hx⟩ ↦ by
        subst hx; exact hn
  have hp := CompactUltrafilterTopology.eventually_eq_of_tendsto_nat (hcont.tendsto.comp hu)
  exact (hev_nat.and hp).mono fun n ⟨⟨m, hm⟩, hpm⟩ ↦ by
    change proj (u n) = CompactUltrafilterTopology.nat k at hpm
    rw [← hm] at hpm ⊢
    have : m = k := CompactUltrafilterTopology.nat_injective hpm
    rw [this]

/-- `CompactUltrafilterDoubledCantor` is not sequential. -/
theorem not_sequentialSpace : ¬SequentialSpace CompactUltrafilterDoubledCantor := by
  intro h
  have hseqcl : IsSeqClosed ({nat 0}ᶜ : Set CompactUltrafilterDoubledCantor) := by
    intro u x hu hlim hx
    rw [mem_singleton_iff] at hx
    subst hx
    obtain ⟨n, hn⟩ := (eventually_eq_of_tendsto_nat hlim).exists
    exact hu n hn
  have hcl : IsClosed ({nat 0}ᶜ : Set CompactUltrafilterDoubledCantor) := hseqcl.isClosed
  have hop : IsOpen ({nat 0} : Set CompactUltrafilterDoubledCantor) := by
    simpa only [compl_compl] using hcl.isOpen_compl
  have hu := hop.1 ⟨0, rfl⟩
  have hEq : {n : ℕ | nat n ∈ ({nat 0} : Set CompactUltrafilterDoubledCantor)} = {0} := by
    ext n; simp
  rw [hEq] at hu
  exact not_mem_hyperfilter_of_finite (finite_singleton 0) hu

/-- `CompactUltrafilterDoubledCantor` has countable tightness. -/
theorem countablyTightSpace : CountablyTightSpace CompactUltrafilterDoubledCantor := by
  refine ⟨fun A x hx ↦ ?_⟩
  cases x with
  | nat k =>
    refine ⟨A ∩ range nat, inter_subset_left, (countable_range nat).mono inter_subset_right, ?_⟩
    rw [mem_closure_iff] at hx ⊢
    intro U hUo hkU
    obtain ⟨y, ⟨hyU, hyN⟩, hyA⟩ := hx (U ∩ range nat) (hUo.inter isOpen_range_nat) ⟨hkU, ⟨k, rfl⟩⟩
    exact ⟨y, hyU, hyA, hyN⟩
  | infty =>
    refine ⟨A ∩ (range nat ∪ {infty}), inter_subset_left,
      ((countable_range nat).union (countable_singleton infty)).mono inter_subset_right, ?_⟩
    rw [mem_closure_iff] at hx ⊢
    intro U hUo hinfU
    obtain ⟨y, ⟨hyU, hyN⟩, hyA⟩ :=
      hx (U ∩ (range nat ∪ {infty})) (hUo.inter isOpen_range_nat_union_infty) ⟨hinfU, Or.inr rfl⟩
    exact ⟨y, hyU, hyA, hyN⟩
  | base c =>
    have hcl : c ∈ closure (base ⁻¹' A) := by
      rw [mem_closure_iff] at hx ⊢
      intro W hWo hcW
      obtain ⟨y, ⟨c', hc'W, rfl⟩, hyA⟩ :=
        hx (base '' W) (isOpenEmbedding_base.isOpenMap W hWo) ⟨c, hcW, rfl⟩
      exact ⟨c', hc'W, hyA⟩
    obtain ⟨u, huA, hulim⟩ := mem_closure_iff_seq_limit.mp hcl
    refine ⟨range (fun n ↦ base (u n)), ?_, countable_range _, ?_⟩
    · rintro _ ⟨n, rfl⟩; exact huA n
    · exact mem_closure_of_tendsto (continuous_base.continuousAt.tendsto.comp hulim)
        (Eventually.of_forall fun n ↦ mem_range_self n)
  | dup c =>
    by_cases hnat : dup c ∈ closure (A ∩ range nat)
    · exact ⟨A ∩ range nat, inter_subset_left, (countable_range nat).mono inter_subset_right, hnat⟩
    · rw [mem_closure_iff] at hnat
      push Not at hnat
      obtain ⟨V, hVo, hcV, hVdisj⟩ := hnat
      obtain ⟨_, _, _, _, _, huV⟩ := hVo.2.2.2 c hcV
      have hdisj_nat : ∀ n, nat n ∈ V → nat n ∉ A := fun n hnV hnA ↦
        Set.eq_empty_iff_forall_notMem.mp hVdisj (nat n) ⟨hnV, hnA, ⟨n, rfl⟩⟩
      obtain ⟨B, hBc, _, hBbasis⟩ := TopologicalSpace.exists_countable_basis (ℕ → Bool)
      let B_c : Set (Set (ℕ → Bool)) := {W ∈ B | c ∈ W}
      have hBc' : B_c.Countable := hBc.mono fun _ h ↦ h.1
      have hpick (W : B_c) : ∃ y ∈ A, y ∈ dup '' W.val ∪ base '' (W.val \ {c}) := by
        let U : Set CompactUltrafilterDoubledCantor :=
          dup '' W.val ∪ base '' (W.val \ {c}) ∪ nat '' {n | nat n ∈ V}
        have hUo : IsOpen U := by
          have hWo : IsOpen W.val := hBbasis.isOpen W.property.1
          rw [isOpen_iff]
          refine ⟨fun _ ↦ Filter.mem_of_superset huV fun n hn ↦ Or.inr ⟨n, hn, rfl⟩,
            fun h ↦ (by rcases h with (⟨_, _, h⟩ | ⟨_, _, h⟩) | ⟨_, _, h⟩ <;> cases h),
            ?_, fun c' hc' ↦ ?_⟩
          · have hEq : base ⁻¹' U = W.val \ {c} := by
              ext c'
              simp only [U, mem_preimage, mem_union, mem_image, Set.mem_sdiff, mem_singleton_iff]
              constructor
              · rintro ((⟨_, _, h⟩ | ⟨_, h, he⟩) | ⟨_, _, h⟩)
                · cases h
                · cases he; exact h
                · cases h
              · intro h; exact Or.inl (Or.inr ⟨c', h, rfl⟩)
            rw [hEq]
            exact hWo.sdiff isClosed_singleton
          · have hc'W : c' ∈ W.val := by
              rcases hc' with (⟨c'', hc'', he⟩ | ⟨_, _, h⟩) | ⟨_, _, h⟩
              · cases he; exact hc''
              · cases h
              · cases h
            by_cases hcc : c' = c
            · subst hcc
              exact ⟨W.val, hWo, hc'W, fun d hd ↦ Or.inl (Or.inl ⟨d, hd, rfl⟩),
                fun d hd hne ↦ Or.inl (Or.inr ⟨d, ⟨hd, hne⟩, rfl⟩),
                Filter.mem_of_superset huV fun n hn ↦ Or.inr ⟨n, hn, rfl⟩⟩
            · exact ⟨W.val \ {c}, hWo.sdiff isClosed_singleton, ⟨hc'W, hcc⟩,
                fun d hd ↦ Or.inl (Or.inl ⟨d, hd.1, rfl⟩),
                fun d hd _ ↦ Or.inl (Or.inr ⟨d, hd, rfl⟩),
                Filter.mem_of_superset huV fun n hn ↦ Or.inr ⟨n, hn, rfl⟩⟩
        have hcU : dup c ∈ U := Or.inl (Or.inl ⟨c, W.property.2, rfl⟩)
        obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.mp hx U hUo hcU
        rcases hyU with hyU | ⟨n, hnV, rfl⟩
        · exact ⟨y, hyA, hyU⟩
        · exact (hdisj_nat n hnV hyA).elim
      choose y hyA hyW using hpick
      have : Countable B_c := hBc'.to_subtype
      refine ⟨range y, by rintro _ ⟨W, rfl⟩; exact hyA W, countable_range y, ?_⟩
      rw [mem_closure_iff]
      intro U hUo hcU
      obtain ⟨W₀, hW₀o, hcW₀, hdup, hbase, _⟩ := hUo.2.2.2 c hcU
      obtain ⟨W, hWB, hcW, hWsub⟩ := hBbasis.isOpen_iff.mp hW₀o c hcW₀
      refine ⟨y ⟨W, hWB, hcW⟩, ?_, mem_range_self _⟩
      rcases hyW ⟨W, hWB, hcW⟩ with ⟨d, hd, hEq⟩ | ⟨d, ⟨hd, hdc⟩, hEq⟩
      · rw [← hEq]; exact hdup d (hWsub hd)
      · rw [← hEq]; exact hbase d (hWsub hd) hdc

/-- `CompactUltrafilterDoubledCantor` is not locally compact. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace CompactUltrafilterDoubledCantor := by
  intro h
  have hnhds : range nat ∈ 𝓝 (nat 0) := isOpen_range_nat.mem_nhds ⟨0, rfl⟩
  obtain ⟨K, hKnhds, hKsub, hKcomp⟩ := h.local_compact_nhds (nat 0) _ hnhds
  let emb : CompactUltrafilterDoubledCantor → CompactUltrafilterTopology
    | .infty => .infty
    | .nat n => .nat n
    | .base _ => .infty
    | .dup _ => .infty
  have hcontOn : ContinuousOn emb (range nat) := by
    intro x hx
    obtain ⟨k, rfl⟩ := hx
    rw [ContinuousWithinAt, tendsto_nhds]
    intro V hVo hkV
    rcases hVo with rfl | ⟨huV, _⟩
    · exact hkV.elim
    · let W : Set CompactUltrafilterDoubledCantor :=
        nat '' {n | CompactUltrafilterTopology.nat n ∈ V}
      have hWo : IsOpen W := by
        rw [isOpen_iff]
        refine ⟨fun _ ↦ Filter.mem_of_superset huV fun n hn ↦ ⟨n, hn, rfl⟩,
          fun h ↦ (by rcases h with ⟨_, _, h⟩; cases h), ?_,
          fun _ h ↦ (by rcases h with ⟨_, _, h⟩; cases h)⟩
        have : base ⁻¹' W = ∅ := by ext c; simp [W]
        rw [this]; exact isOpen_empty
      exact nhdsWithin_le_nhds (Filter.mem_of_superset (hWo.mem_nhds ⟨k, hkV, rfl⟩)
        fun y ⟨n, hn, hy⟩ ↦ by subst hy; exact hn)
  have hKimg : IsCompact (emb '' K) := hKcomp.image_of_continuousOn (hcontOn.mono hKsub)
  have hnot_inf : CompactUltrafilterTopology.infty ∉ emb '' K := by
    rintro ⟨x, hxK, hxEq⟩
    obtain ⟨n, rfl⟩ := hKsub hxK
    exact CompactUltrafilterTopology.nat_ne_infty n hxEq
  have hfin_img : (emb '' K).Finite :=
    CompactUltrafilterTopology.finite_of_isCompact_notMem_infty hKimg hnot_inf
  obtain ⟨U, hUK, hUo, h0U⟩ := mem_nhds_iff.mp hKnhds
  have hu := hUo.1 ⟨0, h0U⟩
  have hfin_nat : {n : ℕ | nat n ∈ U}.Finite := by
    refine (hfin_img.preimage CompactUltrafilterTopology.nat_injective.injOn).subset ?_
    intro n hn
    exact ⟨nat n, hUK hn, rfl⟩
  exact not_mem_hyperfilter_of_finite hfin_nat hu

/-- `CompactUltrafilterDoubledCantor` is not coherent. -/
theorem not_coherentSpace : ¬CoherentSpace CompactUltrafilterDoubledCantor := by
  classical
  intro h
  let c₀ : ℕ → Bool := fun _ ↦ false
  let f : (ℕ → Bool) → CompactUltrafilterDoubledCantor :=
    fun c ↦ if c = c₀ then dup c₀ else base c
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro c
    by_cases hcc : c = c₀
    · subst hcc
      rw [ContinuousAt, tendsto_nhds]
      intro U hUo hcU
      have hdup : dup c₀ ∈ U := by simpa [f] using hcU
      obtain ⟨W, hWo, hcW, _, hbW, _⟩ := hUo.2.2.2 c₀ hdup
      exact Filter.mem_of_superset (hWo.mem_nhds hcW) fun c' hc'W ↦ by
        by_cases he : c' = c₀
        · subst he; simpa [f] using hdup
        · simpa [f, he] using hbW c' hc'W he
    · rw [ContinuousAt, tendsto_nhds]
      intro U hUo hcU
      have hbase : base c ∈ U := by simpa [f, hcc] using hcU
      have hopen : IsOpen (base ⁻¹' U ∩ {c₀}ᶜ) :=
        hUo.2.2.1.inter isClosed_singleton.isOpen_compl
      exact Filter.mem_of_superset (hopen.mem_nhds ⟨hbase, hcc⟩) fun c' ⟨hc'U, hc'ne⟩ ↦ by
        simpa [f, show c' ≠ c₀ from hc'ne] using hc'U
  have hK₁ : IsCompact (range f) := isCompact_range hf_cont
  have hK₂ : IsCompact (range base) := isCompact_range continuous_base
  have hsat : ∀ K : Set CompactUltrafilterDoubledCantor, IsSaturated K := fun K ↦
    isSaturated_iff_forall_specLE.mpr fun x hx y hxy ↦ by
      have hEq : y = x := specializes_iff_eq.mp (specLE_iff_specializes.mp hxy)
      exact hEq ▸ hx
  have hinter : IsCompact (range f ∩ range base) :=
    h.isCompact_inter _ _ hK₁ (hsat _) hK₂ (hsat _)
  have hEq : range f ∩ range base = base '' ({c₀}ᶜ : Set (ℕ → Bool)) := by
    ext x
    simp only [mem_inter_iff, mem_range, mem_image, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨⟨c, rfl⟩, ⟨c', hc'⟩⟩
      by_cases hcc : c = c₀
      · simp [f, hcc] at hc'
      · simp only [f, hcc, ↓reduceIte] at hc'
        exact ⟨c, hcc, by simp [f, hcc]⟩
    · rintro ⟨c, hcc, rfl⟩
      exact ⟨⟨c, by simp [f, hcc]⟩, ⟨c, rfl⟩⟩
  rw [hEq] at hinter
  have hcomp_compl : IsCompact ({c₀}ᶜ : Set (ℕ → Bool)) :=
    (isOpenEmbedding_base.isInducing.isCompact_iff).mpr hinter
  have hopen_sing : IsOpen ({c₀} : Set (ℕ → Bool)) := by
    simpa only [compl_compl] using hcomp_compl.isClosed.isOpen_compl
  obtain ⟨N, hN⟩ : ∃ N : ℕ, ∀ c : ℕ → Bool, (∀ k < N, c k = c₀ k) → c = c₀ := by
    rw [isOpen_pi_iff] at hopen_sing
    obtain ⟨J, U, hUo, hsub⟩ := hopen_sing c₀ rfl
    refine ⟨(J.sup id) + 1, fun c hc ↦ ?_⟩
    have hmem : c ∈ (J : Set ℕ).pi U := by
      intro k hk
      have hlt : k < (J.sup id) + 1 := Nat.lt_succ_of_le (Finset.le_sup (f := id) hk)
      rw [hc k hlt]
      exact (hUo k hk).2
    exact hsub hmem
  let c₁ : ℕ → Bool := fun k ↦ decide (k = N)
  have heq := hN c₁ fun k hk ↦ by simp [c₁, c₀, hk.ne]
  have := congrFun heq N
  simp [c₁, c₀] at this

/-- `CompactUltrafilterDoubledCantor` is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace CompactUltrafilterDoubledCantor := by
  intro h
  obtain ⟨V, hVreg, h0V, hVsub⟩ :=
    h.isTopologicalBasis.isOpen_iff.mp isOpen_range_nat (nat 0) ⟨0, rfl⟩
  have hVo : IsOpen V := h.isTopologicalBasis.isOpen hVreg
  have huV := hVo.1 ⟨0, h0V⟩
  have hsub_cl : range nat ∪ {infty} ⊆ closure V := by
    intro x hx
    rw [mem_closure_iff]
    intro W hWo hxW
    rcases hx with ⟨n, rfl⟩ | rfl
    · have huW := hWo.1 ⟨n, hxW⟩
      obtain ⟨m, hmW, hmV⟩ := Filter.nonempty_of_mem (Filter.inter_mem huW huV)
      exact ⟨nat m, hmW, hmV⟩
    · have huW : {n : ℕ | nat n ∈ W} ∈ (hyperfilter ℕ : Filter ℕ) :=
        hyperfilter_le_cofinite (mem_cofinite.mpr (hWo.2.1 hxW))
      obtain ⟨m, hmW, hmV⟩ := Filter.nonempty_of_mem (Filter.inter_mem huW huV)
      exact ⟨nat m, hmW, hmV⟩
  have hinf_int : infty ∈ interior (closure V) :=
    interior_maximal hsub_cl isOpen_range_nat_union_infty (Or.inr rfl)
  rw [hVreg] at hinf_int
  obtain ⟨n, hn⟩ := hVsub hinf_int
  cases hn

/-- `CompactUltrafilterDoubledCantor` is of the second category. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set CompactUltrafilterDoubledCantor) := by
  intro h
  rw [isMeagre_iff_countable_union_isNowhereDense] at h
  obtain ⟨S, hSnd, hSc, huniv⟩ := h
  have hmeag_cantor : IsMeagre (univ : Set (ℕ → Bool)) := by
    rw [isMeagre_iff_countable_union_isNowhereDense]
    refine ⟨(fun s ↦ base ⁻¹' s) '' S, ?_, hSc.image _, ?_⟩
    · rintro _ ⟨s, hsS, rfl⟩
      have hnd := hSnd s hsS
      rw [IsNowhereDense] at hnd ⊢
      rw [eq_empty_iff_forall_notMem]
      intro c hc
      have hopen : IsOpen (base '' interior (closure (base ⁻¹' s))) :=
        isOpenEmbedding_base.isOpenMap _ isOpen_interior
      have hsub : base '' interior (closure (base ⁻¹' s)) ⊆ closure s := by
        rintro _ ⟨c', hc', rfl⟩
        exact (continuous_base.closure_preimage_subset s) (interior_subset hc')
      have hmem : base c ∈ interior (closure s) :=
        interior_maximal hsub hopen ⟨c, hc, rfl⟩
      rw [hnd] at hmem
      exact hmem
    · intro c _
      have : base c ∈ ⋃₀ S := huniv (mem_univ _)
      obtain ⟨s, hsS, hcs⟩ := mem_sUnion.mp this
      exact mem_sUnion.mpr ⟨base ⁻¹' s, ⟨s, hsS, rfl⟩, hcs⟩
  have hres : (∅ : Set (ℕ → Bool)) ∈ residual (ℕ → Bool) := by
    rwa [IsMeagre, compl_univ] at hmeag_cantor
  exact (dense_of_mem_residual hres).nonempty.ne_empty rfl

/-- `CompactUltrafilterDoubledCantor` has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet CompactUltrafilterDoubledCantor := by
  refine ⟨⟨range nat ∪ {infty}, (countable_range nat).union (countable_singleton infty), ?_⟩⟩
  intro C hCsub hCpc
  have hproj_eq : ∀ x ∈ C, ∀ y ∈ C,
      (match x with | .base c => c | .dup c => c | _ => fun _ ↦ false) =
      (match y with | .base c => c | .dup c => c | _ => fun _ ↦ false) := by
    intro x hxC y hyC
    by_contra hne
    let proj : CompactUltrafilterDoubledCantor → (ℕ → Bool)
      | .base c => c
      | .dup c => c
      | _ => fun _ ↦ false
    obtain ⟨k, hk⟩ : ∃ k, proj x k ≠ proj y k := by
      by_contra hall; push Not at hall; exact hne (funext hall)
    let W : Set (ℕ → Bool) := {c | c k = proj x k}
    have hWo : IsOpen W := by
      change IsOpen ((fun c : ℕ → Bool ↦ c k) ⁻¹' {proj x k})
      exact (isOpen_discrete ({proj x k} : Set Bool)).preimage (continuous_apply k)
    let U : Set CompactUltrafilterDoubledCantor := base '' W ∪ dup '' W ∪ range nat
    let V : Set CompactUltrafilterDoubledCantor := base '' Wᶜ ∪ dup '' Wᶜ ∪ range nat
    have hUo : IsOpen U := by
      rw [isOpen_iff]
      refine ⟨fun _ ↦ Filter.mem_of_superset Filter.univ_mem fun n _ ↦ Or.inr ⟨n, rfl⟩,
        fun h ↦ (by rcases h with (⟨_, _, h⟩ | ⟨_, _, h⟩) | ⟨_, h⟩ <;> cases h), ?_, fun c hc ↦ ?_⟩
      · have hEq : base ⁻¹' U = W := by
          ext c; simp only [U, mem_preimage, mem_union, mem_image, mem_range]
          constructor
          · rintro ((⟨c', hc', h⟩ | ⟨_, _, h⟩) | ⟨_, h⟩)
            · cases h; exact hc'
            · cases h
            · cases h
          · intro hc; exact Or.inl (Or.inl ⟨c, hc, rfl⟩)
        rw [hEq]; exact hWo
      · have hcW : c ∈ W := by
          rcases hc with (⟨_, _, h⟩ | ⟨c', hc', h⟩) | ⟨_, h⟩
          · cases h
          · cases h; exact hc'
          · cases h
        exact ⟨W, hWo, hcW, fun d hd ↦ Or.inl (Or.inr ⟨d, hd, rfl⟩),
          fun d hd _ ↦ Or.inl (Or.inl ⟨d, hd, rfl⟩),
          Filter.mem_of_superset Filter.univ_mem fun n _ ↦ Or.inr ⟨n, rfl⟩⟩
    have hVo : IsOpen V := by
      have hWc_open : IsOpen Wᶜ := by
        change IsOpen ((fun c : ℕ → Bool ↦ c k) ⁻¹' {proj x k})ᶜ
        exact ((isClosed_discrete ({proj x k} : Set Bool)).preimage
          (continuous_apply k)).isOpen_compl
      rw [isOpen_iff]
      refine ⟨fun _ ↦ Filter.mem_of_superset Filter.univ_mem fun n _ ↦ Or.inr ⟨n, rfl⟩,
        fun h ↦ (by rcases h with (⟨_, _, h⟩ | ⟨_, _, h⟩) | ⟨_, h⟩ <;> cases h), ?_, fun c hc ↦ ?_⟩
      · have hEq : base ⁻¹' V = Wᶜ := by
          ext c; simp only [V, mem_preimage, mem_union, mem_image, mem_range]
          constructor
          · rintro ((⟨c', hc', h⟩ | ⟨_, _, h⟩) | ⟨_, h⟩)
            · cases h; exact hc'
            · cases h
            · cases h
          · intro hc; exact Or.inl (Or.inl ⟨c, hc, rfl⟩)
        rw [hEq]; exact hWc_open
      · have hcW : c ∈ Wᶜ := by
          rcases hc with (⟨_, _, h⟩ | ⟨c', hc', h⟩) | ⟨_, h⟩
          · cases h
          · cases h; exact hc'
          · cases h
        exact ⟨Wᶜ, hWc_open, hcW, fun d hd ↦ Or.inl (Or.inr ⟨d, hd, rfl⟩),
          fun d hd _ ↦ Or.inl (Or.inl ⟨d, hd, rfl⟩),
          Filter.mem_of_superset Filter.univ_mem fun n _ ↦ Or.inr ⟨n, rfl⟩⟩
    have hcov : C ⊆ U ∪ V := by
      intro z hzC
      have hznot := hCsub hzC
      cases z with
      | infty => exact (hznot (Or.inr rfl)).elim
      | nat n => exact (hznot (Or.inl ⟨n, rfl⟩)).elim
      | base c =>
        by_cases hcW : c ∈ W
        · exact Or.inl (Or.inl (Or.inl ⟨c, hcW, rfl⟩))
        · exact Or.inr (Or.inl (Or.inl ⟨c, hcW, rfl⟩))
      | dup c =>
        by_cases hcW : c ∈ W
        · exact Or.inl (Or.inl (Or.inr ⟨c, hcW, rfl⟩))
        · exact Or.inr (Or.inl (Or.inr ⟨c, hcW, rfl⟩))
    have hxU : x ∈ U := by
      have hxnot := hCsub hxC
      cases x with
      | infty => exact (hxnot (Or.inr rfl)).elim
      | nat n => exact (hxnot (Or.inl ⟨n, rfl⟩)).elim
      | base c => exact Or.inl (Or.inl ⟨c, rfl, rfl⟩)
      | dup c => exact Or.inl (Or.inr ⟨c, rfl, rfl⟩)
    have hyV : y ∈ V := by
      have hynot := hCsub hyC
      cases y with
      | infty => exact (hynot (Or.inr rfl)).elim
      | nat n => exact (hynot (Or.inl ⟨n, rfl⟩)).elim
      | base c => exact Or.inl (Or.inl ⟨c, hk.symm, rfl⟩)
      | dup c => exact Or.inl (Or.inr ⟨c, hk.symm, rfl⟩)
    obtain ⟨z, hzC, hzU, hzV⟩ := hCpc U V hUo hVo hcov ⟨x, hxC, hxU⟩ ⟨y, hyC, hyV⟩
    have hznot := hCsub hzC
    cases z with
    | infty => exact hznot (Or.inr rfl)
    | nat n => exact hznot (Or.inl ⟨n, rfl⟩)
    | base c =>
      have hcW : c ∈ W := by
        rcases hzU with (⟨c', hc', h⟩ | ⟨_, _, h⟩) | ⟨_, h⟩ <;> [cases h; cases h; cases h]
        exact hc'
      have hcWc : c ∈ Wᶜ := by
        rcases hzV with (⟨c', hc', h⟩ | ⟨_, _, h⟩) | ⟨_, h⟩ <;> [cases h; cases h; cases h]
        exact hc'
      exact hcWc hcW
    | dup c =>
      have hcW : c ∈ W := by
        rcases hzU with (⟨_, _, h⟩ | ⟨c', hc', h⟩) | ⟨_, h⟩ <;> [cases h; cases h; cases h]
        exact hc'
      have hcWc : c ∈ Wᶜ := by
        rcases hzV with (⟨_, _, h⟩ | ⟨c', hc', h⟩) | ⟨_, h⟩ <;> [cases h; cases h; cases h]
        exact hc'
      exact hcWc hcW
  intro x hxC y hyC
  have hpeq := hproj_eq x hxC y hyC
  have hxnot := hCsub hxC
  have hynot := hCsub hyC
  cases x with
  | infty => exact (hxnot (Or.inr rfl)).elim
  | nat n => exact (hxnot (Or.inl ⟨n, rfl⟩)).elim
  | base c₁ =>
    cases y with
    | infty => exact (hynot (Or.inr rfl)).elim
    | nat n => exact (hynot (Or.inl ⟨n, rfl⟩)).elim
    | base c₂ => exact congrArg base hpeq
    | dup c₂ =>
      have hc : c₁ = c₂ := hpeq
      subst hc
      have hU : IsOpen (range base) := isOpen_range_base
      have hV : IsOpen ({base c₁}ᶜ : Set CompactUltrafilterDoubledCantor) :=
        isClosed_singleton.isOpen_compl
      have hcov : C ⊆ range base ∪ {base c₁}ᶜ := fun z _ ↦ by
        by_cases hz : z = base c₁
        · exact Or.inl (hz ▸ ⟨c₁, rfl⟩)
        · exact Or.inr hz
      obtain ⟨z, hzC, ⟨c', rfl⟩, hzV⟩ :=
        hCpc _ _ hU hV hcov ⟨base c₁, hxC, ⟨c₁, rfl⟩⟩ ⟨dup c₁, hyC, fun h ↦ by cases h⟩
      have : c₁ = c' := hproj_eq (base c₁) hxC (base c') hzC
      exact (hzV (congrArg base this.symm)).elim
  | dup c₁ =>
    cases y with
    | infty => exact (hynot (Or.inr rfl)).elim
    | nat n => exact (hynot (Or.inl ⟨n, rfl⟩)).elim
    | dup c₂ => exact congrArg dup hpeq
    | base c₂ =>
      have hc : c₁ = c₂ := hpeq
      subst hc
      have hU : IsOpen (range base) := isOpen_range_base
      have hV : IsOpen ({base c₁}ᶜ : Set CompactUltrafilterDoubledCantor) :=
        isClosed_singleton.isOpen_compl
      have hcov : C ⊆ range base ∪ {base c₁}ᶜ := fun z _ ↦ by
        by_cases hz : z = base c₁
        · exact Or.inl (hz ▸ ⟨c₁, rfl⟩)
        · exact Or.inr hz
      obtain ⟨z, hzC, ⟨c', rfl⟩, hzV⟩ :=
        hCpc _ _ hU hV hcov ⟨base c₁, hyC, ⟨c₁, rfl⟩⟩ ⟨dup c₁, hxC, fun h ↦ by cases h⟩
      have : c₁ = c' := hproj_eq (dup c₁) hxC (base c') hzC
      exact (hzV (congrArg base this.symm)).elim

end CompactUltrafilterDoubledCantor

/-! ## 4. `DeletedFortCube` -/

namespace Spaces.DeletedFortCube

open _root_.OnePoint
open scoped _root_.OnePoint

/-- The deleted Fort cube is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace Space := by
  have hopen : IsOpen {p : Fin 3 → OnePoint DiscreteReal | ∃ i, p i ≠ ∞} := by
    have hEq : {p : Fin 3 → OnePoint DiscreteReal | ∃ i, p i ≠ ∞} =
        ⋃ i : Fin 3, {p | p i ≠ ∞} := by ext p; simp
    rw [hEq]
    exact isOpen_iUnion fun i ↦ isClosed_singleton.isOpen_compl.preimage (continuous_apply i)
  exact hopen.isOpenEmbedding_subtypeVal.locallyCompactSpace

/-- The deleted Fort cube has the cardinality of the continuum. -/
theorem cardinality_continuum : Cardinal.mk Space = Cardinal.continuum := by
  have hD : #DiscreteReal = 𝔠 :=
    (Cardinal.mk_congr ⟨DiscreteReal.val, DiscreteReal.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩).trans
      Cardinal.mk_real
  have hOP : #(OnePoint DiscreteReal) = 𝔠 := by
    have e : OnePoint DiscreteReal ≃ Option DiscreteReal := Equiv.refl _
    rw [Cardinal.mk_congr e, Cardinal.mk_option, hD,
      Cardinal.add_one_eq Cardinal.aleph0_le_continuum]
  have hcube : #(Fin 3 → OnePoint DiscreteReal) = 𝔠 := by
    have e3 : (Fin 3 → OnePoint DiscreteReal) ≃
        OnePoint DiscreteReal × OnePoint DiscreteReal × OnePoint DiscreteReal :=
      { toFun := fun f ↦ (f 0, f 1, f 2)
        invFun := fun t ↦ ![t.1, t.2.1, t.2.2]
        left_inv := fun f ↦ by funext i; fin_cases i <;> rfl
        right_inv := fun ⟨_, _, _⟩ ↦ rfl }
    rw [Cardinal.mk_congr e3, Cardinal.mk_prod, Cardinal.mk_prod, hOP, Cardinal.lift_uzero,
      Cardinal.lift_uzero, Cardinal.mul_eq_self Cardinal.aleph0_le_continuum,
      Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
  apply le_antisymm
  · exact (Cardinal.mk_subtype_le _).trans hcube.le
  · let f : DiscreteReal → Space := fun r ↦ ⟨fun _ ↦ (r : OnePoint DiscreteReal), 0, by simp⟩
    have hf : Function.Injective f := fun a b h ↦ by
      have h0 : (a : OnePoint DiscreteReal) = (b : OnePoint DiscreteReal) :=
        congrFun (congrArg Subtype.val h) 0
      exact OnePoint.coe_injective h0
    exact hD.symm.le.trans (Cardinal.mk_le_of_injective hf)

private theorem isOpen_coord_eq (i : Fin 3) (r : DiscreteReal) :
    IsOpen {q : Space | q.val i = (r : OnePoint DiscreteReal)} := by
  have h1 : IsOpen ({(r : OnePoint DiscreteReal)} : Set (OnePoint DiscreteReal)) :=
    (OnePoint.isOpen_iff_of_notMem (by simp)).mpr (isOpen_discrete _)
  exact h1.preimage (f := fun q : Space ↦ q.val i)
    ((continuous_apply i).comp continuous_subtypeVal)

/-- The deleted Fort cube is not pseudocompact. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace Space := by
  classical
  intro h
  let diag (n : ℕ) : Space :=
    ⟨fun _ ↦ ((DiscreteReal.mk (n : ℝ)) : OnePoint DiscreteReal), 0, by simp⟩
  let f : Space → ℝ := fun p ↦ if h : ∃ n : ℕ, p = diag n then (h.choose : ℝ) else 0
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro p
    by_cases hp : ∃ n : ℕ, p = diag n
    · obtain ⟨n, rfl⟩ := hp
      have hiso : IsOpen ({diag n} : Set Space) := by
        have hEq : ({diag n} : Set Space) =
            ⋂ i : Fin 3, {q : Space |
              q.val i = ((DiscreteReal.mk (n : ℝ)) : OnePoint DiscreteReal)} := by
          ext q
          simp only [mem_singleton_iff, mem_iInter, mem_ofPred_eq, Subtype.ext_iff,
            funext_iff, diag]
        rw [hEq]
        exact isOpen_iInter_of_finite fun i ↦ isOpen_coord_eq i _
      exact (continuousAt_const (y := f (diag n))).congr
        (Filter.mem_of_superset (hiso.mem_nhds rfl) fun q hq ↦ by
          change f (diag n) = f q
          rw [mem_singleton_iff.mp hq])
    · obtain ⟨i, hi⟩ := p.property
      cases hpi : p.val i with
      | infty => exact (hi hpi).elim
      | coe r =>
        let V : Set Space :=
          if hr : ∃ n : ℕ, r = DiscreteReal.mk (n : ℝ) then
            {q | q.val i = (r : OnePoint DiscreteReal)} \ {diag hr.choose}
          else
            {q | q.val i = (r : OnePoint DiscreteReal)}
        have hVo : IsOpen V := by
          dsimp [V]
          split_ifs
          · exact (isOpen_coord_eq i r).sdiff isClosed_singleton
          · exact isOpen_coord_eq i r
        have hpV : p ∈ V := by
          dsimp [V]
          split_ifs with hr
          · exact ⟨hpi, fun hEq ↦ hp ⟨hr.choose, hEq⟩⟩
          · exact hpi
        have hVzero : ∀ q ∈ V, f q = 0 := by
          intro q hq
          have hnot : ¬∃ n : ℕ, q = diag n := by
            rintro ⟨n, rfl⟩
            dsimp [V] at hq
            split_ifs at hq with hr
            · have hrn : DiscreteReal.mk (n : ℝ) = r := OnePoint.coe_injective hq.1
              have hEqn : n = hr.choose := by
                have := congrArg DiscreteReal.val (hrn.trans hr.choose_spec)
                dsimp at this
                exact_mod_cast this
              exact hq.2 (mem_singleton_iff.mpr (by rw [hEqn]))
            · exact hr ⟨n, (OnePoint.coe_injective hq).symm⟩
          simp [f, hnot]
        exact (continuousAt_const (y := (0 : ℝ))).congr
          (Filter.mem_of_superset (hVo.mem_nhds hpV) fun q hq ↦ (hVzero q hq).symm)
  obtain ⟨⟨M, hM⟩, _⟩ := h.bddAbove_and_bddBelow_range ⟨f, hf_cont⟩
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hfn : f (diag n) = (n : ℝ) := by
    have hex : ∃ m : ℕ, diag n = diag m := ⟨n, rfl⟩
    simp only [f, hex, ↓reduceDIte]
    have hEq : hex.choose = n := by
      have h0 := congrFun (congrArg Subtype.val hex.choose_spec) 0
      have h1 := congrArg DiscreteReal.val (OnePoint.coe_injective h0)
      dsimp at h1
      exact_mod_cast h1.symm
    rw [hEq]
  have hle : (n : ℝ) ≤ M := hfn ▸ hM (mem_range_self (diag n))
  linarith

/-- The deleted Fort cube is scattered. -/
theorem scatteredSpace : ScatteredSpace Space := by
  classical
  rw [scatteredSpace_iff_exists_isolated]
  intro S hS
  let score (p : Space) : ℕ := (Finset.univ.filter fun i : Fin 3 ↦ p.val i ≠ ∞).card
  obtain ⟨p, hpS, hmax⟩ : ∃ p ∈ S, ∀ q ∈ S, score q ≤ score p := by
    have hne : (score '' S).Nonempty := hS.image score
    have hbdd : BddAbove (score '' S) := ⟨3, by
      rintro _ ⟨q, _, rfl⟩
      exact (Finset.card_le_univ _).trans (by simp)⟩
    obtain ⟨p, hpS, hpEq⟩ := Nat.sSup_mem hne hbdd
    exact ⟨p, hpS, fun q hq ↦ hpEq.symm ▸ le_csSup hbdd ⟨q, hq, rfl⟩⟩
  let J : Finset (Fin 3) := Finset.univ.filter fun i : Fin 3 ↦ p.val i ≠ ∞
  let U : Set Space := {q | ∀ i ∈ J, q.val i = p.val i}
  have hUo : IsOpen U := by
    have hEq : U = ⋂ i ∈ J, {q : Space | q.val i = p.val i} := by ext q; simp [U]
    rw [hEq]
    refine isOpen_biInter_finset fun i hi ↦ ?_
    have hne : p.val i ≠ ∞ := (Finset.mem_filter.mp hi).2
    cases hpi : p.val i with
    | infty => exact (hne hpi).elim
    | coe r => exact isOpen_coord_eq i r
  refine ⟨p, hpS, U, hUo.mem_nhds (fun _ _ ↦ rfl), ?_⟩
  rintro q ⟨hqU, hqS⟩
  apply Subtype.ext
  funext i
  by_cases hi : i ∈ J
  · exact hqU i hi
  · have hpi : p.val i = ∞ := not_not.mp fun h ↦ hi (Finset.mem_filter.mpr ⟨Finset.mem_univ _, h⟩)
    rw [hpi]
    by_contra hqi
    have hsub : J ⊆ Finset.univ.filter fun j : Fin 3 ↦ q.val j ≠ ∞ := fun j hj ↦ by
      rw [Finset.mem_filter] at hj ⊢
      exact ⟨Finset.mem_univ _, (hqU j (Finset.mem_filter.mpr hj)).symm ▸ hj.2⟩
    have hssub : J ⊂ Finset.univ.filter fun j : Fin 3 ↦ q.val j ≠ ∞ :=
      Finset.ssubset_iff_subset_ne.mpr
        ⟨hsub, fun hEq ↦ hi (hEq ▸ Finset.mem_filter.mpr ⟨Finset.mem_univ _, hqi⟩)⟩
    exact (Finset.card_lt_card hssub).not_ge (hmax q hqS)

/-- The deleted Fort cube is metacompact. -/
theorem metacompactSpace : MetacompactSpace Space := by
  classical
  refine ⟨fun U hUo hUcov ↦ ?_⟩
  let S (i : Fin 3) (a : DiscreteReal) : Set Space := {p | p.val i = (a : OnePoint DiscreteReal)}
  have hSo (i : Fin 3) (a : DiscreteReal) : IsOpen (S i a) := isOpen_coord_eq i a
  have hSc (i : Fin 3) (a : DiscreteReal) : IsCompact (S i a) := by
    have hcl : IsClosed {p : Fin 3 → OnePoint DiscreteReal | p i = (a : OnePoint DiscreteReal)} :=
      isClosed_singleton.preimage (continuous_apply i)
    have hcomp : IsCompact {p : Fin 3 → OnePoint DiscreteReal |
        p i = (a : OnePoint DiscreteReal)} :=
      hcl.isCompact
    refine (IsInducing.subtypeVal
      (t := {p : Fin 3 → OnePoint DiscreteReal | ∃ i, p i ≠ ∞})).isCompact_iff.mpr ?_
    convert hcomp using 1
    ext p
    simp only [mem_image, mem_ofPred_eq, S]
    constructor
    · rintro ⟨q, hq, rfl⟩; exact hq
    · intro hp; exact ⟨⟨p, i, hp ▸ by simp⟩, hp, rfl⟩
  have hsubcov (i : Fin 3) (a : DiscreteReal) :
      ∃ F : Finset (Set Space), (∀ u ∈ F, u ∈ U) ∧ S i a ⊆ ⋃ u ∈ F, u := by
    obtain ⟨F, hFU, hFfin, hFcov⟩ := (hSc i a).elim_finite_subcover_image
      (fun u hu ↦ hUo u hu) (fun p _ ↦ by
        have : p ∈ ⋃₀ U := hUcov.symm ▸ mem_univ _
        obtain ⟨u, huU, hpu⟩ := mem_sUnion.mp this
        exact mem_biUnion huU hpu)
    exact ⟨hFfin.toFinset, fun u hu ↦ hFU (hFfin.mem_toFinset.mp hu), fun p hp ↦ by
      obtain ⟨u, huF, hpu⟩ := mem_iUnion₂.mp (hFcov hp)
      exact mem_iUnion₂.mpr ⟨u, hFfin.mem_toFinset.mpr huF, hpu⟩⟩
  choose F hFU hFcov using hsubcov
  let V : Set (Set Space) :=
    ⋃ (i : Fin 3) (a : DiscreteReal), (fun u ↦ S i a ∩ u) '' (F i a : Set (Set Space))
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨_, ⟨i, rfl⟩, _, ⟨a, rfl⟩, u, hu, rfl⟩
    exact (hSo i a).inter (hUo u (hFU i a u hu))
  · ext p
    simp only [mem_sUnion, mem_univ, iff_true]
    obtain ⟨i, hi⟩ := p.property
    cases hpi : p.val i with
    | infty => exact (hi hpi).elim
    | coe a =>
      obtain ⟨u, hu, hpu⟩ := mem_iUnion₂.mp (hFcov i a hpi)
      refine ⟨S i a ∩ u, ?_, hpi, hpu⟩
      exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨a, ⟨u, hu, rfl⟩⟩⟩
  · intro p
    let good : Set (Set Space) :=
      ⋃ i : Fin 3, match p.val i with
        | ∞ => ∅
        | (a : DiscreteReal) => (fun u ↦ S i a ∩ u) '' (F i a : Set (Set Space))
    have hgood_fin : good.Finite := finite_iUnion fun i ↦ by
      cases p.val i with
      | infty => exact finite_empty
      | coe a => exact (Finset.finite_toSet _).image _
    refine (hgood_fin.preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨v, hvV⟩ hpv
    obtain ⟨_, ⟨i, rfl⟩, _, ⟨a, rfl⟩, u, hu, rfl⟩ := hvV
    refine mem_iUnion.mpr ⟨i, ?_⟩
    have hpi : p.val i = (a : OnePoint DiscreteReal) := hpv.1
    rw [hpi]
    exact ⟨u, hu, rfl⟩
  · rintro _ ⟨_, ⟨i, rfl⟩, _, ⟨a, rfl⟩, u, hu, rfl⟩
    exact ⟨u, hFU i a u hu, inter_subset_right⟩

/-- The deleted Fort cube is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := by
  classical
  intro h
  let axisB (m : ℕ) : Space :=
    ⟨![∞, ((DiscreteReal.mk (m : ℝ)) : OnePoint DiscreteReal), ∞], 1, by simp⟩
  let F (n : ℕ) : Set Space := {p | ∃ m ≥ n, p = axisB m}
  have hFcl (n : ℕ) : IsClosed (F n) := by
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro p hp
    by_cases h1 : p.val 1 = ∞
    · obtain ⟨i, hi⟩ := p.property
      have hi1 : i ≠ 1 := fun hEq ↦ hi (hEq ▸ h1)
      cases hpi : p.val i with
      | infty => exact (hi hpi).elim
      | coe r =>
        refine ⟨{q | q.val i = (r : OnePoint DiscreteReal)}, ?_, isOpen_coord_eq i r, hpi⟩
        rintro q hq ⟨m, _, rfl⟩
        fin_cases i
        · simp [axisB] at hq
        · exact hi1 rfl
        · simp [axisB] at hq
    · cases hp1 : p.val 1 with
      | infty => exact (h1 hp1).elim
      | coe r =>
        by_cases hr : ∃ m ≥ n, r = DiscreteReal.mk (m : ℝ)
        · obtain ⟨m, hm, rfl⟩ := hr
          refine ⟨{q | q.val 1 = ((DiscreteReal.mk (m : ℝ)) : OnePoint DiscreteReal)} \ {axisB m},
            ?_, (isOpen_coord_eq 1 _).sdiff isClosed_singleton, hp1, fun hEq ↦ hp ⟨m, hm, hEq⟩⟩
          rintro q ⟨hq1, hqne⟩ ⟨m', _, rfl⟩
          have hEq : m' = m := by
            have := congrArg DiscreteReal.val (OnePoint.coe_injective hq1)
            dsimp at this
            exact_mod_cast this
          exact hqne (mem_singleton_iff.mpr (by rw [hEq]))
        · refine ⟨{q | q.val 1 = (r : OnePoint DiscreteReal)}, ?_, isOpen_coord_eq 1 r, hp1⟩
          rintro q hq1 ⟨m', hm', rfl⟩
          exact hr ⟨m', hm', (OnePoint.coe_injective hq1).symm⟩
  let U (n : ℕ) : Set Space := (F n)ᶜ
  have hcov : ⋃₀ range U = univ := by
    ext p
    simp only [mem_sUnion, mem_range, exists_exists_eq_and, mem_univ, iff_true, U, mem_compl_iff]
    by_cases h1 : ∃ m : ℕ, p = axisB m
    · obtain ⟨m, rfl⟩ := h1
      refine ⟨m + 1, ?_⟩
      rintro ⟨m', hm', hEq⟩
      have h1' := congrFun (congrArg Subtype.val hEq) 1
      have hEqm : m = m' := by
        have := congrArg DiscreteReal.val (OnePoint.coe_injective h1')
        dsimp at this
        exact_mod_cast this
      omega
    · exact ⟨0, fun ⟨m, _, hm⟩ ↦ h1 ⟨m, hm⟩⟩
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ := h.locallyFinite_refinement (range U) (countable_range U)
    (by rintro _ ⟨n, rfl⟩; exact (hFcl n).isOpen_compl) hcov
  have hex (m : ℕ) : ∃ v : V, axisB m ∈ (v : Set Space) := by
    have : axisB m ∈ ⋃₀ V := hVcov.symm ▸ mem_univ _
    obtain ⟨v, hvV, hmv⟩ := mem_sUnion.mp this
    exact ⟨⟨v, hvV⟩, hmv⟩
  choose v hv using hex
  have hfin_pre (w : V) : {m : ℕ | v m = w}.Finite := by
    obtain ⟨_, ⟨k, rfl⟩, hwk⟩ := hVref w.val w.property
    refine (finite_Iio k).subset fun m hm ↦ ?_
    change m < k
    by_contra hge
    have hmem : axisB m ∈ U k := hwk (hm ▸ hv m)
    exact hmem ⟨m, not_lt.mp hge, rfl⟩
  have hinf_range : (range v).Infinite := by
    intro hfin
    have hcovN : (univ : Set ℕ) = ⋃ w ∈ range v, {m | v m = w} := by
      ext m; simp
    exact infinite_univ (hcovN ▸ hfin.biUnion fun w _ ↦ hfin_pre w)
  have hbox (m : ℕ) : ∃ E : Set ℝ, E.Finite ∧ ∀ a : ℝ, a ∉ E →
      (⟨![((DiscreteReal.mk a) : OnePoint DiscreteReal),
          ((DiscreteReal.mk (m : ℝ)) : OnePoint DiscreteReal), ∞], 0, by simp⟩ : Space) ∈
        (v m : Set Space) := by
    obtain ⟨W, hWo, hWval⟩ := isOpen_induced_iff.mp (hVo _ (v m).property)
    have hmemW : (axisB m).val ∈ W := by
      have hvm := hv m
      rwa [← hWval] at hvm
    obtain ⟨B, hB, hBW⟩ := isOpen_pi_iff'.mp hWo (axisB m).val hmemW
    have h0inf : (∞ : OnePoint DiscreteReal) ∈ B 0 := (hB 0).2
    have hfin0 : (((↑) : DiscreteReal → OnePoint DiscreteReal) ⁻¹' B 0)ᶜ.Finite :=
      ((OnePoint.isOpen_iff_of_mem h0inf).mp (hB 0).1).2.finite_of_discrete
    refine ⟨DiscreteReal.val '' (((↑) ⁻¹' B 0 : Set DiscreteReal)ᶜ), hfin0.image _, fun a ha ↦ ?_⟩
    rw [← hWval]
    refine hBW fun i _ ↦ ?_
    fin_cases i
    · by_contra hnot
      exact ha ⟨DiscreteReal.mk a, hnot, rfl⟩
    · exact (hB 1).2
    · exact (hB 2).2
  choose E hEfin hEsub using hbox
  have hEcount : (⋃ m : ℕ, E m).Countable := countable_iUnion fun m ↦ (hEfin m).countable
  obtain ⟨a₀, ha₀⟩ : ∃ a₀ : ℝ, a₀ ∉ ⋃ m : ℕ, E m := by
    by_contra hall
    push Not at hall
    exact not_countable_univ (α := ℝ) (by
      rw [show (univ : Set ℝ) = ⋃ m, E m from (eq_univ_of_forall hall).symm]
      exact hEcount)
  let p₀ : Space := ⟨![((DiscreteReal.mk a₀) : OnePoint DiscreteReal), ∞, ∞], 0, by simp⟩
  obtain ⟨W, hWnhds, hWfin⟩ := hVlf p₀
  obtain ⟨W', hW'sub, hW'o, hp₀W'⟩ := mem_nhds_iff.mp hWnhds
  obtain ⟨W₀, hW₀o, hW₀val⟩ := isOpen_induced_iff.mp hW'o
  have hp₀W₀ : p₀.val ∈ W₀ := by rw [← hW₀val] at hp₀W'; exact hp₀W'
  obtain ⟨B, hB, hBW₀⟩ := isOpen_pi_iff'.mp hW₀o p₀.val hp₀W₀
  have h1inf : (∞ : OnePoint DiscreteReal) ∈ B 1 := (hB 1).2
  have hfin1 : (((↑) : DiscreteReal → OnePoint DiscreteReal) ⁻¹' B 1)ᶜ.Finite :=
    ((OnePoint.isOpen_iff_of_mem h1inf).mp (hB 1).1).2.finite_of_discrete
  let badM : Set ℕ := {m : ℕ | ((DiscreteReal.mk (m : ℝ)) : OnePoint DiscreteReal) ∉ B 1}
  have hbadM_fin : badM.Finite := by
    refine hfin1.preimage ?_
    intro m₁ _ m₂ _ hEq
    have := congrArg DiscreteReal.val hEq
    dsimp at this
    exact_mod_cast this
  have hsub_range : (range v) ⊆ (v '' badM) ∪ {w : V | ((w : Set Space) ∩ W).Nonempty} := by
    rintro _ ⟨m, rfl⟩
    by_cases hm : m ∈ badM
    · exact Or.inl ⟨m, hm, rfl⟩
    · refine Or.inr ?_
      let q : Space := ⟨![((DiscreteReal.mk a₀) : OnePoint DiscreteReal),
        ((DiscreteReal.mk (m : ℝ)) : OnePoint DiscreteReal), ∞], 0, by simp⟩
      have hqv : q ∈ (v m : Set Space) :=
        hEsub m a₀ fun ha ↦ ha₀ (mem_iUnion.mpr ⟨m, ha⟩)
      have hqW' : q ∈ W' := by
        rw [← hW₀val]
        refine hBW₀ fun i _ ↦ ?_
        fin_cases i
        · exact (hB 0).2
        · exact not_not.mp hm
        · exact (hB 2).2
      exact ⟨q, hqv, hW'sub hqW'⟩
  exact hinf_range (((hbadM_fin.image v).union hWfin).subset hsub_range)

private theorem tendsto_onePoint_of_injective {a : ℕ → DiscreteReal} (ha : Function.Injective a) :
    Tendsto (fun n ↦ (a n : OnePoint DiscreteReal)) atTop (𝓝 (∞ : OnePoint DiscreteReal)) := by
  rw [tendsto_nhds]
  intro U hUo hinfU
  have hfin : (((↑) : DiscreteReal → OnePoint DiscreteReal) ⁻¹' U)ᶜ.Finite :=
    ((OnePoint.isOpen_iff_of_mem hinfU).mp hUo).2.finite_of_discrete
  have hfinN : {n : ℕ | (a n : OnePoint DiscreteReal) ∉ U}.Finite :=
    hfin.preimage ha.injOn
  obtain ⟨N, hN⟩ := hfinN.bddAbove
  exact eventually_atTop.mpr ⟨N + 1, fun n hn ↦ by
    by_contra hnot
    have : n ≤ N := hN hnot
    omega⟩

private theorem isOpen_onePoint_compl_finite {G : Set DiscreteReal} (hG : G.Finite) :
    IsOpen ((((↑) : DiscreteReal → OnePoint DiscreteReal) '' G)ᶜ :
      Set (OnePoint DiscreteReal)) := by
  rw [OnePoint.isOpen_iff_of_mem (by simp)]
  have hEq : (((↑) : DiscreteReal → OnePoint DiscreteReal) ⁻¹' (((↑) '' G)ᶜ))ᶜ = G := by
    ext r; simp [OnePoint.coe_injective.eq_iff]
  rw [hEq]
  exact ⟨isClosed_discrete G, hG.isCompact⟩

private theorem frechet_onePoint_prod (S : Set (OnePoint DiscreteReal × OnePoint DiscreteReal))
    (p : OnePoint DiscreteReal × OnePoint DiscreteReal) (hp : p ∈ closure S) :
    ∃ u : ℕ → OnePoint DiscreteReal × OnePoint DiscreteReal,
      (∀ n, u n ∈ S) ∧ Tendsto u atTop (𝓝 p) := by
  classical
  by_cases hpS : p ∈ S
  · exact ⟨fun _ ↦ p, fun _ ↦ hpS, tendsto_const_nhds⟩
  rcases p with ⟨x, y⟩
  cases x with
  | coe a =>
    cases y with
    | coe b =>
      have hiso : IsOpen ({((a : OnePoint DiscreteReal), (b : OnePoint DiscreteReal))} :
          Set (OnePoint DiscreteReal × OnePoint DiscreteReal)) := by
        rw [← singleton_prod_singleton]
        exact ((OnePoint.isOpen_iff_of_notMem (by simp)).mpr (isOpen_discrete _)).prod
          ((OnePoint.isOpen_iff_of_notMem (by simp)).mpr (isOpen_discrete _))
      obtain ⟨q, hq, hqS⟩ := mem_closure_iff.mp hp _ hiso rfl
      exact (hpS (hq ▸ hqS)).elim
    | infty =>
      let B : Set DiscreteReal :=
        {b | ((a : OnePoint DiscreteReal), (b : OnePoint DiscreteReal)) ∈ S}
      have hBinf : B.Infinite := by
        intro hBfin
        let U : Set (OnePoint DiscreteReal × OnePoint DiscreteReal) :=
          {(a : OnePoint DiscreteReal)} ×ˢ ((↑) '' B)ᶜ
        have hUo : IsOpen U :=
          ((OnePoint.isOpen_iff_of_notMem (by simp)).mpr (isOpen_discrete _)).prod
            (isOpen_onePoint_compl_finite hBfin)
        obtain ⟨⟨q1, q2⟩, ⟨hq1, hq2⟩, hqS⟩ := mem_closure_iff.mp hp U hUo ⟨rfl, by simp⟩
        rw [mem_singleton_iff] at hq1
        subst hq1
        cases q2 with
        | infty => exact hpS hqS
        | coe b => exact hq2 ⟨b, hqS, rfl⟩
      have : Infinite B := hBinf.to_subtype
      let e := Infinite.natEmbedding B
      refine ⟨fun n ↦ ((a : OnePoint DiscreteReal), ((e n).val : OnePoint DiscreteReal)),
        fun n ↦ (e n).property, ?_⟩
      exact tendsto_const_nhds.prodMk_nhds
        (tendsto_onePoint_of_injective fun _ _ h ↦ e.injective (Subtype.ext h))
  | infty =>
    cases y with
    | coe b =>
      let A : Set DiscreteReal :=
        {a | ((a : OnePoint DiscreteReal), (b : OnePoint DiscreteReal)) ∈ S}
      have hAinf : A.Infinite := by
        intro hAfin
        let U : Set (OnePoint DiscreteReal × OnePoint DiscreteReal) :=
          ((↑) '' A)ᶜ ×ˢ {(b : OnePoint DiscreteReal)}
        have hUo : IsOpen U :=
          (isOpen_onePoint_compl_finite hAfin).prod
            ((OnePoint.isOpen_iff_of_notMem (by simp)).mpr (isOpen_discrete _))
        obtain ⟨⟨q1, q2⟩, ⟨hq1, hq2⟩, hqS⟩ := mem_closure_iff.mp hp U hUo ⟨by simp, rfl⟩
        rw [mem_singleton_iff] at hq2
        subst hq2
        cases q1 with
        | infty => exact hpS hqS
        | coe a => exact hq1 ⟨a, hqS, rfl⟩
      have : Infinite A := hAinf.to_subtype
      let e := Infinite.natEmbedding A
      refine ⟨fun n ↦ (((e n).val : OnePoint DiscreteReal), (b : OnePoint DiscreteReal)),
        fun n ↦ (e n).property, ?_⟩
      exact (tendsto_onePoint_of_injective fun _ _ h ↦ e.injective (Subtype.ext h)).prodMk_nhds
        tendsto_const_nhds
    | infty =>
      let B : Set DiscreteReal := {b | (∞, (b : OnePoint DiscreteReal)) ∈ S}
      let A : Set DiscreteReal := {a | ((a : OnePoint DiscreteReal), ∞) ∈ S}
      by_cases hBinf : B.Infinite
      · have : Infinite B := hBinf.to_subtype
        let e := Infinite.natEmbedding B
        refine ⟨fun n ↦ (∞, ((e n).val : OnePoint DiscreteReal)), fun n ↦ (e n).property, ?_⟩
        exact tendsto_const_nhds.prodMk_nhds
          (tendsto_onePoint_of_injective fun _ _ h ↦ e.injective (Subtype.ext h))
      · by_cases hAinf : A.Infinite
        · have : Infinite A := hAinf.to_subtype
          let e := Infinite.natEmbedding A
          refine ⟨fun n ↦ (((e n).val : OnePoint DiscreteReal), ∞), fun n ↦ (e n).property, ?_⟩
          exact (tendsto_onePoint_of_injective fun _ _ h ↦ e.injective (Subtype.ext h)).prodMk_nhds
            tendsto_const_nhds
        · have hAfin : A.Finite := not_infinite.mp hAinf
          have hBfin : B.Finite := not_infinite.mp hBinf
          have step : ∀ F : Finset DiscreteReal,
              ∃ a b : DiscreteReal, a ∉ F ∧ b ∉ F ∧
                ((a : OnePoint DiscreteReal), (b : OnePoint DiscreteReal)) ∈ S := fun F ↦ by
            let G : Set DiscreteReal := (F : Set DiscreteReal) ∪ A ∪ B
            have hGfin : G.Finite := (F.finite_toSet.union hAfin).union hBfin
            let O : Set (OnePoint DiscreteReal) := ((↑) '' G)ᶜ
            have hOo : IsOpen O := isOpen_onePoint_compl_finite hGfin
            obtain ⟨⟨q1, q2⟩, ⟨hq1, hq2⟩, hqS⟩ :=
              mem_closure_iff.mp hp (O ×ˢ O) (hOo.prod hOo) ⟨by simp [O], by simp [O]⟩
            cases q1 with
            | infty =>
              cases q2 with
              | infty => exact (hpS hqS).elim
              | coe b => exact (hq2 ⟨b, Or.inr hqS, rfl⟩).elim
            | coe a =>
              cases q2 with
              | infty => exact (hq1 ⟨a, Or.inl (Or.inr hqS), rfl⟩).elim
              | coe b =>
                exact ⟨a, b, fun ha ↦ hq1 ⟨a, Or.inl (Or.inl ha), rfl⟩,
                  fun hb ↦ hq2 ⟨b, Or.inl (Or.inl hb), rfl⟩, hqS⟩
          let pairBuild : ℕ → (DiscreteReal × DiscreteReal) × Finset DiscreteReal :=
            Nat.rec
              (let h0 := step ∅
               ((h0.choose, h0.choose_spec.choose),
                {h0.choose, h0.choose_spec.choose}))
              fun _ p ↦
                let hn := step p.2
                ((hn.choose, hn.choose_spec.choose),
                 insert hn.choose (insert hn.choose_spec.choose p.2))
          let build : ℕ → DiscreteReal × DiscreteReal := fun n ↦ (pairBuild n).1
          have hmem (n : ℕ) :
              (((build n).1 : OnePoint DiscreteReal),
               ((build n).2 : OnePoint DiscreteReal)) ∈ S := by
            cases n with
            | zero => exact (step ∅).choose_spec.choose_spec.2.2
            | succ n => exact (step (pairBuild n).2).choose_spec.choose_spec.2.2
          have hmem_fin : ∀ i j, i ≤ j →
              (build i).1 ∈ (pairBuild j).2 ∧ (build i).2 ∈ (pairBuild j).2 := by
            intro i j hij
            induction j with
            | zero =>
              obtain rfl : i = 0 := Nat.eq_zero_of_le_zero hij
              exact ⟨Finset.mem_insert_self _ _,
                Finset.mem_insert_of_mem (Finset.mem_singleton_self _)⟩
            | succ j ih =>
              rcases eq_or_lt_of_le hij with rfl | hlt
              · exact ⟨Finset.mem_insert_self _ _,
                  Finset.mem_insert_of_mem (Finset.mem_insert_self _ _)⟩
              · obtain ⟨h1, h2⟩ := ih (Nat.lt_succ_iff.mp hlt)
                exact ⟨Finset.mem_insert_of_mem (Finset.mem_insert_of_mem h1),
                  Finset.mem_insert_of_mem (Finset.mem_insert_of_mem h2)⟩
          have hinj1 : Function.Injective (fun n ↦ (build n).1) := by
            intro i j hij
            rcases lt_trichotomy i j with hlt | rfl | hgt
            · exfalso
              cases j with
              | zero => exact (Nat.not_lt_zero i hlt).elim
              | succ j' =>
                have hmem := (hmem_fin i j' (Nat.lt_succ_iff.mp hlt)).1
                change (build i).1 = (build (j' + 1)).1 at hij
                rw [hij] at hmem
                exact (step (pairBuild j').2).choose_spec.choose_spec.1 hmem
            · rfl
            · exfalso
              cases i with
              | zero => exact (Nat.not_lt_zero j hgt).elim
              | succ i' =>
                have hmem := (hmem_fin j i' (Nat.lt_succ_iff.mp hgt)).1
                change (build (i' + 1)).1 = (build j).1 at hij
                rw [← hij] at hmem
                exact (step (pairBuild i').2).choose_spec.choose_spec.1 hmem
          have hinj2 : Function.Injective (fun n ↦ (build n).2) := by
            intro i j hij
            rcases lt_trichotomy i j with hlt | rfl | hgt
            · exfalso
              cases j with
              | zero => exact (Nat.not_lt_zero i hlt).elim
              | succ j' =>
                have hmem := (hmem_fin i j' (Nat.lt_succ_iff.mp hlt)).2
                change (build i).2 = (build (j' + 1)).2 at hij
                rw [hij] at hmem
                exact (step (pairBuild j').2).choose_spec.choose_spec.2.1 hmem
            · rfl
            · exfalso
              cases i with
              | zero => exact (Nat.not_lt_zero j hgt).elim
              | succ i' =>
                have hmem := (hmem_fin j i' (Nat.lt_succ_iff.mp hgt)).2
                change (build (i' + 1)).2 = (build j).2 at hij
                rw [← hij] at hmem
                exact (step (pairBuild i').2).choose_spec.choose_spec.2.1 hmem
          exact ⟨fun n ↦
              (((build n).1 : OnePoint DiscreteReal),
               ((build n).2 : OnePoint DiscreteReal)),
            hmem, (tendsto_onePoint_of_injective hinj1).prodMk_nhds
              (tendsto_onePoint_of_injective hinj2)⟩

/-- The deleted Fort cube is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace : FrechetUrysohnSpace Space := by
  refine ⟨fun S p hp ↦ ?_⟩
  obtain ⟨i₀, hi₀⟩ := p.property
  let U : Set Space := {q | q.val i₀ = p.val i₀}
  have hUo : IsOpen U := by
    cases hpi : p.val i₀ with
    | infty => exact (hi₀ hpi).elim
    | coe r =>
      simpa [U, hpi] using isOpen_coord_eq i₀ r
  let j₁ : Fin 3 := if i₀ = 0 then 1 else 0
  let j₂ : Fin 3 := if i₀ = 2 then 1 else 2
  let toProd (q : Space) : OnePoint DiscreteReal × OnePoint DiscreteReal := (q.val j₁, q.val j₂)
  let fromProd (xy : OnePoint DiscreteReal × OnePoint DiscreteReal) : Space :=
    ⟨fun k ↦ if k = i₀ then p.val i₀ else if k = j₁ then xy.1 else xy.2,
     i₀, by simp [hi₀]⟩
  have hfrom_cont : Continuous fromProd := by
    refine Continuous.subtype_mk (continuous_pi fun k ↦ ?_) _
    split_ifs
    · exact continuous_const
    · exact continuous_fst
    · exact continuous_snd
  have hto_cont : Continuous toProd :=
    ((continuous_apply j₁).comp continuous_subtypeVal).prodMk
      ((continuous_apply j₂).comp continuous_subtypeVal)
  have hfrom_to : ∀ q ∈ U, fromProd (toProd q) = q := by
    intro q hq
    apply Subtype.ext
    funext k
    fin_cases i₀ <;> fin_cases k <;>
      simp only [fromProd, toProd, j₁, j₂, U, Fin.isValue, Fin.zero_eta, Fin.mk_one,
        Fin.reduceFinMk, ↓reduceIte, ne_eq, zero_ne_one, one_ne_zero, Fin.reduceEq] at hq ⊢ <;>
      exact hq.symm
  have hto_cl : toProd p ∈ closure (toProd '' (S ∩ U)) := by
    rw [mem_closure_iff]
    intro W hWo hpW
    obtain ⟨q, ⟨hqW, hqU⟩, hqS⟩ :=
      mem_closure_iff.mp hp (toProd ⁻¹' W ∩ U) ((hWo.preimage hto_cont).inter hUo) ⟨hpW, rfl⟩
    exact ⟨toProd q, hqW, q, ⟨hqS, hqU⟩, rfl⟩
  obtain ⟨u, huS, hulim⟩ := frechet_onePoint_prod (toProd '' (S ∩ U)) (toProd p) hto_cl
  refine ⟨fun n ↦ fromProd (u n), fun n ↦ ?_, ?_⟩
  · dsimp only
    obtain ⟨q, ⟨hqS, hqU⟩, hqEq⟩ := huS n
    rw [← hqEq, hfrom_to q hqU]
    exact hqS
  · have hlim := hfrom_cont.continuousAt.tendsto.comp hulim
    rwa [hfrom_to p rfl] at hlim

end Spaces.DeletedFortCube

/-! ## 5. `ScatteredOmegaOneInterval` & `ScatteredOmegaOneDoubleTop` -/

namespace ScatteredOmegaOneInterval

private theorem cardinal_unitInterval : #unitInterval = 𝔠 :=
  Cardinal.mk_Icc_real (a := (0 : ℝ)) (b := 1) zero_lt_one

/-- `ScatteredOmegaOneInterval` has the cardinality of the continuum. -/
theorem cardinality_continuum : Cardinal.mk ScatteredOmegaOneInterval = Cardinal.continuum := by
  let e : ScatteredOmegaOneInterval ≃ unitInterval × OmegaOne :=
    { toFun := fun p ↦ (p.coord, p.level)
      invFun := fun q ↦ ⟨q.1, q.2⟩
      left_inv := fun ⟨_, _⟩ ↦ rfl
      right_inv := fun ⟨_, _⟩ ↦ rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_prod, cardinal_unitInterval, Cardinal.lift_uzero]
  have hω₁ : #OmegaOne = ℵ₁ := by
    simp [OmegaOne]
  rw [hω₁, Cardinal.lift_uzero, Cardinal.mul_eq_left Cardinal.aleph0_le_continuum
    Cardinal.aleph_one_le_continuum
    (Cardinal.aleph0_pos.trans Cardinal.aleph0_lt_aleph_one).ne']

/-- `ScatteredOmegaOneInterval` does not satisfy the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set ScatteredOmegaOneInterval),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro h
  let f : unitInterval → Set ScatteredOmegaOneInterval := fun t ↦ {⟨t, ⊥⟩}
  have hf_inj : Function.Injective f := fun s t hst ↦ by
    have : (⟨s, ⊥⟩ : ScatteredOmegaOneInterval) ∈ f t := hst ▸ rfl
    exact congrArg ScatteredOmegaOneInterval.coord (mem_singleton_iff.mp this)
  have hcount : (range f).Countable := by
    apply h (range f)
    · rintro _ ⟨t, rfl⟩
      refine ⟨⟨fun s α β hp hβα ↦ ?_, fun s α hp hα ↦ ?_⟩, singleton_nonempty _⟩
      · have hα : α = ⊥ := congrArg ScatteredOmegaOneInterval.level (mem_singleton_iff.mp hp)
        exact (not_lt_bot (hα ▸ hβα)).elim
      · have hα' : α = ⊥ := congrArg ScatteredOmegaOneInterval.level (mem_singleton_iff.mp hp)
        exact ((hα'.symm ▸ hα).false).elim
    · rintro _ ⟨s, rfl⟩ _ ⟨t, rfl⟩ hne
      change Disjoint ({⟨s, ⊥⟩} : Set ScatteredOmegaOneInterval) {⟨t, ⊥⟩}
      rw [Set.disjoint_singleton]
      intro hEq
      exact hne (congrArg f (congrArg ScatteredOmegaOneInterval.coord hEq))
  have : Countable unitInterval :=
    (countable_univ_iff.mp (by
      have hpre := hcount.preimage (f := f) hf_inj
      rwa [preimage_range] at hpre))
  have hle : #unitInterval ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [cardinal_unitInterval] at hle
  exact (Cardinal.aleph0_lt_continuum).not_ge hle

/-- `ScatteredOmegaOneInterval` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet ScatteredOmegaOneInterval := by
  rintro ⟨D, hDc, hDtd⟩
  have himg : (coord '' D).Countable := hDc.image coord
  obtain ⟨t, ht⟩ : ∃ t : unitInterval, t ∉ coord '' D := by
    by_contra hall
    push Not at hall
    have : Countable unitInterval :=
      (countable_univ_iff.mp ((eq_univ_of_forall hall).symm ▸ himg))
    have hle : #unitInterval ≤ ℵ₀ := Cardinal.mk_le_aleph0
    rw [cardinal_unitInterval] at hle
    exact Cardinal.aleph0_lt_continuum.not_ge hle
  let C : Set ScatteredOmegaOneInterval := {⟨t, ⊥⟩, ⟨t, Order.succ ⊥⟩}
  have hCsub : C ⊆ Dᶜ := by
    rintro p (rfl | rfl) hpD <;> exact ht ⟨_, hpD, rfl⟩
  have hCpc : IsPreconnected C := isPreconnected_pair_of_specializes (specializes_bot_succ t)
  have hEq := hDtd C hCsub hCpc (Or.inl rfl) (Or.inr rfl)
  exact (Order.lt_succ (⊥ : OmegaOne)).ne (congrArg ScatteredOmegaOneInterval.level hEq)

/-- `ScatteredOmegaOneInterval` is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace ScatteredOmegaOneInterval := by
  intro h
  let p₁ : ScatteredOmegaOneInterval := ⟨0, Order.succ ⊥⟩
  let W : Set ScatteredOmegaOneInterval := {p₁} ∪ {p | p.level < Order.succ ⊥}
  have hWo : IsOpen W := isOpen_singleton_union_lt 0 (Order.succ ⊥)
  obtain ⟨V, hVreg, hp₁V, hVsub⟩ := h.isTopologicalBasis.isOpen_iff.mp hWo p₁ (Or.inl rfl)
  have hVo : IsOpen V := h.isTopologicalBasis.isOpen hVreg
  obtain ⟨U₀, hU₀o, h0U₀, hU₀sub⟩ := hVo.2 0 (Order.succ ⊥) hp₁V (Order.lt_succ ⊥)
  have hcl : coord ⁻¹' U₀ ⊆ closure V := by
    intro q hq
    rw [mem_closure_iff]
    intro G hGo hqG
    rcases eq_or_lt_of_le (bot_le (a := q.level)) with hbot | hpos
    · refine ⟨q, hqG, ?_⟩
      have hqEq : q = ⟨q.coord, ⊥⟩ := by ext <;> [rfl; exact hbot.symm]
      rw [hqEq]
      exact hU₀sub q.coord hq ⊥ (Order.lt_succ ⊥)
    · exact ⟨⟨q.coord, ⊥⟩, hGo.1 q.coord q.level ⊥ hqG hpos,
        hU₀sub q.coord hq ⊥ (Order.lt_succ ⊥)⟩
  let p₂ : ScatteredOmegaOneInterval := ⟨0, Order.succ (Order.succ ⊥)⟩
  have hp₂_int : p₂ ∈ interior (closure V) :=
    interior_maximal hcl (hU₀o.preimage continuous_coord) h0U₀
  rw [hVreg] at hp₂_int
  rcases hVsub hp₂_int with hEq | hlt
  · exact (Order.lt_succ (Order.succ (⊥ : OmegaOne))).ne'
      (congrArg ScatteredOmegaOneInterval.level hEq)
  · exact (Order.lt_succ (Order.succ (⊥ : OmegaOne))).not_gt hlt

private theorem exists_subIcc_disjoint_finite {a b : ℝ} (hab : a < b) {T : Set ℝ} (hT : T.Finite) :
    ∃ a' b' : ℝ, a ≤ a' ∧ a' < b' ∧ b' ≤ b ∧ Disjoint (Icc a' b') T := by
  classical
  let T' : Finset ℝ := (hT.inter_of_left (Ioo a b)).toFinset
  by_cases hne : T'.Nonempty
  · let m : ℝ := T'.min' hne
    have hm_mem : m ∈ Ioo a b :=
      ((hT.inter_of_left (Ioo a b)).mem_toFinset.mp (T'.min'_mem hne)).2
    refine ⟨(2 * a + m) / 3, (a + 2 * m) / 3, by linarith [hm_mem.1], by linarith [hm_mem.1],
      by linarith [hm_mem.1, hm_mem.2], ?_⟩
    rw [Set.disjoint_left]
    intro x hx hxT
    have hxIoo : x ∈ Ioo a b :=
      ⟨by linarith [hx.1, hm_mem.1], by linarith [hx.2, hm_mem.1, hm_mem.2]⟩
    have hxT' : x ∈ T' := (hT.inter_of_left (Ioo a b)).mem_toFinset.mpr ⟨hxT, hxIoo⟩
    have hmle : m ≤ x := T'.min'_le x hxT'
    linarith [hx.2, hm_mem.1]
  · refine ⟨(2 * a + b) / 3, (a + 2 * b) / 3, by linarith, by linarith, by linarith, ?_⟩
    rw [Set.disjoint_left]
    intro x hx hxT
    have hxIoo : x ∈ Ioo a b := ⟨by linarith [hx.1], by linarith [hx.2]⟩
    exact hne ⟨x, (hT.inter_of_left (Ioo a b)).mem_toFinset.mpr ⟨hxT, hxIoo⟩⟩

private theorem not_isCompact_of_Icc_subset :
    ∀ α : OmegaOne, ∀ (K : Set ScatteredOmegaOneInterval),
      IsCompact K → (∀ p ∈ K, p.level ≤ α) →
      ∀ (a b : ℝ), 0 ≤ a → a < b → b ≤ 1 →
      (∀ t : unitInterval, (t : ℝ) ∈ Icc a b → ⟨t, ⊥⟩ ∈ K) → False := by
  intro α
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    intro K hK hKlev a b ha0 hab hb1 hIcc
    let U : K → Set ScatteredOmegaOneInterval :=
      fun p ↦ {p.val} ∪ {q | q.level < p.val.level}
    have hUo (p : K) : IsOpen (U p) := isOpen_singleton_union_lt p.val.coord p.val.level
    have hcov : K ⊆ ⋃ p : K, U p := fun p hp ↦ mem_iUnion.mpr ⟨⟨p, hp⟩, Or.inl rfl⟩
    obtain ⟨F, hFcov⟩ := hK.elim_finite_subcover U hUo hcov
    let T : Set ℝ := (fun p : K ↦ (p.val.coord : ℝ)) '' (F : Set K)
    have hTfin : T.Finite := (Finset.finite_toSet F).image _
    obtain ⟨a', b', haa', ha'b', hb'b, hdisj⟩ := exists_subIcc_disjoint_finite hab hTfin
    let K' : Set ScatteredOmegaOneInterval :=
      K ∩ coord ⁻¹' {t : unitInterval | (t : ℝ) ∈ Icc a' b'}
    have hK'comp : IsCompact K' :=
      hK.inter_right ((isClosed_Icc.preimage continuous_subtypeVal).preimage continuous_coord)
    have hK'lt : ∀ p ∈ K', p.level < α := by
      intro p ⟨hpK, hpIcc⟩
      refine lt_of_le_of_ne (hKlev p hpK) fun hEq ↦ ?_
      obtain ⟨q, hqF, hpUq⟩ := mem_iUnion₂.mp (hFcov hpK)
      rcases hpUq with hpEq | hplt
      · rw [mem_singleton_iff] at hpEq
        subst hpEq
        exact Set.disjoint_left.mp hdisj hpIcc ⟨q, hqF, rfl⟩
      · exact (hKlev q.val q.property).not_gt (hEq ▸ hplt)
    let U' : K' → Set ScatteredOmegaOneInterval :=
      fun p ↦ {p.val} ∪ {q | q.level < p.val.level}
    have hU'o (p : K') : IsOpen (U' p) := isOpen_singleton_union_lt p.val.coord p.val.level
    have hcov' : K' ⊆ ⋃ p : K', U' p := fun p hp ↦ mem_iUnion.mpr ⟨⟨p, hp⟩, Or.inl rfl⟩
    obtain ⟨F', hF'cov⟩ := hK'comp.elim_finite_subcover U' hU'o hcov'
    have hF'ne : F'.Nonempty := by
      let t₀ : unitInterval := ⟨a', ha0.trans haa', ha'b'.le.trans (hb'b.trans hb1)⟩
      have hp₀ : ⟨t₀, ⊥⟩ ∈ K' := ⟨hIcc t₀ ⟨haa', ha'b'.le.trans hb'b⟩, ⟨le_rfl, ha'b'.le⟩⟩
      obtain ⟨q, hqF', _⟩ := mem_iUnion₂.mp (hF'cov hp₀)
      exact ⟨q, hqF'⟩
    let β : OmegaOne := F'.sup' hF'ne fun q ↦ q.val.level
    have hβα : β < α := (Finset.sup'_lt_iff hF'ne).mpr fun q _ ↦ hK'lt q.val q.property
    have hK'le : ∀ p ∈ K', p.level ≤ β := by
      intro p hp
      obtain ⟨q, hqF', hpUq⟩ := mem_iUnion₂.mp (hF'cov hp)
      have hqle : q.val.level ≤ β := Finset.le_sup' (fun r : K' ↦ r.val.level) hqF'
      rcases hpUq with hpEq | hplt
      · rw [mem_singleton_iff] at hpEq; exact hpEq ▸ hqle
      · exact hplt.le.trans hqle
    exact ih β hβα K' hK'comp hK'le a' b' (ha0.trans haa') ha'b' (hb'b.trans hb1)
      fun t ht ↦ ⟨hIcc t ⟨haa'.trans ht.1, ht.2.trans hb'b⟩, ht⟩

private theorem not_isCompact_of_open_nhds_zero {K : Set ScatteredOmegaOneInterval}
    (hK : IsCompact K) {V : Set unitInterval} (hVo : IsOpen V) (h0V : (0 : unitInterval) ∈ V)
    (hsub : ∀ t ∈ V, ⟨t, ⊥⟩ ∈ K) : False := by
  let U : K → Set ScatteredOmegaOneInterval :=
    fun p ↦ {p.val} ∪ {q | q.level < p.val.level}
  obtain ⟨F, hFcov⟩ := hK.elim_finite_subcover U
    (fun p ↦ isOpen_singleton_union_lt p.val.coord p.val.level)
    (fun p hp ↦ mem_iUnion.mpr ⟨⟨p, hp⟩, Or.inl rfl⟩)
  have hFne : F.Nonempty := by
    obtain ⟨q, hqF, _⟩ := mem_iUnion₂.mp (hFcov (hsub 0 h0V))
    exact ⟨q, hqF⟩
  let α : OmegaOne := F.sup' hFne fun q ↦ q.val.level
  have hKle : ∀ p ∈ K, p.level ≤ α := by
    intro p hp
    obtain ⟨q, hqF, hpUq⟩ := mem_iUnion₂.mp (hFcov hp)
    have hqle : q.val.level ≤ α := Finset.le_sup' (fun r : K ↦ r.val.level) hqF
    rcases hpUq with hpEq | hplt
    · rw [mem_singleton_iff] at hpEq; exact hpEq ▸ hqle
    · exact hplt.le.trans hqle
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hVo 0 h0V
  let b : ℝ := min (ε / 2) 1
  have hb0 : 0 < b := lt_min (half_pos hε) zero_lt_one
  have hb1 : b ≤ 1 := min_le_right _ _
  refine not_isCompact_of_Icc_subset α K hK hKle 0 b le_rfl hb0 hb1 fun t ht ↦ hsub t (hball ?_)
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
  change |(t : ℝ) - 0| < ε
  rw [sub_zero, abs_of_nonneg t.property.1]
  exact ht.2.trans_lt ((min_le_left _ _).trans_lt (half_lt_self hε))

/-- `ScatteredOmegaOneInterval` is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace ScatteredOmegaOneInterval := by
  intro h
  obtain ⟨K, hKcomp, hKnhds⟩ := h.exists_compact_mem_nhds ⟨0, Order.succ ⊥⟩
  obtain ⟨U, hUK, hUo, hpU⟩ := mem_nhds_iff.mp hKnhds
  obtain ⟨V, hVo, h0V, hVsub⟩ := hUo.2 0 (Order.succ ⊥) hpU (Order.lt_succ ⊥)
  exact not_isCompact_of_open_nhds_zero hKcomp hVo h0V fun t ht ↦
    hUK (hVsub t ht ⊥ (Order.lt_succ ⊥))

/-- `ScatteredOmegaOneInterval` is not locally relatively compact. -/
theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace ScatteredOmegaOneInterval := by
  intro h
  obtain ⟨U, hUo, hpU, hcl⟩ := h.exists_isOpen_isCompact_closure ⟨0, Order.succ ⊥⟩
  obtain ⟨V, hVo, h0V, hVsub⟩ := hUo.2 0 (Order.succ ⊥) hpU (Order.lt_succ ⊥)
  exact not_isCompact_of_open_nhds_zero hcl hVo h0V fun t ht ↦
    subset_closure (hVsub t ht ⊥ (Order.lt_succ ⊥))

/-- `ScatteredOmegaOneInterval` is coherent. -/
theorem coherentSpace : CoherentSpace ScatteredOmegaOneInterval := by
  refine ⟨fun K₁ K₂ hK₁ hsat₁ hK₂ hsat₂ ↦ ?_⟩
  rw [isCompact_iff_ultrafilter_le_nhds]
  intro f hf
  have h1 : (f : Filter ScatteredOmegaOneInterval) ≤ 𝓟 K₁ :=
    hf.trans (principal_mono.mpr inter_subset_left)
  have h2 : (f : Filter ScatteredOmegaOneInterval) ≤ 𝓟 K₂ :=
    hf.trans (principal_mono.mpr inter_subset_right)
  obtain ⟨p₁, hp₁K₁, hp₁⟩ := isCompact_iff_ultrafilter_le_nhds.mp hK₁ f h1
  obtain ⟨p₂, hp₂K₂, hp₂⟩ := isCompact_iff_ultrafilter_le_nhds.mp hK₂ f h2
  have hcoord : p₁.coord = p₂.coord :=
    tendsto_nhds_unique (continuous_coord.continuousAt.tendsto.comp hp₁)
      (continuous_coord.continuousAt.tendsto.comp hp₂)
  rcases le_total p₁.level p₂.level with hle | hle
  · have hspec : SpecLE p₂ p₁ := by
      rw [specLE_iff_forall_isOpen]
      intro U hUo hp₂U
      rcases eq_or_lt_of_le hle with hEq | hlt
      · have : p₁ = p₂ := ScatteredOmegaOneInterval.ext hcoord hEq
        exact this ▸ hp₂U
      · have hEq : p₁ = ⟨p₂.coord, p₁.level⟩ := ScatteredOmegaOneInterval.ext hcoord rfl
        rw [hEq]
        exact hUo.1 p₂.coord p₂.level p₁.level hp₂U hlt
    have hp₁K₂ : p₁ ∈ K₂ := isSaturated_iff_forall_specLE.mp hsat₂ p₂ hp₂K₂ p₁ hspec
    exact ⟨p₁, ⟨hp₁K₁, hp₁K₂⟩, hp₁⟩
  · have hspec : SpecLE p₁ p₂ := by
      rw [specLE_iff_forall_isOpen]
      intro U hUo hp₁U
      rcases eq_or_lt_of_le hle with hEq | hlt
      · have : p₂ = p₁ := ScatteredOmegaOneInterval.ext hcoord.symm hEq
        exact this ▸ hp₁U
      · have hEq : p₂ = ⟨p₁.coord, p₂.level⟩ := ScatteredOmegaOneInterval.ext hcoord.symm rfl
        rw [hEq]
        exact hUo.1 p₁.coord p₁.level p₂.level hp₁U hlt
    have hp₂K₁ : p₂ ∈ K₁ := isSaturated_iff_forall_specLE.mp hsat₁ p₁ hp₁K₁ p₂ hspec
    exact ⟨p₂, ⟨hp₂K₁, hp₂K₂⟩, hp₂⟩

/-- `ScatteredOmegaOneInterval` is first countable. -/
theorem firstCountableTopology : FirstCountableTopology ScatteredOmegaOneInterval := by
  refine ⟨fun ⟨t, α⟩ ↦ ?_⟩
  rcases eq_or_lt_of_le (bot_le (a := α)) with hbot | hpos
  · subst hbot
    have hiso : IsOpen ({⟨t, ⊥⟩} : Set ScatteredOmegaOneInterval) :=
      ⟨fun _ _ _ hp hlt ↦ by
         have hEq : _ = ⊥ := congrArg ScatteredOmegaOneInterval.level (mem_singleton_iff.mp hp)
         dsimp at hEq
         exact (not_lt_bot (hEq ▸ hlt)).elim,
       fun _ _ hp hpos ↦ by
         have hEq : _ = ⊥ := congrArg ScatteredOmegaOneInterval.level (mem_singleton_iff.mp hp)
         dsimp at hEq
         rw [hEq] at hpos
         exact (lt_irrefl ⊥ hpos).elim⟩
    have hnhds : 𝓝 (⟨t, ⊥⟩ : ScatteredOmegaOneInterval) = pure ⟨t, ⊥⟩ :=
      le_antisymm (le_pure_iff.mpr (hiso.mem_nhds rfl)) (pure_le_nhds _)
    rw [hnhds]
    infer_instance
  · let B (n : ℕ) : Set ScatteredOmegaOneInterval :=
      {⟨t, α⟩} ∪ {p | p.coord ∈ Metric.ball t (1 / ((n : ℝ) + 1)) ∧ p.level < α}
    have hBo (n : ℕ) : IsOpen (B n) := by
      refine ⟨fun s γ β hp hβγ ↦ ?_, fun s γ hp _ ↦ ?_⟩
      · rcases hp with hEq | ⟨hs, hγα⟩
        · rw [mem_singleton_iff] at hEq
          have hs' : s = t := congrArg ScatteredOmegaOneInterval.coord hEq
          have hγ' : γ = α := congrArg ScatteredOmegaOneInterval.level hEq
          exact Or.inr ⟨hs' ▸ Metric.mem_ball_self (by positivity), hγ' ▸ hβγ⟩
        · exact Or.inr ⟨hs, hβγ.trans hγα⟩
      · rcases hp with hEq | ⟨hs, hγα⟩
        · rw [mem_singleton_iff] at hEq
          have hs' : s = t := congrArg ScatteredOmegaOneInterval.coord hEq
          have hγ' : γ = α := congrArg ScatteredOmegaOneInterval.level hEq
          exact ⟨Metric.ball t (1 / ((n : ℝ) + 1)), Metric.isOpen_ball,
            hs' ▸ Metric.mem_ball_self (by positivity),
            fun s' hs' β hβγ ↦ Or.inr ⟨hs', hγ' ▸ hβγ⟩⟩
        · exact ⟨Metric.ball t (1 / ((n : ℝ) + 1)), Metric.isOpen_ball, hs,
            fun s' hs' β hβγ ↦ Or.inr ⟨hs', hβγ.trans hγα⟩⟩
    have hbasis : (𝓝 (⟨t, α⟩ : ScatteredOmegaOneInterval)).HasBasis (fun _ : ℕ ↦ True) B := by
      refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hn⟩ ↦
        mem_of_superset ((hBo n).mem_nhds (Or.inl rfl)) hn⟩⟩
      obtain ⟨W, hWU, hWo, hpW⟩ := mem_nhds_iff.mp hU
      obtain ⟨V, hVo, htV, hVsub⟩ := hWo.2 t α hpW hpos
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hVo t htV
      obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
      refine ⟨n, trivial, fun p hp ↦ hWU ?_⟩
      rcases hp with hEq | ⟨hpball, hplt⟩
      · rw [mem_singleton_iff] at hEq; exact hEq ▸ hpW
      · apply hVsub p.coord (hball (lt_trans (Metric.mem_ball.mp hpball) ?_)) p.level hplt
        have hposn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        rw [div_lt_iff₀ hposn]
        have hn' : 1 / ε < (n : ℝ) + 1 := by linarith
        rw [div_lt_iff₀ hε] at hn'
        linarith
    exact hbasis.isCountablyGenerated

end ScatteredOmegaOneInterval

namespace ScatteredOmegaOneDoubleTop

/-- `ScatteredOmegaOneDoubleTop` has the cardinality of the continuum. -/
theorem cardinality_continuum : Cardinal.mk ScatteredOmegaOneDoubleTop = Cardinal.continuum := by
  let e : ScatteredOmegaOneDoubleTop ≃ ScatteredOmegaOneInterval ⊕ Bool :=
    { toFun := fun | .base p => .inl p | .top b => .inr b
      invFun := fun | .inl p => .base p | .inr b => .top b
      left_inv := fun | .base _ => rfl | .top _ => rfl
      right_inv := fun | .inl _ => rfl | .inr _ => rfl }
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, ScatteredOmegaOneInterval.cardinality_continuum,
    Cardinal.lift_uzero, Cardinal.mk_fintype Bool, Fintype.card_bool, Cardinal.lift_natCast]
  exact Cardinal.add_eq_left Cardinal.aleph0_le_continuum
    ((Cardinal.natCast_lt_aleph0 (n := 2)).le.trans Cardinal.aleph0_le_continuum)

private theorem isOpenEmbedding_base :
    IsOpenEmbedding (base : ScatteredOmegaOneInterval → ScatteredOmegaOneDoubleTop) where
  injective := base_injective
  eq_induced := by
    refine TopologicalSpace.ext_iff.mpr fun U ↦ ⟨fun hU ↦ ?_, fun hU ↦ ?_⟩
    · refine ⟨base '' U, ⟨?_, fun b h ↦ (by rcases h with ⟨_, _, h⟩; cases h)⟩,
        preimage_image_eq U base_injective⟩
      rwa [preimage_image_eq U base_injective]
    · rcases hU with ⟨V, hVo, rfl⟩
      exact hVo.1
  isOpen_range := by
    refine ⟨?_, fun b h ↦ (by rcases h with ⟨_, h⟩; cases h)⟩
    have : base ⁻¹' range base = univ := eq_univ_of_forall fun p ↦ ⟨p, rfl⟩
    rw [this]; exact isOpen_univ

/-- `ScatteredOmegaOneDoubleTop` does not satisfy the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set ScatteredOmegaOneDoubleTop),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro h
  apply ScatteredOmegaOneInterval.not_ccc
  intro S hS hdisj
  have himg : ((fun s ↦ base '' s) '' S).Countable := by
    apply h ((fun s ↦ base '' s) '' S)
    · rintro _ ⟨s, hsS, rfl⟩
      exact ⟨isOpenEmbedding_base.isOpenMap s (hS s hsS).1, (hS s hsS).2.image base⟩
    · rintro _ ⟨s₁, hs₁, rfl⟩ _ ⟨s₂, hs₂, rfl⟩ hne
      change Disjoint (base '' s₁) (base '' s₂)
      exact Set.disjoint_image_of_injective base_injective
        (hdisj hs₁ hs₂ fun hEq ↦ hne (congrArg (image base) hEq))
  have hpre : (fun s ↦ base '' s) ⁻¹' ((fun s ↦ base '' s) '' S) = S :=
    Set.preimage_image_eq S (Set.image_injective.mpr base_injective)
  rw [← hpre]
  exact himg.preimage (Set.image_injective.mpr base_injective)

/-- `ScatteredOmegaOneDoubleTop` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet :
    ¬HasCountableDispersionSet ScatteredOmegaOneDoubleTop := by
  rintro ⟨D, hDc, hDtd⟩
  apply ScatteredOmegaOneInterval.not_hasCountableDispersionSet
  refine ⟨⟨base ⁻¹' D, hDc.preimage base_injective, fun C hCsub hCpc ↦ ?_⟩⟩
  have himg_sub : base '' C ⊆ Dᶜ := by
    rintro _ ⟨p, hpC, rfl⟩ hpD
    exact hCsub hpC hpD
  have himg_pc : IsPreconnected (base '' C) := hCpc.image base continuous_base.continuousOn
  have hsub := hDtd (base '' C) himg_sub himg_pc
  intro x hx y hy
  exact base_injective (hsub ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)

/-- `ScatteredOmegaOneDoubleTop` is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace ScatteredOmegaOneDoubleTop := by
  intro h
  let p₁ : ScatteredOmegaOneInterval := ⟨0, Order.succ ⊥⟩
  let W₀ : Set ScatteredOmegaOneInterval := {p₁} ∪ {p | p.level < Order.succ ⊥}
  have hWo : IsOpen (base '' W₀) :=
    isOpenEmbedding_base.isOpenMap W₀ (ScatteredOmegaOneInterval.isOpen_singleton_union_lt 0 _)
  obtain ⟨V, hVreg, hp₁V, hVsub⟩ :=
    h.isTopologicalBasis.isOpen_iff.mp hWo (base p₁) ⟨p₁, Or.inl rfl, rfl⟩
  have hVo : IsOpen V := h.isTopologicalBasis.isOpen hVreg
  obtain ⟨U₀, hU₀o, h0U₀, hU₀sub⟩ := hVo.1.2 0 (Order.succ ⊥) hp₁V (Order.lt_succ ⊥)
  have hcl : base '' (ScatteredOmegaOneInterval.coord ⁻¹' U₀) ⊆ closure V := by
    rintro _ ⟨q, hq, rfl⟩
    rw [mem_closure_iff]
    intro G hGo hqG
    rcases eq_or_lt_of_le (bot_le (a := q.level)) with hbot | hpos
    · refine ⟨base q, hqG, ?_⟩
      have hqEq : q = ⟨q.coord, ⊥⟩ := by ext <;> [rfl; exact hbot.symm]
      rw [hqEq]
      exact hU₀sub q.coord hq ⊥ (Order.lt_succ ⊥)
    · exact ⟨base ⟨q.coord, ⊥⟩, hGo.1.1 q.coord q.level ⊥ hqG hpos,
        hU₀sub q.coord hq ⊥ (Order.lt_succ ⊥)⟩
  let p₂ : ScatteredOmegaOneInterval := ⟨0, Order.succ (Order.succ ⊥)⟩
  have hp₂_int : base p₂ ∈ interior (closure V) :=
    interior_maximal hcl (isOpenEmbedding_base.isOpenMap _
      (hU₀o.preimage ScatteredOmegaOneInterval.continuous_coord)) ⟨p₂, h0U₀, rfl⟩
  rw [hVreg] at hp₂_int
  obtain ⟨q, hqW₀, hqEq⟩ := hVsub hp₂_int
  have hEq' : q = p₂ := base_injective hqEq
  subst hEq'
  rcases hqW₀ with hEq | hlt
  · exact (Order.lt_succ (Order.succ (⊥ : OmegaOne))).ne'
      (congrArg ScatteredOmegaOneInterval.level hEq)
  · exact (Order.lt_succ (Order.succ (⊥ : OmegaOne))).not_gt hlt

/-- `ScatteredOmegaOneDoubleTop` is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace ScatteredOmegaOneDoubleTop := by
  intro h
  obtain ⟨K, hKcomp, hKnhds⟩ := h.exists_compact_mem_nhds (base ⟨0, Order.succ ⊥⟩)
  obtain ⟨U, hUK, hUo, hpU⟩ := mem_nhds_iff.mp hKnhds
  obtain ⟨V, hVo, h0V, hVsub⟩ := hUo.1.2 0 (Order.succ ⊥) hpU (Order.lt_succ ⊥)
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hVo 0 h0V
  let a : ℝ := min (ε / 4) (1 / 4)
  let b : ℝ := min (ε / 2) (1 / 2)
  have ha0 : 0 < a := lt_min (by positivity) (by norm_num)
  have hab : a < b := by
    dsimp [a, b]
    apply lt_min
    · exact (min_le_left _ _).trans_lt (by linarith)
    · exact (min_le_right _ _).trans_lt (by norm_num)
  have hb1 : b ≤ 1 := (min_le_right _ _).trans (by norm_num)
  let K_top : Set ScatteredOmegaOneDoubleTop :=
    K ∩ proj ⁻¹' {t : unitInterval | (t : ℝ) ∈ Icc a b}
  have hKtop_comp : IsCompact K_top :=
    hKcomp.inter_right ((isClosed_Icc.preimage continuous_subtypeVal).preimage continuous_proj)
  have hKtop_sub : K_top ⊆ range base := by
    rintro x ⟨_, hx⟩
    cases x with
    | base p => exact ⟨p, rfl⟩
    | top c =>
      have : (0 : ℝ) ∈ Icc a b := hx
      linarith [this.1]
  have hK'_comp : IsCompact (base ⁻¹' K_top) := by
    refine isOpenEmbedding_base.isInducing.isCompact_iff.mpr ?_
    rwa [image_preimage_eq_iff.mpr hKtop_sub]
  let Cov : (base ⁻¹' K_top) → Set ScatteredOmegaOneInterval :=
    fun p ↦ {p.val} ∪ {q | q.level < p.val.level}
  obtain ⟨F, hFcov⟩ := hK'_comp.elim_finite_subcover Cov
    (fun p ↦ ScatteredOmegaOneInterval.isOpen_singleton_union_lt p.val.coord p.val.level)
    (fun p hp ↦ mem_iUnion.mpr ⟨⟨p, hp⟩, Or.inl rfl⟩)
  have hIcc : ∀ t : unitInterval, (t : ℝ) ∈ Icc a b → ⟨t, ⊥⟩ ∈ base ⁻¹' K_top := fun t ht ↦ by
    refine ⟨hUK (hVsub t (hball ?_) ⊥ (Order.lt_succ ⊥)), ht⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    change |(t : ℝ) - 0| < ε
    rw [sub_zero, abs_of_nonneg t.property.1]
    exact ht.2.trans_lt ((min_le_left _ _).trans_lt (half_lt_self hε))
  have hFne : F.Nonempty := by
    let t₀ : unitInterval := ⟨a, ha0.le, hab.le.trans hb1⟩
    obtain ⟨q, hqF, _⟩ := mem_iUnion₂.mp (hFcov (hIcc t₀ ⟨le_rfl, hab.le⟩))
    exact ⟨q, hqF⟩
  let α : OmegaOne := F.sup' hFne fun q ↦ q.val.level
  have hKle : ∀ p ∈ base ⁻¹' K_top, p.level ≤ α := by
    intro p hp
    obtain ⟨q, hqF, hpUq⟩ := mem_iUnion₂.mp (hFcov hp)
    have hqle : q.val.level ≤ α := Finset.le_sup' (fun r ↦ r.val.level) hqF
    rcases hpUq with hpEq | hplt
    · rw [mem_singleton_iff] at hpEq; exact hpEq ▸ hqle
    · exact hplt.le.trans hqle
  exact ScatteredOmegaOneInterval.not_isCompact_of_Icc_subset α (base ⁻¹' K_top) hK'_comp hKle
    a b ha0.le hab hb1 hIcc

/-- `ScatteredOmegaOneDoubleTop` is not locally relatively compact. -/
theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace ScatteredOmegaOneDoubleTop := by
  intro h
  apply not_weaklyLocallyCompactSpace
  exact ⟨fun x ↦ let ⟨U, hUo, hxU, hcl⟩ := h.exists_isOpen_isCompact_closure x
    ⟨closure U, hcl, mem_of_superset (hUo.mem_nhds hxU) subset_closure⟩⟩

/-- `ScatteredOmegaOneDoubleTop` is not coherent. -/
theorem not_coherentSpace : ¬CoherentSpace ScatteredOmegaOneDoubleTop := by
  intro h
  have hK₁ : IsCompact (saturation ({top false} : Set ScatteredOmegaOneDoubleTop)) :=
    IsCompact.saturation isCompact_singleton
  have hK₂ : IsCompact (saturation ({top true} : Set ScatteredOmegaOneDoubleTop)) :=
    IsCompact.saturation isCompact_singleton
  have hinter : IsCompact (saturation ({top false} : Set ScatteredOmegaOneDoubleTop) ∩
      saturation ({top true} : Set ScatteredOmegaOneDoubleTop)) :=
    h.isCompact_inter _ _ hK₁ (isSaturated_saturation _) hK₂ (isSaturated_saturation _)
  have hsub : ∀ α : OmegaOne, base ⟨0, α⟩ ∈
      saturation ({top false} : Set ScatteredOmegaOneDoubleTop) ∩
      saturation ({top true} : Set ScatteredOmegaOneDoubleTop) := fun α ↦ by
    constructor <;>
    · rw [mem_saturation_iff]
      refine ⟨_, rfl, specLE_iff_forall_isOpen.mpr fun U hUo hbU ↦ ?_⟩
      obtain ⟨V, _, h0V, hVsub⟩ := hUo.2 _ hbU
      exact hVsub 0 h0V α
  have hnot_top : ∀ b : Bool, top b ∉
      saturation ({top false} : Set ScatteredOmegaOneDoubleTop) ∩
      saturation ({top true} : Set ScatteredOmegaOneDoubleTop) := by
    intro b ⟨hf, ht⟩
    cases b with
    | false =>
      rw [mem_saturation_iff] at ht
      obtain ⟨_, rfl, hspec⟩ := ht
      have hopen : IsOpen ({top false}ᶜ : Set ScatteredOmegaOneDoubleTop) := by
        refine ⟨?_, fun c hc ↦ ?_⟩
        · have : base ⁻¹' ({top false}ᶜ : Set ScatteredOmegaOneDoubleTop) = univ := by
            ext p; simp
          rw [this]; exact isOpen_univ
        · exact ⟨univ, isOpen_univ, mem_univ _, fun t _ α hEq ↦ by cases hEq⟩
      exact (specLE_iff_forall_isOpen.mp hspec _ hopen (fun hEq ↦ by cases hEq)) rfl
    | true =>
      rw [mem_saturation_iff] at hf
      obtain ⟨_, rfl, hspec⟩ := hf
      have hopen : IsOpen ({top true}ᶜ : Set ScatteredOmegaOneDoubleTop) := by
        refine ⟨?_, fun c hc ↦ ?_⟩
        · have : base ⁻¹' ({top true}ᶜ : Set ScatteredOmegaOneDoubleTop) = univ := by
            ext p; simp
          rw [this]; exact isOpen_univ
        · exact ⟨univ, isOpen_univ, mem_univ _, fun t _ α hEq ↦ by cases hEq⟩
      exact (specLE_iff_forall_isOpen.mp hspec _ hopen (fun hEq ↦ by cases hEq)) rfl
  let U (α : OmegaOne) : Set ScatteredOmegaOneDoubleTop :=
    base '' {p : ScatteredOmegaOneInterval | p.level < α}
  have hUo (α : OmegaOne) : IsOpen (U α) := by
    refine isOpenEmbedding_base.isOpenMap _ ?_
    exact ⟨fun _ _ _ hp hlt ↦ hlt.trans hp,
      fun _ _ hp _ ↦ ⟨univ, isOpen_univ, mem_univ _, fun _ _ _ hlt ↦ hlt.trans hp⟩⟩
  have hcov : saturation ({top false} : Set ScatteredOmegaOneDoubleTop) ∩
      saturation ({top true} : Set ScatteredOmegaOneDoubleTop) ⊆ ⋃ α : OmegaOne, U α := by
    intro x hx
    cases x with
    | top b => exact (hnot_top b hx).elim
    | base p => exact mem_iUnion.mpr ⟨Order.succ p.level, p, Order.lt_succ p.level, rfl⟩
  obtain ⟨F, hFcov⟩ := hinter.elim_finite_subcover U hUo hcov
  have hFne : F.Nonempty := by
    obtain ⟨α, hαF, _⟩ := mem_iUnion₂.mp (hFcov (hsub ⊥))
    exact ⟨α, hαF⟩
  let γ : OmegaOne := F.sup' hFne id
  obtain ⟨α, hαF, ⟨q, hqlt, hqEq⟩⟩ := mem_iUnion₂.mp (hFcov (hsub γ))
  have hEq : q = ⟨0, γ⟩ := base_injective hqEq
  have hlt : γ < α := by rw [hEq] at hqlt; exact hqlt
  exact (Finset.le_sup' id hαF).not_gt hlt

/-- `ScatteredOmegaOneDoubleTop` is first countable. -/
theorem firstCountableTopology : FirstCountableTopology ScatteredOmegaOneDoubleTop := by
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | base p =>
    have : FirstCountableTopology ScatteredOmegaOneInterval :=
      ScatteredOmegaOneInterval.firstCountableTopology
    have hmap : Filter.map base (𝓝 p) = 𝓝 (base p) := isOpenEmbedding_base.map_nhds_eq p
    rw [← hmap]
    infer_instance
  | top b =>
    let B (n : ℕ) : Set ScatteredOmegaOneDoubleTop :=
      {top b} ∪ base '' {p | p.coord ∈ Metric.ball (0 : unitInterval) (1 / ((n : ℝ) + 1))}
    have hBo (n : ℕ) : IsOpen (B n) := by
      refine ⟨?_, fun c hc ↦ ?_⟩
      · have hEq : base ⁻¹' B n =
            ScatteredOmegaOneInterval.coord ⁻¹'
              Metric.ball (0 : unitInterval) (1 / ((n : ℝ) + 1)) := by
          ext p
          simp only [B, mem_preimage, mem_union, mem_singleton_iff, mem_image, mem_ofPred_eq]
          constructor
          · rintro (h | ⟨q, hq, hEq⟩)
            · cases h
            · exact (base_injective hEq) ▸ hq
          · intro hp; exact Or.inr ⟨p, hp, rfl⟩
        rw [hEq]
        exact Metric.isOpen_ball.preimage ScatteredOmegaOneInterval.continuous_coord
      · refine ⟨Metric.ball (0 : unitInterval) (1 / ((n : ℝ) + 1)), Metric.isOpen_ball,
          Metric.mem_ball_self (by positivity), fun t ht α ↦ Or.inr ⟨⟨t, α⟩, ht, rfl⟩⟩
    have hbasis : (𝓝 (top b)).HasBasis (fun _ : ℕ ↦ True) B := by
      refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hn⟩ ↦
        mem_of_superset ((hBo n).mem_nhds (Or.inl rfl)) hn⟩⟩
      obtain ⟨W, hWU, hWo, hbW⟩ := mem_nhds_iff.mp hU
      obtain ⟨V, hVo, h0V, hVsub⟩ := hWo.2 b hbW
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hVo 0 h0V
      obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
      refine ⟨n, trivial, fun y hy ↦ hWU ?_⟩
      rcases hy with hEq | ⟨p, hp, rfl⟩
      · rw [mem_singleton_iff] at hEq; exact hEq ▸ hbW
      · refine hVsub p.coord (hball (lt_trans (Metric.mem_ball.mp hp) ?_)) p.level
        have hposn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        rw [div_lt_iff₀ hposn]
        have hn' : 1 / ε < (n : ℝ) + 1 := by linarith
        rw [div_lt_iff₀ hε] at hn'
        linarith
    exact hbasis.isCountablyGenerated

end ScatteredOmegaOneDoubleTop

/-! ## 6. `HeDcpo` -/

namespace HeDcpo

open He

/-- `HeDcpo` is σ-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace HeDcpo := by
  refine ⟨⟨fun n : ℕ ↦ K (-(n : ℚ)) ∅, fun n ↦ compact_K _ _, ?_⟩⟩
  ext x
  simp only [mem_iUnion, mem_univ, iff_true]
  obtain ⟨n, hn⟩ := exists_nat_gt (-x.ht)
  refine ⟨n, W_subset_K _ _ ⟨?_, fun _ hw ↦ by simp at hw⟩⟩
  linarith

/-- `HeDcpo` is limit point compact. -/
theorem limitPointCompact : ∀ s : Set HeDcpo, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  obtain ⟨y, hy⟩ := hs.nonempty
  obtain ⟨v, hv⟩ := Param.above y (sub_one_lt y.ht)
  have hle : v.x ≤ y := (v.label.cone y).mpr (Or.inr (hv.symm ▸ self_mem_Ici))
  have hne : y ≠ v.x := fun hEq ↦ by
    have hht : y.ht = v.x.ht := congrArg ht hEq
    rw [v.label.height] at hht
    linarith
  refine ⟨v.x, ?_⟩
  rw [accPt_iff_nhds]
  intro U hU
  obtain ⟨V, hVU, hVo, hvV⟩ := mem_nhds_iff.mp hU
  exact ⟨y, ⟨hVU (hVo.1 hle hvV), hy⟩, hne⟩

/-- `HeDcpo` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace HeDcpo := by
  let a₁ := Classical.arbitrary Rank
  obtain ⟨a₂, ha₂⟩ := later fun _ ↦ a₁
  obtain ⟨x₁, hx₁⟩ := maximal_point 1 a₁
  obtain ⟨x₂, hx₂⟩ := maximal_point 1 a₂
  obtain ⟨v₁, hv₁⟩ := Param.above x₁ (show (0 : ℚ) < x₁.ht by rw [hx₁.height]; norm_num)
  obtain ⟨v₂, hv₂⟩ := Param.above x₂ (show (0 : ℚ) < x₂.ht by rw [hx₂.height]; norm_num)
  have hle₁ : v₁.x ≤ x₁ := (v₁.label.cone x₁).mpr (Or.inr (hv₁.symm ▸ self_mem_Ici))
  have hle₂ : v₂.x ≤ x₂ := (v₂.label.cone x₂).mpr (Or.inr (hv₂.symm ▸ self_mem_Ici))
  have hs₁ : x₁ ⤳ v₁.x := specLE_iff_specializes.mp (spec_iff.mpr hle₁)
  have hs₂ : x₂ ⤳ v₂.x := specLE_iff_specializes.mp (spec_iff.mpr hle₂)
  have hxne : x₁ ≠ x₂ := fun hEq ↦
    (ha₂ 0).ne (hx₁.rank.symm.trans ((congrArg rk hEq).trans hx₂.rank))
  have hvne : v₁.x ≠ v₂.x := fun hEq ↦ by
    have hE := (congrArg Param.E (Param.x_injective hEq))
    rw [hv₁, hv₂] at hE
    have h12 : x₁ ∈ Ici x₂ := hE ▸ self_mem_Ici
    have := ((hx₂.cone x₁).mp h12).resolve_right (by simp)
    exact hxne this.symm
  apply not_biconnected_of_specialization_pairs hs₁ hs₂
  simp only [List.nodup_cons, List.mem_cons, List.not_mem_nil, or_false, List.nodup_nil,
    and_true, not_or]
  refine ⟨⟨?_, ?_, ?_⟩, ⟨?_, ?_⟩, ?_, not_false⟩
  · intro h; have hht := congrArg ht h; rw [hx₁.height, v₁.label.height] at hht; norm_num at hht
  · exact hxne
  · intro h; have hht := congrArg ht h; rw [hx₁.height, v₂.label.height] at hht; norm_num at hht
  · intro h; have hht := congrArg ht h; rw [v₁.label.height, hx₂.height] at hht; norm_num at hht
  · exact hvne
  · intro h; have hht := congrArg ht h; rw [hx₂.height, v₂.label.height] at hht; norm_num at hht

/-- `HeDcpo` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet HeDcpo := by
  rintro ⟨D, hDc, hDtd⟩
  have hbound : ∃ a : Rank, ∀ d ∈ D, d.rk < a := by
    by_cases hne : D.Nonempty
    · obtain ⟨f, hf⟩ := hDc.exists_surjective hne
      obtain ⟨a, ha⟩ := later fun n ↦ (f n).val.rk
      refine ⟨a, fun d hd ↦ ?_⟩
      obtain ⟨n, hn⟩ := hf ⟨d, hd⟩
      have hEq : (f n).val = d := congrArg Subtype.val hn
      exact hEq ▸ ha n
    · rw [not_nonempty_iff_eq_empty] at hne
      exact ⟨Classical.arbitrary Rank, fun d hd ↦ (hne ▸ hd).elim⟩
  obtain ⟨a, ha⟩ := hbound
  obtain ⟨x, hx⟩ := maximal_point 1 a
  obtain ⟨v, hv⟩ := Param.above x (show (0 : ℚ) < x.ht by rw [hx.height]; norm_num)
  have hle : v.x ≤ x := (v.label.cone x).mpr (Or.inr (hv.symm ▸ self_mem_Ici))
  have hspec : x ⤳ v.x := specLE_iff_specializes.mp (spec_iff.mpr hle)
  have hCsub : ({x, v.x} : Set HeDcpo) ⊆ Dᶜ := by
    rintro z (hz | hz) hzD
    · rw [hz] at hzD; exact (ha x hzD).ne hx.rank
    · rw [hz] at hzD; exact (ha v.x hzD).not_ge (hx.rank.symm.le.trans (rk_anti hle))
  have hEq := hDtd _ hCsub (isPreconnected_pair_of_specializes hspec)
    (mem_insert _ _) (mem_insert_of_mem _ rfl)
  have hht := congrArg ht hEq
  rw [hx.height, v.label.height] at hht
  norm_num at hht

/-- `HeDcpo` is separable. -/
theorem separableSpace : SeparableSpace HeDcpo := by
  let a : ℕ → Rank := Nat.rec (Classical.arbitrary Rank) fun _ prev ↦ (later fun _ ↦ prev).choose
  have ha_mono : StrictMono a := strictMono_nat_of_lt_succ fun n ↦
    (later fun _ ↦ a n).choose_spec 0
  let pts (p : ℕ × ℕ) : HeDcpo := (maximal_point (p.1 : ℚ) (a p.2)).choose
  have hpts (p : ℕ × ℕ) : Label (p.1 : ℚ) (a p.2) ∅ (pts p) :=
    (maximal_point (p.1 : ℚ) (a p.2)).choose_spec
  refine ⟨⟨range pts, countable_range pts, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨s, F, _, hWF⟩ := refine_nhds (hUo.mem_nhds hxU)
  obtain ⟨n, hn⟩ := exists_nat_gt s
  let bad : Set ℕ := {k : ℕ | ∃ y ∈ F, a k = y.rk}
  have hbad_fin : bad.Finite := by
    refine ((Finset.finite_toSet F).image rk).preimage ha_mono.injective.injOn |>.subset ?_
    rintro k ⟨y, hyF, hyk⟩
    exact ⟨y, hyF, hyk.symm⟩
  obtain ⟨k, hk⟩ := (infinite_univ.sdiff hbad_fin).nonempty
  refine ⟨pts (n, k), hWF ⟨?_, fun y hyF hle ↦ ?_⟩, mem_range_self (n, k)⟩
  · rw [(hpts (n, k)).height]; exact hn
  · have hEq := (((hpts (n, k)).cone y).mp hle).resolve_right (by simp)
    exact hk.2 ⟨y, hyF, (hpts (n, k)).rank.symm.trans (congrArg rk hEq)⟩

/-- `HeDcpo` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace HeDcpo := by
  intro h
  let U (n : ℕ) : Set HeDcpo := {x | -(n : ℚ) < x.ht}
  have hcov : ⋃₀ range U = univ := by
    ext x
    simp only [mem_sUnion, mem_range, exists_exists_eq_and, mem_univ, iff_true]
    obtain ⟨n, hn⟩ := exists_nat_gt (-x.ht)
    exact ⟨n, by change -(n : ℚ) < x.ht; linarith⟩
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := h.pointFinite_refinement (range U) (countable_range U)
    (by rintro _ ⟨n, rfl⟩; exact open_height _) hcov
  obtain ⟨x₀, hx₀⟩ := maximal_point 0 (Classical.arbitrary Rank)
  have hlt (n : ℕ) : -(n : ℚ) - 1 < x₀.ht := by rw [hx₀.height]; linarith
  let y (n : ℕ) : HeDcpo := (Param.above x₀ (hlt n)).choose.x
  have hyle (n : ℕ) : y n ≤ x₀ :=
    ((Param.above x₀ (hlt n)).choose.label.cone x₀).mpr
      (Or.inr ((Param.above x₀ (hlt n)).choose_spec.symm ▸ self_mem_Ici))
  have hyht (n : ℕ) : (y n).ht = -(n : ℚ) - 1 :=
    (Param.above x₀ (hlt n)).choose.label.height
  have hex (n : ℕ) : ∃ v : V, y n ∈ (v : Set HeDcpo) := by
    have : y n ∈ ⋃₀ V := hVcov.symm ▸ mem_univ _
    obtain ⟨v, hvV, hyv⟩ := mem_sUnion.mp this
    exact ⟨⟨v, hvV⟩, hyv⟩
  choose v hv using hex
  have hx₀_mem (n : ℕ) : x₀ ∈ (v n : Set HeDcpo) := (hVo _ (v n).property).1 (hyle n) (hv n)
  have hfin : (range v).Finite :=
    (hVpf x₀).subset (by rintro _ ⟨n, rfl⟩; exact hx₀_mem n)
  have : Finite (range v) := hfin.to_subtype
  obtain ⟨w, hw_inf⟩ :=
    Finite.exists_infinite_fiber (f := fun n : ℕ ↦ (⟨v n, mem_range_self n⟩ : range v))
  obtain ⟨_, ⟨k, rfl⟩, hwk⟩ := hVref w.val.val w.val.property
  obtain ⟨n, hn, hnk⟩ := ((Set.infinite_coe_iff.mp hw_inf).sdiff (finite_Iic k)).nonempty
  have hvn : v n = w.val := Subtype.ext_iff.mp hn
  have hyn : y n ∈ U k := hwk (hvn ▸ hv n)
  change -(k : ℚ) < (y n).ht at hyn
  rw [hyht n] at hyn
  have hkn : k < n := not_le.mp hnk
  have : (k : ℚ) < (n : ℚ) := by exact_mod_cast hkn
  linarith

/-- `HeDcpo` has cardinality strictly greater than `2 ^ 𝔠`. -/
theorem not_cardinalityAtMostPowerContinuum : ¬(Cardinal.mk HeDcpo ≤ 2 ^ Cardinal.continuum) := by
  classical
  let a := Classical.arbitrary Rank
  let pPos (q : {q : ℚ // 0 < q}) : HeDcpo := (maximal_point q.val a).choose
  have hpPos (q : {q : ℚ // 0 < q}) : Label q.val a ∅ (pPos q) :=
    (maximal_point q.val a).choose_spec
  let g₁ : Data := fun i ↦ Γ a i.2.1 i.2.2
  have hg₁ : Allowed 0 g₁ := fun i ↦
    (marker_le _ i).trans (by have := margin 0 i; omega)
  let mkP1 (S : Set {q : ℚ // 0 < q}) : Param 0 :=
    ⟨g₁, pPos '' S, hg₁,
     ⟨fun x y hxy ⟨q, hqS, hqx⟩ ↦ by
        subst hqx
        obtain rfl := (((hpPos q).cone y).mp hxy).resolve_right (by simp)
        exact ⟨q, hqS, rfl⟩,
      fun x ⟨q, _, hqx⟩ ↦ hqx ▸ (hpPos q).height.symm ▸ q.property,
      fun x ⟨q, _, hqx⟩ i _ ↦ by subst hqx; rw [(hpPos q).rank]⟩⟩
  have hP1_inj : Function.Injective (fun S ↦ (mkP1 S).x) := by
    intro S₁ S₂ hEq
    have hE : pPos '' S₁ = pPos '' S₂ := congrArg Param.E (Param.x_injective hEq)
    ext q
    constructor <;> intro hq
    · have : pPos q ∈ pPos '' S₂ := hE ▸ ⟨q, hq, rfl⟩
      obtain ⟨q', hq', hqEq⟩ := this
      have hht : q'.val = q.val := (hpPos q').height.symm.trans
        ((congrArg ht hqEq).trans (hpPos q).height)
      exact (Subtype.ext hht) ▸ hq'
    · have : pPos q ∈ pPos '' S₁ := hE.symm ▸ ⟨q, hq, rfl⟩
      obtain ⟨q', hq', hqEq⟩ := this
      have hht : q'.val = q.val := (hpPos q').height.symm.trans
        ((congrArg ht hqEq).trans (hpPos q).height)
      exact (Subtype.ext hht) ▸ hq'
  let b₁ : Rank := (bound hg₁).choose
  let g₂ : Data := fun i ↦ if i.1 = 0 then Γ b₁ i.2.1 i.2.2 else Γ a i.2.1 i.2.2
  have hg₂ : Allowed (-1) g₂ := fun i ↦ by
    dsimp [g₂]
    split_ifs <;> exact (marker_le _ i).trans (by have := margin (-1) i; omega)
  let mkP2 (T : Set (Set {q : ℚ // 0 < q})) : Param (-1) :=
    ⟨g₂, ⋃ S ∈ T, Ici (mkP1 S).x, hg₂,
     ⟨fun x y hxy hx ↦ by
        obtain ⟨S, hST, hSx⟩ := mem_iUnion₂.mp hx
        exact mem_iUnion₂.mpr ⟨S, hST, hSx.trans hxy⟩,
      fun x hx ↦ by
        obtain ⟨S, _, hSx⟩ := mem_iUnion₂.mp hx
        have hht : 0 ≤ x.ht := (mkP1 S).label.height ▸ ht_mono hSx
        linarith,
      fun x hx i hi ↦ by
        obtain ⟨S, _, hSx⟩ := mem_iUnion₂.mp hx
        rcases ((mkP1 S).label.cone x).mp hSx with rfl | ⟨q, _, rfl⟩
        · have hi0 : i.1 = 0 := hi.symm.trans (mkP1 S).label.height
          simp only [g₂, hi0, ↓reduceIte, (mkP1 S).label.rank, Param.rank, b₁]
          exact Finset.Subset.refl _
        · have hi0 : i.1 ≠ 0 := by
            rw [← hi, (hpPos q).height]; exact q.property.ne'
          simp only [g₂, hi0, ↓reduceIte, (hpPos q).rank]
          exact Finset.Subset.refl _⟩⟩
  have hP2_inj : Function.Injective (fun T ↦ (mkP2 T).x) := by
    intro T₁ T₂ hEq
    have hE : (⋃ S ∈ T₁, Ici (mkP1 S).x) = ⋃ S ∈ T₂, Ici (mkP1 S).x :=
      congrArg Param.E (Param.x_injective hEq)
    ext S
    constructor <;> intro hS
    · have hmem : (mkP1 S).x ∈ ⋃ S' ∈ T₂, Ici (mkP1 S').x :=
        hE ▸ mem_iUnion₂.mpr ⟨S, hS, self_mem_Ici⟩
      obtain ⟨S', hS'T₂, hle⟩ := mem_iUnion₂.mp hmem
      rcases ((mkP1 S').label.cone _).mp hle with hEq' | ⟨q, _, hqEq⟩
      · exact (hP1_inj hEq') ▸ hS'T₂
      · have hht : q.val = 0 := (hpPos q).height.symm.trans
          ((congrArg ht hqEq).trans (mkP1 S).label.height)
        exact (q.property.ne' hht).elim
    · have hmem : (mkP1 S).x ∈ ⋃ S' ∈ T₁, Ici (mkP1 S').x :=
        hE.symm ▸ mem_iUnion₂.mpr ⟨S, hS, self_mem_Ici⟩
      obtain ⟨S', hS'T₁, hle⟩ := mem_iUnion₂.mp hmem
      rcases ((mkP1 S').label.cone _).mp hle with hEq' | ⟨q, _, hqEq⟩
      · exact (hP1_inj hEq') ▸ hS'T₁
      · have hht : q.val = 0 := (hpPos q).height.symm.trans
          ((congrArg ht hqEq).trans (mkP1 S).label.height)
        exact (q.property.ne' hht).elim
  let b₂ : Rank := (bound hg₂).choose
  let g₃ : Data := fun i ↦
    if i.1 = -1 then Γ b₂ i.2.1 i.2.2 else if i.1 = 0 then Γ b₁ i.2.1 i.2.2 else Γ a i.2.1 i.2.2
  have hg₃ : Allowed (-2) g₃ := fun i ↦ by
    dsimp [g₃]
    split_ifs <;> exact (marker_le _ i).trans (by have := margin (-2) i; omega)
  let mkP3 (U : Set (Set (Set {q : ℚ // 0 < q}))) : Param (-2) :=
    ⟨g₃, ⋃ T ∈ U, Ici (mkP2 T).x, hg₃,
     ⟨fun x y hxy hx ↦ by
        obtain ⟨T, hTU, hTx⟩ := mem_iUnion₂.mp hx
        exact mem_iUnion₂.mpr ⟨T, hTU, hTx.trans hxy⟩,
      fun x hx ↦ by
        obtain ⟨T, _, hTx⟩ := mem_iUnion₂.mp hx
        have hht : -1 ≤ x.ht := (mkP2 T).label.height ▸ ht_mono hTx
        linarith,
      fun x hx i hi ↦ by
        obtain ⟨T, _, hTx⟩ := mem_iUnion₂.mp hx
        rcases ((mkP2 T).label.cone x).mp hTx with rfl | hmem
        · have hi1 : i.1 = -1 := hi.symm.trans (mkP2 T).label.height
          simp only [g₃, hi1, ↓reduceIte, (mkP2 T).label.rank, Param.rank, b₂]
          exact Finset.Subset.refl _
        · obtain ⟨S, _, hSx⟩ := mem_iUnion₂.mp hmem
          rcases ((mkP1 S).label.cone x).mp hSx with rfl | ⟨q, _, rfl⟩
          · have hi0 : i.1 = 0 := hi.symm.trans (mkP1 S).label.height
            simp only [g₃, hi0, ↓reduceIte, (mkP1 S).label.rank, Param.rank, b₁]
            exact Finset.Subset.refl _
          · have hi1 : i.1 ≠ -1 := by rw [← hi, (hpPos q).height]; linarith [q.property]
            have hi0 : i.1 ≠ 0 := by rw [← hi, (hpPos q).height]; exact q.property.ne'
            simp only [g₃, hi1, hi0, ↓reduceIte, (hpPos q).rank]
            exact Finset.Subset.refl _⟩⟩
  have hP3_inj : Function.Injective (fun U ↦ (mkP3 U).x) := by
    intro U₁ U₂ hEq
    have hE : (⋃ T ∈ U₁, Ici (mkP2 T).x) = ⋃ T ∈ U₂, Ici (mkP2 T).x :=
      congrArg Param.E (Param.x_injective hEq)
    ext T
    constructor <;> intro hT
    · have hmem : (mkP2 T).x ∈ ⋃ T' ∈ U₂, Ici (mkP2 T').x :=
        hE ▸ mem_iUnion₂.mpr ⟨T, hT, self_mem_Ici⟩
      obtain ⟨T', hT'U₂, hle⟩ := mem_iUnion₂.mp hmem
      rcases ((mkP2 T').label.cone _).mp hle with hEq' | hmem'
      · exact (hP2_inj hEq') ▸ hT'U₂
      · obtain ⟨S, _, hSx⟩ := mem_iUnion₂.mp hmem'
        have hht : 0 ≤ (mkP2 T).x.ht := (mkP1 S).label.height ▸ ht_mono hSx
        rw [(mkP2 T).label.height] at hht
        linarith
    · have hmem : (mkP2 T).x ∈ ⋃ T' ∈ U₁, Ici (mkP2 T').x :=
        hE.symm ▸ mem_iUnion₂.mpr ⟨T, hT, self_mem_Ici⟩
      obtain ⟨T', hT'U₁, hle⟩ := mem_iUnion₂.mp hmem
      rcases ((mkP2 T').label.cone _).mp hle with hEq' | hmem'
      · exact (hP2_inj hEq') ▸ hT'U₁
      · obtain ⟨S, _, hSx⟩ := mem_iUnion₂.mp hmem'
        have hht : 0 ≤ (mkP2 T).x.ht := (mkP1 S).label.height ▸ ht_mono hSx
        rw [(mkP2 T).label.height] at hht
        linarith
  intro hle
  have hposQ : #{q : ℚ // 0 < q} = ℵ₀ := by
    apply le_antisymm
    · exact Cardinal.mk_le_aleph0
    · have : Infinite {q : ℚ // 0 < q} :=
        Infinite.of_injective (fun n : ℕ ↦ ⟨(n : ℚ) + 1, by positivity⟩)
          fun m n h ↦ by
            have := congrArg Subtype.val h
            dsimp at this
            exact_mod_cast (by linarith : (m : ℚ) = (n : ℚ))
      exact Cardinal.aleph0_le_mk _
  have hcard1 : #(Set {q : ℚ // 0 < q}) = 𝔠 := by
    rw [Cardinal.mk_set, hposQ, Cardinal.two_power_aleph0]
  have hcard2 : #(Set (Set {q : ℚ // 0 < q})) = (2 : Cardinal) ^ 𝔠 := by
    rw [Cardinal.mk_set, hcard1]
  have hcard3 : #(Set (Set (Set {q : ℚ // 0 < q}))) = (2 : Cardinal) ^ ((2 : Cardinal) ^ 𝔠) := by
    rw [Cardinal.mk_set, hcard2]
  have hle' : (2 : Cardinal) ^ ((2 : Cardinal) ^ 𝔠) ≤ #HeDcpo :=
    hcard3 ▸ Cardinal.mk_le_of_injective hP3_inj
  exact (Cardinal.cantor ((2 : Cardinal) ^ 𝔠)).not_ge (hle'.trans hle)

end HeDcpo

/-! ## 7. `PuncturedFedorchuk` (`Space` and `CoSpace`) -/

namespace PuncturedFedorchuk

open OrdinalCombinatorics

/-- `PuncturedFedorchuk.Space d` is zero-dimensional. -/
theorem zeroDimensionalSpace (d : Diamond) : ZeroDimensionalSpace (Space d) :=
  zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

/-- `PuncturedFedorchuk.Space d` is completely normal. -/
theorem completelyNormalSpace (d : Diamond) : CompletelyNormalSpace (Space d) := by
  have hCN : CompletelyNormalSpace (Fedorchuk.Space d) := Fedorchuk.instCompletelyNormalSpace d
  refine ⟨fun s t hst hts ↦ ?_⟩
  have h1 : Disjoint (closure (Subtype.val '' s)) (Subtype.val '' t) := by
    rw [Set.disjoint_left]
    rintro x hxs ⟨y, hyt, rfl⟩
    have hys : y ∈ closure s :=
      IsInducing.subtypeVal.closure_eq_preimage_closure_image s ▸ hxs
    exact Set.disjoint_left.mp hst hys hyt
  have h2 : Disjoint (Subtype.val '' s) (closure (Subtype.val '' t)) := by
    rw [Set.disjoint_left]
    rintro x ⟨y, hys, rfl⟩ hxt
    have hyt : y ∈ closure t :=
      IsInducing.subtypeVal.closure_eq_preimage_closure_image t ▸ hxt
    exact Set.disjoint_left.mp hts hys hyt
  obtain ⟨U, hU, V, hV, hUV⟩ :=
    Filter.disjoint_iff.mp (hCN.completely_normal h1 h2)
  rw [Filter.disjoint_iff]
  refine ⟨Subtype.val ⁻¹' U, ?_, Subtype.val ⁻¹' V, ?_, hUV.preimage _⟩
  · obtain ⟨U', hU'o, hU', hU'sub⟩ := mem_nhdsSet_iff_exists.mp hU
    exact Filter.mem_of_superset
      ((hU'o.preimage continuous_subtypeVal).mem_nhdsSet.mpr
        (fun x hx ↦ hU' ⟨x, hx, rfl⟩))
      (preimage_mono hU'sub)
  · obtain ⟨V', hV'o, hV', hV'sub⟩ := mem_nhdsSet_iff_exists.mp hV
    exact Filter.mem_of_superset
      ((hV'o.preimage continuous_subtypeVal).mem_nhdsSet.mpr
        (fun x hx ↦ hV' ⟨x, hx, rfl⟩))
      (preimage_mono hV'sub)

/-- `PuncturedFedorchuk.Space d` is separable. -/
theorem separableSpace (d : Diamond) : SeparableSpace (Space d) := by
  have h : SeparableSpace (univ : Set (Space d)) := HereditarilySeparableSpace.out univ
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense (univ : Set (Space d))
  refine ⟨⟨Subtype.val '' D, hDc.image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨y, hyU, hyD⟩ := hDd.inter_open_nonempty (Subtype.val ⁻¹' U)
    (hUo.preimage continuous_subtypeVal) ⟨⟨x, mem_univ _⟩, hxU⟩
  exact ⟨y.val, hyU, y, hyD, rfl⟩

/-- `PuncturedFedorchuk.Space d` has the same cardinality as `Fedorchuk.Space d`. -/
private theorem cardinal_eq_ambient (d : Diamond) : #(Space d) = #(Fedorchuk.Space d) := by
  classical
  have hinf : ℵ₀ ≤ #(Fedorchuk.Space d) :=
    Cardinal.aleph0_le_continuum.trans
      ((Cardinal.cantor 𝔠).le.trans (Fedorchuk.two_pow_continuum_le_cardinal d))
  have e : Fedorchuk.Space d ≃ Option (Space d) :=
    { toFun := fun x ↦ if hx : x = point d then none else some ⟨x, hx⟩
      invFun := fun | none => point d | some y => y.val
      left_inv := fun x ↦ by by_cases hx : x = point d <;> simp [hx]
      right_inv := fun
        | none => by simp
        | some ⟨y, hy⟩ => by
            have hne : y ≠ point d := hy
            simp [hne] }
  have hsum : #(Fedorchuk.Space d) = #(Space d) + 1 := by
    rw [Cardinal.mk_congr e, Cardinal.mk_option]
  have hinfS : ℵ₀ ≤ #(Space d) := by
    by_contra hlt
    have hfin : #(Space d) < ℵ₀ := not_le.mp hlt
    have hlt' : #(Fedorchuk.Space d) < ℵ₀ :=
      hsum ▸ Cardinal.add_lt_aleph0 hfin Cardinal.one_lt_aleph0
    exact hinf.not_gt hlt'
  rw [hsum, Cardinal.add_one_eq hinfS]

/-- `PuncturedFedorchuk.Space d` does not have cardinality `𝔠`. -/
theorem not_cardinality_continuum (d : Diamond) :
    ¬(Cardinal.mk (Space d) = Cardinal.continuum) := by
  rw [cardinal_eq_ambient d]
  intro hEq
  have hle := Fedorchuk.two_pow_continuum_le_cardinal d
  rw [hEq] at hle
  exact (Cardinal.cantor 𝔠).not_ge hle

/-- `PuncturedFedorchuk.Space d` does not have cardinality `< 𝔠`. -/
theorem not_cardinality_less_than_continuum (d : Diamond) :
    ¬(Cardinal.mk (Space d) < Cardinal.continuum) := by
  rw [cardinal_eq_ambient d]
  exact (Cardinal.cantor 𝔠).le.trans (Fedorchuk.two_pow_continuum_le_cardinal d) |>.not_gt

/-- Every countable compact Hausdorff space is first countable. -/
private theorem firstCountableTopology_of_compact_t2_countable {X : Type*} [TopologicalSpace X]
    [CompactSpace X] [T2Space X] [Countable X] : FirstCountableTopology X := by
  classical
  refine ⟨fun x ↦ ?_⟩
  have hsep (y : {y : X // y ≠ x}) : ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y.val ∈ V ∧
      Disjoint U V := t2_separation y.property.symm
  choose U V hUo hVo hxU hyV hdisj using hsep
  let B (F : Finset {y : X // y ≠ x}) : Set X := ⋂ y ∈ F, U y
  have hBo (F : Finset {y : X // y ≠ x}) : IsOpen (B F) :=
    isOpen_biInter_finset fun y _ ↦ hUo y
  have hxB (F : Finset {y : X // y ≠ x}) : x ∈ B F :=
    mem_iInter₂.mpr fun y _ ↦ hxU y
  have hbasis : (𝓝 x).HasBasis (fun _ : Finset {y : X // y ≠ x} ↦ True) B := by
    refine ⟨fun W ↦ ⟨fun hW ↦ ?_, fun ⟨F, _, hFW⟩ ↦
      mem_of_superset ((hBo F).mem_nhds (hxB F)) hFW⟩⟩
    obtain ⟨G, hGW, hGo, hxG⟩ := mem_nhds_iff.mp hW
    have hcomp : IsCompact Gᶜ := hGo.isClosed_compl.isCompact
    have hcov : Gᶜ ⊆ ⋃ y : {y : X // y ≠ x}, V y := fun z hz ↦
      mem_iUnion.mpr ⟨⟨z, fun hEq ↦ hz (hEq ▸ hxG)⟩, hyV _⟩
    obtain ⟨F, hFcov⟩ := hcomp.elim_finite_subcover V hVo hcov
    refine ⟨F, trivial, fun z hzB ↦ hGW ?_⟩
    by_contra hzG
    obtain ⟨y, hyF, hzyV⟩ := mem_iUnion₂.mp (hFcov hzG)
    exact Set.disjoint_left.mp (hdisj y) (mem_iInter₂.mp hzB y hyF) hzyV
  exact hbasis.isCountablyGenerated

/-- Every open neighbourhood of `point d` in `Fedorchuk.Space d` is uncountable. -/
private theorem uncountable_open_nhds_point (d : Diamond) {U : Set (Fedorchuk.Space d)}
    (hUo : IsOpen U) (hpU : point d ∈ U) : ¬U.Countable := by
  intro hUc
  obtain ⟨K, hKU, hKcl, hpK⟩ : ∃ K : Set (Fedorchuk.Space d), K ⊆ U ∧ IsClopen K ∧ point d ∈ K := by
    have : ZeroDimensionalSpace (Fedorchuk.Space d) := Fedorchuk.instZeroDimensionalSpace d
    obtain ⟨K, ⟨hKcl, hpK⟩, hKU⟩ :=
      (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp this (point d)).mem_iff.mp
        (hUo.mem_nhds hpU)
    exact ⟨K, hKU, hKcl, hpK⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hKcl.isClosed.isCompact
  have : Countable K := (hUc.mono hKU).to_subtype
  have : FirstCountableTopology K := firstCountableTopology_of_compact_t2_countable
  have hp_not_iso : ¬IsOpen ({(⟨point d, hpK⟩ : K)} : Set K) := by
    intro hiso
    have hopen : IsOpen ({point d} : Set (Fedorchuk.Space d)) := by
      have hEq : ({point d} : Set (Fedorchuk.Space d)) = Subtype.val '' {(⟨point d, hpK⟩ : K)} := by
        ext z; simp
      rw [hEq]
      exact hKcl.isOpen.isOpenEmbedding_subtypeVal.isOpenMap _ hiso
    exact (exists_point d).choose_spec hopen
  have hcl : (⟨point d, hpK⟩ : K) ∈ closure ({(⟨point d, hpK⟩ : K)}ᶜ : Set K) := by
    rw [mem_closure_iff]
    intro W hWo hpW
    by_contra hemp
    push Not at hemp
    have hEq : W = {(⟨point d, hpK⟩ : K)} := by
      ext z
      simp only [mem_singleton_iff]
      exact ⟨fun hzW ↦ by_contra fun hne ↦ Set.eq_empty_iff_forall_notMem.mp hemp z ⟨hzW, hne⟩,
        fun hEq ↦ hEq ▸ hpW⟩
    exact hp_not_iso (hEq ▸ hWo)
  obtain ⟨u, hu, hulim⟩ := mem_closure_iff_seq_limit.mp hcl
  have htend : Tendsto (fun n ↦ (u n).val) atTop (𝓝 (point d)) :=
    continuous_subtypeVal.continuousAt.tendsto.comp hulim
  obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ htend).exists
  exact hu n (Subtype.ext hn)

/-- `PuncturedFedorchuk.Space d` is not extremally disconnected. -/
theorem not_extremallyDisconnected (d : Diamond) : ¬ExtremallyDisconnected (Space d) := by
  intro hED
  have hZD : ZeroDimensionalSpace (Fedorchuk.Space d) := Fedorchuk.instZeroDimensionalSpace d
  have hnot_scat : ¬ScatteredSpace (Fedorchuk.Space d) := Fedorchuk.not_scatteredSpace d
  rw [scatteredSpace_iff_exists_isolated] at hnot_scat
  push Not at hnot_scat
  obtain ⟨S, hSne, hSnoiso⟩ := hnot_scat
  obtain ⟨x, hxS, hxne⟩ : ∃ x ∈ S, x ≠ point d := by
    obtain ⟨y, hyS⟩ := hSne
    by_cases hy : y = point d
    · by_contra hall
      push Not at hall
      refine hSnoiso y hyS univ (isOpen_univ.mem_nhds (mem_univ _)) ?_
      rintro z ⟨_, hzS⟩
      rw [mem_singleton_iff, hy]
      exact hall z hzS
    · exact ⟨y, hyS, hy⟩
  obtain ⟨K, ⟨hKcl, hxK⟩, hKsub⟩ :=
    (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp hZD x).mem_iff.mp
      (isClosed_singleton.isOpen_compl.mem_nhds hxne)
  have hKinf : K.Infinite := by
    intro hKfin
    have hKSfin : (K ∩ S).Finite := hKfin.subset inter_subset_left
    have hiso : IsOpen (K \ ((K ∩ S) \ {x})) :=
      hKcl.isOpen.sdiff (hKSfin.subset Set.sdiff_subset).isClosed
    refine hSnoiso x hxS _ (hiso.mem_nhds ⟨hxK, fun h ↦ h.2 rfl⟩) ?_
    rintro z ⟨⟨hzK, hznot⟩, hzS⟩
    by_contra hzx
    exact hznot ⟨⟨hzK, hzS⟩, hzx⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hKcl.isClosed.isCompact
  have : Infinite K := hKinf.to_subtype
  have : ExtremallyDisconnected K := by
    refine ⟨fun U hUo ↦ ?_⟩
    let emb : K → Space d := fun z ↦ ⟨z.val, hKsub z.property⟩
    have hemb_open : IsOpenEmbedding emb :=
      { injective := fun _ _ h ↦ Subtype.ext (congrArg Subtype.val h : _ = _)
        eq_induced := by
          refine TopologicalSpace.ext_iff.mpr fun W ↦ ⟨fun hW ↦ ?_, fun hW ↦ ?_⟩
          · obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hW
            exact ⟨Subtype.val ⁻¹' V, hVo.preimage continuous_subtypeVal, rfl⟩
          · rcases hW with ⟨V, hVo, rfl⟩
            exact hVo.preimage (continuous_subtypeVal.subtype_mk fun z ↦ hKsub z.property)
        isOpen_range := by
          have hEq : range emb = Subtype.val ⁻¹' K := by
            ext z
            simp only [emb, mem_range, mem_preimage, Subtype.exists]
            constructor
            · rintro ⟨w, hwK, hEq⟩; exact (congrArg Subtype.val hEq) ▸ hwK
            · intro hzK; exact ⟨z.val, hzK, Subtype.ext rfl⟩
          rw [hEq]; exact hKcl.isOpen.preimage continuous_subtypeVal }
    have hcl_open : IsOpen (closure (emb '' U)) :=
      hED.open_closure _ (hemb_open.isOpenMap U hUo)
    have hEq : emb ⁻¹' closure (emb '' U) = closure U := by
      ext z
      rw [mem_preimage, mem_closure_iff, mem_closure_iff]
      constructor
      · intro h W hWo hzW
        obtain ⟨y, ⟨w, hwW, rfl⟩, ⟨u, huU, huEq⟩⟩ :=
          h (emb '' W) (hemb_open.isOpenMap W hWo) ⟨z, hzW, rfl⟩
        exact ⟨u, (hemb_open.injective huEq) ▸ hwW, huU⟩
      · intro h W hWo hzW
        obtain ⟨u, huW, huU⟩ := h (emb ⁻¹' W) (hWo.preimage hemb_open.continuous) hzW
        exact ⟨emb u, huW, u, huU, rfl⟩
    rw [← hEq]
    exact hcl_open.preimage hemb_open.continuous
  have : FSpace K := CompactHausdorff.extremallyDisconnected_fSpace
  have hbeta : ContainsBetaNat K :=
    CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat
      (not_finite_iff_infinite.mpr inferInstance)
  obtain ⟨f, hf⟩ := hbeta
  exact Fedorchuk.not_containsBetaNat d ⟨Subtype.val ∘ f, IsEmbedding.subtypeVal.comp hf⟩

private theorem isCompact_preimage_compl_of_isOpen (d : Diamond) {U : Set (CoSpace d)}
    (hUo : IsOpen U) (hUne : U.Nonempty) : IsCompact (CompactComplementCopy.of ⁻¹' U)ᶜ := by
  have hcl : IsClosed (CompactComplementCopy.of '' (CompactComplementCopy.of ⁻¹' U)ᶜ) := by
    rw [← preimage_compl, image_preimage_eq _ CompactComplementCopy.of.surjective]
    exact hUo.isClosed_compl
  have hne : (CompactComplementCopy.of ⁻¹' U)ᶜ ≠ univ := by
    intro hEq
    obtain ⟨x, hxU⟩ := hUne
    have hmem : CompactComplementCopy.of.symm x ∈ (CompactComplementCopy.of ⁻¹' U)ᶜ :=
      hEq ▸ mem_univ _
    exact hmem
      (show CompactComplementCopy.of (CompactComplementCopy.of.symm x) ∈ U by simpa using hxU)
  exact CompactComplementCopy.compact_of_closed_image hcl hne

/-- `PuncturedFedorchuk.CoSpace d` is hyperconnected. -/
theorem coPreirreducibleSpace (d : Diamond) : PreirreducibleSpace (CoSpace d) := by
  refine ⟨fun U V hUo hVo hUne hVne ↦ ?_⟩
  rw [univ_inter] at hUne hVne ⊢
  have hUcomp := isCompact_preimage_compl_of_isOpen d hUo hUne
  have hVcomp := isCompact_preimage_compl_of_isOpen d hVo hVne
  have hunion : IsCompact ((CompactComplementCopy.of ⁻¹' U)ᶜ ∪ (CompactComplementCopy.of ⁻¹' V)ᶜ) :=
    hUcomp.union hVcomp
  have hne : ((CompactComplementCopy.of ⁻¹' U)ᶜ ∪ (CompactComplementCopy.of ⁻¹' V)ᶜ)ᶜ.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hemp
    exact not_compactSpace d (isCompact_univ_iff.mp (hemp ▸ hunion))
  obtain ⟨y, hy⟩ := hne
  rw [compl_union, mem_inter_iff, compl_compl, compl_compl] at hy
  exact ⟨CompactComplementCopy.of y, hy.1, hy.2⟩

/-- `PuncturedFedorchuk.CoSpace d` is separable. -/
theorem coSeparableSpace (d : Diamond) : SeparableSpace (CoSpace d) := by
  have : HereditarilySeparableSpace (CoSpace d) :=
    CompactComplementCopy.hereditarilySeparableSpace
  have h : SeparableSpace (univ : Set (CoSpace d)) := HereditarilySeparableSpace.out univ
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense (univ : Set (CoSpace d))
  refine ⟨⟨Subtype.val '' D, hDc.image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨x, hxU⟩
  obtain ⟨y, hyU, hyD⟩ := hDd.inter_open_nonempty (Subtype.val ⁻¹' U)
    (hUo.preimage continuous_subtypeVal) ⟨⟨x, mem_univ _⟩, hxU⟩
  exact ⟨y.val, hyU, y, hyD, rfl⟩

/-- Every separable Hausdorff space has cardinality at most `2 ^ 𝔠`. -/
private theorem cardinal_le_two_pow_continuum_of_separable_t2 {X : Type*} [TopologicalSpace X]
    [T2Space X] [SeparableSpace X] : #X ≤ 2 ^ 𝔠 := by
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense X
  let φ : X → Set (Set D) := fun x ↦ {A : Set D | x ∈ closure (Subtype.val '' A)}
  have hφ : Function.Injective φ := by
    intro x y hEq
    by_contra hne
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := t2_separation hne
    let A : Set D := Subtype.val ⁻¹' U
    have hxA : A ∈ φ x := by
      rw [mem_ofPred_eq, mem_closure_iff]
      intro W hWo hxW
      obtain ⟨z, ⟨hzW, hzU⟩, hzD⟩ := hDd.inter_open_nonempty (W ∩ U) (hWo.inter hUo) ⟨x, hxW, hxU⟩
      exact ⟨z, hzW, ⟨z, hzD⟩, hzU, rfl⟩
    have hyA : A ∈ φ y := hEq ▸ hxA
    obtain ⟨z, hzV, ⟨d, hdU, rfl⟩⟩ := mem_closure_iff.mp hyA V hVo hyV
    exact Set.disjoint_left.mp hdisj hdU hzV
  have : Countable D := hDc.to_subtype
  have hDle : #D ≤ ℵ₀ := Cardinal.mk_le_aleph0
  calc #X ≤ #(Set (Set D)) := Cardinal.mk_le_of_injective hφ
    _ = (2 : Cardinal) ^ ((2 : Cardinal) ^ #D) := by rw [Cardinal.mk_set, Cardinal.mk_set]
    _ ≤ (2 : Cardinal) ^ ((2 : Cardinal) ^ ℵ₀) := Cardinal.power_le_power_left (by norm_num)
        (Cardinal.power_le_power_left (by norm_num) hDle)
    _ = (2 : Cardinal) ^ 𝔠 := by rw [Cardinal.two_power_aleph0]

/-- `PuncturedFedorchuk.CoSpace d` has cardinality at most `2 ^ 𝔠`. -/
theorem coCardinalityAtMostPowerContinuum (d : Diamond) :
    Cardinal.mk (CoSpace d) ≤ 2 ^ Cardinal.continuum := by
  have hEq : #(CoSpace d) = #(Space d) := Cardinal.mk_congr CompactComplementCopy.of.symm
  rw [hEq, cardinal_eq_ambient d]
  have : SeparableSpace (Fedorchuk.Space d) := Fedorchuk.separableSpace d
  exact cardinal_le_two_pow_continuum_of_separable_t2

/-- `PuncturedFedorchuk.CoSpace d` does not have cardinality `𝔠`. -/
theorem coNot_cardinality_continuum (d : Diamond) :
    ¬(Cardinal.mk (CoSpace d) = Cardinal.continuum) := by
  have hEq : #(CoSpace d) = #(Space d) := Cardinal.mk_congr CompactComplementCopy.of.symm
  rw [hEq]
  exact not_cardinality_continuum d

/-- `PuncturedFedorchuk.CoSpace d` does not have cardinality `< 𝔠`. -/
theorem coNot_cardinality_less_than_continuum (d : Diamond) :
    ¬(Cardinal.mk (CoSpace d) < Cardinal.continuum) := by
  have hEq : #(CoSpace d) = #(Space d) := Cardinal.mk_congr CompactComplementCopy.of.symm
  rw [hEq]
  exact not_cardinality_less_than_continuum d

private theorem isPreconnected_of_point_mem_closure (d : Diamond) {A : Set (Space d)}
    (hp : point d ∈ closure (Subtype.val '' A : Set (Fedorchuk.Space d))) :
    IsPreconnected (CompactComplementCopy.of '' A : Set (CoSpace d)) := by
  intro U V hUo hVo _ ⟨_, ⟨a, haA, rfl⟩, haU⟩ ⟨_, ⟨b, hbA, rfl⟩, hbV⟩
  have hUcomp := isCompact_preimage_compl_of_isOpen d hUo ⟨_, haU⟩
  have hVcomp := isCompact_preimage_compl_of_isOpen d hVo ⟨_, hbV⟩
  let K : Set (Fedorchuk.Space d) :=
    Subtype.val '' ((CompactComplementCopy.of ⁻¹' U)ᶜ ∪ (CompactComplementCopy.of ⁻¹' V)ᶜ)
  have hKcl : IsClosed K := ((hUcomp.union hVcomp).image continuous_subtypeVal).isClosed
  have hpK : point d ∉ K := by
    rintro ⟨y, _, hyEq⟩
    exact y.property hyEq
  obtain ⟨z, hzK, ⟨c, hcA, rfl⟩⟩ := mem_closure_iff.mp hp Kᶜ hKcl.isOpen_compl hpK
  refine ⟨CompactComplementCopy.of c, ⟨c, hcA, rfl⟩, ?_, ?_⟩
  · by_contra hnot
    exact hzK ⟨c, Or.inl hnot, rfl⟩
  · by_contra hnot
    exact hzK ⟨c, Or.inr hnot, rfl⟩

/-- `PuncturedFedorchuk.CoSpace d` is not biconnected. -/
theorem coNot_biconnectedSpace (d : Diamond) : ¬BiconnectedSpace (CoSpace d) := by
  intro h
  have : SeparableSpace (Space d) := separableSpace d
  obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense (Space d)
  have hpD : point d ∈ closure (Subtype.val '' D : Set (Fedorchuk.Space d)) := by
    rw [mem_closure_iff]
    intro U hUo hpU
    have hUne : (Subtype.val ⁻¹' U : Set (Space d)).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty] at hemp
      have hsub : U ⊆ {point d} := fun z hzU ↦ by
        by_contra hne
        exact Set.eq_empty_iff_forall_notMem.mp hemp ⟨z, hne⟩ hzU
      exact uncountable_open_nhds_point d hUo hpU ((countable_singleton _).mono hsub)
    obtain ⟨y, hyU, hyD⟩ := hDd.inter_open_nonempty _ (hUo.preimage continuous_subtypeVal) hUne
    exact ⟨y.val, hyU, y, hyD, rfl⟩
  have hpDc : point d ∈ closure (Subtype.val '' Dᶜ : Set (Fedorchuk.Space d)) := by
    rw [mem_closure_iff]
    intro U hUo hpU
    have hUunc := uncountable_open_nhds_point d hUo hpU
    obtain ⟨z, hzU, hznot⟩ : ∃ z ∈ U, z ∉ insert (point d) (Subtype.val '' D) := by
      by_contra hall
      push Not at hall
      exact hUunc (((hDc.image Subtype.val).insert (point d)).mono hall)
    have hzne : z ≠ point d := fun hEq ↦ hznot (Or.inl hEq)
    refine ⟨z, hzU, ⟨z, hzne⟩, ?_, rfl⟩
    intro hzD
    exact hznot (Or.inr ⟨⟨z, hzne⟩, hzD, rfl⟩)
  have hDpc := isPreconnected_of_point_mem_closure d hpD
  have hDcpc := isPreconnected_of_point_mem_closure d hpDc
  have hdisj : Disjoint (CompactComplementCopy.of '' D : Set (CoSpace d))
      (CompactComplementCopy.of '' Dᶜ) := by
    rw [Set.disjoint_left]
    rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, hEq⟩
    exact hb (CompactComplementCopy.of.injective hEq ▸ ha)
  rcases h.subsingleton_or_subsingleton hDpc hDcpc hdisj with hs | hs
  · have hDsub : D.Subsingleton := fun a ha b hb ↦
      CompactComplementCopy.of.injective (hs ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
    have hcl : closure (Subtype.val '' D : Set (Fedorchuk.Space d)) = Subtype.val '' D :=
      (hDsub.image Subtype.val).finite.isClosed.closure_eq
    rw [hcl] at hpD
    obtain ⟨y, _, hyEq⟩ := hpD
    exact y.property hyEq
  · have hDcsub : (Dᶜ : Set (Space d)).Subsingleton := fun a ha b hb ↦
      CompactComplementCopy.of.injective (hs ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
    have hcl : closure (Subtype.val '' Dᶜ : Set (Fedorchuk.Space d)) = Subtype.val '' Dᶜ :=
      (hDcsub.image Subtype.val).finite.isClosed.closure_eq
    rw [hcl] at hpDc
    obtain ⟨y, _, hyEq⟩ := hpDc
    exact y.property hyEq

/-- `PuncturedFedorchuk.CoSpace d` has no countable dispersion set. -/
theorem coNot_hasCountableDispersionSet (d : Diamond) :
    ¬HasCountableDispersionSet (CoSpace d) := by
  rintro ⟨E, hEc, hEtd⟩
  let A : Set (Space d) := (CompactComplementCopy.of ⁻¹' E)ᶜ
  have hEc' : (CompactComplementCopy.of ⁻¹' E).Countable :=
    hEc.preimage CompactComplementCopy.of.injective
  have hpA : point d ∈ closure (Subtype.val '' A : Set (Fedorchuk.Space d)) := by
    rw [mem_closure_iff]
    intro U hUo hpU
    have hUunc := uncountable_open_nhds_point d hUo hpU
    obtain ⟨z, hzU, hznot⟩ : ∃ z ∈ U,
        z ∉ insert (point d) (Subtype.val '' (CompactComplementCopy.of ⁻¹' E)) := by
      by_contra hall
      push Not at hall
      exact hUunc (((hEc'.image Subtype.val).insert (point d)).mono hall)
    have hzne : z ≠ point d := fun hEq ↦ hznot (Or.inl hEq)
    refine ⟨z, hzU, ⟨z, hzne⟩, ?_, rfl⟩
    intro hzE
    exact hznot (Or.inr ⟨⟨z, hzne⟩, hzE, rfl⟩)
  have hApc := isPreconnected_of_point_mem_closure d hpA
  have hAsub : (CompactComplementCopy.of '' A : Set (CoSpace d)) ⊆ Eᶜ := by
    rintro _ ⟨y, hyA, rfl⟩ hyE
    exact hyA hyE
  have hs := hEtd _ hAsub hApc
  have hAsub' : A.Subsingleton := fun a ha b hb ↦
    CompactComplementCopy.of.injective (hs ⟨a, ha, rfl⟩ ⟨b, hb, rfl⟩)
  have hcl : closure (Subtype.val '' A : Set (Fedorchuk.Space d)) = Subtype.val '' A :=
    (hAsub'.image Subtype.val).finite.isClosed.closure_eq
  rw [hcl] at hpA
  obtain ⟨y, _, hyEq⟩ := hpA
  exact y.property hyEq

/-- `PuncturedFedorchuk.CoSpace d` is of the second category. -/
theorem coNot_isMeagre_univ (d : Diamond) : ¬IsMeagre (univ : Set (CoSpace d)) := by
  intro h
  have : PreirreducibleSpace (CoSpace d) := coPreirreducibleSpace d
  rw [isMeagre_iff_countable_union_isNowhereDense] at h
  obtain ⟨S, hSnd, hSc, huniv⟩ := h
  have hcomp : ∀ s ∈ S, IsCompact (CompactComplementCopy.of ⁻¹' closure s) := fun s hsS ↦ by
    have hne_univ : closure s ≠ univ := by
      intro hEq
      have hnd := hSnd s hsS
      rw [IsNowhereDense, hEq, interior_univ] at hnd
      have hne : (univ : Set (CoSpace d)).Nonempty := by
        have hinf : ¬Finite (Fedorchuk.Space d) := Fedorchuk.not_finite d
        obtain ⟨x, hx⟩ : ∃ x : Fedorchuk.Space d, x ≠ point d := by
          by_contra hall; push Not at hall
          have : Subsingleton (Fedorchuk.Space d) := ⟨fun a b ↦ (hall a).trans (hall b).symm⟩
          exact hinf Finite.of_subsingleton
        exact ⟨CompactComplementCopy.of ⟨x, hx⟩, mem_univ _⟩
      exact hne.ne_empty hnd
    have hopen : IsOpen (closure s)ᶜ := isClosed_closure.isOpen_compl
    have hne : (closure s)ᶜ.Nonempty := nonempty_compl.mpr hne_univ
    have hcomp' := isCompact_preimage_compl_of_isOpen d hopen hne
    simpa [preimage_compl, compl_compl] using hcomp'
  have hsigma : SigmaCompactSpace (Space d) := by
    by_cases hSne : S.Nonempty
    · obtain ⟨f, hf⟩ := hSc.exists_surjective hSne
      refine ⟨⟨fun n ↦ CompactComplementCopy.of ⁻¹' closure (f n).val,
        fun n ↦ hcomp _ (f n).property, ?_⟩⟩
      ext y
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      obtain ⟨s, hsS, hys⟩ := mem_sUnion.mp (huniv (mem_univ (CompactComplementCopy.of y)))
      obtain ⟨n, hn⟩ := hf ⟨s, hsS⟩
      exact ⟨n, by rw [hn]; exact subset_closure hys⟩
    · rw [not_nonempty_iff_eq_empty] at hSne
      subst hSne
      have hinf : ¬Finite (Fedorchuk.Space d) := Fedorchuk.not_finite d
      obtain ⟨x, hx⟩ : ∃ x : Fedorchuk.Space d, x ≠ point d := by
        by_contra hall; push Not at hall
        have : Subsingleton (Fedorchuk.Space d) := ⟨fun a b ↦ (hall a).trans (hall b).symm⟩
        exact hinf Finite.of_subsingleton
      have : CompactComplementCopy.of ⟨x, hx⟩ ∈ (∅ : Set (CoSpace d)) := by
        simpa using huniv (mem_univ (CompactComplementCopy.of ⟨x, hx⟩))
      exact this.elim
  have : LindelofSpace (Space d) := inferInstance
  apply not_compactSpace d
  rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
  intro ι U hUo hUcov
  obtain ⟨t, htcount, htcov⟩ := isLindelof_univ.elim_countable_subcover U hUo hUcov
  by_cases htne : t.Nonempty
  · obtain ⟨f, hf⟩ := htcount.exists_surjective htne
    have hcovN : (univ : Set (Space d)) ⊆ ⋃ n : ℕ, U (f n).val := fun x hx ↦ by
      obtain ⟨i, hit, hxi⟩ := mem_iUnion₂.mp (htcov hx)
      obtain ⟨n, hn⟩ := hf ⟨i, hit⟩
      exact mem_iUnion.mpr ⟨n, by rw [hn]; exact hxi⟩
    obtain ⟨F, hFfin, hFcov⟩ :=
      (isCountablyCompact_iff_countable_open_cover'.1
        CountablyCompactSpace.isCountablyCompact_univ)
        (fun n ↦ U (f n).val) (fun n ↦ hUo _) hcovN
    classical
    refine ⟨hFfin.toFinset.image (fun n ↦ (f n).val), fun x hx ↦ ?_⟩
    obtain ⟨n, hnF, hxn⟩ := mem_iUnion₂.mp (hFcov hx)
    exact mem_iUnion₂.mpr
      ⟨(f n).val, Finset.mem_image_of_mem _ (hFfin.mem_toFinset.mpr hnF), hxn⟩
  · rw [not_nonempty_iff_eq_empty] at htne
    refine ⟨∅, fun x hx ↦ ?_⟩
    simpa [htne] using htcov hx

end PuncturedFedorchuk

/-! ## 8. `RudinDowker` and `RudinRealcompactification` (`¬ CountablyTightSpace`) -/

private theorem not_countablyTightSpace_of_pSpace_not_discrete {X : Type*} [TopologicalSpace X]
    [T1Space X] [PSpace X] (hnd : ¬DiscreteTopology X) : ¬CountablyTightSpace X := by
  intro hct
  have hex : ∃ x : X, ¬IsOpen ({x} : Set X) := by
    by_contra hall
    push Not at hall
    exact hnd (discreteTopology_iff_isOpen_singleton.mpr hall)
  obtain ⟨x, hx⟩ := hex
  have hcl : x ∈ closure ({x}ᶜ : Set X) := by
    rw [mem_closure_iff]
    intro U hUo hxU
    by_contra hemp
    push Not at hemp
    have hEq : U = {x} := by
      ext y
      simp only [mem_singleton_iff]
      exact ⟨fun hyU ↦ by_contra fun hne ↦ Set.eq_empty_iff_forall_notMem.mp hemp y ⟨hyU, hne⟩,
        fun hEq ↦ hEq ▸ hxU⟩
    exact hx (hEq ▸ hUo)
  obtain ⟨C, hCsub, hCc, hxC⟩ := hct.out ({x}ᶜ) x hcl
  have hCcl : IsClosed C := PSpace.isClosed_of_countable hCc
  rw [hCcl.closure_eq] at hxC
  exact hCsub hxC rfl

namespace RudinDowker

/-- Rudin's Dowker space does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space :=
  not_countablyTightSpace_of_pSpace_not_discrete fun _ ↦
    not_scatteredSpace inferInstance

end RudinDowker

namespace RudinRealcompactification

/-- Rudin's realcompactification does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space :=
  not_countablyTightSpace_of_pSpace_not_discrete fun _ ↦
    not_scatteredSpace inferInstance

end RudinRealcompactification

/-! ## 9. Generic theorems for `CompleteArcSpace` and `CompleteBernsteinSpace` -/

namespace CompleteArcSpace

variable {X : Type*} [TopologicalSpace X]

/-- If `X` is uncountable, `CompleteArcSpace X` does not satisfy the countable chain condition. -/
theorem not_ccc_of_uncountable [Uncountable X] :
    ¬∀ S : Set (Set (CompleteArcSpace X)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro h
  obtain ⟨x₀⟩ : Nonempty X := inferInstance
  let f : {y : X // y ≠ x₀} → Set (CompleteArcSpace X) :=
    fun y ↦ range (edgePt ⟨(x₀, y.val), y.property.symm⟩)
  have hf_inj : Function.Injective f := fun y₁ y₂ hEq ↦ by
    let t₀ : OpenI := ⟨1 / 2, by norm_num, by norm_num⟩
    have hmem : edgePt ⟨(x₀, y₁.val), y₁.property.symm⟩ t₀ ∈ f y₂ := hEq ▸ ⟨t₀, rfl⟩
    obtain ⟨_, ht⟩ := hmem
    have he := (edgePt_eq_iff.mp ht).1
    exact Subtype.ext (congrArg (fun e : Edge X ↦ e.val.2) he).symm
  have hcount : (range f).Countable := by
    apply h (range f)
    · rintro _ ⟨y, rfl⟩
      exact ⟨(isOpenEmbedding_edgePt _).isOpen_range,
        ⟨edgePt _ ⟨1 / 2, by norm_num, by norm_num⟩, ⟨1 / 2, by norm_num, by norm_num⟩, rfl⟩⟩
    · rintro _ ⟨y₁, rfl⟩ _ ⟨y₂, rfl⟩ hne
      change Disjoint (f y₁) (f y₂)
      rw [Set.disjoint_left]
      rintro _ ⟨t₁, rfl⟩ ⟨t₂, ht⟩
      have he := (edgePt_eq_iff.mp ht).1
      exact hne (congrArg f (Subtype.ext (congrArg (fun e : Edge X ↦ e.val.2) he).symm))
  have hsub_count : ({y : X | y ≠ x₀}).Countable := by
    have hpre := hcount.preimage hf_inj
    rw [preimage_range] at hpre
    have : Countable {y : X // y ≠ x₀} := countable_univ_iff.mp hpre
    exact Set.countable_coe_iff.mp this
  have hEq : (univ : Set X) = insert x₀ {y : X | y ≠ x₀} := by ext y; simp [em]
  exact not_countable_univ (α := X) (hEq ▸ hsub_count.insert x₀)

/-- If `X` is uncountable, `CompleteArcSpace X` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet_of_uncountable [Uncountable X] :
    ¬HasCountableDispersionSet (CompleteArcSpace X) := by
  rintro ⟨D, hDc, hDtd⟩
  obtain ⟨x₀⟩ : Nonempty X := inferInstance
  let bad : Set X := {y : X | ∃ (h : x₀ ≠ y) (t : OpenI), edgePt ⟨(x₀, y), h⟩ t ∈ D}
  have hbad_count : bad.Countable := by
    let proj : CompleteArcSpace X → X
      | .inl _ => x₀
      | .inr (e, _) => e.val.2
    refine (hDc.image proj).mono ?_
    rintro y ⟨h, t, htD⟩
    exact ⟨edgePt ⟨(x₀, y), h⟩ t, htD, rfl⟩
  obtain ⟨y, hyne, hybad⟩ : ∃ y : X, y ≠ x₀ ∧ y ∉ bad := by
    by_contra hall
    push Not at hall
    have hEq : (univ : Set X) = insert x₀ bad := by
      ext y; simp only [mem_univ, mem_insert_iff, true_iff]
      by_cases h : y = x₀
      · exact Or.inl h
      · exact Or.inr (hall y h)
    exact not_countable_univ (α := X) (hEq ▸ hbad_count.insert x₀)
  let e : Edge X := ⟨(x₀, y), hyne.symm⟩
  have hsub : range (edgePt e) ⊆ Dᶜ := by
    rintro _ ⟨t, rfl⟩ htD
    exact hybad ⟨hyne.symm, t, htD⟩
  have hpc : IsPreconnected (range (edgePt e)) := by
    have hpc_open : PreconnectedSpace OpenI :=
      isPreconnected_iff_preconnectedSpace.mp (isPreconnected_Ioo (a := (0 : ℝ)) (b := 1))
    rw [← image_univ]
    exact isPreconnected_univ.image (edgePt e) (isOpenEmbedding_edgePt e).continuous.continuousOn
  have h1 : edgePt e ⟨1 / 3, by norm_num, by norm_num⟩ ∈ range (edgePt e) := ⟨_, rfl⟩
  have h2 : edgePt e ⟨2 / 3, by norm_num, by norm_num⟩ ∈ range (edgePt e) := ⟨_, rfl⟩
  have hEq := hDtd _ hsub hpc h1 h2
  have ht := congrArg Subtype.val (edgePt_eq_iff.mp hEq).2
  norm_num at ht

/-- For any nontrivial `X`, `CompleteArcSpace X` is of the second category. -/
theorem not_isMeagre_univ [Nontrivial X] : ¬IsMeagre (univ : Set (CompleteArcSpace X)) := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  let e : Edge X := ⟨(x, y), hxy⟩
  have hemb := isOpenEmbedding_edgePt e
  rw [isMeagre_iff_countable_union_isNowhereDense] at h
  obtain ⟨S, hSnd, hSc, huniv⟩ := h
  have hmeag : IsMeagre (univ : Set OpenI) := by
    rw [isMeagre_iff_countable_union_isNowhereDense]
    refine ⟨(fun s ↦ edgePt e ⁻¹' s) '' S, ?_, hSc.image _, ?_⟩
    · rintro _ ⟨s, hsS, rfl⟩
      have hnd := hSnd s hsS
      rw [IsNowhereDense] at hnd ⊢
      rw [eq_empty_iff_forall_notMem]
      intro t ht
      have hopen : IsOpen (edgePt e '' interior (closure (edgePt e ⁻¹' s))) :=
        hemb.isOpenMap _ isOpen_interior
      have hsub : edgePt e '' interior (closure (edgePt e ⁻¹' s)) ⊆ closure s := by
        rintro _ ⟨t', ht', rfl⟩
        exact (hemb.continuous.closure_preimage_subset s) (interior_subset ht')
      have hmem : edgePt e t ∈ interior (closure s) := interior_maximal hsub hopen ⟨t, ht, rfl⟩
      rw [hnd] at hmem
      exact hmem
    · intro t _
      obtain ⟨s, hsS, hts⟩ := mem_sUnion.mp (huniv (mem_univ (edgePt e t)))
      exact mem_sUnion.mpr ⟨edgePt e ⁻¹' s, ⟨s, hsS, rfl⟩, hts⟩
  have hres : (∅ : Set OpenI) ∈ residual OpenI := by
    rwa [IsMeagre, compl_univ] at hmeag
  have : BaireSpace OpenI := isOpen_Ioo.baireSpace
  have : Nonempty OpenI := ⟨⟨1 / 2, by norm_num, by norm_num⟩⟩
  exact (dense_of_mem_residual hres).nonempty.ne_empty rfl

private theorem isOpen_compl_range_pts {X : Type*} [TopologicalSpace X] [T2Space X]
    {x₀ : X} {U₀ : Set X} (hU₀o : IsOpen U₀) (hx₀U₀ : x₀ ∈ U₀)
    {y : ℕ → X} (hyU : ∀ n, y n ∉ U₀) (hyne : ∀ n, x₀ ≠ y n) (hy_inj : Function.Injective y)
    (t : ℕ → OpenI) :
    IsOpen (range (fun n ↦ edgePt ⟨(x₀, y n), hyne n⟩ (t n)))ᶜ := by
  let pts (n : ℕ) : CompleteArcSpace X := edgePt ⟨(x₀, y n), hyne n⟩ (t n)
  let G : Set (CompleteArcSpace X) := (range pts)ᶜ
  refine ⟨?_, fun e ↦ ?_, fun x _ z hxz ↦ ?_, fun x _ ↦ ?_⟩
  · have : vertex ⁻¹' G = univ := by
      ext x; simp only [G, pts, mem_preimage, mem_compl_iff, mem_range, mem_univ, iff_true]
      rintro ⟨n, hn⟩; exact vertex_ne_edgePt _ _ _ hn.symm
    rw [this]; exact isOpen_univ
  · by_cases he : ∃ n : ℕ, e = ⟨(x₀, y n), hyne n⟩
    · obtain ⟨n, rfl⟩ := he
      have hEq : edgePt ⟨(x₀, y n), hyne n⟩ ⁻¹' G = {t n}ᶜ := by
        ext s
        simp only [G, pts, mem_preimage, mem_compl_iff, mem_range, mem_singleton_iff]
        constructor
        · intro h hst; exact h ⟨n, by rw [hst]⟩
        · rintro h ⟨m, hm⟩
          have heq := edgePt_eq_iff.mp hm
          have hmn : m = n := hy_inj (congrArg (fun e : Edge X ↦ e.val.2) heq.1)
          subst hmn
          exact h heq.2.symm
      rw [hEq]; exact isClosed_singleton.isOpen_compl
    · have hEq : edgePt e ⁻¹' G = univ := by
        ext s; simp only [G, pts, mem_preimage, mem_compl_iff, mem_range, mem_univ, iff_true]
        rintro ⟨n, hn⟩
        exact he ⟨n, (edgePt_eq_iff.mp hn).1.symm⟩
      rw [hEq]; exact isOpen_univ
  · constructor
    · by_cases hxz' : ∃ n : ℕ, x = x₀ ∧ z = y n
      · obtain ⟨n, rfl, rfl⟩ := hxz'
        refine ⟨(t n).val, (t n).property.1, fun s hs ⟨m, hm⟩ ↦ ?_⟩
        have heq := edgePt_eq_iff.mp hm
        have hmn : m = n := hy_inj (congrArg (fun e : Edge X ↦ e.val.2) heq.1)
        subst hmn
        exact hs.ne (congrArg Subtype.val heq.2).symm
      · refine ⟨1, one_pos, fun s _ ⟨m, hm⟩ ↦ ?_⟩
        have heq := (edgePt_eq_iff.mp hm).1
        exact hxz' ⟨m, (congrArg (fun e : Edge X ↦ e.val.1) heq).symm,
          (congrArg (fun e : Edge X ↦ e.val.2) heq).symm⟩
    · by_cases hxz' : ∃ n : ℕ, z = x₀ ∧ x = y n
      · obtain ⟨n, rfl, rfl⟩ := hxz'
        refine ⟨1 - (t n).val, sub_pos.mpr (t n).property.2, fun s hs ⟨m, hm⟩ ↦ ?_⟩
        have heq := edgePt_eq_iff.mp hm
        have hmn : m = n := hy_inj (congrArg (fun e : Edge X ↦ e.val.2) heq.1)
        subst hmn
        have hst := congrArg Subtype.val heq.2
        linarith
      · refine ⟨1, one_pos, fun s _ ⟨m, hm⟩ ↦ ?_⟩
        have heq := (edgePt_eq_iff.mp hm).1
        exact hxz' ⟨m, (congrArg (fun e : Edge X ↦ e.val.1) heq).symm,
          (congrArg (fun e : Edge X ↦ e.val.2) heq).symm⟩
  · by_cases hx0 : x = x₀
    · subst hx0
      refine ⟨U₀, hU₀o, hx₀U₀, fun _ _ ⟨_, h⟩ ↦ vertex_ne_edgePt _ _ _ h.symm,
        fun u _ v hv _ s ⟨m, hm⟩ ↦ ?_⟩
      have heq := (edgePt_eq_iff.mp hm).1
      have hv' : v = y m := (congrArg (fun e : Edge X ↦ e.val.2) heq).symm
      exact hyU m (hv' ▸ hv)
    · refine ⟨{x₀}ᶜ, isClosed_singleton.isOpen_compl, hx0,
        fun _ _ ⟨_, h⟩ ↦ vertex_ne_edgePt _ _ _ h.symm,
        fun u hu _ _ _ s ⟨m, hm⟩ ↦ ?_⟩
      have heq := (edgePt_eq_iff.mp hm).1
      exact hu (congrArg (fun e : Edge X ↦ e.val.1) heq).symm

/-- If `X` is infinite T₂, `CompleteArcSpace X` is not locally relatively compact. -/
theorem not_locallyRelativelyCompactSpace_of_infinite [T2Space X] [Infinite X] :
    ¬LocallyRelativelyCompactSpace (CompleteArcSpace X) := by
  classical
  intro h
  obtain ⟨x₀, U₀, hU₀o, hx₀U₀, hU₀inf⟩ : ∃ x₀ : X, ∃ U₀ : Set X,
      IsOpen U₀ ∧ x₀ ∈ U₀ ∧ U₀ᶜ.Infinite := by
    obtain ⟨a, b, hab⟩ := exists_pair_ne X
    obtain ⟨Ua, Ub, hUao, hUbo, haUa, hbUb, hdisj⟩ := t2_separation hab
    by_cases h1 : Uaᶜ.Infinite
    · exact ⟨a, Ua, hUao, haUa, h1⟩
    · refine ⟨b, Ub, hUbo, hbUb, ?_⟩
      intro h2
      have hcov : (univ : Set X) = Uaᶜ ∪ Ubᶜ := by
        ext z; simp only [mem_univ, mem_union, mem_compl_iff, true_iff]
        by_contra hnot; push Not at hnot
        exact Set.disjoint_left.mp hdisj hnot.1 hnot.2
      exact infinite_univ (hcov ▸ (not_infinite.mp h1).union h2)
  obtain ⟨W, hWo, hx₀W, hWcl⟩ := h.exists_isOpen_isCompact_closure (vertex x₀)
  have : Infinite (U₀ᶜ : Set X) := hU₀inf.to_subtype
  let emb := Infinite.natEmbedding (U₀ᶜ : Set X)
  let y (n : ℕ) : X := (emb n).val
  have hyU (n : ℕ) : y n ∉ U₀ := (emb n).property
  have hyne (n : ℕ) : x₀ ≠ y n := fun hEq ↦ hyU n (hEq ▸ hx₀U₀)
  have hy_inj : Function.Injective y := fun _ _ hEq ↦ emb.injective (Subtype.ext hEq)
  have hcol (n : ℕ) : ∃ ε : ℝ, 0 < ε ∧ ∀ t : OpenI, t.val < ε →
      edgePt ⟨(x₀, y n), hyne n⟩ t ∈ W := (hWo.2.2.1 x₀ hx₀W (y n) (hyne n)).1
  choose ε hεpos hεsub using hcol
  let t (n : ℕ) : OpenI := ⟨min (ε n / 2) (1 / 2), lt_min (half_pos (hεpos n)) (by norm_num),
    (min_le_right _ _).trans_lt (by norm_num)⟩
  let pts (n : ℕ) : CompleteArcSpace X := edgePt ⟨(x₀, y n), hyne n⟩ (t n)
  have hpts_mem (n : ℕ) : pts n ∈ closure W :=
    subset_closure (hεsub n (t n) ((min_le_left _ _).trans_lt (half_lt_self (hεpos n))))
  have hcl_pts : IsClosed (range pts) :=
    isOpen_compl_iff.mp (isOpen_compl_range_pts hU₀o hx₀U₀ hyU hyne hy_inj t)
  have hcomp_pts : IsCompact (range pts) := hWcl.of_isClosed_subset hcl_pts (by
    rintro _ ⟨n, rfl⟩; exact hpts_mem n)
  let U (n : ℕ) : Set (CompleteArcSpace X) := range (edgePt ⟨(x₀, y n), hyne n⟩)
  have hUo (n : ℕ) : IsOpen (U n) := (isOpenEmbedding_edgePt _).isOpen_range
  have hcov : range pts ⊆ ⋃ n : ℕ, U n := by
    rintro _ ⟨n, rfl⟩; exact mem_iUnion.mpr ⟨n, t n, rfl⟩
  obtain ⟨F, hFcov⟩ := hcomp_pts.elim_finite_subcover U hUo hcov
  obtain ⟨m, hm⟩ : ∃ m : ℕ, m ∉ F := by
    by_contra hall; push Not at hall
    exact infinite_univ (F.finite_toSet.subset fun n _ ↦ hall n)
  obtain ⟨n, hnF, ⟨s, hs⟩⟩ := mem_iUnion₂.mp (hFcov ⟨m, rfl⟩)
  have hEq : n = m := hy_inj (congrArg (fun e : Edge X ↦ e.val.2) (edgePt_eq_iff.mp hs).1)
  exact hm (hEq ▸ hnF)

/-- If `X` is first countable, `CompleteArcSpace X` is sequential. -/
theorem sequentialSpace_of_firstCountable [FirstCountableTopology X] :
    SequentialSpace (CompleteArcSpace X) := by
  classical
  refine ⟨fun A hAseq ↦ ?_⟩
  rw [← isOpen_compl_iff]
  refine ⟨?_, fun e ↦ ?_, fun x hx y hxy ↦ ?_, fun x hx ↦ ?_⟩
  · rw [preimage_compl, isOpen_compl_iff]
    exact IsSeqClosed.isClosed fun u z hu hulim ↦
      hAseq hu (isClosedEmbedding_vertex.continuous.continuousAt.tendsto.comp hulim)
  · rw [preimage_compl, isOpen_compl_iff]
    exact IsSeqClosed.isClosed fun u z hu hulim ↦
      hAseq hu ((isOpenEmbedding_edgePt e).continuous.continuousAt.tendsto.comp hulim)
  · constructor
    · by_contra hnot
      push Not at hnot
      choose t htlt htA using fun n : ℕ ↦ hnot (1 / ((n : ℝ) + 1)) (by positivity)
      have hlim : Tendsto (fun n ↦ edgePt ⟨(x, y), hxy⟩ (t n)) atTop (𝓝 (vertex x)) := by
        rw [tendsto_nhds]
        intro W hWo hxW
        obtain ⟨ε, hεpos, hεsub⟩ := (hWo.2.2.1 x hxW y hxy).1
        obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
        refine eventually_atTop.mpr ⟨N, fun n hn ↦ hεsub (t n) ((htlt n).trans ?_)⟩
        have hposn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        rw [div_lt_iff₀ hposn]
        have h1' : 1 / ε < (n : ℝ) + 1 := by
          have : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
          linarith
        rw [div_lt_iff₀ hεpos] at h1'
        linarith
      exact hx (hAseq (fun n ↦ not_not.mp (htA n)) hlim)
    · by_contra hnot
      push Not at hnot
      choose t htgt htA using fun n : ℕ ↦ hnot (1 / ((n : ℝ) + 1)) (by positivity)
      have hlim : Tendsto (fun n ↦ edgePt ⟨(y, x), hxy.symm⟩ (t n)) atTop (𝓝 (vertex x)) := by
        rw [tendsto_nhds]
        intro W hWo hxW
        obtain ⟨ε, hεpos, hεsub⟩ := (hWo.2.2.1 x hxW y hxy).2
        obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
        refine eventually_atTop.mpr ⟨N, fun n hn ↦ hεsub (t n) (lt_trans ?_ (htgt n))⟩
        have hposn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        have hlt : 1 / ((n : ℝ) + 1) < ε := by
          rw [div_lt_iff₀ hposn]
          have h1' : 1 / ε < (n : ℝ) + 1 := by
            have : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
            linarith
          rw [div_lt_iff₀ hεpos] at h1'
          linarith
        linarith
      exact hx (hAseq (fun n ↦ not_not.mp (htA n)) hlim)
  · have hv_open : IsOpen (vertex ⁻¹' Aᶜ) := by
      rw [preimage_compl, isOpen_compl_iff]
      exact IsSeqClosed.isClosed fun u z hu hulim ↦
        hAseq hu (isClosedEmbedding_vertex.continuous.continuousAt.tendsto.comp hulim)
    obtain ⟨B, hB⟩ := (𝓝 x).exists_antitone_basis
    by_contra hnot
    push Not at hnot
    have hex (n : ℕ) : ∃ u ∈ B n, ∃ v ∈ B n, ∃ (huv : u ≠ v) (t : OpenI),
        edgePt ⟨(u, v), huv⟩ t ∈ A := by
      obtain ⟨U, hUB, hUo, hxU⟩ := mem_nhds_iff.mp (hB.mem n)
      obtain ⟨u, hu, v, hv, huv, t, htA⟩ :=
        hnot (U ∩ vertex ⁻¹' Aᶜ) (hUo.inter hv_open) ⟨hxU, hx⟩ inter_subset_right
      exact ⟨u, hUB hu.1, v, hUB hv.1, huv, t, not_not.mp htA⟩
    choose u hu v hv huv t htA using hex
    have hlim : Tendsto (fun n ↦ edgePt ⟨(u n, v n), huv n⟩ (t n)) atTop (𝓝 (vertex x)) := by
      rw [tendsto_nhds]
      intro W hWo hxW
      obtain ⟨U, hUo, hxU, _, hUedge⟩ := hWo.2.2.2 x hxW
      obtain ⟨N, _, hNU⟩ := hB.toHasBasis.mem_iff.mp (hUo.mem_nhds hxU)
      exact eventually_atTop.mpr ⟨N, fun n hn ↦ hUedge (u n) (hNU (hB.antitone hn (hu n)))
        (v n) (hNU (hB.antitone hn (hv n))) (huv n) (t n)⟩
    exact hx (hAseq htA hlim)

/-- If `X` is T₂ and not discrete, `CompleteArcSpace X` is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace_of_not_discrete [T2Space X] (hnd : ¬DiscreteTopology X) :
    ¬FrechetUrysohnSpace (CompleteArcSpace X) := by
  classical
  intro hFU
  obtain ⟨x, hx⟩ : ∃ x : X, ¬IsOpen ({x} : Set X) := by
    by_contra hall; push Not at hall
    exact hnd (discreteTopology_iff_isOpen_singleton.mpr hall)
  obtain ⟨w₀, hw₀ne⟩ : ∃ w₀ : X, w₀ ≠ x := by
    by_contra hall; push Not at hall
    exact hx (by convert isOpen_univ; ext y; simp [hall y])
  let S : Set (CompleteArcSpace X) :=
    {q | ∃ (z : X) (hzne : z ≠ w₀) (t : OpenI), z ≠ x ∧ q = edgePt ⟨(z, w₀), hzne⟩ t}
  have hxcl : vertex x ∈ closure S := by
    rw [mem_closure_iff]
    intro W hWo hxW
    obtain ⟨U, hUo, hxU, hUW, _⟩ := hWo.2.2.2 x hxW
    obtain ⟨z, hzU, hzx, hzw⟩ : ∃ z ∈ U, z ≠ x ∧ z ≠ w₀ := by
      by_contra hall; push Not at hall
      have hopen : IsOpen (U ∩ {w₀}ᶜ) := hUo.inter isClosed_singleton.isOpen_compl
      have hEq : U ∩ {w₀}ᶜ = {x} := by
        ext y; simp only [mem_inter_iff, mem_compl_iff, mem_singleton_iff]
        exact ⟨fun ⟨hyU, hyw⟩ ↦ by_contra fun hyx ↦ hyw (hall y hyU hyx),
          fun hEq ↦ hEq ▸ ⟨hxU, hw₀ne.symm⟩⟩
      exact hx (hEq ▸ hopen)
    obtain ⟨ε, hεpos, hεsub⟩ := (hWo.2.2.1 z (hUW hzU) w₀ hzw).1
    let t₀ : OpenI := ⟨min (ε / 2) (1 / 2), lt_min (half_pos hεpos) (by norm_num),
      (min_le_right _ _).trans_lt (by norm_num)⟩
    exact ⟨edgePt ⟨(z, w₀), hzw⟩ t₀,
      hεsub t₀ ((min_le_left _ _).trans_lt (half_lt_self hεpos)), z, hzw, t₀, hzx, rfl⟩
  obtain ⟨seq, hseqS, hseqlim⟩ := hFU.closure_subset_seqClosure S hxcl
  choose z hzw t hzx hseqEq using hseqS
  -- Case 1: some `z₀` repeats infinitely often; Case 2: infinitely many distinct `z n`.
  by_cases hrep : ∃ z₀ : X, {n : ℕ | z n = z₀}.Infinite
  · obtain ⟨z₀, hz₀inf⟩ := hrep
    obtain ⟨n₀, hn₀⟩ := hz₀inf.nonempty
    have hz₀ne : z₀ ≠ x := hn₀ ▸ hzx n₀
    obtain ⟨U, hUo, hxU, hz₀not, hw₀not⟩ : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ z₀ ∉ U ∧ w₀ ∉ U :=
      ⟨{z₀}ᶜ ∩ {w₀}ᶜ, isClosed_singleton.isOpen_compl.inter isClosed_singleton.isOpen_compl,
        ⟨hz₀ne.symm, hw₀ne.symm⟩, fun h ↦ h.1 rfl, fun h ↦ h.2 rfl⟩
    let W : Set (CompleteArcSpace X) :=
      vertex '' U ∪ {q | ∃ (e : Edge X) (s : OpenI), (e.val.1 ∈ U ∨ e.val.2 ∈ U) ∧ q = edgePt e s}
    have hWo : IsOpen W := by
      refine ⟨?_, fun e ↦ ?_, fun a ha b hab ↦ ?_, fun a ha ↦ ?_⟩
      · have hEq : vertex ⁻¹' W = U := by
          ext a; simp only [W, mem_preimage, mem_union, mem_image, mem_ofPred_eq]
          exact ⟨by rintro (⟨u, hu, hEq⟩ | ⟨_, _, _, hEq⟩); · exact vertex_injective hEq ▸ hu
                    · exact (vertex_ne_edgePt _ _ _ hEq).elim,
                 fun ha ↦ Or.inl ⟨a, ha, rfl⟩⟩
        rw [hEq]; exact hUo
      · by_cases he : e.val.1 ∈ U ∨ e.val.2 ∈ U
        · have : edgePt e ⁻¹' W = univ := eq_univ_of_forall fun s ↦ Or.inr ⟨e, s, he, rfl⟩
          rw [this]; exact isOpen_univ
        · have : edgePt e ⁻¹' W = ∅ := eq_empty_iff_forall_notMem.mpr fun s hs ↦ by
            rcases hs with ⟨_, _, hEq⟩ | ⟨e', s', he', hEq⟩
            · exact vertex_ne_edgePt _ _ _ hEq
            · exact he ((edgePt_eq_iff.mp hEq).1 ▸ he')
          rw [this]; exact isOpen_empty
      · have haU : a ∈ U := by
          rcases ha with ⟨u, hu, hEq⟩ | ⟨_, _, _, hEq⟩
          · exact vertex_injective hEq ▸ hu
          · exact (vertex_ne_edgePt _ _ _ hEq).elim
        exact ⟨⟨1, one_pos, fun s _ ↦ Or.inr ⟨_, s, Or.inl haU, rfl⟩⟩,
          ⟨1, one_pos, fun s _ ↦ Or.inr ⟨_, s, Or.inr haU, rfl⟩⟩⟩
      · have haU : a ∈ U := by
          rcases ha with ⟨u, hu, hEq⟩ | ⟨_, _, _, hEq⟩
          · exact vertex_injective hEq ▸ hu
          · exact (vertex_ne_edgePt _ _ _ hEq).elim
        exact ⟨U, hUo, haU, fun u hu ↦ Or.inl ⟨u, hu, rfl⟩,
          fun u hu _ _ huv s ↦ Or.inr ⟨⟨(u, _), huv⟩, s, Or.inl hu, rfl⟩⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hseqlim.eventually (hWo.mem_nhds (Or.inl ⟨x, hxU, rfl⟩)))
    obtain ⟨n, hnz, hnN⟩ := (hz₀inf.sdiff (finite_Iio N)).nonempty
    have hmem := hN n (not_lt.mp hnN)
    rw [hseqEq n] at hmem
    rcases hmem with ⟨_, _, hEq⟩ | ⟨e', s', he', hEq⟩
    · exact vertex_ne_edgePt _ _ _ hEq
    · have he1 : e'.val.1 = z n :=
        (congrArg (fun e : Edge X ↦ e.val.1) (edgePt_eq_iff.mp hEq).1).symm
      have he2 : e'.val.2 = w₀ :=
        (congrArg (fun e : Edge X ↦ e.val.2) (edgePt_eq_iff.mp hEq).1).symm
      rcases he' with h1 | h2
      · exact hz₀not (hnz ▸ he1 ▸ h1)
      · exact hw₀not (he2 ▸ h2)
  · push Not at hrep
    -- Infinitely many distinct `z n`, build open `W` avoiding `seq n` on every edge `(z n, w₀)`!
    let U : Set X := {w₀}ᶜ
    have hUo : IsOpen U := isClosed_singleton.isOpen_compl
    have hxU : x ∈ U := hw₀ne.symm
    -- For each `a ≠ w₀`, let `T a = {t n | z n = a}` (finite!).
    have hTfin (a : X) : {n : ℕ | z n = a}.Finite := hrep a
    have hmin (a : X) : ∃ δ : ℝ, 0 < δ ∧ ∀ n, z n = a → δ ≤ (t n).val := by
      let F : Finset ℕ := (hTfin a).toFinset
      by_cases hne : F.Nonempty
      · refine ⟨F.inf' hne fun n ↦ (t n).val,
          (Finset.lt_inf'_iff hne).mpr fun n _ ↦ (t n).property.1,
          fun n hn ↦ Finset.inf'_le (fun m ↦ (t m).val) ((hTfin a).mem_toFinset.mpr hn)⟩
      · exact ⟨1, one_pos, fun n hn ↦ (hne ⟨n, (hTfin a).mem_toFinset.mpr hn⟩).elim⟩
    choose δ hδpos hδle using hmin
    let W : Set (CompleteArcSpace X) :=
      vertex '' U ∪
      {q | ∃ (e : Edge X) (s : OpenI), e.val.1 ∈ U ∧ e.val.2 ∈ U ∧ q = edgePt e s} ∪
      {q | ∃ (a : X) (haw : a ≠ w₀) (s : OpenI), s.val < δ a ∧ q = edgePt ⟨(a, w₀), haw⟩ s} ∪
      {q | ∃ (a : X) (haw : a ≠ w₀) (s : OpenI), q = edgePt ⟨(w₀, a), haw.symm⟩ s}
    have hWo : IsOpen W := by
      refine ⟨?_, fun e ↦ ?_, fun a ha b hab ↦ ?_, fun a ha ↦ ?_⟩
      · have hEq : vertex ⁻¹' W = U := by
          ext a; simp only [W, mem_preimage, mem_union, mem_image, mem_ofPred_eq]
          constructor
          · rintro (((⟨u, hu, hEq⟩ | ⟨_, _, _, _, hEq⟩) | ⟨_, _, _, _, hEq⟩) | ⟨_, _, _, hEq⟩)
            · exact vertex_injective hEq ▸ hu
            · exact (vertex_ne_edgePt _ _ _ hEq).elim
            · exact (vertex_ne_edgePt _ _ _ hEq).elim
            · exact (vertex_ne_edgePt _ _ _ hEq).elim
          · intro ha; exact Or.inl (Or.inl (Or.inl ⟨a, ha, rfl⟩))
        rw [hEq]; exact hUo
      · by_cases h1 : e.val.1 = w₀
        · have : edgePt e ⁻¹' W = univ := eq_univ_of_forall fun s ↦ by
            have h2 : e.val.2 ≠ w₀ := fun h2 ↦ e.property (h1.trans h2.symm)
            refine Or.inr ⟨e.val.2, h2, s, ?_⟩
            congr 1; apply Subtype.ext; exact Prod.ext h1 rfl
          rw [this]; exact isOpen_univ
        · by_cases h2 : e.val.2 = w₀
          · have hEq : edgePt e ⁻¹' W = {s : OpenI | s.val < δ e.val.1} := by
              ext s
              simp only [W, mem_preimage, mem_union, mem_image, mem_ofPred_eq]
              constructor
              · rintro (((⟨_, _, hEq⟩ | ⟨e', _, _, he'2, hEq⟩) | ⟨a, haw, s', hs', hEq⟩) |
                    ⟨a, haw, s', hEq⟩)
                · exact (vertex_ne_edgePt _ _ _ hEq).elim
                · exact (he'2
                    ((congrArg (fun e : Edge X ↦ e.val.2) (edgePt_eq_iff.mp hEq).1).symm.trans
                      h2)).elim
                · have hEqe := edgePt_eq_iff.mp hEq
                  have ha : e.val.1 = a := congrArg (fun e : Edge X ↦ e.val.1) hEqe.1
                  rw [ha, hEqe.2]; exact hs'
                · exact (h1 (congrArg (fun e : Edge X ↦ e.val.1) (edgePt_eq_iff.mp hEq).1)).elim
              · intro hs
                refine Or.inl (Or.inr ⟨e.val.1, h1, s, hs, ?_⟩)
                congr 1; apply Subtype.ext; exact Prod.ext rfl h2
            rw [hEq]; exact isOpen_Iio.preimage continuous_subtypeVal
          · have : edgePt e ⁻¹' W = univ :=
              eq_univ_of_forall fun s ↦ Or.inl (Or.inl (Or.inr ⟨e, s, h1, h2, rfl⟩))
            rw [this]; exact isOpen_univ
      · have haU : a ∈ U := by
          rcases ha with ((⟨u, hu, hEq⟩ | ⟨_, _, _, _, hEq⟩) | ⟨_, _, _, _, hEq⟩) | ⟨_, _, _, hEq⟩
          · exact vertex_injective hEq ▸ hu
          · exact (vertex_ne_edgePt _ _ _ hEq).elim
          · exact (vertex_ne_edgePt _ _ _ hEq).elim
          · exact (vertex_ne_edgePt _ _ _ hEq).elim
        constructor
        · by_cases hb : b = w₀
          · subst hb
            exact ⟨δ a, hδpos a, fun s hs ↦ Or.inl (Or.inr ⟨a, hab, s, hs, rfl⟩)⟩
          · exact ⟨1, one_pos, fun s _ ↦ Or.inl (Or.inl (Or.inr ⟨⟨(a, b), hab⟩, s, haU, hb, rfl⟩))⟩
        · by_cases hb : b = w₀
          · subst hb
            exact ⟨1, one_pos, fun s _ ↦ Or.inr ⟨a, hab, s, rfl⟩⟩
          · exact ⟨1, one_pos, fun s _ ↦
              Or.inl (Or.inl (Or.inr ⟨⟨(b, a), hab.symm⟩, s, hb, haU, rfl⟩))⟩
      · have haU : a ∈ U := by
          rcases ha with ((⟨u, hu, hEq⟩ | ⟨_, _, _, _, hEq⟩) | ⟨_, _, _, _, hEq⟩) | ⟨_, _, _, hEq⟩
          · exact vertex_injective hEq ▸ hu
          · exact (vertex_ne_edgePt _ _ _ hEq).elim
          · exact (vertex_ne_edgePt _ _ _ hEq).elim
          · exact (vertex_ne_edgePt _ _ _ hEq).elim
        exact ⟨U, hUo, haU, fun u hu ↦ Or.inl (Or.inl (Or.inl ⟨u, hu, rfl⟩)),
          fun u hu v hv huv s ↦ Or.inl (Or.inl (Or.inr ⟨⟨(u, v), huv⟩, s, hu, hv, rfl⟩))⟩
    obtain ⟨n, hn⟩ :=
      (hseqlim.eventually (hWo.mem_nhds (Or.inl (Or.inl (Or.inl ⟨x, hxU, rfl⟩))))).exists
    rw [hseqEq n] at hn
    rcases hn with ((⟨_, _, hEq⟩ | ⟨e', _, _, he'2, hEq⟩) | ⟨a, haw, s', hs', hEq⟩) |
        ⟨a, haw, s', hEq⟩
    · exact vertex_ne_edgePt _ _ _ hEq
    · exact he'2 (congrArg (fun e : Edge X ↦ e.val.2) (edgePt_eq_iff.mp hEq).1).symm
    · have hEqe := edgePt_eq_iff.mp hEq
      have ha : z n = a := congrArg (fun e : Edge X ↦ e.val.1) hEqe.1
      have hs : t n = s' := hEqe.2
      exact (hδle a n ha).not_gt (hs ▸ hs')
    · exact hzw n (congrArg (fun e : Edge X ↦ e.val.1) (edgePt_eq_iff.mp hEq).1)

end CompleteArcSpace

/-! ## 10. `CompleteBernsteinSpace` and concrete Rudin / Nyikos arc & Bernstein closures -/

namespace CompleteBernsteinSpace

variable {X : Type*} [TopologicalSpace X]

private theorem exists_openB_pair : ∃ s₁ s₂ : OpenB, s₁ ≠ s₂ := by
  have hinf : Infinite OpenB := by
    have hcard : #Bernstein = 𝔠 := BernsteinPlane.cardinal_carrier
    have hfin : ¬Finite OpenB := by
      intro hF
      have hle : #Bernstein ≤ #OpenB + 2 := by
        let f : Bernstein → OpenB ⊕ Bool := fun w ↦
          if h0 : w = p₀ then .inr false
          else if h1 : w = p₁ then .inr true
          else .inl ⟨w, h0, h1⟩
        have hf : Function.Injective f := by
          intro a b h
          dsimp [f] at h
          split_ifs at h with ha0 ha1 hb0 hb1 <;> simp_all
        have h1 := Cardinal.mk_le_of_injective hf
        rw [Cardinal.mk_sum, Cardinal.mk_fintype Bool, Fintype.card_bool,
          Cardinal.lift_uzero, Cardinal.lift_natCast] at h1
        exact h1
      have hfinB : #OpenB < ℵ₀ := Cardinal.mk_lt_aleph0
      have hlt : #Bernstein < ℵ₀ := hle.trans_lt
        (Cardinal.add_lt_aleph0 hfinB (Cardinal.natCast_lt_aleph0 (n := 2)))
      exact (Cardinal.aleph0_lt_continuum).not_ge (hcard ▸ hlt.le)
    exact not_finite_iff_infinite.mp hfin
  exact exists_pair_ne OpenB

/-- If `X` is uncountable, `CompleteBernsteinSpace X` does not satisfy ccc. -/
theorem not_ccc_of_uncountable [Uncountable X] :
    ¬∀ S : Set (Set (CompleteBernsteinSpace X)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro h
  obtain ⟨x₀⟩ : Nonempty X := inferInstance
  obtain ⟨s₀, _, _⟩ := exists_openB_pair
  let f : {y : X // y ≠ x₀} → Set (CompleteBernsteinSpace X) :=
    fun y ↦ range (edgePt ⟨(x₀, y.val), y.property.symm⟩)
  have hf_inj : Function.Injective f := fun y₁ y₂ hEq ↦ by
    have hmem : edgePt ⟨(x₀, y₁.val), y₁.property.symm⟩ s₀ ∈ f y₂ := hEq ▸ ⟨s₀, rfl⟩
    obtain ⟨_, ht⟩ := hmem
    have he := (edgePt_eq_iff.mp ht).1
    exact Subtype.ext (congrArg (fun e : Edge X ↦ e.val.2) he).symm
  have hcount : (range f).Countable := by
    apply h (range f)
    · rintro _ ⟨y, rfl⟩
      exact ⟨(isOpenEmbedding_edgePt _).isOpen_range, ⟨edgePt _ s₀, s₀, rfl⟩⟩
    · rintro _ ⟨y₁, rfl⟩ _ ⟨y₂, rfl⟩ hne
      change Disjoint (f y₁) (f y₂)
      rw [Set.disjoint_left]
      rintro _ ⟨t₁, rfl⟩ ⟨t₂, ht⟩
      have he := (edgePt_eq_iff.mp ht).1
      exact hne (congrArg f (Subtype.ext (congrArg (fun e : Edge X ↦ e.val.2) he).symm))
  have hsub_count : ({y : X | y ≠ x₀}).Countable := by
    have hpre := hcount.preimage hf_inj
    rw [preimage_range] at hpre
    have : Countable {y : X // y ≠ x₀} := countable_univ_iff.mp hpre
    exact Set.countable_coe_iff.mp this
  have hEq : (univ : Set X) = insert x₀ {y : X | y ≠ x₀} := by ext y; simp [em]
  exact not_countable_univ (α := X) (hEq ▸ hsub_count.insert x₀)

/-- If `X` is uncountable, `CompleteBernsteinSpace X` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet_of_uncountable [Uncountable X] :
    ¬HasCountableDispersionSet (CompleteBernsteinSpace X) := by
  rintro ⟨D, hDc, hDtd⟩
  obtain ⟨x₀⟩ : Nonempty X := inferInstance
  let bad : Set X := {y : X | ∃ (h : x₀ ≠ y) (s : OpenB), edgePt ⟨(x₀, y), h⟩ s ∈ D}
  have hbad_count : bad.Countable := by
    let proj : CompleteBernsteinSpace X → X
      | .inl _ => x₀
      | .inr (e, _) => e.val.2
    refine (hDc.image proj).mono ?_
    rintro y ⟨h, s, hsD⟩
    exact ⟨edgePt ⟨(x₀, y), h⟩ s, hsD, rfl⟩
  obtain ⟨y, hyne, hybad⟩ : ∃ y : X, y ≠ x₀ ∧ y ∉ bad := by
    by_contra hall
    push Not at hall
    have hEq : (univ : Set X) = insert x₀ bad := by
      ext y; simp only [mem_univ, mem_insert_iff, true_iff]
      by_cases h : y = x₀
      · exact Or.inl h
      · exact Or.inr (hall y h)
    exact not_countable_univ (α := X) (hEq ▸ hbad_count.insert x₀)
  let e : Edge X := ⟨(x₀, y), hyne.symm⟩
  -- Pick a small open ball inside `OpenB` (a metric ball in `Bernstein` avoiding `p₀, p₁`).
  obtain ⟨s₀, _, _⟩ := exists_openB_pair
  let r : ℝ := min (dist s₀.val p₀) (dist s₀.val p₁) / 2
  have hr : 0 < r := half_pos (lt_min (dist_pos.mpr s₀.property.1) (dist_pos.mpr s₀.property.2))
  let B : Set OpenB := {s : OpenB | s.val ∈ Metric.ball s₀.val r}
  have hBpc : IsPreconnected B := by
    have hsub : Subtype.val '' B = Metric.ball s₀.val r := by
      ext w
      simp only [B, mem_image, mem_ofPred_eq, Metric.mem_ball]
      constructor
      · rintro ⟨s, hs, rfl⟩; exact hs
      · intro hw
        have h0 : w ≠ p₀ := fun hEq ↦ by
          rw [hEq] at hw
          rw [dist_comm] at hw
          have hmin : min (dist s₀.val p₀) (dist s₀.val p₁) ≤ dist s₀.val p₀ := min_le_left _ _
          have hnn : 0 ≤ dist s₀.val p₀ := dist_nonneg
          dsimp [r] at hw
          linarith
        have h1 : w ≠ p₁ := fun hEq ↦ by
          rw [hEq] at hw
          rw [dist_comm] at hw
          have hmin : min (dist s₀.val p₀) (dist s₀.val p₁) ≤ dist s₀.val p₁ := min_le_right _ _
          have hnn : 0 ≤ dist s₀.val p₁ := dist_nonneg
          dsimp [r] at hw
          linarith
        exact ⟨⟨w, h0, h1⟩, hw, rfl⟩
    have hInd : IsInducing (Subtype.val : OpenB → Bernstein) := ⟨rfl⟩
    rw [← hInd.isPreconnected_image, hsub]
    exact isPreconnected_ball s₀.val r
  have hsub : edgePt e '' B ⊆ Dᶜ := by
    rintro _ ⟨s, _, rfl⟩ hsD
    exact hybad ⟨hyne.symm, s, hsD⟩
  have hpc : IsPreconnected (edgePt e '' B) :=
    hBpc.image (edgePt e) (isOpenEmbedding_edgePt e).continuous.continuousOn
  obtain ⟨z, hzball, hzne⟩ : ∃ z : Bernstein, z ∈ Metric.ball s₀.val r ∧ z ≠ s₀.val := by
    let O : Set (ℝ × ℝ) := Metric.ball s₀.val.val r \ {s₀.val.val}
    have hOo : IsOpen O := Metric.isOpen_ball.sdiff isClosed_singleton
    have hOne : O.Nonempty := by
      refine ⟨(s₀.val.val.1 + r / 2, s₀.val.val.2), ?_, fun hEq ↦ ?_⟩
      · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
        simp only [add_sub_cancel_left, sub_self, abs_zero, abs_of_pos (half_pos hr)]
        exact max_lt (half_lt_self hr) hr
      · have := congrArg Prod.fst hEq; dsimp at this; linarith
    obtain ⟨w, hwO, hwC⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty O hOo hOne
    exact ⟨⟨w, hwC⟩, hwO.1, fun hEq ↦ hwO.2 (congrArg Subtype.val hEq)⟩
  have hz0 : z ≠ p₀ := fun hEq ↦ by
    rw [hEq] at hzball; rw [Metric.mem_ball, dist_comm] at hzball
    have hmin : min (dist s₀.val p₀) (dist s₀.val p₁) ≤ dist s₀.val p₀ := min_le_left _ _
    have hnn : 0 ≤ dist s₀.val p₀ := dist_nonneg
    dsimp [r] at hzball
    linarith
  have hz1 : z ≠ p₁ := fun hEq ↦ by
    rw [hEq] at hzball; rw [Metric.mem_ball, dist_comm] at hzball
    have hmin : min (dist s₀.val p₀) (dist s₀.val p₁) ≤ dist s₀.val p₁ := min_le_right _ _
    have hnn : 0 ≤ dist s₀.val p₁ := dist_nonneg
    dsimp [r] at hzball
    linarith
  let s₁ : OpenB := ⟨z, hz0, hz1⟩
  have hEq := hDtd _ hsub hpc ⟨s₀, Metric.mem_ball_self hr, rfl⟩ ⟨s₁, hzball, rfl⟩
  exact hzne (congrArg Subtype.val (edgePt_eq_iff.mp hEq).2).symm

/-- For any nontrivial `X`, `CompleteBernsteinSpace X` is meagre (first category). -/
theorem isMeagre_univ [Nontrivial X] : IsMeagre (univ : Set (CompleteBernsteinSpace X)) := by
  have hsub_res : BernsteinPlane.carrier ⊆ BernsteinMeagreReservoir.planeReservoir := by
    rintro _ ⟨a, rfl⟩
    exact (BernsteinRecursion.pairs_spec
      (fun a ↦ (BernsteinPlane.enumeration a).val ∩ BernsteinMeagreReservoir.planeReservoir)
      (fun a ↦ BernsteinMeagreReservoir.cardinal_inter_continuum
        (BernsteinPlane.enumeration a)) a).1.2
  obtain ⟨T, hTnd, hTc, hTcov⟩ :=
    isMeagre_iff_countable_union_isNowhereDense.mp BernsteinMeagreReservoir.isMeagre_planeReservoir
  let M (F : Set (ℝ × ℝ)) : Set (CompleteBernsteinSpace X) :=
    {q | ∃ (e : Edge X) (s : OpenB), s.val.val ∈ closure F ∧ q = edgePt e s}
  rw [isMeagre_iff_countable_union_isNowhereDense]
  refine ⟨insert (range vertex) (M '' T), ?_, (hTc.image M).insert _, ?_⟩
  · rintro A (rfl | ⟨F, hFT, rfl⟩)
    · rw [IsNowhereDense, isClosedEmbedding_vertex.isClosed_range.closure_eq]
      rw [eq_empty_iff_forall_notMem]
      intro q hq
      obtain ⟨x, hx⟩ := interior_subset hq
      subst hx
      obtain ⟨y, hxy⟩ := exists_ne x
      obtain ⟨ε, hεpos, hεsub⟩ := ((isOpen_iff.mp isOpen_interior).2.2.1 x hq y hxy.symm).1
      let r : ℝ := min ε (d₀ / 2)
      have hr : 0 < r := lt_min hεpos (half_pos d₀_pos)
      let O : Set (ℝ × ℝ) := Metric.ball p₀.val r \ {p₀.val}
      have hOo : IsOpen O := Metric.isOpen_ball.sdiff isClosed_singleton
      have hOne : O.Nonempty := ⟨(p₀.val.1 + r / 2, p₀.val.2), by
        rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
        simp only [add_sub_cancel_left, sub_self, abs_zero, abs_of_pos (half_pos hr)]
        exact max_lt (half_lt_self hr) hr,
        fun hEq ↦ by have := congrArg Prod.fst hEq; dsimp at this; linarith⟩
      obtain ⟨w, hwO, hwC⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty O hOo hOne
      have hw0 : (⟨w, hwC⟩ : Bernstein) ≠ p₀ := fun hEq ↦ hwO.2 (congrArg Subtype.val hEq)
      have hw1 : (⟨w, hwC⟩ : Bernstein) ≠ p₁ := fun hEq ↦ by
        have hlt : dist p₁ p₀ < d₀ / 2 :=
          (hEq ▸ hwO.1 : dist p₁.val p₀.val < r).trans_le (min_le_right _ _)
        rw [dist_comm] at hlt
        exact (half_lt_self d₀_pos).not_gt hlt
      have hmem := interior_subset (hεsub ⟨⟨w, hwC⟩, hw0, hw1⟩
        ((hwO.1 : dist (⟨w, hwC⟩ : Bernstein) p₀ < r).trans_le (min_le_left _ _)))
      obtain ⟨z, hz⟩ := hmem
      exact vertex_ne_edgePt _ _ _ hz
    · -- Show `M F` is nowhere dense!
      rw [IsNowhereDense, eq_empty_iff_forall_notMem]
      intro q hq
      have hcl_sub : closure (M F) ⊆ range vertex ∪ M F := by
        intro p hp
        cases p with
        | inl x => exact Or.inl ⟨x, rfl⟩
        | inr es =>
          rcases es with ⟨e, s⟩
          refine Or.inr ⟨e, s, ?_, rfl⟩
          by_contra hnot
          let W : Set (CompleteBernsteinSpace X) :=
            edgePt e '' {s' : OpenB | s'.val.val ∈ (closure F)ᶜ}
          have hWo : IsOpen W := (isOpenEmbedding_edgePt e).isOpenMap _
            (isClosed_closure.isOpen_compl.preimage
              (continuous_subtypeVal.comp continuous_subtypeVal))
          obtain ⟨p', ⟨s', hs', rfl⟩, ⟨e'', s'', hs'', hEq⟩⟩ :=
            mem_closure_iff.mp hp W hWo ⟨s, hnot, rfl⟩
          exact hs' ((edgePt_eq_iff.mp hEq).2 ▸ hs'')
      -- `interior (closure (M F))` is nonempty open, so it contains some `edgePt e s`!
      have hhas_edge : ∃ (e : Edge X) (s : OpenB), edgePt e s ∈ interior (closure (M F)) := by
        cases q with
        | inr es => exact ⟨es.1, es.2, hq⟩
        | inl x =>
          obtain ⟨y, hxy⟩ := exists_ne x
          obtain ⟨ε, hεpos, hεsub⟩ := ((isOpen_iff.mp isOpen_interior).2.2.1 x hq y hxy.symm).1
          let r : ℝ := min ε (d₀ / 2)
          have hr : 0 < r := lt_min hεpos (half_pos d₀_pos)
          let O : Set (ℝ × ℝ) := Metric.ball p₀.val r \ {p₀.val}
          have hOo : IsOpen O := Metric.isOpen_ball.sdiff isClosed_singleton
          have hOne : O.Nonempty := ⟨(p₀.val.1 + r / 2, p₀.val.2), by
            rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
            simp only [add_sub_cancel_left, sub_self, abs_zero, abs_of_pos (half_pos hr)]
            exact max_lt (half_lt_self hr) hr,
            fun hEq ↦ by have := congrArg Prod.fst hEq; dsimp at this; linarith⟩
          obtain ⟨w, hwO, hwC⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty O hOo hOne
          have hw0 : (⟨w, hwC⟩ : Bernstein) ≠ p₀ := fun hEq ↦ hwO.2 (congrArg Subtype.val hEq)
          have hw1 : (⟨w, hwC⟩ : Bernstein) ≠ p₁ := fun hEq ↦ by
            have hlt : dist p₁ p₀ < d₀ / 2 :=
              (hEq ▸ hwO.1 : dist p₁.val p₀.val < r).trans_le (min_le_right _ _)
            rw [dist_comm] at hlt
            exact (half_lt_self d₀_pos).not_gt hlt
          exact ⟨⟨(x, y), hxy.symm⟩, ⟨⟨w, hwC⟩, hw0, hw1⟩,
            hεsub ⟨⟨w, hwC⟩, hw0, hw1⟩ ((hwO.1 : dist _ _ < r).trans_le (min_le_left _ _))⟩
      obtain ⟨e, s, hes⟩ := hhas_edge
      have hopenB : IsOpen (edgePt e ⁻¹' interior (closure (M F))) :=
        isOpen_interior.preimage (isOpenEmbedding_edgePt e).continuous
      obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.mp hopenB s hes
      let r' : ℝ := min r (min (dist s.val p₀) (dist s.val p₁) / 2)
      have hr' : 0 < r' := lt_min hr
        (half_pos (lt_min (dist_pos.mpr s.property.1) (dist_pos.mpr s.property.2)))
      have hdense_compl : Dense (closure F)ᶜ := by
        rw [← interior_eq_empty_iff_dense_compl]; exact hTnd F hFT
      obtain ⟨z, hzball, hzF⟩ :=
        hdense_compl.inter_open_nonempty (Metric.ball s.val.val r') Metric.isOpen_ball
          ⟨s.val.val, Metric.mem_ball_self hr'⟩
      obtain ⟨w, ⟨hwball, hwF⟩, hwC⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty
        (Metric.ball s.val.val r' ∩ (closure F)ᶜ)
        (Metric.isOpen_ball.inter isClosed_closure.isOpen_compl) ⟨z, hzball, hzF⟩
      have hw0 : (⟨w, hwC⟩ : Bernstein) ≠ p₀ := fun hEq ↦ by
        have h1 : w = p₀.val := congrArg Subtype.val hEq
        rw [h1] at hwball
        have hlt : dist p₀ s.val < r' := hwball
        rw [dist_comm] at hlt
        have hmin1 : r' ≤ min (dist s.val p₀) (dist s.val p₁) / 2 := min_le_right _ _
        have hmin2 : min (dist s.val p₀) (dist s.val p₁) ≤ dist s.val p₀ := min_le_left _ _
        linarith
      have hw1 : (⟨w, hwC⟩ : Bernstein) ≠ p₁ := fun hEq ↦ by
        have h1 : w = p₁.val := congrArg Subtype.val hEq
        rw [h1] at hwball
        have hlt : dist p₁ s.val < r' := hwball
        rw [dist_comm] at hlt
        have hmin1 : r' ≤ min (dist s.val p₀) (dist s.val p₁) / 2 := min_le_right _ _
        have hmin2 : min (dist s.val p₀) (dist s.val p₁) ≤ dist s.val p₁ := min_le_right _ _
        linarith
      let sw : OpenB := ⟨⟨w, hwC⟩, hw0, hw1⟩
      have hsw_int : edgePt e sw ∈ interior (closure (M F)) :=
        hball (lt_of_lt_of_le (show dist sw s < r' from hwball) (min_le_left _ _))
      rcases hcl_sub (interior_subset hsw_int) with ⟨_, h⟩ | ⟨_, s', hs', hEq⟩
      · exact vertex_ne_edgePt _ _ _ h
      · have hswEq : s'.val.val = w :=
          (congrArg (fun x : OpenB ↦ x.val.val) (edgePt_eq_iff.mp hEq).2).symm
        exact hwF (hswEq ▸ hs')
  · intro q _
    cases q with
    | inl x => exact mem_sUnion.mpr ⟨range vertex, mem_insert _ _, ⟨x, rfl⟩⟩
    | inr es =>
      rcases es with ⟨e, s⟩
      obtain ⟨F, hFT, hsF⟩ := mem_sUnion.mp (hTcov (hsub_res s.val.property))
      exact mem_sUnion.mpr ⟨M F, mem_insert_of_mem _ ⟨F, hFT, rfl⟩, e, s, subset_closure hsF, rfl⟩

/-- For any nontrivial `X`, `CompleteBernsteinSpace X` is not sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace [Nontrivial X] :
    ¬SequentiallyDiscreteSpace (CompleteBernsteinSpace X) := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  let e : Edge X := ⟨(x, y), hxy⟩
  obtain ⟨s₀, _, _⟩ := exists_openB_pair
  let r₀ : ℝ := min (dist s₀.val p₀) (dist s₀.val p₁) / 2
  have hr₀ : 0 < r₀ := half_pos (lt_min (dist_pos.mpr s₀.property.1) (dist_pos.mpr s₀.property.2))
  have hpick (n : ℕ) : ∃ s : OpenB, s ≠ s₀ ∧ dist s s₀ < min r₀ (1 / ((n : ℝ) + 1)) := by
    let r : ℝ := min r₀ (1 / ((n : ℝ) + 1))
    have hr : 0 < r := lt_min hr₀ (by positivity)
    let O : Set (ℝ × ℝ) := Metric.ball s₀.val.val r \ {s₀.val.val}
    have hOo : IsOpen O := Metric.isOpen_ball.sdiff isClosed_singleton
    have hOne : O.Nonempty := ⟨(s₀.val.val.1 + r / 2, s₀.val.val.2), by
      rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
      simp only [add_sub_cancel_left, sub_self, abs_zero, abs_of_pos (half_pos hr)]
      exact max_lt (half_lt_self hr) hr,
      fun hEq ↦ by have := congrArg Prod.fst hEq; dsimp at this; linarith⟩
    obtain ⟨w, hwO, hwC⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty O hOo hOne
    have hw0 : (⟨w, hwC⟩ : Bernstein) ≠ p₀ := fun hEq ↦ by
      have h1 : w = p₀.val := congrArg Subtype.val hEq
      have hlt : dist p₀ s₀.val < r₀ :=
        (h1 ▸ hwO.1 : dist p₀.val s₀.val.val < r).trans_le (min_le_left _ _)
      rw [dist_comm] at hlt
      have hmin : min (dist s₀.val p₀) (dist s₀.val p₁) ≤ dist s₀.val p₀ := min_le_left _ _
      have hnn : 0 ≤ dist s₀.val p₀ := dist_nonneg
      dsimp [r₀] at hlt
      linarith
    have hw1 : (⟨w, hwC⟩ : Bernstein) ≠ p₁ := fun hEq ↦ by
      have h1 : w = p₁.val := congrArg Subtype.val hEq
      have hlt : dist p₁ s₀.val < r₀ :=
        (h1 ▸ hwO.1 : dist p₁.val s₀.val.val < r).trans_le (min_le_left _ _)
      rw [dist_comm] at hlt
      have hmin : min (dist s₀.val p₀) (dist s₀.val p₁) ≤ dist s₀.val p₁ := min_le_right _ _
      have hnn : 0 ≤ dist s₀.val p₁ := dist_nonneg
      dsimp [r₀] at hlt
      linarith
    exact ⟨⟨⟨w, hwC⟩, hw0, hw1⟩, fun hEq ↦ hwO.2 (congrArg (fun s : OpenB ↦ s.val.val) hEq), hwO.1⟩
  choose u hune hudist using hpick
  have hulim : Tendsto u atTop (𝓝 s₀) := by
    rw [Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
    refine ⟨N, fun n hn ↦ lt_trans ((hudist n).trans_le (min_le_right _ _)) ?_⟩
    have hposn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    rw [div_lt_iff₀ hposn]
    have h1' : 1 / ε < (n : ℝ) + 1 := by
      have : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
      linarith
    rw [div_lt_iff₀ hε] at h1'
    linarith
  have hlim := (isOpenEmbedding_edgePt e).continuous.continuousAt.tendsto.comp hulim
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto _ _ hlim).exists
  exact hune n (edgePt_injective e hn)

private theorem isOpen_compl_range_pts {X : Type*} [TopologicalSpace X] [T2Space X]
    {x₀ : X} {U₀ : Set X} (hU₀o : IsOpen U₀) (hx₀U₀ : x₀ ∈ U₀)
    {y : ℕ → X} (hyU : ∀ n, y n ∉ U₀) (hyne : ∀ n, x₀ ≠ y n) (hy_inj : Function.Injective y)
    (s : ℕ → OpenB) :
    IsOpen (range (fun n ↦ edgePt ⟨(x₀, y n), hyne n⟩ (s n)))ᶜ := by
  let pts (n : ℕ) : CompleteBernsteinSpace X := edgePt ⟨(x₀, y n), hyne n⟩ (s n)
  let G : Set (CompleteBernsteinSpace X) := (range pts)ᶜ
  refine ⟨?_, fun e ↦ ?_, fun x _ z hxz ↦ ?_, fun x _ ↦ ?_⟩
  · have : vertex ⁻¹' G = univ := by
      ext x; simp only [G, pts, mem_preimage, mem_compl_iff, mem_range, mem_univ, iff_true]
      rintro ⟨n, hn⟩; exact vertex_ne_edgePt _ _ _ hn.symm
    rw [this]; exact isOpen_univ
  · by_cases he : ∃ n : ℕ, e = ⟨(x₀, y n), hyne n⟩
    · obtain ⟨n, rfl⟩ := he
      have hEq : edgePt ⟨(x₀, y n), hyne n⟩ ⁻¹' G = {s n}ᶜ := by
        ext t
        simp only [G, pts, mem_preimage, mem_compl_iff, mem_range, mem_singleton_iff]
        constructor
        · intro h hst; exact h ⟨n, by rw [hst]⟩
        · rintro h ⟨m, hm⟩
          have heq := edgePt_eq_iff.mp hm
          have hmn : m = n := hy_inj (congrArg (fun e : Edge X ↦ e.val.2) heq.1)
          subst hmn
          exact h heq.2.symm
      rw [hEq]; exact isClosed_singleton.isOpen_compl
    · have hEq : edgePt e ⁻¹' G = univ := by
        ext t; simp only [G, pts, mem_preimage, mem_compl_iff, mem_range, mem_univ, iff_true]
        rintro ⟨n, hn⟩
        exact he ⟨n, (edgePt_eq_iff.mp hn).1.symm⟩
      rw [hEq]; exact isOpen_univ
  · constructor
    · by_cases hxz' : ∃ n : ℕ, x = x₀ ∧ z = y n
      · obtain ⟨n, rfl, rfl⟩ := hxz'
        refine ⟨dist (s n).val p₀, dist_pos.mpr (s n).property.1, fun t ht ⟨m, hm⟩ ↦ ?_⟩
        have heq := edgePt_eq_iff.mp hm
        have hmn : m = n := hy_inj (congrArg (fun e : Edge X ↦ e.val.2) heq.1)
        subst hmn
        exact ht.ne (congrArg (fun b : OpenB ↦ dist b.val p₀) heq.2).symm
      · refine ⟨1, one_pos, fun t _ ⟨m, hm⟩ ↦ ?_⟩
        have heq := (edgePt_eq_iff.mp hm).1
        exact hxz' ⟨m, (congrArg (fun e : Edge X ↦ e.val.1) heq).symm,
          (congrArg (fun e : Edge X ↦ e.val.2) heq).symm⟩
    · by_cases hxz' : ∃ n : ℕ, z = x₀ ∧ x = y n
      · obtain ⟨n, rfl, rfl⟩ := hxz'
        refine ⟨dist (s n).val p₁, dist_pos.mpr (s n).property.2, fun t ht ⟨m, hm⟩ ↦ ?_⟩
        have heq := edgePt_eq_iff.mp hm
        have hmn : m = n := hy_inj (congrArg (fun e : Edge X ↦ e.val.2) heq.1)
        subst hmn
        exact ht.ne (congrArg (fun b : OpenB ↦ dist b.val p₁) heq.2).symm
      · refine ⟨1, one_pos, fun t _ ⟨m, hm⟩ ↦ ?_⟩
        have heq := (edgePt_eq_iff.mp hm).1
        exact hxz' ⟨m, (congrArg (fun e : Edge X ↦ e.val.1) heq).symm,
          (congrArg (fun e : Edge X ↦ e.val.2) heq).symm⟩
  · by_cases hx0 : x = x₀
    · subst hx0
      refine ⟨U₀, hU₀o, hx₀U₀, fun _ _ ⟨_, h⟩ ↦ vertex_ne_edgePt _ _ _ h.symm,
        fun u _ v hv _ t ⟨m, hm⟩ ↦ ?_⟩
      have heq := (edgePt_eq_iff.mp hm).1
      have hv' : v = y m := (congrArg (fun e : Edge X ↦ e.val.2) heq).symm
      exact hyU m (hv' ▸ hv)
    · refine ⟨{x₀}ᶜ, isClosed_singleton.isOpen_compl, hx0,
        fun _ _ ⟨_, h⟩ ↦ vertex_ne_edgePt _ _ _ h.symm,
        fun u hu _ _ _ t ⟨m, hm⟩ ↦ ?_⟩
      have heq := (edgePt_eq_iff.mp hm).1
      exact hu (congrArg (fun e : Edge X ↦ e.val.1) heq).symm

private theorem exists_openB_near_p₀ (ε : ℝ) (hε : 0 < ε) :
    ∃ s : OpenB, dist s.val p₀ < ε := by
  let r : ℝ := min ε (d₀ / 2)
  have hr : 0 < r := lt_min hε (half_pos d₀_pos)
  let O : Set (ℝ × ℝ) := Metric.ball p₀.val r \ {p₀.val}
  have hOo : IsOpen O := Metric.isOpen_ball.sdiff isClosed_singleton
  have hOne : O.Nonempty := ⟨(p₀.val.1 + r / 2, p₀.val.2), by
    rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
    simp only [add_sub_cancel_left, sub_self, abs_zero, abs_of_pos (half_pos hr)]
    exact max_lt (half_lt_self hr) hr,
    fun hEq ↦ by have := congrArg Prod.fst hEq; dsimp at this; linarith⟩
  obtain ⟨w, hwO, hwC⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty O hOo hOne
  have hw0 : (⟨w, hwC⟩ : Bernstein) ≠ p₀ := fun hEq ↦ hwO.2 (congrArg Subtype.val hEq)
  have hw1 : (⟨w, hwC⟩ : Bernstein) ≠ p₁ := fun hEq ↦ by
    have hlt : dist p₁ p₀ < d₀ / 2 :=
      (hEq ▸ hwO.1 : dist p₁.val p₀.val < r).trans_le (min_le_right _ _)
    rw [dist_comm] at hlt
    exact (half_lt_self d₀_pos).not_gt hlt
  exact ⟨⟨⟨w, hwC⟩, hw0, hw1⟩,
    (hwO.1 : dist (⟨w, hwC⟩ : Bernstein) p₀ < r).trans_le (min_le_left _ _)⟩

/-- If `X` is infinite T₂, `CompleteBernsteinSpace X` is not locally relatively compact. -/
theorem not_locallyRelativelyCompactSpace_of_infinite [T2Space X] [Infinite X] :
    ¬LocallyRelativelyCompactSpace (CompleteBernsteinSpace X) := by
  classical
  intro h
  obtain ⟨x₀, U₀, hU₀o, hx₀U₀, hU₀inf⟩ : ∃ x₀ : X, ∃ U₀ : Set X,
      IsOpen U₀ ∧ x₀ ∈ U₀ ∧ U₀ᶜ.Infinite := by
    obtain ⟨a, b, hab⟩ := exists_pair_ne X
    obtain ⟨Ua, Ub, hUao, hUbo, haUa, hbUb, hdisj⟩ := t2_separation hab
    by_cases h1 : Uaᶜ.Infinite
    · exact ⟨a, Ua, hUao, haUa, h1⟩
    · refine ⟨b, Ub, hUbo, hbUb, ?_⟩
      intro h2
      have hcov : (univ : Set X) = Uaᶜ ∪ Ubᶜ := by
        ext z; simp only [mem_univ, mem_union, mem_compl_iff, true_iff]
        by_contra hnot; push Not at hnot
        exact Set.disjoint_left.mp hdisj hnot.1 hnot.2
      exact infinite_univ (hcov ▸ (not_infinite.mp h1).union h2)
  obtain ⟨W, hWo, hx₀W, hWcl⟩ := h.exists_isOpen_isCompact_closure (vertex x₀)
  have : Infinite (U₀ᶜ : Set X) := hU₀inf.to_subtype
  let emb := Infinite.natEmbedding (U₀ᶜ : Set X)
  let y (n : ℕ) : X := (emb n).val
  have hyU (n : ℕ) : y n ∉ U₀ := (emb n).property
  have hyne (n : ℕ) : x₀ ≠ y n := fun hEq ↦ hyU n (hEq ▸ hx₀U₀)
  have hy_inj : Function.Injective y := fun _ _ hEq ↦ emb.injective (Subtype.ext hEq)
  have hcol (n : ℕ) : ∃ ε : ℝ, 0 < ε ∧ ∀ s : OpenB, dist s.val p₀ < ε →
      edgePt ⟨(x₀, y n), hyne n⟩ s ∈ W := (hWo.2.2.1 x₀ hx₀W (y n) (hyne n)).1
  choose ε hεpos hεsub using hcol
  choose s hsdist using fun n ↦ exists_openB_near_p₀ (ε n) (hεpos n)
  let pts (n : ℕ) : CompleteBernsteinSpace X := edgePt ⟨(x₀, y n), hyne n⟩ (s n)
  have hpts_mem (n : ℕ) : pts n ∈ closure W := subset_closure (hεsub n (s n) (hsdist n))
  have hcl_pts : IsClosed (range pts) :=
    isOpen_compl_iff.mp (isOpen_compl_range_pts hU₀o hx₀U₀ hyU hyne hy_inj s)
  have hcomp_pts : IsCompact (range pts) := hWcl.of_isClosed_subset hcl_pts (by
    rintro _ ⟨n, rfl⟩; exact hpts_mem n)
  let U (n : ℕ) : Set (CompleteBernsteinSpace X) := range (edgePt ⟨(x₀, y n), hyne n⟩)
  have hUo (n : ℕ) : IsOpen (U n) := (isOpenEmbedding_edgePt _).isOpen_range
  have hcov : range pts ⊆ ⋃ n : ℕ, U n := by
    rintro _ ⟨n, rfl⟩; exact mem_iUnion.mpr ⟨n, s n, rfl⟩
  obtain ⟨F, hFcov⟩ := hcomp_pts.elim_finite_subcover U hUo hcov
  obtain ⟨m, hm⟩ : ∃ m : ℕ, m ∉ F := by
    by_contra hall; push Not at hall
    exact infinite_univ (F.finite_toSet.subset fun n _ ↦ hall n)
  obtain ⟨n, hnF, ⟨t, ht⟩⟩ := mem_iUnion₂.mp (hFcov ⟨m, rfl⟩)
  have hEq : n = m := hy_inj (congrArg (fun e : Edge X ↦ e.val.2) (edgePt_eq_iff.mp ht).1)
  exact hm (hEq ▸ hnF)

/-- If `X` is first countable, `CompleteBernsteinSpace X` is sequential. -/
theorem sequentialSpace_of_firstCountable [FirstCountableTopology X] :
    SequentialSpace (CompleteBernsteinSpace X) := by
  classical
  refine ⟨fun A hAseq ↦ ?_⟩
  rw [← isOpen_compl_iff]
  refine ⟨?_, fun e ↦ ?_, fun x hx y hxy ↦ ?_, fun x hx ↦ ?_⟩
  · rw [preimage_compl, isOpen_compl_iff]
    exact IsSeqClosed.isClosed fun u z hu hulim ↦
      hAseq hu (isClosedEmbedding_vertex.continuous.continuousAt.tendsto.comp hulim)
  · rw [preimage_compl, isOpen_compl_iff]
    exact IsSeqClosed.isClosed fun u z hu hulim ↦
      hAseq hu ((isOpenEmbedding_edgePt e).continuous.continuousAt.tendsto.comp hulim)
  · constructor
    · by_contra hnot
      push Not at hnot
      choose s hsdist hsA using fun n : ℕ ↦ hnot (1 / ((n : ℝ) + 1)) (by positivity)
      have hlim : Tendsto (fun n ↦ edgePt ⟨(x, y), hxy⟩ (s n)) atTop (𝓝 (vertex x)) := by
        rw [tendsto_nhds]
        intro W hWo hxW
        obtain ⟨ε, hεpos, hεsub⟩ := (hWo.2.2.1 x hxW y hxy).1
        obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
        refine eventually_atTop.mpr ⟨N, fun n hn ↦ hεsub (s n) ((hsdist n).trans ?_)⟩
        have hposn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        rw [div_lt_iff₀ hposn]
        have h1' : 1 / ε < (n : ℝ) + 1 := by
          have : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
          linarith
        rw [div_lt_iff₀ hεpos] at h1'
        linarith
      exact hx (hAseq (fun n ↦ not_not.mp (hsA n)) hlim)
    · by_contra hnot
      push Not at hnot
      choose s hsdist hsA using fun n : ℕ ↦ hnot (1 / ((n : ℝ) + 1)) (by positivity)
      have hlim : Tendsto (fun n ↦ edgePt ⟨(y, x), hxy.symm⟩ (s n)) atTop (𝓝 (vertex x)) := by
        rw [tendsto_nhds]
        intro W hWo hxW
        obtain ⟨ε, hεpos, hεsub⟩ := (hWo.2.2.1 x hxW y hxy).2
        obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
        refine eventually_atTop.mpr ⟨N, fun n hn ↦ hεsub (s n) ((hsdist n).trans ?_)⟩
        have hposn : (0 : ℝ) < (n : ℝ) + 1 := by positivity
        rw [div_lt_iff₀ hposn]
        have h1' : 1 / ε < (n : ℝ) + 1 := by
          have : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
          linarith
        rw [div_lt_iff₀ hεpos] at h1'
        linarith
      exact hx (hAseq (fun n ↦ not_not.mp (hsA n)) hlim)
  · have hv_open : IsOpen (vertex ⁻¹' Aᶜ) := by
      rw [preimage_compl, isOpen_compl_iff]
      exact IsSeqClosed.isClosed fun u z hu hulim ↦
        hAseq hu (isClosedEmbedding_vertex.continuous.continuousAt.tendsto.comp hulim)
    obtain ⟨B, hB⟩ := (𝓝 x).exists_antitone_basis
    by_contra hnot
    push Not at hnot
    have hex (n : ℕ) : ∃ u ∈ B n, ∃ v ∈ B n, ∃ (huv : u ≠ v) (s : OpenB),
        edgePt ⟨(u, v), huv⟩ s ∈ A := by
      obtain ⟨U, hUB, hUo, hxU⟩ := mem_nhds_iff.mp (hB.mem n)
      obtain ⟨u, hu, v, hv, huv, s, hsA⟩ :=
        hnot (U ∩ vertex ⁻¹' Aᶜ) (hUo.inter hv_open) ⟨hxU, hx⟩ inter_subset_right
      exact ⟨u, hUB hu.1, v, hUB hv.1, huv, s, not_not.mp hsA⟩
    choose u hu v hv huv s hsA using hex
    have hlim : Tendsto (fun n ↦ edgePt ⟨(u n, v n), huv n⟩ (s n)) atTop (𝓝 (vertex x)) := by
      rw [tendsto_nhds]
      intro W hWo hxW
      obtain ⟨U, hUo, hxU, _, hUedge⟩ := hWo.2.2.2 x hxW
      obtain ⟨N, _, hNU⟩ := hB.toHasBasis.mem_iff.mp (hUo.mem_nhds hxU)
      exact eventually_atTop.mpr ⟨N, fun n hn ↦ hUedge (u n) (hNU (hB.antitone hn (hu n)))
        (v n) (hNU (hB.antitone hn (hv n))) (huv n) (s n)⟩
    exact hx (hAseq hsA hlim)

/-- If `X` is T₂ and not discrete, `CompleteBernsteinSpace X` is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace_of_not_discrete [T2Space X] (hnd : ¬DiscreteTopology X) :
    ¬FrechetUrysohnSpace (CompleteBernsteinSpace X) := by
  classical
  intro hFU
  obtain ⟨x, hx⟩ : ∃ x : X, ¬IsOpen ({x} : Set X) := by
    by_contra hall; push Not at hall
    exact hnd (discreteTopology_iff_isOpen_singleton.mpr hall)
  obtain ⟨w₀, hw₀ne⟩ : ∃ w₀ : X, w₀ ≠ x := by
    by_contra hall; push Not at hall
    exact hx (by convert isOpen_univ; ext y; simp [hall y])
  let S : Set (CompleteBernsteinSpace X) :=
    {q | ∃ (z : X) (hzne : z ≠ w₀) (s : OpenB), z ≠ x ∧ q = edgePt ⟨(z, w₀), hzne⟩ s}
  have hxcl : vertex x ∈ closure S := by
    rw [mem_closure_iff]
    intro W hWo hxW
    obtain ⟨U, hUo, hxU, hUW, _⟩ := hWo.2.2.2 x hxW
    obtain ⟨z, hzU, hzx, hzw⟩ : ∃ z ∈ U, z ≠ x ∧ z ≠ w₀ := by
      by_contra hall; push Not at hall
      have hopen : IsOpen (U ∩ {w₀}ᶜ) := hUo.inter isClosed_singleton.isOpen_compl
      have hEq : U ∩ {w₀}ᶜ = {x} := by
        ext y; simp only [mem_inter_iff, mem_compl_iff, mem_singleton_iff]
        exact ⟨fun ⟨hyU, hyw⟩ ↦ by_contra fun hyx ↦ hyw (hall y hyU hyx),
          fun hEq ↦ hEq ▸ ⟨hxU, hw₀ne.symm⟩⟩
      exact hx (hEq ▸ hopen)
    obtain ⟨ε, hεpos, hεsub⟩ := (hWo.2.2.1 z (hUW hzU) w₀ hzw).1
    obtain ⟨s₀, hs₀dist⟩ := exists_openB_near_p₀ ε hεpos
    exact ⟨edgePt ⟨(z, w₀), hzw⟩ s₀, hεsub s₀ hs₀dist, z, hzw, s₀, hzx, rfl⟩
  obtain ⟨seq, hseqS, hseqlim⟩ := hFU.closure_subset_seqClosure S hxcl
  choose z hzw s hzx hseqEq using hseqS
  by_cases hrep : ∃ z₀ : X, {n : ℕ | z n = z₀}.Infinite
  · obtain ⟨z₀, hz₀inf⟩ := hrep
    obtain ⟨n₀, hn₀⟩ := hz₀inf.nonempty
    have hz₀ne : z₀ ≠ x := hn₀ ▸ hzx n₀
    obtain ⟨U, hUo, hxU, hz₀not, hw₀not⟩ : ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ z₀ ∉ U ∧ w₀ ∉ U :=
      ⟨{z₀}ᶜ ∩ {w₀}ᶜ, isClosed_singleton.isOpen_compl.inter isClosed_singleton.isOpen_compl,
        ⟨hz₀ne.symm, hw₀ne.symm⟩, fun h ↦ h.1 rfl, fun h ↦ h.2 rfl⟩
    let W : Set (CompleteBernsteinSpace X) :=
      vertex '' U ∪ {q | ∃ (e : Edge X) (t : OpenB), (e.val.1 ∈ U ∨ e.val.2 ∈ U) ∧ q = edgePt e t}
    have hWo : IsOpen W := by
      refine ⟨?_, fun e ↦ ?_, fun a ha b hab ↦ ?_, fun a ha ↦ ?_⟩
      · have hEq : vertex ⁻¹' W = U := by
          ext a; simp only [W, mem_preimage, mem_union, mem_image, mem_ofPred_eq]
          exact ⟨by rintro (⟨u, hu, hEq⟩ | ⟨_, _, _, hEq⟩); · exact vertex_injective hEq ▸ hu
                    · exact (vertex_ne_edgePt _ _ _ hEq).elim,
                 fun ha ↦ Or.inl ⟨a, ha, rfl⟩⟩
        rw [hEq]; exact hUo
      · by_cases he : e.val.1 ∈ U ∨ e.val.2 ∈ U
        · have : edgePt e ⁻¹' W = univ := eq_univ_of_forall fun t ↦ Or.inr ⟨e, t, he, rfl⟩
          rw [this]; exact isOpen_univ
        · have : edgePt e ⁻¹' W = ∅ := eq_empty_iff_forall_notMem.mpr fun t ht ↦ by
            rcases ht with ⟨_, _, hEq⟩ | ⟨e', t', he', hEq⟩
            · exact vertex_ne_edgePt _ _ _ hEq
            · exact he ((edgePt_eq_iff.mp hEq).1 ▸ he')
          rw [this]; exact isOpen_empty
      · have haU : a ∈ U := by
          rcases ha with ⟨u, hu, hEq⟩ | ⟨_, _, _, hEq⟩
          · exact vertex_injective hEq ▸ hu
          · exact (vertex_ne_edgePt _ _ _ hEq).elim
        exact ⟨⟨1, one_pos, fun t _ ↦ Or.inr ⟨_, t, Or.inl haU, rfl⟩⟩,
          ⟨1, one_pos, fun t _ ↦ Or.inr ⟨_, t, Or.inr haU, rfl⟩⟩⟩
      · have haU : a ∈ U := by
          rcases ha with ⟨u, hu, hEq⟩ | ⟨_, _, _, hEq⟩
          · exact vertex_injective hEq ▸ hu
          · exact (vertex_ne_edgePt _ _ _ hEq).elim
        exact ⟨U, hUo, haU, fun u hu ↦ Or.inl ⟨u, hu, rfl⟩,
          fun u hu _ _ huv t ↦ Or.inr ⟨⟨(u, _), huv⟩, t, Or.inl hu, rfl⟩⟩
    obtain ⟨N, hN⟩ := eventually_atTop.mp (hseqlim.eventually (hWo.mem_nhds (Or.inl ⟨x, hxU, rfl⟩)))
    obtain ⟨n, hnz, hnN⟩ := (hz₀inf.sdiff (finite_Iio N)).nonempty
    have hmem := hN n (not_lt.mp hnN)
    rw [hseqEq n] at hmem
    rcases hmem with ⟨_, _, hEq⟩ | ⟨e', t', he', hEq⟩
    · exact vertex_ne_edgePt _ _ _ hEq
    · have he1 : e'.val.1 = z n :=
        (congrArg (fun e : Edge X ↦ e.val.1) (edgePt_eq_iff.mp hEq).1).symm
      have he2 : e'.val.2 = w₀ :=
        (congrArg (fun e : Edge X ↦ e.val.2) (edgePt_eq_iff.mp hEq).1).symm
      rcases he' with h1 | h2
      · exact hz₀not (hnz ▸ he1 ▸ h1)
      · exact hw₀not (he2 ▸ h2)
  · push Not at hrep
    let U : Set X := {w₀}ᶜ
    have hUo : IsOpen U := isClosed_singleton.isOpen_compl
    have hxU : x ∈ U := hw₀ne.symm
    have hTfin (a : X) : {n : ℕ | z n = a}.Finite := hrep a
    have hmin (a : X) : ∃ δ : ℝ, 0 < δ ∧ ∀ n, z n = a → δ ≤ dist (s n).val p₀ := by
      let F : Finset ℕ := (hTfin a).toFinset
      by_cases hne : F.Nonempty
      · refine ⟨F.inf' hne fun n ↦ dist (s n).val p₀,
          (Finset.lt_inf'_iff hne).mpr fun n _ ↦ dist_pos.mpr (s n).property.1,
          fun n hn ↦ Finset.inf'_le (fun m ↦ dist (s m).val p₀) ((hTfin a).mem_toFinset.mpr hn)⟩
      · exact ⟨1, one_pos, fun n hn ↦ (hne ⟨n, (hTfin a).mem_toFinset.mpr hn⟩).elim⟩
    choose δ hδpos hδle using hmin
    let W : Set (CompleteBernsteinSpace X) :=
      vertex '' U ∪
      {q | ∃ (e : Edge X) (t : OpenB), e.val.1 ∈ U ∧ e.val.2 ∈ U ∧ q = edgePt e t} ∪
      {q | ∃ (a : X) (haw : a ≠ w₀) (t : OpenB),
        dist t.val p₀ < δ a ∧ q = edgePt ⟨(a, w₀), haw⟩ t} ∪
      {q | ∃ (a : X) (haw : a ≠ w₀) (t : OpenB), q = edgePt ⟨(w₀, a), haw.symm⟩ t}
    have hWo : IsOpen W := by
      refine ⟨?_, fun e ↦ ?_, fun a ha b hab ↦ ?_, fun a ha ↦ ?_⟩
      · have hEq : vertex ⁻¹' W = U := by
          ext a; simp only [W, mem_preimage, mem_union, mem_image, mem_ofPred_eq]
          constructor
          · rintro (((⟨u, hu, hEq⟩ | ⟨_, _, _, _, hEq⟩) | ⟨_, _, _, _, hEq⟩) | ⟨_, _, _, hEq⟩)
            · exact vertex_injective hEq ▸ hu
            · exact (vertex_ne_edgePt _ _ _ hEq).elim
            · exact (vertex_ne_edgePt _ _ _ hEq).elim
            · exact (vertex_ne_edgePt _ _ _ hEq).elim
          · intro ha; exact Or.inl (Or.inl (Or.inl ⟨a, ha, rfl⟩))
        rw [hEq]; exact hUo
      · by_cases h1 : e.val.1 = w₀
        · have : edgePt e ⁻¹' W = univ := eq_univ_of_forall fun t ↦ by
            have h2 : e.val.2 ≠ w₀ := fun h2 ↦ e.property (h1.trans h2.symm)
            refine Or.inr ⟨e.val.2, h2, t, ?_⟩
            congr 1; apply Subtype.ext; exact Prod.ext h1 rfl
          rw [this]; exact isOpen_univ
        · by_cases h2 : e.val.2 = w₀
          · have hEq : edgePt e ⁻¹' W = {t : OpenB | dist t.val p₀ < δ e.val.1} := by
              ext t
              simp only [W, mem_preimage, mem_union, mem_image, mem_ofPred_eq]
              constructor
              · rintro (((⟨_, _, hEq⟩ | ⟨e', _, _, he'2, hEq⟩) | ⟨a, haw, t', ht', hEq⟩) |
                    ⟨a, haw, t', hEq⟩)
                · exact (vertex_ne_edgePt _ _ _ hEq).elim
                · exact (he'2
                    ((congrArg (fun e : Edge X ↦ e.val.2) (edgePt_eq_iff.mp hEq).1).symm.trans
                      h2)).elim
                · have hEqe := edgePt_eq_iff.mp hEq
                  have ha : e.val.1 = a := congrArg (fun e : Edge X ↦ e.val.1) hEqe.1
                  rw [ha, hEqe.2]; exact ht'
                · exact (h1 (congrArg (fun e : Edge X ↦ e.val.1) (edgePt_eq_iff.mp hEq).1)).elim
              · intro ht
                refine Or.inl (Or.inr ⟨e.val.1, h1, t, ht, ?_⟩)
                congr 1; apply Subtype.ext; exact Prod.ext rfl h2
            rw [hEq]
            exact Metric.isOpen_ball.preimage continuous_subtypeVal
          · have : edgePt e ⁻¹' W = univ :=
              eq_univ_of_forall fun t ↦ Or.inl (Or.inl (Or.inr ⟨e, t, h1, h2, rfl⟩))
            rw [this]; exact isOpen_univ
      · have haU : a ∈ U := by
          rcases ha with ((⟨u, hu, hEq⟩ | ⟨_, _, _, _, hEq⟩) | ⟨_, _, _, _, hEq⟩) | ⟨_, _, _, hEq⟩
          · exact vertex_injective hEq ▸ hu
          · exact (vertex_ne_edgePt _ _ _ hEq).elim
          · exact (vertex_ne_edgePt _ _ _ hEq).elim
          · exact (vertex_ne_edgePt _ _ _ hEq).elim
        constructor
        · by_cases hb : b = w₀
          · subst hb
            exact ⟨δ a, hδpos a, fun t ht ↦ Or.inl (Or.inr ⟨a, hab, t, ht, rfl⟩)⟩
          · exact ⟨1, one_pos, fun t _ ↦ Or.inl (Or.inl (Or.inr ⟨⟨(a, b), hab⟩, t, haU, hb, rfl⟩))⟩
        · by_cases hb : b = w₀
          · subst hb
            exact ⟨1, one_pos, fun t _ ↦ Or.inr ⟨a, hab, t, rfl⟩⟩
          · exact ⟨1, one_pos, fun t _ ↦
              Or.inl (Or.inl (Or.inr ⟨⟨(b, a), hab.symm⟩, t, hb, haU, rfl⟩))⟩
      · have haU : a ∈ U := by
          rcases ha with ((⟨u, hu, hEq⟩ | ⟨_, _, _, _, hEq⟩) | ⟨_, _, _, _, hEq⟩) | ⟨_, _, _, hEq⟩
          · exact vertex_injective hEq ▸ hu
          · exact (vertex_ne_edgePt _ _ _ hEq).elim
          · exact (vertex_ne_edgePt _ _ _ hEq).elim
          · exact (vertex_ne_edgePt _ _ _ hEq).elim
        exact ⟨U, hUo, haU, fun u hu ↦ Or.inl (Or.inl (Or.inl ⟨u, hu, rfl⟩)),
          fun u hu v hv huv t ↦ Or.inl (Or.inl (Or.inr ⟨⟨(u, v), huv⟩, t, hu, hv, rfl⟩))⟩
    obtain ⟨n, hn⟩ :=
      (hseqlim.eventually (hWo.mem_nhds (Or.inl (Or.inl (Or.inl ⟨x, hxU, rfl⟩))))).exists
    rw [hseqEq n] at hn
    rcases hn with ((⟨_, _, hEq⟩ | ⟨e', _, _, he'2, hEq⟩) | ⟨a, haw, t', ht', hEq⟩) |
        ⟨a, haw, t', hEq⟩
    · exact vertex_ne_edgePt _ _ _ hEq
    · exact he'2 (congrArg (fun e : Edge X ↦ e.val.2) (edgePt_eq_iff.mp hEq).1).symm
    · have hEqe := edgePt_eq_iff.mp hEq
      have ha : z n = a := congrArg (fun e : Edge X ↦ e.val.1) hEqe.1
      have ht : s n = t' := hEqe.2
      exact (hδle a n ha).not_gt (ht ▸ ht')
    · exact hzw n (congrArg (fun e : Edge X ↦ e.val.1) (edgePt_eq_iff.mp hEq).1)

end CompleteBernsteinSpace

/-! ### Cardinality of `CompleteArcSpace` and `CompleteBernsteinSpace` -/

private theorem cardinal_completeArcSpace_eq {X : Type} (hc : 𝔠 ≤ #X) :
    #(CompleteArcSpace X) = #X := by
  have hinf : ℵ₀ ≤ #X := Cardinal.aleph0_le_continuum.trans hc
  have hI : #CompleteArcSpace.OpenI = 𝔠 := Cardinal.mk_Ioo_real (a := (0 : ℝ)) (b := 1) zero_lt_one
  apply le_antisymm
  · calc #(CompleteArcSpace X) = #X + #(CompleteArcSpace.Edge X) * #CompleteArcSpace.OpenI := by
          rw [CompleteArcSpace, Cardinal.mk_sum, Cardinal.mk_prod]
          simp only [Cardinal.lift_uzero]
      _ ≤ #X + #(X × X) * 𝔠 := by
          gcongr
          · exact Cardinal.mk_subtype_le _
          · exact hI.le
      _ = #X + (#X * #X) * 𝔠 := by rw [Cardinal.mk_prod, Cardinal.lift_uzero]
      _ = #X := by
          rw [Cardinal.mul_eq_self hinf,
            Cardinal.mul_eq_left hinf hc Cardinal.continuum_ne_zero,
            Cardinal.add_eq_self hinf]
  · exact Cardinal.mk_le_of_injective CompleteArcSpace.vertex_injective

private theorem cardinal_completeBernsteinSpace_eq {X : Type} (hc : 𝔠 ≤ #X) :
    #(CompleteBernsteinSpace X) = #X := by
  have hinf : ℵ₀ ≤ #X := Cardinal.aleph0_le_continuum.trans hc
  have hB : #CompleteBernsteinSpace.OpenB ≤ 𝔠 :=
    (Cardinal.mk_subtype_le _).trans BernsteinPlane.cardinal_carrier.le
  apply le_antisymm
  · calc #(CompleteBernsteinSpace X) =
            #X + #(CompleteBernsteinSpace.Edge X) * #CompleteBernsteinSpace.OpenB := by
          rw [CompleteBernsteinSpace, Cardinal.mk_sum, Cardinal.mk_prod]
          simp only [Cardinal.lift_uzero]
      _ ≤ #X + #(X × X) * 𝔠 := by
          gcongr
          · exact Cardinal.mk_subtype_le _
      _ = #X + (#X * #X) * 𝔠 := by rw [Cardinal.mk_prod, Cardinal.lift_uzero]
      _ = #X := by
          rw [Cardinal.mul_eq_self hinf,
            Cardinal.mul_eq_left hinf hc Cardinal.continuum_ne_zero,
            Cardinal.add_eq_self hinf]
  · exact Cardinal.mk_le_of_injective CompleteBernsteinSpace.vertex_injective

/-! ### Concrete closures for Rudin and Nyikos arc & Bernstein spaces -/

namespace RudinArcSpace

private theorem uncountable_rudin : Uncountable RudinDowker.Space := by
  rw [← Cardinal.aleph0_lt_mk_iff]
  exact Cardinal.aleph0_lt_continuum.trans_le RudinDowker.continuum_le_cardinal

/-- `RudinArcSpace` has the same cardinality as `RudinDowker.Space`. -/
theorem cardinality_eq : #RudinArcSpace = #RudinDowker.Space :=
  cardinal_completeArcSpace_eq RudinDowker.continuum_le_cardinal

theorem cardinalityContinuum_of_alephOmega_le (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ 𝔠) :
    #RudinArcSpace = 𝔠 :=
  cardinality_eq.trans (RudinDowker.cardinalityContinuum_of_alephOmega_le h)

theorem not_cardinalityContinuum_of_not_alephOmega_le (h : ¬Cardinal.aleph.{0} Ordinal.omega0 ≤ 𝔠) :
    ¬(#RudinArcSpace = 𝔠) := by
  rw [cardinality_eq]; exact RudinDowker.not_cardinalityContinuum_of_not_alephOmega_le h

theorem cardinalityAtMostPowerContinuum_of_alephOmega_le
    (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ 𝔠) : #RudinArcSpace ≤ 2 ^ 𝔠 :=
  cardinality_eq.le.trans (RudinDowker.cardinalityAtMostPowerContinuum_of_alephOmega_le h)

theorem not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
    (h : ¬Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ 𝔠) : ¬(#RudinArcSpace ≤ 2 ^ 𝔠) := by
  rw [cardinality_eq]; exact RudinDowker.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le h

theorem not_ccc :
    ¬∀ S : Set (Set RudinArcSpace),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := uncountable_rudin; CompleteArcSpace.not_ccc_of_uncountable

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet RudinArcSpace :=
  have := uncountable_rudin; CompleteArcSpace.not_hasCountableDispersionSet_of_uncountable

theorem not_isMeagre_univ : ¬IsMeagre (univ : Set RudinArcSpace) :=
  CompleteArcSpace.not_isMeagre_univ

theorem not_locallyRelativelyCompactSpace : ¬LocallyRelativelyCompactSpace RudinArcSpace :=
  have := uncountable_rudin; CompleteArcSpace.not_locallyRelativelyCompactSpace_of_infinite

theorem not_countablyTightSpace : ¬CountablyTightSpace RudinArcSpace := by
  intro h
  apply RudinDowker.not_countablyTightSpace
  refine ⟨fun A x hx ↦ ?_⟩
  have hcl : CompleteArcSpace.vertex x ∈ closure (CompleteArcSpace.vertex '' A) := by
    rw [mem_closure_iff] at hx ⊢
    intro W hWo hxW
    obtain ⟨y, hyW, hyA⟩ := hx (CompleteArcSpace.vertex ⁻¹' W)
      (hWo.preimage CompleteArcSpace.isClosedEmbedding_vertex.continuous) hxW
    exact ⟨CompleteArcSpace.vertex y, hyW, y, hyA, rfl⟩
  obtain ⟨C, hCsub, hCc, hxC⟩ := h.out (CompleteArcSpace.vertex '' A) _ hcl
  refine ⟨CompleteArcSpace.vertex ⁻¹' C, fun y hy ↦ ?_,
    hCc.preimage CompleteArcSpace.vertex_injective, ?_⟩
  · obtain ⟨a, haA, haEq⟩ := hCsub hy
    exact CompleteArcSpace.vertex_injective haEq ▸ haA
  · rw [mem_closure_iff]
    intro U hUo hxU
    obtain ⟨W, hWo, hWU⟩ := CompleteArcSpace.isClosedEmbedding_vertex.isInducing.isOpen_iff.mp hUo
    have hxW : CompleteArcSpace.vertex x ∈ W := by rwa [← hWU] at hxU
    obtain ⟨q, hqW, hqC⟩ := mem_closure_iff.mp hxC W hWo hxW
    obtain ⟨a, _, rfl⟩ := hCsub hqC
    exact ⟨a, by rwa [← hWU], hqC⟩

end RudinArcSpace

namespace RudinBernsteinSpace

private theorem uncountable_rudin : Uncountable RudinDowker.Space := by
  rw [← Cardinal.aleph0_lt_mk_iff]
  exact Cardinal.aleph0_lt_continuum.trans_le RudinDowker.continuum_le_cardinal

theorem cardinality_eq : #RudinBernsteinSpace = #RudinDowker.Space :=
  cardinal_completeBernsteinSpace_eq RudinDowker.continuum_le_cardinal

theorem cardinalityContinuum_of_alephOmega_le (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ 𝔠) :
    #RudinBernsteinSpace = 𝔠 :=
  cardinality_eq.trans (RudinDowker.cardinalityContinuum_of_alephOmega_le h)

theorem not_cardinalityContinuum_of_not_alephOmega_le (h : ¬Cardinal.aleph.{0} Ordinal.omega0 ≤ 𝔠) :
    ¬(#RudinBernsteinSpace = 𝔠) := by
  rw [cardinality_eq]; exact RudinDowker.not_cardinalityContinuum_of_not_alephOmega_le h

theorem cardinalityAtMostPowerContinuum_of_alephOmega_le
    (h : Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ 𝔠) : #RudinBernsteinSpace ≤ 2 ^ 𝔠 :=
  cardinality_eq.le.trans (RudinDowker.cardinalityAtMostPowerContinuum_of_alephOmega_le h)

theorem not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le
    (h : ¬Cardinal.aleph.{0} Ordinal.omega0 ≤ 2 ^ 𝔠) : ¬(#RudinBernsteinSpace ≤ 2 ^ 𝔠) := by
  rw [cardinality_eq]; exact RudinDowker.not_cardinalityAtMostPowerContinuum_of_not_alephOmega_le h

theorem not_ccc :
    ¬∀ S : Set (Set RudinBernsteinSpace),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := uncountable_rudin; CompleteBernsteinSpace.not_ccc_of_uncountable

theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet RudinBernsteinSpace :=
  have := uncountable_rudin; CompleteBernsteinSpace.not_hasCountableDispersionSet_of_uncountable

theorem isMeagre_univ : IsMeagre (univ : Set RudinBernsteinSpace) :=
  CompleteBernsteinSpace.isMeagre_univ

theorem not_locallyRelativelyCompactSpace : ¬LocallyRelativelyCompactSpace RudinBernsteinSpace :=
  have := uncountable_rudin; CompleteBernsteinSpace.not_locallyRelativelyCompactSpace_of_infinite

theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace RudinBernsteinSpace :=
  CompleteBernsteinSpace.not_sequentiallyDiscreteSpace

theorem not_countablyTightSpace : ¬CountablyTightSpace RudinBernsteinSpace := by
  intro h
  apply RudinDowker.not_countablyTightSpace
  refine ⟨fun A x hx ↦ ?_⟩
  have hcl : CompleteBernsteinSpace.vertex x ∈ closure (CompleteBernsteinSpace.vertex '' A) := by
    rw [mem_closure_iff] at hx ⊢
    intro W hWo hxW
    obtain ⟨y, hyW, hyA⟩ := hx (CompleteBernsteinSpace.vertex ⁻¹' W)
      (hWo.preimage CompleteBernsteinSpace.isClosedEmbedding_vertex.continuous) hxW
    exact ⟨CompleteBernsteinSpace.vertex y, hyW, y, hyA, rfl⟩
  obtain ⟨C, hCsub, hCc, hxC⟩ := h.out (CompleteBernsteinSpace.vertex '' A) _ hcl
  refine ⟨CompleteBernsteinSpace.vertex ⁻¹' C, fun y hy ↦ ?_,
    hCc.preimage CompleteBernsteinSpace.vertex_injective, ?_⟩
  · obtain ⟨a, haA, haEq⟩ := hCsub hy
    exact CompleteBernsteinSpace.vertex_injective haEq ▸ haA
  · rw [mem_closure_iff]
    intro U hUo hxU
    obtain ⟨W, hWo, hWU⟩ :=
      CompleteBernsteinSpace.isClosedEmbedding_vertex.isInducing.isOpen_iff.mp hUo
    have hxW : CompleteBernsteinSpace.vertex x ∈ W := by rwa [← hWU] at hxU
    obtain ⟨q, hqW, hqC⟩ := mem_closure_iff.mp hxC W hWo hxW
    obtain ⟨a, _, rfl⟩ := hCsub hqC
    exact ⟨a, by rwa [← hWU], hqC⟩

end RudinBernsteinSpace

namespace NyikosArcSpace

open OrdinalCombinatorics

private theorem uncountable_nyikos (d : Diamond) : Uncountable (NyikosDowker.Space d) := by
  rw [← Cardinal.aleph0_lt_mk_iff, NyikosDowker.cardinal_space_continuum d]
  exact Cardinal.aleph0_lt_continuum

theorem cardinality_continuum (d : Diamond) : #(NyikosArcSpace d) = 𝔠 :=
  (cardinal_completeArcSpace_eq (NyikosDowker.cardinal_space_continuum d).ge).trans
    (NyikosDowker.cardinal_space_continuum d)

theorem not_ccc (d : Diamond) :
    ¬∀ S : Set (Set (NyikosArcSpace d)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := uncountable_nyikos d; CompleteArcSpace.not_ccc_of_uncountable

theorem not_hasCountableDispersionSet (d : Diamond) :
    ¬HasCountableDispersionSet (NyikosArcSpace d) :=
  have := uncountable_nyikos d; CompleteArcSpace.not_hasCountableDispersionSet_of_uncountable

theorem not_isMeagre_univ (d : Diamond) : ¬IsMeagre (univ : Set (NyikosArcSpace d)) :=
  CompleteArcSpace.not_isMeagre_univ

theorem not_locallyRelativelyCompactSpace (d : Diamond) :
    ¬LocallyRelativelyCompactSpace (NyikosArcSpace d) :=
  have := uncountable_nyikos d; CompleteArcSpace.not_locallyRelativelyCompactSpace_of_infinite

theorem sequentialSpace (d : Diamond) : SequentialSpace (NyikosArcSpace d) :=
  CompleteArcSpace.sequentialSpace_of_firstCountable

theorem not_frechetUrysohnSpace (d : Diamond) : ¬FrechetUrysohnSpace (NyikosArcSpace d) :=
  CompleteArcSpace.not_frechetUrysohnSpace_of_not_discrete fun hdisc ↦ by
    have : SeparableSpace (NyikosDowker.Space d) := inferInstance
    obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense (NyikosDowker.Space d)
    have hEq : D = univ := eq_univ_of_forall fun x ↦ by
      obtain ⟨y, hy, hyD⟩ := hDd.inter_open_nonempty {x} (isOpen_discrete _) (singleton_nonempty x)
      exact (mem_singleton_iff.mp hy) ▸ hyD
    have : Countable (NyikosDowker.Space d) := countable_univ_iff.mp (hEq ▸ hDc)
    exact (uncountable_nyikos d).not_countable this

end NyikosArcSpace

namespace NyikosBernsteinSpace

open OrdinalCombinatorics

private theorem uncountable_nyikos (d : Diamond) : Uncountable (NyikosDowker.Space d) := by
  rw [← Cardinal.aleph0_lt_mk_iff, NyikosDowker.cardinal_space_continuum d]
  exact Cardinal.aleph0_lt_continuum

theorem cardinality_continuum (d : Diamond) : #(NyikosBernsteinSpace d) = 𝔠 :=
  (cardinal_completeBernsteinSpace_eq (NyikosDowker.cardinal_space_continuum d).ge).trans
    (NyikosDowker.cardinal_space_continuum d)

theorem not_ccc (d : Diamond) :
    ¬∀ S : Set (Set (NyikosBernsteinSpace d)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := uncountable_nyikos d; CompleteBernsteinSpace.not_ccc_of_uncountable

theorem not_hasCountableDispersionSet (d : Diamond) :
    ¬HasCountableDispersionSet (NyikosBernsteinSpace d) :=
  have := uncountable_nyikos d; CompleteBernsteinSpace.not_hasCountableDispersionSet_of_uncountable

theorem isMeagre_univ (d : Diamond) : IsMeagre (univ : Set (NyikosBernsteinSpace d)) :=
  CompleteBernsteinSpace.isMeagre_univ

theorem not_locallyRelativelyCompactSpace (d : Diamond) :
    ¬LocallyRelativelyCompactSpace (NyikosBernsteinSpace d) :=
  have := uncountable_nyikos d; CompleteBernsteinSpace.not_locallyRelativelyCompactSpace_of_infinite

theorem sequentialSpace (d : Diamond) : SequentialSpace (NyikosBernsteinSpace d) :=
  CompleteBernsteinSpace.sequentialSpace_of_firstCountable

theorem not_frechetUrysohnSpace (d : Diamond) : ¬FrechetUrysohnSpace (NyikosBernsteinSpace d) :=
  CompleteBernsteinSpace.not_frechetUrysohnSpace_of_not_discrete fun hdisc ↦ by
    have : SeparableSpace (NyikosDowker.Space d) := inferInstance
    obtain ⟨D, hDc, hDd⟩ := TopologicalSpace.exists_countable_dense (NyikosDowker.Space d)
    have hEq : D = univ := eq_univ_of_forall fun x ↦ by
      obtain ⟨y, hy, hyD⟩ := hDd.inter_open_nonempty {x} (isOpen_discrete _) (singleton_nonempty x)
      exact (mem_singleton_iff.mp hy) ▸ hyD
    have : Countable (NyikosDowker.Space d) := countable_univ_iff.mp (hEq ▸ hDc)
    exact (uncountable_nyikos d).not_countable this

end NyikosBernsteinSpace

/-! ## 11. `HewittBaseCondensation` generic closures, `HewittStarDoubledCircle`, `HewittTelophase`
-/

namespace HewittBaseCondensation

open DoubleJones
open BernsteinNiemytzkiCorkscrew (gluing)

/-- If `#B ≤ 𝔠`, then `Condensed B attach` has cardinality `𝔠`. -/
theorem condensed_cardinality_continuum {B : Type}
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} (hB : #B ≤ 𝔠) :
    #(Condensed B attach) = 𝔠 := by
  let e : Condensed B attach ≃ RawPoint B :=
    { toFun := Condensed.toRaw
      invFun := Condensed.mk
      left_inv := fun ⟨_⟩ ↦ rfl
      right_inv := fun _ ↦ rfl }
  rw [Cardinal.mk_congr e, cardinal_rawPoint B, Cardinal.mk_sum, Cardinal.mk_real,
    Cardinal.lift_uzero, Cardinal.lift_uzero,
    Cardinal.add_eq_right Cardinal.aleph0_le_continuum hB]

private theorem copy_chart_toRaw {B : Type} {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B}
    (i : B ⊕ ℝ) (n : ℤ) (y : Niemytzki) :
    (copy attach i (gluing.chart n y)).toRaw = .cork i (gluing.slot n y) y := rfl

/-- Level `0` of any corkscrew embeds `Niemytzki` as a closed subspace of `Condensed B attach`. -/
theorem isClosedEmbedding_niemytzki {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} (i : B ⊕ ℝ) :
    IsClosedEmbedding (fun y : Niemytzki ↦ copy attach i (gluing.chart 0 y)) := by
  have hcont : Continuous (fun y : Niemytzki ↦ copy attach i (gluing.chart 0 y)) :=
    (continuous_copy i).comp (gluing.closedEmbedding_chart 0).continuous
  have hinj : Function.Injective (fun y : Niemytzki ↦ copy attach i (gluing.chart 0 y)) := by
    intro y₁ y₂ h
    have hraw := congrArg Condensed.toRaw h
    simp only [copy_chart_toRaw] at hraw
    exact (RawPoint.cork.inj hraw).2.2
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap hcont hinj fun C hC ↦ ?_
  refine isClosed_iff.mpr ⟨?_, fun j ↦ ?_⟩
  · have hpre : base attach ⁻¹' ((fun y ↦ copy attach i (gluing.chart 0 y)) '' C) = ∅ := by
      ext b
      simp only [mem_preimage, mem_image, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro y _ hEq
      have hraw := congrArg Condensed.toRaw hEq
      simp only [copy_chart_toRaw] at hraw
      cases hraw
    rw [hpre]; exact isClosed_empty
  · by_cases hji : j = i
    · subst hji
      have hEq : copy attach j ⁻¹' ((fun y ↦ copy attach j (gluing.chart 0 y)) '' C) =
          (gluing.chart 0 '' C) ∪
          (copy attach j ⁻¹' ((fun y ↦ copy attach j (gluing.chart 0 y)) '' C) ∩
            ({Space.neg, Space.pos} : Set BernsteinNiemytzkiCorkscrew.Space)) := by
        ext p
        simp only [mem_preimage, mem_union, mem_inter_iff, mem_insert_iff, mem_singleton_iff]
        constructor
        · intro hp
          cases p with
          | neg => exact Or.inr ⟨hp, Or.inl rfl⟩
          | pos => exact Or.inr ⟨hp, Or.inr rfl⟩
          | point k z =>
            obtain ⟨y, hyC, hEq⟩ := hp
            have hraw := congrArg Condensed.toRaw hEq
            simp only [copy_chart_toRaw] at hraw
            rcases RawPoint.cork.inj hraw with ⟨_, hk, hz⟩
            exact Or.inl ⟨y, hyC, by change Space.point _ _ = Space.point k z; rw [hk, hz]⟩
        · rintro (⟨y, hyC, rfl⟩ | ⟨hp, _⟩)
          · exact ⟨y, hyC, rfl⟩
          · exact hp
      rw [hEq]
      refine ((gluing.closedEmbedding_chart 0).isClosedMap C hC).union ?_
      exact ((finite_singleton Space.neg).insert Space.pos |>.subset
        (by intro p hp; exact hp.2.symm)).isClosed
    · refine ((finite_singleton Space.neg).insert Space.pos |>.subset ?_).isClosed
      intro p hp
      cases p with
      | neg => exact Or.inr rfl
      | pos => exact Or.inl rfl
      | point k z =>
        obtain ⟨y, _, hEq⟩ := hp
        have hraw := congrArg Condensed.toRaw hEq
        simp only [copy_chart_toRaw] at hraw
        exact (hji (RawPoint.cork.inj hraw).1.symm).elim

/-- `Condensed B attach` is not metacompact. -/
theorem condensed_not_metacompactSpace {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} :
    ¬MetacompactSpace (Condensed B attach) := by
  intro h
  have : MetacompactSpace Niemytzki :=
    (isClosedEmbedding_niemytzki (B := B) (attach := attach) (.inr 0)).metacompactSpace
  have : LindelofSpace Niemytzki := lindelofSpace_of_separableSpace_of_metacompactSpace
  have : ParacompactSpace Niemytzki := inferInstance
  exact Niemytzki.not_countablyParacompactSpace inferInstance

/-- `Condensed B attach` is not countably paracompact. -/
theorem condensed_not_countablyParacompactSpace {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} :
    ¬CountablyParacompactSpace (Condensed B attach) := by
  intro hcp
  apply Niemytzki.not_countablyParacompactSpace
  have hc := isClosedEmbedding_niemytzki (B := B) (attach := attach) (.inr 0)
  let f := fun y : Niemytzki ↦ copy attach (.inr 0) (gluing.chart 0 y)
  refine ⟨fun U hUc hUo hUcov ↦ ?_⟩
  let extU (u : Set Niemytzki) : Set (Condensed B attach) := (f '' uᶜ)ᶜ
  have hextUo : ∀ u ∈ U, IsOpen (extU u) := fun u hu ↦
    (hc.isClosedMap _ (hUo u hu).isClosed_compl).isOpen_compl
  have hpre : ∀ u : Set Niemytzki, f ⁻¹' extU u = u := fun u ↦ by
    ext y; simp only [mem_preimage, extU, mem_compl_iff, mem_image]
    constructor
    · intro hnot; by_contra hy; exact hnot ⟨y, hy, rfl⟩
    · rintro hy ⟨z, hz, hzy⟩; exact hz (hc.injective hzy ▸ hy)
  let U' : Set (Set (Condensed B attach)) := insert (range f)ᶜ (extU '' U)
  have hU'c : U'.Countable := (hUc.image _).insert _
  have hU'o : ∀ v ∈ U', IsOpen v := by
    rintro v (rfl | ⟨u, hu, rfl⟩)
    · exact hc.isClosed_range.isOpen_compl
    · exact hextUo u hu
  have hU'cov : ⋃₀ U' = univ := eq_univ_of_forall fun p ↦ by
    by_cases hp : p ∈ range f
    · obtain ⟨y, rfl⟩ := hp
      obtain ⟨u, huU, hyu⟩ := mem_sUnion.mp (hUcov.symm ▸ mem_univ y)
      exact mem_sUnion.mpr ⟨extU u, mem_insert_of_mem _ ⟨u, huU, rfl⟩,
        by rwa [← mem_preimage, hpre]⟩
    · exact mem_sUnion.mpr ⟨(range f)ᶜ, mem_insert _ _, hp⟩
  obtain ⟨V', hV'o, hV'cov, hV'lf, hV'ref⟩ :=
    hcp.locallyFinite_refinement U' hU'c hU'o hU'cov
  refine ⟨(fun v ↦ f ⁻¹' v) '' V', ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩; exact (hV'o v hv).preimage hc.continuous
  · rw [sUnion_image]; ext y
    simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
    obtain ⟨v, hv, hfv⟩ := mem_sUnion.mp (hV'cov.symm ▸ mem_univ (f y))
    exact ⟨v, hv, hfv⟩
  · intro y
    obtain ⟨W, hWnhds, hWfin⟩ := hV'lf (f y)
    refine ⟨f ⁻¹' W, hc.continuous.continuousAt.preimage_mem_nhds hWnhds, ?_⟩
    have hfin : (Subtype.val ''
        {i : ((fun v ↦ f ⁻¹' v) '' V' : Set (Set Niemytzki)) |
          (i.val ∩ f ⁻¹' W).Nonempty}).Finite := by
      refine (hWfin.image (fun v : V' ↦ f ⁻¹' v.val)).subset ?_
      rintro _ ⟨⟨_, ⟨v, hv, rfl⟩⟩, ⟨z, hzv, hzW⟩, rfl⟩
      exact ⟨⟨v, hv⟩, ⟨f z, hzv, hzW⟩, rfl⟩
    exact hfin.of_finite_image Subtype.val_injective.injOn
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨w, hwU', hvw⟩ := hV'ref v hv
    rcases hwU' with rfl | ⟨u, huU, rfl⟩
    · by_cases hne : (f ⁻¹' v).Nonempty
      · obtain ⟨y, hy⟩ := hne
        exact ((hvw hy) ⟨y, rfl⟩).elim
      · obtain ⟨u₀, hu₀⟩ : U.Nonempty := by
          obtain ⟨u₀, hu₀, _⟩ := mem_sUnion.mp (hUcov.symm ▸ mem_univ (Niemytzki.axisPt 0))
          exact ⟨u₀, hu₀⟩
        exact ⟨u₀, hu₀, fun y hy ↦ (hne ⟨y, hy⟩).elim⟩
    · exact ⟨u, huU, fun y hy ↦ by rw [← hpre u]; exact hvw hy⟩

/-- `Condensed B attach` is not weakly locally compact. -/
theorem condensed_not_weaklyLocallyCompactSpace {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} :
    ¬WeaklyLocallyCompactSpace (Condensed B attach) := by
  intro h
  have : WeaklyLocallyCompactSpace Niemytzki :=
    (isClosedEmbedding_niemytzki (B := B) (attach := attach) (.inr 0)).weaklyLocallyCompactSpace
  exact Niemytzki.not_weaklyLocallyCompactSpace this

/-- `Condensed B attach` has no countable dispersion set. -/
theorem condensed_not_hasCountableDispersionSet {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} :
    ¬HasCountableDispersionSet (Condensed B attach) := by
  rintro ⟨D, hDc, hDtd⟩
  let proj : Condensed B attach → B ⊕ ℝ
    | ⟨.base _⟩ => .inr 0
    | ⟨.cork i _ _⟩ => i
  have hbad : (proj '' D).Countable := hDc.image proj
  obtain ⟨r, hr⟩ : ∃ r : ℝ, (Sum.inr r : B ⊕ ℝ) ∉ proj '' D := by
    by_contra hall; push Not at hall
    have : (univ : Set ℝ).Countable := by
      have hpre := hbad.preimage Sum.inr_injective
      exact hpre.mono fun r _ ↦ hall r
    exact not_countable_univ (α := ℝ) this
  let f : Niemytzki → Condensed B attach :=
    fun y ↦ copy attach (.inr r) (gluing.chart 0 y)
  have hf_cont : Continuous f :=
    (continuous_copy (.inr r)).comp (gluing.closedEmbedding_chart 0).continuous
  have hsub : range f ⊆ Dᶜ := by
    rintro _ ⟨y, rfl⟩ hD
    exact hr ⟨f y, hD, by
      change (match (copy attach (.inr r) (gluing.chart 0 y)).toRaw with
        | .base _ => (Sum.inr 0 : B ⊕ ℝ) | .cork i _ _ => i) = .inr r
      rw [copy_chart_toRaw]⟩
  have hpc : IsPreconnected (range f) := by
    rw [← image_univ]
    exact isPreconnected_univ.image f hf_cont.continuousOn
  have hEq := hDtd _ hsub hpc ⟨Niemytzki.axisPt 0, rfl⟩ ⟨Niemytzki.axisPt 1, rfl⟩
  have hraw := congrArg Condensed.toRaw hEq
  dsimp only [f] at hraw
  simp only [copy_chart_toRaw] at hraw
  have h0 : Niemytzki.axisPt 0 = Niemytzki.axisPt 1 := (RawPoint.cork.inj hraw).2.2
  have hpt := congrArg (fun p : Niemytzki ↦ (Niemytzki.toPlane p).1) h0
  simp only [Niemytzki.toPlane_axisPt] at hpt
  norm_num at hpt

/-- If `B` is sequential, then `Condensed B attach` is sequential. -/
theorem condensed_sequentialSpace {B : Type} [TopologicalSpace B] [SequentialSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} :
    SequentialSpace (Condensed B attach) := by
  have : FirstCountableTopology BernsteinNiemytzkiCorkscrew.Space :=
    MediumCluster1MainClosures.BernsteinNiemytzkiCorkscrew.firstCountableTopology
  refine ⟨fun A hA ↦ isClosed_iff.mpr ⟨?_, fun i ↦ ?_⟩⟩
  · exact IsSeqClosed.isClosed fun u x hu hlim ↦
      hA hu ((continuous_base.tendsto x).comp hlim)
  · exact IsSeqClosed.isClosed fun u x hu hlim ↦
      hA hu (((continuous_copy i).tendsto x).comp hlim)

/-- If `B` is T₁ and has two compact subsets whose intersection is not compact, then
`Condensed B attach` is not coherent. -/
theorem condensed_not_coherentSpace {B : Type} [TopologicalSpace B] [T1Space B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B}
    {K₁ K₂ : Set B} (hK₁ : IsCompact K₁) (hK₂ : IsCompact K₂) (hnot : ¬IsCompact (K₁ ∩ K₂)) :
    ¬CoherentSpace (Condensed B attach) := by
  intro hcoh
  have h1 : IsCompact (base attach '' K₁) := hK₁.image continuous_base
  have h2 : IsCompact (base attach '' K₂) := hK₂.image continuous_base
  have hsat : ∀ K : Set (Condensed B attach), IsSaturated K := fun K ↦
    isSaturated_iff_forall_specLE.mpr fun x hx y hxy ↦ by
      have hEq : y = x := specializes_iff_eq.mp (specLE_iff_specializes.mp hxy)
      exact hEq ▸ hx
  have hinter : IsCompact (base attach '' K₁ ∩ base attach '' K₂) :=
    hcoh.isCompact_inter _ _ h1 (hsat _) h2 (hsat _)
  rw [← image_inter base_injective] at hinter
  exact hnot
    ((isClosedEmbedding_base (B := B) (attach := attach)).isInducing.isCompact_iff.mpr hinter)

/-- If every nonempty open set in `Condensed B attach` contains some attachment point
`⟨(attach i).1⟩`, then `Condensed B attach` is meagre. -/
theorem condensed_isMeagre_univ {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B}
    (hattach : ∀ U : Set (Condensed B attach), IsOpen U → U.Nonempty →
      ∃ i : B ⊕ ℝ, ⟨(attach i).1⟩ ∈ U) :
    IsMeagre (univ : Set (Condensed B attach)) := by
  let S (n : ℤ) : Set (Condensed B attach) :=
    {q | ∃ (i : B ⊕ ℝ) (y : Niemytzki), q = copy attach i (gluing.chart n y)}
  rw [isMeagre_iff_countable_union_isNowhereDense]
  refine ⟨insert (range (base attach)) (range S), ?_, (countable_range S).insert _, ?_⟩
  · rintro A (rfl | ⟨n, rfl⟩)
    · rw [IsNowhereDense, isClosedEmbedding_base.isClosed_range.closure_eq,
        eq_empty_iff_forall_notMem]
      intro x hx
      obtain ⟨i, hi⟩ := hattach (interior (range (base attach))) isOpen_interior ⟨x, hx⟩
      have hpos : Space.pos ∈ copy attach i ⁻¹' interior (range (base attach)) := hi
      obtain ⟨N, hN⟩ :=
        (gluing.isOpen_iff.mp (isOpen_interior.preimage (continuous_copy i))).2.2 hpos
      have hmem := interior_subset (hN N le_rfl (Niemytzki.axisPt 0))
      obtain ⟨b, hb⟩ := hmem
      have h1 : gluing.chart N (Niemytzki.axisPt 0) =
          Space.point (gluing.slot N (Niemytzki.axisPt 0)) (Niemytzki.axisPt 0) := rfl
      rw [h1] at hb
      have hraw := congrArg Condensed.toRaw hb
      cases hraw
    · have hScl : IsClosed (S n) := by
        refine isClosed_iff.mpr ⟨?_, fun j ↦ ?_⟩
        · have hpre : base attach ⁻¹' S n = ∅ := by
            ext b; simp only [S, mem_preimage, mem_ofPred_eq, mem_empty_iff_false, iff_false,
              not_exists]
            intro i y hEq
            have h1 : gluing.chart n y = Space.point (gluing.slot n y) y := rfl
            rw [h1] at hEq
            have hraw := congrArg Condensed.toRaw hEq
            cases hraw
          rw [hpre]; exact isClosed_empty
        · have hEq : copy attach j ⁻¹' S n =
              range (gluing.chart n) ∪
              (copy attach j ⁻¹' S n ∩
                ({Space.neg, Space.pos} : Set BernsteinNiemytzkiCorkscrew.Space)) := by
            ext p
            simp only [mem_preimage, mem_union, mem_inter_iff, mem_insert_iff, mem_singleton_iff]
            constructor
            · intro hp
              cases p with
              | neg => exact Or.inr ⟨hp, Or.inl rfl⟩
              | pos => exact Or.inr ⟨hp, Or.inr rfl⟩
              | point k z =>
                obtain ⟨i, y, hEq⟩ := hp
                have hraw := congrArg Condensed.toRaw hEq
                simp only [copy_chart_toRaw] at hraw
                rcases RawPoint.cork.inj hraw with ⟨_, hk, hz⟩
                exact Or.inl ⟨y, by change Space.point _ _ = Space.point k z; rw [hk, hz]⟩
            · rintro (⟨y, rfl⟩ | ⟨hp, _⟩)
              · exact ⟨j, y, rfl⟩
              · exact hp
          rw [hEq]
          exact (gluing.closedEmbedding_chart n).isClosed_range.union
            (((finite_singleton Space.neg).insert Space.pos |>.subset
              (by intro p hp; exact hp.2.symm)).isClosed)
      rw [IsNowhereDense, hScl.closure_eq, eq_empty_iff_forall_notMem]
      intro x hx
      obtain ⟨i, hi⟩ := hattach (interior (S n)) isOpen_interior ⟨x, hx⟩
      have hpos : Space.pos ∈ copy attach i ⁻¹' interior (S n) := hi
      obtain ⟨N, hN⟩ :=
        (gluing.isOpen_iff.mp (isOpen_interior.preimage (continuous_copy i))).2.2 hpos
      let m : ℤ := max N (n + 3)
      have hmem := interior_subset (hN m (le_max_left _ _) (Niemytzki.axisPt 0))
      obtain ⟨j, y, hEq⟩ := hmem
      have hraw := congrArg Condensed.toRaw hEq
      simp only [copy_chart_toRaw] at hraw
      rcases RawPoint.cork.inj hraw with ⟨_, hslot, hy⟩
      subst hy
      have hnb := gluing.nearby hslot
      have hle : n + 3 ≤ m := le_max_right _ _
      omega
  · intro q _
    cases hq : q.toRaw with
    | base b =>
      refine mem_sUnion.mpr ⟨range (base attach), mem_insert _ _, b, ?_⟩
      exact Condensed.ext hq.symm
    | cork i k y =>
      obtain ⟨z, hz⟩ := gluing.surjective_quotient (Space.point k y)
      cases z with
      | neg => cases hz
      | pos => cases hz
      | layer n w =>
        refine mem_sUnion.mpr ⟨S n, mem_insert_of_mem _ ⟨n, rfl⟩, i, w, ?_⟩
        apply Condensed.ext
        rw [hq]
        change gluing.chart n w = Space.point k y at hz
        rw [hz]
        rfl

/-- Generic `¬ ccc` for star condensations where `(attach i).2 = .base anchor` and uncountably many
base points `b ≠ anchor` have a corkscrew attached at `.pos`. -/
theorem condensed_star_not_ccc {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} {anchor : B}
    (hneg : ∀ i, (attach i).2 = .base anchor)
    {U : Set B} (hUnc : ¬U.Countable)
    (hU : ∀ b ∈ U, b ≠ anchor ∧ ∃ i, (attach i).1 = .base b) :
    ¬∀ S : Set (Set (Condensed B attach)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro hccc
  let T : (B ⊕ ℝ) → Bool → Set BernsteinNiemytzkiCorkscrew.Space :=
    fun _ c ↦ if c then ({Space.neg}ᶜ) else ∅
  let G (b : B) : Set (Condensed B attach) := grow attach {b} (fun _ ↦ ∅) T
  let V (b : B) : Set (Condensed B attach) := G b \ {base attach b}
  have hG_base : ∀ {b c : B}, base attach c ∈ G b → c = b := by
    intro b c h
    change Reached attach {b} (fun _ ↦ ∅) T (base attach c) at h
    generalize hx : base attach c = x at h
    induction h with
    | baseSeed a ha =>
      have : c = a := base_injective hx
      exact this.trans ha
    | corkSeed _ _ _ hmem => exact hmem.elim
    | child _ _ _ _ _ _ _ =>
      have hraw := congrArg Condensed.toRaw hx
      cases hraw
  have hG_disj : ∀ {b₁ b₂ : B}, b₁ ≠ b₂ → Disjoint (G b₁) (G b₂) := by
    intro b₁ b₂ hne
    rw [Set.disjoint_left]
    intro x hx₁ hx₂
    change Reached attach {b₁} (fun _ ↦ ∅) T x at hx₁
    change Reached attach {b₂} (fun _ ↦ ∅) T x at hx₂
    induction hx₁ with
    | baseSeed a ha =>
      subst ha
      exact hne (hG_base hx₂)
    | corkSeed _ _ _ hmem => exact hmem.elim
    | child i k y c hp ht ih =>
      cases c with
      | false => exact ht
      | true =>
        cases hx₂ with
        | corkSeed _ _ _ hmem => exact hmem.elim
        | child _ _ _ c' hp' ht' =>
          cases c' with
          | false => exact ht'
          | true => exact ih hp'
  have hVo : ∀ b ∈ U, IsOpen (V b) := by
    intro b hb
    have hba : b ≠ anchor := (hU b hb).1
    refine isOpen_iff.mpr ⟨?_, fun i ↦ ?_⟩
    · have hpre : base attach ⁻¹' V b = ∅ := by
        ext c
        simp only [V, mem_preimage, Set.mem_sdiff, mem_singleton_iff, mem_empty_iff_false,
          iff_false, not_and, not_not]
        intro hc
        exact congrArg (base attach) (hG_base hc)
      rw [hpre]; exact isOpen_empty
    · by_cases hpos : ⟨(attach i).1⟩ = base attach b
      · have hpre : copy attach i ⁻¹' V b = ({Space.neg, Space.pos}ᶜ :
            Set BernsteinNiemytzkiCorkscrew.Space) := by
          ext p
          simp only [V, mem_preimage, Set.mem_sdiff, mem_singleton_iff, mem_compl_iff,
            mem_insert_iff, not_or]
          cases p with
          | neg =>
            constructor
            · intro h; exfalso
              have hEq : copy attach i .neg = base attach anchor := Condensed.ext (hneg i)
              rw [hEq] at h
              exact hba (hG_base h.1).symm
            · intro h; exact (h.1 rfl).elim
          | pos =>
            constructor
            · intro h; exact (h.2 hpos).elim
            · intro h; exact (h.2 rfl).elim
          | point k y =>
            constructor
            · intro _; exact ⟨(fun h ↦ by cases h), (fun h ↦ by cases h)⟩
            · intro _
              refine ⟨Reached.child i k y true
                (show Reached attach {b} (fun _ ↦ ∅) T
                    (HewittBaseCondensation.anchor attach i true) by
                  change Reached attach {b} (fun _ ↦ ∅) T ⟨(attach i).1⟩
                  rw [hpos]; exact Reached.baseSeed b rfl)
                (by intro h; cases h),
                (fun h ↦ by have := congrArg Condensed.toRaw h; cases this)⟩
        rw [hpre]
        exact ((finite_singleton Space.pos).insert Space.neg).isClosed.isOpen_compl
      · by_cases hposG : ⟨(attach i).1⟩ ∈ G b
        · have hpre : copy attach i ⁻¹' V b = ({Space.neg}ᶜ :
              Set BernsteinNiemytzkiCorkscrew.Space) := by
            ext p
            simp only [V, mem_preimage, Set.mem_sdiff, mem_singleton_iff, mem_compl_iff]
            cases p with
            | neg =>
              constructor
              · intro h; exfalso
                have hEq : copy attach i .neg = base attach anchor := Condensed.ext (hneg i)
                rw [hEq] at h
                exact hba (hG_base h.1).symm
              · intro h; exact (h rfl).elim
            | pos =>
              constructor
              · intro _ h; cases h
              · intro _; exact ⟨hposG, hpos⟩
            | point k y =>
              constructor
              · intro _ h; cases h
              · intro _
                refine ⟨Reached.child i k y true hposG (by intro h; cases h),
                  (fun h ↦ by have := congrArg Condensed.toRaw h; cases this)⟩
          rw [hpre]; exact isClosed_singleton.isOpen_compl
        · have hpre : copy attach i ⁻¹' V b = ∅ := by
            ext p
            simp only [V, mem_preimage, Set.mem_sdiff, mem_singleton_iff, mem_empty_iff_false,
              iff_false, not_and, not_not]
            cases p with
            | neg =>
              intro h; exfalso
              have hEq : copy attach i .neg = base attach anchor := Condensed.ext (hneg i)
              rw [hEq] at h
              exact hba (hG_base h).symm
            | pos => intro h; exact (hposG h).elim
            | point k y =>
              intro h; exfalso
              change Reached attach {b} (fun _ ↦ ∅) T ⟨.cork i k y⟩ at h
              cases h with
              | corkSeed _ _ _ hm => exact hm.elim
              | child _ _ _ c hp ht =>
                cases c with
                | false => exact ht.elim
                | true => exact hposG hp
          rw [hpre]; exact isOpen_empty
  have hVne : ∀ b ∈ U, (V b).Nonempty := by
    intro b hb
    obtain ⟨_, i, hi⟩ := hU b hb
    refine ⟨copy attach i (Space.point 0 (Niemytzki.axisPt 0)), ?_, fun h ↦ by
      have := congrArg Condensed.toRaw h; cases this⟩
    exact Reached.child i 0 (Niemytzki.axisPt 0) true
      (show copy attach i .pos ∈ G b by
        change Condensed.mk (attach i).1 ∈ G b
        rw [hi]; exact Reached.baseSeed b rfl)
      (by intro h; cases h)
  have hcount : (V '' U).Countable := by
    apply hccc (V '' U)
    · rintro _ ⟨b, hb, rfl⟩; exact ⟨hVo b hb, hVne b hb⟩
    · rintro _ ⟨b₁, hb₁, rfl⟩ _ ⟨b₂, hb₂, rfl⟩ hne
      change Disjoint (V b₁) (V b₂)
      exact (hG_disj fun hEq ↦ hne (congrArg V hEq)).mono sdiff_subset sdiff_subset
  have hinj : Set.InjOn V U := by
    intro b₁ hb₁ b₂ hb₂ hEq
    by_contra hne
    obtain ⟨x, hx⟩ := hVne b₁ hb₁
    exact Set.disjoint_left.mp (hG_disj hne) hx.1 (hEq ▸ hx).1
  exact hUnc (Set.countable_of_injective_of_countable_image hinj hcount)

private theorem isOpen_grow_star {B : Type} [TopologicalSpace B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} {anchor : B}
    (hneg : ∀ i, (attach i).2 = .base anchor)
    {U₀ : Set B} (hU₀o : IsOpen U₀) (hancU₀ : anchor ∉ U₀)
    {T : (B ⊕ ℝ) → Bool → Set BernsteinNiemytzkiCorkscrew.Space}
    (hTfalse : ∀ i, T i false = ∅)
    (hTo : ∀ i, IsOpen (T i true))
    (hposT : ∀ i, Space.pos ∈ T i true)
    (hnegT : ∀ i, Space.neg ∉ T i true) :
    IsOpen (grow attach U₀ (fun _ ↦ ∅) T) := by
  let W : Set (Condensed B attach) := grow attach U₀ (fun _ ↦ ∅) T
  have hW_base : ∀ {c : B}, base attach c ∈ W → c ∈ U₀ := by
    intro c h
    change Reached attach U₀ (fun _ ↦ ∅) T (base attach c) at h
    generalize hx : base attach c = x at h
    induction h with
    | baseSeed a ha => exact (base_injective hx) ▸ ha
    | corkSeed _ _ _ hm => exact hm.elim
    | child _ _ _ _ _ _ _ => have := congrArg Condensed.toRaw hx; cases this
  refine isOpen_iff.mpr ⟨?_, fun i ↦ ?_⟩
  · have hpre : base attach ⁻¹' W = U₀ :=
      Subset.antisymm (fun _ h ↦ hW_base h) (fun c hc ↦ Reached.baseSeed c hc)
    rw [hpre]; exact hU₀o
  · by_cases hpos : ⟨(attach i).1⟩ ∈ W
    · have hpre : copy attach i ⁻¹' W = T i true := by
        ext p
        cases p with
        | neg =>
          constructor
          · intro h; exfalso
            have hEq : copy attach i .neg = base attach anchor := Condensed.ext (hneg i)
            change copy attach i .neg ∈ W at h
            rw [hEq] at h; exact hancU₀ (hW_base h)
          · intro h; exact (hnegT i h).elim
        | pos =>
          constructor
          · intro _; exact hposT i
          · intro _; exact hpos
        | point k y =>
          constructor
          · intro h
            change Reached attach U₀ (fun _ ↦ ∅) T ⟨.cork i k y⟩ at h
            cases h with
            | corkSeed _ _ _ hm => exact hm.elim
            | child _ _ _ c _ ht =>
              cases c with
              | false => rw [hTfalse i] at ht; exact ht.elim
              | true => exact ht
          · intro hT; exact Reached.child i k y true hpos hT
      rw [hpre]; exact hTo i
    · have hpre : copy attach i ⁻¹' W = ∅ := by
        ext p; simp only [mem_preimage, mem_empty_iff_false, iff_false]
        cases p with
        | neg =>
          intro h
          have hEq : copy attach i .neg = base attach anchor := Condensed.ext (hneg i)
          rw [hEq] at h; exact hancU₀ (hW_base h)
        | pos => exact hpos
        | point k y =>
          intro h
          change Reached attach U₀ (fun _ ↦ ∅) T ⟨.cork i k y⟩ at h
          cases h with
          | corkSeed _ _ _ hm => exact hm.elim
          | child _ _ _ c hp ht =>
            cases c with
            | false => rw [hTfalse i] at ht; exact ht
            | true => exact hpos hp
      rw [hpre]; exact isOpen_empty

/-- Generic `¬ FrechetUrysohnSpace` for star condensations where a sequence `b_n → b_*` in `B`
avoids `anchor` and `b_*`, and each `base (b_n)` has a corkscrew attached at `.pos`. -/
theorem condensed_star_not_frechetUrysohnSpace {B : Type} [TopologicalSpace B] [T1Space B]
    {attach : (B ⊕ ℝ) → RawPoint B × RawPoint B} {anchor bstar : B}
    (hneg : ∀ i, (attach i).2 = .base anchor)
    (hbstar_ne : bstar ≠ anchor)
    (seq : ℕ → B) (hseq_inj : Function.Injective seq)
    (hseq_ne_star : ∀ n, seq n ≠ bstar)
    (hseq_lim : Tendsto seq atTop (𝓝 bstar))
    (idx : ℕ → B ⊕ ℝ) (hidx : ∀ n, (attach (idx n)).1 = .base (seq n)) :
    ¬FrechetUrysohnSpace (Condensed B attach) := by
  intro hFU
  have hidx_inj : Function.Injective idx := fun m n h ↦ by
    have h1 := hidx m; rw [h, hidx n] at h1
    exact hseq_inj (RawPoint.base.inj h1.symm)
  let S : Set (Condensed B attach) :=
    {q | ∃ (n : ℕ) (k : ℤ), 0 ≤ k ∧ q = copy attach (idx n) (gluing.chart k (Niemytzki.axisPt 0))}
  have hcl : base attach bstar ∈ closure S := by
    rw [mem_closure_iff]
    intro W hWo hWstar
    have hbaseW : IsOpen (base attach ⁻¹' W) := hWo.preimage continuous_base
    obtain ⟨n, hn⟩ := (hseq_lim.eventually (hbaseW.mem_nhds hWstar)).exists
    have hpos : Space.pos ∈ copy attach (idx n) ⁻¹' W := by
      change Condensed.mk (attach (idx n)).1 ∈ W
      rw [hidx n]; exact hn
    obtain ⟨N, hN⟩ := (gluing.isOpen_iff.mp (hWo.preimage (continuous_copy (idx n)))).2.2 hpos
    let k : ℤ := max N 0
    exact ⟨copy attach (idx n) (gluing.chart k (Niemytzki.axisPt 0)),
      hN k (le_max_left _ _) (Niemytzki.axisPt 0), n, k, le_max_right _ _, rfl⟩
  obtain ⟨u, huS, hulim⟩ := hFU.closure_subset_seqClosure S hcl
  choose nn kk hkk huEq using huS
  by_cases hrep : ∃ n₀ : ℕ, {m : ℕ | nn m = n₀}.Infinite
  · obtain ⟨n₀, hn₀inf⟩ := hrep
    let U₀ : Set B := {anchor, seq n₀}ᶜ
    have hU₀o : IsOpen U₀ := ((finite_singleton (seq n₀)).insert anchor).isClosed.isOpen_compl
    have hbU₀ : bstar ∈ U₀ := by simp [U₀, hbstar_ne, (hseq_ne_star n₀).symm]
    let T : (B ⊕ ℝ) → Bool → Set BernsteinNiemytzkiCorkscrew.Space :=
      fun _ c ↦ if c then {Space.neg}ᶜ else ∅
    let W : Set (Condensed B attach) := grow attach U₀ (fun _ ↦ ∅) T
    have hW_base : ∀ {c : B}, base attach c ∈ W → c ∈ U₀ := by
      intro c h
      change Reached attach U₀ (fun _ ↦ ∅) T (base attach c) at h
      generalize hx : base attach c = x at h
      induction h with
      | baseSeed a ha => exact (base_injective hx) ▸ ha
      | corkSeed _ _ _ hm => exact hm.elim
      | child _ _ _ _ _ _ _ => have := congrArg Condensed.toRaw hx; cases this
    have hWo : IsOpen W := isOpen_grow_star hneg hU₀o (by simp [U₀])
      (fun _ ↦ rfl) (fun _ ↦ isClosed_singleton.isOpen_compl)
      (fun _ h ↦ by cases h) (fun _ h ↦ h rfl)
    obtain ⟨N, hN⟩ :=
      eventually_atTop.mp (hulim.eventually (hWo.mem_nhds (Reached.baseSeed bstar hbU₀)))
    obtain ⟨m, hm, hmN⟩ := (hn₀inf.sdiff (finite_Iio N)).nonempty
    have hmem := hN m (not_lt.mp hmN)
    rw [huEq m, hm] at hmem
    have h1 : gluing.chart (kk m) (Niemytzki.axisPt 0) =
        Space.point (gluing.slot (kk m) (Niemytzki.axisPt 0)) (Niemytzki.axisPt 0) := rfl
    rw [h1] at hmem
    change Reached attach U₀ (fun _ ↦ ∅) T _ at hmem
    cases hmem with
    | corkSeed _ _ _ h => exact h
    | child _ _ _ c hp ht =>
      cases c with
      | false => exact ht
      | true =>
        change Condensed.mk (attach (idx n₀)).1 ∈ W at hp
        rw [hidx n₀] at hp
        exact (hW_base hp) (Or.inr rfl)
  · push Not at hrep
    classical
    let badSet (n : ℕ) : Set BernsteinNiemytzkiCorkscrew.Space :=
      (fun m ↦ gluing.chart (kk m) (Niemytzki.axisPt 0)) '' {m : ℕ | nn m = n}
    have hbad_fin (n : ℕ) : (badSet n).Finite := (hrep n).image _
    let T (i : B ⊕ ℝ) (c : Bool) : Set BernsteinNiemytzkiCorkscrew.Space :=
      if c then
        if h : ∃ n, i = idx n then (insert Space.neg (badSet h.choose))ᶜ
        else {Space.neg}ᶜ
      else ∅
    let U₀ : Set B := {anchor}ᶜ
    let W : Set (Condensed B attach) := grow attach U₀ (fun _ ↦ ∅) T
    have hWo : IsOpen W := by
      refine isOpen_grow_star hneg isClosed_singleton.isOpen_compl (by simp)
        (fun _ ↦ rfl) (fun i ↦ ?_) (fun i ↦ ?_) (fun i ↦ ?_)
      · simp only [T, ↓reduceIte]
        split_ifs with h
        · exact ((hbad_fin h.choose).insert Space.neg).isClosed.isOpen_compl
        · exact isClosed_singleton.isOpen_compl
      · simp only [T, ↓reduceIte]
        split_ifs with h
        · simp only [mem_compl_iff, mem_insert_iff, not_or]
          refine ⟨(fun hEq ↦ by cases hEq), ?_⟩
          rintro ⟨m, _, hEq⟩
          dsimp only at hEq
          have h1 : gluing.chart (kk m) (Niemytzki.axisPt 0) =
              Space.point (gluing.slot (kk m) (Niemytzki.axisPt 0)) (Niemytzki.axisPt 0) := rfl
          rw [h1] at hEq; cases hEq
        · intro hEq; cases hEq
      · simp only [T, ↓reduceIte]
        split_ifs with h <;> simp
    obtain ⟨m, hm⟩ := (hulim.eventually (hWo.mem_nhds (Reached.baseSeed bstar hbstar_ne))).exists
    rw [huEq m] at hm
    have h1 : gluing.chart (kk m) (Niemytzki.axisPt 0) =
        Space.point (gluing.slot (kk m) (Niemytzki.axisPt 0)) (Niemytzki.axisPt 0) := rfl
    rw [h1] at hm
    change Reached attach U₀ (fun _ ↦ ∅) T _ at hm
    cases hm with
    | corkSeed _ _ _ h => exact h
    | child _ _ _ c _ ht =>
      cases c with
      | false => exact ht
      | true =>
        have hex : ∃ n, idx (nn m) = idx n := ⟨nn m, rfl⟩
        have hch : hex.choose = nn m := (hidx_inj hex.choose_spec).symm
        simp only [T, ↓reduceIte, hex, ↓reduceDIte] at ht
        apply ht
        refine Or.inr ⟨m, hch.symm ▸ rfl, h1⟩

end HewittBaseCondensation

/-! ### `HewittStarDoubledCircle` -/

namespace HewittStarDoubledCircle

open HewittBaseCondensation DoubleJones CircleDoubledSequence

private theorem cardinal_circleDoubledSequence : #CircleDoubledSequence = 𝔠 := by
  let e : CircleDoubledSequence ≃ Circle ⊕ ℕ :=
    { toFun := fun | .pt z => .inl z | .twin n => .inr n
      invFun := fun | .inl z => .pt z | .inr n => .twin n
      left_inv := fun | .pt _ => rfl | .twin _ => rfl
      right_inv := fun | .inl _ => rfl | .inr _ => rfl }
  have hC : #Circle = 𝔠 := by
    apply le_antisymm
    · calc #Circle ≤ #ℂ := Cardinal.mk_le_of_injective Subtype.val_injective
        _ = 𝔠 := by
          let eC : ℂ ≃ ℝ × ℝ := Complex.equivRealProdCLM.toEquiv
          rw [Cardinal.mk_congr eC, Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_uzero,
            Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
    · have hinj : Function.Injective (fun t : Ioo (0 : ℝ) 1 ↦ Circle.exp t.val) := by
        intro s t h
        have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
        exact Subtype.ext (Circle.exp_injOn_Icc hlt
          ⟨s.property.1.le, s.property.2.le⟩ ⟨t.property.1.le, t.property.2.le⟩ h)
      calc 𝔠 = #(Ioo (0 : ℝ) 1) := (Cardinal.mk_Ioo_real zero_lt_one).symm
        _ ≤ #Circle := Cardinal.mk_le_of_injective hinj
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, hC, Cardinal.mk_denumerable, Cardinal.lift_uzero,
    Cardinal.lift_uzero,
    Cardinal.add_eq_left Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum]

/-- `HewittStarDoubledCircle` has the cardinality of the continuum. -/
theorem cardinality_continuum : #HewittStarDoubledCircle = 𝔠 :=
  condensed_cardinality_continuum cardinal_circleDoubledSequence.le

/-- `HewittStarDoubledCircle` is not metacompact. -/
theorem not_metacompactSpace : ¬MetacompactSpace HewittStarDoubledCircle :=
  condensed_not_metacompactSpace

/-- `HewittStarDoubledCircle` is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace HewittStarDoubledCircle :=
  condensed_not_countablyParacompactSpace

/-- `HewittStarDoubledCircle` is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace HewittStarDoubledCircle :=
  condensed_not_weaklyLocallyCompactSpace

/-- `HewittStarDoubledCircle` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet HewittStarDoubledCircle :=
  condensed_not_hasCountableDispersionSet

private theorem firstCountableTopology_circleDoubledSequence :
    FirstCountableTopology CircleDoubledSequence := by
  constructor
  intro x
  cases x with
  | pt z =>
    by_cases hz : ∃ m, z = seqPt m
    · obtain ⟨m, rfl⟩ := hz
      let B (n : ℕ) : Set CircleDoubledSequence :=
        (proj ⁻¹' Metric.ball (seqPt m) (1 / ((n : ℝ) + 1))) \ {twin m}
      have hbas : (𝓝 (pt (seqPt m))).HasBasis (fun _ : ℕ ↦ True) B := by
        refine hasBasis_iff.mpr fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hnU⟩ ↦ ?_⟩
        · obtain ⟨V, hVU, hVo, hptV⟩ := mem_nhds_iff.mp hU
          obtain ⟨ε, hε, hball⟩ := (CircleDoubledSequence.isOpen_iff.mp hVo).1 (seqPt m) hptV
          obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
          refine ⟨n, trivial, fun y hy ↦ hVU (hball y ?_ fun k hk ↦ ?_)⟩
          · have hlt : 1 / ((n : ℝ) + 1) < ε := by
              rw [div_lt_iff₀ (by positivity)]
              have h1 : 1 / ε < (n : ℝ) + 1 := hn.trans (by linarith)
              have := (div_lt_iff₀ hε).mp h1
              linarith
            exact (Metric.mem_ball.mp hy.1).trans hlt
          · have hkm : k = m := by
              have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
              have h1 := Circle.exp_injOn_Icc hlt
                ⟨by dsimp [seqAngle]; positivity,
                 by dsimp [seqAngle]
                    have : (1 : ℝ) / ((k : ℝ) + 4) ≤ 1 / 4 :=
                      one_div_le_one_div_of_le (by norm_num) (by linarith)
                    linarith⟩
                ⟨by dsimp [seqAngle]; positivity,
                 by dsimp [seqAngle]
                    have : (1 : ℝ) / ((m : ℝ) + 4) ≤ 1 / 4 :=
                      one_div_le_one_div_of_le (by norm_num) (by linarith)
                    linarith⟩
                hk.symm
              dsimp [seqAngle] at h1
              have h2 := congrArg Inv.inv h1
              simp only [one_div, inv_inv] at h2
              exact_mod_cast (show (k : ℝ) = (m : ℝ) by linarith)
            subst hkm; exact hy.2
        · refine mem_of_superset ?_ hnU
          exact ((Metric.isOpen_ball.preimage continuous_proj).sdiff isClosed_singleton).mem_nhds
            ⟨Metric.mem_ball_self (by positivity), fun h ↦ by cases h⟩
      exact hbas.isCountablyGenerated
    · push Not at hz
      let B (n : ℕ) : Set CircleDoubledSequence :=
        proj ⁻¹' Metric.ball z (1 / ((n : ℝ) + 1))
      have hbas : (𝓝 (pt z)).HasBasis (fun _ : ℕ ↦ True) B := by
        refine hasBasis_iff.mpr fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hnU⟩ ↦ ?_⟩
        · obtain ⟨V, hVU, hVo, hptV⟩ := mem_nhds_iff.mp hU
          obtain ⟨ε, hε, hball⟩ := (CircleDoubledSequence.isOpen_iff.mp hVo).1 z hptV
          obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
          refine ⟨n, trivial, fun y hy ↦ hVU (hball y ?_ fun k hk ↦ (hz k hk).elim)⟩
          have hlt : 1 / ((n : ℝ) + 1) < ε := by
            rw [div_lt_iff₀ (by positivity)]
            have h1 : 1 / ε < (n : ℝ) + 1 := hn.trans (by linarith)
            have := (div_lt_iff₀ hε).mp h1
            linarith
          exact (Metric.mem_ball.mp hy).trans hlt
        · refine mem_of_superset ?_ hnU
          exact (Metric.isOpen_ball.preimage continuous_proj).mem_nhds
            (Metric.mem_ball_self (by positivity))
      exact hbas.isCountablyGenerated
  | twin m =>
    let B (n : ℕ) : Set CircleDoubledSequence :=
      (proj ⁻¹' Metric.ball (seqPt m) (1 / ((n : ℝ) + 1))) \ {pt (seqPt m)}
    have hbas : (𝓝 (twin m)).HasBasis (fun _ : ℕ ↦ True) B := by
      refine hasBasis_iff.mpr fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hnU⟩ ↦ ?_⟩
      · obtain ⟨V, hVU, hVo, htwV⟩ := mem_nhds_iff.mp hU
        obtain ⟨ε, hε, hball⟩ := (CircleDoubledSequence.isOpen_iff.mp hVo).2 m htwV
        obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
        refine ⟨n, trivial, fun y hy ↦ hVU (hball y ?_ hy.2)⟩
        have hlt : 1 / ((n : ℝ) + 1) < ε := by
          rw [div_lt_iff₀ (by positivity)]
          have h1 : 1 / ε < (n : ℝ) + 1 := hn.trans (by linarith)
          have := (div_lt_iff₀ hε).mp h1
          linarith
        exact (Metric.mem_ball.mp hy.1).trans hlt
      · refine mem_of_superset ?_ hnU
        exact ((Metric.isOpen_ball.preimage continuous_proj).sdiff isClosed_singleton).mem_nhds
          ⟨Metric.mem_ball_self (by positivity), fun h ↦ by cases h⟩
    exact hbas.isCountablyGenerated

/-- `HewittStarDoubledCircle` is sequential. -/
theorem sequentialSpace : SequentialSpace HewittStarDoubledCircle :=
  have := firstCountableTopology_circleDoubledSequence
  condensed_sequentialSpace

private theorem isCompact_insert_range_of_tendsto {α : Type*} [TopologicalSpace α]
    {a : ℕ → α} {x : α} (hlim : Tendsto a atTop (𝓝 x)) :
    IsCompact (insert x (range a)) := by
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hUcov
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov (mem_insert x _))
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hlim.eventually ((hUo i₀).mem_nhds hi₀))
  have hfin : ∀ k : Fin N, ∃ i, a k.val ∈ U i := fun k ↦
    mem_iUnion.mp (hUcov (mem_insert_of_mem _ ⟨k.val, rfl⟩))
  choose f hf using hfin
  classical
  refine ⟨insert i₀ (Finset.univ.image f), fun y hy ↦ ?_⟩
  rcases hy with rfl | ⟨n, rfl⟩
  · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
  · by_cases hn : n < N
    · exact mem_iUnion₂.mpr
        ⟨f ⟨n, hn⟩, Finset.mem_insert_of_mem (Finset.mem_image_of_mem f (Finset.mem_univ _)),
         hf ⟨n, hn⟩⟩
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hN n (not_lt.mp hn)⟩

/-- `HewittStarDoubledCircle` is not coherent. -/
theorem not_coherentSpace : ¬CoherentSpace HewittStarDoubledCircle := by
  let θ (n : ℕ) : ℝ := seqAngle 0 + 1 / ((n : ℝ) + 100)
  let a (n : ℕ) : CircleDoubledSequence := pt (Circle.exp (θ n))
  have hθ_lim : Tendsto θ atTop (𝓝 (seqAngle 0)) := by
    have h0 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / ((n : ℝ) + 100)) atTop (𝓝 0) := by
      have h := tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ) |>.comp (tendsto_add_atTop_nat 99)
      refine h.congr fun n ↦ ?_
      dsimp; push_cast; ring_nf
    simpa [θ] using tendsto_const_nhds.add h0
  have hexp_lim : Tendsto (fun n ↦ Circle.exp (θ n)) atTop (𝓝 (seqPt 0)) :=
    Circle.exp.continuous.tendsto (seqAngle 0) |>.comp hθ_lim
  have ha_ne_seq : ∀ n, Circle.exp (θ n) ≠ seqPt 0 := by
    intro n hEq
    have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
    have h1 := Circle.exp_injOn_Icc hlt
      ⟨by dsimp [θ, seqAngle]; positivity,
       by dsimp [θ, seqAngle]
          have : (1 : ℝ) / ((n : ℝ) + 100) ≤ 1 / 100 :=
            one_div_le_one_div_of_le (by norm_num) (by linarith)
          linarith⟩
      ⟨by dsimp [seqAngle]; norm_num, by dsimp [seqAngle]; norm_num⟩ hEq
    dsimp [θ] at h1
    have : (0 : ℝ) < 1 / ((n : ℝ) + 100) := by positivity
    linarith
  have hlim1 : Tendsto a atTop (𝓝 (pt (seqPt 0))) :=
    continuous_pt.tendsto (seqPt 0) |>.comp hexp_lim
  have hlim2 : Tendsto a atTop (𝓝 (twin 0)) := by
    rw [tendsto_nhds]
    intro U hUo htwU
    obtain ⟨ε, hε, hball⟩ := (CircleDoubledSequence.isOpen_iff.mp hUo).2 0 htwU
    filter_upwards [Metric.tendsto_nhds.mp hexp_lim ε hε] with n hn
    exact hball (a n) hn (fun hEq ↦ ha_ne_seq n (CircleDoubledSequence.pt.inj hEq))
  have hK1 : IsCompact (insert (pt (seqPt 0)) (range a)) :=
    isCompact_insert_range_of_tendsto hlim1
  have hK2 : IsCompact (insert (twin 0) (range a)) :=
    isCompact_insert_range_of_tendsto hlim2
  refine condensed_not_coherentSpace hK1 hK2 fun hcomp ↦ ?_
  have hinter : insert (pt (seqPt 0)) (range a) ∩ insert (twin 0) (range a) = range a := by
    ext y
    simp only [mem_inter_iff, mem_insert_iff]
    constructor
    · rintro ⟨rfl | hy, h2 | hy2⟩
      · cases h2
      · exact hy2
      · exact hy
      · exact hy
    · intro hy; exact ⟨Or.inr hy, Or.inr hy⟩
  rw [hinter] at hcomp
  let U (m : ℕ) : Set CircleDoubledSequence :=
    {y | 1 / ((m : ℝ) + 1) < dist (proj y) (seqPt 0)}
  have hUo (m : ℕ) : IsOpen (U m) :=
    isOpen_lt continuous_const (continuous_proj.dist continuous_const)
  have hUcov : range a ⊆ ⋃ m : ℕ, U m := by
    rintro _ ⟨n, rfl⟩
    have hpos : 0 < dist (Circle.exp (θ n)) (seqPt 0) := dist_pos.mpr (ha_ne_seq n)
    obtain ⟨m, hm⟩ := exists_nat_gt (1 / dist (Circle.exp (θ n)) (seqPt 0))
    refine mem_iUnion.mpr ⟨m, ?_⟩
    change 1 / ((m : ℝ) + 1) < dist (Circle.exp (θ n)) (seqPt 0)
    rw [div_lt_iff₀ (by positivity)]
    have h1 := (div_lt_iff₀ hpos).mp (hm.trans (by linarith : (m : ℝ) < (m : ℝ) + 1))
    linarith
  obtain ⟨F, hFcov⟩ := hcomp.elim_finite_subcover U hUo hUcov
  let M : ℕ := F.sup id
  obtain ⟨N, hN⟩ := eventually_atTop.mp (Metric.tendsto_nhds.mp hexp_lim
    (1 / ((M : ℝ) + 1)) (by positivity))
  obtain ⟨m, hmF, hm⟩ := mem_iUnion₂.mp (hFcov ⟨N, rfl⟩)
  have hle : (m : ℝ) ≤ (M : ℝ) := by exact_mod_cast Finset.le_sup (f := id) hmF
  have h1 : 1 / ((M : ℝ) + 1) ≤ 1 / ((m : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by linarith)
  exact (lt_of_le_of_lt h1 hm).not_ge (hN N le_rfl).le

/-- `HewittStarDoubledCircle` is meagre (not of second category). -/
theorem isMeagre_univ : IsMeagre (univ : Set HewittStarDoubledCircle) := by
  refine condensed_isMeagre_univ fun U hUo ⟨x, hxU⟩ ↦ ?_
  by_cases hx : x = anchorPt
  · subst hx
    have hbaseo : IsOpen (base starAttach ⁻¹' U) := hUo.preimage continuous_base
    obtain ⟨ε, hε, hball⟩ := (CircleDoubledSequence.isOpen_iff.mp hbaseo).1 (-1 : Circle) hxU
    have hne : ∃ z : Circle, z ≠ (-1 : Circle) ∧ dist z (-1 : Circle) < ε := by
      have hlim : Tendsto (fun n : ℕ ↦ Circle.exp (Real.pi + 1 / ((n : ℝ) + 10))) atTop
          (𝓝 (Circle.exp Real.pi)) := by
        have h0 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / ((n : ℝ) + 10)) atTop (𝓝 0) := by
          have h :=
            tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ) |>.comp (tendsto_add_atTop_nat 9)
          refine h.congr fun n ↦ ?_
          dsimp; push_cast; ring_nf
        exact Circle.exp.continuous.tendsto Real.pi |>.comp
          (by simpa using tendsto_const_nhds.add h0)
      have hpi : Circle.exp Real.pi = (-1 : Circle) := by
        apply Subtype.ext
        rw [Circle.coe_exp, Complex.exp_pi_mul_I]
        rfl
      rw [hpi] at hlim
      obtain ⟨n, hn⟩ := (Metric.tendsto_nhds.mp hlim ε hε).exists
      refine ⟨Circle.exp (Real.pi + 1 / ((n : ℝ) + 10)), fun hEq ↦ ?_, hn⟩
      rw [← hpi] at hEq
      have hlt : (Real.pi + 1) - Real.pi < 2 * Real.pi := by linarith [Real.two_le_pi]
      have h1 := Circle.exp_injOn_Icc hlt
        ⟨by linarith [show (0 : ℝ) < 1 / ((n : ℝ) + 10) by positivity],
         by have : (1 : ℝ) / ((n : ℝ) + 10) ≤ 1 / 1 :=
              one_div_le_one_div_of_le (by norm_num : (0 : ℝ) < 1) (by linarith)
            linarith⟩
        ⟨le_rfl, by linarith⟩ hEq
      have : (0 : ℝ) < 1 / ((n : ℝ) + 10) := by positivity
      linarith
    obtain ⟨z, hz, hzdist⟩ := hne
    have hmem : base starAttach (pt z) ∈ U := hball (pt z) hzdist fun m hm ↦ by
      exfalso
      have hre : (seqPt m : ℂ).re = (-1 : ℂ).re := by
        have := congrArg (fun w : Circle ↦ (w : ℂ).re) hm
        simpa using this.symm
      have hpos : 0 < (seqPt m : ℂ).re := by
        rw [seqPt, Circle.coe_exp, Complex.exp_ofReal_mul_I_re]
        apply Real.cos_pos_of_mem_Ioo
        have h1 : (0 : ℝ) < seqAngle m := by dsimp [seqAngle]; positivity
        have h2 : seqAngle m ≤ 1 / 4 := by
          dsimp [seqAngle]; exact one_div_le_one_div_of_le (by norm_num) (by linarith)
        constructor <;> linarith [Real.two_le_pi]
      norm_num at hre
      linarith
    have hna : RawPoint.base (pt z) ≠ RawPoint.base anchorBase := fun h ↦ by
      cases h; exact hz rfl
    let i := starEnum.symm (0, ⟨RawPoint.base (pt z), hna⟩)
    refine ⟨i, ?_⟩
    have hi : (starAttach i).1 = RawPoint.base (pt z) := by
      dsimp only [starAttach, i]; rw [starEnum.apply_symm_apply]
    change Condensed.mk (starAttach i).1 ∈ U
    rw [hi]; exact hmem
  · have hna : x.toRaw ≠ RawPoint.base anchorBase := fun h ↦ hx (Condensed.ext h)
    let i := starEnum.symm (0, ⟨x.toRaw, hna⟩)
    refine ⟨i, ?_⟩
    have hi : (starAttach i).1 = x.toRaw := by
      dsimp only [starAttach, i]; rw [starEnum.apply_symm_apply]
    change Condensed.mk (starAttach i).1 ∈ U
    rw [hi]; exact hxU

/-- `HewittStarDoubledCircle` does not satisfy the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set HewittStarDoubledCircle),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  let U : Set CircleDoubledSequence := (fun t : Ioo (0 : ℝ) 1 ↦ pt (Circle.exp t.val)) '' univ
  have hUnc : ¬U.Countable := by
    intro hc
    have hinj : Function.Injective (fun t : Ioo (0 : ℝ) 1 ↦ pt (Circle.exp t.val)) := by
      intro s t h
      have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
      exact Subtype.ext (Circle.exp_injOn_Icc hlt
        ⟨s.property.1.le, s.property.2.le⟩ ⟨t.property.1.le, t.property.2.le⟩
        (CircleDoubledSequence.pt.inj h))
    have : (univ : Set (Ioo (0 : ℝ) 1)).Countable :=
      Set.countable_of_injective_of_countable_image hinj.injOn hc
    have hcard : #(Ioo (0 : ℝ) 1) ≤ ℵ₀ :=
      Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp this)
    rw [Cardinal.mk_Ioo_real zero_lt_one] at hcard
    exact Cardinal.aleph0_lt_continuum.not_ge hcard
  refine condensed_star_not_ccc (anchor := anchorBase) (fun _ ↦ rfl) hUnc fun b hb ↦ ?_
  obtain ⟨t, -, rfl⟩ := hb
  have hne : pt (Circle.exp t.val) ≠ anchorBase := fun h ↦ by
    have hre : (Circle.exp t.val : ℂ).re = -1 := by
      have := congrArg (fun w : CircleDoubledSequence ↦ (proj w : ℂ).re) h
      simpa [proj, anchorBase] using this
    have hpos : 0 < (Circle.exp t.val : ℂ).re := by
      rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_re]
      apply Real.cos_pos_of_mem_Ioo
      constructor <;> linarith [t.property.1, t.property.2, Real.two_le_pi]
    linarith
  have hna : RawPoint.base (pt (Circle.exp t.val)) ≠ RawPoint.base anchorBase := fun h ↦
    hne (RawPoint.base.inj h)
  refine ⟨hne, starEnum.symm (0, ⟨RawPoint.base (pt (Circle.exp t.val)), hna⟩), ?_⟩
  dsimp only [starAttach]; rw [starEnum.apply_symm_apply]

/-- `HewittStarDoubledCircle` is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace HewittStarDoubledCircle := by
  have hbstar_ne : pt (1 : Circle) ≠ anchorBase := fun h ↦ by
    have := congrArg (fun w : CircleDoubledSequence ↦ (proj w : ℂ).re) h
    norm_num [proj, anchorBase] at this
  let seq : ℕ → CircleDoubledSequence := fun n ↦ pt (seqPt n)
  have hseq_inj : Function.Injective seq := fun m n h ↦ by
    have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
    have h1 := Circle.exp_injOn_Icc hlt
      ⟨by change 0 ≤ 1 / ((m : ℝ) + 4); positivity,
       by change 1 / ((m : ℝ) + 4) ≤ 1
          have : (1 : ℝ) / ((m : ℝ) + 4) ≤ 1 / 4 :=
            one_div_le_one_div_of_le (by norm_num : (0 : ℝ) < 4) (by linarith)
          linarith⟩
      ⟨by change 0 ≤ 1 / ((n : ℝ) + 4); positivity,
       by change 1 / ((n : ℝ) + 4) ≤ 1
          have : (1 : ℝ) / ((n : ℝ) + 4) ≤ 1 / 4 :=
            one_div_le_one_div_of_le (by norm_num : (0 : ℝ) < 4) (by linarith)
          linarith⟩
      (CircleDoubledSequence.pt.inj h)
    dsimp [seqAngle] at h1
    have h2 := congrArg Inv.inv h1
    simp only [one_div, inv_inv] at h2
    exact_mod_cast (show (m : ℝ) = (n : ℝ) by linarith)
  have hseq_ne_anc (n : ℕ) : seq n ≠ anchorBase := fun h ↦ by
    have hre : (seqPt n : ℂ).re = (-1 : ℂ).re := by
      have := congrArg (fun w : CircleDoubledSequence ↦ (proj w : ℂ).re) h
      simpa [seq, proj, anchorBase] using this
    have hpos : 0 < (seqPt n : ℂ).re := by
      rw [seqPt, Circle.coe_exp, Complex.exp_ofReal_mul_I_re]
      apply Real.cos_pos_of_mem_Ioo
      have h1 : (0 : ℝ) < seqAngle n := by dsimp [seqAngle]; positivity
      have h2 : seqAngle n ≤ 1 / 4 := by
        dsimp [seqAngle]; exact one_div_le_one_div_of_le (by norm_num) (by linarith)
      constructor <;> linarith [Real.two_le_pi]
    norm_num at hre; linarith
  have hseq_ne_star (n : ℕ) : seq n ≠ pt (1 : Circle) := fun h ↦ by
    have h1 : Circle.exp (seqAngle n) = Circle.exp (0 : ℝ) := by
      have := congrArg proj h
      simpa [seq, seqPt, proj] using this
    have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
    have h2 := Circle.exp_injOn_Icc hlt
      ⟨by dsimp [seqAngle]; positivity,
       by dsimp [seqAngle]
          have : (1 : ℝ) / ((n : ℝ) + 4) ≤ 1 / 4 :=
            one_div_le_one_div_of_le (by norm_num) (by linarith)
          linarith⟩
      ⟨le_rfl, zero_le_one⟩ h1
    have : (0 : ℝ) < seqAngle n := by dsimp [seqAngle]; positivity
    linarith
  have hseq_lim : Tendsto seq atTop (𝓝 (pt (1 : Circle))) := by
    have h0 : Tendsto seqAngle atTop (𝓝 (0 : ℝ)) := by
      have h := tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ) |>.comp (tendsto_add_atTop_nat 3)
      refine h.congr fun n ↦ ?_
      dsimp [seqAngle]; push_cast; ring_nf
    have h1 : Tendsto seqPt atTop (𝓝 (1 : Circle)) := by
      change Tendsto (fun n ↦ Circle.exp (seqAngle n)) atTop (𝓝 (1 : Circle))
      simpa [Function.comp_def] using (Circle.exp.continuous.tendsto 0).comp h0
    exact (continuous_pt.tendsto 1).comp h1
  let idx : ℕ → CircleDoubledSequence ⊕ ℝ := fun n ↦
    starEnum.symm (0, ⟨RawPoint.base (seq n), fun h ↦ hseq_ne_anc n (RawPoint.base.inj h)⟩)
  refine condensed_star_not_frechetUrysohnSpace (anchor := anchorBase) (bstar := pt 1)
    (fun _ ↦ rfl) hbstar_ne seq hseq_inj hseq_ne_star hseq_lim idx fun n ↦ ?_
  dsimp only [starAttach, idx]; rw [starEnum.apply_symm_apply]

end HewittStarDoubledCircle

/-! ### `HewittTelophase` -/

namespace HewittTelophase

open HewittBaseCondensation DoubleJones TelophaseBase

private theorem cardinal_telophaseBase : #TelophaseBase = 𝔠 := by
  let e : TelophaseBase ≃ Bool ⊕ Ioc (0 : ℝ) 1 :=
    { toFun := fun | .origin b => .inl b | .pos t => .inr t
      invFun := fun | .inl b => .origin b | .inr t => .pos t
      left_inv := fun | .origin _ => rfl | .pos _ => rfl
      right_inv := fun | .inl _ => rfl | .inr _ => rfl }
  have hIoc : #(Ioc (0 : ℝ) 1) = 𝔠 := Cardinal.mk_Ioc_real zero_lt_one
  rw [Cardinal.mk_congr e, Cardinal.mk_sum, Cardinal.mk_fintype Bool, Fintype.card_bool, hIoc,
    Cardinal.lift_uzero, Cardinal.lift_uzero,
    Cardinal.add_eq_right Cardinal.aleph0_le_continuum
      ((Cardinal.natCast_lt_aleph0 (n := 2)).le.trans Cardinal.aleph0_le_continuum)]

/-- `HewittTelophase` has the cardinality of the continuum. -/
theorem cardinality_continuum : #HewittTelophase = 𝔠 :=
  condensed_cardinality_continuum cardinal_telophaseBase.le

/-- `HewittTelophase` is not metacompact. -/
theorem not_metacompactSpace : ¬MetacompactSpace HewittTelophase :=
  condensed_not_metacompactSpace

/-- `HewittTelophase` is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace HewittTelophase :=
  condensed_not_countablyParacompactSpace

/-- `HewittTelophase` is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace HewittTelophase :=
  condensed_not_weaklyLocallyCompactSpace

/-- `HewittTelophase` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet HewittTelophase :=
  condensed_not_hasCountableDispersionSet

private theorem firstCountableTopology_telophaseBase :
    FirstCountableTopology TelophaseBase := by
  constructor
  intro x
  cases x with
  | origin b =>
    let B (n : ℕ) : Set TelophaseBase :=
      {y | (proj y : ℝ) < 1 / ((n : ℝ) + 1) ∧ y ≠ origin (!b)}
    have hbas : (𝓝 (origin b)).HasBasis (fun _ : ℕ ↦ True) B := by
      refine hasBasis_iff.mpr fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hnU⟩ ↦ ?_⟩
      · obtain ⟨V, hVU, hVo, hbV⟩ := mem_nhds_iff.mp hU
        obtain ⟨ε, hε, hball⟩ := (TelophaseBase.isOpen_iff.mp hVo).1 b hbV
        obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
        refine ⟨n, trivial, fun y hy ↦ hVU (hball y ?_ hy.2)⟩
        have hlt : 1 / ((n : ℝ) + 1) < ε := by
          rw [div_lt_iff₀ (by positivity)]
          have h1 := (div_lt_iff₀ hε).mp (hn.trans (by linarith : (n : ℝ) < (n : ℝ) + 1))
          linarith
        exact hy.1.trans hlt
      · refine mem_of_superset ?_ hnU
        have hBo : IsOpen (B n) :=
          (isOpen_lt (continuous_subtypeVal.comp continuous_proj) continuous_const).inter
            isOpen_compl_singleton
        exact hBo.mem_nhds
          ⟨by change (0 : ℝ) < 1 / ((n : ℝ) + 1); positivity,
           fun h ↦ by cases b <;> cases h⟩
    exact hbas.isCountablyGenerated
  | pos t =>
    let B (n : ℕ) : Set TelophaseBase :=
      pos '' {s : Ioc (0 : ℝ) 1 | |s.val - t.val| < 1 / ((n : ℝ) + 1)}
    have hbas : (𝓝 (pos t)).HasBasis (fun _ : ℕ ↦ True) B := by
      refine hasBasis_iff.mpr fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hnU⟩ ↦ ?_⟩
      · obtain ⟨V, hVU, hVo, htV⟩ := mem_nhds_iff.mp hU
        obtain ⟨ε, hε, hball⟩ := (TelophaseBase.isOpen_iff.mp hVo).2 t htV
        obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
        refine ⟨n, trivial, ?_⟩
        rintro _ ⟨s, hs, rfl⟩
        have hlt : 1 / ((n : ℝ) + 1) < ε := by
          rw [div_lt_iff₀ (by positivity)]
          have h1 := (div_lt_iff₀ hε).mp (hn.trans (by linarith : (n : ℝ) < (n : ℝ) + 1))
          linarith
        exact hVU (hball s (hs.trans hlt))
      · refine mem_of_superset ?_ hnU
        have hBo : IsOpen (B n) := by
          refine TelophaseBase.isOpen_iff.mpr ⟨fun _ h ↦ ?_, fun s hs ↦ ?_⟩
          · obtain ⟨_, _, hEq⟩ := h; cases hEq
          · obtain ⟨s', hs', hEq⟩ := hs
            cases hEq
            refine ⟨1 / ((n : ℝ) + 1) - |s.val - t.val|, sub_pos.mpr hs', fun u hu ↦ ⟨u, ?_, rfl⟩⟩
            have htri : |u.val - t.val| ≤ |u.val - s.val| + |s.val - t.val| := by
              have : u.val - t.val = (u.val - s.val) + (s.val - t.val) := by ring
              rw [this]; exact abs_add_le _ _
            change |u.val - t.val| < 1 / ((n : ℝ) + 1)
            linarith
        exact hBo.mem_nhds
          ⟨t, by simp only [one_div, mem_ofPred_eq, sub_self, abs_zero, inv_pos]; positivity, rfl⟩
    exact hbas.isCountablyGenerated

/-- `HewittTelophase` is sequential. -/
theorem sequentialSpace : SequentialSpace HewittTelophase :=
  have := firstCountableTopology_telophaseBase
  condensed_sequentialSpace

/-- `HewittTelophase` is not coherent. -/
theorem not_coherentSpace : ¬CoherentSpace HewittTelophase := by
  let a (n : ℕ) : TelophaseBase :=
    pos ⟨1 / ((n : ℝ) + 2), by positivity,
      (one_div_le_one_div_of_le (by norm_num : (0 : ℝ) < 2) (by linarith)).trans (by norm_num)⟩
  have hlim (b : Bool) : Tendsto a atTop (𝓝 (origin b)) := by
    rw [tendsto_nhds]
    intro U hUo hbU
    obtain ⟨ε, hε, hball⟩ := (TelophaseBase.isOpen_iff.mp hUo).1 b hbU
    obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
    filter_upwards [eventually_ge_atTop N] with n hn
    apply hball (a n)
    · change (1 : ℝ) / ((n : ℝ) + 2) < ε
      rw [div_lt_iff₀ (by positivity)]
      have hn' : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
      have h1 := (div_lt_iff₀ hε).mp (hN.trans (by linarith : (N : ℝ) < (n : ℝ) + 2))
      linarith
    · intro h; cases h
  have hK1 : IsCompact (insert (origin false) (range a)) :=
    HewittStarDoubledCircle.isCompact_insert_range_of_tendsto (hlim false)
  have hK2 : IsCompact (insert (origin true) (range a)) :=
    HewittStarDoubledCircle.isCompact_insert_range_of_tendsto (hlim true)
  refine condensed_not_coherentSpace hK1 hK2 fun hcomp ↦ ?_
  have hinter : insert (origin false) (range a) ∩ insert (origin true) (range a) = range a := by
    ext y; simp only [mem_inter_iff, mem_insert_iff]
    constructor
    · rintro ⟨rfl | hy, h2 | hy2⟩
      · cases h2
      · exact hy2
      · exact hy
      · exact hy
    · intro hy; exact ⟨Or.inr hy, Or.inr hy⟩
  rw [hinter] at hcomp
  let U (m : ℕ) : Set TelophaseBase := {y | 1 / ((m : ℝ) + 3) < (proj y : ℝ)}
  have hUo (m : ℕ) : IsOpen (U m) :=
    isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_proj)
  have hUcov : range a ⊆ ⋃ m : ℕ, U m := by
    rintro _ ⟨n, rfl⟩
    refine mem_iUnion.mpr ⟨n, ?_⟩
    change (1 : ℝ) / ((n : ℝ) + 3) < 1 / ((n : ℝ) + 2)
    exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
  obtain ⟨F, hFcov⟩ := hcomp.elim_finite_subcover U hUo hUcov
  let M : ℕ := F.sup id
  obtain ⟨m, hmF, hm⟩ := mem_iUnion₂.mp (hFcov ⟨M + 2, rfl⟩)
  have hle : (m : ℝ) ≤ (M : ℝ) := by exact_mod_cast Finset.le_sup (f := id) hmF
  change (1 : ℝ) / ((m : ℝ) + 3) < 1 / ((↑(M + 2) : ℝ) + 2) at hm
  have hge : (1 : ℝ) / ((↑(M + 2) : ℝ) + 2) ≤ 1 / ((m : ℝ) + 3) := by
    apply one_div_le_one_div_of_le (by positivity)
    push_cast; linarith
  exact hm.not_ge hge

/-- `HewittTelophase` is meagre (not of second category). -/
theorem isMeagre_univ : IsMeagre (univ : Set HewittTelophase) := by
  refine condensed_isMeagre_univ fun U hUo ⟨x, hxU⟩ ↦ ?_
  by_cases hx : x.toRaw ≠ RawPoint.base (origin false) ∧
      x.toRaw ≠ RawPoint.base (origin true) ∧ x.toRaw ≠ RawPoint.base anchorBase
  · let i := starEnum.symm ⟨x.toRaw, hx⟩
    refine ⟨i, ?_⟩
    have hi : (starAttach i).1 = x.toRaw := by
      dsimp only [starAttach, i]; rw [starEnum.apply_symm_apply]
    change Condensed.mk (starAttach i).1 ∈ U
    rw [hi]; exact hxU
  · have hbaseo : IsOpen (base starAttach ⁻¹' U) := hUo.preimage continuous_base
    have hex : ∃ t : Ioc (0 : ℝ) 1, t ≠ onePt ∧ base starAttach (pos t) ∈ U := by
      push Not at hx
      by_cases h1 : x.toRaw = RawPoint.base (origin false)
      · have hbU : origin false ∈ base starAttach ⁻¹' U := by
          have : x = base starAttach (origin false) := Condensed.ext h1
          change base starAttach (origin false) ∈ U
          exact this ▸ hxU
        obtain ⟨ε, hε, hball⟩ := (TelophaseBase.isOpen_iff.mp hbaseo).1 false hbU
        let d : ℝ := min (ε / 2) (1 / 2)
        have hd : 0 < d := lt_min (half_pos hε) (by norm_num)
        have hd_le : d ≤ 1 / 2 := min_le_right _ _
        let t : Ioc (0 : ℝ) 1 := ⟨d, hd, by linarith⟩
        refine ⟨t, fun hEq ↦ by
            have := congrArg Subtype.val hEq; dsimp [t, onePt] at this; linarith,
          hball (pos t) ((min_le_left _ _).trans_lt (half_lt_self hε)) (fun h ↦ by cases h)⟩
      · by_cases h2 : x.toRaw = RawPoint.base (origin true)
        · have hbU : origin true ∈ base starAttach ⁻¹' U := by
            have : x = base starAttach (origin true) := Condensed.ext h2
            change base starAttach (origin true) ∈ U
            exact this ▸ hxU
          obtain ⟨ε, hε, hball⟩ := (TelophaseBase.isOpen_iff.mp hbaseo).1 true hbU
          let d : ℝ := min (ε / 2) (1 / 2)
          have hd : 0 < d := lt_min (half_pos hε) (by norm_num)
          have hd_le : d ≤ 1 / 2 := min_le_right _ _
          let t : Ioc (0 : ℝ) 1 := ⟨d, hd, by linarith⟩
          refine ⟨t, fun hEq ↦ by
              have := congrArg Subtype.val hEq; dsimp [t, onePt] at this; linarith,
            hball (pos t) ((min_le_left _ _).trans_lt (half_lt_self hε)) (fun h ↦ by cases h)⟩
        · have h3 : x.toRaw = RawPoint.base anchorBase := hx h1 h2
          have hancU : anchorBase ∈ base starAttach ⁻¹' U := by
            have : x = base starAttach anchorBase := Condensed.ext h3
            change base starAttach anchorBase ∈ U
            exact this ▸ hxU
          obtain ⟨ε, hε, hball⟩ := (TelophaseBase.isOpen_iff.mp hbaseo).2 onePt hancU
          let d : ℝ := min (ε / 2) (1 / 2)
          have hd : 0 < d := lt_min (half_pos hε) (by norm_num)
          have hd_le : d ≤ 1 / 2 := min_le_right _ _
          let t : Ioc (0 : ℝ) 1 := ⟨1 - d, by linarith, by linarith⟩
          refine ⟨t, fun hEq ↦ by
              have := congrArg Subtype.val hEq; dsimp [t, onePt] at this; linarith,
            hball t ?_⟩
          dsimp [t, onePt]
          rw [show 1 - d - 1 = -d by ring, abs_neg, abs_of_pos hd]
          exact (min_le_left _ _).trans_lt (half_lt_self hε)
    obtain ⟨t, htne, htU⟩ := hex
    have hok : RawPoint.base (pos t) ≠ RawPoint.base (origin false) ∧
        RawPoint.base (pos t) ≠ RawPoint.base (origin true) ∧
        RawPoint.base (pos t) ≠ RawPoint.base anchorBase :=
      ⟨(fun h ↦ by cases h), (fun h ↦ by cases h), (fun h ↦ htne (by cases h; rfl))⟩
    let i := starEnum.symm ⟨RawPoint.base (pos t), hok⟩
    refine ⟨i, ?_⟩
    have hi : (starAttach i).1 = RawPoint.base (pos t) := by
      dsimp only [starAttach, i]; rw [starEnum.apply_symm_apply]
    change Condensed.mk (starAttach i).1 ∈ U
    rw [hi]; exact htU

/-- `HewittTelophase` does not satisfy the countable chain condition. -/
theorem not_ccc :
    ¬∀ S : Set (Set HewittTelophase),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  let U : Set TelophaseBase :=
    (fun t : Ioo (0 : ℝ) 1 ↦ pos ⟨t.val, t.property.1, t.property.2.le⟩) '' univ
  have hUnc : ¬U.Countable := by
    intro hc
    have hinj : Function.Injective
        (fun t : Ioo (0 : ℝ) 1 ↦ pos ⟨t.val, t.property.1, t.property.2.le⟩) := by
      intro s t h
      exact Subtype.ext (congrArg (fun w : TelophaseBase ↦ (proj w : ℝ)) h)
    have : (univ : Set (Ioo (0 : ℝ) 1)).Countable :=
      Set.countable_of_injective_of_countable_image hinj.injOn hc
    have hcard : #(Ioo (0 : ℝ) 1) ≤ ℵ₀ :=
      Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp this)
    rw [Cardinal.mk_Ioo_real zero_lt_one] at hcard
    exact Cardinal.aleph0_lt_continuum.not_ge hcard
  refine condensed_star_not_ccc (anchor := anchorBase) (fun _ ↦ rfl) hUnc fun b hb ↦ ?_
  obtain ⟨t, -, rfl⟩ := hb
  have hne : pos ⟨t.val, t.property.1, t.property.2.le⟩ ≠ anchorBase := fun h ↦ by
    have := congrArg (fun w : TelophaseBase ↦ (proj w : ℝ)) h
    dsimp [proj, anchorBase, onePt] at this
    exact t.property.2.ne this
  have hok :
      RawPoint.base (pos ⟨t.val, t.property.1, t.property.2.le⟩) ≠ RawPoint.base (origin false) ∧
      RawPoint.base (pos ⟨t.val, t.property.1, t.property.2.le⟩) ≠ RawPoint.base (origin true) ∧
      RawPoint.base (pos ⟨t.val, t.property.1, t.property.2.le⟩) ≠ RawPoint.base anchorBase :=
    ⟨(fun h ↦ by cases h), (fun h ↦ by cases h), (fun h ↦ hne (RawPoint.base.inj h))⟩
  refine ⟨hne, starEnum.symm ⟨RawPoint.base (pos ⟨t.val, t.property.1, t.property.2.le⟩), hok⟩, ?_⟩
  dsimp only [starAttach]; rw [starEnum.apply_symm_apply]

/-- `HewittTelophase` is not Fréchet–Urysohn. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace HewittTelophase := by
  have hbstar_ne : origin false ≠ anchorBase := fun h ↦ by cases h
  let seq : ℕ → TelophaseBase := fun n ↦
    pos ⟨1 / ((n : ℝ) + 2), by positivity,
      (one_div_le_one_div_of_le (by norm_num : (0 : ℝ) < 2) (by linarith)).trans (by norm_num)⟩
  have hseq_inj : Function.Injective seq := fun m n h ↦ by
    have h1 := congrArg (fun w : TelophaseBase ↦ (proj w : ℝ)) h
    dsimp [seq, proj] at h1
    have h2 := congrArg Inv.inv h1
    simp only [one_div, inv_inv] at h2
    exact_mod_cast (show (m : ℝ) = (n : ℝ) by linarith)
  have hseq_ne_anc (n : ℕ) : seq n ≠ anchorBase := fun h ↦ by
    have h1 := congrArg (fun w : TelophaseBase ↦ (proj w : ℝ)) h
    dsimp [seq, proj, anchorBase, onePt] at h1
    have : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / 2 :=
      one_div_le_one_div_of_le (by norm_num) (by linarith)
    linarith
  have hseq_ne_star (n : ℕ) : seq n ≠ origin false := fun h ↦ by cases h
  have hseq_lim : Tendsto seq atTop (𝓝 (origin false)) := by
    rw [tendsto_nhds]
    intro U hUo hbU
    obtain ⟨ε, hε, hball⟩ := (TelophaseBase.isOpen_iff.mp hUo).1 false hbU
    obtain ⟨N, hN⟩ := exists_nat_gt (1 / ε)
    filter_upwards [eventually_ge_atTop N] with n hn
    apply hball (seq n)
    · change (1 : ℝ) / ((n : ℝ) + 2) < ε
      rw [div_lt_iff₀ (by positivity)]
      have hn' : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
      have h1 := (div_lt_iff₀ hε).mp (hN.trans (by linarith : (N : ℝ) < (n : ℝ) + 2))
      linarith
    · intro h; cases h
  let idx : ℕ → TelophaseBase ⊕ ℝ := fun n ↦
    starEnum.symm ⟨RawPoint.base (seq n),
      ⟨(fun h ↦ by cases h), (fun h ↦ by cases h),
       (fun h ↦ hseq_ne_anc n (RawPoint.base.inj h))⟩⟩
  refine condensed_star_not_frechetUrysohnSpace (anchor := anchorBase) (bstar := origin false)
    (fun _ ↦ rfl) hbstar_ne seq hseq_inj hseq_ne_star hseq_lim idx fun n ↦ ?_
  dsimp only [starAttach, idx]; rw [starEnum.apply_symm_apply]

/-- `HewittTelophase` is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace HewittTelophase := by
  intro hSR
  let U : Set HewittTelophase := {base starAttach (origin true)}ᶜ
  have hUo : IsOpen U := isClosed_singleton.isOpen_compl
  have hmemU : base starAttach (origin false) ∈ U := fun h ↦ by
    have := base_injective h; cases this
  obtain ⟨V, hVreg, hmemV, hVU⟩ :=
    hSR.isTopologicalBasis.isOpen_iff.mp hUo (base starAttach (origin false)) hmemU
  have hVo : IsOpen V := hSR.isTopologicalBasis.isOpen hVreg
  have hbaseV : IsOpen (base starAttach ⁻¹' V) := hVo.preimage continuous_base
  obtain ⟨ε, hε, hball⟩ := (TelophaseBase.isOpen_iff.mp hbaseV).1 false hmemV
  -- `V' = insert (base starAttach (origin true)) V` is open and contained in `closure V`!
  let V' : Set HewittTelophase := insert (base starAttach (origin true)) V
  have hV'o : IsOpen V' := by
    refine isOpen_iff.mpr ⟨?_, fun i ↦ ?_⟩
    · refine TelophaseBase.isOpen_iff.mpr ⟨fun b hb ↦ ?_, fun t ht ↦ ?_⟩
      · cases b with
        | false =>
          rcases hb with h | h
          · exact (by cases base_injective h : False).elim
          · obtain ⟨δ, hδ, hd⟩ := (TelophaseBase.isOpen_iff.mp hbaseV).1 false h
            exact ⟨δ, hδ, fun y hy hne ↦ Or.inr (hd y hy hne)⟩
        | true =>
          refine ⟨ε, hε, fun y hy hne ↦ ?_⟩
          cases y with
          | origin c =>
            cases c with
            | false => exact (hne rfl).elim
            | true => exact Or.inl rfl
          | pos t => exact Or.inr (hball (pos t) hy (fun h ↦ by cases h))
      · rcases ht with h | h
        · exact (by cases base_injective h : False).elim
        · obtain ⟨δ, hδ, hd⟩ := (TelophaseBase.isOpen_iff.mp hbaseV).2 t h
          exact ⟨δ, hδ, fun s hs ↦ Or.inr (hd s hs)⟩
    · have hpre : copy starAttach i ⁻¹' V' = copy starAttach i ⁻¹' V := by
        ext p
        simp only [V', mem_preimage, mem_insert_iff, or_iff_right_iff_imp]
        intro hEq
        cases p with
        | neg =>
          have hraw := congrArg Condensed.toRaw hEq
          change RawPoint.base anchorBase = RawPoint.base (origin true) at hraw
          cases hraw
        | pos =>
          have hraw := congrArg Condensed.toRaw hEq
          have hne := (starEnum i).property.2.1
          exact (hne hraw).elim
        | point k y =>
          have hraw := congrArg Condensed.toRaw hEq
          cases hraw
      rw [hpre]; exact hVo.preimage (continuous_copy i)
  have hV'sub : V' ⊆ closure V := by
    rintro x (rfl | hxV)
    · rw [mem_closure_iff]
      intro W hWo hW
      obtain ⟨δ, hδ, hd⟩ := (TelophaseBase.isOpen_iff.mp (hWo.preimage continuous_base)).1 true hW
      let d : ℝ := min (min (ε / 2) (δ / 2)) (1 / 2)
      have hdpos : 0 < d := lt_min (lt_min (half_pos hε) (half_pos hδ)) (by norm_num)
      have hdle : d ≤ 1 / 2 := min_le_right _ _
      let t : Ioc (0 : ℝ) 1 := ⟨d, hdpos, by linarith⟩
      exact ⟨base starAttach (pos t),
        hd (pos t) (((min_le_left _ _).trans (min_le_right _ _)).trans_lt (half_lt_self hδ))
          (fun h ↦ by cases h),
        hball (pos t) (((min_le_left _ _).trans (min_le_left _ _)).trans_lt (half_lt_self hε))
          (fun h ↦ by cases h)⟩
    · exact subset_closure hxV
  have htr : base starAttach (origin true) ∈ interior (closure V) :=
    interior_maximal hV'sub hV'o (mem_insert _ _)
  rw [hVreg] at htr
  exact hVU htr rfl

end HewittTelophase

end TopologyByExample
