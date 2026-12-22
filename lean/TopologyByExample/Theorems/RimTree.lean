/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BiconnectedBridgeMainClosures
public import TopologyByExample.Theorems.LeafBundle002
public import TopologyByExample.Theorems.LeafBundle022
public import TopologyByExample.Theorems.LeafBundle028
public import TopologyByExample.Theorems.BridgePort
public import TopologyByExample.Theorems.ExtensionTransfers
public import TopologyByExample.Theorems.FactorTransfers
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.CompactHausdorffTransfers
public import TopologyByExample.Theorems.SparseTwin013

/-!
# Bridge trees of second category

On an extra punctured fan only points of height zero carry bridges.
Every nonempty clopen trace meets that rim. The rest of the fan gives
an open subspace of second category.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.BiconnectedBridge TopologyByExample.BiconnectedBridgeTree
open TopologyByExample.UltrafilterCorkscrew

namespace TopologyByExample.RimTree

variable {B : Type*}

/-- The ambient tree. -/
abbrev T (B : Type*) := BiconnectedBridgeTree (B ⊕ Z)

/-- The vertices at which a bridge is retained. -/
def active : T B → Prop
  | .apex _ | .base (.inl _) => True
  | .base (.inr z) => z ∈ rim
  | .child w _ => active w

/-- Keep the initial fan and all vertices reached from its rim or the other roots. -/
def carrier (B : Type*) : Set (BiconnectedBridgeTree (B ⊕ Z)) :=
  {w | active w} ∪ range (base ∘ Sum.inr)

/-- The bridge tree with an extra fan attached along its rim. -/
abbrev Tree (B : Type*) := ↥(carrier B)

private def fan (z : Z) : Tree B := ⟨base (.inr z), Or.inr (mem_range_self z)⟩

private def seed (b : B) : Tree B := ⟨base (.inl b), Or.inl trivial⟩

variable [TopologicalSpace B]

private theorem closed_active : IsClosed {w : T B | active w} := by
  rw [BiconnectedBridgeTree.isClosed_iff]
  constructor
  · rw [isClosed_sum_iff]
    exact ⟨isClosed_univ, closed_rim⟩
  · intro w
    by_cases h : active w
    · suffices copy w ⁻¹' {z | active z} = Set.univ by rw [this]; exact isClosed_univ
      apply eq_univ_of_forall
      intro z
      change active (copy w z)
      rcases bridge_cases z with rfl | ⟨n,rfl⟩ | ⟨a,rfl⟩ <;> simp [active,h]
    · apply isClosed_of_subset_ports
      intro z hz
      change active (copy w z) at hz
      rcases bridge_cases z with rfl | ⟨n,rfl⟩ | ⟨a,rfl⟩
      · exact mem_insert _ _
      · exact Or.inr (mem_range_self n)
      · rw [copy_ord] at hz
        exact (h hz).elim

private theorem closed : IsClosed (carrier B) :=
  closed_active.union (isClosedEmbedding_base.comp IsClosedEmbedding.inr).isClosed_range

private theorem emb : IsClosedEmbedding (seed (B := B)) :=
  IsClosedEmbedding.of_comp (hg := IsEmbedding.subtypeVal)
    (isClosedEmbedding_base.comp IsClosedEmbedding.inl)

private theorem fan_emb : IsClosedEmbedding (fan (B := B)) :=
  IsClosedEmbedding.of_comp (hg := IsEmbedding.subtypeVal)
    (isClosedEmbedding_base.comp IsClosedEmbedding.inr)

