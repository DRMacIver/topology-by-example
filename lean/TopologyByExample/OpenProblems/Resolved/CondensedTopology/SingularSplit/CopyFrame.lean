/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.CopyCodes
public import TopologyByExample.Forcing.Iteration.FiniteSupport.ChainCondition
import TopologyByExample.Forcing.Cardinals.Finite
import TopologyByExample.Forcing.Iteration.FiniteSupport.Stage

/-!
# Motions of a finite support iteration

Let a permutation of the codes act on the finite partial functions which are the conditions of a
finite support iteration by moving their values. If the relation named at each stage is invariant
under the permutation, then the permutation preserves the order of every stage. Several
permutations are treated at once, so that the invariance at a stage may use the action of all of
them on the earlier iteration. For the automorphisms of a memory this gives the supports and the
action on the conditions of all stages.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel SplitModel SplitModel.Atoms

namespace Motion

section

variable {V : Set ZFSet.{u}} [TransitiveModel V] {I : FSFrame V} {U : ZFSet.{u}} {m : Motion V U}
  {p t x z β : ZFSet.{u}}

/-- A motion acting on the conditions of a frame by moving their values. -/
structure ActsOn (m : Motion V U) (I : FSFrame V) : Prop where
  /-- Conditions are codes. -/
  sub : I.conds I.L ⊆ U
  /-- The carrier of the iterands is invariant. -/
  carrier : ∀ w, m.fn w ∈ I.W ↔ w ∈ I.W
  /-- The motion acts elementwise on conditions. -/
  set : ∀ p ∈ I.conds I.L, ∀ t, t ∈ m.fn p ↔ ∃ z ∈ p, t = m.fn z
  /-- The stage of a coordinate is fixed. -/
  pair : ∀ β ∈ I.L, ∀ w ∈ I.W, m.fn (ZFSet.pair β w) = ZFSet.pair β (m.fn w)

