/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.SelectPair

/-!
# The concrete level selection kit

Labels, tables, bounds and the neighbourhood tests are now
ground sets. The prescribed table comparison transmits all
entry requirements.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LevelSelection

open TransitiveModel TreePromises TreePromises.IdealRead Requests

variable {V : Set ZFSet.{u}} [TransitiveModel V]

namespace Chart

variable (D : Chart V) {M : CTM.{u}} (E : Chart M.carrier)
  {A B X Y L U W T R I f g a b x y z i j k m n p q r s t α β δ θ K : ZFSet.{u}}
  {G : Set ZFSet.{u}}

open CoherentTree SouslinPair BranchLadder

variable {F H J C d e v w : ZFSet.{u}}

open PPointLimit ProperIteration ENS PartitionTight Parts

variable {P Z l c γ τ : ZFSet.{u}}

namespace Widths.Choices

variable {D} {I₀ : Index V D.allRows} {B₀ : D.Widths I₀} (C₀ : B₀.Choices)
  (S : D.Filters) (J₀ : Slots V)

/-- The neighbourhood used in an insertion test. -/
abbrev focus (a e : ZFSet.{u}) := left (apply C₀.g (ZFSet.pair a e))

/-- The larger open used in the avoidance argument. -/
abbrev cover (a e : ZFSet.{u}) := right (apply C₀.g (ZFSet.pair a e))

/-- Both indices are basic. -/
theorem indices (ha : a ∈ D.cards) (he : e ∈ D.cards) :
    C₀.focus a e ∈ D.I ∧ C₀.cover a e ∈ D.I := by
  have h := of_prod (apply_mem_codomain C₀.func (ZFSet.pair_mem_prod.mpr ⟨ha, he⟩))
  exact ⟨h.1, h.2.1⟩

/-- The test table. -/
def tests := relation D.cards (ZFSet.prod D.cards D.cards) fun a p ↦
  ¬ D.Miss (point a) (value (right p) (point a)) (C₀.focus a (left p))

/-- The test at the given labels. -/
theorem mem_tests (ha : a ∈ D.cards) (he : e ∈ D.cards) (hi : i ∈ D.cards) :
    ZFSet.pair a (ZFSet.pair e i) ∈ C₀.tests ↔
    ¬ D.Miss (point a) (value i (point a)) (C₀.focus a e) := by
  rw [tests, mem_relation, and_iff_right ha, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨he, hi⟩),
    left_pair, right_pair]

/-- The tests form a ground set. -/
theorem tests_mem : C₀.tests ∈ V := by
  have hg := C₀.mem
  have ht := D.tree
  have hr := D.incidences
  apply relation_mem D.cards_mem (prod_mem D.cards_mem D.cards_mem)
  unfold Miss Hit focus
  zfdef [value_def (V := V), point_def (V := V), Kit.fst_def (V := V),
    Kit.snd_def (V := V), Deck.def_apply (V := V)]
  all_goals first
    | exact fun _ ha ↦ (closed ha).1
    | exact fun _ ha ↦ (closed ha).2
    | exact fun _ ha ↦ (closed (closed ha).2).2
    | exact fun _ ha _ hb ↦ apply_mem ha hb
    | exact fun _ ha _ hb ↦ value_mem ha hb

/-- The concrete choices for the array presentation. -/
def kit : Kit V where
  J := J₀
  L := D.cards
  U := S.stock
  b := B₀.f
  W := C₀.tests
  good := D.allowed I₀
  pass l p := S.Demands I₀ (left l) (line l) p
  rel := S.Related I₀
  labels := D.cards_mem
  codes := S.stock_mem
  bounds := B₀.mem
  tests := C₀.tests_mem
  allowed := D.allowed_mem I₀
  count _ h := (D.unpack h).1
  limit := B₀.func
  high _ h := (B₀.wide _ h).1
  def_pass := by
    zfdef [S.demands_def I₀, Kit.fst_def (V := V), Kit.snd_def (V := V)]
    all_goals first | exact fun _ ha ↦ (closed ha).1 | exact fun _ ha ↦ (closed ha).2
  def_rel := S.related_def I₀
  eqv := S.related_equiv I₀
  mono h he := ⟨S.copies_drop I₀ h he.1, S.copies_drop I₀ h he.2⟩
  change hl he := S.demands_of_copy I₀ (D.unpack hl).1 he.2

/-- Bound and table obligations. -/
theorem rule : Rule S I₀ (C₀.kit S J₀) := by
  refine ⟨fun _ h ↦ h, fun _ _ _ _ h ↦ h, ?_⟩
  intro l hl γ hg h α ha v hv
  exact I₀.mono ((isOrdinal_aleph1In.mem hg).isTransitive _ h)
    ((B₀.wide l hl).2.2.1 α ha v hv)

/-- A valid token carries an allowed label. -/
theorem good (hτ : τ ∈ V) (hi : i ∈ ((C₀.kit S J₀).deck hτ).X) :
    ((C₀.kit S J₀).deck hτ).label i ∈ D.allowed I₀ := by
  rw [(C₀.kit S J₀).deck_label hτ hi]
  exact ((C₀.kit S J₀).decode hi).2.1.1

/-- The test table implements the open test on the projected rows. -/
theorem display (hτ : τ ∈ V) : D.Display ((C₀.kit S J₀).deck hτ) := by
  let Λ := C₀.kit S J₀
  have h (i) (hi : i ∈ (Λ.deck hτ).X) := D.unpack (Λ.deck_member hτ hi)
  refine ⟨fun _ ↦ Λ.ht_eq hτ, fun _ hi ↦ (h _ hi).2.2.1, ?_, ?_, ?_⟩
  · intro i hi
    rw [Λ.ht_eq hτ hi]
    exact ((D.mem_allowed I₀).mp (C₀.good S J₀ hτ hi)).2.1.1
  · intro i hi
    rw [Λ.ht_eq hτ hi]
    exact (h i hi).2.1
  intro a ha e he _
  have ha' := Λ.deck_member hτ ha
  have he' := Λ.deck_member hτ he
  exact ⟨_, (C₀.indices ha' he').1, fun _ hi _ ↦ C₀.mem_tests ha' he' (Λ.deck_member hτ hi)⟩

end Widths.Choices

end Chart

end TopologyByExample.Forcing.LevelSelection
