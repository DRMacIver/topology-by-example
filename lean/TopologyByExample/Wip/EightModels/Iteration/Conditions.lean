/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Iterand
public import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Internal.Selector

/-!
# Conditions with coherent countable supports

We fix a family of patterns, and for every stage a set of entries and a relation between entries,
given by two sets. A condition is a function on a countable set of stages whose values are entries
and whose guides form a pattern of the family. Conditions are compared stage by stage, using the
restriction of the stronger condition to the earlier stages.

The stages below a cut `b` form the base of the iteration. Their entries carry no guides.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel

/-! ### Relations and their parts above a cut -/

/-- The part of `q` at arguments outside `i`. -/
def above (q i : ZFSet.{u}) : ZFSet.{u} := q \ restrict q i

theorem pair_mem_above {q i j e : ZFSet.{u}} :
    ZFSet.pair j e ∈ above q i ↔ ZFSet.pair j e ∈ q ∧ j ∉ i := by
  rw [above, ZFSet.mem_sdiff, pair_mem_restrict]
  tauto

theorem above_subset {q i : ZFSet.{u}} : above q i ⊆ q := fun _ h ↦ (ZFSet.mem_sdiff.mp h).1

/-- Relations with the same pairs are equal. -/
theorem ext_pairs {p q : ZFSet.{u}} (hp : ∀ z ∈ p, ∃ a b, z = ZFSet.pair a b)
    (hq : ∀ z ∈ q, ∃ a b, z = ZFSet.pair a b)
    (h : ∀ a b, ZFSet.pair a b ∈ p ↔ ZFSet.pair a b ∈ q) : p = q := by
  ext z
  constructor
  · intro hz
    obtain ⟨a, b, rfl⟩ := hp z hz
    exact (h a b).mp hz
  · intro hz
    obtain ⟨a, b, rfl⟩ := hq z hz
    exact (h a b).mpr hz

theorem restrict_subset {q i : ZFSet.{u}} : restrict q i ⊆ q := fun _ h ↦ (mem_restrict.mp h).1

theorem restrict_mono {p q i : ZFSet.{u}} (h : p ⊆ q) : restrict p i ⊆ restrict q i :=
  fun _ hz ↦ mem_restrict.mpr ⟨h (mem_restrict.mp hz).1, (mem_restrict.mp hz).2⟩

theorem isFunction_mono {p q : ZFSet.{u}} (hq : IsFunction q) (h : p ⊆ q) : IsFunction p :=
  ⟨fun z hz ↦ hq.1 z (h hz), fun a b c hb hc ↦ hq.2 a b c (h hb) (h hc)⟩

theorem dom_mono {p q : ZFSet.{u}} (h : p ⊆ q) : dom p ⊆ dom q := fun _ ha ↦
  let ⟨b, hb⟩ := mem_dom.mp ha
  mem_dom.mpr ⟨b, h hb⟩

theorem dom_union {p q : ZFSet.{u}} : dom (p ∪ q) = dom p ∪ dom q := by
  ext a
  simp only [mem_dom, ZFSet.mem_union]
  exact exists_or

theorem isFunction_union {p q : ZFSet.{u}} (hp : IsFunction p) (hq : IsFunction q)
    (h : ∀ a b c, ZFSet.pair a b ∈ p → ZFSet.pair a c ∈ q → b = c) : IsFunction (p ∪ q) := by
  refine ⟨fun z hz ↦ (ZFSet.mem_union.mp hz).elim (hp.1 z) (hq.1 z), fun a b c hb hc ↦ ?_⟩
  rcases ZFSet.mem_union.mp hb with hb | hb <;> rcases ZFSet.mem_union.mp hc with hc | hc
  · exact hp.2 a b c hb hc
  · exact h a b c hb hc
  · exact (h a c b hc hb).symm
  · exact hq.2 a b c hb hc

theorem restrict_restrict' {p i j : ZFSet.{u}} (h : i ⊆ j) :
    restrict (restrict p j) i = restrict p i := by
  ext z
  simp only [mem_restrict]
  constructor
  · rintro ⟨⟨hz, -⟩, x, hx, y, rfl⟩
    exact ⟨hz, x, hx, y, rfl⟩
  · rintro ⟨hz, x, hx, y, rfl⟩
    exact ⟨⟨hz, x, h hx, y, rfl⟩, x, hx, y, rfl⟩

theorem restrict_eq_self' {p i : ZFSet.{u}} (hp : IsFunction p) (h : dom p ⊆ i) :
    restrict p i = p := by
  refine ext_pairs (fun z hz ↦ hp.1 z (restrict_subset hz)) hp.1 fun a b ↦ ?_
  rw [pair_mem_restrict]
  exact and_iff_left_of_imp fun hab ↦ h (mem_dom.mpr ⟨b, hab⟩)

