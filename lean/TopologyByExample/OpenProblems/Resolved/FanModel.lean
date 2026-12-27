/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Cohen.Power
public import TopologyByExample.Forcing.Cohen.Size
public import TopologyByExample.OpenProblems.Resolved.FanReflect

/-!
# A model of the reflection principle

After adding `2 ^ κ` Cohen reals to a model in which `κ` is supercompact, the continuum is `2 ^ κ`,
hence larger than `κ`, and separation of systems indexed by the continuum reflects to subsystems of
size at most `κ`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.Resolved.FanReflection

open Forcing Forcing.TransitiveModel Forcing.CohenSymmetry

section Counting

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- An injection extends to one more point on each side. -/
theorem hasInjectionIn_insert_self {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (h : HasInjectionIn M a b) : HasInjectionIn M (insert a a) (insert b b) := by
  obtain ⟨e, he, hei⟩ := h
  have key {x y : ZFSet.{u}} (hx : ZFSet.pair x y ∈ insert (ZFSet.pair a b) e) :
      (x = a ∧ y = b) ∨ (x ∈ a ∧ y ∈ b ∧ ZFSet.pair x y ∈ e) := by
    rcases ZFSet.mem_insert_iff.mp hx with hx | hx
    · exact .inl (ZFSet.pair_inj.mp hx)
    · have := ZFSet.pair_mem_prod.mp (hei.1.1 hx)
      exact .inr ⟨this.1, this.2, hx⟩
  refine ⟨insert (ZFSet.pair a b) e, insert_mem (pair_mem ha hb) he,
    ⟨fun p hp ↦ ?_, fun x hx ↦ ?_⟩, fun x _ x' _ y _ h1 h2 ↦ ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hp with rfl | hp
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, ZFSet.mem_insert _ _⟩
    · obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hei.1.1 hp)
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert_of_mem _ hx, ZFSet.mem_insert_of_mem _ hy⟩
  · rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
    · refine ⟨b, ZFSet.mem_insert _ _, fun y hy ↦ ?_⟩
      rcases key hy with h | h
      · exact h.2
      · exact (ZFSet.mem_irrefl _ h.1).elim
    · obtain ⟨y, hy, hu⟩ := hei.1.2 x hx
      refine ⟨y, ZFSet.mem_insert_of_mem _ hy, fun z hz ↦ ?_⟩
      rcases key hz with h | h
      · exact (ZFSet.mem_irrefl _ (h.1 ▸ hx)).elim
      · exact hu z h.2.2
  · rcases key h1 with h1 | h1 <;> rcases key h2 with h2 | h2
    · exact h1.1.trans h2.1.symm
    · exact (ZFSet.mem_irrefl _ (h1.2 ▸ h2.2.1)).elim
    · exact (ZFSet.mem_irrefl _ (h2.2 ▸ h1.2.1)).elim
    · exact hei.2 x h1.1 x' h2.1 y h1.2.1 h1.2.2 h2.2.2

