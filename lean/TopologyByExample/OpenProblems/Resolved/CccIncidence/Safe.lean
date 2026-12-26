/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.CccIncidence.Inner

/-!
# Safety for surviving space promises

We formulate the safe family requirement from *Gently killing S-spaces*
for partial tuples. The surviving list of an internal promise belongs
to its submodel. The ordinal witnessing safety for this list can
therefore be taken below the common height.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ENS

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V]

open PPointLimit PartitionTight

namespace SpaceData

variable (T : SpaceData V) {i j x y s t u v p q a b z r f g m n w α β γ δ ε : ZFSet.{u}}
  {A B W R θ K L h : ZFSet.{u}}

/-- On the indicated support, Y is a partial tuple taking values in the core at γ. -/
def Fits (u γ Y : ZFSet.{u}) : Prop := ∀ i ∈ u, ∀ x ∈ aleph1In V, ZFSet.pair i x ∈ Y →
  T.InCore i γ x ∧ ∀ y ∈ aleph1In V, ZFSet.pair i y ∈ Y → x = y

/-- Unboundedly many tests of the list do not forbid any member of the tuple. -/
def Permits (f Y : ZFSet.{u}) : Prop :=
  ∀ α ∈ aleph1In V, ∃ β ∈ aleph1In V, α ∈ β ∧ ∃ z ∈ T.scheme.sets,
    ZFSet.pair β z ∈ f ∧ ∀ t ∈ Y, t ∉ z

/-- No tuple sufficiently far down the filter bases is banned by a given promise. -/
def SafeAt (u f γ : ZFSet.{u}) : Prop :=
  ∀ Y ∈ T.scheme.sets, T.Fits u γ Y → T.Permits f Y

/-- The family is safe if this holds for some stage for each promise. -/
def Safe : Prop :=
  ∀ u ∈ T.supports, ∀ f ∈ T.scheme.lists, T.scheme.Legal u f → T.scheme.Cofinal f →
    ∃ γ ∈ aleph1In V, T.SafeAt u f γ

/-- Restrict a list by a condition and the anchor stored with the promise. -/
def remain (f a p : ZFSet.{u}) := ZFSet.sep (fun t ↦ ∃ β ∈ aleph1In V, ∃ z ∈ T.scheme.sets,
  t = ZFSet.pair β z ∧ Avoid a p z) f

/-- Membership in the list of surviving rows. -/
theorem mem_remain : ZFSet.pair β z ∈ T.remain f a p ↔
    ZFSet.pair β z ∈ f ∧ β ∈ aleph1In V ∧ z ∈ T.scheme.sets ∧ Avoid a p z := by
  rw [remain, ZFSet.mem_sep]
  constructor
  · rintro ⟨h, γ, hg, y, hy, e, ha⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨h, hg, hy, ha⟩
  · rintro ⟨h, hb, hz, ha⟩
    exact ⟨h, β, hb, z, hz, rfl, ha⟩

/-- Restriction recovers the original promise convention with no anchor. -/
theorem remaining (ht : T.scheme.Test (T.scheme.promise u f a) p) (hv : p ∈ V) :
    T.remain f a p ∈ T.scheme.lists ∧ T.scheme.Legal u (T.remain f a p) ∧
      T.scheme.Cofinal (T.remain f a p) := by
  obtain ⟨-, hf, ha, hl, h⟩ := T.scheme.promise_iff.mp ht
  have ho : aleph1In V ∈ V := aleph1In_mem
  have hs := T.scheme.sets_mem
  have ha' := trans hs ha
  obtain ⟨hf', hf''⟩ := (mem_powersetIn T.scheme.rows_mem).mp hf
  refine ⟨(mem_powersetIn T.scheme.rows_mem).mpr ⟨sep_mem_of_definable ?_ hf',
    fun _ h ↦ hf'' (ZFSet.mem_sep.mp h).1⟩, fun _ h ↦ hl _ (ZFSet.mem_sep.mp h).1, ?_⟩
  · unfold Avoid
    zfdef
  intro α hα
  obtain ⟨β, hb, hab, z, hz, hzf, hav⟩ := h _ hα
  exact ⟨β, hb, hab, z, hz, T.mem_remain.mpr ⟨hzf, hb, hz, hav⟩⟩

/-- A surviving row works on the combined set as well. -/
theorem merged_row (H : Pair T.scheme T.I θ K L h) (hr : T.Regular)
    (hp : p ∈ side T.scheme.system K) (ht : T.scheme.promise u f a ∈ p)
    (hm : ZFSet.pair β z ∈ T.remain f a p) : Avoid a (both h p) z := by
  have htest := (T.scheme.system.mem_conds.mp (ZFSet.mem_inter.mp hp).2).2.2.2 _ ht
  obtain ⟨hu, -, -, hl, -⟩ := T.scheme.promise_iff.mp htest
  obtain ⟨hzf, hb, hz, hav⟩ := T.mem_remain.mp hm
  have hk := H.subset hp ht
  have M := H.iso.model₁
  have huk := (M.unpair (M.unpair (M.unpair (M.unpair hk).2).2).1).1
  have hus := fin_subset M T.labels hu huk
  intro t htp htz
  obtain ⟨i, hi, x, hx, rfl⟩ := ZFSet.mem_prod.mp ((T.scheme.mem_sets.mp hz).2 htz)
  have hiu := hr.on_support _ hu _ hb _ hz (hl _ hzf) i hi x hx htz
  exact hav _ ((H.left_eq hp hi (hus hiu) hx).mp htp) htz

/-- The support and the surviving list admit a safety bound in the left submodel. -/
theorem safe_below (H : Pair T.scheme T.I θ K L h) (hsafe : T.Safe)
    (hp : p ∈ side T.scheme.system K) (ht : T.scheme.promise u f a ∈ p) :
    u ⊆ K ∧ ∃ γ ∈ Model.height V K, T.SafeAt u (T.remain f a p) γ := by
  obtain ⟨hpk, hpc⟩ := ZFSet.mem_inter.mp hp
  have hm := H.iso.model₁
  have he := (T.scheme.system.mem_conds.mp hpc).2.2.2 _ ht
  have hu := (T.scheme.promise_iff.mp he).1
  obtain ⟨hf, hl, hc⟩ := T.remaining he (hm.trans hpk)
  obtain ⟨huf, ha⟩ := hm.unpair (hm.unpair (hm.unpair (H.subset hp ht)).2).2
  obtain ⟨huk, hfk⟩ := hm.unpair huf
  have ho := hm.aleph1 ha
  have hn : ∃ x, x ∈ K := ⟨_, hpk⟩
  obtain ⟨hs, -, -, -, hcore, -⟩ := T.parameters H
  have hg : T.remain f a p ∈ K := by
    refine sep_mem_model hm hfk ?_
    unfold Avoid
    bdef hn
  obtain ⟨γ, hk, hγ, h⟩ := pick_bounded hm ho (R := T.SafeAt u (T.remain f a p))
    (by unfold SafeAt Fits InCore Permits; bdef hn) (hsafe u hu _ hf hl hc)
  exact ⟨fin_subset hm T.labels hu huk, γ, ZFSet.mem_inter.mpr ⟨hk, hγ⟩, h⟩

end SpaceData

end TopologyByExample.Forcing.ENS
