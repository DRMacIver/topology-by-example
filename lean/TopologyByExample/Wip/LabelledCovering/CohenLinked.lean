/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.LabelledCovering.Class
import TopologyByExample.Forcing.CanjarIteration.Definable
import TopologyByExample.Forcing.MixedIteration.Basic
import all TopologyByExample.Forcing.IndependentSplitting.Centring
import all TopologyByExample.Forcing.IndependentSplitting.StageBook

/-!
# The finite partial functions as a linked poset

The order of the finite partial functions from `ω₁` to `2` has a linked colouring with a single
colour. Take an almost disjoint family of sets `B(ξ, i)` in the inner model which gives the labels.
The label of `p` is the union of the sets `B(ξ, i)` with `p(ξ) = i`. If `p` extends `q`, then for
each `ξ` in the domain of `p` some member of `B(ξ, 1 - p(ξ))` is not in the label of `q`. A function
the label of which avoids these finitely many numbers is compatible with `p`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.IndependentSplitting.Labelled

open Forcing Forcing.TransitiveModel CccPrecaliber Hechler

/-- A member of an almost disjoint family is not covered by finitely many others. -/
private theorem exists_outside {N : Set ZFSet.{u}} [TransitiveModel N] {x i B γ : ZFSet.{u}}
    (h : Avoid.Codes N x i B) (hγ : γ ∈ aleph1In N) {T : Set ZFSet.{u}} (hT : T.Finite)
    (hTO : ∀ η ∈ T, η ∈ aleph1In N ∧ η ≠ γ) :
    ∃ k ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair γ k ∈ B ∧ ∀ η ∈ T, ZFSet.pair η k ∉ B := by
  by_contra! hno
  suffices ∀ T : Set ZFSet.{u}, T.Finite → (∀ η ∈ T, η ∈ aleph1In N ∧ η ≠ γ) →
      ¬ Often fun k ↦ ZFSet.pair γ k ∈ B ∧ ∃ η ∈ T, ZFSet.pair η k ∈ B by
    exact this _ hT hTO ((h.often hγ).mono fun k hk h1 ↦ ⟨h1, hno k hk h1⟩)
  intro T hT
  induction T, hT using Set.Finite.induction_on with
  | empty =>
    intro _ ho
    obtain ⟨k, _, _, _, η, hη, _⟩ := ho _ ZFSet.omega_zero
    exact hη
  | @insert η T _ _ ih =>
    intro hTO ho
    have hη := hTO η (.inl rfl)
    have : Often fun k ↦ (ZFSet.pair γ k ∈ B ∧ ZFSet.pair η k ∈ B) ∨
        (ZFSet.pair γ k ∈ B ∧ ∃ η ∈ T, ZFSet.pair η k ∈ B) := ho.mono fun k _ ⟨h1, ζ, h2, h3⟩ ↦ by
      rcases h2 with rfl | h2
      exacts [.inl ⟨h1, h3⟩, .inr ⟨h1, ζ, h2, h3⟩]
    rcases Avoid.often_or this with h1 | h1
    · exact h.almost_disjoint hγ hη.1 hη.2.symm h1
    · exact ih (fun ζ hζ ↦ hTO ζ (.inr hζ)) h1

variable {M : CTM.{u}} {M₀ : Set ZFSet.{u}} [TransitiveModel M₀] {d : EscapeData.{u}}

