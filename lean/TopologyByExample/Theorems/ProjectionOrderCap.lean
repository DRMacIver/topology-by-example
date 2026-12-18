/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionOrderInputs
import TopologyByExample.Operators.ProductTransfers
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.FiniteNeighbourhoods
import TopologyByExample.Theorems.LeafBundle020
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Adding an indiscrete class of generic points

Replace the new point of the closed extension by a whole class of
indistinguishable points. The original subspace is the set of nongeneric
points, so every homeomorphism preserves it. Neighbourhood assignments
on this subspace control all points as soon as the subspace is nonempty.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.IndependentProjection.OrderAttach

/-- Replace the new point of the closed extension of `P` by an indiscrete copy of `T`. -/
def Cap (T P : Type) := T ⊕ P

namespace Cap

variable {T P : Type}

/-- One of the new generic points. -/
def top (t : T) : Cap T P := Sum.inl t

/-- The closed subspace of original points. -/
def base (x : P) : Cap T P := Sum.inr x

/-- Collapse the new points to the generic point of the closed extension. -/
def collapse : Cap T P → ClosedExtension P :=
  Sum.elim (fun _ ↦ ClosedExtension.point) ClosedExtension.some

/-- Different labels give different generic points. -/
theorem top_injective : Function.Injective (top : T → Cap T P) :=
  Sum.inl_injective

/-- No two original points are identified. -/
theorem base_injective : Function.Injective (base : P → Cap T P) :=
  Sum.inr_injective

/-- The collapse is surjective if the new class is nonempty. -/
theorem surjective [Nonempty T] : Function.Surjective (collapse : Cap T P → ClosedExtension P) := by
  intro x
  cases x with
  | point => exact ⟨top (Classical.arbitrary T), rfl⟩
  | coe p => exact ⟨base p, rfl⟩

variable [TopologicalSpace P]

instance : TopologicalSpace (Cap T P) := induced collapse inferInstance

/-- Open sets are exactly the inverse images under the collapse. -/
theorem inducing : IsInducing (collapse : Cap T P → ClosedExtension P) := .induced _

instance [AlexandrovDiscrete P] : AlexandrovDiscrete (Cap T P) :=
  inducing.alexandrovDiscrete

instance [SecondCountableTopology P] : SecondCountableTopology (Cap T P) :=
  inducing.secondCountableTopology

/-- Each new point specialises to every point. -/
theorem generic (t : T) (x : Cap T P) : top t ⤳ x :=
  inducing.specializes_iff.mp (ClosedExtension.point_specializes _)

/-- No original point specialises to a new point. -/
theorem not_generic (t : T) (x : P) : ¬ (base x : Cap T P) ⤳ top t :=
  fun h ↦ ClosedExtension.not_some_specializes_point x (inducing.specializes_iff.mpr h)

/-- The original points form a closed copy of the original space. -/
theorem embedding : IsClosedEmbedding (base : P → Cap T P) := by
  have eq : range (base : P → Cap T P) = collapse ⁻¹' range ClosedExtension.some := by
    ext z
    rcases z with t | p
    · change (∃ x, Sum.inr x = (Sum.inl t : T ⊕ P)) ↔
        (∃ x : P, ClosedExtension.some x = ClosedExtension.point)
      simp
    exact iff_of_true (mem_range_self p) (mem_range_self p)
  refine ⟨⟨inducing.of_comp_iff.mp ClosedExtension.isEmbedding_some.isInducing,
    base_injective⟩, ?_⟩
  rw [eq]
  exact ClosedExtension.isClosed_range_some.preimage inducing.continuous

/-- A nonempty generic class preserves Lindelöfness in both directions. -/
theorem lindelof [Nonempty T] : LindelofSpace (Cap T P) ↔ LindelofSpace P :=
  (inducing.lindelofSpace_iff_of_surjective surjective).trans ClosedExtension.lindelofSpace_iff

/-- Adding generic points preserves hereditary connectedness. -/
theorem hereditary : HereditarilyConnectedSpace (Cap T P) ↔ HereditarilyConnectedSpace P := by
  constructor
  · intro _
    exact ⟨fun s ↦ embedding.isInducing.isPreconnected_image.mp
      (HereditarilyConnectedSpace.isPreconnected (base '' s : Set (Cap T P)))⟩
  intro _
  exact ⟨fun s ↦ inducing.isPreconnected_image.mp
    (HereditarilyConnectedSpace.isPreconnected (collapse '' s))⟩

/-- A focal point lies in the original space when the latter is nonempty. -/
theorem focal [Nonempty P] : HasFocalPoint (Cap T P) ↔ HasFocalPoint P := by
  constructor
  · rintro ⟨z, hz⟩
    rcases z with t | p
    · exact (not_generic t (Classical.arbitrary P) (hz _)).elim
    exact ⟨p, fun x ↦ embedding.isInducing.specializes_iff.mp (hz (base x))⟩
  rintro ⟨y, hy⟩
  refine ⟨base y, fun z ↦ ?_⟩
  rcases z with t | p
  · exact generic t _
  exact embedding.isInducing.specializes_iff.mpr (hy p)

/-- Common specialisations need only be tested on the original space. -/
theorem ultra [Nonempty T] : UltraconnectedSpace (Cap T P) ↔ UltraconnectedSpace P := by
  constructor
  · intro _
    refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ?_
    obtain ⟨z, hx, hy⟩ := UltraconnectedSpace.exists_specializes
      (base x : Cap T P) (base y)
    rcases z with t | p
    · exact (not_generic t x hx).elim
    exact ⟨p, embedding.isInducing.specializes_iff.mp hx,
      embedding.isInducing.specializes_iff.mp hy⟩
  intro _
  refine ultraconnectedSpace_iff_exists_specializes.mpr fun x y ↦ ?_
  rcases x with t | p
  · exact ⟨y, generic t y, specializes_refl _⟩
  rcases y with t | q
  · exact ⟨base p, specializes_refl _, generic t _⟩
  obtain ⟨z, hx, hy⟩ := UltraconnectedSpace.exists_specializes p q
  exact ⟨base z, embedding.isInducing.specializes_iff.mpr hx,
    embedding.isInducing.specializes_iff.mpr hy⟩

