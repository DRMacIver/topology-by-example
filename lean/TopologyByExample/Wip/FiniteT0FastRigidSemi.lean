/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.FiniteT0FastRigidify

/-!
# Semiregular representatives with prescribed symmetry

An extra leaf below every point makes each non-isolated maximum cease to be
a down beat point. We can then add leaves above the nonmaximal points. These
new leaves are precisely the maximal down beat points, so automorphisms
preserve the old space. The second step gives semiregularity.
Both steps preserve the orbit labels of the marked space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.FinitePoset.Rigidify

open Decoration Set FastCap FiniteT0

variable {X : Type} [PartialOrder X]

/-- A leaf below each point. -/
abbrev Below (X : Type) := (Decoration Xᵒᵈ univ)ᵒᵈ

private def base (x : X) : Below X := of (OrderDual.toDual x)

private def leaf (x : X) : Below X := top ⟨OrderDual.toDual x, trivial⟩

omit [PartialOrder X] in
private theorem leaf_inj : Function.Injective (leaf (X := X)) := by
  intro x y h
  exact congrArg Subtype.val (top.inj h)

private theorem leaf_le {x y : X} : leaf x ≤ base y ↔ x ≤ y := Iff.rfl

private theorem base_le {x y : X} : base x ≤ base y ↔ x ≤ y := Iff.rfl

private theorem not_le (x y : X) : ¬ base x ≤ leaf y := not_top_le_of _ _

private theorem leaf_min (x : X) : IsMin (leaf x) :=
  isMax_top (P := Xᵒᵈ) (S := univ) ⟨OrderDual.toDual x, trivial⟩

private theorem base_max {x : X} : IsMax (base x) ↔ IsMax x :=
  isMin_of (S := univ) (p := OrderDual.toDual x)

omit [PartialOrder X] in
private theorem casesBelow {P : Below X → Prop} (b : ∀ x, P (base x))
    (l : ∀ x, P (leaf x)) (z : Below X) : P z := by
  change Decoration Xᵒᵈ univ at z
  cases z with
  | of x => exact b (OrderDual.ofDual x)
  | top t => exact l (OrderDual.ofDual t.val)

private def project : ComparableRetraction (Below X) X where
  r := (collapse (univ : Set Xᵒᵈ)).r
  i := base
  mr := fun _ _ h ↦ (collapse (univ : Set Xᵒᵈ)).mr h
  mi := fun _ _ h ↦ base_le.mpr h
  fix _ := rfl
  comparable := Or.inr (casesBelow (fun _ ↦ le_rfl) (fun _ ↦ leaf_le.mpr le_rfl))

private theorem noBeat (hn : ∀ x : X, IsMax x → ¬ IsMin x) :
    ∀ y : Below X, IsMax y → ¬ IsDownBeatPoint y := by
  apply casesBelow
  · intro x hx
    rintro ⟨z, hz, greatest⟩
    have hl := greatest (leaf x) (lt_of_le_not_ge (leaf_le.mpr le_rfl) (not_le x x))
    have eq : z = leaf x := by
      clear greatest; revert z
      apply casesBelow
      · intro y hy hxy
        exact (hy.not_ge (base_le.mpr (leaf_le.mp hxy))).elim
      · intro y _ hxy
        exact ((leaf_min y).eq_of_ge hxy)
    apply hn x (base_max.mp hx)
    intro a ha
    by_contra h
    exact not_le a x (eq ▸ greatest (base a)
      (lt_of_le_not_ge (base_le.mpr ha) (fun h' ↦ h (base_le.mp h'))))
  · intro x h
    exact (not_le x x (h (leaf_le.mpr le_rfl))).elim

/-- Reverse the enumeration's order relation, preserving point labels. -/
@[expose] def dualModel (p : Model) : Model :=
  letI : TopologicalSpace p.carrierᵒᵈ := Topology.upperSet _
  { carrier := p.carrierᵒᵈ
    topology := Topology.upperSet _
    upper := ⟨rfl⟩
    width := p.width
    label := OrderDual.ofDual.toEmbedding.trans p.label
    points := p.points.map OrderDual.toDual
    nodup := p.nodup.map OrderDual.toDual.injective
    complete := fun x ↦ List.mem_map.mpr ⟨OrderDual.ofDual x, p.complete _, rfl⟩
    compareLE := fun x y ↦ p.compareLE (OrderDual.ofDual y) (OrderDual.ofDual x) }

theorem maximal_base (x : X) :
    @IsMax (Below X) _ (of (OrderDual.toDual x)) ↔ IsMax x :=
  base_max (x := x)

