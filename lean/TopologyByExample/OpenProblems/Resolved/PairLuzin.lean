/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch7ScatteredRadial
public import TopologyByExample.Axioms.SetTheoryFoundation
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.MetricSpace.PiNat

/-!
# A Luzin sequence for pairs

Under the continuum hypothesis there is a sequence of length `ω₁` of distinct points of the Cantor
set, avoiding a given countable set, such that every dense open subset of the square of the Cantor
set contains all pairs of different members of a tail of the sequence. The points are chosen
recursively outside countably many nowhere dense sets: a dense open subset of the square has dense
sections at all points outside a meagre set.

We also state the form of transfinite recursion of length `ω₁` which is used here.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SplitCantor

/-- Recursion of length `ω₁` with a choice at every step. -/
theorem exists_recursion {S : Type} [Nonempty S] (P : OmegaOne → (OmegaOne → S) → S → Prop)
    (hP : ∀ α f g s, (∀ β < α, f β = g β) → P α f s → P α g s)
    (h : ∀ α f, (∀ β < α, P β f (f β)) → ∃ s, P α f s) : ∃ f, ∀ α, P α f (f α) := by
  classical
  have wf : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop) := wellFounded_lt
  let F (α : OmegaOne) (r : ∀ β, β < α → S) : S := Classical.epsilon
    (P α fun β ↦ if hβ : β < α then r β hβ else Classical.arbitrary S)
  let f : OmegaOne → S := wf.fix F
  have hf (α) : f α = Classical.epsilon (P α fun β ↦ if β < α then f β else
      Classical.arbitrary S) := wf.fix_eq F α
  refine ⟨f, fun α ↦ ?_⟩
  induction α using WellFoundedLT.induction with
  | ind α ih =>
    let g (β : OmegaOne) : S := if β < α then f β else Classical.arbitrary S
    have hg (β) (hβ : β < α) : g β = f β := ite_eq_left hβ
    have hex : ∃ s, P α g s := h α g fun β hβ ↦ by
      rw [hg β hβ]
      exact hP β f g _ (fun γ hγ ↦ (hg γ (hγ.trans hβ)).symm) (ih β hβ)
    have := Classical.epsilon_spec hex
    rw [hf α]
    exact hP α g f _ hg this

/-- The Cantor set. -/
abbrev Q := ℕ → Bool

/-- A dense open subset of the square has dense sections at all points of a comeagre set. -/
theorem residual_dense_section {G : Set (Q × Q)} (hG : IsOpen G) (hd : Dense G) :
    ∀ᶠ x in residual Q, Dense {y | (x, y) ∈ G} := by
  have h : ∀ B ∈ countableBasis Q, ∀ᶠ x in residual Q, ∃ y ∈ B, (x, y) ∈ G := by
    intro B hB
    have hBo : IsOpen B := isOpen_of_mem_countableBasis hB
    have hset : {x | ∃ y ∈ B, (x, y) ∈ G} = Prod.fst '' (G ∩ Set.univ ×ˢ B) := by
      ext x
      constructor
      · rintro ⟨y, hy, hG⟩
        exact ⟨(x, y), ⟨hG, trivial, hy⟩, rfl⟩
      · rintro ⟨⟨_, y⟩, ⟨hG, -, hy⟩, rfl⟩
        exact ⟨y, hy, hG⟩
    refine residual_of_dense_open (s := {x | ∃ y ∈ B, (x, y) ∈ G}) ?_ ?_
    · rw [hset]
      exact isOpenMap_fst _ (hG.inter (isOpen_univ.prod hBo))
    · refine dense_iff_inter_open.2 fun U hU hne ↦ ?_
      obtain ⟨⟨x, y⟩, ⟨hx, hy⟩, hxy⟩ := hd.inter_open_nonempty (U ×ˢ B) (hU.prod hBo)
        (hne.prod (nonempty_of_mem_countableBasis hB))
      exact ⟨x, hx, y, hy, hxy⟩
  filter_upwards [(eventually_countable_ball (countable_countableBasis Q)).2 h] with x hx
  refine (isBasis_countableBasis Q).dense_iff.2 fun B hB _ ↦ ?_
  obtain ⟨y, hy, h⟩ := hx B hB
  exact ⟨y, hy, h⟩

