/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts
public import TopologyByExample.Theorems.PeanoRecognition
public import TopologyByExample.Theorems.PeanoRecognitionExtraCircle
import TopologyByExample.Theorems.PeanoRecognitionPinch
public import TopologyByExample.Spaces.BouquetCore
import TopologyByExample.Spaces.Circle
import TopologyByExample.Theorems.SparseTwin007
import all TopologyByExample.Theorems.PeanoRecognitionDispersion
import Mathlib.GroupTheory.FreeGroup.NielsenSchreier
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps

/-!
# Two incomparable circles obstruct abelian fundamental group in dimension one

Extending degree-one maps of the circles with disjoint supports produces
a map to a bouquet of two circles. Its image on fundamental groups cannot be cyclic,
as detected by the two projections to the circle. By Nielsen–Schreier the image is free,
so it cannot be abelian either.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function CategoryTheory

namespace TopologyByExample.PolishSpaces

private theorem cyclic_of_free_comm {G : Type*} [Group G] [IsFreeGroup G]
    (h : ∀ a b : G, a * b = b * a) : IsCyclic G := by
  let e := IsFreeGroup.mulEquiv G
  have hs : Subsingleton (IsFreeGroup.Generators G) := by
    by_contra hn
    have := not_subsingleton_iff_nontrivial.mp hn
    obtain ⟨a, b, hab⟩ := freeGroup_not_abelian (ι := IsFreeGroup.Generators G)
    exact hab (e.injective (by rw [map_mul, map_mul, h]))
  have := FreeGroup.isCyclic_iff_subsingleton.mpr hs
  exact isCyclic_of_surjective e e.surjective

