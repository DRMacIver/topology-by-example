/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SelfTree.Doubled
public import TopologyByExample.Forcing.SelfTree.Successor
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Cardinals.Unions
import TopologyByExample.Forcing.PPoint.Recursion

/-!
# Choosing all the levels

Use definable transfinite recursion to make the level choices in the model. At
each index the preceding levels form a countable tree. Depending on the index,
the empty node, the binary extensions or the countable family of branches
meeting the tests gives an admissible choice.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SelfTree

open TransitiveModel SouslinPair


variable {M : Set ZFSet.{u}} [TransitiveModel M] {α β γ δ P Q D S X Y A : ZFSet.{u}}
  {x y t z s r q p a b v w : ZFSet.{u}}
variable {f e L : ZFSet.{u}}

/-- The union of the levels strictly below a given index. -/
@[expose] def below (f α : ZFSet.{u}) : ZFSet.{u} := ZFSet.sUnion (ran (restrict f α))

/-- A sequence of sets of binary nodes. -/
structure Levels (M : Set ZFSet.{u}) [TransitiveModel M] (f : ZFSet.{u}) : Prop where
  /-- The sequence belongs to the model. -/
  mem : f ∈ M
  /-- Its domain is `ω₁`. -/
  func : ZFSet.IsFunc (aleph1In M) (powersetIn M (binSeqsIn M)) f

/-- All the choices below `δ` meet the level requirements. -/
@[expose] def Chosen (M : Set ZFSet.{u}) [TransitiveModel M] (D e f δ : ZFSet.{u}) : Prop :=
  ∀ α ∈ δ, Step M D e α (below f α) (apply f α)

namespace Levels

variable (H : Levels M f)
include H

/-- The union of the earlier levels belongs to the model. -/
theorem below_mem (hδ : δ ∈ M) : below f δ ∈ M :=
  sUnion_mem (ran_mem (restrict_mem H.mem hδ))

/-- Membership in the union of the earlier levels. -/
theorem mem_below (hs : δ ⊆ aleph1In M) :
    p ∈ below f δ ↔ ∃ α ∈ δ, p ∈ apply f α := by
  have hf := isFunc_restrict_of_subset H.func hs
  have hm (y) := mem_ran_iff (y := y) (isFunction_of_isFunc hf)
  rw [dom_eq_of_isFunc hf] at hm
  have he {α} (h : α ∈ δ) : apply (restrict f δ) α = apply f α :=
    apply_restrict (isFunction_of_isFunc H.func) ((dom_eq_of_isFunc H.func).symm ▸ hs h) h
  rw [below, ZFSet.mem_sUnion]
  constructor
  · rintro ⟨L, hL, hp⟩
    obtain ⟨α, hα, rfl⟩ := (hm _).mp hL
    exact ⟨α, hα, he hα ▸ hp⟩
  rintro ⟨α, hα, hp⟩
  exact ⟨_, (hm _).mpr ⟨α, hα, (he hα).symm⟩, hp⟩

/-- Each node lies in the internal set of binary sequences. -/
theorem sub (hs : δ ⊆ aleph1In M) : below f δ ⊆ binSeqsIn M := by
  intro p hp
  obtain ⟨α, hα, hp⟩ := (H.mem_below hs).mp hp
  exact ((mem_powersetIn binSeqsIn_mem).mp (apply_mem_codomain H.func (hs hα))).2 hp

/-- There are only countably many nodes below a countable index. -/
theorem countable (hδ : δ ∈ aleph1In M) (hc : Chosen M D e f δ) :
    IsCountableIn M (below f δ) := by
  have hd := trans aleph1In_mem hδ
  have hs := isOrdinal_aleph1In.isTransitive _ hδ
  have hf := isFunc_restrict_of_subset H.func hs
  have hr := restrict_mem H.mem hd
  refine isCountableIn_sUnion_of_isCountableIn (ran_mem hr)
    (isCountableIn_ran hd (isCountableIn_of_mem_aleph1In hδ) hr hf) (fun L hL ↦ ?_)
  obtain ⟨α, hα, rfl⟩ := (mem_ran_iff (isFunction_of_isFunc hf)).mp hL
  rw [dom_eq_of_isFunc hf] at hα
  rw [apply_restrict (isFunction_of_isFunc H.func) ((dom_eq_of_isFunc H.func).symm ▸ hs hα) hα]
  exact (hc _ hα).1.1

/-- At a chosen stage, the level index of a node is its length. -/
theorem at_level (hs : δ ⊆ aleph1In M) (hc : Chosen M D e f δ) (hα : α ∈ δ) :
    p ∈ apply f α ↔ p ∈ below f δ ∧ dom p = α := by
  refine ⟨fun hp ↦ ⟨(H.mem_below hs).mpr ⟨α, hα, hp⟩,
    ((hc _ hα).1.2.2.1 p hp).1.dom_eq⟩, fun ⟨hp, he⟩ ↦ ?_⟩
  obtain ⟨β, hβ, hp⟩ := (H.mem_below hs).mp hp
  rwa [he.symm, ((hc _ hβ).1.2.2.1 p hp).1.dom_eq]

/-- Taking a shorter initial segment amounts to comparing domains. -/
theorem shorter (hs : δ ⊆ aleph1In M) (hc : Chosen M D e f δ)
    (hα : α ⊆ δ) : p ∈ below f α ↔ p ∈ below f δ ∧ dom p ∈ α := by
  rw [H.mem_below (hα.trans hs)]
  constructor
  · rintro ⟨β, hβ, hp⟩
    obtain ⟨hp', he⟩ := (H.at_level hs hc (hα hβ)).mp hp
    exact ⟨hp', he.symm ▸ hβ⟩
  rintro ⟨hp, hd⟩
  exact ⟨_, hd, (H.at_level hs hc (hα hd)).mpr ⟨hp, rfl⟩⟩

