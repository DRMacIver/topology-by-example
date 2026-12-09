/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeGroups.FreeTychParatop
public import Mathlib.Topology.Algebra.Group.GroupTopology
public import Mathlib.Topology.Algebra.Indicator

/-!
# The Markov free topological group

For a topological space `X`, the *Markov free topological group* `F(X)` is the free group on `X`
with the finest group topology making the generator map `ι : X → F(X)` continuous. It exists
because the infimum (in Mathlib's order, where `t₁ ≤ t₂` means that `t₁` is finer) of a family of
group topologies is a group topology, namely the infimum of the underlying topologies
(`FreeTopGroup.freeGroupTopology`). No separation axiom is imposed on the members of the family:
the topology induced on the free group by a homomorphism to any topological group is a group
topology, which is all that the universal property needs.

Main results.

* `FreeTopGroup.continuous_lift`: every continuous map from `X` to a topological group `H`
  extends to a continuous homomorphism `F(X) → H`, unique by `FreeTopGroup.hom_ext`.
* `FreeTopGroup.instT0Space`: if `X` is totally separated, `F(X)` is `T₀`, hence (being a
  topological group) regular and Hausdorff (`FreeTopGroup.instT2Space`). Two distinct words are
  separated by a homomorphism to the discrete free group on a finite clopen partition of `X` that
  separates their letters.
* `FreeTopGroup.isEmbedding_ι`: if `X` is zero-dimensional (has a clopen base), `ι` is a
  topological embedding: the indicator of a clopen set, viewed in the discrete group `ℤ`, extends
  continuously to `F(X)`.

Markov's theorem for arbitrary Tychonoff spaces (that `ι` is an embedding and `F(X)` is
Hausdorff) is not formalized here; only the zero-dimensional case is. The construction is the
standard one (A. V. Arhangel'skii and M. Tkachenko, *Topological Groups and Related Structures*,
§7.1); the proofs are written for this file and follow the companion file on the free Tychonoff
paratopological group.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

universe u v

/-- The free group on `X`, to be equipped with the Markov free topological group topology. -/
def FreeTopGroup (X : Type u) : Type u := FreeGroup X

namespace FreeTopGroup

variable {X : Type u}

instance : Group (FreeTopGroup X) := inferInstanceAs (Group (FreeGroup X))

/-- The identification with the abstract free group. -/
def toFreeGroup : FreeTopGroup X ≃* FreeGroup X := MulEquiv.refl _

/-- The generator map. -/
def ι (x : X) : FreeTopGroup X := toFreeGroup.symm (FreeGroup.of x)

/-- The generator map is injective. -/
theorem ι_injective : Function.Injective (ι : X → FreeTopGroup X) :=
  FreeGroup.of_injective

/-- The extension of a map to a group. -/
def lift {H : Type v} [Group H] (f : X → H) : FreeTopGroup X →* H :=
  (FreeGroup.lift f).comp toFreeGroup.toMonoidHom

/-- The extension of `f` agrees with `f` on the generators. -/
@[simp] theorem lift_ι {H : Type v} [Group H] (f : X → H) (x : X) : lift f (ι x) = f x :=
  FreeGroup.lift_apply_of

/-- The extension of `f` restricts to `f` along the generator map. -/
theorem lift_comp_ι {H : Type v} [Group H] (f : X → H) : lift f ∘ ι = f :=
  funext (lift_ι f)

/-- Homomorphisms that agree on the generators are equal. -/
theorem hom_ext {M : Type v} [Monoid M] {φ ψ : FreeTopGroup X →* M}
    (h : ∀ x, φ (ι x) = ψ (ι x)) : φ = ψ :=
  FreeGroup.ext_hom φ ψ h

variable [TopologicalSpace X]

/-- The topology of the Markov free topological group: the infimum, in the lattice of group
topologies (where smaller means finer), of all group topologies for which `ι` is continuous. -/
def freeGroupTopology (X : Type u) [TopologicalSpace X] : GroupTopology (FreeTopGroup X) :=
  sInf {t | Continuous[_, t.toTopologicalSpace] (ι : X → FreeTopGroup X)}

instance instTopologicalSpace : TopologicalSpace (FreeTopGroup X) :=
  (freeGroupTopology X).toTopologicalSpace

instance instIsTopologicalGroup : IsTopologicalGroup (FreeTopGroup X) :=
  (freeGroupTopology X).toIsTopologicalGroup

