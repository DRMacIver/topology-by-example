/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeGroups.FreeTopGroup
public import Mathlib.Algebra.BigOperators.Finsupp.Basic
public import Mathlib.Data.Finsupp.Ext

/-!
# The Markov free abelian topological group

For a topological space `X`, the *Markov free abelian topological group* `A(X)` is the free
abelian group on `X` with the finest group topology making the generator map `ι : X → A(X)`
continuous (`FreeAbelianTopGroup.freeGroupTopology`, the infimum of all such group topologies).

The carrier is `Multiplicative (X →₀ ℤ)`, finitely supported integer-valued functions on `X`
written multiplicatively, rather than `FreeAbelianGroup X`: the coefficient of a point is then
plain function application, and the homomorphism induced by a map of generators is
`Finsupp.mapDomain`, whose injectivity on functions supported in a set on which the map is
injective is already in Mathlib (`Finsupp.mapDomain_injOn`).

Main results.

* `FreeAbelianTopGroup.continuous_lift`: every continuous map from `X` to a commutative
  topological group `H` extends to a continuous homomorphism `A(X) → H`, unique by
  `FreeAbelianTopGroup.hom_ext`.
* `FreeAbelianTopGroup.instT0Space`: if `X` is totally separated, `A(X)` is `T₀`, hence (being
  a topological group) regular and Hausdorff (`FreeAbelianTopGroup.instT2Space`). Two distinct
  elements are separated by the homomorphism to the discrete free abelian group on a finite clopen
  partition of `X` that separates the points of their supports.
* `FreeAbelianTopGroup.isEmbedding_ι`: if `X` is zero-dimensional, `ι` is a topological
  embedding: the indicator of a clopen set, viewed in the discrete group `ℤ`, extends continuously
  to `A(X)`.

Markov's theorem for arbitrary Tychonoff spaces is not formalized here; only the
zero-dimensional case is. The construction is the standard one (A. V. Arhangel'skii and
M. Tkachenko, *Topological Groups and Related Structures*, §7.1); the proofs are written for this
file.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

universe u v

/-- The free abelian group on `X`, as finitely supported integer-valued functions written
multiplicatively, to be equipped with the Markov free abelian topological group topology. -/
def FreeAbelianTopGroup (X : Type u) : Type u := Multiplicative (X →₀ ℤ)

namespace FreeAbelianTopGroup

variable {X : Type u}

instance : CommGroup (FreeAbelianTopGroup X) := inferInstanceAs (CommGroup (Multiplicative _))

/-- The identification with the multiplicative group of finitely supported functions. -/
def toFinsupp : FreeAbelianTopGroup X ≃* Multiplicative (X →₀ ℤ) := MulEquiv.refl _

/-- The generator map: the indicator function of a point. -/
def ι (x : X) : FreeAbelianTopGroup X := toFinsupp.symm (Multiplicative.ofAdd (Finsupp.single x 1))

/-- The generator map is injective. -/
theorem ι_injective : Function.Injective (ι : X → FreeAbelianTopGroup X) := fun _ _ h =>
  Finsupp.single_left_injective one_ne_zero (Multiplicative.ofAdd.injective h)

/-- The extension of a map to a commutative group. -/
def lift {H : Type v} [CommGroup H] (f : X → H) : FreeAbelianTopGroup X →* H :=
  (AddMonoidHom.toMultiplicativeLeft (Finsupp.liftAddHom fun x =>
    zmultiplesHom (Additive H) (Additive.ofMul (f x)))).comp toFinsupp.toMonoidHom

/-- The extension of `f` agrees with `f` on the generators. -/
@[simp] theorem lift_ι {H : Type v} [CommGroup H] (f : X → H) (x : X) : lift f (ι x) = f x := by
  change Additive.toMul (Finsupp.liftAddHom (fun x =>
    zmultiplesHom (Additive H) (Additive.ofMul (f x))) (Finsupp.single x 1)) = f x
  rw [Finsupp.liftAddHom_apply_single]
  simp

/-- The extension of `f` restricts to `f` along the generator map. -/
theorem lift_comp_ι {H : Type v} [CommGroup H] (f : X → H) : lift f ∘ ι = f :=
  funext (lift_ι f)

