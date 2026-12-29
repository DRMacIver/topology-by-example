/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.DowCompacta.Levels
public import TopologyByExample.Forcing.DowCompacta.Successor

/-!
# Reading the neighbourhood relation on an initial segment

At a stage reserved for blocks, the row contains an earlier point
if and only if the corresponding test condition is absent. All other
rows are singletons. Restricting the generic filter to an earlier stage
leaves the previously read square unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.DowCompacta

open TransitiveModel

/-- Detecting a test condition at the coordinate of a row. -/
def Tested (W v g x t : ZFSet.{u}) : Prop :=
  ∃ i ∈ W, (∃ p ∈ g, ZFSet.pair x i ∈ p) ∧ apply (apply v x) i = probe t

/-- The labels at each point of `B` determine that row below the diagonal. -/
def Entry (W v B g x t : ZFSet.{u}) : Prop :=
  t = x ∨ (t ∈ x ∧ x ∈ B ∧ ¬ Tested W v g x t)

/-- The square read up to stage `d`. -/
def square (W v B g d : ZFSet.{u}) := ZFSet.pairSep (Entry W v B g) d d

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W v B g x t d : ZFSet.{u}}

theorem square_mem (hw : W ∈ V) (hv : v ∈ V) (hB : B ∈ V) (hg : g ∈ V) (hd : d ∈ V) :
    square W v B g d ∈ V := by
  refine pairSep_mem ?_ hd hd
  unfold Entry Tested probe
  zfdef

theorem mem_square (hx : x ∈ d) (ht : t ∈ d) :
    ZFSet.pair x t ∈ square W v B g d ↔ Entry W v B g x t := by
  rw [square, ZFSet.mem_pairSep]
  exact ⟨fun ⟨_, _, _, _, he, h⟩ ↦ by obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact h,
    fun h ↦ ⟨_, hx, _, ht, rfl, h⟩⟩

theorem square_lower : Lower d (square W v B g d) :=
  fun _ hx ↦ ⟨(mem_square hx hx).mpr (.inl rfl), fun _ ht h ↦
    ((mem_square hx ht).mp h).imp_right And.left⟩

theorem square_off (h : d ∉ B) {t : ZFSet.{u}} (ht : t ∈ d) :
    ZFSet.pair d t ∈ square W v B g (insert d d) ↔ False := by
  rw [mem_square (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ ht)]
  exact iff_false_intro fun
    | .inl he => ZFSet.mem_irrefl d (he ▸ ht)
    | .inr hp => h hp.2.1

variable {M : CTM.{u}} {I : FSFrame M.carrier} {G : Set ZFSet.{u}} {book b a : ZFSet.{u}}
  {hb : book ∈ M.carrier} {hbf : ZFSet.IsFunc I.L I.names book}
  {N : ZFSet.{u} → CTM.{u}}

theorem tested_iff :
    Tested I.W v g x t ↔ ∃ i ∈ I.coord g x, apply (apply v x) i = probe t := by
  simp only [Tested, FSFrame.coord, ZFSet.mem_sep, and_assoc]

theorem square_on (h : d ∈ B) (ht : t ∈ d) :
    ZFSet.pair d t ∈ square I.W v B g (insert d d) ↔
      ¬ ∃ i ∈ I.coord g d, apply (apply v d) i = probe t := by
  rw [mem_square (ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _ ht)]
  have hn : t ≠ d := fun he ↦ ZFSet.mem_irrefl d (he ▸ ht)
  simp only [Entry, hn, ht, h, tested_iff (I := I), false_or, true_and]

namespace Levels

theorem coords (l : Levels I hb hbf G N d) (hb' : b ∈ insert d d) (ha : a ∈ b) (hx : x ∈ a) :
    I.coord (cut I G a) x = I.coord (cut I G b) x := by
  have ha' := l.before hb' ha
  have hs := (l.ordinal hb').isTransitive _ ha
  have he := I.res_res (l.bound a ha') (l.bound b hb') hs G
  rw [l.filter_eq ha', l.filter_eq hb', ← I.coord_res (hb := hb) (hbf := hbf)
    (l.bound _ hb') (l.bound _ ha') hs hx (l.gen b hb'), he]

theorem same (l : Levels I hb hbf G N d) (hb' : b ∈ insert d d) (ha : a ∈ b) :
    Same a (square I.W v B (cut I G a) a) (square I.W v B (cut I G b) b) := by
  have hs := (l.ordinal hb').isTransitive _ ha
  intro x hx t ht
  rw [mem_square hx ht, mem_square (hs hx) (hs ht)]
  simp only [Entry, tested_iff (I := I), l.coords hb' ha hx]

end Levels

end TopologyByExample.Forcing.DowCompacta
