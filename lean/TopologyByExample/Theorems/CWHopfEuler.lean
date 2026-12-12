/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWHopfProjection
public import TopologyByExample.Theorems.CWHopfTrace
public import TopologyByExample.Theorems.CWCoverEuler

/-!
# Passing a graded commutator to the Euler characteristic

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWComplexes.Hopf.Split

-- The coefficient field varies between applications, so there is no global instance.
set_option linter.concreteInstances false

variable [Coefficients]

variable {X : Type*} [TopologicalSpace X] (s : Split X)

/-- Opposite degree operators on representative cycles with graded commutator one. -/
def Commutator : Prop :=
  ∃ m : ℕ, 0 < m ∧ ∃ M D : Module.End 𝕜 (V (SX X)),
    (∀ n, ∀ x ∈ G (sing X).g n, s.P x = x →
      M x ∈ G (sing X).g (m + n) ∧ s.P (M x) = M x) ∧
    (∀ n, ∀ x ∈ G (sing X).g n, s.P x = x →
      D x ∈ G (sing X).g (n - m) ∧ s.P (D x) = D x ∧ (n < m → D x = 0)) ∧
    (∀ x, s.P x = x → D (M x) = x + (-1 : 𝕜) ^ m • M (D x))

/-- A commutator forces the Euler characteristic to vanish in the field. -/
theorem euler (h : s.Commutator) {z : ℤ} (hz : HasEulerOver 𝕜 X z) : (z : 𝕜) = 0 := by
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (hz.value.and hz.bounded)
  have htop (n : ℕ) (hn : N + 1 ≤ n) := (hN n (by omega)).2
  rw [← (hN N le_rfl).1]
  unfold partialEuler
  have hf := hz.finite
  obtain ⟨m, hm, M, D, hM, hD, he⟩ := h
  let j := fun n ↦ (incl X n).comp (s.i n)
  let k := fun n ↦ (s.p n).comp (proj X n)
  have kj (n) (x) : k n (j n x) = x := by simp [k, j, s.pi]
  have mem (n) (x) : j n x ∈ G (sing X).g n := incl_mem X n _
  have fix (n) (x) : s.P (j n x) = j n x := by simp [j, P_incl, s.pi]
  have jk (n) (x) (hx : x ∈ G (sing X).g n) (hp : s.P x = x) : j n (k n x) = x := by
    rw [show j n (k n x) = s.P (incl X n (proj X n x)) from (s.P_incl n _).symm,
      incl_proj X n hx, hp]
  have jM (n) (x) : j (m + n) (k (m + n) (M (j n x))) = M (j n x) :=
    (hM n _ (mem n x) (fix n x)).elim (jk _ _)
  refine trace_zero (fun n ↦ SingularHomology 𝕜 X n) (N + 1) htop m hm
    (fun n ↦ (k (m + n)).comp (M.comp (j n)))
    (fun n ↦ (k n).comp (D.comp (j (m + n)))) ?_ ?_
  · intro n hn x
    simp only [LinearMap.comp_apply, jM, he _ (fix n x),
      (hD n _ (mem n x) (fix n x)).2.2 hn, map_zero, smul_zero, add_zero, kj]
  intro n x
  obtain ⟨hd, hp, _⟩ := hD _ _ (mem (m + n) x) (fix _ _)
  rw [Nat.add_sub_cancel_left] at hd
  simp only [LinearMap.comp_apply, jM, he _ (fix (m + n) x), jk n _ hd hp,
    map_add, map_smul, kj]

end TopologyByExample.CWComplexes.Hopf.Split