/-- **A Luzin sequence for pairs.** -/
theorem exists_luzin (hCH : (𝔠 : Cardinal.{0}) = ℵ₁) {D : Set Q} (hD : D.Countable) :
    ∃ x : OmegaOne → Q, Function.Injective x ∧ (∀ β, x β ∉ D) ∧
      ∀ G : Set (Q × Q), IsOpen G → Dense G →
        ∃ ξ, ∀ β γ, ξ ≤ β → ξ ≤ γ → β ≠ γ → (x β, x γ) ∈ G := by
  have hcard : #OmegaOne = #(Set (countableBasis (Q × Q))) := by
    rw [show #OmegaOne = ℵ₁ from (Cardinal.mk_toType _).trans (Ordinal.card_omega 1), mk_set]
    have : Infinite (countableBasis (Q × Q)) := by
      by_contra hfin
      rw [not_infinite_iff_finite] at hfin
      have h : Finite (Set (countableBasis (Q × Q))) := inferInstance
      have hinj : Function.Injective fun q : Q × Q ↦ {B : countableBasis (Q × Q) | q ∈ B.val} := by
        intro p q h
        by_contra hne
        obtain ⟨B, hB, hpB, hsub⟩ := (isBasis_countableBasis (Q × Q)).exists_subset_of_mem_open
          (show p ∈ ({q}ᶜ : Set (Q × Q)) from hne) isOpen_compl_singleton
        exact hsub ((Set.ext_iff.1 h ⟨B, hB⟩).1 hpB) rfl
      have : Finite (Q × Q) := Finite.of_injective _ hinj
      exact not_finite (Q × Q)
    have : Countable (countableBasis (Q × Q)) := (countable_countableBasis _).to_subtype
    rw [mk_eq_aleph0 (countableBasis (Q × Q)), two_power_aleph0, hCH]
  obtain ⟨e⟩ := Cardinal.eq.1 hcard
  let G (ξ : OmegaOne) : Set (Q × Q) := ⋃ B ∈ e ξ, B.val
  have hGo (ξ) : IsOpen (G ξ) :=
    isOpen_biUnion fun B _ ↦ isOpen_of_mem_countableBasis B.property
  let good (ξ : OmegaOne) (x : Q) : Prop :=
    Dense (G ξ) → Dense {y | (x, y) ∈ G ξ} ∧ Dense {y | (y, x) ∈ G ξ}
  have hgood (ξ) : ∀ᶠ x in residual Q, good ξ x := by
    by_cases hd : Dense (G ξ)
    · have h₂ : Dense (Prod.swap ⁻¹' G ξ) :=
        hd.preimage (Homeomorph.prodComm Q Q).isOpenMap
      filter_upwards [residual_dense_section (hGo ξ) hd,
        residual_dense_section ((hGo ξ).preimage continuous_swap) h₂] with x h₁ h₂ _
      exact ⟨h₁, h₂⟩
    · exact Filter.Eventually.of_forall fun x h ↦ (hd h).elim
  have hsing (y : Q) : ∀ᶠ x in residual Q, x ≠ y := by
    refine residual_of_dense_open isOpen_compl_singleton
      (dense_compl_singleton_iff_not_open.2 fun ho ↦ ?_)
    obtain ⟨_, ⟨z, n, rfl⟩, hy, hsub⟩ :=
      (PiNat.isTopologicalBasis_cylinders (fun _ : ℕ ↦ Bool)).exists_subset_of_mem_open
        (mem_singleton y) ho
    have h : Function.update y n (!y n) ∈ PiNat.cylinder z n := by
      rw [PiNat.mem_cylinder_iff] at hy ⊢
      intro i hi
      rw [Function.update_of_ne hi.ne, hy i hi]
    have := congrFun (hsub h) n
    simp at this
  obtain ⟨x, hx⟩ := exists_recursion (S := Q)
    (fun γ f s ↦ s ∉ D ∧ (∀ β < γ, s ≠ f β) ∧ (∀ ξ ≤ γ, good ξ s) ∧
      ∀ β < γ, ∀ ξ ≤ β, Dense (G ξ) → (f β, s) ∈ G ξ ∧ (s, f β) ∈ G ξ)
    (fun α f g s hfg ⟨h₁, h₂, h₃, h₄⟩ ↦ ⟨h₁, fun β hβ ↦ hfg β hβ ▸ h₂ β hβ, h₃,
      fun β hβ ↦ hfg β hβ ▸ h₄ β hβ⟩) (by
      intro γ f hf
      have hc : (Iic γ).Countable := OmegaOne.countable_Iic γ
      have hc' : (Iio γ).Countable := hc.mono Iio_subset_Iic_self
      have h₁ : ∀ᶠ s in residual Q, ∀ d ∈ D, s ≠ d :=
        (eventually_countable_ball hD).2 fun d _ ↦ hsing d
      have h₂ : ∀ᶠ s in residual Q, ∀ β ∈ Iio γ, s ≠ f β :=
        (eventually_countable_ball hc').2 fun β _ ↦ hsing _
      have h₃ : ∀ᶠ s in residual Q, ∀ ξ ∈ Iic γ, good ξ s :=
        (eventually_countable_ball hc).2 fun ξ _ ↦ hgood ξ
      have h₄ : ∀ᶠ s in residual Q, ∀ β ∈ Iio γ, ∀ ξ ∈ Iic β,
          Dense (G ξ) → (f β, s) ∈ G ξ ∧ (s, f β) ∈ G ξ := by
        refine (eventually_countable_ball hc').2 fun β hβ ↦
          (eventually_countable_ball (OmegaOne.countable_Iic β)).2 fun ξ hξ ↦ ?_
        by_cases hd : Dense (G ξ)
        · obtain ⟨h₁, h₂⟩ := (hf β hβ).2.2.1 ξ hξ hd
          filter_upwards [residual_of_dense_open
            ((hGo ξ).preimage (Continuous.prodMk_right (f β))) h₁,
            residual_of_dense_open ((hGo ξ).preimage (Continuous.prodMk_left (f β))) h₂]
            with s h₁ h₂ _
          exact ⟨h₁, h₂⟩
        · exact Filter.Eventually.of_forall fun s h ↦ (hd h).elim
      obtain ⟨s, h₁, h₂, h₃, h₄⟩ :=
        (dense_of_mem_residual (h₁.and (h₂.and (h₃.and h₄)))).nonempty
      exact ⟨s, fun hs ↦ h₁ s hs rfl, h₂, h₃, h₄⟩)
  refine ⟨x, ?_, fun β ↦ (hx β).1, fun O hO hd ↦ ?_⟩
  · intro β γ h
    rcases lt_trichotomy β γ with hlt | heq | hlt
    · exact ((hx γ).2.1 β hlt h.symm).elim
    · exact heq
    · exact ((hx β).2.1 γ hlt h).elim
  · obtain ⟨ξ, hξ⟩ := e.surjective {B | B.val ⊆ O}
    have hGO : G ξ = O := by
      ext q
      simp only [G, hξ, mem_iUnion₂, mem_ofPred_eq, exists_prop]
      constructor
      · rintro ⟨B, hB, hq⟩
        exact hB hq
      · intro hq
        obtain ⟨B, hB, hqB, hBO⟩ := (isBasis_countableBasis (Q × Q)).exists_subset_of_mem_open hq hO
        exact ⟨⟨B, hB⟩, hBO, hqB⟩
    refine ⟨ξ, fun β γ hβ hγ hne ↦ ?_⟩
    rw [← hGO]
    rcases hne.lt_or_gt with hlt | hlt
    · exact ((hx γ).2.2.2 β hlt ξ hβ (hGO ▸ hd)).1
    · exact ((hx β).2.2.2 γ hlt ξ hγ (hGO ▸ hd)).2

end TopologyByExample.OpenProblems.Resolved.SplitCantor
