/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedRecognitionCompact
import all TopologyByExample.Theorems.OrderedRecognitionCompact
import all TopologyByExample.Theorems.ContractibleOrder
import all TopologyByExample.Theorems.CutPointCharacterisations
public import Mathlib.Topology.Order.WithTop

/-!
# Pikul's dichotomy

A connected regular locally orderable space with no compatible linear order is compact.
A cut point would give a local endpoint in one of its closed sides and hence a global
order. Thus each puncture is connected. It carries a compatible order without endpoints,
so the original space is recovered by adjoining two endpoints and identifying them.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedRecognition

universe u

variable {X : Type u} [TopologicalSpace X]

private theorem ambientEndpoint [LocallyConnectedSpace X] {K : Set X} [LinearOrder K]
    [OrderTopology K] (x : K) (hn : K ∈ 𝓝 x.val)
    (he : (∀ y : K, x ≤ y) ∨ (∀ y : K, y ≤ x)) : Endpoint x.val := by
  obtain ⟨V, ⟨hv, hx, hp⟩, hs⟩ :=
    (LocallyConnectedSpace.open_connected_basis x.val).mem_iff.mp hn
  rcases he with h | h
  · exact endpoint_of_min hv hx hp.isPreconnected (IsEmbedding.inclusion hs)
      (fun y ↦ h (inclusion hs y))
  · exact endpoint_of_min (Y := Kᵒᵈ) (f := inclusion hs) hv hx hp.isPreconnected
      (IsEmbedding.inclusion hs) (fun y ↦ h (inclusion hs y))