private theorem conn : PreconnectedSpace (Tree B) := by
  let g : {w : T B // active w} → Tree B := fun w ↦ ⟨w.val,Or.inl w.property⟩
  have cg : Continuous g := continuous_subtypeVal.subtype_mk _
  have : PreconnectedSpace {w : T B // active w} :=
    preconnected_descendants (S := {w : T B | active w}) (fun h _ ↦ h) univ_mem
  have hit {V : Set (Tree B)} (hv : IsClopen V) (hn : V.Nonempty) :
      (g ⁻¹' V).Nonempty := by
    obtain ⟨⟨x,hx⟩,h⟩ := hn
    rcases hx with ha | ⟨z,rfl⟩
    · exact ⟨⟨x,ha⟩,h⟩
    · obtain ⟨u,hu,hr⟩ := clopen_hits_rim (hv.preimage fan_emb.continuous) ⟨z,h⟩
      exact ⟨⟨base (.inr u),hr⟩,hu⟩
  apply preconnectedSpace_iff_clopen.mpr
  intro V hv
  by_contra! h
  obtain ⟨w,hw⟩ := hit hv.compl (nonempty_compl.mpr h.2)
  exact hw ((hv.preimage cg).eq_univ (hit hv h.1) ▸ mem_univ w :
    w ∈ g ⁻¹' V)

/-- For a totally disconnected seed the tree is biconnected. -/
theorem bic [TotallyDisconnectedSpace B] : BiconnectedSpace (Tree B) := by
  have : BiconnectedSpace (T B) := BiconnectedBridgeTree.biconnectedSpace
  exact biconnectedSpace_of_isPreconnected (isPreconnected_iff_preconnectedSpace.mpr conn)

/-- A subtree avoiding any specified vertex still contains almost every apex. -/
theorem noPoint : ¬HasDispersionPoint (Tree B) := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  let S := {w : T B | active w} \ ancestors p.val
  have hf := (finite_ancestors p.val).preimage apex_injective.injOn
  have hc : IsPreconnected S := isPreconnected_iff_preconnectedSpace.mpr
    (preconnected_descendants (fun hw _ ↦ ⟨hw.1, fun h ↦ hw.2 (parent_mem_ancestors_of_child h)⟩)
      (mem_of_superset (mem_freeU_of_cofinite (show (apex ⁻¹' ancestors p.val)ᶜᶜ.Finite
        from by simpa using hf)) fun _ hn ↦ ⟨trivial,hn⟩))
  have hsub : S ⊆ carrier B := fun _ h ↦ Or.inl h.1
  have he : IsPreconnected (Subtype.val ⁻¹' S : Set (Tree B)) :=
    IsInducing.subtypeVal.isPreconnected_image.mp (by
      rwa [Subtype.image_preimage_val, inter_eq_right.mpr hsub])
  have hs := hp (Subtype.val ⁻¹' S) (fun x hx hxp ↦
    hx.2 ((show x = p from hxp).symm ▸ self_mem_ancestors p.val)) he
  have hi := Set.infinite_univ.sdiff hf
  obtain ⟨n, hn⟩ := hi.nonempty
  obtain ⟨m, hm, hmn⟩ := (hi.sdiff (finite_singleton n)).nonempty
  let a (j : ℕ) : Tree B := ⟨apex j, Or.inl trivial⟩
  have hm' : a m ∈ Subtype.val ⁻¹' S := ⟨trivial,hm.2⟩
  have hn' : a n ∈ Subtype.val ⁻¹' S := ⟨trivial,hn.2⟩
  exact hmn (apex_injective (congrArg Subtype.val (hs hm' hn')))

/-- The open part of the extra fan is of second category. -/
theorem second : ¬IsMeagre (Set.univ : Set (Tree B)) := by
  intro h
  let f : ↥(rimᶜ : Set Z) → Tree B := fan ∘ Subtype.val
  have hf : IsOpenEmbedding f := by
    refine ⟨fan_emb.isEmbedding.comp IsEmbedding.subtypeVal, ?_⟩
    have eq : range f = (Subtype.val : Tree B → T B) ⁻¹' {w | active w}ᶜ := by
      ext x
      constructor
      · rintro ⟨z,rfl⟩
        exact z.property
      · rintro hn
        obtain ⟨x,hx⟩ := x
        rcases hx with ha | ⟨z,rfl⟩
        · exact (hn ha).elim
        · exact ⟨⟨z,hn⟩,rfl⟩
    rw [eq]
    exact closed_active.isOpen_compl.preimage continuous_subtypeVal
  have hm : IsMeagre (Set.univ : Set ↥(rimᶜ : Set Z)) := by
    simpa using h.preimage_of_isOpenMap hf.continuous hf.isOpenMap
  have hm' := IsInducing.subtypeVal.isMeagre_image hm
  rw [image_univ, Subtype.range_coe] at hm'
  exact second_rim hm'

/-- The inherited countable dispersion set. -/
theorem cds [TotallyDisconnectedSpace B] : HasCountableDispersionSet (Tree B) := by
  have : HasCountableDispersionSet (T B) := BiconnectedBridgeTree.hasCountableDispersionSet
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := T B)
  refine ⟨Subtype.val ⁻¹' D, hd.preimage Subtype.val_injective, fun t hsub hc x hx y hy ↦ ?_⟩
  exact Subtype.ext (ht _ (image_subset_iff.mpr hsub)
    (hc.image Subtype.val continuous_subtypeVal.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

/-- No more points than in the original tree. -/
theorem size : #(Tree B) = max (#B) 𝔠 := by
  apply le_antisymm
  · refine (mk_set_le _).trans ?_
    simp only [cardinality_eq_max, mk_sum, lift_uzero]
    have hz : #Z ≤ 𝔠 := (mk_set_le _).trans_eq (by simp [mk_prod, mk_real, continuum_mul_self])
    refine max_le ((add_le_add le_rfl ((lift_le.mpr hz).trans_eq lift_continuum)).trans ?_)
      (le_max_right _ _)
    exact (add_le_add (le_max_left _ _) (le_max_right _ _)).trans_eq
      (add_eq_self (aleph0_le_continuum.trans (le_max_right _ _)))
  · refine max_le (mk_le_of_injective (emb (B := B)).injective) ?_
    let f (z : BiconnectedBridge.Ord) : Tree B :=
      ⟨child (apex 0) z,Or.inl trivial⟩
    have hi : Function.Injective f := fun x y h ↦ (child.inj (congrArg Subtype.val h)).2
    simpa [mk_ord_eq_continuum] using lift_mk_le_lift_mk_of_injective hi

/-- The input is closed in the tree. -/
theorem lind [LindelofSpace (Tree B)] : LindelofSpace B := by
  rw [← isLindelof_univ_iff, emb.isInducing.isLindelof_iff, image_univ]
  exact emb.isClosed_range.isLindelof

/-- Countable tightness is inherited from the seed. -/
theorem tight [CountablyTightSpace B] : CountablyTightSpace (Tree B) := by
  have : CountablyTightSpace (B ⊕ Z) := CompactHausdorff.countablyTightSpace_sum_iff.mpr
    ⟨inferInstance, CompactHausdorff.sequential_countablyTight⟩
  have : CountablyTightSpace (T B) := BiconnectedBridgeTree.countablyTightSpace
  exact countablyTightSpace_of_isInducing IsInducing.subtypeVal

/-- Countable tightness passes back to the seed. -/
theorem tightBack [CountablyTightSpace (Tree B)] : CountablyTightSpace B :=
  countablyTightSpace_of_isInducing emb.isInducing

/-- Complete normality is equivalent on the seed and on its tree. -/
theorem cn : CompletelyNormalSpace (Tree B) ↔ CompletelyNormalSpace B := by
  constructor
  · intro h
    exact emb.isInducing.completelyNormalSpace
  · intro h
    have : CompletelyNormalSpace (T B) := BiconnectedBridgeTree.completelyNormalSpace
    exact IsInducing.subtypeVal.completelyNormalSpace

/-- Perfect normality is equivalent on the seed and on its tree. -/
theorem pn : PerfectlyNormalSpace (Tree B) ↔ PerfectlyNormalSpace B := by
  constructor
  · intro h
    exact emb.isInducing.perfectlyNormalSpace
  · intro h
    have : NormalSpace (T B) := BiconnectedBridgeTree.normalSpace
    have : PerfectlyNormalSpace (T B) := ⟨fun {_} hs ↦ closed_gdelta hs⟩
    exact IsInducing.subtypeVal.perfectlyNormalSpace

/-- Normality passes to the closed subtree. -/
theorem normal [NormalSpace B] : NormalSpace (Tree B) := by
  have : NormalSpace (T B) := BiconnectedBridgeTree.normalSpace
  exact closed.isClosedEmbedding_subtypeVal.normalSpace

variable [T1Space B]

private def bridge (z : BiconnectedBridge.Space) : Tree B :=
  ⟨copy (base (.inr p)) z, by
    rcases bridge_cases z with rfl | ⟨n,rfl⟩ | ⟨a,rfl⟩
    · rw [copy_neg]; exact Or.inl (show p ∈ rim from rfl)
    · rw [copy_topPt]; exact Or.inl trivial
    · rw [copy_ord]; exact Or.inl (show p ∈ rim from rfl)⟩

private theorem eb : IsClosedEmbedding (bridge (B := B)) :=
  IsClosedEmbedding.of_comp (hg := IsEmbedding.subtypeVal)
    (isClosedEmbedding_copy_base (.inr p : B ⊕ Z))

/-- The bridge at the foot rules out sequentiality. -/
theorem notSeq : ¬SequentialSpace (Tree B) :=
  fun _ ↦ bridge_not_sequential (PointExtension.sequential_closed (eb (B := B)))

/-- A row contains a convergent sequence with distinct terms. -/
theorem notSD : ¬SequentiallyDiscreteSpace (Tree B) :=
  not_sequentiallyDiscrete_of_bridge eb.continuous eb.injective

/-- Singleton complements are open. -/
theorem t1 : T1Space (Tree B) := by
  have : T1Space (T B) := BiconnectedBridgeTree.t1Space
  infer_instance

/-- The tree is a closed subspace of the full paracompact tree. -/
theorem para [NormalSpace B] [ParacompactSpace B] : ParacompactSpace (Tree B) := by
  have : ParacompactSpace (T B) := BiconnectedBridgeTree.paracompactSpace
  exact closed.isClosedEmbedding_subtypeVal.paracompactSpace

end TopologyByExample.RimTree
