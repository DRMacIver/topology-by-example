/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.Presentation.Results
import all TopologyByExample.Spaces.Presentation.Results
import TopologyByExample.Slices.FiniteT0.BundlePart05
import Mathlib.AlgebraicTopology.FundamentalGroupoid.InducedMaps
import Mathlib.Tactic.TypeStar

/-!
# Loops in a mapping cone

When the source is path connected, every loop based in the target can be
moved into the target. In a subdivision of the loop, replace excursions
into the open cone by paths in the overlap with the punctured cone.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

public section

open CategoryTheory Set Function

namespace TopologyByExample.Presentation.MapCone

variable {X : Type*} [TopologicalSpace X]

private def restrictPath {U : Set X} {a b : X} (ha : a ∈ U) (hb : b ∈ U)
    (p : Path a b) (hp : range p ⊆ U) : Path (⟨a, ha⟩ : U) ⟨b, hb⟩ where
  toFun t := ⟨p t, hp ⟨t, rfl⟩⟩
  continuous_toFun := p.continuous.subtype_mk _
  source' := Subtype.ext p.source
  target' := Subtype.ext p.target

private theorem detour {U V : Set X} [SimplyConnectedSpace (V : Set X)]
    (hc : IsPathConnected (U ∩ V)) {a b : X} (ha : a ∈ U) (hb : b ∈ U)
    (p : Path a b) (hp : range p ⊆ V) :
    ∃ q : Path a b, range q ⊆ U ∧ p.Homotopic q := by
  have h₁ : a ∈ V := hp ⟨0, p.source⟩
  have h₂ : b ∈ V := hp ⟨1, p.target⟩
  obtain ⟨q, hq⟩ := hc.joinedIn a ⟨ha, h₁⟩ b ⟨hb, h₂⟩
  refine ⟨q, range_subset_iff.mpr fun t ↦ (hq t).1, ?_⟩
  have hqV : range q ⊆ V := range_subset_iff.mpr fun t ↦ (hq t).2
  have h := SimplyConnectedSpace.paths_homotopic
    (restrictPath h₁ h₂ p hp) (restrictPath h₁ h₂ q hqV)
  exact h.map ⟨Subtype.val, continuous_subtypeVal⟩

