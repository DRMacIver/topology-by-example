/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedGluing.Crossing
public import TopologyByExample.Theorems.ConnectedUpper.Unthinned

/-!
# Binary reflection on the entire remaining base

After removing any boundary marks from the unthinned upper seed, every
binary colouring of the remaining space still factors through the full
base. Restrict to the thin part with all boundary ports deleted, apply
the crossing argument there, and compare with the continuous section on
a dense family of generic fibres.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.ConnectedUpper

open Conj5ThinSeed ClopenTransversalSeed ConnectedGluing

namespace Plan

variable (p : Plan)

/-- The set removed from the thin seed when testing constancy on generic rays. -/
def deletion : Set Ambient := Prod.fst ⁻¹' p.E ∪ data.ports 0

lemma projected : (Prod.fst '' p.deletion).Countable := by
  rw [deletion, image_union]
  exact (p.countable.mono (image_preimage_subset _ _)).union
    ((countable_range _).image Prod.fst)

lemma survives : Survives data p.deletion := by
  intro n hn U hu hne
  obtain ⟨k, hk⟩ := (data.dense_coordinate n).exists_mem_open hu hne
  refine ⟨k, hk, ?_⟩
  rintro (h | ⟨j, he⟩)
  · exact p.spare _ h
  exact hn (congrArg Prod.fst (data.coordinate_injective (congrArg Prod.fst he))).symm

variable {A : Set p.Block}

/-- The marked points that survive play no role in the choice of section. -/
def avoid (ha : A ⊆ range p.mark) (x : p.Base) : ↥(Aᶜ) :=
  ⟨p.lift x, fun h ↦ p.lift_avoids x (ha h)⟩

/-- The thin seed with all marks and the prescribed generic fibres omitted
embeds into the unthinned seed with any subset of its marks deleted. -/
def trace (ha : A ⊆ range p.mark) (x : ↥(data.thin \ p.deletion)) : ↥(Aᶜ) := by
  let v : p.Block :=
    ⟨x.val, thin_subset_carrier x.property.1, fun h ↦ x.property.2 (.inl h)⟩
  refine ⟨v, fun h ↦ x.property.2 (.inr ?_)⟩
  have hv := ha h
  rw [p.marks_eq] at hv
  exact hv

lemma continuous_trace (ha : A ⊆ range p.mark) : Continuous (p.trace ha) :=
  (continuous_subtypeVal.subtype_mk _).subtype_mk _

variable (A)

/-- The remaining generic points are dense, both near the omitted boundary
row and throughout the upper domain. -/
lemma dense_after (ha : A ⊆ range p.mark) :
    Dense {x : ↥(Aᶜ) | x.val.val ∈ data.genericPoints p.deletion} := by
  let e : ↥(Aᶜ) → Ambient := fun x ↦ x.val.val
  have he : IsInducing e := IsInducing.subtypeVal.comp IsInducing.subtypeVal
  apply he.dense_iff.mpr
  intro x
  have hs : data.genericPoints p.deletion ⊆
      e '' {x : ↥(Aᶜ) | x.val.val ∈ data.genericPoints p.deletion} :=
    fun v hv ↦ ⟨p.trace ha ⟨v, data.genericPoints_subset hv⟩, hv, rfl⟩
  apply closure_mono hs
  obtain ⟨-, -, hupper, hthin⟩ := projected_density data p.projected
  rcases x.val.property.1 with hx | hx
  · exact hthin (.inl hx)
  exact hupper hx.2

variable {A}

/-- After any deletion of boundary marks the colours are still pulled back
from a continuous colouring of the whole horizontal base. -/
theorem factor (ha : A ⊆ range p.mark) (f : ↥(Aᶜ) → Bool) (hf : Continuous f) :
    ∃ g : p.Base → Bool, Continuous g ∧ f = g ∘ p.project ∘ Subtype.val := by
  let g := f ∘ p.avoid ha
  have hg : Continuous g := hf.comp (p.continuous_lift.subtype_mk _)
  refine ⟨g, hg, ?_⟩
  have hconst := ray_constant_of_countable_projection p.projected p.survives
    (hf.comp (p.continuous_trace ha))
  have he : EqOn f (g ∘ p.project ∘ Subtype.val)
      {x : ↥(Aᶜ) | x.val.val ∈ data.genericPoints p.deletion} := by
    intro x hx
    let b := p.project x.val
    have hb : (b.val, sectionHeight b.val) ∈ data.genericPoints p.deletion :=
      ⟨(section_mem_upper _).1, (section_mem_upper _).2, hx.2.2⟩
    exact hconst ⟨x.val.val, data.genericPoints_subset hx⟩
      ⟨_, data.genericPoints_subset hb⟩ hx.2.2 rfl
  exact funext fun x ↦ he.closure hf (hg.comp (p.continuous_project.comp continuous_subtypeVal))
    (p.dense_after A ha x)


