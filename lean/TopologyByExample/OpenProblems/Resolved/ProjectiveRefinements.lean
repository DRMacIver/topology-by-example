/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Theorems.Consolidated.Sweep30
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.PolishSpacesOperators
import TopologyByExample.OpenProblems.Solutions.PeriodicBooleanGroup
import TopologyByExample.Theorems.HomeomorphismGroupOperators
import TopologyByExample.Operators.Product
import all TopologyByExample.Operators.CocountableRefinement

/-!
# Fixed points on refinements of the real projective plane

Delete countable sets from open neighbourhoods, either arbitrarily or only when
their closures are countable. Every ordinary homeomorphism lifts, and every
continuous self-map descends. Arbitrary countable deletions destroy local motions.
Restricting deletions preserves separability but eliminates nonconstant paths.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.ProjectiveRefinements

open PolishSpaces Solutions.Sweep30DHomeo

private abbrev P := RealProjectivePlane

attribute [local instance] RealProjectivePlane.t2Space RealProjectivePlane.metrizableSpace
  RealProjectivePlane.pathPreconnectedSpace RealProjectivePlane.compactSpace
  RealProjectivePlane.nontrivial realProjectivePlane_homogeneous
  realProjectivePlane_fixedPointProperty

private theorem large {U : Set P} (hu : IsOpen U) (hne : U.Nonempty) : ¬U.Countable :=
  CocountableRefinement.not_countable_of_isOpen_nonempty hu hne

private structure X (b : Bool) where
  val : P

variable {b : Bool}

private def Small (b : Bool) (s : Set P) : Prop :=
  s.Countable ∧ (b = false → (closure s).Countable)

private instance (b : Bool) : TopologicalSpace (X b) where
  IsOpen W := ∀ x ∈ W, ∃ U S : Set P, IsOpen U ∧ Small b S ∧ x.val ∈ U \ S ∧
    ∀ y : X b, y.val ∈ U \ S → y ∈ W
  isOpen_univ := fun _ _ ↦ ⟨univ, ∅, isOpen_univ, ⟨countable_empty, by simp⟩,
    ⟨trivial, id⟩, fun _ _ ↦ trivial⟩
  isOpen_inter := by
    intro W Z hw hz x hx
    obtain ⟨U, A, hu, ha, hx₁, hs⟩ := hw x hx.1
    obtain ⟨V, B, hv, hb, hx₂, ht⟩ := hz x hx.2
    refine ⟨U ∩ V, A ∪ B, hu.inter hv, ⟨ha.1.union hb.1, fun h ↦ ?_⟩,
      ⟨⟨hx₁.1, hx₂.1⟩, fun h ↦ h.elim hx₁.2 hx₂.2⟩, fun y hy ↦ ?_⟩
    · rw [closure_union]
      exact (ha.2 h).union (hb.2 h)
    · exact ⟨hs y ⟨hy.1.1, fun h ↦ hy.2 (.inl h)⟩, ht y ⟨hy.1.2, fun h ↦ hy.2 (.inr h)⟩⟩
  isOpen_sUnion := by
    intro W hw x hx
    obtain ⟨Z, hz, hx⟩ := mem_sUnion.mp hx
    obtain ⟨U, A, hu, ha, hx, hs⟩ := hw Z hz x hx
    exact ⟨U, A, hu, ha, hx, fun y hy ↦ mem_sUnion_of_mem (hs y hy) hz⟩

private theorem val_cont : Continuous (X.val (b := b)) := by
  rw [continuous_def]
  exact fun U hu _ hx ↦ ⟨U, ∅, hu, ⟨countable_empty, by simp⟩, ⟨hx, id⟩, fun _ hy ↦ hy.1⟩

private instance : T2Space (X b) :=
  T2Space.of_injective_continuous (fun _ _ h ↦ congrArg X.mk h) val_cont

