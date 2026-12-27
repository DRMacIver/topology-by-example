/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CommonLimitHomotopy
import TopologyByExample.Theorems.PathSequence
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Maps into spaces with upward directed specialisation order

If any two points have a common generisation, a countable set of
points is dominated by an increasing sequence. Joining its successive
terms gives a curve tending to every point in the closure of the set.
Thus every map from a separable space into a nonempty such space is
nullhomotopic. This includes all sphere maps, even when the target
is far from separable.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.DirectedSpecialization

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  (h : ∀ x y : X, ∃ z, z ⤳ x ∧ z ⤳ y)

include h

/-- Any subspace with nonempty interior inherits upward directedness. -/
theorem subspace {S : Set X} (hs : (interior S).Nonempty) (x y : S) :
    ∃ z : S, z ⤳ x ∧ z ⤳ y := by
  obtain ⟨u, hu⟩ := hs
  obtain ⟨z, hx, hy⟩ := h x.val y.val
  obtain ⟨w, hw, hw'⟩ := h z u
  exact ⟨⟨w, interior_subset (hw'.mem_open isOpen_interior hu)⟩,
    (subtype_specializes_iff _ _).mpr (hw.trans hx),
    (subtype_specializes_iff _ _).mpr (hw.trans hy)⟩

variable [Nonempty X]

/-- A single curve converges to every point of the closure of a countable set. -/
theorem exists_curve_of_countable {D : Set X} (hd : D.Countable) :
    ∃ g : C(ℝ, X), ∀ x ∈ closure D, Tendsto g atTop (𝓝 x) := by
  obtain ⟨d, hs⟩ := countable_iff_exists_subset_range.mp hd
  choose m hm using h
  let p : ℕ → X := Nat.rec (d 0) (fun n y ↦ m y (d (n + 1)))
  have hp (n) : p (n + 1) ⤳ p n := (hm _ _).1
  have he (n) : p n ⤳ d n := by
    cases n with
    | zero => exact specializes_rfl
    | succ n => exact (hm _ _).2
  have hj (n) : JoinedIn {z | z ⤳ p n} (p n) (p (n + 1)) :=
    ((hp n).joinedIn (hp n) specializes_rfl).symm
  let a := fun n ↦ (hj n).somePath
  refine ⟨PathSequence.concat a, fun x hx ↦ (PathSequence.tendsto_iff a x).mpr ?_⟩
  intro U hu hxU
  obtain ⟨y, hy, hyD⟩ := mem_closure_iff.mp hx U hu hxU
  obtain ⟨n, rfl⟩ := hs hyD
  filter_upwards [eventually_ge_atTop n] with k hk t
  have hk' : p k ⤳ d n := by
    induction k, hk using Nat.le_induction with
    | base => exact he n
    | succ k _ ih => exact (hp k).trans ih
  have ht := (hj k).somePath_mem t
  exact (Specializes.trans ht hk').mem_open hu hy

/-- Every map from a separable space is nullhomotopic. -/
theorem nullhomotopic_of_separable [SeparableSpace Y] (f : C(Y, X)) : f.Nullhomotopic := by
  obtain ⟨D, hd, hdense⟩ := (inferInstance : SeparableSpace Y).exists_countable_dense
  obtain ⟨g, hg⟩ := exists_curve_of_countable h (hd.image f)
  exact CommonLimit.nullhomotopic f fun y ↦
    hg _ (image_closure_subset_closure_image f.continuous (mem_image_of_mem f (hdense y)))

/-- A nonempty space with upward directed specialisation is weakly contractible. -/
theorem weakContractible : LocalHomotopy.WeakContractible X :=
  ⟨inferInstance, fun _ ↦ nullhomotopic_of_separable h⟩

omit [Nonempty X] in
/-- Weak contractibility holds on every subspace with nonempty interior. -/
theorem weakContractible_of_interior {S : Set X} (hs : (interior S).Nonempty) :
    LocalHomotopy.WeakContractible S := by
  have : Nonempty S := (hs.mono interior_subset).to_subtype
  exact weakContractible (subspace h hs)

variable [SeparableSpace X]

/-- In the separable case there is a curve converging to every point. -/
theorem exists_curve : ∃ g : C(ℝ, X), ∀ x, Tendsto g atTop (𝓝 x) := by
  obtain ⟨D, hd, hdense⟩ := (inferInstance : SeparableSpace X).exists_countable_dense
  obtain ⟨g, hg⟩ := exists_curve_of_countable h hd
  exact ⟨g, fun x ↦ hg x (hdense x)⟩

/-- A separable nonempty space with upward directed specialisation is contractible. -/
theorem contractible : ContractibleSpace X := by
  obtain ⟨g, hg⟩ := exists_curve h
  exact CommonLimit.contractible hg

omit [Nonempty X] in
/-- In the separable case, even an arbitrary subspace with nonempty
interior is contractible. -/
theorem contractible_of_interior {S : Set X} (hs : (interior S).Nonempty) :
    ContractibleSpace S := by
  have : Nonempty X := ⟨hs.choose⟩
  obtain ⟨g, hg⟩ := exists_curve h
  exact CommonLimit.contractible_of_interior hg hs

omit [Nonempty X] in
/-- Open contractible sets form a basis in the separable case. -/
theorem localContractible : LocalHomotopy.LocalContractible X := by
  intro x
  have : Nonempty X := ⟨x⟩
  obtain ⟨g, hg⟩ := exists_curve h
  exact CommonLimit.localContractible hg x

end TopologyByExample.DirectedSpecialization
