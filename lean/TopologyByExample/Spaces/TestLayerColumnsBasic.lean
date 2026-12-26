/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryProperties
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Spectral.Prespectral

/-!
# A closed lower layer attached to an open upper layer

For a map from the lower layer to the upper layer, give the disjoint union
the topology of relatively open traces such that every open set containing a
lower point also contains its image. This keeps the two original topologies
and makes the upper layer dense.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TwoLayers

variable {L Q : Type}

/-- The upper layer `Q` and the lower layer `L` attached by the map `p`. -/
inductive Space (p : L → Q) where
  /-- A point of the upper layer. -/
  | high (q : Q)
  /-- A point of the lower layer. -/
  | low (x : L)

open Space

variable [TopologicalSpace L] [TopologicalSpace Q] {p : L → Q}

instance : TopologicalSpace (Space p) where
  IsOpen U := IsOpen (high ⁻¹' U) ∧ IsOpen (low ⁻¹' U) ∧
    ∀ x, low x ∈ U → high (p x) ∈ U
  isOpen_univ := ⟨isOpen_univ, isOpen_univ, fun _ _ ↦ trivial⟩
  isOpen_inter _ _ hu hv :=
    ⟨hu.1.inter hv.1, hu.2.1.inter hv.2.1, fun x h ↦ ⟨hu.2.2 x h.1, hv.2.2 x h.2⟩⟩
  isOpen_sUnion S h := by
    refine ⟨isOpen_iff_forall_mem_open.mpr ?_, isOpen_iff_forall_mem_open.mpr ?_, ?_⟩
    · intro q hq
      obtain ⟨U, hu, hq⟩ := mem_sUnion.mp hq
      exact ⟨_, preimage_mono (subset_sUnion_of_mem hu), (h U hu).1, hq⟩
    · intro x hx
      obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
      exact ⟨_, preimage_mono (subset_sUnion_of_mem hu), (h U hu).2.1, hx⟩
    intro x hx
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    exact mem_sUnion.mpr ⟨U, hu, (h U hu).2.2 x hx⟩

theorem opens {U : Set (Space p)} : IsOpen U ↔
    IsOpen (high ⁻¹' U) ∧ IsOpen (low ⁻¹' U) ∧ ∀ x, low x ∈ U → high (p x) ∈ U := Iff.rfl

theorem continuous_high : Continuous (high (p := p)) :=
  continuous_def.mpr fun _ hu ↦ (opens.mp hu).1

theorem continuous_low : Continuous (low (p := p)) :=
  continuous_def.mpr fun _ hu ↦ (opens.mp hu).2.1

theorem open_high : IsOpenMap (high (p := p)) := by
  intro U hu
  refine opens.mpr ⟨?_, ?_, ?_⟩
  · rwa [preimage_image_eq _ (show Function.Injective (high (p := p)) from fun _ _ h ↦ high.inj h)]
  · convert isOpen_empty using 1
    ext x
    simp
  rintro x ⟨_, _, h⟩
  cases h

theorem closedEmbedding_low : IsClosedEmbedding (low (p := p)) := by
  refine .of_continuous_injective_isClosedMap continuous_low (fun _ _ h ↦ low.inj h) ?_
  intro U hu
  apply isOpen_compl_iff.mp
  refine opens.mpr ⟨?_, ?_, ?_⟩
  · convert isOpen_univ using 1
    ext q
    simp
  · rw [preimage_compl, preimage_image_eq _ (show Function.Injective (low (p := p)) from
      fun _ _ h ↦ low.inj h)]
    exact hu.isOpen_compl
  rintro x _ ⟨_, _, h⟩
  cases h

/-- Join an upper open and a lower open containing only points mapped into it. -/
theorem open_union {U : Set Q} {V : Set L} (hu : IsOpen U) (hv : IsOpen V)
    (h : ∀ x ∈ V, p x ∈ U) :
    IsOpen ((high (p := p)) '' U ∪ low '' V) := by
  have a (q : Q) : high (p := p) q ∈ high '' U ∪ low '' V ↔ q ∈ U := by simp
  have b (x : L) : low (p := p) x ∈ high '' U ∪ low '' V ↔ x ∈ V := by simp
  have ea : high ⁻¹' ((high (p := p)) '' U ∪ low '' V) = U := Set.ext a
  have eb : low ⁻¹' ((high (p := p)) '' U ∪ low '' V) = V := Set.ext b
  exact opens.mpr ⟨ea.symm ▸ hu, eb.symm ▸ hv, fun x hx ↦ (a _).mpr (h x ((b _).mp hx))⟩

/-- Collapse the lower layer onto its image. -/
def project : Space p → Q
  | high q => q
  | low x => p x

theorem high_project {U : Set (Space p)} (ho : IsOpen U) {x : Space p} (hx : x ∈ U) :
    high (project x) ∈ U := by
  cases x with
  | high _ => exact hx
  | low x => exact (opens.mp ho).2.2 x hx

theorem continuous_project (hp : Continuous p) : Continuous (project (p := p)) :=
  continuous_def.mpr fun _ hu ↦ opens.mpr ⟨hu, hu.preimage hp, fun _ h ↦ h⟩

theorem dense_high : DenseRange (high (p := p)) := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨x, hx⟩
  exact ⟨_, high_project ho hx, mem_range_self _⟩

