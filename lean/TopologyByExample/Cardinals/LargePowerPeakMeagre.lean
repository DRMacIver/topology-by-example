/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.Basic
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Baire.LocallyCompactRegular
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Well-ordered families of eventually increasing words

A continuous map from a second-countable space into the product of
countably many one-point compactifications of a discrete alphabet
cannot visit a well-ordered scale on a nonmeagre set, provided the
individual fibers over scale points have empty interior.

For a nonmeagre family of preimages, take a countable dense sample.
If each initial segment is meagre, then above any prescribed member
there are nonmeagrely many later ones. These are covered by countably
many closed sets of points whose words dominate the prescribed word
beyond a fixed coordinate, with infinity allowed. One such closed
set must contain a sample point in its interior. Thus the sample is
cofinal and the whole family is meagre, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals

open Set Function TopologicalSpace

namespace ScaleCone

variable {I L : Type} [LinearOrder I] [LinearOrder L]

/-- A family strictly increasing under eventual domination. -/
def Increasing (b : L → ℕ → I) : Prop :=
  ∀ ⦃α β : L⦄, α < β → ∃ n : ℕ, ∀ k ≥ n, b α k < b β k

/-- Discrete letters with one point added at infinity. -/
abbrev Word (I : Type) := ℕ → OnePoint I

/-- Read an ordinary word as a word in the extended alphabet. -/
def plain (a : ℕ → I) : Word I := fun k => a k

theorem Increasing.injective {b : L → ℕ → I} (hb : Increasing b) :
    Injective (fun α => plain (b α)) := by
  intro α β he
  have hle : ∀ ⦃γ δ⦄, plain (b γ) = plain (b δ) → δ ≤ γ := by
    intro γ δ h
    by_contra! hlt
    obtain ⟨k, hk⟩ := hb hlt
    exact (hk k le_rfl).ne (OnePoint.coe_injective (congrFun h k))
  exact le_antisymm (hle he.symm) (hle he)

variable [TopologicalSpace I] [DiscreteTopology I]

omit [LinearOrder I] in
theorem isOpen_letter (i : I) : IsOpen ({(i : OnePoint I)} : Set (OnePoint I)) := by
  simpa using (OnePoint.isOpenMap_coe (X := I) _ (isOpen_discrete ({i} : Set I)))

variable {T : Type} [TopologicalSpace T]

/-- Beyond n, every finite letter must be strictly larger than the corresponding
letter of a. This condition is closed. -/
private def dominates (f : T → Word I) (a : ℕ → I) (n : ℕ) : Set T :=
  ⋂ k ≥ n, ⋂ i : I, ⋂ (_ : i ≤ a k), {x : T | f x k ≠ i}

private theorem closed_dominates {f : T → Word I} (hf : Continuous f) (a : ℕ → I) (n : ℕ) :
    IsClosed (dominates f a n) := by
  refine isClosed_iInter fun k => isClosed_iInter fun _ =>
    isClosed_iInter fun i => isClosed_iInter fun _ => ?_
  exact ((isOpen_letter i).preimage ((continuous_apply k).comp hf)).isClosed_compl

omit [TopologicalSpace I] [DiscreteTopology I] [TopologicalSpace T] in
private theorem mem_dominates {f : T → Word I} {x : T} {a d : ℕ → I}
    (hx : f x = plain d) {n : ℕ} :
    x ∈ dominates f a n ↔ ∀ k ≥ n, a k < d k := by
  simp only [dominates, mem_iInter, mem_ofPred, hx, plain, ne_eq, OnePoint.coe_eq_coe]
  constructor
  · intro h k hk
    exact lt_of_not_ge fun hle => h k hk (d k) hle rfl
  · rintro h k hk i hi rfl
    exact (h k hk).not_ge hi

omit [TopologicalSpace I] [DiscreteTopology I] [TopologicalSpace T] in
private theorem Increasing.lt_of_mem {b : L → ℕ → I} (hb : Increasing b)
    {f : T → Word I} {x : T} {α β : L} (hx : f x = plain (b β))
    {n : ℕ} (hd : x ∈ dominates f (b α) n) : α < β := by
  have h := (mem_dominates hx).mp hd
  rcases lt_trichotomy α β with hl | rfl | hg
  · exact hl
  · exact (lt_irrefl _ (h n le_rfl)).elim
  obtain ⟨m, hm⟩ := hb hg
  exact False.elim <| (h (max m n) (le_max_right _ _)).not_ge (hm _ (le_max_left _ _)).le

