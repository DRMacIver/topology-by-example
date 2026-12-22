/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ErdosRim
public import TopologyByExample.Spaces.SeqBridge
public import TopologyByExample.Spaces.SeqDispersionFamily
public import TopologyByExample.Theorems.PortProduct
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Sequentially discrete biconnected spaces without dispersion points (countable dispersion set)

Using `SeqBridge` and `SeqBridgeTree`, we construct two separable, Lindelöf, regular, normal,
paracompact Hausdorff, sequentially discrete, biconnected spaces of cardinality `2^𝔠` containing
`βℕ` with a countable dispersion set and no dispersion point:

* `SeqThinMeagre`: countable-parent thin subtree of `SeqBridgeTree Unit`, meagre (Row `8031`).
* `SeqThinBaire`: countable-parent thin subtree attached along the countable rim of
  `ErdosRim.Space`, second category (Row `8033`).

Forming shared-port products (`PortProduct.Space`) over the countable apex set with six
sequentially discrete totally disconnected label spaces yields all 14
`has-countable-dispersion-set`, `sequentially-discrete`, `biconnected`, `¬has-dispersion-point`
rows: `8031, 8033, 8027, 8029, 7815, 7817, 7963, 7967, 7759, 7763, 7961, 7965, 7757, 7761`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.SeqBridge TopologyByExample.SeqBridgeTree
open TopologyByExample.UltrafilterCorkscrew TopologyByExample.SeqDispersionFamily

namespace TopologyByExample.SeqThinFamily

/-! ### 1. `SeqThinMeagre` (Row `8031`) -/

namespace ThinMeagre

/-- Ambient sequentially discrete bridge tree over a point. -/
abbrev T := SeqBridgeTree Unit

/-- Initial vertices for generating bridges. -/
def gen (a : Unit ⊕ ℕ) : T := Sum.elim base apex a

/-- Countable dense family of attachment parents. -/
def parents : Set T :=
  range fun a : (Unit ⊕ ℕ) × List ℕ ↦
    a.2.foldl (fun w n ↦ copy w (denseSeq SeqBridge.Space n)) (gen a.1)

private theorem count : parents.Countable := countable_range _

private theorem init (a : Unit ⊕ ℕ) : gen a ∈ parents := ⟨(a, []), rfl⟩

/-- The union of retained bridges. -/
def carrier : Set T := ⋃ w ∈ parents, range (copy w)

private theorem included {w : T} (hw : w ∈ parents) (z : SeqBridge.Space) :
    copy w z ∈ carrier := mem_iUnion₂.mpr ⟨w, hw, mem_range_self z⟩

private theorem sub : parents ⊆ carrier := fun w hw ↦ copy_neg w ▸ included hw neg

private theorem approx : carrier ⊆ closure parents := by
  intro x hx
  obtain ⟨w, hw, z, rfl⟩ := mem_iUnion₂.mp hx
  refine closure_mono ?_ (image_closure_subset_closure_image (continuous_copy w)
    (mem_image_of_mem _ (denseRange_denseSeq _ z)))
  rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
  obtain ⟨⟨a, l⟩, rfl⟩ := hw
  exact ⟨(a, l ++ [n]), by simp only [List.foldl_append, List.foldl_cons, List.foldl_nil]⟩

private instance : T1Space T := SeqBridgeTree.t1Space

