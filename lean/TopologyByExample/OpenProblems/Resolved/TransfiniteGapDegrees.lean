/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TransfiniteGapPrisms
import Mathlib.Tactic

/-!
# Reading homogeneous cochains and their coboundaries

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Resolved.GapProduct

open Set Filter Topology TopologicalSpace
open scoped unitInterval

variable {X Y : Type}

/-- Keep the tuples of one specified length. -/
def part (n : ℕ) (a : Raw X) (l : List X) : F := if l.length = n then a l else 0

private theorem diff_part (n : ℕ) (a : Raw X) : diff (part n a) = part (n+1) (diff a) := by
  funext l
  cases l with
  | nil => simp [diff,part]
  | cons x l =>
    have aux (k : ℕ) (b : Raw X) :
        diff (fun w ↦ if w.length + k = n then b w else 0) l =
          if l.length + k = n + 1 then diff b l else 0 := by
      induction l generalizing k b with
      | nil => simp [diff]
      | cons y l ih =>
        rw [diff,diff]
        simp only [List.length_cons,Nat.add_right_comm l.length 1 k]
        rw [show (fun w : List X ↦ if w.length + 1 + k = n then b (y :: w) else 0) =
          (fun w ↦ if w.length + (k+1) = n then b (y :: w) else 0) by
            funext w; rw [Nat.add_right_comm,Nat.add_assoc]]
        rw [ih (k+1) (fun w ↦ b (y :: w))]
        simp only [← Nat.add_assoc,Nat.add_right_cancel_iff]
        split_ifs <;> rfl
    rw [diff]
    unfold part
    simp only [List.length_cons]
    rw [aux 1 (fun w ↦ a (x :: w)),diff]
    simp only [Nat.add_right_cancel_iff]
    split <;> simp

private theorem diff_zero (l : List X) : diff (fun _ ↦ 0) l = 0 := by
  have h : diff (0 : Raw X) = 0 := by simpa using diff_sub (0 : Raw X) 0
  exact congrFun h l

variable [TopologicalSpace X] [TopologicalSpace Y]

/-- Homogeneous projection indexed by tuple length. -/
def N (n : ℕ) : Q X →+ Q X :=
  descend (part n) (fun a b ↦ by funext l; simp [part]; split <;> simp)
    fun _ ha p ↦ (ha p).mono fun _ h l hl ↦ by simp [part,h _ hl]

/-- Coboundaries increase length by one. -/
theorem DN (n : ℕ) (a : Q X) : D (N n a) = N (n + 1) (D a) := by
  obtain ⟨a,rfl⟩ := rep a
  exact congrArg germ (diff_part n a)

/-- Pullback commutes with homogeneous projection. -/
theorem PN {f : X → Y} (hf : Continuous f) (n : ℕ) (a : Q Y) :
    P hf (N n a) = N n (P hf a) := by
  obtain ⟨a,rfl⟩ := rep a
  exact congrArg germ (show back f (part n a) = part n (back f a) from
    funext fun l ↦ by simp [back,part])

/-- Reading the values at one degree suffices for projected equality. -/
theorem part_eq {n : ℕ} {a b : Raw X}
    (h : ∀ l : List X, l.length = n → a l = b l) : N n (germ a) = N n (germ b) := by
  apply congrArg germ (show part n a = part n b from ?_)
  funext l
  by_cases e : l.length = n <;> simp [part,e,h]

/-- Raw cochain supported in degree zero. -/
def vtx (k : X → F) : Raw X
  | [x] => k x
  | _ => 0

/-- Raw cochain supported in degree one. -/
def edge (l : One X) : Raw X
  | [x,y] => l x y
  | _ => 0

/-- Raw cochain supported in degree two. -/
def tri (a : Two X) : Raw X
  | [x,y,z] => a x y z
  | _ => 0

/-- Raw cochain supported in degree three. -/
def tet (a : Three X) : Raw X
  | [x,y,z,t] => a x y z t
  | _ => 0

/-- A vertex function. -/
def q₀ (k : X → F) := germ (vtx k)

/-- An edge cochain. -/
def q₁ (l : One X) := germ (edge l)

/-- A triangle cochain. -/
def q₂ (a : Two X) := germ (tri a)

/-- A tetrahedral cochain. -/
def q₃ (a : Three X) := germ (tet a)

