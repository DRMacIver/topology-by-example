/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
import TopologyByExample.OpenProblems.Resolved.MobiusLower
import TopologyByExample.OpenProblems.Resolved.Basic
import TopologyByExample.Theorems.CoveringDimCountableSum
import Mathlib.Analysis.Quaternion
import Mathlib.Topology.Algebra.Group.Quotient
import Mathlib.Topology.Algebra.Group.Units
import Mathlib.Topology.Algebra.Module.FiniteDimension

/-!
# Compact subsets of coset spaces and covering dimension

There are a Hausdorff topological group `G` with a compact subgroup `H` and a compact subset `F` of
`G ⧸ H` such that the inverse image of `F` in `G` has covering dimension at most one, while `F` does
not (TBE-OP-2419). The group is the product of the plane with countably many copies of the
multiplicative group of the quaternions, and `H` is the group of all sequences of signs. The inverse
image of `F` is a copy of the set of points of an iterated function system on the square, whose maps
glue sixteen squares to a Möbius band that is attached to the boundary of the square.

The problem is Problem 5.11 of the source cited at the statement. The mathematical argument is a
variant of Pontryagin's construction of compacta by repeated gluing of Möbius bands.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Function Filter Topology
open scoped Quaternion

namespace TopologyByExample.OpenProblems.Resolved.Mobius

/-- The group. -/
private abbrev G : Type := Multiplicative (ℝ × ℝ) × (ℕ → ℍ[ℝ]ˣ)

/-- The embedding of the values in the quaternions. -/
private def j : V →ₗ[ℝ] ℍ[ℝ] where
  toFun v := ⟨v.1, v.2.1, v.2.2, 0⟩
  map_add' v w := by ext <;> simp
  map_smul' r v := by ext <;> simp

private theorem continuous_j : Continuous j := j.continuous_of_finiteDimensional

private theorem j_injective : Injective j := by
  intro v w h
  have h1 : v.1 = w.1 := congrArg QuaternionAlgebra.re h
  have h2 : v.2.1 = w.2.1 := congrArg QuaternionAlgebra.imI h
  have h3 : v.2.2 = w.2.2 := congrArg QuaternionAlgebra.imJ h
  exact Prod.ext h1 (Prod.ext h2 h3)

private theorem ne_zero (x : X) (n : ℕ) : j (x.val.2 n) ≠ 0 := by
  obtain ⟨_, k, rfl⟩ := x
  intro h
  have h1 : sg (k n).2 • U (k n).1 (L fun i ↦ (tl (n + 1) k i).1) = 0 :=
    j_injective (h.trans (map_zero j).symm)
  have h2 : sg (k n).2 ≠ 0 := fun h ↦ by
    have := abs_sg (k n).2
    rw [h, abs_zero] at this
    exact zero_ne_one this
  have h3 := (smul_eq_zero.1 h1).resolve_left h2
  generalize L (fun i ↦ (tl (n + 1) k i).1) = q at h3
  have h4 : 1 - hC q = 0 := congrArg Prod.fst h3
  have h5 : hC q • b (sC (k n).1 q) = 0 := congrArg Prod.snd h3
  rw [show hC q = 1 by linarith, one_smul] at h5
  have h6 := norm_b (sC (k n).1 q)
  rw [h5, norm_zero] at h6
  exact zero_ne_one h6

/-- The embedding of the set of points in the group. -/
private noncomputable def emb (x : X) : G :=
  (Multiplicative.ofAdd x.val.1.val, fun n ↦ Units.mk0 (j (x.val.2 n)) (ne_zero x n))

private theorem continuous_emb : Continuous emb := by
  refine Continuous.prodMk ?_ (continuous_pi fun n ↦ Units.continuous_iff.2 ⟨?_, ?_⟩)
  · exact continuous_ofAdd.comp (continuous_subtypeVal.comp
      (continuous_fst.comp continuous_subtypeVal))
  · exact continuous_j.comp ((continuous_apply n).comp (continuous_snd.comp continuous_subtypeVal))
  · have h : Continuous fun x : X ↦ (j (x.val.2 n))⁻¹ :=
      (continuous_j.comp ((continuous_apply n).comp
        (continuous_snd.comp continuous_subtypeVal))).inv₀ fun x ↦ ne_zero x n
    exact h

private theorem emb_injective : Injective emb := by
  intro x y h
  refine Subtype.ext (Prod.ext (Subtype.ext ?_) (funext fun n ↦ j_injective ?_))
  · exact Multiplicative.ofAdd.injective (congrArg Prod.fst h)
  · exact congrArg Units.val (congrFun (congrArg Prod.snd h) n)

/-- The signs in the group of units. -/
private def se (e : Bool) : ℍ[ℝ]ˣ := if e then 1 else -1