private theorem descend {f : X b → P} (hf : Continuous f) :
    Continuous (fun x ↦ f ⟨x⟩) := by
  refine continuous_iff_continuousAt.mpr fun x U hu ↦ ?_
  obtain ⟨K, hk, hc, hs⟩ := exists_mem_nhds_isClosed_subset hu
  have h : IsOpen (f ⁻¹' interior K) := isOpen_interior.preimage hf
  obtain ⟨V, A, hv, ha, hx, ht⟩ := h ⟨x⟩ (mem_interior_iff_mem_nhds.mpr hk)
  rw [Filter.mem_map]
  refine mem_of_superset (hv.mem_nhds hx.1) fun y hy ↦ hs ?_
  by_contra hn
  have ho := hc.isOpen_compl.preimage hf
  obtain ⟨W, B, hw, hb, hy', hr⟩ := ho ⟨y⟩ hn
  apply large (hv.inter hw) ⟨y, hy, hy'.1⟩ ((ha.1.union hb.1).mono ?_)
  intro z hz
  by_contra hzb
  have hz₁ := ht ⟨z⟩ ⟨hz.1, fun h ↦ hzb (.inl h)⟩
  exact hr ⟨z⟩ ⟨hz.2, fun h ↦ hzb (.inr h)⟩ (interior_subset hz₁)

private theorem lift_cont (e : P ≃ₜ P) :
    Continuous (fun x : X b ↦ (⟨e x.val⟩ : X b)) := by
  rw [continuous_def]
  intro W hw x hx
  obtain ⟨U, S, hu, hs, hx', ht⟩ := hw _ hx
  refine ⟨e ⁻¹' U, e ⁻¹' S, hu.preimage e.continuous, ⟨hs.1.preimage e.injective, ?_⟩,
    hx', fun y hy ↦ ht _ hy⟩
  intro h
  rw [← e.preimage_closure]
  exact (hs.2 h).preimage e.injective

private noncomputable def lift (e : P ≃ₜ P) : X b ≃ₜ X b where
  toFun x := ⟨e x.val⟩
  invFun x := ⟨e.symm x.val⟩
  left_inv x := congrArg X.mk (e.symm_apply_apply x.val)
  right_inv x := congrArg X.mk (e.apply_symm_apply x.val)
  continuous_toFun := lift_cont e
  continuous_invFun := lift_cont e.symm

private instance : FixedPointProperty (X b) where
  out f hf := by
    obtain ⟨x, hx⟩ := realProjectivePlane_fixedPointProperty.out _
      (descend (val_cont.comp hf))
    exact ⟨⟨x⟩, congrArg X.mk hx⟩

private instance : PreconnectedSpace (X b) := fixedPointProperty_preconnected

private instance : HomogeneousSpace (X b) where
  out x y := by
    obtain ⟨e, he⟩ := realProjectivePlane_homogeneous.out x.val y.val
    exact ⟨lift e, congrArg X.mk he⟩

private theorem two : StronglyTwoHomogeneousSpace (X b) where
  out x y z w h k := by
    obtain ⟨e, he, he'⟩ := RP2.stronglyTwoHomogeneous.out x.val y.val z.val w.val
      (fun hh ↦ h (congrArg X.mk hh)) (fun hh ↦ k (congrArg X.mk hh))
    exact ⟨lift e, congrArg X.mk he, congrArg X.mk he'⟩

private theorem not_torsion : ¬TorsionHomeomorphismGroup (X b) := by
  intro h
  apply HomeoGroups.realProjectivePlane_not_torsion
  constructor
  intro e
  obtain ⟨n, hn, he⟩ := h.out (lift e)
  refine ⟨n, hn, ?_⟩
  funext p
  have hi (k : ℕ) : ((lift e : X b → X b)^[k] ⟨p⟩).val = (e : P → P)^[k] p := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply']
      exact congrArg e ih
  exact (hi n).symm.trans (congrArg X.val (congrFun he ⟨p⟩))

private theorem delete {S : Set P} (hs : Small b S) : IsOpen {x : X b | x.val ∉ S} :=
  fun _ hx ↦ ⟨univ, S, isOpen_univ, hs, ⟨trivial, hx⟩, fun _ hy ↦ hy.2⟩

private theorem not_slh : ¬StronglyLocallyHomogeneousSpace (X true) := by
  intro h
  obtain ⟨D, hc, hd⟩ := exists_countable_dense P
  obtain ⟨x, _, hx⟩ := not_subset.mp (fun ht ↦ large isOpen_univ univ_nonempty (hc.mono ht))
  have ho := delete (b := true) (S := D) ⟨hc, by simp⟩
  obtain ⟨W, hw, hxw, hs, ht⟩ := h.out ⟨x⟩ _ ho hx
  obtain ⟨U, S, hu, hS, hx', hsub⟩ := hw ⟨x⟩ hxw
  obtain ⟨y, hy, hy'⟩ := not_subset.mp (fun ha ↦
    large hu ⟨x, hx'.1⟩ ((hS.1.insert x).mono ha))
  obtain ⟨e, he, he'⟩ := ht _ hxw ⟨y⟩ (hsub _ ⟨hy, fun h ↦ hy' (.inr h)⟩)
  have hfix : EqOn (fun p ↦ (e ⟨p⟩).val) id D :=
    fun z hz ↦ congrArg X.val (he' ⟨z⟩ (fun h ↦ hs h hz))
  have heq := hfix.closure (descend (val_cont.comp e.continuous)) continuous_id (hd x)
  exact hy' (.inl ((congrArg X.val he).symm.trans heq))

private theorem cdh : CountableDenseHomogeneousSpace (X true) := by
  constructor
  intro D _ hc hd _ _
  have hk : IsClosed D := by
    have ho := delete (b := true) (S := X.val '' D) ⟨hc.image _, by simp⟩
    have he : {x : X true | x.val ∉ X.val '' D} = Dᶜ := by
      ext x
      exact not_congr ⟨fun ⟨y, hy, h⟩ ↦ (show y = x from congrArg X.mk h) ▸ hy,
        fun h ↦ mem_image_of_mem _ h⟩
    exact isOpen_compl_iff.mp (he ▸ ho)
  have he : D = univ := hk.closure_eq.symm.trans hd.closure_eq
  exfalso
  apply large (U := (univ : Set P)) isOpen_univ univ_nonempty
  refine (hc.image X.val).mono ?_
  intro x _
  exact ⟨⟨x⟩, by rw [he]; trivial, rfl⟩

/-- TBE-OP-11509. Countable dense homogeneity is vacuous in the cocountable refinement. -/
public theorem op11509 : FrontierMined.HomeomorphismObstructionRowMUA11509 :=
  ⟨X true, inferInstance, inferInstance, inferInstance, HomeoGroups.fixedPointProperty_hfpp,
    not_slh, cdh, inferInstance, inferInstance⟩

/-- TBE-OP-11655. Double transitivity, infinite order and fixed points survive the refinement. -/
public theorem op11655 : FrontierMined.HomeomorphismObstructionRowMUA11655 :=
  ⟨X true, inferInstance, inferInstance, not_torsion, two, HomeoGroups.fixedPointProperty_hfpp,
    not_slh⟩

private instance : SequentiallyDiscreteSpace (X false) where
  eventually_eq_of_tendsto u x hu := by
    have hv : Tendsto (fun n ↦ (u n).val) atTop (𝓝 x.val) :=
      (val_cont.tendsto x).comp hu
    let S := range (fun n ↦ (u n).val) \ {x.val}
    have hc : (closure S).Countable := by
      refine ((countable_range fun n ↦ (u n).val).insert x.val).mono ?_
      exact (closure_mono sdiff_subset).trans
        (hv.isCompact_insert_range.isClosed.closure_subset_iff.mpr (subset_insert _ _))
    have ho := delete (S := S) (b := false) ⟨hc.mono subset_closure, fun _ ↦ hc⟩
    filter_upwards [hu (ho.mem_nhds (x := x) (by simp [S]))] with n hn
    exact congrArg X.mk (by_contra fun h ↦ hn ⟨mem_range_self n, h⟩)

private instance : SeparableSpace (X false) := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense P
  refine ⟨X.mk '' D, hc.image _, dense_iff_inter_open.mpr ?_⟩
  rintro W hw ⟨x, hx⟩
  obtain ⟨U, S, hu, hs, hx', ht⟩ := hw x hx
  have hne : (U \ closure S).Nonempty := by
    by_contra hn
    exact large hu ⟨x.val, hx'.1⟩ ((hs.2 rfl).mono
      fun p hp ↦ by_contra fun h ↦ hn ⟨p, hp, h⟩)
  obtain ⟨p, hp, hd'⟩ := hd.inter_open_nonempty _ (hu.sdiff isClosed_closure) hne
  exact ⟨⟨p⟩, ht _ ⟨hp.1, fun h ↦ hp.2 (subset_closure h)⟩, mem_image_of_mem _ hd'⟩

