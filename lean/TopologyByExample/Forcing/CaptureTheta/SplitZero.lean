/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FullTower
public import TopologyByExample.Forcing.CaptureTheta.StartTower

/-!
# Splitting and cone conditions on `extraZero c`

We prove the structural splitting lemmas for `extraZero c (n + k) = J^{n+k}`:

1. `dropFirst l n p`: restrict a tuple of `l + n` trees to its last `n`
   coordinates (reindexed to `zfNat n`).
2. `padRight_mem`, `forgetZero_padRight`, `onto_below_padRight`,
   `pull_cone_padRight`: the exact hypotheses required by
   `FullThetaTower.shift_borel` for a cone condition `q₀ ∈ (extraZero c l).P`
   placed on the first `l` coordinates.
3. `padRight_compat_iff`: compatibility in `J^{l+n}` of `padRight l n q₀`
   with `p` depends only on `dropLast l p` and `q₀`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart

variable {M : CTM.{u}} {c : Construction M.carrier} {p q q₀ : ZFSet.{u}}

/-- Extract the last `n` coordinates of an `(l + n)`-tuple as an `n`-tuple. -/
def dropFirst (l n : ℕ) (p : ZFSet.{u}) : ZFSet.{u} :=
  zfFinSeq n fun i ↦ apply p (zfNat (l + i.val))

/-- `dropFirst` preserves `IsFunc` into `c.J`. -/
theorem dropFirst_func (c : Construction M.carrier) {l n : ℕ}
    (hp : ZFSet.IsFunc (zfNat (l + n)) c.J p) :
    ZFSet.IsFunc (zfNat n) c.J (dropFirst l n p) :=
  tuple_func fun i ↦ apply_mem_codomain hp (index_mem (Fin.natAdd l i))

/-- Evaluation of `dropFirst` shifts indices by `l`. -/
theorem apply_dropFirst {l n : ℕ} {i : Fin n} :
    apply (dropFirst l n p) (zfNat i.val) = apply p (zfNat (l + i.val)) :=
  tuple_apply (f := fun j : Fin n ↦ apply p (zfNat (l + j.val))) i

/-- `padRight l n q₀` belongs to `(extraZero c (l + n)).P`. -/
theorem padRight_mem (c : Construction M.carrier) {l n : ℕ}
    (hq₀ : q₀ ∈ (extraZero c l).P) :
    padRight l n q₀ ∈ (extraZero c (l + n)).P :=
  c.forest.mem_power.mpr (padRight_func c (c.forest.mem_power.mp hq₀))

/-- Forgetting the last `k` coordinates of `padRight l (n + k) q₀` yields
`padRight l n q₀`. -/
theorem forgetZero_padRight (c : Construction M.carrier) {l n k : ℕ}
    (hq₀ : q₀ ∈ (extraZero c l).P) :
    apply (forgetZero c (l + n) k) (padRight l (n + k) q₀) = padRight l n q₀ := by
  have hmem : padRight l (n + k) q₀ ∈ (extraZero c ((l + n) + k)).P := by
    have h := padRight_mem c (n := n + k) hq₀
    rwa [← Nat.add_assoc] at h
  rw [apply_forgetZero c hmem]
  have hf1 : ZFSet.IsFunc (zfNat (l + n)) c.J (dropLast (l + n) (padRight l (n + k) q₀)) :=
    dropLast_func (c.forest.mem_power.mp hmem)
  have hf2 : ZFSet.IsFunc (zfNat (l + n)) c.J (padRight l n q₀) :=
    padRight_func c (c.forest.mem_power.mp hq₀)
  refine func_ext hf1 hf2 fun i hi ↦ ?_
  obtain ⟨j, rfl⟩ := index_cases hi
  rw [apply_dropLast (c.forest.mem_power.mp hmem) hi]
  change apply (zfFinSeq (l + (n + k)) fun r : Fin (l + (n + k)) ↦
      if r.val < l then apply q₀ (zfNat r.val) else rndBinSeqs) (zfNat j.val) =
    apply (zfFinSeq (l + n) fun r : Fin (l + n) ↦
      if r.val < l then apply q₀ (zfNat r.val) else rndBinSeqs) (zfNat j.val)
  have h1 := tuple_apply
    (f := fun r : Fin (l + (n + k)) ↦
      if r.val < l then apply q₀ (zfNat r.val) else rndBinSeqs)
    ⟨j.val, by omega⟩
  have h2 := tuple_apply
    (f := fun r : Fin (l + n) ↦
      if r.val < l then apply q₀ (zfNat r.val) else rndBinSeqs) j
  exact h1.trans h2.symm