/-- Adjoining a simply connected open set along a path-connected overlap
induces a surjection on fundamental groups at every old basepoint. -/
theorem cover_surjective {U V : Set X} (hu : IsOpen U) (hv : IsOpen V)
    (hc : U ∪ V = univ) [SimplyConnectedSpace (V : Set X)]
    (hi : IsPathConnected (U ∩ V)) (x : U) :
    Surjective (FundamentalGroup.map (⟨Subtype.val, continuous_subtypeVal⟩ : C(U, X)) x) := by
  let arrow {a b : X} (p : Path a b) :=
    FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p)
  -- A connector from U to a subdivision point stays in every chart containing it.
  let good {a b : X} (p : Path a b) :=
    (b ∈ U → range p ⊆ U) ∧ (b ∈ V → range p ⊆ V)
  have conn (b : X) : ∃ a ∈ U, ∃ p : Path a b, good p := by
    by_cases h : b ∈ U
    · exact ⟨b, h, .refl b, by simp [good, Path.refl_range]⟩
    have h' : b ∈ V := (show b ∈ U ∪ V by rw [hc]; trivial).resolve_left h
    obtain ⟨a, ha, ha'⟩ := hi.nonempty
    have hpc : IsPathConnected V := isPathConnected_iff_pathConnectedSpace.mpr inferInstance
    obtain ⟨p, hp⟩ := hpc.joinedIn a ha' b h'
    exact ⟨a, ha, p, fun h₁ ↦ (h h₁).elim, fun _ ↦ range_subset_iff.mpr hp⟩
  let P {y z : FundamentalGroupoid X} (f : y ⟶ z) :=
    ∀ {a b : X}, a ∈ U → b ∈ U → ∀ (p : Path a y.as) (q : Path b z.as), good p → good q →
      ∃ r : Path a b, range r ⊆ U ∧ arrow p ≫ f ≫ arrow q.symm = arrow r
  let cov : Bool → Set X := fun i ↦ if i then V else U
  have localPath (i : Bool) {a b : X} (γ : Path a b) (hγ : range γ ⊆ cov i) :
      P (arrow γ) := by
    intro c d hc' hd p q hp hq
    let r := p.trans (γ.trans q.symm)
    have hr : range r ⊆ cov i := by
      have ha : a ∈ cov i := hγ ⟨0, γ.source⟩
      have hb : b ∈ cov i := hγ ⟨1, γ.target⟩
      rw [Path.trans_range, Path.trans_range, Path.symm_range]
      cases i
      · exact union_subset (hp.1 ha) (union_subset hγ (hq.1 hb))
      · exact union_subset (hp.2 ha) (union_subset hγ (hq.2 hb))
    cases i
    · exact ⟨r, hr, rfl⟩
    · obtain ⟨s, hs, he⟩ := detour hi hc' hd r hr
      exact ⟨s, hs, Quotient.sound he⟩
  have ho : ∀ i, IsOpen (cov i) := by
    rintro (_ | _)
    · exact hu
    · exact hv
  have hcov : (⋃ i, cov i) = univ := by
    refine eq_univ_of_forall fun z ↦ mem_iUnion.mpr ?_
    have hz : z ∈ U ∪ V := by rw [hc]; trivial
    exact hz.elim (fun h ↦ ⟨false, h⟩) (fun h ↦ ⟨true, h⟩)
  have hall {y z : FundamentalGroupoid X} (f : y ⟶ z) : P f := by
    refine FinitePoset.fundamentalGroupoid_openCover_induction cov ho hcov
      (fun {_ _} g ↦ P g) ?_ ?_ localPath f
    · rintro ⟨a⟩ b c hb hc'
      have ha : a ∈ U ∪ V := by rw [hc]; trivial
      rcases ha with h | h
      · exact localPath false (.refl a) (by rw [Path.refl_range]; exact singleton_subset_iff.mpr h)
          hb hc'
      · exact localPath true (.refl a) (by rw [Path.refl_range]; exact singleton_subset_iff.mpr h)
          hb hc'
    · intro u v w g h hg hh a b ha hb p q hp hq
      obtain ⟨c, hc', s, hs⟩ := conn v.as
      obtain ⟨r, hr, er⟩ := hg ha hc' p s hp hs
      obtain ⟨t, ht, et⟩ := hh hc' hb s q hs hq
      refine ⟨r.trans t, by rw [Path.trans_range]; exact union_subset hr ht, ?_⟩
      have hcancel : arrow s.symm ≫ arrow s = 𝟙 v := Quotient.sound (Path.Homotopic.symm_trans s)
      change _ = arrow r ≫ arrow t
      rw [← er, ← et]
      simp only [Category.assoc]
      rw [← Category.assoc (arrow s.symm) (arrow s), hcancel,
        Category.id_comp]
  intro g
  have hg : good (Path.refl x.val) := by simp [good, Path.refl_range]
  obtain ⟨r, hr, e⟩ := hall g.asHom x.property x.property _ _ hg hg
  change 𝟙 _ ≫ g.asHom ≫ 𝟙 _ = arrow r at e
  rw [Category.id_comp, Category.comp_id] at e
  refine ⟨FundamentalGroup.fromPath (.mk (restrictPath x.property x.property r hr)), ?_⟩
  exact congrArg CategoryTheory.End.of e.symm

/-- Attaching the cone of a path-connected space creates no new loop generators. -/
theorem incl_surjective {A B : Type} [TopologicalSpace A] [TopologicalSpace B]
    [PathConnectedSpace A] (f : C(A, B)) (x : B) :
    Surjective (FundamentalGroup.map (⟨incl f, continuous_incl f⟩ : C(B, MapCone f)) x) := by
  have := contractible_upper f
  have hi := pathConnectedSpace_of_homotopyEquiv (interEquiv f)
  let e := (lowerEquiv f).symm
  have h₁ : Surjective (FundamentalGroup.map e.toFun x) := by
    intro g
    let E := FundamentalGroupoidFunctor.equivOfHomotopyEquiv e
    obtain ⟨a, ha⟩ := E.functor.map_surjective
      (show E.functor.obj ⟨x⟩ ⟶ E.functor.obj ⟨x⟩ from g.asHom)
    exact ⟨FundamentalGroup.fromArrow a, congrArg CategoryTheory.End.of ha⟩
  have h₂ := cover_surjective (isOpen_lower f) (isOpen_upper f) (cover f)
    (isPathConnected_iff_pathConnectedSpace.mpr hi) (e.toFun x)
  intro g
  obtain ⟨q, hq⟩ := h₂ g
  obtain ⟨r, rfl⟩ := h₁ q
  refine ⟨r, ?_⟩
  rcases r with ⟨r⟩
  induction r using Quotient.inductionOn with
  | h γ => exact hq

end TopologyByExample.Presentation.MapCone