theorem above_mem {M : Set ZFSet.{u}} [TransitiveModel M] {q i : ZFSet.{u}} (hq : q ∈ M)
    (hi : i ∈ M) : above q i ∈ M := sdiff_mem hq (restrict_mem hq hi)

section Terms

variable {V : Set ZFSet.{u}} [TransitiveModel V] {t s : (ℕ → ZFSet.{u}) → ZFSet.{u}}

/-- The union of two definable terms is a definable term. -/
theorem DefTerm.union (ht : DefTerm V t) (hs : DefTerm V s) : DefTerm V (fun ρ ↦ t ρ ∪ s ρ) := by
  refine .app2 (F := fun a b ↦ a ∪ b) ?_ (fun _ ha _ hb ↦ union_mem ha hb) ht hs
  have h : Definable3 V fun y a b ↦ (∀ x ∈ y, x ∈ a ∨ x ∈ b) ∧ (∀ x ∈ a, x ∈ y) ∧
      ∀ x ∈ b, x ∈ y := by zfdef
  refine h.of_iff fun ρ _ ↦ ⟨fun h ↦ ZFSet.ext fun x ↦ ?_, fun h ↦ ?_⟩
  · rw [ZFSet.mem_union]
    exact ⟨h.1 x, fun hx ↦ hx.elim (h.2.1 x) (h.2.2 x)⟩
  · rw [h]
    exact ⟨fun x hx ↦ ZFSet.mem_union.mp hx, fun x hx ↦ ZFSet.mem_union.mpr (.inl hx),
      fun x hx ↦ ZFSet.mem_union.mpr (.inr hx)⟩

/-- The part of a definable term above a cut is a definable term. -/
theorem DefTerm.above (ht : DefTerm V t) (hs : DefTerm V s) :
    DefTerm V (fun ρ ↦ above (t ρ) (s ρ)) := by
  refine .app2 (F := fun a b ↦ EightModels.above a b) ?_ (fun _ ha _ hb ↦ above_mem ha hb) ht hs
  have h : Definable3 V fun y a b ↦ (∀ x ∈ y, x ∈ a ∧ x ∉ restrict a b) ∧
      ∀ x ∈ a, x ∉ restrict a b → x ∈ y := by zfdef
  refine h.of_iff fun ρ _ ↦ ⟨fun h ↦ ZFSet.ext fun x ↦ ?_, fun h ↦ ?_⟩
  · rw [EightModels.above, ZFSet.mem_sdiff]
    exact ⟨h.1 x, fun hx ↦ h.2 x hx.1 hx.2⟩
  · rw [h]
    exact ⟨fun x hx ↦ ZFSet.mem_sdiff.mp hx, fun x hx hx' ↦ ZFSet.mem_sdiff.mpr ⟨hx, hx'⟩⟩

/-- Being a function is definable. -/
theorem definable_isFunction : Definable1 V IsFunction :=
  (Delta0Pred.isFunction trans TransitiveModel.nonempty 0).toDefinable

end Terms

/-! ### Data of an iteration -/

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The components of an ordered pair in a transitive model belong to the model. -/
theorem of_pair_mem {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ M) : x ∈ M ∧ y ∈ M := by
  have h' : ({x, y} : ZFSet.{u}) ∈ M := trans h (ZFSet.mem_pair.mpr (.inr rfl))
  exact ⟨trans h' (ZFSet.mem_pair.mpr (.inl rfl)), trans h' (ZFSet.mem_pair.mpr (.inr rfl))⟩

/-- The guides of `p` at stages outside `i` are given by `t`. -/
def Along (i p t : ZFSet.{u}) : Prop :=
  ∀ j e, ZFSet.pair j e ∈ p → j ∉ i → ∃ g x, e = ZFSet.pair g x ∧ ZFSet.pair j g ∈ t

theorem definable_along : Definable3 M Along := by
  have h : Definable3 M fun i p t ↦ ∀ j ∈ M, ∀ e ∈ M, ZFSet.pair j e ∈ p → j ∉ i → ∃ g ∈ M,
      ∃ x ∈ M, e = ZFSet.pair g x ∧ ZFSet.pair j g ∈ t := by zfdef
  refine h.of_iff fun ρ hρ ↦ ⟨fun h j e he hj ↦ ?_, fun h j _ e hem he hj ↦ ?_⟩
  · have hm := of_pair_mem (trans (hρ 1) he)
    obtain ⟨g, -, x, -, h⟩ := h j hm.1 e hm.2 he hj
    exact ⟨g, x, h⟩
  · obtain ⟨g, x, rfl, h⟩ := h j e he hj
    have hm := of_pair_mem hem
    exact ⟨g, hm.1, x, hm.2, rfl, h⟩