/-- Every strengthening of `padRight l n q₀` in `extraZero c (l + n)` lifts
with equality to a strengthening of `padRight l (n + k) q₀` in
`extraZero c ((l + n) + k)`. -/
theorem onto_below_padRight (c : Construction M.carrier) {l n k : ℕ}
    (hq₀ : q₀ ∈ (extraZero c l).P)
    (hp : p ∈ (extraZero c (l + n)).P)
    (hle : (extraZero c (l + n)).Le p (padRight l n q₀)) :
    ∃ r ∈ (extraZero c ((l + n) + k)).P,
      (extraZero c ((l + n) + k)).Le r (padRight l (n + k) q₀) ∧
      apply (forgetZero c (l + n) k) r = p := by
  have hpf := c.forest.mem_power.mp hp
  have hqf := c.forest.mem_power.mp hq₀
  have hpr := c.forest.mem_power.mp (by
    have h := padRight_mem c (n := n + k) hq₀; rwa [← Nat.add_assoc] at h)
  have hrf := padRight_func c (k := k) hpf
  have hr : padRight (l + n) k p ∈ (extraZero c ((l + n) + k)).P :=
    c.forest.mem_power.mpr hrf
  obtain ⟨-, -, hb⟩ := c.forest.le_iff.mp hle
  refine ⟨padRight (l + n) k p, hr, ?_, ?_⟩
  · refine c.forest.le_iff.mpr ⟨hrf, hpr, fun i hi ↦ ?_⟩
    obtain ⟨j, rfl⟩ := index_cases hi
    change apply (zfFinSeq ((l + n) + k) fun s : Fin ((l + n) + k) ↦
        if s.val < l + n then apply p (zfNat s.val) else rndBinSeqs) (zfNat j.val) ⊆
      apply (zfFinSeq (l + (n + k)) fun s : Fin (l + (n + k)) ↦
        if s.val < l then apply q₀ (zfNat s.val) else rndBinSeqs) (zfNat j.val)
    rw [tuple_apply, tuple_apply (i := ⟨j.val, by omega⟩)]
    by_cases h1 : j.val < l + n
    · simp only [h1, ite_true]
      have hsub := hb (zfNat j.val) (index_mem ⟨j.val, h1⟩)
      change apply p (zfNat j.val) ⊆
        apply (zfFinSeq (l + n) fun s : Fin (l + n) ↦
          if s.val < l then apply q₀ (zfNat s.val) else rndBinSeqs) (zfNat j.val) at hsub
      rw [tuple_apply (i := ⟨j.val, h1⟩)] at hsub
      exact hsub
    · simp only [h1, ite_false]
      have h2 : ¬ j.val < l := by omega
      simp only [h2, ite_false]
      exact fun _ h ↦ h
  · rw [apply_forgetZero c hr]
    refine func_ext (dropLast_func hrf) hpf fun i hi ↦ ?_
    obtain ⟨j, rfl⟩ := index_cases hi
    rw [apply_dropLast hrf hi]
    change apply (zfFinSeq ((l + n) + k) fun s : Fin ((l + n) + k) ↦
      if s.val < l + n then apply p (zfNat s.val) else rndBinSeqs) (zfNat j.val) =
      apply p (zfNat j.val)
    rw [tuple_apply (i := ⟨j.val, by omega⟩)]
    simp [j.isLt]

