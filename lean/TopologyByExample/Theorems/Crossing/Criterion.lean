/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Crossing.Projection
public import TopologyByExample.Theorems.Crossing.PathAvoidance
public import TopologyByExample.Theorems.OpenColouringFibres
public import TopologyByExample.Theorems.TinyBundle020

/-!
# Second-countable crossings and local path connectedness

Under open colouring, in a locally connected perfectly normal compact Hausdorff
space the ability to cross open sets by connected second-countable subspaces
suffices for local path connectedness. A countable closure construction keeps
the chosen crossings in the singleton locus of a single projection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Crossing

variable {X : Type} [TopologicalSpace X]

/-- Inside each connected open subset of `V`, every two nonempty open sets are met
by one connected second-countable subspace of that connected open set. -/
@[expose] def HasCrossingsIn (V : Set X) : Prop :=
  ∀ U : Set X, U ⊆ V → IsOpen U → IsConnected U →
    ∀ A B : Set X, IsOpen A → IsOpen B → A.Nonempty → B.Nonempty → A ⊆ U → B ⊆ U →
      ∃ T : Set X, T ⊆ U ∧ IsConnected T ∧ SecondCountableTopology T ∧
        (T ∩ A).Nonempty ∧ (T ∩ B).Nonempty

/-- The crossing condition throughout the space. -/
abbrev HasCrossings (X : Type) [TopologicalSpace X] : Prop :=
  HasCrossingsIn (univ : Set X)

/-- Paths give compact second-countable witnesses. -/
theorem crossings_of_locallyPathConnected [T2Space X] [LocallyPathConnectedSpace X] :
    HasCrossings X := by
  rintro U - ho hc A B - - ⟨a, ha⟩ ⟨b, hb⟩ sa sb
  obtain ⟨γ, hγ⟩ := (ho.isConnected_iff_isPathConnected.mp hc).joinedIn a (sa ha) b (sb hb)
  have sc : SecondCountableTopology (range γ) :=
    secondCountable_of_compact_surjection (γ.continuous.subtype_mk _) rangeFactorization_surjective
  exact ⟨range γ, range_subset_iff.mpr hγ, isConnected_range γ.continuous, sc,
    ⟨a, ⟨0, γ.source⟩, ha⟩, ⟨b, ⟨1, γ.target⟩, hb⟩⟩

