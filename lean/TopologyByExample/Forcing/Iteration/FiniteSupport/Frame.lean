/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOneUnions
public import TopologyByExample.Forcing.Cardinals.CountableSubsets
public import TopologyByExample.Forcing.Cohen.Inclusion
public import TopologyByExample.Forcing.MartinAxiom.Statement
public import TopologyByExample.Forcing.Model.ChoiceRecursion
public import TopologyByExample.Forcing.Model.Recursion
public import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Finite support iterations

Let `W` be a set of a transitive model with `∅ ∈ W`, and `L` an ordinal of the model. We define the
iterations with finite supports of length `L` whose iterands are preorders on `W` with largest
element `∅`. The conditions of the stage `α ≤ L` are the finite partial functions from `α` to `W`,
and the iterand of a stage is given by a name: a function on `W × W` whose values are sets of
conditions.

An `FSFrame` consists of `W`, `L` and a definable class of names for such preorders. At a stage
whose name does not belong to the class, the iteration does nothing. The class can be the class of
all names for preorders (`FSFrame.allPreorders`), or that of the names for preorders with the
countable chain condition.

* `FSFrame.conds`, `FSFrame.names`: the conditions of a stage and the names for relations on `W`.
* `FSFrame.le`: the order of a stage of the iteration given by a sequence of names.
* `FSFrame.le_mem`: the order belongs to the model.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Below the condition `p` it is dense to be below a member of `F(ξ, η)`: the condition `p` forces
the pair `(ξ, η)` to belong to the relation named by `F`. -/
def FSNameMem (Pα leα F p ξ η : ZFSet.{u}) : Prop :=
  ∀ q ∈ Pα, ZFSet.pair q p ∈ leα →
    ∃ r ∈ Pα, ZFSet.pair r q ∈ leα ∧ ∃ t ∈ apply F (ZFSet.pair ξ η),
      t ∈ Pα ∧ ZFSet.pair r t ∈ leα

/-- Below the condition `p` it is dense to be below a member of `g(ξ)`: the condition `p` forces `ξ`
to belong to the set named by `g`. -/
def FSInA (Pα leα g p ξ : ZFSet.{u}) : Prop :=
  ∀ q ∈ Pα, ZFSet.pair q p ∈ leα →
    ∃ r ∈ Pα, ZFSet.pair r q ∈ leα ∧ ∃ t ∈ apply g ξ, t ∈ Pα ∧ ZFSet.pair r t ∈ leα

/-- What a condition forces is forced by all smaller conditions. -/
theorem fsNameMem_of_le {Pα leα F p q ξ η : ZFSet.{u}}
    (hTrans : ∀ a b c, ZFSet.pair a b ∈ leα → ZFSet.pair b c ∈ leα → ZFSet.pair a c ∈ leα)
    (hqp : ZFSet.pair q p ∈ leα) (hMem : FSNameMem Pα leα F p ξ η) :
    FSNameMem Pα leα F q ξ η :=
  fun u hu huq => hMem u hu (hTrans u q p huq hqp)

