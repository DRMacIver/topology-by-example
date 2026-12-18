/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniformUltrafilterOmegaOne
public import Mathlib.Topology.InductiveDimension.Classes
public import Mathlib.Topology.Spectral.Prespectral

/-!
# A locally compact biconnected space with no countable dispersion set

A family of faces of a Cantor cube is indexed by points carrying a uniform ultrafilter.
Adjoin a point for each face as the point at infinity of the complement of that face.
Small sets of added points can be separated by coordinates, whereas any cylinder
accumulates at a large set of added points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.UltrafilterCubeExtension

open UniformUltrafilterOmegaOne

/-- The labels for the added points. -/
abbrev Label := UniformUltrafilterOmegaOne

/-- A coordinate records a small set of labels and a single label. -/
abbrev Coord := {S : Set Label // S ∉ ultra} × Label

/-- The open Cantor cube in the extension. -/
abbrev Cube := Coord → Bool

open Classical in
/-- Values prescribed by the label on its face. -/
def vertex (p : Label) (i : Coord) : Bool := decide (i.2 = p)

/-- The coordinates fixed by the face of a label are those whose small set contains it. -/
def face (p : Label) : Set Cube := {x | ∀ i, p ∈ i.1.val → x i = vertex p i}

private theorem closed_face (p : Label) : IsClosed (face p) := by
  simp only [face, ofPred_forall]
  exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
    isClosed_eq (continuous_apply i) continuous_const

/-- The cube together with one new point for each label. -/
inductive Space
  | base (x : Cube)
  | hub (p : Label)

open Space

/-- An open set containing a new point must contain a punctured neighbourhood of its face. -/
instance : TopologicalSpace Space where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ ∀ p, hub p ∈ U → IsOpen (face p ∪ base ⁻¹' U)
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun p hp ↦ ?_⟩
    rw [preimage_inter, union_inter_distrib_left]
    exact (hu.2 p hp.1).inter (hv.2 p hp.2)
  isOpen_sUnion S hs := by
    have ho : IsOpen (base ⁻¹' ⋃₀ S) := by
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    refine ⟨ho, fun p hp ↦ ?_⟩
    obtain ⟨U, hu, hp⟩ := mem_sUnion.mp hp
    have hsub : base ⁻¹' U ⊆ base ⁻¹' ⋃₀ S := preimage_mono (subset_sUnion_of_mem hu)
    simpa only [union_assoc, union_eq_self_of_subset_left hsub] using ((hs U hu).2 p hp).union ho

private theorem continuous_base : Continuous base := continuous_def.mpr fun _ h ↦ h.1

private theorem open_image_base {V : Set Cube} (hv : IsOpen V) : IsOpen (base '' V) := by
  have hin : Function.Injective base := fun _ _ h ↦ base.inj h
  refine ⟨by rwa [preimage_image_eq _ hin], ?_⟩
  rintro p ⟨x, -, he⟩
  cases he

open Classical in
private def collapse (p : Label) (x : Cube) : Space :=
  if x ∈ face p then hub p else base x

private theorem continuous_collapse (p : Label) : Continuous (collapse p) := by
  rw [continuous_def]
  intro U hu
  by_cases hp : hub p ∈ U
  · have he : collapse p ⁻¹' U = face p ∪ base ⁻¹' U := by
      ext x
      by_cases hx : x ∈ face p <;> simp [collapse, hx, hp]
    exact he.symm ▸ hu.2 p hp
  · have he : collapse p ⁻¹' U = base ⁻¹' U \ face p := by
      ext x
      by_cases hx : x ∈ face p <;> simp [collapse, hx, hp]
    exact he.symm ▸ hu.1.sdiff (closed_face p)

private theorem open_patch (p : Label) {V : Set Cube} (hv : IsOpen V) (hk : face p ⊆ V) :
    IsOpen (insert (hub p) (base '' (V \ face p))) := by
  have he : base ⁻¹' insert (hub p) (base '' (V \ face p)) = V \ face p := by
    ext x
    simp
  refine ⟨he.symm ▸ hv.sdiff (closed_face p), ?_⟩
  rintro q (heq | ⟨x, -, heq⟩)
  · cases heq
    rw [he, show face p ∪ V \ face p = V by grind]
    exact hv
  · cases heq

/-- At an added point, shrink an open neighbourhood of its whole face to a compact one
and take its image under the collapse of that face. -/
theorem locallyCompactSpace : LocallyCompactSpace Space := by
  refine ⟨fun x U hu ↦ ?_⟩
  obtain ⟨V, hVU, hv, hx⟩ := mem_nhds_iff.mp hu
  cases x with
  | base x =>
    obtain ⟨K, hK, hsub, hc⟩ := local_compact_nhds ((hv.1).mem_nhds (show x ∈ base ⁻¹' V from hx))
    refine ⟨base '' K, ?_, (image_subset_iff.mpr hsub).trans hVU, hc.image continuous_base⟩
    obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hK
    exact mem_of_superset ((open_image_base ho).mem_nhds (mem_image_of_mem _ hx)) (image_mono hw)
  | hub p =>
    obtain ⟨L, hc, hl, hsub⟩ := exists_compact_between (closed_face p).isCompact (hv.2 p hx)
      subset_union_left
    refine ⟨collapse p '' L, ?_, ?_, hc.image (continuous_collapse p)⟩
    · refine mem_of_superset ((open_patch p isOpen_interior hl).mem_nhds (mem_insert _ _)) ?_
      rintro y (rfl | ⟨z, ⟨hz, hn⟩, rfl⟩)
      · have hm : vertex p ∈ face p := fun _ _ ↦ rfl
        exact ⟨vertex p, interior_subset (hl hm), by simp [collapse, hm]⟩
      · exact ⟨z, interior_subset hz, by simp [collapse, hn]⟩
    · rintro _ ⟨z, hz, rfl⟩
      apply hVU
      unfold collapse
      split
      · exact hx
      · exact (hsub hz).resolve_left ‹_›

/-- The space has a base of compact open sets: clopen subsets of the cube at its points, and
at an added point the collapse of a clopen neighbourhood of its face. -/
theorem prespectralSpace : PrespectralSpace Space := by
  refine .of_isTopologicalBasis (B := {U | IsOpen U ∧ IsCompact U})
    (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun x U hx hu ↦ ?_) fun _ h ↦ h.2
  cases x with
  | base x =>
    obtain ⟨C, hC, hxC, hCU⟩ := (isTopologicalBasis_isClopen (X := Cube)).exists_subset_of_mem_open
      (show x ∈ base ⁻¹' U from hx) hu.1
    exact ⟨base '' C, ⟨open_image_base hC.isOpen, hC.isClosed.isCompact.image continuous_base⟩,
      mem_image_of_mem _ hxC, image_subset_iff.mpr hCU⟩
  | hub p =>
    obtain ⟨C, hC, hfC, hCU⟩ := exists_clopen_of_closed_subset_open (closed_face p)
      (hu.2 p hx) subset_union_left
    have hm : vertex p ∈ face p := fun _ _ ↦ rfl
    have he : collapse p '' C = insert (hub p) (base '' (C \ face p)) := by
      ext y
      constructor
      · rintro ⟨z, hz, rfl⟩
        by_cases hzf : z ∈ face p
        · simp [collapse, hzf]
        · simp only [collapse, hzf, ite_false]
          exact Or.inr ⟨z, ⟨hz, hzf⟩, rfl⟩
      · rintro (rfl | ⟨z, ⟨hz, hzf⟩, rfl⟩)
        · exact ⟨vertex p, hfC hm, by simp [collapse, hm]⟩
        · exact ⟨z, hz, by simp [collapse, hzf]⟩
    refine ⟨collapse p '' C, ⟨he ▸ open_patch p hC.isOpen hfC,
      hC.isClosed.isCompact.image (continuous_collapse p)⟩, ⟨vertex p, hfC hm, ?_⟩, ?_⟩
    · simp [collapse, hm]
    · rintro _ ⟨z, hz, rfl⟩
      unfold collapse
      split
      · exact hx
      · exact (hCU hz).resolve_left ‹_›

/-- The two sides of a coordinate on the cube and the added points for which that
coordinate is fixed. -/
private def side (i : Coord) (b : Bool) : Set Space :=
  {z | match z with
    | base x => x i = b
    | hub p => p ∈ i.1.val ∧ vertex p i = b}

private theorem open_side (i : Coord) (b : Bool) : IsOpen (side i b) := by
  have ho : IsOpen (base ⁻¹' side i b) := by
    change IsOpen ((fun x : Cube ↦ x i) ⁻¹' ({b} : Set Bool))
    exact (isOpen_discrete _).preimage (continuous_apply i)
  refine ⟨ho, fun p hp ↦ ?_⟩
  have hs : face p ⊆ base ⁻¹' side i b :=
    fun x hx ↦ (hx i hp.1).trans hp.2
  rwa [union_eq_self_of_subset_left hs]

private theorem single_side {A : Set Space} (ha : IsPreconnected A) (i : Coord)
    (hs : hub ⁻¹' A ⊆ i.1.val) {p : Label} (hp : hub p ∈ A) :
    A ⊆ side i (vertex p i) := by
  apply ha.subset_left_of_subset_union (open_side i _) (open_side i (!vertex p i)) _ _
    ⟨hub p, hp, hs hp, rfl⟩
  · rw [disjoint_left]
    rintro (x | q) h₁ h₂
    · exact Bool.not_ne_self _ (h₂.symm.trans h₁)
    · exact Bool.not_ne_self _ (h₂.2.symm.trans h₁.2)
  · rintro (x | q) hx
    · change x i = vertex p i ∨ x i = !vertex p i
      cases x i <;> cases vertex p i <;> decide
    · have h : vertex q i = vertex p i ∨ vertex q i = !vertex p i := by
        cases vertex q i <;> cases vertex p i <;> decide
      exact h.imp (fun e ↦ ⟨hs hx, e⟩) (fun e ↦ ⟨hs hx, e⟩)

private theorem large_of_preconnected {A : Set Space} (ha : IsPreconnected A)
    (hnt : A.Nontrivial) : hub ⁻¹' A ∈ ultra := by
  by_contra hs
  by_cases hex : ∃ p, hub p ∈ A
  · obtain ⟨p, hp⟩ := hex
    have he (q : Label) (hq : hub q ∈ A) : q = p := by
      let i : Coord := (⟨hub ⁻¹' A, hs⟩, p)
      have h : vertex q i = vertex p i := (single_side ha i Subset.rfl hp hq).2
      simpa [vertex, i, eq_comm] using h
    have hk {x : Cube} (hx : base x ∈ A) : x ∈ face p := by
      intro i hi
      have hsub : hub ⁻¹' A ⊆ i.1.val := by
        intro q hq
        exact he q hq ▸ hi
      exact single_side ha i hsub hp hx
    let U := insert (hub p) (base '' (univ \ face p))
    have ho : IsOpen U := open_patch p isOpen_univ (subset_univ _)
    have hcov : A ⊆ U ∪ range base := by
      rintro (x | q) hx
      · exact Or.inr (mem_range_self _)
      · exact Or.inl (he q hx ▸ mem_insert _ _)
    have hall : A ⊆ {hub p} := by
      rintro (x | q) hx
      · have hr : IsOpen (range base) := by simpa using open_image_base isOpen_univ
        obtain ⟨z, hz, hu, ⟨y, rfl⟩⟩ := ha U _ ho hr hcov ⟨_, hp, mem_insert _ _⟩
          ⟨_, hx, mem_range_self _⟩
        rcases hu with h | ⟨w, hw, h⟩
        · cases h
        · exact (hw.2 (base.inj h ▸ hk hz)).elim
      · exact congrArg hub (he q hx)
    exact hnt.not_subsingleton (subsingleton_singleton.anti hall)
  · have hs : A ⊆ range base := by
      rintro (x | q) _
      · exact mem_range_self _
      · exact (hex ⟨q, ‹_›⟩).elim
    have hin : Function.Injective base := fun _ _ h ↦ base.inj h
    have hem : IsOpenEmbedding base :=
      .of_continuous_injective_isOpenMap continuous_base hin fun _ h ↦ open_image_base h
    have ht := ha.preimage_of_isOpenMap hin hem.isOpenMap hs
    have hsub := TotallyDisconnectedSpace.isTotallyDisconnected_univ
      (α := Cube) _ (subset_univ _) ht
    apply hnt.not_subsingleton
    rw [← image_preimage_eq_of_subset hs]
    exact hsub.image _

/-- Stability under arbitrary changes away from the coordinates with empty small set. -/
private def Stable (Q : Set Cube) : Prop :=
  ∀ x ∈ Q, ∀ y : Cube, (∀ i, i.1.val = ∅ → y i = x i) → y ∈ Q

private theorem finite_coordinates {V : Set Cube} (hv : IsOpen V) {x : Cube} (hx : x ∈ V) :
    ∃ F : Finset Coord, ∀ y : Cube, (∀ i ∈ F, y i = x i) → y ∈ V := by
  obtain ⟨F, W, hw, hs⟩ := isOpen_pi_iff.mp hv x hx
  exact ⟨F, fun y hy ↦ hs fun i hi ↦ (hy i hi).symm ▸ (hw i hi).2⟩

/-- A cylinder accumulates at every added point whose face leaves its coordinates free.
This continues to hold after fixing any of the coordinates common to all the faces. -/
private theorem meet_cylinder {Q : Set Cube} (hq : Stable Q) {x : Cube} (hx : x ∈ Q)
    (F : Finset Coord) (p : Label) (hp : ∀ i ∈ F, p ∉ i.1.val)
    {V : Set Space} (hv : IsOpen V) (hv' : hub p ∈ V) :
    ∃ y ∈ Q, base y ∈ V ∧ ∀ i ∈ F, y i = x i := by
  classical
  let z : Cube := fun i ↦ if p ∈ i.1.val then vertex p i else x i
  have hz : z ∈ face p := fun i hi ↦ by simp [z, hi]
  obtain ⟨G, hg⟩ := finite_coordinates (hv.2 p hv') (Or.inl hz)
  have hu : (Prod.snd '' (↑(F ∪ G) : Set Coord))ᶜ ∈ ultra :=
    ultra.compl_mem_iff_notMem.mpr (notMem_ultra_of_countable
      (((F ∪ G).finite_toSet.image Prod.snd).countable))
  obtain ⟨q, hq'⟩ := Filter.nonempty_of_mem hu
  let j : Coord := (⟨{p}, notMem_ultra_of_countable (countable_singleton p)⟩, q)
  have hj : p ∈ j.1.val := mem_singleton p
  have hj' : j ∉ F ∪ G := fun h ↦ hq' ⟨j, h, rfl⟩
  let y := Function.update z j (!z j)
  have hne : y ∉ face p := by
    intro h
    have e := (h j hj).trans (hz j hj).symm
    simp [y] at e
  refine ⟨y, hq x hx y ?_, (hg y ?_).resolve_left hne, ?_⟩
  · intro i hi
    have hij : i ≠ j := by
      rintro rfl
      exact (show p ∉ j.1.val by rw [hi]; simp) hj
    simp [y, Function.update_of_ne hij, z, hi]
  · intro i hi
    exact Function.update_of_ne (show i ≠ j from fun e ↦ hj' (e ▸ Finset.mem_union_right _ hi)) _ _
  · intro i hi
    have hij : i ≠ j := fun e ↦ hp i hi (e ▸ hj)
    simp [y, Function.update_of_ne hij, z, hp i hi]

private def piece (Q : Set Cube) (S : Set Label) : Set Space := base '' Q ∪ hub '' S

private theorem large_accumulation {Q : Set Cube} (hq : Stable Q) (hne : Q.Nonempty)
    {S : Set Label} {U : Set Space} (hu : IsOpen U) (hm : (piece Q S ∩ U).Nonempty) :
    ∀ᶠ p in (ultra : Filter Label), hub p ∈ closure (piece Q S ∩ U) := by
  have hex : ∃ x ∈ Q, base x ∈ U := by
    obtain ⟨_, (⟨x, hx, rfl⟩ | ⟨p, -, rfl⟩), h⟩ := hm
    · exact ⟨_, hx, h⟩
    · obtain ⟨x, hx⟩ := hne
      obtain ⟨y, hy, hy', -⟩ := meet_cylinder hq hx ∅ p (by simp) hu h
      exact ⟨_, hy, hy'⟩
  obtain ⟨x, hx, hx'⟩ := hex
  obtain ⟨F, hf⟩ := finite_coordinates hu.1 (show x ∈ base ⁻¹' U from hx')
  have hev : ∀ᶠ p in (ultra : Filter Label), ∀ i ∈ F, p ∉ i.1.val :=
    (eventually_all_finite F.finite_toSet).mpr fun i _ ↦ ultra.compl_mem_iff_notMem.mpr i.1.property
  filter_upwards [hev] with p hp
  rw [mem_closure_iff]
  intro V hv hv'
  obtain ⟨y, hy, hy', h⟩ := meet_cylinder hq hx F p hp hv hv'
  exact ⟨base y, hy', Or.inl (mem_image_of_mem _ hy), hf y h⟩

private theorem preconnected_piece {Q : Set Cube} (hq : Stable Q) (hne : Q.Nonempty)
    {S : Set Label} (hs : S ∈ ultra) : IsPreconnected (piece Q S) := by
  intro U V hu hv hcov h₁ h₂
  obtain ⟨p, hp, hu', hv'⟩ :=
    ((show ∀ᶠ p in (ultra : Filter Label), p ∈ S from hs).and
      ((large_accumulation hq hne hu h₁).and (large_accumulation hq hne hv h₂))).exists
  rcases hcov (Or.inr (mem_image_of_mem hub hp)) with h | h
  · obtain ⟨z, hz, hz', hz''⟩ := mem_closure_iff.mp hv' U hu h
    exact ⟨z, hz', hz, hz''⟩
  · obtain ⟨z, hz, hz', hz''⟩ := mem_closure_iff.mp hu' V hv h
    exact ⟨z, hz', hz'', hz⟩

/-- The whole space is connected and any two nondegenerate connected subsets meet a
common added point. -/
theorem biconnectedSpace : BiconnectedSpace Space := by
  have he : piece univ univ = univ := by
    apply eq_univ_of_forall
    rintro (x | p)
    · exact Or.inl (mem_image_of_mem _ (mem_univ _))
    · exact Or.inr (mem_image_of_mem _ (mem_univ _))
  have : PreconnectedSpace Space := by
    refine ⟨?_⟩
    rw [← he]
    exact preconnected_piece (fun _ _ _ _ ↦ mem_univ _) univ_nonempty Filter.univ_mem
  refine ⟨fun A B ha hb hd _ ↦ ?_⟩
  by_contra! h
  obtain ⟨p, hp, hp'⟩ := Filter.nonempty_of_mem
    (Filter.inter_mem (large_of_preconnected ha h.1) (large_of_preconnected hb h.2))
  exact disjoint_left.mp hd (show hub p ∈ A from hp) hp'

private def freeCoord (p : Label) : Coord := (⟨∅, notMem_ultra_of_countable countable_empty⟩, p)

private theorem avoid_countable {D : Set Space} (hd : D.Countable) :
    ∃ Q : Set Cube, Stable Q ∧ Q.Nonempty ∧ ∀ x ∈ Q, base x ∉ D := by
  let f (x : Cube) (p : Label) := x (freeCoord p)
  let g (q p : Label) := vertex q (freeCoord p)
  have hin : Function.Injective g := by
    intro p q he
    by_contra hn
    have h := congrFun he p
    simp [g, vertex, freeCoord, hn] at h
  have hc := ((hd.preimage (show Function.Injective base from fun _ _ h ↦ base.inj h)).image
    f).preimage hin
  obtain ⟨q, hq⟩ := Filter.nonempty_of_mem
    (ultra.compl_mem_iff_notMem.mpr (notMem_ultra_of_countable hc))
  refine ⟨{x | f x = g q}, ?_, ⟨vertex q, rfl⟩, ?_⟩
  · intro x hx y hy
    exact (show f y = f x from funext fun p ↦ hy (freeCoord p) rfl).trans hx
  · exact fun x hx h ↦ hq ⟨x, h, hx⟩

/-- Any countable deletion leaves a connected set meeting both the cube and the added
points. Fix free coordinates to avoid the deleted points of the cube. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet Space := by
  rintro ⟨⟨D, hd, ht⟩⟩
  obtain ⟨Q, hq, hne, hsub⟩ := avoid_countable hd
  have hh : (hub ⁻¹' D)ᶜ ∈ ultra := ultra.compl_mem_iff_notMem.mpr (notMem_ultra_of_countable
    (hd.preimage (show Function.Injective hub from fun _ _ h ↦ hub.inj h)))
  have hs : piece Q (hub ⁻¹' D)ᶜ ⊆ Dᶜ := by
    rintro _ (⟨x, hx, rfl⟩ | ⟨p, hp, rfl⟩)
    · exact hsub x hx
    · exact hp
  obtain ⟨x, hx⟩ := hne
  obtain ⟨p, hp⟩ := Filter.nonempty_of_mem hh
  have he := ht _ hs (preconnected_piece hq ⟨x, hx⟩ hh)
    (show base x ∈ piece Q (hub ⁻¹' D)ᶜ from Or.inl (mem_image_of_mem _ hx))
    (show hub p ∈ piece Q (hub ⁻¹' D)ᶜ from Or.inr (mem_image_of_mem _ hp))
  cases he

end TopologyByExample.UltrafilterCubeExtension
