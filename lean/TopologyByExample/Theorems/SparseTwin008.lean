/-
Copyright (c) 2026 David R. MacIver, Lucas Wiman, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Algebra.Order.Ring.Int
public import Mathlib.Algebra.Ring.Divisibility.Basic
import Mathlib.Data.Finset.Card
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Set.Finite.Lattice
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Ring
public import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.Algebra.Monoid.Defs
public import Mathlib.Topology.Algebra.PontryaginDual
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.DenseEmbedding
public import Mathlib.Topology.EMetricSpace.Paracompact
public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.GDelta.MetrizableSpace
public import Mathlib.Topology.Homeomorph.Lemmas
public import Mathlib.Topology.InductiveDimension.Classes
import Mathlib.Topology.Irreducible
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.Metrizable.Uniformity
public import Mathlib.Topology.Order.Basic
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.Piecewise
import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Separation.Hausdorff
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UnitInterval

/-!
# `TopologyByExample.Theorems.SparseTwin008`

Sparse DAG bundle of 13 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.BoxProduct.Basic
section _Consolidated_001

/-!
# The box topology

The box topology on an indexed product `∀ i, X i` has as a basis all products `Set.pi univ U` of
open sets `U i`, one for each coordinate. It is finer than the product topology, and Mathlib does
not define it. This file defines it and proves the small amount of theory that the box products
below need.

* `TopologyByExample.BoxProduct.boxTopology`: the topology.
* `isOpen_pi`, `isTopologicalBasis`, `mem_nhds_iff`: boxes form a basis.
* `boxTopology_le_pi`: the box topology is finer than the product topology; hence it is `T₁` and
  `T₂` when the factors are.
* `continuous_iff`, `isInducing_of_forall_exists_eq_preimage`: criteria for continuity into a box
  product and for being inducing, in terms of boxes only.
* `isClosedEmbedding_map`: coordinatewise closed embeddings induce a closed embedding of box
  products.
* `isClosedEmbedding_extend`: extending a family `ι → Z` along an injection `ι → J` by a constant
  is a closed embedding of box products (for `T₁` `Z`). In particular reindexing along an injection
  of the index set.

The definition has the same body as the local copies used in the problem statements, so those
agree with it definitionally.

