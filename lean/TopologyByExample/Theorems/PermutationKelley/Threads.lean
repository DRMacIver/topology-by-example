/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PermutationKelley.Lifting
public import TopologyByExample.Theorems.PermutationKelley.Projection

/-!
# Subcontinua from compatible restrictions

Closed connected coordinate restrictions with surjective bonding maps give a
subcontinuum whose projections are precisely those restrictions. This turns a
single good interval into an approximating subcontinuum through a prescribed point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable [∀ n, T2Space (X n)] [∀ n, CompactSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- A compatible family of subcontinua through a given thread is the projection
family of a subcontinuum containing that thread. -/
theorem exists_subcontinuum_of_projections (y : Limit f) (J : ∀ n, Set (X n))
    (hc : ∀ n, IsClosed (J n)) (hp : ∀ n, IsPreconnected (J n))
    (hy : ∀ n, projection f n y ∈ J n) (he : ∀ n, f n '' J (n + 1) = J n) :
    ∃ L : Set (Limit f), IsCompact L ∧ IsConnected L ∧ y ∈ L ∧
      ∀ n, projection f n '' L = J n := by
  have hm (n : ℕ) : MapsTo (f n) (J (n + 1)) (J n) :=
    mapsTo_iff_image_subset.mpr (he n).subset
  have : ∀ n, Nonempty (J n) := fun n ↦ ⟨⟨_, hy n⟩⟩
  have : ∀ n, CompactSpace (J n) := fun n ↦ isCompact_iff_compactSpace.mp (hc n).isCompact
  have hs (n : ℕ) : Surjective (restrictBonding f J hm n) := by
    rintro ⟨t, ht⟩
    obtain ⟨x, hx, heq⟩ := (he n).symm.subset ht
    exact ⟨⟨x, hx⟩, Subtype.ext heq⟩
  let L := {z : Limit f | ∀ n, projection f n z ∈ J n}
  refine ⟨L, ?_, ⟨⟨y, hy⟩, isPreconnected_coordinate_conditions f J hm
    (fun n ↦ (hc n).isCompact) hp⟩, hy, fun n ↦ ?_⟩
  · rw [show L = range (restrictInclusion f J hm) from (range_restrictInclusion ..).symm]
    exact isCompact_range (restrictInclusion f J hm).continuous
  · apply Subset.antisymm
    · exact image_subset_iff.mpr fun z hz ↦ hz n
    · intro t ht
      obtain ⟨w, hw⟩ := surjective_projection (X := fun i ↦ J i)
        (restrictBonding f J hm) hs n ⟨t, ht⟩
      exact ⟨restrictInclusion f J hm w, fun i ↦ (w.val i).property, congrArg Subtype.val hw⟩

end TopologyByExample.SequentialInverseLimit

namespace TopologyByExample.PermutationKelley

open SequentialInverseLimit

/-- Inverse limit of a sequence of interval maps with the product subspace topology. -/
abbrev Space (f : ℕ → C(I, I)) := Limit (X := fun _ ↦ I) f

/-- Coordinate projection on the interval inverse limit. -/
abbrev coord (f : ℕ → C(I, I)) (n : ℕ) := projection (X := fun _ ↦ I) f n

variable {f : ℕ → C(I, I)} {C : Set I}

private theorem good_tail (hm : ∀ n, MarkedMap C (f n)) (P : ℕ → Set I)
    (hc : ∀ n, IsClosed (P n)) (hp : ∀ n, IsPreconnected (P n))
    (he : ∀ n, f n '' P (n + 1) = P n) (y : Space f) {m : ℕ}
    (hs : ∀ n ≥ m, f n '' (P (n + 1) ∩ C) = P n ∩ C)
    {J : Set I} (hj : Good C (P m) (coord f m y) J) :
    ∃ S : ℕ → Set I, S m = J ∧ ∀ n ≥ m, Good C (P n) (coord f n y) (S n) ∧
      f n '' S (n + 1) = S n := by
  let G (k : ℕ) := {L // Good C (P (m + k)) (coord f (m + k) y) L}
  have hnext (k : ℕ) (L : G k) :
      ∃ M : G (k + 1), f (m + k) '' M.val = L.val := by
    have hl : Good C (P (m + k)) (f (m + k) (coord f (m + k + 1) y)) L.val := by
      rw [show f (m + k) (coord f (m + k + 1) y) = coord f (m + k) y from y.property _]
      exact L.property
    obtain ⟨M, hg, heq⟩ := hl.lift (hm _) (f _).continuous (hc _) (hp _) (he _)
      (hs _ (Nat.le_add_right ..))
    exact ⟨⟨M, hg⟩, heq⟩
  choose next hstep using hnext
  let u (k : ℕ) : G k := Nat.rec (motive := G) ⟨J, hj⟩ next k
  let w : ℕ → Set I := fun k ↦ (u k).val
  refine ⟨fun i ↦ w (i - m), ?_, fun n hn ↦ ?_⟩
  · change w (m - m) = J
    rw [Nat.sub_self]
    rfl
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hn
    dsimp only
    rw [show m + k - m = k by omega, show m + k + 1 - m = k + 1 by omega]
    exact ⟨(u k).property, hstep k (u k)⟩

attribute [local instance] TopologicalSpace.vietoris

/-- The projection of an approximating subcontinuum can be prescribed at a stage
after the number of marks has stabilized. -/
theorem exists_lift (hm : ∀ n, MarkedMap C (f n)) (P : ℕ → Set I)
    (hc : ∀ n, IsClosed (P n)) (hp : ∀ n, IsPreconnected (P n))
    (he : ∀ n, f n '' P (n + 1) = P n) (y : Space f) {m : ℕ}
    (hs : ∀ n ≥ m, f n '' (P (n + 1) ∩ C) = P n ∩ C)
    {J : Set I} (hj : Good C (P m) (coord f m y) J) :
    ∃ L : Set (Space f), IsCompact L ∧ IsConnected L ∧ y ∈ L ∧ coord f m '' L = J := by
  obtain ⟨S, hsm, htail⟩ := good_tail hm P hc hp he y hs hj
  let F (n : ℕ) : C(Set I, Set I) := ⟨image (f n), (f n).continuous.image_vietoris⟩
  let R := fill (X := fun _ ↦ Set I) F m S
  have hr (i : ℕ) (hi : m ≤ i) : R i = S i :=
    fill_eq_above (X := fun _ ↦ Set I) F m S i hi
  have hbond (i : ℕ) : f i '' R (i + 1) = R i := by
    rcases lt_or_ge i m with h | h
    · exact fill_mem_prefix (X := fun _ ↦ Set I) F m S i h
    · rw [hr i h, hr (i + 1) (by omega)]
      exact (htail i h).2
  have h₁ (n : ℕ) (hn : m ≤ n) : Good C (P n) (coord f n y) (R n) := by
    rw [hr n hn]
    exact (htail n hn).1
  have h₂ (n : ℕ) : IsClosed (R n) ∧ IsPreconnected (R n) ∧ coord f n y ∈ R n := by
    rcases le_total m n with hn | hn
    · exact ⟨(h₁ n hn).closed, (h₁ n hn).preconnected, (h₁ n hn).mem⟩
    · induction hn using Nat.decreasingInduction with
      | self =>
        rw [hr m le_rfl, hsm]
        exact ⟨hj.closed, hj.preconnected, hj.mem⟩
      | of_succ i _ ih =>
        rw [← hbond i]
        exact ⟨(ih.1.isCompact.image (f i).continuous).isClosed,
          ih.2.1.image _ (f i).continuous.continuousOn, ⟨_, ih.2.2, y.property i⟩⟩
  obtain ⟨L, hl, hconn, hy, hproj⟩ :=
    exists_subcontinuum_of_projections (X := fun _ ↦ I) f y R (fun i ↦ (h₂ i).1)
      (fun i ↦ (h₂ i).2.1) (fun i ↦ (h₂ i).2.2) hbond
  exact ⟨L, hl, hconn, hy, (hproj m).trans ((hr m le_rfl).trans hsm)⟩

end TopologyByExample.PermutationKelley
