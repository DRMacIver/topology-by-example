/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionMeagreStages
import all TopologyByExample.Theorems.ProjectionMeagreStages
import all TopologyByExample.Spaces.RigidDendrite
public import TopologyByExample.Theorems.CompactTests
import all TopologyByExample.Theorems.CompactTests

/-!
# Weak topologies on trees

Give each union the final topology from its compact stages. This preserves
local path connectedness by passage to a quotient. The radial contraction
of the ambient dendrite preserves every stage and hence works in the
final topology too.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology TopologicalSpace Filter
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.WeakTree

open RigidDendriteConstruction

/-- The union of one of the two increasing sequences of subtrees. -/
@[ext] structure Tree (full : Bool) where
  /-- The underlying point in the compact dendrite. -/
  val : RigidDendrite
  /-- A stage containing this point. -/
  mem : ∃ n, val ∈ stage full n

variable {b : Bool}

theorem injective : Function.Injective (Tree.val (full := b)) := fun _ _ ↦ Tree.ext

/-- Inclusion of stage `n`. -/
def inc (b : Bool) (n : ℕ) (x : stage b n) : Tree b := ⟨x.val, n, x.property⟩

/-- Assemble the stages by identifying their common points. -/
def q (b : Bool) (p : Σ n, stage b n) : Tree b := inc b p.1 p.2

instance (b : Bool) : TopologicalSpace (Tree b) := .coinduced (q b) inferInstance

theorem quotient (b : Bool) : IsQuotientMap (q b) := by
  refine ⟨⟨rfl⟩, fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := x.mem
  exact ⟨⟨n, x.val, hn⟩, rfl⟩

theorem continuous_iff {Y : Type*} [TopologicalSpace Y] {f : Tree b → Y} :
    Continuous f ↔ ∀ n, Continuous (f ∘ inc b n) := by
  rw [(quotient b).continuous_iff, continuous_sigma_iff]
  rfl