theorem not_maximal_leaf (t : (univ : Set Xᵒᵈ)) : ¬ @IsMax (Below X) _ (top t) :=
  fun h ↦ not_le (OrderDual.ofDual t.val) (OrderDual.ofDual t.val)
    (h (leaf_le.mpr le_rfl))

/-- Add a leaf below each point. The old maximal points remain exactly the maxima. -/
@[expose] def belowModel (p : Model) : Model :=
  let q := dualModel ((dualModel p).decorate univ fun _ ↦ isTrue trivial)
  { q with
    maxDec := fun x ↦ by
      change Decoration p.carrierᵒᵈ univ at x
      cases x with
      | of x =>
        exact @decidable_of_iff _ _ (maximal_base (OrderDual.ofDual x)).symm
          (p.maxDec (OrderDual.ofDual x))
      | top t => exact isFalse (not_maximal_leaf t) }

/-- Add a leaf below each point, then one above every nonmaximum. -/
@[expose] def finish (p : Model) : Model :=
  let q := belowModel p
  q.decorate {x | ¬ IsMax x} (fun x ↦ @instDecidableNot _ (q.maxDec x))

/-- Encode orbit labels and then make the space semiregular. -/
@[expose] def semi (p : Model) (e : Equiv.Perm p.carrier) : Model :=
  finish ((marked p e).decorate univ fun _ ↦ isTrue trivial)

private theorem belowRow [Finite X] [TopologicalSpace X] [Topology.IsUpperSet X]
    {r : Slices.Row 32} (h : ∀ i, (coordinate i).holds X ↔ r i = true)
    (hn : r 8 = false) (he : r 11 = false) (hd : r 12 = false)
    {b : Bool} (m : Marking X b []) (hm : ∀ x : X, IsMax x → ¬ IsMin x) :
    ∀ i, (coordinate i).holds (Decoration (Below X) {x | ¬ IsMax x}) ↔
      decoratedRow r b true true b i = true := by
  classical
  let : TopologicalSpace (Below X) := Topology.upperSet _
  let : Topology.IsUpperSet (Below X) := ⟨rfl⟩
  have nn : ¬ NormalSpace (Below X) := by
    intro hh
    apply Bool.false_ne_true (hn.symm.trans ((h 8).mp ?_))
    apply normalSpace_iff_unique_minimum_below.mpr
    intro x a b _ _ ax bx
    exact leaf_inj (normalSpace_iff_unique_minimum_below.mp hh (base x) _ _
      (leaf_min a) (leaf_min b) (leaf_le.mpr ax) (leaf_le.mpr bx))
  have ne : ¬ ExtremallyDisconnected (Below X) := by
    intro hh
    apply Bool.false_ne_true (he.symm.trans ((h 11).mp ?_))
    apply extremallyDisconnected_iff_unique_maximum_above.mpr
    intro x a b ma mb xa xb
    have eq := extremallyDisconnected_iff_unique_maximum_above.mp hh (base x) _ _
      (base_max.mpr ma) (base_max.mpr mb) (base_le.mpr xa) (base_le.mpr xb)
    exact congrArg project.r eq
  have nd : ¬ DimAtMostOneSpace (Below X) := by
    intro hh
    apply Bool.false_ne_true (hd.symm.trans ((h 12).mp ?_))
    apply FinitePoset.dimAtMostOneSpace_iff.mpr
    intro x
    refine le_trans ?_ (FinitePoset.dimAtMostOneSpace_iff.mp hh (base x))
    exact ncard_le_ncard_of_injOn leaf
      (fun a ha ↦ ⟨leaf_min a, leaf_le.mpr ha.2⟩) leaf_inj.injOn
  have mid := (project (X := X)).row h nn ne (iff_of_false nd (by simp [hd]))
    decide_eq_true_iff.symm decide_eq_true_iff.symm decide_eq_true_iff.symm decide_eq_true_iff.symm
  let s := {x : Below X | ¬ IsMax x}
  let lower : Marking (Below X) b [] := m.dual.all.dual
  let final := lower.semi (noBeat hm)
  have : Nonempty X := by
    by_contra! hem
    exact Bool.false_ne_true (hn.symm.trans ((h 8).mp (inferInstanceAs (NormalSpace X))))
  let z : Decoration (Below X) s := of (base (Classical.arbitrary X))
  have rig : OrderRigid (Decoration (Below X) s) ↔ b = true := by
    refine ⟨fun h ↦ (final.fixed z).mp (h _ final.order z), fun hb f hf x ↦ ?_⟩
    exact (final.orbit f hf (by simp) x).elim id (fun h ↦ h.trans ((final.fixed x).mpr hb))
  have fp : OrderAutomorphismFixedPointProperty (Decoration (Below X) s) ↔ b = true := by
    constructor
    · intro hf
      obtain ⟨x, hx⟩ := hf _ final.order
      exact (final.fixed x).mp hx
    · exact fun hb f hf ↦ ⟨z, rig.mpr hb f hf z⟩
  have result := decorated (S := s) (ab := true) (semi := true)
    mid rfl rfl rig (iff_of_true final.commutes rfl)
    (iff_of_true (Decoration.semiregularSpace fun _ ↦ Iff.rfl) rfl) fp
  exact result

