/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PeanoRecognitionFundamental
import all TopologyByExample.Theorems.PeanoRecognitionFundamental
import all TopologyByExample.Theorems.PeanoRecognitionDispersion
import TopologyByExample.Theorems.BiconnectedFiniteRemoval
import TopologyByExample.Theorems.SingularHomologyHurewicz
import TopologyByExample.Theorems.SparseTwin007
import TopologyByExample.Spaces.Circle
import Mathlib.Topology.NatEmbedding

/-!
# Recognising homogeneous curves by finite generation

If every nonempty open set contains a simple closed curve, disjoint open sets give
independent tests on loops by taking the winding number modulo two. This precludes finite
generation of either the fundamental group or the first integral homology group.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Function CategoryTheory

namespace TopologyByExample.PolishSpaces

variable {X : Type*} [TopologicalSpace X]

private abbrev Parity := Multiplicative (ZMod 2)

private theorem parity_exists (z : Circle) :
    ∃ (χ : FundamentalGroup Circle z →* Parity) (a : FundamentalGroup Circle z), χ a ≠ 1 := by
  obtain ⟨e⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int z
  let m : Multiplicative ℤ →* Parity := (Int.castRingHom (ZMod 2)).toAddMonoidHom.toMultiplicative
  refine ⟨m.comp e.toMonoidHom, e.symm (Multiplicative.ofAdd 1), ?_⟩
  change m (e (e.symm _)) ≠ 1
  rw [e.apply_symm_apply]
  change ((1 : ℤ) : ZMod 2) ≠ 0
  norm_num

private theorem independent [PathConnectedSpace X] (x : X) (e : C(Circle, X))
    (r s : C(X, Circle)) (hr : ∀ z, r (e z) = z) (hs : ∀ z, s (e z) = 1)
    (a : FundamentalGroup Circle (r x)) :
    ∃ b : FundamentalGroup X x,
      FundamentalGroup.map r x b = a ∧ FundamentalGroup.map s x b = 1 := by
  let α : FundamentalGroupoid.mk (e 1) ≅ FundamentalGroupoid.mk x :=
    (Groupoid.isoEquivHom ..).symm ⟦PathConnectedSpace.somePath (e 1) x⟧
  let R := FundamentalGroupoid.map r
  let S := FundamentalGroupoid.map s
  have surj : Surjective (FundamentalGroup.map (r.comp e) 1) := by
    rw [show r.comp e = ContinuousMap.id Circle from ContinuousMap.ext hr]
    exact fun p ↦ ⟨p, map_id _ _⟩
  obtain ⟨p, hp⟩ := surj ((R.mapIso α).conj.symm a)
  let q := FundamentalGroup.map e 1 p
  have hrq : FundamentalGroup.map r (e 1) q = (R.mapIso α).conj.symm a :=
    (map_comp r e 1 p).symm.trans hp
  have hsq : FundamentalGroup.map s (e 1) q = 1 :=
    (map_comp s e 1 p).symm.trans
      (map_constant _ _ (fun z ↦ (hs z).trans (hs 1).symm) p)
  refine ⟨α.conj q, ?_, ?_⟩
  · exact (congrArg CategoryTheory.End.of (R.map_conj α q)).trans
      ((congrArg (R.mapIso α).conj hrq).trans ((R.mapIso α).conj.apply_symm_apply a))
  · exact (congrArg CategoryTheory.End.of (S.map_conj α q)).trans
      ((congrArg (S.mapIso α).conj hsq).trans (map_one _))

private theorem finite_characters {G : Type*} [Group G] [Group.FG G] :
    Finite (G →* Parity) := by
  obtain ⟨S, hs, hf⟩ := Group.fg_iff.mp (inferInstance : Group.FG G)
  have := hf.to_subtype
  exact Finite.of_injective (fun f : G →* Parity ↦ fun x : S ↦ f x)
    (fun _ _ h ↦ MonoidHom.eq_of_eqOn_dense hs fun x hx ↦ congrFun h ⟨x, hx⟩)

