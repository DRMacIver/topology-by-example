/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Examples.MartinAxiom
public import TopologyByExample.Forcing.Examples.SmallPrecaliber.Sentence
public import TopologyByExample.Forcing.Internal.Functions

/-!
# Martin's axiom at `ℵ₁` implies the small precaliber principle

In a transitive model `M` of Martin's axiom at `ℵ₁` the small precaliber principle
`SmallPrecaliberIn M` holds (`smallPrecaliberIn_of_martinAxiomAleph1In`).

Let `f` be an injection of the conditions into `ω₁` and let `A` be a set of conditions such
that every condition is compatible with a member of `A` outside any countable subset of `A`.
For `ξ < ω₁` the conditions below a member `a` of `A` with `f a ∉ ξ` form a dense set, because
the members of `A` with `f a ∈ ξ` form a countable set. A filter meeting these `ℵ₁` dense sets
contains members of `A` with arbitrarily large value of `f`, so its intersection with `A` is
uncountable.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Martin's axiom at `ℵ₁` in `M` implies the small precaliber principle in `M`. -/
theorem smallPrecaliberIn_of_martinAxiomAleph1In (hMA : MartinAxiomAleph1In M) :
    SmallPrecaliberIn M := by
  intro poset hCCC hPInj _ A hAM hAP hAb
  obtain ⟨f, hfM, hf⟩ := hPInj
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  have hPM : poset.P ∈ M := poset.P_mem
  have hleM : poset.le ∈ M := poset.le_mem
  -- the conditions below a member of `A` whose image under `f` is not in `ξ`
  let Dξ (ξ : ZFSet.{u}) := ZFSet.sep (fun q => ∃ a ∈ A,
    (∀ y ∈ ξ, ZFSet.pair a y ∉ f) ∧ ZFSet.pair q a ∈ poset.le) poset.P
  let 𝒟 := ZFSet.sep (fun D => ∃ ξ ∈ aleph1In M,
      (∀ q ∈ D, ∃ a ∈ A, (∀ y ∈ ξ, ZFSet.pair a y ∉ f) ∧ ZFSet.pair q a ∈ poset.le) ∧
      (∀ q ∈ poset.P, (∃ a ∈ A, (∀ y ∈ ξ, ZFSet.pair a y ∉ f) ∧ ZFSet.pair q a ∈ poset.le) →
        q ∈ D)) (TransitiveModel.powersetIn M poset.P)
  have h𝒟M : 𝒟 ∈ M := by
    have hφ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ρ 4, (∀ y ∈ ρ 1, ZFSet.pair a y ∉ ρ 5) ∧ ZFSet.pair (ρ 0) a ∈ ρ 6) :=
      PureDelta0.bex 4 ((PureDelta0.ball 2 (PureDelta0.pair_mem 1 0 7).not).and
        (PureDelta0.pair_mem 1 0 7))
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ ξ ∈ ρ 1,
        (∀ q ∈ ρ 0, ∃ a ∈ ρ 2, (∀ y ∈ ξ, ZFSet.pair a y ∉ ρ 3) ∧ ZFSet.pair q a ∈ ρ 4) ∧
        (∀ q ∈ ρ 5, (∃ a ∈ ρ 2, (∀ y ∈ ξ, ZFSet.pair a y ∉ ρ 3) ∧ ZFSet.pair q a ∈ ρ 4) →
          q ∈ ρ 0)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 1 hφ).and
        (PureDelta0.ball 6 (hφ.imp (PureDelta0.mem 0 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, A, f, poset.le, poset.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hω1M
      · exact hAM
      · exact hfM
      · exact hleM
      · exact hPM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.powersetIn_mem hPM)
  have hDξMem : ∀ ξ ∈ aleph1In M, Dξ ξ ∈ 𝒟 := by
    intro ξ hξ
    have hM : Dξ ξ ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ a ∈ ρ 2, (∀ y ∈ ρ 1, ZFSet.pair a y ∉ ρ 3) ∧ ZFSet.pair (ρ 0) a ∈ ρ 4) :=
        PureDelta0.bex 2 ((PureDelta0.ball 2 (PureDelta0.pair_mem 1 0 5).not).and
          (PureDelta0.pair_mem 1 0 5))
      have hD1 := hRaw.toDefinable1 (M := M) [ξ, A, f, poset.le] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact TransitiveModel.trans hω1M hξ
        · exact hAM
        · exact hfM
        · exact hleM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hPM
    exact ZFSet.mem_sep.mpr ⟨(TransitiveModel.mem_powersetIn hPM).mpr ⟨hM, ZFSet.sep_subset⟩,
      ξ, hξ, fun q hq => (ZFSet.mem_sep.mp hq).2, fun q hq h => ZFSet.mem_sep.mpr ⟨hq, h⟩⟩
  have h𝒟Surj : HasSurjectionIn M (aleph1In M) 𝒟 := by
    let g := ZFSet.sep (fun pr => ∃ ξ ∈ aleph1In M, ∃ D ∈ 𝒟, pr = ZFSet.pair ξ D ∧
        (∀ q ∈ D, ∃ a ∈ A, (∀ y ∈ ξ, ZFSet.pair a y ∉ f) ∧ ZFSet.pair q a ∈ poset.le) ∧
        (∀ q ∈ poset.P, (∃ a ∈ A, (∀ y ∈ ξ, ZFSet.pair a y ∉ f) ∧ ZFSet.pair q a ∈ poset.le) →
          q ∈ D)) (ZFSet.prod (aleph1In M) 𝒟)
    have hgM : g ∈ M := by
      have hφ : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ a ∈ ρ 6, (∀ y ∈ ρ 2, ZFSet.pair a y ∉ ρ 7) ∧ ZFSet.pair (ρ 0) a ∈ ρ 8) :=
        PureDelta0.bex 6 ((PureDelta0.ball 3 (PureDelta0.pair_mem 1 0 9).not).and
          (PureDelta0.pair_mem 1 0 9))
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ ξ ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 = ZFSet.pair ξ D ∧
            (∀ q ∈ D, ∃ a ∈ ρ 3, (∀ y ∈ ξ, ZFSet.pair a y ∉ ρ 4) ∧ ZFSet.pair q a ∈ ρ 5) ∧
            (∀ q ∈ ρ 6, (∃ a ∈ ρ 3, (∀ y ∈ ξ, ZFSet.pair a y ∉ ρ 4) ∧ ZFSet.pair q a ∈ ρ 5) →
              q ∈ D)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 hφ).and (PureDelta0.ball 8 (hφ.imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [aleph1In M, 𝒟, A, f, poset.le, poset.P]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact hω1M
          · exact h𝒟M
          · exact hAM
          · exact hfM
          · exact hleM
          · exact hPM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω1M h𝒟M)
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun ξ hξ => ?_⟩, fun D hD => ?_⟩
    · refine ⟨Dξ ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hDξMem ξ hξ⟩,
        ξ, hξ, Dξ ξ, hDξMem ξ hξ, rfl, fun q hq => (ZFSet.mem_sep.mp hq).2,
        fun q hq h => ZFSet.mem_sep.mpr ⟨hq, h⟩⟩, fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, hD'In, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
      have hSub := ((TransitiveModel.mem_powersetIn hPM).mp (ZFSet.mem_sep.mp hD'In).1).2
      exact ZFSet.ext fun q => ⟨fun hq => ZFSet.mem_sep.mpr ⟨hSub hq, h1 q hq⟩,
        fun hq => h2 q (ZFSet.mem_sep.mp hq).1 (ZFSet.mem_sep.mp hq).2⟩
    · obtain ⟨_, ξ, hξ, h1, h2⟩ := ZFSet.mem_sep.mp hD
      exact ⟨ξ, hξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hD⟩, ξ, hξ, D, hD, rfl, h1, h2⟩⟩
  have hDense : ∀ D ∈ 𝒟, poset.IsDense D := by
    intro D hD p hp
    obtain ⟨_, ξ, hξ, _, h2⟩ := ZFSet.mem_sep.mp hD
    have hξM : ξ ∈ M := TransitiveModel.trans hω1M hξ
    -- the members of `A` sent into `ξ` form a countable set
    let Z := ZFSet.sep (fun a => ∃ y ∈ ξ, ZFSet.pair a y ∈ f) A
    have hZM : Z ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ y ∈ ρ 1, ZFSet.pair (ρ 0) y ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
      have hD1 := hRaw.toDefinable1 (M := M) [ξ, f] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl
        · exact hξM
        · exact hfM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hAM
    have hZc : IsCountableIn M Z :=
      isCountableIn_of_hasInjectionIn hZM hξM
        (hasInjectionIn_of_isInjection_restrict hfM hf hZM
          (fun a ha => hAP (ZFSet.mem_sep.mp ha).1) hξM (isOrdinal_aleph1In.isTransitive ξ hξ)
          fun a ha => (ZFSet.mem_sep.mp ha).2)
        (isCountableIn_of_mem_aleph1In hξ)
    obtain ⟨a, haA, haZ, r, hr, hra, hrp⟩ := hAb p hp Z hZM ZFSet.sep_subset hZc
    exact ⟨r, h2 r hr ⟨a, haA, fun y hy hpair => haZ (ZFSet.mem_sep.mpr ⟨haA, y, hy, hpair⟩),
      hra⟩, hrp⟩
  obtain ⟨H, hHM, hHsub, hHone, hHup, hHdir, hHmeet⟩ := hMA poset hCCC ⟨f, hfM, hf⟩ 𝒟 h𝒟M
    (hasInjectionIn_of_hasSurjectionIn h𝒟M hω1M h𝒟Surj) hDense
  have hZM : A ∩ H ∈ M := TransitiveModel.inter_mem hAM hHM
  refine ⟨H, hHM, hHsub, hHone, hHup, hHdir, A ∩ H, hZM, fun a ha => (ZFSet.mem_inter.mp ha).1,
    fun a ha => (ZFSet.mem_inter.mp ha).2, fun hZc => ?_⟩
  -- a countable subset of `A` is sent by `f` into a bounded subset of `ω₁`
  obtain ⟨W, hWM, hWsub, hWc, hW⟩ := exists_isCountableIn_image hfM hf.1 hω1M hZM
    (fun a ha => hAP (ZFSet.mem_inter.mp ha).1) hZc
  obtain ⟨ξ, hξ, hbound⟩ := exists_bound_of_isCountableIn_aleph1 hWM hWsub hWc
  obtain ⟨q, hqH, hqD⟩ := hHmeet (Dξ ξ) (hDξMem ξ hξ)
  obtain ⟨-, a, haA, hfar, hqa⟩ := ZFSet.mem_sep.mp hqD
  have haH : a ∈ H := hHup q hqH a (hAP haA) hqa
  obtain ⟨y, hay, -⟩ := hf.1.2 a (hAP haA)
  exact hfar y (hbound y (hW a (ZFSet.mem_inter.mpr ⟨haA, haH⟩) y hay)) hay

end TopologyByExample.Forcing