/-- The order of the finite partial functions has a linked colouring. -/
theorem exists_linked_cohen (hs₀ : M₀ ⊆ M.carrier) (h1 : aleph1In M₀ = aleph1In M.carrier)
    (S : Setup M) (hW : d.W = aleph1In M.carrier) (hZ : d.Z = powersetIn M₀ ZFSet.omega)
    (hF : d.F = b3FinSubsetsIn M₀ ZFSet.omega) :
    ∃ c ∈ M.carrier, ∃ l ∈ M.carrier, ∀ R, IsCohenOrder M S.c R → Linked d R c l := by
  have hO₀ := aleph1In_mem (M := M₀)
  have hO := aleph1In_mem (M := M.carrier)
  have hw₀ := omega_mem (M := M₀)
  have hw := omega_mem (M := M.carrier)
  have hOt := prod_two_mem (N := M₀)
  obtain ⟨x, i, D, hD⟩ := Avoid.exists_codes (N := M₀)
  obtain ⟨J, hJ, hJf, hJi⟩ : HasInjectionIn M₀ (ZFSet.prod (aleph1In M₀) two) (aleph1In M₀) := by
    refine hasInjectionIn_trans hOt (prod_mem hO₀ hO₀) hO₀ (hasInjectionIn_of_subset hOt
      fun z hz ↦ ?_) (hasInjectionIn_card_prod_self hO₀ isCardinalIn_aleph1In omega_subset_aleph1In)
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    refine ZFSet.pair_mem_prod.mpr ⟨ha, omega_subset_aleph1In ?_⟩
    rcases mem_two.mp hb with rfl | rfl
    · exact ZFSet.omega_zero
    · exact (ZFSet.ext fun x ↦ by simp : insert ∅ ∅ = ({∅} : ZFSet.{u})) ▸
        ZFSet.omega_succ ZFSet.omega_zero
  -- the label of a function
  let K (z k : ZFSet.{u}) : Prop := ∃ γ ∈ aleph1In M₀, ZFSet.pair z γ ∈ J ∧ ZFSet.pair γ k ∈ D
  have hDM := hD.B_mem
  have hK₀ : Definable2 M₀ K := by
    unfold K
    generalize aleph1In M₀ = O at *
    tvdef
  have hK : Definable2 M.carrier K := by
    have := hs₀ hO₀
    have := hs₀ hJ
    have := hs₀ hDM
    unfold K
    generalize aleph1In M₀ = O at *
    tvdef
  let lab (p : ZFSet.{u}) := ZFSet.sep (fun k ↦ ∃ z ∈ p, K z k) ZFSet.omega
  have hpM {p : ZFSet.{u}} (hp : p ∈ cohen M.carrier) : p ∈ M₀ := by
    obtain ⟨h2, h3, -⟩ := mem_cohen.mp hp
    exact trans (b3FinSubsetsIn_mem hOt) (fin_of_subset hOt h2 (h1 ▸ h3))
  have hlab {p : ZFSet.{u}} (hp : p ∈ cohen M.carrier) : lab p ∈ d.Z := by
    have hp := hpM hp
    rw [hZ, mem_powersetIn hw₀]
    exact ⟨sep_mem_of_definable (by tvdef [hK₀]) hw₀, ZFSet.sep_subset⟩
  have hZM : d.Z ∈ M.carrier := hZ ▸ hs₀ (powersetIn_mem hw₀)
  have hQ := cohen_mem (N := M.carrier)
  have hc := S.code.mem
  let l := ZFSet.pairSep (fun ξ y ↦ ∃ p ∈ cohen M.carrier, ZFSet.pair ξ p ∈ S.c ∧
    ∀ k ∈ ZFSet.omega, k ∈ y ↔ ∃ z ∈ p, K z k) (aleph1In M.carrier) d.Z
  have hl : l ∈ M.carrier := pairSep_mem (by
    generalize cohen M.carrier = Q, S.c = c at *
    tvdef [hK]) hO hZM
  have hlm {ξ p y : ZFSet.{u}} (hξ : ξ ∈ aleph1In M.carrier) (hp : p ∈ cohen M.carrier)
      (h2 : ZFSet.pair ξ p ∈ S.c) : ZFSet.pair ξ y ∈ l ↔ y = lab p := by
    refine Filling.pair_mem_pairSep.trans ⟨fun ⟨_, hy, q, _, h3, h4⟩ ↦ ?_, ?_⟩
    · obtain rfl := S.code_unique _ _ _ h2 h3
      rw [hZ, mem_powersetIn hw₀] at hy
      ext k
      exact ⟨fun hk ↦ ZFSet.mem_sep.mpr ⟨hy.2 hk, (h4 k (hy.2 hk)).mp hk⟩, fun hk ↦
        let h := ZFSet.mem_sep.mp hk; (h4 k h.1).mpr h.2⟩
    · rintro rfl
      exact ⟨hξ, hlab hp, p, hp, h2, fun k hk ↦ ZFSet.mem_sep.trans (and_iff_right hk)⟩
  have hls {z : ZFSet.{u}} (hz : z ∈ l) : z ∈ ZFSet.prod (aleph1In M.carrier) d.Z :=
    Filling.pairSep_subset hz
  refine ⟨_, prod_mem hO (singleton_mem (empty_mem M.carrier)), l, hl, fun R hR ↦ ?_⟩
  refine ⟨?_, ⟨fun z hz ↦ hW ▸ hls hz, fun ξ hξ ↦ ?_⟩, fun ζ hζ η hη hle n hn hηn z hz hηz ↦ ?_⟩
  · rw [hW]
    refine ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ⟨∅, ZFSet.pair_mem_prod.mpr
      ⟨hξ, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
        ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, ZFSet.mem_singleton.mp hb ▸ ZFSet.omega_zero⟩
  · obtain ⟨p, hp, h2⟩ := S.code.total ξ (hW ▸ hξ)
    exact ⟨_, (hlm (hW ▸ hξ) hp h2).mpr rfl, fun y hy ↦ (hlm (hW ▸ hξ) hp h2).mp hy⟩
  rw [hW] at hζ hη ⊢
  obtain ⟨p, hp, h2⟩ := S.code.total ζ hζ
  obtain ⟨q, hq, h3⟩ := S.code.total η hη
  obtain rfl := (hlm hη hq h3).mp hηz
  have hqp := (hR.le_iff hζ hη hp hq h2 h3).mp hle
  obtain ⟨hpf, hps, hpu⟩ := mem_cohen.mp hp
  obtain ⟨hqf, hqs, -⟩ := mem_cohen.mp hq
  have hJa {z : ZFSet.{u}} (hz : z ∈ ZFSet.prod (aleph1In M.carrier) two) :
      ZFSet.pair z (apply J z) ∈ J ∧ apply J z ∈ aleph1In M₀ :=
    ⟨pair_apply hJf (h1 ▸ hz), apply_mem_codomain hJf (h1 ▸ hz)⟩
  -- a number for each member of the stronger condition
  have key (w : ZFSet.{u}) (hwp : w ∈ p) : ∃ k ∈ (ZFSet.omega : ZFSet.{u}), k ∉ lab q ∧
      ∀ β, ∀ j ∈ two, ∀ j' ∈ two, w = ZFSet.pair β j → j ≠ j' → K (ZFSet.pair β j') k := by
    obtain ⟨β, hβ, j, hj, rfl⟩ := ZFSet.mem_prod.mp (hps hwp)
    obtain ⟨j', hj', hne, hu⟩ : ∃ j' ∈ (two : ZFSet.{u}), j ≠ j' ∧ ∀ t ∈ (two : ZFSet.{u}),
        j ≠ t → t = j' := by
      have h01 : (∅ : ZFSet.{u}) ≠ {∅} := fun h ↦ by
        have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
        rw [← h] at h0
        exact ZFSet.notMem_empty _ h0
      rcases mem_two.mp hj with rfl | rfl
      · exact ⟨_, mem_two.mpr (.inr rfl), h01, fun t ht h ↦
          (mem_two.mp ht).resolve_left fun h' ↦ h h'.symm⟩
      · exact ⟨_, mem_two.mpr (.inl rfl), h01.symm, fun t ht h ↦
          (mem_two.mp ht).resolve_right fun h' ↦ h h'.symm⟩
    have hz : ZFSet.pair β j' ∈ ZFSet.prod (aleph1In M.carrier) two :=
      ZFSet.pair_mem_prod.mpr ⟨hβ, hj'⟩
    have hzq : ZFSet.pair β j' ∉ q := fun h ↦ by
      have h := hqp h
      rcases mem_two.mp hj with rfl | rfl <;> rcases mem_two.mp hj' with rfl | rfl
      exacts [hne rfl, hpu β hwp h, hpu β h hwp, hne rfl]
    obtain ⟨k, hk, hk1, hk2⟩ := exists_outside hD (hJa hz).2 (hqf.image (apply J)) (by
      rintro _ ⟨v, hv, rfl⟩
      have hv' := hJa (hqs hv)
      refine ⟨hv'.2, fun he ↦ hzq ?_⟩
      have h3 := (hJa hz).1
      rw [← he] at h3
      have h4 := hJi v (h1.symm ▸ hqs hv) _ (h1.symm ▸ hz) _ hv'.2 hv'.1 h3
      rw [← h4]
      exact hv)
    refine ⟨k, hk, fun h ↦ ?_, fun β' t _ t' ht' he hne' ↦ ?_⟩
    · obtain ⟨-, v, hv, γ, -, h4, h5⟩ := ZFSet.mem_sep.mp h
      obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hJf) h4
      exact hk2 _ ⟨v, hv, rfl⟩ h5
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain rfl := hu t' ht' hne'
      exact ⟨_, (hJa hz).2, (hJa hz).1, hk1⟩
  choose! f hf hf1 hf2 using key
  obtain ⟨A, hA, hAm⟩ := exists_fin (M := M₀) hw₀ (hpf.image f) (by
    rintro _ ⟨w, hw, rfl⟩
    exact hf w hw)
  refine ⟨A, hF ▸ hA, fun k hk ↦ ?_, fun ξ hξ _ z' _ hξz' hav ↦ ?_⟩
  · obtain ⟨w, hw, rfl⟩ := (hAm k).mp hk
    exact hf1 w hw
  obtain ⟨r, hr, h4⟩ := S.code.total ξ hξ
  obtain rfl := (hlm hξ hr h4).mp hξz'
  have hu : p ∪ r ∈ cohen M.carrier := by
    refine union_mem_cohen hp hr fun β j hj j' hj' h5 h6 ↦ ?_
    by_contra hne
    exact hav _ ((hAm _).mpr ⟨_, h5, rfl⟩) (ZFSet.mem_sep.mpr
      ⟨hf _ h5, _, h6, hf2 _ h5 β j hj j' hj' rfl hne⟩)
  obtain ⟨ρ, hρ, h5⟩ := S.code.surj _ hu
  exact ⟨ρ, hρ, (hR.le_iff hρ hζ hu hp h5 h2).mpr fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
    (hR.le_iff hρ hξ hu hr h5 h4).mpr fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩

end TopologyByExample.IndependentSplitting.Labelled
