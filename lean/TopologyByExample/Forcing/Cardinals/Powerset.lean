/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Successor
public import TopologyByExample.Forcing.Submodels.Collapse

/-!
# Power sets and function spaces

Injections between power sets and between sets of functions in a transitive model: a set and its
successor cardinal inject into the power set, power sets and function spaces are monotone in both
arguments, and functions into a power set are subsets of a product.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-- Singleton embedding `a ↪ 𝒫^M(a)` inside any `[TransitiveModel M]`. -/
theorem hasInjectionIn_self_powersetIn {M : Set ZFSet.{u}} [TransitiveModel M]
    {a : ZFSet.{u}} (ha : a ∈ M) :
    HasInjectionIn M a (TransitiveModel.powersetIn M a) := by
  have hPowM := TransitiveModel.powersetIn_mem ha
  let f := ZFSet.sep (fun p => ∃ x y, p = ZFSet.pair x y ∧ y = {x})
    (ZFSet.prod a (TransitiveModel.powersetIn M a))
  have hfM : f ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x y, ρ 0 = ZFSet.pair x y ∧ x ∈ y ∧ ∀ z ∈ y, z = x) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 0).and (PureDelta0.ball 0 (PureDelta0.eq 0 2)))
    have hD1 := hRaw.toDefinable1 (M := M) [] (by simp)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => by
      simp only [envCons_zero]
      refine exists_congr fun x => exists_congr fun y => and_congr_right fun _ => ?_
      constructor
      · rintro ⟨hxy, hall⟩; ext z; rw [ZFSet.mem_singleton]
        exact ⟨hall z, fun h => h ▸ hxy⟩
      · rintro rfl; exact ⟨ZFSet.mem_singleton.mpr rfl, fun _ h => ZFSet.mem_singleton.mp h⟩)
      (TransitiveModel.prod_mem ha hPowM)
  refine ⟨f, hfM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun x hx => ?_⟩,
    fun x₁ _ x₂ _ y _ h1 h2 => ?_⟩
  · have hxM := TransitiveModel.trans ha hx
    have hSingP : ({x} : ZFSet.{u}) ∈ TransitiveModel.powersetIn M a :=
      (TransitiveModel.mem_powersetIn ha).mpr
        ⟨TransitiveModel.singleton_mem hxM, fun z hz => (ZFSet.mem_singleton.mp hz) ▸ hx⟩
    refine ⟨{x}, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hSingP⟩, x, {x}, rfl, rfl⟩,
      fun y hy => ?_⟩
    obtain ⟨_, _, _, hp, rfl⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
  · obtain ⟨_, _, _, hp1, rfl⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, heq⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    exact ZFSet.mem_singleton.mp (heq ▸ ZFSet.mem_singleton.mpr rfl)

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- For every `a ∈ M`, `cardSuccIn M a` injects into `𝒫^M(a)` inside `M`. -/
theorem hasInjectionIn_cardSuccIn_powersetIn {a : ZFSet.{u}} (ha : a ∈ M) :
    HasInjectionIn M (cardSuccIn M a) (TransitiveModel.powersetIn M a) := by
  have hPowM := TransitiveModel.powersetIn_mem ha
  obtain ⟨θ, hθM, hθOrd, e, heM, heFunc, heSurj⟩ := TransitiveModel.choice hPowM
  have hNotInj : ¬ HasInjectionIn M θ a := fun hinj => by
    have hPowInj : HasInjectionIn M (TransitiveModel.powersetIn M a) a :=
      hasInjectionIn_trans hPowM hθM ha
        (hasInjectionIn_of_hasSurjectionIn hPowM hθM ⟨e, heM, heFunc, heSurj⟩) hinj
    exact not_hasSurjectionIn_powersetIn ha
      (hasSurjectionIn_of_hasInjectionIn hPowM ha
        ((TransitiveModel.mem_powersetIn ha).mpr
          ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩) hPowInj)
  have hSub : cardSuccIn M a ⊆ θ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hθOrd (isOrdinal_cardSuccIn ha) with hlt | heq | hgt
    · exact (hNotInj (hasInjectionIn_of_mem_cardSuccIn ha hlt)).elim
    · rw [heq]
    · exact hθOrd.isTransitive _ hgt
  have hInjPow : HasInjectionIn M (cardSuccIn M a) θ :=
    hasInjectionIn_of_subset (cardSuccIn_mem ha) hSub
  -- Invert `e : θ ↠ 𝒫^M(a)`? No: `cardSuccIn M a ⊆ θ`, so `restrict e (cardSuccIn M a)` might not
  -- be injective! Instead, build a bijection `γ ≃ 𝒫^M(a)` via least preimage!
  let h := ZFSet.sep (fun p => ∃ x ξ, p = ZFSet.pair x ξ ∧ x ∈ TransitiveModel.powersetIn M a ∧
      ξ ∈ θ ∧ ZFSet.pair ξ x ∈ e ∧ ∀ η ∈ ξ, ZFSet.pair η x ∉ e)
    (ZFSet.prod (TransitiveModel.powersetIn M a) θ)
  have hhM : h ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ξ, ρ 0 = ZFSet.pair x ξ ∧ x ∈ ρ 1 ∧ ξ ∈ ρ 2 ∧
          ZFSet.pair ξ x ∈ ρ 3 ∧ ∀ η ∈ ξ, ZFSet.pair η x ∉ ρ 3) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.pair_mem 0 1 5).and (PureDelta0.ball 0 (PureDelta0.pair_mem 0 2 6).not))))
    have hD1 := hRaw.toDefinable1 (M := M) [TransitiveModel.powersetIn M a, θ, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hPowM hθM)
  -- Actually even simpler: `ran h ⊆ θ` is well-ordered of order type `γ ≤ θ`, wait: we just
  -- need `¬ HasInjectionIn M (𝒫^M a) a`, and `TransitiveModel.choice` only gives a SURJECTION!
  -- Wait: if `cardSuccIn M a` did NOT inject into `𝒫^M(a)`, then by Mostowski collapse of
  -- `S := ran h ⊆ θ`, `S` collapses to an ordinal `γ` with a BIJECTION `γ ≃ 𝒫^M(a)`!
  -- Let's collapse `S = { ξ ∈ θ | ∀ η ∈ ξ, apply e η ≠ apply e ξ }` — or even simpler:
  -- since `cardSuccIn M a` is a cardinal, use `hasInjectionIn_of_hasSurjectionIn` on a surjection
  -- `𝒫^M(a) ↠ cardSuccIn M a`? No, we need `cardSuccIn M a ↪ 𝒫^M(a)`!
  -- Wait: `h : 𝒫^M(a) ↪ θ` is an INJECTION, so `S := ran h ⊆ θ` has a BIJECTION `h : 𝒫^M(a) ≃ S`!
  -- And the Mostowski collapse `π : S ≃ γ` (an ordinal `γ ∈ M`!) gives a BIJECTION `γ ≃ 𝒫^M(a)`!
  -- By Cantor, `¬ (γ ↪ a)`, so `cardSuccIn M a ⊆ γ`, hence `cardSuccIn M a ↪ γ ≃ 𝒫^M(a)`!!
  have hhInj : IsInjection (TransitiveModel.powersetIn M a) (ran h) h := by
    refine ⟨⟨fun p hp => ?_, fun x hx => ?_⟩, fun x₁ _ x₂ _ ξ _ h1 h2 => ?_⟩
    · obtain ⟨x, hx, ξ, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hp).1
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hp⟩⟩
    · obtain ⟨ξ₀, hξ₀θ, hξ₀x⟩ := heSurj x hx
      have hne : { ξ | ξ ∈ θ ∧ ZFSet.pair ξ x ∈ e }.Nonempty := ⟨ξ₀, hξ₀θ, hξ₀x⟩
      let ξ := ZFSet.mem_wf.min _ hne
      obtain ⟨hξθ, hξx⟩ := ZFSet.mem_wf.min_mem _ hne
      have hMin : ∀ η ∈ ξ, ZFSet.pair η x ∉ e := fun η hη hηx =>
        ZFSet.mem_wf.not_lt_min { ξ | ξ ∈ θ ∧ ZFSet.pair ξ x ∈ e }
          ⟨hθOrd.isTransitive _ hξθ hη, hηx⟩ hη
      refine ⟨ξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hξθ⟩,
        x, ξ, rfl, hx, hξθ, hξx, hMin⟩, fun ξ' hξ' => ?_⟩
      obtain ⟨_, _, _, hp, _, hξ'θ, hξ'x, hMin'⟩ := ZFSet.mem_sep.mp hξ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ'θ) (hθOrd.mem hξθ) with hlt | heq | hgt
      · exact (hMin ξ' hlt hξ'x).elim
      · exact heq
      · exact (hMin' ξ hgt hξx).elim
    · obtain ⟨_, _, _, hp1, _, _, hξ1, _⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, hp2, _, _, hξ2, _⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact (isFunction_of_isFunc heFunc).2 ξ x₁ x₂ hξ1 hξ2
  have hhBij : HasBijectionIn M (TransitiveModel.powersetIn M a) (ran h) :=
    ⟨h, hhM, hhInj, hhInj.1, fun ξ hξ => by
      obtain ⟨x, hxξ⟩ := mem_ran.mp hξ
      exact ⟨x, (ZFSet.pair_mem_prod.mp (hhInj.1.1 hxξ)).1, hxξ⟩⟩
  have hSsub : ran h ⊆ θ := fun ξ hξ => by
    obtain ⟨x, hxξ⟩ := mem_ran.mp hξ
    exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hxξ).1).2
  have hSExt : IsExtensionalIn (ran h) := fun x hx y hy hext => by
    rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem (hSsub hx)) (hθOrd.mem (hSsub hy)) with
      hlt | heq | hgt
    · exact (ZFSet.mem_irrefl x ((hext x hx).mpr hlt)).elim
    · exact heq
    · exact (ZFSet.mem_irrefl y ((hext y hy).mp hgt)).elim
  have hColM := mostowskiCollapseGraph_mem (ran_mem hhM)
  let colG := mostowskiCollapseGraph (ran h)
  let γ := ran colG
  have hγM' : γ ∈ M := ran_mem hColM
  have hColBij : HasBijectionIn M (ran h) γ := by
    refine ⟨colG, hColM, ⟨⟨fun p hp => ?_, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ y _ h1 h2 => ?_⟩,
      ⟨fun p hp => ?_, fun x hx => ?_⟩, fun y hy => ?_⟩
    · obtain ⟨x, hx, rfl⟩ := mem_wfRecGraph.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hp⟩⟩
    · refine ⟨_, mem_wfRecGraph.mpr ⟨x, hx, rfl⟩, fun y hy => ?_⟩
      obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨_, _, hp1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, hp2⟩ := mem_wfRecGraph.mp h2; obtain ⟨rfl, hEq⟩ := ZFSet.pair_inj.mp hp2
      rw [wfRec_collapseStep_eq (ran h) x₁, wfRec_collapseStep_eq (ran h) x₂] at hEq
      exact mostowskiCollapse_injOn hSExt hx₁ hx₂ hEq
    · obtain ⟨x, hx, rfl⟩ := mem_wfRecGraph.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hp⟩⟩
    · refine ⟨_, mem_wfRecGraph.mpr ⟨x, hx, rfl⟩, fun y hy => ?_⟩
      obtain ⟨_, _, hp⟩ := mem_wfRecGraph.mp hy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl
    · obtain ⟨x, hxy⟩ := mem_ran.mp hy
      obtain ⟨x', hx', hp⟩ := mem_wfRecGraph.mp hxy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨x, hx', hxy⟩
  have hγOrd' : ZFSet.IsOrdinal γ := by
    have hγEq : γ = mostowskiCollapse (ran h) (ran h) := by
      ext y; rw [mem_ran, mem_mostowskiCollapse]
      constructor
      · rintro ⟨x, hxy⟩
        obtain ⟨x', hx', hp⟩ := mem_wfRecGraph.mp hxy; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ⟨x, hx', hx', (wfRec_collapseStep_eq (ran h) x).symm⟩
      · rintro ⟨x, hx, _, rfl⟩
        exact ⟨x, (wfRec_collapseStep_eq (ran h) x) ▸ mem_wfRecGraph.mpr ⟨x, hx, rfl⟩⟩
    rw [hγEq]
    refine ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun y hy z hzy => ?_, fun y hy => ?_⟩
    · obtain ⟨x, hx, _, rfl⟩ := mem_mostowskiCollapse.mp hy
      obtain ⟨w, hwS, _, rfl⟩ := mem_mostowskiCollapse.mp hzy
      exact mem_mostowskiCollapse.mpr ⟨w, hwS, hwS, rfl⟩
    · obtain ⟨x, hx, _, rfl⟩ := mem_mostowskiCollapse.mp hy
      refine ZFSet.mem_wf.induction (C := fun x => x ∈ ran h →
          ZFSet.IsOrdinal (mostowskiCollapse (ran h) x)) x (fun x ih hx => ?_) hx
      refine ZFSet.isOrdinal_iff_forall_mem_isOrdinal.mpr ⟨fun u hu v hvu => ?_, fun u hu => ?_⟩
      · obtain ⟨w, hwS, hwx, rfl⟩ := mem_mostowskiCollapse.mp hu
        obtain ⟨t, htS, htw, rfl⟩ := mem_mostowskiCollapse.mp hvu
        exact mem_mostowskiCollapse.mpr
          ⟨t, htS, (hθOrd.mem (hSsub hx)).isTransitive _ hwx htw, rfl⟩
      · obtain ⟨w, hwS, hwx, rfl⟩ := mem_mostowskiCollapse.mp hu
        exact ih w hwx hwS
  have hPowBijγ : HasBijectionIn M (TransitiveModel.powersetIn M a) γ :=
    hasBijectionIn_trans hPowM (ran_mem hhM) hγM' hhBij hColBij
  have hγBijPow : HasBijectionIn M γ (TransitiveModel.powersetIn M a) :=
    hasBijectionIn_symm hPowM hγM' hPowBijγ
  have hγNotInj : ¬ HasInjectionIn M γ a := fun hinj => by
    have hPowInj := hasInjectionIn_trans hPowM hγM' ha
      (let ⟨f, hfM, hfI, _⟩ := hPowBijγ; ⟨f, hfM, hfI⟩) hinj
    exact not_hasSurjectionIn_powersetIn ha
      (hasSurjectionIn_of_hasInjectionIn hPowM ha
        ((TransitiveModel.mem_powersetIn ha).mpr
          ⟨TransitiveModel.empty_mem M, ZFSet.empty_subset _⟩) hPowInj)
  have hSuccSubγ : cardSuccIn M a ⊆ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hγOrd' (isOrdinal_cardSuccIn ha) with hlt | heq | hgt
    · exact (hγNotInj (hasInjectionIn_of_mem_cardSuccIn ha hlt)).elim
    · rw [heq]
    · exact hγOrd'.isTransitive _ hgt
  exact hasInjectionIn_trans (cardSuccIn_mem ha) hγM' hPowM
    (hasInjectionIn_of_subset (cardSuccIn_mem ha) hSuccSubγ)
    (let ⟨f, hfM, hfI, _⟩ := hγBijPow; ⟨f, hfM, hfI⟩)