/-- The marks of the unthinned seed form a clopen transversal. -/
theorem hits_marks {U : Set p.Block} (hu : IsClopen U) (hn : U.Nonempty) :
    (U ∩ range p.mark).Nonempty := by
  have hc := (continuous_boolIndicator_iff_isClopen U).mpr hu
  obtain ⟨g, hg, he⟩ := p.factor (empty_subset _) (U.boolIndicator ∘ Subtype.val)
    (hc.comp continuous_subtypeVal)
  have h (x : p.Block) : x ∈ U ↔ g (p.project x) = true := by
    have h' : U.boolIndicator x = g (p.project x) :=
      congrFun he ⟨x, notMem_empty _⟩
    rw [U.mem_iff_boolIndicator, h']
  obtain ⟨x, hx⟩ := hn
  obtain ⟨k, hk⟩ := p.dense_labels.exists_mem_open
    ((isOpen_discrete ({true} : Set Bool)).preimage hg) ⟨_, (h x).mp hx⟩
  exact ⟨p.mark k, (h _).mpr hk, mem_range_self _⟩

end Plan

/-- An unthinned totally disconnected Polish seed over Baire space. The
restriction of the projection to the marks is injective with dense image.
A continuous section misses every mark. Even after deleting arbitrary marks,
binary reflection holds over the entire base. -/
theorem exists_unthinned :
    ∃ (Z : Type) (_ : TopologicalSpace Z) (q : Z → (ℕ → ℕ))
      (j : (ℕ → ℕ) → Z) (m : ℕ → Z),
      PolishSpace Z ∧ TotallyDisconnectedSpace Z ∧ Continuous q ∧ Surjective q ∧
      Continuous j ∧ RightInverse j q ∧ Disjoint (range j) (range m) ∧
      IsClosed (range m) ∧ IsDiscrete (range m) ∧ Injective (q ∘ m) ∧ DenseRange (q ∘ m) ∧
      (∀ k, (q ⁻¹' {q (m k)}).Nontrivial) ∧
      ∀ A ⊆ range m, ∀ f : ↥(Aᶜ) → Bool, Continuous f →
        ∃ g : (ℕ → ℕ) → Bool, Continuous g ∧ f = g ∘ q ∘ Subtype.val := by
  obtain ⟨p⟩ := exists_plan
  obtain ⟨e⟩ := p.baire
  let q := e ∘ p.project
  let j := p.lift ∘ e.symm
  have hj : RightInverse j q := fun x ↦ e.apply_symm_apply x
  refine ⟨p.Block, inferInstance, q, j, p.mark, inferInstance, inferInstance,
    e.continuous.comp p.continuous_project, hj.surjective,
    p.continuous_lift.comp e.symm.continuous, hj, ?_, p.closed_marks, p.discrete_marks,
    e.injective.comp p.injective_labels, ?_, ?_, ?_⟩
  · rw [disjoint_left]
    rintro _ ⟨x, rfl⟩
    exact p.lift_avoids (e.symm x)
  · exact e.surjective.denseRange.comp p.dense_labels e.continuous
  · intro k
    have he : q ⁻¹' {q (p.mark k)} = p.project ⁻¹' {p.project (p.mark k)} := by
      ext x
      exact e.injective.eq_iff
    rw [he]
    exact p.mark_fibre_nontrivial k
  · intro A ha f hf
    obtain ⟨g, hg, he⟩ := p.factor ha f hf
    refine ⟨g ∘ e.symm, hg.comp e.symm.continuous, ?_⟩
    funext x
    rw [he]
    simp only [q, comp_apply, Homeomorph.symm_apply_apply]

end TopologyByExample.ConnectedUpper
