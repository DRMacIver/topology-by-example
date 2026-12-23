/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Separation
public import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# The ultrafilter form of the Arens square

`ArensBridge.Space` is a countable Hausdorff space whose points off a closed discrete set are
isolated. It has two corners `left` and `right`. They have disjoint closed neighbourhoods, but
every continuous real-valued function takes the same value at both. The space is totally
disconnected and has no nontrivial convergent sequence.

We also define the fence with five points, a finite space such that two points of a space have
disjoint closed neighbourhoods if and only if a continuous map to the fence sends them to its ends.

## Main definitions

* `TopologyByExample.Fence5`: the fence with five points.
* `TopologyByExample.ArensBridge.Space`: the space.

## Main results

* `TopologyByExample.ArensBridge.exists_fence_corners`: continuous maps to the fence take arbitrary
  values at the two corners.
* `TopologyByExample.ArensBridge.exists_fence`: they separate any two points.
* `TopologyByExample.ArensBridge.apply_left_eq_apply_right`: continuous real-valued functions agree
  at the corners.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-! ### The fence -/

/-- The fence with the five points `0, 1, 2, 3, 4`. The points `0`, `2` and `4` are isolated, and
the least neighbourhoods of `1` and `3` are `{0, 1, 2}` and `{2, 3, 4}`. -/
def Fence5 : Type := Fin 5

namespace Fence5

instance : DecidableEq Fence5 := inferInstanceAs (DecidableEq (Fin 5))
instance : Fintype Fence5 := inferInstanceAs (Fintype (Fin 5))

/-- The point of the fence with a given number. -/
def pt (k : Fin 5) : Fence5 := k

/-- Membership in the least neighbourhood: `Near k l` if every neighbourhood of `k` contains
`l`. -/
def Near (k l : Fence5) : Prop := k = l ∨ (k = pt 1 ∧ (l = pt 0 ∨ l = pt 2)) ∨
  (k = pt 3 ∧ (l = pt 2 ∨ l = pt 4))

instance : DecidableRel Near := fun _ _ ↦ inferInstanceAs (Decidable (_ ∨ _))

theorem near_refl (k : Fence5) : Near k k := Or.inl rfl

theorem near_trans : ∀ {k l m : Fence5}, Near k l → Near l m → Near k m := by decide

instance : TopologicalSpace Fence5 where
  IsOpen s := ∀ k ∈ s, ∀ l, Near k l → l ∈ s
  isOpen_univ _ _ _ _ := mem_univ _
  isOpen_inter _ _ h h' k hk l hl := ⟨h k hk.1 l hl, h' k hk.2 l hl⟩
  isOpen_sUnion S h k hk l hl := by
    obtain ⟨s, hs, hks⟩ := mem_sUnion.mp hk
    exact mem_sUnion.mpr ⟨s, hs, h s hs k hks l hl⟩

theorem isOpen_near (k : Fence5) : IsOpen {l | Near k l} := fun _ h _ h' ↦ near_trans h h'

variable {X : Type*} [TopologicalSpace X]

/-- A map to the fence is continuous if the inverse images of the least neighbourhoods are open. -/
theorem continuous_iff {f : X → Fence5} : Continuous f ↔ ∀ k, IsOpen {x | Near k (f x)} := by
  refine ⟨fun h k ↦ (isOpen_near k).preimage h, fun h ↦ continuous_def.mpr fun s hs ↦ ?_⟩
  have he : f ⁻¹' s = ⋃ k ∈ s, {x | Near k (f x)} := by
    ext x
    simp only [mem_preimage, mem_iUnion, mem_ofPred_eq, exists_prop]
    exact ⟨fun hx ↦ ⟨f x, hx, near_refl _⟩, fun ⟨k, hk, hn⟩ ↦ hs k hk _ hn⟩
  rw [he]
  exact isOpen_biUnion fun k _ ↦ h k

/-- The larger of two points of the fence. -/
def sup (k l : Fence5) : Fence5 := max (α := Fin 5) k l

/-- The map that contracts the points `0`, `1` and `2` to `0`. -/
def shift (k : Fence5) : Fence5 := pt (![0, 0, 0, 1, 2] k)

theorem continuous_shift : Continuous shift := by
  rw [continuous_iff]
  intro k l hl m hm
  revert k l m
  decide

theorem _root_.Continuous.fence_sup {f g : X → Fence5} (hf : Continuous f) (hg : Continuous g) :
    Continuous fun x ↦ sup (f x) (g x) := by
  rw [continuous_iff]
  intro k
  rw [isOpen_iff_mem_nhds]
  intro x hx
  filter_upwards [((isOpen_near (f x)).preimage hf).mem_nhds (near_refl _),
    ((isOpen_near (g x)).preimage hg).mem_nhds (near_refl _)] with y hy hy'
  have key : ∀ k a b a' b' : Fence5, Near k (sup a b) → Near a a' → Near b b' →
      Near k (sup a' b') := by decide
  exact key k _ _ _ _ hx hy hy'

/-- The indicator of an open set `U`: it is `0` on `U`, `1` on the boundary and `2` elsewhere. -/
noncomputable def ind (U : Set X) (x : X) : Fence5 := by
  classical
  exact if x ∈ U then pt 0 else if x ∈ closure U then pt 1 else pt 2

theorem ind_eq_zero {U : Set X} {x : X} : ind U x = pt 0 ↔ x ∈ U := by
  unfold ind
  split_ifs with h h'
  · exact iff_of_true rfl h
  · exact iff_of_false (by decide) h
  · exact iff_of_false (by decide) h

theorem ind_eq_two {U : Set X} {x : X} (h : x ∉ closure U) : ind U x = pt 2 := by
  unfold ind
  rw [ite_eq_right fun h' ↦ h (subset_closure h'), ite_eq_right h]

theorem ind_mem (U : Set X) (x : X) : ind U x = pt 0 ∨ ind U x = pt 1 ∨ ind U x = pt 2 := by
  unfold ind
  split_ifs <;> simp

