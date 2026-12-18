/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver (adapted portions), Deklan Webster
-/
module

import Mathlib.Analysis.Convex.PathConnected
import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.CompleteLattice.PiLex
import Mathlib.Order.WellQuasiOrder
import Mathlib.SetTheory.Cardinal.Regular
import Mathlib.Topology.Algebra.Module.LocallyConvex
import Mathlib.Topology.Baire.BaireMeasurable
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.DefinitionBridges
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.GeneralAndOrdered
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.Spaces.BiconnectedGroups.Submetrizable
public import TopologyByExample.Spaces.RudinTree
public import TopologyByExample.Spaces.TinyBundle014
public import TopologyByExample.Theorems.SubmetrizableRadial
import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
import TopologyByExample.Theorems.FactorTransfers
import TopologyByExample.Theorems.TinyBundle031

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer054`

DAG-level domain-clustered bundle of 9 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CofiniteRays.lean
section _Consolidated_001

/-!
# Noetherian spaces without nonconstant paths

Give a well-order the topology in which neighbourhoods of a point contain
all but finitely many points above it. This varies the construction in
`Spaces/CofiniteRightRayOmegaOnePlusOne.lean` by allowing all final
segments as open sets. A map into this space from a second-countable
space has countable range. Indeed each value is the minimum of the
image of some basic open set. Sierpiński's theorem then rules out
nonconstant paths.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.CofiniteRays

open FrontierMined

private def X (A : Type) := A

variable {A : Type} [LinearOrder A]

private instance : LinearOrder (X A) := inferInstanceAs (LinearOrder A)
private instance [WellFoundedLT A] : WellFoundedLT (X A) := inferInstanceAs (WellFoundedLT A)

private instance : TopologicalSpace (X A) where
  IsOpen U := ∀ x ∈ U, (Ici x \ U).Finite
  isOpen_univ := by simp only [mem_univ, sdiff_univ, finite_empty, imp_self, implies_true]
  isOpen_inter S T hs ht x hx := by
    rw [sdiff_inter]
    exact (hs x hx.1).union (ht x hx.2)
  isOpen_sUnion U hu x hx := by
    obtain ⟨V,hv,hx⟩ := mem_sUnion.mp hx
    exact (hu V hv x hx).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hv))

private instance : T1Space (X A) := by
  constructor
  intro x
  apply isOpen_compl_iff.mp
  intro y _
  exact (finite_singleton x).subset fun _ h ↦ not_not.mp h.2

private instance [WellFoundedLT A] : NoetherianSpace (X A) := by
  classical
  apply noetherianSpace_iff_isCompact.mpr
  intro S
  rcases S.eq_empty_or_nonempty with rfl|hne
  · exact isCompact_empty
  obtain ⟨x,hx,hmin⟩ := wellFounded_lt.has_min S hne
  apply isCompact_of_finite_subcover
  intro ι U ho hU
  obtain ⟨i,hi⟩ := mem_iUnion.mp (hU hx)
  have hf : (S \ U i).Finite := (ho i x hi).subset
    (sdiff_subset_sdiff_left fun y hy ↦ le_of_not_gt (hmin y hy))
  obtain ⟨s,hs⟩ := hf.isCompact.elim_finite_subcover U ho (sdiff_subset.trans hU)
  refine ⟨insert i s,fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i,Finset.mem_insert_self _ _,h⟩
  obtain ⟨j,hj,hj'⟩ := mem_iUnion₂.mp (hs ⟨hy,h⟩)
  exact mem_iUnion₂.mpr ⟨j,Finset.mem_insert_of_mem hj,hj'⟩

private theorem tail (x : X A) : IsOpen (Ici x) := by
  intro y hy
  rw [sdiff_eq_empty.mpr (Ici_subset_Ici.mpr hy)]
  exact finite_empty

private theorem countable_image {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y]
    {f : Y → X A} (hf : Continuous f) : (range f).Countable := by
  obtain ⟨B,hb,_,ht⟩ := exists_countable_basis Y
  have aux (x : range f) : ∃ U : B, IsLeast (f '' U.val) x.val := by
    obtain ⟨y,hy⟩ := x.property
    obtain ⟨V,hv,hx,hv'⟩ := ht.exists_subset_of_mem_open
      (show y ∈ f ⁻¹' Ici x.val from hy.ge) ((tail _).preimage hf)
    exact ⟨⟨V,hv⟩,⟨y,hx,hy⟩,fun _ ⟨_,hy',he⟩ ↦ he ▸ hv' hy'⟩
  choose g hg using aux
  have hi : Function.Injective g := by
    intro x y he
    have hx := hg x
    rw [he] at hx
    exact Subtype.ext (hx.unique (hg y))
  have : Countable B := hb
  obtain ⟨e,he⟩ := Countable.exists_injective_nat B
  exact Set.countable_iff_exists_injective.mpr ⟨e ∘ g,he.comp hi⟩

private instance : TotallyPathDisconnectedSpace (X A) := by
  refine ⟨fun x y ⟨p⟩ ↦ ?_⟩
  have := (countable_image p.continuous).to_subtype
  have h := PreconnectedSpace.constant_of_countable (Y := range p) (x := (0 : unitInterval))
    (y := 1) inferInstance (p.continuous.subtype_mk fun t ↦ mem_range_self t)
  simpa only [Path.source, Path.target] using congrArg Subtype.val h

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType
private abbrev K : Type := (𝔠 : Cardinal).ord.ToType

private theorem large : ¬ #(X J) ≤ 2 ^ 𝔠 := by
  change ¬ #J ≤ 2 ^ 𝔠
  rw [mk_ord_toType]
  exact (Order.lt_succ _).not_ge

private theorem small : #(X K) = 𝔠 := mk_ord_toType _

/-- TBE-OP-10452. A large Noetherian space without nonconstant paths. -/
public theorem op10452 : Curated100Frontier10452 :=
  ⟨X J,inferInstance,inferInstance,inferInstance,large⟩

/-- TBE-OP-10776. A Noetherian space of at least continuum size without nonconstant paths. -/
public theorem op10776 : Curated100Frontier10776 :=
  ⟨X K,inferInstance,inferInstance,inferInstance,small.ge.not_gt⟩

/-- TBE-OP-10865. The large example also has weight greater than continuum. -/
public theorem op10865 : Curated100Frontier10865 :=
  ⟨X J,inferInstance,inferInstance,inferInstance,fun _ ↦ large
    CompactHausdorff.weightAtMostContinuum_t0_cardinalityAtMostTwoToContinuum⟩

/-- TBE-OP-10947. A Noetherian space of continuum size without nonconstant paths. -/
public theorem op10947 : Curated100Frontier10947 :=
  ⟨X K,inferInstance,small,inferInstance,inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.CofiniteRays

end _Consolidated_001

-- Source: CorsonFans.lean
section _Consolidated_002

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
  · simpa only [h, Function.comp_apply, arm,
      ↓reduceIte] using (continuous_subtypeVal : Continuous (Subtype.val : I → ℝ))
  · simpa only [Function.comp_apply, arm, h,
      ↓reduceIte] using (continuous_const : Continuous (fun _ : I ↦ (0 : ℝ)))

@[simp] private theorem arm_zero (i) : arm i 0 = root := by
  ext j
  simp only [arm, Icc.coe_zero, ite_self, root, Pi.zero_apply]

@[simp] private theorem proj_arm (i t) : proj i (arm i t) = t := by
  ext
  simp only [proj, arm, ↓reduceIte, Subtype.coe_eta]

private theorem recover (x : H) (i) (hi : x.val i ≠ 0) : x = arm i (proj i x) := by
  ext j
  by_cases h : j = i
  · simp only [h, arm, proj, ↓reduceIte]
  have : x.val j = 0 := by_contra fun hn ↦ h (x.property.2 hn hi)
  simp only [this, arm, h, ↓reduceIte]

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
    simp only [arm, Icc.coe_one, ↓reduceIte, he, one_ne_zero] at eq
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
  have hq0 : q 0 = 0 := by simp only [h, root, Pi.zero_apply, q]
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
    simp only [arm, Icc.coe_one, ↓reduceIte, root, Pi.zero_apply, one_ne_zero] at eq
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

end _Consolidated_002

-- Source: LongCube.lean
section _Consolidated_003

/-!
# A large compact linear continuum

Use the lexicographic Hilbert cube construction of
`Spaces/LexicographicHilbertCube.lean` with an arbitrary long well-ordered
index set. The proof of density adapts the one in that file. Completeness
gives compactness and the intermediate value theorem gives fixed points.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace
open Cardinal hiding univ
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.LongCube

open FrontierMined

private abbrev J : Type := (Order.succ ((2 : Cardinal) ^ 𝔠)).ord.ToType
private def X := Lex (J → unitInterval)

private noncomputable instance : CompleteLinearOrder X :=
  inferInstanceAs (CompleteLinearOrder (Lex (J → unitInterval)))

private noncomputable instance : TopologicalSpace X := Preorder.topology _
private instance : OrderTopology X := ⟨rfl⟩

private instance : DenselyOrdered X := by
  constructor
  rintro a b ⟨n, hn, hab⟩
  obtain ⟨t, hat, htb⟩ := exists_between hab
  refine ⟨toLex (Function.update (fun k ↦ b k) n t), ⟨n, ?_, ?_⟩, ⟨n, ?_, ?_⟩⟩
  · intro j hj
    simpa only [Pi.toLex_apply, Function.update_of_ne hj.ne] using hn j hj
  · simpa only [Pi.toLex_apply, Function.update_self] using hat
  · intro j hj
    simp only [Pi.toLex_apply, Function.update_of_ne hj.ne]
  · simpa only [Pi.toLex_apply, Function.update_self] using htb

private instance : PreconnectedSpace X := by
  constructor
  simpa only [Icc_top, Ici_bot] using (isPreconnected_Icc (a := (⊥ : X)) (b := ⊤))

private theorem size : ¬ #X ≤ 2 ^ 𝔠 := by
  have h : 2 ^ 𝔠 < #J := by
    rw [mk_ord_toType]
    exact Order.lt_succ _
  let f (i : J) : X := toLex (fun j ↦ if i = j then 1 else 0)
  have hf : Function.Injective f := by
    intro i j e
    by_contra hne
    have hh := congrFun (congrArg ofLex e) j
    simp only [Pi.ofLex_apply, Pi.toLex_apply, hne, ↓reduceIte, zero_ne_one, f] at hh
  exact (h.trans_le (mk_le_of_injective hf)).not_ge

private theorem ordered : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  ⟨inferInstance,inferInstance⟩

private theorem fixed : FixedPointProperty X :=
  ⟨fun _ hf ↦ intermediate_value_univ₂ (a := ⊤) (b := ⊥) hf continuous_id le_top bot_le⟩

/-- TBE-OP-9497. The large linear continuum has the fixed point property. -/
public theorem op9497 : Curated100Frontier9497 :=
  ⟨X,inferInstance,fixed,ordered,size⟩

/-- TBE-OP-9710. The large linear continuum is countably compact. -/
public theorem op9710 : Curated100Frontier9710 :=
  ⟨X,inferInstance,inferInstance,ordered,size⟩

/-- TBE-OP-9758. The large linear continuum is compact. -/
public theorem op9758 : Curated100Frontier9758 :=
  ⟨X,inferInstance,inferInstance,ordered,size⟩

/-- TBE-OP-10239. The large linear continuum is connected. -/
public theorem op10239 : Curated100Frontier10239 :=
  ⟨X,inferInstance,inferInstance,ordered,size⟩

/-- TBE-OP-10366. The large linear continuum is Lindelöf. -/
public theorem op10366 : Curated100Frontier10366 :=
  ⟨X,inferInstance,inferInstance,ordered,size⟩

/-- TBE-OP-10367. The large linear continuum is σ-compact and locally compact. -/
public theorem op10367 : Curated100Frontier10367 :=
  ⟨X,inferInstance,ordered,⟨inferInstance,inferInstance⟩,size⟩

/-- TBE-OP-10495. The large linear continuum is σ-compact. -/
public theorem op10495 : Curated100Frontier10495 :=
  ⟨X,inferInstance,ordered,inferInstance,size⟩

end TopologyByExample.OpenProblems.Solutions.LongCube

end _Consolidated_003

-- Source: OrdinalGrid.lean
section _Consolidated_004

/-!
# A rigid Noetherian P-space that is not radial

Adjoin a greatest point to the grid ω₁ × ω₂ in its product order.
The open sets are the upper sets other than the singleton at the top.
Regularity of the two cardinals gives the P-space property, while the
difference in cofinalities prevents a well-ordered family in the grid
from tending to the new point.

Every subset has only finitely many minimal elements, which ensures
compactness. Rigidity follows because an order automorphism preserves
the longer of the two axes, then each horizontal row.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal Filter

namespace TopologyByExample.OpenProblems.Solutions.OrdinalGrid

open FrontierMined

private abbrev A := (ℵ₁ : Cardinal.{0}).ord.ToType
private abbrev B := (Order.succ ℵ₁ : Cardinal.{0}).ord.ToType
private abbrev Grid := A × B
private abbrev X := WithTop Grid

private theorem sizeA : #A = ℵ₁ := mk_ord_toType _
private theorem sizeB : #B = Order.succ ℵ₁ := mk_ord_toType _

private theorem cofA : Order.cof A = ℵ₁ :=
  (Ordinal.cof_toType _).trans isRegular_aleph_one.cof_ord

private theorem cofB : Order.cof B = Order.succ ℵ₁ :=
  (Ordinal.cof_toType _).trans (isRegular_succ aleph0_lt_aleph_one.le).cof_ord

private theorem bound {I J : Type} [LinearOrder J] (f : I → J) (h : #I < Order.cof J) :
    ∃ b : J, ∀ i, f i < b := by
  by_contra! he
  have hc : IsCofinal (range f) := by
    intro b
    obtain ⟨i, hi⟩ := he b
    exact ⟨_, mem_range_self i, hi⟩
  exact h.not_ge ((Order.cof_le hc).trans mk_range_le)

noncomputable local instance botA : OrderBot A :=
  have : Nonempty A := mk_ne_zero_iff.mp (by
    rw [sizeA]
    exact (aleph0_pos.trans aleph0_lt_aleph_one).ne')
  WellFoundedLT.toOrderBot A

noncomputable local instance botB : OrderBot B := WellFoundedLT.toOrderBot B

local instance gridTopology : TopologicalSpace X where
  IsOpen U := IsUpperSet U ∧ (⊤ ∈ U → ∃ p : Grid, (p : X) ∈ U)
  isOpen_univ := ⟨isUpperSet_univ, fun _ ↦ ⟨⊥, trivial⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h ↦ ?_⟩
    obtain ⟨a, ha⟩ := hU.2 h.1
    obtain ⟨b, hb⟩ := hV.2 h.2
    exact ⟨a ⊔ b, hU.1 (WithTop.coe_le_coe.mpr le_sup_left) ha,
      hV.1 (WithTop.coe_le_coe.mpr le_sup_right) hb⟩
  isOpen_sUnion S hS := by
    refine ⟨isUpperSet_sUnion (fun U h ↦ (hS U h).1), fun h ↦ ?_⟩
    obtain ⟨U, hU, ht⟩ := mem_sUnion.mp h
    obtain ⟨a, ha⟩ := (hS U hU).2 ht
    exact ⟨a, mem_sUnion.mpr ⟨U, hU, ha⟩⟩

private theorem tail (p : Grid) : IsOpen (Ici (p : X)) :=
  ⟨IsUpperSet.Ici _, fun _ ↦ ⟨p, self_mem_Ici⟩⟩

private instance : PSpace X where
  isOpen_of_isGδ := by
    intro S h
    obtain ⟨U, ho, rfl⟩ := h.eq_iInter_nat
    refine ⟨isUpperSet_iInter (fun n ↦ (ho n).1), fun ht ↦ ?_⟩
    choose p hp using fun n ↦ (ho n).2 (mem_iInter.mp ht n)
    obtain ⟨a, ha⟩ := bound (fun n ↦ (p n).1) (by rw [cofA, mk_nat]; exact aleph0_lt_aleph_one)
    obtain ⟨b, hb⟩ := bound (fun n ↦ (p n).2) (by
      rw [cofB, mk_nat]
      exact aleph0_lt_aleph_one.trans (Order.lt_succ _))
    exact ⟨(a, b), mem_iInter.mpr fun n ↦
      (ho n).1 (WithTop.coe_le_coe.mpr ⟨(ha n).le, (hb n).le⟩) (hp n)⟩

private theorem no_limit {S : Type} [LinearOrder S] [Nonempty S] (p : S → Grid)
    (hc : Tendsto (fun s ↦ (p s : X)) atTop (𝓝 ⊤)) : False := by
  have stages (a : A) : ∃ s : S, ∀ t ≥ s, a ≤ (p t).1 := by
    obtain ⟨s, hst⟩ := eventually_atTop.mp
      (hc.eventually ((tail (a, ⊥)).mem_nhds (mem_Ici.mpr le_top)))
    refine ⟨s, fun t hts ↦ ?_⟩
    have he : ((a, ⊥) : Grid) ≤ p t :=
      WithTop.coe_le_coe.mp (hst t hts)
    exact he.1
  choose s hs' using stages
  obtain ⟨b, hb⟩ := bound (fun a ↦ (p (s a)).2) (by rw [sizeA, cofB]; exact Order.lt_succ _)
  obtain ⟨u, hu⟩ := eventually_atTop.mp
    (hc.eventually ((tail (⊥, b)).mem_nhds (mem_Ici.mpr le_top)))
  obtain ⟨a, ha⟩ := bound (fun _ : Unit ↦ (p u).1) (by
    rw [cofA]
    exact mk_le_aleph0.trans_lt aleph0_lt_aleph_one)
  have hl : u < s a := lt_of_not_ge fun he ↦ (ha ()).not_ge (hs' a u he)
  have he : ((⊥, b) : Grid) ≤ p (s a) :=
    WithTop.coe_le_coe.mp (hu (s a) hl.le)
  exact (hb a).not_ge he.2

private theorem not_radial : ¬RadialSpace X := by
  intro h
  let T := range fun p : Grid ↦ (p : X)
  have ht : ⊤ ∈ closure T := by
    apply mem_closure_iff.mpr
    intro U ho hu
    obtain ⟨p, hp⟩ := ho.2 hu
    exact ⟨_, hp, mem_range_self p⟩
  obtain ⟨S, hne, lo, wf, hs, hc⟩ := h.out T ⊤ ht
  choose p hp using fun s : S ↦ hs s.property
  exact no_limit p (hc.congr fun s ↦ (hp s).symm)

private theorem wqo : WellQuasiOrderedLE X := by
  refine ⟨fun f ↦ ?_⟩
  by_cases h : ∃ n, f (n+1) = ⊤
  · obtain ⟨n, hn⟩ := h
    exact ⟨n, n + 1, Nat.lt_succ_self _, hn.symm ▸ le_top⟩
  push Not at h
  let g (n) := (f (n+1)).untop (h n)
  obtain ⟨m, n, hmn, he⟩ := wellQuasiOrdered_le g
  refine ⟨m+1, n+1, Nat.succ_lt_succ hmn, ?_⟩
  simpa only [g, WithTop.coe_untop] using WithTop.coe_le_coe.mpr he

private instance : NoetherianSpace X := by
  rw [noetherianSpace_iff_isCompact]
  intro S
  let M := {x : X | Minimal (· ∈ S) x}
  have := wqo
  have hm : M.Finite := WellQuasiOrderedLE.finite_of_isAntichain (by
    intro x hx y hy hne hle
    exact hne (le_antisymm hle (hy.2 hx.1 hle)))
  refine isCompact_iff_finite_subcover.mpr fun U ho hcov ↦ ?_
  obtain ⟨t, ht⟩ := hm.isCompact.elim_finite_subcover U ho (fun _ h ↦ hcov h.1)
  refine ⟨t, fun x hx ↦ ?_⟩
  obtain ⟨y, hy, hmin⟩ := exists_minimal_le_of_wellFoundedLT (· ∈ S) x hx
  obtain ⟨i, hi, hu⟩ := mem_iUnion₂.mp (ht hmin)
  exact mem_iUnion₂.mpr ⟨i, hi, (ho i).1 hy hu⟩

private instance : HereditarilyLindelofSpace X :=
  ⟨fun S _ ↦ (noetherianSpace_iff_isCompact.mp inferInstance S).isLindelof⟩

private instance : LocallyCompactSpace X where
  local_compact_nhds _ N h := ⟨N, h, subset_rfl, noetherianSpace_iff_isCompact.mp inferInstance N⟩

private instance : CoreCompactSpace X := coreCompactSpace_of_locallyCompactSpace


/- On the longer axis each point has a linearly ordered principal ideal.
An order automorphism taking any such point off the axis would embed
the entire long axis into the short axis. -/
private theorem axes (e : Grid ≃o Grid) (b : B) :
    (e (⊥, b)).1 = ⊥ ∨ (e (⊥, b)).2 = ⊥ := by
  let p := e (⊥, b)
  have chain (x y : Grid) (hx : x ≤ p) (hy : y ≤ p) : x ≤ y ∨ y ≤ x := by
    have hx' : (e.symm x).1 ≤ ⊥ := (e.symm_apply_le.mpr hx).1
    have hy' : (e.symm y).1 ≤ ⊥ := (e.symm_apply_le.mpr hy).1
    rcases le_total (e.symm x).2 (e.symm y).2 with h | h
    · exact Or.inl (e.symm.le_iff_le.mp ⟨hx'.trans bot_le, h⟩)
    · exact Or.inr (e.symm.le_iff_le.mp ⟨hy'.trans bot_le, h⟩)
  rcases chain (p.1, ⊥) (⊥, p.2) ⟨le_rfl, bot_le⟩ ⟨bot_le, le_rfl⟩ with h | h
  · exact Or.inl (le_antisymm h.1 bot_le)
  · exact Or.inr (le_antisymm h.2 bot_le)

private theorem long_axis (e : Grid ≃o Grid) (b : B) : (e (⊥, b)).1 = ⊥ := by
  by_contra hn
  have short (c : B) : (e (⊥, c)).2 = ⊥ := by
    rcases axes e (max b c) with h | h
    · exact (hn (le_antisymm (((e.monotone
        (show ((⊥, b) : Grid) ≤ (⊥, max b c) from ⟨le_rfl, le_max_left _ _⟩)).1).trans h.le)
        bot_le)).elim
    · exact le_antisymm (((e.monotone
        (show ((⊥, c) : Grid) ≤ (⊥, max b c) from ⟨le_rfl, le_max_right _ _⟩)).2).trans h.le)
        bot_le
  have hi : Function.Injective (fun c : B ↦ (e (⊥, c)).1) := by
    intro x y h
    exact (Prod.mk.inj (e.injective (Prod.ext h ((short x).trans (short y).symm)))).2
  have hle := mk_le_of_injective hi
  rw [sizeA, sizeB] at hle
  exact (Order.lt_succ _).not_ge hle

private theorem axis_le (e : Grid ≃o Grid) (b : B) : (⊥, b) ≤ e (⊥, b) := by
  have h : StrictMono (fun c : B ↦ (e (⊥, c)).2) := by
    intro c d hcd
    refine lt_of_not_ge fun hdc ↦ hcd.not_ge (e.le_iff_le.mp
      (show e (⊥, d) ≤ e (⊥, c) from ?_)).2
    exact ⟨(long_axis e d).le.trans bot_le, hdc⟩
  exact ⟨bot_le, h.le_apply⟩

private theorem snd_fixed (e : Grid ≃o Grid) (p : Grid) : (e p).2 = p.2 := by
  have le (g : Grid ≃o Grid) (x : Grid) : x.2 ≤ (g x).2 :=
    ((axis_le g x.2).trans (g.monotone (show (⊥, x.2) ≤ x from ⟨bot_le, le_rfl⟩))).2
  exact le_antisymm (by simpa only [OrderIso.symm_apply_apply] using le e.symm (e p)) (le e p)

private theorem grid_fixed (e : Grid ≃o Grid) (p : Grid) : e p = p := by
  have le (g : Grid ≃o Grid) (x : Grid) : x ≤ g x := by
    have h : StrictMono (fun a : A ↦ (g (a, x.2)).1) := by
      intro a b hab
      refine lt_of_not_ge fun hba ↦ hab.not_ge (g.le_iff_le.mp
        (show g (b, x.2) ≤ g (a, x.2) from ?_)).1
      exact ⟨hba, by rw [snd_fixed, snd_fixed]⟩
    exact ⟨h.le_apply, (snd_fixed g x).ge⟩
  exact le_antisymm (by simpa only [OrderIso.symm_apply_apply] using le e.symm (e p)) (le e p)

private theorem fixed (e : X ≃o X) (x : X) : e x = x := by
  induction x using WithTop.recTopCoe with
  | top => exact e.map_top
  | coe p =>
    have maps (g : X ≃o X) (q : Grid) : ∃ r : Grid, g q = r := by
      have hl := g.strictMono (WithTop.coe_lt_top q)
      rw [g.map_top] at hl
      exact ⟨_, (WithTop.coe_untop _ hl.ne).symm⟩
    choose f hf using maps e
    choose r hr using maps e.symm
    let g : Grid ≃o Grid := {
      toFun := f
      invFun := r
      left_inv := fun q ↦ WithTop.coe_injective (by
        rw [← hr, ← hf, OrderIso.symm_apply_apply])
      right_inv := fun q ↦ WithTop.coe_injective (by
        rw [← hf, ← hr, OrderIso.apply_symm_apply])
      map_rel_iff' := by
        intro a b
        change f a ≤ f b ↔ a ≤ b
        rw [← WithTop.coe_le_coe, ← hf, ← hf, e.le_iff_le, WithTop.coe_le_coe] }
    exact (hf p).trans (congrArg (fun q : Grid ↦ (q : X)) (grid_fixed g p))

private theorem order (x y : X) : x ≤ y ↔ ∀ U : Set X, IsOpen U → x ∈ U → y ∈ U := by
  refine ⟨fun h _ ho ↦ ho.1 h, fun h ↦ ?_⟩
  induction x using WithTop.recTopCoe with
  | coe a => exact h _ (tail a) self_mem_Ici
  | top =>
    induction y using WithTop.recTopCoe with
    | top => exact le_rfl
    | coe b =>
      obtain ⟨c, hc⟩ := exists_gt b.2
      have he : ((⊥, c) : Grid) ≤ b :=
        WithTop.coe_le_coe.mp (h _ (tail (⊥, c)) (mem_Ici.mpr le_top))
      exact (hc.not_ge he.2).elim

private instance : RigidSpace X where
  out e := by
    have mono (f : X ≃ₜ X) {x y} (h : x ≤ y) : f x ≤ f y :=
      (order _ _).mpr fun U ho hx ↦ (order _ _).mp h _ (ho.preimage f.continuous) hx
    let g : X ≃o X := {
      toEquiv := e.toEquiv
      map_rel_iff' := by
        intro x y
        change e x ≤ e y ↔ x ≤ y
        exact ⟨fun h ↦ by simpa only [Homeomorph.symm_apply_apply] using mono e.symm h, mono e⟩ }
    exact Homeomorph.ext (fixed g)

public section

/-- TBE-OP-9020. Noetherian, P-space, not radial. -/
theorem op9020 : Curated100Frontier9020 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-9248. Noetherian, rigid, not radial. -/
theorem op9248 : Curated100Frontier9248 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-9568. Locally compact, P-space, not radial. -/
theorem op9568 : Curated100Frontier9568 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-9981. P-space, rigid, not radial. -/
theorem op9981 : Curated100Frontier9981 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-10081. Core-compact, P-space, not radial. -/
theorem op10081 : Curated100Frontier10081 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

/-- TBE-OP-10441. Hereditarily Lindelöf, P-space, not radial. -/
theorem op10441 : Curated100Frontier10441 :=
  ⟨X, inferInstance, inferInstance, inferInstance, not_radial⟩

end

end TopologyByExample.OpenProblems.Solutions.OrdinalGrid

end _Consolidated_004

-- Source: SubmetricBouquets.lean
section _Consolidated_005

/-!
# Submetrizable bouquets with a dispersion point

Start with the project's countable complement extension of the real
line. Delete a translate of the rationals by an irrational number.
The remainder is totally disconnected, yet the rational tails still
obstruct countable metacompactness. Countable sets are closed, and
regular open sets come from ordinary open sets.

Index copies of a pointed metric space by this remainder times the
rationals. Identify their distinguished points to form a bouquet with
the quotient topology. Scaling the two real coordinates of the index
by distance to the distinguished point gives a continuous injection
into a metrizable space. Away from this point one sees an open product
and, inside it, a closed copy of the remainder.

Use the Knaster–Kuratowski fan to obtain a dispersion point. Using
intervals instead gives a contractible space with the same obstructions.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.SubmetricBouquets

open FrontierMined CountableComplementExtension

private abbrev R := CountableComplementExtension
private noncomputable def cuts := range (fun q : ℚ ↦ Real.sqrt 2 + (q : ℝ))
private noncomputable def D : Set R := (toReal ⁻¹' cuts)ᶜ

private theorem open_D : IsOpen D :=
  (isClosed_preimage_of_countable (countable_range _)).isOpen_compl

private theorem tail_mem (n) : rationalTail n ⊆ D := by
  rintro _ ⟨q, _, rfl⟩ ⟨r, hr⟩
  exact (irrational_sqrt_two.add_ratCast r) ⟨q, by simpa using hr.symm⟩

private instance : Nonempty D :=
  ⟨_, tail_mem 0 ⟨0, Nat.zero_le _, rfl⟩⟩

private def val (x : D) := toReal x.val

private theorem inj : Function.Injective val := toReal.injective.comp Subtype.val_injective

private theorem cont : Continuous val := continuous_toReal.comp continuous_subtypeVal

private theorem submetric {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    [MetrizableSpace B] {f : A → B} (hi : Function.Injective f) (hc : Continuous f) :
    SubmetrizableSpace A := by
  refine ⟨_, continuous_iff_le_induced.mp hc, ?_⟩
  let : TopologicalSpace A := induced f inferInstance
  exact (IsEmbedding.induced hi).metrizableSpace

private instance : SubmetrizableSpace D := submetric inj cont

private instance : TotallyDisconnectedSpace D := by
  refine ⟨fun s _ hs ↦ ?_⟩
  have ht := hs.image val cont.continuousOn
  have le (x y : D) (hx : x ∈ s) (hy : y ∈ s) : val x ≤ val y := by
    by_contra! h
    obtain ⟨q, hq, hr⟩ := exists_rat_btwn (sub_lt_sub_right h (Real.sqrt 2))
    obtain ⟨z, _, hz⟩ := ht.Icc_subset (mem_image_of_mem val hy) (mem_image_of_mem val hx)
      (show Real.sqrt 2 + (q : ℝ) ∈ Icc _ _ from ⟨by linarith, by linarith⟩)
    exact z.property ⟨q, hz.symm⟩
  exact fun x hx y hy ↦ inj (le_antisymm (le x y hx hy) (le y x hy hx))

private theorem trace {W : Set D} (hw : IsOpen W) :
    ∃ U : Set ℝ, IsOpen U ∧ ∃ C : Set ℝ, C.Countable ∧ W = val ⁻¹' (U \ C) := by
  obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hw
  obtain ⟨U, hu, C, hc, rfl⟩ := CountableComplementExtension.isOpen_iff.mp hv
  exact ⟨U, hu, C, hc, rfl⟩

private theorem closed_countable {C : Set D} (hc : C.Countable) : IsClosed C := by
  have h : IsClosed (val ⁻¹' (val '' C)) :=
    (isClosed_preimage_of_countable (hc.image val)).preimage continuous_subtypeVal
  rwa [preimage_image_eq _ inj] at h

private theorem witness {U C : Set ℝ} (hu : IsOpen U) (hn : U.Nonempty) (hc : C.Countable) :
    ∃ x : D, val x ∈ U ∧ val x ∉ C := by
  obtain ⟨x, hx, hy⟩ := ((hc.union (show cuts.Countable from countable_range _)).dense_compl
    ℝ).inter_open_nonempty U hu hn
  refine ⟨⟨toReal.symm x, ?_⟩, ?_, ?_⟩
  · exact fun h ↦ hy (.inr (by simpa using (show toReal (toReal.symm x) ∈ cuts from h)))
  · simpa only [val, Equiv.apply_symm_apply] using hx
  · simpa only [val, Equiv.apply_symm_apply] using (show x ∉ C from fun h ↦ hy (.inl h))

private theorem thick {U C : Set ℝ} (hu : IsOpen U) (hc : C.Countable) :
    val ⁻¹' U ⊆ closure (val ⁻¹' (U \ C)) := by
  intro x hx
  refine mem_closure_iff.mpr ?_
  intro W hw hxw
  obtain ⟨V, hv, F, hf, rfl⟩ := trace hw
  obtain ⟨y, ⟨hyu, hyv⟩, hy⟩ := witness (hu.inter hv) ⟨_, hx, hxw.1⟩ (hc.union hf)
  exact ⟨y, ⟨hyv, fun h ↦ hy (.inr h)⟩, hyu, fun h ↦ hy (.inl h)⟩

private theorem not_semi : ¬SemiregularSpace D := by
  intro h
  let A := val ⁻¹' range ((↑) : ℚ → ℝ)
  have ha : A.Countable := (countable_range _).preimage inj
  obtain ⟨x, _, hx⟩ := witness isOpen_univ univ_nonempty (countable_range ((↑) : ℚ → ℝ))
  obtain ⟨V, hv, hxv, hs⟩ := h.isTopologicalBasis.isOpen_iff.mp
    (closed_countable ha).isOpen_compl x hx
  obtain ⟨U, hu, C, hc, rfl⟩ := trace (IsRegularOpen.isOpen hv)
  have sub := interior_maximal (thick hu hc) (hu.preimage cont)
  rw [show interior (closure _) = _ from hv] at sub
  obtain ⟨y, hy, q, rfl⟩ := Rat.denseRange_cast.inter_open_nonempty U hu ⟨_, hxv.1⟩
  let z : D := ⟨_, tail_mem 0 ⟨q, Nat.zero_le _, rfl⟩⟩
  have eq : val z = (q : ℝ) := by simp only [val, Equiv.apply_symm_apply, z]
  exact hs (sub (show val z ∈ U from eq.symm ▸ hy)) ⟨q, eq.symm⟩

private theorem not_cm : ¬CountablyMetacompactSpace D := by
  have : BaireSpace R := CountableComplementExtension.baireSpace
  have : BaireSpace D := open_D.baireSpace
  let F (n : ℕ) := (Subtype.val : D → R) ⁻¹' rationalTail n
  refine not_countablyMetacompactSpace_of_dense_traces id continuous_id F
    (fun n ↦ (isClosed_rationalTail n).preimage continuous_subtypeVal)
    (fun _ _ h ↦ preimage_mono (antitone_rationalTail h)) ?_ ?_
  · simp only [← preimage_iInter, iInter_rationalTail, preimage_empty, F]
  · intro n W hw hs
    change Dense W
    obtain ⟨U, hu, C, hc, rfl⟩ := trace hw
    have hd : Dense U := (dense_image_rationalTail n).mono (by
      rintro _ ⟨y, hy, rfl⟩
      exact (hs (show (⟨y, tail_mem n hy⟩ : D) ∈ F n from hy)).1)
    intro x
    refine mem_closure_iff.mpr ?_
    intro V hv hx
    obtain ⟨Z, hz, E, he, rfl⟩ := trace hv
    obtain ⟨y, hyz, hyu⟩ := hd.inter_open_nonempty Z hz ⟨_, hx.1⟩
    obtain ⟨z, ⟨hzu, hzz⟩, h⟩ := witness (hu.inter hz) ⟨y, hyu, hyz⟩ (hc.union he)
    exact ⟨z, ⟨hzz, fun k ↦ h (.inr k)⟩, hzu, fun k ↦ h (.inl k)⟩


private theorem not_tight : ¬CountablyTightSpace D := by
  intro h
  obtain ⟨x⟩ := (inferInstance : Nonempty D)
  have hcl : x ∈ closure ({x}ᶜ : Set D) := by
    refine mem_closure_iff.mpr ?_
    intro U hu hx
    obtain ⟨V, hv, C, hc, rfl⟩ := trace hu
    obtain ⟨y, hy, hn⟩ := witness hv ⟨_, hx.1⟩ (hc.insert (val x))
    exact ⟨y, ⟨hy, fun h ↦ hn (.inr h)⟩, fun he ↦ hn (.inl (congrArg val he))⟩
  obtain ⟨C, hs, hc, hx⟩ := h.out _ _ hcl
  rw [(closed_countable hc).closure_eq] at hx
  exact hs hx rfl

private theorem not_sep : ¬SeparableSpace D := by
  intro h
  obtain ⟨C, hc, hd⟩ := exists_countable_dense D
  obtain ⟨x, _, hx⟩ := witness isOpen_univ univ_nonempty (hc.image val)
  exact hx (mem_image_of_mem val (show x ∈ C from (closed_countable hc).closure_eq ▸ hd x))

private instance : HereditarilyLindelofSpace D := by
  refine ⟨fun S _ ↦ isLindelof_iff_countable_subcover.mpr fun {ι} W hw hcov ↦ ?_⟩
  choose U hu C hc he using fun i ↦ trace (hw i)
  obtain ⟨T, ht, heq⟩ := isOpen_iUnion_countable U hu
  have hsmall : (S \ ⋃ i ∈ T, W i).Countable := by
    refine ((ht.biUnion fun i _ ↦ hc i).preimage inj).mono ?_
    rintro x ⟨hx, hn⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
    rw [he i] at hi
    have h : val x ∈ ⋃ i ∈ T, U i := by rw [heq]; exact mem_iUnion.mpr ⟨_, hi.1⟩
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp h
    refine mem_iUnion₂.mpr ⟨j, hj, ?_⟩
    by_contra h
    exact hn (mem_iUnion₂.mpr ⟨j, hj, by rw [he]; exact ⟨hxj, h⟩⟩)
  obtain ⟨T', ht', he'⟩ := hsmall.isLindelof.elim_countable_subcover W hw
    (sdiff_subset.trans hcov)
  refine ⟨T ∪ T', ht.union ht', fun x hx ↦ ?_⟩
  by_cases h : x ∈ ⋃ i ∈ T, W i
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨i, .inl hi, hxi⟩
  obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp (he' ⟨hx, h⟩)
  exact mem_iUnion₂.mpr ⟨i, .inr hi, hxi⟩

private abbrev Y := D × ℚ

variable {K : Type} [MetricSpace K] (p : K)

private inductive Bouquet (p : K)
  | apex
  | branch (z : Y × {x : K // x ≠ p})

namespace Bouquet

private noncomputable def q (z : Y × K) : Bouquet p :=
  open Classical in if h : z.2 = p then apex else branch (z.1, ⟨z.2, h⟩)

private noncomputable instance : TopologicalSpace (Bouquet p) :=
  coinduced (q p) inferInstance

omit [MetricSpace K] in
@[simp] private theorem q_apex (y : Y) : q p (y, p) = apex := by simp only [q, ↓reduceDIte]

omit [MetricSpace K] in
private theorem q_branch (z : Y × {x : K // x ≠ p}) :
    q p (z.1, z.2.val) = branch z := by simp only [q, ne_eq, z.2.property, ↓reduceDIte,
        Subtype.coe_eta, Prod.mk.eta]

private theorem quot : IsQuotientMap (q p) := by
  refine ⟨⟨rfl⟩, ?_⟩
  rintro (_ | z)
  · obtain ⟨y⟩ := (inferInstance : Nonempty Y)
    exact ⟨(y, p), q_apex _ _⟩
  · exact ⟨_, q_branch p z⟩

private theorem branch_open : IsOpenEmbedding (branch (p := p)) := by
  let f := Prod.map (id : Y → Y) (Subtype.val : {x : K // x ≠ p} → K)
  have hf : IsOpenEmbedding f := IsOpenEmbedding.id.prodMap
    (isClosed_singleton (x := p)).isOpen_compl.isOpenEmbedding_subtypeVal
  have hc : Continuous (branch (p := p)) := by
    exact ((quot p).continuous.comp hf.continuous).congr (fun z ↦ q_branch p z)
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap hc
    (fun _ _ h ↦ by cases h; rfl) ?_
  intro U hu
  have he : q p ⁻¹' (branch '' U) = f '' U := by
    ext ⟨y,x⟩
    constructor
    · rintro ⟨z, hz, eq⟩
      by_cases h : x = p
      · subst x; rw [q_apex] at eq; cases eq
      rw [show q p (y,x) = branch (y, ⟨x,h⟩) from q_branch p (y, ⟨x,h⟩)] at eq
      cases eq
      exact ⟨_, hz, rfl⟩
    · rintro ⟨z, hz, hz'⟩
      rw [← hz']
      exact ⟨z, hz, (q_branch p z).symm⟩
  exact (quot p).isOpen_preimage.mp (by rw [he]; exact hf.isOpenMap _ hu)


private noncomputable def embed : Bouquet p → K × ℝ × ℝ
  | apex => (p, 0, 0)
  | branch z => (z.2.val, dist z.2.val p * val z.1.1, dist z.2.val p * (z.1.2 : ℝ))

private instance : SubmetrizableSpace (Bouquet p) := by
  refine submetric (f := embed p) ?_ ?_
  · rintro (_ | ⟨⟨a,b⟩, x⟩) (_ | ⟨⟨c,d⟩, y⟩) h
    · rfl
    · exact (y.property (congrArg Prod.fst h).symm).elim
    · exact (x.property (congrArg Prod.fst h)).elim
    · have e : x = y := Subtype.ext (congrArg Prod.fst h)
      subst y
      have hn := (dist_pos.mpr x.property).ne'
      have ea : a = c := inj (mul_left_cancel₀ hn (congrArg (fun z ↦ z.2.1) h))
      have eb : b = d := Rat.cast_injective (mul_left_cancel₀ hn (congrArg (fun z ↦ z.2.2) h))
      rw [ea, eb]
  · apply (quot p).continuous_iff.mpr
    have h : Continuous fun z : Y × K ↦
        (z.2, dist z.2 p * val z.1.1, dist z.2 p * (z.1.2 : ℝ)) := by
      have hv := cont
      fun_prop
    apply h.congr
    rintro ⟨y,x⟩
    by_cases e : x = p
    · subst x; simp only [dist_self, zero_mul, Function.comp_apply, embed, q_apex]
    · rw [Function.comp_apply, show q p (y,x) = branch (y, ⟨x,e⟩) from q_branch p (y, ⟨x,e⟩)]
      rfl

variable [Nontrivial K]

private theorem slice : ∃ f : D → Bouquet p, IsClosedEmbedding f := by
  obtain ⟨x, hx⟩ := exists_ne p
  let f (y : D) := branch (p := p) ((y, 0), ⟨x,hx⟩)
  have hf : IsEmbedding f := (branch_open p).isEmbedding.comp
    ((isEmbedding_prodMkLeft (⟨x,hx⟩ : {z : K // z ≠ p})).comp (isEmbedding_prodMkLeft 0))
  refine ⟨f, hf, (quot p).isClosed_preimage.mp ?_⟩
  have eq : q p ⁻¹' range f = (fun z : Y × K ↦ (z.1.2, z.2)) ⁻¹' {(0,x)} := by
    ext ⟨⟨a,b⟩,y⟩
    constructor
    · rintro ⟨d, hd⟩
      by_cases e : y = p
      · subst y; rw [q_apex] at hd; cases hd
      rw [show q p ((a,b),y) = branch ((a,b),⟨y,e⟩) from q_branch p ((a,b),⟨y,e⟩)] at hd
      cases hd
      rfl
    · intro h
      change (b,y) = (0,x) at h
      cases h
      exact ⟨a, (q_branch p ((a,0),⟨x,hx⟩)).symm⟩
  rw [eq]
  exact isClosed_singleton.preimage (continuous_fst.snd.prodMk continuous_snd)

private theorem nonsemiregular : ¬SemiregularSpace (Bouquet p) := by
  intro h
  obtain ⟨x,hx⟩ := exists_ne p
  have : Nonempty {x : K // x ≠ p} := ⟨x,hx⟩
  have : SemiregularSpace (Y × {x : K // x ≠ p}) :=
    SemiregularSpace.of_isOpenEmbedding (branch_open p)
  have : SemiregularSpace Y := Factors.Product.semiregular_left (Y := {x : K // x ≠ p})
  exact not_semi (Factors.Product.semiregular_left (Y := ℚ))

private theorem noncm : ¬CountablyMetacompactSpace (Bouquet p) := by
  intro h
  obtain ⟨_, hf⟩ := slice p
  exact not_cm hf.countablyMetacompactSpace

private theorem nontight : ¬CountablyTightSpace (Bouquet p) := by
  intro h
  obtain ⟨f, hf⟩ := slice p
  apply not_tight
  refine ⟨fun A x hx ↦ ?_⟩
  rw [hf.isInducing.closure_eq_preimage_closure_image] at hx
  obtain ⟨C, hs, hc, he⟩ := h.out _ _ hx
  refine ⟨f ⁻¹' C, (preimage_mono hs).trans (preimage_image_eq _ hf.injective).subset,
    hc.preimage hf.injective, ?_⟩
  rw [hf.isInducing.closure_eq_preimage_closure_image,
    image_preimage_eq_of_subset (hs.trans (image_subset_range _ _))]
  exact he


private instance : Nontrivial (Bouquet p) := by
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  obtain ⟨x,hx⟩ := exists_ne p
  exact ⟨apex, branch (y,⟨x,hx⟩), by intro h; cases h⟩

omit [Nontrivial K] [MetricSpace K] in
private theorem punctured :
    branch '' (univ : Set (Y × {x : K // x ≠ p})) = ({apex}ᶜ : Set (Bouquet p)) := by
  ext z
  constructor
  · rintro ⟨_, _, rfl⟩ h
    cases h
  · intro h
    cases z with
    | apex => exact (h rfl).elim
    | branch z => exact ⟨z, trivial, rfl⟩

omit [Nontrivial K] in
private instance [PreconnectedSpace K] : PreconnectedSpace (Bouquet p) where
  isPreconnected_univ := by
    let f (y : Y) := fun x ↦ q p (y,x)
    have he : ⋃ y, range (f y) = univ := by
      refine eq_univ_of_forall fun x ↦ ?_
      obtain ⟨⟨y,z⟩,rfl⟩ := (quot p).surjective x
      exact mem_iUnion.mpr ⟨y, z, rfl⟩
    rw [← he]
    exact isPreconnected_iUnion ⟨apex, mem_iInter.mpr fun y ↦ ⟨p, q_apex p y⟩⟩
      fun y ↦ isPreconnected_range
        ((quot p).continuous.comp (continuous_const.prodMk continuous_id))

omit [Nontrivial K] in
private theorem dispersion [PreconnectedSpace K] [TotallyDisconnectedSpace {x : K // x ≠ p}] :
    HasDispersionPoint (Bouquet p) where
  exists_point := by
    refine ⟨apex, ?_⟩
    rw [← punctured p]
    exact (branch_open p).isEmbedding.isTotallyDisconnected_image.mpr
      (isTotallyDisconnected_of_totallyDisconnectedSpace _)

private theorem meagre [PreconnectedSpace K] : IsMeagre (univ : Set (Bouquet p)) := by
  have hr : IsMeagre (univ : Set ℚ) := by
    have he : ⋃ x : ℚ, ({x} : Set ℚ) = univ :=
      eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x,rfl⟩
    rw [← he]
    refine isMeagre_iUnion fun x ↦ IsNowhereDense.isMeagre ?_
    rw [IsNowhereDense, isClosed_singleton.closure_eq, interior_singleton]
  have hm : IsMeagre ({apex}ᶜ : Set (Bouquet p)) := by
    rw [← punctured p]
    apply (branch_open p).isInducing.isMeagre_image
    exact hr.preimage_of_isOpenMap continuous_fst.snd (isOpenMap_snd.comp isOpenMap_fst)
  have ha : IsNowhereDense ({apex} : Set (Bouquet p)) := by
    rw [IsNowhereDense, isClosed_singleton.closure_eq]
    by_contra hn
    obtain ⟨x,hx⟩ := ne_empty_iff_nonempty.mp hn
    have ex : x = apex := interior_subset hx
    subst x
    have ho : IsOpen ({apex} : Set (Bouquet p)) :=
      isOpen_iff_mem_nhds.mpr (by rintro _ rfl; exact mem_interior_iff_mem_nhds.mp hx)
    have he := IsClopen.eq_univ (show IsClopen ({apex} : Set (Bouquet p)) from
      ⟨isClosed_singleton, ho⟩) (singleton_nonempty _)
    obtain ⟨y, hy⟩ := exists_ne (apex : Bouquet p)
    exact hy (show y ∈ ({apex} : Set (Bouquet p)) by rw [he]; trivial)
  simpa only [sup_compl_eq_top, top_eq_univ] using ha.isMeagre.union hm

private theorem nonreg : ¬RegularSpace (Bouquet p) := fun _ ↦ nonsemiregular p inferInstance
private theorem noncr : ¬CompletelyRegularSpace (Bouquet p) := fun _ ↦ nonreg p inferInstance
private theorem nonreal : ¬RealcompactSpace (Bouquet p) := fun _ ↦ nonreg p inferInstance
private theorem nonnormal : ¬NormalSpace (Bouquet p) := fun _ ↦ nonreg p inferInstance
private theorem noncn : ¬CompletelyNormalSpace (Bouquet p) := fun _ ↦ nonnormal p inferInstance
private theorem nonpn : ¬PerfectlyNormalSpace (Bouquet p) := fun _ ↦ nonnormal p inferInstance
private theorem nonmetric : ¬MetrizableSpace (Bouquet p) := fun _ ↦ nonreg p inferInstance
private theorem nonmeta : ¬MetacompactSpace (Bouquet p) := fun _ ↦ noncm p inferInstance
private theorem nonpara : ¬ParacompactSpace (Bouquet p) := fun _ ↦ nonmeta p inferInstance
private theorem nonhp : ¬HereditarilyParacompactSpace (Bouquet p) :=
  fun _ ↦ nonpara p CompactHausdorff.hereditarilyParacompact_paracompact
private theorem noncp : ¬CountablyParacompactSpace (Bouquet p) := fun _ ↦ noncm p inferInstance
private theorem nonseq : ¬SequentialSpace (Bouquet p) :=
  fun _ ↦ nontight p CompactHausdorff.sequential_countablyTight
private theorem nonfu : ¬FrechetUrysohnSpace (Bouquet p) := fun _ ↦ nonseq p inferInstance
private theorem nonrad : ¬RadialSpace (Bouquet p) :=
  fun _ ↦ nonfu p RadialSpace.frechetUrysohn_of_submetrizable
private theorem nonfirst : ¬FirstCountableTopology (Bouquet p) := fun _ ↦ nonfu p inferInstance
private theorem nonsigma : ¬SigmaLocallyFiniteBase (Bouquet p) := fun _ ↦ nonfirst p inferInstance

end Bouquet

open _root_.TopologyByExample.OpenProblems.Solutions.SubmetricBouquets.Bouquet

private abbrev C := Bouquet (0 : I)

private instance : ContractibleSpace C := by
  let H (z : I × C) : C := match z.2 with
    | apex => apex
    | branch u => q 0 (u.1, unitInterval.symm z.1 * u.2.val)
  have eq (t : I) (z : Y × I) :
      H (t, q 0 z) = q 0 (z.1, unitInterval.symm t * z.2) := by
    rcases z with ⟨y,x⟩
    by_cases h : x = 0
    · subst x; simp only [ne_eq, q_apex, mul_zero, H]
    rw [show q 0 (y,x) = branch (y,⟨x,h⟩) from q_branch 0 (y,⟨x,h⟩)]
  have hc : Continuous H := by
    apply (quot (0 : I)).continuous_lift_prod_right
    simp_rw [eq]
    exact (quot (0 : I)).continuous.comp (continuous_snd.fst.prodMk
      ((unitInterval.continuous_symm.comp continuous_fst).mul continuous_snd.snd))
  refine (contractible_iff_id_nullhomotopic C).mpr ⟨apex, ⟨{
    toContinuousMap := ⟨H, hc⟩
    map_zero_left := ?_
    map_one_left := ?_ }⟩⟩
  · intro x
    obtain ⟨z,rfl⟩ := (quot (0 : I)).surjective x
    change H (0, q 0 z) = q 0 z
    rw [eq, unitInterval.symm_zero, one_mul]
  · intro x
    obtain ⟨z,rfl⟩ := (quot (0 : I)).surjective x
    change H (1, q 0 z) = apex
    rw [eq, unitInterval.symm_one, zero_mul, q_apex]

private instance : InjectivelyPathConnectedSpace C
    := injectivelyPathConnectedSpace_of_t2_pathPreconnected

open KnasterKuratowski

private abbrev F := Bouquet apexPt

private instance : PreconnectedSpace KnasterKuratowskiFan :=
  KnasterKuratowskiFan.preconnectedSpace

private instance : Nontrivial KnasterKuratowskiFan := by
  refine ⟨toFan baseParam, apexPt, ?_⟩
  change toFan baseParam ∈ ({apexPt}ᶜ : Set KnasterKuratowskiFan)
  rw [← range_toFan]
  exact mem_range_self _

private instance : HasDispersionPoint F := by
  have : TotallyDisconnectedSpace {x : KnasterKuratowskiFan // x ≠ apexPt} :=
    KnasterKuratowskiFan.totallyDisconnectedSpace_compl_apex
  exact dispersion _

private theorem nonbaire : ¬BaireSpace F :=
  fun _ ↦ not_isMeagre_of_isOpen isOpen_univ univ_nonempty (meagre apexPt)

private theorem nonhs : ¬HereditarilySeparableSpace D :=
  fun _ ↦ not_sep CompactHausdorff.hereditarilySeparable_separable

public section

/-- TBE-OP-8145. With a dispersion point, submetrizable, not regular. -/
theorem op8145 : Curated100Frontier8145 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonreg apexPt⟩

/-- TBE-OP-8158. With a dispersion point, submetrizable, not completely regular. -/
theorem op8158 : Curated100Frontier8158 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncr apexPt⟩

/-- TBE-OP-8202. With a dispersion point, submetrizable, not normal. -/
theorem op8202 : Curated100Frontier8202 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonnormal apexPt⟩

/-- TBE-OP-8321. With a dispersion point, submetrizable, not semiregular. -/
theorem op8321 : Curated100Frontier8321 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonsemiregular apexPt⟩

/-- TBE-OP-8344. With a dispersion point, submetrizable, not metrizable. -/
theorem op8344 : Curated100Frontier8344 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonmetric apexPt⟩

/-- TBE-OP-8466. With a dispersion point, submetrizable, not paracompact. -/
theorem op8466 : Curated100Frontier8466 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonpara apexPt⟩

/-- TBE-OP-8481. Functionally Hausdorff, with a dispersion point, meagre. -/
theorem op8481 : Curated100Frontier8481 :=
  ⟨F, inferInstance, inferInstance, inferInstance, not_not.mpr (meagre apexPt)⟩

/-- TBE-OP-8529. Contractible, submetrizable, not semiregular. -/
theorem op8529 : Curated100Frontier8529 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-8590. With a dispersion point, submetrizable, not hereditarily paracompact. -/
theorem op8590 : Curated100Frontier8590 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonhp apexPt⟩

/-- TBE-OP-8599. Biconnected, submetrizable, not regular. -/
theorem op8599 : Curated100Frontier8599 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonreg apexPt⟩

/-- TBE-OP-8618. Biconnected, submetrizable, not completely regular. -/
theorem op8618 : Curated100Frontier8618 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncr apexPt⟩

/-- TBE-OP-8717. With a dispersion point, submetrizable, not countably metacompact. -/
theorem op8717 : Curated100Frontier8717 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncm apexPt⟩

/-- TBE-OP-8757. With a dispersion point, submetrizable, not countably paracompact. -/
theorem op8757 : Curated100Frontier8757 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncp apexPt⟩

/-- TBE-OP-8791. Biconnected, submetrizable, not semiregular. -/
theorem op8791 : Curated100Frontier8791 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonsemiregular apexPt⟩

/-- TBE-OP-8797. Contractible, functionally Hausdorff, not semiregular. -/
theorem op8797 : Curated100Frontier8797 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-8804. With a dispersion point, submetrizable, not metacompact. -/
theorem op8804 : Curated100Frontier8804 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonmeta apexPt⟩

/-- TBE-OP-8805. With a dispersion point, submetrizable, not sequential. -/
theorem op8805 : Curated100Frontier8805 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonseq apexPt⟩

/-- TBE-OP-8864. With a dispersion point, submetrizable, not Fréchet–Urysohn. -/
theorem op8864 : Curated100Frontier8864 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonfu apexPt⟩

/-- TBE-OP-8929. With a dispersion point, submetrizable, not completely normal. -/
theorem op8929 : Curated100Frontier8929 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncn apexPt⟩

/-- TBE-OP-8934. With a dispersion point, submetrizable, not first countable. -/
theorem op8934 : Curated100Frontier8934 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonfirst apexPt⟩

/-- TBE-OP-8987. With a dispersion point, submetrizable, not countably tight. -/
theorem op8987 : Curated100Frontier8987 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nontight apexPt⟩

/-- TBE-OP-9060. Contractible, Urysohn, not semiregular. -/
theorem op9060 : Curated100Frontier9060 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9095. Simply connected, submetrizable, not semiregular. -/
theorem op9095 : Curated100Frontier9095 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9119. Contractible, Hausdorff, not semiregular. -/
theorem op9119 : Curated100Frontier9119 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9124. With a dispersion point, submetrizable, not perfectly normal. -/
theorem op9124 : Curated100Frontier9124 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonpn apexPt⟩

/-- TBE-OP-9142. Simply connected, Hausdorff, not semiregular. -/
theorem op9142 : Curated100Frontier9142 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9242. With a dispersion point, submetrizable, not radial. -/
theorem op9242 : Curated100Frontier9242 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonrad apexPt⟩

/-- TBE-OP-9271. Biconnected, submetrizable, not countably metacompact. -/
theorem op9271 : Curated100Frontier9271 :=
  ⟨F, inferInstance, inferInstance, inferInstance, noncm apexPt⟩

/-- TBE-OP-9404. Functionally Hausdorff, simply connected, not semiregular. -/
theorem op9404 : Curated100Frontier9404 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9410. With a dispersion point, submetrizable, without a $σ$-locally finite base. -/
theorem op9410 : Curated100Frontier9410 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonsigma apexPt⟩

/-- TBE-OP-9460. Simply connected, Urysohn, not semiregular. -/
theorem op9460 : Curated100Frontier9460 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonsemiregular (0 : I)⟩

/-- TBE-OP-9621. With a dispersion point, submetrizable, meagre. -/
theorem op9621 : Curated100Frontier9621 :=
  ⟨F, inferInstance, inferInstance, inferInstance, not_not.mpr (meagre apexPt)⟩

/-- TBE-OP-9785. Biconnected, submetrizable, not realcompact. -/
theorem op9785 : Curated100Frontier9785 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonreal apexPt⟩

/-- TBE-OP-9818. Simply connected, submetrizable, not realcompact. -/
theorem op9818 : Curated100Frontier9818 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonreal (0 : I)⟩

/-- TBE-OP-9849. Contractible, submetrizable, not regular. -/
theorem op9849 : Curated100Frontier9849 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonreg (0 : I)⟩

/-- TBE-OP-9886. Simply connected, submetrizable, not completely regular. -/
theorem op9886 : Curated100Frontier9886 :=
  ⟨C, inferInstance, inferInstance, inferInstance, noncr (0 : I)⟩

/-- TBE-OP-9889. Hereditarily Lindelöf, Urysohn, not countably tight. -/
theorem op9889 : Curated100Frontier9889 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-9920. Functionally Hausdorff, hereditarily Lindelöf, not countably tight. -/
theorem op9920 : Curated100Frontier9920 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-9994. Hereditarily Lindelöf, Hausdorff, not countably tight. -/
theorem op9994 : Curated100Frontier9994 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10129. Contractible, submetrizable, not completely regular. -/
theorem op10129 : Curated100Frontier10129 :=
  ⟨C, inferInstance, inferInstance, inferInstance, noncr (0 : I)⟩

/-- TBE-OP-10144. Simply connected, submetrizable, not regular. -/
theorem op10144 : Curated100Frontier10144 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonreg (0 : I)⟩

/-- TBE-OP-10235. Biconnected, submetrizable, not Baire. -/
theorem op10235 : Curated100Frontier10235 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonbaire⟩

/-- TBE-OP-10283. Arc connected, submetrizable, not countably tight. -/
theorem op10283 : Curated100Frontier10283 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nontight (0 : I)⟩

/-- TBE-OP-10307. Contractible, submetrizable, not realcompact. -/
theorem op10307 : Curated100Frontier10307 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nonreal (0 : I)⟩

/-- TBE-OP-10325. With a dispersion point, submetrizable, not realcompact. -/
theorem op10325 : Curated100Frontier10325 :=
  ⟨F, inferInstance, inferInstance, inferInstance, nonreal apexPt⟩

/-- TBE-OP-10380. Hereditarily Lindelöf, totally disconnected, not countably tight. -/
theorem op10380 : Curated100Frontier10380 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10463. Hereditarily Lindelöf, submetrizable, not countably tight. -/
theorem op10463 : Curated100Frontier10463 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_tight⟩

/-- TBE-OP-10573. Contractible, submetrizable, not countably tight. -/
theorem op10573 : Curated100Frontier10573 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nontight (0 : I)⟩

/-- TBE-OP-10704. Simply connected, submetrizable, not countably tight. -/
theorem op10704 : Curated100Frontier10704 :=
  ⟨C, inferInstance, inferInstance, inferInstance, nontight (0 : I)⟩

/-- TBE-OP-10757. Hereditarily Lindelöf, submetrizable, not hereditarily separable. -/
theorem op10757 : Curated100Frontier10757 :=
  ⟨D, inferInstance, inferInstance, inferInstance, nonhs⟩

/-- TBE-OP-10966. Contractible, submetrizable, not countably metacompact. -/
theorem op10966 : Curated100Frontier10966 :=
  ⟨C, inferInstance, inferInstance, inferInstance, noncm (0 : I)⟩

/-- TBE-OP-10997. Hereditarily Lindelöf, submetrizable, not separable. -/
theorem op10997 : Curated100Frontier10997 :=
  ⟨D, inferInstance, inferInstance, inferInstance, not_sep⟩

/-- TBE-OP-11055. Simply connected, submetrizable, not countably metacompact. -/
theorem op11055 : Curated100Frontier11055 :=
  ⟨C, inferInstance, inferInstance, inferInstance, noncm (0 : I)⟩

end

end TopologyByExample.OpenProblems.Solutions.SubmetricBouquets

end _Consolidated_005

-- Source: TbeOp0218.lean
section _Consolidated_006

/-!
# A monotonically normal space which is not acyclically monotonically normal

Roscoe asked whether every monotonically normal space is acyclically monotonically normal
(TBE-OP-0218; van Mill and Reed, *Open Problems in Topology* (1990), Ch. 14, Problem 5). The
answer is negative: Rudin's cyclic monotonically normal space `TopologyByExample.RudinTree`
(M. E. Rudin, *A cyclic monotonically normal space which is not `K₀`*, Proc. Amer. Math. Soc.
119 (1993), 303-307) is monotonically normal and every monotone neighbourhood operator on it has
a cycle of three points. The space and both facts are in `TopologyByExample.Spaces.RudinTree`;
this file applies them to the catalogue statement. No novelty is claimed.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0218

/-- **TBE-OP-0218** (Roscoe's acyclic monotone normality problem) has a negative answer: Rudin's
space is monotonically normal and not acyclically monotonically normal. -/
theorem not_roscoeAcyclicMonotoneNormality :
    ¬ GeneralAndOrdered.RoscoeAcyclicMonotoneNormality := fun h =>
  RudinTree.not_acyclicallyMonotonicallyNormal
    (h RudinTree (isMonotonicallyNormal_iff_monotonicallyNormalSpace.2 inferInstance))

end TopologyByExample.OpenProblems.Solutions.TbeOp0218

end

end _Consolidated_006

-- Source: TbeOp0300.lean
section _Consolidated_007

/-!
# A monotonically normal space which is not a `K₀`-space

Van Douwen asked whether every monotonically normal space is a `K₀`-space (TBE-OP-0300; van Mill
and Reed, *Open Problems in Topology* (1990), Ch. 14, Section 3, p. 249). A space is `K₀` if every
closed subspace `F` has an operator `κ` from open subsets of `F` to open subsets of the space with
`κ U ∩ F = U`, `κ ∅ = ∅` and `κ (U ∩ V) = κ U ∩ κ V`. The answer is negative, as the title of
M. E. Rudin, *A cyclic monotonically normal space which is not `K₀`*, Proc. Amer. Math. Soc. 119
(1993), 303-307, announces. Her space `TopologyByExample.RudinTree` and both facts are formalized
in `TopologyByExample.Spaces.RudinTree`; this file applies them to the catalogue statement. No
novelty is claimed.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0300

/-- **TBE-OP-0300** (van Douwen's `K₀` problem for monotonically normal spaces) has a negative
answer: Rudin's space is monotonically normal and not a `K₀`-space. -/
theorem not_vanDouwenMonotonicallyNormalIsKZero :
    ¬ Opit1GeneralContinuaAlgCp.VanDouwenMonotonicallyNormalIsKZero := fun h =>
  RudinTree.not_kZeroSpace
    (h RudinTree (isMonotonicallyNormal_iff_monotonicallyNormalSpace.2 inferInstance))

end TopologyByExample.OpenProblems.Solutions.TbeOp0300

end

end _Consolidated_007

-- Source: TbeOp0864.lean
section _Consolidated_008

/-!
# Closed embeddings into countably compact groups

Arhangel'skii and Tkachenko, *Topological Groups and Related Structures* (2008),
Open Problem 9.12.3, ask whether every countably compact Tychonoff space embeds
as a closed subspace of a countably compact topological group.

Two sequences in a closed subspace of such a group must agree on the existence
of a limit along some free ultrafilter. Indeed the product sequence converges
along some free ultrafilter, and then either factor can be recovered from the
other by cancellation.

We adapt the partition of βℕ in J. Novák, *On the Cartesian Product of Two Compact
Spaces*, Fund. Math. 40 (1953), Theorem 3, pp. 110–111. Extend the selection in
`NovakSpace` to meet each free orbit of the adjacent-integer involution exactly
once. The sequences of principal points in the original and swapped order then
have complementary sets of free ultrafilters along which they converge.

The same example rules out the closed embeddings in Comfort's Question 1B.9.
The companion module answers both parts of his Question 1B.8 without assuming
closedness.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0864

open ArhangelskiiTkachenkoGroups2 Opit1GeneralContinuaAlgCp
open NovakAccumulation NovakSpace NovakInvolution

/-- A closed embedding preserves and reflects existence of a limit along an ultrafilter. -/
private theorem exists_limit_iff {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {e : X → Y} (he : IsClosedEmbedding e) (u : ℕ → X) (p : Ultrafilter ℕ) :
    (∃ x, Tendsto u p (𝓝 x)) ↔ ∃ y, Tendsto (e ∘ u) p (𝓝 y) := by
  constructor
  · rintro ⟨x, hx⟩
    exact ⟨e x, he.tendsto_nhds_iff.mp hx⟩
  · rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := he.isClosed_range.mem_of_tendsto hy
      (Eventually.of_forall fun n => mem_range_self (u n))
    exact ⟨x, he.tendsto_nhds_iff.mpr hy⟩

/-- In a closed subspace of a countably compact group, any two sequences agree
on existence of a limit along some free ultrafilter. -/
theorem exists_matching_limits {X G : Type*} [TopologicalSpace X] [Group G]
    [TopologicalSpace G] [IsTopologicalGroup G] [CountablyCompactSpace G]
    {e : X → G} (he : IsClosedEmbedding e) (a b : ℕ → X) :
    ∃ p : Ultrafilter ℕ, (p : Filter ℕ) ≤ atTop ∧
      ((∃ x, Tendsto a p (𝓝 x)) ↔ ∃ y, Tendsto b p (𝓝 y)) := by
  let u := e ∘ a
  let v := e ∘ b
  obtain ⟨g, _, hg⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (fun n => u n * v n) (Eventually.of_forall fun _ => mem_univ _)
  obtain ⟨p, hp, hprod⟩ := mapClusterPt_iff_ultrafilter.mp hg
  refine ⟨p, hp, ?_⟩
  rw [exists_limit_iff he a p, exists_limit_iff he b p]
  constructor
  · rintro ⟨h, hh⟩
    exact ⟨h⁻¹ * g, by simpa only [u, v, inv_mul_cancel_left] using hh.inv.mul hprod⟩
  · rintro ⟨k, hk⟩
    exact ⟨g * k⁻¹, by simpa only [u, v, mul_inv_cancel_right] using hprod.mul hk.inv⟩

/-- In each orbit missed by the original selection choose the point containing the evens. -/
private noncomputable def witness : Set (Ultrafilter ℕ) :=
  underlying ∪ {p | extension p ∉ underlying ∧ {n | n % 2 = 0} ∈ p}

/-- Novák's selection already provides accumulation points for infinite ambient subsets. -/
private theorem witness_countablyCompact : CountablyCompactSpace witness := by
  apply isCountablyCompact_iff_countablyCompactSpace.mp
  refine isCountablyCompact_iff_infinite_subset_has_accPt.mpr fun _ _ hB => ?_
  obtain ⟨p, hp, ha⟩ := NovakSpace.exists_accPt hB
  exact ⟨p, Or.inl hp, ha⟩

/-- Every free orbit contributes exactly one point. -/
private theorem extension_mem_witness {p : Ultrafilter ℕ} (hp : p ∉ principals) :
    extension p ∈ witness ↔ p ∉ witness := by
  have hdisj (h : p ∈ underlying) (hs : extension p ∈ underlying) : False :=
    disjoint_left.mp selected_disjoint_image
      (hs.resolve_left (mt (extension_mem_principals_iff p).mp hp))
      ⟨p, h.resolve_left hp, rfl⟩
  let E : Set ℕ := {n | n % 2 = 0}
  have hE : E ∈ extension p ↔ E ∉ p := by
    have hswap : swap ⁻¹' E = Eᶜ := Set.ext swap_even
    change swap ⁻¹' E ∈ p ↔ E ∉ p
    rw [hswap, Ultrafilter.compl_mem_iff_notMem]
  change (extension p ∈ underlying ∨ extension (extension p) ∉ underlying ∧ E ∈ extension p) ↔
    ¬ (p ∈ underlying ∨ extension p ∉ underlying ∧ E ∈ p)
  rw [extension_involutive, hE]
  tauto

/-- A sequence in a subspace of a Hausdorff space has a limit there exactly when
its given ambient limit belongs to the subspace. -/
private theorem exists_limit_subtype_iff {X : Type*} [TopologicalSpace X] [T2Space X]
    {S : Set X} {u : ℕ → S} {p : Ultrafilter ℕ} {x : X}
    (hu : Tendsto (fun n => (u n).val) p (𝓝 x)) :
    (∃ y, Tendsto u p (𝓝 y)) ↔ x ∈ S := by
  constructor
  · rintro ⟨y, hy⟩
    rw [tendsto_nhds_unique hu (tendsto_subtype_rng.mp hy)]
    exact y.property
  · exact fun hx => ⟨⟨x, hx⟩, tendsto_subtype_rng.mpr hu⟩

/-- The enlarged Novák space has no closed embedding into a countably compact group. -/
private theorem not_closedEmbedding {G : Type*} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CountablyCompactSpace G] (e : witness → G) :
    ¬ IsClosedEmbedding e := by
  intro he
  let a : ℕ → witness := fun n => ⟨pure n, Or.inl (Or.inl (mem_range_self n))⟩
  obtain ⟨p, hp, hab⟩ := exists_matching_limits he a (a ∘ swap)
  have hfree : p ∉ principals := by
    rintro ⟨n, rfl⟩
    exact lt_irrefl n (Ultrafilter.mem_pure.mp (hp (eventually_gt_atTop n)))
  have ha : Tendsto (fun n => (a n).val) p (𝓝 p) := p.tendsto_pure_self
  have hb : Tendsto (fun n => ((a ∘ swap) n).val) p (𝓝 (extension p)) := by
    simpa only [Function.comp_def, extension_pure, a] using
      (continuous_extension.tendsto p).comp p.tendsto_pure_self
  rw [exists_limit_subtype_iff ha, exists_limit_subtype_iff hb, extension_mem_witness hfree] at hab
  exact iff_not_self hab

/-- TBE-OP-0864. Some countably compact Tychonoff space has no closed embedding
into any countably compact Hausdorff topological group. -/
theorem disproved : ¬ CountablyCompactTychonoffClosedInCountablyCompactGroup := by
  intro h
  obtain ⟨G, _, _, e, _, _, _, he⟩ := h witness inferInstance witness_countablyCompact
  exact not_closedEmbedding e he

/-- TBE-OP-2828. A free countably compact abelian group with a closed copy of the
given countably compact Tychonoff space need not exist. -/
theorem not_freeClosed : ¬ ComfortVanMillFreeCountablyCompactAbelianGroupClosed := by
  intro h
  apply disproved
  intro X _ hX hc
  obtain ⟨G, _, _, i, hfree, hi⟩ := h X hX hc
  exact ⟨G, inferInstance, inferInstance, i, hfree.1, hfree.2.1, hfree.2.2.1, hi⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0864

end

end _Consolidated_008

-- Source: TbeOp6664/RadialCases.lean
section _Consolidated_009

/-!
# Radiality and a coarser metrizable topology

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6664.RadialCases

open FrontierMined BiconnectedGroups

/-- TBE-OP-9340. A radial submetrizable space is sequential. -/
theorem op9340 : ¬Curated100Frontier9340 := by
  rintro ⟨X, t, hr, hs, hn⟩
  have : FrechetUrysohnSpace X := RadialSpace.frechetUrysohn_of_submetrizable
  exact hn inferInstance

/-- TBE-OP-9837. Uncountable tightness rules out radiality for the biconnected group. -/
theorem op9837 : Curated100Frontier9837 := by
  refine ⟨Example, inferInstance, inferInstance, inferInstance, ?_⟩
  intro h
  have : FrechetUrysohnSpace Example := RadialSpace.frechetUrysohn_of_submetrizable
  exact not_countablyTight_example CompactHausdorff.sequential_countablyTight

end TopologyByExample.OpenProblems.Solutions.TbeOp6664.RadialCases

end

end _Consolidated_009
