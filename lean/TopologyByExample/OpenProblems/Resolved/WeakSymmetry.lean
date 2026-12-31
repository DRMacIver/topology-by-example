/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.SetTheory.Cardinal.Pigeonhole
import Mathlib.Topology.Sequences
import Mathlib.Tactic.Linarith

/-!
# A point of weak symmetric continuity for a finite colouring

If the continuum is at least `ℵ_ω`, every finite colouring of the real line has a point
about which there are arbitrarily close symmetric pairs of the same colour.

Suppose instead that each point `z` has a positive rational radius `c z` excluding such
pairs. Construct arbitrarily large finite sets of small increments `d` such that all
the midpoints of `z + 2d` and `z + 2e` have the same radius `c z`. The key to the
induction is bounding the number of possible configurations of size `n` needed for
all functions `c` at once by `ℵ_n`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Filter Cardinal
open TopologyByExample.OpenProblems.EncyclopediaAndHandbook

namespace TopologyByExample.OpenProblems.Resolved.WeakSymmetry

private def Good (c : ℝ → ℚ) (n : ℕ) (z : ℝ) (D : Finset ℝ) : Prop :=
  D.card = n ∧
  (∀ d ∈ D, |d| < (c z : ℝ) / 2 ∧ c (z + d) = c z) ∧
  ∀ d ∈ D, ∀ e ∈ D, d ≠ e → c (z + d + e) = c z

