/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Group.FunctionSeries
public import Mathlib.MeasureTheory.Constructions.Polish.Basic
public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.Topology.Piecewise
public import TopologyByExample.Spaces.Polish.Bundle08
public import TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Spaces.CofiniteAndFilter.Bundle02
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.General.Bundle10
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.Separation
public import TopologyByExample.Theorems.UltrafilterHalfCorkscrew

/-!
# `TopologyByExample.Theorems.Polish.Bundle07`

Consolidated from 12 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.BiconnectedBridge
section _Consolidated_001

/-!
# A perfectly normal ultrafilter bridge

Countably many copies of the punctured Knaster–Kuratowski fan approach a single point along
a free ultrafilter. A clopen neighbourhood of that point contains the marked point of
ultrafilter-many copies, although the marked points form a closed discrete set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.UltrafilterCorkscrew

namespace TopologyByExample.BiconnectedBridge

noncomputable section

/-- The parameter space of the punctured fan. -/
abbrev Z := KnasterKuratowski.params

/-- The foot of a fixed leg. -/
abbrev p : Z := KnasterKuratowski.baseParam

/-- A second point of the same leg. -/
def q : Z :=
  ⟨(KnasterKuratowski.someEndpoint, 1 / 4), KnasterKuratowski.someEndpoint_mem.1,
    ⟨by norm_num, by norm_num⟩, iff_of_true KnasterKuratowski.someEndpoint_mem ⟨1 / 4, by norm_num⟩⟩

/-- The two parameters differ in height. -/
theorem p_ne_q : p ≠ q := by
  intro h
  have := congrArg (fun x : Z ↦ x.val.2) h
  norm_num [p, KnasterKuratowski.baseParam, q] at this

