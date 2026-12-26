/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# Free homogeneous extensions

Let `A` be a set. We build a tree of *points* and *blocks*. Every point lies in exactly one block
in each position `a : A`, and every block has exactly one point in each position. A point is a
finite list of pairs `(c, b)`: the path from the root enters a block in position `c` and leaves it
in position `b`. If `A` is a topological space, then the set of points carries the finest topology
for which the blocks are continuous images of `A`. It is homogeneous, since following the path of a
point from any other starting point gives a homeomorphism. If `A` is a `T₁` space, then every block
is a closed copy of `A`.

Free homogeneous spaces were studied by V. K. Bel'nov (Dokl. Akad. Nauk SSSR 238 (1978), 781–784).

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.FreeHomogeneous

variable {A : Type}

/-- The position in which a path leaves its last block. -/
def tip : List (A × A) → Option A
  | [] => none
  | p :: _ => some p.2

/-- The paths that do not turn back. -/
def Reduced : List (A × A) → Prop
  | [] => True
  | p :: x => p.1 ≠ p.2 ∧ tip x ≠ some p.1 ∧ Reduced x

variable (A) in
/-- The points of the tree. -/
def Point : Type := {x : List (A × A) // Reduced x}

variable (A) in
/-- The blocks of the tree, given by the point nearest to the root and its position. -/
def Block : Type := {β : List (A × A) × A // Reduced β.1 ∧ tip β.1 ≠ some β.2}

/-- The root. -/
def root : Point A := ⟨[], trivial⟩

/-- The point of a block nearest to the root. -/
def Block.base (β : Block A) : Point A := ⟨β.val.1, β.property.1⟩

/-- The position of the point of a block nearest to the root. -/
def Block.entry (β : Block A) : A := β.val.2

open Classical in
/-- The point in a given position of a block. -/
def pt (β : Block A) (a : A) : Point A :=
  if h : a = β.entry then β.base
  else ⟨(β.entry, a) :: β.val.1, Ne.symm h, β.property.2, β.property.1⟩

theorem pt_entry (β : Block A) : pt β β.entry = β.base := dite_eq_left rfl

theorem pt_of_ne {β : Block A} {a : A} (h : a ≠ β.entry) :
    (pt β a).val = (β.entry, a) :: β.val.1 := congrArg Subtype.val (dite_eq_right h)

open Classical in
/-- The block that contains a given point in a given position. -/
def up : Point A → A → Block A
  | ⟨[], h⟩, a => ⟨([], a), h, by simp [tip]⟩
  | ⟨p :: x, h⟩, a =>
    if h' : p.2 = a then ⟨(x, p.1), h.2.2, h.2.1⟩
    else ⟨(p :: x, a), h, fun h'' ↦ h' (Option.some.inj h'')⟩

theorem up_eq {x : Point A} {a : A} (h : tip x.val ≠ some a) :
    up x a = ⟨(x.val, a), x.property, h⟩ := by
  obtain ⟨_ | ⟨p, x⟩, hx⟩ := x
  · rfl
  · exact dite_eq_right fun h' ↦ h (congrArg some h')

/-- A block is determined by any of its points and its position. -/
theorem up_pt (β : Block A) (a : A) : up (pt β a) a = β := by
  by_cases h : a = β.entry
  · subst h
    rw [pt_entry]
    exact up_eq β.property.2
  · have h1 : pt β a = ⟨(β.entry, a) :: β.val.1, Ne.symm h, β.property.2, β.property.1⟩ :=
      dite_eq_right h
    rw [h1]
    exact dite_eq_left rfl

/-- The block that contains `x` in position `a` has `x` in position `a`. -/
theorem pt_up (x : Point A) (a : A) : pt (up x a) a = x := by
  by_cases h : tip x.val = some a
  · obtain ⟨_ | ⟨p, x⟩, hx⟩ := x
    · cases h
    · obtain rfl := Option.some.inj h
      have h1 : up ⟨p :: x, hx⟩ p.2 = ⟨(x, p.1), hx.2.2, hx.2.1⟩ := dite_eq_left rfl
      rw [h1]
      exact Subtype.ext (pt_of_ne (β := ⟨(x, p.1), hx.2.2, hx.2.1⟩) (Ne.symm hx.1))
  · rw [up_eq h]
    exact pt_entry _

/-- Induction along the paths. -/
theorem induction {P : Point A → Prop} (h0 : P root)
    (h1 : ∀ (β : Block A) (a : A), a ≠ β.entry → P β.base → P (pt β a)) (x : Point A) : P x := by
  obtain ⟨x, hx⟩ := x
  induction x with
  | nil => exact h0
  | cons p x ih =>
    have h2 := h1 ⟨(x, p.1), hx.2.2, hx.2.1⟩ p.2 (Ne.symm hx.1) (ih hx.2.2)
    have h3 : pt ⟨(x, p.1), hx.2.2, hx.2.1⟩ p.2 = ⟨p :: x, hx⟩ :=
      Subtype.ext (pt_of_ne (Ne.symm hx.1))
    exact h3 ▸ h2

theorem pt_injective (β : Block A) : Function.Injective (pt β) := by
  intro a b h
  have h' := congrArg Subtype.val h
  by_cases ha : a = β.entry <;> by_cases hb : b = β.entry
  · rw [ha, hb]
  · rw [ha, pt_entry, pt_of_ne hb] at h'
    exact absurd (congrArg List.length h') (Nat.succ_ne_self _).symm
  · rw [hb, pt_entry, pt_of_ne ha] at h'
    exact absurd (congrArg List.length h') (Nat.succ_ne_self _)
  · rw [pt_of_ne ha, pt_of_ne hb] at h'
    exact congrArg Prod.snd (List.cons.inj h').1

/-- Two blocks with two common points are equal. -/
theorem block_eq {β γ : Block A} {a a' c c' : A} (hne : a ≠ a') (h : pt β a = pt γ c)
    (h' : pt β a' = pt γ c') : β = γ := by
  have key {β γ : Block A} {a c : A} (ha : a ≠ β.entry) (hc : c ≠ γ.entry)
      (h : pt β a = pt γ c) : β = γ := by
    have h1 := congrArg Subtype.val h
    rw [pt_of_ne ha, pt_of_ne hc] at h1
    obtain ⟨h2, h3⟩ := List.cons.inj h1
    exact Subtype.ext (Prod.ext h3 (congrArg Prod.fst h2))
  have hcc : c ≠ c' := fun hc ↦ hne (pt_injective β (by rw [h, h', hc]))
  have len (β : Block A) {a : A} (ha : a ≠ β.entry) :
      (pt β a).val.length = β.base.val.length + 1 := by
    rw [pt_of_ne ha]
    rfl
  -- a common point that is the base of only one of the blocks
  have key2 {β γ : Block A} {a a' c c' : A} (ha : a ≠ β.entry) (hc : c = γ.entry) (hcc : c ≠ c')
      (h : pt β a = pt γ c) (h' : pt β a' = pt γ c') : β = γ := by
    have hc' : c' ≠ γ.entry := fun h ↦ hcc (hc.trans h.symm)
    by_cases ha' : a' = β.entry
    · have h1 := len β ha
      have h2 := len γ hc'
      rw [← h', ha', pt_entry, ← pt_entry γ, ← hc, ← h, h1] at h2
      omega
    · exact key ha' hc' h'
  by_cases ha : a = β.entry
  · by_cases hc : c = γ.entry
    · exact key (fun h ↦ hne (ha.trans h.symm)) (fun h ↦ hcc (hc.trans h.symm)) h'
    · exact (key2 hc ha hne h.symm h'.symm).symm
  · by_cases hc : c = γ.entry
    · exact key2 ha hc hcc h h'
    · exact key ha hc h

/-! ### Morphisms -/

/-- A map of points that maps blocks to blocks and preserves positions. -/
def IsMorphism (h : Point A → Point A) : Prop :=
  ∀ β : Block A, ∃ γ : Block A, ∀ a, h (pt β a) = pt γ a

theorem IsMorphism.comp {g h : Point A → Point A} (hg : IsMorphism g) (hh : IsMorphism h) :
    IsMorphism (g ∘ h) := by
  intro β
  obtain ⟨γ, hγ⟩ := hh β
  obtain ⟨δ, hδ⟩ := hg γ
  exact ⟨δ, fun a ↦ (congrArg g (hγ a)).trans (hδ a)⟩

/-- A morphism that fixes the root is the identity. -/
theorem IsMorphism.eq_self {h : Point A → Point A} (hh : IsMorphism h) (h0 : h root = root)
    (x : Point A) : h x = x := by
  induction x using induction with
  | h0 => exact h0
  | h1 β a _ ih =>
    obtain ⟨γ, hγ⟩ := hh β
    have h1 : pt γ β.entry = pt β β.entry := by rw [← hγ, pt_entry, ih]
    have h2 : γ = β := by rw [← up_pt γ β.entry, h1, up_pt]
    rw [hγ, h2]

/-- Follow a path from the starting point `y`. -/
def follow (y : Point A) : List (A × A) → Point A
  | [] => y
  | p :: x => pt (up (follow y x) p.1) p.2

theorem isMorphism_follow (y : Point A) : IsMorphism fun x ↦ follow y x.val := by
  intro β
  refine ⟨up (follow y β.val.1) β.entry, fun a ↦ ?_⟩
  by_cases h : a = β.entry
  · subst h
    change follow y (pt β β.entry).val = _
    rw [pt_entry, pt_up]
    rfl
  · change follow y (pt β a).val = _
    rw [pt_of_ne h]
    rfl

theorem exists_morphism_to_root (y : Point A) :
    ∃ g : Point A → Point A, IsMorphism g ∧ g y = root := by
  induction y using induction with
  | h0 => exact ⟨id, fun β ↦ ⟨β, fun _ ↦ rfl⟩, rfl⟩
  | h1 β a ha ih =>
    obtain ⟨g, hg, h0⟩ := ih
    obtain ⟨γ, hγ⟩ := hg β
    -- the block of the root in position `β.entry`
    have h1 : pt γ β.entry = root := by rw [← hγ, pt_entry, h0]
    refine ⟨_, (isMorphism_follow (pt (up root a) β.entry)).comp hg, ?_⟩
    obtain ⟨δ, hδ⟩ := isMorphism_follow (pt (up root a) β.entry) γ
    change follow _ (g (pt β a)).val = root
    rw [hγ, show follow _ (pt γ a).val = _ from hδ a]
    have h2 : pt δ β.entry = pt (up root a) β.entry := by
      rw [← show follow _ (pt γ β.entry).val = _ from hδ β.entry, h1]
      rfl
    have h3 : δ = up root a := by rw [← up_pt δ β.entry, h2, up_pt]
    rw [h3, pt_up]

theorem IsMorphism.injective {g : Point A → Point A} (hg : IsMorphism g) :
    Function.Injective g := by
  obtain ⟨g', hg', h0⟩ := exists_morphism_to_root (g root)
  have h1 := (hg'.comp hg).eq_self h0
  intro x y hxy
  rw [← h1 x, ← h1 y]
  exact congrArg g' hxy

/-! ### The topology -/

variable [TopologicalSpace A]

instance : TopologicalSpace (Point A) := ⨆ β : Block A, .coinduced (pt β) inferInstance

theorem isOpen_iff {U : Set (Point A)} : IsOpen U ↔ ∀ β, IsOpen (pt β ⁻¹' U) := by
  rw [isOpen_iSup_iff]
  rfl

theorem isClosed_iff {C : Set (Point A)} : IsClosed C ↔ ∀ β, IsClosed (pt β ⁻¹' C) := by
  rw [← isOpen_compl_iff, isOpen_iff]
  exact forall_congr' fun β ↦ by rw [preimage_compl, isOpen_compl_iff]

theorem continuous_iff {Z : Type} [TopologicalSpace Z] {f : Point A → Z} :
    Continuous f ↔ ∀ β, Continuous (f ∘ pt β) := by
  rw [continuous_iSup_dom]
  exact forall_congr' fun β ↦ continuous_coinduced_dom

theorem continuous_pt (β : Block A) : Continuous (pt β) := continuous_iff.mp continuous_id β

theorem IsMorphism.continuous {h : Point A → Point A} (hh : IsMorphism h) : Continuous h := by
  refine continuous_iff.mpr fun β ↦ ?_
  obtain ⟨γ, hγ⟩ := hh β
  exact (continuous_pt γ).congr fun a ↦ (hγ a).symm

instance homogeneousSpace : HomogeneousSpace (Point A) := by
  have h1 (y : Point A) : ∃ h : Point A ≃ₜ Point A, h root = y := by
    obtain ⟨g, hg, h0⟩ := exists_morphism_to_root y
    have hf := isMorphism_follow y
    have h1 (x) : g (follow y x.val) = x := (hg.comp hf).eq_self h0 x
    exact ⟨{ toFun := fun x ↦ follow y x.val
             invFun := g
             left_inv := h1
             right_inv := fun x ↦ hg.injective (h1 _)
             continuous_toFun := hf.continuous
             continuous_invFun := hg.continuous }, rfl⟩
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨g, hg⟩ := h1 x
  obtain ⟨h, hh⟩ := h1 y
  exact ⟨g.symm.trans h, by rw [Homeomorph.trans_apply, g.symm_apply_eq.mpr hg.symm, hh]⟩

theorem isClosedEmbedding_pt [T1Space A] (β : Block A) : IsClosedEmbedding (pt β) := by
  refine .of_continuous_injective_isClosedMap (continuous_pt β) (pt_injective β) fun C hC ↦ ?_
  refine isClosed_iff.mpr fun γ ↦ ?_
  by_cases h : γ = β
  · rwa [h, preimage_image_eq _ (pt_injective β)]
  · refine Set.Subsingleton.isClosed fun a ha a' ha' ↦ ?_
    obtain ⟨c, -, hc⟩ := ha
    obtain ⟨c', -, hc'⟩ := ha'
    by_contra hne
    exact h (block_eq hne hc.symm hc'.symm)

instance [T1Space A] : T1Space (Point A) := by
  refine ⟨fun x ↦ isClosed_iff.mpr fun β ↦ Set.Subsingleton.isClosed fun a ha b hb ↦ ?_⟩
  exact pt_injective β ((show pt β a = x from ha).trans (show pt β b = x from hb).symm)

/-- A block in which a given element of `A` is the position of the root. -/
def rootBlock (a : A) : Block A := up root a

end TopologyByExample.OpenProblems.Resolved.FreeHomogeneous
