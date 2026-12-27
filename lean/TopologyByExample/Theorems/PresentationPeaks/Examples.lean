/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PresentationPeaks.Tracks
public import TopologyByExample.Theorems.PresentationAsphericity.Examples
public import TopologyByExample.Theorems.PresentationConsequences.Euler

/-!
# Two-relator groups detected by leading occurrences

For six three-generator presentations we compute leading occurrence heights
and distinguish two generator images by permutations on three points. The
resulting groups are nonabelian, torsion-free and infinite. Asphericity of
height-two finite spaces with each group is equivalent to Euler number zero.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function

namespace TopologyByExample.PresentationHomology.Peaks

open GroupCert Examples FinitePoset Pi1Cert FiniteT0

/-- Read an integer-coded word on a given alphabet, dropping out-of-range
letters as the group evaluation does. -/
def decode (n : ℕ) : List ℕ → List (Fin n × Bool)
  | [] => []
  | u :: L =>
    if h : u / 2 < n then (⟨u / 2, h⟩, decide (u % 2 = 0)) :: decode n L else decode n L

theorem mk_decode (n : ℕ) (L : List ℕ) : evalWord n L = FreeGroup.mk (decode n L) := by
  induction L with
  | nil => rfl
  | cons u L ih =>
    rw [evalWord_cons, ih, decode, letter]
    by_cases h : u / 2 < n
    · rw [dite_eq_left h, dite_eq_left h]
      by_cases hu : u % 2 = 0
      · rw [ite_eq_left hu, decide_eq_true hu]
        rfl
      · rw [ite_eq_right hu, decide_eq_false hu]
        rfl
    · rw [dite_eq_right h, dite_eq_right h, one_mul]

/-- Word data of a presentation in the form used for counting heights. -/
def words (P : Pres) (j : Fin P.rels.length) : List (Fin P.gens × Bool) :=
  decode P.gens (P.rels.get j)

theorem valid_recipe {P : Pres} (k : Type*) [CommRing k]
    {C : Choice (Fin P.gens) (Fin P.rels.length)} (h : C.Valid (words P)) :
    Injective (boundary k (gen P) (rel P)) :=
  h.injective k (presents P) fun _ ↦ mk_decode _ _

/-- Input for the consequences of the tests in this section. -/
structure Verified (P : Pres) : Prop where
  independent : Injective (boundary ℤ (gen P) (rel P))
  nonabelian : ¬ ∀ a b : P.Group, a * b = b * a
  size : P.gens = P.rels.length + 1

namespace Verified

variable {P : Pres} (h : Verified P)

include h

theorem torsionFree : TorsionFree P.Group := fun _ n hn hg ↦
  (presents P).eq_one_of_isOfFinOrder h.independent
    (isOfFinOrder_iff_pow_eq_one.mpr ⟨n, Nat.pos_of_ne_zero hn, hg⟩)

theorem infinite : Infinite P.Group := by
  by_contra! hfin
  apply h.nonabelian
  intro a b
  rw [(presents P).eq_one_of_isOfFinOrder h.independent (isOfFinOrder_of_finite a),
    one_mul, mul_one]

variable {X : Type} [TopologicalSpace X] [PathConnectedSpace X] {x : X}
    (e : FundamentalGroup X x ≃* P.Group)

include e

theorem group_coordinates :
    TorsionFreeFundamentalGroupSpace X ∧ ¬ FiniteFundamentalGroupSpace X ∧
    ¬ AbelianFundamentalGroupSpace X ∧ ¬ SimplyConnectedSpace X := by
  rw [torsionFreeFundamentalGroupSpace_iff_of_mulEquiv e,
    finiteFundamentalGroupSpace_iff_of_mulEquiv e, abelianFundamentalGroupSpace_iff_of_mulEquiv e,
    simplyConnectedSpace_iff_of_mulEquiv e]
  exact ⟨h.torsionFree, h.infinite.not_finite, h.nonabelian,
    fun _ ↦ h.infinite.not_finite inferInstance⟩

theorem aspherical_iff [PartialOrder X] [Topology.IsUpperSet X]
    [Finite X] [T0Space X] (hh : HeightTwo X) :
    AsphericalSpace X ↔ eulerNumber X = 0 := by
  rw [(presents P).aspherical_iff_euler e h.independent hh, Nat.card_fin, Nat.card_fin, h.size]
  omega

end Verified

/-- Two relators in a single block. -/
def simultaneous (x y z s : ℤ) (i j : Fin 3) (m n : ℤ) : Choice (Fin 3) (Fin 2) where
  weight _ := ![x, y, z]
  block _ := 0
  shift := ![s, 0]
  pivot := ![i, j]
  peak := ![m, n]