/-- The topology as an infimum of topologies. -/
theorem instTopologicalSpace_eq :
    (instTopologicalSpace : TopologicalSpace (FreeTopGroup X)) =
      sInf (GroupTopology.toTopologicalSpace ''
        {t | Continuous[_, t.toTopologicalSpace] (ι : X → FreeTopGroup X)}) :=
  rfl

/-- The generator map is continuous. -/
@[continuity, fun_prop]
theorem continuous_ι : Continuous (ι : X → FreeTopGroup X) := by
  rw [instTopologicalSpace_eq]
  exact continuous_sInf_rng.2 (by rintro _ ⟨g, hg, rfl⟩; exact hg)

/-- The topology of `F(X)` is finer than every group topology for which `ι` is continuous. -/
theorem le_of_continuous_ι {t : TopologicalSpace (FreeTopGroup X)}
    (ht : @IsTopologicalGroup _ t _) (hι : Continuous[_, t] (ι : X → FreeTopGroup X)) :
    instTopologicalSpace ≤ t :=
  sInf_le ⟨⟨t, ht⟩, hι, rfl⟩

/-- A homomorphism from `F(X)` to a topological group is continuous as soon as its restriction to
`X` is. -/
theorem continuous_of_continuous_comp_ι {H : Type v} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] (φ : FreeTopGroup X →* H) (hφ : Continuous (φ ∘ ι)) :
    Continuous φ :=
  continuous_iff_le_induced.2
    (le_of_continuous_ι (isTopologicalGroup_induced φ) (continuous_induced_rng.2 hφ))

/-- A homomorphism to a topological group is continuous if and only if its restriction to the
generators is. -/
theorem continuous_hom_iff {H : Type v} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] (φ : FreeTopGroup X →* H) : Continuous φ ↔ Continuous (φ ∘ ι) :=
  ⟨fun h => h.comp continuous_ι, continuous_of_continuous_comp_ι φ⟩

/-- The universal property: a continuous map from `X` to a topological group extends to a
continuous homomorphism. -/
@[continuity, fun_prop]
theorem continuous_lift {H : Type v} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]
    {f : X → H} (hf : Continuous f) : Continuous (lift f) :=
  continuous_of_continuous_comp_ι _ (by rw [lift_comp_ι]; exact hf)

/-! ### Separation for totally separated `X` -/

/-- Distinct words are separated by a continuous homomorphism to a discrete group. -/
theorem exists_continuous_hom_ne [TotallySeparatedSpace X] {w v : FreeTopGroup X}
    (hwv : w ≠ v) : ∃ (Q : Type u) (φ : FreeTopGroup X →* FreeGroup Q),
      Continuous[_, ⊥] φ ∧ φ w ≠ φ v := by
  classical
  let L : Finset X := ((toFreeGroup w).toWord ++ (toFreeGroup v).toWord).toFinset.image Prod.fst
  obtain ⟨s, hs, hinj⟩ := FreeBoolean.exists_isOpenSetoid_injOn L
  let _ : TopologicalSpace (Quotient s) := ⊥
  have : DiscreteTopology (Quotient s) := ⟨rfl⟩
  let φ : FreeTopGroup X →* FreeGroup (Quotient s) :=
    lift (fun x => FreeGroup.of (Quotient.mk s x))
  refine ⟨Quotient s, φ, ?_, ?_⟩
  · let _ : TopologicalSpace (FreeGroup (Quotient s)) := ⊥
    have : DiscreteTopology (FreeGroup (Quotient s)) := ⟨rfl⟩
    exact continuous_lift ((continuous_of_discreteTopology :
      Continuous (FreeGroup.of : Quotient s → FreeGroup (Quotient s))).comp
        (FreeTychParatop.continuous_quotientMk_bot hs))
  · rcases isEmpty_or_nonempty X with hX | hX
    · exact absurd (Subsingleton.elim (α := FreeGroup X) _ _) hwv
    let g : Quotient s → X := Function.invFunOn (Quotient.mk s) (L : Set X)
    have hφ (u : FreeTopGroup X) : φ u = FreeGroup.map (Quotient.mk s) (toFreeGroup u) := by
      revert u
      refine DFunLike.congr_fun (hom_ext (ψ := (FreeGroup.map (Quotient.mk s)).comp
        toFreeGroup.toMonoidHom) fun x => ?_)
      change FreeGroup.lift _ (FreeGroup.of x) = FreeGroup.map _ (FreeGroup.of x)
      rw [FreeGroup.lift_apply_of, FreeGroup.map.of]
    have hback (u : FreeTopGroup X) (hu : ∀ p ∈ (toFreeGroup u).toWord, p.1 ∈ L) :
        FreeGroup.map g (φ u) = toFreeGroup u := by
      rw [hφ, FreeGroup.map.comp]
      exact FreeGroup.map_eq_self_of_forall_mem_toWord _ _ fun p hp =>
        Function.invFunOn_eq (f := Quotient.mk s) ⟨p.1, hu p hp, rfl⟩ |> fun h =>
          hinj (Function.invFunOn_mem ⟨p.1, hu p hp, rfl⟩) (hu p hp) h
    intro h
    apply hwv
    have hw := hback w fun p hp => Finset.mem_image.2 ⟨p, List.mem_toFinset.2
      (List.mem_append_left _ hp), rfl⟩
    have hv := hback v fun p hp => Finset.mem_image.2 ⟨p, List.mem_toFinset.2
      (List.mem_append_right _ hp), rfl⟩
    rw [h] at hw
    exact toFreeGroup.injective (hw.symm.trans hv)

