/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
import TopologyByExample.Theorems.PathToArc
import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.Separation
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.SetTheory.Cardinal.Regular

/-!
# Compact fans with the fixed point property

First take all points of a large cube supported on at most one coordinate.
The single-spine fixed point argument from `Spaces/CountableMetricHedgehog.lean`
still applies with the product topology. Next record the height in an extra
coordinate. This adds one limiting spine and gives a compact fan that fails
complete normality.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CorsonFans

open FrontierMined

noncomputable section

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType

private theorem large : 2 ^ 𝔠 < #J := by
  rw [mk_ord_toType]
  exact Order.lt_succ _

private instance : Uncountable J := by
  rw [← aleph0_lt_mk_iff]
  exact aleph0_lt_continuum.trans ((cantor _).trans large)

private abbrev I := unitInterval
private def thin (f : J → ℝ) := {i | f i ≠ 0}.Subsingleton
private def H := {f : J → ℝ | (∀ i, f i ∈ Icc (0 : ℝ) 1) ∧ thin f}

private instance : CompactSpace H := by
  have hc : IsClosed {f : J → ℝ | thin f} := by
    rw [← isOpen_compl_iff]
    apply isOpen_iff_forall_mem_open.mpr
    intro x hx
    obtain ⟨i,hi,j,hj,hij⟩ := Set.not_subsingleton_iff.mp hx
    refine ⟨{f | f i ≠ (0 : ℝ)} ∩ {f | f j ≠ (0 : ℝ)},fun y hy h ↦ ?_,
      (isOpen_ne_fun (continuous_apply i) continuous_const).inter
        (isOpen_ne_fun (continuous_apply j) continuous_const),hi,hj⟩
    exact hij (h hy.1 hy.2)
  apply isCompact_iff_compactSpace.mp
  have hk := isCompact_univ_pi (fun _ : J ↦ isCompact_Icc (a := (0 : ℝ)) (b := 1))
  simpa only [Set.mem_pi,H,inter_def,mem_univ,true_implies,mem_ofPred] using hk.inter_right hc

private instance : CorsonCompactSpace H :=
  ⟨inferInstance,inferInstance,J,Subtype.val,IsEmbedding.subtypeVal,
    fun x ↦ Set.Subsingleton.countable x.property.2⟩

private def root : H :=
  ⟨0, fun _ ↦ ⟨le_rfl,zero_le_one⟩, fun _ h ↦ (h rfl).elim⟩

open scoped Classical in
private def arm (i : J) (u : I) : H :=
  ⟨fun j ↦ if j = i then u.val else 0, by
    constructor
    · intro j
      dsimp only
      split
      · exact u.property
      exact ⟨le_rfl,zero_le_one⟩
    apply subsingleton_singleton.anti (t := ({i} : Set J))
    intro j hj
    by_contra he
    exact hj (ite_eq_right he)⟩

private def proj (i : J) (x : H) : I := ⟨x.val i,x.property.1 i⟩

private theorem proj_cont (i : J) : Continuous (proj i) :=
  ((continuous_apply i).comp continuous_subtypeVal).subtype_mk _

private theorem arm_cont (i : J) : Continuous (arm i) := by
  apply continuous_induced_rng.mpr
  apply continuous_pi
  intro j
  by_cases h : j = i
  · simpa [arm,Function.comp_def,h] using (continuous_subtypeVal : Continuous (Subtype.val : I → ℝ))
  · simpa [arm,Function.comp_def,h] using (continuous_const : Continuous (fun _ : I ↦ (0 : ℝ)))

@[simp] private theorem arm_zero (i) : arm i 0 = root := by
  ext j
  simp [arm,root]

@[simp] private theorem proj_arm (i t) : proj i (arm i t) = t := by
  ext
  simp [proj,arm]

private theorem recover (x : H) (i) (hi : x.val i ≠ 0) : x = arm i (proj i x) := by
  ext j
  by_cases h : j = i
  · simp [arm,proj,h]
  have : x.val j = 0 := by_contra fun hn ↦ h (x.property.2 hn hi)
  simp [arm,h,this]

private theorem some_coord {x : H} (hx : x ≠ root) : ∃ i, x.val i ≠ 0 := by
  by_contra! h
  exact hx (Subtype.ext (funext h))

