/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaArity.Uniform
import TopologyByExample.Axioms.Bell

/-!
# Prescribed compatibility of products in the fourth gap

Use vertices as questions and allowed faces of size below the continuum
as answers. Every list of fewer than continuum many questions has a
common answer precisely when the set of asked vertices is allowed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Arity

open CardinalCharacteristics

open TopologyByExample.Alpha.Arity.Uniform (Rule Branch)

variable {V J : Type} {K : Set (Set V)}

private theorem enumerate_faces (h : pseudoIntersectionNumber = 𝔠) (hv : #V ≤ 𝔠)
    (h0 : ∅ ∈ K) :
    ∃ d : Branch → Set V, (∀ t, d t ∈ K) ∧ ∀ A ∈ K, #A < 𝔠 → ∃ t, d t = A := by
  let D := {A : Set V | A ∈ K ∧ #A < 𝔠}
  have hD : #D ≤ 𝔠 :=
    (mk_le_mk_of_subset (show D ⊆ {A | #A < 𝔠} from fun _ ha ↦ ha.2)).trans
      (Uniform.small_sets (SetTheory.martinsAxiomSigmaCentred_of_p_eq_c h) hv)
  have : Nonempty D := ⟨∅, h0, mk_le_aleph0.trans_lt aleph0_lt_continuum⟩
  obtain ⟨f, hf⟩ := Uniform.codes hD
  refine ⟨fun b ↦ (f b).val, fun b ↦ (f b).property.1, fun A ha hs ↦ ?_⟩
  obtain ⟨t, ht⟩ := hf ⟨A, ha, hs⟩
  exact ⟨t, congrArg Subtype.val ht⟩

private def rules (e : V ↪ Branch) (d : Branch → Set V) (T : Set V) : Rule :=
  fun b t ↦ ∀ v ∈ T, e v = b → v ∈ d t

private theorem compatible_rules (e : V ↪ Branch) (d : Branch → Set V)
    (hd : IsLowerSet K) (hk : ∀ t, d t ∈ K)
    (hs : ∀ A ∈ K, #A < 𝔠 → ∃ t, d t = A)
    (hj : #J < 𝔠) {S : J → Set V} (hS : ∀ j, (S j).Nonempty) :
    Uniform.Compatible (rules e d ∘ S) ↔ Compatible K S := by
  constructor
  · intro h f hf
    obtain ⟨t, ht⟩ := h (e ∘ f)
    exact hd (range_subset_iff.mpr fun j ↦ ht j _ (hf j) rfl) (hk t)
  intro h b
  have exists_vertex (j) : ∃ v ∈ S j, ∀ w ∈ S j, e w = b j → w = v := by
    by_cases he : ∃ w ∈ S j, e w = b j
    · obtain ⟨v, hv, hv'⟩ := he
      exact ⟨v, hv, fun _ _ hw ↦ e.injective (hw.trans hv'.symm)⟩
    exact ⟨_, (hS j).choose_spec, fun w hw he' ↦ (he ⟨w, hw, he'⟩).elim⟩
  choose f hf he using exists_vertex
  obtain ⟨t, ht⟩ := hs _ (h f hf) (mk_range_le.trans_lt hj)
  exact ⟨t, fun j v hv he' ↦ ht.symm ▸ (mem_range.mpr ⟨j, (he j v hv he').symm⟩)⟩

/-- Given a hereditary family K on at most continuum many vertices,
assign a space to every nonempty set of vertices. In arbitrary products
α₄ holds exactly when there are fewer than continuum many factors and
every choice of one vertex per factor gives a member of K. -/
theorem realize_family (h : pseudoIntersectionNumber = 𝔠) (hv : #V ≤ 𝔠)
    (h0 : ∅ ∈ K) (hd : IsLowerSet K) (hk : ∀ v, {v} ∈ K) :
    ∃ (X : Set V → Type) (_ : ∀ T, TopologicalSpace (X T)),
      (∀ T, T.Nonempty → Witness (X T)) ∧
        ∀ (J : Type) (S : J → Set V), (∀ j, (S j).Nonempty) →
          Outcome J (∀ j, X (S j)) (#J < 𝔠 ∧ Compatible K S) := by
  obtain ⟨e⟩ : #V ≤ #Branch := hv.trans_eq mk_set_nat.symm
  obtain ⟨d, ht, hs⟩ := enumerate_faces h hv h0
  obtain ⟨X, t, hw, hp⟩ := Uniform.realize_rules h
  refine ⟨X ∘ rules e d, fun T ↦ t _, fun T hT ↦ hw _ ?_, fun J S hS ↦ ?_⟩
  · have hcomp : Compatible K (fun _ : Unit ↦ T) := by
      intro f _
      exact hd (range_subset_iff.mpr fun i ↦
        show f i = f () from congrArg f (Subsingleton.elim i ())) (hk (f ()))
    have hc := (compatible_rules e d hd ht hs
      (mk_le_aleph0.trans_lt aleph0_lt_continuum) (fun _ ↦ hT)).mpr hcomp
    intro b
    obtain ⟨u, hu⟩ := hc fun _ ↦ b
    exact ⟨u, hu ()⟩
  exact (hp J (rules e d ∘ S)).congr
    (and_congr_right fun hj ↦ compatible_rules e d hd ht hs hj hS)

/-- For singleton sets of vertices compatibility is membership of the range. -/
theorem compatible_singletons (K : Set (Set V)) (f : J → V) :
    Compatible K (fun j ↦ {f j}) ↔ range f ∈ K := by
  refine ⟨fun h ↦ h f fun _ ↦ rfl, fun h g hg ↦ ?_⟩
  exact (show f = g from funext fun j ↦ (mem_singleton_iff.mp (hg j)).symm) ▸ h

/-- Realize every hereditary family on at most continuum many vertices,
including all finite simplicial complexes. Below the continuum α₄ of
a mixed product depends only on the set of vertices used. Each factor
has α₄ in every power below the continuum. -/
theorem realize_vertices (h : pseudoIntersectionNumber = 𝔠) (hv : #V ≤ 𝔠)
    (h0 : ∅ ∈ K) (hd : IsLowerSet K) (hk : ∀ v, {v} ∈ K) :
    ∃ (X : V → Type) (_ : ∀ v, TopologicalSpace (X v)),
      (∀ v, Witness (X v) ∧ ∀ J : Type, Outcome J (J → X v) (#J < 𝔠)) ∧
        ∀ (J : Type) (f : J → V), Outcome J (∀ j, X (f j)) (#J < 𝔠 ∧ range f ∈ K) := by
  obtain ⟨X, t, hw, hp⟩ := realize_family h hv h0 hd hk
  refine ⟨fun v ↦ X {v}, fun v ↦ t {v}, fun v ↦ ⟨hw _ (singleton_nonempty v), ?_⟩, ?_⟩
  · intro J
    exact (hp J (fun _ ↦ {v}) (fun _ ↦ singleton_nonempty v)).congr
      (and_iff_left fun _ hf ↦ hd (range_subset_iff.mpr hf) (hk v))
  intro J f
  exact (hp J (fun j ↦ {f j}) (fun _ ↦ singleton_nonempty _)).congr
    (and_congr_right' (compatible_singletons K f))

end TopologyByExample.Alpha.Arity
