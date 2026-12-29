/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Active

/-!
# Simultaneous separation of subgroups of bounded index

At one step choose a parameter detecting the map on every current
subgroup, even after prescribed translations. The finite cover lemma
leaves finitely many smaller subgroups. Each step strictly decreases
the bound on the relative index.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

variable {D E : Type} [AddCommGroup D] [AddCommGroup E] {f : D → E}
    {U : Set (Dual E)}

theorem Active.probes_aux (h : Active f) (ho : IsOpen U) (hn : U.Nonempty)
    (n : ℕ) {A : Type} [Finite A] (L : A → AddSubgroup D) (hl : ∀ i, (L i).FiniteIndex)
    (w : A → Fin n → Dual E) :
    ∃ b : Fin n → Dual E, (∀ j, b j ∈ U) ∧
      ∀ i (M : AddSubgroup D), M ≤ L i → 0 < M.relIndex (L i) → M.relIndex (L i) ≤ n →
        (∀ x ∈ M, ∀ j, (b j + w i j) (f x) = 0) → False := by
  induction n generalizing A with
  | zero =>
    exact ⟨0, fun j ↦ Fin.elim0 j, fun _ _ _ hp hle _ ↦ hp.not_ge hle⟩
  | succ n ih =>
    obtain ⟨a, ha, hne⟩ := h.simultaneous L hl (fun i ↦ w i 0) ho hn
    have step (i) := @shrink D _ _ (h.local_test (a + w i 0)) (L i) (hl i) (hne i)
    choose S hs hS hM using step
    let B := Σ i, S i
    have (i : A) : Finite (S i) := (hs i).to_subtype
    let P (j : B) : AddSubgroup D := j.2.val
    have hp (j : B) : (P j).FiniteIndex := (hS j.1 _ j.2.property).1
    obtain ⟨b, hb, hh⟩ := ih P hp (fun j k ↦ w j.1 k.succ)
    refine ⟨Fin.cons a b, ?_, fun i M hle hpos hlt hz ↦ ?_⟩
    · intro j
      cases j using Fin.cases with
      | zero => exact ha
      | succ j => exact hb j
    obtain ⟨J, hj, hJ⟩ := hM i M hle (fun x hx ↦ hz x hx 0)
    obtain ⟨hp', hlt'⟩ := decrease hJ (hS i _ hj).2 hpos
    exact hh ⟨i, J, hj⟩ M hJ hp' (show M.relIndex J ≤ n by omega)
      (fun x hx k ↦ by simpa using hz x hx k.succ)

/-- No subgroup of index at most n annihilates all the specified probes
after composition with the given map. -/
def Detect (f : D → E) (n : ℕ) (b : Fin n → Dual E) :=
  ∀ M : AddSubgroup D, M.FiniteIndex → M.index ≤ n →
    (∀ x ∈ M, ∀ j, b j (f x) = 0) → False

theorem Active.probes (h : Active f) (ho : IsOpen U) (hn : U.Nonempty)
    (n : ℕ) {A : Type} [Finite A] (w : A → Fin n → Dual E) :
    ∃ b : Fin n → Dual E, (∀ j, b j ∈ U) ∧ ∀ i, Detect f n (b + w i) := by
  obtain ⟨b, hb, he⟩ := h.probes_aux ho hn n (fun _ ↦ ⊤) (fun _ ↦ inferInstance) w
  exact ⟨b, hb, fun i M hm hle h' ↦ he i M le_top
    (by rw [AddSubgroup.relIndex_top_right]; exact AddSubgroup.index_pos)
    (by rwa [AddSubgroup.relIndex_top_right]) h'⟩

end TopologyByExample.OpenProblems.Resolved.BohrLocal