/-- An infinite cardinal with only that many countable sequences bounds the antichains of a small
partial order satisfying the countable chain condition. -/
theorem hasInjectionIn_antichains {lam : ZFSet.{u}} (hl : lam ∈ M) (hω : ZFSet.omega ⊆ lam)
    (hseq : HasInjectionIn M (funsIn M ZFSet.omega lam) lam) (poset : ForcingPoset M)
    (hccc : HasCCC M poset) (hP : HasInjectionIn M poset.P lam) :
    HasInjectionIn M (antichainsIn M poset) lam := by
  have hW : ZFSet.omega ∈ M := omega_mem
  have hPM := poset.P_mem
  have hAM := antichainsIn_mem poset
  have hQM : insert poset.P poset.P ∈ M := insert_mem hPM hPM
  have hFM := funsIn_mem hW hQM
  have hQ : HasInjectionIn M (insert poset.P poset.P) lam :=
    hasInjectionIn_trans hQM (insert_mem hl hl) hl (hasInjectionIn_insert_self hPM hl hP)
      (hasInjectionIn_insert_card hl hω hl)
  have hex : ∀ A ∈ antichainsIn M poset, ∃ f ∈ funsIn M ZFSet.omega (insert poset.P poset.P),
      ∀ x ∈ poset.P, x ∈ A ↔ x ∈ ran f := by
    intro A hA
    obtain ⟨hA, hanti⟩ := (mem_antichainsIn poset).mp hA
    have hsub : insert poset.P A ⊆ insert poset.P poset.P := fun x hx ↦
      (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ ZFSet.mem_insert _ _)
        fun h ↦ ZFSet.mem_insert_of_mem _ (hanti.1 h)
    obtain ⟨f, hf, hr⟩ := exists_funsIn_ran_eq_of_isCountableIn (insert_mem hPM hA) hQM
      hsub (isCountableIn_insert hPM hA (hccc A hA hanti))
      (ZFSet.mem_insert poset.P A)
    refine ⟨f, hf, fun x hx ↦ ?_⟩
    rw [hr, ZFSet.mem_insert_iff]
    exact ⟨.inr, fun h ↦ h.resolve_left fun he ↦ ZFSet.mem_irrefl _ (he ▸ hx)⟩
  have hd : Definable2 M (fun A f ↦ ∀ x ∈ poset.P, x ∈ A ↔ x ∈ ran f) := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ x ∈ ρ 2, x ∈ ρ 0 ↔ x ∈ ran (ρ 1)) :=
      PureDelta0.ball 2 ((PureDelta0.mem 0 1).iff (PureDelta0.mem_ran 0 2))
    exact (h.toDefinable2 (M := M) [poset.P] (by simp [hPM])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨F, hF, hFf, hFs⟩ := exists_selector_of_definable hAM hFM hd hex
  have hinj : HasInjectionIn M (antichainsIn M poset)
      (funsIn M ZFSet.omega (insert poset.P poset.P)) := by
    refine ⟨F, hF, hFf, fun A hA B hB f _ h1 h2 ↦ ZFSet.ext fun x ↦ ?_⟩
    have e1 := hFs A hA
    have e2 := hFs B hB
    rw [apply_eq_of_mem (isFunction_of_isFunc hFf) h1] at e1
    rw [apply_eq_of_mem (isFunction_of_isFunc hFf) h2] at e2
    have hA' := ((mem_antichainsIn poset).mp hA).2.1
    have hB' := ((mem_antichainsIn poset).mp hB).2.1
    exact ⟨fun h ↦ (e2 x (hA' h)).mpr ((e1 x (hA' h)).mp h),
      fun h ↦ (e1 x (hB' h)).mpr ((e2 x (hB' h)).mp h)⟩
  exact hasInjectionIn_trans hAM hFM hl hinj (hasInjectionIn_trans hFM (funsIn_mem hW hl) hl
    (hasInjectionIn_funsIn_of_codomain hW hQM hl hQ) hseq)

/-- A cardinal equivalent to a power set of an infinite cardinal has only that many countable
sequences. -/
theorem hasInjectionIn_sequences {κ lam : ZFSet.{u}} (hκ : κ ∈ M) (hl : lam ∈ M)
    (hc : IsCardinalIn M κ) (hω : ZFSet.omega ⊆ κ) (h1 : HasInjectionIn M lam (powersetIn M κ))
    (h2 : HasInjectionIn M (powersetIn M κ) lam) :
    HasInjectionIn M (funsIn M ZFSet.omega lam) lam := by
  have hW : ZFSet.omega ∈ M := omega_mem
  have hP := powersetIn_mem hκ
  have hWκ := prod_mem hW hκ
  exact hasInjectionIn_trans (funsIn_mem hW hl) (funsIn_mem hW hP) hl
    (hasInjectionIn_funsIn_of_codomain hW hl hP h1)
    (hasInjectionIn_trans (funsIn_mem hW hP) (powersetIn_mem hWκ) hl
      (hasInjectionIn_funsIn_powersetIn hW hκ)
      (hasInjectionIn_trans (powersetIn_mem hWκ) hP hl
        (hasInjectionIn_powersetIn_of_hasInjectionIn hWκ hκ
          (hasInjectionIn_prod_of_bounds hκ hc hω hW hκ (hasInjectionIn_of_subset hW hω)
            (hasInjectionIn_refl hκ))) h2))

