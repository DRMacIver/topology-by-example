/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.FiniteSubsetsNonBaire
public import TopologyByExample.OpenProblems.Resolved.NovakLevels
public import TopologyByExample.Theorems.KCSquare
import Mathlib.Analysis.Convex.PathConnected
import TopologyByExample.Theorems.SparseTwin006

/-!
# Connected countably compact spaces that are not Baire

Two cones over a space `E` keep countable compactness and the failure of the Baire property.

* Collapsing `E × {1}` in `E × [0, 1]` gives a path connected space, which is Hausdorff if `E`
  is.
* The sets `{x}` and `{x, e}` for a fixed `e`, as a subspace of the finite subsets of `E`, form
  a strongly connected space, which is anticompact if `E` is.

Both are applied to an anticompact, countably compact Hausdorff space that is not a Baire space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Solutions.NovakCones

variable (E : Type*) [TopologicalSpace E]

/-- Identify the points of the top of a cylinder. -/
def topSetoid : Setoid (E × I) where
  r a b := a = b ∨ (a.2 = 1 ∧ b.2 = 1)
  iseqv := ⟨fun _ ↦ Or.inl rfl, fun h ↦ h.imp Eq.symm And.symm, by
    rintro a b c (rfl | h) (rfl | h')
    · exact Or.inl rfl
    · exact Or.inr h'
    · exact Or.inr h
    · exact Or.inr ⟨h.1, h'.2⟩⟩

/-- The cone over a space. -/
def Cone : Type _ := Quotient (topSetoid E)

instance : TopologicalSpace (Cone E) := inferInstanceAs (TopologicalSpace (Quotient (topSetoid E)))

variable {E}

/-- The projection of the cylinder on the cone. -/
def proj (a : E × I) : Cone E := Quotient.mk (topSetoid E) a

omit [TopologicalSpace E] in
theorem proj_eq {a b : E × I} : proj a = proj b ↔ a = b ∨ (a.2 = 1 ∧ b.2 = 1) := Quotient.eq

theorem continuous_proj : Continuous (proj (E := E)) := continuous_quotient_mk'

omit [TopologicalSpace E] in
theorem surjective_proj : Function.Surjective (proj (E := E)) := Quotient.mk_surjective

/-- The part of the cone over a set, without the apex. -/
def lower (U : Set E) : Set (Cone E) := proj '' {a | a.1 ∈ U ∧ a.2 ≠ 1}

omit [TopologicalSpace E] in
theorem preimage_lower (U : Set E) : proj ⁻¹' lower U = {a : E × I | a.1 ∈ U ∧ a.2 ≠ 1} := by
  refine Subset.antisymm ?_ (subset_preimage_image _ _)
  rintro a ⟨b, hb, hba⟩
  rcases proj_eq.mp hba with rfl | h
  · exact hb
  · exact (hb.2 h.1).elim

theorem isOpen_lower {U : Set E} (hU : IsOpen U) : IsOpen (lower U) := by
  refine (isQuotientMap_quotient_mk' (s := topSetoid E)).isOpen_preimage.mp ?_
  change IsOpen (proj ⁻¹' lower U)
  rw [preimage_lower]
  exact (hU.preimage continuous_fst).inter (isOpen_ne.preimage continuous_snd)

/-- The height of a point of the cone. -/
def height : Cone E → I := Quotient.lift Prod.snd (by
  rintro a b (rfl | h)
  · rfl
  · exact h.1.trans h.2.symm)

theorem continuous_height : Continuous (height (E := E)) := continuous_snd.quotient_lift _

instance [T2Space E] : T2Space (Cone E) := by
  refine ⟨fun p q hpq ↦ ?_⟩
  by_cases h : height p = height q
  · obtain ⟨a, rfl⟩ := surjective_proj p
    obtain ⟨b, rfl⟩ := surjective_proj q
    have h : a.2 = b.2 := h
    have hb : b.2 ≠ 1 := fun hb ↦ hpq (proj_eq.mpr (Or.inr ⟨h.trans hb, hb⟩))
    have hab : a.1 ≠ b.1 := fun hab ↦ hpq (congrArg proj (Prod.ext hab h))
    obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ := t2_separation hab
    refine ⟨_, _, isOpen_lower hU, isOpen_lower hV, ⟨a, ⟨haU, h ▸ hb⟩, rfl⟩, ⟨b, ⟨hbV, hb⟩, rfl⟩,
      disjoint_left.mpr ?_⟩
    rintro _ ⟨c, hc, rfl⟩ ⟨d, hd, hdc⟩
    rcases proj_eq.mp hdc with rfl | hdc
    · exact disjoint_left.mp hUV hc.1 hd.1
    · exact hd.2 hdc.1
  · obtain ⟨U, V, hU, hV, hp, hq, hUV⟩ := t2_separation h
    exact ⟨_, _, hU.preimage continuous_height, hV.preimage continuous_height, hp, hq,
      hUV.preimage _⟩

instance [CountablyCompactSpace E] : CountablyCompactSpace (Cone E) := by
  have : CountablyCompactSpace (E × I) := countablyCompactSpace_prod_of_compact_right
  refine isCountablyCompact_univ_iff.mp ?_
  rw [← surjective_proj.range_eq, ← image_univ]
  exact (isCountablyCompact_univ_iff.mpr this).image continuous_proj

instance [Nonempty E] : PathConnectedSpace (Cone E) := by
  obtain ⟨e⟩ := ‹Nonempty E›
  have h (p : Cone E) : Joined p (proj (e, 1)) := by
    obtain ⟨⟨x, t⟩, rfl⟩ := surjective_proj p
    have hj : Joined (x, t) (x, (1 : I)) :=
      (((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, unitInterval.zero_mem⟩).joinedIn t t.property 1
        unitInterval.one_mem).joined_subtype.map (Continuous.prodMk_right x)
    have h := hj.map continuous_proj
    rwa [show proj (x, (1 : I)) = proj (e, 1) from proj_eq.mpr (Or.inr ⟨rfl, rfl⟩)] at h
  exact ⟨⟨proj (e, 1)⟩, fun p q ↦ (h p).trans (h q).symm⟩

/-- If the cone is a Baire space, so is the base. -/
theorem baireSpace_of_cone [BaireSpace (Cone E)] : BaireSpace E := by
  refine ⟨fun D hDo hDd ↦ dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_⟩
  have hd := dense_iInter_of_isOpen_nat (fun n ↦ isOpen_lower (hDo n)) fun n ↦ by
    refine dense_iff_inter_open.mpr fun W hW ⟨p, hp⟩ ↦ ?_
    obtain ⟨a, rfl⟩ := surjective_proj p
    have hS : Dense {a : E × I | a.1 ∈ D n ∧ a.2 ≠ 1} :=
      (hDd n).prod (dense_compl_singleton (1 : I))
    obtain ⟨b, hb, hbD⟩ := hS.inter_open_nonempty _ (hW.preimage continuous_proj) ⟨a, hp⟩
    exact ⟨proj b, hb, b, hbD, rfl⟩
  obtain ⟨_, ⟨a, ha, rfl⟩, hD⟩ := hd.inter_open_nonempty _ (isOpen_lower hU)
    ⟨_, (x, 0), ⟨hx, zero_ne_one⟩, rfl⟩
  refine ⟨a.1, ha.1, mem_iInter.mpr fun n ↦ ?_⟩
  have h : a ∈ proj ⁻¹' lower (D n) := mem_iInter.mp hD n
  rw [preimage_lower] at h
  exact h.1

/-- A path connected, countably compact Hausdorff space need not be a Baire space. -/
theorem exists_connected_countablyCompact_t2_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X), PathConnectedSpace X ∧ PreconnectedSpace X ∧
      CountablyCompactSpace X ∧ T2Space X ∧ KCSquare X ∧ ¬ BaireSpace X := by
  have : Nonempty NovakLevels.Space := ⟨(NovakLevels.exists_level_eq infinite_univ 0).choose⟩
  exact ⟨Cone NovakLevels.Space, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, kcSquare_of_t2Space, fun _ ↦ NovakLevels.not_baireSpace baireSpace_of_cone⟩

/-! ### The cone of finite sets -/

open FiniteSubsetsNonBaire

/-- The set with at most two given elements. -/
def two (e x : E) : Fin E :=
  open Classical in ⟨{x, e}, Finset.insert_nonempty _ _⟩

omit [TopologicalSpace E] in
theorem two_mem_box {e x : E} {U : Set E} : two e x ∈ box U ↔ x ∈ U ∧ e ∈ U := by
  classical
  change (({x, e} : Finset E) : Set E) ⊆ U ↔ _
  rw [Finset.coe_pair, insert_subset_iff, singleton_subset_iff]

theorem continuous_single : Continuous (single (E := E)) := by
  refine continuous_def.mpr fun W hW ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨U, hU, hxU, hUW⟩ := isOpen_iff.mp hW _ hx
  exact ⟨U, fun y hy ↦ hUW (single_mem_box.mpr hy), hU, single_mem_box.mp hxU⟩

theorem continuous_two (e : E) : Continuous (two e) := by
  refine continuous_def.mpr fun W hW ↦ isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨U, hU, hxU, hUW⟩ := isOpen_iff.mp hW _ hx
  have h := two_mem_box.mp hxU
  exact ⟨U, fun y hy ↦ hUW (two_mem_box.mpr ⟨hy, h.2⟩), hU, h.1⟩

/-- The sets with one element and the sets containing a given point and at most one other. -/
def FinCone (e : E) : Set (Fin E) := range single ∪ range (two e)

theorem countablyCompactSpace_finCone [CountablyCompactSpace E] (e : E) :
    CountablyCompactSpace (FinCone e) := by
  have h := isCountablyCompact_univ_iff.mpr ‹CountablyCompactSpace E›
  refine isCountablyCompact_iff_countablyCompactSpace.mp ?_
  rw [FinCone, ← image_univ, ← image_univ]
  exact (h.image continuous_single).union (h.image (continuous_two e))

theorem anticompactSpace_finCone [AnticompactSpace E] (e : E) : AnticompactSpace (FinCone e) where
  finite_of_isCompact _ hK := (AnticompactSpace.finite_of_isCompact _
    (hK.image continuous_subtypeVal)).of_finite_image Subtype.val_injective.injOn

theorem stronglyConnectedSpace_finCone (e : E) : StronglyConnectedSpace (FinCone e) := by
  classical
  refine ⟨fun f ↦ ?_⟩
  have hs {a b : FinCone e} (h : a.val.val ⊆ b.val.val) : f a = f b :=
    ((IsInducing.subtypeVal.specializes_iff.mp (specializes_of_subset h)).map f.continuous).eq
  let p (x : E) : FinCone e := ⟨two e x, Or.inr (mem_range_self x)⟩
  let q (x : E) : FinCone e := ⟨single x, Or.inl (mem_range_self x)⟩
  have hq (x : E) : f (q x) = f (p x) := hs (by simp [p, q, two, single])
  have hp (x : E) : f (q e) = f (p x) := hs (by simp [p, q, two, single])
  have h (a : FinCone e) : f a = f (q e) := by
    obtain ⟨_, ⟨x, rfl⟩ | ⟨x, rfl⟩⟩ := a
    · exact (hq x).trans (hp x).symm
    · exact (hp x).symm
  exact fun a b ↦ (h a).trans (h b).symm

/-- A subspace of the finite sets that contains the singletons is not a Baire space unless the
base is. -/
theorem baireSpace_of_subspace {P : Set (Fin E)} (hP : range single ⊆ P) [BaireSpace P] :
    BaireSpace E := by
  refine ⟨fun D hDo hDd ↦ dense_iff_inter_open.mpr fun U hU ⟨x, hx⟩ ↦ ?_⟩
  let q (x : E) : P := ⟨single x, hP (mem_range_self x)⟩
  have hd := dense_iInter_of_isOpen_nat
    (fun n ↦ (isOpen_box (hDo n)).preimage (continuous_subtypeVal (p := (· ∈ P)))) fun n ↦ by
      refine dense_iff_inter_open.mpr ?_
      rintro _ ⟨W, hW, rfl⟩ ⟨s, hs⟩
      obtain ⟨V, hV, hsV, hVW⟩ := isOpen_iff.mp hW _ hs
      obtain ⟨y, hy⟩ := s.val.property
      obtain ⟨z, hzV, hzD⟩ := (hDd n).inter_open_nonempty V hV ⟨y, hsV hy⟩
      exact ⟨q z, hVW (single_mem_box.mpr hzV), single_mem_box.mpr hzD⟩
  obtain ⟨s, hsU, hsD⟩ := hd.inter_open_nonempty _
    ((isOpen_box hU).preimage continuous_subtypeVal) ⟨q x, single_mem_box.mpr hx⟩
  obtain ⟨y, hy⟩ := s.val.property
  exact ⟨y, hsU hy, mem_iInter.mpr fun n ↦ mem_iInter.mp hsD n hy⟩

/-- An anticompact, countably compact, strongly connected space need not be a Baire space. -/
theorem exists_anticompact_stronglyConnected_not_baire :
    ∃ (X : Type) (_ : TopologicalSpace X), AnticompactSpace X ∧ CountablyCompactSpace X ∧
      CountablyParacompactSpace X ∧ StronglyConnectedSpace X ∧ PreconnectedSpace X ∧
      ¬ BaireSpace X := by
  obtain ⟨e, -⟩ := NovakLevels.exists_level_eq infinite_univ 0
  have h₁ := anticompactSpace_finCone e
  have h₂ := countablyCompactSpace_finCone e
  have h₃ := stronglyConnectedSpace_finCone e
  exact ⟨FinCone e, inferInstance, h₁, h₂, inferInstance, h₃, inferInstance,
    fun _ ↦ NovakLevels.not_baireSpace
      (baireSpace_of_subspace (P := FinCone e) subset_union_left)⟩

end TopologyByExample.OpenProblems.Solutions.NovakCones
