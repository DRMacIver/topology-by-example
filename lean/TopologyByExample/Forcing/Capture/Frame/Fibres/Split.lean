/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Product
public import TopologyByExample.Forcing.Capture.Frame.Fibres.Blocks

/-!
# Positivity on products of finite powers

After splitting a tuple, freshness of the final block says that the second
tuple is fresh and avoids the range of the first. This extra exclusion is
finite, so positivity over a prefix agrees with ordinary positivity on the
corresponding fibre. Joint positivity requires both tuples to be fresh with
disjoint ranges.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CaptureVertices CaptureTraces

namespace CaptureTraces

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X m n : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- Positivity of a section in the second variable. -/
def SectionPositive (V : Set ZFSet.{u}) [TransitiveModel V] (X n : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (x : ZFSet.{u}) : Prop :=
  Positive V X n (ZFSet.sep (R x) (tuples V X n))

/-- A pair of fresh tuples with disjoint ranges exists over every countable set. -/
def JointPositive (V : Set ZFSet.{u}) [TransitiveModel V] (X m n : ZFSet.{u})
    (R : ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ D ∈ cntSubsetsIn V X, ∃ x ∈ tuples V X m, ∃ y ∈ tuples V X n,
    Distinct m x ∧ CaptureVertices.Avoids m x D ∧ Distinct n y ∧ CaptureVertices.Avoids n y D ∧
    CaptureVertices.Avoids n y (ran x) ∧ R x y

/-- Interchanging the two blocks preserves joint positivity. -/
theorem JointPositive.swap (h : JointPositive V X m n R) (hx : X ∈ V)
    (hm : m ∈ ZFSet.omega) (hn : n ∈ ZFSet.omega) :
    JointPositive V X n m fun y x ↦ R x y := by
  intro D hd
  obtain ⟨x, hx', y, hy, dx, ax, dy, ay, hxy, hr⟩ := h D hd
  refine ⟨_, hy, _, hx', dy, ay, dx, ax, ?_, hr⟩
  intro i hi e
  obtain ⟨j, hj, he⟩ := (CohenSymmetry.range_iff ((mem_tuples hx hn).mp hy)).mp e
  exact hxy _ hj ((CohenSymmetry.range_iff ((mem_tuples hx hm).mp hx')).mpr ⟨_, hi, he.symm⟩)

end CaptureTraces

namespace CaptureFrame.TupleSplit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {X D x t j : ZFSet.{u}} {k l : ℕ}
  {R : ZFSet.{u} → ZFSet.{u} → Prop}

/-- A relation on the two factors read on the single joint power. -/
def pullback (s : TupleSplit V X k l) (R : ZFSet.{u} → ZFSet.{u} → Prop) : ZFSet.{u} :=
  ZFSet.sep (fun t ↦ R (apply s.fst t) (apply s.snd t)) (tuples V X (zfNat (k + l)))

/-- The joint test is Borel. -/
theorem borel (s : TupleSplit V X k l) (h : BorelPair V X (zfNat k) (zfNat l) R) :
    s.pullback R ∈ CaptureTraces.borel V X (zfNat (k + l)) :=
  h _ (zfNat_mem_omega (k + l)) _ _ s.left s.right

private theorem suffix_index (hj : j ∈ zfNat.{u} (k + l)) (hj' : j ∉ zfNat k) :
    ∃ i : Fin l, j = zfNat (k + i.val) := by
  obtain ⟨i, rfl⟩ := index_cases hj
  cases i using Fin.addCases with
  | left i => exact (hj' (index_mem i)).elim
  | right i => exact ⟨i, rfl⟩

/-- The last block avoids every other entry precisely when its own entries are
distinct and its range misses the first block. -/
theorem fresh_iff (s : TupleSplit V X k l) (hx : X ∈ V)
    (ht : t ∈ tuples V X (zfNat (k + l))) :
    FreshBlock (zfNat k) (zfNat (k + l)) t D ↔ Distinct (zfNat l) (apply s.snd t) ∧
      CaptureVertices.Avoids (zfNat l) (apply s.snd t) D ∧
      CaptureVertices.Avoids (zfNat l) (apply s.snd t) (ran (apply s.fst t)) := by
  have hmem (i : Fin l) : zfNat.{u} (k + i.val) ∈ zfNat (k + l) := index_mem (Fin.natAdd k i)
  have hout (i : Fin l) : zfNat.{u} (k + i.val) ∉ zfNat k :=
    fun h ↦ (Nat.le_add_right k i.val).not_gt (zfNat_mem_iff.mp h)
  have htf := (mem_tuples hx (zfNat_mem_omega k)).mp (apply_mem_codomain s.left.func ht)
  constructor
  · intro h
    have hf (i : Fin l) := h _ (hmem i) (hout i)
    refine ⟨fun i hi j hj he ↦ ?_, fun i hi ↦ ?_, fun i hi e ↦ ?_⟩
    · obtain ⟨i, rfl⟩ := index_cases hi
      obtain ⟨j, rfl⟩ := index_cases hj
      rw [s.final _ ht i, s.final _ ht j] at he
      exact congrArg zfNat (Nat.add_left_cancel (zfNat_injective ((hf i).2 _ (hmem j) he)))
    · obtain ⟨i, rfl⟩ := index_cases hi
      rw [s.final _ ht i]
      exact (hf i).1
    obtain ⟨i, rfl⟩ := index_cases hi
    obtain ⟨j, hj, he⟩ := (CohenSymmetry.range_iff htf).mp e
    rw [s.initial _ ht _ hj, s.final _ ht i] at he
    have hj' := zfNat_subset_iff.{u}.mpr (Nat.le_add_right k l) hj
    exact hout i (((hf i).2 _ hj' he.symm).symm ▸ hj)
  rintro ⟨hd, ha, hs⟩ i hi hi'
  obtain ⟨i, rfl⟩ := suffix_index hi hi'
  rw [← s.final _ ht i]
  refine ⟨ha _ (index_mem i), fun j hj e ↦ ?_⟩
  by_cases hj' : j ∈ zfNat k
  · exact (hs _ (index_mem i) ((CohenSymmetry.range_iff htf).mpr
      ⟨j, hj', (s.initial _ ht _ hj').trans e.symm⟩)).elim
  obtain ⟨j, rfl⟩ := suffix_index hj hj'
  have hij := hd _ (index_mem i) _ (index_mem j) (e.trans (s.final _ ht j).symm)
  exact congrArg zfNat (congrArg (k + ·) (zfNat_injective hij))

/-- Positivity over a prefix agrees with positivity of the ordinary section. -/
theorem largeBlock_iff (s : TupleSplit V X k l) (hx : X ∈ V)
    (ht : x ∈ tuples V X (zfNat k)) :
    LargeBlock V X (zfNat k) (zfNat (k + l)) (s.pullback R) x ↔
      SectionPositive V X (zfNat l) R x := by
  have hm := zfNat_mem_omega.{u} k
  constructor
  · intro h D hd hs hc
    obtain ⟨t, hat, he, hf⟩ := h _ ((mem_cntSubsetsIn hx).mpr ⟨hd, hs, hc⟩)
    obtain ⟨ht', hr⟩ := ZFSet.mem_sep.mp hat
    have htx := eq_of_apply_eq ((mem_tuples hx hm).mp (apply_mem_codomain s.left.func ht'))
      ((mem_tuples hx hm).mp ht) ((s.initial _ ht').trans he.symm)
    rw [htx] at hr
    obtain ⟨hdy, hay, -⟩ := (s.fresh_iff hx ht').mp hf
    have hy := apply_mem_codomain s.right.func ht'
    exact ⟨_, hy, hdy, hay, ZFSet.mem_sep.mpr ⟨hy, hr⟩⟩
  intro h D hd
  obtain ⟨hv, hs, hc⟩ := (mem_cntSubsetsIn hx).mp
    (union_exclusions hx hd (tuple_exclusions hx hm ht))
  obtain ⟨y, hy, hdy, hay, hr⟩ := h _ hv hs hc
  obtain ⟨t, ht', rfl, rfl⟩ := s.join _ ht _ hy
  exact ⟨_, ZFSet.mem_sep.mpr ⟨ht', (ZFSet.mem_sep.mp hr).2⟩, s.initial _ ht',
    (s.fresh_iff hx ht').mpr ⟨hdy, hay.mono fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
      hay.mono fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

/-- Joint positivity is ordinary positivity on the concatenated power. -/
theorem jointPositive_iff (s : TupleSplit V X k l) (hx : X ∈ V) :
    JointPositive V X (zfNat k) (zfNat l) R ↔ Positive V X (zfNat (k + l)) (s.pullback R) := by
  constructor
  · intro h D hd hs hc
    obtain ⟨x, htx, y, hty, dx, ax, dy, ay, hxy, hr⟩ :=
      h _ ((mem_cntSubsetsIn hx).mpr ⟨hd, hs, hc⟩)
    obtain ⟨t, ht, rfl, rfl⟩ := s.join _ htx _ hty
    have he := s.initial _ ht
    obtain ⟨dt, at'⟩ := ((s.fresh_iff hx ht).mpr ⟨dy, ay, hxy⟩).whole (he.distinct dx)
      (he.avoids ax)
    exact ⟨_, ht, dt, at', ZFSet.mem_sep.mpr ⟨ht, hr⟩⟩
  intro h D hd
  obtain ⟨hv, hs, hc⟩ := (mem_cntSubsetsIn hx).mp hd
  obtain ⟨t, ht, dt, at', hr⟩ := h _ hv hs hc
  have he := (s.initial _ ht).symm
  have hle := zfNat_subset_iff.{u}.mpr (Nat.le_add_right k l)
  obtain ⟨dy, ay, hxy⟩ := (s.fresh_iff hx ht).mp (.of_distinct dt at')
  exact ⟨_, apply_mem_codomain s.left.func ht, _, apply_mem_codomain s.right.func ht,
    he.distinct (fun _ hi _ hj ↦ dt _ (hle hi) _ (hle hj)), he.avoids (fun _ hi ↦ at' _ (hle hi)),
    dy, ay, hxy, (ZFSet.mem_sep.mp hr).2⟩

end CaptureFrame.TupleSplit

end TopologyByExample.Forcing
