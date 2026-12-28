/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
public import TopologyByExample.Theorems.CountableSpread
import TopologyByExample.Cardinals.StandardQualitative

/-!
# Compact Sokolov spaces

A Tychonoff space `X` is a Sokolov space if for every sequence of closed sets `F n ⊆ X ^ (n + 1)`
there is a continuous map `f : X → X` whose image has a countable network and whose powers map
each `F n` into itself. We prove that in a compact Sokolov space

* the closure of every countable set is second countable, and
* every point of the closure of a set is in the closure of a countable subset.

For the second statement, a compact space which is not countably tight has a free sequence
`(x_α)` of length `ω₁`. Let `T` be the closure of its range and `A_α ⊆ T` the closure of the tail
from `α` on, a decreasing sequence of relatively clopen sets with nonempty intersection. A map `f`
as in the definition preserving `T`, the intersection of all `A_α`, the complement of `A_1` and the
relation "for all `α`, if `t ∈ A_(α+1)` then `s ∈ A_α`" does not exist: the sets `A_α` have only
countably many different traces on the image of `f`, and the relation is used to climb over the
last change.

These are known properties of Sokolov spaces, studied by G. A. Sokolov and V. V. Tkachuk.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Topology Order

namespace TopologyByExample.OpenProblems.Resolved.SokolovCompact

open CompactHausdorff QagtPartQ2

variable {X : Type} [TopologicalSpace X]

/-- The definition of a Sokolov space applied to closed relations. -/
theorem exists_map (hS : IsSokolovSpace X) (D : ℕ → Set (X × X)) (hD : ∀ n, IsClosed (D n)) :
    ∃ f : X → X, Continuous f ∧ HasCountableNetwork (range f) ∧
      ∀ n, ∀ p ∈ D n, (f p.1, f p.2) ∈ D n := by
  obtain ⟨f, hf, hnet, hF⟩ := hS.2
    (fun n ↦ {p | ∀ m, n = m + 1 → (p 0, p (Fin.last n)) ∈ D m}) (fun n ↦ by
      have h (m : ℕ) :
          IsClosed {p : Fin (n + 1) → X | n = m + 1 → (p 0, p (Fin.last n)) ∈ D m} := by
        by_cases hn : n = m + 1
        · simp only [hn, true_implies]
          exact (hD m).preimage (by fun_prop)
        · simp [hn]
      simpa only [ofPred_forall] using isClosed_iInter h)
  refine ⟨f, hf, hnet, fun n p hp ↦ ?_⟩
  have h := hF (n + 1) (fun i ↦ if i = 0 then p.1 else p.2) (fun m hm ↦ by
    obtain rfl : n = m := by omega
    simpa [Fin.last_eq_zero_iff] using hp) n rfl
  simpa [Fin.last_eq_zero_iff] using h