private instance : FixedPointProperty H where
  out f hf := by
    by_cases h : f root = root
    · exact ⟨root,h⟩
    obtain ⟨i,hi⟩ := some_coord h
    let g := proj i ∘ f ∘ arm i
    have hg : Continuous g := (proj_cont i).comp (hf.comp (arm_cont i))
    obtain ⟨t,ht⟩ := intermediate_value_univ₂ continuous_id hg
      (a := (0 : I)) (b := 1) bot_le le_top
    change t = proj i (f (arm i t)) at ht
    have ht' : (f (arm i t)).val i ≠ 0 := by
      intro hz
      have hzero : t = 0 := ht.trans (Subtype.ext hz)
      subst t
      exact hi (by simpa using hz)
    exact ⟨arm i t,(recover _ _ ht').trans (congrArg (arm i) ht.symm)⟩

private theorem huge : ¬#H ≤ 2 ^ 𝔠 := by
  have hi : Function.Injective (fun i ↦ arm i 1) := by
    intro i j h
    by_contra he
    have eq := congrArg (fun p : H ↦ p.val i) h
    simp [arm,he] at eq
  exact (large.trans_le (mk_le_of_injective hi)).not_ge

private theorem no_first : ¬FirstCountableTopology H := by
  intro _
  exact huge (CompactHausdorff.arhangelskii_firstCountable_compact_t2.trans (cantor _).le)

private theorem no_ccc : ¬∀ U : Set (Set H), (∀ u ∈ U, IsOpen u ∧ u.Nonempty) →
    U.PairwiseDisjoint id → U.Countable := by
  intro h
  let V (i : J) := {x : H | x.val i ≠ 0}
  have hn (i) : (V i).Nonempty := ⟨arm i 1,by simp [V,arm]⟩
  have hi : Function.Injective V := by
    intro i j e
    obtain ⟨x,hx⟩ := hn i
    exact x.property.2 hx (show x ∈ V j from e ▸ hx)
  have hc : (range V).Countable := by
    refine h _ ?_ ?_
    · rintro _ ⟨i,rfl⟩
      exact ⟨isOpen_ne_fun ((continuous_apply _).comp continuous_subtypeVal)
        continuous_const,hn i⟩
    · rintro _ ⟨i,rfl⟩ _ ⟨j,rfl⟩ h
      exact disjoint_left.mpr fun x hi hj ↦ h (congrArg V (x.property.2 hi hj))
  exact not_countable_univ
    ((hc.preimage hi).mono fun i _ ↦ (show V i ∈ range V from mem_range_self i))


private instance : LocallyPathConnectedSpace H where
  path_connected_basis x := by
    constructor
    intro U
    constructor
    · intro hu
      obtain ⟨V,hv,hs⟩ := (mem_nhds_subtype H x U).mp hu
      let S := {i | x.val i ≠ 0}
      let O := ⋂ i ∈ S, {z : J → ℝ | z i ≠ 0}
      have ho : O ∈ 𝓝 x.val := by
        have hf : S.Finite := Set.Subsingleton.finite x.property.2
        exact (hf.isOpen_biInter (fun i _ ↦
          isOpen_ne_fun (continuous_apply i) continuous_const)).mem_nhds
          (mem_iInter₂.mpr fun _ hi ↦ hi)
      obtain ⟨B,⟨hb,hc⟩,ht⟩ := (LocallyConvexSpace.convex_basis (𝕜 := ℝ) x.val).mem_iff.mp
        (inter_mem hv ho)
      have hx : x.val ∈ B := mem_of_mem_nhds hb
      refine ⟨Subtype.val ⁻¹' B,⟨continuous_subtypeVal.continuousAt.preimage_mem_nhds hb,?_⟩,
        fun z hz ↦ hs (ht hz).1⟩
      rw [IsInducing.subtypeVal.isPathConnected_iff,Subtype.image_preimage_val]
      suffices h : StarConvex ℝ x.val (H ∩ B) from h.isPathConnected ⟨x.property,hx⟩
      rintro y ⟨hy,hyb⟩ a b ha hb hab
      refine ⟨⟨fun i ↦ (convex_Icc (0 : ℝ) 1) (x.property.1 i) (hy.1 i) ha hb hab,?_⟩,
        hc hx hyb ha hb hab⟩
      apply Set.Subsingleton.anti hy.2
      intro i hi
      by_contra he
      have hxi : x.val i = 0 := by
        by_contra hn
        exact he (mem_iInter₂.mp (ht hyb).2 i hn)
      exact hi (by simp [hxi,show y i = 0 from not_not.mp he])
    · rintro ⟨B,⟨hb,_⟩,hs⟩
      exact Filter.mem_of_superset hb hs

private instance : LocallyInjectivelyPathConnectedSpace H :=
  locallyInjectivelyPathConnectedSpace_of_t2_locallyPathConnected

/-- TBE-OP-7586. The compact fan is not metrizable. -/
public theorem op7586 : Curated100Frontier7586 :=
  ⟨H,inferInstance,inferInstance,inferInstance,fun _ ↦ no_first inferInstance⟩

/-- TBE-OP-8312. There are more than two to the continuum many endpoints. -/
public theorem op8312 : Curated100Frontier8312 :=
  ⟨H,inferInstance,inferInstance,inferInstance,huge⟩

/-- TBE-OP-8464. Perfect normality would force first countability. -/
public theorem op8464 : Curated100Frontier8464 :=
  ⟨H,inferInstance,inferInstance,inferInstance,fun _ ↦
    no_first firstCountableTopology_of_weaklyLocallyCompactSpace_of_perfectlyNormalSpace⟩

/-- TBE-OP-8764. The weight exceeds the continuum. -/
public theorem op8764 : Curated100Frontier8764 :=
  ⟨H,inferInstance,inferInstance,inferInstance,fun _ ↦
    huge CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum⟩

/-- TBE-OP-8842. The punctured spines are disjoint open sets. -/
public theorem op8842 : Curated100Frontier8842 :=
  ⟨H,inferInstance,inferInstance,inferInstance,no_ccc⟩

/-- TBE-OP-8843. First countability fails at the centre. -/
public theorem op8843 : Curated100Frontier8843 :=
  ⟨H,inferInstance,inferInstance,inferInstance,no_first⟩

/-- TBE-OP-10687. Small neighbourhoods are star convex. -/
public theorem op10687 : Curated100Frontier10687 :=
  ⟨H,inferInstance,inferInstance,inferInstance,huge⟩

/-- TBE-OP-10771. The fan is locally connected. -/
public theorem op10771 : Curated100Frontier10771 :=
  ⟨H,inferInstance,inferInstance,inferInstance,huge⟩


/-! ### Retaining the limiting spine -/

private def C := {p : I × H | ∀ i, proj i p.2 = 0 ∨ proj i p.2 = p.1}

private instance : CompactSpace C := by
  have hc : IsClosed C := by
    have he : C = ⋂ i, ({p : I × H | proj i p.2 = 0} ∪ {p | proj i p.2 = p.1}) := by
      ext p
      simp only [C,mem_iInter,mem_union,mem_ofPred]
    rw [he]
    exact isClosed_iInter fun i ↦
      (isClosed_eq ((proj_cont i).comp continuous_snd) continuous_const).union
        (isClosed_eq ((proj_cont i).comp continuous_snd) continuous_fst)
  exact isCompact_iff_compactSpace.mp hc.isCompact

private def code (z : C) : Option J → ℝ
  | none => z.val.1.val
  | some i => z.val.2.val i

private instance : CorsonCompactSpace C := by
  refine ⟨inferInstance,inferInstance,Option J,code,?_,?_⟩
  · have hc : Continuous code := by
      apply continuous_pi
      rintro (_|i)
      · exact continuous_subtypeVal.comp continuous_subtypeVal.fst
      exact (continuous_apply i).comp (continuous_subtypeVal.comp continuous_subtypeVal.snd)
    refine (hc.isClosedEmbedding ?_).isEmbedding
    exact fun _ _ h ↦ Subtype.ext (Prod.ext (Subtype.ext (congrFun h none))
      (Subtype.ext (funext fun i ↦ congrFun h (some i))))
  intro z
  have hs : {i | z.val.2.val i ≠ 0}.Countable :=
    Set.Subsingleton.countable z.val.2.property.2
  apply ((hs.image some).insert none).mono
  rintro (_|i) hi
  · exact mem_insert _ _
  exact mem_insert_of_mem _ (mem_image_of_mem some (show z.val.2.val i ≠ 0 from hi))

private def axis (t : I) : C := ⟨(t,root),fun _ ↦ Or.inl rfl⟩

private def side (i : J) (t : I) : C :=
  ⟨(t,arm i t),fun j ↦ by
    by_cases h : j = i
    · subst j
      exact Or.inr (proj_arm _ _)
    exact Or.inl (Subtype.ext (ite_eq_right h))⟩

private theorem axis_cont : Continuous axis :=
  (continuous_id.prodMk continuous_const).subtype_mk _

private theorem side_cont (i : J) : Continuous (side i) :=
  (continuous_id.prodMk (arm_cont i)).subtype_mk _

private theorem side_zero (i : J) : side i 0 = axis 0 := by
  exact Subtype.ext (Prod.ext rfl (arm_zero i))

private theorem recover_side {z : C} {i : J} (hi : z.val.2.val i ≠ 0) :
    z = side i (proj i z.val.2) := by
  have he := (z.property i).resolve_left (fun h ↦ hi (congrArg Subtype.val h))
  exact Subtype.ext (Prod.ext he.symm (recover _ _ hi))

private theorem side_fixed {f : C → C} (hf : Continuous f) {i : J}
    (hi : (f (axis 0)).val.2.val i ≠ 0) : ∃ z, f z = z := by
  let g := fun t ↦ proj i (f (side i t)).val.2
  have hg : Continuous g := (proj_cont i).comp
    ((continuous_subtypeVal.comp (hf.comp (side_cont i))).snd)
  obtain ⟨t,ht⟩ := intermediate_value_univ₂ continuous_id hg
    (a := (0 : I)) (b := 1) bot_le le_top
  change t = proj i (f (side i t)).val.2 at ht
  have ht' : (f (side i t)).val.2.val i ≠ 0 := by
    intro hz
    have hzero : t = 0 := ht.trans (Subtype.ext hz)
    subst t
    rw [side_zero] at hz
    exact hi hz
  exact ⟨side i t,(recover_side ht').trans (congrArg (side i) ht.symm)⟩

/-- If the vertex maps to the limiting spine, follow that spine to the
first fixed height. A change of spine before then would force a return
to height zero and hence an earlier fixed height. -/
private theorem axis_fixed {f : C → C} (hf : Continuous f)
    (h : (f (axis 0)).val.2 = root) : ∃ z, f z = z := by
  let g := fun t ↦ (f (axis t)).val.1
  have hg : Continuous g := (continuous_subtypeVal.comp (hf.comp axis_cont)).fst
  have hn : {t | t = g t}.Nonempty :=
    intermediate_value_univ₂ continuous_id hg (a := (0 : I)) (b := 1) bot_le le_top
  obtain ⟨t,ht,hle⟩ := (isClosed_eq continuous_id hg).isCompact.exists_isLeast hn
  change t = g t at ht
  refine ⟨axis t,Subtype.ext (Prod.ext ht.symm ?_)⟩
  change (f (axis t)).val.2 = root
  by_contra hne
  obtain ⟨i,hi⟩ := some_coord hne
  have he : proj i (f (axis t)).val.2 = g t :=
    ((f (axis t)).property i).resolve_left (fun h ↦ hi (congrArg Subtype.val h))
  let q := fun u ↦ (f (axis u)).val.2.val i
  have hq : Continuous q := (continuous_apply i).comp
    (continuous_subtypeVal.comp (continuous_subtypeVal.comp (hf.comp axis_cont)).snd)
  have hq0 : q 0 = 0 := by simp [q,h,root]
  have hqt : q t = (g t).val := congrArg Subtype.val he
  let w := fun u ↦ (g u).val - 2 * q u
  have hw : Continuous w := (continuous_subtypeVal.comp hg).sub (continuous_const.mul hq)
  have hsign : (0 : ℝ) ∈ Icc (w t) (w 0) := by
    dsimp only [w]
    rw [hq0,hqt]
    constructor <;> linarith [(g t).property.1,(g 0).property.1]
  obtain ⟨u,hu,hu'⟩ := intermediate_value_Icc' (show 0 ≤ t from bot_le) hw.continuousOn hsign
  have hz : g u = 0 := by
    change (g u).val - 2 * q u = 0 at hu'
    apply Subtype.ext
    change (g u).val = 0
    rcases (f (axis u)).property i with hu0|hu0
    · have h' : q u = 0 := congrArg Subtype.val hu0
      linarith
    · have h' : q u = (g u).val := congrArg Subtype.val hu0
      linarith
  obtain ⟨v,hv,hv'⟩ := isPreconnected_Icc.intermediate_value₂
    (left_mem_Icc.mpr hu.1) (right_mem_Icc.mpr hu.1)
    continuousOn_id hg.continuousOn bot_le (hz.le.trans hu.1)
  have htu : t ≤ u := (hle (show v = g v from hv')).trans hv.2
  obtain rfl := le_antisymm htu hu.2
  exact hi (show q t = 0 by rw [hqt,hz]; rfl)

private instance : FixedPointProperty C where
  out f hf := by
    by_cases h : (f (axis 0)).val.2 = root
    · exact axis_fixed hf h
    obtain ⟨i,hi⟩ := some_coord h
    exact side_fixed hf hi


private theorem limit_arm (t : I) :
    Tendsto (fun i ↦ arm i t) cofinite (𝓝 root) := by
  apply tendsto_subtype_rng.mpr
  refine tendsto_pi_nhds.mpr fun j ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [(finite_singleton j).compl_mem_cofinite] with i hi
  exact (ite_eq_right (show j ≠ i from fun h ↦ hi h.symm)).symm

/-- The limiting spine and the set of opposite endpoints give a deleted
plank. A neighbourhood of each point on the limiting spine contains the
corresponding points of all but finitely many of the other spines. -/
private theorem no_cn : ¬CompletelyNormalSpace C := by
  intro h
  obtain ⟨u,_,hu,ht⟩ := exists_seq_strictMono_tendsto' (show (0 : I) < 1 from zero_lt_one)
  let L := range (fun i : J ↦ side i 1)
  let R := range (fun n : ℕ ↦ axis (u n))
  have h₁ : Disjoint (closure L) R := by
    refine disjoint_left.mpr ?_
    rintro _ hz ⟨n,rfl⟩
    have he : closure L ⊆ {z : C | z.val.1 = 1} :=
      closure_minimal (by rintro _ ⟨_,rfl⟩; rfl)
        (isClosed_eq continuous_subtypeVal.fst continuous_const)
    exact (hu n).2.ne (he hz)
  have h₂ : Disjoint L (closure R) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨i,rfl⟩ hz
    have he : closure R ⊆ {z : C | z.val.2 = root} :=
      closure_minimal (by rintro _ ⟨_,rfl⟩; rfl)
        (isClosed_eq continuous_subtypeVal.snd continuous_const)
    have h' : arm i 1 = root := he hz
    have eq := congrArg (fun z : H ↦ z.val i) h'
    simp [arm,root] at eq
  obtain ⟨U,hu,V,hv,hd⟩ := Filter.disjoint_iff.mp (h.completely_normal h₁ h₂)
  have hc (n : ℕ) : {i | side i (u n) ∉ V}.Countable := by
    have ht' : Tendsto (fun i ↦ side i (u n)) cofinite (𝓝 (axis (u n))) :=
      tendsto_subtype_rng.mpr (tendsto_const_nhds.prodMk_nhds (limit_arm _))
    exact (mem_cofinite.mp (ht' (mem_nhdsSet_iff_forall.mp hv _ ⟨n,rfl⟩))).countable
  refine not_countable_univ ((countable_iUnion hc).mono ?_)
  intro i _
  obtain ⟨n,hn⟩ := (((side_cont i).continuousAt.tendsto.comp ht).eventually
    (mem_nhdsSet_iff_forall.mp hu _ ⟨i,rfl⟩)).exists
  exact mem_iUnion.mpr ⟨n,fun h ↦ disjoint_left.mp hd hn h⟩

private theorem no_hp : ¬HereditarilyParacompactSpace C := by
  intro h
  apply no_cn
  exact CompletelyNormalSpace.of_forall_normalSpace fun s ↦ by
    have := h.out s
    infer_instance

/-- TBE-OP-9032. The limiting spine obstructs hereditary paracompactness. -/
public theorem op9032 : Curated100Frontier9032 :=
  ⟨C,inferInstance,inferInstance,inferInstance,no_hp⟩

/-- TBE-OP-9259. The fan contains the deleted plank obstruction. -/
public theorem op9259 : Curated100Frontier9259 :=
  ⟨C,inferInstance,inferInstance,inferInstance,no_cn⟩

end

end TopologyByExample.OpenProblems.Solutions.CorsonFans
