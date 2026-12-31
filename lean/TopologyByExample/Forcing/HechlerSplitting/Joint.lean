/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSplitting.Matched
import TopologyByExample.Forcing.HechlerSplitting.Coupling

/-!
# Joint generic filters from coordinate transports

Transport of the orders ensures that generic filters can be chosen
together through an arbitrary condition on one side. To prescribe the
same condition on both sides it suffices to start each step with two
matched codes below the prescribed value. These conclusions hold at
every stage up to which transport has been proved.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {R : CoordinateMatch.{u}} {α p q r : ZFSet.{u}}

/-- A condition whose coordinate values always admit matched refinements. -/
def CommonStart (B : Book M) (R : CoordinateMatch.{u}) (α r : ZFSet.{u}) : Prop :=
  ∀ β ∈ α, ∀ hβ : β ∈ aleph2In M.carrier, ∀ {G H},
    IsGeneric (B.poset (B.index_lt hβ)) G → IsGeneric (B.poset (B.index_lt hβ)) H →
    B.Matched R β G H → ∀ p ∈ fsDomain M.carrier (insert β β),
      p = restrict r (insert β β) → β ∈ dom p → restrict p β ∈ G → restrict p β ∈ H →
        ∃ i j, ZFSet.pair i (apply p β) ∈ B.rel hβ G ∧
          ZFSet.pair j (apply p β) ∈ B.rel hβ H ∧ R β G H i j

namespace Transports

variable (h : B.Transports R α) (hi : B.Index α)
  (good : ∀ β ∈ α, B.Good β)

include h hi good

