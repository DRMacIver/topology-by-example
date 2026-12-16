/-
Copyright (c) 2026 David R. MacIver, The Formal Conjectures Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, The Formal Conjectures Authors
-/
module

public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Topology.Homeomorph.Defs
import Mathlib.Topology.Instances.AddCircle.DenseSubgroup
public import Mathlib.Topology.KrullDimension
public import Mathlib.Topology.MetricSpace.Basic
public import TopologyByExample.Operators.CofinitePoint
public import TopologyByExample.Operators.DuplicateTransfers
public import TopologyByExample.Operators.SparseTwin001
public import TopologyByExample.Spaces.ButterflySpace
public import TopologyByExample.Spaces.CircleTwoOrigins
public import TopologyByExample.Spaces.ClosureComplementComplement
public import TopologyByExample.Spaces.ClosureComplementOriginal
public import TopologyByExample.Spaces.DeletedSequenceOfIntervals
public import TopologyByExample.Spaces.DomainTheorySpaces
public import TopologyByExample.Spaces.DoubleOriginPlane
public import TopologyByExample.Spaces.EverywhereDoubledLine
public import TopologyByExample.Spaces.InfiniteCage
public import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.MysiorPlaneCovering
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.RadialInterval
public import TopologyByExample.Spaces.RadialMetric
public import TopologyByExample.Spaces.RadialPlane
public import TopologyByExample.Spaces.RealDirectSumCountability
public import TopologyByExample.Spaces.SparseTwin027
public import TopologyByExample.Spaces.SparseTwin052
public import TopologyByExample.Spaces.ThomasPlank
public import TopologyByExample.Spaces.TychonoffPlank
public import TopologyByExample.Spaces.WheelWithoutHub
import all TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.FiniteDimensionalSobriety
public import TopologyByExample.Theorems.FiniteT0
public import TopologyByExample.Theorems.LiphamLocallyConnectedObstructions
public import TopologyByExample.Theorems.MeasurableExamples
public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesClassic1
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.PolishSpacesDimDecomp
public import TopologyByExample.Theorems.PolishSpacesOperators
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.SparseTwin046
public import TopologyByExample.Theorems.SparseTwin085

/-!
# `TopologyByExample.Theorems.LeafBundle020`

Sparse DAG bundle of 11 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CountableDimensionObstructions
section _Consolidated_001

/-!
# Countability obstructions to countable dimension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a countable-dimensional T₀ space, countability of all Hausdorff subspaces
forces countability of the space. -/
theorem countable_of_countableDimensional_of_countable_hausdorff [T0Space X]
    [CountableDimensionalSpace X] (h : ∀ S : Set X, T2Space S → S.Countable) :
    Countable X := by
  obtain ⟨Z, hcov, hz⟩ := CountableDimensionalSpace.out (X := X)
  apply countable_univ_iff.mp
  rw [← hcov]
  refine countable_iUnion fun i ↦ h _ ?_
  have : ZeroDimensionalSpace (Z i) := hz i
  infer_instance

/-- Noetherian countable-dimensional T₀ spaces are countable. -/
theorem countable_of_countableDimensional_noetherian [T0Space X] [CountableDimensionalSpace X]
    [NoetherianSpace X] : Countable X := by
  apply countable_of_countableDimensional_of_countable_hausdorff
  intro S ht
  have : KCSpace S := kcSpace_of_t2Space
  have : Finite S := finite_of_noetherian_of_kcSpace
  exact Set.to_countable S

/-- Hereditarily connected countable-dimensional T₀ spaces are countable. -/
theorem countable_of_countableDimensional_hereditarilyConnected [T0Space X]
    [CountableDimensionalSpace X] [HereditarilyConnectedSpace X] : Countable X := by
  apply countable_of_countableDimensional_of_countable_hausdorff
  intro S ht
  have hs : Subsingleton S := by
    constructor
    intro x y
    rcases HereditarilyConnectedSpace.specializes_or_specializes x.val y.val with h | h
    · exact (IsInducing.subtypeVal.specializes_iff.mp h).eq
    · exact (IsInducing.subtypeVal.specializes_iff.mp h).eq.symm
  exact Set.to_countable S

/-- An uncountable cocountable space is not countable-dimensional. -/
theorem CocountableTopology.not_countableDimensional {α : Type*} [Uncountable α] :
    ¬CountableDimensionalSpace (CocountableTopology α) := by
  intro h
  have : Uncountable (CocountableTopology α) := CocountableTopology.uncountable
  refine (show ¬Countable (CocountableTopology α) from not_countable) ?_
  apply countable_of_countableDimensional_of_countable_hausdorff
  intro S ht
  rcases subsingleton_or_nontrivial S with hs | hs
  · exact Set.to_countable S
  obtain ⟨x, y, hne⟩ := exists_pair_ne S
  obtain ⟨U, V, ho, hv, hx, hy, hd⟩ := t2_separation hne
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨V, hv₀, rfl⟩ := isOpen_induced_iff.mp hv
  refine ((CocountableTopology.isOpen_iff.mp hu ⟨x, hx⟩).union
    (CocountableTopology.isOpen_iff.mp hv₀ ⟨y, hy⟩)).mono ?_
  intro z hz
  by_cases hzu : z ∈ U
  · exact Or.inr fun hzv ↦ disjoint_left.mp hd (show (⟨z, hz⟩ : S) ∈ Subtype.val ⁻¹' U from hzu) hzv
  · exact Or.inl hzu

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CoverMoreReal
section _Consolidated_002

/-!
# Failure of realcompactness via real-valued maps

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter TopologicalSpace Topology Function

namespace TopologyByExample.CoverMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]


private theorem detects [RealcompactSpace X] {A : Type*} {F : Filter A} [F.NeBot] (u : A → X)
    (h : ∀ f : C(X,ℝ), ∃ y, Tendsto (f ∘ u) F (𝓝 y)) : ∃ x, Tendsto u F (𝓝 x) := by
  choose y hy using h
  have ht : Tendsto (realEvaluation ∘ u) F (𝓝 y) := tendsto_pi_nhds.mpr hy
  have he := RealcompactSpace.isClosedEmbedding_realEvaluation (X := X)
  obtain ⟨x,rfl⟩ := he.isClosed_range.mem_of_tendsto ht
    (Eventually.of_forall fun _ ↦ mem_range_self _)
  exact ⟨x, by rw [he.isEmbedding.nhds_eq_comap]; exact tendsto_iff_comap.mp ht⟩

open _root_.OnePoint ThomasPlank in
/-- Every real-valued map converges along the right edge, which has no limit. -/
theorem thomas : ¬RealcompactSpace ThomasPlank := by
  intro h
  let u (n : ℕ) := mkNat ∞ n
  have hf (f : C(ThomasPlank,ℝ)) : ∃ y, Tendsto (f ∘ u) atTop (𝓝 y) := by
    have hc (n : ℕ) :
        {x : WithDiscreteTopology ℝ | f (mkNat x n) ≠ f (u n)}.Countable := by
      have ht := (f.continuous.comp (continuous_mkNat n)).tendsto ∞
      rw [FortSpaces.nhds_infty_eq_cofinite] at ht
      have ht' : Tendsto (fun x : WithDiscreteTopology ℝ ↦ f (mkNat x n)) cofinite
          (𝓝 (f (u n))) := tendsto_map'_iff.mp (ht.mono_left le_sup_left)
      have hfin (k : ℕ) : {x : WithDiscreteTopology ℝ |
          ¬dist (f (mkNat x n)) (f (u n)) < 1 / (k+1 : ℝ)}.Finite :=
        ht' (Metric.ball_mem_nhds _ (by positivity))
      refine (countable_iUnion fun k ↦ (hfin k).countable).mono ?_
      intro x hx
      obtain ⟨k,hk⟩ := exists_nat_one_div_lt (dist_pos.mpr hx)
      exact mem_iUnion.mpr ⟨k,not_lt.mpr hk.le⟩
    obtain ⟨x,hx⟩ := Set.nonempty_compl.mpr (fun he ↦
      not_countable_univ (he ▸ countable_iUnion hc :
         (univ : Set (WithDiscreteTopology ℝ)).Countable))
    have he (n : ℕ) : f (mkNat x n) = f (u n) :=
      by_contra fun hn ↦ hx (mem_iUnion.mpr ⟨n,hn⟩)
    exact ⟨_,(((f.continuous.comp (continuous_mkCoe x)).tendsto ∞).comp
      TychonoffPlank.tendsto_coe_nat_infty).congr' (Eventually.of_forall he)⟩
  obtain ⟨x,hx⟩ := detects (F := atTop) u hf
  have ha : x.val.1 = ∞ := tendsto_nhds_unique
    (((continuous_fst.comp continuous_subtypeVal).tendsto x).comp hx) tendsto_const_nhds
  have hb : x.val.2 = ∞ := tendsto_nhds_unique
    (((continuous_snd.comp continuous_subtypeVal).tendsto x).comp hx)
    TychonoffPlank.tendsto_coe_nat_infty
  exact x.property (Prod.ext ha hb)

open MysiorPlane