/-- Homomorphisms to a group that agree on the generators are equal. -/
theorem hom_ext {M : Type v} [Group M] {φ ψ : FreeAbelianTopGroup X →* M}
    (h : ∀ x, φ (ι x) = ψ (ι x)) : φ = ψ := by
  have key : φ.comp toFinsupp.symm.toMonoidHom = ψ.comp toFinsupp.symm.toMonoidHom := by
    refine Finsupp.mulHom_ext fun x n => ?_
    have hs : Multiplicative.ofAdd (Finsupp.single x n) =
        Multiplicative.ofAdd (Finsupp.single x (1 : ℤ)) ^ n := by
      rw [← ofAdd_zsmul, Finsupp.smul_single, smul_eq_mul, mul_one]
    simp only [MonoidHom.coe_comp, MulEquiv.coe_toMonoidHom, Function.comp_apply, hs, map_zpow]
    exact congrArg (· ^ n) (h x)
  ext g
  exact DFunLike.congr_fun key (toFinsupp g)

variable [TopologicalSpace X]

/-- The topology of the Markov free abelian topological group: the infimum, in the lattice of
group topologies (where smaller means finer), of all group topologies for which `ι` is
continuous. -/
def freeGroupTopology (X : Type u) [TopologicalSpace X] : GroupTopology (FreeAbelianTopGroup X) :=
  sInf {t | Continuous[_, t.toTopologicalSpace] (ι : X → FreeAbelianTopGroup X)}

instance instTopologicalSpace : TopologicalSpace (FreeAbelianTopGroup X) :=
  (freeGroupTopology X).toTopologicalSpace

instance instIsTopologicalGroup : IsTopologicalGroup (FreeAbelianTopGroup X) :=
  (freeGroupTopology X).toIsTopologicalGroup

/-- The topology of `A(X)` as an infimum of topologies. -/
theorem instTopologicalSpace_eq :
    (instTopologicalSpace : TopologicalSpace (FreeAbelianTopGroup X)) =
      sInf (GroupTopology.toTopologicalSpace ''
        {t | Continuous[_, t.toTopologicalSpace] (ι : X → FreeAbelianTopGroup X)}) :=
  rfl

/-- The generator map `X → A(X)` is continuous. -/
@[continuity, fun_prop]
theorem continuous_ι : Continuous (ι : X → FreeAbelianTopGroup X) := by
  rw [instTopologicalSpace_eq]
  exact continuous_sInf_rng.2 (by rintro _ ⟨g, hg, rfl⟩; exact hg)

/-- The topology of `A(X)` is finer than every group topology for which `ι` is continuous. -/
theorem le_of_continuous_ι {t : TopologicalSpace (FreeAbelianTopGroup X)}
    (ht : @IsTopologicalGroup _ t _) (hι : Continuous[_, t] (ι : X → FreeAbelianTopGroup X)) :
    instTopologicalSpace ≤ t :=
  sInf_le ⟨⟨t, ht⟩, hι, rfl⟩

/-- A homomorphism from `A(X)` to a topological group is continuous as soon as its restriction to
`X` is. -/
theorem continuous_of_continuous_comp_ι {H : Type v} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] (φ : FreeAbelianTopGroup X →* H) (hφ : Continuous (φ ∘ ι)) :
    Continuous φ :=
  continuous_iff_le_induced.2
    (le_of_continuous_ι (isTopologicalGroup_induced φ) (continuous_induced_rng.2 hφ))

/-- A homomorphism from `A(X)` to a topological group is continuous if and only if its
restriction to `X` is. -/
theorem continuous_hom_iff {H : Type v} [Group H] [TopologicalSpace H]
    [IsTopologicalGroup H] (φ : FreeAbelianTopGroup X →* H) :
    Continuous φ ↔ Continuous (φ ∘ ι) :=
  ⟨fun h => h.comp continuous_ι, continuous_of_continuous_comp_ι φ⟩

/-- The universal property: a continuous map from `X` to a commutative topological group extends
to a continuous homomorphism. -/
@[continuity, fun_prop]
theorem continuous_lift {H : Type v} [CommGroup H] [TopologicalSpace H] [IsTopologicalGroup H]
    {f : X → H} (hf : Continuous f) : Continuous (lift f) :=
  continuous_of_continuous_comp_ι _ (by rw [lift_comp_ι]; exact hf)

