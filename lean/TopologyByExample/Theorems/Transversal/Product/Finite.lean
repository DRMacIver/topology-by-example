/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Product.Inducing
public import TopologyByExample.Theorems.Transversal.Inducing.Finite
import all TopologyByExample.Theorems.Transversal.Inducing.Finite
import all TopologyByExample.Theorems.Transversal.Inducing.Exceptions
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals

/-!
# Detecting arbitrary overlaps by finite sets of copies

In row i discard the points with fewer than i + 1 copies. This preserves
the conclusion whenever only finitely many points are discarded in any
one row. On a countable support the numbers of copies can be taken finite
and distinct, which makes every such deletion finite.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha

open Transversal

universe u

variable {X : Type*} {Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
  {x : X} {f : X → Y} {E : Set Y}

/-- If the sizes of the fibres tend to infinity on a set, the full dichotomy
forces the unrestricted test for every array in that set. -/
theorem FullAt.capture_of_growing_fibres (h : FullAt x) (hf : IsInducing f)
    (hg : ∀ n : ℕ, {z ∈ E | ¬ Nonempty (Fin n ↪ (f ⁻¹' {z}))}.Finite)
    {s : ℕ → Set Y} (hs : Rows (f x) s) (hE : ∀ i, s i ⊆ E) (ht : HasFull (f x) s) :
    ∃ A, Converges (f x) A ∧ Captures s A .half := by
  let F (i : ℕ) := {z ∈ E | ¬ Nonempty (Fin (i + 1) ↪ (f ⁻¹' {z}))}
  let t i := s i \ F i
  have hr : Rows (f x) t := fun i ↦ ⟨(hs i).1.mono sdiff_subset,
    (hs i).2.1.sdiff (hg (i + 1)), (hs i).2.2.subset sdiff_subset⟩
  have hm : FitsFibres f t := fits_of_deadlines fun i z hz ↦
    not_not.mp fun hn ↦ hz.2 ⟨hE i hz.1, hn⟩
  have hh : HasFull (f x) t := ht.reindex hs injective_id fun _ ↦ sdiff_subset
  obtain ⟨A, ha, hc⟩ := (fullAt_iff_fibres hf).mp h t hr hm hh
  change {i | (t i \ A).Finite}.Infinite at hc
  refine ⟨A, ha, hc.mono ?_⟩
  intro i hi
  exact ((hg (i + 1)).union hi).subset fun _ hz ↦
    or_iff_not_imp_left.mpr fun hn ↦ ⟨⟨hz.1, hn⟩, hz.2⟩

/-- With the ordinary dichotomy in the target and bounded sizes outside E,
diverging sizes on E require exactly the unrestricted test there. -/
theorem FullAt.iff_unrestricted_on (h : FullAt (f x)) (hf : IsInducing f)
    {d : ℕ} (hb : ∀ z ∉ E, Nonempty ((f ⁻¹' {z}) ↪ Fin d))
    (hg : ∀ n : ℕ, {z ∈ E | ¬ Nonempty (Fin n ↪ (f ⁻¹' {z}))}.Finite) :
    FullAt x ↔ ∀ s, Rows (f x) s → (∀ i, s i ⊆ E) → HasFull (f x) s →
      ∃ A, Converges (f x) A ∧ Captures s A .half :=
  ⟨fun hx _ ↦ hx.capture_of_growing_fibres hf hg, fun hx ↦
    (h.iff_fibres_on hf hb).mpr fun s hs he _ ↦ hx s hs he⟩

omit [TopologicalSpace Y] in
private theorem finite_copies_on (hE : E.Countable) :
    ∃ w : Y → ℕ, (∀ z ∉ E, w z = 0) ∧ ∀ n, {z ∈ E | w z < n}.Finite := by
  classical
  obtain ⟨g, hg⟩ := countable_iff_exists_injOn.mp hE
  let w (z) := if z ∈ E then g z else 0
  have hi : InjOn w E := by
    intro a ha b hb h
    apply hg ha hb
    simpa only [w, ite_eq_left ha, ite_eq_left hb] using h
  refine ⟨w, fun _ hz ↦ ite_eq_right hz, fun n ↦ ?_⟩
  exact Set.Finite.of_injOn (f := w) (fun _ h ↦ h.2) (hi.mono (sep_subset E _)) (finite_Iio n)

/-- Finite-to-one inducing surjections suffice to test unrestricted fullness.
One may even restrict to maps with at most countably many nonsingleton fibres. -/
theorem unrestrictedFull_iff_finite_inducing :
    UnrestrictedFullTransversalDichotomy Y ↔
      ∀ (Z : Type u) [TopologicalSpace Z] (g : Z → Y), IsInducing g → Surjective g →
        (∀ z, (g ⁻¹' {z}).Finite) → {z | ¬(g ⁻¹' {z}).Subsingleton}.Countable →
        FullTransversalDichotomy Z := by
  refine ⟨fun h _ _ _ hi _ _ _ ↦ (h.of_inducing hi).full, fun h ↦ ⟨?_⟩⟩
  intro y s hs ht
  let D := ⋃ i, s i
  have hD : D.Countable := countable_iUnion fun i ↦ (hs i).1
  obtain ⟨w, hw, hb⟩ := finite_copies_on hD
  let Z := Σ z, Fin (w z + 1)
  let g : Z → Y := Sigma.fst
  let : TopologicalSpace Z := .induced g inferInstance
  have hg : IsInducing g := .induced _
  have he (z) := (slots w z).some
  have hc : {z | ¬(g ⁻¹' {z}).Subsingleton}.Countable := by
    refine hD.mono ?_
    intro z hz
    by_contra hn
    have : Subsingleton (Fin (w z + 1)) := by
      rw [hw z hn]
      exact ⟨fun a b ↦ Fin.ext (by omega)⟩
    exact hz ((subsingleton_coe _).mp (he z).symm.injective.subsingleton)
  have hh := h Z g hg (fun z ↦ ⟨⟨z, 0⟩, rfl⟩)
    (fun z ↦ Finite.of_equiv _ (he z)) hc
  have hlarge (n : ℕ) : {z ∈ D | ¬ Nonempty (Fin n ↪ (g ⁻¹' {z}))}.Finite := by
    refine (hb n).subset fun z hz ↦ ⟨hz.1, lt_of_not_ge ?_⟩
    exact fun hn ↦ hz.2 ⟨(Fin.castLEEmb (hn.trans (Nat.le_succ _))).trans (he z).toEmbedding⟩
  exact (hh.out ⟨y, 0⟩).capture_of_growing_fibres hg hlarge hs (subset_iUnion s) ht

end TopologyByExample.Alpha
