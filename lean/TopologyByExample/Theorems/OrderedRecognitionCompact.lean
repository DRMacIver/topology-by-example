/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderedRecognition
public import TopologyByExample.Theorems.CutPointCharacterisations
public import Mathlib.Geometry.Manifold.ChartedSpace
public import TopologyByExample.Theorems.HalfLineCharts
import all TopologyByExample.Theorems.EuclideanCharts
import all TopologyByExample.Theorems.CutPointCharacterisations
import all TopologyByExample.Theorems.LocalOrder

/-!
# Proper subcontinua of locally orderable spaces

An irreducible continuum between two points has no other non-cut points, since its
open connected subsets are continuum-wise connected. Inside a compact connected locally
orderable space with a local endpoint, take an irreducible continuum from that endpoint
to another non-cut point. It is open away from the second point and so fills the space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedRecognition

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Compact connected neighbourhoods form a basis. -/
theorem compactBasis [T2Space X] [LocallyConnectedSpace X] [LocallyCompactSpace X]
    {x : X} {U : Set X} (hU : U ∈ 𝓝 x) :
    ∃ K ∈ 𝓝 x, IsCompact K ∧ IsPreconnected K ∧ K ⊆ U := by
  obtain ⟨C, hc, hs, hk⟩ := LocallyCompactSpace.local_compact_nhds x U hU
  obtain ⟨V, ⟨hv, hx, hv'⟩, h⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp hc
  have h' := closure_minimal h hk.isClosed
  exact ⟨closure V, mem_of_superset (hv.mem_nhds hx) subset_closure,
    hk.of_isClosed_subset isClosed_closure h', hv'.isPreconnected.closure, h'.trans hs⟩

