/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBridgeTree
public import TopologyByExample.Theorems.BridgePort

/-!
# A thin bridge tree attached to the rim of a punctured fan

Keep the bridges generated from the apexes and the feet of endpoint legs,
then adjoin the whole parameter space of the fan. Its off-rim part is open,
but every nonempty clopen set meets the union of the retained bridges.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal
open TopologyByExample.BiconnectedBridge TopologyByExample.UltrafilterCorkscrew
open TopologyByExample.BiconnectedBridgeTree

namespace TopologyByExample.ThinRim

/-- The ambient bridge tree over the punctured fan. -/
abbrev T := BiconnectedBridgeTree Z

private theorem rim_count : rim.Countable := by
  have h : (fun z : Z ↦ z.val.1) '' rim ⊆ KnasterKuratowski.endpoints := by
    rintro _ ⟨z, hz, rfl⟩
    exact z.property.2.2.mpr ⟨0, Rat.cast_zero.trans (show z.val.2 = 0 from hz).symm⟩
  refine countable_of_injective_of_countable_image ?_
    (KnasterKuratowski.countable_endpoints.mono h)
  intro z hz y hy he
  exact Subtype.ext (Prod.ext he ((show z.val.2 = 0 from hz).trans (show y.val.2 = 0 from hy).symm))

/-- Starting points for generating bridges. -/
def gen (a : ↥rim ⊕ ℕ) : T := Sum.elim (fun z ↦ base z.val) apex a

/-- One step in selecting parents. -/
def step (w : T) (n : ℕ) : T := copy w (denseSeq BiconnectedBridge.Space n)

/-- All points obtained by finitely many steps. -/
def parents : Set T := range fun a : (↥rim ⊕ ℕ) × List ℕ ↦ a.2.foldl step (gen a.1)

private theorem count : parents.Countable := by
  have := rim_count.to_subtype
  exact countable_range _

private theorem init (a : ↥rim ⊕ ℕ) : gen a ∈ parents := ⟨(a, []), rfl⟩

/-- The union of the retained bridges. -/
def forest : Set T := ⋃ w ∈ parents, range (copy w)

private theorem included {w : T} (hw : w ∈ parents) (z : BiconnectedBridge.Space) :
    copy w z ∈ forest := mem_iUnion₂.mpr ⟨w, hw, mem_range_self z⟩

private theorem sub : parents ⊆ forest := fun w hw ↦ copy_neg w ▸ included hw neg

private theorem approx : forest ⊆ closure parents := by
  intro x hx
  obtain ⟨w, hw, z, rfl⟩ := mem_iUnion₂.mp hx
  refine closure_mono ?_ (image_closure_subset_closure_image (continuous_copy w)
    (mem_image_of_mem _ (denseRange_denseSeq _ z)))
  rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩
  obtain ⟨⟨a, l⟩, rfl⟩ := hw
  exact ⟨(a, l ++ [n]), by simp [List.foldl_append, step]⟩

private instance : T1Space T := BiconnectedBridgeTree.t1Space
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

private def valid : T → Prop
  | base z => z ∈ rim
  | apex _ => True
  | child w _ => w ∈ parents

private theorem valid_copy {w : T} (hw : w ∈ parents) (hv : valid w)
    (z : BiconnectedBridge.Space) : valid (copy w z) := by
  rcases bridge_cases z with rfl | ⟨n, rfl⟩ | ⟨r, rfl⟩
  · rwa [copy_neg]
  · rw [copy_topPt]; trivial
  · rw [copy_ord]; exact hw

private theorem valid_forest {x : T} (hx : x ∈ forest) : valid x := by
  obtain ⟨w, hw, z, rfl⟩ := mem_iUnion₂.mp hx
  refine valid_copy hw ?_ z
  clear hx
  obtain ⟨⟨a, l⟩, rfl⟩ := hw
  change valid (l.foldl step (gen a))
  induction l using List.reverseRecOn with
  | nil =>
    cases a with
    | inl b => exact b.property
    | inr n => trivial
  | append_singleton l n ih =>
    rw [List.foldl_append]
    exact valid_copy ⟨(a, l), rfl⟩ ih _

private theorem on_base (z : Z) : base z ∈ forest ↔ z ∈ rim :=
  ⟨fun h ↦ valid_forest h, fun h ↦ sub (init (.inl ⟨z, h⟩))⟩