instance instT0Space [TotallySeparatedSpace X] : T0Space (FreeTopGroup X) := by
  refine t0Space_iff_inseparable _ |>.2 fun w v hwv => ?_
  by_contra hne
  obtain ⟨Q, φ, hφ, hne'⟩ := exists_continuous_hom_ne hne
  let _ : TopologicalSpace (FreeGroup Q) := ⊥
  have : DiscreteTopology (FreeGroup Q) := ⟨rfl⟩
  exact hne' ((hwv.map hφ).eq)

instance instT2Space [TotallySeparatedSpace X] : T2Space (FreeTopGroup X) := inferInstance

/-! ### The generator map is an embedding for zero-dimensional `X` -/

/-- For a clopen set `C`, the preimage of `C` is the trace on `X` of an open set: the indicator
of `C`, with values in the discrete group `ℤ`, extends continuously to `F(X)`. -/
theorem isOpen_induced_of_isClopen {C : Set X} (hC : IsClopen C) :
    IsOpen[TopologicalSpace.induced ι instTopologicalSpace] C := by
  let f : X → Multiplicative ℤ := C.mulIndicator fun _ => Multiplicative.ofAdd 1
  refine ⟨lift f ⁻¹' {Multiplicative.ofAdd 1},
    (isOpen_discrete _).preimage (continuous_lift (hC.continuous_mulIndicator continuous_const)),
    ?_⟩
  ext x
  by_cases hx : x ∈ C
  · simp [f, hx]
  · simp only [mem_preimage, lift_ι, mem_singleton_iff, f, Set.mulIndicator_of_notMem hx, hx,
      iff_false]
    exact fun h => absurd (congrArg Multiplicative.toAdd h) (by simp)

/-- For zero-dimensional `X`, the topology induced by `ι` is the topology of `X`. -/
theorem induced_ι [ZeroDimensionalSpace X] :
    TopologicalSpace.induced (ι : X → FreeTopGroup X) instTopologicalSpace =
      ‹TopologicalSpace X› := by
  refine le_antisymm ?_ (continuous_iff_le_induced.1 continuous_ι)
  intro U hU
  rw [isTopologicalBasis_isClopen.isOpen_iff] at hU
  have : U = ⋃ C ∈ {C : Set X | IsClopen C ∧ C ⊆ U}, C := by
    ext x
    simp only [mem_iUnion, exists_prop]
    exact ⟨fun hx => by obtain ⟨C, hC, hxC, hCU⟩ := hU x hx; exact ⟨C, ⟨hC, hCU⟩, hxC⟩,
      fun ⟨C, ⟨_, hCU⟩, hxC⟩ => hCU hxC⟩
  rw [this]
  exact @isOpen_biUnion _ _ (TopologicalSpace.induced ι instTopologicalSpace) _ _
    fun C hC => isOpen_induced_of_isClopen hC.1

/-- For zero-dimensional `X`, the generator map is a topological embedding. -/
theorem isEmbedding_ι [ZeroDimensionalSpace X] : IsEmbedding (ι : X → FreeTopGroup X) :=
  ⟨⟨induced_ι.symm⟩, ι_injective⟩

end FreeTopGroup

end TopologyByExample
