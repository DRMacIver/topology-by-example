/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableActionsReflection
public import TopologyByExample.Theorems.InseparablePoint
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallClasses

/-!
# Homeomorphism groups of products with a rigid factor

Suppose X is rigid and every continuous map from X to Y is constant.
Every homeomorphism of the product acts on the second factor alone.
Extension by the identity therefore identifies the homeomorphism groups
with their compact-open topologies. This also controls the orbits.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups.ProductAction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every continuous map from a connected Alexandrov space to a T₁ space
is constant. The point fibres are clopen by arbitrary unions of closed sets. -/
theorem constant_of_alexandrov [AlexandrovDiscrete X] [PreconnectedSpace X] [T1Space Y]
    {f : X → Y} (hf : Continuous f) (x y : X) : f x = f y := by
  have hc : IsClopen (f ⁻¹' {f x}) := by
    refine ⟨isClosed_singleton.preimage hf, isClosed_compl_iff.mp ?_⟩
    have he : (f ⁻¹' {f x})ᶜ = ⋃ z : Y, ⋃ _ : z ≠ f x, f ⁻¹' {z} := by
      ext a
      simp
    rw [he]
    exact isClosed_iUnion₂ fun _ _ ↦ isClosed_singleton.preimage hf
  exact Eq.symm (show f y = f x from
    (show y ∈ f ⁻¹' {f x} by rw [hc.eq_univ ⟨x, rfl⟩]; trivial))

/-- Every continuous map from a hereditarily connected space to a T₁ space
is constant since every pair in the domain is comparable. -/
theorem constant_of_hereditary [HereditarilyConnectedSpace X] [T1Space Y]
    {f : X → Y} (hf : Continuous f) (x y : X) : f x = f y := by
  rcases HereditarilyConnectedSpace.specializes_or_specializes x y with h | h
  · exact specializes_iff_eq.mp (h.map hf)
  · exact (specializes_iff_eq.mp (h.map hf)).symm

private abbrev OnlySecond (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] :=
  ∀ e : X × Y ≃ₜ X × Y, ∃ g : Y ≃ₜ Y, (Homeomorph.refl X).prodCongr g = e

private theorem onlySecond [Nonempty X] [RigidSpace X]
    (hc : ∀ {f : X → Y}, Continuous f → ∀ x y, f x = f y) : OnlySecond X Y := by
  obtain ⟨a⟩ := ‹Nonempty X›
  have hs (h : X × Y ≃ₜ X × Y) (x z : X) (y : Y) : (h (x, y)).2 = (h (z, y)).2 :=
    hc (continuous_snd.comp (h.continuous.comp (continuous_id.prodMk continuous_const))) x z
  intro e
  let g : Y ≃ₜ Y :=
    { toFun := fun y ↦ (e (a, y)).2
      invFun := fun y ↦ (e.symm (a, y)).2
      left_inv := fun y ↦ by
        dsimp only
        rw [hs e.symm a (e (a, y)).1, Prod.mk.eta, e.symm_apply_apply]
      right_inv := fun y ↦ by
        dsimp only
        rw [hs e a (e.symm (a, y)).1, Prod.mk.eta, e.apply_symm_apply]
      continuous_toFun :=
        continuous_snd.comp (e.continuous.comp (continuous_const.prodMk continuous_id))
      continuous_invFun :=
        continuous_snd.comp (e.symm.continuous.comp (continuous_const.prodMk continuous_id)) }
  refine ⟨g, Homeomorph.ext ?_⟩
  rintro ⟨x, y⟩
  let u : X ≃ₜ X :=
    { toFun := fun z ↦ (e (z, y)).1
      invFun := fun z ↦ (e.symm (z, g y)).1
      left_inv := fun z ↦ by
        change (e.symm ((e (z, y)).1, (e (a, y)).2)).1 = z
        rw [hs e a z, Prod.mk.eta, e.symm_apply_apply]
      right_inv := fun z ↦ by
        have h : (e.symm (z, g y)).2 = y :=
          (hs e.symm z a _).trans (g.symm_apply_apply y)
        dsimp only
        nth_rw 2 [← h]
        rw [Prod.mk.eta, e.apply_symm_apply]
      continuous_toFun :=
        continuous_fst.comp (e.continuous.comp (continuous_id.prodMk continuous_const))
      continuous_invFun :=
        continuous_fst.comp (e.symm.continuous.comp (continuous_id.prodMk continuous_const)) }
  exact Prod.ext (congrArg (fun k : X ≃ₜ X ↦ k x) (RigidSpace.out u).symm) (hs e a x y)

private theorem cog [Nonempty X] (h : OnlySecond X Y) (hy : CompactOpenHomeoGroup Y) :
    CompactOpenHomeoGroup (X × Y) := by
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
  choose f he using h
  have hf : Continuous f := by
    apply continuous_restrict (X := X)
    exact continuous_id.congr (fun e ↦ (he e).symm)
  have hc := continuous_extend X Y
  constructor
  · refine (hc.comp (hy.continuous_comp.comp (hf.prodMap hf))).congr ?_
    rintro ⟨u, v⟩
    exact congrArg₂ Homeomorph.trans (he u) (he v)
  · exact (hc.comp (hy.continuous_symm.comp hf)).congr fun u ↦
      congrArg Homeomorph.symm (he u)

private theorem finite_first [Nonempty Y] (h : OnlySecond X Y)
    (ho : FinitelyManyOrbitsSpace (X × Y)) :
    Finite X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  obtain ⟨s, hs, hm⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp ho
  apply finite_univ_iff.mp
  refine (hs.image Prod.fst).subset (fun x _ ↦ ?_)
  obtain ⟨z, hz, e, he⟩ := hm (x, y)
  obtain ⟨g, rfl⟩ := h e
  exact ⟨z, hz, congrArg Prod.fst he⟩

private theorem finite_second [Nonempty X] (h : OnlySecond X Y)
    (ho : FinitelyManyOrbitsSpace (X × Y)) : FinitelyManyOrbitsSpace Y := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨s, hs, hm⟩ := finitelyManyOrbitsSpace_iff_exists_finite_set.mp ho
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr ⟨_, hs.image Prod.snd, fun y ↦ ?_⟩
  obtain ⟨z, hz, e, he⟩ := hm (x, y)
  obtain ⟨g, rfl⟩ := h e
  exact ⟨z.2, mem_image_of_mem _ hz, g, congrArg Prod.snd he⟩

private theorem discrete_first [Nonempty Y] (h : OnlySecond X Y) (ho : OpenOrbitsSpace (X × Y)) :
    DiscreteTopology X := by
  obtain ⟨y⟩ := ‹Nonempty Y›
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  let i : X → X × Y := fun z ↦ (z, y)
  have hc : Continuous i := continuous_id.prodMk continuous_const
  have he : {x} = i ⁻¹' {p : X × Y | ∃ e : X × Y ≃ₜ X × Y, e (x, y) = p} := by
    ext z
    constructor
    · rintro rfl
      exact ⟨Homeomorph.refl _, rfl⟩
    · rintro ⟨e, he⟩
      obtain ⟨g, rfl⟩ := h e
      exact (congrArg Prod.fst he).symm
  rw [he]
  exact (ho.out _).preimage hc

private theorem cdh_first [Nonempty Y] (h : OnlySecond X Y) (hs : SeparableSpace Y)
    (hc : CountableDenseHomogeneousSpace (X × Y)) : CountableDenseHomogeneousSpace X := by
  obtain ⟨D, hd, hdense⟩ := exists_countable_dense Y
  obtain ⟨y, hy⟩ := hdense.nonempty
  refine ⟨fun A B ha hda hb hdb ↦ ?_⟩
  obtain ⟨e, he⟩ := hc.out _ _ (ha.prod hd) (hda.prod hdense)
    (hb.prod hd) (hdb.prod hdense)
  obtain ⟨g, rfl⟩ := h e
  refine ⟨Homeomorph.refl _, Set.ext fun x ↦ ?_⟩
  constructor
  · rintro ⟨u, hu, rfl⟩
    have hm : ((Homeomorph.refl X).prodCongr g) (u, y) ∈ B ×ˢ D :=
      he ▸ mem_image_of_mem _ (show (u, y) ∈ A ×ˢ D from ⟨hu, hy⟩)
    exact hm.1
  · intro hx
    obtain ⟨p, hp, heq⟩ := show (x, y) ∈ ((Homeomorph.refl X).prodCongr g) '' (A ×ˢ D) by
      rw [he]
      exact ⟨hx, hy⟩
    exact ⟨p.1, hp.1, congrArg Prod.fst heq⟩

/-- Common transfer statements when every product homeomorphism acts only
on the second factor. The parameter R prefixes the assumptions on the factors. -/
abbrev Laws (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] (R : Prop → Prop) : Prop :=
  R (RigidSpace Y → RigidSpace (X × Y)) ∧
  R (FiniteHomeomorphismGroup Y → FiniteHomeomorphismGroup (X × Y)) ∧
  R (CountableHomeomorphismGroup Y → CountableHomeomorphismGroup (X × Y)) ∧
  R (AbelianHomeomorphismGroup Y → AbelianHomeomorphismGroup (X × Y)) ∧
  R (TorsionHomeomorphismGroup Y → TorsionHomeomorphismGroup (X × Y)) ∧
  R (CompactOpenHomeoGroup Y → CompactOpenHomeoGroup (X × Y)) ∧
  R (HomeomorphismFixedPointProperty Y → HomeomorphismFixedPointProperty (X × Y)) ∧
  R (FinitelyManyOrbitsSpace (X × Y) → Finite X) ∧
  R (FinitelyManyOrbitsSpace (X × Y) → FinitelyManyOrbitsSpace Y) ∧
  R (OpenOrbitsSpace (X × Y) → DiscreteTopology X) ∧
  R (SeparableSpace Y → CountableDenseHomogeneousSpace (X × Y) → CountableDenseHomogeneousSpace X)

variable [Nonempty X] [Nonempty Y]

private theorem transfer (R : Prop → Prop) (hr : ∀ P, (OnlySecond X Y → P) → R P) :
    Laws X Y R := by
  refine ⟨hr _ ?_, hr _ ?_, hr _ ?_, hr _ ?_, hr _ ?_, hr _ cog, hr _ ?_,
    hr _ finite_first, hr _ finite_second, hr _ discrete_first, hr _ cdh_first⟩
  · intro h hy
    refine ⟨fun e ↦ ?_⟩
    obtain ⟨f, rfl⟩ := h e
    rw [hy.out f]
    rfl
  · intro h hy
    have := hy.out
    exact ⟨Finite.of_surjective _ h⟩
  · intro h hy
    have := hy.out
    exact ⟨Function.Surjective.countable h⟩
  · intro h hy
    refine ⟨fun u v ↦ ?_⟩
    obtain ⟨f, rfl⟩ := h u
    obtain ⟨g, rfl⟩ := h v
    exact congrArg (Homeomorph.prodCongr (Homeomorph.refl X)) (hy.out f g)
  · intro h hy
    refine ⟨fun e ↦ ?_⟩
    obtain ⟨f, rfl⟩ := h e
    obtain ⟨n, hn, hi⟩ := hy.out f
    let F := (Homeomorph.refl X).prodCongr f
    have hf : Function.Semiconj Prod.fst F id := fun _ ↦ rfl
    have hg : Function.Semiconj Prod.snd F f := fun _ ↦ rfl
    refine ⟨n, hn, funext fun z ↦ Prod.ext ?_ ?_⟩
    · rw [hf.iterate_right, Function.iterate_id]
      rfl
    · rw [hg.iterate_right, hi]
      rfl
  · intro h hy
    refine ⟨fun e ↦ ?_⟩
    obtain ⟨f, rfl⟩ := h e
    obtain ⟨y, hy⟩ := hy.out f
    exact ⟨(Classical.arbitrary X, y), Prod.ext rfl hy⟩

/-- Rigidity of a connected Alexandrov first factor gives all transfers
against a T₁ second factor. -/
theorem alexandrov : Laws X Y
    (fun P ↦ RigidSpace X → PreconnectedSpace X → AlexandrovDiscrete X → T1Space Y → P) :=
  transfer _ fun _ h _ _ _ _ ↦ h (onlySecond fun hf ↦ constant_of_alexandrov hf)

/-- Rigidity of a hereditarily connected first factor gives all transfers
against a T₁ second factor. -/
theorem hereditary : Laws X Y
    (fun P ↦ RigidSpace X → HereditarilyConnectedSpace X → T1Space Y → P) :=
  transfer _ fun _ h _ _ _ ↦ h (onlySecond fun hf ↦ constant_of_hereditary hf)

/-- Rigidity of a first factor having a point inseparable from every point
gives all transfers against a Hausdorff second factor. -/
theorem inseparable [HasInseparablePoint X] : Laws X Y
    (fun P ↦ RigidSpace X → T2Space Y → P) :=
  transfer _ fun _ h _ _ ↦ h (onlySecond fun hf ↦ HasInseparablePoint.constant hf)

end TopologyByExample.HomeoGroups.ProductAction