private instance : Uncountable (X false) := by
  refine ⟨fun h ↦ large (U := (univ : Set P)) isOpen_univ univ_nonempty ?_⟩
  refine (countable_range (X.val (b := false))).mono ?_
  exact fun p _ ↦ ⟨⟨p⟩, rfl⟩

private theorem noncompact : ¬CompactSpace (X false) := by
  intro _
  have h : IsHomeomorph (X.val (b := false)) :=
    isHomeomorph_iff_continuous_bijective.mpr ⟨val_cont,
      fun _ _ he ↦ congrArg X.mk he, fun x ↦ ⟨⟨x⟩, rfl⟩⟩
  have hc : Continuous (X.mk (b := false)) := by
    rw [continuous_def]
    intro U hu
    have he : (X.mk (b := false)) ⁻¹' U = X.val '' U := by
      ext x
      exact ⟨fun hx ↦ ⟨⟨x⟩, hx, rfl⟩, fun ⟨y, hy, hxy⟩ ↦ hxy ▸ hy⟩
    rw [he]
    exact h.isOpenMap _ hu
  obtain ⟨x, y, hxy⟩ := exists_pair_ne P
  exact hxy (congrArg X.val
    ((SequentiallyDiscreteSpace.isLocallyConstant hc).apply_eq_of_preconnectedSpace x y))

