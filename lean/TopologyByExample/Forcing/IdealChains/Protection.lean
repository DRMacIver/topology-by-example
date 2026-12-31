/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.IdealChains.Masks
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Keeping a promise in the limit

Given a promise at a condition, find one avoidable set of points such that all later
extensions respecting this restriction preserve room for that promise, even in their
union. Use a bound in the product ideal for the projections of all conditions in the
submodel, with a finite adjustment depending on the promise.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomTrees.IdealChains

open TransitiveModel PPointLimit TreePoset

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {U B F Y x S x' S' w : ZFSet.{u}}

/-- Bounded condition ensuring that a promise survives extensions avoiding `B`. -/
@[expose] def Protect (W C E U F Y x B : ZFSet.{u}) : Prop :=
  ∃ w ∈ C, HoldsForm W C E F Y w ∧ ∀ I ∈ F, ∀ a ∈ W,
    (ZFSet.pair I a ∈ x ∨ ZFSet.pair I a ∈ U ∧ ZFSet.pair I a ∉ B) → ZFSet.pair I a ∈ w

theorem pureDelta0_protect (W C E U F Y x B : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
      Protect (ρ W) (ρ C) (ρ E) (ρ U) (ρ F) (ρ Y) (ρ x) (ρ B)) :=
  .bex C ((pureDelta0_holdsForm (W + 1) (C + 1) (E + 1) (F + 1) (Y + 1) 0).and
    (.ball (F + 1) (.ball (W + 2) (((PureDelta0.pair_mem 1 0 (x + 3)).or
      ((PureDelta0.pair_mem 1 0 (U + 3)).and (.not (.pair_mem 1 0 (B + 3))))).imp
        (.pair_mem 1 0 2)))))

/-- The required predicate with the sets of a transitive model as parameters. -/
abbrev Protects (V : Set ZFSet.{u}) [TransitiveModel V] (U F Y x B : ZFSet.{u}) : Prop :=
  Protect (aleph1In V) (ctbl V (points V)) (finSubsetsIn V (points V)) U F Y x B

theorem holds_of_protects (h : Protects V U F Y x B) (hFY : ZFSet.pair F Y ∈ promises V)
    (hx' : x' ⊆ U) (ha : ∀ z ∈ x', z ∈ B → z ∈ x) : Holds V x' F Y := by
  obtain ⟨w, -, hr, hw⟩ := h
  obtain ⟨⟨hF, hf⟩, -⟩ := pair_mem_promises.mp hFY
  refine Room.mono ((holdsForm_iff hF hf).mp hr) (fun z hz ↦ ?_)
  obtain ⟨hz, hzd⟩ := ZFSet.mem_inter.mp hz
  obtain ⟨I, hI, a, hω, rfl⟩ := ZFSet.mem_prod.mp hzd
  refine ZFSet.mem_inter.mpr ⟨hw _ hI _ hω ?_, hzd⟩
  by_cases hb : ZFSet.pair I a ∈ B
  · exact .inl (ha _ hz hb)
  · exact .inr ⟨hx' hz, hb⟩

/-- A member of the product ideal is a countable set of points. -/
theorem ctbl_of_product (hF : F ⊆ goods V) (hFV : F ∈ V) (hw : w ∈ prodIdeal V F) :
    w ∈ ctbl V (points V) := by
  obtain ⟨⟨hw, hws, hwc⟩, -⟩ := (mem_prodIdeal hFV).mp hw
  refine (mem_ctbl points_mem).mpr ⟨hw, fun z hz ↦ ?_, hwc⟩
  obtain ⟨I, hi, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hws hz)
  exact ZFSet.pair_mem_prod.mpr ⟨hF hi, ha⟩

/-- A bound modulo finite sets for all projections, including when `F` is external to `U`. -/
private theorem bound (hU : U ∈ V) (hc : IsCountableIn V U)
    (hF : F ⊆ goods V) (hf : Set.Finite {I | I ∈ F}) :
    ∃ w ∈ prodIdeal V F, ∀ x S, ZFSet.pair x S ∈ idealConds V → ZFSet.pair x S ∈ U →
      Almost (x ∩ ZFSet.prod F (aleph1In V)) w := by
  have hD := prod_mem (mem_of_finite hF hf) (aleph1In_mem (M := V))
  have hI := directed_of_goods hF hf
  have hA := inter_mem (idealConds_mem (V := V)) hU
  obtain ⟨f, hfm, hff, hs⟩ := exists_selector_of_definable hA hI.mem
    (P := fun p z ↦ ∃ x ∈ V, ∃ S ∈ V, p = ZFSet.pair x S ∧
      z = x ∩ ZFSet.prod F (aleph1In V))
    (by zfdef) fun p hp ↦ by
      have hpc := (ZFSet.mem_inter.mp hp).1
      obtain ⟨x, S, rfl⟩ := exists_of_mem_idealConds hpc
      obtain ⟨⟨hx, -, hxc⟩, ⟨hS, -⟩, hfit, -⟩ := mem_idealConds.mp hpc
      exact ⟨_, inter_mem_prodIdeal (mem_of_finite hF hf) hx hxc fun I hI ↦ hfit I (hF hI),
        _, hx, _, hS, rfl, rfl⟩
  obtain ⟨w, hw, hb⟩ := hI.directed _ (ran_mem hfm) (ran_subset_of_isFunc hff)
    (isCountableIn_ran hA (isCountableIn_of_subset hA hU
      (fun _ h ↦ (ZFSet.mem_inter.mp h).2) hc) hfm hff)
  refine ⟨_, hw, fun x S hp hpU ↦ hb _ ?_⟩
  have h := ZFSet.mem_inter.mpr ⟨hp, hpU⟩
  obtain ⟨x', -, S', -, heq, h'⟩ := hs _ h
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  exact mem_ran.mpr ⟨_, (pair_mem_iff_apply_eq hff h).mpr h'⟩