private theorem finish_agrees [Finite X] [TopologicalSpace X] [Topology.IsUpperSet X]
    {r : Slices.Row 32} (h : ∀ i, (coordinate i).holds X ↔ r i = true)
    (hn : r 8 = false) (he : r 11 = false) (hd : r 12 = false)
    {b : Bool} {Y : Type} [PartialOrder Y] (steps : Steps X Y) (m : Marking Y b []) :
    ∀ i, (coordinate i).holds (Decoration (Below (Decoration Y univ)) {x | ¬ IsMax x}) ↔
      decoratedRow r b true true b i = true := by
  obtain ⟨_, _, _, s, hs, h8, h11, eq⟩ := transfer h hn he (steps.add univ)
  have hm : ∀ x : Decoration Y univ, IsMax x → ¬ IsMin x := by
    rintro (x | t) hx
    · exact (not_top_le_of ⟨x, trivial⟩ x (hx (of_le_top.mpr (le_refl x)))).elim
    · exact not_isMin_top t
  have d : s 12 = false := (congrFun eq 12).trans hd
  have changeRow := congrArg (fun t ↦ decoratedRow t b true true b) eq
  exact (show decoratedRow s b true true b = decoratedRow r b true true b from changeRow) ▸
    belowRow hs h8 h11 d m.all hm

theorem semi_agrees (p : Model)
    {r : Slices.Row 32} (h : ∀ i, (coordinate i).holds p.carrier ↔ r i = true)
    (hn : r 8 = false) (he : r 11 = false) (hd : r 12 = false)
    {b : Bool} (e : Equiv.Perm p.carrier) (ho : PreservesOrder e) (ht : ∀ x, e (e x) = x)
    (hb : ∀ x, e x = x ↔ b = true) :
    ∀ i, (coordinate i).holds (semi p e).carrier ↔ decoratedRow r b true true b i = true := by
  obtain ⟨steps, ⟨m⟩⟩ := marked_spec p e ho ht hb
  exact finish_agrees h hn he hd steps m

theorem marked_semi_mem [Finite X] [TopologicalSpace X] [Topology.IsUpperSet X]
    {r : Slices.Row 32} (h : ∀ i, (coordinate i).holds X ↔ r i = true)
    (hn : r 8 = false) (he : r 11 = false) (hd : r 12 = false)
    {b : Bool} (e : Equiv.Perm X) (ho : PreservesOrder e) (ht : ∀ x, e (e x) = x)
    (hb : ∀ x, e x = x ↔ b = true) :
    decoratedRow r b true true b ∈ realisedRows := by
  obtain ⟨Y, _, _, steps, ⟨m⟩⟩ := exists_marked X e ho ht hb
  exact ⟨Decoration (Below (Decoration Y univ)) {x | ¬ IsMax x}, inferInstance,
    inferInstance, inferInstance, finish_agrees h hn he hd steps m⟩

theorem rigid_semi_mem {r : Slices.Row 32} (hr : r ∈ realisedRows) (hn : r 8 = false)
    (he : r 11 = false) (hd : r 12 = false) :
    decoratedRow r true true true true ∈ realisedRows := by
  obtain ⟨A, _, _, _, h⟩ := hr
  let : PartialOrder A := specializationOrder A
  let : Topology.IsUpperSet A := FiniteT0.isUpperSet_specializationOrder A
  exact marked_semi_mem h hn he hd (Equiv.refl A) (fun _ _ ↦ Iff.rfl)
    (fun _ ↦ rfl) (fun _ ↦ iff_of_true rfl rfl)

assert_standard_axioms rigid_semi_mem

