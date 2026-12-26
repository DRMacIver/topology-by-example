/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Station

/-!
# Sign commitments at a level

The commitment for a variable handles moving germs. For constant
germs the conclusion follows by equality. The numerical commitment
implies convergence to zero for a diffuse field.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

universe u

open TransitiveModel PartitionForcing Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S X B : ZFSet.{u}}

open Germ Program CaptureGuides Levels Filter Walsh

namespace Station

variable {α β U W f g x y z t a b u v j i l δ Z Y e : ZFSet.{u}}
  {F : ZFSet.{u} → ℕ → ℕ → Series ℕ} {d : ℕ} {C : ℝ}
  (p : Station V S X B)


/-- The pool has no labels bearing the new tag. -/
def Clear (W : ZFSet.{u}) := ∀ z ∈ W, ¬ HasTag p.k z

theorem label_range (hf : Array S B f) (hx : x ∈ S) (hz : z ∈ S)
    (hl : p.Label f x z) (hw : ∀ i, seq f x i ∈ W) :
    z ∈ W ∨ HasTag p.k z := by
  rcases hl with h | ⟨-, h⟩
  · obtain ⟨i, rfl⟩ := (p.fixed_spec hf hx hz h).exists
    exact .inl (hw _)
  exact .inr h.hasTag

/-- Arrays only need to avoid the new tag on a filter set.
This permits extending a partial array by any default. -/
theorem label_eq_iff (hf : Array S B f) (hg : Array S B g) (hx : x ∈ S)
    (hy : y ∈ S) (hz : z ∈ S) (ha : a ∈ S) (hf' : p.Label f x z) (hg' : p.Label g y a)
    (hfc : ∀ᶠ i in p.filter, ¬ HasTag p.k (seq f x i))
    (hgc : ∀ᶠ i in p.filter, ¬ HasTag p.k (seq g y i)) :
    z = a ↔ ∀ᶠ i in p.filter, seq f x i = seq g y i := by
  refine ⟨?_, p.same_label hf hg hx hy hz ha hf' hg'⟩
  rintro rfl
  have h := p.book.same_of_tagged (p.avail hf) (p.avail hg) hx hy hz
    (fun h ↦ by
      obtain ⟨i, he, hi⟩ := ((p.fixed_spec hf hx hz h).and hfc).exists
      exact he ▸ hi)
    (fun h ↦ by
      obtain ⟨i, he, hi⟩ := ((p.fixed_spec hg hy hz h).and hgc).exists
      exact he ▸ hi) hf' hg'
  exact (roll_iff p.ultra (fun _ ↦ Iff.rfl)).mpr ((p.same_iff hf hg hx hy).mp h)

/-- Comparison to a constant outside the new tag. -/
theorem label_const_iff (hf : Array S B f) (hx : x ∈ S) (hz : z ∈ S) (ha : a ∈ S)
    (hl : p.Label f x z) (hc : ¬ HasTag p.k a) :
    z = a ↔ ∀ᶠ i in p.filter, seq f x i = a := by
  refine ⟨?_, fun h ↦ (p.unique hf hx).unique ⟨hz, hl⟩ ⟨ha, p.constant hf hx ha h⟩⟩
  rintro rfl
  exact p.fixed_spec hf hx hz (hl.resolve_right fun h ↦ hc h.2.hasTag)

theorem identify (hf : Array S B f) (hg : Array S B g) (hx : x ∈ S)
    (hy : y ∈ S) (hz : z ∈ S) (hf' : p.Label f x z) (hg' : p.Label g y z)
    (hs : p.Clear W) (hf'' : ∀ i, seq f x i ∈ W) (hg'' : ∀ i, seq g y i ∈ W) :
    ∀ᶠ i in p.filter, seq f x i = seq g y i :=
  (p.label_eq_iff hf hg hx hy hz hz hf' hg'
    (Eventually.of_forall fun i ↦ hs _ (hf'' i))
    (Eventually.of_forall fun i ↦ hs _ (hg'' i))).mp rfl

