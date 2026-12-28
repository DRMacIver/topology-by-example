/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceLabels
import TopologyByExample.Forcing.Constructible.Condensation

/-!
# Bounded formulas for requests and prefix labels

For the block presentation of A. Dow's *Compact C-closed spaces need not be
sequential*, the earlier request bits and the first matching block are readable
from the generic set and the schedule by bounded formulas. Their interpretation
agrees with evaluation by the actual restricted generic filter.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Iteration

open TopologyByExample.Forcing TransitiveModel

/-- Test membership of x in column n of the request at b. -/
def Column (σ G b x : ZFSet.{u}) (n : ℕ) : Prop :=
  ∃ F ∈ ran σ, ZFSet.pair b F ∈ σ ∧
    ∃ z A, ZFSet.pair z A ∈ F ∧ z = ZFSet.pair x (zfNat n) ∧
      ∃ p ∈ A, p ∈ G ∧ dom p ⊆ b

/-- Prefix matching relative to a set of ordinals r representing a branch. -/
def Match (σ G r i b : ZFSet.{u}) : Prop :=
  ∀ x ∈ i, Column σ G b x 0 ↔ x ∈ r

/-- The least request matching a given prefix. -/
def Earliest (κ σ G r i b : ZFSet.{u}) : Prop :=
  b ∈ κ ∧ Match σ G r i b ∧ ∀ a ∈ b, ¬ Match σ G r i a

/-- The column test has only bounded quantifiers. -/
theorem delta_column (s g b x n : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Column (ρ s) (ρ g) (ρ b) (ρ x) n := by
  have hz : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ρ 1 = ZFSet.pair (ρ (x+3)) (zfNat n) := by
    refine (PureDelta0.bex_pair 1 ((PureDelta0.eq 1 (x+5)).and
      (PureDelta0.isNat n 0))).of_iff fun ρ ↦ ?_
    constructor
    · rintro ⟨a, c, he, ha, hc⟩
      simp only [envCons_zero, envCons_succ] at ha hc
      rw [ha, hc] at he
      exact he
    · exact fun h ↦ ⟨_, _, h, rfl, rfl⟩
  exact PureDelta0.bex_ran s ((PureDelta0.pair_mem (b+1) 0 (s+1)).and
    (PureDelta0.bex_pair_mem 0 (hz.and (PureDelta0.bex 0
      ((PureDelta0.mem 0 (g+4)).and (PureDelta0.ball_dom 0 (PureDelta0.mem 0 (b+5))))))))

/-- Bounded definition of matching. -/
theorem delta_match (s g r i b : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Match (ρ s) (ρ g) (ρ r) (ρ i) (ρ b) :=
  PureDelta0.ball i ((delta_column (s+1) (g+1) (b+1) 0 0).iff (PureDelta0.mem 0 (r+1)))

/-- Bounded definition of the prefix assignment. -/
theorem delta_earliest (k s g r i b : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ Earliest (ρ k) (ρ s) (ρ g) (ρ r) (ρ i) (ρ b) :=
  (PureDelta0.mem b k).and ((delta_match s g r i b).and
    (PureDelta0.ball b (delta_match (s+1) (g+1) (r+1) (i+1) 0).not))

namespace Schedule

variable {M : CTM.{u}} (S : Schedule M) {B : Book M} {K : Set ZFSet.{u}}
  {α b x i r : ZFSet.{u}}

/-- A bit of a grid entry, read in any intermediate model, has the intended value. -/
theorem column_iff (hα : B.Index α) (hK : IsGeneric (B.poset hα) K)
    (hb : b ∈ aleph2In M.carrier) (hx : x ∈ aleph1In M.carrier) (n : ℕ) :
    Column S.f (genericSet (B.poset hα) K) b x n ↔
      ZFSet.pair x (zfNat n) ∈ S.entry B K b := by
  have hh : grid M.carrier ∈ M.carrier := prod_mem aleph1In_mem aleph1In_mem
  have hd := fsDomain_mem (M := M.carrier) aleph2In_mem
  have hf := apply_mem_codomain S.func hb
  have hff := ((mem_funsIn hh (cntSubsetsIn_mem hd)).mp hf).2
  have hz : ZFSet.pair x (zfNat n) ∈ grid M.carrier :=
    ZFSet.pair_mem_prod.mpr ⟨hx, omega_subset_aleph1In (zfNat_mem_omega n)⟩
  have hm {p} := mem_fsDomain_iff_dom_subset (p := p) (B.index_mem (B.index_lt hb)) aleph2In_mem
    (B.index_subset (B.index_lt hb))
  rw [entry, fsEvalRel, ZFSet.mem_sep, and_iff_right hz]
  constructor
  · rintro ⟨F, -, hF, z, A, hA, rfl, p, hp, hpg, hpb⟩
    have hk := (mem_genericSet hK.subset).mp hpg
    have hpm := Book.domain_mono B.index_top hα (B.index_subset hα) (hK.subset hk)
    have hpd := hm.mpr ⟨hpm, hpb⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc S.func) hF] at hA
    rw [apply_eq_of_mem (isFunction_of_isFunc hff) hA]
    exact ⟨p, hp, ZFSet.mem_sep.mpr ⟨hpd, hk, hpd⟩⟩
  · rintro ⟨p, hp, hpg⟩
    obtain ⟨hpb, hk, -⟩ := ZFSet.mem_sep.mp hpg
    have hF := pair_apply_mem (isFunction_of_isFunc S.func) ((dom_eq_of_isFunc S.func).symm ▸ hb)
    have hA := pair_apply_mem (isFunction_of_isFunc hff) ((dom_eq_of_isFunc hff).symm ▸ hz)
    exact ⟨_, mem_ran.mpr ⟨_, hF⟩, hF, _, _, hA, rfl, p, hp,
      (mem_genericSet hK.subset).mpr hk, (hm.mp hpb).2⟩

/-- The bounded prefix formula characterizes the actual first request. -/
theorem earliest_iff (hα : B.Index α) (hK : IsGeneric (B.poset hα) K)
    (hi : i ∈ insert (aleph1In M.carrier) (aleph1In M.carrier)) :
    Earliest (aleph2In M.carrier) S.f (genericSet (B.poset hα) K) r i b ↔
      S.First B K r i b := by
  have hm (a) (ha : a ∈ aleph2In M.carrier) :
      Match S.f (genericSet (B.poset hα) K) r i a ↔ S.Matches B K r i a := by
    refine forall_congr' fun x ↦ forall_congr' fun hx ↦ iff_congr ?_ Iff.rfl
    have hx' : x ∈ aleph1In M.carrier := by
      rcases ZFSet.mem_insert_iff.mp hi with rfl | hi'
      · exact hx
      · exact isOrdinal_aleph1In.isTransitive _ hi' hx
    rw [S.column_iff hα hK ha hx' 0, branch, ZFSet.mem_sep, and_iff_right hx']
    rfl
  refine and_congr_right fun hb ↦ and_congr (hm b hb) ?_
  exact forall_congr' fun a ↦ imp_congr_right fun ha ↦
    not_congr (hm a (isOrdinal_aleph2In.isTransitive _ hb ha))

end Schedule

end TopologyByExample.OpenProblems.Resolved.Dow.Iteration
