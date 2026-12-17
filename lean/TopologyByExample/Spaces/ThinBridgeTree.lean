/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BridgeClassical
public import TopologyByExample.Theorems.BridgeClassicalProfiles
public import TopologyByExample.Theorems.ConvergentFreeSequence
public import TopologyByExample.Theorems.HereditarySeparability
public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.TinyBundle059
public import TopologyByExample.Theorems.TinyBundle068
public import TopologyByExample.Theorems.BiconnectedBridgeMainClosures
public import TopologyByExample.Theorems.FrechetCWBaire
public import TopologyByExample.Theorems.LeafBundle022
public import TopologyByExample.Theorems.TinyBundle010
public import TopologyByExample.Theorems.ClosedCoverTransfers
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.FactorTransfers

/-!
# A separable Lindelöf biconnected space without a dispersion point

Attach a bridge only at the members of a countable set of parents, chosen densely
in every retained bridge. Even after removing a finite ancestor chain, every
nonempty relatively open set still meets this set of parents.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.BiconnectedBridge TopologyByExample.UltrafilterCorkscrew
open TopologyByExample.BiconnectedBridgeTree

namespace TopologyByExample.ThinBridgeTree

/-- Ambient tree over a point. -/
abbrev T := BiconnectedBridgeTree Unit

instance sep : SeparableSpace BiconnectedBridge.Space := by
  apply isSeparable_univ_iff.mp
  have he : (Set.univ : Set BiconnectedBridge.Space) =
      {neg} ∪ ⋃ n, range (slice n) := by
    refine eq_univ_of_forall (s := {neg} ∪ ⋃ n, range (slice n)) ?_ |>.symm
    intro x
    rcases eq_neg_or_slice x with rfl | ⟨n, z, rfl⟩
    · exact Or.inl rfl
    · exact Or.inr (mem_iUnion.mpr ⟨n, mem_range_self z⟩)
  rw [he]
  exact (countable_singleton _).isSeparable.union
    (IsSeparable.iUnion fun i ↦ isSeparable_range (continuous_slice i))

instance : Nonempty BiconnectedBridge.Space := ⟨neg⟩
/-- All initial vertices. -/
def gen (a : Unit ⊕ ℕ) : T := Sum.elim base apex a

/-- The countable family of attachment points. -/
def parents : Set T := by
  exact range (fun a : (Unit ⊕ ℕ) × List (denseSeq BiconnectedBridge.Space '' Set.univ) ↦
    a.2.foldl (fun w z ↦ copy w z.val) (gen a.1))

private theorem count : parents.Countable := by
  have := (countable_univ.image (denseSeq BiconnectedBridge.Space)).to_subtype
  exact countable_range _

private theorem init (a : Unit ⊕ ℕ) : gen a ∈ parents := ⟨(a, []), rfl⟩

/-- The union of the retained bridges. -/
def carrier : Set T := ⋃ w ∈ parents, range (copy w)

private theorem included {w : T} (hw : w ∈ parents) (z : BiconnectedBridge.Space) :
    copy w z ∈ carrier := mem_iUnion₂.mpr ⟨w, hw, mem_range_self z⟩

private theorem sub : parents ⊆ carrier := fun w hw ↦ copy_neg w ▸ included hw neg

private theorem approx : carrier ⊆ closure parents := by
  intro x hx
  obtain ⟨w, hw, z, rfl⟩ := mem_iUnion₂.mp hx
  have h : Dense (denseSeq BiconnectedBridge.Space '' Set.univ) := by
    rw [image_univ]
    exact denseRange_denseSeq _
  refine closure_mono ?_ (image_closure_subset_closure_image (continuous_copy w)
    (mem_image_of_mem _ (h z)))
  rintro _ ⟨y, hy, rfl⟩
  obtain ⟨⟨a, l⟩, rfl⟩ := hw
  refine ⟨(a, l ++ [⟨y, hy⟩]), ?_⟩
  simp [List.foldl_append]

