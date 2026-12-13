/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactBiconnectedObstructions
public import TopologyByExample.Theorems.OrderTopologyIllustrations
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Spaces.KTopology
public import TopologyByExample.Spaces.RealExtensions

/-!
# Cut points

We use preconnectedness throughout, so a one-point space has no cut point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample

/-- A connected space with a point whose removal disconnects it. -/
class HasCutPoint (X : Type*) [TopologicalSpace X] : Prop extends PreconnectedSpace X where
  /-- Removing this point disconnects the space. -/
  exists_point : ∃ p : X, ¬IsPreconnected ({p}ᶜ : Set X)

/-- A nonempty connected space in which every point is a cut point. -/
class CutPointSpace (X : Type*) [TopologicalSpace X] : Prop extends ConnectedSpace X where
  /-- Removing any point disconnects the space. -/
  cut : ∀ p : X, ¬IsPreconnected ({p}ᶜ : Set X)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private theorem cut_map (e : X ≃ₜ Y) {p : X} (hp : ¬IsPreconnected ({p}ᶜ : Set X)) :
    ¬IsPreconnected ({e p}ᶜ : Set Y) := by
  intro h
  apply hp
  have he : e ⁻¹' {e p} = {p} := by ext; simp
  simpa only [preimage_compl, he] using e.isPreconnected_preimage.mpr h

private theorem hasCutPoint_map (e : X ≃ₜ Y) [HasCutPoint X] : HasCutPoint Y where
  toPreconnectedSpace := (Homeomorph.preconnectedSpace_iff e).mp inferInstance
  exists_point := by
    obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
    exact ⟨e p, cut_map e hp⟩

/-- Having a cut point is invariant under homeomorphisms. -/
theorem Homeomorph.hasCutPoint_iff (e : X ≃ₜ Y) : HasCutPoint X ↔ HasCutPoint Y :=
  ⟨fun _ ↦ hasCutPoint_map e, fun _ ↦ hasCutPoint_map e.symm⟩

private theorem cutPointSpace_map (e : X ≃ₜ Y) [CutPointSpace X] : CutPointSpace Y where
  toConnectedSpace := { (Homeomorph.preconnectedSpace_iff e).mp inferInstance with
    toNonempty := Nonempty.map e inferInstance }
  cut y := by
    obtain ⟨x, rfl⟩ := e.surjective y
    exact cut_map e (CutPointSpace.cut x)

/-- Being a cut-point space is invariant under homeomorphisms. -/
theorem Homeomorph.cutPointSpace_iff (e : X ≃ₜ Y) : CutPointSpace X ↔ CutPointSpace Y :=
  ⟨fun _ ↦ cutPointSpace_map e, fun _ ↦ cutPointSpace_map e.symm⟩

/-- A cut-point space has a cut point by nonemptiness. -/
theorem CutPointSpace.hasCutPoint [CutPointSpace X] : HasCutPoint X where
  exists_point := ‹CutPointSpace X›.toConnectedSpace.toNonempty.elim fun x ↦ ⟨x, cut x⟩

/-- A homeomorphism carrying a cut point to an arbitrary point shows it too is a cut point. -/
theorem HasCutPoint.cutPointSpace [HasCutPoint X] [HomogeneousSpace X] : CutPointSpace X where
  toConnectedSpace := { ‹HasCutPoint X›.toPreconnectedSpace with
    toNonempty := HasCutPoint.exists_point.elim fun p _ ↦ ⟨p⟩ }
  cut y := by
    obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
    obtain ⟨f, rfl⟩ := HomogeneousSpace.out p y
    exact cut_map f hp

/-- Hereditary connectedness rules out a disconnected puncture. -/
theorem HereditarilyConnectedSpace.not_hasCutPoint [HereditarilyConnectedSpace X] :
    ¬HasCutPoint X := by
  intro h
  obtain ⟨p, hp⟩ := h.exists_point
  exact hp (isPreconnected _)

/-- Every biconnected space with a cut point has a dispersion point. -/
theorem BiconnectedSpace.hasDispersionPoint_of_hasCutPoint [BiconnectedSpace X]
    [HasCutPoint X] : HasDispersionPoint X := by
  obtain ⟨p, hp⟩ := HasCutPoint.exists_point (X := X)
  by_contra h
  exact hp (isPreconnected_compl_singleton_of_biconnected_not_dispersion h p)

/-- A nontrivial connected ordered space has a point strictly between two others. -/
theorem hasCutPoint_of_linearlyOrderable [PreconnectedSpace X] (hne : ¬Subsingleton X)
    (h : ∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) : HasCutPoint X := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hne
  obtain ⟨o, ho⟩ := h
  have : DenselyOrdered X := denselyOrdered_of_preconnectedSpace
  obtain ⟨a, b, hab⟩ := exists_pair_lt X
  obtain ⟨p, hap, hpb⟩ := exists_between hab
  exact ⟨p, BookOrderTopology.not_isPreconnected_punctured hap hpb⟩

/-- A connected refinement of the usual real line is a cut-point space. -/
theorem cutPointSpace_of_continuous_equiv_real [PreconnectedSpace X] (e : X ≃ ℝ)
    (he : Continuous e) : CutPointSpace X where
  toConnectedSpace := { ‹PreconnectedSpace X› with toNonempty := ⟨e.symm 0⟩ }
  cut p hp := by
    have h := hp.image e he.continuousOn
    rw [e.image_eq_preimage_symm] at h
    have h' : IsPreconnected ({e p}ᶜ : Set ℝ) := by
      have he' : e.symm ⁻¹' {p} = {e p} := by ext; simp [e.symm_apply_eq]
      simpa only [preimage_compl, he'] using h
    exact BookOrderTopology.not_isPreconnected_punctured (sub_one_lt (e p))
      (lt_add_one (e p)) h'

/-- The usual real line is a cut-point space. -/
theorem real_cutPointSpace : CutPointSpace ℝ :=
  cutPointSpace_of_continuous_equiv_real (Equiv.refl ℝ) continuous_id

/-- Every point cuts the K-topology. -/
theorem KTopology.cutPointSpace : CutPointSpace KTopology :=
  @cutPointSpace_of_continuous_equiv_real _ _ KTopology.preconnectedSpace
    KTopology.toReal KTopology.continuous_toReal

/-- Every point cuts a connected indiscrete extension of the real line. -/
theorem IndiscreteExtension.cutPointSpace {D : Set ℝ} [PreconnectedSpace (IndiscreteExtension D)] :
    CutPointSpace (IndiscreteExtension D) :=
  cutPointSpace_of_continuous_equiv_real IndiscreteExtension.toReal
    IndiscreteExtension.continuous_toReal

/-- Every point cuts a connected pointed extension of the real line. -/
theorem PointedExtension.cutPointSpace {D : Set ℝ} [PreconnectedSpace (PointedExtension D)] :
    CutPointSpace (PointedExtension D) :=
  cutPointSpace_of_continuous_equiv_real PointedExtension.toReal PointedExtension.continuous_toReal

end TopologyByExample
