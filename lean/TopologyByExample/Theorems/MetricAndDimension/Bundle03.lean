/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Analysis.Convex.Contractible
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
public import TopologyByExample.Spaces.General.Bundle14
public import TopologyByExample.Spaces.Polish.Bundle04
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.General.Bundle09
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.Polish.Bundle04
public import TopologyByExample.Theorems.Polish.Bundle06
public import TopologyByExample.Theorems.PolishSpacesCore
public import TopologyByExample.Theorems.SetTheoretic.Bundle02
public import TopologyByExample.Theorems.SmallClasses

/-!
# `TopologyByExample.Theorems.MetricAndDimension.Bundle03`

Consolidated from 8 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.CountableDimension
section _Consolidated_001

/-!
# Countable spaces are countable-dimensional

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample

/-- Singletons give a countable cover by zero-dimensional subspaces. -/
theorem countableDimensionalSpace_of_countable {X : Type*} [TopologicalSpace X] [Countable X] :
    CountableDimensionalSpace X := by
  cases isEmpty_or_nonempty X with
  | inl h => exact PolishSpaces.countableDimensional_of_isEmpty
  | inr h =>
    obtain ⟨f, hf⟩ := exists_surjective_nat X
    refine ⟨fun n ↦ {f n}, eq_univ_of_forall fun x ↦ ?_, fun _ ↦ inferInstance⟩
    obtain ⟨n, rfl⟩ := hf x
    exact mem_iUnion.mpr ⟨n, rfl⟩

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CountableDimensionObstructions
section _Consolidated_002

/-!
# Countability obstructions to countable dimension

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a countable-dimensional T₀ space, countability of all Hausdorff subspaces
forces countability of the space. -/
theorem countable_of_countableDimensional_of_countable_hausdorff [T0Space X]
    [CountableDimensionalSpace X] (h : ∀ S : Set X, T2Space S → S.Countable) :
    Countable X := by
  obtain ⟨Z, hcov, hz⟩ := CountableDimensionalSpace.out (X := X)
  apply countable_univ_iff.mp
  rw [← hcov]
  refine countable_iUnion fun i ↦ h _ ?_
  have : ZeroDimensionalSpace (Z i) := hz i
  infer_instance

/-- Noetherian countable-dimensional T₀ spaces are countable. -/
theorem countable_of_countableDimensional_noetherian [T0Space X] [CountableDimensionalSpace X]
    [NoetherianSpace X] : Countable X := by
  apply countable_of_countableDimensional_of_countable_hausdorff
  intro S ht
  have : KCSpace S := kcSpace_of_t2Space
  have : Finite S := finite_of_noetherian_of_kcSpace
  exact Set.to_countable S

/-- Hereditarily connected countable-dimensional T₀ spaces are countable. -/
theorem countable_of_countableDimensional_hereditarilyConnected [T0Space X]
    [CountableDimensionalSpace X] [HereditarilyConnectedSpace X] : Countable X := by
  apply countable_of_countableDimensional_of_countable_hausdorff
  intro S ht
  have hs : Subsingleton S := by
    constructor
    intro x y
    rcases HereditarilyConnectedSpace.specializes_or_specializes x.val y.val with h | h
    · exact (IsInducing.subtypeVal.specializes_iff.mp h).eq
    · exact (IsInducing.subtypeVal.specializes_iff.mp h).eq.symm
  exact Set.to_countable S

