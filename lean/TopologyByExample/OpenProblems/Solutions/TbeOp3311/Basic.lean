/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Instances.ZMod

/-!
# The Bohr topology of a discrete vector space over `𝔽_p`

For a module `V` over `ZMod p`, `linTop p V` is the coarsest topology making every linear
functional `V → ZMod p` continuous for the discrete topology on `ZMod p`. Its neighbourhoods of
a point `x` are the sets containing `{y | φ y = φ x for all φ ∈ F}` for a finite set `F` of
functionals (`mem_nhds_linTop`).

Every circle-valued character of `V` is `ZMod.toCircle ∘ φ` for a linear functional `φ`
(`exists_linearMap_of_monoidHom`), and `ZMod.toCircle` induces the discrete topology on
`ZMod p`. Hence the Bohr topology of the discrete group `Multiplicative V` (the initial topology
of all its characters) is `linTop p V` (`bohr_eq_linTop`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.Bohr


variable (p : ℕ) (V : Type*) [AddCommGroup V] [Module (ZMod p) V]

/-- The coarsest topology making all linear functionals to the discrete `ZMod p` continuous. -/
@[instance_reducible]
def linTop : TopologicalSpace V :=
  ⨅ φ : V →ₗ[ZMod p] ZMod p, TopologicalSpace.induced φ ⊥

variable {p V}

/-- Neighbourhoods in `linTop`, as an infimum of principal filters. -/
theorem nhds_linTop (x : V) :
    @nhds V (linTop p V) x = ⨅ φ : V →ₗ[ZMod p] ZMod p, 𝓟 {y | φ y = φ x} := by
  rw [linTop, nhds_iInf]
  congr 1; ext φ : 1
  rw [nhds_induced]
  rw [@nhds_discrete _ ⊥ ⟨rfl⟩, comap_pure]
  rfl

/-- Neighbourhoods in `linTop`: finitely many functionals. -/
theorem mem_nhds_linTop {x : V} {s : Set V} :
    s ∈ @nhds V (linTop p V) x ↔
      ∃ F : Finset (V →ₗ[ZMod p] ZMod p), {y | ∀ φ ∈ F, φ y = φ x} ⊆ s := by
  rw [nhds_linTop, mem_iInf_finite]
  simp only [iInf_principal_finset, mem_principal]
  refine exists_congr fun F => ?_
  rw [show (⋂ φ ∈ F, {y | φ y = φ x}) = {y | ∀ φ ∈ F, φ y = φ x} by ext; simp]



variable {p : ℕ} [NeZero p]

/-- A `p`-th root of unity in the circle is in the image of `ZMod.toCircle`. -/
theorem exists_toCircle_eq {z : Circle} (hz : z ^ p = 1) : ∃ k : ZMod p, ZMod.toCircle k = z := by
  obtain ⟨t, rfl⟩ := Circle.exp_surjective z
  rw [← Circle.exp_nsmul, Circle.exp_eq_one] at hz
  obtain ⟨n, hn⟩ := hz
  refine ⟨n, ?_⟩
  have hp : (p : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (NeZero.ne p)
  have ht : t = 2 * Real.pi * n / p := by
    rw [nsmul_eq_mul] at hn; field_simp; linarith
  apply Subtype.ext
  rw [ZMod.toCircle_intCast, Circle.coe_exp, ht]
  push_cast
  ring_nf

/-- `ZMod.toCircle` induces the discrete topology. -/
theorem induced_toCircle :
    TopologicalSpace.induced (ZMod.toCircle : ZMod p → Circle) inferInstance = ⊥ := by
  let t : TopologicalSpace (ZMod p) := TopologicalSpace.induced ZMod.toCircle inferInstance
  have he : Topology.IsEmbedding (ZMod.toCircle : ZMod p → Circle) :=
    ⟨⟨rfl⟩, ZMod.injective_toCircle⟩
  have : T2Space (ZMod p) := he.t2Space
  exact (Finite.instDiscreteTopology (X := ZMod p)).eq_bot

variable {V : Type*} [AddCommGroup V] [Module (ZMod p) V]

/-- Every circle-valued character of an `𝔽_p`-vector space is `toCircle ∘ φ`. -/
theorem exists_linearMap_of_monoidHom (χ : Multiplicative V →* Circle) :
    ∃ φ : V →ₗ[ZMod p] ZMod p, ∀ v : V, χ (Multiplicative.ofAdd v) = ZMod.toCircle (φ v) := by
  have h : ∀ v : V, ∃ k : ZMod p, ZMod.toCircle k = χ (Multiplicative.ofAdd v) := by
    intro v
    apply exists_toCircle_eq
    rw [← map_pow, ← ofAdd_nsmul]
    have : p • v = 0 := by
      rw [← Nat.cast_smul_eq_nsmul (ZMod p), ZMod.natCast_self, zero_smul]
    rw [this, ofAdd_zero, map_one]
  choose ψ hψ using h
  let f : V →+ ZMod p :=
    { toFun := ψ
      map_zero' := ZMod.injective_toCircle (by
        rw [hψ, ofAdd_zero, map_one, AddChar.map_zero_eq_one])
      map_add' := fun v w => ZMod.injective_toCircle (by
        rw [hψ, AddChar.map_add_eq_mul, hψ, hψ, ofAdd_add, map_mul]) }
  exact ⟨f.toZModLinearMap p, fun v => (hψ v).symm⟩




/-- The Bohr topology of the discrete group `Multiplicative V` is `linTop`. -/
theorem bohr_eq_linTop [TopologicalSpace (Multiplicative V)] [DiscreteTopology (Multiplicative V)] :
    (⨅ χ : {f : Multiplicative V →* Circle // Continuous f},
        TopologicalSpace.induced (χ.val : Multiplicative V → Circle) inferInstance) =
      linTop p V := by
  apply le_antisymm
  · refine le_iInf fun φ => ?_
    let χ : Multiplicative V →* Circle :=
      (ZMod.toCircle.compAddMonoidHom φ.toAddMonoidHom).toMonoidHom
    refine (iInf_le _ ⟨χ, continuous_of_discreteTopology⟩).trans_eq ?_
    change TopologicalSpace.induced (ZMod.toCircle ∘ φ) _ = _
    rw [← induced_compose, induced_toCircle]
  · refine le_iInf fun χ => ?_
    obtain ⟨φ, hφ⟩ := exists_linearMap_of_monoidHom (p := p) χ.val
    have : (χ.val : Multiplicative V → Circle) = ZMod.toCircle ∘ φ ∘ Multiplicative.toAdd :=
      funext fun v => hφ v
    refine (iInf_le _ φ).trans_eq ?_
    rw [this, ← induced_compose, induced_toCircle]
    rfl

end TopologyByExample.Bohr
