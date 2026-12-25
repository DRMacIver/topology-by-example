/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Topology.Homeomorph.Defs
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.LocallyConstant.Basic
public import Mathlib.Topology.Compactness.Compact
import Mathlib.Topology.Separation.Hausdorff

/-!
# Trees of blocks

Let `P` be a compact metric space, let `S` be the Cantor set, let `G` be a group acting on `P` by
homeomorphisms, and let `lay : S × P → P` be a continuous map which is a uniform limit of maps
`(t, p) ↦ θ t • p`, where `θ : S → G` is locally constant.

We define a compact Hausdorff space `Y = D.Tree` with a retraction `root : Y → S × P` onto a copy
of `S × P`, the base. The complement of the base is the disjoint union of clopen copies
`blk a '' Y` of `Y`, the blocks, where `a = (s, g, k)` runs through `S × G × ℕ`, and
`root (blk a y) = (s, g • lay (root y))`. So the block with the address `a` lies over the slice
`{s} × P`, and all but finitely many blocks over a neighbourhood of a compact subset of the slice
are close to it.

A point of `Y` is a function on the finite sequences of addresses; the value at a sequence is the
root of the point in the iterated block given by the sequence, if the point is in this block.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.BlockTree

/-- The Cantor set. -/
abbrev Seq : Type := ℕ → Bool

/-- The data of the construction. -/
structure Dat (P G : Type) [MetricSpace P] [Group G] where
  /-- The action. -/
  act : G →* (P ≃ₜ P)
  /-- The map which attaches the blocks. -/
  lay : Seq × P → P
  continuous_lay : Continuous lay
  near_lay : ∀ ε > 0, ∃ θ : Seq → G, IsLocallyConstant θ ∧
    ∀ t p, dist (act (θ t) p) (lay (t, p)) < ε

variable {P G : Type} [MetricSpace P] [Group G] (D : Dat P G)

/-- The addresses of the blocks. -/
abbrev Adr (G : Type) : Type := Seq × G × ℕ

namespace Dat

/-- The map of the base given by a block. -/
@[expose] def proj (a : Adr G) (x : Seq × P) : Seq × P := (a.1, D.act a.2.1 (D.lay x))

theorem continuous_proj (a : Adr G) : Continuous (D.proj a) :=
  continuous_const.prodMk ((D.act a.2.1).continuous.comp D.continuous_lay)

