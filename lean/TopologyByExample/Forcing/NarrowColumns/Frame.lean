/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NarrowColumns.ChainCondition
public import TopologyByExample.Forcing.NarrowColumns.Iterations
public import TopologyByExample.Forcing.LongMixedTower.WideQSet
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Layer015

/-!
# Traces in the quotients of a finite support iteration on ω₁

Restriction of finite functions to an earlier stage is a projection. A
strengthening of the restriction lifts by leaving the tail unchanged. This
operation is still possible in the quotient after any fixed initial stage.

The proof of the common tail lemma adapts the argument of Claude (Anthropic's AI
model) in `LargeMASplitting.Preserve`. This file was written by Codex (OpenAI's AI
model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Frame

open TransitiveModel LargeMASplitting _root_.TopologyByExample.Forcing.SplittingColumns

variable {M : CTM.{u}} (I : Frame M.carrier) {book α β ζ : ZFSet.{u}}
  (hb : book ∈ M.carrier) (hbf : ZFSet.IsFunc I.L I.names book)

/-- Projection from an iteration onto an initial stage by restriction. -/
theorem restriction (hα : α ∈ insert I.L I.L) (hβ : β ∈ insert I.L I.L) (hs : β ⊆ α) :
    Restriction (I.poset book hb hbf α hα) (I.poset book hb hbf β hβ) β where
  mem := I.stage_mem hβ
  sub := I.conds_mono (I.stage_mem hβ) (I.stage_mem hα) hs
  incl h := (I.iter_le_iff_of_mem hα hβ hs h.mem_left h.mem_right).mpr h
  top := rfl
  res := I.restrict_mem_conds (I.stage_mem hα) (I.stage_mem hβ) hs
  fixed := I.restrict_eq_self (I.stage_mem hβ)
  mono h := I.iter_le_restrict hα hβ hs h
  below := I.le_restrict hb hbf hs hβ
  lift hp h := by
    obtain ⟨hr, he, -, hle⟩ := I.iter_compat_of_le_restrict hα hβ hs hp h.mem_left h
    exact ⟨_, hr, hle, he⟩

private theorem le_of_equal_tails (hα : α ∈ insert I.L I.L) (hβ : β ∈ insert I.L I.L)
    {p r s : ZFSet.{u}} (hp : p ∈ I.conds α)
    (h : ZFSet.pair r s ∈ I.le book α) (ht : tail p β = tail s β)
    (hr : ZFSet.pair (restrict r β) (restrict p β) ∈ I.le book β) :
    ZFSet.pair r p ∈ I.le book α := by
  have hma := I.stage_mem hα
  have ha := I.stage_subset hα
  obtain ⟨hrα, hsα, hd, hc⟩ := (I.mem_le_iff ha hma).mp h
  obtain ⟨-, -, hd', hc'⟩ := (I.mem_le_iff (I.stage_subset hβ) (I.stage_mem hβ)).mp hr
  have hpf := ((I.mem_conds hma).mp hp).2.2.1
  have hsf := ((I.mem_conds hma).mp hsα).2.2.1
  have hrf := ((I.mem_conds hma).mp hrα).2.2.1
  refine (I.mem_le_iff ha hma).mpr ⟨hrα, hp, fun γ hγ ↦ ?_, fun γ hγ hG ↦ ?_⟩
  · by_cases hγβ : γ ∈ β
    · have := hd' (dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩)
      rw [dom_restrict] at this
      exact (ZFSet.mem_inter.mp this).1
    · exact hd (apply_eq_of_tail_eq hpf hsf ht hγ hγβ).1
  · by_cases hγβ : γ ∈ β
    · have h1 : γ ∈ dom (restrict p β) := dom_restrict ▸ ZFSet.mem_inter.mpr ⟨hγ, hγβ⟩
      have h2 := hd' h1
      rw [dom_restrict] at h2
      have h3 := hc' γ h1 hG
      rwa [restrict_restrict_of_subset ((I.ordinal hβ).isTransitive _ hγβ),
        apply_restrict hpf hγ hγβ, apply_restrict hrf (ZFSet.mem_inter.mp h2).1 hγβ] at h3
    · obtain ⟨h1, h2⟩ := apply_eq_of_tail_eq hpf hsf ht hγ hγβ
      rw [h2]
      exact hc γ h1 hG

variable {K : Set ZFSet.{u}} {hζ : ζ ∈ insert I.L I.L}
  (hK : IsGeneric (I.poset book hb hbf ζ hζ) K)

/-- Quotient of stage `α` by the generic for `ζ`. -/
noncomputable abbrev remainder (hα : α ∈ insert I.L I.L) (hs : ζ ⊆ α) :=
  (I.restriction hb hbf hα hζ hs).quotient hK

/-- Restriction between quotients satisfies the projection properties used to
bound traces. -/
theorem projects_remainder (hα : α ∈ insert I.L I.L) (hβ : β ∈ insert I.L I.L)
    (ha : ζ ⊆ α) (h : ζ ⊆ β) (hs : β ⊆ α) :
    Projects (I.remainder hb hbf hK hα ha) (I.remainder hb hbf hK hβ h) β := by
  let R := I.restriction hb hbf hα hζ ha
  let S := I.restriction hb hbf hβ hζ h
  let T := I.restriction hb hbf hα hβ hs
  have res {p} (hp : p ∈ (R.quotient hK).P) : restrict p β ∈ (S.quotient hK).P := by
    obtain ⟨hp, hpK⟩ := (R.mem_quotient hK).mp hp
    exact (S.mem_quotient hK).mpr ⟨T.res hp, (restrict_restrict_of_subset h).symm ▸ hpK⟩
  have back {r t} (hr : r ∈ (I.poset book hb hbf α hα).P)
      (ht : t ∈ (S.quotient hK).P) (he : restrict r β = t) :
      r ∈ (R.quotient hK).P := by
    refine (R.mem_quotient hK).mpr ⟨hr, ?_⟩
    have htK := ((S.mem_quotient hK).mp ht).2
    rwa [← he, restrict_restrict_of_subset h] at htK
  refine ⟨fun _ hp ↦ res hp, fun r hr p hp hrp ↦ (S.quotient_le hK).mpr
    ⟨res hr, res hp, T.mono ((R.quotient_le hK).mp hrp).2.2⟩, ?_, ?_⟩
  · rintro a ha' had q hq ⟨u, hu, hua, huq⟩
    have haP := ((R.mem_quotient hK).mp ha').1
    have hqP := ((R.mem_quotient hK).mp hq).1
    have haB := (I.mem_conds_iff (I.stage_mem hβ) (I.stage_mem hα) hs).mpr ⟨haP, had⟩
    obtain ⟨v, hv, hvq, he⟩ := T.lift hqP ((S.quotient_le hK).mp huq).2.2
    have hv' := back hv hu he
    have h' := ((S.quotient_le hK).mp hua).2.2
    rw [T.fixed haB] at h'
    exact ⟨v, hv', (R.quotient_le hK).mpr ⟨hv', ha',
      (T.below hv).trans (T.incl (he.symm ▸ h'))⟩,
      (R.quotient_le hK).mpr ⟨hv', hq, hvq⟩⟩
  · rintro p _ q hq ht r hr hrp ⟨u, hu, hur, huq⟩
    have hrP := ((R.mem_quotient hK).mp hr).1
    obtain ⟨v, hv, hvr, he⟩ := T.lift hrP ((S.quotient_le hK).mp hur).2.2
    have hv' := back hv hu he
    have hvp := hvr.trans ((R.quotient_le hK).mp hrp).2.2
    refine ⟨v, hv', (R.quotient_le hK).mpr ⟨hv', hr, hvr⟩,
      (R.quotient_le hK).mpr ⟨hv', hq, ?_⟩⟩
    apply I.le_of_equal_tails hα hβ ((R.mem_quotient hK).mp hq).1 hvp ht.symm
    rw [he]
    exact ((S.quotient_le hK).mp huq).2.2

/-- The quotient after every initial stage of a ccc iteration on `ω₁`
has at most `ℵ₁` compatibility traces on each countable family of conditions. -/
theorem fewTraces_remainder (hW : I.W = aleph1In M.carrier)
    (hcc : ∀ α, ∀ hα : α ∈ insert I.L I.L, HasCCC M.carrier (I.poset book hb hbf α hα))
    (hα : α ∈ insert I.L I.L) (hs : ζ ⊆ α) :
    FewTraces (M.extend _ hK).carrier (I.remainder hb hbf hK hα hs) := by
  let R (δ : ZFSet.{u}) (Q : ForcingPoset (M.extend _ hK).carrier) :=
    ∃ (hδ : δ ∈ insert I.L I.L) (hd : ζ ⊆ δ), Q = I.remainder hb hbf hK hδ hd
  have hsub : M.carrier ⊆ (M.extend _ hK).carrier := subset_genericExtension _ hK.one_mem
  refine fewTraces_iteration (ζ := ζ) R ?_ ?_ ?_ ⟨hα, hs, rfl⟩
  · rintro Q ⟨hδ, hd, rfl⟩ a ha b hb'
    let D := I.restriction hb hbf hδ hζ hd
    obtain ⟨haP, haK⟩ := (D.mem_quotient hK).mp ha
    obtain ⟨hbP, hbK⟩ := (D.mem_quotient hK).mp hb'
    rw [D.fixed haP] at haK
    rw [D.fixed hbP] at hbK
    obtain ⟨r, hr, hra, hrb⟩ := hK.directed haK hbK
    have hrP := hK.subset hr
    have hr' := (D.mem_quotient hK).mpr ⟨hrP, (D.fixed hrP).symm ▸ hr⟩
    exact ⟨r, hr', (D.quotient_le hK).mpr ⟨hr', ha, hra⟩,
      (D.quotient_le hK).mpr ⟨hr', hb', hrb⟩⟩
  · rintro δ Q ⟨hδ, hd, rfl⟩
    let D := I.restriction hb hbf hδ hζ hd
    refine ⟨hsub (I.stage_mem hδ), I.ordinal hδ, ?_,
      D.hasCCC_quotient hK (hcc _ hδ), fun p hp ↦ ?_⟩
    · rcases ZFSet.IsOrdinal.mem_trichotomous (I.ordinal hζ) (I.ordinal hδ) with h | h | h
      · exact .inr h
      · exact .inl h
      · exact (ZFSet.mem_irrefl _ (hd h)).elim
    · obtain ⟨-, hpP, hpf, n, f, hf, hfi⟩ := (I.mem_conds (I.stage_mem hδ)).mp
        ((D.mem_quotient hK).mp hp).1
      rw [ccc_aleph1In_eq M _ (hcc _ hζ) hK, ← hW]
      exact ⟨hpP, hpf, n, f, hsub hf, hfi⟩
  · rintro δ Q ⟨hδ, hd, rfl⟩ β hβ hz
    have hβ' := I.stage_of_mem hδ hβ
    exact ⟨_, ⟨hβ', hz, rfl⟩, I.projects_remainder hb hbf hK hδ hβ' hd hz
      ((I.ordinal hδ).isTransitive _ hβ)⟩

end TopologyByExample.Forcing.Frame

assert_standard_axioms TopologyByExample.Forcing.Frame.fewTraces_remainder
