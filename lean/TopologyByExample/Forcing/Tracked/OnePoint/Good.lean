/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Tracked.OnePoint.Closure
public import TopologyByExample.Forcing.Tracked.Persists
import TopologyByExample.Forcing.Cardinals.Unions

/-!
# Persistence of the one-point compactification

The saturation tests only ask about countable subsets of the old space.
The sole ordinal cut needed at the remainder leaves a bounded initial
segment. Both tests can use witnesses from the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Tracked.OnePoint

open TransitiveModel SubOstaszewski

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {H : ZFSet.{u}}

omit [TransitiveModel V] [TransitiveModel W] in
private theorem countable_mono (hs : V ⊆ W) {A : ZFSet.{u}} (hc : IsCountableIn V A) :
    IsCountableIn W A :=
  let ⟨f, hf, hi⟩ := hc
  ⟨f, hs hf, hi⟩

/-- Countable compactness of the dense subspace persists without new countable subsets. -/
theorem compact_in (hc : IsCompactIn V H) (ho : aleph1In W = aleph1In V)
    (hn : ∀ A ∈ V, ∀ x ∈ W, x ⊆ A → IsCountableIn W x → x ∈ V) : IsCompactIn W H := by
  intro f hf hfn
  have hr := isCountableIn_ran_of_isFunc_omega hf hfn
  have hg : IsCountableIn W f := by
    refine isCountableIn_of_subset hf (prod_mem omega_mem (ran_mem hf)) ?_
      (isCountableIn_prod omega_mem (ran_mem hf) isCountableIn_omega hr)
    intro z hz
    obtain ⟨i, hi, b, -, rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hi, mem_ran.mpr ⟨i, hz⟩⟩
  rw [ho] at hfn ⊢
  exact hc f (hn _ (prod_mem omega_mem aleph1In_mem) f hf hfn.1 hg) hfn

variable (hH : H ∈ V) (h : IsDenseSystemIn V H) (hh : IsHitIn 1 V H)

include hH h

private theorem cluster (hc : IsCompactIn W H) (ho : aleph1In W = aleph1In V)
    (f) (hf : f ∈ W) (hfn : ZFSet.IsFunc ZFSet.omega (aleph1In V) f) :
    ∃ x ∈ aleph1In V, ∀ b ∈ base V H, x ∈ b → ∀ n ∈ ZFSet.omega,
      ∃ m ∈ ZFSet.omega, n ∈ m ∧ apply f m ∈ b := by
  obtain ⟨x, hx, ht⟩ := hc f hf (ho.symm ▸ hfn)
  have hx' : x ∈ aleph1In V := ho ▸ hx
  refine ⟨x, hx', fun b hb hxb n hn ↦ ?_⟩
  obtain ⟨i, hi⟩ := local_base h hH hx' hb hxb
  obtain ⟨m, hm, hnm, y, hy, hxy⟩ := ht _ (zfNat_mem_omega i) n hn
  exact ⟨m, hm, hnm, (apply_eq_of_mem (isFunction_of_isFunc hfn) hy).symm ▸ hi y hxy⟩

include hh

