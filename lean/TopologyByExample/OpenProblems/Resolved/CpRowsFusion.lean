/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CpRowsRows
import Mathlib.Order.Ideal

/-!
# Extending Cantor addresses past a guessed cover

We meet countably many requirements by the Rasiowa–Sikorski lemma. Each one
preserves a finite cylinder witnessing membership in the guessed open cover.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.DiamondCp

attribute [local instance] levelOrderBot

/-- A cylinder in the Boolean cube. -/
abbrev Box := Finset (Col × Bool)

/-- A finite test from the family succeeds strictly below level b. -/
def Hit (b : Level) (U : Set Box) (w : Col → Bool) : Prop :=
  ∃ F ∈ U, ∀ z ∈ F, z.1.1 < b ∧ w z.1 = z.2

/-- Append a Boolean observation of the new addresses. -/
def appendTest (r : Level) (u : Col → Bool) (t : Test) (g : Col → Bits) (x : Col) :=
  if x.1 ≤ r then u x else t.val (g x)

/-- At every earlier level the proposed addresses are coherent. -/
def Coherent (G : System) (b : Level) : Prop :=
  ∀ d < b, ∀ c < d, Fits G c (G d)

/-- If the earlier rows are covered, appending any test keeps a witness below b. -/
def Seal (G : System) (b : Level) (U : Set Box) (g : Col → Bits) : Prop :=
  (∀ d < b, ∀ u ∈ rows G d, Hit b U u) →
    ∀ r < b, ∀ u ∈ rows G r, ∀ t : Test, Hit b U (appendTest r u t g)

private structure Part (G : System) (b : Level) where
  d : Level
  lt : d < b
  g : Col → Bits
  fits : ∀ c ≤ d, Fits G c g

variable {G : System} {b : Level} {U : Set Box}

private instance : Preorder (Part G b) where
  le p q := p.d ≤ q.d ∧ ∀ x : Col, x.1 ≤ p.d → q.g x = p.g x
  le_refl _ := ⟨le_rfl, fun _ _ ↦ rfl⟩
  le_trans _ _ _ h k :=
    ⟨h.1.trans k.1, fun x hx ↦ (k.2 x (hx.trans h.1)).trans (h.2 x hx)⟩

private theorem fits_self (G : System) (d : Level) : Fits G d (G d) :=
  ⟨id, continuous_id, surjective_id, ⊥, (bot_le : ⊥ ≤ d).lt_or_eq.elim
    Or.inl (fun e ↦ .inr e.symm), fun _ _ _ ↦ rfl⟩

private theorem Part.extend (h : Coherent G b) (p : Part G b) (d : Level) (hd : d < b)
    (F : Box) (s : Bits) :
    ∃ q : Part G b, p ≤ q ∧ d ≤ q.d ∧ ∀ z ∈ F, p.d < z.1.1 → q.g z.1 = s := by
  classical
  let a := max p.d d
  obtain ⟨H, hc, hs, he⟩ := collapse (F.image fun z ↦ G a z.1) s
  let g : Col → Bits := fun x ↦ if x.1 ≤ p.d then p.g x else H (G a x)
  have ha : a < b := max_lt p.lt hd
  have hg (c : Level) (hca : c ≤ a) : Fits G c g := by
    rcases le_or_gt c p.d with hl | hl
    · obtain ⟨K, hk, hk', hkx⟩ := p.fits c hl
      exact ⟨K, hk, hk', hkx.mono fun x hx hxe ↦ (ite_eq_left (hx.trans hl)).trans hxe⟩
    have ft : Fits G c (G a) := hca.lt_or_eq.elim (h a ha c) (fun e ↦ e ▸ fits_self G a)
    obtain ⟨K, hk, hk', hkx⟩ := ft
    exact ⟨H ∘ K, hc.comp hk, hs.comp hk', (hkx.and (near_gt hl)).mono
      fun _ _ hx ↦ (ite_eq_right hx.2.not_ge).trans (congrArg H hx.1)⟩
  exact ⟨⟨a, ha, g, hg⟩, ⟨le_max_left _ _, fun _ hx ↦ ite_eq_left hx⟩,
    le_max_right _ _, fun z hz hz' ↦ (ite_eq_right hz'.not_ge).trans
      (he _ (Finset.mem_image_of_mem (fun z ↦ G a z.1) hz))⟩

private theorem Part.enlarge (h : Coherent G b) (p : Part G b) (r : Iio b) :
    ∃ q ≥ p, r.val ≤ q.d := by
  obtain ⟨q, hq, hr, _⟩ := p.extend h _ r.prop ∅ (fun _ ↦ false)
  exact ⟨q, hq, hr⟩

private theorem Part.valid (p : Part G b) {r : Level} {u : Col → Bool}
    (hu : u ∈ rows G r) (t : Test) :
    cut p.d (appendTest r u t p.g) ∈ rows G p.d := by
  apply cut_mem
  intro c hc
  rcases le_or_gt c r with h | h
  · obtain ⟨v, hv⟩ := hu.1 c h
    exact ⟨v, hv.mono fun x hx e ↦ (ite_eq_left (hx.trans h)).trans e⟩
  obtain ⟨v, hv⟩ := (p.fits c hc).test t
  exact ⟨v, (hv.and (near_gt h)).mono fun _ _ hx ↦ (ite_eq_right hx.2.not_ge).trans hx.1⟩

