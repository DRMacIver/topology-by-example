/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.Witnesses
public import TopologyByExample.Forcing.MergingFamilies.Pointed

/-!
# Reflection of pointed families

At a closed stage containing the list of closed sets, take as points the
trace of all points of the last model. The witnesses needed for the
pointed family axioms are a starting sequence, a point in the closure
of a sequence meeting a specified closed set, and a new sequence below
a countable family of requirements. Each is a real. It suffices to close
the stage under witnesses for these three relations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.MergeTree

open TransitiveModel FilterMiller

private abbrev Sequence := Set ((ℕ × ℕ) × ℕ)
private abbrev Sequences := Set (ℕ × ((ℕ × ℕ) × ℕ))
private abbrev Tests := Set (ℕ × Finset ℕ)
private abbrev Point := Set (ℕ × ℕ)

private def Starts (T A : ZFSet.{u}) (W : Sequence) := Pts T W ∧ Large T A (Cl W)

private def BelowAll (T A : ZFSet.{u}) (Z : Sequences) (C : Tests) (a : Point) (W : Sequence) :=
  Starts T A W ∧ ∀ j, Out a (pt W j) ∧
    ∀ k, Cl {z | (k, z) ∈ Z} (pt W j) ∧ Adh {u | (k, u) ∈ C} (pt W j)

variable {T A : ZFSet.{u}}

section Definability

variable {N : Set ZFSet.{u}} [TransitiveModel N]
  {Z : (ℕ → ZFSet.{u}) → Set (ℕ × ((ℕ × ℕ) × ℕ))}
  {C : (ℕ → ZFSet.{u}) → Set (ℕ × Finset ℕ)} {a : (ℕ → ZFSet.{u}) → Set (ℕ × ℕ)}
  {W : (ℕ → ZFSet.{u}) → Set ((ℕ × ℕ) × ℕ)}

private theorem starts_def (hT : T ∈ N) (hA : A ∈ N) (hW : STerm N W) :
    DefinablePred N fun ρ ↦ Starts T A (W ρ) :=
  (hW.pts hT).and (definable_large hT hA (P := fun y ρ ↦ Cl (W ρ) y)
    (hW.shift.cl (.ofDef (.var 0))))

private theorem belowAll_def (hT : T ∈ N) (hA : A ∈ N) (hZ : STerm N Z) (hC : STerm N C)
    (ha : STerm N a) (hW : STerm N W) :
    DefinablePred N fun ρ ↦ BelowAll T A (Z ρ) (C ρ) (a ρ) (W ρ) := by
  refine (starts_def hT hA hW).and (all_coded
    ((ha.shift.out (hW.shift.pt (.ofDef (.var 0)))).and (all_coded ?_)))
  have hp := (hW.shift.pt (.ofDef (.var 0))).shift
  exact (STerm.cl (.setOf (Term.mem (.prodMk (.ofDef (.var 1)) (.ofDef (.var 0)))
    hZ.shift.shift.shift)) hp).and (STerm.adh (.setOf
      (Term.mem (.prodMk (.ofDef (.var 1)) (.ofDef (.var 0))) hC.shift.shift.shift)) hp)

end Definability