section Sets

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Finite partial functions depend definably on the domain. -/
theorem definable2_finPartialFunsIn {W : ZFSet.{u}} (hW : W ∈ M) :
    Definable2 M fun y α ↦ y = finPartialFunsIn M α W := by
  have hf : Definable1 M IsFunction :=
    ((Delta0Pred.isFunction trans nonempty 0).toDefinable).of_iff fun _ _ ↦ Iff.rfl
  have h : Definable2 M fun y α ↦ ∀ p ∈ M, p ∈ y ↔
      p ⊆ ZFSet.prod α W ∧ IsFunction p ∧ IsFiniteIn M (dom p) := by
    have hp : Definable3 M fun y a b ↦ y = ZFSet.prod a b :=
      (DefTerm.prod (.var 0) (.var 1)).graph
    unfold Definable2
    refine .all' (.iff (.mem' (.var 0) (.var 1)) (.and (.subset' (.var 0) ?_) (.and ?_ ?_)))
    · exact .app2 hp (fun _ h _ ↦ prod_mem h) (.var 2) (.const hW)
    · exact hf.app (.var 0)
    · exact definable1_isFiniteIn.app (.dom (.var 0))
  refine h.of_iff fun ρ hρ ↦ ?_
  have hm := finPartialFunsIn_mem (hρ 1) hW
  refine ⟨fun h ↦ ZFSet.ext fun p ↦ ⟨fun hp ↦ ?_, fun hp ↦ ?_⟩, fun h p hp ↦ ?_⟩
  · have := trans (hρ 0) hp
    exact (mem_finPartialFunsIn (hρ 1) hW).mpr ⟨this, (h p this).mp hp⟩
  · have := trans hm hp
    exact (h p this).mpr ((mem_finPartialFunsIn (hρ 1) hW).mp hp).2
  · rw [h, mem_finPartialFunsIn (hρ 1) hW]
    exact and_iff_right hp

/-- Evaluation is definable. -/
theorem definable3_apply : Definable3 M fun y f x ↦ y = apply f x :=
  (DefTerm.apply (.var 0) (.var 1)).graph

/-- Forced membership in a named relation is definable. -/
theorem definable_nameMem {P l F p ξ η : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hP : DefTerm M P)
    (hl : DefTerm M l) (hF : DefTerm M F) (hp : DefTerm M p) (hξ : DefTerm M ξ)
    (hη : DefTerm M η) : DefinablePred M fun ρ ↦
      FSNameMem (P ρ) (l ρ) (F ρ) (p ρ) (ξ ρ) (η ρ) :=
  .ball' hP (.imp (.mem' (.pair (.var 0) hp.shift) hl.shift) (.bex' hP.shift (.and
    (.mem' (.pair (.var 0) (.var 1)) hl.shift.shift) (.bex'
      (.apply hF.shift.shift (.pair hξ.shift.shift hη.shift.shift)) (.and
        (.mem' (.var 0) hP.shift.shift.shift)
        (.mem' (.pair (.var 1) (.var 0)) hl.shift.shift.shift))))))

/-- The set `F` of conditions of the poset `(P, l)` with largest element `e` is forced to be a
preorder on `W` with largest element `∅`. -/
def NamesPreorder (W P l e F : ZFSet.{u}) : Prop :=
  (∀ ξ ∈ W, FSNameMem P l F e ξ ξ) ∧ (∀ ξ ∈ W, FSNameMem P l F e ξ ∅) ∧
  (∀ p ∈ P, ∀ ξ ∈ W, ∀ η ∈ W, ∀ ζ ∈ W,
    FSNameMem P l F p ξ η → FSNameMem P l F p η ζ → FSNameMem P l F p ξ ζ)

theorem definable_namesPreorder {W : ZFSet.{u}} (hW : W ∈ M) :
    Definable3 M fun α l F ↦ NamesPreorder W (finPartialFunsIn M α W) l ∅ F := by
  have hc (i : ℕ) : DefTerm M fun ρ ↦ finPartialFunsIn M (ρ i) W :=
    .app1 (F := fun α ↦ finPartialFunsIn M α W) (definable2_finPartialFunsIn hW)
      (fun _ h ↦ finPartialFunsIn_mem h hW) (.var i)
  have h0 := DefTerm.const (V := M) (empty_mem M)
  have hw := DefTerm.const hW
  unfold Definable3 NamesPreorder
  refine .and (.ball' hw ?_) (.and (.ball' hw ?_) (.ball' (hc 0) (.ball' hw (.ball' hw (.ball' hw
    (.imp ?_ (.imp ?_ ?_)))))))
  · exact definable_nameMem (hc 1) (.var 2) (.var 3) h0 (.var 0) (.var 0)
  · exact definable_nameMem (hc 1) (.var 2) (.var 3) h0 (.var 0) h0
  · exact definable_nameMem (hc 4) (.var 5) (.var 6) (.var 3) (.var 2) (.var 1)
  · exact definable_nameMem (hc 4) (.var 5) (.var 6) (.var 3) (.var 1) (.var 0)
  · exact definable_nameMem (hc 4) (.var 5) (.var 6) (.var 3) (.var 2) (.var 0)

end Sets

/-- The set `W` on which the iterands are defined, the length `L` of an iteration, and the names
that are used: `Good α l F` says that `F` is used at the stage `α` with order `l`. -/
structure FSFrame (M : Set ZFSet.{u}) [TransitiveModel M] where
  /-- The set of the conditions of the iterands. -/
  W : ZFSet.{u}
  /-- The length of the iteration. -/
  L : ZFSet.{u}
  W_mem : W ∈ M
  L_mem : L ∈ M
  L_ord : ZFSet.IsOrdinal L
  zero : ∅ ∈ W
  /-- The names that are used at a stage with a given order. -/
  Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  good_definable : Definable3 M Good
  good_preorder : ∀ {α l F}, Good α l F → NamesPreorder W (finPartialFunsIn M α W) l ∅ F

namespace FSFrame

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] (I : FSFrame M) {α β γ p : ZFSet.{u}}

/-- The frame in which all names for preorders are used. -/
@[simps W L Good]
def allPreorders {W L : ZFSet.{u}} (hW : W ∈ M) (hL : L ∈ M) (ho : ZFSet.IsOrdinal L)
    (h0 : ∅ ∈ W) : FSFrame M where
  W := W
  L := L
  W_mem := hW
  L_mem := hL
  L_ord := ho
  zero := h0
  Good := fun α l F ↦ NamesPreorder W (finPartialFunsIn M α W) l ∅ F
  good_definable := definable_namesPreorder hW
  good_preorder := id

/-- All names for preorders are used at every stage. -/
class AllPreorders : Prop where
  good : ∀ {α l F}, NamesPreorder I.W (finPartialFunsIn M α I.W) l ∅ F → I.Good α l F

instance {W L : ZFSet.{u}} (hW : W ∈ M) (hL : L ∈ M) (ho : ZFSet.IsOrdinal L) (h0 : ∅ ∈ W) :
    (allPreorders hW hL ho h0).AllPreorders :=
  ⟨id⟩

/-- The conditions of the stage `α`: finite partial functions from `α` to `W` in `M`. -/
def conds (α : ZFSet.{u}) : ZFSet.{u} := finPartialFunsIn M α I.W

theorem mem_conds {α p : ZFSet.{u}} (hαM : α ∈ M) :
    p ∈ I.conds α ↔
      p ∈ M ∧ p ⊆ ZFSet.prod α I.W ∧ IsFunction p ∧ IsFiniteIn M (dom p) :=
  mem_finPartialFunsIn hαM I.W_mem

theorem conds_mem {α : ZFSet.{u}} (hαM : α ∈ M) : I.conds α ∈ M :=
  finPartialFunsIn_mem hαM I.W_mem

theorem conds_mono {α β : ZFSet.{u}} (hαM : α ∈ M) (hβM : β ∈ M) (hsub : α ⊆ β) :
    I.conds α ⊆ I.conds β := by
  intro p hp
  obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (I.mem_conds hαM).mp hp
  exact (I.mem_conds hβM).mpr ⟨hpM, fun z hz => by
    obtain ⟨γ, hγ, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hpSub hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hsub hγ, hξ⟩, hpFn, hpFin⟩

theorem mem_conds_iff {α β p : ZFSet.{u}} (hαM : α ∈ M) (hβM : β ∈ M)
    (hsub : α ⊆ β) :
    p ∈ I.conds α ↔ p ∈ I.conds β ∧ dom p ⊆ α := by
  constructor
  · intro hp
    refine ⟨I.conds_mono hαM hβM hsub hp, fun γ hγ => ?_⟩
    obtain ⟨ξ, hγξ⟩ := mem_dom.mp hγ
    exact (ZFSet.pair_mem_prod.mp (((I.mem_conds hαM).mp hp).2.1 hγξ)).1
  · rintro ⟨hp, hdom⟩
    obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (I.mem_conds hβM).mp hp
    exact (I.mem_conds hαM).mpr ⟨hpM, fun z hz => by
      obtain ⟨γ, _, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hpSub hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hdom (mem_dom.mpr ⟨ξ, hz⟩), hξ⟩, hpFn, hpFin⟩

theorem empty_mem_conds {α : ZFSet.{u}} (hαM : α ∈ M) : (∅ : ZFSet.{u}) ∈ I.conds α := by
  rw [I.mem_conds hαM]
  refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
    ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
  have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
  rw [hdom0]; exact isFiniteIn_empty

/-- The nice names for binary relations on `W`. -/
def names : ZFSet.{u} :=
  funsIn M (ZFSet.prod I.W I.W) (cntSubsetsIn M (I.conds I.L))

theorem names_mem : I.names ∈ M :=
  funsIn_mem (prod_mem I.W_mem I.W_mem) (cntSubsetsIn_mem (I.conds_mem I.L_mem))

theorem isFunc_of_mem_names {F : ZFSet.{u}} (hF : F ∈ I.names) :
    ZFSet.IsFunc (ZFSet.prod I.W I.W) (cntSubsetsIn M (I.conds I.L)) F :=
  ((mem_funsIn (prod_mem I.W_mem I.W_mem) (cntSubsetsIn_mem (I.conds_mem I.L_mem))).mp hF).2

theorem stage_subset (hα : α ∈ insert I.L I.L) : α ⊆ I.L := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | h
  exacts [fun _ h ↦ h, I.L_ord.isTransitive _ h]

theorem stage_mem (hα : α ∈ insert I.L I.L) : α ∈ M := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | h
  exacts [I.L_mem, trans I.L_mem h]

theorem ordinal (hα : α ∈ insert I.L I.L) : ZFSet.IsOrdinal α := by
  rcases ZFSet.mem_insert_iff.mp hα with rfl | h
  exacts [I.L_ord, I.L_ord.mem h]

/-- Elements of a stage are stages. -/
theorem stage_of_mem (hα : α ∈ insert I.L I.L) (h : β ∈ α) : β ∈ insert I.L I.L :=
  ZFSet.mem_insert_of_mem _ (I.stage_subset hα h)

/-- The conditions of a stage are a definable term. -/
theorem defTerm_conds {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M t) :
    DefTerm M fun ρ ↦ I.conds (t ρ) :=
  .app1 (F := I.conds) (definable2_finPartialFunsIn I.W_mem) (fun _ h ↦ I.conds_mem h) ht

/-- One step of the recursion that defines the orders of the stages. -/
def step (book α r : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ p q, pr = ZFSet.pair p q ∧ p ∈ I.conds α ∧ q ∈ I.conds α ∧
      dom q ⊆ dom p ∧ ∀ β ∈ dom q,
        I.Good β (apply r β) (apply book β) →
        FSNameMem (I.conds β) (apply r β) (apply book β)
          (restrict p β) (apply p β) (apply q β))
    (ZFSet.prod (I.conds I.L) (I.conds I.L))

/-- The order of the stage `α`. -/
def le (book α : ZFSet.{u}) : ZFSet.{u} :=
  wfRec (I.step book) α

/-- The step of the recursion is a definable term. -/
theorem defTerm_step {b t s : (ℕ → ZFSet.{u}) → ZFSet.{u}} (hb : DefTerm M b)
    (ht : DefTerm M t) (hs : DefTerm M s) : DefTerm M fun ρ ↦ I.step (b ρ) (t ρ) (s ρ) := by
  have hP := I.conds_mem I.L_mem
  have h : DefTerm M fun ρ ↦ ZFSet.sep (fun pr ↦ ∃ p ∈ M, ∃ q ∈ M, pr = ZFSet.pair p q ∧
      p ∈ I.conds (t ρ) ∧ q ∈ I.conds (t ρ) ∧ dom q ⊆ dom p ∧ ∀ β ∈ dom q,
        I.Good β (apply (s ρ) β) (apply (b ρ) β) →
        FSNameMem (I.conds β) (apply (s ρ) β) (apply (b ρ) β)
          (restrict p β) (apply p β) (apply q β)) (ZFSet.prod (I.conds I.L) (I.conds I.L)) := by
    have ht' := I.defTerm_conds ht
    refine .sep (.const (prod_mem hP hP)) (.ex' (.ex' (.and
      (.eq' (.var 2) (.pair (.var 1) (.var 0))) (.and (.mem' (.var 1) (ht'.lift 3)) (.and
        (.mem' (.var 0) (ht'.lift 3)) (.and (.subset' (.dom (.var 0)) (.dom (.var 1)))
          (.ball' (.dom (.var 0)) (.imp ?_ ?_))))))))
    · exact I.good_definable.app (.var 0) (.apply (hs.lift 4) (.var 0))
        (.apply (hb.lift 4) (.var 0))
    · exact definable_nameMem (I.defTerm_conds (.var 0)) (.apply (hs.lift 4) (.var 0))
        (.apply (hb.lift 4) (.var 0)) (.restrict (.var 2) (.var 0)) (.apply (.var 2) (.var 0))
        (.apply (.var 1) (.var 0))
  refine Eq.mpr (congrArg (DefTerm M) (funext fun ρ ↦ ZFSet.ext fun z ↦ ?_)) h
  simp only [step, ZFSet.mem_sep]
  refine and_congr_right fun hz ↦ ⟨?_, ?_⟩
  · rintro ⟨p, q, rfl, h⟩
    obtain ⟨hp, hq⟩ := ZFSet.pair_mem_prod.mp hz
    exact ⟨p, trans hP hp, q, trans hP hq, rfl, h⟩
  · rintro ⟨p, -, q, -, h⟩
    exact ⟨p, q, h⟩

/-- The sequence of the orders of the stages belongs to the model. -/
theorem le_graph_mem {book : ZFSet.{u}} (hBookM : book ∈ M) :
    wfRecGraph (I.step book) (insert I.L I.L) ∈ M := by
  have h := I.defTerm_step (.const hBookM) (.var 0) (.var 1)
  exact wfRecGraph_mem (fun x hx r hr ↦ h.mem (envCons x fun _ ↦ r)
    fun i ↦ by cases i <;> assumption) ((h.graph.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).of_iff
      fun _ _ ↦ Iff.rfl) (insert_mem I.L_mem I.L_mem)

/-- `I.le book α ∈ M` for every stage `α ≤ L`. -/
theorem le_mem {book α : ZFSet.{u}} (hBookM : book ∈ M) (hα : α ∈ insert I.L I.L) :
    I.le book α ∈ M := by
  have h : ZFSet.pair α (I.le book α) ∈ M :=
    trans (I.le_graph_mem hBookM) (mem_wfRecGraph.mpr ⟨α, hα, rfl⟩)
  exact trans (trans h (by unfold ZFSet.pair; simp : ({α, I.le book α} : ZFSet.{u}) ∈ _)) (by simp)

end

end FSFrame

end TopologyByExample.Forcing
