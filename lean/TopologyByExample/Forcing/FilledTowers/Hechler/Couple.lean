/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Hechler.Recover
public import TopologyByExample.Forcing.HechlerSplitting.Coupling
import TopologyByExample.Forcing.FilledTowers.Dense
import TopologyByExample.Forcing.TowerAutomorphisms.Chain

/-!
# Coupling the mixed tower iteration

An arbitrary set of the early bits outside the support of a fixed normal condition may
be exchanged while keeping that condition in both generic filters.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.WithHechler

open TransitiveModel Hechler Book

variable {M : CTM.{u}} {B : Book M} {D : Code.{u}} {A J r : ZFSet.{u}}
  (h : WithHechler D B A) (hJ : J ∈ M.carrier) (hr : r ∈ fsDomain M.carrier (aleph2In M.carrier))
  (hn : Normal D r) (hj : ∀ β ∈ dom r, β ∉ J)

include h hJ hr hn hj

private theorem coupling :
    B.Coupling ∅ (Paired D B A J) (fun α p q ↦ p = ∅ ∨ q = ∅ ∨ p = q ∧ p = restrict r α) where
  single _ _ _ _ := ⟨.inr (.inl rfl), .inl rfl⟩
  narrow _ β _ _ hs p q he := by
    have h0 := restrict_empty_left β
    rcases he with rfl | rfl | ⟨rfl, rfl⟩
    exacts [.inl h0, .inr (.inl h0), .inr (.inr ⟨rfl, restrict_restrict_of_subset hs⟩)]
  limit _ hα _ hlim _ _ hg hh ht β hβ := by
    obtain ⟨δ, hδ, hs, h⟩ := ht _ (hlim _ hβ)
    exact (paired_res hα (B.index_of_mem hα hδ) (B.subset_of_mem hα hδ) hg hh).mp h _
      (hs (ZFSet.mem_insert _ _))
  step β hβ _ G H hg hh ht p hp q hq he hpg hqh := by
    have hi := B.index_lt hβ
    have hi' := B.index_succ hβ
    obtain ⟨heq, hr'⟩ := h.recover hJ hi hg hh ht
    have hl := h.transport hβ hg hh heq hr' J
    have hu := h.transport hβ hh hg heq.symm hr'.symm J
    have hf : Pair D B A J β H G = flip (Pair D B A J β G H) :=
      funext fun _ ↦ funext fun _ ↦ propext ⟨Pair.symm, Pair.symm⟩
    have pre := rel_isPre hβ (h.good hβ) hg
    have pre' := rel_isPre hβ (h.good hβ) hh
    have start : ∃ i j, ZFSet.pair i (apply p β) ∈ B.rel hβ G ∧
        ZFSet.pair j (apply q β) ∈ B.rel hβ H ∧ Pair D B A J β G H i j := by
      have mem {t} (ht : t ∈ fsDomain M.carrier (insert β β)) : apply t β ∈ aleph1In M.carrier := by
        by_cases hd : β ∈ dom t
        · exact (dom_apply hi' ht hd).1
        rw [apply_eq_empty_of_notMem_dom hd]
        exact pre.zero
      by_cases hp' : β ∈ dom p
      · by_cases hq' : β ∈ dom q
        · have notempty {t} (ht : β ∈ dom t) : t ≠ ∅ := by
            obtain ⟨i, hi⟩ := mem_dom.mp ht
            exact fun e ↦ ZFSet.notMem_empty _ (e ▸ hi)
          obtain ⟨rfl, hpq⟩ := (he.resolve_left (notempty hp')).resolve_left (notempty hq')
          have hnp : Normal D p := by
            obtain ⟨n, L, hn⟩ := hn
            exact hpq.symm ▸ ⟨n, _, normal_restrict B.index_top h.ok hn hr hi'⟩
          rw [hpq, dom_restrict] at hq'
          exact h.start hβ hg hh heq hr' hp hnp hp' (hj β (ZFSet.mem_inter.mp hq').1) hpg hqh
        obtain ⟨j, hj, hm⟩ := hl.total _ (mem hp)
        rw [apply_eq_empty_of_notMem_dom hq']
        exact ⟨_, j, pre.refl _ (mem hp), pre'.top _ hj, hm⟩
      obtain ⟨i, hi, hm⟩ := hu.total _ (mem hq)
      rw [apply_eq_empty_of_notMem_dom hp']
      exact ⟨i, _, pre.top _ hi, pre'.refl _ (mem hq), hm.symm⟩
    rw [hf] at hu
    obtain ⟨g, g', h1, h2, h3, h4, h5⟩ := hl.exists_pair hu
      (M.extend _ hg).countable (M.extend _ hh).countable
      (B.subset_ext hi hg aleph1In_mem) (B.subset_ext hi hh aleph1In_mem)
      (B.rel_mem_ext hβ hg) (B.rel_mem_ext hβ hh) pre pre' start
    obtain ⟨L, hl, el, cl⟩ := exists_combine hβ (h.good hβ) hg h1
    obtain ⟨R, hr, er, cr⟩ := exists_combine hβ (h.good hβ) hh h2
    refine ⟨L, R, hl, hr, el, er, mem_of_top hβ hl hp ((el.symm ▸ hpg : _ ∈ B.res L β).1) ?_,
      mem_of_top hβ hr hq ((er.symm ▸ hqh : _ ∈ B.res R β).1) ?_, fun δ hδ ↦ ?_⟩
    · intro i hi
      rwa [cl, ← (pair_mem_condition hi' hp hi).2.2.2]
    · intro i hi
      rwa [cr, ← (pair_mem_condition hi' hq hi).2.2.2]
    rcases ZFSet.mem_insert_iff.mp hδ with rfl | hδ
    · rwa [cl, cr, el, er]
    have h' : Paired D B A J β (B.res L β) (B.res R β) := by rwa [el, er]
    exact (paired_res hi' hi (subset_insert_self β) hl hr).mp h' _ hδ

/-- Paired generics through any normal condition, changing bits only off its support. -/
theorem couple :
    ∃ G H, IsGeneric (B.poset B.index_top) G ∧ IsGeneric (B.poset B.index_top) H ∧
      r ∈ G ∧ r ∈ H ∧ Paired D B A J (aleph2In M.carrier) G H := by
  have hi : B.Index ∅ := B.index_lt (omega_subset_alephNatIn 2 ZFSet.omega_zero)
  have hs := B.index_subset hi
  obtain ⟨L, hl, hm⟩ := exists_generic M (B.poset hi) (restrict_mem_domain B.index_top hi hs hr)
  have ht : Paired D B A J ∅ L L := fun _ hβ ↦ (ZFSet.notMem_empty _ hβ).elim
  obtain ⟨G, H, hg, hh, -, -, hm1, hm2, t⟩ := (h.coupling hJ hr hn hj).extend
    B.index_top hi (fun _ h ↦ h) hs hl hl ht hr hr
    (.inr (.inr ⟨rfl, (restrict_eq_self_of_mem_fsDomain aleph2In_mem hr).symm⟩)) hm hm
  exact ⟨G, H, hg, hh, hm1, hm2, t⟩

end TopologyByExample.Forcing.MixedTower.WithHechler
