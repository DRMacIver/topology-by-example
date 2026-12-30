/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreCube.Pieces
public import TopologyByExample.Theorems.CountableDispersionSet
import TopologyByExample.Theorems.EmbeddingHeredity
import TopologyByExample.Theorems.PreconnectedPairs

/-!
# Countable dispersion for arbitrary row designs

Delete all the rows and the countable attachments. In addition to testing
the pieces separately one must retain a representative of each uncountable
attachment when testing the remainder of the base. This suffices because
collapse to those representatives extends continuously over the whole space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.CoreCube.Space

private theorem representative {X Y : Type} {f : X → Y} (hf : Injective f)
    {D : Set Y} (hd : D.Countable) :
    ∃ E : Set X, E.Subsingleton ∧ (Countable X ∨ E.Nonempty) ∧ f '' E ⊆ Dᶜ := by
  by_cases h : ∃ x, f x ∉ D
  · obtain ⟨x, hx⟩ := h
    refine ⟨{x}, subsingleton_singleton, Or.inr (singleton_nonempty _), ?_⟩
    rwa [image_singleton, singleton_subset_iff]
  have hu : (univ : Set X) ⊆ f ⁻¹' D := fun x _ ↦ by_contra fun hn ↦ h ⟨x, hn⟩
  exact ⟨∅, subsingleton_empty, Or.inl (countable_univ_iff.mp
    ((hd.preimage hf).mono hu)), by rw [image_empty]; exact empty_subset _⟩

private theorem collapse_piece {X : Type} [TopologicalSpace X] (h : HasCountableDispersionSet X)
    {E : Set X} (he : Countable X ∨ E.Nonempty) :
    ∃ (D : Set X) (f : X → X), D.Countable ∧ IsTotallyDisconnected Dᶜ ∧
      Continuous f ∧ MapsTo f Dᶜ E := by
  rcases he with hc | ⟨x, hx⟩
  · refine ⟨univ, id, to_countable _, ?_, continuous_id, fun _ h ↦ (h trivial).elim⟩
    rw [compl_univ]
    exact isTotallyDisconnected_empty
  obtain ⟨D, hd, ht⟩ := h.exists_set
  exact ⟨D, fun _ ↦ x, hd, ht, continuous_const, fun _ _ ↦ hx⟩

variable {A : Design} {S T : Type} [TopologicalSpace S] [TopologicalSpace T]

private def replacePieces (f : S → S) (g : T → T) : Space A S T → Space A S T
  | base b => base b
  | left s => left (f s)
  | right t => right (g t)
  | row r i => row r i

private theorem continuous_replace {f : S → S} {g : T → T} (hf : Continuous f)
    (hg : Continuous g) : Continuous (replacePieces (A := A) f g) := by
  refine continuous_def.mpr fun U hu ↦ open_iff.mpr ?_
  have h := open_iff.mp hu
  refine ⟨h.trace, h.first.preimage hf, h.second.preimage hg, ?_, h.lower, h.tails⟩
  intro x hx
  have hs := h.site (replacePieces f g x) hx
  cases x <;> exact hs

