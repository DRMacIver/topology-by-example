/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.SpecialFunctions.Complex.Arg
import Mathlib.Topology.Order.IntermediateValue
import TopologyByExample.Spaces.CofiniteAndFilter.Bundle04
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle06
import TopologyByExample.Spaces.General.Bundle01
public import TopologyByExample.Spaces.General.Bundle09
public import TopologyByExample.Spaces.General.Bundle23
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle07
public import TopologyByExample.Spaces.Polish.Bundle05
public import TopologyByExample.Spaces.Polish.Bundle06
public import TopologyByExample.Spaces.Polish.Bundle11
public import TopologyByExample.Spaces.SetTheoretic.Bundle05
public import TopologyByExample.Spaces.SetTheoretic.Bundle06
public import TopologyByExample.Spaces.SetTheoretic.Bundle07
public import TopologyByExample.Spaces.SetTheoretic.Bundle08
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Compactness.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle02
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Compactness.Bundle05
public import TopologyByExample.Theorems.Connectedness.Bundle06
public import TopologyByExample.Theorems.Connectedness.Bundle07
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.General.Bundle19
public import TopologyByExample.Theorems.MetricAndDimension.Bundle05
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle02
import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.Separation.Bundle01

/-!
# `TopologyByExample.Spaces.Polish.Bundle13`

Consolidated from 12 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.DeletedCorkscrewBernsteinSpace
section _Consolidated_001

/-!
# The complete Bernstein space over the deleted Tychonoff corkscrew

Applying `CompleteBernsteinSpace` to `DeletedTychonoffCorkscrew.Space` yields a ZFC example of a
regular, functionally Hausdorff, countably metacompact, connected, locally connected, totally path
disconnected space that is not completely regular.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The complete Bernstein space over the deleted Tychonoff corkscrew. -/
abbrev DeletedCorkscrewBernsteinSpace : Type :=
  CompleteBernsteinSpace DeletedTychonoffCorkscrew.Space

namespace DeletedCorkscrewBernsteinSpace

/-- `DeletedCorkscrewBernsteinSpace` is nonempty. -/
theorem nonempty : Nonempty DeletedCorkscrewBernsteinSpace := inferInstance

/-- `DeletedCorkscrewBernsteinSpace` is nontrivial. -/
theorem nontrivial : Nontrivial DeletedCorkscrewBernsteinSpace := inferInstance

/-- `DeletedCorkscrewBernsteinSpace` is regular. -/
theorem regularSpace : RegularSpace DeletedCorkscrewBernsteinSpace := by
  let _ : TotallySeparatedSpace DeletedTychonoffCorkscrew.Space :=
    DeletedTychonoffCorkscrew.totallySeparatedSpace
  exact inferInstance

/-- `DeletedCorkscrewBernsteinSpace` is functionally Hausdorff. -/
theorem functionallyHausdorffSpace :
    FunctionallyHausdorffSpace DeletedCorkscrewBernsteinSpace := by
  let _ : TotallySeparatedSpace DeletedTychonoffCorkscrew.Space :=
    DeletedTychonoffCorkscrew.totallySeparatedSpace
  exact inferInstance

/-- `DeletedCorkscrewBernsteinSpace` is not completely regular. -/
theorem not_completelyRegularSpace :
    ¬CompletelyRegularSpace DeletedCorkscrewBernsteinSpace :=
  CompleteBernsteinSpace.not_completelyRegularSpace_of_not
    DeletedTychonoffCorkscrew.not_completelyRegularSpace

/-- `DeletedCorkscrewBernsteinSpace` is countably metacompact. -/
theorem countablyMetacompactSpace :
    CountablyMetacompactSpace DeletedCorkscrewBernsteinSpace := by
  let _ : CountablyMetacompactSpace DeletedTychonoffCorkscrew.Space :=
    DeletedTychonoffCorkscrew.countablyMetacompactSpace
  exact inferInstance

/-- `DeletedCorkscrewBernsteinSpace` is connected. -/
theorem connectedSpace : ConnectedSpace DeletedCorkscrewBernsteinSpace := inferInstance

/-- `DeletedCorkscrewBernsteinSpace` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace DeletedCorkscrewBernsteinSpace := inferInstance

/-- `DeletedCorkscrewBernsteinSpace` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace DeletedCorkscrewBernsteinSpace :=
  inferInstance

/-- `DeletedCorkscrewBernsteinSpace` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace :
    TotallyPathDisconnectedSpace DeletedCorkscrewBernsteinSpace := by
  let _ : TotallySeparatedSpace DeletedTychonoffCorkscrew.Space :=
    DeletedTychonoffCorkscrew.totallySeparatedSpace
  exact inferInstance

/-- `DeletedCorkscrewBernsteinSpace` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace DeletedCorkscrewBernsteinSpace := by
  let _ : TotallySeparatedSpace DeletedTychonoffCorkscrew.Space :=
    DeletedTychonoffCorkscrew.totallySeparatedSpace
  exact CompleteBernsteinSpace.not_stronglyConnectedSpace

/-- `DeletedCorkscrewBernsteinSpace` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace DeletedCorkscrewBernsteinSpace :=
  CompleteBernsteinSpace.not_biconnectedSpace

end DeletedCorkscrewBernsteinSpace

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.HewittBernsteinTPD
section _Consolidated_002

/-!
# Hewitt's condensed Bernstein totally path-disconnected corkscrew

We apply Hewitt's condensation construction to the Bernstein totally path-disconnected corkscrew
`TopologyByExample.BernsteinTPDCorkscrew.Space`. Each copy in a continuum-indexed family of
corkscrews has its two ideal ends attached to an ordered pair of ordinary points via an attachment
map `attach : ℝ → Point × Point`, and the space of ordinary points carries the final topology for
the resulting corkscrew maps.

When `attach` is a bijection `pairs : ℝ ≃ Point × Point`, the resulting space
`TopologyByExample.HewittBernsteinTPD.Space` is regular, Hausdorff, strongly connected, locally
connected, totally path disconnected, and countably metacompact.

We factor the topology, regularity, local connectedness, closed band embeddings, countable
metacompactness (both of the full space and of the complement of a chosen interior point `basePt`),
and total path disconnectedness over an arbitrary attachment map `attach` so that the K-modified
and split-origin variants can reuse the construction directly.

This file was written by Gemini (Google's AI model), adapting the condensation framework of
`HewittCondensedCorkscrew`, `HewittCondensedBernsteinNiemytzki`, and `HewittCondensedLongPlank`,
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample.HewittBernsteinTPD

open DoubleJones
open BernsteinTPDCorkscrew (Level toPlane axis ofCarrier gluing slot_of_pos_snd)

/-- Ordinary points in the continuum-indexed family of Bernstein TPD corkscrews. -/
@[ext]
structure Point where
  /-- Index of the corkscrew containing the point before attachment. -/
  index : ℝ
  /-- Normalized level in the corkscrew. -/
  level : ℤ
  /-- Level-space coordinate. -/
  coord : Level

/-- The underlying set of ordinary points has the cardinality of the continuum. -/
theorem cardinal_point : #Point = 𝔠 := by
  let e : Point ≃ ℝ × ℤ × Level :=
    ⟨fun x ↦ (x.index, x.level, x.coord), fun x ↦ ⟨x.1, x.2.1, x.2.2⟩,
      fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_prod, Cardinal.mk_prod, Cardinal.mk_real, Cardinal.mk_int,
    BernsteinTPDCorkscrew.cardinal_level]
  simp only [Cardinal.lift_uzero]
  rw [Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
      Cardinal.aleph0_ne_zero,
    Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]

/-- The ordinary representative of a point in its own Bernstein TPD corkscrew. -/
def ordinary (x : Point) : BernsteinTPDCorkscrew.Space :=
  .point x.level x.coord

/-- Ordinary points equipped with the Hewitt condensation topology for an attachment map. -/
@[ext]
structure Condensed (attach : ℝ → Point × Point) where
  /-- The underlying ordinary point. -/
  toPoint : Point

/-! ### Chosen interior basepoint in `BernsteinPlane.carrier ∩ {y > 1}` -/

/-- There exists a plane point in `BernsteinPlane.carrier` with second coordinate strictly above
`1`. -/
theorem exists_basePlane :
    ∃ q : ℝ × ℝ, 1 < q.2 ∧ q ∈ BernsteinPlane.carrier :=
  BernsteinPlane.dense_carrier.inter_open_nonempty {q : ℝ × ℝ | 1 < q.2}
    (isOpen_lt continuous_const continuous_snd) ⟨(0, 2), by norm_num⟩

/-- A fixed plane point in `BernsteinPlane.carrier` with second coordinate strictly above `1`. -/
def basePlane : ℝ × ℝ := exists_basePlane.choose

/-- `basePlane` has second coordinate strictly greater than `1`. -/
theorem one_lt_basePlane_snd : 1 < basePlane.2 := exists_basePlane.choose_spec.1

/-- `basePlane` lies in `BernsteinPlane.carrier`. -/
theorem basePlane_mem_carrier : basePlane ∈ BernsteinPlane.carrier :=
  exists_basePlane.choose_spec.2

/-- The chosen interior point of `Level` over `basePlane`. -/
def baseLevel : Level :=
  ofCarrier (by linarith [one_lt_basePlane_snd]) basePlane_mem_carrier

@[simp]
theorem toPlane_baseLevel : toPlane baseLevel = basePlane :=
  BernsteinTPDCorkscrew.toPlane_ofCarrier _ _

/-- The chosen interior ordinary point `(0, 0, baseLevel)` in level `0` of copy `0`. -/
def basePt : Point := ⟨0, 0, baseLevel⟩

section Generic

variable {attach : ℝ → Point × Point}

/-- The map from the `i`-th Bernstein TPD corkscrew into `Condensed attach`, attaching its two
ends to `attach i`. -/
def copy (attach : ℝ → Point × Point) (i : ℝ) :
    BernsteinTPDCorkscrew.Space → Condensed attach
  | .neg => ⟨(attach i).2⟩
  | .pos => ⟨(attach i).1⟩
  | .point k y => ⟨⟨i, k, y⟩⟩

@[simp]
theorem copy_ordinary (x : Condensed attach) :
    copy attach x.toPoint.index (ordinary x.toPoint) = x := rfl