/-- In a compact Sokolov space the closure of a countable set is second countable. -/
theorem secondCountable_closure [CompactSpace X] [T2Space X] (hS : IsSokolovSpace X) {D : Set X}
    (hD : D.Countable) : SecondCountableTopology (closure D) := by
  rcases D.eq_empty_or_nonempty with rfl | hne
  · rw [closure_empty]
    infer_instance
  obtain ⟨d, rfl⟩ := hD.exists_eq_range hne
  obtain ⟨f, hf, hnet, hfix⟩ := exists_map hS (fun n ↦ {(d n, d n)}) fun n ↦ isClosed_singleton
  have hd : closure (range d) ⊆ {x | f x = x} := by
    refine closure_minimal ?_ (isClosed_eq hf continuous_id)
    rintro _ ⟨n, rfl⟩
    exact (Prod.ext_iff.1 (hfix n (d n, d n) rfl)).1
  obtain ⟨N, hN, hnet⟩ := hnet
  have : CountableNetwork (closure (range d)) := by
    refine ⟨(fun A : Set (range f) ↦ {x : closure (range d) | ∃ h : (x : X) ∈ range f, ⟨x, h⟩ ∈ A})
      '' N, hN.image _, ?_⟩
    intro x U hU hx
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
    obtain ⟨A, hA, hxA, hAV⟩ := hnet (Subtype.val ⁻¹' V) (hV.preimage continuous_subtypeVal)
      ⟨x, x, hd x.property⟩ hx
    exact ⟨_, mem_image_of_mem _ hA, ⟨⟨x, hd x.property⟩, hxA⟩, fun y ⟨h, hy⟩ ↦ hAV hy⟩
  have : CompactSpace (closure (range d)) := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
  exact Cardinals.Standard.secondCountable_of_compact

/-- A cluster point of a sequence indexed by a nonempty initial part of a linear order. -/
theorem exists_cluster [CompactSpace X] {ι : Type} [LinearOrder ι] (x : ι → X) {J : Set ι}
    (hJ : J.Nonempty) : ∃ c, ∀ β ∈ J, c ∈ closure (x '' (Ici β ∩ J)) := by
  have := hJ.to_subtype
  obtain ⟨c, hc⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
    (fun β : J ↦ closure (x '' (Ici (β : ι) ∩ J))) (by
      intro a b
      rcases le_total a b with h | h
      · exact ⟨b, closure_mono (image_mono (inter_subset_inter_left _ (Ici_subset_Ici.2 h))),
          Subset.rfl⟩
      · exact ⟨a, Subset.rfl,
          closure_mono (image_mono (inter_subset_inter_left _ (Ici_subset_Ici.2 h)))⟩)
    (fun β ↦ Set.Nonempty.closure ⟨x β, β, ⟨self_mem_Ici, β.property⟩, rfl⟩)
    (fun β ↦ isClosed_closure.isCompact) fun β ↦ isClosed_closure
  exact ⟨c, fun β hβ ↦ mem_iInter.1 hc ⟨β, hβ⟩⟩

/-- A decreasing `ω₁`-sequence of closed sets has a last change on a set with a countable
network. -/
theorem exists_last_change {f : X → X} (hnet : HasCountableNetwork (range f)) {A : OmegaOne → Set X}
    (hA : ∀ α, IsClosed (A α)) (hmono : Antitone A) :
    ∃ δ, ∀ y ∈ range f, y ∈ A δ → ∀ α, y ∈ A α := by
  classical
  obtain ⟨N, hN, hnet⟩ := hnet
  have hex (M : Set (range f)) : ∃ α, (∃ β, ∀ y ∈ M, (y : X) ∉ A β) → ∀ y ∈ M, (y : X) ∉ A α := by
    by_cases h : ∃ β, ∀ y ∈ M, (y : X) ∉ A β
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    · exact ⟨⊥, fun h' ↦ (h h').elim⟩
  choose g hg using hex
  obtain ⟨δ, hδ⟩ := OmegaOne.bddAbove_of_countable (hN.image g)
  refine ⟨δ, fun y hy hyδ α ↦ ?_⟩
  by_contra hn
  obtain ⟨M, hM, hyM, hMA⟩ := hnet (Subtype.val ⁻¹' (A α)ᶜ)
    ((hA α).isOpen_compl.preimage continuous_subtypeVal) ⟨y, hy⟩ hn
  exact hg M ⟨α, fun z hz ↦ hMA hz⟩ ⟨y, hy⟩ hyM (hmono (hδ (mem_image_of_mem g hM)) hyδ)

/-- Compact Sokolov spaces are countably tight. -/
theorem countablyTightSpace [CompactSpace X] [T2Space X] (hS : IsSokolovSpace X) :
    CountablyTightSpace X := by
  by_contra hnt
  obtain ⟨x, hx⟩ := compact_t2_not_countablyTight_exists_free_sequence hnt
  set A : OmegaOne → Set X := fun α ↦ closure (x '' Ici α) with hAdef
  set B : OmegaOne → Set X := fun α ↦ closure (x '' Iio α) with hBdef
  set T : Set X := closure (range x) with hT
  have hAc (α) : IsClosed (A α) := isClosed_closure
  have hBc (α) : IsClosed (B α) := isClosed_closure
  have hAB (α) (t : X) (h : t ∈ A α) (h' : t ∈ B α) : False := (hx α).le_bot ⟨h', h⟩
  have hTAB (α) (t : X) (h : t ∈ T) : t ∈ B α ∨ t ∈ A α := by
    have : range x = x '' Iio α ∪ x '' Ici α := by
      rw [← image_union, Iio_union_Ici, image_univ]
    rwa [hT, this, closure_union] at h
  have hmono : Antitone A := fun a b h ↦ closure_mono (image_mono (Ici_subset_Ici.2 h))
  have hAT (α) : A α ⊆ T := closure_mono (image_subset_range _ _)
  have hxA (α) : x α ∈ A α := subset_closure ⟨α, self_mem_Ici, rfl⟩
  have hxT (α) : x α ∈ T := hAT α (hxA α)
  have hxB (α) : x α ∈ B (succ α) := subset_closure ⟨α, lt_succ α, rfl⟩
  -- the relations to be preserved
  obtain ⟨f, hf, hnet, hpres⟩ := exists_map hS
    (fun n ↦ match n with
      | 0 => {p | p.1 ∈ T}
      | 1 => {p | p.1 ∈ ⋂ α, A α}
      | 2 => {p | p.1 ∈ B (succ ⊥)}
      | _ => {p | ∀ α, p.2 ∈ B (succ α) ∨ p.1 ∈ A α})
    (fun n ↦ by
      match n with
      | 0 => exact isClosed_closure.preimage continuous_fst
      | 1 => exact (isClosed_iInter hAc).preimage continuous_fst
      | 2 => exact (hBc _).preimage continuous_fst
      | n + 3 =>
        have h (α) : IsClosed {p : X × X | p.2 ∈ B (succ α) ∨ p.1 ∈ A α} :=
          ((hBc _).preimage continuous_snd).union ((hAc _).preimage continuous_fst)
        simpa only [ofPred_forall] using isClosed_iInter h)
  have hfT (t) (h : t ∈ T) : f t ∈ T := hpres 0 (t, t) h
  have hfE (t) (h : ∀ α, t ∈ A α) (α) : f t ∈ A α :=
    mem_iInter.1 (hpres 1 (t, t) (mem_iInter.2 h)) α
  have hfZ (t) (h : t ∈ B (succ ⊥)) : f t ∈ B (succ ⊥) := hpres 2 (t, t) h
  have hfR (s t) (h : ∀ α, t ∈ B (succ α) ∨ s ∈ A α) (α) : f t ∈ B (succ α) ∨ f s ∈ A α :=
    hpres 3 (s, t) h α
  obtain ⟨δ, hδ⟩ := exists_last_change hnet hAc hmono
  -- a point at the first level at which the image is not below `δ`
  obtain ⟨t, htT, htδ, ht⟩ : ∃ t ∈ T, f t ∉ B δ ∧
      ∀ α, t ∈ A (succ α) → ∀ s ∈ T, s ∉ A (succ α) → f s ∈ B δ := by
    by_cases h : ∃ α, ∃ t ∈ T, t ∉ A α ∧ f t ∉ B δ
    · obtain ⟨l, ⟨t, htT, htl, htδ⟩, hmin⟩ := WellFounded.has_min
        (wellFounded_lt (α := OmegaOne)) {α | ∃ t ∈ T, t ∉ A α ∧ f t ∉ B δ} h
      refine ⟨t, htT, htδ, fun α hα s hs hsα ↦ ?_⟩
      by_contra hn
      exact htl (hmono (not_lt.1 (hmin _ ⟨s, hs, hsα, hn⟩)) hα)
    · obtain ⟨c, hc⟩ := exists_cluster x (univ_nonempty (α := OmegaOne))
      have hcA (α) : c ∈ A α := by simpa using hc α (mem_univ α)
      refine ⟨c, hAT ⊥ (hcA ⊥), fun hB ↦ hAB δ _ (hfE c hcA δ) hB, fun α _ s hs hsα ↦ ?_⟩
      by_contra hn
      exact h ⟨_, s, hs, hsα, hn⟩
  have htA : ∀ α, f t ∈ A α :=
    hδ _ (mem_range_self t) ((hTAB δ _ (hfT t htT)).resolve_left htδ)
  rcases ({α | ∀ s ∈ T, s ∉ A (succ α) → f s ∈ B δ} : Set OmegaOne).eq_empty_or_nonempty with
    hJ | hJ
  · have h : t ∉ A (succ ⊥) := fun h ↦ by
      have : ⊥ ∈ ({α | ∀ s ∈ T, s ∉ A (succ α) → f s ∈ B δ} : Set OmegaOne) := ht ⊥ h
      simp [hJ] at this
    exact hAB _ _ (htA _) (hfZ t ((hTAB _ t htT).resolve_right h))
  · obtain ⟨c, hc⟩ := exists_cluster x hJ
    have hcδ : f c ∈ B δ := by
      have hsub : closure (x '' {α | ∀ s ∈ T, s ∉ A (succ α) → f s ∈ B δ}) ⊆ f ⁻¹' B δ := by
        refine closure_minimal ?_ ((hBc δ).preimage hf)
        rintro _ ⟨α, hα, rfl⟩
        exact hα _ (hxT α) fun h ↦ hAB _ _ h (hxB α)
      obtain ⟨β, hβ⟩ := hJ
      exact hsub (closure_mono (image_mono inter_subset_right) (hc β hβ))
    rcases hfR c t (fun α ↦ (hTAB (succ α) t htT).imp_right fun h ↦
      closure_mono (image_mono inter_subset_left) (hc α (ht α h))) δ with h | h
    · exact hAB _ _ (htA _) h
    · exact hAB _ _ h hcδ

end TopologyByExample.OpenProblems.Resolved.SokolovCompact