private theorem coupling (start : B.CommonStart R α r) :
    B.Coupling ∅ (fun δ G H ↦ δ ⊆ α → B.Matched R δ G H)
      (fun δ p q ↦ p = ∅ ∨ q = ∅ ∨ p = q ∧ p = restrict r δ) where
  single _ _ _ _ := ⟨.inr (.inl rfl), .inl rfl⟩
  narrow _ β _ _ hs p q he := by
    have h0 := restrict_empty_left β
    rcases he with rfl | rfl | ⟨rfl, rfl⟩
    exacts [.inl h0, .inr (.inl h0), .inr (.inr ⟨rfl, restrict_restrict_of_subset hs⟩)]
  limit _ hδ _ hlim _ _ hg hh ht hs β hβ := by
    obtain ⟨ε, hε, hβε, he⟩ := ht _ (hlim _ hβ)
    have hεδ := B.subset_of_mem hδ hε
    exact (matched_res hδ (B.index_of_mem hδ hε) hεδ hg hh).mp (he (hεδ.trans hs)) _
      (hβε (ZFSet.mem_insert _ _))
  step β hβ _ G H hg hh ht p hp q hq he hpg hqh := by
    have hj := B.index_lt hβ
    have hk := B.index_succ hβ
    by_cases hβα : β ∈ α
    swap
    · obtain ⟨L, hl, hpl, el⟩ := exists_extend hk hj (subset_insert_self β) hg hp hpg
      obtain ⟨K, hr, hqk, er⟩ := exists_extend hk hj (subset_insert_self β) hh hq hqh
      exact ⟨L, K, hl, hr, el, er, hpl, hqk, fun hs ↦ (hβα (hs (ZFSet.mem_insert _ _))).elim⟩
    have hm := ht (B.subset_of_mem hi hβα)
    have hl := h.move β hβα hβ hg hh hm
    have hu := h.move β hβα hβ hh hg ((h.mono (B.subset_of_mem hi hβα)).swap hm)
    have hf : R β H G = flip (R β G H) :=
      funext fun _ ↦ funext fun _ ↦ propext ⟨h.symm, h.symm⟩
    have pre := rel_isPre hβ (good β hβα) hg
    have pre' := rel_isPre hβ (good β hβα) hh
    have init : ∃ i j, ZFSet.pair i (apply p β) ∈ B.rel hβ G ∧
        ZFSet.pair j (apply q β) ∈ B.rel hβ H ∧ R β G H i j := by
      have mem {t} (ht : t ∈ fsDomain M.carrier (insert β β)) : apply t β ∈ aleph1In M.carrier := by
        by_cases hd : β ∈ dom t
        · exact (dom_apply hk ht hd).1
        rw [apply_eq_empty_of_notMem_dom hd]
        exact pre.zero
      by_cases hp' : β ∈ dom p
      · by_cases hq' : β ∈ dom q
        · have notempty {t} (ht : β ∈ dom t) : t ≠ ∅ := by
            obtain ⟨i, hi⟩ := mem_dom.mp ht
            exact fun e ↦ ZFSet.notMem_empty _ (e ▸ hi)
          obtain ⟨rfl, hpq⟩ := (he.resolve_left (notempty hp')).resolve_left (notempty hq')
          exact start _ hβα hβ hg hh hm _ hp hpq hp' hpg hqh
        obtain ⟨j, hj, hm⟩ := hl.total _ (mem hp)
        rw [apply_eq_empty_of_notMem_dom hq']
        exact ⟨_, j, pre.refl _ (mem hp), pre'.top _ hj, hm⟩
      obtain ⟨i, hi, hm⟩ := hu.total _ (mem hq)
      rw [apply_eq_empty_of_notMem_dom hp']
      exact ⟨i, _, pre.top _ hi, pre'.refl _ (mem hq), h.symm hm⟩
    rw [hf] at hu
    obtain ⟨g, g', h1, h2, h3, h4, h5⟩ := hl.exists_pair hu
      (M.extend _ hg).countable (M.extend _ hh).countable
      (B.subset_ext hj hg aleph1In_mem) (B.subset_ext hj hh aleph1In_mem)
      (B.rel_mem_ext hβ hg) (B.rel_mem_ext hβ hh) pre pre' init
    obtain ⟨L, hl, el, cl⟩ := exists_combine hβ (good β hβα) hg h1
    obtain ⟨K, hr, er, cr⟩ := exists_combine hβ (good β hβα) hh h2
    refine ⟨L, K, hl, hr, el, er, mem_of_top hβ hl hp ((el.symm ▸ hpg : _ ∈ B.res L β).1) ?_,
      mem_of_top hβ hr hq ((er.symm ▸ hqh : _ ∈ B.res K β).1) ?_, fun _ δ hδ ↦ ?_⟩
    · intro i hi
      rwa [cl, ← (pair_mem_condition hk hp hi).2.2.2]
    · intro i hi
      rwa [cr, ← (pair_mem_condition hk hq hi).2.2.2]
    rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδ
    · rwa [cl, cr, el, er]
    have h' : B.Matched R β (B.res L β) (B.res K β) := by rwa [el, er]
    exact (matched_res hk hj (subset_insert_self β) hl hr).mp h' _ hδ

private theorem joint (start : B.CommonStart R α r) (hp : p ∈ fsDomain M.carrier α)
    (hq : q ∈ fsDomain M.carrier α) (ha : p = ∅ ∨ q = ∅ ∨ p = q ∧ p = restrict r α) :
    ∃ G H, IsGeneric (B.poset hi) G ∧ IsGeneric (B.poset hi) H ∧
      p ∈ G ∧ q ∈ H ∧ B.Matched R α G H := by
  have h0 : B.Index ∅ := B.index_lt (omega_subset_alephNatIn 2 ZFSet.omega_zero)
  have hs := ZFSet.empty_subset α
  obtain ⟨L, hl, hm⟩ := exists_generic M (B.poset h0) (restrict_mem_domain hi h0 hs hp)
  obtain ⟨K, hk, hn⟩ := exists_generic M (B.poset h0) (restrict_mem_domain hi h0 hs hq)
  have ht : B.Matched R ∅ L K := fun _ hβ ↦ (ZFSet.notMem_empty _ hβ).elim
  obtain ⟨G, H, hg, hh, -, -, h1, h2, t⟩ := (h.coupling hi good start).extend
    hi h0 (fun _ h ↦ h) hs hl hk (fun _ ↦ ht) hp hq ha hm hn
  exact ⟨G, H, hg, hh, h1, h2, t fun _ h ↦ h⟩

/-- Matched generic filters with a prescribed condition in the first. -/
theorem through (hp : p ∈ fsDomain M.carrier α) :
    ∃ G H, IsGeneric (B.poset hi) G ∧ IsGeneric (B.poset hi) H ∧ p ∈ G ∧ B.Matched R α G H := by
  have h0 : B.CommonStart R α ∅ := by
    intro β _ _ G H _ _ _ p _ he hd
    rw [he, restrict_empty_left] at hd
    obtain ⟨i, hi⟩ := mem_dom.mp hd
    exact (ZFSet.notMem_empty _ hi).elim
  obtain ⟨G, H, hg, hh, hp, -, ht⟩ := h.joint hi good h0 hp
    (empty_mem_fsDomain (B.index_mem hi)) (.inr (.inl rfl))
  exact ⟨G, H, hg, hh, hp, ht⟩

/-- Matched generic filters with a prescribed condition in both. -/
theorem both (hr : r ∈ fsDomain M.carrier α) (start : B.CommonStart R α r) :
    ∃ G H, IsGeneric (B.poset hi) G ∧ IsGeneric (B.poset hi) H ∧
      r ∈ G ∧ r ∈ H ∧ B.Matched R α G H :=
  h.joint hi good start hr hr (.inr (.inr ⟨rfl,
    (restrict_eq_self_of_mem_fsDomain (B.index_mem hi) hr).symm⟩))

end Transports

end TopologyByExample.Forcing.Book
