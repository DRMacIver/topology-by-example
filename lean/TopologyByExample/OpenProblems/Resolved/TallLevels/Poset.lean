/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.TallLevels.Basic
public import TopologyByExample.Forcing.Cardinals.ClosureOrdinals
public import TopologyByExample.Forcing.Cardinals.RegularPowers
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# The forcing for a tall partial order

For D an infinite cardinal, use supports of size at most D in
the second successor of D. The first successor is the intended
bound for the sizes of the levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TallOrder

open ZFSet TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Parameters for the forcing. -/
structure Params (M : Set ZFSet.{u}) [TransitiveModel M] where
  /-- Support size bound. -/
  D : ZFSet.{u}
  mem : D ∈ M
  card : IsCardinalIn M D
  inf : omega ⊆ D

namespace Params

variable (c : Params M) {p q x : ZFSet.{u}}

/-- Width bound. -/
abbrev W := cardSuccIn M c.D

/-- Length. -/
abbrev K := cardSuccIn M c.W

theorem wm : c.W ∈ M := cardSuccIn_mem c.mem
theorem km : c.K ∈ M := cardSuccIn_mem c.wm

theorem wr : IsRegularCardinalIn M c.W :=
  (isRegularCardinalIn_cardSuccIn c.mem c.card c.inf).1

theorem kr : IsRegularCardinalIn M c.K :=
  (isRegularCardinalIn_cardSuccIn c.wm c.wr.1 c.wr.2.1).1

theorem dw : c.D ∈ c.W := mem_cardSuccIn_of_isOrdinal c.mem c.card.1

theorem wk : c.W ∈ c.K := mem_cardSuccIn_of_isOrdinal c.wm c.wr.1.1

theorem ord : c.K.IsOrdinal := c.kr.1.1

theorem dk : c.D ∈ c.K := c.ord.subset_of_mem c.wk c.dw

theorem ow : omega ∈ c.W := by
  rcases isOrdinal_omega.mem_trichotomous c.card.1 with h | h | h
  · exact c.wr.1.1.subset_of_mem c.dw h
  · exact h.symm ▸ c.dw
  exact (mem_irrefl _ (c.inf h)).elim

theorem ok : omega ∈ c.K := c.ord.subset_of_mem c.wk c.ow

theorem kmem (hx : x ∈ c.K) : x ∈ M := trans c.km hx

theorem small_sub {A B : ZFSet.{u}} (ha : A ∈ M) (hb : B ∈ M)
    (hs : A ⊆ B) (h : HasInjectionIn M B c.D) : HasInjectionIn M A c.D :=
  hasInjectionIn_trans ha hb c.mem (hasInjectionIn_of_subset ha hs) h

theorem small_union {A B : ZFSet.{u}} (ha : A ∈ M) (hb : B ∈ M)
    (hA : HasInjectionIn M A c.D) (hB : HasInjectionIn M B c.D) : HasInjectionIn M (A ∪ B) c.D :=
  hasInjectionIn_union_of_card c.mem c.card c.inf ha hb hA hB

theorem small_insert {A : ZFSet.{u}} (ha : A ∈ M) (hx : x ∈ M) (hA : HasInjectionIn M A c.D) :
    HasInjectionIn M (insert x A) c.D :=
  hasInjectionIn_insert_of_infinite c.mem (hasInjectionIn_of_subset omega_mem c.inf) ha hx hA

/-- The set of partial orders used as conditions. -/
def pool := ZFSet.sep (fun p ↦ Shape c.K p ∧ HasInjectionIn M (dom p) c.D)
  (powersetIn M (prod c.K c.K))

theorem pool_mem : c.pool ∈ M := by
  have h := definable_shape c.km
  have hd := c.mem
  refine sep_mem_of_definable ?_ (powersetIn_mem (prod_mem c.km c.km))
  have hh := definable_hasInjectionIn (V := M)
  zfdef [h, hh]

theorem mem_pool : p ∈ c.pool ↔ p ∈ M ∧ Shape c.K p ∧ HasInjectionIn M (dom p) c.D := by
  rw [pool, mem_sep, mem_powersetIn (prod_mem c.km c.km)]
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, h.2.1.1⟩, h.2⟩⟩

theorem obj (hp : p ∈ c.pool) : p ∈ M := (c.mem_pool.mp hp).1

theorem shape (hp : p ∈ c.pool) : Shape c.K p := (c.mem_pool.mp hp).2.1

theorem size (hp : p ∈ c.pool) : HasInjectionIn M (dom p) c.D := (c.mem_pool.mp hp).2.2

theorem init : ∅ ∈ c.pool := by
  refine c.mem_pool.mpr ⟨empty_mem _, ?_, hasInjectionIn_of_subset (dom_mem (empty_mem _)) ?_⟩
  · simp [Shape, Rel]
  intro x hx
  obtain ⟨y, hy⟩ := mem_dom.mp hx
  exact (notMem_empty _ hy).elim

/-- Force by extension preserving old meets. -/
def poset : ForcingPoset M where
  P := c.pool
  le := ZFSet.pairSep (End c.K) c.pool c.pool
  one := ∅
  P_mem := c.pool_mem
  le_mem := pairSep_mem (definable_end c.km) c.pool_mem c.pool_mem
  one_mem := empty_mem _
  one_mem_P := c.init
  le_subset z hz := by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := mem_pairSep.mp hz
    exact pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl p hp := pair_mem_pairSep.mpr ⟨hp, hp, End.refl (c.shape hp)⟩
  le_trans p q r h h' := by
    obtain ⟨hp, _, e⟩ := pair_mem_pairSep.mp h
    obtain ⟨_, hr, e'⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hp, hr, e.trans e' (c.shape hp)⟩
  le_one p hp := pair_mem_pairSep.mpr ⟨hp, c.init, empty_subset _, by
    intro x hx
    obtain ⟨y, hy⟩ := mem_dom.mp hx
    exact (notMem_empty _ hy).elim⟩

theorem le_iff : c.poset.Le p q ↔ p ∈ c.pool ∧ q ∈ c.pool ∧ End c.K p q :=
  pair_mem_pairSep

end Params

end TopologyByExample.Forcing.TallOrder
