/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ZeroFlip
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ZeroSeries
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.Cohen.Reals
import TopologyByExample.Crosswalk.AssertDecl

/-!
# One column of the first iterand

Flipping digits fixes every condition in whose support the digits do not occur. A countable set of
conditions uses only countably many columns at an index, so there is a column at this index all of
whose digits can be flipped without moving these conditions. The flips act on the conditions which
decide one digit of the column in the expected way, and a generic filter decides each digit of the
column in exactly one way.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy.Flip

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms

section Model

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I L w p x k i ν n b : ZFSet.{u}}
  (hi : I ∈ V) (hl : L ∈ V) (hw : w ∈ V)

/-- A code is fixed by a flip if no flipped digit occurs in its support. -/
theorem fixed_support (hx : x ∈ (frame hi hl).W)
    (hf : ∀ i ν n b, digitAt (aleph1In V) i ν n b ∈
      Syntax.support (alphabet (aleph1In V) I L) x → ZFSet.pair (ZFSet.pair i ν) n ∉ w) :
    (motion hi hl hw).fn x = x := by
  rw [motion_eq hi hl hw hx]
  refine Syntax.move_fixed fun z hz ↦ ?_
  rcases atom_cases (Syntax.support_sub _ _ hz) with
    ⟨a, ha, rfl⟩ | ⟨j, hj, μ, hv, m, hn, c, hc, rfl⟩
  · exact atom_label _ _ _ ha
  · rw [atom_bit hi hl hw hj hv hn hc, bit, ite_eq_right (hf _ _ _ _ hz)]

/-- The flips act on the lifts of Cohen conditions. -/
theorem move_lift (hp : p ∈ (Zero.poset hi).P) (hn : p ≠ ∅) :
    (motion hi hl hw).fn (Zero.lift (aleph1In V) p) =
      Zero.lift (aleph1In V) (Zero.push (Equiv.refl _) (Zero.toggle w) p) := by
  have h0 : ∅ ∈ aleph1In V := omega_subset_aleph1In ZFSet.omega_zero
  have hA := alphabet_mem aleph1In_mem hi hl
  have hlarge := large hi hl
  have hz := Syntax.ordinal_mem hA h0
  obtain ⟨a, ha⟩ := (ZFSet.eq_empty_or_nonempty p).resolve_left hn
  have ht : Zero.push (Equiv.refl _) (Zero.toggle w) p ≠ ∅ := fun h ↦
    ZFSet.notMem_empty _ (h ▸ (Zero.mem_push _ _).2 ⟨a, ha, rfl⟩)
  have hc := Zero.code_mem hi hl hp
  have hcm := trans (frame hi hl).W_mem hc
  have hlift := Syntax.single hA (Syntax.pair hA hz hc)
  have hm := (Zero.flip_action hi hl hw).move_code hp
  rw [motion_eq hi hl _ hc] at hm
  rw [Zero.lift_ne _ hn, Zero.lift_ne _ ht, motion_eq hi hl _ hlift,
    Syntax.move_single hlarge (pair_mem (empty_mem _) hcm),
    Syntax.move_pair hlarge (empty_mem _) hcm, Syntax.move_ordinal hlarge h0, hm]

/-- The condition which decides one digit of a column. -/
def single (d i ν n b : ZFSet.{u}) : ZFSet.{u} := Zero.lift d {Zero.assignment i ν n b}

theorem single_poset (hk : i ∈ I) (hv : ν ∈ aleph1In V) (hn : n ∈ ZFSet.omega)
    (hb : b ∈ zfNat 2) : {Zero.assignment i ν n b} ∈ (Zero.poset hi).P := by
  refine (Zero.mem_poset hi).2 ⟨fun z hz ↦ ?_, ?_, ?_⟩
  · rw [ZFSet.mem_singleton.1 hz]
    exact Zero.assignment_mem hk hv hn hb
  · simp
  · refine ⟨fun z hz ↦ ⟨_, _, ZFSet.mem_singleton.1 hz⟩, fun x y z hy hz ↦ ?_⟩
    exact (ZFSet.pair_inj.1 ((ZFSet.mem_singleton.1 hy).trans (ZFSet.mem_singleton.1 hz).symm)).2

