/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.RetractionChains
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# The system of coordinate functions of a Corson compactum

A Corson compact space, embedded in a `Σ`-product of lines, has a system of functions: the
parameter of the pair `(a, γ)` with `a γ ≠ 0` is `a`, and its function is the coordinate `γ`. The
retractions given by this system replace some coordinates by `0`. So every point is moved by only
countably many steps of a chain.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.Retractions

variable {X : Type} [TopologicalSpace X] [CompactSpace X]

/-- Coordinate functions with values in `[-1, 1]` for a Corson compact space. -/
structure CorsonCoordinates (X : Type) [TopologicalSpace X] where
  /-- The coordinates. -/
  Γ : Type
  /-- The coordinate functions. -/
  e : Γ → X → ℝ
  continuous_e : ∀ γ, Continuous (e γ)
  abs_le : ∀ γ x, |e γ x| ≤ 1
  countable : ∀ x, {γ | e γ x ≠ 0}.Countable
  separates : ∀ x y, (∀ γ, e γ x = e γ y) → x = y

/-- Every Corson compact space has such coordinate functions. -/
theorem nonempty_corsonCoordinates (h : CorsonCompactSpace X) : Nonempty (CorsonCoordinates X) := by
  obtain ⟨-, -, Γ, e, he, hc⟩ := h.out
  have hcont (γ : Γ) : Continuous fun x ↦ e x γ := (continuous_apply γ).comp he.continuous
  have hb (γ : Γ) : ∃ c : ℝ, 0 < c ∧ ∀ x, |e x γ| ≤ c := by
    obtain ⟨c, hc⟩ := isCompact_univ.exists_bound_of_continuousOn (hcont γ).continuousOn
    exact ⟨max c 1, lt_max_of_lt_right one_pos, fun x ↦ (hc x (mem_univ x)).trans (le_max_left _ _)⟩
  choose c hc0 hcb using hb
  exact ⟨{
    Γ := Γ
    e := fun γ x ↦ e x γ / c γ
    continuous_e := fun γ ↦ (hcont γ).div_const _
    abs_le := fun γ x ↦ by
      rw [abs_div, abs_of_pos (hc0 γ)]
      exact div_le_one_of_le₀ (hcb γ x) (hc0 γ).le
    countable := fun x ↦ by
      refine (hc x).mono fun γ hγ ↦ ?_
      change e x γ ≠ 0
      intro h0
      exact hγ (show e x γ / c γ = 0 by rw [h0, zero_div])
    separates := fun x y hxy ↦ he.injective (funext fun γ ↦
      (div_left_inj₀ (hc0 γ).ne').1 (hxy γ)) }⟩

namespace CorsonCoordinates

variable (K : CorsonCoordinates X)

/-- The system of coordinate functions. -/
def system : System X where
  T := {p : X × K.Γ // K.e p.2 p.1 ≠ 0}
  fn t := K.e t.val.2
  supp t := {t.val.1}
  continuous_fn t := K.continuous_e _
  abs_le t := K.abs_le _
  countable P := by
    have h1 : (⋃ a ∈ (P : Set X), (fun γ ↦ (a, γ)) '' {γ | K.e γ a ≠ 0}).Countable :=
      P.countable_toSet.biUnion fun a _ ↦ (K.countable a).image _
    refine (h1.preimage_of_injOn (f := Subtype.val) Subtype.val_injective.injOn).mono ?_
    rintro ⟨⟨a, γ⟩, h⟩ hP
    exact mem_iUnion₂.2 ⟨a, Finset.singleton_subset_iff.1 hP, γ, h, rfl⟩
  separates := by
    intro A x y hx hy h
    refine K.separates x y fun γ ↦ ?_
    by_cases h0 : ∀ a ∈ A, K.e γ a = 0
    · have h1 : closure A ⊆ {z | K.e γ z = 0} :=
        closure_minimal h0 (isClosed_eq (K.continuous_e γ) continuous_const)
      exact (h1 hx).trans (h1 hy).symm
    · push Not at h0
      obtain ⟨a, ha, h0⟩ := h0
      exact h ⟨(a, γ), h0⟩ (by simpa using ha)

/-- Each point is moved by countably many steps of a chain. -/
theorem countable_jumps {A : Set X} (C : K.system.Chain A) (x : X) :
    {β | K.system.ret (C.L β) x ≠ K.system.ret (C.R β) x}.Countable := by
  have key (B : Set X) (hB : K.system.Closed B) (γ : K.Γ) :
      (∃ a ∈ B, K.e γ a ≠ 0) ∧ K.e γ (K.system.ret B x) = K.e γ x ∨
        (∀ a ∈ B, K.e γ a = 0) ∧ K.e γ (K.system.ret B x) = 0 := by
    by_cases h0 : ∀ a ∈ B, K.e γ a = 0
    · have h1 : closure B ⊆ {z | K.e γ z = 0} :=
        closure_minimal h0 (isClosed_eq (K.continuous_e γ) continuous_const)
      exact Or.inr ⟨h0, h1 (System.ret_mem hB x)⟩
    · push Not at h0
      obtain ⟨a, ha, h0⟩ := h0
      exact Or.inl ⟨⟨a, ha, h0⟩, System.fn_ret (𝒮 := K.system) hB (t := ⟨(a, γ), h0⟩)
        (by simpa [system] using ha) x⟩
  have hex (β : {β | K.system.ret (C.L β) x ≠ K.system.ret (C.R β) x}) :
      ∃ γ, K.e γ x ≠ 0 ∧ (∀ a ∈ C.L β, K.e γ a = 0) ∧ ∃ a ∈ C.R β, K.e γ a ≠ 0 := by
    have h1 : ∃ γ, K.e γ (K.system.ret (C.L β) x) ≠ K.e γ (K.system.ret (C.R β) x) := by
      by_contra hcon
      push Not at hcon
      exact β.property (K.separates _ _ hcon)
    obtain ⟨γ, hγ⟩ := h1
    rcases key _ (C.closed_L β) γ with ⟨⟨a, ha, h0⟩, h2⟩ | ⟨h0, h2⟩
    · rcases key _ (C.closed_R β) γ with ⟨-, h3⟩ | ⟨h3, -⟩
      · exact absurd (h2.trans h3.symm) hγ
      · exact absurd (h3 a (C.L_subset_R β ha)) h0
    · rcases key _ (C.closed_R β) γ with ⟨h4, h3⟩ | ⟨-, h3⟩
      · refine ⟨γ, fun h5 ↦ hγ ?_, h0, h4⟩
        rw [h2, h3, h5]
      · exact absurd (h2.trans h3.symm) hγ
  choose g hgx hgL hgR using hex
  have hinj : Function.Injective g := by
    intro β β' h
    by_contra hne
    rcases lt_or_gt_of_ne (fun h' ↦ hne (Subtype.ext h') : β.val ≠ β'.val) with hlt | hlt
    · obtain ⟨a, ha, h0⟩ := hgR β
      rw [h] at h0
      exact h0 (hgL β' a (C.R_subset_L hlt ha))
    · obtain ⟨a, ha, h0⟩ := hgR β'
      rw [← h] at h0
      exact h0 (hgL β a (C.R_subset_L hlt ha))
  have : Countable {γ | K.e γ x ≠ 0} := (K.countable x).to_subtype
  exact (Function.Injective.countable (f := fun β ↦ (⟨g β, hgx β⟩ : {γ | K.e γ x ≠ 0}))
    fun β β' h ↦ hinj (congrArg Subtype.val h))

end CorsonCoordinates

end TopologyByExample.OpenProblems.Resolved.Retractions

end