private theorem thicken {W : Set ℝ} (ho : IsOpen W) (hw : W.Nonempty)
    (A : ℕ → Set ℝ) (ha : W ⊆ ⋃ n, A n) :
    ∃ n, (W ∩ interior (closure (A n))).Nonempty := by
  let C (n : ℕ) := closure (A n) ∪ Wᶜ
  have he : ⋃ n, C n = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ W
    · obtain ⟨n,hn⟩ := mem_iUnion.mp (ha hx)
      exact mem_iUnion.mpr ⟨n,.inl (subset_closure hn)⟩
    exact mem_iUnion.mpr ⟨0,.inr hx⟩
  obtain ⟨x,hx,hx'⟩ := (dense_iUnion_interior_of_closed
    (f := C) (fun _ ↦ isClosed_closure.union ho.isClosed_compl) he).exists_mem_open ho hw
  obtain ⟨n,hn⟩ := mem_iUnion.mp hx
  refine ⟨n,x,hx',mem_interior_iff_mem_nhds.mpr ?_⟩
  filter_upwards [ho.mem_nhds hx',mem_interior_iff_mem_nhds.mp hn] with y hy h
  exact h.resolve_right (not_not.mpr hy)

private theorem slant {d x t ε : ℝ} (hd : d ∈ ({Real.sqrt 2,1} : Set ℝ))
    (ht : 0 < t) (he : t < ε) : (basic x ε ∩ basic (x+d+t) ε).Nonempty := by
  rcases hd with rfl|hd
  · refine ⟨point (x+Real.sqrt 2+t) (-t),.inr (.inr ⟨?_,neg_lt_zero.mpr ht,?_⟩),
      .inl ⟨rfl,?_⟩⟩
    · change _ = x + Real.sqrt 2 - -t
      simp [point,horizontal]
    · simpa [vertical,point]
    simpa [point,vertical,abs_of_pos ht]
  change d = 1 at hd
  subst d
  exact ⟨point (x+1+t) t,.inr (.inl ⟨rfl,ht,he⟩),
    .inl ⟨rfl,show |t| < ε by rwa [abs_of_pos ht]⟩⟩

private theorem shift {d x ε : ℝ} {G : Set MysiorPlane}
    (hd : d ∈ ({Real.sqrt 2,1} : Set ℝ)) (he : 0 < ε)
    (hx : x ∈ interior (closure {a | basic a ε ⊆ G})) :
    axis (x+d) ∈ closure G ∧ axis (x-d) ∈ closure G := by
  let V := interior (closure {a | basic a ε ⊆ G})
  have h (a : ℝ) (ha : a ∈ V) :
      (a ∈ closure {b | basic b ε ⊆ G}) := interior_subset ha
  constructor
  · refine (mem_closure_iff_nhds_basis' (hasBasis_axis _)).mpr fun δ hδ ↦ ?_
    obtain ⟨a,ha,ha'⟩ := Filter.nonempty_of_mem (inter_mem (Ioo_mem_nhdsLT (show x - min ε δ < x by
      exact sub_lt_self _ (lt_min he hδ)))
        (mem_nhdsWithin_of_mem_nhds (isOpen_interior.mem_nhds hx)))
    obtain ⟨b,⟨hb,hb'⟩,hs⟩ := mem_closure_iff.mp (h a ha') _ isOpen_Ioo ha
    obtain ⟨p,hp,hp'⟩ := slant (x := b) hd (sub_pos.mpr hb') (sub_lt_comm.mp hb)
    rw [show b+d+(x-b) = x+d by ring] at hp'
    exact ⟨p,basic_mono _ (min_le_right ..) hp',hs (basic_mono _ (min_le_left ..) hp)⟩
  refine (mem_closure_iff_nhds_basis' (hasBasis_axis _)).mpr fun δ hδ ↦ ?_
  obtain ⟨a,ha,ha'⟩ := Filter.nonempty_of_mem (inter_mem (Ioo_mem_nhdsGT (show x < x + min ε δ by
    exact lt_add_of_pos_right _ (lt_min he hδ)))
      (mem_nhdsWithin_of_mem_nhds (isOpen_interior.mem_nhds hx)))
  obtain ⟨b,⟨hb,hb'⟩,hs⟩ := mem_closure_iff.mp (h a ha') _ isOpen_Ioo ha
  obtain ⟨p,hp,hp'⟩ := slant (x := x-d) hd (sub_pos.mpr hb)
    (show b-x < min ε δ by linarith)
  rw [show x-d+d+(b-x) = b by ring] at hp'
  exact ⟨p,basic_mono _ (min_le_right ..) hp,hs (basic_mono _ (min_le_left ..) hp')⟩

private def Moves (f : C(MysiorPlane, ℝ)) (d : ℝ) : Prop :=
  ∀ (W : Set ℝ), IsOpen W → W.Nonempty → ∀ r t : ℝ, r < t →
    (∀ x ∈ W, |f (axis x)| ≤ r) →
    ∃ V ⊆ W, IsOpen V ∧ V.Nonempty ∧ ∀ x ∈ V, |f (axis (x+d))| ≤ t

private theorem movesAdd {f : C(MysiorPlane, ℝ)} {a b : ℝ} (ha : Moves f a) (hb : Moves f b) :
    Moves f (a+b) := by
  intro W ho hw r t hrt h
  obtain ⟨s,hs,ht⟩ := exists_between hrt
  obtain ⟨V,hv,hvo,⟨x,hx⟩,hv'⟩ := ha W ho hw r s hs h
  let U := (fun y ↦ y-a) ⁻¹' V
  have hu : x+a ∈ U := by simpa [U]
  obtain ⟨T,htv,hto,⟨z,hz⟩,ht'⟩ := hb U (hvo.preimage (continuous_id.sub continuous_const))
    ⟨_,hu⟩ s t ht (fun y hy ↦ by simpa using hv' (y-a) hy)
  refine ⟨(fun y ↦ y+a) ⁻¹' T,fun y hy ↦ hv ?_,hto.preimage (continuous_id.add continuous_const),
    ⟨z-a,by simpa⟩,fun y hy ↦ by simpa only [add_assoc] using ht' (y+a) hy⟩
  simpa [U] using htv hy

private theorem movesGen (f : C(MysiorPlane, ℝ)) {d : ℝ}
    (hd : d ∈ ({Real.sqrt 2,1} : Set ℝ)) : Moves f d ∧ Moves f (-d) := by
  have h (W : Set ℝ) (ho : IsOpen W) (hw : W.Nonempty) (r t : ℝ) (hrt : r < t)
      (hW : ∀ x ∈ W, |f (axis x)| ≤ r) :
      ∃ V ⊆ W, IsOpen V ∧ V.Nonempty ∧
        ∀ x ∈ V, |f (axis (x+d))| ≤ t ∧ |f (axis (x-d))| ≤ t := by
    let G := {p | |f p| < t}
    have hg : IsOpen G := isOpen_lt f.continuous.abs continuous_const
    let A (n : ℕ) := {x | basic x (1/(n+1 : ℝ)) ⊆ G}
    have ha : W ⊆ ⋃ n, A n := by
      intro x hx
      obtain ⟨ε,he,hs⟩ := (hasBasis_axis x).mem_iff.mp
        (hg.mem_nhds (show axis x ∈ G from (hW x hx).trans_lt hrt))
      obtain ⟨n,hn⟩ := exists_nat_one_div_lt he
      exact mem_iUnion.mpr ⟨n,(basic_mono _ hn.le).trans hs⟩
    obtain ⟨n,hn⟩ := thicken ho hw A ha
    refine ⟨_,inter_subset_left,ho.inter isOpen_interior,hn,fun x hx ↦ ?_⟩
    have hc : closure G ⊆ {p | |f p| ≤ t} :=
      closure_minimal (fun p h ↦ (show |f p| < t from h).le)
        (isClosed_le f.continuous.abs continuous_const)
    exact (shift (G := G) (ε := 1/(n+1 : ℝ)) hd (by positivity) hx.2).imp
      (fun hx ↦ hc hx) (fun hx ↦ hc hx)
  constructor
  · intro W ho hw r t hrt hW
    obtain ⟨V,hv,hvo,hvn,hv'⟩ := h W ho hw r t hrt hW
    exact ⟨V,hv,hvo,hvn,fun x hx ↦ (hv' x hx).1⟩
  intro W ho hw r t hrt hW
  obtain ⟨V,hv,hvo,hvn,hv'⟩ := h W ho hw r t hrt hW
  exact ⟨V,hv,hvo,hvn,fun x hx ↦ by rw [← sub_eq_add_neg]; exact (hv' x hx).2⟩

private theorem movesGroup (f : C(MysiorPlane, ℝ)) {d : ℝ}
    (hd : d ∈ AddSubgroup.closure ({Real.sqrt 2,1} : Set ℝ)) : Moves f d ∧ Moves f (-d) := by
  induction hd using AddSubgroup.closure_induction with
  | mem x hx => exact movesGen f hx
  | zero =>
    have h : Moves f 0 := by
      intro W ho hw r t hrt hW
      exact ⟨W,subset_rfl,ho,hw,fun x hx ↦ by simpa using (hW x hx).trans hrt.le⟩
    exact ⟨h,by rwa [neg_zero]⟩
  | add x y _ _ hx hy => exact ⟨movesAdd hx.1 hy.1,by rw [neg_add]; exact movesAdd hx.2 hy.2⟩
  | neg x _ hx => exact ⟨hx.2,by rw [neg_neg];exact hx.1⟩

private theorem bounded (f : C(MysiorPlane, ℝ)) :
    ∃ t, ∀ᶠ x in residual ℝ, |f (axis x)| ≤ t := by
  let G (n : ℕ) := {p | |f p| < (n : ℝ)}
  let A (n : ℕ) := {x | basic x (1/(n+1 : ℝ)) ⊆ G n}
  have ha : univ ⊆ ⋃ n, A n := by
    intro x _
    obtain ⟨n,hn⟩ := exists_nat_gt |f (axis x)|
    have hg : IsOpen (G n) := isOpen_lt f.continuous.abs continuous_const
    obtain ⟨ε,he,hs⟩ := (hasBasis_axis x).mem_iff.mp (hg.mem_nhds hn)
    obtain ⟨k,hk⟩ := exists_nat_one_div_lt he
    let m := max k n
    refine mem_iUnion.mpr ⟨m,fun y hy ↦ ?_⟩
    have hm : 1/(m+1 : ℝ) ≤ 1/(k+1 : ℝ) :=
      one_div_le_one_div_of_le (by positivity)
        (add_le_add_left (Nat.cast_le.mpr (le_max_left _ _)) _)
    exact (show |f y| < (n : ℝ) from hs (basic_mono _ (hm.trans hk.le) hy)).trans_le
      (Nat.cast_le.mpr (le_max_right _ _))
  obtain ⟨n,x,_,hx⟩ := thicken isOpen_univ univ_nonempty A ha
  let U := (fun y ↦ y-1) ⁻¹' interior (closure (A n))
  have ho : IsOpen U := isOpen_interior.preimage (continuous_id.sub continuous_const)
  have hu : x+1 ∈ U := by simpa [U]
  have hc (y : ℝ) (hy : y ∈ U) : |f (axis y)| ≤ n := by
    have hm := (shift (G := G n) (d := 1) (ε := 1/(n+1 : ℝ)) (x := y-1)
      (.inr rfl) (by positivity) hy).1
    rw [sub_add_cancel] at hm
    exact (closure_minimal (s := G n) (t := {p | |f p| ≤ (n : ℝ)})
      (fun p h ↦ (show |f p| < (n : ℝ) from h).le)
      (isClosed_le f.continuous.abs continuous_const)) hm
  let s := {y | |f (axis y)| ≤ (n : ℝ)+1}
  have hd : Dense s := by
    apply dense_iff_inter_open.mpr
    rintro V hv ⟨v,hv'⟩
    have hg : Dense (AddSubgroup.closure ({Real.sqrt 2,1} : Set ℝ) : Set ℝ) :=
      dense_addSubgroupClosure_pair_iff.mpr (by simpa using irrational_sqrt_two)
    obtain ⟨d,hd,hd'⟩ := hg.exists_mem_open (hv.preimage (continuous_const.add continuous_id))
      (show ((fun y ↦ (x+1)+y) ⁻¹' V).Nonempty from ⟨v-(x+1),by simpa⟩)
    let W := U ∩ (fun y ↦ y+d) ⁻¹' V
    obtain ⟨T,ht,_,⟨y,hy⟩,ht'⟩ := (movesGroup f hd).1 W
      (ho.inter (hv.preimage (continuous_id.add continuous_const))) ⟨x+1,hu,hd'⟩
      n (n+1 : ℝ) (by linarith) (fun z hz ↦ hc z hz.1)
    exact ⟨y+d,(ht hy).2,ht' y hy⟩
  let H := {p | |f p| < (n : ℝ)+2}
  have hH : IsOpen H := isOpen_lt f.continuous.abs continuous_const
  have hh : axis '' s ⊆ H := by
    rintro _ ⟨y,hy,rfl⟩
    exact lt_of_le_of_lt (show |f (axis y)| ≤ (n : ℝ)+1 from hy) (by linarith)
  refine ⟨n+2,?_⟩
  filter_upwards [eventually_axis_mem_closure hd hH hh] with y hy
  exact (closure_minimal (s := H) (t := {p | |f p| ≤ (n : ℝ)+2})
    (fun p h ↦ (show |f p| < (n : ℝ)+2 from h).le)
    (isClosed_le f.continuous.abs continuous_const)) hy

/-- An ultrafilter containing the residual sets would have to converge on the axis. -/
theorem mysior : ¬RealcompactSpace MysiorPlane := by
  intro h
  have : (residual ℝ).NeBot := by
    refine ⟨fun h ↦ ?_⟩
    have he : (∅ : Set ℝ) ∈ residual ℝ := by rw [h]; exact mem_bot
    exact not_nonempty_empty (dense_of_mem_residual he).nonempty
  let F := Ultrafilter.of (residual ℝ)
  have hf (f : C(MysiorPlane, ℝ)) : ∃ y, Tendsto (f ∘ axis) F (𝓝 y) := by
    obtain ⟨t,ht⟩ := bounded f
    have hm : ↑(F.map (f ∘ axis)) ≤ 𝓟 (Icc (-t) t) := by
      rw [Ultrafilter.coe_map,le_principal_iff]
      exact Ultrafilter.of_le _ (ht.mono fun _ h ↦ abs_le.mp h)
    obtain ⟨y,_,hy⟩ := isCompact_iff_ultrafilter_le_nhds.mp isCompact_Icc _ hm
    exact ⟨y,hy⟩
  obtain ⟨p,hp⟩ := detects (F := F) axis hf
  obtain ⟨x,_,rfl⟩ := (isClosed_axis_image univ).mem_of_tendsto hp
    (Eventually.of_forall fun y ↦ mem_image_of_mem _ (mem_univ y))
  have hx := hp.eventually
    ((isOpen_basic x zero_lt_one).eventually_mem (axis_mem_basic x zero_lt_one))
  have hn : {x}ᶜ ∈ (F : Filter ℝ) :=
    Ultrafilter.of_le _ (residual_of_dense_open isOpen_compl_singleton (dense_compl_singleton x))
  obtain ⟨y,hy,hy'⟩ := (hx.and hn).exists
  exact hy' ((axis_mem_basic_iff zero_lt_one).mp hy)

end TopologyByExample.CoverMore

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CountableDimensionExtensions
section _Consolidated_003

/-!
# Adjoining a discrete subspace and countable dimension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Countable dimension survives adjoining a discrete subspace. -/
theorem countableDimensional_iff_of_discrete_remainder {f : X → Y} (hf : IsEmbedding f)
    {S : Set Y} (hd : IsDiscrete S) (h : ∀ y, y ∈ S ∨ y ∈ range f) :
    CountableDimensionalSpace Y ↔ CountableDimensionalSpace X := by
  refine ⟨fun _ ↦ PolishSpaces.countableDimensionalSpace_of_isEmbedding hf, fun hc ↦ ?_⟩
  obtain ⟨Z, hz, ho⟩ := hc.out
  let A : ℕ → Set Y
    | 0 => S
    | i + 1 => f '' Z i
  refine ⟨A, eq_univ_of_forall fun y ↦ mem_iUnion.mpr ?_, fun i ↦ ?_⟩
  · rcases h y with hy | ⟨x, rfl⟩
    · exact ⟨0, hy⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hz.symm ▸ mem_univ x : x ∈ ⋃ i, Z i)
    exact ⟨i + 1, x, hi, rfl⟩
  · cases i with
    | zero =>
      have : DiscreteTopology S := isDiscrete_iff_discreteTopology.mp hd
      exact inferInstanceAs (ZeroDimensionalSpace S)
    | succ i => exact (Homeomorph.zeroDimensionalSpace_iff (hf.homeomorphImage (Z i))).mp (ho i)

/-- Countable dimension survives adjoining any one point. -/
theorem countableDimensional_iff_of_extra_point {f : X → Y} (hf : IsEmbedding f)
    (p : Y) (h : ∀ y, y = p ∨ y ∈ range f) :
    CountableDimensionalSpace Y ↔ CountableDimensionalSpace X :=
  countableDimensional_iff_of_discrete_remainder hf (S := {p})
    (isDiscrete_iff_discreteTopology.mpr inferInstance) h

/-- Countable dimension passes both ways for the open extension. -/
theorem OpenExtension.countableDimensional_iff :
    CountableDimensionalSpace (OpenExtension X) ↔ CountableDimensionalSpace X := by
  apply countableDimensional_iff_of_extra_point isEmbedding_some point
  intro y
  rw [range_some]
  exact em _

/-- Countable dimension passes both ways for the closed extension. -/
theorem ClosedExtension.countableDimensional_iff :
    CountableDimensionalSpace (ClosedExtension X) ↔ CountableDimensionalSpace X := by
  apply countableDimensional_iff_of_extra_point isEmbedding_some point
  intro y
  rw [range_some]
  exact em _

namespace AlexandroffDuplicate

/-- The discrete outer layer does not affect countable dimension. -/
theorem countableDimensional_iff :
    CountableDimensionalSpace (AlexandroffDuplicate X) ↔ CountableDimensionalSpace X := by
  refine countableDimensional_iff_of_discrete_remainder innerEmbedding
    (S := range outer) (isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_) ?_
  · rintro _ ⟨x, rfl⟩
    exact ⟨_, isOpen_singleton_outer x,
      inter_eq_left.mpr (singleton_subset_iff.mpr (mem_range_self x))⟩
  · exact induction (fun _ ↦ Or.inr (mem_range_self _)) (fun _ ↦ Or.inl (mem_range_self _))

end AlexandroffDuplicate

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.DimensionOrigins
section _Consolidated_004

/-!
# Dimension of spaces with multiple origins

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample

variable {X Y I : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Adding a finite set to an open subspace raises covering dimension by at most
the size of that set. -/
theorem CoveringDimLe.of_openEmbedding_finite_remainder {f : X → Y} (hf : IsOpenEmbedding f)
    {S : Set Y} (hs : S.Finite) (h : ∀ y, y ∈ S ∨ y ∈ range f) {n : ℕ}
    (hd : CoveringDimLe X n) : CoveringDimLe Y (n + S.ncard) := by
  classical
  intro m U hu hc
  have hu' (y : Y) : ∃ i, y ∈ U i := mem_iUnion.mp (hc.symm ▸ mem_univ y : y ∈ ⋃ i, U i)
  choose j hj using hu'
  obtain ⟨V, ho, hv, he, hn⟩ := hd m (fun i ↦ f ⁻¹' U i)
    (fun i ↦ (hu i).preimage hf.continuous)
    (eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨_, hj (f x)⟩)
  let W i := if i ∈ j '' S then U i else f '' V i
  refine ⟨W, fun i ↦ ?_, fun i ↦ ?_, eq_univ_of_forall fun y ↦ ?_, fun y ↦ ?_⟩
  · unfold W
    split
    · exact hu i
    · exact hf.isOpenMap _ (ho i)
  · unfold W
    split
    · exact Subset.rfl
    · exact image_subset_iff.mpr (hv i)
  · rcases h y with hy | ⟨x, rfl⟩
    · refine mem_iUnion.mpr ⟨j y, ?_⟩
      rw [show W (j y) = U (j y) from ite_eq_left ⟨y, hy, rfl⟩]
      exact hj y
    obtain ⟨i, hi⟩ := mem_iUnion.mp (he.symm ▸ mem_univ x : x ∈ ⋃ i, V i)
    refine mem_iUnion.mpr ⟨i, ?_⟩
    unfold W
    split
    · exact hv i hi
    · exact ⟨x, hi, rfl⟩
  · have ha : {i | y ∈ W i} ⊆ j '' S ∪ {i | y ∈ f '' V i} := by
      intro i hi
      by_cases hi' : i ∈ j '' S
      · exact Or.inl hi'
      · change y ∈ W i at hi
        unfold W at hi
        rw [ite_eq_right hi'] at hi
        exact Or.inr hi
    have hb : {i | y ∈ f '' V i}.ncard ≤ n + 1 := by
      by_cases hy : y ∈ range f
      · obtain ⟨x, rfl⟩ := hy
        simpa only [hf.injective.mem_set_image] using hn x
      · have : {i | y ∈ f '' V i} = ∅ :=
          eq_empty_of_forall_notMem fun _ ⟨x, _, hx⟩ ↦ hy ⟨x, hx⟩
        rw [this, ncard_empty]
        exact Nat.zero_le _
    have ha' := (ncard_le_ncard ha).trans (ncard_union_le _ _)
    have hc' : (j '' S).ncard ≤ S.ncard := ncard_image_le hs
    omega

/-- A one-point compactification preserves finite dimensionality. -/
theorem onePoint_finiteDimensional_of_finiteDimensional [FiniteDimensionalSpace X] :
    FiniteDimensionalSpace (OnePoint X) := by
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  refine ⟨_, hn.of_openEmbedding_finite_remainder OnePoint.isOpenEmbedding_coe
    (finite_singleton OnePoint.infty) ?_⟩
  intro y
  induction y using OnePoint.rec with
  | infty => exact Or.inl rfl
  | coe x => exact Or.inr ⟨x, rfl⟩

namespace CofinitePoint

omit [TopologicalSpace X] in
private theorem cover (y : CofinitePoint X) : y = point ∨ y ∈ range base := by
  cases y with
  | point => exact Or.inl rfl
  | base x => exact Or.inr ⟨x, rfl⟩

/-- Countable dimension passes both ways for cofinite-point extensions. -/
theorem countableDimensional_iff :
    CountableDimensionalSpace (CofinitePoint X) ↔ CountableDimensionalSpace X :=
  countableDimensional_iff_of_extra_point openEmbedding.isEmbedding point cover

/-- A cofinite-point extension preserves finite dimensionality. -/
theorem finiteDimensional [FiniteDimensionalSpace X] :
    FiniteDimensionalSpace (CofinitePoint X) := by
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  exact ⟨_, hn.of_openEmbedding_finite_remainder openEmbedding (finite_singleton point) cover⟩

end CofinitePoint

namespace WithOrigins

variable [T1Space X] {p : X}

omit [TopologicalSpace X] [T1Space X] in
private theorem cover (i : I) (y : WithOrigins X p I) :
    y ∈ range origin ∨ y ∈ range (chart i) := by
  obtain ⟨x, j, rfl⟩ := exists_mk y
  by_cases hx : x = p
  · subst x
    exact Or.inl ⟨j, rfl⟩
  · exact Or.inr ⟨x, mk_eq_mk_of_ne hx i j⟩

/-- Arbitrarily many origins preserve countable dimension. -/
theorem countableDimensional [CountableDimensionalSpace X] :
    CountableDimensionalSpace (WithOrigins X p I) := by
  rcases isEmpty_or_nonempty I with h | hi
  · exact PolishSpaces.countableDimensional_of_isEmpty
  obtain ⟨i⟩ := hi
  have hd : IsDiscrete (range (origin : I → WithOrigins X p I)) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨j, rfl⟩
    refine ⟨_, isOpen_range_chart j, Subset.antisymm ?_ (singleton_subset_iff.mpr
      ⟨origin_mem_range_chart_iff.mpr rfl, mem_range_self _⟩)⟩
    rintro _ ⟨hk, k, rfl⟩
    exact congrArg origin (origin_mem_range_chart_iff.mp hk)
  exact (countableDimensional_iff_of_discrete_remainder (isOpenEmbedding_chart i).isEmbedding
    hd (cover i)).mpr inferInstance

/-- Finitely many origins preserve finite covering dimension. -/
theorem finiteDimensional [Finite I] [Nonempty I] [FiniteDimensionalSpace X] :
    FiniteDimensionalSpace (WithOrigins X p I) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  obtain ⟨n, hn⟩ := FiniteDimensionalSpace.out (X := X)
  exact ⟨_, hn.of_openEmbedding_finite_remainder (isOpenEmbedding_chart i)
    (finite_range _) (cover i)⟩

/-- Infinitely many copies of a nonisolated point force unbounded covering dimension. -/
theorem not_finiteDimensional [Infinite I] [(𝓝[≠] p).NeBot] :
    ¬FiniteDimensionalSpace (WithOrigins X p I) := by
  classical
  intro h
  obtain ⟨n, hd⟩ := h.out
  let a : Fin (n + 2) ↪ I := Fin.valEmbedding.trans (Infinite.natEmbedding I)
  let e : Fin (n + 2) ↪ WithOrigins X p I := a.trans ⟨origin, origin_injective⟩
  let U := fun i ↦ (e '' ({i}ᶜ : Set (Fin (n + 2))))ᶜ
  have hU (i) : IsOpen (U i) := ((toFinite _).image e).isClosed.isOpen_compl
  have hm (i) : e i ∈ U i := by simp [U]
  have hc : (⋃ i, U i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ range e
    · obtain ⟨i, rfl⟩ := hx
      exact mem_iUnion.mpr ⟨i, hm i⟩
    · exact mem_iUnion.mpr ⟨0, fun ⟨i, _, hi⟩ ↦ hx ⟨i, hi⟩⟩
  obtain ⟨V, ho, hs, hv, hord⟩ := hd _ U hU hc
  have hn (i) : e i ∈ V i := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ (e i) : e i ∈ ⋃ j, V j)
    have : i = j := by
      by_contra hne
      exact hs j hj ⟨i, hne, rfl⟩
    exact this.symm ▸ hj
  have hi : ∀ᶠ x in 𝓝[≠] p, ∀ j, chart (a j) x ∈ V j :=
    eventually_all.mpr fun j ↦ nhdsWithin_le_nhds ((isOpen_iff.mp (ho j) (a j)).mem_nhds (hn j))
  obtain ⟨x, hx, hne⟩ := (hi.and (show ∀ᶠ x in 𝓝[≠] p, x ≠ p from self_mem_nhdsWithin)).exists
  have hall : {i | mk x (a 0) ∈ V i} = univ := by
    refine eq_univ_of_forall fun i ↦ ?_
    change mk x (a 0) ∈ V i
    rw [mk_eq_mk_of_ne hne (a 0) (a i)]
    exact hx i
  have hbound := hord (mk x (a 0))
  rw [hall, ncard_univ, Nat.card_fin] at hbound
  omega

end WithOrigins

open PolishSpaces

private theorem real_embeds : EmbeddableInRealLine ℝ := ⟨id, IsEmbedding.id⟩

/-- Lines with any number of origins are countable-dimensional. -/
theorem LineWithOrigins.countableDimensional : CountableDimensionalSpace (LineWithOrigins I) := by
  have := real_embeds
  have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
  exact WithOrigins.countableDimensional

/-- A line with a positive finite number of origins has finite covering dimension. -/
theorem LineWithOrigins.finiteDimensional [Finite I] [Nonempty I] :
    FiniteDimensionalSpace (LineWithOrigins I) := by
  have := real_embeds
  have : DimAtMostOneSpace ℝ := embeddableInRealLine_dimAtMostOne
  have : FiniteDimensionalSpace ℝ := dimAtMostOne_finiteDimensional
  exact WithOrigins.finiteDimensional

/-- A line with infinitely many origins has infinite covering dimension. -/
theorem LineWithOrigins.not_finiteDimensional [Infinite I] :
    ¬FiniteDimensionalSpace (LineWithOrigins I) :=
  WithOrigins.not_finiteDimensional

/-- The circle with two origins is countable-dimensional. -/
theorem CircleTwoOrigins.countableDimensional : CountableDimensionalSpace CircleTwoOrigins := by
  have := circle_dimAtMostOne
  have : CountableDimensionalSpace Circle :=
    dimAtMostOne_secondCountable_regular_countableDimensional
  exact WithOrigins.countableDimensional

/-- The circle with two origins has finite covering dimension. -/
theorem CircleTwoOrigins.finiteDimensional : FiniteDimensionalSpace CircleTwoOrigins := by
  have := circle_dimAtMostOne
  have : FiniteDimensionalSpace Circle := dimAtMostOne_finiteDimensional
  exact WithOrigins.finiteDimensional

namespace CantorTwoOriginsSpace

private theorem cover (y : CantorTwoOriginsSpace) : y = ⟨none⟩ ∨ y ∈ range ι₁ := by
  rcases y with ⟨_|x⟩
  · exact Or.inl rfl
  · exact Or.inr ⟨x, rfl⟩

/-- Cantor space with two origins is countable-dimensional. -/
theorem countableDimensional : CountableDimensionalSpace CantorTwoOriginsSpace :=
  (countableDimensional_iff_of_extra_point isOpenEmbedding_ι₁.isEmbedding _ cover).mpr
    zeroDimensional_countableDimensional

/-- Cantor space with two origins has covering dimension at most one. -/
theorem dimAtMostOne : DimAtMostOneSpace CantorTwoOriginsSpace := by
  have h := CoveringDimLe.of_openEmbedding_finite_remainder isOpenEmbedding_ι₁
    (finite_singleton ⟨none⟩) cover zeroDimensional_lindelof_coveringDimLe_zero
  exact ⟨by simpa using h⟩

end CantorTwoOriginsSpace

/-- The double origin plane is countable-dimensional. -/
theorem DoubleOriginPlane.countableDimensional : CountableDimensionalSpace DoubleOriginPlane := by
  have := real_embeds
  have : CountableDimensionalSpace ℝ := embeddableInRealLine_countableDimensional
  have : CountableDimensionalSpace (ℝ × ℝ) := prod_countableDimensional
  have : CountableDimensionalSpace punctured :=
    countableDimensionalSpace_of_isEmbedding IsEmbedding.subtypeVal
  have := t2Space
  refine (countableDimensional_iff_of_discrete_remainder isOpenEmbedding_away.isEmbedding
    (S := {origin', pt 0}) (toFinite _).isDiscrete ?_).mpr inferInstance
  intro y
  rcases eq_origin'_or_eq_pt y with rfl | ⟨z, rfl⟩
  · exact Or.inl (mem_insert _ _)
  by_cases hz : z = 0
  · subst z
    exact Or.inl (mem_insert_of_mem _ rfl)
  · exact Or.inr ⟨⟨z, hz⟩, rfl⟩

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.DoorDimension
section _Consolidated_005

/-!
# Door spaces and measurable cardinals

Nonempty open sets consisting entirely of nonisolated points generate
an ultrafilter if there are any such sets. Failure of countable dimension
forces this ultrafilter to be free and countably complete.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology

namespace TopologyByExample.DoorSpace

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Below the first measurable cardinal a door space is a countable union
of discrete subspaces. -/
theorem countableDimensional_of_below [DoorSpace X] [h : BelowMeasurable X] :
    CountableDimensionalSpace X := by
  classical
  let D := {x : X | ¬ IsOpen ({x} : Set X)}
  let large (S : Set X) := ∃ U, IsOpen U ∧ U.Nonempty ∧ U ⊆ D ∧ U ⊆ S
  have closed {S : Set X} (hs : ¬large S) {A : Set X} (ha : A ⊆ D ∩ S) : IsClosed A := by
    rcases A.eq_empty_or_nonempty with rfl | hne
    · exact isClosed_empty
    exact (DoorSpace.out A).resolve_left fun ho ↦
      hs ⟨A, ho, hne, ha.trans inter_subset_left, ha.trans inter_subset_right⟩
  have cover (A : ℕ → Set X) (ha : ∀ n, ¬large (A n)) (hc : D ⊆ ⋃ n, A n) :
      CountableDimensionalSpace X := by
    let Z : ℕ → Set X
      | 0 => Dᶜ
      | n + 1 => D ∩ A n
    refine ⟨Z, eq_univ_of_forall fun x ↦ ?_, fun n ↦ ?_⟩
    · by_cases hx : x ∈ D
      · obtain ⟨n, hn⟩ := mem_iUnion.mp (hc hx)
        exact mem_iUnion.mpr ⟨n+1, show x ∈ D ∩ A n from ⟨hx, hn⟩⟩
      exact mem_iUnion.mpr ⟨0, hx⟩
    have hd : IsDiscrete (Z n) := by
      cases n with
      | zero =>
        refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
          ⟨{x}, not_not.mp hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
      | succ n =>
        exact isDiscrete_iff_forall_mem_exists_isClosed.mpr fun S hs ↦
          ⟨S, closed (ha n) hs, inter_eq_self_of_subset_left hs⟩
    have := isDiscrete_iff_discreteTopology.mp hd
    infer_instance
  by_contra hn
  have hu : large univ := by
    by_contra he
    exact hn (cover (fun _ ↦ univ) (fun _ ↦ he) (fun x _ ↦ mem_iUnion.mpr ⟨0, mem_univ x⟩))
  have hinter {S T : Set X} (hs : large S) (ht : large T) : large (S ∩ T) := by
    obtain ⟨U, ho, ⟨x, hx⟩, hd, hu⟩ := hs
    obtain ⟨V, hv, ⟨y, hy⟩, hd', ht'⟩ := ht
    refine ⟨U ∩ V, ho.inter hv, ?_, inter_subset_left.trans hd, inter_subset_inter hu ht'⟩
    exact not_disjoint_iff_nonempty_inter.mp (not_separated (hd hx) (hd' hy) ho hv hx hy)
  let F : Filter X :=
    { sets := {S | large S}
      univ_sets := hu
      sets_of_superset := by
        rintro _ _ ⟨U, ho, he, hd, hs⟩ hst
        exact ⟨U, ho, he, hd, hs.trans hst⟩
      inter_sets := hinter }
  have hf (S : Set X) : Sᶜ ∉ F ↔ S ∈ F := by
    change ¬ large Sᶜ ↔ large S
    constructor
    · intro hc
      obtain ⟨U, ho, he, hd, -⟩ := hu
      have hs : IsClosed (D ∩ Sᶜ) := closed hc subset_rfl
      have hu' : (U \ (D ∩ Sᶜ)).Nonempty := by
        rw [sdiff_nonempty]
        exact fun hsub ↦ hc ⟨U, ho, he, hd, hsub.trans inter_subset_right⟩
      exact ⟨_, ho.sdiff hs, hu', sdiff_subset.trans hd,
        fun _ hx ↦ by_contra fun he ↦ hx.2 ⟨hd hx.1, he⟩⟩
    intro hs hc
    obtain ⟨U, -, ⟨x, hx⟩, -, hsub⟩ := hinter hs hc
    exact (hsub hx).2 (hsub hx).1
  let v := Ultrafilter.ofComplNotMemIff F hf
  have hi : CountableInterFilter (v : Filter X) := by
    constructor
    intro S hs hm
    rcases S.eq_empty_or_nonempty with rfl | hne
    · simp
    obtain ⟨f, rfl⟩ := hs.exists_eq_range hne
    rw [sInter_range]
    by_contra hc
    let A : ℕ → Set X
      | 0 => ⋂ n, f n
      | n+1 => (f n)ᶜ
    apply hn
    apply cover A
    · rintro (_ | n)
      · exact hc
      exact (hf (f n)).mpr (hm _ (mem_range_self n))
    intro x _
    by_cases hx : ∀ n, x ∈ f n
    · exact mem_iUnion.mpr ⟨0, mem_iInter.mpr hx⟩
    obtain ⟨n, hn⟩ := not_forall.mp hx
    exact mem_iUnion.mpr ⟨n+1, hn⟩
  obtain ⟨x, hx⟩ := h.out v hi
  obtain ⟨U, ho, ⟨y, hy⟩, hd, hs⟩ := (show large {x} from hx)
  have he : U = {x} := Subset.antisymm hs (singleton_subset_iff.mpr (hs hy ▸ hy))
  exact hd hy (by rw [show y = x from hs hy, ← he]; exact ho)

@[instance_reducible]
private def topology {A : Type u} (v : Ultrafilter A) : TopologicalSpace A where
  IsOpen S := S ∈ v ∨ S = ∅
  isOpen_univ := Or.inl univ_mem
  isOpen_inter S T := by
    rintro (hs | rfl) (ht | rfl)
    exacts [Or.inl (inter_mem hs ht), Or.inr (inter_empty _), Or.inr (empty_inter _),
      Or.inr (empty_inter _)]
  isOpen_sUnion S hs := by
    by_cases h : ∃ s ∈ S, s ∈ v
    · obtain ⟨s, hs, hv⟩ := h
      exact Or.inl (mem_of_superset hv (subset_sUnion_of_mem hs))
    exact Or.inr (sUnion_eq_empty.mpr fun s hm ↦ (hs s hm).resolve_left fun hv ↦ h ⟨s, hm, hv⟩)

/-- The free countably complete ultrafilter topology is a door topology
with no countable cover by zero-dimensional subspaces. -/
theorem exists_not_countableDimensional_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X), DoorSpace X ∧ ¬CountableDimensionalSpace X) ↔
      ∃ A : Type u, BelowMeasurable.MeasurableSize A := by
  rw [← BelowMeasurable.exists_not_below_iff]
  constructor
  · rintro ⟨X, t, hd, hn⟩
    exact ⟨X, fun h ↦ hn countableDimensional_of_below⟩
  rintro ⟨A, ha⟩
  have hex : ∃ v : Ultrafilter A, CountableInterFilter (v : Filter A) ∧ ∀ x, {x} ∉ v := by
    by_contra! h
    exact ha ⟨h⟩
  obtain ⟨v, hv, hf⟩ := hex
  let : TopologicalSpace A := topology v
  have hm {U : Set A} (ho : IsOpen U) (he : U.Nonempty) : U ∈ v :=
    (show U ∈ v ∨ U = ∅ from ho).resolve_right he.ne_empty
  have : Nonempty A := (Ultrafilter.nonempty_of_mem (univ_mem : univ ∈ v)).to_subtype.map
    Subtype.val
  have : T1Space A :=
    ⟨fun x ↦ isOpen_compl_iff.mp (Or.inl (Ultrafilter.compl_mem_iff_notMem.mpr (hf x)))⟩
  have : PreirreducibleSpace A := by
    refine ⟨fun U V hu hV he he' ↦ ?_⟩
    rw [univ_inter] at he he' ⊢
    exact Ultrafilter.nonempty_of_mem (inter_mem (hm hu he) (hm hV he'))
  have : BaireSpace A := by
    refine ⟨fun f ho hd ↦ dense_iff_inter_open.mpr fun U hu he ↦ ?_⟩
    have hi : (⋂ n, f n) ∈ (v : Filter A) :=
      countable_iInter_mem.mpr fun n ↦ hm (ho n) (hd n).nonempty
    exact Ultrafilter.nonempty_of_mem (inter_mem (hm hu he) hi)
  refine ⟨A, topology v, ⟨fun s ↦ ?_⟩, fun hd ↦ ?_⟩
  · exact (v.mem_or_compl_mem s).imp (fun hs ↦ Or.inl hs)
      (fun hs ↦ isOpen_compl_iff.mp (Or.inl hs))
  have := subsingleton_of_baire_preirreducible_t1_countableDimensional (X := A)
  let x := Classical.arbitrary A
  exact hf x (by rw [show ({x} : Set A) = univ from
    eq_univ_of_forall fun _ ↦ Subsingleton.elim _ _]; exact univ_mem)

end TopologyByExample.DoorSpace

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.FiniteKrullDimension
section _Consolidated_006

/-!
# Krull dimension of finite T₀ spaces

The specialization-order comparison and the strict drop on proper closed
subspaces are adapted from OpenAI's topology library (see LICENSING.md).
The finite-space criteria concern Krull dimension, distinct from covering dimension.

This file was adapted by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace Order

namespace TopologyByExample

attribute [local instance] specializationOrder in
/-- On a sober space, the Krull dimension counts chains of points under specialisation. -/
lemma topologicalKrullDim_eq_krullDim (X : Type*) [TopologicalSpace X] [T0Space X]
    [QuasiSober X] : topologicalKrullDim X = Order.krullDim X :=
  Order.krullDim_eq_of_orderIso irreducibleSetEquivPoints

section

variable {X : Type*} [TopologicalSpace X] [IrreducibleSpace X]

/-- A proper closed subspace of an irreducible space has dimension strictly below any
finite upper bound for the ambient dimension. Empty subspaces have dimension `⊥`, so this
also includes the dimension-zero case. -/
theorem topologicalKrullDim_lt_of_isClosed_of_ne_univ {S : Set X}
    (hS : IsClosed S) (hproper : S ≠ Set.univ) {n : ℕ}
    (hdim : topologicalKrullDim X ≤ n) : topologicalKrullDim S < n := by
  apply krullDim_lt_coe_iff.mpr
  intro l
  let φ := IrreducibleCloseds.map (Subtype.val : S → X) continuous_subtypeVal
  have hφ : StrictMono φ :=
    IrreducibleCloseds.map_strictMono_of_isInducing IsInducing.subtypeVal
  let topX : IrreducibleCloseds X :=
    ⟨Set.univ, IrreducibleSpace.isIrreducible_univ X, isClosed_univ⟩
  have hlast : (l.map φ hφ).last < topX := by
    refine lt_of_le_of_ne (fun _ _ => Set.mem_univ _) ?_
    intro he
    have hsub : (φ l.last : Set X) ⊆ S :=
      closure_minimal (by rintro _ ⟨x, _, rfl⟩; exact x.property) hS
    have he' : φ l.last = topX := he
    rw [he'] at hsub
    exact hproper (Set.Subset.antisymm (Set.subset_univ S) hsub)
  have hle := (LTSeries.length_le_krullDim ((l.map φ hφ).snoc topX hlast)).trans hdim
  have hnat : l.length + 1 ≤ n := by
    have hlen : ((l.length + 1 : ℕ) : WithBot ℕ∞) ≤ n := by simpa using hle
    exact ENat.natCast_le_natCast.mp (WithBot.coe_le_coe.mp hlen)
  omega

end

namespace FiniteT0

variable (X : Type*) [TopologicalSpace X] [Finite X] [T0Space X]

/-- The empty space has dimension bottom. All other discrete finite spaces have
Krull dimension zero. -/
theorem krullDim_nonpos_iff_discrete : topologicalKrullDim X ≤ 0 ↔ DiscreteTopology X := by
  let _ := specializationOrder X
  let _ := isUpperSet_specializationOrder X
  let _ : SoberSpace X := soberSpace_of_finite_of_t0Space
  rw [topologicalKrullDim_eq_krullDim, krullDim_nonpos_iff_forall_isMax,
    discreteTopology_iff_isOpen_singleton]
  exact forall_congr' fun x ↦ (isOpen_singleton_iff_isMax x).symm

/-- A finite T₀ space has Krull dimension at most one precisely when each
singleton is closed or open. -/
theorem krullDim_le_one_iff_singletons :
    topologicalKrullDim X ≤ 1 ↔ ∀ x : X, IsClosed ({x} : Set X) ∨ IsOpen ({x} : Set X) := by
  let _ := specializationOrder X
  let _ := isUpperSet_specializationOrder X
  let _ : SoberSpace X := soberSpace_of_finite_of_t0Space
  rw [topologicalKrullDim_eq_krullDim, krullDim_le_one_iff]
  simp only [isClosed_singleton_iff_isMin, isOpen_singleton_iff_isMax]

end FiniteT0

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.FixedPlanes
section _Consolidated_007

/-!
# Fixed-point-free maps on planes, rays and graphs

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

private theorem fixedFreeLine {X : Type*} [TopologicalSpace X] {p : X → ℝ} {g : ℝ → X}
    (hp : Continuous p) (hg : Continuous g) (h : ∀ t, p (g t) = t) :
    ¬ FixedPointProperty X := by
  intro hf
  obtain ⟨x, hx⟩ := hf.out _ (hg.comp (hp.add (continuous_const (y := (1 : ℝ)))))
  exact (lt_add_one (p x)).ne' ((h _).symm.trans (congrArg p hx))

/-- Shift one coordinate and return along a continuous line. -/
theorem DeletedDiameter.not_fixedPointProperty : ¬ FixedPointProperty DeletedDiameter := by
  apply fixedFreeLine continuous_toPlane.snd (continuous_line 0 (v := (0, 1)) one_ne_zero)
  intro t
  change 0 + t * 1 = t
  ring

/-- Shift one coordinate and return along a continuous line. -/
theorem DeletedRadius.not_fixedPointProperty : ¬ FixedPointProperty DeletedRadius := by
  apply fixedFreeLine continuous_toPlane.snd (continuous_line 0 (v := (0, 1)) one_ne_zero)
  intro t
  change 0 + t * 1 = t
  ring

/-- Shift one coordinate and return along a continuous line. -/
theorem Niemytzki.not_fixedPointProperty : ¬ FixedPointProperty Niemytzki := by
  apply fixedFreeLine continuous_toPlane.fst (g := fun t ↦ ofPlane (t, 1))
  · exact continuous_iff_continuousAt.mpr fun _ ↦
      (continuousAt_ofPlane (q := (_, 1)) zero_lt_one).comp (f := fun t : ℝ ↦ (t, 1))
        (continuous_id.prodMk continuous_const).continuousAt
  · intro t; rfl

/-- Shift one coordinate and return along a continuous line. -/
theorem Butterfly.not_fixedPointProperty : ¬ FixedPointProperty Butterfly := by
  apply fixedFreeLine continuous_toPlane.fst (g := fun t ↦ ofPlane (t, 1))
  · exact continuous_iff_continuousAt.mpr fun _ ↦
      (continuousAt_ofPlane (q := (_, 1)) zero_lt_one).comp (f := fun t : ℝ ↦ (t, 1))
        (continuous_id.prodMk continuous_const).continuousAt
  · intro t; rfl

/-- Shift one coordinate and return along a continuous line. -/
theorem RadialPlane.not_fixedPointProperty : ¬ FixedPointProperty RadialPlane := by
  apply fixedFreeLine continuous_toPlane.snd (continuous_vertical 0)
  intro t; rfl

/-- Shift one coordinate and return along a continuous line. -/
theorem DoubleOriginPlane.not_fixedPointProperty : ¬ FixedPointProperty DoubleOriginPlane := by
  apply fixedFreeLine continuous_proj.fst (g := fun t ↦ pt (t, 1))
  · exact continuousOn_pt_punctured.comp_continuous
      (continuous_id.prodMk continuous_const) fun t ↦ by simp [punctured]
  · intro t; rfl

/-- Shift one coordinate and return along a continuous line. -/
theorem EverywhereDoubledLine.not_fixedPointProperty :
    ¬ FixedPointProperty EverywhereDoubledLine := by
  apply fixedFreeLine continuous_coord continuous_lower
  intro t; rfl

/-- Return to the horizontal axis one unit to the right. -/
theorem NestedAngles.not_fixedPointProperty : ¬ FixedPointProperty NestedAngles := by
  exact fixedFreeLine (continuous_subtypeVal.fst)
    (g := fun t ↦ ⟨(t, 0), Or.inr rfl⟩)
    ((continuous_id.prodMk continuous_const).subtype_mk _) fun _ ↦ rfl

/-- The real part retracts onto a single line. -/
theorem RadialInterval.not_fixedPointProperty : ¬ FixedPointProperty RadialInterval := by
  have h : Continuous fun p : RadialInterval ↦ (toRI.symm p).re := by
    apply continuous_of_lineMap
    intro u _
    change Continuous fun t : ℝ ↦ ((t : ℂ) * u).re
    fun_prop
  exact fixedFreeLine h (continuous_lineMap (u := 1) one_ne_zero)
    fun t ↦ by change ((t : ℂ) * 1).re = t; simp

/-- The real axis is isometric to the ordinary line. -/
theorem RadialMetric.not_fixedPointProperty : ¬ FixedPointProperty RadialMetric := by
  have hi : Isometry (fun t : ℝ ↦ toRad t) := by
    apply Isometry.of_dist_eq
    intro x y
    simp [dist_eq, rdist_of_coll (show Coll x y by simp [Coll]), ← Complex.ofReal_sub,
      Real.dist_eq]
  exact fixedFreeLine (Complex.continuous_re.comp continuous_symm_toRad)
    hi.continuous fun _ ↦ rfl

/-- Retract onto the rim and take the antipode. -/
theorem WheelWithoutHub.not_fixedPointProperty : ¬FixedPointProperty WheelWithoutHub := by
  intro h
  obtain ⟨z, hz⟩ := h.out _ (continuous_rim.comp continuous_direction.neg)
  have he : -direction z = direction z :=
    (direction_radius _ _).symm.trans (congrArg direction hz)
  exact (direction z).coe_ne_zero (neg_eq_self.mp (congrArg (fun y : Circle ↦ (y : ℂ)) he))

/-- The positive half-line has its ordinary topology. -/
theorem DeletedSequenceOfIntervals.not_fixedPointProperty :
    ¬ FixedPointProperty DeletedSequenceOfIntervals := by
  intro h
  let g := fun x : DeletedSequenceOfIntervals ↦ |toReal x| + 1
  have hg : Continuous g := continuous_toReal.abs.add continuous_const
  have hf : Continuous (toReal.symm ∘ g) :=
    continuous_iff_continuousAt.mpr fun x ↦
      (continuousAt_toReal_symm (x := g x) (by unfold g; positivity)).comp hg.continuousAt
  obtain ⟨x, hx⟩ := h.out _ hf
  exact ((le_abs_self (toReal x)).trans_lt (lt_add_one _)).ne' (congrArg toReal hx)

namespace InfiniteCage

private def shift (p : ℝ × ℝ × ℝ) : ℝ × ℝ × ℝ :=
  (p.1 / (p.1 + 1), p.2.1 + 2, p.2.2 * p.2.1 / ((p.1 + 1) ^ 2 * (p.2.1 + 2)))

private theorem shift_mem (p : InfiniteCage) : shift p ∈ cage := by
  obtain ⟨m, h⟩ := mem_iUnion.mp p.property
  refine mem_iUnion.mpr ⟨m + 1, ?_⟩
  rcases h with (h | h) | h
  · obtain ⟨hx, hy, hy', hz⟩ := mem_segA.mp h
    refine .inl (.inl (mem_segA.mpr ?_))
    simp only [shift, hx, Nat.cast_add, Nat.cast_one, hz, zero_mul, zero_div, and_true]
    refine ⟨?_, by linarith, by linarith⟩
    field_simp
    ring
  · obtain ⟨hx, hy, hy', hz⟩ := mem_segB.mp h
    refine .inl (.inr (mem_segB.mpr ?_))
    simp only [shift, hx, Nat.cast_add, Nat.cast_one, hz, zero_mul, zero_div]
    exact ⟨trivial, by linarith, by linarith, trivial⟩
  obtain ⟨hx, hx', hy, hz⟩ := mem_arcC.mp h
  refine .inr (mem_arcC.mpr ?_)
  simp only [shift, hy, hz, Nat.cast_add, Nat.cast_one]
  refine ⟨by positivity, ?_, by ring, ?_⟩
  · rw [le_div_iff₀ (by positivity)] at hx'
    field_simp
    linarith
  · field_simp
    ring

/-- A single continuous formula moves each piece to the next one. -/
theorem not_fixedPointProperty : ¬ FixedPointProperty InfiniteCage := by
  intro h
  have hn (p : InfiniteCage) : 0 ≤ p.val.1 ∧ 0 ≤ p.val.2.1 := by
    obtain ⟨m, hm⟩ := mem_iUnion.mp p.property
    rcases hm with (hm | hm) | hm
    · obtain ⟨hx, hy, -⟩ := mem_segA.mp hm
      exact ⟨hx.symm ▸ by positivity, hy⟩
    · obtain ⟨hx, hy, -⟩ := mem_segB.mp hm
      exact ⟨hx.ge, by linarith⟩
    obtain ⟨hx, _, hy, _⟩ := mem_arcC.mp hm
    exact ⟨hx, hy.symm ▸ by positivity⟩
  have hc : Continuous fun p : InfiniteCage ↦ shift p.val := by
    unfold shift
    fun_prop (disch := intro p; obtain ⟨hx, hy⟩ := hn p; positivity)
  obtain ⟨p, hp⟩ := h.out _ (hc.subtype_mk shift_mem)
  have he : p.val.2.1 + 2 = p.val.2.1 := congrArg (fun q : InfiniteCage ↦ q.val.2.1) hp
  linarith

end InfiniteCage

/-- Clamp to the first compact interval, then move strictly towards the missing endpoint. -/
theorem OpenLongRay.not_fixedPointProperty : ¬FixedPointProperty OpenLongRay := by
  intro h
  let b := (r 0).val
  obtain ⟨e⟩ := LongRay.nonempty_homeomorph_Icc (r 0).property
  let a : Icc (⊥ : LongRay) b := ⟨⊥, le_rfl, bot_le⟩
  let p (x : OpenLongRay) : Icc (⊥ : LongRay) b := ⟨min x.val b, bot_le, min_le_right _ _⟩
  have hp : Continuous p := (continuous_subtypeVal.min continuous_const).subtype_mk _
  have hne (x : OpenLongRay) : e (p x) ≠ e a := by
    intro he
    exact (lt_min x.property (r 0).property).ne'
      (congrArg Subtype.val (e.injective he))
  let g (x : OpenLongRay) : unitInterval :=
    ⟨((e (p x)).val + (e a).val) / 2, by
      obtain ⟨h₁, h₂⟩ := (e (p x)).property
      obtain ⟨h₃, h₄⟩ := (e a).property
      constructor <;> linarith⟩
  have hg : Continuous g := by unfold g; fun_prop
  have hpos (x) : ⊥ < (e.symm (g x)).val := by
    apply lt_of_le_of_ne bot_le
    intro he
    have he' : g x = e a := e.symm_apply_eq.mp (Subtype.ext he.symm)
    have ht : ((e (p x)).val + (e a).val) / 2 = (e a).val := congrArg Subtype.val he'
    exact hne x (Subtype.ext (by linarith))
  let F (x) : OpenLongRay := ⟨(e.symm (g x)).val, hpos x⟩
  have hF : Continuous F := (e.symm.continuous.comp hg).subtypeVal.subtype_mk _
  obtain ⟨x, hx⟩ := h.out _ hF
  have he : p (F x) = e.symm (g x) := Subtype.ext (min_eq_left (e.symm (g x)).property.2)
  rw [hx] at he
  have he' := e.eq_symm_apply.mp he
  have ht : (e (p x)).val = ((e (p x)).val + (e a).val) / 2 := congrArg Subtype.val he'
  exact hne x (Subtype.ext (by linarith))

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.FrechetProductMetric
section _Consolidated_008

/-!
# The weighted-sum Fréchet metric on a countable product

Coordinates start at zero, so the weight of coordinate `n` is `2^(-(n+1))`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.FrechetProductMetric

/-- The geometric weight of a zero-based coordinate. -/
def weight (n : ℕ) : ℝ := (1 / 2) ^ (n + 1)

/-- Every coordinate has strictly positive weight. -/
theorem weight_pos (n : ℕ) : 0 < weight n := by unfold weight; positivity

/-- The geometric weights are summable. -/
theorem summable_weight : Summable weight :=
  summable_geometric_two.comp_injective Nat.succ_injective

/-- Finitely many positive numbers have a common positive lower bound. -/
private theorem finite_positive_bound (F : Finset ℕ) (r : ℕ → ℝ)
    (hr : ∀ i ∈ F, 0 < r i) : ∃ ε > 0, ∀ i ∈ F, ε ≤ r i := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨1, zero_lt_one, by simp⟩
  | @insert i F hi ih =>
    obtain ⟨ε, hε, he⟩ := ih (fun j hj ↦ hr j (Finset.mem_insert_of_mem hj))
    refine ⟨min (r i) ε, lt_min (hr i (Finset.mem_insert_self _ _)) hε, ?_⟩
    intro j hj
    rcases Finset.mem_insert.mp hj with rfl | hj
    · exact min_le_left _ _
    · exact (min_le_right _ _).trans (he j hj)

variable {X : Type*} [MetricSpace X]

/-- The weighted sum of the coordinate distances. -/
def distance (x y : ℕ → X) : ℝ := ∑' n, weight n * dist (x n) (y n)

variable {B : ℝ} (hb : ∀ x y : X, dist x y ≤ B)
include hb

/-- Bounded coordinate distances give a summable series. -/
theorem summable_distance (x y : ℕ → X) : Summable (fun n ↦ weight n * dist (x n) (y n)) := by
  apply Summable.of_nonneg_of_le (fun n ↦ mul_nonneg (weight_pos n).le dist_nonneg)
    (fun n ↦ ?_) (summable_weight.mul_right B)
  simpa using mul_le_mul_of_nonneg_left (hb (x n) (y n)) (weight_pos n).le

/-- Each weighted coordinate distance is bounded by the whole distance. -/
theorem term_le_distance (x y : ℕ → X) (n : ℕ) :
    weight n * dist (x n) (y n) ≤ distance x y :=
  (summable_distance hb x y).le_tsum n (fun i _ ↦ mul_nonneg (weight_pos i).le dist_nonneg)

/-- The weighted sum satisfies the triangle inequality. -/
theorem distance_triangle (x y z : ℕ → X) : distance x z ≤ distance x y + distance y z := by
  calc
    distance x z ≤ ∑' n, (weight n * dist (x n) (y n) + weight n * dist (y n) (z n)) :=
      (summable_distance hb x z).tsum_le_tsum (fun n ↦ by
        rw [← mul_add]
        exact mul_le_mul_of_nonneg_left (dist_triangle _ _ _) (weight_pos n).le)
        ((summable_distance hb x y).add (summable_distance hb y z))
    _ = distance x y + distance y z :=
      (summable_distance hb x y).tsum_add (summable_distance hb y z)

/-- Weighted distance from a fixed point is continuous in the product topology. -/
theorem continuous_distance (x : ℕ → X) : Continuous (distance x) := by
  apply continuous_tsum (fun n ↦ ((continuous_const.dist (continuous_apply n)).const_mul _))
    (summable_weight.mul_right B)
  intro n y
  rw [Real.norm_eq_abs, abs_of_nonneg (mul_nonneg (weight_pos n).le dist_nonneg)]
  simpa using mul_le_mul_of_nonneg_left (hb (x n) (y n)) (weight_pos n).le

/-- The weighted balls give exactly the product topology. -/
theorem distance_open_iff (s : Set (ℕ → X)) :
    IsOpen s ↔ ∀ x ∈ s, ∃ ε > 0, ∀ y, distance x y < ε → y ∈ s := by
  classical
  constructor
  · intro hs x hx
    obtain ⟨F, U, hU, hsub⟩ := isOpen_pi_iff.mp hs x hx
    have hex (i : ℕ) : ∃ r > 0, i ∈ F → Metric.ball (x i) r ⊆ U i := by
      by_cases hi : i ∈ F
      · obtain ⟨r, hr, hs⟩ := Metric.isOpen_iff.mp (hU i hi).1 (x i) (hU i hi).2
        exact ⟨r, hr, fun _ ↦ hs⟩
      · exact ⟨1, zero_lt_one, fun h ↦ (hi h).elim⟩
    choose r hr hball using hex
    obtain ⟨ε, hε, he⟩ := finite_positive_bound F (fun i ↦ weight i * r i)
      (fun i _ ↦ mul_pos (weight_pos i) (hr i))
    refine ⟨ε, hε, fun y hy ↦ hsub ?_⟩
    intro i hi
    apply hball i hi
    have hmul : weight i * dist (x i) (y i) < weight i * r i :=
      (term_le_distance hb x y i).trans_lt (hy.trans_le (he i hi))
    have hd : dist (x i) (y i) < r i := (mul_lt_mul_iff_right₀ (weight_pos i)).mp hmul
    simpa only [Metric.mem_ball, dist_comm] using hd
  · intro h
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨ε, hε, hsub⟩ := h x hx
    have ho : IsOpen {y | distance x y < ε} :=
      isOpen_lt (continuous_distance hb x) continuous_const
    have hxball : x ∈ {y | distance x y < ε} := by simpa [distance] using hε
    exact Filter.mem_of_superset (ho.mem_nhds hxball) hsub

/-- The actual Fréchet metric, with the original product topology. -/
@[instance_reducible]
def metric (X : Type*) [MetricSpace X] {B : ℝ} (hb : ∀ x y : X, dist x y ≤ B) :
    MetricSpace (ℕ → X) :=
  MetricSpace.ofDistTopology distance (by intro x; simp [distance])
    (by intro x y; simp [distance, dist_comm]) (distance_triangle hb) (distance_open_iff hb)
    (by
      intro x y h
      funext n
      apply eq_of_dist_eq_zero
      have hi := term_le_distance hb x y n
      rw [h] at hi
      have hw := weight_pos n
      have hd : 0 ≤ dist (x n) (y n) := dist_nonneg
      nlinarith)

/-- The exact distance is the weighted sum specified in the construction. -/
theorem metric_dist (x y : ℕ → X) :
    (metric X hb).dist x y = ∑' n, (1 / 2 : ℝ) ^ (n + 1) * dist (x n) (y n) := rfl

/-- The weighted-sum metric induces exactly the countable product topology. -/
theorem metric_topology : (metric X hb).toUniformSpace.toTopologicalSpace =
    (inferInstance : TopologicalSpace (ℕ → X)) := rfl

/-- The identity identifies the weighted metric space with the countable topological product. -/
def identityHomeomorph :
    @Homeomorph (ℕ → X) (ℕ → X) (metric X hb).toUniformSpace.toTopologicalSpace inferInstance :=
  Homeomorph.refl _

/-- The metric has the stated weighted distance and exactly the product topology. -/
theorem metric_spec :
    (∀ x y : ℕ → X, (metric X hb).dist x y =
      ∑' n, (1 / 2 : ℝ) ^ (n + 1) * dist (x n) (y n)) ∧
    (metric X hb).toUniformSpace.toTopologicalSpace =
      (inferInstance : TopologicalSpace (ℕ → X)) :=
  ⟨metric_dist hb, metric_topology hb⟩

end TopologyByExample.FrechetProductMetric

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.LiphamObstructionsWave2
section _Consolidated_009

/-!
# Wave-2 ZFC obstructions for Lipham spaces

Two further ZFC obstruction theorems built on the hyperconnectedness of locally connected
$T_1$ nondegenerate biconnected spaces:

* `separableSpace_of_locallyConnected_hasCountableDispersionSet_t1_biconnected`: every locally
  connected, $T_1$, nondegenerate, biconnected space with a countable dispersion set is separable
  (the countable dispersion set must be dense, since any nonempty open subset of its complement
  would be dense, connected, and nondegenerate).
* `not_cdh_of_separable_locallyConnected_lindelof_t1_biconnected`: every separable, locally
  connected, Lindelöf, $T_1$, nondegenerate, biconnected space fails to be countable dense
  homogeneous (dropping the homogeneity hypothesis from the wave-1 result).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Every locally connected, $T_1$, nondegenerate, biconnected space with a countable dispersion
set is separable. -/
theorem separableSpace_of_locallyConnected_hasCountableDispersionSet_t1_biconnected
    [LocallyConnectedSpace X] [HasCountableDispersionSet X] [T1Space X] [Nontrivial X]
    [BiconnectedSpace X] : SeparableSpace X := by
  let : PreirreducibleSpace X := preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  obtain ⟨D, hDcnt, hDtd⟩ := ‹HasCountableDispersionSet X›
  refine ⟨⟨D, hDcnt, ?_⟩⟩
  rw [dense_iff_closure_eq]
  by_contra hne
  have hUne : (closure D)ᶜ.Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.compl_empty_iff] at hemp
    exact hne hemp
  have hUo : IsOpen (closure D)ᶜ := isClosed_closure.isOpen_compl
  have hUdense : Dense (closure D)ᶜ := hUo.dense hUne
  have hUconn : IsPreconnected (closure D)ᶜ := isPreconnected_of_dense_of_preirreducible hUdense
  have hUsub : (closure D)ᶜ ⊆ Dᶜ := compl_subset_compl.mpr subset_closure
  have hUss : (closure D)ᶜ.Subsingleton := hDtd _ hUsub hUconn
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨x, hxU⟩ := hUne
  have hopen_sing : IsOpen ({x} : Set X) := by
    have heq : ({x} : Set X) = (closure D)ᶜ := by
      ext y; exact ⟨fun hy ↦ hy ▸ hxU, fun hy ↦ hUss hy hxU⟩
    exact heq ▸ hUo
  have huniv : ({x} : Set X) = Set.univ :=
    (isClopen_iff.mp ⟨isClosed_singleton, hopen_sing⟩).resolve_left (singleton_nonempty x).ne_empty
  have ha : a ∈ ({x} : Set X) := huniv ▸ trivial
  have hb : b ∈ ({x} : Set X) := huniv ▸ trivial
  exact hab (ha.trans hb.symm)

/-- Every separable, locally connected, Lindelöf, $T_1$, nondegenerate, biconnected space is not
countable dense homogeneous. -/
theorem not_cdh_of_separable_locallyConnected_lindelof_t1_biconnected
    [SeparableSpace X] [LocallyConnectedSpace X] [LindelofSpace X] [T1Space X] [Nontrivial X]
    [BiconnectedSpace X] : ¬ CountableDenseHomogeneousSpace X := by
  intro hcdh
  let : PreirreducibleSpace X := preirreducibleSpace_of_locallyConnected_t1_nontrivial_biconnected
  -- Obtain a nonempty countable open subset `U` (which is automatically dense).
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense X
  have hDc_not_dense : ¬ Dense Dᶜ := fun hDc ↦ by
    have hAc := isPreconnected_of_dense_of_preirreducible hDdense
    have hAcc := isPreconnected_of_dense_of_preirreducible hDc
    rcases BiconnectedSpace.partition_subsingleton D Dᶜ hAc hAcc
        disjoint_compl_right (union_compl_self D) with hDs | hDcs
    · obtain ⟨a, b, hab⟩ := exists_pair_ne X
      obtain ⟨x, hxD⟩ := hDdense.nonempty
      have hDc_eq : Dᶜ = {x}ᶜ := by
        ext y; simp only [mem_compl_iff, mem_singleton_iff]
        exact ⟨fun hy h ↦ hy (h ▸ hxD), fun h hy ↦ h (hDs hy hxD)⟩
      have hopen : IsOpen ({x} : Set X) := by
        -- `D = {x}` is dense in a T1 space, so `{x}ᶜ` is empty, contradicting nontriviality
        have : closure D = {x} := by
          have : D = {x} := by ext y; exact ⟨fun hy ↦ hDs hy hxD, fun hy ↦ hy ▸ hxD⟩
          rw [this, isClosed_singleton.closure_eq]
        rw [hDdense.closure_eq] at this
        have ha : a ∈ ({x} : Set X) := this ▸ trivial
        have hb : b ∈ ({x} : Set X) := this ▸ trivial
        exact (hab (ha.trans hb.symm)).elim
      exact (hab (by
        have huniv := (isClopen_iff.mp ⟨isClosed_singleton, hopen⟩).resolve_left
          (singleton_nonempty x).ne_empty
        have ha : a ∈ ({x} : Set X) := huniv ▸ trivial
        have hb : b ∈ ({x} : Set X) := huniv ▸ trivial
        exact ha.trans hb.symm))
    · obtain ⟨a, b, hab⟩ := exists_pair_ne X
      obtain ⟨x, hxDc⟩ := hDc.nonempty
      have : closure Dᶜ = {x} := by
        have : Dᶜ = {x} := by ext y; exact ⟨fun hy ↦ hDcs hy hxDc, fun hy ↦ hy ▸ hxDc⟩
        rw [this, isClosed_singleton.closure_eq]
      rw [hDc.closure_eq] at this
      have ha : a ∈ ({x} : Set X) := this ▸ trivial
      have hb : b ∈ ({x} : Set X) := this ▸ trivial
      exact hab (ha.trans hb.symm)
  rw [dense_iff_closure_eq] at hDc_not_dense
  let U : Set X := (closure Dᶜ)ᶜ
  have hUo : IsOpen U := isClosed_closure.isOpen_compl
  have hUne : U.Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty, Set.compl_empty_iff] at hemp
    exact hDc_not_dense hemp
  have hUcnt : U.Countable := hDcnt.mono fun x hx ↦ by by_contra hxD; exact hx (subset_closure hxD)
  have hUdense : Dense U := hUo.dense hUne
  -- For every `x : X`, CDH maps the open set `U` onto `insert x U`, so `insert x U` is open!
  have hopen_ins (x : X) : IsOpen (insert x U) := by
    obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out U (insert x U)
      hUcnt hUdense (hUcnt.insert x) (hUdense.mono (subset_insert x U))
    exact he ▸ e.isOpenMap U hUo
  have hcov : Set.univ ⊆ ⋃ x : X, insert x U := fun x _ ↦
    mem_iUnion.mpr ⟨x, mem_insert x U⟩
  obtain ⟨t, htcnt, htcov⟩ :=
    isLindelof_iff_countable_subcover.mp (isLindelof_univ (X := X)) (fun x ↦ insert x U)
      hopen_ins hcov
  have huniv_cnt : (Set.univ : Set X).Countable :=
    (htcnt.biUnion fun x _ ↦ hUcnt.insert x).mono htcov
  have : Countable X := Set.countable_univ_iff.mp huniv_cnt
  -- A countable crowded T1 space is never CDH (`univ` vs `{x₀}ᶜ`).
  obtain ⟨x₀, _, _⟩ := exists_pair_ne X
  have hd_compl : Dense ({x₀}ᶜ : Set X) := by
    rw [dense_iff_inter_open]
    intro V hVo hVne
    by_contra hemp
    have hVsub : V ⊆ {x₀} := fun y hyV ↦ by
      by_contra hne
      exact hemp ⟨y, hyV, hne⟩
    have hVeq : V = {x₀} := by
      obtain ⟨y, hyV⟩ := hVne
      have hy0 : y = x₀ := hVsub hyV
      ext z; exact ⟨fun hz ↦ hVsub hz, fun hz ↦ hz ▸ hy0 ▸ hyV⟩
    have huniv := (isClopen_iff.mp ⟨isClosed_singleton, hVeq ▸ hVo⟩).resolve_left
      (singleton_nonempty x₀).ne_empty
    obtain ⟨a, b, hab⟩ := exists_pair_ne X
    have ha : a ∈ ({x₀} : Set X) := huniv ▸ trivial
    have hb : b ∈ ({x₀} : Set X) := huniv ▸ trivial
    exact hab (ha.trans hb.symm)
  obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out Set.univ ({x₀}ᶜ : Set X)
    (Set.to_countable _) dense_univ (Set.to_countable _) hd_compl
  have : x₀ ∈ ({x₀}ᶜ : Set X) := by
    rw [← he]; exact ⟨e.symm x₀, trivial, e.apply_symm_apply x₀⟩
  exact this rfl

end TopologyByExample

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.RealEmbeddings
section _Consolidated_010

/-!
# Subspaces of the real line and a failure of first countability

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample

/-- A real embedding induces a compatible metric. -/
theorem embeddableInRealLine_metrizable {X : Type*} [TopologicalSpace X]
    [EmbeddableInRealLine X] : MetrizableSpace X := by
  obtain ⟨f, hf⟩ := EmbeddableInRealLine.out (X := X)
  exact hf.metrizableSpace

/-- The original fourteen-set example has the subspace topology. -/
theorem ClosureComplementSubsets.original_embeddable :
    EmbeddableInRealLine ClosureComplementSubsets.OriginalSpace :=
  ⟨Subtype.val, IsEmbedding.subtypeVal⟩

/-- Its complement also has the subspace topology. -/
theorem ClosureComplementSubsets.complement_embeddable :
    EmbeddableInRealLine ClosureComplementSubsets.ComplementSpace :=
  ⟨Subtype.val, IsEmbedding.subtypeVal⟩

/-- The direct sum fails first countability at zero. -/
theorem RealDirectSum.not_firstCountable : ¬ FirstCountableTopology RealDirectSum := by
  intro h
  exact OpenProblems.Solutions.TbeOp5708.not_isCountablyGenerated_nhds_zero inferInstance

end TopologyByExample

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.UniformConeTightnessReflection
section _Consolidated_011

/-!
# Countable tightness of cones over the cocountable reals

* Countable tightness passes from a space to any subspace.
* The uniform-height cone over a space is countably tight only if the base space is, since the
  base sits in the cone as a subspace.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.SatV3

/-- Countable tightness passes to any subspace (along an embedding). -/
theorem countablyTightSpace_of_isEmbedding {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    {f : A → B} (hf : IsEmbedding f) [hB : CountablyTightSpace B] : CountablyTightSpace A :=
  ⟨fun S a ha ↦ by
    have ha' : f a ∈ closure (f '' S) := by
      rw [hf.isInducing.closure_eq_preimage_closure_image] at ha
      exact ha
    obtain ⟨C, hCsub, hCc, haC⟩ := hB.out (f '' S) (f a) ha'
    refine ⟨f ⁻¹' C, fun x hx ↦ ?_, hCc.preimage hf.injective, ?_⟩
    · obtain ⟨y, hyS, hyx⟩ := hCsub hx
      exact hf.injective hyx ▸ hyS
    · rw [hf.isInducing.closure_eq_preimage_closure_image]
      have hEq : f '' (f ⁻¹' C) = C := by
        ext b
        constructor
        · rintro ⟨x, hx, rfl⟩; exact hx
        · intro hb
          obtain ⟨x, _, rfl⟩ := hCsub hb
          exact ⟨x, hb, rfl⟩
      change f a ∈ closure (f '' (f ⁻¹' C))
      rwa [hEq]⟩

/-- A uniform-height cone is countably tight only if its base is. -/
theorem countablyTightSpace_of_uniformCone {X : Type*} [TopologicalSpace X]
    [CountablyTightSpace (UniformCone X)] : CountablyTightSpace X :=
  countablyTightSpace_of_isEmbedding UniformCone.isEmbedding_base

end TopologyByExample.SatV3

end
end _Consolidated_011
