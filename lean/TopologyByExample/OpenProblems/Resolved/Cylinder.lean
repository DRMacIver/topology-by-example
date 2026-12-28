/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.NbhdExtensor
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.MetricSpace.HausdorffDistance
import Mathlib.Tactic

/-!
# Mapping cylinders and absolute extensors

Let `q : P → S` be a map of compact metrizable spaces, where `S` is an absolute extensor for
metrizable spaces and `P` is a neighbourhood extensor. We construct the mapping cylinder of `q` and
show that a map of a closed set to the cylinder extends to the whole space in such a way that the
projection of the extension to `S` is as close as desired to a given extension of the projection.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Resolved.CellLikeAnr

open NbhdExtensor

/-- Maps from closed subsets of metrizable spaces extend to the whole space. -/
def AbsExt (K : Type) [TopologicalSpace K] : Prop :=
  ∀ (Z : Type) [TopologicalSpace Z] [MetrizableSpace Z] (A : Set Z) (f : Z → K), IsClosed A →
    ContinuousOn f A → ∃ g : Z → K, Continuous g ∧ EqOn g f A

/-- The extension property for the relatively closed subsets of a set. -/
theorem AbsExt.exists_on {K : Type} [TopologicalSpace K] (h : AbsExt K)
    {Z : Type} [TopologicalSpace Z] [MetrizableSpace Z] {A O : Set Z} {f : Z → K} (hA : IsClosed A)
    (hf : ContinuousOn f (A ∩ O)) :
    ∃ g : Z → K, ContinuousOn g O ∧ EqOn g f (A ∩ O) := by
  classical
  obtain ⟨g, hg, hgf⟩ := h O (Subtype.val ⁻¹' A) (fun z ↦ f z)
    (hA.preimage continuous_subtypeVal)
    (hf.comp continuous_subtypeVal.continuousOn fun z hz ↦ ⟨hz, z.property⟩)
  refine ⟨fun z ↦ if hz : z ∈ O then g ⟨z, hz⟩ else f z, ?_, fun z hz ↦ ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    refine hg.congr fun z ↦ ?_
    change _ = dite _ _ _
    rw [dite_eq_left z.property]
  · change dite _ _ _ = _
    rw [dite_eq_left hz.2]
    exact hgf (x := ⟨z, hz.2⟩) hz.1

/-- The data of a mapping cylinder `T` of the map `q : P → S`. -/
structure Cyl {P S : Type} [TopologicalSpace P] [TopologicalSpace S] (q : P → S) (T : Type)
    [TopologicalSpace T] where
  /-- The projection to the base. -/
  proj : T → S
  /-- The inclusion of the base. -/
  base : S → T
  /-- The height. -/
  height : T → I
  /-- The segments of the cylinder. -/
  seg : P × I → T
  /-- The coordinate in the top. -/
  top : T → P
  continuous_proj : Continuous proj
  continuous_base : Continuous base
  continuous_height : Continuous height
  continuous_seg : Continuous seg
  continuousOn_top : ContinuousOn top {x | height x ≠ 0}
  proj_base : ∀ s, proj (base s) = s
  height_base : ∀ s, height (base s) = 0
  base_proj : ∀ x, height x = 0 → base (proj x) = x
  proj_seg : ∀ y, proj (seg y) = q y.1
  height_seg : ∀ y, height (seg y) = y.2
  seg_top : ∀ x, height x ≠ 0 → seg (top x, height x) = x
  top_seg : ∀ y, y.2 ≠ 0 → top (seg y) = y.1

/-- Every map of compact metrizable spaces has a compact metrizable mapping cylinder. -/
theorem exists_cyl {P S : Type} [TopologicalSpace P] [CompactSpace P] [MetrizableSpace P]
    [Nonempty P] [TopologicalSpace S] [CompactSpace S] [MetrizableSpace S] {q : P → S}
    (hq : Continuous q) :
    ∃ (T : Type) (_ : TopologicalSpace T), CompactSpace T ∧ MetrizableSpace T ∧
      Nonempty (Cyl q T) := by
  classical
  obtain ⟨e, he⟩ := exists_embedding_l_infty P
  let E := BoundedContinuousFunction ℕ ℝ
  let b : S → S × E × I := fun s ↦ (s, 0, 0)
  let c : P × I → S × E × I := fun y ↦ (q y.1, (y.2 : ℝ) • e y.1, y.2)
  have hb : Continuous b := by fun_prop
  have hc : Continuous c := by
    have := he.continuous
    fun_prop
  let T : Set (S × E × I) := range b ∪ range c
  have hT : IsCompact T := (isCompact_range hb).union (isCompact_range hc)
  have hT0 : ∀ x ∈ T, x.2.2 = 0 → b x.1 = x := by
    rintro _ (⟨s, rfl⟩ | ⟨⟨y, r⟩, rfl⟩) h
    · rfl
    · have h' : r = 0 := h
      simp [b, c, h']
  have hT1 : ∀ x ∈ T, x.2.2 ≠ 0 → ∃ y, c (y, x.2.2) = x := by
    rintro _ (⟨s, rfl⟩ | ⟨⟨y, r⟩, rfl⟩) h
    · exact absurd rfl h
    · exact ⟨y, rfl⟩
  let π : T → P := fun x ↦ if h : x.val.2.2 ≠ 0 then (hT1 x x.property h).choose else
    Classical.arbitrary P
  have hπ : ∀ x : T, x.val.2.2 ≠ 0 → c (π x, x.val.2.2) = x := fun x h ↦ by
    have h' : π x = (hT1 x x.property h).choose := dite_eq_left h
    rw [h']
    exact (hT1 x x.property h).choose_spec
  refine ⟨T, inferInstance, isCompact_iff_compactSpace.1 hT, inferInstance, ⟨{
    proj := fun x ↦ x.val.1
    base := fun s ↦ ⟨b s, .inl ⟨s, rfl⟩⟩
    height := fun x ↦ x.val.2.2
    seg := fun y ↦ ⟨c y, .inr ⟨y, rfl⟩⟩
    top := π
    continuous_proj := by fun_prop
    continuous_base := by fun_prop
    continuous_height := by fun_prop
    continuous_seg := by fun_prop
    continuousOn_top := ?_
    proj_base := fun _ ↦ rfl
    height_base := fun _ ↦ rfl
    base_proj := fun x h ↦ Subtype.ext (hT0 x x.property h)
    proj_seg := fun _ ↦ rfl
    height_seg := fun _ ↦ rfl
    seg_top := fun x h ↦ Subtype.ext (hπ x h)
    top_seg := fun y h ↦ ?_ }⟩⟩
  swap
  · have h1 := congrArg (fun z ↦ z.2.1) (hπ ⟨c y, .inr ⟨y, rfl⟩⟩ h)
    exact he.injective (smul_right_injective _ (fun h' ↦ h (Subtype.ext h')) h1)
  rw [he.isInducing.continuousOn_iff]
  have hr : Continuous fun x : T ↦ ((x.val.2.2 : I) : ℝ) := by fun_prop
  have hv : Continuous fun x : T ↦ x.val.2.1 := by fun_prop
  have hne : ∀ x : T, x.val.2.2 ≠ 0 → ((x.val.2.2 : I) : ℝ) ≠ 0 := fun x h h' ↦ h (Subtype.ext h')
  refine ((hr.continuousOn.inv₀ hne).smul hv.continuousOn).congr fun x hx ↦ ?_
  have h2 : ((x.val.2.2 : I) : ℝ) • e (π x) = x.val.2.1 := congrArg (fun z ↦ z.2.1) (hπ x hx)
  change e (π x) = ((x.val.2.2 : I) : ℝ)⁻¹ • x.val.2.1
  rw [← h2, smul_smul, inv_mul_cancel₀ (hne x hx), one_smul]

/-- The points whose whole segment lies in an open set form an open set. -/
theorem isOpen_forall_unitInterval {Z : Type} [TopologicalSpace Z] {Ω : Set (Z × I)}
    (hΩ : IsOpen Ω) : IsOpen {z | ∀ t : I, (z, t) ∈ Ω} := by
  have h := isClosedMap_fst_of_compactSpace (X := Z) (Y := I) _ hΩ.isClosed_compl
  convert h.isOpen_compl using 1
  ext z
  simp

/-- An open set is the set where some continuous nonnegative function is positive. -/
theorem exists_pos_iff {Z : Type} [TopologicalSpace Z] [MetrizableSpace Z] {U : Set Z}
    (hU : IsOpen U) : ∃ κ : Z → ℝ, Continuous κ ∧ (∀ z, 0 ≤ κ z) ∧ ∀ z, 0 < κ z ↔ z ∈ U := by
  let _ : MetricSpace Z := metrizableSpaceMetric Z
  rcases eq_empty_or_nonempty Uᶜ with h | h
  · refine ⟨fun _ ↦ 1, continuous_const, fun _ ↦ zero_le_one, fun z ↦ ?_⟩
    simpa using by_contra fun hz ↦ h.subset hz
  · refine ⟨fun z ↦ Metric.infDist z Uᶜ, Metric.continuous_infDist_pt _,
      fun z ↦ Metric.infDist_nonneg, fun z ↦ ?_⟩
    rw [← hU.isClosed_compl.notMem_iff_infDist_pos h, notMem_compl_iff]

/-- Gluing two maps along closed sets, relative to another set. -/
theorem continuousOn_union_inter {Z Y : Type} [TopologicalSpace Z] [TopologicalSpace Y]
    {f : Z → Y} {B₀ B₁ O : Set Z} (h₀ : ContinuousOn f (B₀ ∩ O)) (h₁ : ContinuousOn f (B₁ ∩ O))
    (hB₀ : IsClosed B₀) (hB₁ : IsClosed B₁) : ContinuousOn f ((B₀ ∪ B₁) ∩ O) := by
  rw [union_inter_distrib_right]
  have key : ∀ B : Set Z, IsClosed B → ContinuousOn f (B ∩ O) → ∀ x ∈ O,
      ContinuousWithinAt f (B ∩ O) x := by
    intro B hB hf x hx
    by_cases hxB : x ∈ B
    · exact hf x ⟨hxB, hx⟩
    · refine continuousWithinAt_of_notMem_closure fun h ↦ hxB ?_
      exact closure_minimal inter_subset_left hB h
  intro x hx
  have hxO : x ∈ O := hx.elim And.right And.right
  exact (key B₀ hB₀ h₀ x hxO).union (key B₁ hB₁ h₁ x hxO)

/-- Two maps to an absolute extensor which agree on a closed set are homotopic relative to it. -/
theorem AbsExt.exists_homotopy {S : Type} [TopologicalSpace S] (hS : AbsExt S) {M : Type}
    [TopologicalSpace M] [MetrizableSpace M] {A U : Set M} (hA : IsClosed A) {k₀ k₁ : M → S}
    (hk₀ : ContinuousOn k₀ U) (hk₁ : ContinuousOn k₁ U) (hk : ∀ x ∈ A, x ∈ U → k₁ x = k₀ x) :
    ∃ h : M × I → S, ContinuousOn h (U ×ˢ univ) ∧ (∀ x ∈ U, h (x, 0) = k₀ x) ∧
      (∀ x ∈ U, h (x, 1) = k₁ x) ∧ ∀ x ∈ A, x ∈ U → ∀ t, h (x, t) = k₀ x := by
  classical
  let B₀ : Set (M × I) := {z | z.1 ∈ A ∨ z.2 = 0}
  let B₁ : Set (M × I) := {z | z.2 = 1}
  have hB₀ : IsClosed B₀ := (hA.preimage continuous_fst).union
    (isClosed_singleton.preimage continuous_snd)
  have hB₁ : IsClosed B₁ := isClosed_singleton.preimage continuous_snd
  let f : M × I → S := fun z ↦ if z.2 = 1 then k₁ z.1 else k₀ z.1
  have hf0 : ∀ z ∈ B₀, z.1 ∈ U → f z = k₀ z.1 := by
    rintro z (h | h) hz
    · change ite _ _ _ = k₀ z.1
      split_ifs
      exacts [hk _ h hz, rfl]
    · have h' : z.2 ≠ 1 := by
        rw [h]
        exact zero_ne_one
      exact ite_eq_right h'
  have hf1 : ∀ z ∈ B₁, f z = k₁ z.1 := fun z hz ↦ ite_eq_left hz
  obtain ⟨h, hh, hhf⟩ := hS.exists_on (O := U ×ˢ univ) (f := f) (hB₀.union hB₁)
    (continuousOn_union_inter
      ((hk₀.comp continuousOn_fst fun z (hz : z ∈ B₀ ∩ U ×ˢ univ) ↦ hz.2.1).congr
        fun z hz ↦ hf0 z hz.1 hz.2.1)
      ((hk₁.comp continuousOn_fst fun z (hz : z ∈ B₁ ∩ U ×ˢ univ) ↦ hz.2.1).congr
        fun z hz ↦ hf1 z hz.1) hB₀ hB₁)
  exact ⟨h, hh, fun x hx ↦ (hhf ⟨.inl (.inr rfl), hx, trivial⟩).trans (hf0 _ (.inr rfl) hx),
    fun x hx ↦ (hhf ⟨.inr rfl, hx, trivial⟩).trans (hf1 _ rfl), fun x hxA hx t ↦
    (hhf ⟨.inl (.inl hxA), hx, trivial⟩).trans (hf0 (x, t) (.inl hxA) hx)⟩

namespace Cyl

variable {P S T : Type} [TopologicalSpace P] [TopologicalSpace S] [TopologicalSpace T] {q : P → S}

/-- Convergence to a point of the base. -/
theorem tendsto_base (C : Cyl q T) [CompactSpace T] [T2Space S] {ι : Type} {l : Filter ι}
    {u : ι → T} {s : S} (h1 : Tendsto (fun i ↦ C.proj (u i)) l (𝓝 s))
    (h2 : Tendsto (fun i ↦ C.height (u i)) l (𝓝 0)) : Tendsto u l (𝓝 (C.base s)) := by
  refine tendsto_nhds.2 fun O hO hs ↦ ?_
  have hc : Continuous fun x ↦ (C.proj x, C.height x) :=
    C.continuous_proj.prodMk C.continuous_height
  have hcl := hc.isClosedMap _ hO.isClosed_compl
  have hmem : (s, (0 : I)) ∈ ((fun x ↦ (C.proj x, C.height x)) '' Oᶜ)ᶜ := by
    rintro ⟨x, hx, hxs⟩
    have h3 : C.proj x = s := congrArg Prod.fst hxs
    refine hx ?_
    rw [← C.base_proj x (congrArg Prod.snd hxs), h3]
    exact hs
  filter_upwards [(h1.prodMk_nhds h2).eventually (hcl.isOpen_compl.mem_nhds hmem)] with i hi
  exact by_contra fun h ↦ hi ⟨u i, h, rfl⟩

/-- Extension of a map to the cylinder with control of the projection to the base. -/
theorem soft (C : Cyl q T) [CompactSpace T] [MetrizableSpace S] [Nonempty P] (hq : Continuous q)
    (hP : NbhdExt P) (hS : AbsExt S) {M : Type} [TopologicalSpace M] [MetrizableSpace M] {A : Set M}
    (hA : IsClosed A) {g : M → T} (hg : ContinuousOn g A) {G₀ : M → S} (hG₀ : Continuous G₀)
    (hgG : ∀ a ∈ A, G₀ a = C.proj (g a)) {W : Set (S × S)} (hW : IsOpen W)
    (hWd : ∀ s, (s, s) ∈ W) :
    ∃ G : M → T, Continuous G ∧ EqOn G g A ∧ ∀ x, (G₀ x, C.proj (G x)) ∈ W := by
  classical
  let _ : MetricSpace S := metrizableSpaceMetric S
  -- the extension of the height and of the coordinate in the top
  obtain ⟨l₀, hl₀, hlg⟩ := exists_interval_extension hA (t := fun x ↦ C.height (g x))
    (C.continuous_height.comp_continuousOn hg)
  have hO : IsOpen {x | l₀ x ≠ 0} := isOpen_ne.preimage hl₀
  obtain ⟨U, y, hU, hUO, hAU, hy, hyg⟩ := hP.exists_of_isOpen (f := fun x ↦ C.top (g x)) hA hO
    (C.continuousOn_top.comp (hg.mono inter_subset_left) fun x hx ↦ by
      change C.height (g x) ≠ 0
      exact (hlg hx.1).symm.trans_ne hx.2)
  have hyU : ∀ x ∈ U, ContinuousAt y x := fun x hx ↦ hy.continuousAt (hU.mem_nhds hx)
  obtain ⟨κ, hκ, hκ0, hκU⟩ := exists_pos_iff hU
  obtain ⟨w', hw', hw0', hwA'⟩ := exists_pos_iff hA.isOpen_compl
  let w : M → ℝ := fun x ↦ min (w' x) (1 / 2)
  have hw : Continuous w := hw'.min continuous_const
  have hw1 : ∀ x, w x ≤ 1 / 2 := fun x ↦ min_le_right _ _
  have hwA : ∀ x, x ∉ A → 0 < w x := fun x hx ↦ lt_min ((hwA' x).2 hx) (by norm_num)
  have hwA0 : ∀ x ∈ A, w x = 0 := fun x hx ↦ le_antisymm
    ((min_le_left _ _).trans (not_lt.1 fun h ↦ (hwA' x).1 h hx)) (le_min (hw0' x) (by norm_num))
  -- the homotopy between the two maps to the base
  have hAq : ∀ x ∈ A, x ∈ U → q (y x) = G₀ x := fun x hx hxU ↦ by
    have h1 : C.height (g x) ≠ 0 := (hlg hx).symm.trans_ne (hUO hxU)
    rw [hgG x hx, hyg ⟨hx, hUO hxU⟩]
    conv_rhs => rw [← C.seg_top (g x) h1, C.proj_seg]
  have hUI : IsOpen (U ×ˢ (univ : Set I)) := hU.prod isOpen_univ
  obtain ⟨h, hh, hh0, hh1, hhA⟩ := hS.exists_homotopy (k₁ := fun x ↦ q (y x)) hA
    hG₀.continuousOn (hq.comp_continuousOn hy) hAq
  have hhc : ∀ x ∈ U, ∀ t, ContinuousAt h (x, t) := fun x hx t ↦
    hh.continuousAt (hUI.mem_nhds ⟨hx, trivial⟩)
  -- the points where the homotopy is small
  let Ω : Set (M × I) := (U ×ˢ univ) ∩
    {z | (G₀ z.1, h z) ∈ W ∧ dist (h z) (G₀ z.1) < κ z.1}
  have hΩ : IsOpen Ω := by
    have h2 := (hG₀.comp continuous_fst).continuousOn (s := U ×ˢ (univ : Set I))
    have h3 : ContinuousOn (fun z : M × I ↦ κ z.1 - dist (h z) (G₀ z.1)) (U ×ˢ univ) :=
      (hκ.comp continuous_fst).continuousOn.sub (continuous_dist.comp_continuousOn (hh.prodMk h2))
    have h4 : Ω = (U ×ˢ univ) ∩
        (fun z : M × I ↦ ((G₀ z.1, h z), κ z.1 - dist (h z) (G₀ z.1))) ⁻¹' (W ×ˢ Ioi 0) := by
      ext z
      exact and_congr_right fun _ ↦ and_congr_right fun _ ↦ sub_pos.symm
    rw [h4]
    exact ((h2.prodMk hh).prodMk h3).isOpen_inter_preimage hUI (hW.prod isOpen_Ioi)
  let V : Set M := {x | ∀ t : I, (x, t) ∈ Ω}
  have hV : IsOpen V := isOpen_forall_unitInterval hΩ
  have hVU : V ⊆ U := fun x hx ↦ (hx 0).1.1
  have hAV : ∀ x ∈ A, l₀ x ≠ 0 → x ∈ V := fun x hx hl t ↦ by
    have hxU : x ∈ U := hAU ⟨hx, hl⟩
    refine ⟨⟨hxU, trivial⟩, ?_, ?_⟩
    · change (G₀ x, h (x, t)) ∈ W
      rw [hhA x hx hxU]
      exact hWd _
    · change dist (h (x, t)) (G₀ x) < κ x
      rw [hhA x hx hxU, dist_self]
      exact (hκU x).2 hxU
  -- the height of the extension
  obtain ⟨l, hl, hlt⟩ := exists_interval_extension (hA.union hV.isClosed_compl)
    (t := fun x ↦ if x ∈ A then l₀ x else 0) (by
      refine (hl₀.continuousOn.congr fun x hx ↦ ite_eq_left hx).union_of_isClosed
        (continuousOn_const (c := (0 : I)).congr fun x hx ↦ ?_) hA hV.isClosed_compl
      split_ifs with h
      · exact by_contra fun h' ↦ hx (hAV x h h')
      · rfl)
  have hlA : ∀ x ∈ A, l x = l₀ x := fun x hx ↦ (hlt (.inl hx)).trans (ite_eq_left hx)
  have hlV : ∀ x, l x ≠ 0 → x ∈ V := fun x hx ↦ by_contra fun h ↦ hx <| by
    refine (hlt (.inr h)).trans ?_
    change ite _ _ _ = _
    split_ifs with h1
    · exact by_contra fun h' ↦ h (hAV x h1 h')
    · rfl
  let θ : M → I := fun x ↦ projIcc 0 1 zero_le_one ((l x : ℝ) / w x)
  let r : M → I := fun x ↦ projIcc 0 1 zero_le_one (((l x : ℝ) - w x) / (1 - w x))
  have hlc : Continuous fun x ↦ (l x : ℝ) := continuous_subtypeVal.comp hl
  have hr : Continuous r := continuous_projIcc.comp ((hlc.sub hw).div (continuous_const.sub hw)
    fun x ↦ by linarith [hw1 x])
  have hθ : ∀ x, w x ≠ 0 → ContinuousAt θ x := fun x hx ↦
    continuous_projIcc.continuousAt.comp (hlc.continuousAt.div hw.continuousAt hx)
  let F₁ : M → T := fun x ↦ C.base (h (x, θ x))
  let F₂ : M → T := fun x ↦ C.seg (y x, r x)
  let G : M → T := fun x ↦ if l x ≠ 0 then if (l x : ℝ) ≤ w x then F₁ x else F₂ x
    else C.base (G₀ x)
  have hF₁ : ∀ x ∈ U, w x ≠ 0 → ContinuousAt F₁ x := fun x hx hwx ↦
    C.continuous_base.continuousAt.comp
      (ContinuousAt.comp (f := fun x ↦ (x, θ x)) (hhc x hx _) (continuousAt_id.prodMk (hθ x hwx)))
  have hF₂ : ∀ x ∈ U, ContinuousAt F₂ x := fun x hx ↦
    C.continuous_seg.continuousAt.comp ((hyU x hx).prodMk hr.continuousAt)
  refine ⟨G, continuous_iff_continuousAt.2 fun x₀ ↦ ?_, fun a ha ↦ ?_, fun x ↦ ?_⟩
  · by_cases hl0 : l x₀ = 0
    · have h1 : G x₀ = C.base (G₀ x₀) := ite_eq_right (not_not.2 hl0)
      have hlim : ∀ L : Filter M, L ≤ 𝓝 x₀ → Tendsto G₀ L (𝓝 (G₀ x₀)) := fun L hL ↦
        hG₀.continuousAt.tendsto.mono_left hL
      change Tendsto G (𝓝 x₀) (𝓝 (G x₀))
      rw [h1]
      refine Tendsto.if ?_ ((C.continuous_base.tendsto _).comp (hlim _ inf_le_left))
      by_cases hxU : x₀ ∈ U
      · have hxA : x₀ ∉ A := fun h ↦ hUO hxU ((hlA x₀ h).symm.trans hl0)
        have hwx := hwA x₀ hxA
        have h2 : F₁ x₀ = C.base (G₀ x₀) := by
          have h3 : θ x₀ = 0 := by
            simp only [θ, hl0, Icc.coe_zero, zero_div]
            exact projIcc_left _
          change C.base (h (x₀, θ x₀)) = _
          rw [h3, hh0 x₀ hxU]
        refine Tendsto.congr' ?_ (h2 ▸ (hF₁ x₀ hxU hwx.ne').tendsto.mono_left inf_le_left)
        have h4 : ∀ᶠ x in 𝓝 x₀, (l x : ℝ) < w x :=
          hlc.continuousAt.eventually_lt hw.continuousAt (by rw [hl0]; exact hwx)
        filter_upwards [h4.filter_mono inf_le_left] with x hx
        exact (ite_eq_left hx.le).symm
      · have hκ1 : κ x₀ = 0 := le_antisymm (not_lt.1 fun h ↦ hxU ((hκU x₀).1 h)) (hκ0 x₀)
        have key : ∀ t : M → I, Tendsto (fun x ↦ h (x, t x)) (𝓝 x₀ ⊓ 𝓟 {x | l x ≠ 0})
            (𝓝 (G₀ x₀)) := fun t ↦ by
          have h2 : Tendsto κ (𝓝 x₀ ⊓ 𝓟 {x | l x ≠ 0}) (𝓝 0) :=
            hκ1 ▸ hκ.continuousAt.tendsto.mono_left inf_le_left
          refine tendsto_of_tendsto_of_dist (hlim _ inf_le_left) ?_
          refine squeeze_zero' (Eventually.of_forall fun x ↦ dist_nonneg) ?_ h2
          filter_upwards [mem_inf_of_right (mem_principal_self _)] with x hx
          rw [dist_comm]
          exact (hlV x hx (t x)).2.2.le
        refine Tendsto.if' ((C.continuous_base.tendsto _).comp (key θ)) (C.tendsto_base ?_ ?_)
        · refine (key fun _ ↦ 1).congr' ?_
          filter_upwards [mem_inf_of_right (mem_principal_self _)] with x hx
          change _ = C.proj (C.seg _)
          rw [C.proj_seg]
          exact hh1 x (hVU (hlV x hx))
        · have h2 : r x₀ = 0 := by
            refine projIcc_of_le_left _ (div_nonpos_of_nonpos_of_nonneg ?_ ?_)
            · rw [hl0]
              have h3 : 0 ≤ w x₀ := le_min (hw0' x₀) (by norm_num)
              simpa using h3
            · linarith [hw1 x₀]
          simp only [F₂, C.height_seg]
          exact h2 ▸ hr.continuousAt.tendsto.mono_left inf_le_left
    · have hxU := hVU (hlV x₀ hl0)
      have hev : ∀ᶠ x in 𝓝 x₀, l x ≠ 0 := hl.continuousAt.eventually_ne hl0
      have hpos : 0 < (l x₀ : ℝ) := lt_of_le_of_ne (l x₀).property.1 fun h ↦
        hl0 (Subtype.ext h.symm)
      have hG : (fun x ↦ if (l x : ℝ) ≤ w x then F₁ x else F₂ x) =ᶠ[𝓝 x₀] G := by
        filter_upwards [hev] with x hx
        exact (ite_eq_left hx).symm
      refine ContinuousAt.congr ?_ hG
      rcases lt_trichotomy (l x₀ : ℝ) (w x₀) with hlt | heq | hgt
      · refine (hF₁ x₀ hxU (hpos.trans hlt).ne').congr ?_
        filter_upwards [hlc.continuousAt.eventually_lt hw.continuousAt hlt] with x hx
        exact (ite_eq_left hx.le).symm
      · have hw0 : w x₀ ≠ 0 := (heq ▸ hpos).ne'
        have h1 : F₁ x₀ = F₂ x₀ := by
          have h3 : θ x₀ = 1 := by
            simp only [θ, heq, div_self hw0]
            exact projIcc_right _
          have h4 : r x₀ = 0 := by
            simp only [r, heq, sub_self, zero_div]
            exact projIcc_left _
          change C.base (h (x₀, θ x₀)) = C.seg (y x₀, r x₀)
          rw [h3, h4, hh1 x₀ hxU, ← C.base_proj (C.seg (y x₀, 0)) (C.height_seg _), C.proj_seg]
        have h2 : (if (l x₀ : ℝ) ≤ w x₀ then F₁ x₀ else F₂ x₀) = F₁ x₀ := ite_eq_left heq.le
        change Tendsto _ _ (𝓝 (if (l x₀ : ℝ) ≤ w x₀ then F₁ x₀ else F₂ x₀))
        rw [h2]
        exact Tendsto.if' (hF₁ x₀ hxU hw0) (h1 ▸ (hF₂ x₀ hxU).tendsto)
      · refine (hF₂ x₀ hxU).congr ?_
        filter_upwards [hw.continuousAt.eventually_lt hlc.continuousAt hgt] with x hx
        exact (ite_eq_right (not_le.2 hx)).symm
  · by_cases hl0 : l a = 0
    · have h1 : G a = C.base (G₀ a) := ite_eq_right (not_not.2 hl0)
      rw [h1, hgG a ha]
      exact C.base_proj _ ((hlg ha).symm.trans ((hlA a ha).symm.trans hl0))
    · have hpos : 0 < (l a : ℝ) := lt_of_le_of_ne (l a).property.1 fun h ↦
        hl0 (Subtype.ext h.symm)
      have h1 : G a = F₂ a :=
        (ite_eq_left hl0).trans (ite_eq_right (by rw [hwA0 a ha]; exact not_le.2 hpos))
      have h2 : r a = C.height (g a) := by
        have h4 : l₀ a = C.height (g a) := hlg ha
        rw [← h4, ← hlA a ha]
        simp only [r, hwA0 a ha, sub_zero, div_one, projIcc_val]
      have h3 : l₀ a ≠ 0 := (hlA a ha).symm.trans_ne hl0
      rw [h1]
      change C.seg (y a, r a) = g a
      rw [h2, hyg ⟨ha, h3⟩]
      exact C.seg_top _ ((hlg ha).symm.trans_ne h3)
  · by_cases hl0 : l x = 0
    · have h1 : G x = C.base (G₀ x) := ite_eq_right (not_not.2 hl0)
      rw [h1, C.proj_base]
      exact hWd _
    · have hxV := hlV x hl0
      by_cases hlw : (l x : ℝ) ≤ w x
      · have h1 : G x = F₁ x := (ite_eq_left hl0).trans (ite_eq_left hlw)
        rw [h1]
        change (G₀ x, C.proj (C.base _)) ∈ W
        rw [C.proj_base]
        exact (hxV _).2.1
      · have h1 : G x = F₂ x := (ite_eq_left hl0).trans (ite_eq_right hlw)
        rw [h1]
        change (G₀ x, C.proj (C.seg _)) ∈ W
        rw [C.proj_seg, ← hh1 x (hVU hxV)]
        exact (hxV _).2.1

/-- The mapping cylinder of a map to an absolute extensor is an absolute extensor. -/
theorem absExt (C : Cyl q T) [CompactSpace T] [MetrizableSpace S] [Nonempty P] (hq : Continuous q)
    (hP : NbhdExt P) (hS : AbsExt S) : AbsExt T := by
  intro M _ _ A g hA hg
  obtain ⟨G₀, hG₀, h⟩ := hS M A (fun x ↦ C.proj (g x)) hA (C.continuous_proj.comp_continuousOn hg)
  obtain ⟨G, hG, hGg, -⟩ := C.soft hq hP hS hA hg hG₀ h isOpen_univ fun _ ↦ trivial
  exact ⟨G, hG, hGg⟩

end Cyl

end TopologyByExample.OpenProblems.Resolved.CellLikeAnr
