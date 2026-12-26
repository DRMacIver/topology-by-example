/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Limits

/-!
# Interleaving the tasks of the ultrafilter construction

We use a single recursion, with tasks for measurable limits, for lists and
for any further requirements on the same schemes. Each task is imposed only
when it is dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y Y : ZFSet.{u}}

variable {V : Set ZFSet.{u}} {X p q t a z : ZFSet.{u}}
variable {P : (ZFSet.{u} → Prop) → Prop} {Γ Δ E : ZFSet.{u} → ZFSet.{u} → Prop}
variable {C g b U e d J K I i₀ j₀ : ZFSet.{u}} [TransitiveModel V]

/-- The task can be fulfilled below any scheme. -/
def Dense (S B : ZFSet.{u}) (P : (ZFSet.{u} → Prop) → Prop) (R : ZFSet.{u} → Prop)
    (Y : ZFSet.{u} := ZFSet.omega) : Prop :=
  ∀ g ∈ B, Scheme S B P (row g) → ∃ b ∈ B, Scheme S B P (row b) ∧ Stronger S b g Y ∧ R b

/-- The chain meets every dense task in the family. -/
def Meets (S B : ZFSet.{u}) (P : (ZFSet.{u} → Prop) → Prop) (C J : ZFSet.{u})
    (Δ : ZFSet.{u} → ZFSet.{u} → Prop) (Y : ZFSet.{u} := ZFSet.omega) : Prop :=
  ∀ j ∈ J, Dense S B P (Δ j) Y → ∃ b ∈ C, Δ j b

/-- A family which can be scheduled in ℵ₁ steps. -/
structure Tasks (V : Set ZFSet.{u}) [TransitiveModel V] (J : ZFSet.{u})
    (Δ : ZFSet.{u} → ZFSet.{u} → Prop) : Prop where
  /-- The index set belongs to the model. -/
  mem : J ∈ V
  /-- The family is nonempty. -/
  some : ∃ j, j ∈ J
  /-- There are at most ℵ₁ indices. -/
  size : HasInjectionIn V J (aleph1In V)
  /-- The relation between indices and codes is definable. -/
  defn : Definable2 V Δ

namespace Tasks

/-- The domain of a combined family, with tag zero for the first set of tasks. -/
def indices (J K : ZFSet.{u}) := ZFSet.prod ZFSet.omega (ZFSet.prod J K)

/-- Either of two tasks according to a tag. -/
def either (J K : ZFSet.{u}) (Γ Δ : ZFSet.{u} → ZFSet.{u} → Prop) (z b : ZFSet.{u}) : Prop :=
  ∃ n ∈ ZFSet.omega, ∃ j ∈ J, ∃ k ∈ K, z = ZFSet.pair n (ZFSet.pair j k) ∧
    (n = ∅ → Γ j b) ∧ (n ≠ ∅ → Δ k b)

/-- Combine two schedules. -/
theorem combine (hj : Tasks V J Γ) (hk : Tasks V K Δ) :
    Tasks V (indices J K) (either J K Γ Δ) := by
  obtain ⟨j, hj'⟩ := hj.some
  obtain ⟨k, hk'⟩ := hk.some
  have hJ := hj.mem
  have hK := hk.mem
  have hω := omega_mem (M := V)
  refine ⟨prod_mem hω (prod_mem hJ hK), ⟨_, ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.omega_zero, ZFSet.pair_mem_prod.mpr ⟨hj', hk'⟩⟩⟩, ?_, ?_⟩
  · have hprod := hasInjectionIn_prod_of_bounds aleph1In_mem isCardinalIn_aleph1In
      omega_subset_aleph1In hJ hK hj.size hk.size
    exact hasInjectionIn_prod_of_bounds aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
      hω (prod_mem hJ hK) (hasInjectionIn_of_subset hω omega_subset_aleph1In) hprod
  · unfold either
    zfdef [hj.defn, hk.defn]

private theorem either_pair {n j k : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hj : j ∈ J) (hk : k ∈ K) :
    either J K Γ Δ (ZFSet.pair n (ZFSet.pair j k)) b ↔ (n = ∅ → Γ j b) ∧ (n ≠ ∅ → Δ k b) := by
  constructor
  · rintro ⟨_, _, _, _, _, _, he, hh⟩
    obtain ⟨rfl, h⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact hh
  exact fun hh ↦ ⟨_, hn, _, hj, _, hk, rfl, hh⟩

/-- Meeting the combined schedule meets both of its constituents. -/
theorem split (hj : Tasks V J Γ) (hk : Tasks V K Δ)
    (h : Meets S B P C (indices J K) (either J K Γ Δ) Y) :
    Meets S B P C J Γ Y ∧ Meets S B P C K Δ Y := by
  obtain ⟨j₀, hj₀⟩ := hj.some
  obtain ⟨k₀, hk₀⟩ := hk.some
  constructor
  · intro j hj hd
    have he : either J K Γ Δ (ZFSet.pair ∅ (ZFSet.pair j k₀)) = Γ j := by
      funext b
      exact propext ((either_pair ZFSet.omega_zero hj hk₀).trans (by simp))
    have hh := h _ (ZFSet.pair_mem_prod.mpr ⟨ZFSet.omega_zero,
      ZFSet.pair_mem_prod.mpr ⟨hj, hk₀⟩⟩)
    rw [he] at hh
    exact hh hd
  · intro k hk hd
    have hn : zfNat.{u} 1 ≠ ∅ := by
      intro he
      have hh : zfNat.{u} 0 ∈ zfNat 1 := zfNat_mem_iff.mpr (by decide)
      exact ZFSet.notMem_empty _ (he ▸ hh)
    have he : either J K Γ Δ (ZFSet.pair (zfNat 1) (ZFSet.pair j₀ k)) = Δ k := by
      funext b
      exact propext ((either_pair (zfNat_mem_omega 1) hj₀ hk).trans (by simp [hn]))
    have hh := h _ (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega 1,
      ZFSet.pair_mem_prod.mpr ⟨hj₀, hk⟩⟩)
    rw [he] at hh
    exact hh hd

end Tasks

end Trace

end TopologyByExample.Forcing.Capture
