/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.CCC
public import TopologyByExample.Forcing.CohenSymmetry.Rename

/-!
# Compatibility under partial renamings

An assignment agreeing with a condition can be added to it. By copying
the part of an extension on the specified coordinates, predensity of a
witness set transfers along a partial renaming.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ p q a b : ZFSet.{u}}
  {R : ZFSet.{u} → ZFSet.{u} → Prop} (hk : κ ∈ M)

/-- Agreement of compatible conditions on their common coordinates. -/
theorem compatible_bits (h : (cohenPoset M κ hk).Compat p q)
    {i m u v : ZFSet.{u}} (hu : Bit p i m u) (hv : Bit q i m v) : u = v := by
  obtain ⟨r, hr, hrp, hrq⟩ := h
  exact bit_unique hk hr (((cohenPoset_le_iff hk).mp hrp).2.2 hu)
    (((cohenPoset_le_iff hk).mp hrq).2.2 hv)

/-- The bit criterion for compatibility. -/
theorem compatible_of_bits (hp : p ∈ (cohenPoset M κ hk).P) (hq : q ∈ (cohenPoset M κ hk).P)
    (h : ∀ i m u v, Bit p i m u → Bit q i m v → u = v) :
    (cohenPoset M κ hk).Compat p q := by
  apply cohenPoset_union_compat hk hp hq
  intro x y z hy hz
  have hx := (ZFSet.pair_mem_prod.mp (((mem_cohenPoset_P hk).mp hp).2.1 hy)).1
  obtain ⟨i, _, m, _, rfl⟩ := ZFSet.mem_prod.mp hx
  exact h i m y z hy hz

/-- Copy the assignments along R into an extension of the target condition. -/
theorem Renaming.copy (hr : Renaming κ R) (hp : p ∈ (cohenPoset M κ hk).P)
    (hq : q ∈ (cohenPoset M κ hk).P) (h : Agree R p q) :
    ∃ r ∈ (cohenPoset M κ hk).P, (cohenPoset M κ hk).Le r q ∧ Copies R p r := by
  obtain ⟨s, hs, hs'⟩ := hr.image hk hp
  have hcomp := compatible_of_bits hk hs hq (by
    intro j m u v hu hv
    obtain ⟨i, hij, hi⟩ := (hs' j m u).mp hu
    exact h i j hij m u v hi hv)
  obtain ⟨r, hr, hrs, hrq⟩ := hcomp
  exact ⟨r, hr, hrq, fun i j hij m u hu ↦
    ((cohenPoset_le_iff hk).mp hrs).2.2 ((hs' j m u).mpr ⟨i, hij, hu⟩)⟩

/-- Every bit of the second condition is accounted for by a corresponding
bit of the first. -/
def Traced (R : ZFSet.{u} → ZFSet.{u} → Prop) (p q : ZFSet.{u}) : Prop :=
  ∀ j m u, Bit q j m u → ∃ i, R i j ∧ Bit p i m u

/-- Transport between sets of witnesses, in one direction. -/
def Transfers (R : ZFSet.{u} → ZFSet.{u} → Prop) (A B : ZFSet.{u}) : Prop :=
  ∀ p ∈ A, ∃ q ∈ B, Traced R p q

/-- A condition permitting no conflict after copying is compatible with
any witness traced to a compatible witness on the source. -/
theorem Traced.compat (h : Traced R a b) (hb : b ∈ (cohenPoset M κ hk).P)
    (hq : q ∈ (cohenPoset M κ hk).P) (hc : Copies (fun j i ↦ R i j) q p)
    (ha : (cohenPoset M κ hk).Compat p a) : (cohenPoset M κ hk).Compat q b := by
  apply compatible_of_bits hk hq hb
  intro j m u v hu hv
  obtain ⟨i, hij, hi⟩ := h j m v hv
  exact compatible_bits hk ha (hc j i hij m u hu) hi

/-- Every extension of p is compatible with a witness in A. -/
def PredenseAt (P : ForcingPoset M) (p A : ZFSet.{u}) : Prop :=
  ∀ q ∈ P.P, P.Le q p → ∃ a ∈ A, P.Compat q a

/-- Predensity transfers along a partial bijection when the source assignments
on its domain have already been copied to the target. -/
theorem Transfers.predense {A B : ZFSet.{u}} (h : Transfers R A B)
    (hr : Renaming κ R) (hb : B ⊆ (cohenPoset M κ hk).P)
    (hp : p ∈ (cohenPoset M κ hk).P) (hc : Copies R p q)
    (hd : PredenseAt (cohenPoset M κ hk) p A) : PredenseAt (cohenPoset M κ hk) q B := by
  intro s hs hsq
  have hag : Agree (fun j i ↦ R i j) s p := by
    intro j i hij m u v hu hv
    exact bit_unique hk hs hu (((cohenPoset_le_iff hk).mp hsq).2.2 (hc i j hij m v hv))
  obtain ⟨t, ht, htp, hcopy⟩ := hr.symm.copy hk hs hp hag
  obtain ⟨a, ha, hta⟩ := hd t ht htp
  obtain ⟨b, hB, htrace⟩ := h a ha
  exact ⟨b, hB, htrace.compat hk (hb hB) hs hcopy hta⟩

end TopologyByExample.Forcing.CohenSymmetry
