/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.ProjectionCCC
public import TopologyByExample.Forcing.CaptureTraces.Positive

/-!
# The base extra-vertex orders `Θ_{0, n} = J^n`

At cut `0` of the iteration of `notes/forcing/eight-models/extensions.md`,
the auxiliary forcing order with `n` extra vertices is `c.forest.power n`
(`J^n`). We formalize:

1. `extraZero c n := c.forest.power n` and `extraZero_ccc`.
2. `forgetZero c n k`: the internal function graph projecting `J^{n+k}`
   onto `J^n` by restricting to the first `n` coordinates, with
   `hasProjection_extraZero : HasProjection (extraZero c n) (extraZero c (n + k)) _`.
3. `permZero c n σ`: the vertex-permutation automorphism of `J^n` induced
   by any `σ : Equiv.Perm (Fin n)`.
4. `extraZero_compat_ensures`: the base-case quotient link connecting
   `positives V c.X (zfNat k)` to `J^k` via `ensures_of_positive` and
   `positive_inter`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V]
  {c : Construction M.carrier} {p q r A B : ZFSet.{u}}

/-- The base extra-vertex forcing order `Θ_{0, n} = J^n` at cut `0`. -/
def extraZero (c : Construction M.carrier) (n : ℕ) : ForcingPoset M.carrier :=
  c.forest.power n

/-- `extraZero c n` satisfies the countable chain condition. -/
theorem extraZero_ccc (c : Construction M.carrier) (n : ℕ) :
    HasCCC M.carrier (extraZero c n) :=
  c.ccc n

/-- Restrict a tuple of `n + k` trees to its first `n` coordinates. -/
def dropLast (n : ℕ) (p : ZFSet.{u}) : ZFSet.{u} :=
  restrict p (zfNat n)

/-- `dropLast` preserves `IsFunc` from `zfNat (n + k)` to `zfNat n`. -/
theorem dropLast_func {n k : ℕ} {J : ZFSet.{u}} (hp : ZFSet.IsFunc (zfNat (n + k)) J p) :
    ZFSet.IsFunc (zfNat n) J (dropLast n p) := by
  have hsub : zfNat.{u} n ⊆ zfNat (n + k) := by
    intro i hi
    obtain ⟨j, rfl⟩ := index_cases hi
    exact index_mem (Fin.castAdd k j)
  refine ⟨fun z hz ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨hzm, i, hi, y, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (hp.1 hzm)).2⟩
  · obtain ⟨y, hy, hu⟩ := hp.2 i (hsub hi)
    exact ⟨y, pair_mem_restrict.mpr ⟨hy, hi⟩, fun _ he ↦ hu _ (pair_mem_restrict.mp he).1⟩

/-- Evaluation of `dropLast` agrees with the original tuple on `zfNat n`. -/
theorem apply_dropLast {n k : ℕ} {J i : ZFSet.{u}}
    (hp : ZFSet.IsFunc (zfNat (n + k)) J p) (hi : i ∈ zfNat n) :
    apply (dropLast n p) i = apply p i := by
  have hsub : zfNat.{u} n ⊆ zfNat (n + k) := by
    intro x hx
    obtain ⟨j, rfl⟩ := index_cases hx
    exact index_mem (Fin.castAdd k j)
  exact apply_restrict (isFunction_of_isFunc hp) ((dom_eq_of_isFunc hp).symm ▸ hsub hi) hi

/-- The internal graph of the projection `J^{n+k} → J^n`. -/
def forgetZero (c : Construction M.carrier) (n k : ℕ) : ZFSet.{u} :=
  ZFSet.pairSep (fun p q ↦ q = dropLast n p) (extraZero c (n + k)).P (extraZero c n).P

/-- `forgetZero` is an element of `M.carrier`. -/
theorem forgetZero_mem (c : Construction M.carrier) (n k : ℕ) :
    forgetZero c n k ∈ M.carrier := by
  have hnm : zfNat.{u} n ∈ M.carrier := trans omega_mem (zfNat_mem_omega n)
  exact pairSep_mem (by unfold dropLast; zfdef) (extraZero c (n + k)).P_mem (extraZero c n).P_mem

/-- `forgetZero` is a total function from `extraZero c (n + k)` to `extraZero c n`. -/
theorem forgetZero_func (c : Construction M.carrier) (n k : ℕ) :
    ZFSet.IsFunc (extraZero c (n + k)).P (extraZero c n).P (forgetZero c n k) := by
  refine ⟨Filling.pairSep_subset, fun p hp ↦ ?_⟩
  have hpf := c.forest.mem_power.mp hp
  have hd := c.forest.mem_power.mpr (dropLast_func hpf)
  refine ⟨dropLast n p, Filling.pair_mem_pairSep.mpr ⟨hp, hd, rfl⟩, fun q hq ↦ ?_⟩
  exact (Filling.pair_mem_pairSep.mp hq).2.2