/-- The functions which are the points of the tree of blocks. -/
@[expose] def pts : Set (List (Adr G) → (Seq × P) ⊕ Unit) :=
  {y | (∃ x, y [] = .inl x) ∧
    (∀ w a x, y (w ++ [a]) = .inl x → y w = .inl (D.proj a x)) ∧
    ∀ w a a', a ≠ a' → y (w ++ [a]) = .inr () ∨ y (w ++ [a']) = .inr ()}

/-- The tree of blocks. -/
@[expose] def Tree : Type := D.pts

instance : TopologicalSpace D.Tree := inferInstanceAs (TopologicalSpace D.pts)

instance : T2Space D.Tree := inferInstanceAs (T2Space D.pts)

private theorem isClosed_pts : IsClosed D.pts := by
  have h1 : IsClosed (range (Sum.inl : Seq × P → (Seq × P) ⊕ Unit)) := isClosed_range_inl
  have h2 : IsClosed (range (Sum.inr : Unit → (Seq × P) ⊕ Unit)) := isClosed_range_inr
  have h3 (z : (Seq × P) ⊕ Unit) : z ∈ range (Sum.inr : Unit → (Seq × P) ⊕ Unit) ↔ z = .inr () :=
    ⟨fun ⟨_, h⟩ ↦ h.symm, fun h ↦ ⟨(), h.symm⟩⟩
  have e : D.pts = (fun y ↦ y []) ⁻¹' range Sum.inl ∩
      ((⋂ (w : List (Adr G)) (a : Adr G), (fun y ↦ y (w ++ [a])) ⁻¹' range Sum.inr ∪
        {y | y w = Sum.map (D.proj a) id (y (w ++ [a]))}) ∩
      ⋂ (w : List (Adr G)) (a : Adr G) (a' : Adr G) (_ : a ≠ a'),
        (fun y ↦ y (w ++ [a])) ⁻¹' range Sum.inr ∪ (fun y ↦ y (w ++ [a'])) ⁻¹' range Sum.inr) := by
    ext y
    simp only [pts, mem_ofPred_eq, mem_inter_iff, mem_iInter, mem_union, mem_preimage, h3]
    refine and_congr ⟨fun ⟨x, h⟩ ↦ ⟨x, h.symm⟩, fun ⟨x, h⟩ ↦ ⟨x, h.symm⟩⟩
      (and_congr (forall_congr' fun w ↦ forall_congr' fun a ↦ ?_) Iff.rfl)
    rcases h : y (w ++ [a]) with x | u
    · simp
    · simp
  rw [e]
  refine (h1.preimage (continuous_apply _)).inter (IsClosed.inter ?_ ?_)
  · refine isClosed_iInter fun w ↦ isClosed_iInter fun a ↦
      (h2.preimage (continuous_apply _)).union (isClosed_eq (continuous_apply _) ?_)
    exact ((D.continuous_proj a).sumMap continuous_id).comp (continuous_apply _)
  · exact isClosed_iInter fun w ↦ isClosed_iInter fun a ↦ isClosed_iInter fun a' ↦
      isClosed_iInter fun _ ↦ (h2.preimage (continuous_apply _)).union
        (h2.preimage (continuous_apply _))

instance [CompactSpace P] : CompactSpace D.Tree :=
  isCompact_iff_compactSpace.1 D.isClosed_pts.isCompact

variable {D}

/-- The value of a point at a finite sequence of addresses. -/
@[expose] def at' (y : D.Tree) (w : List (Adr G)) : (Seq × P) ⊕ Unit := y.val w

theorem continuous_at' (w : List (Adr G)) : Continuous fun y : D.Tree ↦ at' y w :=
  (continuous_apply w).comp continuous_subtypeVal

theorem tree_ext {y y' : D.Tree} (h : ∀ w, at' y w = at' y' w) : y = y' :=
  Subtype.ext (funext h)

/-- The retraction to the base. -/
noncomputable def root (y : D.Tree) : Seq × P := y.property.1.choose

theorem at_nil (y : D.Tree) : at' y [] = .inl (root y) := y.property.1.choose_spec

theorem continuous_root : Continuous (root : D.Tree → Seq × P) := by
  have h : Sum.inl ∘ (root : D.Tree → Seq × P) = fun y ↦ at' y [] :=
    funext fun y ↦ (at_nil y).symm
  refine (IsEmbedding.inl (X := Seq × P) (Y := Unit)).continuous_iff.2 ?_
  rw [h]
  exact continuous_at' []

theorem at_append {y : D.Tree} {w : List (Adr G)} {a : Adr G} {x : Seq × P}
    (h : at' y (w ++ [a]) = .inl x) : at' y w = .inl (D.proj a x) := y.property.2.1 w a x h

theorem at_prefix (y : D.Tree) (w w' : List (Adr G)) (h : at' y w = .inr ()) :
    at' y (w ++ w') = .inr () := by
  induction w' using List.reverseRecOn with
  | nil => simpa using h
  | append_singleton v a ih =>
    rcases h' : at' y (w ++ (v ++ [a])) with x | u
    · rw [← List.append_assoc] at h'
      rw [at_append h'] at ih
      cases ih
    · rfl

variable (D) in
/-- The points of the base. -/
def base (x : Seq × P) : D.Tree :=
  ⟨fun | [] => .inl x | _ :: _ => .inr (), ⟨x, rfl⟩,
    (fun w a z h ↦ by cases w <;> cases h), (fun w a a' _ ↦ .inl (by cases w <;> rfl))⟩

@[simp] theorem at_base_nil (x : Seq × P) : at' (D.base x) [] = .inl x := by
  rfl

@[simp] theorem at_base_cons (x : Seq × P) (a : Adr G) (w : List (Adr G)) :
    at' (D.base x) (a :: w) = .inr () := by
  rfl

@[simp] theorem root_base (x : Seq × P) : root (D.base x) = x :=
  (Sum.inl_injective ((at_nil _).symm.trans (at_base_nil x)))

theorem continuous_base : Continuous D.base := by
  refine Continuous.subtype_mk (continuous_pi fun w ↦ ?_) _
  cases w
  · exact continuous_inl
  · exact continuous_const

open scoped Classical in
/-- The block with address `a`. -/
noncomputable def blk (a : Adr G) (y : D.Tree) : D.Tree :=
  ⟨fun | [] => .inl (D.proj a (root y)) | b :: w => if b = a then at' y w else .inr (),
    ⟨_, rfl⟩, (fun w b x h ↦ by
      cases w with
      | nil =>
        change (if b = a then at' y [] else .inr ()) = _ at h
        by_cases hb : b = a
        · subst hb
          rw [ite_eq_left rfl, at_nil] at h
          rw [Sum.inl_injective h]
        · rw [ite_eq_right hb] at h
          cases h
      | cons c w =>
        change (if c = a then at' y (w ++ [b]) else .inr ()) = _ at h
        change (if c = a then at' y w else .inr ()) = _
        by_cases hc : c = a
        · rw [ite_eq_left hc] at h ⊢
          exact at_append h
        · rw [ite_eq_right hc] at h
          cases h),
    (fun w b b' hbb ↦ by
      cases w with
      | nil =>
        change (if b = a then at' y [] else .inr ()) = _ ∨
          (if b' = a then at' y [] else .inr ()) = _
        by_cases hb : b = a
        · exact .inr (ite_eq_right fun h ↦ hbb (hb.trans h.symm))
        · exact .inl (ite_eq_right hb)
      | cons c w =>
        change (if c = a then at' y (w ++ [b]) else .inr ()) = _ ∨
          (if c = a then at' y (w ++ [b']) else .inr ()) = _
        by_cases hc : c = a
        · rw [ite_eq_left hc, ite_eq_left hc]
          exact y.property.2.2 w b b' hbb
        · exact .inl (ite_eq_right hc))⟩

theorem at_blk_nil (a : Adr G) (y : D.Tree) : at' (blk a y) [] = .inl (D.proj a (root y)) := by
  rfl

open scoped Classical in
theorem at_blk_cons (a b : Adr G) (y : D.Tree) (w : List (Adr G)) :
    at' (blk a y) (b :: w) = if b = a then at' y w else .inr () := by
  rfl

theorem at_blk_self (a : Adr G) (y : D.Tree) (w : List (Adr G)) :
    at' (blk a y) (a :: w) = at' y w := by
  rw [at_blk_cons, ite_eq_left rfl]

theorem at_blk_ne {a b : Adr G} (h : b ≠ a) (y : D.Tree) (w : List (Adr G)) :
    at' (blk a y) (b :: w) = .inr () := by
  rw [at_blk_cons, ite_eq_right h]

@[simp] theorem root_blk (a : Adr G) (y : D.Tree) : root (blk a y) = D.proj a (root y) :=
  (Sum.inl_injective ((at_nil _).symm.trans (at_blk_nil a y)))

theorem continuous_blk (a : Adr G) : Continuous (blk a : D.Tree → D.Tree) := by
  refine Continuous.subtype_mk (continuous_pi fun w ↦ ?_) _
  cases w with
  | nil => exact continuous_inl.comp ((D.continuous_proj a).comp continuous_root)
  | cons b w =>
    by_cases h : b = a
    · simp only [h, ite_true]
      exact continuous_at' w
    · simp only [h, ite_false]
      exact continuous_const

theorem blk_inj {a a' : Adr G} {y y' : D.Tree} (h : blk a y = blk a' y') : a = a' ∧ y = y' := by
  have h1 : a = a' := by
    by_contra hne
    have h2 := at_blk_self a y []
    rw [h, at_blk_ne hne, at_nil] at h2
    cases h2
  subst h1
  exact ⟨rfl, tree_ext fun w ↦ by rw [← at_blk_self a y, h, at_blk_self]⟩

theorem blk_injective (a : Adr G) : Function.Injective (blk a : D.Tree → D.Tree) :=
  fun _ _ h ↦ (blk_inj h).2

theorem base_ne_blk (x : Seq × P) (a : Adr G) (y : D.Tree) : D.base x ≠ blk a y := fun h ↦ by
  have h2 := at_blk_self a y []
  rw [← h, at_base_cons, at_nil] at h2
  cases h2

theorem base_injective : Function.Injective D.base := fun x x' h ↦ by
  rw [← root_base (D := D) x, h, root_base]

private theorem mem_range_blk_of_at {a : Adr G} {y : D.Tree} {x : Seq × P}
    (h : at' y [a] = .inl x) : y ∈ range (blk a) := by
  let y' : D.Tree := ⟨fun w ↦ at' y (a :: w), ⟨x, h⟩, fun w b x h ↦ y.property.2.1 (a :: w) b x h,
    fun w b b' hb ↦ y.property.2.2 (a :: w) b b' hb⟩
  have h1 : root y' = x := Sum.inl_injective ((at_nil y').symm.trans h)
  refine ⟨y', tree_ext fun w ↦ ?_⟩
  cases w with
  | nil => rw [at_blk_nil, h1, at_append (w := []) h]
  | cons b w =>
    by_cases hb : b = a
    · subst hb
      rw [at_blk_self]
      rfl
    · rw [at_blk_ne hb]
      rcases y.property.2.2 [] b a hb with h2 | h2
      · exact (at_prefix y [b] w h2).symm
      · exact absurd (h.symm.trans h2) (by simp)

theorem mem_range_blk_iff {a : Adr G} {y : D.Tree} :
    y ∈ range (blk a) ↔ at' y [a] ∈ range (Sum.inl : Seq × P → (Seq × P) ⊕ Unit) := by
  constructor
  · rintro ⟨z, rfl⟩
    exact ⟨root z, by rw [at_blk_self, at_nil]⟩
  · rintro ⟨x, h⟩
    exact mem_range_blk_of_at h.symm

theorem isClopen_range_blk (a : Adr G) : IsClopen (range (blk a : D.Tree → D.Tree)) := by
  have : range (blk a : D.Tree → D.Tree) = (fun y ↦ at' y [a]) ⁻¹' range Sum.inl :=
    Set.ext fun y ↦ mem_range_blk_iff
  rw [this]
  exact ⟨isClosed_range_inl.preimage (continuous_at' _), isOpen_range_inl.preimage
    (continuous_at' _)⟩

/-- Every point is in the base or in a block. -/
theorem base_or_blk (y : D.Tree) : (∃ x, y = D.base x) ∨ ∃ a z, y = blk a z := by
  by_cases h : ∃ a x, at' y [a] = .inl x
  · obtain ⟨a, x, h⟩ := h
    obtain ⟨z, hz⟩ := mem_range_blk_of_at h
    exact .inr ⟨a, z, hz.symm⟩
  · push Not at h
    refine .inl ⟨root y, tree_ext fun w ↦ ?_⟩
    cases w with
    | nil => rw [at_nil, at_base_nil]
    | cons b w =>
      rw [at_base_cons]
      refine at_prefix y [b] w ?_
      rcases h' : at' y [b] with x | u
      · exact absurd h' (h b x)
      · rfl

/-- A base of neighbourhoods of the points of the base. -/
theorem exists_nhds_base {x : Seq × P} {O : Set D.Tree} (hO : O ∈ 𝓝 (D.base x)) :
    ∃ U ∈ 𝓝 x, ∃ J : Set (Adr G), J.Finite ∧
      ∀ y : D.Tree, root y ∈ U → (∀ a ∈ J, y ∉ range (blk a)) → y ∈ O := by
  obtain ⟨V, hV, hVO⟩ := mem_nhds_subtype _ _ _ |>.1 hO
  rw [nhds_pi, Filter.mem_pi] at hV
  obtain ⟨I, hI, s, hs, hsV⟩ := hV
  refine ⟨Sum.inl ⁻¹' s [], continuous_inl.continuousAt.preimage_mem_nhds (hs []),
    {a | ∃ w, a :: w ∈ I}, ?_, fun y hy hJ ↦ hVO (hsV fun w hw ↦ ?_)⟩
  · refine (hI.image fun w ↦ w.head?).preimage (Option.some_injective _).injOn |>.subset ?_
    rintro a ⟨w, hw⟩
    exact ⟨a :: w, hw, rfl⟩
  · cases w with
    | nil =>
      have := at_nil y
      change at' y [] ∈ _
      rw [this]
      exact hy
    | cons a w =>
      have h1 := hJ a ⟨w, hw⟩
      have h2 : at' y [a] = .inr () := by
        rcases h' : at' y [a] with x | u
        · exact absurd (mem_range_blk_of_at h') h1
        · rfl
      change at' y (a :: w) ∈ _
      rw [show a :: w = [a] ++ w from rfl, at_prefix y [a] w h2]
      exact mem_of_mem_nhds (hs (a :: w))

/-! ### Relabelling -/

/-- Compatible maps of the base and of the addresses. -/
structure Rel (D : Dat P G) where
  /-- The map of the base. -/
  sig : Seq × P → Seq × P
  /-- The map of the addresses. -/
  tau : Adr G → Adr G
  continuous_sig : Continuous sig
  injective_tau : Function.Injective tau
  compat : ∀ a x, sig (D.proj a x) = D.proj (tau a) x

namespace Rel

variable (R : Rel D)

open scoped Classical in
private noncomputable def raw (y : D.Tree) : List (Adr G) → (Seq × P) ⊕ Unit
  | [] => .inl (R.sig (root y))
  | b :: w => if h : ∃ a, R.tau a = b then at' y (h.choose :: w) else .inr ()

private theorem raw_base (x : Seq × P) : R.raw (D.base x) = at' (D.base (R.sig x)) := by
  funext w
  cases w with
  | nil => simp [raw]
  | cons b w =>
    by_cases h : ∃ a, R.tau a = b
    · simp [raw, h]
    · simp [raw, h]

private theorem raw_blk (a : Adr G) (y : D.Tree) : R.raw (blk a y) = at' (blk (R.tau a) y) := by
  funext w
  cases w with
  | nil => rw [at_blk_nil, ← R.compat, ← root_blk]; rfl
  | cons b w =>
    by_cases h : ∃ a, R.tau a = b
    · have h1 := h.choose_spec
      simp only [raw, h, dite_true]
      by_cases hb : b = R.tau a
      · have h2 : h.choose = a := R.injective_tau (h1.trans hb)
        rw [h2, hb, at_blk_self, at_blk_self]
      · rw [at_blk_ne hb, at_blk_ne]
        rintro h2
        exact hb (by rw [← h1, h2])
    · simp only [raw, h, dite_false]
      rw [at_blk_ne]
      rintro rfl
      exact h ⟨a, rfl⟩

private theorem raw_mem (y : D.Tree) : R.raw y ∈ D.pts := by
  rcases base_or_blk y with ⟨x, rfl⟩ | ⟨a, z, rfl⟩
  · rw [raw_base]
    exact (D.base _).property
  · rw [raw_blk]
    exact (blk _ _).property

/-- The map of the tree of blocks given by a relabelling. -/
noncomputable def map (y : D.Tree) : D.Tree := ⟨R.raw y, R.raw_mem y⟩

@[simp] theorem map_base (x : Seq × P) : R.map (D.base x) = D.base (R.sig x) :=
  Subtype.ext (R.raw_base x)

@[simp] theorem map_blk (a : Adr G) (y : D.Tree) : R.map (blk a y) = blk (R.tau a) y :=
  Subtype.ext (R.raw_blk a y)

theorem root_map (y : D.Tree) : root (R.map y) = R.sig (root y) := by
  rcases base_or_blk y with ⟨x, rfl⟩ | ⟨a, z, rfl⟩
  · simp
  · simp [R.compat]

theorem continuous_map : Continuous R.map := by
  refine Continuous.subtype_mk (continuous_pi fun w ↦ ?_) _
  cases w with
  | nil => exact continuous_inl.comp (R.continuous_sig.comp continuous_root)
  | cons b w =>
    by_cases h : ∃ a, R.tau a = b
    · simp only [raw, h, dite_true]
      exact continuous_at' _
    · simp only [raw, h, dite_false]
      exact continuous_const

theorem map_injective (h : Function.Injective R.sig) : Function.Injective R.map := by
  intro y y' hy
  rcases base_or_blk y with ⟨x, rfl⟩ | ⟨a, z, rfl⟩ <;>
    rcases base_or_blk y' with ⟨x', rfl⟩ | ⟨a', z', rfl⟩ <;>
    simp only [map_base, map_blk] at hy
  · rw [h (base_injective hy)]
  · exact absurd hy (base_ne_blk _ _ _)
  · exact absurd hy.symm (base_ne_blk _ _ _)
  · obtain ⟨h1, rfl⟩ := blk_inj hy
    rw [R.injective_tau h1]

theorem base_mem_range {x : Seq × P} : D.base x ∈ range R.map ↔ x ∈ range R.sig := by
  constructor
  · rintro ⟨y, hy⟩
    refine ⟨root y, ?_⟩
    rw [← root_map, hy, root_base]
  · rintro ⟨x, rfl⟩
    exact ⟨D.base x, R.map_base x⟩

theorem blk_mem_range {a : Adr G} {z : D.Tree} : blk a z ∈ range R.map ↔ a ∈ range R.tau := by
  constructor
  · rintro ⟨y, hy⟩
    rcases base_or_blk y with ⟨x, rfl⟩ | ⟨b, z', rfl⟩
    · rw [map_base] at hy
      exact absurd hy (base_ne_blk _ _ _)
    · rw [map_blk] at hy
      exact ⟨b, (blk_inj hy).1⟩
  · rintro ⟨b, rfl⟩
    exact ⟨blk b z, R.map_blk b z⟩

/-- Two relabellings which are inverse to each other give a homeomorphism. -/
noncomputable def homeo (R R' : Rel D) (h1 : ∀ x, R'.sig (R.sig x) = x)
    (h2 : ∀ x, R.sig (R'.sig x) = x) (h3 : ∀ a, R'.tau (R.tau a) = a)
    (h4 : ∀ a, R.tau (R'.tau a) = a) : D.Tree ≃ₜ D.Tree where
  toFun := R.map
  invFun := R'.map
  left_inv y := by
    rcases base_or_blk y with ⟨x, rfl⟩ | ⟨a, z, rfl⟩
    · simp [h1]
    · simp [h3]
  right_inv y := by
    rcases base_or_blk y with ⟨x, rfl⟩ | ⟨a, z, rfl⟩
    · simp [h2]
    · simp [h4]
  continuous_toFun := R.continuous_map
  continuous_invFun := R'.continuous_map

theorem homeo_apply (R R' : Rel D) (h1 : ∀ x, R'.sig (R.sig x) = x)
    (h2 : ∀ x, R.sig (R'.sig x) = x) (h3 : ∀ a, R'.tau (R.tau a) = a)
    (h4 : ∀ a, R.tau (R'.tau a) = a) (y : D.Tree) : homeo R R' h1 h2 h3 h4 y = R.map y := by
  rfl

theorem homeo_symm_apply (R R' : Rel D) (h1 : ∀ x, R'.sig (R.sig x) = x)
    (h2 : ∀ x, R.sig (R'.sig x) = x) (h3 : ∀ a, R'.tau (R.tau a) = a)
    (h4 : ∀ a, R.tau (R'.tau a) = a) (y : D.Tree) :
    (homeo R R' h1 h2 h3 h4).symm y = R'.map y := by
  rfl

end Rel

/-! ### Agreement to a finite depth -/

/-- Two points agree to depth `n` if they have the same values at all sequences of length at
most `n`. -/
@[expose] def Agree (n : ℕ) (y y' : D.Tree) : Prop := ∀ w, w.length ≤ n → at' y w = at' y' w

theorem agree_zero {y y' : D.Tree} (h : root y = root y') : Agree 0 y y' := fun w hw ↦ by
  obtain rfl := List.length_eq_zero_iff.1 (Nat.le_zero.1 hw)
  rw [at_nil, at_nil, h]

theorem Agree.blk {n : ℕ} {y y' : D.Tree} (h : Agree n y y') (a : Adr G) :
    Agree (n + 1) (blk a y) (Dat.blk a y') := fun w hw ↦ by
  cases w with
  | nil =>
    have h1 := h [] (Nat.zero_le _)
    rw [at_nil, at_nil] at h1
    rw [at_blk_nil, at_blk_nil, Sum.inl_injective h1]
  | cons b w =>
    by_cases hb : b = a
    · subst hb
      rw [at_blk_self, at_blk_self]
      exact h w (Nat.succ_le_succ_iff.1 hw)
    · rw [at_blk_ne hb, at_blk_ne hb]

theorem Agree.map {n : ℕ} {y y' : D.Tree} (h : Agree n y y') (R : Rel D) :
    Agree n (R.map y) (R.map y') := fun w hw ↦ by
  change R.raw y w = R.raw y' w
  cases w with
  | nil =>
    have h1 := h [] (Nat.zero_le _)
    rw [at_nil, at_nil] at h1
    simp only [Rel.raw, Sum.inl_injective h1]
  | cons b w =>
    by_cases hb : ∃ a, R.tau a = b
    · simp only [Rel.raw, hb, dite_true]
      exact h _ hw
    · simp only [Rel.raw, hb, dite_false]

theorem eq_of_agree {y y' : D.Tree} (h : ∀ n, Agree n y y') : y = y' :=
  tree_ext fun w ↦ h w.length w le_rfl

end Dat

end TopologyByExample.OpenProblems.Resolved.BlockTree
