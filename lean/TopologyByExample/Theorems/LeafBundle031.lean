/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Inseparable
import Mathlib.Topology.MetricSpace.Contracting
public import Mathlib.Topology.Order.Compact
public import Mathlib.Topology.Separation.GDelta
public import TopologyByExample.Operators.PointwiseFunctionSpace
public import TopologyByExample.Operators.ProductTransfers
public import TopologyByExample.Spaces.DoubledBridgePoint
public import TopologyByExample.Spaces.HartModifiedProperties
public import TopologyByExample.Spaces.PuncturedFanUltrafilterAttachment
public import TopologyByExample.Spaces.SigmaProductCantorCube
public import TopologyByExample.Spaces.SolomonVariantDouble
public import TopologyByExample.Spaces.SparseTwin003
public import TopologyByExample.Spaces.UltrafilterRudinDowker
public import TopologyByExample.Theorems.BridgeClassical
import all TopologyByExample.Theorems.BridgeClassical
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.CountableClosedMetacompactCover
public import TopologyByExample.Theorems.CutPointExamples
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.DowkerCompactProduct
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.GDeltaProperties
public import TopologyByExample.Theorems.GenericPoints
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NormalCountablyMetacompact
public import TopologyByExample.Theorems.OrderExtra
import TopologyByExample.Theorems.PairVectors
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.SigmaLocallyFiniteBase
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.SparseTwin021
public import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Theorems.SparseTwin059

/-!
# `TopologyByExample.Theorems.LeafBundle031`

Sparse DAG bundle of 14 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.AttachedNormal
section _Consolidated_001

/-!
# Covering properties of spaces with attached lines

Choose disjoint neighbourhoods first on the base and then on each fibre,
prescribing membership of zero to agree with the base.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace Topology

namespace TopologyByExample.AttachedLines

variable {X : Type*} [TopologicalSpace X]

/-- The projection retracts the space with attached lines onto the zero section. -/
theorem metacompact [CountablyMetacompactSpace (AttachedLines X)] :
    CountablyMetacompactSpace X :=
  countablyMetacompactSpace_of_retract continuous_zeroSection continuous_base fun _ ↦ rfl

private theorem trace_open (U : X → Set ℝ) (ho : ∀ x, IsOpen (U x))
    {A : Set X} (ha : IsOpen A) (he : ∀ x, 0 ∈ U x ↔ x ∈ A) :
    IsOpen {p : AttachedLines X | p.height ∈ U p.base} := by
  refine (isOpen_sup (t₁ := coinduced zeroSection inferInstance)
    (t₂ := ⨆ x : X, coinduced (line x) inferInstance)).mpr ⟨isOpen_coinduced.mpr ?_,
      isOpen_iSup_iff.mpr fun x ↦ isOpen_coinduced.mpr (ho x)⟩
  change IsOpen {x : X | 0 ∈ U x}
  rwa [show {x : X | 0 ∈ U x} = A from Set.ext he]

private theorem adjust {a u : Set ℝ} (ha : a ⊆ u) (hu : IsOpen u) (P : Prop)
    (hp : 0 ∈ a ↔ P) : ∃ w ⊆ u, IsOpen w ∧ a ⊆ w ∧ (0 ∈ w ↔ P) := by
  by_cases h : P
  · exact ⟨u, Subset.rfl, hu, ha, iff_of_true (ha (hp.mpr h)) h⟩
  · exact ⟨u \ {0}, sdiff_subset, hu.sdiff isClosed_singleton,
      fun t ht ↦ ⟨ha ht, fun he ↦ h (hp.mp ((mem_singleton_iff.mp he) ▸ ht))⟩,
      iff_of_false (fun hh ↦ hh.2 rfl) h⟩

private theorem prescribed {a b : Set ℝ} (ha : IsClosed a) (hb : IsClosed b) (hd : Disjoint a b)
    {P Q : Prop} (hp : 0 ∈ a → P) (hq : 0 ∈ b → Q) (hpq : P → Q → False) :
    ∃ u v : Set ℝ, IsOpen u ∧ IsOpen v ∧ a ⊆ u ∧ b ⊆ v ∧ Disjoint u v ∧
      (0 ∈ u ↔ P) ∧ (0 ∈ v ↔ Q) := by
  let c (p : Prop) := {x : ℝ | x = 0 ∧ p}
  have hc (p) : IsClosed (c p) :=
    (Set.finite_singleton (0 : ℝ)).subset (show c p ⊆ {0} from fun _ h ↦ h.1) |>.isClosed
  have h : Disjoint (a ∪ c P) (b ∪ c Q) := by
    apply disjoint_left.mpr
    rintro t (hat | ⟨rfl, hpt⟩) (hbt | ⟨ht, hqt⟩)
    · exact disjoint_left.mp hd hat hbt
    · exact hpq (hp (ht ▸ hat)) hqt
    · exact hpq hpt (hq hbt)
    · exact hpq hpt hqt
  obtain ⟨u, v, hu, hv, au, bv, duv⟩ := normal_separation (ha.union (hc P)) (hb.union (hc Q)) h
  obtain ⟨s, hs, os, as', ps⟩ := adjust au hu P
    ⟨fun h ↦ h.elim hp And.right, fun h ↦ .inr ⟨rfl, h⟩⟩
  obtain ⟨t, ht, ot, bt, qt⟩ := adjust bv hv Q
    ⟨fun h ↦ h.elim hq And.right, fun h ↦ .inr ⟨rfl, h⟩⟩
  exact ⟨s, t, os, ot, subset_union_left.trans as', subset_union_left.trans bt,
    duv.mono hs ht, ps, qt⟩

/-- Attaching a line at every point of a normal space preserves normality. -/
theorem normal [NormalSpace X] : NormalSpace (AttachedLines X) := by
  constructor
  intro A B ha hb hd
  obtain ⟨s, t, hs, ht, has, hbt, dst⟩ := normal_separation
    (ha.preimage continuous_zeroSection) (hb.preimage continuous_zeroSection)
    (hd.preimage zeroSection)
  choose u v hu hv au bv duv pu qv using fun x ↦ prescribed (ha.preimage (continuous_line x))
    (hb.preimage (continuous_line x)) (hd.preimage (line x))
    (P := x ∈ s) (Q := x ∈ t) (fun h ↦ has (a := x) h) (fun h ↦ hbt (a := x) h)
    (fun h h' ↦ disjoint_left.mp dst h h')
  exact ⟨_, _, trace_open u hu hs pu, trace_open v hv ht qv, fun p h ↦ au p.base h,
    fun p h ↦ bv p.base h, disjoint_left.mpr fun {p} h h' ↦ disjoint_left.mp (duv p.base) h h'⟩

end TopologyByExample.AttachedLines

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.ChainFullNormality
section _Consolidated_002

/-!
# Point-star refinements when open sets form a chain

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

/-- In a chain of open sets covering a nonempty space, every point-star is the whole space. -/
theorem pointStar_eq_univ_of_hereditarilyConnectedSpace {X : Type*} [TopologicalSpace X]
    [HereditarilyConnectedSpace X] {V : Set (Set X)} (hVo : ∀ v ∈ V, IsOpen v)
    (hV : ⋃₀ V = univ) (x y : X) : ∃ v ∈ V, x ∈ v ∧ y ∈ v := by
  obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hV ▸ mem_univ x)
  obtain ⟨w, hw, hyw⟩ := mem_sUnion.mp (hV ▸ mem_univ y)
  rcases HereditarilyConnectedSpace.subset_or_subset (hVo v hv) (hVo w hw) with hvw | hwv
  · exact ⟨w, hw, hvw hxv, hyw⟩
  · exact ⟨v, hv, hxv, hwv hyw⟩

/-- A hereditarily connected fully T₄ space is compact. -/
theorem compactSpace_of_hereditarilyConnectedSpace_of_fullyT4Space
    {X : Type*} [TopologicalSpace X] [HereditarilyConnectedSpace X] [FullyT4Space X] :
    CompactSpace X := by
  classical
  rcases isEmpty_or_nonempty X with hX | hX
  · infer_instance
  let x : X := Classical.choice hX
  refine ⟨isCompact_of_finite_subcover fun U hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hstar⟩ := FullyT4Space.pointStar_refinement (range U)
    (forall_mem_range.mpr hUo) (by rw [sUnion_range]; exact univ_subset_iff.mp hU)
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hstar x
  refine ⟨{i}, fun y _ ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, ?_⟩⟩
  obtain ⟨v, hv, hxv, hyv⟩ := pointStar_eq_univ_of_hereditarilyConnectedSpace hVo hV x y
  exact hi v hv hxv hyv

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.KCSquareAttachments
section _Consolidated_003

/-!
# KC squares for attachments with only finitely many extra points per compact set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace KCSquareAttachments

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Closedness of the image of the diagonal detects the KC square. -/
theorem of_closed_diag (h : ∀ K : Set X, IsCompact K → IsClosed (Function.diag '' K)) :
    KCSquare X := by
  refine kcSquare_iff.mpr fun K hk ↦ ⟨?_,?_⟩
  · simpa only [preimage_image_eq _ Function.diag_injective] using
      (h K hk).preimage (show Continuous (Function.diag : X → X × X) from
        continuous_id.prodMk continuous_id)
  · rw [t2_iff_isClosed_diagonal]
    have he : diagonal K = (Prod.map Subtype.val Subtype.val) ⁻¹' (Function.diag '' K) := by
      ext ⟨x,y⟩
      constructor
      · rintro (rfl : x = y)
        exact ⟨_,x.property,rfl⟩
      · rintro ⟨z,_,he⟩
        exact Subtype.ext ((congrArg Prod.fst he).symm.trans (congrArg Prod.snd he))
    rw [he]
    exact (h K hk).preimage (continuous_subtypeVal.prodMap continuous_subtypeVal)

