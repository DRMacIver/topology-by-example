/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Ground
public import TopologyByExample.Forcing.RandomGuess.Tree
public import TopologyByExample.Forcing.CreatureTower.QSet
import TopologyByExample.Forcing.RandomGuess.CodePoset
import all TopologyByExample.Forcing.RandomGuess.CodePoset

/-!
# An uncountable `Q`-set from the points of the stages

Consider the points of the stages of the ground model. For each point take the set of its initial
segments of prescribed lengths. These sets are almost disjoint. If for each set `Y` of indices there
is a set which contains infinitely many of the segments of a point if and only if the index of the
point belongs to `Y`, then there is an uncountable `Q`-set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomGuess.IsGround

open TransitiveModel PartitionForcing PartitionTight CreatureQSet CreatureModel CreatureTower
open Encodable
open BoundedQSet (IsAlmostDisjoint)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {ι r : ZFSet.{u}}
  {U : ZFSet.{u} → Set ℕ}

private theorem uar_line : UAr V fun _ U (k : ℕ) ↦
    ∃ p : ℕ × Str, encode p = k ∧ p.2 = lab (ptX U) p.1 := by
  have h1 : UAr V fun _ U (c : Str) ↦ Pre (row U 2) c := by
    simp only [Pre, row, Set.mem_ofPred_eq]
    uarith [Primrec₂.natPair]
  obtain ⟨Q, hQ, h⟩ : ∃ Q : Set ℕ → Set ℕ → Str → Prop, UAr V Q ∧
    ∀ G U s, Pre (row U 2) s ↔ Q G U s := ⟨_, h1, fun _ _ _ ↦ Iff.rfl⟩
  refine UAr.of_iff (R := fun G U (k : ℕ) ↦ ∃ p : ℕ × Str, encode p = k ∧ Q G U p.2 ∧
    p.2.length = len p.1) ?_ fun G U k ↦ exists_congr fun p ↦ by rw [lab_iff, h G]
  uarith [hQ, primrec_len]

private theorem eventually_index (f : ℕ → ℕ) (n : ℕ) :
    ∀ᶠ k : ℕ in Filter.atTop, ∀ j, k = f j → n ≤ j := by
  obtain ⟨b, hb⟩ := ((Set.finite_lt_nat n).image f).bddAbove
  filter_upwards [Filter.eventually_gt_atTop b] with k hk j hj
  by_contra h
  have := hb ⟨j, Nat.lt_of_not_le h, rfl⟩
  omega

private theorem le_code (j : ℕ) (s : Str) : j ≤ encode (j, s) := by
  rw [encode_prod_val]
  exact Nat.left_le_pair _ _