/-- Connected locally compact, locally connected Hausdorff spaces are continuum-wise
connected. -/
theorem join [T2Space X] [LocallyConnectedSpace X] [LocallyCompactSpace X]
    [PreconnectedSpace X] (x y : X) :
    ∃ K : Set X, IsCompact K ∧ IsPreconnected K ∧ x ∈ K ∧ y ∈ K := by
  let A : Set X := {z | ∃ K : Set X, IsCompact K ∧ IsPreconnected K ∧ x ∈ K ∧ z ∈ K}
  have step {z w : X} (hz : z ∈ A) {C : Set X}
      (hc : IsCompact C) (hp : IsPreconnected C) (h : z ∈ C) (h' : w ∈ C) : w ∈ A := by
    obtain ⟨K, hk, hp', hx, hz'⟩ := hz
    exact ⟨K ∪ C, hk.union hc, hp'.union z hz' h hp, Or.inl hx, Or.inr h'⟩
  have ho : IsOpen A := by
    apply isOpen_iff_mem_nhds.mpr
    intro z hz
    obtain ⟨K, hn, hk, hp, -⟩ := compactBasis (univ_mem : univ ∈ 𝓝 z)
    exact mem_of_superset hn fun _ h ↦ step hz hk hp (mem_of_mem_nhds hn) h
  have hc : IsClosed A := by
    apply isClosed_of_closure_subset
    intro z hz
    obtain ⟨K, hn, hk, hp, -⟩ := compactBasis (univ_mem : univ ∈ 𝓝 z)
    obtain ⟨w, hw, h⟩ := mem_closure_iff_nhds.mp hz K hn
    exact step h hk hp hw (mem_of_mem_nhds hn)
  have hx : x ∈ A :=
    ⟨{x}, isCompact_singleton, isPreconnected_singleton, rfl, rfl⟩
  have hu := IsClopen.eq_univ ⟨hc, ho⟩ ⟨x, hx⟩
  exact (show y ∈ A from hu.symm ▸ mem_univ y)

/-- A connected compact subspace inherits local orderability, and hence is locally
connected. The inheritance of local orderability does not require connectedness. -/
theorem localOrderCompact [LocallyOrderableSpace X] [CompactSpace Y] [T2Space Y]
    {f : Y → X} (hf : IsEmbedding f) : LocallyOrderableSpace Y := by
  constructor
  intro y
  obtain ⟨W, hw, o, ho⟩ := LocallyOrderableSpace.out (f y)
  obtain ⟨C, hc, hcl, hs⟩ := exists_mem_nhds_isClosed_subset ((hf.continuous.tendsto y) hw)
  have : CompactSpace C := isCompact_iff_compactSpace.mp hcl.isCompact
  let g : C → W := fun t ↦ ⟨f t.val, hs t.property⟩
  have hg : IsEmbedding g := IsEmbedding.subtypeVal.of_comp_iff.mp
    (hf.comp IsEmbedding.subtypeVal)
  exact ⟨C, hc, CompactHausdorff.linearlyOrderable_of_compact_continuous_injective
    hg.continuous hg.injective⟩

section Compact

variable [T2Space X] [CompactSpace X] [PreconnectedSpace X]

private theorem minimal (p q : X) :
    ∃ K : Set X, IsClosed K ∧ IsPreconnected K ∧ p ∈ K ∧ q ∈ K ∧
      ∀ L ⊆ K, IsClosed L → IsPreconnected L → p ∈ L → q ∈ L → K ⊆ L := by
  let S : Set (Set X) := {K | IsClosed K ∧ IsPreconnected K ∧ p ∈ K ∧ q ∈ K}
  have hu : univ ∈ S := ⟨isClosed_univ, isPreconnected_univ, trivial, trivial⟩
  obtain ⟨K, -, hk, hm⟩ := zorn_superset_nonempty S (fun c hc hch hn ↦ by
    have : Nonempty c := hn.to_subtype
    let D : c → Set X := Subtype.val
    have hd : Directed (· ⊇ ·) D := fun a b ↦
      (hch.total a.property b.property).elim (fun h ↦ ⟨a, subset_rfl, h⟩)
        (fun h ↦ ⟨b, h, subset_rfl⟩)
    have hcl (i : c) : IsClosed (D i) := (hc i.property).1
    refine ⟨⋂ i, D i, ⟨isClosed_iInter hcl, ?_, mem_iInter.mpr fun i ↦ (hc i.property).2.2.1,
      mem_iInter.mpr fun i ↦ (hc i.property).2.2.2⟩, fun U hU ↦ iInter_subset D ⟨U, hU⟩⟩
    apply (isPreconnected_iff_subset_of_fully_disjoint_closed (isClosed_iInter hcl)).mpr
    intro A B ha hb hcover hdis
    obtain ⟨U, V, hu, hv, hua, hvb, huv⟩ := normal_separation ha hb hdis
    obtain ⟨i, hi⟩ := exists_subset_nhds_of_isCompact' hd (fun i ↦ (hcl i).isCompact)
      hcl ((hu.union hv).mem_nhdsSet.mpr (hcover.trans (union_subset_union hua hvb)))
    rcases isPreconnected_iff_subset_of_disjoint.mp (hc i.property).2.1 U V hu hv hi
      (by rw [huv.inter_eq, inter_empty]) with h | h
    · exact Or.inl fun x hx ↦ (hcover hx).resolve_right
        fun h' ↦ huv.notMem_of_mem_left (h (mem_iInter.mp hx i)) (hvb h')
    · exact Or.inr fun x hx ↦ (hcover hx).resolve_left
        fun h' ↦ huv.notMem_of_mem_right (h (mem_iInter.mp hx i)) (hua h')) univ hu
  exact ⟨K, hk.1, hk.2.1, hk.2.2.1, hk.2.2.2,
    fun _ h hcl hp hx hy ↦ hm ⟨hcl, hp, hx, hy⟩ h⟩

variable [LocallyOrderableSpace X]