section Product

variable {Y : Type} [TopologicalSpace Y] [TotallyPathDisconnectedSpace Y]

private noncomputable def pt : P := Classical.choice RealProjectivePlane.nonempty

private theorem fiber (e : Y × P ≃ₜ Y × P) (y : Y) (p q : P) :
    (e (y, p)).1 = (e (y, q)).1 := by
  apply TotallyPathDisconnectedSpace.eq_of_joined
  exact (PathPreconnectedSpace.joined p q).map
    (continuous_fst.comp (e.continuous.comp (continuous_const.prodMk continuous_id)))

private noncomputable def base (e : Y × P ≃ₜ Y × P) : Y ≃ₜ Y where
  toFun y := (e (y, pt)).1
  invFun y := (e.symm (y, pt)).1
  left_inv y := by
    dsimp only
    rw [fiber e.symm _ pt (e (y, pt)).2, Prod.mk.eta, e.symm_apply_apply]
  right_inv y := by
    dsimp only
    rw [fiber e _ pt (e.symm (y, pt)).2, Prod.mk.eta, e.apply_symm_apply]
  continuous_toFun :=
    continuous_fst.comp (e.continuous.comp (continuous_id.prodMk continuous_const))
  continuous_invFun :=
    continuous_fst.comp (e.symm.continuous.comp (continuous_id.prodMk continuous_const))

private theorem hfpp [HomeomorphismFixedPointProperty Y] :
    HomeomorphismFixedPointProperty (Y × P) := by
  constructor
  intro e
  obtain ⟨y, hy⟩ := HomeomorphismFixedPointProperty.out (base e)
  obtain ⟨p, hp⟩ := realProjectivePlane_fixedPointProperty.out (fun p ↦ (e (y, p)).2)
    (continuous_snd.comp (e.continuous.comp (continuous_const.prodMk continuous_id)))
  exact ⟨(y, p), Prod.ext ((fiber e y p pt).trans hy) hp⟩