/-- The one-point space retains the properties required by the iteration. -/
theorem stable : Space.Stable V (space V H).Good := by
  intro W _ hs ho hn
  have hi := internal hH
  have hi' : (space V H).Internal W :=
    ⟨hs hi.k_mem, hs hi.x_mem, hs hi.r_mem, hs hi.b_mem, hs hi.tails_mem⟩
  have hc' := compact_in (h.isCompactIn_of_hit le_rfl hh) ho hn
  refine {
    toInternal := hi'
    x_sub := sub
    rem := ?_
    nonempty := ⟨_, ZFSet.mem_singleton.mpr rfl⟩
    cover := cover hH h
    clopen := clopen hH
    refine := refine hH h
    separate := separate hH h
    first := ?_
    cluster := cluster hH h hc' ho
    compact := compact hH h
    scattered := ?_
    at_sub := ?_
    at_nonempty := ?_
    at_mono := ?_
    at_closed := ?_
    small := ?_
    thin := ?_
    sat := ?_
    zero := ?_
    cut := ?_ }
  · change {aleph1In V} = carrier V \ aleph1In V
    ext x
    rw [ZFSet.mem_singleton, ZFSet.mem_sdiff, mem_carrier]
    exact ⟨fun he ↦ ⟨.inl he, he ▸ ZFSet.mem_irrefl _⟩, fun h ↦ h.1.resolve_right h.2⟩
  · intro x hx
    obtain ⟨C, hC, hsub, hc, hf⟩ := bounded hH h hx
    exact ⟨C, hs hC, hsub, countable_mono hs hc, hf x hx (ZFSet.mem_irrefl x)⟩
  · rintro G _ hG hg ⟨x, hx⟩
    obtain ⟨b, hb, hxb⟩ := cover hH h x (hG.1 hx)
    exact ⟨x, hx, b, hb, hxb, fun y hy _ ↦
      (ZFSet.mem_singleton.mp (hg hy)).trans (ZFSet.mem_singleton.mp (hg hx)).symm⟩
  · intro p a x ht
    obtain ⟨hp, ha, hx, -⟩ := at_iff.mp ht
    exact ⟨ZFSet.mem_singleton.mpr hp, ho.symm ▸ ha, hx⟩
  · intro p hp a ha
    rw [ho] at ha
    have hx := isLimitOrdinal_aleph1In.2.2 _ ha
    exact ⟨_, hx, at_iff.mpr ⟨ZFSet.mem_singleton.mp hp, ha, hx, ZFSet.mem_insert _ _⟩⟩
  · intro p a c x hac ht
    obtain ⟨hp, hc, hx, hcx⟩ := at_iff.mp ht
    exact at_iff.mpr ⟨hp, isOrdinal_aleph1In.isTransitive.mem_trans hac hc, hx,
      (isOrdinal_aleph1In.mem hx).isTransitive.mem_trans hac hcx⟩
  · intro p hp a ha x hx ht
    rw [ho] at ha
    obtain ⟨b, hb, hxb, hm⟩ := initial_open hH h hx
      (fun hax ↦ ht (at_iff.mpr ⟨ZFSet.mem_singleton.mp hp, ha, hx, hax⟩))
    exact ⟨b, hb, hxb, fun y hy hty ↦ hm y hy (at_iff.mp hty).2.2.2⟩
  · intro p hp b hb hpb
    obtain rfl : p = aleph1In V := ZFSet.mem_singleton.mp hp
    obtain ⟨a, ha, ht⟩ := tail h hH hb hpb
    exact ⟨a, ho.symm ▸ ha, fun x hx he ↦ ht x hx (at_iff.mp he).2.2.2⟩
  · intro p hp a ha
    obtain rfl : p = aleph1In V := ZFSet.mem_singleton.mp hp
    rw [ho] at ha
    obtain ⟨C, hC, hsub, hc, hm, ht⟩ := thin hH h ha
    exact ⟨C, hs hC, hsub, countable_mono hs hc, hm, fun x hx he ↦
      at_iff.mpr ⟨rfl, ha, hx, ht x hx he⟩⟩
  · intro D hD hsub hc p hp had
    obtain rfl : p = aleph1In V := ZFSet.mem_singleton.mp hp
    obtain ⟨a, ha, ht⟩ := saturated hH h hh (hn _ hi.x_mem D hD hsub hc) hsub had
    exact ⟨a, ho.symm ▸ ha, fun x hx he ↦ ht x hx (at_iff.mp he).2.2.2⟩
  · intro D hD hsub hc
    obtain ⟨C, hC, hsub, hc, ht⟩ := zero hH h hh (hn _ hi.x_mem D hD hsub hc) hsub
    exact ⟨C, hs hC, hsub, countable_mono hs hc, ht⟩
  · intro f _ hfn
    have hp : aleph1In V ∈ (space V H).R := ZFSet.mem_singleton.mpr rfl
    have ha := apply_mem_codomain hfn hp
    rw [ho] at ha
    obtain ⟨C, hC, hsub, hc, hf⟩ := bounded hH h ha
    refine ⟨_, hi'.r_mem, fun _ h ↦ h, isCountableIn_singleton (hs aleph1In_mem), C, hs hC,
      hsub, countable_mono hs hc, fun x hx ↦ ?_⟩
    by_cases he : apply f (aleph1In V) ∈ x
    · exact .inl ⟨_, hp, at_iff.mpr ⟨rfl, ha, hx, he⟩⟩
    exact .inr (hf x hx he)

theorem good : (space V H).Good V :=
  stable hH h hh _ (fun _ hx ↦ hx) rfl fun _ _ _ hx _ _ ↦ hx

end TopologyByExample.Forcing.Tracked.OnePoint