/-! ### Separation for totally separated `X` -/

/-- Distinct elements are separated by a continuous homomorphism to a discrete group. -/
theorem exists_continuous_hom_ne [TotallySeparatedSpace X] {g h : FreeAbelianTopGroup X}
    (hgh : g ≠ h) : ∃ (Q : Type u) (φ : FreeAbelianTopGroup X →* Multiplicative (Q →₀ ℤ)),
      Continuous[_, ⊥] φ ∧ φ g ≠ φ h := by
  classical
  let L : Finset X := (toFinsupp g).toAdd.support ∪ (toFinsupp h).toAdd.support
  obtain ⟨s, hs, hinj⟩ := FreeBoolean.exists_isOpenSetoid_injOn L
  let _ : TopologicalSpace (Quotient s) := ⊥
  have : DiscreteTopology (Quotient s) := ⟨rfl⟩
  let _ : TopologicalSpace (Multiplicative (Quotient s →₀ ℤ)) := ⊥
  have : DiscreteTopology (Multiplicative (Quotient s →₀ ℤ)) := ⟨rfl⟩
  let φ : FreeAbelianTopGroup X →* Multiplicative (Quotient s →₀ ℤ) :=
    lift fun x => Multiplicative.ofAdd (Finsupp.single (Quotient.mk s x) 1)
  refine ⟨Quotient s, φ, continuous_lift ((continuous_of_discreteTopology :
    Continuous fun q : Quotient s => Multiplicative.ofAdd (Finsupp.single q (1 : ℤ))).comp
      (FreeTychParatop.continuous_quotientMk_bot hs)), ?_⟩
  have hφ (u : FreeAbelianTopGroup X) :
      φ u = Multiplicative.ofAdd (Finsupp.mapDomain (Quotient.mk s) (toFinsupp u).toAdd) := by
    revert u
    refine DFunLike.congr_fun (hom_ext (ψ := (AddMonoidHom.toMultiplicative
      (Finsupp.mapDomain.addMonoidHom (Quotient.mk s))).comp toFinsupp.toMonoidHom)
      fun x => ?_)
    change φ (ι x) = Multiplicative.ofAdd (Finsupp.mapDomain (Quotient.mk s) (Finsupp.single x 1))
    rw [Finsupp.mapDomain_single]
    exact lift_ι _ x
  intro heq
  rw [hφ, hφ] at heq
  apply hgh
  refine toFinsupp.injective (Multiplicative.toAdd.injective ?_)
  exact Finsupp.mapDomain_injOn (L : Set X) hinj
    (fun x hx => Finset.mem_union_left _ hx) (fun x hx => Finset.mem_union_right _ hx)
    (Multiplicative.ofAdd.injective heq)

instance instT0Space [TotallySeparatedSpace X] : T0Space (FreeAbelianTopGroup X) := by
  refine t0Space_iff_inseparable _ |>.2 fun g h hgh => ?_
  by_contra hne
  obtain ⟨Q, φ, hφ, hne'⟩ := exists_continuous_hom_ne hne
  let _ : TopologicalSpace (Multiplicative (Q →₀ ℤ)) := ⊥
  have : DiscreteTopology (Multiplicative (Q →₀ ℤ)) := ⟨rfl⟩
  exact hne' ((hgh.map hφ).eq)

instance instT2Space [TotallySeparatedSpace X] : T2Space (FreeAbelianTopGroup X) := inferInstance

/-! ### The generator map is an embedding for zero-dimensional `X` -/

/-- For a clopen set `C`, the preimage of `C` is the trace on `X` of an open set: the indicator
of `C`, with values in the discrete group `ℤ`, extends continuously to `A(X)`. -/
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
    TopologicalSpace.induced (ι : X → FreeAbelianTopGroup X) instTopologicalSpace =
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
theorem isEmbedding_ι [ZeroDimensionalSpace X] : IsEmbedding (ι : X → FreeAbelianTopGroup X) :=
  ⟨⟨induced_ι.symm⟩, ι_injective⟩

end FreeAbelianTopGroup

end TopologyByExample
