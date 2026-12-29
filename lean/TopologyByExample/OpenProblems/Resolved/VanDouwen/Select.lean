/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.VanDouwen.Marks

/-!
# Choosing the next sequence

Whenever the vectors outside the truncation still accumulate at zero,
choose a sequence in that set converging for the current filter. Using
the discrete row projections we can make the row supports of successive
terms lie in successive disjoint finite intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.VanDouwen

open TopologicalSpace
open Cardinal hiding univ

theorem choose_marks {l : Filter G} [l.IsCountablyGenerated] (hl : l ≤ 𝓝 0)
    {A : Set G} {f : ℕ → ℕ} (ha : ∃ᶠ x in l, x ∈ A ∧ ¬ Short f x) :
    ∃ z : ℕ → G, (∀ i, z i ∈ A) ∧ Tendsto z atTop l ∧ Nonempty (Marks f z) := by
  classical
  obtain ⟨V,hv⟩ := l.exists_antitone_basis
  have step (i m : ℕ) : ∃ x ∈ A, x ∈ V i ∧ ∃ r k n : ℕ, m ≤ r ∧ r < n ∧ f r ≤ k ∧
      x.val.2 r k ≠ 0 ∧ (∀ j < m, x.val.2 j = 0) ∧ (∀ j ≥ n, x.val.2 j = 0) := by
    have hz (j : ℕ) : ∀ᶠ x in l, (x : G).val.2 j = 0 := by
      have h : Continuous (fun x : G ↦ x.val.2 j) :=
        (continuous_apply j).comp (continuous_snd.comp continuous_subtypeVal)
      exact hl ((isOpen_discrete ({0} : Set D)).preimage h |>.mem_nhds rfl)
    have he : ∀ᶠ x in l, x ∈ V i ∧ ∀ j < m, (x : G).val.2 j = 0 :=
      (show ∀ᶠ x in l, x ∈ V i from hv.mem i).and
        ((eventually_all_finite (finite_Iio m)).mpr fun j _ ↦ hz j)
    obtain ⟨x,⟨hx,hn⟩,hxv,hm⟩ := (ha.and_eventually he).exists
    unfold Short at hn
    push Not at hn
    obtain ⟨r,k,hk,hxk⟩ := hn
    obtain ⟨N,hN⟩ := eventual_row_bound x
    refine ⟨x,hx,hxv,r,k,max (r+1) N,?_,Nat.lt_of_succ_le (le_max_left _ _),hk,hxk,hm,
      fun j hj ↦ hN j (le_of_max_le_right hj)⟩
    exact le_of_not_gt fun hr ↦ hxk (by rw [hm r hr]; rfl)
  choose x hx hvx r k n h₁ h₂ hk hh hs ht using step
  let b : ℕ → ℕ := Nat.rec 0 n
  have hg : StrictMono b := strictMono_nat_of_lt_succ fun i ↦
    (h₁ i (b i)).trans_lt (h₂ i (b i))
  let z (i : ℕ) := x i (b i)
  let p (i : ℕ) := r i (b i)
  let q (i : ℕ) := k i (b i)
  refine ⟨z,fun i ↦ hx i (b i),hv.tendsto (fun i ↦ hvx i (b i)),
    ⟨⟨p,q,fun i ↦ (hg.id_le i).trans (h₁ i (b i)),fun i ↦ hk i (b i),?_⟩⟩⟩
  intro i j
  constructor
  · intro h
    rcases lt_trichotomy i j with hij | hij | hij
    · have he : p i < b j := (h₂ i (b i)).trans_le (hg.monotone hij)
      exact (h (by unfold z; rw [hs j (b j) _ he]; rfl)).elim
    · exact hij
    · have he : n j (b j) ≤ p i := (hg.monotone hij).trans (h₁ i (b i))
      exact (h (by unfold z; rw [ht j (b j) _ he]; rfl)).elim
  · rintro rfl
    exact hh i (b i)

end TopologyByExample.OpenProblems.Resolved.VanDouwen