private theorem closed_forest : IsClosed forest := by
  refine BiconnectedBridgeTree.isClosed_iff.mpr ⟨?_, fun w ↦ ?_⟩
  · rw [show base ⁻¹' forest = rim from Set.ext on_base]
    exact closed_rim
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

/-- Attach the whole initial base along the rim. -/
def carrier : Set T := forest ∪ range base

/-- The resulting subspace. -/
abbrev Thin := ↥carrier

private def foot (z : Z) : Thin := ⟨base z, Or.inr (mem_range_self z)⟩

private theorem cont_foot : Continuous foot := continuous_base.subtype_mk _

private theorem meets {V : Set Thin} (hv : IsClopen V) (hn : V.Nonempty) :
    ∃ x ∈ V, x.val ∈ forest := by
  obtain ⟨⟨x, hx⟩, h⟩ := hn
  rcases hx with hx | ⟨z, rfl⟩
  · exact ⟨_, h, hx⟩
  obtain ⟨y, hy, hr⟩ := clopen_hits_rim (hv.preimage cont_foot) ⟨z, h⟩
  exact ⟨foot y, hy, (on_base y).mpr hr⟩

instance : BiconnectedSpace Thin := by
  have : BiconnectedSpace T := BiconnectedBridgeTree.biconnectedSpace
  apply biconnectedSpace_of_isPreconnected
  rw [isPreconnected_iff_preconnectedSpace, preconnectedSpace_iff_clopen]
  intro V hV
  by_contra! hn
  obtain ⟨x, hx, px⟩ := meets hV hn.1
  obtain ⟨y, hy, py⟩ := meets hV.compl (Set.nonempty_compl.mpr hn.2)
  have h : IsPreconnected forest := by simpa using connected finite_empty (by simp)
  have : PreconnectedSpace forest := isPreconnected_iff_preconnectedSpace.mp h
  let f : ↥forest → Thin := Set.inclusion subset_union_left
  have hf : Continuous f := continuous_subtypeVal.subtype_mk _
  rcases isClopen_iff.mp (hV.preimage hf) with he | he
  · exact (show ⟨x.val, px⟩ ∉ f ⁻¹' V by rw [he]; simp) hx
  · exact hy (show ⟨y.val, py⟩ ∈ f ⁻¹' V by rw [he]; simp)

/-- Removing a vertex and its ancestors leaves a connected set including almost all apexes. -/
theorem noPoint : ¬ HasDispersionPoint Thin := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  let S := forest \ ancestors p.val
  have hc : IsPreconnected S := connected (finite_ancestors _) parent_mem_ancestors_of_child
  have hsub : S ⊆ carrier := sdiff_subset.trans subset_union_left
  have he : IsPreconnected (Subtype.val ⁻¹' S : Set Thin) :=
    IsInducing.subtypeVal.isPreconnected_image.mp (by
      rwa [Subtype.image_preimage_val, inter_eq_right.mpr hsub])
  have hs := hp (Subtype.val ⁻¹' S) (fun x hx hxp ↦
    hx.2 ((show x = p from hxp).symm ▸ self_mem_ancestors p.val)) he
  have hf := (finite_ancestors p.val).preimage apex_injective.injOn
  have hi := Set.infinite_univ.sdiff hf
  obtain ⟨n, hn⟩ := hi.nonempty
  obtain ⟨m, hm, hmn⟩ := (hi.sdiff (finite_singleton n)).nonempty
  let a (j : ℕ) : Thin := ⟨apex j, Or.inl (sub (init (.inr j)))⟩
  have hm' : a m ∈ Subtype.val ⁻¹' S := ⟨sub (init (.inr m)), hm.2⟩
  have hn' : a n ∈ Subtype.val ⁻¹' S := ⟨sub (init (.inr n)), hn.2⟩
  exact hmn (apex_injective (congrArg Subtype.val (hs hm' hn')))

instance : LindelofSpace Thin :=
  isLindelof_iff_lindelofSpace.mp
    ((count.isLindelof_biUnion fun w _ ↦ isLindelof_range (continuous_copy w)).union
      (isLindelof_range continuous_base))

instance : SeparableSpace Thin := by
  let D := range (denseSeq Z)
  have h : Dense D := denseRange_denseSeq _
  refine separableSpace_coe_of_subset_closure (count.union ((countable_range (denseSeq Z)).image
    (base (B := Z)))) (union_subset_union sub (image_subset_range _ _)) ?_
  rw [closure_union]
  refine union_subset_union approx ?_
  rintro _ ⟨z, rfl⟩
  exact image_closure_subset_closure_image continuous_base (mem_image_of_mem _ (h z))

instance : CountablyTightSpace Thin := by
  have : CountablyTightSpace Z := CompactHausdorff.sequential_countablyTight
  have : CountablyTightSpace T := BiconnectedBridgeTree.countablyTightSpace
  exact countablyTightSpace_of_isInducing IsInducing.subtypeVal

instance : PerfectlyNormalSpace Thin := by
  have : NormalSpace T := BiconnectedBridgeTree.normalSpace
  have : PerfectlyNormalSpace T := ⟨fun {_} hs ↦ closed_gdelta hs⟩
  infer_instance

instance : T1Space Thin := inferInstanceAs (T1Space ↥carrier)

private def embed (z : BiconnectedBridge.Space) : Thin :=
  ⟨copy (base p) z, Or.inl (included (init (.inl ⟨p, rfl⟩)) z)⟩

private theorem emb : IsClosedEmbedding embed :=
  IsClosedEmbedding.of_comp (hg := IsEmbedding.subtypeVal) (isClosedEmbedding_copy_base p)

/-- The full bridge over the initial point is closed. -/
theorem notSeq : ¬ SequentialSpace Thin :=
  fun _ ↦ bridge_not_sequential (PointExtension.sequential_closed emb)

/-- An ordinary row still supplies a convergent sequence. -/
theorem notSD : ¬ SequentiallyDiscreteSpace Thin :=
  not_sequentiallyDiscrete_of_bridge emb.continuous emb.injective

/-- The bridge has continuum many ordinary points. -/
theorem size : #Thin = 𝔠 := by
  refine le_antisymm ((mk_set_le _).trans_eq (cardinality_eq_continuum ?_)) ?_
  · exact (mk_set_le _).trans_eq (by simp [mk_prod, mk_real, continuum_mul_self])
  rw [← mk_ord_eq_continuum]
  exact mk_le_of_injective (emb.injective.comp Subtype.val_injective)

instance : HasCountableDispersionSet Thin := by
  have : HasCountableDispersionSet T := BiconnectedBridgeTree.hasCountableDispersionSet
  obtain ⟨D, hd, ht⟩ := HasCountableDispersionSet.exists_set (X := T)
  refine ⟨Subtype.val ⁻¹' D, hd.preimage Subtype.val_injective, fun t hsub hc x hx y hy ↦ ?_⟩
  exact Subtype.ext (ht _ (image_subset_iff.mpr hsub)
    (hc.image Subtype.val continuous_subtypeVal.continuousOn)
    (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

instance : Nonempty Thin := ⟨foot p⟩

/-- The part above height zero is open and retains the topology of the punctured fan. -/
theorem second : ¬ IsMeagre (Set.univ : Set Thin) := by
  let f : ↥(rimᶜ : Set Z) → Thin := foot ∘ Subtype.val
  have he : IsEmbedding foot :=
    IsEmbedding.of_comp cont_foot continuous_subtypeVal isClosedEmbedding_base.isEmbedding
  have hf : IsOpenEmbedding f := by
    refine ⟨he.comp IsEmbedding.subtypeVal, ?_⟩
    have hr : range f = Subtype.val ⁻¹' forestᶜ := by
      ext x
      constructor
      · rintro ⟨z, rfl⟩
        exact fun hx ↦ z.property ((on_base z.val).mp hx)
      · intro hx
        obtain ⟨z, hz⟩ := x.property.resolve_left hx
        refine ⟨⟨z, fun h ↦ hx (hz ▸ (on_base z).mpr h)⟩, Subtype.ext hz⟩
    rw [hr]
    exact closed_forest.isOpen_compl.preimage continuous_subtypeVal
  intro h
  have hm : IsMeagre (Set.univ : Set ↥(rimᶜ : Set Z)) := by
    simpa using h.preimage_of_isOpenMap hf.continuous hf.isOpenMap
  have hmx27 := IsInducing.subtypeVal.isMeagre_image hm
  rw [image_univ, Subtype.range_val] at hmx27
  exact second_rim hmx27

end TopologyByExample.ThinRim