private theorem disconnected_of_image {f : S → S} {g : T → T}
    {K : Set (Space A S T)} (hp : IsPreconnected K)
    (hc : (replacePieces f g '' K).Subsingleton)
    {U : Set S} {V : Set T} (hu : IsTotallyDisconnected U) (hv : IsTotallyDisconnected V)
    (hl : ∀ s, left s ∈ K → s ∈ U) (hr : ∀ t, right t ∈ K → t ∈ V) :
    K.Subsingleton := by
  have he : ∀ x ∈ K, ∀ y ∈ K, replacePieces f g x = replacePieces f g y :=
    fun _ hx _ hy ↦ hc (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  intro x hx y hy
  cases x with
  | base b =>
    have h := he _ hx _ hy
    cases y <;> cases h
    rfl
  | row r i =>
    have h := he _ hx _ hy
    cases y <;> cases h
    rfl
  | left s =>
    refine (closed_left.isEmbedding.isTotallyDisconnected_image.mpr hu) K ?_ hp hx hy
    intro z hz
    have h := he _ hx _ hz
    cases z with
    | left w => exact ⟨w, hl _ hz, rfl⟩
    | _ => cases h
  | right t =>
    refine (closed_right.isEmbedding.isTotallyDisconnected_image.mpr hv) K ?_ hp hx hy
    intro z hz
    have h := he _ hx _ hz
    cases z with
    | right w => exact ⟨w, hr _ hz, rfl⟩
    | _ => cases h

/-- Countable dispersion is equivalent to dispersion in both attachments
and in the base with a representative retained for each uncountable attachment. -/
theorem hasCountableDispersionSet_iff :
    HasCountableDispersionSet (Space A S T) ↔
      HasCountableDispersionSet S ∧ HasCountableDispersionSet T ∧
      ∃ (D : Set A.B) (E : Set S) (F : Set T), D.Countable ∧ E.Subsingleton ∧ F.Subsingleton ∧
        (Countable S ∨ E.Nonempty) ∧ (Countable T ∨ F.Nonempty) ∧
        IsTotallyDisconnected ((base : A.B → Space A S T) '' Dᶜ ∪ left '' E ∪ right '' F) := by
  constructor
  · intro h
    obtain ⟨D, hd, ht⟩ := h.exists_set
    obtain ⟨E, he, hs, hl⟩ := representative closed_left.injective hd
    obtain ⟨F, hf, hv, hr⟩ := representative closed_right.injective hd
    refine ⟨hasCountableDispersionSet_of_injective closed_left.injective
      (continuous_left (A := A) (T := T)),
      hasCountableDispersionSet_of_injective closed_right.injective
        (continuous_right (A := A) (S := S)), base ⁻¹' D, E, F,
      hd.preimage embedding_base.injective, he, hf, hs, hv, ?_⟩
    intro K hk
    exact ht K (hk.trans (union_subset (union_subset (image_subset_iff.mpr Subset.rfl) hl) hr))
  rintro ⟨hs, ht, D, E, F, hd, _, _, he, hf, htest⟩
  obtain ⟨U, f, hU, hu, hfc, hfm⟩ := collapse_piece hs he
  obtain ⟨V, g, hV, hv, hgc, hgm⟩ := collapse_piece ht hf
  let rows : A.Index × Option ℕ → Space A S T := fun i ↦ row i.1 i.2
  refine ⟨⟨base '' D ∪ left '' U ∪ right '' V ∪ range rows,
    (((hd.image _).union (hU.image _)).union (hV.image _)).union (countable_range rows), ?_⟩⟩
  intro K hk hp
  have hl : ∀ s, left s ∈ K → s ∈ Uᶜ :=
    fun s hm hn ↦ hk hm (.inl (.inl (.inr ⟨s, hn, rfl⟩)))
  have hr : ∀ t, right t ∈ K → t ∈ Vᶜ :=
    fun t hm hn ↦ hk hm (.inl (.inr ⟨t, hn, rfl⟩))
  refine disconnected_of_image (f := f) (g := g) hp ?_ hu hv hl hr
  refine htest _ ?_ (hp.image _ (continuous_replace hfc hgc).continuousOn)
  rintro _ ⟨x, hx, rfl⟩
  cases x with
  | base b =>
    exact .inl (.inl ⟨b, fun hb ↦ hk hx (.inl (.inl (.inl ⟨b, hb, rfl⟩))), rfl⟩)
  | row r i => exact (hk hx (.inr ⟨(r, i), rfl⟩)).elim
  | left s => exact .inl (.inr ⟨f s, hfm (hl _ hx), rfl⟩)
  | right t => exact .inr ⟨g t, hgm (hr _ hx), rfl⟩

/-- Countable attachments may be deleted outright. -/
theorem hasCountableDispersionSet_iff_of_countable [Countable S] [Countable T] :
    HasCountableDispersionSet (Space A S T) ↔ HasCountableDispersionSet A.B := by
  constructor
  · intro h
    exact hasCountableDispersionSet_of_injective embedding_base.injective
      (continuous_base (S := S) (T := T))
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  refine hasCountableDispersionSet_iff.mpr ⟨inferInstance, inferInstance, D, ∅, ∅,
    hd, subsingleton_empty, subsingleton_empty, Or.inl inferInstance, Or.inl inferInstance, ?_⟩
  rw [image_empty, image_empty, union_empty, union_empty]
  exact embedding_base.isTotallyDisconnected_image.mpr ht

/-- An uncountable attachment forces every predecessor of its site
into the base part of any countable dispersion set. -/
theorem countable_predecessors [Uncountable S] (h : HasCountableDispersionSet (Space A S T)) :
    {b : A.B | b ⤳ A.p.val}.Countable := by
  obtain ⟨_, _, D, E, F, hd, _, _, he, _, ht⟩ := hasCountableDispersionSet_iff.mp h
  obtain ⟨s, hs⟩ := he.resolve_left (not_countable_iff.mpr inferInstance)
  refine hd.mono fun b hb ↦ ?_
  by_contra hn
  have hbs : (base b : Space A S T) ⤳ left s := base_specializes.mpr hb
  have hsub := ht _ (insert_subset (.inl (.inl ⟨b, hn, rfl⟩))
    (singleton_subset_iff.mpr (.inl (.inr ⟨s, hs, rfl⟩))))
    (isPreconnected_pair_iff.mpr (.inl hbs))
  cases hsub (mem_insert _ _) (mem_insert_of_mem _ rfl)

end TopologyByExample.CoreCube.Space
