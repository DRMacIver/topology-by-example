/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.SetTheory.Ordinal.Basic
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle01
import all TopologyByExample.Theorems.AlgebraicTopology.Bundle01
public import TopologyByExample.Theorems.AlgebraicTopology.Bundle04
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CompactHausdorffCore
import all TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle04
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.Compactness.Bundle09
public import TopologyByExample.Theorems.Connectedness.Bundle12
public import TopologyByExample.Theorems.DomainTheory.Bundle01
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle02
public import TopologyByExample.Theorems.LocalOrderCover
import all TopologyByExample.Theorems.LocalOrderCover
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle08
public import TopologyByExample.Theorems.Separation.Bundle04
public import TopologyByExample.Theorems.Separation.Bundle05
import all TopologyByExample.Theorems.SingularHomologyMayerVietoris

/-!
# `TopologyByExample.Theorems.OrderAndOrdinal.Bundle09`

Consolidated from 5 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.LongLineMultiplication
section _Consolidated_001

/-!
# The long line has no H-space multiplication

Homotopies of the identity preserve unboundedness on every final segment.
Taking the two arguments of a hypothetical multiplication to opposite
ends forces a failure of continuity already on a convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace
open scoped unitInterval

namespace TopologyByExample
namespace LongLineMultiplication

variable {A : Type*} [ConditionallyCompleteLinearOrder A] [TopologicalSpace A]
    [OrderTopology A] [NoMaxOrder A]

