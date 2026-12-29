/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrUncountable.Lift
public import TopologyByExample.OpenProblems.Resolved.BohrUncountable.Pairing
public import TopologyByExample.OpenProblems.Resolved.BohrUncountable.Petals

/-!
# Simultaneous finite tests on many vectors

Select one tuple per assignment. For each input vector there is a
finite box of assignments where all selected tuples take prescribed
values on the vector. On an uncountable family these values agree, and
the boxes have a common point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrUncountable

open BohrRetract BohrEmbedding

variable {I D A : Type} [AddCommGroup D] {f : D → Two I}

theorem boxes (hD : ∀ x : D, 4 • x = 0) (hf : Matches f) (v : A → D) :
    ∃ (n : ℕ) (y : Fin n → Dual D) (σ : (I → ZMod 2) → Fin n → Dual D),
      ∀ i, ∃ (z : I → ZMod 2) (T : Finset I), ∀ b, (∀ j ∈ T, b j = z j) →
        (b, σ b) ∈ rel f n ∧ samples hD (σ b) (v i) = samples hD y (v i) := by
  obtain ⟨n, hn⟩ := has_interior hD hf
  obtain ⟨y, σ, h⟩ := select (rel_closed hD f n).isCompact hn
  refine ⟨n, y, σ, fun i ↦ ?_⟩
  let U := {z : Fin n → Dual D | samples hD z (v i) = samples hD y (v i)}
  have hu : U ∈ 𝓝 y := by
    have h' : ∀ᶠ z in 𝓝 y, ∀ j : Fin n, z j (v i) = y j (v i) :=
      Filter.eventually_all.mpr fun j ↦ (continuous_apply j).continuousAt.tendsto.eventually
        (eval_fixed hD (v i) (y j))
    exact h'.mono fun _ he ↦ funext fun j ↦ Subtype.ext (he j)
  obtain ⟨W, ho, hm, hw⟩ := h U hu
  obtain ⟨z, T, hz⟩ := finite_box ho hm
  exact ⟨z, T, fun b hb ↦ hw b (hz b hb)⟩

theorem separation [Uncountable A] (hD : ∀ x : D, 4 • x = 0) (hf : Matches f) (v : A → D) :
    ∃ (S : Set A) (T : A → Finset I) (R : Finset I), Uncountable S ∧
      (∀ j ∈ S, ∀ k ∈ S, j ≠ k → ∀ i ∈ T j, i ∈ T k → i ∈ R) ∧
      ∀ i, ∃ L : AddSubgroup D, (∀ j ∈ S, ∀ k ∈ S, i ∉ T j → i ∉ T k → v j - v k ∈ L) ∧
        ∀ x ∈ L, f x i = f 0 i := by
  classical
  obtain ⟨n, y, σ, h⟩ := boxes hD hf v
  choose z T hT using h
  obtain ⟨S, hs, R, b, c, hc, hR⟩ := petals T z (fun j ↦ samples hD y (v j))
  refine ⟨S, T, R, hs, hR, fun i ↦ ?_⟩
  let u := b + Pi.single i (1 : ZMod 2)
  have hu (j) (hj : j ∈ S) (hi : i ∉ T j) : ∀ k ∈ T j, u k = z j k := by
    intro k hk
    have hne : k ≠ i := by rintro rfl; contradiction
    simp [u, Pi.single_eq_of_ne hne, (hc j hj).2 k hk]
  let L := K (σ b) ⊓ K (σ u)
  by_cases hex : ∃ j ∈ S, i ∉ T j
  · obtain ⟨j, hj, hji⟩ := hex
    refine ⟨L, fun k hk l hl hki hli ↦ ?_, fun x hx ↦ ?_⟩
    · have eq (a) (p : ∀ t ∈ T k, a t = z k t) (q : ∀ t ∈ T l, a t = z l t) :
          v k - v l ∈ K (σ a) :=
        same_samples (((hT k a p).2.trans (hc k hk).1).trans
          ((hT l a q).2.trans (hc l hl).1).symm)
      exact ⟨eq b (hc k hk).2 (hc l hl).2, eq u (hu k hk hki) (hu l hl hli)⟩
    have h₀ := (hT j b (hc j hj).2).1 x hx.1
    have h₁ := (hT j u (hu j hj hji)).1 x hx.2
    rw [show u = b + Pi.single i 1 from rfl, pair_add, h₀, zero_add, Finsupp.sub_apply,
      sub_eq_zero] at h₁
    exact h₁
  exact ⟨⊥, fun j hj _ _ hi _ ↦ (hex ⟨j, hj, hi⟩).elim, fun x hx ↦ by rw [show x = 0 from hx]⟩

end TopologyByExample.OpenProblems.Resolved.BohrUncountable