/-- A union of chosen levels satisfies the tree requirements. -/
theorem built (hδ : δ ∈ M) (ho : ZFSet.IsOrdinal δ) (hs : δ ⊆ aleph1In M)
    (hc : Chosen M D e f δ) : Built M δ (below f δ) where
  ord := ho
  sub := hs
  mem := H.below_mem hδ
  height := fun hp ↦ ((H.shorter hs hc subset_rfl).mp hp).2
  level _ hα := ⟨_, _, fun _ ↦ H.shorter hs hc (ho.isTransitive _ hα),
    fun _ ↦ H.at_level hs hc hα, (hc _ hα).1⟩

/-- Every sequence of chosen levels below a countable index admits a next level. -/
theorem next (hD : D ∈ M) (he : e ∈ M) (hδ : δ ∈ aleph1In M) (hc : Chosen M D e f δ) :
    ∃ L ∈ M, Step M D e δ (below f δ) L := by
  have ho := isOrdinal_aleph1In (M := M)
  have hb := H.built (trans aleph1In_mem hδ) (ho.mem hδ) (ho.isTransitive _ hδ) hc
  have hs := H.countable hδ hc
  rcases closed_or_succ hδ with h | ⟨β, -, rfl⟩
  · by_cases h0 : δ = ∅
    · subst δ
      have hE : below f ∅ = ∅ := ZFSet.ext fun _ ↦
        ⟨fun hp ↦ (ZFSet.notMem_empty _ (hb.height hp)).elim,
          fun hp ↦ (ZFSet.notMem_empty _ hp).elim⟩
      rw [hE]
      exact step_zero D e
    have hl : IsLimitOrdinal δ := ⟨ho.mem hδ, h0, h⟩
    exact Lower.step ⟨hδ, hl, hb.mem, hs, hb.normal hl, hb.patching, hb.projects h⟩ hD he
  exact hb.step_succ hs D e

end Levels

private def Rule (M : Set ZFSet.{u}) [TransitiveModel M] (D e α r L : ZFSet.{u}) : Prop :=
  ∃ P ∈ powersetIn M (binSeqsIn M),
    (∀ x ∈ binSeqsIn M, x ∈ P ↔ ∃ β ∈ α, x ∈ apply r β) ∧ Step M D e α P L

private theorem rule_iff (H : Levels M f) (hα : α ∈ aleph1In M) :
    Rule M D e α (restrict f α) L ↔ Step M D e α (below f α) L := by
  have hs := isOrdinal_aleph1In.isTransitive _ hα
  have hm (x) : x ∈ below f α ↔ ∃ β ∈ α, x ∈ apply (restrict f α) β := by
    rw [H.mem_below hs]
    refine exists_congr fun β ↦ and_congr_right fun hβ ↦ ?_
    rw [apply_restrict (isFunction_of_isFunc H.func)
      ((dom_eq_of_isFunc H.func).symm ▸ hs hβ) hβ]
  constructor
  · rintro ⟨P, hP, hh, h⟩
    have hp := ((mem_powersetIn binSeqsIn_mem).mp hP).2
    have he : P = below f α := ZFSet.ext fun x ↦
      ⟨fun hx ↦ (hm x).mpr ((hh x (hp hx)).mp hx),
        fun hx ↦ (hh x (H.sub hs hx)).mpr ((hm x).mp hx)⟩
    exact he ▸ h
  exact fun h ↦ ⟨_, (mem_powersetIn binSeqsIn_mem).mpr
    ⟨H.below_mem (trans aleph1In_mem hα), H.sub hs⟩, fun x _ ↦ hm x, h⟩

/-- The level choices can be made inside the model. -/
theorem exists_levels (hD : D ∈ M) (he : e ∈ M) :
    ∃ f, Levels M f ∧ Chosen M D e f (aleph1In M) := by
  have h1 := aleph1In_mem (M := M)
  have ho := isOrdinal_aleph1In (M := M)
  have hb := binSeqsIn_mem (M := M)
  have hB := powersetIn_mem hb
  have hs := definable_step hD he
  have hr : Definable3 M (Rule M D e) := by unfold Rule; zfdef [hs]
  have h0 : (∅ : ZFSet.{u}) ∈ powersetIn M (binSeqsIn M) :=
    (mem_powersetIn hb).mpr ⟨empty_mem M, fun _ h ↦ (ZFSet.notMem_empty _ h).elim⟩
  obtain ⟨f, hf, hff, h⟩ := exists_recursion_of_definable h1 ho hB h0 hr
  have H : Levels M f := ⟨hf, hff⟩
  refine ⟨f, H, ?_⟩
  intro α hα
  induction α using ZFSet.inductionOn with
  | _ α ih =>
    have hc : Chosen M D e f α := fun β hβ ↦ ih β hβ (ho.isTransitive.mem_trans hβ hα)
    obtain ⟨L, hL, hl⟩ := H.next hD he hα hc
    have hs : L ⊆ binSeqsIn M := fun x hx ↦
      mem_binSeqsIn.mpr ⟨trans hL hx, α, hα, (hl.1.2.2.1 x hx).1⟩
    exact (rule_iff H hα).mp (h α hα ⟨L, (mem_powersetIn hb).mpr ⟨hL, hs⟩,
      (rule_iff H hα).mpr hl⟩)

end TopologyByExample.Forcing.SelfTree