theorem open_iff {U : Set (Tree b)} : IsOpen U ↔ ∀ n, IsOpen (inc b n ⁻¹' U) := by
  change IsOpen (q b ⁻¹' U) ↔ _
  rw [isOpen_sigma_iff]
  rfl

theorem closed_iff {U : Set (Tree b)} : IsClosed U ↔ ∀ n, IsClosed (inc b n ⁻¹' U) := by
  simp only [← isOpen_compl_iff, open_iff, preimage_compl]

theorem continuous_inc (b : Bool) (n : ℕ) : Continuous (inc b n) :=
  continuous_def.mpr fun _ h ↦ (open_iff.mp h) n

theorem continuous_val : Continuous (Tree.val (full := b)) :=
  continuous_iff.mpr fun _ ↦ continuous_subtypeVal

instance (b : Bool) : T2Space (Tree b) := T2Space.of_injective_continuous injective continuous_val

instance (b : Bool) : LocallyPathConnectedSpace (Tree b) := by
  have : ∀ n, LocallyPathConnectedSpace (stage b n) := locallyPathConnected_stage b
  exact (quotient b).locallyPathConnectedSpace

/-- The image of stage `n` in the union. -/
def piece (b : Bool) (n : ℕ) : Set (Tree b) := Tree.val ⁻¹' stage b n

theorem range_inc (b : Bool) (n : ℕ) : range (inc b n) = piece b n :=
  Set.ext fun x ↦ ⟨by rintro ⟨p, rfl⟩; exact p.property, fun hx ↦ ⟨⟨x.val, hx⟩, rfl⟩⟩

theorem piece_mono (b : Bool) : Monotone (piece b) :=
  fun _ _ h ↦ preimage_mono (stage_mono b h)

theorem compact_piece (b : Bool) (n : ℕ) : IsCompact (piece b n) := by
  have := compact_stage b n
  rw [← range_inc]
  exact isCompact_range (continuous_inc b n)

theorem cover (b : Bool) : (⋃ n, piece b n) = univ :=
  eq_univ_of_forall fun x ↦ mem_iUnion.mpr x.mem

private theorem tests (U : Set (Tree b))
    (h : ∀ n, IsClosed ((Subtype.val : piece b n → _) ⁻¹' U)) : IsClosed U := by
  apply closed_iff.mpr
  intro n
  let f : stage b n → piece b n := fun x ↦ ⟨inc b n x, x.property⟩
  have hf : Continuous f := (continuous_inc b n).subtype_mk _
  exact (h n).preimage hf

theorem kOmega (b : Bool) : CompactTests.KOmega true (Tree b) :=
  ⟨piece b, piece_mono b, compact_piece b, fun _ _ ↦ inferInstance, cover b, tests⟩

theorem bounded {A : Set (Tree b)} (ha : IsCompact A) : ∃ n, A ⊆ piece b n :=
  CompactTests.cofinal_of_tests (piece_mono b) (cover b) tests A ha

theorem pieceEmbedding (b : Bool) (n : ℕ) :
    IsClosedEmbedding (fun x : piece b n ↦ x.val.val) := by
  have := isCompact_iff_compactSpace.mp (compact_piece b n)
  exact (continuous_val.comp continuous_subtypeVal).isClosedEmbedding
    (injective.comp Subtype.val_injective)

/-- Maps carried by one stage need only be checked in the ambient dendrite. -/
theorem continuous_of_piece {A : Type*} [TopologicalSpace A] {f : A → Tree b}
    (n : ℕ) (hm : ∀ x, f x ∈ piece b n) (hf : Continuous (Tree.val ∘ f)) : Continuous f := by
  let g : A → piece b n := fun x ↦ ⟨f x, hm x⟩
  have hg : Continuous g := (pieceEmbedding b n).isEmbedding.continuous_iff.mpr hf
  exact continuous_subtypeVal.comp hg

/-- The original root is the endpoint of the spine. -/
def root (b : Bool) : Tree b := ⟨rootPt, 0, spine_sub b 0 (initial_root 0)⟩

/-- Include a point on a finite edge. -/
def finitePoint (b : Bool) (x : RigidDendrite) {n : ℕ} (hx : x ∈ initial n) : Tree b :=
  ⟨x, (initial_sub b n).imp fun _ h ↦ h hx⟩

/-- A finite truncation of any point, taken in the weak topology. -/
def cut (b : Bool) (n : ℕ) (x : RigidDendrite) : Tree b :=
  finitePoint b _ (trunc_mem n x)

theorem continuous_cut (b : Bool) (n : ℕ) : Continuous (cut b n) := by
  obtain ⟨m, hm⟩ := initial_sub b n
  exact continuous_of_piece m (fun x ↦ hm (trunc_mem n x)) (continuous_trunc _)

private def radial (t : I) (x : Tree b) : Tree b :=
  ⟨geodesic ((t : ℝ) * totalLen x.val) x.val, x.mem.imp fun _ h ↦ stage_geodesic h _⟩

private theorem continuous_radial :
    Continuous (fun p : I × Tree b ↦ radial p.1 p.2) := by
  have hv : Continuous (fun p : I × Tree b ↦ (radial p.1 p.2).val) :=
    continuous_geodesic.comp (((continuous_subtypeVal.comp continuous_fst).mul
      (continuous_totalLen.comp (continuous_val.comp continuous_snd))).prodMk
        (continuous_val.comp continuous_snd))
  have ht (x : Tree b) : Continuous (fun t ↦ radial t x) := by
    obtain ⟨n, hn⟩ := x.mem
    exact continuous_of_piece n (fun _ ↦ stage_geodesic hn _)
      (hv.comp (continuous_id.prodMk continuous_const))
  let f : Tree b → C(I, Tree b) := fun x ↦ ⟨_, ht x⟩
  have hf : Continuous f := by
    apply continuous_iff.mpr
    intro n
    apply ContinuousMap.continuous_of_continuous_uncurry
    exact continuous_of_piece n (fun p ↦ stage_geodesic p.1.property _)
      (hv.comp (continuous_snd.prodMk ((continuous_inc b n).comp continuous_fst)))
  exact (ContinuousMap.continuous_uncurry_of_continuous (ContinuousMap.mk f hf)).comp
    continuous_swap

/-- The contraction along root paths, stationary at the root. -/
def contraction (b : Bool) : Tag.Contraction (root b) where
  toFun p := radial p.1 p.2
  continuous_toFun := continuous_radial
  map_zero_left x := Tree.ext (by
    change geodesic ((0 : I) * totalLen x.val) x.val = rootPt
    rw [Icc.coe_zero, zero_mul, geodesic_zero])
  map_one_left x := Tree.ext (by
    change geodesic ((1 : I) * totalLen x.val) x.val = x.val
    rw [Icc.coe_one, one_mul, geodesic_totalLen])
  prop' t x hx := by
    change x = root b at hx
    subst x
    apply Tree.ext
    apply ext_coord
    intro e
    change coord (geodesic (t * totalLen rootPt) rootPt) e = coord rootPt e
    exact le_antisymm (coord_geodesic_le _ _ e) (coord_nonneg _ _)

instance (b : Bool) : ContractibleSpace (Tree b) :=
  (contractible_iff_id_nullhomotopic _).mpr ⟨root b, ⟨(contraction b).toHomotopy.symm⟩⟩

end TopologyByExample.IndependentProjection.WeakTree
