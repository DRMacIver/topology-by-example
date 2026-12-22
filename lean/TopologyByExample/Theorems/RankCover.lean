/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RankLabels
public import TopologyByExample.Theorems.ConnectednessExtremes

/-!
# Bounded rank words up to translation

A single positive test separates the translates of a word. Two orbits
have representatives with a common tail, which gives a common specialisation.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.RankLabels

variable {G : Type}

/-- A finite prefix and the eventual letter determine the whole word. -/
theorem total_countable [Countable G] : Countable (Total G) := by
  let T (m : ℕ) (g : G) : Set (Total G) := {x | ∀ n ≥ m, x.val n = some g}
  have hc (m : ℕ) (g : G) : (T m g).Countable := by
    let f (x : Total G) (i : Fin m) := x.val i
    refine (mapsTo_univ f _).countable_of_injOn ?_ countable_univ
    intro x hx y hy he
    refine Subtype.ext (funext fun n ↦ ?_)
    rcases lt_or_ge n m with hn | hn
    · exact congrFun he ⟨n, hn⟩
    · exact (hx n hn).trans (hy n hn).symm
  apply countable_univ_iff.mp
  refine (countable_iUnion fun m ↦ countable_iUnion (hc m)).mono fun x _ ↦ ?_
  exact mem_iUnion₂.mpr (tail x)

/-- Positive tests form a countable subbasis over a countable alphabet. -/
theorem total_secondCountable [Countable G] : SecondCountableTopology (Total G) := by
  refine ⟨⟨{s | ∃ n g, s = slice n g}, ?_, rfl⟩⟩
  apply (countable_range fun p : ℕ × G ↦ slice p.1 p.2).mono
  rintro _ ⟨n, g, rfl⟩
  exact ⟨(n, g), rfl⟩

variable [Group G]

/-- Translate all occupied positions by a common group element. -/
def translate (g : G) (x : Word G) : Word G :=
  fun n ↦ (x n).map (g * ·)

theorem translate_valid (g : G) {x : Word G} {m : ℕ} (h : Valid x m) :
    Valid (translate g x) m := by
  obtain ⟨hb, c, l, u, hl, hu, hx⟩ := h
  refine ⟨fun n hn ↦ ?_, fun i ↦ g * c i, l, u, hl, hu, fun n hn ↦ ?_⟩
  · simp [translate, hb n hn]
  · simp only [translate, hx n hn]
    split <;> rfl

instance : MulAction G (Total G) where
  smul g x := ⟨translate g x.val, by
    obtain ⟨m, hm⟩ := x.property
    exact ⟨m, translate_valid g hm⟩⟩
  one_smul x := by
    refine Subtype.ext (funext fun n ↦ ?_)
    change (x.val n).map ((1 : G) * ·) = x.val n
    simp
  mul_smul g h x := by
    refine Subtype.ext (funext fun n ↦ ?_)
    change (x.val n).map (g * h * ·) = ((x.val n).map (h * ·)).map (g * ·)
    cases x.val n <;> simp [mul_assoc]

theorem smul_val (g : G) (x : Total G) (n : ℕ) :
    (g • x).val n = (x.val n).map (g * ·) := rfl

/-- The orbits of bounded rank words under common left translation. -/
abbrev Space (G : Type) [Group G] := Quotient (MulAction.orbitRel G (Total G))

/-- Send a word to its orbit. -/
def project : Total G → Space G := Quotient.mk _

/-- Testing a single position in the constant tail separates all translates. -/
theorem quotient_covering : IsQuotientCoveringMap (project (G := G)) G where
  toIsQuotientMap := isQuotientMap_quotient_mk'
  continuous_const_smul g := by
    apply (continuous_generateFrom_iff (b := {U | ∃ n a, U = slice n a})).mpr
    rintro _ ⟨n, a, rfl⟩
    convert open_slice n (g⁻¹ * a) using 1
    ext x
    change (g • x).val n = some a ↔ x.val n = some (g⁻¹ * a)
    rw [smul_val]
    cases x.val n <;> simp [eq_inv_mul_iff_mul_eq]
  apply_eq_iff_mem_orbit := Quotient.eq''
  disjoint x := by
    obtain ⟨n, a, ha⟩ := tail x
    refine ⟨slice n a, (open_slice n a).mem_nhds (ha n le_rfl), ?_⟩
    rintro g ⟨_, ⟨y, hy, rfl⟩, hg⟩
    change y.val n = some a at hy
    change (g • y).val n = some a at hg
    simpa [smul_val, hy] using hg

theorem project_smul (g : G) (x : Total G) : project (g • x) = project x :=
  quotient_covering.map_smul g

theorem countable [Countable G] : Countable (Space G) := by
  have : Countable (Total G) := total_countable
  exact quotient_covering.surjective.countable

theorem secondCountable [Countable G] : SecondCountableTopology (Space G) := by
  have : SecondCountableTopology (Total G) := total_secondCountable
  exact quotient_covering.isOpenQuotientMap.secondCountableTopology

private theorem specializes_tail (x : Total G) :
    ∃ N, ∀ m ≥ N, project x ⤳ project (point m (1 : G)) := by
  obtain ⟨N, g, hg⟩ := tail x
  refine ⟨N, fun m hm ↦ ?_⟩
  rw [← project_smul g⁻¹ x]
  refine Specializes.map (specializes_iff.mpr ?_) quotient_covering.continuous
  intro n a ha
  rw [point_val] at ha
  split at ha
  · simp [smul_val, hg n (hm.trans ‹m ≤ n›), ← ha]
  · cases ha

/-- A sufficiently late constant tail gives a common specialisation of two orbits. -/
theorem ultraconnected : UltraconnectedSpace (Space G) := by
  apply ultraconnectedSpace_iff_exists_specializes.mpr
  intro x y
  obtain ⟨u, rfl⟩ := quotient_covering.surjective x
  obtain ⟨v, rfl⟩ := quotient_covering.surjective y
  obtain ⟨m, hm⟩ := specializes_tail u
  obtain ⟨n, hn⟩ := specializes_tail v
  exact ⟨_, hm _ (le_max_left m n), hn _ (le_max_right m n)⟩

end TopologyByExample.RankLabels