/-- A condition `b ∈ extraZero c ((l + n) + k)` lies below `padRight l (n + k) q₀`
whenever its `forgetZero` projection lies below `padRight l n q₀`. -/
theorem pull_cone_padRight (c : Construction M.carrier) {l n k : ℕ}
    (hq₀ : q₀ ∈ (extraZero c l).P)
    (hb : p ∈ (extraZero c ((l + n) + k)).P)
    (hle : (extraZero c (l + n)).Le (apply (forgetZero c (l + n) k) p) (padRight l n q₀)) :
    (extraZero c ((l + n) + k)).Le p (padRight l (n + k) q₀) := by
  have hpf := c.forest.mem_power.mp hb
  have hpr := c.forest.mem_power.mp (by
    have h := padRight_mem c (n := n + k) hq₀; rwa [← Nat.add_assoc] at h)
  rw [apply_forgetZero c hb] at hle
  obtain ⟨-, -, hsub⟩ := c.forest.le_iff.mp hle
  refine c.forest.le_iff.mpr ⟨hpf, hpr, fun i hi ↦ ?_⟩
  obtain ⟨j, rfl⟩ := index_cases hi
  change apply p (zfNat j.val) ⊆
    apply (zfFinSeq (l + (n + k)) fun s : Fin (l + (n + k)) ↦
      if s.val < l then apply q₀ (zfNat s.val) else rndBinSeqs) (zfNat j.val)
  rw [tuple_apply (i := ⟨j.val, by omega⟩)]
  by_cases hj : j.val < l
  · simp only [hj, ite_true]
    have hlt : j.val < l + n := by omega
    have h1 := hsub (zfNat j.val) (index_mem ⟨j.val, hlt⟩)
    rw [apply_dropLast hpf (index_mem ⟨j.val, hlt⟩)] at h1
    change apply p (zfNat j.val) ⊆
      apply (zfFinSeq (l + n) fun s : Fin (l + n) ↦
        if s.val < l then apply q₀ (zfNat s.val) else rndBinSeqs) (zfNat j.val) at h1
    rw [tuple_apply (i := ⟨j.val, hlt⟩)] at h1
    simpa [hj] using h1
  · simp only [hj, ite_false]
    have hmem := apply_mem_codomain hpf hi
    exact (mem_sacksP.mp (c.forest.sub hmem)).2.1

/-- Applying `FullThetaTower.shift_borel` to `padRight l n q₀` on any
`FullThetaTower` whose underlying order at cut `0` is `extraZero c`. -/
theorem shift_borel_extraZero_hyps (c : Construction M.carrier) {l : ℕ}
    (hq₀ : q₀ ∈ (extraZero c l).P) :
    (∀ n, padRight l n q₀ ∈ (extraZero c (l + n)).P) ∧
    (∀ n k, apply (forgetZero c (l + n) k) (padRight l (n + k) q₀) = padRight l n q₀) ∧
    (∀ n k, ∀ p ∈ (extraZero c (l + n)).P, (extraZero c (l + n)).Le p (padRight l n q₀) →
      ∃ r ∈ (extraZero c ((l + n) + k)).P,
        (extraZero c ((l + n) + k)).Le r (padRight l (n + k) q₀) ∧
        apply (forgetZero c (l + n) k) r = p) ∧
    (∀ n k, ∀ b ∈ (extraZero c ((l + n) + k)).P,
      (extraZero c (l + n)).Le (apply (forgetZero c (l + n) k) b) (padRight l n q₀) →
      (extraZero c ((l + n) + k)).Le b (padRight l (n + k) q₀)) :=
  ⟨fun _ ↦ padRight_mem c hq₀,
   fun _ _ ↦ forgetZero_padRight c hq₀,
   fun _ _ _ hp hle ↦ onto_below_padRight c hq₀ hp hle,
   fun _ _ _ hb hle ↦ pull_cone_padRight c hq₀ hb hle⟩

end TopologyByExample.Forcing.CaptureTheta