/-- An injection `a ↪ b` in `M` induces an injection `𝒫^M(a) ↪ 𝒫^M(b)` in `M` (via direct image). -/
theorem hasInjectionIn_powersetIn_of_hasInjectionIn {a b : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hinj : HasInjectionIn M a b) :
    HasInjectionIn M (TransitiveModel.powersetIn M a) (TransitiveModel.powersetIn M b) := by
  obtain ⟨f, hfM, hfInj⟩ := hinj
  have hPowA := TransitiveModel.powersetIn_mem ha
  have hPowB := TransitiveModel.powersetIn_mem hb
  let g := ZFSet.sep (fun p => ∃ X Y, p = ZFSet.pair X Y ∧ X ∈ TransitiveModel.powersetIn M a ∧
      Y ∈ TransitiveModel.powersetIn M b ∧
      (∀ y ∈ Y, ∃ x ∈ X, ZFSet.pair x y ∈ f) ∧ (∀ x ∈ X, ∀ y ∈ b, ZFSet.pair x y ∈ f → y ∈ Y))
    (ZFSet.prod (TransitiveModel.powersetIn M a) (TransitiveModel.powersetIn M b))
  have hgM : g ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=PA, 2=PB, 3=f, 4=b`
        ∃ X Y, ρ 0 = ZFSet.pair X Y ∧ X ∈ ρ 1 ∧ Y ∈ ρ 2 ∧
          (∀ y ∈ Y, ∃ x ∈ X, ZFSet.pair x y ∈ ρ 3) ∧
          (∀ x ∈ X, ∀ y ∈ ρ 4, ZFSet.pair x y ∈ ρ 3 → y ∈ Y)) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 7))).and
         (PureDelta0.ball 1 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 7).imp
           (PureDelta0.mem 0 2)))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.powersetIn M a, TransitiveModel.powersetIn M b, f, b] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hPowA hPowB)
  refine ⟨g, hgM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun X hX => ?_⟩,
    fun X₁ hX₁ X₂ hX₂ Y _ h1 h2 => ?_⟩
  · have hXM := TransitiveModel.trans hPowA hX
    let Y := ZFSet.sep (fun y => ∃ x ∈ X, ZFSet.pair x y ∈ f) b
    have hYM : Y ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ x ∈ ρ 1, ZFSet.pair x (ρ 0) ∈ ρ 2) :=
        PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
      have hD1 := hRaw.toDefinable1 (M := M) [X, f] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) hb
    have hYP : Y ∈ TransitiveModel.powersetIn M b :=
      (TransitiveModel.mem_powersetIn hb).mpr ⟨hYM, ZFSet.sep_subset⟩
    refine ⟨Y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hX, hYP⟩, X, Y, rfl, hX, hYP,
      fun y hy => (ZFSet.mem_sep.mp hy).2, fun x hx y hy hxy => ZFSet.mem_sep.mpr ⟨hy, x, hx, hxy⟩⟩,
      fun Y' hY' => ?_⟩
    obtain ⟨_, _, _, hp, _, hY'P, h1, h2⟩ := ZFSet.mem_sep.mp hY'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    ext y; rw [ZFSet.mem_sep]
    exact ⟨fun hy' => ⟨((TransitiveModel.mem_powersetIn hb).mp hY'P).2 hy', h1 y hy'⟩,
      fun ⟨hyb, x, hx, hxy⟩ => h2 x hx y hyb hxy⟩
  · obtain ⟨_, _, _, hp1, _, _, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, _, _, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hX1a := ((TransitiveModel.mem_powersetIn ha).mp hX₁).2
    have hX2a := ((TransitiveModel.mem_powersetIn ha).mp hX₂).2
    ext x; constructor
    · intro hx1
      obtain ⟨y, hxy, _⟩ := hfInj.1.2 x (hX1a hx1)
      have hyb := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxy)).2
      obtain ⟨x', hx'2, hx'y⟩ := h2a y (h1b x hx1 y hyb hxy)
      exact (hfInj.2 x (hX1a hx1) x' (hX2a hx'2) y hyb hxy hx'y) ▸ hx'2
    · intro hx2
      obtain ⟨y, hxy, _⟩ := hfInj.1.2 x (hX2a hx2)
      have hyb := (ZFSet.pair_mem_prod.mp (hfInj.1.1 hxy)).2
      obtain ⟨x', hx'1, hx'y⟩ := h1a y (h2b x hx2 y hyb hxy)
      exact (hfInj.2 x (hX2a hx2) x' (hX1a hx'1) y hyb hxy hx'y) ▸ hx'1

/-- Postcomposition with an injection `b ↪ c` gives `funsIn M a b ↪ funsIn M a c` in `M`. -/
theorem hasInjectionIn_funsIn_of_codomain {a b c : ZFSet.{u}}
    (ha : a ∈ M) (hb : b ∈ M) (hc : c ∈ M) (hinj : HasInjectionIn M b c) :
    HasInjectionIn M (TransitiveModel.funsIn M a b) (TransitiveModel.funsIn M a c) := by
  obtain ⟨e, heM, heInj⟩ := hinj
  have hFab := TransitiveModel.funsIn_mem ha hb
  have hFac := TransitiveModel.funsIn_mem ha hc
  let Φ := ZFSet.sep (fun p => ∃ f g, p = ZFSet.pair f g ∧ f ∈ TransitiveModel.funsIn M a b ∧
      g ∈ TransitiveModel.funsIn M a c ∧
      ∀ x ∈ a, ∀ y ∈ b, ZFSet.pair x y ∈ f → ∀ z ∈ c, ZFSet.pair y z ∈ e → ZFSet.pair x z ∈ g)
    (ZFSet.prod (TransitiveModel.funsIn M a b) (TransitiveModel.funsIn M a c))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=Fab, 2=Fac, 3=a, 4=b, 5=c, 6=e`
        ∃ f g, ρ 0 = ZFSet.pair f g ∧ f ∈ ρ 1 ∧ g ∈ ρ 2 ∧
          ∀ x ∈ ρ 3, ∀ y ∈ ρ 4, ZFSet.pair x y ∈ f →
            ∀ z ∈ ρ 5, ZFSet.pair y z ∈ ρ 6 → ZFSet.pair x z ∈ g) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        (PureDelta0.ball 5 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 3).imp
          (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 11).imp (PureDelta0.pair_mem 2 0 3))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M a b, TransitiveModel.funsIn M a c, a, b, c, e] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hFab hFac)
  refine ⟨Φ, hΦM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun f hf => ?_⟩,
    fun f₁ hf₁ f₂ hf₂ g _ h1 h2 => ?_⟩
  · obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn ha hb).mp hf
    let g := compFunc a b c f e
    have hgM : g ∈ M := compFunc_mem ha hb hc hfM heM
    have hgFunc : ZFSet.IsFunc a c g := isFunc_compFunc hfFunc heInj.1
    have hgFac : g ∈ TransitiveModel.funsIn M a c :=
      (TransitiveModel.mem_funsIn ha hc).mpr ⟨hgM, hgFunc⟩
    refine ⟨g, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hgFac⟩, f, g, rfl, hf, hgFac,
      fun x hx y hy hxy z hz hyz => pair_mem_compFunc.mpr ⟨hx, hz, y, hy, hxy, hyz⟩⟩,
      fun g' hg' => ?_⟩
    obtain ⟨_, _, _, hp, _, hg'Fac, hComp⟩ := ZFSet.mem_sep.mp hg'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hg'Func := ((TransitiveModel.mem_funsIn ha hc).mp hg'Fac).2
    ext u; constructor
    · intro hu
      obtain ⟨x, hx, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hg'Func.1 hu)
      obtain ⟨y, hxy, _⟩ := hfFunc.2 x hx
      have hyb := (ZFSet.pair_mem_prod.mp (hfFunc.1 hxy)).2
      obtain ⟨z', hyz', _⟩ := heInj.1.2 y hyb
      have hz'c := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyz')).2
      have hxz' := hComp x hx y hyb hxy z' hz'c hyz'
      have hzeq := (isFunction_of_isFunc hg'Func).2 x z z' hu hxz'
      exact hzeq ▸ pair_mem_compFunc.mpr ⟨hx, hz'c, y, hyb, hxy, hyz'⟩
    · intro hu
      obtain ⟨x, hx, z, hz, rfl⟩ := ZFSet.mem_prod.mp (hgFunc.1 hu)
      obtain ⟨_, _, y, hy, hxy, hyz⟩ := pair_mem_compFunc.mp hu
      exact hComp x hx y hy hxy z hz hyz
  · obtain ⟨_, _, _, hp1, _, hgFac, hC1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, _, _, hC2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hf1F := ((TransitiveModel.mem_funsIn ha hb).mp hf₁).2
    have hf2F := ((TransitiveModel.mem_funsIn ha hb).mp hf₂).2
    have hgF := ((TransitiveModel.mem_funsIn ha hc).mp hgFac).2
    ext u; constructor
    · intro hu
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf1F.1 hu)
      obtain ⟨y₂, hxy2, _⟩ := hf2F.2 x hx
      have hy₂b := (ZFSet.pair_mem_prod.mp (hf2F.1 hxy2)).2
      obtain ⟨z₁, hyz1, _⟩ := heInj.1.2 y hy
      have hz1c := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyz1)).2
      obtain ⟨z₂, hyz2, _⟩ := heInj.1.2 y₂ hy₂b
      have hz2c := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyz2)).2
      have hzeq := (isFunction_of_isFunc hgF).2 x z₁ z₂
        (hC1 x hx y hy hu z₁ hz1c hyz1) (hC2 x hx y₂ hy₂b hxy2 z₂ hz2c hyz2)
      have hyeq := heInj.2 y hy y₂ hy₂b z₂ hz2c (hzeq ▸ hyz1) hyz2
      exact hyeq ▸ hxy2
    · intro hu
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf2F.1 hu)
      obtain ⟨y₁, hxy1, _⟩ := hf1F.2 x hx
      have hy₁b := (ZFSet.pair_mem_prod.mp (hf1F.1 hxy1)).2
      obtain ⟨z₁, hyz1, _⟩ := heInj.1.2 y₁ hy₁b
      have hz1c := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyz1)).2
      obtain ⟨z₂, hyz2, _⟩ := heInj.1.2 y hy
      have hz2c := (ZFSet.pair_mem_prod.mp (heInj.1.1 hyz2)).2
      have hzeq := (isFunction_of_isFunc hgF).2 x z₁ z₂
        (hC1 x hx y₁ hy₁b hxy1 z₁ hz1c hyz1) (hC2 x hx y hy hu z₂ hz2c hyz2)
      have hyeq := heInj.2 y₁ hy₁b y hy z₂ hz2c (hzeq ▸ hyz1) hyz2
      exact hyeq ▸ hxy1