/-- The stages, the base, the patterns, the entries and the order between entries. -/
structure GuideData (M : Set ZFSet.{u}) [TransitiveModel M] where
  /-- The length of the iteration. -/
  κ : ZFSet.{u}
  /-- The cut at which the guides begin. -/
  b : ZFSet.{u}
  /-- The set of patterns. -/
  T : ZFSet.{u}
  /-- The set of pairs of a stage and an entry of this stage. -/
  E : ZFSet.{u}
  /-- The set of all `(j, (p, (e', e)))` for which `p` forces that `e'` is stronger than `e`. -/
  L : ZFSet.{u}
  κ_mem : κ ∈ M
  κ_ord : ZFSet.IsOrdinal κ
  b_mem : b ∈ M
  b_ord : ZFSet.IsOrdinal b
  E_mem : E ∈ M
  L_mem : L ∈ M
  patterns : IsPatternsIn M (κ \ b) T

namespace GuideData

variable (D : GuideData M)

/-- The entries of the stage `j`. -/
def Ent (j e : ZFSet.{u}) : Prop := ZFSet.pair j e ∈ D.E

/-- The condition `p` forces at the stage `j` that `e'` is stronger than `e`. -/
def Rel (j p e' e : ZFSet.{u}) : Prop := ZFSet.pair j (ZFSet.pair p (ZFSet.pair e' e)) ∈ D.L

/-- The pattern `t` consists of the guides of `p`. -/
def Fits (p t : ZFSet.{u}) : Prop :=
  ∀ j g, ZFSet.pair j g ∈ t ↔ j ∉ D.b ∧ ∃ x, ZFSet.pair j (ZFSet.pair g x) ∈ p

/-- The function `p` is a condition. -/
structure Cond (p : ZFSet.{u}) : Prop where
  mem : p ∈ M
  subset : p ⊆ D.E
  isFunction : IsFunction p
  dom_subset : dom p ⊆ D.κ
  countable : IsCountableIn M (dom p)
  fits : ∃ t ∈ D.T, D.Fits p t

/-- The condition `p'` is stronger than `p`. -/
def Le (p' p : ZFSet.{u}) : Prop :=
  ∀ j e, ZFSet.pair j e ∈ p → ∃ e', ZFSet.pair j e' ∈ p' ∧ D.Rel j (restrict p' j) e' e

theorem patterns_mem {t : ZFSet.{u}} (ht : t ∈ D.T) : t ∈ M := trans D.patterns.mem ht

theorem stage_mem {j : ZFSet.{u}} (hj : j ∈ D.κ) : j ∈ M := trans D.κ_mem hj

theorem definable_fits : Definable2 M D.Fits := by
  have hb := D.b_mem
  have h : Definable2 M fun p t ↦ ∀ j ∈ M, ∀ g ∈ M, ZFSet.pair j g ∈ t ↔ j ∉ D.b ∧ ∃ x ∈ M,
      ZFSet.pair j (ZFSet.pair g x) ∈ p := by zfdef
  refine h.of_iff fun ρ hρ ↦ ?_
  have h2 {j g x : ZFSet.{u}} (h : ZFSet.pair j (ZFSet.pair g x) ∈ ρ 0) : j ∈ M ∧ g ∈ M ∧ x ∈ M :=
    have h' := of_pair_mem (trans (hρ 0) h)
    ⟨h'.1, of_pair_mem h'.2⟩
  constructor
  · intro h j g
    constructor
    · intro hjg
      have hm := of_pair_mem (trans (hρ 1) hjg)
      obtain ⟨hj, x, -, hx⟩ := (h j hm.1 g hm.2).mp hjg
      exact ⟨hj, x, hx⟩
    · rintro ⟨hj, x, hx⟩
      have hm := h2 hx
      exact (h j hm.1 g hm.2.1).mpr ⟨hj, x, hm.2.2, hx⟩
  · exact fun h j _ g _ ↦ (h j g).trans
      (and_congr_right fun _ ↦ ⟨fun ⟨x, hx⟩ ↦ ⟨x, (h2 hx).2.2, hx⟩, fun ⟨x, _, hx⟩ ↦ ⟨x, hx⟩⟩)

