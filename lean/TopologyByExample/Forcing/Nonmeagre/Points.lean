/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Nonmeagre.Measures
public import TopologyByExample.Forcing.Nonmeagre.Splitting
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.CreatureQSet.Primitive

/-!
# Simultaneous splitting by point measures

Given a sequence of infinite sets, consider the point measures on each
set beyond each bound, for both choices of side. These form a countable
family of good tests. The error `1 / 3` forces a successful point to lie
on the prescribed side, so a real meeting these tests splits all the sets.

The point measure calculation is adapted from `AlphaModels.StringSplitting`,
written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Nonmeagre

open TransitiveModel PartitionTight SummableLaver Encodable CreatureQSet

variable {V : Set ZFSet.{u}} [TransitiveModel V] {K I : ZFSet.{u}}

/-- A family catching tables also catches every definable family indexed by a
countable set of the model. The family of witnesses need not belong to `V`. -/
theorem Catches.countable (h : Catches V K) (hI : I ∈ V) (hc : IsCountableIn V I)
    {W : ZFSet.{u} → ZFSet.{u}} (hW : DefTerm V (fun ρ ↦ W (ρ 0))) :
    ∃ a : Set ℕ, natSet a ∈ K ∧ ∀ x ∈ I, Good (W x) → ∃ i ∈ W x, i ∈ natSet (hit a) := by
  obtain ⟨e, he, hi⟩ := hc
  let D := ZFSet.pairSep (fun n i ↦ ∃ x ∈ I, ZFSet.pair x n ∈ e ∧ i ∈ W x)
    ZFSet.omega ZFSet.omega
  have hD : D ∈ V := pairSep_mem (by zfdef [hW]) omega_mem omega_mem
  have hs : D ⊆ ZFSet.prod ZFSet.omega ZFSet.omega := by
    intro z hz
    obtain ⟨n, hn, i, hi, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩
  obtain ⟨a, ha, ht⟩ := h D hD hs
  refine ⟨a, ha, fun x hx hg ↦ ?_⟩
  obtain ⟨n, hxn, -⟩ := hi.1.2 x hx
  have hn := (ZFSet.pair_mem_prod.mp (hi.1.1 hxn)).2
  have heq : natSection D n = W x := by
    ext i
    unfold D
    rw [mem_natSection, pair_mem_pairSep]
    constructor
    · rintro ⟨-, -, -, y, hy, hyn, hiy⟩
      exact hi.2 y hy x hx n hn hyn hxn ▸ hiy
    · exact fun h ↦ ⟨hg.1 h, hn, hg.1 h, x, hx, hxn, h⟩
  rw [← heq] at hg ⊢
  exact ht n hn hg

/-- A point measure successful with error `1 / 3` chooses a point on the given side. -/
private theorem mem_of_lin {j : ℕ} {x : Set ℕ} (h : Lin zeroCode zeroCode ([j], 1) 3 x) :
    j ∈ x := by
  by_contra hj
  have h := h.2.2.2.2
  norm_num [net, zeroCode, side, hj] at h