theorem move_digit (hk : i ∈ I) (hv : ν ∈ aleph1In V) (hn : n ∈ ZFSet.omega) (hb : b ∈ zfNat 2) :
    (motion hi hl hw).fn (single (aleph1In V) i ν n b) =
      single (aleph1In V) i ν n (bit w (ZFSet.pair (ZFSet.pair i ν) n) b) := by
  have hne : ({Zero.assignment i ν n b} : ZFSet.{u}) ≠ ∅ := fun h ↦
    ZFSet.notMem_empty _ (h ▸ ZFSet.mem_singleton.2 rfl)
  rw [single, move_lift hi hl hw (single_poset hi hk hv hn hb) hne]
  refine congrArg (Zero.lift _) (ZFSet.ext fun x ↦ ?_)
  rw [Zero.mem_push]
  constructor
  · rintro ⟨a, ha, rfl⟩
    rw [ZFSet.mem_singleton.1 ha, Zero.change_assignment]
    exact ZFSet.mem_singleton.2 rfl
  intro hx
  exact ⟨_, ZFSet.mem_singleton.2 rfl, (Zero.change_assignment _ _ _ _ _ _).trans
    (ZFSet.mem_singleton.1 hx).symm⟩

/-- Only countably many columns at an index occur in countably many codes. -/
theorem exists_column {C : ZFSet.{u}} (hC : C ∈ V) (hc : IsCountableIn V C)
    (hs : C ⊆ (frame hi hl).W) (hk : k ∈ I) : ∃ ν ∈ aleph1In V, ∀ p ∈ C, ∀ n b,
      digitAt (aleph1In V) k ν n b ∉ Syntax.support (alphabet (aleph1In V) I L) p := by
  have hd := aleph1In_mem (M := V)
  have ho := isOrdinal_aleph1In (M := V)
  have hA := alphabet_mem hd hi hl
  have hkV := trans hi hk
  have hw := omega_mem (M := V)
  have h2 : zfNat.{u} 2 ∈ V := zfNat_mem 2
  have hsup := Syntax.def_support hA
  let Q (t ν : ZFSet.{u}) := ∃ n ∈ ZFSet.omega, ∃ b ∈ zfNat 2, t = digitAt (aleph1In V) k ν n b
  have hQ : Definable2 V Q := by
    unfold Q digitAt digit mark
    zfdef
  have hR : Definable2 V fun p ν ↦
      ∃ t ∈ Syntax.support (alphabet (aleph1In V) I L) p, Q t ν := by
    have h : Definable2 V fun p ν ↦ ∃ S ∈ V, S = Syntax.support (alphabet (aleph1In V) I L) p ∧
        ∃ t ∈ S, Q t ν := by zfdef [hsup, hQ]
    refine h.of_iff fun ρ hρ ↦ ⟨?_, fun h ↦ ⟨_, Syntax.support_mem hA (hρ 0), rfl, h⟩⟩
    rintro ⟨_, _, rfl, h⟩
    exact h
  have hcount := isCountableIn_biUnion hC hd hc hR fun p hp ↦ by
    have hpW := hs hp
    refine isCountableIn_biUnion (Syntax.support_mem hA (trans hC hp)) hd
      (Syntax.support_countable hA hpW) hQ fun t ht ↦ ?_
    by_cases h : ∃ ν ∈ aleph1In V, Q t ν
    · obtain ⟨ν, hν, n, _, b, _, rfl⟩ := h
      refine isCountableIn_of_subset (sep_mem_of_definable (by
        have := trans (Syntax.support_mem hA (trans hC hp)) ht
        zfdef [hQ]) hd) (singleton_mem (trans hd hν)) (fun μ hμ ↦ ?_)
        (isCountableIn_singleton (trans hd hν))
      obtain ⟨_, n', _, b', _, he⟩ := ZFSet.mem_sep.1 hμ
      exact ZFSet.mem_singleton.2 (digitAt_injective ho he).2.1.symm
    · rw [show ZFSet.sep (Q t) (aleph1In V) = ∅ from ZFSet.ext fun μ ↦
        ⟨fun hμ ↦ (h ⟨μ, (ZFSet.mem_sep.1 hμ).1, (ZFSet.mem_sep.1 hμ).2⟩).elim,
          fun hμ ↦ (ZFSet.notMem_empty _ hμ).elim⟩]
      exact isCountableIn_of_mem_aleph1In (omega_subset_aleph1In ZFSet.omega_zero)
  by_contra! hno
  refine not_isCountableIn_aleph1In (M := V) (Eq.subst (motive := IsCountableIn V) ?_ hcount)
  refine ZFSet.ext fun ν ↦ ⟨fun h ↦ (ZFSet.mem_sep.1 h).1, fun h ↦ ?_⟩
  obtain ⟨p, hp, n, b, hb⟩ := hno ν h
  obtain ⟨-, -, hn, hb2⟩ := (digitAt_mem ho).1 (Syntax.support_sub _ _ hb)
  exact ZFSet.mem_sep.2 ⟨h, p, hp, _, hb, n, hn, b, hb2, rfl⟩

