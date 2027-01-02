/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaOverlap.RankOne
public import TopologyByExample.Theorems.AlphaOverlap.Nerve
public import TopologyByExample.Theorems.AlphaBoundedOverlap
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# How two successful incidence ranks combine

Split occurrences by the initial segment of ranks in which they
lie. Passing to infinite subfamilies twice, once for each piece,
gives cofinite capture for the sum of the two ranks. It follows
that the first failure is additively indecomposable.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter TallIdeal
open scoped Ordinal

namespace TopologyByExample.Alpha.Overlap

variable {X : Type*} {s : ℕ → Set X} {α β κ : Ordinal.{0}}

/-- Split an array ranked by an ordinal sum into arrays ranked
by the two summands. -/
theorem Ranked.split (h : Ranked (α + β) s) :
    ∃ t u, Ranked α t ∧ Ranked β u ∧ s = fun i ↦ t i ∪ u i := by
  obtain ⟨r, hf, hb, hd⟩ := h
  let t n := {z ∈ s n | r z n < α}
  let u n := {z ∈ s n | α ≤ r z n}
  refine ⟨t, u, ⟨r, fun n ↦ (hf n).subset (image_mono (sep_subset _ _)),
    fun _ _ hz ↦ hz.2, fun z i j hi hj ↦ hd z i j hi.1 hj.1⟩,
    ⟨fun z n ↦ r z n - α, ?_, ?_, ?_⟩, ?_⟩
  · intro n
    refine ((hf n).image (· - α)).subset ?_
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨_, mem_image_of_mem _ hz.1, rfl⟩
  · exact fun i z hz ↦ (Ordinal.sub_lt_of_le hz.2).mpr (hb i z hz.1)
  · intro z i j hi hj hij
    rw [Ordinal.sub_lt_of_le hj.2, Ordinal.add_sub_cancel_of_le hi.2]
    exact hd z i j hi.1 hj.1 hij
  funext n
  exact Subset.antisymm (fun z hz ↦ (lt_or_ge (r z n) α).imp (And.intro hz) (And.intro hz))
    (union_subset (sep_subset _ _) (sep_subset _ _))

variable [TopologicalSpace X] {x : X}

/-- For any test closed under reindexing by injections, the
cofinite-capture ideal stays tall even if some rows are
finite. Use a subsequence if almost all rows are infinite. -/
theorem tall_with_finite_rows {P : (ℕ → Set X) → Prop} (h : HalfFor x P)
    (hp : ∀ s, P s → ∀ b : ℕ → ℕ, Injective b → P (s ∘ b)) (hs : P s)
    (hc : ∀ n, (s n).Countable) (hl : ∀ n, Converges x (s n)) :
    Tall (rowIdeal .cofinite x s) := by
  intro I hi
  let F := {i ∈ I | (s i).Finite}
  rcases F.finite_or_infinite with hf | hf
  · let e := (hi.sdiff hf).natEmbedding _
    let b i := (e i).val
    have hb : Injective b := Subtype.val_injective.comp e.injective
    have hm (i) : b i ∈ I \ F := (e i).property
    have ht : Rows x (s ∘ b) := fun i ↦ ⟨hc _, fun hn ↦
      (hm i).2 ⟨(hm i).1, hn⟩, hl _⟩
    obtain ⟨A, ha, ht⟩ := h (s ∘ b) ht (hp s hs b hb)
    refine ⟨_, image_subset_iff.mpr fun i _ ↦ (hm i).1, ht.image hb.injOn, A, ha, ?_⟩
    rintro _ ⟨i, hi, rfl⟩
    exact hi
  exact ⟨F, fun _ hz ↦ hz.1, hf, ∅, fun _ _ ↦ finite_empty.sdiff, fun _ hm ↦ hm.2.sdiff⟩

/-- Allow finite rows in the rank test. -/
theorem tall_ranked (h : HalfFor x (Ranked α)) (hs : Ranked α s)
    (hc : ∀ n, (s n).Countable) (hl : ∀ n, Converges x (s n)) :
    Tall (rowIdeal .cofinite x s) :=
  tall_with_finite_rows h (fun _ h _ hb ↦ h.reindex hb) hs hc hl

/-- Cofinite selection is closed under ordinal addition of
incidence ranks. -/
theorem halfFor_add (ha : HalfFor x (Ranked α)) (hb : HalfFor x (Ranked β)) :
    HalfFor x (Ranked (α + β)) := by
  intro s hs h
  obtain ⟨t, u, ht, hu, rfl⟩ := h.split
  have ht' := tall_ranked ha ht (fun n ↦ (hs n).1.mono subset_union_left)
    (fun n ↦ (hs n).2.2.subset subset_union_left)
  have hu' := tall_ranked hb hu (fun n ↦ (hs n).1.mono subset_union_right)
    (fun n ↦ (hs n).2.2.subset subset_union_right)
  obtain ⟨J, -, hj, A, hA, he⟩ := rowIdeal.tall_union ht' hu' _ infinite_univ
  exact ⟨A, hA, hj.mono fun n hn ↦ he n hn⟩

/-- Rank κ fails and every smaller rank succeeds. -/
def FirstFailure (κ : Ordinal.{0}) (x : X) : Prop :=
  (∀ α < κ, HalfFor x (Ranked α)) ∧ ¬ HalfFor x (Ranked κ)

/-- No ordinal sum of smaller ranks can be a first failure. -/
theorem FirstFailure.principal (h : FirstFailure κ x) : Ordinal.IsPrincipal (· + ·) κ := by
  intro α β ha hb
  by_contra! hn
  exact h.2 ((halfFor_add (h.1 _ ha) (h.1 _ hb)).mono fun _ hs ↦ hs.mono hn)

/-- At an α₁.₅ point every finite incidence rank succeeds. -/
theorem finite_success (h : Selects .half x) (ha : α < ω) : HalfFor x (Ranked α) := by
  obtain ⟨m, rfl⟩ := Ordinal.lt_omega0.mp ha
  intro s hs hr
  obtain ⟨J, -, hj, A, hA, he⟩ := h.tall_uniform hs ((ranked_nat_iff m).mp hr) _ infinite_univ
  exact ⟨A, hA, hj.mono fun n hn ↦ he n hn⟩

/-- The first failure at an α₁.₅ point is infinite. -/
theorem FirstFailure.omega_le (h : FirstFailure κ x) (hx : Selects .half x) : ω ≤ κ :=
  le_of_not_gt fun hk ↦ h.2 (finite_success hx hk)

end TopologyByExample.Alpha.Overlap
