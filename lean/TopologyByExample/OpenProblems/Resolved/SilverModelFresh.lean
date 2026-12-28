/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.SilverModelChain
import TopologyByExample.Forcing.Cardinals.AlephOne
import TopologyByExample.Forcing.Preservation.Antichains
import TopologyByExample.Forcing.Preservation.NiceNames
import TopologyByExample.Forcing.ProperModels.Stem
import TopologyByExample.Forcing.Square.Bound

/-!
# Ground-model traces of names in the Silver product

In the argument of Chodounský and Guzmán, *There are no P-points in Silver
extensions*, Theorem 7, one needs to decide membership of ground sets in a
putative P-point without changing a particular row. A single coordinate works
for every ground subset of ω and below every condition.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.Silver

open Forcing Forcing.TransitiveModel
open ZFSet (pair)

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ p q : ZFSet.{u}}

/-- Forgetting assignments preserves the Silver condition. -/
theorem Cond.shrink (hp : Cond M κ p) (hm : q ∈ M) (hs : q ⊆ p) : Cond M κ q := by
  refine ⟨hm, fun _ h ↦ hp.sub (hs h), isCountableIn_of_subset (dom_mem hm) (dom_mem hp.mem)
    ?_ hp.count, fun _ _ _ _ ha hb ↦ hp.unique (hs ha) (hs hb), fun i m h ↦ ?_⟩
  · intro i hi
    obtain ⟨x, hx⟩ := mem_dom.mp hi
    exact mem_dom.mpr ⟨x, hs hx⟩
  · obtain ⟨n, hn, hmn, hf⟩ := hp.free i m h
    exact ⟨n, hn, hmn, fun b hb h ↦ hf b hb (hs h)⟩

/-- Union is the greatest common extension of compatible conditions. -/
theorem union_le {hk : κ ∈ M} (h : (product hk).Compat p q) :
    (product hk).Le (p ∪ q) p ∧ (product hk).Le (p ∪ q) q := by
  obtain ⟨r, _, hp, hq⟩ := h
  obtain ⟨hr, h₁, h₁r⟩ := (product_le hk).mp hp
  obtain ⟨-, h₂, h₂r⟩ := (product_le hk).mp hq
  have hu := hr.shrink (union_mem h₁.mem h₂.mem) (fun _ hx ↦
    (ZFSet.mem_union.mp hx).elim (fun h ↦ h₁r h) (fun h ↦ h₂r h))
  exact ⟨(product_le hk).mpr ⟨hu, h₁, fun _ hx ↦ ZFSet.mem_union.mpr (.inl hx)⟩,
    (product_le hk).mpr ⟨hu, h₂, fun _ hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩⟩

/-- The union of supports of all the conditions in a small family of antichains is small. -/
theorem supports_small (hk : κ ∈ M) (hc : CHIn M) {F X : ZFSet.{u}} (hx : X ∈ M)
    (hs : HasInjectionIn M X (aleph1In M))
    (hf : F ∈ funsIn M X (antichainsIn M (product hk))) :
    HasInjectionIn M (dom (ZFSet.sUnion (ZFSet.sUnion (ran F)))) (aleph1In M) := by
  obtain ⟨hm, hfunc⟩ := (mem_funsIn hx (antichainsIn_mem _)).mp hf
  have ha := hasInjectionIn_sUnion_of_indexed_card aleph1In_mem isCardinalIn_aleph1In
    omega_subset_aleph1In hx hs hm (isFunction_of_isFunc hfunc) (dom_eq_of_isFunc hfunc)
    (fun _ h ↦ by
      obtain ⟨h₁, h₂⟩ := (mem_antichainsIn _).mp (apply_mem_codomain hfunc h)
      exact product_cc hk hc _ h₁ h₂)
  refine hasInjectionIn_dom_sUnion aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
    (sUnion_mem (ran_mem hm)) ha fun p hp ↦ ?_
  obtain ⟨A, hA, hp⟩ := ZFSet.mem_sUnion.mp hp
  obtain ⟨x, hxA⟩ := mem_ran.mp hA
  have hant := ((mem_antichainsIn _).mp (ZFSet.pair_mem_prod.mp (hfunc.1 hxA)).2).2
  have h := (mem_conditions hk).mp (hant.1 hp)
  exact hasInjectionIn_trans (dom_mem h.mem) omega_mem aleph1In_mem h.count
    (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)