/-- The closure of an open set is determined by its upper trace. -/
theorem closure_open (hp : Continuous p) {U : Set (Space p)} (ho : IsOpen U) :
    closure U = project ⁻¹' closure (high ⁻¹' U) := by
  refine Subset.antisymm (closure_minimal (fun _ hx ↦ subset_closure (high_project ho hx))
    (isClosed_closure.preimage (continuous_project hp))) ?_
  intro x hx
  refine mem_closure_iff.mpr fun V hv hxv ↦ ?_
  obtain ⟨q, hq, hqu⟩ :=
    mem_closure_iff.mp hx _ (opens.mp hv).1 (high_project hv hxv)
  exact ⟨high q, hq, hqu⟩

/-- The upper layer controls extremal disconnectedness. -/
theorem extremallyDisconnected [ExtremallyDisconnected Q] (hp : Continuous p) :
    ExtremallyDisconnected (Space p) where
  open_closure _ ho := by
    rw [closure_open hp ho]
    exact (ExtremallyDisconnected.open_closure _ (opens.mp ho).1).preimage (continuous_project hp)

/-- Compact open bases on the two layers combine into one on the whole space. -/
theorem prespectral [PrespectralSpace Q] [PrespectralSpace L] (hp : Continuous p) :
    PrespectralSpace (Space p) := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_⟩
  intro x U hx hu
  obtain ⟨A, ⟨ha, hka⟩, hqa, hsub⟩ := PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
    (show project x ∈ high ⁻¹' U from high_project hu hx) (opens.mp hu).1
  cases x with
  | high q =>
    exact ⟨_, ⟨open_high _ ha, hka.image continuous_high⟩, mem_image_of_mem high hqa,
      image_subset_iff.mpr hsub⟩
  | low x =>
    obtain ⟨B, ⟨hb, hkb⟩, hxb, hs⟩ := PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
      (show x ∈ low ⁻¹' U ∩ p ⁻¹' A from ⟨hx, hqa⟩) ((opens.mp hu).2.1.inter (ha.preimage hp))
    exact ⟨_, ⟨open_union ha hb (fun _ h ↦ (hs h).2),
      (hka.image continuous_high).union (hkb.image continuous_low)⟩,
      Or.inr (mem_image_of_mem low hxb), union_subset (image_subset_iff.mpr hsub)
        (image_subset_iff.mpr (hs.trans inter_subset_left))⟩

private theorem t0 [T2Space Q] (hp : Continuous p) (hi : Function.Injective p) :
    T0Space (Space p) := by
  constructor
  intro x y h
  have he := (h.map (continuous_project hp)).eq
  have hr := h.mem_open_iff open_high.isOpen_range
  cases x <;> cases y
  · exact congrArg high he
  · simp at hr
  · simp at hr
  exact congrArg low (hi he)

/-- For an injection into a Hausdorff space each irreducible closed set
is contained in a chain of at most two points. -/
theorem sober [T2Space Q] (hp : Continuous p) (hi : Function.Injective p) :
    SoberSpace (Space p) := by
  refine { toT0Space := t0 hp hi, toQuasiSober := ⟨?_⟩ }
  intro S hir hc
  have hs := (hir.isPreirreducible.image project (continuous_project hp).continuousOn).subsingleton
  have eq {x y} (hx : x ∈ S) (hy : y ∈ S) : project x = project y :=
    hs (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  by_cases h : ∃ q, high q ∈ S
  · obtain ⟨q, hq⟩ := h
    refine ⟨high q, isGenericPoint_iff_forall_closed hc hq |>.mpr ?_⟩
    intro Z hz hzq x hx
    by_contra hnx
    have hpx := high_project hz.isOpen_compl hnx
    rw [eq hx hq] at hpx
    exact hpx hzq
  obtain ⟨x, hx⟩ := hir.nonempty
  refine ⟨x, isGenericPoint_iff_forall_closed hc hx |>.mpr ?_⟩
  intro Z _ hxz y hy
  cases x with
  | high q => exact (h ⟨q, hx⟩).elim
  | low a =>
    cases y with
    | high q => exact (h ⟨q, hy⟩).elim
    | low b =>
      have he : a = b := hi (eq hx hy)
      exact he ▸ hxz

private theorem compact_high (hp : Continuous p) {K : Set (Space p)} (hk : IsCompact K)
    (hs : IsSaturated K) : IsCompact (high ⁻¹' K) := by
  have eq : high ⁻¹' K = project '' K := by
    refine Subset.antisymm (fun q hq ↦ ⟨high q, hq, rfl⟩) ?_
    rintro _ ⟨x, hx, rfl⟩
    exact isSaturated_iff_forall_specLE.mp hs _ hx _ (specLE_iff_forall_isOpen.mpr
      fun _ ho hu ↦ high_project ho hu)
  rw [eq]
  exact hk.image (continuous_project hp)

/-- Compact saturated sets have compact traces on both Hausdorff layers. -/
theorem coherent [T2Space Q] [T2Space L] (hp : Continuous p) : CoherentSpace (Space p) := by
  constructor
  intro K M hk hks hm hms
  have a := (compact_high hp hk hks).inter_right (compact_high hp hm hms).isClosed
  have b := (closedEmbedding_low.isCompact_preimage hk).inter_right
    (closedEmbedding_low.isCompact_preimage hm).isClosed
  have eq : K ∩ M =
      high '' (high ⁻¹' K ∩ high ⁻¹' M) ∪ low '' (low ⁻¹' K ∩ low ⁻¹' M) := by
    refine Subset.antisymm ?_ (union_subset (image_preimage_subset high (K ∩ M))
      (image_preimage_subset low (K ∩ M)))
    rintro (q | x) h
    · exact Or.inl ⟨_, h, rfl⟩
    exact Or.inr ⟨_, h, rfl⟩
  rw [eq]
  exact (a.image continuous_high).union (b.image continuous_low)

end TopologyByExample.TwoLayers