/-- Retrieve a vertex function. -/
theorem grab₀ (a : Q X) : ∃ k, q₀ k = N 1 a := by
  obtain ⟨a,rfl⟩ := rep a
  refine ⟨fun x ↦ a [x],congrArg germ (show _ = part 1 a from ?_)⟩
  funext l
  match l with
  | [] | [_] | _ :: _ :: _ => simp [vtx,part]

/-- Retrieve an edge cochain. -/
theorem grab₁ (a : Q X) : ∃ l, q₁ l = N 2 a := by
  obtain ⟨a,rfl⟩ := rep a
  refine ⟨fun x y ↦ a [x,y],congrArg germ (show _ = part 2 a from ?_)⟩
  funext l
  match l with
  | [] | [_] | [_,_] | _ :: _ :: _ :: _ => simp [edge,part]

/-- Retrieve a triangle cochain. -/
theorem grab₂ (a : Q X) : ∃ b, q₂ b = N 3 a := by
  obtain ⟨a,rfl⟩ := rep a
  refine ⟨fun x y z ↦ a [x,y,z],congrArg germ (show _ = part 3 a from ?_)⟩
  funext l
  match l with
  | [] | [_] | [_,_] | [_,_,_] | _ :: _ :: _ :: _ :: _ => simp [tri,part]

/-- Vertex coboundary. -/
theorem D₀ (k : X → F) : D (q₀ k) = q₁ (d₀ k) := by
  refine congrArg germ (show diff (vtx k) = edge (d₀ k) from ?_)
  funext l
  match l with
  | [] | [_] | [_,_] => simp [diff,edge,vtx,d₀]
  | x :: y :: z :: l =>
    simp [edge,vtx,diff,diff_zero]

/-- A vertex function vanishes as a germ precisely when it is zero. -/
theorem q₀_zero {k : X → F} : q₀ k = 0 ↔ ∀ x, k x = 0 := by
  constructor
  · intro h x
    obtain ⟨U,hu,he⟩ := (germ_zero.mp h x).exists_mem_of_smallSets
    exact he [x] (by simp [Inside,mem_of_mem_nhds hu])
  · intro h
    apply germ_zero.mpr
    intro p
    filter_upwards with U l _
    match l with
    | [] | [_] | _ :: _ :: _ => simp [vtx,h]

/-- Edge coboundary. -/
theorem D₁ (l : One X) : D (q₁ l) = q₂ (d₁ l) := by
  refine congrArg germ (show diff (edge l) = tri (d₁ l) from ?_)
  funext w
  match w with
  | [_,_,_] => simp [diff,tri,edge,d₁]; abel
  | [] | [_] | [_,_] | _ :: _ :: _ :: _ :: _ => simp [diff,tri,edge,diff_zero]

/-- Triangle coboundary. -/
theorem D₂ (a : Two X) : D (q₂ a) = q₃ (d₂ a) := by
  refine congrArg germ (show diff (tri a) = tet (d₂ a) from ?_)
  funext w
  match w with
  | [_,_,_,_] => simp [diff,tet,tri,d₂]; abel
  | [] | [_] | [_,_] | [_,_,_] | _ :: _ :: _ :: _ :: _ :: _ => simp [diff,tet,tri,diff_zero]

/-- Four-cell equation for a tetrahedral primitive. -/
theorem D₃eq {a b : Three X} (h : ∀ p : X, ∀ᶠ U in (𝓝 p).smallSets, ∀ x ∈ U, ∀ y ∈ U,
    ∀ z ∈ U, ∀ t ∈ U, ∀ u ∈ U, d₃ a x y z t u = d₃ b x y z t u) :
    D (q₃ a) = D (q₃ b) := by
  apply agree.mpr
  intro p
  filter_upwards [h p] with U hu w hw
  match w with
  | [x,y,z,t,u] =>
    have e := hu x (hw x (by simp)) y (hw y (by simp)) z (hw z (by simp))
      t (hw t (by simp)) u (hw u (by simp))
    unfold d₃ at e
    simp [diff,tet]
    grind only
  | [] | [_] | [_,_] | [_,_,_] | [_,_,_,_] | _ :: _ :: _ :: _ :: _ :: _ :: _ =>
    simp [diff,tet,diff_zero]

/-- Projecting a homogeneous edge cochain. -/
@[simp] theorem N₁ (l : One X) : N 2 (q₁ l) = q₁ l := by
  refine congrArg germ (show part 2 (edge l) = edge l from ?_)
  funext w
  match w with
  | [] | [_] | [_,_] | _ :: _ :: _ :: _ => simp [part,edge]

