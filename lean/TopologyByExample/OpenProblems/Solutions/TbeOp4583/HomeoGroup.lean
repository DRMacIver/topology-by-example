/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.Algebra.Group.Defs

/-!
# The homeomorphism group of a compact Hausdorff space

For a compact Hausdorff space `K`, `HomeoGroup K` is the group `K ≃ₜ K` of self-homeomorphisms
of `K` under composition, with the topology induced by the compact-open topology on `C(K, K)`.
We show that it is a topological group: composition is jointly continuous because `K` is
locally compact, and inversion is continuous because, for a bijection `g`, the condition
`g⁻¹ '' A ⊆ U` is equivalent to `g '' Uᶜ ⊆ Aᶜ`, which turns subbasic open sets of the
compact-open topology into subbasic open sets. These are standard facts.

We also identify `HomeoGroup K` with the subspace of bijective maps in `C(K, K)`
(`homeoBij`), compatibly with the group structure.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4583

variable (K : Type*) [TopologicalSpace K]

/-- The group of self-homeomorphisms of `K`, with the compact-open topology. -/
def HomeoGroup : Type _ := K ≃ₜ K

namespace HomeoGroup

variable {K}

instance : Group (HomeoGroup K) := inferInstanceAs (Group (K ≃ₜ K))

instance : EquivLike (HomeoGroup K) K K := inferInstanceAs (EquivLike (K ≃ₜ K) K K)

/-- The underlying homeomorphism of an element of `HomeoGroup K`. -/
def toHomeomorph (g : HomeoGroup K) : K ≃ₜ K := g

/-- The underlying homeomorphism has the same underlying function. -/
@[simp]
theorem coe_toHomeomorph (g : HomeoGroup K) : ⇑g.toHomeomorph = ⇑g := rfl

/-- The underlying continuous map of an element of `HomeoGroup K`. -/
def toContinuousMap (g : HomeoGroup K) : C(K, K) := g.toHomeomorph.toContinuousMap

/-- The underlying continuous map has the same underlying function. -/
@[simp]
theorem coe_toContinuousMap (g : HomeoGroup K) : ⇑g.toContinuousMap = ⇑g := rfl

/-- Multiplication is composition. -/
@[simp]
theorem mul_apply (f g : HomeoGroup K) (x : K) : (f * g) x = f (g x) := rfl

/-- The identity element is the identity map. -/
@[simp]
theorem one_apply (x : K) : (1 : HomeoGroup K) x = x := rfl

/-- The inverse undoes the homeomorphism. -/
@[simp]
theorem inv_apply_self (g : HomeoGroup K) (x : K) : g⁻¹ (g x) = x :=
  Homeomorph.symm_apply_apply (g : K ≃ₜ K) x

/-- The homeomorphism undoes its inverse. -/
@[simp]
theorem apply_inv_self (g : HomeoGroup K) (x : K) : g (g⁻¹ x) = x :=
  Homeomorph.apply_symm_apply (g : K ≃ₜ K) x