private theorem meagre_of_initial_segments [SecondCountableTopology T]
    {b : L → ℕ → I} (hb : Increasing b) {f : T → Word I} (hf : Continuous f)
    (S : Set L) (hS : ∀ α ∈ S, IsMeagre {x : T | ∃ β ∈ S, β ≤ α ∧ f x = plain (b β)}) :
    IsMeagre {x : T | ∃ α ∈ S, f x = plain (b α)} := by
  let A := {x : T | ∃ α ∈ S, f x = plain (b α)}
  obtain ⟨D, hDc, hDA, hAD⟩ := exists_countable_dense_subset A
  have hindex (y : D) : ∃ α ∈ S, f y.val = plain (b α) := hDA y.property
  choose a ha he using hindex
  have : Countable D := hDc
  by_contra hn
  apply hn
  refine (isMeagre_iUnion (fun y : D => hS (a y) (ha y))).mono ?_
  rintro x ⟨α, hα, hx⟩
  have hit : ∃ n, ∃ y ∈ A, y ∈ interior (dominates f (b α) n) := by
    by_contra! hmiss
    apply hn
    have hfront (n : ℕ) : IsMeagre (frontier (dominates f (b α) n)) :=
      IsNowhereDense.isMeagre
        (isClosed_frontier.isNowhereDense_iff.mpr
          (interior_frontier (closed_dominates hf (b α) n)))
    refine ((hS α hα).union (isMeagre_iUnion hfront)).mono ?_
    rintro y ⟨β, hβ, hy⟩
    rcases le_or_gt β α with h | h
    · exact Or.inl ⟨β, hβ, h, hy⟩
    obtain ⟨n, hk⟩ := hb h
    refine Or.inr (mem_iUnion.mpr ⟨n, ?_⟩)
    rw [(closed_dominates hf (b α) n).frontier_eq]
    exact ⟨(mem_dominates hy).mpr hk, hmiss n y ⟨β, hβ, hy⟩⟩
  obtain ⟨n, y, hy, hyi⟩ := hit
  obtain ⟨z, hz, hzD⟩ := mem_closure_iff.mp (hAD hy) _ isOpen_interior hyi
  let w : D := ⟨z, hzD⟩
  exact mem_iUnion.mpr ⟨w, α, hα, (hb.lt_of_mem (he w) (interior_subset hz)).le, hx⟩

/-- Under the empty-interior condition on individual fibers,
the entire preimage of the scale is meagre. -/
theorem meagre_scale [SecondCountableTopology T] [WellFoundedLT L]
    {b : L → ℕ → I} (hb : Increasing b) {f : T → Word I} (hf : Continuous f)
    (hempty : ∀ α, interior {x : T | f x = plain (b α)} = ∅) :
    IsMeagre {x : T | ∃ α, f x = plain (b α)} := by
  have hinit (α : L) : IsMeagre {x : T | ∃ β ≤ α, f x = plain (b β)} := by
    induction α using WellFoundedLT.induction with
    | ind α ih =>
      have hl := meagre_of_initial_segments hb hf (Iio α) (fun β hβ =>
        (ih β hβ).mono (by rintro x ⟨γ, _, h, he⟩; exact ⟨γ, h, he⟩))
      have hc : IsClosed {x : T | f x = plain (b α)} := isClosed_eq hf continuous_const
      have he := (hc.isNowhereDense_iff.mpr (hempty α)).isMeagre
      refine (hl.union he).mono ?_
      rintro x ⟨β, h, hx⟩
      rcases h.eq_or_lt with rfl | hlt
      · exact Or.inr hx
      exact Or.inl ⟨β, hlt, hx⟩
  simpa using meagre_of_initial_segments hb hf univ (fun α _ =>
    (hinit α).mono (by rintro x ⟨β, _, h, he⟩; exact ⟨β, h, he⟩))

assert_standard_axioms meagre_scale

end ScaleCone

end TopologyByExample.Cardinals
