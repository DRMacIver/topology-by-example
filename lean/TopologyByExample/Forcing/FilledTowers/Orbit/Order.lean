/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilledTowers.Orbit.Cuts

/-!
# One coding order for a family of translates

Two changes can use the same factor when all changes differing only on the
same blocks assign each common point the same sign. This is an equivalence relation.
For transitivity we interpolate between changes one block at a time.

The two finite sets of a condition record positive choices of numbers and promises
to avoid branches. Each entry has a first coordinate in the group of changes.
The effective choices and prohibitions are computed in the corresponding factor.
An extension keeps both and may add no positive choice forbidden by the old condition.

We compare the *numbers* forbidden by the promises. Replacing a promise by one for
the very same branch and factor therefore gives an equivalent condition.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MixedTower.Orbit

open TransitiveModel

section Factors

variable {O C R S a b c g h i j : ZFSet.{u}}

/-- A sign in the table of all translates of the name to be coded. -/
def Sign (R g i : ZFSet.{u}) : Prop := ZFSet.pair g i ∈ R

/-- Whenever the blocks changed between `g` and `h` are among those changed between
`a` and `b`, the first pair of changes assigns consistent signs. -/
def Together (O C R a b : ZFSet.{u}) : Prop :=
  ∀ g ∈ C, ∀ h ∈ C, (∀ j ∈ O, Same j a b → Same j g h) →
    ∀ i ∈ O, Agree i g h → (Sign R g i ↔ Sign R h i)

theorem Together.sign (e : Together O C R a b) (ha : a ∈ C) (hb : b ∈ C) (hi : i ∈ O)
    (h : Agree i a b) : Sign R a i ↔ Sign R b i :=
  e _ ha _ hb (fun _ _ ↦ id) _ hi h

theorem Together.mono (e : Together O C R a b) (s : ∀ j ∈ O, Same j a b → Same j g h) :
    Together O C R g h :=
  fun _ ha _ hb h ↦ e _ ha _ hb fun j hj x ↦ h j hj (s j hj x)

theorem Together.symm (e : Together O C R a b) : Together O C R b a :=
  e.mono fun _ _ h ↦ h.symm

theorem together_mix_iff :
    Together O C R (mix a g) (mix b g) ↔ Together O C R a b :=
  ⟨fun e ↦ e.mono fun _ _ ↦ same_mix_iff.mp, fun e ↦ e.mono fun _ _ ↦ same_mix_iff.mpr⟩

namespace Blocks

variable (hc : Blocks O C)
include hc

theorem together (R a : ZFSet.{u}) : Together O C R a a := by
  intro g hg h hh he
  obtain rfl := hc.ext hg hh fun j hj ↦ he j hj (Same.refl _ _)
  exact fun _ _ _ ↦ Iff.rfl

private theorem interpolate (hg : g ∈ C) (hh : h ∈ C) (a b : ZFSet.{u}) :
    ∃ d ∈ C, ∀ j ∈ O, (Same j a b → Same j g d) ∧ (¬Same j a b → Same j d h) := by
  let d := ZFSet.sep (fun x ↦ ∃ j ∈ O, ∃ n ∈ ZFSet.omega, x = ZFSet.pair j n ∧
    (Same j a b → x ∈ g) ∧ (¬Same j a b → x ∈ h)) (g ∪ h)
  have hd : d ∈ C := by
    obtain ⟨sg, fg⟩ := hc.mem.mp hg
    obtain ⟨sh, fh⟩ := hc.mem.mp hh
    exact hc.mem.mpr ⟨fun _ hx ↦ (ZFSet.mem_union.mp (ZFSet.mem_sep.mp hx).1).elim
      (sg ·) (sh ·), (fg.union fh).subset fun _ hx ↦ ZFSet.mem_union.mp (ZFSet.mem_sep.mp hx).1⟩
  refine ⟨d, hd, fun j hj ↦ ?_⟩
  have read {n} (hx : ZFSet.pair j n ∈ d) :
      (Same j a b → ZFSet.pair j n ∈ g) ∧ (¬Same j a b → ZFSet.pair j n ∈ h) := by
    obtain ⟨-, k, -, m, -, e, h'⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact h'
  constructor
  · exact fun hs n hn ↦ ⟨fun hx ↦ ZFSet.mem_sep.mpr
      ⟨ZFSet.mem_union.mpr (.inl hx), j, hj, n, hn, rfl, fun _ ↦ hx, fun h ↦ (h hs).elim⟩,
      fun hx ↦ (read hx).1 hs⟩
  exact fun hs n hn ↦ ⟨fun hx ↦ (read hx).2 hs, fun hx ↦ ZFSet.mem_sep.mpr
    ⟨ZFSet.mem_union.mpr (.inr hx), j, hj, n, hn, rfl, fun h ↦ (hs h).elim, fun _ ↦ hx⟩⟩

