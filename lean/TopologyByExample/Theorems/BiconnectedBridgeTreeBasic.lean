/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BiconnectedBridge
public import TopologyByExample.Theorems.BiconnectedObstructions
import Mathlib.Tactic.TypeStar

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

namespace TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions

open TopologyByExample

private theorem finite_of_forall_isClosed_aux {X : Type*} [TopologicalSpace X]
    [CountablyCompactSpace X] {s : Set X} (h : ∀ t ⊆ s, IsClosed t) : s.Finite := by
  by_contra hinf
  obtain ⟨a, -, ha⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ s) hinf
  have hc : IsClosed (s \ {a}) := h _ sdiff_subset
  obtain ⟨y, ⟨hy, hys⟩, hya⟩ := accPt_iff_nhds.1 ha _ (hc.isOpen_compl.mem_nhds fun h' ↦ h'.2 rfl)
  exact hy ⟨hys, hya⟩

private theorem not_separableSpace_of_pairwiseDisjoint_open_aux {X ι : Type*} [TopologicalSpace X]
    (hι : ¬Countable ι) (U : ι → Set X) (hopen : ∀ i, IsOpen (U i))
    (hne : ∀ i, (U i).Nonempty) (hdisj : ∀ i j, i ≠ j → Disjoint (U i) (U j)) :
    ¬SeparableSpace X := by
  intro _
  obtain ⟨D, hDcount, hDdense⟩ := exists_countable_dense X
  have hmem : ∀ i, ∃ x ∈ D, x ∈ U i := fun i ↦ by
    obtain ⟨x, hxU, hxD⟩ := hDdense.inter_open_nonempty (U i) (hopen i) (hne i)
    exact ⟨x, hxD, hxU⟩
  choose f hfD hfU using hmem
  have hinj : Function.Injective f := by
    intro i j hij
    by_contra hneij
    exact disjoint_left.1 (hdisj i j hneij) (hfU i) (hij ▸ hfU j)
  have hcount : Countable ι := by
    have : Countable D := hDcount.to_subtype
    exact Function.Injective.countable (f := fun i ↦ (⟨f i, hfD i⟩ : D)) fun i j h ↦
      hinj (congrArg Subtype.val h)
  exact hι hcount

/-- `BiconnectedBridgeTree B` is never countably compact: every subset of the global apexes is
closed. -/
theorem biconnectedBridgeTree_not_countablyCompactSpace {B : Type*} [TopologicalSpace B] :
    ¬CountablyCompactSpace (BiconnectedBridgeTree B) := by
  intro _
  have hfin : (range (BiconnectedBridgeTree.apex (B := B))).Finite := by
    refine finite_of_forall_isClosed_aux fun T hT ↦ ?_
    have hTeq : T = BiconnectedBridgeTree.apex '' (BiconnectedBridgeTree.apex ⁻¹' T) :=
      (image_preimage_eq_iff.2 hT).symm
    rw [hTeq]
    exact BiconnectedBridgeTree.isClosed_apex_image _
  exact Set.infinite_range_of_injective BiconnectedBridgeTree.apex_injective hfin

/-- The root base point (if any) of a node in `BiconnectedBridgeTree B`. -/
private def bridgeRoot {B : Type*} : BiconnectedBridgeTree B → Option B
  | .apex _ => none
  | .base b => some b
  | .child w _ => bridgeRoot w

/-- A concrete ordinary point of `BiconnectedBridge.Space`. -/
private def witnessBridgeOrd : BiconnectedBridge.Ord :=
  ⟨BiconnectedBridge.slice 0 BiconnectedBridge.p,
    fun h ↦ BiconnectedBridge.neg_notMem_row 0
      (h ▸ (BiconnectedBridge.range_slice 0 ▸ mem_range_self BiconnectedBridge.p)),
    fun _ h ↦ BiconnectedBridge.p_ne_q (congrArg (fun x : BiconnectedBridge.Space ↦ x.val.1) h)⟩

/-- `BiconnectedBridgeTree B` is not separable whenever `B` is uncountable: the strict descendant
subtrees of distinct base points form pairwise disjoint nonempty open sets. -/
theorem biconnectedBridgeTree_not_separableSpace_of_uncountable {B : Type*} [TopologicalSpace B]
    (hB : ¬Countable B) : ¬SeparableSpace (BiconnectedBridgeTree B) := by
  let U (b : B) : Set (BiconnectedBridgeTree B) :=
    { x | bridgeRoot x = some b ∧ x ≠ .base b }
  refine not_separableSpace_of_pairwiseDisjoint_open_aux hB U (fun b ↦ ?_) (fun b ↦ ?_) ?_
  · rw [BiconnectedBridgeTree.isOpen_iff]
    refine ⟨?_, fun w ↦ ?_⟩
    · have hpre : BiconnectedBridgeTree.base ⁻¹' U b = ∅ := by
        ext c
        simp [U, bridgeRoot]
      rw [hpre]
      exact isOpen_empty
    · by_cases hw : bridgeRoot w = some b
      · rw [← isClosed_compl_iff]
        refine BiconnectedBridge.isClosed_of_subset_ports fun x hx ↦ ?_
        rw [mem_compl_iff, BiconnectedBridgeTree.mem_copy_preimage] at hx
        rcases BiconnectedBridgeTree.bridge_cases x with rfl | ⟨n, rfl⟩ | ⟨p, rfl⟩
        · exact Or.inl rfl
        · exact Or.inr (mem_range_self n)
        · exfalso
          exact hx (Or.inr (Or.inr ⟨p, rfl, hw, fun h ↦ by cases h⟩))
      · have hpre : BiconnectedBridgeTree.copy w ⁻¹' U b = ∅ := by
          ext x
          rw [BiconnectedBridgeTree.mem_copy_preimage, mem_empty_iff_false, iff_false]
          rintro (⟨_, hwU⟩ | ⟨n, _, hnU⟩ | ⟨p, _, hpU⟩)
          · exact hw hwU.1
          · cases hnU.1
          · exact hw hpU.1
        rw [hpre]
        exact isOpen_empty
  · exact ⟨.child (.base b) witnessBridgeOrd, rfl, fun h ↦ by cases h⟩
  · intro b₁ b₂ hne
    rw [disjoint_left]
    rintro x ⟨h1, _⟩ ⟨h2, _⟩
    exact hne (Option.some.inj (h1.symm.trans h2))

end TopologyByExample.OpenProblems.Solutions.Sweep30BConstructions
