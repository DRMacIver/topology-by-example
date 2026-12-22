/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftTransport
import TopologyByExample.Theorems.ShiftCancel

/-!
# Acyclicity along an ascending sequence of subgroups

In each degree, cycles modulo any given stage bound modulo a uniform
later stage. This stronger induction hypothesis lets the homotopy for a
commuting conjugate use one larger stage at each step. Every cycle
modulo the union already comes from a single stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Copies

open CWComplexes.CyclicChains

universe u

variable {G : Type u} [Group G] (A : ℕ → Type u) [∀ n, MulAction G (A n)]
  [∀ n, IsCancelSMul G (A n)] (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ))
  (dd : ∀ n z, d n (d (n + 1) z) = 0)
  (de : ∀ n (g : G) z, d n (translate g z) = translate g (d n z))
  (h0 : ∀ z, z ∈ LinearMap.range (d 0) ↔ augmentation (A 0) z = 0)
  (hp : ∀ n z, d n z = 0 → z ∈ LinearMap.range (d (n + 1)))

include dd de h0 hp in
/-- A single later stage suffices for all fillings in a fixed degree. -/
theorem stage_fills (T : Stages G) (n i : ℕ) :
    ∃ j ≥ i, FillsTo A d (T.H i) (T.H j) n := by
  induction n using Nat.strong_induction_on generalizing i with
  | ind n ih =>
  have steps (m l : ℕ) : ∃ j ≥ l, m < n → FillsTo A d (T.H l) (T.H j) m := by
    by_cases hm : m < n
    · obtain ⟨j, hj, h⟩ := ih m hm l
      exact ⟨j, hj, fun _ ↦ h⟩
    exact ⟨l, le_rfl, fun h ↦ (hm h).elim⟩
  choose nextStage hle hf using steps
  let f : ℕ → ℕ := Nat.rec i nextStage
  have mono : Monotone f := monotone_nat_of_le_succ fun m ↦ hle m (f m)
  let r := f n
  have hir : i ≤ r := mono (Nat.zero_le n)
  let a := T.a r
  let K (m : ℕ) := conjugateStage a (T.H (f m))
  have inc : Monotone K := fun _ _ h ↦ Subgroup.map_mono (T.mono (mono h))
  have incl : T.H r ≤ T.H (r + 1) := T.mono (Nat.le_succ r)
  have ha : a ∈ T.H (r + 1) := T.ha r
  refine ⟨r + 1, hir.trans (Nat.le_succ r), ?_⟩
  refine shift_cancel A d dd de h0 hp (T.H i) (T.H (r + 1)) K inc n a (T.b r)
    ((T.mono hir).trans incl) ?_ ha (T.hb r) ?_ ?_ ?_ ?_ ?_
  · intro k hk
    obtain ⟨x, hx, rfl⟩ := mem_conjugateStage.mp hk
    exact mul_mem (mul_mem ha (incl hx)) (inv_mem ha)
  · intro h hh k hk
    obtain ⟨x, hx, rfl⟩ := mem_conjugateStage.mp hk
    exact T.comm r h (T.mono hir hh) x hx
  · apply Subgroup.disjoint_def.mpr
    intro k hk hk'
    obtain ⟨x, hx, rfl⟩ := mem_conjugateStage.mp hk'
    rw [T.disj r x hx (T.mono hir hk), mul_one, mul_inv_cancel]
  · exact fun h hh ↦ mem_conjugateStage.mpr ⟨h, hh, rfl⟩
  · exact fun h hh ↦ T.diag r h (T.mono hir hh)
  · exact fun m hm ↦ (hf m (f m) hm).conjugate a de

include dd de h0 hp in
/-- Every positive cycle modulo the union of the stages bounds modulo their union. -/
theorem Stages.fills (T : Stages G) (L : Subgroup G)
    (exhaust : ∀ x, x ∈ L ↔ ∃ i, x ∈ T.H i) (n : ℕ) :
    Fills A d L n := by
  intro z hz
  obtain ⟨i, hi⟩ := T.relation_stage L exhaust hz
  obtain ⟨j, -, h⟩ := stage_fills A d dd de h0 hp T n i
  obtain ⟨w, hw⟩ := h z hi
  exact ⟨w, rels_mono (show T.H j ≤ L from fun x hx ↦ (exhaust x).mpr ⟨j, hx⟩) hw⟩

include dd de h0 hp in
/-- Every positive cycle modulo the kernel bounds modulo the kernel. -/
theorem kernel_fills (T : ShiftExtension G) (n : ℕ) :
    Fills A d T.p.ker n :=
  T.toStages.fills A d dd de h0 hp _ T.exhaust n

end TopologyByExample.Copies