/-- An element of `HomeoGroup K` as a bijective continuous map. -/
def toBij (g : HomeoGroup K) : {h : C(K, K) // Bijective h} :=
  ⟨g.toContinuousMap, EquivLike.bijective g⟩

/-- The topology on `HomeoGroup K` induced by the compact-open topology on `C(K, K)`. -/
instance : TopologicalSpace (HomeoGroup K) :=
  TopologicalSpace.induced (fun g : HomeoGroup K => g.toContinuousMap) inferInstance

/-- The map to `C(K, K)` is continuous. -/
theorem continuous_toContinuousMap :
    Continuous (fun g : HomeoGroup K => (g.toContinuousMap : C(K, K))) :=
  continuous_induced_dom

/-- A map into `HomeoGroup K` is continuous if its composite with the map to
`C(K, K)` is. -/
theorem continuous_of_toContinuousMap {X : Type*} [TopologicalSpace X] {f : X → HomeoGroup K}
    (h : Continuous fun x => ((f x).toContinuousMap : C(K, K))) : Continuous f :=
  continuous_induced_rng.2 h

/-- The map to the bijective continuous maps is continuous. -/
theorem continuous_toBij : Continuous (toBij : HomeoGroup K → {h : C(K, K) // Bijective h}) :=
  continuous_toContinuousMap.subtype_mk _

variable [CompactSpace K] [T2Space K]

/-- The homeomorphism group of a compact Hausdorff space is a topological group. -/
instance : IsTopologicalGroup (HomeoGroup K) where
  continuous_mul := by
    refine continuous_of_toContinuousMap ?_
    have : (fun p : HomeoGroup K × HomeoGroup K => (p.1 * p.2).toContinuousMap) =
        (fun q : C(K, K) × C(K, K) => q.2.comp q.1) ∘
          (fun p : HomeoGroup K × HomeoGroup K => (p.2.toContinuousMap, p.1.toContinuousMap)) :=
      rfl
    rw [this]
    exact ContinuousMap.continuous_comp'.comp
      ((continuous_toContinuousMap.comp continuous_snd).prodMk
        (continuous_toContinuousMap.comp continuous_fst))
  continuous_inv := by
    refine continuous_of_toContinuousMap ?_
    rw [continuous_generateFrom_iff]
    rintro _ ⟨A, hA, U, hU, rfl⟩
    have hpre : ((fun g : HomeoGroup K => (g⁻¹).toContinuousMap) ⁻¹'
        {f : C(K, K) | MapsTo f A U}) =
        (fun g : HomeoGroup K => g.toContinuousMap) ⁻¹' {f : C(K, K) | MapsTo f Uᶜ Aᶜ} := by
      ext g
      simp only [mem_preimage, mem_ofPred_eq, coe_toContinuousMap]
      constructor
      · intro h x hx hxA
        exact hx (by simpa using h hxA)
      · intro h x hx
        by_contra hU'
        exact h hU' (by simpa using hx)
    rw [hpre]
    exact isOpen_induced (ContinuousMap.isOpen_setOfPred_mapsTo
      (hU.isClosed_compl.isCompact) (hA.isClosed.isOpen_compl))

/-- The homeomorphism group of a compact Hausdorff space is a topological group. -/
theorem isTopologicalGroup_homeoGroup : IsTopologicalGroup (HomeoGroup K) := inferInstance

/-- A bijective continuous self-map of `K`, as an element of `HomeoGroup K`. -/
noncomputable def ofBij (h : {h : C(K, K) // Bijective h}) : HomeoGroup K :=
  Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective h.val h.property) h.val.continuous

/-- `HomeoGroup K` is homeomorphic to the subspace of bijective maps in `C(K, K)`. -/
noncomputable def homeoBij : HomeoGroup K ≃ₜ {h : C(K, K) // Bijective h} where
  toFun := toBij
  invFun := ofBij
  left_inv g := by
    apply DFunLike.coe_injective
    rfl
  right_inv h := by
    apply Subtype.ext
    ext x
    rfl
  continuous_toFun := continuous_toBij
  continuous_invFun :=
    continuous_of_toContinuousMap (continuous_subtypeVal.congr fun _ => rfl)

/-- `homeoBij` does not change the underlying function. -/
@[simp]
theorem homeoBij_apply (g : HomeoGroup K) (x : K) : (homeoBij g).val x = g x := rfl

/-- `homeoBij` sends the identity element to the identity map. -/
theorem homeoBij_one : ∀ x : K, (homeoBij (1 : HomeoGroup K)).val x = x := fun _ => rfl

/-- `homeoBij` sends products to composites. -/
theorem homeoBij_mul : ∀ (a b : HomeoGroup K) (x : K),
    (homeoBij (a * b)).val x = (homeoBij a).val ((homeoBij b).val x) := fun _ _ _ => rfl

end HomeoGroup

end TopologyByExample.OpenProblems.Solutions.TbeOp4583