/-- If a connected regular locally orderable space has a cut point, it is linearly
orderable. -/
theorem cutOrder [LocallyOrderableSpace X] [RegularSpace X] [HasCutPoint X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  by_cases hc : CompactSpace X
  swap
  · exact noncompact hc
  have : T2Space X := LocallyOrderableSpace.tychonoff.2
  have : LocallyConnectedSpace X := LocallyOrderableSpace.connectedLocal
  obtain ⟨q, hq⟩ := HasCutPoint.exists_point (X := X)
  obtain ⟨U, V, hu, hv, ⟨a, ha⟩, ⟨b, hb⟩, hd, he⟩ :=
    Characterisations.exists_separation_of_not_isPreconnected isClosed_singleton hq
  let K := U ∪ {q}
  have hk : IsClosed K ∧ IsPreconnected K :=
    Characterisations.isClosed_and_isPreconnected_side hu hv hd he
  have hne {x : X} (hx : x ∈ U ∪ V) : x ≠ q := by rw [he] at hx; exact hx
  have hproper : K ≠ univ := by
    intro hh
    have h : b ∈ K := hh.symm ▸ mem_univ b
    exact hd.notMem_of_mem_right hb (h.resolve_right (hne (Or.inr hb)))
  obtain ⟨o, ho⟩ := properOrder hk.1.isCompact hk.2 hproper
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk.1.isCompact
  have : PreconnectedSpace K := Subtype.preconnectedSpace hk.2
  let p : K := ⟨q, Or.inr rfl⟩
  have hs : ¬Subsingleton K := fun h ↦ hne (Or.inl ha)
    (congrArg Subtype.val (h.elim (⟨a, Or.inl ha⟩ : K) p))
  obtain ⟨x, y, hxy, hx, hy⟩ :=
    Characterisations.exists_two_nonCutPoints_of_compact_connected_t2 hs
  obtain ⟨z, hz, h⟩ : ∃ z : K, z ≠ p ∧ IsPreconnected (({z} : Set K)ᶜ) := by
    by_cases h : x = p
    · exact ⟨y, h ▸ hxy.symm, hy⟩
    exact ⟨x, h, hx⟩
  have hzU : z.val ∈ U := z.property.resolve_right fun he ↦ hz (Subtype.ext he)
  apply Endpoint.order (p := z.val)
  apply ambientEndpoint z (mem_of_superset (hu.mem_nhds hzU) subset_union_left)
  by_contra! hn
  obtain ⟨⟨s, hs⟩, ⟨t, ht⟩⟩ := hn
  exact h.Icc_subset (show s ∈ ({z} : Set K)ᶜ from hs.ne) ht.ne' ⟨hs.le, ht.le⟩ rfl

private theorem punctureOrder [LocallyOrderableSpace X] [RegularSpace X]
    [PreconnectedSpace X] (hn : ¬∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder)
    (p : X) : let U := ({p} : Set X)ᶜ
      PreconnectedSpace U ∧ ∃ o : LinearOrder U, @OrderTopology U _ o.toPreorder ∧
        NoMinOrder U ∧ NoMaxOrder U := by
  let U := ({p} : Set X)ᶜ
  have : T2Space X := LocallyOrderableSpace.tychonoff.2
  have hu : IsOpen U := isClosed_singleton.isOpen_compl
  have : CompactSpace X := by_contra fun h ↦ hn (noncompact h)
  have : PreconnectedSpace U := by
    apply Subtype.preconnectedSpace
    by_contra hc
    have : HasCutPoint X := { exists_point := ⟨p, hc⟩ }
    exact hn cutOrder
  have : LocallyConnectedSpace X := LocallyOrderableSpace.connectedLocal
  have : LocallyConnectedSpace U := hu.locallyConnectedSpace
  have : LocallyCompactSpace U := hu.locallyCompactSpace
  have ho : ∃ o : LinearOrder U, @OrderTopology U _ o.toPreorder := by
    apply orderedUnion
    intro K hk hc
    have hproper : (Subtype.val : U → X) '' K ≠ univ := by
      intro he
      obtain ⟨x, _, hx⟩ := he.symm ▸ mem_univ p
      exact x.property hx
    exact (Homeomorph.linearlyOrderable_iff (IsEmbedding.subtypeVal.homeomorphImage K)).mpr
      (properOrder (hk.image continuous_subtypeVal)
        (hc.isPreconnected.image _ continuous_subtypeVal.continuousOn) hproper)
  obtain ⟨o, htop⟩ := ho
  refine ⟨inferInstance, o, htop, ⟨fun x ↦ ?_⟩, ⟨fun x ↦ ?_⟩⟩
  · by_contra! h
    exact hn (ambientEndpoint x (hu.mem_nhds x.property) (Or.inl h)).order
  · by_contra! h
    exact hn (ambientEndpoint x (hu.mem_nhds x.property) (Or.inr h)).order

private theorem identify [CompactSpace X] [T2Space X] {A : Type*} [TopologicalSpace A]
    [CompactSpace A] [T2Space A] (p : X) {i : (({p} : Set X)ᶜ : Set X) → A}
    (hi : IsOpenEmbedding i) {a b : A} (hr : range i = ({a, b} : Set A)ᶜ) :
    ∃ f : A → X, IsQuotientMap f ∧ f ⁻¹' {p} = {a, b} ∧ InjOn f ({a, b} : Set A)ᶜ := by
  classical
  let U := ({p} : Set X)ᶜ
  let f : A → X := fun z ↦ if h : z ∈ range i then (Classical.choose h).val else p
  have fi (y : U) : f (i y) = y.val := by
    have hy : i y ∈ range i := mem_range_self _
    rw [show f (i y) = (Classical.choose hy).val from dite_eq_left hy]
    exact congrArg Subtype.val (hi.injective (Classical.choose_spec hy))
  have fn {z : A} (h : z ∉ range i) : f z = p := dite_eq_right h
  have hs : Surjective f := by
    intro x
    by_cases hx : x = p
    · exact ⟨a, (fn (by rw [hr]; simp)).trans hx.symm⟩
    exact ⟨i ⟨x, hx⟩, fi _⟩
  have eq (S : Set X) (hn : p ∉ S) :
      f ⁻¹' S = i '' ((Subtype.val : U → X) ⁻¹' S) := by
    ext z
    constructor
    · intro hz
      by_cases h : z ∈ range i
      · obtain ⟨y, rfl⟩ := h
        exact ⟨y, show y.val ∈ S from fi y ▸ (show f (i y) ∈ S from hz), rfl⟩
      exact (hn (fn h ▸ (show f z ∈ S from hz))).elim
    · rintro ⟨y, hy, rfl⟩
      exact show f (i y) ∈ S by rw [fi y]; exact hy
  have hc : Continuous f := by
    apply continuous_def.mpr
    intro S hS
    by_cases h : p ∈ S
    · rw [← isClosed_compl_iff, ← preimage_compl, eq _ (not_not.mpr h)]
      apply IsCompact.isClosed
      apply IsCompact.image _ hi.continuous
      rw [IsEmbedding.subtypeVal.isCompact_iff, image_preimage_eq_inter_range, Subtype.range_val,
        inter_eq_self_of_subset_left]
      · exact hS.isClosed_compl.isCompact
      · exact compl_subset_compl.mpr (singleton_subset_iff.mpr h)
    rw [eq _ h]
    exact hi.isOpenMap _ (hS.preimage continuous_subtypeVal)
  refine ⟨f, hc.isClosedMap.isQuotientMap hc hs, ?_, ?_⟩
  · ext z
    constructor
    · intro hz
      by_contra h
      have hr' : z ∈ range i := hr.symm ▸ (show z ∈ ({a, b} : Set A)ᶜ from h)
      obtain ⟨y, rfl⟩ := hr'
      exact y.property ((fi y).symm.trans hz)
    · intro hz
      exact fn (by rw [hr]; exact not_not.mpr hz)
  · rw [← hr]
    rintro _ ⟨y, rfl⟩ _ ⟨z, rfl⟩ h
    rw [fi, fi] at h
    exact congrArg i (Subtype.ext h)