private instance : T1Space T := BiconnectedBridgeTree.t1Space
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
  have hchild {w : T} (hw : w ∈ S) (hp : w ∈ parents) (r : BiconnectedBridge.Ord) :
      child w r ∈ S := ⟨copy_ord w r ▸ included hp r.val, fun h ↦ hw.2 (hc h)⟩
  have hD : {n : ℕ | apex n ∈ S} ∈ freeU := by
    refine mem_of_superset (mem_freeU_of_cofinite (s := (apex ⁻¹' F)ᶜ) ?_) ?_
    · rw [compl_compl]
      exact hf.preimage apex_injective.injOn
    · exact fun n hn ↦ ⟨sub (init (.inr n)), hn⟩
  rw [isPreconnected_iff_preconnectedSpace]
  classical
  let D := {n : ℕ | (apex n : T) ∈ S}
  have visit {V : Set S} (hV : IsClopen V) (w : S) (hw : w ∈ V) (hp : w.val ∈ parents) :
      {n | ∃ hn : n ∈ D, (⟨apex n, hn⟩ : S) ∈ V} ∈ freeU := by
    let φ (z : keep D) : S := ⟨copy w.val z.val, by
      rcases bridge_cases z.val with hz | ⟨n, hz⟩ | ⟨r, hz⟩
      · rw [hz, copy_neg]; exact w.property
      · rw [hz, copy_topPt]
        exact (show topPt n ∈ keep D by simpa only [← hz] using z.property)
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

/-- The bridge tree with a countable dense family of parents. -/
abbrev Thin := ↥carrier

instance : BiconnectedSpace Thin := by
  have : BiconnectedSpace T := BiconnectedBridgeTree.biconnectedSpace
  exact biconnectedSpace_of_isPreconnected
    (show IsPreconnected carrier by simpa using connected finite_empty (by simp))

/-- Removing a vertex and its ancestors leaves a connected set including almost all apexes. -/
theorem noPoint : ¬ HasDispersionPoint Thin := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  let S := carrier \ ancestors p.val
  have hc : IsPreconnected S := connected (finite_ancestors _) parent_mem_ancestors_of_child
  have hsub : S ⊆ carrier := sdiff_subset
  have he : IsPreconnected (Subtype.val ⁻¹' S : Set Thin) :=
    IsInducing.subtypeVal.isPreconnected_image.mp (by
      rwa [Subtype.image_preimage_val, inter_eq_right.mpr hsub])
  have hs := hp (Subtype.val ⁻¹' S) (fun x hx hxp ↦
    hx.2 ((show x = p from hxp).symm ▸ self_mem_ancestors p.val)) he
  have hf := (finite_ancestors p.val).preimage apex_injective.injOn
  have hi := Set.infinite_univ.sdiff hf
  obtain ⟨n, hn⟩ := hi.nonempty
  obtain ⟨m, hm, hmn⟩ := (hi.sdiff (finite_singleton n)).nonempty
  let a (j : ℕ) : Thin := ⟨apex j, sub (init (.inr j))⟩
  have hm' : a m ∈ Subtype.val ⁻¹' S := ⟨(a m).property, hm.2⟩
  have hn' : a n ∈ Subtype.val ⁻¹' S := ⟨(a n).property, hn.2⟩
  exact hmn (apex_injective (congrArg Subtype.val (hs hm' hn')))

instance : LindelofSpace Thin :=
  isLindelof_iff_lindelofSpace.mp
    (count.isLindelof_biUnion fun w _ ↦ isLindelof_range (continuous_copy w))

instance : SeparableSpace Thin := separableSpace_coe_of_subset_closure count sub approx

instance : CountablyTightSpace Thin := by
  have : CountablyTightSpace Unit := CompactHausdorff.sequential_countablyTight
  have : CountablyTightSpace T := BiconnectedBridgeTree.countablyTightSpace
  exact countablyTightSpace_of_isInducing IsInducing.subtypeVal

instance : PerfectlyNormalSpace Thin := by
  have : NormalSpace T := BiconnectedBridgeTree.normalSpace
  have : PerfectlyNormalSpace T := ⟨fun {_} hs ↦ closed_gdelta hs⟩
  infer_instance

instance : T1Space Thin := inferInstanceAs (T1Space ↥carrier)

private def embed (z : BiconnectedBridge.Space) : Thin :=
  ⟨copy (base ()) z, included (init (.inl ())) z⟩

private theorem emb : IsClosedEmbedding embed :=
  IsClosedEmbedding.of_comp (hg := IsEmbedding.subtypeVal) (isClosedEmbedding_copy_base ())

/-- The full bridge over the initial point is closed. -/
theorem notSeq : ¬ SequentialSpace Thin :=
  fun _ ↦ bridge_not_sequential (PointExtension.sequential_closed emb)

/-- An ordinary row still supplies a convergent sequence. -/
theorem notSD : ¬ SequentiallyDiscreteSpace Thin :=
  not_sequentiallyDiscrete_of_bridge emb.continuous emb.injective

/-- The bridge has continuum many ordinary points. -/
theorem size : #Thin = 𝔠 := by
  refine le_antisymm ((mk_set_le _).trans_eq (cardinality_eq_continuum ?_)) ?_
  · simpa using (one_le_aleph0.trans aleph0_le_continuum : (1 : Cardinal.{0}) ≤ 𝔠)
  rw [← mk_ord_eq_continuum]
  exact mk_le_of_injective (emb.injective.comp Subtype.val_injective)

instance : HasCountableDispersionSet Thin := by
  have : HasCountableDispersionSet T := BiconnectedBridgeTree.hasCountableDispersionSet
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := T)
  refine ⟨Subtype.val ⁻¹' D, hd.preimage Subtype.val_injective, fun t hsub hc x hx y hy ↦ ?_⟩
  exact Subtype.ext (ht _ (image_subset_iff.mpr hsub)
    (hc.image Subtype.val continuous_subtypeVal.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

private theorem closedDepth (n : ℕ) : IsClosed {x : T | x.depth ≤ n} := by
  rw [BiconnectedBridgeTree.isClosed_iff]
  refine ⟨by simp [preimage, depth], fun w ↦ ?_⟩
  by_cases h : w.depth + 1 ≤ n
  · have he : copy w ⁻¹' {x : T | x.depth ≤ n} = Set.univ := by
      apply eq_univ_of_forall
      intro x
      rcases bridge_cases x with rfl | ⟨i, rfl⟩ | ⟨u, rfl⟩
      · rw [mem_preimage, copy_neg]
        exact (Nat.le_succ _).trans h
      · rw [mem_preimage, copy_topPt]
        exact Nat.zero_le _
      · rw [mem_preimage, copy_ord]
        exact h
    rw [he]
    exact isClosed_univ
  · apply isClosed_of_subset_ports
    intro x hx
    rcases bridge_cases x with rfl | ⟨i, rfl⟩ | ⟨u, rfl⟩
    · exact Or.inl rfl
    · exact Or.inr (mem_range_self _)
    · rw [mem_preimage, copy_ord] at hx
      exact (h hx).elim

private theorem high (U : Set T) (ho : IsOpen U) (x : T) (hx : x ∈ carrier) (hu : x ∈ U)
    (n : ℕ) : ∃ y ∈ U, y ∈ carrier ∧ n ≤ y.depth := by
  induction n with
  | zero => exact ⟨x, hu, hx, Nat.zero_le _⟩
  | succ n ih =>
    obtain ⟨y, hy, hc, hn⟩ := ih
    have hl : IsOpen {w : T | n ≤ depth w} := by
      cases n with
      | zero => simp
      | succ m =>
        convert (closedDepth m).isOpen_compl using 1
        ext
        simp
    obtain ⟨z, ⟨hz, hm⟩, hp⟩ := mem_closure_iff.mp (approx hc)
      _ (ho.inter hl) ⟨hy, hn⟩
    obtain ⟨r, hr, _⟩ := exists_child_in_open_sdiff ho hz isClosed_empty (notMem_empty neg)
    exact ⟨child z r, hr, copy_ord z r ▸ included hp r.val, Nat.succ_le_succ hm⟩

/-- No nonempty open set has bounded depth. -/
theorem meagre : IsMeagre (Set.univ : Set Thin) := by
  let A (n : ℕ) := {x : Thin | x.val.depth ≤ n}
  have h (n : ℕ) : IsNowhereDense (A n) := by
    have hc : IsClosed (A n) := (closedDepth n).preimage continuous_subtypeVal
    rw [IsNowhereDense, hc.closure_eq]
    refine eq_empty_iff_forall_notMem.mpr fun x hx ↦ ?_
    obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := A n))
    rw [← he] at hx
    obtain ⟨y, hy, hc', hm⟩ := high U hu x.val x.property hx (n + 1)
    have hi : (⟨y, hc'⟩ : Thin) ∈ interior (A n) := by rw [← he]; exact hy
    exact Nat.not_succ_le_self n (hm.trans (interior_subset hi))
  exact (isMeagre_iUnion fun n ↦ (h n).isMeagre).mono fun x _ ↦
    mem_iUnion.mpr ⟨x.val.depth, Nat.le_refl _⟩

instance : Nonempty Thin := ⟨⟨base (), sub (init (.inl ()))⟩⟩

end TopologyByExample.ThinBridgeTree
