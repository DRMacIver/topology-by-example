/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CompleteDivergenceTest

/-!
# Stability of the exit reads under restriction

In A. Dow's *Compact C-closed spaces need not be sequential*, the order at the
end of a block reads only splits already made. We prove that the recursive
exit evaluations along this branch agree with those in the final extension.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Dow.Vote

open TopologyByExample.Forcing TransitiveModel Iteration Slots

variable {M : CTM.{u}} (D : Plan M) {B : Book M} {G K : Set ZFSet.{u}}
  {α β i j a b r s Y : ZFSet.{u}}

/-- The internal branch formula reads the scheduled branch. -/
theorem path_eq (hα : B.Index α) (hK : IsGeneric (B.poset hα) K) (hb : b ∈ aleph2In M.carrier) :
    path (aleph1In M.carrier) D.S.f (genericSet (B.poset hα) K) b = D.S.branch B K b := by
  ext x
  rw [path, Schedule.branch, ZFSet.mem_sep, ZFSet.mem_sep]
  refine and_congr_right fun hx ↦ ?_
  exact D.S.column_iff hα hK hb hx 0

/-- Evaluate the step at the slot given by the first matching block. -/
theorem step_iff (hα : B.Index α) (hK : IsGeneric (B.poset hα) K) (hj : j ∈ aleph1In M.carrier)
    (ha : D.S.First B K r j a) :
    step D.S.f D.L D.e D.A (genericSet (B.poset hα) K) r i j Y ↔
      i = j ∨ Active i j ∧ ∃ s ∈ ran D.e,
        Split.Occurs D.e (slot (aleph1In M.carrier) a j) K s ∧ Opposite D.A i j Y r s := by
  have he : (genericSet (B.poset hα) K).toSet = K := by
    ext p
    exact mem_genericSet hK.subset
  have hj' := ZFSet.mem_insert_of_mem (aleph1In M.carrier) hj
  have hf (x) := D.S.earliest_iff (r := r) (b := x) hα hK hj'
  unfold step
  rw [he]
  refine or_congr Iff.rfl (and_congr_right fun _ ↦ ?_)
  constructor
  · rintro ⟨_, β, hβ, x, _, rfl, rfl, hx, hs⟩
    obtain ⟨hx', -, rfl⟩ := (D.layout _ _ _).mp hβ
    have heq := D.S.first_eq B ((hf x).mp ⟨hx', hx⟩) ha (fun _ _ ↦ Iff.rfl)
    rwa [heq] at hs
  · intro hs
    exact ⟨_, _, (D.layout _ _ _).mpr ⟨ha.1, hj', rfl⟩, a, j, rfl, rfl, ((hf a).mpr ha).2, hs⟩

/-- A list at an earlier slot occurs in the final filter exactly when it
occurs in the prefix. -/
theorem occurs_res {e : ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)
    (hα : α ∈ aleph2In M.carrier) (hβ : β ∈ α) :
    Split.Occurs e β (B.res G α) s ↔ Split.Occurs e β G s := by
  constructor
  · rintro ⟨p, hp, ξ, hx, hs⟩
    exact ⟨p, hp.1, ξ, hx, hs⟩
  · rintro ⟨p, hp, ξ, hx, hs⟩
    exact ⟨_, Book.restrict_mem_res B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα))
      hG hp, ξ, pair_mem_restrict.mpr ⟨hx, hβ⟩, hs⟩