/-- Applying `forgetZero` gives `dropLast`. -/
theorem apply_forgetZero (c : Construction M.carrier) {n k : ℕ}
    (hp : p ∈ (extraZero c (n + k)).P) :
    apply (forgetZero c n k) p = dropLast n p :=
  apply_eq_of_mem (isFunction_of_isFunc (forgetZero_func c n k))
    (Filling.pair_mem_pairSep.mpr ⟨hp, c.forest.mem_power.mpr
      (dropLast_func (c.forest.mem_power.mp hp)), rfl⟩)

/-- Pad a tuple of `n` trees with `k` copies of the full tree `rndBinSeqs`. -/
def padRight (n k : ℕ) (p : ZFSet.{u}) : ZFSet.{u} :=
  zfFinSeq (n + k) fun i ↦
    if i.val < n then apply p (zfNat i.val) else rndBinSeqs

/-- Padding preserves `IsFunc` into `c.J`. -/
theorem padRight_func (c : Construction M.carrier) {n k : ℕ}
    (hp : ZFSet.IsFunc (zfNat n) c.J p) :
    ZFSet.IsFunc (zfNat (n + k)) c.J (padRight n k p) :=
  tuple_func fun i ↦ by
    split_ifs with h
    · exact apply_mem_codomain hp (index_mem ⟨i.val, h⟩)
    · exact c.forest.full

/-- Glue a strengthened prefix `p ∈ J^n` onto the tail of `q ∈ J^{n+k}`. -/
def gluePair (n k : ℕ) (p q : ZFSet.{u}) : ZFSet.{u} :=
  zfFinSeq (n + k) fun i ↦
    if i.val < n then apply p (zfNat i.val) else apply q (zfNat i.val)

/-- Gluing preserves `IsFunc` into `c.J`. -/
theorem gluePair_func (c : Construction M.carrier) {n k : ℕ}
    (hp : ZFSet.IsFunc (zfNat n) c.J p) (hq : ZFSet.IsFunc (zfNat (n + k)) c.J q) :
    ZFSet.IsFunc (zfNat (n + k)) c.J (gluePair n k p q) :=
  tuple_func fun i ↦ by
    split_ifs with h
    · exact apply_mem_codomain hp (index_mem ⟨i.val, h⟩)
    · exact apply_mem_codomain hq (index_mem i)

/-- Forgetting the last `k` extra vertices at cut `0` is a forcing projection
`J^{n+k} → J^n`. -/
theorem hasProjection_extraZero (c : Construction M.carrier) (n k : ℕ) :
    HasProjection (extraZero c n) (extraZero c (n + k)) (forgetZero c n k) where
  mem := forgetZero_mem c n k
  func := forgetZero_func c n k
  map_one := by
    rw [apply_forgetZero c (extraZero c (n + k)).one_mem_P]
    refine func_ext (dropLast_func (c.forest.mem_power.mp (extraZero c (n + k)).one_mem_P))
      (c.forest.mem_power.mp (extraZero c n).one_mem_P) fun i hi ↦ ?_
    obtain ⟨j, rfl⟩ := index_cases hi
    rw [apply_dropLast (c.forest.mem_power.mp (extraZero c (n + k)).one_mem_P) hi]
    exact (tuple_apply (f := fun _ : Fin (n + k) ↦ rndBinSeqs) (Fin.castAdd k j)).trans
      (tuple_apply (f := fun _ : Fin n ↦ rndBinSeqs) j).symm
  mono := fun q₁ hq₁ q₂ hq₂ hle ↦ by
    rw [apply_forgetZero c hq₁, apply_forgetZero c hq₂]
    obtain ⟨hf₁, hf₂, hb⟩ := c.forest.le_iff.mp hle
    refine c.forest.le_iff.mpr ⟨dropLast_func hf₁, dropLast_func hf₂, fun i hi ↦ ?_⟩
    obtain ⟨j, rfl⟩ := index_cases hi
    rw [apply_dropLast hf₁ hi, apply_dropLast hf₂ hi]
    exact hb (zfNat j.val) (index_mem (Fin.castAdd k j))
  onto := fun p hp ↦ by
    have hpf := c.forest.mem_power.mp hp
    have hpad : padRight n k p ∈ (extraZero c (n + k)).P :=
      c.forest.mem_power.mpr (padRight_func c hpf)
    refine ⟨padRight n k p, hpad, ?_⟩
    rw [apply_forgetZero c hpad]
    refine func_ext (dropLast_func (padRight_func c hpf)) hpf fun i hi ↦ ?_
    obtain ⟨j, rfl⟩ := index_cases hi
    rw [apply_dropLast (padRight_func c hpf) hi]
    change apply (zfFinSeq (n + k) fun r : Fin (n + k) ↦
      if r.val < n then apply p (zfNat r.val) else rndBinSeqs)
      (zfNat (Fin.castAdd k j).val) = apply p (zfNat j.val)
    rw [tuple_apply]
    simp [j.isLt]
  lift := fun q hq p hp hle ↦ by
    have hqf := c.forest.mem_power.mp hq
    have hpf := c.forest.mem_power.mp hp
    rw [apply_forgetZero c hq] at hle
    obtain ⟨-, -, hb⟩ := c.forest.le_iff.mp hle
    have hgf := gluePair_func c hpf hqf
    have hg := c.forest.mem_power.mpr hgf
    refine ⟨gluePair n k p q, hg, ?_, ?_⟩
    · refine c.forest.le_iff.mpr ⟨hgf, hqf, fun i hi ↦ ?_⟩
      obtain ⟨j, rfl⟩ := index_cases hi
      change apply (zfFinSeq (n + k) fun r : Fin (n + k) ↦
        if r.val < n then apply p (zfNat r.val) else apply q (zfNat r.val))
        (zfNat j.val) ⊆ apply q (zfNat j.val)
      rw [tuple_apply]
      split_ifs with hj
      · have heq := hb (zfNat j.val) (index_mem ⟨j.val, hj⟩)
        rw [apply_dropLast hqf (index_mem ⟨j.val, hj⟩)] at heq
        exact heq
      · exact fun _ h ↦ h
    · rw [apply_forgetZero c hg]
      refine c.forest.le_iff.mpr ⟨dropLast_func hgf, hpf, fun i hi ↦ ?_⟩
      obtain ⟨j, rfl⟩ := index_cases hi
      rw [apply_dropLast hgf hi]
      change apply (zfFinSeq (n + k) fun r : Fin (n + k) ↦
        if r.val < n then apply p (zfNat r.val) else apply q (zfNat r.val))
        (zfNat (Fin.castAdd k j).val) ⊆ apply p (zfNat j.val)
      rw [tuple_apply]
      simp [j.isLt]

