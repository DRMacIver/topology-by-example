/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWPowerSuspensionMV
public import TopologyByExample.Spaces.CWPowerClasses
public import TopologyByExample.Spaces.CWPowerCupBase

/-!
# Detecting a suspended class on the overlap

Over the field of two elements, primitives for a cocycle on two open sets
add to a cocycle on the intersection. If a cycle detects the original
class, the common boundary of the two parts of a subdivision detects
the new one. Pullback along a homotopy equivalence preserves this
nonvanishing as well as the cup square.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.CWPower

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {n : ℕ}

theorem co_add_self (a : Co X n) : a + a = 0 := by
  rw [← two_smul F a, show (2 : F) = 0 by decide, zero_smul]

theorem Exact.add {a b : Co X (n + 1)} (ha : Exact a) (hb : Exact b) :
    Exact (a + b) := by
  obtain ⟨u, rfl⟩ := ha
  obtain ⟨v, rfl⟩ := hb
  exact ⟨u + v, δ_add u v⟩

theorem Exact.pull {a : Co Y (n + 1)} (ha : Exact a) (f : C(X, Y)) :
    Exact (pull f a) := by
  obtain ⟨u, rfl⟩ := ha
  exact ⟨CWPower.pull f u, δ_pull f u⟩

/-- A cocycle of positive degree stays nonexact under pullback by a homotopy equivalence. -/
theorem not_exact_equiv (e : ContinuousMap.HomotopyEquiv X Y) (a : Co Y (n + 1))
    (ha : δ a = 0) (hne : ¬Exact a) : ¬Exact (pull e.toFun a) := by
  intro h
  have hz : δ (pull e.toFun a) = 0 := by rw [δ_pull, ha, pull_zero]
  have hv := (cls_zero_iff _ hz).mpr h
  rw [cls_pull _ _ ha] at hv
  apply hne
  apply (cls_zero_iff a ha).mp
  apply LinearMap.ext
  intro x
  have hs : Function.Surjective (singularHomologyMap F e.toFun (n + 1)) :=
    (homotopyEquivSingularHomologyEquiv F e (n + 1)).surjective
  obtain ⟨z, rfl⟩ := hs x
  exact LinearMap.congr_fun hv z

/-- If every nonzero degree-two class on the base has nonzero square,
the same holds on a homotopy equivalent space. -/
theorem square_equiv (e : ContinuousMap.HomotopyEquiv X Y)
    (hs : ∀ b : Co X 2, δ b = 0 → ¬Exact b → ¬Exact (square b))
    (a : Co Y 2) (ha : δ a = 0) (hne : ¬Exact a) : ¬Exact (square a) := by
  intro h
  have hz : δ (pull e.toFun a) = 0 := by rw [δ_pull, ha, pull_zero]
  apply hs _ hz (not_exact_equiv e a ha hne)
  rw [← pull_square]
  exact h.pull _

variable {U V : Set X}

/-- Primitives on the two patches have identical coboundaries on the overlap. -/
theorem overlap_eq {a : Co X (n + 1)} {b : Co U n} {c : Co V n}
    (hb : δ b = pull (mvInclUToX U) a) (hc : δ c = pull (mvInclVToX V) a) :
    δ (pull (mvInclUVToU U V) b) = δ (pull (mvInclUVToV U V) c) := by
  rw [δ_pull, δ_pull, hb, hc, pull_pull, pull_pull]
  rfl

/-- On an open cover, primitives of a nonexact cocycle add to a nonexact cochain
on the overlap. Its value on the common boundary is the original evaluation. -/
theorem not_exact_overlap (hU : IsOpen U) (hV : IsOpen V) (hcov : U ∪ V = univ)
    {a : Co X (n + 2)} (ha : δ a = 0) (hne : ¬Exact a)
    {b : Co U (n + 1)} {c : Co V (n + 1)}
    (hb : δ b = pull (mvInclUToX U) a) (hc : δ c = pull (mvInclVToX V) a) :
    ¬Exact (pull (mvInclUVToU U V) b + pull (mvInclUVToV U V) c) := by
  obtain ⟨z, hz, h₁⟩ := (not_exact_iff a).mp hne
  obtain ⟨u, v, w, y, he, hw, hw', hw₀⟩ := split_cycle F hU hV hcov z hz
  apply (not_exact_iff _).mpr
  refine ⟨w, hw₀, ?_⟩
  have hu : a (concreteMapChain F (mvInclUToX U) (n + 2) u) =
      b (concreteBoundary F U (n + 1) u) := (LinearMap.congr_fun hb u).symm
  have hv : a (concreteMapChain F (mvInclVToX V) (n + 2) v) =
      c (concreteBoundary F V (n + 1) v) := (LinearMap.congr_fun hc v).symm
  have hy : a (concreteBoundary F X (n + 2) y) = 0 := LinearMap.congr_fun ha y
  rw [he, map_add, map_add, hy, add_zero, hu, hv, ← hw, ← hw', map_neg,
    show ∀ t : F, -t = t by decide] at h₁
  exact h₁

/-- For an exact cochain, positive-degree primitives on contractible patches add
to an exact cochain on their intersection. -/
theorem exact_overlap [ContractibleSpace U] [ContractibleSpace V]
    {a : Co X (n + 2)} (ha : Exact a) {b : Co U (n + 1)} {c : Co V (n + 1)}
    (hb : δ b = pull (mvInclUToX U) a) (hc : δ c = pull (mvInclVToX V) a) :
    Exact (pull (mvInclUVToU U V) b + pull (mvInclUVToV U V) c) := by
  obtain ⟨r, hr⟩ := ha
  have hu := exact_contractible (b + pull (mvInclUToX U) r)
    (by rw [δ_add, hb, δ_pull, hr, co_add_self])
  have hv := exact_contractible (c + pull (mvInclVToX V) r)
    (by rw [δ_add, hc, δ_pull, hr, co_add_self])
  have h := (hu.pull (mvInclUVToU U V)).add (hv.pull (mvInclUVToV U V))
  have he : (mvInclUToX U).comp (mvInclUVToU U V) =
      (mvInclVToX V).comp (mvInclUVToV U V) := rfl
  rw [pull_add, pull_add, pull_pull, pull_pull, he, add_add_add_comm, co_add_self, add_zero] at h
  exact h

end TopologyByExample.CWPower
