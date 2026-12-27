/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.Order

/-!
# Sequences of names chosen by recursion

The order of the stage `α` of a finite support iteration depends only on the names of the earlier
iterands. So the sequence of names can be chosen by recursion, with a definable condition on the
order of the stage.

* `FSFrame.exists_dynamic_book`: a sequence of names with a definable relation between the order of
  the stage and the name.
* `FSFrame.exists_restricted_book`: a sequence of names which takes the names of a given list
  whenever they are acceptable for the order of the stage.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace FSFrame

variable {M : Set ZFSet.{u}} [TransitiveModel M] (I : FSFrame M)

/-- The order of a stage from the names `b` and the orders `l` of the earlier stages. -/
def order (b l : ZFSet.{u} → ZFSet.{u}) (α : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ p q, pr = ZFSet.pair p q ∧ p ∈ I.conds α ∧ q ∈ I.conds α ∧
      dom q ⊆ dom p ∧ ∀ β ∈ dom q, I.Good β (l β) (b β) →
        FSNameMem (I.conds β) (l β) (b β) (restrict p β) (apply p β) (apply q β))
    (ZFSet.prod (I.conds I.L) (I.conds I.L))

theorem order_congr {α : ZFSet.{u}} (hα : α ∈ M) {b b' l l' : ZFSet.{u} → ZFSet.{u}}
    (hb : ∀ β ∈ α, b β = b' β) (hl : ∀ β ∈ α, l β = l' β) : I.order b l α = I.order b' l' α := by
  ext z
  simp only [order, ZFSet.mem_sep]
  refine and_congr_right fun _ ↦ exists₂_congr fun p q ↦ and_congr_right fun _ ↦
    and_congr_right fun _ ↦ and_congr_right fun hq ↦ and_congr_right fun _ ↦
      forall₂_congr fun β hβ ↦ ?_
  have hβα : β ∈ α := by
    obtain ⟨y, hy⟩ := mem_dom.mp hβ
    exact (ZFSet.pair_mem_prod.mp (((I.mem_conds hα).mp hq).2.1 hy)).1
  rw [hb β hβα, hl β hβα]