/-- A presentation with words abACBc and CCCabaB. -/
def sample0a9d5d5e : Pres := ⟨3, [[0, 2, 1, 5, 3, 4], [5, 5, 5, 0, 2, 0, 3]]⟩

/-- A presentation with words bCBCb and ACBACb. -/
def sample39e5de8d : Pres := ⟨3, [[2, 5, 3, 5, 2], [1, 5, 3, 1, 5, 2]]⟩

/-- A presentation with words ccACCbAb and AbbA. -/
def sample082b4bbc : Pres := ⟨3, [[4, 4, 1, 5, 5, 2, 1, 2], [1, 2, 2, 1]]⟩

/-- A presentation with words CaabbaaCB and bbcabbbac. -/
def sample917c0b5b : Pres :=
  ⟨3, [[5, 0, 0, 2, 2, 0, 0, 5, 3], [2, 2, 4, 0, 2, 2, 2, 0, 4]]⟩

/-- The pair AAbbcBCA and bABa. -/
def hnnPair : Pres := ⟨3, [[1, 1, 2, 2, 4, 3, 5, 1], [2, 1, 3, 0]]⟩

/-- The pair BCCbc and bcAABCa. -/
def nielsenPair : Pres := ⟨3, [[3, 5, 5, 2, 4], [2, 4, 1, 1, 3, 5, 0]]⟩

private theorem by_perm {P : Pres} {R : PermRep} (u v : List ℕ) (h : R.check P = true)
    (hd : 0 < R.deg) (hne : Nat.beq (R.trace (u ++ v) 0) (R.trace (v ++ u) 0) = false) :
    ¬ ∀ a b : P.Group, a * b = b * a :=
  fun hc ↦ PermRep.not_commute h hd hne (hc _ _)

-- Two-bit entries. The permutations (01), (12), (012) and the identity
-- are respectively encoded by 33, 24, 9 and 36.
theorem verified0a9d5d5e : Verified sample0a9d5d5e := by
  refine ⟨valid_recipe ℤ (C := simultaneous 3 (-6) 2 (-1) 0 2 0 (-2)) ?_, ?_, rfl⟩
  · unfold Choice.Valid
    decide +kernel
  · apply by_perm (R := ⟨3, 2, [33, 36, 9], [33, 36, 18]⟩) [0] [4] <;> decide +kernel

theorem verified39e5de8d : Verified sample39e5de8d := by
  refine ⟨valid_recipe ℤ (C := simultaneous (-1) 2 1 0 1 0 0 1) ?_, ?_, rfl⟩
  · unfold Choice.Valid
    decide +kernel
  · apply by_perm (R := ⟨3, 2, [33, 9, 33], [33, 18, 33]⟩) [0] [2] <;> decide +kernel

theorem verified082b4bbc : Verified sample082b4bbc := by
  refine ⟨valid_recipe ℤ (C := simultaneous 1 1 1 (-2) 2 0 1 0) ?_, ?_, rfl⟩
  · unfold Choice.Valid
    decide +kernel
  · apply by_perm (R := ⟨3, 2, [33, 33, 24], [33, 33, 24]⟩) [0] [4] <;> decide +kernel

theorem verified917c0b5b : Verified sample917c0b5b := by
  refine ⟨valid_recipe ℤ (C := simultaneous 4 (-4) 6 (-1) 2 1 (-4) 2) ?_, ?_, rfl⟩
  · unfold Choice.Valid
    decide +kernel
  · apply by_perm (R := ⟨3, 2, [33, 36, 24], [33, 36, 24]⟩) [0] [4] <;> decide +kernel

theorem verifiedHnnPair : Verified hnnPair := by
  refine ⟨valid_recipe ℤ (C := simultaneous 1 3 0 0 2 0 4 2) ?_, ?_, rfl⟩
  · unfold Choice.Valid
    decide +kernel
  · apply by_perm (R := ⟨3, 2, [9, 36, 33], [18, 36, 33]⟩) [0] [4] <;> decide +kernel

/-- Use opposite signs of the b-character for the two blocks. -/
def nielsenWeights : Choice (Fin 3) (Fin 2) where
  weight b := ![0, if b = 0 then -1 else 1, 0]
  block := ![1, 0]
  shift _ := 0
  pivot := ![2, 0]
  peak _ := 0

theorem verifiedNielsenPair : Verified nielsenPair := by
  refine ⟨valid_recipe ℤ (C := nielsenWeights) ?_, ?_, rfl⟩
  · unfold Choice.Valid
    decide +kernel
  · apply by_perm (R := ⟨3, 2, [9, 33, 36], [18, 33, 36]⟩) [0] [2] <;> decide +kernel

end TopologyByExample.PresentationHomology.Peaks
