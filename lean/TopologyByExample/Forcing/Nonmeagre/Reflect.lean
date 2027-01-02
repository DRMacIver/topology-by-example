/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Nonmeagre.Measures
public import TopologyByExample.Forcing.FiniteHitting.Reflect
import all TopologyByExample.Forcing.AlphaModels.LevelMeasures
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.IndependentSplitting.StageBook

/-!
# Reflecting a nonmeagre family to an early stage

For each good test the reals whose sets of measure codes meet it form
a dense open set. A nonmeagre family therefore supplies a witness for
each table of tests. Close a stage of the iteration under these choices,
and intersect the family with the reals of that stage in the final model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Nonmeagre

open TransitiveModel PartitionTight SummableLaver IndependentSplitting

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W X D I : ZFSet.{u}}

/-- Beyond any prescribed initial segment the side specified by `b` can be full. -/
private theorem exists_full_tail (hX : X ∈ powersetIn V ZFSet.omega) (m b : ℕ) :
    ∃ a ∈ reals V, Agrees (zfNat m) X (natSet a) ∧ ∀ j, m ≤ j → j ∈ side' b a := by
  have hX' := ((mem_powersetIn omega_mem).mp hX).1
  let Y := ZFSet.sep (fun i ↦ (i ∈ zfNat m ∧ i ∈ X) ∨ (i ∉ zfNat m ∧ b.unpair.1 = 0))
    ZFSet.omega
  have hY : Y ∈ V := sep_mem_of_definable (by zfdef) omega_mem
  obtain ⟨a, ha, he⟩ := mem_pow ((mem_powersetIn omega_mem).mpr ⟨hY, ZFSet.sep_subset⟩)
  refine ⟨a, ha, fun i hi ↦ ?_, fun j hj ↦ ?_⟩
  · have hi' := isOrdinal_omega.isTransitive.mem_trans hi (zfNat_mem_omega m)
    simp only [← he, Y, ZFSet.mem_sep, hi, hi', not_true_eq_false, false_and, or_false, true_and]
  · change b.unpair.1 = 0 ↔ j ∈ a
    rw [← zfNat_mem_natSet.{u}, ← he]
    simp only [Y, ZFSet.mem_sep, zfNat_mem_omega, zfNat_mem_iff, hj.not_gt, false_and,
      not_false_eq_true, true_and, false_or]

/-- In each section we impose the hitting requirement only on good tests.
The predicate `P` represents membership in the set of measure codes. -/
private def wins (P : ZFSet.{u} → ZFSet.{u} → Prop) (W X : ZFSet.{u}) : Prop :=
  Good W → ∃ i ∈ W, P i X

variable {P : ZFSet.{u} → ZFSet.{u} → Prop}

/-- The condition on a single test is definable over the model. -/
private theorem wins_definable (hP : Definable2 V P) : Definable2 V (wins P) := by
  have hL := measureRows_mem (V := V)
  unfold wins Good
  zfdef [hP]

variable (hp : ∀ (n : ℕ) (a : Set ℕ), P (zfNat n) (natSet a) ↔ n ∈ hit a)

include hp in
/-- A good test supplies a measure supported beyond the prescribed segment.
It has nonnegative net mass on a side containing all of its support. -/
private theorem wins_dense (W : ZFSet.{u}) (hX : X ∈ powersetIn V ZFSet.omega)
    {m : ZFSet.{u}} (hm : m ∈ ZFSet.omega) :
    ∃ Y ∈ powersetIn V ZFSet.omega, Agrees m X Y ∧ wins P W Y := by
  by_cases hw : Good W
  · obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    obtain ⟨-, b, hb, h⟩ := hw
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
    obtain ⟨i, -, hi, hiW⟩ := h _ (zfNat_mem_omega m)
    obtain ⟨f, rfl, hf⟩ := mem_measureRows.mp hi
    obtain ⟨a, ha, he, ht⟩ := exists_full_tail hX m b
    refine ⟨_, natSet_mem_pow ha, he, fun _ ↦ ⟨_, hiW, (hp _ a).mpr (mem_hit.mpr ?_)⟩⟩
    refine ⟨Nat.zero_lt_one, Nat.zero_lt_one, hf.1, Nat.succ_pos _, ?_⟩
    rw [net_zeroCode, add_zero]
    exact add_nonneg (net_nonneg fun j hj ↦ ht j (hf.2.2 j hj)) (by positivity)
  · exact ⟨X, hX, fun _ _ ↦ Iff.rfl, fun h ↦ (hw h).elim⟩

include hp in
/-- A successful code still works after any change beyond its finite support. -/
private theorem wins_open (hX : X ∈ powersetIn V ZFSet.omega) (h : wins P W X) :
    ∃ m ∈ ZFSet.omega, ∀ Y ∈ powersetIn V ZFSet.omega, Agrees m X Y → wins P W Y := by
  by_cases hw : Good W
  · obtain ⟨x, -, rfl⟩ := mem_pow hX
    obtain ⟨i, hi, hix⟩ := h hw
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hw.1 hi)
    obtain ⟨b, f, rfl, hf⟩ := (hp i x).mp hix
    refine ⟨_, zfNat_mem_omega (f.1.sum + 1), fun Y hY ha _ ↦ ?_⟩
    obtain ⟨y, -, rfl⟩ := mem_pow hY
    refine ⟨_, hi, (hp _ y).mpr (mem_hit.mpr (hf.congr ?_ ?_ ?_))⟩
    · exact fun _ hj ↦ (List.not_mem_nil hj).elim
    · exact fun _ hj ↦ (List.not_mem_nil hj).elim
    · intro j hj
      have hj' := ha _ (zfNat_mem_iff.mpr (Nat.lt_succ_of_le (List.le_sum_of_mem hj)))
      simp only [zfNat_mem_natSet] at hj'
      exact iff_congr Iff.rfl hj'
  · exact ⟨_, zfNat_mem_omega 0, fun _ _ _ h' ↦ (hw h').elim⟩

