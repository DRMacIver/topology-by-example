/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.FreeBoolean.Carrier
public import Mathlib.Topology.Algebra.Group.GroupTopology
public import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.Instances.ZMod
public import Mathlib.Topology.Separation.Hausdorff

/-!
# The free Boolean topological group

For a topological space `X`, the *free Boolean topological group* `B(X)` is the free Boolean group
`FreeBoolean X` with the finest group topology for which the generator map `ι : X → B(X)` is
continuous. It exists because the infimum (in Mathlib's order, where `t₁ ≤ t₂` means that `t₁` is
finer) of a family of group topologies is a group topology, namely the infimum of the underlying
topologies; we take the infimum of all group topologies making `ι` continuous
(`FreeBoolean.freeGroupTopology`).

* `FreeBoolean.continuous_ι`: the generator map is continuous.
* `FreeBoolean.le_of_continuous_ι`: the topology of `B(X)` is finer than every group topology on
  `FreeBoolean X` for which `ι` is continuous. Continuity of a map out of `B(X)` may therefore be
  checked in any coarser group topology in which `ι` is continuous.
* `FreeBoolean.continuous_of_continuous_comp_ι`: a homomorphism from `B(X)` to a topological group
  is continuous as soon as its restriction to `X` is. In particular, every continuous map from `X`
  to a commutative topological group in which every element is its own inverse extends to a
  continuous homomorphism (`FreeBoolean.continuous_lift`), and a continuous map `X → Y` induces a
  continuous homomorphism `B(X) → B(Y)` (`FreeBoolean.continuous_map`).
* `FreeBoolean.continuous_word`: the word maps `Xⁿ → B(X)` are continuous.
* `FreeBoolean.continuous_parity`: the parity homomorphism to the discrete group of order two is
  continuous, so the elements with supports of even (or of odd) size form a clopen subgroup (or
  coset).
* If `ι` has a continuous left inverse `r : B(X) → X` (that is, `X` is a retract of `B(X)` via
  `ι`), then `ι` is an embedding (`FreeBoolean.isEmbedding_ι_of_leftInverse`), with closed range
  when `B(X)` is Hausdorff (`FreeBoolean.isClosedEmbedding_ι_of_leftInverse`), and every
  continuous map on `X` extends continuously to `B(X)`
  (`FreeBoolean.exists_continuous_extend_of_leftInverse`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

universe u v w

namespace FreeBoolean

variable {X : Type u} [TopologicalSpace X] {Y : Type v} [TopologicalSpace Y]

/-- The topology of the free Boolean topological group: the infimum, in the lattice of group
topologies (where smaller means finer), of all group topologies on `FreeBoolean X` for which the
generator map `ι` is continuous. -/
def freeGroupTopology (X : Type u) [TopologicalSpace X] : GroupTopology (FreeBoolean X) :=
  sInf {t | Continuous[_, t.toTopologicalSpace] (ι : X → FreeBoolean X)}

/-- The free Boolean topological group on a topological space `X`. -/
instance instTopologicalSpace : TopologicalSpace (FreeBoolean X) :=
  (freeGroupTopology X).toTopologicalSpace

instance instIsTopologicalGroup : IsTopologicalGroup (FreeBoolean X) :=
  (freeGroupTopology X).toIsTopologicalGroup

theorem instTopologicalSpace_eq :
    (instTopologicalSpace : TopologicalSpace (FreeBoolean X)) =
      sInf (GroupTopology.toTopologicalSpace ''
        {t | Continuous[_, t.toTopologicalSpace] (ι : X → FreeBoolean X)}) :=
  rfl

/-- The generator map `X → B(X)` is continuous. -/
@[continuity, fun_prop]
theorem continuous_ι : Continuous (ι : X → FreeBoolean X) := by
  rw [instTopologicalSpace_eq]
  exact continuous_sInf_rng.2 (by rintro _ ⟨g, hg, rfl⟩; exact hg)

/-- The topology of `B(X)` is finer than every group topology for which `ι` is continuous. -/
theorem le_of_continuous_ι {t : TopologicalSpace (FreeBoolean X)}
    (ht : @IsTopologicalGroup _ t _) (hι : Continuous[_, t] (ι : X → FreeBoolean X)) :
    instTopologicalSpace ≤ t :=
  sInf_le ⟨⟨t, ht⟩, hι, rfl⟩

/-- The identity of `FreeBoolean X` is continuous from the free topology to any group topology for
which `ι` is continuous. This is the form in which the universal property is used to prove the
continuity of maps out of `B(X)`. -/
theorem continuous_id_of_continuous_ι {t : TopologicalSpace (FreeBoolean X)}
    (ht : @IsTopologicalGroup _ t _) (hι : Continuous[_, t] (ι : X → FreeBoolean X)) :
    Continuous[instTopologicalSpace, t] id :=
  continuous_id_of_le (le_of_continuous_ι ht hι)

/-- A homomorphism from `B(X)` to a topological group is continuous if its restriction to `X` is
continuous. -/
theorem continuous_of_continuous_comp_ι {G : Type w} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] (φ : FreeBoolean X →* G) (hφ : Continuous (φ ∘ ι)) : Continuous φ := by
  have hgrp : @IsTopologicalGroup _ (TopologicalSpace.induced φ ‹_›) _ :=
    isTopologicalGroup_induced φ
  have hι : Continuous[_, TopologicalSpace.induced φ ‹_›] (ι : X → FreeBoolean X) :=
    continuous_induced_rng.2 hφ
  exact continuous_iff_le_induced.2 (le_of_continuous_ι hgrp hι)