/-- A family of at most `ℵ_n` configurations contains a suitable one for each choice of
positive rational radii. -/
private theorem configurations (hc : (ℵ_ Ordinal.omega0 : Cardinal.{0}) ≤ 𝔠) (n : ℕ) :
    ∃ (A : Type) (z : A → ℝ) (D : A → Finset ℝ), #A ≤ ℵ_ n ∧
      ∀ c : ℝ → ℚ, (∀ x, 0 < c x) → ∃ a, Good c n (z a) (D a) := by
  classical
  induction n with
  | zero =>
    refine ⟨Unit, fun _ ↦ 0, fun _ ↦ ∅, ?_, fun _ _ ↦ ⟨(), by simp [Good]⟩⟩
    simp
  | succ n ih =>
    obtain ⟨A, z, D, hA, h⟩ := ih
    have hlt : (ℵ_ n : Cardinal.{0}) < ℵ_ (n + 1 : ℕ) :=
      aleph_lt_aleph.mpr (by exact_mod_cast Nat.lt_succ_self n)
    have hle : (ℵ_ (n + 1 : ℕ) : Cardinal.{0}) ≤ #ℝ := by
      rw [mk_real]
      exact (aleph_lt_aleph.mpr (Ordinal.natCast_lt_omega0 _)).le.trans hc
    obtain ⟨B, hB⟩ := le_mk_iff_exists_set.mp hle
    refine ⟨A × B × B, fun p ↦ p.2.1.val + z p.1,
      fun p ↦ insert (p.2.2.val - p.2.1.val) (D p.1), ?_, ?_⟩
    · simp only [mk_prod, lift_id, hB]
      exact mul_le_of_le (aleph0_le_aleph _) (hA.trans hlt.le)
        (mul_le_of_le (aleph0_le_aleph _) le_rfl le_rfl)
    intro c hpos
    -- Apply the old family to all translates and remember the configuration, the
    -- radius and a rational locating the translate to within half that radius.
    choose i hi using fun b : B ↦ h (fun x ↦ c (b.val + x)) (fun _ ↦ hpos _)
    let r (b : B) := c (b.val + z (i b))
    choose q hq using fun b : B ↦ exists_rat_btwn (show b.val < b.val + (r b : ℝ) / 2 by
      have : 0 < r b := hpos _
      exact lt_add_of_pos_right _ (by positivity))
    let key (b : B) := (i b, r b, q b)
    have hcard : #(A × ℚ × ℚ) < #B := by
      rw [hB]
      refine lt_of_le_of_lt ?_ hlt
      rw [mk_prod, lift_id, lift_id]
      exact mul_le_of_le (aleph0_le_aleph _) hA (mk_le_aleph0.trans (aleph0_le_aleph _))
    have : Infinite B := Cardinal.infinite_iff.mpr (hB ▸ aleph0_le_aleph _)
    obtain ⟨k, hk⟩ := exists_infinite_fiber key hcard
    have hinf := Set.infinite_coe_iff.mp hk
    obtain ⟨b, hb⟩ := hinf.nonempty
    have him : ((fun y : B ↦ y.val - b.val) '' (key ⁻¹' {k})).Infinite :=
      hinf.image fun _ _ _ _ he ↦ Subtype.ext (sub_left_inj.mp he)
    obtain ⟨_, ⟨y, hy, rfl⟩, hnew⟩ := him.exists_notMem_finset (D (i b))
    have he : key y = key b := Eq.trans hy (Eq.symm hb)
    obtain ⟨hi', hr, hq'⟩ : i y = i b ∧ r y = r b ∧ q y = q b := by simpa [key] using he
    have hr' : c (y.val + z (i b)) = c (b.val + z (i b)) := by simpa [r, hi'] using hr
    have hy' := hi y
    rw [hi'] at hy'
    have hsmall : |y.val - b.val| < (r b : ℝ) / 2 := by
      have h₁ := hq b
      have h₂ := hq y
      rw [hr, hq'] at h₂
      exact abs_lt.mpr ⟨by linarith, by linarith⟩
    refine ⟨(i b, b, y), ?_⟩
    change Good c (n + 1) (b.val + z (i b)) (insert (y.val - b.val) (D (i b)))
    refine ⟨(Finset.card_insert_of_notMem hnew).trans (congrArg Nat.succ (hi b).1), ?_, ?_⟩
    · intro d hd
      rcases Finset.mem_insert.mp hd with rfl | hd
      · refine ⟨hsmall, ?_⟩
        rwa [show b.val + z (i b) + (y.val - b.val) = y.val + z (i b) by abel]
      rw [add_assoc]
      exact (hi b).2.1 d hd
    intro d hd e he hne
    rcases Finset.mem_insert.mp hd with rfl | hd <;>
      rcases Finset.mem_insert.mp he with rfl | he
    · exact (hne rfl).elim
    · rw [show b.val + z (i b) + (y.val - b.val) + e = y.val + (z (i b) + e) by abel]
      exact (hy'.2.1 e he).2.trans hr'
    · rw [show b.val + z (i b) + d + (y.val - b.val) = y.val + (z (i b) + d) by abel]
      exact (hy'.2.1 d hd).2.trans hr'
    rw [add_assoc b.val, add_assoc b.val]
    exact (hi b).2.2 d hd e he hne

private theorem radius {f : ℝ → ℝ} {x : ℝ} (hx : ¬ IsWeaklySymmContAt f x) :
    ∃ r : ℚ, 0 < r ∧ ∀ d : ℝ, d ≠ 0 → |d| < r → f (x + d) ≠ f (x - d) := by
  let S := {d : ℝ | d ≠ 0 ∧ f (x + d) = f (x - d)}
  have h : (0 : ℝ) ∉ closure S := by
    intro h
    obtain ⟨d, hd, hd'⟩ := mem_closure_iff_seq_limit.mp h
    apply hx
    refine ⟨d, fun n ↦ (hd n).1, hd', ?_⟩
    simpa only [funext (fun n ↦ sub_eq_zero.mpr (hd n).2)] using
      (tendsto_const_nhds (x := (0 : ℝ)) (f := atTop (α := ℕ)))
  obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp isClosed_closure.isOpen_compl 0 h
  obtain ⟨q, hq, hq'⟩ := exists_rat_btwn hε
  refine ⟨q, by exact_mod_cast hq, fun d hd hd' he ↦ ?_⟩
  exact hsub (show d ∈ Metric.ball 0 ε by simpa [Real.dist_eq] using hd'.trans hq')
    (subset_closure (show d ∈ S from ⟨hd, he⟩))

/-- **TBE-OP-4719**, negative under `ℵ_ω ≤ 𝔠`. -/
public theorem not_nowhere_weakly_symmetric (hc : (ℵ_ Ordinal.omega0 : Cardinal.{0}) ≤ 𝔠) :
    ¬ NowhereWeaklySymmetricallyContinuousFiniteRange := by
  rintro ⟨f, hf, h⟩
  choose c hpos hdiff using fun x ↦ radius (h x)
  obtain ⟨_, z, D, -, hgood⟩ := configurations hc (hf.toFinset.card + 1)
  obtain ⟨a, ha, hd, hp⟩ := hgood c hpos
  obtain ⟨d, hD, e, hE, hne, heq⟩ :=
    Finset.exists_ne_map_eq_of_card_lt_of_maps_to (f := fun d ↦ f (z a + 2 * d))
      (show hf.toFinset.card < (D a).card by omega)
      (fun _ _ ↦ hf.mem_toFinset.mpr (mem_range_self _))
  apply hdiff (z a + d + e) (d - e) (sub_ne_zero.mpr hne)
  · rw [hp d hD e hE hne]
    obtain ⟨h₁, h₂⟩ := abs_lt.mp (hd d hD).1
    obtain ⟨h₃, h₄⟩ := abs_lt.mp (hd e hE).1
    exact abs_lt.mpr ⟨by linarith, by linarith⟩
  rw [show z a + d + e + (d - e) = z a + 2 * d by ring,
    show z a + d + e - (d - e) = z a + 2 * e by ring]
  exact heq

end TopologyByExample.OpenProblems.Resolved.WeakSymmetry
