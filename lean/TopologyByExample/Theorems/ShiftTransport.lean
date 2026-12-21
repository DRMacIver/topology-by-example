/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftStages

/-!
# Transporting fillings between conjugate stages

Translating a chain by a group element conjugates the subgroup by which we
take coinvariants. In particular a uniform bound on the stage needed to fill
cycles remains valid on the conjugate sequence of subgroups.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Copies

open CWComplexes.CyclicChains

variable {G : Type*} [Group G]

/-- The subgroup conjugate to a stage. -/
def conjugateStage (a : G) (H : Subgroup G) : Subgroup G :=
  H.map (MulAut.conj a).toMonoidHom

theorem mem_conjugateStage {a x : G} {H : Subgroup G} :
    x ∈ conjugateStage a H ↔ ∃ h ∈ H, a * h * a⁻¹ = x := Iff.rfl

/-- Translation carries subgroup relations to relations for the conjugated action. -/
theorem transport {S : Type*} [MulAction G S] {a : G} {H K : Subgroup G}
    (h : ∀ x ∈ H, a * x * a⁻¹ ∈ K) {z : S →₀ ℤ} (hz : z ∈ rels H S) :
    translate a z ∈ rels K S := by
  refine map_relations H K ((MulAut.conj a).toMonoidHom.comp H.subtype)
    (fun x ↦ h x x.property) _ ?_ hz
  intro x y
  change translate a (translate (x : G) y) = translate (a * x * a⁻¹) (translate a y)
  rw [← translate_mul, ← translate_mul, inv_mul_cancel_right]

/-- In degree n+1, cycles modulo H have fillings modulo K. -/
def FillsTo (A : ℕ → Type*) [∀ n, MulAction G (A n)]
    (d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)) (H K : Subgroup G) (n : ℕ) : Prop :=
  ∀ z, d n z ∈ rels H (A n) → ∃ w, z - d (n + 1) w ∈ rels K (A (n + 1))

/-- A bound on fillings passes to the translated action. -/
theorem FillsTo.conjugate {A : ℕ → Type*} [∀ n, MulAction G (A n)]
    {d : ∀ n, (A (n + 1) →₀ ℤ) →ₗ[ℤ] (A n →₀ ℤ)} {H K : Subgroup G} {n : ℕ}
    (h : FillsTo A d H K n) (a : G)
    (de : ∀ i (g : G) z, d i (translate g z) = translate g (d i z)) :
    FillsTo A d (conjugateStage a H) (conjugateStage a K) n := by
  intro z hz
  have hd : d n (translate a⁻¹ z) ∈ rels H (A n) := by
    rw [de]
    refine transport ?_ hz
    intro x hx
    obtain ⟨u, hu, rfl⟩ := mem_conjugateStage.mp hx
    rwa [inv_inv, ← mul_assoc, inv_mul_cancel_left, inv_mul_cancel_right]
  obtain ⟨w, hw⟩ := h _ hd
  refine ⟨translate a w, ?_⟩
  have hm := transport (K := conjugateStage a K) (a := a)
    (fun x hx ↦ mem_conjugateStage.mpr ⟨x, hx, rfl⟩) hw
  rwa [map_sub, ← translate_mul, mul_inv_cancel, translate_one, ← de] at hm

/-- Any single relation modulo the union uses just one stage. -/
theorem Stages.relation_stage (T : Stages G) (L : Subgroup G)
    (exhaust : ∀ x, x ∈ L ↔ ∃ i, x ∈ T.H i) {S : Type*} [MulAction G S]
    {z : S →₀ ℤ} (hz : z ∈ rels L S) : ∃ i, z ∈ rels (T.H i) S := by
  unfold rels at hz
  induction hz using Submodule.span_induction with
  | mem y hy =>
    obtain ⟨x, hx, z, rfl⟩ := hy
    obtain ⟨i, hi⟩ := (exhaust x).mp hx
    exact ⟨i, diff_mem_rels hi z⟩
  | zero => exact ⟨0, zero_mem _⟩
  | add a b _ _ ha hb =>
    obtain ⟨i, hi⟩ := ha
    obtain ⟨j, hj⟩ := hb
    exact ⟨max i j, add_mem (rels_mono (T.mono (le_max_left _ _)) hi)
      (rels_mono (T.mono (le_max_right _ _)) hj)⟩
  | smul c x _ hx =>
    obtain ⟨i, hi⟩ := hx
    exact ⟨i, Submodule.smul_mem _ _ hi⟩

end TopologyByExample.Copies
