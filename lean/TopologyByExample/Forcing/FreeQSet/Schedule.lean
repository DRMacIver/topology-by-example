/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeQSet.Stages
public import TopologyByExample.Forcing.HechlerSouslin.Book
import TopologyByExample.Forcing.HereditaryRows.ListedBook
import TopologyByExample.Forcing.HereditaryRows.StageFilters
import TopologyByExample.Forcing.Iteration.Listing
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# Bookkeeping for free sets and a Q-set

Each nice relation name is scheduled cofinally often with both tags. The empty
relation thus guarantees cofinally many Hechler stages, and each nonempty thin
relation is assigned a free set stage. The other tag serves all separation requests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeQSet

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {R₀ T D J : ZFSet.{u}}

/-- All separation requests return arbitrarily late. -/
@[expose] def Separates (B : Book M) (T : ZFSet.{u}) : Prop :=
  ∀ F ∈ fsNicePreorders M.carrier, ∀ γ ∈ aleph2In M.carrier, ∃ α,
    ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧ ∀ G, ∀ hG : IsGeneric (B.poset (B.index_lt hα)) G,
      ∃ e ∈ (M.extend _ hG).carrier, Copy (M.extend _ hG).carrier
        (target (M.extend _ hG).carrier T (genericSet (B.poset (B.index_lt hα)) G)
          (B.listed (B.index_lt hα) F G)) (B.rel hα G) e

private def Lists (M : CTM.{u}) (D J : ZFSet.{u}) : Prop :=
  ∀ F ∈ fsNicePreorders M.carrier, ∀ j ∈ ZFSet.omega, ∀ γ ∈ aleph2In M.carrier,
    ∃ α ∈ aleph2In M.carrier, γ ∈ α ∧ apply D α = F ∧ apply J α = j

private theorem Lists.free (h : Lists M D J) (hb : Follows B R₀ T D J) :
    B.SchedulesCompanions Free := by
  intro F hf γ hγ
  obtain ⟨α, hα, hγα, hd, hj⟩ := h F hf ∅ ZFSet.omega_zero γ hγ
  refine ⟨α, hα, hγα, fun G hG ↦ ?_⟩
  obtain ⟨-, h⟩ | ⟨hn, -⟩ := hb.step hα (fun he ↦ ZFSet.notMem_empty _ (he ▸ hγα)) hG
  · rwa [hd] at h
  exact (hn hj).elim

private theorem Lists.separates (h : Lists M D J) (hb : Follows B R₀ T D J) : Separates B T := by
  intro F hf γ hγ
  obtain ⟨α, hα, hγα, hd, hj⟩ := h F hf _ (ZFSet.omega_succ ZFSet.omega_zero) γ hγ
  refine ⟨α, hα, hγα, fun G hG ↦ ?_⟩
  obtain ⟨he, -⟩ | ⟨-, h⟩ := hb.step hα (fun he ↦ ZFSet.notMem_empty _ (he ▸ hγα)) hG
  · exact (ZFSet.notMem_empty _ ((hj.symm.trans he) ▸ ZFSet.mem_insert ∅ ∅)).elim
  rwa [hd] at h

private theorem free_hechler (h : B.SchedulesCompanions Free) :
    ∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
      Hechler.AlwaysCopy M B.mem B.func (apply B.f α) hα := by
  obtain ⟨F, hf, h₀⟩ := Book.exists_listed_empty M
  intro γ hγ
  obtain ⟨α, hα, hγα, hc⟩ := h F hf γ hγ
  refine ⟨α, hα, hγα, fun G hG ↦ ?_⟩
  obtain ⟨⟨hn, -⟩, -⟩ | ⟨-, he⟩ := hc G hG
  · exact (hn (h₀ B _ _ G)).elim
  rw [B.aleph1_stage (B.index_lt hα) hG] at he
  exact he

/-- The iteration supplies the separation schedule, cofinal Hechler stages and the principle
of free or bounded sets in every final extension. -/
theorem Start.exists_iteration (hs : Start M R₀ T) (hGCH : GCHIn M.carrier) :
    ∃ B : Book M, Stages B R₀ T ∧ Separates B T ∧
      (∀ γ ∈ aleph2In M.carrier, ∃ α, ∃ hα : α ∈ aleph2In M.carrier, γ ∈ α ∧
        Hechler.AlwaysCopy M B.mem B.func (apply B.f α) hα) ∧
      ∀ G, ∀ hG : IsGeneric (B.poset B.index_top) G, FreeOrBoundedIn (M.extend _ hG).carrier := by
  obtain ⟨D, hd, J, hj, hf, -, hl⟩ := exists_tagged_listing fsNicePreorders_mem FSBook.empty_nice
    (hasInjectionIn_fsNicePreorders_aleph2_of_gch hGCH) omega_mem ZFSet.omega_zero
    (hasInjectionIn_of_subset omega_mem (omega_subset_alephNatIn 2))
  obtain ⟨B, hb⟩ := hs.exists_book (gchIn_implies_chIn hGCH) hd hf hj
  have h := hb.stages hs hf
  have hf' := Lists.free hl hb
  refine ⟨B, h, Lists.separates hl hb, free_hechler hf', fun _ hG ↦
    hf'.freeOrBoundedIn ?_ h.good hG⟩
  rintro V _ R S (⟨-, hc⟩ | ⟨hn, -⟩) _ h₀ ht
  exacts [hc, (hn ⟨h₀, ht⟩).elim]

end TopologyByExample.Forcing.FreeQSet
