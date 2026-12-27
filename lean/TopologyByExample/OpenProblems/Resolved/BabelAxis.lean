/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Order.Hom.Basic
public import Mathlib.Order.Preorder.Finite
public import Mathlib.SetTheory.Cardinal.Finite
import Mathlib.Data.Fintype.Basic

/-!
# Long chain coordinates in product orders

A chain interval in a product cannot vary in two different coordinates.
Consequently an entire chain axis is invisible to any direct factor of
smaller cardinality. In the equal-length case, an axis on which a target
chain varies is sent to that entire axis by the identity on chain levels.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

@[expose] public section

open Function

namespace TopologyByExample.OpenProblems.Resolved.BabelMarker

variable {ι C Z : Type} [DecidableEq ι]

/-- Change one chain coordinate, leaving the complementary factor untouched. -/
def put (x : (ι → C) × Z) (i : ι) (t : C) : (ι → C) × Z :=
  (fun j ↦ if j = i then t else x.1 j, x.2)

@[simp] theorem put_same (x : (ι → C) × Z) (i : ι) (t : C) : (put x i t).1 i = t := by
  simp [put]

theorem put_other {i j : ι} (h : j ≠ i) (x : (ι → C) × Z) (t : C) :
    (put x i t).1 j = x.1 j := ite_eq_right h

@[simp] theorem put_self (x : (ι → C) × Z) (i : ι) : put x i (x.1 i) = x := by
  refine Prod.ext (funext fun j ↦ ?_) rfl
  by_cases h : j = i
  · subst j
    exact put_same _ _ _
  exact put_other h _ _

theorem const_of_put [Finite ι] {Y : Type} (f : (ι → C) × Z → Y)
    (h : ∀ x i t, f (put x i t) = f x) (p q : ι → C) (z : Z) : f (p, z) = f (q, z) := by
  let _ := Fintype.ofFinite ι
  have step (s : Finset ι) (v : ι → C) (hv : ∀ j ∉ s, v j = p j) :
      f (v, z) = f (p, z) := by
    induction s using Finset.induction_on generalizing v with
    | empty =>
      have he : v = p := funext fun j ↦ hv j (by simp)
      rw [he]
    | @insert i s hi ih =>
      rw [← h (v, z) i (p i)]
      apply ih (put (v, z) i (p i)).1
      intro j hj
      by_cases e : j = i
      · subst j
        exact put_same _ _ _
      rw [put_other e]
      exact hv j (by simp [e, hj])
  exact (step Finset.univ q (by simp)).symm

variable [LinearOrder C] [PartialOrder Z]

theorem put_mono {x y : (ι → C) × Z} (h : x ≤ y) (i : ι) {s t : C} (k : s ≤ t) :
    put x i s ≤ put y i t := by
  refine ⟨fun j ↦ ?_, h.2⟩
  by_cases e : j = i
  · subst j
    simpa using k
  rw [put_other e, put_other e]
  exact h.1 j

theorem put_le_iff (x : (ι → C) × Z) (i : ι) (s t : C) :
    put x i s ≤ put x i t ↔ s ≤ t := by
  refine ⟨fun h ↦ ?_, put_mono le_rfl _⟩
  simpa using h.1 i

variable [BoundedOrder C]

theorem between {x y : (ι → C) × Z} {i : ι}
    (h : put x i ⊥ ≤ y) (k : y ≤ put x i ⊤) : y = put x i (y.1 i) := by
  refine Prod.ext (funext fun j ↦ ?_) (le_antisymm k.2 h.2)
  by_cases e : j = i
  · subst j
    simp
  rw [put_other e]
  exact le_antisymm (by simpa only [put_other e] using k.1 j)
    (by simpa only [put_other e] using h.1 j)

private theorem chain {P : Type} [PartialOrder P] (e : ((ι → C) × Z) ≃o P)
    {x : (ι → C) × Z} {i : ι} {u v : P}
    (hu : e (put x i ⊥) ≤ u) (ku : u ≤ e (put x i ⊤))
    (hv : e (put x i ⊥) ≤ v) (kv : v ≤ e (put x i ⊤)) : u ≤ v ∨ v ≤ u := by
  rw [← e.symm.le_iff_le (x := u) (y := v), ← e.symm.le_iff_le (x := v) (y := u)]
  have ef {w : P} (h : e (put x i ⊥) ≤ w) (k : w ≤ e (put x i ⊤)) :
      e.symm w = put x i ((e.symm w).1 i) :=
    between ((e.le_symm_apply).mpr h) ((e.symm_apply_le).mpr k)
  exact (le_total ((e.symm u).1 i) ((e.symm v).1 i)).imp
    (fun h ↦ (ef hu ku).trans_le ((put_mono le_rfl i h).trans_eq (ef hv kv).symm))
    (fun h ↦ (ef hv kv).trans_le ((put_mono le_rfl i h).trans_eq (ef hu ku).symm))