This file was written by Claude (Anthropic's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.BoxProduct

universe u v w

/-- The box product topology on an indexed product `∀ i, X i`. -/
abbrev boxTopology {ι : Type u} (X : ι → Type v) [∀ i, TopologicalSpace (X i)] :
    TopologicalSpace (∀ i, X i) :=
  generateFrom {S : Set (∀ i, X i) |
    ∃ U : ∀ i, Set (X i), (∀ i, IsOpen (U i)) ∧ S = Set.pi univ U}

section Basic

variable {ι : Type u} {X : ι → Type v} [∀ i, TopologicalSpace (X i)]

/-- A box of open sets is open in the box topology. -/
theorem isOpen_pi {U : ∀ i, Set (X i)} (hU : ∀ i, IsOpen (U i)) :
    IsOpen[boxTopology X] (Set.pi univ U) :=
  isOpen_generateFrom_of_mem ⟨U, hU, rfl⟩

/-- The boxes of open sets form a basis of the box topology. -/
theorem isTopologicalBasis :
    @IsTopologicalBasis _ (boxTopology X)
      {S : Set (∀ i, X i) | ∃ U : ∀ i, Set (X i), (∀ i, IsOpen (U i)) ∧ S = Set.pi univ U} := by
  refine @IsTopologicalBasis.mk _ (boxTopology X) _ ?_ ?_ rfl
  · rintro t₁ ⟨U, hU, rfl⟩ t₂ ⟨V, hV, rfl⟩ x hx
    refine ⟨Set.pi univ fun i => U i ∩ V i, ⟨_, fun i => (hU i).inter (hV i), rfl⟩, ?_, ?_⟩
    · rwa [Set.pi_inter_distrib]
    · rw [Set.pi_inter_distrib]
  · refine Set.eq_univ_of_forall fun x =>
      ⟨Set.pi univ fun _ => univ, ⟨_, fun _ => isOpen_univ, rfl⟩, by simp⟩

/-- Neighbourhoods in the box topology: every neighbourhood of `x` contains a box of open sets
containing `x`. -/
theorem mem_nhds_iff {x : ∀ i, X i} {s : Set (∀ i, X i)} :
    s ∈ @nhds _ (boxTopology X) x ↔
      ∃ U : ∀ i, Set (X i), (∀ i, IsOpen (U i)) ∧ x ∈ Set.pi univ U ∧ Set.pi univ U ⊆ s := by
  rw [@IsTopologicalBasis.mem_nhds_iff _ (boxTopology X) _ _ _ isTopologicalBasis]
  constructor
  · rintro ⟨t, ⟨U, hU, rfl⟩, hx, hs⟩
    exact ⟨U, hU, hx, hs⟩
  · rintro ⟨U, hU, hx, hs⟩
    exact ⟨_, ⟨U, hU, rfl⟩, hx, hs⟩

/-- The box topology is finer than the product topology. -/
theorem boxTopology_le_pi :
    boxTopology X ≤ (Pi.topologicalSpace : TopologicalSpace (∀ i, X i)) := by
  refine continuous_id_iff_le.1 ?_
  refine @continuous_pi (∀ i, X i) ι X (boxTopology X) _ _ fun i => ?_
  rw [@continuous_def]
  intro V hV
  classical
  change IsOpen[boxTopology X] ((fun f : ∀ i, X i => f i) ⁻¹' V)
  have : (fun f : ∀ i, X i => f i) ⁻¹' V =
      Set.pi univ (Function.update (fun _ => (univ : Set _)) i V) := by
    ext f
    simp only [mem_preimage, mem_pi, mem_univ, true_implies]
    constructor
    · intro h j
      by_cases hj : j = i
      · subst hj; simpa using h
      · simp [hj]
    · intro h
      simpa using h i
  rw [this]
  refine isOpen_pi fun j => ?_
  by_cases hj : j = i
  · subst hj; simpa using hV
  · simp [hj]

/-- The identity from the box topology to the product topology is continuous. -/
theorem continuous_id_pi :
    Continuous[boxTopology X, Pi.topologicalSpace] (id : (∀ i, X i) → ∀ i, X i) :=
  continuous_id_iff_le.2 boxTopology_le_pi

/-- Each coordinate projection is continuous for the box topology. -/
theorem continuous_eval (i : ι) :
    Continuous[boxTopology X, _] (fun f : ∀ i, X i => f i) :=
  @Continuous.comp (∀ i, X i) (∀ i, X i) (X i) (boxTopology X) Pi.topologicalSpace _ _ _
    (continuous_apply i) continuous_id_pi

/-- The box topology on a product of `T₁` spaces is `T₁`. -/
theorem t1Space [∀ i, T1Space (X i)] : @T1Space _ (boxTopology X) :=
  @T1Space.mk _ (boxTopology X) fun x =>
    (isClosed_singleton (x := x) (X := ∀ i, X i)).mono boxTopology_le_pi

/-- The box topology on a product of Hausdorff spaces is Hausdorff. -/
theorem t2Space [∀ i, T2Space (X i)] : @T2Space _ (boxTopology X) :=
  @T2Space.of_injective_continuous _ _ (boxTopology X) _ _ id injective_id continuous_id_pi

/-- A map into a box product is continuous as soon as the preimage of every box is open. -/
theorem continuous_iff {Y : Type w} {tY : TopologicalSpace Y} {f : Y → ∀ i, X i} :
    Continuous[tY, boxTopology X] f ↔
      ∀ U : ∀ i, Set (X i), (∀ i, IsOpen (U i)) → IsOpen[tY] (f ⁻¹' Set.pi univ U) := by
  rw [continuous_generateFrom_iff]
  constructor
  · intro h U hU
    exact h _ ⟨U, hU, rfl⟩
  · rintro h _ ⟨U, hU, rfl⟩
    exact h U hU

/-- A map between box products that is continuous, and such that every box of the domain is the
preimage of a box of the codomain, is inducing. -/
theorem isInducing_of_forall_exists_eq_preimage {A : ι → Type w} [∀ i, TopologicalSpace (A i)]
    {J : Type*} {Y : J → Type*} [∀ j, TopologicalSpace (Y j)] {f : (∀ i, A i) → ∀ j, Y j}
    (hf : Continuous[boxTopology A, boxTopology Y] f)
    (h : ∀ O : ∀ i, Set (A i), (∀ i, IsOpen (O i)) →
      ∃ W : ∀ j, Set (Y j), (∀ j, IsOpen (W j)) ∧ f ⁻¹' Set.pi univ W = Set.pi univ O) :
    @IsInducing _ _ (boxTopology A) (boxTopology Y) f := by
  refine @IsInducing.mk _ _ (boxTopology A) (boxTopology Y) _ ?_
  rw [induced_generateFrom_eq]
  refine le_antisymm ?_ ?_
  · rw [le_generateFrom_iff_subset_isOpen]
    rintro _ ⟨_, ⟨W, hW, rfl⟩, rfl⟩
    exact continuous_iff.1 hf W hW
  · refine generateFrom_anti ?_
    rintro _ ⟨O, hO, rfl⟩
    obtain ⟨W, hW, hWO⟩ := h O hO
    exact ⟨_, ⟨W, hW, rfl⟩, hWO⟩

/-- Coordinatewise closed embeddings give a closed embedding of box products. -/
theorem isClosedEmbedding_map {A : ι → Type w} [∀ i, TopologicalSpace (A i)] {e : ∀ i, A i → X i}
    (he : ∀ i, IsClosedEmbedding (e i)) :
    @IsClosedEmbedding _ _ (boxTopology A) (boxTopology X) (Pi.map e) := by
  have hcont : Continuous[boxTopology A, boxTopology X] (Pi.map e) := by
    rw [continuous_iff]
    intro U hU
    have : Pi.map e ⁻¹' Set.pi univ U = Set.pi univ fun i => e i ⁻¹' U i := by
      ext f; simp [Pi.map]
    rw [this]
    exact isOpen_pi fun i => (hU i).preimage (he i).continuous
  have hind : @IsInducing _ _ (boxTopology A) (boxTopology X) (Pi.map e) := by
    refine isInducing_of_forall_exists_eq_preimage hcont fun O hO => ?_
    have : ∀ i, ∃ W : Set (X i), IsOpen W ∧ e i ⁻¹' W = O i := fun i =>
      (he i).isInducing.isOpen_iff.1 (hO i)
    choose W hW hWO using this
    refine ⟨W, hW, ?_⟩
    ext f; simp [Pi.map, ← hWO]
  have hrange : range (Pi.map e) = Set.pi univ fun i => range (e i) := by
    ext g
    constructor
    · rintro ⟨f, rfl⟩ i _
      exact ⟨f i, rfl⟩
    · intro hg
      choose f hf using fun i => hg i (mem_univ i)
      exact ⟨f, funext hf⟩
  have hinj : Injective (Pi.map e) := fun f g h =>
    funext fun i => (he i).injective (congrFun h i)
  refine @IsClosedEmbedding.mk _ _ (boxTopology A) (boxTopology X) _ ?_ ?_
  · exact @IsEmbedding.mk _ _ (boxTopology A) (boxTopology X) _ hind hinj
  · rw [hrange]
    exact (isClosed_set_pi fun i _ => (he i).isClosed_range).mono boxTopology_le_pi

end Basic

section Extend

variable {ι : Type u} {J : Type v} {Z : Type w} [TopologicalSpace Z]

/-- Extending a family `ι → Z` along an injection `φ : ι → J` by a constant is a closed embedding
of box products, when `Z` is `T₁`. (When `φ` is a bijection this is the homeomorphism induced by
reindexing.) -/
theorem isClosedEmbedding_extend [T1Space Z] {φ : ι → J} (hφ : Injective φ) (c : Z) :
    @IsClosedEmbedding _ _ (boxTopology fun _ : ι => Z) (boxTopology fun _ : J => Z)
      (fun f => Function.extend φ f fun _ => c) := by
  classical
  have hcont : Continuous[boxTopology fun _ : ι => Z, boxTopology fun _ : J => Z]
      (fun f => Function.extend φ f fun _ => c) := by
    rw [continuous_iff]
    intro W hW
    by_cases H : ∀ j, j ∉ range φ → c ∈ W j
    · have : (fun f : ι → Z => Function.extend φ f fun _ => c) ⁻¹' Set.pi univ W =
          Set.pi univ fun α => W (φ α) := by
        ext f
        simp only [mem_preimage, mem_pi, mem_univ, true_implies]
        constructor
        · intro h α
          simpa [hφ.extend_apply] using h (φ α)
        · intro h j
          by_cases hj : ∃ α, φ α = j
          · obtain ⟨α, rfl⟩ := hj
            simpa [hφ.extend_apply] using h α
          · rw [Function.extend_apply' _ _ _ hj]
            exact H j hj
      rw [this]
      exact isOpen_pi fun α => hW (φ α)
    · have : (fun f : ι → Z => Function.extend φ f fun _ => c) ⁻¹' Set.pi univ W = ∅ := by
        ext f
        simp only [mem_preimage, mem_pi, mem_univ, true_implies, mem_empty_iff_false, iff_false]
        intro h
        apply H
        intro j hj
        simpa [Function.extend_apply' _ _ _ hj] using h j
      rw [this]
      exact @isOpen_empty _ (boxTopology fun _ : ι => Z)
  have hind : @IsInducing _ _ (boxTopology fun _ : ι => Z) (boxTopology fun _ : J => Z)
      (fun f => Function.extend φ f fun _ => c) := by
    refine isInducing_of_forall_exists_eq_preimage hcont fun O hO => ?_
    refine ⟨Function.extend φ O fun _ => univ, fun j => ?_, ?_⟩
    · by_cases hj : ∃ α, φ α = j
      · obtain ⟨α, rfl⟩ := hj
        rw [hφ.extend_apply]
        exact hO α
      · rw [Function.extend_apply' _ _ _ hj]
        exact isOpen_univ
    · ext f
      simp only [mem_preimage, mem_pi, mem_univ, true_implies]
      constructor
      · intro h α
        have := h (φ α)
        rwa [hφ.extend_apply, hφ.extend_apply] at this
      · intro h j
        by_cases hj : ∃ α, φ α = j
        · obtain ⟨α, rfl⟩ := hj
          rw [hφ.extend_apply, hφ.extend_apply]
          exact h α
        · rw [Function.extend_apply' _ _ _ hj, Function.extend_apply' _ _ _ hj]
          trivial
  have hinj : Injective fun f : ι → Z => Function.extend φ f fun _ => c := fun f g h =>
    funext fun α => by simpa [hφ.extend_apply] using congrFun h (φ α)
  have hrange : range (fun f : ι → Z => Function.extend φ f fun _ => c) =
      Set.pi univ (Function.extend φ (fun _ => (univ : Set Z)) fun _ => ({c} : Set Z)) := by
    ext g
    constructor
    · rintro ⟨f, rfl⟩ j _
      by_cases hj : ∃ α, φ α = j
      · obtain ⟨α, rfl⟩ := hj
        simp [hφ.extend_apply]
      · simp [Function.extend_apply' _ _ _ hj]
    · intro hg
      refine ⟨fun α => g (φ α), funext fun j => ?_⟩
      by_cases hj : ∃ α, φ α = j
      · obtain ⟨α, rfl⟩ := hj
        simp [hφ.extend_apply]
      · have := hg j (mem_univ j)
        rw [Function.extend_apply' _ _ _ hj] at this
        change Function.extend φ _ _ j = g j
        rw [Function.extend_apply' _ _ _ hj]
        exact (mem_singleton_iff.1 this).symm
  refine @IsClosedEmbedding.mk _ _ (boxTopology fun _ : ι => Z) (boxTopology fun _ : J => Z) _
    (@IsEmbedding.mk _ _ (boxTopology fun _ : ι => Z) (boxTopology fun _ : J => Z) _ hind hinj) ?_
  rw [hrange]
  refine (isClosed_set_pi fun j _ => ?_).mono boxTopology_le_pi
  by_cases hj : ∃ α, φ α = j
  · obtain ⟨α, rfl⟩ := hj
    rw [hφ.extend_apply]
    exact isClosed_univ
  · rw [Function.extend_apply' _ _ _ hj]
    exact isClosed_singleton

end Extend

end TopologyByExample.BoxProduct

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CollapseQuotient
section _Consolidated_002

/-!
# Collapsing a closed set to a point

For a subset `A` of a space `X`, the quotient `X / A` identifies all points of `A` with each other
and nothing else. We show that collapsing a closed set preserves the T₁ property, normality,
perfect normality and paracompactness (for paracompact normal spaces), and the Baire property when
`A` has empty interior; and that collapsing a closed subset of a metrizable space that contains an
infinite closed discrete set of non-interior points gives a space that is not first countable.

## Main definitions

* `TopologyByExample.collapseSetoid A`: the equivalence relation identifying the points of `A`.
* `TopologyByExample.Collapse A`: the quotient space `X / A`.
* `TopologyByExample.Collapse.mk A`: the quotient map.

## Main statements

* `TopologyByExample.Collapse.isClosedMap_mk`: for closed `A` the quotient map is closed.
* `TopologyByExample.Collapse.t1Space`, `.normalSpace`, `.perfectlyNormalSpace`,
  `.paracompactSpace`, `.baireSpace`: what the quotient inherits.
* `TopologyByExample.Collapse.metrizable_collapse`: if `X` is metrizable and `A` is closed, then
  `X / A` is T₁, perfectly normal and paracompact.
* `TopologyByExample.Collapse.not_firstCountableTopology`: if moreover `A` contains an infinite
  closed discrete set of points that are not interior to `A`, then `X / A` is not first countable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

universe u

variable {X : Type u} [TopologicalSpace X]

/-- The equivalence relation on `X` identifying all points of `A` with each other, and nothing
else. -/
def collapseSetoid (A : Set X) : Setoid X where
  r x y := x = y ∨ (x ∈ A ∧ y ∈ A)
  iseqv :=
    { refl := fun _ ↦ Or.inl rfl
      symm := fun h ↦ h.elim (fun h ↦ Or.inl h.symm) fun h ↦ Or.inr ⟨h.2, h.1⟩
      trans := by
        rintro x y z (rfl | ⟨hx, hy⟩) (rfl | ⟨hy', hz⟩)
        · exact Or.inl rfl
        · exact Or.inr ⟨hy', hz⟩
        · exact Or.inr ⟨hx, hy⟩
        · exact Or.inr ⟨hx, hz⟩ }

/-- The space `X / A` obtained from `X` by collapsing `A` to a point, with the quotient
topology. -/
abbrev Collapse (A : Set X) : Type u := Quotient (collapseSetoid A)

namespace Collapse

variable {A : Set X}

/-- The quotient map `X → X / A`. -/
def mk (A : Set X) : X → Collapse A := Quotient.mk (collapseSetoid A)

omit [TopologicalSpace X] in
theorem mk_eq_mk_iff {x y : X} : mk A x = mk A y ↔ x = y ∨ (x ∈ A ∧ y ∈ A) :=
  Quotient.eq (r := collapseSetoid A)

omit [TopologicalSpace X] in
theorem mk_eq_mk_of_mem {x y : X} (hx : x ∈ A) (hy : y ∈ A) : mk A x = mk A y :=
  mk_eq_mk_iff.2 (Or.inr ⟨hx, hy⟩)

omit [TopologicalSpace X] in
theorem eq_of_mk_eq_mk_of_notMem {x y : X} (h : mk A x = mk A y) (hx : x ∉ A) : x = y :=
  (mk_eq_mk_iff.1 h).resolve_right fun h ↦ hx h.1

omit [TopologicalSpace X] in
theorem mem_of_mk_eq_mk_of_mem {x y : X} (h : mk A x = mk A y) (hy : y ∈ A) : x ∈ A := by
  rcases mk_eq_mk_iff.1 h with rfl | h
  · exact hy
  · exact h.1

omit [TopologicalSpace X] in
theorem surjective_mk : Function.Surjective (mk A) := Quotient.mk_surjective

theorem isQuotientMap_mk : IsQuotientMap (mk A) := isQuotientMap_quotient_mk'

@[continuity, fun_prop]
theorem continuous_mk : Continuous (mk A) := continuous_quotient_mk'

omit [TopologicalSpace X] in
/-- A set is *saturated* if, whenever it meets `A`, it contains `A`; then it is the preimage of
its image. -/
theorem preimage_image_mk {s : Set X} (hs : ∀ x ∈ s, x ∈ A → A ⊆ s) :
    mk A ⁻¹' (mk A '' s) = s := by
  ext y
  refine ⟨?_, fun hy ↦ ⟨y, hy, rfl⟩⟩
  rintro ⟨x, hx, hxy⟩
  rcases mk_eq_mk_iff.1 hxy with rfl | ⟨hxA, hyA⟩
  · exact hx
  · exact hs x hx hxA hyA

omit [TopologicalSpace X] in
theorem preimage_image_mk_of_disjoint {s : Set X} (hs : Disjoint s A) :
    mk A ⁻¹' (mk A '' s) = s :=
  preimage_image_mk fun _ hx hxA ↦ absurd hxA (hs.notMem_of_mem_left hx)

omit [TopologicalSpace X] in
theorem preimage_image_mk_of_subset {s : Set X} (hs : A ⊆ s) : mk A ⁻¹' (mk A '' s) = s :=
  preimage_image_mk fun _ _ _ ↦ hs

/-- The image of a saturated open set is open. -/
theorem isOpen_image_mk {s : Set X} (ho : IsOpen s) (hs : ∀ x ∈ s, x ∈ A → A ⊆ s) :
    IsOpen (mk A '' s) := by
  rw [← isQuotientMap_mk.isOpen_preimage, preimage_image_mk hs]
  exact ho

omit [TopologicalSpace X] in
/-- A preimage is saturated. -/
theorem saturated_preimage (t : Set (Collapse A)) :
    ∀ x ∈ mk A ⁻¹' t, x ∈ A → A ⊆ mk A ⁻¹' t := fun x hx hxA _ hy ↦ by
  rw [mem_preimage, mk_eq_mk_of_mem hy hxA]
  exact hx

/-- For a preimage `F` of a set, `A \ F` is either empty or `A`; in particular it is closed when
`A` is. -/
theorem isClosed_diff_preimage (hA : IsClosed A) (t : Set (Collapse A)) :
    IsClosed (A \ mk A ⁻¹' t) := by
  by_cases h : ∃ a ∈ A, a ∈ mk A ⁻¹' t
  · obtain ⟨a, ha, hat⟩ := h
    rw [sdiff_eq_empty.2 (saturated_preimage t a hat ha)]
    exact isClosed_empty
  · push Not at h
    rw [sdiff_eq_left.2 (disjoint_left.2 fun x hx hxt ↦ h x hx hxt)]
    exact hA

/-- Shrinking an open set `W ⊇ F`, where `F` is a preimage, to an open saturated set that still
contains `F`. -/
theorem saturate_open (hA : IsClosed A) (t : Set (Collapse A)) {W : Set X} (hW : IsOpen W)
    (hFW : mk A ⁻¹' t ⊆ W) :
    IsOpen (W \ (A \ mk A ⁻¹' t)) ∧ (∀ x ∈ W \ (A \ mk A ⁻¹' t), x ∈ A → A ⊆ W \ (A \ mk A ⁻¹' t))
      ∧ mk A ⁻¹' t ⊆ W \ (A \ mk A ⁻¹' t) := by
  refine ⟨hW.sdiff (isClosed_diff_preimage hA t), ?_, fun x hx ↦ ⟨hFW hx, fun h ↦ h.2 hx⟩⟩
  rintro x ⟨-, hx⟩ hxA y hy
  have hxt : x ∈ mk A ⁻¹' t := by
    by_contra hxt
    exact hx ⟨hxA, hxt⟩
  have hyt := saturated_preimage t x hxt hxA hy
  exact ⟨hFW hyt, fun h ↦ h.2 hyt⟩

/-- For closed `A`, the quotient map `X → X / A` is closed. -/
theorem isClosedMap_mk (hA : IsClosed A) : IsClosedMap (mk A) := by
  intro F hF
  rw [← isQuotientMap_mk.isClosed_preimage]
  by_cases h : (F ∩ A).Nonempty
  · obtain ⟨a, haF, haA⟩ := h
    have : mk A ⁻¹' (mk A '' F) = F ∪ A := by
      ext y
      refine ⟨?_, ?_⟩
      · rintro ⟨x, hx, hxy⟩
        rcases mk_eq_mk_iff.1 hxy with rfl | ⟨_, hy⟩
        · exact Or.inl hx
        · exact Or.inr hy
      · rintro (hy | hy)
        · exact ⟨y, hy, rfl⟩
        · exact ⟨a, haF, mk_eq_mk_of_mem haA hy⟩
    rw [this]
    exact hF.union hA
  · rw [preimage_image_mk_of_disjoint (disjoint_iff_inter_eq_empty.2
      (not_nonempty_iff_eq_empty.1 h))]
    exact hF

/-- Collapsing a closed subset of a T₁ space gives a T₁ space. -/
theorem t1Space [T1Space X] (hA : IsClosed A) : T1Space (Collapse A) := by
  refine ⟨fun q ↦ ?_⟩
  obtain ⟨x, rfl⟩ := surjective_mk q
  rw [← image_singleton]
  exact isClosedMap_mk hA _ isClosed_singleton

/-- Collapsing a closed subset of a normal space gives a normal space. -/
theorem normalSpace [NormalSpace X] (hA : IsClosed A) : NormalSpace (Collapse A) := by
  refine ⟨fun F G hF hG hFG ↦ ?_⟩
  have hF' : IsClosed (mk A ⁻¹' F) := hF.preimage continuous_mk
  have hG' : IsClosed (mk A ⁻¹' G) := hG.preimage continuous_mk
  obtain ⟨U, V, hU, hV, hFU, hGV, hUV⟩ := normal_separation hF' hG' (hFG.preimage _)
  obtain ⟨hU', hUs, hFU'⟩ := saturate_open hA F hU hFU
  obtain ⟨hV', hVs, hGV'⟩ := saturate_open hA G hV hGV
  refine ⟨_, _, isOpen_image_mk hU' hUs, isOpen_image_mk hV' hVs, ?_, ?_, ?_⟩
  · intro q hq
    obtain ⟨x, rfl⟩ := surjective_mk q
    exact ⟨x, hFU' hq, rfl⟩
  · intro q hq
    obtain ⟨x, rfl⟩ := surjective_mk q
    exact ⟨x, hGV' hq, rfl⟩
  · rw [disjoint_iff_inter_eq_empty, eq_empty_iff_forall_notMem]
    rintro q ⟨hqU, hqV⟩
    obtain ⟨x, rfl⟩ := surjective_mk q
    have hxU : x ∈ U \ (A \ mk A ⁻¹' F) := by
      rw [← preimage_image_mk hUs]
      exact hqU
    have hxV : x ∈ V \ (A \ mk A ⁻¹' G) := by
      rw [← preimage_image_mk hVs]
      exact hqV
    exact hUV.notMem_of_mem_left hxU.1 hxV.1

/-- Collapsing a closed subset of a perfectly normal space gives a perfectly normal space. -/
theorem perfectlyNormalSpace [PerfectlyNormalSpace X] (hA : IsClosed A) :
    PerfectlyNormalSpace (Collapse A) := by
  have := normalSpace hA
  refine ⟨fun F hF ↦ ?_⟩
  have hF' : IsClosed (mk A ⁻¹' F) := hF.preimage continuous_mk
  obtain ⟨W, hWo, hWeq⟩ := (PerfectlyNormalSpace.closed_gdelta hF').eq_iInter_nat
  have hFW : ∀ n, mk A ⁻¹' F ⊆ W n := fun n ↦ hWeq ▸ iInter_subset _ n
  have key := fun n ↦ saturate_open hA F (hWo n) (hFW n)
  have : F = ⋂ n, mk A '' (W n \ (A \ mk A ⁻¹' F)) := by
    ext q
    obtain ⟨x, rfl⟩ := surjective_mk q
    simp only [mem_iInter]
    refine ⟨fun hx n ↦ ⟨x, (key n).2.2 hx, rfl⟩, fun h ↦ ?_⟩
    have hx : ∀ n, x ∈ W n := fun n ↦ by
      have := h n
      rw [← mem_preimage, preimage_image_mk (key n).2.1] at this
      exact this.1
    have : x ∈ mk A ⁻¹' F := by
      rw [hWeq]
      exact mem_iInter.2 hx
    exact this
  rw [this]
  exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_image_mk (key n).1 (key n).2.1

/-- Collapsing a closed subset of a paracompact normal space gives a paracompact space. -/
theorem paracompactSpace [ParacompactSpace X] [NormalSpace X] (hA : IsClosed A) :
    ParacompactSpace (Collapse A) := by
  classical
  refine ⟨fun α s hso hsu ↦ ?_⟩
  have hso' : ∀ a, IsOpen (mk A ⁻¹' s a) := fun a ↦ (hso a).preimage continuous_mk
  have hsu' : ⋃ a, mk A ⁻¹' s a = univ := by rw [← preimage_iUnion, hsu, preimage_univ]
  obtain ⟨t, hto, htu, htlf, hts⟩ := precise_refinement _ hso' hsu'
  rcases A.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
  · have hsat : ∀ (u : Set X), ∀ x ∈ u, x ∈ (∅ : Set X) → (∅ : Set X) ⊆ u :=
      fun _ _ _ h ↦ absurd h (notMem_empty _)
    refine ⟨α, fun b ↦ mk ∅ '' t b, fun b ↦ isOpen_image_mk (hto b) (hsat _), ?_, ?_,
      fun b ↦ ⟨b, by rw [image_subset_iff]; exact hts b⟩⟩
    · rw [← image_iUnion, htu, image_univ_of_surjective surjective_mk]
    · intro q
      obtain ⟨x, rfl⟩ := surjective_mk q
      obtain ⟨N, hN, hNf⟩ := htlf x
      obtain ⟨V, hVN, hVo, hxV⟩ := mem_nhds_iff.1 hN
      refine ⟨mk ∅ '' V, (isOpen_image_mk hVo (hsat _)).mem_nhds ⟨x, hxV, rfl⟩, hNf.subset ?_⟩
      rintro b ⟨_, ⟨y, hy, rfl⟩, ⟨z, hz, hzy⟩⟩
      obtain rfl := eq_of_mk_eq_mk_of_notMem hzy (notMem_empty z)
      exact ⟨z, hy, hVN hz⟩
  · obtain ⟨a₀, ha₀⟩ := mem_iUnion.1 (hsu ▸ mem_univ (mk A a))
    have hAs : A ⊆ mk A ⁻¹' s a₀ := fun y hy ↦ by
      rw [mem_preimage, mk_eq_mk_of_mem hy ha]
      exact ha₀
    obtain ⟨O, hOo, hAO, hOc⟩ := normal_exists_closure_subset hA (hso' a₀) hAs
    have hdisj : ∀ b, Disjoint (t b \ closure O) A := fun b ↦
      disjoint_left.2 fun x hx hxA ↦ hx.2 (subset_closure (hAO hxA))
    let u : α → Set (Collapse A) :=
      Function.update (fun b ↦ mk A '' (t b \ closure O)) a₀ (s a₀)
    have hu : ∀ b, b ≠ a₀ → u b = mk A '' (t b \ closure O) := fun b hb ↦ by simp [u, hb]
    have hua : u a₀ = s a₀ := by simp [u]
    refine ⟨α, u, fun b ↦ ?_, ?_, ?_, fun b ↦ ⟨b, ?_⟩⟩
    · by_cases hb : b = a₀
      · rw [hb, hua]
        exact hso a₀
      · rw [hu b hb]
        exact isOpen_image_mk ((hto b).sdiff isClosed_closure)
          fun x hx hxA ↦ absurd hxA ((hdisj b).notMem_of_mem_left hx)
    · refine eq_univ_of_forall fun q ↦ ?_
      obtain ⟨x, rfl⟩ := surjective_mk q
      rw [mem_iUnion]
      by_cases hx : x ∈ closure O
      · exact ⟨a₀, hua ▸ hOc hx⟩
      · obtain ⟨b, hb⟩ := mem_iUnion.1 (htu ▸ mem_univ x)
        by_cases hba : b = a₀
        · subst hba
          exact ⟨b, hua ▸ hts b hb⟩
        · exact ⟨b, (hu b hba).symm ▸ ⟨x, ⟨hb, hx⟩, rfl⟩⟩
    · intro q
      obtain ⟨x, rfl⟩ := surjective_mk q
      by_cases hxA : x ∈ A
      · refine ⟨mk A '' O, (isOpen_image_mk hOo fun _ _ _ ↦ hAO).mem_nhds ⟨x, hAO hxA, rfl⟩,
          (finite_singleton a₀).subset ?_⟩
        rintro b ⟨_, hbu, ⟨y, hyO, rfl⟩⟩
        by_contra hb
        rw [hu b hb] at hbu
        obtain ⟨z, hz, hzy⟩ := hbu
        have hzA : z ∉ A := (hdisj b).notMem_of_mem_left hz
        obtain rfl := eq_of_mk_eq_mk_of_notMem hzy hzA
        exact hz.2 (subset_closure hyO)
      · obtain ⟨N, hN, hNf⟩ := htlf x
        obtain ⟨V, hVN, hVo, hxV⟩ := mem_nhds_iff.1 hN
        have hVA : Disjoint (V \ A) A := disjoint_sdiff_left
        refine ⟨mk A '' (V \ A), (isOpen_image_mk (hVo.sdiff hA)
          fun y hy hyA ↦ absurd hyA (hVA.notMem_of_mem_left hy)).mem_nhds ⟨x, ⟨hxV, hxA⟩, rfl⟩,
          (hNf.insert a₀).subset ?_⟩
        rintro b ⟨_, hbu, ⟨y, hyV, rfl⟩⟩
        by_cases hb : b = a₀
        · exact Or.inl hb
        · right
          rw [hu b hb] at hbu
          obtain ⟨z, hz, hzy⟩ := hbu
          obtain rfl := eq_of_mk_eq_mk_of_notMem hzy ((hdisj b).notMem_of_mem_left hz)
          exact ⟨z, hz.1, hVN hyV.1⟩
    · by_cases hb : b = a₀
      · rw [hb, hua]
      · rw [hu b hb, image_subset_iff]
        exact sdiff_subset.trans (hts b)

/-- Collapsing a closed subset with empty interior of a Baire space gives a Baire space. -/
theorem baireSpace [BaireSpace X] (hA : IsClosed A) (hAi : interior A = ∅) :
    BaireSpace (Collapse A) := by
  refine ⟨fun G hGo hGd ↦ ?_⟩
  have hd : ∀ n, Dense (mk A ⁻¹' G n) := fun n ↦ by
    rw [dense_iff_inter_open]
    rintro V hVo ⟨x, hxV⟩
    have hVA : (V \ A).Nonempty := by
      by_contra h
      rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
      have := interior_maximal h hVo hxV
      rw [hAi] at this
      exact this
    have hVsat : ∀ y ∈ V \ A, y ∈ A → A ⊆ V \ A := fun y hy hyA ↦ absurd hyA hy.2
    obtain ⟨q, hqV, hqG⟩ := (hGd n).inter_open_nonempty _ (isOpen_image_mk (hVo.sdiff hA) hVsat)
      (hVA.image _)
    obtain ⟨y, hy, rfl⟩ := hqV
    exact ⟨y, hy.1, hqG⟩
  have := dense_iInter_of_isOpen_nat (fun n ↦ (hGo n).preimage continuous_mk) hd
  refine (surjective_mk.denseRange.dense_image continuous_mk this).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  exact mem_iInter.2 fun n ↦ mem_iInter.1 hx n

/-- **Collapsing a closed subset of a metrizable space.** If `X` is metrizable and `A ⊆ X` is
closed, then `X / A` is T₁, perfectly normal and paracompact. -/
theorem metrizable_collapse [MetrizableSpace X] (hA : IsClosed A) :
    T1Space (Collapse A) ∧ PerfectlyNormalSpace (Collapse A) ∧ ParacompactSpace (Collapse A) := by
  let _ := TopologicalSpace.metrizableSpaceMetric X
  exact ⟨t1Space hA, perfectlyNormalSpace hA, paracompactSpace hA⟩

/-- **The collapsed point has no countable neighbourhood base.** If `X` is metrizable, `A ⊆ X` is
closed, and `A` contains an infinite set `D`, closed and discrete in `X`, none of whose points is
interior to `A`, then `X / A` is not first countable. -/
theorem not_firstCountableTopology [MetrizableSpace X] (hA : IsClosed A) {D : Set X}
    (hDA : D ⊆ A) (hD : D.Infinite) (hDc : IsClosed D) (hDd : IsDiscrete D)
    (hDi : Disjoint D (interior A)) : ¬FirstCountableTopology (Collapse A) := by
  let _ := TopologicalSpace.metrizableSpaceMetric X
  intro hfc
  obtain ⟨a, haD⟩ := hD.nonempty
  set p := mk A a
  obtain ⟨W, hW⟩ := (𝓝 p).exists_antitone_basis
  let e := hD.natEmbedding
  have he : ∀ n, (e n : X) ∈ A := fun n ↦ hDA (e n).property
  have hpe : ∀ n, mk A (e n) = p := fun n ↦ mk_eq_mk_of_mem (he n) (hDA haD)
  -- choose `x n` near `e n`, in the preimage of `W n`, outside `A`
  have hx : ∀ n : ℕ, ∃ x, x ∈ mk A ⁻¹' W n ∧ dist x (e n) < 1 / (n + 1) ∧ x ∉ A := by
    intro n
    have hN : mk A ⁻¹' W n ∩ Metric.ball (e n : X) (1 / (n + 1)) ∈ 𝓝 (e n : X) := by
      refine inter_mem (continuous_mk.continuousAt.preimage_mem_nhds ?_)
        (Metric.ball_mem_nhds _ (by positivity))
      rw [hpe n]
      exact hW.mem n
    by_contra h
    push Not at h
    have hsub : mk A ⁻¹' W n ∩ Metric.ball (e n : X) (1 / (n + 1)) ⊆ A :=
      fun x hx' ↦ h x hx'.1 hx'.2
    exact hDi.notMem_of_mem_left (e n).property
      (interior_mono hsub (mem_interior_iff_mem_nhds.2 hN))
  choose x hxW hxd hxA using hx
  -- the points `x n` form a closed set
  have hlf : LocallyFinite fun n ↦ ({x n} : Set X) := by
    intro y
    have : ∃ r > 0, ∀ z ∈ D, dist z y < r → z = y := by
      by_cases hy : y ∈ D
      · have : IsOpen ({(⟨y, hy⟩ : D)} : Set D) := by
          have := hDd.to_subtype
          exact isOpen_discrete _
        obtain ⟨U, hUo, hU⟩ := isOpen_induced_iff.1 this
        have hyU : y ∈ U := by
          have : (⟨y, hy⟩ : D) ∈ ((↑) : D → X) ⁻¹' U := by rw [hU]; rfl
          exact this
        obtain ⟨r, hr, hrU⟩ := Metric.isOpen_iff.1 hUo y hyU
        refine ⟨r, hr, fun z hz hzr ↦ ?_⟩
        have : (⟨z, hz⟩ : D) ∈ ((↑) : D → X) ⁻¹' U := hrU hzr
        rw [hU] at this
        exact congrArg Subtype.val this
      · obtain ⟨r, hr, hrD⟩ := Metric.isOpen_iff.1 hDc.isOpen_compl y hy
        exact ⟨r, hr, fun z hz hzr ↦ absurd hz (hrD hzr)⟩
    obtain ⟨r, hr, hrD⟩ := this
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt (half_pos hr)
    refine ⟨Metric.ball y (r / 2), Metric.ball_mem_nhds _ (half_pos hr), ?_⟩
    have hsub : {n | (e n : X) = y}.Subsingleton := fun n hn m hm ↦
      e.injective (Subtype.ext (hn.trans hm.symm))
    refine ((finite_lt_nat N).union hsub.finite).subset ?_
    rintro n ⟨_, rfl, hxn⟩
    by_cases hnN : n < N
    · exact Or.inl hnN
    · right
      have hNn : (N : ℝ) ≤ n := by exact_mod_cast not_lt.1 hnN
      have h1 : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) (by linarith)
      refine hrD _ (e n).property ?_
      calc dist (e n : X) y ≤ dist (e n : X) (x n) + dist (x n) y := dist_triangle _ _ _
        _ < r / 2 + r / 2 := by
          refine add_lt_add ?_ (Metric.mem_ball.1 hxn)
          rw [dist_comm]
          exact (hxd n).trans_le (h1.trans hN.le)
        _ = r := add_halves r
  have hF : IsClosed (⋃ n, ({x n} : Set X)) := hlf.isClosed_iUnion fun _ ↦ isClosed_singleton
  have hFA : Disjoint (⋃ n, ({x n} : Set X)) A := by
    refine disjoint_left.2 fun z hz hzA ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.1 hz
    rw [mem_singleton_iff] at hn
    exact hxA n (hn ▸ hzA)
  have hp : (mk A '' ⋃ n, ({x n} : Set X))ᶜ ∈ 𝓝 p := by
    refine (isClosedMap_mk hA _ hF).isOpen_compl.mem_nhds ?_
    rintro ⟨z, hz, hzp⟩
    exact hFA.notMem_of_mem_left hz (mem_of_mk_eq_mk_of_mem hzp (hDA haD))
  obtain ⟨n, -, hn⟩ := hW.toHasBasis.mem_iff.1 hp
  exact hn (hxW n) ⟨x n, mem_iUnion.2 ⟨n, rfl⟩, rfl⟩

end Collapse

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CompactAbelian.Defs
section _Consolidated_003

/-!
# Shared definitions for the theory of determined compact abelian groups

`CharsSeparate G` says that the continuous characters `G → Circle` separate the points of `G`.
For compact Hausdorff abelian groups this is the abelian case of the Peter–Weyl theorem;
`CompactAbelianCharsSeparate` is that statement for every such group in `Type`. The files of
this directory prove it and use it to show that a compact Hausdorff abelian group is determined
exactly when it is metrizable.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

/-- The continuous characters of `G` separate points: every `g ≠ 1` is moved by some
continuous homomorphism `G → Circle`. -/
def CharsSeparate (G : Type*) [Monoid G] [TopologicalSpace G] : Prop :=
  ∀ g : G, g ≠ 1 → ∃ χ : ContinuousMonoidHom G Circle, χ g ≠ 1

/-- Continuous characters separate the points of every compact Hausdorff abelian topological
group in `Type`. -/
def CompactAbelianCharsSeparate : Prop :=
  ∀ (K : Type) [CommGroup K] [TopologicalSpace K],
    IsTopologicalGroup K → CompactSpace K → T2Space K → CharsSeparate K

end TopologyByExample.OpenProblems.Solutions.CompactAbelian

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.ConeIntegers
section _Consolidated_004

/-!
# The cone topology on the integers

The *cone topology* on `ℤ` has as a basis the sets `j + 2 ^ m ℕ = {x | j ≤ x ∧ 2 ^ m ∣ x - j}`.
It is Hausdorff, addition is jointly continuous, `2 ^ n → 0`, and every compact set is bounded
below. We record the facts about its compact sets (`ConeIntegers.IsConeCompact`): they are closed
under finite unions, intersections and translation, are bounded below, and include the sets
`{0} ∪ {2 ^ n | n ≥ N}`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Pointwise

namespace TopologyByExample.ConeIntegers

/-- The integers with the cone topology. -/
def ConeInt : Type := ℤ

namespace ConeInt

instance : AddCommGroup ConeInt := inferInstanceAs (AddCommGroup ℤ)

/-- The basic open set `j + 2 ^ m ℕ`. -/
def cone (j : ℤ) (m : ℕ) : Set ℤ := {x | j ≤ x ∧ (2 : ℤ) ^ m ∣ x - j}

instance : TopologicalSpace ConeInt :=
  TopologicalSpace.generateFrom (range fun p : ℤ × ℕ ↦ cone p.1 p.2)

theorem mem_cone_self (j : ℤ) (m : ℕ) : j ∈ cone j m := ⟨le_rfl, by simp⟩

theorem isOpen_cone (j : ℤ) (m : ℕ) : IsOpen (X := ConeInt) (cone j m) :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨(j, m), rfl⟩

theorem cone_subset {j x : ℤ} {m : ℕ} (hx : x ∈ cone j m) : cone x m ⊆ cone j m := by
  rintro y ⟨hy, hd⟩
  refine ⟨hx.1.trans hy, ?_⟩
  have := dvd_add hd hx.2
  simpa using this

theorem cone_antitone (j : ℤ) : Antitone (cone j) := by
  intro m n hmn x ⟨hx, hd⟩
  exact ⟨hx, (pow_dvd_pow 2 hmn).trans hd⟩

theorem nhds_eq (x : ConeInt) : 𝓝 x = ⨅ m : ℕ, 𝓟 (cone x m) := by
  refine le_antisymm (le_iInf fun m ↦ le_principal_iff.2 ((isOpen_cone x m).mem_nhds
    (mem_cone_self x m))) ?_
  rw [TopologicalSpace.nhds_generateFrom]
  refine le_iInf₂ fun s ⟨hxs, hs⟩ ↦ ?_
  obtain ⟨⟨j, m⟩, rfl⟩ := hs
  exact iInf_le_of_le m (principal_mono.2 (cone_subset hxs))

theorem nhds_basis (x : ConeInt) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (cone x) := by
  rw [nhds_eq]
  exact hasBasis_iInf_principal (cone_antitone x).directed_ge

instance : T2Space ConeInt := by
  refine ⟨fun (x : ℤ) (y : ℤ) hxy ↦ ?_⟩
  let m := (x - y).natAbs
  refine ⟨cone x m, cone y m, isOpen_cone x m, isOpen_cone y m, mem_cone_self x m,
    mem_cone_self y m, Set.disjoint_left.2 fun z hzx hzy ↦ ?_⟩
  have hd : (2 : ℤ) ^ m ∣ x - y := by
    have := dvd_sub hzy.2 hzx.2
    convert this using 1
    ring
  have hne : x - y ≠ 0 := sub_ne_zero.2 hxy
  have h1 : 2 ^ m ∣ m := by
    have := Int.natAbs_dvd_natAbs.2 hd
    simpa [m, Int.natAbs_pow] using this
  have h2 : 2 ^ m ≤ m := Nat.le_of_dvd (by omega) h1
  exact absurd h2 (not_le.2 (Nat.lt_two_pow_self))

theorem add_mem_cone {a b c d : ℤ} {m : ℕ} (h1 : c ∈ cone a m) (h2 : d ∈ cone b m) :
    c + d ∈ cone (a + b) m := by
  refine ⟨add_le_add h1.1 h2.1, ?_⟩
  have := dvd_add h1.2 h2.2
  convert this using 1
  ring

instance : ContinuousAdd ConeInt := by
  refine ⟨continuous_iff_continuousAt.2 fun p ↦ ?_⟩
  refine ((nhds_basis p.1).prod_nhds (nhds_basis p.2)).tendsto_iff (nhds_basis _) |>.2
    fun m _ ↦ ⟨(m, m), ⟨trivial, trivial⟩, fun q hq ↦ ?_⟩
  exact add_mem_cone hq.1 hq.2

theorem isOpen_Ici (c : ℤ) : IsOpen (X := ConeInt) (Ici c : Set ℤ) := by
  refine isOpen_iff_mem_nhds.2 fun (x : ℤ) (hx : c ≤ x) ↦ (nhds_basis x).mem_iff.2 ⟨0, trivial, ?_⟩
  exact fun (y : ℤ) (hy : y ∈ cone x 0) ↦ (show c ≤ y from le_trans hx hy.1)

end ConeInt

open ConeInt

/-- A set of integers is *cone-compact* if it is compact in the cone topology. -/
def IsConeCompact (L : Set ℤ) : Prop := IsCompact (X := ConeInt) L

/-- The smearing sets `Q N = {0} ∪ {2 ^ n : n ≥ N}`. -/
def Q (N : ℕ) : Set ℤ := insert 0 (range fun n : ℕ ↦ (2 : ℤ) ^ (n + N))

theorem zero_mem_Q (N : ℕ) : (0 : ℤ) ∈ Q N := mem_insert _ _

theorem two_pow_mem_Q {N n : ℕ} (h : N ≤ n) : (2 : ℤ) ^ n ∈ Q N :=
  mem_insert_of_mem _ ⟨n - N, by simp only [Nat.sub_add_cancel h]⟩

theorem Q_antitone : Antitone Q := by
  intro M N hMN x hx
  rcases hx with rfl | ⟨n, rfl⟩
  · exact zero_mem_Q M
  · exact two_pow_mem_Q (by omega)

theorem isConeCompact_empty : IsConeCompact ∅ := isCompact_empty

theorem isConeCompact_singleton (l : ℤ) : IsConeCompact {l} := isCompact_singleton (X := ConeInt)

theorem IsConeCompact.union {L M : Set ℤ} (hL : IsConeCompact L) (hM : IsConeCompact M) :
    IsConeCompact (L ∪ M) :=
  IsCompact.union (X := ConeInt) hL hM

theorem isConeCompact_biUnion {ι : Type*} {s : Set ι} (hs : s.Finite) {L : ι → Set ℤ}
    (hL : ∀ i ∈ s, IsConeCompact (L i)) : IsConeCompact (⋃ i ∈ s, L i) :=
  hs.isCompact_biUnion (X := ConeInt) hL

theorem IsConeCompact.isClosed {L : Set ℤ} (hL : IsConeCompact L) : IsClosed (X := ConeInt) L :=
  IsCompact.isClosed (X := ConeInt) hL

theorem IsConeCompact.diff {L U : Set ℤ} (hL : IsConeCompact L) (hU : IsOpen (X := ConeInt) U) :
    IsConeCompact (L \ U) :=
  IsCompact.diff (X := ConeInt) hL hU

theorem IsConeCompact.inter {L M : Set ℤ} (hL : IsConeCompact L) (hM : IsConeCompact M) :
    IsConeCompact (L ∩ M) :=
  IsCompact.inter (X := ConeInt) hL hM

/-- The translate `{l | l - c ∈ L}` of a cone-compact set is cone-compact. -/
theorem IsConeCompact.translate {L : Set ℤ} (hL : IsConeCompact L) (c : ℤ) :
    IsConeCompact {l | l - c ∈ L} := by
  have h : {l : ℤ | l - c ∈ L} = (fun x : ℤ ↦ x + c) '' L := by
    ext l
    refine ⟨fun hl ↦ ⟨l - c, hl, by ring⟩, ?_⟩
    rintro ⟨x, hx, rfl⟩
    simpa using hx
  rw [IsConeCompact, h]
  exact IsCompact.image (X := ConeInt) (Y := ConeInt) hL
    (continuous_add_const (show ConeInt from c))

theorem isConeCompact_Q (N : ℕ) : IsConeCompact (Q N) := by
  refine Tendsto.isCompact_insert_range (X := ConeInt) ?_
  refine (nhds_basis (0 : ℤ)).tendsto_right_iff.2 fun m _ ↦ ?_
  filter_upwards [eventually_ge_atTop m] with n hn
  change (0 : ℤ) ≤ 2 ^ (n + N) ∧ (2 : ℤ) ^ m ∣ 2 ^ (n + N) - 0
  refine ⟨by positivity, ?_⟩
  rw [sub_zero]
  exact pow_dvd_pow 2 (by omega)

theorem IsConeCompact.preimage_add {L : Set ℤ} (hL : IsConeCompact L) (c : ℤ) :
    IsConeCompact {l | c + l ∈ L} := by
  convert hL.translate (-c) using 2
  simp [add_comm]

theorem IsConeCompact.add_Q {L : Set ℤ} (hL : IsConeCompact L) (N : ℕ) : IsConeCompact (L + Q N) :=
  IsCompact.add (N := ConeInt) hL (isConeCompact_Q N)

/-- Cone-compact sets are bounded below. -/
theorem IsConeCompact.exists_le {L : Set ℤ} (hL : IsConeCompact L) : ∃ b : ℤ, ∀ l ∈ L, b ≤ l := by
  obtain ⟨n, hn⟩ := IsCompact.elim_directed_cover (X := ConeInt) hL
    (fun n : ℕ ↦ (Ici (-(n : ℤ)) : Set ℤ)) (fun n ↦ isOpen_Ici _)
    (fun (x : ℤ) _ ↦ mem_iUnion.2 ⟨x.natAbs, show -(x.natAbs : ℤ) ≤ x by omega⟩)
    (Monotone.directed_le fun m n h ↦ Ici_subset_Ici.2 (by simpa using h))
  exact ⟨-n, fun l hl ↦ hn hl⟩

theorem iInter_add_Q_subset {L : Set ℤ} (hL : IsConeCompact L) : (⋂ N, L + Q N) ⊆ L := by
  intro x hx
  obtain ⟨b, hb⟩ := hL.exists_le
  let N := (x - b).toNat
  obtain ⟨l, hl, q, hq, hlq⟩ := mem_iInter.1 hx N
  rcases hq with rfl | ⟨n, rfl⟩
  · simpa [← hlq] using hl
  · have h1 : ((N : ℕ) : ℤ) < 2 ^ N := by exact_mod_cast Nat.lt_two_pow_self
    have h2 : (2 : ℤ) ^ N ≤ 2 ^ (n + N) := pow_le_pow_right₀ (by norm_num) (by omega)
    have h3 := hb l hl
    have h4 : x - b ≤ ((N : ℕ) : ℤ) := Int.self_le_toNat _
    have h5 : l + 2 ^ (n + N) = x := hlq
    omega

/-- Cone-compact sets have the finite intersection property. -/
theorem isConeCompact_inter_iInter_nonempty {ι : Type*} {L₀ : Set ℤ}
    (h₀ : IsConeCompact L₀) (L : ι → Set ℤ)
    (hL : ∀ i, IsConeCompact (L i)) (h : ∀ u : Finset ι, (L₀ ∩ ⋂ i ∈ u, L i).Nonempty) :
    (L₀ ∩ ⋂ i, L i).Nonempty :=
  IsCompact.inter_iInter_nonempty (X := ConeInt) h₀ L (fun i ↦ (hL i).isClosed) h

/-- Two distinct integers have disjoint cone-open neighbourhoods. -/
theorem exists_open_separation {p q : ℤ} (h : p ≠ q) :
    ∃ U V : Set ℤ, IsOpen (X := ConeInt) U ∧ IsOpen (X := ConeInt) V ∧ p ∈ U ∧ q ∈ V ∧
      Disjoint U V :=
  t2_separation (X := ConeInt) h

end TopologyByExample.ConeIntegers

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.CountablyCompactRegular
section _Consolidated_005

/-!
# First countable, countably compact Hausdorff spaces are regular

Let `x` be a point with a countable neighbourhood base `u 0 ⊇ u 1 ⊇ ⋯` and let `K` be a countably
compact set such that `x` can be separated by disjoint neighbourhoods from
every point of `K` (for instance, in a Hausdorff space). Then `x` and `K` have disjoint
neighbourhoods. Indeed, otherwise every closure `closure (u n)` meets `K`, say at `y n`; the
sequence `y` has a cluster point `z ∈ K`; if `V ∋ x` and `W ∋ z` are disjoint neighbourhoods, with
`W` open, and `u m ⊆ V`, then `closure (u m)` misses `W`, so `y n ∉ W` for all `n ≥ m`,
contradicting that `z` is a cluster point of `y`.

Applied to closed sets, which are countably compact in a countably compact space, this shows that
a first countable, countably compact Hausdorff space is regular.

Nothing beyond the separation of `x` from the points of `K` is used: the argument assumes no
regularity, and Hausdorffness only through the hypothesis that `x` and each point of `K` have
disjoint neighbourhoods. First countability is needed only at `x`.

## Main statements

* `IsCountablyCompact.disjoint_nhdsSet_nhds_of_forall_disjoint`: the general separation of a point
  with countably generated neighbourhood filter from a countably compact set.
* `IsCountablyCompact.disjoint_nhdsSet_nhds`: the same in a Hausdorff space.
* `TopologyByExample.regularSpace_of_firstCountableTopology_of_countablyCompactSpace`: a first
  countable, countably compact Hausdorff space is regular.

## Tags

countably compact, first countable, regular, Hausdorff

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology

variable {X : Type*} [TopologicalSpace X]

/-- Let `x` have a countably generated neighbourhood filter and let `K` be a countably compact set
such that `x` and each point of `K` have disjoint neighbourhoods (so, in particular, `x ∉ K`).
Then `x` and `K` have disjoint neighbourhoods. -/
theorem IsCountablyCompact.disjoint_nhdsSet_nhds_of_forall_disjoint {K : Set X}
    (hK : IsCountablyCompact K) {x : X} [(𝓝 x).IsCountablyGenerated]
    (h : ∀ y ∈ K, Disjoint (𝓝 x) (𝓝 y)) : Disjoint (𝓝ˢ K) (𝓝 x) := by
  obtain ⟨u, hu⟩ := (𝓝 x).exists_antitone_basis
  by_contra hd
  -- Every `closure (u n)` meets `K`.
  have hmeet : ∀ n, (closure (u n) ∩ K).Nonempty := by
    intro n
    rw [← not_disjoint_iff_nonempty_inter]
    intro he
    have hK' : (closure (u n))ᶜ ∈ 𝓝ˢ K :=
      isClosed_closure.isOpen_compl.mem_nhdsSet.2 fun y hy hyc ↦ he.ne_of_mem hyc hy rfl
    exact hd (disjoint_of_disjoint_of_mem
      (disjoint_compl_left.mono_right subset_closure) hK' (hu.mem n))
  choose y hy using hmeet
  obtain ⟨z, hzK, hz⟩ := hK.seq_clusterPt y (Eventually.of_forall fun n ↦ (hy n).2)
  have hxz : Disjoint (𝓝 x) (𝓝 z) := h z hzK
  obtain ⟨V, hV, W, hW, hVW⟩ := Filter.disjoint_iff.1 hxz
  obtain ⟨m, hm⟩ := hu.toHasBasis.mem_iff.1 hV
  -- `closure (u m)` misses the open neighbourhood `interior W` of `z`.
  have hcl : Disjoint (closure (u m)) (interior W) :=
    ((hVW.mono_left (hm.2)).mono_right interior_subset).closure_left isOpen_interior
  obtain ⟨n, hnW, hmn⟩ :=
    ((hz.frequently (interior_mem_nhds.2 hW)).and_eventually (eventually_ge_atTop m)).exists
  exact hcl.ne_of_mem (closure_mono (hu.antitone hmn) (hy n).1) hnW rfl

/-- In a Hausdorff space, a point `x` with a countably generated neighbourhood filter and a
countably compact set `K` not containing it have disjoint neighbourhoods. -/
theorem IsCountablyCompact.disjoint_nhdsSet_nhds [T2Space X] {K : Set X}
    (hK : IsCountablyCompact K) {x : X} [(𝓝 x).IsCountablyGenerated] (hx : x ∉ K) :
    Disjoint (𝓝ˢ K) (𝓝 x) :=
  hK.disjoint_nhdsSet_nhds_of_forall_disjoint fun _ hy ↦
    disjoint_nhds_nhds.2 fun h ↦ hx (h ▸ hy)

namespace TopologyByExample

/-- A first countable, countably compact Hausdorff space is regular. -/
theorem regularSpace_of_firstCountableTopology_of_countablyCompactSpace [FirstCountableTopology X]
    [CountablyCompactSpace X] [T2Space X] : RegularSpace X :=
  ⟨fun hs hx ↦ hs.isCountablyCompact.disjoint_nhdsSet_nhds hx⟩

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.ExtremallyDisconnectedDense
section _Consolidated_006

/-!
# Dense subspaces of extremally disconnected spaces

A dense subspace of an extremally disconnected space is extremally disconnected: the closure of
an open set of the subspace is the trace of the closure of an open set of the whole space.

## Main statements

* `TopologyByExample.ExtremallyDisconnected.of_isInducing_of_denseRange`,
  `TopologyByExample.ExtremallyDisconnected.of_isDenseEmbedding`: a space with an inducing map with
  dense range (for instance a dense embedding) into an extremally disconnected space is extremally
  disconnected.
* `TopologyByExample.ExtremallyDisconnected.of_dense`: the same for a dense subset, with the
  subspace topology.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A space with an inducing map with dense range into an extremally disconnected space is
extremally disconnected. If `U = f ⁻¹' V` with `V` open, the closure of `U` is the preimage of the
closure of `V ∩ range f`, which is the closure of `V` since `range f` is dense, and so open. -/
theorem ExtremallyDisconnected.of_isInducing_of_denseRange [ExtremallyDisconnected Y] {f : X → Y}
    (hf : IsInducing f) (hd : DenseRange f) : ExtremallyDisconnected X := by
  refine ⟨fun U hU ↦ ?_⟩
  obtain ⟨V, hV, rfl⟩ := hf.isOpen_iff.1 hU
  have h : closure (f '' (f ⁻¹' V)) = closure V := by
    refine (closure_mono (image_preimage_subset f V)).antisymm ?_
    rw [image_preimage_eq_inter_range]
    exact closure_minimal (hd.open_subset_closure_inter hV) isClosed_closure
  rw [hf.closure_eq_preimage_closure_image, h]
  exact (ExtremallyDisconnected.open_closure V hV).preimage hf.continuous

/-- A space with a dense embedding into an extremally disconnected space is extremally
disconnected. -/
theorem ExtremallyDisconnected.of_isDenseEmbedding [ExtremallyDisconnected Y] {f : X → Y}
    (hf : IsDenseEmbedding f) : ExtremallyDisconnected X :=
  ExtremallyDisconnected.of_isInducing_of_denseRange hf.isInducing hf.dense

/-- A dense subset of an extremally disconnected space is extremally disconnected in the subspace
topology. -/
theorem ExtremallyDisconnected.of_dense [ExtremallyDisconnected Y] {s : Set Y} (hs : Dense s) :
    ExtremallyDisconnected s :=
  ExtremallyDisconnected.of_isInducing_of_denseRange IsInducing.subtypeVal
    (by rwa [DenseRange, Subtype.range_coe])

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.FirstCountableLinearlyLindelofCh
section _Consolidated_007

/-!
# Under CH, first-countable linearly Lindelöf Hausdorff spaces are Lindelöf

A space is *linearly Lindelöf* if every open cover that is linearly ordered by inclusion has a
countable subcover. Arhangel'skii and Buzyakova showed that a first-countable linearly Lindelöf
space has at most `𝔠` points, and a linearly Lindelöf space of network weight below `ℵ_ω` is
Lindelöf. Under CH these combine: every first-countable, Hausdorff, linearly Lindelöf space is
Lindelöf. This file proves that consequence directly, by one closing-off argument of length `ω₁`.

## Main results

* `TopologyByExample.LinearlyLindelof.mk_closure_le_pow_aleph0`: in a first-countable Hausdorff
  space, `#(closure s) ≤ #s ^ ℵ₀`.
* `TopologyByExample.LinearlyLindelof.lindelofSpace_of_ch`: under `𝔠 = ℵ₁`, a first-countable
  Hausdorff space in which every open cover linearly ordered by inclusion has a countable subcover
  is Lindelöf.

## Proof

Fix an open cover and, for each point `x`, a member `U x` of it containing `x`. Close off along
`ω₁`: each stage adds the closure of what has been built so far and, for every countable subset `C`
built so far, a point outside `⋃ c ∈ C, U c` if there is one. Under CH every stage has at most
`ℵ₁` points (closures by the first lemma, countable subsets since `ℵ₁ ^ ℵ₀ = ℵ₁`), so the union `F`
has at most `ℵ₁` points; it is closed because a sequence in `F` lies in one stage. Listing `F`
along `ω₁` gives an increasing open cover `Fᶜ ∪ ⋃ {U y : y listed before ξ}`; a countable subcover
yields a countable `C ⊆ F` with `F ⊆ ⋃ c ∈ C, U c`. As `C` lies in one stage, a point outside that
union would have been added to `F`; so the countably many `U c` cover the space.

## References

* A. V. Arhangel'skii and R. Z. Buzyakova, *On linearly Lindelöf and strongly discrete
  Lindelöf spaces*, Proc. Amer. Math. Soc. 127 (1999), Thm 3.1 (reported in E. Pearl's chapter
  of *Open Problems in Topology II*; the closing-off argument here is our own reconstruction).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal Topology Filter

universe u

namespace TopologyByExample.LinearlyLindelof

/-- In a first-countable Hausdorff space the closure of a set `s` has at most `#s ^ ℵ₀` points:
every point of the closure is the limit of a sequence in `s`. -/
theorem mk_closure_le_pow_aleph0 {X : Type u} [TopologicalSpace X] [T2Space X]
    [FirstCountableTopology X] (s : Set X) : #(closure s) ≤ #s ^ ℵ₀ := by
  classical
  rcases s.eq_empty_or_nonempty with rfl | ⟨a, -⟩
  · simp
  have : Nonempty X := ⟨a⟩
  let g : (ℕ → s) → X := fun f ↦ limUnder atTop fun n ↦ (f n : X)
  have hsub : closure s ⊆ range g := by
    intro x hx
    obtain ⟨f, hfs, hfx⟩ := mem_closure_iff_seq_limit.1 hx
    exact ⟨fun n ↦ ⟨f n, hfs n⟩, hfx.limUnder_eq⟩
  calc #(closure s) ≤ #(range g) := mk_le_mk_of_subset hsub
    _ ≤ #(ℕ → s) := mk_range_le
    _ = #s ^ ℵ₀ := by rw [mk_arrow]; simp

section Omega1

/-- The well order `ω₁`, as a type. -/
private abbrev Omega1 : Type u := (ℵ₁ : Cardinal.{u}).ord.ToType

private lemma mk_omega : #Omega1.{u} = ℵ₁ := mk_ord_toType _

private lemma not_countable_univ : ¬ (Set.univ : Set Omega1.{u}).Countable := fun hc ↦ by
  have h : #Omega1.{u} ≤ ℵ₀ := by
    rw [← mk_univ]
    exact le_aleph0_iff_set_countable.2 hc
  rw [mk_omega] at h
  exact (lt_aleph_one_iff.2 h).ne rfl

private lemma countable_Iio (i : Omega1.{u}) : (Iio i).Countable := by
  have h := mk_Iio_lt i (by rw [mk_omega, Ordinal.type_toType])
  rw [mk_omega] at h
  exact le_aleph0_iff_set_countable.1 (lt_aleph_one_iff.1 h)

private lemma countable_Iic (i : Omega1.{u}) : (Iic i).Countable := by
  rw [← insert_Iio]
  exact (countable_Iio i).insert i

/-- Every countable subset of `ω₁` is bounded above. -/
private lemma bddAbove_of_countable {S : Set Omega1.{u}} (hS : S.Countable) : BddAbove S := by
  by_contra h
  refine not_countable_univ ((hS.biUnion fun s _ ↦ countable_Iic s).mono fun i _ ↦ ?_)
  obtain ⟨s, hs, hlt⟩ := not_bddAbove_iff.1 h i
  exact mem_biUnion hs hlt.le

private lemma exists_gt (i : Omega1.{u}) : ∃ j, i < j := by
  by_contra! h
  exact not_countable_univ ((countable_Iic i).mono fun j _ ↦ h j)

/-- **Under CH, first-countable linearly Lindelöf Hausdorff spaces are Lindelöf.** The hypothesis
`hLL` says that `X` is linearly Lindelöf: every open cover linearly ordered by inclusion has a
countable subcover. -/
theorem lindelofSpace_of_ch (hCH : 𝔠 = (ℵ₁ : Cardinal.{u})) {X : Type u} [TopologicalSpace X]
    [T2Space X] [FirstCountableTopology X]
    (hLL : ∀ 𝒰 : Set (Set X), (∀ U ∈ 𝒰, IsOpen U) → ⋃₀ 𝒰 = Set.univ →
      (∀ U ∈ 𝒰, ∀ V ∈ 𝒰, U ⊆ V ∨ V ⊆ U) → ∃ 𝒱 ⊆ 𝒰, 𝒱.Countable ∧ ⋃₀ 𝒱 = Set.univ) :
    LindelofSpace X := by
  classical
  refine ⟨isLindelof_of_countable_subcover fun {ι} V hVo hcov ↦ ?_⟩
  choose τ hτ using fun x : X ↦ mem_iUnion.1 (hcov (mem_univ x))
  let U : X → Set X := fun x ↦ V (τ x)
  have hUo (x : X) : IsOpen (U x) := hVo _
  have hxU (x : X) : x ∈ U x := hτ x
  -- A witness outside `⋃ c ∈ C, U c`, if there is one.
  let w : Set X → Set X := fun C ↦
    if h : ∃ x, x ∉ ⋃ c ∈ C, U c then {h.choose} else ∅
  have hw_le (C : Set X) : #(w C) ≤ 1 := by
    dsimp only [w]
    split_ifs
    · exact (mk_singleton _).le
    · simp
  have hw_mem (C : Set X) (hne : ⋃ c ∈ C, U c ≠ Set.univ) : ∃ x ∈ w C, x ∉ ⋃ c ∈ C, U c := by
    have h : ∃ x, x ∉ ⋃ c ∈ C, U c := by
      by_contra! h'
      exact hne (eq_univ_of_forall h')
    refine ⟨h.choose, ?_, h.choose_spec⟩
    simp only [w, h, ↓reduceDIte, mem_singleton_iff]
  let step : Set X → Set X := fun S ↦
    closure S ∪ ⋃ t : {t : Set S // #t ≤ ℵ₀}, w (Subtype.val '' t.val)
  have hpow : (ℵ₁ : Cardinal.{u}) ^ ℵ₀ = ℵ₁ := by rw [← hCH, continuum_power_aleph0]
  have hstep_card (S : Set X) (hS : #S ≤ ℵ₁) : #(step S) ≤ ℵ₁ := by
    have h1 : #(closure S) ≤ ℵ₁ :=
      (mk_closure_le_pow_aleph0 S).trans ((power_le_power_right hS).trans hpow.le)
    have h2 : #(⋃ t : {t : Set S // #t ≤ ℵ₀}, w (Subtype.val '' t.val)) ≤ ℵ₁ := by
      refine (mk_iUnion_le _).trans ?_
      calc #{t : Set S // #t ≤ ℵ₀} * ⨆ t : {t : Set S // #t ≤ ℵ₀}, #(w (Subtype.val '' t.val))
          ≤ ℵ₁ * 1 := by
            refine mul_le_mul' ((mk_bounded_set_le S ℵ₀).trans ?_) (ciSup_le' fun t ↦ hw_le _)
            refine (power_le_power_right (max_le hS aleph0_lt_aleph_one.le)).trans hpow.le
        _ = ℵ₁ := mul_one _
    exact (mk_union_le _ _).trans ((add_le_add h1 h2).trans (add_eq_self aleph0_lt_aleph_one.le).le)
  -- The closing-off along `ω₁`.
  let A : Omega1.{u} → Set X :=
    wellFounded_lt.fix fun i rec ↦ ⋃ j : Iio i, step (rec j.val j.property)
  have hA (i : Omega1.{u}) : A i = ⋃ j : Iio i, step (A j.val) := wellFounded_lt.fix_eq _ i
  have hstep_sub {i j : Omega1.{u}} (h : j < i) : step (A j) ⊆ A i := by
    rw [hA i]
    exact subset_iUnion_of_subset ⟨j, h⟩ subset_rfl
  have hsub_step (S : Set X) : S ⊆ step S := subset_closure.trans subset_union_left
  have hmono {i j : Omega1.{u}} (h : j ≤ i) : A j ⊆ A i := by
    rcases h.lt_or_eq with h | rfl
    · exact (hsub_step _).trans (hstep_sub h)
    · exact subset_rfl
  have hA_card (i : Omega1.{u}) : #(A i) ≤ ℵ₁ := by
    refine wellFounded_lt.induction (C := fun i ↦ #(A i) ≤ ℵ₁) i fun i ih ↦ ?_
    · rw [hA i]
      refine (mk_iUnion_le _).trans ?_
      calc #(Iio i) * ⨆ j : Iio i, #(step (A j.val)) ≤ ℵ₁ * ℵ₁ :=
            mul_le_mul' ((le_aleph0_iff_set_countable.2 (countable_Iio i)).trans
              aleph0_lt_aleph_one.le) (ciSup_le' fun j ↦ hstep_card _ (ih j.val j.property))
        _ = ℵ₁ := mul_eq_self aleph0_lt_aleph_one.le
  let F : Set X := ⋃ i, A i
  have hF_card : #F ≤ ℵ₁ := by
    refine (mk_iUnion_le _).trans ?_
    calc #Omega1.{u} * ⨆ i, #(A i) ≤ ℵ₁ * ℵ₁ := mul_le_mul' mk_omega.le (ciSup_le' hA_card)
      _ = ℵ₁ := mul_eq_self aleph0_lt_aleph_one.le
  have hstep_F (i : Omega1.{u}) : step (A i) ⊆ F := by
    obtain ⟨j, hj⟩ := exists_gt i
    exact (hstep_sub hj).trans (subset_iUnion A j)
  -- A countable subset of `F` lies in one stage.
  have hbound (C : Set X) (hCF : C ⊆ F) (hCc : C.Countable) : ∃ b, C ⊆ A b := by
    choose k hk using fun c : C ↦ mem_iUnion.1 (hCF c.property)
    have : Countable C := hCc.to_subtype
    obtain ⟨b, hb⟩ := bddAbove_of_countable (countable_range k)
    exact ⟨b, fun c hc ↦ hmono (hb ⟨⟨c, hc⟩, rfl⟩) (hk ⟨c, hc⟩)⟩
  have hFc : IsClosed F := by
    refine isClosed_of_closure_subset fun x hx ↦ ?_
    obtain ⟨f, hfF, hfx⟩ := mem_closure_iff_seq_limit.1 hx
    obtain ⟨b, hb⟩ := hbound (range f) (range_subset_iff.2 hfF) (countable_range f)
    have hxb : x ∈ closure (A b) :=
      mem_closure_of_tendsto hfx (Eventually.of_forall fun n ↦ hb ⟨n, rfl⟩)
    exact hstep_F b (subset_union_left hxb)
  -- List `F` along `ω₁` and use linear Lindelöfness.
  obtain ⟨e⟩ := (Cardinal.le_def F Omega1.{u}).1 (hF_card.trans mk_omega.ge)
  let W : Omega1.{u} → Set X := fun ξ ↦ Fᶜ ∪ ⋃ (y : F) (_ : e y < ξ), U y
  have hWmono {ξ ζ : Omega1.{u}} (h : ξ ≤ ζ) : W ξ ⊆ W ζ :=
    union_subset_union_right _ (iUnion₂_mono' fun y hy ↦ ⟨y, hy.trans_le h, subset_rfl⟩)
  obtain ⟨𝒱, h𝒱W, h𝒱c, h𝒱cov⟩ := hLL (range W)
    (by
      rintro _ ⟨ξ, rfl⟩
      exact hFc.isOpen_compl.union (isOpen_iUnion fun y ↦ isOpen_iUnion fun _ ↦ hUo y))
    (by
      refine eq_univ_of_forall fun x ↦ ?_
      by_cases hx : x ∈ F
      · obtain ⟨ξ, hξ⟩ := exists_gt (e ⟨x, hx⟩)
        exact ⟨W ξ, ⟨ξ, rfl⟩, Or.inr (mem_iUnion₂.2 ⟨⟨x, hx⟩, hξ, hxU x⟩)⟩
      · obtain ⟨ξ⟩ : Nonempty Omega1.{u} :=
          mk_ne_zero_iff.1 (by rw [mk_omega]; exact (aleph0_pos.trans aleph0_lt_aleph_one).ne')
        exact ⟨W ξ, ⟨ξ, rfl⟩, Or.inl hx⟩)
    (by
      rintro _ ⟨ξ, rfl⟩ _ ⟨ζ, rfl⟩
      rcases le_total ξ ζ with h | h
      · exact Or.inl (hWmono h)
      · exact Or.inr (hWmono h))
  choose ξV hξV using fun V : 𝒱 ↦ h𝒱W V.property
  let C : Set X := {y | ∃ h : y ∈ F, ∃ V : 𝒱, e ⟨y, h⟩ < ξV V}
  have hCF : C ⊆ F := fun y ⟨h, _⟩ ↦ h
  have hCc : C.Countable := by
    have : Countable 𝒱 := h𝒱c.to_subtype
    refine (countable_iUnion fun V : 𝒱 ↦
      ((countable_Iio (ξV V)).preimage e.injective).image Subtype.val).mono ?_
    rintro y ⟨h, V, hV⟩
    exact mem_iUnion.2 ⟨V, ⟨y, h⟩, hV, rfl⟩
  have hFC : F ⊆ ⋃ c ∈ C, U c := by
    intro y hy
    obtain ⟨V, hV𝒱, hyV⟩ := h𝒱cov.symm ▸ mem_univ y
    rw [← show W (ξV ⟨V, hV𝒱⟩) = V from hξV ⟨V, hV𝒱⟩] at hyV
    rcases hyV with hyV | hyV
    · exact (hyV hy).elim
    · obtain ⟨y', hy'lt, hyU⟩ := mem_iUnion₂.1 hyV
      exact mem_iUnion₂.2 ⟨y'.val, ⟨y'.property, ⟨V, hV𝒱⟩, hy'lt⟩, hyU⟩
  obtain ⟨b, hCb⟩ := hbound C hCF hCc
  have hcovC : ⋃ c ∈ C, U c = Set.univ := by
    by_contra hne
    obtain ⟨x, hxw, hxn⟩ := hw_mem C hne
    let t : {t : Set (A b) // #t ≤ ℵ₀} :=
      ⟨Subtype.val ⁻¹' C, le_aleph0_iff_set_countable.2 (hCc.preimage Subtype.val_injective)⟩
    have himg : Subtype.val '' t.val = C := by
      simp only [t, Subtype.image_preimage_coe, inter_eq_right.2 hCb]
    have hxstep : x ∈ step (A b) :=
      Or.inr (mem_iUnion.2 ⟨t, himg ▸ hxw⟩)
    exact hxn (hFC (hstep_F b hxstep))
  refine ⟨τ '' C, hCc.image τ, fun x _ ↦ ?_⟩
  obtain ⟨c, hc, hxc⟩ := mem_iUnion₂.1 (hcovC.symm ▸ mem_univ x)
  exact mem_iUnion₂.2 ⟨τ c, mem_image_of_mem τ hc, hxc⟩

end Omega1

end TopologyByExample.LinearlyLindelof

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.IndependentLinkedMatrix
section _Consolidated_008

/-!
# A continuum by continuum independent linked matrix

Finite Boolean initial segments index a countable set of finite-function nodes.
The resulting matrix has finite excess intersections in each column and
realizes every admissible finite pattern above every sufficiently large level.
This is the combinatorial input to the OK-set construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set
namespace TopologyByExample.LinkedMatrix

/-- A continuum-sized index type. -/
abbrev Index := ℕ → Bool

/-- A finite Boolean initial segment. -/
def initialSegment (x : Index) (k : ℕ) : Fin k → Bool := fun i ↦ x i

/-- A finite-function node at level `k`. -/
abbrev Node := Σ k : ℕ, (Fin k → Bool) → Finset (Fin k → Bool)

instance : Countable Node := inferInstance

/-- There are nodes at every natural level. -/
instance : Infinite Node := Infinite.of_injective (fun k : ℕ ↦
  (⟨k, fun _ ↦ ∅⟩ : Node)) (fun _ _ h ↦ congrArg Sigma.fst h)

/-- Each bounded collection of levels contains only finitely many nodes. -/
theorem finite_below (K : ℕ) : {z : Node | z.1 < K}.Finite := by
  let f : (Σ k : Fin K, (Fin k.val → Bool) → Finset (Fin k.val → Bool)) → Node :=
    fun z ↦ ⟨z.1.val, z.2⟩
  apply (finite_range f).subset
  intro z hz
  exact ⟨⟨⟨z.1, hz⟩, z.2⟩, rfl⟩

/-- Sufficiently long initial segments distinguish every member of a finite collection. -/
theorem exists_initialSegment_injOn (E : Finset Index) :
    ∃ K : ℕ, ∀ k ≥ K, InjOn (fun x ↦ initialSegment x k) (E : Set Index) := by
  classical
  let K := (E ×ˢ E).sup (fun p ↦ PiNat.firstDiff p.1 p.2 + 1)
  refine ⟨K, fun k hk x hx y hy he ↦ ?_⟩
  by_contra hxy
  have hb : PiNat.firstDiff x y + 1 ≤ K :=
    Finset.le_sup (s := E ×ˢ E) (b := (x, y))
      (f := fun p : Index × Index ↦ PiNat.firstDiff p.1 p.2 + 1)
      (Finset.mem_product.mpr ⟨hx, hy⟩)
  have hi : PiNat.firstDiff x y < k := lt_of_lt_of_le (Nat.lt_succ_self _)
    (hb.trans hk)
  exact PiNat.apply_firstDiff_ne hxy (congrFun he ⟨_, hi⟩)

/-- The matrix entry with row `x`, column `y`, and linking degree `n`. -/
def entry (x y : Index) (n : ℕ) : Set Node :=
  {z | (z.2 (initialSegment y z.1)).card ≤ n ∧ initialSegment x z.1 ∈ z.2 (initialSegment y z.1)}

/-- Matrix entries increase with their linking degree. -/
theorem entry_mono (x y : Index) {n m : ℕ} (h : n ≤ m) : entry x y n ⊆ entry x y m :=
  fun _ hz ↦ ⟨hz.1.trans h, hz.2⟩

/-- The intersection of `n+1` distinct degree-`n` entries in one column is finite. -/
theorem finite_excess_intersection (y : Index) (n : ℕ) (E : Finset Index)
    (hE : E.card = n + 1) : (⋂ x ∈ E, entry x y n).Finite := by
  classical
  obtain ⟨K, hK⟩ := exists_initialSegment_injOn E
  apply (finite_below K).subset
  intro z hz
  by_contra hzK
  have hinj := hK z.1 (le_of_not_gt hzK)
  have hsub : E.image (fun x ↦ initialSegment x z.1) ⊆ z.2 (initialSegment y z.1) := by
    intro a ha
    obtain ⟨x, hx, rfl⟩ := Finset.mem_image.mp ha
    exact (mem_iInter₂.mp hz x hx).2
  have hcard : (E.image (fun x ↦ initialSegment x z.1)).card = E.card :=
    Finset.card_image_iff.mpr hinj
  have hne : E.Nonempty := Finset.card_pos.mp (hE ▸ Nat.succ_pos n)
  obtain ⟨x, hx⟩ := hne
  have hbound := (Finset.card_le_card hsub).trans (mem_iInter₂.mp hz x hx).1
  rw [hcard, hE] at hbound
  omega

/-- Every finite admissible pattern is realized at every sufficiently high level.
Rows within a column are supplied by a finite set of size at most its linking degree. -/
theorem realizes_finite_pattern (C : Finset Index) (R : Index → Finset Index)
    (n : Index → ℕ) (hRn : ∀ y ∈ C, (R y).card ≤ n y) :
    ∃ K : ℕ, ∀ k ≥ K, ∃ z : Node, z.1 = k ∧
      ∀ y ∈ C, ∀ x ∈ R y, z ∈ entry x y (n y) := by
  classical
  obtain ⟨K, hK⟩ := exists_initialSegment_injOn C
  refine ⟨K, fun k hk ↦ ?_⟩
  let g (v : Fin k → Bool) : Finset (Fin k → Bool) :=
    if h : ∃ y ∈ C, initialSegment y k = v
    then (R h.choose).image (fun x ↦ initialSegment x k) else ∅
  have hg (y : Index) (hy : y ∈ C) :
      g (initialSegment y k) = (R y).image (fun x ↦ initialSegment x k) := by
    have hex : ∃ a ∈ C, initialSegment a k = initialSegment y k := ⟨y, hy, rfl⟩
    have he : hex.choose = y := hK k hk hex.choose_spec.1 hy hex.choose_spec.2
    simp only [g, dite_eq_left hex, he]
  refine ⟨⟨k, g⟩, rfl, fun y hy x hx ↦ ?_⟩
  change (g (initialSegment y k)).card ≤ n y ∧ initialSegment x k ∈ g (initialSegment y k)
  rw [hg y hy]
  exact ⟨(Finset.card_image_le).trans (hRn y hy), Finset.mem_image.mpr ⟨x, hx, rfl⟩⟩

end TopologyByExample.LinkedMatrix

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.LowerSetTopology
section _Consolidated_009

/-!
# The lower set topology

Mathlib's lower set topology on a preorder (`Topology.IsLowerSet`) has as open sets exactly the
lower sets. This file adds some of its countability, compactness and separation properties.

For a preorder `α` with the lower set topology (`Topology.IsLowerSet α`):

* `Topology.IsLowerSet.tendsto_nhds_iff`: `f` tends to `a` iff eventually `f ≤ a`;
* `Topology.IsLowerSet.lindelofSpace_iff`, `Topology.IsLowerSet.compactSpace_iff`: the space is
  Lindelöf (compact) iff it has a countable (finite) cofinal subset;
* `Topology.IsLowerSet.seqCompactSpace_of_bddAbove`: if every sequence is bounded above, the space
  is sequentially compact;
* `Topology.IsLowerSet.not_t1Space_of_lt`: if `a < b` for some `a` and `b`, it is not T₁;
* `Topology.IsLowerSet.inter_nonempty_of_isClosed`, `Topology.IsLowerSet.normalSpace`: in an
  upward directed preorder any two nonempty closed sets meet, so the space is normal;
* `Topology.IsLowerSet.irreducibleSpace`: a nonempty downward directed preorder is irreducible
  (every two nonempty open sets meet);
* `Topology.IsLowerSet.dense_of_isOpen`, `Topology.IsLowerSet.separableSpace`: with a least
  element, every nonempty open set is dense, and the space is separable;
* `Topology.IsLowerSet.t0Space`: for a partial order the space is T₀;
* `Topology.IsLowerSet.completelyNormalSpace`: for a linear order the space is completely normal
  (of two nonempty sets, one meets the closure of the other).

(Mathlib supplies first countability and local compactness, through `AlexandrovDiscrete`, the
closure of a point `closure {a} = Set.Ici a` and the specialization order `a ⤳ b ↔ a ≤ b`.)

## Tags

lower set topology, Alexandrov topology, left ray topology

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace Topology.IsLowerSet

variable {α : Type*} [TopologicalSpace α]

section Preorder

variable [Preorder α] [Topology.IsLowerSet α]

/-- In the lower set topology, `f` tends to `a` if and only if eventually `f ≤ a`: the smallest
neighbourhood of `a` is `Set.Iic a`. -/
theorem tendsto_nhds_iff {β : Type*} {l : Filter β} {f : β → α} {a : α} :
    Tendsto f l (𝓝 a) ↔ ∀ᶠ b in l, f b ≤ a := by
  rw [nhds_eq_principal_Iic, tendsto_principal]
  rfl

/-- In the lower set topology the space is Lindelöf if and only if it has a countable cofinal
subset. -/
theorem lindelofSpace_iff :
    LindelofSpace α ↔ ∃ s : Set α, s.Countable ∧ ∀ b, ∃ a ∈ s, b ≤ a := by
  constructor
  · intro h
    obtain ⟨s, hs, hcov⟩ := h.isLindelof_univ.elim_countable_subcover (fun a : α ↦ Iic a)
      (fun _ ↦ isOpen_iff_isLowerSet.2 (_root_.IsLowerSet.Iic _))
      (fun b _ ↦ mem_iUnion.2 ⟨b, le_rfl⟩)
    refine ⟨s, hs, fun b ↦ ?_⟩
    obtain ⟨a, ha, hba⟩ := mem_iUnion₂.1 (hcov (mem_univ b))
    exact ⟨a, ha, hba⟩
  · rintro ⟨s, hs, hcof⟩
    refine ⟨isLindelof_of_countable_subcover fun U hUo hU ↦ ?_⟩
    choose i hi using fun a : α ↦ mem_iUnion.1 (hU (mem_univ a))
    refine ⟨i '' s, hs.image i, fun b _ ↦ ?_⟩
    obtain ⟨a, ha, hba⟩ := hcof b
    exact mem_iUnion₂.2 ⟨i a, mem_image_of_mem i ha, isOpen_iff_isLowerSet.1 (hUo _) hba (hi a)⟩

/-- In the lower set topology the space is compact if and only if it has a finite cofinal
subset. -/
theorem compactSpace_iff :
    CompactSpace α ↔ ∃ s : Set α, s.Finite ∧ ∀ b, ∃ a ∈ s, b ≤ a := by
  constructor
  · intro h
    obtain ⟨s, hcov⟩ := h.isCompact_univ.elim_finite_subcover (fun a : α ↦ Iic a)
      (fun _ ↦ isOpen_iff_isLowerSet.2 (_root_.IsLowerSet.Iic _))
      (fun b _ ↦ mem_iUnion.2 ⟨b, le_rfl⟩)
    refine ⟨s, s.finite_toSet, fun b ↦ ?_⟩
    obtain ⟨a, ha, hba⟩ := mem_iUnion₂.1 (hcov (mem_univ b))
    exact ⟨a, ha, hba⟩
  · rintro ⟨s, hs, hcof⟩
    refine ⟨isCompact_of_finite_subcover fun U hUo hU ↦ ?_⟩
    choose i hi using fun a : α ↦ mem_iUnion.1 (hU (mem_univ a))
    refine ⟨(hs.image i).toFinset, fun b _ ↦ ?_⟩
    obtain ⟨a, ha, hba⟩ := hcof b
    exact mem_iUnion₂.2 ⟨i a, (hs.image i).mem_toFinset.2 (mem_image_of_mem i ha),
      isOpen_iff_isLowerSet.1 (hUo _) hba (hi a)⟩

/-- In the lower set topology, if every sequence is bounded above then the space is sequentially
compact: a sequence converges to every upper bound of its terms. -/
theorem seqCompactSpace_of_bddAbove (h : ∀ x : ℕ → α, BddAbove (range x)) :
    SeqCompactSpace α :=
  ⟨fun x _ ↦
    let ⟨a, ha⟩ := h x
    ⟨a, mem_univ a, id, strictMono_id,
      tendsto_nhds_iff.2 (Eventually.of_forall fun n ↦ ha (mem_range_self n))⟩⟩

/-- In the lower set topology a point specializes to every larger point, so if `a < b` for some
`a` and `b` the space is not T₁. -/
theorem not_t1Space_of_lt {a b : α} (h : a < b) : ¬T1Space α := fun _ ↦
  h.ne (specializes_iff_le.2 h.le).eq

/-- In the lower set topology on an upward directed preorder, any two nonempty closed sets meet:
closed sets are upper sets. -/
theorem inter_nonempty_of_isClosed [IsDirected α (· ≤ ·)] {s t : Set α} (hs : IsClosed s)
    (ht : IsClosed t) (hs' : s.Nonempty) (ht' : t.Nonempty) : (s ∩ t).Nonempty := by
  obtain ⟨a, ha⟩ := hs'
  obtain ⟨b, hb⟩ := ht'
  obtain ⟨c, hac, hbc⟩ := directed_of (· ≤ ·) a b
  exact ⟨c, isClosed_iff_isUpper.1 hs hac ha, isClosed_iff_isUpper.1 ht hbc hb⟩

/-- The lower set topology on an upward directed preorder is normal: of two disjoint closed sets,
one is empty. -/
instance (priority := 100) normalSpace [IsDirected α (· ≤ ·)] : NormalSpace α where
  normal s t hs ht hst := by
    rcases s.eq_empty_or_nonempty with rfl | hs'
    · exact SeparatedNhds.empty_left t
    rcases t.eq_empty_or_nonempty with rfl | ht'
    · exact SeparatedNhds.empty_right s
    exact absurd hst (not_disjoint_iff_nonempty_inter.2 (inter_nonempty_of_isClosed hs ht hs' ht'))

/-- The lower set topology on a nonempty downward directed preorder is irreducible: any two
nonempty open sets meet, since open sets are lower sets. -/
instance (priority := 100) irreducibleSpace [IsDirected α (· ≥ ·)] [Nonempty α] :
    IrreducibleSpace α where
  isPreirreducible_univ u v hu hv := by
    rintro ⟨a, -, ha⟩ ⟨b, -, hb⟩
    obtain ⟨c, hac, hbc⟩ := directed_of (· ≥ ·) a b
    exact ⟨c, mem_univ c, isOpen_iff_isLowerSet.1 hu hac ha, isOpen_iff_isLowerSet.1 hv hbc hb⟩
  toNonempty := ‹_›

/-- In the lower set topology on a preorder with a least element, every nonempty open set is
dense: it contains `⊥`, whose closure is the whole space. -/
theorem dense_of_isOpen [OrderBot α] {s : Set α} (hs : IsOpen s) (hne : s.Nonempty) : Dense s :=
  fun b ↦ by
    obtain ⟨a, ha⟩ := hne
    rw [closure_eq_upperClosure]
    exact mem_upperClosure.2 ⟨⊥, isOpen_iff_isLowerSet.1 hs bot_le ha, bot_le⟩

/-- The lower set topology on a preorder with a least element is separable: `{⊥}` is dense. -/
instance (priority := 100) separableSpace [OrderBot α] : SeparableSpace α :=
  ⟨⟨{⊥}, countable_singleton _, fun b ↦ by rw [closure_singleton]; exact bot_le⟩⟩

end Preorder

/-- The lower set topology on a partial order is T₀: the specialization order is the order. -/
instance (priority := 100) t0Space [PartialOrder α] [Topology.IsLowerSet α] : T0Space α :=
  ⟨fun _ _ h ↦ le_antisymm (specializes_iff_le.1 h.specializes)
    (specializes_iff_le.1 h.specializes')⟩

/-- The lower set topology on a linear order is completely normal: of two nonempty sets, one
meets the closure of the other, so two separated sets cannot both be nonempty. -/
instance (priority := 100) completelyNormalSpace [LinearOrder α] [Topology.IsLowerSet α] :
    CompletelyNormalSpace α where
  completely_normal s t hst hst' := by
    rcases s.eq_empty_or_nonempty with rfl | ⟨a, ha⟩
    · simp
    rcases t.eq_empty_or_nonempty with rfl | ⟨b, hb⟩
    · simp
    rw [closure_eq_upperClosure] at hst hst'
    rcases le_total a b with hab | hba
    · exact absurd hst (not_disjoint_iff.2 ⟨b, mem_upperClosure.2 ⟨a, ha, hab⟩, hb⟩)
    · exact absurd hst' (not_disjoint_iff.2 ⟨a, ha, mem_upperClosure.2 ⟨b, hb, hba⟩⟩)

end Topology.IsLowerSet

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.MillerGraphPerturbations
section _Consolidated_010

/-!
# Finite graph perturbations on a compact zero-dimensional space

A small clopen modification changes one value while preserving any finite
set of previously fixed values. It can insert a prescribed dense-set point
in any nonempty open horizontal region, or avoid one forbidden point.
These are the actual extension steps for the countable graph construction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MillerGraphs

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]
    [ZeroDimensionalSpace X] [T1Space X]

/-- A clopen modification sets one new value and preserves finitely many old graph values. -/
theorem exists_pinned_modification (f : C(X, ℝ)) (F : Finset (X × ℝ)) {x : X} {y ε : ℝ}
    (hε : 0 < ε) (hx : ∀ p ∈ F, p.1 ≠ x) (hy : dist y (f x) < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧ g x = y ∧ ∀ p ∈ F, g p.1 = f p.1 := by
  classical
  let A : Set X := Prod.fst '' (F : Set (X × ℝ))
  have hAc : IsClosed A := (F.finite_toSet.image Prod.fst).isClosed
  have hxA : x ∉ A := by
    rintro ⟨p, hp, he⟩
    exact hx p hp he
  obtain ⟨U, hU, hxU, hUsub⟩ := exists_isClopen_mem_of_isOpen
    ((Metric.isOpen_ball.preimage f.continuous).inter hAc.isOpen_compl)
    (show x ∈ (f ⁻¹' Metric.ball y ε) ∩ Aᶜ from ⟨by simpa [dist_comm] using hy, hxA⟩)
  let g : C(X, ℝ) :=
    ⟨fun z ↦ if z ∈ U then y else f z, by
      apply Continuous.if _ continuous_const f.continuous
      intro z hz
      change z ∈ frontier U at hz
      rw [hU.frontier_eq] at hz
      exact hz.elim⟩
  refine ⟨g, (ContinuousMap.dist_lt_iff hε).mpr ?_, ?_, ?_⟩
  · intro z
    change dist (if z ∈ U then y else f z) (f z) < ε
    by_cases hz : z ∈ U
    · rw [ite_eq_left hz, dist_comm]
      exact (hUsub hz).1
    · rw [ite_eq_right hz, dist_self]
      exact hε
  · exact ite_eq_left hxU
  · intro p hp
    change (if p.1 ∈ U then y else f p.1) = f p.1
    apply ite_eq_right
    intro hpu
    exact (hUsub hpu).2 ⟨p, hp, rfl⟩

/-- A dense set supplies one exact graph point in any prescribed open horizontal region. -/
theorem exists_pinned_hit (T : Set (X × ℝ)) (hT : Dense T) (f : C(X, ℝ))
    (F : Finset (X × ℝ)) (hFT : ∀ p ∈ F, p ∈ T) (hF : ∀ p ∈ F, f p.1 = p.2)
    {U : Set X} (hU : IsOpen U) (hUne : U.Nonempty) {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), ∃ p ∈ T, p.1 ∈ U ∧ g p.1 = p.2 ∧
      dist g f < ε ∧ ∀ q ∈ F, g q.1 = q.2 := by
  classical
  by_cases hp : ∃ p ∈ F, p.1 ∈ U
  · obtain ⟨p, hpF, hpU⟩ := hp
    exact ⟨f, p, hFT p hpF, hpU, hF p hpF, by simpa using hε, hF⟩
  · let V : Set (X × ℝ) := {p | p.1 ∈ U ∧ dist p.2 (f p.1) < ε}
    have hVo : IsOpen V := (hU.preimage continuous_fst).inter
      (isOpen_lt (continuous_snd.dist (f.continuous.comp continuous_fst)) continuous_const)
    obtain ⟨x, hx⟩ := hUne
    have hVne : V.Nonempty := ⟨(x, f x), hx, by simpa using hε⟩
    obtain ⟨p, hpV, hpT⟩ := hT.inter_open_nonempty V hVo hVne
    have hnew : ∀ q ∈ F, q.1 ≠ p.1 := by
      intro q hq he
      apply hp
      exact ⟨q, hq, he ▸ hpV.1⟩
    obtain ⟨g, hgdist, hgp, hgF⟩ := exists_pinned_modification f F hε hnew hpV.2
    exact ⟨g, p, hpT, hpV.1, hgp, hgdist, fun q hq ↦ (hgF q hq).trans (hF q hq)⟩

/-- There is a nearby real value different from one specified forbidden value. -/
theorem exists_near_value_ne (a b : ℝ) {ε : ℝ} (hε : 0 < ε) :
    ∃ y : ℝ, dist y a < ε ∧ y ≠ b := by
  by_cases hp : a + ε / 2 = b
  · refine ⟨a - ε / 2, ?_, by linarith⟩
    rw [Real.dist_eq, show a - ε / 2 - a = -(ε / 2) by ring, abs_neg,
      abs_of_pos (half_pos hε)]
    linarith
  · refine ⟨a + ε / 2, ?_, hp⟩
    rw [Real.dist_eq, show a + ε / 2 - a = ε / 2 by ring, abs_of_pos (half_pos hε)]
    linarith

/-- One forbidden point can be avoided while retaining all previously pinned graph points. -/
theorem exists_pinned_avoid (f : C(X, ℝ)) (F : Finset (X × ℝ))
    (hF : ∀ p ∈ F, f p.1 = p.2) (q : X × ℝ) (hq : q ∉ F)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), dist g f < ε ∧ g q.1 ≠ q.2 ∧ ∀ p ∈ F, g p.1 = p.2 := by
  classical
  by_cases hx : ∃ p ∈ F, p.1 = q.1
  · obtain ⟨p, hp, hpx⟩ := hx
    refine ⟨f, by simpa using hε, ?_, hF⟩
    intro he
    have hpy : p.2 = q.2 := (hF p hp).symm.trans (hpx ▸ he)
    exact hq ((Prod.ext hpx hpy) ▸ hp)
  · obtain ⟨y, hy, hyq⟩ := exists_near_value_ne (f q.1) q.2 hε
    obtain ⟨g, hg, hgy, hgF⟩ := exists_pinned_modification f F hε
      (fun p hp he ↦ hx ⟨p, hp, he⟩) hy
    exact ⟨g, hg, hgy ▸ hyq, fun p hp ↦ (hgF p hp).trans (hF p hp)⟩

/-- An arbitrarily small extension inserts a dense-set graph point and avoids a forbidden point. -/
theorem exists_pinned_hit_avoid (T : Set (X × ℝ)) (hT : Dense T) (f : C(X, ℝ))
    (F : Finset (X × ℝ)) (hFT : ∀ p ∈ F, p ∈ T) (hF : ∀ p ∈ F, f p.1 = p.2)
    {U : Set X} (hU : IsOpen U) (hUne : U.Nonempty) (q : X × ℝ) (hq : q ∉ T)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ g : C(X, ℝ), ∃ p ∈ T, p.1 ∈ U ∧ g p.1 = p.2 ∧
      dist g f < ε ∧ g q.1 ≠ q.2 ∧ ∀ z ∈ F, g z.1 = z.2 := by
  classical
  obtain ⟨g, p, hpT, hpU, hgp, hgf, hgF⟩ := exists_pinned_hit T hT f F hFT hF
    hU hUne (half_pos hε)
  let G : Finset (X × ℝ) := insert p F
  have hG : ∀ z ∈ G, g z.1 = z.2 := by
    intro z hz
    rcases Finset.mem_insert.mp hz with rfl | hz
    · exact hgp
    · exact hgF z hz
  have hqG : q ∉ G := by
    intro h
    rcases Finset.mem_insert.mp h with rfl | h
    · exact hq hpT
    · exact hq (hFT q h)
  obtain ⟨h, hhg, hhq, hhG⟩ := exists_pinned_avoid g G hG q hqG (half_pos hε)
  refine ⟨h, p, hpT, hpU, hhG p (Finset.mem_insert_self _ _), ?_, hhq, ?_⟩
  · exact (dist_triangle h g f).trans_lt (by linarith)
  · intro z hz
    exact hhG z (Finset.mem_insert_of_mem hz)

end TopologyByExample.MillerGraphs

end
end
end _Consolidated_010

-- Source: TopologyByExample.Theorems.OrderTopologyTotallySeparated
section _Consolidated_011

/-!
# A totally separated linearly orderable space is zero-dimensional

Let `X` carry the order topology of a linear order and be totally separated. For `a < x` choose
a clopen set `C` containing `x` but not `a`; then `C ∩ Ioi a = C ∩ Ici a` is clopen, contains
`x` and lies in `Ioi a`. Symmetrically for `x < b`. Since the rays `Ioi a` (`a < x`) and
`Iio b` (`x < b`) generate the neighbourhood filter of `x`, and finite intersections of clopen
sets are clopen, the clopen neighbourhoods of `x` form a neighbourhood basis.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample

/-- In a totally separated space with the order topology of a linear order, the clopen
neighbourhoods of every point form a basis of its neighbourhood filter. -/
theorem zeroDimensionalSpace_of_orderTopology_of_totallySeparated {X : Type*}
    [TopologicalSpace X] [LinearOrder X] [OrderTopology X] [TotallySeparatedSpace X] :
    ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  intro x
  have hB : (⨅ (C : Set X) (_ : IsClopen C ∧ x ∈ C), 𝓟 C).HasBasis
      (fun C ↦ IsClopen C ∧ x ∈ C) id :=
    hasBasis_biInf_principal' (fun C hC D hD ↦ ⟨C ∩ D, ⟨hC.1.inter hD.1, hC.2, hD.2⟩,
      inter_subset_left, inter_subset_right⟩) ⟨univ, isClopen_univ, mem_univ x⟩
  have hle : (⨅ (C : Set X) (_ : IsClopen C ∧ x ∈ C), 𝓟 C) ≤ 𝓝 x := by
    rw [nhds_eq_order]
    refine le_inf (le_iInf₂ fun a ha ↦ ?_) (le_iInf₂ fun b hb ↦ ?_)
    · obtain ⟨C, hC, hxC, haC⟩ := exists_isClopen_of_totally_separated (ne_of_gt ha)
      have hEq : C ∩ Ioi a = C ∩ Ici a := by
        ext y
        refine ⟨fun h ↦ ⟨h.1, le_of_lt h.2⟩, fun h ↦ ⟨h.1, lt_of_le_of_ne h.2 ?_⟩⟩
        rintro rfl
        exact haC h.1
      have hcl : IsClopen (C ∩ Ioi a) :=
        ⟨hEq ▸ hC.1.inter isClosed_Ici, hC.2.inter isOpen_Ioi⟩
      exact (iInf₂_le (C ∩ Ioi a) ⟨hcl, hxC, ha⟩).trans
        (principal_mono.2 inter_subset_right)
    · obtain ⟨C, hC, hxC, hbC⟩ := exists_isClopen_of_totally_separated (ne_of_lt hb)
      have hEq : C ∩ Iio b = C ∩ Iic b := by
        ext y
        refine ⟨fun h ↦ ⟨h.1, le_of_lt h.2⟩, fun h ↦ ⟨h.1, lt_of_le_of_ne h.2 ?_⟩⟩
        rintro rfl
        exact hbC h.1
      have hcl : IsClopen (C ∩ Iio b) :=
        ⟨hEq ▸ hC.1.inter isClosed_Iic, hC.2.inter isOpen_Iio⟩
      exact (iInf₂_le (C ∩ Iio b) ⟨hcl, hxC, hb⟩).trans
        (principal_mono.2 inter_subset_right)
  have hge : 𝓝 x ≤ ⨅ (C : Set X) (_ : IsClopen C ∧ x ∈ C), 𝓟 C :=
    le_iInf₂ fun C hC ↦ le_principal_iff.2 (hC.1.isOpen.mem_nhds hC.2)
  rwa [le_antisymm hge hle]

end TopologyByExample

end
end _Consolidated_011

-- Source: TopologyByExample.Theorems.StationaryGraphFrame
section _Consolidated_012

/-!
# Ordinal data for a stationary graph over the interval

A locally bounded partition below each index and a pressing-down property on each
colour fibre are precisely the combinatorial facts used by the graph topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set

namespace TopologyByExample.StationaryGraph

/-- The ordered levels, their colours, bounded gaps, and the pressing-down property. -/
structure Frame (ι : Type*) [LinearOrder ι] where
  /-- Levels represented in the graph. -/
  levels : Set ι
  /-- The position in the interval attached to each level. -/
  color : levels → unitInterval
  /-- Each represented level admits a strictly lower cut. -/
  below : ∀ x : levels, ∃ l : ι, l < x.val
  /-- A regressive ordinal cut and a countable label stabilize cofinally in each fibre. -/
  press : ∀ (t : unitInterval) (cut : levels → ι) (label : levels → ℕ),
    (∀ x, color x = t → cut x < x.val) →
    ∃ (l : ι) (n : ℕ), ∀ a : ι, ∃ x : levels,
      a < x.val ∧ color x = t ∧ cut x = l ∧ label x = n
  /-- Below a fixed level the preceding graph splits locally into bounded blocks. -/
  blocks : ∀ b : ι, ∃ c : levels → ι,
    (∀ x, x.val < b → x.val ≤ c x ∧ c x < b) ∧
    ∀ x, x.val < b → ∃ l < x.val, ∀ y, l < y.val → y.val ≤ x.val → c y = c x

end TopologyByExample.StationaryGraph

end
end _Consolidated_012

-- Source: TopologyByExample.Theorems.UniformSmallPaths
section _Consolidated_013

/-!
# Uniformly small paths in compact locally path connected spaces

Compactness turns a basis of path connected neighbourhoods into uniform
small-path control. Choosing the paths at the first failed scale gives a
single family whose images shrink uniformly as their endpoints approach.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Metric

namespace TopologyByExample.Peano

variable {X : Type*} [MetricSpace X] [CompactSpace X] [LocallyPathConnectedSpace X]

/-- Nearby points in a compact locally path connected space admit uniformly small paths. -/
theorem exists_uniform_small_paths {ε : ℝ} (hε : 0 < ε) :
    ∃ δ > 0, ∀ x y : X, dist x y < δ →
      ∃ p : Path x y, ∀ t, dist (p t) x < ε := by
  have hlocal (x : X) : ∃ U : Set X,
      IsOpen U ∧ x ∈ U ∧ IsPathConnected U ∧ U ⊆ ball x (ε / 2) := by
    obtain ⟨U, ⟨hUo, hxU, hUp⟩, hUsub⟩ :=
      (isOpen_isPathConnected_basis x).mem_iff.mp (ball_mem_nhds x (by positivity : 0 < ε / 2))
    exact ⟨U, hUo, hxU, hUp, hUsub⟩
  choose U hUo hxU hUp hUsub using hlocal
  obtain ⟨δ, hδ, hδcover⟩ := lebesgue_number_lemma_of_metric isCompact_univ hUo
    (show (univ : Set X) ⊆ ⋃ x, U x from fun x _ ↦ mem_iUnion.mpr ⟨x, hxU x⟩)
  refine ⟨δ, hδ, ?_⟩
  intro x y hxy
  obtain ⟨z, hz⟩ := hδcover x (mem_univ x)
  have hx : x ∈ U z := hz (mem_ball_self hδ)
  have hy : y ∈ U z := hz (by simpa only [mem_ball, dist_comm] using hxy)
  obtain ⟨p, hp⟩ := (hUp z).joinedIn x hx y hy
  refine ⟨p, fun t ↦ ?_⟩
  have ht := hUsub z (hp t)
  have hxx := hUsub z hx
  exact (dist_triangle (p t) z x).trans_lt (by
    have ht' : dist (p t) z < ε / 2 := ht
    have hx' : dist x z < ε / 2 := hxx
    rw [dist_comm z x]
    linarith)

/-- A decreasing positive scale subordinated to prescribed positive radii. -/
def smallScale (d : ℕ → ℝ) : ℕ → ℝ
  | 0 => min (d 0) 1
  | n + 1 => min (smallScale d n) (min (d (n + 1)) (1 / ((n : ℝ) + 2)))

/-- The subordinate scale is positive. -/
theorem smallScale_pos {d : ℕ → ℝ} (hd : ∀ n, 0 < d n) (n : ℕ) :
    0 < smallScale d n := by
  induction n with
  | zero => exact lt_min (hd 0) zero_lt_one
  | succ n ih => exact lt_min ih (lt_min (hd _) (by positivity))

/-- The subordinate scale decreases. -/
theorem antitone_smallScale (d : ℕ → ℝ) : Antitone (smallScale d) :=
  antitone_nat_of_succ_le fun _ ↦ min_le_left _ _

/-- Each scale is bounded by its prescribed radius. -/
theorem smallScale_le (d : ℕ → ℝ) (n : ℕ) : smallScale d n ≤ d n := by
  cases n with
  | zero => exact min_le_left _ _
  | succ n => exact (min_le_right _ _).trans (min_le_left _ _)

/-- The subordinate scale tends to zero quantitatively. -/
theorem smallScale_le_inv (d : ℕ → ℝ) (n : ℕ) :
    smallScale d n ≤ 1 / ((n : ℝ) + 1) := by
  cases n with
  | zero => simpa only [smallScale, Nat.cast_zero, zero_add, div_one] using (min_le_right (d 0) 1)
  | succ n =>
    simpa only [smallScale, Nat.cast_add, Nat.cast_one, add_assoc, one_add_one_eq_two]
      using (min_le_right (smallScale d n) (min (d (n + 1)) (1 / ((n : ℝ) + 2)))).trans
        (min_le_right _ _)

/-- A single choice of paths has uniformly small images when its endpoints are close. -/
theorem exists_uniform_small_path_family [PathConnectedSpace X] :
    ∃ p : ∀ x y : X, Path x y, ∀ ε > 0, ∃ δ > 0,
      ∀ x y : X, dist x y < δ → ∀ t, dist (p x y t) x < ε := by
  classical
  have hsmall (n : ℕ) := exists_uniform_small_paths (X := X)
    (ε := 1 / ((n : ℝ) + 1)) (by positivity)
  choose d hd hpath using hsmall
  have hex (x y : X) : ∃ p : Path x y, ∀ n,
      dist x y < smallScale d (n + 1) → ∀ t, dist (p t) x < 1 / ((n : ℝ) + 1) := by
    by_cases he : x = y
    · subst y
      exact ⟨Path.refl x, fun n _ t ↦ by
        simp only [Path.refl_apply, dist_self]
        positivity⟩
    have hdist : 0 < dist x y := dist_pos.mpr he
    have hfail : ∃ k, smallScale d k ≤ dist x y := by
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt hdist
      exact ⟨k, (smallScale_le_inv d k).trans hk.le⟩
    let k := Nat.find hfail
    have hk : smallScale d k ≤ dist x y := Nat.find_spec hfail
    have hlower {n : ℕ} (hn : dist x y < smallScale d (n + 1)) : n + 1 < k := by
      by_contra h
      exact (not_lt_of_ge ((antitone_smallScale d (not_lt.mp h)).trans hk)) hn
    by_cases hkzero : k = 0
    · obtain ⟨p⟩ := PathConnectedSpace.joined x y
      exact ⟨p, fun n hn ↦ (by have := hlower hn; omega)⟩
    have hprev : dist x y < d (k - 1) := by
      apply lt_of_lt_of_le _ (smallScale_le d (k - 1))
      exact lt_of_not_ge (Nat.find_min hfail (by omega : k - 1 < k))
    obtain ⟨p, hp⟩ := hpath (k - 1) x y hprev
    refine ⟨p, fun n hn t ↦ (hp t).trans_le ?_⟩
    apply one_div_le_one_div_of_le (by positivity : (0 : ℝ) < (n : ℝ) + 1)
    have hnk : n ≤ k - 1 := by have := hlower hn; omega
    exact_mod_cast Nat.add_le_add_right hnk 1
  choose p hp using hex
  refine ⟨p, ?_⟩
  intro ε hε
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact ⟨smallScale d (n + 1), smallScale_pos hd _, fun x y hxy t ↦ (hp x y n hxy t).trans hn⟩

end TopologyByExample.Peano

end
end
end _Consolidated_013