theorem continuous_ind {U : Set X} (hU : IsOpen U) : Continuous (ind U) := by
  rw [continuous_iff]
  intro k
  rw [isOpen_iff_mem_nhds]
  intro x hx
  by_cases h : x ∈ U
  · filter_upwards [hU.mem_nhds h] with y hy
    have he : ind U y = ind U x := (ind_eq_zero.mpr hy).trans (ind_eq_zero.mpr h).symm
    exact (congrArg (Near k) he).mpr hx
  by_cases h' : x ∈ closure U
  · have hx' : ind U x = pt 1 := by unfold ind; rw [ite_eq_right h, ite_eq_left h']
    refine Filter.univ_mem' fun y ↦ ?_
    have hx2 : Near k (pt 1) := hx' ▸ hx
    change Near k (ind U y)
    have key : ∀ k : Fence5, Near k (pt 1) → Near k (pt 0) ∧ Near k (pt 1) ∧ Near k (pt 2) := by
      decide
    obtain ⟨h₀, h₁, h₂⟩ := key k hx2
    rcases ind_mem U y with e | e | e <;> rw [e] <;> assumption
  · filter_upwards [isClosed_closure.isOpen_compl.mem_nhds h'] with y hy
    have he : ind U y = ind U x := (ind_eq_two hy).trans (ind_eq_two h').symm
    exact (congrArg (Near k) he).mpr hx

/-- Points with disjoint closed neighbourhoods are sent to the ends of the fence. -/
theorem exists_of_disjoint_closure {U V : Set X} (hU : IsOpen U) (hV : IsOpen V)
    (hd : Disjoint (closure U) (closure V)) {x y : X} (hx : x ∈ U) (hy : y ∈ V) :
    ∃ f : X → Fence5, Continuous f ∧ f x = pt 0 ∧ f y = pt 4 := by
  let turn (k : Fence5) : Fence5 := pt (![4, 3, 2, 2, 2] k)
  have hturn : Continuous turn := by
    rw [continuous_iff]
    intro k l hl m hm
    revert k l m
    decide
  let low (k : Fence5) : Fence5 := pt (![0, 1, 2, 2, 2] k)
  have hlow : Continuous low := by
    rw [continuous_iff]
    intro k l hl m hm
    revert k l m
    decide
  classical
  let f (z : X) : Fence5 := if z ∈ closure V then turn (ind V z) else low (ind U z)
  have he (z : X) (hz : z ∉ closure U) : f z = turn (ind V z) := by
    by_cases h : z ∈ closure V
    · exact ite_eq_left h
    · refine (ite_eq_right h).trans ?_
      rw [ind_eq_two h, ind_eq_two hz]
      rfl
  have he' (z : X) (hz : z ∉ closure V) : f z = low (ind U z) := ite_eq_right hz
  refine ⟨f, ?_, ?_, ?_⟩
  · rw [continuous_iff_continuousAt]
    intro z
    by_cases h : z ∈ closure V
    · have hz : z ∉ closure U := fun h' ↦ disjoint_left.mp hd h' h
      exact (hturn.comp (continuous_ind hV)).continuousAt.congr
        (eventually_of_mem (isClosed_closure.isOpen_compl.mem_nhds hz) fun w hw ↦ (he w hw).symm)
    · exact (hlow.comp (continuous_ind hU)).continuousAt.congr
        (eventually_of_mem (isClosed_closure.isOpen_compl.mem_nhds h) fun w hw ↦ (he' w hw).symm)
  · rw [he' x (disjoint_left.mp hd (subset_closure hx)), ind_eq_zero.mpr hx]
    rfl
  · rw [he y (disjoint_right.mp hd (subset_closure hy)), ind_eq_zero.mpr hy]
    rfl

/-- A space is a Urysohn space if any two of its points are sent to the ends of the fence. -/
theorem _root_.TopologyByExample.t25Space_of_exists_fence
    (h : ∀ x y : X, x ≠ y → ∃ f : X → Fence5, Continuous f ∧ f x = pt 0 ∧ f y = pt 4) :
    T25Space X := by
  have hc : Disjoint (closure {pt 0}) (closure {pt 4}) := by
    have h₀ : IsClosed {k : Fence5 | k = pt 0 ∨ k = pt 1} := ⟨by
      intro k hk l hl
      revert k l
      simp only [mem_compl_iff, mem_ofPred_eq]
      decide⟩
    have h₄ : IsClosed {k : Fence5 | k = pt 4 ∨ k = pt 3} := ⟨by
      intro k hk l hl
      revert k l
      simp only [mem_compl_iff, mem_ofPred_eq]
      decide⟩
    refine disjoint_left.mpr fun k hk hk' ↦ ?_
    have h₁ := closure_minimal (singleton_subset_iff.mpr (Or.inl rfl)) h₀ hk
    have h₂ := closure_minimal (singleton_subset_iff.mpr (Or.inl rfl)) h₄ hk'
    have key : ∀ k : Fence5, k = pt 0 ∨ k = pt 1 → ¬(k = pt 4 ∨ k = pt 3) := by decide
    exact key k h₁ h₂
  have h₀ : IsOpen {pt 0} := by intro k hk l hl; revert k l; simp only [mem_singleton_iff]; decide
  have h₄ : IsOpen {pt 4} := by intro k hk l hl; revert k l; simp only [mem_singleton_iff]; decide
  refine t25Space_of_exists_nhds_disjoint_closure fun x y hxy ↦ ?_
  obtain ⟨f, hf, hx, hy⟩ := h x y hxy
  exact ⟨f ⁻¹' {pt 0}, (h₀.preimage hf).mem_nhds hx, f ⁻¹' {pt 4}, (h₄.preimage hf).mem_nhds hy,
    (hc.preimage f).mono (hf.closure_preimage_subset _)
      (hf.closure_preimage_subset _)⟩

end Fence5

/-! ### The space -/

namespace ArensBridge

/-- A free ultrafilter on the natural numbers. -/
noncomputable abbrev freeNat : Ultrafilter ℕ := hyperfilter ℕ

/-- The points: two corners, the middle points, three families of limit points and five families
of isolated points. -/
inductive Space : Type
  | left
  | right
  | mid (n : ℕ)
  | lim (c : Fin 3) (n k : ℕ)
  | iso (t : Fin 5) (n k j : ℕ)
  deriving DecidableEq

namespace Space

/-- The family of isolated points `t` converges to the limit points of the family `c`. -/
def Meets (c : Fin 3) (t : Fin 5) : Prop :=
  (c = 0 ∧ (t = 0 ∨ t = 1)) ∨ (c = 1 ∧ (t = 2 ∨ t = 3)) ∨ (c = 2 ∧ t = 4)

instance : DecidableRel Meets := fun _ _ ↦ inferInstanceAs (Decidable (_ ∨ _))

/-- The set `U` contains almost all points of the filter that belongs to a point. -/
def Large (U : Set Space) : Space → Prop
  | left => ∀ᶠ n in freeNat, ∀ᶠ k in freeNat, ∀ᶠ j in freeNat, iso 0 n k j ∈ U
  | right => ∀ᶠ n in freeNat, ∀ᶠ k in freeNat, ∀ᶠ j in freeNat, iso 3 n k j ∈ U
  | mid n => ∀ᶠ k in freeNat, ∀ᶠ j in freeNat, iso 1 n k j ∈ U ∧ iso 2 n k j ∈ U ∧ iso 4 n k j ∈ U
  | lim c n k => ∀ᶠ j in freeNat, ∀ t, Meets c t → iso t n k j ∈ U
  | iso _ _ _ _ => True

theorem Large.mono {U V : Set Space} (h : U ⊆ V) {x : Space} (hx : Large U x) : Large V x := by
  cases x with
  | left =>
    filter_upwards [hx] with n hn
    filter_upwards [hn] with k hk
    filter_upwards [hk] with j hj using h hj
  | right =>
    filter_upwards [hx] with n hn
    filter_upwards [hn] with k hk
    filter_upwards [hk] with j hj using h hj
  | mid n =>
    filter_upwards [hx] with k hk
    filter_upwards [hk] with j hj using ⟨h hj.1, h hj.2.1, h hj.2.2⟩
  | lim c n k => filter_upwards [hx] with j hj t ht using h (hj t ht)
  | iso => trivial

theorem Large.inter {U V : Set Space} : ∀ {x}, Large U x → Large V x → Large (U ∩ V) x
  | left, h, h' => by
    filter_upwards [h, h'] with n hn hn'
    filter_upwards [hn, hn'] with k hk hk'
    filter_upwards [hk, hk'] with j hj hj' using ⟨hj, hj'⟩
  | right, h, h' => by
    filter_upwards [h, h'] with n hn hn'
    filter_upwards [hn, hn'] with k hk hk'
    filter_upwards [hk, hk'] with j hj hj' using ⟨hj, hj'⟩
  | mid _, h, h' => by
    filter_upwards [h, h'] with k hk hk'
    filter_upwards [hk, hk'] with j hj hj' using ⟨⟨hj.1, hj'.1⟩, ⟨hj.2.1, hj'.2.1⟩, hj.2.2, hj'.2.2⟩
  | lim _ _ _, h, h' => by
    filter_upwards [h, h'] with j hj hj' t ht using ⟨hj t ht, hj' t ht⟩
  | iso _ _ _ _, _, _ => trivial

theorem Large.univ : ∀ x, Large Set.univ x
  | left => .of_forall fun _ ↦ .of_forall fun _ ↦ .of_forall fun _ ↦ mem_univ _
  | right => .of_forall fun _ ↦ .of_forall fun _ ↦ .of_forall fun _ ↦ mem_univ _
  | mid _ => .of_forall fun _ ↦ .of_forall fun _ ↦ ⟨mem_univ _, mem_univ _, mem_univ _⟩
  | lim _ _ _ => .of_forall fun _ _ _ ↦ mem_univ _
  | iso _ _ _ _ => trivial

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, Large U x
  isOpen_univ x _ := .univ x
  isOpen_inter _ _ h h' x hx := (h x hx.1).inter (h' x hx.2)
  isOpen_sUnion _ h x hx := by
    obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp hx
    exact (h s hs x hxs).mono (subset_sUnion_of_mem hs)

theorem isOpen_iff {U : Set Space} : IsOpen U ↔ ∀ x ∈ U, Large U x := Iff.rfl

theorem isClosed_iff {F : Set Space} : IsClosed F ↔ ∀ x ∉ F, Large Fᶜ x :=
  isOpen_compl_iff.symm.trans Iff.rfl

instance : Countable Space := by
  let f : Space → ℕ × ℕ × ℕ × ℕ × ℕ
    | left => (0, 0, 0, 0, 0)
    | right => (1, 0, 0, 0, 0)
    | mid n => (2, 0, n, 0, 0)
    | lim c n k => (3, c, n, k, 0)
    | iso t n k j => (4, t, n, k, j)
  refine Function.Injective.countable (f := f) fun x y h ↦ ?_
  cases x <;> cases y <;> simp only [f, Prod.mk.injEq] at h <;> grind

theorem free (n : ℕ) : ∀ᶠ m in freeNat, m ≠ n := by
  have h := (Set.finite_singleton n).compl_mem_hyperfilter
  exact h

/-- Finite sets are closed. -/
theorem large_compl_singleton (y : Space) : ∀ x, Large {y}ᶜ x
  | left => .of_forall fun n ↦ .of_forall fun k ↦ by
    cases y with
    | iso t n' k' j' =>
      filter_upwards [free j'] with j hj h
      exact hj (iso.inj h).2.2.2
    | _ => exact .of_forall fun _ h ↦ by cases h
  | right => .of_forall fun n ↦ .of_forall fun k ↦ by
    cases y with
    | iso t n' k' j' =>
      filter_upwards [free j'] with j hj h
      exact hj (iso.inj h).2.2.2
    | _ => exact .of_forall fun _ h ↦ by cases h
  | mid n => .of_forall fun k ↦ by
    cases y with
    | iso t n' k' j' =>
      filter_upwards [free j'] with j hj
      exact ⟨fun h ↦ hj (iso.inj h).2.2.2, fun h ↦ hj (iso.inj h).2.2.2,
        fun h ↦ hj (iso.inj h).2.2.2⟩
    | _ => exact .of_forall fun _ ↦ ⟨fun h ↦ (by cases h), fun h ↦ (by cases h), fun h ↦ by cases h⟩
  | lim c n k => by
    cases y with
    | iso t n' k' j' =>
      filter_upwards [free j'] with j hj t _ h
      exact hj (iso.inj h).2.2.2
    | _ => exact .of_forall fun _ _ _ h ↦ by cases h
  | iso _ _ _ _ => trivial

instance : T1Space Space where
  t1 y := isClosed_iff.mpr fun x _ ↦ large_compl_singleton y x

/-- A set without isolated points of the space is closed. -/
theorem isClosed_of_forall_iso {F : Set Space} (h : ∀ t n k j, iso t n k j ∉ F) : IsClosed F := by
  refine isClosed_iff.mpr fun x _ ↦ ?_
  cases x with
  | left => exact .of_forall fun n ↦ .of_forall fun k ↦ .of_forall fun j ↦ h _ _ _ _
  | right => exact .of_forall fun n ↦ .of_forall fun k ↦ .of_forall fun j ↦ h _ _ _ _
  | mid n => exact .of_forall fun k ↦ .of_forall fun j ↦ ⟨h _ _ _ _, h _ _ _ _, h _ _ _ _⟩
  | lim c n k => exact .of_forall fun j t _ ↦ h _ _ _ _
  | iso => trivial

theorem isOpen_singleton_iso (t : Fin 5) (n k j : ℕ) : IsOpen {iso t n k j} := by
  rintro x (rfl : x = _)
  trivial

/-! ### Clopen sets -/

/-- The points of the block with index `n`. -/
def block (n : ℕ) : Set Space := {x | match x with
    | left => False
    | right => False
    | mid m => m = n
    | lim _ m _ => m = n
    | iso _ m _ _ => m = n}

/-- The points of the block with indices `n` and `k`. -/
def cell (n k : ℕ) : Set Space := {x | match x with
    | left => False
    | right => False
    | mid _ => False
    | lim _ m l => m = n ∧ l = k
    | iso _ m l _ => m = n ∧ l = k}

/-- A limit point with the isolated points that converge to it. -/
def star (c : Fin 3) (n k : ℕ) : Set Space := {x | match x with
    | left => False
    | right => False
    | mid _ => False
    | lim d m l => d = c ∧ m = n ∧ l = k
    | iso t m l _ => Meets c t ∧ m = n ∧ l = k}

theorem isClopen_block (n : ℕ) : IsClopen (block n) := by
  refine ⟨isClosed_iff.mpr fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · cases x with
    | left => exact (free n).mono fun _ hm ↦ .of_forall fun _ ↦ .of_forall fun _ ↦ hm
    | right => exact (free n).mono fun _ hm ↦ .of_forall fun _ ↦ .of_forall fun _ ↦ hm
    | mid m => exact .of_forall fun _ ↦ .of_forall fun _ ↦ ⟨hx, hx, hx⟩
    | lim c m l => exact .of_forall fun _ _ _ ↦ hx
    | iso => trivial
  · cases x with
    | left => exact hx.elim
    | right => exact hx.elim
    | mid m => exact .of_forall fun _ ↦ .of_forall fun _ ↦ ⟨hx, hx, hx⟩
    | lim c m l => exact .of_forall fun _ _ _ ↦ hx
    | iso => trivial

theorem isClopen_cell (n k : ℕ) : IsClopen (cell n k) := by
  refine ⟨isClosed_iff.mpr fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · cases x with
    | left => exact (free n).mono fun _ hm ↦ .of_forall fun _ ↦ .of_forall fun _ h ↦ hm h.1
    | right => exact (free n).mono fun _ hm ↦ .of_forall fun _ ↦ .of_forall fun _ h ↦ hm h.1
    | mid m => exact (free k).mono fun _ hl ↦ .of_forall fun _ ↦
        ⟨fun h ↦ hl h.2, fun h ↦ hl h.2, fun h ↦ hl h.2⟩
    | lim c m l => exact .of_forall fun _ _ _ ↦ hx
    | iso => trivial
  · cases x with
    | left => exact hx.elim
    | right => exact hx.elim
    | mid m => exact hx.elim
    | lim c m l => exact .of_forall fun _ _ _ ↦ hx
    | iso => trivial

theorem meets_unique : ∀ {c d : Fin 3} {t : Fin 5}, Meets c t → Meets d t → d = c := by decide

theorem isClopen_star (c : Fin 3) (n k : ℕ) : IsClopen (star c n k) := by
  refine ⟨isClosed_iff.mpr fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · cases x with
    | left => exact (free n).mono fun _ hm ↦ .of_forall fun _ ↦ .of_forall fun _ h ↦ hm h.2.1
    | right => exact (free n).mono fun _ hm ↦ .of_forall fun _ ↦ .of_forall fun _ h ↦ hm h.2.1
    | mid m => exact (free k).mono fun _ hl ↦ .of_forall fun _ ↦
        ⟨fun h ↦ hl h.2.2, fun h ↦ hl h.2.2, fun h ↦ hl h.2.2⟩
    | lim d m l => exact .of_forall fun _ t ht h ↦ hx ⟨meets_unique h.1 ht, h.2⟩
    | iso => trivial
  · cases x with
    | left => exact hx.elim
    | right => exact hx.elim
    | mid m => exact hx.elim
    | lim d m l =>
      obtain ⟨rfl, h⟩ := hx
      exact .of_forall fun _ t ht ↦ ⟨ht, h⟩
    | iso => trivial

/-- Two different points, not both of them corners, are separated by a clopen set. -/
theorem exists_isClopen {x y : Space} (h : x ≠ y)
    (hc : ¬((x = left ∨ x = right) ∧ (y = left ∨ y = right))) :
    ∃ A, IsClopen A ∧ (x ∈ A ↔ y ∉ A) := by
  have single (t n k j) : IsClopen {iso t n k j} :=
    ⟨isClosed_singleton, isOpen_singleton_iso t n k j⟩
  cases x with
  | iso t n k j => exact ⟨_, single t n k j, iff_of_true rfl fun e ↦ h e.symm⟩
  | left =>
    cases y with
    | left => exact (h rfl).elim
    | right => exact (hc ⟨Or.inl rfl, Or.inr rfl⟩).elim
    | mid n => exact ⟨_, isClopen_block n, iff_of_false id fun h ↦ h rfl⟩
    | lim c n k => exact ⟨_, isClopen_block n, iff_of_false id fun h ↦ h rfl⟩
    | iso t n k j => exact ⟨_, isClopen_block n, iff_of_false id fun h ↦ h rfl⟩
  | right =>
    cases y with
    | left => exact (hc ⟨Or.inr rfl, Or.inl rfl⟩).elim
    | right => exact (h rfl).elim
    | mid n => exact ⟨_, isClopen_block n, iff_of_false id fun h ↦ h rfl⟩
    | lim c n k => exact ⟨_, isClopen_block n, iff_of_false id fun h ↦ h rfl⟩
    | iso t n k j => exact ⟨_, isClopen_block n, iff_of_false id fun h ↦ h rfl⟩
  | mid m =>
    cases y with
    | left => exact ⟨_, isClopen_block m, iff_of_true rfl id⟩
    | right => exact ⟨_, isClopen_block m, iff_of_true rfl id⟩
    | mid n => exact ⟨_, isClopen_block m, iff_of_true rfl fun e ↦ h (congrArg mid (Eq.symm e))⟩
    | lim c n k => exact ⟨_, isClopen_cell n k, iff_of_false id fun h ↦ h ⟨rfl, rfl⟩⟩
    | iso t n k j => exact ⟨_, isClopen_cell n k, iff_of_false id fun h ↦ h ⟨rfl, rfl⟩⟩
  | lim c n k =>
    cases y with
    | iso t n k j => exact ⟨_, single t n k j, iff_of_false h fun e ↦ e rfl⟩
    | lim d m l => exact ⟨_, isClopen_star c n k, iff_of_true ⟨rfl, rfl, rfl⟩ fun e ↦ by
        obtain ⟨rfl, rfl, rfl⟩ := e
        exact h rfl⟩
    | _ => exact ⟨_, isClopen_star c n k, iff_of_true ⟨rfl, rfl, rfl⟩ id⟩

instance : TotallyDisconnectedSpace Space where
  isTotallyDisconnected_univ C _ hC x hx y hy := by
    have key {x y : Space} (hx : x ∈ C) (hy : y ∈ C)
        (hc : ¬((x = left ∨ x = right) ∧ (y = left ∨ y = right))) : x = y := by
      by_contra h
      obtain ⟨A, hA, he⟩ := exists_isClopen h hc
      by_cases hxA : x ∈ A
      · exact he.mp hxA (hC.subset_isClopen hA ⟨x, hx, hxA⟩ hy)
      · exact hxA (hC.subset_isClopen hA ⟨y, hy, not_not.mp fun h ↦ hxA (he.mpr h)⟩ hx)
    by_contra h
    by_cases hc : (x = left ∨ x = right) ∧ (y = left ∨ y = right)
    · have hsub : C ⊆ {left, right} := fun z hz ↦ by
        by_contra hn
        have := key hz hx fun h ↦ hn h.1
        exact hn (this ▸ hc.1)
      have hUo : IsOpen ({left} ∪ {z | ∃ n k j, z = iso 0 n k j}) := fun z hz ↦ by
        rcases hz with rfl | ⟨n, k, j, rfl⟩
        · exact .of_forall fun n ↦ .of_forall fun k ↦ .of_forall fun j ↦ Or.inr ⟨n, k, j, rfl⟩
        · trivial
      have hl : left ∈ C := by
        rcases hc with ⟨rfl | rfl, rfl | rfl⟩
        exacts [hx, hx, hy, (h rfl).elim]
      have hr : right ∈ C := by
        rcases hc with ⟨rfl | rfl, rfl | rfl⟩
        exacts [(h rfl).elim, hy, hx, hx]
      obtain ⟨z, hz, hzU, hzl⟩ := hC _ _ hUo (isOpen_compl_singleton (x := left))
        (fun z _ ↦ (em (z = left)).imp Or.inl id) ⟨left, hl, Or.inl rfl⟩ ⟨right, hr, by simp⟩
      rcases hzU with e | ⟨n, k, j, rfl⟩
      · exact hzl e
      · rcases hsub hz with e | e <;> cases e
    · exact h (key hx hy hc)

/-! ### Continuous maps -/

/-- A map is continuous if the inverse image of every neighbourhood of the value at a point is
large for that point. -/
theorem continuous_iff {X : Type*} [TopologicalSpace X] {f : Space → X} :
    Continuous f ↔ ∀ x, ∀ O : Set X, IsOpen O → f x ∈ O → Large (f ⁻¹' O) x :=
  ⟨fun h x _ hO hx ↦ hO.preimage h x hx, fun h ↦ continuous_def.mpr fun O hO x hx ↦ h x O hO hx⟩

/-- Continuous maps to the fence take arbitrary values at the two corners. -/
theorem exists_fence_corners (a b : Fence5) :
    ∃ f : Space → Fence5, Continuous f ∧ f left = a ∧ f right = b := by
  let link (k : Fence5) : Fence5 := Fence5.pt (![1, 1, 2, 3, 3] k)
  have hlink : ∀ k, Fence5.Near (link k) k ∧ Fence5.Near (link k) (Fence5.pt 2) := by decide
  let f : Space → Fence5
    | left => a
    | right => b
    | mid _ => Fence5.pt 2
    | lim c _ _ => ![link a, link b, Fence5.pt 2] c
    | iso t _ _ _ => ![a, Fence5.pt 2, Fence5.pt 2, b, Fence5.pt 2] t
  refine ⟨f, ?_, rfl, rfl⟩
  rw [continuous_iff]
  intro x O hO hx
  cases x with
  | left => exact .of_forall fun _ ↦ .of_forall fun _ ↦ .of_forall fun _ ↦ hx
  | right => exact .of_forall fun _ ↦ .of_forall fun _ ↦ .of_forall fun _ ↦ hx
  | mid n => exact .of_forall fun _ ↦ .of_forall fun _ ↦ ⟨hx, hx, hx⟩
  | lim c n k =>
    refine .of_forall fun j t ht ↦ ?_
    rcases ht with ⟨rfl, rfl | rfl⟩ | ⟨rfl, rfl | rfl⟩ | ⟨rfl, rfl⟩
    · exact hO _ hx _ (hlink a).1
    · exact hO _ hx _ (hlink a).2
    · exact hO _ hx _ (hlink b).2
    · exact hO _ hx _ (hlink b).1
    · exact hx
  | iso => trivial

/-- Any two points are sent to the ends of the fence by a continuous map. -/
theorem exists_fence {x y : Space} (h : x ≠ y) :
    ∃ f : Space → Fence5, Continuous f ∧ f x = Fence5.pt 0 ∧ f y = Fence5.pt 4 := by
  by_cases hc : (x = left ∨ x = right) ∧ (y = left ∨ y = right)
  · rcases hc with ⟨rfl | rfl, rfl | rfl⟩
    · exact (h rfl).elim
    · exact exists_fence_corners _ _
    · obtain ⟨f, hf, h₁, h₂⟩ := exists_fence_corners (Fence5.pt 4) (Fence5.pt 0)
      exact ⟨f, hf, h₂, h₁⟩
    · exact (h rfl).elim
  · classical
    have split {A : Set Space} (hA : IsClopen A) (a b : Fence5) :
        Continuous fun z ↦ if z ∈ A then a else b :=
      continuous_const.if (fun z hz ↦ by
        have : z ∈ frontier A := hz
        rw [hA.frontier_eq] at this
        exact this.elim) continuous_const
    obtain ⟨A, hA, he⟩ := exists_isClopen h hc
    by_cases hx : x ∈ A
    · exact ⟨fun z ↦ if z ∈ A then Fence5.pt 0 else Fence5.pt 4,
        split hA _ _, ite_eq_left hx,
        ite_eq_right (he.mp hx)⟩
    · exact ⟨fun z ↦ if z ∈ A then Fence5.pt 4 else Fence5.pt 0,
        split hA _ _, ite_eq_right hx,
        ite_eq_left (not_not.mp fun h ↦ hx (he.mpr h))⟩

instance : T25Space Space := t25Space_of_exists_fence fun _ _ h ↦ exists_fence h

/-- Continuous real-valued functions agree at the corners. -/
theorem apply_left_eq_apply_right {f : Space → ℝ} (hf : Continuous f) : f left = f right := by
  have near (x : Space) {ε : ℝ} (hε : 0 < ε) : Large (f ⁻¹' Metric.ball (f x) ε) x :=
    continuous_iff.mp hf x _ Metric.isOpen_ball (Metric.mem_ball_self hε)
  refine eq_of_forall_dist_le fun ε hε ↦ ?_
  have h8 : 0 < ε / 8 := by positivity
  obtain ⟨n, h₁, h₂⟩ := ((near left h8).and (near right h8)).exists
  obtain ⟨k, h₁, h₂, h₃⟩ := (h₁.and (h₂.and (near (mid n) h8))).exists
  obtain ⟨j, h₁, h₂, h₃, h₄, h₅⟩ := (h₁.and (h₂.and (h₃.and
    ((near (lim 0 n k) h8).and (near (lim 1 n k) h8))))).exists
  have a₁ := h₄ 0 (by decide)
  have a₂ := h₄ 1 (by decide)
  have b₁ := h₅ 2 (by decide)
  have b₂ := h₅ 3 (by decide)
  obtain ⟨m₁, m₂, -⟩ := h₃
  simp only [mem_preimage, Metric.mem_ball, Real.dist_eq, abs_lt] at *
  rw [abs_le]
  constructor <;> linarith [h₁.1, h₁.2, h₂.1, h₂.2, a₁.1, a₁.2, a₂.1, a₂.2, b₁.1, b₁.2, b₂.1,
    b₂.2, m₁.1, m₁.2, m₂.1, m₂.2]

theorem not_regularSpace : ¬RegularSpace Space := fun _ ↦ by
  let U : Set Space := {x | match x with
    | mid _ => True
    | iso _ _ _ _ => True
    | _ => False}
  have hU : IsOpen U := fun x hx ↦ by
    cases x with
    | mid n => exact .of_forall fun _ ↦ .of_forall fun _ ↦ ⟨trivial, trivial, trivial⟩
    | iso => trivial
    | _ => exact hx.elim
  obtain ⟨K, hK, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds
    (show mid 0 ∈ U from trivial))
  obtain ⟨O, hOK, hO, hm⟩ := mem_nhds_iff.mp hK
  obtain ⟨k, hk⟩ := Eventually.exists (isOpen_iff.mp hO _ hm)
  have hl : lim 0 0 k ∉ K := fun h ↦ hKU h
  obtain ⟨j, hj, hj'⟩ := (hk.and (isClosed_iff.mp hKc _ hl)).exists
  exact hj' 1 (by decide) (hOK hj.1)

/-! ### Refinements of covers -/

/-- A cover of the space by open sets has a point-finite refinement with prescribed members at the
two corners. It is given by the set of the indices of the members that contain a point. -/
theorem exists_colour {J : Type*} {P : J → Set Space} (hP : ∀ j, IsOpen (P j))
    (hcov : ∀ x, ∃ j, x ∈ P j) {cl cr : Set J} (hl : cl.Finite) (hl' : cl.Nonempty)
    (hlP : ∀ j ∈ cl, left ∈ P j) (hr : cr.Finite) (hr' : cr.Nonempty)
    (hrP : ∀ j ∈ cr, right ∈ P j) :
    ∃ κ : Space → Set J, (∀ j, IsOpen {z | j ∈ κ z}) ∧ (∀ z, (κ z).Finite) ∧
      (∀ z, (κ z).Nonempty) ∧ (∀ z, ∀ j ∈ κ z, z ∈ P j) ∧ κ left = cl ∧ κ right = cr := by
  choose e he using hcov
  let κ₀ : Space → Set J
    | left => cl
    | right => cr
    | x => {e x}
  have h₀ (x : Space) : (κ₀ x).Finite ∧ ∀ j ∈ κ₀ x, x ∈ P j := by
    cases x with
    | left => exact ⟨hl, hlP⟩
    | right => exact ⟨hr, hrP⟩
    | _ => exact ⟨Set.finite_singleton _, fun j hj ↦ (show j = _ from hj) ▸ he _⟩
  let u (t : Fin 5) (n : ℕ) : Space := ![left, mid n, mid n, right, mid n] t
  let v (t : Fin 5) (n k : ℕ) : Space := lim (![0, 0, 1, 1, 2] t) n k
  let κ : Space → Set J
    | iso t n k j => {e (iso t n k j)} ∪ {a ∈ κ₀ (u t n) ∪ κ₀ (v t n k) | iso t n k j ∈ P a}
    | x => κ₀ x
  refine ⟨κ, fun a x hx ↦ ?_, fun x ↦ ?_, fun x ↦ ?_, fun x a ha ↦ ?_, rfl, rfl⟩
  · cases x with
    | left =>
      filter_upwards [hP a _ ((h₀ left).2 a hx)] with n hn
      filter_upwards [hn] with k hk
      filter_upwards [hk] with j hj using Or.inr ⟨Or.inl hx, hj⟩
    | right =>
      filter_upwards [hP a _ ((h₀ right).2 a hx)] with n hn
      filter_upwards [hn] with k hk
      filter_upwards [hk] with j hj using Or.inr ⟨Or.inl hx, hj⟩
    | mid n =>
      filter_upwards [hP a _ ((h₀ (mid n)).2 a hx)] with k hk
      filter_upwards [hk] with j hj
      exact ⟨Or.inr ⟨Or.inl hx, hj.1⟩, Or.inr ⟨Or.inl hx, hj.2.1⟩, Or.inr ⟨Or.inl hx, hj.2.2⟩⟩
    | lim c n k =>
      filter_upwards [hP a _ ((h₀ (lim c n k)).2 a hx)] with j hj t ht
      have hc : ∀ {c : Fin 3} {t : Fin 5}, Meets c t → ![0, 0, 1, 1, 2] t = c := by decide
      refine Or.inr ⟨Or.inr ?_, hj t ht⟩
      change a ∈ κ₀ (lim (![0, 0, 1, 1, 2] t) n k)
      rw [hc ht]
      exact hx
    | iso => trivial
  · cases x with
    | iso t n k j =>
      exact (Set.finite_singleton _).union
        (((h₀ (u t n)).1.union (h₀ (v t n k)).1).subset fun _ h ↦ h.1)
    | left => exact (h₀ left).1
    | right => exact (h₀ right).1
    | mid n => exact (h₀ (mid n)).1
    | lim c n k => exact (h₀ (lim c n k)).1
  · cases x with
    | left => exact hl'
    | right => exact hr'
    | iso t n k j => exact ⟨_, Or.inl rfl⟩
    | _ => exact singleton_nonempty _
  · cases x with
    | iso t n k j =>
      rcases ha with ha | ha
      · exact (show a = _ from ha) ▸ he _
      · exact ha.2
    | _ => exact (h₀ _).2 a ha

/-! ### Closed discrete sets -/

/-- Every infinite set of indices contains an infinite set that is not in the ultrafilter. -/
theorem _root_.Ultrafilter.exists_infinite_notMem {I : Type*} (𝒰 : Ultrafilter I) {J : Set I}
    (hJ : J.Infinite) : ∃ K ⊆ J, K.Infinite ∧ K ∉ 𝒰 := by
  let f := hJ.natEmbedding
  have hi : Function.Injective fun n ↦ (f n).val := Subtype.val_injective.comp f.injective
  let K := range fun n ↦ (f (2 * n)).val
  let L := range fun n ↦ (f (2 * n + 1)).val
  have hK : K.Infinite := infinite_range_of_injective (hi.comp fun a b h ↦ by
    change 2 * a = 2 * b at h
    omega)
  have hL : L.Infinite := infinite_range_of_injective (hi.comp fun a b h ↦ by
    change 2 * a + 1 = 2 * b + 1 at h
    omega)
  by_cases h : K ∈ 𝒰
  · refine ⟨L, by rintro _ ⟨n, rfl⟩; exact (f _).property, hL, fun h' ↦ ?_⟩
    obtain ⟨_, ⟨a, rfl⟩, ⟨b, hb⟩⟩ := 𝒰.nonempty_of_mem (𝒰.inter_mem h h')
    have : 2 * b + 1 = 2 * a := hi hb
    omega
  · exact ⟨K, by rintro _ ⟨n, rfl⟩; exact (f _).property, hK, h⟩

/-- Every infinite set contains an infinite set all of whose subsets are closed. -/
theorem exists_closed_discrete {S : Set Space} (hS : S.Infinite) :
    ∃ S' ⊆ S, S'.Infinite ∧ ∀ s ⊆ S', IsClosed s := by
  by_cases hiso : (S ∩ {x | ∀ t n k j, x ≠ iso t n k j}).Infinite
  · exact ⟨_, inter_subset_left, hiso, fun s hs ↦
      isClosed_of_forall_iso fun t n k j h ↦ (hs h).2 t n k j rfl⟩
  by_cases hcell : ∃ n k, {j | ∃ t, iso t n k j ∈ S}.Infinite
  · obtain ⟨n, k, hJ⟩ := hcell
    obtain ⟨K, hKJ, hK, hKU⟩ := freeNat.exists_infinite_notMem hJ
    refine ⟨{x ∈ S | ∃ t, ∃ j ∈ K, x = iso t n k j}, sep_subset _ _, ?_, fun s hs ↦ ?_⟩
    · let g : Space → ℕ
        | iso _ _ _ j => j
        | _ => 0
      refine Set.Infinite.of_image g (hK.mono fun j hj ↦ ?_)
      obtain ⟨t, ht⟩ := hKJ hj
      exact ⟨_, ⟨ht, t, j, hj, rfl⟩, rfl⟩
    · have hout {t m l j} (h : ¬(m = n ∧ l = k ∧ j ∈ K)) : iso t m l j ∉ s := fun hx ↦ by
        obtain ⟨-, t', j', hj', e⟩ := hs hx
        obtain ⟨-, rfl, rfl, rfl⟩ := iso.inj e
        exact h ⟨rfl, rfl, hj'⟩
      have hKc : ∀ᶠ j in freeNat, j ∉ K := Ultrafilter.compl_mem_iff_notMem.mpr hKU
      refine isClosed_iff.mpr fun x _ ↦ ?_
      cases x with
      | left =>
        filter_upwards [free n] with m hm
        exact .of_forall fun _ ↦ .of_forall fun _ ↦ hout fun h ↦ hm h.1
      | right =>
        filter_upwards [free n] with m hm
        exact .of_forall fun _ ↦ .of_forall fun _ ↦ hout fun h ↦ hm h.1
      | mid m =>
        filter_upwards [free k] with l hl
        exact .of_forall fun _ ↦ ⟨hout fun h ↦ hl h.2.1, hout fun h ↦ hl h.2.1,
          hout fun h ↦ hl h.2.1⟩
      | lim c m l =>
        filter_upwards [hKc] with j hj t _
        exact hout fun h ↦ hj h.2.2
      | iso => trivial
  · refine ⟨S, Subset.rfl, hS, fun s hs ↦ ?_⟩
    have hfin (n k : ℕ) : ∀ᶠ j in freeNat, ∀ t, iso t n k j ∉ s := by
      have h : {j | ∃ t, iso t n k j ∈ S}.Finite := not_infinite.mp fun h ↦ hcell ⟨n, k, h⟩
      exact mem_of_superset h.compl_mem_hyperfilter fun j hj t ht ↦ hj ⟨t, hs ht⟩
    refine isClosed_iff.mpr fun x _ ↦ ?_
    cases x with
    | left => exact .of_forall fun n ↦ .of_forall fun k ↦ (hfin n k).mono fun _ h ↦ h _
    | right => exact .of_forall fun n ↦ .of_forall fun k ↦ (hfin n k).mono fun _ h ↦ h _
    | mid n => exact .of_forall fun k ↦ (hfin n k).mono fun _ h ↦ ⟨h _, h _, h _⟩
    | lim c n k => exact (hfin n k).mono fun _ h t _ ↦ h t
    | iso => trivial

/-- The space is not countably paracompact. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := fun _ ↦ by
  let F (m : ℕ) : Set Space := {x | ∃ k ≥ m, x = lim 0 0 k}
  have hF (m) : IsClosed (F m) := isClosed_of_forall_iso fun t n k j ⟨_, _, h⟩ ↦ by cases h
  obtain ⟨V, hVo, hVc, hVf, hVr⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range fun m ↦ (F m)ᶜ) (countable_range _)
    (forall_mem_range.mpr fun m ↦ (hF m).isOpen_compl) (by
      refine eq_univ_of_forall fun x ↦ ?_
      rw [sUnion_range, mem_iUnion]
      by_cases h : ∃ k, x = lim 0 0 k
      · obtain ⟨k, rfl⟩ := h
        exact ⟨k + 1, fun ⟨l, hl, e⟩ ↦ by have := (lim.inj e).2.2; omega⟩
      · exact ⟨0, fun ⟨l, _, e⟩ ↦ h ⟨l, e⟩⟩)
  obtain ⟨N, hN, hfin⟩ := hVf (mid 0)
  obtain ⟨O, hON, hO, hm⟩ := mem_nhds_iff.mp hN
  have hr (v : V) : ∃ m, v.val ⊆ (F m)ᶜ := by
    obtain ⟨_, ⟨m, rfl⟩, h⟩ := hVr v.val v.property
    exact ⟨m, h⟩
  choose m hm' using hr
  obtain ⟨M, hM⟩ := (hfin.image m).bddAbove
  have hlarge : ∀ᶠ k in freeNat, k ∉ Set.Iio M :=
    (Set.finite_Iio M).compl_mem_hyperfilter
  obtain ⟨k, hk, hkM⟩ := (Eventually.and (isOpen_iff.mp hO _ hm) hlarge).exists
  obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hVc.symm ▸ mem_univ (lim 0 0 k))
  obtain ⟨j, hj, hj'⟩ := (hk.and (isOpen_iff.mp (hVo v hv) _ hx)).exists
  have hmem : (⟨v, hv⟩ : V) ∈ {i : V | (i.val ∩ N).Nonempty} :=
    ⟨iso 1 0 k j, hj' 1 (by decide), hON hj.1⟩
  have hle : m ⟨v, hv⟩ ≤ M := hM (mem_image_of_mem m hmem)
  exact hm' ⟨v, hv⟩ hx ⟨k, hle.trans (not_lt.mp hkM), rfl⟩

/-- The limit points of the third family with first index zero form a closed set. -/
theorem isClosed_range_lim (n : ℕ) : IsClosed (range (lim 2 n)) :=
  isClosed_of_forall_iso fun _ _ _ _ ⟨_, h⟩ ↦ by cases h

end Space

end ArensBridge

end TopologyByExample
