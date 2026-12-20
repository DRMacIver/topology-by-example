/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Bounds

/-!
# Constructing separated sequences below the second uncountable cardinal

At each step choose a cut above the earlier values and their prescribed
bounds. Then choose a new value satisfying a definable requirement at the cut.
Both the recursion and its cardinal bounds are internal to the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A B C f : ZFSet.{u}}

/-- Restrict the graph of a function to a subset of its domain. -/
theorem restrict_func (hf : ZFSet.IsFunc A B f) (hCA : C ⊆ A) :
    ZFSet.IsFunc C B (restrict f C) := by
  constructor
  · intro z hz
    obtain ⟨h, _, hx, _, rfl⟩ := mem_restrict.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hf.1 h)).2⟩
  intro x hx
  obtain ⟨y, hy, hu⟩ := hf.2 x (hCA hx)
  exact ⟨y, pair_mem_restrict.mpr ⟨hy, hx⟩, fun z hz ↦ hu z (pair_mem_restrict.mp hz).1⟩

/-- An internal function into ω₂ has bounded values on any small subset. -/
theorem Small.bound (ha : Small M A) (hAM : A ∈ M) (hf : f ∈ M)
    (h : ZFSet.IsFunc B (aleph2In M) f) (hAB : A ⊆ B) :
    ∃ β ∈ aleph2In M, ∀ x ∈ A, ∀ y, ZFSet.pair x y ∈ f → y ∈ β := by
  have hr := restrict_func h hAB
  have hrM := restrict_mem hf hAM
  obtain ⟨β, hβ, hβ'⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (ran_mem hrM)
    (fun y hy ↦ by
      obtain ⟨_, hxy⟩ := mem_ran.mp hy
      exact (ZFSet.pair_mem_prod.mp (hr.1 hxy)).2) (ha.range hAM hrM hr)
  exact ⟨β, hβ, fun x hx y hy ↦ hβ' (mem_ran.mpr ⟨x, pair_mem_restrict.mpr ⟨hy, hx⟩⟩)⟩

/-- Internally construct an increasing sequence, each term satisfying a prescribed
definable requirement relative to a cut above all earlier bounds. -/
theorem separated_sequence (hAM : A ∈ M) (hA : ZFSet.IsOrdinal A) (hsub : A ⊆ aleph2In M)
    (hfM : f ∈ M) (hf : ZFSet.IsFunc (aleph2In M) (aleph2In M) f)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (hex : ∀ β ∈ aleph2In M, ∃ i ∈ aleph2In M, β ∈ i ∧ R β i) :
    ∃ g ∈ M, ZFSet.IsFunc A (aleph2In M) g ∧
      ∀ η ∈ A, ∃ β ∈ aleph2In M, η ∈ β ∧ β ∈ apply g η ∧ R β (apply g η) ∧
        ∀ ξ ∈ η, apply g ξ ∈ β ∧ apply f (apply g ξ) ∈ β := by
  let κ := aleph2In M
  have hk : κ ∈ M := aleph2In_mem
  have ht := trans (M := M)
  have hn := nonempty (M := M)
  let Step (η r i : ZFSet.{u}) :=
    ∃ β ∈ κ, η ∈ β ∧ β ∈ i ∧ R β i ∧
      ∀ ξ ∈ η, ∀ z ∈ κ, ZFSet.pair ξ z ∈ r → z ∈ β ∧
        ∀ w ∈ κ, ZFSet.pair z w ∈ f → w ∈ β
  have hd : Definable3 M Step :=
    DefinablePred.bex_const ht hk ((DefinablePred.mem hn 1 0).and
      ((DefinablePred.mem hn 0 3).and
        ((hR.reindex (fun | 0 => 0 | _ => 3)).and
          (DefinablePred.ball ht 1 (DefinablePred.ball_const ht hk
            ((Delta0Pred.pair_mem ht hn 1 0 4).toDefinable.imp
              ((DefinablePred.mem hn 0 2).and (DefinablePred.ball_const ht hk
                ((Delta0Pred.pair_mem_const ht hn hfM 1 0).toDefinable.imp
                  (DefinablePred.mem hn 0 3))))))))))
  have hstep (η : ZFSet.{u}) (hη : η ∈ A) (r : ZFSet.{u}) (hr : r ∈ M)
      (hrf : ZFSet.IsFunc η κ r) : ∃ i ∈ κ, Step η r i := by
    have hηM := ht hAM hη
    have hs : Small M η := hasInjectionIn_of_mem_cardSuccIn aleph1In_mem (hsub hη)
    have hm := compFunc_mem hηM hk hk hr hfM
    have hc := isFunc_compFunc hrf hf
    have hu := union_mem (ran_mem hr) (ran_mem hm)
    have h₁ := hasInjectionIn_union_aleph1 (ran_mem hr) (ran_mem hm)
      (hs.range hηM hr hrf) (hs.range hηM hm hc)
    have hrsub {s : ZFSet.{u}} (h : ZFSet.IsFunc η κ s) : ran s ⊆ κ := fun _ hy ↦ by
      obtain ⟨_, hp⟩ := mem_ran.mp hy
      exact (ZFSet.pair_mem_prod.mp (h.1 hp)).2
    have he := singleton_mem hηM
    obtain ⟨β, hβ, hb⟩ := exists_bound_of_hasInjectionIn_aleph1_aleph2 (union_mem hu he)
      (fun _ hz ↦ (ZFSet.mem_union.mp hz).elim
        (fun h ↦ (ZFSet.mem_union.mp h).elim (fun hz ↦ hrsub hrf hz) (fun hz ↦ hrsub hc hz))
        (fun h ↦ (ZFSet.mem_singleton.mp h).symm ▸ hsub hη))
      (hasInjectionIn_union_aleph1 hu he h₁ (small_of_countable he (isCountableIn_singleton hηM)))
    obtain ⟨i, hi, hbi, hiR⟩ := hex β hβ
    refine ⟨i, hi, β, hβ, hb (ZFSet.mem_union.mpr (.inr (ZFSet.mem_singleton.mpr rfl))), hbi,
      hiR, fun ξ hξ z hz hξz ↦ ⟨?_, fun w hw hzw ↦ ?_⟩⟩
    · exact hb (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inl (mem_ran.mpr ⟨ξ, hξz⟩)))))
    exact hb (ZFSet.mem_union.mpr (.inl (ZFSet.mem_union.mpr (.inr (mem_ran.mpr
      ⟨ξ, pair_mem_compFunc.mpr ⟨hξ, hw, z, hz, hξz, hzw⟩⟩)))))
  obtain ⟨g, hg, hst⟩ := exists_ord_seq_of_step hAM hA hk aleph1In_mem_aleph2In hd
    (fun η hη r hr hrf _ ↦ hstep η hη r hr hrf)
  obtain ⟨hgM, hgf⟩ := (mem_funsIn hAM hk).mp hg
  refine ⟨g, hgM, hgf, fun η hη ↦ ?_⟩
  obtain ⟨β, hβ, hηβ, hβi, hiR, happ⟩ := hst η hη
  refine ⟨β, hβ, hηβ, hβi, hiR, fun ξ hξ ↦ ?_⟩
  have hξA := hA.isTransitive η hη hξ
  have hz := apply_mem_codomain hgf hξA
  obtain ⟨hl, hr⟩ := happ ξ hξ _ hz (pair_mem_restrict.mpr ⟨graph hgf hξA, hξ⟩)
  exact ⟨hl, hr _ (apply_mem_codomain hf hz) (graph hf hz)⟩

end TopologyByExample.Forcing.CohenSymmetry
