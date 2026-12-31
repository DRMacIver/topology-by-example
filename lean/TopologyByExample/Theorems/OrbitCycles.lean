/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LongCycles
public import Mathlib.Data.Nat.Pairing
import all TopologyByExample.Theorems.LongCycles

/-!
# Cycles supported on locally finite clopen families

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups.LongCycles

noncomputable section

open Function

variable {X : Type*} [TopologicalSpace X]

/-- Clopen neighbourhoods of distinct points in one orbit can be shrunk
to homeomorphic copies of the same clopen space, and then permuted. -/
private theorem on_block (x : X) (n : ℕ) (f : Fin (n + 1) → X ≃ₜ X)
    (D : Fin (n + 1) → Set X) (hd : Pairwise (Disjoint on D))
    (hc : ∀ i, IsClopen (D i)) (hx : ∀ i, f i x ∈ D i) :
    ∃ e : X ≃ₜ X, (∀ y ∉ ⋃ i, D i, e y = y) ∧
      ∃ y ∈ ⋃ i, D i, 0 < n → e^[n] y ≠ y := by
  let A := ⋂ i, f i ⁻¹' D i
  have ha : IsClopen A := isClopen_iInter_of_finite fun i => (hc i).preimage (f i).continuous
  have hxa : x ∈ A := mem_iInter.mpr hx
  have sub (i) : (f i).symm ⁻¹' A ⊆ D i := by
    intro y hy
    have h : f i ((f i).symm y) ∈ D i := mem_iInter.mp hy i
    simpa using h
  have hp : Pairwise (Disjoint on fun i => (f i).symm ⁻¹' A) :=
    fun i j hij => (hd hij).mono (sub i) (sub j)
  let σ := finRotate (n + 1)
  let e := permute ha hp σ
  have he (i) : e (f i x) = f (σ i) x := by
    have hi : (f i).symm (f i x) ∈ A := by simpa using hxa
    exact (act_apply hp σ i hi).trans (congrArg _ ((f i).symm_apply_apply x))
  refine ⟨e, ?_, f 0 x, mem_iUnion.mpr ⟨0, hx 0⟩, fun hn => ?_⟩
  · intro y hy
    have h : ¬∃ i, (f i).symm y ∈ A := by
      rintro ⟨i, hi⟩
      exact hy (mem_iUnion.mpr ⟨i, sub i hi⟩)
    change act f A σ y = y
    simp [act, h]
  · have step (k : ℕ) (hk : k ≤ n) : e^[k] (f 0 x) = f ⟨k, by omega⟩ x := by
      induction k with
      | zero => rfl
      | succ k ih =>
        rw [iterate_succ_apply', ih (by omega), he, show σ ⟨k, by omega⟩ =
          ⟨k+1, by omega⟩ from finRotate_of_lt hk]
    rw [step n le_rfl]
    intro h
    exact disjoint_left.mp (hd (show (⟨n, by omega⟩ : Fin (n + 1)) ≠ 0 by
      intro heq
      have := congrArg Fin.val heq
      simp at this
      omega)) (hx _) (h.symm ▸ hx 0)

/-- No sequence of disjoint clopen sets that eventually misses a
neighbourhood of every point can meet one orbit throughout. -/
theorem no_escaping_orbit [TorsionHomeomorphismGroup X] (x : X)
    (f : ℕ → X ≃ₜ X) (D : ℕ → Set X) (hd : Pairwise (Disjoint on D))
    (hc : ∀ i, IsClopen (D i)) (hx : ∀ i, f i x ∈ D i)
    (hl : ∀ q : X, ∃ U ∈ 𝓝 q, ∀ᶠ i in atTop, ∀ y ∈ U, y ∉ D i) : False := by
  let B (n : ℕ) (i : Fin (n + 1)) := D (Nat.pair n i)
  have hb (n) : Pairwise (Disjoint on B n) :=
    fun _ _ hij => hd (fun h => hij (Fin.ext (Nat.pair_eq_pair.mp h).2))
  let V (n) := ⋃ i, B n i
  have hv (n) : IsClopen (V n) := isClopen_iUnion_of_finite fun _ => hc _
  have hp : Pairwise (Disjoint on V) := by
    intro n m hnm
    refine disjoint_left.mpr fun y hy hz => ?_
    obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    obtain ⟨j, hj⟩ := mem_iUnion.mp hz
    exact disjoint_left.mp (hd (show Nat.pair n i ≠ Nat.pair m j from
      fun h => hnm (Nat.pair_eq_pair.mp h).1)) hi hj
  choose e hs he using fun n => on_block x n (fun i => f (Nat.pair n i))
    (B n) (hb n) (fun i => hc _) (fun i => hx _)
  refine contradiction hp hv hs he ?_
  intro q U hu
  obtain ⟨W, hw, h⟩ := hl q
  obtain ⟨N, hn⟩ := eventually_atTop.mp h
  refine ⟨U ∩ W, inter_mem hu hw, ?_⟩
  filter_upwards [eventually_ge_atTop N] with n hN
  have fix (y : X) (hy : y ∈ W) : e n y = y := by
    apply hs
    intro h
    obtain ⟨i, hi⟩ := mem_iUnion.mp h
    exact hn _ (hN.trans (Nat.left_le_pair _ _)) y hy hi
  constructor
  · intro y hy
    rw [fix _ hy.2]
    exact hy.1
  · intro y hy
    rw [(e n).symm_apply_eq.mpr (fix _ hy.2).symm]
    exact hy.1

end

end TopologyByExample.HomeoGroups.LongCycles
