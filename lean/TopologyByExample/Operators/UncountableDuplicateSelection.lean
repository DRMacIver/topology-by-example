/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.UncountableDuplicate
public import TopologyByExample.Theorems.StrongFrechetUrysohn
import Mathlib.Tactic.TypeStar

/-!
# Strong and strict selection in duplicates with uncountable fibres

When projecting a set near an original point, keep the target itself
only if it still has a lift after any finite set of leaves is deleted.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample.UncountableDuplicate

variable {X : Type*}

private def projectAt (x : X) (A : Set (Space X)) : Set X :=
  {y | ∀ s : Finset (Space X), ∃ p ∈ A, proj p = y ∧ (y = x → p = root x ∨ p ∉ s)}

private theorem projectAt_mono (x : X) : Monotone (projectAt x) := by
  intro A B h y hy s
  obtain ⟨p, hp, he, hh⟩ := hy s
  exact ⟨p, h hp, he, hh⟩

variable [TopologicalSpace X] [T1Space X]

private theorem closure_projectAt {x : X} {A : Set (Space X)} (h : root x ∈ closure A) :
    x ∈ closure (projectAt x A) := by
  rw [mem_closure_iff]
  intro U ho hx
  by_cases he : ∃ p ∈ A, proj p ∈ U ∧ proj p ≠ x
  · obtain ⟨p, hp, hu, hn⟩ := he
    exact ⟨proj p, hu, fun _ ↦ ⟨p, hp, rfl, fun e ↦ (hn e).elim⟩⟩
  refine ⟨x, hx, fun s ↦ ?_⟩
  have hf : ((s : Set (Space X)) \ {root x}).Finite := s.finite_toSet.sdiff
  obtain ⟨p, ⟨hp, hs⟩, hm⟩ := mem_closure_iff.mp h _
    ((ho.preimage continuous_proj).sdiff hf.isClosed) ⟨hx, fun e ↦ e.2 rfl⟩
  exact ⟨p, hm, by_contra fun hn ↦ he ⟨p, hm, hp, hn⟩, fun _ ↦
    or_iff_not_imp_left.mpr fun hn hps ↦ hs ⟨hps, hn⟩⟩

private theorem lift_selection {A : ℕ → Set (Space X)} {x : X}
    (h : ∃ v : ℕ → X, (∀ n, v n ∈ projectAt x (A n)) ∧ Tendsto v atTop (𝓝 x)) :
    ∃ u : ℕ → Space X, (∀ n, u n ∈ A n) ∧ Tendsto u atTop (𝓝 (root x)) := by
  classical
  obtain ⟨v, hv, ht⟩ := h
  choose pick hp he hf using fun n s ↦ hv n s
  let S : ℕ → Finset (Space X) := Nat.rec ∅ fun n s ↦ insert (pick n s) s
  let u (n : ℕ) := pick n (S n)
  have hS : Monotone S := monotone_nat_of_le_succ fun _ ↦ Finset.subset_insert _ _
  have hu (n : ℕ) : u n ∈ S (n + 1) := Finset.mem_insert_self _ _
  have hproj (n : ℕ) : proj (u n) = v n := he _ _
  have havoid (d : Tag X) : ∀ᶠ n in atTop, u n ≠ leaf d := by
    by_cases hd : proj (leaf d) = x
    · by_cases hm : ∃ m, u m = leaf d
      · obtain ⟨m, hm⟩ := hm
        filter_upwards [eventually_ge_atTop (m + 1)] with n hn hnd
        have hvn : v n = x := (hproj n).symm.trans (hnd ▸ hd)
        rcases hf n (S n) hvn with hr | hne
        · exact coe_ne_infty d (congrArg tag (hnd.symm.trans hr))
        have hmn : u m ∈ S n := hS hn (hu m)
        rw [hm, ← hnd] at hmn
        exact hne hmn
      exact Eventually.of_forall fun n hn ↦ hm ⟨n, hn⟩
    filter_upwards [ht (isClosed_singleton.isOpen_compl.mem_nhds
      (show x ∈ ({proj (leaf d)} : Set X)ᶜ from Ne.symm hd))] with n hn hnd
    exact hn ((hproj n).symm.trans (congrArg proj hnd))
  have htag : Tendsto (tag ∘ u) atTop (𝓝 ∞) := by
    refine hasBasis_nhds_infty.tendsto_right_iff.mpr fun K hk ↦ ?_
    filter_upwards [(eventually_all_finite hk.2.finite_of_discrete).mpr
      (fun d _ ↦ havoid d)] with n hn
    cases h : tag (u n) using OnePoint.rec with
    | infty => exact Or.inr h
    | coe d => exact Or.inl ⟨d, fun hd ↦ hn d hd (eq_leaf h), h.symm⟩
  have ht' : Tendsto (proj ∘ u) atTop (𝓝 x) := by rwa [show proj ∘ u = v from funext hproj]
  exact ⟨u, fun n ↦ hp n (S n), tendsto_subtype_rng.mpr (ht'.prodMk_nhds htag)⟩

omit [T1Space X] in
private theorem select_leaf {A : ℕ → Set (Space X)} {d : Tag X}
    (h : ∀ n, leaf d ∈ closure (A n)) :
    ∃ u : ℕ → Space X, (∀ n, u n ∈ A n) ∧ Tendsto u atTop (𝓝 (leaf d)) := by
  refine ⟨fun _ ↦ leaf d, fun n ↦ ?_, tendsto_const_nhds⟩
  obtain ⟨_, rfl, hm⟩ := mem_closure_iff.mp (h n) _ (clopen_leaf d).isOpen rfl
  exact hm

/-- Strong selection is invariant under this duplication of a T₁ space. -/
theorem strong_iff :
    StronglyFrechetUrysohn (Space X) ↔ StronglyFrechetUrysohn X := by
  refine ⟨fun h ↦ h.inducing embedding.isEmbedding.isInducing, fun h A p hd hp ↦ ?_⟩
  rcases cases_point p with ⟨x, rfl⟩ | ⟨d, rfl⟩
  · exact lift_selection (h (fun n ↦ projectAt x (A n)) x
      (fun _ _ he ↦ projectAt_mono x (hd he)) fun n ↦ closure_projectAt (hp n))
  exact select_leaf hp

/-- Strict selection is invariant under this duplication of a T₁ space. -/
theorem strict_iff :
    StrictlyFrechetUrysohn (Space X) ↔ StrictlyFrechetUrysohn X := by
  refine ⟨fun h ↦ h.inducing embedding.isEmbedding.isInducing, fun h A p hp ↦ ?_⟩
  rcases cases_point p with ⟨x, rfl⟩ | ⟨d, rfl⟩
  · exact lift_selection (h (fun n ↦ projectAt x (A n)) x fun n ↦ closure_projectAt (hp n))
  exact select_leaf hp

end TopologyByExample.UncountableDuplicate
