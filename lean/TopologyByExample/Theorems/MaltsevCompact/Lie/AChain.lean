/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MaltsevCompact.Lie.Integrality
public import TopologyByExample.Theorems.MaltsevCompact.Diagram.Chain

/-!
# Raising and lowering operators on a type-A chain

The operators are indexed by natural numbers below m. A unit chain
has m+1 diagonal positions, numbered from zero to m, and the weight
of a matrix unit is the difference of two diagonal entries.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.MaltsevCompact.Lie

open Matrix NormedSpace
open scoped Matrix.Norms.Frobenius

variable {ι : Type} [Fintype ι] [DecidableEq ι]

attribute [local instance 100] LieRing.ofAssociativeRing

/-- Entries of a standard simple coroot. -/
def mark (i j : ℕ) : ℂ := if i = j then 1 else if i + 1 = j then -1 else 0

/-- The weight of an interval on a simple coroot. -/
def wt (i j k : ℕ) := mark i j - mark i k

theorem wt_single (i j : ℕ) : wt i j (j + 1) = (Diagram.chain i j : ℂ) := by
  unfold wt mark Diagram.chain
  split_ifs <;> first | omega | norm_num

/-- The operators along a unit chain of m simple triples. Values at
indices outside the chain play no role. -/
structure AChain (m : ℕ) (ι : Type) [Fintype ι] [DecidableEq ι] where
  /-- Raising operators. -/
  e : ℕ → Mat ι
  /-- Coroots. -/
  h : ℕ → Mat ι
  sl : ∀ i < m, IsSl2Triple (h i) (e i) (e i)ᴴ
  lower : ∀ i < m, ∀ j < m, i ≠ j → ⁅(e i)ᴴ, e j⁆ = (0 : Mat ι)
  weight : ∀ i < m, ∀ j < m, ⁅h i, e j⁆ = wt i j (j + 1) • e j

namespace AChain

variable {m : ℕ} (R : AChain m ι)

theorem lower_same {i : ℕ} (hi : i < m) : ⁅(R.e i)ᴴ, R.e i⁆ = -R.h i := by
  rw [← lie_skew, (R.sl _ hi).lie_e_f]

theorem lower_inj {i : ℕ} (hi : i < m) {X : Mat ι} {r : ℝ} (hr : 0 < r)
    (h : ⁅R.h i, X⁆ = (r : ℂ) • X) (e : ⁅(R.e i)ᴴ, X⁆ = (0 : Mat ι)) : X = 0 := by
  by_contra hx
  have hp : (R.sl _ hi).symm.HasPrimitiveVectorWith X (-(r : ℂ)) :=
    ⟨hx, by rw [neg_lie, h, neg_smul], e⟩
  obtain ⟨n, hn⟩ := hp.exists_nat
  have he : -r = (n : ℝ) := by
    apply Complex.ofReal_injective
    rw [Complex.ofReal_neg, Complex.ofReal_natCast, hn]
  exact hr.not_ge (neg_nonneg.mp (he.symm ▸ Nat.cast_nonneg n))

theorem raise_weight {i : ℕ} (hi : i < m) {X : Mat ι} {r : ℂ}
    (h : ⁅R.h i, X⁆ = r • X) :
    ⁅R.h i,⁅R.e i, X⁆⁆ = (2 + r) • (⁅R.e i, X⁆ : Mat ι) := by
  rw [leibniz_lie, IsSl2Triple.lie_h_e_smul ℂ (R.sl _ hi),
    h, smul_lie, lie_smul, add_smul]

theorem lower_raise {i : ℕ} (hi : i < m) (X : Mat ι) :
    ⁅(R.e i)ᴴ,⁅R.e i, X⁆⁆ = -⁅R.h i, X⁆ + ⁅R.e i,⁅(R.e i)ᴴ, X⁆⁆ := by
  rw [leibniz_lie, R.lower_same hi, neg_lie]

theorem raise_zero {i : ℕ} (hi : i < m) {X : Mat ι}
    (h : ⁅R.h i, X⁆ = (0 : Mat ι)) (e : ⁅(R.e i)ᴴ, X⁆ = (0 : Mat ι)) :
    ⁅R.e i, X⁆ = (0 : Mat ι) := by
  apply R.lower_inj hi (show (0 : ℝ) < 2 by norm_num)
  · rw [leibniz_lie, IsSl2Triple.lie_h_e_smul ℂ (R.sl _ hi), h,
      smul_lie, lie_zero, add_zero, Complex.ofReal_ofNat]
  · rw [R.lower_raise hi, h, e, lie_zero, neg_zero, zero_add]

end AChain

end TopologyByExample.MaltsevCompact.Lie
