/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Embed
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ProjectCodes
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Restricted finite support iterations

An iteration is a frame together with a sequence of names all of which are used. A restricted
iteration has the same length, and its iterands are relations on a smaller set. The local
conditions at a stage say that the smaller iterand, in the extension by the restricted generic
filter, has the induced order, the same compatible pairs, and predense sets which stay predense.

* `Iter.le_iff`: the order of a restricted stage is the induced order, if the earlier stages are
  complete suborders and the local conditions hold.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Embed

open Forcing Forcing.TransitiveModel Project

/-- A finite support iteration all of whose names are used. -/
structure Iter (M : CTM.{u}) where
  /-- The frame. -/
  I : FSFrame M.carrier
  /-- The sequence of names. -/
  b : ZFSet.{u}
  mem : b ∈ M.carrier
  func : ZFSet.IsFunc I.L I.names b
  good : ∀ β ∈ I.L, I.Good β (I.le b β) (apply b β)

namespace Iter

variable {M : CTM.{u}}

/-- The stage `α` of an iteration. -/
abbrev at' (J : Iter M) {α : ZFSet.{u}} (hα : α ∈ insert J.I.L J.I.L) : ForcingPoset M.carrier :=
  J.I.poset J.b J.mem J.func α hα

/-- The iterand at `β`, for a filter of the stage `β`. -/
def rel (J : Iter M) (β : ZFSet.{u}) (K : Set ZFSet.{u}) : ZFSet.{u} :=
  J.I.eval (apply J.b β) (ZFSet.sep (· ∈ K) (J.I.conds β))

/-- `S` has the length of `J` and a smaller set of codes. -/
structure Sub (S J : Iter M) : Prop where
  W : S.I.W ⊆ J.I.W
  L : S.I.L = J.I.L