private theorem finite_characters_of_homology [PathConnectedSpace X] (x : X)
    (h : Module.Finite ℤ (SingularHomology ℤ X 1)) :
    Finite (FundamentalGroup X x →* Parity) := by
  have he : (SingularHomology ℤ X 1).isModule =
      AddCommGroup.toIntModule _ := Subsingleton.elim _ _
  rw [he] at h
  have := AddGroup.fg_iff_mul_fg.mp (Module.Finite.iff_addGroup_fg.mp h)
  have : Group.FG (Group.Abelianization (FundamentalGroup X x)) :=
    Group.fg_of_surjective (f := (hurewiczH1 x).symm.toMonoidHom)
      (hurewiczH1 x).symm.surjective
  have := finite_characters (G := Group.Abelianization (FundamentalGroup X x))
  refine Finite.of_injective
    (fun f : FundamentalGroup X x →* Parity ↦ Group.Abelianization.lift f) ?_
  intro f g heq
  refine MonoidHom.ext fun a ↦ ?_
  simpa only [Group.Abelianization.lift_apply_of] using
    DFunLike.congr_fun heq (Group.Abelianization.of a)

private theorem infinite_characters [T2Space X] [NormalSpace X] [PathConnectedSpace X]
    [Infinite X] [DimAtMostOneSpace X] (x : X)
    (hall : ∀ U : Set X, IsOpen U → U.Nonempty →
      ∃ e : C(Circle, X), Injective e ∧ range e ⊆ U) :
    Infinite (FundamentalGroup X x →* Parity) := by
  obtain ⟨U, hU, ho, hd⟩ := exists_seq_infinite_isOpen_pairwise_disjoint X
  choose e he hsub using fun n ↦ hall (U n) (ho n) (hU n).nonempty
  choose r hr hconst using fun n ↦
    supported_inverse ((e n).continuous.isClosedEmbedding (he n)) (ho n) (hsub n)
  choose χ a ha using fun n ↦ parity_exists (r n x)
  refine Infinite.of_injective (fun n ↦ (χ n).comp (FundamentalGroup.map (r n) x)) ?_
  intro n m heq
  by_contra hne
  have hcross (z : Circle) : r m (e n z) = 1 :=
    hconst m _ (fun h ↦ disjoint_left.mp (hd hne) (hsub n (mem_range_self z)) h)
  obtain ⟨b, h₁, h₂⟩ := independent x (e n) (r n) (r m) (hr n) hcross (a n)
  have hb : χ n (FundamentalGroup.map (r n) x b) = χ m (FundamentalGroup.map (r m) x b) :=
    DFunLike.congr_fun heq b
  exact ha n (by rw [← h₁, hb, h₂, map_one])

section Charts

variable [T2Space X] [NormalSpace X] [SecondCountableTopology X] [BaireSpace X]
  [Nontrivial X] [PreconnectedSpace X] [LocallyPathConnectedSpace X]
  [HomogeneousSpace X] [DimAtMostOneSpace X]

private theorem charts_of_finite_characters (x : X) (h : Finite (FundamentalGroup X x →* Parity)) :
    LocalModels.Charts X ℝ := by
  have : Infinite X := infinite_of_t1_nontrivial_preconnected
  have : ConnectedSpace X := ⟨inferInstance⟩
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  have hcut : ∃ (W : Set X) (p : X), IsOpen W ∧ IsPreconnected W ∧ p ∈ W ∧
      ¬IsPreconnected (W \ {p}) := by
    by_contra hn
    have hi := infinite_characters x fun _ ho hu ↦
      (circle_inside_or_local_cut ho hu).resolve_right hn
    exact not_finite_iff_infinite.mpr hi h
  obtain ⟨W, p, ho, hc, hp, hcut⟩ := hcut
  have hall (y : X) : ∃ S : Set X, IsOpen S ∧ IsPreconnected S ∧ y ∈ S ∧
      ¬IsPreconnected (S \ {y}) := by
    obtain ⟨e, rfl⟩ := HomogeneousSpace.out p y
    refine ⟨e '' W, e.isOpenMap _ ho, hc.image _ e.continuous.continuousOn,
      mem_image_of_mem _ hp, fun hpre ↦ hcut ?_⟩
    rw [← image_singleton, ← Set.image_sdiff e.injective] at hpre
    exact (Homeomorph.isPreconnected_image e).mp hpre
  obtain ⟨f, hf, hi, hu⟩ := arc_with_interior hall
  obtain ⟨w, hw⟩ := chart_of_arc hf hi hu
  constructor
  intro z
  obtain ⟨e, rfl⟩ := HomogeneousSpace.out w z
  exact hw.map e

/-- Finite generation of the fundamental group forces local real coordinates. -/
theorem charts_of_homogeneous_fg [h : FinitelyGeneratedFundamentalGroupSpace X] :
    LocalModels.Charts X ℝ := by
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  have := h.out x
  exact charts_of_finite_characters x finite_characters