theorem holds (h : p.Good δ W Z) (hf : Array S B f) (hx : x ∈ S)
    (hz : z ∈ S) (hl : p.Label f x z)
    (hw : ∀ i, seq f x i ∈ W) (ha : p.Available δ f) :
    ∀ᶠ i in p.filter, seq f x i ∈ Z ↔ z ∈ Z := by
  obtain ⟨hW, hZ, N, q, Y, -, hp, hh⟩ := h
  by_cases hm : Moving S p.Q (p.key f) x
  · have hi : Inside W (p.key f) x := by
      intro l h
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp h
      rw [key, array, unpack_pair]
      exact hw i
    have hw' : Wanted S p.A p.E p.Q p.s p.w p.c p.k Z (p.key f) x ↔ z ∈ Z := by
      refine ⟨?_, fun h ↦ ⟨_, h, hl⟩⟩
      rintro ⟨a, ha, hh⟩
      exact (p.unique hf hx).unique ⟨p.frame.alg.sub hZ ha, hh⟩ ⟨hz, hl⟩ ▸ ha
    have h₀ := (hh _ (p.avail hf) ha _ hW hp).1 _ hx
    change Large (apply p.D (height (p.key f))) _ at h₀
    rw [show height (p.key f) = p.level by rw [Levels.height, key, unpack_pair]] at h₀
    refine (roll_iff p.ultra (q := fun l ↦ atLetter f x l ∈ Z ↔ z ∈ Z)
      (fun _ ↦ Iff.rfl)).mpr ?_
    refine p.ultra.mono h₀ fun l _ h' ↦ ?_
    have he := (h' hi hm).trans hw'
    simpa only [key, array, unpack_pair] using he
  obtain ⟨a, ha, he⟩ := not_not.mp hm
  obtain rfl := (p.unique hf hx).unique ⟨ha, .inl he⟩ ⟨hz, hl⟩
  exact (p.fixed_spec hf hx ha he).mono fun _ he ↦ by rw [he]

theorem vanishes (h : p.Good δ W Z) (hv : Basis S B W v) (ht : t ∈ S)
    (ha : p.Available δ v) (he : p.Known δ e)
    {R : ℕ → Series ℕ} (hr : ∀ i, series e (joinArg t i) = R i)
    (hw : ∀ᶠ i in p.filter, Weight (R i) d C) (hd : Diffuse p.filter R) :
    ∀ ε > 0, ∀ᶠ i in p.filter, |value (R i) (signs Z v t)| < ε := by
  obtain ⟨hW, -, N, q, Y, hn, hp, hh⟩ := h
  obtain ⟨hm, hδ⟩ := mem_early.mp he
  have hv' : Spread S W (array (p.key v)) := by
    rw [key, array, unpack_pair]
    exact (spread_iff hv.toArray).mpr hv
  obtain ⟨d', hd'⟩ := exists_nat_gt C
  let b := max d d'
  have hb : C ≤ (b : ℝ) := hd'.le.trans (by exact_mod_cast (le_max_right d d'))
  have hh' := (hh _ (p.avail hv.toArray) ha _ hW hp).2 hv' e hm hδ _ (zfNat_mem_omega b)
  simp only [array, Levels.height, unpack_pair] at hh'
  have hs : Valid N q (apply p.D p.level) e t (zfNat b) := by
    constructor
    · refine (roll_iff p.ultra (p := fun i ↦ Weight (R i) b b) ?_).mp
        (hw.mono fun _ h ↦ h.mono (le_max_left ..) hb)
      intro i
      rw [hn.bounded, ← hr]
      rfl
    intro m hm'
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hm'
    refine (roll_iff p.ultra (p := fun i ↦ ∀ s, |R i s| ≤ threshold n) ?_).mp
      ((hd _ (threshold_pos n)).mono fun _ h s ↦ (h s).le)
    intro i
    rw [hn.faint, ← hr]
    rfl
  intro ε hε
  obtain ⟨n, hlt⟩ := (threshold_zero.eventually_lt_const hε).exists
  have hp' := p.ultra.mono (hh' _ (zfNat_mem_omega n) _ ht) fun _ _ h ↦ h hs
  refine Eventually.mono (f := p.filter)
    ((roll_iff p.ultra (p := fun i ↦ |value (R i) (signs Z v t)| < threshold n) ?_).mpr hp')
    fun _ h ↦ h.trans hlt
  intro i
  rw [hn.pass, ← hr]
  rfl

end Station

end TopologyByExample.Forcing.CaptureSmall
