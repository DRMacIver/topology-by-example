/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.JointPoints.Table
public import TopologyByExample.Forcing.JointPoints.Chain

/-!
# Passing the constraints of a chain to the common table

The two chains have the same labels. For each chain we can therefore find
the stage of insertion of every new label. At an active coordinate the
range splits into an initial part from one condition and a part controlled
at all subsequent steps. A positive part of any old promise is retained,
since all its open sets use only coordinates active at the time it was made.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Joint

open TransitiveModel TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I J A i α U P B r : ZFSet.{u}} {p : ℕ → ZFSet.{u}} {m n : ℕ}

/-- The chain lies in the history and accounts for all the labels of the table. -/
structure Tracks (V : Set ZFSet.{u}) [TransitiveModel V] (I J A r : ZFSet.{u})
    (p : ℕ → ZFSet.{u}) : Prop extends Chain V I J p where
  /-- The chain is part of the history. -/
  member : ∀ n, p n ∈ A
  /-- Every label appears in the chain. -/
  full : ∀ α ∈ len r, ∃ n, α ∈ len (p n)

theorem SmallAt.transfer (hs : SmallAt V i U)
    (he : ∀ x ∈ B, ∃ y ∈ U, apply y i = apply x i) : SmallAt V i B := by
  obtain ⟨W, hw, a, ha, hf, h⟩ := hs
  refine ⟨W, hw, a, ha, hf, fun x hx ↦ ?_⟩
  obtain ⟨y, hy, he⟩ := he x hx
  unfold Has
  rw [← he]
  exact h y hy

theorem Table.inactive (T : Table V I A r) (S : System V I) (hi : i ∈ I)
    (hn : i ∉ coords I A) : SmallAt V i (ran (seq r)) := by
  by_cases h : ∃ α, α ∈ len r
  · obtain ⟨α, hα⟩ := h
    refine (S.small_singleton hi (apply_mem_codomain T.func hα)).transfer fun x hx ↦ ?_
    obtain ⟨β, hβ, rfl⟩ := (in_range T.func).mp hx
    exact ⟨_, ZFSet.mem_singleton.mpr rfl, (T.unused _ hα _ hi hn).trans
      (T.unused _ hβ _ hi hn).symm⟩
  refine (S.small_empty hi).mono fun x hx ↦ ?_
  obtain ⟨α, hα, -⟩ := (in_range T.func).mp hx
  exact (h ⟨α, hα⟩).elim

namespace Tracks

variable (C : Tracks V I J A r p)
include C

theorem insertion (hα : α ∈ len r) (hn : α ∉ len (p n)) :
    ∃ l ≥ n, α ∈ len (p (l + 1)) ∧ α ∉ len (p l) := by
  obtain ⟨k, hk⟩ := C.full α hα
  induction k with
  | zero => exact (hn ((C.below (Nat.zero_le n)).length hk)).elim
  | succ k ih =>
    by_cases h : α ∈ len (p k)
    · exact ih h
    exact ⟨k, Nat.le_of_not_gt fun h ↦ hn ((C.below h).length hk), hk, h⟩

theorem small (T : Table V I A r) (H : Ideal V I J) (hi : i ∈ I)
    (ha : i ∈ active (p m)) : SmallAt V i (ran (seq r)) := by
  obtain ⟨n, hn, U, hu, hs, hh⟩ := C.point m i ha
  obtain ⟨v, -, ho⟩ := (mem_basis H.mem).mp hu
  refine (H.small_union hi (ran_subset_of_isFunc (C.valid n).func)
    ((mem_opens H.mem).mp ho).2.1 ((C.valid n).small _ hi) hs).transfer fun x hx ↦ ?_
  obtain ⟨α, hα, rfl⟩ := (in_range T.func).mp hx
  have hia := (C.below hn).coords ha
  by_cases h : α ∈ len (p n)
  · exact ⟨_, ZFSet.mem_union.mpr (.inl ((in_range (C.valid n).func).mpr ⟨_, h, rfl⟩)),
      T.agree _ (C.member n) α h i hia⟩
  obtain ⟨l, hl, h', h⟩ := C.insertion hα h
  exact ⟨_, ZFSet.mem_union.mpr (.inr (hh l hl α h' h)),
    T.agree _ (C.member (l + 1)) α h' i ((C.below (Nat.le_succ_of_le hl)).coords hia)⟩

theorem avoids (T : Table V I A r) (hu : U ∈ commits (p m))
    (hα : α ∈ len r) (hn : α ∉ len (p m)) : apply (seq r) α ∉ U := by
  obtain ⟨n, hmn, h, -⟩ := C.insertion hα hn
  have hb := C.below (Nat.le_succ_of_le hmn)
  intro hx
  exact hb.avoids U hu α h hn (agree_mem (opens_mono hb.coords ((C.valid m).support hu))
    (fun i hi ↦ (T.agree _ (C.member (n + 1)) α h i hi).symm) hx ((C.valid _).point h))

theorem retained (T : Table V I A r) (H : Ideal V I J) (hp : P ∈ keep (p m)) :
    residual r (p m) P ∈ promises V I J := by
  obtain ⟨n, hn, B, hb, hs, h⟩ := C.promise m P hp
  have hsub : B ⊆ residual r (p m) P := by
    intro U hu
    obtain ⟨hup, he⟩ := mem_residual.mp (hs hu)
    have ho := (C.valid m).sides _ hp hup
    refine mem_residual.mpr ⟨hup, fun α hα hn' ↦ ?_⟩
    by_cases ha : α ∈ len (p n)
    · exact agree_mem (opens_mono (C.below hn).coords ho) (T.agree _ (C.member n) α ha)
        (he α ha hn') (apply_mem_codomain T.func hα)
    obtain ⟨l, hl, ha, hn₂⟩ := C.insertion hα ha
    exact agree_mem (opens_mono (C.below (Nat.le_succ_of_le (le_trans hn hl))).coords ho)
      (T.agree _ (C.member (l + 1)) α ha) (h U hu l hl α ha hn₂) (apply_mem_codomain T.func hα)
  obtain ⟨v, hv, hpV, ho, -⟩ := (mem_promises H.mem).mp ((C.valid m).promise H hp)
  refine (mem_promises H.mem).mpr ⟨v, hv, residual_mem T.mem ((C.valid m).mem H) hpV,
    fun _ h ↦ ho (mem_residual.mp h).1, fun hn ↦ ?_⟩
  obtain ⟨w, hw, hb, ho, hn'⟩ := (mem_promises H.mem).mp hb
  refine hn' (H.down ((mem_basis H.mem).mpr ⟨_, hw, opens_sUnion H.mem hb ho⟩) hn
    fun x hx ↦ ?_)
  obtain ⟨U, hu, hx⟩ := ZFSet.mem_sUnion.mp hx
  exact ZFSet.mem_sUnion.mpr ⟨_, hsub hu, hx⟩

end Tracks

end TopologyByExample.Forcing.CompactPoints.Joint