private theorem Part.meet (h : Coherent G b) (p : Part G b) (r : Iio b)
    (u : rows G r.val) (t : Test) :
    ∃ q ≥ p, ∀ g : Col → Bits, (∀ x : Col, x.1 ≤ q.d → g x = q.g x) →
      (∀ d < b, ∀ v ∈ rows G d, Hit b U v) → Hit b U (appendTest r.val u.val t g) := by
  classical
  by_cases hcov : ∀ d < b, ∀ v ∈ rows G d, Hit b U v
  · obtain ⟨p', hp, hr⟩ := p.enlarge h r
    obtain ⟨F, hF, hw⟩ := hcov _ p'.lt _ (p'.valid u.prop t)
    obtain ⟨s, hs⟩ := t.prop.2 false
    let d := F.sup (fun z ↦ z.1.1)
    have hd : d < b := (Finset.sup_lt_iff (bot_le.trans_lt p.lt)).mpr fun z hz ↦ (hw z hz).1
    obtain ⟨q, hq, hdq, he⟩ := p'.extend h d hd F s
    refine ⟨q, hp.trans hq, fun g hg _ ↦ ⟨F, hF, fun z hz ↦ ⟨(hw z hz).1, ?_⟩⟩⟩
    have hle : z.1.1 ≤ d := Finset.le_sup (f := fun z ↦ z.1.1) hz
    rw [← (hw z hz).2]
    rcases le_or_gt z.1.1 p'.d with hl | hl
    · simp only [cut, hl, ↓reduceIte, appendTest, hg _ (hle.trans hdq), hq.2 _ hl]
    · simp only [cut, hl.not_ge, ↓reduceIte, appendTest, (hr.trans_lt hl).not_ge,
        hg _ (hle.trans hdq), he z hz hl, hs]
  · exact ⟨p, le_rfl, fun _ _ hc ↦ (hcov hc).elim⟩

private abbrev Task (G : System) (b : Level) :=
  Iio b ⊕ (Σ r : Iio b, rows G r.val × Test)

private def demand (h : Coherent G b) (U : Set Box) : Task G b → Cofinal (Part G b)
  | .inl r => ⟨{q | r.val ≤ q.d}, fun p ↦ by
      obtain ⟨q, hq, hr⟩ := p.enlarge h r
      exact ⟨q, hr, hq⟩⟩
  | .inr ⟨r, u, t⟩ => ⟨{q | ∀ g : Col → Bits, (∀ x : Col, x.1 ≤ q.d → g x = q.g x) →
      (∀ d < b, ∀ v ∈ rows G d, Hit b U v) → Hit b U (appendTest r.val u.val t g)},
      fun p ↦ by
        obtain ⟨q, hq, hr⟩ := p.meet (U := U) h r u t
        exact ⟨q, hr, hq⟩⟩

/-- One step of the tower construction. -/
theorem fuse (h : Coherent G b) (U : Set Box) :
    ∃ g : Col → Bits, (∀ x, x.1 = b → g x = x.2) ∧
      (∀ c < b, Fits G c g) ∧ Seal G b U g := by
  classical
  rcases (bot_le : ⊥ ≤ b).eq_or_lt with hb | hb
  · subst b
    exact ⟨Prod.snd, fun _ _ ↦ rfl, fun _ hc ↦ (not_lt_bot hc).elim,
      fun _ _ hc ↦ (not_lt_bot hc).elim⟩
  have : ∀ r : Iio b, Countable (rows G r.val) := fun r ↦ (countable_rows G r.val).to_subtype
  let := Encodable.ofCountable (Task G b)
  let p : Part G b := ⟨⊥, hb, G ⊥, fun c hc ↦ by rw [le_bot_iff.mp hc]; exact fits_self G ⊥⟩
  let I := idealOfCofinals p (demand h U)
  have meet (i : Task G b) : ∃ q ∈ I, q ∈ demand h U i := by
    obtain ⟨q, hq, hq'⟩ := cofinal_meets_idealOfCofinals p (demand h U) i
    exact ⟨q, hq', hq⟩
  have full (r : Iio b) : ∃ q ∈ I, r.val ≤ q.d := meet (.inl r)
  choose q hq hr using full
  let g (x : Col) := if hx : x.1 < b then (q ⟨x.1, hx⟩).g x else x.2
  have he (v : Part G b) (hv : v ∈ I) (x : Col) (hx : x.1 ≤ v.d) : g x = v.g x := by
    have hl := hx.trans_lt v.lt
    obtain ⟨w, _, h1, h2⟩ := I.isIdeal.Directed _ (hq ⟨x.1, hl⟩) _ hv
    exact (dite_eq_left hl).trans ((h1.2 x (hr _)).symm.trans (h2.2 x hx))
  refine ⟨g, fun _ hx ↦ dite_eq_right (not_lt_of_ge hx.ge), fun c hc ↦ ?_, ?_⟩
  · obtain ⟨H, hH, hs, hn⟩ := (q ⟨c, hc⟩).fits c (hr _)
    exact ⟨H, hH, hs, hn.mono fun x hx ex ↦
      (he _ (hq ⟨c, hc⟩) x (hx.trans (hr _))).trans ex⟩
  · intro hcov r hbr u hu t
    obtain ⟨v, hv, hv'⟩ := meet (.inr ⟨⟨r, hbr⟩, ⟨u, hu⟩, t⟩)
    exact hv' g (he v hv) hcov

end TopologyByExample.OpenProblems.Resolved.DiamondCp