/-- The power set of an infinite cardinal is equivalent to a larger cardinal. -/
theorem exists_cardinal {κ : ZFSet.{u}} (hκ : κ ∈ M) (hc : IsCardinalIn M κ) :
    ∃ lam ∈ M, IsCardinalIn M lam ∧ cardSuccIn M κ ⊆ lam ∧ κ ⊆ lam ∧
      HasInjectionIn M lam (powersetIn M κ) ∧ HasInjectionIn M (powersetIn M κ) lam := by
  have hP := powersetIn_mem hκ
  obtain ⟨θ, hθ, hθo, hb⟩ := exists_hasBijectionIn_ordinal hP
  have hl := cardIn_mem hP
  have hlc := isCardinalIn_cardIn hP
  have h2 := hasInjectionIn_cardIn hP
  have hsub : cardIn M (powersetIn M κ) ⊆ θ := by
    obtain ⟨f, hf, hfi, _⟩ := hasBijectionIn_symm hθ hP hb
    exact cardIn_le_of_hasInjectionIn hP hθ hθo ⟨f, hf, hfi⟩
  have h1 : HasInjectionIn M (cardIn M (powersetIn M κ)) (powersetIn M κ) := by
    obtain ⟨f, hf, hfi, _⟩ := hb
    exact hasInjectionIn_trans hl hθ hP (hasInjectionIn_of_subset hl hsub) ⟨f, hf, hfi⟩
  have hs := cardSuccIn_mem hκ
  have hso := isOrdinal_cardSuccIn hκ
  have hsl : cardSuccIn M κ ⊆ cardIn M (powersetIn M κ) := by
    rcases ZFSet.IsOrdinal.mem_trichotomous hlc.1 hso with h | h | h
    · refine (not_hasInjectionIn_cardSuccIn hκ (hasInjectionIn_trans hs hP hκ
        (hasInjectionIn_cardSuccIn_powersetIn hκ) (hasInjectionIn_trans hP hl hκ h2
          (hasInjectionIn_of_mem_cardSuccIn hκ h)))).elim
    · exact h ▸ fun _ h ↦ h
    · exact hlc.1.isTransitive _ h
  exact ⟨_, hl, hlc, hsl, fun x hx ↦ hsl (hso.isTransitive _
    (mem_cardSuccIn_of_isOrdinal hκ hc.1) hx), h1, h2⟩

end Counting

/-- The reflection principle inside a transitive model: some infinite `K` is smaller than the
continuum, some `L` is at least the continuum, and separation of systems indexed by `L` reflects
to subsystems of size at most `K`. -/
def HypothesisIn (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∃ K ∈ N, ∃ L ∈ N, ZFSet.omega ⊆ K ∧ HasInjectionIn N (powersetIn N ZFSet.omega) L ∧
    ¬ HasInjectionIn N (powersetIn N ZFSet.omega) K ∧ ReflectIn N K L

/-- A model with a supercompact cardinal has an extension satisfying the reflection principle. -/
theorem exists_model (M : CTM.{u}) {κ : ZFSet.{u}} (h : IsSupercompactIn M.carrier κ) :
    ∃ N : CTM.{u}, HypothesisIn N.carrier := by
  obtain ⟨hκ, hωκ, hreg, hU⟩ := h
  have hω : ZFSet.omega ⊆ κ := hreg.2.1
  obtain ⟨lam, hl, hlc, hsl, hκl, h1, h2⟩ := exists_cardinal hκ hreg.1
  obtain ⟨U, _, hU⟩ := hU lam hl hlc.1 hκl
  have hS : Setting M.carrier κ lam U := ⟨hκ, hl, hωκ, hU⟩
  let P := cohenPoset M.carrier lam hl
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hl
  have hωl : ZFSet.omega ⊆ lam := fun x hx ↦ hκl (hω hx)
  have hseq := hasInjectionIn_sequences hκ hl hreg.1 hω h1 h2
  have hanti := hasInjectionIn_antichains hl hωl hseq P hccc
    (hasInjectionIn_cohenPoset_card hl hlc hωl)
  have hA := antichainsIn_mem P
  have hW : ZFSet.omega ∈ M.carrier := omega_mem
  have hF := funsIn_mem hW hA
  have hbound := hasInjectionIn_trans hF (funsIn_mem hW hl) hl
    (hasInjectionIn_funsIn_of_codomain hW hA hl hanti) hseq
  have hs := cardSuccIn_mem hκ
  have hsc := isCardinalIn_cardSuccIn hκ
  have hκs := mem_cardSuccIn_of_isOrdinal hκ hreg.1.1
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have up {x : ZFSet.{u}} (hx : x ∈ M.carrier) : x ∈ N.carrier :=
    subset_genericExtension P hG.one_mem hx
  have hpow := ccc_powersetIn_injects_funsIn_antichains M P hG hW
  have hadd := cohenPoset_hasInjectionIn_powersetIn_omega M hl hG
  have hcard := ccc_preserves_cardinals M P hccc hG hs hsc
  have hPN : powersetIn N.carrier ZFSet.omega ∈ N.carrier := powersetIn_mem omega_mem
  refine ⟨N, κ, up hκ, lam, up hl, hω, ?_, fun hi ↦ ?_, reflectIn_extension M hS hreg.1.1 hG⟩
  · obtain ⟨f, hf, hfi⟩ := hbound
    exact hasInjectionIn_trans hPN (up hF) (up hl) hpow ⟨f, up hf, hfi⟩
  · exact hcard.2 κ hκs (hasInjectionIn_trans (up hs) (up hl) (up hκ)
      (hasInjectionIn_of_subset (up hs) hsl)
      (hasInjectionIn_trans (up hl) hPN (up hκ) hadd hi))

end TopologyByExample.OpenProblems.Resolved.FanReflection
