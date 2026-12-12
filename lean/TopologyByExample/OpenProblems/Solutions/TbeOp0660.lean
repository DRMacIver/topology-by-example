/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Topology.Algebra.FilterBasis
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-!
# Open continuous images of topological groups

Arhangel'skii and Tkachenko's Problem 5.3.7 asks for an open continuous surjection from a
Hausdorff topological group. We construct one for every nonempty space.

The group consists of finite sets of instructions indexed by natural numbers, with symmetric
difference as multiplication. Starting from a fixed point, read the levels in increasing order.
A level with just one instruction moves the current point if the source matches. All other
levels leave it unchanged. In a basic neighborhood of the identity the first few levels are
empty, and every instruction preserves membership in each of finitely many specified open
sets. After the last occupied level, one more instruction can reach any point allowed by those
constraints.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Filter Function Set TopologicalSpace Topology
open TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

namespace TopologyByExample.OpenProblems.Solutions.Op0660

universe u

noncomputable section

/-- Each level encodes a finite set of directed pairs of points. -/
private abbrev Level (X : Type u) := (X × X) →₀ ZMod 2

/-- The Boolean group of finite sets of instructions, written multiplicatively. -/
private abbrev Program (X : Type u) := Multiplicative (ℕ →₀ Level X)

variable {X : Type u}

/-- Only a singleton level with the right source changes the point. -/
private def step (v : Level X) (x : X) : X := by
  classical
  exact if h : ∃ y, v = Finsupp.single (x, y) 1 then h.choose else x

/-- An empty level does nothing. -/
private theorem step_zero (x : X) : step 0 x = x := by
  unfold step
  split
  · rename_i h
    obtain ⟨y, hy⟩ := h
    exact (Finsupp.single_ne_zero.mpr one_ne_zero hy.symm).elim
  · rfl

/-- A singleton instruction achieves its stated destination. -/
private theorem step_single (x y : X) : step (Finsupp.single (x, y) 1) x = y := by
  unfold step
  split
  · rename_i h
    exact congrArg Prod.snd ((Finsupp.single_left_inj one_ne_zero).mp h.choose_spec).symm
  · rename_i h
    exact (h ⟨y, rfl⟩).elim

/-- Execute all levels strictly below a given cutoff. -/
private def run (x : X) (g : Program X) : ℕ → X
  | 0 => x
  | n + 1 => step (g.toAdd n) (run x g n)

/-- A cutoff above all occupied levels. -/
private def bound (g : Program X) : ℕ := g.toAdd.support.sup Nat.succ

/-- No instructions remain beyond the chosen cutoff. -/
private theorem vanishes (g : Program X) (n : ℕ) (hn : bound g ≤ n) : g.toAdd n = 0 := by
  by_contra h
  exact (Nat.not_succ_le_self n) <|
    (Finset.le_sup (f := Nat.succ) (Finsupp.mem_support_iff.mpr h)).trans hn

/-- The point obtained after executing the instructions. -/
private def eval (x : X) (g : Program X) : X := run x g (bound g)

/-- Running through any number of additional empty levels gives the same result. -/
private theorem eval_eq_run (x : X) (g : Program X) {k : ℕ}
    (hk : ∀ n, k ≤ n → g.toAdd n = 0) : eval x g = run x g k := by
  have stable (m : ℕ) (hm : ∀ n, m ≤ n → g.toAdd n = 0) (l : ℕ) (hl : m ≤ l) :
      run x g l = run x g m := by
    induction l, hl using Nat.le_induction with
    | base => rfl
    | succ n hn ih => rw [run, hm n hn, step_zero, ih]
  exact (stable _ (vanishes g) (max k (bound g)) (le_max_right ..)).symm.trans
    (stable _ hk _ (le_max_left ..))

/-- Changing only levels from `k` onwards leaves the first `k` steps unchanged. -/
private theorem run_mul (x : X) (g h : Program X) (k : ℕ)
    (hh : ∀ n < k, h.toAdd n = 0) : run x (g * h) k = run x g k := by
  induction k with
  | zero => rfl
  | succ n ih =>
    rw [run, run, toAdd_mul, Finsupp.add_apply, hh n (Nat.lt_succ_self _), add_zero,
      ih (fun m hm ↦ hh m (Nat.lt_succ_of_lt hm))]

