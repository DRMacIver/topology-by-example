/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TestLayerColumnsBasic
public import TopologyByExample.Spaces.RowColourFamilies
public import TopologyByExample.Theorems.WeaklyLindelof
public import Mathlib.Topology.Compactification.StoneCech
import TopologyByExample.Spaces.StoneCechNaturals
import Mathlib.Topology.Compactness.LocallyFinite

/-!
# Compact layers under the ultrafilter space of matching tests

A lower layer for each label is the compact set of ultrafilters marking its
whole row. A colouring chooses open neighbourhoods of these layers with
prescribed overlaps. Any sequence of neighbourhoods still contains enough
finite row segments to obstruct submetacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TestLayerColumns

open ScottClique RowColour RowIncidence TwoLayers.Space

/-- The upper layer consists of all ultrafilters on matching tests. -/
abbrev Upper := Ultrafilter matching.Test

/-- A marked entry is one present on a set belonging to the ultrafilter. -/
def marks (q : Upper) : Set (Branch × Colour) :=
  {z | {t : matching.Test | z ∈ t.val} ∈ q}

/-- All finite sets of marked entries occur together in a matching test. -/
theorem valid_marks (q : Upper) : matching.valid (marks q) := by
  apply matching_finite
  intro t ht hf
  have h : (⋂ z ∈ t, {d : matching.Test | z ∈ d.val}) ∈ q :=
    (Filter.biInter_mem hf).mpr fun _ hz ↦ ht hz
  obtain ⟨d, hd⟩ := Filter.nonempty_of_mem h
  exact matching.mono (fun z hz ↦ mem_iInter₂.mp hd z hz) d.property

/-- One clopen condition on the upper layer. -/
def entry (i : Branch) (c : Colour) : Set Upper := {q | (i, c) ∈ marks q}

theorem clopen_entry (i : Branch) (c : Colour) : IsClopen (entry i c) :=
  ⟨ultrafilter_isClosed_basic _, ultrafilter_isOpen_basic _⟩

/-- The compact subspace of ultrafilters marking every entry in row `i`. -/
def whole (i : Branch) : Set Upper := ⋂ c, entry i c

theorem closed_whole (i : Branch) : IsClosed (whole i) :=
  isClosed_iInter fun c ↦ (clopen_entry i c).isClosed

private def witness (i : Branch) : whole i :=
  ⟨pure (⟨row Colour i, matching.row_valid i⟩ : matching.Test),
    mem_iInter.mpr fun _ ↦ Ultrafilter.mem_pure.mpr rfl⟩

/-- The lower layer is the disjoint topological sum of the compact subspaces. -/
abbrev Lower := Σ i : Branch, whole i

/-- The map identifying each copy with its image in the upper layer. -/
def attach (x : Lower) : Upper := x.2.val

/-- The two-layer space of matching tests. -/
abbrev Space := TwoLayers.Space attach

instance : Nonempty Space := ⟨low ⟨default, witness _⟩⟩

private theorem continuous_attach : Continuous attach :=
  continuous_sigma_iff.mpr fun _ ↦ continuous_subtypeVal

private theorem value_eq {q : Upper} {i j : Branch} {c : Colour}
    (hi : q ∈ entry i c) (hj : q ∈ entry j c) : c i = c j :=
  (valid_marks q).2 c ⟨i, hi, rfl⟩ ⟨j, hj, rfl⟩