include hp in
/-- The sequence of dense open sets is itself a set of the model. -/
private theorem exists_wins (hP : Definable2 V P) (hn : NonmeagreIn V I) (hD : D ∈ V) :
    ∃ X ∈ I, ∀ n ∈ ZFSet.omega, wins P (natSection D n) X := by
  let R := powersetIn V ZFSet.omega
  let U := ZFSet.pairSep (fun n X ↦ wins P (natSection D n) X) ZFSet.omega R
  have hw := wins_definable hP
  have hU : U ∈ V := pairSep_mem (by unfold natSection sectionIn; zfdef [hw])
    omega_mem (powersetIn_mem omega_mem)
  have hu : ∀ n ∈ ZFSet.omega, DenseOpen R U n := by
    intro n hno
    constructor
    · intro X hX m hm
      obtain ⟨Y, hY, he, hy⟩ := wins_dense hp (natSection D n) hX hm
      exact ⟨Y, hY, he, pair_mem_pairSep.mpr ⟨hno, hY, hy⟩⟩
    · intro X hX hx
      obtain ⟨m, hm, h⟩ := wins_open hp hX (pair_mem_pairSep.mp hx).2.2
      exact ⟨m, hm, fun Y hY he ↦ pair_mem_pairSep.mpr ⟨hno, hY, h Y hY he⟩⟩
  obtain ⟨X, hX, h⟩ := hn U hU hu
  exact ⟨X, hX, fun n hno ↦ (pair_mem_pairSep.mp (h n hno)).2.2⟩

variable {M : CTM.{u}} {B : Book M} {G : Set ZFSet.{u}}
  (hG : IsGeneric (B.poset B.index_top) G)

