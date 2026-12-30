/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Layout

/-!
# Choosing the traversals of all basis sets

The inductive step agrees at the centre for all choices of the outer cut.
Both arms use the same sequence of tiles up to a finite initial part.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

variable {X Y : Type} {T : Layout X} {P : Ports Y T.leaf}

/-- A choice of all connectors and the routes through single leaves. -/
structure Supply (T : Layout X) (P : Ports Y T.leaf) where
  /-- Available connectors. -/
  links : P.Links
  /-- Routes through a single centre. -/
  seed : ∀ i : T.leaf, P.Tile false {i.val}
  /-- The centre occurs at the middle parameter. -/
  middle : ∀ i, (seed i).path.run (1 / 2) = P.centre i

namespace Supply

variable (D : Supply T P)

/-- The leaf case of the construction. -/
def atLeaf (x : X) (h : x ∈ T.leaf) (k : ℕ) : P.Tile false (T.K x k) :=
  (T.single x h k).symm ▸ D.seed ⟨x, h⟩

theorem atLeaf_path (x : X) (h : x ∈ T.leaf) (k : ℕ) :
    (D.atLeaf x h k).path = (D.seed ⟨x, h⟩).path := by
  have aux {S U : Set X} (e : S = U) (t : P.Tile false S) :
      (show P.Tile false U from e ▸ t).path = t.path := by subst U; rfl
  exact aux (T.single x h k).symm _

open Classical in
/-- Use only the routes chosen at earlier points. -/
def layer (x : X) (r : T.Earlier P x) : T.Tiles P x :=
  fun k ↦ if h : x ∈ T.leaf then D.atLeaf x h k else (Layout.arms h r k).tile D.links

/-- The routes through all basis sets. -/
def tiles : ∀ x, T.Tiles P x :=
  T.wf.fix D.layer

theorem tiles_eq (x : X) : D.tiles x = D.layer x (fun y _ ↦ D.tiles y) := by
  unfold tiles
  rw [WellFounded.fix_eq]

theorem tiles_leaf {x : X} (h : x ∈ T.leaf) (k : ℕ) :
    (D.tiles x k).path = (D.seed ⟨x, h⟩).path := by
  rw [D.tiles_eq x, layer, dite_eq_left h, D.atLeaf_path]

/-- The earlier routes used at a nonisolated point. -/
abbrev older (x : X) : T.Earlier P x := fun y _ ↦ D.tiles y

theorem tiles_branch {x : X} (h : x ∉ T.leaf) (k : ℕ) :
    D.tiles x k = (Layout.arms h (D.older x) k).tile D.links := by
  rw [D.tiles_eq x, layer, dite_eq_right h]

theorem centre (x : X) (k : ℕ) : (D.tiles x k).path.run (1 / 2) = P.centre x := by
  by_cases h : x ∈ T.leaf
  · rw [D.tiles_leaf h, D.middle]
  rw [D.tiles_branch h, Ports.Pair.middle]

/-- The filter required at each centre. -/
def atCentre (x : X) : Filter Y := map (D.tiles x 0).path.run (𝓝 (1 / 2))

theorem arm_filter {x : X} (h : x ∉ T.leaf) (k : ℕ) (b : Bool) :
    ((Layout.arm h (D.older x) k b).path D.links).toLast =
      ((Layout.arm h (D.older x) 0 b).path D.links).toLast := by
  refine Ports.Arm.shift _ _ _ (Layout.offset b 0) (Layout.offset b k) fun n ↦ ?_
  simp only [Layout.arm, Layout.slot_same b k 0]

theorem centre_filter (x : X) (k : ℕ) :
    map (D.tiles x k).path.run (𝓝 (1 / 2)) = D.atCentre x := by
  unfold atCentre
  by_cases h : x ∈ T.leaf
  · rw [D.tiles_leaf h, D.tiles_leaf h]
  rw [D.tiles_branch h, D.tiles_branch h, Ports.Pair.middle_filter, Ports.Pair.middle_filter]
  exact congrArg₂ (· ⊔ ·) (D.arm_filter h k false) (D.arm_filter h k true)

/-- A prescription that works away from the new centres and at the new centres. -/
structure Fits (G : Y → Filter Y) : Prop extends Ports.Compatible D.links G where
  /-- Seed routes away from the middle. -/
  leaf : ∀ i t, t ∈ Ioo (0 : ℝ) 1 → t ≠ 1 / 2 →
    map (D.seed i).path.run (𝓝 t) = G ((D.seed i).path.run t)
  /-- Neighbourhoods at the centres. -/
  centre : ∀ x, D.atCentre x = G (P.centre x)

theorem follows {G : Y → Filter Y} (H : D.Fits G) (x : X) (k : ℕ) :
    (D.tiles x k).path.Follows G := by
  induction x using T.wf.induction generalizing k with
  | h x ih =>
    by_cases h : x ∈ T.leaf
    · intro t ht
      by_cases he : t = 1 / 2
      · rw [he, D.centre, D.centre_filter, H.centre]
      rw [D.tiles_leaf h]
      exact H.leaf ⟨x, h⟩ t ht he
    rw [D.tiles_branch h]
    refine Ports.Pair.follows _ _ H.toCompatible (fun n ↦ ?_) (fun n ↦ ?_) ?_
    · exact ih _ (T.earlier x h (Layout.slot false k n)) _
    · exact (ih _ (T.earlier x h (Layout.slot true k n)) _).back
    rw [← D.tiles_branch h, D.centre_filter, H.centre]

end Supply

end TopologyByExample.HalfLineBridges