/-- Moving the values of a condition gives a condition. -/
theorem exists_values {g : ZFSet.{u} → ZFSet.{u}} (hg : ∀ w ∈ I.W, g w ∈ I.W)
    (hp : p ∈ I.conds I.L) : ∃ a ∈ I.conds I.L, ∀ t, t ∈ a ↔
      ∃ β y, ZFSet.pair β y ∈ p ∧ t = ZFSet.pair β (g y) := by
  obtain ⟨hpV, hs, hf, hd⟩ := (I.mem_conds I.L_mem).1 hp
  have hfin := (isFiniteIn_of_isFunction_dom_finite hpV hf hd).finite
  let K : Set ZFSet.{u} := {t | ∃ β y, ZFSet.pair β y ∈ p ∧ t = ZFSet.pair β (g y)}
  have hK : K.Finite := by
    refine finite_of_relation hfin
      (fun z t ↦ ∃ β y, z = ZFSet.pair β y ∧ t = ZFSet.pair β (g y)) ?_ ?_
    · rintro - - - - ⟨β, y, rfl, rfl⟩ ⟨β', y', he, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
      rfl
    · rintro t ⟨β, y, h, rfl⟩
      exact ⟨_, h, β, y, rfl, rfl⟩
  have hKs : ∀ t ∈ K, t ∈ ZFSet.prod I.L I.W := by
    rintro t ⟨β, y, h, rfl⟩
    obtain ⟨hβ, hy⟩ := ZFSet.pair_mem_prod.1 (hs h)
    exact ZFSet.pair_mem_prod.2 ⟨hβ, hg y hy⟩
  obtain ⟨a, ha, haf, hm⟩ := exists_isFiniteIn_of_finite hK fun t ht ↦
    trans (prod_mem I.L_mem I.W_mem) (hKs t ht)
  refine ⟨a, (I.mem_conds I.L_mem).2 ⟨ha, fun t ht ↦ hKs t ((hm t).1 ht), ⟨fun t ht ↦ ?_,
    fun β x x' h h' ↦ ?_⟩, isFiniteIn_of_finite (dom_mem ha) (finite_dom haf.finite)⟩, hm⟩
  · obtain ⟨β, y, -, rfl⟩ := (hm t).1 ht
    exact ⟨β, _, rfl⟩
  · obtain ⟨_, y, hy, he⟩ := (hm _).1 h
    obtain ⟨_, y', hy', he'⟩ := (hm _).1 h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he'
    rw [hf.2 _ _ _ hy hy']

namespace ActsOn

variable (h : m.ActsOn I)

include h

theorem mem_image (hp : p ∈ I.conds I.L) :
    t ∈ m.fn p ↔ ∃ β y, ZFSet.pair β y ∈ p ∧ t = ZFSet.pair β (m.fn y) := by
  have hs := ((I.mem_conds I.L_mem).1 hp).2.1
  rw [h.set p hp]
  constructor
  · rintro ⟨z, hz, rfl⟩
    obtain ⟨β, hβ, y, hy, rfl⟩ := ZFSet.mem_prod.1 (hs hz)
    exact ⟨β, y, hz, h.pair β hβ y hy⟩
  · rintro ⟨β, y, hz, rfl⟩
    obtain ⟨hβ, hy⟩ := ZFSet.pair_mem_prod.1 (hs hz)
    exact ⟨_, hz, (h.pair β hβ y hy).symm⟩

theorem pair_mem_image (hp : p ∈ I.conds I.L) :
    ZFSet.pair β x ∈ m.fn p ↔ ∃ y, ZFSet.pair β y ∈ p ∧ x = m.fn y := by
  rw [h.mem_image hp]
  constructor
  · rintro ⟨_, y, hy, he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he
    exact ⟨y, hy, rfl⟩
  · rintro ⟨y, hy, rfl⟩
    exact ⟨β, y, hy, rfl⟩

theorem image_mem (hp : p ∈ I.conds I.L) : m.fn p ∈ I.conds I.L := by
  obtain ⟨a, ha, he⟩ := exists_values (fun w ↦ (h.carrier w).2) hp
  rwa [show m.fn p = a from ZFSet.ext fun t ↦ (h.mem_image hp).trans (he t).symm]

theorem mem_conds : m.fn p ∈ I.conds I.L ↔ p ∈ I.conds I.L := by
  refine ⟨fun hp ↦ ?_, h.image_mem⟩
  obtain ⟨a, ha, he⟩ := exists_values (g := m.fn.symm)
    (fun w hw ↦ (h.carrier _).1 (by simpa using hw)) hp
  have hs := ((I.mem_conds I.L_mem).1 hp).2.1
  have hq : m.fn a = m.fn p := by
    ext t
    rw [h.mem_image ha]
    constructor
    · rintro ⟨β, y, hy, rfl⟩
      obtain ⟨_, y', hy', he'⟩ := (he _).1 hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 he'
      rwa [Equiv.apply_symm_apply]
    · intro ht
      obtain ⟨β, -, y, -, rfl⟩ := ZFSet.mem_prod.1 (hs ht)
      exact ⟨β, m.fn.symm y, (he _).2 ⟨β, y, ht, rfl⟩, by rw [Equiv.apply_symm_apply]⟩
  exact m.fn.injective hq ▸ ha

theorem dom_image (hp : p ∈ I.conds I.L) : dom (m.fn p) = dom p := by
  ext β
  rw [mem_dom, mem_dom]
  constructor
  · rintro ⟨x, hx⟩
    obtain ⟨y, hy, -⟩ := (h.pair_mem_image hp).1 hx
    exact ⟨y, hy⟩
  · rintro ⟨y, hy⟩
    exact ⟨_, (h.pair_mem_image hp).2 ⟨y, hy, rfl⟩⟩

theorem apply_image (hp : p ∈ I.conds I.L) (hβ : β ∈ dom p) :
    apply (m.fn p) β = m.fn (apply p β) :=
  apply_eq_of_mem ((I.mem_conds I.L_mem).1 (h.image_mem hp)).2.2.1 ((h.pair_mem_image hp).2
    ⟨_, pair_apply_mem ((I.mem_conds I.L_mem).1 hp).2.2.1 hβ, rfl⟩)

theorem restrict_image (hp : p ∈ I.conds I.L) (hr : restrict p β ∈ I.conds I.L) :
    restrict (m.fn p) β = m.fn (restrict p β) := by
  ext t
  rw [mem_restrict, h.mem_image hp, h.mem_image hr]
  constructor
  · rintro ⟨⟨γ, y, hy, rfl⟩, γ', hγ, ξ, he⟩
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.1 he
    exact ⟨γ, y, mem_restrict.2 ⟨hy, γ, hγ, y, rfl⟩, rfl⟩
  · rintro ⟨γ, y, hy, rfl⟩
    obtain ⟨hy, γ', hγ, ξ, he⟩ := mem_restrict.1 hy
    obtain ⟨rfl, -⟩ := ZFSet.pair_inj.1 he
    exact ⟨⟨γ, y, hy, rfl⟩, γ, hγ, _, rfl⟩

/-- The conditions of each stage are invariant. -/
theorem mem_stage {α : ZFSet.{u}} (hα : α ∈ insert I.L I.L) :
    m.fn p ∈ I.conds α ↔ p ∈ I.conds α := by
  rw [I.mem_conds_iff (I.stage_mem hα) I.L_mem (I.stage_subset hα),
    I.mem_conds_iff (I.stage_mem hα) I.L_mem (I.stage_subset hα), h.mem_conds]
  exact and_congr_right fun hp ↦ by rw [h.dom_image hp]

end ActsOn

end

section

variable {M : CTM.{u}} {I : FSFrame M.carrier} {U b : ZFSet.{u}} {ι : Type*}
  {m : ι → Motion M.carrier U}

/-- Motions which respect the relation named at each stage preserve all stages of the
iteration. The invariance at a stage may use that all the motions preserve the iteration
before this stage. -/
theorem preserves_stages (h : ∀ i, (m i).ActsOn I) (hb : b ∈ M.carrier)
    (hf : ZFSet.IsFunc I.L I.names b)
    (hc : ∀ β, ∀ hβ : β ∈ I.L, HasCCC M.carrier (I.before hb hf hβ))
    (hinv : ∀ β, ∀ hβ : β ∈ I.L, (∀ i, (m i).Preserves (I.before hb hf hβ)) →
      ∀ i, ∀ G, IsGeneric (I.before hb hf hβ) G → ∀ ξ ∈ I.W, ∀ η ∈ I.W,
        (ZFSet.pair ((m i).fn ξ) ((m i).fn η) ∈
            I.eval (apply b β) (genericSet (I.before hb hf hβ) ((m i).fn '' G)) ↔
          ZFSet.pair ξ η ∈ I.eval (apply b β) (genericSet (I.before hb hf hβ) G))) :
    ∀ α, ∀ hα : α ∈ insert I.L I.L, ∀ i, (m i).Preserves (I.poset b hb hf α hα) := by
  intro α
  induction α using ZFSet.inductionOn with
  | _ α ih =>
  intro hα i
  refine ⟨fun p ↦ (h i).mem_stage hα, fun {p q} hp hq ↦ ?_⟩
  have hαV := I.stage_mem hα
  have hs := I.stage_subset hα
  have hpL : p ∈ I.conds I.L := I.conds_mono hαV I.L_mem hs hp
  have hqL : q ∈ I.conds I.L := I.conds_mono hαV I.L_mem hs hq
  change ZFSet.pair _ _ ∈ I.le b α ↔ ZFSet.pair _ _ ∈ I.le b α
  rw [I.mem_le_iff hs hαV, I.mem_le_iff hs hαV, (h i).mem_stage hα, (h i).mem_stage hα,
    (h i).dom_image hpL, (h i).dom_image hqL]
  refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun hd ↦
    forall_congr' fun β ↦ forall_congr' fun hβ ↦ forall_congr' fun _ ↦ ?_
  have hβα : β ∈ α := ((I.mem_conds_iff hαV I.L_mem hs).1 hq).2 hβ
  have hβL := hs hβα
  have hβ' := ZFSet.mem_insert_of_mem I.L hβL
  have hβV := I.stage_mem hβ'
  have hr := I.restrict_mem_conds I.L_mem hβV (I.stage_subset hβ') hpL
  have val {r} (hr : r ∈ I.conds I.L) (hβ : β ∈ dom r) : apply r β ∈ I.W :=
    (ZFSet.pair_mem_prod.1 (((I.mem_conds I.L_mem).1 hr).2.1
      (pair_apply_mem ((I.mem_conds I.L_mem).1 hr).2.2.1 hβ))).2
  have hpr : ∀ j, (m j).Preserves (I.before hb hf hβL) := ih β hβα hβ'
  have hF := apply_mem_codomain hf hβL
  rw [(h i).restrict_image hpL (I.conds_mono hβV I.L_mem (I.stage_subset hβ') hr),
    (h i).apply_image hpL (hd hβ), (h i).apply_image hqL hβ,
    I.nameMem_iff_forall_generic hb hf hβ' hF (((h i).mem_stage hβ').2 hr)
      (((h i).carrier _).2 (val hpL (hd hβ))) (((h i).carrier _).2 (val hqL hβ)),
    I.nameMem_iff_forall_generic hb hf hβ' hF hr (val hpL (hd hβ)) (val hqL hβ)]
  exact ((hpr i).outer ((I.conds_mono hβV I.L_mem (I.stage_subset hβ')).trans
    (h i).sub)).forall_generic_iff (hc β hβL)
    (Φ := fun G ↦ ZFSet.pair (apply p β) (apply q β) ∈
      I.eval (apply b β) (genericSet (I.before hb hf hβL) G))
    (Ψ := fun G ↦ ZFSet.pair ((m i).fn (apply p β)) ((m i).fn (apply q β)) ∈
      I.eval (apply b β) (genericSet (I.before hb hf hβL) G))
    fun G hG ↦ hinv β hβL hpr i G hG _ (val hpL (hd hβ)) _ (val hqL hβ)

end

end Motion

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