theorem continuous_hom_iff {G : Type w} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] (φ : FreeBoolean X →* G) : Continuous φ ↔ Continuous (φ ∘ ι) :=
  ⟨fun h => h.comp continuous_ι, continuous_of_continuous_comp_ι φ⟩

/-- The topological universal property: a continuous map from `X` to a commutative topological
group in which every element is its own inverse extends to a continuous homomorphism on `B(X)`. -/
@[continuity, fun_prop]
theorem continuous_lift {G : Type w} [CommGroup G] [TopologicalSpace G] [IsTopologicalGroup G]
    (hG : ∀ g : G, g * g = 1) {f : X → G} (hf : Continuous f) : Continuous (lift hG f) :=
  continuous_of_continuous_comp_ι _ (by
    have : (lift hG f) ∘ ι = f := funext (lift_ι hG f)
    rwa [this])

/-- Functoriality: a continuous map `X → Y` induces a continuous homomorphism `B(X) → B(Y)`. -/
@[continuity, fun_prop]
theorem continuous_map {f : X → Y} (hf : Continuous f) : Continuous (map f) :=
  continuous_lift _ (continuous_ι.comp hf)

/-- The word maps `Xⁿ → B(X)` are continuous. -/
@[continuity, fun_prop]
theorem continuous_word (n : ℕ) : Continuous (word n : (Fin n → X) → FreeBoolean X) :=
  continuous_finsetProd _ fun i _ => continuous_ι.comp (continuous_apply i)

/-- The parity homomorphism is continuous for the discrete topology on the group of order two. -/
@[continuity, fun_prop]
theorem continuous_parity : Continuous (parity : FreeBoolean X → Multiplicative (ZMod 2)) :=
  continuous_lift _ continuous_const

/-- The elements of a given parity form a clopen set. -/
theorem isClopen_parity_preimage (a : Multiplicative (ZMod 2)) :
    IsClopen {g : FreeBoolean X | parity g = a} :=
  (isClopen_discrete {a}).preimage continuous_parity

/-- The elements with supports of odd size form a clopen set. -/
theorem isClopen_odd : IsClopen {g : FreeBoolean X | Odd (support g).card} := by
  have : {g : FreeBoolean X | Odd (support g).card} =
      {g | parity g = Multiplicative.ofAdd 1} := by
    ext g
    rw [mem_ofPred_eq, mem_ofPred_eq, parity_eq, EmbeddingLike.apply_eq_iff_eq,
      ZMod.natCast_eq_one_iff_odd]
  rw [this]
  exact isClopen_parity_preimage _

/-- The elements with supports of even size form a clopen set (an open subgroup). -/
theorem isClopen_even : IsClopen {g : FreeBoolean X | Even (support g).card} := by
  have : {g : FreeBoolean X | Even (support g).card} =
      {g | Odd (support g).card}ᶜ := by
    ext g
    simp [Nat.not_odd_iff_even]
  rw [this]
  exact isClopen_odd.compl

/-! ### Retractions -/

/-- If `ι` has a continuous left inverse, then `ι` is an embedding. -/
theorem isEmbedding_ι_of_leftInverse {r : FreeBoolean X → X} (hr : Continuous r)
    (h : Function.LeftInverse r ι) : IsEmbedding (ι : X → FreeBoolean X) :=
  h.isEmbedding hr continuous_ι

/-- If `B(X)` is Hausdorff and `ι` has a continuous left inverse, then `ι` is a closed
embedding. -/
theorem isClosedEmbedding_ι_of_leftInverse [T2Space (FreeBoolean X)] {r : FreeBoolean X → X}
    (hr : Continuous r) (h : Function.LeftInverse r ι) :
    IsClosedEmbedding (ι : X → FreeBoolean X) :=
  h.isClosedEmbedding hr continuous_ι

/-- If `ι` has a continuous left inverse `r`, every continuous map on `X` extends to a continuous
map on `B(X)` (namely its composite with `r`). -/
theorem exists_continuous_extend_of_leftInverse {Z : Type w} [TopologicalSpace Z]
    {r : FreeBoolean X → X} (hr : Continuous r) (h : Function.LeftInverse r ι) {f : X → Z}
    (hf : Continuous f) : ∃ F : FreeBoolean X → Z, Continuous F ∧ F ∘ ι = f :=
  ⟨f ∘ r, hf.comp hr, funext fun x => by simp [h x]⟩

end FreeBoolean

end TopologyByExample