/-- A single instruction at a prescribed level. -/
private def move (k : ℕ) (x y : X) : Program X :=
  Multiplicative.ofAdd (Finsupp.single k (Finsupp.single (x, y) 1))

/-- Inserting a single instruction after all occupied levels sends the result anywhere. -/
private theorem eval_mul_move (x : X) (g : Program X) {k : ℕ} (hk : bound g ≤ k) (y : X) :
    eval x (g * move k (eval x g) y) = y := by
  have h₁ (n : ℕ) (hn : n ≠ k) : (move k (eval x g) y).toAdd n = 0 :=
    Finsupp.single_eq_of_ne hn
  have h₂ (n : ℕ) (hn : k + 1 ≤ n) : (g * move k (eval x g) y).toAdd n = 0 := by
    rw [toAdd_mul, Finsupp.add_apply, h₁ n (Nat.ne_of_gt hn),
      vanishes g n (hk.trans (Nat.le_of_lt hn)), add_zero]
  rw [eval_eq_run _ _ h₂, run, run_mul _ _ _ _ (fun n hn ↦ h₁ n hn.ne),
    ← eval_eq_run x g (fun n hn ↦ vanishes g n (hk.trans hn)), toAdd_mul,
    Finsupp.add_apply, vanishes g k hk, zero_add]
  change step (Finsupp.single k (Finsupp.single (eval x g, y) 1) k) (eval x g) = y
  rw [Finsupp.single_eq_same, step_single]

/-- Starting from the identity, one instruction suffices for surjectivity. -/
private theorem surjective_eval (x : X) : Surjective (eval x) :=
  fun y ↦ ⟨_, eval_mul_move x 1 le_rfl y⟩

variable [TopologicalSpace X]

/-- An allowed move preserves membership in every one of the designated open sets. -/
private def Allowed (F : Finset (Opens X)) (x y : X) : Prop :=
  ∀ U ∈ F, x ∈ U → y ∈ U

/-- All sufficiently nearby points are allowed destinations. -/
private theorem eventually_allowed (F : Finset (Opens X)) (x : X) :
    ∀ᶠ y in 𝓝 x, Allowed F x y := by
  unfold Allowed
  refine (eventually_all_finset F).mpr ?_
  intro U _
  by_cases hx : x ∈ U
  · exact (U.isOpen.eventually_mem hx).mono fun _ hy _ ↦ hy
  · exact Eventually.of_forall fun _ hx' ↦ (hx hx').elim

/-- The subgroup imposing a lower level bound and finitely many open-set constraints. -/
private def tail (k : ℕ) (F : Finset (Opens X)) : Subgroup (Program X) where
  carrier := {g | (∀ n < k, g.toAdd n = 0) ∧
    ∀ n x y, ¬Allowed F x y → g.toAdd n (x, y) = 0}
  one_mem' := ⟨fun _ _ ↦ rfl, fun _ _ _ _ ↦ rfl⟩
  mul_mem' := by
    intro g h hg hh
    constructor
    · intro n hn
      rw [toAdd_mul, Finsupp.add_apply, hg.1 n hn, hh.1 n hn, add_zero]
    · intro n x y hxy
      rw [toAdd_mul, Finsupp.add_apply, Finsupp.add_apply, hg.2 n x y hxy,
        hh.2 n x y hxy, add_zero]
  inv_mem' := by
    intro g hg
    constructor
    · intro n hn
      rw [toAdd_inv, Finsupp.neg_apply, hg.1 n hn, neg_zero]
    · intro n x y hxy
      rw [toAdd_inv, Finsupp.neg_apply, Finsupp.neg_apply, hg.2 n x y hxy, neg_zero]

