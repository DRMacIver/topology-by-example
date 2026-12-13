/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0838.OpenSupport

/-!
# Continuous maps on dense subspaces of products

A real-valued continuous map on a dense subspace has countable support. Where all
countable projections are full this gives an extension to the product. A second
application, to a clopen partition of the dense family of functions, only needs
continuity along paths whose traces in the indicated coordinates are realized.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter Function
open scoped unitInterval
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0838

variable {J A E : Type} [TopologicalSpace A] [SecondCountableTopology A]
  [TopologicalSpace E] {ρ : E → J → A} {u : E → ℝ}

/-- Open neighborhoods of function values can be enforced by matching points of
ambient open sets on the specified coordinates. -/
def Controls (ρ : E → J → A) (u : E → ℝ) (D : Set J) : Prop :=
  ∀ x U, U ∈ 𝓝 (u x) → ∃ V : Set (J → A), IsOpen V ∧ ρ x ∈ V ∧
    ∀ y z, z ∈ V → EqOn (ρ y) z D → u y ∈ U

theorem exists_controls (hr : IsInducing ρ) (hd : DenseRange ρ) (hu : Continuous u) :
    ∃ D : Set J, D.Countable ∧ Controls ρ u D := by
  obtain ⟨B, hb, -, hB⟩ := exists_countable_basis ℝ
  have := hb.to_subtype
  choose V hv hvu using fun b : B ↦
    hr.isOpen_iff.mp ((hB.isOpen b.property).preimage hu)
  choose S hs hs' using fun b ↦ support_open (hv b)
  refine ⟨⋃ b, S b, countable_iUnion hs, ?_⟩
  intro x U hU
  obtain ⟨W, hw, hcw, hwU⟩ := exists_mem_nhds_isClosed_subset hU
  obtain ⟨b, hb', hx, hbw⟩ := hB.mem_nhds_iff.mp hw
  let a : B := ⟨b, hb'⟩
  have hxa : ρ x ∈ V a := by
    change x ∈ ρ ⁻¹' V a
    rw [hvu]
    exact hx
  refine ⟨V a, hv a, hxa, fun y z hz he ↦ hwU ?_⟩
  have hcl := hs' a z hz (ρ y) (he.mono (subset_iUnion S a))
  by_contra hno
  obtain ⟨P, hp, heq⟩ := hr.isOpen_iff.mp (hcw.isOpen_compl.preimage hu)
  have hy : ρ y ∈ P := by
    change y ∈ ρ ⁻¹' P
    rw [heq]
    exact hno
  obtain ⟨t, ht, hv'⟩ := hd.exists_mem_open (hp.inter (hv a))
    (mem_closure_iff.mp hcl P hp hy)
  have htb : t ∈ ρ ⁻¹' V a := hv'
  have htp : t ∈ ρ ⁻¹' P := ht
  rw [heq] at htp
  rw [hvu] at htb
  exact htp (hbw htb)

omit [SecondCountableTopology A] [TopologicalSpace E] in
theorem Controls.eq {D : Set J} (h : Controls ρ u D) {x y} (e : EqOn (ρ x) (ρ y) D) :
    u x = u y := by
  by_contra hne
  obtain ⟨_, -, hy, hv⟩ := h y {u x}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds (Ne.symm hne))
  exact hv x _ hy e rfl

omit [SecondCountableTopology A] [TopologicalSpace E] in
/-- A choice of representatives need not itself be continuous. Matching a continuous
map on the controlling coordinates suffices for continuity after applying u. -/
theorem Controls.comp {D : Set J} (h : Controls ρ u D) {T : Type} [TopologicalSpace T]
    (v : T → E) {z : T → J → A} (hz : Continuous z)
    (he : ∀ t, EqOn (ρ (v t)) (z t) D) : Continuous (u ∘ v) := by
  classical
  refine continuous_iff_continuousAt.mpr fun t U hU ↦ ?_
  obtain ⟨V, hv, ht, hv'⟩ := h (v t) U hU
  let g := fun b ↦ D.piecewise (z b) (ρ (v t))
  have hc : Continuous g := by
    refine continuous_pi fun j ↦ ?_
    by_cases hj : j ∈ D
    · simpa only [g, Function.comp_def, piecewise_eq_of_mem _ _ _ hj] using
        (continuous_apply j).comp hz
    simp only [g, piecewise_eq_of_notMem _ _ _ hj, continuous_const]
  have hg : g t = ρ (v t) := by
    funext j
    by_cases hj : j ∈ D
    · exact (piecewise_eq_of_mem _ _ _ hj).trans (he t hj).symm
    exact piecewise_eq_of_notMem _ _ _ hj
  change (u ∘ v) ⁻¹' U ∈ 𝓝 t
  refine mem_of_superset (hc.continuousAt.preimage_mem_nhds
    (hv.mem_nhds (hg.symm ▸ ht))) ?_
  intro b hb
  exact hv' (v b) _ hb fun j hj ↦ (he b hj).trans (piecewise_eq_of_mem _ _ _ hj).symm

/-- Projecting onto every countable subproduct ensures extension to the full product. -/
theorem exists_extension (hr : IsInducing ρ) (hd : DenseRange ρ)
    (hall : ∀ D : Set J, D.Countable → ∀ z : J → A, ∃ x : E, EqOn (ρ x) z D)
    (hu : Continuous u) :
    ∃ (D : Set J) (H : (J → A) → ℝ), D.Countable ∧ Continuous H ∧
      (∀ x, H (ρ x) = u x) ∧ ∀ x y, EqOn x y D → H x = H y := by
  obtain ⟨D, hc, h⟩ := exists_controls hr hd hu
  choose v hv using hall D hc
  refine ⟨D, u ∘ v, hc, h.comp v continuous_id hv, fun x ↦ h.eq (hv _), ?_⟩
  exact fun x y e ↦ h.eq ((hv x).trans (e.trans (hv y).symm))

end TopologyByExample.OpenProblems.Solutions.TbeOp0838