/-- One row can be left unchanged while deciding any ground-set membership in the name.
The conclusion quantifies over every generic containing the deciding extension. -/
theorem exists_fresh {N : CTM.{u}} {τ : ZFSet.{u}} (hk : κ ∈ N.carrier)
    (hbig : ¬ HasInjectionIn N.carrier κ (aleph1In N.carrier))
    (hc : CHIn N.carrier) (ht : τ ∈ N.carrier) (hn : IsName (product hk).P τ) :
    ∃ i ∈ κ, ∀ p ∈ (product hk).P, ∀ A ∈ N.carrier, A ⊆ ZFSet.omega →
      ∃ q, (product hk).Le q p ∧ (∀ d, pair i d ∈ q ↔ pair i d ∈ p) ∧
        ∃ b : Prop, ∀ G, IsGeneric (product hk) G → q ∈ G → (A ∈ val G τ ↔ b) := by
  let Q := product hk
  have hx := powersetIn_mem (omega_mem (M := N.carrier))
  obtain ⟨F, hf, -, he⟩ := ccc_nice_antichain_map N Q hx ht hn
  have hsmall := supports_small hk hc hx hc hf
  have hi : ∃ i ∈ κ, i ∉ dom (ZFSet.sUnion (ZFSet.sUnion (ran F))) := by
    by_contra! hall
    obtain ⟨hm, -⟩ := (mem_funsIn hx (antichainsIn_mem Q)).mp hf
    exact hbig (hasInjectionIn_trans hk (dom_mem (sUnion_mem (sUnion_mem (ran_mem hm))))
      aleph1In_mem (hasInjectionIn_of_subset hk fun _ h ↦ hall _ h) hsmall)
  obtain ⟨i, hi, hfree⟩ := hi
  obtain ⟨-, hfunc⟩ := (mem_funsIn hx (antichainsIn_mem Q)).mp hf
  refine ⟨i, hi, fun p hp A ha hw ↦ ?_⟩
  have hA := (mem_powersetIn omega_mem).mpr ⟨ha, hw⟩
  by_cases h : ∃ a ∈ apply F A, Q.Compat p a
  · obtain ⟨a, hfa, hpa⟩ := h
    obtain ⟨h₁, h₂⟩ := union_le hpa
    refine ⟨p ∪ a, h₁, fun d ↦ ?_, True, fun G hg hq ↦ iff_true_intro ?_⟩
    · refine ZFSet.mem_union.trans (or_iff_left fun hd ↦ hfree (mem_dom.mpr ⟨d, ?_⟩))
      exact ZFSet.mem_sUnion.mpr ⟨a, ZFSet.mem_sUnion.mpr ⟨apply F A, mem_ran.mpr
        ⟨A, pair_apply_mem (isFunction_of_isFunc hfunc) ((dom_eq_of_isFunc hfunc).symm ▸ hA)⟩,
        hfa⟩, hd⟩
    · exact (he A hA G hg).mpr ⟨a, hfa, hg.upward hq h₂.mem_right h₂⟩
  · refine ⟨p, .refl hp, fun _ ↦ Iff.rfl, False, fun G hg hpG ↦ iff_false_intro fun hm ↦ ?_⟩
    obtain ⟨a, ha, haG⟩ := (he A hA G hg).mp hm
    obtain ⟨r, hr, hrp, hra⟩ := hg.directed hpG haG
    exact h ⟨a, ha, r, hg.subset hr, hrp, hra⟩

end TopologyByExample.OpenProblems.Resolved.Silver