/-- Pikul's loop alternative. If a connected regular locally orderable space admits no
global order, any point can be obtained by identifying the two endpoints of a compact
connected ordered space. There are no other identifications. -/
theorem loop [LocallyOrderableSpace X] [RegularSpace X] [PreconnectedSpace X]
    (hn : ¬∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) (p : X) :
    ∃ (A : Type u) (_ : TopologicalSpace A) (_ : LinearOrder A),
      OrderTopology A ∧ CompactSpace A ∧ ConnectedSpace A ∧
      ∃ a b : A, a ≠ b ∧ IsBot a ∧ IsTop b ∧
        ∃ f : A → X, IsQuotientMap f ∧ f ⁻¹' {p} = {a, b} ∧ InjOn f ({a, b} : Set A)ᶜ := by
  have : T2Space X := LocallyOrderableSpace.tychonoff.2
  have : CompactSpace X := by_contra fun h ↦ hn (noncompact h)
  let U := ({p} : Set X)ᶜ
  have : Nonempty U := by
    by_contra h
    have he (x : X) : x = p := by_contra fun hx ↦ h ⟨⟨x, hx⟩⟩
    have : Subsingleton X := ⟨fun x y ↦ (he x).trans (he y).symm⟩
    exact hn smallOrder
  obtain ⟨hp, o, ht, hmin, hmax⟩ := punctureOrder hn p
  have : DenselyOrdered U := denselyOrdered_of_preconnectedSpace
  let := conditionallyCompleteLinearOrderOfExistsIsLUB U fun _ ↦ exists_isLUB_of_preconnected
  let A := WithTop (WithBot U)
  have : CompactSpace A := compactSpace_of_completeLinearOrder
  have : ConnectedSpace A := { toNonempty := ⟨⊥⟩ }
  let i : U → A := fun y ↦ ↑(↑y : WithBot U)
  have hi : IsOpenEmbedding i := WithTop.isOpenEmbedding_coe.comp WithBot.isOpenEmbedding_coe
  refine ⟨A, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    ⊥, ⊤, bot_ne_top, isBot_bot, isTop_top, identify p hi ?_⟩
  ext z
  change WithTop (WithBot U) at z
  induction z with
  | top => simp [i, A]
  | coe z =>
    induction z with
    | bot => simp [i, A]
    | coe y => simp [i, A]

end TopologyByExample.OrderedRecognition
