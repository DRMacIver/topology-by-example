/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.TowerSupports
public import TopologyByExample.Spaces.TodorcevicPairs.Cylinders
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Bases

/-!
# A compact nonseparable subspace of the Cantor cube on a tower

A support request has a finite positive witness, and either the request fails or one of
finitely many closed conditions holds. This gives compactness. Boundedness of each support
and the presence of singleton supports rule out a countable dense subset.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.TodorcevicPairs.Tower

/-- The positive coordinates of a point of the Cantor cube. -/
def support (x : Index → Bool) : Set Index := {i | x i = true}

/-- The subspace of the cube meeting every request on its support. -/
def carrier : Set (Index → Bool) := {x | Allowed (support x)}

/-- The space of characteristic functions of allowed supports. -/
abbrev Space := ↥carrier

private def request (k n : ℕ) : Set (Index → Bool) :=
  {x | n + 2 ≤ (traces k (support x)).ncard}

private def common (m : ℕ) : Set (Index → Bool) :=
  {x | ∀ i ∈ support x, m ∈ tower i}

private theorem open_request (k n : ℕ) : IsOpen (request k n) := by
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  have hf : (traces k (support x)).Finite := Set.toFinite _
  obtain ⟨F, hF, hfin, he⟩ := hf.exists_subset_finite_image_eq
    (show traces k (support x) ⊆ stamp k '' support x from Subset.rfl)
  let U (i : Index) := {y : Index → Bool | y i = true}
  have ho (i : Index) : IsOpen (U i) :=
    (isOpen_discrete {true}).preimage (continuous_apply (A := fun _ : Index ↦ Bool) i)
  refine ⟨⋂ i ∈ F, U i, fun y hy ↦ ?_, hfin.isOpen_biInter (fun i _ ↦ ho i),
    mem_iInter₂.mpr fun i hi ↦ hF hi⟩
  have hfy : F ⊆ support y := fun i hi ↦ mem_iInter₂.mp hy i hi
  have hle : traces k (support x) ⊆ traces k (support y) := by
    rw [← he]
    exact image_mono hfy
  exact (show n + 2 ≤ _ from hx).trans (ncard_le_ncard hle)

private theorem closed_common (m : ℕ) : IsClosed (common m) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_forall_mem_open.mpr
  intro x hx
  change ¬ ∀ i ∈ support x, m ∈ tower i at hx
  push Not at hx
  obtain ⟨i, hi, hmi⟩ := hx
  exact ⟨{y : Index → Bool | y i = true}, fun _ hy h ↦ hmi (h i hy),
    (isOpen_discrete {true}).preimage (continuous_apply (A := fun _ : Index ↦ Bool) i), hi⟩

/-- The support condition cuts out a closed subspace of the cube. -/
theorem closed : IsClosed carrier := by
  have he : carrier = ⋂ k, ⋂ n, (request k n)ᶜ ∪ ⋃ m ∈ Icc n k, common m := by
    ext x
    simp only [carrier, Allowed, request, common, mem_ofPred_eq, mem_iInter, mem_union,
      mem_compl_iff, mem_iUnion, exists_prop, ← imp_iff_not_or]
  rw [he]
  exact isClosed_iInter fun k ↦ isClosed_iInter fun n ↦
    (open_request k n).isClosed_compl.union
      ((finite_Icc n k).isClosed_biUnion fun m _ ↦ closed_common m)

instance compact : CompactSpace Space := isCompact_iff_compactSpace.mp closed.isCompact

instance zeroDimensional : ZeroDimensionalSpace Space :=
  zeroDimensional_of_cube (IsInducing.subtypeVal (t := carrier))

/-- A point of the cube whose support is exactly the given set. -/
def indicator (S : Set Index) (i : Index) : Bool := by
  classical
  exact decide (i ∈ S)

theorem support_indicator (S : Set Index) : support (indicator S) = S := by
  ext i
  simp [support, indicator]

/-- The point of the compactum with the given allowed support. -/
def point (S : Set Index) (h : Allowed S) : Space :=
  ⟨indicator S, show Allowed (support (indicator S)) from by rwa [support_indicator]⟩

theorem support_point (S : Set Index) (h : Allowed S) : support (point S h).val = S :=
  support_indicator S

/-- A countable family of points omits a common coordinate, an open nonempty test. -/
theorem not_separable : ¬ SeparableSpace Space := by
  intro h
  obtain ⟨D, hd, hD⟩ := h.exists_countable_dense
  choose b hb using fun x : Space ↦ (show Allowed (support x.val) from x.property).bounded
  obtain ⟨i, hi⟩ := exists_forall_lt_of_countable_towerLength (hd.image b)
  let U := {x : Space | x.val i = true}
  have ho : IsOpen U :=
    (isOpen_discrete {true}).preimage
      ((continuous_apply (A := fun _ : Index ↦ Bool) i).comp continuous_subtypeVal)
  have hu : U.Nonempty := by
    refine ⟨point {i} (allowed_singleton i), ?_⟩
    change i ∈ support (point {i} (allowed_singleton i)).val
    rw [support_point]
    exact mem_singleton i
  obtain ⟨x, hx, hx'⟩ := hD.inter_open_nonempty U ho hu
  exact (hb x i hx).asymm (hi _ (mem_image_of_mem b hx'))

end TopologyByExample.TodorcevicPairs.Tower