theorem chain (e : Together O C R a b) (e' : Together O C R b c) : Together O C R a c := by
  intro g hg h hh hs i hi hi'
  obtain ⟨d, hd, hm⟩ := hc.interpolate hg hh a b
  have he : ∀ j ∈ O, Same j b c → Same j d h := by
    intro j hj hj'
    by_cases h : Same j a b
    · exact ((hm j hj).1 h).symm.trans (hs j hj (h.trans hj'))
    exact (hm j hj).2 h
  have s : ∀ j ∈ insert i i, j ∈ O → Same j g d ∧ Same j d h := by
    intro j hj hj'
    by_cases h : Same j a b
    · have h' := (hm j hj').1 h
      exact ⟨h', h'.symm.trans (hi' j hj)⟩
    have h' := (hm j hj').2 h
    exact ⟨(hi' j hj).trans h'.symm, h'⟩
  have all (j) (hj : j ∈ insert i i) : Same j g d ∧ Same j d h :=
    s j hj ((ZFSet.mem_insert_iff.mp hj).elim (fun e ↦ e ▸ hi) (hc.ord.isTransitive _ hi ·))
  exact (e g hg d hd (fun j hj ↦ (hm j hj).1) i hi fun j hj ↦ (all j hj).1).trans
    (e' d hd h hh he i hi fun j hj ↦ (all j hj).2)

theorem of_block (hj : j ∈ O) (hm : Only O j a b)
    (hf : ∀ g ∈ C, ∀ h ∈ C, Only O j g h → ∀ i ∈ j, Sign R g i ↔ Sign R h i) :
    Together O C R a b := by
  intro g hg h hh hs i hi hi'
  have he : Only O j g h := fun k hk hk' ↦ hs k hk (hm k hk hk')
  by_cases hlt : i ∈ j
  · exact hf _ hg _ hh he _ hlt
  have hs : j ∈ insert i i := by
    rcases (hc.ord.mem hj).mem_trichotomous (hc.ord.mem hi) with h | rfl | h
    exacts [ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert _ _, (hlt h).elim]
  have ee : g = h := hc.ext hg hh fun k hk ↦ by
    by_cases h : k = j
    exacts [h ▸ hi' j hs, he k hk h]
  rw [ee]

end Blocks

/-- The sign tables are translates of one another. -/
def Shift (C O R S g : ZFSet.{u}) :=
  ∀ a ∈ C, ∀ i ∈ O, Sign R a i ↔ Sign S (mix a g) i

theorem Shift.symm (s : Shift C O R S g) (hc : Blocks O C) (hg : g ∈ C) : Shift C O S R g :=
  fun a ha i hi ↦ by simpa only [mix_cancel] using (s _ (hc.add ha hg) i hi).symm

theorem Shift.together (s : Shift C O R S g) (hc : Blocks O C) (hg : g ∈ C)
    (e : Together O C R a b) : Together O C S a b := by
  intro u hu v hv he i hi ha
  rw [s.symm hc hg u hu i hi, s.symm hc hg v hv i hi]
  exact e _ (hc.add hu hg) _ (hc.add hv hg) (fun j hj h ↦ same_mix_iff.mpr (he j hj h)) i hi
    (agree_mix_iff.mpr ha)

theorem Shift.iff (s : Shift C O R S g) (hc : Blocks O C) (hg : g ∈ C) :
    Together O C R a b ↔ Together O C S (mix a g) (mix b g) :=
  (show Together O C R a b ↔ Together O C S a b from
    ⟨s.together hc hg, (s.symm hc hg).together hc hg⟩).trans together_mix_iff.symm

end Factors

variable {O C R X Z a b c d g h i k : ZFSet.{u}}

/-- The number `k` codes an initial segment of point `i` after the change `g`. -/
def Branch (X g i k : ZFSet.{u}) := ZFSet.pair (ZFSet.pair g i) k ∈ X

/-- The initial-segment tables are translates. -/
def MovesRows (O C X Z g : ZFSet.{u}) :=
  ∀ h ∈ C, ∀ i ∈ O, ∀ k ∈ ZFSet.omega, Branch X h i k ↔ Branch Z (mix h g) i k

theorem MovesRows.symm (e : MovesRows O C X Z g) (hc : Blocks O C) (hg : g ∈ C) :
    MovesRows O C Z X g :=
  fun _ hj i hi k hk ↦ by simpa only [mix_cancel] using (e _ (hc.add hj hg) i hi k hk).symm

/-- Row labels that agree give the same codes for the initial segments. -/
def Reads (O C X : ZFSet.{u}) :=
  ∀ g ∈ C, ∀ h ∈ C, ∀ i ∈ O, Agree i g h → ∀ k ∈ ZFSet.omega, Branch X g i k ↔ Branch X h i k

/-- A choice of a number in the factor containing `g`. -/
def Picks (O C R a g k : ZFSet.{u}) :=
  ∃ h ∈ C, Together O C R g h ∧ ZFSet.pair h k ∈ a

/-- A number forbidden by an active promise in the factor containing `g`. -/
def Bans (O C R X b g k : ZFSet.{u}) :=
  ∃ h ∈ C, Together O C R g h ∧ ∃ i ∈ O, ZFSet.pair h i ∈ b ∧ Sign R h i ∧ Branch X h i k

/-- The order on the two finite sets of entries. -/
def Le (O C R X a b c d : ZFSet.{u}) :=
  ∀ g ∈ C, ∀ k ∈ ZFSet.omega,
    (Picks O C R c g k → Picks O C R a g k) ∧
    (Bans O C R X d g k → Bans O C R X b g k) ∧
    (Picks O C R a g k → Bans O C R X d g k → Picks O C R c g k)

theorem Le.refl (O C R X a b : ZFSet.{u}) : Le O C R X a b a b :=
  fun _ _ _ _ ↦ ⟨id, id, fun h _ ↦ h⟩

theorem Le.trans {e f : ZFSet.{u}} (u : Le O C R X a b c d) (v : Le O C R X c d e f) :
    Le O C R X a b e f := by
  intro g hg k hk
  obtain ⟨h₁, h₂, h₃⟩ := u _ hg _ hk
  obtain ⟨h₄, h₅, h₆⟩ := v _ hg _ hk
  exact ⟨h₁ ∘ h₄, h₂ ∘ h₅, fun hp hb ↦ h₆ (h₃ hp (h₅ hb)) hb⟩

theorem not_picks_empty : ¬ Picks O C R ∅ g k := by
  rintro ⟨_, -, -, h⟩
  exact ZFSet.notMem_empty _ h

theorem not_bans_empty : ¬ Bans O C R X ∅ g k := by
  rintro ⟨_, -, -, _, -, h, -⟩
  exact ZFSet.notMem_empty _ h

theorem Le.top (O C R X a b : ZFSet.{u}) : Le O C R X a b ∅ ∅ :=
  fun _ _ _ _ ↦ ⟨fun h ↦ (not_picks_empty h).elim, fun h ↦ (not_bans_empty h).elim,
    fun _ h ↦ (not_bans_empty h).elim⟩

theorem Picks.mono (hu : Picks O C R a g k) (e : a ⊆ b) : Picks O C R b g k := by
  obtain ⟨h, hh, hf, ha⟩ := hu
  exact ⟨h, hh, hf, e ha⟩

theorem Bans.mono (hu : Bans O C R X a g k) (e : a ⊆ b) : Bans O C R X b g k := by
  obtain ⟨h, hh, hf, i, hi, ha, hx⟩ := hu
  exact ⟨h, hh, hf, i, hi, e ha, hx⟩

theorem picks_union : Picks O C R (a ∪ b) g k ↔ Picks O C R a g k ∨ Picks O C R b g k := by
  constructor
  · rintro ⟨h, hh, hf, ha⟩
    exact (ZFSet.mem_union.mp ha).imp (fun h' ↦ ⟨h, hh, hf, h'⟩) (fun h' ↦ ⟨h, hh, hf, h'⟩)
  exact fun u ↦ u.elim (fun e ↦ e.mono fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
    (fun e ↦ e.mono fun _ h ↦ ZFSet.mem_union.mpr (.inr h))

theorem bans_union :
    Bans O C R X (a ∪ b) g k ↔ Bans O C R X a g k ∨ Bans O C R X b g k := by
  constructor
  · rintro ⟨h, hh, hf, i, hi, ha, e⟩
    exact (ZFSet.mem_union.mp ha).imp (fun h' ↦ ⟨h, hh, hf, i, hi, h', e⟩)
      (fun h' ↦ ⟨h, hh, hf, i, hi, h', e⟩)
  exact fun u ↦ u.elim (fun e ↦ e.mono fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
    (fun e ↦ e.mono fun _ h ↦ ZFSet.mem_union.mpr (.inr h))

theorem Picks.change (hp : Picks O C R a g k) (hc : Blocks O C) (he : Together O C R h g) :
    Picks O C R a h k := by
  obtain ⟨v, hv, e, ha⟩ := hp
  exact ⟨v, hv, hc.chain he e, ha⟩

theorem Bans.change (hp : Bans O C R X b g k) (hc : Blocks O C) (he : Together O C R h g) :
    Bans O C R X b h k := by
  obtain ⟨v, hv, e, ha⟩ := hp
  exact ⟨v, hv, hc.chain he e, ha⟩

/-- If neither side adds a number banned by the other, the union extends both. -/
theorem Le.join
    (e₁ : ∀ g ∈ C, ∀ k ∈ ZFSet.omega,
      Picks O C R c g k → Bans O C R X b g k → Picks O C R a g k)
    (e₂ : ∀ g ∈ C, ∀ k ∈ ZFSet.omega,
      Picks O C R a g k → Bans O C R X d g k → Picks O C R c g k) :
    Le O C R X (a ∪ c) (b ∪ d) a b ∧ Le O C R X (a ∪ c) (b ∪ d) c d := by
  constructor
  · exact fun g hg k hk ↦ ⟨fun h ↦ picks_union.mpr (.inl h), fun h ↦ bans_union.mpr (.inl h),
      fun h v ↦ (picks_union.mp h).elim id fun h ↦ e₁ g hg k hk h v⟩
  exact fun g hg k hk ↦ ⟨fun h ↦ picks_union.mpr (.inr h), fun h ↦ bans_union.mpr (.inr h),
    fun h v ↦ (picks_union.mp h).elim (fun h ↦ e₂ g hg k hk h v) id⟩

/-- Adding a new promise always gives an extension. -/
theorem Le.promise (O C R X a b g i : ZFSet.{u}) :
    Le O C R X a (insert (ZFSet.pair g i) b) a b :=
  fun _ _ _ _ ↦ ⟨id, fun h ↦ h.mono fun _ h' ↦ ZFSet.mem_insert_of_mem _ h', fun h _ ↦ h⟩

/-- A number not banned in its factor may be selected. -/
theorem Le.pick (hc : Blocks O C) (a : ZFSet.{u}) (hn : ¬ Bans O C R X b g k) :
    Le O C R X (insert (ZFSet.pair g k) a) b a b := by
  refine fun h _ i _ ↦ ⟨fun e ↦ e.mono fun _ h' ↦ ZFSet.mem_insert_of_mem _ h', id, ?_⟩
  rintro ⟨u, hu, he, hx⟩ hb
  rcases ZFSet.mem_insert_iff.mp hx with e | e
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact (hn (hb.change hc he.symm)).elim
  exact ⟨_, hu, he, e⟩

end TopologyByExample.Forcing.MixedTower.Orbit