/-- An uncountable cocountable space is not countable-dimensional. -/
theorem CocountableTopology.not_countableDimensional {α : Type*} [Uncountable α] :
    ¬CountableDimensionalSpace (CocountableTopology α) := by
  intro h
  have : Uncountable (CocountableTopology α) := CocountableTopology.uncountable
  refine (show ¬Countable (CocountableTopology α) from not_countable) ?_
  apply countable_of_countableDimensional_of_countable_hausdorff
  intro S ht
  rcases subsingleton_or_nontrivial S with hs | hs
  · exact Set.to_countable S
  obtain ⟨x, y, hne⟩ := exists_pair_ne S
  obtain ⟨U, V, ho, hv, hx, hy, hd⟩ := t2_separation hne
  obtain ⟨U, hu, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨V, hv₀, rfl⟩ := isOpen_induced_iff.mp hv
  refine ((CocountableTopology.isOpen_iff.mp hu ⟨x, hx⟩).union
    (CocountableTopology.isOpen_iff.mp hv₀ ⟨y, hy⟩)).mono ?_
  intro z hz
  by_cases hzu : z ∈ U
  · exact Or.inr fun hzv ↦ disjoint_left.mp hd (show (⟨z, hz⟩ : S) ∈ Subtype.val ⁻¹' U from hzu) hzv
  · exact Or.inl hzu

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.EuclideanEmbedding
section _Consolidated_003

/-!
# Embeddings in finite powers of the real line

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Topology TopologicalSpace

namespace TopologyByExample

/-- Embeddability in a finite product of copies of the real line. -/
class EuclideanEmbeddable (X : Type*) [TopologicalSpace X] : Prop where
  /-- The coordinate set and the embedding. -/
  out : ∃ (ι : Type) (_ : Finite ι) (f : X → ι → ℝ), IsEmbedding f

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Restrict a Euclidean embedding along an embedding. -/
theorem EuclideanEmbeddable.of_embedding {f : X → Y} (hf : IsEmbedding f)
    (h : EuclideanEmbeddable Y) : EuclideanEmbeddable X := by
  obtain ⟨ι, hi, g, hg⟩ := h.out
  exact ⟨ι, hi, g ∘ f, hg.comp hf⟩

/-- Homeomorphisms preserve embeddability in Euclidean space. -/
theorem Homeomorph.euclideanEmbeddable_iff (e : X ≃ₜ Y) :
    EuclideanEmbeddable X ↔ EuclideanEmbeddable Y :=
  ⟨EuclideanEmbeddable.of_embedding e.symm.isEmbedding,
    EuclideanEmbeddable.of_embedding e.isEmbedding⟩

namespace EuclideanEmbeddable

/-- The real line is a one-coordinate space. -/
theorem real : EuclideanEmbeddable ℝ :=
  ⟨Unit, inferInstance, _, (_root_.Homeomorph.funUnique Unit ℝ).symm.isEmbedding⟩

/-- One coordinate suffices for subspaces of the line. -/
theorem of_real_line [h : EmbeddableInRealLine X] : EuclideanEmbeddable X := by
  obtain ⟨_, hf⟩ := h.out
  exact of_embedding hf real

/-- Join the two finite sets of coordinates. -/
theorem prod (hx : EuclideanEmbeddable X) (hy : EuclideanEmbeddable Y) :
    EuclideanEmbeddable (X × Y) := by
  obtain ⟨ι, hi, f, hf⟩ := hx.out
  obtain ⟨κ, hk, g, hg⟩ := hy.out
  let e : (ι ⊕ κ → ℝ) ≃ₜ (ι → ℝ) × (κ → ℝ) := _root_.Homeomorph.sumArrowHomeomorphProdArrow
  exact ⟨ι ⊕ κ, inferInstance, _, e.symm.isEmbedding.comp (hf.prodMap hg)⟩

/-- Subsets of the plane carry the induced topology. -/
theorem planar {s : Set (ℝ × ℝ)} : EuclideanEmbeddable s :=
  of_embedding IsEmbedding.subtypeVal (prod real real)

/-- The same applies to a subset of a planar subspace. -/
theorem planar_subspace {s : Set (ℝ × ℝ)} {t : Set s} : EuclideanEmbeddable t :=
  of_embedding IsEmbedding.subtypeVal planar

/-- Subsets of three-dimensional space in product coordinates. -/
theorem spatial {s : Set (ℝ × ℝ × ℝ)} : EuclideanEmbeddable s :=
  of_embedding IsEmbedding.subtypeVal (prod real (prod real real))

/-- The Euclidean norm induces the product topology. -/
theorem euclidean_subspace {n : ℕ} {s : Set (EuclideanSpace ℝ (Fin n))} :
    EuclideanEmbeddable s :=
  ⟨Fin n, inferInstance, _,
    (PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin n ↦ ℝ)).toHomeomorph.isEmbedding.comp
    IsEmbedding.subtypeVal⟩

/-- A product of the line and one of its subspaces. -/
theorem strip {s : Set ℝ} : EuclideanEmbeddable (ℝ × s) :=
  prod real (of_embedding IsEmbedding.subtypeVal real)

/-- The ambient metric induces a metric. -/
theorem metrizable [h : EuclideanEmbeddable X] : MetrizableSpace X := by
  obtain ⟨_, _, _, hf⟩ := h.out
  exact hf.metrizableSpace

/-- A countable base restricts to a countable base. -/
theorem second_countable [h : EuclideanEmbeddable X] : SecondCountableTopology X := by
  obtain ⟨_, _, _, hf⟩ := h.out
  exact hf.secondCountableTopology

private theorem sequences (A : Type) [TopologicalSpace A] [MetrizableSpace A] [Countable A] :
    EuclideanEmbeddable (ℕ → A) := by
  have : EmbeddableInRealLine (ℕ → A) :=
    PolishSpaces.zeroDimensional_secondCountable_t1_embeddableInRealLine
  exact of_real_line

/-- Use a real coordinate for the sequence and a second for its density. -/
theorem duncan : EuclideanEmbeddable DuncanSpace :=
  of_embedding IsEmbedding.subtypeVal (prod (sequences ℕ) real)