/-- Increasing the cutoff or adding constraints shrinks the subgroup. -/
private theorem tail_le {k l : ℕ} {F H : Finset (Opens X)} (hk : k ≤ l) (hF : F ⊆ H) :
    tail l H ≤ tail k F := by
  intro g hg
  exact ⟨fun n hn ↦ hg.1 n (hn.trans_le hk),
    fun n x y h ↦ hg.2 n x y fun h' ↦ h fun U hU ↦ h' U (hF hU)⟩

/-- The tail subgroups form a basis at the identity for a group topology. -/
@[instance_reducible] private def basis (X : Type u) [TopologicalSpace X] :
    GroupFilterBasis (Program X) := by
  classical
  let B : Set (Set (Program X)) := {S | ∃ (k : ℕ) (F : Finset (Opens X)), S = ↑(tail k F)}
  refine groupFilterBasisOfComm B ?_ ?_ ?_ ?_ ?_
  · exact ⟨↑(tail 0 (∅ : Finset (Opens X))), 0, ∅, rfl⟩
  · rintro _ _ ⟨k, F, rfl⟩ ⟨l, H, rfl⟩
    exact ⟨_, ⟨max k l, F ∪ H, rfl⟩, fun _ hg ↦
      ⟨tail_le (le_max_left ..) Finset.subset_union_left hg,
        tail_le (le_max_right ..) Finset.subset_union_right hg⟩⟩
  · rintro _ ⟨k, F, rfl⟩
    exact (tail k F).one_mem
  · rintro _ ⟨k, F, rfl⟩
    refine ⟨_, ⟨k, F, rfl⟩, ?_⟩
    rintro _ ⟨g, hg, h, hh, rfl⟩
    exact (tail k F).mul_mem hg hh
  · rintro _ ⟨k, F, rfl⟩
    exact ⟨_, ⟨k, F, rfl⟩, fun _ hg ↦ (tail k F).inv_mem hg⟩

/-- The group topology generated by the tail subgroups. -/
local instance : TopologicalSpace (Program X) := (basis X).topology

/-- Vanishing below every cutoff forces an element to be the identity. -/
private theorem hausdorff : T2Space (Program X) := by
  apply ((basis X).t2Space_iff_sInter_subset rfl).mpr
  intro g hg
  apply Multiplicative.toAdd.injective
  apply Finsupp.ext
  intro n
  have h : g ∈ tail (n + 1) (∅ : Finset (Opens X)) :=
    mem_sInter.mp hg _ ⟨n + 1, ∅, rfl⟩
  exact h.1 n (Nat.lt_succ_self _)

/-- Neighborhoods contain a coset of a tail subgroup about their center. -/
private theorem mem_nhds {g : Program X} {S : Set (Program X)} :
    S ∈ 𝓝 g ↔ ∃ k F, ∀ h ∈ tail k F, g * h ∈ S := by
  rw [((basis X).nhds_hasBasis g).mem_iff]
  constructor
  · rintro ⟨_, ⟨k, F, rfl⟩, h⟩
    exact ⟨k, F, fun b hb ↦ h ⟨b, hb, rfl⟩⟩
  · rintro ⟨k, F, h⟩
    exact ⟨_, ⟨k, F, rfl⟩, image_subset_iff.mpr fun _ hb ↦ h _ hb⟩

/-- A level without forbidden instructions can only perform allowed moves. -/
private theorem step_allowed {F : Finset (Opens X)} {v : Level X}
    (hv : ∀ a b, ¬Allowed F a b → v (a, b) = 0) (x : X) : Allowed F x (step v x) := by
  unfold step
  split
  · rename_i h
    by_contra hbad
    have hone : v (x, h.choose) = 1 :=
      (DFunLike.congr_fun h.choose_spec _).trans Finsupp.single_eq_same
    exact one_ne_zero (hone.symm.trans (hv _ _ hbad))
  · exact fun _ _ hx ↦ hx