/-- Permute the `n` coordinates of a tuple in `J^n`. -/
def permTuple (n : ℕ) (σ : Equiv.Perm (Fin n)) (p : ZFSet.{u}) : ZFSet.{u} :=
  zfFinSeq n fun i ↦ apply p (zfNat (σ i).val)

/-- `permTuple` preserves `IsFunc` into `J`. -/
theorem permTuple_func {n : ℕ} {J : ZFSet.{u}} (σ : Equiv.Perm (Fin n))
    (hp : ZFSet.IsFunc (zfNat n) J p) :
    ZFSet.IsFunc (zfNat n) J (permTuple n σ p) :=
  tuple_func fun i ↦ apply_mem_codomain hp (index_mem (σ i))

/-- `permTuple` is a forcing automorphism of `extraZero c n`. -/
theorem permTuple_mono (c : Construction M.carrier) {n : ℕ} (σ : Equiv.Perm (Fin n))
    (hp : (extraZero c n).Le p q) :
    (extraZero c n).Le (permTuple n σ p) (permTuple n σ q) := by
  obtain ⟨hf₁, hf₂, hb⟩ := c.forest.le_iff.mp hp
  refine c.forest.le_iff.mpr ⟨permTuple_func σ hf₁, permTuple_func σ hf₂, fun i hi ↦ ?_⟩
  obtain ⟨j, rfl⟩ := index_cases hi
  change apply (zfFinSeq n fun r ↦ apply p (zfNat (σ r).val)) (zfNat j.val) ⊆
    apply (zfFinSeq n fun r ↦ apply q (zfNat (σ r).val)) (zfNat j.val)
  rw [tuple_apply, tuple_apply]
  exact hb (zfNat (σ j).val) (index_mem (σ j))

/-- Base-case quotient link: at cut `0`, every positive Borel trace on `c.X^k`
selects a condition in `J^k` ensuring positivity, and compatibility in `J^k`
implies positivity of the intersection. -/
theorem extraZero_quotient_link (c : Construction M.carrier) (k : ℕ)
    (hA : A ∈ positives M.carrier c.X (zfNat k)) :
    ∃ p ∈ (extraZero c k).P, Ensures c (zfNat k) p A := by
  obtain ⟨p, hp, he⟩ := ensures_of_positive c (zfNat_mem_omega k)
    (mem_positives.mp hA).1 (mem_positives.mp hA).2
  exact ⟨p, c.forest.mem_power.mpr (ZFSet.mem_funs.mp hp), he⟩

/-- Compatibility in `extraZero c k` implies positivity of the intersection
of ensured Borel sets. -/
theorem extraZero_compat_positive (c : Construction M.carrier) (k : ℕ)
    (hp : p ∈ (extraZero c k).P) (hq : q ∈ (extraZero c k).P)
    (hA : Ensures c (zfNat k) p A) (hB : Ensures c (zfNat k) q B)
    (hc : (extraZero c k).Compat p q) :
    Positive M.carrier c.X (zfNat k) (A ∩ B) :=
  positive_inter (zfNat_mem_omega k) hA hB
    ((c.forest.compat_iff (c.forest.mem_power.mp hp) (c.forest.mem_power.mp hq)).mp hc)

end TopologyByExample.Forcing.CaptureTheta
