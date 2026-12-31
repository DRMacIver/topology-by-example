/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.OrdinalCopies.Hull
public import Mathlib.Order.Filter.Ultrafilter.Defs

/-!
# Finite patterns in an ultrafilter

A pattern consists of finitely many points, each marked with a colour.
We transfer a test for patterns between finite lists of sets using
the iterated ultrafilter. The points in a partial pattern restrict the
tests needed to continue it.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Bisequential

universe u

open Set Filter Order
open SetTheory

variable {X : Type u}

/-- A finite set of coloured entries. -/
abbrev Pattern (X : Type u) := Finset (ℕ × X)

/-- The entries of a specified colour. -/
def column (w : Pattern X) (c : ℕ) : Set X :=
  {x | (c, x) ∈ w}

/-- A pattern uses points in the given set. -/
def Within (w : Pattern X) (S : Set X) : Prop :=
  ∀ a ∈ w, a.2 ∈ S

theorem Within.mono {w : Pattern X} {S T : Set X} (h : Within w S)
    (hst : S ⊆ T) : Within w T :=
  fun a ha ↦ hst (h a ha)

/-- One request for a coloured entry within a given support. -/
structure Request (X : Type u) where
  /-- The colour required. -/
  colour : ℕ
  /-- The target set to meet. -/
  target : Set X
  /-- The set in which to choose the point. -/
  scope : Set X

namespace Pattern

variable (q : Ultrafilter X) (P : Pattern X → Prop)

open Classical in
/-- Evaluate the test in the iterated ultrafilter, one entry per colour in the list. -/
def accepts : List ℕ → Pattern X → Prop
  | [], w => P w
  | c :: l, w => {x | accepts l (insert (c, x) w)} ∈ q

/-- The side of a test that lies in the ultrafilter. -/
def side (A : Set X) : Set X :=
  open Classical in if A ∈ q then A else Aᶜ

theorem side_mem (A : Set X) : side q A ∈ q := by
  unfold side
  split
  · assumption
  · exact Ultrafilter.compl_mem_iff_notMem.mpr ‹_›

theorem side_spec {A : Set X} {x : X} (h : x ∈ side q A) : x ∈ A ↔ A ∈ q := by
  unfold side at h
  split at h
  · exact iff_of_true h ‹_›
  · exact iff_of_false h ‹_›

open Classical in
/-- The test for adding a point of colour c to a partial pattern. -/
def test (w : Pattern X) (c : ℕ) (l : List ℕ) : Set X :=
  side q {x | accepts q P l (insert (c, x) w)}

/-- A set S can supply entries in the scope M by meeting each test
whose parameters belong to that scope. -/
def Ready (S M : Set X) : Prop :=
  ∀ w : Pattern X, Within w M → ∀ c l, (S ∩ (test q P w c l ∩ M)).Nonempty

/-- Choose entries successively in increasing scopes, attaining the truth
value of the iterated test. -/
theorem choose (L : List (Request X)) (w : Pattern X)
    (hs : L.Pairwise fun a b ↦ a.scope ⊆ b.scope)
    (h : ∀ a ∈ L, Ready q P a.target a.scope)
    (hw : ∀ a ∈ L, Within w a.scope) :
    ∃ v : Pattern X, w ⊆ v ∧ (P v ↔ accepts q P (L.map Request.colour) w) ∧
      (∀ a ∈ L, (column v a.colour ∩ a.target).Nonempty) ∧
      ∀ c x, (c, x) ∈ v → (c, x) ∈ w ∨
        ∃ a ∈ L, c = a.colour ∧ x ∈ a.target ∧ x ∈ a.scope := by
  classical
  induction L generalizing w with
  | nil =>
    exact ⟨w, Finset.Subset.refl _, Iff.rfl, by simp, fun _ _ hw ↦ Or.inl hw⟩
  | cons a L ih =>
    obtain ⟨x, hx, hb, hm⟩ := h a List.mem_cons_self w (hw a List.mem_cons_self)
      a.colour (L.map Request.colour)
    obtain ⟨hl, ht⟩ := List.pairwise_cons.mp hs
    have hw' : ∀ b ∈ L, Within (insert (a.colour, x) w) b.scope := by
      intro b hb' p hp
      rcases Finset.mem_insert.mp hp with rfl | hp
      · exact hl b hb' hm
      · exact hw b (List.mem_cons_of_mem _ hb') _ hp
    obtain ⟨v, hinc, hv, hmeet, hsub⟩ := ih (insert (a.colour, x) w) ht
      (fun b h' ↦ h b (List.mem_cons_of_mem _ h')) hw'
    refine ⟨v, (Finset.subset_insert _ _).trans hinc, hv.trans (side_spec q hb), ?_, ?_⟩
    · intro b h'
      rcases List.mem_cons.mp h' with rfl | h'
      · exact ⟨x, hinc (Finset.mem_insert_self _ _), hx⟩
      · exact hmeet _ h'
    · intro c y hy
      rcases hsub c y hy with h' | ⟨b, hb', hc, h'⟩
      · rcases Finset.mem_insert.mp h' with he | hw
        · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
          exact Or.inr ⟨a, List.mem_cons_self, rfl, hx, hm⟩
        · exact Or.inl hw
      · exact Or.inr ⟨b, List.mem_cons_of_mem _ hb', hc, h'⟩

/-- Transfer a test from a list of requests to new targets depending
only on the colour, all within a common scope. -/
theorem transfer (L : List (Request X)) (B : ℕ → Set X) (S : Set X)
    (hs : L.Pairwise fun a b ↦ a.scope ⊆ b.scope)
    (ha : ∀ a ∈ L, Ready q P a.target a.scope)
    (hb : ∀ a ∈ L, Ready q P (B a.colour) S)
    (h : ∀ w, (∀ a ∈ L, (column w a.colour ∩ a.target).Nonempty) → P w) :
    ∃ w, P w ∧ Within w S ∧ ∀ c, column w c ⊆ B c := by
  obtain ⟨v, -, hv, hm, -⟩ := choose q P L ∅ hs ha (by simp [Within])
  have hy := hv.mp (h v hm)
  let L' := L.map fun a ↦ Request.mk a.colour (B a.colour) S
  have aux (b) (h' : b ∈ L') :
      b.scope = S ∧ b.target = B b.colour ∧ Ready q P b.target b.scope := by
    obtain ⟨a, ha', rfl⟩ := List.mem_map.mp h'
    exact ⟨rfl, rfl, hb a ha'⟩
  have hs' : L'.Pairwise fun a b ↦ a.scope ⊆ b.scope := by
    unfold L'
    rw [List.pairwise_map]
    exact hs.imp (fun _ ↦ Subset.rfl)
  obtain ⟨w, -, hw, -, hu⟩ := choose q P L' ∅ hs' (fun a h' ↦ (aux a h').2.2)
    (by simp [Within])
  have he : L'.map Request.colour = L.map Request.colour := by simp [L', Function.comp_def]
  have hsub (c x) (hx : (c, x) ∈ w) : x ∈ S ∧ x ∈ B c := by
    obtain h' | ⟨a, ha', rfl, ht, hscope⟩ := hu c x hx
    · exact (Finset.notMem_empty _ h').elim
    · exact ⟨(aux a ha').1 ▸ hscope, (aux a ha').2.1 ▸ ht⟩
  rw [he] at hw
  exact ⟨w, hw.mpr hy, fun a h' ↦ (hsub _ _ h').1, fun c _ h' ↦ (hsub c _ h').2⟩

end Pattern

end TopologyByExample.Bisequential