/-- **The points of the stages give an uncountable `Q`-set**, if all sets of indices are coded. -/
theorem existsQSetIn (h : IsGround V ι r U) (hVW : V ⊆ W) (h1 : aleph1In W = aleph1In V)
    (hc : ∀ Y ∈ W, ∃ B ∈ reals W, ∀ l ∈ aleph1In V,
      l ∈ Y ↔ ∀ n : ℕ, ∃ j ≥ n, encode (j, lab (ptX (U l)) j) ∈ B) : ExistsQSetIn W := by
  have hω := omega_mem (M := V)
  have hw := aleph1In_mem (M := V)
  have hP := powersetIn_mem hω
  have hr := h.mem
  have hrf := isFunction_of_isFunc h.func
  have h0 : (∅ : Set ℕ) ∈ reals V := by
    have : natSet.{u} ∅ = ∅ := (ZFSet.eq_empty _).mpr fun x hx ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp (natSet_subset _ hx)
      exact zfNat_mem_natSet.mp hx
    exact show natSet.{u} ∅ ∈ V from this ▸ empty_mem V
  have h0' : natSet.{u} ∅ ∈ V := h0
  have hur {l : ZFSet.{u}} (hl : l ∈ aleph1In V) : ZFSet.pair l (natSet (U l)) ∈ r :=
    (h.real l hl).2 ▸ pair_apply_mem hrf (by rwa [dom_eq_of_isFunc h.func])
  obtain ⟨P, hPd, hPR⟩ := uar_line (V := V)
  let A := ZFSet.pairSep (fun l k ↦ ∃ v ∈ powersetIn V ZFSet.omega, ZFSet.pair l v ∈ r ∧
    P (natSet ∅) v k) (aleph1In V) ZFSet.omega
  have hA : A ∈ V := pairSep_mem (by zfdef [hPd]) hw hω
  let f (l : ZFSet.{u}) (j : ℕ) : ℕ := encode (j, lab (ptX (U l)) j)
  have key {l : ZFSet.{u}} (hl : l ∈ aleph1In V) (k : ℕ) :
      ZFSet.pair l (zfNat k) ∈ A ↔ ∃ j, k = f l j := by
    have h2 := hPR _ _ h0 (h.real l hl).1 k
    refine pair_mem_pairSep.trans ⟨?_, ?_⟩
    · rintro ⟨-, -, v, -, hv, h3⟩
      obtain rfl := hrf.2 _ _ _ hv (hur hl)
      obtain ⟨m, hm, ⟨j, s⟩, he, hs⟩ := h2.mp h3
      replace hs : s = lab (ptX (U l)) j := hs
      have hm : k = m := by simpa using hm
      exact ⟨j, hm.trans (hs ▸ he).symm⟩
    · rintro ⟨j, rfl⟩
      exact ⟨hl, zfNat_mem_omega _, _, (mem_powersetIn hω).mpr ⟨(h.real l hl).1, natSet_subset _⟩,
        hur hl, h2.mpr ⟨f l j, encodek _, (j, lab (ptX (U l)) j), rfl, rfl⟩⟩
  have hS : IsAlmostDisjoint W A := by
    refine ⟨hVW hA, fun l hl n ↦ ?_, fun l hl l' hl' hne ↦ ?_⟩
    · exact ⟨f l n, le_code _ _, (key (h1 ▸ hl) _).mpr ⟨n, rfl⟩⟩
    rw [h1] at hl hl'
    have hx : ptX (U l) ≠ ptX (U l') := by
      have ho := isOrdinal_aleph1In (M := V)
      rcases (ho.mem hl).mem_trichotomous (ho.mem hl') with hlt | rfl | hlt
      · exact (h.ptX_ne hl' hlt).symm
      · exact (hne rfl).elim
      · exact h.ptX_ne hl hlt
    obtain ⟨m, hm⟩ := Function.ne_iff.mp hx
    filter_upwards [eventually_index (f l) (m + 1)] with k hk hkl hkl'
    obtain ⟨j, rfl⟩ := (key hl k).mp hkl
    obtain ⟨j', he⟩ := (key hl' _).mp hkl'
    obtain ⟨rfl, he⟩ := Prod.mk.inj (encode_injective he)
    have hj := hk j rfl
    have hlt : m < len j := by
      have : j + 1 ≤ len j := Nat.le_mul_of_pos_left _ (Nat.succ_pos _)
      omega
    refine hm ?_
    simpa [lab, seg, hlt] using congrArg (fun s ↦ s[m]?) he
  refine hS.existsQSetIn_of_codes fun Z hZ _ ↦ ?_
  have hY : ZFSet.sep (· ∉ Z) (aleph1In V) ∈ W := sep_mem_of_definable (by zfdef) (hVW hw)
  obtain ⟨B, hB, hBc⟩ := hc _ hY
  have hP {k : ℕ} : zfNat.{u} k ∈ ZFSet.omega \ natSet B ↔ k ∉ B := by
    rw [ZFSet.mem_sdiff, zfNat_mem_natSet, and_iff_right (zfNat_mem_omega k)]
  refine ⟨ZFSet.omega \ natSet B, sdiff_mem omega_mem hB, fun l hl ↦ ?_⟩
  simp only [hP]
  rw [h1] at hl
  have h2 := hBc l hl
  rw [ZFSet.mem_sep, and_iff_right hl] at h2
  rw [← not_iff_not, h2]
  constructor
  · intro h3 h4
    obtain ⟨a, ha⟩ := Filter.eventually_atTop.mp h4
    obtain ⟨j, hj, hjB⟩ := h3 a
    exact ha (f l j) (hj.trans (le_code _ _)) ((key hl _).mpr ⟨j, rfl⟩) hjB
  · intro h3
    by_contra h4
    push Not at h4
    obtain ⟨n, hn⟩ := h4
    refine h3 ?_
    filter_upwards [eventually_index (f l) n] with k hk hkA hkB
    obtain ⟨j, rfl⟩ := (key hl k).mp hkA
    exact hn j (hk j rfl) hkB

end TopologyByExample.Forcing.RandomGuess.IsGround