/-- Appending levels from the tail subgroup preserves the required open sets. -/
private theorem eval_mul_allowed (x : X) (g h : Program X) {F : Finset (Opens X)}
    (hh : h ∈ tail (bound g) F) : Allowed F (eval x g) (eval x (g * h)) := by
  have hrun (m : ℕ) (hm : bound g ≤ m) : Allowed F (eval x g) (run x (g * h) m) := by
    induction m, hm using Nat.le_induction with
    | base =>
      rw [run_mul _ _ _ _ hh.1]
      exact fun _ _ hx ↦ hx
    | succ n hn ih =>
      rw [run, toAdd_mul, Finsupp.add_apply, vanishes g n hn, zero_add]
      exact fun U hU hx ↦ step_allowed (hh.2 n) _ U hU (ih U hU hx)
  let m := max (bound g) (bound (g * h))
  rw [eval_eq_run x (g * h) (k := m)
    (fun n hn ↦ vanishes _ n ((le_max_right ..).trans hn))]
  exact hrun m (le_max_left ..)

/-- One open-set constraint suffices to keep the result inside a given open set. -/
private theorem continuous_eval (x : X) : Continuous (eval x) := by
  rw [continuous_def]
  intro S hS
  rw [isOpen_iff_mem_nhds]
  intro g hg
  let U : Opens X := ⟨S, hS⟩
  exact mem_nhds.mpr ⟨bound g, {U}, fun h hh ↦
    eval_mul_allowed x g h hh U (Finset.mem_singleton_self _) hg⟩

/-- A single allowed instruction belongs to any corresponding tail subgroup at or below
its level. -/
private theorem move_mem_tail {k n : ℕ} {F : Finset (Opens X)} {x y : X}
    (hk : k ≤ n) (hxy : Allowed F x y) : move n x y ∈ tail k F := by
  constructor
  · exact fun m hm ↦ Finsupp.single_eq_of_ne (hm.trans_le hk).ne
  · intro m a b hab
    change (Finsupp.single n (Finsupp.single (x, y) (1 : ZMod 2)) m) (a, b) = 0
    by_cases h : m = n
    · rw [h, Finsupp.single_eq_same]
      apply Finsupp.single_eq_of_ne
      rintro he
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
      exact hab hxy
    · rw [Finsupp.single_eq_of_ne h, Finsupp.zero_apply]

/-- Every allowed destination can be reached by a single instruction late enough to lie
in a prescribed neighborhood. -/
private theorem isOpenMap_eval (x : X) : IsOpenMap (eval x) := by
  intro S hS
  rw [isOpen_iff_mem_nhds]
  rintro _ ⟨g, hg, rfl⟩
  obtain ⟨k, F, h⟩ := mem_nhds.mp (hS.mem_nhds hg)
  filter_upwards [eventually_allowed F (eval x g)] with y hy
  exact ⟨g * move (max k (bound g)) (eval x g) y, h _ (move_mem_tail (le_max_left ..) hy),
    eval_mul_move x g (le_max_right ..) y⟩

end

/-- Every nonempty space is an open continuous image of a Hausdorff topological group. -/
public theorem exists_open_image (X : Type u) [TopologicalSpace X] (hne : Nonempty X) :
    ∃ (G : Type u) (_ : Group G) (_ : TopologicalSpace G) (f : G → X),
      IsTopologicalGroup G ∧ T2Space G ∧ Continuous f ∧ IsOpenMap f ∧ Surjective f := by
  obtain ⟨x⟩ := hne
  exact ⟨Program X, inferInstance, (basis X).topology, eval x, (basis X).isTopologicalGroup,
    hausdorff, continuous_eval x, isOpenMap_eval x, surjective_eval x⟩

/-- The Tychonoff case of Problem 5.3.7 (TBE-OP-0660). -/
public theorem tychonoff_open_image : At537TychonoffOpenImageOfGroup :=
  fun X _ hne _ ↦ exists_open_image X hne

/-- The regular case of Problem 5.3.7 (TBE-OP-1129) follows as a corollary. -/
public theorem regular_open_image : At537RegularOpenImageOfGroup :=
  fun X _ hne _ _ ↦ exists_open_image X hne

/-- The Hausdorff case of Problem 5.3.7 (TBE-OP-1934) follows as a corollary. -/
public theorem hausdorff_open_image : At537HausdorffOpenImageOfGroup :=
  fun X _ hne _ ↦ exists_open_image X hne

end TopologyByExample.OpenProblems.Solutions.Op0660
