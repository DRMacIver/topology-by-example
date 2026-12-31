/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.Spaces.BaloghValues
public import TopologyByExample.Spaces.ScatteredRankCountableSets
public import TopologyByExample.Spaces.ScatterRealcompact
public import TopologyByExample.Theorems.Metacompactness

/-!
# Intervals attached to a common vertex

Let `D` be a completely normal space in which countable sets are closed. Join every point of `D`
to a common vertex by its own arm, a copy of the unit interval, and declare a set open when its
trace on the tips is open in `D` and its trace on every arm is open. The tips form a closed copy of
`D`, and the space is completely normal, and perfectly normal when `D` is. It has the fixed-point
property: every continuous map of an interval into `D` is constant, so a continuous self-map which
moves the vertex fixes a point on the arm through the image of the vertex.

Taking `D` to be Balogh's Dowker space answers TBE-OP-10302, and taking `D` to be the scattered
rank space answers TBE-OP-9489.

This file was written by Claude Sonnet 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology unitInterval
open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Resolved.TbeOp9489

/-- The vertex together with the points of the half-open arms. -/
def Arms (D : Type) : Type := Option (D × {t : I // t ≠ 0})

variable {D : Type}

/-- The common vertex. -/
def vertex : Arms D := (none : Option (D × {t : I // t ≠ 0}))

/-- The arm ending at `d`, parametrised by the unit interval. -/
noncomputable def arm (d : D) (t : I) : Arms D :=
  open Classical in if h : t = 0 then vertex else some (d, ⟨t, h⟩)

/-- The free end of the arm at `d`. -/
noncomputable def tip (d : D) : Arms D := arm d 1

private theorem arm_zero (d : D) : arm d 0 = vertex := dite_eq_left rfl

private theorem arm_of_ne (d : D) {t : I} (h : t ≠ 0) : arm d t = some (d, ⟨t, h⟩) :=
  dite_eq_right h

private theorem arm_ne_vertex (d : D) {t : I} (h : t ≠ 0) : arm d t ≠ vertex := by
  rw [arm_of_ne d h]
  exact Option.some_ne_none _

private theorem arm_eq_arm {d e : D} {s t : I} (hs : s ≠ 0) (h : arm d s = arm e t) :
    d = e ∧ s = t := by
  have ht : t ≠ 0 := by
    rintro rfl
    exact arm_ne_vertex d hs (h.trans (arm_zero e))
  rw [arm_of_ne d hs, arm_of_ne e ht] at h
  have h' := Option.some.inj h
  exact ⟨(Prod.ext_iff.1 h').1, Subtype.ext_iff.1 (Prod.ext_iff.1 h').2⟩

private theorem eq_vertex_or_arm (x : Arms D) : x = vertex ∨ ∃ d t, t ≠ 0 ∧ x = arm d t := by
  change Option (D × {t : I // t ≠ 0}) at x
  match x with
  | none => exact .inl rfl
  | some (d, ⟨t, ht⟩) => exact .inr ⟨d, t, ht, (arm_of_ne d ht).symm⟩

/-- The label of the arm carrying a point, with a default value at the vertex. -/
private def label (c : D) (x : Arms D) : D :=
  Option.elim (α := D × {t : I // t ≠ 0}) x c Prod.fst

/-- The position of a point on its arm. -/
private def height (x : Arms D) : ℝ :=
  Option.elim (α := D × {t : I // t ≠ 0}) x 0 fun p ↦ ((p.2 : I) : ℝ)

private theorem height_arm (d : D) (t : I) : height (arm d t) = t := by
  by_cases h : t = 0
  · subst h
    rw [arm_zero]
    rfl
  · rw [arm_of_ne d h]
    rfl

private theorem label_arm (c d : D) {t : I} (h : t ≠ 0) : label c (arm d t) = d := by
  rw [arm_of_ne d h]
  rfl

variable [TopologicalSpace D]

noncomputable instance : TopologicalSpace (Arms D) :=
  (⨆ d : D, TopologicalSpace.coinduced (arm d) inferInstance) ⊔
    TopologicalSpace.coinduced tip inferInstance

private theorem isOpen_arms {U : Set (Arms D)} :
    IsOpen U ↔ (∀ d, IsOpen (arm d ⁻¹' U)) ∧ IsOpen (tip ⁻¹' U) := by
  rw [show IsOpen U ↔ _ from isOpen_sup, isOpen_iSup_iff]
  rfl

private theorem isClosed_arms {F : Set (Arms D)} :
    IsClosed F ↔ (∀ d, IsClosed (arm d ⁻¹' F)) ∧ IsClosed (tip ⁻¹' F) := by
  simp only [← isOpen_compl_iff, isOpen_arms, preimage_compl]

private theorem continuous_arm (d : D) : Continuous (arm d) :=
  continuous_def.2 fun _ hU ↦ (isOpen_arms.1 hU).1 d

private theorem continuous_tip : Continuous (tip : D → Arms D) :=
  continuous_def.2 fun _ hU ↦ (isOpen_arms.1 hU).2

private theorem continuous_height : Continuous (height : Arms D → ℝ) := by
  refine continuous_def.2 fun U hU ↦ isOpen_arms.2 ⟨fun d ↦ ?_, ?_⟩
  · have : arm d ⁻¹' (height ⁻¹' U) = Subtype.val ⁻¹' U := by
      ext t
      simp only [mem_preimage, height_arm]
    rw [this]
    exact hU.preimage continuous_subtypeVal
  · have : (tip : D → Arms D) ⁻¹' (height ⁻¹' U) = {_d | (1 : ℝ) ∈ U} := by
      ext d
      simp only [mem_preimage, tip, height_arm, mem_ofPred_eq, Icc.coe_one]
    rw [this]
    exact isOpen_const

private theorem continuousOn_label (c : D) : ContinuousOn (label c) {vertex}ᶜ := by
  have ho : IsOpen ({vertex}ᶜ : Set (Arms D)) := by
    have : ({vertex}ᶜ : Set (Arms D)) = height ⁻¹' Ioi 0 := by
      ext x
      rcases eq_vertex_or_arm x with rfl | ⟨d, t, ht, rfl⟩
      · have h : height (vertex : Arms D) = 0 := rfl
        simp [h]
      · simp only [mem_compl_iff, mem_singleton_iff, arm_ne_vertex d ht, not_false_eq_true,
          mem_preimage, height_arm, mem_Ioi, true_iff]
        exact unitInterval.pos_iff_ne_zero.2 ht
    rw [this]
    exact isOpen_Ioi.preimage continuous_height
  rw [continuousOn_open_iff ho]
  intro U hU
  refine isOpen_arms.2 ⟨fun d ↦ ?_, ?_⟩
  · have : arm d ⁻¹' ({vertex}ᶜ ∩ label c ⁻¹' U) = {t : I | t ≠ 0} ∩ {_t | d ∈ U} := by
      ext t
      by_cases ht : t = 0
      · subst ht
        simp [arm_zero]
      · simp [arm_ne_vertex d ht, label_arm c d ht, ht]
    rw [this]
    exact isOpen_ne.inter isOpen_const
  · have : (tip : D → Arms D) ⁻¹' ({vertex}ᶜ ∩ label c ⁻¹' U) = U := by
      ext d
      simp [tip, arm_ne_vertex d one_ne_zero, label_arm c d one_ne_zero]
    rwa [this]

private theorem isClosedEmbedding_tip : IsClosedEmbedding (tip : D → Arms D) := by
  have hinj : Function.Injective (tip : D → Arms D) := fun d e h ↦
    (arm_eq_arm one_ne_zero h).1
  refine .of_continuous_injective_isClosedMap continuous_tip hinj fun C hC ↦
    isClosed_arms.2 ⟨fun d ↦ ?_, by rwa [preimage_image_eq _ hinj]⟩
  have : arm d ⁻¹' (tip '' C) = {t : I | t = 1} ∩ {_t | d ∈ C} := by
    ext t
    constructor
    · rintro ⟨e, he, h⟩
      obtain ⟨rfl, rfl⟩ := arm_eq_arm one_ne_zero h
      exact ⟨rfl, he⟩
    · rintro ⟨rfl, hd⟩
      exact ⟨d, hd, rfl⟩
  rw [this]
  exact isClosed_eq continuous_id continuous_const |>.inter isClosed_const

/-- A continuous map of a segment into a space with closed countable sets is constant. -/
private theorem eq_of_continuous [CountableSetsClosed D] {r : I} (g : Icc (0 : I) r → D)
    (hg : Continuous g) (x y : Icc (0 : I) r) : g x = g y := by
  have : PreconnectedSpace (Icc (0 : I) r) := Subtype.preconnectedSpace isPreconnected_Icc
  obtain ⟨s, hsc, hsd⟩ := TopologicalSpace.exists_countable_dense (Icc (0 : I) r)
  have hrange : (range g).Countable :=
    (hsc.image g).mono <| (hg.range_subset_closure_image_dense hsd).trans
      (CountableSetsClosed.out _ (hsc.image g)).closure_subset
  by_contra hne
  have h := isPreconnected_closed_iff.1 (isPreconnected_range hg) {g x} (range g \ {g x})
    (CountableSetsClosed.out _ (countable_singleton _))
    (CountableSetsClosed.out _ (hrange.mono sdiff_subset))
    (fun z hz ↦ (em (z = g x)).imp id fun h ↦ ⟨hz, h⟩)
    ⟨g x, mem_range_self x, rfl⟩
    ⟨g y, mem_range_self y, mem_range_self y, fun h ↦ hne h.symm⟩
  obtain ⟨z, -, hz, hz'⟩ := h
  exact hz'.2 hz

private theorem fixedPoint [CountableSetsClosed D] :
    TopologyByExample.FixedPointProperty (Arms D) := by
  refine ⟨fun f hf ↦ ?_⟩
  by_cases h0 : f vertex = vertex
  · exact ⟨vertex, h0⟩
  obtain ⟨d, s, hs, hds⟩ := (eq_vertex_or_arm (f vertex)).resolve_left h0
  let φ : I → ℝ := fun t ↦ height (f (arm d t)) - t
  have hφ : Continuous φ :=
    (continuous_height.comp (hf.comp (continuous_arm d))).sub continuous_subtypeVal
  have hφ0 : 0 < φ 0 := by
    simp only [φ, arm_zero, hds, height_arm, Icc.coe_zero, sub_zero]
    exact unitInterval.pos_iff_ne_zero.2 hs
  have hφ1 : φ 1 ≤ 0 := by
    have : height (f (arm d 1)) ≤ 1 := by
      rcases eq_vertex_or_arm (f (arm d 1)) with h | ⟨e, u, -, h⟩
      · rw [h]
        exact zero_le_one
      · rw [h, height_arm]
        exact unitInterval.le_one u
    simpa [φ] using this
  obtain ⟨r, hr, hmin⟩ := (isClosed_le hφ continuous_const).isCompact.exists_isLeast
    (⟨1, hφ1⟩ : {t | φ t ≤ 0}.Nonempty)
  have hr0 : φ r = 0 := by
    obtain ⟨u, hu, hu0⟩ := intermediate_value_Icc' ((unitInterval.nonneg' (t := r))) hφ.continuousOn
      ⟨hr, hφ0.le⟩
    rwa [le_antisymm hu.2 (hmin hu0.le)] at hu0
  have hrne : r ≠ 0 := by
    rintro rfl
    exact hφ0.ne' hr0
  have hpos : ∀ t ≤ r, f (arm d t) ≠ vertex := by
    intro t ht h
    have hφt : φ t = -t := by
      have hv : height (vertex : Arms D) = 0 := rfl
      simp only [φ, h, hv, zero_sub]
    have htr : t = r := le_antisymm ht (hmin (show φ t ≤ 0 by
      rw [hφt]
      exact neg_nonpos.2 t.property.1))
    rw [htr, hr0, zero_eq_neg] at hφt
    exact hrne (Subtype.ext hφt)
  have hg : Continuous fun t : Icc (0 : I) r ↦ label d (f (arm d t)) :=
    (continuousOn_label d).comp_continuous
      (hf.comp ((continuous_arm d).comp continuous_subtypeVal)) fun t ↦ hpos t t.property.2
  have hlab := eq_of_continuous _ hg ⟨r, (unitInterval.nonneg' (t := r)), le_rfl⟩
    ⟨0, le_rfl, (unitInterval.nonneg' (t := r))⟩
  have h00 : label d (f (arm d 0)) = d := by rw [arm_zero, hds, label_arm d d hs]
  dsimp only at hlab
  rw [h00] at hlab
  obtain ⟨e, u, hu, he⟩ := (eq_vertex_or_arm (f (arm d r))).resolve_left (hpos r le_rfl)
  rw [he, label_arm d e hu] at hlab
  have hur : u = r := by
    refine Subtype.ext (sub_eq_zero.1 ?_)
    simpa only [φ, he, height_arm] using hr0
  exact ⟨arm d r, by rw [he, hlab, hur]⟩

private theorem completelyNormal [CompletelyNormalSpace D] : CompletelyNormalSpace (Arms D) := by
  classical
  refine ⟨fun A B hAB hBA ↦ separatedNhds_iff_disjoint.1 ?_⟩
  have htip : ∀ S : Set (Arms D), closure (tip ⁻¹' S : Set D) ⊆ tip ⁻¹' closure S := fun S ↦
    continuous_tip.closure_preimage_subset S
  obtain ⟨U₀, V₀, hU₀, hV₀, hAU, hBV, hUV⟩ :=
    separatedNhds_iff_disjoint.2 <| CompletelyNormalSpace.completely_normal
      (s := (tip ⁻¹' A : Set D)) (t := tip ⁻¹' B) ((hAB.preimage tip).mono_left (htip A))
      ((hBA.preimage tip).mono_right (htip B))
  set U : Set D := U₀ \ tip ⁻¹' closure B with hUdef
  set V : Set D := V₀ \ tip ⁻¹' closure A with hVdef
  have hU : IsOpen U := hU₀.sdiff (isClosed_closure.preimage continuous_tip)
  have hV : IsOpen V := hV₀.sdiff (isClosed_closure.preimage continuous_tip)
  have hAU' : ∀ d, tip d ∈ A → d ∈ U := fun d hd ↦
    ⟨hAU hd, disjoint_left.1 hBA hd⟩
  have hBV' : ∀ d, tip d ∈ B → d ∈ V := fun d hd ↦
    ⟨hBV hd, fun h ↦ disjoint_left.1 hAB h hd⟩
  have hUV' : Disjoint U V := hUV.mono sdiff_subset sdiff_subset
  have harm : ∀ d, ∃ W W' : Set I, IsOpen W ∧ IsOpen W' ∧ Disjoint W W' ∧
      (0 ∈ W ↔ vertex ∈ A) ∧ (0 ∈ W' ↔ vertex ∈ B) ∧ (1 ∈ W ↔ d ∈ U) ∧ (1 ∈ W' ↔ d ∈ V) ∧
      arm d ⁻¹' A ⊆ W ∧ arm d ⁻¹' B ⊆ W' := by
    intro d
    set a : Set I := arm d ⁻¹' A with ha
    set b : Set I := arm d ⁻¹' B with hb
    set a' : Set I := a ∪ {t | t = 1 ∧ d ∈ U} with ha'
    set b' : Set I := b ∪ {t | t = 1 ∧ d ∈ V} with hb'
    have hcl : ∀ (S : Set (Arms D)), closure (arm d ⁻¹' S) ⊆ arm d ⁻¹' closure S := fun S ↦
      (continuous_arm d).closure_preimage_subset S
    have hend : ∀ (W : Set D), IsClosed {t : I | t = 1 ∧ d ∈ W} := fun W ↦
      (isClosed_eq continuous_id continuous_const).inter isClosed_const
    have h1 : Disjoint (closure a') b' := by
      rw [ha', closure_union, (hend U).closure_eq, hb']
      refine disjoint_left.2 ?_
      rintro t (ht | ⟨rfl, hdU⟩) (ht' | ⟨h1, hdV⟩)
      · exact disjoint_left.1 hAB (hcl A ht) ht'
      · subst h1
        exact hdV.2 (hcl A ht)
      · exact hdU.2 (subset_closure ht')
      · exact disjoint_left.1 hUV' hdU hdV
    have h2 : Disjoint a' (closure b') := by
      rw [hb', closure_union, (hend V).closure_eq, ha']
      refine disjoint_left.2 ?_
      rintro t (ht | ⟨rfl, hdU⟩) (ht' | ⟨h1, hdV⟩)
      · exact disjoint_left.1 hBA ht (hcl B ht')
      · subst h1
        exact hdV.2 (subset_closure ht)
      · exact hdU.2 (hcl B ht')
      · exact disjoint_left.1 hUV' hdU hdV
    obtain ⟨W, W', hW, hW', haW, hbW, hWW⟩ :=
      separatedNhds_iff_disjoint.2 <| CompletelyNormalSpace.completely_normal h1 h2
    have htrim : ∀ (S : Set (Arms D)) (T : Set D), (∀ d, tip d ∈ S → d ∈ T) →
        ∀ Z : Set I, IsOpen Z → arm d ⁻¹' S ∪ {t | t = 1 ∧ d ∈ T} ⊆ Z →
        ∃ Z' ⊆ Z, IsOpen Z' ∧ (0 ∈ Z' ↔ vertex ∈ S) ∧ (1 ∈ Z' ↔ d ∈ T) ∧ arm d ⁻¹' S ⊆ Z' := by
      intro S T hST Z hZ hSZ
      set E : Set I := {t | t = 0 ∧ vertex ∉ S} ∪ {t | t = 1 ∧ d ∉ T} with hE
      have hEc : IsClosed E :=
        ((isClosed_eq continuous_id continuous_const).inter isClosed_const).union
          ((isClosed_eq continuous_id continuous_const).inter isClosed_const)
      have hsub : arm d ⁻¹' S ⊆ Z \ E := by
        refine fun t ht ↦ ⟨hSZ (.inl ht), ?_⟩
        rintro (⟨rfl, h⟩ | ⟨rfl, h⟩)
        · rw [mem_preimage, arm_zero] at ht
          exact h ht
        · exact h (hST d ht)
      refine ⟨Z \ E, sdiff_subset, hZ.sdiff hEc, ⟨fun h ↦ ?_, fun h ↦ ?_⟩,
        ⟨fun h ↦ ?_, fun h ↦ ?_⟩, hsub⟩
      · by_contra hv
        exact h.2 (.inl ⟨rfl, hv⟩)
      · exact hsub (show arm d 0 ∈ S by rwa [arm_zero])
      · by_contra hv
        exact h.2 (.inr ⟨rfl, hv⟩)
      · refine ⟨hSZ (.inr ⟨rfl, h⟩), ?_⟩
        rintro (⟨h10, -⟩ | ⟨-, h'⟩)
        · exact one_ne_zero h10
        · exact h' h
    obtain ⟨Z, hZW, hZ, hZ0, hZ1, hZa⟩ := htrim A U hAU' W hW haW
    obtain ⟨Z', hZW', hZ', hZ0', hZ1', hZb⟩ := htrim B V hBV' W' hW' hbW
    exact ⟨Z, Z', hZ, hZ', hWW.mono hZW hZW', hZ0, hZ0', hZ1, hZ1', hZa, hZb⟩
  choose W W' hW hW' hWW h0 h0' h1 h1' hsub hsub' using harm
  have key : ∀ (S : Set (Arms D)) (T : Set D) (Z : D → Set I), IsOpen T → (∀ d, IsOpen (Z d)) →
      (∀ d, 0 ∈ Z d ↔ vertex ∈ S) → (∀ d, 1 ∈ Z d ↔ d ∈ T) → (∀ d, arm d ⁻¹' S ⊆ Z d) →
      ∃ P : Set (Arms D), IsOpen P ∧ S ⊆ P ∧ (vertex ∈ P ↔ vertex ∈ S) ∧
        ∀ d t, t ≠ 0 → (arm d t ∈ P ↔ t ∈ Z d) := by
    intro S T Z hT hZ hZ0 hZ1 hSZ
    let P : Set (Arms D) := {x | (x = vertex ∧ vertex ∈ S) ∨ ∃ d t, t ≠ 0 ∧ t ∈ Z d ∧ x = arm d t}
    have hv : vertex ∈ P ↔ vertex ∈ S := by
      refine ⟨?_, fun h ↦ .inl ⟨rfl, h⟩⟩
      rintro (⟨-, h⟩ | ⟨d, t, ht, -, h⟩)
      · exact h
      · exact (arm_ne_vertex d ht h.symm).elim
    have hmem : ∀ d t, t ≠ 0 → (arm d t ∈ P ↔ t ∈ Z d) := by
      intro d t ht
      constructor
      · rintro (⟨h, -⟩ | ⟨e, u, -, hu, h⟩)
        · exact (arm_ne_vertex d ht h).elim
        · obtain ⟨rfl, rfl⟩ := arm_eq_arm ht h
          exact hu
      · exact fun h ↦ .inr ⟨d, t, ht, h, rfl⟩
    have harmP : ∀ d, arm d ⁻¹' P = Z d := by
      intro d
      ext t
      by_cases ht : t = 0
      · subst ht
        rw [mem_preimage, arm_zero, hv, hZ0]
      · exact hmem d t ht
    refine ⟨P, isOpen_arms.2 ⟨fun d ↦ harmP d ▸ hZ d, ?_⟩, fun x hx ↦ ?_, hv, hmem⟩
    · have : (tip : D → Arms D) ⁻¹' P = T := by
        ext d
        exact (hmem d 1 one_ne_zero).trans (hZ1 d)
      rwa [this]
    · rcases eq_vertex_or_arm x with rfl | ⟨d, t, ht, rfl⟩
      · exact hv.2 hx
      · exact (hmem d t ht).2 (hSZ d hx)
  obtain ⟨P, hP, hAP, hPv, hPm⟩ := key A U W hU hW h0 h1 hsub
  obtain ⟨Q, hQ, hBQ, hQv, hQm⟩ := key B V W' hV hW' h0' h1' hsub'
  refine ⟨P, Q, hP, hQ, hAP, hBQ, disjoint_left.2 fun x hx hx' ↦ ?_⟩
  rcases eq_vertex_or_arm x with rfl | ⟨d, t, ht, rfl⟩
  · exact disjoint_left.1 hAB (subset_closure (hPv.1 hx)) (hQv.1 hx')
  · exact disjoint_left.1 (hWW d) ((hPm d t ht).1 hx) ((hQm d t ht).1 hx')

private theorem perfectlyNormal [CompletelyNormalSpace D] [PerfectlyNormalSpace D] :
    PerfectlyNormalSpace (Arms D) := by
  classical
  have := completelyNormal (D := D)
  refine { closed_gdelta := fun F hF ↦ ?_ }
  have hF' := isClosed_arms.1 hF
  obtain ⟨G, hG, hGF⟩ := (PerfectlyNormalSpace.closed_gdelta hF'.2).eq_iInter_nat
  have harm : ∀ d, ∃ E : ℕ → Set I, (∀ n, IsClosed (E n)) ∧
      ⋃ n, E n = (arm d ⁻¹' F)ᶜ ∩ Ioo 0 1 := by
    intro d
    obtain ⟨H, hH, hHe⟩ := (PerfectlyNormalSpace.closed_gdelta
      ((hF'.1 d).isOpen_compl.inter isOpen_Ioo).isClosed_compl).eq_iInter_nat
    refine ⟨fun n ↦ (H n)ᶜ, fun n ↦ (hH n).isClosed_compl, ?_⟩
    rw [← compl_iInter, ← hHe, compl_compl]
  choose E hE hEu using harm
  have hEsub : ∀ d n, E d n ⊆ (arm d ⁻¹' F)ᶜ ∩ Ioo 0 1 := fun d n ↦
    hEu d ▸ subset_iUnion (E d) n
  let K : ℕ → Set (Arms D) := fun n ↦ tip '' (G n)ᶜ ∪ {x | ∃ d, ∃ t ∈ E d n, x = arm d t}
  have hK : ∀ n, IsClosed (K n) := by
    intro n
    refine (isClosedEmbedding_tip.isClosedMap _ (hG n).isClosed_compl).union
      (isClosed_arms.2 ⟨fun d ↦ ?_, ?_⟩)
    · have : arm d ⁻¹' {x | ∃ d, ∃ t ∈ E d n, x = arm d t} = E d n := by
        ext t
        constructor
        · rintro ⟨e, u, hu, h⟩
          obtain ⟨rfl, rfl⟩ := arm_eq_arm (hEsub e n hu).2.1.ne' h.symm
          exact hu
        · exact fun h ↦ ⟨d, t, h, rfl⟩
      rw [this]
      exact hE d n
    · have : (tip : D → Arms D) ⁻¹' {x | ∃ d, ∃ t ∈ E d n, x = arm d t} = ∅ := by
        refine eq_empty_of_forall_notMem fun e ↦ ?_
        rintro ⟨d, t, ht, h⟩
        obtain ⟨-, h1⟩ := arm_eq_arm one_ne_zero h
        exact (hEsub d n ht).2.2.ne h1.symm
      rw [this]
      exact isClosed_empty
  have hKF : ∀ n, K n ⊆ Fᶜ := by
    rintro n x (⟨d, hd, rfl⟩ | ⟨d, t, ht, rfl⟩) hx
    · exact hd (mem_iInter.1 (hGF ▸ hx : d ∈ ⋂ n, G n) n)
    · exact (hEsub d n ht).1 hx
  have hvc : IsClosed ({x : Arms D | x = vertex ∧ vertex ∉ F}) := by
    have hh : IsClosed ({vertex} : Set (Arms D)) := by
      have : ({vertex} : Set (Arms D)) = height ⁻¹' {0} := by
        ext x
        rcases eq_vertex_or_arm x with rfl | ⟨d, t, ht, rfl⟩
        · have h : height (vertex : Arms D) = 0 := rfl
          simp [h]
        · simp only [mem_singleton_iff, arm_ne_vertex d ht, mem_preimage, height_arm, false_iff]
          exact unitInterval.coe_ne_zero.2 ht
      rw [this]
      exact isClosed_singleton.preimage continuous_height
    exact hh.inter isClosed_const
  have hFeq : F = {x : Arms D | x = vertex ∧ vertex ∉ F}ᶜ ∩ ⋂ n, (K n)ᶜ := by
    refine Subset.antisymm (fun x hx ↦ ⟨?_, mem_iInter.2 fun n h ↦ hKF n h hx⟩) ?_
    · rintro ⟨rfl, h⟩
      exact h hx
    rintro x ⟨hxv, hxK⟩
    by_contra hxF
    rcases eq_vertex_or_arm x with rfl | ⟨d, t, ht, rfl⟩
    · exact hxv ⟨rfl, hxF⟩
    rcases eq_or_ne t 1 with rfl | ht1
    · have : d ∉ ⋂ n, G n := hGF ▸ hxF
      obtain ⟨n, hn⟩ := not_forall.1 (mt mem_iInter.2 this)
      exact mem_iInter.1 hxK n (.inl ⟨d, hn, rfl⟩)
    · have : t ∈ ⋃ n, E d n := by
        rw [hEu d]
        exact ⟨hxF, unitInterval.pos_iff_ne_zero.2 ht, unitInterval.lt_one_iff_ne_one.2 ht1⟩
      obtain ⟨n, hn⟩ := mem_iUnion.1 this
      exact mem_iInter.1 hxK n (.inr ⟨d, t, hn, rfl⟩)
  rw [hFeq]
  exact hvc.isOpen_compl.isGδ.inter (.iInter_of_isOpen fun n ↦ (hK n).isOpen_compl)

/-- TBE-OP-10302 has a positive answer: a completely normal space with the fixed-point property
which is not countably metacompact. -/
theorem proved10302 : Curated100Frontier10302 := by
  have := Balogh.countableSetsClosed
  have : T1Space Balogh.Space :=
    ⟨fun x ↦ CountableSetsClosed.out _ (countable_singleton x)⟩
  refine ⟨Arms Balogh.Space, inferInstance, completelyNormal, fixedPoint, fun _ ↦ ?_⟩
  exact Balogh.not_countablyMetacompactSpace
    (isClosedEmbedding_tip (D := Balogh.Space)).countablyMetacompactSpace

/-- TBE-OP-9489 has a positive answer: a perfectly normal space with the fixed-point property
which is not realcompact. -/
theorem proved9489 : Curated100Frontier9489 := by
  have := Scatter.countableSetsClosed
  have : T1Space Scatter.Space :=
    ⟨fun x ↦ CountableSetsClosed.out _ (countable_singleton x)⟩
  have : CompletelyNormalSpace Scatter.Space := inferInstance
  refine ⟨Arms Scatter.Space, inferInstance, fixedPoint, perfectlyNormal, fun _ ↦ ?_⟩
  exact Scatter.not_realcompact
    (RealcompactSpace.of_closedEmbedding (isClosedEmbedding_tip (D := Scatter.Space)))

end TopologyByExample.OpenProblems.Resolved.TbeOp9489
