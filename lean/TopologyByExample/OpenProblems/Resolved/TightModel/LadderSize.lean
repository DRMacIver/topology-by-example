/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.PiecesAt
public import TopologyByExample.OpenProblems.Resolved.TightModel.IdealStep

/-!
# The size of the stationary ideal forcing

Although the ambient set of candidate promises can be much larger,
every row that occurs in an admitted promise uses a finite mask.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {P : ForcingPoset M.carrier}
  {A B C L f κ σ τ r p q i j X Y : ZFSet.{u}} {G : Set ZFSet.{u}}


open TreePromises CoherentTree ENS

namespace LadderSize

variable (D : BranchLadder V) {u d w e z : ZFSet.{u}}

/-- The set of masks with finite data. -/
def masks := ZFSet.sep (fun z ↦ ∃ w ∈ b3FinSubsetsIn V D.T,
  ∃ e ∈ b3FinSubsetsIn V (aleph1In V), D.IsMask w e z) (powersetIn V D.X)

/-- The tree and the mask entries admit small indices. -/
theorem tree : Sized V 1 D.T := ⟨D.tree, (souslinTree_empty_and_inj D.tree D.souslin).2⟩

/-- All possible masks together have size at most ℵ₁. -/
theorem small : Sized V 1 (masks D) := by
  have ht := b3FinSubsetsIn_mem D.tree
  have ho := b3FinSubsetsIn_mem (M := V) aleph1In_mem
  have hm : masks D ∈ V :=
    sep_mem_of_definable (by zfdef [D.mask_def]) (powersetIn_mem D.points)
  let R (z x : ZFSet.{u}) := ∃ w ∈ b3FinSubsetsIn V D.T,
    ∃ e ∈ b3FinSubsetsIn V (aleph1In V), x = ZFSet.pair w e ∧ D.IsMask w e z
  refine ((tree D).fin.prod (Sized.initial V 1).fin).code hm (R := R)
    (by unfold R; zfdef [D.mask_def]) ?_ ?_
  · intro z hz
    obtain ⟨_, w, hw, e, he, h⟩ := ZFSet.mem_sep.mp hz
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hw, he⟩, w, hw, e, he, rfl, h⟩
  rintro a ha b hb x _ ⟨w, _, e, _, rfl, h⟩ ⟨v, _, d, _, hy, h'⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hy
  have hs {y} (hy : y ∈ masks D) := ((mem_powersetIn D.points).mp (ZFSet.mem_sep.mp hy).1).2
  exact ((D.mask_iff (hs ha)).mp h).trans ((D.mask_iff (hs hb)).mp h').symm

/-- The rows of a legal list are drawn from a small set. -/
theorem narrow (hf : f ∈ D.table.families) (hl : D.table.toScheme.Legal u f) :
    f ∈ powersetIn V (ZFSet.prod D.T (masks D)) := by
  obtain ⟨hv, hs⟩ := (mem_powersetIn D.table.testsAt_mem).mp hf
  refine (mem_powersetIn (prod_mem D.tree (small D).mem)).mpr ⟨hv, fun p hp ↦ ?_⟩
  obtain ⟨d, hd, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hs hp)
  have hsub := (D.table.toScheme.mem_sets.mp hz).2
  obtain ⟨hu, _, h, e, he, hze⟩ := D.read_rule hsub (hl _ hp)
  obtain ⟨hw, hws, hwf⟩ := (mem_b3FinSubsetsIn
    (level_mem D.tree (D.souslin.isOrdinal_dom hd))).mp (D.finite_targets hu hd h)
  exact ZFSet.pair_mem_prod.mpr ⟨hd, ZFSet.mem_sep.mpr ⟨hz, _,
    (mem_b3FinSubsetsIn D.tree).mpr ⟨hw, fun _ hv ↦ (ZFSet.mem_sep.mp (hws hv)).1, hwf⟩,
    e, he, (D.mask_iff hsub).mpr hze⟩⟩

/-- The entire order fits in the length of the iteration. -/
theorem bound (hb : PowBound V) : HasInjectionIn V D.poset.P (aleph2In V) := by
  have ht := tree D
  have hx := (ht.prod (Sized.initial V 1)).sub D.points D.sub
  have hr := (ht.prod (small D)).power hb
  have he := hx.up.union ((Sized.tag 2 D.points).prod ((Sized.tag 2 D.table.data).prod
    (((ht.prod ht.fin).up.prod hr).prod (hx.power hb))))
  refine ((he.countable hb).sub D.poset.P_mem ?_).inj
  intro p hp
  obtain ⟨hm, _, hc, had⟩ := D.table.forcing.mem_conds.mp hp
  refine (mem_cntSubsetsIn he.mem).mpr ⟨hm, fun x hx ↦ ?_, hc⟩
  rcases had x hx with h | ⟨b, hbt, u, hu, f, hf, a, ha, rfl, hl, _⟩
  · exact ZFSet.mem_union.mpr (.inl h.1)
  exact ZFSet.mem_union.mpr (.inr (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl,
    ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.pair_mem_prod.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hbt, hu⟩, narrow D hf hl⟩, ha⟩⟩⟩))

end LadderSize

end TopologyByExample.Forcing.TightIteration
