/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Patch
public import TopologyByExample.OpenProblems.Resolved.BohrLocal.Letters

/-!
# A family of rows indexed by an additive parameter

A monochromatic product line gives the same slots for all pairs
of letters. The row at their sum thus splits into a function of
the first letter and a function of the second.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.BohrLocal

open BohrRetract (Dual K bundle mem_K eval_continuous split_character decrease overgroups extend)
open scoped BohrRetract
open BohrEmbedding (Matches)

variable {D E X : Type} [AddCommGroup D] [AddCommGroup E] [AddCommGroup X]
    {r : D → E} {N m k l : ℕ}

/-- A family of good rows with additive dependence up to translation. -/
structure Pattern (r : D → E) (n : ℕ) (F : X →+ Dual E) (l : ℕ) where
  /-- The base character for the affine family. -/
  b : Dual E
  /-- The chosen row of domain characters at each parameter. -/
  W : Dual E → Fin l → Dual D
  small : (K (W b)).index ≤ n
  good : ∀ x : X, Good r (b + F x) (W (b + F x))
  affine : ∃ u v : X → Fin l → Dual D, ∀ x y, W (b + F (x + y)) = u x + v y

variable [NeZero N] [Countable D] [Finite X]

theorem Patch.pattern (p : Patch r N m k l) (hD : ∀ x : D, N • x = 0)
    {I : Type} [Finite I] (F : (I → X) →+ Dual E) {a : Dual E}
    (ha : ∀ i, a + F i ∈ p.U)
    (hc : ∀ c : (I → X) → (I → X) → Slot N m k l,
      ∃ (u v : I → X) (S : Finset I) (t : Slot N m k l), S.Nonempty ∧
        ∀ x y, c (u + vary S x) (v + vary S y) = t) :
    ∃ S : Finset I, S.Nonempty ∧ Nonempty (Pattern r (bound N m) (F.comp (vary S)) l) := by
  classical
  obtain ⟨d, hd⟩ := persistent_shifts hD r m F
  let A (x : I → X) := a - d + F x
  let B (y : I → X) := d + F y
  have hsum (x y) : A x + B y = a + F (x + y) := by unfold A B; rw [map_add]; abel
  have hu (x y) : A x + B y ∈ p.U := by rw [hsum]; exact ha _
  choose c h using fun x y ↦ p.split _ _ (hu x y) (hd y)
  obtain ⟨u, v, S, t, hs, ht⟩ := hc c
  let b := a + F (u + v)
  let G : X →+ Dual E := F.comp (vary S)
  have he (x y : X) : A (u + vary S x) + B (v + vary S y) = b + G (x + y) := by
    simp only [hsum, b, G, AddMonoidHom.comp_apply, map_add]
    abel
  have hW (x y : X) : (K (p.W (b + G (x + y)) t.1)).index ≤ bound N m ∧
      ∀ j, p.a (A (u + vary S x)) (t.2 j).1 + p.a (B (v + vary S y)) (t.2 j).2 =
        p.W (b + G (x + y)) t.1 j := by
    have h' := h (u + vary S x) (v + vary S y)
    rwa [ht, he] at h'
  refine ⟨S, hs, ⟨b, fun z ↦ p.W z t.1, ?_, fun x ↦ p.good _ ?_ _, ?_⟩⟩
  · simpa using (hW 0 0).1
  · exact (show A (u + vary S x) + B (v + vary S 0) = b + G x by
      rw [he, add_zero]) ▸ hu _ _
  exact ⟨fun x j ↦ p.a (A (u + vary S x)) (t.2 j).1,
    fun y j ↦ p.a (B (v + vary S y)) (t.2 j).2,
    fun x y ↦ funext fun j ↦ ((hW x y).2 j).symm⟩

end TopologyByExample.OpenProblems.Resolved.BohrLocal
