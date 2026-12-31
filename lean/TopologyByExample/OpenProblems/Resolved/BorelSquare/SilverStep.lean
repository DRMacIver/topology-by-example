/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BorelSquare.SilverInterval

/-!
# Selecting through one countable Borel matrix

Apply the interval tests to finite sets exhausting the earlier points,
together with finite prefix changes of one endpoint. The sparse refinement
both meets the required bounds on free positions and ensures eventual
membership for all subsequent points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.SilverSelection

open TopologicalSpace

open GammaPair
open scoped MeasureTheory

/-- Every finite subset is covered in each row. -/
def Covers (U : ℕ → ℕ → Set Bits) (S : Set Bits) : Prop :=
  ∀ n (F : Set Bits), F.Finite → F ⊆ S → ∃ k, F ⊆ U n k

/-- A choice in each row eventually contains every point. -/
def Chosen (U : ℕ → ℕ → Set Bits) (S : Set Bits) : Prop :=
  ∃ f : ℕ → ℕ, ∀ x ∈ S, ∀ᶠ n in atTop, x ∈ U n (f n)

private theorem intervals {p : Pattern} {U : ℕ → ℕ → Set Bits} {D : Set Bits}
    (hd : D.Countable) (hc : ∀ n k, Controls p (U n k))
    (h : Covers U (D ∪ variants (p.point false))) :
    ∃ (f : ℕ → ℕ → ℕ) (l : ℕ → ℕ),
      (∀ x ∈ D, ∀ᶠ n in atTop, ∀ m, x ∈ U n (f n m)) ∧
      ∀ n m, n ≤ m → ∀ x : Bits, (∀ i ≥ m, i ∉ p.free → x i = p.base i) →
        (∀ i ≥ m, i < l m → x i = p.point false i) → x ∈ U n (f n m) := by
  obtain ⟨E, hf, hs, he⟩ := exhaustion hd
  have hp (m) : prefixVariants (p.point false) m ⊆ variants (p.point false) :=
    fun _ hy ↦ eventually_atTop.mpr ⟨m, hy⟩
  choose f hsub using fun n m ↦ h n (E n ∪ prefixVariants (p.point false) m)
    ((hf n).union (prefixVariants_finite _ m)) (union_subset_union (hs n) (hp m))
  choose L hL using fun n m ↦ hc n (f n m) m (subset_union_right.trans (hsub n m))
  let l (m : ℕ) := (Finset.range (m + 1)).sup fun n ↦ L n m
  refine ⟨f, l, fun x hx ↦ (he x hx).mono fun n hn m ↦ hsub n m (Or.inl hn),
    fun n m hnm x hx hx' ↦ hL n m x hx fun i hi hi' ↦ hx' i hi (hi'.trans_le ?_)⟩
  exact Finset.le_sup (f := fun n ↦ L n m) (Finset.mem_range.mpr (Nat.lt_succ_of_le hnm))

/-- A refinement meeting the selection requirement if it remains applicable,
and simultaneously pushing the free positions past the prescribed function. -/
theorem refine_step (p : Pattern) (U : ℕ → ℕ → Set Bits)
    (hb : ∀ n k, MeasurableSet[borel Bits] (U n k)) {D : Set Bits}
    (hd : D.Countable) (g : ℕ → ℕ) :
    ∃ q : Pattern, q.Refines p ∧ q.Thin g ∧
      (Covers U (D ∪ variants (q.point false)) → Chosen U (D ∪ {x | q.Admits x})) := by
  obtain ⟨r, hr, hc⟩ := control_matrix p U hb
  by_cases h : Covers U (D ∪ variants (r.point false))
  · obtain ⟨f, l, hf, hl⟩ := intervals hd hc h
    obtain ⟨q, k, hq, -, heq, hk, ht, hgap⟩ := r.sparse false fun i ↦ max (l i) (g i)
    refine ⟨q, hq.trans hr, ht.mono fun _ ↦ le_max_right _ _,
      fun _ ↦ ⟨fun n ↦ f n (k n), ?_⟩⟩
    rintro x (hx | hx)
    · exact (hf x hx).mono fun n hn ↦ hn (k n)
    obtain ⟨N, hN⟩ := eventually_atTop.mp ((hq.admits hx).and hx)
    filter_upwards [eventually_ge_atTop N] with n hn
    refine hl n (k n) (hk.id_le n) x (fun i hi ↦ (hN i ((hn.trans (hk.id_le n)).trans hi)).1)
      (fun i hi hil ↦ ?_)
    have hfree := hgap n i hi (hil.trans_le (le_max_left _ _))
    exact ((hN i ((hn.trans (hk.id_le n)).trans hi)).2 hfree).trans (congrFun heq i)
  obtain ⟨q, -, hq, heq, -, -, ht, -⟩ := r.sparse false g
  exact ⟨q, hq.trans hr, ht, fun h' ↦ (h (heq ▸ h')).elim⟩

end TopologyByExample.OpenProblems.Resolved.SilverSelection