private theorem se_mul (e e' : Bool) : se e * se e' = se (e == e') := by
  cases e <;> cases e' <;> simp [se]

private theorem se_comm (e : Bool) (u : ℍ[ℝ]ˣ) : u * se e = se e * u := by
  cases e <;> simp [se]

private theorem se_val (e : Bool) (v : V) : j (sg e • v) = j v * (se e : ℍ[ℝ]) := by
  cases e <;> simp [se, sg]

/-- The sequences of signs in the group. -/
private def seq (h : ℕ → Bool) : G := (1, fun n ↦ se (h n))

private theorem seq_mul (h h' : ℕ → Bool) : seq h * seq h' = seq fun n ↦ h n == h' n :=
  Prod.ext (one_mul 1) (funext fun n ↦ se_mul (h n) (h' n))

private theorem seq_true : seq (fun _ ↦ true) = 1 := rfl

private theorem seq_comm (h : ℕ → Bool) (g : G) : g * seq h = seq h * g :=
  Prod.ext ((mul_one g.1).trans (one_mul g.1).symm) (funext fun n ↦ se_comm (h n) (g.2 n))

/-- The subgroup of the sequences of signs. -/
private def H : Subgroup G where
  carrier := range seq
  mul_mem' := by
    rintro _ _ ⟨h, rfl⟩ ⟨h', rfl⟩
    exact ⟨_, (seq_mul h h').symm⟩
  one_mem' := ⟨_, seq_true⟩
  inv_mem' := by
    rintro _ ⟨h, rfl⟩
    refine ⟨h, eq_inv_of_mul_eq_one_left ?_⟩
    rw [seq_mul, ← seq_true]
    simp

private instance : H.Normal := by
  refine ⟨?_⟩
  rintro _ ⟨h, rfl⟩ g
  rw [seq_comm, mul_inv_cancel_right]
  exact ⟨h, rfl⟩

private theorem isCompact_H : IsCompact (H : Set G) := by
  refine isCompact_range (continuous_const.prodMk (continuous_pi fun n ↦ ?_))
  exact (continuous_of_discreteTopology (f := se)).comp (continuous_apply n)

private theorem emb_act (h : ℕ → Bool) (x : X) : emb ⟨act h x,
    act_mem h x.property⟩ = emb x * seq h :=
  Prod.ext (mul_one _).symm (funext fun n ↦ Units.ext (se_val (h n) (x.val.2 n)))

/-- TBE-OP-2419: for a compact subgroup `H` of a topological group and a compact subset `F` of the
coset space, the covering dimension of `F` can be larger than that of its inverse image. -/
public theorem op2419 : ¬ QagtPartQ2.ArhangelskiiCosetSpaceCompactSubsetDimLePreimage := by
  intro hyp
  have hX : CompactSpace X := isCompact_iff_compactSpace.1 isCompact_X
  have hcl : IsClosed (H : Set G) := isCompact_H.isClosed
  let q : G → G ⧸ H := QuotientGroup.mk
  have hq : IsQuotientMap q := QuotientGroup.isQuotientMap_mk H
  have hqe (g g' : G) : q g = q g' ↔ g⁻¹ * g' ∈ H := QuotientGroup.eq
  let F : Set (G ⧸ H) := range (q ∘ emb)
  have hF : IsCompact F := isCompact_range (hq.continuous.comp continuous_emb)
  have hpre : q ⁻¹' F = range emb := by
    refine Subset.antisymm ?_ ?_
    · rintro g ⟨x, hx⟩
      obtain ⟨h, hh⟩ := (hqe (emb x) g).1 hx
      exact ⟨_, (emb_act h x).trans (by rw [hh, mul_inv_cancel_left])⟩
    · rintro _ ⟨x, rfl⟩
      exact ⟨x, rfl⟩
  have hdim : CoveringDimLe 1 (q ⁻¹' F : Set G) := by
    rw [hpre]
    exact DimBasic.coveringDimLe_iff.2 (PolishSpaces.coveringDimLe_range
      (continuous_emb.isClosedEmbedding emb_injective).isEmbedding
      (DimBasic.coveringDimLe_iff.1 coveringDimLe_X))
  let e : X → F := rangeFactorization (q ∘ emb)
  have he : Continuous e := (hq.continuous.comp continuous_emb).subtype_mk _
  refine not_coveringDimLe (e := e) (he.isClosedMap.isQuotientMap he rangeFactorization_surjective)
    (fun h x ↦ ?_) (fun x y hxy ↦ ?_)
    (hyp G H (G ⧸ H) q 1 inferInstance inferInstance isCompact_H hq hqe F hF hdim)
  · refine Subtype.ext ((hqe _ _).2 ?_)
    rw [emb_act, mul_inv_rev, inv_mul_cancel_right]
    exact H.inv_mem ⟨h, rfl⟩
  · obtain ⟨h, hh⟩ := (hqe (emb x) (emb y)).1 (congrArg Subtype.val hxy)
    have h1 : emb y = emb x * seq h := by rw [hh, mul_inv_cancel_left]
    have h2 : (emb y).1 = (emb x).1 := (congrArg Prod.fst h1).trans (mul_one _)
    exact (Subtype.ext (Multiplicative.ofAdd.injective h2)).symm

end TopologyByExample.OpenProblems.Resolved.Mobius