/-- The smaller iterand at `β` has the induced order, the same compatible pairs, and its predense
sets in the smaller extension are predense in the larger iterand. -/
structure Local (S J : Iter M) {β : ZFSet.{u}} (hβ : β ∈ insert S.I.L S.I.L) (K : Set ZFSet.{u}) :
    Prop where
  order : ∀ x ∈ S.I.W, ∀ y ∈ S.I.W,
    ZFSet.pair x y ∈ J.rel β K ↔ ZFSet.pair x y ∈ S.rel β (S.I.res K β)
  joined : ∀ x ∈ S.I.W, ∀ y ∈ S.I.W, Joined J.I.W (J.rel β K) x y →
    Joined S.I.W (S.rel β (S.I.res K β)) x y
  predense : ∀ hK₀ : IsGeneric (S.at' hβ) (S.I.res K β), ∀ B ∈ (M.extend _ hK₀).carrier,
    B ⊆ S.I.W → (∀ y ∈ S.I.W, ∃ b ∈ B, Joined S.I.W (S.rel β (S.I.res K β)) b y) →
    ∀ y ∈ J.I.W, ∃ b ∈ B, Joined J.I.W (J.rel β K) b y

variable {S J : Iter M} {α β p x y : ZFSet.{u}} {K G : Set ZFSet.{u}}

theorem mem_rel {hβ : β ∈ insert J.I.L J.I.L} (hK : IsGeneric (J.at' hβ) K) :
    ZFSet.pair x y ∈ J.rel β K ↔
      x ∈ J.I.W ∧ y ∈ J.I.W ∧ ∃ t ∈ apply (apply J.b β) (ZFSet.pair x y), t ∈ K := by
  rw [rel, FSFrame.mem_eval]
  exact and_congr_right fun _ ↦ and_congr_right fun _ ↦ exists_congr fun t ↦
    and_congr_right fun _ ↦ mem_genericSet (poset := J.at' hβ) hK.subset

theorem value_mem (S : Iter M) (hα : α ∈ insert S.I.L S.I.L) (hp : p ∈ S.I.conds α)
    (hβ : β ∈ dom p) : apply p β ∈ S.I.W := by
  have hp := (S.I.mem_conds (S.I.stage_mem hα)).1 hp
  exact (ZFSet.pair_mem_prod.1 (hp.2.1 (pair_apply_mem hp.2.2.1 hβ))).2

namespace Sub

variable (h : Sub S J)

include h

theorem stage (hα : α ∈ insert J.I.L J.I.L) : α ∈ insert S.I.L S.I.L := h.L.symm ▸ hα

theorem index (hβ : β ∈ J.I.L) : β ∈ S.I.L := h.L.symm ▸ hβ

/-- The conditions of the restricted stage are conditions of the stage. -/
theorem conds (hα : α ∈ insert J.I.L J.I.L) : S.I.conds α ⊆ J.I.conds α := by
  intro p hp
  have hM := J.I.stage_mem hα
  obtain ⟨h1, h2, h3⟩ := (S.I.mem_conds hM).1 hp
  refine (J.I.mem_conds hM).2 ⟨h1, fun z hz ↦ ?_, h3⟩
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.1 (h2 hz)
  exact ZFSet.pair_mem_prod.2 ⟨ha, h.W hb⟩

/-- A condition of a restricted stage forces the same relations in both iterations. -/
theorem nameMem_iff (hβ : β ∈ J.I.L) (hβ' : β ∈ insert J.I.L J.I.L)
    (hF : Full (S.at' (h.stage hβ')) (J.at' hβ'))
    (ho : ∀ K, IsGeneric (J.at' hβ') K →
      (ZFSet.pair x y ∈ J.rel β K ↔ ZFSet.pair x y ∈ S.rel β (S.I.res K β)))
    (hp : p ∈ S.I.conds β) (hx : x ∈ S.I.W) (hy : y ∈ S.I.W) :
    FSNameMem (J.I.conds β) (J.I.le J.b β) (apply J.b β) p x y ↔
      FSNameMem (S.I.conds β) (S.I.le S.b β) (apply S.b β) p x y := by
  have hSβ := h.index hβ
  rw [J.I.nameMem_iff_forall_generic J.mem J.func hβ' (apply_mem_codomain J.func hβ)
    (h.conds hβ' hp) (h.W hx) (h.W hy)]
  constructor
  · intro hJ q hq hqp
    obtain ⟨K, hK, hqK⟩ := exists_generic M (J.at' hβ') (h.conds hβ' hq)
    have hK₀ := hF.generic hK
    have hpK := (hK₀.upward ⟨hqK, hq⟩ hp hqp).1
    obtain ⟨-, -, t, ht, htK⟩ := (mem_rel hK₀).1 ((ho K hK).1 (hJ K hK hpK))
    obtain ⟨r, hr, hrq, hrt⟩ := hK₀.directed ⟨hqK, hq⟩ htK
    exact ⟨r, hr.2, hrq, t, ht, htK.2, hrt⟩
  · intro hS K hK hpK
    have hK₀ := hF.generic hK
    exact (ho K hK).2 ((S.I.nameMem_iff_forall_generic S.mem S.func (h.stage hβ')
      (apply_mem_codomain S.func hSβ) hp hx hy).1 hS _ hK₀ ⟨hpK, hp⟩)

/-- **The order of a restricted stage is the induced order**, if the earlier stages are complete
suborders and the order of each earlier iterand is the induced order. -/
theorem le_iff (hα : α ∈ insert J.I.L J.I.L)
    (hF : ∀ β, ∀ hβ : β ∈ α, Full (S.at' (h.stage (J.I.stage_of_mem hα hβ)))
      (J.at' (J.I.stage_of_mem hα hβ)))
    (ho : ∀ β, ∀ hβ : β ∈ α, ∀ K, IsGeneric (J.at' (J.I.stage_of_mem hα hβ)) K →
      ∀ x ∈ S.I.W, ∀ y ∈ S.I.W,
        (ZFSet.pair x y ∈ J.rel β K ↔ ZFSet.pair x y ∈ S.rel β (S.I.res K β)))
    (hp : p ∈ S.I.conds α) {q : ZFSet.{u}} (hq : q ∈ S.I.conds α) :
    (J.at' hα).Le p q ↔ (S.at' (h.stage hα)).Le p q := by
  have hM := J.I.stage_mem hα
  change _ ∈ J.I.le J.b α ↔ _ ∈ S.I.le S.b α
  rw [J.I.mem_le_iff (J.I.stage_subset hα) hM, S.I.mem_le_iff (S.I.stage_subset (h.stage hα)) hM]
  refine and_congr (iff_of_true (h.conds hα hp) hp) (and_congr (iff_of_true (h.conds hα hq) hq)
    (and_congr_right fun hd ↦ forall₂_congr fun β hβ ↦ ?_))
  have hβα := S.I.mem_dom_or_lt (h.stage hα) hq hβ
  have hβL := J.I.stage_subset hα hβα
  have hsub : β ⊆ α := (J.I.ordinal hα).isTransitive _ hβα
  rw [imp_iff_right (J.good β hβL), imp_iff_right (S.good β (h.index hβL))]
  have hx := S.value_mem (h.stage hα) hp (hd hβ)
  have hy := S.value_mem (h.stage hα) hq hβ
  exact h.nameMem_iff hβL (J.I.stage_of_mem hα hβα) (hF β hβα)
    (fun K hK ↦ ho β hβα K hK _ hx _ hy)
    (S.I.restrict_mem_conds hM (trans hM hβα) hsub hp) hx hy

end Sub

assert_standard_axioms Sub.le_iff

end Iter

end TopologyByExample.OpenProblems.CondensedTopology.SplitOrder.Embed
