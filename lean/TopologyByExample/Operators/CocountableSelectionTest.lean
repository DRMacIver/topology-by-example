/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CocountableExtensionGames
import all TopologyByExample.Operators.CocountableExtensionGames
import all TopologyByExample.Theorems.CoverGames

/-!
# Open ω-covers on co-countable extensions

For an ω-cover of the extension, find a map to countably many copies
of the sum which pulls an open ω-cover back to a refinement. No continuity
is required of this map. The exceptional copies of the extension are
recorded in a countable set closed under the exceptions arising from
any finite marking of that set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.CocountableExtension

open CoverGames SelectionPrinciples

variable {X N : Type*} [TopologicalSpace X] [TopologicalSpace N]

private theorem exception_list (h : CountableSubcover .omega (X ⊕ N))
    {U : Set (Set (CocountableExtension X N))} (hu : U ∈ omegaCovers _)
    (G : Finset (Index X)) :
    ∃ D : Set (Index X), D.Countable ∧
      ∀ S : Set (X ⊕ N), S.Finite → ∃ V : Set (X ⊕ N), IsOpen V ∧ S ⊆ V ∧
        ∃ W ∈ U, ∃ e, Catch G V W e ∧ range e ⊆ D := by
  classical
  obtain ⟨hn, ho, hc⟩ := catches_covers (G := G) (fun he ↦ by cases he)
    (legal_of_mem_omegaCovers hu)
  obtain ⟨T, ht, htc, ht'⟩ : ∃ T ⊆ catches G U, T.Countable ∧ Covers .omega T := by
    by_cases ha : univ ∈ catches G U
    · exact ⟨{univ}, singleton_subset_iff.mpr ha, countable_singleton _,
        fun s _ ↦ ⟨_, rfl, subset_univ s⟩⟩
    exact h.out _ ⟨hn, ho, fun _ ↦ ha, hc⟩
  choose! w hw e he using fun V (hv : V ∈ T) ↦ (ht hv).2
  refine ⟨⋃ V ∈ T, range (e V), htc.biUnion fun _ _ ↦ countable_range _, fun S hs ↦ ?_⟩
  obtain ⟨V, hv, hsv⟩ := ht' S hs
  exact ⟨V, ho _ (ht hv), hsv, _, hw V hv, _, he V hv,
    subset_biUnion_of_mem (u := fun V ↦ range (e V)) hv⟩

/-- Assign the unmarked copies to their owners, using a fixed point for a free copy. -/
private noncomputable def record (x₀ : X) (B : Set (Index X)) (r : B → ℕ) :
    CocountableExtension X N → (X ⊕ N) × ℕ := by
  classical
  exact fun
    | .base x => (.inl x, 0)
    | .copy j y => if hj : j ∈ B then (.inr y, r ⟨j, hj⟩)
      else (.inl (j.1.getD x₀), 0)

omit [TopologicalSpace X] [TopologicalSpace N] in
private theorem record_subsets (x₀ : X) (B : Set (Index X)) (r : B → ℕ) (n : ℕ)
    {G : Finset (Index X)} (hg : ∀ j : B, r j ≤ n → j.val ∈ G)
    {V : Set (X ⊕ N)} {W : Set (CocountableExtension X N)} {e : ℕ → Index X}
    (h : Catch G V W e) (he : range e ⊆ B) :
    record x₀ B r ⁻¹' (V ×ˢ Iic n) ⊆ W := by
  classical
  rintro (x | ⟨⟨o, a⟩, y⟩) hp
  · exact h.base x hp.1
  by_cases hj : (o, a) ∈ B
  · simp only [mem_preimage, record, dite_eq_left hj, mem_prod, mem_Iic] at hp
    exact h.copy _ (hg ⟨_, hj⟩ hp.2) y hp.1
  simp only [mem_preimage, record, dite_eq_right hj, mem_prod] at hp
  refine h.rest _ hp.1 _ ?_ (fun hm ↦ hj (he hm)) _
  intro x hx
  change o = some x at hx
  subst o
  exact hp.1

/-- Every open ω-cover of the extension can be tested on countably many copies
of the disjoint sum. -/
theorem omega_test [Nonempty X] (h : CountableSubcover .omega (X ⊕ N))
    {U : Set (Set (CocountableExtension X N))} (hu : U ∈ omegaCovers _) :
    ∃ q : CocountableExtension X N → (X ⊕ N) × ℕ,
      {V | IsOpen V ∧ ∃ W ∈ U, q ⁻¹' V ⊆ W} ∈ omegaCovers _ := by
  classical
  choose D hd hv using exception_list h hu
  obtain ⟨B, hb, hB⟩ := exists_closed D hd
  have := hb.to_subtype
  obtain ⟨r, hr⟩ := Countable.exists_injective_nat B
  let x₀ := Classical.arbitrary X
  refine ⟨record x₀ B r, mem_omegaCovers_of_forall_finset_subset (fun _ h ↦ h.1) ?_ ?_⟩
  · rintro ⟨_, W, hw, hs⟩
    exact hu.1.not_univ ((univ_subset_iff.mp hs) ▸ hw)
  intro F
  obtain ⟨n, hn⟩ := (F.finite_toSet.image Prod.snd).bddAbove
  let G := ((finite_Iic n).preimage hr.injOn).toFinset.image (Subtype.val : B → Index X)
  have hg : (G : Set (Index X)) ⊆ B := by
    intro j hj
    obtain ⟨i, _, rfl⟩ := Finset.mem_image.mp hj
    exact i.property
  have hg' (j : B) (hj : r j ≤ n) : j.val ∈ G :=
    Finset.mem_image_of_mem _ (((finite_Iic n).preimage hr.injOn).mem_toFinset.mpr hj)
  obtain ⟨V, ho, hs, W, hw, e, hc, he⟩ := hv G _ (F.finite_toSet.image Prod.fst)
  exact ⟨V ×ˢ Iic n, ⟨ho.prod (isOpen_discrete _), W, hw, record_subsets x₀ B r n hg' hc
    (he.trans (hB G hg))⟩, fun _ hp ↦ ⟨hs (mem_image_of_mem _ hp), hn (mem_image_of_mem _ hp)⟩⟩

end TopologyByExample.CocountableExtension
