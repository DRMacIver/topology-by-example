/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelledPairs.Basis

/-!
# Separating the points of a bad slice

Take the union of the first components at coordinate `k` of all tuples admitted in a slice.
Every point of the bad slice is approximated by these tuples at coordinate `k`, so the union
contains its first component. Its second component misses the union, since the point forms
no crossing pair with such a tuple.

The separator can be computed without the ambient set of points. This matters when passing
between two models along an iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelledPairs

open TransitiveModel

/-- A tuple of length `n` is admitted if it extends `V` and its first `k` entries cross
the respective parameters from `z`. -/
def Admitted (n k z V u : ZFSet.{u}) : Prop :=
  dom u = n ∧ (∀ i ∈ n, apply V i ⊆ apply u i) ∧
    ∀ j ∈ k, OCAOpenPair (basis false) (apply u j) (apply z j)

/-- The separator built from a family of tuples and the parameters for its slice. -/
def separator (W n k z V : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ ∃ u ∈ W, Admitted n k z V u ∧ Left (apply u k) i) ZFSet.omega

variable {M : Set ZFSet.{u}} [TransitiveModel M] {X W n k z V x : ZFSet.{u}}

/-- The separator belongs to any model containing the tuple family and parameters. -/
theorem separator_mem (hW : W ∈ M) (hn : n ∈ M) (hk : k ∈ M) (hz : z ∈ M) (hV : V ∈ M) :
    separator W n k z V ∈ powersetIn M ZFSet.omega := by
  have hA : Definable1 M (Admitted n k z V) := by
    unfold Admitted
    zfdef [definable_ocaOpenPair (basis_mem false) (.apply (.var _) (.var _))
      (.apply (.const hz) (.var _))]
  refine (mem_powersetIn omega_mem).mpr ⟨?_, ZFSet.sep_subset⟩
  unfold separator Left
  exact sep_mem_of_definable (by zfdef [hA]) omega_mem

private theorem admitted_iff {u : ZFSet.{u}} (hW : W ⊆ finSeqs X) (hu : u ∈ W) :
    Admitted n k z V u ↔ ocaInW' X (basis false) W n k z V u := by
  obtain ⟨m, -, hf⟩ := mem_finSeqs.mp (hW hu)
  refine ⟨fun h ↦ ⟨hu, ?_, h.2⟩, fun h ↦ ⟨dom_eq_of_isFunc h.2.1, h.2.2⟩⟩
  rwa [← h.1, dom_eq_of_isFunc hf]

/-- The separator captures every bad point at once. -/
theorem separates_of_bad (hX : X ⊆ omegaFunsIn M) (hW : W ⊆ finSeqs X) (hk : k ∈ n)
    (hx : x ∈ X) (hbad : ocaBadSlicePred X (basis false) W n k z V x) :
    Separates (separator W n k z V) x := by
  have hxf := (mem_omegaFunsIn.mp (hX hx)).2
  have huf {u} (hu : ocaInW' X (basis false) W n k z V u) :=
    (mem_omegaFunsIn.mp (hX (apply_mem_codomain hu.2.1 hk))).2
  intro i hi
  constructor
  · intro ha
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨hs, -, hsx, -⟩ := oca_restrict_omega hxf (zfNat_mem_omega (m + 1))
    obtain ⟨u, hu, ha', hsu⟩ := hbad.1 _ hs hsx
    have he : apply (apply u k) (zfNat m) = apply x (zfNat m) :=
      apply_eq_of_mem (isFunction_of_isFunc (huf ha')) (hsu (pair_mem_restrict.mpr
        ⟨pair_apply_mem_of_isFunc hxf hi, zfNat_mem_iff.mpr (Nat.lt_succ_self m)⟩))
    exact ZFSet.mem_sep.mpr ⟨hi, u, hu, (admitted_iff hW hu).mpr ha', by
      simpa only [Left, he] using ha⟩
  · intro hb hi'
    obtain ⟨-, u, hu, hu', hleft⟩ := ZFSet.mem_sep.mp hi'
    have hu'' := (admitted_iff hW hu).mp hu'
    exact hbad.2 ⟨u, hu, hu'', (openPair_iff (huf hu'') hxf).mpr
      ⟨⟨_, hi, Or.inl ⟨hleft, hb⟩⟩, by simp⟩⟩

end TopologyByExample.Forcing.LabelledPairs
