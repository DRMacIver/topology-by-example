/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Base.Limit

/-!
# Recursion on measurable schemes

Code positive subsets of the letters by a set of the model. Then the finite
intersection requirement can be imposed internally, so the chain meeting
the relevant dense sets also belongs to the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Capture

open TransitiveModel

namespace Trace

variable {S B A x y Y : ZFSet.{u}}

variable {V : Set ZFSet.{u}} {X p q t a z : ZFSet.{u}}
variable {P : (ZFSet.{u} → Prop) → Prop} {Γ Δ E : ZFSet.{u} → ZFSet.{u} → Prop}
variable {C g b I J : ZFSet.{u}} [TransitiveModel V]

/-- A set coding positivity for all predicates with internal extension on the alphabet. -/
structure Presents (V : Set ZFSet.{u}) (P : (ZFSet.{u} → Prop) → Prop) (I : ZFSet.{u})
    (Y : ZFSet.{u} := ZFSet.omega) : Prop where
  /-- The positive sets are collected inside the model. -/
  mem : I ∈ V
  /-- A predicate with internal trace is positive just when its trace is listed. -/
  iff : ∀ R, ZFSet.sep R Y ∈ V → (P R ↔ ZFSet.sep R Y ∈ I)

/-- Refinement is definable over the model. -/
theorem stronger_def (hs : S ∈ V) (hY : Y ∈ V) : Definable2 V fun b g ↦ Stronger S b g Y := by
  unfold Stronger Refines row
  zfdef

private def Valid (S X I Y g : ZFSet.{u}) : Prop :=
  ∀ t ∈ S, t ∉ X → ∃ d ∈ I, d ⊆ Y ∧ ∀ l ∈ Y, l ∈ d ↔ ∀ u ∈ t, row g u l

private theorem valid_iff (F : Frame V S X B) (hs : Stored V S B) (hi : Presents V P I Y)
    (hY : Y ∈ V) (hg : g ∈ B) : Valid S X I Y g ↔ Scheme S B P (row g) := by
  have hgV := trans hs.tests hg
  constructor
  · intro h
    refine ⟨binary_row F.alg hg, fun t ht ↦ ?_⟩
    have ht' := ht.mem F.alg.toDomain
    obtain ⟨d, hd, hdY, he⟩ := h t ht' ((F.small ht').mp ht)
    have heq : ZFSet.sep (fun l ↦ ∀ u ∈ t, row g u l) Y = d := by
      ext l
      rw [ZFSet.mem_sep]
      exact ⟨fun hx ↦ (he l hx.1).mpr hx.2, fun hx ↦ ⟨hdY hx, (he l (hdY hx)).mp hx⟩⟩
    exact (hi.iff _ (heq ▸ trans hi.mem hd)).mpr (heq ▸ hd)
  · intro h t ht ht'
    have htV := trans hs.domain ht
    have hd : ZFSet.sep (fun l ↦ ∀ u ∈ t, row g u l) Y ∈ V :=
      sep_mem_of_definable (by unfold row; zfdef) hY
    exact ⟨_, (hi.iff _ hd).mp (h.joint t ((F.small ht).mpr ht')), ZFSet.sep_subset,
      fun _ hl ↦ ZFSet.mem_sep.trans (and_iff_right hl)⟩

/-- Internally meet any family of at most ℵ₁ dense requirements below a starting scheme. -/
theorem recursion (F : Frame V S X B) (hs : Stored V S B) (hP : Positive S B P Y)
    (hi : Presents V P I Y) (hΓ : Scheme S B P Γ) (hJ : J ∈ V)
    (hj : HasInjectionIn V J (aleph1In V)) (hd : Definable2 V Δ) :
    ∃ C ∈ V, Chain S B P C Y ∧ (∀ g ∈ C, Refines S (row g) Γ Y) ∧
      ∀ j ∈ J, (∀ g ∈ B, Scheme S B P (row g) → ∃ b ∈ B, Scheme S B P (row b) ∧
        Stronger S b g Y ∧ Δ j b) → ∃ b ∈ C, Δ j b := by
  let g₀ := code S Γ
  have hg₀ : g₀ ∈ B := hΓ.test.test
  obtain ⟨h₀, h₁, -⟩ := hΓ.code F.alg hP
  let A := ZFSet.sep (fun g ↦ Valid S X I Y g ∧ Stronger S g g₀ Y) B
  have hY := trans hs.tests hP.letters
  have hL := stronger_def hs.domain hY
  have hA : A ∈ V := by
    have hS := hs.domain
    have hX := trans hs.tests F.vertices
    have hI := hi.mem
    have hg := trans hs.tests hg₀
    exact sep_mem_of_definable (by unfold Valid row; zfdef [hL]) hs.tests
  have hm {g} : g ∈ A ↔ g ∈ B ∧ Scheme S B P (row g) ∧ Stronger S g g₀ Y :=
    ZFSet.mem_sep.trans (and_congr_right fun hg ↦ and_congr_left fun _ ↦ valid_iff F hs hi hY hg)
  have hrefl (g) : Stronger S g g Y := fun u hu ↦ ⟨u, hu, fun _ _ ↦ id⟩
  have hinit : g₀ ∈ A := hm.mpr ⟨hg₀, h₀, hrefl _⟩
  have hclose (U) (hu : U ∈ V) (hu' : U ⊆ A) (hcnt : IsCountableIn V U)
      (hl : Comparable (fun b g ↦ Stronger S b g Y) U) : ∃ b ∈ A, ∀ g ∈ U, Stronger S b g Y := by
    rcases ZFSet.eq_empty_or_nonempty U with rfl | ⟨g, hg⟩
    · exact ⟨g₀, hinit, by simp⟩
    have hc : Chain S B P U Y := ⟨fun _ h ↦ (hm.mp (hu' h)).1,
      fun _ h ↦ (hm.mp (hu' h)).2.1, hl, g, hg⟩
    obtain ⟨b, hb, hb', hh⟩ := hc.limit F.alg hs hP hu hcnt
    exact ⟨b, hm.mpr ⟨hb, hb', Refines.trans (hh g hg) (hm.mp (hu' hg)).2.2⟩, hh⟩
  obtain ⟨C, hC, hsub, hcmp, hne, hmeet⟩ := meeting hA hinit hL (fun _ _ ↦ hrefl _)
    (fun _ _ _ _ _ _ ↦ Refines.trans) hclose hJ hj hd
  refine ⟨C, hC, ⟨fun _ h ↦ (hm.mp (hsub h)).1, fun _ h ↦ (hm.mp (hsub h)).2.1,
    hcmp, hne⟩, fun _ h ↦ Refines.trans (hm.mp (hsub h)).2.2 h₁, ?_⟩
  intro j hj hdense
  refine hmeet j hj fun g hg ↦ ?_
  obtain ⟨hg, hg', hh⟩ := hm.mp hg
  obtain ⟨b, hb, hb', hbg, hd⟩ := hdense g hg hg'
  exact ⟨b, hm.mpr ⟨hb, hb', Refines.trans hbg hh⟩, hbg, hd⟩

end Trace

end TopologyByExample.Forcing.Capture