private theorem touches {F : Set T} (hf : F.Finite) {V : Set ↥(carrier \ F)}
    (ho : IsOpen V) (hv : V.Nonempty) : ∃ w ∈ V, w.val ∈ parents := by
  obtain ⟨x, hx⟩ := hv
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp ho
  have h : x.val ∈ U := show x ∈ Subtype.val ⁻¹' U by rwa [he]
  obtain ⟨y, ⟨hy, hn⟩, hp⟩ := mem_closure_iff.mp (approx x.property.1)
    (U \ F) (hu.sdiff hf.isClosed) ⟨h, x.property.2⟩
  exact ⟨⟨y, sub hp, hn⟩, he ▸ (show (⟨y, sub hp, hn⟩ : ↥(carrier \ F)) ∈
    Subtype.val ⁻¹' U from hy), hp⟩

private theorem connected {F : Set T} (hf : F.Finite)
    (hc : ∀ {w : T} {p}, child w p ∈ F → w ∈ F) : IsPreconnected (carrier \ F) := by
  let S := carrier \ F
  have hchild {w : T} (hw : w ∈ S) (hp : w ∈ parents) (r : SeqBridge.Ord) :
      child w r ∈ S := ⟨copy_ord w r ▸ included hp r.val, fun h ↦ hw.2 (hc h)⟩
  have hD : {n : ℕ | apex n ∈ S} ∈ freeU := by
    refine mem_of_superset (mem_freeU_of_cofinite (s := (apex ⁻¹' F)ᶜ) ?_) ?_
    · rw [compl_compl]; exact hf.preimage apex_injective.injOn
    · exact fun n hn ↦ ⟨sub (init (.inr n)), hn⟩
  rw [isPreconnected_iff_preconnectedSpace]
  classical
  let D := {n : ℕ | (apex n : T) ∈ S}
  have visit {V : Set S} (hV : IsClopen V) (w : S) (hw : w ∈ V) (hp : w.val ∈ parents) :
      {n | ∃ hn : n ∈ D, (⟨apex n, hn⟩ : S) ∈ V} ∈ freeU := by
    let φ (z : keep D) : S := ⟨copy w.val z.val, by
      rcases bridge_cases z.val with hz | ⟨n, hz⟩ | ⟨r, hz⟩
      · rw [hz, copy_neg]; exact w.property
      · rw [hz, copy_topPt]; exact (show topPt n ∈ keep D by simpa only [← hz] using z.property)
      · rw [hz, copy_ord]; exact hchild w.property hp r⟩
    have hφ : Continuous φ := ((continuous_copy w.val).comp continuous_subtypeVal).subtype_mk _
    have h0 : φ ⟨neg, neg_mem_keep D⟩ = w := Subtype.ext (copy_neg _)
    have h := mem_freeU_of_isClopen (D := D) hD (hV.preimage hφ)
      (show φ ⟨neg, neg_mem_keep D⟩ ∈ V by rwa [h0])
    refine mem_of_superset h ?_
    rintro n ⟨hn, hv⟩
    exact ⟨hn, (show φ ⟨topPt n, hn⟩ = ⟨apex n, hn⟩ from Subtype.ext (copy_topPt _ _)) ▸ hv⟩
  apply preconnectedSpace_iff_clopen.mpr
  intro V hV
  by_contra! hn
  obtain ⟨x, hx, px⟩ := touches hf hV.isOpen hn.1
  obtain ⟨y, hy, py⟩ := touches hf hV.compl.isOpen (Set.nonempty_compl.mpr hn.2)
  obtain ⟨n, ⟨_, h⟩, ⟨_, h'⟩⟩ := freeU.nonempty_of_mem
    (freeU.inter_mem (visit hV x hx px) (visit hV.compl y hy py))
  exact h' h

/-- The thin sequentially discrete bridge tree over a point (Row `8031`). -/
abbrev Space := ↥carrier

instance : Nonempty Space := ⟨⟨apex 0, sub (init (.inr 0))⟩⟩
instance : Nontrivial Space :=
  ⟨⟨apex 0, sub (init (.inr 0))⟩, ⟨apex 1, sub (init (.inr 1))⟩,
    fun h ↦ by have := congrArg Subtype.val h; cases this⟩

instance : T1Space Space := inferInstanceAs (T1Space ↥carrier)

instance : RegularSpace Space := by
  have : NormalSpace T := SeqBridgeTree.normalSpace
  infer_instance

instance : LindelofSpace Space :=
  isLindelof_iff_lindelofSpace.mp
    (count.isLindelof_biUnion fun w _ ↦ isLindelof_range (continuous_copy w))

instance : SeparableSpace Space := separableSpace_coe_of_subset_closure count sub approx
instance : ParacompactSpace Space := paracompactSpace_of_regularSpace_of_lindelofSpace
instance : NormalSpace Space := normalSpace_of_paracompactSpace_of_t2Space

instance : SequentiallyDiscreteSpace Space := by
  have : SequentiallyDiscreteSpace Unit := ⟨fun u x _ ↦ Eventually.of_forall fun n ↦
    Subsingleton.elim (u n) x⟩
  have : SequentiallyDiscreteSpace T := SeqBridgeTree.sequentiallyDiscreteSpace
  exact sequentiallyDiscreteSpace_of_isEmbedding IsEmbedding.subtypeVal

instance : BiconnectedSpace Space := by
  have : BiconnectedSpace T := SeqBridgeTree.biconnectedSpace
  exact biconnectedSpace_of_isPreconnected
    (show IsPreconnected carrier by simpa using connected finite_empty (by simp))

/-- Removing a vertex and its ancestors leaves a connected set meeting almost all apexes. -/
theorem not_hasDispersionPoint : ¬ HasDispersionPoint Space := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  let S := carrier \ ancestors p.val
  have hc : IsPreconnected S := connected (finite_ancestors _) parent_mem_ancestors_of_child
  have hsub : S ⊆ carrier := sdiff_subset
  have he : IsPreconnected (Subtype.val ⁻¹' S : Set Space) :=
    IsInducing.subtypeVal.isPreconnected_image.mp (by
      rwa [Subtype.image_preimage_val, inter_eq_right.mpr hsub])
  have hs := hp (Subtype.val ⁻¹' S) (fun x hx hxp ↦
    hx.2 ((show x = p from hxp).symm ▸ self_mem_ancestors p.val)) he
  have hf := (finite_ancestors p.val).preimage apex_injective.injOn
  have hi := Set.infinite_univ.sdiff hf
  obtain ⟨n, hn⟩ := hi.nonempty
  obtain ⟨m, hm, hmn⟩ := (hi.sdiff (finite_singleton n)).nonempty
  let a (j : ℕ) : Space := ⟨apex j, sub (init (.inr j))⟩
  exact hmn (apex_injective (congrArg Subtype.val
    (hs (show a m ∈ Subtype.val ⁻¹' S from ⟨(a m).property, hm.2⟩)
      (show a n ∈ Subtype.val ⁻¹' S from ⟨(a n).property, hn.2⟩))))

instance : HasCountableDispersionSet Space := by
  have : HasCountableDispersionSet T := SeqBridgeTree.hasCountableDispersionSet
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := T)
  refine ⟨Subtype.val ⁻¹' D, hd.preimage Subtype.val_injective, fun t hsub hc x hx y hy ↦ ?_⟩
  exact Subtype.ext (ht _ (image_subset_iff.mpr hsub)
    (hc.image Subtype.val continuous_subtypeVal.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

private def embedBridge (z : SeqBridge.Space) : Space :=
  ⟨copy (base ()) z, included (init (.inl ())) z⟩

private theorem isClosedEmbedding_embedBridge : IsClosedEmbedding embedBridge :=
  IsClosedEmbedding.of_comp (hg := IsEmbedding.subtypeVal) (isClosedEmbedding_copy_base ())

/-- `SeqThinMeagre` contains a closed copy of `βℕ` via `ErdosNormSplit.Space`. -/
theorem containsBetaNat : ContainsBetaNat Space := by
  have hcomp : IsClosedEmbedding (embedBridge ∘ SeqBridge.slice 0) :=
    isClosedEmbedding_embedBridge.comp (SeqBridge.isClosedEmbedding_slice 0)
  obtain ⟨e, he⟩ := ErdosNormSplit.Space.containsBetaNat.out
  exact ⟨⟨_, hcomp.isEmbedding.comp he⟩⟩

theorem card_le : #Space ≤ 2 ^ 𝔠 := by
  have h1 : #Space ≤ #(parents × SeqBridge.Space) := by
    refine mk_le_of_surjective (f := fun p : parents × SeqBridge.Space ↦
      (⟨copy p.1.val p.2, included p.1.property p.2⟩ : Space)) fun ⟨x, hx⟩ ↦ ?_
    obtain ⟨w, hw, z, rfl⟩ := mem_iUnion₂.mp hx
    exact ⟨(⟨w, hw⟩, z), rfl⟩
  have hcnt : #parents ≤ ℵ₀ := mk_le_aleph0_iff.mpr (Set.countable_coe_iff.mpr count)
  have hinf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 := aleph0_le_continuum.trans (cantor 𝔠).le
  refine h1.trans ?_
  rw [mk_prod, lift_uzero, lift_uzero]
  exact (mul_le_mul' (hcnt.trans hinf) SeqBridge.card_le).trans_eq (mul_eq_self hinf)

private theorem closedDepth (n : ℕ) : IsClosed {x : T | x.depth ≤ n} := by
  rw [SeqBridgeTree.isClosed_iff]
  refine ⟨by simp [preimage, depth], fun w ↦ ?_⟩
  by_cases h : w.depth + 1 ≤ n
  · have he : copy w ⁻¹' {x : T | x.depth ≤ n} = Set.univ := by
      apply eq_univ_of_forall; intro x
      rcases bridge_cases x with rfl | ⟨i, rfl⟩ | ⟨u, rfl⟩
      · rw [mem_preimage, copy_neg]; exact (Nat.le_succ _).trans h
      · rw [mem_preimage, copy_topPt]; exact Nat.zero_le _
      · rw [mem_preimage, copy_ord]; exact h
    rw [he]; exact isClosed_univ
  · apply isClosed_of_subset_ports
    intro x hx
    rcases bridge_cases x with rfl | ⟨i, rfl⟩ | ⟨u, rfl⟩
    · exact Or.inl rfl
    · exact Or.inr (mem_range_self _)
    · rw [mem_preimage, copy_ord] at hx; exact (h hx).elim

private theorem high (U : Set T) (ho : IsOpen U) (x : T) (hx : x ∈ carrier) (hu : x ∈ U)
    (n : ℕ) : ∃ y ∈ U, y ∈ carrier ∧ n ≤ y.depth := by
  induction n with
  | zero => exact ⟨x, hu, hx, Nat.zero_le _⟩
  | succ n ih =>
    obtain ⟨y, hy, hc, hn⟩ := ih
    have hl : IsOpen {w : T | n ≤ depth w} := by
      cases n with
      | zero => simp only [zero_le, ofPred_true, isOpen_univ]
      | succ m =>
        convert (closedDepth m).isOpen_compl using 1
        ext; simp only [Order.add_one_le_iff, mem_ofPred_eq, mem_compl_iff, not_le]
    obtain ⟨z, ⟨hz, hm⟩, hp⟩ := mem_closure_iff.mp (approx hc) _ (ho.inter hl) ⟨hy, hn⟩
    obtain ⟨r, hr, _⟩ := exists_child_in_open_sdiff ho hz isClosed_empty (notMem_empty neg)
    exact ⟨child z r, hr, copy_ord z r ▸ included hp r.val, Nat.succ_le_succ hm⟩

/-- `SeqThinMeagre` is meagre (countable union of closed nowhere dense bounded-depth levels). -/
theorem isMeagre_univ : IsMeagre (Set.univ : Set Space) := by
  have hu : (Set.univ : Set Space) = ⋃ n : ℕ, {x : Space | x.val.depth ≤ n} := by
    ext x; simp only [mem_univ, mem_iUnion, mem_ofPred_eq, true_iff]; exact ⟨_, le_rfl⟩
  rw [hu]
  refine isMeagre_iUnion fun n ↦ ?_
  have hcl : IsClosed ({x : Space | x.val.depth ≤ n}) :=
    (closedDepth n).preimage continuous_subtypeVal
  refine IsNowhereDense.isMeagre ?_
  rw [hcl.isNowhereDense_iff]
  apply eq_empty_of_forall_notMem
  intro x hx
  obtain ⟨U, hUo, hUeq⟩ :=
    isOpen_induced_iff.mp (isOpen_interior (s := {x : Space | x.val.depth ≤ n}))
  have hxU : x.val ∈ U := show x ∈ Subtype.val ⁻¹' U by rwa [hUeq]
  obtain ⟨y, hyU, hyc, hyd⟩ := high U hUo x.val x.property hxU (n + 1)
  have hyint : (⟨y, hyc⟩ : Space) ∈ interior {x : Space | x.val.depth ≤ n} := by
    rw [← hUeq]; exact hyU
  have hle : y.depth ≤ n := interior_subset hyint
  omega

theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set Space) :=
  not_not_intro isMeagre_univ

end ThinMeagre

/-! ### 2. `SeqThinBaire` (Row `8033`) -/

namespace ThinBaire

/-- Ambient sequentially discrete bridge tree over `ErdosRim.Space`. -/
abbrev T := SeqBridgeTree ErdosRim.Space

/-- Starting vertices: the countable rim of `ErdosRim.Space` and all global apexes. -/
def gen (a : ↥ErdosRim.rim ⊕ ℕ) : T := Sum.elim (fun z ↦ base z.val) apex a

/-- Countable family of attachment parents. -/
def parents : Set T :=
  range fun a : (↥ErdosRim.rim ⊕ ℕ) × List ℕ ↦
    a.2.foldl (fun w n ↦ copy w (denseSeq SeqBridge.Space n)) (gen a.1)

private theorem count : parents.Countable := by
  have := ErdosRim.countable_rim.to_subtype
  exact countable_range _

private theorem init (a : ↥ErdosRim.rim ⊕ ℕ) : gen a ∈ parents := ⟨(a, []), rfl⟩

/-- The union of retained bridges. -/
def forest : Set T := ⋃ w ∈ parents, range (copy w)

private theorem included {w : T} (hw : w ∈ parents) (z : SeqBridge.Space) :
    copy w z ∈ forest := mem_iUnion₂.mpr ⟨w, hw, mem_range_self z⟩

private theorem sub : parents ⊆ forest := fun w hw ↦ copy_neg w ▸ included hw neg

private theorem approx : forest ⊆ closure parents := by
  intro x hx
  obtain ⟨w, hw, z, rfl⟩ := mem_iUnion₂.mp hx
  refine closure_mono ?_ (image_closure_subset_closure_image (continuous_copy w)
    (mem_image_of_mem _ (denseRange_denseSeq _ z)))
  rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
  obtain ⟨⟨a, l⟩, rfl⟩ := hw
  exact ⟨(a, l ++ [n]), by simp only [List.foldl_append, List.foldl_cons, List.foldl_nil]⟩

private instance : T1Space T := SeqBridgeTree.t1Space

private theorem touches {F : Set T} (hf : F.Finite) {V : Set ↥(forest \ F)}
    (ho : IsOpen V) (hv : V.Nonempty) : ∃ w ∈ V, w.val ∈ parents := by
  obtain ⟨x, hx⟩ := hv
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp ho
  have h : x.val ∈ U := show x ∈ Subtype.val ⁻¹' U by rwa [he]
  obtain ⟨y, ⟨hy, hn⟩, hp⟩ := mem_closure_iff.mp (approx x.property.1)
    (U \ F) (hu.sdiff hf.isClosed) ⟨h, x.property.2⟩
  exact ⟨⟨y, sub hp, hn⟩, he ▸ (show (⟨y, sub hp, hn⟩ : ↥(forest \ F)) ∈
    Subtype.val ⁻¹' U from hy), hp⟩

private theorem connected {F : Set T} (hf : F.Finite)
    (hc : ∀ {w : T} {p}, child w p ∈ F → w ∈ F) : IsPreconnected (forest \ F) := by
  let S := forest \ F
  have hchild {w : T} (hw : w ∈ S) (hp : w ∈ parents) (r : SeqBridge.Ord) :
      child w r ∈ S := ⟨copy_ord w r ▸ included hp r.val, fun h ↦ hw.2 (hc h)⟩
  have hD : {n : ℕ | apex n ∈ S} ∈ freeU := by
    refine mem_of_superset (mem_freeU_of_cofinite (s := (apex ⁻¹' F)ᶜ) ?_) ?_
    · rw [compl_compl]; exact hf.preimage apex_injective.injOn
    · exact fun n hn ↦ ⟨sub (init (.inr n)), hn⟩
  rw [isPreconnected_iff_preconnectedSpace]
  classical
  let D := {n : ℕ | (apex n : T) ∈ S}
  have visit {V : Set S} (hV : IsClopen V) (w : S) (hw : w ∈ V) (hp : w.val ∈ parents) :
      {n | ∃ hn : n ∈ D, (⟨apex n, hn⟩ : S) ∈ V} ∈ freeU := by
    let φ (z : keep D) : S := ⟨copy w.val z.val, by
      rcases bridge_cases z.val with hz | ⟨n, hz⟩ | ⟨r, hz⟩
      · rw [hz, copy_neg]; exact w.property
      · rw [hz, copy_topPt]; exact (show topPt n ∈ keep D by simpa only [← hz] using z.property)
      · rw [hz, copy_ord]; exact hchild w.property hp r⟩
    have hφ : Continuous φ := ((continuous_copy w.val).comp continuous_subtypeVal).subtype_mk _
    have h0 : φ ⟨neg, neg_mem_keep D⟩ = w := Subtype.ext (copy_neg _)
    have h := mem_freeU_of_isClopen (D := D) hD (hV.preimage hφ)
      (show φ ⟨neg, neg_mem_keep D⟩ ∈ V by rwa [h0])
    refine mem_of_superset h ?_
    rintro n ⟨hn, hv⟩
    exact ⟨hn, (show φ ⟨topPt n, hn⟩ = ⟨apex n, hn⟩ from Subtype.ext (copy_topPt _ _)) ▸ hv⟩
  apply preconnectedSpace_iff_clopen.mpr
  intro V hV
  by_contra! hn
  obtain ⟨x, hx, px⟩ := touches hf hV.isOpen hn.1
  obtain ⟨y, hy, py⟩ := touches hf hV.compl.isOpen (Set.nonempty_compl.mpr hn.2)
  obtain ⟨n, ⟨_, h⟩, ⟨_, h'⟩⟩ := freeU.nonempty_of_mem
    (freeU.inter_mem (visit hV x hx px) (visit hV.compl y hy py))
  exact h' h

private def valid : T → Prop
  | base z => z ∈ ErdosRim.rim
  | apex _ => True
  | child w _ => w ∈ parents

private theorem valid_copy {w : T} (hw : w ∈ parents) (hv : valid w)
    (z : SeqBridge.Space) : valid (copy w z) := by
  rcases bridge_cases z with rfl | ⟨n, rfl⟩ | ⟨r, rfl⟩
  · rwa [copy_neg]
  · rw [copy_topPt]; trivial
  · rw [copy_ord]; exact hw

private theorem valid_forest {x : T} (hx : x ∈ forest) : valid x := by
  obtain ⟨w, hw, z, rfl⟩ := mem_iUnion₂.mp hx
  refine valid_copy hw ?_ z
  clear hx
  obtain ⟨⟨a, l⟩, rfl⟩ := hw
  change valid (l.foldl (fun w n ↦ copy w (denseSeq SeqBridge.Space n)) (gen a))
  induction l using List.reverseRecOn with
  | nil =>
    cases a with
    | inl b => exact b.property
    | inr n => trivial
  | append_singleton l n ih =>
    rw [List.foldl_append]
    exact valid_copy ⟨(a, l), rfl⟩ ih _

private theorem on_base (z : ErdosRim.Space) : base z ∈ forest ↔ z ∈ ErdosRim.rim :=
  ⟨fun h ↦ valid_forest h, fun h ↦ sub (init (.inl ⟨z, h⟩))⟩

private theorem closed_forest : IsClosed forest := by
  refine SeqBridgeTree.isClosed_iff.mpr ⟨?_, fun w ↦ ?_⟩
  · rw [show base ⁻¹' forest = ErdosRim.rim from Set.ext on_base]
    exact ErdosRim.isClosed_rim
  · by_cases hw : w ∈ parents
    · rw [eq_univ_of_forall (show ∀ z, z ∈ copy w ⁻¹' forest from included hw)]
      exact isClosed_univ
    apply isClosed_of_subset_ports
    intro z hz
    rcases bridge_cases z with rfl | ⟨n, rfl⟩ | ⟨r, rfl⟩
    · exact mem_insert _ _
    · exact mem_insert_of_mem _ (mem_range_self n)
    · rw [mem_preimage, copy_ord] at hz
      exact (hw (valid_forest hz)).elim

/-- Attach `ErdosRim.Space` along its countable rim. -/
def carrier : Set T := forest ∪ range base

/-- The Baire thin sequentially discrete rim tree (Row `8033`). -/
abbrev Space := ↥carrier

private def foot (z : ErdosRim.Space) : Space := ⟨base z, Or.inr (mem_range_self z)⟩
private theorem cont_foot : Continuous foot := continuous_base.subtype_mk _

private theorem meets {V : Set Space} (hv : IsClopen V) (hn : V.Nonempty) :
    ∃ x ∈ V, x.val ∈ forest := by
  obtain ⟨⟨x, hx⟩, h⟩ := hn
  rcases hx with hx | ⟨z, rfl⟩
  · exact ⟨_, h, hx⟩
  obtain ⟨y, hy, hr⟩ := ErdosRim.clopen_hits_rim (hv.preimage cont_foot) ⟨z, h⟩
  exact ⟨foot y, hy, (on_base y).mpr hr⟩

instance : Nonempty Space := ⟨⟨apex 0, Or.inl (sub (init (.inr 0)))⟩⟩
instance : Nontrivial Space :=
  ⟨⟨apex 0, Or.inl (sub (init (.inr 0)))⟩, ⟨apex 1, Or.inl (sub (init (.inr 1)))⟩,
    fun h ↦ by have := congrArg Subtype.val h; cases this⟩

instance : T1Space Space := inferInstanceAs (T1Space ↥carrier)

instance : RegularSpace Space := by
  have : NormalSpace T := SeqBridgeTree.normalSpace
  infer_instance

instance : LindelofSpace Space :=
  isLindelof_iff_lindelofSpace.mp
    ((count.isLindelof_biUnion fun w _ ↦ isLindelof_range (continuous_copy w)).union
      (isLindelof_range continuous_base))

instance : SeparableSpace Space := by
  let D := range (denseSeq ErdosRim.Space)
  have h : Dense D := denseRange_denseSeq _
  refine separableSpace_coe_of_subset_closure
    (count.union ((countable_range (denseSeq ErdosRim.Space)).image (base (B := ErdosRim.Space))))
    (union_subset_union sub (image_subset_range _ _)) ?_
  rw [closure_union]
  refine union_subset_union approx ?_
  rintro _ ⟨z, rfl⟩
  exact image_closure_subset_closure_image continuous_base (mem_image_of_mem _ (h z))

instance : ParacompactSpace Space := paracompactSpace_of_regularSpace_of_lindelofSpace
instance : NormalSpace Space := normalSpace_of_paracompactSpace_of_t2Space

instance : SequentiallyDiscreteSpace Space := by
  have : SequentiallyDiscreteSpace T := SeqBridgeTree.sequentiallyDiscreteSpace
  exact sequentiallyDiscreteSpace_of_isEmbedding IsEmbedding.subtypeVal

instance : BiconnectedSpace Space := by
  have : BiconnectedSpace T := SeqBridgeTree.biconnectedSpace
  apply biconnectedSpace_of_isPreconnected
  rw [isPreconnected_iff_preconnectedSpace, preconnectedSpace_iff_clopen]
  intro V hV
  by_contra! hn
  obtain ⟨x, hx, px⟩ := meets hV hn.1
  obtain ⟨y, hy, py⟩ := meets hV.compl (Set.nonempty_compl.mpr hn.2)
  have h : IsPreconnected forest := by simpa using connected finite_empty (by simp)
  have : PreconnectedSpace forest := isPreconnected_iff_preconnectedSpace.mp h
  let f : ↥forest → Space := Set.inclusion subset_union_left
  have hf : Continuous f := continuous_subtypeVal.subtype_mk _
  rcases isClopen_iff.mp (hV.preimage hf) with he | he
  · exact (show ⟨x.val, px⟩ ∉ f ⁻¹' V by rw [he]; simp) hx
  · exact hy (show ⟨y.val, py⟩ ∈ f ⁻¹' V by rw [he]; simp only [mem_univ])

theorem not_hasDispersionPoint : ¬ HasDispersionPoint Space := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  let S := forest \ ancestors p.val
  have hc : IsPreconnected S := connected (finite_ancestors _) parent_mem_ancestors_of_child
  have hsub : S ⊆ carrier := sdiff_subset.trans subset_union_left
  have he : IsPreconnected (Subtype.val ⁻¹' S : Set Space) :=
    IsInducing.subtypeVal.isPreconnected_image.mp (by
      rwa [Subtype.image_preimage_val, inter_eq_right.mpr hsub])
  have hs := hp (Subtype.val ⁻¹' S) (fun x hx hxp ↦
    hx.2 ((show x = p from hxp).symm ▸ self_mem_ancestors p.val)) he
  have hf := (finite_ancestors p.val).preimage apex_injective.injOn
  have hi := Set.infinite_univ.sdiff hf
  obtain ⟨n, hn⟩ := hi.nonempty
  obtain ⟨m, hm, hmn⟩ := (hi.sdiff (finite_singleton n)).nonempty
  let a (j : ℕ) : Space := ⟨apex j, Or.inl (sub (init (.inr j)))⟩
  exact hmn (apex_injective (congrArg Subtype.val
    (hs (show a m ∈ Subtype.val ⁻¹' S from ⟨sub (init (.inr m)), hm.2⟩)
      (show a n ∈ Subtype.val ⁻¹' S from ⟨sub (init (.inr n)), hn.2⟩))))

instance : HasCountableDispersionSet Space := by
  have : HasCountableDispersionSet T := SeqBridgeTree.hasCountableDispersionSet
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := T)
  refine ⟨Subtype.val ⁻¹' D, hd.preimage Subtype.val_injective, fun t hsub hc x hx y hy ↦ ?_⟩
  exact Subtype.ext (ht _ (image_subset_iff.mpr hsub)
    (hc.image Subtype.val continuous_subtypeVal.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

private def embedBridge (z : SeqBridge.Space) : Space :=
  ⟨copy (base (.inr 0)) z, Or.inl (included (init (.inl ⟨.inr 0, ⟨0, rfl⟩⟩)) z)⟩

private theorem isClosedEmbedding_embedBridge : IsClosedEmbedding embedBridge :=
  IsClosedEmbedding.of_comp (f := embedBridge) (g := Subtype.val) IsEmbedding.subtypeVal
    (isClosedEmbedding_copy_base (ErdosRim.Space.inr 0))

theorem containsBetaNat : ContainsBetaNat Space := by
  have hcomp : IsClosedEmbedding (embedBridge ∘ SeqBridge.slice 0) :=
    isClosedEmbedding_embedBridge.comp (SeqBridge.isClosedEmbedding_slice 0)
  obtain ⟨e, he⟩ := ErdosNormSplit.Space.containsBetaNat.out
  exact ⟨⟨_, hcomp.isEmbedding.comp he⟩⟩

theorem card_le : #Space ≤ 2 ^ 𝔠 := by
  let g : (parents × SeqBridge.Space) ⊕ ErdosRim.Space → Space
    | .inl p => ⟨copy p.1.val p.2, Or.inl (included p.1.property p.2)⟩
    | .inr z => foot z
  have h1 : #Space ≤ #((parents × SeqBridge.Space) ⊕ ErdosRim.Space) := by
    refine mk_le_of_surjective (f := g) fun ⟨x, hx⟩ ↦ ?_
    rcases hx with hf | ⟨z, rfl⟩
    · obtain ⟨w, hw, z, rfl⟩ := mem_iUnion₂.mp hf
      exact ⟨Sum.inl (⟨w, hw⟩, z), rfl⟩
    · exact ⟨Sum.inr z, rfl⟩
  rw [mk_sum, lift_uzero, lift_uzero] at h1
  have hcnt : #parents ≤ ℵ₀ := mk_le_aleph0_iff.mpr (Set.countable_coe_iff.mpr count)
  have hinf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 := aleph0_le_continuum.trans (cantor 𝔠).le
  have hfor : #(parents × SeqBridge.Space) ≤ 2 ^ 𝔠 := by
    rw [mk_prod, lift_uzero, lift_uzero]
    exact (mul_le_mul' (hcnt.trans hinf) SeqBridge.card_le).trans_eq (mul_eq_self hinf)
  have hrim : #ErdosRim.Space ≤ 2 ^ 𝔠 := by
    have hsurj : #ErdosRim.Space ≤ #(ErdosRim.E ⊕ ℕ) :=
      mk_le_of_surjective (f := fun s : ErdosRim.E ⊕ ℕ ↦ Sum.elim .inl .inr s) fun x ↦ by
        cases x with
        | inl y => exact ⟨Sum.inl y, rfl⟩
        | inr n => exact ⟨Sum.inr n, rfl⟩
    refine hsurj.trans ?_
    rw [mk_sum, lift_uzero, lift_uzero, mk_nat]
    exact (add_le_add ErdosSplit.CompleteErdos.card_le hinf).trans_eq (add_eq_self hinf)
  exact h1.trans ((add_le_add hfor hrim).trans_eq (add_eq_self hinf))

/-- `ErdosRim.E` embeds openly into `SeqThinBaire`, making `SeqThinBaire` second category. -/
theorem secondCategory : ¬ IsMeagre (Set.univ : Set Space) := by
  let g : ErdosRim.E → Space := fun y ↦ foot (.inl y)
  have hg_emb : IsEmbedding g :=
    (IsEmbedding.of_comp cont_foot continuous_subtypeVal isClosedEmbedding_base.isEmbedding).comp
      ErdosRim.isOpenEmbedding_inl.isEmbedding
  have hg_range : range g = Subtype.val ⁻¹' forestᶜ := by
    ext ⟨x, hx⟩
    constructor
    · rintro ⟨y, hy⟩
      have hx' : x = base (.inl y) := (congrArg Subtype.val hy).symm
      change x ∉ forest
      rw [hx', on_base]
      rintro ⟨n, hn⟩; cases hn
    · intro hnot
      rcases hx with hf | ⟨z, rfl⟩
      · exact (hnot hf).elim
      · cases z with
        | inl y => exact ⟨y, rfl⟩
        | inr n => exact (hnot ((on_base (.inr n)).mpr ⟨n, rfl⟩)).elim
  have hg_open : IsOpenEmbedding g :=
    ⟨hg_emb, hg_range ▸ closed_forest.isOpen_compl.preimage continuous_subtypeVal⟩
  intro hm
  have hmE : IsMeagre (Set.univ : Set ErdosRim.E) := by
    simpa only [preimage_univ] using hm.preimage_of_isOpenMap hg_open.continuous hg_open.isOpenMap
  exact not_isMeagre_univ_of_baireSpace hmE

end ThinBaire

/-! ### 3. Shared-port products over `SeqBridgeTree` subspaces -/

namespace SeqPort

variable {B : Type} [TopologicalSpace B] (C : Set (SeqBridgeTree B))

/-- The global apexes retained inside `C`. -/
def ports : Set C := Subtype.val ⁻¹' range apex

omit [TopologicalSpace B] in
theorem count : (ports C).Countable :=
  (countable_range _).preimage Subtype.val_injective

theorem closed : ∀ s ⊆ ports C, IsClosed s := by
  intro s hs
  let D := apex ⁻¹' (Subtype.val '' s)
  have he : s = Subtype.val ⁻¹' (apex '' D) := by
    ext z; constructor
    · intro hz
      obtain ⟨n, hn⟩ := hs hz
      exact ⟨n, show apex n ∈ Subtype.val '' s from ⟨z, hz, hn.symm⟩, hn⟩
    · rintro ⟨n, ⟨w, hw, he⟩, hn⟩
      exact Subtype.ext (he.trans hn) ▸ hw
  rw [he]
  exact (isClosed_apex_image D).preimage continuous_subtypeVal

theorem large [TotallyDisconnectedSpace B] {s : Set C} (hc : IsPreconnected s)
    (hn : ¬ s.Subsingleton) : {n | apex n ∈ Subtype.val '' s} ∈ freeU := by
  by_contra h
  have hd := SeqBridgeTree.isTotallyDisconnected_compl_apex (B := B)
    ((Ultrafilter.mem_or_compl_mem freeU _).resolve_left h)
  have hs : Subtype.val '' s ⊆ (apex '' {n | apex n ∈ Subtype.val '' s}ᶜ)ᶜ := by
    rintro _ hz ⟨n, hn, rfl⟩; exact hn hz
  apply hn
  intro x hx y hy
  exact Subtype.ext (hd _ hs (hc.image _ continuous_subtypeVal.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

theorem meet [TotallyDisconnectedSpace B] (s t : Set C) (hs : IsPreconnected s)
    (ht : IsPreconnected t) (sn : ¬ s.Subsingleton) (tn : ¬ t.Subsingleton) :
    (s ∩ t ∩ ports C).Nonempty := by
  obtain ⟨n, ⟨z, hz, he⟩, w, hw, hf⟩ :=
    freeU.nonempty_of_mem (freeU.inter_mem (large C hs sn) (large C ht tn))
  exact ⟨z, ⟨hz, by rwa [show z = w from Subtype.ext (he.trans hf.symm)]⟩, n, he.symm⟩

/-- Cardinality of a subspace containing `βℕ` guarantees non-port points exist. -/
theorem outside [ContainsBetaNat C] : (ports C)ᶜ.Nonempty := by
  by_contra! hh
  have hcnt : Countable C := by
    have he : ports C = Set.univ := eq_univ_of_forall fun x ↦ by
      by_contra hn; exact Set.notMem_empty x (hh ▸ (show x ∈ (ports C)ᶜ from hn))
    exact countable_univ_iff.mp (he ▸ count C)
  have hle : #C ≤ 𝔠 := (mk_le_aleph0_iff.mpr hcnt).trans aleph0_le_continuum
  exact CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum hle

theorem bic [TotallyDisconnectedSpace B] {X : Type*} [TopologicalSpace X] [Nonempty X]
    [TotallyDisconnectedSpace X] [T1Space C] [PreconnectedSpace C] [Nontrivial C] :
    BiconnectedSpace (PortProduct.Space (ports C) X) := by
  refine PortProduct.bic _ X (closed C) ?_ (meet C)
  obtain ⟨z, _, hp⟩ := meet C _ _ isPreconnected_univ isPreconnected_univ
    nontrivial_univ.not_subsingleton nontrivial_univ.not_subsingleton
  exact ⟨z, hp⟩

theorem disp [TotallyDisconnectedSpace B] {X : Type*} [TopologicalSpace X] [Nonempty X]
    [TotallyDisconnectedSpace X] [T1Space C] :
    HasCountableDispersionSet (PortProduct.Space (ports C) X) := by
  apply PortProduct.cds _ X (closed C) (count C)
  intro s hs hc
  by_contra hn
  obtain ⟨z, ⟨hz, _⟩, hp⟩ := meet C s s hc hc hn hn
  exact hs hz hp

/-- Sequential discreteness lifts to shared-port products. -/
theorem seqDiscrete {X : Type*} [TopologicalSpace X] [Nonempty X] [T1Space C]
    [SequentiallyDiscreteSpace C] [SequentiallyDiscreteSpace X] :
    SequentiallyDiscreteSpace (PortProduct.Space (ports C) X) := by
  refine ⟨fun u z hconv ↦ ?_⟩
  have hproj : Tendsto (fun n ↦ PortProduct.proj (ports C) X (u n)) atTop
      (𝓝 (PortProduct.proj (ports C) X z)) :=
    ((PortProduct.cont_proj (ports C) X).tendsto z).comp hconv
  have hev_p := SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ hproj
  by_cases hz : PortProduct.proj (ports C) X z ∈ ports C
  · exact hev_p.mono fun n hn ↦ PortProduct.one (ports C) X _ hz hn rfl
  · obtain ⟨N, hN⟩ := eventually_atTop.mp hev_p
    have hlbl := PortProduct.label (ports C) X (closed C) hz
    obtain ⟨⟨y₀, x₀⟩, rfl⟩ := PortProduct.surj (ports C) X z
    simp only [PortProduct.proj_glue] at hz hN hlbl
    have hval : ∀ k, ∃ x : X, u (N + k) = PortProduct.copy (ports C) X x y₀ := fun k ↦ by
      obtain ⟨⟨w, x⟩, hw⟩ := PortProduct.surj (ports C) X (u (N + k))
      have hwy : w = y₀ := by
        have := hN (N + k) (Nat.le_add_right _ _)
        rwa [← hw, PortProduct.proj_glue] at this
      subst hwy
      exact ⟨x, hw.symm⟩
    choose xv hxv using hval
    have hxv_conv : Tendsto xv atTop (𝓝 x₀) := by
      refine hlbl.isEmbedding.isInducing.tendsto_nhds_iff.mpr ?_
      have hfun : (fun x ↦ PortProduct.copy (ports C) X x y₀) ∘ xv =
          fun k ↦ u (k + N) := funext fun k ↦ by rw [Nat.add_comm]; exact (hxv k).symm
      rw [hfun]
      exact hconv.comp (tendsto_add_atTop_nat N)
    obtain ⟨M, hM⟩ := eventually_atTop.mp
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto xv x₀ hxv_conv)
    refine eventually_atTop.mpr ⟨N + M, fun n hn ↦ ?_⟩
    have h1 := hxv (n - N)
    rw [Nat.add_sub_cancel' (by omega)] at h1
    rw [h1, hM (n - N) (by omega)]; rfl

theorem containsBetaNat_prod {X : Type*} [TopologicalSpace X] [Nonempty X] [T1Space X]
    [ContainsBetaNat C] : ContainsBetaNat (PortProduct.Space (ports C) X) := by
  have he := PortProduct.section_closed (ports C) X (closed C) (Classical.arbitrary X)
  obtain ⟨e, he'⟩ := ContainsBetaNat.out (X := C)
  exact ⟨⟨_, he.isEmbedding.comp he'⟩⟩

theorem off {X : Type*} [TopologicalSpace X] :
    IsOpenEmbedding (PortProduct.glue (ports C) X ∘
      (Subtype.val : ↥((ports C)ᶜ ×ˢ (Set.univ : Set X)) → C × X)) := by
  refine .of_continuous_injective_isOpenMap
    ((PortProduct.cont _ X).comp continuous_subtypeVal)
    (fun a b e ↦ Subtype.ext (PortProduct.inj _ X (a := a.val) (b := b.val) a.property.1 e)) ?_
  intro s hs
  rw [image_comp]
  change IsOpen (PortProduct.glue (ports C) X ⁻¹' (PortProduct.glue (ports C) X ''
    (Subtype.val '' s)))
  rw [show PortProduct.glue (ports C) X ⁻¹' (PortProduct.glue (ports C) X ''
      (Subtype.val '' s)) = Subtype.val '' s from by
    refine Subset.antisymm ?_ (subset_preimage_image _ _)
    rintro z ⟨_, ⟨w, hw, rfl⟩, he⟩
    exact ⟨w, hw, PortProduct.inj _ X w.property.1 he⟩]
  exact ((closed C _ Subset.rfl).isOpen_compl.prod isOpen_univ).isOpenMap_subtypeVal _ hs

/-- The countable chain condition. -/
abbrev CCC (Y : Type*) [TopologicalSpace Y] :=
  ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable

private theorem ccc_prod_of_separable_left {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [SeparableSpace A] (hB : CCC B) : CCC (A × B) := by
  intro S hSo hSdisj
  obtain ⟨D, hDcnt, hDdense⟩ := exists_countable_dense A
  have hsub : S ⊆ ⋃ d ∈ D, {s ∈ S | ((fun y : B ↦ (d, y)) ⁻¹' s).Nonempty} := fun s hs ↦ by
    obtain ⟨⟨a, b⟩, hab⟩ := (hSo s hs).2
    obtain ⟨U, V, hUo, hVo, haU, hbV, hUV⟩ := isOpen_prod_iff.mp (hSo s hs).1 a b hab
    obtain ⟨d, hdU, hdD⟩ := hDdense.inter_open_nonempty U hUo ⟨a, haU⟩
    exact mem_biUnion hdD ⟨hs, b, hUV ⟨hdU, hbV⟩⟩
  refine (hDcnt.biUnion fun d _ ↦ ?_).mono hsub
  exact countable_setOf_preimage_nonempty_of_ccc (continuous_const.prodMk continuous_id) hB
    (fun s hs ↦ (hSo s hs).1) hSdisj

theorem ccc_iff {X : Type*} [TopologicalSpace X] [Nonempty X] [SeparableSpace C]
    [ContainsBetaNat C] : CCC (PortProduct.Space (ports C) X) ↔ CCC X := by
  constructor
  · intro hc
    obtain ⟨z, hz⟩ := outside C
    exact ccc_of_continuous_surjective (continuous_snd.comp continuous_subtypeVal)
      (fun x ↦ ⟨⟨(z, x), hz, trivial⟩, rfl⟩) (ccc_of_isOpenEmbedding (off C) hc)
  · exact fun hc ↦ ccc_of_continuous_surjective (PortProduct.cont _ X)
      (PortProduct.surj _ X) (ccc_prod_of_separable_left hc)

theorem sep_iff {X : Type*} [TopologicalSpace X] [Nonempty X] [SeparableSpace C]
    [ContainsBetaNat C] : SeparableSpace (PortProduct.Space (ports C) X) ↔ SeparableSpace X := by
  constructor
  · intro hc
    obtain ⟨z, hz⟩ := outside C
    have := (off C (X := X)).separableSpace
    let f : ↥((ports C)ᶜ ×ˢ (Set.univ : Set X)) → X := Prod.snd ∘ Subtype.val
    have hf : Function.Surjective f := fun x ↦ ⟨⟨(z, x), hz, trivial⟩, rfl⟩
    exact hf.denseRange.separableSpace (continuous_snd.comp continuous_subtypeVal)
  · exact fun _ ↦ (PortProduct.surj (ports C) X).denseRange.separableSpace (PortProduct.cont _ X)

theorem second {X : Type*} [TopologicalSpace X] [T1Space C] [PreconnectedSpace C] [Nontrivial C]
    (hi : ∃ x : X, IsOpen ({x} : Set X)) (hm : ¬ IsMeagre (Set.univ : Set C)) :
    ¬ IsMeagre (Set.univ : Set (PortProduct.Space (ports C) X)) := by
  apply PortProduct.second _ X (closed C _ Subset.rfl) _ hi
  have hn : IsNowhereDense (ports C) := by
    rw [(closed C _ Subset.rfl).isNowhereDense_iff]
    apply eq_empty_of_forall_notMem
    intro y hy
    have he : ({y} : Set C) = interior (ports C) \ (ports C \ {y}) := by
      ext z; constructor
      · rintro rfl; exact ⟨hy, fun a ↦ a.2 rfl⟩
      · exact fun a ↦ by_contra fun hh ↦ a.2 ⟨interior_subset a.1, hh⟩
    have ho : IsOpen ({y} : Set C) := he.symm ▸ isOpen_interior.sdiff (closed C _ sdiff_subset)
    have hu := (isClopen_iff.mp ⟨isClosed_singleton, ho⟩).resolve_left
      (singleton_nonempty y).ne_empty
    exact nontrivial_univ.not_subset_singleton (subset_of_eq hu.symm)
  intro ha
  exact hm (by simpa only [sup_compl_eq_top, top_eq_univ] using hn.isMeagre.union ha)

theorem lindelof_of_prod {X : Type*} [TopologicalSpace X] [Nonempty X]
    [LindelofSpace (C × X)] : LindelofSpace (PortProduct.Space (ports C) X) := by
  have h := isLindelof_univ.image (PortProduct.cont (ports C) X)
  rw [image_univ, (PortProduct.surj _ X).range_eq] at h
  exact ⟨h⟩

theorem normal_of_prod {X : Type*} [TopologicalSpace X] [Nonempty X]
    [LindelofSpace (C × X)] [RegularSpace C] [RegularSpace X] :
    NormalSpace (PortProduct.Space (ports C) X) := by
  have : ParacompactSpace (C × X) := paracompactSpace_of_regularSpace_of_lindelofSpace
  have : NormalSpace (C × X) := normalSpace_of_paracompactSpace_of_regularSpace
  let f := PortProduct.glue (ports C) X
  have hf := PortProduct.cont (ports C) X
  have hc := PortProduct.closed (ports C) X (closed C)
  constructor
  intro s t hs ht hd
  obtain ⟨U, V, hu, hv, hsu, htv, hdis⟩ :=
    normal_separation (hs.preimage hf) (ht.preimage hf) (hd.preimage f)
  refine ⟨(f '' Uᶜ)ᶜ, (f '' Vᶜ)ᶜ, (hc _ hu.isClosed_compl).isOpen_compl,
    (hc _ hv.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
  · rintro _ h ⟨z, hz, rfl⟩; exact hz (hsu h)
  · rintro _ h ⟨z, hz, rfl⟩; exact hz (htv h)
  · rw [disjoint_left]
    intro z hz hw
    obtain ⟨w, rfl⟩ := PortProduct.surj (ports C) X z
    exact disjoint_left.mp hdis (show w ∈ U by by_contra h; exact hz ⟨w, h, rfl⟩)
      (show w ∈ V by by_contra h; exact hw ⟨w, h, rfl⟩)

omit [TopologicalSpace B] in
theorem card_le_two_to_c {X : Type} [Nonempty X] (hC : #C ≤ 2 ^ 𝔠) (hX : #X ≤ 2 ^ 𝔠) :
    #(PortProduct.Space (ports C) X) ≤ 2 ^ 𝔠 := by
  refine (mk_le_of_surjective (PortProduct.surj (ports C) X)).trans ?_
  rw [mk_prod, lift_uzero, lift_uzero]
  have hinf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 := aleph0_le_continuum.trans (cantor 𝔠).le
  exact (mul_le_mul' hC hX).trans_eq (mul_eq_self hinf)

theorem not_card_le_two_to_c {X : Type*} [ContainsBetaNat C] (hX : ¬ (#X ≤ 2 ^ 𝔠)) :
    ¬ (#(PortProduct.Space (ports C) X) ≤ 2 ^ 𝔠) := by
  intro hle
  obtain ⟨y, hy⟩ := outside C
  have hinj : Function.Injective (fun x : X ↦ PortProduct.copy (ports C) X x y) :=
    fun a b e ↦ congrArg Prod.snd (PortProduct.inj _ X (a := (y, a)) (b := (y, b)) hy e)
  exact hX ((mk_le_of_injective hinj).trans hle)

/-! ### 4. Discrete-label shared-port product (`T2`, `Paracompact`, `¬Lindelöf`) -/

theorem t2_discrete {κ : Type} [Nonempty κ] [T2Space C] :
    T2Space (PortProduct.Space (ports C) (DiscreteSpace κ)) := by
  let P := ports C
  let X := DiscreteSpace κ
  have hslice_open : ∀ x : X, IsOpen (PortProduct.copy P X x '' Pᶜ) := fun x ↦ by
    change IsOpen (PortProduct.glue P X ⁻¹' (PortProduct.copy P X x '' Pᶜ))
    have heq : PortProduct.glue P X ⁻¹' (PortProduct.copy P X x '' Pᶜ) = Pᶜ ×ˢ {x} := by
      ext ⟨y, x'⟩; constructor
      · rintro ⟨w, hw, he⟩
        have h1 := PortProduct.inj P X (a := (w, x)) (b := (y, x')) hw he
        cases h1; exact ⟨hw, rfl⟩
      · rintro ⟨hy, hx'⟩
        have : x' = x := hx'; subst this
        exact ⟨y, hy, rfl⟩
    rw [heq]
    exact (closed C _ Subset.rfl).isOpen_compl.prod (isOpen_discrete {x})
  refine ⟨fun a b hab ↦ ?_⟩
  by_cases hproj : PortProduct.proj P X a = PortProduct.proj P X b
  · obtain ⟨⟨y₁, x₁⟩, rfl⟩ := PortProduct.surj P X a
    obtain ⟨⟨y₂, x₂⟩, rfl⟩ := PortProduct.surj P X b
    simp only [PortProduct.proj_glue] at hproj
    subst hproj
    have hy : y₁ ∉ P := fun hyP ↦
      hab ((PortProduct.shared P X hyP x₁).trans (PortProduct.shared P X hyP x₂).symm)
    have hne : x₁ ≠ x₂ := fun h ↦ hab (by subst h; rfl)
    refine ⟨PortProduct.copy P X x₁ '' Pᶜ, PortProduct.copy P X x₂ '' Pᶜ,
      hslice_open x₁, hslice_open x₂, ⟨y₁, hy, rfl⟩, ⟨y₁, hy, rfl⟩, ?_⟩
    rw [disjoint_left]
    rintro _ ⟨w₁, hw₁, rfl⟩ ⟨w₂, hw₂, he⟩
    exact hne (congrArg Prod.snd (PortProduct.inj P X (a := (w₁, x₁)) (b := (w₂, x₂)) hw₁ he.symm))
  · obtain ⟨U, V, hUo, hVo, haU, hbV, hdisj⟩ := t2_separation hproj
    exact ⟨PortProduct.proj P X ⁻¹' U, PortProduct.proj P X ⁻¹' V,
      hUo.preimage (PortProduct.cont_proj P X), hVo.preimage (PortProduct.cont_proj P X),
      haU, hbV, hdisj.preimage _⟩

theorem paracompact_discrete {κ : Type} [Nonempty κ] [ParacompactSpace C] [T2Space C] :
    ParacompactSpace (PortProduct.Space (ports C) (DiscreteSpace κ)) := by
  classical
  let P := ports C
  let X := DiscreteSpace κ
  have hP_cl : IsClosed P := closed C _ Subset.rfl
  have : NormalSpace C := normalSpace_of_paracompactSpace_of_t2Space
  -- Step 1: Locally finite open expansion `H_p` isolating each port `p : P` in `C`
  let W₀ : Option P → Set C
    | none => Pᶜ
    | some p => (P \ {p.val})ᶜ
  have hW₀_open : ∀ a, IsOpen (W₀ a) := by
    rintro (_ | p)
    · exact hP_cl.isOpen_compl
    · exact (closed C _ sdiff_subset).isOpen_compl
  have hW₀_cov : ⋃ a, W₀ a = Set.univ := by
    ext y; simp only [mem_iUnion, mem_univ, iff_true]
    by_cases hy : y ∈ P
    · exact ⟨some ⟨y, hy⟩, fun h ↦ h.2 rfl⟩
    · exact ⟨none, hy⟩
  obtain ⟨β, H, hHo, hHcov, hHlf, hHref⟩ :=
    ParacompactSpace.locallyFinite_refinement (Option P) W₀ hW₀_open hW₀_cov
  have hpick : ∀ p : P, ∃ b : β, p.val ∈ H b := fun p ↦
    mem_iUnion.mp (hHcov ▸ mem_univ p.val)
  choose bp hbp using hpick
  have hbp_inj : Function.Injective bp := fun p₁ p₂ heq ↦ by
    obtain ⟨a, ha⟩ := hHref (bp p₁)
    cases a with
    | none => exact (ha (hbp p₁) p₁.property).elim
    | some q =>
      have h1 : p₁.val = q.val := by
        by_contra hne; exact ha (hbp p₁) ⟨p₁.property, hne⟩
      have h2 : p₂.val = q.val := by
        by_contra hne; exact ha (heq ▸ hbp p₂) ⟨p₂.property, hne⟩
      exact Subtype.ext (h1.trans h2.symm)
  -- Helper: open slice for each `x : X`
  have hslice_open : ∀ x : X, ∀ G : Set C, IsOpen G → G ⊆ Pᶜ →
      IsOpen (PortProduct.copy P X x '' G) := fun x G hGo hGsub ↦ by
    change IsOpen (PortProduct.glue P X ⁻¹' (PortProduct.copy P X x '' G))
    have heq : PortProduct.glue P X ⁻¹' (PortProduct.copy P X x '' G) = G ×ˢ {x} := by
      ext ⟨y, x'⟩; constructor
      · rintro ⟨w, hw, he⟩
        have h1 := PortProduct.inj P X (a := (w, x)) (b := (y, x')) (hGsub hw) he
        cases h1; exact ⟨hw, rfl⟩
      · rintro ⟨hy, hx'⟩
        have : x' = x := hx'; subst this
        exact ⟨y, hy, rfl⟩
    rw [heq]; exact hGo.prod (isOpen_discrete {x})
  constructor
  intro ι U hUo hUcov
  -- Step 2: Cover all ports by locally finite `O_p = U (ip p) ∩ proj⁻¹ (H (bp p))`
  have hip_ex : ∀ p : P, ∃ i : ι, (Sum.inl p : PortProduct.Space P X) ∈ U i := fun p ↦
    mem_iUnion.mp (hUcov ▸ mem_univ _)
  choose ip hip using hip_ex
  let O_port : P → Set (PortProduct.Space P X) :=
    fun p ↦ U (ip p) ∩ PortProduct.proj P X ⁻¹' H (bp p)
  have hOp_open : ∀ p, IsOpen (O_port p) := fun p ↦
    (hUo (ip p)).inter ((hHo (bp p)).preimage (PortProduct.cont_proj P X))
  have hOp_lf : LocallyFinite O_port := fun z ↦ by
    obtain ⟨G, hGnhds, hGfin⟩ := hHlf (PortProduct.proj P X z)
    refine ⟨PortProduct.proj P X ⁻¹' G,
      (PortProduct.cont_proj P X).continuousAt.preimage_mem_nhds hGnhds, ?_⟩
    refine (hGfin.preimage hbp_inj.injOn).subset fun p ⟨w, hwO, hwG⟩ ↦ ?_
    exact ⟨PortProduct.proj P X w, hwO.2, hwG⟩
  let O : Set (PortProduct.Space P X) := ⋃ p : P, O_port p
  have hO_open : IsOpen O := isOpen_iUnion hOp_open
  have hP_in_O : ∀ p : P, (Sum.inl p : PortProduct.Space P X) ∈ O := fun p ↦
    mem_iUnion.mpr ⟨p, hip p, hbp p⟩
  -- Step 3: For each `x : X`, shrink `copy x ⁻¹' O` around `P` to open `W_x` with
  -- `closure W_x ⊆ copy x ⁻¹' O`
  have hWx_ex : ∀ x : X, ∃ W : Set C, IsOpen W ∧ P ⊆ W ∧
      closure W ⊆ PortProduct.copy P X x ⁻¹' O := fun x ↦ by
    have hpre_open : IsOpen (PortProduct.copy P X x ⁻¹' O) :=
      hO_open.preimage (PortProduct.cont_copy P X x)
    have hdisj : Disjoint P (PortProduct.copy P X x ⁻¹' O)ᶜ := by
      rw [disjoint_compl_right_iff_subset]
      intro y hy
      change PortProduct.copy P X x y ∈ O
      rw [PortProduct.shared P X hy x]
      exact hP_in_O ⟨y, hy⟩
    obtain ⟨W₁, W₂, hW₁o, hW₂o, hPW₁, hcW₂, hdisjW⟩ :=
      normal_separation hP_cl hpre_open.isClosed_compl hdisj
    refine ⟨W₁, hW₁o, hPW₁, ?_⟩
    exact (closure_minimal hdisjW.subset_compl_right hW₂o.isClosed_compl).trans
      (compl_subset_comm.mp hcW₂)
  choose Wx hWxo hPWx hWxcl using hWx_ex
  let Wall : Set (PortProduct.Space P X) :=
    range Sum.inl ∪ ⋃ x : X, PortProduct.copy P X x '' (Wx x \ P)
  have hWall_open : IsOpen Wall := by
    change IsOpen (PortProduct.glue P X ⁻¹' Wall)
    have heq : PortProduct.glue P X ⁻¹' Wall = ⋃ x : X, Wx x ×ˢ {x} := by
      ext ⟨y, x⟩; constructor
      · rintro (⟨p, hp⟩ | hmem)
        · have hyP : y ∈ P := by
            have := congrArg (PortProduct.proj P X) hp
            simp only [PortProduct.proj_glue] at this
            exact this ▸ p.property
          exact mem_iUnion.mpr ⟨x, hPWx x hyP, rfl⟩
        · obtain ⟨x', w, ⟨hwW, hwP⟩, he⟩ := mem_iUnion.mp hmem
          have h1 := PortProduct.inj P X (a := (w, x')) (b := (y, x)) hwP he
          cases h1; exact mem_iUnion.mpr ⟨x, hwW, rfl⟩
      · intro hmem
        obtain ⟨x', hyW, hx'⟩ := mem_iUnion.mp hmem
        have : x = x' := hx'; subst this
        by_cases hyP : y ∈ P
        · exact Or.inl ⟨⟨y, hyP⟩, (PortProduct.shared P X hyP x).symm⟩
        · exact Or.inr (mem_iUnion.mpr ⟨x, y, ⟨hyW, hyP⟩, rfl⟩)
    rw [heq]; exact isOpen_iUnion fun x ↦ (hWxo x).prod (isOpen_discrete {x})
  -- Step 4: Locally finite open refinement on each slice `x` avoiding `closure (Wx x)`
  have hSliceRef : ∀ x : X, ∃ (γ : Type) (V : γ → Set C),
      (∀ j, IsOpen (V j)) ∧ (∀ j, V j ⊆ (closure (Wx x))ᶜ) ∧
      ((PortProduct.copy P X x ⁻¹' O)ᶜ ⊆ ⋃ j, V j) ∧
      LocallyFinite V ∧ ∀ j, ∃ i : ι, PortProduct.copy P X x '' V j ⊆ U i := fun x ↦ by
    let Ux : Option ι → Set C
      | none => PortProduct.copy P X x ⁻¹' O
      | some i => (PortProduct.copy P X x ⁻¹' U i) ∩ (closure (Wx x))ᶜ
    have hUxo : ∀ a, IsOpen (Ux a) := by
      rintro (_ | i)
      · exact hO_open.preimage (PortProduct.cont_copy P X x)
      · exact ((hUo i).preimage (PortProduct.cont_copy P X x)).inter isClosed_closure.isOpen_compl
    have hUxcov : ⋃ a, Ux a = Set.univ := by
      ext y; simp only [mem_iUnion, mem_univ, iff_true]
      by_cases hyO : PortProduct.copy P X x y ∈ O
      · exact ⟨none, hyO⟩
      · obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov ▸ mem_univ (PortProduct.copy P X x y))
        exact ⟨some i, hi, fun hcl ↦ hyO (hWxcl x hcl)⟩
    obtain ⟨γ₀, V₀, hV₀o, hV₀cov, hV₀lf, hV₀ref⟩ :=
      ParacompactSpace.locallyFinite_refinement (Option ι) Ux hUxo hUxcov
    let γ := {j : γ₀ // ∃ i : ι, V₀ j ⊆ Ux (some i)}
    refine ⟨γ, fun j ↦ V₀ j.val, fun j ↦ hV₀o j.val, fun j ↦ ?_, fun y hy ↦ ?_,
      hV₀lf.comp_injective Subtype.val_injective, fun j ↦ ?_⟩
    · obtain ⟨i, hi⟩ := j.property; exact hi.trans inter_subset_right
    · obtain ⟨j₀, hj₀⟩ := mem_iUnion.mp (hV₀cov ▸ mem_univ y)
      obtain ⟨a, ha⟩ := hV₀ref j₀
      cases a with
      | none => exact (hy (ha hj₀)).elim
      | some i => exact mem_iUnion.mpr ⟨⟨j₀, i, ha⟩, hj₀⟩
    · obtain ⟨i, hi⟩ := j.property
      exact ⟨i, by rintro _ ⟨w, hw, rfl⟩; exact (hi hw).1⟩
  choose γ V hVo hVdisj hVcov hVlf hVref using hSliceRef
  -- Combine `O_port` (on `P`) and `copy x '' V x j` (on `Σ x, γ x`)
  let Tidx := P ⊕ (Σ x : X, γ x)
  let R : Tidx → Set (PortProduct.Space P X)
    | .inl p => O_port p
    | .inr ⟨x, j⟩ => PortProduct.copy P X x '' V x j
  have hVsubP : ∀ x j, V x j ⊆ Pᶜ := fun x j y hy hyP ↦
    hVdisj x j hy (subset_closure (hPWx x hyP))
  refine ⟨Tidx, R, ?_, ?_, ?_, ?_⟩
  · rintro (p | ⟨x, j⟩)
    · exact hOp_open p
    · exact hslice_open x (V x j) (hVo x j) (hVsubP x j)
  · ext z; simp only [mem_iUnion, mem_univ, iff_true]
    by_cases hzO : z ∈ O
    · obtain ⟨p, hp⟩ := mem_iUnion.mp hzO
      exact ⟨.inl p, hp⟩
    · obtain ⟨⟨y, x⟩, rfl⟩ := PortProduct.surj P X z
      obtain ⟨j, hj⟩ := mem_iUnion.mp (hVcov x hzO)
      exact ⟨.inr ⟨x, j⟩, y, hj, rfl⟩
  · intro z
    obtain ⟨G₁, hG₁nhds, hG₁fin⟩ := hOp_lf z
    by_cases hzP : PortProduct.proj P X z ∈ P
    · -- `z` is a port; `Wall` is completely disjoint from every `copy x '' V x j`
      have hzWall : z ∈ Wall := by
        obtain ⟨⟨y, x⟩, rfl⟩ := PortProduct.surj P X z
        simp only [PortProduct.proj_glue] at hzP
        exact Or.inl ⟨⟨y, hzP⟩, (PortProduct.shared P X hzP x).symm⟩
      refine ⟨G₁ ∩ Wall, inter_mem hG₁nhds (hWall_open.mem_nhds hzWall), ?_⟩
      refine (hG₁fin.image Sum.inl).subset ?_
      rintro (p | ⟨x, j⟩) ⟨w, hwR, hwG₁, hwWall⟩
      · exact ⟨p, ⟨w, hwR, hwG₁⟩, rfl⟩
      · obtain ⟨y, hyV, rfl⟩ := hwR
        rcases hwWall with ⟨p, hp⟩ | hmem
        · have hyP : y ∈ P := by
            have := congrArg (PortProduct.proj P X) hp
            simp only [PortProduct.proj_copy] at this
            exact this ▸ p.property
          exact (hVsubP x j hyV hyP).elim
        · obtain ⟨x', y', ⟨hy'W, hy'P⟩, he⟩ := mem_iUnion.mp hmem
          have h1 := PortProduct.inj P X (a := (y', x')) (b := (y, x)) hy'P he
          cases h1
          exact (hVdisj x j hyV (subset_closure hy'W)).elim
    · -- `z = copy x y` with `y ∉ P`; restrict to open slice `copy x '' Pᶜ`
      obtain ⟨⟨y, x⟩, rfl⟩ := PortProduct.surj P X z
      simp only [PortProduct.proj_glue] at hzP
      obtain ⟨G₂, hG₂nhds, hG₂fin⟩ := hVlf x y
      obtain ⟨G₂', hG₂'sub, hG₂'o, hyG₂'⟩ := mem_nhds_iff.mp hG₂nhds
      let S₂ : Set (PortProduct.Space P X) := PortProduct.copy P X x '' (G₂' ∩ Pᶜ)
      have hS₂o : IsOpen S₂ := hslice_open x (G₂' ∩ Pᶜ) (hG₂'o.inter hP_cl.isOpen_compl)
        inter_subset_right
      refine ⟨G₁ ∩ S₂, inter_mem hG₁nhds (hS₂o.mem_nhds ⟨y, ⟨hyG₂', hzP⟩, rfl⟩), ?_⟩
      refine ((hG₁fin.image Sum.inl).union
        (hG₂fin.image fun j ↦ (Sum.inr ⟨x, j⟩ : Tidx))).subset ?_
      rintro (p | ⟨x', j⟩) ⟨w, hwR, hwG₁, u, ⟨huG₂, huP⟩, rfl⟩
      · exact Or.inl ⟨p, ⟨_, hwR, hwG₁⟩, rfl⟩
      · obtain ⟨v, hvV, he⟩ := hwR
        have h1 := PortProduct.inj P X (a := (v, x')) (b := (u, x)) (hVsubP x' j hvV) he
        cases h1
        exact Or.inr ⟨j, ⟨u, hvV, hG₂'sub huG₂⟩, rfl⟩
  · rintro (p | ⟨x, j⟩)
    · exact ⟨ip p, inter_subset_left⟩
    · exact hVref x j

theorem not_lindelof_discrete {κ : Type} (hκ : ¬ Countable κ) [T1Space C] [ContainsBetaNat C] :
    ¬ LindelofSpace (PortProduct.Space (ports C) (DiscreteSpace κ)) := by
  intro hl
  obtain ⟨y, hy⟩ := outside C
  have hlbl := PortProduct.label (ports C) (DiscreteSpace κ) (closed C) hy
  have hlX : IsLindelof (Set.univ : Set (DiscreteSpace κ)) := by
    rw [hlbl.isEmbedding.isInducing.isLindelof_iff, image_univ]
    exact hlbl.isClosed_range.isLindelof
  obtain ⟨s, hs_cnt, hscov⟩ := hlX.elim_countable_subcover
    (fun a : κ ↦ ({⟨a⟩} : Set (DiscreteSpace κ))) (fun _ ↦ isOpen_discrete _)
    (fun ⟨a⟩ _ ↦ mem_iUnion.mpr ⟨a, rfl⟩)
  have hsub : (Set.univ : Set κ) ⊆ s := fun a _ ↦ by
    obtain ⟨b, hb, hmem⟩ := mem_iUnion₂.mp (hscov (mem_univ ⟨a⟩))
    have : a = b := congrArg DiscreteSpace.val (mem_singleton_iff.mp hmem)
    exact this ▸ hb
  exact hκ (countable_univ_iff.mp (hs_cnt.mono hsub))

end SeqPort

/-! ### 5. Helper lemmas for label spaces -/

private theorem lindelofSpace_prod_comm {A B : Type*} [TopologicalSpace A] [TopologicalSpace B]
    [LindelofSpace (B × A)] : LindelofSpace (A × B) :=
  ⟨by simpa only [image_univ, Homeomorph.range_coe] using
    isLindelof_univ.image (Homeomorph.prodComm B A).continuous⟩

private theorem isOpen_singleton_inl_unit (X : Type*) [TopologicalSpace X] :
    IsOpen ({Sum.inl ()} : Set (Unit ⊕ X)) := by
  rw [isOpen_sum_iff]
  refine ⟨isOpen_discrete _, ?_⟩
  convert isOpen_empty
  ext x; simp only [mem_preimage, mem_singleton_iff, reduceCtorEq, mem_empty_iff_false]

private theorem seqDiscrete_unitSum {X : Type*} [TopologicalSpace X]
    [SequentiallyDiscreteSpace X] : SequentiallyDiscreteSpace (Unit ⊕ X) := by
  refine ⟨fun u z hconv ↦ ?_⟩
  cases z with
  | inl p =>
    cases p
    exact hconv.eventually ((isOpen_singleton_inl_unit X).mem_nhds rfl)
  | inr x =>
    have hev : ∀ᶠ n in atTop, u n ∈ range (Sum.inr : X → Unit ⊕ X) :=
      hconv.eventually (isOpen_range_inr.mem_nhds ⟨x, rfl⟩)
    obtain ⟨N, hN⟩ := eventually_atTop.mp hev
    have hex : ∀ k, ∃ y : X, u (N + k) = Sum.inr y := fun k ↦ by
      obtain ⟨y, hy⟩ := hN (N + k) (Nat.le_add_right _ _)
      exact ⟨y, hy.symm⟩
    choose y hy using hex
    have hy_conv : Tendsto y atTop (𝓝 x) := by
      refine (IsOpenEmbedding.inr (X := Unit) (Y := X)).isInducing.tendsto_nhds_iff.mpr ?_
      have hfun : (Sum.inr : X → Unit ⊕ X) ∘ y = fun k ↦ u (k + N) :=
        funext fun k ↦ by rw [Nat.add_comm]; exact (hy k).symm
      rw [hfun]
      exact hconv.comp (tendsto_add_atTop_nat N)
    obtain ⟨M, hM⟩ := eventually_atTop.mp
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto y x hy_conv)
    refine eventually_atTop.mpr ⟨N + M, fun n hn ↦ ?_⟩
    have h1 := hy (n - N)
    rw [Nat.add_sub_cancel' (by omega)] at h1
    rw [h1, hM (n - N) (by omega)]

private theorem ccc_unitSum {X : Type*} [TopologicalSpace X]
    (hX : SeqPort.CCC X) : SeqPort.CCC (Unit ⊕ X) := by
  intro S hSo hSdisj
  let S₀ : Set (Set (Unit ⊕ X)) := {s ∈ S | Sum.inl () ∈ s}
  let S₁ : Set (Set (Unit ⊕ X)) := {s ∈ S | Sum.inl () ∉ s}
  have hSsub : S ⊆ S₀ ∪ S₁ := fun s hs ↦ by
    by_cases h : Sum.inl () ∈ s
    · exact Or.inl ⟨hs, h⟩
    · exact Or.inr ⟨hs, h⟩
  have hS₀_sub : S₀.Subsingleton := fun a ha b hb ↦ by
    by_contra hne
    exact Set.disjoint_left.mp (hSdisj ha.1 hb.1 hne) ha.2 hb.2
  let T : Set (Set X) := (fun s : Set (Unit ⊕ X) ↦ Sum.inr ⁻¹' s) '' S₁
  have hT_cnt : T.Countable := by
    refine hX T ?_ ?_
    · rintro _ ⟨s, hs, rfl⟩
      refine ⟨(hSo s hs.1).1.preimage continuous_inr, ?_⟩
      obtain ⟨z, hz⟩ := (hSo s hs.1).2
      cases z with
      | inl u => cases u; exact (hs.2 hz).elim
      | inr x => exact ⟨x, hz⟩
    · rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hne
      have hab : a ≠ b := fun h ↦ hne (by rw [h])
      exact (hSdisj ha.1 hb.1 hab).preimage Sum.inr
  have hinj : Set.InjOn (fun s : Set (Unit ⊕ X) ↦ Sum.inr ⁻¹' s) S₁ := by
    intro a ha b hb heq
    ext z
    cases z with
    | inl u => cases u; simp only [ha.2, hb.2]
    | inr x => exact Set.ext_iff.mp heq x
  have hS₁_cnt : S₁.Countable := by
    have : Countable T := hT_cnt.to_subtype
    exact Set.countable_coe_iff.mp <| Function.Injective.countable
      (f := fun s : S₁ ↦ (⟨Sum.inr ⁻¹' s.val, ⟨s.val, s.property, rfl⟩⟩ : T))
      fun a b h ↦ Subtype.ext (hinj a.property b.property (congrArg Subtype.val h))
  exact (hS₀_sub.countable.union hS₁_cnt).mono hSsub

private theorem not_separable_unitSum {X : Type*} [TopologicalSpace X]
    (hX : ¬ SeparableSpace X) : ¬ SeparableSpace (Unit ⊕ X) := fun _ ↦
  hX (IsOpenEmbedding.inr (X := Unit) (Y := X)).separableSpace

private theorem card_le_two_to_c_unitSum {X : Type} (hX : #X ≤ 2 ^ 𝔠) :
    #(Unit ⊕ X) ≤ 2 ^ 𝔠 := by
  rw [mk_sum, lift_uzero, lift_uzero, mk_punit]
  have hinf : ℵ₀ ≤ (2 : Cardinal.{0}) ^ 𝔠 := aleph0_le_continuum.trans (cantor 𝔠).le
  exact (add_le_add (one_le_aleph0.trans hinf) hX).trans_eq (add_eq_self hinf)

private theorem not_card_le_two_to_c_unitSum {X : Type} (hX : ¬ (#X ≤ 2 ^ 𝔠)) :
    ¬ (#(Unit ⊕ X) ≤ 2 ^ 𝔠) := fun h ↦ hX ((mk_le_of_injective Sum.inr_injective).trans h)

private theorem omegaOne_card_eq : #OmegaOne = Cardinal.aleph 1 := by
  change #((Ordinal.omega 1).ToType) = Cardinal.aleph 1
  rw [Cardinal.mk_toType, Ordinal.card_omega]

private theorem omegaOne_card_ge_aleph0 : ℵ₀ ≤ #OmegaOne := by
  rw [omegaOne_card_eq]
  exact aleph0_le_aleph 1

private theorem omegaOne_card_le_two_to_c : #OmegaOne ≤ 2 ^ 𝔠 := by
  rw [omegaOne_card_eq]
  exact Cardinal.aleph_one_le_continuum.trans (cantor 𝔠).le

private theorem omegaOne_not_countable : ¬ Countable OmegaOne := by
  intro hc
  have hle : #OmegaOne ≤ ℵ₀ := mk_le_aleph0_iff.mpr hc
  rw [omegaOne_card_eq] at hle
  exact not_lt_of_ge hle (by rw [← Cardinal.aleph_zero]; exact aleph_lt_aleph.mpr zero_lt_one)

private theorem setSetReal_card_ge_aleph0 : ℵ₀ ≤ #(Set (Set ℝ)) := by
  rw [mk_set, mk_set, mk_real]
  exact aleph0_le_continuum.trans ((cantor 𝔠).le.trans (cantor _).le)

private theorem setSetReal_not_card_le_two_to_c : ¬ (#(Set (Set ℝ)) ≤ 2 ^ 𝔠) := by
  rw [mk_set, mk_set, mk_real]
  exact not_le_of_gt (cantor ((2 : Cardinal) ^ 𝔠))

private theorem setSetReal_not_countable : ¬ Countable (Set (Set ℝ)) := by
  intro hc
  have hle : #(Set (Set ℝ)) ≤ ℵ₀ := mk_le_aleph0_iff.mpr hc
  exact setSetReal_not_card_le_two_to_c
    (hle.trans (aleph0_le_continuum.trans (cantor 𝔠).le))

private instance : Uncountable (Set (Set ℝ)) := not_countable_iff.mp setSetReal_not_countable

/-! ### 6. Twelve shared-port product spaces -/

/-! #### 6.1 `SeqThinMeasureMeagre` (Row `8027`) & `SeqThinMeasureBaire` (Row `8029`) -/

/-- Meagre, Lindelöf, ccc, non-separable, sequentially discrete biconnected space without a
dispersion point of cardinality `2^𝔠` (Row `8027`). -/
abbrev SeqThinMeasureMeagre : Type :=
  PortProduct.Space (SeqPort.ports ThinMeagre.carrier) (Unit ⊕ MeasureAlgebraStoneSpace.Space)

namespace SeqThinMeasureMeagre

private local instance : CompactSpace MeasureAlgebraStoneSpace.Space :=
  MeasureAlgebraStoneSpace.compactSpace
private local instance : T2Space MeasureAlgebraStoneSpace.Space :=
  MeasureAlgebraStoneSpace.t2Space
private local instance : Nonempty MeasureAlgebraStoneSpace.Space :=
  MeasureAlgebraStoneSpace.nonempty
private local instance : TotallyDisconnectedSpace MeasureAlgebraStoneSpace.Space :=
  have := MeasureAlgebraStoneSpace.zeroDimensionalSpace; inferInstance
private local instance : SequentiallyDiscreteSpace MeasureAlgebraStoneSpace.Space :=
  measureStone_seqDiscrete
private local instance : SequentiallyDiscreteSpace (Unit ⊕ MeasureAlgebraStoneSpace.Space) :=
  seqDiscrete_unitSum
private local instance : ContainsBetaNat ThinMeagre.Space := ThinMeagre.containsBetaNat
private local instance : LindelofSpace
    (ThinMeagre.Space × (Unit ⊕ MeasureAlgebraStoneSpace.Space)) := lindelofSpace_prod_comm

instance : T1Space SeqThinMeasureMeagre := PortProduct.t1 _ _ (SeqPort.closed _)
instance : NormalSpace SeqThinMeasureMeagre := SeqPort.normal_of_prod _
instance : T2Space SeqThinMeasureMeagre := inferInstance
instance : RegularSpace SeqThinMeasureMeagre := inferInstance
instance : LindelofSpace SeqThinMeasureMeagre := SeqPort.lindelof_of_prod _
instance : ParacompactSpace SeqThinMeasureMeagre :=
  paracompactSpace_of_regularSpace_of_lindelofSpace
instance : SequentiallyDiscreteSpace SeqThinMeasureMeagre := SeqPort.seqDiscrete _
instance : BiconnectedSpace SeqThinMeasureMeagre := SeqPort.bic _
theorem not_hasDispersionPoint : ¬ HasDispersionPoint SeqThinMeasureMeagre :=
  PortProduct.noPoint _ _ ThinMeagre.not_hasDispersionPoint
instance : HasCountableDispersionSet SeqThinMeasureMeagre := SeqPort.disp _
theorem countableChainCondition : SeqPort.CCC SeqThinMeasureMeagre :=
  (SeqPort.ccc_iff _).mpr (ccc_unitSum MeasureAlgebraStoneSpace.countableChainCondition)
theorem not_separableSpace : ¬ SeparableSpace SeqThinMeasureMeagre :=
  mt (SeqPort.sep_iff _).mp (not_separable_unitSum MeasureAlgebraStoneSpace.not_separableSpace)
theorem containsBetaNat : ContainsBetaNat SeqThinMeasureMeagre := SeqPort.containsBetaNat_prod _
theorem card_le : #SeqThinMeasureMeagre ≤ 2 ^ 𝔠 :=
  SeqPort.card_le_two_to_c _ ThinMeagre.card_le (card_le_two_to_c_unitSum measureStone_card_le)
theorem isMeagre_univ : IsMeagre (Set.univ : Set SeqThinMeasureMeagre) :=
  PortProduct.meagre _ _ ThinMeagre.isMeagre_univ
theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set SeqThinMeasureMeagre) :=
  not_not_intro isMeagre_univ

end SeqThinMeasureMeagre

/-- Second-category, Lindelöf, ccc, non-separable, sequentially discrete biconnected space without a
dispersion point of cardinality `2^𝔠` (Row `8029`). -/
abbrev SeqThinMeasureBaire : Type :=
  PortProduct.Space (SeqPort.ports ThinBaire.carrier) (Unit ⊕ MeasureAlgebraStoneSpace.Space)

namespace SeqThinMeasureBaire

private local instance : CompactSpace MeasureAlgebraStoneSpace.Space :=
  MeasureAlgebraStoneSpace.compactSpace
private local instance : T2Space MeasureAlgebraStoneSpace.Space :=
  MeasureAlgebraStoneSpace.t2Space
private local instance : Nonempty MeasureAlgebraStoneSpace.Space :=
  MeasureAlgebraStoneSpace.nonempty
private local instance : TotallyDisconnectedSpace MeasureAlgebraStoneSpace.Space :=
  have := MeasureAlgebraStoneSpace.zeroDimensionalSpace; inferInstance
private local instance : SequentiallyDiscreteSpace MeasureAlgebraStoneSpace.Space :=
  measureStone_seqDiscrete
private local instance : SequentiallyDiscreteSpace (Unit ⊕ MeasureAlgebraStoneSpace.Space) :=
  seqDiscrete_unitSum
private local instance : ContainsBetaNat ThinBaire.Space := ThinBaire.containsBetaNat
private local instance : LindelofSpace
    (ThinBaire.Space × (Unit ⊕ MeasureAlgebraStoneSpace.Space)) := lindelofSpace_prod_comm

instance : T1Space SeqThinMeasureBaire := PortProduct.t1 _ _ (SeqPort.closed _)
instance : NormalSpace SeqThinMeasureBaire := SeqPort.normal_of_prod _
instance : T2Space SeqThinMeasureBaire := inferInstance
instance : RegularSpace SeqThinMeasureBaire := inferInstance
instance : LindelofSpace SeqThinMeasureBaire := SeqPort.lindelof_of_prod _
instance : ParacompactSpace SeqThinMeasureBaire :=
  paracompactSpace_of_regularSpace_of_lindelofSpace
instance : SequentiallyDiscreteSpace SeqThinMeasureBaire := SeqPort.seqDiscrete _
instance : BiconnectedSpace SeqThinMeasureBaire := SeqPort.bic _
theorem not_hasDispersionPoint : ¬ HasDispersionPoint SeqThinMeasureBaire :=
  PortProduct.noPoint _ _ ThinBaire.not_hasDispersionPoint
instance : HasCountableDispersionSet SeqThinMeasureBaire := SeqPort.disp _
theorem countableChainCondition : SeqPort.CCC SeqThinMeasureBaire :=
  (SeqPort.ccc_iff _).mpr (ccc_unitSum MeasureAlgebraStoneSpace.countableChainCondition)
theorem not_separableSpace : ¬ SeparableSpace SeqThinMeasureBaire :=
  mt (SeqPort.sep_iff _).mp (not_separable_unitSum MeasureAlgebraStoneSpace.not_separableSpace)
theorem containsBetaNat : ContainsBetaNat SeqThinMeasureBaire := SeqPort.containsBetaNat_prod _
theorem card_le : #SeqThinMeasureBaire ≤ 2 ^ 𝔠 :=
  SeqPort.card_le_two_to_c _ ThinBaire.card_le (card_le_two_to_c_unitSum measureStone_card_le)
theorem secondCategory : ¬ IsMeagre (Set.univ : Set SeqThinMeasureBaire) :=
  SeqPort.second _ ⟨Sum.inl (), isOpen_singleton_inl_unit _⟩ ThinBaire.secondCategory

end SeqThinMeasureBaire

/-! #### 6.2 `SeqThinMeasureLargeMeagre` (Row `7815`) & `SeqThinMeasureLargeBaire` (Row `7817`) -/

/-- Meagre, Lindelöf, ccc, non-separable, sequentially discrete biconnected space without a
dispersion point of cardinality `> 2^𝔠` (Row `7815`). -/
abbrev SeqThinMeasureLargeMeagre : Type :=
  PortProduct.Space (SeqPort.ports ThinMeagre.carrier) (Unit ⊕ MeasureAlgebraTwoToC.Space)

namespace SeqThinMeasureLargeMeagre

private local instance : CompactSpace MeasureAlgebraTwoToC.Space :=
  MeasureAlgebraTwoToC.compactSpace
private local instance : T2Space MeasureAlgebraTwoToC.Space :=
  MeasureAlgebraTwoToC.t2Space
private local instance : Nonempty MeasureAlgebraTwoToC.Space :=
  MeasureAlgebraTwoToC.nonempty
private local instance : TotallyDisconnectedSpace MeasureAlgebraTwoToC.Space :=
  have := MeasureAlgebraTwoToC.zeroDimensionalSpace; inferInstance
private local instance : SequentiallyDiscreteSpace MeasureAlgebraTwoToC.Space :=
  measureTwoToC_seqDiscrete
private local instance : SequentiallyDiscreteSpace (Unit ⊕ MeasureAlgebraTwoToC.Space) :=
  seqDiscrete_unitSum
private local instance : ContainsBetaNat ThinMeagre.Space := ThinMeagre.containsBetaNat
private local instance : LindelofSpace
    (ThinMeagre.Space × (Unit ⊕ MeasureAlgebraTwoToC.Space)) := lindelofSpace_prod_comm

instance : T1Space SeqThinMeasureLargeMeagre := PortProduct.t1 _ _ (SeqPort.closed _)
instance : NormalSpace SeqThinMeasureLargeMeagre := SeqPort.normal_of_prod _
instance : T2Space SeqThinMeasureLargeMeagre := inferInstance
instance : RegularSpace SeqThinMeasureLargeMeagre := inferInstance
instance : LindelofSpace SeqThinMeasureLargeMeagre := SeqPort.lindelof_of_prod _
instance : ParacompactSpace SeqThinMeasureLargeMeagre :=
  paracompactSpace_of_regularSpace_of_lindelofSpace
instance : SequentiallyDiscreteSpace SeqThinMeasureLargeMeagre := SeqPort.seqDiscrete _
instance : BiconnectedSpace SeqThinMeasureLargeMeagre := SeqPort.bic _
theorem not_hasDispersionPoint : ¬ HasDispersionPoint SeqThinMeasureLargeMeagre :=
  PortProduct.noPoint _ _ ThinMeagre.not_hasDispersionPoint
instance : HasCountableDispersionSet SeqThinMeasureLargeMeagre := SeqPort.disp _
theorem countableChainCondition : SeqPort.CCC SeqThinMeasureLargeMeagre :=
  (SeqPort.ccc_iff _).mpr (ccc_unitSum MeasureAlgebraTwoToC.countableChainCondition)
theorem not_separableSpace : ¬ SeparableSpace SeqThinMeasureLargeMeagre :=
  mt (SeqPort.sep_iff _).mp (not_separable_unitSum MeasureAlgebraTwoToC.not_separableSpace)
theorem containsBetaNat : ContainsBetaNat SeqThinMeasureLargeMeagre :=
  SeqPort.containsBetaNat_prod _
theorem not_card_le_two_to_c : ¬ (#SeqThinMeasureLargeMeagre ≤ 2 ^ 𝔠) :=
  SeqPort.not_card_le_two_to_c _ (not_card_le_two_to_c_unitSum measureTwoToC_not_card_le_two_to_c)
theorem isMeagre_univ : IsMeagre (Set.univ : Set SeqThinMeasureLargeMeagre) :=
  PortProduct.meagre _ _ ThinMeagre.isMeagre_univ
theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set SeqThinMeasureLargeMeagre) :=
  not_not_intro isMeagre_univ

end SeqThinMeasureLargeMeagre

/-- Second-category, Lindelöf, ccc, non-separable, sequentially discrete biconnected space without a
dispersion point of cardinality `> 2^𝔠` (Row `7817`). -/
abbrev SeqThinMeasureLargeBaire : Type :=
  PortProduct.Space (SeqPort.ports ThinBaire.carrier) (Unit ⊕ MeasureAlgebraTwoToC.Space)

namespace SeqThinMeasureLargeBaire

private local instance : CompactSpace MeasureAlgebraTwoToC.Space :=
  MeasureAlgebraTwoToC.compactSpace
private local instance : T2Space MeasureAlgebraTwoToC.Space :=
  MeasureAlgebraTwoToC.t2Space
private local instance : Nonempty MeasureAlgebraTwoToC.Space :=
  MeasureAlgebraTwoToC.nonempty
private local instance : TotallyDisconnectedSpace MeasureAlgebraTwoToC.Space :=
  have := MeasureAlgebraTwoToC.zeroDimensionalSpace; inferInstance
private local instance : SequentiallyDiscreteSpace MeasureAlgebraTwoToC.Space :=
  measureTwoToC_seqDiscrete
private local instance : SequentiallyDiscreteSpace (Unit ⊕ MeasureAlgebraTwoToC.Space) :=
  seqDiscrete_unitSum
private local instance : ContainsBetaNat ThinBaire.Space := ThinBaire.containsBetaNat
private local instance : LindelofSpace
    (ThinBaire.Space × (Unit ⊕ MeasureAlgebraTwoToC.Space)) := lindelofSpace_prod_comm

instance : T1Space SeqThinMeasureLargeBaire := PortProduct.t1 _ _ (SeqPort.closed _)
instance : NormalSpace SeqThinMeasureLargeBaire := SeqPort.normal_of_prod _
instance : T2Space SeqThinMeasureLargeBaire := inferInstance
instance : RegularSpace SeqThinMeasureLargeBaire := inferInstance
instance : LindelofSpace SeqThinMeasureLargeBaire := SeqPort.lindelof_of_prod _
instance : ParacompactSpace SeqThinMeasureLargeBaire :=
  paracompactSpace_of_regularSpace_of_lindelofSpace
instance : SequentiallyDiscreteSpace SeqThinMeasureLargeBaire := SeqPort.seqDiscrete _
instance : BiconnectedSpace SeqThinMeasureLargeBaire := SeqPort.bic _
theorem not_hasDispersionPoint : ¬ HasDispersionPoint SeqThinMeasureLargeBaire :=
  PortProduct.noPoint _ _ ThinBaire.not_hasDispersionPoint
instance : HasCountableDispersionSet SeqThinMeasureLargeBaire := SeqPort.disp _
theorem countableChainCondition : SeqPort.CCC SeqThinMeasureLargeBaire :=
  (SeqPort.ccc_iff _).mpr (ccc_unitSum MeasureAlgebraTwoToC.countableChainCondition)
theorem not_separableSpace : ¬ SeparableSpace SeqThinMeasureLargeBaire :=
  mt (SeqPort.sep_iff _).mp (not_separable_unitSum MeasureAlgebraTwoToC.not_separableSpace)
theorem containsBetaNat : ContainsBetaNat SeqThinMeasureLargeBaire := SeqPort.containsBetaNat_prod _
theorem not_card_le_two_to_c : ¬ (#SeqThinMeasureLargeBaire ≤ 2 ^ 𝔠) :=
  SeqPort.not_card_le_two_to_c _ (not_card_le_two_to_c_unitSum measureTwoToC_not_card_le_two_to_c)
theorem secondCategory : ¬ IsMeagre (Set.univ : Set SeqThinMeasureLargeBaire) :=
  SeqPort.second _ ⟨Sum.inl (), isOpen_singleton_inl_unit _⟩ ThinBaire.secondCategory

end SeqThinMeasureLargeBaire

/-! #### 6.3 `SeqThinFortissimoOmegaOne{Meagre,Baire}` (Rows `7963`, `7967`) -/

/-- Meagre, Lindelöf, non-ccc, sequentially discrete biconnected space without a dispersion point
of cardinality `2^𝔠` (Row `7963`). -/
abbrev SeqThinFortissimoOmegaOneMeagre : Type :=
  PortProduct.Space (SeqPort.ports ThinMeagre.carrier) (OnePointLindelof OmegaOne)

namespace SeqThinFortissimoOmegaOneMeagre

private local instance : ContainsBetaNat ThinMeagre.Space := ThinMeagre.containsBetaNat
private local instance : LindelofSpace (OnePointLindelof OmegaOne × ThinMeagre.Space) :=
  OnePointLindelof.lindelofSpace_prod
private local instance : LindelofSpace (ThinMeagre.Space × OnePointLindelof OmegaOne) :=
  lindelofSpace_prod_comm

instance : T1Space SeqThinFortissimoOmegaOneMeagre := PortProduct.t1 _ _ (SeqPort.closed _)
instance : NormalSpace SeqThinFortissimoOmegaOneMeagre := SeqPort.normal_of_prod _
instance : T2Space SeqThinFortissimoOmegaOneMeagre := inferInstance
instance : RegularSpace SeqThinFortissimoOmegaOneMeagre := inferInstance
instance : LindelofSpace SeqThinFortissimoOmegaOneMeagre := SeqPort.lindelof_of_prod _
instance : ParacompactSpace SeqThinFortissimoOmegaOneMeagre :=
  paracompactSpace_of_regularSpace_of_lindelofSpace
instance : SequentiallyDiscreteSpace SeqThinFortissimoOmegaOneMeagre := SeqPort.seqDiscrete _
instance : BiconnectedSpace SeqThinFortissimoOmegaOneMeagre := SeqPort.bic _
theorem not_hasDispersionPoint : ¬ HasDispersionPoint SeqThinFortissimoOmegaOneMeagre :=
  PortProduct.noPoint _ _ ThinMeagre.not_hasDispersionPoint
instance : HasCountableDispersionSet SeqThinFortissimoOmegaOneMeagre := SeqPort.disp _
theorem not_ccc : ¬ SeqPort.CCC SeqThinFortissimoOmegaOneMeagre :=
  mt (SeqPort.ccc_iff _).mp OnePointLindelof.not_ccc
theorem containsBetaNat : ContainsBetaNat SeqThinFortissimoOmegaOneMeagre :=
  SeqPort.containsBetaNat_prod _
theorem card_le : #SeqThinFortissimoOmegaOneMeagre ≤ 2 ^ 𝔠 :=
  SeqPort.card_le_two_to_c _ ThinMeagre.card_le
    (by rw [OnePointLindelof.card_eq omegaOne_card_ge_aleph0]; exact omegaOne_card_le_two_to_c)
theorem isMeagre_univ : IsMeagre (Set.univ : Set SeqThinFortissimoOmegaOneMeagre) :=
  PortProduct.meagre _ _ ThinMeagre.isMeagre_univ
theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set SeqThinFortissimoOmegaOneMeagre) :=
  not_not_intro isMeagre_univ

end SeqThinFortissimoOmegaOneMeagre

/-- Second-category, Lindelöf, non-ccc, sequentially discrete biconnected space without a
dispersion point of cardinality `2^𝔠` (Row `7967`). -/
abbrev SeqThinFortissimoOmegaOneBaire : Type :=
  PortProduct.Space (SeqPort.ports ThinBaire.carrier) (OnePointLindelof OmegaOne)

namespace SeqThinFortissimoOmegaOneBaire

private local instance : ContainsBetaNat ThinBaire.Space := ThinBaire.containsBetaNat
private local instance : LindelofSpace (OnePointLindelof OmegaOne × ThinBaire.Space) :=
  OnePointLindelof.lindelofSpace_prod
private local instance : LindelofSpace (ThinBaire.Space × OnePointLindelof OmegaOne) :=
  lindelofSpace_prod_comm

instance : T1Space SeqThinFortissimoOmegaOneBaire := PortProduct.t1 _ _ (SeqPort.closed _)
instance : NormalSpace SeqThinFortissimoOmegaOneBaire := SeqPort.normal_of_prod _
instance : T2Space SeqThinFortissimoOmegaOneBaire := inferInstance
instance : RegularSpace SeqThinFortissimoOmegaOneBaire := inferInstance
instance : LindelofSpace SeqThinFortissimoOmegaOneBaire := SeqPort.lindelof_of_prod _
instance : ParacompactSpace SeqThinFortissimoOmegaOneBaire :=
  paracompactSpace_of_regularSpace_of_lindelofSpace
instance : SequentiallyDiscreteSpace SeqThinFortissimoOmegaOneBaire := SeqPort.seqDiscrete _
instance : BiconnectedSpace SeqThinFortissimoOmegaOneBaire := SeqPort.bic _
theorem not_hasDispersionPoint : ¬ HasDispersionPoint SeqThinFortissimoOmegaOneBaire :=
  PortProduct.noPoint _ _ ThinBaire.not_hasDispersionPoint
instance : HasCountableDispersionSet SeqThinFortissimoOmegaOneBaire := SeqPort.disp _
theorem not_ccc : ¬ SeqPort.CCC SeqThinFortissimoOmegaOneBaire :=
  mt (SeqPort.ccc_iff _).mp OnePointLindelof.not_ccc
theorem containsBetaNat : ContainsBetaNat SeqThinFortissimoOmegaOneBaire :=
  SeqPort.containsBetaNat_prod _
theorem card_le : #SeqThinFortissimoOmegaOneBaire ≤ 2 ^ 𝔠 :=
  SeqPort.card_le_two_to_c _ ThinBaire.card_le
    (by rw [OnePointLindelof.card_eq omegaOne_card_ge_aleph0]; exact omegaOne_card_le_two_to_c)
theorem secondCategory : ¬ IsMeagre (Set.univ : Set SeqThinFortissimoOmegaOneBaire) :=
  SeqPort.second _ ⟨OnePointLindelof.pt (⊥ : OmegaOne), OnePointLindelof.isOpen_singleton_pt _⟩
    ThinBaire.secondCategory

end SeqThinFortissimoOmegaOneBaire

/-! #### 6.4 `SeqThinFortissimoLarge{Meagre,Baire}` (Rows `7759`, `7763`) -/

/-- Meagre, Lindelöf, non-ccc, sequentially discrete biconnected space without a dispersion point
of cardinality `> 2^𝔠` (Row `7759`). -/
abbrev SeqThinFortissimoLargeMeagre : Type :=
  PortProduct.Space (SeqPort.ports ThinMeagre.carrier) (OnePointLindelof (Set (Set ℝ)))

namespace SeqThinFortissimoLargeMeagre

private local instance : ContainsBetaNat ThinMeagre.Space := ThinMeagre.containsBetaNat
private local instance : LindelofSpace (OnePointLindelof (Set (Set ℝ)) × ThinMeagre.Space) :=
  OnePointLindelof.lindelofSpace_prod
private local instance : LindelofSpace (ThinMeagre.Space × OnePointLindelof (Set (Set ℝ))) :=
  lindelofSpace_prod_comm

instance : T1Space SeqThinFortissimoLargeMeagre := PortProduct.t1 _ _ (SeqPort.closed _)
instance : NormalSpace SeqThinFortissimoLargeMeagre := SeqPort.normal_of_prod _
instance : T2Space SeqThinFortissimoLargeMeagre := inferInstance
instance : RegularSpace SeqThinFortissimoLargeMeagre := inferInstance
instance : LindelofSpace SeqThinFortissimoLargeMeagre := SeqPort.lindelof_of_prod _
instance : ParacompactSpace SeqThinFortissimoLargeMeagre :=
  paracompactSpace_of_regularSpace_of_lindelofSpace
instance : SequentiallyDiscreteSpace SeqThinFortissimoLargeMeagre := SeqPort.seqDiscrete _
instance : BiconnectedSpace SeqThinFortissimoLargeMeagre := SeqPort.bic _
theorem not_hasDispersionPoint : ¬ HasDispersionPoint SeqThinFortissimoLargeMeagre :=
  PortProduct.noPoint _ _ ThinMeagre.not_hasDispersionPoint
instance : HasCountableDispersionSet SeqThinFortissimoLargeMeagre := SeqPort.disp _
theorem not_ccc : ¬ SeqPort.CCC SeqThinFortissimoLargeMeagre :=
  mt (SeqPort.ccc_iff _).mp OnePointLindelof.not_ccc
theorem containsBetaNat : ContainsBetaNat SeqThinFortissimoLargeMeagre :=
  SeqPort.containsBetaNat_prod _
theorem not_card_le_two_to_c : ¬ (#SeqThinFortissimoLargeMeagre ≤ 2 ^ 𝔠) :=
  SeqPort.not_card_le_two_to_c _
    (by rw [OnePointLindelof.card_eq setSetReal_card_ge_aleph0]
        exact setSetReal_not_card_le_two_to_c)
theorem isMeagre_univ : IsMeagre (Set.univ : Set SeqThinFortissimoLargeMeagre) :=
  PortProduct.meagre _ _ ThinMeagre.isMeagre_univ
theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set SeqThinFortissimoLargeMeagre) :=
  not_not_intro isMeagre_univ

end SeqThinFortissimoLargeMeagre

/-- Second-category, Lindelöf, non-ccc, sequentially discrete biconnected space without a
dispersion point of cardinality `> 2^𝔠` (Row `7763`). -/
abbrev SeqThinFortissimoLargeBaire : Type :=
  PortProduct.Space (SeqPort.ports ThinBaire.carrier) (OnePointLindelof (Set (Set ℝ)))

namespace SeqThinFortissimoLargeBaire

private local instance : ContainsBetaNat ThinBaire.Space := ThinBaire.containsBetaNat
private local instance : LindelofSpace (OnePointLindelof (Set (Set ℝ)) × ThinBaire.Space) :=
  OnePointLindelof.lindelofSpace_prod
private local instance : LindelofSpace (ThinBaire.Space × OnePointLindelof (Set (Set ℝ))) :=
  lindelofSpace_prod_comm

instance : T1Space SeqThinFortissimoLargeBaire := PortProduct.t1 _ _ (SeqPort.closed _)
instance : NormalSpace SeqThinFortissimoLargeBaire := SeqPort.normal_of_prod _
instance : T2Space SeqThinFortissimoLargeBaire := inferInstance
instance : RegularSpace SeqThinFortissimoLargeBaire := inferInstance
instance : LindelofSpace SeqThinFortissimoLargeBaire := SeqPort.lindelof_of_prod _
instance : ParacompactSpace SeqThinFortissimoLargeBaire :=
  paracompactSpace_of_regularSpace_of_lindelofSpace
instance : SequentiallyDiscreteSpace SeqThinFortissimoLargeBaire := SeqPort.seqDiscrete _
instance : BiconnectedSpace SeqThinFortissimoLargeBaire := SeqPort.bic _
theorem not_hasDispersionPoint : ¬ HasDispersionPoint SeqThinFortissimoLargeBaire :=
  PortProduct.noPoint _ _ ThinBaire.not_hasDispersionPoint
instance : HasCountableDispersionSet SeqThinFortissimoLargeBaire := SeqPort.disp _
theorem not_ccc : ¬ SeqPort.CCC SeqThinFortissimoLargeBaire :=
  mt (SeqPort.ccc_iff _).mp OnePointLindelof.not_ccc
theorem containsBetaNat : ContainsBetaNat SeqThinFortissimoLargeBaire :=
  SeqPort.containsBetaNat_prod _
theorem not_card_le_two_to_c : ¬ (#SeqThinFortissimoLargeBaire ≤ 2 ^ 𝔠) :=
  SeqPort.not_card_le_two_to_c _
    (by rw [OnePointLindelof.card_eq setSetReal_card_ge_aleph0]
        exact setSetReal_not_card_le_two_to_c)
theorem secondCategory : ¬ IsMeagre (Set.univ : Set SeqThinFortissimoLargeBaire) :=
  SeqPort.second _
    ⟨OnePointLindelof.pt (∅ : Set (Set ℝ)), OnePointLindelof.isOpen_singleton_pt _⟩
    ThinBaire.secondCategory

end SeqThinFortissimoLargeBaire

/-! #### 6.5 `SeqThinDiscreteOmegaOne{Meagre,Baire}` (Rows `7961`, `7965`) -/

/-- Meagre, non-Lindelöf, paracompact Hausdorff, sequentially discrete biconnected space without a
dispersion point of cardinality `2^𝔠` (Row `7961`). -/
abbrev SeqThinDiscreteOmegaOneMeagre : Type :=
  PortProduct.Space (SeqPort.ports ThinMeagre.carrier) (DiscreteSpace OmegaOne)

namespace SeqThinDiscreteOmegaOneMeagre

private local instance : ContainsBetaNat ThinMeagre.Space := ThinMeagre.containsBetaNat

instance : T2Space SeqThinDiscreteOmegaOneMeagre := SeqPort.t2_discrete _
instance : ParacompactSpace SeqThinDiscreteOmegaOneMeagre := SeqPort.paracompact_discrete _
instance : NormalSpace SeqThinDiscreteOmegaOneMeagre := normalSpace_of_paracompactSpace_of_t2Space
instance : RegularSpace SeqThinDiscreteOmegaOneMeagre := inferInstance
theorem not_lindelofSpace : ¬ LindelofSpace SeqThinDiscreteOmegaOneMeagre :=
  SeqPort.not_lindelof_discrete _ omegaOne_not_countable
instance : SequentiallyDiscreteSpace SeqThinDiscreteOmegaOneMeagre := SeqPort.seqDiscrete _
instance : BiconnectedSpace SeqThinDiscreteOmegaOneMeagre := SeqPort.bic _
theorem not_hasDispersionPoint : ¬ HasDispersionPoint SeqThinDiscreteOmegaOneMeagre :=
  PortProduct.noPoint _ _ ThinMeagre.not_hasDispersionPoint
instance : HasCountableDispersionSet SeqThinDiscreteOmegaOneMeagre := SeqPort.disp _
theorem not_ccc : ¬ SeqPort.CCC SeqThinDiscreteOmegaOneMeagre :=
  mt (SeqPort.ccc_iff _).mp DiscreteSpace.not_ccc
theorem containsBetaNat : ContainsBetaNat SeqThinDiscreteOmegaOneMeagre :=
  SeqPort.containsBetaNat_prod _
theorem card_le : #SeqThinDiscreteOmegaOneMeagre ≤ 2 ^ 𝔠 :=
  SeqPort.card_le_two_to_c _ ThinMeagre.card_le
    (by rw [DiscreteSpace.card_eq]; exact omegaOne_card_le_two_to_c)
theorem isMeagre_univ : IsMeagre (Set.univ : Set SeqThinDiscreteOmegaOneMeagre) :=
  PortProduct.meagre _ _ ThinMeagre.isMeagre_univ
theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set SeqThinDiscreteOmegaOneMeagre) :=
  not_not_intro isMeagre_univ

end SeqThinDiscreteOmegaOneMeagre

/-- Second-category, non-Lindelöf, paracompact Hausdorff, sequentially discrete biconnected space
without a dispersion point of cardinality `2^𝔠` (Row `7965`). -/
abbrev SeqThinDiscreteOmegaOneBaire : Type :=
  PortProduct.Space (SeqPort.ports ThinBaire.carrier) (DiscreteSpace OmegaOne)

namespace SeqThinDiscreteOmegaOneBaire

private local instance : ContainsBetaNat ThinBaire.Space := ThinBaire.containsBetaNat

instance : T2Space SeqThinDiscreteOmegaOneBaire := SeqPort.t2_discrete _
instance : ParacompactSpace SeqThinDiscreteOmegaOneBaire := SeqPort.paracompact_discrete _
instance : NormalSpace SeqThinDiscreteOmegaOneBaire := normalSpace_of_paracompactSpace_of_t2Space
instance : RegularSpace SeqThinDiscreteOmegaOneBaire := inferInstance
theorem not_lindelofSpace : ¬ LindelofSpace SeqThinDiscreteOmegaOneBaire :=
  SeqPort.not_lindelof_discrete _ omegaOne_not_countable
instance : SequentiallyDiscreteSpace SeqThinDiscreteOmegaOneBaire := SeqPort.seqDiscrete _
instance : BiconnectedSpace SeqThinDiscreteOmegaOneBaire := SeqPort.bic _
theorem not_hasDispersionPoint : ¬ HasDispersionPoint SeqThinDiscreteOmegaOneBaire :=
  PortProduct.noPoint _ _ ThinBaire.not_hasDispersionPoint
instance : HasCountableDispersionSet SeqThinDiscreteOmegaOneBaire := SeqPort.disp _
theorem not_ccc : ¬ SeqPort.CCC SeqThinDiscreteOmegaOneBaire :=
  mt (SeqPort.ccc_iff _).mp DiscreteSpace.not_ccc
theorem containsBetaNat : ContainsBetaNat SeqThinDiscreteOmegaOneBaire :=
  SeqPort.containsBetaNat_prod _
theorem card_le : #SeqThinDiscreteOmegaOneBaire ≤ 2 ^ 𝔠 :=
  SeqPort.card_le_two_to_c _ ThinBaire.card_le
    (by rw [DiscreteSpace.card_eq]; exact omegaOne_card_le_two_to_c)
theorem secondCategory : ¬ IsMeagre (Set.univ : Set SeqThinDiscreteOmegaOneBaire) :=
  SeqPort.second _ ⟨⟨(⊥ : OmegaOne)⟩, isOpen_discrete _⟩ ThinBaire.secondCategory

end SeqThinDiscreteOmegaOneBaire

/-! #### 6.6 `SeqThinDiscreteLarge{Meagre,Baire}` (Rows `7757`, `7761`) -/

/-- Meagre, non-Lindelöf, paracompact Hausdorff, sequentially discrete biconnected space without a
dispersion point of cardinality `> 2^𝔠` (Row `7757`). -/
abbrev SeqThinDiscreteLargeMeagre : Type :=
  PortProduct.Space (SeqPort.ports ThinMeagre.carrier) (DiscreteSpace (Set (Set ℝ)))

namespace SeqThinDiscreteLargeMeagre

private local instance : ContainsBetaNat ThinMeagre.Space := ThinMeagre.containsBetaNat

instance : T2Space SeqThinDiscreteLargeMeagre := SeqPort.t2_discrete _
instance : ParacompactSpace SeqThinDiscreteLargeMeagre := SeqPort.paracompact_discrete _
instance : NormalSpace SeqThinDiscreteLargeMeagre := normalSpace_of_paracompactSpace_of_t2Space
instance : RegularSpace SeqThinDiscreteLargeMeagre := inferInstance
theorem not_lindelofSpace : ¬ LindelofSpace SeqThinDiscreteLargeMeagre :=
  SeqPort.not_lindelof_discrete _ setSetReal_not_countable
instance : SequentiallyDiscreteSpace SeqThinDiscreteLargeMeagre := SeqPort.seqDiscrete _
instance : BiconnectedSpace SeqThinDiscreteLargeMeagre := SeqPort.bic _
theorem not_hasDispersionPoint : ¬ HasDispersionPoint SeqThinDiscreteLargeMeagre :=
  PortProduct.noPoint _ _ ThinMeagre.not_hasDispersionPoint
instance : HasCountableDispersionSet SeqThinDiscreteLargeMeagre := SeqPort.disp _
theorem not_ccc : ¬ SeqPort.CCC SeqThinDiscreteLargeMeagre :=
  mt (SeqPort.ccc_iff _).mp DiscreteSpace.not_ccc
theorem containsBetaNat : ContainsBetaNat SeqThinDiscreteLargeMeagre :=
  SeqPort.containsBetaNat_prod _
theorem not_card_le_two_to_c : ¬ (#SeqThinDiscreteLargeMeagre ≤ 2 ^ 𝔠) :=
  SeqPort.not_card_le_two_to_c _
    (by rw [DiscreteSpace.card_eq]; exact setSetReal_not_card_le_two_to_c)
theorem isMeagre_univ : IsMeagre (Set.univ : Set SeqThinDiscreteLargeMeagre) :=
  PortProduct.meagre _ _ ThinMeagre.isMeagre_univ
theorem not_secondCategory : ¬ ¬ IsMeagre (Set.univ : Set SeqThinDiscreteLargeMeagre) :=
  not_not_intro isMeagre_univ

end SeqThinDiscreteLargeMeagre

/-- Second-category, non-Lindelöf, paracompact Hausdorff, sequentially discrete biconnected space
without a dispersion point of cardinality `> 2^𝔠` (Row `7761`). -/
abbrev SeqThinDiscreteLargeBaire : Type :=
  PortProduct.Space (SeqPort.ports ThinBaire.carrier) (DiscreteSpace (Set (Set ℝ)))

namespace SeqThinDiscreteLargeBaire

private local instance : ContainsBetaNat ThinBaire.Space := ThinBaire.containsBetaNat

instance : T2Space SeqThinDiscreteLargeBaire := SeqPort.t2_discrete _
instance : ParacompactSpace SeqThinDiscreteLargeBaire := SeqPort.paracompact_discrete _
instance : NormalSpace SeqThinDiscreteLargeBaire := normalSpace_of_paracompactSpace_of_t2Space
instance : RegularSpace SeqThinDiscreteLargeBaire := inferInstance
theorem not_lindelofSpace : ¬ LindelofSpace SeqThinDiscreteLargeBaire :=
  SeqPort.not_lindelof_discrete _ setSetReal_not_countable
instance : SequentiallyDiscreteSpace SeqThinDiscreteLargeBaire := SeqPort.seqDiscrete _
instance : BiconnectedSpace SeqThinDiscreteLargeBaire := SeqPort.bic _
theorem not_hasDispersionPoint : ¬ HasDispersionPoint SeqThinDiscreteLargeBaire :=
  PortProduct.noPoint _ _ ThinBaire.not_hasDispersionPoint
instance : HasCountableDispersionSet SeqThinDiscreteLargeBaire := SeqPort.disp _
theorem not_ccc : ¬ SeqPort.CCC SeqThinDiscreteLargeBaire :=
  mt (SeqPort.ccc_iff _).mp DiscreteSpace.not_ccc
theorem containsBetaNat : ContainsBetaNat SeqThinDiscreteLargeBaire :=
  SeqPort.containsBetaNat_prod _
theorem not_card_le_two_to_c : ¬ (#SeqThinDiscreteLargeBaire ≤ 2 ^ 𝔠) :=
  SeqPort.not_card_le_two_to_c _
    (by rw [DiscreteSpace.card_eq]; exact setSetReal_not_card_le_two_to_c)
theorem secondCategory : ¬ IsMeagre (Set.univ : Set SeqThinDiscreteLargeBaire) :=
  SeqPort.second _ ⟨⟨(∅ : Set (Set ℝ))⟩, isOpen_discrete _⟩ ThinBaire.secondCategory

end SeqThinDiscreteLargeBaire

/-- A shared-port product over a separable base with `OnePointLindelof κ` (`κ` uncountable) is
not homogeneous: a non-port point over an isolated point of `OnePointLindelof κ` has a separable
open neighbourhood, whereas a non-port point over `infty` does not. -/
private theorem not_homogeneous_onePointLindelof {B κ : Type} [TopologicalSpace B]
    {C : Set (SeqBridgeTree B)} [SeparableSpace C] [ContainsBetaNat C]
    (hκ_unc : ¬ Countable κ) [Nonempty κ] :
    ¬ HomogeneousSpace (PortProduct.Space (SeqPort.ports C) (OnePointLindelof κ)) := by
  intro hHom
  obtain ⟨y₀, hy₀⟩ := SeqPort.outside (C := C)
  obtain ⟨a₀⟩ := ‹Nonempty κ›
  let P := SeqPort.ports C
  let X := OnePointLindelof κ
  let z₀ : PortProduct.Space P X := PortProduct.glue P X (y₀, OnePointLindelof.pt a₀)
  let z₁ : PortProduct.Space P X := PortProduct.glue P X (y₀, OnePointLindelof.infty)
  obtain ⟨e, he⟩ := hHom.out z₀ z₁
  let U₀ : Set (PortProduct.Space P X) :=
    PortProduct.glue P X '' (Pᶜ ×ˢ ({OnePointLindelof.pt a₀} : Set X))
  have hP_open : IsOpen Pᶜ := (SeqPort.closed C P subset_rfl).isOpen_compl
  have hU₀_pre : PortProduct.glue P X ⁻¹' U₀ = Pᶜ ×ˢ ({OnePointLindelof.pt a₀} : Set X) := by
    ext p
    constructor
    · rintro ⟨q, ⟨hqP, hqX⟩, hEq⟩
      have := PortProduct.inj P X hqP hEq
      exact this ▸ ⟨hqP, hqX⟩
    · intro hp
      exact ⟨p, hp, rfl⟩
  have hU₀_open : IsOpen U₀ := by
    change IsOpen (PortProduct.glue P X ⁻¹' U₀)
    rw [hU₀_pre]
    exact hP_open.prod (OnePointLindelof.isOpen_singleton_pt a₀)
  have hz₀_mem : z₀ ∈ U₀ := ⟨(y₀, OnePointLindelof.pt a₀), ⟨hy₀, rfl⟩, rfl⟩
  have hU₀_sep : IsSeparable U₀ := by
    have : Nonempty C := ⟨y₀⟩
    have hPc_sep : IsSeparable Pᶜ := by
      refine ⟨Set.range (denseSeq C) ∩ Pᶜ, (countable_range _).mono Set.inter_subset_left, ?_⟩
      intro y hy
      rw [mem_closure_iff]
      intro O hOo hyO
      obtain ⟨n, hzO, hzP⟩ :=
        (denseRange_denseSeq C).exists_mem_open (hOo.inter hP_open) ⟨y, hyO, hy⟩
      exact ⟨denseSeq C n, hzO, ⟨n, rfl⟩, hzP⟩
    have hprod_sep : IsSeparable (Pᶜ ×ˢ ({OnePointLindelof.pt a₀} : Set X)) :=
      hPc_sep.prod (countable_singleton _).isSeparable
    exact hprod_sep.image (PortProduct.cont P X)
  let V : Set (PortProduct.Space P X) := e '' U₀
  have hV_open : IsOpen V := e.isOpenMap _ hU₀_open
  have hz₁_mem : z₁ ∈ V := ⟨z₀, hz₀_mem, he⟩
  have hV_sep : IsSeparable V := hU₀_sep.image e.continuous
  have hpre_open : IsOpen (PortProduct.glue P X ⁻¹' V) := hV_open.preimage (PortProduct.cont P X)
  have hpre_mem : (y₀, OnePointLindelof.infty) ∈ PortProduct.glue P X ⁻¹' V := hz₁_mem
  obtain ⟨W, O, hWo, hOo, hy₀W, hinfO, hWOsub⟩ := isOpen_prod_iff.mp hpre_open y₀ _ hpre_mem
  let W' := W ∩ Pᶜ
  have hW'o : IsOpen W' := hWo.inter hP_open
  have hy₀W' : y₀ ∈ W' := ⟨hy₀W, hy₀⟩
  let S : Set κ := {a : κ | OnePointLindelof.pt a ∈ O}
  have hSc_cnt : Sᶜ.Countable := by
    have hOc : Oᶜ.Countable := hOo hinfO
    refine hOc.preimage ?_
    intro a b hab
    exact Option.some_injective _ (congrArg OnePointLindelof.val hab)
  have hS_unc : ¬ S.Countable := by
    intro hS
    have huniv : (Set.univ : Set κ).Countable := by
      rw [← Set.union_compl_self S]
      exact hS.union hSc_cnt
    exact hκ_unc (Set.countable_univ_iff.mp huniv)
  let piece (a : S) : Set (PortProduct.Space P X) :=
    PortProduct.glue P X '' (W' ×ˢ ({OnePointLindelof.pt a.val} : Set X))
  have hpiece_pre (a : S) :
      PortProduct.glue P X ⁻¹' piece a = W' ×ˢ ({OnePointLindelof.pt a.val} : Set X) := by
    ext p
    constructor
    · rintro ⟨q, ⟨hqW, hqX⟩, hEq⟩
      have := PortProduct.inj P X hqW.2 hEq
      exact this ▸ ⟨hqW, hqX⟩
    · intro hp
      exact ⟨p, hp, rfl⟩
  have hpiece_open (a : S) : IsOpen (piece a) := by
    change IsOpen (PortProduct.glue P X ⁻¹' piece a)
    rw [hpiece_pre a]
    exact hW'o.prod (OnePointLindelof.isOpen_singleton_pt a.val)
  have hpiece_sub (a : S) : piece a ⊆ V := by
    rintro _ ⟨⟨y, x⟩, ⟨hyW', rfl⟩, rfl⟩
    exact hWOsub ⟨hyW'.1, a.property⟩
  have hpiece_ne (a : S) : (piece a).Nonempty :=
    ⟨PortProduct.glue P X (y₀, OnePointLindelof.pt a.val), ⟨(y₀, _), ⟨hy₀W', rfl⟩, rfl⟩⟩
  have hpiece_disj : Pairwise (fun a b : S ↦ Disjoint (piece a) (piece b)) := by
    intro a b hab
    refine Set.disjoint_left.mpr fun z hza hzb ↦ ?_
    obtain ⟨p, ⟨hpW, hpX⟩, rfl⟩ := hza
    obtain ⟨q, ⟨hqW, hqX⟩, hEq⟩ := hzb
    have hpq : q = p := PortProduct.inj P X hqW.2 hEq
    have hpt : OnePointLindelof.pt a.val = OnePointLindelof.pt b.val :=
      hpX.symm.trans ((congrArg Prod.snd hpq).symm.trans hqX)
    exact hab (Subtype.ext (Option.some_injective _ (congrArg OnePointLindelof.val hpt)))
  obtain ⟨D, hDcnt, hDsub⟩ := hV_sep
  have hmeet : ∀ a : S, ∃ d : D, d.val ∈ piece a := by
    intro a
    obtain ⟨z, hz⟩ := hpiece_ne a
    have hz_cl : z ∈ closure D := hDsub (hpiece_sub a hz)
    obtain ⟨d, hdP, hdD⟩ := mem_closure_iff.mp hz_cl (piece a) (hpiece_open a) hz
    exact ⟨⟨d, hdD⟩, hdP⟩
  choose g hg using hmeet
  have hg_inj : Function.Injective g := by
    intro a b hab
    by_contra hne
    exact Set.disjoint_left.mp (hpiece_disj hne) (hg a) (hab ▸ hg b)
  have : Countable D := hDcnt.to_subtype
  have hS_cnt : Countable S := hg_inj.countable
  exact hS_unc (Set.countable_coe_iff.mp hS_cnt)

theorem SeqThinFortissimoOmegaOneMeagre.not_homogeneous :
    ¬ HomogeneousSpace SeqThinFortissimoOmegaOneMeagre := by
  let : ContainsBetaNat ThinMeagre.Space := ThinMeagre.containsBetaNat
  exact not_homogeneous_onePointLindelof (fun h ↦ not_countable (α := OmegaOne) h)

theorem SeqThinFortissimoOmegaOneBaire.not_homogeneous :
    ¬ HomogeneousSpace SeqThinFortissimoOmegaOneBaire := by
  let : ContainsBetaNat ThinBaire.Space := ThinBaire.containsBetaNat
  exact not_homogeneous_onePointLindelof (fun h ↦ not_countable (α := OmegaOne) h)

theorem SeqThinFortissimoLargeMeagre.not_homogeneous :
    ¬ HomogeneousSpace SeqThinFortissimoLargeMeagre := by
  let : ContainsBetaNat ThinMeagre.Space := ThinMeagre.containsBetaNat
  exact not_homogeneous_onePointLindelof setSetReal_not_countable

theorem SeqThinFortissimoLargeBaire.not_homogeneous :
    ¬ HomogeneousSpace SeqThinFortissimoLargeBaire := by
  let : ContainsBetaNat ThinBaire.Space := ThinBaire.containsBetaNat
  exact not_homogeneous_onePointLindelof setSetReal_not_countable

end TopologyByExample.SeqThinFamily