/-- Crossings in the subspace topology also witness the ambient crossing condition. -/
theorem crossingsIn_of_subtype {V : Set X} (crossing : HasCrossings V) : HasCrossingsIn V := by
  intro U uv ho hc A B ha hb an bn sa sb
  let f : V → X := Subtype.val
  have ne {D : Set X} (hd : D.Nonempty) (sd : D ⊆ U) : (f ⁻¹' D).Nonempty := by
    obtain ⟨x, hx⟩ := hd
    exact ⟨⟨x, uv (sd hx)⟩, hx⟩
  have cu : IsConnected (f ⁻¹' U) := by
    refine ⟨ne hc.nonempty Subset.rfl, ?_⟩
    rw [← IsInducing.subtypeVal.isPreconnected_image, image_preimage_eq_inter_range,
      Subtype.range_val, inter_eq_self_of_subset_left uv]
    exact hc.isPreconnected
  obtain ⟨T, st, ct, sc, ⟨a, ta, aa⟩, ⟨b, bt, bb⟩⟩ :=
    crossing _ (subset_univ _) (ho.preimage continuous_subtypeVal) cu _ _
      (ha.preimage continuous_subtypeVal) (hb.preimage continuous_subtypeVal)
      (ne an sa) (ne bn sb) (preimage_mono sa) (preimage_mono sb)
  exact ⟨f '' T, image_subset_iff.mpr st, ct.image _ continuous_subtypeVal.continuousOn,
    (IsEmbedding.subtypeVal.homeomorphImage T).symm.isEmbedding.secondCountableTopology,
    ⟨_, mem_image_of_mem _ ta, aa⟩, ⟨_, mem_image_of_mem _ bt, bb⟩⟩

private theorem tests_for_crossing [T2Space X] {V : Set X} (crossing : HasCrossingsIn V)
    (U A B : Set X) :
    ∃ G : Set (Set X), G.Countable ∧ (∀ Z ∈ G, IsOpen Z) ∧
      (U ⊆ V → IsOpen U → IsConnected U → IsOpen A → IsOpen B → A.Nonempty → B.Nonempty →
        A ⊆ U → B ⊆ U → ∃ T : Set X, T ⊆ U ∧ IsConnected T ∧
          (T ∩ A).Nonempty ∧ (T ∩ B).Nonempty ∧
          ∀ x ∈ T, ∀ z, (∀ Z ∈ G, z ∈ Z → x ∈ Z) → z = x) := by
  by_cases h : U ⊆ V ∧ IsOpen U ∧ IsConnected U ∧ IsOpen A ∧ IsOpen B ∧ A.Nonempty ∧ B.Nonempty ∧
      A ⊆ U ∧ B ⊆ U
  · obtain ⟨uv, hu, hc, ha, hb, an, bn, sa, sb⟩ := h
    obtain ⟨T, st, ct, ht, ta, tb⟩ := crossing U uv hu hc A B ha hb an bn sa sb
    obtain ⟨G, cg, og, hit⟩ := isolating_tests T
    exact ⟨G, cg, og, fun _ _ _ _ _ _ _ _ _ ↦ ⟨T, st, ct, ta, tb, hit⟩⟩
  refine ⟨∅, countable_empty, by simp, ?_⟩
  exact fun uv hu hc ha hb an bn sa sb ↦ (h ⟨uv, hu, hc, ha, hb, an, bn, sa, sb⟩).elim

private theorem lift_joinedIn {Y : Type} [TopologicalSpace Y] {p : X → Y}
    (hs : Function.Surjective p) (hcl : IsClosedMap p) {W : Set X} {x z : X}
    (hsat : ∀ a b, p a = p b → a ∈ W → b ∈ W)
    (hj : JoinedIn (p '' W ∩ {y | (p ⁻¹' {y}).Subsingleton}) (p x) (p z)) :
    JoinedIn W x z := by
  obtain ⟨g, hg⟩ := hs.hasRightInverse
  have inv (a : X) (ha : (p ⁻¹' {p a}).Subsingleton) : g (p a) = a :=
    ha (hg _) rfl
  have hcont : ContinuousOn g (p '' W ∩ {y | (p ⁻¹' {y}).Subsingleton}) := by
    intro y hy
    apply ContinuousAt.continuousWithinAt
    rw [continuousAt_def]
    intro U hU
    obtain ⟨V, sv, hv, hV⟩ := mem_nhds_iff.mp hU
    refine Filter.mem_of_superset ((hcl _ hv.isClosed_compl).isOpen_compl.mem_nhds ?_) ?_
    · rintro ⟨a, ha, he⟩
      exact ha ((show g y = a from hy.2 (hg _) he) ▸ hV)
    intro b hb
    apply sv
    by_contra hn
    exact hb ⟨g b, hn, hg _⟩
  have path := hj.map hcont
  rw [inv x hj.source_mem.2, inv z hj.target_mem.2] at path
  refine path.mono ?_
  rintro _ ⟨y, ⟨⟨a, ha, rfl⟩, -⟩, rfl⟩
  exact hsat a _ (hg _).symm ha

private theorem connected_trace {Y : Type} [TopologicalSpace Y] {p : X → Y}
    (hp : Continuous p) {U : Set X} (hu : U.Nonempty) {S : Set Y}
    (h : ∀ A B : Set Y, IsOpen A → IsOpen B → (p '' U ∩ A).Nonempty →
      (p '' U ∩ B).Nonempty → ∃ T : Set X, T ⊆ U ∧ IsConnected T ∧
        (p '' T ∩ A).Nonempty ∧ (p '' T ∩ B).Nonempty ∧ p '' T ⊆ S) :
    IsConnected (p '' U ∩ S) := by
  have sub (T : Set X) (st : T ⊆ U) (s : p '' T ⊆ S) : p '' T ⊆ p '' U ∩ S :=
    subset_inter (image_mono st) s
  constructor
  · have hn : (p '' U ∩ univ).Nonempty := by simpa using hu.image p
    obtain ⟨T, st, ct, -, -, ss⟩ := h _ _ isOpen_univ isOpen_univ hn hn
    exact (ct.nonempty.image p).mono (sub T st ss)
  intro A B ha hb cov a b
  obtain ⟨T, st, ct, ta, tb, ss⟩ := h A B ha hb
    (a.mono (inter_subset_inter_left _ inter_subset_left))
    (b.mono (inter_subset_inter_left _ inter_subset_left))
  exact ((ct.image p hp.continuousOn).isPreconnected A B ha hb ((sub T st ss).trans cov)
    ta tb).mono (inter_subset_inter_left _ (sub T st ss))

private theorem path_projection {Y : Type} [MetricSpace Y] [CompactSpace Y] [CompactSpace X]
    {p : X → Y} (hp : Continuous p) (hs : Function.Surjective p)
    (hg : IsGδ {y | (p ⁻¹' {y}).Subsingleton}) {B : Set (Set X)}
    (hop : ∀ U ∈ B, IsOpen U)
    (hsat : ∀ U ∈ B, ∀ x z, p x = p z → x ∈ U → z ∈ U)
    (hb : ∀ x : X, ∀ O : Set X, IsOpen O → p ⁻¹' {p x} ⊆ O →
      ∃ U ∈ B, x ∈ U ∧ U ⊆ O ∧ IsConnected U)
    {W : Set X}
    (ht : ∀ U ∈ B, U ⊆ W → IsConnected U → ∀ A ∈ B, ∀ C ∈ B, A.Nonempty → C.Nonempty →
      A ⊆ U → C ⊆ U → ∃ T : Set X, T ⊆ U ∧ IsConnected T ∧
        (T ∩ A).Nonempty ∧ (T ∩ C).Nonempty ∧ ∀ a ∈ T, (p ⁻¹' {p a}).Subsingleton)
    (hw : W ∈ B) (cw : IsConnected W)
    {x z : X} (hx : x ∈ W) (hz : z ∈ W)
    (sx : (p ⁻¹' {p x}).Subsingleton) (sz : (p ⁻¹' {p z}).Subsingleton) :
    JoinedIn W x z := by
  let b := (fun U ↦ p '' U) '' {U ∈ B | IsConnected U}
  have hq := IsQuotientMap.of_surjective_continuous hs hp
  have eq (U : Set X) (hu : U ∈ B) : p ⁻¹' (p '' U) = U := by
    refine subset_antisymm ?_ (subset_preimage_image p U)
    rintro a ⟨u, h, e⟩
    exact hsat U hu u a e h
  have op (U : Set X) (hu : U ∈ B) : IsOpen (p '' U) := by
    rw [← hq.isCoinducing.isOpen_preimage, eq U hu]
    exact hop _ hu
  have basis : IsTopologicalBasis b := by
    apply isTopologicalBasis_of_isOpen_of_nhds
    · rintro _ ⟨U, ⟨hu, -⟩, rfl⟩
      exact op _ hu
    intro y V hy hv
    obtain ⟨a, rfl⟩ := hs y
    obtain ⟨U, hu, au, su, cu⟩ := hb a _ (hv.preimage hp)
      (preimage_mono (singleton_subset_iff.mpr hy))
    exact ⟨p '' U, ⟨U, ⟨hu, cu⟩, rfl⟩, mem_image_of_mem _ au, image_subset_iff.mpr su⟩
  refine lift_joinedIn hs hp.isClosedMap (hsat _ hw)
    (joinedIn_of_connected_basis_trace (op _ hw) (cw.image p hp.continuousOn) hg basis ?_
      ⟨mem_image_of_mem _ hx, sx⟩ ⟨mem_image_of_mem _ hz, sz⟩)
  rintro _ ⟨U, ⟨hu, cu⟩, rfl⟩ sub
  have uw : U ⊆ W := (image_subset_iff.mp sub).trans (eq W hw).subset
  apply connected_trace hp cu.nonempty
  have pick (V : Set Y) (hv : IsOpen V) (ne : (p '' U ∩ V).Nonempty) :
      ∃ A ∈ B, A.Nonempty ∧ A ⊆ U ∧ A ⊆ p ⁻¹' V := by
    obtain ⟨_, ⟨a, ha, rfl⟩, hay⟩ := ne
    obtain ⟨A, haB, aa, sa, -⟩ := hb a _ ((hop _ hu).inter (hv.preimage hp))
      (fun w h ↦ ⟨hsat U hu a w (Eq.symm h) ha, preimage_mono (singleton_subset_iff.mpr hay) h⟩)
    exact ⟨A, haB, ⟨a, aa⟩, sa.trans inter_subset_left, sa.trans inter_subset_right⟩
  intro V W' hv hw' nv nw
  obtain ⟨A, ha, na, sa, av⟩ := pick V hv nv
  obtain ⟨C, hc, nc, sc, cw'⟩ := pick W' hw' nw
  obtain ⟨T, st, ct, ⟨a, ta, aa⟩, ⟨c, tc, cc⟩, sing⟩ := ht U hu uw cu A ha C hc na nc sa sc
  refine ⟨T, st, ct, ⟨_, mem_image_of_mem _ ta, av aa⟩, ⟨_, mem_image_of_mem _ tc, cw' cc⟩, ?_⟩
  rintro _ ⟨a, ha, rfl⟩
  exact sing _ ha

variable [CompactSpace X] [T2Space X] [PerfectlyNormalSpace X] [LocallyConnectedSpace X]

/-- A single application of open colouring after closing countably many coordinates
under crossings suffices to join any prescribed pair in a connected open set. -/
theorem joinedIn_of_crossingsIn (oca : SetTheory.OCA) {R : Set X} (crossing : HasCrossingsIn R)
    {W : Set X} (wr : W ⊆ R) (hw : IsOpen W) (cw : IsConnected W)
    {x z : X} (hx : x ∈ W) (hz : z ∈ W) :
    JoinedIn W x z := by
  choose G cg og hit using tests_for_crossing crossing
  let A : Set (Set X) := {W, {x}ᶜ, {z}ᶜ}
  have oa : ∀ U ∈ A, IsOpen U := by
    rintro _ (rfl | rfl | h)
    · exact hw
    · exact isClosed_singleton.isOpen_compl
    · rw [show _ = _ from mem_singleton_iff.mp h]
      exact isClosed_singleton.isOpen_compl
  obtain ⟨f, B, hf, hab, ho, hs, hG, hb⟩ :=
    projection_basis A (by unfold A; simp) oa G cg og
  let Y := range f
  let p : X → Y := rangeFactorization f
  have hp : Continuous p := hf.subtype_mk _
  have sp : Function.Surjective p := rangeFactorization_surjective
  have he (a : X) : p ⁻¹' {p a} = f ⁻¹' {f a} := by
    ext b
    exact Subtype.ext_iff
  have pc (y : Y) : IsPreconnected (p ⁻¹' {y}) := by
    obtain ⟨a, rfl⟩ := sp y
    rw [he]
    exact preconnected_fibres_of_basis hf hs hb _
  let : CompactSpace Y := isCompact_iff_compactSpace.mp (isCompact_range hf)
  let : MetricSpace Y := metrizableSpaceMetric Y
  let : HereditarilyLindelofSpace X :=
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace
  let : CountableSpread X := countableSpread_of_hereditarilyLindelof
  have hg := OpenColouring.isGδ_trivial_fibres oca hp.isClosedMap pc
  have sing (a : X) (ha : {a}ᶜ ∈ A) : (p ⁻¹' {p a}).Subsingleton := by
    rw [he]
    apply subsingleton_of_subset_singleton (a := a)
    intro b h
    by_contra hn
    exact hs _ (hab ha) b a h hn rfl
  refine path_projection hp sp hg ho (fun U hu a b h ↦ hs _ hu a b (congrArg Subtype.val h))
    (fun a O o s ↦ hb a O o ((he a) ▸ s)) ?_ (hab (mem_insert _ _)) cw hx hz
    (sing x (by simp [A])) (sing z (by simp [A]))
  intro U hu uw cu V hv C hc nv nc sv sc
  obtain ⟨T, st, ct, tv, tc, ht⟩ :=
    hit U V C (uw.trans wr) (ho _ hu) cu (ho _ hv) (ho _ hc) nv nc sv sc
  refine ⟨T, st, ct, tv, tc, fun a ha ↦ ?_⟩
  rw [he]
  apply subsingleton_of_subset_singleton (a := a)
  intro b h
  exact ht a ha b fun Z hZ ↦ hs Z (hG _ hu _ hv _ hc hZ) b a h

/-- The crossing criterion holds locally, with all the witnesses confined to
the open subspace under consideration. -/
theorem locallyPathConnectedSpace_iff_crossingsIn (oca : SetTheory.OCA) {V : Set X}
    (hv : IsOpen V) : LocallyPathConnectedSpace V ↔ HasCrossingsIn V := by
  refine ⟨fun _ ↦ crossingsIn_of_subtype crossings_of_locallyPathConnected, fun h ↦ ?_⟩
  let : LocallyConnectedSpace V := hv.locallyConnectedSpace
  rw [locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds]
  intro x W hw hx
  obtain ⟨U, su, hu, xu, cu⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    (inferInstance : LocallyConnectedSpace V) x W (hw.mem_nhds hx)
  refine Filter.mem_of_superset (hu.mem_nhds xu) fun y hy ↦ JoinedIn.mono ?_ su
  apply (IsInducing.subtypeVal.joinedIn_image xu hy).mp
  exact joinedIn_of_crossingsIn oca h (image_subset_iff.mpr fun z _ ↦ z.property)
    (hv.isOpenEmbedding_subtypeVal.isOpenMap _ hu) (cu.image _ continuous_subtypeVal.continuousOn)
    (mem_image_of_mem _ xu) (mem_image_of_mem _ hy)

/-- Under OCA the second-countable crossing criterion characterizes local path
connectedness for locally connected perfectly normal compact Hausdorff spaces. -/
theorem locallyPathConnectedSpace_iff_crossings (oca : SetTheory.OCA) :
    LocallyPathConnectedSpace X ↔ HasCrossings X := by
  refine ⟨fun _ ↦ crossings_of_locallyPathConnected, fun h ↦ ?_⟩
  rw [locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds]
  intro x W hw hx
  obtain ⟨U, su, hu, xu, cu⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
    (inferInstance : LocallyConnectedSpace X) x W (hw.mem_nhds hx)
  exact Filter.mem_of_superset (hu.mem_nhds xu) fun _ hy ↦
    (joinedIn_of_crossingsIn oca h (subset_univ _) hu cu xu hy).mono su

end TopologyByExample.Crossing