theorem invisible {G Y : Type} [PartialOrder G] [PartialOrder Y] [Finite G]
    (e : ((ι → C) × Z) ≃o G × Y) (h : Nat.card G < Nat.card C)
    (x : (ι → C) × Z) (i : ι) (t : C) : (e (put x i t)).1 = (e x).1 := by
  let a := e (put x i ⊥)
  let b := e (put x i ⊤)
  have hab : a ≤ b := e.monotone (put_mono le_rfl _ bot_le)
  have lo (r : C) : a ≤ e (put x i r) := e.monotone (put_mono le_rfl _ bot_le)
  have hi (r : C) : e (put x i r) ≤ b := e.monotone (put_mono le_rfl _ le_top)
  have he : a.1 = b.1 := by
    have hu : a ≤ (b.1, a.2) := ⟨hab.1, le_rfl⟩
    have ku : (b.1, a.2) ≤ b := ⟨le_rfl, hab.2⟩
    have hv : a ≤ (a.1, b.2) := ⟨le_rfl, hab.2⟩
    have kv : (a.1, b.2) ≤ b := ⟨hab.1, le_rfl⟩
    rcases chain e hu ku hv kv with hle | hle
    · exact le_antisymm hab.1 hle.1
    have aux (r : C) : (e (put x i r)).2 = a.2 :=
      le_antisymm ((hi r).2.trans hle.2) (lo r).2
    have hf : Injective (fun r ↦ (e (put x i r)).1) := by
      intro r s eq
      have := e.injective (Prod.ext eq ((aux r).trans (aux s).symm))
      simpa only [put_same] using congrArg (fun p ↦ p.1 i) this
    exact False.elim ((not_lt_of_ge (Nat.card_le_card_of_injective _ hf)) h)
  have aux (r : C) : (e (put x i r)).1 = a.1 :=
    le_antisymm ((hi r).1.trans_eq he.symm) (lo r).1
  exact (aux t).trans (by simpa only [put_self] using (aux (x.1 i)).symm)

variable [Finite C]

theorem active (e : ((ι → C) × Z) ≃o ((ι → C) × Z)) (x : (ι → C) × Z) (i j : ι)
    (h : (e (put x i ⊥)).1 j ≠ (e (put x i ⊤)).1 j) :
    ∀ t, e (put x i t) = put (e x) j t := by
  let a := e (put x i ⊥)
  let b := e (put x i ⊤)
  have hab : a ≤ b := e.monotone (put_mono le_rfl _ bot_le)
  have hu : a ≤ put a j (b.1 j) := by
    simpa only [put_self] using put_mono (le_refl a) j (hab.1 j)
  have ku : put a j (b.1 j) ≤ b := by
    simpa only [put_self] using put_mono hab j (le_refl (b.1 j))
  have hv : a ≤ put b j (a.1 j) := by
    simpa only [put_self] using put_mono hab j (le_refl (a.1 j))
  have kv : put b j (a.1 j) ≤ b := by
    simpa only [put_self] using put_mono (le_refl b) j (hab.1 j)
  have corner : put b j (a.1 j) ≤ put a j (b.1 j) := by
    rcases chain e hu ku hv kv with he | he
    · exact False.elim (h (le_antisymm (hab.1 j) (by simpa only [put_same] using he.1 j)))
    exact he
  let f (t : C) := (e (put x i t)).1 j
  have aux (t : C) : e (put x i t) = put a j (f t) := by
    have lo : a ≤ e (put x i t) := e.monotone (put_mono le_rfl _ bot_le)
    have hi : e (put x i t) ≤ b := e.monotone (put_mono le_rfl _ le_top)
    refine Prod.ext (funext fun k ↦ ?_) (le_antisymm (hi.2.trans corner.2) lo.2)
    by_cases hk : k = j
    · subst k
      exact (put_same _ _ _).symm
    have hb : b.1 k ≤ a.1 k := by simpa only [put_other hk] using corner.1 k
    rw [put_other hk]
    exact le_antisymm ((hi.1 k).trans hb) (lo.1 k)
  have hf : StrictMono f := by
    intro r t hrt
    refine lt_of_le_not_ge (e.monotone (put_mono le_rfl i hrt.le) |>.1 j) fun he ↦ ?_
    apply hrt.not_ge
    rw [← put_le_iff x i, ← e.le_iff_le, aux, aux, put_le_iff]
    exact he
  have eq (t : C) : e (put x i t) = put a j t := by rw [aux, hf.eq_id]; rfl
  intro t
  have ex : e x = put a j (x.1 i) := by simpa only [put_self] using eq (x.1 i)
  rw [eq, ex]
  refine Prod.ext (funext fun k ↦ ?_) rfl
  by_cases h : k = j
  · subst k
    simp
  rw [put_other h, put_other h, put_other h]

end TopologyByExample.OpenProblems.Resolved.BabelMarker
