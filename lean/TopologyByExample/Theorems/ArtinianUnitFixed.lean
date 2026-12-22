/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Slices.FiniteT0.BundlePart03
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Order.Preorder.Finite
import Mathlib.Topology.Compactness.NhdsKer
import Mathlib.Tactic.TypeStar

/-!
# Finite retracts of compact coherent Artinian spaces

Every finite subset of a compact coherent Artinian T₀ space lies in a finite
retract obtained by specialising each point. The retraction preserves the
homotopy type. Fixed points of the induced endomorphism on this retract also
yield fixed points in the original space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample.ArtinianSpace

variable {X : Type*} [TopologicalSpace X]

/-- Points of the finite set to which a given point specialises. -/
private def targets (S : Set X) (x : X) : Set X := {y | y ∈ S ∧ x ⤳ y}

private def bad (S : Set X) : Set X :=
  {x | ¬ ∃ y ∈ targets S x, ∀ z ∈ targets S x, y ⤳ z}

private def lower (T : Set X) : Set X := {x | ∀ y ∈ T, x ⤳ y}

private theorem compact_lower [AlexandrovDiscrete X] [CompactSpace X] [CoherentSpace X]
    {T : Set X} (hT : T.Finite) : IsOpen (lower T) ∧ IsCompact (lower T) := by
  induction T, hT using Set.Finite.induction_on with
  | empty =>
    rw [show lower (∅ : Set X) = univ by ext; simp [lower]]
    exact ⟨isOpen_univ, isCompact_univ⟩
  | @insert a T _ _ ih =>
    rw [show lower (insert a T) = nhdsKer {a} ∩ lower T by
      ext x
      simp only [lower, mem_ofPred_eq, forall_mem_insert, mem_inter_iff, mem_nhdsKer_singleton]]
    exact ⟨isOpen_nhdsKer.inter ih.1, CoherentSpace.isCompact_inter _ _
      isCompact_singleton.nhdsKer (IsOpen.isSaturated isOpen_nhdsKer) ih.2
      (IsOpen.isSaturated ih.1)⟩

private theorem targets_mono {S : Set X} {x y : X} (h : x ⤳ y) :
    targets S y ⊆ targets S x := fun _ hz ↦ ⟨hz.1, h.trans hz.2⟩

/-- Choose a minimal set of targets, then a closed point in the corresponding
intersection of principal opens. -/
private theorem last_bad [AlexandrovDiscrete X] [CompactSpace X] [CoherentSpace X]
    [T0Space X] {S : Set X} (hs : S.Finite) (h : (bad S).Nonempty) :
    ∃ x ∈ bad S, ∀ y ∈ bad S, x ⤳ y → y = x := by
  have ht : (targets S '' bad S).Finite :=
    hs.powerset.subset fun _ ⟨_, _, heq⟩ ↦ heq ▸ show targets S _ ⊆ S from fun _ hy ↦ hy.1
  obtain ⟨_, ⟨p, hp, rfl⟩, hmin⟩ := ht.exists_minimal (h.image (targets S))
  let K := lower (targets S p)
  have : CompactSpace K :=
    isCompact_iff_compactSpace.mp (compact_lower (T := targets S p)
      (hs.subset fun _ hy ↦ hy.1)).2
  let q : K := ⟨p, fun _ hy ↦ hy.2⟩
  obtain ⟨x, hx, hclosed⟩ := (isClosed_closure (s := ({q} : Set K))).exists_closed_singleton
    ⟨q, subset_closure (mem_singleton _)⟩
  have hpx : p ⤳ x.val := (subtype_specializes_iff q x).mp
    (specializes_iff_mem_closure.mpr hx)
  have heq : targets S x.val = targets S p :=
    (targets_mono hpx).antisymm fun y hy ↦ ⟨hy.1, x.property y hy⟩
  have hb : x.val ∈ bad S := by
    simp only [bad, mem_ofPred_eq, heq] at hp ⊢
    exact hp
  refine ⟨x.val, hb, fun y hy hxy ↦ ?_⟩
  have hle : targets S p ⊆ targets S y :=
    hmin ⟨y, hy, rfl⟩ (targets_mono (hpx.trans hxy))
  let z : K := ⟨y, fun _ ht ↦ (hle ht).2⟩
  have hxz := (subtype_specializes_iff x z).mpr hxy
  have he : z = x := hxz.mem_closed hclosed (mem_singleton _)
  exact congrArg Subtype.val he

private theorem not_bad_of_mem {S : Set X} {x : X} (h : x ∈ S) : x ∉ bad S :=
  fun hb ↦ hb ⟨x, ⟨h, specializes_rfl⟩, fun _ ht ↦ ht.2⟩

