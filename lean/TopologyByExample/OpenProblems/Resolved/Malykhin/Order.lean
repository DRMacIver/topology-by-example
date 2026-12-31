/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Internal
public import TopologyByExample.Forcing.HechlerQSet.Step
public import TopologyByExample.Forcing.MixedIteration.Basic
public import TopologyByExample.Forcing.FilterLaver.Step

/-!
# An avoiding order for an ideal on the natural numbers

Use finite stems and forbid successors at each stem by a set in the
ideal. A side assignment may specify its own small set of
forbidden values at every stem. Taking unions gives a common
extension whenever the stems agree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Filling Avoid

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I F φ ψ R O e t K Y : ZFSet.{u}}

variable {P Q : ZFSet.{u} → Prop}

omit [TransitiveModel V] in
theorem positive_mono (h : Positive I P) (hm : ∀ k ∈ ZFSet.omega, P k → Q k) :
    Positive I Q := by
  rintro ⟨Y, hy, ht⟩
  exact h ⟨Y, hy, fun k hk hP ↦ ht k hk (hm k hk hP)⟩

theorem positive_iff (h : IdealIn V I) {X : ZFSet.{u}} (hX : X ∈ V)
    (hs : X ⊆ ZFSet.omega) : Positive I (· ∈ X) ↔ X ∉ I := by
  refine ⟨fun hp hx ↦ hp ⟨X, hx, fun _ _ hk ↦ hk⟩, ?_⟩
  rintro hx ⟨Y, hY, hxy⟩
  exact hx (h.2.2.2.1 _ hY _ hX fun k hk ↦ hxy k (hs hk) hk)

theorem split_positive (h : IdealIn V I) (hp : Positive I P) (hn : ¬ Positive I Q) :
    Positive I fun k ↦ P k ∧ ¬ Q k := by
  obtain ⟨Y, hY, hq⟩ := not_not.mp hn
  rintro ⟨X, hX, hx⟩
  refine hp ⟨_, h.2.2.2.2 _ hX _ hY, fun k hk hk' ↦ ZFSet.mem_union.mpr ?_⟩
  by_cases h' : Q k
  · exact .inr (hq k hk h')
  exact .inl (hx k hk ⟨hk', h'⟩)

theorem positive_often (h : IdealIn V I) (hp : Positive I P) : Often P := by
  by_contra hf
  obtain ⟨m, hm, hb⟩ := not_often hf
  exact hp ⟨m, h.2.2.1 m hm, hb⟩

/-- Side conditions, viewed as tables on the stems. -/
def assignments (V : Set ZFSet.{u}) [TransitiveModel V] (I : ZFSet.{u}) :=
  ZFSet.sep (fun φ ↦ ∀ u ∈ natSeqs.{u}, ¬ Positive I fun k ↦ ZFSet.pair u k ∈ φ)
    (powersetIn V (ZFSet.prod natSeqs ZFSet.omega))

theorem mem_assignments : φ ∈ assignments V I ↔
    φ ∈ V ∧ φ ⊆ ZFSet.prod natSeqs ZFSet.omega ∧
      ∀ u ∈ natSeqs.{u}, ¬ Positive I fun k ↦ ZFSet.pair u k ∈ φ :=
  ZFSet.mem_sep.trans (by rw [mem_powersetIn (prod_mem natSeqs_mem omega_mem), and_assoc])

theorem assignments_mem (hI : I ∈ V) : assignments V I ∈ V := by
  have hs : natSeqs.{u} ∈ V := natSeqs_mem
  exact sep_mem_of_definable (by unfold Positive; zfdef) (powersetIn_mem (prod_mem hs omega_mem))

theorem empty_assignments (h : IdealIn V I) : ∅ ∈ assignments V I :=
  mem_assignments.mpr ⟨empty_mem _, ZFSet.empty_subset _, fun _ _ hp ↦ hp
    ⟨∅, h.2.2.1 _ ZFSet.omega_zero, fun _ _ hk ↦ (ZFSet.notMem_empty _ hk).elim⟩⟩

theorem union_assignments (h : IdealIn V I) (hφ : φ ∈ assignments V I)
    (hψ : ψ ∈ assignments V I) : φ ∪ ψ ∈ assignments V I := by
  obtain ⟨hφV, hφs, hp⟩ := mem_assignments.mp hφ
  obtain ⟨hψV, hψs, hq⟩ := mem_assignments.mp hψ
  refine mem_assignments.mpr ⟨union_mem hφV hψV,
    fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hφs ·) (hψs ·), fun t ht hu ↦ ?_⟩
  exact hp t ht (positive_mono (split_positive h hu (hq t ht))
    fun k _ hk ↦ (ZFSet.mem_union.mp hk.1).resolve_right hk.2)

end TopologyByExample.Forcing.Malykhin
