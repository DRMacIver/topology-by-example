/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.GoodnessModels.Requirements

/-!
# One ultrafilter for a well-ordered family of steps

Let a set `F δ` of proposals and a set `hit δ` of points be given for each member `δ` of a
well-order. We construct one ultrafilter which contains a given set `B` of sets of natural numbers
and has the following property for each `δ`. If the proposals in `F δ` are good for `hit δ`,
together with all requirements that come from smaller members of the well-order, then the
requirement for the hit points is satisfied for each `f ∈ F δ` whose other requirements are
satisfied. The property does not mention the construction, and it says nothing about the steps
which are not good.

* `Proposal.earlier`: all requirements given by the earlier steps;
* `Proposal.Treats`: the property of the ultrafilter for one step;
* `Proposal.exists_ultrafilter_treats`: the ultrafilter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample.GoodnessModels.Proposal

section Step

variable {ι P : Type*} {B : Set (Set ℕ)} {R R' : Set (Set (Finset ℕ))} {F : Set (Proposal ι P)}
  {w : ι → Set P} {hit : Set P}

/-- Goodness for more requirements is stronger. -/
theorem Good.anti (h : Good B R' F w hit) (hR : R ⊆ R') : Good B R F w hit :=
  fun b hb hbf r hr ↦ h b hb hbf r (hr.trans (union_subset_union_left _ hR))

/-- If the requirements of `f` for all indices are satisfied by the ultrafilter `D`, then so is the
requirement for the hit points. -/
def Treats (D : Ultrafilter ℕ) (F : Set (Proposal ι P)) (hit : Set P) : Prop :=
  ∀ f ∈ F, (∀ H, ∀ A ∈ D, Meets (req f H) A) → ∀ A ∈ D, Meets (hits hit f) A

/-- One step, without an assumption of goodness. The new requirements come from the members
of `F`. -/
theorem exists_step_or (hw : ∀ f ∈ F, ∀ H, ∀ p ∈ f H, ∀ y ∈ p.2, y ∉ w H)
    (hcon : Consistent B R) : ∃ R', R ⊆ R' ∧ R' ⊆ R ∪ (reqs F ∪ hits hit '' F) ∧
      Consistent B R' ∧ (Good B R F w hit → ∀ D : Ultrafilter ℕ, (∀ A ∈ B, A ∈ D) →
        (∀ S ∈ R', ∀ A ∈ D, Meets S A) → Treats D F hit) := by
  by_cases hgood : Good B R F w hit
  · obtain ⟨Φ, hΦF, hΦ, hmax⟩ := exists_maximal F hcon
    refine ⟨R ∪ reqs Φ ∪ hits hit '' Φ, subset_union_left.trans subset_union_left, ?_, ?_,
      fun _ D hB hD f hf hfD ↦
        hD _ (Or.inr ⟨f, hmax D hB (fun S hS ↦ hD S (Or.inl hS)) f hf hfD, rfl⟩)⟩
    · rw [union_assoc]
      exact union_subset_union_right _ (union_subset_union (reqs_mono hΦF) (image_mono hΦF))
    · exact consistent_hits (fun f hf ↦ hw f (hΦF hf)) (fun b hb hbf r hr hrf J hJ ↦
        hgood b hb hbf r (hr.trans (union_subset_union_right _ (reqs_mono hΦF))) hrf J
          (hJ.trans hΦF)) hΦ
  · exact ⟨R, subset_rfl, subset_union_left, hcon, fun h ↦ (hgood h).elim⟩

end Step

variable {Δ : Type*} [LinearOrder Δ] {ι P : Δ → Type*} {B : Set (Set ℕ)}

/-- All requirements which come from proposals at places before `δ`. -/
def earlier (F : ∀ δ, Set (Proposal (ι δ) (P δ))) (hit : ∀ δ, Set (P δ)) (δ : Δ) :
    Set (Set (Finset ℕ)) :=
  ⋃ ξ < δ, (reqs (F ξ) ∪ hits (hit ξ) '' F ξ)

/-- **One ultrafilter for all steps.** For each `δ` at which the proposals are good, together with
all requirements from earlier places, the ultrafilter treats all proposals at `δ`. -/
theorem exists_ultrafilter_treats [WellFoundedLT Δ] (F : ∀ δ, Set (Proposal (ι δ) (P δ)))
    (w : ∀ δ, ι δ → Set (P δ)) (hit : ∀ δ, Set (P δ))
    (hw : ∀ δ, ∀ f ∈ F δ, ∀ H, ∀ p ∈ f H, ∀ y ∈ p.2, y ∉ w δ H) (hB : Consistent B ∅) :
    ∃ D : Ultrafilter ℕ, (∀ A ∈ B, A ∈ D) ∧
      ∀ δ, Good B (earlier F hit δ) (F δ) (w δ) (hit δ) → Treats D (F δ) (hit δ) := by
  classical
  have hstep (δ : Δ) (R : Set (Set (Finset ℕ))) : ∃ R', Consistent B R → R ⊆ R' ∧
      R' ⊆ R ∪ (reqs (F δ) ∪ hits (hit δ) '' F δ) ∧ Consistent B R' ∧
        (Good B R (F δ) (w δ) (hit δ) → ∀ D : Ultrafilter ℕ, (∀ A ∈ B, A ∈ D) →
          (∀ S ∈ R', ∀ A ∈ D, Meets S A) → Treats D (F δ) (hit δ)) := by
    by_cases h : Consistent B R
    · exact (exists_step_or (hw δ) h).imp fun R' h1 _ ↦ h1
    · exact ⟨R, fun h1 ↦ (h h1).elim⟩
  choose next hnext using hstep
  let Q : Δ → Set (Set (Finset ℕ)) := WellFoundedLT.fix fun δ IH ↦ next δ (⋃ ξ, ⋃ h : ξ < δ, IH ξ h)
  let R (δ : Δ) : Set (Set (Finset ℕ)) := ⋃ ξ < δ, Q ξ
  have hQ (δ : Δ) : Q δ = next δ (R δ) := WellFoundedLT.fix_eq _ δ
  have hunion {s : Set Δ} (hs : ∀ δ ∈ s, Consistent B (R δ)) : Consistent B (⋃ δ ∈ s, Q δ) := by
    obtain rfl | hne := s.eq_empty_or_nonempty
    · simpa using hB
    rw [← sUnion_image]
    refine consistent_sUnion (hne.image Q) ?_ ?_
    · have hle {ξ δ : Δ} (hδ : δ ∈ s) (h : ξ ≤ δ) : Q ξ ⊆ Q δ := by
        obtain rfl | h := h.eq_or_lt
        · exact subset_rfl
        · rw [hQ δ]
          exact (subset_iUnion₂ (s := fun ξ (_ : ξ < δ) ↦ Q ξ) ξ h).trans (hnext δ _ (hs δ hδ)).1
      rintro _ ⟨ξ, hξ, rfl⟩ _ ⟨δ, hδ, rfl⟩
      obtain h | h := le_total ξ δ
      exacts [⟨_, ⟨δ, hδ, rfl⟩, hle hδ h, subset_rfl⟩, ⟨_, ⟨ξ, hξ, rfl⟩, subset_rfl, hle hξ h⟩]
    · rintro _ ⟨δ, hδ, rfl⟩
      rw [hQ δ]
      exact (hnext δ _ (hs δ hδ)).2.2.1
  have hR (δ : Δ) : Consistent B (R δ) := by
    induction δ using WellFoundedLT.induction with
    | ind δ ih => exact hunion (s := Iio δ) ih
  have hearlier (δ : Δ) : R δ ⊆ earlier F hit δ := by
    induction δ using WellFoundedLT.induction with
    | ind δ ih =>
      refine iUnion₂_subset fun ξ hξ ↦ ?_
      rw [hQ ξ]
      refine (hnext ξ _ (hR ξ)).2.1.trans (union_subset ((ih ξ hξ).trans ?_) ?_)
      · exact iUnion₂_subset fun ζ hζ ↦ subset_iUnion₂
          (s := fun ξ (_ : ξ < δ) ↦ reqs (F ξ) ∪ hits (hit ξ) '' F ξ) ζ (hζ.trans hξ)
      · exact subset_iUnion₂ (s := fun ξ (_ : ξ < δ) ↦ reqs (F ξ) ∪ hits (hit ξ) '' F ξ) ξ hξ
  obtain ⟨D, h1, h2⟩ := consistent_iff_exists_ultrafilter.mp (hunion (s := univ) fun δ _ ↦ hR δ)
  refine ⟨D, h1, fun δ hδ ↦ (hnext δ _ (hR δ)).2.2.2 (hδ.anti (hearlier δ)) D h1 fun S hS ↦ ?_⟩
  exact h2 S (mem_biUnion (mem_univ δ) (hQ δ ▸ hS))

end TopologyByExample.GoodnessModels.Proposal