private theorem reflect_pointed {N K : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel K]
    (hKN : K ⊆ N) (h : IsPointed N T A) (hA : A ∈ K) {T' : ZFSet.{u}} (hT : T' ∈ K)
    (he : ∀ x, x ⊆ ZFSet.omega → (x ∈ T' ↔ x ∈ T ∧ x ∈ K))
    (hs : ∃ W, Real K W ∧ Starts T A W)
    (hl : ∀ {W b}, Real K W → Real K b →
      (∃ y : Point, Real N y ∧ st y ∈ T ∧ Cl W y ∧ Out b y) →
        ∃ y : Point, Real K y ∧ st y ∈ T ∧ Cl W y ∧ Out b y)
    (hc : ∀ {Z C a}, Real K Z → Real K C → Real K a →
      (∃ W, Real N W ∧ BelowAll T A Z C a W) → ∃ W, Real K W ∧ BelowAll T A Z C a W) :
    IsPointed K T' A := by
  have up {y : Point} (hy : st y ∈ T') := ((he _ (st_subset _)).mp hy).1
  have down {W : Sequence} (hW : Real K W) (hw : Starts T A W) : Pts T' W ∧ Large T' A (Cl W) := by
    refine ⟨fun j ↦ (he _ (st_subset _)).mpr ⟨hw.1 j,
      STerm.real (STerm.pt (.const hW) (.const j))⟩, fun b hb ↦ ?_⟩
    obtain ⟨y, hy, hcy, hoy⟩ := hw.2 b hb
    obtain ⟨z, hz, ht, hh⟩ := hl hW (trans hA hb)
      ⟨y, trans h.points_mem hy, hy, hcy, hoy⟩
    exact ⟨z, (he _ (st_subset _)).mpr ⟨ht, hz⟩, hh⟩
  refine ⟨hT, hA, h.nonempty, fun _ hy ↦ h.anti _ (up hy), fun _ hy ↦ h.row _ (up hy),
    fun _ hy ↦ h.far _ (up hy), ?_, ?_, ?_, ?_⟩
  · intro a b ha hb
    obtain ⟨c, hca, hd⟩ := h.directed a b ha hb
    exact ⟨c, hca, fun _ hy ↦ hd _ (up hy)⟩
  · exact fun a ha Z hZ hp ho y hy ↦
      h.closed a ha Z (hKN hZ) (fun j ↦ up (hp j)) ho y (up hy)
  · obtain ⟨W, hW, hw⟩ := hs
    exact ⟨W, hW, down hW hw⟩
  · intro Z C a hZ hC ha hp hlarge
    obtain ⟨W, hW, hw, hw'⟩ := h.choose Z C a (hKN hZ) (hKN hC) ha
      (fun k j ↦ up (hp k j)) (fun n b hb ↦ by
        obtain ⟨y, hy, h⟩ := hlarge n b hb
        exact ⟨y, up hy, h⟩)
    obtain ⟨U, hU, hu, hu'⟩ := hc hZ hC (trans hA ha) ⟨W, hW, ⟨hw, hw'.1⟩, hw'.2⟩
    obtain ⟨hp, hl⟩ := down hU hu
    exact ⟨U, hU, hp, hl, hu'⟩

open MillerReflect ProperIteration StageReflect TrivialAutomorphisms OCAZFC PartitionForcing

variable {M : CTM.{u}} {S : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}
  (hG : IsGeneric (full S) G)

/-- At closed stages containing the list of closed sets, the list is pointed. -/
theorem exists_pointed_test (hAll : AllPic S) (hCH : CHIn M.carrier)
    (hn : ¬ CHIn (finalModel hG).carrier) (h : IsPointed (finalModel hG).carrier T A) :
    ∃ P, ClosureTest M.carrier P ∧ ∀ α, ∀ hα : α ∈ aleph2In M.carrier,
      CountablyBounded M.carrier α → ClosedFor P α → A ∈ (stage hG hα).carrier →
        ∃ T', IsPointed (stage hG hα).carrier T' A := by
  have hT := h.points_mem
  have hA := h.sets_mem
  obtain ⟨P, hP, hp⟩ := exists_exact_trace hG hAll hCH hn hT
  obtain ⟨Q, hQ, hq⟩ := exists_witness_test hG hAll hCH
    (R := fun _ _ _ : Set ℕ ↦ Starts T A) fun _ _ _ hw ↦ starts_def hT hA hw
  obtain ⟨U, hU, hu⟩ := exists_witness_test hG hAll hCH
    (R := fun W b (_ : Set ℕ) (y : Point) ↦ st y ∈ T ∧ Cl W y ∧ Out b y)
    fun hw hb _ hy ↦ (hy.memFam hT).and ((hw.cl hy).and (hb.out hy))
  obtain ⟨V, hV, hv⟩ := exists_witness_test hG hAll hCH
    (R := BelowAll T A) (belowAll_def hT hA)
  refine ⟨_, hP.and (hQ.and (hU.and hV)), ?_⟩
  intro α hα hb hc ha
  have hd : Real (stage hG hα).carrier (rd ℕ ∅) := real_rd (empty_mem _)
  obtain ⟨T', ht, he⟩ := hp α hα hb (hc.mono fun _ _ h ↦ h.1)
  refine ⟨T', reflect_pointed (stage_subset hG hα) h ha ht he
    (hq α hα hb (hc.mono fun _ _ h ↦ h.2.1) hd hd hd h.start) ?_
    (hv α hα hb (hc.mono fun _ _ h ↦ h.2.2.2))⟩
  exact fun hW hb' ↦ hu α hα hb (hc.mono fun _ _ h ↦ h.2.2.1) hW hb' hd

end TopologyByExample.Forcing.MergeTree