/-- On an ordered space where countable sets are bounded above, a self-map
homotopic to the identity is unbounded on every final segment. -/
theorem unbounded (hb : ∀ S : Set A, S.Countable → BddAbove S)
    {f : C(A, A)} (hf : f.Homotopic (ContinuousMap.id A)) (a b : A) :
    ∃ x ≥ a, b ≤ f x := by
  by_contra! h
  obtain ⟨F⟩ := hf.symm
  obtain ⟨D, hd, ht⟩ := exists_countable_dense I
  let L (t : I) (b : A) := {x : A | F (t,x) ≤ b}
  have hc (t b) : IsClosed (L t b) :=
    isClosed_le (F.continuous.comp (continuous_const.prodMk continuous_id)) continuous_const
  let T := {t ∈ D | ∃ b, ¬ BddAbove (L t b)}
  have : Countable T := (hd.mono (show T ⊆ D from fun _ h ↦ h.1)).to_subtype
  choose u hu using fun t : T ↦ t.property.2
  obtain ⟨c, hc'⟩ := hb _ ((countable_range u).insert (max a b))
  obtain ⟨d, hcd⟩ := exists_gt c
  obtain ⟨e, hde⟩ := exists_gt d
  have : Countable (D \ T : Set I) := (hd.mono sdiff_subset).to_subtype
  have hu' (t : (D \ T : Set I)) : BddAbove (L t e) := by
    by_contra h
    exact t.property.2 ⟨t.property.1, e, h⟩
  choose r hr using hu'
  obtain ⟨m, hm⟩ := hb _ ((countable_range r).insert e)
  obtain ⟨n, hmn⟩ := exists_gt m
  obtain ⟨x, hx, he⟩ := HomotopyMore.meet hb (fun t : T ↦ L t (u t)) (fun _ ↦ hc _ _) hu n
  have hmx := hmn.trans_le hx
  have hdx := hde.le.trans ((hm (.inl rfl)).trans hmx.le)
  have hab : max a b ≤ c := hc' (.inl rfl)
  have hf' : Continuous fun t ↦ F (t,x) :=
    F.continuous.comp (continuous_id.prodMk continuous_const)
  have hs : D ⊆ (fun t ↦ F (t,x)) ⁻¹' (Ioo c e)ᶜ := by
    intro t ht ht'
    change F (t,x) ∈ Ioo c e at ht'
    by_cases hk : t ∈ T
    · exact ht'.1.not_ge (le_trans (he ⟨t, hk⟩) (hc' (.inr (mem_range_self _))))
    exact hmx.not_ge (le_trans (hr ⟨t, ht, hk⟩ ht'.2.le) (hm (.inr (mem_range_self _))))
  have hw : d ∈ Icc (F (1,x)) (F (0,x)) := by
    rw [show F (1,x) = f x from F.map_one_left x, show F (0,x) = x from F.map_zero_left x]
    have hd := hab.trans hcd.le
    exact ⟨(h x ((le_max_left _ _).trans (hd.trans hdx))).le.trans
      ((le_max_right _ _).trans hd), hdx⟩
  obtain ⟨t, rt⟩ := intermediate_value_univ 1 0 hf' hw
  exact closure_minimal hs (isOpen_Ioo.isClosed_compl.preimage hf') (ht t)
    (show F (t,x) ∈ Ioo c e by rw [show F (t,x) = d from rt]; exact ⟨hcd, hde⟩)

/-- No path connected, conditionally complete line without endpoints
in which every countable set is bounded admits an H-space structure. -/
theorem obstruction [NoMinOrder A] [h : PathPreconnectedSpace A]
    (hb : ∀ S : Set A, S.Countable → BddAbove S ∧ BddBelow S) :
    ¬AdmitsHSpaceStructure A := by
  rintro ⟨⟨H⟩⟩
  let m := H.hmul
  let r (y : A) := m.comp ((ContinuousMap.id A).prodMk (ContinuousMap.const A y))
  let l (x : A) := m.comp ((ContinuousMap.const A x).prodMk (ContinuousMap.id A))
  have hr (y : A) : (r y).Homotopic (ContinuousMap.id A) := by
    obtain ⟨p⟩ := h.joined y H.e
    have hp : (r y).Homotopic (r H.e) := ⟨{
      toFun z := m (z.2, p z.1)
      continuous_toFun := by fun_prop
      map_zero_left := fun a ↦ by rw [p.source]; rfl
      map_one_left := fun a ↦ by rw [p.target]; rfl }⟩
    exact hp.trans ⟨H.hmulE.toHomotopy⟩
  have hl (x : A) : (l x).Homotopic (ContinuousMap.id A) := by
    obtain ⟨p⟩ := h.joined x H.e
    have hp : (l x).Homotopic (l H.e) := ⟨{
      toFun z := m (p z.1, z.2)
      continuous_toFun := by fun_prop
      map_zero_left := fun a ↦ by rw [p.source]; rfl
      map_one_left := fun a ↦ by rw [p.target]; rfl }⟩
    exact hp.trans ⟨H.eHmul.toHomotopy⟩
  let a := H.e
  obtain ⟨b, hab⟩ := exists_gt a
  have step (z : A × A) : ∃ w : A × A,
      z.1 ≤ w.1 ∧ w.2 ≤ z.2 ∧ b ≤ m (w.1, z.2) ∧ m w ≤ a := by
    obtain ⟨x, hx, hbx⟩ := unbounded (fun S hs ↦ (hb S hs).1) (hr z.2) z.1 b
    obtain ⟨y, hy, hay⟩ := unbounded (A := Aᵒᵈ) (fun S hs ↦ (hb S hs).2)
      (f := l x) (hl x) z.2 a
    exact ⟨(x,y), hx, hy, hbx, hay⟩
  choose next hn using step
  let z : ℕ → A × A := Nat.rec (a,a) (fun _ w ↦ next w)
  let x := fun n ↦ (z n).1
  let y := fun n ↦ (z n).2
  have hx : Monotone x := monotone_nat_of_le_succ fun n ↦ (hn (z n)).1
  have hy : Antitone y := antitone_nat_of_succ_le fun n ↦ (hn (z n)).2.1
  have tx := tendsto_atTop_ciSup hx (hb _ (countable_range x)).1
  have ty := tendsto_atTop_ciInf hy (hb _ (countable_range y)).2
  have tx' := tx.comp (tendsto_add_atTop_nat 1)
  have ty' := ty.comp (tendsto_add_atTop_nat 1)
  have hu := (m.continuous.tendsto _).comp (tx'.prodMk_nhds ty)
  have hv := (m.continuous.tendsto _).comp (tx'.prodMk_nhds ty')
  exact hab.not_ge ((ge_of_tendsto hu (Eventually.of_forall fun n ↦ (hn (z n)).2.2.1)).trans
    (le_of_tendsto hv (Eventually.of_forall fun n ↦ (hn (z n)).2.2.2)))

/-- The two-sided long line does not admit an H-space structure. -/
theorem not_hspace : ¬AdmitsHSpaceStructure LongLine :=
  obstruction (fun _ ↦ LongLine.bddAbove_bddBelow_of_countable)

/-- The long line is weakly contractible since each compact set lies in an arc. -/
theorem weak : LocalHomotopy.WeakContractible LongLine := by
  apply LocalHomotopy.weakContractible_of_compact_subsets
  intro K hk
  obtain ⟨a, ha⟩ := hk.bddBelow
  obtain ⟨b, hb⟩ := hk.bddAbove
  obtain ⟨u, hu, hv⟩ := exists_ge_ge a b
  obtain ⟨c, hc⟩ := exists_gt u
  obtain ⟨e⟩ := LongLine.nonempty_homeomorph_Icc (hu.trans_lt hc)
  exact ⟨Icc a c, fun _ hz ↦ ⟨ha hz, (hb hz).trans (hv.trans hc.le)⟩,
    e.contractibleSpace_iff.mpr ((convex_Icc (0 : ℝ) 1).contractibleSpace ⟨0, by simp⟩)⟩

end LongLineMultiplication

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.OrderPairs
section _Consolidated_002

/-!
# Convex neighbourhoods and radial convergence

An open ray on either side of a point need not be part of a basis for the
topology of a GO-space. Convex neighbourhoods suffice both to shrink increasing
open covers and to find converging well-ordered subsets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Subspaces of the real line have convex neighbourhood bases. -/
theorem go_of_real_embedding [h : EmbeddableInRealLine X] : GeneralizedOrderedSpace X := by
  obtain ⟨_, he⟩ := h.out
  have := generalizedOrdered_of_orderable (X := ℝ) ⟨inferInstance, inferInstance⟩
  exact generalizedOrdered_of_embedding he

/-- Open rays and convex neighbourhoods give closed shrinkings in a GO-space. -/
theorem countablyMetacompact_go [h : GeneralizedOrderedSpace X] : CountablyMetacompactSpace X := by
  obtain ⟨o, ho⟩ := h.out
  have : ClosedIicTopology X :=
    ⟨fun a ↦ isOpen_compl_iff.mp (by rw [compl_Iic]; exact SatV1.isOpen_Ioi_of_convex_nhds ho a)⟩
  have : ClosedIciTopology X :=
    ⟨fun a ↦ isOpen_compl_iff.mp (by rw [compl_Ici]; exact SatV1.isOpen_Iio_of_convex_nhds ho a)⟩
  exact countablyMetacompactSpace_of_exists_closed_shrinking
    (exists_closed_shrinking_of_convex_basis ho)

/-- A cofinal well-ordered subset converges from the left, or dually from the right. -/
theorem radial_go [h : GeneralizedOrderedSpace X] : RadialSpace X := by
  constructor
  intro A x hx
  obtain ⟨o, ho⟩ := h.out
  by_cases hxA : x ∈ A
  · exact exists_wellOrdered_subset_of_net (I := Unit) (f := fun _ ↦ x)
      (fun _ ↦ hxA) tendsto_const_nhds
  have hsplit : x ∈ closure (A ∩ Iio x) ∨ x ∈ closure (A ∩ Ioi x) := by
    change x ∈ closure (A ∩ Iio x) ∪ closure (A ∩ Ioi x)
    rw [← closure_union]
    refine closure_mono ?_ hx
    intro y hy
    rcases lt_trichotomy y x with hl | rfl | hr
    · exact Or.inl ⟨hy, hl⟩
    · exact (hxA hy).elim
    · exact Or.inr ⟨hy, hr⟩
  rcases hsplit with hl | hr
  · obtain ⟨S, hSA, hne, hwf, hcof⟩ := CompactHausdorff.exists_cofinal_wellFounded
      (A ∩ Iio x) (closure_nonempty_iff.mp ⟨x, hl⟩)
    have : Nonempty S := hne.to_subtype
    refine ⟨S, inferInstance, inferInstance, hwf, hSA.trans inter_subset_left, ?_⟩
    rw [tendsto_def]
    intro V hv
    obtain ⟨U, hu, hc, hs⟩ := ho x V hv
    obtain ⟨a, ha, ha'⟩ := mem_closure_iff_nhds.mp hl U hu
    obtain ⟨b, hb, hab⟩ := hcof a ha'
    exact mem_atTop_sets.mpr ⟨⟨b, hb⟩, fun c hbc ↦ hs
      (hc.out ha (mem_of_mem_nhds hu) ⟨hab.trans hbc, le_of_lt (hSA c.property).2⟩)⟩
  · let B : Set Xᵒᵈ := OrderDual.toDual '' (A ∩ Ioi x)
    obtain ⟨S, hSA, hne, hwf, hcof⟩ := CompactHausdorff.exists_cofinal_wellFounded B
      ((closure_nonempty_iff.mp ⟨x, hr⟩).image _)
    have : Nonempty S := hne.to_subtype
    have mem (c : S) : OrderDual.ofDual c.val ∈ A ∩ Ioi x := by
      obtain ⟨a, ha, he⟩ := hSA c.property
      rw [← he]
      exact ha
    refine exists_wellOrdered_subset_of_net (I := S) (f := fun c ↦ OrderDual.ofDual c.val)
      (fun c ↦ (mem c).1) ?_
    rw [tendsto_def]
    intro V hv
    obtain ⟨U, hu, hc, hs⟩ := ho x V hv
    obtain ⟨a, ha, ha'⟩ := mem_closure_iff_nhds.mp hr U hu
    obtain ⟨b, hb, hab⟩ := hcof _ (mem_image_of_mem OrderDual.toDual ha')
    exact mem_atTop_sets.mpr ⟨⟨b, hb⟩, fun c hbc ↦ hs
      (hc.out (mem_of_mem_nhds hu) ha ⟨le_of_lt (mem c).2, hab.trans hbc⟩)⟩

/-- Compute the closure point in an orderable neighbourhood. -/
theorem radial_local_order [h : LocallyOrderableSpace X] : RadialSpace X := by
  constructor
  intro A x hx
  obtain ⟨U, hu, ho⟩ := h.out x
  let y : U := ⟨x, mem_of_mem_nhds hu⟩
  have hy : y ∈ closure (Subtype.val ⁻¹' A) := by
    rw [IsInducing.subtypeVal.closure_eq_preimage_closure_image, image_preimage_eq_inter_range,
      Subtype.range_val]
    refine mem_closure_iff_nhds.mpr fun W hw ↦ ?_
    obtain ⟨a, ⟨ha, hau⟩, ha'⟩ := mem_closure_iff_nhds.mp hx _ (inter_mem hw hu)
    exact ⟨a, ha, ha', hau⟩
  obtain ⟨S, hne, o, hwf, hS, ht⟩ :=
    (CompactHausdorff.linearlyOrderable_radial ho).out _ _ hy
  exact exists_wellOrdered_subset_of_net (I := S) (f := fun z ↦ z.val.val)
    (fun z ↦ hS z.property) (continuous_subtypeVal.continuousAt.tendsto.comp ht)

private theorem clopen_cut [LinearOrder X] [ClosedIciTopology X] [ClosedIicTopology X]
    {x y : X} (hxy : x ≤ y) (h : y ∉ connectedComponent x) :
    ∃ s : Set X, IsClopen s ∧ x ∈ s ∧ y ∉ s := by
  by_contra hn
  apply h
  suffices hp : IsPreconnected (Icc x y) from
    hp.subset_connectedComponent (left_mem_Icc.mpr hxy) (right_mem_Icc.mpr hxy)
  apply isPreconnected_iff_subset_of_disjoint.mpr
  intro U V hu hv hc hd
  have dis : ∀ z ∈ Icc x y, z ∈ U → z ∉ V :=
    fun z hz hzU hzV ↦ Set.notMem_empty z (hd ▸ (show z ∈ Icc x y ∩ (U ∩ V) from
      ⟨hz, hzU, hzV⟩))
  have key (A B : Set X) (ha : IsOpen A) (hb : IsOpen B) (ha' : x ∈ A)
      (hc' : Icc x y ⊆ A ∪ B) (hd' : ∀ z ∈ Icc x y, z ∈ A → z ∉ B) : Icc x y ⊆ A := by
    intro z hz
    by_contra hz'
    have hxz : x < z := lt_of_le_of_ne hz.1 (by rintro rfl; contradiction)
    let W := Iio x ∪ (Iio z ∩ A)
    have hw : Wᶜ = Ioi z ∪ (Ioi x ∩ B) := by
      ext t
      rcases lt_trichotomy t x with ht | rfl | ht
      · simp [W, ht, not_lt.mpr ht.le, not_lt.mpr (ht.trans hxz).le]
      · simp [W, ha', hxz, not_lt.mpr hxz.le]
      · rcases lt_trichotomy t z with htz | rfl | hzt
        · have ht' : t ∈ Icc x y := ⟨ht.le, htz.le.trans hz.2⟩
          have he : t ∉ A ↔ t ∈ B := ⟨(hc' ht').resolve_left, fun h ha ↦ hd' t ht' ha h⟩
          simpa [W, ht, htz, ht.le, not_le.mpr htz, not_lt.mpr ht.le, not_lt.mpr htz.le] using he
        · simp [W, hxz, hxz.le, (hc' hz).resolve_left hz']
        · simp [W, ht, hzt, ht.le, hzt.le]
    have hw' : IsClosed W := isOpen_compl_iff.mp
      (hw.symm ▸ isOpen_Ioi.union (isOpen_Ioi.inter hb))
    apply hn
    exact ⟨W, ⟨hw', isOpen_Iio.union (isOpen_Iio.inter ha)⟩, Or.inr ⟨hxz, ha'⟩,
      fun hy ↦ hy.elim (not_lt.mpr hxy) (fun h ↦ (not_lt.mpr hz.2) h.1)⟩
  rcases hc (left_mem_Icc.mpr hxy) with hx | hx
  · exact Or.inl (key U V hu hv hx hc dis)
  · exact Or.inr (key V U hv hu hx (hc.trans (union_comm _ _).subset)
      fun z hz hzv hzu ↦ dis z hz hzu hzv)

/-- A separation of an interval can be cut off at a point on its other side. -/
theorem quasicomponents_go [h : GeneralizedOrderedSpace X] : ConnectedQuasicomponents X := by
  obtain ⟨o, ho⟩ := h.out
  have : ClosedIicTopology X :=
    ⟨fun a ↦ isOpen_compl_iff.mp (by rw [compl_Iic]; exact SatV1.isOpen_Ioi_of_convex_nhds ho a)⟩
  have : ClosedIciTopology X :=
    ⟨fun a ↦ isOpen_compl_iff.mp (by rw [compl_Ici]; exact SatV1.isOpen_Iio_of_convex_nhds ho a)⟩
  constructor
  intro x y hxy
  rcases le_total x y with hl | hr
  · exact clopen_cut hl hxy
  · obtain ⟨s, hs, hy, hx⟩ := clopen_cut hr (fun h ↦ hxy (connectedComponent_eq h ▸
      (mem_connectedComponent : y ∈ connectedComponent y)))
    exact ⟨sᶜ, hs.compl, hx, fun h ↦ h hy⟩

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.OrderedContraction
section _Consolidated_003

/-!
# Asphericity of locally orderable spaces

With vanishing first homology, a path connected subset meets each ordered chart
in a convex set by the degree-zero Mayer–Vietoris sequence. Clamping compact
sets in one chart at a time then contracts maps of compact Hausdorff spaces.
Apply this to the universal covers of refined path components.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology Function CategoryTheory
open scoped unitInterval

namespace TopologyByExample
namespace OrderedContraction

universe u v

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

private def point (x : X) : SingularHomology ℤ X 0 :=
  singularHomologyMap ℤ (ContinuousMap.const (ULift.{u} Unit) x) 0
    ((pathConnectedSingularHomologyZeroEquiv ℤ).symm 1)

private theorem point_nonzero (x : X) : point x ≠ 0 := by
  intro h
  have he := congrArg (singularHomologyZeroAug ℤ X) h
  rw [point, singularHomologyZeroAug_naturality, ← pathConnectedSingularHomologyZeroEquiv_apply,
    LinearEquiv.apply_symm_apply, map_zero] at he
  exact one_ne_zero he

private theorem point_map (f : C(X, Y)) (x : X) :
    singularHomologyMap ℤ f 0 (point x) = point (f x) := by
  unfold point
  rw [← ConcreteCategory.comp_apply, ← singularHomologyMap_comp]
  rfl

private theorem point_joined {x y : X} (h : Joined x y) : point x = point y := by
  obtain ⟨p⟩ := h
  have he : (ContinuousMap.const (ULift.{u} Unit) x).Homotopic (ContinuousMap.const _ y) :=
    ⟨{ toFun := fun z ↦ p z.1
       continuous_toFun := p.continuous.comp continuous_fst
       map_zero_left := fun _ ↦ p.source
       map_one_left := fun _ ↦ p.target }⟩
  unfold point
  rw [singularHomologyMap_congr_homotopic ℤ he]

private theorem point_separated {A B : Set X} (ha : IsOpen A) (hb : IsOpen B)
    (hc : A ∪ B = univ) (hd : Disjoint A B) {a b : X} (h1 : a ∈ A) (h2 : b ∈ B) :
    point a ≠ point b := by
  intro e
  let x := (⟨a, h1⟩ : A)
  let y := (⟨b, h2⟩ : B)
  have hz : mayerVietorisOut ℤ A B 0 (point x, -point y) = 0 := by
    rw [mayerVietorisOut_apply, map_neg, point_map, point_map, ← sub_eq_add_neg, sub_eq_zero]
    exact e
  obtain ⟨z, hz'⟩ := (mayerVietoris_exact_mid ℤ ha hb hc 0 _).mp hz
  have : IsEmpty (A ∩ B : Set X) := ⟨fun t ↦ disjoint_left.mp hd t.property.1 t.property.2⟩
  rw [(isEmpty_singularHomology_subsingleton ℤ 0).elim z 0, map_zero] at hz'
  exact point_nonzero x (congrArg Prod.fst hz'.symm)

private theorem compare [ht : TrivialFirstHomologySpace X] {U V : Set X}
    (hu : IsOpen U) (hv : IsOpen V) (h : U ∪ V = univ) (a b : ↥(U ∩ V))
    (hp : Joined (mvInclUVToU U V a) (mvInclUVToU U V b))
    (hq : Joined (mvInclUVToV U V a) (mvInclUVToV U V b)) :
    point a = point b := by
  have hz : mayerVietorisIn ℤ U V 0 (point a - point b) = 0 := by
    rw [map_sub, sub_eq_zero, mayerVietorisIn_apply, mayerVietorisIn_apply,
      point_map, point_map, point_map, point_map, point_joined hp, point_joined hq]
  obtain ⟨z, hz'⟩ := (mayerVietoris_exact_left ℤ hu hv h 0 _).mp hz
  rw [ht.out.elim z 0, map_zero] at hz'
  exact sub_eq_zero.mp hz'.symm

/-- Vanishing first homology forces path connected sets to meet every open path
connected ordered chart in an order-convex set. -/
theorem chart_convex [T1Space X] [TrivialFirstHomologySpace X] {U V : Set X}
    (hu : IsPathConnected U) (hv : IsOpen V) [PathConnectedSpace V]
    [LinearOrder V] [OrderTopology V] : OrdConnected ((Subtype.val : V → X) ⁻¹' U) := by
  constructor
  intro a ha b hb p hp
  by_contra h
  have hap : a < p := lt_of_le_of_ne hp.1 fun he ↦ h (he ▸ ha)
  have hpb : p < b := lt_of_le_of_ne hp.2 fun he ↦ h (he.symm ▸ hb)
  let W := ({p.val} : Set X)ᶜ
  have hw : IsOpen W := isClosed_singleton.isOpen_compl
  have hc : W ∪ V = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x = p.val
    · exact Or.inr (hx ▸ p.property)
    exact Or.inl hx
  have hsub : U ⊆ W := fun _ h' e ↦ h (show p.val ∈ U from (show _ = p.val from e) ▸ h')
  let a' : ↥(W ∩ V) := ⟨a, hsub ha, a.property⟩
  let b' : ↥(W ∩ V) := ⟨b, hsub hb, b.property⟩
  let i := mvInclUVToV W V
  have he := compare hw hv hc a' b'
    (((hu.joinedIn _ ha _ hb).mono hsub).joined_subtype) (PathConnectedSpace.joined _ _)
  have hi : i ⁻¹' Iio p ∪ i ⁻¹' Ioi p = univ := by
    apply eq_univ_of_forall
    intro t
    exact lt_or_gt_of_ne (fun h ↦ t.property.1 (congrArg Subtype.val h))
  exact point_separated (isOpen_Iio.preimage i.continuous) (isOpen_Ioi.preimage i.continuous)
    hi (disjoint_left.mpr fun _ hl hr ↦ (not_lt_of_ge (le_of_lt hl)) hr) hap hpb he

private theorem clamp [PathConnectedSpace X] [LinearOrder X] [OrderTopology X]
    {K : Set X} (hk : IsCompact K) (c : X) :
    ∃ H : C(I × X, X), (∀ x ∈ K, H (0, x) = x) ∧ (∀ x, H (1, x) = c) ∧
      ∀ (A : Set X), OrdConnected A → c ∈ A → ∀ t x, x ∈ A → H (t, x) ∈ A := by
  obtain ⟨m, _, hm⟩ := (hk.insert c).exists_isMinOn (insert_nonempty _ _) continuousOn_id
  obtain ⟨M, _, hM⟩ := (hk.insert c).exists_isMaxOn (insert_nonempty _ _) continuousOn_id
  obtain ⟨p⟩ := PathConnectedSpace.joined m c
  obtain ⟨q⟩ := PathConnectedSpace.joined M c
  refine ⟨⟨fun z ↦ max (min (p z.1) c) (min z.2 (max (q z.1) c)), ?_⟩, ?_, ?_, ?_⟩
  · fun_prop
  · intro x hx
    have hlo : m ≤ x := hm (mem_insert_of_mem _ hx)
    have hhi : x ≤ M := hM (mem_insert_of_mem _ hx)
    dsimp
    rw [p.source, q.source, min_eq_left (hhi.trans (le_max_left _ _)),
      max_eq_right ((min_le_left _ _).trans hlo)]
  · intro x
    dsimp
    rw [p.target, q.target, max_self, min_self, max_eq_left (min_le_right _ _)]
  intro A ho hc t x hx
  dsimp
  rcases le_total x c with h | h
  · rw [min_eq_left (h.trans (le_max_right _ _))]
    exact ho.out hx hc ⟨le_max_right _ _, max_le (min_le_right _ _) h⟩
  exact ho.out hc hx ⟨le_max_of_le_right (le_min h (le_max_right _ _)),
    max_le ((min_le_right _ _).trans h) (min_le_left _ _)⟩

variable {Z : Type v} [TopologicalSpace Z]

private theorem push [CompactSpace Z] [T2Space Z] [T1Space X] [TrivialFirstHomologySpace X]
    {U V : Set X} (hu : IsOpen U) (hu' : IsPathConnected U) (hv : IsOpen V)
    [PathConnectedSpace V] [LinearOrder V] [OrderTopology V] (hc : (U ∩ V).Nonempty)
    (f : C(Z, X)) (hf : ∀ z, f z ∈ U ∪ V) :
    ∃ g : C(Z, X), (∀ z, g z ∈ U) ∧ f.Homotopic g := by
  classical
  obtain ⟨c, hx, hy⟩ := hc
  let v : V := ⟨c, hy⟩
  let S := (f ⁻¹' U)ᶜ
  have hs : IsClosed S := (hu.preimage f.continuous).isClosed_compl
  have hsv : S ⊆ f ⁻¹' V := fun z hz ↦ (hf z).resolve_left hz
  obtain ⟨K, hk, hk', hk₀, hk₁⟩ :=
    exists_compact_closed_between hs.isCompact (hv.preimage f.continuous) hsv
  obtain ⟨r, hr, hr', hrI⟩ :=
    exists_continuous_zero_one_of_isClosed isOpen_interior.isClosed_compl hs
      (disjoint_left.mpr fun _ h h' ↦ h (hk₀ h'))
  let τ : C(Z, I) := ⟨fun z ↦ ⟨r z, hrI z⟩, r.continuous.subtype_mk _⟩
  have τ₀ {z} (h : z ∉ interior K) : τ z = 0 := Subtype.ext (hr h)
  have τ₁ {z} (h : z ∈ S) : τ z = 1 := Subtype.ext (hr' h)
  let q : Z → V := fun z ↦ if h : f z ∈ V then ⟨f z, h⟩ else v
  have hq {z} (h : z ∈ K) : (q z).val = f z := by simp [q, show f z ∈ V from hk₁ h]
  have hqc : ContinuousOn q K :=
    IsInducing.subtypeVal.continuousOn_iff.mpr (f.continuous.continuousOn.congr fun z hz ↦ hq hz)
  obtain ⟨H, h₀, h₁, hA⟩ := clamp (hk.image_of_continuousOn hqc) v
  let m : I × Z → X := fun w ↦ (H (w.1 * τ w.2, q w.2)).val
  have m₀ (t : I) (z : Z) (hz : z ∈ K) (ht : t * τ z = 0) : m (t, z) = f z := by
    dsimp [m]
    rw [ht, h₀ _ (mem_image_of_mem _ hz), hq hz]
  let k : I × Z → X := fun w ↦ if w.2 ∈ K then m w else f w.2
  have hkcont : Continuous k := by
    apply continuous_if
    · rintro ⟨t, z⟩ h
      have hm : z ∈ K :=
        (frontier_subset_iff_isClosed.mpr
          (show IsClosed {w : I × Z | w.2 ∈ K} from hk'.preimage continuous_snd)) h
      have hz : z ∉ interior K := fun hz ↦ h.2
        (interior_maximal (preimage_mono interior_subset) (isOpen_interior.preimage continuous_snd)
          (show (t, z) ∈ Prod.snd ⁻¹' interior K from hz))
      exact m₀ t z hm (by rw [τ₀ hz, mul_zero])
    · have hcl : closure {w : I × Z | w.2 ∈ K} = {w | w.2 ∈ K} :=
        (hk'.preimage continuous_snd).closure_eq
      rw [hcl]
      exact (continuous_subtypeVal.comp H.continuous).comp_continuousOn
        ((continuous_fst.mul (τ.continuous.comp continuous_snd)).continuousOn.prodMk
          (hqc.comp continuous_snd.continuousOn fun _ h ↦ h))
    exact (f.continuous.comp continuous_snd).continuousOn
  refine ⟨⟨fun z ↦ k (1, z), hkcont.comp (continuous_const.prodMk continuous_id)⟩,
    fun z ↦ ?_, ⟨{
      toFun := k
      continuous_toFun := hkcont
      map_zero_left := ?_
      map_one_left := fun _ ↦ rfl }⟩⟩
  · change k (1,z) ∈ U
    by_cases h : f z ∈ U
    · by_cases hz : z ∈ K
      · simp only [k, ite_eq_left hz, m]
        exact hA _ (chart_convex hu' hv) hx _ _ (show (q z).val ∈ U from (hq hz).symm ▸ h)
      simpa only [k, ite_eq_right hz] using h
    have hz : z ∈ S := h
    simp only [k, ite_eq_left (interior_subset (hk₀ hz)), m, τ₁ hz, one_mul, h₁]
    exact hx
  intro z
  dsimp [k]
  split
  · exact m₀ _ _ ‹_› (zero_mul _)
  rfl

/-- An open path connected region where all maps of a given source contract in the ambient
space. -/
private def Good (Z : Type v) [TopologicalSpace Z] (U : Set X) : Prop :=
  IsOpen U ∧ IsPathConnected U ∧ ∀ f : C(Z, X), (∀ z, f z ∈ U) → f.Nullhomotopic

private theorem chart [CompactSpace Z] {V : Set X} (hv : IsOpen V)
    [PathConnectedSpace V] (ho : ∃ o : LinearOrder V, @OrderTopology V _ o.toPreorder) :
    Good Z V := by
  obtain ⟨o, ht⟩ := ho
  refine ⟨hv, isPathConnected_iff_pathConnectedSpace.mpr inferInstance, ?_⟩
  intro f hf
  obtain ⟨c⟩ := (inferInstance : PathConnectedSpace V).nonempty
  let q : C(Z, V) := ⟨fun z ↦ ⟨f z, hf z⟩, f.continuous.subtype_mk _⟩
  obtain ⟨H, h₀, h₁, _⟩ := clamp (isCompact_range q.continuous) c
  exact ⟨c.val, ⟨{
    toFun := fun w ↦ (H (w.1, q w.2)).val
    continuous_toFun := continuous_subtypeVal.comp
      (H.continuous.comp (continuous_fst.prodMk (q.continuous.comp continuous_snd)))
    map_zero_left := fun z ↦ congrArg Subtype.val (h₀ _ (mem_range_self z))
    map_one_left := fun z ↦ congrArg Subtype.val (h₁ _) }⟩⟩

section

variable [CompactSpace Z] [T2Space Z] [T1Space X] [TrivialFirstHomologySpace X]

private theorem Good.enlarge {U V : Set X} (h : Good Z U) (hv : IsOpen V)
    [PathConnectedSpace V] (ho : ∃ o : LinearOrder V, @OrderTopology V _ o.toPreorder)
    (hc : (U ∩ V).Nonempty) : Good Z (U ∪ V) := by
  obtain ⟨o, ht⟩ := ho
  refine ⟨h.1.union hv, h.2.1.union (isPathConnected_iff_pathConnectedSpace.mpr inferInstance)
    hc, ?_⟩
  intro f hf
  obtain ⟨g, hg, he⟩ := push h.1 h.2.1 hv hc f hf
  obtain ⟨x, hx⟩ := h.2.2 g hg
  exact ⟨x, he.trans hx⟩

open LocalOrderCover

private theorem Good.extend [PreconnectedSpace X] (h : OrderedBasis X) {U : Set X}
    (hu : Good Z U) (x : X) : ∃ W : Set X, Good Z W ∧ U ⊆ W ∧ x ∈ W := by
  let A := {y : X | ∃ W : Set X, Good Z W ∧ U ⊆ W ∧ y ∈ W}
  have hA : A.Nonempty := by
    obtain ⟨a, ha⟩ := hu.2.1.nonempty
    exact ⟨a, U, hu, subset_rfl, ha⟩
  have hop : IsOpen A := by
    apply isOpen_iff_forall_mem_open.mpr
    rintro y ⟨W, hw, he, hy⟩
    exact ⟨W, fun z hz ↦ ⟨W, hw, he, hz⟩, hw.1, hy⟩
  have hcl : IsClosed A := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_forall_mem_open.mpr
    intro y hy
    obtain ⟨V, hv, hyV, _, hp, ho⟩ := h y univ isOpen_univ trivial
    refine ⟨V, ?_, hv, hyV⟩
    rintro z hz ⟨W, hw, he, hz'⟩
    exact hy ⟨W ∪ V, hw.enlarge hv ho ⟨z, hz', hz⟩, he.trans subset_union_left, Or.inr hyV⟩
  exact (show x ∈ A from (show IsClopen A from ⟨hcl, hop⟩).eq_univ hA ▸ mem_univ x)

/-- In the presence of an ordered basis and vanishing first homology, all maps of compact
Hausdorff spaces into the connected ambient space contract. -/
theorem compact_null [ConnectedSpace X] (h : OrderedBasis X) (f : C(Z, X)) :
    f.Nullhomotopic := by
  classical
  choose V hv hm _ hp ho using fun x ↦ h x univ isOpen_univ trivial
  have hs (s : Finset X) : ∃ U : Set X, Good Z U ∧ ∀ i ∈ s, V i ⊆ U := by
    induction s using Finset.induction_on with
    | empty =>
      obtain ⟨a⟩ := (inferInstance : Nonempty X)
      exact ⟨V a, chart (hv a) (ho a), fun i hi ↦ (Finset.notMem_empty i hi).elim⟩
    | @insert a s _ ih =>
      obtain ⟨U, hu, hi⟩ := ih
      obtain ⟨W, hw, he, hm'⟩ := hu.extend h a
      refine ⟨W ∪ V a, hw.enlarge (hv a) (ho a) ⟨a, hm', hm a⟩, ?_⟩
      intro i h
      rcases Finset.mem_insert.mp h with rfl | hi'
      · exact subset_union_right
      exact (hi i hi').trans (he.trans subset_union_left)
  obtain ⟨s, hs'⟩ := (isCompact_range f.continuous).elim_finite_subcover V hv
    (fun x _ ↦ mem_iUnion.mpr ⟨x, hm x⟩)
  obtain ⟨U, hu, hi⟩ := hs s
  exact hu.2.2 f fun z ↦ iUnion₂_subset hi (hs' (mem_range_self z))

end

open LocalOrderCover CWComplexes

private theorem weak [ConnectedSpace X] [TrivialFirstHomologySpace X] (h : OrderedBasis X) :
    LocalHomotopy.WeakContractible X := by
  have : LocallyOrderableSpace X := by
    constructor
    intro x
    obtain ⟨V, hv, hx, _, _, ho⟩ := h x univ isOpen_univ trivial
    exact ⟨V, hv.mem_nhds hx, ho⟩
  have := LocallyOrderableSpace.locally_hausdorff (X := X)
  have := LocallyHausdorffSpace.t1 (X := X)
  exact ⟨inferInstance, fun _ ↦ compact_null h⟩

/-- Asphericity can be tested in the refined path components. -/
theorem of_layers (h : ∀ x : X, AsphericalSpace (Layer x)) : AsphericalSpace X := by
  refine ⟨fun x n hn ↦ ?_⟩
  have hn' : 0 < n := by omega
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (Set.nonempty_Icc.mpr zero_le_one))
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  have hv (p : GenLoop (Fin n) X x) (t : Fin n → I) : Joined x (p.val t) :=
    (isPathConnected_range p.val.continuous).subset_pathComponent
      ⟨0, p.property _ ⟨⟨0, hn'⟩, Or.inl rfl⟩⟩ (mem_range_self t)
  let lift (p : GenLoop (Fin n) X x) : GenLoop (Fin n) (Layer x) (root x) :=
    ⟨⟨fun t ↦ ⟨p.val t, hv p t⟩, LocalOrderCover.continuous_iff.mpr p.val.continuous⟩,
      fun t ht ↦ LocalOrderCover.ext (p.property t ht)⟩
  refine ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦ Quotient.sound ?_⟩
  have hh : GenLoop.Homotopic (lift p) (lift q) :=
    Quotient.exact (((h x).out (root x) n hn).elim ⟦lift p⟧ ⟦lift q⟧)
  obtain ⟨H⟩ := hh
  change p.val.HomotopicRel q.val (Cube.boundary (Fin n))
  exact ⟨{
    toFun := fun u ↦ (H u).val
    continuous_toFun := (down x).continuous.comp H.continuous
    map_zero_left := fun t ↦ congrArg Layer.val (H.apply_zero t)
    map_one_left := fun t ↦ congrArg Layer.val (H.apply_one t)
    prop' := fun s t ht ↦ congrArg Layer.val (H.prop' s t ht)
  }⟩

private theorem simple [SimplyConnectedSpace X] [LocallyOrderableSpace X] :
    AsphericalSpace X := by
  apply of_layers
  intro x
  have : SimplyConnectedSpace (Layer x) := by
    rw [simply_connected_iff_loops_nullhomotopic]
    exact ⟨inferInstance, fun _ _ ↦ LocalOrderCover.liftHomotopy
      (SimplyConnectedSpace.paths_homotopic _ _)⟩
  have := simplyConnected_trivialFirstHomology (X := Layer x)
  exact LocalHomotopy.aspherical_of_weak (weak (orderedBasis_layer x))

/-- All locally orderable spaces are aspherical. -/
theorem aspherical [LocallyOrderableSpace X] : AsphericalSpace X := by
  apply of_layers
  intro x
  have h := orderedBasis_layer x
  have hp := PathCover.quotientCover (x := root x) h.semiSimple
  have := PathCover.simplyConnected hp.isCoveringMap
  have := h.cover hp.isCoveringMap
  have := simple (X := PathCover (root x))
  exact isCoveringMap_aspherical_of_aspherical hp.isCoveringMap hp.surjective

end OrderedContraction

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.OrderedShrinking
section _Consolidated_004

/-!
# Shrinking open covers of generalized ordered spaces

Decompose into clopen classes whose bounded intervals have finite convex covers.
In each direction either a sequence of successive intervals suffices or one can
cover a tail by shrinking to closed initial intervals of the tail.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.OrderedShrinking

variable {X ι : Type*} [TopologicalSpace X] {U : ι → Set X} {A B : Set X}

private def SaturatedCover (U : ι → Set X) : Prop :=
  ∀ G : Set X, IsOpen G → (∀ x ∈ G, ∀ y ∈ G, ∃ i, x ∈ U i ∧ y ∈ U i) → ∃ i, G ⊆ U i

private def Covered (U : ι → Set X) (A : Set X) : Prop :=
  ∃ C : ι → Set X, (∀ i, IsClosed (C i) ∧ C i ⊆ U i) ∧ (A ⊆ ⋃ i, C i) ∧
    (SaturatedCover U → LocallyFinite C)

private theorem combine (ha : Covered U A) (hb : Covered U B) {T : Set X}
    (ht : T ⊆ A ∪ B) : Covered U T := by
  obtain ⟨F, hf, hfa, hlf⟩ := ha
  obtain ⟨G, hg, hgb, hlg⟩ := hb
  refine ⟨fun i ↦ F i ∪ G i,
    fun i ↦ ⟨(hf i).1.union (hg i).1, union_subset (hf i).2 (hg i).2⟩, ?_, ?_⟩
  · rw [iUnion_union_distrib]
    exact ht.trans (union_subset_union hfa hgb)
  · intro hs x
    obtain ⟨V, hv, hv'⟩ := hlf hs x
    obtain ⟨W, hw, hw'⟩ := hlg hs x
    refine ⟨V ∩ W, inter_mem hv hw, (hv'.union hw').subset ?_⟩
    rintro i ⟨y, hy, hvy, hwy⟩
    exact hy.imp (fun h ↦ ⟨y, h, hvy⟩) (fun h ↦ ⟨y, h, hwy⟩)

private theorem finite [NormalSpace X] (ho : ∀ i, IsOpen (U i)) (ha : IsClosed A)
    {s : Set ι} (hs : s.Finite) (hc : ∀ x ∈ A, ∃ i ∈ s, x ∈ U i) : Covered U A := by
  classical
  let V i := if i ∈ s then U i else ∅
  have hv (i : ι) : IsOpen (V i) ∧ V i ⊆ U i := by
    by_cases h : i ∈ s
    · simp [V, h, ho]
    · simp [V, h]
  have hf (x : X) (_ : x ∈ A) : {i | x ∈ V i}.Finite := by
    refine hs.subset fun i hi ↦ ?_
    by_contra hn
    simp [V, hn] at hi
  have hu : A ⊆ ⋃ i, V i := by
    intro x hx
    obtain ⟨i, hi, hxi⟩ := hc x hx
    exact mem_iUnion.mpr ⟨i, by simpa [V, hi] using hxi⟩
  obtain ⟨W, hw, _, hwu⟩ :=
    exists_subset_iUnion_closure_subset ha (fun i ↦ (hv i).1) hf hu
  refine ⟨fun i ↦ closure (W i), fun i ↦ ⟨isClosed_closure, (hwu i).trans (hv i).2⟩,
    hw.trans (iUnion_mono fun _ ↦ subset_closure), fun _ _ ↦ ⟨univ, univ_mem, hs.subset ?_⟩⟩
  rintro i ⟨y, hy, _⟩
  by_contra hn
  have := hwu i hy
  simp [V, hn] at this

private theorem glue {κ : Type*} {T : κ → Set X}
    (ht : ∀ j, IsClosed (T j)) (hl : LocallyFinite T) (ha : A ⊆ ⋃ j, T j)
    (hc : ∀ j, Covered U (T j)) : Covered U A := by
  unfold Covered at hc
  choose C hcl hcov hloc using hc
  refine ⟨fun i ↦ ⋃ j, T j ∩ C j i, fun i ↦ ⟨?_, ?_⟩, fun x hx ↦ ?_, ?_⟩
  · exact (hl.subset fun j ↦ inter_subset_left (t := C j i)).isClosed_iUnion
      (fun j ↦ (ht j).inter (hcl j i).1)
  · exact iUnion_subset fun j ↦ inter_subset_right.trans (hcl j i).2
  · obtain ⟨j, hj⟩ := mem_iUnion.mp (ha hx)
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov j hj)
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨j, hj, hi⟩⟩
  · intro hs x
    obtain ⟨V, hv, hf⟩ := hl x
    choose W hw hw' using fun j ↦ hloc j hs x
    let J := {j | (T j ∩ V).Nonempty}
    refine ⟨V ∩ ⋂ j ∈ J, W j, inter_mem hv ((biInter_mem hf).mpr fun j _ ↦ hw j),
      (hf.biUnion fun j _ ↦ hw' j).subset ?_⟩
    rintro i ⟨y, hy, hvy, hwy⟩
    obtain ⟨j, hj, hji⟩ := mem_iUnion.mp hy
    have hj' : j ∈ J := ⟨y, hj, hvy⟩
    exact mem_iUnion₂.mpr ⟨j, hj', y, hji, mem_iInter₂.mp hwy j hj'⟩

section Order

variable [LinearOrder X] [ClosedIicTopology X] [ClosedIciTopology X]

/-- A closed set with a least element can be covered by closed shrinkings whenever
each initial interval ending at one of its points is contained in a single member. -/
theorem initial_intervals (ha : IsClosed A) {c : X} (hc : IsLeast A c)
    (hu : ∀ y ∈ A, ∃ i, Icc c y ⊆ U i) :
    ∃ C : ι → Set X, (∀ i, IsClosed (C i) ∧ C i ⊆ U i) ∧ A ⊆ ⋃ i, C i := by
  classical
  by_cases h : ∃ i, A ⊆ U i
  · obtain ⟨j, hj⟩ := h
    refine ⟨fun i ↦ if i = j then A else ∅, fun i ↦ ?_, ?_⟩
    · by_cases he : i = j
      · simpa [he] using And.intro ha hj
      · simp [he]
    · exact fun x hx ↦ mem_iUnion.mpr ⟨j, by simpa using hx⟩
  obtain ⟨E, he, _, hw, hcof⟩ :=
    CompactHausdorff.exists_cofinal_wellFounded A ⟨c, hc.1⟩
  have hfail (i : ι) : {e : E | ¬ Icc c e.val ⊆ U i}.Nonempty := by
    by_contra hn
    refine h ⟨i, fun x hx ↦ ?_⟩
    obtain ⟨e, he', hxe⟩ := hcof x hx
    by_contra hxi
    exact hn ⟨⟨e, he'⟩, fun hs ↦ hxi (hs ⟨hc.2 hx, hxe⟩)⟩
  have hmin (i : ι) := hw.has_min _ (hfail i)
  choose m hm hm' using hmin
  have hsub (i : ι) (e : E) (hlt : e < m i) : Icc c e.val ⊆ U i :=
    Classical.byContradiction fun hn ↦ hm' i e hn hlt
  have hub (y : X) (hy : y ∈ A) : ∃ i, y < (m i).val := by
    obtain ⟨e, he', hye⟩ := hcof y hy
    obtain ⟨i, hi⟩ := hu e (he he')
    exact ⟨i, hye.trans_lt (lt_of_not_ge fun hn ↦ hm i
      ((Icc_subset_Icc_right hn).trans hi))⟩
  let R (i : ι) := range m ∩ Iio (m i)
  let P (i : ι) := ∃ b, IsGreatest (R i) b
  refine ⟨fun i ↦ if h : P i then Icc c h.choose.val else ∅, fun i ↦ ?_, fun y hy ↦ ?_⟩
  · dsimp only
    split
    next hp => exact ⟨(isClosed_Ici.inter isClosed_Iic), hsub i hp.choose hp.choose_spec.1.2⟩
    next => exact ⟨isClosed_empty, empty_subset _⟩
  · obtain ⟨j, hj⟩ := hub y hy
    obtain ⟨k, hk⟩ := hub (m j).val (he (m j).property)
    obtain ⟨_, ⟨⟨i, rfl⟩, hji⟩, hleast⟩ :=
      hw.has_min (range m ∩ Ioi (m j)) ⟨m k, mem_range_self k, hk⟩
    have hp : P i := by
      refine ⟨m j, ⟨mem_range_self j, hji⟩, fun b hb ↦ le_of_not_gt fun hlt ↦ ?_⟩
      exact hleast b ⟨hb.1, hlt⟩ hb.2
    refine mem_iUnion.mpr ⟨i, ?_⟩
    rw [dite_eq_left hp]
    exact ⟨hc.2 hy, hj.le.trans (hp.choose_spec.2 ⟨mem_range_self j, hji⟩)⟩

private def FinCover (V : X → Set X) (T : Set X) : Prop :=
  ∃ s : Set X, s.Finite ∧ ∀ z ∈ T, ∃ x ∈ s, z ∈ V x

omit [ClosedIicTopology X] [ClosedIciTopology X] [TopologicalSpace X] in
private theorem cofinal {V : X → Set X} (hv : ∀ x, OrdConnected (V x))
    {x : ℕ → X} (hx : StrictMono x) {y : X} (hf : FinCover V (Icc (x 0) y))
    (hn : ∀ n a, ¬ Icc (x n) (x (n + 1)) ⊆ V a) : ∃ n, y < x n := by
  by_contra! h
  obtain ⟨s, hs, hcov⟩ := hf
  choose f hfs hf using fun n ↦ hcov (x n) ⟨hx.monotone (Nat.zero_le n), h n⟩
  have he {m n : ℕ} (hlt : m < n) (heq : f m = f n) : False := by
    refine hn m (f n) ?_
    exact (Icc_subset_Icc_right (hx.monotone hlt)).trans
      ((hv _).out (heq ▸ hf m) (hf n))
  have : Finite s := hs.to_subtype
  obtain ⟨m, n, hne, heq⟩ :=
    Finite.exists_ne_map_eq_of_infinite (fun n ↦ (⟨f n, hfs n⟩ : s))
  have heq' : f m = f n := congrArg Subtype.val heq
  exact hne.lt_or_gt.elim (fun h ↦ he h heq') (fun h ↦ he h heq'.symm)

variable [NormalSpace X]

private theorem tail (ho : ∀ i, IsOpen (U i)) (ha : IsClosed A) {c : X}
    (hc : IsLeast A c) (hu : ∀ y ∈ A, ∃ i, Icc c y ⊆ U i) : Covered U A := by
  by_cases hs : SaturatedCover U
  swap
  · obtain ⟨C, hC, hcov⟩ := initial_intervals ha hc hu
    exact ⟨C, hC, hcov, fun h ↦ absurd h hs⟩
  by_cases hm : ∃ m ∈ A, ∀ x ∈ A, x ≤ m
  · obtain ⟨m, hm, hmax⟩ := hm
    obtain ⟨i, hi⟩ := hu m hm
    exact finite ho ha (finite_singleton i)
      (fun x hx ↦ ⟨i, rfl, hi ⟨hc.2 hx, hmax x hx⟩⟩)
  push Not at hm
  let G := ⋃ y ∈ A, Ioo c y
  have hg : IsOpen G := isOpen_biUnion fun _ _ ↦ isOpen_Ioi.inter isOpen_Iio
  obtain ⟨i, hi⟩ := hs G hg (by
    intro x hx y hy
    obtain ⟨a, ha, hxa⟩ := mem_iUnion₂.mp hx
    obtain ⟨b, hb, hyb⟩ := mem_iUnion₂.mp hy
    obtain ⟨i, hi⟩ := hu (max a b) (max_choice a b |>.elim (fun h ↦ h.symm ▸ ha)
      (fun h ↦ h.symm ▸ hb))
    exact ⟨i, hi ⟨hxa.1.le, hxa.2.le.trans (le_max_left _ _)⟩,
      hi ⟨hyb.1.le, hyb.2.le.trans (le_max_right _ _)⟩⟩)
  obtain ⟨j, hj⟩ := hu c hc.1
  refine finite ho ha ((finite_singleton j).insert i) fun x hx ↦ ?_
  rcases (hc.2 hx).eq_or_lt with h | h
  · subst x
    exact ⟨j, Or.inr rfl, hj ⟨le_rfl, le_rfl⟩⟩
  obtain ⟨y, hy, hxy⟩ := hm x hx
  exact ⟨i, Or.inl rfl, hi (mem_iUnion₂.mpr ⟨y, hy, h, hxy⟩)⟩

private theorem half (ho : ∀ i, IsOpen (U i)) {V : X → Set X}
    (hv : ∀ x, OrdConnected (V x)) (hvu : ∀ x, ∃ i, V x ⊆ U i)
    (ha : IsClosed A) {p : X} (hp : IsLeast A p)
    (hf : ∀ y ∈ A, FinCover V (Icc p y)) : Covered U A := by
  classical
  choose f hfu using hvu
  have small {D : Set X} (hd : IsClosed D) (y : X) (hy : y ∈ A) (hdy : D ⊆ Icc p y) :
      Covered U D := by
    obtain ⟨s, hs, hs'⟩ := hf y hy
    refine finite ho hd (hs.image f) fun z hz ↦ ?_
    obtain ⟨x, hx, hzx⟩ := hs' z (hdy hz)
    exact ⟨f x, mem_image_of_mem f hx, hfu x hzx⟩
  by_cases h : ∃ c ∈ A, ∀ y ∈ A ∩ Ici c, ∃ i, Icc c y ⊆ U i
  · obtain ⟨c, hc, htail⟩ := h
    refine combine (small (isClosed_Ici.inter isClosed_Iic) c hc (Subset.refl _))
      (tail ho (ha.inter isClosed_Ici) ⟨⟨hc, le_rfl⟩, fun _ hy ↦ hy.2⟩ htail)
      (fun z hz ↦ ?_)
    exact (le_total z c).imp (fun hz' ↦ ⟨hp.2 hz, hz'⟩) (fun hz' ↦ ⟨hz, hz'⟩)
  have step (x : A) : ∃ y : A, x.val < y.val ∧ ∀ i, ¬ Icc x.val y.val ⊆ U i := by
    have hn : ¬ ∀ y ∈ A ∩ Ici x.val, ∃ i, Icc x.val y ⊆ U i :=
      fun he ↦ h ⟨x.val, x.property, he⟩
    push Not at hn
    obtain ⟨y, ⟨hy, hxy⟩, hny⟩ := hn
    refine ⟨⟨y, hy⟩, lt_of_le_of_ne hxy (fun he ↦ ?_), hny⟩
    change x.val = y at he
    subst y
    obtain ⟨s, _, hs⟩ := hf x.val x.property
    obtain ⟨a, _, ha⟩ := hs x.val ⟨hp.2 x.property, le_rfl⟩
    exact hny (f a) (by simpa using hfu a ha)
  choose g hgt hbad using step
  let w (n : ℕ) := g^[n] ⟨p, hp.1⟩
  let x n := (w n).val
  have hstep (n : ℕ) : w (n + 1) = g (w n) := Function.iterate_succ_apply' _ _ _
  have hx : StrictMono x := strictMono_nat_of_lt_succ fun n ↦ by
    simpa only [x, hstep] using hgt (w n)
  have hub (y : X) (hy : y ∈ A) : ∃ n, y < x n := by
    apply cofinal hv hx (hf y hy)
    intro n a hsub
    apply hbad (w n) (f a)
    simpa only [x, hstep] using hsub.trans (hfu a)
  let D n := A ∩ Icc (x n) (x (n + 1))
  have hd (n : ℕ) : IsClosed (D n) := ha.inter (isClosed_Ici.inter isClosed_Iic)
  refine glue hd ?_ ?_ (fun n ↦ small (hd n) (x (n + 1)) (w _).property ?_)
  · intro z
    by_cases hz : z ∈ A
    · obtain ⟨n, hn⟩ := hub z hz
      refine ⟨Iio (x n), isOpen_Iio.mem_nhds hn, (Set.finite_Iio n).subset ?_⟩
      rintro k ⟨y, hy, hy'⟩
      exact hx.lt_iff_lt.mp (hy.2.1.trans_lt hy')
    · refine ⟨Aᶜ, ha.isOpen_compl.mem_nhds hz, finite_empty.subset ?_⟩
      rintro k ⟨y, hy, hy'⟩
      exact (hy' hy.1).elim
  · intro z hz
    have hn := hub z hz
    have hn' := Nat.find_spec hn
    cases he : Nat.find hn with
    | zero =>
      rw [he] at hn'
      exact (not_lt_of_ge (hp.2 hz) hn').elim
    | succ n =>
      rw [he] at hn'
      exact mem_iUnion.mpr ⟨n, hz,
        le_of_not_gt (Nat.find_min hn (by rw [he]; exact Nat.lt_succ_self n)), hn'.le⟩
  · exact fun _ hz ↦ ⟨hp.2 hz.1, hz.2.2⟩

private theorem pieces (ho : ∀ i, IsOpen (U i)) {V : X → Set X}
    (hv : ∀ x, OrdConnected (V x)) (hvu : ∀ x, ∃ i, V x ⊆ U i)
    (ha : IsClosed A) {p : X} (hp : p ∈ A)
    (hf : ∀ y ∈ A, FinCover V (uIcc p y)) : Covered U A := by
  have hr : Covered U (A ∩ Ici p) := by
    apply half ho hv hvu (ha.inter isClosed_Ici) ⟨⟨hp, le_rfl⟩, fun _ hy ↦ hy.2⟩
    exact fun y hy ↦ by simpa only [uIcc_of_le hy.2] using hf y hy.1
  have hl : Covered U (A ∩ Iic p) := by
    have : NormalSpace Xᵒᵈ := (inferInstance : NormalSpace X)
    apply half (X := Xᵒᵈ) (U := fun i ↦ OrderDual.ofDual ⁻¹' U i) ho
      (V := fun x ↦ OrderDual.ofDual ⁻¹' V x) (fun x ↦ (hv x).dual) hvu
      (A := OrderDual.ofDual ⁻¹' (A ∩ Iic p)) (ha.inter isClosed_Iic)
      (p := OrderDual.toDual p) ⟨⟨hp, le_rfl⟩, fun _ hy ↦ hy.2⟩
    intro y hy
    obtain ⟨s, hs, hcov⟩ := hf (OrderDual.ofDual y) hy.1
    refine ⟨s, hs, fun z hz ↦ hcov (OrderDual.ofDual z) ?_⟩
    rw [uIcc_of_ge hy.2]
    exact ⟨hz.2, hz.1⟩
  exact combine hl hr fun z hz ↦ (le_total z p).imp (fun h ↦ ⟨hz, h⟩) (fun h ↦ ⟨hz, h⟩)

private theorem partition (ho : ∀ i, IsOpen (U i)) {V : X → Set X}
    (hn : ∀ x, V x ∈ 𝓝 x) (hv : ∀ x, OrdConnected (V x))
    (hvu : ∀ x, ∃ i, V x ⊆ U i) : Covered U univ := by
  let R (x y : X) := FinCover V (uIcc x y)
  have near (x : X) (y : X) (hy : y ∈ V x) : R x y := by
    refine ⟨{x}, finite_singleton _, fun z hz ↦ ⟨x, rfl, ?_⟩⟩
    exact (hv x).uIcc_subset (mem_of_mem_nhds (hn x)) hy hz
  have trans {x y z : X} (hxy : R x y) (hyz : R y z) : R x z := by
    obtain ⟨s, hs, hs'⟩ := hxy
    obtain ⟨t, ht, ht'⟩ := hyz
    refine ⟨s ∪ t, hs.union ht, fun a ha ↦ ?_⟩
    rcases uIcc_subset_uIcc_union_uIcc (b := y) ha with h | h
    · obtain ⟨b, hb, hab⟩ := hs' a h
      exact ⟨b, Or.inl hb, hab⟩
    · obtain ⟨b, hb, hab⟩ := ht' a h
      exact ⟨b, Or.inr hb, hab⟩
  let S : Setoid X := ⟨R, fun x ↦ near x x (mem_of_mem_nhds (hn x)),
    fun {x y} h ↦ by simpa only [R, uIcc_comm y x] using h, trans⟩
  let q : X → Quotient S := Quotient.mk S
  let T (j : Quotient S) := {x | q x = j}
  have top (j : Quotient S) : IsOpen (T j) := by
    refine isOpen_iff_mem_nhds.mpr (fun x hx ↦ mem_of_superset (hn x) fun y hy ↦ ?_)
    have he : q x = q y := Quotient.sound (near x y hy)
    exact he.symm.trans hx
  have cl (j : Quotient S) : IsClosed (T j) := by
    refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦
      mem_of_superset ((top (q x)).mem_nhds (show x ∈ T (q x) from rfl)) fun y hy hy' ↦ ?_)
    exact hx (Eq.trans (Eq.symm hy) hy')
  refine glue cl ?_ (fun x _ ↦ mem_iUnion.mpr ⟨q x, rfl⟩) (fun j ↦ ?_)
  · refine fun x ↦ ⟨T (q x), (top _).mem_nhds rfl, (finite_singleton (q x)).subset ?_⟩
    rintro j ⟨y, hy, hy'⟩
    exact Eq.trans (Eq.symm hy) hy'
  · obtain ⟨x, hx⟩ := Quotient.exists_rep j
    exact pieces ho hv hvu (cl j) hx (fun _ hy ↦ Quotient.exact (Eq.trans hx (Eq.symm hy)))

end Order

private theorem covered [h : GeneralizedOrderedSpace X] (ho : ∀ i, IsOpen (U i))
    (hu : ∀ x, ∃ i, x ∈ U i) : Covered U univ := by
  have : MonotonicallyNormalSpace X := SatV2.monotonicallyNormal_of_generalizedOrdered
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  obtain ⟨o, hv⟩ := h.out
  have : ClosedIicTopology X :=
    ⟨fun a ↦ isOpen_compl_iff.mp (by rw [compl_Iic]; exact SatV1.isOpen_Ioi_of_convex_nhds hv a)⟩
  have : ClosedIciTopology X :=
    ⟨fun a ↦ isOpen_compl_iff.mp (by rw [compl_Ici]; exact SatV1.isOpen_Iio_of_convex_nhds hv a)⟩
  have hn (x : X) : ∃ V ∈ 𝓝 x, OrdConnected V ∧ ∃ i, V ⊆ U i := by
    obtain ⟨i, hxi⟩ := hu x
    obtain ⟨v, hv', hc, hs⟩ := hv x (U i) ((ho i).mem_nhds hxi)
    exact ⟨v, hv', hc, i, hs⟩
  choose V hn hc hs using hn
  exact partition ho hn hc hs

/-- Every generalized ordered space is shrinking. -/
theorem shrinking [GeneralizedOrderedSpace X] : ShrinkingSpace X := by
  have : MonotonicallyNormalSpace X := SatV2.monotonicallyNormal_of_generalizedOrdered
  have : CollectionwiseNormalSpace X := collectionwise_of_monotoneNormal
  apply SatV2.shrinkingSpace_of_closed
  intro U ho hu
  obtain ⟨C, hcl, hcov, _⟩ := covered (fun u : U ↦ ho u.val u.property) (by
    intro x
    obtain ⟨u, hU, hxu⟩ := mem_sUnion.mp (hu.ge (mem_univ x))
    exact ⟨⟨u, hU⟩, hxu⟩)
  classical
  refine ⟨fun u ↦ if h : u ∈ U then C ⟨u, h⟩ else ∅, fun u h ↦ ?_, fun x ↦ ?_⟩
  · simpa only [dite_eq_left h] using hcl ⟨u, h⟩
  · obtain ⟨u, hu⟩ := mem_iUnion.mp (hcov (mem_univ x))
    exact ⟨u.val, u.property, by simpa only [dite_eq_left u.property] using hu⟩

/-- On a generalized ordered space a diagonal neighbourhood admits a locally
finite closed cover subordinate to the family of open sets whose square it contains. -/
theorem squares [GeneralizedOrderedSpace X] {R : X → X → Prop} (hr : DiagonalNeighbourhood R) :
    ∃ C : {G : Set X // IsOpen G ∧ ∀ x ∈ G, ∀ y ∈ G, R x y} → Set X,
      LocallyFinite C ∧ (⋃ i, C i) = univ ∧ ∀ i, IsClosed (C i) ∧ C i ⊆ i.val := by
  let I := {G : Set X // IsOpen G ∧ ∀ x ∈ G, ∀ y ∈ G, R x y}
  let U (i : I) := i.val
  have hc (x : X) : ∃ i, x ∈ U i := by
    obtain ⟨V, hv, hx, hv'⟩ := hr x
    exact ⟨⟨V, hv, hv'⟩, hx⟩
  have hs : SaturatedCover U := by
    intro G hg h
    have hg' (x : X) (hx : x ∈ G) (y : X) (hy : y ∈ G) : R x y := by
      obtain ⟨i, hxi, hyi⟩ := h x hx y hy
      exact i.property.2 x hxi y hyi
    exact ⟨⟨G, hg, hg'⟩, Subset.refl _⟩
  obtain ⟨C, hcl, hcov, hloc⟩ := covered (fun i : I ↦ i.property.1) hc
  exact ⟨C, hloc hs, univ_subset_iff.mp hcov, hcl⟩

/-- Every generalized ordered space is strongly collectionwise normal. -/
theorem stronglyCollectionwiseNormal [GeneralizedOrderedSpace X] :
    StronglyCollectionwiseNormalSpace X := by
  constructor
  intro R hr
  obtain ⟨C, hl, hc, hcl⟩ := squares hr
  let S (x y : X) := (∀ i, x ∈ C i → y ∈ i.val) ∧ (∀ i, y ∈ C i → x ∈ i.val)
  refine ⟨S, fun x ↦ ?_, fun x y z hxy hyz ↦ ?_⟩
  · have hn := hl.iInter_compl_mem_nhds (fun i ↦ (hcl i).1) x
    have hm : (⋂ i ∈ {i | x ∈ C i}, i.val) ∈ 𝓝 x :=
      (biInter_mem (hl.point_finite x)).mpr
        (fun i hi ↦ i.property.1.mem_nhds ((hcl i).2 hi))
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp (inter_mem hn hm)
    have h (y : X) (hy : y ∈ V) (z : X) (hz : z ∈ V) (i) (hi : y ∈ C i) : z ∈ i.val := by
      have hx' : x ∈ C i := by
        by_contra hxi
        exact mem_iInter₂.mp (hv hy).1 i hxi hi
      exact mem_iInter₂.mp (hv hz).2 i hx'
    exact ⟨V, ho, hx, fun y hy z hz ↦ ⟨h y hy z hz, h z hz y hy⟩⟩
  · obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hc y
    exact i.property.2 x (hxy.2 i hi) z (hyz.1 i hi)

end TopologyByExample.OrderedShrinking

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.WellOrderLowerSet
section _Consolidated_005

/-!
# The lower set topology of a well-order

In the lower set topology of a preorder the smallest neighbourhood of a point `a` is the
principal lower set `Set.Iic a`, so `Set.Iic a` belongs to every basis. For a partial order the
map `a ↦ Set.Iic a` is injective, so every basis has at least as many members as the space has
points; a space of this kind with more than continuum many points has weight greater than the
continuum.

For a well-order the closure of a point is the final segment it starts, and every nonempty set
has a least element. Hence:

* every nonempty subset lies in the closure of its least element, so the space is hereditarily
  separable;
* a nonempty closed set is the closure of its least element, so the space is sober;
* the specialisation order is the reverse of the order, so the least element of a nonempty set
  is its supremum in the specialisation order and belongs to the set: the space is a d-space.

Such a space is also T₀ and scattered. Taking the initial ordinal of a cardinal `κ` gives, for
every `κ`, a space of cardinality `κ` with all these properties: hereditary separability puts
no bound on the cardinality or the weight of a T₀, sober, scattered d-space.

## Main statements

* `Topology.IsLowerSet.Iic_mem_of_isTopologicalBasis`,
  `Topology.IsLowerSet.mk_le_mk_of_isTopologicalBasis`,
  `Topology.IsLowerSet.not_weightAtMostContinuum`: bases of the lower set topology.
* `Topology.IsLowerSet.hereditarilySeparableSpace`, `Topology.IsLowerSet.quasiSober`,
  `Topology.IsLowerSet.soberSpace`, `Topology.IsLowerSet.dSpace`: the lower set topology of a
  well-order.
* `TopologyByExample.exists_wellOrder_lowerSet_space`: the spaces of prescribed cardinality.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace Cardinal

namespace Topology.IsLowerSet

universe u

variable {α : Type u} [TopologicalSpace α]

section Preorder

variable [Preorder α] [Topology.IsLowerSet α]

/-- In the lower set topology every principal lower set `Set.Iic a` belongs to every basis: a
member of the basis which contains `a` and lies in `Set.Iic a` is a lower set, so it is equal to
`Set.Iic a`. -/
theorem Iic_mem_of_isTopologicalBasis {B : Set (Set α)} (hB : IsTopologicalBasis B) (a : α) :
    Iic a ∈ B := by
  obtain ⟨v, hvB, hav, hv⟩ := hB.exists_subset_of_mem_open (self_mem_Iic (a := a))
    (isOpen_iff_isLowerSet.2 (_root_.IsLowerSet.Iic a))
  have hva : v = Iic a :=
    hv.antisymm fun b hb ↦ isOpen_iff_isLowerSet.1 (hB.isOpen hvB) hb hav
  exact hva ▸ hvB

end Preorder

section PartialOrder

variable [PartialOrder α] [Topology.IsLowerSet α]

/-- In the lower set topology of a partial order every basis has at least as many members as
the space has points. -/
theorem mk_le_mk_of_isTopologicalBasis {B : Set (Set α)} (hB : IsTopologicalBasis B) :
    #α ≤ #B :=
  mk_le_of_injective (f := fun a ↦ (⟨Iic a, Iic_mem_of_isTopologicalBasis hB a⟩ : B))
    fun _ _ h ↦ Iic_injective (congrArg Subtype.val h)

/-- The lower set topology of a partial order with more than continuum many points does not
have weight at most the continuum. -/
theorem not_weightAtMostContinuum (h : 𝔠 < #α) :
    ¬TopologyByExample.WeightAtMostContinuum α := by
  rintro ⟨B, hB, hBc⟩
  exact (h.trans_le (mk_le_mk_of_isTopologicalBasis hB)).not_ge hBc

end PartialOrder

section WellOrder

variable [LinearOrder α] [WellFoundedLT α] [Topology.IsLowerSet α]

/-- The lower set topology of a well-order is hereditarily separable: every nonempty subset lies
in the closure of its least element. -/
theorem hereditarilySeparableSpace : TopologyByExample.HereditarilySeparableSpace α := by
  refine TopologyByExample.hereditarilySeparableSpace_of_forall_subset_closure fun S ↦ ?_
  rcases S.eq_empty_or_nonempty with rfl | hS
  · exact ⟨∅, Subset.rfl, countable_empty, empty_subset _⟩
  · obtain ⟨m, hmS, hm⟩ := wellFounded_lt.has_min S hS
    refine ⟨{m}, singleton_subset_iff.2 hmS, countable_singleton m, fun x hx ↦ ?_⟩
    rw [closure_singleton]
    exact not_lt.1 (hm x hx)

/-- The lower set topology of a well-order is quasi-sober: a nonempty closed set is a final
segment, and it is the closure of its least element. -/
theorem quasiSober : QuasiSober α where
  sober {S} hS hSc := by
    obtain ⟨m, hmS, hm⟩ := wellFounded_lt.has_min S hS.nonempty
    refine ⟨m, ?_⟩
    rw [isGenericPoint_def, closure_singleton]
    exact Subset.antisymm (fun x hx ↦ isClosed_iff_isUpper.1 hSc hx hmS)
      fun x hx ↦ not_lt.1 (hm x hx)

/-- The lower set topology of a well-order is sober. -/
theorem soberSpace : TopologyByExample.SoberSpace α where
  toQuasiSober := quasiSober
  toT0Space := inferInstance

/-- The lower set topology of a well-order is a d-space: the specialisation order is the reverse
of the order, so the least element of a nonempty set is its supremum in the specialisation order,
and it lies in the set. -/
theorem dSpace : TopologyByExample.DSpace α where
  t0 := inferInstance
  exists_lub_and_mem_closure D hD _ := by
    obtain ⟨m, hmD, hm⟩ := wellFounded_lt.has_min D hD
    refine ⟨m, ⟨fun d hd ↦ ?_, fun u hu ↦ hu m hmD⟩, subset_closure hmD⟩
    rw [TopologyByExample.SpecLE, closure_singleton]
    exact not_lt.1 (hm d hd)

end WellOrder

end Topology.IsLowerSet

namespace TopologyByExample

universe u

/-- For every cardinal `κ` there is a hereditarily separable, T₀, sober, scattered d-space of
cardinality `κ`: the initial ordinal of `κ` with the lower set topology. If `κ` is greater than
the continuum, its weight is greater than the continuum. -/
theorem exists_wellOrder_lowerSet_space (κ : Cardinal.{u}) :
    ∃ (X : Type u) (_ : TopologicalSpace X), #X = κ ∧ HereditarilySeparableSpace X ∧
      T0Space X ∧ DSpace X ∧ SoberSpace X ∧ ScatteredSpace X ∧
      (𝔠 < κ → ¬WeightAtMostContinuum X) := by
  let : TopologicalSpace κ.ord.ToType := Topology.lowerSet _
  have : Topology.IsLowerSet κ.ord.ToType := ⟨rfl⟩
  exact ⟨κ.ord.ToType, inferInstance, mk_ord_toType κ,
    Topology.IsLowerSet.hereditarilySeparableSpace, inferInstance, Topology.IsLowerSet.dSpace,
    Topology.IsLowerSet.soberSpace, Topology.IsLowerSet.scatteredSpace,
    fun h ↦ Topology.IsLowerSet.not_weightAtMostContinuum (by rwa [mk_ord_toType])⟩

end TopologyByExample

end

end _Consolidated_005
