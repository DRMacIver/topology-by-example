/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Inducing.Incidence
public import TopologyByExample.Theorems.AlphaOverlapUnion
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# A uniform bound outside an exceptional set

Colour the occurrences outside the exceptional set so that each colour gives
disjoint rows. Full selection persists along every infinite restriction and
every thinning there. The cofinite-capture ideal for each colour is therefore
tall, and the finite union lemma combines all the colours with the exceptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TallIdeal

namespace TopologyByExample.Alpha

open Transversal

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {x : X} {y : Y} {f : X → Y} {s r : ℕ → Set Y} {E : Set Y} {d : ℕ}

/-- To obtain a tall cofinite-capture ideal on subrows, it suffices to solve the
full dichotomy on each infinite submatrix in which these subrows are infinite. -/
theorem Transversal.HasFull.tall_subrows (h : HasFull y s) (hs : Rows y s)
    (hr : ∀ i, r i ⊆ s i)
    (hc : ∀ e : ℕ → ℕ, Injective e → Rows y (r ∘ e) → HasFull y (r ∘ e) →
      ∃ A, Converges y A ∧ Captures (r ∘ e) A .half) :
    Tall (rowIdeal .cofinite y r) := by
  intro I hi
  let F := {i ∈ I | (r i).Finite}
  rcases F.finite_or_infinite with hF | hF
  case inr =>
    exact ⟨F, fun _ h ↦ h.1, hF, ∅, fun _ _ ↦ finite_empty.sdiff, fun _ h ↦ h.2.sdiff⟩
  let u := (hi.sdiff hF).natEmbedding _
  let e i := (u i).val
  have he : Injective e := Subtype.val_injective.comp u.injective
  have ht : Rows y (r ∘ e) := fun i ↦
    ⟨(hs _).1.mono (hr _), fun hf ↦ (u i).property.2 ⟨(u i).property.1, hf⟩,
      (hs _).2.2.subset (hr _)⟩
  obtain ⟨A, ha, hm⟩ := hc e he ht (h.reindex hs he fun i ↦ hr (e i))
  simp only [Captures] at hm
  refine ⟨_, image_subset_iff.mpr fun i _ ↦ (u i).property.1, hm.image he.injOn, A, ha, ?_⟩
  rintro _ ⟨i, him, rfl⟩
  exact him

/-- Where the fibres have bounded size the downstairs dichotomy suffices. Only
matrices entirely supported on the exceptional set still need to be tested. -/
theorem FullAt.iff_fibres_on (h : FullAt (f x)) (hf : IsInducing f)
    (hb : ∀ z ∉ E, Nonempty ((f ⁻¹' {z}) ↪ Fin d)) :
    FullAt x ↔ ∀ t, Rows (f x) t → (∀ i, t i ⊆ E) → FitsFibres f t → HasFull (f x) t →
      ∃ A, Converges (f x) A ∧ Captures t A .half := by
  rw [fullAt_iff_fibres hf]
  refine ⟨fun hh t ht _ ↦ hh t ht, ?_⟩
  intro hE t ht hm hh
  have h₀ : Tall (rowIdeal .cofinite (f x) (fun i ↦ t i ∩ E)) := by
    apply hh.tall_subrows ht (fun _ ↦ inter_subset_left)
    exact fun e he hr ↦ hE _ hr (fun _ ↦ inter_subset_right)
      (hm.reindex he fun _ ↦ inter_subset_left)
  let c (z : Y) (hz : z ∉ E) := (hm z).some.trans (hb z hz).some
  let r (k : Fin d) (i : ℕ) := {z | ∃ hz : z ∉ E, ∃ hi : z ∈ t i, c z hz ⟨i, hi⟩ = k}
  have h₁ (k) : Tall (rowIdeal .cofinite (f x) (r k)) := by
    have hd : Pairwise (Disjoint on r k) := by
      intro i j hij
      refine disjoint_left.mpr ?_
      rintro z ⟨hz, hi, hki⟩ ⟨_, hj, hkj⟩
      exact hij (congrArg Subtype.val ((c z hz).injective (hki.trans hkj.symm)))
    have hsub (i) : r k i ⊆ t i := by
      rintro _ ⟨_, hi, _⟩
      exact hi
    apply hh.tall_subrows ht hsub
    exact fun e he hr ↦ h _ hr fun _ _ hij ↦ hd (he.ne hij)
  have h₂ := rowIdeal.tall_union h₀
    (rowIdeal.tall_biUnion (S := r) finite_univ fun k _ ↦ h₁ k)
  have h₃ : Tall (rowIdeal .cofinite (f x) t) := by
    apply rowIdeal.tall_mono h₂
    intro i z hz
    by_cases he : z ∈ E
    · exact .inl ⟨hz, he⟩
    exact .inr (mem_iUnion₂.mpr ⟨c z he ⟨i, hz⟩, mem_univ _, he, hz, rfl⟩)
  obtain ⟨I, _, hi, A, ha, hA⟩ := h₃ _ infinite_univ
  exact ⟨A, ha, hi.mono hA⟩

/-- Finitely many fibres may have arbitrary size. The map need not be onto. -/
theorem FullAt.of_inducing_except_finite (h : FullAt (f x)) (hf : IsInducing f)
    (hE : E.Finite) (hb : ∀ z ∉ E, Nonempty ((f ⁻¹' {z}) ↪ Fin d)) : FullAt x :=
  (h.iff_fibres_on hf hb).mpr fun _ ht hsub ↦ ((ht 0).2.1 (hE.subset (hsub 0))).elim

/-- A uniform finite bound on the fibres suffices for the local full dichotomy. -/
theorem FullAt.of_inducing (h : FullAt (f x)) (hf : IsInducing f)
    (hb : ∀ z, Nonempty ((f ⁻¹' {z}) ↪ Fin d)) : FullAt x :=
  h.of_inducing_except_finite hf finite_empty fun z _ ↦ hb z

/-- Pull back the global full dichotomy along an inducing map with bounded fibres. -/
theorem FullTransversalDichotomy.of_inducing (h : FullTransversalDichotomy Y)
    (hf : IsInducing f) (hb : ∀ z, Nonempty ((f ⁻¹' {z}) ↪ Fin d)) :
    FullTransversalDichotomy X :=
  ⟨fun x ↦ (h.out (f x)).of_inducing hf hb⟩

end TopologyByExample.Alpha