/-- For any promise with room now, one avoidable set suffices to keep it. -/
theorem exists_mask (hU : U ∈ V) (hc : IsCountableIn V U)
    (hp : ZFSet.pair x S ∈ idealConds V) (hFY : ZFSet.pair F Y ∈ promises V)
    (hh : Holds V x F Y) : ∃ B, Mask V U B ∧ Protects V U F Y x B := by
  obtain ⟨⟨hF, hf⟩, hY, -⟩ := pair_mem_promises.mp hFY
  have hFV := mem_of_finite hF hf
  have hI := directed_of_goods hF hf
  let D := ZFSet.prod F (aleph1In V)
  have hD : D ∈ V := prod_mem hFV aleph1In_mem
  obtain ⟨⟨hx, -, hxc⟩, -, hfit, -⟩ := mem_idealConds.mp hp
  have hx' := inter_mem_prodIdeal hFV hx hxc fun I hI ↦ hfit I (hF hI)
  obtain ⟨z, hz, hb⟩ := bound hU hc hF hf
  obtain ⟨e, he, -, he'⟩ := Room.exists_remove hI hh hY (inter_mem hx hD) hz
  have heV := trans (finSubsetsIn_mem hD) he
  let w := (x ∩ D) ∪ (z \ e)
  have hw : w ∈ prodIdeal V F := hI.union _ hx' _
    (hI.down _ hz _ (sdiff_mem (trans hI.mem hz) heV) fun _ h ↦ (ZFSet.mem_sdiff.mp h).1)
  have hroom : Room (prodIdeal V F) Y w := he' w fun _ h ↦
    (ZFSet.mem_union.mp h).imp_right ZFSet.mem_sdiff.mp
  let B := (U ∩ D) \ w
  have hBm {b} : b ∈ B ↔ (b ∈ U ∧ b ∈ D) ∧ b ∉ w := by rw [ZFSet.mem_sdiff, ZFSet.mem_inter]
  refine ⟨B, ⟨sdiff_mem (inter_mem hU hD) (trans hI.mem hw),
    fun _ h ↦ (hBm.mp h).1.1, fun b h ↦ ?_, ?_, ?_⟩, w, ctbl_of_product hF hFV hw,
    (holdsForm_iff hF hf).mpr (Room.mono hroom fun _ h ↦ (ZFSet.mem_inter.mp h).1), ?_⟩
  · obtain ⟨I, hI, a, ha, rfl⟩ := ZFSet.mem_prod.mp (hBm.mp h).1.2
    exact ZFSet.pair_mem_prod.mpr ⟨hF hI, ha⟩
  · refine hf.subset fun I hI ↦ ?_
    obtain ⟨a, ha⟩ := mem_dom.mp hI
    exact (ZFSet.pair_mem_prod.mp (hBm.mp ha).1.2).1
  · intro x' S' hp' hpU
    refine ((hb x' S' hp' hpU).union ((mem_finSubsetsIn_iff hD).mp he).2).subset fun b h ↦ ?_
    by_cases hb' : b ∈ z
    · exact .inr (Classical.byContradiction fun hne ↦ (hBm.mp h.2).2
        (ZFSet.mem_union.mpr (.inr (ZFSet.mem_sdiff.mpr ⟨hb', hne⟩))))
    · exact .inl ⟨ZFSet.mem_inter.mpr ⟨h.1, (hBm.mp h.2).1.2⟩, hb'⟩
  · intro I hi a ha h
    have hd : ZFSet.pair I a ∈ D := ZFSet.pair_mem_prod.mpr ⟨hi, ha⟩
    rcases h with h | ⟨h, hn⟩
    · exact ZFSet.mem_union.mpr (.inl (ZFSet.mem_inter.mpr ⟨h, hd⟩))
    · exact Classical.byContradiction fun h' ↦ hn (hBm.mpr ⟨⟨h, hd⟩, h'⟩)

end TopologyByExample.Forcing.RandomTrees.IdealChains
