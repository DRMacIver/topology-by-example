/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.StrongAction
public import TopologyByExample.Theorems.Banach.Reflexivity.Basic
public import TopologyByExample.Theorems.Consolidated.ReflexiveRepresentability
import Mathlib.Algebra.BigOperators.Group.List.Lemmas

/-!
# Permuting commuting sequences in reflexive representations

Consider a family of commuting sequences and any two words in those
sequences related by a permutation. The two products can be evaluated
at increasing index lists so as to agree arbitrarily closely on finitely
many matrix coefficients. The key observation is that the corresponding
weak operator limits commute.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology Function
open TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.Banach.StrongLinearAction

variable {G V : Type*} [Group G] [TopologicalSpace G] [NormedAddCommGroup V]
  [NormedSpace ℝ V] (π : StrongLinearAction G V)

/-- The action as a monoid homomorphism into the bounded operators. -/
def operator : G →* (V →L[ℝ] V) where
  toFun g := (π.act g).toContinuousLinearMap
  map_one' := ContinuousLinearMap.ext π.one_act
  map_mul' a b := ContinuousLinearMap.ext (π.mul_act a b)

/-- The acting operators are contractions, including in the trivial space. -/
theorem norm_operator_le (g : G) : ‖π.operator g‖ ≤ 1 :=
  ContinuousLinearMap.opNorm_le_bound _ zero_le_one fun x ↦ by
    change ‖π.act g x‖ ≤ 1 * ‖x‖
    rw [one_mul, LinearIsometry.norm_map]

variable {κ ι : Type*} [Finite ι]

private theorem word_approx (a : κ → ℕ → G) (P : κ → V →L[ℝ] V)
    (hP : ∀ i (f : StrongDual ℝ V) (x : V),
      Tendsto (fun n ↦ f (π.operator (a i n) x)) (hyperfilter ℕ) (𝓝 (f (P i x))))
    (w : List κ) (u : ι → V) (f : ι → StrongDual ℝ V) (ε : ι → ℝ) (hε : ∀ j, 0 < ε j) :
    ∃ ns : List ℕ, ns.length = w.length ∧ ns.Pairwise (· < ·) ∧
      ∀ j, |π.coefficient (u j) (f j) (wordProd (w.map a) ns) -
        f j ((w.map P).prod (u j))| < ε j := by
  let T (i : κ) : (ℕ → V →L[ℝ] V) × (V →L[ℝ] V) :=
    (π.operator ∘ a i, P i)
  have hF (N : ℕ) : ∀ᶠ n in (hyperfilter ℕ : Filter ℕ), N < n :=
    hyperfilter_le_cofinite (by rw [Nat.cofinite_eq_atTop]; exact eventually_gt_atTop N)
  obtain ⟨ns, hlen, -, hs, h⟩ :=
    exists_list_forall_abs_sub_lt hF (w.map T) (by
      intro p hp
      obtain ⟨i, -, rfl⟩ := List.mem_map.mp hp
      exact hP i) f u ε hε 1 0
  refine ⟨ns, (hlen.trans (List.length_map ..)), hs, fun j ↦ ?_⟩
  change |f j (π.operator (wordProd (w.map a) ns) (u j)) - _| < _
  rw [map_wordProd, List.map_map]
  simp only [List.map_map] at h
  exact h j

/-- The same finitely many matrix coefficients can be approximated on two
permutations of a word, evaluated at strictly increasing indices. -/
theorem exists_permuted_words (hV : IsReflexive V) (a : κ → ℕ → G)
    (ha : ∀ i j n m, Commute (a i n) (a j m)) {w z : List κ} (hw : w.Perm z)
    (u : ι → V) (f : ι → StrongDual ℝ V) (ε : ι → ℝ) (hε : ∀ j, 0 < ε j) :
    ∃ ns ms : List ℕ, ns.length = w.length ∧ ns.Pairwise (· < ·) ∧
      ms.length = z.length ∧ ms.Pairwise (· < ·) ∧
      ∀ j, |π.coefficient (u j) (f j) (wordProd (w.map a) ns) -
        π.coefficient (u j) (f j) (wordProd (z.map a) ms)| < ε j := by
  choose P hP using fun i ↦ exists_forall_tendsto_dual_apply hV (hyperfilter ℕ)
    (π.operator ∘ a i) fun _ ↦ π.norm_operator_le _
  have hc (i j : κ) : Commute (P i) (P j) := by
    apply commute_of_forall_tendsto_dual_apply (hP i) (hP j)
    exact fun n m ↦ (ha i j n m).map π.operator
  have he := (hw.map P).prod_eq' (List.pairwise_map.mpr (List.pairwise_of_forall hc))
  obtain ⟨ns, hn, hn', hu⟩ :=
    π.word_approx a P hP w u f (fun j ↦ ε j / 2) (fun j ↦ half_pos (hε j))
  obtain ⟨ms, hm, hm', hv⟩ :=
    π.word_approx a P hP z u f (fun j ↦ ε j / 2) (fun j ↦ half_pos (hε j))
  refine ⟨ns, ms, hn, hn', hm, hm', fun j ↦ ?_⟩
  rw [he] at hu
  exact lt_of_le_of_lt (abs_sub_le _ _ _) ((add_lt_add (hu j)
    ((abs_sub_comm ..).trans_lt (hv j))).trans_eq (add_halves _))

end TopologyByExample.Banach.StrongLinearAction
