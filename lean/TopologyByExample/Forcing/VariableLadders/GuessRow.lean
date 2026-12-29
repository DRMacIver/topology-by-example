/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.GuessHeight

/-!
# Putting a countable row into the generic matrix

Read the diamond guess at e along the row of height e on strips
indexed by ordinals below e. Each strip gets just one new entry,
so every ladder still satisfies its eventual constraint.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open Filter

/-- The decision about x has been copied to strip x at height e. -/
def Copied (F e q x : ZFSet.{u}) : Prop :=
  (Accept F x q ∧ mark x e (zfNat 1) ∈ q) ∨ (Reject F x q ∧ mark x e (zfNat 0) ∈ q)

variable {M : CTM.{u}} {D : Edges.{u}} {B F e p : ZFSet.{u}}

theorem Run.row (h : Run M D B) (hp : p ∈ h.order.P) (he : e ∈ aleph1In M.carrier)
    (hb : Below p e) (hf : F ∈ M.carrier) (hd : ∀ x ∈ e, Accept F x p ∨ Reject F x p) :
    ∃ q ∈ h.order.P, p ⊆ q ∧ ∀ x ∈ e, Copied F e q x := by
  have hem := trans aleph1In_mem he
  have hm := prod_mem hem (singleton_mem hem)
  have hc := isCountableIn_prod hem (singleton_mem hem) (isCountableIn_of_mem_aleph1In he)
    (isCountableIn_singleton hem)
  have hpm := (h.legal.mp hp).mem
  have hz := zfNat_mem (M := M.carrier) 0
  have ho := zfNat_mem (M := M.carrier) 1
  obtain ⟨r, hr, hrf, hs⟩ := exists_selector_of_definable hm omega_mem
    (P := fun z k ↦ ∃ x ∈ e, z = ZFSet.pair x e ∧
      ((Accept F x p ∧ k = zfNat 1) ∨ (Reject F x p ∧ k = zfNat 0)))
    (by unfold Accept Reject; zfdef [Edges.def_fn]) fun z hz ↦ by
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hz
      obtain rfl := ZFSet.mem_singleton.mp hy
      rcases hd x hx with ha | hn
      · exact ⟨_, zfNat_mem_omega 1, x, hx, rfl, .inl ⟨ha, rfl⟩⟩
      · exact ⟨_, zfNat_mem_omega 0, x, hx, rfl, .inr ⟨hn, rfl⟩⟩
  have hcnt := isCountableIn_of_subset hr (prod_mem hm omega_mem) hrf.1
    (isCountableIn_prod hm omega_mem hc isCountableIn_omega)
  have hrl : D.Legal M.carrier B (aleph2In M.carrier) r := by
    refine ⟨hr, ?_, hcnt, isFunction_of_isFunc hrf, fun c _ d ha ↦ ?_⟩
    · intro z hx
      obtain ⟨u, hu, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hrf.1 hx)
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp hu
      obtain rfl := ZFSet.mem_singleton.mp hy
      exact mem_entries.mpr ⟨⟨isOrdinal_aleph2In.subset_of_mem aleph1In_mem_aleph2In
        (isOrdinal_aleph1In.subset_of_mem he hx), he⟩, hv⟩
    · apply eventually_nat.mpr
      filter_upwards [h.valid.eventually_notMem ha (Set.finite_singleton e)] with i hi v _ hx
      exact (hi _ (h.valid.tip_pair ha (zfNat_mem_omega i))
        (ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp
          (ZFSet.pair_mem_prod.mp (hrf.1 hx)).1).2)).elim
  have hfn : IsFunction (p ∪ r) := by
    refine function_union (h.legal.mp hp).fn hrl.fn fun z v k hv hk ↦ ?_
    obtain ⟨x, _, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hrf.1 hk)).1
    obtain rfl := ZFSet.mem_singleton.mp hy
    exact (ZFSet.mem_irrefl _ (hb _ _ _ hv)).elim
  refine ⟨_, h.legal.mpr ((h.legal.mp hp).union hrl hfn), left_union _ _, fun x hx ↦ ?_⟩
  have hx' := ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr (rfl : e = e)⟩
  have hv := right_union p r (pair_apply_mem_of_isFunc hrf hx')
  obtain ⟨x', _, hxx, ht⟩ := hs _ hx'
  obtain rfl := (ZFSet.pair_inj.mp hxx).1
  rcases ht with ⟨ha, ha'⟩ | ⟨hn, hn'⟩
  · exact .inl ⟨ha.mono (left_union _ _), ha' ▸ hv⟩
  · exact .inr ⟨hn.mono (left_union _ _), hn' ▸ hv⟩

end TopologyByExample.Forcing.VariableLadders