private theorem injective_attach : Function.Injective attach := by
  classical
  rintro ⟨i, ⟨q, hq⟩⟩ ⟨j, ⟨q', hq'⟩⟩ he
  change q = q' at he
  subst q'
  suffices i = j by subst j; rfl
  by_contra h
  let c : Colour := fun k ↦ if i = k then 0 else 1
  have e := value_eq (mem_iInter.mp hq c) (mem_iInter.mp hq' c)
  simp [c, h] at e

/-- The two layers are Hausdorff and the attaching map is injective. -/
theorem sober : SoberSpace Space := TwoLayers.sober continuous_attach injective_attach

theorem coherent : CoherentSpace Space := TwoLayers.coherent continuous_attach

theorem extremallyDisconnected : ExtremallyDisconnected Space := by
  have := extremallyDisconnected_ultrafilter matching.Test
  exact TwoLayers.extremallyDisconnected continuous_attach

theorem prespectral : PrespectralSpace Space := by
  have : PrespectralSpace Upper := PrespectralSpace.of_isTopologicalBasis
    ultrafilterBasis_is_basis (by rintro _ ⟨A, rfl⟩; exact (ultrafilter_isClosed_basic A).isCompact)
  have (i : Branch) : PrespectralSpace (whole i) :=
    PrespectralSpace.of_isClosedEmbedding _ (closed_whole i).isClosedEmbedding_subtypeVal
  exact TwoLayers.prespectral continuous_attach

private def upper : Set Space := range high

private theorem compact_upper : IsCompact upper := isCompact_range TwoLayers.continuous_high

private theorem finite_cover {U : Set (Set Space)} (ho : ∀ v ∈ U, IsOpen v)
    (hc : ⋃₀ U = univ) {K : Set Space} (hk : IsCompact K) :
    ∃ V ⊆ U, V.Finite ∧ K ⊆ ⋃₀ V := by
  obtain ⟨V, hv, hf, hs⟩ := hk.elim_finite_subcover_image (b := U) (c := id) ho
    (by simp only [id, ← sUnion_eq_biUnion, hc, subset_univ])
  exact ⟨V, hv, hf, by rwa [sUnion_eq_biUnion]⟩

/-- The upper layer is compact and dense. -/
theorem weaklyLindelof : WeaklyLindelofSpace Space := by
  constructor
  intro U ho hc
  obtain ⟨V, hv, hf, hs⟩ := finite_cover ho hc compact_upper
  exact ⟨V, hv, hf.countable, Dense.mono hs TwoLayers.dense_high⟩

/-- The copy below the ultrafilters marking row `i`. -/
def layer (i : Branch) : Set Space := low '' range (Sigma.mk i)

theorem compact_layer (i : Branch) : IsCompact (layer i) := by
  have : CompactSpace (whole i) := isCompact_iff_compactSpace.mp (closed_whole i).isCompact
  exact (isCompact_range continuous_sigmaMk).image TwoLayers.continuous_low

private theorem mem_layer (x : Lower) : low x ∈ layer x.1 :=
  mem_image_of_mem low ⟨x.2, rfl⟩

private theorem layer_index {x : Lower} {i : Branch} (h : low x ∈ layer i) : x.1 = i := by
  obtain ⟨_, ⟨y, rfl⟩, he⟩ := h
  exact congrArg Sigma.fst (low.inj he).symm

/-- Upper points marking one entry together with the corresponding lower layer. -/
def window (i : Branch) (c : Colour) : Set Space := high '' entry i c ∪ layer i

theorem open_window (i : Branch) (c : Colour) : IsOpen (window i c) := by
  refine TwoLayers.open_union (clopen_entry i c).isOpen isOpenMap_sigmaMk.isOpen_range ?_
  rintro _ ⟨q, rfl⟩
  exact mem_iInter.mp q.property c

private theorem window_mark {x : Space} {i : Branch} {c : Colour} (h : x ∈ window i c) :
    TwoLayers.project x ∈ entry i c := by
  rcases h with ⟨q, hq, rfl⟩ | ⟨_, ⟨q, rfl⟩, rfl⟩
  · exact hq
  exact mem_iInter.mp q.property c

private theorem countable_windows (x : Space) (c : Colour) :
    {i | x ∈ window i c}.Countable := by
  apply (matching_bounded (valid_marks (TwoLayers.project x))).1.mono
  exact fun i hi ↦ ⟨(i, c), window_mark hi, rfl⟩

/-- Each lower layer needs only a finite subcover. Restricting these by a
fixed colouring gives countable order at every point. -/
theorem metaLindelof : MetaLindelofSpace Space := by
  constructor
  intro U ho hc
  obtain ⟨A, ha, hfa, hsa⟩ := finite_cover ho hc compact_upper
  choose V hv hf hs using fun i ↦ finite_cover ho hc (compact_layer i)
  let c : Colour := fun _ ↦ 0
  let W (i : Branch) := (fun v : Set Space ↦ v ∩ window i c) '' V i
  let T := A ∪ ⋃ i, W i
  refine ⟨fun _ ↦ T, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro v (h | h)
    · exact ho _ (ha h)
    obtain ⟨i, u, hu, rfl⟩ := mem_iUnion.mp h
    exact (ho _ (hv i hu)).inter (open_window _ _)
  · apply eq_univ_of_forall
    rintro (q | x)
    · exact sUnion_mono (show A ⊆ T from subset_union_left) (hsa (mem_range_self q))
    obtain ⟨v, h, hx⟩ := mem_sUnion.mp (hs x.1 (mem_layer x))
    exact mem_sUnion.mpr ⟨_, Or.inr (mem_iUnion.mpr ⟨x.1, v, h, rfl⟩),
      hx, Or.inr (mem_layer x)⟩
  · rintro v (h | h)
    · exact ⟨_, ha h, subset_rfl⟩
    obtain ⟨i, u, hu, rfl⟩ := mem_iUnion.mp h
    exact ⟨_, hv i hu, inter_subset_left⟩
  intro x
  have hw : (⋃ i ∈ {i | x ∈ window i c}, W i).Countable :=
    (countable_windows x c).biUnion fun i _ ↦ ((hf i).image _).countable
  refine (hfa.countable.union hw).mono ?_
  rintro v ⟨h | h, hx⟩
  · exact Or.inl h
  obtain ⟨i, hi⟩ := mem_iUnion.mp h
  obtain ⟨u, hu, rfl⟩ := hi
  exact Or.inr (mem_iUnion₂.mpr ⟨i, hx.2, u, hu, rfl⟩)

/-- A countable cover can record on each layer a finite initial segment
covering it. A point belongs only to windows of a single recorded value. -/
theorem countablyMetacompact : CountablyMetacompactSpace Space := by
  constructor
  intro U hu ho hc
  obtain ⟨A, ha, hfa, hsa⟩ := finite_cover ho hc compact_upper
  obtain ⟨v, hv, -⟩ := Refinements.member hc (low ⟨default, witness _⟩)
  obtain ⟨u, hsur⟩ := hu.exists_surjective ⟨v, hv⟩
  have hcov : (univ : Set Space) ⊆ ⋃ n, (u n).val := by
    intro x _
    obtain ⟨v, hv, hx⟩ := Refinements.member hc x
    obtain ⟨n, hn⟩ := hsur ⟨v, hv⟩
    exact mem_iUnion.mpr ⟨n, hn.symm ▸ hx⟩
  choose F hF using fun i ↦ (compact_layer i).elim_finite_subcover (fun n ↦ (u n).val)
    (fun n ↦ ho _ (u n).property) ((subset_univ _).trans hcov)
  let c : Colour := fun i ↦ (F i).sup id
  let W (n : ℕ) := (u n).val ∩ ⋃ i ∈ {i | n ≤ c i}, window i c
  refine ⟨A ∪ range W, ?_, ?_, ?_, ?_⟩
  · rintro v (h | ⟨n, rfl⟩)
    · exact ho _ (ha h)
    exact (ho _ (u n).property).inter (isOpen_biUnion fun i _ ↦ open_window i c)
  · apply eq_univ_of_forall
    rintro (q | x)
    · exact sUnion_mono subset_union_left (hsa (mem_range_self q))
    obtain ⟨n, hn, hx⟩ := mem_iUnion₂.mp (hF x.1 (mem_layer x))
    exact mem_sUnion.mpr ⟨_, Or.inr (mem_range_self n), hx,
      mem_iUnion₂.mpr ⟨x.1, Finset.le_sup (f := id) hn, Or.inr (mem_layer x)⟩⟩
  · intro x
    have hf : {n | x ∈ W n}.Finite := by
      by_cases h : ∃ i, x ∈ window i c
      · obtain ⟨i, hi⟩ := h
        refine (finite_Iic (c i)).subset fun n hn ↦ ?_
        obtain ⟨j, hj, h⟩ := mem_iUnion₂.mp hn.2
        exact le_trans hj (value_eq (window_mark h) (window_mark hi)).le
      refine finite_empty.subset fun n hn ↦ ?_
      obtain ⟨j, -, h'⟩ := mem_iUnion₂.mp hn.2
      exact (h ⟨j, h'⟩).elim
    refine ((hfa.union (hf.image W)).preimage Subtype.val_injective.injOn).subset ?_
    rintro ⟨v, h | ⟨n, rfl⟩⟩ hx
    · exact Or.inl h
    exact Or.inr ⟨n, hx, rfl⟩
  rintro v (h | ⟨n, rfl⟩)
  · exact ⟨_, ha h, subset_rfl⟩
  exact ⟨_, (u n).property, inter_subset_left⟩

private def piece (i : Branch) : Set Space := upper ∪ layer i

private theorem open_piece (i : Branch) : IsOpen (piece i) := by
  unfold piece upper layer
  rw [← image_univ]
  exact TwoLayers.open_union isOpen_univ isOpenMap_sigmaMk.isOpen_range (fun _ _ ↦ trivial)

private theorem piece_index {x : Lower} {i : Branch} (h : low x ∈ piece i) : x.1 = i := by
  rcases h with ⟨q, hq⟩ | h
  · cases hq
  exact layer_index h

private theorem cover_piece : ⋃₀ range piece = univ := by
  apply eq_univ_of_forall
  rintro (q | x)
  · exact mem_sUnion.mpr ⟨_, mem_range_self default, Or.inl (mem_range_self q)⟩
  exact mem_sUnion.mpr ⟨_, mem_range_self x.1, Or.inr (mem_layer x)⟩

/-- A countable grouping of the lower layers forces infinitely many distinct
members of a refinement to meet the compact upper layer. -/
theorem not_countablyParacompact : ¬CountablyParacompactSpace Space := by
  intro h
  let b (n : ℕ) : Branch := fun m ↦ decide (n = m)
  have hb : Function.Injective b := by
    intro m n he
    simpa [b] using congrFun he n
  let c := Function.invFun b
  have hc : Function.LeftInverse c b := Function.leftInverse_invFun hb
  let U (n : ℕ) := ⋃ i ∈ {i | c i = n}, piece i
  have ho (n : ℕ) : IsOpen (U n) := isOpen_biUnion fun i _ ↦ open_piece i
  have hcov : ⋃₀ range U = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨_, ⟨i, rfl⟩, hx⟩ := Refinements.member cover_piece x
    exact mem_sUnion.mpr ⟨_, mem_range_self (c i), mem_iUnion₂.mpr ⟨i, rfl, hx⟩⟩
  obtain ⟨V, hv, hvCov, hlf, hr⟩ := h.locallyFinite_refinement (range U) (countable_range _)
    (forall_mem_range.mpr ho) hcov
  let x (n : ℕ) : Lower := ⟨b n, witness _⟩
  have hn {n k} (h : low (x n) ∈ U k) : n = k := by
    obtain ⟨i, hi, hm⟩ := mem_iUnion₂.mp h
    exact (hc n).symm.trans ((congrArg c (piece_index hm)).trans hi)
  have hchoose (n : ℕ) : ∃ v : V, low (x n) ∈ v.val := by
    obtain ⟨v, h, hx⟩ := Refinements.member hvCov (low (x n))
    exact ⟨⟨v, h⟩, hx⟩
  choose f hf using hchoose
  have hi : Function.Injective f := by
    intro m n he
    obtain ⟨_, ⟨k, rfl⟩, hs⟩ := hr _ (f n).property
    exact (hn (hs (he ▸ hf m))).trans (hn (hs (hf n))).symm
  apply infinite_range_of_injective hi
  refine (hlf.finite_nonempty_inter_compact compact_upper).subset ?_
  rintro _ ⟨n, rfl⟩
  exact ⟨_, TwoLayers.high_project (hv _ (f n).property) (hf n), mem_range_self _⟩

private theorem finite_entries {i : Branch} {W : Set Space} (ho : IsOpen W)
    (hs : layer i ⊆ W) :
    ∃ F : Set Colour, F.Finite ∧ ∀ t : matching.Test, segment i F ⊆ t.val → high (pure t) ∈ W := by
  have hd : Disjoint (high ⁻¹' W)ᶜ (⋂ c, entry i c) := by
    refine Set.disjoint_left.mpr fun q hq hm ↦ ?_
    let x : Lower := ⟨i, ⟨q, hm⟩⟩
    exact hq (TwoLayers.high_project ho (hs (mem_layer x)))
  obtain ⟨F, hf⟩ := (TwoLayers.opens.mp ho).1.isClosed_compl.isCompact.elim_finite_subfamily_closed
    _ (fun c ↦ (clopen_entry i c).isClosed) hd
  refine ⟨F, F.finite_toSet, fun t ht ↦ ?_⟩
  by_contra hn
  apply Set.disjoint_left.mp hf (show pure t ∈ (high ⁻¹' W)ᶜ from hn)
  exact mem_iInter₂.mpr fun c hc ↦ Ultrafilter.mem_pure.mpr (ht ⟨c, hc, rfl⟩)

private theorem finite_requirements {V : Set (Set Space)} (h : OpenRefinement (range piece) V) :
    ∃ f : Branch → Set Colour, (∀ i, (f i).Finite) ∧ ∀ t : matching.Test,
      {v ∈ V | high (pure t) ∈ v}.Finite → (support f t.val).Finite := by
  classical
  have assignment (v : Set Space) (hv : v ∈ V) : ∃ i, v ⊆ piece i := by
    obtain ⟨_, ⟨i, rfl⟩, hs⟩ := h.refines v hv
    exact ⟨i, hs⟩
  choose! g hg using assignment
  let W (i : Branch) := ⋃₀ {v ∈ V | g v = i}
  have ho (i) : IsOpen (W i) := isOpen_sUnion fun v hv ↦ h.isOpen v hv.1
  have hs (i) : layer i ⊆ W i := by
    rintro _ ⟨_, ⟨q, rfl⟩, rfl⟩
    obtain ⟨v, hv, hx⟩ := Refinements.member h.cover (low ⟨i, q⟩)
    exact mem_sUnion.mpr ⟨v, ⟨hv, (piece_index (hg v hv hx)).symm⟩, hx⟩
  choose f hf hm using fun i ↦ finite_entries (ho i) (hs i)
  refine ⟨f, hf, fun t ht ↦ (ht.image g).subset ?_⟩
  intro i hi
  obtain ⟨v, ⟨hv, he⟩, hx⟩ := mem_sUnion.mp (hm i t hi)
  exact ⟨v, ⟨hv, hx⟩, he⟩

/-- The finite requirements of any sequence of refinements hold on
infinitely many rows at each stage for one principal ultrafilter. -/
theorem not_submetacompact : ¬SubmetacompactSpace Space := by
  intro h
  obtain ⟨V, hv, hfin⟩ := h.refineCover _ (forall_mem_range.mpr open_piece) cover_piece
  choose f hf hs using fun n ↦ finite_requirements (hv n)
  obtain ⟨t, ht, hi⟩ := matching_obstruction f hf
  let d : matching.Test := ⟨t, ht⟩
  obtain ⟨n, hn⟩ := hfin (high (pure d))
  exact hi n (hs n d hn)

end TopologyByExample.TestLayerColumns
