/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CpClopenDensity
public import TopologyByExample.Theorems.CpExtraCompression
import Mathlib.Topology.Piecewise

/-!
# Countability tests by clopens in pointwise function spaces

Clopen interpolation makes finite supports of basic neighbourhoods
detect countability. Changing a function on an arbitrary clopen set
detects density. Evaluation recovers the clopen base in the second iterate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- For a totally separated domain, first countability of the pointwise
space with a nontrivial T₁ target forces a countable domain. -/
theorem countable_of_totallySeparated (hx : TotallySeparatedSpace X) (hy : T1Space Y)
    (h : FirstCountableTopology (PointwiseFunctionSpace X Y)) :
    Countable X ∨ Subsingleton Y := by
  classical
  rcases subsingleton_or_nontrivial Y with h | h
  · exact Or.inr h
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  let f : PointwiseFunctionSpace X Y := ⟨ContinuousMap.const X a⟩
  obtain ⟨N, hN⟩ := (𝓝 f).exists_antitone_basis
  choose s V hv hs using fun n ↦ exists_finset_nhds (hN.mem n)
  refine Or.inl (countable_univ_iff.mp ((countable_iUnion
    fun n ↦ (s n).countable_toSet).mono fun x _ ↦ ?_))
  have hu : {g : PointwiseFunctionSpace X Y | g.toFun x ≠ b} ∈ 𝓝 f :=
    (isClosed_singleton.isOpen_compl.preimage (continuous_eval x)).mem_nhds hab
  obtain ⟨n, hn⟩ := hN.mem_iff.mp hu
  refine mem_iUnion.mpr ⟨n, ?_⟩
  by_contra hxn
  obtain ⟨g, hg, he⟩ := exists_clopen_interpolant (s n).finite_toSet.isCompact
    isCompact_singleton (disjoint_singleton_right.mpr hxn) a b
  exact hn (hs n g fun y hy ↦ (hg y hy).symm ▸ mem_of_mem_nhds (hv n y)) (he x rfl)

/-- A single Gδ point detects separability of a zero-dimensional domain
when the target has at least two points. -/
theorem separable_of_gdelta_of_zeroDimensional [ZeroDimensionalSpace X] [Nontrivial Y]
    {f : PointwiseFunctionSpace X Y} (h : IsGδ ({f} : Set (PointwiseFunctionSpace X Y))) :
    SeparableSpace X := by
  classical
  obtain ⟨U, ho, he⟩ := h.eq_iInter_nat
  have hu : f ∈ ⋂ n, U n := he ▸ mem_singleton f
  choose s V hv hs using fun n ↦ exists_finset_nhds ((ho n).mem_nhds (mem_iInter.mp hu n))
  let D := ⋃ n, (s n : Set X)
  refine ⟨D, countable_iUnion fun n ↦ (s n).countable_toSet, fun x ↦ ?_⟩
  by_contra hx
  obtain ⟨W, hw, hxw, hd⟩ := exists_isClopen_mem_of_isOpen isClosed_closure.isOpen_compl hx
  obtain ⟨b, hb⟩ := exists_ne (f.toFun x)
  let g (z : X) := if z ∈ W then b else f.toFun z
  have hg : Continuous g := continuous_if (fun _ hz ↦ by simp [hw.frontier_eq] at hz)
    continuousOn_const f.toContinuousMap.continuous.continuousOn
  let k : PointwiseFunctionSpace X Y := ⟨⟨g, hg⟩⟩
  have hk : k ∈ ({f} : Set (PointwiseFunctionSpace X Y)) := by
    rw [he]
    refine mem_iInter.mpr fun n ↦ hs n k fun y hy ↦ ?_
    have hyw : y ∉ W := fun h ↦ hd h (subset_closure (mem_iUnion.mpr ⟨n, hy⟩))
    change g y ∈ V n y
    rw [show g y = f.toFun y from ite_eq_right hyw]
    exact mem_of_mem_nhds (hv n y)
  exact hb ((show k.toFun x = b from ite_eq_left hxw).symm.trans
    (congrArg (fun v : PointwiseFunctionSpace X Y ↦ v.toFun x) (mem_singleton_iff.mp hk)))

/-- Gδ points of the pointwise space with nontrivial target imply
separability of a zero-dimensional domain. -/
theorem separable_of_gdeltaPoints_of_zeroDimensional (hx : ZeroDimensionalSpace X)
    (h : ∀ f : PointwiseFunctionSpace X Y, IsGδ ({f} : Set (PointwiseFunctionSpace X Y))) :
    SeparableSpace X ∨ Subsingleton Y := by
  rcases subsingleton_or_nontrivial Y with hsub | hne
  · exact Or.inr hsub
  exact Or.inl (separable_of_gdelta_of_zeroDimensional (h ⟨ContinuousMap.const X
    (Classical.arbitrary Y)⟩))

/-- If the domain has a clopen base, its topology is induced by the
evaluation map into the second iterate for every nontrivial T₁ target. -/
theorem isInducing_evaluation_of_zeroDimensional [ZeroDimensionalSpace X] [T1Space Y]
    [Nontrivial Y] : IsInducing (evaluation (X := X) Y) := by
  classical
  obtain ⟨a, b, hab⟩ := exists_pair_ne Y
  have hc : Continuous (evaluation (X := X) Y) :=
    continuous_induced_rng.mpr (continuous_pi fun f ↦ f.toContinuousMap.continuous)
  refine isInducing_iff_nhds.mpr fun x ↦ le_antisymm
    (tendsto_iff_comap.mp (hc.tendsto x)) (fun N hn ↦ ?_)
  obtain ⟨U, ⟨hu, hx⟩, hs⟩ := (nhds_basis_isClopen x).mem_iff.mp hn
  let g (z : X) := if z ∈ U then a else b
  have hg : Continuous g := continuous_if (fun _ hz ↦ by simp [hu.frontier_eq] at hz)
    continuousOn_const continuousOn_const
  let f : PointwiseFunctionSpace X Y := ⟨⟨g, hg⟩⟩
  have hne : g x ≠ b := by rw [show g x = a from ite_eq_left hx]; exact hab
  have hv : {k : PointwiseFunctionSpace (PointwiseFunctionSpace X Y) Y | k.toFun f ≠ b} ∈
      𝓝 (evaluation Y x) :=
    (isClosed_singleton.isOpen_compl.preimage (continuous_eval f)).mem_nhds hne
  exact mem_comap.mpr ⟨_, hv, fun z hz ↦ hs (by_contra fun h ↦ hz (ite_eq_right h))⟩

/-- A countable network on the pointwise space reflects to a zero-dimensional
domain when the target is nontrivial, T₁ and second countable. -/
theorem network_of_zeroDimensional (hx : ZeroDimensionalSpace X) (hy : T1Space Y)
    (hb : SecondCountableTopology Y) (h : CountableNetwork (PointwiseFunctionSpace X Y)) :
    CountableNetwork X ∨ Subsingleton Y := by
  rcases subsingleton_or_nontrivial Y with hsub | hne
  · exact Or.inr hsub
  have := countableNetwork h hb
  exact Or.inl (CountableNetwork.of_isInducing
    (isInducing_evaluation_of_zeroDimensional (Y := Y)))

end TopologyByExample.PointwiseFunctionSpace