/-- Test all tails of all rows, on both sides, by point measures. -/
theorem Catches.omegaSplittingIn (h : Catches V K) : OmegaSplittingIn V K := by
  intro D hD hd
  have hw := omega_mem (M := V)
  have hc := isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega
  have hp : Primrec₂ (fun c j : ℕ ↦ Nat.pair (Nat.pair c 2) (encode (([j], 1) : Code))) :=
    Primrec₂.natPair.comp (Primrec₂.natPair.comp .fst (.const 2))
      (Primrec.encode.comp (Primrec.pair (Primrec.list_cons.comp .snd (.const [])) (.const 1)))
  obtain ⟨π, hπ, hpi⟩ := exists_graph_of_primrec (V := V) hp
  let W (t : ZFSet.{u}) := ZFSet.sep (fun i ↦
    ∃ n ∈ ZFSet.omega, ∃ m ∈ ZFSet.omega, ∃ c ∈ ZFSet.omega,
      t = ZFSet.pair n (ZFSet.pair m c) ∧ ∃ j ∈ ZFSet.omega,
        m ∈ j ∧ ZFSet.pair n j ∈ D ∧ ZFSet.pair (ZFSet.pair c j) i ∈ π) ZFSet.omega
  have mem {n m c i : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hm : m ∈ ZFSet.omega)
      (hc : c ∈ ZFSet.omega) : i ∈ W (ZFSet.pair n (ZFSet.pair m c)) ↔
      i ∈ ZFSet.omega ∧ ∃ j ∈ ZFSet.omega,
        m ∈ j ∧ ZFSet.pair n j ∈ D ∧ ZFSet.pair (ZFSet.pair c j) i ∈ π := by
    refine ZFSet.mem_sep.trans (and_congr_right fun _ ↦ ?_)
    constructor
    · rintro ⟨n', -, m', -, c', -, he, h⟩
      obtain ⟨hn', he'⟩ := ZFSet.pair_inj.mp he
      obtain ⟨hm', hc'⟩ := ZFSet.pair_inj.mp he'
      subst n' m' c'
      exact h
    · exact fun h ↦ ⟨n, hn, m, hm, c, hc, rfl, h⟩
  obtain ⟨a, ha, hall⟩ := h.countable (prod_mem hw (prod_mem hw hw))
    (isCountableIn_prod hw (prod_mem hw hw) isCountableIn_omega hc) (W := W)
    (by unfold W; zfdef)
  refine ⟨natSet a, ha, fun n hn ↦ ?_⟩
  have key (c : ℕ) (m : ZFSet.{u}) (hm : m ∈ ZFSet.omega) :
      ∃ j ∈ ZFSet.omega, m ∈ j ∧ ZFSet.pair n j ∈ D ∧ j ∈ natSet (side' (Nat.pair c 2) a) := by
    have hc := zfNat_mem_omega.{u} c
    have hg : Good (W (ZFSet.pair n (ZFSet.pair m (zfNat c)))) := by
      refine ⟨ZFSet.sep_subset, _, zfNat_mem_omega (Nat.pair c 2), fun k hk ↦ ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
      obtain ⟨j, hj, hkj, hnj⟩ := hd n hn _ (zfNat_mem_omega (max m k))
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      have hlt := zfNat_mem_iff.mp hkj
      refine ⟨_, zfNat_mem_omega _, mem_measureRows.mpr ⟨([j], 1), rfl, one_pos, le_rfl, ?_⟩,
        (mem hn (zfNat_mem_omega m) hc).mpr ⟨zfNat_mem_omega _, _, zfNat_mem_omega j,
          zfNat_mem_iff.mpr ((le_max_left _ _).trans_lt hlt), hnj, (hpi _ _ _).mpr rfl⟩⟩
      intro i hi
      obtain rfl := List.mem_singleton.mp hi
      exact ((le_max_right _ _).trans_lt hlt).le
    obtain ⟨i, hi, hiB⟩ := hall _ (ZFSet.pair_mem_prod.mpr
      ⟨hn, ZFSet.pair_mem_prod.mpr ⟨hm, hc⟩⟩) hg
    obtain ⟨hi, j, hj, hmj, hnj, hji⟩ := (mem hn hm hc).mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain rfl := (hpi _ _ _).mp hji
    have hl := mem_hit.mp (zfNat_mem_natSet.mp hiB)
    rw [Nat.unpair_pair] at hl
    exact ⟨_, zfNat_mem_omega j, hmj, hnj, zfNat_mem_natSet.mpr (mem_of_lin hl)⟩
  constructor
  · simpa only [side'_zero] using key 0
  · intro m hm
    obtain ⟨j, hj, hmj, hnj, hj'⟩ := key 1 m hm
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    rw [side'_one, zfNat_mem_natSet] at hj'
    exact ⟨_, zfNat_mem_omega j, hmj, hnj, fun h ↦ hj' (zfNat_mem_natSet.mp h)⟩

end TopologyByExample.Forcing.Nonmeagre