theorem semi_eq (w : ℕ) :
    decoratedRow (wordRow32 w) true true true true = wordRow32 (1024 ||| word w) := by
  funext i
  unfold wordRow32 word
  simp only [Nat.testBit_or, Nat.testBit_and]
  fin_cases i <;> rfl

/-- Packed version for the table generator. -/
theorem semi_word {w v : ℕ} (hw : wordRow32 w ∈ realisedRows)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 12 = false ∧
      (1024 ||| word w) = v) : wordRow32 v ∈ realisedRows := by
  rw [← hc.2.2.2, ← semi_eq]
  exact rigid_semi_mem hw hc.1 hc.2.1 hc.2.2.1

assert_standard_axioms semi_word

private theorem noIsolated [Finite X] [TopologicalSpace X] [Topology.IsUpperSet X]
    [PreconnectedSpace X] (hn : ¬ NormalSpace X) (x : X) (hx : IsMax x) : ¬ IsMin x := by
  intro h
  have hc : IsClopen ({x} : Set X) := by
    constructor
    · apply Topology.IsUpperSet.isClosed_iff_isLower.mpr
      rintro a b hab rfl
      exact le_antisymm hab (h hab)
    · apply Topology.IsUpperSet.isOpen_iff_isUpperSet.mpr
      rintro a b hab rfl
      exact le_antisymm (hx hab) hab
  have hu := (isClopen_iff.mp hc).resolve_left (singleton_nonempty x).ne_empty
  have eq (a : X) : a = x := show a ∈ ({x} : Set X) from hu.symm ▸ mem_univ a
  apply hn
  exact normalSpace_iff_unique_minimum_below.mpr fun _ a b _ _ _ _ ↦ (eq a).trans (eq b).symm

/-- Complete a rigid space without orbit labels. -/
@[expose] def completion (p : Model) (connected : Bool) : Model :=
  if connected then finish p else finish (p.decorate univ fun _ ↦ isTrue trivial)

theorem completion_agrees {w v : ℕ} (h : Certified w)
    (hc : w.testBit 6 = true ∧ w.testBit 8 = false ∧ w.testBit 11 = false ∧
      w.testBit 12 = false ∧ (1024 ||| word w) = v) :
    (completion h.model (w.testBit 13)).Realises v := by
  have hr : OrderRigid h.model.carrier := rigidSpace_iff.mp ((h.correct 6).mpr hc.1)
  let m : Marking h.model.carrier true [] :=
    ⟨Equiv.refl _, fun _ _ ↦ Iff.rfl, fun _ ↦ rfl, fun _ ↦ iff_of_true rfl rfl,
      by simp, fun f hf _ x ↦ Or.inl (hr f hf x)⟩
  obtain ⟨_, hn, he, hd, rfl⟩ := hc
  unfold completion
  split <;> rename_i conn
  · unfold Model.Realises
    rw [← semi_eq]
    have : PreconnectedSpace h.model.carrier := (h.correct 13).mpr conn
    exact belowRow h.correct hn he hd m
      (noIsolated fun n ↦ Bool.false_ne_true (hn.symm.trans ((h.correct 8).mp n)))
  · unfold Model.Realises
    rw [← semi_eq]
    exact finish_agrees h.correct hn he hd .refl m

/-- A connected nonnormal input has no isolated point and can also skip
the preliminary upper leaves. -/
@[expose] def completeRigid {w v : ℕ} (h : Certified w)
    (hc : w.testBit 6 = true ∧ w.testBit 8 = false ∧ w.testBit 11 = false ∧
      w.testBit 12 = false ∧ (1024 ||| word w) = v) : Certified v :=
  ⟨completion h.model (w.testBit 13), completion_agrees h hc⟩

assert_standard_axioms completeRigid

end TopologyByExample.FinitePoset.Rigidify

namespace TopologyByExample.FinitePoset.Certified

open Rigidify

/-- Break all symmetries while retaining semiregularity. -/
@[expose] def rigid {w v : ℕ} (h : Certified w)
    (hc : w.testBit 8 = false ∧ w.testBit 11 = false ∧ w.testBit 12 = false ∧
      (1024 ||| word w) = v) : Certified v :=
  ⟨semi h.model (Equiv.refl _), by
    unfold Model.Realises
    rw [← hc.2.2.2, ← semi_eq]
    exact semi_agrees h.model h.correct hc.1 hc.2.1 hc.2.2.1 (Equiv.refl _)
      (fun _ _ ↦ Iff.rfl) (fun _ ↦ rfl) (fun _ ↦ iff_of_true rfl rfl)⟩

end TopologyByExample.FinitePoset.Certified
