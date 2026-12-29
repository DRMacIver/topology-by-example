/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Malykhin.Cover
public import TopologyByExample.OpenProblems.Resolved.Malykhin.Split

/-!
# Two tests at a successor stage

One test is narrowness for the first family with the complement of A
adjoined to each row. The other is a tail intersection property for
the second family, tested on sets meeting each of a family of pairs.
The two tests preclude both alternatives of the extraction clause.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Malykhin

open TransitiveModel Hechler Avoid

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {I O R e H D C f X Y Z s t p q r a b z u v k i j m φ ψ : ZFSet.{u}}

variable {A L T E : ZFSet.{u}}

/-- The two conclusions to preserve as the iteration continues. -/
def Defeats (V : Set ZFSet.{u}) (O D C f A : ZFSet.{u}) : Prop :=
  A ∈ V ∧ A ⊆ ZFSet.omega ∧ f ∈ V ∧
  (∃ L ∈ V, Rows L O D ∧ Tower.Narrow V (enlarged O L A) O) ∧
    ∃ T ∈ V, Rows T O C ∧ ∀ X ∈ V, X ⊆ ZFSet.omega → Meets A f X →
      ∃ ξ ∈ O, ∀ η ∈ O, ξ ∈ η → Tower.Hits T η (· ∈ X)

/-- A generic coordinate realizing the prepared order passes both tests. -/
theorem defeat {U : Set ZFSet.{u}} [TransitiveModel U]
    (ho : O = aleph1In V) (hv : V ⊆ U) (hh : H ∈ U)
    (hg : ∀ I ∈ V, IdealIn V I → ∀ e ∈ V, Avoid.IsCopy (assignments V I) R O e →
      Run V I O R e H)
    (ht : ∀ X ∈ U, ∃ Y ∈ V, Reads R H X Y) (h : Ready V O R D C f) :
    ∃ A, Defeats U O D C f A := by
  obtain ⟨hf, I, hi, hid, ⟨e, he, hc⟩, ⟨L, hl, hr, hs⟩, T, hT, hr', hs'⟩ := h
  have g := hg I hi hid e he hc
  refine ⟨values (assignments V I) e H, values_mem (hv (assignments_mem hi)) (hv he) hh,
    ZFSet.sep_subset, hv hf, ⟨L, hv hl, hr, ?_⟩, T, hv hT, hr', ?_⟩
  · intro X hx hxo
    obtain ⟨Y, hy, hxy⟩ := ht X hx
    exact g.enlarged_hits ho hl hs hy hxy hxo
  · intro X hx _ hm
    obtain ⟨Y, hy, hxy⟩ := ht X hx
    exact g.covered_hits ho hf hT hs' hy hxy hm

/-- Neither of the two extraction alternatives can occur. -/
theorem Defeats.impossible (h : Defeats V O D C f A)
    (h1 : O = aleph1In V) (hi : ObstructionIn V I D C f) : False := by
  subst O
  have ho : ∀ ξ ∈ aleph1In V, ∃ η ∈ aleph1In V, ξ ∈ η :=
    fun _ hξ ↦ ⟨_, succ_mem_aleph1 hξ, ZFSet.mem_insert _ _⟩
  obtain ⟨ha, ha', -, ⟨L, hl, hL, hN⟩, T, -, hT, hh⟩ := h
  obtain ⟨-, -, hd, -, -, -, -, hdj, hx⟩ := hi
  rcases hx A ((mem_powersetIn omega_mem).mpr ⟨ha, ha'⟩) with ⟨d, h, hm⟩ | ⟨E, hE, hr, hmiss⟩
  · obtain ⟨hv, hs⟩ := (mem_powersetIn omega_mem).mp (hd h)
    obtain ⟨ξ, hξ, ht⟩ := hh d hv hs hm
    obtain ⟨η, hη, hlt⟩ := ho ξ hξ
    obtain ⟨c, hc, he⟩ := hT η hη
    exact hdj _ hc _ h ((ht η hη hlt).mono fun _ hk hy ↦ ⟨(he _ hk).mpr hy.1, hy.2⟩)
  · have hla := enlarged_mem (aleph1In_mem (M := V)) hl ha
    obtain ⟨ξ, hξ, ht⟩ := hN.sections hla omega_mem isCountableIn_omega hE
    obtain ⟨η, hη, hlt⟩ := ho ξ hξ
    obtain ⟨d, hd, he⟩ := hL η hη
    obtain ⟨i, hi, hn⟩ := hmiss _ hd
    refine hn ((ht η hη hlt i hi (hr _ hi).1).mono fun k hk hy ↦ ?_)
    have hka := (hr _ hi).2 _ hk hy.2
    exact ⟨hy.2, (he _ hk).mpr ((pair_mem_pairSep.mp hy.1).2.2.resolve_right
      (not_not.mpr hka))⟩

end TopologyByExample.Forcing.Malykhin