private theorem irreducible (p q : X) :
    ∃ K : Set X, IsClosed K ∧ IsPreconnected K ∧ p ∈ K ∧ q ∈ K ∧
      ∀ x : K, x.val ≠ p → x.val ≠ q → ¬IsPreconnected (({x} : Set K)ᶜ) := by
  obtain ⟨K, hcl, hp, ha, hb, hm⟩ := minimal p q
  have : CompactSpace K := isCompact_iff_compactSpace.mp hcl.isCompact
  have : PreconnectedSpace K := Subtype.preconnectedSpace hp
  have : LocallyOrderableSpace K :=
    localOrderCompact (IsEmbedding.subtypeVal (p := (· ∈ K)))
  have : LocallyConnectedSpace K := LocallyOrderableSpace.connectedLocal
  refine ⟨K, hcl, hp, ha, hb, ?_⟩
  intro x hxp hxq hn
  let U := ({x} : Set K)ᶜ
  have hu : IsOpen U := isClosed_singleton.isOpen_compl
  have : LocallyConnectedSpace U := hu.locallyConnectedSpace
  have : LocallyCompactSpace U := hu.locallyCompactSpace
  have : PreconnectedSpace U := Subtype.preconnectedSpace hn
  let a : U := ⟨⟨p, ha⟩, fun h ↦ hxp (congrArg Subtype.val (Eq.symm h))⟩
  let b : U := ⟨⟨q, hb⟩, fun h ↦ hxq (congrArg Subtype.val (Eq.symm h))⟩
  obtain ⟨L, hL, hc, h1, h2⟩ := join a b
  let f : U → X := fun u ↦ u.val.val
  have hf : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
  have hs : f '' L ⊆ K := image_subset_iff.mpr fun u _ ↦ u.val.property
  obtain ⟨u, -, he⟩ := hm _ hs (hL.image hf).isClosed (hc.image _ hf.continuousOn)
    (mem_image_of_mem f h1) (mem_image_of_mem f h2) x.property
  exact u.property (Subtype.ext he)

end Compact

/-- A connected ordered neighbourhood with the given point as one endpoint. -/
def Endpoint (x : X) : Prop :=
  ∃ (V : Set X) (_ : IsOpen V) (hx : x ∈ V), IsPreconnected V ∧
    ∃ o : LinearOrder V, @OrderTopology V _ o.toPreorder ∧
      ∀ y : V, (⟨x, hx⟩ : V) ≤ y

private theorem endpoint_of_min [LinearOrder Y] [OrderTopology Y] {V : Set X}
    {x : X} (hv : IsOpen V) (hx : x ∈ V) (hp : IsPreconnected V)
    {f : V → Y} (hf : IsEmbedding f) (hmin : ∀ y : V, f ⟨x, hx⟩ ≤ f y) :
    Endpoint x := by
  have : PreconnectedSpace V := Subtype.preconnectedSpace hp
  classical
  let o := (Equiv.ofInjective f hf.injective).linearOrder
  have hm : StrictMono f := fun _ _ h ↦ h
  refine ⟨V, hv, hx, hp, o, ⟨?_⟩, hmin⟩
  rw [hf.isInducing.eq_induced]
  exact hm.induced_topology_eq_preorder (isPreconnected_range hf.continuous).ordConnected

/-- A point of a locally connected subspace outside its ambient interior is a local
endpoint. -/
theorem endpoint [LocallyConnectedSpace Y] [LocallyOrderableSpace X]
    {f : Y → X} (hf : IsEmbedding f) {y : Y} (hn : range f ∉ 𝓝 (f y)) :
    Endpoint y := by
  obtain ⟨W, hw, o, ho⟩ := LocallyOrderableSpace.out (f y)
  obtain ⟨V, ⟨hv, hy, hp⟩, hs⟩ :=
    (LocallyConnectedSpace.open_connected_basis y).mem_iff.mp ((hf.continuous.tendsto y) hw)
  let g : V → W := fun t ↦ ⟨f t.val, hs t.property⟩
  have hg : IsEmbedding g := IsEmbedding.subtypeVal.of_comp_iff.mp
    (hf.comp IsEmbedding.subtypeVal)
  let z : V := ⟨y, hy⟩
  by_cases hmin : ∀ a, g z ≤ g a
  · exact endpoint_of_min hv hy hp.isPreconnected hg hmin
  by_cases hmax : ∀ b, g b ≤ g z
  · exact endpoint_of_min (Y := Wᵒᵈ) (f := g) hv hy hp.isPreconnected hg hmax
  push Not at hmin hmax
  obtain ⟨a, ha⟩ := hmin
  obtain ⟨b, hb⟩ := hmax
  have : PreconnectedSpace V := Subtype.preconnectedSpace hp.isPreconnected
  have hr : range g ∈ 𝓝 (g z) := mem_of_superset (Icc_mem_nhds ha hb)
    ((isPreconnected_range hg.continuous).Icc_subset (mem_range_self a) (mem_range_self b))
  apply False.elim
  apply hn
  change range f ∈ 𝓝 (g z).val
  rw [← nhdsWithin_eq_nhds.mpr (show W ∈ 𝓝 (g z).val from hw), ← map_nhds_subtypeVal]
  apply mem_of_superset (image_mem_map hr)
  rintro _ ⟨_, ⟨a, rfl⟩, rfl⟩
  exact mem_range_self a.val

