/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1

/-!
# ANR-compacta are absolute neighbourhood extensors for normal spaces

For an ANR-compactum `L` (in the sense of `QagtPartQ1.IsANRCompact`: a nonempty compact metrizable
space with the neighbourhood extension property for closed subsets of metrizable spaces) we prove:

* `exists_retractionData`: `L` embeds as a closed subset of the countable product `ℕ → ℝ`, and the
  embedding has a continuous left inverse defined on an open neighbourhood of its image;
* `exists_retraction_total`: the same left inverse, extended arbitrarily to a total function that
  is continuous on the open neighbourhood;
* `isOpen_segmentSet`: for an open set `O` of `ℕ → ℝ`, the pairs whose joining segment lies in `O`
  form an open set;
* `exists_tietze`: maps from closed subsets of normal spaces into `ℕ → ℝ` extend (Tietze);
* `exists_nhds_extension`: every continuous map from a closed subset of a normal space into `L`
  extends to an open neighbourhood.

This is the standard argument (Tietze's theorem in the cube followed by the neighbourhood
retraction), written in our own words. It is used for V. V. Fedorchuk's dimensions modulo
ANR-compacta (*Questions on dimensions modulo simplicial complexes. I. Finite-dimensional
spaces*, Questions Answers Gen. Topology 28 (2010) 1–25, and *III. Transfinite dimensions*,
same volume, 109–132).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.FedorchukDim

open TopologyByExample.OpenProblems.QagtPartQ1

/-- A compact metrizable space admits a continuous injection into `ℕ → ℝ`. -/
theorem exists_continuous_injective (L : Type) [TopologicalSpace L] [CompactSpace L]
    [MetrizableSpace L] : ∃ e : L → (ℕ → ℝ), Continuous e ∧ Function.Injective e := by
  let _ := metrizableSpaceMetric L
  obtain ⟨f, hf⟩ := exists_embedding_l_infty L
  refine ⟨fun l n => f l n, ?_, ?_⟩
  · exact continuous_pi fun n => (continuous_eval_const n).comp hf.continuous
  · intro a b hab
    apply hf.injective
    ext n
    exact congrFun hab n

/-- **Retraction data** for an ANR-compactum `L`: a continuous injection `e : L → (ℕ → ℝ)`, an
open set `O ⊇ range e` and a continuous `ρ : O → L` with `ρ (e l) = l`. -/
theorem exists_retractionData {L : Type} [TopologicalSpace L] (hL : IsANRCompact L) :
    ∃ e : L → (ℕ → ℝ), Continuous e ∧ Function.Injective e ∧
      ∃ O : Set (ℕ → ℝ), IsOpen O ∧ range e ⊆ O ∧
        ∃ ρ : O → L, Continuous ρ ∧ ∀ (l : L) (h : e l ∈ O), ρ ⟨e l, h⟩ = l := by
  obtain ⟨-, hc, hm, hext⟩ := hL
  obtain ⟨e, he, hinj⟩ := exists_continuous_injective L
  have hce : IsClosedEmbedding e := he.isClosedEmbedding hinj
  let φ := hce.isEmbedding.toHomeomorph
  obtain ⟨O, hO, hsub, ρ, hρ, hρe⟩ :=
    hext (ℕ → ℝ) inferInstance (range e) hce.isClosed_range φ.symm φ.symm.continuous
  refine ⟨e, he, hinj, O, hO, hsub, ρ, hρ, fun l h => ?_⟩
  rw [hρe (e l) (mem_range_self l) h]
  apply φ.injective
  rw [Homeomorph.apply_symm_apply]
  rfl

/-- The retraction of `exists_retractionData` as a total function `r : (ℕ → ℝ) → L`,
continuous on the open set `O ⊇ range e`, with `r (e l) = l`. -/
theorem exists_retraction_total {L : Type} [TopologicalSpace L] (hL : IsANRCompact L) :
    ∃ e : L → (ℕ → ℝ), Continuous e ∧
      ∃ O : Set (ℕ → ℝ), IsOpen O ∧ range e ⊆ O ∧
        ∃ r : (ℕ → ℝ) → L, ContinuousOn r O ∧ ∀ l : L, r (e l) = l := by
  classical
  obtain ⟨e, he, -, O, hO, hsub, ρ, hρ, hρe⟩ := exists_retractionData hL
  obtain ⟨l₀⟩ := hL.1
  let r : (ℕ → ℝ) → L := fun z => if hz : z ∈ O then ρ ⟨z, hz⟩ else l₀
  refine ⟨e, he, O, hO, hsub, r, ?_, fun l => ?_⟩
  · rw [continuousOn_iff_continuous_domRestrict]
    have : O.domRestrict r = ρ := by
      funext ⟨z, hz⟩
      change (if hz' : z ∈ O then ρ ⟨z, hz'⟩ else l₀) = ρ ⟨z, hz⟩
      rw [dite_eq_left_of_eq_true (eq_true hz)]
    rw [this]
    exact hρ
  · change (if hz : e l ∈ O then ρ ⟨e l, hz⟩ else l₀) = l
    rw [dite_eq_left_of_eq_true (eq_true (hsub (mem_range_self l)))]
    exact hρe l _

