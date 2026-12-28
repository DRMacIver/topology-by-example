/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SeifertOrder.Action
import TopologyByExample.Crosswalk.AssertDecl

/-!
# One end of the Seifert group

Consider a function whose values change at only finitely many points under
each right translation. On any orbit of the central fibre avoiding the
exceptional set for the fibre itself, the function is constant. A horizontal
displacement in the affine action supplies infinitely many orbits. Comparing
each orbit with one constant orbit gives the same value off a finite set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

namespace TopologyByExample.FinitePoset.SmallOrders.Seifert

open Set

theorem orbit_constant {G X : Type*} [Group G] {z : G} {x : G} (f : G → X)
    (h : ∀ n : ℤ, f (z ^ n * x) = f (z * (z ^ n * x))) (n : ℤ) :
    f (z ^ n * x) = f x := by
  have step (k : ℤ) : f (z ^ k * x) = f (z ^ (k + 1) * x) := by
    rw [zpow_add, zpow_one, (Commute.self_zpow z k).eq.symm, mul_assoc]
    exact h k
  induction n using Int.induction_on with
  | zero => simp
  | succ n ih => exact (step _).symm.trans ih
  | pred n ih =>
    rw [step, sub_add_cancel]
    exact ih

theorem one_end_of_central {G X Y : Type*} [Group G] {z : G}
    (central : ∀ g, Commute z g) (inf : ¬IsOfFinOrder z)
    (height : G → Y) (hz : ∀ x, height x = height (z * x)) (many : (range height).Infinite)
    (f : G → X) (hf : ∀ g, {x | f x ≠ f (x * g)}.Finite) :
    ∃ c, {x | f x ≠ c}.Finite := by
  classical
  let D := {x | f x ≠ f (z * x)}
  have hd : D.Finite := (hf z).subset fun x hx ↦ by
    change f x ≠ f (x * z)
    rw [← (central x).eq]
    exact hx
  obtain ⟨_, ⟨u, rfl⟩, hu⟩ := many.exists_notMem_finite (hd.image height)
  have clean (n : ℤ) : f (z ^ n * u) = f u := by
    apply orbit_constant f _ n
    intro k
    by_contra ne
    exact hu ⟨_, ne, orbit_constant height (fun _ ↦ hz _) k⟩
  let bad (x : G) := {n : ℤ | f (z ^ n * x) ≠ f u}
  have few (x : G) : (bad x).Finite := by
    have inj : Function.Injective (fun n : ℤ ↦ z ^ n * u) :=
      fun _ _ h ↦ injective_zpow_iff_not_isOfFinOrder.mpr inf (mul_right_cancel h)
    apply ((hf (u⁻¹ * x)).preimage inj.injOn).subset
    intro n hn
    change f (z ^ n * u) ≠ f (z ^ n * u * (u⁻¹ * x))
    rw [clean, mul_assoc, mul_inv_cancel_left]
    exact Ne.symm hn
  refine ⟨f u, (hd.biUnion (t := fun x ↦ (fun n : ℤ ↦ z ^ n * x) '' bad x)
    (fun x _ ↦ (few x).image _)).subset ?_⟩
  intro x hx
  obtain ⟨n, hn⟩ : ∃ n : ℤ, z ^ n * x ∈ D := by
    by_contra! h
    obtain ⟨m, hm⟩ := (few x).exists_notMem
    exact hm ((orbit_constant f (z := z) (x := x) (fun k ↦ not_ne_iff.mp (h k)) m).trans_ne hx)
  have back : z ^ (-n) * (z ^ n * x) = x := by rw [zpow_neg, inv_mul_cancel_left]
  exact mem_biUnion hn ⟨-n, show f (z ^ (-n) * (z ^ n * x)) ≠ f u by rw [back]; exact hx, back⟩

namespace Action

/-- The first lattice coordinate of the image of the origin. -/
def horizontal (g : braid.Group) : ℤ := (ρ g (0,0,0)).2.1

theorem horizontal_fibre (g : braid.Group) : horizontal g = horizontal (fibre * g) := by
  unfold horizontal
  rw [map_mul, Equiv.Perm.mul_apply, fibre_eq, map_pow, image_a]
  generalize ρ g (0,0,0) = q
  obtain ⟨i,x,y⟩ := q
  rw [power]

theorem horizontal_infinite : (range horizontal).Infinite := by
  have inj : Function.Injective (fun n : ℕ ↦ (2 : ℤ) * n) := by
    intro i j h
    change (2 : ℤ) * i = 2 * j at h
    omega
  apply (infinite_range_of_injective inj).mono
  rintro _ ⟨n,rfl⟩
  exact ⟨drift ^ n, by simp only [horizontal, drift_pow]⟩

end Action

theorem one_end {X : Type*} (f : braid.Group → X) (hf : ∀ g, {x | f x ≠ f (x * g)}.Finite) :
    ∃ c, {x | f x ≠ c}.Finite :=
  one_end_of_central fibre_commute fibre_infinite Action.horizontal Action.horizontal_fibre
    Action.horizontal_infinite f hf

assert_standard_axioms one_end

/-- Almost invariant functions on the fundamental group of the 80-point order
are constant outside a finite set. -/
theorem sphere_one_end {X : Type*}
    (f : FundamentalGroup sphere.Space (cellsTree.rootPoint cellsTree_check) → X)
    (hf : ∀ g, {x | f x ≠ f (x * g)}.Finite) :
    ∃ c, {x | f x ≠ c}.Finite := by
  obtain ⟨c,hc⟩ := one_end (f ∘ presentation.symm) (fun g ↦ by
    simpa only [Function.comp_def, map_mul, preimage_ofPred_eq] using
      (hf (presentation.symm g)).preimage presentation.symm.injective.injOn)
  exact ⟨c, by simpa using hc.preimage presentation.injective.injOn⟩

assert_standard_axioms sphere_one_end

end TopologyByExample.FinitePoset.SmallOrders.Seifert
