/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.Solutions.TbeOp0263.Outer

/-!
# TBE-OP-0263: closed irreducible images of M₁-spaces

For a closed irreducible map the operation of taking the small image preserves
closure preservation of open families. Apply this to simultaneous outer bases for
inverse images of a discrete closed network in the image. The outer-base result
used in this argument is proved in `Op0263.Outer`.

The answer also follows from the corollary after Theorem 2 in K.-S. Kao,
*A note on M₁-spaces*, Pacific J. Math. 108 (1983), p. 125. That result concerns
closed quasi-open maps and assumes outer bases at closed sets. The outer-base
hypothesis follows from T. Mizokami, *On closed subsets of M₁-spaces*,
Topology Appl. 141 (2004), 197–206. Here we give a direct proof for irreducible maps.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Op0263

open PearlTopologyProceedings1

universe u

variable {X Y : Type u} {ι : Type u} {f : X → Y}

/-- The small image consists of the points whose full fiber is inside `U`. -/
def smallImage (f : X → Y) (U : Set X) : Set Y := (f '' Uᶜ)ᶜ

/-- A set is contained in the small image if its preimage lies in the argument. -/
theorem subset_smallImage {A : Set Y} {U : Set X} (h : f ⁻¹' A ⊆ U) : A ⊆ smallImage f U := by
  rintro _ ha ⟨x, hx, rfl⟩
  exact hx (h ha)

/-- For a surjection, passing to the small image can only shrink the image. -/
theorem smallImage_subset_image (hs : Function.Surjective f) (U : Set X) :
    smallImage f U ⊆ f '' U := by
  intro y hy
  obtain ⟨x, rfl⟩ := hs y
  refine ⟨x, ?_, rfl⟩
  by_contra hx
  exact hy ⟨x, hx, rfl⟩

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- Small images of open sets are open under a closed map. -/
theorem isOpen_smallImage (hc : IsClosedMap f) {U : Set X} (hu : IsOpen U) :
    IsOpen (smallImage f U) := (hc _ hu.isClosed_compl).isOpen_compl

/-- This is the use of irreducibility. The small image of a nonempty open set is
nonempty. -/
theorem smallImage_nonempty (hf : IsIrreducibleMap f) {U : Set X} (hu : IsOpen U)
    (hne : U.Nonempty) : (smallImage f U).Nonempty := by
  apply nonempty_compl.mpr
  intro hh
  have he := hf.2.2 Uᶜ hu.isClosed_compl hh
  obtain ⟨x, hx⟩ := hne
  exact (show x ∈ Uᶜ by rw [he]; exact mem_univ _) hx

/-- Every point over the closure of an open set maps into the closure of its
small image. -/
theorem image_closure_subset (hf : IsIrreducibleMap f) {U : Set X} (hu : IsOpen U) :
    f '' closure U ⊆ closure (smallImage f U) := by
  rintro _ ⟨x, hx, rfl⟩
  apply mem_closure_iff.mpr
  intro W hw hxw
  have hne := mem_closure_iff.mp hx _ (hw.preimage hf.1) hxw
  obtain ⟨y, hy⟩ := smallImage_nonempty hf ((hw.preimage hf.1).inter hu) hne
  obtain ⟨z, ⟨hz, _⟩, rfl⟩ := smallImage_subset_image hf.2.1 _ hy
  refine ⟨f z, hz, ?_⟩
  rintro ⟨a, ha, he⟩
  exact hy ⟨a, fun ht => ha ht.2, he⟩

/-- Small images of a closure-preserving open family are closure-preserving. -/
theorem cp_smallImage (hc : IsClosedMap f) (hf : IsIrreducibleMap f)
    {B : ι → Set X} (hcp : IsClosurePreserving B) (ho : ∀ i, IsOpen (B i)) :
    IsClosurePreserving (fun i => smallImage f (B i)) := by
  apply cp_of_subset
  intro J
  have hsub : (⋃ i ∈ J, smallImage f (B i)) ⊆ f '' (⋃ i ∈ J, closure (B i)) := by
    rw [image_iUnion₂]
    exact iUnion₂_mono fun i _ =>
      (smallImage_subset_image hf.2.1 (B i)).trans (image_mono subset_closure)
  refine (closure_minimal hsub (hc _ (closed_subunion hcp J))).trans ?_
  rw [image_iUnion₂]
  exact iUnion₂_mono fun i _ => image_closure_subset hf (ho i)

/-- Pull a discrete family back, take simultaneous outer bases, and push those
back to the range by the small image operation. -/
theorem image_outer_base (h : IsM1Space X) (hc : IsClosedMap f) (hf : IsIrreducibleMap f)
    {D : ι → Set Y} (hd : ∀ i, IsClosed (D i)) (he : IsDiscreteFamily D) :
    ∃ (J : Type u) (G : J → Set Y), IsClosurePreserving G ∧ (∀ j, IsOpen (G j)) ∧
      ∀ i V, IsOpen V → D i ⊆ V → ∃ j, D i ⊆ G j ∧ G j ⊆ V := by
  have hp : IsDiscreteFamily (fun i => f ⁻¹' D i) := by
    intro x
    obtain ⟨U, hu, hx, hd'⟩ := he (f x)
    refine ⟨f ⁻¹' U, hu.preimage hf.1, hx, ?_⟩
    rintro i j ⟨y, hy, hyi⟩ ⟨z, hz, hzj⟩
    exact hd' i j ⟨f y, hy, hyi⟩ ⟨f z, hz, hzj⟩
  obtain ⟨J, B, hcp, ho, hb⟩ := discrete_outer_base h (fun i => (hd i).preimage hf.1) hp
  refine ⟨J, fun j => smallImage f (B j), cp_smallImage hc hf hcp ho,
    fun j => isOpen_smallImage hc (ho j), ?_⟩
  intro i V hv hvd
  obtain ⟨j, hj, hj'⟩ := hb i (f ⁻¹' V) (hv.preimage hf.1) (preimage_mono hvd)
  exact ⟨j, subset_smallImage hj,
    (smallImage_subset_image hf.2.1 _).trans (image_subset_iff.mpr hj')⟩

/-- A regular T₁ closed irreducible image of an M₁-space is M₁. -/
theorem isM1Space_image (h : IsM1Space X) (hr : RegularSpace Y) (ht : T1Space Y)
    (hc : IsClosedMap f) (hf : IsIrreducibleMap f) : IsM1Space Y := by
  obtain ⟨S⟩ := stratification_of_m1 h
  let E := S.exhaustion.map f hf.1 hc hf.2.1
  obtain ⟨I, B, hcp, hb⟩ := h.2.2
  let K (n : ℕ) (i : I n) := f '' closure (B n i)
  have hK (n : ℕ) (J : Set (I n)) : IsClosed (⋃ i ∈ J, K n i) := by
    unfold K
    rw [← image_iUnion₂]
    exact hc _ (closed_subunion (hcp n) J)
  have hD (n : ℕ) : Nonempty (Strata (K n)) :=
    exists_strata E (fun i => hc _ isClosed_closure) (hK n)
  let D (n : ℕ) := Classical.choice (hD n)
  choose J G hcpG hoG hbG using fun n m =>
    image_outer_base h hc hf ((D n).closed m) ((D n).discrete m)
  refine ⟨hr, ht, fun k => J k.unpair.1 k.unpair.2, fun k => G k.unpair.1 k.unpair.2,
    fun k => hcpG _ _, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · intro U hu
    obtain ⟨k, j, rfl⟩ := mem_iUnion.mp hu
    exact hoG _ _ j
  · intro y V hy hv
    obtain ⟨x, rfl⟩ := hf.2.1 y
    have : RegularSpace X := h.1
    obtain ⟨n, i, hi, hsub⟩ := exists_basic hb (hv.preimage hf.1) hy
    obtain ⟨m, P, hp⟩ := (D n).cover (f x)
    have hip : i ∈ P := ((D n).pattern hp i).mp ⟨x, subset_closure hi, rfl⟩
    have hd : (D n).d m P ⊆ V := by
      intro z hz
      exact (image_subset_iff.mpr hsub) (((D n).pattern hz i).mpr hip)
    obtain ⟨j, hj, hj'⟩ := hbG n m P V hv hd
    refine ⟨G n m j, mem_iUnion.mpr ⟨Nat.pair n m, ?_⟩, hj hp, hj'⟩
    change G n m j ∈ range (G (Nat.pair n m).unpair.1 (Nat.pair n m).unpair.2)
    rw [Nat.unpair_pair]
    exact ⟨j, rfl⟩

/-- Positive answer to Pearl's Classic Problem IV, Related Problem (3). -/
theorem proved : PearlClassic4ClosedIrreducibleImageOfM1IsM1 :=
  fun _ _ _ _ _ h hr ht hc hf => isM1Space_image h hr ht hc hf

end TopologyByExample.OpenProblems.Op0263