instance : TopologicalSpace (Condensed attach) where
  IsOpen s := ∀ i, IsOpen (copy attach i ⁻¹' s)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ h k i := (h i).inter (k i)
  isOpen_sUnion S h i := by rw [preimage_sUnion]; exact isOpen_biUnion fun s hs ↦ h s hs i

instance : Nonempty (Condensed attach) := ⟨⟨⟨0, 0, axis 0⟩⟩⟩

instance : Nontrivial (Condensed attach) :=
  ⟨⟨⟨⟨0, 0, axis 0⟩⟩, ⟨⟨0, 1, axis 0⟩⟩,
    fun h ↦ (by norm_num : (0 : ℤ) ≠ 1) (congrArg (fun x ↦ x.toPoint.level) h)⟩⟩

/-- Open sets are determined by their preimages on the individual corkscrews. -/
theorem isOpen_iff {s : Set (Condensed attach)} :
    IsOpen s ↔ ∀ i, IsOpen (copy attach i ⁻¹' s) := Iff.rfl

/-- Closed sets are determined by their preimages on the individual corkscrews. -/
theorem isClosed_iff {s : Set (Condensed attach)} :
    IsClosed s ↔ ∀ i, IsClosed (copy attach i ⁻¹' s) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

/-- Each corkscrew maps continuously into the condensed space. -/
theorem continuous_copy (i : ℝ) : Continuous (copy attach i) :=
  continuous_def.mpr fun _ hs ↦ isOpen_iff.mp hs i

/-- Every singleton has finite preimage in each corkscrew, so the condensed space is T₁. -/
instance : T1Space (Condensed attach) := by
  constructor
  intro x
  apply isClosed_iff.mpr
  intro i
  apply Set.Finite.isClosed
  apply (show ({ordinary x.toPoint, DoubleJones.Space.neg, .pos} :
      Set BernsteinTPDCorkscrew.Space).Finite by simp).subset
  rintro (_ | _ | ⟨k, y⟩) h
  · simp
  · simp
  · change Condensed.mk ⟨i, k, y⟩ = x at h
    exact Or.inl (congrArg (fun z : Condensed attach ↦ ordinary z.toPoint) h)

/-! ### Neighbourhood growth and regularity -/

/-- One of the two ideal ends of the Bernstein TPD corkscrew before attachment. -/
def tip : Bool → BernsteinTPDCorkscrew.Space
  | false => .neg
  | true => .pos

private theorem tip_injective : Function.Injective tip := by
  rintro (_ | _) (_ | _) h <;> first | rfl | cases h

/-- The ordinary point to which the indicated end of the `i`-th corkscrew is attached. -/
def anchor (attach : ℝ → Point × Point) (i : ℝ) (b : Bool) : Condensed attach :=
  copy attach i (tip b)

/-- Ordinary points reached by starting with a seed in each corkscrew and successively adding
specified end neighbourhoods of every attached corkscrew. -/
inductive Reached (attach : ℝ → Point × Point)
    (S : ℝ → Set BernsteinTPDCorkscrew.Space)
    (T : ℝ → Bool → Set BernsteinTPDCorkscrew.Space) : Condensed attach → Prop
  | seed (x : Condensed attach) (hx : ordinary x.toPoint ∈ S x.toPoint.index) :
      Reached attach S T x
  | child (x : Condensed attach) (b : Bool)
      (hp : Reached attach S T (anchor attach x.toPoint.index b))
      (ht : ordinary x.toPoint ∈ T x.toPoint.index b) :
      Reached attach S T x

/-- The set of points reached after finitely many attachment steps. -/
def grow (attach : ℝ → Point × Point)
    (S : ℝ → Set BernsteinTPDCorkscrew.Space)
    (T : ℝ → Bool → Set BernsteinTPDCorkscrew.Space) : Set (Condensed attach) :=
  {x | Reached attach S T x}

variable {S S' : ℝ → Set BernsteinTPDCorkscrew.Space}
variable {T T' : ℝ → Bool → Set BernsteinTPDCorkscrew.Space}

/-- A set containing the seeds and closed under the attachment steps contains all reached
points. -/
theorem grow_subset {U : Set (Condensed attach)}
    (hs : ∀ x : Condensed attach, ordinary x.toPoint ∈ S x.toPoint.index → x ∈ U)
    (ht : ∀ (x : Condensed attach) (b : Bool), anchor attach x.toPoint.index b ∈ U →
      ordinary x.toPoint ∈ T x.toPoint.index b → x ∈ U) :
    grow attach S T ⊆ U := by
  intro x hx
  change Reached attach S T x at hx
  induction hx with
  | seed x h => exact hs x h
  | child x b _ h ih => exact ht x b ih h

/-- Increasing the seeds or attachment neighbourhoods enlarges `grow`. -/
theorem grow_mono (hs : ∀ i, S i ⊆ S' i) (ht : ∀ i b, T i b ⊆ T' i b) :
    grow attach S T ⊆ grow attach S' T' :=
  grow_subset (fun x h ↦ .seed x (hs _ h)) (fun x b h h' ↦ .child x b h (ht _ _ h'))

/-- On a single corkscrew, the preimage of `grow` consists of its seed and the neighbourhoods of
those ends whose attached points are reached. -/
theorem preimage_grow (hs : ∀ i b, tip b ∉ S i)
    (ht : ∀ i b c, tip c ∈ T i b ↔ c = b) (i : ℝ) :
    copy attach i ⁻¹' grow attach S T =
      S i ∪ ⋃ b, ⋃ (_ : anchor attach i b ∈ grow attach S T), T i b := by
  have htip (b : Bool) : tip b ∈ copy attach i ⁻¹' grow attach S T ↔
      tip b ∈ S i ∪ ⋃ c, ⋃ (_ : anchor attach i c ∈ grow attach S T), T i c := by
    constructor
    · intro h
      exact Or.inr (mem_iUnion₂.mpr ⟨b, h, (ht i b b).mpr rfl⟩)
    · rintro (h | h)
      · exact (hs i b h).elim
      · obtain ⟨c, hc, hbc⟩ := mem_iUnion₂.mp h
        exact (ht i c b).mp hbc ▸ hc
  ext t
  cases t with
  | neg => exact htip false
  | pos => exact htip true
  | point k y =>
    constructor
    · intro hx
      cases (show Reached attach S T ⟨⟨i, k, y⟩⟩ from hx) with
      | seed _ h => exact Or.inl h
      | child _ b h ht => exact Or.inr (mem_iUnion₂.mpr ⟨b, h, ht⟩)
    · rintro (h | h)
      · exact Reached.seed _ h
      · obtain ⟨b, hb, ht⟩ := mem_iUnion₂.mp h
        exact Reached.child _ b hb ht

/-- Open seeds and open end neighbourhoods produce an open set in `Condensed attach`. -/
theorem isOpen_grow (hs : ∀ i b, tip b ∉ S i) (ht : ∀ i b c, tip c ∈ T i b ↔ c = b)
    (ho : ∀ i, IsOpen (S i)) (hTo : ∀ i b, IsOpen (T i b)) : IsOpen (grow attach S T) := by
  apply isOpen_iff.mpr
  intro i
  rw [preimage_grow hs ht]
  exact (ho i).union (isOpen_iUnion fun b ↦ isOpen_iUnion fun _ ↦ hTo i b)

/-- Closed seeds and closed end neighbourhoods produce a closed set in `Condensed attach`. -/
theorem isClosed_grow (hs : ∀ i b, tip b ∉ S i) (ht : ∀ i b c, tip c ∈ T i b ↔ c = b)
    (hc : ∀ i, IsClosed (S i)) (hTc : ∀ i b, IsClosed (T i b)) : IsClosed (grow attach S T) := by
  apply isClosed_iff.mpr
  intro i
  rw [preimage_grow hs ht]
  exact (hc i).union (isClosed_iUnion_of_finite fun b ↦
    isClosed_iUnion_of_finite fun _ ↦ hTc i b)

/-- Every condensed Bernstein TPD corkscrew is regular. -/
instance : RegularSpace (Condensed attach) := by
  classical
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x W hW
  obtain ⟨U, hUW, hu, hx⟩ := mem_nhds_iff.mp hW
  let P := copy attach x.toPoint.index ⁻¹' U \ {tip false, tip true}
  have hP : IsOpen P := ((isOpen_iff.mp hu) _).sdiff
    (show ({tip false, tip true} : Set _).Finite by simp).isClosed
  have hxP : ordinary x.toPoint ∈ P := ⟨hx, by simp [ordinary, tip]⟩
  obtain ⟨V, ⟨hxV, hv⟩, hVP⟩ := (hasBasis_opens_closure _).mem_iff.mp (hP.mem_nhds hxP)
  let S (i : ℝ) := if i = x.toPoint.index then V else ∅
  let C (i : ℝ) := closure (S i)
  have hs i : IsOpen (S i) := by dsimp [S]; split <;> simp [hv]
  have hC i : C i ⊆ copy attach i ⁻¹' U \ {tip false, tip true} := by
    by_cases hi : i = x.toPoint.index
    · subst i; simpa [C, S] using hVP
    · simp [C, S, hi]
  let bound (i : ℝ) (b : Bool) := {tip (!b)}ᶜ ∩
    (if anchor attach i b ∈ U then copy attach i ⁻¹' U else univ)
  have hbound i b : bound i b ∈ 𝓝 (tip b) := by
    have hd : tip b ≠ tip (!b) := fun h ↦ by cases b <;> cases tip_injective h
    refine inter_mem (isOpen_compl_singleton.mem_nhds hd) ?_
    by_cases hb : anchor attach i b ∈ U
    · simpa [hb] using ((isOpen_iff.mp hu) i).mem_nhds hb
    · simp [hb]
  choose T hT hTb using fun i b ↦ (hasBasis_opens_closure _).mem_iff.mp (hbound i b)
  have htc (i : ℝ) (b c : Bool) : tip c ∈ closure (T i b) ↔ c = b := by
    constructor
    · intro h
      have hne := (hTb i b h).1
      cases b <;> cases c <;> first | rfl | exact (hne rfl).elim
    · rintro rfl
      exact subset_closure (hT i c).1
  have hto i b c : tip c ∈ T i b ↔ c = b :=
    ⟨fun h ↦ (htc i b c).mp (subset_closure h), fun h ↦ h ▸ (hT i b).1⟩
  have htip i b : tip b ∉ C i := fun h ↦ (hC i h).2 (by cases b <;> simp)
  have hcl : IsClosed (grow attach C (fun i b ↦ closure (T i b))) :=
    isClosed_grow htip htc (fun _ ↦ isClosed_closure) (fun _ _ ↦ isClosed_closure)
  have hop : IsOpen (grow attach S T) :=
    isOpen_grow (fun i b h ↦ htip i b (subset_closure h)) hto hs (fun i b ↦ (hT i b).2)
  have hxin : x ∈ grow attach S T := Reached.seed _ (by simpa [S] using hxV)
  refine ⟨_, mem_of_superset (hop.mem_nhds hxin)
    (grow_mono (fun _ ↦ subset_closure) (fun _ _ ↦ subset_closure)), hcl, ?_⟩
  apply Subset.trans _ hUW
  apply grow_subset (fun y h ↦ (hC y.toPoint.index h).1)
  intro y b hb hy
  simpa only [hb, ↓reduceIte, mem_preimage, copy_ordinary] using (hTb y.toPoint.index b hy).2

/-! ### Local connectedness -/

/-- Every condensed Bernstein TPD corkscrew is locally connected, since each corkscrew copy is
locally connected and the topology is final for the copy maps. -/
instance : LocallyConnectedSpace (Condensed attach) := by
  have : LocallyConnectedSpace BernsteinTPDCorkscrew.Space :=
    BernsteinTPDCorkscrew.locallyConnectedSpace
  apply locallyConnectedSpace_iff_connectedComponentIn_open.mpr
  intro U hU x _
  apply isOpen_iff.mpr
  intro i
  rw [(continuous_copy i).continuousOn.preimage_connectedComponentIn x]
  exact isOpen_biUnion fun _ _ ↦ (hU.preimage (continuous_copy i)).connectedComponentIn

/-! ### Closed embeddings, bands, and countable metacompactness -/

/-- Each corkscrew map is closed. -/
theorem isClosedMap_copy (i : ℝ) : IsClosedMap (copy attach i) := by
  classical
  intro C hC
  apply isClosed_iff.mpr
  intro j
  let E := copy attach j ⁻¹' (copy attach i '' C)
  let B := if j = i then C else ∅
  have hBE : B ⊆ E := by
    by_cases h : j = i
    · subst j
      change (if i = i then C else ∅) ⊆ copy attach i ⁻¹' (copy attach i '' C)
      simp only [↓reduceIte]
      exact fun _ hx ↦ mem_image_of_mem (copy attach i) hx
    · simp [B, h]
  have hb : IsClosed B := by dsimp [B]; split <;> simp [hC]
  have hf : (E \ B).Finite := by
    apply (show ({DoubleJones.Space.neg, .pos,
        ordinary (copy attach i .neg).toPoint,
        ordinary (copy attach i .pos).toPoint} :
        Set BernsteinTPDCorkscrew.Space).Finite by simp).subset
    rintro (_ | _ | ⟨k, y⟩) hx
    · simp
    · simp
    · obtain ⟨u, hu, he⟩ := hx.1
      cases u with
      | neg =>
        exact Or.inr (Or.inr (Or.inl
          (congrArg (fun z : Condensed attach ↦ ordinary z.toPoint) he).symm))
      | pos =>
        exact Or.inr (Or.inr (Or.inr
          (congrArg (fun z : Condensed attach ↦ ordinary z.toPoint) he).symm))
      | point l z =>
        change Condensed.mk ⟨i, l, z⟩ = Condensed.mk ⟨j, k, y⟩ at he
        cases he
        exact (hx.2 (by simpa [B] using hu)).elim
  change IsClosed E
  simpa only [union_sdiff_cancel hBE] using hb.union hf.isClosed

/-- Each level of a corkscrew embeds as a closed copy of `Level`. -/
theorem closedEmbedding_chart (i : ℝ) (n : ℤ) :
    IsClosedEmbedding (copy attach i ∘ gluing.chart n) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
    ((continuous_copy i).comp (gluing.continuous_chart n)) _
    ((isClosedMap_copy i).comp (gluing.closedEmbedding_chart n).isClosedMap)
  exact fun _ _ h ↦ congrArg (fun x : Condensed attach ↦ x.toPoint.coord) h

/-- The disjoint union of level `n` across all corkscrews. -/
def bandMap (attach : ℝ → Point × Point) (n : ℤ)
    (x : Σ _ : ℝ, Level) : Condensed attach :=
  copy attach x.1 (gluing.chart n x.2)

/-- Each band is a closed embedded copy of the topological disjoint sum `Σ _ : ℝ, Level`. -/
theorem closedEmbedding_bandMap (n : ℤ) : IsClosedEmbedding (bandMap attach n) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_sigma fun i ↦ (closedEmbedding_chart i n).continuous)
  · rintro ⟨i, y⟩ ⟨j, z⟩ h
    exact Sigma.ext (congrArg (fun x : Condensed attach ↦ x.toPoint.index) h)
      (heq_of_eq (congrArg (fun x : Condensed attach ↦ x.toPoint.coord) h))
  · intro C hC
    apply isClosed_iff.mpr
    intro i
    let B := gluing.chart n '' ((@Sigma.mk ℝ (fun _ ↦ Level) i) ⁻¹' C)
    let F := copy attach i ⁻¹' (bandMap attach n '' C)
    have hb : IsClosed B := (gluing.closedEmbedding_chart n).isClosedMap _
      (hC.preimage continuous_sigmaMk)
    have hbf : B ⊆ F := by
      rintro _ ⟨y, hy, rfl⟩
      exact ⟨⟨i, y⟩, hy, rfl⟩
    have hf : (F \ B).Finite := by
      apply (show ({DoubleJones.Space.neg, .pos} :
          Set BernsteinTPDCorkscrew.Space).Finite by simp).subset
      rintro (_ | _ | ⟨k, y⟩) hx
      · simp
      · simp
      · obtain ⟨⟨j, z⟩, hz, he⟩ := hx.1
        change Condensed.mk ⟨j, gluing.slot n z, z⟩ = Condensed.mk ⟨i, k, y⟩ at he
        cases he
        exact (hx.2 ⟨_, hz, rfl⟩).elim
    change IsClosed F
    simpa only [union_sdiff_cancel hbf] using hb.union hf.isClosed

/-- The integer bands cover the condensed space. -/
theorem iUnion_band : ⋃ n, range (bandMap attach n) = univ := by
  apply eq_univ_of_forall
  intro x
  obtain ⟨t, ht⟩ := gluing.surjective_quotient (ordinary x.toPoint)
  cases t with
  | neg => contradiction
  | pos => contradiction
  | layer n y =>
    exact mem_iUnion.mpr ⟨n, ⟨x.toPoint.index, y⟩, congrArg (copy attach x.toPoint.index) ht⟩

/-- Every condensed Bernstein TPD corkscrew is countably metacompact. -/
theorem countablyMetacompactSpace_condensed : CountablyMetacompactSpace (Condensed attach) := by
  let e := Equiv.intEquivNat.symm
  refine countablyMetacompactSpace_of_countable_closed_cover
    (fun k ↦ range (bandMap attach (e k)))
    (fun k ↦ (closedEmbedding_bandMap _).isClosed_range) ?_ (fun k ↦ ?_)
  · exact (e.surjective.iUnion_comp (g := fun n ↦ range (bandMap attach n))).trans iUnion_band
  · exact (Homeomorph.countablyMetacompactSpace_iff
      (closedEmbedding_bandMap _).isEmbedding.toHomeomorph).mp
        (countablyMetacompactSpace_sigma fun _ ↦
          BernsteinTPDCorkscrew.countablyMetacompactSpace_level)

/-- Removing the single interior point `basePt` preserves countable metacompactness. -/
theorem countablyMetacompactSpace_compl_basePt :
    CountablyMetacompactSpace {x : Condensed attach // x ≠ ⟨basePt⟩} := by
  let X' := {x : Condensed attach // x ≠ ⟨basePt⟩}
  let ι := {n : ℤ // n ≠ 0} ⊕ Unit ⊕ ℕ
  let _ : Countable ι := inferInstance
  have hslot_base (n : ℤ) : gluing.slot n baseLevel = n :=
    slot_of_pos_snd n (by rw [toPlane_baseLevel]; linarith [one_lt_basePlane_snd])
  let piece : ι → Set X'
    | .inl n => Subtype.val ⁻¹' range (bandMap attach n.val)
    | .inr (.inl ()) =>
        Subtype.val ⁻¹' (bandMap attach 0 '' {z : Σ _ : ℝ, Level | z.1 ≠ 0})
    | .inr (.inr k) =>
        Subtype.val ⁻¹' ((copy attach 0 ∘ gluing.chart 0) ''
          {p : Level | 1 / ((k : ℝ) + 1) ≤ dist (toPlane p) basePlane})
  have hpiece_closed : ∀ j : ι, IsClosed (piece j) := by
    rintro (n | ⟨⟩ | k)
    · exact (closedEmbedding_bandMap n.val).isClosed_range.preimage continuous_subtypeVal
    · have hcl : IsClosed ({z : Σ _ : ℝ, Level | z.1 ≠ 0}) := by
        rw [isClosed_sigma_iff]
        intro i
        by_cases hi : i = 0
        · simp [hi]
        · simp [hi]
      exact ((closedEmbedding_bandMap 0).isClosedMap _ hcl).preimage continuous_subtypeVal
    · have hcl : IsClosed {p : Level | 1 / ((k : ℝ) + 1) ≤ dist (toPlane p) basePlane} :=
        isClosed_le continuous_const
          (BernsteinTPDCorkscrew.continuous_toPlane.dist continuous_const)
      exact ((closedEmbedding_chart 0 0).isClosedMap _ hcl).preimage continuous_subtypeVal
  have hpiece_cover : ⋃ j : ι, piece j = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨n, ⟨i, p⟩, hxp⟩ := mem_iUnion.mp (iUnion_band (attach := attach) ▸ mem_univ x.val)
    by_cases hn : n = 0
    · subst hn
      by_cases hi : i = 0
      · subst hi
        have hpne : p ≠ baseLevel := by
          intro hpeq
          apply x.property
          rw [← hxp, hpeq]
          change Condensed.mk ⟨0, gluing.slot 0 baseLevel, baseLevel⟩ = ⟨basePt⟩
          rw [hslot_base]
          rfl
        have hpos : 0 < dist (toPlane p) basePlane := by
          rw [dist_pos]
          intro hdeq
          apply hpne
          exact BernsteinTPDCorkscrew.toPlane_injective (hdeq.trans toPlane_baseLevel.symm)
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
        exact mem_iUnion.mpr ⟨.inr (.inr k), ⟨p, hk.le, hxp⟩⟩
      · exact mem_iUnion.mpr ⟨.inr (.inl ()), ⟨⟨i, p⟩, hi, hxp⟩⟩
    · exact mem_iUnion.mpr ⟨.inl ⟨n, hn⟩, ⟨⟨i, p⟩, hxp⟩⟩
  have hpiece_cm : ∀ j : ι, CountablyMetacompactSpace (piece j) := by
    rintro (n | ⟨⟩ | k)
    · have hne (z : Σ _ : ℝ, Level) : bandMap attach n.val z ≠ ⟨basePt⟩ := by
        intro heq
        have hcoord : z.2 = baseLevel :=
          congrArg (fun x : Condensed attach ↦ x.toPoint.coord) heq
        have hlev : gluing.slot n.val z.2 = 0 :=
          congrArg (fun x : Condensed attach ↦ x.toPoint.level) heq
        rw [hcoord, hslot_base] at hlev
        exact n.property hlev
      let f : (Σ _ : ℝ, Level) → X' := fun z ↦ ⟨bandMap attach n.val z, hne z⟩
      have hf_emb : IsEmbedding f :=
        IsEmbedding.of_comp
          ((closedEmbedding_bandMap n.val).continuous.subtype_mk hne)
          continuous_subtypeVal (closedEmbedding_bandMap n.val).isEmbedding
      have hrange : range f = piece (.inl n) := by
        ext ⟨x, hx⟩
        constructor
        · rintro ⟨z, hz⟩
          exact ⟨z, congrArg Subtype.val hz⟩
        · rintro ⟨z, hz⟩
          exact ⟨z, Subtype.ext hz⟩
      rw [← hrange]
      exact (Homeomorph.countablyMetacompactSpace_iff hf_emb.toHomeomorph).mp
        (countablyMetacompactSpace_sigma fun _ ↦
          BernsteinTPDCorkscrew.countablyMetacompactSpace_level)
    · have hne (z : Σ _ : {i : ℝ // i ≠ 0}, Level) :
          bandMap attach 0 ⟨z.1.val, z.2⟩ ≠ ⟨basePt⟩ := fun heq ↦
        z.1.property (congrArg (fun x : Condensed attach ↦ x.toPoint.index) heq)
      let g : (Σ _ : {i : ℝ // i ≠ 0}, Level) → (Σ _ : ℝ, Level) :=
        fun z ↦ ⟨z.1.val, z.2⟩
      have hg_emb : IsEmbedding g := by
        refine IsEmbedding.mk ?_ ?_
        · refine IsInducing.mk ?_
          ext s
          rw [isOpen_sigma_iff, isOpen_induced_iff]
          constructor
          · intro hs
            refine ⟨{z : Σ _ : ℝ, Level | ∃ hi : z.1 ≠ 0,
                (⟨⟨z.1, hi⟩, z.2⟩ : Σ _ : {i : ℝ // i ≠ 0}, Level) ∈ s}, ?_, ?_⟩
            · rw [isOpen_sigma_iff]
              intro i
              by_cases hi : i = 0
              · subst hi
                convert isOpen_empty
                ext p
                simp
              · convert hs ⟨i, hi⟩
                ext p
                exact ⟨fun ⟨_, hp⟩ ↦ hp, fun hp ↦ ⟨hi, hp⟩⟩
            · ext ⟨⟨i, hi⟩, p⟩
              exact ⟨fun ⟨_, hp⟩ ↦ hp, fun hp ↦ ⟨hi, hp⟩⟩
          · rintro ⟨u, hu, rfl⟩ i
            exact isOpen_sigma_iff.mp hu i.val
        · rintro ⟨⟨i, _⟩, p⟩ ⟨⟨j, _⟩, q⟩ h
          cases h
          rfl
      let f : (Σ _ : {i : ℝ // i ≠ 0}, Level) → X' :=
        fun z ↦ ⟨bandMap attach 0 (g z), hne z⟩
      have hf_emb : IsEmbedding f :=
        IsEmbedding.of_comp
          (((closedEmbedding_bandMap 0).continuous.comp hg_emb.continuous).subtype_mk hne)
          continuous_subtypeVal ((closedEmbedding_bandMap 0).isEmbedding.comp hg_emb)
      have hrange : range f = piece (.inr (.inl ())) := by
        ext ⟨x, hx⟩
        constructor
        · rintro ⟨⟨⟨i, hi⟩, p⟩, h⟩
          exact ⟨⟨i, p⟩, hi, congrArg Subtype.val h⟩
        · rintro ⟨⟨i, p⟩, hi, h⟩
          exact ⟨⟨⟨i, hi⟩, p⟩, Subtype.ext h⟩
      rw [← hrange]
      exact (Homeomorph.countablyMetacompactSpace_iff hf_emb.toHomeomorph).mp
        (countablyMetacompactSpace_sigma fun _ ↦
          BernsteinTPDCorkscrew.countablyMetacompactSpace_level)
    · let K : Set Level := {p : Level | 1 / ((k : ℝ) + 1) ≤ dist (toPlane p) basePlane}
      have hK_cl : IsClosed K :=
        isClosed_le continuous_const
          (BernsteinTPDCorkscrew.continuous_toPlane.dist continuous_const)
      have hne (p : K) : copy attach 0 (gluing.chart 0 p.val) ≠ ⟨basePt⟩ := by
        intro heq
        have hcoord : p.val = baseLevel :=
          congrArg (fun x : Condensed attach ↦ x.toPoint.coord) heq
        have hle : 1 / ((k : ℝ) + 1) ≤ dist (toPlane p.val) basePlane := p.property
        rw [hcoord, toPlane_baseLevel, dist_self] at hle
        have hpos : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
        linarith
      let f : K → X' := fun p ↦ ⟨copy attach 0 (gluing.chart 0 p.val), hne p⟩
      have hf_emb : IsEmbedding f :=
        IsEmbedding.of_comp
          (((closedEmbedding_chart 0 0).continuous.comp continuous_subtypeVal).subtype_mk hne)
          continuous_subtypeVal
          ((closedEmbedding_chart 0 0).isEmbedding.comp IsEmbedding.subtypeVal)
      have hrange : range f = piece (.inr (.inr k)) := by
        ext ⟨x, hx⟩
        constructor
        · rintro ⟨p, hp⟩
          exact ⟨p.val, p.property, congrArg Subtype.val hp⟩
        · rintro ⟨p, hp, h⟩
          exact ⟨⟨p, hp⟩, Subtype.ext h⟩
      rw [← hrange]
      have : CountablyMetacompactSpace Level :=
        BernsteinTPDCorkscrew.countablyMetacompactSpace_level
      exact (Homeomorph.countablyMetacompactSpace_iff hf_emb.toHomeomorph).mp
        hK_cl.isClosedEmbedding_subtypeVal.countablyMetacompactSpace
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  refine countablyMetacompactSpace_of_countable_closed_cover (fun k ↦ piece (e k))
    (fun k ↦ hpiece_closed (e k)) ?_ (fun k ↦ hpiece_cm (e k))
  exact (he.iUnion_comp (g := piece)).trans hpiece_cover

/-! ### Compact sets and total path disconnectedness -/

/-- A set meeting each original corkscrew in at most one ordinary point is closed. -/
theorem isClosed_of_injOn_index {s : Set (Condensed attach)}
    (h : s.InjOn (fun x ↦ x.toPoint.index)) : IsClosed s := by
  apply isClosed_iff.mpr
  intro i
  let A := s ∩ (fun x : Condensed attach ↦ x.toPoint.index) ⁻¹' {i}
  have hA : A.Subsingleton := fun _ hx _ hy ↦ h hx.1 hy.1 (hx.2.trans hy.2.symm)
  apply Set.Finite.isClosed
  apply (((hA.finite.image (fun x : Condensed attach ↦ ordinary x.toPoint)).insert
    DoubleJones.Space.neg).insert .pos).subset
  rintro (_ | _ | ⟨k, y⟩) ht
  · simp
  · simp
  · exact Or.inr (Or.inr ⟨⟨⟨i, k, y⟩⟩, ⟨ht, rfl⟩, rfl⟩)

/-- A compact subset meets only finitely many corkscrew indices. -/
theorem finite_indices_of_isCompact {K : Set (Condensed attach)} (hK : IsCompact K) :
    ((fun x : Condensed attach ↦ x.toPoint.index) '' K).Finite := by
  classical
  let idx := (fun x : Condensed attach ↦ x.toPoint.index) '' K
  choose f hKf hf using fun i : idx ↦ i.property
  have hi : (range f).InjOn (fun x ↦ x.toPoint.index) := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ he
    exact congrArg f (Subtype.ext ((hf i).symm.trans (he.trans (hf j))))
  have hc := isClosed_of_injOn_index hi
  have hd : IsDiscrete (range f) := isDiscrete_iff_forall_mem_exists_isClosed.mpr
    fun s hs ↦ ⟨s, isClosed_of_injOn_index (hi.mono hs), inter_eq_left.mpr hs⟩
  have hfin := (hK.of_isClosed_subset hc (range_subset_iff.mpr hKf)).finite hd
  apply (hfin.image (fun x ↦ x.toPoint.index)).subset
  intro i hi
  exact ⟨f ⟨i, hi⟩, mem_range_self _, hf _⟩

private theorem pathConnectedSpace_Ico {u₁ : unitInterval} (hu₁ : (0 : unitInterval) < u₁) :
    PathConnectedSpace (Ico (0 : unitInterval) u₁) := by
  refine ⟨⟨⟨0, le_rfl, hu₁⟩⟩, fun a b ↦ ?_⟩
  have hlt (t : unitInterval) :
      (1 - (t : ℝ)) * (a.val : ℝ) + (t : ℝ) * (b.val : ℝ) < (u₁ : ℝ) := by
    have ha : (a.val : ℝ) < (u₁ : ℝ) := a.property.2
    have hb : (b.val : ℝ) < (u₁ : ℝ) := b.property.2
    have hm : max (a.val : ℝ) (b.val : ℝ) < (u₁ : ℝ) := max_lt ha hb
    have h1 : (1 - (t : ℝ)) * (a.val : ℝ) ≤ (1 - (t : ℝ)) * max (a.val : ℝ) (b.val : ℝ) :=
      mul_le_mul_of_nonneg_left (le_max_left _ _) (sub_nonneg.mpr (unitInterval.le_one t))
    have h2 : (t : ℝ) * (b.val : ℝ) ≤ (t : ℝ) * max (a.val : ℝ) (b.val : ℝ) :=
      mul_le_mul_of_nonneg_left (le_max_right _ _) (unitInterval.nonneg t)
    linarith
  have hnn (t : unitInterval) :
      0 ≤ (1 - (t : ℝ)) * (a.val : ℝ) + (t : ℝ) * (b.val : ℝ) :=
    add_nonneg (mul_nonneg (sub_nonneg.mpr (unitInterval.le_one t)) (unitInterval.nonneg a.val))
      (mul_nonneg (unitInterval.nonneg t) (unitInterval.nonneg b.val))
  let toI (t : unitInterval) : unitInterval :=
    ⟨(1 - (t : ℝ)) * (a.val : ℝ) + (t : ℝ) * (b.val : ℝ),
      hnn t, (hlt t).le.trans (unitInterval.le_one u₁)⟩
  have htoI : Continuous toI :=
    (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
      (continuous_subtypeVal.mul continuous_const)).subtype_mk _
  refine ⟨{
    toFun := fun t ↦ ⟨toI t, unitInterval.nonneg (toI t), hlt t⟩
    continuous_toFun := htoI.subtype_mk _
    source' := Subtype.ext (Subtype.ext (by simp [toI]))
    target' := Subtype.ext (Subtype.ext (by simp [toI])) }⟩

private theorem index_eq_of_endpoint_avoiding_ends {g : unitInterval → Condensed attach}
    (hg : Continuous g) {F : Set ℝ} (hF : F.Finite)
    (hF_cov : ∀ u : unitInterval, (g u).toPoint.index ∈ F)
    {i : ℝ} (hiF : i ∈ F) (h0 : (g 0).toPoint.index = i) {u₁ : unitInterval}
    (hu₁_pos : (0 : unitInterval) < u₁)
    (havoid : ∀ u : Ico (0 : unitInterval) u₁,
      g u.val ∉ ⋃ j ∈ F, ({copy attach j .neg, copy attach j .pos} : Set (Condensed attach))) :
    (g u₁).toPoint.index = i := by
  classical
  have : PathConnectedSpace (Ico (0 : unitInterval) u₁) := pathConnectedSpace_Ico hu₁_pos
  let V : Set (Ico (0 : unitInterval) u₁) := {u | (g u.val).toPoint.index = i}
  have hV_eq : V = (g ∘ Subtype.val) ⁻¹' range (copy attach i) := by
    ext u
    constructor
    · intro hu
      exact ⟨ordinary (g u.val).toPoint, by
        change copy attach i (ordinary (g u.val).toPoint) = g u.val
        rw [← hu]; exact copy_ordinary (g u.val)⟩
    · rintro ⟨z, hz⟩
      cases z with
      | neg =>
        exact (havoid u (by
          change copy attach i .neg = g u.val at hz
          rw [← hz]; exact mem_iUnion₂.mpr ⟨i, hiF, Or.inl rfl⟩)).elim
      | pos =>
        exact (havoid u (by
          change copy attach i .pos = g u.val at hz
          rw [← hz]; exact mem_iUnion₂.mpr ⟨i, hiF, Or.inr rfl⟩)).elim
      | point k p => exact congrArg (fun w : Condensed attach ↦ w.toPoint.index) hz.symm
  have hVc_eq : Vᶜ = (g ∘ Subtype.val) ⁻¹' (⋃ j ∈ F \ {i}, range (copy attach j)) := by
    ext u
    constructor
    · intro hu
      exact mem_iUnion₂.mpr ⟨(g u.val).toPoint.index, ⟨hF_cov u.val, hu⟩,
        ordinary (g u.val).toPoint, copy_ordinary (g u.val)⟩
    · intro hu hmem
      obtain ⟨j, ⟨hjF, hji⟩, z, hz⟩ := mem_iUnion₂.mp hu
      cases z with
      | neg =>
        exact havoid u (by
          change copy attach j .neg = g u.val at hz
          rw [← hz]; exact mem_iUnion₂.mpr ⟨j, hjF, Or.inl rfl⟩)
      | pos =>
        exact havoid u (by
          change copy attach j .pos = g u.val at hz
          rw [← hz]; exact mem_iUnion₂.mpr ⟨j, hjF, Or.inr rfl⟩)
      | point k p =>
        have hj : (g u.val).toPoint.index = j :=
          congrArg (fun w : Condensed attach ↦ w.toPoint.index) hz.symm
        exact hji (hj.symm.trans hmem)
  have hV_clopen : IsClopen V := by
    refine ⟨?_, ?_⟩
    · rw [hV_eq]
      exact (isClosedMap_copy i).isClosed_range.preimage (hg.comp continuous_subtypeVal)
    · rw [← isClosed_compl_iff, hVc_eq]
      exact (hF.sdiff.isClosed_biUnion fun j _ ↦
        (isClosedMap_copy j).isClosed_range).preimage (hg.comp continuous_subtypeVal)
  have hV_univ : V = univ := hV_clopen.eq_univ ⟨⟨0, le_rfl, hu₁_pos⟩, h0⟩
  have hall_i (u : Ico (0 : unitInterval) u₁) : (g u.val).toPoint.index = i := by
    change u ∈ V; rw [hV_univ]; trivial
  let δ : Ico (0 : unitInterval) u₁ → BernsteinTPDCorkscrew.Space :=
    fun u ↦ ordinary (g u.val).toPoint
  have hcopy_δ (u : Ico (0 : unitInterval) u₁) : copy attach i (δ u) = g u.val := by
    dsimp [δ]; rw [← hall_i u]; exact copy_ordinary (g u.val)
  have hδ_cont : Continuous δ := by
    refine continuous_iff_isClosed.mpr fun Z hZ ↦ ?_
    have hpre : δ ⁻¹' Z = (g ∘ Subtype.val) ⁻¹' (copy attach i '' Z) := by
      ext u
      constructor
      · intro hu
        exact ⟨δ u, hu, hcopy_δ u⟩
      · rintro ⟨z, hz, hze⟩
        cases z with
        | neg =>
          exact (havoid u (by
            change copy attach i .neg = g u.val at hze
            rw [← hze]; exact mem_iUnion₂.mpr ⟨i, hiF, Or.inl rfl⟩)).elim
        | pos =>
          exact (havoid u (by
            change copy attach i .pos = g u.val at hze
            rw [← hze]; exact mem_iUnion₂.mpr ⟨i, hiF, Or.inr rfl⟩)).elim
        | point k p =>
          have hord : δ u = .point k p :=
            congrArg (fun w : Condensed attach ↦ ordinary w.toPoint) hze.symm
          change δ u ∈ Z; rw [hord]; exact hz
    rw [hpre]
    exact (isClosedMap_copy i Z hZ).preimage (hg.comp continuous_subtypeVal)
  have hconst (u : Ico (0 : unitInterval) u₁) : g u.val = g 0 := by
    have hjoin : Joined (⟨0, le_rfl, hu₁_pos⟩ : Ico (0 : unitInterval) u₁) u :=
      PathConnectedSpace.joined _ _
    have heq := BernsteinTPDCorkscrew.totallyPathDisconnectedSpace.eq_of_joined _ _
      (hjoin.map hδ_cont)
    rw [← hcopy_δ u, ← hcopy_δ ⟨0, le_rfl, hu₁_pos⟩, heq]
  have hu₁_cl : u₁ ∈ closure (Ico (0 : unitInterval) u₁) := by
    rw [Metric.mem_closure_iff]
    intro r hr
    have hu₁_pos' : (0 : ℝ) < (u₁ : ℝ) := hu₁_pos
    let d : ℝ := min ((u₁ : ℝ) / 2) (r / 2)
    have hd_pos : 0 < d := lt_min (half_pos hu₁_pos') (half_pos hr)
    have hd_lt_u₁ : d < (u₁ : ℝ) := (min_le_left _ _).trans_lt (half_lt_self hu₁_pos')
    have hd_lt_r : d < r := (min_le_right _ _).trans_lt (half_lt_self hr)
    let u₀ : unitInterval := ⟨(u₁ : ℝ) - d, by linarith, by linarith [unitInterval.le_one u₁]⟩
    refine ⟨u₀, ⟨unitInterval.nonneg u₀, by change (u₁ : ℝ) - d < (u₁ : ℝ); linarith⟩, ?_⟩
    rw [Subtype.dist_eq, Real.dist_eq]
    have hsub : (u₁ : ℝ) - (u₀ : ℝ) = d := by simp [u₀]
    rw [hsub, abs_of_pos hd_pos]
    exact hd_lt_r
  have hgu₁ : g u₁ = g 0 := by
    have hcl : IsClosed {t : unitInterval | g t = g 0} := isClosed_singleton.preimage hg
    exact closure_minimal (fun t ht ↦ hconst ⟨t, ht⟩) hcl hu₁_cl
  rw [hgu₁]
  exact h0

/-- Every continuous path in a condensed Bernstein TPD corkscrew stays inside a single corkscrew
index. -/
theorem index_eq_of_joined {x y : Condensed attach} (h : Joined x y) :
    x.toPoint.index = y.toPoint.index := by
  classical
  obtain ⟨γ⟩ := h
  let K : Set (Condensed attach) := range γ
  have hK : IsCompact K := isCompact_range γ.continuous
  let F : Set ℝ := (fun z : Condensed attach ↦ z.toPoint.index) '' K
  have hF : F.Finite := finite_indices_of_isCompact hK
  let A (i : ℝ) : Set unitInterval := {t | (γ t).toPoint.index = i}
  have hA_closed (i : ℝ) : IsClosed (A i) := by
    rw [← closure_subset_iff_isClosed]
    intro t ht
    by_contra hidx
    change (γ t).toPoint.index ≠ i at hidx
    let x₀ : Condensed attach := γ t
    let E : Set (Condensed attach) :=
      ⋃ j ∈ F, ({copy attach j .neg, copy attach j .pos} : Set (Condensed attach))
    have hE_fin : E.Finite := hF.biUnion fun _ _ ↦ by simp
    have hEx_closed : IsClosed (E \ {x₀}) := (hE_fin.sdiff).isClosed
    have hU_open : IsOpen (γ ⁻¹' (E \ {x₀})ᶜ) := hEx_closed.isOpen_compl.preimage γ.continuous
    have htU : t ∈ γ ⁻¹' (E \ {x₀})ᶜ := fun hmem ↦ hmem.2 rfl
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU_open t htU
    obtain ⟨s₀, hs₀_ball, hs₀_A⟩ :=
      mem_closure_iff_nhds.mp ht (Metric.ball t ε) (Metric.ball_mem_nhds t hε)
    have hiF : i ∈ F := ⟨γ s₀, mem_range_self s₀, hs₀_A⟩
    let affine (u : unitInterval) : unitInterval :=
      ⟨(1 - (u : ℝ)) * (s₀ : ℝ) + (u : ℝ) * (t : ℝ),
        add_nonneg
          (mul_nonneg (sub_nonneg.mpr (unitInterval.le_one u)) (unitInterval.nonneg s₀))
          (mul_nonneg (unitInterval.nonneg u) (unitInterval.nonneg t)),
        by nlinarith [unitInterval.nonneg u, unitInterval.le_one u,
          unitInterval.le_one s₀, unitInterval.le_one t]⟩
    have haffine_cont : Continuous affine :=
      (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
        (continuous_subtypeVal.mul continuous_const)).subtype_mk _
    let g : unitInterval → Condensed attach := γ ∘ affine
    have hg : Continuous g := γ.continuous.comp haffine_cont
    have hg_E (u : unitInterval) (hgu : g u ∈ E) : g u = x₀ := by
      have hdist : dist (affine u) t < ε := by
        rw [Metric.mem_ball] at hs₀_ball
        rw [Subtype.dist_eq, Real.dist_eq] at hs₀_ball ⊢
        have hdiff : (affine u : ℝ) - (t : ℝ) = (1 - (u : ℝ)) * ((s₀ : ℝ) - (t : ℝ)) := by
          dsimp [affine]; ring
        rw [hdiff, abs_mul, abs_of_nonneg (sub_nonneg.mpr (unitInterval.le_one u))]
        have hle1 : 1 - (u : ℝ) ≤ 1 := by linarith [unitInterval.nonneg u]
        have hnn : 0 ≤ |(s₀ : ℝ) - (t : ℝ)| := abs_nonneg _
        nlinarith
      by_contra hne
      exact hball hdist ⟨hgu, hne⟩
    let S : Set unitInterval := {u | g u = x₀}
    have hS_closed : IsClosed S := isClosed_singleton.preimage hg
    have hS_ne : S.Nonempty := ⟨1, by
      change γ (affine 1) = γ t
      congr 1; apply Subtype.ext; simp [affine]⟩
    let u₁ : unitInterval := sInf S
    have hu₁_mem : u₁ ∈ S := hS_closed.csInf_mem hS_ne (OrderBot.bddBelow S)
    have haff0 : affine 0 = s₀ := Subtype.ext (by simp [affine])
    have hg0_idx : (g 0).toPoint.index = i := by
      change (γ (affine 0)).toPoint.index = i; rw [haff0]; exact hs₀_A
    have hu₁_pos : (0 : unitInterval) < u₁ := by
      rcases (unitInterval.nonneg u₁).eq_or_lt with h0 | hpos
      · have hg0 : g 0 = x₀ := (Subtype.ext h0 : (0 : unitInterval) = u₁) ▸ hu₁_mem
        exact (hidx (congrArg (fun z : Condensed attach ↦ z.toPoint.index) hg0.symm
          |>.trans hg0_idx)).elim
      · exact hpos
    have hg_not_E (u : Ico (0 : unitInterval) u₁) : g u.val ∉ E := fun hmem ↦
      u.property.2.not_ge (csInf_le (OrderBot.bddBelow S) (hg_E u.val hmem))
    have hu₁_idx := index_eq_of_endpoint_avoiding_ends hg hF
      (fun u ↦ ⟨g u, ⟨affine u, rfl⟩, rfl⟩) hiF hg0_idx hu₁_pos hg_not_E
    exact hidx (congrArg (fun z : Condensed attach ↦ z.toPoint.index) hu₁_mem.symm
      |>.trans hu₁_idx)
  have hclopen : IsClopen (A x.toPoint.index) := by
    refine ⟨hA_closed _, ?_⟩
    rw [← isClosed_compl_iff]
    have hcompl : (A x.toPoint.index)ᶜ = ⋃ j ∈ F \ {x.toPoint.index}, A j := by
      ext t
      constructor
      · intro ht
        exact mem_iUnion₂.mpr ⟨(γ t).toPoint.index, ⟨⟨γ t, mem_range_self t, rfl⟩, ht⟩, rfl⟩
      · intro ht hmem
        obtain ⟨j, ⟨-, hne⟩, hj⟩ := mem_iUnion₂.mp ht
        exact hne (hj.symm.trans hmem)
    rw [hcompl]
    exact hF.sdiff.isClosed_biUnion fun j _ ↦ hA_closed j
  have h0A : (0 : unitInterval) ∈ A x.toPoint.index := by
    change (γ 0).toPoint.index = x.toPoint.index
    rw [γ.source]
  have huniv : A x.toPoint.index = univ := hclopen.eq_univ ⟨0, h0A⟩
  have h1A : (1 : unitInterval) ∈ A x.toPoint.index := huniv ▸ mem_univ 1
  change (γ 1).toPoint.index = x.toPoint.index at h1A
  rw [γ.target] at h1A
  exact h1A.symm

/-- Every condensed Bernstein TPD corkscrew is totally path disconnected. -/
theorem totallyPathDisconnectedSpace_condensed :
    TotallyPathDisconnectedSpace (Condensed attach) := by
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  let i₀ : ℝ := x.toPoint.index
  have hall_idx (t : unitInterval) : (γ t).toPoint.index = i₀ := by
    have hjoin : Joined x (γ t) := by
      let δ : Path x (γ t) :=
        { toFun := fun s ↦ γ ⟨(s : ℝ) * (t : ℝ), mul_nonneg s.property.1 t.property.1,
            (mul_le_of_le_one_left t.property.1 s.property.2).trans t.property.2⟩
          continuous_toFun := γ.continuous.comp
            ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
          source' := by simp
          target' := by simp }
      exact ⟨δ⟩
    exact (index_eq_of_joined hjoin).symm
  let E₀ : Set (Condensed attach) := {copy attach i₀ .neg, copy attach i₀ .pos}
  have hE₀_cl : IsClosed E₀ := (show E₀.Finite by simp [E₀]).isClosed
  by_cases hout : ∃ t₀ : unitInterval, γ t₀ ∉ E₀
  · obtain ⟨t₀, ht₀⟩ := hout
    let S : Set unitInterval := {t | γ t = γ t₀}
    have hS_cl : IsClosed S := isClosed_singleton.preimage γ.continuous
    have hS_op : IsOpen S := by
      rw [Metric.isOpen_iff]
      intro t ht
      have htn : γ t ∉ E₀ := ht ▸ ht₀
      obtain ⟨ε, hε, hball⟩ :=
        Metric.isOpen_iff.mp (hE₀_cl.isOpen_compl.preimage γ.continuous) t htn
      refine ⟨ε, hε, fun s hs ↦ ?_⟩
      let seg (u : unitInterval) : unitInterval :=
        ⟨(1 - (u : ℝ)) * (t : ℝ) + (u : ℝ) * (s : ℝ),
          add_nonneg
            (mul_nonneg (sub_nonneg.mpr (unitInterval.le_one u)) (unitInterval.nonneg t))
            (mul_nonneg (unitInterval.nonneg u) (unitInterval.nonneg s)),
          by nlinarith [unitInterval.nonneg u, unitInterval.le_one u,
            unitInterval.le_one t, unitInterval.le_one s]⟩
      have hseg_in (u : unitInterval) : seg u ∈ Metric.ball t ε := by
        change dist (seg u : ℝ) (t : ℝ) < ε
        have hs' : dist (s : ℝ) (t : ℝ) < ε := hs
        rw [Real.dist_eq] at hs' ⊢
        have hdiff : (seg u : ℝ) - (t : ℝ) = (u : ℝ) * ((s : ℝ) - (t : ℝ)) := by
          dsimp [seg]; ring
        rw [hdiff, abs_mul, abs_of_nonneg (unitInterval.nonneg u)]
        nlinarith [unitInterval.le_one u, abs_nonneg ((s : ℝ) - (t : ℝ))]
      have hseg_cont : Continuous seg :=
        (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
          (continuous_subtypeVal.mul continuous_const)).subtype_mk _
      let δ : unitInterval → BernsteinTPDCorkscrew.Space :=
        fun u ↦ ordinary (γ (seg u)).toPoint
      have hcopy_δ (u : unitInterval) : copy attach i₀ (δ u) = γ (seg u) := by
        dsimp [δ]; rw [← hall_idx (seg u)]; exact copy_ordinary (γ (seg u))
      have hδ_cont : Continuous δ := by
        refine continuous_iff_isClosed.mpr fun Z hZ ↦ ?_
        have hpre : δ ⁻¹' Z = (γ ∘ seg) ⁻¹' (copy attach i₀ '' Z) := by
          ext u
          constructor
          · intro hu; exact ⟨δ u, hu, hcopy_δ u⟩
          · rintro ⟨z, hz, hze⟩
            cases z with
            | neg => exact (hball (hseg_in u) (Or.inl hze.symm)).elim
            | pos => exact (hball (hseg_in u) (Or.inr hze.symm)).elim
            | point k p =>
              have hord : δ u = .point k p :=
                congrArg (fun w : Condensed attach ↦ ordinary w.toPoint) hze.symm
              change δ u ∈ Z; rw [hord]; exact hz
        rw [hpre]
        exact (isClosedMap_copy i₀ Z hZ).preimage (γ.continuous.comp hseg_cont)
      let p_path : Path (δ 0) (δ 1) :=
        { toFun := δ
          continuous_toFun := hδ_cont
          source' := rfl
          target' := rfl }
      have heq := BernsteinTPDCorkscrew.totallyPathDisconnectedSpace.eq_of_joined _ _ ⟨p_path⟩
      have h0 : seg 0 = t := Subtype.ext (by simp [seg])
      have h1 : seg 1 = s := Subtype.ext (by simp [seg])
      have hgs : γ s = γ t := by
        rw [← h0, ← h1, ← hcopy_δ 0, ← hcopy_δ 1, heq]
      exact hgs.trans ht
    have huniv : S = univ := IsClopen.eq_univ ⟨hS_cl, hS_op⟩ ⟨t₀, rfl⟩
    have h0 : γ 0 = γ t₀ := show (0 : unitInterval) ∈ S by rw [huniv]; trivial
    have h1 : γ 1 = γ t₀ := show (1 : unitInterval) ∈ S by rw [huniv]; trivial
    rw [γ.source] at h0
    rw [γ.target] at h1
    exact h0.trans h1.symm
  · push Not at hout
    let S : Set unitInterval := {t | γ t = copy attach i₀ .neg}
    by_cases hneq : copy attach i₀ .neg = copy attach i₀ .pos
    · have hconst (t : unitInterval) : γ t = copy attach i₀ .neg := by
        rcases hout t with h | h
        · exact h
        · exact h.trans hneq.symm
      exact γ.source.symm.trans ((hconst 0).trans ((hconst 1).symm.trans γ.target))
    · have hcompl : Sᶜ = {t : unitInterval | γ t = copy attach i₀ .pos} := by
        ext t
        constructor
        · intro h
          exact (hout t).resolve_left h
        · intro h hneg
          have h1 : γ t = copy attach i₀ .pos := h
          have h2 : γ t = copy attach i₀ .neg := hneg
          exact hneq (h2.symm.trans h1)
      have hclopen : IsClopen S :=
        ⟨isClosed_singleton.preimage γ.continuous, by
          rw [← isClosed_compl_iff, hcompl]
          exact isClosed_singleton.preimage γ.continuous⟩
      rcases isClopen_iff.mp hclopen with hemp | huniv
      · have h0 : γ 0 = copy attach i₀ .pos := (hout 0).resolve_left (fun h ↦ by
          have : (0 : unitInterval) ∈ (∅ : Set unitInterval) := hemp ▸ h
          exact this)
        have h1 : γ 1 = copy attach i₀ .pos := (hout 1).resolve_left (fun h ↦ by
          have : (1 : unitInterval) ∈ (∅ : Set unitInterval) := hemp ▸ h
          exact this)
        rw [γ.source] at h0
        rw [γ.target] at h1
        exact h0.trans h1.symm
      · have h0 : γ 0 = copy attach i₀ .neg := show (0 : unitInterval) ∈ S by rw [huniv]; trivial
        have h1 : γ 1 = copy attach i₀ .neg := show (1 : unitInterval) ∈ S by rw [huniv]; trivial
        rw [γ.source] at h0
        rw [γ.target] at h1
        exact h0.trans h1.symm

end Generic

/-! ### Hewitt's condensed Bernstein TPD corkscrew -/

/-- A fixed bijection enumerating all ordered pairs of ordinary points by `ℝ`. -/
def pairs : ℝ ≃ Point × Point :=
  Classical.choice (Cardinal.eq.mp (by
    rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_uzero, cardinal_point,
      Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]))

/-- Hewitt's condensed Bernstein TPD corkscrew. -/
abbrev Space := Condensed pairs

/-- Hewitt's condensed Bernstein TPD corkscrew is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton Space :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-- Hewitt's condensed Bernstein TPD corkscrew is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- Hewitt's condensed Bernstein TPD corkscrew is regular. -/
theorem regularSpace : RegularSpace Space := inferInstance

/-- Hewitt's condensed Bernstein TPD corkscrew is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace Space := by
  refine ⟨fun f x y ↦ ?_⟩
  let i := pairs.symm (x.toPoint, y.toPoint)
  have h := BernsteinTPDCorkscrew.ideal_values_eq (f.comp ⟨copy pairs i, continuous_copy i⟩)
  change f (copy pairs i .neg) = f (copy pairs i .pos) at h
  simpa [i, copy] using h.symm

/-- Hewitt's condensed Bernstein TPD corkscrew is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace Space := inferInstance

/-- Hewitt's condensed Bernstein TPD corkscrew is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space :=
  countablyMetacompactSpace_condensed

/-- Hewitt's condensed Bernstein TPD corkscrew is totally path disconnected. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Space :=
  totallyPathDisconnectedSpace_condensed

/-- Deleting the single interior point `basePt` leaves a strongly connected subspace. -/
theorem stronglyConnectedSpace_compl_basePt :
    StronglyConnectedSpace {x : Space // x ≠ ⟨basePt⟩} := by
  refine ⟨fun f x y ↦ ?_⟩
  have hpair (u v : {x : Space // x ≠ ⟨basePt⟩})
      (hi : pairs.symm (u.val.toPoint, v.val.toPoint) ≠ 0) : f u = f v := by
    let i := pairs.symm (u.val.toPoint, v.val.toPoint)
    have havoid : ∀ t : BernsteinTPDCorkscrew.Space, copy pairs i t ≠ ⟨basePt⟩ := by
      intro t
      cases t with
      | neg => intro h; exact v.property (Condensed.ext (by simpa [i, copy] using h))
      | pos => intro h; exact u.property (Condensed.ext (by simpa [i, copy] using h))
      | point k w =>
        intro heq
        exact hi (congrArg (fun z : Space ↦ z.toPoint.index) heq)
    let g : C(BernsteinTPDCorkscrew.Space, {x : Space // x ≠ ⟨basePt⟩}) :=
      ⟨fun t ↦ ⟨copy pairs i t, havoid t⟩, (continuous_copy i).subtype_mk havoid⟩
    have h := BernsteinTPDCorkscrew.ideal_values_eq (f.comp g)
    change f ⟨copy pairs i .neg, _⟩ = f ⟨copy pairs i .pos, _⟩ at h
    have hpos : (⟨copy pairs i .pos, havoid .pos⟩ : {x : Space // x ≠ ⟨basePt⟩}) = u :=
      Subtype.ext (by simp [i, copy])
    have hneg : (⟨copy pairs i .neg, havoid .neg⟩ : {x : Space // x ≠ ⟨basePt⟩}) = v :=
      Subtype.ext (by simp [i, copy])
    rw [hneg, hpos] at h
    exact h.symm
  by_cases h0 : pairs.symm (x.val.toPoint, y.val.toPoint) ≠ 0
  · exact hpair x y h0
  · push Not at h0
    have hex : ∃ z : {w : Space // w ≠ ⟨basePt⟩},
        z.val.toPoint ≠ x.val.toPoint ∧ z.val.toPoint ≠ y.val.toPoint := by
      let S : Set ℝ := {0, x.val.toPoint.index, y.val.toPoint.index}
      have hne : ∃ r : ℝ, r ∉ S := by
        by_contra hall
        push Not at hall
        have huniv : S = univ := eq_univ_of_forall hall
        have hfin : (univ : Set ℝ).Finite := huniv ▸ (by simp [S])
        exact infinite_univ hfin
      obtain ⟨r, hr⟩ := hne
      have hr0 : r ≠ 0 := fun h ↦ hr (by simp [S, h])
      have hrx : r ≠ x.val.toPoint.index := fun h ↦ hr (by simp [S, h])
      have hry : r ≠ y.val.toPoint.index := fun h ↦ hr (by simp [S, h])
      refine ⟨⟨⟨⟨r, 0, axis 0⟩⟩, fun h ↦ hr0 (congrArg (fun w ↦ w.toPoint.index) h)⟩,
        fun h ↦ hrx (congrArg Point.index h), fun h ↦ hry (congrArg Point.index h)⟩
    obtain ⟨z, hzx, hzy⟩ := hex
    have hxz : pairs.symm (x.val.toPoint, z.val.toPoint) ≠ 0 := by
      intro h
      have heq := pairs.symm.injective (h.trans h0.symm)
      exact hzy (congrArg Prod.snd heq)
    have hzy' : pairs.symm (z.val.toPoint, y.val.toPoint) ≠ 0 := by
      intro h
      have heq := pairs.symm.injective (h.trans h0.symm)
      exact hzx (congrArg Prod.fst heq)
    exact (hpair x z hxz).trans (hpair z y hzy')

end TopologyByExample.HewittBernsteinTPD

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.HewittBiconnected
section _Consolidated_003

/-!
# Two strongly connected parts of Hewitt's condensed corkscrew

For the given enumeration of pairs, choose a partition of the component
indices with connecting corkscrews of either colour available between every
two points of that colour.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample.HewittCondensedCorkscrew

private noncomputable def middle (i : OmegaOne) : Space :=
  ⟨i, 0, DeletedTychonoffPlank.mkCoe ⊥ (0 : ℕ)⟩

private noncomputable def link (x : Space) (j : OmegaOne) := pairs.symm (x, middle j)

private theorem link_injective (x : Space) : Function.Injective (link x) := by
  intro i j h
  exact congrArg (fun p : Space × Space ↦ p.2.index) (pairs.symm.injective h)

private noncomputable def tags (a j : OmegaOne) : Set OmegaOne :=
  {j, link (pairs a).1 j, link (pairs a).2 j}

private theorem tags_finite (a j : OmegaOne) : (tags a j).Finite := by simp [tags]

private theorem fresh (a : OmegaOne) {D : Set OmegaOne} (hD : D.Countable) :
    ∃ j, Disjoint (tags a j) D := by
  let E := D ∪ link (pairs a).1 ⁻¹' D ∪ link (pairs a).2 ⁻¹' D
  have he : E.Countable := (hD.union (hD.preimage (link_injective _))).union
    (hD.preimage (link_injective _))
  obtain ⟨j, hj⟩ : Eᶜ.Nonempty := by
    by_contra h
    exact not_countable_univ ((compl_empty_iff.mp (not_nonempty_iff_eq_empty.mp h)) ▸ he)
  refine ⟨j, disjoint_left.mpr ?_⟩
  rintro _ (rfl | rfl | rfl) h
  exacts [hj (Or.inl (Or.inl h)), hj (Or.inl (Or.inr h)), hj (Or.inr h)]

private theorem choose_stage (a : OmegaOne) (prev : ∀ b, b < a → Bool → OmegaOne) :
    ∃ f : Bool → OmegaOne, Disjoint (tags a (f false)) (tags a (f true)) ∧
      ∀ b (h : b < a) c d, Disjoint (tags a (f c)) (tags b (prev b h d)) := by
  classical
  let D := ⋃ b : Iio a, ⋃ c : Bool, tags b.val (prev b.val b.property c)
  have : Countable (Iio a) := (OmegaOne.countable_Iio a).to_subtype
  have hD : D.Countable := countable_iUnion fun b ↦ countable_iUnion fun c ↦
    (tags_finite _ _).countable
  obtain ⟨u, hu⟩ := fresh a hD
  obtain ⟨v, hv⟩ := fresh a (hD.union (tags_finite a u).countable)
  let f : Bool → OmegaOne | false => u | true => v
  refine ⟨f, (hv.mono_right subset_union_right).symm, ?_⟩
  intro b hb c d
  have hs : tags b (prev b hb d) ⊆ D := fun z hz ↦ mem_iUnion₂.mpr ⟨⟨b,hb⟩,d,hz⟩
  cases c with
  | false => exact hu.mono_right hs
  | true => exact hv.mono_right (hs.trans subset_union_left)

private noncomputable def choice : OmegaOne → Bool → OmegaOne :=
  wellFounded_lt.fix fun a prev ↦ (choose_stage a prev).choose

private theorem choice_spec (a : OmegaOne) :
    Disjoint (tags a (choice a false)) (tags a (choice a true)) ∧
      ∀ b (_ : b < a) c d, Disjoint (tags a (choice a c)) (tags b (choice b d)) := by
  have he : choice a = (choose_stage a (fun b _ ↦ choice b)).choose := by
    rw [choice, WellFounded.fix_eq]
  simpa only [he] using (choose_stage a (fun b _ ↦ choice b)).choose_spec

private noncomputable def colours : Bool → Set OmegaOne
  | true => ⋃ a, tags a (choice a true)
  | false => (⋃ a, tags a (choice a true))ᶜ

private theorem tags_subset (a : OmegaOne) (c : Bool) : tags a (choice a c) ⊆ colours c := by
  cases c with
  | true => exact fun _ h ↦ mem_iUnion.mpr ⟨a,h⟩
  | false =>
    intro z hz h
    obtain ⟨b,hb⟩ := mem_iUnion.mp h
    rcases lt_trichotomy a b with hab | rfl | hba
    · exact disjoint_left.mp ((choice_spec b).2 a hab true false) hb hz
    · exact disjoint_left.mp (choice_spec a).1 hz hb
    · exact disjoint_left.mp ((choice_spec a).2 b hba false true) hz hb

private noncomputable def sector (c : Bool) := Space.index ⁻¹' colours c

private theorem sector_strong (c : Bool) : StronglyConnectedSpace (sector c) := by
  refine ⟨fun f x y ↦ ?_⟩
  let a := pairs.symm (x.val, y.val)
  let j := choice a c
  have he : pairs a = (x.val,y.val) := pairs.apply_symm_apply _
  have hj : j ∈ colours c := tags_subset a c (Or.inl rfl)
  let z : sector c := ⟨middle j, hj⟩
  have join (u : sector c) (h : link u.val j ∈ colours c) : f u = f z := by
    let i := link u.val j
    have hi : pairs i = (u.val, middle j) := pairs.apply_symm_apply _
    have hm (t : TychonoffCorkscrew.Space) : copy i t ∈ sector c := by
      cases t with
      | neg => simpa only [copy, hi] using (show middle j ∈ sector c from hj)
      | pos => simpa only [copy, hi] using u.property
      | point k v => exact h
    let e (t : TychonoffCorkscrew.Space) : sector c := ⟨copy i t, hm t⟩
    have hc : Continuous e := (continuous_copy i).subtype_mk _
    have hh := TychonoffCorkscrew.ideal_values_eq (f.continuous.comp hc)
    have epos : e .pos = u := Subtype.ext (congrArg Prod.fst hi)
    have eneg : e .neg = z := Subtype.ext (congrArg Prod.snd hi)
    simpa only [Function.comp_apply, epos, eneg] using hh.symm
  apply (join x ?_).trans (join y ?_).symm
  · apply tags_subset a c
    exact Or.inr (Or.inl (by rw [he]))
  · apply tags_subset a c
    exact Or.inr (Or.inr (by change link y.val j = _; rw [he]))

private theorem sector_not_subsingleton (c : Bool) : ¬(sector c).Subsingleton := by
  let j := choice ⊥ c
  have hj : j ∈ colours c := tags_subset ⊥ c (Or.inl rfl)
  let x := middle j
  let y : Space := ⟨j,1,x.coord⟩
  intro h
  exact (by norm_num : (0 : ℤ) ≠ 1) (congrArg Space.level (h (x := x) hj (y := y) hj))

/-- The component labels split into two parts whose spaces of ordinary points
are both strongly connected and have at least two points. -/
theorem exists_partition_stronglyConnected :
    ∃ s : Set Space, StronglyConnectedSpace s ∧ StronglyConnectedSpace ↥(sᶜ) ∧
      ¬s.Subsingleton ∧ ¬sᶜ.Subsingleton :=
  ⟨sector true, sector_strong true, sector_strong false,
    sector_not_subsingleton true, sector_not_subsingleton false⟩

/-- Hewitt's condensed corkscrew is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace Space := by
  intro _
  obtain ⟨s, hs, ht, hns, hnt⟩ := exists_partition_stronglyConnected
  let _ := hs
  let _ := ht
  have hpre : IsPreconnected s := isPreconnected_iff_preconnectedSpace.mpr inferInstance
  have hpre' : IsPreconnected sᶜ := isPreconnected_iff_preconnectedSpace.mpr inferInstance
  exact (BiconnectedSpace.subsingleton_or_subsingleton hpre hpre' disjoint_compl_right).elim hns hnt

end TopologyByExample.HewittCondensedCorkscrew

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.HewittCondensedBernsteinCone
section _Consolidated_004

/-!
# The Hewitt base condensation over the uniform cone of Bernstein's connected set

Applying `TopologyByExample.HewittBaseCondensation` to the uniform-height cone
`TopologyByExample.UniformCone TopologyByExample.BernsteinPlane.carrier` over Bernstein's
connected set produces a ZFC example of a nontrivial regular Hausdorff, strongly connected,
path-connected (hence arc-connected), locally connected, countably metacompact space that is not
locally path connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The Hewitt base condensation over the uniform-height cone of Bernstein's connected set. -/
abbrev HewittCondensedBernsteinCone : Type :=
  HewittBaseCondensation (UniformCone BernsteinPlane.carrier)

namespace HewittCondensedBernsteinCone

/-- `HewittCondensedBernsteinCone` is nonempty. -/
theorem nonempty : Nonempty HewittCondensedBernsteinCone := inferInstance

/-- `HewittCondensedBernsteinCone` is nontrivial. -/
theorem nontrivial : Nontrivial HewittCondensedBernsteinCone := inferInstance

/-- `HewittCondensedBernsteinCone` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton HewittCondensedBernsteinCone :=
  HewittBaseCondensation.not_subsingleton

/-- `HewittCondensedBernsteinCone` is regular. -/
theorem regularSpace : RegularSpace HewittCondensedBernsteinCone :=
  HewittBaseCondensation.regularSpace

/-- `HewittCondensedBernsteinCone` is Hausdorff. -/
theorem t2Space : T2Space HewittCondensedBernsteinCone :=
  HewittBaseCondensation.t2Space

/-- `HewittCondensedBernsteinCone` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace HewittCondensedBernsteinCone :=
  inferInstance

/-- `HewittCondensedBernsteinCone` is path preconnected. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace HewittCondensedBernsteinCone :=
  inferInstance

/-- `HewittCondensedBernsteinCone` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace HewittCondensedBernsteinCone
    :=
  HewittBaseCondensation.injectivelyPathConnectedSpace

/-- `HewittCondensedBernsteinCone` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace HewittCondensedBernsteinCone := by
  let _ := BernsteinPlane.locallyConnectedSpace
  let _ := UniformCone.locallyConnectedSpace (X := BernsteinPlane.carrier)
  exact HewittBaseCondensation.locallyConnectedSpace

/-- `HewittCondensedBernsteinCone` is not locally path connected. -/
theorem not_locallyPathConnectedSpace :
    ¬LocallyPathConnectedSpace HewittCondensedBernsteinCone := by
  refine HewittBaseCondensation.not_locallyPathConnectedSpace_of_not fun hcone ↦ ?_
  let _ := hcone
  let _ : LocallyPathConnectedSpace BernsteinPlane.carrier :=
    UniformCone.locallyPathConnectedSpace_of
  let _ : PathPreconnectedSpace BernsteinPlane.carrier :=
    pathPreconnectedSpace_of_locallyPathConnectedSpace
  obtain ⟨x, hx, hxA⟩ := BernsteinPlane.meets (BernsteinPlane.vertical 0)
  obtain ⟨y, hy, hyA⟩ := BernsteinPlane.meets (BernsteinPlane.vertical 1)
  have he : x = y := congrArg Subtype.val
    (BernsteinPlane.totally_path_disconnected.eq_of_joined ⟨x, hxA⟩ ⟨y, hyA⟩
      (PathPreconnectedSpace.joined _ _))
  have hx0 : x.1 = 0 := hx
  have hy1 : y.1 = 1 := hy
  rw [he, hy1] at hx0
  norm_num at hx0

/-- `HewittCondensedBernsteinCone` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace HewittCondensedBernsteinCone := by
  let _ : CountablyMetacompactSpace (UniformCone BernsteinPlane.carrier) :=
    UniformCone.countablyMetacompactSpace
  exact HewittBaseCondensation.countablyMetacompactSpace

end HewittCondensedBernsteinCone

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.HewittCondensedBernsteinNiemytzki
section _Consolidated_005

/-!
# Hewitt's condensed Bernstein–Niemytzki corkscrew

We apply Hewitt's condensation construction to the Bernstein–Niemytzki corkscrew
`TopologyByExample.BernsteinNiemytzkiCorkscrew.Space`. Each copy in a continuum-indexed family of
corkscrews has its two ideal ends attached to an ordered pair of ordinary points via an attachment
map `attach : ℝ → Point × Point`, and the space of ordinary points carries the final topology for
the resulting corkscrew maps.

When `attach` is a bijection `pairs : ℝ ≃ Point × Point`, the resulting space
`TopologyByExample.HewittCondensedBernsteinNiemytzki.Space` is regular, Hausdorff, strongly
connected, locally path connected (hence arc connected and locally arc connected), and countably
metacompact.

We factor the topology, regularity, closed band embeddings, local path connectedness, and countable
metacompactness (both of the full space and of the complement of a chosen interior point `basePt`)
over an arbitrary attachment map `attach` so that modified variants can reuse the construction
directly.

This file was written by Gemini (Google's AI model), adapting the condensation framework of
`HewittCondensedCorkscrew`, `HewittNeighbourhoods`, and `HewittBands` by Codex (OpenAI's AI
model), working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.HewittCondensedBernsteinNiemytzki

open DoubleJones
open BernsteinNiemytzkiCorkscrew (gluing)

/-- Ordinary points in the continuum-indexed family of Bernstein–Niemytzki corkscrews. -/
@[ext]
structure Point where
  /-- Index of the corkscrew containing the point before attachment. -/
  index : ℝ
  /-- Normalized level in the corkscrew. -/
  level : ℤ
  /-- Niemytzki-plane coordinate at this level. -/
  coord : Niemytzki

/-- The Niemytzki plane has the cardinality of the continuum. -/
theorem cardinal_niemytzki : #Niemytzki = 𝔠 := by
  apply le_antisymm
  · calc #Niemytzki ≤ #(ℝ × ℝ) := Cardinal.mk_le_of_injective Niemytzki.toPlane_injective
      _ = 𝔠 := by
        rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_uzero,
          Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]
  · calc 𝔠 = #ℝ := Cardinal.mk_real.symm
      _ ≤ #Niemytzki := Cardinal.mk_le_of_injective BernsteinNiemytzkiCorkscrew.axisPt_injective

/-- The underlying set of ordinary points has the cardinality of the continuum. -/
theorem cardinal_point : #Point = 𝔠 := by
  let e : Point ≃ ℝ × ℤ × Niemytzki :=
    ⟨fun x ↦ (x.index, x.level, x.coord), fun x ↦ ⟨x.1, x.2.1, x.2.2⟩,
      fun _ ↦ rfl, fun _ ↦ rfl⟩
  rw [Cardinal.mk_congr e, Cardinal.mk_prod, Cardinal.mk_prod, Cardinal.mk_real, Cardinal.mk_int,
    cardinal_niemytzki]
  simp only [Cardinal.lift_uzero]
  rw [Cardinal.mul_eq_right Cardinal.aleph0_le_continuum Cardinal.aleph0_le_continuum
      Cardinal.aleph0_ne_zero,
    Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]

/-- The ordinary representative of a point in its own Bernstein–Niemytzki corkscrew. -/
def ordinary (x : Point) : BernsteinNiemytzkiCorkscrew.Space :=
  .point x.level x.coord

/-- Ordinary points equipped with the Hewitt condensation topology for an attachment map. -/
@[ext]
structure Condensed (attach : ℝ → Point × Point) where
  /-- The underlying ordinary point. -/
  toPoint : Point

section Generic

variable {attach : ℝ → Point × Point}

/-- The map from the `i`-th Bernstein–Niemytzki corkscrew into `Condensed attach`, attaching its
two ends to `attach i`. -/
def copy (attach : ℝ → Point × Point) (i : ℝ) :
    BernsteinNiemytzkiCorkscrew.Space → Condensed attach
  | .neg => ⟨(attach i).2⟩
  | .pos => ⟨(attach i).1⟩
  | .point k y => ⟨⟨i, k, y⟩⟩

@[simp]
theorem copy_ordinary (x : Condensed attach) :
    copy attach x.toPoint.index (ordinary x.toPoint) = x := rfl

noncomputable instance : TopologicalSpace (Condensed attach) where
  IsOpen s := ∀ i, IsOpen (copy attach i ⁻¹' s)
  isOpen_univ _ := isOpen_univ
  isOpen_inter _ _ h k i := (h i).inter (k i)
  isOpen_sUnion S h i := by rw [preimage_sUnion]; exact isOpen_biUnion fun s hs ↦ h s hs i

instance : Nonempty (Condensed attach) := ⟨⟨⟨0, 0, Niemytzki.axisPt 0⟩⟩⟩

instance : Nontrivial (Condensed attach) :=
  ⟨⟨⟨⟨0, 0, Niemytzki.axisPt 0⟩⟩, ⟨⟨0, 1, Niemytzki.axisPt 0⟩⟩,
    fun h ↦ (by norm_num : (0 : ℤ) ≠ 1) (congrArg (fun x ↦ x.toPoint.level) h)⟩⟩

/-- Open sets are determined by their preimages on the individual corkscrews. -/
theorem isOpen_iff {s : Set (Condensed attach)} :
    IsOpen s ↔ ∀ i, IsOpen (copy attach i ⁻¹' s) := Iff.rfl

/-- Closed sets are determined by their preimages on the individual corkscrews. -/
theorem isClosed_iff {s : Set (Condensed attach)} :
    IsClosed s ↔ ∀ i, IsClosed (copy attach i ⁻¹' s) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

/-- Each corkscrew maps continuously into the condensed space. -/
theorem continuous_copy (i : ℝ) : Continuous (copy attach i) :=
  continuous_def.mpr fun _ hs ↦ isOpen_iff.mp hs i

/-- Every singleton has finite preimage in each corkscrew, so the condensed space is T₁. -/
instance : T1Space (Condensed attach) := by
  constructor
  intro x
  apply isClosed_iff.mpr
  intro i
  apply Set.Finite.isClosed
  apply (show ({ordinary x.toPoint, DoubleJones.Space.neg, .pos} :
      Set BernsteinNiemytzkiCorkscrew.Space).Finite by simp).subset
  rintro (_ | _ | ⟨k, y⟩) h
  · simp
  · simp
  · change Condensed.mk ⟨i, k, y⟩ = x at h
    exact Or.inl (congrArg (fun z : Condensed attach ↦ ordinary z.toPoint) h)

/-! ### Neighbourhood growth and regularity -/

/-- One of the two ideal ends of the Bernstein–Niemytzki corkscrew before attachment. -/
def tip : Bool → BernsteinNiemytzkiCorkscrew.Space
  | false => .neg
  | true => .pos

private theorem tip_injective : Function.Injective tip := by
  rintro (_ | _) (_ | _) h <;> first | rfl | cases h

/-- The ordinary point to which the indicated end of the `i`-th corkscrew is attached. -/
def anchor (attach : ℝ → Point × Point) (i : ℝ) (b : Bool) : Condensed attach :=
  copy attach i (tip b)

/-- Ordinary points reached by starting with a seed in each corkscrew and successively adding
specified end neighbourhoods of every attached corkscrew. -/
inductive Reached (attach : ℝ → Point × Point)
    (S : ℝ → Set BernsteinNiemytzkiCorkscrew.Space)
    (T : ℝ → Bool → Set BernsteinNiemytzkiCorkscrew.Space) : Condensed attach → Prop
  | seed (x : Condensed attach) (hx : ordinary x.toPoint ∈ S x.toPoint.index) :
      Reached attach S T x
  | child (x : Condensed attach) (b : Bool)
      (hp : Reached attach S T (anchor attach x.toPoint.index b))
      (ht : ordinary x.toPoint ∈ T x.toPoint.index b) :
      Reached attach S T x

/-- The set of points reached after finitely many attachment steps. -/
def grow (attach : ℝ → Point × Point)
    (S : ℝ → Set BernsteinNiemytzkiCorkscrew.Space)
    (T : ℝ → Bool → Set BernsteinNiemytzkiCorkscrew.Space) : Set (Condensed attach) :=
  {x | Reached attach S T x}

variable {S S' : ℝ → Set BernsteinNiemytzkiCorkscrew.Space}
variable {T T' : ℝ → Bool → Set BernsteinNiemytzkiCorkscrew.Space}

/-- A set containing the seeds and closed under the attachment steps contains all reached
points. -/
theorem grow_subset {U : Set (Condensed attach)}
    (hs : ∀ x : Condensed attach, ordinary x.toPoint ∈ S x.toPoint.index → x ∈ U)
    (ht : ∀ (x : Condensed attach) (b : Bool), anchor attach x.toPoint.index b ∈ U →
      ordinary x.toPoint ∈ T x.toPoint.index b → x ∈ U) :
    grow attach S T ⊆ U := by
  intro x hx
  change Reached attach S T x at hx
  induction hx with
  | seed x h => exact hs x h
  | child x b _ h ih => exact ht x b ih h

/-- Increasing the seeds or attachment neighbourhoods enlarges `grow`. -/
theorem grow_mono (hs : ∀ i, S i ⊆ S' i) (ht : ∀ i b, T i b ⊆ T' i b) :
    grow attach S T ⊆ grow attach S' T' :=
  grow_subset (fun x h ↦ .seed x (hs _ h)) (fun x b h h' ↦ .child x b h (ht _ _ h'))

/-- On a single corkscrew, the preimage of `grow` consists of its seed and the neighbourhoods
of those ends whose attached points are reached. -/
theorem preimage_grow (hs : ∀ i b, tip b ∉ S i)
    (ht : ∀ i b c, tip c ∈ T i b ↔ c = b) (i : ℝ) :
    copy attach i ⁻¹' grow attach S T =
      S i ∪ ⋃ b, ⋃ (_ : anchor attach i b ∈ grow attach S T), T i b := by
  have htip (b : Bool) : tip b ∈ copy attach i ⁻¹' grow attach S T ↔
      tip b ∈ S i ∪ ⋃ c, ⋃ (_ : anchor attach i c ∈ grow attach S T), T i c := by
    constructor
    · intro h
      exact Or.inr (mem_iUnion₂.mpr ⟨b, h, (ht i b b).mpr rfl⟩)
    · rintro (h | h)
      · exact (hs i b h).elim
      · obtain ⟨c, hc, hbc⟩ := mem_iUnion₂.mp h
        exact (ht i c b).mp hbc ▸ hc
  ext t
  cases t with
  | neg => exact htip false
  | pos => exact htip true
  | point k y =>
    constructor
    · intro hx
      cases (show Reached attach S T ⟨⟨i, k, y⟩⟩ from hx) with
      | seed _ h => exact Or.inl h
      | child _ b h ht => exact Or.inr (mem_iUnion₂.mpr ⟨b, h, ht⟩)
    · rintro (h | h)
      · exact Reached.seed _ h
      · obtain ⟨b, hb, ht⟩ := mem_iUnion₂.mp h
        exact Reached.child _ b hb ht

/-- Open seeds and open end neighbourhoods produce an open set in `Condensed attach`. -/
theorem isOpen_grow (hs : ∀ i b, tip b ∉ S i) (ht : ∀ i b c, tip c ∈ T i b ↔ c = b)
    (ho : ∀ i, IsOpen (S i)) (hTo : ∀ i b, IsOpen (T i b)) : IsOpen (grow attach S T) := by
  apply isOpen_iff.mpr
  intro i
  rw [preimage_grow hs ht]
  exact (ho i).union (isOpen_iUnion fun b ↦ isOpen_iUnion fun _ ↦ hTo i b)

/-- Closed seeds and closed end neighbourhoods produce a closed set in `Condensed attach`. -/
theorem isClosed_grow (hs : ∀ i b, tip b ∉ S i) (ht : ∀ i b c, tip c ∈ T i b ↔ c = b)
    (hc : ∀ i, IsClosed (S i)) (hTc : ∀ i b, IsClosed (T i b)) : IsClosed (grow attach S T) := by
  apply isClosed_iff.mpr
  intro i
  rw [preimage_grow hs ht]
  exact (hc i).union (isClosed_iUnion_of_finite fun b ↦
    isClosed_iUnion_of_finite fun _ ↦ hTc i b)

/-- Every condensed Bernstein–Niemytzki corkscrew is regular. -/
instance : RegularSpace (Condensed attach) := by
  classical
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x W hW
  obtain ⟨U, hUW, hu, hx⟩ := mem_nhds_iff.mp hW
  let P := copy attach x.toPoint.index ⁻¹' U \ {tip false, tip true}
  have hP : IsOpen P := ((isOpen_iff.mp hu) _).sdiff
    (show ({tip false, tip true} : Set _).Finite by simp).isClosed
  have hxP : ordinary x.toPoint ∈ P := ⟨hx, by simp [ordinary, tip]⟩
  obtain ⟨V, ⟨hxV, hv⟩, hVP⟩ := (hasBasis_opens_closure _).mem_iff.mp (hP.mem_nhds hxP)
  let S (i : ℝ) := if i = x.toPoint.index then V else ∅
  let C (i : ℝ) := closure (S i)
  have hs i : IsOpen (S i) := by dsimp [S]; split <;> simp [hv]
  have hC i : C i ⊆ copy attach i ⁻¹' U \ {tip false, tip true} := by
    by_cases hi : i = x.toPoint.index
    · subst i; simpa [C, S] using hVP
    · simp [C, S, hi]
  let bound (i : ℝ) (b : Bool) := {tip (!b)}ᶜ ∩
    (if anchor attach i b ∈ U then copy attach i ⁻¹' U else univ)
  have hbound i b : bound i b ∈ 𝓝 (tip b) := by
    have hd : tip b ≠ tip (!b) := fun h ↦ by cases b <;> cases tip_injective h
    refine inter_mem (isOpen_compl_singleton.mem_nhds hd) ?_
    by_cases hb : anchor attach i b ∈ U
    · simpa [hb] using ((isOpen_iff.mp hu) i).mem_nhds hb
    · simp [hb]
  choose T hT hTb using fun i b ↦ (hasBasis_opens_closure _).mem_iff.mp (hbound i b)
  have htc (i : ℝ) (b c : Bool) : tip c ∈ closure (T i b) ↔ c = b := by
    constructor
    · intro h
      have hne := (hTb i b h).1
      cases b <;> cases c <;> first | rfl | exact (hne rfl).elim
    · rintro rfl
      exact subset_closure (hT i c).1
  have hto i b c : tip c ∈ T i b ↔ c = b :=
    ⟨fun h ↦ (htc i b c).mp (subset_closure h), fun h ↦ h ▸ (hT i b).1⟩
  have htip i b : tip b ∉ C i := fun h ↦ (hC i h).2 (by cases b <;> simp)
  have hcl : IsClosed (grow attach C (fun i b ↦ closure (T i b))) :=
    isClosed_grow htip htc (fun _ ↦ isClosed_closure) (fun _ _ ↦ isClosed_closure)
  have hop : IsOpen (grow attach S T) :=
    isOpen_grow (fun i b h ↦ htip i b (subset_closure h)) hto hs (fun i b ↦ (hT i b).2)
  have hxin : x ∈ grow attach S T := Reached.seed _ (by simpa [S] using hxV)
  refine ⟨_, mem_of_superset (hop.mem_nhds hxin)
    (grow_mono (fun _ ↦ subset_closure) (fun _ _ ↦ subset_closure)), hcl, ?_⟩
  apply Subset.trans _ hUW
  apply grow_subset (fun y h ↦ (hC y.toPoint.index h).1)
  intro y b hb hy
  simpa only [hb, ↓reduceIte, mem_preimage, copy_ordinary] using (hTb y.toPoint.index b hy).2

/-! ### Local path connectedness -/

/-- The path component of a point inside an open set is open, since every corkscrew copy is
locally path connected. -/
instance : LocallyPathConnectedSpace (Condensed attach) := by
  let _ : LocallyPathConnectedSpace BernsteinNiemytzkiCorkscrew.Space :=
    BernsteinNiemytzkiCorkscrew.locallyPathConnectedSpace
  refine ⟨fun x ↦ hasBasis_self.mpr fun U hU ↦ ?_⟩
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.mp hU
  let C : Set (Condensed attach) := {y | JoinedIn O x y}
  have hC_open : IsOpen C := by
    apply isOpen_iff.mpr
    intro i
    apply isOpen_iff_mem_nhds.mpr
    intro w hw
    have hwO : copy attach i w ∈ O := hw.target_mem
    have hpre : copy attach i ⁻¹' O ∈ 𝓝 w := (hO.preimage (continuous_copy i)).mem_nhds hwO
    obtain ⟨V, ⟨hVnhds, hVpc⟩, hVO⟩ :=
      (LocallyPathConnectedSpace.path_connected_basis w).mem_iff.mp hpre
    refine mem_of_superset hVnhds fun z hz ↦ ?_
    have hjoin : JoinedIn V w z := hVpc.joinedIn w (mem_of_mem_nhds hVnhds) z hz
    have hmap : JoinedIn O (copy attach i w) (copy attach i z) :=
      (hjoin.map (continuous_copy i).continuousOn).mono (image_subset_iff.mpr hVO)
    exact hw.trans hmap
  have hxC : x ∈ C := JoinedIn.refl hxO
  have hCpc : IsPathConnected C := by
    refine ⟨x, hxC, fun y hy ↦ ?_⟩
    obtain ⟨γ, hγ⟩ := hy
    refine ⟨γ, fun t ↦ ?_⟩
    let δ : Path x (γ t) :=
      { toFun := fun s ↦ γ ⟨s.val * t.val, mul_nonneg s.property.1 t.property.1,
          (mul_le_of_le_one_left t.property.1 s.property.2).trans t.property.2⟩
        continuous_toFun := γ.continuous.comp
          ((continuous_subtypeVal.mul continuous_const).subtype_mk _)
        source' := by simp
        target' := by simp }
    exact ⟨δ, fun s ↦ hγ _⟩
  exact ⟨C, hC_open.mem_nhds hxC, hCpc, fun y hy ↦ hOU hy.target_mem⟩

/-! ### Closed embeddings, bands, and countable metacompactness -/

/-- Each corkscrew map is closed. -/
theorem isClosedMap_copy (i : ℝ) : IsClosedMap (copy attach i) := by
  classical
  intro C hC
  apply isClosed_iff.mpr
  intro j
  let E := copy attach j ⁻¹' (copy attach i '' C)
  let B := if j = i then C else ∅
  have hBE : B ⊆ E := by
    by_cases h : j = i
    · subst j
      change (if i = i then C else ∅) ⊆ copy attach i ⁻¹' (copy attach i '' C)
      simp only [↓reduceIte]
      exact fun _ hx ↦ mem_image_of_mem (copy attach i) hx
    · simp [B, h]
  have hb : IsClosed B := by dsimp [B]; split <;> simp [hC]
  have hf : (E \ B).Finite := by
    apply (show ({DoubleJones.Space.neg, .pos,
        ordinary (copy attach i .neg).toPoint,
        ordinary (copy attach i .pos).toPoint} :
        Set BernsteinNiemytzkiCorkscrew.Space).Finite by simp).subset
    rintro (_ | _ | ⟨k, y⟩) hx
    · simp
    · simp
    · obtain ⟨u, hu, he⟩ := hx.1
      cases u with
      | neg =>
        exact Or.inr (Or.inr (Or.inl
          (congrArg (fun z : Condensed attach ↦ ordinary z.toPoint) he).symm))
      | pos =>
        exact Or.inr (Or.inr (Or.inr
          (congrArg (fun z : Condensed attach ↦ ordinary z.toPoint) he).symm))
      | point l z =>
        change Condensed.mk ⟨i, l, z⟩ = Condensed.mk ⟨j, k, y⟩ at he
        cases he
        exact (hx.2 (by simpa [B] using hu)).elim
  change IsClosed E
  simpa only [union_sdiff_cancel hBE] using hb.union hf.isClosed

/-- Each level of a corkscrew embeds as a closed copy of the Niemytzki plane. -/
theorem closedEmbedding_chart (i : ℝ) (n : ℤ) :
    IsClosedEmbedding (copy attach i ∘ gluing.chart n) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
    ((continuous_copy i).comp (gluing.continuous_chart n)) _
    ((isClosedMap_copy i).comp (gluing.closedEmbedding_chart n).isClosedMap)
  exact fun _ _ h ↦ congrArg (fun x : Condensed attach ↦ x.toPoint.coord) h

/-- The disjoint union of level `n` across all corkscrews. -/
noncomputable def bandMap (attach : ℝ → Point × Point) (n : ℤ)
    (x : Σ _ : ℝ, Niemytzki) : Condensed attach :=
  copy attach x.1 (gluing.chart n x.2)

/-- Each band is a closed embedded copy of the topological disjoint sum `Σ _ : ℝ, Niemytzki`. -/
theorem closedEmbedding_bandMap (n : ℤ) : IsClosedEmbedding (bandMap attach n) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_sigma fun i ↦ (closedEmbedding_chart i n).continuous)
  · rintro ⟨i, y⟩ ⟨j, z⟩ h
    exact Sigma.ext (congrArg (fun x : Condensed attach ↦ x.toPoint.index) h)
      (heq_of_eq (congrArg (fun x : Condensed attach ↦ x.toPoint.coord) h))
  · intro C hC
    apply isClosed_iff.mpr
    intro i
    let B := gluing.chart n '' ((@Sigma.mk ℝ (fun _ ↦ Niemytzki) i) ⁻¹' C)
    let F := copy attach i ⁻¹' (bandMap attach n '' C)
    have hb : IsClosed B := (gluing.closedEmbedding_chart n).isClosedMap _
      (hC.preimage continuous_sigmaMk)
    have hbf : B ⊆ F := by
      rintro _ ⟨y, hy, rfl⟩
      exact ⟨⟨i, y⟩, hy, rfl⟩
    have hf : (F \ B).Finite := by
      apply (show ({DoubleJones.Space.neg, .pos} :
          Set BernsteinNiemytzkiCorkscrew.Space).Finite by simp).subset
      rintro (_ | _ | ⟨k, y⟩) hx
      · simp
      · simp
      · obtain ⟨⟨j, z⟩, hz, he⟩ := hx.1
        change Condensed.mk ⟨j, gluing.slot n z, z⟩ = Condensed.mk ⟨i, k, y⟩ at he
        cases he
        exact (hx.2 ⟨_, hz, rfl⟩).elim
    change IsClosed F
    simpa only [union_sdiff_cancel hbf] using hb.union hf.isClosed

/-- The integer bands cover the condensed space. -/
theorem iUnion_band : ⋃ n, range (bandMap attach n) = univ := by
  apply eq_univ_of_forall
  intro x
  obtain ⟨t, ht⟩ := gluing.surjective_quotient (ordinary x.toPoint)
  cases t with
  | neg => contradiction
  | pos => contradiction
  | layer n y =>
    exact mem_iUnion.mpr ⟨n, ⟨x.toPoint.index, y⟩, congrArg (copy attach x.toPoint.index) ht⟩

/-- Every condensed Bernstein–Niemytzki corkscrew is countably metacompact. -/
theorem countablyMetacompactSpace_condensed : CountablyMetacompactSpace (Condensed attach) := by
  let e := Equiv.intEquivNat.symm
  refine countablyMetacompactSpace_of_countable_closed_cover
    (fun k ↦ range (bandMap attach (e k)))
    (fun k ↦ (closedEmbedding_bandMap _).isClosed_range) ?_ (fun k ↦ ?_)
  · exact (e.surjective.iUnion_comp (g := fun n ↦ range (bandMap attach n))).trans iUnion_band
  · exact (Homeomorph.countablyMetacompactSpace_iff
      (closedEmbedding_bandMap _).isEmbedding.toHomeomorph).mp
        (countablyMetacompactSpace_sigma fun _ ↦ Niemytzki.countablyMetacompactSpace)

/-! ### Punctured condensed space and its countable metacompactness -/

/-- A chosen interior ordinary point `(0, 0, (0, 2))` off the gluing `x`-axis in level `0` of
copy `0`. -/
noncomputable def basePt : Point := ⟨0, 0, Niemytzki.ofPlane (0, 2)⟩

/-- Points of `Niemytzki` with positive second coordinate do not lie in either gluing locus. -/
theorem slot_of_pos_snd (n : ℤ) {p : Niemytzki} (hp : 0 < p.toPlane.2) :
    gluing.slot n p = n := by
  have hH : p ∉ gluing.H := by
    rintro ⟨x, -, rfl⟩
    simp at hp
  have hK : p ∉ gluing.K := by
    rintro ⟨x, -, rfl⟩
    simp at hp
  simp [DoubleJones.Data.slot, hH, hK]

/-- Removing the single interior point `basePt` preserves countable metacompactness: the punctured
space is covered by countably many closed bands and closed subsets of the Niemytzki plane. -/
theorem countablyMetacompactSpace_compl_basePt :
    CountablyMetacompactSpace {x : Condensed attach // x ≠ ⟨basePt⟩} := by
  let X' := {x : Condensed attach // x ≠ ⟨basePt⟩}
  let ι := {n : ℤ // n ≠ 0} ⊕ Unit ⊕ ℕ
  let _ : Countable ι := inferInstance
  have hslot_base (n : ℤ) : gluing.slot n (Niemytzki.ofPlane (0, 2)) = n :=
    slot_of_pos_snd n (by rw [Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)]; norm_num)
  let piece : ι → Set X'
    | .inl n => Subtype.val ⁻¹' range (bandMap attach n.val)
    | .inr (.inl ()) =>
        Subtype.val ⁻¹' (bandMap attach 0 '' {z : Σ _ : ℝ, Niemytzki | z.1 ≠ 0})
    | .inr (.inr k) =>
        Subtype.val ⁻¹' ((copy attach 0 ∘ gluing.chart 0) ''
          {p : Niemytzki | 1 / ((k : ℝ) + 1) ≤ dist p.toPlane (0, 2)})
  have hpiece_closed : ∀ j : ι, IsClosed (piece j) := by
    rintro (n | ⟨⟩ | k)
    · exact (closedEmbedding_bandMap n.val).isClosed_range.preimage continuous_subtypeVal
    · have hcl : IsClosed ({z : Σ _ : ℝ, Niemytzki | z.1 ≠ 0}) := by
        rw [isClosed_sigma_iff]
        intro i
        by_cases hi : i = 0
        · simp [hi]
        · simp [hi]
      exact ((closedEmbedding_bandMap 0).isClosedMap _ hcl).preimage continuous_subtypeVal
    · have hcl : IsClosed {p : Niemytzki | 1 / ((k : ℝ) + 1) ≤ dist p.toPlane (0, 2)} :=
        isClosed_le continuous_const (Niemytzki.continuous_toPlane.dist continuous_const)
      exact ((closedEmbedding_chart 0 0).isClosedMap _ hcl).preimage continuous_subtypeVal
  have hpiece_cover : ⋃ j : ι, piece j = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨n, ⟨i, p⟩, hxp⟩ := mem_iUnion.mp (iUnion_band (attach := attach) ▸ mem_univ x.val)
    by_cases hn : n = 0
    · subst hn
      by_cases hi : i = 0
      · subst hi
        have hpne : p ≠ Niemytzki.ofPlane (0, 2) := by
          intro hpeq
          apply x.property
          rw [← hxp, hpeq]
          change Condensed.mk ⟨0, gluing.slot 0 (Niemytzki.ofPlane (0, 2)),
            Niemytzki.ofPlane (0, 2)⟩ = ⟨basePt⟩
          rw [hslot_base]
          rfl
        have hpos : 0 < dist p.toPlane (0, 2) := by
          rw [dist_pos]
          intro hdeq
          apply hpne
          exact Niemytzki.toPlane_injective
            (hdeq.trans (Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num)).symm)
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
        exact mem_iUnion.mpr ⟨.inr (.inr k), ⟨p, hk.le, hxp⟩⟩
      · exact mem_iUnion.mpr ⟨.inr (.inl ()), ⟨⟨i, p⟩, hi, hxp⟩⟩
    · exact mem_iUnion.mpr ⟨.inl ⟨n, hn⟩, ⟨⟨i, p⟩, hxp⟩⟩
  have hpiece_cm : ∀ j : ι, CountablyMetacompactSpace (piece j) := by
    rintro (n | ⟨⟩ | k)
    · have hne (z : Σ _ : ℝ, Niemytzki) : bandMap attach n.val z ≠ ⟨basePt⟩ := by
        intro heq
        have hcoord : z.2 = Niemytzki.ofPlane (0, 2) :=
          congrArg (fun x : Condensed attach ↦ x.toPoint.coord) heq
        have hlev : gluing.slot n.val z.2 = 0 :=
          congrArg (fun x : Condensed attach ↦ x.toPoint.level) heq
        rw [hcoord, hslot_base] at hlev
        exact n.property hlev
      let f : (Σ _ : ℝ, Niemytzki) → X' := fun z ↦ ⟨bandMap attach n.val z, hne z⟩
      have hf_emb : IsEmbedding f :=
        IsEmbedding.of_comp
          ((closedEmbedding_bandMap n.val).continuous.subtype_mk hne)
          continuous_subtypeVal (closedEmbedding_bandMap n.val).isEmbedding
      have hrange : range f = piece (.inl n) := by
        ext ⟨x, hx⟩
        constructor
        · rintro ⟨z, hz⟩
          exact ⟨z, congrArg Subtype.val hz⟩
        · rintro ⟨z, hz⟩
          exact ⟨z, Subtype.ext hz⟩
      rw [← hrange]
      exact (Homeomorph.countablyMetacompactSpace_iff hf_emb.toHomeomorph).mp
        (countablyMetacompactSpace_sigma fun _ ↦ Niemytzki.countablyMetacompactSpace)
    · have hne (z : Σ _ : {i : ℝ // i ≠ 0}, Niemytzki) :
          bandMap attach 0 ⟨z.1.val, z.2⟩ ≠ ⟨basePt⟩ := fun heq ↦
        z.1.property (congrArg (fun x : Condensed attach ↦ x.toPoint.index) heq)
      let g : (Σ _ : {i : ℝ // i ≠ 0}, Niemytzki) → (Σ _ : ℝ, Niemytzki) :=
        fun z ↦ ⟨z.1.val, z.2⟩
      have hg_emb : IsEmbedding g := by
        refine IsEmbedding.mk ?_ ?_
        · refine IsInducing.mk ?_
          ext s
          rw [isOpen_sigma_iff, isOpen_induced_iff]
          constructor
          · intro hs
            refine ⟨{z : Σ _ : ℝ, Niemytzki | ∃ hi : z.1 ≠ 0,
                (⟨⟨z.1, hi⟩, z.2⟩ : Σ _ : {i : ℝ // i ≠ 0}, Niemytzki) ∈ s}, ?_, ?_⟩
            · rw [isOpen_sigma_iff]
              intro i
              by_cases hi : i = 0
              · subst hi
                convert isOpen_empty
                ext p
                simp
              · convert hs ⟨i, hi⟩
                ext p
                exact ⟨fun ⟨_, hp⟩ ↦ hp, fun hp ↦ ⟨hi, hp⟩⟩
            · ext ⟨⟨i, hi⟩, p⟩
              exact ⟨fun ⟨_, hp⟩ ↦ hp, fun hp ↦ ⟨hi, hp⟩⟩
          · rintro ⟨u, hu, rfl⟩ i
            exact (isOpen_sigma_iff.mp hu i.val)
        · rintro ⟨⟨i, _⟩, p⟩ ⟨⟨j, _⟩, q⟩ h
          cases h
          rfl
      let f : (Σ _ : {i : ℝ // i ≠ 0}, Niemytzki) → X' :=
        fun z ↦ ⟨bandMap attach 0 (g z), hne z⟩
      have hf_emb : IsEmbedding f :=
        IsEmbedding.of_comp
          (((closedEmbedding_bandMap 0).continuous.comp hg_emb.continuous).subtype_mk hne)
          continuous_subtypeVal ((closedEmbedding_bandMap 0).isEmbedding.comp hg_emb)
      have hrange : range f = piece (.inr (.inl ())) := by
        ext ⟨x, hx⟩
        constructor
        · rintro ⟨⟨⟨i, hi⟩, p⟩, h⟩
          exact ⟨⟨i, p⟩, hi, congrArg Subtype.val h⟩
        · rintro ⟨⟨i, p⟩, hi, h⟩
          exact ⟨⟨⟨i, hi⟩, p⟩, Subtype.ext h⟩
      rw [← hrange]
      exact (Homeomorph.countablyMetacompactSpace_iff hf_emb.toHomeomorph).mp
        (countablyMetacompactSpace_sigma fun _ ↦ Niemytzki.countablyMetacompactSpace)
    · let K : Set Niemytzki := {p : Niemytzki | 1 / ((k : ℝ) + 1) ≤ dist p.toPlane (0, 2)}
      have hK_cl : IsClosed K :=
        isClosed_le continuous_const (Niemytzki.continuous_toPlane.dist continuous_const)
      have hne (p : K) : copy attach 0 (gluing.chart 0 p.val) ≠ ⟨basePt⟩ := by
        intro heq
        have hcoord : p.val = Niemytzki.ofPlane (0, 2) :=
          congrArg (fun x : Condensed attach ↦ x.toPoint.coord) heq
        have hle : 1 / ((k : ℝ) + 1) ≤ dist p.val.toPlane (0, 2) := p.property
        rw [hcoord, Niemytzki.toPlane_ofPlane (q := (0, 2)) (by norm_num), dist_self] at hle
        have hpos : (0 : ℝ) < 1 / ((k : ℝ) + 1) := by positivity
        linarith
      let f : K → X' := fun p ↦ ⟨copy attach 0 (gluing.chart 0 p.val), hne p⟩
      have hf_emb : IsEmbedding f :=
        IsEmbedding.of_comp
          (((closedEmbedding_chart 0 0).continuous.comp continuous_subtypeVal).subtype_mk hne)
          continuous_subtypeVal
          ((closedEmbedding_chart 0 0).isEmbedding.comp IsEmbedding.subtypeVal)
      have hrange : range f = piece (.inr (.inr k)) := by
        ext ⟨x, hx⟩
        constructor
        · rintro ⟨p, hp⟩
          exact ⟨p.val, p.property, congrArg Subtype.val hp⟩
        · rintro ⟨p, hp, h⟩
          exact ⟨⟨p, hp⟩, Subtype.ext h⟩
      rw [← hrange]
      let _ := Niemytzki.countablyMetacompactSpace
      exact (Homeomorph.countablyMetacompactSpace_iff hf_emb.toHomeomorph).mp
        hK_cl.isClosedEmbedding_subtypeVal.countablyMetacompactSpace
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  refine countablyMetacompactSpace_of_countable_closed_cover (fun k ↦ piece (e k))
    (fun k ↦ hpiece_closed (e k)) ?_ (fun k ↦ hpiece_cm (e k))
  exact (he.iUnion_comp (g := piece)).trans hpiece_cover

end Generic

/-! ### Hewitt's condensed Bernstein–Niemytzki corkscrew -/

/-- A fixed bijection enumerating all ordered pairs of ordinary points by `ℝ`. -/
noncomputable def pairs : ℝ ≃ Point × Point :=
  Classical.choice (Cardinal.eq.mp (by
    rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_uzero, cardinal_point,
      Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]))

/-- Hewitt's condensed Bernstein–Niemytzki corkscrew. -/
abbrev Space := Condensed pairs

/-- Hewitt's condensed Bernstein–Niemytzki corkscrew is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton Space :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-- Hewitt's condensed Bernstein–Niemytzki corkscrew is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- Hewitt's condensed Bernstein–Niemytzki corkscrew is regular. -/
theorem regularSpace : RegularSpace Space := inferInstance

/-- Hewitt's condensed Bernstein–Niemytzki corkscrew is strongly connected: every ordered pair is
the image of the two ideal ends of some corkscrew copy. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace Space := by
  refine ⟨fun f x y ↦ ?_⟩
  let i := pairs.symm (x.toPoint, y.toPoint)
  have h := BernsteinNiemytzkiCorkscrew.ideal_values_eq (f.comp ⟨copy pairs i, continuous_copy i⟩)
  change f (copy pairs i .neg) = f (copy pairs i .pos) at h
  simpa [i, copy] using h.symm

/-- Hewitt's condensed Bernstein–Niemytzki corkscrew is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace Space := inferInstance

/-- Hewitt's condensed Bernstein–Niemytzki corkscrew is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space :=
  countablyMetacompactSpace_condensed

/-- Deleting the single interior point `basePt` leaves a strongly connected subspace. -/
theorem stronglyConnectedSpace_compl_basePt :
    StronglyConnectedSpace {x : Space // x ≠ ⟨basePt⟩} := by
  refine ⟨fun f x y ↦ ?_⟩
  have hpair (u v : {x : Space // x ≠ ⟨basePt⟩})
      (hi : pairs.symm (u.val.toPoint, v.val.toPoint) ≠ 0) : f u = f v := by
    let i := pairs.symm (u.val.toPoint, v.val.toPoint)
    have havoid : ∀ t : BernsteinNiemytzkiCorkscrew.Space, copy pairs i t ≠ ⟨basePt⟩ := by
      intro t
      cases t with
      | neg => intro h; exact v.property (Condensed.ext (by simpa [i, copy] using h))
      | pos => intro h; exact u.property (Condensed.ext (by simpa [i, copy] using h))
      | point k w =>
        intro heq
        exact hi (congrArg (fun z : Space ↦ z.toPoint.index) heq)
    let g : C(BernsteinNiemytzkiCorkscrew.Space, {x : Space // x ≠ ⟨basePt⟩}) :=
      ⟨fun t ↦ ⟨copy pairs i t, havoid t⟩, (continuous_copy i).subtype_mk havoid⟩
    have h := BernsteinNiemytzkiCorkscrew.ideal_values_eq (f.comp g)
    change f ⟨copy pairs i .neg, _⟩ = f ⟨copy pairs i .pos, _⟩ at h
    have hpos : (⟨copy pairs i .pos, havoid .pos⟩ : {x : Space // x ≠ ⟨basePt⟩}) = u :=
      Subtype.ext (by simp [i, copy])
    have hneg : (⟨copy pairs i .neg, havoid .neg⟩ : {x : Space // x ≠ ⟨basePt⟩}) = v :=
      Subtype.ext (by simp [i, copy])
    rw [hneg, hpos] at h
    exact h.symm
  by_cases h0 : pairs.symm (x.val.toPoint, y.val.toPoint) ≠ 0
  · exact hpair x y h0
  · push Not at h0
    have hex : ∃ z : {w : Space // w ≠ ⟨basePt⟩},
        z.val.toPoint ≠ x.val.toPoint ∧ z.val.toPoint ≠ y.val.toPoint := by
      let S : Set ℝ := {0, x.val.toPoint.index, y.val.toPoint.index}
      have hne : ∃ r : ℝ, r ∉ S := by
        by_contra hall
        push Not at hall
        have huniv : S = univ := eq_univ_of_forall hall
        have hfin : (univ : Set ℝ).Finite := huniv ▸ (by simp [S])
        exact infinite_univ hfin
      obtain ⟨r, hr⟩ := hne
      have hr0 : r ≠ 0 := fun h ↦ hr (by simp [S, h])
      have hrx : r ≠ x.val.toPoint.index := fun h ↦ hr (by simp [S, h])
      have hry : r ≠ y.val.toPoint.index := fun h ↦ hr (by simp [S, h])
      refine ⟨⟨⟨⟨r, 0, Niemytzki.axisPt 0⟩⟩, fun h ↦ hr0 (congrArg (fun w ↦ w.toPoint.index) h)⟩,
        fun h ↦ hrx (congrArg Point.index h), fun h ↦ hry (congrArg Point.index h)⟩
    obtain ⟨z, hzx, hzy⟩ := hex
    have hxz : pairs.symm (x.val.toPoint, z.val.toPoint) ≠ 0 := by
      intro h
      have heq := pairs.symm.injective (h.trans h0.symm)
      exact hzy (congrArg Prod.snd heq)
    have hzy' : pairs.symm (z.val.toPoint, y.val.toPoint) ≠ 0 := by
      intro h
      have heq := pairs.symm.injective (h.trans h0.symm)
      exact hzx (congrArg Prod.fst heq)
    exact (hpair x z hxz).trans (hpair z y hzy')

end TopologyByExample.HewittCondensedBernsteinNiemytzki

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.HewittTPDRudinBernstein
section _Consolidated_006

/-!
# Hewitt TPD condensation over Rudin's Bernstein space

Applying `HewittTPDCondensation` to `RudinBernsteinSpace` produces a ZFC example
`TopologyByExample.HewittTPDRudinBernstein.Space` that is regular, Hausdorff, strongly connected,
locally connected, totally path disconnected, and not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.HewittTPDRudinBernstein

/-- The Hewitt TPD condensation over `RudinBernsteinSpace`. -/
abbrev Space : Type := HewittTPDCondensation RudinBernsteinSpace

/-- `Space` is not a subsingleton. -/
theorem not_subsingleton : ¬Subsingleton Space :=
  HewittTPDCondensation.not_subsingleton

/-- `Space` is Hausdorff. -/
theorem t2Space : T2Space Space :=
  HewittTPDCondensation.t2Space

/-- `Space` is regular. -/
theorem regularSpace : RegularSpace Space :=
  HewittTPDCondensation.regularSpace

/-- `Space` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace Space :=
  inferInstance

/-- `Space` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace Space :=
  HewittTPDCondensation.locallyConnectedSpace

/-- `Space` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Space :=
  HewittTPDCondensation.totallyPathDisconnectedSpace

/-- `Space` is not countably metacompact, because `RudinBernsteinSpace` embeds as a closed
subspace. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace Space :=
  HewittTPDCondensation.not_countablyMetacompactSpace_of_not
    RudinBernsteinSpace.not_countablyMetacompactSpace

end TopologyByExample.HewittTPDRudinBernstein

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.KModifiedHewittBernsteinTPD
section _Consolidated_007

/-!
# K-modified Hewitt condensed Bernstein TPD corkscrew

We construct a Urysohn, non-regular, strongly connected, locally connected, totally path
disconnected, countably metacompact space
`TopologyByExample.KModifiedHewittBernsteinTPD.Space`.

Inside level `0` of copy `0` of `HewittBernsteinTPD.Point`, take the interior point
`basePt = (0, 0, baseLevel)` and a sequence `seqSet` of Bernstein points lying in pairwise disjoint
open annuli converging to `basePt`. First form the regular, locally connected, totally path
disconnected Hewitt condensation `Base` whose attachment map enumerates all ordered pairs of points
outside `seqSet`. Then refine the topology of `Base` by declaring `seqSet` closed (`U` is open iff
`U = V ∪ (W \ seqSet)` for `Base`-open `V, W`).

* Being finer than the regular Hausdorff space `Base`, `Space` is Urysohn (`T25Space`) and totally
  path disconnected (`TotallyPathDisconnectedSpace`).
* `seqSet` is closed in `Space` and excludes `origin`, yet every pair of open neighbourhoods of
  `origin` and `seqSet` meet near `seqLevel n` for large `n`, so `Space` is not regular.
* Every corkscrew copy with index `i ≠ 0` misses `seqSet` and remains continuous into `Space`, so
  every continuous real function is constant on `Space \ seqSet` and by density constant on `Space`.
* On `Space \ {origin}`, `seqSet` is already closed in `Base`, so the subspace topology agrees with
  `Base \ {⟨basePt⟩}` (yielding local connectedness off `origin` and countable metacompactness via
  `countablyMetacompactSpace_of_open_of_countablyCompact_compl`). At `origin`, a boundary-bumping
  argument shows that deleting the converging sequence from a small open ball around `basePlane`
  leaves a connected Bernstein subset, so the connected component of `⟨basePt⟩` in `W \ seqSet`
  becomes an open connected neighbourhood of `origin` inside `O`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.KModifiedHewittBernsteinTPD

open DoubleJones
open BernsteinTPDCorkscrew (Level toPlane ofCarrier axis gluing slot_of_pos_snd)
open HewittBernsteinTPD

/-! ### Boundary bumping and connectedness of a Bernstein ball minus a converging sequence -/

/-- Every nondegenerate compact connected subset of `ℝ × ℝ` contains a nondegenerate closed
connected subset disjoint from any given finite set `F`. -/
private theorem exists_closedConnected_subset_sdiff_finite {K F : Set (ℝ × ℝ)}
    (hK : IsCompact K) (hc : IsPreconnected K) (hnt : K.Nontrivial) (hF : F.Finite) :
    ∃ C : BernsteinPlane.ClosedConnected, C.val ⊆ K \ F := by
  have hKF : (K \ F).Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
    have hKfin : K.Finite := hF.subset hemp
    let _ : Finite K := hKfin.to_subtype
    have hcard := BernsteinPlane.cardinal_member ⟨K, hK.isClosed, hc, hnt⟩
    have hlt : #K < ℵ₀ := Cardinal.lt_aleph0_of_finite K
    have hle : ℵ₀ ≤ 𝔠 := Cardinal.aleph0_le_continuum
    exact (hlt.trans_le hle).ne hcard
  obtain ⟨y, hyK, hyF⟩ := hKF
  obtain ⟨y', hy'K, hy'ne⟩ := hnt.exists_ne y
  have hopen : IsOpen ((F ∪ {y'})ᶜ : Set (ℝ × ℝ)) :=
    (hF.union (finite_singleton y')).isClosed.isOpen_compl
  have hy_mem : y ∈ (F ∪ {y'})ᶜ := by
    rintro (h | rfl)
    · exact hyF h
    · exact hy'ne rfl
  obtain ⟨r, hr, hrsub⟩ := Metric.isOpen_iff.mp hopen y hy_mem
  let ρ : ℝ := r / 2
  have hρ : 0 < ρ := half_pos hr
  have hcb_sub : Metric.closedBall y ρ ⊆ (F ∪ {y'})ᶜ :=
    (Metric.closedBall_subset_ball (half_lt_self hr)).trans hrsub
  let M : Set (ℝ × ℝ) := K ∩ Metric.closedBall y ρ
  have hM_comp : IsCompact M := hK.inter_right Metric.isClosed_closedBall
  let _ : CompactSpace M := isCompact_iff_compactSpace.mp hM_comp
  let yM : M := ⟨y, hyK, Metric.mem_closedBall_self hρ.le⟩
  let C : Set (ℝ × ℝ) := Subtype.val '' connectedComponent yM
  have hC_cl : IsClosed C :=
    ((isClosed_connectedComponent (x := yM)).isCompact.image continuous_subtypeVal).isClosed
  have hC_conn : IsPreconnected C :=
    isPreconnected_connectedComponent.image Subtype.val continuous_subtypeVal.continuousOn
  have hC_sub : C ⊆ K \ F := by
    rintro _ ⟨z, -, rfl⟩
    exact ⟨z.property.1, fun hzF ↦ hcb_sub z.property.2 (Or.inl hzF)⟩
  have hC_nt : C.Nontrivial := by
    by_contra hnot
    have hsub : C.Subsingleton := fun a ha b hb ↦ by
      by_contra hab
      exact hnot ⟨a, ha, b, hb, hab⟩
    have hcomp_eq : connectedComponent yM = {yM} := by
      ext z
      constructor
      · intro hz
        have hzeq : z.val = y :=
          hsub ⟨z, hz, rfl⟩ ⟨yM, mem_connectedComponent, rfl⟩
        exact Subtype.ext hzeq
      · rintro rfl
        exact mem_connectedComponent
    let B : Set M := {z : M | dist z.val y = ρ}
    have hB_cl : IsClosed B :=
      isClosed_eq (continuous_subtypeVal.dist continuous_const) continuous_const
    have hB_disj : Disjoint B (⋂ s : {s : Set M // IsClopen s ∧ yM ∈ s}, s.val) := by
      rw [← connectedComponent_eq_iInter_isClopen yM, hcomp_eq]
      refine disjoint_left.mpr fun z hzB hz1 ↦ ?_
      have hzeq : z = yM := hz1
      subst hzeq
      have h0 : dist y y = ρ := hzB
      rw [dist_self] at h0
      linarith
    obtain ⟨fin, hfin⟩ := hB_cl.isCompact.elim_finite_subfamily_closed
      (fun s : {s : Set M // IsClopen s ∧ yM ∈ s} ↦ s.val)
      (fun s ↦ s.property.1.isClosed) hB_disj
    let W : Set M := ⋂ s ∈ fin, s.val
    have hW_clopen : IsClopen W := isClopen_biInter_finset fun s _ ↦ s.property.1
    have hyM_W : yM ∈ W := mem_iInter₂.mpr fun s _ ↦ s.property.2
    have hW_ball : ∀ z ∈ W, dist z.val y < ρ := by
      intro z hzW
      have hle : dist z.val y ≤ ρ := Metric.mem_closedBall.mp z.property.2
      have hne : dist z.val y ≠ ρ := fun heq ↦ disjoint_left.mp hfin heq hzW
      exact lt_of_le_of_ne hle hne
    obtain ⟨U₀, hU₀_open, hU₀_eq⟩ := isOpen_induced_iff.mp hW_clopen.isOpen
    have hW_img_cl : IsClosed (Subtype.val '' W) :=
      (hW_clopen.isClosed.isCompact.image continuous_subtypeVal).isClosed
    let U : Set (ℝ × ℝ) := U₀ ∩ Metric.ball y ρ
    let V : Set (ℝ × ℝ) := (Subtype.val '' W)ᶜ
    have hU_open : IsOpen U := hU₀_open.inter Metric.isOpen_ball
    have hV_open : IsOpen V := hW_img_cl.isOpen_compl
    have hcover : K ⊆ U ∪ V := by
      intro z hzK
      by_cases hzW : z ∈ Subtype.val '' W
      · obtain ⟨w, hwW, rfl⟩ := hzW
        have hwU₀ : w.val ∈ U₀ := by
          have : w ∈ Subtype.val ⁻¹' U₀ := hU₀_eq.symm ▸ hwW
          exact this
        exact Or.inl ⟨hwU₀, hW_ball w hwW⟩
      · exact Or.inr hzW
    have hyU : y ∈ U := by
      have hyU₀ : y ∈ U₀ := by
        have : yM ∈ Subtype.val ⁻¹' U₀ := hU₀_eq.symm ▸ hyM_W
        exact this
      exact ⟨hyU₀, Metric.mem_ball_self hρ⟩
    have hy'V : y' ∈ V := by
      rintro ⟨w, -, hw⟩
      exact hcb_sub (hw ▸ w.property.2) (Or.inr rfl)
    obtain ⟨z, hzK, ⟨hzU₀, hzball⟩, hzV⟩ :=
      hc U V hU_open hV_open hcover ⟨y, hyK, hyU⟩ ⟨y', hy'K, hy'V⟩
    let zM : M := ⟨z, hzK, Metric.mem_closedBall.mpr (Metric.mem_ball.mp hzball).le⟩
    have hzM_W : zM ∈ W := hU₀_eq ▸ hzU₀
    exact hzV ⟨zM, hzM_W, rfl⟩
  exact ⟨⟨C, hC_cl, hC_conn, hC_nt⟩, hC_sub⟩

/-- Deleting a converging sequence (excluding its limit) from the intersection of
`BernsteinPlane.carrier` with an open convex plane set preserves preconnectedness. -/
private theorem isPreconnected_carrier_inter_open_convex_sdiff_range {O : Set (ℝ × ℝ)}
    (hO : IsOpen O) (hcO : Convex ℝ O) {p₀ : ℝ × ℝ} (hp₀_car : p₀ ∈ BernsteinPlane.carrier)
    {seq : ℕ → ℝ × ℝ} (htend : Tendsto seq atTop (𝓝 p₀))
    (hne : ∀ n, seq n ≠ p₀) :
    IsPreconnected ((BernsteinPlane.carrier ∩ O) \ range seq) := by
  let S : Set (ℝ × ℝ) := (BernsteinPlane.carrier ∩ O) \ range seq
  have hS_meets_open : ∀ G : Set (ℝ × ℝ), IsOpen G → G ⊆ O → G.Nonempty → (G ∩ S).Nonempty := by
    intro G hG hGO ⟨x, hxG⟩
    obtain ⟨r, hr, hrsub⟩ := Metric.isOpen_iff.mp hG x hxG
    have hex_ne : ∃ x₁ ∈ G, x₁ ≠ p₀ := by
      by_cases hxp : x = p₀
      · refine ⟨(x.1 + r / 2, x.2), hrsub ?_, ?_⟩
        · rw [Metric.mem_ball, Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq]
          have hsub : x.1 + r / 2 - x.1 = r / 2 := by ring
          rw [hsub, abs_of_pos (half_pos hr)]
          exact half_lt_self hr
        · intro heq
          have h1 := congrArg Prod.fst heq
          dsimp at h1
          rw [hxp] at h1
          linarith
      · exact ⟨x, hxG, hxp⟩
    obtain ⟨x₁, hx₁G, hx₁ne⟩ := hex_ne
    obtain ⟨r₁, hr₁, hr₁sub⟩ := Metric.isOpen_iff.mp hG x₁ hx₁G
    let δ : ℝ := min r₁ (dist x₁ p₀ / 2)
    have hδ : 0 < δ := lt_min hr₁ (half_pos (dist_pos.mpr hx₁ne))
    have hδ_le_r₁ : δ ≤ r₁ := min_le_left _ _
    have hδ_lt_half : δ ≤ dist x₁ p₀ / 2 := min_le_right _ _
    have hdisj_balls : Disjoint (Metric.ball x₁ δ) (Metric.ball p₀ δ) := by
      refine disjoint_left.mpr fun z hz1 hz2 ↦ ?_
      have htri : dist x₁ p₀ ≤ dist x₁ z + dist z p₀ := dist_triangle x₁ z p₀
      have h1 : dist x₁ z < δ := by simpa [dist_comm] using Metric.mem_ball.mp hz1
      have h2 : dist z p₀ < δ := Metric.mem_ball.mp hz2
      linarith
    have hev : ∀ᶠ n in atTop, seq n ∈ Metric.ball p₀ δ :=
      htend.eventually (Metric.ball_mem_nhds p₀ hδ)
    obtain ⟨N, hN⟩ := eventually_atTop.mp hev
    let F₁ : Set (ℝ × ℝ) := seq '' (Finset.range N : Set ℕ)
    have hF₁_fin : F₁.Finite := (Finset.finite_toSet (Finset.range N)).image seq
    let G' : Set (ℝ × ℝ) := Metric.ball x₁ δ \ F₁
    have hG'_open : IsOpen G' := Metric.isOpen_ball.sdiff hF₁_fin.isClosed
    have hG'_ne : G'.Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty, Set.sdiff_eq_empty] at hemp
      have hfin : (Metric.ball x₁ δ).Finite := hF₁_fin.subset hemp
      have hinf : (Metric.ball x₁ δ).Infinite := by
        refine ((Set.Ioo_infinite hδ).image (f := fun t : ℝ ↦ (x₁.1 + t, x₁.2)) ?_).mono ?_
        · intro a _ b _ hab
          have h1 := congrArg Prod.fst hab
          dsimp at h1
          linarith
        · rintro _ ⟨t, ⟨ht0, htδ⟩, rfl⟩
          rw [Metric.mem_ball, Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq]
          have hsub : x₁.1 + t - x₁.1 = t := by ring
          rw [hsub, abs_of_pos ht0]
          exact htδ
      exact hinf hfin
    obtain ⟨z, hzG', hzcar⟩ := BernsteinPlane.dense_carrier.inter_open_nonempty G' hG'_open hG'_ne
    have hzG : z ∈ G := hr₁sub (Metric.ball_subset_ball hδ_le_r₁ hzG'.1)
    have hz_notSeq : z ∉ range seq := by
      rintro ⟨n, rfl⟩
      by_cases hn : n < N
      · exact hzG'.2 ⟨n, Finset.mem_range.mpr hn, rfl⟩
      · exact disjoint_left.mp hdisj_balls hzG'.1 (hN n (not_lt.mp hn))
    exact ⟨z, hzG, ⟨hzcar, hGO hzG⟩, hz_notSeq⟩
  intro U V hU hV hcover hSU hSV
  by_contra hempty
  have hd : Disjoint (U ∩ O) (V ∩ O) := by
    refine disjoint_left.mpr fun x hxU hxV ↦ ?_
    obtain ⟨z, hzG, hzS⟩ := hS_meets_open ((U ∩ V) ∩ O) ((hU.inter hV).inter hO)
      inter_subset_right ⟨x, ⟨hxU.1, hxV.1⟩, hxU.2⟩
    exact hempty ⟨z, hzS, hzG.1⟩
  obtain ⟨a, haS, haU⟩ := hSU
  obtain ⟨b, hbS, hbV⟩ := hSV
  obtain ⟨K, hK, hc, hnt, hsub, hKO⟩ := PlaneRectangle.exists_compact_connected_outside_within
    (hU.inter hO) (hV.inter hO) ⟨a, haU, haS.1.2⟩ ⟨b, hbV, hbS.1.2⟩ hd
    hO hcO inter_subset_right inter_subset_right
  have hK_car_sub : K ∩ BernsteinPlane.carrier ⊆ range seq := by
    rintro z ⟨hzK, hzcar⟩
    by_contra hznot
    have hzS : z ∈ S := ⟨⟨hzcar, hKO hzK⟩, hznot⟩
    rcases hcover hzS with hzU | hzV
    · exact hsub hzK (Or.inl ⟨hzU, hKO hzK⟩)
    · exact hsub hzK (Or.inr ⟨hzV, hKO hzK⟩)
  have hp₀_notK : p₀ ∉ K := by
    intro hp₀K
    obtain ⟨n, hn⟩ := hK_car_sub ⟨hp₀K, hp₀_car⟩
    exact hne n hn
  obtain ⟨δ, hδ, hδsub⟩ := Metric.isOpen_iff.mp hK.isClosed.isOpen_compl p₀ hp₀_notK
  obtain ⟨N, hN⟩ := eventually_atTop.mp (htend.eventually (Metric.ball_mem_nhds p₀ hδ))
  let F : Set (ℝ × ℝ) := seq '' (Finset.range N : Set ℕ)
  have hF_fin : F.Finite := (Finset.finite_toSet (Finset.range N)).image seq
  obtain ⟨C, hCsub⟩ := exists_closedConnected_subset_sdiff_finite hK hc hnt hF_fin
  obtain ⟨z, hzC, hzcar⟩ := BernsteinPlane.meets C
  have hzKF := hCsub hzC
  obtain ⟨n, rfl⟩ := hK_car_sub ⟨hzKF.1, hzcar⟩
  by_cases hn : n < N
  · exact hzKF.2 ⟨n, Finset.mem_range.mpr hn, rfl⟩
  · exact hδsub (hN n (not_lt.mp hn)) hzKF.1

/-! ### The converging sequence of Bernstein points in pairwise disjoint annuli -/

/-- The `n`-th open annulus around `basePlane` with radii `1 / (n + 3)` and `1 / (n + 2)`. -/
def annulus (n : ℕ) : Set (ℝ × ℝ) :=
  {q : ℝ × ℝ | 1 / ((n : ℝ) + 3) < dist q basePlane ∧ dist q basePlane < 1 / ((n : ℝ) + 2)}

private theorem isOpen_annulus (n : ℕ) : IsOpen (annulus n) :=
  (isOpen_lt continuous_const (continuous_id.dist continuous_const)).inter
    (isOpen_lt (continuous_id.dist continuous_const) continuous_const)

/-- Every annulus around `basePlane` meets `BernsteinPlane.carrier`. -/
theorem exists_seqPlane (n : ℕ) :
    ∃ q : ℝ × ℝ, q ∈ annulus n ∧ q ∈ BernsteinPlane.carrier := by
  let r : ℝ := (1 / ((n : ℝ) + 3) + 1 / ((n : ℝ) + 2)) / 2
  have hlt : (1 : ℝ) / ((n : ℝ) + 3) < 1 / ((n : ℝ) + 2) :=
    one_div_lt_one_div_of_lt (by positivity) (by linarith)
  have hr_pos : 0 < r := by positivity
  have hr_gt : 1 / ((n : ℝ) + 3) < r := by dsimp [r]; linarith
  have hr_lt : r < 1 / ((n : ℝ) + 2) := by dsimp [r]; linarith
  have hmem : (basePlane.1 + r, basePlane.2) ∈ annulus n := by
    change 1 / ((n : ℝ) + 3) < dist (basePlane.1 + r, basePlane.2) basePlane ∧
      dist (basePlane.1 + r, basePlane.2) basePlane < 1 / ((n : ℝ) + 2)
    rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq]
    have hsub : basePlane.1 + r - basePlane.1 = r := by ring
    rw [hsub, abs_of_pos hr_pos]
    exact ⟨hr_gt, hr_lt⟩
  exact BernsteinPlane.dense_carrier.inter_open_nonempty (annulus n) (isOpen_annulus n)
    ⟨(basePlane.1 + r, basePlane.2), hmem⟩

/-- The `n`-th plane point of the sequence converging to `basePlane`. -/
def seqPlane (n : ℕ) : ℝ × ℝ := (exists_seqPlane n).choose

private theorem seqPlane_mem_annulus (n : ℕ) : seqPlane n ∈ annulus n :=
  (exists_seqPlane n).choose_spec.1

/-- Each point `seqPlane n` lies in `BernsteinPlane.carrier`. -/
theorem seqPlane_mem_carrier (n : ℕ) : seqPlane n ∈ BernsteinPlane.carrier :=
  (exists_seqPlane n).choose_spec.2

/-- Each point `seqPlane n` has strictly positive second coordinate. -/
theorem seqPlane_snd_pos (n : ℕ) : 0 < (seqPlane n).2 := by
  have hlt : dist (seqPlane n) basePlane < 1 / ((n : ℝ) + 2) := (seqPlane_mem_annulus n).2
  have hle : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / 2 :=
    one_div_le_one_div_of_le (by norm_num) (by linarith)
  have hd2 : dist (seqPlane n).2 basePlane.2 < 1 / 2 :=
    (max_lt_iff.mp (by simpa [Prod.dist_eq] using hlt.trans_le hle)).2
  rw [Real.dist_eq, abs_lt] at hd2
  linarith [one_lt_basePlane_snd, hd2.1]

private theorem seqPlane_ne_basePlane (n : ℕ) : seqPlane n ≠ basePlane := by
  intro h
  have hgt : 1 / ((n : ℝ) + 3) < dist (seqPlane n) basePlane := (seqPlane_mem_annulus n).1
  rw [h, dist_self] at hgt
  have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 3) := by positivity
  linarith

private theorem mem_annulus_eq_of_mem_range {n m : ℕ} (hm : seqPlane m ∈ annulus n) : m = n := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have h1 : (m : ℝ) + 3 ≤ (n : ℝ) + 2 := by exact_mod_cast Nat.add_le_add_right hlt 2
    have h2 : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / ((m : ℝ) + 3) :=
      one_div_le_one_div_of_le (by positivity) h1
    linarith [hm.2, (seqPlane_mem_annulus m).1]
  · have h1 : (n : ℝ) + 3 ≤ (m : ℝ) + 2 := by exact_mod_cast Nat.add_le_add_right hgt 2
    have h2 : (1 : ℝ) / ((m : ℝ) + 2) ≤ 1 / ((n : ℝ) + 3) :=
      one_div_le_one_div_of_le (by positivity) h1
    linarith [hm.1, (seqPlane_mem_annulus m).2]

private theorem tendsto_seqPlane : Tendsto seqPlane atTop (𝓝 basePlane) := by
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  refine ⟨N, fun n hn ↦ ?_⟩
  have h1 : (1 : ℝ) / ((n : ℝ) + 2) < 1 / ((N : ℝ) + 1) := by
    apply one_div_lt_one_div_of_lt (by positivity)
    have : (N : ℝ) ≤ (n : ℝ) := by exact_mod_cast hn
    linarith
  exact (seqPlane_mem_annulus n).2.trans (h1.trans hN)

/-- The `n`-th point of the sequence in `Level` converging to `baseLevel`. -/
def seqLevel (n : ℕ) : Level :=
  ofCarrier (seqPlane_snd_pos n).le (seqPlane_mem_carrier n)

@[simp]
private theorem toPlane_seqLevel (n : ℕ) : toPlane (seqLevel n) = seqPlane n :=
  BernsteinTPDCorkscrew.toPlane_ofCarrier _ _

/-- The sequence `{seqLevel n | n : ℕ}` inside `Level`. -/
def seqLevelSet : Set Level := range seqLevel

/-- The sequence inside level `0` of copy `0` in `Point`. -/
def seqPoint : Set Point :=
  {x : Point | x.index = 0 ∧ x.level = 0 ∧ x.coord ∈ seqLevelSet}

/-- Ordinary points outside `seqPoint`. -/
abbrev OffSeq := {x : Point // x ∉ seqPoint}

/-- `basePt` does not lie in `seqPoint`. -/
theorem basePt_notMem_seqPoint : basePt ∉ seqPoint := by
  rintro ⟨-, -, n, hn⟩
  have h := congrArg toPlane hn
  dsimp only [basePt] at h
  rw [toPlane_seqLevel, toPlane_baseLevel] at h
  exact seqPlane_ne_basePlane n h

/-- The complement of `seqPoint` still has cardinality continuum. -/
theorem cardinal_offSeq : #OffSeq = 𝔠 := by
  apply le_antisymm
  · exact (Cardinal.mk_subtype_le _).trans cardinal_point.le
  · calc 𝔠 = #ℝ := Cardinal.mk_real.symm
      _ ≤ #OffSeq := Cardinal.mk_le_of_injective
          (f := fun r : ℝ ↦ (⟨⟨1, 0, axis r⟩, fun h ↦ one_ne_zero h.1⟩ : OffSeq))
          fun r s h ↦ BernsteinTPDCorkscrew.axis_injective
            (congrArg (fun z : OffSeq ↦ z.val.coord) h)

/-- A fixed bijection enumerating ordered pairs of points outside `seqPoint` by `ℝ`. -/
def pairsOffSeq : ℝ ≃ OffSeq × OffSeq :=
  Classical.choice (Cardinal.eq.mp (by
    rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_uzero, cardinal_offSeq,
      Cardinal.mul_eq_self Cardinal.aleph0_le_continuum]))

/-- The attachment map assigning every corkscrew's ends to points outside `seqPoint`. -/
def attachOffSeq (i : ℝ) : Point × Point :=
  ((pairsOffSeq i).1.val, (pairsOffSeq i).2.val)

/-- The underlying regular condensed corkscrew before declaring `seqSet` closed. -/
abbrev Base := Condensed attachOffSeq

/-- The sequence `seqPoint` viewed as a subset of `Base`. -/
def seqSet : Set Base := {x : Base | x.toPoint ∈ seqPoint}

private theorem basePt_notMem_seqSet : (⟨basePt⟩ : Base) ∉ seqSet :=
  basePt_notMem_seqPoint

private theorem seqLevel_slot (n : ℕ) : gluing.slot 0 (seqLevel n) = 0 :=
  slot_of_pos_snd 0 (by rw [toPlane_seqLevel]; exact seqPlane_snd_pos n)

private theorem baseLevel_slot : gluing.slot 0 baseLevel = 0 :=
  slot_of_pos_snd 0 (by rw [toPlane_baseLevel]; linarith [one_lt_basePlane_snd])

private theorem copy_chart_seqLevel (n : ℕ) :
    copy attachOffSeq 0 (gluing.chart 0 (seqLevel n)) ∈ seqSet := by
  change (⟨0, gluing.slot 0 (seqLevel n), seqLevel n⟩ : Point) ∈ seqPoint
  rw [seqLevel_slot]
  exact ⟨rfl, rfl, n, rfl⟩

private theorem copy_chart_baseLevel :
    copy attachOffSeq 0 (gluing.chart 0 baseLevel) = (⟨basePt⟩ : Base) := by
  apply Condensed.ext
  change (⟨0, gluing.slot 0 baseLevel, baseLevel⟩ : Point) = basePt
  rw [baseLevel_slot]
  rfl

private theorem copy_avoid_seqSet {i : ℝ} (hi : i ≠ 0) (t : BernsteinTPDCorkscrew.Space) :
    copy attachOffSeq i t ∉ seqSet := by
  cases t with
  | neg => exact (pairsOffSeq i).2.property
  | pos => exact (pairsOffSeq i).1.property
  | point k w => exact fun h ↦ hi h.1

private theorem tendsto_seqLevel : Tendsto seqLevel atTop (𝓝 baseLevel) := by
  let U : Set Level := {p : Level | 0 < (toPlane p).2}
  have hU_open : IsOpen U := isOpen_lt continuous_const
    (continuous_snd.comp BernsteinTPDCorkscrew.continuous_toPlane)
  have hbaseU : baseLevel ∈ U := by
    change 0 < (toPlane baseLevel).2
    rw [toPlane_baseLevel]
    linarith [one_lt_basePlane_snd]
  have hseqU (n : ℕ) : seqLevel n ∈ U := by
    change 0 < (toPlane (seqLevel n)).2
    rw [toPlane_seqLevel]
    exact seqPlane_snd_pos n
  have htendU : Tendsto (fun n : ℕ ↦ (⟨seqLevel n, hseqU n⟩ : U)) atTop
      (𝓝 (⟨baseLevel, hbaseU⟩ : U)) := by
    rw [BernsteinTPDCorkscrew.isEmbedding_toPlane_upper.isInducing.tendsto_nhds_iff]
    simpa [Function.comp_def] using tendsto_seqPlane
  exact (continuous_subtypeVal.tendsto ⟨baseLevel, hbaseU⟩).comp htendU

private theorem isClosed_insert_seqLevelSet :
    IsClosed (insert baseLevel seqLevelSet) := by
  have hcomp : IsCompact (insert baseLevel seqLevelSet) := by
    simpa [seqLevelSet] using tendsto_seqLevel.isCompact_insert_range
  exact hcomp.isClosed

private theorem isClosed_insert_seqSet :
    IsClosed (insert (⟨basePt⟩ : Base) seqSet) := by
  have heq : insert (⟨basePt⟩ : Base) seqSet =
      (copy attachOffSeq 0 ∘ gluing.chart 0) '' insert baseLevel seqLevelSet := by
    ext x
    constructor
    · rintro (rfl | hx)
      · exact ⟨baseLevel, mem_insert _ _, copy_chart_baseLevel⟩
      · obtain ⟨hi, hl, n, hn⟩ := hx
        refine ⟨seqLevel n, mem_insert_of_mem _ ⟨n, rfl⟩, ?_⟩
        apply Condensed.ext
        apply Point.ext
        · exact hi.symm
        · change gluing.slot 0 (seqLevel n) = x.toPoint.level
          rw [seqLevel_slot, hl]
        · exact hn
    · rintro ⟨p, rfl | ⟨n, rfl⟩, rfl⟩
      · exact Or.inl copy_chart_baseLevel
      · exact Or.inr (copy_chart_seqLevel n)
  rw [heq]
  exact (closedEmbedding_chart 0 0).isClosedMap _ isClosed_insert_seqLevelSet

/-- Every open neighbourhood of `seqPlane n` in `ℝ × ℝ` contains a point of `Level` outside
`seqLevelSet`. -/
private theorem exists_level_in_open_sdiff_seqLevelSet (n : ℕ) {G : Set (ℝ × ℝ)} (hG : IsOpen G)
    (hnG : seqPlane n ∈ G) :
    ∃ p : Level, toPlane p ∈ G ∧ p ∉ seqLevelSet := by
  let H : Set (ℝ × ℝ) := (G ∩ annulus n) \ {seqPlane n}
  have hH_open : IsOpen H := (hG.inter (isOpen_annulus n)).sdiff isClosed_singleton
  obtain ⟨r, hr, hrsub⟩ := Metric.isOpen_iff.mp (hG.inter (isOpen_annulus n)) (seqPlane n)
    ⟨hnG, seqPlane_mem_annulus n⟩
  have hH_ne : H.Nonempty := by
    refine ⟨((seqPlane n).1 + r / 2, (seqPlane n).2), hrsub ?_, ?_⟩
    · rw [Metric.mem_ball, Prod.dist_eq, dist_self, max_eq_left dist_nonneg, Real.dist_eq]
      have hsub : (seqPlane n).1 + r / 2 - (seqPlane n).1 = r / 2 := by ring
      rw [hsub, abs_of_pos (half_pos hr)]
      exact half_lt_self hr
    · intro heq
      have h1 := congrArg Prod.fst heq
      dsimp at h1
      linarith
  obtain ⟨q, ⟨⟨hqG, hqA⟩, hqne⟩, hqcar⟩ :=
    BernsteinPlane.dense_carrier.inter_open_nonempty H hH_open hH_ne
  have hq_pos : 0 < q.2 := by
    have hle : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / 2 :=
      one_div_le_one_div_of_le (by norm_num) (by linarith)
    have hd2 : dist q.2 basePlane.2 < 1 / 2 :=
      (max_lt_iff.mp (by simpa [Prod.dist_eq] using hqA.2.trans_le hle)).2
    rw [Real.dist_eq, abs_lt] at hd2
    linarith [one_lt_basePlane_snd, hd2.1]
  let p : Level := ofCarrier hq_pos.le hqcar
  refine ⟨p, by rwa [BernsteinTPDCorkscrew.toPlane_ofCarrier], ?_⟩
  rintro ⟨m, hm⟩
  have hmq : seqPlane m = q := by
    have h := congrArg toPlane hm
    rwa [toPlane_seqLevel, BernsteinTPDCorkscrew.toPlane_ofCarrier] at h
  have hmn : m = n := mem_annulus_eq_of_mem_range (hmq.symm ▸ hqA)
  exact hqne (hmq.symm.trans (congrArg seqPlane hmn))

/-! ### The K-modified space -/

/-- The K-modified Hewitt condensed Bernstein TPD corkscrew: the underlying set of `Base` equipped
with the finer topology in which `seqSet` is closed. -/
@[ext]
structure Space where
  /-- The underlying point of `Base`. -/
  toBase : Base

private theorem toBase_injective : Function.Injective Space.toBase :=
  fun _ _ h ↦ Space.ext h

instance : TopologicalSpace Space where
  IsOpen U := ∃ V W : Set Base, IsOpen V ∧ IsOpen W ∧
    Space.mk ⁻¹' U = V ∪ (W \ seqSet)
  isOpen_univ := ⟨univ, ∅, isOpen_univ, isOpen_empty, by simp⟩
  isOpen_inter U₁ U₂ h₁ h₂ := by
    obtain ⟨V₁, W₁, hV₁, hW₁, he₁⟩ := h₁
    obtain ⟨V₂, W₂, hV₂, hW₂, he₂⟩ := h₂
    refine ⟨V₁ ∩ V₂, (V₁ ∩ W₂) ∪ (W₁ ∩ V₂) ∪ (W₁ ∩ W₂),
      hV₁.inter hV₂, ((hV₁.inter hW₂).union (hW₁.inter hV₂)).union (hW₁.inter hW₂), ?_⟩
    rw [preimage_inter, he₁, he₂]
    ext x
    simp only [mem_inter_iff, mem_union, Set.mem_sdiff]
    tauto
  isOpen_sUnion S hS := by
    choose V W hV hW he using fun s : S ↦ hS s.val s.property
    refine ⟨⋃ s : S, V s, ⋃ s : S, W s, isOpen_iUnion hV, isOpen_iUnion hW, ?_⟩
    ext x
    simp only [mem_preimage, mem_sUnion, mem_union, Set.mem_sdiff, mem_iUnion]
    constructor
    · rintro ⟨s, hs, hx⟩
      have hx' : x ∈ V ⟨s, hs⟩ ∪ (W ⟨s, hs⟩ \ seqSet) := he ⟨s, hs⟩ ▸ hx
      rcases hx' with h | ⟨hw, hnot⟩
      · exact Or.inl ⟨⟨s, hs⟩, h⟩
      · exact Or.inr ⟨⟨⟨s, hs⟩, hw⟩, hnot⟩
    · rintro (⟨s, h⟩ | ⟨⟨s, hw⟩, hnot⟩)
      · have hmem : x ∈ Space.mk ⁻¹' s.val := (he s).symm ▸ Or.inl h
        exact ⟨s.val, s.property, hmem⟩
      · have hmem : x ∈ Space.mk ⁻¹' s.val := (he s).symm ▸ Or.inr ⟨hw, hnot⟩
        exact ⟨s.val, s.property, hmem⟩

instance : Nonempty Space := ⟨⟨⟨⟨0, 0, axis 0⟩⟩⟩⟩

instance : Nontrivial Space :=
  ⟨⟨⟨⟨⟨0, 0, axis 0⟩⟩⟩, ⟨⟨⟨0, 1, axis 0⟩⟩⟩,
    fun h ↦ (by norm_num : (0 : ℤ) ≠ 1) (congrArg (fun x ↦ x.toBase.toPoint.level) h)⟩⟩

/-- `Space` is not subsingleton. -/
theorem not_subsingleton : ¬Subsingleton Space :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-- Open sets in `Space` have the form `V ∪ (W \ seqSet)` for `Base`-open `V, W`. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ ∃ V W : Set Base, IsOpen V ∧ IsOpen W ∧
      Space.mk ⁻¹' U = V ∪ (W \ seqSet) := Iff.rfl

/-- The identity map to `Base` is continuous (the K-modified topology is finer than `Base`). -/
theorem continuous_toBase : Continuous Space.toBase :=
  continuous_def.mpr fun V hV ↦ ⟨V, ∅, hV, isOpen_empty, by ext x; simp⟩

/-- The distinguished base point `(0, 0, baseLevel)` in `Space`. -/
def origin : Space := ⟨⟨basePt⟩⟩

/-! ### Separation axioms and total path disconnectedness -/

/-- Because the topology is finer than the regular Hausdorff space `Base`, `Space` is Urysohn. -/
theorem t25Space : T25Space Space := by
  refine ⟨fun x y hxy ↦ ?_⟩
  have hne : x.toBase ≠ y.toBase := fun h ↦ hxy (Space.ext h)
  have hdisj : Disjoint ((𝓝 x.toBase).lift' closure) ((𝓝 y.toBase).lift' closure) :=
    disjoint_lift'_closure_nhds.mpr hne
  exact (tendsto_lift'_closure_nhds continuous_toBase x).disjoint hdisj
    (tendsto_lift'_closure_nhds continuous_toBase y)

/-- Being finer than the totally path disconnected space `Base`, `Space` is totally path
disconnected. -/
theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace Space := by
  let _ : TotallyPathDisconnectedSpace Base := totallyPathDisconnectedSpace_condensed
  refine ⟨fun x y hxy ↦ ?_⟩
  exact toBase_injective (TotallyPathDisconnectedSpace.eq_of_joined _ _ (hxy.map continuous_toBase))

/-- `Space` is not regular: `Space.mk '' seqSet` is closed and excludes `origin`, yet every pair
of open neighbourhoods of `origin` and `Space.mk '' seqSet` intersect. -/
theorem not_regularSpace : ¬RegularSpace Space := by
  intro hreg
  have hK_cl : IsClosed (Space.mk '' seqSet) := by
    rw [← isOpen_compl_iff]
    refine ⟨∅, univ, isOpen_empty, isOpen_univ, ?_⟩
    ext x
    simp
  have horigin_notMem : origin ∉ Space.mk '' seqSet := by
    rintro ⟨y, hy, heq⟩
    have hyeq : y = ⟨basePt⟩ := congrArg Space.toBase heq
    exact basePt_notMem_seqSet (hyeq ▸ hy)
  obtain ⟨C, hCnhds, hCcl, hCK⟩ :=
    exists_mem_nhds_isClosed_subset (hK_cl.isOpen_compl.mem_nhds horigin_notMem)
  obtain ⟨U, hUC, hUo, horiginU⟩ := mem_nhds_iff.mp hCnhds
  obtain ⟨V₁, V₂, hV₁, hV₂, hUeq⟩ := isOpen_iff.mp hUo
  obtain ⟨W₁, W₂, hW₁, hW₂, hVeq⟩ := isOpen_iff.mp hCcl.isOpen_compl
  have horigin_V : (⟨basePt⟩ : Base) ∈ V₁ ∪ V₂ := by
    have hmem : (⟨basePt⟩ : Base) ∈ V₁ ∪ (V₂ \ seqSet) := hUeq ▸ horiginU
    rcases hmem with h | ⟨h, -⟩
    · exact Or.inl h
    · exact Or.inr h
  have hseq_W₁ : seqSet ⊆ W₁ := by
    intro y hy
    have hyC : Space.mk y ∈ Cᶜ := fun h ↦ hCK h ⟨y, hy, rfl⟩
    have hmem : y ∈ W₁ ∪ (W₂ \ seqSet) := hVeq ▸ hyC
    rcases hmem with h | ⟨-, hnot⟩
    · exact h
    · exact (hnot hy).elim
  let φ : Level → Base := copy attachOffSeq 0 ∘ gluing.chart 0
  have hφ_cont : Continuous φ := (closedEmbedding_chart 0 0).continuous
  have hopen_V : IsOpen (φ ⁻¹' (V₁ ∪ V₂)) := (hV₁.union hV₂).preimage hφ_cont
  have hbase_mem : baseLevel ∈ φ ⁻¹' (V₁ ∪ V₂) := by
    simpa [φ, copy_chart_baseLevel] using horigin_V
  obtain ⟨N, hN⟩ := eventually_atTop.mp (tendsto_seqLevel.eventually (hopen_V.mem_nhds hbase_mem))
  have hn_in_V : φ (seqLevel N) ∈ V₁ ∪ V₂ := hN N le_rfl
  have hn_in_W₁ : φ (seqLevel N) ∈ W₁ := hseq_W₁ (copy_chart_seqLevel N)
  have hopen_both : IsOpen (φ ⁻¹' ((V₁ ∪ V₂) ∩ W₁)) :=
    ((hV₁.union hV₂).inter hW₁).preimage hφ_cont
  let Upper : Set Level := {p : Level | 0 < (toPlane p).2}
  have hseqU : seqLevel N ∈ Upper := by
    change 0 < (toPlane (seqLevel N)).2
    rw [toPlane_seqLevel]
    exact seqPlane_snd_pos N
  have hopen_sub : IsOpen ((Subtype.val : Upper → Level) ⁻¹' (φ ⁻¹' ((V₁ ∪ V₂) ∩ W₁))) :=
    hopen_both.preimage continuous_subtypeVal
  rw [BernsteinTPDCorkscrew.isEmbedding_toPlane_upper.isInducing.isOpen_iff] at hopen_sub
  obtain ⟨G, hG_open, hG_eq⟩ := hopen_sub
  have hnG : seqPlane N ∈ G := by
    have hmem : (⟨seqLevel N, hseqU⟩ : Upper) ∈
        (fun p : Upper ↦ toPlane p.val) ⁻¹' G :=
      hG_eq.symm ▸ ⟨hn_in_V, hn_in_W₁⟩
    simpa [toPlane_seqLevel] using hmem
  obtain ⟨q, hqG, hqnot⟩ := exists_level_in_open_sdiff_seqLevelSet N
    (hG_open.inter (isOpen_lt continuous_const continuous_snd))
    ⟨hnG, seqPlane_snd_pos N⟩
  have hq_mem : φ q ∈ (V₁ ∪ V₂) ∩ W₁ :=
    (Set.ext_iff.mp hG_eq ⟨q, hqG.2⟩).mp hqG.1
  have hq_notSeq : φ q ∉ seqSet := fun h ↦ hqnot h.2.2
  have hq_in_U : Space.mk (φ q) ∈ U := by
    change φ q ∈ Space.mk ⁻¹' U
    rw [hUeq]
    rcases hq_mem.1 with h | h
    · exact Or.inl h
    · exact Or.inr ⟨h, hq_notSeq⟩
  have hq_in_V : Space.mk (φ q) ∈ Cᶜ := by
    change φ q ∈ Space.mk ⁻¹' Cᶜ
    rw [hVeq]
    exact Or.inl hq_mem.2
  exact hq_in_V (hUC hq_in_U)

/-! ### Strong connectedness -/

private theorem continuous_mk_copy {i : ℝ} (hi : i ≠ 0) :
    Continuous (fun t : BernsteinTPDCorkscrew.Space ↦ Space.mk (copy attachOffSeq i t)) := by
  refine continuous_def.mpr fun U hU ↦ ?_
  obtain ⟨V, W, hV, hW, hUeq⟩ := isOpen_iff.mp hU
  have heq : (fun t ↦ Space.mk (copy attachOffSeq i t)) ⁻¹' U =
      copy attachOffSeq i ⁻¹' (V ∪ W) := by
    ext t
    change copy attachOffSeq i t ∈ Space.mk ⁻¹' U ↔ copy attachOffSeq i t ∈ V ∪ W
    rw [hUeq]
    have hnot := copy_avoid_seqSet hi t
    simp only [mem_union, Set.mem_sdiff, hnot, not_false_eq_true, and_true]
  rw [heq]
  exact (hV.union hW).preimage (continuous_copy i)

/-- `Space` is strongly connected: continuous real-valued functions are constant on `Space \ seqSet`
via the off-sequence corkscrew copies, and `Space \ seqSet` is dense in `Space`. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace Space := by
  refine ⟨fun f x y ↦ ?_⟩
  have hoff (u v : OffSeq) : f ⟨⟨u.val⟩⟩ = f ⟨⟨v.val⟩⟩ := by
    have hpair (a b : OffSeq) (hi : pairsOffSeq.symm (a, b) ≠ 0) :
        f ⟨⟨a.val⟩⟩ = f ⟨⟨b.val⟩⟩ := by
      let i := pairsOffSeq.symm (a, b)
      have h := BernsteinTPDCorkscrew.ideal_values_eq
        (f.comp ⟨fun t ↦ Space.mk (copy attachOffSeq i t), continuous_mk_copy hi⟩)
      change f ⟨copy attachOffSeq i .neg⟩ = f ⟨copy attachOffSeq i .pos⟩ at h
      simpa [i, copy, attachOffSeq] using h.symm
    by_cases h0 : pairsOffSeq.symm (u, v) ≠ 0
    · exact hpair u v h0
    · push Not at h0
      let S : Set ℝ := {0, u.val.index, v.val.index}
      have hex : ∃ r : ℝ, r ∉ S := by
        by_contra hall
        push Not at hall
        have huniv : S = univ := eq_univ_of_forall hall
        exact infinite_univ (huniv ▸ (by simp [S] : S.Finite))
      obtain ⟨r, hr⟩ := hex
      have hr0 : r ≠ 0 := fun h ↦ hr (by simp [S, h])
      have hru : r ≠ u.val.index := fun h ↦ hr (by simp [S, h])
      have hrv : r ≠ v.val.index := fun h ↦ hr (by simp [S, h])
      let w : OffSeq := ⟨⟨r, 0, axis 0⟩, fun h ↦ hr0 h.1⟩
      have huw : pairsOffSeq.symm (u, w) ≠ 0 := by
        intro h
        have heq := pairsOffSeq.symm.injective (h.trans h0.symm)
        exact hrv (congrArg (fun z : OffSeq ↦ z.val.index) (congrArg Prod.snd heq))
      have hwv : pairsOffSeq.symm (w, v) ≠ 0 := by
        intro h
        have heq := pairsOffSeq.symm.injective (h.trans h0.symm)
        exact hru (congrArg (fun z : OffSeq ↦ z.val.index) (congrArg Prod.fst heq))
      exact (hpair u w huw).trans (hpair w v hwv)
  have hconst (z : Space) : f z = f origin := by
    by_cases hz : z.toBase ∈ seqSet
    · obtain ⟨hi, hl, n, hn⟩ := hz
      have hzeq : z = Space.mk (copy attachOffSeq 0 (gluing.chart 0 (seqLevel n))) := by
        apply Space.ext
        apply Condensed.ext
        apply Point.ext
        · exact hi
        · change z.toBase.toPoint.level = gluing.slot 0 (seqLevel n)
          rw [seqLevel_slot, hl]
        · exact hn.symm
      have hex_k (k : ℕ) :
          ∃ p : Level, toPlane p ∈ Metric.ball (seqPlane n) (1 / ((k : ℝ) + 1)) ∩
            {q : ℝ × ℝ | 0 < q.2} ∧ p ∉ seqLevelSet :=
        exists_level_in_open_sdiff_seqLevelSet n
          (Metric.isOpen_ball.inter (isOpen_lt continuous_const continuous_snd))
          ⟨Metric.mem_ball_self (by positivity), seqPlane_snd_pos n⟩
      let pSeq (k : ℕ) : Level := (hex_k k).choose
      have hpSeq_ball (k : ℕ) : dist (toPlane (pSeq k)) (seqPlane n) < 1 / ((k : ℝ) + 1) :=
        (hex_k k).choose_spec.1.1
      have hpSeq_pos (k : ℕ) : 0 < (toPlane (pSeq k)).2 := (hex_k k).choose_spec.1.2
      have hpSeq_not (k : ℕ) : pSeq k ∉ seqLevelSet := (hex_k k).choose_spec.2
      let a (k : ℕ) : Space := Space.mk (copy attachOffSeq 0 (gluing.chart 0 (pSeq k)))
      have ha_notSeq (k : ℕ) : (a k).toBase.toPoint ∉ seqPoint := fun h ↦ hpSeq_not k h.2.2
      have hfa (k : ℕ) : f (a k) = f origin :=
        hoff ⟨(a k).toBase.toPoint, ha_notSeq k⟩ ⟨basePt, basePt_notMem_seqPoint⟩
      have htend_p : Tendsto pSeq atTop (𝓝 (seqLevel n)) := by
        let Upper : Set Level := {p : Level | 0 < (toPlane p).2}
        have hseqU : seqLevel n ∈ Upper := by
          change 0 < (toPlane (seqLevel n)).2
          rw [toPlane_seqLevel]
          exact seqPlane_snd_pos n
        have htend_plane : Tendsto (fun k ↦ toPlane (pSeq k)) atTop (𝓝 (seqPlane n)) := by
          rw [Metric.tendsto_atTop]
          intro ε hε
          obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
          refine ⟨N, fun k hk ↦ (hpSeq_ball k).trans ?_⟩
          have hle : (1 : ℝ) / ((k : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) := by
            apply one_div_le_one_div_of_le (by positivity)
            have : (N : ℝ) ≤ (k : ℝ) := by exact_mod_cast hk
            linarith
          exact hle.trans_lt hN
        have htendU : Tendsto (fun k ↦ (⟨pSeq k, hpSeq_pos k⟩ : Upper)) atTop
            (𝓝 (⟨seqLevel n, hseqU⟩ : Upper)) := by
          rw [BernsteinTPDCorkscrew.isEmbedding_toPlane_upper.isInducing.tendsto_nhds_iff]
          simpa [Function.comp_def, toPlane_seqLevel] using htend_plane
        exact (continuous_subtypeVal.tendsto ⟨seqLevel n, hseqU⟩).comp htendU
      have htend : Tendsto a atTop (𝓝 z) := by
        rw [tendsto_nhds]
        intro U hU hzU
        obtain ⟨V, W, hV, -, hUeq⟩ := isOpen_iff.mp hU
        have hz_seq : z.toBase ∈ seqSet := ⟨hi, hl, n, hn⟩
        have hzV : z.toBase ∈ V := by
          have hmem : z.toBase ∈ V ∪ (W \ seqSet) := hUeq ▸ hzU
          rcases hmem with h | ⟨-, hnot⟩
          · exact h
          · exact (hnot hz_seq).elim
        let φ : Level → Base := copy attachOffSeq 0 ∘ gluing.chart 0
        have hφ_cont : Continuous φ := (closedEmbedding_chart 0 0).continuous
        have hzeq_base : φ (seqLevel n) = z.toBase := congrArg Space.toBase hzeq.symm
        have htend_base : Tendsto (fun k ↦ (a k).toBase) atTop (𝓝 z.toBase) := by
          rw [← hzeq_base]
          exact (hφ_cont.tendsto (seqLevel n)).comp htend_p
        filter_upwards [htend_base.eventually (hV.mem_nhds hzV)] with k hk
        change (a k).toBase ∈ Space.mk ⁻¹' U
        rw [hUeq]
        exact Or.inl hk
      have hftend : Tendsto (fun k ↦ f (a k)) atTop (𝓝 (f z)) :=
        (f.continuous.tendsto z).comp htend
      have hftend' : Tendsto (fun k ↦ f (a k)) atTop (𝓝 (f origin)) := by
        simp [hfa]
      exact tendsto_nhds_unique hftend hftend'
    · exact hoff ⟨z.toBase.toPoint, hz⟩ ⟨basePt, basePt_notMem_seqPoint⟩
  exact (hconst x).trans (hconst y).symm

/-! ### Homeomorphism off the origin, countable metacompactness, and local connectedness -/

/-- Off `origin`, `Space` is homeomorphic to `Base \ {⟨basePt⟩}`, because `seqSet` is already
closed in `Base \ {⟨basePt⟩}`. -/
def complOriginHomeomorph :
    {x : Space // x ≠ origin} ≃ₜ {y : Base // y ≠ ⟨basePt⟩} where
  toFun x := ⟨x.val.toBase, fun h ↦ x.property (Space.ext h)⟩
  invFun y := ⟨⟨y.val⟩, fun h ↦ y.property (congrArg Space.toBase h)⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (continuous_toBase.comp continuous_subtypeVal).subtype_mk _
  continuous_invFun := by
    refine continuous_induced_rng.mpr (continuous_def.mpr fun U hU ↦ ?_)
    obtain ⟨V, W, hV, hW, hUeq⟩ := isOpen_iff.mp hU
    rw [isOpen_induced_iff]
    refine ⟨V ∪ (W \ insert ⟨basePt⟩ seqSet),
      hV.union (hW.sdiff isClosed_insert_seqSet), ?_⟩
    ext ⟨y, hy⟩
    change y ∈ V ∪ (W \ insert ⟨basePt⟩ seqSet) ↔ y ∈ Space.mk ⁻¹' U
    rw [hUeq]
    simp only [mem_union, Set.mem_sdiff, mem_insert_iff, hy, false_or]

/-- `Space` is countably metacompact: the open complement of `{origin}` is homeomorphic to
`Base \ {⟨basePt⟩}` (countably metacompact) and its complement `{origin}` is finite. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace Space := by
  let _ : T25Space Space := t25Space
  have hO : IsOpen ({origin}ᶜ : Set Space) := isOpen_compl_singleton
  have hcm : CountablyMetacompactSpace ({origin}ᶜ : Set Space) :=
    (Homeomorph.countablyMetacompactSpace_iff complOriginHomeomorph).mpr
      countablyMetacompactSpace_compl_basePt
  have hK : IsCountablyCompact ({origin}ᶜ : Set Space)ᶜ := by
    rw [compl_compl]
    exact isCompact_singleton.isCountablyCompact
  exact countablyMetacompactSpace_of_open_of_countablyCompact_compl hO hK

/-- For `0 < r < 1`, the open ball around `baseLevel` in `Level` minus `seqLevelSet` is
preconnected. -/
private theorem isPreconnected_ball_sdiff_seqLevelSet {r : ℝ} (hr0 : 0 < r) (hr1 : r < 1) :
    IsPreconnected ({p : Level | dist (toPlane p) basePlane < r} \ seqLevelSet) := by
  let O : Set (ℝ × ℝ) := Metric.ball basePlane r
  have hO_open : IsOpen O := Metric.isOpen_ball
  have hO_conv : Convex ℝ O := convex_ball basePlane r
  have hbaseO : basePlane ∈ O := Metric.mem_ball_self hr0
  have hpre_plane : IsPreconnected ((BernsteinPlane.carrier ∩ O) \ range seqPlane) :=
    isPreconnected_carrier_inter_open_convex_sdiff_range hO_open hO_conv basePlane_mem_carrier
      tendsto_seqPlane seqPlane_ne_basePlane
  let Upper : Set Level := {p : Level | 0 < (toPlane p).2}
  have hball_pos : ∀ q ∈ O, 0 < q.2 := by
    intro q hq
    have hd2 : dist q.2 basePlane.2 < r :=
      (max_lt_iff.mp (by simpa [O, Metric.mem_ball, Prod.dist_eq] using hq)).2
    rw [Real.dist_eq, abs_lt] at hd2
    linarith [one_lt_basePlane_snd, hd2.1]
  let S_up : Set Upper := {p : Upper | dist (toPlane p.val) basePlane < r ∧ p.val ∉ seqLevelSet}
  have himg_eq : (fun p : Upper ↦ toPlane p.val) '' S_up =
      (BernsteinPlane.carrier ∩ O) \ range seqPlane := by
    ext q
    constructor
    · rintro ⟨p, ⟨hdist, hnot⟩, rfl⟩
      refine ⟨⟨?_, hdist⟩, ?_⟩
      · have hmem := p.val.property
        rcases hmem with h0 | hcar
        · exfalso
          have hpos : 0 < (toPlane p.val).2 := p.property
          have hzero : (toPlane p.val).2 = 0 := h0
          linarith
        · exact hcar
      · rintro ⟨n, hn⟩
        apply hnot
        refine ⟨n, BernsteinTPDCorkscrew.toPlane_injective ?_⟩
        rw [toPlane_seqLevel, hn]
    · rintro ⟨⟨hqcar, hqO⟩, hqnot⟩
      have hpos : 0 < q.2 := hball_pos q hqO
      let p : Level := ofCarrier hpos.le hqcar
      have hp_pos : p ∈ Upper := by
        change 0 < (toPlane p).2
        rw [BernsteinTPDCorkscrew.toPlane_ofCarrier]
        exact hpos
      refine ⟨⟨p, hp_pos⟩, ⟨?_, ?_⟩, BernsteinTPDCorkscrew.toPlane_ofCarrier hpos.le hqcar⟩
      · change dist (toPlane p) basePlane < r
        rw [BernsteinTPDCorkscrew.toPlane_ofCarrier]
        exact hqO
      · rintro ⟨n, hn⟩
        apply hqnot
        refine ⟨n, ?_⟩
        have h := congrArg toPlane hn
        rwa [toPlane_seqLevel, BernsteinTPDCorkscrew.toPlane_ofCarrier] at h
  have hS_up_pre : IsPreconnected S_up := by
    have hpre_img : IsPreconnected ((fun p : Upper ↦ toPlane p.val) '' S_up) := by
      rw [himg_eq]
      exact hpre_plane
    exact BernsteinTPDCorkscrew.isEmbedding_toPlane_upper.isInducing.isPreconnected_image.mp
      hpre_img
  have hval_img : Subtype.val '' S_up =
      {p : Level | dist (toPlane p) basePlane < r} \ seqLevelSet := by
    ext p
    constructor
    · rintro ⟨u, ⟨hd, hnot⟩, rfl⟩
      exact ⟨hd, hnot⟩
    · rintro ⟨hd, hnot⟩
      exact ⟨⟨p, hball_pos (toPlane p) hd⟩, ⟨hd, hnot⟩, rfl⟩
  rw [← hval_img]
  exact hS_up_pre.image Subtype.val continuous_subtypeVal.continuousOn

/-- On `Base \ seqSet`, the inclusion `Space.mk : Base → Space` is continuous. -/
private theorem continuousOn_mk_compl_seqSet : ContinuousOn Space.mk seqSetᶜ := by
  rw [continuousOn_iff_continuous_domRestrict]
  refine continuous_def.mpr fun U hU ↦ ?_
  obtain ⟨V, W, hV, hW, hUeq⟩ := isOpen_iff.mp hU
  rw [isOpen_induced_iff]
  refine ⟨V ∪ W, hV.union hW, ?_⟩
  ext ⟨y, hy⟩
  change y ∈ V ∪ W ↔ y ∈ Space.mk ⁻¹' U
  rw [hUeq]
  have hnot : y ∉ seqSet := hy
  simp only [mem_union, Set.mem_sdiff, hnot, not_false_eq_true, and_true]

private theorem exists_connected_nhds_origin {O : Set Space} (hO : IsOpen O)
    (hxO : origin ∈ O) : ∃ P ∈ 𝓝 origin, IsConnected P ∧ P ⊆ O := by
  let _ : LocallyConnectedSpace BernsteinTPDCorkscrew.Space :=
    BernsteinTPDCorkscrew.locallyConnectedSpace
  obtain ⟨V₁, V₂, hV₁, hV₂, hOeq⟩ := isOpen_iff.mp hO
  let W : Set Base := V₁ ∪ V₂
  have hW_open : IsOpen W := hV₁.union hV₂
  have hbase_W : (⟨basePt⟩ : Base) ∈ W := by
    have hmem : (⟨basePt⟩ : Base) ∈ V₁ ∪ (V₂ \ seqSet) := hOeq ▸ hxO
    rcases hmem with h | ⟨h, -⟩
    · exact Or.inl h
    · exact Or.inr h
  have hW_sub : W \ seqSet ⊆ Space.mk ⁻¹' O := by
    rintro y ⟨h1 | h2, hnot⟩
    · exact hOeq ▸ Or.inl h1
    · exact hOeq ▸ Or.inr ⟨h2, hnot⟩
  let φ : Level → Base := copy attachOffSeq 0 ∘ gluing.chart 0
  have hφ_cont : Continuous φ := (closedEmbedding_chart 0 0).continuous
  let Upper : Set Level := {p : Level | 0 < (toPlane p).2}
  have hbaseU : baseLevel ∈ Upper := by
    change 0 < (toPlane baseLevel).2
    rw [toPlane_baseLevel]
    linarith [one_lt_basePlane_snd]
  have hopen_sub : IsOpen ((Subtype.val : Upper → Level) ⁻¹' (φ ⁻¹' W)) :=
    (hW_open.preimage hφ_cont).preimage continuous_subtypeVal
  rw [BernsteinTPDCorkscrew.isEmbedding_toPlane_upper.isInducing.isOpen_iff] at hopen_sub
  obtain ⟨G, hG_open, hG_eq⟩ := hopen_sub
  have hbaseG : basePlane ∈ G := by
    have hmem : (⟨baseLevel, hbaseU⟩ : Upper) ∈ (fun p : Upper ↦ toPlane p.val) ⁻¹' G :=
      hG_eq.symm ▸ (by simpa [φ, copy_chart_baseLevel] using hbase_W)
    simpa [toPlane_baseLevel] using hmem
  obtain ⟨r₀, hr₀, hr₀sub⟩ := Metric.isOpen_iff.mp hG_open basePlane hbaseG
  let r : ℝ := min (r₀ / 2) (1 / 2)
  have hr_pos : 0 < r := lt_min (half_pos hr₀) (by norm_num)
  have hr_lt_r₀ : r < r₀ := (min_le_left _ _).trans_lt (half_lt_self hr₀)
  have hr_lt_one : r < 1 := (min_le_right _ _).trans_lt (by norm_num)
  let B_lev : Set Level := {p : Level | dist (toPlane p) basePlane < r}
  have hB_open_lev : IsOpen B_lev :=
    isOpen_lt (BernsteinTPDCorkscrew.continuous_toPlane.dist continuous_const) continuous_const
  have hB_pos : ∀ p ∈ B_lev, 0 < (toPlane p).2 := by
    intro p hp
    have hd : dist (toPlane p).2 basePlane.2 < r :=
      (max_lt_iff.mp (by simpa [B_lev, Prod.dist_eq] using hp)).2
    rw [Real.dist_eq, abs_lt] at hd
    linarith [one_lt_basePlane_snd, hd.1]
  have hB_disjH : Disjoint B_lev gluing.H := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have hpos := hB_pos p hp
    rw [← hpx, BernsteinTPDCorkscrew.toPlane_axis] at hpos
    exact lt_irrefl 0 hpos
  have hB_disjK : Disjoint B_lev gluing.K := by
    refine disjoint_left.mpr ?_
    rintro p hp ⟨x, -, hpx⟩
    have hpos := hB_pos p hp
    rw [← hpx, BernsteinTPDCorkscrew.toPlane_axis] at hpos
    exact lt_irrefl 0 hpos
  have hB_W : ∀ p ∈ B_lev, φ p ∈ W := fun p hp ↦
    (Set.ext_iff.mp hG_eq ⟨p, hB_pos p hp⟩).mp (hr₀sub (lt_trans hp hr_lt_r₀))
  let B_T : Set BernsteinTPDCorkscrew.Space := gluing.chart 0 '' B_lev
  have hBT_open : IsOpen B_T := gluing.isOpen_chart_image hB_open_lev hB_disjH hB_disjK 0
  let C : Set Base := connectedComponentIn (W \ seqSet) ⟨basePt⟩
  let A_r : Set Base := {y : Base | y ∈ seqSet ∧ dist (toPlane y.toPoint.coord) basePlane < r}
  let W₀ : Set Base := C ∪ A_r
  have hB_img_sub_C : φ '' (B_lev \ seqLevelSet) ⊆ C := by
    have hpre : IsPreconnected (φ '' (B_lev \ seqLevelSet)) :=
      (isPreconnected_ball_sdiff_seqLevelSet hr_pos hr_lt_one).image φ hφ_cont.continuousOn
    have hbase_mem : (⟨basePt⟩ : Base) ∈ φ '' (B_lev \ seqLevelSet) := by
      refine ⟨baseLevel, ⟨?_, fun h ↦ basePt_notMem_seqPoint ⟨rfl, rfl, h⟩⟩, copy_chart_baseLevel⟩
      change dist (toPlane baseLevel) basePlane < r
      rw [toPlane_baseLevel, dist_self]
      exact hr_pos
    have hsub_WS : φ '' (B_lev \ seqLevelSet) ⊆ W \ seqSet := by
      rintro _ ⟨q, ⟨hqB, hqnot⟩, rfl⟩
      exact ⟨hB_W q hqB, fun hqseq ↦ hqnot hqseq.2.2⟩
    exact hpre.subset_connectedComponentIn hbase_mem hsub_WS
  have hBT_sub : B_T ⊆ copy attachOffSeq 0 ⁻¹' W₀ := by
    rintro _ ⟨p, hp, rfl⟩
    by_cases hpseq : p ∈ seqLevelSet
    · refine Or.inr ⟨?_, hp⟩
      obtain ⟨n, rfl⟩ := hpseq
      exact copy_chart_seqLevel n
    · exact Or.inl (hB_img_sub_C ⟨p, ⟨hp, hpseq⟩, rfl⟩)
  have hW₀_open : IsOpen W₀ := by
    apply HewittBernsteinTPD.isOpen_iff.mpr
    intro i
    apply isOpen_iff_mem_nhds.mpr
    intro w hw
    by_cases hi : i = 0
    · subst hi
      by_cases hwB : w ∈ B_T
      · exact mem_of_superset (hBT_open.mem_nhds hwB) hBT_sub
      · have hwC : copy attachOffSeq 0 w ∈ C := by
          rcases hw with hc | ha
          · exact hc
          · exfalso
            apply hwB
            cases w with
            | neg => exact ((pairsOffSeq 0).2.property ha.1).elim
            | pos => exact ((pairsOffSeq 0).1.property ha.1).elim
            | point k p =>
              obtain ⟨-, hl, hseq⟩ := ha.1
              change k = 0 at hl
              subst hl
              refine ⟨p, ha.2, ?_⟩
              change gluing.chart 0 p = DoubleJones.Space.point 0 p
              simp only [DoubleJones.Data.chart, DoubleJones.Space.point.injEq, and_true]
              exact slot_of_pos_snd 0 (hB_pos p ha.2)
        have hw_WS : copy attachOffSeq 0 w ∈ W \ seqSet := connectedComponentIn_subset _ _ hwC
        let E_T : Set BernsteinTPDCorkscrew.Space :=
          gluing.chart 0 '' insert baseLevel seqLevelSet
        have hET_cl : IsClosed E_T :=
          (gluing.closedEmbedding_chart 0).isClosedMap _ isClosed_insert_seqLevelSet
        have hseq_sub_ET : copy attachOffSeq 0 ⁻¹' seqSet ⊆ E_T := by
          intro t ht
          cases t with
          | neg => exact ((pairsOffSeq 0).2.property ht).elim
          | pos => exact ((pairsOffSeq 0).1.property ht).elim
          | point k p =>
            obtain ⟨-, hl, n, hn⟩ := ht
            change k = 0 at hl
            subst hl
            refine ⟨seqLevel n, mem_insert_of_mem _ ⟨n, rfl⟩, ?_⟩
            change gluing.chart 0 (seqLevel n) = DoubleJones.Space.point 0 p
            simp only [DoubleJones.Data.chart, seqLevel_slot, DoubleJones.Space.point.injEq,
              true_and]
            exact hn
        have hw_notET : w ∉ E_T := by
          rintro ⟨p, rfl | ⟨n, rfl⟩, rfl⟩
          · apply hwB
            refine ⟨baseLevel, ?_, rfl⟩
            change dist (toPlane baseLevel) basePlane < r
            rw [toPlane_baseLevel, dist_self]
            exact hr_pos
          · exact hw_WS.2 (copy_chart_seqLevel n)
        have hopen_loc : IsOpen ((copy attachOffSeq 0 ⁻¹' W) \ E_T) :=
          (hW_open.preimage (continuous_copy 0)).sdiff hET_cl
        obtain ⟨V, ⟨hVo, hwV, hVc⟩, hVsub⟩ :=
          (LocallyConnectedSpace.open_connected_basis w).mem_iff.mp
            (hopen_loc.mem_nhds ⟨hw_WS.1, hw_notET⟩)
        refine mem_of_superset (hVo.mem_nhds hwV) fun z hz ↦ Or.inl ?_
        have himg_pre : IsPreconnected (copy attachOffSeq 0 '' V) :=
          hVc.isPreconnected.image (copy attachOffSeq 0) (continuous_copy 0).continuousOn
        have himg_sub : copy attachOffSeq 0 '' V ⊆ W \ seqSet := by
          rintro _ ⟨u, hu, rfl⟩
          exact ⟨(hVsub hu).1, fun huseq ↦ (hVsub hu).2 (hseq_sub_ET huseq)⟩
        have hcomp_eq : connectedComponentIn (W \ seqSet) (copy attachOffSeq 0 w) = C :=
          (connectedComponentIn_eq hwC).symm
        rw [← hcomp_eq]
        exact himg_pre.subset_connectedComponentIn ⟨w, hwV, rfl⟩ himg_sub ⟨z, hz, rfl⟩
    · have hwC : copy attachOffSeq i w ∈ C := by
        rcases hw with hc | ha
        · exact hc
        · exact (copy_avoid_seqSet hi w ha.1).elim
      have hwW : copy attachOffSeq i w ∈ W := (connectedComponentIn_subset _ _ hwC).1
      obtain ⟨V, ⟨hVo, hwV, hVc⟩, hVW⟩ :=
        (LocallyConnectedSpace.open_connected_basis w).mem_iff.mp
          ((hW_open.preimage (continuous_copy i)).mem_nhds hwW)
      refine mem_of_superset (hVo.mem_nhds hwV) fun z hz ↦ Or.inl ?_
      have himg_pre : IsPreconnected (copy attachOffSeq i '' V) :=
        hVc.isPreconnected.image (copy attachOffSeq i) (continuous_copy i).continuousOn
      have himg_sub : copy attachOffSeq i '' V ⊆ W \ seqSet := by
        rintro _ ⟨u, hu, rfl⟩
        exact ⟨hVW hu, copy_avoid_seqSet hi u⟩
      have hcomp_eq : connectedComponentIn (W \ seqSet) (copy attachOffSeq i w) = C :=
        (connectedComponentIn_eq hwC).symm
      rw [← hcomp_eq]
      exact himg_pre.subset_connectedComponentIn ⟨w, hwV, rfl⟩ himg_sub ⟨z, hz, rfl⟩
  have hC_sub_WS : C ⊆ W \ seqSet := connectedComponentIn_subset _ _
  have hW₀_diff : W₀ \ seqSet = C := by
    ext y
    constructor
    · rintro ⟨hc | ha, hnot⟩
      · exact hc
      · exact (hnot ha.1).elim
    · intro hc
      exact ⟨Or.inl hc, (hC_sub_WS hc).2⟩
  have hC_open : IsOpen (Space.mk '' C) := by
    refine ⟨∅, W₀, isOpen_empty, hW₀_open, ?_⟩
    ext y
    simp [hW₀_diff]
  have horigin_C : origin ∈ Space.mk '' C :=
    ⟨⟨basePt⟩, mem_connectedComponentIn ⟨hbase_W, basePt_notMem_seqSet⟩, rfl⟩
  have hC_conn : IsConnected (Space.mk '' C) := by
    refine ⟨⟨origin, horigin_C⟩, ?_⟩
    exact isPreconnected_connectedComponentIn.image Space.mk
      (continuousOn_mk_compl_seqSet.mono fun y hy ↦ (hC_sub_WS hy).2)
  refine ⟨Space.mk '' C, hC_open.mem_nhds horigin_C, hC_conn, ?_⟩
  rintro _ ⟨y, hy, rfl⟩
  exact hW_sub (hC_sub_WS hy)

/-- `Space` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace Space := by
  let _ : T25Space Space := t25Space
  rw [locallyConnectedSpace_iff_connected_subsets]
  intro x U hU
  obtain ⟨O, hOU, hO, hxO⟩ := mem_nhds_iff.mp hU
  by_cases hx0 : x ≠ origin
  · let _ : LocallyConnectedSpace {z : Base // z ≠ ⟨basePt⟩} :=
      isOpen_compl_singleton.isOpenEmbedding_subtypeVal.locallyConnectedSpace
    let _ : LocallyConnectedSpace {z : Space // z ≠ origin} :=
      complOriginHomeomorph.isOpenEmbedding.locallyConnectedSpace
    let x' : {z : Space // z ≠ origin} := ⟨x, hx0⟩
    have hO' : Subtype.val ⁻¹' O ∈ 𝓝 x' :=
      (hO.preimage continuous_subtypeVal).mem_nhds hxO
    obtain ⟨V, ⟨hVo, hx'V, hVc⟩, hVO⟩ :=
      (LocallyConnectedSpace.open_connected_basis x').mem_iff.mp hO'
    have hval_open : IsOpenEmbedding (Subtype.val : {z : Space // z ≠ origin} → Space) :=
      isOpen_compl_singleton.isOpenEmbedding_subtypeVal
    refine ⟨Subtype.val '' V, (hval_open.isOpenMap _ hVo).mem_nhds ⟨x', hx'V, rfl⟩,
      hVc.isPreconnected.image Subtype.val continuous_subtypeVal.continuousOn, ?_⟩
    rintro _ ⟨z, hz, rfl⟩
    exact hOU (hVO hz)
  · push Not at hx0
    subst hx0
    obtain ⟨P, hPnhds, hPc, hPO⟩ := exists_connected_nhds_origin hO hxO
    exact ⟨P, hPnhds, hPc.isPreconnected, hPO.trans hOU⟩

end TopologyByExample.KModifiedHewittBernsteinTPD

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.KnasterDeletedCorkscrewBouquet
section _Consolidated_008

/-!
# The Knaster–Kuratowski bouquet over the deleted Tychonoff corkscrew

Applying `KnasterDowkerBouquet` to the deleted Tychonoff corkscrew yields a ZFC example of a
Hausdorff, regular, functionally Hausdorff, countably metacompact space with a dispersion point
that is neither completely regular, strongly connected, nor locally connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The Knaster–Kuratowski bouquet over the deleted Tychonoff corkscrew. -/
abbrev KnasterDeletedCorkscrewBouquet : Type :=
  KnasterDowkerBouquet DeletedTychonoffCorkscrew.Space

namespace KnasterDeletedCorkscrewBouquet

/-- `KnasterDeletedCorkscrewBouquet` is nonempty. -/
theorem nonempty : Nonempty KnasterDeletedCorkscrewBouquet := inferInstance

/-- `KnasterDeletedCorkscrewBouquet` is nontrivial. -/
theorem nontrivial : Nontrivial KnasterDeletedCorkscrewBouquet := inferInstance

/-- `KnasterDeletedCorkscrewBouquet` is Hausdorff. -/
theorem t2Space : T2Space KnasterDeletedCorkscrewBouquet := inferInstance

/-- `KnasterDeletedCorkscrewBouquet` is regular. -/
theorem regularSpace : RegularSpace KnasterDeletedCorkscrewBouquet := inferInstance

/-- `KnasterDeletedCorkscrewBouquet` is functionally Hausdorff. -/
theorem functionallyHausdorffSpace :
    FunctionallyHausdorffSpace KnasterDeletedCorkscrewBouquet := by
  have : TotallySeparatedSpace DeletedTychonoffCorkscrew.Space :=
    DeletedTychonoffCorkscrew.totallySeparatedSpace
  exact inferInstance

/-- `KnasterDeletedCorkscrewBouquet` is not completely regular. -/
theorem not_completelyRegularSpace : ¬CompletelyRegularSpace KnasterDeletedCorkscrewBouquet :=
  KnasterDowkerBouquet.not_completelyRegularSpace_of_not
    DeletedTychonoffCorkscrew.not_completelyRegularSpace

/-- `KnasterDeletedCorkscrewBouquet` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace KnasterDeletedCorkscrewBouquet := by
  have : CountablyMetacompactSpace DeletedTychonoffCorkscrew.Space :=
    DeletedTychonoffCorkscrew.countablyMetacompactSpace
  exact inferInstance

/-- `KnasterDeletedCorkscrewBouquet` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint KnasterDeletedCorkscrewBouquet := by
  have : TotallySeparatedSpace DeletedTychonoffCorkscrew.Space :=
    DeletedTychonoffCorkscrew.totallySeparatedSpace
  exact inferInstance

/-- `KnasterDeletedCorkscrewBouquet` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace KnasterDeletedCorkscrewBouquet :=
  KnasterDowkerBouquet.not_stronglyConnectedSpace

/-- `KnasterDeletedCorkscrewBouquet` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace KnasterDeletedCorkscrewBouquet :=
  KnasterDowkerBouquet.not_locallyConnectedSpace

end KnasterDeletedCorkscrewBouquet

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.KnasterDeletedPlankBouquet
section _Consolidated_009

/-!
# The Knaster–Kuratowski bouquet over the deleted Tychonoff plank

Applying `KnasterDowkerBouquet` to the deleted Tychonoff plank yields a ZFC example of a
Hausdorff, completely regular, countably metacompact space with a dispersion point that is neither
normal, strongly connected, nor locally connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The Knaster–Kuratowski bouquet over the deleted Tychonoff plank. -/
abbrev KnasterDeletedPlankBouquet : Type := KnasterDowkerBouquet DeletedTychonoffPlank

namespace KnasterDeletedPlankBouquet

/-- `KnasterDeletedPlankBouquet` is nonempty. -/
theorem nonempty : Nonempty KnasterDeletedPlankBouquet := inferInstance

/-- `KnasterDeletedPlankBouquet` is nontrivial. -/
theorem nontrivial : Nontrivial KnasterDeletedPlankBouquet := inferInstance

/-- `KnasterDeletedPlankBouquet` is Hausdorff. -/
theorem t2Space : T2Space KnasterDeletedPlankBouquet := inferInstance

/-- `KnasterDeletedPlankBouquet` is completely regular. -/
theorem completelyRegularSpace : CompletelyRegularSpace KnasterDeletedPlankBouquet := by
  have : WeaklyLocallyCompactSpace DeletedTychonoffPlank :=
    DeletedTychonoffPlank.weaklyLocallyCompactSpace
  have : RegularSpace DeletedTychonoffPlank := inferInstance
  have : CompletelyRegularSpace DeletedTychonoffPlank :=
    completelyRegularSpace_of_regularSpace_of_weaklyLocallyCompactSpace
  exact inferInstance

/-- `KnasterDeletedPlankBouquet` is not normal. -/
theorem not_normalSpace : ¬NormalSpace KnasterDeletedPlankBouquet :=
  KnasterDowkerBouquet.not_normalSpace_of_not DeletedTychonoffPlank.not_normalSpace

/-- `KnasterDeletedPlankBouquet` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace KnasterDeletedPlankBouquet := by
  have : CountablyMetacompactSpace DeletedTychonoffPlank :=
    DeletedTychonoffPlank.countablyMetacompactSpace
  exact inferInstance

/-- `KnasterDeletedPlankBouquet` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint KnasterDeletedPlankBouquet := by
  have : TotallySeparatedSpace DeletedTychonoffPlank :=
    DeletedTychonoffPlank.totallySeparatedSpace
  exact inferInstance

/-- `KnasterDeletedPlankBouquet` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace KnasterDeletedPlankBouquet :=
  KnasterDowkerBouquet.not_stronglyConnectedSpace

/-- `KnasterDeletedPlankBouquet` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace KnasterDeletedPlankBouquet :=
  KnasterDowkerBouquet.not_locallyConnectedSpace

end KnasterDeletedPlankBouquet

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.KnasterTychonoffCorkscrewBouquet
section _Consolidated_010

/-!
# The Knaster–Kuratowski bouquet over the Tychonoff corkscrew

Applying `KnasterDowkerBouquet` to the Tychonoff corkscrew yields a ZFC example of a Hausdorff,
regular, countably metacompact space with a dispersion point that is neither functionally
Hausdorff, strongly connected, nor locally connected.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The Knaster–Kuratowski bouquet over the Tychonoff corkscrew. -/
abbrev KnasterTychonoffCorkscrewBouquet : Type :=
  KnasterDowkerBouquet TychonoffCorkscrew.Space

namespace KnasterTychonoffCorkscrewBouquet

/-- `KnasterTychonoffCorkscrewBouquet` is nonempty. -/
theorem nonempty : Nonempty KnasterTychonoffCorkscrewBouquet := inferInstance

/-- `KnasterTychonoffCorkscrewBouquet` is nontrivial. -/
theorem nontrivial : Nontrivial KnasterTychonoffCorkscrewBouquet := inferInstance

/-- `KnasterTychonoffCorkscrewBouquet` is Hausdorff. -/
theorem t2Space : T2Space KnasterTychonoffCorkscrewBouquet := inferInstance

/-- `KnasterTychonoffCorkscrewBouquet` is regular. -/
theorem regularSpace : RegularSpace KnasterTychonoffCorkscrewBouquet := inferInstance

/-- `KnasterTychonoffCorkscrewBouquet` is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace :
    ¬FunctionallyHausdorffSpace KnasterTychonoffCorkscrewBouquet :=
  KnasterDowkerBouquet.not_functionallyHausdorffSpace_of_not
    TychonoffCorkscrew.not_functionallyHausdorffSpace

/-- `KnasterTychonoffCorkscrewBouquet` is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace KnasterTychonoffCorkscrewBouquet := by
  have : CountablyMetacompactSpace TychonoffCorkscrew.Space :=
    TychonoffCorkscrew.countablyMetacompactSpace
  exact inferInstance

/-- `KnasterTychonoffCorkscrewBouquet` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint KnasterTychonoffCorkscrewBouquet := by
  have : ScatteredSpace TychonoffCorkscrew.Space := TychonoffCorkscrew.scatteredSpace
  exact inferInstance

/-- `KnasterTychonoffCorkscrewBouquet` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace KnasterTychonoffCorkscrewBouquet :=
  KnasterDowkerBouquet.not_stronglyConnectedSpace

/-- `KnasterTychonoffCorkscrewBouquet` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace KnasterTychonoffCorkscrewBouquet :=
  KnasterDowkerBouquet.not_locallyConnectedSpace

end KnasterTychonoffCorkscrewBouquet

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.NonHausdorffBiconnectedAndDispersion
section _Consolidated_011

/-!
# Basic cluster-B constructions: `DispersionTailNat`, `MillerTwoLimitMadPsi`, and
`CircleDoubledSequence`

This file provides three space profiles for the 30-property study:

1. `TopologyByExample.DispersionTailNat := DispersionTail ℕ` (ZFC):
   `T₀`, not `T₁`, not normal, not compact, not paracompact, countably metacompact, connected,
   biconnected with a dispersion point, strongly connected, scattered, neither locally connected
   nor path connected.
2. `TopologyByExample.MillerTwoLimitMadPsi hCH` (under CH):
   `MillerAttach hCH (TwoLimitSequence ⊕ MADPsiSpace)`: `T₁`, not Hausdorff, not compact, not
   paracompact, countably metacompact, connected, dispersion-free biconnected, not strongly
   connected, totally path disconnected.
3. Additional theorems for `TopologyByExample.CircleDoubledSequence` (already defined in
   `HewittStarDoubledCircle.lean`): arc connected, not locally arc connected, and not strongly
   connected (combining with its existing `T₁`, `¬T₂`, compact, locally path connected profile).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped Cardinal unitInterval

namespace TopologyByExample

/-! ### 1. `DispersionTailNat`: `DispersionTail ℕ` -/

/-- The dispersion tail over discrete `ℕ`. -/
abbrev DispersionTailNat : Type :=
  DispersionTail ℕ

namespace DispersionTailNat

/-- `DispersionTailNat` is nonempty. -/
theorem nonempty : Nonempty DispersionTailNat := inferInstance

/-- `DispersionTailNat` is nontrivial. -/
theorem nontrivial : Nontrivial DispersionTailNat := inferInstance

/-- `DispersionTailNat` is `T₀`. -/
theorem t0Space : T0Space DispersionTailNat := inferInstance

/-- `DispersionTailNat` is not `T₁`. -/
theorem not_t1Space : ¬T1Space DispersionTailNat := DispersionTail.not_t1Space

/-- `DispersionTailNat` is not normal. -/
theorem not_normalSpace : ¬NormalSpace DispersionTailNat := DispersionTail.not_normalSpace

/-- `DispersionTailNat` has a closed point. -/
theorem hasClosedPoint : HasClosedPoint DispersionTailNat := inferInstance

/-- `DispersionTailNat` is strongly connected. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace DispersionTailNat := inferInstance

/-- `DispersionTailNat` has a dispersion point. -/
theorem hasDispersionPoint : HasDispersionPoint DispersionTailNat := inferInstance

/-- `DispersionTailNat` is scattered. -/
theorem scatteredSpace : ScatteredSpace DispersionTailNat := by
  have hnat : ScatteredSpace ℕ := scatteredSpace_iff_exists_isolated.mpr fun s ⟨n, hn⟩ ↦
    ⟨n, hn, {n}, (isOpen_discrete _).mem_nhds rfl, inter_subset_left⟩
  exact DispersionTail.scatteredSpace_iff.mpr hnat

/-- `DispersionTailNat` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DispersionTailNat :=
  DispersionTail.not_locallyConnectedSpace

/-- `DispersionTailNat` is not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace DispersionTailNat :=
  DispersionTail.not_pathPreconnectedSpace

/-- `DispersionTailNat` is not compact, as discrete `ℕ` embeds as a closed subspace. -/
theorem not_compactSpace : ¬CompactSpace DispersionTailNat := by
  intro hc
  have hnat : CompactSpace ℕ := DispersionTail.isClosedEmbedding_lim.compactSpace
  exact not_compactSpace_iff.mpr (inferInstance : NoncompactSpace ℕ) hnat

/-- `DispersionTailNat` is not paracompact: every open neighbourhood of `apex` contains all
isolated points `iso n k`, hence meets every open set covering any `lim n`. -/
theorem not_paracompactSpace : ¬ParacompactSpace DispersionTailNat := by
  intro hp
  let U₀ : Set DispersionTailNat := {x | match x with | .lim _ => False | _ => True}
  let Un (n : ℕ) : Set DispersionTailNat :=
    {x | match x with | .iso m _ => m = n | .lim m => m = n | .apex => False}
  have hU₀o : IsOpen U₀ := by
    rw [DispersionTail.isOpen_iff]
    exact ⟨fun _ h ↦ h.elim, fun _ _ _ ↦ trivial⟩
  have hUno (n : ℕ) : IsOpen (Un n) := by
    rw [DispersionTail.isOpen_iff]
    refine ⟨fun r hr ↦ ?_, fun h ↦ h.elim⟩
    have hrn : r = n := hr
    subst hrn
    exact ⟨{r}, isOpen_discrete _, rfl, fun r' hr' ↦ hr', 0, fun r' hr' _ _ ↦ hr'⟩
  let 𝒰 : Set (Set DispersionTailNat) := insert U₀ (range Un)
  have h𝒰o : ∀ u ∈ 𝒰, IsOpen u := by
    rintro u (rfl | ⟨n, rfl⟩)
    · exact hU₀o
    · exact hUno n
  have h𝒰cov : ⋃₀ 𝒰 = univ := by
    apply eq_univ_of_forall
    intro x
    cases x with
    | iso n k => exact mem_sUnion.mpr ⟨U₀, mem_insert _ _, trivial⟩
    | apex => exact mem_sUnion.mpr ⟨U₀, mem_insert _ _, trivial⟩
    | lim n => exact mem_sUnion.mpr ⟨Un n, mem_insert_of_mem _ (mem_range_self n), rfl⟩
  obtain ⟨𝒱, h𝒱o, h𝒱cov, h𝒱lf, h𝒱ref⟩ :=
    paracompactSpace_iff_sets.mp hp 𝒰 h𝒰o h𝒰cov
  obtain ⟨N, hNnhds, hNfin⟩ := h𝒱lf DispersionTail.apex
  obtain ⟨O, hON, hOo, hapexO⟩ := mem_nhds_iff.mp hNnhds
  have hisoO : ∀ n k : ℕ, DispersionTail.iso n k ∈ O := (DispersionTail.isOpen_iff.mp hOo).2 hapexO
  have hpick : ∀ n : ℕ, ∃ v ∈ 𝒱, DispersionTail.lim n ∈ v :=
    fun n ↦ mem_sUnion.mp (h𝒱cov ▸ mem_univ (DispersionTail.lim n))
  choose v hv_mem hv_lim using hpick
  have hv_inj : Function.Injective v := by
    intro m n hmn
    obtain ⟨u, hu𝒰, hvu⟩ := h𝒱ref (v m) (hv_mem m)
    rcases hu𝒰 with rfl | ⟨k, rfl⟩
    · exact (hvu (hv_lim m)).elim
    · have hm : m = k := hvu (hv_lim m)
      have hn : n = k := hvu (hmn ▸ hv_lim n)
      exact hm.trans hn.symm
  have hv_meets : ∀ n : ℕ, (v n ∩ N).Nonempty := by
    intro n
    obtain ⟨V, -, hrV, -, m, hiso⟩ :=
      (DispersionTail.isOpen_iff.mp (h𝒱o (v n) (hv_mem n))).1 n (hv_lim n)
    exact ⟨DispersionTail.iso n m, hiso n hrV m le_rfl, hON (hisoO n m)⟩
  let g : ℕ → 𝒱 := fun n ↦ ⟨v n, hv_mem n⟩
  have hg_inj : Function.Injective g := fun m n h ↦ hv_inj (congrArg Subtype.val h)
  have hinf : (range g).Infinite := infinite_range_of_injective hg_inj
  have hsub : range g ⊆ {w : 𝒱 | (w.val ∩ N).Nonempty} := by
    rintro _ ⟨n, rfl⟩
    exact hv_meets n
  exact hinf (hNfin.subset hsub)

/-- `DispersionTailNat` is countably metacompact (indeed metacompact). -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace DispersionTailNat := by
  classical
  refine ⟨fun 𝒰 _ h𝒰o h𝒰cov ↦ ?_⟩
  obtain ⟨U₀, hU₀𝒰, hapex₀⟩ := mem_sUnion.mp (h𝒰cov ▸ mem_univ DispersionTail.apex)
  have hpick : ∀ n : ℕ, ∃ U ∈ 𝒰, DispersionTail.lim n ∈ U :=
    fun n ↦ mem_sUnion.mp (h𝒰cov ▸ mem_univ (DispersionTail.lim n))
  choose U hU𝒰 hUlim using hpick
  have htail (n : ℕ) : ∃ m : ℕ, ∀ k ≥ m, DispersionTail.iso n k ∈ U n := by
    obtain ⟨V, -, hrV, -, m, hiso⟩ := (DispersionTail.isOpen_iff.mp (h𝒰o _ (hU𝒰 n))).1 n (hUlim n)
    exact ⟨m, fun k hk ↦ hiso n hrV k hk⟩
  choose m hm using htail
  let W (n : ℕ) : Set DispersionTailNat :=
    {x | x = DispersionTail.lim n ∨ ∃ k ≥ m n, x = DispersionTail.iso n k}
  have hWo (n : ℕ) : IsOpen (W n) := by
    rw [DispersionTail.isOpen_iff]
    refine ⟨fun r hr ↦ ?_, fun h ↦ by rcases h with h | ⟨_, -, h⟩ <;> cases h⟩
    rcases hr with h | ⟨_, -, h⟩
    · have hrn : r = n := by cases h; rfl
      subst hrn
      exact ⟨{r}, isOpen_discrete _, rfl, fun r' hr' ↦ Or.inl (congrArg _ hr'),
        m r, fun r' hr' k hk ↦ Or.inr ⟨k, hk, congrArg (fun a ↦ DispersionTail.iso a k) hr'⟩⟩
    · cases h
  have hWsub (n : ℕ) : W n ⊆ U n := by
    rintro x (rfl | ⟨k, hk, rfl⟩)
    · exact hUlim n
    · exact hm n k hk
  let 𝒱 : Set (Set DispersionTailNat) := insert U₀ (range W)
  refine ⟨𝒱, ?_, ?_, ?_, ?_⟩
  · rintro v (hv | ⟨n, rfl⟩)
    · exact hv ▸ h𝒰o U₀ hU₀𝒰
    · exact hWo n
  · apply eq_univ_of_forall
    intro x
    cases x with
    | apex => exact mem_sUnion.mpr ⟨U₀, mem_insert _ _, hapex₀⟩
    | iso n k =>
      exact mem_sUnion.mpr ⟨U₀, mem_insert _ _,
        (DispersionTail.isOpen_iff.mp (h𝒰o U₀ hU₀𝒰)).2 hapex₀ n k⟩
    | lim n => exact mem_sUnion.mpr ⟨W n, mem_insert_of_mem _ (mem_range_self n), Or.inl rfl⟩
  · intro x
    cases x with
    | apex =>
      have hsub : Subtype.val '' {v : 𝒱 | DispersionTail.apex ∈ v.val} ⊆ {U₀} := by
        rintro _ ⟨⟨v, hv⟩, hap, rfl⟩
        rcases hv with rfl | ⟨n, rfl⟩
        · exact mem_singleton _
        · rcases hap with h | ⟨_, -, h⟩ <;> cases h
      exact Finite.of_finite_image ((finite_singleton U₀).subset hsub) Subtype.val_injective.injOn
    | lim n =>
      have hsub : Subtype.val '' {v : 𝒱 | DispersionTail.lim n ∈ v.val} ⊆ {U₀, W n} := by
        rintro _ ⟨⟨v, hv⟩, hlim, rfl⟩
        rcases hv with rfl | ⟨k, rfl⟩
        · exact Or.inl rfl
        · rcases hlim with h | ⟨_, -, h⟩
          · have hnk : n = k := by cases h; rfl
            subst hnk; exact Or.inr rfl
          · cases h
      exact Finite.of_finite_image
        (((finite_singleton U₀).union (finite_singleton (W n))).subset hsub)
        Subtype.val_injective.injOn
    | iso n k =>
      have hsub : Subtype.val '' {v : 𝒱 | DispersionTail.iso n k ∈ v.val} ⊆ {U₀, W n} := by
        rintro _ ⟨⟨v, hv⟩, hiso, rfl⟩
        rcases hv with rfl | ⟨j, rfl⟩
        · exact Or.inl rfl
        · rcases hiso with h | ⟨_, -, h⟩
          · cases h
          · have hnj : n = j := by cases h; rfl
            subst hnj; exact Or.inr rfl
      exact Finite.of_finite_image
        (((finite_singleton U₀).union (finite_singleton (W n))).subset hsub)
        Subtype.val_injective.injOn
  · rintro v (hv | ⟨n, rfl⟩)
    · exact ⟨U₀, hU₀𝒰, hv ▸ subset_rfl⟩
    · exact ⟨U n, hU𝒰 n, hWsub n⟩

end DispersionTailNat

/-! ### 2. `MillerTwoLimitMadPsi`: `MillerAttach hCH (TwoLimitSequence ⊕ MADPsiSpace)` -/

/-- Under CH, attaching `TwoLimitSequence ⊕ MADPsiSpace` to the punctured Miller biconnected set
produces a T₁, non-Hausdorff, non-compact, non-paracompact, countably metacompact, connected,
dispersion-free biconnected, non-strongly-connected, totally path disconnected space. -/
abbrev MillerTwoLimitMadPsi (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Type :=
  S2MillerRefinements.MillerAttach hCH (TwoLimitSequence ⊕ MADPsiSpace)

namespace MillerTwoLimitMadPsi

private theorem isClosedEmbedding_inl :
    IsClosedEmbedding (Sum.inl : TwoLimitSequence → TwoLimitSequence ⊕ MADPsiSpace) :=
  IsClosedEmbedding.inl

private theorem isClosedEmbedding_inr :
    IsClosedEmbedding (Sum.inr : MADPsiSpace → TwoLimitSequence ⊕ MADPsiSpace) :=
  IsClosedEmbedding.inr

private theorem countablyMetacompactSpace_sum :
    CountablyMetacompactSpace (TwoLimitSequence ⊕ MADPsiSpace) := by
  let _ : CountablyMetacompactSpace TwoLimitSequence :=
    S2MillerRefinements.countablyMetacompactSpace_of_countable_t1
  exact countablyMetacompactSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩

/-- `MillerTwoLimitMadPsi` is nonempty. -/
theorem nonempty (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Nonempty (MillerTwoLimitMadPsi hCH) :=
  inferInstance

/-- `MillerTwoLimitMadPsi` is nontrivial. -/
theorem nontrivial (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Nontrivial (MillerTwoLimitMadPsi hCH) :=
  S2MillerRefinements.MillerAttach.nontrivial

/-- `MillerTwoLimitMadPsi` is T₁. -/
theorem t1Space (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    T1Space (MillerTwoLimitMadPsi hCH) := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ?_⟩
  rw [S2MillerRefinements.MillerAttach.isOpen_iff]
  cases x with
  | old z =>
    refine ⟨?_, fun d _ ↦ ?_⟩
    · have heq : S2MillerRefinements.MillerAttach.old ⁻¹'
          ({S2MillerRefinements.MillerAttach.old z}ᶜ : Set (MillerTwoLimitMadPsi hCH)) = {z}ᶜ := by
        ext w; simp
      rw [heq]
      exact isClosed_singleton.isOpen_compl
    · let ε : ℝ := dist z.val (S2MillerRefinements.millerOffSeedPoint hCH)
      have hε : 0 < ε := dist_pos.mpr z.property
      refine ⟨univ, ε, 1, isOpen_univ, trivial, hε, zero_lt_one, le_rfl, fun w hw ↦ ?_⟩
      cases w with
      | rem _ => simp
      | old v =>
        intro hvz
        have hveq : v = z := by cases hvz; rfl
        subst hveq
        exact lt_irrefl _ (Metric.mem_ball.mp hw.1)
  | rem d₀ =>
    refine ⟨?_, fun d hd ↦ ?_⟩
    · have heq : S2MillerRefinements.MillerAttach.old ⁻¹'
          ({S2MillerRefinements.MillerAttach.rem d₀}ᶜ : Set (MillerTwoLimitMadPsi hCH)) = univ := by
        ext w; simp
      rw [heq]
      exact isOpen_univ
    · have hne : d ≠ d₀ := fun h ↦ hd (congrArg S2MillerRefinements.MillerAttach.rem h)
      refine ⟨{d₀}ᶜ, 1, 1, isClosed_singleton.isOpen_compl, hne, zero_lt_one, zero_lt_one, le_rfl,
        fun w hw ↦ ?_⟩
      cases w with
      | old _ => simp
      | rem d' =>
        intro hEq
        exact hw (by cases hEq; rfl)

/-- `MillerTwoLimitMadPsi` is not Hausdorff. -/
theorem not_t2Space (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬T2Space (MillerTwoLimitMadPsi hCH) := by
  intro _
  let _ : T2Space (TwoLimitSequence ⊕ MADPsiSpace) :=
    (S2MillerRefinements.MillerAttach.isClosedEmbedding_rem
      (hCH := hCH) (D := TwoLimitSequence ⊕ MADPsiSpace)).isEmbedding.t2Space
  exact TwoLimitSequence.not_t2Space isClosedEmbedding_inl.isEmbedding.t2Space

/-- `MillerTwoLimitMadPsi` is biconnected. -/
theorem biconnectedSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    BiconnectedSpace (MillerTwoLimitMadPsi hCH) :=
  S2MillerRefinements.MillerAttach.biconnectedSpace

/-- `MillerTwoLimitMadPsi` has no dispersion point. -/
theorem not_hasDispersionPoint (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬HasDispersionPoint (MillerTwoLimitMadPsi hCH) :=
  S2MillerRefinements.MillerAttach.not_hasDispersionPoint

/-- `MillerTwoLimitMadPsi` is not strongly connected. -/
theorem not_stronglyConnectedSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬StronglyConnectedSpace (MillerTwoLimitMadPsi hCH) :=
  S2MillerRefinements.MillerAttach.not_stronglyConnectedSpace

/-- `MillerTwoLimitMadPsi` is countably metacompact. -/
theorem countablyMetacompactSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    CountablyMetacompactSpace (MillerTwoLimitMadPsi hCH) := by
  let _ := countablyMetacompactSpace_sum
  exact S2MillerRefinements.MillerAttach.countablyMetacompactSpace

/-- `MillerTwoLimitMadPsi` is not paracompact, as `MADPsiSpace` embeds as a closed subspace. -/
theorem not_paracompactSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ParacompactSpace (MillerTwoLimitMadPsi hCH) := by
  intro hp
  have hcomp : IsClosedEmbedding
      (S2MillerRefinements.MillerAttach.rem (hCH := hCH) (D := TwoLimitSequence ⊕ MADPsiSpace) ∘
        Sum.inr) :=
    (S2MillerRefinements.MillerAttach.isClosedEmbedding_rem
      (hCH := hCH) (D := TwoLimitSequence ⊕ MADPsiSpace)).comp isClosedEmbedding_inr
  have hpara : ParacompactSpace MADPsiSpace := hcomp.paracompactSpace
  exact MADPsiSpace.not_countablyParacompactSpace inferInstance

end MillerTwoLimitMadPsi

/-! ### 3. Additional properties of `CircleDoubledSequence` -/

namespace CircleDoubledSequence

/-- `CircleDoubledSequence` is not strongly connected: the real part of the circle projection is
continuous and nonconstant. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace CircleDoubledSequence := by
  intro ⟨h⟩
  have heq := h ⟨fun x ↦ (proj x : ℂ).re,
    Complex.continuous_re.comp (continuous_subtypeVal.comp continuous_proj)⟩ (pt 1) (pt (-1))
  norm_num [proj] at heq

private theorem seqAngle_pos' (n : ℕ) : 0 < seqAngle n := by
  dsimp only [seqAngle]; positivity

private theorem seqAngle_le_quarter' (n : ℕ) : seqAngle n ≤ 1 / 4 := by
  dsimp only [seqAngle]
  exact one_div_le_one_div_of_le (by norm_num) (by linarith)

/-- Given two points `x ≠ y` in `CircleDoubledSequence` and `θ ∈ (0, 2π]` with
`proj x * Circle.exp θ = proj y`, build an injective path from `x` to `y` along `pt`. -/
private def circleArc (x y : CircleDoubledSequence) (hxy : x ≠ y) (θ : ℝ)
    (hθ0 : 0 < θ) (hθ2pi : θ ≤ 2 * Real.pi) (hend : proj x * Circle.exp θ = proj y) :
    {p : Path x y // Function.Injective p} := by
  let γ : unitInterval → Circle := fun t ↦ proj x * Circle.exp ((t : ℝ) * θ)
  have hγ_cont : Continuous γ :=
    continuous_const.mul (Circle.exp.continuous.comp (continuous_subtypeVal.mul continuous_const))
  have hγ0 : γ 0 = proj x := by simp [γ]
  have hγ1 : γ 1 = proj y := by
    dsimp only [γ]
    have h1 : ((1 : unitInterval) : ℝ) = 1 := rfl
    rw [h1, one_mul, hend]
  have hγ_inj_open : ∀ s t : unitInterval, s ≠ 0 → s ≠ 1 → t ≠ 0 → t ≠ 1 →
      γ s = γ t → s = t := by
    intro s t hs0 hs1 ht0 ht1 hst
    have hexp : Circle.exp ((s : ℝ) * θ) = Circle.exp ((t : ℝ) * θ) := mul_left_cancel hst
    have hs_pos : (0 : ℝ) < (s : ℝ) :=
      lt_of_le_of_ne s.property.1 (fun h ↦ hs0 (Subtype.ext h.symm))
    have hs_lt : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 (fun h ↦ hs1 (Subtype.ext h))
    have ht_pos : (0 : ℝ) < (t : ℝ) :=
      lt_of_le_of_ne t.property.1 (fun h ↦ ht0 (Subtype.ext h.symm))
    have ht_lt : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 (fun h ↦ ht1 (Subtype.ext h))
    have hdiff : |(s : ℝ) * θ - (t : ℝ) * θ| < 2 * Real.pi := by
      rw [abs_lt]
      constructor <;> nlinarith
    have heq_mul : (s : ℝ) * θ = (t : ℝ) * θ := by
      rw [Circle.exp_eq_exp] at hexp
      obtain ⟨k, hk⟩ := hexp
      have hk0 : k = 0 := by
        by_contra hkne
        have h1 : (1 : ℝ) ≤ |(k : ℝ)| := by exact_mod_cast Int.one_le_abs hkne
        have h2 : 2 * Real.pi ≤ |(k : ℝ) * (2 * Real.pi)| := by
          rw [abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 * Real.pi)]
          nlinarith [Real.pi_pos]
        have h3 : (s : ℝ) * θ - (t : ℝ) * θ = (k : ℝ) * (2 * Real.pi) := by linarith
        linarith [h3 ▸ hdiff]
      subst hk0; simp only [Int.cast_zero, zero_mul, add_zero] at hk; exact hk
    exact Subtype.ext (mul_right_cancel₀ hθ0.ne' heq_mul)
  have hγ_ne_x : ∀ t : unitInterval, t ≠ 0 → t ≠ 1 → γ t ≠ proj x := by
    intro t ht0 ht1 h
    have hexp : Circle.exp ((t : ℝ) * θ) = Circle.exp 0 := by
      have := mul_left_cancel (h.trans (by simp : proj x = proj x * Circle.exp 0))
      exact this
    have ht_pos : (0 : ℝ) < (t : ℝ) :=
      lt_of_le_of_ne t.property.1 (fun h' ↦ ht0 (Subtype.ext h'.symm))
    have ht_lt : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 (fun h' ↦ ht1 (Subtype.ext h'))
    rw [Circle.exp_eq_exp] at hexp
    obtain ⟨k, hk⟩ := hexp
    have hk_pos : 0 < (k : ℝ) := by nlinarith [Real.pi_pos]
    have hk1 : (1 : ℝ) ≤ (k : ℝ) := by
      have : (0 : ℤ) < k := by exact_mod_cast hk_pos
      exact_mod_cast (show (1 : ℤ) ≤ k by omega)
    nlinarith [Real.pi_pos]
  have hγ_ne_y : ∀ t : unitInterval, t ≠ 0 → t ≠ 1 → γ t ≠ proj y := by
    intro t ht0 ht1 h
    have hexp : Circle.exp ((t : ℝ) * θ) = Circle.exp θ := mul_left_cancel (h.trans hend.symm)
    have ht_pos : (0 : ℝ) < (t : ℝ) :=
      lt_of_le_of_ne t.property.1 (fun h' ↦ ht0 (Subtype.ext h'.symm))
    have ht_lt : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 (fun h' ↦ ht1 (Subtype.ext h'))
    rw [Circle.exp_eq_exp] at hexp
    obtain ⟨k, hk⟩ := hexp
    have hk_neg : (k : ℝ) < 0 := by nlinarith [Real.pi_pos]
    have hk1 : (k : ℝ) ≤ -1 := by
      have : k < (0 : ℤ) := by exact_mod_cast hk_neg
      exact_mod_cast (show k ≤ (-1 : ℤ) by omega)
    nlinarith [Real.pi_pos]
  let f : unitInterval → CircleDoubledSequence := fun t ↦
    if t = 0 then x else if t = 1 then y else pt (γ t)
  have hf_inj : Function.Injective f := by
    intro s t hst
    dsimp only [f] at hst
    by_cases hs0 : s = 0
    · subst hs0; simp only [↓reduceIte] at hst
      by_cases ht0 : t = 0
      · exact ht0.symm
      · simp only [ht0, ↓reduceIte] at hst
        by_cases ht1 : t = 1
        · simp only [ht1, ↓reduceIte] at hst; exact (hxy hst).elim
        · simp only [ht1, ↓reduceIte] at hst
          exact (hγ_ne_x t ht0 ht1 (congrArg proj hst.symm)).elim
    · simp only [hs0, ↓reduceIte] at hst
      by_cases hs1 : s = 1
      · subst hs1; simp only [↓reduceIte] at hst
        by_cases ht0 : t = 0
        · simp only [ht0, ↓reduceIte] at hst; exact (hxy hst.symm).elim
        · simp only [ht0, ↓reduceIte] at hst
          by_cases ht1 : t = 1
          · exact ht1.symm
          · simp only [ht1, ↓reduceIte] at hst
            exact (hγ_ne_y t ht0 ht1 (congrArg proj hst.symm)).elim
      · simp only [hs1, ↓reduceIte] at hst
        by_cases ht0 : t = 0
        · simp only [ht0, ↓reduceIte] at hst
          exact (hγ_ne_x s hs0 hs1 (congrArg proj hst)).elim
        · simp only [ht0, ↓reduceIte] at hst
          by_cases ht1 : t = 1
          · simp only [ht1, ↓reduceIte] at hst
            exact (hγ_ne_y s hs0 hs1 (congrArg proj hst)).elim
          · simp only [ht1, ↓reduceIte] at hst
            exact hγ_inj_open s t hs0 hs1 ht0 ht1 (pt.inj hst)
  have hf_cont : Continuous f := by
    rw [continuous_iff_continuousAt]
    intro t
    by_cases ht0 : t = 0
    · subst ht0
      rw [ContinuousAt, tendsto_nhds]
      intro U hUo h0U
      have hxU : x ∈ U := by simpa [f] using h0U
      have hball_nhds : ∀ ε > 0, γ ⁻¹' Metric.ball (proj x) ε ∈ 𝓝 (0 : unitInterval) := fun ε hε ↦
        hγ_cont.continuousAt.preimage_mem_nhds (by rw [hγ0]; exact Metric.ball_mem_nhds _ hε)
      have hne1 : ({(1 : unitInterval)}ᶜ : Set unitInterval) ∈ 𝓝 (0 : unitInterval) :=
        isOpen_compl_singleton.mem_nhds zero_ne_one
      cases x with
      | pt z =>
        obtain ⟨ε, hε, hs⟩ := hUo.1 z hxU
        filter_upwards [hball_nhds ε hε, hne1] with s hs_ball hs1
        have hs1' : s ≠ 1 := hs1
        by_cases hs0 : s = 0
        · simpa [f, hs0] using hxU
        · change (if s = 0 then pt z else if s = 1 then y else pt (γ s)) ∈ U
          simp only [hs0, hs1', ↓reduceIte]
          exact hs (pt (γ s)) hs_ball fun _ _ h ↦ by cases h
      | twin n =>
        obtain ⟨ε, hε, hs⟩ := hUo.2 n hxU
        filter_upwards [hball_nhds ε hε, hne1] with s hs_ball hs1
        have hs1' : s ≠ 1 := hs1
        by_cases hs0 : s = 0
        · simpa [f, hs0] using hxU
        · change (if s = 0 then twin n else if s = 1 then y else pt (γ s)) ∈ U
          simp only [hs0, hs1', ↓reduceIte]
          exact hs (pt (γ s)) hs_ball fun h ↦ hγ_ne_x s hs0 hs1' (pt.inj h)
    · by_cases ht1 : t = 1
      · subst ht1
        rw [ContinuousAt, tendsto_nhds]
        intro U hUo h1U
        have hyU : y ∈ U := by simpa [f] using h1U
        have hball_nhds : ∀ ε > 0, γ ⁻¹' Metric.ball (proj y) ε ∈ 𝓝 (1 : unitInterval) :=
          fun ε hε ↦
            hγ_cont.continuousAt.preimage_mem_nhds (by rw [hγ1]; exact Metric.ball_mem_nhds _ hε)
        have hne0 : ({(0 : unitInterval)}ᶜ : Set unitInterval) ∈ 𝓝 (1 : unitInterval) :=
          isOpen_compl_singleton.mem_nhds one_ne_zero
        cases y with
        | pt z =>
          obtain ⟨ε, hε, hs⟩ := hUo.1 z hyU
          filter_upwards [hball_nhds ε hε, hne0] with s hs_ball hs0
          have hs0' : s ≠ 0 := hs0
          by_cases hs1 : s = 1
          · simpa [f, hs1] using hyU
          · change (if s = 0 then x else if s = 1 then pt z else pt (γ s)) ∈ U
            simp only [hs0', hs1, ↓reduceIte]
            exact hs (pt (γ s)) hs_ball fun _ _ h ↦ by cases h
        | twin n =>
          obtain ⟨ε, hε, hs⟩ := hUo.2 n hyU
          filter_upwards [hball_nhds ε hε, hne0] with s hs_ball hs0
          have hs0' : s ≠ 0 := hs0
          by_cases hs1 : s = 1
          · simpa [f, hs1] using hyU
          · change (if s = 0 then x else if s = 1 then twin n else pt (γ s)) ∈ U
            simp only [hs0', hs1, ↓reduceIte]
            exact hs (pt (γ s)) hs_ball fun h ↦ hγ_ne_y s hs0' hs1 (pt.inj h)
      · have hcont_pt : ContinuousAt (fun s : unitInterval ↦ pt (γ s)) t :=
          (continuous_pt.comp hγ_cont).continuousAt
        refine hcont_pt.congr ?_
        have hopen : IsOpen ({(0 : unitInterval), 1}ᶜ : Set unitInterval) :=
          ((finite_singleton _).union (finite_singleton _)).isClosed.isOpen_compl
        filter_upwards [hopen.mem_nhds (by simp [ht0, ht1])] with s hs
        have hs0 : s ≠ 0 := fun h ↦ hs (Or.inl h)
        have hs1 : s ≠ 1 := fun h ↦ hs (Or.inr h)
        change pt (γ s) = if s = 0 then x else if s = 1 then y else pt (γ s)
        simp only [hs0, hs1, ↓reduceIte]
  exact ⟨⟨⟨f, hf_cont⟩, by simp [f], by simp [f]⟩, hf_inj⟩

/-- `CircleDoubledSequence` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace CircleDoubledSequence := by
  refine ⟨fun x y hxy ↦ ?_⟩
  by_cases hp : proj x = proj y
  · obtain ⟨p, hp_inj⟩ := circleArc x y hxy (2 * Real.pi) (by positivity) le_rfl (by
      rw [hp]; simp [Circle.exp_two_pi])
    exact ⟨p, hp_inj⟩
  · let w : Circle := (proj x)⁻¹ * proj y
    have hw1 : w ≠ 1 := fun h ↦ hp (by
      have := congrArg (proj x * ·) h
      simpa [w] using this.symm)
    let a : ℝ := Complex.arg (w : ℂ)
    have ha_ne0 : a ≠ 0 := by
      intro ha0
      apply hw1
      apply Subtype.ext
      have hnorm : ‖(w : ℂ)‖ = 1 := Circle.norm_coe w
      have hre : (w : ℂ) = ↑‖(w : ℂ)‖ * Complex.exp (↑a * Complex.I) :=
        (Complex.norm_mul_exp_arg_mul_I (w : ℂ)).symm
      rw [hnorm, ha0] at hre
      simpa using hre
    let θ : ℝ := if 0 < a then a else a + 2 * Real.pi
    have hθ0 : 0 < θ := by
      dsimp only [θ]
      split_ifs with h
      · exact h
      · linarith [Complex.neg_pi_lt_arg (w : ℂ)]
    have hθ2pi : θ ≤ 2 * Real.pi := by
      dsimp only [θ]
      split_ifs with h
      · linarith [Complex.arg_le_pi (w : ℂ), Real.pi_pos]
      · have : a < 0 := lt_of_le_of_ne (not_lt.mp h) ha_ne0
        linarith
    have hexp : Circle.exp θ = w := by
      have hexp_a : Circle.exp a = w := by
        apply Subtype.ext
        rw [Circle.coe_exp]
        have hnorm : ‖(w : ℂ)‖ = 1 := Circle.norm_coe w
        have hre := Complex.norm_mul_exp_arg_mul_I (w : ℂ)
        rw [hnorm, Complex.ofReal_one, one_mul] at hre
        exact hre
      dsimp only [θ]
      split_ifs with h
      · exact hexp_a
      · rw [Circle.exp_add, Circle.exp_two_pi, mul_one]
        exact hexp_a
    have hend : proj x * Circle.exp θ = proj y := by
      rw [hexp]; simp [w]
    obtain ⟨p, hp_inj⟩ := circleArc x y hxy θ hθ0 hθ2pi hend
    exact ⟨p, hp_inj⟩

/-- Between `seqAngle n` and any distinct real `v`, there is an angle `α` whose exponential avoids
every doubled point `seqPt k`. -/
private theorem exists_nonSeq_angle (n : ℕ) {v : ℝ} (hv : v ≠ seqAngle n) :
    ∃ α : ℝ, ((seqAngle n < α ∧ α < v) ∨ (v < α ∧ α < seqAngle n)) ∧
      (∀ k : ℕ, Circle.exp α ≠ seqPt k) := by
  rcases lt_or_gt_of_ne hv with hlt | hgt
  · let α : ℝ := (max v (1 / ((n : ℝ) + 5)) + seqAngle n) / 2
    have h5 : 1 / ((n : ℝ) + 5) < seqAngle n := by
      dsimp only [seqAngle]
      exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
    have hlt1 : v < α := by dsimp [α]; linarith [le_max_left v (1 / ((n : ℝ) + 5)), h5]
    have hlt2 : α < seqAngle n := by dsimp [α]; linarith [max_lt hlt h5]
    refine ⟨α, Or.inr ⟨hlt1, hlt2⟩, fun k heq ↦ ?_⟩
    have hα_pos : 0 < α := by
      have hpos5 : (0 : ℝ) < 1 / ((n : ℝ) + 5) := by positivity
      dsimp [α]; linarith [le_max_right v (1 / ((n : ℝ) + 5)), seqAngle_pos' n]
    have hα_le : α ≤ 1 := hlt2.le.trans ((seqAngle_le_quarter' n).trans (by norm_num))
    have hpi : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
    have hα_eq : α = seqAngle k := Circle.exp_injOn_Icc hpi ⟨hα_pos.le, hα_le⟩
      ⟨(seqAngle_pos' k).le, (seqAngle_le_quarter' k).trans (by norm_num)⟩ heq
    have hgt5 : 1 / ((n : ℝ) + 5) < seqAngle k := by
      rw [← hα_eq]; dsimp [α]; linarith [le_max_right v (1 / ((n : ℝ) + 5)), h5]
    have hlt4 : seqAngle k < 1 / ((n : ℝ) + 4) := hα_eq ▸ hlt2
    have hk1 : (k : ℝ) + 4 < (n : ℝ) + 5 := by
      dsimp only [seqAngle] at hgt5
      have h := (one_div_lt_one_div (by positivity : (0 : ℝ) < (n : ℝ) + 5)
        (by positivity : (0 : ℝ) < (k : ℝ) + 4)).mp hgt5
      linarith
    have hk2 : (n : ℝ) + 4 < (k : ℝ) + 4 := by
      dsimp only [seqAngle] at hlt4
      have h := (one_div_lt_one_div (by positivity : (0 : ℝ) < (k : ℝ) + 4)
        (by positivity : (0 : ℝ) < (n : ℝ) + 4)).mp hlt4
      linarith
    have hk_nat1 : k < n + 1 := by exact_mod_cast (show (k : ℝ) < (n : ℝ) + 1 by linarith)
    have hk_nat2 : n < k := by exact_mod_cast (show (n : ℝ) < (k : ℝ) by linarith)
    omega
  · let α : ℝ := (seqAngle n + min v (1 / ((n : ℝ) + 3))) / 2
    have h3 : seqAngle n < 1 / ((n : ℝ) + 3) := by
      dsimp only [seqAngle]
      exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
    have hlt1 : seqAngle n < α := by dsimp [α]; linarith [lt_min hgt h3]
    have hlt2 : α < v := by dsimp [α]; linarith [min_le_left v (1 / ((n : ℝ) + 3)), hgt]
    refine ⟨α, Or.inl ⟨hlt1, hlt2⟩, fun k heq ↦ ?_⟩
    have hα_pos : 0 < α := (seqAngle_pos' n).trans hlt1
    have hα_le : α ≤ 1 := by
      have h3le : 1 / ((n : ℝ) + 3) ≤ 1 := by rw [div_le_one (by positivity)]; linarith
      dsimp [α]; linarith [min_le_right v (1 / ((n : ℝ) + 3)), seqAngle_le_quarter' n]
    have hpi : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
    have hα_eq : α = seqAngle k := Circle.exp_injOn_Icc hpi ⟨hα_pos.le, hα_le⟩
      ⟨(seqAngle_pos' k).le, (seqAngle_le_quarter' k).trans (by norm_num)⟩ heq
    have hlt3 : seqAngle k < 1 / ((n : ℝ) + 3) := by
      rw [← hα_eq]; dsimp [α]; linarith [min_le_right v (1 / ((n : ℝ) + 3)), h3]
    have hgt4 : 1 / ((n : ℝ) + 4) < seqAngle k := hα_eq ▸ hlt1
    have hk1 : (n : ℝ) + 3 < (k : ℝ) + 4 := by
      dsimp only [seqAngle] at hlt3
      have h := (one_div_lt_one_div (by positivity : (0 : ℝ) < (k : ℝ) + 4)
        (by positivity : (0 : ℝ) < (n : ℝ) + 3)).mp hlt3
      linarith
    have hk2 : (k : ℝ) + 4 < (n : ℝ) + 4 := by
      dsimp only [seqAngle] at hgt4
      have h := (one_div_lt_one_div (by positivity : (0 : ℝ) < (n : ℝ) + 4)
        (by positivity : (0 : ℝ) < (k : ℝ) + 4)).mp hgt4
      linarith
    have hk_nat1 : n < k + 1 := by exact_mod_cast (show (n : ℝ) < (k : ℝ) + 1 by linarith)
    have hk_nat2 : k < n := by exact_mod_cast (show (k : ℝ) < (n : ℝ) by linarith)
    omega

/-- `CircleDoubledSequence` is not locally arc connected at `pt 1`. -/
theorem not_locallyInjectivelyPathConnectedSpace : ¬LocallyInjectivelyPathConnectedSpace
    CircleDoubledSequence := by
  intro hLA
  let W : Set CircleDoubledSequence := {y | 0 < (proj y : ℂ).re}
  have hWo : IsOpen W :=
    isOpen_lt continuous_const
      (Complex.continuous_re.comp (continuous_subtypeVal.comp continuous_proj))
  have h1W : pt 1 ∈ W := by simp [W, proj]
  obtain ⟨V, hVo, h1V, hVW, hV_arc⟩ := hLA.exists_open (pt 1) W hWo h1W
  obtain ⟨ε, hε, hball⟩ := hVo.1 1 h1V
  have hex_n : ∃ n : ℕ, dist (seqPt n) 1 < ε := by
    have h1 : Tendsto (fun n : ℕ ↦ (n : ℝ) + 4) atTop atTop :=
      tendsto_natCast_atTop_atTop.atTop_add tendsto_const_nhds
    have hang : Tendsto seqAngle atTop (𝓝 0) := by
      have hfun : seqAngle = fun n : ℕ ↦ ((n : ℝ) + 4)⁻¹ := funext fun n ↦ one_div _
      rw [hfun]
      exact tendsto_inv_atTop_zero.comp h1
    have hseq : Tendsto seqPt atTop (𝓝 (1 : Circle)) := by
      have h0 : Circle.exp (0 : ℝ) = (1 : Circle) := by simp
      rw [← h0]
      exact (Circle.exp.continuous.tendsto 0).comp hang
    obtain ⟨n, hn⟩ := eventually_atTop.mp (Metric.tendsto_nhds.mp hseq ε hε)
    exact ⟨n, hn n le_rfl⟩
  obtain ⟨n, hn_dist⟩ := hex_n
  have hptV : pt (seqPt n) ∈ V := hball (pt (seqPt n)) hn_dist fun m hm h ↦ by cases h
  have htwV : twin n ∈ V := hball (twin n) hn_dist fun m hm _ ↦ by
    have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
    have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
    have hm_mem : seqAngle m ∈ Icc (0 : ℝ) 1 :=
      ⟨(seqAngle_pos' m).le, (seqAngle_le_quarter' m).trans (by norm_num)⟩
    have h1 : Circle.exp (0 : ℝ) = (1 : Circle) := by simp
    exact (seqAngle_pos' m).ne' (Circle.exp_injOn_Icc hlt hm_mem h0 (hm.symm.trans h1.symm))
  have hne : (⟨pt (seqPt n), hptV⟩ : V) ≠ ⟨twin n, htwV⟩ := fun h ↦ by
    have := congrArg Subtype.val h; cases this
  obtain ⟨p, hp_inj⟩ := hV_arc.exists_injective_path _ _ hne
  let g : unitInterval → ℝ := fun t ↦ Real.arcsin ((proj (p t).val : ℂ).im)
  have hg_cont : Continuous g :=
    Real.continuous_arcsin.comp (Complex.continuous_im.comp
      (continuous_subtypeVal.comp (continuous_proj.comp (continuous_subtypeVal.comp p.continuous))))
  have hg_exp : ∀ t : unitInterval, Circle.exp (g t) = proj (p t).val := by
    intro t
    have hre : 0 < (proj (p t).val : ℂ).re := hVW (p t).property
    have hunit : (proj (p t).val : ℂ).re ^ 2 + (proj (p t).val : ℂ).im ^ 2 = 1 := by
      have h := Complex.normSq_eq_norm_sq (proj (p t).val : ℂ)
      rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at h
      nlinarith
    have him_le : |(proj (p t).val : ℂ).im| ≤ 1 := by
      rw [abs_le]; constructor <;> nlinarith
    apply Subtype.ext
    apply Complex.ext
    · rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_re, Real.cos_arcsin]
      have hsub : 1 - (proj (p t).val : ℂ).im ^ 2 = (proj (p t).val : ℂ).re ^ 2 := by linarith
      rw [hsub, Real.sqrt_sq hre.le]
    · rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_im]
      exact Real.sin_arcsin (abs_le.mp him_le).1 (abs_le.mp him_le).2
  have hg_lt_half_pi : ∀ t : unitInterval, |g t| < Real.pi / 2 := fun t ↦ by
    have hre : 0 < (proj (p t).val : ℂ).re := hVW (p t).property
    have hunit : (proj (p t).val : ℂ).re ^ 2 + (proj (p t).val : ℂ).im ^ 2 = 1 := by
      have h := Complex.normSq_eq_norm_sq (proj (p t).val : ℂ)
      rw [Circle.norm_coe, one_pow, Complex.normSq_apply] at h
      nlinarith
    have him_lt : |(proj (p t).val : ℂ).im| < 1 := by
      rw [abs_lt]; constructor <;> nlinarith
    rw [abs_lt]
    exact ⟨Real.neg_pi_div_two_lt_arcsin.mpr (abs_lt.mp him_lt).1,
      Real.arcsin_lt_pi_div_two.mpr (abs_lt.mp him_lt).2⟩
  have hg0 : g 0 = seqAngle n := by
    dsimp only [g]
    rw [p.source]
    change Real.arcsin ((Circle.exp (seqAngle n) : ℂ).im) = seqAngle n
    rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_im]
    exact Real.arcsin_sin (by linarith [seqAngle_pos' n, Real.pi_pos])
      (by linarith [seqAngle_le_quarter' n, Real.two_le_pi])
  have hg1 : g 1 = seqAngle n := by
    dsimp only [g]
    rw [p.target]
    change Real.arcsin ((Circle.exp (seqAngle n) : ℂ).im) = seqAngle n
    rw [Circle.coe_exp, Complex.exp_ofReal_mul_I_im]
    exact Real.arcsin_sin (by linarith [seqAngle_pos' n, Real.pi_pos])
      (by linarith [seqAngle_le_quarter' n, Real.two_le_pi])
  let mid : unitInterval := ⟨1 / 2, by norm_num, by norm_num⟩
  have hmid0 : mid ≠ 0 := fun h ↦ by have := congrArg Subtype.val h; norm_num [mid] at this
  have hmid1 : mid ≠ 1 := fun h ↦ by have := congrArg Subtype.val h; norm_num [mid] at this
  have hg_mid_ne : g mid ≠ seqAngle n := by
    intro heq
    have hproj : proj (p mid).val = seqPt n := by rw [← hg_exp mid, heq]; rfl
    cases hpm : (p mid).val with
    | pt z =>
      rw [hpm] at hproj
      have hz : z = seqPt n := hproj
      subst hz
      have : p mid = p 0 := Subtype.ext (by rw [p.source, hpm])
      exact hmid0 (hp_inj this)
    | twin k =>
      rw [hpm] at hproj
      have hlt : (1 : ℝ) - 0 < 2 * Real.pi := by linarith [Real.two_le_pi]
      have hkn : k = n := by
        have h1 := Circle.exp_injOn_Icc hlt
          ⟨(seqAngle_pos' k).le, (seqAngle_le_quarter' k).trans (by norm_num)⟩
          ⟨(seqAngle_pos' n).le, (seqAngle_le_quarter' n).trans (by norm_num)⟩ hproj
        dsimp only [seqAngle] at h1
        have hinv : (k : ℝ) + 4 = (n : ℝ) + 4 := by
          have := congrArg Inv.inv h1; simpa [one_div] using this
        exact_mod_cast (show (k : ℝ) = (n : ℝ) by linarith)
      subst hkn
      have : p mid = p 1 := Subtype.ext (by rw [p.target, hpm])
      exact hmid1 (hp_inj this)
  obtain ⟨α, hα_bet, hα_not⟩ := exists_nonSeq_angle n hg_mid_ne
  have h0mid : (0 : unitInterval) ≤ mid := Subtype.mk_le_mk.mpr (by norm_num)
  have hmid1_le : mid ≤ (1 : unitInterval) := Subtype.mk_le_mk.mpr (by norm_num)
  have h1 : ∃ t₁ ∈ Icc (0 : unitInterval) mid, g t₁ = α := by
    rcases hα_bet with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact intermediate_value_Icc h0mid hg_cont.continuousOn ⟨hg0 ▸ h1.le, h2.le⟩
    · exact intermediate_value_Icc' h0mid hg_cont.continuousOn ⟨h1.le, hg0 ▸ h2.le⟩
  have h2 : ∃ t₂ ∈ Icc mid (1 : unitInterval), g t₂ = α := by
    rcases hα_bet with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact intermediate_value_Icc' hmid1_le hg_cont.continuousOn ⟨hg1 ▸ h1.le, h2.le⟩
    · exact intermediate_value_Icc hmid1_le hg_cont.continuousOn ⟨h1.le, hg1 ▸ h2.le⟩
  obtain ⟨t₁, ht₁, hg₁⟩ := h1
  obtain ⟨t₂, ht₂, hg₂⟩ := h2
  have ht₁_ne : t₁ ≠ mid := fun h ↦ by
    rw [h] at hg₁
    rcases hα_bet with ⟨_, hlt⟩ | ⟨hlt, _⟩ <;> linarith
  have hp_eq : p t₁ = p t₂ := by
    have hproj1 : proj (p t₁).val = Circle.exp α := by rw [← hg_exp t₁, hg₁]
    have hproj2 : proj (p t₂).val = Circle.exp α := by rw [← hg_exp t₂, hg₂]
    have hval : (p t₁).val = (p t₂).val := by
      cases h1' : (p t₁).val with
      | twin k =>
        rw [h1'] at hproj1
        exact (hα_not k hproj1.symm).elim
      | pt z₁ =>
        cases h2' : (p t₂).val with
        | twin k =>
          rw [h2'] at hproj2
          exact (hα_not k hproj2.symm).elim
        | pt z₂ =>
          rw [h1'] at hproj1; rw [h2'] at hproj2
          exact congrArg pt (hproj1.trans hproj2.symm)
    exact Subtype.ext hval
  have ht_eq : t₁ = t₂ := hp_inj hp_eq
  exact ht₁_ne (le_antisymm ht₁.2 (ht_eq ▸ ht₂.1))

end CircleDoubledSequence

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.RayExtensionBernsteinCone
section _Consolidated_012

/-!
# The right-order real extension of the uniform-height cone over Bernstein's connected set

Applying `RayExtension` to `UniformCone BernsteinPlane.carrier` yields a ZFC example of a T₀,
non-T₁, completely normal, ultraconnected (hence strongly connected), arc-connected, locally
connected space that is not locally path connected, not biconnected, not scattered, and not
countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The right-order real extension of the uniform-height cone over Bernstein's connected set. -/
abbrev RayExtensionBernsteinCone : Type := RayExtension (UniformCone BernsteinPlane.carrier)

namespace RayExtensionBernsteinCone

private instance nonempty_bernstein : Nonempty BernsteinPlane.carrier :=
  BernsteinPlane.isConnected_carrier.nonempty.to_subtype

private instance nontrivial_cone : Nontrivial (UniformCone BernsteinPlane.carrier) :=
  UniformCone.nontrivial

private theorem metrizable_cone :
    TopologicalSpace.MetrizableSpace (UniformCone BernsteinPlane.carrier) :=
  UniformCone.metrizableSpace

/-- `RayExtensionBernsteinCone` is nonempty. -/
theorem nonempty : Nonempty RayExtensionBernsteinCone := inferInstance

/-- `RayExtensionBernsteinCone` is nontrivial. -/
theorem nontrivial : Nontrivial RayExtensionBernsteinCone := inferInstance

/-- `RayExtensionBernsteinCone` is T₀. -/
theorem t0Space : T0Space RayExtensionBernsteinCone := inferInstance

/-- `RayExtensionBernsteinCone` is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace RayExtensionBernsteinCone := inferInstance

/-- `RayExtensionBernsteinCone` is completely normal. -/
theorem completelyNormalSpace : CompletelyNormalSpace RayExtensionBernsteinCone := by
  let _ : TopologicalSpace.MetrizableSpace (UniformCone BernsteinPlane.carrier) := metrizable_cone
  exact inferInstance

/-- `RayExtensionBernsteinCone` is arc connected. -/
theorem injectivelyPathConnectedSpace : InjectivelyPathConnectedSpace RayExtensionBernsteinCone
    := by
  let _ : InjectivelyPathConnectedSpace (UniformCone BernsteinPlane.carrier) :=
    UniformCone.injectivelyPathConnectedSpace_any
  exact inferInstance

/-- `RayExtensionBernsteinCone` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace RayExtensionBernsteinCone := by
  let _ : LocallyConnectedSpace BernsteinPlane.carrier := BernsteinPlane.locallyConnectedSpace
  let _ : LocallyConnectedSpace (UniformCone BernsteinPlane.carrier) :=
    UniformCone.locallyConnectedSpace
  exact RayExtension.locallyConnectedSpace_iff.2 inferInstance

/-- `RayExtensionBernsteinCone` is not locally path connected. -/
theorem not_locallyPathConnectedSpace : ¬LocallyPathConnectedSpace RayExtensionBernsteinCone := by
  intro h
  let _ : LocallyPathConnectedSpace (UniformCone BernsteinPlane.carrier) :=
    RayExtension.locallyPathConnectedSpace_iff.1 h
  let _ : LocallyPathConnectedSpace BernsteinPlane.carrier :=
    UniformCone.locallyPathConnectedSpace_of
  let _ : TotallyPathDisconnectedSpace BernsteinPlane.carrier :=
    BernsteinPlane.totally_path_disconnected
  let _ : DiscreteTopology BernsteinPlane.carrier :=
    TotallyPathDisconnectedSpace.discreteTopology
  let _ : PreconnectedSpace BernsteinPlane.carrier :=
    Subtype.preconnectedSpace BernsteinPlane.isPreconnected_carrier
  have hsub : Subsingleton BernsteinPlane.carrier :=
    subsingleton_of_discreteTopology_of_preconnectedSpace
  obtain ⟨x, hx0, hx⟩ := BernsteinPlane.meets (BernsteinPlane.vertical 0)
  obtain ⟨y, hy1, hy⟩ := BernsteinPlane.meets (BernsteinPlane.vertical 1)
  have heq : (⟨x, hx⟩ : BernsteinPlane.carrier) = ⟨y, hy⟩ := hsub.elim _ _
  have hfst : x.1 = y.1 := congrArg (fun p : BernsteinPlane.carrier ↦ p.val.1) heq
  change x.1 = 0 at hx0
  change y.1 = 1 at hy1
  linarith

/-- `RayExtensionBernsteinCone` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace RayExtensionBernsteinCone :=
  RayExtension.not_biconnectedSpace

/-- `RayExtensionBernsteinCone` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace RayExtensionBernsteinCone :=
  RayExtension.not_scatteredSpace

/-- `RayExtensionBernsteinCone` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace RayExtensionBernsteinCone :=
  RayExtension.not_countablyMetacompactSpace

end RayExtensionBernsteinCone

end TopologyByExample

end

end _Consolidated_012