/-- Record the rational coordinates and the norm. -/
theorem erdos : EuclideanEmbeddable ErdosSpace := by
  let f : ErdosSpace → (ℕ → ℚ) × ℝ :=
    fun x ↦ (ErdosSpace.coordinate x, ‖ErdosSpace.inclusion x‖)
  let g : (ℕ → ℚ) × ℝ → (ℕ → ℝ) × ℝ := fun x ↦ (fun i ↦ (x.1 i : ℝ), x.2)
  have hg : IsEmbedding g :=
    (IsEmbedding.piMap fun _ : ℕ ↦ Rat.isEmbedding_coe_real).prodMap .id
  refine of_embedding (f := f) ((IsEmbedding.of_comp_iff hg).mp ?_) (prod (sequences ℚ) real)
  have he : g ∘ f = HilbertNormGraph.graph ∘ ErdosSpace.inclusion := by
    ext x i
    · exact ErdosSpace.coordinate_cast x i
    · rfl
  rw [he]
  exact HilbertNormGraph.isEmbedding_graph.comp ErdosSpace.isometry_inclusion.isEmbedding

end EuclideanEmbeddable

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.HyperconnectedDimension
section _Consolidated_004

/-!
# Covering dimension of hyperconnected T₁ spaces

An irredundant finite open cover of a hyperconnected space keeps its full
multiplicity after shrinking. The T₁ axiom supplies arbitrarily large such
covers whenever the space is infinite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A finite-dimensional hyperconnected T₁ space is finite. -/
theorem finite_of_preirreducible_t1_finiteDimensional [PreirreducibleSpace X] [T1Space X]
    [FiniteDimensionalSpace X] : Finite X := by
  classical
  by_contra! h
  obtain ⟨n, hd⟩ := FiniteDimensionalSpace.out (X := X)
  let e : Fin (n + 2) ↪ X := Fin.valEmbedding.trans (Infinite.natEmbedding X)
  let U := fun i ↦ (e '' ({i}ᶜ : Set (Fin (n + 2))))ᶜ
  have hU (i) : IsOpen (U i) := ((toFinite _).image e).isClosed.isOpen_compl
  have hm (i) : e i ∈ U i := by simp [U]
  have hc : (⋃ i, U i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ range e
    · obtain ⟨i, rfl⟩ := hx
      exact mem_iUnion.mpr ⟨i, hm i⟩
    · exact mem_iUnion.mpr ⟨0, fun ⟨i, _, hi⟩ ↦ hx ⟨i, hi⟩⟩
  obtain ⟨V, ho, hs, hv, hord⟩ := hd _ U hU hc
  have hn (i) : (V i).Nonempty := by
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hv.symm ▸ mem_univ (e i) : e i ∈ ⋃ j, V j)
    have : i = j := by
      by_contra hne
      exact hs j hj ⟨i, hne, rfl⟩
    exact ⟨e i, this.symm ▸ hj⟩
  have hi (s : Finset (Fin (n + 2))) : (⋂ i ∈ s, V i).Nonempty := by
    induction s using Finset.induction_on with
    | empty => simp
    | @insert i s _ ih =>
      rw [Finset.set_biInter_insert]
      exact nonempty_preirreducible_inter (ho i)
        (isOpen_biInter_finset fun j _ ↦ ho j) (hn i) ih
  obtain ⟨x, hx⟩ := hi Finset.univ
  have hall : {i | x ∈ V i} = univ :=
    eq_univ_of_forall fun i ↦ mem_iInter₂.mp hx i (Finset.mem_univ i)
  have hbound := hord x
  rw [hall, ncard_univ, Nat.card_fin] at hbound
  omega

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.MooreProductNotCountableUnionMetrizable
section _Consolidated_005

/-!
# A countable power that is not a countable union of metrizable subspaces

Van Douwen, Lutzer, Pelant and Reed observed that if `X` is a separable first-countable space with
an uncountable discrete subspace `E`, then the countable power `X^ω` is not a countable union of
metrizable subspaces. The argument refines the product topology of `X^ω` to that of the power of
the discrete space `X`, which is completely metrizable and so a Baire space. Some metrizable member
`A` of a countable cover is then dense in a basic open set `B` of the finer topology. Its trace on
the corresponding subspace `Y` of the original power is dense in `Y`, which is separable and first
countable, so it is separable; a separable metrizable space is second countable, but it contains an
uncountable discrete subspace, obtained by moving one free coordinate over `E`.

## Main statements

* `TopologyByExample.Develop.developable_pi_nat`: a countable product of developable spaces is
  developable.
* `TopologyByExample.MooreProduct.sUnion_ne_univ_of_metrizable_pi`: the statement above.

## References

* E. K. van Douwen, D. J. Lutzer, J. Pelant, G. M. Reed, *On unions of metrizable subspaces*,
  Canad. J. Math. 32 (1980), 76–85, Example 2.1.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

