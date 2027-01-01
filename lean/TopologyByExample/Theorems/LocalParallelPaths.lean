/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrderTwoLifts
public import TopologyByExample.Theorems.PairLoops
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Algebra.Group.Basic
import all TopologyByExample.Theorems.PairLoops
import all TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.SparseTwin029
import Mathlib.Tactic.TypeStar

/-!
# Local homotopy of parallel paths and small loops

A neighbourhood on which every loop contracts in the ambient space, at
every basepoint in the neighbourhood, suffices to compare parallel paths.
This applies in particular to orderable neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CWComplexes.SemilocallySimple

open Path.Homotopic.Quotient

/-- The parallel path condition contracts loops at the centre of each neighbourhood. -/
theorem semiSimple (h : SemilocallySimple X) : LocalHomotopy.SemiSimple X := by
  intro x
  obtain ⟨U, ho, hx, hp⟩ := h x
  exact ⟨U, ho.mem_nhds hx, fun p hU ↦ hp p (Path.refl x) hU fun _ ↦ hx⟩

/-- Contract the loop formed by following one path and returning along the other. -/
theorem homotopic_of_loops {U : Set X} (hU : ∀ {a : X} (p : Path a a),
    (∀ t, p t ∈ U) → p.Homotopic (Path.refl a)) {a b : X} (p q : Path a b)
    (hp : ∀ t, p t ∈ U) (hq : ∀ t, q t ∈ U) : p.Homotopic q := by
  have he : (mk p).trans (mk q).symm = .refl a := by
    rw [← mk_symm, ← mk_trans, ← mk_refl]
    apply Path.Homotopic.Quotient.eq.mpr
    apply hU
    intro t
    rw [Path.trans_apply]
    split
    · exact hp _
    · exact hq _
  have he' := congrArg (fun u ↦ u.trans (mk q)) he
  rw [trans_assoc, symm_trans, trans_refl, refl_trans] at he'
  exact Path.Homotopic.Quotient.eq.mp he'

/-- Neighbourhoods on which all loops contract in the ambient space suffice. -/
theorem of_loops (h : ∀ x : X, ∃ U ∈ 𝓝 x, ∀ {a : X} (p : Path a a),
    (∀ t, p t ∈ U) → p.Homotopic (Path.refl a)) : SemilocallySimple X := by
  intro x
  obtain ⟨U, hu, hU⟩ := h x
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  exact ⟨V, ho, hx, fun p q hp hq ↦ homotopic_of_loops hU p q
    (fun t ↦ hv (hp t)) (fun t ↦ hv (hq t))⟩

/-- Finite torsion-free fundamental groups make all parallel paths homotopic. -/
theorem of_finite_torsionFree [FiniteFundamentalGroupSpace X]
    [TorsionFreeFundamentalGroupSpace X] : SemilocallySimple X :=
  of_loops fun _ ↦ ⟨univ, Filter.univ_mem, fun p _ ↦ LocalHomotopy.null_loop _ p⟩

/-- Loops anywhere in an orderable neighbourhood contract in that neighbourhood. -/
theorem of_locallyOrderable [h : LocallyOrderableSpace X] : SemilocallySimple X := by
  apply of_loops
  intro x
  obtain ⟨U, hu, ho⟩ := h.out x
  refine ⟨U, hu, ?_⟩
  intro a p hp
  have ha : a ∈ U := p.source ▸ hp 0
  exact LocalHomotopy.contract_image (LocalHomotopy.liftLoop p ha hp) p
    ⟨Subtype.val, continuous_subtypeVal⟩ rfl (LocalHomotopy.orderable_loop ho _) (fun _ ↦ rfl)

private theorem move_loop {a b : X} (p : Path a a) (e : X ≃ₜ X) (he : e a = b)
    {U : Set X} (hp : ∀ t, e (p t) ∈ U)
    (h : ∀ q : Path b b, (∀ t, q t ∈ U) → q.Homotopic (Path.refl b)) :
    p.Homotopic (Path.refl a) := by
  subst b
  exact LocalHomotopy.contract_image (p.map e.continuous) p e.symm.toContinuousMap
    (e.symm_apply_apply _) (h _ hp) fun t ↦ e.symm_apply_apply _

/-- Supported homeomorphisms transport all small loops to a single basepoint. -/
theorem of_stronglyLocallyHomogeneous [StronglyLocallyHomogeneousSpace X]
    (h : LocalHomotopy.SemiSimple X) : SemilocallySimple X := by
  apply of_loops
  intro x
  obtain ⟨U, hu, hU⟩ := h x
  obtain ⟨W, hw, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨V, hv, hxv, hvw, hm⟩ := StronglyLocallyHomogeneousSpace.out x W ho hx
  refine ⟨V, hv.mem_nhds hxv, ?_⟩
  intro a p hp
  have ha : a ∈ V := p.source ▸ hp 0
  obtain ⟨e, he, hfix⟩ := hm a ha x hxv
  refine move_loop p e he (fun t ↦ hw (hvw ?_)) hU
  by_contra hn
  exact hn ((e.injective (hfix _ hn)).symm ▸ hp t)

/-- The difference of two sufficiently close points is near the identity. -/
theorem of_group [hg : AdmitsTopologicalGroupStructure X]
    (h : LocalHomotopy.SemiSimple X) : SemilocallySimple X := by
  obtain ⟨g, ht⟩ := hg.out
  obtain ⟨U, hu, hU⟩ := h 1
  apply of_loops
  intro x
  let f : X × X → X := fun z ↦ z.1⁻¹ * z.2
  have hf : Continuous f := continuous_fst.inv.mul continuous_snd
  have hmem : f ⁻¹' U ∈ 𝓝 (x, x) :=
    hf.continuousAt.preimage_mem_nhds (by simpa [f] using hu)
  obtain ⟨V, hv, W, hw, he⟩ := mem_nhds_prod_iff.mp hmem
  refine ⟨V ∩ W, Filter.inter_mem hv hw, ?_⟩
  intro a p hp
  have ha : a ∈ V := p.source ▸ (hp 0).1
  exact move_loop p (Homeomorph.mulLeft a⁻¹) (inv_mul_cancel a)
    (fun t ↦ he (show (a, p t) ∈ V ×ˢ W from ⟨ha, (hp t).2⟩)) hU

end CWComplexes.SemilocallySimple

/-- All multiplication tables of a trivial group lift by the constant function. -/
theorem LiftedGroups.of_finite_torsionFree [FiniteFundamentalGroupSpace X]
    [TorsionFreeFundamentalGroupSpace X] : LiftedGroups X := by
  intro x S
  exact ⟨fun _ ↦ 1, fun g _ ↦ (map_one _).trans (LocalHomotopy.trivial_piOne x g).symm,
    fun _ _ _ _ _ ↦ (one_mul _).symm⟩

end TopologyByExample
