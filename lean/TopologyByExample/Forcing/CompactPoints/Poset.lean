/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactPoints.Promise
public import TopologyByExample.Forcing.FarRelationRows.Components
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.Sequence.NaturalNumbers

/-!
# The poset for a sequence of closed sets of points

Let `R` be a relation of being far between sets of natural numbers, and let `ω₁` points and a
decreasing sequence of sets of points be given. A condition of the poset consists of a countable
set of points, a countable ordinal `β` and a countable set of promises. Some set belonging to all
these points is far from a set belonging to all points of the set with number `β`. A stronger
condition adds points of the set with number `β` only, and it adds them inside of uncountably many
sets of each promise.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel TreePoset FarRelationRows

variable {V : Set ZFSet.{u}} [TransitiveModel V] {R k I : ZFSet.{u}}
variable {f p q r s t W α β ξ Φ : ZFSet.{u}}

/-- The set of promises. -/
def proms (V : Set ZFSet.{u}) [TransitiveModel V] (R k I : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (IsPromise V R k I) (powersetIn V (ZFSet.prod (aleph1In V) (realsIn V)))

/-- The possible pairs of the second and the third component of a condition. -/
abbrev rests (V : Set ZFSet.{u}) [TransitiveModel V] (R k I : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.prod (aleph1In V) (ctbl V (proms V R k I))

/-- Some set belonging to all members of `s` is far from a set which belongs to all points of the
set with number `β` of the sequence. -/
def Apart (V : Set ZFSet.{u}) [TransitiveModel V] (R k I s β : ZFSet.{u}) : Prop :=
  ∃ W ∈ realsIn V, ∃ b ∈ realsIn V, Far R W b ∧ (∀ ξ ∈ s, In k ξ W) ∧ Within V k I β b

/-- The set of conditions. -/
def conds (V : Set ZFSet.{u}) [TransitiveModel V] (R k I : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ Apart V R k I (sup p) (ht p))
    (ZFSet.prod (ZFSet.prod (supps V) (rests V R k I)) {pars V R k I})

/-- The order of the conditions. -/
def CondLe (k I q p : ZFSet.{u}) : Prop :=
  sup p ⊆ sup q ∧ ht p ⊆ ht q ∧ (∀ ξ ∈ sup q, ξ ∉ sup p → At I ξ (ht p)) ∧
    ∀ f ∈ pro p, restr k f (sup q) (sup p) ∈ pro q

theorem mk_mem : cond V R k I s β Φ ∈ conds V R k I ↔ s ∈ supps V ∧ β ∈ aleph1In V ∧
    Φ ∈ ctbl V (proms V R k I) ∧ Apart V R k I s β := by
  rw [conds, ZFSet.mem_sep, sup_mk, ht_mk, FarRelationRows.cond,
    ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, ZFSet.pair_mem_prod, ZFSet.mem_singleton]
  tauto

theorem eq_mk (hp : p ∈ conds V R k I) : p = cond V R k I (sup p) (ht p) (pro p) := by
  obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
  obtain ⟨s, -, z, hz, rfl⟩ := ZFSet.mem_prod.mp hx
  obtain ⟨β, -, Φ, -, rfl⟩ := ZFSet.mem_prod.mp hz
  obtain rfl := ZFSet.mem_singleton.mp hy
  change cond V R k I s β Φ = cond V R k I (sup (cond V R k I s β Φ)) (ht (cond V R k I s β Φ))
    (pro (cond V R k I s β Φ))
  rw [sup_mk, ht_mk, pro_mk]

theorem mem_conds (hp : p ∈ conds V R k I) : sup p ∈ supps V ∧ ht p ∈ aleph1In V ∧
    pro p ∈ ctbl V (proms V R k I) ∧ Apart V R k I (sup p) (ht p) := by
  rw [eq_mk hp, mk_mem] at hp
  exact hp

theorem CondLe.refl : CondLe k I p p :=
  ⟨fun _ h ↦ h, fun _ h ↦ h, fun _ h h' ↦ (h' h).elim, fun _ hf ↦ restr_self.symm ▸ hf⟩

theorem mem_proms : f ∈ proms V R k I ↔ f ∈ V ∧ f ⊆ ZFSet.prod (aleph1In V) (realsIn V) ∧
    IsPromise V R k I f := by
  rw [proms, ZFSet.mem_sep, mem_powersetIn FarRelationRows.prod_mem', and_assoc]

namespace PointSetting

variable (S : PointSetting V R k I)

include S

theorem proms_mem : proms V R k I ∈ V :=
  sep_mem_of_definable S.definable_isPromise (powersetIn_mem FarRelationRows.prod_mem')

theorem rests_mem : rests V R k I ∈ V := prod_mem aleph1In_mem (ctbl_mem S.proms_mem)

theorem pars_mem : pars V R k I ∈ V :=
  pair_mem (pair_mem S.rel_mem S.filt_mem) (pair_mem S.seq_mem realsIn_mem)

theorem conds_mem : conds V R k I ∈ V := by
  have hP := realsIn_mem (V := V)
  have h1 := S.rel_mem
  have h2 := S.filt_mem
  have h3 := S.seq_mem
  refine sep_mem_of_definable ?_ (prod_mem (prod_mem supps_mem S.rests_mem)
    (singleton_mem S.pars_mem))
  have h4 := aleph1In_mem (M := V)
  unfold Apart Within At Far In
  zfdef [definable_sup, definable_ht] <;>
    first | exact fun _ ↦ sup_mem | exact fun _ ↦ ht_mem

theorem definable_condLe : Definable2 V (CondLe k I) := by
  have h2 := S.filt_mem
  have h3 := S.seq_mem
  have h : Definable2 V fun q p : ZFSet.{u} ↦
      ((sup p ⊆ sup q ∧ ht p ⊆ ht q ∧ ∀ ξ ∈ sup q, ξ ∉ sup p →
        ZFSet.pair ξ (ht p) ∈ I) ∧
      ∀ f ∈ pro p, ∃ g ∈ pro q, g = restr k f (sup q) (sup p)) := by
    refine .and ?_ (.ball' (defTerm_pro (.var 1)) (.bex' (defTerm_pro (.var 1))
      (definable_restr h2 (.var 0) (.var 1) (defTerm_sup (.var 2)) (defTerm_sup (.var 3)))))
    zfdef [definable_sup, definable_ht] <;>
      first | exact fun _ ↦ sup_mem | exact fun _ ↦ ht_mem
  refine h.of_iff fun ρ _ ↦ ?_
  simp only [exists_eq_right, and_assoc]
  exact Iff.rfl

theorem condLe_trans (hp : p ∈ conds V R k I) (h : CondLe k I r q)
    (h' : CondLe k I q p) : CondLe k I r p := by
  refine ⟨fun _ hx ↦ h.1 (h'.1 hx), fun _ hx ↦ h.2.1 (h'.2.1 hx), fun ξ hξ hp' ↦ ?_,
    fun f hf ↦ restr_restr h'.1 h.1 ▸ h.2.2.2 _ (h'.2.2.2 f hf)⟩
  by_cases hq' : ξ ∈ sup q
  · exact h'.2.2.1 ξ hq' hp'
  · exact S.at_le h'.2.1 (mem_conds hp).2.1 (h.2.2.1 ξ hξ hq')

theorem condLe_one (hp : p ∈ conds V R k I) : CondLe k I p (cond V R k I ∅ ∅ ∅) := by
  refine ⟨?_, ?_, fun ξ hξ _ ↦ ?_, fun f hf ↦ ?_⟩
  · rw [sup_mk]
    exact ZFSet.empty_subset _
  · rw [ht_mk]
    exact ZFSet.empty_subset _
  · rw [ht_mk]
    exact S.at_zero (((mem_ctbl aleph1In_mem).mp (mem_conds hp).1).2.1 hξ)
  · rw [pro_mk] at hf
    exact (ZFSet.notMem_empty _ hf).elim

theorem one_mem : cond V R k I ∅ ∅ ∅ ∈ conds V R k I := by
  have h0 : ∅ ∈ realsIn V := mem_reals.mpr ⟨empty_mem V, ZFSet.empty_subset _⟩
  refine mk_mem.mpr ⟨(mem_ctbl aleph1In_mem).mpr ⟨empty_mem V, ZFSet.empty_subset _,
    isCountableIn_empty⟩, omega_subset_aleph1In ZFSet.omega_zero, (mem_ctbl S.proms_mem).mpr
      ⟨empty_mem V, ZFSet.empty_subset _, isCountableIn_empty⟩, ∅, h0, _, omega_reals, S.far_empty,
        fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun ξ hξ _ ↦ S.in_omega hξ⟩

/-- The poset which adds a free sequence for the relation. -/
def poset : ForcingPoset V where
  P := conds V R k I
  le := ZFSet.pairSep (CondLe k I) (conds V R k I) (conds V R k I)
  one := cond V R k I ∅ ∅ ∅
  P_mem := S.conds_mem
  le_mem := pairSep_mem S.definable_condLe S.conds_mem S.conds_mem
  one_mem := trans S.conds_mem S.one_mem
  one_mem_P := S.one_mem
  le_subset := fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  le_refl := fun p hp ↦ pair_mem_pairSep.mpr ⟨hp, hp, .refl⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨hp, hq, h₁⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, hr, h₂⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hp, hr, S.condLe_trans hr h₁ h₂⟩
  le_one := fun p hp ↦ pair_mem_pairSep.mpr ⟨hp, S.one_mem, S.condLe_one hp⟩

theorem le_iff : S.poset.Le q p ↔ q ∈ conds V R k I ∧ p ∈ conds V R k I ∧ CondLe k I q p :=
  pair_mem_pairSep

end PointSetting

end TopologyByExample.Forcing.CompactPoints
