/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.BiconnectedGroups.Boundary
public import TopologyByExample.Spaces.BiconnectedGroups.SparseFamily
public import TopologyByExample.Spaces.BiconnectedGroups.TraceWall
public import TopologyByExample.Spaces.BiconnectedGroups.Exclusion

/-!
# Extending a subgroup across a cut

Suppose the group misses the boundary. An affine copy of the separating parabola
cannot contain the projection of any open part of the boundary chart. At its distinguished
coordinate this follows from density along the wall. Elsewhere the projection has interior.
We can therefore choose continuum many candidates, each forbidden parabola ruling out
only finitely many. The size of the group leaves a candidate for the next generator.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public noncomputable section

open Set Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.BiconnectedGroups

private theorem miss_chart {C : Cut Coordinate (ℝ × ℝ)}
    {H : Space (ℝ × ℝ)} (hsep : ∀ x ∈ H, x ∈ C.left ∨ x ∈ C.right)
    {i : Coordinate} {p : Coordinate → ℝ × ℝ} (hp : p ∉ C.left ∧ p ∉ C.right)
    (x : Coordinate → ℝ × ℝ) (hx : x ∈ H) (hxi : x i = p i)
    (he : ∀ j : ↥(C.essential \ {i}), x j.val = p j.val) : False := by
  have ha : EqOn x p C.essential := by
    intro j hj
    by_cases h : j = i
    · subst j; exact hxi
    · exact he ⟨j, hj, h⟩
  rcases hsep x hx with h | h
  · exact hp.1 (C.left_mem h ha)
  · apply hp.2
    apply C.swap.left_mem h
    rintro j ⟨v, hv, w, hw, hvw⟩
    exact ha (show j ∈ C.essential from ⟨w, hw, v, hv, fun k hk ↦ (hvw k hk).symm⟩)

private theorem sparse_choice {J : Type} [Countable J] {M : Type}
    (H : Space (ℝ × ℝ)) (hH : #H < 𝔠) (j : J → Coordinate) (p : M → Coordinate → ℝ × ℝ)
    (f : (ℕ → Bool) → M)
    (hf : ∀ k, ∀ y : H, ∀ q : ℚ, q ≠ 0 →
      {s | parabola (q • p (f s) (j k) + y.val (j k)) = 0}.Finite) :
    ∃ x, ∀ k, Fresh parabola H (j k) (p x (j k)) := by
  let bad (b : J × H × {q : ℚ // q ≠ 0}) :=
    {s | parabola (b.2.2.val • p (f s) (j b.1) + b.2.1.val (j b.1)) = 0}
  have hsmall : #(J × H × {q : ℚ // q ≠ 0}) < 𝔠 := by
    rw [mk_prod, mk_prod, lift_id, lift_id, lift_id, lift_id]
    exact mul_lt_of_lt aleph0_lt_continuum.le (mk_le_aleph0.trans_lt aleph0_lt_continuum)
      (mul_lt_of_lt aleph0_lt_continuum.le hH (mk_le_aleph0.trans_lt aleph0_lt_continuum))
  have hbig : 𝔠 ≤ #(ℕ → Bool) := by
    rw [mk_arrow, lift_id, lift_id, mk_bool, mk_nat]
    exact le_rfl
  obtain ⟨s, hs⟩ := cardinal_exclusion bad hbig hsmall
    fun b ↦ (hf b.1 b.2.1 _ b.2.2.prop).countable
  exact ⟨f s, fun k y hy q hq ↦ hs (k, ⟨y, hy⟩, ⟨q,hq⟩)⟩

/-- A cut missing a small subgroup containing the seed can be met without changing
the prescribed traces on the parabola in any essential coordinate. -/
theorem parabola_cut (d : ℕ → Coordinate → ℝ × ℝ) (m : Coordinate → ℕ)
    (hd : DenseRange d) (hw : WallDense parabola d m) :
    ∀ H : Space (ℝ × ℝ), #H < 𝔠 → (∀ n, d n ∈ H) →
      ∀ C : Cut Coordinate (ℝ × ℝ), (∀ x ∈ H, x ∈ C.left ∨ x ∈ C.right) →
        ∃ x, x ∉ C.left ∧ x ∉ C.right ∧ ∀ i ∈ C.essential, Fresh parabola H i (x i) := by
  intro H hH hseed C hsep
  obtain ⟨i, hi, hmin⟩ := C.minimal m
  have hc := C.essential_countable hd
  have : Countable C.essential := hc.to_subtype
  obtain ⟨M, _, hmet, hm, s, p, hp, hmiss, hb⟩ := boundary_chart C i hi hc
  have : PerfectSpace M := perfect_chart hi hb
  let u (j : C.essential) (x : M) := p x j.val
  let D (j : C.essential) : Set (ℚ × (ℝ × ℝ)) :=
    {b | b.1 ≠ 0 ∧ ∃ y : H, b.2 = y.val j.val}
  have hcont (j : C.essential) : Continuous (u j) := (continuous_apply _).comp hp
  have havoid (j : C.essential) : ∀ b ∈ D j, ∀ U : Set M, IsOpen U → U.Nonempty →
      ∃ x ∈ U, parabola (b.1 • u j x + b.2) ≠ 0 := by
    rintro ⟨q,z⟩ ⟨hq,y,hy⟩ U ho hn
    change z = y.val j.val at hy
    subst z
    by_cases h : j.val = i
    · obtain rfl : j = ⟨i, hi⟩ := Subtype.ext h
      apply trace_wall d m hw H hseed i (C.essential \ {i}) (by simp)
        (fun k hk ↦ hmin k hk.1) s (u ⟨i, hi⟩) (fun x k ↦ p x k.val)
        (hcont _) hb (fun x ↦ miss_chart hsep (hmiss x)) y q hq U ho hn
    · obtain ⟨w, hw', hfree⟩ :=
        parabola_free H hH j.val _ isOpen_interior (range_open_off hb j h U ho hn)
      obtain ⟨x, hx, rfl⟩ := interior_subset hw'
      exact ⟨x, hx, hfree _ y.prop _ hq⟩
  obtain ⟨f, _, hf⟩ := exists_sparse_family ⟨i,hi⟩ u D hcont (range_nontrivial hb)
    (fun j hj ↦ range_open_off hb j (fun he ↦ hj (Subtype.ext he)))
    (fun _ _ h ↦ h.1) havoid
  obtain ⟨x, hx⟩ := sparse_choice H hH (Subtype.val : C.essential → Coordinate) p f
    (fun j y q hq ↦ hf j (q, y.val j.val) ⟨hq, y, rfl⟩)
  exact ⟨p x, (hmiss x).1, (hmiss x).2, fun j hj ↦ hx ⟨j,hj⟩⟩

end TopologyByExample.BiconnectedGroups