/-- Projecting a homogeneous triangle cochain. -/
@[simp] theorem N₂ (a : Two X) : N 3 (q₂ a) = q₂ a := by
  refine congrArg germ (show part 3 (tri a) = tri a from ?_)
  funext w
  match w with
  | [] | [_] | [_,_] | [_,_,_] | _ :: _ :: _ :: _ :: _ => simp [part,tri]

/-- Subtraction of triangle cochains. -/
theorem sub₂ (a b : Two X) : q₂ (a - b) = q₂ a - q₂ b := by
  unfold q₂
  rw [← map_sub]
  apply congrArg germ
  funext w
  match w with
  | [] | [_] | [_,_] | [_,_,_] | _ :: _ :: _ :: _ :: _ => simp [tri]

/-- Subtraction of tetrahedral cochains. -/
theorem sub₃ (a b : Three X) : q₃ (a - b) = q₃ a - q₃ b := by
  unfold q₃
  rw [← map_sub]
  apply congrArg germ
  funext w
  match w with
  | [] | [_] | [_,_] | [_,_,_] | [_,_,_,_] | _ :: _ :: _ :: _ :: _ :: _ => simp [tet]

/-- Equality of triangle cochains implies equality on small triangles. -/
theorem local₂ {a b : Two X} (h : q₂ a = q₂ b) (p : X) :
    ∀ᶠ U in (𝓝 p).smallSets, ∀ x ∈ U, ∀ y ∈ U, ∀ z ∈ U, a x y z = b x y z := by
  filter_upwards [agree.mp h p] with U hu x hx y hy z hz
  exact hu [x,y,z] (by simp [Inside,hx,hy,hz])

/-- Local vanishing on edges. -/
theorem local₁ {l : One X} (h : q₁ l = 0) (p : X) :
    ∀ᶠ U in (𝓝 p).smallSets, ∀ x ∈ U, ∀ y ∈ U, l x y = 0 := by
  filter_upwards [germ_zero.mp h p] with U hu x hx y hy
  exact hu [x,y] (by simp [Inside,hx,hy])

/-- Closure on a small patch. -/
theorem localClosed {a : Two X} (h : D (q₂ a) = 0) (p : X) :
    ∀ᶠ U in (𝓝 p).smallSets, ClosedOn a U := by
  rw [D₂] at h
  filter_upwards [germ_zero.mp h p] with U hu x hx y hy z hz t ht
  exact hu [x,y,z,t] (by simp [Inside,hx,hy,hz,ht])

/-- Pullback in degree zero. -/
theorem P₀ {f : X → Y} (hf : Continuous f) (k : Y → F) :
    P hf (q₀ k) = q₀ (k ∘ f) := by
  refine congrArg germ (show back f (vtx k) = vtx (k ∘ f) from ?_)
  funext w
  match w with | [] | [_] | _ :: _ :: _ => rfl

/-- Pullback in degree one. -/
theorem P₁ {f : X → Y} (hf : Continuous f) (l : One Y) :
    P hf (q₁ l) = q₁ (fun x y ↦ l (f x) (f y)) := by
  unfold q₁
  rw [P_germ]
  apply congrArg germ
  funext w
  match w with | [] | [_] | [_,_] | _ :: _ :: _ :: _ => rfl

/-- Pullback in degree two. -/
theorem P₂ {f : X → Y} (hf : Continuous f) (a : Two Y) :
    P hf (q₂ a) = q₂ (fun x y z ↦ a (f x) (f y) (f z)) := by
  unfold q₂
  rw [P_germ]
  apply congrArg germ
  funext w
  match w with | [] | [_] | [_,_] | [_,_,_] | _ :: _ :: _ :: _ :: _ => rfl

/-- Pullback in degree three. -/
theorem P₃ {f : X → Y} (hf : Continuous f) (a : Three Y) :
    P hf (q₃ a) = q₃ (fun x y z t ↦ a (f x) (f y) (f z) (f t)) := by
  unfold q₃
  rw [P_germ]
  apply congrArg germ
  funext w
  match w with
  | [] | [_] | [_,_] | [_,_,_] | [_,_,_,_] | _ :: _ :: _ :: _ :: _ :: _ => rfl

end TopologyByExample.OpenProblems.Resolved.GapProduct