/-- Finite generation in degree one already forces local real coordinates. -/
theorem charts_of_homogeneous_fg_homology [h : FinitelyGeneratedHomologySpace X] :
    LocalModels.Charts X ℝ := by
  have : ConnectedSpace X := ⟨inferInstance⟩
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  obtain ⟨x⟩ := (inferInstance : Nonempty X)
  exact charts_of_finite_characters x (finite_characters_of_homology x (h.fg 1))

end Charts

section Compact

variable [CompactSpace X] [PreconnectedSpace X] [LocallyConnectedSpace X] [MetrizableSpace X]
  [Nontrivial X] [HomogeneousSpace X] [DimAtMostOneSpace X]

/-- Finite generation of the fundamental group recognises the circle among nondegenerate
homogeneous Peano continua of dimension at most one. -/
theorem circle_of_homogeneous_fg [FinitelyGeneratedFundamentalGroupSpace X] :
    Nonempty (X ≃ₜ Circle) := by
  let := TopologicalSpace.metrizableSpaceMetric X
  have : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  exact Characterisations.compact_connected_oneManifold
    charts_of_homogeneous_fg (not_isEmpty_of_nonempty X)

/-- Finite generation of homology gives the same recognition. -/
theorem circle_of_homogeneous_fg_homology [FinitelyGeneratedHomologySpace X] :
    Nonempty (X ≃ₜ Circle) := by
  let := TopologicalSpace.metrizableSpaceMetric X
  have : LocallyPathConnectedSpace X :=
    locallyPathConnectedSpace_of_completelyMetrizable_locallyConnected
  exact Characterisations.compact_connected_oneManifold
    charts_of_homogeneous_fg_homology (not_isEmpty_of_nonempty X)

end Compact

section NoCut

variable [T2Space X] [NormalSpace X] [Nontrivial X] [PreconnectedSpace X]
  [LocallyPathConnectedSpace X] [DimAtMostOneSpace X]

private theorem infinite_cyclic_quotient (hc : ¬HasCutPoint X) :
    ∃ (x : X) (f : FundamentalGroup X x →* Multiplicative ℤ), Surjective f := by
  obtain ⟨e, r, hr⟩ := circle_retract_of_no_cutPoint hc
  have surj : Surjective (FundamentalGroup.map (r.comp e) 1) := by
    rw [show r.comp e = ContinuousMap.id Circle from ContinuousMap.ext hr]
    exact fun a ↦ ⟨a, map_id _ _⟩
  obtain ⟨i⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int (r (e 1))
  refine ⟨e 1, i.toMonoidHom.comp (FundamentalGroup.map r _), i.surjective.comp ?_⟩
  intro a
  obtain ⟨b, hb⟩ := surj a
  exact ⟨FundamentalGroup.map e 1 b, (map_comp r e 1 b).symm.trans hb⟩

/-- A circle retract gives an infinite fundamental group. -/
theorem not_finite_fundamental_of_no_cutPoint (hc : ¬HasCutPoint X) :
    ¬FiniteFundamentalGroupSpace X := by
  obtain ⟨x, f, hf⟩ := infinite_cyclic_quotient hc
  intro h
  have := h.out x
  have : Finite (Multiplicative ℤ) := Finite.of_surjective f hf
  have : Finite ℤ := Finite.of_equiv _ Multiplicative.toAdd
  exact not_finite ℤ

/-- The infinite cyclic quotient factors through first homology. -/
theorem not_trivial_first_homology_of_no_cutPoint (hc : ¬HasCutPoint X) :
    ¬TrivialFirstHomologySpace X := by
  obtain ⟨x, f, hf⟩ := infinite_cyclic_quotient hc
  intro h
  have := h.out
  have : ConnectedSpace X := ⟨inferInstance⟩
  have : PathConnectedSpace X := PathConnectedSpace.of_locallyPathConnectedSpace
  have : Subsingleton (Group.Abelianization (FundamentalGroup X x)) :=
    (hurewiczH1 x).injective.subsingleton
  obtain ⟨a, ha⟩ := hf (Multiplicative.ofAdd 1)
  have he := congrArg (Group.Abelianization.lift f)
    (Subsingleton.elim (Group.Abelianization.of a) 1)
  rw [Group.Abelianization.lift_apply_of, ha, map_one (Group.Abelianization.lift f)] at he
  exact (one_ne_zero : (1 : ℤ) ≠ 0) he

end NoCut

end TopologyByExample.PolishSpaces
