/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Selection
public import TopologyByExample.OpenProblems.Solutions.PerfectNormal.Recursion

/-!
# Countable cofinal sets in a Souslin order

If no countable subset of a given set is cofinal, then above any
countable family of cones bounded by points of this set we can place
another such cone. The resulting chain in the linear order is an
antichain in the tree.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.PerfectNormal

open TopologyByExample.Forcing TransitiveModel

variable {M : Set ZFSet.{0}} [TransitiveModel M]

variable {L A : ZFSet.{0}} {r : ZFSet.{0} → ZFSet.{0} → Prop}

/-- A relation on nodes comparing whole cones cannot have strict upper bounds
for every countable subset if related nodes are incomparable in the tree. -/
theorem tree_obstruction (hs : IsBinarySouslinTreeIn M L)
    (ha : A ∈ M) (hal : A ⊆ L) (hr : Definable2 M r)
    (hin : ∀ i ∈ A, ∀ j ∈ A, r i j → ¬ i ⊆ j ∧ ¬ j ⊆ i)
    (hstep : ∀ C ∈ M, C ⊆ A → IsCountableIn M C → ∃ y ∈ A, ∀ x ∈ C, r x y) :
    False := by
  obtain ⟨D, hd, hda, _, he, hc⟩ := longChain ha hr hstep
  have hdc := hs.2.2.2.2.2 D hd (hda.trans hal) (by
    intro i hi j hj hne
    rcases hc i hi j hj hne with h | h
    · exact (hin i (hda hi) j (hda hj) h).1
    · exact (hin j (hda hj) i (hda hi) h).2)
  obtain ⟨x, hx, h⟩ := he D hd (fun _ hp ↦ hp) hdc
  exact (hin x (hda hx) x (hda hx) (h x hx)).1 (fun _ hp ↦ hp)

/-- Each internal subset of the ordered tree has a countable cofinal subset. -/
theorem tree_cofinal
    (hl : L ∈ M) (hs : IsBinarySouslinTreeIn M L) (hr : Definable2 M r)
    (irr : ∀ i ∈ L, ¬ r i i)
    (tr : ∀ i ∈ L, ∀ j ∈ L, ∀ k ∈ L, r i j → r j k → r i k)
    (inside : ∀ a ∈ L, ∀ b ∈ L, r a b → ∃ t ∈ L, ∀ u ∈ L, t ⊆ u → r a u ∧ r u b)
    (ha : A ∈ M) (hal : A ⊆ L) :
    ∃ C ∈ M, C ⊆ A ∧ IsCountableIn M C ∧ ∀ x ∈ A, ∃ y ∈ C, ¬ r y x := by
  by_contra hn
  have higher : ∀ C ∈ M, C ⊆ A → IsCountableIn M C → ∃ x ∈ A, ∀ y ∈ C, r y x := by
    intro C hc hca hcc
    by_contra h
    refine hn ⟨C, hc, hca, hcc, fun x hx ↦ ?_⟩
    by_contra hh
    exact h ⟨x, hx, fun y hy ↦ of_not_not fun hyx ↦ hh ⟨y, hy, hyx⟩⟩
  let bound (t x : ZFSet.{0}) : Prop := ∀ u ∈ L, t ⊆ u → r u x
  have hb : Definable2 M bound := DefinablePred.ball_const trans hl
    ((Delta0Pred.subset trans nonempty 1 0).toDefinable.imp
      (DefinablePred.reindex hr (fun | 0 => 0 | _ => 2)))
  let B := ZFSet.sep (fun t ↦ ∃ x ∈ A, bound t x) L
  have hm : B ∈ M := by
    apply sep_mem_of_definable _ hl
    exact DefinablePred.bex_const trans ha (DefinablePred.reindex hb (fun | 0 => 1 | _ => 0))
  let R (t s : ZFSet.{0}) : Prop := ∀ x ∈ L, ∀ y ∈ L, t ⊆ x → s ⊆ y → r x y
  have hd : Definable2 M R := DefinablePred.ball_const trans hl
    (DefinablePred.ball_const trans hl ((Delta0Pred.subset trans nonempty 2 1).toDefinable.imp
      ((Delta0Pred.subset trans nonempty 3 0).toDefinable.imp
        (DefinablePred.reindex hr (fun | 0 => 1 | _ => 0)))))
  apply tree_obstruction hs hm ZFSet.sep_subset hd
  · intro i hi j hj hij
    have hil : i ∈ L := ZFSet.sep_subset hi
    have hjl : j ∈ L := ZFSet.sep_subset hj
    exact ⟨fun h ↦ irr j hjl (hij j hjl j hjl h (fun _ hp ↦ hp)),
      fun h ↦ irr i hil (hij i hil i hil (fun _ hp ↦ hp) h)⟩
  intro C hc hcb hcc
  obtain ⟨E, he, hes, hec, hhit, _⟩ :=
    selectCountable hc ha hcc hb (fun _ h ↦ (ZFSet.mem_sep.mp (hcb h)).2)
  obtain ⟨x, hx, hlow⟩ := higher E he hes hec
  have hmX := trans ha hx
  obtain ⟨y, hy, hxy⟩ := higher {x} (singleton_mem hmX)
    (fun _ h ↦ (ZFSet.mem_singleton.mp h) ▸ hx) (isCountableIn_singleton hmX)
  have hlt := hxy x (ZFSet.mem_singleton.mpr rfl)
  obtain ⟨t, ht, hcone⟩ := inside x (hal hx) y (hal hy) hlt
  refine ⟨t, ZFSet.mem_sep.mpr ⟨ht, y, hy, fun u hu htu ↦ (hcone u hu htu).2⟩, ?_⟩
  intro s hs' u hu v hv hsu htv
  obtain ⟨z, hz, hsz⟩ := hhit s hs'
  exact tr u hu x (hal hx) v hv
    (tr u hu z (hal (hes hz)) x (hal hx) (hsz u hu hsu) (hlow z hz)) (hcone v hv htv).1

end TopologyByExample.OpenProblems.Solutions.PerfectNormal