/-- Deleting a local endpoint cannot disconnect a connected space. -/
theorem Endpoint.noncut [PreconnectedSpace X] [T1Space X] {x : X} (h : Endpoint x) :
    IsPreconnected (({x} : Set X)ᶜ) := by
  obtain ⟨W, hw, hx, hc, o, ho, hm⟩ := h
  have : PreconnectedSpace W := Subtype.preconnectedSpace hc
  let p : W := ⟨x, hx⟩
  let D : Set X := Subtype.val '' Ioi p
  have hd : IsPreconnected D :=
    (CompactHausdorff.isPreconnected_Ioi_of_preconnectedSpace p).image _
      continuous_subtypeVal.continuousOn
  have he : D = W ∩ ({x} : Set X)ᶜ := by
    ext z
    constructor
    · rintro ⟨a, ha, rfl⟩
      exact ⟨a.property, fun h ↦ (ne_of_gt ha) (Subtype.ext h)⟩
    · rintro ⟨hz, hne⟩
      exact ⟨⟨z, hz⟩, lt_of_le_of_ne (hm _) (fun h ↦ hne (congrArg Subtype.val h.symm)), rfl⟩
  by_contra hn
  obtain ⟨U, V, hu, hv, hU, hV, hd', hp⟩ :=
    Characterisations.exists_separation_of_not_isPreconnected isClosed_singleton hn
  have hit (A B : Set X) (ha : IsOpen A) (hb : IsOpen B)
      (hne : A.Nonempty) (hdis : Disjoint A B) (hcov : A ∪ B = ({x} : Set X)ᶜ) :
      (D ∩ A).Nonempty := by
    have hcover : (univ : Set X) ⊆ A ∪ (B ∪ W) := by
      intro y _
      by_cases hxy : y = x
      · exact Or.inr (Or.inr (hxy.symm ▸ hx))
      have hy : y ∈ A ∪ B := by rw [hcov]; exact hxy
      exact hy.imp_right Or.inl
    obtain ⟨y, -, hy, hy'⟩ := isPreconnected_univ A (B ∪ W) ha (hb.union hw) hcover
      (by simpa using hne) ⟨x, trivial, Or.inr hx⟩
    have hyc : y ∈ ({x} : Set X)ᶜ := by rw [← hcov]; exact Or.inl hy
    rw [he]
    exact ⟨y, ⟨hy'.resolve_left (hdis.notMem_of_mem_left hy), hyc⟩, hy⟩
  obtain ⟨_, -, hz, hz'⟩ := hd U V hu hv (by rw [hp, he]; exact inter_subset_right)
    (hit U V hu hv hU hd' hp) (hit V U hv hu hV hd'.symm ((union_comm _ _).trans hp))
  exact disjoint_left.mp hd' hz hz'

