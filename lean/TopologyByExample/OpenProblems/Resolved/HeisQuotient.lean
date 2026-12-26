/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Covering.Basic
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import TopologyByExample.OpenProblems.Resolved.HeisAlgebra
import Mathlib.Topology.Covering.Quotient
import Mathlib.Topology.Metrizable.Urysohn
import Mathlib.Tactic

/-!
# A compact quotient of the real times the `2`-adic Heisenberg group

The integral Heisenberg group, embedded diagonally in the product of the real and the `2`-adic
Heisenberg group, is discrete and cocompact. The quotient is a compact metrizable space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.HeisenbergNilmanifold

/-- The product of the real and the `2`-adic Heisenberg group. -/
public abbrev Big : Type := Heis ℝ × Heis ℤ_[2]

/-- The diagonal embedding of the integral Heisenberg group. -/
public noncomputable abbrev diag : Heis ℤ →* Big := (intMap ℝ).prod (intMap ℤ_[2])

/-- The diagonal copy of the integral Heisenberg group. -/
public noncomputable abbrev Lattice : Subgroup Big := diag.range

/-- The quotient of the product of Heisenberg groups by the diagonal lattice. -/
public abbrev Nil : Type := Big ⧸ Lattice

/-- The diagonal lattice meets a neighbourhood of the identity only in the identity. -/
public theorem exists_separating :
    ∃ V : Set Big, IsOpen V ∧ 1 ∈ V ∧ ∀ γ, diag γ ∈ V → γ = 1 := by
  refine ⟨{w | |w.1.a| < 1 ∧ |w.1.b| < 1 ∧ |w.1.c| < 1}, ?_, by simp, ?_⟩
  · have ha : Continuous fun w : Big ↦ |w.1.a| := by fun_prop
    have hb : Continuous fun w : Big ↦ |w.1.b| := by fun_prop
    have hc : Continuous fun w : Big ↦ |w.1.c| := by fun_prop
    exact (isOpen_lt ha continuous_const).inter
      ((isOpen_lt hb continuous_const).inter (isOpen_lt hc continuous_const))
  · rintro γ ⟨h1, h2, h3⟩
    simp only [MonoidHom.prod_apply, Heis.map_a, Heis.map_b, Heis.map_c, eq_intCast] at h1 h2 h3
    norm_cast at h1 h2 h3
    rw [Int.abs_lt_one_iff] at h1 h2 h3
    ext <;> simpa

/-- The diagonal lattice is discrete. -/
public theorem lattice_discrete : IsDiscrete (Lattice : Set Big) := by
  constructor
  obtain ⟨V, hV, h1, h⟩ := exists_separating
  refine discreteTopology_of_isOpen_singleton_one (G := Lattice) ?_
  convert! hV.preimage (continuous_subtypeVal (p := fun x ↦ x ∈ Lattice))
  ext ⟨x, γ, rfl⟩
  simp only [mem_singleton_iff, mem_preimage]
  constructor
  · intro hx
    have hx' : diag γ = 1 := congrArg Subtype.val hx
    rw [hx']
    exact h1
  · intro hx
    have := h γ hx
    subst this
    exact Subtype.ext (map_one diag)

/-- The projection to the quotient is a covering map. -/
public theorem isCoveringMap_mk : IsCoveringMap (QuotientGroup.mk : Big → Nil) :=
  (Lattice.isQuotientCoveringMap lattice_discrete).isCoveringMap

public instance : T2Space Nil := by
  have hc : IsClosed (Lattice : Set Big) := by
    have := lattice_discrete.to_subtype
    exact Subgroup.isClosed_of_discreteTopology
  rw [t2Space_iff_of_isOpenQuotientMap (QuotientGroup.isOpenQuotientMap_mk (N := Lattice))]
  convert! hc.preimage (f := fun p : Big × Big ↦ p.1⁻¹ * p.2) (by fun_prop) using 1
  ext p
  exact QuotientGroup.eq

public instance : CompactSpace Nil := by
  let B : Set Big := (Heis.coordsHomeo.symm '' (Icc 0 1 ×ˢ Icc 0 1 ×ˢ Icc 0 1)) ×ˢ univ
  have hB : IsCompact B := ((isCompact_Icc.prod (isCompact_Icc.prod isCompact_Icc)).image
    Heis.coordsHomeo.symm.continuous).prod isCompact_univ
  refine ⟨?_⟩
  convert! hB.image (f := (QuotientGroup.mk : Big → Nil)) QuotientGroup.continuous_mk
  symm
  rw [eq_univ_iff_forall]
  intro q
  obtain ⟨w, rfl⟩ := QuotientGroup.mk_surjective q
  let γ : Heis ℤ := ⟨-⌊w.1.a⌋, -⌊w.1.b⌋, -⌊w.1.c + w.1.a * -⌊w.1.b⌋⌋⟩
  refine ⟨w * diag γ, ⟨⟨(w * diag γ).1.coords, ?_, rfl⟩, mem_univ _⟩, ?_⟩
  · have key (t : ℝ) : 0 ≤ t + -⌊t⌋ ∧ t + -⌊t⌋ ≤ 1 := by
      constructor <;> linarith [Int.floor_le t, Int.lt_floor_add_one t]
    refine ⟨?_, ?_, ?_⟩
    · simpa [γ, Heis.coords] using key w.1.a
    · simpa [γ, Heis.coords] using key w.1.b
    · have := key (w.1.c + w.1.a * -⌊w.1.b⌋)
      simp only [Heis.coords, γ, Equiv.coe_fn_mk, Prod.fst_mul, MonoidHom.prod_apply, Heis.mul_c,
        Heis.map_c, Heis.map_b, eq_intCast, Int.cast_neg, mem_Icc]
      constructor <;> linarith [this.1, this.2]
  · rw [QuotientGroup.eq]
    exact ⟨γ⁻¹, by rw [map_inv]; group⟩

/-- The quotient is completely metrizable. -/
public theorem nil_isCompletelyMetrizable : TopologicalSpace.IsCompletelyMetrizableSpace Nil := by
  let := TopologicalSpace.metrizableSpaceMetric Nil
  infer_instance

/-- The quotient is separable. -/
public theorem nil_separable : TopologicalSpace.SeparableSpace Nil := inferInstance

end TopologyByExample.OpenProblems.Resolved.HeisenbergNilmanifold
