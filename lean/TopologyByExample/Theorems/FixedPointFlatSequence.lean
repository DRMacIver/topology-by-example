/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointFlatStep

/-!
# Disjunction by a backwards sequence of coordinate steps

Given a motion carrying the next family off the obstacle, pull the
obstacle's chart back along its endpoint. A single coordinate step
then clears the present family. Working backwards in this way avoids
any need for estimates on how later motions amplify earlier errors.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology

namespace TopologyByExample.FixedPointIndex

variable {m l : ℕ} {X P : Type} [MetricSpace X] [TopologicalSpace P] [CompactSpace P]
local notation "V" => (Fin m → ℝ)
variable {e f : (Fin m → ℝ) → X} {L D : Set (Fin m → ℝ)} {O : Set X} {a ε : ℝ}

/-- Install the coordinate changes starting with the last one. The
target is disjoint at the start of this induction. After each step,
the preceding family is carried off the same obstacle. -/
theorem flat_sequence (he : IsOpenEmbedding e) (hf : IsOpenEmbedding f)
    (hl : IsCompact L) (hL : OnFlats l L) (hd : IsCompact D) (ho : IsOpen O)
    (hs : e '' D ⊆ O) (ha : 0 < a) (hε : 0 < ε)
    (hext : ExtendsWithBound e D O a (ε / 2))
    (p : ℕ → P → V) (hp : ∀ i, Continuous (p i))
    (heq : ∀ i : Fin m, ∀ x j, j ≠ i → p (i.val + 1) x j = p i x j)
    (hsmall : ∀ i : Fin m, ∀ x, dist (p (i.val + 1) x i) (p i x i) ≤ a)
    (hD : ∀ i : Fin m, ∀ x y, dist y (p i x) ≤ a → y ∈ D)
    (hbad : ∀ i : Fin m, ∃ B : Set V, B.Finite ∧ (B = ∅ ∨ FlatDisjunction X m 1 l) ∧
      ∀ x y, (∀ j, j ≠ i → p i x j = p i y j) → x ≠ y → p (i.val + 1) x ∈ B)
    (hmiss : ∀ x, e (p m x) ∉ f '' L) :
    ∃ H ∈ Isotopy.supportedIn O, (∀ t x, dist (H.map t x) x ≤ m * ε) ∧
      ∀ x, H.map 1 (e (p 0 x)) ∉ f '' L := by
  have aux (n k : ℕ) (hn : k + n = m) :
      ∃ H ∈ Isotopy.supportedIn O, (∀ t x, dist (H.map t x) x ≤ n * ε) ∧
        ∀ x, H.map 1 (e (p k x)) ∉ f '' L := by
    induction n generalizing k with
    | zero =>
      have h : k = m := by omega
      subst k
      exact ⟨Isotopy.refl _, Isotopy.refl_mem_supportedIn _,
        fun _ x ↦ (dist_self x).trans_le (by simp), hmiss⟩
    | succ n ih =>
      let i : Fin m := ⟨k, by omega⟩
      obtain ⟨R, hR, hr, hr'⟩ := ih (k + 1) (by omega)
      let g := (R.map 1).symm ∘ f
      have hg : IsOpenEmbedding g := (R.map 1).symm.isOpenEmbedding.comp hf
      have hnext (x) : e (p (k + 1) x) ∉ g '' L := by
        rintro ⟨y, hy, hy'⟩
        exact hr' x ⟨y, hy, (R.map 1).symm_apply_eq.mp hy'⟩
      obtain ⟨B, hb, hline, hB⟩ := hbad i
      have hB' : ∀ x y, (∀ j, j ≠ i → p (k + 1) x j = p (k + 1) y j) →
          x ≠ y → p (k + 1) x ∈ B := by
        intro x y hxy
        exact hB x y fun j hj ↦ (heq i x j hj).symm.trans ((hxy j hj).trans (heq i y j hj))
      obtain ⟨F, hF, hfd, hfe⟩ := flat_step he hg hl hL hd ho hs i (hp k) (hp (k + 1))
        (heq i) hnext hb hB' hline ha (hsmall i) (hD i) hε hext
      refine ⟨F.trans R, Isotopy.trans_mem_supportedIn hF hR, fun t x ↦ ?_, fun x ↦ ?_⟩
      · rw [Nat.cast_succ, add_mul, one_mul]
        exact (dist_triangle _ (F.map t x) _).trans (add_le_add (hr t _) (hfd t x).le)
      rintro ⟨y, hy, hy'⟩
      exact hfe x ⟨y, hy, (R.map 1).symm_apply_eq.mpr hy'⟩
  exact aux m 0 (zero_add m)

end TopologyByExample.FixedPointIndex