/-- At a local endpoint, a nondegenerate locally connected continuum containing
the endpoint contains an ambient neighbourhood. -/
theorem Endpoint.nhds [T1Space X] {x : X} (h : Endpoint x) {S : Set X}
    [PreconnectedSpace S] [LocallyConnectedSpace S] (hx : x ∈ S) {y : X}
    (hy : y ∈ S) (hxy : x ≠ y) : S ∈ 𝓝 x := by
  obtain ⟨W, hw, hxw, -, o, ho, hm⟩ := h
  let p : S := ⟨x, hx⟩
  obtain ⟨U, ⟨hu, hp, hc⟩, hs⟩ :=
    (LocallyConnectedSpace.open_connected_basis p).mem_iff.mp
      ((continuous_subtypeVal.tendsto p) (hw.mem_nhds hxw))
  obtain ⟨b, hb, hbp⟩ : ∃ b ∈ U, b ≠ p := by
    by_contra! hn
    have he : U = {p} := Subset.antisymm (fun _ hz ↦ hn _ hz) (singleton_subset_iff.mpr hp)
    rw [he] at hu
    have hv := IsClopen.eq_univ ⟨isClosed_singleton, hu⟩ (singleton_nonempty p)
    exact hxy (congrArg Subtype.val
      (show (⟨y, hy⟩ : S) ∈ ({p} : Set S) from hv.symm ▸ mem_univ _)).symm
  let g : U → W := fun a ↦ ⟨a.val.val, hs a.property⟩
  have hg : Continuous g := (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
  have : PreconnectedSpace U := Subtype.preconnectedSpace hc.isPreconnected
  let z : W := ⟨x, hxw⟩
  let t := g ⟨b, hb⟩
  have hzt : z < t :=
    lt_of_le_of_ne (hm _) (fun h ↦ hbp (Subtype.ext (congrArg (Subtype.val : W → X) h.symm)))
  have hr : Icc z t ⊆ range g :=
    (isPreconnected_range hg).Icc_subset (mem_range_self (⟨p, hp⟩ : U))
      (mem_range_self (⟨b, hb⟩ : U))
  change S ∈ 𝓝 z.val
  rw [← nhdsWithin_eq_nhds.mpr (hw.mem_nhds hxw), ← map_nhds_subtypeVal z]
  apply mem_of_superset (image_mem_map (Iio_mem_nhds hzt))
  rintro _ ⟨w, hw', rfl⟩
  obtain ⟨a, rfl⟩ := hr ⟨hm w, le_of_lt hw'⟩
  exact a.val.property

private theorem smallOrder [Subsingleton X] :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder :=
  CompactHausdorff.linearlyOrderable_of_compact_continuous_injective
    (continuous_const : Continuous fun _ : X ↦ (0 : ℝ)) (fun _ _ _ ↦ Subsingleton.elim _ _)

/-- A compact connected locally orderable Hausdorff space with a local endpoint
is linearly orderable. -/
theorem Endpoint.order [LocallyOrderableSpace X] [T2Space X] [CompactSpace X]
    [PreconnectedSpace X] {p : X} (hp : Endpoint p) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  by_cases hs : Subsingleton X
  · exact smallOrder
  obtain ⟨a, b, hab, ha, hb⟩ :=
    Characterisations.exists_two_nonCutPoints_of_compact_connected_t2 hs
  obtain ⟨q, hpq, hq⟩ : ∃ q, p ≠ q ∧ IsPreconnected (({q} : Set X)ᶜ) := by
    by_cases hpa : p = a
    · exact ⟨b, hpa.symm ▸ hab, hb⟩
    · exact ⟨a, hpa, ha⟩
  obtain ⟨K, hcl, hc, hpK, hqK, hcut⟩ := irreducible p q
  have : CompactSpace K := isCompact_iff_compactSpace.mp hcl.isCompact
  have : PreconnectedSpace K := Subtype.preconnectedSpace hc
  have : LocallyOrderableSpace K :=
    localOrderCompact (IsEmbedding.subtypeVal (p := (· ∈ K)))
  have : LocallyConnectedSpace K := LocallyOrderableSpace.connectedLocal
  have hmem (x : X) (hx : x ∈ K) (hxq : x ≠ q) : K ∈ 𝓝 x := by
    by_cases hxp : x = p
    · subst x
      exact hp.nhds hpK hqK hpq
    by_contra hn
    apply hcut ⟨x, hx⟩ hxp hxq
    exact (endpoint IsEmbedding.subtypeVal (by rw [Subtype.range_val]; exact hn)).noncut
  have hsub : ({q} : Set X)ᶜ ⊆ interior K := hq.subset_of_closure_inter_subset isOpen_interior
    ⟨p, hpq, mem_interior_iff_mem_nhds.mpr (hmem _ hpK hpq)⟩
    (fun x hx ↦ mem_interior_iff_mem_nhds.mpr
      (hmem x (closure_minimal interior_subset hcl hx.1) hx.2))
  have hu : K = univ := eq_univ_of_forall fun x ↦ by
    by_cases hx : x = q
    · exact hx.symm ▸ hqK
    exact interior_subset (hsub hx)
  have horder := Characterisations.linearlyOrderable_of_compact_connected_t2_atMostTwoNonCutPoints
    (X := K) ⟨⟨p, hpK⟩, ⟨q, hqK⟩, fun x h1 h2 ↦
      hcut x (fun h ↦ h1 (Subtype.ext h)) (fun h ↦ h2 (Subtype.ext h))⟩
  exact (Homeomorph.linearlyOrderable_iff
    ((Homeomorph.setCongr hu).trans (Homeomorph.Set.univ X))).mp horder

/-- Every proper subcontinuum of a connected locally orderable Hausdorff space is
linearly orderable. -/
theorem properOrder [LocallyOrderableSpace X] [T2Space X] [PreconnectedSpace X]
    {K : Set X} (hk : IsCompact K) (hc : IsPreconnected K) (hne : K ≠ univ) :
    ∃ o : LinearOrder K, @OrderTopology K _ o.toPreorder := by
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : PreconnectedSpace K := Subtype.preconnectedSpace hc
  have : LocallyOrderableSpace K :=
    localOrderCompact (IsEmbedding.subtypeVal (p := (· ∈ K)))
  have : LocallyConnectedSpace K := LocallyOrderableSpace.connectedLocal
  rcases isEmpty_or_nonempty K with he | he
  · exact smallOrder
  obtain ⟨x⟩ := he
  have ho : ¬IsOpen K := fun h ↦ hne (IsClopen.eq_univ ⟨hk.isClosed, h⟩ ⟨x, x.property⟩)
  rw [isOpen_iff_mem_nhds] at ho
  push Not at ho
  obtain ⟨y, hy, hn⟩ := ho
  exact (endpoint (y := (⟨y, hy⟩ : K)) IsEmbedding.subtypeVal
    (by rw [Subtype.range_val]; exact hn)).order

/-- If every subcontinuum is linearly orderable, the compatible orders can be chosen
coherently by taking an ultrafilter limit of orders on larger and larger subcontinua. -/
theorem orderedUnion [T2Space X] [LocallyConnectedSpace X] [LocallyCompactSpace X]
    [PreconnectedSpace X] (h : ∀ K : Set X, IsCompact K → IsConnected K →
      ∃ o : LinearOrder K, @OrderTopology K _ o.toPreorder) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  classical
  rcases isEmpty_or_nonempty X with he | he
  · exact smallOrder
  let P := {K : Set X | IsCompact K ∧ IsConnected K}
  let pt (x : X) : P := ⟨{x}, isCompact_singleton, isConnected_singleton⟩
  have : Nonempty P := he.map pt
  have : IsDirectedOrder P := by
    constructor
    intro A B
    obtain ⟨a, ha⟩ := A.property.2.nonempty
    obtain ⟨b, hb⟩ := B.property.2.nonempty
    obtain ⟨K, hk, hc, h1, h2⟩ := join a b
    have hK : IsConnected K := ⟨⟨a, h1⟩, hc⟩
    refine ⟨⟨A.val ∪ K ∪ B.val, (A.property.1.union hk).union B.property.1,
      (A.property.2.union ⟨a, ha, h1⟩ hK).union ⟨b, Or.inr h2, hb⟩ B.property.2⟩, ?_, ?_⟩
    · exact fun _ hx ↦ Or.inl (Or.inl hx)
    · exact fun _ hx ↦ Or.inr hx
  let F := Ultrafilter.of (atTop : Filter P)
  have big (K : P) : ∀ᶠ (L : P) in F, K.val ⊆ L.val :=
    Ultrafilter.of_le (atTop : Filter P) (eventually_ge_atTop K)
  have contains (x : X) : ∀ᶠ (L : P) in F, x ∈ L.val := (big (pt x)).mono fun _ h ↦ h rfl
  choose o ho using fun K : P ↦ h K.val K.property.1 K.property.2
  let r (x y : X) (K : P) : Prop := ∃ (hx : x ∈ K.val) (hy : y ∈ K.val),
    @LE.le K.val (o K).toLE ⟨x, hx⟩ ⟨y, hy⟩
  let O : LinearOrder X :=
    { le := fun x y ↦ ∀ᶠ (K : P) in F, r x y K
      le_refl := fun x ↦ (contains x).mono fun K hx ↦ by
        let := o K
        exact ⟨hx, hx, le_rfl⟩
      le_trans := fun x y z hxy hyz ↦ (hxy.and hyz).mono fun K h ↦ by
        let := o K
        obtain ⟨⟨hx, hy, h1⟩, ⟨_, hz, h2⟩⟩ := h
        exact ⟨hx, hz, le_trans h1 h2⟩
      le_antisymm := fun x y hxy hyx ↦ by
        obtain ⟨K, ⟨_, _, h1⟩, ⟨_, _, h2⟩⟩ := (hxy.and hyx).exists
        let := o K
        exact congrArg Subtype.val (le_antisymm h1 h2)
      le_total := fun x y ↦ Ultrafilter.eventually_or.mp <|
        ((contains x).and (contains y)).mono fun K h ↦ by
          let := o K
          exact (le_total (⟨x, h.1⟩ : K.val) ⟨y, h.2⟩).imp
            (fun hz ↦ ⟨h.1, h.2, hz⟩) (fun hz ↦ ⟨h.2, h.1, hz⟩)
      toDecidableLE := Classical.decRel _ }
  have : GeneralizedOrderedSpace X := by
    refine { out := ⟨O, fun x U hu ↦ ?_⟩ }
    obtain ⟨K, hn, hk, hp, hs⟩ := compactBasis hu
    refine ⟨K, hn, ⟨?_⟩, hs⟩
    intro a ha b hb c hc
    let A : P := ⟨K, hk, ⟨⟨x, mem_of_mem_nhds hn⟩, hp⟩⟩
    have hr : ∀ᶠ (L : P) in F, r a c L ∧ r c b L :=
      Filter.Eventually.and (show ∀ᶠ (L : P) in F, r a c L from hc.1) hc.2
    obtain ⟨L, hAL, ⟨_, hcL, h1⟩, ⟨_, _, h2⟩⟩ := ((big A).and hr).exists
    let := o L
    have := ho L
    have : PreconnectedSpace K := Subtype.preconnectedSpace hp
    let i : K → L.val := inclusion hAL
    have hi : IsPreconnected (range i) :=
      isPreconnected_range (IsEmbedding.inclusion hAL).continuous
    obtain ⟨z, hz⟩ := hi.Icc_subset (mem_range_self (⟨a, ha⟩ : K))
      (mem_range_self (⟨b, hb⟩ : K)) (show (⟨c, hcL⟩ : L.val) ∈ _ from ⟨h1, h2⟩)
    exact (show z.val = c from congrArg Subtype.val hz) ▸ z.property
  exact GeneralizedOrderedSpace.orderable_of_connected

/-- A noncompact connected regular locally orderable space is linearly orderable. -/
theorem noncompact [LocallyOrderableSpace X] [RegularSpace X] [PreconnectedSpace X]
    (hn : ¬CompactSpace X) : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  have : T2Space X := LocallyOrderableSpace.tychonoff.2
  have : LocallyConnectedSpace X := LocallyOrderableSpace.connectedLocal
  have : LocallyCompactSpace X := LocallyOrderableSpace.localCompact
  apply orderedUnion
  intro K hk hc
  apply properOrder hk hc.isPreconnected
  rintro rfl
  exact hn (isCompact_univ_iff.mp hk)

/-- A compact space with second-countable local models is second countable. -/
theorem compactCharts [CompactSpace X] [SecondCountableTopology Y]
    (h : LocalModels.Charts X Y) : SecondCountableTopology X := by
  have charts (x : X) : ∃ e : OpenPartialHomeomorph X Y, x ∈ e.source := h.out x
  choose e he using charts
  let : ChartedSpace Y X := ⟨univ, e, he, fun _ ↦ trivial⟩
  exact ChartedSpace.secondCountable_of_sigmaCompact Y X

/-- A nonseparable connected Hausdorff manifold with boundary in dimension one is
linearly orderable. -/
theorem nonseparable [PreconnectedSpace X] [T2Space X]
    (h : LocalModels.Charts X (Set.Ici (0 : ℝ))) (hn : ¬SeparableSpace X) :
    ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder := by
  have : LocallyCompactSpace X := LocalModels.half_compact h
  have : LocallyOrderableSpace X := LocallyOrderableSpace.halfLine h
  apply noncompact
  intro hc
  have : SecondCountableTopology X :=
    compactCharts h
  exact hn inferInstance

/-- Separable connected regular locally orderable spaces are locally path connected. -/
theorem separableLocalPath [LocallyOrderableSpace X] [RegularSpace X]
    [PreconnectedSpace X] [SeparableSpace X] : LocallyPathConnectedSpace X := by
  have : LocallyConnectedSpace X := LocallyOrderableSpace.connectedLocal
  apply locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr
  intro x U hu hx
  obtain ⟨W, hw, o, ho⟩ := LocallyOrderableSpace.out x
  obtain ⟨V, ⟨hv, h, hc⟩, hs⟩ :=
    (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp (inter_mem hw (hu.mem_nhds hx))
  have : PreconnectedSpace V := Subtype.preconnectedSpace hc.isPreconnected
  have : Nonempty V := ⟨⟨x, h⟩⟩
  have : SeparableSpace V := hv.isOpenEmbedding_subtypeVal.separableSpace
  let g : V → W := inclusion (hs.trans inter_subset_left)
  have hg : IsEmbedding g := IsEmbedding.inclusion _
  have : OrdConnected (range g) := (isPreconnected_range hg.continuous).ordConnected
  have : ContractibleSpace V :=
    PolishSpaces.connected_nonempty_linearlyOrderable_separable_contractible
      ((Homeomorph.linearlyOrderable_iff hg.toHomeomorph).mpr ⟨inferInstance, inferInstance⟩)
  have hp : IsPathConnected V := isPathConnected_iff_pathConnectedSpace.mpr inferInstance
  exact mem_of_superset (hv.mem_nhds h) (hp.subset_pathComponentIn h
    (hs.trans inter_subset_right))

/-- The only separable connected regular locally orderable space without a compatible
global order is the circle. -/
theorem separableCircle [LocallyOrderableSpace X] [RegularSpace X]
    [PreconnectedSpace X] [SeparableSpace X]
    (hn : ¬∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) :
    Nonempty (X ≃ₜ Circle) := by
  have : T2Space X := LocallyOrderableSpace.tychonoff.2
  have : CompactSpace X := by_contra fun hc ↦ hn (noncompact hc)
  have : LocallyPathConnectedSpace X := separableLocalPath
  have hi : ¬HasIsolatedPoint X := by
    intro h
    obtain ⟨x, hx⟩ := h.exists_isOpen_singleton
    have hu := IsClopen.eq_univ ⟨isClosed_singleton, hx⟩ (singleton_nonempty x)
    have : Subsingleton X := by
      have he (z : X) : z = x := show z ∈ ({x} : Set X) from hu.symm ▸ mem_univ z
      exact ⟨fun a b ↦ (he a).trans (he b).symm⟩
    exact hn smallOrder
  have hh := LocallyOrderableSpace.pathHalfLine hi
  have : SecondCountableTopology X := compactCharts hh
  by_cases hm : LocalModels.Charts X ℝ
  · apply Characterisations.compact_connected_oneManifold hm
    intro h
    exact hn smallOrder
  obtain ⟨e⟩ :=
    Characterisations.compact_connected_oneManifold_with_boundary_not_manifold hh hm
  exact absurd ((Homeomorph.linearlyOrderable_iff e).mpr ⟨inferInstance, inferInstance⟩) hn

end TopologyByExample.OrderedRecognition