end Model

/-! ### The digits decided by a generic filter -/

variable {M : CTM.{u}} {I L k ν β : ZFSet.{u}} {hi : I ∈ M.carrier} {hl : L ∈ M.carrier}
  {θ : Rounds.Rule.{u}} {ξ : ℕ → ZFSet.{u}} (J : Rounds.Series hi hl θ ξ)

/-- A generic filter at a nonempty stage decides each digit of a column in exactly one way. -/
theorem exists_digits (hβ : β ∈ aleph1In M.carrier) (h0 : ∅ ∈ β) {K : Set ZFSet.{u}}
    (hK : IsGeneric (J.cut hβ) K) (hk : k ∈ I) (hv : ν ∈ aleph1In M.carrier) :
    ∃ r, ZFSet.IsFunc ZFSet.omega (zfNat 2) r ∧ ∀ n ∈ ZFSet.omega, ∀ b ∈ zfNat 2,
      (ZFSet.pair n b ∈ r ↔ single (aleph1In M.carrier) k ν n b ∈ K) := by
  have hα : β ∈ insert (frame hi hl).L (frame hi hl).L := ZFSet.mem_insert_of_mem _ hβ
  let E := J.start.embedding hα h0
  have hE {p} (hp : p ∈ (Zero.poset hi).P) := J.start.apply_embedding hα h0 hp
  have hH : IsGeneric (Zero.poset hi) (E.preimage K) := E.preimage_isGeneric hK
  have hκ := prod_mem hi (aleph1In_mem (M := M.carrier))
  obtain ⟨hr, hm⟩ := cohenReal_mem_cantorRealsIn M hκ (ZFSet.pair_mem_prod.2 ⟨hk, hv⟩) hH
  refine ⟨_, (mem_cantorRealsIn.1 hr).2, fun n hn b hb ↦ ?_⟩
  have hp := single_poset hi hk hv hn hb
  have hiff : single (aleph1In M.carrier) k ν n b ∈ K ↔
      {Zero.assignment k ν n b} ∈ E.preimage K := by
    rw [single, ← hE hp]
    exact ⟨fun h ↦ ⟨hp, h⟩, fun h ↦ h.2⟩
  rw [hiff]
  refine ⟨fun h ↦ ?_, fun h ↦ hm _ h n hn b hb (ZFSet.mem_singleton.2 rfl)⟩
  obtain ⟨-, m, hm', c, hc, he, h⟩ := (mem_cohenReal M hκ).1 h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
  obtain ⟨q, hq, hmem⟩ := ZFSet.mem_sUnion.1 h
  have hq' := (mem_genericSet hH.subset).1 hq
  exact hH.upward hq' hp ((cohenPoset_le_iff _).2 ⟨hH.subset hq', hp, fun z hz ↦
    ZFSet.mem_singleton.1 hz ▸ hmem⟩)

assert_standard_axioms fixed_support
assert_standard_axioms move_digit
assert_standard_axioms exists_column
assert_standard_axioms exists_digits

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy.Flip