/-- Currying injection `funsIn M a (𝒫^M(b)) ↪ 𝒫^M(a × b)` inside `M`. -/
theorem hasInjectionIn_funsIn_powersetIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    HasInjectionIn M (TransitiveModel.funsIn M a (TransitiveModel.powersetIn M b))
      (TransitiveModel.powersetIn M (ZFSet.prod a b)) := by
  have hPowB := TransitiveModel.powersetIn_mem hb
  have hFunsM := TransitiveModel.funsIn_mem ha hPowB
  have hProdM := TransitiveModel.prod_mem ha hb
  have hPowProd := TransitiveModel.powersetIn_mem hProdM
  let Φ := ZFSet.sep (fun p => ∃ f S, p = ZFSet.pair f S ∧
      f ∈ TransitiveModel.funsIn M a (TransitiveModel.powersetIn M b) ∧
      S ∈ TransitiveModel.powersetIn M (ZFSet.prod a b) ∧
      (∀ z ∈ S, ∃ x y, z = ZFSet.pair x y ∧ ∃ B ∈ ran f, ZFSet.pair x B ∈ f ∧ y ∈ B) ∧
      (∀ x ∈ a, ∀ B ∈ ran f, ZFSet.pair x B ∈ f → ∀ y ∈ B, ZFSet.pair x y ∈ S))
    (ZFSet.prod (TransitiveModel.funsIn M a (TransitiveModel.powersetIn M b))
      (TransitiveModel.powersetIn M (ZFSet.prod a b)))
  have hΦM : Φ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=p, 1=Funs, 2=PowProd, 3=a`
        ∃ f S, ρ 0 = ZFSet.pair f S ∧ f ∈ ρ 1 ∧ S ∈ ρ 2 ∧
          (∀ z ∈ S, ∃ x y, z = ZFSet.pair x y ∧ ∃ B ∈ ran f, ZFSet.pair x B ∈ f ∧ y ∈ B) ∧
          (∀ x ∈ ρ 3, ∀ B ∈ ran f, ZFSet.pair x B ∈ f → ∀ y ∈ B, ZFSet.pair x y ∈ S)) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((PureDelta0.ball 0 (PureDelta0.bex_pair 0
          (PureDelta0.bex_ran 4 ((PureDelta0.pair_mem 2 0 5).and (PureDelta0.mem 1 0))))).and
         (PureDelta0.ball 5 (PureDelta0.ball_ran 2 ((PureDelta0.pair_mem 1 0 3).imp
           (PureDelta0.ball 0 (PureDelta0.pair_mem 2 0 3))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [TransitiveModel.funsIn M a (TransitiveModel.powersetIn M b),
       TransitiveModel.powersetIn M (ZFSet.prod a b), a] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hFunsM hPowProd)
  refine ⟨Φ, hΦM, ⟨fun p hp => (ZFSet.mem_sep.mp hp).1, fun f hf => ?_⟩,
    fun f₁ hf₁ f₂ hf₂ S _ h1 h2 => ?_⟩
  · obtain ⟨hfM, hfFunc⟩ := (TransitiveModel.mem_funsIn ha hPowB).mp hf
    let S := ZFSet.sep (fun z => ∃ x y, z = ZFSet.pair x y ∧
      ∃ B ∈ ran f, ZFSet.pair x B ∈ f ∧ y ∈ B) (ZFSet.prod a b)
    have hSM : S ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x y, ρ 0 = ZFSet.pair x y ∧ ∃ B ∈ ran (ρ 1), ZFSet.pair x B ∈ ρ 1 ∧ y ∈ B) :=
        PureDelta0.bex_pair 0 (PureDelta0.bex_ran 3
          ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.mem 1 0)))
      have hD1 := hRaw.toDefinable1 (M := M) [f] (by simp [hfM])
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]) hProdM
    have hSP : S ∈ TransitiveModel.powersetIn M (ZFSet.prod a b) :=
      (TransitiveModel.mem_powersetIn hProdM).mpr ⟨hSM, ZFSet.sep_subset⟩
    refine ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hf, hSP⟩, f, S, rfl, hf, hSP,
      fun z hz => (ZFSet.mem_sep.mp hz).2, fun x hx B hBran hxB y hyB => ?_⟩, fun S' hS' => ?_⟩
    · have hBP := (ZFSet.pair_mem_prod.mp (hfFunc.1 hxB)).2
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
        ⟨hx, ((TransitiveModel.mem_powersetIn hb).mp hBP).2 hyB⟩, x, y, rfl, B, hBran, hxB, hyB⟩
    · obtain ⟨_, _, _, hp, _, hS'P, h1, h2⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      ext z; rw [ZFSet.mem_sep]
      refine ⟨fun hz' => ⟨((TransitiveModel.mem_powersetIn hProdM).mp hS'P).2 hz', h1 z hz'⟩,
        fun ⟨hzab, x, y, hzeq, B, hBran, hxB, hyB⟩ => hzeq ▸
          h2 x (ZFSet.pair_mem_prod.mp (hzeq ▸ hzab)).1 B hBran hxB y hyB⟩
  · obtain ⟨_, _, _, hp1, _, _, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, hp2, _, _, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    have hf1F := ((TransitiveModel.mem_funsIn ha hPowB).mp hf₁).2
    have hf2F := ((TransitiveModel.mem_funsIn ha hPowB).mp hf₂).2
    ext u
    have hEqApp : ∀ x ∈ a, apply f₁ x = apply f₂ x := fun x hx => by
      have hx1 := pair_apply_mem (isFunction_of_isFunc hf1F) ((dom_eq_of_isFunc hf1F).symm ▸ hx)
      have hx2 := pair_apply_mem (isFunction_of_isFunc hf2F) ((dom_eq_of_isFunc hf2F).symm ▸ hx)
      ext y; constructor
      · intro hy
        obtain ⟨x', y', hp, B, _, hx'B, hy'B⟩ := h2a _ (h1b x hx _ (mem_ran.mpr ⟨x, hx1⟩) hx1 y hy)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ((isFunction_of_isFunc hf2F).2 x B _ hx'B hx2) ▸ hy'B
      · intro hy
        obtain ⟨x', y', hp, B, _, hx'B, hy'B⟩ := h1a _ (h2b x hx _ (mem_ran.mpr ⟨x, hx2⟩) hx2 y hy)
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ((isFunction_of_isFunc hf1F).2 x B _ hx'B hx1) ▸ hy'B
    constructor
    · intro hu
      obtain ⟨x, hx, B, _, rfl⟩ := ZFSet.mem_prod.mp (hf1F.1 hu)
      have hBeq := (apply_eq_of_mem (isFunction_of_isFunc hf1F) hu).symm.trans (hEqApp x hx)
      exact hBeq ▸ pair_apply_mem (isFunction_of_isFunc hf2F) ((dom_eq_of_isFunc hf2F).symm ▸ hx)
    · intro hu
      obtain ⟨x, hx, B, _, rfl⟩ := ZFSet.mem_prod.mp (hf2F.1 hu)
      have hBeq := (apply_eq_of_mem (isFunction_of_isFunc hf2F) hu).symm.trans (hEqApp x hx).symm
      exact hBeq ▸ pair_apply_mem (isFunction_of_isFunc hf1F) ((dom_eq_of_isFunc hf1F).symm ▸ hx)

end TopologyByExample.Forcing