/-- **Segment lemma.** For an open set `O ⊆ ℕ → ℝ`, the set of pairs `(z, z')` such that every
point `(1 - s) • z + s • z'` with `s ∈ [0, 1]` lies in `O` is open. -/
theorem isOpen_segmentSet {O : Set (ℕ → ℝ)} (hO : IsOpen O) :
    IsOpen {p : (ℕ → ℝ) × (ℕ → ℝ) | ∀ s ∈ Icc (0 : ℝ) 1, (1 - s) • p.1 + s • p.2 ∈ O} := by
  rw [isOpen_iff_eventually]
  intro p hp
  refine isCompact_Icc.eventually_forall_of_forall_eventually fun s hs => ?_
  have hcont : Continuous fun q : ((ℕ → ℝ) × (ℕ → ℝ)) × ℝ => (1 - q.2) • q.1.1 + q.2 • q.1.2 := by
    fun_prop
  exact hcont.continuousAt.preimage_mem_nhds (hO.mem_nhds (hp s hs))

/-- The segment set contains the diagonal of `O`. -/
theorem mem_segmentSet_self {O : Set (ℕ → ℝ)} {z : ℕ → ℝ} (hz : z ∈ O) :
    ∀ s ∈ Icc (0 : ℝ) 1, (1 - s) • z + s • z ∈ O := by
  intro s _
  rwa [← add_smul, sub_add_cancel, one_smul]

/-- **Tietze extension into `ℕ → ℝ`.** A continuous map from a closed subset of a normal space into
`ℕ → ℝ` extends to a continuous map on the whole space. -/
theorem exists_tietze {X : Type} [TopologicalSpace X] [NormalSpace X] {A : Set X}
    (hA : IsClosed A) (φ : A → (ℕ → ℝ)) (hφ : Continuous φ) :
    ∃ q : X → (ℕ → ℝ), Continuous q ∧ ∀ a : A, q a = φ a := by
  obtain ⟨g, hg⟩ := ContinuousMap.exists_restrict_eq hA ⟨φ, hφ⟩
  refine ⟨g, g.continuous, fun a => ?_⟩
  exact DFunLike.congr_fun hg a

/-- **ANR-compacta are absolute neighbourhood extensors for normal spaces.** A continuous map from
a closed subset `A` of a normal space into an ANR-compactum extends continuously to an open
neighbourhood of `A`. -/
theorem exists_nhds_extension {L : Type} [TopologicalSpace L]
    (hL : TopologyByExample.OpenProblems.QagtPartQ1.IsANRCompact L)
    {X : Type} [TopologicalSpace X] [NormalSpace X] {A : Set X} (hA : IsClosed A)
    (f : A → L) (hf : Continuous f) :
    ∃ V : Set X, IsOpen V ∧ A ⊆ V ∧ ∃ h : V → L, Continuous h ∧
      ∀ (x : X) (hx : x ∈ A) (hv : x ∈ V), h ⟨x, hv⟩ = f ⟨x, hx⟩ := by
  obtain ⟨e, he, -, O, hO, hsub, ρ, hρ, hρe⟩ := exists_retractionData hL
  obtain ⟨q, hq, hqA⟩ := exists_tietze hA (e ∘ f) (he.comp hf)
  refine ⟨q ⁻¹' O, hO.preimage hq, fun x hx => ?_, fun x => ρ ⟨q x, x.property⟩, ?_, ?_⟩
  · have : q x = e (f ⟨x, hx⟩) := hqA ⟨x, hx⟩
    simp only [mem_preimage, this]
    exact hsub (mem_range_self _)
  · exact hρ.comp ((hq.comp continuous_subtypeVal).subtype_mk _)
  · intro x hx hv
    have : q x = e (f ⟨x, hx⟩) := hqA ⟨x, hx⟩
    have key : ∀ (z : ℕ → ℝ) (hz : z ∈ O), z = e (f ⟨x, hx⟩) → ρ ⟨z, hz⟩ = f ⟨x, hx⟩ := by
      rintro _ hz rfl
      exact hρe _ hz
    exact key _ _ this

end TopologyByExample.OpenProblems.Solutions.FedorchukDim