universe u

namespace TopologyByExample.Develop

/-- **A countable product of developable spaces is developable.** Make the developments of the
factors decreasing by intersecting the first `n + 1` of them, and let the `n`th open set at `f` be
the set of `g` whose first `n` coordinates lie in the `n`th sets at those of `f`. -/
theorem developable_pi_nat {π : ℕ → Type*} [∀ n, TopologicalSpace (π n)]
    [∀ n, Developable (π n)] : Developable (∀ n, π n) := by
  classical
  choose V hVo hV using fun i ↦ Developable.out (X := π i)
  let V' (i n : ℕ) (x : π i) : Set (π i) := ⋂ k ∈ Finset.range (n + 1), V i k x
  have hV'o : ∀ i n x, IsOpen (V' i n x) := fun i n x ↦
    isOpen_biInter_finset fun k _ ↦ (hVo i k x).1
  have hV'mem : ∀ i n x, x ∈ V' i n x := fun i n x ↦
    mem_iInter₂.2 fun k _ ↦ (hVo i k x).2
  have hV'star : ∀ i x (U : Set (π i)), U ∈ 𝓝 x → ∃ n₀, ∀ n, n₀ ≤ n → ∀ y, x ∈ V' i n y →
      V' i n y ⊆ U := by
    intro i x U hU
    obtain ⟨n₀, hn₀⟩ := hV i x U hU
    refine ⟨n₀, fun n hn y hxy ↦ ?_⟩
    have hk : n₀ ∈ Finset.range (n + 1) := Finset.mem_range.2 (Nat.lt_succ_of_le hn)
    have hxy' : x ∈ V i n₀ y := mem_iInter₂.1 hxy n₀ hk
    exact (biInter_subset_of_mem hk).trans (hn₀ y hxy')
  refine ⟨fun n f ↦ {g | ∀ i ∈ Finset.range n, g i ∈ V' i n (f i)}, fun n f ↦ ⟨?_, ?_⟩, ?_⟩
  · have : {g : ∀ i, π i | ∀ i ∈ Finset.range n, g i ∈ V' i n (f i)} =
        ⋂ i ∈ Finset.range n, (fun g : ∀ i, π i ↦ g i) ⁻¹' V' i n (f i) := by
      ext g; simp
    change IsOpen {g : ∀ i, π i | ∀ i ∈ Finset.range n, g i ∈ V' i n (f i)}
    rw [this]
    exact isOpen_biInter_finset fun i _ ↦ (hV'o i n (f i)).preimage (continuous_apply i)
  · exact fun i _ ↦ hV'mem i n (f i)
  · intro f U hU
    rw [nhds_pi, Filter.mem_pi] at hU
    obtain ⟨I, hI, t, ht, hIt⟩ := hU
    choose n hn using fun i ↦ hV'star i (f i) (t i) (ht i)
    obtain ⟨m, hm⟩ := hI.bddAbove
    refine ⟨max (m + 1) ((Finset.range (m + 1)).sup n), fun y hfy g hg ↦ hIt fun i hi ↦ ?_⟩
    have him : i ∈ Finset.range (max (m + 1) ((Finset.range (m + 1)).sup n)) :=
      Finset.mem_range.2 (lt_max_of_lt_left (Nat.lt_succ_of_le (hm hi)))
    have hnle : n i ≤ max (m + 1) ((Finset.range (m + 1)).sup n) :=
      le_max_of_le_right (Finset.le_sup (f := n)
        (Finset.mem_range.2 (Nat.lt_succ_of_le (hm hi))))
    exact hn i _ hnle (y i) (hfy i him) (hg i him)

end TopologyByExample.Develop

namespace TopologyByExample.MooreProduct

/-- The underlying set of `X` with the discrete topology. -/
def Disc (X : Type u) : Type u := X

instance {X : Type u} : TopologicalSpace (Disc X) := ⊥

/-- The identity from the discrete copy. -/
def Disc.toX {X : Type u} (d : Disc X) : X := d

/-- The identity into the discrete copy. -/
def Disc.ofX {X : Type u} (x : X) : Disc X := x

instance {X : Type u} : DiscreteTopology (Disc X) := ⟨rfl⟩

variable {X : Type u} [TopologicalSpace X]

/-- A subset `S` with a countable subset `D` that is dense in `S` is a separable subspace. -/
theorem separableSpace_of_subset_closure {S D : Set X} (hDS : D ⊆ S) (hDc : D.Countable)
    (hSD : S ⊆ closure D) : SeparableSpace S := by
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, fun x ↦ ?_⟩⟩
  rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image, mem_preimage,
    Subtype.image_preimage_coe S D, inter_eq_right.2 hDS]
  exact hSD x.property

/-- **A countable power of a separable first-countable space with an uncountable discrete
subspace is not a countable union of metrizable subspaces** (van Douwen–Lutzer–Pelant–Reed,
Example 2.1). -/
theorem sUnion_ne_univ_of_metrizable_pi [SeparableSpace X] [FirstCountableTopology X]
    {E : Set X} (hE : IsDiscrete E) (hEc : ¬ E.Countable) {ℱ : Set (Set (ℕ → X))}
    (hℱ : ℱ.Countable) (hmet : ∀ A ∈ ℱ, MetrizableSpace A) : ⋃₀ ℱ ≠ univ := by
  classical
  intro hcov
  obtain ⟨e0, he0⟩ : E.Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    exact hEc (h ▸ countable_empty)
  -- the power of the discrete space, and the identity onto the original power
  let ι : (ℕ → Disc X) → (ℕ → X) := fun z n ↦ (z n).toX
  have hd : Continuous (Disc.toX : Disc X → X) := continuous_of_discreteTopology
  have hι : Continuous ι := continuous_pi fun n ↦ hd.comp (continuous_apply n)
  have : Nonempty (ℕ → Disc X) := ⟨fun _ ↦ Disc.ofX e0⟩
  have : Countable ℱ := hℱ.to_subtype
  have hunion : ⋃ A : ℱ, closure (ι ⁻¹' A.val) = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    obtain ⟨A, hA, hzA⟩ := mem_sUnion.1 (hcov ▸ mem_univ (ι z))
    exact mem_iUnion.2 ⟨⟨A, hA⟩, subset_closure hzA⟩
  obtain ⟨⟨A, hA⟩, z0, hz0⟩ := nonempty_interior_of_iUnion_of_closed
    (fun _ ↦ isClosed_closure) hunion
  -- a cylinder `B` of the finer topology inside the closure of `ι ⁻¹' A`
  have hz0n : interior (closure (ι ⁻¹' A)) ∈ 𝓝 z0 := isOpen_interior.mem_nhds hz0
  rw [nhds_pi, Filter.mem_pi] at hz0n
  obtain ⟨I, hI, t, ht, hIt⟩ := hz0n
  let B : Set (ℕ → Disc X) := I.pi fun i ↦ {z0 i}
  have hBo : IsOpen B := isOpen_set_pi hI fun i _ ↦ isOpen_discrete _
  have hBcl : B ⊆ closure (ι ⁻¹' A) := fun z hz ↦ interior_subset (hIt fun i hi ↦ by
    have hzi : z i = z0 i := hz i hi
    have : z0 i ∈ t i := mem_of_mem_nhds (ht i)
    rwa [hzi])
  let Y : Set (ℕ → X) := I.pi fun i ↦ {(z0 i).toX}
  have hBY : ∀ z, z ∈ B → ι z ∈ Y := fun z hz i hi ↦ by
    have := hz i hi
    simp only [mem_singleton_iff] at this ⊢
    exact congrArg (Disc.toX : Disc X → X) this
  have hYB : ∀ g : ℕ → X, g ∈ Y → (fun n ↦ Disc.ofX (g n)) ∈ B := fun g hg i hi ↦ by
    have := hg i hi
    simp only [mem_singleton_iff] at this ⊢
    exact this
  -- a coordinate outside `I`
  obtain ⟨b, hb⟩ := hI.bddAbove
  have hk : b + 1 ∉ I := fun h ↦ by have := hb h; omega
  set k := b + 1 with hkdef
  let S : Set (ℕ → X) := A ∩ Y
  -- (F1) the trace of `A` on `Y` is dense in `Y`
  have hF1 : ∀ O : Set (ℕ → X), IsOpen O → (O ∩ Y).Nonempty → (O ∩ S).Nonempty := by
    rintro O hO ⟨g, hgO, hgY⟩
    obtain ⟨z', ⟨hz'O, hz'B⟩, hz'A⟩ := mem_closure_iff.1
      (hBcl (hYB g hgY)) (ι ⁻¹' O ∩ B) ((hO.preimage hι).inter hBo)
      ⟨hgO, hYB g hgY⟩
    exact ⟨ι z', hz'O, hz'A, hBY z' hz'B⟩
  -- (F2) a point of `S` with prescribed `k`th coordinate
  have hF2 : ∀ a : X, ∃ f ∈ S, f k = a := fun a ↦ by
    let zg : ℕ → Disc X := Function.update z0 k (Disc.ofX a)
    have hzgB : zg ∈ B := fun i hi ↦ by
      have : i ≠ k := fun h ↦ hk (h ▸ hi)
      simp only [zg, mem_singleton_iff]
      exact Function.update_of_ne this _ _
    obtain ⟨z', ⟨hz'B, hz'k⟩, hz'A⟩ := mem_closure_iff.1 (hBcl hzgB)
      (B ∩ (fun z : ℕ → Disc X ↦ z k) ⁻¹' {Disc.ofX a})
      (hBo.inter ((isOpen_discrete _).preimage (continuous_apply k)))
      ⟨hzgB, by
        change Function.update z0 k (Disc.ofX a) k ∈ ({Disc.ofX a} : Set (Disc X))
        rw [Function.update_self]
        exact mem_singleton _⟩
    exact ⟨ι z', ⟨hz'A, hBY z' hz'B⟩, hz'k⟩
  choose φ hφS hφk using hF2
  -- the trace is separable
  let r : (ℕ → X) → (ℕ → X) := fun g i ↦ if i ∈ I then (z0 i).toX else g i
  have hr : Continuous r := continuous_pi fun i ↦ by
    by_cases hi : i ∈ I
    · simp only [r, hi, ↓reduceIte]; exact continuous_const
    · simp only [r, hi, ↓reduceIte]; exact continuous_apply i
  have hrY : ∀ g, r g ∈ Y := fun g i hi ↦ by simp [r, hi]
  have hYr : ∀ g ∈ Y, r g = g := fun g hg ↦ funext fun i ↦ by
    by_cases hi : i ∈ I
    · have := hg i hi
      simp only [mem_singleton_iff] at this
      simp only [r, hi, ↓reduceIte]
      exact this.symm
    · simp [r, hi]
  obtain ⟨D0, hD0c, hD0d⟩ := exists_countable_dense (ℕ → X)
  let Q : Set (ℕ → X) := r '' D0
  have hQc : Q.Countable := hD0c.image _
  have hQY : Q ⊆ Y := by rintro _ ⟨q, -, rfl⟩; exact hrY q
  have hYQ : Y ⊆ closure Q := fun g hg ↦ by
    have h1 : r g ∈ r '' closure D0 := ⟨g, by rw [hD0d.closure_eq]; trivial, rfl⟩
    rw [hYr g hg] at h1
    exact image_closure_subset_closure_image hr h1
  have hQd : ∀ O : Set (ℕ → X), IsOpen O → (O ∩ Y).Nonempty → (O ∩ Q).Nonempty := by
    rintro O hO ⟨g, hgO, hgY⟩
    obtain ⟨q, hqO, hqQ⟩ := mem_closure_iff.1 (hYQ hgY) O hO hgO
    exact ⟨q, hqO, hqQ⟩
  choose Bs hBs using fun q : ℕ → X ↦ (𝓝 q).exists_antitone_basis
  have hex : ∀ q : ℕ → X, q ∈ Q → ∀ n : ℕ, ∃ s ∈ S, s ∈ interior (Bs q n) := by
    intro q hq n
    obtain ⟨s, hsO, hsS⟩ := hF1 (interior (Bs q n)) isOpen_interior
      ⟨q, mem_interior_iff_mem_nhds.2 ((hBs q).mem n), hQY hq⟩
    exact ⟨s, hsS, hsO⟩
  choose! sf hsfS hsfO using hex
  let Dset : Set (ℕ → X) := (fun p : (ℕ → X) × ℕ ↦ sf p.1 p.2) '' (Q ×ˢ univ)
  have hDc : Dset.Countable := (hQc.prod countable_univ).image _
  have hDS : Dset ⊆ S := by
    rintro _ ⟨⟨q, n⟩, ⟨hq, -⟩, rfl⟩
    exact hsfS q hq n
  have hSD : S ⊆ closure Dset := fun m hm ↦ by
    refine mem_closure_iff.2 fun O hO hmO ↦ ?_
    obtain ⟨q, hqO, hqQ⟩ := hQd O hO ⟨m, hmO, hm.2⟩
    obtain ⟨n, hn⟩ := (hBs q).mem_iff.1 (hO.mem_nhds hqO)
    exact ⟨sf q n, hn (interior_subset (hsfO q hqQ n)), ⟨(q, n), ⟨hqQ, mem_univ _⟩, rfl⟩⟩
  -- `S` is metrizable and separable, hence second countable
  have hSA : S ⊆ A := inter_subset_left
  have : MetrizableSpace S := by
    have := hmet A hA
    exact (Topology.IsEmbedding.inclusion hSA).metrizableSpace
  have : SeparableSpace S := separableSpace_of_subset_closure hDS hDc hSD
  have : SecondCountableTopology S := by
    let := TopologicalSpace.metrizableSpaceMetric S
    exact UniformSpace.secondCountable_of_separable S
  -- the uncountable discrete subspace
  let F' : Set S := {s | ∃ a ∈ E, s.val = φ a}
  have hF'd : IsDiscrete F' := by
    refine isDiscrete_iff_forall_mem_exists_isOpen.2 fun s hs ↦ ?_
    obtain ⟨a, haE, hsa⟩ := hs
    obtain ⟨u, hu, hua⟩ := isDiscrete_iff_forall_mem_exists_isOpen.1 hE a haE
    refine ⟨{s' : S | s'.val k ∈ u}, hu.preimage ((continuous_apply k).comp continuous_subtypeVal),
      ?_⟩
    ext s'
    constructor
    · rintro ⟨hs'u, a', ha'E, hs'a'⟩
      have : a' ∈ u ∩ E := ⟨by simpa [hs'a', hφk a'] using hs'u, ha'E⟩
      rw [hua] at this
      rw [mem_singleton_iff] at this ⊢
      exact Subtype.ext (hs'a'.trans (this ▸ hsa.symm))
    · rintro rfl
      refine ⟨?_, a, haE, hsa⟩
      have : a ∈ u ∩ E := hua ▸ mem_singleton a
      simpa [hsa, hφk a] using this.1
  have hF'c : F'.Countable := (HereditarilyLindelofSpace.isLindelof F').countable_of_isDiscrete hF'd
  refine hEc (Set.Countable.mono ?_ (hF'c.image fun s : S ↦ s.val k))
  exact fun a ha ↦ ⟨⟨φ a, hφS a⟩, ⟨a, ha, rfl⟩, hφk a⟩

end TopologyByExample.MooreProduct

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.PlaneClosedCover
section _Consolidated_006

/-!
# Closed covers in topologies with continuous coordinate lines

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- A countable closed cover contains a Euclidean rectangle when both coordinate
lines are continuous. -/
theorem exists_rectangle_subset_closed_cover {X : Type*} [TopologicalSpace X]
    (e : ℝ × ℝ → X)
    (hh : ∀ b : ℝ, Continuous fun a : ℝ ↦ e (a, b))
    (hv : ∀ a : ℝ, Continuous fun b : ℝ ↦ e (a, b))
    (C : ℕ → Set X) (hC : ∀ n, IsClosed (C n)) (hcov : ⋃ n, C n = univ) :
    ∃ n, ∃ U V : Set ℝ, IsOpen U ∧ U.Nonempty ∧ IsOpen V ∧ V.Nonempty ∧
      U ×ˢ V ⊆ e ⁻¹' C n := by
  classical
  let I := {q : ℚ × ℚ // q.1 < q.2}
  let E (i : ℕ × I) : Set ℝ :=
    {x | ∀ y ∈ Ioo (i.2.val.1 : ℝ) i.2.val.2, e (x, y) ∈ C i.1}
  have hE : ∀ i, IsClosed (E i) := by
    intro i
    have heq : E i = ⋂ y, ⋂ (_ : y ∈ Ioo (i.2.val.1 : ℝ) i.2.val.2),
        (fun x ↦ e (x, y)) ⁻¹' C i.1 := by
      ext x
      simp [E]
    rw [heq]
    exact isClosed_iInter fun y ↦ isClosed_iInter fun _ ↦ (hC i.1).preimage (hh y)
  have hEc : (univ : Set ℝ) ⊆ ⋃ i, E i := by
    intro x _
    obtain ⟨n, W, hW, hWne, hWC⟩ := exists_subset_of_isOpen_subset_iUnion
      (O := univ) isOpen_univ univ_nonempty
      (C := fun n ↦ (fun y ↦ e (x, y)) ⁻¹' C n)
      (fun n ↦ (hC n).preimage (hv x)) (fun y _ ↦ by
        simpa only [mem_iUnion, mem_preimage] using
          (show e (x, y) ∈ ⋃ n, C n by rw [hcov]; trivial))
    obtain ⟨q, r, hqr, hsub⟩ := exists_rat_Ioo_subset hW hWne
    exact mem_iUnion.mpr ⟨(n, ⟨(q, r), hqr⟩), fun y hy ↦ hWC (hsub hy)⟩
  obtain ⟨i, U, hU, hUne, hUE⟩ := exists_subset_of_isOpen_subset_iUnion
    isOpen_univ univ_nonempty hE hEc
  refine ⟨i.1, U, Ioo (i.2.val.1 : ℝ) i.2.val.2, hU, hUne, isOpen_Ioo,
    nonempty_Ioo.mpr (by exact_mod_cast i.2.property), ?_⟩
  exact fun _ hz ↦ hUE hz.1 _ hz.2

/-- Euclidean-dense decreasing closed sets with empty intersection obstruct
countable metacompactness in a plane topology with continuous coordinate lines. -/
theorem not_countablyMetacompactSpace_of_plane_dense_closed_sets
    {X : Type*} [TopologicalSpace X] (e : ℝ × ℝ → X)
    (hh : ∀ b : ℝ, Continuous fun a : ℝ ↦ e (a, b))
    (hv : ∀ a : ℝ, Continuous fun b : ℝ ↦ e (a, b))
    (F : ℕ → Set X) (hFc : ∀ n, IsClosed (F n)) (hFm : Antitone F)
    (hF : ⋂ n, F n = ∅) (hd : ∀ n, Dense (e ⁻¹' F n)) :
    ¬ CountablyMetacompactSpace X := by
  intro h
  let := h
  obtain ⟨G, hGo, hFG, hG⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hFc hFm hF
  have hcov : ⋃ n, (G n)ᶜ = univ := by rw [← compl_iInter, hG, compl_empty]
  obtain ⟨n, U, V, hU, hUne, hV, hVne, hsub⟩ :=
    exists_rectangle_subset_closed_cover e hh hv (fun n ↦ (G n)ᶜ)
      (fun n ↦ (hGo n).isClosed_compl) hcov
  obtain ⟨z, hzUV, hzF⟩ := (hd n).inter_open_nonempty (U ×ˢ V)
    (hU.prod hV) (hUne.prod hVne)
  exact hsub hzUV (hFG n hzF)

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.SorgenfreyPerfectPlane
section _Consolidated_007

/-!
# Closed G-delta sets in the Sorgenfrey plane

The plane is the two-coordinate case of Heath–Michael's finite-power theorem.
The closed-set characterization also gives countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open scoped TopologyByExample.SorgenfreyLine

namespace TopologyByExample.SorgenfreyLine

/-- Every closed subset of the Sorgenfrey plane is G-delta. -/
theorem isGδ_of_isClosed_prod {F : Set (ℝₗ × ℝₗ)} (hF : IsClosed F) : IsGδ F := by
  let e : (Fin 2 → ℝₗ) ≃ₜ (ℝₗ × ℝₗ) := Homeomorph.finTwoArrow
  have h := (SorgenfreyPower.isGδ_closed_fin 2 (e ⁻¹' F)
    (hF.preimage e.continuous)).preimage e.symm.continuous
  convert h using 1
  ext x
  simp

/-- The Sorgenfrey plane is countably metacompact. -/
theorem countablyMetacompactSpace_prod : CountablyMetacompactSpace (ℝₗ × ℝₗ) :=
  countablyMetacompactSpace_of_closed_gdelta fun _ h ↦ isGδ_of_isClosed_prod h

end TopologyByExample.SorgenfreyLine

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.UncountableRealPowerGDelta
section _Consolidated_008

/-!
# A contractible topological group that is not perfectly normal

The witness is the product `ℝ → ℝ` of continuum many real lines. It is a topological additive
group and a real topological vector space, hence contractible. The zero function is not a Gδ
point: countably many neighbourhoods of zero each contain a basic box restricting finitely many
coordinates, so some coordinate `i` is restricted by none of them, and the indicator of `i`
lies in all of them. Hence the closed set `{0}` is not a Gδ set.

The results are in the namespace `TopologyByExample.UncountableRealPowerGDelta`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UncountableRealPowerGDelta

/-- In the product of uncountably many copies of `ℝ`, the singleton of the zero function is not a
Gδ set. -/
theorem not_isGδ_zero {ι : Type} [Uncountable ι] : ¬ IsGδ ({0} : Set (ι → ℝ)) := by
  classical
  rintro ⟨T, hTo, hTc, hT⟩
  have hbox : ∀ t ∈ T, ∃ I : Finset ι, ∃ u : ι → Set ℝ,
      (∀ a ∈ I, IsOpen (u a) ∧ (0 : ι → ℝ) a ∈ u a) ∧ (I : Set ι).pi u ⊆ t := by
    intro t ht
    have h0 : (0 : ι → ℝ) ∈ t := by
      have : (0 : ι → ℝ) ∈ ⋂₀ T := hT ▸ mem_singleton _
      exact this t ht
    exact isOpen_pi_iff.1 (hTo t ht) 0 h0
  choose! I u hIu hsub using hbox
  have hC : (⋃ t ∈ T, (I t : Set ι)).Countable :=
    hTc.biUnion fun t _ ↦ (I t).countable_toSet
  obtain ⟨i, hi⟩ : (⋃ t ∈ T, (I t : Set ι))ᶜ.Nonempty := by
    rw [nonempty_compl]
    intro h
    rw [h] at hC
    exact not_countable (countable_univ_iff.1 hC)
  have hmem : (Pi.single i 1 : ι → ℝ) ∈ ⋂₀ T := by
    intro t ht
    refine hsub t ht fun a ha ↦ ?_
    have hai : a ≠ i := by
      rintro rfl
      exact hi (mem_iUnion₂.2 ⟨t, ht, ha⟩)
    simpa [Pi.single_apply, hai] using (hIu t ht a ha).2
  rw [← hT, mem_singleton_iff] at hmem
  have := congrFun hmem i
  simp at this

end TopologyByExample.UncountableRealPowerGDelta

end

end _Consolidated_008