private theorem bad_insert {S : Set X} {x y : X} (h : y ∈ bad (insert x S)) :
    y ⤳ x ∨ y ∈ bad S := by
  refine or_iff_not_imp_left.mpr fun hn ↦ ?_
  have heq : targets (insert x S) y = targets S y := by
    ext z
    constructor
    · rintro ⟨(rfl | hz), h'⟩
      · exact (hn h').elim
      · exact ⟨hz, h'⟩
    · exact fun hz ↦ ⟨mem_insert_of_mem _ hz.1, hz.2⟩
  simp only [bad, mem_ofPred_eq, heq] at h ⊢
  exact h

private theorem good_finite [h : ArtinianSpace X] [T0Space X] [CompactSpace X]
    [CoherentSpace X] {F : Set X} (hf : F.Finite) :
    ∃ S : Set X, S.Finite ∧ F ⊆ S ∧ ∀ x, x ∉ bad S := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  let U (S : Set X) : Opens X := ⟨nhdsKer (bad S), isOpen_nhdsKer⟩
  obtain ⟨_, ⟨S, ⟨hs, hsub⟩, rfl⟩, hmin⟩ :=
    h.exists_minimal (U '' {S | S.Finite ∧ F ⊆ S}) ⟨_, F, ⟨hf, Subset.rfl⟩, rfl⟩
  refine ⟨S, hs, hsub, fun p hp ↦ ?_⟩
  obtain ⟨x, hx, hlast⟩ := last_bad hs ⟨p, hp⟩
  have hle : U (insert x S) ≤ U S := by
    refine nhdsKer_minimal (fun y hy ↦ ?_) isOpen_nhdsKer
    rcases bad_insert hy with hyx | hb
    · exact mem_nhdsKer_iff_specializes.mpr ⟨x, hx, hyx⟩
    · exact subset_nhdsKer hb
  have hrev : U S ≤ U (insert x S) :=
    hmin ⟨insert x S, ⟨hs.insert x, hsub.trans (subset_insert _ _)⟩, rfl⟩ hle
  obtain ⟨y, hy, hxy⟩ := mem_nhdsKer_iff_specializes.mp (hrev (subset_nhdsKer hx))
  have heq : y = x := (bad_insert hy).elim (fun hyx ↦ (hyx.antisymm hxy).eq)
    (fun hb ↦ hlast y hb hxy)
  exact not_bad_of_mem (mem_insert_iff.mpr (Or.inl heq)) hy

/-- A finite subset of a compact coherent Artinian T₀ space lies in a finite
retract obtained by moving every point to a specialisation of itself. -/
theorem finite_retraction [ArtinianSpace X] [T0Space X] [CompactSpace X] [CoherentSpace X]
    {F : Set X} (hf : F.Finite) :
    ∃ S : Set X, S.Finite ∧ F ⊆ S ∧ ∃ e : ContinuousMap.HomotopyEquiv X S,
      (∀ y : S, e y.val = y) ∧ ∀ x, x ⤳ (e x).val := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  obtain ⟨S, hs, hsub, h⟩ := good_finite hf
  have hgood (x : X) : ∃ y ∈ targets S x, ∀ z ∈ targets S x, y ⤳ z := not_not.mp (h x)
  choose r hr hleast using hgood
  have hc : Continuous r :=
    continuous_def.mpr fun _ ho ↦ isOpen_iff_forall_specializes.mpr fun x y hxy hy ↦
      (hleast x (r y) (targets_mono hxy (hr y))).mem_open ho hy
  let R : C(X, S) := ⟨fun x ↦ ⟨r x, (hr x).1⟩, hc.subtype_mk _⟩
  let i : C(S, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have hfix (y : S) : R y.val = y :=
    Subtype.ext ((hleast _ _ ⟨y.property, specializes_rfl⟩).antisymm (hr _).2).eq
  have hleft : (ContinuousMap.id X).Homotopic (i.comp R) :=
    SpecializationContractions.homotopic_of_specializes fun x ↦ (hr x).2
  have hright : R.comp i = ContinuousMap.id S := ContinuousMap.ext hfix
  exact ⟨S, hs, hsub, ⟨R, i, hleft.symm, hright ▸ ContinuousMap.Homotopic.refl _⟩,
    hfix, fun x ↦ (hr x).2⟩

/-- A continuous endomorphism of an Artinian T₀ space has a fixed point
if some point lies in the closure of its image singleton. -/
theorem fixed_of_specializes [h : ArtinianSpace X] [T0Space X] {f : X → X}
    (hf : Continuous f) {a : X} (ha : f a ⤳ a) : ∃ x, f x = x := by
  have : AlexandrovDiscrete X := ArtinianSpace.alexandrov
  let U (x : X) : Opens X := ⟨nhdsKer {x}, isOpen_nhdsKer⟩
  obtain ⟨_, ⟨x, hx, rfl⟩, hmin⟩ :=
    h.exists_minimal (U '' {x | f x ⤳ x}) ⟨_, a, ha, rfl⟩
  have hle : U (f x) ≤ U x := specializes_iff_nhdsKer_subset.mp hx
  have hrev : U x ≤ U (f x) := hmin ⟨f x, hx.map hf, rfl⟩ hle
  exact ⟨x, (hx.antisymm (specializes_iff_nhdsKer_subset.mpr hrev)).eq⟩

/-- The finite T₀ fixed-point theorem extends to compact coherent Artinian
T₀ spaces via finite retracts. -/
theorem fixedPointProperty [ArtinianSpace X] [T0Space X] [CompactSpace X] [CoherentSpace X]
    [h : RationallyAcyclicSpace X] : FixedPointProperty X := by
  obtain ⟨S, hs, -, e, -, he⟩ := finite_retraction (finite_empty (α := X))
  have : Finite S := hs
  have : RationallyAcyclicSpace S :=
    (CWComplexes.rationallyAcyclicSpace_iff_of_homotopyEquiv e).mp h
  refine ⟨fun f hf ↦ ?_⟩
  obtain ⟨y, hy⟩ := (FiniteT0.fixedPointProperty_of_rationallyAcyclicSpace S).out
    (fun y : S ↦ e (f y.val)) (e.continuous.comp (hf.comp continuous_subtypeVal))
  have hfy := he (f y.val)
  change e (f y.val) = y at hy
  rw [hy] at hfy
  exact fixed_of_specializes hf hfy

end TopologyByExample.ArtinianSpace