/-- The only point over infinity is the foot of the fixed leg. -/
abbrev Space := {x : Z × UltrafilterNat // x.2 = .infty → x.1 = p}

/-- The point over infinity. -/
def neg : Space := ⟨(p, .infty), fun _ ↦ rfl⟩

/-- Inclusion of one copy of the punctured fan. -/
def slice (n : ℕ) (z : Z) : Space :=
  ⟨(z, .ofNat n), fun h ↦ (UltrafilterNat.ofNat_ne_infty n h).elim⟩

/-- The marked point of a finite row. -/
def topPt (n : ℕ) : Space := slice n q

/-- Marked points in distinct rows are distinct. -/
theorem topPt_injective : Function.Injective topPt := fun _ _ h ↦
  UltrafilterNat.ofNat_injective (congrArg (fun x : Space ↦ x.val.2) h)

/-- Every marked point lies in a finite row. -/
theorem topPt_ne_neg (n : ℕ) : topPt n ≠ neg := fun h ↦
  UltrafilterNat.ofNat_ne_infty n (congrArg (fun x : Space ↦ x.val.2) h)

/-- Including the base points of the rows embeds the single ultrafilter space. -/
def spine (t : UltrafilterNat) : Space := ⟨(p, t), fun _ ↦ rfl⟩

/-- The inclusion of the feet is continuous. -/
theorem continuous_spine : Continuous spine :=
  (continuous_const.prodMk continuous_id).subtype_mk _

/-- Projection onto the row coordinate is a continuous left inverse to the spine. -/
theorem isEmbedding_spine : IsEmbedding spine :=
  IsEmbedding.of_leftInverse (fun _ ↦ rfl) (continuous_snd.comp continuous_subtypeVal)
    continuous_spine

/-- The inclusion of each row is continuous. -/
theorem continuous_slice (n : ℕ) : Continuous (slice n) :=
  (continuous_id.prodMk continuous_const).subtype_mk _

/-- The finite row of index n. -/
def row (n : ℕ) : Set Space := (fun x : Space ↦ x.val.2) ⁻¹' {UltrafilterNat.ofNat n}

/-- Each finite row is clopen. -/
theorem isClopen_row (n : ℕ) : IsClopen (row n) :=
  (UltrafilterNat.isClopen_singleton_ofNat n).preimage (continuous_snd.comp continuous_subtypeVal)

/-- A marked point lies on its own row alone. -/
@[simp] theorem topPt_mem_row (i n : ℕ) : topPt i ∈ row n ↔ i = n :=
  UltrafilterNat.ofNat_injective.eq_iff

/-- The lower endpoint belongs to no finite row. -/
@[simp] theorem neg_notMem_row (n : ℕ) : neg ∉ row n :=
  fun h ↦ UltrafilterNat.ofNat_ne_infty n h.symm

/-- Every point is the lower endpoint or belongs to a finite row. -/
theorem eq_neg_or_slice (x : Space) : x = neg ∨ ∃ n z, x = slice n z := by
  obtain ⟨⟨z,t⟩, h⟩ := x
  cases t with
  | infty => exact Or.inl (Subtype.ext (Prod.ext (h rfl) rfl))
  | ofNat n => exact Or.inr ⟨n, z, rfl⟩

/-- The whole set of marked points is the fibre above the parameter q. -/
theorem range_topPt : range topPt = (fun x : Space ↦ x.val.1) ⁻¹' {q} := by
  ext x
  rcases eq_neg_or_slice x with rfl | ⟨n,z,rfl⟩
  · exact iff_of_false (fun ⟨i,hi⟩ ↦ topPt_ne_neg i hi) p_ne_q
  · constructor
    · rintro ⟨i,hi⟩
      exact (congrArg (fun x : Space ↦ x.val.1) hi).symm
    · intro hz
      exact ⟨n, congrArg (slice n) (show z = q from hz).symm⟩

/-- Every set of marked points is closed. -/
theorem isClosed_topPts (D : Set ℕ) : IsClosed (topPt '' D) := by
  have hclosed : IsClosed (range topPt) := by
    rw [range_topPt]
    exact isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  have he : topPt '' D = range topPt \ ⋃ n ∈ Dᶜ, row n := by
    ext x
    constructor
    · rintro ⟨i,hi,rfl⟩
      refine ⟨mem_range_self i, ?_⟩
      simpa using hi
    · rintro ⟨⟨i,rfl⟩, h⟩
      exact ⟨i, by simpa using h, rfl⟩
  rw [he]
  exact hclosed.sdiff (isOpen_biUnion fun n _ ↦ (isClopen_row n).isOpen)

/-- Every subset of the lower endpoint and the upper endpoints is closed. -/
theorem isClosed_of_subset_ports {s : Set Space} (hs : s ⊆ insert neg (range topPt)) :
    IsClosed s := by
  classical
  have he : s = (s ∩ {neg}) ∪ topPt '' (topPt ⁻¹' s) := by
    rw [image_preimage_eq_inter_range]
    ext x
    specialize @hs x
    simp only [mem_insert_iff, mem_union, mem_inter_iff, mem_singleton_iff] at *
    tauto
  rw [he]
  exact ((finite_singleton neg).subset inter_subset_right).isClosed.union (isClosed_topPts _)

/-- Keep the lower point and all rows in the index set. -/
def keep (D : Set ℕ) : Set Space := (fun x : Space ↦ x.val.2) ⁻¹' UltrafilterNat.opt D

/-- The lower endpoint belongs to each retained subspace. -/
@[simp] theorem neg_mem_keep (D : Set ℕ) : neg ∈ keep D := trivial

/-- A finite row is retained exactly when its index is retained. -/
@[simp] theorem slice_mem_keep (D : Set ℕ) (n : ℕ) (z : Z) : slice n z ∈ keep D ↔ n ∈ D := Iff.rfl

/-- Keeping the rows indexed by an ultrafilter member gives a clopen subspace. -/
theorem isClopen_keep {D : Set ℕ} (hD : D ∈ freeU) : IsClopen (keep D) :=
  (UltrafilterNat.isClopen_opt hD).preimage (continuous_snd.comp continuous_subtypeVal)

/-- On any ultrafilter-large collection of rows, a clopen neighbourhood of the lower point
contains ultrafilter-many marked points. -/
theorem mem_freeU_of_isClopen {D : Set ℕ} (hD : D ∈ freeU) {V : Set (keep D)}
    (hV : IsClopen V) (hneg : ⟨neg, neg_mem_keep D⟩ ∈ V) :
    {n | ∃ h : n ∈ D, (⟨topPt n, h⟩ : keep D) ∈ V} ∈ freeU := by
  have hopen : IsOpen ((↑) '' V : Set Space) :=
    (isClopen_keep hD).isOpen.isOpenEmbedding_subtypeVal.isOpenMap _ hV.isOpen
  have hbase : neg ∈ ((↑) '' V : Set Space) := ⟨_, hneg, rfl⟩
  have htrace := UltrafilterNat.isOpen_iff.mp (hopen.preimage continuous_spine) hbase
  refine mem_of_superset htrace ?_
  rintro n ⟨x,hx,he⟩
  have hn : n ∈ D := show spine (.ofNat n) ∈ keep D from he ▸ x.property
  let f (z : Z) : keep D := ⟨slice n z, hn⟩
  have hf : Continuous f := (continuous_slice n).subtype_mk _
  have hp : f p ∈ V := by
    have h : f p = x := Subtype.ext he.symm
    rwa [h]
  exact ⟨hn, KnasterKuratowski.mem_of_isClopen (hV.preimage hf) (a := p) (b := q) rfl hp⟩

/-- The lower piece after removing the marked points on the retained rows. -/
def lower (D : Set ℕ) : Set Space := keep D \ topPt '' D

/-- The lower piece is open for ultrafilter-large index sets. -/
theorem isOpen_lower {D : Set ℕ} (hD : D ∈ freeU) : IsOpen (lower D) :=
  (isClopen_keep hD).isOpen.sdiff (isClosed_topPts D)

/-- The lower piece contains the lower endpoint. -/
@[simp] theorem neg_mem_lower (D : Set ℕ) : neg ∈ lower D :=
  ⟨trivial, fun ⟨i,_,hi⟩ ↦ topPt_ne_neg i hi⟩

/-- The lower piece contains no upper endpoint. -/
@[simp] theorem topPt_notMem_lower (D : Set ℕ) (n : ℕ) : topPt n ∉ lower D :=
  fun hn ↦ hn.2 ⟨n, hn.1, rfl⟩

/-- The union of the other finite rows is open. -/
theorem isOpen_outside_rows (D : Set ℕ) : IsOpen (⋃ n ∈ Dᶜ, row n) :=
  isOpen_biUnion fun n _ ↦ (isClopen_row n).isOpen

/-- The lower piece and remaining full rows cover the complement of the removed marks. -/
theorem lower_union_rows (D : Set ℕ) : lower D ∪ (⋃ n ∈ Dᶜ, row n) = (topPt '' D)ᶜ := by
  have h : (⋃ n ∈ Dᶜ, row n) = (keep D)ᶜ := by
    ext x
    rcases eq_neg_or_slice x with rfl | ⟨n,z,rfl⟩
    · simp
    · simp [row, slice, keep, UltrafilterNat.ofNat_injective.eq_iff]
  rw [h]
  ext x
  have hx : x ∈ topPt '' D → x ∈ keep D := by
    rintro ⟨n, hn, rfl⟩
    exact hn
  change (x ∈ keep D ∧ x ∉ topPt '' D ∨ x ∉ keep D) ↔ x ∉ topPt '' D
  tauto

instance : TotallyDisconnectedSpace Space := by
  let : TotallySeparatedSpace UltrafilterNat :=
    totallySeparatedSpace_iff_exists_isClopen.mpr fun x y h ↦ by
      obtain ⟨s,hs,hx,hsub⟩ := UltrafilterNat.exists_isClopen_subset isOpen_compl_singleton
        (mem_compl_singleton_iff.mpr h)
      exact ⟨s, hs, hx, fun hy ↦ hsub hy rfl⟩
  infer_instance

instance : HereditarilyLindelofSpace Space := by
  refine ⟨fun s _ ↦ ?_⟩
  have he : s = (s ∩ {neg}) ∪ (⋃ n, slice n '' (slice n ⁻¹' s)) := by
    ext x
    constructor
    · intro hx
      rcases eq_neg_or_slice x with rfl | ⟨n,z,rfl⟩
      · exact Or.inl ⟨hx,rfl⟩
      · exact Or.inr (mem_iUnion.mpr ⟨n, z, hx, rfl⟩)
    · rintro (h | h)
      · exact h.1
      · obtain ⟨n,z,hz,rfl⟩ := mem_iUnion.mp h
        exact hz
  rw [he]
  exact ((finite_singleton neg).subset inter_subset_right).isLindelof.union
    (isLindelof_iUnion fun n ↦ (HereditarilyLindelofSpace.isLindelof _).image (continuous_slice n))

instance : PerfectlyNormalSpace Space :=
  perfectlyNormalSpace_of_regularSpace_of_hereditarilyLindelofSpace

/-- The image of a slice is a finite row. -/
theorem range_slice (n : ℕ) : range (slice n) = row n := by
  ext x
  constructor
  · rintro ⟨z, rfl⟩
    exact rfl
  · intro hx
    exact ⟨x.val.1, Subtype.ext (Prod.ext rfl (show x.val.2 = .ofNat n from hx).symm)⟩

/-- Each copy of the punctured fan is openly embedded. -/
theorem isOpenEmbedding_slice (n : ℕ) : IsOpenEmbedding (slice n) :=
  ⟨IsEmbedding.of_leftInverse (fun _ ↦ rfl) (continuous_fst.comp continuous_subtypeVal)
      (continuous_slice n),
    range_slice n ▸ (isClopen_row n).isOpen⟩

/-- The embedded ultrafilter space obstructs first countability of the bridge. -/
theorem not_firstCountableTopology : ¬ FirstCountableTopology Space := by
  intro _
  let : FirstCountableTopology UltrafilterNat := isEmbedding_spine.firstCountableTopology
  let f : SingleUltrafilter freeU → UltrafilterNat :=
    fun x ↦ (SingleUltrafilter.equivOption freeU x).elim .infty .ofNat
  let g : UltrafilterNat → SingleUltrafilter freeU
    | .infty => SingleUltrafilter.point freeU
    | .ofNat n => SingleUltrafilter.nat freeU n
  have hf : Continuous f := continuous_def.mpr fun s hs ↦
    SingleUltrafilter.isOpen_iff.mpr (UltrafilterNat.isOpen_iff.mp hs)
  have hg : Continuous g := continuous_def.mpr fun s hs ↦
    UltrafilterNat.isOpen_iff.mpr (SingleUltrafilter.isOpen_iff.mp hs)
  have hi : IsEmbedding f := IsEmbedding.of_leftInverse (fun x ↦ by cases x <;> rfl) hg hf
  let : FirstCountableTopology (SingleUltrafilter freeU) := hi.firstCountableTopology
  let : T1Space (SingleUltrafilter freeU) := hi.t1Space
  let : AnticompactSpace (SingleUltrafilter freeU) := SingleUltrafilter.anticompactSpace
  let : SequentiallyDiscreteSpace (SingleUltrafilter freeU) :=
    AnticompactSpace.sequentiallyDiscreteSpace
  let : DiscreteTopology (SingleUltrafilter freeU) := SequentiallyDiscreteSpace.discreteTopology
  exact SingleUltrafilter.not_isOpen_singleton_point
    (isOpen_discrete ({SingleUltrafilter.point freeU} : Set (SingleUltrafilter freeU)))

end

end TopologyByExample.BiconnectedBridge

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.BiconnectedBridgeTreeBasic
section _Consolidated_002

/-!
# The tree of ultrafilter bridges

Each vertex is the lower port of a fresh copy of the bridge. The upper ports are shared
throughout the tree. The seed and the bridges give the final topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.BiconnectedBridge

namespace TopologyByExample

universe u

/-- Ordinary points of the bridge become children of their attachment vertex. -/
abbrev BiconnectedBridge.Ord :=
  {x : BiconnectedBridge.Space // x ≠ neg ∧ ∀ n, x ≠ topPt n}

/-- The ultrafilter bridge tree over a base space `B`: a countable set of apexes `.apex n`,
a stage-`0` copy of `B`, and recursively fresh ordinary bridge children `.child w p`
attached to every existing node `w`. -/
inductive BiconnectedBridgeTree (B : Type u) : Type u where
  /-- The `n`-th global apex point shared by the upper boundaries of all bridge copies. -/
  | apex (n : ℕ)
  /-- A stage-`0` base point. -/
  | base (b : B)
  /-- An ordinary point of the bridge copy attached at `parent`. -/
  | child (parent : BiconnectedBridgeTree B) (p : BiconnectedBridge.Ord)

namespace BiconnectedBridgeTree

section Basic

variable {B : Type*}

/-- Tree depth of a node: `0` on apexes and base points, `w.depth + 1` on children of `w`. -/
def depth : BiconnectedBridgeTree B → ℕ
  | .apex _ => 0
  | .base _ => 0
  | .child w _ => w.depth + 1

/-- `apex` is injective. -/
theorem apex_injective : Function.Injective (apex (B := B)) := fun _ _ h ↦ by cases h; rfl

/-- `base` is injective. -/
theorem base_injective : Function.Injective (base (B := B)) := fun _ _ h ↦ by cases h; rfl

/-- The bridge map sends the lower port to its attachment vertex, each upper port to the
corresponding global apex and ordinary points to fresh children. At the vertex `.apex n`,
the lower port and `topPt n` have the same image. -/
def copy (w : BiconnectedBridgeTree B) (x : BiconnectedBridge.Space) : BiconnectedBridgeTree B := by
  classical
  exact if hneg : x = neg then w
    else if htop : ∃ n, x = topPt n then .apex htop.choose
    else .child w ⟨x, hneg, fun n hn ↦ htop ⟨n, hn⟩⟩

@[simp]
theorem copy_neg (w : BiconnectedBridgeTree B) : copy w neg = w := by
  unfold copy
  exact dite_eq_left rfl

@[simp]
theorem copy_topPt (w : BiconnectedBridgeTree B) (n : ℕ) :
    copy w (topPt n) = .apex n := by
  classical
  unfold copy
  rw [dite_eq_right (topPt_ne_neg n)]
  have hex : ∃ m, topPt n = topPt m := ⟨n, rfl⟩
  rw [dite_eq_left hex]
  exact congrArg apex (topPt_injective hex.choose_spec).symm

@[simp]
theorem copy_ord (w : BiconnectedBridgeTree B) (p : BiconnectedBridge.Ord) :
    copy w p.val = .child w p := by
  classical
  unfold copy
  rw [dite_eq_right p.property.1]
  have hnot : ¬∃ n, p.val = topPt n := fun ⟨n, hn⟩ ↦ p.property.2 n hn
  rw [dite_eq_right hnot]

/-- Every bridge point is the lower port, an upper port or an ordinary point. -/
theorem bridge_cases (x : BiconnectedBridge.Space) :
    x = neg ∨ (∃ n, x = topPt n) ∨ ∃ p : BiconnectedBridge.Ord, x = p.val := by
  by_cases hneg : x = neg
  · exact Or.inl hneg
  · by_cases htop : ∃ n, x = topPt n
    · exact Or.inr (Or.inl htop)
    · exact Or.inr (Or.inr ⟨⟨x, hneg, fun n hn ↦ htop ⟨n, hn⟩⟩, rfl⟩)

/-- Characterization of `x ∈ copy w ⁻¹' s`. -/
theorem mem_copy_preimage {w : BiconnectedBridgeTree B} {s : Set (BiconnectedBridgeTree B)}
    {x : BiconnectedBridge.Space} :
    x ∈ copy w ⁻¹' s ↔
      (x = neg ∧ w ∈ s) ∨
      (∃ n, x = topPt n ∧ .apex n ∈ s) ∨
      (∃ p : BiconnectedBridge.Ord, x = p.val ∧ .child w p ∈ s) := by
  rcases bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · constructor
    · intro h
      rw [mem_preimage, copy_neg] at h
      exact Or.inl ⟨rfl, h⟩
    · rintro (⟨_, hmem⟩ | ⟨n, hn, _⟩ | ⟨p, hp, _⟩)
      · rwa [mem_preimage, copy_neg]
      · exact (topPt_ne_neg n hn.symm).elim
      · exact (p.property.1 hp.symm).elim
  · constructor
    · intro h
      rw [mem_preimage, copy_topPt] at h
      exact Or.inr (Or.inl ⟨n, rfl, h⟩)
    · rintro (⟨h, _⟩ | ⟨m, hm, hmem⟩ | ⟨p, hp, _⟩)
      · exact (topPt_ne_neg n h).elim
      · rw [mem_preimage, copy_topPt, topPt_injective hm]; exact hmem
      · exact (p.property.2 n hp.symm).elim
  · constructor
    · intro h
      rw [mem_preimage, copy_ord] at h
      exact Or.inr (Or.inr ⟨p, rfl, h⟩)
    · rintro (⟨h, _⟩ | ⟨n, hn, _⟩ | ⟨q, hq, hmem⟩)
      · exact (p.property.1 h).elim
      · exact (p.property.2 n hn).elim
      · have : p = q := Subtype.ext hq
        subst this
        rwa [mem_preimage, copy_ord]

instance : Nonempty (BiconnectedBridgeTree B) := ⟨.apex 0⟩

instance : Nontrivial (BiconnectedBridgeTree B) :=
  ⟨⟨.apex 0, .apex 1, fun h ↦ by cases h⟩⟩

/-- `BiconnectedBridgeTree B` is unconditionally nontrivial (not a subsingleton). -/
theorem not_subsingleton : ¬Subsingleton (BiconnectedBridgeTree B) :=
  not_subsingleton_iff_nontrivial.mpr inferInstance

/-! ### Final topology -/

variable [TopologicalSpace B]

/-- The final topology induced by `base` and all bridge attachments `copy w`. -/
instance : TopologicalSpace (BiconnectedBridgeTree B) where
  IsOpen s := IsOpen (base ⁻¹' s) ∧ ∀ w : BiconnectedBridgeTree B, IsOpen (copy w ⁻¹' s)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ isOpen_univ⟩
  isOpen_inter _ _ h₁ h₂ := ⟨h₁.1.inter h₂.1, fun w ↦ (h₁.2 w).inter (h₂.2 w)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun w ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun s hs ↦ (hS s hs).2 w

/-- Openness criterion in `BiconnectedBridgeTree B`. -/
theorem isOpen_iff {s : Set (BiconnectedBridgeTree B)} :
    IsOpen s ↔ IsOpen (base ⁻¹' s) ∧ ∀ w, IsOpen (copy w ⁻¹' s) := Iff.rfl

/-- Closedness criterion in `BiconnectedBridgeTree B`. -/
theorem isClosed_iff {s : Set (BiconnectedBridgeTree B)} :
    IsClosed s ↔ IsClosed (base ⁻¹' s) ∧ ∀ w, IsClosed (copy w ⁻¹' s) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  simp only [preimage_compl, isOpen_compl_iff]

/-- `base` is continuous. -/
theorem continuous_base : Continuous (base (B := B)) :=
  continuous_def.mpr fun _ h ↦ h.1

/-- Every `copy w` is continuous. -/
theorem continuous_copy (w : BiconnectedBridgeTree B) : Continuous (copy w) :=
  continuous_def.mpr fun _ h ↦ h.2 w

/-- `base : B → BiconnectedBridgeTree B` is a closed embedding. -/
theorem isClosedEmbedding_base : IsClosedEmbedding (base (B := B)) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_base base_injective ?_
  intro F hF
  rw [isClosed_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · rwa [preimage_image_eq _ base_injective]
  · by_cases hw : w ∈ base '' F
    · have heq : copy w ⁻¹' (base '' F) = {BiconnectedBridge.neg} := by
        ext x
        rw [mem_copy_preimage, mem_singleton_iff]
        constructor
        · rintro (⟨rfl, _⟩ | ⟨n, _, ⟨b, _, hb⟩⟩ | ⟨p, _, ⟨b, _, hb⟩⟩)
          · rfl
          · cases hb
          · cases hb
        · rintro rfl
          exact Or.inl ⟨rfl, hw⟩
      rw [heq]
      exact isClosed_singleton
    · have heq : copy w ⁻¹' (base '' F) = ∅ := by
        ext x
        rw [mem_copy_preimage, mem_empty_iff_false, iff_false]
        rintro (⟨_, hmem⟩ | ⟨n, _, ⟨b, _, hb⟩⟩ | ⟨p, _, ⟨b, _, hb⟩⟩)
        · exact hw hmem
        · cases hb
        · cases hb
      rw [heq]
      exact isClosed_empty

omit [TopologicalSpace B] in
/-- Preimage of `{x}` under `copy w` is always closed in `BiconnectedBridge.Space` (finite). -/
theorem isClosed_copy_preimage_singleton (w x : BiconnectedBridgeTree B) :
    IsClosed (copy w ⁻¹' {x}) := by
  cases x with
  | apex n =>
    have hfin : (copy w ⁻¹' {apex n}).Finite := by
      refine ((Set.finite_singleton BiconnectedBridge.neg).union
        (Set.finite_singleton (topPt n))).subset ?_
      intro y hy
      rw [mem_copy_preimage] at hy
      rcases hy with ⟨rfl, _⟩ | ⟨m, rfl, hm⟩ | ⟨_, _, hp⟩
      · exact Or.inl rfl
      · exact Or.inr (congrArg topPt (apex_injective hm))
      · cases hp
    exact hfin.isClosed
  | base b =>
    have hfin : (copy w ⁻¹' {base b}).Finite := by
      refine (Set.finite_singleton BiconnectedBridge.neg).subset ?_
      intro y hy
      rw [mem_copy_preimage] at hy
      rcases hy with ⟨rfl, _⟩ | ⟨_, _, hm⟩ | ⟨_, _, hp⟩
      · rfl
      · cases hm
      · cases hp
    exact hfin.isClosed
  | child w₀ p₀ =>
    have hfin : (copy w ⁻¹' {child w₀ p₀}).Finite := by
      refine ((Set.finite_singleton BiconnectedBridge.neg).union
        (Set.finite_singleton p₀.val)).subset ?_
      intro y hy
      rw [mem_copy_preimage] at hy
      rcases hy with ⟨rfl, _⟩ | ⟨_, _, hm⟩ | ⟨p, rfl, hp⟩
      · exact Or.inl rfl
      · cases hm
      · cases hp; exact Or.inr rfl
    exact hfin.isClosed

omit [TopologicalSpace B] in
/-- Preimage of `apex '' B₀` under `copy w` is closed in `BiconnectedBridge.Space`. -/
theorem isClosed_copy_preimage_apex_image (w : BiconnectedBridgeTree B) (B₀ : Set ℕ) :
    IsClosed (copy w ⁻¹' (apex '' B₀)) := by
  by_cases hw : w ∈ apex '' B₀
  · have heq : copy w ⁻¹' (apex '' B₀) = {BiconnectedBridge.neg} ∪ (topPt '' B₀) := by
      ext y
      rw [mem_copy_preimage, mem_union, mem_singleton_iff]
      constructor
      · rintro (⟨rfl, _⟩ | ⟨n, rfl, ⟨m, hmB, hmn⟩⟩ | ⟨p, _, ⟨m, _, hm⟩⟩)
        · exact Or.inl rfl
        · exact Or.inr ⟨m, hmB, congrArg topPt (apex_injective hmn)⟩
        · cases hm
      · rintro (rfl | ⟨n, hnB, rfl⟩)
        · exact Or.inl ⟨rfl, hw⟩
        · exact Or.inr (Or.inl ⟨n, rfl, ⟨n, hnB, rfl⟩⟩)
    rw [heq]
    exact isClosed_singleton.union (isClosed_topPts B₀)
  · have heq : copy w ⁻¹' (apex '' B₀) = (topPt '' B₀) := by
      ext y
      rw [mem_copy_preimage]
      constructor
      · rintro (⟨_, hmem⟩ | ⟨n, rfl, ⟨m, hmB, hmn⟩⟩ | ⟨p, _, ⟨m, _, hm⟩⟩)
        · exact (hw hmem).elim
        · exact ⟨m, hmB, congrArg topPt (apex_injective hmn)⟩
        · cases hm
      · rintro ⟨n, hnB, rfl⟩
        exact Or.inr (Or.inl ⟨n, rfl, ⟨n, hnB, rfl⟩⟩)
    rw [heq]
    exact isClosed_topPts B₀

/-- Every subset of the global apexes is closed. -/
theorem isClosed_apex_image (D : Set ℕ) : IsClosed (apex (B := B) '' D) := by
  apply isClosed_iff.mpr
  refine ⟨?_, fun w ↦ isClosed_copy_preimage_apex_image w D⟩
  have he : base ⁻¹' (apex '' D) = (∅ : Set B) := by ext b; simp
  rw [he]; exact isClosed_empty

/-- `BiconnectedBridgeTree B` is `T₁` whenever `B` is `T₁`. -/
theorem t1Space [T1Space B] : T1Space (BiconnectedBridgeTree B) := by
  refine ⟨fun x ↦ ?_⟩
  rw [isClosed_iff]
  refine ⟨?_, fun w ↦ isClosed_copy_preimage_singleton w x⟩
  cases x with
  | base b =>
    have : base ⁻¹' {base b} = {b} := by ext c; simp [base_injective.eq_iff]
    rw [this]; exact isClosed_singleton
  | apex n =>
    have : (base (B := B)) ⁻¹' {apex n} = ∅ := by ext c; simp
    rw [this]; exact isClosed_empty
  | child w₀ p₀ =>
    have : (base (B := B)) ⁻¹' {child w₀ p₀} = ∅ := by ext c; simp
    rw [this]; exact isClosed_empty


end Basic

end BiconnectedBridgeTree

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.BiconnectedBridgeTransfers
section _Consolidated_003

/-!
# Interpolating separating functions on a bridge tree

A real function defined on the seed extends continuously across each bridge while
taking prescribed values on two closed sets. The function on the seed may be arbitrary.
On an open subspace, continuity on the seed and on every restricted bridge gives
continuity throughout the subspace by the final topology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology
open TopologyByExample.BiconnectedBridge

namespace TopologyByExample.BiconnectedBridgeTree

variable {B : Type*} [TopologicalSpace B]
private abbrev T (B : Type*) := BiconnectedBridgeTree B

private def endValues (a : ℕ → ℝ) (r : ℝ) (z : Space) : ℝ := by
  classical
  exact if z = neg then r else a (Function.invFun topPt z)

@[simp] private theorem endValues_neg (a : ℕ → ℝ) (r : ℝ) : endValues a r neg = r := by
  simp [endValues]

@[simp] private theorem endValues_topPt (a : ℕ → ℝ) (r : ℝ) (n : ℕ) :
    endValues a r (topPt n) = a n := by
  simp [endValues, topPt_ne_neg, Function.leftInverse_invFun topPt_injective n]

/-- A label at a vertex in the chosen subspace respects both prescribed values. -/
private def Good (D F₀ F₁ : Set (T B)) (x : T B) (v : ℝ) : Prop :=
  x ∈ D → (x ∈ F₀ → v = 0) ∧ (x ∈ F₁ → v = 1)

private theorem extendBridge (D F₀ F₁ : Set (T B)) (h₀ : IsClosed F₀) (h₁ : IsClosed F₁)
    (hd : ∀ x ∈ D, x ∈ F₀ → x ∉ F₁)
    (a : ℕ → ℝ) (ha : ∀ n, Good D F₀ F₁ (apex n) (a n))
    (w : T B) (r : ℝ) (hr : Good D F₀ F₁ w r) :
    ∃ g : Space → ℝ, ContinuousOn g (copy w ⁻¹' D) ∧ g neg = r ∧
      (∀ n, g (topPt n) = a n) ∧ ∀ u, Good D F₀ F₁ (copy w u) (g u) := by
  classical
  let V := copy w ⁻¹' D
  let j : V → T B := copy w ∘ Subtype.val
  have hj : Continuous j := (continuous_copy w).comp continuous_subtypeVal
  let P : Set V := Subtype.val ⁻¹' insert neg (range topPt)
  have hP : ∀ s ⊆ P, IsClosed s := by
    intro s hs
    have hc := isClosed_of_subset_ports (s := Subtype.val '' s) (image_subset_iff.mpr hs)
    have he : (Subtype.val : V → Space) ⁻¹' (Subtype.val '' s) = s :=
      Set.preimage_image_eq _ Subtype.val_injective
    rw [← he]
    exact hc.preimage continuous_subtypeVal
  let K₀ := j ⁻¹' F₀
  let K₁ := j ⁻¹' F₁
  have hc₀ : IsClosed K₀ := h₀.preimage hj
  have hc₁ : IsClosed K₁ := h₁.preimage hj
  let b : V → ℝ := fun z ↦ if z ∈ K₁ then 1 else 0
  have hb₀ : EqOn b 0 K₀ := fun z hz ↦ ite_eq_right (hd _ z.property hz)
  have hb₁ : EqOn b 1 K₁ := fun _ hz ↦ ite_eq_left hz
  have hbc : ContinuousOn b (K₀ ∪ K₁) :=
    (continuousOn_const.congr hb₀).union_of_isClosed (continuousOn_const.congr hb₁) hc₀ hc₁
  have hbound (z : V) (hz : z ∈ P) : Good D F₀ F₁ (j z) (endValues a r z) := by
    obtain ⟨z, hD⟩ := z
    change z ∈ insert neg (range topPt) at hz
    rcases hz with h | ⟨n, rfl⟩
    · obtain rfl : z = neg := h
      simpa [j] using hr
    · simpa [j] using ha n
  obtain ⟨v, hvP, hvK⟩ := exists_extension_on_ports P (K₀ ∪ K₁) hP (hc₀.union hc₁)
    (endValues a r ∘ Subtype.val) b hbc (by
      rintro z ⟨hp, hk⟩
      rcases hk with hz | hz
      · exact ((hbound z hp z.property).1 hz).trans (hb₀ hz).symm
      · exact ((hbound z hp z.property).2 hz).trans (hb₁ hz).symm)
  let g : Space → ℝ := fun z ↦ if hz : z ∈ V then v ⟨z, hz⟩ else endValues a r z
  have hgv (z : V) : g z = v z := dite_eq_left z.property
  have hgp (z : Space) (hp : z ∈ insert neg (range topPt)) : g z = endValues a r z := by
    by_cases hz : z ∈ V
    · exact (hgv ⟨z, hz⟩).trans (hvP (x := ⟨z, hz⟩) hp)
    · exact dite_eq_right hz
  refine ⟨g, continuousOn_iff_continuous_domRestrict.mpr ?_,
    (hgp neg (Or.inl rfl)).trans (endValues_neg ..),
    fun n ↦ (hgp _ (Or.inr (mem_range_self n))).trans (endValues_topPt ..), ?_⟩
  · exact v.continuous.congr fun z ↦ (hgv z).symm
  · intro z hz
    let u : V := ⟨z, hz⟩
    exact ⟨fun h ↦ (hgv u).trans ((hvK (Or.inl h)).trans (hb₀ h)),
      fun h ↦ (hgv u).trans ((hvK (Or.inr h)).trans (hb₁ h))⟩

/-- Extend compatible seed values across each attachment. On each bridge the extension
is continuous on the inverse image of the chosen set. -/
theorem interpolateOn (D F₀ F₁ : Set (BiconnectedBridgeTree B))
    (h₀ : IsClosed F₀) (h₁ : IsClosed F₁) (hd : ∀ x ∈ D, x ∈ F₀ → x ∉ F₁)
    (seed : B → ℝ) (hs₀ : EqOn seed 0 (base ⁻¹' (D ∩ F₀)))
    (hs₁ : EqOn seed 1 (base ⁻¹' (D ∩ F₁))) :
    ∃ f : BiconnectedBridgeTree B → ℝ, f ∘ base = seed ∧
      (∀ w, ContinuousOn (f ∘ copy w) (copy w ⁻¹' D)) ∧
      EqOn f 0 (D ∩ F₀) ∧ EqOn f 1 (D ∩ F₁) := by
  classical
  let G := Good D F₀ F₁
  let a : ℕ → ℝ := fun n ↦ if apex n ∈ F₁ then 1 else 0
  have ha (n : ℕ) : G (apex n) (a n) :=
    fun hD ↦ ⟨fun h ↦ ite_eq_right (hd _ hD h), fun h ↦ ite_eq_left h⟩
  choose g hcont hneg htop hgood using fun (w : T B) (r : {r : ℝ // G w r}) ↦
    extendBridge D F₀ F₁ h₀ h₁ hd a ha w r r.property
  let val (x : T B) : {r : ℝ // G x r} := BiconnectedBridgeTree.rec
    (motive := fun y ↦ {r : ℝ // G y r}) (fun n ↦ ⟨a n, ha n⟩)
    (fun b ↦ ⟨seed b, fun hD ↦ ⟨fun h ↦ hs₀ ⟨hD, h⟩, fun h ↦ hs₁ ⟨hD, h⟩⟩⟩)
    (fun w p t ↦ ⟨g w t p, by simpa using hgood w t p.val⟩) x
  let f : T B → ℝ := fun x ↦ (val x).val
  refine ⟨f, rfl, fun w ↦ ?_, fun x hx ↦ ((val x).property hx.1).1 hx.2,
    fun x hx ↦ ((val x).property hx.1).2 hx.2⟩
  refine (hcont w (val w)).congr fun z _ ↦ ?_
  rcases bridge_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
  · simpa [Function.comp_def] using (hneg w (val w)).symm
  · rw [Function.comp_apply, copy_topPt]
    exact (htop w (val w) n).symm
  · rw [Function.comp_apply, copy_ord]

/-- Interpolate two closed sets on every bridge, retaining the given seed function.
When the seed function is continuous the final topology gives continuity on the tree. -/
theorem interpolate (F₀ F₁ : Set (BiconnectedBridgeTree B))
    (h₀ : IsClosed F₀) (h₁ : IsClosed F₁) (hd : Disjoint F₀ F₁)
    (seed : B → ℝ) (hs₀ : EqOn seed 0 (base ⁻¹' F₀)) (hs₁ : EqOn seed 1 (base ⁻¹' F₁)) :
    ∃ f : BiconnectedBridgeTree B → ℝ, f ∘ base = seed ∧
      (∀ w, Continuous (f ∘ copy w)) ∧ EqOn f 0 F₀ ∧ EqOn f 1 F₁ := by
  simpa using interpolateOn univ F₀ F₁ h₀ h₁ (fun _ _ h ↦ Set.disjoint_left.mp hd h)
    seed (by simpa using hs₀) (by simpa using hs₁)

end TopologyByExample.BiconnectedBridgeTree

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.BiconnectedBridgeTransfersSeparation
section _Consolidated_004

/-!
# Separation properties of the ultrafilter bridge tree

An interpolating function on the seed determines a separator on the whole tree.
Hereditary normality follows by the same interpolation on each open subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology unitInterval
open TopologyByExample.BiconnectedBridge

namespace TopologyByExample.BiconnectedBridgeTree

variable {B : Type*} [TopologicalSpace B]
private abbrev Tree (B : Type*) := BiconnectedBridgeTree B

private theorem treeContinuousOn {D : Set (Tree B)} (hD : IsOpen D) {f : Tree B → ℝ}
    (hs : ContinuousOn (f ∘ base) (base ⁻¹' D))
    (hc : ∀ w, ContinuousOn (f ∘ copy w) (copy w ⁻¹' D)) : ContinuousOn f D := by
  refine (continuousOn_open_iff hD).mpr fun U hU ↦ isOpen_iff.mpr ⟨?_, ?_⟩
  · exact hs.isOpen_inter_preimage (hD.preimage continuous_base) hU
  · exact fun w ↦ (hc w).isOpen_inter_preimage (hD.preimage (continuous_copy w)) hU

private theorem continuousInterpolate (K L : Set (Tree B)) (hK : IsClosed K) (hL : IsClosed L)
    (hd : Disjoint K L) (seed : C(B, ℝ)) (hz : EqOn seed 0 (base ⁻¹' K))
    (ho : EqOn seed 1 (base ⁻¹' L)) :
    ∃ f : C(Tree B, ℝ), EqOn f 0 K ∧ EqOn f 1 L := by
  obtain ⟨f, hbase, hcopy, hf₀, hf₁⟩ := interpolate K L hK hL hd seed hz ho
  have hcont : Continuous f := continuous_def.mpr fun U hU ↦ isOpen_iff.mpr
    ⟨(show Continuous (f ∘ base) from hbase ▸ seed.continuous).isOpen_preimage _ hU,
      fun w ↦ (hcopy w).isOpen_preimage _ hU⟩
  exact ⟨⟨f, hcont⟩, hf₀, hf₁⟩

private theorem separatedByReal {X : Type*} [TopologicalSpace X] {K L : Set X}
    (f : C(X, ℝ)) (hf₀ : EqOn f 0 K) (hf₁ : EqOn f 1 L) : SeparatedNhds K L := by
  refine ⟨f ⁻¹' Iio (1/2), f ⁻¹' Ioi (1/2), isOpen_Iio.preimage f.continuous,
    isOpen_Ioi.preimage f.continuous, ?_, ?_, ?_⟩
  · intro x hx
    change f x < 1/2
    rw [hf₀ hx]
    norm_num
  · intro x hx
    change 1/2 < f x
    rw [hf₁ hx]
    norm_num
  · exact Set.disjoint_left.mpr fun _ h₁ h₂ ↦ lt_asymm h₁ h₂

/-- Normality of the seed gives normality of the tree. -/
theorem normalSpace [NormalSpace B] : NormalSpace (BiconnectedBridgeTree B) := by
  refine ⟨fun K L hK hL hd ↦ ?_⟩
  obtain ⟨s, hs₀, hs₁, _⟩ := exists_continuous_zero_one_of_isClosed
    (hK.preimage continuous_base) (hL.preimage continuous_base) (hd.preimage base)
  obtain ⟨f, hf₀, hf₁⟩ := continuousInterpolate K L hK hL hd s hs₀ hs₁
  exact separatedByReal f hf₀ hf₁

private theorem seedSingletons [FunctionallyHausdorffSpace B] (x y : Tree B) (hxy : x ≠ y) :
    ∃ seed : C(B, ℝ), EqOn seed 0 (base ⁻¹' {x}) ∧ EqOn seed 1 (base ⁻¹' {y}) := by
  by_cases hx : x ∈ range (base (B := B))
  · obtain ⟨b, rfl⟩ := hx
    by_cases hy : y ∈ range (base (B := B))
    · obtain ⟨c, rfl⟩ := hy
      obtain ⟨s, hs₀, hs₁⟩ :=
        FunctionallyHausdorffSpace.exists_continuousMap b c (fun h ↦ hxy (congrArg base h))
      refine ⟨⟨fun t ↦ (s t : ℝ), continuous_subtypeVal.comp s.continuous⟩, ?_, ?_⟩
      · intro z hz
        rw [show z = b from base_injective hz]
        exact congrArg Subtype.val hs₀
      · intro z hz
        rw [show z = c from base_injective hz]
        exact congrArg Subtype.val hs₁
    · exact ⟨0, fun _ _ ↦ rfl, fun z hz ↦ (hy ⟨z, hz⟩).elim⟩
  · exact ⟨1, fun z hz ↦ (hx ⟨z, hz⟩).elim, fun _ _ ↦ rfl⟩

/-- Real functions on the tree separate points whenever they do on the seed. -/
theorem functionallyHausdorffSpace [FunctionallyHausdorffSpace B] :
    FunctionallyHausdorffSpace (BiconnectedBridgeTree B) := by
  have : T1Space (Tree B) := t1Space
  refine functionallyHausdorffSpace_iff_real.mpr fun x y hxy ↦ ?_
  obtain ⟨s, hz, ho⟩ := seedSingletons x y hxy
  obtain ⟨f, hf₀, hf₁⟩ := continuousInterpolate {x} {y} isClosed_singleton isClosed_singleton
    (by simpa using hxy) s hz ho
  exact ⟨f, (hf₀ (mem_singleton x)).trans_ne (zero_ne_one.trans_eq (hf₁ (mem_singleton y)).symm)⟩

/-- Complete regularity passes from a T₁ seed to its tree. -/
theorem completelyRegularSpace [T1Space B] [CompletelyRegularSpace B] :
    CompletelyRegularSpace (BiconnectedBridgeTree B) := by
  have : T1Space (Tree B) := t1Space
  refine ⟨fun x K hK hx ↦ ?_⟩
  obtain ⟨s, hz, ho⟩ : ∃ s : C(B, ℝ), EqOn s 0 (base ⁻¹' {x}) ∧ EqOn s 1 (base ⁻¹' K) := by
    by_cases hb : x ∈ range (base (B := B))
    · obtain ⟨b, rfl⟩ := hb
      obtain ⟨u, hu, hub, huK⟩ := CompletelyRegularSpace.completely_regular b _
        (hK.preimage continuous_base) hx
      refine ⟨⟨fun z ↦ (u z : ℝ), continuous_subtypeVal.comp hu⟩, ?_, ?_⟩
      · intro z hz
        rw [show z = b from base_injective hz]
        exact congrArg Subtype.val hub
      · exact fun _ hz ↦ congrArg Subtype.val (huK hz)
    · exact ⟨1, fun z hz ↦ (hb ⟨z, hz⟩).elim, fun _ _ ↦ rfl⟩
  obtain ⟨f, hf₀, hf₁⟩ := continuousInterpolate {x} K isClosed_singleton hK
    (disjoint_singleton_left.mpr hx) s hz ho
  refine ⟨fun z ↦ projIcc 0 1 zero_le_one (f z), continuous_projIcc.comp f.continuous, ?_, ?_⟩
  · simp [hf₀ (mem_singleton x)]
  · intro z hz
    simp [hf₁ hz]

/-- Hereditary normality of the seed gives hereditary normality of the tree. -/
theorem completelyNormalSpace [CompletelyNormalSpace B] :
    CompletelyNormalSpace (BiconnectedBridgeTree B) := by
  classical
  refine completelyNormalSpace_iff_forall_isOpen_normalSpace.mpr fun D hD ↦
    ⟨fun K L hK hL hd ↦ ?_⟩
  obtain ⟨K', hK', rfl⟩ := isClosed_induced_iff.mp hK
  obtain ⟨L', hL', rfl⟩ := isClosed_induced_iff.mp hL
  let V := base ⁻¹' D
  let j : V → Tree B := base ∘ Subtype.val
  have hj : Continuous j := continuous_base.comp continuous_subtypeVal
  have hdisj (x) (hx : x ∈ D) : x ∈ K' → x ∉ L' :=
    fun h₁ h₂ ↦ Set.disjoint_left.mp hd (show (⟨x, hx⟩ : D) ∈ Subtype.val ⁻¹' K' from h₁) h₂
  obtain ⟨v, hv₀, hv₁, _⟩ := exists_continuous_zero_one_of_isClosed (hK'.preimage hj)
    (hL'.preimage hj) (Set.disjoint_left.mpr fun x ↦ hdisj _ x.property)
  let seed : B → ℝ := fun b ↦ if hb : b ∈ V then v ⟨b, hb⟩ else 0
  have hsv (b : V) : seed b = v b := dite_eq_left b.property
  obtain ⟨f, hfb, hfc, hf₀, hf₁⟩ := interpolateOn D K' L' hK' hL' hdisj seed
    (fun b hb ↦ (hsv ⟨b, hb.1⟩).trans (hv₀ hb.2))
    (fun b hb ↦ (hsv ⟨b, hb.1⟩).trans (hv₁ hb.2))
  have hseed : ContinuousOn seed V := continuousOn_iff_continuous_domRestrict.mpr
    (v.continuous.congr fun b ↦ (hsv b).symm)
  have hcf := treeContinuousOn hD (f := f) (hfb ▸ hseed) hfc
  refine separatedByReal ⟨_, continuousOn_iff_continuous_domRestrict.mp hcf⟩
    (fun b hb ↦ hf₀ ⟨b.property, hb⟩) (fun b hb ↦ hf₁ ⟨b.property, hb⟩)

end TopologyByExample.BiconnectedBridgeTree

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.BiconnectedBridgeTree
section _Consolidated_005

/-!
# Connected sets in the ultrafilter bridge tree

When the seed is totally disconnected, each nontrivial connected subset contains
an ultrafilter-large set of apexes.
Complements of finite ancestor chains are connected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open TopologyByExample.BiconnectedBridge TopologyByExample.UltrafilterCorkscrew

namespace TopologyByExample.BiconnectedBridgeTree

variable {B : Type*} [TopologicalSpace B]

/-- The finite ancestor chain of a node `p` in `BiconnectedBridgeTree B`. -/
def ancestors : BiconnectedBridgeTree B → Set (BiconnectedBridgeTree B)
  | .apex n => {.apex n}
  | .base b => {.base b}
  | .child w q => insert (.child w q) (ancestors w)

omit [TopologicalSpace B] in
/-- Every node belongs to its own ancestor chain. -/
theorem self_mem_ancestors (p : BiconnectedBridgeTree B) : p ∈ ancestors p := by
  cases p <;> simp [ancestors]

omit [TopologicalSpace B] in
/-- The ancestor chain of any node is finite. -/
theorem finite_ancestors (p : BiconnectedBridgeTree B) : (ancestors p).Finite := by
  induction p with
  | apex n => exact Set.finite_singleton _
  | base b => exact Set.finite_singleton _
  | child w q ih => exact ih.insert _

omit [TopologicalSpace B] in
/-- The ancestor chain is upward-closed: if `.child w q ∈ ancestors p`, then `w ∈ ancestors p`. -/
theorem parent_mem_ancestors_of_child {p w : BiconnectedBridgeTree B}
    {q : BiconnectedBridge.Ord} (h : .child w q ∈ ancestors p) : w ∈ ancestors p := by
  induction p with
  | apex n => cases h
  | base b => cases h
  | child u r ih =>
    rcases h with heq | hmem
    · cases heq
      exact Or.inr (self_mem_ancestors w)
    · exact Or.inr (ih hmem)

/-- A subspace containing the children of each of its vertices and an ultrafilter-large
set of apexes is preconnected. -/
theorem preconnected_descendants {S : Set (BiconnectedBridgeTree B)}
    (hchild : ∀ {w : BiconnectedBridgeTree B}, w ∈ S → ∀ p, child w p ∈ S)
    (hD : {n : ℕ | apex n ∈ S} ∈ freeU) : PreconnectedSpace S := by
  classical
  let D := {n : ℕ | (apex n : BiconnectedBridgeTree B) ∈ S}
  have visit {V : Set S} (hV : IsClopen V) (w : S) (hw : w ∈ V) :
      {n | ∃ hn : n ∈ D, (⟨apex n, hn⟩ : S) ∈ V} ∈ freeU := by
    let φ (z : keep D) : S := ⟨copy w.val z.val, by
      rcases bridge_cases z.val with hz | ⟨n, hz⟩ | ⟨r, hz⟩
      · rw [hz, copy_neg]; exact w.property
      · rw [hz, copy_topPt]
        exact (show topPt n ∈ keep D by simpa only [← hz] using z.property)
      · rw [hz, copy_ord]; exact hchild w.property r⟩
    have hφ : Continuous φ := ((continuous_copy w.val).comp continuous_subtypeVal).subtype_mk _
    have h0 : φ ⟨neg, neg_mem_keep D⟩ = w := Subtype.ext (copy_neg _)
    have h := mem_freeU_of_isClopen (D := D) hD (hV.preimage hφ)
      (show φ ⟨neg, neg_mem_keep D⟩ ∈ V by rwa [h0])
    refine mem_of_superset h ?_
    rintro n ⟨hn, hv⟩
    exact ⟨hn, (show φ ⟨topPt n, hn⟩ = ⟨apex n, hn⟩ from Subtype.ext (copy_topPt _ _)) ▸ hv⟩
  apply preconnectedSpace_iff_clopen.mpr
  intro V hV
  by_contra! hn
  obtain ⟨x, hx⟩ := hn.1
  obtain ⟨y, hy⟩ := Set.nonempty_compl.mpr hn.2
  obtain ⟨n, ⟨_, h⟩, ⟨_, h'⟩⟩ := freeU.nonempty_of_mem
    (freeU.inter_mem (visit hV x hx) (visit hV.compl y hy))
  exact h' h

/-- The whole bridge tree is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace (BiconnectedBridgeTree B) := by
  constructor
  rw [isPreconnected_iff_preconnectedSpace]
  apply preconnected_descendants (fun _ _ ↦ trivial)
  exact univ_mem

/-- Every vertex can be avoided by an infinite connected set. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint (BiconnectedBridgeTree B) := by
  intro hdp
  obtain ⟨p, hp⟩ := hdp.exists_point
  let S : Set (BiconnectedBridgeTree B) := (ancestors p)ᶜ
  have hSsub : S ⊆ ({p}ᶜ : Set (BiconnectedBridgeTree B)) :=
    fun _ hx h ↦ hx (h ▸ self_mem_ancestors p)
  let D := {n : ℕ | (apex n : BiconnectedBridgeTree B) ∈ S}
  have hDfin : Dᶜ.Finite := by
    have he : Dᶜ = apex ⁻¹' ancestors p := by ext n; simp [D, S]
    rw [he]; exact (finite_ancestors p).preimage apex_injective.injOn
  have hSconn : IsPreconnected S := isPreconnected_iff_preconnectedSpace.mpr
    (preconnected_descendants (fun hw _ hx ↦ hw (parent_mem_ancestors_of_child hx))
      (mem_freeU_of_cofinite hDfin))
  have hinf : D.Infinite := Set.infinite_of_finite_compl hDfin
  obtain ⟨n, hn⟩ := hinf.nonempty
  obtain ⟨m, hm, hmn⟩ := (hinf.sdiff (Set.finite_singleton n)).nonempty
  exact hmn (apex_injective (hp S hSsub hSconn hm hn))

/-- The finite row containing an ordinary point. -/
private def rowIndex (v : BiconnectedBridge.Ord) : ℕ :=
  ((eq_neg_or_slice v.val).resolve_left v.property.1).choose

private theorem eq_index_slice (v : BiconnectedBridge.Ord) :
    v.val = slice (rowIndex v) v.val.val.1 := by
  obtain ⟨z, h⟩ := ((eq_neg_or_slice v.val).resolve_left v.property.1).choose_spec
  have hz : v.val.val.1 = z := congrArg (fun x : BiconnectedBridge.Space ↦ x.val.1) h
  rwa [hz]

private theorem ordinary_mem_row (v : BiconnectedBridge.Ord) (i : ℕ) :
    v.val ∈ row i ↔ rowIndex v = i := by
  nth_rw 1 [eq_index_slice v]
  exact UltrafilterNat.ofNat_injective.eq_iff

private theorem ordinary_mem_keep (v : BiconnectedBridge.Ord) (D : Set ℕ) :
    v.val ∈ keep D ↔ rowIndex v ∈ D := by
  nth_rw 1 [eq_index_slice v]
  rfl

private theorem ordinary_coord_ne (v : BiconnectedBridge.Ord) : v.val.val.1 ≠ q := by
  intro he
  exact v.property.2 (rowIndex v) (by rw [topPt, ← he]; exact eq_index_slice v)

/-- On the surviving rows each copy may carry its own continuous map, sharing the prescribed
value at the apex. On the ultrafilter-large set of rows whose ports were deleted, children
inherit the value of their parent. -/
private noncomputable def readNode {T : Type} (D : Set ℕ) (a : ℕ → T) (b : B → T)
    (g : BiconnectedBridgeTree B → ℕ → Z → T) : BiconnectedBridgeTree B → T := by
  classical
  exact fun x ↦ x.rec a b (fun w u t ↦ if rowIndex u ∈ D then t else g w (rowIndex u) u.val.val.1)

private theorem readNode_continuousOn {T : Type} [TopologicalSpace T] {D : Set ℕ}
    (hD : D ∈ freeU) (a : ℕ → T) (b : B → T) (hb : Continuous b)
    (g : BiconnectedBridgeTree B → ℕ → Z → T) (hg : ∀ w n, Continuous (g w n))
    (hq : ∀ w n, g w n q = a n) :
    ContinuousOn (readNode D a b g) (apex '' D)ᶜ := by
  classical
  let f := readNode D a b g
  let S : Set (BiconnectedBridgeTree B) := (apex '' D)ᶜ
  have hopen : IsOpen S := (isClosed_apex_image D).isOpen_compl
  apply (continuousOn_open_iff hopen).mpr
  intro V hV
  apply isOpen_iff.mpr
  refine ⟨(hopen.1.inter (hV.preimage hb) : _), fun w ↦ ?_⟩
  apply ContinuousOn.isOpen_inter_preimage _ (hopen.2 w) hV
  apply continuousOn_of_forall_continuousAt
  intro x hx
  have hx' : x ∈ (topPt '' D)ᶜ := by
    rintro ⟨n, hn, rfl⟩
    exact hx ⟨n, hn, (copy_topPt w n).symm⟩
  rw [← lower_union_rows] at hx'
  rcases hx' with hl | hr
  · apply (continuousAt_const (y := f w)).congr_of_eventuallyEq
    filter_upwards [(isOpen_lower hD).mem_nhds hl] with z hz
    rcases bridge_cases z with rfl | ⟨i, rfl⟩ | ⟨u, rfl⟩
    · exact congrArg f (copy_neg w)
    · exact (topPt_notMem_lower D i hz).elim
    · change f (copy w u.val) = f w
      rw [copy_ord]
      simp only [f, readNode, ite_eq_left ((ordinary_mem_keep u D).mp hz.1)]
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hr
    let proj (z : BiconnectedBridge.Space) := z.val.1
    have hpg : Continuous (fun z ↦ g w i (proj z)) :=
      (hg w i).comp (continuous_fst.comp continuous_subtypeVal)
    apply hpg.continuousAt.congr_of_eventuallyEq
    filter_upwards [(isClopen_row i).isOpen.mem_nhds hxi] with z hz
    rcases bridge_cases z with rfl | ⟨k, rfl⟩ | ⟨u, rfl⟩
    · exact (neg_notMem_row i hz).elim
    · obtain rfl := (topPt_mem_row k i).mp hz
      change f (copy w (topPt k)) = g w k q
      rw [copy_topPt]
      exact (hq w k).symm
    · change f (copy w u.val) = g w i u.val.val.1
      rw [copy_ord]
      simp only [f, readNode, (ordinary_mem_row u i).mp hz, ite_eq_right hi]

/-- After deleting a large set of apexes, the surviving apexes form a retract.
The map is also specified at the deleted points for gluing along the original family. -/
theorem apexLabel {D : Set ℕ} (hD : D ∈ freeU) (h0 : 0 ∉ D)
    {X : Type*} [TopologicalSpace X] (a : ℕ → X) :
    ∃ f : BiconnectedBridgeTree B → X, (∀ i, f (apex i) = a i) ∧
      ContinuousOn f (apex '' D)ᶜ ∧ MapsTo f (apex '' D)ᶜ (a '' Dᶜ) := by
  classical
  let r := readNode D id (fun _ : B ↦ 0) (fun _ n _ ↦ n)
  have hr : ContinuousOn r (apex '' D)ᶜ :=
    readNode_continuousOn hD _ _ continuous_const _ (fun _ _ ↦ continuous_const) (fun _ _ ↦ rfl)
  let g (n : ℕ) := if n ∈ D then a 0 else a n
  let f (x : BiconnectedBridgeTree B) := if x ∈ apex '' D then a (r x) else g (r x)
  refine ⟨f, fun i ↦ ?_, ?_, ?_⟩
  · have e : r (apex i) = i := rfl
    by_cases hi : i ∈ D
    · simp only [f, ite_eq_left (mem_image_of_mem apex hi), e]
    · simp [f, e, g, hi]
  · apply ((continuous_of_discreteTopology (f := g)).comp_continuousOn hr).congr
    intro x hx
    exact ite_eq_right hx
  · intro x hx
    simp only [f, ite_eq_right (show x ∉ apex '' D from hx), g]
    split
    · exact ⟨0, h0, rfl⟩
    · rename_i h
      exact ⟨_, h, rfl⟩

/-- A chosen row of a chosen copy distinguishes each of its ordinary children from all
other vertices of at most the same depth, by a map into the totally disconnected fan. -/
private theorem child_contradiction {D : Set ℕ} (hD : D ∈ freeU)
    {C : Set (BiconnectedBridgeTree B)} (hsub : C ⊆ (apex '' D)ᶜ) (hc : IsPreconnected C)
    {w₀ v : BiconnectedBridgeTree B} {u₀ : BiconnectedBridge.Ord}
    (hu : child w₀ u₀ ∈ C) (hv : v ∈ C) (hd : v.depth ≤ (child w₀ u₀).depth)
    (hne : child w₀ u₀ ≠ v) : False := by
  classical
  let i := rowIndex u₀
  let D' : Set ℕ := D \ {i}
  have hD' : D' ∈ freeU :=
    freeU.inter_mem hD (mem_freeU_of_cofinite (s := ({i} : Set ℕ)ᶜ) (by simp))
  let g (w : BiconnectedBridgeTree B) (n : ℕ) (z : Z) := if w = w₀ ∧ n = i then z else q
  let f := readNode D' (fun _ ↦ q) (fun _ : B ↦ q) g
  have hcont : ContinuousOn f (apex '' D')ᶜ :=
    readNode_continuousOn hD' _ _ continuous_const g
      (fun w n ↦ by
        by_cases h : w = w₀ ∧ n = i
        · simp only [g, ite_eq_left h]
          exact ⟨fun _ hV ↦ hV⟩
        · simpa only [g, ite_eq_right h] using (continuous_const : Continuous (fun _ : Z ↦ q)))
      (fun _ _ ↦ by simp [g])
  have step (w : BiconnectedBridgeTree B) (r : BiconnectedBridge.Ord) :
      f (child w r) = if rowIndex r ∈ D' then f w else g w (rowIndex r) r.val.val.1 := by
    by_cases h : rowIndex r ∈ D' <;> simp [f, readNode, h]
  have hsmall (u : BiconnectedBridgeTree B) (hd' : u.depth ≤ w₀.depth) : f u = q := by
    induction u with
    | base _ | apex _ => rfl
    | child w r ih =>
      have hlt : w.depth < w₀.depth := hd'
      have hne' : w ≠ w₀ := fun h ↦ (Nat.lt_irrefl _) (h ▸ hlt)
      rw [step]
      simp [g, hne', ih hlt.le]
  have hval : f (child w₀ u₀) = u₀.val.val.1 := by simp [f, readNode, D', i, g]
  have hs : C ⊆ (apex '' D')ᶜ := hsub.trans (compl_subset_compl.mpr (image_mono sdiff_subset))
  have he : f v = u₀.val.val.1 :=
    ((hc.image f (hcont.mono hs)).subsingleton (mem_image_of_mem f hv)
      (mem_image_of_mem f hu)).trans hval
  cases v with
  | base _ | apex _ => exact ordinary_coord_ne u₀ he.symm
  | child w r =>
    have hle : w.depth ≤ w₀.depth := Nat.le_of_succ_le_succ hd
    rw [step] at he
    rw [hsmall _ hle] at he
    by_cases h : rowIndex r ∈ D'
    · exact ordinary_coord_ne u₀ (by simpa only [ite_eq_left h] using he.symm)
    rw [ite_eq_right h] at he
    by_cases heq : w = w₀ ∧ rowIndex r = i
    · obtain ⟨rfl, hr⟩ := heq
      have hz : r.val.val.1 = u₀.val.val.1 := by simpa only [g, hr, and_self, ite_true] using he
      have hru : r = u₀ := Subtype.ext ((eq_index_slice r).trans
        (by rw [hr, hz]; exact (eq_index_slice u₀).symm))
      exact hne (congrArg (child w) hru.symm)
    · exact ordinary_coord_ne u₀ (by simpa only [g, ite_eq_right heq] using he.symm)

/-- Removing an ultrafilter-large set of apexes leaves a totally disconnected space. -/
theorem isTotallyDisconnected_compl_apex [TotallyDisconnectedSpace B]
    {D : Set ℕ} (hD : D ∈ freeU) :
    IsTotallyDisconnected (apex '' D : Set (BiconnectedBridgeTree B))ᶜ := by
  classical
  intro C hsub hc x hx y hy
  by_contra hne
  have nonbase {u v : BiconnectedBridgeTree B} (hu : u ∈ C) (hv : v ∈ C)
      (hne' : u ≠ v) (hd : v.depth ≤ u.depth) (hn : ∀ b, u ≠ base b) : False := by
    cases u with
    | base b => exact hn b rfl
    | child w r => exact child_contradiction hD hsub hc hu hv hd hne'
    | apex m =>
      let a (n : ℕ) := decide (m = n)
      let f := readNode D a (fun _ : B ↦ false) (fun _ n _ ↦ a n)
      have hf : ContinuousOn f (apex '' D)ᶜ :=
        readNode_continuousOn hD _ _ continuous_const _ (fun _ _ ↦ continuous_const) (fun _ _ ↦ rfl)
      have he : f (apex m) = f v :=
        (hc.image f (hf.mono hsub)).subsingleton (mem_image_of_mem _ hu) (mem_image_of_mem _ hv)
      cases v with
      | base _ => simp [f, readNode, a] at he
      | apex k =>
        have hmk : m = k := by simpa [f, readNode, a] using he
        exact hne' (congrArg apex hmk)
      | child w r => simp [depth] at hd
  have hC_base : C ⊆ range (base (B := B)) := by
    intro z hzC
    by_contra hznot
    have hnonb : ∀ b : B, z ≠ .base b := fun b hb ↦ hznot ⟨b, hb.symm⟩
    have ⟨w, hwC, hzw⟩ : ∃ w ∈ C, z ≠ w := by
      by_cases hzx : z = x
      · exact ⟨y, hy, hzx ▸ hne⟩
      · exact ⟨x, hx, hzx⟩
    by_cases hle : w.depth ≤ z.depth
    · exact nonbase hzC hwC hzw hle hnonb
    · have hwnonb : ∀ b : B, w ≠ .base b := by
        rintro b rfl; simp [depth] at hle
      exact nonbase hwC hzC hzw.symm (Nat.le_of_not_ge hle) hwnonb
  obtain ⟨bx, rfl⟩ := hC_base hx
  obtain ⟨by_, rfl⟩ := hC_base hy
  have hpre : IsPreconnected (base ⁻¹' C) := by
    rw [← isClosedEmbedding_base.isInducing.isPreconnected_image,
      image_preimage_eq_of_subset hC_base]
    exact hc
  have hbxby : bx = by_ :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre hx hy
  exact hne (congrArg base hbxby)

/-- `BiconnectedBridgeTree B` is biconnected whenever `B` is totally disconnected. -/
theorem biconnectedSpace [TotallyDisconnectedSpace B] :
    BiconnectedSpace (BiconnectedBridgeTree B) := by
  let : PreconnectedSpace (BiconnectedBridgeTree B) := preconnectedSpace
  refine ⟨fun S T hS hT hdisj _ ↦ ?_⟩
  by_contra hnot
  push Not at hnot
  rcases hnot with ⟨hSn, hTn⟩
  have hmemU {P : Set (BiconnectedBridgeTree B)} (hP : IsPreconnected P)
      (hPn : ¬P.Subsingleton) : {n : ℕ | .apex n ∈ P} ∈ freeU := by
    by_contra hnotmem
    have hcompl : {n : ℕ | .apex n ∉ P} ∈ freeU := by
      have := (Ultrafilter.mem_or_compl_mem freeU {n : ℕ | .apex n ∈ P}).resolve_left hnotmem
      exact this
    have hPsub : P ⊆ (apex '' {n : ℕ | .apex n ∉ P} : Set (BiconnectedBridgeTree B))ᶜ := by
      rintro z hz ⟨n, hn, rfl⟩
      exact hn hz
    exact hPn (isTotallyDisconnected_compl_apex hcompl P hPsub hP)
  have hSU : {n : ℕ | .apex n ∈ S} ∈ freeU := hmemU hS hSn.not_subsingleton
  have hTU : {n : ℕ | .apex n ∈ T} ∈ freeU := hmemU hT hTn.not_subsingleton
  obtain ⟨n, hnS, hnT⟩ := freeU.nonempty_of_mem (freeU.inter_mem hSU hTU)
  exact disjoint_left.mp hdisj hnS hnT

end TopologyByExample.BiconnectedBridgeTree

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.BiconnectedBridgeTreeNonmetric
section _Consolidated_006

/-!
# A closed copy of the bridge in the tree

The bridge attached to a seed point is closed and embedded. Its ultrafilter subspace
therefore obstructs first countability of the tree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace TopologyByExample.BiconnectedBridge

namespace TopologyByExample.BiconnectedBridgeTree

variable {B : Type*}

/-- A bridge attached to a seed point has pairwise distinct images of its points. -/
theorem injective_copy_base (b : B) : Function.Injective (copy (base b)) := by
  intro x y h
  rcases bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩ <;>
    rcases bridge_cases y with rfl | ⟨m, rfl⟩ | ⟨q, rfl⟩ <;>
    simp only [copy_neg, copy_ord, copy_topPt, reduceCtorEq, apex.injEq, child.injEq,
      true_and] at h <;> first | rfl | cases h; rfl

/-- A bridge attached to a seed point is a closed subspace of the tree. -/
theorem isClosedEmbedding_copy_base [TopologicalSpace B] [T1Space B] (b : B) :
    IsClosedEmbedding (copy (base b)) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap (continuous_copy _)
    (injective_copy_base b) ?_
  intro K hK
  rw [isClosed_iff]
  constructor
  · apply Finite.isClosed
    apply (finite_singleton b).subset
    rintro a ⟨x,hx,h⟩
    rcases bridge_cases x with rfl | ⟨n,rfl⟩ | ⟨z,rfl⟩ <;> simpa using h.symm
  · intro w
    by_cases hw : w = base b
    · subst w
      rwa [preimage_image_eq _ (injective_copy_base b)]
    · apply isClosed_of_subset_ports
      rintro x ⟨y,hy,h⟩
      rcases bridge_cases x with rfl | ⟨n,rfl⟩ | ⟨z,rfl⟩
      · exact mem_insert _ _
      · exact mem_insert_of_mem _ (mem_range_self n)
      · rcases bridge_cases y with rfl | ⟨n,rfl⟩ | ⟨q,rfl⟩
        · simp at h
        · simp at h
        · simp only [copy_ord, child.injEq] at h
          exact (hw h.1.symm).elim

/-- The closed bridge above any seed point prevents first countability. -/
theorem not_firstCountableTopology [TopologicalSpace B] [T1Space B] [Nonempty B] :
    ¬ FirstCountableTopology (BiconnectedBridgeTree B) := fun _ ↦
  BiconnectedBridge.not_firstCountableTopology
    (isClosedEmbedding_copy_base (Classical.ofNonempty : B)).isEmbedding.firstCountableTopology

/-- The tree over a nonempty T₁ seed is nonmetrizable. -/
theorem not_metrizableSpace [TopologicalSpace B] [T1Space B] [Nonempty B] :
    ¬ MetrizableSpace (BiconnectedBridgeTree B) := fun _ ↦
  not_firstCountableTopology (B := B) inferInstance

end TopologyByExample.BiconnectedBridgeTree

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.BiconnectedBridgeTreeRegularity
section _Consolidated_007

/-!
# Regularity of the tree of ultrafilter bridges

An open neighbourhood in the seed and its closed enlargement determine three levels of a
real function. Extending that function continuously on each bridge gives the required open
and closed neighbourhoods of a tree point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BiconnectedBridgeTree

variable {B : Type*} [TopologicalSpace B] [T1Space B]

omit [T1Space B] in
private theorem seed_neighbourhoods [RegularSpace B] (x : BiconnectedBridgeTree B)
    (V : Set (BiconnectedBridgeTree B)) (hV : IsOpen V) (hx : x ∈ V) :
    ∃ U K : Set B, IsOpen U ∧ IsClosed K ∧ base ⁻¹' {x} ⊆ U ∧ U ⊆ K ∧ K ⊆ base ⁻¹' V := by
  by_cases h : ∃ b, x = base b
  · obtain ⟨b, rfl⟩ := h
    obtain ⟨K, hKn, hK, hKV⟩ := exists_mem_nhds_isClosed_subset
      ((hV.preimage continuous_base).mem_nhds (x := b) hx)
    obtain ⟨U, hUK, hU, hbU⟩ := mem_nhds_iff.mp hKn
    exact ⟨U, K, hU, hK, fun b' hb ↦ base_injective hb ▸ hbU, hUK, hKV⟩
  · refine ⟨∅, ∅, isOpen_empty, isClosed_empty, ?_, Subset.rfl, empty_subset _⟩
    exact fun b hb ↦ (h ⟨b, (show base b = x from hb).symm⟩).elim

/-- The tree over a regular T₁ seed is regular. -/
theorem regularSpace [RegularSpace B] : RegularSpace (BiconnectedBridgeTree B) := by
  classical
  let : T1Space (BiconnectedBridgeTree B) := t1Space
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x W hW
  obtain ⟨V, hVW, hV, hx⟩ := mem_nhds_iff.mp hW
  obtain ⟨U, K, hU, hK, hxU, hUK, hKV⟩ := seed_neighbourhoods x V hV hx
  let seed (b : B) : ℝ := if b ∈ U then 0 else if b ∈ K then 1 / 2 else 1
  obtain ⟨f,hf,hc,h₀,h₁⟩ := interpolate {x} Vᶜ isClosed_singleton hV.isClosed_compl
    (disjoint_singleton_left.mpr fun h ↦ h hx) seed
    (fun b hb ↦ ite_eq_left (hxU hb)) (fun b hb ↦ by
      have hbk : b ∉ K := fun hk ↦ hb (hKV hk)
      simp [seed, hbk, show b ∉ U from fun hu ↦ hbk (hUK hu)])
  have hsmall : seed ⁻¹' Iio (1 / 4) = U := by
    ext b
    by_cases hb : b ∈ U <;> by_cases hk : b ∈ K <;> norm_num [seed, hb, hk]
  have hlarge : seed ⁻¹' Iic (3 / 4) = K := by
    ext b
    by_cases hb : b ∈ U <;> by_cases hk : b ∈ K <;> norm_num [seed, hb, hk]
    exact hk (hUK hb)
  have hopen : IsOpen (f ⁻¹' Iio (1 / 4)) := isOpen_iff.mpr ⟨by
    rw [← preimage_comp, hf, hsmall]; exact hU, fun w ↦ isOpen_Iio.preimage (hc w)⟩
  have hclosed : IsClosed (f ⁻¹' Iic (3 / 4)) := isClosed_iff.mpr ⟨by
    rw [← preimage_comp, hf, hlarge]; exact hK, fun w ↦ isClosed_Iic.preimage (hc w)⟩
  have hfx : f x = 0 := h₀ rfl
  refine ⟨f ⁻¹' Iic (3 / 4), mem_of_superset (hopen.mem_nhds (x := x) ?_) ?_, hclosed, ?_⟩
  · change f x < 1 / 4; rw [hfx]; norm_num
  · intro y hy
    change f y < 1 / 4 at hy
    change f y ≤ 3 / 4
    linarith
  · intro y hy
    apply hVW
    by_contra h
    have hf1 : f y = 1 := h₁ h
    change f y ≤ 3 / 4 at hy
    linarith

/-- A continuous real function distinguishes two apexes. -/
theorem not_stronglyConnectedSpace : ¬ StronglyConnectedSpace (BiconnectedBridgeTree B) := by
  let : T1Space (BiconnectedBridgeTree B) := t1Space
  have h01 : (apex 0 : BiconnectedBridgeTree B) ≠ apex 1 :=
    fun h ↦ Nat.zero_ne_one (apex_injective h)
  obtain ⟨f,hf,hc,h₀,h₁⟩ := interpolate {apex 0} {apex 1} isClosed_singleton isClosed_singleton
    (disjoint_singleton.mpr h01) 0 (fun _ _ ↦ rfl) (fun b hb ↦ by
      change base b = apex 1 at hb
      cases hb)
  have hcont : Continuous f := continuous_def.mpr fun V hV ↦ isOpen_iff.mpr ⟨by
    rw [← preimage_comp, hf]; exact hV.preimage continuous_const, fun w ↦ hV.preimage (hc w)⟩
  intro h
  have hh := h.apply_eq_apply (⟨f,hcont⟩ : C(_,ℝ)) (apex 0) (apex 1)
  change f (apex 0) = f (apex 1) at hh
  have ha : f (apex 0) = 0 := h₀ rfl
  have hb : f (apex 1) = 1 := h₁ rfl
  linarith

end TopologyByExample.BiconnectedBridgeTree

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.BiconnectedBridgeParacompact
section _Consolidated_008

/-!
# Paracompactness of the ultrafilter bridge tree

This file establishes Michael's σ-locally finite criterion for paracompactness in regular spaces
and uses it to show that the ultrafilter bridge tree `BiconnectedBridgeTree B` is paracompact
whenever the base space `B` is T₁, normal, and paracompact, while failing paracompactness whenever
`B` fails paracompactness.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open TopologyByExample.BiconnectedBridge

namespace TopologyByExample

/-! ### Michael's σ-locally finite paracompactness criterion -/

section Michael

variable {X : Type*} [TopologicalSpace X]

/-- In a regular space, if every open cover has a σ-locally finite open refinement, then every open
cover has a locally finite closed refinement. -/
private theorem exists_locallyFinite_closed_refinement_of_sigma_locallyFinite [RegularSpace X]
    (hσ : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ V : ℕ → Set (Set X), (∀ n, ∀ v ∈ V n, IsOpen v) ∧
        (⋃ n, ⋃₀ V n) = univ ∧
        (∀ n, LocallyFinite (fun v : V n ↦ (v : Set X))) ∧
        (∀ n, ∀ v ∈ V n, ∃ u ∈ U, v ⊆ u))
    (U : Set (Set X)) (hUo : ∀ u ∈ U, IsOpen u) (hU : ⋃₀ U = univ) :
    ∃ F : Set (Set X), (∀ f ∈ F, IsClosed f) ∧ ⋃₀ F = univ ∧
      LocallyFinite (fun f : F ↦ (f : Set X)) ∧ ∀ f ∈ F, ∃ u ∈ U, f ⊆ u := by
  classical
  let U' : Set (Set X) := {w | IsOpen w ∧ ∃ u ∈ U, closure w ⊆ u}
  have hU'o : ∀ w ∈ U', IsOpen w := fun _ hw ↦ hw.1
  have hU'cov : ⋃₀ U' = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU.symm ▸ mem_univ x)
    obtain ⟨t, ht, htc, htu⟩ := exists_mem_nhds_isClosed_subset ((hUo u hu).mem_nhds hxu)
    exact mem_sUnion.mpr ⟨interior t, ⟨isOpen_interior, u, hu,
      (closure_minimal interior_subset htc).trans htu⟩, mem_interior_iff_mem_nhds.mpr ht⟩
  obtain ⟨V, hVo, hVcov, hVlf, hVref⟩ := hσ U' hU'o hU'cov
  let W : ℕ → Set X := fun n ↦ ⋃₀ V n
  have hWo : ∀ n, IsOpen (W n) := fun n ↦ isOpen_sUnion (hVo n)
  let B : (Σ n : ℕ, V n) → Set X := fun p ↦ closure (p.2 : Set X) \ ⋃ i < p.1, W i
  have hBc : ∀ p, IsClosed (B p) := fun p ↦
    isClosed_closure.sdiff (isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hWo i)
  have hBcov : ⋃ p, B p = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have hex : ∃ n, x ∈ W n := mem_iUnion.mp (hVcov.symm ▸ mem_univ x)
    let n := Nat.find hex
    have hxn : x ∈ W n := Nat.find_spec hex
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp hxn
    refine mem_iUnion.mpr ⟨⟨n, ⟨v, hv⟩⟩, subset_closure hxv, ?_⟩
    simp only [mem_iUnion, not_exists]
    exact fun i hi ↦ Nat.find_min hex hi
  have hBlf : LocallyFinite B := by
    intro x
    obtain ⟨m, hxm⟩ := mem_iUnion.mp (hVcov.symm ▸ mem_univ x)
    have hcl : ∀ n : ℕ, ∃ t ∈ 𝓝 x, {v : V n | (closure (v : Set X) ∩ t).Nonempty}.Finite :=
      fun n ↦ (hVlf n).closure x
    choose t ht htf using hcl
    let N : Set X := W m ∩ ⋂ i ∈ Finset.range (m + 1), t i
    have hN : N ∈ 𝓝 x :=
      inter_mem ((hWo m).mem_nhds hxm) ((biInter_finset_mem _).mpr fun i _ ↦ ht i)
    refine ⟨N, hN, ?_⟩
    let S : Set (Σ n : ℕ, V n) :=
      ⋃ i ∈ Finset.range (m + 1),
        (Sigma.mk i) '' {v : V i | (closure (v : Set X) ∩ t i).Nonempty}
    have hSfin : S.Finite := (Finset.finite_toSet _).biUnion fun i _ ↦ (htf i).image _
    refine hSfin.subset fun p ⟨y, hyB, hyN⟩ ↦ ?_
    have hpm : p.1 ≤ m := by
      by_contra hlt
      exact hyB.2 (mem_iUnion₂.mpr ⟨m, not_le.mp hlt, hyN.1⟩)
    have him : p.1 ∈ Finset.range (m + 1) := Finset.mem_range.mpr (Nat.lt_succ_of_le hpm)
    exact mem_biUnion him ⟨p.2, ⟨y, hyB.1, mem_iInter₂.mp hyN.2 p.1 him⟩, rfl⟩
  have hBref : ∀ p, ∃ u ∈ U, B p ⊆ u := fun ⟨n, ⟨v, hv⟩⟩ ↦ by
    obtain ⟨w, hw, hvw⟩ := hVref n v hv
    obtain ⟨u, hu, hwu⟩ := hw.2
    exact ⟨u, hu, sdiff_subset.trans ((closure_mono hvw).trans hwu)⟩
  refine ⟨range B, forall_mem_range.mpr hBc, by rwa [sUnion_range], hBlf.on_range,
    forall_mem_range.mpr hBref⟩

/-- Michael's theorem: a regular space in which every open cover has a σ-locally finite open
refinement is paracompact. -/
theorem paracompactSpace_of_sigma_locallyFinite [RegularSpace X]
    (hσ : ∀ U : Set (Set X), (∀ u ∈ U, IsOpen u) → ⋃₀ U = univ →
      ∃ V : ℕ → Set (Set X), (∀ n, ∀ v ∈ V n, IsOpen v) ∧
        (⋃ n, ⋃₀ V n) = univ ∧
        (∀ n, LocallyFinite (fun v : V n ↦ (v : Set X))) ∧
        (∀ n, ∀ v ∈ V n, ∃ u ∈ U, v ⊆ u)) :
    ParacompactSpace X := by
  classical
  refine paracompactSpace_iff_sets.mpr fun U hUo hU ↦ ?_
  obtain ⟨F, hFc, hFcov, hFlf, hFref⟩ :=
    exists_locallyFinite_closed_refinement_of_sigma_locallyFinite hσ U hUo hU
  have hO : ∀ x : X, ∃ o : Set X, IsOpen o ∧ x ∈ o ∧
      {f : F | ((f : Set X) ∩ o).Nonempty}.Finite := fun x ↦ by
    obtain ⟨t, ht, htf⟩ := hFlf x
    obtain ⟨o, hot, hopen, hxo⟩ := mem_nhds_iff.mp ht
    exact ⟨o, hopen, hxo, htf.subset fun f ⟨y, hyf, hyo⟩ ↦ ⟨y, hyf, hot hyo⟩⟩
  choose o hoo hxo hofin using hO
  obtain ⟨K, hKc, hKcov, hKlf, hKref⟩ :=
    exists_locallyFinite_closed_refinement_of_sigma_locallyFinite hσ (range o)
      (forall_mem_range.mpr hoo)
      (eq_univ_of_forall fun x ↦ mem_sUnion.mpr ⟨o x, mem_range_self x, hxo x⟩)
  choose u hu hFu using fun f : F ↦ hFref f f.property
  let G : F → Set X := fun f ↦
    u f ∩ (⋃ k ∈ {k : K | Disjoint (k : Set X) (f : Set X)}, (k : Set X))ᶜ
  have hGo : ∀ f, IsOpen (G f) := fun f ↦ by
    refine (hUo _ (hu f)).inter ?_
    let D := {k : K | Disjoint (k : Set X) (f : Set X)}
    have hlf_sub : LocallyFinite (fun k : D ↦ (k.val : Set X)) :=
      hKlf.comp_injective Subtype.val_injective
    have hcl : IsClosed (⋃ k : D, (k.val : Set X)) :=
      hlf_sub.isClosed_iUnion fun k ↦ hKc k.val k.val.property
    have heq : (⋃ k ∈ D, (k : Set X)) = ⋃ k : D, (k.val : Set X) := by
      ext x; simp
    rw [heq]
    exact hcl.isOpen_compl
  have hFsubG : ∀ f : F, (f : Set X) ⊆ G f := fun f x hxf ↦ by
    refine ⟨hFu f hxf, ?_⟩
    simp only [mem_compl_iff, mem_iUnion, not_exists]
    intro k hk hxk
    exact Set.disjoint_left.mp hk hxk hxf
  have hGcov : ⋃ f, G f = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨f, hf, hxf⟩ := mem_sUnion.mp (hFcov.symm ▸ mem_univ x)
    exact mem_iUnion.mpr ⟨⟨f, hf⟩, hFsubG ⟨f, hf⟩ hxf⟩
  have hKfin : ∀ k : K, {f : F | ((f : Set X) ∩ (k : Set X)).Nonempty}.Finite := fun k ↦ by
    obtain ⟨_, ⟨x, rfl⟩, hko⟩ := hKref k k.property
    exact (hofin x).subset fun f ⟨y, hyf, hyk⟩ ↦ ⟨y, hyf, hko hyk⟩
  have hGlf : LocallyFinite G := fun x ↦ by
    obtain ⟨t, ht, htf⟩ := hKlf x
    refine ⟨t, ht, ?_⟩
    have hUfin : (⋃ k ∈ {k : K | ((k : Set X) ∩ t).Nonempty},
        {f : F | ((f : Set X) ∩ (k : Set X)).Nonempty}).Finite :=
      htf.biUnion fun k _ ↦ hKfin k
    refine hUfin.subset fun f ⟨y, hyG, hyt⟩ ↦ ?_
    obtain ⟨k, hk, hyk⟩ := mem_sUnion.mp (hKcov.symm ▸ mem_univ y)
    have hnotdisj : ¬Disjoint k (f : Set X) := fun hd ↦ by
      apply hyG.2
      exact mem_biUnion
        (show (⟨k, hk⟩ : K) ∈ {k : K | Disjoint (k : Set X) (f : Set X)} from hd) hyk
    rw [Set.not_disjoint_iff] at hnotdisj
    obtain ⟨z, hzk, hzf⟩ := hnotdisj
    exact mem_biUnion
      (show (⟨k, hk⟩ : K) ∈ {k : K | ((k : Set X) ∩ t).Nonempty} from ⟨y, hyk, hyt⟩)
      ⟨z, hzf, hzk⟩
  exact ⟨range G, forall_mem_range.mpr hGo, by rwa [sUnion_range], hGlf.on_range,
    forall_mem_range.mpr fun f ↦ ⟨u f, hu f, inter_subset_left⟩⟩

end Michael

/-! ### Paracompactness of `BiconnectedBridgeTree` -/

namespace BiconnectedBridgeTree

variable {B : Type*} [TopologicalSpace B]

/-- Closedness of the depth-at-most-`k` truncation of the bridge tree. -/
private theorem isClosed_depth_le (k : ℕ) :
    IsClosed {x : BiconnectedBridgeTree B | x.depth ≤ k} := by
  rw [isClosed_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · have : base ⁻¹' {x : BiconnectedBridgeTree B | x.depth ≤ k} = univ := by
      ext b; simp [depth]
    rw [this]; exact isClosed_univ
  · by_cases hw : w.depth < k
    · have : copy w ⁻¹' {x : BiconnectedBridgeTree B | x.depth ≤ k} = univ := by
        ext y
        simp only [mem_preimage, mem_ofPred_eq, mem_univ, iff_true]
        rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
        · simpa [depth] using hw.le
        · simp [depth]
        · simpa [depth] using hw
      rw [this]
      exact isClosed_univ
    · by_cases hweq : w.depth = k
      · have : copy w ⁻¹' {x : BiconnectedBridgeTree B | x.depth ≤ k} =
            {neg} ∪ range topPt := by
          ext y
          rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · simp [hweq]
          · simp [depth]
          · simp [depth, hweq, p.property.1, fun n ↦ (p.property.2 n).symm]
        rw [this]
        exact isClosed_singleton.union (by simpa using isClosed_topPts univ)
      · have hwgt : k < w.depth := lt_of_le_of_ne (not_lt.mp hw) (Ne.symm hweq)
        have : copy w ⁻¹' {x : BiconnectedBridgeTree B | x.depth ≤ k} = range topPt := by
          ext y
          rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · simp [not_le.mpr hwgt, topPt_ne_neg]
          · simp [depth]
          · simp [depth, not_le.mpr (lt_trans hwgt (Nat.lt_succ_self _)),
              fun n ↦ (p.property.2 n).symm]
        rw [this]
        simpa using isClosed_topPts univ

/-- Upward open extension of a depth-`d` subset `S ⊆ u \ closure G` inside `u \ closure G`. -/
private def inExt (d : ℕ) (S u G : Set (BiconnectedBridgeTree B)) :
    BiconnectedBridgeTree B → Prop
  | .apex _ => False
  | .base b => d = 0 ∧ .base b ∈ S
  | .child w p =>
      if w.depth + 1 = d then .child w p ∈ S
      else if d < w.depth + 1 then inExt d S u G w ∧ .child w p ∈ u \ closure G
      else False

/-- Pure upward cone above a depth-`d` subset `O` avoiding all global apexes. -/
private def upCone (d : ℕ) (O : Set (BiconnectedBridgeTree B)) :
    BiconnectedBridgeTree B → Prop
  | .apex _ => False
  | .base b => d = 0 ∧ .base b ∈ O
  | .child w p =>
      if w.depth + 1 = d then .child w p ∈ O
      else if d < w.depth + 1 then upCone d O w
      else False

private theorem inExt_subset_u {d : ℕ} {S u G : Set (BiconnectedBridgeTree B)} (hSu : S ⊆ u) :
    {x | inExt d S u G x} ⊆ u := by
  intro x hx
  cases x with
  | apex n => exact hx.elim
  | base b => exact hSu hx.2
  | child w p =>
    dsimp only [mem_ofPred_eq, inExt] at hx
    split_ifs at hx with h1 h2
    · exact hSu hx
    · exact hx.2.1

private theorem inExt_subset_compl_closure {d : ℕ} {S u G : Set (BiconnectedBridgeTree B)}
    (hSG : S ⊆ (closure G)ᶜ) :
    {x | inExt d S u G x} ⊆ (closure G)ᶜ := by
  intro x hx
  cases x with
  | apex n => exact hx.elim
  | base b => exact hSG hx.2
  | child w p =>
    dsimp only [mem_ofPred_eq, inExt] at hx
    split_ifs at hx with h1 h2
    · exact hSG hx
    · exact hx.2.2

private theorem inExt_disjoint_G {d : ℕ} {S u G : Set (BiconnectedBridgeTree B)}
    (hSG : S ⊆ (closure G)ᶜ) :
    Disjoint {x | inExt d S u G x} G :=
  Set.disjoint_left.mpr fun _ hx hxG ↦ inExt_subset_compl_closure hSG hx (subset_closure hxG)

private theorem inExt_subset_upCone {d : ℕ} {S u G : Set (BiconnectedBridgeTree B)} :
    {x | inExt d S u G x} ⊆ {x | upCone d S x} := by
  intro x
  induction x with
  | apex n => exact id
  | base b => exact id
  | child w p ih =>
    intro hx
    dsimp only [mem_ofPred_eq, inExt, upCone] at hx ⊢
    split_ifs at hx ⊢ with h1 h2
    · exact hx
    · exact ih hx.1

omit [TopologicalSpace B] in
private theorem upCone_inter_nonempty {d : ℕ} {S O : Set (BiconnectedBridgeTree B)}
    {x : BiconnectedBridgeTree B}
    (hxS : upCone d S x) (hxO : upCone d O x) : (S ∩ O).Nonempty := by
  induction x with
  | apex n => exact hxS.elim
  | base b => exact ⟨.base b, hxS.2, hxO.2⟩
  | child w p ih =>
    dsimp only [upCone] at hxS hxO
    split_ifs at hxS hxO with h1 h2
    · exact ⟨.child w p, hxS, hxO⟩
    · exact ih hxS hxO

private theorem not_inExt_of_depth_lt {d : ℕ} {S u G : Set (BiconnectedBridgeTree B)}
    {w : BiconnectedBridgeTree B} (h : w.depth < d) : ¬inExt d S u G w := by
  cases w with
  | apex _ => exact id
  | base _ => simp only [inExt, depth] at h ⊢; omega
  | child v q =>
    dsimp only [depth] at h
    dsimp only [inExt]
    have hne : ¬(v.depth + 1 = d) := by omega
    have hng : ¬(d < v.depth + 1) := by omega
    simp [hne, hng]

omit [TopologicalSpace B] in
private theorem not_upCone_of_depth_lt {d : ℕ} {O : Set (BiconnectedBridgeTree B)}
    {w : BiconnectedBridgeTree B} (h : w.depth < d) : ¬upCone d O w := by
  cases w with
  | apex _ => exact id
  | base _ => simp only [upCone, depth] at h ⊢; omega
  | child v q =>
    dsimp only [depth] at h
    dsimp only [upCone]
    have hne : ¬(v.depth + 1 = d) := by omega
    have hng : ¬(d < v.depth + 1) := by omega
    simp [hne, hng]

private theorem isOpen_inExt {d : ℕ} {S u G : Set (BiconnectedBridgeTree B)}
    (hu : IsOpen u) (hAG : range (apex (B := B)) ⊆ G)
    (hSu : S ⊆ u \ closure G)
    (hSbase : d = 0 → IsOpen (base ⁻¹' S))
    (hSchild : ∀ w : BiconnectedBridgeTree B, w.depth + 1 = d →
      IsOpen (copy w ⁻¹' S) ∧ w ∉ S ∧ ∀ n, apex n ∉ S) :
    IsOpen {x | inExt d S u G x} := by
  rw [isOpen_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · by_cases hd : d = 0
    · subst hd
      convert hSbase rfl using 1
      ext b; simp [inExt]
    · have : base ⁻¹' {x | inExt d S u G x} = ∅ := by
        ext b; simp [inExt, hd]
      rw [this]
      exact isOpen_empty
  · by_cases h1 : w.depth + 1 = d
    · have hS := hSchild w h1
      have heq : copy w ⁻¹' {x | inExt d S u G x} = copy w ⁻¹' S := by
        ext y
        rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
        · have hw_not : ¬inExt d S u G w := not_inExt_of_depth_lt (by omega)
          simp [hw_not, hS.2.1]
        · simp [inExt, hS.2.2 n]
        · simp [inExt, h1]
      rw [heq]
      exact hS.1
    · by_cases h2 : d < w.depth + 1
      · by_cases hw : inExt d S u G w
        · have hwu : w ∈ u \ closure G :=
            ⟨inExt_subset_u (hSu.trans sdiff_subset) hw,
             inExt_subset_compl_closure (hSu.trans (fun _ h ↦ h.2)) hw⟩
          have heq : copy w ⁻¹' {x | inExt d S u G x} = copy w ⁻¹' (u \ closure G) := by
            ext y
            rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
            · simp [hw, hwu.1, hwu.2]
            · have hap : apex n ∈ closure G := subset_closure (hAG ⟨n, rfl⟩)
              simp [inExt, hap]
            · simp [inExt, h1, h2, hw]
          rw [heq]
          exact (hu.sdiff isClosed_closure).preimage (continuous_copy w)
        · have heq : copy w ⁻¹' {x | inExt d S u G x} = ∅ := by
            ext y
            rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
            · simp [hw]
            · simp [inExt]
            · simp [inExt, h1, h2, hw]
          rw [heq]
          exact isOpen_empty
      · have heq : copy w ⁻¹' {x | inExt d S u G x} = ∅ := by
          ext y
          rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · have hw_not : ¬inExt d S u G w := not_inExt_of_depth_lt (by omega)
            simp [hw_not]
          · simp [inExt]
          · simp [inExt, h1, h2]
        rw [heq]
        exact isOpen_empty

private theorem isOpen_upCone {d : ℕ} {O : Set (BiconnectedBridgeTree B)}
    (hObase : d = 0 → IsOpen (base ⁻¹' O))
    (hOchild : ∀ w : BiconnectedBridgeTree B, w.depth + 1 = d →
      IsOpen (copy w ⁻¹' O) ∧ w ∉ O ∧ ∀ n, apex n ∉ O) :
    IsOpen {x | upCone d O x} := by
  rw [isOpen_iff]
  refine ⟨?_, fun w ↦ ?_⟩
  · by_cases hd : d = 0
    · subst hd
      convert hObase rfl using 1
      ext b; simp [upCone]
    · have : base ⁻¹' {x | upCone d O x} = ∅ := by
        ext b; simp [upCone, hd]
      rw [this]
      exact isOpen_empty
  · by_cases h1 : w.depth + 1 = d
    · have hO := hOchild w h1
      have heq : copy w ⁻¹' {x | upCone d O x} = copy w ⁻¹' O := by
        ext y
        rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
        · have hw_not : ¬upCone d O w := not_upCone_of_depth_lt (by omega)
          simp [hw_not, hO.2.1]
        · simp [upCone, hO.2.2 n]
        · simp [upCone, h1]
      rw [heq]
      exact hO.1
    · by_cases h2 : d < w.depth + 1
      · by_cases hw : upCone d O w
        · have heq : copy w ⁻¹' {x | upCone d O x} = (range topPt)ᶜ := by
            ext y
            rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
            · simp [hw, fun n ↦ (topPt_ne_neg n)]
            · simp [upCone]
            · simp [upCone, h1, h2, hw, fun n ↦ (p.property.2 n).symm]
          rw [heq]
          exact (by simpa using isClosed_topPts univ : IsClosed (range topPt)).isOpen_compl
        · have heq : copy w ⁻¹' {x | upCone d O x} = ∅ := by
            ext y
            rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
            · simp [hw]
            · simp [upCone]
            · simp [upCone, h1, h2, hw]
          rw [heq]
          exact isOpen_empty
      · have heq : copy w ⁻¹' {x | upCone d O x} = ∅ := by
          ext y
          rcases bridge_cases y with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
          · have hw_not : ¬upCone d O w := not_upCone_of_depth_lt (by omega)
            simp [hw_not]
          · simp [upCone]
          · simp [upCone, h1, h2]
        rw [heq]
        exact isOpen_empty

/-- Ancestor of `x` at depth `d` when `d ≤ x.depth`. -/
private def anc (d : ℕ) : BiconnectedBridgeTree B → BiconnectedBridgeTree B
  | .apex n => .apex n
  | .base b => .base b
  | .child w p => if w.depth + 1 ≤ d then .child w p else anc d w

omit [TopologicalSpace B] in
private theorem anc_child_of_lt {d : ℕ} {w : BiconnectedBridgeTree B} {p : BiconnectedBridge.Ord}
    (h : d < w.depth + 1) : anc d (.child w p) = anc d w := by
  dsimp only [anc]
  exact ite_eq_right (not_le.mpr h)

omit [TopologicalSpace B] in
private theorem anc_depth_eq {d : ℕ} {x : BiconnectedBridgeTree B} (h : d ≤ x.depth) :
    (anc d x).depth = d := by
  induction x with
  | apex n => simp [anc, depth] at h ⊢; omega
  | base b => simp [anc, depth] at h ⊢; omega
  | child w p ih =>
    dsimp only [anc]
    by_cases hle : w.depth + 1 ≤ d
    · rw [ite_eq_left hle]; simp [depth] at h ⊢; omega
    · rw [ite_eq_right hle]; exact ih (by simp [depth] at h ⊢; omega)

omit [TopologicalSpace B] in
private theorem upCone_of_anc_mem {d : ℕ} {O : Set (BiconnectedBridgeTree B)}
    {x : BiconnectedBridgeTree B} (hd : d ≤ x.depth) (hanc : anc d x ∈ O)
    (hnotapex : ∀ n, anc d x ≠ .apex n) :
    upCone d O x := by
  induction x with
  | apex n => exact (hnotapex n rfl).elim
  | base b =>
    have hd0 : d = 0 := by simpa [depth] using hd
    exact ⟨hd0, hanc⟩
  | child w p ih =>
    dsimp only [upCone]
    by_cases heq : w.depth + 1 = d
    · rw [ite_eq_left heq]
      have hanc' : anc d (.child w p) = .child w p := by simp [anc, heq]
      rwa [← hanc']
    · have hlt : d < w.depth + 1 := lt_of_le_of_ne hd (Ne.symm heq)
      rw [ite_eq_right heq, ite_eq_left hlt]
      rw [anc_child_of_lt hlt] at hanc hnotapex
      exact ih (Nat.le_of_lt_succ hlt) hanc hnotapex

omit [TopologicalSpace B] in
private theorem anc_zero_ne_apex_of_upCone_zero {O : Set (BiconnectedBridgeTree B)}
    {x : BiconnectedBridgeTree B} (hx : upCone 0 O x) (n : ℕ) : anc 0 x ≠ .apex n := by
  induction x with
  | apex m => exact hx.elim
  | base b => simp [anc]
  | child w p ih =>
    dsimp only [upCone] at hx
    have h1 : ¬(w.depth + 1 = 0) := Nat.succ_ne_zero _
    have h2 : 0 < w.depth + 1 := Nat.succ_pos _
    rw [ite_eq_right h1, ite_eq_left h2] at hx
    rw [anc_child_of_lt h2]
    exact ih hx

omit [TopologicalSpace B] in
private theorem anc_zero_eq_apex_of_upCone_one {n : ℕ} {x : BiconnectedBridgeTree B}
    (hx : upCone 1 (range (child (.apex n))) x) : anc 0 x = .apex n := by
  induction x with
  | apex m => exact hx.elim
  | base b => exact (Nat.one_ne_zero hx.1).elim
  | child w p ih =>
    dsimp only [upCone] at hx
    by_cases h1 : w.depth + 1 = 1
    · rw [ite_eq_left h1] at hx
      obtain ⟨q, hq⟩ := hx
      obtain ⟨rfl, _⟩ := child.inj hq
      simp [anc, depth]
    · have h2 : 1 < w.depth + 1 := by omega
      rw [ite_eq_right h1, ite_eq_left h2] at hx
      rw [anc_child_of_lt (Nat.succ_pos _)]
      exact ih hx

omit [TopologicalSpace B] in
private theorem not_upCone_zero_and_upCone_one_apex {O : Set (BiconnectedBridgeTree B)} {n : ℕ}
    {x : BiconnectedBridgeTree B} (h0 : upCone 0 O x)
    (h1 : upCone 1 (range (child (.apex n))) x) : False :=
  anc_zero_ne_apex_of_upCone_zero h0 n (anc_zero_eq_apex_of_upCone_one h1)

/-- Helper: in a normal space, separate a closed set `F` contained in an open set `W`. -/
private theorem exists_open_closure_subset [NormalSpace (BiconnectedBridgeTree B)]
    {F W : Set (BiconnectedBridgeTree B)} (hF : IsClosed F) (hW : IsOpen W) (hFW : F ⊆ W) :
    ∃ G : Set (BiconnectedBridgeTree B), IsOpen G ∧ F ⊆ G ∧ closure G ⊆ W := by
  obtain ⟨G, H, hGo, hHo, hFG, hWH, hdisj⟩ :=
    normal_separation hF hW.isClosed_compl (Set.disjoint_compl_right_iff_subset.mpr hFW)
  refine ⟨G, hGo, hFG, ?_⟩
  have hcl : closure G ⊆ Hᶜ := closure_minimal hdisj.subset_compl_right hHo.isClosed_compl
  exact hcl.trans (compl_subset_comm.mp hWH)

/-- Depth-0 locally finite open refinement covering `base` outside `UA`. -/
private theorem stepZero [NormalSpace B] [ParacompactSpace B]
    {U : Set (Set (BiconnectedBridgeTree B))} (hUo : ∀ u ∈ U, IsOpen u) (hU : ⋃₀ U = univ)
    {UA : Set (BiconnectedBridgeTree B)} (hUAo : IsOpen UA)
    (hAsub : range (apex (B := B)) ⊆ UA) :
    ∃ p : Set (Set (BiconnectedBridgeTree B)),
      (∀ v ∈ p, IsOpen v) ∧
      LocallyFinite (fun v : p ↦ (v : Set (BiconnectedBridgeTree B))) ∧
      (∀ v ∈ p, ∃ u ∈ U, v ⊆ u) ∧
      {x : BiconnectedBridgeTree B | x.depth ≤ 0} ⊆ UA ∪ ⋃₀ p := by
  classical
  have : NormalSpace (BiconnectedBridgeTree B) := normalSpace
  have hAclosed : IsClosed (range (apex (B := B))) := by simpa using isClosed_apex_image univ
  obtain ⟨G0, hG0o, hAG0, hG0cl⟩ := exists_open_closure_subset hAclosed hUAo hAsub
  let C : Set (Set B) :=
    {base ⁻¹' UA} ∪ {s | ∃ u ∈ U, s = base ⁻¹' (u \ closure G0)}
  have hCo : ∀ s ∈ C, IsOpen s := by
    rintro s (rfl | ⟨u, hu, rfl⟩)
    · exact hUAo.preimage continuous_base
    · exact ((hUo u hu).sdiff isClosed_closure).preimage continuous_base
  have hCcov : ⋃₀ C = univ := by
    refine eq_univ_of_forall fun b ↦ ?_
    by_cases hb : base b ∈ UA
    · exact mem_sUnion.mpr ⟨base ⁻¹' UA, Or.inl rfl, hb⟩
    · obtain ⟨u, hu, hbu⟩ := mem_sUnion.mp (hU.symm ▸ mem_univ (base b))
      exact mem_sUnion.mpr ⟨base ⁻¹' (u \ closure G0), Or.inr ⟨u, hu, rfl⟩,
        ⟨hbu, fun hcl ↦ hb (hG0cl hcl)⟩⟩
  obtain ⟨R, hRo, hRcov, hRlf, hRref⟩ :=
    paracompactSpace_iff_sets.mp ‹ParacompactSpace B› C hCo hCcov
  let R' : Set (Set B) := {r ∈ R | ∃ u ∈ U, r ⊆ base ⁻¹' (u \ closure G0)}
  choose uR huR hRu using fun r : R' ↦ r.property.2
  let ext0 : R' → Set (BiconnectedBridgeTree B) :=
    fun r ↦ {x | inExt 0 (base '' (r : Set B)) (uR r) G0 x}
  have hext0_open : ∀ r : R', IsOpen (ext0 r) := fun r ↦ by
    refine isOpen_inExt (hUo _ (huR r)) hAG0 ?_ ?_ (fun _ hw ↦ (Nat.succ_ne_zero _ hw).elim)
    · rintro _ ⟨b, hb, rfl⟩
      exact hRu r hb
    · intro _
      rw [preimage_image_eq _ base_injective]
      exact hRo r r.property.1
  have hext0_lf : LocallyFinite ext0 := fun x ↦ by
    cases hx : anc 0 x with
    | apex n =>
      by_cases hdep : x.depth = 0
      · cases x with
        | apex m =>
          refine ⟨G0, hG0o.mem_nhds (hAG0 ⟨m, rfl⟩), ?_⟩
          refine finite_empty.subset fun r ⟨y, hyE, hyG⟩ ↦ ?_
          have hdisj := inExt_disjoint_G (d := 0) (S := base '' (r : Set B)) (u := uR r) (G := G0)
            (by rintro _ ⟨b, hb, rfl⟩; exact (hRu r hb).2)
          exact Set.disjoint_left.mp hdisj hyE hyG
        | base b => simp [anc] at hx
        | child _ _ => simp [depth] at hdep
      · have hpos : 1 ≤ x.depth := Nat.pos_of_ne_zero hdep
        have hanc1 : anc 1 x ∈ range (child (.apex n)) := by
          have hdep1 : (anc 1 x).depth = 1 := anc_depth_eq hpos
          cases ha1 : anc 1 x with
          | apex _ => simp [ha1, depth] at hdep1
          | base _ => simp [ha1, depth] at hdep1
          | child v q =>
            have hv0 : v.depth = 0 := by
              rw [ha1] at hdep1
              dsimp only [depth] at hdep1
              omega
            have hanc0_eq : anc 0 (anc 1 x) = anc 0 x := by
              clear hdep1 ha1 hv0 hdep hpos hx
              induction x with
              | apex _ => rfl
              | base _ => rfl
              | child w' p' ih =>
                by_cases hw' : w'.depth + 1 ≤ 1
                · simp [anc, hw']
                · have h1' : anc 1 (.child w' p') = anc 1 w' :=
                    anc_child_of_lt (not_le.mp hw')
                  have h0' : anc 0 (.child w' p') = anc 0 w' :=
                    anc_child_of_lt (Nat.succ_pos _)
                  rw [h1', h0']
                  exact ih
            rw [ha1] at hanc0_eq
            have hanc0_v : anc 0 (.child v q) = v := by
              rw [anc_child_of_lt (Nat.succ_pos _)]
              cases v with
              | apex _ => rfl
              | base _ => rfl
              | child _ _ => simp [depth] at hv0
            rw [hanc0_v, hx] at hanc0_eq
            subst hanc0_eq
            exact ⟨q, rfl⟩
        have hnotap : ∀ m, anc 1 x ≠ .apex m := by
          intro m hm
          have := anc_depth_eq hpos
          rw [hm] at this
          simp [depth] at this
        let W1 : Set (BiconnectedBridgeTree B) := {y | upCone 1 (range (child (.apex n))) y}
        have hW1o : IsOpen W1 := isOpen_upCone (fun h ↦ (Nat.one_ne_zero h).elim) fun w hw ↦ by
          have hnotw : w ∉ range (child (.apex n)) := by
            rintro ⟨q, hq⟩
            rw [← hq] at hw
            simp [depth] at hw
          have hnotap' : ∀ m : ℕ, apex (B := B) m ∉ range (child (.apex n)) := by
            rintro m ⟨q, hq⟩
            cases hq
          refine ⟨?_, hnotw, hnotap'⟩
          by_cases hwa : w = .apex n
          · subst hwa
            have heq : copy (apex (B := B) n) ⁻¹' range (child (.apex n)) =
                ({neg} ∪ range topPt)ᶜ := by
              ext z
              rcases bridge_cases z with rfl | ⟨m, rfl⟩ | ⟨p, rfl⟩
              · simp
              · simp
              · simp [p.property.1, fun m ↦ (p.property.2 m).symm]
            rw [heq]
            exact (isClosed_singleton.union (by simpa using isClosed_topPts univ)).isOpen_compl
          · have heq : copy w ⁻¹' range (child (.apex n)) = ∅ := by
              ext z
              rcases bridge_cases z with rfl | ⟨m, rfl⟩ | ⟨p, rfl⟩
              · simp [hnotw]
              · simp
              · simp only [mem_preimage, copy_ord, mem_range, mem_empty_iff_false, iff_false,
                  not_exists]
                intro q hq
                exact hwa (child.inj hq).1.symm
            rw [heq]
            exact isOpen_empty
        have hxW1 : x ∈ W1 := upCone_of_anc_mem hpos hanc1 hnotap
        refine ⟨W1, hW1o.mem_nhds hxW1, finite_empty.subset fun r ⟨y, hyE, hyW1⟩ ↦ ?_⟩
        exact not_upCone_zero_and_upCone_one_apex (inExt_subset_upCone hyE) hyW1
    | base b =>
      obtain ⟨t, ht, htf⟩ := hRlf b
      obtain ⟨o, hot, hoo, hbo⟩ := mem_nhds_iff.mp ht
      let W0 : Set (BiconnectedBridgeTree B) := {y | upCone 0 (base '' o) y}
      have hW0o : IsOpen W0 := isOpen_upCone (fun _ ↦ by
          rwa [preimage_image_eq _ base_injective]) (fun _ hw ↦ (Nat.succ_ne_zero _ hw).elim)
      have hxW0 : x ∈ W0 := upCone_of_anc_mem (Nat.zero_le _) (hx ▸ ⟨b, hbo, rfl⟩)
        (fun _ hm ↦ by rw [hx] at hm; cases hm)
      refine ⟨W0, hW0o.mem_nhds hxW0, ?_⟩
      refine (htf.preimage (f := fun r : R' ↦ (⟨r.val, r.property.1⟩ : R))
        (fun _ _ _ _ h ↦ Subtype.ext (congrArg (Subtype.val : R → Set B) h))).subset
        fun r ⟨y, hyE, hyW0⟩ ↦ ?_
      obtain ⟨_, ⟨z, hzr, rfl⟩, ⟨z', hz'o, hzz'⟩⟩ :=
        upCone_inter_nonempty (inExt_subset_upCone hyE) hyW0
      have hzeq := base_injective hzz'
      exact ⟨z, hzr, hot (hzeq ▸ hz'o)⟩
    | child _ _ =>
      have := anc_depth_eq (Nat.zero_le x.depth)
      rw [hx] at this
      simp [depth] at this
  refine ⟨range ext0, forall_mem_range.mpr hext0_open, hext0_lf.on_range,
    forall_mem_range.mpr fun r ↦ ⟨uR r, huR r, inExt_subset_u (by
      rintro _ ⟨b, hb, rfl⟩; exact (hRu r hb).1)⟩, ?_⟩
  intro x hx
  cases x with
  | apex n => exact Or.inl (hAsub ⟨n, rfl⟩)
  | base b =>
    by_cases hb : base b ∈ UA
    · exact Or.inl hb
    · obtain ⟨r, hrR, hbr⟩ := mem_sUnion.mp (hRcov.symm ▸ mem_univ b)
      obtain ⟨s, hsC, hrs⟩ := hRref r hrR
      rcases hsC with rfl | ⟨u, hu, rfl⟩
      · exact Or.inl (hrs hbr)
      · right
        exact mem_sUnion.mpr ⟨ext0 ⟨r, hrR, u, hu, hrs⟩, mem_range_self _, ⟨rfl, b, hbr, rfl⟩⟩
  | child _ _ => simp [depth] at hx

/-- Local open refinement on a single bridge copy `copy w` separating `Wprev` from `closure Gk`. -/
private theorem bridgeLocalRef
    {U : Set (Set (BiconnectedBridgeTree B))} (hUo : ∀ u ∈ U, IsOpen u) (hU : ⋃₀ U = univ)
    {Wprev Gk : Set (BiconnectedBridgeTree B)} (hWprev : IsOpen Wprev) (hGcl : closure Gk ⊆ Wprev)
    (w : BiconnectedBridgeTree B) :
    ∃ R : Set (Set BiconnectedBridge.Space),
      (∀ r ∈ R, IsOpen r) ∧ ⋃₀ R = univ ∧
      LocallyFinite (fun r : R ↦ (r : Set BiconnectedBridge.Space)) ∧
      ∀ r ∈ R, r ⊆ copy w ⁻¹' Wprev ∨ ∃ u ∈ U, r ⊆ copy w ⁻¹' (u \ closure Gk) := by
  classical
  have : ParacompactSpace BiconnectedBridge.Space :=
    paracompactSpace_of_regularSpace_of_lindelofSpace
  let Cw : Set (Set BiconnectedBridge.Space) :=
    {copy w ⁻¹' Wprev} ∪ {s | ∃ u ∈ U, s = copy w ⁻¹' (u \ closure Gk)}
  have hCwo : ∀ s ∈ Cw, IsOpen s := by
    rintro s (rfl | ⟨u, hu, rfl⟩)
    · exact hWprev.preimage (continuous_copy w)
    · exact ((hUo u hu).sdiff isClosed_closure).preimage (continuous_copy w)
  have hCwcov : ⋃₀ Cw = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_cases hz : copy w z ∈ Wprev
    · exact mem_sUnion.mpr ⟨copy w ⁻¹' Wprev, Or.inl rfl, hz⟩
    · obtain ⟨u, hu, hzu⟩ := mem_sUnion.mp (hU.symm ▸ mem_univ (copy w z))
      exact mem_sUnion.mpr ⟨copy w ⁻¹' (u \ closure Gk), Or.inr ⟨u, hu, rfl⟩,
        ⟨hzu, fun hcl ↦ hz (hGcl hcl)⟩⟩
  obtain ⟨R, hRo, hRcov, hRlf, hRref⟩ :=
    paracompactSpace_iff_sets.mp ‹ParacompactSpace BiconnectedBridge.Space› Cw hCwo hCwcov
  refine ⟨R, hRo, hRcov, hRlf, fun r hr ↦ ?_⟩
  obtain ⟨s, hs, hrs⟩ := hRref r hr
  rcases hs with rfl | ⟨u, hu, rfl⟩
  · exact Or.inl hrs
  · exact Or.inr ⟨u, hu, hrs⟩

/-- Open cone neighbourhood of a depth-`k + 1` child inside `copy w '' o'`. -/
private theorem isOpen_childCone {k : ℕ} {w : BiconnectedBridgeTree B} (hwk : w.depth = k)
    {o' : Set BiconnectedBridge.Space} (ho'o : IsOpen o')
    (ho'sub : o' ⊆ ({neg} ∪ range topPt)ᶜ) :
    IsOpen {y : BiconnectedBridgeTree B | upCone (k + 1) (copy w '' o') y} := by
  let O : Set (BiconnectedBridgeTree B) := copy w '' o'
  refine isOpen_upCone (fun h ↦ (Nat.succ_ne_zero _ h).elim) fun v hv ↦ ?_
  have hdisjW : v ∉ O := by
    rintro ⟨z, hz, heq⟩
    rcases bridge_cases z with rfl | ⟨m, rfl⟩ | ⟨q, rfl⟩
    · exact ho'sub hz (Or.inl rfl)
    · exact ho'sub hz (Or.inr ⟨m, rfl⟩)
    · rw [copy_ord] at heq
      have := congrArg depth heq
      simp [depth] at this
      omega
  have hdisjA : ∀ n, apex n ∉ O := by
    rintro n ⟨z, hz, heq⟩
    rcases bridge_cases z with rfl | ⟨m, rfl⟩ | ⟨q, rfl⟩
    · exact ho'sub hz (Or.inl rfl)
    · exact ho'sub hz (Or.inr ⟨m, rfl⟩)
    · rw [copy_ord] at heq; cases heq
  refine ⟨?_, hdisjW, hdisjA⟩
  by_cases hvw : v = w
  · subst hvw
    have hpre : copy v ⁻¹' O = o' := by
      ext z
      rcases bridge_cases z with rfl | ⟨m, rfl⟩ | ⟨q, rfl⟩
      · simp [hdisjW, show neg ∉ o' from fun h ↦ ho'sub h (Or.inl rfl)]
      · simp [hdisjA m, show topPt m ∉ o' from fun h ↦ ho'sub h (Or.inr ⟨m, rfl⟩)]
      · constructor
        · rintro ⟨z', hz', heq⟩
          rcases bridge_cases z' with rfl | ⟨m, rfl⟩ | ⟨q', rfl⟩
          · exact (ho'sub hz' (Or.inl rfl)).elim
          · exact (ho'sub hz' (Or.inr ⟨m, rfl⟩)).elim
          · rw [copy_ord, copy_ord] at heq
            obtain ⟨_, rfl⟩ := child.inj heq
            exact hz'
        · intro hq; exact ⟨q.val, hq, rfl⟩
    rw [hpre]
    exact ho'o
  · have hpre : copy v ⁻¹' O = ∅ := by
      ext z
      rcases bridge_cases z with rfl | ⟨m, rfl⟩ | ⟨q, rfl⟩
      · simp [hdisjW]
      · simp [hdisjA m]
      · simp only [mem_preimage, copy_ord, mem_empty_iff_false, iff_false]
        rintro ⟨z', hz', heq⟩
        rcases bridge_cases z' with rfl | ⟨m, rfl⟩ | ⟨q', rfl⟩
        · exact ho'sub hz' (Or.inl rfl)
        · exact ho'sub hz' (Or.inr ⟨m, rfl⟩)
        · rw [copy_ord] at heq
          exact hvw (child.inj heq).1.symm
    rw [hpre]
    exact isOpen_empty

/-- Inductive step: locally finite open refinement covering depth `k + 1` outside `Wprev`. -/
private theorem stepSucc [NormalSpace B]
    {U : Set (Set (BiconnectedBridgeTree B))} (hUo : ∀ u ∈ U, IsOpen u) (hU : ⋃₀ U = univ)
    (k : ℕ) (Wprev : Set (BiconnectedBridgeTree B))
    (hWprev : IsOpen Wprev) (hcovPrev : {x : BiconnectedBridgeTree B | x.depth ≤ k} ⊆ Wprev) :
    ∃ p : Set (Set (BiconnectedBridgeTree B)),
      (∀ v ∈ p, IsOpen v) ∧
      LocallyFinite (fun v : p ↦ (v : Set (BiconnectedBridgeTree B))) ∧
      (∀ v ∈ p, ∃ u ∈ U, v ⊆ u) ∧
      {x : BiconnectedBridgeTree B | x.depth ≤ k + 1} ⊆ Wprev ∪ ⋃₀ p := by
  classical
  have : NormalSpace (BiconnectedBridgeTree B) := normalSpace
  obtain ⟨Gk, hGko, hFsubG, hGcl⟩ :=
    exists_open_closure_subset (isClosed_depth_le k) hWprev hcovPrev
  have hAGk : range (apex (B := B)) ⊆ Gk := by
    rintro _ ⟨n, rfl⟩
    exact hFsubG (show (apex n).depth ≤ k from Nat.zero_le k)
  let Parent := {w : BiconnectedBridgeTree B // w.depth = k}
  choose RW hRWo hRWcov hRWlf hRWref using fun w : Parent ↦
    bridgeLocalRef hUo hU hWprev hGcl w.val
  let RW' (w : Parent) : Set (Set BiconnectedBridge.Space) :=
    {r ∈ RW w | ∃ u ∈ U, r ⊆ copy w.val ⁻¹' (u \ closure Gk)}
  choose uRW huRW hRWu using fun (w : Parent) (r : RW' w) ↦ r.property.2
  let idx := Σ w : Parent, RW' w
  let seedS (i : idx) : Set (BiconnectedBridgeTree B) :=
    copy i.1.val '' (i.2 : Set BiconnectedBridge.Space)
  have hseedSub : ∀ i : idx, seedS i ⊆ uRW i.1 i.2 \ closure Gk := by
    rintro ⟨w, r⟩ _ ⟨z, hz, rfl⟩
    exact hRWu w r hz
  have hseedDisjW : ∀ i : idx, i.1.val ∉ seedS i := fun i hmem ↦
    (hseedSub i hmem).2 (subset_closure (hFsubG (show i.1.val.depth ≤ k from i.1.property.le)))
  have hseedDisjApex : ∀ (i : idx) (n : ℕ), apex n ∉ seedS i := fun i n hmem ↦
    (hseedSub i hmem).2 (subset_closure (hAGk ⟨n, rfl⟩))
  have hseedPre : ∀ (i : idx) (v : BiconnectedBridgeTree B), v.depth + 1 = k + 1 →
      copy v ⁻¹' seedS i = if v = i.1.val then (i.2 : Set BiconnectedBridge.Space) else ∅ := by
    intro i v hv
    ext z
    rcases bridge_cases z with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
    · by_cases hvi : v = i.1.val
      · subst hvi
        have hneg_not : neg ∉ (i.2 : Set BiconnectedBridge.Space) := fun hn ↦
          hseedDisjW i ⟨neg, hn, copy_neg _⟩
        simp [hseedDisjW i, hneg_not]
      · have hv_not : v ∉ seedS i := fun hmem ↦
          (hseedSub i hmem).2 (subset_closure (hFsubG (show v.depth ≤ k by omega)))
        simp [hvi, hv_not]
    · have htop_not : topPt n ∉ (i.2 : Set BiconnectedBridge.Space) := fun ht ↦
        hseedDisjApex i n ⟨topPt n, ht, copy_topPt _ n⟩
      by_cases hvi : v = i.1.val <;> simp [hvi, hseedDisjApex i n, htop_not]
    · by_cases hvi : v = i.1.val
      · subst hvi
        simp only [mem_preimage, copy_ord, ite_true]
        constructor
        · rintro ⟨z', hz', heq⟩
          rcases bridge_cases z' with rfl | ⟨m, rfl⟩ | ⟨q, rfl⟩
          · rw [copy_neg] at heq
            have := congrArg depth heq
            simp [depth] at this
          · rw [copy_topPt] at heq; cases heq
          · rw [copy_ord] at heq
            obtain ⟨_, rfl⟩ := child.inj heq
            exact hz'
        · intro hp
          exact ⟨p.val, hp, copy_ord _ p⟩
      · simp only [mem_preimage, copy_ord, ite_eq_right hvi, mem_empty_iff_false, iff_false]
        rintro ⟨z', _, heq⟩
        rcases bridge_cases z' with rfl | ⟨m, rfl⟩ | ⟨q, rfl⟩
        · rw [copy_neg] at heq
          have hdep' := congrArg depth heq
          dsimp only [depth] at hdep'
          have hvk : v.depth = k := by omega
          have hik : i.1.val.depth = k := i.1.property
          omega
        · rw [copy_topPt] at heq; cases heq
        · rw [copy_ord] at heq
          obtain ⟨heqv, _⟩ := child.inj heq
          exact hvi heqv.symm
  let extK : idx → Set (BiconnectedBridgeTree B) :=
    fun i ↦ {x | inExt (k + 1) (seedS i) (uRW i.1 i.2) Gk x}
  have hextK_open : ∀ i : idx, IsOpen (extK i) := fun i ↦ by
    refine isOpen_inExt (hUo _ (huRW i.1 i.2)) hAGk (hseedSub i)
      (fun h ↦ (Nat.succ_ne_zero _ h).elim) fun v hv ↦ ?_
    refine ⟨?_, ?_, hseedDisjApex i⟩
    · rw [hseedPre i v hv]
      split_ifs
      · exact hRWo i.1 i.2 i.2.property.1
      · exact isOpen_empty
    · intro hmem
      exact (hseedSub i hmem).2 (subset_closure (hFsubG (show v.depth ≤ k by omega)))
  have hextK_lf : LocallyFinite extK := fun x ↦ by
    by_cases hxle : x.depth ≤ k
    · refine ⟨Gk, hGko.mem_nhds (hFsubG hxle), finite_empty.subset fun i ⟨y, hyE, hyG⟩ ↦ ?_⟩
      exact Set.disjoint_left.mp
        (inExt_disjoint_G ((hseedSub i).trans (fun _ h ↦ h.2))) hyE hyG
    · have hge : k + 1 ≤ x.depth := Nat.succ_le_of_lt (not_le.mp hxle)
      have hdep : (anc (k + 1) x).depth = k + 1 := anc_depth_eq hge
      cases ha : anc (k + 1) x with
      | apex _ => simp [ha, depth] at hdep
      | base _ => simp [ha, depth] at hdep
      | child w p =>
        have hwk : w.depth = k := by
          rw [ha] at hdep
          dsimp only [depth] at hdep
          omega
        let wp : Parent := ⟨w, hwk⟩
        obtain ⟨t, ht, htf⟩ := hRWlf wp p.val
        obtain ⟨o, hot, hoo, hpo⟩ := mem_nhds_iff.mp ht
        let o' : Set BiconnectedBridge.Space := o ∩ ({neg} ∪ range topPt)ᶜ
        have ho'o : IsOpen o' :=
          hoo.inter (isClosed_singleton.union (by simpa using isClosed_topPts univ)).isOpen_compl
        have hpo' : p.val ∈ o' :=
          ⟨hpo, by simp [p.property.1, fun m ↦ (p.property.2 m).symm]⟩
        let O : Set (BiconnectedBridgeTree B) := copy w '' o'
        let Wc : Set (BiconnectedBridgeTree B) := {y | upCone (k + 1) O y}
        have hWco : IsOpen Wc := isOpen_childCone hwk ho'o inter_subset_right
        have hxWc : x ∈ Wc := upCone_of_anc_mem hge
          (ha ▸ ⟨p.val, hpo', copy_ord w p⟩)
          (fun _ hm ↦ by rw [ha] at hm; cases hm)
        refine ⟨Wc, hWco.mem_nhds hxWc, ?_⟩
        let S : Set idx :=
          (fun r : RW' wp ↦ (⟨wp, r⟩ : idx)) ''
            {r : RW' wp | ((r : Set BiconnectedBridge.Space) ∩ t).Nonempty}
        have hSfin : S.Finite := by
          let f : RW' wp → RW wp := fun r ↦ ⟨r.val, r.property.1⟩
          have hf : Set.InjOn f {r : RW' wp | ((r : Set BiconnectedBridge.Space) ∩ t).Nonempty} :=
            fun _ _ _ _ h ↦
              Subtype.ext (congrArg (Subtype.val : RW wp → Set BiconnectedBridge.Space) h)
          exact (htf.preimage hf).image _
        refine hSfin.subset fun i ⟨y, hyE, hyWc⟩ ↦ ?_
        obtain ⟨z, hzS, hzO⟩ := upCone_inter_nonempty (inExt_subset_upCone hyE) hyWc
        obtain ⟨z1, hz1r, rfl⟩ := hzS
        obtain ⟨z2, hz2o', heq⟩ := hzO
        rcases bridge_cases z2 with rfl | ⟨m, rfl⟩ | ⟨q2, rfl⟩
        · exact (hz2o'.2 (Or.inl rfl)).elim
        · exact (hz2o'.2 (Or.inr ⟨m, rfl⟩)).elim
        · rw [copy_ord] at heq
          rcases bridge_cases z1 with rfl | ⟨m, rfl⟩ | ⟨q1, rfl⟩
          · rw [copy_neg] at heq
            have hdep' := congrArg depth heq
            dsimp only [depth] at hdep'
            have hik : i.1.val.depth = k := i.1.property
            omega
          · rw [copy_topPt] at heq; cases heq
          · rw [copy_ord] at heq
            obtain ⟨heqw, heqq⟩ := child.inj heq
            have hwp : i.1 = wp := Subtype.ext heqw.symm
            cases i with
            | mk w' r' =>
              dsimp at hwp heqw heqq hz1r
              subst hwp
              exact ⟨r', ⟨q1.val, hz1r, hot (heqq ▸ hz2o'.1)⟩, rfl⟩
  refine ⟨range extK, forall_mem_range.mpr hextK_open, hextK_lf.on_range,
    forall_mem_range.mpr fun i ↦ ⟨uRW i.1 i.2, huRW i.1 i.2,
      inExt_subset_u ((hseedSub i).trans sdiff_subset)⟩, ?_⟩
  intro x hx
  dsimp only [mem_ofPred_eq] at hx
  by_cases hxle : x.depth ≤ k
  · exact Or.inl (hcovPrev hxle)
  · have hxeq : x.depth = k + 1 := by omega
    cases x with
    | apex _ => simp [depth] at hxeq
    | base _ => simp [depth] at hxeq
    | child w p =>
      have hwk : w.depth = k := by simpa [depth] using hxeq
      by_cases hxw : child w p ∈ Wprev
      · exact Or.inl hxw
      · let wp : Parent := ⟨w, hwk⟩
        obtain ⟨r, hrR, hpr⟩ := mem_sUnion.mp ((hRWcov wp).symm ▸ mem_univ p.val)
        rcases hRWref wp r hrR with hsubW | ⟨u, hu, hsubU⟩
        · exact Or.inl (by simpa [copy_ord] using hsubW hpr)
        · right
          refine mem_sUnion.mpr ⟨extK ⟨wp, ⟨r, hrR, u, hu, hsubU⟩⟩, mem_range_self _, ?_⟩
          simp only [extK, mem_ofPred_eq, inExt, hwk, ite_true]
          exact ⟨p.val, hpr, copy_ord w p⟩

/-- Paracompactness passes from a T₁, normal, paracompact seed to its ultrafilter bridge tree. -/
theorem paracompactSpace [T1Space B] [NormalSpace B] [ParacompactSpace B] :
    ParacompactSpace (BiconnectedBridgeTree B) := by
  classical
  have : RegularSpace B := inferInstance
  have : RegularSpace (BiconnectedBridgeTree B) := regularSpace
  refine paracompactSpace_of_sigma_locallyFinite fun U hUo hU ↦ ?_
  have hapex : ∀ n : ℕ, ∃ u ∈ U, apex n ∈ u := fun n ↦
    mem_sUnion.mp (hU.symm ▸ mem_univ (apex n))
  choose uApex huApex hApexMem using hapex
  let UA : Set (BiconnectedBridgeTree B) := ⋃ n, uApex n
  have hUAo : IsOpen UA := isOpen_iUnion fun n ↦ hUo _ (huApex n)
  have hAsub : range (apex (B := B)) ⊆ UA := by
    rintro _ ⟨n, rfl⟩
    exact mem_iUnion.mpr ⟨n, hApexMem n⟩
  have hStep0 := stepZero hUo hU hUAo hAsub
  have hStepNext := fun k W hW hcov ↦ stepSucc hUo hU k W hW hcov
  -- Build the sequence `(L k, W k)` by `Nat.rec` using `Classical.choose`.
  let State (k : ℕ) :=
    {p : Set (Set (BiconnectedBridgeTree B)) × Set (BiconnectedBridgeTree B) //
      (∀ v ∈ p.1, IsOpen v) ∧
      LocallyFinite (fun v : p.1 ↦ (v : Set (BiconnectedBridgeTree B))) ∧
      (∀ v ∈ p.1, ∃ u ∈ U, v ⊆ u) ∧
      IsOpen p.2 ∧
      {x : BiconnectedBridgeTree B | x.depth ≤ k} ⊆ p.2}
  let s0 : State 0 :=
    ⟨(hStep0.choose, UA ∪ ⋃₀ hStep0.choose),
      hStep0.choose_spec.1,
      hStep0.choose_spec.2.1,
      hStep0.choose_spec.2.2.1,
      hUAo.union (isOpen_sUnion hStep0.choose_spec.1),
      hStep0.choose_spec.2.2.2⟩
  let sNext (k : ℕ) (prev : State k) : State (k + 1) :=
    let h := hStepNext k prev.val.2 prev.property.2.2.2.1 prev.property.2.2.2.2
    ⟨(h.choose, prev.val.2 ∪ ⋃₀ h.choose),
      h.choose_spec.1,
      h.choose_spec.2.1,
      h.choose_spec.2.2.1,
      prev.property.2.2.2.1.union (isOpen_sUnion h.choose_spec.1),
      h.choose_spec.2.2.2⟩
  let seq : ∀ k : ℕ, State k := fun k ↦ Nat.rec s0 sNext k
  have hseqW : ∀ k : ℕ, (seq k).val.2 = UA ∪ ⋃ j ≤ k, ⋃₀ (seq j).val.1 := by
    intro k
    induction k with
    | zero =>
      change UA ∪ ⋃₀ hStep0.choose = UA ∪ ⋃ j ≤ 0, ⋃₀ (seq j).val.1
      ext x; simp [seq, s0]
    | succ k ih =>
      change (seq k).val.2 ∪ ⋃₀ (seq (k + 1)).val.1 = UA ∪ ⋃ j ≤ k + 1, ⋃₀ (seq j).val.1
      rw [ih]
      ext x
      simp only [mem_union, mem_iUnion]
      constructor
      · rintro ((hx | ⟨j, hj, hx⟩) | hx)
        · exact Or.inl hx
        · exact Or.inr ⟨j, Nat.le_succ_of_le hj, hx⟩
        · exact Or.inr ⟨k + 1, le_rfl, hx⟩
      · rintro (hx | ⟨j, hj, hx⟩)
        · exact Or.inl (Or.inl hx)
        · by_cases hjk : j ≤ k
          · exact Or.inl (Or.inr ⟨j, hjk, hx⟩)
          · have heq : j = k + 1 := by omega
            subst heq
            exact Or.inr hx
  let V : ℕ → Set (Set (BiconnectedBridgeTree B)) := fun m ↦
    if m % 2 = 0 then {uApex (m / 2)} else (seq (m / 2)).val.1
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · intro m v hv
    dsimp [V] at hv
    split_ifs at hv with h
    · rw [mem_singleton_iff.mp hv]; exact hUo _ (huApex _)
    · exact (seq (m / 2)).property.1 v hv
  · refine eq_univ_of_forall fun x ↦ ?_
    have hcov := (seq x.depth).property.2.2.2.2 (le_rfl : x.depth ≤ x.depth)
    rw [hseqW x.depth] at hcov
    rcases hcov with hA | hL
    · obtain ⟨n, hxn⟩ := mem_iUnion.mp hA
      exact mem_iUnion.mpr ⟨2 * n, mem_sUnion.mpr ⟨uApex n, by simp [V], hxn⟩⟩
    · obtain ⟨j, _, hxj⟩ := mem_iUnion₂.mp hL
      refine mem_iUnion.mpr ⟨2 * j + 1, ?_⟩
      have hmod : (2 * j + 1) % 2 ≠ 0 := by omega
      have hdiv : (2 * j + 1) / 2 = j := by omega
      simp only [V, hmod, ite_false]
      rw [hdiv]
      exact hxj
  · intro m
    by_cases hm : m % 2 = 0
    · have hEq : V m = {uApex (m / 2)} := by simp [V, hm]
      rw [locallyFinite_subtype_iff]
      intro x
      refine ⟨univ, univ_mem, (Set.finite_singleton (uApex (m / 2))).subset fun v hv ↦ ?_⟩
      rw [hEq] at hv
      exact hv.1
    · have hEq : V m = (seq (m / 2)).val.1 := by simp [V, hm]
      rw [locallyFinite_subtype_iff]
      have hlf := locallyFinite_subtype_iff.mp (seq (m / 2)).property.2.1
      simpa only [hEq] using hlf
  · intro m v hv
    by_cases hm : m % 2 = 0
    · simp only [V, hm, ite_true] at hv
      exact ⟨uApex (m / 2), huApex _, (mem_singleton_iff.mp hv).subset⟩
    · simp only [V, hm, ite_false] at hv
      exact (seq (m / 2)).property.2.2.1 v hv

/-- Failure of paracompactness passes from the seed to its ultrafilter bridge tree. -/
theorem not_paracompactSpace_of_not (h : ¬ParacompactSpace B) :
    ¬ParacompactSpace (BiconnectedBridgeTree B) :=
  fun _ ↦ h isClosedEmbedding_base.paracompactSpace

end BiconnectedBridgeTree

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.MathiasAnalytic
section _Consolidated_009

/-!
# Mathias's analytic partition theorem

For a selective free ultrafilter, every analytic or coanalytic family of infinite
subsets of the naturals has a homogeneous member of the ultrafilter. Infinite
subsets carry their usual topology as a subspace of the Cantor product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology MeasureTheory
namespace TopologyByExample.Mathias
open UltrafilterProperties

/-- The Boolean characteristic function of a subset of the naturals. -/
def encodeSet (A : Set ℕ) : ℕ → Bool := by classical exact fun n ↦ decide (n ∈ A)

/-- The subset represented by a point of the Cantor product. -/
def decodeSet (x : ℕ → Bool) : Set ℕ := {n | x n = true}

/-- Encoding a decoded Cantor point recovers that point. -/
theorem encode_decode (x : ℕ → Bool) : encodeSet (decodeSet x) = x := by
  funext n
  cases h : x n <;> simp [encodeSet, decodeSet, h]

/-- Decoding a characteristic function recovers the original subset. -/
theorem decode_encode (A : Set ℕ) : decodeSet (encodeSet A) = A := by
  ext n
  simp [encodeSet, decodeSet]

/-- Infinite subsets with the usual Cantor-product subspace topology. -/
abbrev InfiniteSubset := {x : ℕ → Bool // (decodeSet x).Infinite}

/-- A cone fixes membership of every coordinate below its stem cut. -/
theorem mem_iff_mem_stem {s : Finset ℕ} {A X : Set ℕ} (hX : X ∈ cone s A)
    {n : ℕ} (hn : n < cut s) : n ∈ X ↔ n ∈ s := by
  constructor
  · intro hx
    exact (hX.2.2 hx).resolve_right (fun h ↦ (not_le_of_gt hn) h.2)
  · exact fun hn ↦ hX.2.1 hn

/-- A Cantor-open family induces a prefix-open family of infinite subsets. -/
theorem prefixOpen_preimage_of_isOpen {B : Set (ℕ → Bool)} (hB : IsOpen B) :
    PrefixOpen (encodeSet ⁻¹' B) := by
  classical
  intro X hXB hXi k
  obtain ⟨_, ⟨y, n, rfl⟩, hXc, hcB⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ Bool)).exists_subset_of_mem_open hXB hB
  have hc : PiNat.cylinder (encodeSet X) n ⊆ B := by
    rwa [← PiNat.mem_cylinder_iff_eq.mp hXc] at hcB
  have hbase : X ∈ cone ∅ univ := ⟨hXi, by simp, by
    intro m _
    exact Or.inr ⟨mem_univ _, Nat.zero_le _⟩⟩
  obtain ⟨t, _, hkt, htX⟩ := exists_long_extension hbase (max k n)
  have htX : X ∈ cone t univ := by simpa using htX
  refine ⟨t, htX, (le_max_left _ _).trans hkt.le, fun Y hY ↦ hc ?_⟩
  apply PiNat.mem_cylinder_iff.mpr
  intro m hm
  have hmt : m < cut t := hm.trans_le ((le_max_right _ _).trans hkt.le)
  have he : (m ∈ Y) = (m ∈ X) := propext
    ((mem_iff_mem_stem hY hmt).trans (mem_iff_mem_stem htX hmt).symm)
  simp only [encodeSet, he]

/-- Pullbacks of Cantor-closed families are completely Ramsey. -/
theorem completelyRamsey_preimage_of_isClosed {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) {B : Set (ℕ → Bool)} (hB : IsClosed B) :
    CompletelyRamsey U (encodeSet ⁻¹' B) := by
  simpa only [preimage_compl, compl_compl] using
    ((prefixOpen_preimage_of_isOpen hB.isOpen_compl).completelyRamsey hU hfree).compl

/-- The Baire-space cylinder described by a finite reversed prefix. -/
def listCylinder (s : List ℕ) : Set (ℕ → ℕ) := {f | PiNat.res f s.length = s}

/-- A finite-prefix cylinder is the union of its one-step extensions. -/
theorem listCylinder_eq_iUnion (s : List ℕ) :
    listCylinder s = ⋃ k : ℕ, listCylinder (k :: s) := by
  ext f
  simp only [listCylinder, mem_ofPred_eq, mem_iUnion, List.length_cons, PiNat.res_succ,
    List.cons.injEq]
  exact ⟨fun h ↦ ⟨f s.length, rfl, h⟩, fun ⟨_, _, h⟩ ↦ h⟩

/-- The closures of continuous images of shrinking cylinders identify the image
of their unique common branch. -/
theorem eq_of_mem_closure_images {g : (ℕ → ℕ) → (ℕ → Bool)} (hg : Continuous g)
    (f : ℕ → ℕ) {x : ℕ → Bool}
    (hx : ∀ n, x ∈ closure (g '' PiNat.cylinder f n)) : x = g f := by
  funext i
  have ho : IsOpen {a : ℕ → ℕ | g a i = g f i} :=
    (isOpen_discrete {g f i}).preimage ((continuous_apply i).comp hg)
  obtain ⟨_, ⟨a, n, rfl⟩, hf, hsub⟩ :=
    (PiNat.isTopologicalBasis_cylinders (fun _ ↦ ℕ)).exists_subset_of_mem_open
      (show f ∈ {a : ℕ → ℕ | g a i = g f i} from rfl) ho
  have hsub : PiNat.cylinder f n ⊆ {a : ℕ → ℕ | g a i = g f i} := by
    rwa [← PiNat.mem_cylinder_iff_eq.mp hf] at hsub
  have hc : IsClosed {z : ℕ → Bool | z i = g f i} :=
    isClosed_eq (continuous_apply i) continuous_const
  exact closure_minimal (image_subset_iff.mpr hsub) hc (hx n)

/-- Analytic families in the Cantor product are completely Ramsey for a selective
free ultrafilter. -/
theorem completelyRamsey_preimage_of_analytic {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) {D : Set (ℕ → Bool)} (hD : AnalyticSet D) :
    CompletelyRamsey U (encodeSet ⁻¹' D) := by
  classical
  have hrep : D = ∅ ∨ ∃ g : (ℕ → ℕ) → (ℕ → Bool), Continuous g ∧ range g = D := by
    obtain ⟨Y, _, _, g, hg, rfl⟩ := analyticSet_iff_exists_polishSpace_range.mp hD
    cases isEmpty_or_nonempty Y with
    | inl h => exact Or.inl (range_eq_empty g)
    | inr _ =>
      obtain ⟨f, hf, hsurj⟩ := PolishSpace.exists_nat_nat_continuous_surjective Y
      exact Or.inr ⟨g ∘ f, hg.comp hf, hsurj.range_comp g⟩
  rcases hrep with rfl | ⟨g, hg, rfl⟩
  · simpa only [preimage_empty] using (ramseyNull_empty U).completelyRamsey
  · let S (s : List ℕ) : Set (Set ℕ) := encodeSet ⁻¹' (g '' listCylinder s)
    let A (s : List ℕ) : Set (Set ℕ) := encodeSet ⁻¹' closure (g '' listCylinder s)
    have hroot : S [] = encodeSet ⁻¹' range g := by simp [S, listCylinder]
    rw [← hroot]
    apply completelyRamsey_of_tree hU hfree A S
    · exact fun s ↦ completelyRamsey_preimage_of_isClosed hU hfree isClosed_closure
    · exact fun s ↦ preimage_mono subset_closure
    · intro s
      simp only [S, listCylinder_eq_iUnion s, image_iUnion, preimage_iUnion]
    · intro f X hX
      have he : encodeSet X = g f := eq_of_mem_closure_images hg f (fun n ↦ by
        have hh := mem_iInter.mp hX n
        have hc : listCylinder (PiNat.res f n) = PiNat.cylinder f n := by
          simp only [listCylinder, PiNat.res_length, PiNat.cylinder_eq_res]
        simpa only [A, mem_preimage, hc] using hh)
      exact ⟨f, by simp [listCylinder], he.symm⟩

/-- Mathias's theorem for an analytic family of infinite subsets of the naturals. -/
theorem analytic_homogeneous {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) {D : Set InfiniteSubset} (hD : AnalyticSet D) :
    ∃ H ∈ U, (∀ x : InfiniteSubset, decodeSet x.val ⊆ H → x ∈ D) ∨
      (∀ x : InfiniteSubset, decodeSet x.val ⊆ H → x ∉ D) := by
  have h := completelyRamsey_preimage_of_analytic hU hfree
    (hD.image_of_continuous continuous_subtypeVal)
  obtain ⟨H, hH, _, hp | hn⟩ := h ∅ univ univ_mem
  · refine ⟨H, hH, Or.inl fun x hx ↦ ?_⟩
    have hcone : decodeSet x.val ∈ cone ∅ H := ⟨x.property, by simp, fun n hn ↦
      Or.inr ⟨hx hn, Nat.zero_le _⟩⟩
    obtain ⟨y, hy, he⟩ := hp hcone
    rw [encode_decode] at he
    exact Subtype.val_injective he ▸ hy
  · refine ⟨H, hH, Or.inr fun x hx hxd ↦ ?_⟩
    have hcone : decodeSet x.val ∈ cone ∅ H := ⟨x.property, by simp, fun n hn ↦
      Or.inr ⟨hx hn, Nat.zero_le _⟩⟩
    exact hn hcone ⟨x, hxd, (encode_decode x.val).symm⟩

/-- An analytic/coanalytic two-colouring of infinite subsets has a homogeneous
member of every selective free ultrafilter. -/
theorem analytic_or_coanalytic_homogeneous {U : Ultrafilter ℕ} (hU : IsSelective U)
    (hfree : (U : Filter ℕ) ≤ cofinite) {D : Set InfiniteSubset}
    (hD : AnalyticSet D ∨ AnalyticSet Dᶜ) :
    ∃ H ∈ U, (∀ x : InfiniteSubset, decodeSet x.val ⊆ H → x ∈ D) ∨
      (∀ x : InfiniteSubset, decodeSet x.val ⊆ H → x ∉ D) := by
  rcases hD with hp | hn
  · exact analytic_homogeneous hU hfree hp
  · obtain ⟨H, hH, hh⟩ := analytic_homogeneous hU hfree hn
    exact ⟨H, hH, by simpa only [mem_compl_iff, not_not] using hh.symm⟩

end TopologyByExample.Mathias

end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.MillerCantorStrip
section _Consolidated_010

/-!
# An actual Cantor strip in the tent inverse limit

The two inverse branches of the tent map code every point whose zeroth
coordinate lies in a fixed interior interval. Binary branch sequences and
the zeroth coordinate give an actual compact product chart. This establishes
the strip inside the continuum; a rectangular placement in the plane is a
separate geometric obligation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology unitInterval

namespace TopologyByExample.BucketHandle

/-- The left inverse branch of the full tent map. -/
def leftBranch : C(I, I) where
  toFun x := ⟨(x : ℝ) / 2, by
    constructor <;> have := x.property.1 <;> have := x.property.2 <;> linarith⟩
  continuous_toFun := by fun_prop

/-- The right inverse branch of the full tent map. -/
def rightBranch : C(I, I) where
  toFun x := ⟨1 - (x : ℝ) / 2, by
    constructor <;> have := x.property.1 <;> have := x.property.2 <;> linarith⟩
  continuous_toFun := by fun_prop

/-- Either inverse branch is a right inverse of the tent map. -/
theorem tent_branch (b : Bool) (x : I) :
    tent (if b then rightBranch x else leftBranch x) = x := by
  cases b
  · apply Subtype.ext
    rw [tent_of_le_half]
    · dsimp [leftBranch]
      ring
    · change (x : ℝ) / 2 ≤ 1 / 2
      have := x.property.2
      linarith
  · apply Subtype.ext
    rw [tent_of_half_le]
    · dsimp [rightBranch]
      ring
    · change 1 / 2 ≤ 1 - (x : ℝ) / 2
      have := x.property.2
      linarith

/-- Interior values remain interior under either inverse branch. -/
theorem branch_interior (b : Bool) {x : I} (hx : 0 < (x : ℝ) ∧ (x : ℝ) < 1) :
    0 < ((if b then rightBranch x else leftBranch x : I) : ℝ) ∧
      ((if b then rightBranch x else leftBranch x : I) : ℝ) < 1 := by
  cases b <;> dsimp [leftBranch, rightBranch] <;> constructor <;> linarith [hx.1, hx.2]

/-- Away from the critical value, the two inverse branches have disjoint ranges. -/
theorem branch_tag_unique {a b : Bool} {x y : I} (hx : (x : ℝ) < 1)
    (hy : (y : ℝ) < 1)
    (he : (if a then rightBranch x else leftBranch x) =
      (if b then rightBranch y else leftBranch y)) : a = b := by
  have hv := congrArg (fun z : I ↦ (z : ℝ)) he
  cases a <;> cases b <;> dsimp [leftBranch, rightBranch] at hv ⊢ <;> linarith

/-- The branch selected by a point recovers that point from its tent image. -/
theorem branch_selected (x : I) :
    (if decide (1 / 2 < (x : ℝ)) then rightBranch (tent x) else leftBranch (tent x)) = x := by
  by_cases hx : 1 / 2 < (x : ℝ)
  · simp only [hx, decide_true, ite_true]
    apply Subtype.ext
    change 1 - (tent x : ℝ) / 2 = (x : ℝ)
    rw [tent_of_half_le x hx.le]
    ring
  · simp only [hx, decide_false, Bool.false_eq_true, ite_false]
    apply Subtype.ext
    change (tent x : ℝ) / 2 = (x : ℝ)
    rw [tent_of_le_half x (le_of_not_gt hx)]
    ring

/-- Coordinates generated by a binary sequence of inverse branches. -/
def binaryCoordinate : ℕ → ((ℕ → Bool) × I) → I
  | 0, p => p.2
  | n + 1, p => if p.1 n then rightBranch (binaryCoordinate n p)
      else leftBranch (binaryCoordinate n p)

/-- Every finite coded coordinate depends continuously on the sequence and initial point. -/
theorem continuous_binaryCoordinate (n : ℕ) : Continuous (binaryCoordinate n) := by
  induction n with
  | zero => exact continuous_snd
  | succ n ih =>
    have hc : IsClopen {p : (ℕ → Bool) × I | p.1 n = true} :=
      (isClopen_discrete ({true} : Set Bool)).preimage
        ((continuous_apply n).comp continuous_fst)
    apply Continuous.if _ (rightBranch.continuous.comp ih) (leftBranch.continuous.comp ih)
    intro x hx
    rw [hc.frontier_eq] at hx
    exact hx.elim

/-- The coded coordinates satisfy the actual tent bonding equations. -/
theorem binaryCoordinate_bonding (n : ℕ) (p : (ℕ → Bool) × I) :
    tent (binaryCoordinate (n + 1) p) = binaryCoordinate n p :=
  tent_branch (p.1 n) (binaryCoordinate n p)

/-- The continuous binary coding into the actual inverse-limit carrier. -/
def binaryCoding : C((ℕ → Bool) × I, Space) :=
  ⟨fun p ↦ ⟨fun n ↦ binaryCoordinate n p, fun n ↦ binaryCoordinate_bonding n p⟩,
    (continuous_pi continuous_binaryCoordinate).subtype_mk _⟩

/-- Coded coordinates stay away from the endpoints when the initial point does. -/
theorem binaryCoordinate_interior (n : ℕ) (s : ℕ → Bool) {t : I}
    (ht : 0 < (t : ℝ) ∧ (t : ℝ) < 1) :
    0 < (binaryCoordinate n (s, t) : ℝ) ∧ (binaryCoordinate n (s, t) : ℝ) < 1 := by
  induction n with
  | zero => exact ht
  | succ n ih => exact branch_interior (s n) ih

/-- The compact height interval kept strictly inside the tent's range. -/
abbrev StripHeight := Icc (1 / 4 : ℝ) (3 / 4)

/-- Include the chosen compact height interval in the unit interval. -/
def stripHeight : C(StripHeight, I) where
  toFun t := ⟨t.val, by constructor <;> have := t.property.1 <;>
    have := t.property.2 <;> linarith⟩
  continuous_toFun := by fun_prop

/-- The actual closed coordinate strip in the bucket-handle. -/
def strip : Set Space := {x | (x.val 0 : ℝ) ∈ Icc (1 / 4 : ℝ) (3 / 4)}

/-- Binary coding restricted to the chosen height interval. -/
def stripMap : C((ℕ → Bool) × StripHeight, Space) :=
  binaryCoding.comp ⟨fun p ↦ (p.1, stripHeight p.2),
    continuous_fst.prodMk (stripHeight.continuous.comp continuous_snd)⟩

/-- The initial height coordinate of the strip map is exactly the supplied height. -/
theorem stripMap_zero (p : (ℕ → Bool) × StripHeight) :
    ((stripMap p).val 0 : ℝ) = p.2.val := rfl

/-- The actual strip map is injective. -/
theorem injective_stripMap : Function.Injective stripMap := by
  intro p q he
  have ht : p.2 = q.2 := Subtype.ext (congrArg (fun x : Space ↦ (x.val 0 : ℝ)) he)
  apply Prod.ext _ ht
  funext n
  apply branch_tag_unique
    (binaryCoordinate_interior n p.1 (t := stripHeight p.2) (by
      change 0 < p.2.val ∧ p.2.val < 1
      constructor <;> have := p.2.property.1 <;> have := p.2.property.2 <;> linarith)).2
    (binaryCoordinate_interior n q.1 (t := stripHeight q.2) (by
      change 0 < q.2.val ∧ q.2.val < 1
      constructor <;> have := q.2.property.1 <;> have := q.2.property.2 <;> linarith)).2
  exact congrArg (fun x : Space ↦ x.val (n + 1)) he

/-- The strip is exactly the range of the binary product map. -/
theorem range_stripMap : range stripMap = strip := by
  apply Subset.antisymm
  · rintro x ⟨p, rfl⟩
    exact p.2.property
  · intro x hx
    let s : ℕ → Bool := fun n ↦ decide (1 / 2 < (x.val (n + 1) : ℝ))
    let t : StripHeight := ⟨(x.val 0 : ℝ), hx⟩
    have hcoord (n : ℕ) : binaryCoordinate n (s, stripHeight t) = x.val n := by
      induction n with
      | zero => exact Subtype.ext rfl
      | succ n ih =>
        change (if s n then rightBranch (binaryCoordinate n (s, stripHeight t))
          else leftBranch (binaryCoordinate n (s, stripHeight t))) = _
        rw [ih, ← x.property n]
        exact branch_selected (x.val (n + 1))
    exact ⟨(s, t), Subtype.ext (funext hcoord)⟩

/-- The product chart is a closed embedding of the actual compact Cantor strip. -/
theorem isClosedEmbedding_stripMap : IsClosedEmbedding stripMap :=
  stripMap.continuous.isClosedEmbedding injective_stripMap

/-- The actual coordinate strip is homeomorphic to binary Cantor space times an interval. -/
def stripHomeomorph : ((ℕ → Bool) × StripHeight) ≃ₜ strip :=
  isClosedEmbedding_stripMap.isEmbedding.toHomeomorph.trans (Homeomorph.setCongr range_stripMap)

end TopologyByExample.BucketHandle

end
end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.MillerCantorCoordinates
section _Consolidated_011

/-!
# Reflected Cantor coordinates for inverse-branch sequences

Prefix parity is a homeomorphism of binary sequence space. Composing it with
the ternary Cantor parametrization makes the two inverse-branch prefixes act
by x/3 and 1-x/3. These reflected coordinates match the endpoint pairings of
the tent inverse limit and supply the horizontal coordinate of its plane model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerCantor

/-- Prepend a bit to a binary sequence. -/
def prepend (b : Bool) (s : ℕ → Bool) : ℕ → Bool
  | 0 => b
  | n + 1 => s n

/-- Prefix parity, the reflected binary coordinate change. -/
def parity (s : ℕ → Bool) : ℕ → Bool
  | 0 => s 0
  | n + 1 => Bool.xor (parity s n) (s (n + 1))

/-- Adjacent parity differences recover the original bits. -/
def difference (s : ℕ → Bool) : ℕ → Bool
  | 0 => s 0
  | n + 1 => Bool.xor (s n) (s (n + 1))

/-- Taking adjacent differences after prefix parity is the identity. -/
theorem difference_parity (s : ℕ → Bool) : difference (parity s) = s := by
  funext n
  cases n with
  | zero => rfl
  | succ n => simp [difference, parity]

/-- Taking prefix parity after adjacent differences is the identity. -/
theorem parity_difference (s : ℕ → Bool) : parity (difference s) = s := by
  funext n
  induction n with
  | zero => rfl
  | succ n ih => simp [parity, difference, ih]

/-- Prefix parity depends continuously on the binary sequence. -/
theorem continuous_parity : Continuous parity := by
  apply continuous_pi
  intro n
  induction n with
  | zero => exact continuous_apply 0
  | succ n ih =>
    exact (continuous_of_discreteTopology : Continuous (fun p : Bool × Bool ↦
      Bool.xor p.1 p.2)).comp (ih.prodMk (continuous_apply (n + 1)))

/-- Adjacent differences depend continuously on the binary sequence. -/
theorem continuous_difference : Continuous difference := by
  apply continuous_pi
  intro n
  cases n with
  | zero => exact continuous_apply 0
  | succ n =>
    change Continuous (fun s : ℕ → Bool ↦ Bool.xor (s n) (s (n + 1)))
    have h₁ : Continuous (fun s : ℕ → Bool ↦ s n) := continuous_apply n
    have h₂ : Continuous (fun s : ℕ → Bool ↦ s (n + 1)) := continuous_apply (n + 1)
    exact (continuous_of_discreteTopology : Continuous (fun p : Bool × Bool ↦
      Bool.xor p.1 p.2)).comp (h₁.prodMk h₂)

/-- Prefix parity is an actual homeomorphism of Cantor space. -/
def parityHomeomorph : (ℕ → Bool) ≃ₜ (ℕ → Bool) where
  toFun := parity
  invFun := difference
  left_inv := difference_parity
  right_inv := parity_difference
  continuous_toFun := continuous_parity
  continuous_invFun := continuous_difference

/-- The standard ternary coordinate of a binary sequence. -/
def ternary (s : ℕ → Bool) : ℝ := cantorSetHomeomorphNatToBool.symm s

/-- The standard coordinate is the ternary expansion with digits zero and two. -/
theorem ternary_eq_ofDigits (s : ℕ → Bool) :
    ternary s = Real.ofDigits (fun n ↦ cond (s n) (2 : Fin 3) 0) := rfl

/-- Complementing all bits reflects the ternary coordinate about the midpoint. -/
theorem ternary_complement (s : ℕ → Bool) : ternary (fun n ↦ !(s n)) = 1 - ternary s := by
  have hsum : ternary (fun n ↦ !(s n)) + ternary s = 1 := by
    rw [ternary_eq_ofDigits, ternary_eq_ofDigits, Real.ofDigits, Real.ofDigits,
      ← Summable.tsum_add Real.summable_ofDigitsTerm Real.summable_ofDigitsTerm]
    have he : (fun n ↦ Real.ofDigitsTerm (fun i ↦ cond (!(s i)) (2 : Fin 3) 0) n +
        Real.ofDigitsTerm (fun i ↦ cond (s i) (2 : Fin 3) 0) n) =
        Real.ofDigitsTerm (fun _ ↦ Fin.last 2) := by
      funext n
      cases h : s n <;> simp [Real.ofDigitsTerm, h]
    rw [he]
    exact Real.ofDigits_const_last_eq_one 2
  linarith

/-- A zero prefix rescales the standard Cantor coordinate. -/
theorem ternary_prepend_false (s : ℕ → Bool) : ternary (prepend false s) = ternary s / 3 := by
  rw [ternary_eq_ofDigits, Real.ofDigits_eq_sum_add_ofDigits _ 1]
  simp only [Finset.range_one, Finset.sum_singleton, Real.ofDigitsTerm, prepend,
    Bool.cond_false, Fin.val_zero, Nat.cast_zero, zero_mul, zero_add,
    pow_one, Nat.cast_ofNat]
  rw [ternary_eq_ofDigits]
  ring

/-- A one prefix selects the right third in the standard Cantor coordinate. -/
theorem ternary_prepend_true (s : ℕ → Bool) : ternary (prepend true s) = (2 + ternary s) / 3 := by
  rw [ternary_eq_ofDigits, Real.ofDigits_eq_sum_add_ofDigits _ 1]
  simp only [Finset.range_one, Finset.sum_singleton, Real.ofDigitsTerm, prepend,
    Bool.cond_true, Nat.cast_ofNat, zero_add, pow_one]
  rw [ternary_eq_ofDigits]
  norm_num
  ring

/-- Prefix parity after adding one bit is its xor with the old prefix parity. -/
theorem parity_prepend (b : Bool) (s : ℕ → Bool) (n : ℕ) :
    parity (prepend b s) (n + 1) = Bool.xor b (parity s n) := by
  induction n with
  | zero => rfl
  | succ n ih =>
    change Bool.xor (parity (prepend b s) (n + 1)) (s (n + 1)) =
      Bool.xor b (Bool.xor (parity s n) (s (n + 1)))
    rw [ih, Bool.xor_assoc]

/-- A zero prefix leaves the remaining reflected digits unchanged. -/
theorem parity_prepend_false (s : ℕ → Bool) :
    parity (prepend false s) = prepend false (parity s) := by
  funext n
  cases n with
  | zero => rfl
  | succ n => simp [parity_prepend, prepend]

/-- A one prefix complements all remaining reflected digits. -/
theorem parity_prepend_true (s : ℕ → Bool) :
    parity (prepend true s) = prepend true (fun n ↦ !(parity s n)) := by
  funext n
  cases n with
  | zero => rfl
  | succ n => simp [parity_prepend, prepend]

/-- The reflected coordinate is a homeomorphism onto the actual ternary Cantor set. -/
def coordinateHomeomorph : (ℕ → Bool) ≃ₜ cantorSet :=
  parityHomeomorph.trans cantorSetHomeomorphNatToBool.symm

/-- The real reflected Cantor coordinate. -/
def coordinate : C((ℕ → Bool), ℝ) :=
  ⟨fun s ↦ coordinateHomeomorph s, continuous_subtypeVal.comp coordinateHomeomorph.continuous⟩

/-- The reflected coordinate is the ternary coordinate of prefix parity. -/
theorem coordinate_eq_ternary (s : ℕ → Bool) : coordinate s = ternary (parity s) := rfl

/-- Reflected Cantor coordinates distinguish binary sequences. -/
theorem injective_coordinate : Function.Injective coordinate := by
  intro s t he
  exact coordinateHomeomorph.injective (Subtype.ext he)

/-- The reflected coordinate ranges over exactly the ternary Cantor set. -/
theorem range_coordinate : range coordinate = cantorSet := by
  apply Subset.antisymm
  · rintro x ⟨s, rfl⟩
    exact (coordinateHomeomorph s).property
  · intro x hx
    obtain ⟨s, hs⟩ := coordinateHomeomorph.surjective ⟨x, hx⟩
    exact ⟨s, congrArg Subtype.val hs⟩

/-- Every reflected coordinate lies between zero and one. -/
theorem coordinate_mem_unitInterval (s : ℕ → Bool) : coordinate s ∈ Icc (0 : ℝ) 1 :=
  cantorSet_subset_unitInterval (coordinateHomeomorph s).property

/-- A left inverse-branch prefix scales the horizontal coordinate by one third. -/
theorem coordinate_prepend_false (s : ℕ → Bool) :
    coordinate (prepend false s) = coordinate s / 3 := by
  rw [coordinate_eq_ternary, parity_prepend_false, ternary_prepend_false, coordinate_eq_ternary]

/-- A right inverse-branch prefix reflects the horizontal coordinate into the right third. -/
theorem coordinate_prepend_true (s : ℕ → Bool) :
    coordinate (prepend true s) = 1 - coordinate s / 3 := by
  rw [coordinate_eq_ternary, parity_prepend_true, ternary_prepend_true, ternary_complement,
    coordinate_eq_ternary]
  ring

end TopologyByExample.MillerCantor

end
end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.MillerCantorCenters
section _Consolidated_012

/-!
# The centers of the lower Cantor arches

The first nonzero branch bit selects one of pairwise disjoint shrinking
horizontal intervals. A uniformly summable series of clopen indicators
defines their centers continuously, including the all-zero sequence. The
reflected Cantor coordinate lies in its selected interval.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.MillerCantor

/-- Prefix a sequence by a specified number of zero bits. -/
def zeroPrefix : ℕ → (ℕ → Bool) → (ℕ → Bool)
  | 0, s => s
  | n + 1, s => prepend false (zeroPrefix n s)

/-- A zero prefix has the specified value at every later coordinate. -/
theorem zeroPrefix_add (n k : ℕ) (s : ℕ → Bool) : zeroPrefix n s (n + k) = s k := by
  induction n with
  | zero => simp [zeroPrefix]
  | succ n ih => simpa [zeroPrefix, prepend, Nat.succ_add] using ih

/-- Every earlier coordinate of a zero prefix vanishes. -/
theorem zeroPrefix_lt {n k : ℕ} (s : ℕ → Bool) (hk : k < n) : zeroPrefix n s k = false := by
  induction n generalizing k with
  | zero => omega
  | succ n ih =>
    cases k with
    | zero => rfl
    | succ k => exact ih (by omega)

/-- Prefixing zero bits rescales the reflected Cantor coordinate. -/
theorem coordinate_zeroPrefix (n : ℕ) (s : ℕ → Bool) :
    coordinate (zeroPrefix n s) = (1 / 3 : ℝ) ^ n * coordinate s := by
  induction n with
  | zero => simp [zeroPrefix]
  | succ n ih =>
    rw [zeroPrefix, coordinate_prepend_false, ih, pow_succ]
    ring

/-- The first true bit occurs at the specified coordinate. -/
def FirstTrue (s : ℕ → Bool) (n : ℕ) : Prop := s n = true ∧ ∀ k < n, s k = false

/-- The first true coordinate, when present, is unique. -/
theorem FirstTrue.unique {s : ℕ → Bool} {n m : ℕ} (hn : FirstTrue s n)
    (hm : FirstTrue s m) : n = m := by
  rcases lt_trichotomy n m with h | h | h
  · have := hm.2 n h
    rw [hn.1] at this
    contradiction
  · exact h
  · have := hn.2 m h
    rw [hm.1] at this
    contradiction

/-- A sequence with a first true bit has its exact zero-prefix decomposition. -/
theorem FirstTrue.decomposition {s : ℕ → Bool} {n : ℕ} (hn : FirstTrue s n) :
    s = zeroPrefix n (prepend true (fun k ↦ s (n + 1 + k))) := by
  funext k
  by_cases hk : k < n
  · rw [zeroPrefix_lt _ hk]
    exact hn.2 k hk
  · obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le (le_of_not_gt hk)
    rw [zeroPrefix_add]
    cases j with
    | zero => simpa [prepend] using hn.1
    | succ j => simp [prepend, Nat.add_comm, Nat.add_left_comm]

/-- Every nonzero binary sequence has a first true bit. -/
theorem exists_firstTrue {s : ℕ → Bool} (hs : s ≠ fun _ ↦ false) : ∃ n, FirstTrue s n := by
  have h : ∃ n, s n = true := by
    by_contra hn
    apply hs
    funext n
    have he : s n ≠ true := fun he ↦ hn ⟨n, he⟩
    exact Bool.eq_false_iff.mpr he
  refine ⟨Nat.find h, Nat.find_spec h, ?_⟩
  intro k hk
  exact Bool.eq_false_iff.mpr (Nat.find_min h hk)

/-- Each finite zero-prefix condition is clopen in binary sequence space. -/
theorem isClopen_zeroPrefix_condition (n : ℕ) :
    IsClopen {s : ℕ → Bool | ∀ k < n, s k = false} := by
  induction n with
  | zero => simpa using (isClopen_univ : IsClopen (univ : Set (ℕ → Bool)))
  | succ n ih =>
    have hc : IsClopen {s : ℕ → Bool | s n = false} :=
      (isClopen_discrete ({false} : Set Bool)).preimage (continuous_apply n)
    convert ih.inter hc using 1
    ext s
    simp only [mem_ofPred_eq, mem_inter_iff]
    exact Nat.forall_lt_succ_right

/-- A specified first-true-bit condition is clopen. -/
theorem isClopen_firstTrue (n : ℕ) : IsClopen {s | FirstTrue s n} :=
  ((isClopen_discrete ({true} : Set Bool)).preimage (continuous_apply n)).inter
    (isClopen_zeroPrefix_condition n)

/-- The center coefficient of the nth shrinking horizontal interval. -/
def centerCoefficient (n : ℕ) : ℝ := (5 / 6) * (1 / 3) ^ n

/-- The lower-arch center, including its zero value at the exceptional sequence. -/
def center (s : ℕ → Bool) : ℝ := by
  classical
  exact ∑' n, if FirstTrue s n then centerCoefficient n else 0

/-- The actual center function is continuous, including at the all-zero sequence. -/
theorem continuous_center : Continuous center := by
  classical
  unfold center
  apply continuous_tsum (u := centerCoefficient)
  · intro n
    apply Continuous.if _ continuous_const continuous_const
    intro s hs
    rw [(isClopen_firstTrue n).frontier_eq] at hs
    exact hs.elim
  · exact (summable_geometric_of_abs_lt_one (by norm_num : |(1 / 3 : ℝ)| < 1)).mul_left (5 / 6)
  · intro n s
    have hn : 0 ≤ centerCoefficient n := by unfold centerCoefficient; positivity
    split_ifs <;> simp [Real.norm_eq_abs, abs_of_nonneg hn, hn]

/-- At a sequence with a first true bit, the center is its prescribed coefficient. -/
theorem center_of_firstTrue {s : ℕ → Bool} {n : ℕ} (hn : FirstTrue s n) :
    center s = centerCoefficient n := by
  classical
  rw [center, tsum_eq_single n]
  · exact ite_eq_left hn
  · intro m hmn
    exact ite_eq_right fun hm ↦ hmn (hm.unique hn)

/-- The exceptional sequence has center zero. -/
theorem center_zero : center (fun _ ↦ false) = 0 := by
  simp [center, FirstTrue]

/-- The exceptional sequence has Cantor coordinate zero. -/
theorem coordinate_zero : coordinate (fun _ ↦ false) = 0 := by
  have he : prepend false (fun _ ↦ false) = (fun _ ↦ false) := by
    funext n
    cases n <;> rfl
  have hc := coordinate_prepend_false (fun _ ↦ false)
  rw [he] at hc
  linarith

/-- The first true bit locates the Cantor coordinate in one shrinking horizontal interval. -/
theorem coordinate_firstTrue_bounds {s : ℕ → Bool} {n : ℕ} (hn : FirstTrue s n) :
    coordinate s ∈ Icc ((2 / 3) * (1 / 3 : ℝ) ^ n) ((1 / 3 : ℝ) ^ n) := by
  have hb := coordinate_mem_unitInterval (fun k ↦ s (n + 1 + k))
  have hp : 0 < (1 / 3 : ℝ) ^ n := by positivity
  have hc := congrArg coordinate hn.decomposition
  rw [coordinate_zeroPrefix, coordinate_prepend_true] at hc
  rw [hc]
  constructor <;> nlinarith [mul_nonneg hp.le hb.1,
    mul_nonneg hp.le (sub_nonneg.mpr hb.2)]

/-- The selected center belongs to the same shrinking horizontal interval. -/
theorem center_firstTrue_bounds {s : ℕ → Bool} {n : ℕ} (hn : FirstTrue s n) :
    center s ∈ Icc ((2 / 3) * (1 / 3 : ℝ) ^ n) ((1 / 3 : ℝ) ^ n) := by
  rw [center_of_firstTrue hn]
  have hp : 0 < (1 / 3 : ℝ) ^ n := by positivity
  dsimp [centerCoefficient]
  constructor <;> linarith

/-- Distinct first-true indices select disjoint horizontal intervals. -/
theorem disjoint_firstTrue_intervals {n m : ℕ} (hnm : n < m) :
    Disjoint (Icc ((2 / 3) * (1 / 3 : ℝ) ^ n) ((1 / 3 : ℝ) ^ n))
      (Icc ((2 / 3) * (1 / 3 : ℝ) ^ m) ((1 / 3 : ℝ) ^ m)) := by
  apply disjoint_left.mpr
  intro x hx hn
  have hp := pow_le_pow_of_le_one (by norm_num : (0 : ℝ) ≤ 1 / 3)
    (by norm_num : (1 / 3 : ℝ) ≤ 1) (show n + 1 ≤ m by omega)
  have hpos : 0 < (1 / 3 : ℝ) ^ n := by positivity
  rw [pow_succ] at hp
  linarith [hx.1, hn.2]

end TopologyByExample.MillerCantor

end
end

end _Consolidated_012