private theorem not_cdh [Uncountable Y] [SeparableSpace Y] :
    ¬CountableDenseHomogeneousSpace (Y × P) := by
  intro h
  obtain ⟨A, ha, hd⟩ := exists_countable_dense Y
  obtain ⟨B, hb, he⟩ := exists_countable_dense P
  obtain ⟨a, _, hna⟩ := not_subset.mp fun hs ↦ not_countable_univ (ha.mono hs)
  obtain ⟨p, q, hpq⟩ := exists_pair_ne P
  let T := insert p (insert q B)
  let D := A ×ˢ T
  have hc : D.Countable := ha.prod ((hb.insert q).insert p)
  have hg : Dense D := hd.prod (he.mono fun _ h ↦ .inr (.inr h))
  obtain ⟨e, hE⟩ := h.out D (insert (a, p) D) hc hg (hc.insert _) (hg.mono (subset_insert _ _))
  obtain ⟨⟨y, r⟩, hy, hyr⟩ : (a, p) ∈ e '' D := hE.symm ▸ mem_insert _ _
  have heq (t : P) (ht : t ∈ T) : e (y, t) = (a, p) := by
    have hm : e (y, t) ∈ insert (a, p) D := hE ▸ mem_image_of_mem _ (show (y, t) ∈ D from
      ⟨hy.1, ht⟩)
    rcases hm with h | h
    · exact h
    · have hx : (e (y, t)).1 = a := (fiber e y t r).trans (congrArg Prod.fst hyr)
      exact (hna (hx ▸ h.1)).elim
  exact hpq (congrArg Prod.snd (e.injective ((heq p (.inl rfl)).trans
    (heq q (.inr (.inl rfl))).symm)))

private theorem cdh_base (h : CountableDenseHomogeneousSpace (Y × P)) :
    CountableDenseHomogeneousSpace Y := by
  constructor
  intro D E hc hd he hf
  obtain ⟨A, ha, hA⟩ := exists_countable_dense P
  obtain ⟨p, hp⟩ := hA.nonempty
  obtain ⟨e, hE⟩ := h.out (D ×ˢ A) (E ×ˢ A) (hc.prod ha) (hd.prod hA) (he.prod ha) (hf.prod hA)
  refine ⟨base e, subset_antisymm ?_ ?_⟩
  · rintro _ ⟨y, hy, rfl⟩
    have hm : e (y, p) ∈ E ×ˢ A := hE ▸ mem_image_of_mem _ (show (y, p) ∈ D ×ˢ A from
      ⟨hy, hp⟩)
    change (e (y, pt)).1 ∈ E
    exact (fiber e y p pt) ▸ hm.1
  · intro y hy
    obtain ⟨⟨z, q⟩, hz, hq⟩ : (y, p) ∈ e '' (D ×ˢ A) := hE.symm ▸ ⟨hy, hp⟩
    exact ⟨z, hz.1, (fiber e z pt q).trans (congrArg Prod.fst hq)⟩

end Product

/-- TBE-OP-11648. The path components are the projective fibres over the refined plane. -/
public theorem op11648 : FrontierMined.HomeomorphismObstructionRowMUA11648 := by
  have : HomeomorphismFixedPointProperty (X false) := HomeoGroups.fixedPointProperty_hfpp
  exact ⟨X false × P, inferInstance, inferInstance, prod_homogeneous, hfpp, not_cdh,
    inferInstance, fun h ↦ noncompact (compactSpace_prod_iff.mp h).1, inferInstance⟩

/-- TBE-OP-11652. The projective factor supplies an infinite-order map over the
disconnected fixed-point space of TBE-OP-6306. -/
public theorem op11652 : FrontierMined.HomeomorphismObstructionRowMUA11652 := by
  obtain ⟨Y, t, h₂, _, _, ht, hd, _, _, _, hf, _, hn⟩ :=
    Solutions.PeriodicBooleanGroup.op6306
  have : TotallySeparatedSpace Y :=
    HomeoGroups.stronglyTwoHomogeneous_not_connected_totallySeparated hd
  have : PunctiformSpace Y := totallyDisconnected_punctiform
  have : TotallyPathDisconnectedSpace Y := punctiform_totallyPathDisconnected
  have : BihomogeneousSpace Y := HomeoGroups.stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace Y := bihomogeneous_homogeneous
  have : Nonempty Y := ⟨(hf.out (.refl Y)).choose⟩
  refine ⟨Y × P, inferInstance, inferInstance, ?_, prod_homogeneous, hfpp,
    fun h ↦ hn (cdh_base h), fun h ↦ hd (preconnectedSpace_prod_iff.mp h).1⟩
  intro h
  exact HomeoGroups.realProjectivePlane_not_torsion
    (HomeoGroups.prod_torsion_reflects (X := Y) (Y := P)).2

end TopologyByExample.OpenProblems.Resolved.ProjectiveRefinements