theorem defTerm_order {b l : ZFSet.{u} → (ℕ → ZFSet.{u}) → ZFSet.{u}}
    {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hb : DefTerm M fun ρ ↦ b (ρ 0) fun i ↦ ρ (i + 1))
    (hl : DefTerm M fun ρ ↦ l (ρ 0) fun i ↦ ρ (i + 1)) (ht : DefTerm M t) :
    DefTerm M fun ρ ↦ I.order (fun β ↦ b β ρ) (fun β ↦ l β ρ) (t ρ) := by
  have hP := I.conds_mem I.L_mem
  have hb' : DefTerm M fun ρ ↦ b (ρ 0) fun i ↦ ρ (i + 4) :=
    hb.reindex fun | 0 => 0 | i + 1 => i + 4
  have hl' : DefTerm M fun ρ ↦ l (ρ 0) fun i ↦ ρ (i + 4) :=
    hl.reindex fun | 0 => 0 | i + 1 => i + 4
  have h : DefTerm M fun ρ ↦ ZFSet.sep (fun pr ↦ ∃ p ∈ M, ∃ q ∈ M, pr = ZFSet.pair p q ∧
      p ∈ I.conds (t ρ) ∧ q ∈ I.conds (t ρ) ∧ dom q ⊆ dom p ∧ ∀ β ∈ dom q,
        I.Good β (l β ρ) (b β ρ) → FSNameMem (I.conds β) (l β ρ) (b β ρ)
          (restrict p β) (apply p β) (apply q β)) (ZFSet.prod (I.conds I.L) (I.conds I.L)) := by
    have ht' := I.defTerm_conds ht
    refine .sep (.const (prod_mem hP hP)) (.ex' (.ex' (.and
      (.eq' (.var 2) (.pair (.var 1) (.var 0))) (.and (.mem' (.var 1) (ht'.lift 3)) (.and
        (.mem' (.var 0) (ht'.lift 3)) (.and (.subset' (.dom (.var 0)) (.dom (.var 1)))
          (.ball' (.dom (.var 0)) (.imp ?_ ?_))))))))
    · exact I.good_definable.app (.var 0) hl' hb'
    · exact definable_nameMem (I.defTerm_conds (.var 0)) hl' hb' (.restrict (.var 2) (.var 0))
        (.apply (.var 2) (.var 0)) (.apply (.var 1) (.var 0))
  refine Eq.mpr (congrArg (DefTerm M) (funext fun ρ ↦ ZFSet.ext fun z ↦ ?_)) h
  simp only [order, ZFSet.mem_sep]
  refine and_congr_right fun hz ↦ ⟨?_, ?_⟩
  · rintro ⟨p, q, rfl, h⟩
    obtain ⟨hp, hq⟩ := ZFSet.pair_mem_prod.mp hz
    exact ⟨p, trans hP hp, q, trans hP hq, rfl, h⟩
  · rintro ⟨p, -, q, -, h⟩
    exact ⟨p, q, h⟩

/-- The first member of a pair. -/
def pairFst (y : ZFSet.{u}) : ZFSet.{u} := ZFSet.sUnion (dom {y})

/-- The second member of a pair. -/
def pairSnd (y : ZFSet.{u}) : ZFSet.{u} := ZFSet.sUnion (ran {y})

omit [TransitiveModel M] in
theorem pairFst_pair (x y : ZFSet.{u}) : pairFst (ZFSet.pair x y) = x := by
  have : dom {ZFSet.pair x y} = {x} := ZFSet.ext fun z ↦ by
    simp only [mem_dom, ZFSet.mem_singleton, ZFSet.pair_inj, exists_and_left, exists_eq, and_true]
  rw [pairFst, this, ZFSet.sUnion_singleton]

theorem pairSnd_pair (x y : ZFSet.{u}) : pairSnd (ZFSet.pair x y) = y := by
  have : ran {ZFSet.pair x y} = {y} := ZFSet.ext fun z ↦ by
    simp only [mem_ran, ZFSet.mem_singleton, ZFSet.pair_inj, exists_and_right, exists_eq, true_and]
  rw [pairSnd, this, ZFSet.sUnion_singleton]

/-- **Bookkeeping by recursion.** Let `Choose` be a definable condition which is satisfied by a
unique name for each stage and each order. There is a bookkeeping function whose value at each stage
is the name chosen for the order of this stage. -/
theorem exists_dynamic_book {F₀ : ZFSet.{u}} (hF₀ : F₀ ∈ I.names)
    {Choose : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hC : Definable3 M Choose)
    (hu : ∀ α ∈ I.L, ∀ l ∈ M, ∃! F, F ∈ I.names ∧ Choose α l F) :
    ∃ b ∈ M, ZFSet.IsFunc I.L I.names b ∧ ∀ α ∈ I.L, Choose α (I.le b α) (apply b α) := by
  classical
  have hL := I.L_mem
  have hN := I.names_mem
  have hF₀M := trans hN hF₀
  -- the chosen name as a function
  let ch (α l : ZFSet.{u}) := if h : α ∈ I.L ∧ l ∈ M then (hu α h.1 l h.2).choose else F₀
  have hch {α l : ZFSet.{u}} (hα : α ∈ I.L) (hl : l ∈ M) : ch α l ∈ I.names ∧ Choose α l (ch α l) ∧
      ∀ F ∈ I.names, Choose α l F → F = ch α l := by
    have h := (hu α hα l hl).choose_spec
    simp only [ch, hα, hl, and_self, dite_eq_left]
    exact ⟨h.1.1, h.1.2, fun F hF hc ↦ h.2 F ⟨hF, hc⟩⟩
  have hchM (α : ZFSet.{u}) (_ : α ∈ M) (l : ZFSet.{u}) (hl : l ∈ M) : ch α l ∈ M := by
    by_cases hα : α ∈ I.L
    · exact trans hN (hch hα hl).1
    · simp only [ch, hα, false_and, dite_eq_right, not_false_eq_true, hF₀M]
  have hchd : Definable3 M fun y α l ↦ y = ch α l := by
    have h : Definable3 M fun y α l ↦ (α ∈ I.L ∧ y ∈ I.names ∧ Choose α l y) ∨
        (α ∉ I.L ∧ y = F₀) := by zfdef [hC]
    refine h.of_iff fun ρ hρ ↦ ?_
    by_cases hα : ρ 1 ∈ I.L
    · have h' := hch hα (hρ 2)
      simp only [hα, true_and, not_true_eq_false, false_and, or_false]
      exact ⟨fun h ↦ h'.2.2 _ h.1 h.2, fun h ↦ h ▸ ⟨h'.1, h'.2.1⟩⟩
    · simp [ch, hα]
  -- the recursion for the orders and the names
  let l' (α r : ZFSet.{u}) := I.order (fun β ↦ pairSnd (apply r β)) (fun β ↦ pairFst (apply r β)) α
  let H (α r : ZFSet.{u}) := ZFSet.pair (l' α r) (ch α (l' α r))
  have hlt : DefTerm M fun ρ ↦ l' (ρ 0) (ρ 1) :=
    I.defTerm_order (b := fun β ρ ↦ pairSnd (apply (ρ 1) β))
      (l := fun β ρ ↦ pairFst (apply (ρ 1) β))
      (.sUnion (.ran (.singleton (.apply (.var 2) (.var 0)))))
      (.sUnion (.dom (.singleton (.apply (.var 2) (.var 0))))) (.var 0)
  have hHt : DefTerm M fun ρ ↦ H (ρ 0) (ρ 1) := .pair hlt (.app2 hchd hchM (.var 0) hlt)
  have hg : wfRecGraph H I.L ∈ M := wfRecGraph_mem (fun x hx r hr ↦ hHt.mem (envCons x fun _ ↦ r)
    fun i ↦ by cases i <;> assumption) ((hHt.graph.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).of_iff
      fun _ _ ↦ Iff.rfl) hL
  have hga {α β : ZFSet.{u}} (h : β ∈ α) : apply (wfRecGraph H α) β = wfRec H β :=
    apply_eq_of_mem (isFunction_wfRecGraph _ _) (mem_wfRecGraph.mpr ⟨β, h, rfl⟩)
  -- the bookkeeping function
  let g := wfRecGraph H I.L
  have hR : Definable2 M fun α F ↦ F = pairSnd (apply g α) := by
    have : g ∈ M := hg
    exact DefinablePred.eq' (.var 1) (.sUnion (.ran (.singleton (.apply (.const this) (.var 0)))))
  have hw (α : ZFSet.{u}) : wfRec H α = ZFSet.pair (l' α (wfRecGraph H α))
    (ch α (l' α (wfRecGraph H α))) := wfRec_eq H α
  have hlM {α : ZFSet.{u}} (hα : α ∈ I.L) : l' α (wfRecGraph H α) ∈ M :=
    hlt.mem (envCons α fun _ ↦ wfRecGraph H α) fun i ↦ by
      cases i
      · exact trans hL hα
      · have hr : restrict g α ∈ M := restrict_mem hg (trans hL hα)
        have : restrict g α = wfRecGraph H α := ZFSet.ext fun z ↦ by
          refine mem_restrict.trans (Iff.trans ?_ mem_wfRecGraph.symm)
          constructor
          · rintro ⟨hz, x, hx, y, rfl⟩
            obtain ⟨x', -, he⟩ := mem_wfRecGraph.mp hz
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
            exact ⟨x, hx, rfl⟩
          · rintro ⟨x, hx, rfl⟩
            exact ⟨mem_wfRecGraph.mpr ⟨x, I.L_ord.isTransitive _ hα hx, rfl⟩, x, hx, _, rfl⟩
        exact this ▸ hr
  have hF {α : ZFSet.{u}} (hα : α ∈ I.L) : pairSnd (apply g α) = ch α (l' α (wfRecGraph H α)) := by
    rw [hga hα, hw, pairSnd_pair]
  have hb := pairSep_mem hR hL hN
  have hbf : ZFSet.IsFunc I.L I.names (ZFSet.pairSep (fun α F ↦ F = pairSnd (apply g α)) I.L
      I.names) := by
    refine ⟨fun z hz ↦ ?_, fun α hα ↦ ⟨pairSnd (apply g α), ZFSet.mem_pairSep.mpr ⟨α, hα, _,
      hF hα ▸ (hch hα (hlM hα)).1, rfl, rfl⟩, fun F h ↦ ?_⟩⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · obtain ⟨a, -, b, -, he, rfl⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rfl
  have hba {α : ZFSet.{u}} (hα : α ∈ I.L) : apply (ZFSet.pairSep (fun α F ↦
      F = pairSnd (apply g α)) I.L I.names) α = pairSnd (apply g α) :=
    apply_eq_of_mem (isFunction_of_isFunc hbf) (ZFSet.mem_pairSep.mpr ⟨α, hα, _,
      hF hα ▸ (hch hα (hlM hα)).1, rfl, rfl⟩)
  -- the orders of the iteration are those of the recursion
  have hle (α : ZFSet.{u}) (hα : α ∈ I.L) : I.le (ZFSet.pairSep (fun α F ↦
      F = pairSnd (apply g α)) I.L I.names) α = l' α (wfRecGraph H α) := by
    induction α using ZFSet.inductionOn with
    | _ α ih =>
    refine (wfRec_eq _ α).trans (I.order_congr (trans hL hα) (fun β hβ ↦ ?_) fun β hβ ↦ ?_)
    · have hβL := I.L_ord.isTransitive _ hα hβ
      rw [hba hβL, hga hβL, hga hβ]
    · have hβL := I.L_ord.isTransitive _ hα hβ
      rw [hga hβ, hw, pairFst_pair, ← ih β hβ hβL]
      exact apply_eq_of_mem (isFunction_wfRecGraph _ _) (mem_wfRecGraph.mpr ⟨β, hβ, rfl⟩)
  refine ⟨_, hb, hbf, fun α hα ↦ ?_⟩
  rw [hba hα, hle α hα, hF hα]
  exact (hch hα (hlM hα)).2.1

/-- **Bookkeeping for restricted iterands.** Let `Acc` be a definable condition on the names at the
stages of an iteration, and let `raw` be a sequence of names in which every name occurs at
arbitrarily late stages. There is a bookkeeping function such that all stages with a name different
from `F₀` satisfy `Acc`, and every name which satisfies `Acc` at all late stages is used at some
late stage. -/
theorem exists_restricted_book {F₀ raw : ZFSet.{u}} (hF₀ : F₀ ∈ I.names) (hraw : raw ∈ M)
    (hrf : ZFSet.IsFunc I.L I.names raw)
    (hhit : ∀ F ∈ I.names, ∀ α₀ ∈ I.L, ∃ α ∈ I.L, α₀ ∈ α ∧ apply raw α = F)
    {Acc : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hAcc : Definable3 M Acc) :
    ∃ b ∈ M, ZFSet.IsFunc I.L I.names b ∧
      (∀ β ∈ I.L, apply b β = F₀ ∨ Acc β (I.le b β) (apply b β)) ∧
      ∀ F ∈ I.names, ∀ α₀ ∈ I.L, (∀ α ∈ I.L, α₀ ∈ α → Acc α (I.le b α) F) →
        ∃ α ∈ I.L, α₀ ∈ α ∧ apply b α = F := by
  have hF₀M := trans I.names_mem hF₀
  have hraw' {α : ZFSet.{u}} (hα : α ∈ I.L) : apply raw α ∈ I.names := apply_mem_codomain hrf hα
  have hC : Definable3 M fun α l F ↦ (Acc α l (apply raw α) ∧ F = apply raw α) ∨
      (¬ Acc α l (apply raw α) ∧ F = F₀) := by
    have h := hAcc.app (.var 0) (.var 1) (.apply (.const hraw) (.var 0))
    exact (h.and (.eq' (.var 2) (.apply (.const hraw) (.var 0)))).or
      (h.not.and (.eq' (.var 2) (.const hF₀M)))
  obtain ⟨b, hb, hbf, h⟩ := I.exists_dynamic_book hF₀ hC fun α hα l _ ↦ by
    by_cases h : Acc α l (apply raw α)
    · exact ⟨_, ⟨hraw' hα, .inl ⟨h, rfl⟩⟩, fun F hF ↦ hF.2.elim And.right fun h' ↦ (h'.1 h).elim⟩
    · exact ⟨_, ⟨hF₀, .inr ⟨h, rfl⟩⟩, fun F hF ↦ hF.2.elim (fun h' ↦ (h h'.1).elim) And.right⟩
  refine ⟨b, hb, hbf, fun β hβ ↦ ?_, fun F hF α₀ hα₀ hF' ↦ ?_⟩
  · rcases h β hβ with ⟨h, he⟩ | ⟨-, he⟩
    exacts [.inr (he ▸ h), .inl he]
  · obtain ⟨α, hα, h0, rfl⟩ := hhit F hF α₀ hα₀
    exact ⟨α, hα, h0, (h α hα).elim And.right fun h' ↦ (h'.1 (hF' α hα h0)).elim⟩

end FSFrame

end TopologyByExample.Forcing