/-- A closed Hausdorff core and only finitely many extra points per compact set suffice. -/
theorem of_finite_outside [T1Space X] [T2Space Y] {f : Y → X}
    (hf : IsClosedEmbedding f) (h : ∀ K : Set X, IsCompact K → (K \ range f).Finite) :
    KCSquare X := by
  apply of_closed_diag
  intro K hk
  have hc : IsClosed (Function.diag '' (f ⁻¹' K)) :=
    ((hf.isCompact_preimage hk).image (continuous_id.prodMk continuous_id)).isClosed
  have he : Function.diag '' K =
      Prod.map f f '' (Function.diag '' (f ⁻¹' K)) ∪ Function.diag '' (K \ range f) := by
    ext p
    constructor
    · rintro ⟨x,hx,rfl⟩
      by_cases hr : x ∈ range f
      · obtain ⟨y,rfl⟩ := hr
        exact Or.inl ⟨_,⟨y,hx,rfl⟩,rfl⟩
      exact Or.inr ⟨x,⟨hx,hr⟩,rfl⟩
    · rintro (⟨_,⟨y,hy,rfl⟩,rfl⟩|⟨x,hx,rfl⟩)
      · exact ⟨f y,hy,rfl⟩
      · exact ⟨x,hx.1,rfl⟩
  rw [he]
  exact ((hf.prodMap hf).isClosedMap _ hc).union ((h K hk).image _).isClosed

private theorem ultrafilter [T1Space X] [T2Space Y] {f : Y → X}
    (hf : IsClosedEmbedding f) (g : ℕ → X) (hg : Function.Injective g)
    (hs : ∀ x, x ∈ range f ∨ x ∈ range g) (hd : ∀ y n, f y ≠ g n)
    (F : Ultrafilter ℕ)
    (ho : ∀ V, IsOpen (f ⁻¹' V) → g ⁻¹' V ∈ F → IsOpen V) : KCSquare X := by
  refine of_finite_outside hf fun K hk ↦ ?_
  suffices h : (g ⁻¹' K).Finite by
    refine (h.image g).subset fun x hx ↦ ?_
    obtain ⟨n,rfl⟩ := (hs x).resolve_left hx.2
    exact ⟨n,hx.1,rfl⟩
  by_contra h
  obtain ⟨B,hB,hbi,hbf⟩ := exists_infinite_subset_notMem h F
  let U (n : ℕ) := insert (g n) (g '' B)ᶜ
  have hopen (n) : IsOpen (U n) := by
    apply ho
    · have he : f ⁻¹' U n = univ := by
        refine eq_univ_of_forall fun y ↦ Or.inr ?_
        rintro ⟨m,_,he⟩
        exact hd y m he.symm
      rw [he]
      exact isOpen_univ
    · refine mem_of_superset (Ultrafilter.compl_mem_iff_notMem.mpr hbf) fun i hi ↦ Or.inr ?_
      rintro ⟨j,hj,he⟩
      exact hi (hg he ▸ hj)
  obtain ⟨s,hs⟩ := hk.elim_finite_subcover U hopen (by
    intro x _
    by_cases hx : x ∈ g '' B
    · obtain ⟨n,_,rfl⟩ := hx
      exact mem_iUnion.mpr ⟨n,Or.inl rfl⟩
    exact mem_iUnion.mpr ⟨0,Or.inr hx⟩)
  refine hbi (s.finite_toSet.subset fun i hi ↦ ?_)
  obtain ⟨n,hn,he⟩ := mem_iUnion₂.mp (hs (hB hi))
  exact hg (he.resolve_right (fun h ↦ h ⟨i,hi,rfl⟩)) ▸ hn

open UltrafilterCap in
/-- An ultrafilter attachment along any subset of a Hausdorff space has KC square. -/
theorem cap [T2Space Y] (K : Set Y) : KCSquare (UltrafilterCap K) := by
  refine ultrafilter isClosedEmbedding_basePt natPt Sum.inl_injective ?_
    (fun y n h ↦ by cases h) (hyperfilter ℕ) fun _ ↦ isOpen_of_large
  rintro (n|y)
  · exact Or.inr ⟨n,rfl⟩
  · exact Or.inl ⟨y,rfl⟩

open UltrafilterCap

/-- The fan with one point as the second summand has KC square. -/
theorem fan_point : KCSquare fanPoint := cap _

/-- The fan with a power of the discrete naturals as second summand has KC square. -/
theorem fan_power : KCSquare fanPower := cap _

open UltrafilterClosedExtension in
/-- The ultrafilter extension of Rudin's Dowker space has KC square. -/
theorem rudin : KCSquare UltrafilterRudinDowker := by
  have := UltrafilterRudinDowker.t1Space
  refine ultrafilter isClosedEmbedding_inl inr inr_injective ?_ (fun y n h ↦ by cases h)
    (hyperfilter ℕ) (fun _ h₁ h₂ ↦ UltrafilterClosedExtension.isOpen_iff.mpr (Or.inr ⟨h₁,h₂⟩))
  rintro (y|n)
  · exact Or.inl ⟨y,rfl⟩
  · exact Or.inr ⟨n,rfl⟩

open HartModifiedCocountable in
/-- Only finitely many points of a compact set lie outside the closed sequence. -/
theorem hart : KCSquare HartModifiedCocountable := by
  let : Countable (OnePoint ℕ) := inferInstanceAs (Countable (Option ℕ))
  have hi : Function.Injective right := Sum.inr_injective
  have hr : IsClosedEmbedding right := by
    apply IsClosedEmbedding.isClosedEmbedding_iff_continuous_injective_isClosedMap.mpr
    refine ⟨continuous_right,hi,fun S hs ↦ isOpen_compl_iff.mp fun _ ↦ ?_⟩
    rw [compl_compl,preimage_compl,preimage_image_eq _ hi]
    exact ⟨(countable_range right).mono (image_subset_range _ _),hs.isOpen_compl⟩
  apply of_finite_outside hr
  intro K hk
  have hc := AnticompactSpace.finite_of_isCompact _ (hk.image continuous_collapse)
  refine (hc.subset (Set.image_mono (sdiff_subset (s := K) (t := range right)))).of_finite_image ?_
  · rintro (x|x) hx (y|y) hy he
    · exact congrArg left (Option.some.inj (CocountableTopology.of.injective he))
    · exact (hy.2 ⟨y,rfl⟩).elim
    · exact (hx.2 ⟨x,rfl⟩).elim
    · exact (hx.2 ⟨x,rfl⟩).elim

end KCSquareAttachments

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.KCSquareBridge
section _Consolidated_004

/-!
# The doubled root of the bridge tree has KC square

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

namespace DoubledBridgePoint

open BiconnectedBridge BiconnectedBridgeTree UltrafilterCorkscrew

attribute [local instance] BridgeProfiles.Point.t2Space

private abbrev r : BridgeProfiles.Point := .base ()

private theorem cut_bridge {K : Set Space} (hk : IsCompact K) : IsClosed (K \ {neg}) := by
  have : AnticompactSpace UltrafilterNat :=
    (Homeomorph.anticompactSpace_iff spMap).mp SingleUltrafilter.anticompactSpace
  let g : Space → UltrafilterNat := fun x ↦ x.val.2
  have hg : Continuous g := continuous_snd.comp continuous_subtypeVal
  have hf := AnticompactSpace.finite_of_isCompact _ (hk.image hg)
  have he : K \ {neg} = K ∩ g ⁻¹' ((g '' K) \ {.infty}) := by
    ext x
    constructor
    · rintro ⟨hx,hn⟩
      exact ⟨hx,⟨x,hx,rfl⟩,fun h ↦ hn (Subtype.ext (Prod.ext (x.property h) h))⟩
    · rintro ⟨hx,_,hn⟩
      exact ⟨hx,fun h ↦ hn (congrArg g (show x = neg from h))⟩
  rw [he]
  exact hk.isClosed.inter ((hf.sdiff (t := {UltrafilterNat.infty})).isClosed.preimage hg)

private theorem cut_root {K : Set BridgeProfiles.Point} (hk : IsCompact K) :
    IsClosed (K \ {r}) := by
  refine BiconnectedBridgeTree.isClosed_iff.mpr ⟨(Set.toFinite _).isClosed, fun w ↦ ?_⟩
  rw [preimage_sdiff]
  by_cases hw : w = r
  · subst w
    have he : copy r ⁻¹' {r} = {neg} := by
      ext x
      change copy r x = r ↔ x = neg
      exact ⟨fun h ↦ injective_copy_base () (h.trans (copy_neg r).symm),
        fun h ↦ h.symm ▸ copy_neg r⟩
    rw [he]
    exact cut_bridge ((isClosedEmbedding_copy_base ()).isCompact_preimage hk)
  · have he : copy w ⁻¹' {r} = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro x
      change copy w x ≠ r
      rcases bridge_cases x with rfl|⟨n,rfl⟩|⟨u,rfl⟩
      · rwa [copy_neg]
      · rw [copy_topPt]; nofun
      · rw [copy_ord]; nofun
    rw [he,sdiff_empty]
    exact hk.isClosed.preimage (continuous_copy w)

/-- The root is isolated in each compact subspace containing it, so its two copies
do not obstruct closedness of compact diagonals. -/
theorem kcSquare : KCSquare DoubledBridgePoint := by
  apply KCSquareAttachments.of_closed_diag
  intro K hk
  let R : Set DoubledBridgePoint := {extra,original r}
  let C := (fold '' K) \ {r}
  have hc : IsClosed C := cut_root (hk.image continuous_fold)
  have hdiag : IsClosed (Function.diag '' C) := by
    have he : Function.diag '' C = (Prod.fst ⁻¹' C) ∩ diagonal _ := by
      ext ⟨x,y⟩
      constructor
      · rintro ⟨z,hz,he⟩
        cases he
        exact ⟨hz,rfl⟩
      · rintro ⟨hx,hxy⟩
        exact ⟨x,hx,Prod.ext rfl hxy⟩
    rw [he]
    exact (hc.preimage continuous_fst).inter isClosed_diagonal
  have hf {x y : DoubledBridgePoint} (h : fold x = fold y) (hn : fold x ≠ r) : x = y := by
    cases x with
    | extra => exact (hn rfl).elim
    | original a =>
      cases y with
      | extra => exact (hn h).elim
      | original b => exact congrArg original h
  have he : Function.diag '' K =
      (Prod.map fold fold ⁻¹' (Function.diag '' C)) ∪ Function.diag '' (K ∩ R) := by
    ext ⟨x,y⟩
    constructor
    · rintro ⟨z,hz,h⟩
      have hx : z = x := congrArg Prod.fst h
      have hy : z = y := congrArg Prod.snd h
      subst x y
      by_cases hr : fold z = r
      · refine Or.inr ⟨z,⟨hz,?_⟩,rfl⟩
        cases z with
        | extra => exact Or.inl rfl
        | original a => exact Or.inr (congrArg original hr)
      exact Or.inl ⟨_,⟨⟨z,hz,rfl⟩,hr⟩,rfl⟩
    · rintro (⟨_,⟨⟨z,hz,rfl⟩,hn⟩,h⟩|⟨z,hz,h⟩)
      · exact ⟨z,hz,Prod.ext (hf (congrArg Prod.fst h) hn) (hf (congrArg Prod.snd h) hn)⟩
      · exact ⟨z,hz.1,h⟩
  rw [he]
  have hfin : R.Finite := (finite_singleton _).insert _
  exact (hdiag.preimage (continuous_fold.prodMap continuous_fold)).union
    (((hfin.subset inter_subset_right).image _).isClosed)

end DoubledBridgePoint

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.NormalityObstructions
section _Consolidated_005

/-!
# Failures of normality for the repeated levels

The ultrafilter trace reflects normality back to the original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Replacing isolated points by countably many copies reflects normality. -/
theorem IsolatedLevels.normalSpace_of_repeated {X : Type*} [TopologicalSpace X]
    (D : Set X) (hd : ∀ x ∈ D, IsOpen ({x} : Set X)) [NormalSpace (Space D)] :
    NormalSpace X := by
  constructor
  intro A B ha hb h
  obtain ⟨U,V,hu,hv,hau,hbv,huv⟩ := normal_separation (ha.preimage (continuous_proj D))
    (hb.preimage (continuous_proj D)) (h.preimage _)
  refine ⟨trace D U,trace D V,isOpen_trace D hd hu,isOpen_trace D hd hv,?_,?_,?_⟩
  · rw [← trace_preimage D A]
    exact trace_mono D hau
  · rw [← trace_preimage D B]
    exact trace_mono D hbv
  have hm : trace D U ⊆ trace D Vᶜ := trace_mono D fun _ hz ↦ disjoint_left.mp huv hz
  rw [trace_compl] at hm
  exact disjoint_left.mpr fun _ hx ↦ hm hx

/-- The repeated Solomon levels are not normal. -/
theorem SolomonVariant.not_normalSpace : ¬NormalSpace SolomonVariant.Space := by
  intro h
  exact SolomonScattered.not_normalSpace
    (IsolatedLevels.normalSpace_of_repeated SolomonVariant.reservoir
      fun _ hx ↦ SolomonVariant.isOpen_singleton_of_mem hx)

/-- The double contains the repeated levels as a closed subspace. -/
theorem SolomonVariantDouble.not_normalSpace : ¬NormalSpace SolomonVariantDouble.Space := by
  intro h
  exact SolomonVariant.not_normalSpace
    (DoubleGraph.isClosedEmbedding_lower SolomonVariantDouble.displacement).normalSpace

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.PerfectlyNormalSigmaBasis
section _Consolidated_006

/-!
# Closed sets in regular spaces with sigma-locally finite bases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- Closed sets are Gδ in a regular space with a sigma-locally finite base. -/
theorem isGδ_of_regularSpace_of_sigmaLocallyFiniteBase {X : Type*} [TopologicalSpace X]
    [RegularSpace X] [SigmaLocallyFiniteBase X] {F : Set X} (hF : IsClosed F) : IsGδ F := by
  obtain ⟨B, hB, hlf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  let K (n : ℕ) : Set X := ⋃ b : {b : B n // closure (b : Set X) ⊆ Fᶜ}, closure (b.val : Set X)
  have hK (n : ℕ) : IsClosed (K n) :=
    ((hlf n).closure.comp_injective Subtype.val_injective).isClosed_iUnion fun _ ↦ isClosed_closure
  have heq : F = ⋂ n, (K n)ᶜ := by
    ext x
    constructor
    · intro hx
      refine mem_iInter.2 fun n hy ↦ ?_
      obtain ⟨b, hb⟩ := mem_iUnion.1 hy
      exact b.property hb hx
    · intro hx
      by_contra hxf
      obtain ⟨b, hb, hxb, hsub⟩ := hB.exists_closure_subset (hF.isOpen_compl.mem_nhds hxf)
      obtain ⟨n, hn⟩ := mem_iUnion.1 hb
      exact (mem_iInter.1 hx n) (mem_iUnion.2 ⟨⟨⟨b, hn⟩, hsub⟩, subset_closure hxb⟩)
  rw [heq]
  exact .iInter fun n ↦ (hK n).isOpen_compl.isGδ

/-- A regular normal space with a sigma-locally finite base is perfectly normal. -/
theorem perfectlyNormalSpace_of_regularSpace_of_normalSpace_of_sigmaLocallyFiniteBase
    {X : Type*} [TopologicalSpace X] [RegularSpace X] [NormalSpace X] [SigmaLocallyFiniteBase X] :
    PerfectlyNormalSpace X where
  closed_gdelta := fun {_} h ↦ isGδ_of_regularSpace_of_sigmaLocallyFiniteBase h

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.PointwiseSeparation
section _Consolidated_007

/-!
# Separation by evaluation and constant functions

Evaluation separates distinct maps at a coordinate where they differ. Conversely, constant
maps embed the codomain whenever the domain is nonempty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem eval_continuous (x : X) :
    Continuous (fun f : PointwiseFunctionSpace X Y ↦ f.toFun x) :=
  (continuous_apply x).comp isEmbedding_toFun.continuous

private theorem differ {f g : PointwiseFunctionSpace X Y} (h : f ≠ g) :
    ∃ x, f.toFun x ≠ g.toFun x :=
  not_forall.mp fun he ↦ h (isEmbedding_toFun.injective (funext he))

/-- Closed neighbourhoods separating two values pull back along evaluation. -/
theorem t25Space (_ : T25Space Y) : T25Space (PointwiseFunctionSpace X Y) where
  t2_5 f g h := by
    obtain ⟨x, hx⟩ := differ h
    exact (tendsto_lift'_closure_nhds (eval_continuous x) f).disjoint (T25Space.t2_5 hx)
      (tendsto_lift'_closure_nhds (eval_continuous x) g)

/-- Real-valued separators pull back along evaluation. -/
theorem functionallyHausdorffSpace (_ : FunctionallyHausdorffSpace Y) :
    FunctionallyHausdorffSpace (PointwiseFunctionSpace X Y) := by
  refine ⟨fun f g h ↦ ?_⟩
  obtain ⟨x, hx⟩ := differ h
  obtain ⟨u, hf, hg⟩ := FunctionallyHausdorffSpace.exists_continuousMap _ _ hx
  exact ⟨u.comp ⟨_, eval_continuous x⟩, hf, hg⟩

/-- The copy of the target consisting of all constant maps. -/
def constants (X : Type*) [TopologicalSpace X] (y : Y) : PointwiseFunctionSpace X Y :=
  ⟨ContinuousMap.const X y⟩

variable [Nonempty X]

/-- Evaluation at a fixed point gives a continuous left inverse to the constant map inclusion. -/
theorem isEmbedding_constants : IsEmbedding (constants X (Y := Y)) := by
  let x := Classical.arbitrary X
  have hc : Continuous (constants X (Y := Y)) :=
    continuous_induced_rng.mpr (continuous_pi fun _ ↦ continuous_id)
  exact IsEmbedding.of_leftInverse (fun _ ↦ rfl) (eval_continuous x) hc

/-- Constant functions reflect T₀ to the codomain. -/
theorem reflectT0Space (_ : T0Space (PointwiseFunctionSpace X Y)) :
    T0Space Y :=
  (isEmbedding_constants (X := X)).t0Space

/-- Constant functions reflect T₁ to the codomain. -/
theorem reflectT1Space (_ : T1Space (PointwiseFunctionSpace X Y)) :
    T1Space Y :=
  (isEmbedding_constants (X := X)).t1Space

/-- Constant functions reflect Hausdorffness to the codomain. -/
theorem reflectT2Space (_ : T2Space (PointwiseFunctionSpace X Y)) :
    T2Space Y :=
  (isEmbedding_constants (X := X)).t2Space

/-- Constant functions reflect the Urysohn property to the codomain. -/
theorem reflectT25Space (_ : T25Space (PointwiseFunctionSpace X Y)) :
    T25Space Y :=
  (isEmbedding_constants (X := X)).t25Space

/-- Constant functions reflect regularity to the codomain. -/
theorem reflectRegularSpace (_ : RegularSpace (PointwiseFunctionSpace X Y)) :
    RegularSpace Y :=
  (isEmbedding_constants (X := X)).isInducing.regularSpace

/-- Constant functions reflect complete regularity to the codomain. -/
theorem reflectCompletelyRegularSpace (_ : CompletelyRegularSpace (PointwiseFunctionSpace X Y)) :
    CompletelyRegularSpace Y :=
  (isEmbedding_constants (X := X)).isInducing.completelyRegularSpace

/-- Constant functions reflect functional Hausdorffness to the codomain. -/
theorem reflectFunctionallyHausdorffSpace
    (_ : FunctionallyHausdorffSpace (PointwiseFunctionSpace X Y)) :
    FunctionallyHausdorffSpace Y :=
  FunctionallyHausdorffSpace.of_injective_continuous
    (isEmbedding_constants (X := X)).injective
    (isEmbedding_constants (X := X)).continuous

end TopologyByExample.PointwiseFunctionSpace

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.ProductIndiscreteCollectionwise
section _Consolidated_008

/-!
# Products with an indiscrete factor are collectionwise Hausdorff

If `Y` is indiscrete with at least two points, then `X × Y` has no nonempty closed discrete set:
a point `(x, y)` is inseparable from `(x, y')` for `y' ≠ y`, so every closed set containing one
contains the other, and an open set about one contains the other. Collectionwise Hausdorffness
therefore holds vacuously.

## Main statements

* `TopologyByExample.eq_empty_of_isClosed_of_isDiscrete_prod_indiscrete`: a closed discrete subset
  of `X × Y` is empty when `Y` is indiscrete with two distinct points.
* `TopologyByExample.collectionwiseHausdorffSpace_prod_of_indiscreteTopology`: such a product is
  collectionwise Hausdorff.

## Tags

collectionwise Hausdorff, product, indiscrete

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `Y` is indiscrete and not a subsingleton, a closed discrete subset of `X × Y` is empty. -/
theorem eq_empty_of_isClosed_of_isDiscrete_prod_indiscrete [IndiscreteTopology Y]
    (hY : ¬Subsingleton Y) {D : Set (X × Y)} (hc : IsClosed D) (hd : IsDiscrete D) : D = ∅ := by
  refine eq_empty_iff_forall_notMem.2 fun p hp ↦ ?_
  obtain ⟨y', hy'⟩ : ∃ y', y' ≠ p.2 := by
    by_contra h
    push Not at h
    exact hY ⟨fun a b ↦ (h a).trans (h b).symm⟩
  have hin : Inseparable p (p.1, y') :=
    Inseparable.prod (Inseparable.refl _) (indiscrete_iff_forall_inseparable.1 ‹_› _ _)
  obtain ⟨u, hu, hus⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hd p hp
  have h1 : (p.1, y') ∈ D := (hin.mem_closed_iff hc).1 hp
  have hpu : p ∈ u := ((Set.ext_iff.1 hus p).2 rfl).1
  have h2 : (p.1, y') ∈ u := (hin.mem_open_iff hu).1 hpu
  have : (p.1, y') ∈ ({p} : Set (X × Y)) := hus ▸ ⟨h2, h1⟩
  exact hy' (congrArg Prod.snd this)

/-- A product with an indiscrete factor that has at least two points is collectionwise
Hausdorff. -/
theorem collectionwiseHausdorffSpace_prod_of_indiscreteTopology [IndiscreteTopology Y]
    (hY : ¬Subsingleton Y) : CollectionwiseHausdorffSpace (X × Y) :=
  ⟨fun D hc hd ↦ by
    have hD := eq_empty_of_isClosed_of_isDiscrete_prod_indiscrete hY hc hd
    have : IsEmpty D := ⟨fun i ↦ by simpa [hD] using i.property⟩
    exact ⟨fun i ↦ isEmptyElim i, fun i ↦ isEmptyElim i, fun i ↦ isEmptyElim i,
      fun i ↦ isEmptyElim i⟩⟩

end TopologyByExample

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.ProductWeakSeparationTransfers
section _Consolidated_009

/-!
# Transfer theorems for binary products

Products of `k₂`-Hausdorff, weak Hausdorff and semimetrizable spaces, reflection of properties
to a factor along the embedding `x ↦ (x, y)` (`k₂`-Hausdorff, weak Hausdorff, semimetrizable,
σ-locally finite `k`-network, Gδ-diagonal), and the behaviour of pseudonormality, limit point
compactness and quasi-sobriety for products with a countable, closed-point or indiscrete factor.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SatX1

universe u

/-! ### `k₂`-Hausdorff and weak Hausdorff -/

section Compact

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-- A product of `k₂`-Hausdorff spaces is `k₂`-Hausdorff: the coincidence set of two maps into a
product is the intersection of the coincidence sets of the coordinates. -/
theorem kTwoHausdorff_prod [CompactTests.KTwoHausdorff X] [CompactTests.KTwoHausdorff Y] :
    CompactTests.KTwoHausdorff (X × Y) where
  out K _ _ _ f g hf hg := by
    have h₁ := CompactTests.KTwoHausdorff.out K (fun z ↦ (f z).1) (fun z ↦ (g z).1)
      (continuous_fst.comp hf) (continuous_fst.comp hg)
    have h₂ := CompactTests.KTwoHausdorff.out K (fun z ↦ (f z).2) (fun z ↦ (g z).2)
      (continuous_snd.comp hf) (continuous_snd.comp hg)
    convert h₁.inter h₂ using 1
    ext z
    simp [Prod.ext_iff]

/-- If `X × Y` is `k₂`-Hausdorff and `Y` is nonempty, then `X` is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_of_prod_left [Nonempty Y] [CompactTests.KTwoHausdorff (X × Y)] :
    CompactTests.KTwoHausdorff X where
  out K _ _ _ f g hf hg := by
    obtain ⟨y⟩ := ‹Nonempty Y›
    simpa using CompactTests.KTwoHausdorff.out (X := X × Y) K (fun z ↦ (f z, y))
      (fun z ↦ (g z, y)) (hf.prodMk continuous_const) (hg.prodMk continuous_const)

/-- If `X × Y` is `k₂`-Hausdorff and `X` is nonempty, then `Y` is `k₂`-Hausdorff. -/
theorem kTwoHausdorff_of_prod_right [Nonempty X] [CompactTests.KTwoHausdorff (X × Y)] :
    CompactTests.KTwoHausdorff Y where
  out K _ _ _ f g hf hg := by
    obtain ⟨x⟩ := ‹Nonempty X›
    simpa using CompactTests.KTwoHausdorff.out (X := X × Y) K (fun z ↦ (x, f z))
      (fun z ↦ (x, g z)) (continuous_const.prodMk hf) (continuous_const.prodMk hg)

/-- If `X × Y` is weak Hausdorff and `Y` is nonempty, then `X` is weak Hausdorff. -/
theorem weakHausdorff_of_prod_left [Nonempty Y] [WeakHausdorffSpace (X × Y)] :
    WeakHausdorffSpace X where
  out K _ _ _ g hg := by
    obtain ⟨y⟩ := ‹Nonempty Y›
    have h := WeakHausdorffSpace.out (Z := X × Y) K (fun z ↦ (g z, y))
      (hg.prodMk continuous_const)
    have he : range g = (fun x : X ↦ (x, y)) ⁻¹' range fun z ↦ (g z, y) := by
      ext x
      simp
    rw [he]
    exact h.preimage (continuous_id.prodMk continuous_const)

/-- If `X × Y` is weak Hausdorff and `X` is nonempty, then `Y` is weak Hausdorff. -/
theorem weakHausdorff_of_prod_right [Nonempty X] [WeakHausdorffSpace (X × Y)] :
    WeakHausdorffSpace Y where
  out K _ _ _ g hg := by
    obtain ⟨x⟩ := ‹Nonempty X›
    have h := WeakHausdorffSpace.out (Z := X × Y) K (fun z ↦ (x, g z))
      (continuous_const.prodMk hg)
    have he : range g = (fun y : Y ↦ (x, y)) ⁻¹' range fun z ↦ (x, g z) := by
      ext y
      simp
    rw [he]
    exact h.preimage (continuous_const.prodMk continuous_id)

end Compact

/-! ### Semimetrizability -/

section Semi

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A product of two semimetrizable spaces is semimetrizable: the maximum of the two symmetric
distances is a symmetric distance whose balls are the products of balls. -/
theorem semi_prod [Develop.Semi X] [Develop.Semi Y] : Develop.Semi (X × Y) := by
  obtain ⟨d₁, h₁, hb₁⟩ := Develop.semi_distance.mp (inferInstance : Develop.Semi X)
  obtain ⟨d₂, h₂, hb₂⟩ := Develop.semi_distance.mp (inferInstance : Develop.Semi Y)
  refine Develop.semi_distance.mpr ⟨fun p q ↦ max (d₁ p.1 q.1) (d₂ p.2 q.2), ⟨?_, ?_, ?_⟩, ?_⟩
  · exact fun p q ↦ le_max_of_le_left (h₁.1 _ _)
  · intro p q
    simp only [h₁.2.1 p.1 q.1, h₂.2.1 p.2 q.2]
  · intro p q
    constructor
    · intro h
      have a : d₁ p.1 q.1 = 0 := le_antisymm (h ▸ le_max_left _ _) (h₁.1 _ _)
      have b : d₂ p.2 q.2 = 0 := le_antisymm (h ▸ le_max_right _ _) (h₂.1 _ _)
      exact Prod.ext ((h₁.2.2 _ _).mp a) ((h₂.2.2 _ _).mp b)
    · rintro rfl
      simp [(h₁.2.2 _ _).mpr rfl, (h₂.2.2 _ _).mpr rfl]
  · rintro ⟨x, y⟩
    rw [nhds_prod_eq]
    refine ((hb₁ x).prod_same_index (hb₂ y) fun {i j} hi hj ↦
      ⟨min i j, lt_min hi hj,
        fun a (ha : d₁ x a < min i j) ↦ ha.trans_le (min_le_left i j),
        fun a (ha : d₂ y a < min i j) ↦ ha.trans_le (min_le_right i j)⟩).congr
      (fun _ ↦ Iff.rfl) fun r _ ↦ ?_
    ext ⟨a, b⟩
    simp [max_lt_iff]

/-- If `X × Y` is semimetrizable and `Y` is nonempty, then `X` is semimetrizable. -/
theorem semi_of_prod_left [Nonempty Y] [Develop.Semi (X × Y)] : Develop.Semi X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact Develop.semi_embedding (Y := X × Y) (isEmbedding_prodMkLeft y)

/-- If `X × Y` is semimetrizable and `X` is nonempty, then `Y` is semimetrizable. -/
theorem semi_of_prod_right [Nonempty X] [Develop.Semi (X × Y)] : Develop.Semi Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact Develop.semi_embedding (Y := X × Y) (isEmbedding_prodMkRight x)

end Semi

/-! ### Reflection to a factor -/

section Reflect

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `X × Y` has a σ-locally finite `k`-network and `Y` is nonempty, so does `X`. -/
theorem sigmaLocallyFiniteKNetwork_of_prod_left [Nonempty Y]
    [SigmaLocallyFiniteKNetwork (X × Y)] : SigmaLocallyFiniteKNetwork X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact SigmaLocallyFiniteKNetwork.of_isInducing (isEmbedding_prodMkLeft (X := X) y).isInducing

/-- If `X × Y` has a σ-locally finite `k`-network and `X` is nonempty, so does `Y`. -/
theorem sigmaLocallyFiniteKNetwork_of_prod_right [Nonempty X]
    [SigmaLocallyFiniteKNetwork (X × Y)] : SigmaLocallyFiniteKNetwork Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact SigmaLocallyFiniteKNetwork.of_isInducing (isEmbedding_prodMkRight (Y := Y) x).isInducing

/-- If `X × Y` has a Gδ-diagonal and `Y` is nonempty, so does `X`. -/
theorem gdeltaDiagonal_of_prod_left [Nonempty Y] (h : IsGδ (diagonal (X × Y))) :
    IsGδ (diagonal X) := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  exact gdeltaDiagonal_of_injective (isEmbedding_prodMkLeft (X := X) y).continuous
    (isEmbedding_prodMkLeft (X := X) y).injective h

/-- If `X × Y` has a Gδ-diagonal and `X` is nonempty, so does `Y`. -/
theorem gdeltaDiagonal_of_prod_right [Nonempty X] (h : IsGδ (diagonal (X × Y))) :
    IsGδ (diagonal Y) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact gdeltaDiagonal_of_injective (isEmbedding_prodMkRight (Y := Y) x).continuous
    (isEmbedding_prodMkRight (Y := Y) x).injective h

end Reflect

/-! ### Pseudonormality -/

section Pseudonormal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `Y` has a closed point and `X × Y` is pseudonormal, then `X` is pseudonormal: `X` is
homeomorphic to the closed subspace `X × {y}`. -/
theorem pseudonormal_of_prod_left [HasClosedPoint Y] [PseudonormalSpace (X × Y)] :
    PseudonormalSpace X := by
  obtain ⟨y, hy⟩ := HasClosedPoint.exists_isClosed (X := Y)
  refine PseudonormalSpace.of_isClosedEmbedding (f := fun x : X ↦ (x, y))
    ⟨isEmbedding_prodMkLeft y, ?_⟩
  have : range (fun x : X ↦ (x, y)) = univ ×ˢ {y} := by
    ext ⟨a, b⟩
    simp [eq_comm]
  rw [this]
  exact isClosed_univ.prod hy

/-- If `X` has a closed point and `X × Y` is pseudonormal, then `Y` is pseudonormal. -/
theorem pseudonormal_of_prod_right [HasClosedPoint X] [PseudonormalSpace (X × Y)] :
    PseudonormalSpace Y := by
  have : PseudonormalSpace (Y × X) :=
    (PseudonormalSpace.invariant (Homeomorph.prodComm X Y)).mp inferInstance
  exact pseudonormal_of_prod_left (X := Y) (Y := X)

/-- If `Y` is countable and nonempty and `X × Y` is pseudonormal, then `X` is pseudonormal:
a countable closed `s` and a closed `t` give the countable closed `s × Y` and the closed `t × Y`. -/
theorem pseudonormal_of_prod_left_of_countable [Nonempty Y] [Countable Y]
    [PseudonormalSpace (X × Y)] : PseudonormalSpace X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  constructor
  intro s t hc hs ht hd
  have h := PseudonormalSpace.out (X := X × Y) (s := s ×ˢ univ) (t := t ×ˢ univ)
    (hc.prod countable_univ) (hs.prod isClosed_univ) (ht.prod isClosed_univ)
    (disjoint_prod.mpr (Or.inl hd))
  simpa [mk_preimage_prod_left (mem_univ y)] using
    h.preimage (continuous_id.prodMk (continuous_const (y := y)))

/-- If `X` is countable and nonempty and `X × Y` is pseudonormal, then `Y` is pseudonormal. -/
theorem pseudonormal_of_prod_right_of_countable [Nonempty X] [Countable X]
    [PseudonormalSpace (X × Y)] : PseudonormalSpace Y := by
  have : PseudonormalSpace (Y × X) :=
    (PseudonormalSpace.invariant (Homeomorph.prodComm X Y)).mp inferInstance
  exact pseudonormal_of_prod_left_of_countable (X := Y) (Y := X)

/-- A closed subset of a product with an indiscrete factor is a union of fibres. -/
theorem fst_preimage_of_isClosed_indiscrete [IndiscreteTopology Y] {s : Set (X × Y)}
    (hs : IsClosed s) {x : X} {y y' : Y} (h : (x, y) ∈ s) : (x, y') ∈ s := by
  obtain ⟨F, -, rfl⟩ := isInducing_fst_of_indiscreteTopology.isClosed_iff.mp hs
  exact h

/-- If `Y` is indiscrete and uncountable, then `X × Y` is pseudonormal, whatever `X` is: a
nonempty closed set is a union of fibres `{x} × Y`, hence uncountable. -/
theorem pseudonormal_prod_of_indiscrete [IndiscreteTopology Y]
    (hY : ¬ Countable Y) : PseudonormalSpace (X × Y) := by
  constructor
  intro s t hc hs ht hd
  rcases s.eq_empty_or_nonempty with rfl | ⟨⟨x, y⟩, hp⟩
  · exact SeparatedNhds.empty_left t
  · exfalso
    apply hY
    have hsub : (Prod.mk x '' univ : Set (X × Y)) ⊆ s := by
      rintro _ ⟨y', -, rfl⟩
      exact fst_preimage_of_isClosed_indiscrete hs hp
    exact countable_univ_iff.mp ((mapsTo_image _ _).countable_of_injOn
      (isEmbedding_prodMkRight (Y := Y) x).injective.injOn (hc.mono hsub))

/-- The form of `pseudonormal_prod_of_indiscrete` with the case split made explicit. -/
theorem countable_or_pseudonormal_prod_of_indiscrete [IndiscreteTopology Y] :
    Countable Y ∨ PseudonormalSpace (X × Y) := by
  by_cases h : Countable Y
  exacts [Or.inl h, Or.inr (pseudonormal_prod_of_indiscrete h)]

/-- The form for an indiscrete first factor. -/
theorem countable_or_pseudonormal_prod_of_indiscrete_left [IndiscreteTopology X] :
    Countable X ∨ PseudonormalSpace (X × Y) := by
  rcases countable_or_pseudonormal_prod_of_indiscrete (X := Y) (Y := X) with h | h
  · exact Or.inl h
  · exact Or.inr ((PseudonormalSpace.invariant (Homeomorph.prodComm Y X)).mp h)

end Pseudonormal

/-! ### Limit point compactness and quasi-sobriety with an indiscrete factor -/

section Indiscrete

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- If `X` is indiscrete, the topology of `X × Y` is induced by the second projection. -/
theorem isInducing_snd_of_indiscreteTopology [IndiscreteTopology X] :
    IsInducing (Prod.snd : X × Y → Y) :=
  ⟨by rw [instTopologicalSpaceProd, IndiscreteTopology.eq_top X, induced_top, top_inf_eq]⟩

/-- If `X` is indiscrete and has two points, every nonempty subset of `X × Y` has an accumulation
point. -/
theorem exists_accPt_prod_of_indiscreteTopology_left [IndiscreteTopology X] [Nontrivial X]
    {s : Set (X × Y)} (hs : s.Nonempty) : ∃ p, AccPt p (𝓟 s) := by
  obtain ⟨⟨x, y⟩, hxy⟩ := hs
  obtain ⟨x', hx'⟩ := exists_ne x
  refine ⟨(x', y), accPt_iff_nhds.2 fun U hU ↦
    ⟨(x, y), ⟨?_, hxy⟩, fun h ↦ hx' (congrArg Prod.fst h).symm⟩⟩
  obtain ⟨W, hWU, hWo, hW⟩ := mem_nhds_iff.1 hU
  exact hWU (isInducing_snd_of_indiscreteTopology.mem_of_isOpen_of_eq (a := (x', y))
    (b := (x, y)) hWo rfl hW)

/-- If `X` is indiscrete, then `X × Y` is limit point compact unless `X` has at most one point. -/
theorem subsingleton_or_limitPointCompact_prod_of_indiscreteTopology_left [IndiscreteTopology X] :
    Subsingleton X ∨ ∀ s : Set (X × Y), s.Infinite → ∃ p, AccPt p (𝓟 s) := by
  rcases subsingleton_or_nontrivial X with h | h
  exacts [Or.inl h, Or.inr fun _ hs ↦ exists_accPt_prod_of_indiscreteTopology_left hs.nonempty]

/-- A product with an indiscrete factor is quasi-sober if the other factor is: an irreducible
closed set of the product is the preimage of an irreducible closed set of the other factor, and
a generic point of the latter gives one of the former. -/
theorem quasiSober_prod_of_indiscreteTopology [IndiscreteTopology Y] [QuasiSober X] :
    QuasiSober (X × Y) where
  sober {S} hS hc := by
    obtain ⟨F, hF, rfl⟩ := isInducing_fst_of_indiscreteTopology.isClosed_iff.mp hc
    obtain ⟨⟨x, y⟩, -⟩ := hS.nonempty
    have : Nonempty Y := ⟨y⟩
    have hirr : IsIrreducible F := by
      have := hS.image Prod.fst continuous_fst.continuousOn
      rwa [image_preimage_eq F Prod.fst_surjective] at this
    obtain ⟨a, ha⟩ := QuasiSober.sober hirr hF
    refine ⟨(a, y), ?_⟩
    change closure {(a, y)} = _
    rw [isInducing_fst_of_indiscreteTopology.closure_eq_preimage_closure_image, image_singleton]
    exact congrArg _ ha.def

/-- The form for an indiscrete first factor. -/
theorem quasiSober_prod_of_indiscreteTopology_left [IndiscreteTopology X] [QuasiSober Y] :
    QuasiSober (X × Y) :=
  have : QuasiSober (Y × X) := quasiSober_prod_of_indiscreteTopology
  (Homeomorph.quasiSober_iff (Homeomorph.prodComm Y X)).mp this

end Indiscrete

end TopologyByExample.SatX1

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.RegularSigmaBasis
section _Consolidated_010

/-!
# Regular spaces with sigma-locally finite bases

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

/-- A regular space with a sigma-locally finite base is countably paracompact. -/
theorem countablyParacompactSpace_of_regularSpace_of_sigmaLocallyFiniteBase
    {X : Type*} [TopologicalSpace X] [RegularSpace X] [SigmaLocallyFiniteBase X] :
    CountablyParacompactSpace X := by
  obtain ⟨B, hB, hlf⟩ := SigmaLocallyFiniteBase.exists_basis (X := X)
  apply countablyParacompactSpace_of_exists_open_iInter_closure_eq_empty
  intro F hFc hFa hF
  let K (n j : ℕ) : Set X := ⋃ b : {b : B j // closure (b : Set X) ⊆ (F n)ᶜ},
    closure (b.val : Set X)
  have hKc (n j : ℕ) : IsClosed (K n j) :=
    ((hlf j).closure.comp_injective Subtype.val_injective).isClosed_iUnion fun _ ↦ isClosed_closure
  let G (n : ℕ) : Set X := (⋃ j ∈ Iic n, K n j)ᶜ
  refine ⟨G, fun n ↦ ((finite_Iic n).isClosed_biUnion fun j _ ↦ hKc n j).isOpen_compl,
    ?_, ?_⟩
  · intro n x hx hmem
    obtain ⟨j, _, h⟩ := mem_iUnion₂.1 hmem
    obtain ⟨b, hb⟩ := mem_iUnion.1 h
    exact (b.property hb) hx
  · refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have hex : ∃ n, x ∉ F n := by
      by_contra! hall
      exact (show x ∉ ⋂ n, F n by rw [hF]; exact notMem_empty _) (mem_iInter.2 hall)
    obtain ⟨n, hn⟩ := hex
    obtain ⟨b, hb, hxb, hbF⟩ := hB.exists_closure_subset ((hFc n).isOpen_compl.mem_nhds hn)
    obtain ⟨j, hj⟩ := mem_iUnion.1 hb
    let m := max n j
    have hsub : b ⊆ (G m)ᶜ := by
      intro y hy
      apply not_not_intro
      refine mem_iUnion₂.2 ⟨j, le_max_right n j, mem_iUnion.2 ⟨⟨⟨b, hj⟩, ?_⟩, subset_closure hy⟩⟩
      exact hbF.trans (compl_subset_compl.2 (hFa (le_max_left n j)))
    exact (closure_minimal (subset_compl_comm.1 hsub) (hB.isOpen hb).isClosed_compl
      (mem_iInter.1 hx m)) hxb

end TopologyByExample

end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.SigmaProductNormality
section _Consolidated_011

/-!
# Finite supports in a Cantor cube

Unit vectors converge to the origin along the cofinite filter, preventing a countable
intersection of open sets from isolating it for an uncountable index set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

variable {ι : Type*}

/-- On an uncountable set of indices the zero function is not a Gδ point. -/
theorem not_perfectlyNormalSpace [Uncountable ι] : ¬PerfectlyNormalSpace (SigmaProduct ι) := by
  classical
  intro h
  let z : SigmaProduct ι := ⟨fun _ ↦ false,by change {i : ι | false = true}.Finite; simp⟩
  have ht : Tendsto (single : ι → SigmaProduct ι) cofinite (𝓝 z) := by
    rw [tendsto_subtype_rng,tendsto_pi_nhds]
    intro i
    apply tendsto_nhds_of_eventually_eq
    filter_upwards [eventually_cofinite_ne i] with j hj
    simp [single_apply,z,hj.symm]
  obtain ⟨U,ho,he⟩ := (isClosed_singleton (x := z)).isGδ.eq_iInter_nat
  have hf (n) : {i : ι | single i ∉ U n}.Finite :=
    ht ((ho n).mem_nhds (mem_iInter.mp (he ▸ mem_singleton _) n))
  obtain ⟨i,hi⟩ := nonempty_compl.mpr (show (⋃ n, {i : ι | single i ∉ U n}) ≠ univ from
    fun h ↦ not_countable_univ (h ▸ countable_iUnion (fun n ↦ (hf n).countable)))
  have h : single i ∈ ({z} : Set (SigmaProduct ι)) := by
    rw [he]
    exact mem_iInter.mpr fun n ↦ by_contra fun hn ↦ hi (mem_iUnion.mpr ⟨n,hn⟩)
  have hh := congrArg (fun a : SigmaProduct ι ↦ a.val i) (show single i = z from h)
  simp [z,single_apply] at hh

/-- In particular, the finite-support cube on the power set of the reals
is not perfectly normal. -/
theorem not_perfectlyNormalSpace_powerset :
    ¬PerfectlyNormalSpace (SigmaProduct (Set ℝ)) := by
  have : Uncountable (Set ℝ) :=
    Function.Injective.uncountable (f := fun x : ℝ ↦ ({x} : Set ℝ)) singleton_injective
  exact not_perfectlyNormalSpace

end TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.SumCollectionwiseNormal
section _Consolidated_012

/-!
# Collectionwise normality of disjoint sums

A disjoint sum of two collectionwise normal spaces is collectionwise normal, and a disjoint sum of
two hereditarily collectionwise normal spaces is hereditarily collectionwise normal: a subspace of
`X ⊕ Y` is homeomorphic to the sum of its traces on the two summands. A summand of a hereditarily
collectionwise normal sum is hereditarily collectionwise normal, being a subspace.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology

namespace TopologyByExample.SatX2

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A disjoint sum of collectionwise normal spaces is collectionwise normal. -/
theorem collectionwiseNormal_sum [CollectionwiseNormalSpace X] [CollectionwiseNormalSpace Y] :
    CollectionwiseNormalSpace (X ⊕ Y) := by
  constructor
  intro S hSc hS
  -- the traces of the members on the two summands are discrete families of closed sets
  have hX : IsDiscreteFamily (fun s : S ↦ (Sum.inl ⁻¹' s.val : Set X)) := by
    intro x
    obtain ⟨U, hU, hxU, hUi⟩ := hS (Sum.inl x)
    refine ⟨Sum.inl ⁻¹' U, hU.preimage continuous_inl, hxU,
      fun i j ⟨a, ha, hai⟩ ⟨b, hb, hbj⟩ ↦
      hUi i j ⟨Sum.inl a, ha, hai⟩ ⟨Sum.inl b, hb, hbj⟩⟩
  have hY : IsDiscreteFamily (fun s : S ↦ (Sum.inr ⁻¹' s.val : Set Y)) := by
    intro x
    obtain ⟨U, hU, hxU, hUi⟩ := hS (Sum.inr x)
    refine ⟨Sum.inr ⁻¹' U, hU.preimage continuous_inr, hxU,
      fun i j ⟨a, ha, hai⟩ ⟨b, hb, hbj⟩ ↦
      hUi i j ⟨Sum.inr a, ha, hai⟩ ⟨Sum.inr b, hb, hbj⟩⟩
  obtain ⟨UX, hUXo, hUXs, hUXd⟩ := CollectionwiseNormalSpace.disjoint_open_expansion
    (fun s : S ↦ (Sum.inl ⁻¹' s.val : Set X))
    (fun s ↦ (hSc s.val s.property).preimage continuous_inl) hX
  obtain ⟨UY, hUYo, hUYs, hUYd⟩ := CollectionwiseNormalSpace.disjoint_open_expansion
    (fun s : S ↦ (Sum.inr ⁻¹' s.val : Set Y))
    (fun s ↦ (hSc s.val s.property).preimage continuous_inr) hY
  refine ⟨fun s ↦ Sum.inl '' UX s ∪ Sum.inr '' UY s, fun s ↦ ?_, fun s z hz ↦ ?_,
    fun s t hst ↦ ?_⟩
  · exact (IsOpenEmbedding.inl.isOpenMap _ (hUXo s)).union
      (IsOpenEmbedding.inr.isOpenMap _ (hUYo s))
  · rcases z with a | b
    · exact Or.inl ⟨a, hUXs s hz, rfl⟩
    · exact Or.inr ⟨b, hUYs s hz, rfl⟩
  · refine Set.disjoint_left.mpr ?_
    rintro z (⟨a, ha, rfl⟩ | ⟨b, hb, rfl⟩) (⟨a', ha', h⟩ | ⟨b', hb', h⟩)
    · have := Sum.inl_injective h
      subst this
      exact (Set.disjoint_left.mp (hUXd hst) ha) ha'
    · exact absurd h Sum.inr_ne_inl
    · exact absurd h Sum.inl_ne_inr
    · have := Sum.inr_injective h
      subst this
      exact (Set.disjoint_left.mp (hUYd hst) hb) hb'

/-- A subspace of a disjoint sum is the sum of its traces on the two summands. -/
noncomputable def subtypeSumHomeomorph (D : Set (X ⊕ Y)) :
    D ≃ₜ (Sum.inl ⁻¹' D : Set X) ⊕ (Sum.inr ⁻¹' D : Set Y) := by
  let ψ : ((Sum.inl ⁻¹' D : Set X) ⊕ (Sum.inr ⁻¹' D : Set Y)) → D :=
    Sum.elim (fun a ↦ ⟨Sum.inl a.val, a.property⟩) (fun b ↦ ⟨Sum.inr b.val, b.property⟩)
  have hψc : Continuous ψ :=
    Continuous.sumElim (continuous_inl.comp continuous_subtypeVal |>.subtype_mk _)
      (continuous_inr.comp continuous_subtypeVal |>.subtype_mk _)
  have hcomp : (Subtype.val : D → X ⊕ Y) ∘ ψ =
      Sum.elim (Sum.inl ∘ (Subtype.val : (Sum.inl ⁻¹' D : Set X) → X))
        (Sum.inr ∘ (Subtype.val : (Sum.inr ⁻¹' D : Set Y) → Y)) := by
    funext z
    rcases z with a | b <;> rfl
  have hemb : IsEmbedding ψ := by
    have h1 : IsEmbedding ((Subtype.val : D → X ⊕ Y) ∘ ψ) := by
      rw [hcomp]
      refine IsEmbedding.sumElim_of_separatedNhds
        (IsEmbedding.inl.comp IsEmbedding.subtypeVal) (IsEmbedding.inr.comp IsEmbedding.subtypeVal)
        ⟨range Sum.inl, range Sum.inr, isOpen_range_inl, isOpen_range_inr, ?_, ?_,
          isCompl_range_inl_range_inr.disjoint⟩
      · rintro _ ⟨a, rfl⟩; exact ⟨a.val, rfl⟩
      · rintro _ ⟨b, rfl⟩; exact ⟨b.val, rfl⟩
    exact IsEmbedding.of_comp hψc continuous_subtypeVal h1
  have hsurj : Function.Surjective ψ := by
    rintro ⟨z | z, hz⟩
    · exact ⟨Sum.inl ⟨z, hz⟩, rfl⟩
    · exact ⟨Sum.inr ⟨z, hz⟩, rfl⟩
  exact (hemb.toHomeomorphOfSurjective hsurj).symm

/-- A disjoint sum of two hereditarily collectionwise normal spaces is hereditarily collectionwise
normal. -/
theorem hereditarilyCollectionwiseNormal_sum [HereditarilyCollectionwiseNormalSpace X]
    [HereditarilyCollectionwiseNormalSpace Y] :
    HereditarilyCollectionwiseNormalSpace (X ⊕ Y) := by
  refine ⟨fun D ↦ ?_⟩
  have := HereditarilyCollectionwiseNormalSpace.subspace (X := X) (Sum.inl ⁻¹' D)
  have := HereditarilyCollectionwiseNormalSpace.subspace (X := Y) (Sum.inr ⁻¹' D)
  have : CollectionwiseNormalSpace ((Sum.inl ⁻¹' D : Set X) ⊕ (Sum.inr ⁻¹' D : Set Y)) :=
    collectionwiseNormal_sum
  exact (Homeomorph.collectionwiseNormal_iff (subtypeSumHomeomorph D)).mpr this

/-- A summand of a hereditarily collectionwise normal sum is hereditarily collectionwise normal. -/
theorem hereditarilyCollectionwiseNormal_left_of_sum
    [HereditarilyCollectionwiseNormalSpace (X ⊕ Y)] :
    HereditarilyCollectionwiseNormalSpace X :=
  hereditaryCollectionwise_of_embedding (IsEmbedding.inl (X := X) (Y := Y))

/-- A summand of a hereditarily collectionwise normal sum is hereditarily collectionwise normal. -/
theorem hereditarilyCollectionwiseNormal_right_of_sum
    [HereditarilyCollectionwiseNormalSpace (X ⊕ Y)] :
    HereditarilyCollectionwiseNormalSpace Y :=
  hereditaryCollectionwise_of_embedding (IsEmbedding.inr (X := X) (Y := Y))

/-- A disjoint sum is hereditarily collectionwise normal iff both summands are. -/
theorem hereditarilyCollectionwiseNormal_sum_iff :
    HereditarilyCollectionwiseNormalSpace (X ⊕ Y) ↔
      HereditarilyCollectionwiseNormalSpace X ∧ HereditarilyCollectionwiseNormalSpace Y :=
  ⟨fun _ ↦ ⟨hereditarilyCollectionwiseNormal_left_of_sum (X := X) (Y := Y),
      hereditarilyCollectionwiseNormal_right_of_sum (X := X) (Y := Y)⟩,
    fun ⟨_, _⟩ ↦ hereditarilyCollectionwiseNormal_sum⟩

end TopologyByExample.SatX2

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.VectorOrbits
section _Consolidated_013

/-!
# Strong local homogeneity of real topological vector spaces

A scalar bump can be regularised in the direction of any sufficiently
small displacement. The resulting perturbation of the identity has
an inverse given by a contraction on the real line, independently of
completeness or local convexity of the ambient vector space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RealVectorTopologySpace

variable {E : Type*} [TopologicalSpace E]

section Moves

variable [AddCommGroup E] [Module ℝ E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

/-- Adding a variable scalar multiple of v is a homeomorphism if the scalar has
Lipschitz constant at most one half along lines parametrised by v. -/
theorem bump (v : E) (f : E → ℝ) (hf : Continuous f)
    (hl : ∀ (x : E) (t s : ℝ), |f (x - t • v) - f (x - s • v)| ≤ |t - s| / 2) :
    ∃ h : E ≃ₜ E, ∀ x, h x = x + f x • v := by
  let T (y : E) (t : ℝ) := f (y - t • v)
  have ht (y : E) : ContractingWith (1 / 2 : NNReal) (T y) := by
    refine ⟨by norm_num, LipschitzWith.of_dist_le_mul fun t s ↦ ?_⟩
    rw [Real.dist_eq, Real.dist_eq]
    push_cast
    simpa only [T, div_eq_mul_inv, one_mul, mul_comm] using hl y t s
  let u (y : E) := ContractingWith.fixedPoint (T y) (ht y)
  have hu (y : E) : T y (u y) = u y := (ht y).fixedPoint_isFixedPt
  have hc : Continuous u := by
    rw [continuous_iff_continuousAt]
    intro x
    have hct : Continuous (fun y ↦ T y (u x)) :=
      hf.comp (continuous_id.sub continuous_const)
    have htend : Tendsto (fun y ↦ T y (u x)) (𝓝 x) (𝓝 (u x)) := by
      simpa only [hu] using hct.tendsto x
    apply Metric.tendsto_nhds.mpr
    intro ε hε
    filter_upwards [Metric.tendsto_nhds.mp htend (ε / 2) (half_pos hε)] with y hy
    have h := (ht y).dist_fixedPoint_le (u x)
    change dist (u x) (u y) ≤ _ at h
    rw [dist_comm _ (u x)] at hy ⊢
    norm_num at h
    linarith
  let φ (x : E) := x + f x • v
  let ψ (y : E) := y - u y • v
  have left (x : E) : ψ (φ x) = x := by
    have he : f x = u (φ x) := (ht (φ x)).fixedPoint_unique
      (show T (φ x) (f x) = f x by simp [T, φ])
    unfold ψ
    rw [← he]
    exact add_sub_cancel_right x _
  have right (y : E) : φ (ψ y) = y := by
    change ψ y + T y (u y) • v = y
    rw [hu]
    exact sub_add_cancel _ _
  exact ⟨⟨⟨φ, ψ, left, right⟩, continuous_id.add (hf.smul continuous_const),
    continuous_id.sub (hc.smul continuous_const)⟩, fun _ ↦ rfl⟩

/-- Regularise a scalar function in one direction, preserving its peaks and vanishing
wherever the corresponding segment misses its support. -/
theorem regularize (v : E) (g : E → ℝ) (hg : Continuous g)
    (hr : ∀ x, g x ∈ Icc (0 : ℝ) 1) :
    ∃ f : E → ℝ, Continuous f ∧
      (∀ (x : E) (t s : ℝ), |f (x - t • v) - f (x - s • v)| ≤ |t - s| / 2) ∧
      (∀ x, g x = 1 → f x = 1) ∧
      ∀ x, (∀ t ∈ Icc (-2 : ℝ) 2, g (x + t • v) = 0) → f x = 0 := by
  let K := Icc (-2 : ℝ) 2
  have hk : IsCompact K := isCompact_Icc
  have hzero : (0 : ℝ) ∈ K := by norm_num [K]
  let F (x : E) (t : ℝ) := g (x + t • v) - |t| / 2
  let f (x : E) := sSup (F x '' K)
  have hc : Continuous (Function.uncurry F) := by
    exact (hg.comp (continuous_fst.add (continuous_snd.smul continuous_const))).sub
      (continuous_snd.abs.div_const _)
  have max_at (x : E) : ∃ t ∈ K, f x = F x t ∧ ∀ s ∈ K, F x s ≤ F x t :=
    hk.exists_sSup_image_eq_and_ge ⟨0, hzero⟩
      (show Continuous (F x) from hc.comp (Continuous.prodMk_right x)).continuousOn
  have lb (x : E) : g x ≤ f x := by
    obtain ⟨t, _, he, hm⟩ := max_at x
    rw [he]
    simpa [F] using hm 0 hzero
  have le (x : E) (t : ℝ) : F x t ≤ f x := by
    by_cases h : t ∈ K
    · obtain ⟨s, _, he, hm⟩ := max_at x
      rw [he]
      exact hm t h
    have ha : 2 < |t| := lt_of_not_ge fun h' ↦ h (abs_le.mp h')
    unfold F
    linarith [(hr x).1, lb x, (hr (x + t • v)).2]
  have shift (x : E) (t s : ℝ) : f (x - t • v) - f (x - s • v) ≤ |t - s| / 2 := by
    obtain ⟨r, _, he, _⟩ := max_at (x - t • v)
    rw [he]
    have h := le (x - s • v) (r - (t - s))
    have ha : |r - (t - s)| ≤ |r| + |t - s| := by
      simpa only [sub_zero, zero_sub, abs_neg] using abs_sub_le r 0 (t - s)
    have he' : x - s • v + (r - (t - s)) • v = x - t • v + r • v := by
      rw [sub_smul, sub_smul]
      abel
    unfold F at h ⊢
    rw [he'] at h
    linarith
  refine ⟨f, hk.continuous_sSup hc, fun x t s ↦ ?_, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · exact abs_sub_le_iff.mpr ⟨shift x t s, by rw [abs_sub_comm t]; exact shift x s t⟩
  · obtain ⟨t, _, he, _⟩ := max_at x
    apply le_antisymm _ (hx ▸ lb x)
    rw [he]
    exact (sub_le_self _ (div_nonneg (abs_nonneg t) zero_le_two)).trans (hr _).2
  · obtain ⟨t, ht, he, _⟩ := max_at x
    apply le_antisymm _ ((hr x).1.trans (lb x))
    rw [he]
    exact (sub_le_self _ (div_nonneg (abs_nonneg t) zero_le_two)).trans_eq (hx t ht)

private theorem moves [CompletelyRegularSpace E] {U : Set E} (hu : IsOpen U) (a : E) (ha : a ∈ U) :
    ∀ᶠ b in 𝓝 a, ∃ h : E ≃ₜ E, h a = b ∧ ∀ x ∉ U, h x = x := by
  have ho : IsOpen ((fun p : E × E ↦ p.1 - p.2) ⁻¹' U) :=
    hu.preimage (continuous_fst.sub continuous_snd)
  obtain ⟨V, hv, W, hw, hs⟩ := mem_nhds_prod_iff.mp
    (ho.mem_nhds (x := (a, 0)) (by simpa using ha))
  obtain ⟨g, hg, hga, hgz⟩ := CompletelyRegularSpace.completely_regular_isOpen a (interior V)
    isOpen_interior (mem_interior_iff_mem_nhds.mpr hv)
  let f : E → ℝ := fun x ↦ 1 - (g x).val
  have hf : Continuous f := continuous_const.sub (continuous_subtypeVal.comp hg)
  have hfr (x) : f x ∈ Icc (0 : ℝ) 1 :=
    ⟨sub_nonneg.mpr (g x).property.2, sub_le_self _ (g x).property.1⟩
  have hfa : f a = 1 := by simp [f, hga]
  have hsmo : IsOpen ((fun q : ℝ × E ↦ q.1 • q.2) ⁻¹' interior W) :=
    isOpen_interior.preimage (continuous_fst.smul continuous_snd)
  obtain ⟨I, D, _, hd, hi, hd0, hid⟩ := generalized_tube_lemma
    (isCompact_Icc (a := (-2 : ℝ)) (b := 2)) (isCompact_singleton (x := (0 : E))) hsmo (by
      rintro ⟨t, y⟩ ⟨_, e⟩
      change y = 0 at e
      subst y
      change t • (0 : E) ∈ interior W
      rw [smul_zero]
      exact mem_interior_iff_mem_nhds.mpr hw)
  have near : (fun b : E ↦ b - a) ⁻¹' D ∈ 𝓝 a :=
    (hd.preimage (continuous_id.sub continuous_const)).mem_nhds
      (by simpa using hd0 (mem_singleton (0 : E)))
  filter_upwards [near] with b hb
  let v := b - a
  obtain ⟨F, hF, hl, h1, h0⟩ := regularize v f hf hfr
  obtain ⟨e, he⟩ := bump v F hF hl
  refine ⟨e, by rw [he, h1 _ hfa, one_smul]; simp [v], fun x hx ↦ ?_⟩
  have hz : F x = 0 := by
    apply h0
    intro t ht
    have hn : x + t • v ∉ interior V := by
      intro hy
      have htv : t • v ∈ W := interior_subset (hid (a := (t, v)) ⟨hi ht, hb⟩)
      have hm : x + t • v - t • v ∈ U :=
        hs (a := (x + t • v, t • v)) ⟨interior_subset hy, htv⟩
      exact hx (by simpa using hm)
    have hgf : g (x + t • v) = 1 := hgz hn
    simp [f, hgf]
  simp [he, hz]

end Moves

/-- Every real topological vector space is strongly locally homogeneous. -/
theorem slh [h : RealVectorTopologySpace E] : StronglyLocallyHomogeneousSpace E := by
  have : AdmitsTopologicalGroupStructure E := group_of_vector
  have : CompletelyRegularSpace E := completelyRegularSpace_of_admitsGroup
  have : LocallyInjectivelyPathConnectedSpace E := locallyArcConnected_of_vector
  obtain ⟨g, m, ht, hs⟩ := h.out
  refine ⟨fun x W hw hx ↦ ?_⟩
  obtain ⟨U, ⟨hu, hxu, hc⟩, hsub⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (hw.mem_nhds hx)
  refine ⟨U, hu, hxu, hsub, fun a ha b hb ↦ ?_⟩
  refine hc.2.induction₂ (fun x y ↦ ∃ h : E ≃ₜ E, h x = y ∧ ∀ z ∉ U, h z = z)
    (fun y hy ↦ (moves hu y hy).filter_mono nhdsWithin_le_nhds) ?_ ?_ ha hb
  · rintro a b c _ _ _ ⟨f, hf, hf'⟩ ⟨g, hg, hg'⟩
    exact ⟨f.trans g, by simp [hf, hg], fun z hz ↦ by simp [hf' z hz, hg' z hz]⟩
  · rintro a b _ _ ⟨f, hf, hf'⟩
    exact ⟨f.symm, f.symm_apply_eq.mpr hf.symm, fun z hz ↦ f.symm_apply_eq.mpr (hf' z hz).symm⟩

end TopologyByExample.RealVectorTopologySpace

end
end _Consolidated_013

-- Source: TopologyByExample.Theorems.VectorDowker
section _Consolidated_014

/-!
# Countable paracompactness of normal real topological vector spaces

A scalar function that respects short translations along a line gives a closed
product neighbourhood with an interval factor. Apply Dowker's criterion twice
and cover the space by countably many dilates of this neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology Set Filter TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.RealVectorTopologySpace

variable {E : Type*} [TopologicalSpace E]

section Product

variable [AddCommGroup E] [Module ℝ E] [IsTopologicalAddGroup E] [ContinuousSMul ℝ E]

private theorem bump_away (v : E) (hv : ∃ W : Set E, IsOpen W ∧ (0 : E) ∈ W ∧ v ∉ W) :
    ∃ g : E → ℝ, Continuous g ∧ ∀ᶠ x in 𝓝 (0 : E), g x < 1 / 4 ∧
      ∀ t : ℝ, 2 ≤ |t| → |t| ≤ 4 → 3 / 4 < g (x - t • v) := by
  let K := {t : ℝ | 2 ≤ |t| ∧ |t| ≤ 4}
  have hk : IsCompact K := by
    have he : K = Icc (-4 : ℝ) 4 ∩ {t | 2 ≤ |t|} := by
      ext
      simp [K, abs_le, and_comm]
    rw [he]
    exact isCompact_Icc.inter_right (isClosed_le continuous_const continuous_id.abs)
  obtain ⟨W, hW, hw, hv⟩ := hv
  obtain ⟨D, T, hD, _, hd, ht, hs⟩ := generalized_tube_lemma
    (isCompact_singleton (x := (0 : E))) (isCompact_Icc (a := (-1 : ℝ)) (b := 1))
    (hW.preimage (continuous_snd.smul continuous_fst)) (by
      rintro ⟨x, t⟩ ⟨hx, _⟩
      obtain rfl := mem_singleton_iff.mp hx
      change t • (0 : E) ∈ W
      rwa [smul_zero])
  have : RealVectorTopologySpace E := ⟨⟨_, _, inferInstance, inferInstance⟩⟩
  have : AdmitsTopologicalGroupStructure E := group_of_vector
  have : CompletelyRegularSpace E := completelyRegularSpace_of_admitsGroup
  obtain ⟨u, hu, huZ, hu1⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen (0 : E) D hD (hd rfl)
  let g (x : E) := (u x).val
  have hg : Continuous g := continuous_subtypeVal.comp hu
  have h0 (t : ℝ) (h : t ∈ K) : g (0 - t • v) = 1 := by
    have ht' : 2 ≤ |t| := h.1
    have hn : -t ≠ 0 := neg_ne_zero.mpr (abs_pos.mp (by linarith))
    have hit : (-t)⁻¹ ∈ Icc (-1 : ℝ) 1 := by
      apply abs_le.mp
      rw [abs_inv, abs_neg]
      exact inv_le_one_of_one_le₀ (by linarith)
    have hne : (0 : E) - t • v ∉ D := by
      intro he
      have hmem : (-t)⁻¹ • ((0 : E) - t • v) ∈ W :=
        hs (a := (0 - t • v, (-t)⁻¹)) ⟨he, ht hit⟩
      rw [zero_sub, ← neg_smul, inv_smul_smul₀ hn] at hmem
      exact hv hmem
    exact congrArg Subtype.val (show u _ = (1 : I) from hu1 hne)
  have hu : IsOpen {p : E × ℝ | 3 / 4 < g (p.1 - p.2 • v)} :=
    isOpen_lt continuous_const (hg.comp
      (continuous_fst.sub (continuous_snd.smul continuous_const)))
  obtain ⟨U, _, ho, _, hu0, ht, hsub⟩ := generalized_tube_lemma isCompact_singleton hk hu
    (show ({0} : Set E) ×ˢ K ⊆ _ from by
      rintro ⟨x, t⟩ ⟨hx, ht⟩
      obtain rfl := mem_singleton_iff.mp hx
      change 3 / 4 < g (0 - t • v)
      rw [h0 t ht]
      norm_num)
  have hg0 : g 0 < 1 / 4 := by norm_num [g, huZ]
  refine ⟨g, hg, ?_⟩
  filter_upwards [ho.mem_nhds (hu0 rfl),
    (isOpen_lt hg continuous_const).mem_nhds hg0] with x hx hgx
  exact ⟨hgx, fun t h₁ h₂ ↦ hsub (a := (x, t)) ⟨hx, ht ⟨h₁, h₂⟩⟩⟩

/-- A continuous real coordinate, respecting translations of size at most one
along a vector distinguishable from the origin. -/
theorem local_coordinate (v : E) (hv : ∃ W : Set E, IsOpen W ∧ (0 : E) ∈ W ∧ v ∉ W) :
    ∃ F : E → ℝ, Continuous F ∧ F 0 = 1 / 2 ∧ ∀ᶠ x in 𝓝 (0 : E),
      ∀ s : ℝ, |s| ≤ 1 → F (x + s • v) = F x + s := by
  obtain ⟨g, hg, hn⟩ := bump_away v hv
  let P (x : E) (t : ℝ) := t - 8 * g (x - t • v)
  let K := Icc (-3 : ℝ) 3
  let f (x : E) := sSup (P x '' K)
  have hp : Continuous (Function.uncurry P) :=
    continuous_snd.sub (continuous_const.mul (hg.comp
      (continuous_fst.sub (continuous_snd.smul continuous_const))))
  have hc : Continuous f := isCompact_Icc.continuous_sSup hp
  have mx (x) : ∃ t ∈ K, f x = P x t ∧ ∀ s ∈ K, P x s ≤ P x t :=
    isCompact_Icc.exists_sSup_image_eq_and_ge (nonempty_Icc.mpr (by norm_num))
      (hp.comp (Continuous.prodMk_right x)).continuousOn
  refine ⟨fun x ↦ f x - f 0 + 1 / 2, (hc.sub continuous_const).add continuous_const, by ring, ?_⟩
  filter_upwards [hn] with x hx
  have good (s : ℝ) (hs : |s| ≤ 1) :
      ∃ r : ℝ, |r| < 2 ∧ f (x + s • v) = P x r + s := by
    obtain ⟨t, ht, he, hm⟩ := mx (x + s • v)
    have hh := hm s (abs_le.mp (show |s| ≤ 3 by linarith))
    have eq : x + s • v - t • v = x - (t - s) • v := by rw [sub_smul]; abel
    unfold P at hh he
    rw [add_sub_cancel_right, eq] at hh
    have hts : |t - s| < 2 := by
      by_contra! hh'
      have hb : |t - s| ≤ 4 := by
        have := abs_le.mpr (show -3 ≤ t ∧ t ≤ 3 from ht)
        linarith [abs_sub_le t 0 s, show |t-0| = |t| by simp, show |0-s| = |s| by simp]
      linarith [hx.1, hx.2 _ hh' hb, (abs_le.mp hs).1, ht.2]
    exact ⟨t - s, hts, by rw [he, eq]; unfold P; ring⟩
  have bound (s r : ℝ) (hs : |s| ≤ 1) (hr : |r| < 2) :
      P x r + s ≤ f (x + s • v) := by
    obtain ⟨t, ht, he, hm⟩ := mx (x + s • v)
    have hsr : |s + r| ≤ 3 := by linarith [abs_add_le s r]
    rw [he]
    refine le_trans (le_of_eq ?_) (hm (s + r) (abs_le.mp hsr))
    unfold P
    rw [add_smul, show x + s • v - (s • v + r • v) = x - r • v by abel]
    ring
  intro s hs
  obtain ⟨r, hr, he⟩ := good s hs
  obtain ⟨b, hb, he'⟩ := good 0 (by simp)
  have hf := bound 0 r (by simp) hr
  have hf' := bound s b hs hb
  simp only [zero_smul, add_zero] at hf he'
  linarith

/-- An interval factor on a closed neighbourhood of zero. -/
theorem interval_neighbourhood [NontrivialTopology E] :
    ∃ (B : Set E) (i : B × I → E), IsClosed B ∧ IsClosedEmbedding i ∧ range i ∈ 𝓝 0 := by
  obtain ⟨v, hv⟩ : ∃ v : E, ∃ W : Set E, IsOpen W ∧ (0 : E) ∈ W ∧ v ∉ W := by
    by_contra! h
    apply NontrivialTopology.ne_top E
    apply top_unique
    intro A ha
    rw [TopologicalSpace.isOpen_top_iff]
    rcases A.eq_empty_or_nonempty with he | ⟨a, ha'⟩
    · exact Or.inl he
    right
    refine eq_univ_of_forall fun x ↦ ?_
    have hm : a + (x - a) ∈ A := h (x - a) _ (ha.preimage
      (continuous_const.add continuous_id)) (by change a + 0 ∈ A; simpa using ha')
    simpa [add_comm] using hm
  obtain ⟨F, hF, h0, hn⟩ := local_coordinate v hv
  let B := {y : E | ∀ s : I, F (y + (s : ℝ) • v) = s}
  have hb : IsClosed B := by
    simp only [B, ofPred_forall]
    exact isClosed_iInter fun s ↦ isClosed_eq
      (hF.comp (continuous_id.add continuous_const)) continuous_const
  let i (p : B × I) := p.1.val + (p.2 : ℝ) • v
  let j (x : E) := (x - F x • v, F x)
  have hi : Continuous i := (continuous_subtypeVal.comp continuous_fst).add
    ((continuous_subtypeVal.comp continuous_snd).smul continuous_const)
  have hj : Continuous j := (continuous_id.sub (hF.smul continuous_const)).prodMk hF
  have he : j ∘ i = Prod.map Subtype.val Subtype.val := by
    funext ⟨y, s⟩
    simp [j, i, y.property s]
  have hr : range i = j ⁻¹' (B ×ˢ Icc 0 1) := by
    ext x
    constructor
    · rintro ⟨p, rfl⟩
      change (j ∘ i) p ∈ B ×ˢ Icc 0 1
      rw [he]
      exact ⟨p.1.property, p.2.property⟩
    · rintro ⟨hy, ht⟩
      exact ⟨(⟨x - F x • v, hy⟩, ⟨F x, ht⟩), sub_add_cancel x _⟩
  refine ⟨B, i, hb, ⟨IsEmbedding.of_comp hi hj ?_, ?_⟩, ?_⟩
  · rw [he]
    exact IsEmbedding.prodMap IsEmbedding.subtypeVal IsEmbedding.subtypeVal
  · rw [hr]
    exact (hb.prod isClosed_Icc).preimage hj
  · rw [hr]
    have hm : ∀ᶠ x in 𝓝 (0 : E), F x ∈ Ioo 0 1 :=
      (isOpen_Ioo.preimage hF).mem_nhds (by simp [h0]; norm_num)
    filter_upwards [hm, hn] with x hx h
    refine ⟨?_, Ioo_subset_Icc_self hx⟩
    intro t
    change F (x - F x • v + (t : ℝ) • v) = t
    have ht : |(t : ℝ) - F x| ≤ 1 := by
      rw [abs_le]
      constructor <;> linarith [hx.1, hx.2, t.property.1, t.property.2]
    rw [show x - F x • v + (t : ℝ) • v = x + ((t : ℝ) - F x) • v by rw [sub_smul]; abel,
      h _ ht]
    ring

private theorem countable_dilates [NormalSpace E] [NontrivialTopology E] :
    CountablyParacompactSpace E := by
  obtain ⟨B, i, hb, hi, hn⟩ := interval_neighbourhood (E := E)
  have : NormalSpace B := hb.isClosedEmbedding_subtypeVal.normalSpace
  have : NormalSpace (B × I) := hi.normalSpace
  have : CountablyParacompactSpace B :=
    countablyParacompactSpace_of_normalSpace_prod_unitInterval
  have : NormalSpace (B × I × I) := normalSpace_prod_of_countablyParacompactSpace
  have : NormalSpace ((B × I) × I) :=
    (Homeomorph.prodAssoc B I I).isClosedEmbedding.normalSpace
  have : CountablyParacompactSpace (B × I) :=
    countablyParacompactSpace_of_normalSpace_prod_unitInterval
  let d (n : ℕ) : B × I → E :=
    Homeomorph.smulOfNeZero ((n : ℝ) + 1) (by positivity) ∘ i
  have hd (n) : IsClosedEmbedding (d n) :=
    (Homeomorph.smulOfNeZero ((n : ℝ) + 1) (by positivity)).isClosedEmbedding.comp hi
  have : CountablyMetacompactSpace E := by
    refine countablyMetacompactSpace_of_countable_closed_cover (fun n ↦ range (d n))
      (fun n ↦ (hd n).isClosed_range) (eq_univ_of_forall fun x ↦ ?_) fun n ↦ ?_
    · have ht : Tendsto (fun n : ℕ ↦ (1 / ((n : ℝ) + 1)) • x) atTop (𝓝 (0 : E)) := by
        simpa only [zero_smul] using
          ((tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).smul (tendsto_const_nhds (x := x)))
      obtain ⟨n, y, hy⟩ := (ht.eventually hn).exists
      refine mem_iUnion.mpr ⟨n, y, ?_⟩
      change ((n : ℝ) + 1) • i y = x
      rw [hy, one_div, smul_inv_smul₀ (by positivity)]
    · have : CountablyParacompactSpace (range (d n)) :=
        (hd n).isEmbedding.toHomeomorph.symm.isClosedEmbedding.countablyParacompactSpace
      infer_instance
  exact countablyParacompactSpace_of_normal_countablyMetacompact

end Product

/-- No normal real topological vector space is Dowker. -/
theorem countably_paracompact [NormalSpace E] [h : RealVectorTopologySpace E] :
    CountablyParacompactSpace E := by
  obtain ⟨g, m, ht, hs⟩ := h.out
  rcases indiscrete_or_nontrivial E with h | h
  · infer_instance
  · exact countable_dilates

end TopologyByExample.RealVectorTopologySpace

end
end _Consolidated_014