private theorem free_image_kernel {G H : Type*} [Group G] [Group H] [IsFreeGroup H]
    (h : ∀ a b : G, a * b = b * a) (u : G →* H) (v : H →* Multiplicative ℤ)
    (a b : G) (ha : v (u a) ≠ 1) (hb : v (u b) = 1) : u b = 1 := by
  have : IsCyclic u.range := cyclic_of_free_comm (by
    rintro ⟨_, a, rfl⟩ ⟨_, b, rfl⟩
    exact Subtype.ext (show u a * u b = u b * u a by rw [← map_mul, ← map_mul, h]))
  obtain ⟨z, hz⟩ := IsCyclic.exists_generator (α := u.range)
  have powers (x : G) : ∃ n : ℤ, z.val ^ n = u x := by
    obtain ⟨n, hn⟩ := hz ⟨u x, x, rfl⟩
    exact ⟨n, congrArg Subtype.val hn⟩
  obtain ⟨m, hm⟩ := powers a
  obtain ⟨n, hn⟩ := powers b
  have hne : (v z.val).toAdd ≠ 0 := by
    intro he
    have he' : v z.val = 1 := Multiplicative.toAdd.injective he
    exact ha (by rw [← hm, map_zpow, he', one_zpow])
  rw [← hn, map_zpow] at hb
  have hzero : n * (v z.val).toAdd = 0 := by
    simpa using congrArg Multiplicative.toAdd hb
  rw [← hn, (mul_eq_zero.mp hzero).resolve_right hne, zpow_zero]

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

private theorem map_comp (f : C(Y, Z)) (g : C(X, Y)) (x : X) (p : FundamentalGroup X x) :
    FundamentalGroup.map (f.comp g) x p =
      FundamentalGroup.map f (g x) (FundamentalGroup.map g x p) := by
  rcases p with ⟨q⟩
  exact Quotient.inductionOn q fun _ ↦ rfl

private theorem map_id (x : X) (p : FundamentalGroup X x) :
    FundamentalGroup.map (ContinuousMap.id X) x p = p := by
  rcases p with ⟨q⟩
  exact Quotient.inductionOn q fun _ ↦ rfl

private theorem map_constant (f : C(X, Y)) (x : X) (h : ∀ y, f y = f x)
    (p : FundamentalGroup X x) : FundamentalGroup.map f x p = 1 := by
  rcases p with ⟨q⟩
  refine Quotient.inductionOn q fun γ ↦ ?_
  apply congrArg CategoryTheory.End.of
  apply Quotient.sound
  exact ⟨(Path.Homotopy.refl (Path.refl (f x))).cast (by ext t; exact (h (γ t)).symm) rfl⟩

private theorem nontrivial_image [PathConnectedSpace X] (f : C(X, Y)) {x : X}
    (p : FundamentalGroup X x) (hp : FundamentalGroup.map f x p ≠ 1) (y : X) :
    ∃ q : FundamentalGroup X y, FundamentalGroup.map f y q ≠ 1 := by
  let α : FundamentalGroupoid.mk x ≅ FundamentalGroupoid.mk y :=
    (CategoryTheory.Groupoid.isoEquivHom ..).symm ⟦PathConnectedSpace.somePath x y⟧
  let F := FundamentalGroupoid.map f
  refine ⟨α.conj p, fun he ↦ hp ?_⟩
  apply (F.mapIso α).conj.injective
  have hm := F.map_conj α p
  exact (congrArg CategoryTheory.End.of hm).symm.trans
    (he.trans (map_one (F.mapIso α).conj).symm)

private theorem retract_nontrivial (e : C(Circle, X)) (r : C(X, Circle))
    (h : ContinuousMap.Homotopic (r.comp e) (ContinuousMap.id Circle))
    {a : FundamentalGroup Circle 1} (ha : a ≠ 1) :
    FundamentalGroup.map r (e 1) (FundamentalGroup.map e 1 a) ≠ 1 := by
  let g : ContinuousMap.HomotopyEquiv Circle Circle :=
    ⟨r.comp e, ContinuousMap.id Circle, h, h⟩
  let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv g
  rw [← map_comp]
  intro he
  apply ha
  apply CategoryTheory.End.ext
  apply E.functor.map_injective
  exact congrArg CategoryTheory.End.asHom
    (he.trans (map_one (FundamentalGroup.map (r.comp e) 1)).symm)

private theorem bouquet_obstruction [PathConnectedSpace X] [hab : AbelianFundamentalGroupSpace X]
    (f : C(X, Bouquet Bool)) (e d : C(Circle, X)) (p q : C(Circle, Circle))
    (hp : ContinuousMap.Homotopic p (ContinuousMap.id Circle))
    (hq : ContinuousMap.Homotopic q (ContinuousMap.id Circle))
    (he : ∀ z, f (e z) = Bouquet.petalCircle false (p z))
    (hd : ∀ z, f (d z) = Bouquet.petalCircle true (q z)) : False := by
  obtain ⟨i⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int 1
  have : Nontrivial (FundamentalGroup Circle 1) := i.toEquiv.nontrivial
  obtain ⟨a, ha⟩ := exists_ne (1 : FundamentalGroup Circle 1)
  let r (b : Bool) : C(Bouquet Bool, Circle) :=
    ⟨Bouquet.retractCircle b, Bouquet.continuous_retractCircle b⟩
  have hleft : ((r false).comp f).comp e = p := ContinuousMap.ext fun z ↦ by
    simp only [ContinuousMap.comp_apply, he, r]
    exact Bouquet.retractCircle_petalCircle_self _ _
  have hright : ((r true).comp f).comp d = q := ContinuousMap.ext fun z ↦ by
    simp only [ContinuousMap.comp_apply, hd, r]
    exact Bouquet.retractCircle_petalCircle_self _ _
  have hcross (z : Circle) : ((r false).comp f).comp d z = 1 := by
    simp only [ContinuousMap.comp_apply, hd, r]
    exact Bouquet.retractCircle_petalCircle_ne (by decide : true ≠ false) _
  rw [← hleft] at hp
  rw [← hright] at hq
  have hn := retract_nontrivial d _ hq ha
  obtain ⟨p, hp⟩ := nontrivial_image _ _ (retract_nontrivial e _ hp ha) (d 1)
  let q := FundamentalGroup.map d 1 a
  have hq : FundamentalGroup.map ((r false).comp f) (d 1) q = 1 := by
    dsimp only [q]
    rw [← map_comp]
    exact map_constant _ _ (fun z ↦ (hcross z).trans (hcross 1).symm) _
  change FundamentalGroup.map ((r true).comp f) (d 1) q ≠ 1 at hn
  rw [map_comp] at hp hq hn
  have : IsFreeGroup (FundamentalGroup (Bouquet Bool) (f (d 1))) :=
    IsFreeGroup.ofMulEquiv (Bouquet.fundamentalGroupMulEquivAt _).symm
  obtain ⟨j⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int (r false (f (d 1)))
  have hz := free_image_kernel (hab.out (d 1)) (FundamentalGroup.map f (d 1))
    (j.toMonoidHom.comp (FundamentalGroup.map (r false) _)) p q
    (by simpa using hp) (by simp [hq])
  exact hn ((congrArg (FundamentalGroup.map (r true) _) hz).trans (map_one _))


private theorem supported_degree [DimAtMostOneSpace X] [NormalSpace X] {e : Circle → X}
    (he : IsClosedEmbedding e) {U : Set X} (hu : IsOpen U) (p : C(Circle, Circle))
    (hs : ∀ z, e z ∉ U → p z = 1) :
    ∃ g : C(X, Circle), (∀ z, g (e z) = p z) ∧ ∀ x ∉ U, g x = 1 := by
  classical
  let j := he.isEmbedding.toHomeomorph.symm
  let u (x : X) := if h : x ∈ range e then p (j ⟨x, h⟩) else 1
  have h₁ : ContinuousOn u (range e) := by
    rw [continuousOn_iff_continuous_domRestrict]
    refine (p.continuous.comp j.continuous).congr fun z ↦ ?_
    change p (j z) = u z
    unfold u
    rw [dite_eq_left z.property]
  have h₀ (z : Circle) : u (e z) = p z :=
    (dite_eq_left (mem_range_self z)).trans
      (congrArg p (he.isEmbedding.toHomeomorph.symm_apply_apply z))
  have h₂ (x : X) (hx : x ∉ U) : u x = 1 := by
    by_cases h : x ∈ range e
    · obtain ⟨z, rfl⟩ := h
      exact (h₀ z).trans (hs z hx)
    exact dite_eq_right h
  have h₃ : ContinuousOn u Uᶜ := continuousOn_const.congr h₂
  let K := range e ∪ Uᶜ
  have hk : IsClosed K := he.isClosed_range.union hu.isClosed_compl
  have hcont : ContinuousOn u K :=
    (continuousOn_union_iff_of_isClosed he.isClosed_range hu.isClosed_compl).mpr ⟨h₁, h₃⟩
  obtain ⟨g, hg⟩ := circle_extension hk.isClosedEmbedding_subtypeVal
    ⟨K.domRestrict u, hcont.domRestrict⟩
  have heq (x : X) (hx : x ∈ K) : g x = u x := hg ⟨x, hx⟩
  refine ⟨g, fun z ↦ ?_, fun x hx ↦ (heq x (Or.inr hx)).trans (h₂ x hx)⟩
  exact (heq _ (Or.inl (mem_range_self z))).trans (h₀ z)

private theorem supported_inverse [DimAtMostOneSpace X] [NormalSpace X] {e : Circle → X}
    (he : IsClosedEmbedding e) {U : Set X} (hu : IsOpen U) (hs : range e ⊆ U) :
    ∃ g : C(X, Circle), (∀ z, g (e z) = z) ∧ ∀ x ∉ U, g x = 1 :=
  supported_degree he hu (ContinuousMap.id Circle)
    (fun z hz ↦ (hz (hs (mem_range_self z))).elim)

private theorem petal_one (b : Bool) : Bouquet.petalCircle b 1 = Bouquet.center := by
  have h : Bouquet.unitToCircle 0 = 1 := by simp [Bouquet.unitToCircle]
  rw [← h, Bouquet.petalCircle_unitToCircle, Bouquet.petal_zero]

/-- Two embedded circles cannot each have a point outside the other in a path
connected normal Hausdorff space of dimension at most one with abelian fundamental group. -/
theorem circles_comparable [T2Space X] [NormalSpace X] [PathConnectedSpace X]
    [DimAtMostOneSpace X] [AbelianFundamentalGroupSpace X]
    (e d : C(Circle, X)) (he : Injective e) (hd : Injective d) :
    range e ⊆ range d ∨ range d ⊆ range e := by
  classical
  by_contra! hn
  obtain ⟨x, hx, hxd⟩ := not_subset.mp hn.1
  obtain ⟨y, hy, hye⟩ := not_subset.mp hn.2
  have he' := e.continuous.isClosedEmbedding he
  have hd' := d.continuous.isClosedEmbedding hd
  obtain ⟨U₀, V₀, hu₀, hv₀, hU, hV, hdis₀⟩ :=
    t2_separation (show x ≠ y from fun h ↦ hxd (h.symm ▸ hy))
  let U := U₀ \ range d
  let V := V₀ \ range e
  have hu : IsOpen U := hu₀.sdiff hd'.isClosed_range
  have hv : IsOpen V := hv₀.sdiff he'.isClosed_range
  have hdis : Disjoint U V := hdis₀.mono sdiff_subset sdiff_subset
  obtain ⟨p, hp, hpp⟩ := pinch (e ⁻¹' U) (hu.preimage e.continuous)
    (by obtain ⟨z, rfl⟩ := hx; exact ⟨z, hU, hxd⟩)
  obtain ⟨q, hq, hqq⟩ := pinch (d ⁻¹' V) (hv.preimage d.continuous)
    (by obtain ⟨z, rfl⟩ := hy; exact ⟨z, hV, hye⟩)
  obtain ⟨u, h₁, h₂⟩ := supported_degree he' hu p hpp
  obtain ⟨v, h₃, h₄⟩ := supported_degree hd' hv q hqq
  let g (x : X) := if x ∈ U then Bouquet.petalCircle false (u x) else Bouquet.petalCircle true (v x)
  have hle (x : X) (hx : x ∉ V) : g x = Bouquet.petalCircle false (u x) := by
    by_cases h : x ∈ U
    · simp [g, h]
    · simp [g, h, h₂ x h, h₄ x hx, petal_one]
  have hre (x : X) (hx : x ∉ U) : g x = Bouquet.petalCircle true (v x) := ite_eq_right hx
  have hcont : Continuous g := by
    rw [← continuousOn_univ, ← (show Vᶜ ∪ Uᶜ = univ by
      rw [← compl_inter, inter_comm, disjoint_iff_inter_eq_empty.mp hdis, compl_empty]),
      continuousOn_union_iff_of_isClosed hv.isClosed_compl hu.isClosed_compl]
    exact ⟨((Bouquet.continuous_petalCircle false).comp u.continuous).continuousOn.congr hle,
      ((Bouquet.continuous_petalCircle true).comp v.continuous).continuousOn.congr hre⟩
  refine bouquet_obstruction ⟨g, hcont⟩ e d p q hp hq (fun z ↦ ?_) (fun z ↦ ?_)
  · change g (e z) = _
    rw [hle _ (fun h ↦ h.2 (mem_range_self z)), h₁]
  · change g (d z) = _
    rw [hre _ (fun h ↦ h.2 (mem_range_self z)), h₃]

/-- In dimension at most one, abelian fundamental group precludes two disjoint circles
in a path connected normal Hausdorff space. -/
theorem circles_intersect [T2Space X] [NormalSpace X] [PathConnectedSpace X]
    [DimAtMostOneSpace X] [AbelianFundamentalGroupSpace X]
    (e d : C(Circle, X)) (he : Injective e) (hd : Injective d) :
    (range e ∩ range d).Nonempty := by
  rcases circles_comparable e d he hd with h | h
  · exact ⟨e 1, mem_range_self _, h (mem_range_self _)⟩
  exact ⟨d 1, h (mem_range_self _), mem_range_self _⟩

/-- A nondegenerate connected locally path connected normal Hausdorff space of
dimension at most one with no cut point and abelian fundamental group is a circle. -/
theorem circle_of_abelian_no_cut [T2Space X] [NormalSpace X] [PreconnectedSpace X]
    [LocallyPathConnectedSpace X] [DimAtMostOneSpace X] [Nontrivial X]
    [AbelianFundamentalGroupSpace X] (hc : ¬HasCutPoint X) : Nonempty (X ≃ₜ Circle) := by
  have : ConnectedSpace X := ⟨inferInstance⟩
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  obtain ⟨e, he⟩ := contains_circle_of_no_cutPoint hc
  have hs : Surjective e := by
    by_contra hn
    obtain ⟨f, hf, h₁, h₂⟩ := extra_circle hc e he hn
    exact (circles_comparable e f he hf).elim h₂ h₁
  exact ⟨(e.continuous.isClosedEmbedding he).isEmbedding.toHomeomorphOfSurjective hs |>.symm⟩


private theorem circle_inside_or_local_cut [T2Space X] [PerfectSpace X]
    [LocallyPathConnectedSpace X]
    {U : Set X} (ho : IsOpen U) (hn : U.Nonempty) :
    (∃ e : C(Circle, X), Injective e ∧ range e ⊆ U) ∨
      ∃ (V : Set X) (x : X), IsOpen V ∧ IsPreconnected V ∧ x ∈ V ∧
        ¬IsPreconnected (V \ {x}) := by
  obtain ⟨x, hx⟩ := hn
  let V := pathComponentIn U x
  have hv : IsOpen V := ho.pathComponentIn x
  have hxv : x ∈ V := mem_pathComponentIn_self hx
  have hp : IsPathConnected V := isPathConnected_pathComponentIn hx
  have : PathConnectedSpace V := isPathConnected_iff_pathConnectedSpace.mp hp
  have : LocallyPathConnectedSpace V := hv.locallyPathConnectedSpace
  have : Nontrivial V := by
    by_contra! hs
    have he : V = {x} :=
      Subset.antisymm (fun y hy ↦ congrArg Subtype.val
        (Subsingleton.elim (⟨y, hy⟩ : V) ⟨x, hxv⟩)) (singleton_subset_iff.mpr hxv)
    exact hasIsolatedPoint_iff_not_perfectSpace.mp ⟨x, he ▸ hv⟩ inferInstance
  by_cases hc : HasCutPoint V
  · obtain ⟨p, h⟩ := hc.exists_point
    refine Or.inr ⟨V, p.val, hv, hp.isConnected.isPreconnected, p.property, fun h' ↦ h ?_⟩
    apply IsInducing.subtypeVal.isPreconnected_image.mp
    have hsd : ({p} : Set V)ᶜ = univ \ {p} := by ext; simp
    rwa [hsd, image_sdiff Subtype.val_injective, image_univ, Subtype.range_val,
      image_singleton]
  · obtain ⟨e, he⟩ := contains_circle_of_no_cutPoint hc
    refine Or.inl ⟨⟨fun z ↦ (e z).val, continuous_subtypeVal.comp e.continuous⟩,
      Subtype.val_injective.comp he, ?_⟩
    rintro _ ⟨z, rfl⟩
    exact pathComponentIn_subset (e z).property

/-- A connected homogeneous Baire space of dimension at most one with abelian fundamental
group is locally a line under the indicated countability and separation hypotheses. -/
theorem charts_of_homogeneous_abelian [T2Space X] [NormalSpace X] [SecondCountableTopology X]
    [BaireSpace X] [Nontrivial X] [PreconnectedSpace X] [LocallyPathConnectedSpace X]
    [HomogeneousSpace X] [DimAtMostOneSpace X] [AbelianFundamentalGroupSpace X] :
    LocalModels.Charts X ℝ := by
  have : ConnectedSpace X := ⟨inferInstance⟩
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := t2_separation hab
  have hlocal : ∃ (W : Set X) (x : X), IsOpen W ∧ IsPreconnected W ∧ x ∈ W ∧
      ¬IsPreconnected (W \ {x}) := by
    rcases circle_inside_or_local_cut hu ⟨a, ha⟩ with ⟨e, he, hU⟩ | hc
    · rcases circle_inside_or_local_cut hv ⟨b, hb⟩ with ⟨d, hd', hV⟩ | hc
      · obtain ⟨_, hx, hy⟩ := circles_intersect e d he hd'
        exact (disjoint_left.mp hd (hU hx) (hV hy)).elim
      · exact hc
    · exact hc
  obtain ⟨W, x, ho, hc, hx, hcut⟩ := hlocal
  have hall (y : X) : ∃ S : Set X, IsOpen S ∧ IsPreconnected S ∧ y ∈ S ∧
      ¬IsPreconnected (S \ {y}) := by
    obtain ⟨e, rfl⟩ := HomogeneousSpace.out x y
    refine ⟨e '' W, e.isOpenMap _ ho, hc.image _ e.continuous.continuousOn,
      mem_image_of_mem _ hx, fun hpre ↦ hcut ?_⟩
    rw [← image_singleton, ← Set.image_sdiff e.injective] at hpre
    exact (Homeomorph.isPreconnected_image e).mp hpre
  obtain ⟨f, hf, hi, h⟩ := arc_with_interior hall
  obtain ⟨w, hw⟩ := chart_of_arc hf hi h
  constructor
  intro z
  obtain ⟨e, rfl⟩ := HomogeneousSpace.out w z
  exact hw.map e

/-- Abelian fundamental group recognises the circle among nondegenerate homogeneous
Peano continua of dimension at most one. -/
theorem circle_of_homogeneous_abelian [CompactSpace X] [PreconnectedSpace X]
    [LocallyConnectedSpace X] [MetrizableSpace X] [Nontrivial X] [HomogeneousSpace X]
    [DimAtMostOneSpace X] [AbelianFundamentalGroupSpace X] : Nonempty (X ≃ₜ Circle) := by
  let := TopologicalSpace.metrizableSpaceMetric X
  have : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  exact Characterisations.compact_connected_oneManifold
    charts_of_homogeneous_abelian (not_isEmpty_of_nonempty X)

end TopologyByExample.PolishSpaces