/-- Close an early stage under choices of reals from the given family.
Membership in the family is evaluated in the final extension. -/
private theorem exists_catching_stage (hCH : CHIn M.carrier)
    (hI : I ∈ St hG B.index_top) (hi : I ⊆ powersetIn (St hG B.index_top) ZFSet.omega)
    (hn : NonmeagreIn (St hG B.index_top) I) :
    ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier),
      Catches (St hG (B.index_lt hα)) (I ∩ powersetIn (St hG (B.index_lt hα)) ZFSet.omega) := by
  obtain ⟨P, hP, hp⟩ := exists_hit_def (V := St hG B.index_top)
  let Q (D X) := X ∈ I ∧ ∀ n ∈ ZFSet.omega, wins P (natSection D n) X
  have hQ : Definable2 (St hG B.index_top) Q := by
    have hw := wins_definable hP
    unfold Q natSection sectionIn
    zfdef [hw]
  have he : ∀ D ∈ St hG B.index_top, D ⊆ ZFSet.prod ZFSet.omega ZFSet.omega →
      ∃ X ∈ St hG B.index_top, X ⊆ ZFSet.omega ∧ Q D X := by
    intro D hD _
    obtain ⟨X, hX, hx⟩ := exists_wins hp hP hn hD
    exact ⟨X, trans hI hX, ((mem_powersetIn omega_mem).mp (hi hX)).2, hX, hx⟩
  have hω := omega_mem (M := M.carrier)
  have hc := isCountableIn_prod hω hω isCountableIn_omega isCountableIn_omega
  obtain ⟨α, hα, -, h⟩ := FiniteHitting.exists_closed_stage hG hCH (prod_mem hω hω)
    hc hQ he aleph1In_mem_aleph2In
  refine ⟨α, hα, fun D hD hs ↦ ?_⟩
  obtain ⟨X, hX, hx, hXI, hw⟩ := h D hD hs
  obtain ⟨a, rfl⟩ := exists_natSet hx
  refine ⟨a, ZFSet.mem_inter.mpr ⟨hXI, (mem_powersetIn omega_mem).mpr ⟨hX, hx⟩⟩,
    fun n hno hg ↦ ?_⟩
  obtain ⟨i, hi, hip⟩ := hw n hno hg
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hg.1 hi)
  exact ⟨_, hi, zfNat_mem_natSet.mpr ((hp i a).mp hip)⟩

/-- A nonmeagre family in the final extension has a subfamily of size at most
`ℵ₁` consisting of reals from an early stage and catching all tables from
that stage. The subfamily is formed in the final extension. -/
theorem exists_early_catches (hCH : CHIn M.carrier)
    (hI : I ∈ St hG B.index_top) (hi : I ⊆ powersetIn (St hG B.index_top) ZFSet.omega)
    (hn : NonmeagreIn (St hG B.index_top) I) :
    ∃ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), ∃ K ∈ St hG B.index_top, K ⊆ I ∧
      HasInjectionIn (St hG B.index_top) K (aleph1In (St hG B.index_top)) ∧
      K ⊆ powersetIn (St hG (B.index_lt hα)) ZFSet.omega ∧ Catches (St hG (B.index_lt hα)) K := by
  obtain ⟨α, hα, hk⟩ := exists_catching_stage hG hCH hI hi hn
  have hsub := st_mono hG B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα))
  let R := powersetIn (St hG (B.index_lt hα)) ZFSet.omega
  have hR : R ∈ St hG (B.index_lt hα) := powersetIn_mem omega_mem
  have hK := inter_mem hI (hsub hR)
  have hs : I ∩ R ⊆ R := fun _ h ↦ (ZFSet.mem_inter.mp h).2
  refine ⟨α, hα, _, hK, fun _ h ↦ (ZFSet.mem_inter.mp h).1, ?_, hs, hk⟩
  obtain ⟨f, hf, hfi⟩ := chIn_stage hCH B hα (res_gen hG _)
  rw [aleph1_st hG B.index_top, ← aleph1_st hG (B.index_lt hα)]
  exact hasInjectionIn_trans hK (hsub hR) (hsub aleph1In_mem)
    (hasInjectionIn_of_subset hK hs) ⟨f, hsub hf, hfi⟩

end TopologyByExample.Forcing.Nonmeagre
