/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.PrincipalCharts

/-!
# The fundamental class of a simplicial sphere

Use the boundary of a simplex. A normalized cochain of the
simplex relative to its boundary can be nonzero only on the
identity simplex. The normalized indicator of one facet has
differential this indicator, so its restriction gives a
nonzero class on the boundary.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

theorem Normal.extend {X Y : SSet.{0}} {n : ℕ} {a : Co X}
    (ha : Normal n a) (f : X ⟶ Y) [Mono f] :
    ∃ b, Normal n b ∧ CellLike.pull f b = a :=
  ⟨normCo (extZero f a), ⟨(ha.pure.ext_zero f).on_normCo, nrm_normCo _⟩, by
    rw [← normCo_pull, pull_extZero, ha.nrm.normCo_eq]⟩

namespace Cell

variable {m p : ℕ}

theorem low_boundary (x : Simplex p _⦋m⦌) (h : m < p) :
    x ∈ (SSet.boundary p).obj _ := by
  by_contra he
  have ht := Fintype.card_le_of_surjective _ ((nonboundary_iff x).mp he)
  simp only [Fintype.card_fin] at ht
  omega

theorem rel_low {a : Co (Simplex p)} (ha : Pure m a)
    (hr : Rel (SSet.boundary p) a) (h : m < p) : a = 0 := by
  funext x
  by_cases hx : x.dim = m
  · exact hr.eval _ (low_boundary _ (hx.trans_lt h))
  · exact ha _ hx

theorem rel_classify {a : Co (Simplex p)} (ha : Normal m a)
    (hr : Rel (SSet.boundary p) a) : a = 0 ∨ m = p ∧ a = fund p := by
  rcases lt_trichotomy m p with h | rfl | h
  · exact Or.inl (rel_low ha.pure hr h)
  · have he {b : Co (Simplex m)} (hb : Normal m b)
        (hs : Rel (SSet.boundary m) b) (ht : a (Op.top m) = b (Op.top m)) : a = b := by
      funext x
      obtain ⟨n, x, rfl⟩ := x.mk_surjective
      by_cases hn : n = m
      · subst n
        by_cases hx : x ∈ (SSet.boundary m).obj _
        · rw [hr.eval _ hx, hs.eval _ hx]
        · rw [eq_top x hx]
          exact ht
      · exact (ha.pure _ hn).trans (hb.pure _ hn).symm
    rcases F_cases (a (Op.top m)) with e | e
    · exact Or.inl (he (Normal.zero _) (Rel.zero _) e)
    · exact Or.inr ⟨rfl, he ⟨pure_fund _, nrm_fund _⟩ (rel_fund _) (e.trans (fund_top _).symm)⟩
  · exact Or.inl (Simplex.high_zero ha.pure ha.nrm h)

end Cell

/-- The boundary model of the m-sphere. -/
abbrev Sphere (m : ℕ) : SSet.{0} := SSet.boundary (m + 1)

namespace Sphere

open Cell

variable {m n : ℕ}

/-- Boundary inclusion. -/
abbrev incl (m : ℕ) : Sphere m ⟶ Simplex (m + 1) := (SSet.boundary (m + 1)).ι

/-- A point of the sphere. -/
def point (m : ℕ) : Simplex 0 ⟶ Sphere m :=
  SSet.yonedaEquiv.symm ⟨Simplex.origin _, low_boundary _ (Nat.succ_pos m)⟩

/-- The chosen ambient primitive of the fundamental cochain. -/
def ambient (m : ℕ) := normCo (facet m)

theorem normal_ambient (m : ℕ) : Normal m (ambient m) :=
  ⟨(pure_facet m).on_normCo, nrm_normCo _⟩

theorem differential (m : ℕ) : d (ambient m) = fund (m + 1) := by
  rw [ambient, d_normCo, d_facet, (nrm_fund _).normCo_eq]

/-- The sphere generator cochain. -/
def generator (m : ℕ) := pull (incl m) (ambient m)

theorem normal (m : ℕ) : Normal m (generator m) := (normal_ambient m).pull _

theorem cycle (m : ℕ) : d (generator m) = 0 := by
  rw [generator, d_pull, differential]
  exact (rel_fund _).restrict

theorem nonzero (hm : 0 < m) : cl (generator m) ≠ 0 := by
  cases m with
  | zero => omega
  | succ m =>
    intro e
    obtain ⟨z, hz, hd⟩ := (normal _).primitive (cycle _) e
    obtain ⟨b, hb, he⟩ := hz.extend (incl (m + 1))
    have hr : Rel (SSet.boundary (m + 2)) (ambient (m + 1) + d b) := by
      change pull (incl _) _ = 0
      rw [map_add, ← d_pull, he, hd, generator, twice_zero]
    have hx := rel_low ((normal_ambient _).add hb.diff).pure hr (Nat.lt_succ_self _)
    have hd' := congrArg d hx
    rw [map_add, differential, d_d, add_zero, map_zero] at hd'
    have ht := fund_top (m + 2)
    rw [hd', Pi.zero_apply] at ht
    exact zero_ne_one ht

end Sphere

end TopologyByExample.CellLike