/-- A nonempty kernel in the original space covers the generic class as well. -/
theorem vanDouwen [Nontrivial T] :
    VanDouwenDSpace (Cap T P) ↔ Nonempty P ∧ VanDouwenDSpace P := by
  constructor
  · intro h
    refine ⟨?_, h.of_closedEmbedding embedding⟩
    obtain ⟨D, hc, hd, hD⟩ := h (fun _ ↦ univ) fun _ ↦ ⟨mem_univ _, isOpen_univ⟩
    let x : Cap T P := top (Classical.arbitrary T)
    obtain ⟨z, hz, _⟩ := mem_iUnion₂.mp (hD.symm ▸ mem_univ x : x ∈ ⋃ _ ∈ D, univ)
    rcases z with t | p
    · obtain ⟨u, hu⟩ := exists_ne t
      exact (hu (top_injective (hd.eq_of_specializes (generic u _)
        ((generic t (top u)).mem_closed hc hz) hz))).elim
    exact ⟨p⟩
  rintro ⟨⟨p⟩, h⟩ N hn
  obtain ⟨D, hc, hd, hD⟩ := h (fun x ↦ base ⁻¹' N (base x)) fun x ↦
    ⟨(hn _).1, (hn _).2.preimage embedding.continuous⟩
  have cov (x : P) : ∃ y ∈ D, (base x : Cap T P) ∈ N (base y) := by
    obtain ⟨y, hy, hyx⟩ := mem_iUnion₂.mp
      (hD.symm ▸ mem_univ x : x ∈ ⋃ y ∈ D, base ⁻¹' N (base y))
    exact ⟨y, hy, hyx⟩
  refine ⟨base '' D, embedding.isClosedMap _ hc, hd.image embedding.isInducing,
    eq_univ_of_forall fun z ↦ mem_iUnion₂.mpr ?_⟩
  rcases z with t | q
  · obtain ⟨y, hy, _⟩ := cov p
    exact ⟨base y, mem_image_of_mem _ hy, (generic t _).mem_open (hn _).2 (hn _).1⟩
  obtain ⟨y, hy, hym⟩ := cov q
  exact ⟨base y, mem_image_of_mem _ hy, hym⟩

/-- The collapse pulls back countable decompositions into zero-dimensional sets. -/
theorem countableDimension :
    CountableDimensionalSpace (Cap T P) ↔ CountableDimensionalSpace P := by
  constructor
  · exact fun _ ↦ PolishSpaces.countableDimensionalSpace_of_isEmbedding
      (embedding (T := T)).isEmbedding
  intro h
  obtain ⟨D, hd, hz⟩ := (ClosedExtension.countableDimensional_iff.mpr h).out
  refine ⟨fun n ↦ collapse ⁻¹' D n, by rw [← preimage_iUnion, hd, preimage_univ], fun n ↦ ?_⟩
  have := hz n
  let g : ((collapse : Cap T P → ClosedExtension P) ⁻¹' D n) → D n :=
    fun x ↦ ⟨collapse x.val, x.property⟩
  have hg : IsInducing g :=
    IsInducing.subtypeVal.of_comp_iff.mp (inducing.comp IsInducing.subtypeVal)
  exact zeroDimensionalSpace_of_isInducing hg

private theorem in_base [Nonempty T] (z : Cap T P) : z ∈ range base ↔ ¬ ∀ y, z ⤳ y := by
  constructor
  · rintro ⟨p, rfl⟩ h
    exact not_generic (Classical.arbitrary T) p (h _)
  intro h
  rcases z with t | p
  · exact (h (generic t)).elim
  exact mem_range_self p

private theorem invariant [Nonempty T] (e : Cap T P ≃ₜ Cap T P) (z : Cap T P) :
    z ∈ range base ↔ e z ∈ range base := by
  rw [in_base, in_base]
  apply not_congr
  constructor
  · intro h y
    simpa using (h (e.symm y)).map e.continuous
  intro h y
  simpa using (h (e y)).map e.symm.continuous

/-- Homeomorphisms preserve the nongeneric part, where the comparable
orbit criterion can be tested. -/
theorem compactOpen [Nonempty T] [AlexandrovDiscrete P]
    (h : ∀ (e : P ≃ₜ P) (x : P), e x ⤳ x → x ⤳ e x) : CompactOpenHomeoGroup (Cap T P) := by
  apply compactOpen_of_comparable_orbits
  intro e z he
  rcases z with t | p
  · exact generic t _
  let i := (embedding (T := T) (P := P)).isEmbedding.toHomeomorph
  let e' := i.trans ((e.subtype (invariant e)).trans i.symm)
  have eq : base (e' p) = e (base p) := by
    change (i (i.symm ((e.subtype (invariant e)) (i p)))).val = _
    rw [i.apply_symm_apply]
    rfl
  change (base p : Cap T P) ⤳ e (base p)
  change e (base p) ⤳ base p at he
  rw [← eq] at he ⊢
  exact embedding.isInducing.specializes_iff.mpr
    (h e' p (embedding.isInducing.specializes_iff.mp he))

end Cap

end TopologyByExample.IndependentProjection.OrderAttach