/-- All the individual steps on the branch of a block are already fixed
by the time its promise stage is reached. -/
theorem stable (hG : IsGeneric (B.poset B.index_top) G) (hb : b ∈ aleph2In M.carrier)
    (hr : D.S.branch B G b = r) (hα : α ∈ aleph2In M.carrier)
    (he : α = slot (aleph1In M.carrier) b (aleph1In M.carrier))
    (hK : IsGeneric (B.poset (B.index_lt hα)) (B.res G α)) (hj : j ∈ aleph1In M.carrier) :
    step D.S.f D.L D.e D.A (genericSet (B.poset (B.index_lt hα)) (B.res G α)) r i j Y ↔
      step D.S.f D.L D.e D.A (genericSet (B.poset B.index_top) G) r i j Y := by
  obtain ⟨a, ha, hab⟩ := D.S.first_of_match B (i := j) (r := r) (G := G) hb
    (fun x _ ↦ by rw [hr])
  have hba : b ⊆ α := B.subset_of_mem (B.index_lt hα) (he ▸ after hb isOrdinal_aleph1In)
  have ha' := (D.S.first_res B (G := G) (r := r) (i := j) hα ha.1
    (fun _ hx ↦ hba (hab hx))).mpr ha
  have hlt : slot (aleph1In M.carrier) a j ∈ α := by
    rw [he]
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In.mem ha.1)
      (isOrdinal_aleph2In.mem hb) with h | rfl | h
    · exact Slots.earlier h hb (ZFSet.mem_insert_of_mem _ hj) isOrdinal_aleph1In
    · exact increasing (isOrdinal_aleph1In.mem hj) isOrdinal_aleph1In hj
    · exact (ZFSet.mem_irrefl _ (hab h)).elim
  rw [step_iff D (B.index_lt hα) hK hj ha', step_iff D B.index_top hG hj ha]
  exact or_congr Iff.rfl (and_congr_right fun _ ↦ exists_congr fun _ ↦
    and_congr_right fun _ ↦ and_congr (occurs_res hG hα hlt) Iff.rfl)

/-- The final pass relation on a branch, including branches first named late. -/
def relation (V : Set ZFSet.{u}) (g r : ZFSet.{u}) :=
  ZFSet.pairSep (Pass V (aleph1In M.carrier) D.S.f D.L D.e D.A g r)
    (aleph1In M.carrier) (aleph1In M.carrier)

/-- Test membership in the branch relation. -/
theorem relation_iff {V : Set ZFSet.{u}} {g : ZFSet.{u}} (hi : i ∈ aleph1In M.carrier)
    (hj : j ∈ aleph1In M.carrier) :
    ZFSet.pair i j ∈ relation D V g r ↔ Pass V (aleph1In M.carrier) D.S.f D.L D.e D.A g r i j := by
  rw [relation, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, -, _, -, h, hp⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    exact hp
  · exact fun hp ↦ ⟨i, hi, j, hj, rfl, hp⟩

/-- The relation exists in the model with the parameters of the evaluation. -/
theorem relation_mem {V : Set ZFSet.{u}} [TransitiveModel V] {g : ZFSet.{u}}
    (hs : M.carrier ⊆ V) (hg : g ∈ V) (hr : r ∈ V) : relation D V g r ∈ V := by
  have ho := hs (aleph1In_mem (M := M.carrier))
  apply pairSep_mem _ ho ho
  have hp := (formula_pass 0 1 2 3 4 5 6 7 8).toDefinablePred.spec ho
  exact (((((hp.spec (hs D.S.mem)).spec (hs D.layout_mem)).spec
    (hs D.list_mem)).spec (hs D.extra_mem)).spec hg).spec hr

/-- A solution in the intermediate model is still the solution on this
branch in the final extension. -/
theorem agrees (hG : IsGeneric (B.poset B.index_top) G) :
    D.Agrees test B G r
      (relation D (M.extend _ hG).carrier (genericSet (B.poset B.index_top) G) r) := by
  intro b hb hr α hα he hK i hi j hj
  have hba : b ⊆ α := B.subset_of_mem (B.index_lt hα) (he ▸ after hb isOrdinal_aleph1In)
  have hs : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  have ho := hs (aleph1In_mem (M := M.carrier))
  have hg := genericSet_mem_genericExtension _ hK.toIsFilter
  have hm := hs (trans aleph2In_mem hb)
  have hx := (path_eq D (B.index_lt hα) hK hb).trans ((D.S.branch_res B hα hb hba).trans hr)
  have hr' := path_mem ho (hs D.S.mem) hg hm
  rw [hx] at hr'
  obtain ⟨Y, hy, -, hv⟩ := solution isOrdinal_aleph1In ho (hs D.S.mem) (hs D.layout_mem)
    (hs D.list_mem) (hs D.extra_mem) hg hr' (trans ho hi)
  have hy' := Book.extend_mono B.index_top (B.index_lt hα) (B.index_subset (B.index_lt hα))
    hG hK hy
  have hv' : Bits.Solves (step D.S.f D.L D.e D.A (genericSet (B.poset B.index_top) G) r i)
      (aleph1In M.carrier) Y :=
    fun k hk ↦ (hv k hk).trans (stable D hG hb hr hα he hK hk)
  rw [Plan.param, test_iff ho (hs D.S.mem) hg hm, hx, relation_iff D hi hj,
    pass_iff isOrdinal_aleph1In hj hy hv, pass_iff isOrdinal_aleph1In hj hy' hv']

end TopologyByExample.OpenProblems.Resolved.Dow.Vote