theorem definable_cond : Definable1 M D.Cond := by
  have hE := D.E_mem
  have hκ := D.κ_mem
  have hT := D.patterns.mem
  have h : Definable1 M fun p ↦ p ⊆ D.E ∧ IsFunction p ∧ dom p ⊆ D.κ ∧ IsCountableIn M (dom p) ∧
      ∃ t ∈ D.T, D.Fits p t := by
    zfdef [definable_isFunction, definable1_isCountableIn, D.definable_fits]
  exact h.of_iff fun ρ hρ ↦ ⟨fun ⟨h₁, h₂, h₃, h₄, h₅⟩ ↦ ⟨hρ 0, h₁, h₂, h₃, h₄, h₅⟩,
    fun ⟨_, h₁, h₂, h₃, h₄, h₅⟩ ↦ ⟨h₁, h₂, h₃, h₄, h₅⟩⟩

theorem definable_le : Definable2 M D.Le := by
  have hL := D.L_mem
  have h : Definable2 M fun p' p ↦ ∀ j ∈ M, ∀ e ∈ M, ZFSet.pair j e ∈ p → ∃ e' ∈ M,
      ZFSet.pair j e' ∈ p' ∧
        ZFSet.pair j (ZFSet.pair (restrict p' j) (ZFSet.pair e' e)) ∈ D.L := by zfdef
  refine h.of_iff fun ρ hρ ↦ ⟨fun h j e he ↦ ?_, fun h j _ e _ he ↦ ?_⟩
  · have hm := of_pair_mem (trans (hρ 1) he)
    obtain ⟨e', -, h⟩ := h j hm.1 e hm.2 he
    exact ⟨e', h⟩
  · obtain ⟨e', h, h'⟩ := h j e he
    exact ⟨e', (of_pair_mem (trans (hρ 0) h)).2, h, h'⟩

/-- The set of conditions with stages in `k`. -/
def conds (k : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun p ↦ D.Cond p ∧ dom p ⊆ k) (powersetIn M D.E)

theorem mem_conds {k p : ZFSet.{u}} : p ∈ D.conds k ↔ D.Cond p ∧ dom p ⊆ k := by
  rw [conds, ZFSet.mem_sep, mem_powersetIn D.E_mem]
  exact ⟨fun h ↦ h.2, fun h ↦ ⟨⟨h.1.mem, h.1.subset⟩, h⟩⟩

theorem conds_mem {k : ZFSet.{u}} (hk : k ∈ M) : D.conds k ∈ M := by
  refine sep_mem_of_definable ?_ (powersetIn_mem D.E_mem)
  zfdef [D.definable_cond]

/-- The poset `Q` is the set of conditions with stages in `k`. -/
structure IsStage (k : ZFSet.{u}) (Q : ForcingPoset M) : Prop where
  P_eq : Q.P = D.conds k
  le_iff : ∀ p' p, Q.Le p' p ↔ p' ∈ D.conds k ∧ p ∈ D.conds k ∧ D.Le p' p

/-- The pairs of a condition with stages in `i` and a pattern with stages outside `i` satisfy the
countable chain condition. -/
def TailCCC (i : ZFSet.{u}) : Prop :=
  ∀ A ∈ M, (∀ a ∈ A, ∃ p ∈ D.conds i, ∃ t ∈ D.T, (∀ j ∈ dom t, j ∉ i) ∧ a = ZFSet.pair p t) →
    (∀ p t p' t', ZFSet.pair p t ∈ A → ZFSet.pair p' t' ∈ A →
      (∃ r ∈ D.conds i, D.Le r p ∧ D.Le r p') → IsFunction (t ∪ t') →
        ZFSet.pair p t = ZFSet.pair p' t') → IsCountableIn M A

/-- **An iteration with coherent countable supports.** The stages in the base are ordered by the
relations between entries. Every later stage is an iterand with guides over the earlier stages, as
soon as these satisfy the countable chain condition. -/
structure IsIteration : Prop where
  base : ∀ j ∈ D.κ, j ∈ D.b → ∀ Q, D.IsStage j Q → EntryOrder Q (D.Ent j) (D.Rel j)
  step : ∀ j ∈ D.κ, j ∉ D.b → ∀ Q, D.IsStage j Q → HasCCC M Q → IsIterand Q (D.Ent j) (D.Rel j)
  /-- The values of patterns are guides. -/
  letter : ∀ t ∈ D.T, ∀ j g, ZFSet.pair j g ∈ t → ∃ x, D.Ent j (ZFSet.pair g x)
  /-- Every guide is the value of a pattern. -/
  guide : ∀ j ∈ D.κ, j ∉ D.b → ∀ g x, D.Ent j (ZFSet.pair g x) → {ZFSet.pair j g} ∈ D.T
  chain : D.TailCCC D.b

end GuideData

end TopologyByExample.Forcing.EightModels

end
