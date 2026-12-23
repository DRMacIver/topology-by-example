/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.BridgeFins
public import TopologyByExample.Forcing.Examples.PFADefs
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.KappaCCPreservation
import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Helpers for eliminating binary Souslin trees at the final cut

Provides four standalone lemmas used in `CaptureFinal/FinalCut.lean`:

1. `exists_ground_cover_of_aleph2CC`: in an `ℵ₂`-cc forcing extension of `M`, every subset of
   a ground set `B ∈ M` of size `≤ ℵ₁` is covered by a ground set `C ∈ M` of size `≤ ℵ₁`.
2. `exists_pair_antichain_of_not_target`: if `T ∈ trees U` is not in `CaptureMarks.targets P`
   (for `P` ccc in `U`), then `U` contains an uncountable set `A ⊆ T × P.P` whose distinct
   elements either have incomparable tree nodes or incompatible `P`-conditions.
3. `exists_tail_uncountable_antichain`: if `T` is a binary Souslin tree in `U`, `Q` is ccc in
   `U`, and `U` contains an uncountable pair-antichain `A ⊆ T × Q.P`, then some `Q`-generic
   extension of `U` adds an uncountable antichain to `T`.
4. `powersetIn_val_mem_space`: bounds `powersetIn (M.extend P hG).carrier (val G X)` via
   a ground `powersetIn M (prod (dom X) P.P)` inside `space (M.extend P hG).carrier θ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull TreePoset

/-- Local helper for transitive membership. -/
private theorem memT {V : Set ZFSet.{u}} [TransitiveModel V] {x y : ZFSet.{u}}
    (hx : x ∈ V) (hy : y ∈ x) : y ∈ V :=
  TransitiveModel.trans hx hy

/-- Every ccc forcing preserves `ω₁`. -/
theorem ccc_preserves_aleph1 {M : CTM.{u}} (P : ForcingPoset M.carrier)
    (hcc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    aleph1In (M.extend P hG).carrier = aleph1In M.carrier := by
  let : TransitiveModel M.carrier := M.model
  have hsub := subset_genericExtension P hG.one_mem
  have hKcc : HasKappaCC M.carrier P (aleph1In M.carrier) :=
    fun A hA ha ↦ ⟨ZFSet.omega, omega_mem_aleph1In, hcc A hA ha⟩
  have hcardW : IsCardinalIn M.carrier ZFSet.omega.{u} :=
    ⟨isOrdinal_omega, fun α hα ⟨f, _, hinj⟩ ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hα
      have hfin : ∀ m : ℕ, ¬ ∃ g : ZFSet.{u}, IsInjection (zfNat.{u} (m + 1)) (zfNat.{u} m) g := by
        intro m; induction m with
        | zero =>
          rintro ⟨g, hg⟩
          obtain ⟨y, hy, -⟩ := hg.1.2 (zfNat 0) (zfNat_mem_iff.mpr Nat.zero_lt_one)
          exact ZFSet.notMem_empty y (by
            simpa [zfNat] using (ZFSet.pair_mem_prod.mp (hg.1.1 hy)).2)
        | succ m ih =>
          rintro ⟨g, hg⟩
          have htop : zfNat.{u} (m + 1) ∈ zfNat.{u} (m + 2) :=
            zfNat_mem_iff.mpr (Nat.lt_succ_self _)
          obtain ⟨y₀, hy₀, -⟩ := hg.1.2 (zfNat (m + 1)) htop
          let g' : ZFSet.{u} := ZFSet.pairSep (fun a b ↦
            ZFSet.pair a b ∈ g ∨ (ZFSet.pair a (zfNat m) ∈ g ∧ b = y₀))
            (zfNat (m + 1)) (zfNat m)
          refine ih ⟨g', ⟨fun p hp ↦ by
              obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
              exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
            fun a ha ↦ ?_⟩, fun a₁ ha₁ a₂ ha₂ b hb h1 h2 ↦ ?_⟩
          · obtain ⟨j, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) ha)
            have ha' : zfNat.{u} j ∈ zfNat.{u} (m + 2) :=
              zfNat_mem_iff.mpr (Nat.lt_succ_of_lt (zfNat_mem_iff.mp ha))
            obtain ⟨b, hb, hbu⟩ := hg.1.2 (zfNat j) ha'
            by_cases hbe : b = zfNat m
            · subst hbe
              have hne : y₀ ≠ zfNat m := fun he ↦ by
                have := hg.2 (zfNat (m + 1)) htop (zfNat j) ha' (zfNat m)
                  (zfNat_mem_iff.mpr (Nat.lt_succ_self m)) (he ▸ hy₀) hb
                have hjm : m + 1 = j := zfNat_injective this
                have := zfNat_mem_iff.mp ha
                omega
              have hy₀' : y₀ ∈ zfNat m := by
                have hy₀_lt := (ZFSet.pair_mem_prod.mp (hg.1.1 hy₀)).2
                obtain ⟨k, rfl⟩ := mem_omega_iff.mp
                  (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hy₀_lt)
                have hkm : k < m + 1 := zfNat_mem_iff.mp hy₀_lt
                have hkne : k ≠ m := fun he ↦ hne (congrArg zfNat he)
                exact zfNat_mem_iff.mpr (by omega)
              refine ⟨y₀, Filling.pair_mem_pairSep.mpr ⟨ha, hy₀', .inr ⟨hb, rfl⟩⟩, fun b' hb' ↦ ?_⟩
              rcases (Filling.pair_mem_pairSep.mp hb').2.2 with h1 | ⟨-, rfl⟩
              · exact (ZFSet.mem_irrefl (zfNat m)
                  (hbu b' h1 ▸ (Filling.pair_mem_pairSep.mp hb').2.1)).elim
              · rfl
            · have hbm' : b ∈ zfNat m := by
                have hb_lt := (ZFSet.pair_mem_prod.mp (hg.1.1 hb)).2
                obtain ⟨k, rfl⟩ := mem_omega_iff.mp
                  (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) hb_lt)
                have hkm : k < m + 1 := zfNat_mem_iff.mp hb_lt
                have hkne : k ≠ m := fun he ↦ hbe (congrArg zfNat he)
                exact zfNat_mem_iff.mpr (by omega)
              refine ⟨b, Filling.pair_mem_pairSep.mpr ⟨ha, hbm', .inl hb⟩, fun b' hb' ↦ ?_⟩
              rcases (Filling.pair_mem_pairSep.mp hb').2.2 with h1 | ⟨h2, -⟩
              · exact hbu b' h1
              · exact (hbe (hbu (zfNat m) h2).symm).elim
          · obtain ⟨j₁, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) ha₁)
            obtain ⟨j₂, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (m + 1)) ha₂)
            have ha₁' : zfNat.{u} j₁ ∈ zfNat.{u} (m + 2) :=
              zfNat_mem_iff.mpr (Nat.lt_succ_of_lt (zfNat_mem_iff.mp ha₁))
            have ha₂' : zfNat.{u} j₂ ∈ zfNat.{u} (m + 2) :=
              zfNat_mem_iff.mpr (Nat.lt_succ_of_lt (zfNat_mem_iff.mp ha₂))
            have hb' : b ∈ zfNat.{u} (m + 1) := by
              obtain ⟨k, rfl⟩ := mem_omega_iff.mp
                (isOrdinal_omega.isTransitive _ (zfNat_mem_omega m) hb)
              exact zfNat_mem_iff.mpr (Nat.lt_succ_of_lt (zfNat_mem_iff.mp hb))
            rcases (Filling.pair_mem_pairSep.mp h1).2.2 with h1a | ⟨h1b, rfl⟩ <;>
            rcases (Filling.pair_mem_pairSep.mp h2).2.2 with h2a | ⟨h2b, h2c⟩
            · exact hg.2 _ ha₁' _ ha₂' b hb' h1a h2a
            · rw [h2c] at h1a
              have := zfNat_injective (hg.2 _ ha₁' (zfNat (m + 1)) htop y₀
                (ZFSet.pair_mem_prod.mp (hg.1.1 hy₀)).2 h1a hy₀)
              have := zfNat_mem_iff.mp ha₁; omega
            · exact (by
                have := zfNat_injective (hg.2 _ ha₂' (zfNat (m + 1)) htop _
                  (ZFSet.pair_mem_prod.mp (hg.1.1 hy₀)).2 h2a hy₀)
                have := zfNat_mem_iff.mp ha₂; omega)
            · exact hg.2 _ ha₁' _ ha₂' (zfNat m)
                (zfNat_mem_iff.mpr (Nat.lt_succ_self m)) h1b h2b
      exact hfin n ⟨ZFSet.sep (fun p ↦ ∃ a ∈ zfNat (n + 1), ∃ b ∈ zfNat n, p = ZFSet.pair a b) f,
        ⟨fun p hp ↦ by
            obtain ⟨-, a, ha, b, hb, rfl⟩ := ZFSet.mem_sep.mp hp
            exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩,
          fun a ha ↦ by
            obtain ⟨b, hb, hbu⟩ := hinj.1.2 a
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1)) ha)
            have hbn := (ZFSet.pair_mem_prod.mp (hinj.1.1 hb)).2
            exact ⟨b, ZFSet.mem_sep.mpr ⟨hb, a, ha, b, hbn, rfl⟩,
              fun b' hb' ↦ hbu b' (ZFSet.sep_subset hb')⟩⟩,
        fun a₁ ha₁ a₂ ha₂ b hb h1 h2 ↦
          hinj.2 a₁ (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1)) ha₁)
            a₂ (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (n + 1)) ha₂) b hb
            (ZFSet.sep_subset h1) (ZFSet.sep_subset h2)⟩⟩
  obtain ⟨h1reg, hW1⟩ := isRegularCardinalIn_cardSuccIn (M := M.carrier)
    omega_mem hcardW (fun _ h ↦ h)
  have h1card : IsCardinalIn (M.extend P hG).carrier (aleph1In M.carrier) :=
    hasKappaCC_preserves_cardinals_ge M P aleph1In_mem h1reg hW1 hKcc hG
      aleph1In_mem isCardinalIn_aleph1In (fun _ h ↦ h)
  rcases h1card.1.mem_trichotomous (isCardinalIn_cardSuccIn (M := (M.extend P hG).carrier)
      (hsub omega_mem)).1 with hlt | heq | hgt
  · exact (h1card.2 ZFSet.omega (mem_cardSuccIn_of_isOrdinal omega_mem isOrdinal_omega)
      (hasInjectionIn_of_mem_cardSuccIn (hsub omega_mem) hlt)).elim
  · exact heq.symm
  · obtain ⟨f, hf, hi⟩ := hasInjectionIn_of_mem_cardSuccIn omega_mem hgt
    exact (not_hasInjectionIn_cardSuccIn (M := (M.extend P hG).carrier)
      (hsub omega_mem) ⟨f, hsub hf, hi⟩).elim

/-- Canonical `Q`-name for the generic filter `genericSet Q G`. -/
private theorem exists_gen_name {U : CTM.{u}} (Q : ForcingPoset U.carrier) :
    ∃ τG ∈ U.carrier, IsName Q.P τG ∧
      ∀ {H : Set ZFSet.{u}}, IsGeneric Q H → val H τG = genericSet Q H := by
  let : TransitiveModel U.carrier := U.model
  have hdef : Definable2 U.carrier fun p z ↦ z = ZFSet.pair (check Q.one p) p := by
    have hc : Definable3 U.carrier fun c o p ↦ c = check o p :=
      CaptureCanonical.definable (V := U.carrier) CaptureMarks.checked_any
    have hc' : Definable2 U.carrier fun p c ↦ c = check Q.one p :=
      ((hc.reindex (fun | 0 => 2 | 1 => 0 | _ => 1)).spec Q.one_mem).of_iff fun _ _ ↦ by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    let hpair : DefinablePred U.carrier fun ρ ↦ ρ 2 = ZFSet.pair (ρ 0) (ρ 1) :=
      (Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty 0 1 2).toDefinable
    exact (DefinablePred.ex ((hc'.reindex (fun | 0 => 1 | _ => 0)).and hpair)).of_iff fun ρ hρ ↦ by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact ⟨fun ⟨c, _, hc', hpr⟩ ↦ hc' ▸ hpr,
        fun hpr ↦ ⟨check Q.one (ρ 0), check_mem Q.one_mem (hρ 0), rfl, hpr⟩⟩
  obtain ⟨τG, hτGU, hτGiff⟩ := replacement_of_definable hdef Q.P_mem
    (fun p hp ↦ ⟨ZFSet.pair (check Q.one p) p,
      ⟨pair_mem (check_mem Q.one_mem (memT Q.P_mem hp)) (memT Q.P_mem hp), rfl⟩,
      fun _ h ↦ h.2⟩)
  refine ⟨τG, hτGU, isName_iff.mpr fun z hz ↦ ?_, fun {H} hH ↦ ?_⟩
  · obtain ⟨-, p, hp, rfl⟩ := (hτGiff z).mp hz
    exact ⟨check Q.one p, p, rfl, hp, isName_check Q.one_mem_P _⟩
  · ext x; rw [mem_val, mem_genericSet hH.subset]; constructor
    · rintro ⟨σ, p, hzp, hpH, rfl⟩
      obtain ⟨-, p', hp', he⟩ := (hτGiff _).mp hzp
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rw [val_check hH.one_mem]; exact hpH
    · intro hxH
      have hxP := hH.subset hxH
      exact ⟨check Q.one x, x,
        (hτGiff _).mpr ⟨pair_mem (check_mem Q.one_mem (memT Q.P_mem hxP))
          (memT Q.P_mem hxP), x, hxP, rfl⟩,
        hxH, val_check hH.one_mem x⟩

/-- A set of pairs `A ⊆ T × Q.P` whose members with distinct tree nodes either have
incomparable nodes or incompatible `Q`-conditions. -/
def IsPairAntichain {V : Set ZFSet.{u}} [TransitiveModel V]
    (Q : ForcingPoset V) (T A : ZFSet.{u}) : Prop :=
  A ⊆ ZFSet.prod T Q.P ∧
  ∀ x₁ ∈ T, ∀ s₁ ∈ Q.P, ∀ x₂ ∈ T, ∀ s₂ ∈ Q.P,
    ZFSet.pair x₁ s₁ ∈ A → ZFSet.pair x₂ s₂ ∈ A →
    x₁ ≠ x₂ → (x₁ ⊆ x₂ ∨ x₂ ⊆ x₁) → ¬ Q.Compat s₁ s₂

/-- Helper: `dom x ⊆ β` from pair membership. -/
private theorem dom_subset_of_pairs {x β : ZFSet.{u}}
    (h : ∀ ξ b, ZFSet.pair ξ b ∈ x → ξ ∈ β) : dom x ⊆ β := fun ξ hξ ↦ by
  obtain ⟨b, hb⟩ := mem_dom.mp hξ
  exact h ξ b hb

/-- A single `ZFFormula` expressing `∀ p ∈ ρ 1, ∀ x s, p = (x, s) → s ∈ ρ 0 →
∀ ξ b, (ξ, b) ∈ x → ξ ∈ ρ 2`. -/
private def phiBoundDom : ZFFormula :=
  .not (.ex (.and (.mem 0 2)
    (.ex (.ex (.and (ZFFormula.isPair 1 0 2)
      (.and (.mem 0 3)
        (.ex (.ex (.ex (.and (ZFFormula.isPair 2 1 0)
          (.and (.mem 0 4) (.not (.mem 2 8)))))))))))))

/-- Semantics of `phiBoundDom` over any transitive class `W`. -/
private theorem realize_phiBoundDom {W : Set ZFSet.{u}} [TransitiveModel W]
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ W) :
    Realize W phiBoundDom ρ ↔
      ∀ x s, ZFSet.pair x s ∈ ρ 1 → s ∈ ρ 0 → ∀ ξ b, ZFSet.pair ξ b ∈ x → ξ ∈ ρ 2 := by
  have htr : IsTransitiveClass W := fun _ _ ha hb ↦ memT ha hb
  simp only [phiBoundDom, realize_not, realize_ex, realize_and, realize_mem]
  constructor
  · intro hn x s hxs hs ξ b hξb
    by_contra hξ
    have hpW : ZFSet.pair x s ∈ W := memT (hρ 1) hxs
    have hxW : x ∈ W :=
      memT (memT hpW (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
    have hsW : s ∈ W :=
      memT (memT hpW (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))
    have hqW : ZFSet.pair ξ b ∈ W := memT hxW hξb
    have hξW : ξ ∈ W :=
      memT (memT hqW (ZFSet.mem_pair.mpr (.inl rfl))) (ZFSet.mem_singleton.mpr rfl)
    have hbW : b ∈ W :=
      memT (memT hqW (ZFSet.mem_pair.mpr (.inr rfl))) (ZFSet.mem_pair.mpr (.inr rfl))
    exact hn ⟨ZFSet.pair x s, hpW, hxs, x, hxW, s, hsW,
      (ZFFormula.realize_isPair htr hpW).mpr rfl,
      hs, ξ, hξW, b, hbW, ZFSet.pair ξ b, hqW,
      (ZFFormula.realize_isPair htr hqW).mpr rfl,
      hξb, hξ⟩
  · rintro h ⟨p, hpW, hpA, x, _, s, _, hisp, hsG, ξ, _, b, _, q, hqW, hisq, hqx, hξ⟩
    have hpe := (ZFFormula.realize_isPair htr hpW).mp hisp
    have hqe := (ZFFormula.realize_isPair htr hqW).mp hisq
    simp only [envCons_zero, envCons_succ] at hpe hqe hpA hsG hqx hξ
    subst hpe; subst hqe
    exact hξ (h x s hpA hsG ξ b hqx)

/-- Each single level of a binary Souslin tree is countable. -/
private theorem level_isCountableIn {V : Set ZFSet.{u}} [TransitiveModel V]
    {T α : ZFSet.{u}} (hT : IsBinarySouslinTreeIn V T) (hTV : T ∈ V) (hαV : α ∈ V) :
    IsCountableIn V (ZFSet.sep (fun x ↦ dom x = α) T) :=
  hT.2.2.2.2.2 _ (sep_mem_of_definable (by zfdef) hTV) ZFSet.sep_subset
    fun s hs t ht hne hst ↦ by
      have hsα := (ZFSet.mem_sep.mp hs).2
      have htα := (ZFSet.mem_sep.mp ht).2
      obtain ⟨α₁, -, hf₁⟩ := hT.1 s (ZFSet.sep_subset hs)
      obtain ⟨α₂, -, hf₂⟩ := hT.1 t (ZFSet.sep_subset ht)
      have hd₁ : dom s = α₁ := by
        ext δ; rw [mem_dom]; constructor
        · rintro ⟨b, hb⟩; exact (ZFSet.pair_mem_prod.mp (hf₁.1 hb)).1
        · intro hδ; exact ⟨(hf₁.2 δ hδ).choose, (hf₁.2 δ hδ).choose_spec.1⟩
      have hd₂ : dom t = α₂ := by
        ext δ; rw [mem_dom]; constructor
        · rintro ⟨b, hb⟩; exact (ZFSet.pair_mem_prod.mp (hf₂.1 hb)).1
        · intro hδ; exact ⟨(hf₂.2 δ hδ).choose, (hf₂.2 δ hδ).choose_spec.1⟩
      exact hne (ZFSet.ext fun p ↦ ⟨fun h ↦ hst h, fun h ↦ by
        obtain ⟨δ, hδ, b, -, rfl⟩ := ZFSet.mem_prod.mp (hf₂.1 h)
        have hδ1 : δ ∈ α₁ := by rw [← hd₁, hsα, ← htα, hd₂]; exact hδ
        obtain ⟨b', hb', -⟩ := hf₁.2 δ hδ1
        have he := (hf₂.2 δ hδ).choose_spec.2
        exact (he b h |>.trans (he b' (hst hb')).symm) ▸ hb'⟩)

/-- For a binary Souslin tree `T`, the initial segment `{ x ∈ T | dom x ∈ γ }` is countable
for every `γ ∈ aleph1In V`. -/
private theorem initial_isCountableIn {V : Set ZFSet.{u}} [TransitiveModel V]
    {T γ : ZFSet.{u}} (hT : IsBinarySouslinTreeIn V T) (hTV : T ∈ V)
    (hγ1 : γ ∈ aleph1In V) :
    IsCountableIn V (ZFSet.sep (fun x ↦ dom x ∈ γ) T) := by
  have hγV : γ ∈ V := memT aleph1In_mem hγ1
  have hγCnt : IsCountableIn V γ := hasInjectionIn_of_mem_cardSuccIn omega_mem hγ1
  let Lv (α : ZFSet.{u}) := ZFSet.sep (fun x ↦ dom x = α) T
  have hdef : Definable2 V fun α s ↦ s = Lv α := by
    have hD : DefinablePred V fun ρ ↦ dom (ρ 0) = ρ 1 := by zfdef
    have h1 := DefinablePred.ball TransitiveModel.trans 1
      ((Delta0Pred.mem_const hTV 0).toDefinable.and hD)
    have h2 := DefinablePred.ball_const TransitiveModel.trans hTV
      (hD.imp (Delta0Pred.mem TransitiveModel.nonempty 0 2).toDefinable)
    refine (h1.and h2).of_iff fun ρ _ ↦ ?_
    simp only [envCons_zero, envCons_succ]
    constructor
    · rintro ⟨ha, hb⟩; ext x; rw [ZFSet.mem_sep]
      exact ⟨fun hx ↦ ha x hx, fun ⟨h1, h2⟩ ↦ hb x h1 h2⟩
    · intro h; rw [h]
      exact ⟨fun x hx ↦ ZFSet.mem_sep.mp hx, fun x h1 h2 ↦ ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩
  have hLvM (α : ZFSet.{u}) (hαV : α ∈ V) : Lv α ∈ V := sep_mem_of_definable (by zfdef) hTV
  obtain ⟨ℱ, hℱV, hℱiff⟩ := replacement_of_definable hdef hγV
    (fun α hα ↦ ⟨Lv α, ⟨hLvM α (memT hγV hα), rfl⟩, fun _ h ↦ h.2⟩)
  have hℱCnt : IsCountableIn V ℱ :=
    hasInjectionIn_trans hℱV hγV omega_mem
      (hasInjectionIn_of_hasSurjectionIn hℱV hγV
        ⟨ZFSet.pairSep (fun α s ↦ s = Lv α) γ ℱ, pairSep_mem hdef hγV hℱV,
         ⟨fun p hp ↦ by
            obtain ⟨α, hα, s, hs, rfl, -⟩ := ZFSet.mem_pairSep.mp hp
            exact ZFSet.pair_mem_prod.mpr ⟨hα, hs⟩,
          fun α hα ↦ ⟨Lv α, Filling.pair_mem_pairSep.mpr
            ⟨hα, (hℱiff _).mpr ⟨hLvM α (memT hγV hα), α, hα, rfl⟩, rfl⟩,
            fun _ hs ↦ (Filling.pair_mem_pairSep.mp hs).2.2⟩⟩,
         fun s hs ↦ by
           obtain ⟨-, α, hα, he⟩ := (hℱiff s).mp hs
           exact ⟨α, hα, Filling.pair_mem_pairSep.mpr ⟨hα, hs, he⟩⟩⟩)
      hγCnt
  have hUCnt : IsCountableIn V (ZFSet.sUnion ℱ) :=
    isCountableIn_sUnion_of_isCountableIn hℱV hℱCnt fun s hs ↦ by
      obtain ⟨-, α, hα, rfl⟩ := (hℱiff s).mp hs
      exact level_isCountableIn hT hTV (memT hγV hα)
  have heq : ZFSet.sep (fun x ↦ dom x ∈ γ) T = ZFSet.sUnion ℱ := by
    ext x; rw [ZFSet.mem_sep, ZFSet.mem_sUnion]; constructor
    · rintro ⟨hxT, hd⟩
      exact ⟨Lv (dom x), (hℱiff _).mpr ⟨hLvM _ (memT hγV hd), dom x, hd, rfl⟩,
        ZFSet.mem_sep.mpr ⟨hxT, rfl⟩⟩
    · rintro ⟨s, hs, hxs⟩
      obtain ⟨-, α, hα, rfl⟩ := (hℱiff s).mp hs
      obtain ⟨hxT, hd⟩ := ZFSet.mem_sep.mp hxs
      exact ⟨hxT, hd ▸ hα⟩
  exact heq ▸ hUCnt

/-- In an `ℵ₂`-cc extension preserving `ℵ₁`, every subset of a ground set `B` of size `≤ ℵ₁`
is covered by a ground set `C ⊆ B` of size `≤ ℵ₁`. -/
theorem exists_ground_cover_of_aleph2CC (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    {B S : ZFSet.{u}} (hBM : B ∈ M.carrier)
    (hSW : S ∈ (M.extend P hG).carrier) (hSB : S ⊆ B)
    (hSsz : HasInjectionIn (M.extend P hG).carrier S (aleph1In (M.extend P hG).carrier)) :
    ∃ C ∈ M.carrier, C ⊆ B ∧ S ⊆ C ∧ HasInjectionIn M.carrier C (aleph1In M.carrier) := by
  let W := (M.extend P hG).carrier
  let : TransitiveModel W := (M.extend P hG).model
  have hsub : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  have ha₁M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  rcases ZFSet.eq_empty_or_nonempty S with rfl | ⟨x₀, hx₀S⟩
  · exact ⟨∅, empty_mem _, ZFSet.empty_subset _, ZFSet.empty_subset _,
      hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _)⟩
  rw [h1] at hSsz
  obtain ⟨φ, hφ, hφf, hφs⟩ := hasSurjectionIn_of_hasInjectionIn hSW (hsub ha₁M) hx₀S hSsz
  have hφB : ZFSet.IsFunc (aleph1In M.carrier) B φ := ⟨fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hφf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hSB hb⟩, hφf.2⟩
  obtain ⟨Φ, hΦ, hΦf, hΦd, hΦc, hΦm⟩ := hasKappaCC_approx M P aleph2In_mem
    (fun A hA ha ↦ ⟨_, aleph1In_mem_aleph2In, hcc A hA ha⟩) hG ha₁M hBM hφ hφB
  refine ⟨ZFSet.sUnion (ran Φ), sUnion_mem (ran_mem hΦ), ?_, ?_,
    hasInjectionIn_sUnion_of_indexed_card ha₁M isCardinalIn_aleph1In omega_subset_aleph1In ha₁M
      (hasInjectionIn_refl ha₁M) hΦ hΦf hΦd fun x hx ↦ ?_⟩
  · intro c hc
    obtain ⟨D, hD, hcD⟩ := ZFSet.mem_sUnion.mp hc
    obtain ⟨x, hx⟩ := mem_ran.mp hD
    have hxd : x ∈ aleph1In M.carrier := hΦd ▸ mem_dom.mpr ⟨D, hx⟩
    exact (hΦc x hxd).1 ((apply_eq_of_mem hΦf hx).symm ▸ hcD)
  · intro f hf
    obtain ⟨ξ, hξ, hξf⟩ := hφs f hf
    exact ZFSet.mem_sUnion.mpr ⟨apply Φ ξ, mem_ran.mpr ⟨ξ, pair_apply_mem hΦf (hΦd.symm ▸ hξ)⟩,
      apply_eq_of_mem (isFunction_of_isFunc hφf) hξf ▸ hΦm ξ hξ⟩
  · obtain ⟨δ, hδ, hi⟩ := (hΦc x hx).2
    have hδM := memT aleph2In_mem hδ
    have hxM : apply Φ x ∈ M.carrier :=
      memT (ran_mem hΦ) (mem_ran.mpr ⟨x, pair_apply_mem hΦf (hΦd.symm ▸ hx)⟩)
    exact hasInjectionIn_trans hxM hδM ha₁M hi (hasInjectionIn_of_mem_cardSuccIn ha₁M hδ)

/-- If `T ∈ trees U` is not in `CaptureMarks.targets P` (for `P` ccc in `U`), then `U`
contains a pair-antichain `A ⊆ T × P.P` whose domain is uncountable in `U`. -/
theorem exists_pair_antichain_of_not_target (U : CTM.{u}) (P : ForcingPoset U.carrier)
    (hPcc : HasCCC U.carrier P) {T : ZFSet.{u}}
    (hT : T ∈ trees U.carrier) (hnot : T ∉ CaptureMarks.targets P) :
    ∃ A ∈ U.carrier, IsPairAntichain P T A ∧ ¬ IsCountableIn U.carrier (dom A) := by
  let : TransitiveModel U.carrier := U.model
  have hT_sub := (mem_trees.mp hT).2
  have hTU : T ∈ U.carrier := (mem_trees.mp hT).1
  have hno_all : ¬ ∀ G (hG : IsGeneric P G), T ∈ trees (U.extend P hG).carrier :=
    fun hall ↦ hnot (CaptureMarks.mem_targets.mpr ⟨hT, hall⟩)
  push Not at hno_all
  obtain ⟨G, hG, hT_dead⟩ := hno_all
  let W := (U.extend P hG).carrier
  let : TransitiveModel W := (U.extend P hG).model
  have hsub : U.carrier ⊆ W := subset_genericExtension P hG.one_mem
  have h1_eq : aleph1In W = aleph1In U.carrier := ccc_preserves_aleph1 P hPcc hG
  have hunc_anti : ∃ B ∈ W, B ⊆ T ∧
      (∀ s ∈ B, ∀ t ∈ B, s ≠ t → ¬ s ⊆ t) ∧ ¬ IsCountableIn W B := by
    by_contra hno; push Not at hno
    exact hT_dead ((mem_trees).mpr ⟨hsub hTU,
      ⟨fun t ht ↦ h1_eq ▸ hT_sub.1 t ht, hT_sub.2.1, hT_sub.2.2.1, hT_sub.2.2.2.1,
       fun t ht β hβ hle ↦ hT_sub.2.2.2.2.1 t ht β (h1_eq ▸ hβ) hle, hno⟩⟩)
  obtain ⟨B, hBW, hBT, hBanti, hBunc⟩ := hunc_anti
  obtain ⟨τ, hτU, hτN, hτVal⟩ := hBW
  let φAnti : ZFFormula :=
    .not (.ex (.ex (.and (.mem 1 2) (.and (.mem 0 2)
      (.and (.not (.eq 1 0)) (.ex (.and (.mem 0 4)
        (.and (.not (.ex (.and (.mem 0 3) (.not (.mem 0 1)))))
              (.not (.ex (.and (.mem 0 2) (.not (.mem 0 1)))))))))))))
  have hφ_def : ∀ {V : Set ZFSet.{u}} [TransitiveModel V] (ρ : ℕ → ZFSet.{u}),
      Realize V φAnti ρ ↔ ∀ x ∈ V, ∀ y ∈ V, x ∈ ρ 0 → y ∈ ρ 0 → x ≠ y →
        ¬ (∃ z ∈ V, z ∈ ρ 1 ∧ x ⊆ z ∧ y ⊆ z) := by
    intro V _ ρ
    simp only [φAnti, realize_not, realize_ex, realize_and, realize_mem, realize_eq,
      envCons_zero, envCons_succ]
    constructor
    · rintro hn x hx y hy hx0 hy0 hne ⟨z, hz, hz1, hxz, hyz⟩
      exact hn ⟨x, hx, y, hy, hx0, hy0, hne, z, hz, hz1,
        fun ⟨w, _, hwx, hnw⟩ ↦ hnw (hxz hwx),
        fun ⟨w, _, hwy, hnw⟩ ↦ hnw (hyz hwy)⟩
    · rintro h ⟨x, hx, y, hy, hx0, hy0, hne, z, hz, hz1, hxz, hyz⟩
      exact h x hx y hy hx0 hy0 hne ⟨z, hz, hz1,
        fun w hw ↦ Classical.byContradiction fun hnw ↦ hxz ⟨w, memT hx hw, hw, hnw⟩,
        fun w hw ↦ Classical.byContradiction fun hnw ↦ hyz ⟨w, memT hy hw, hw, hnw⟩⟩
  have hAntiR : Realize W φAnti (val G ∘ fun | 0 => τ | _ => check P.one T) := by
    rw [hφ_def]; simp only [Function.comp_apply, hτVal, val_check hG.one_mem]
    rintro x _ y _ hxB hyB hne ⟨z, -, hzT, hxz, hyz⟩
    have hxT := hBT hxB; have hyT := hBT hyB
    obtain ⟨α₁, hα₁, hf₁⟩ := hT_sub.1 x hxT
    obtain ⟨α₂, hα₂, hf₂⟩ := hT_sub.1 y hyT
    have hcomp_eq : ∀ {a b : ZFSet.{u}}, a ∈ T → b ∈ T → a ⊆ z → b ⊆ z →
        ∀ α₁ α₂, ZFSet.IsFunc α₁ (zfNat 2) a → ZFSet.IsFunc α₂ (zfNat 2) b →
        α₁ ⊆ α₂ → a ⊆ b := fun {a b} _ _ haz hbz α₁ α₂ hfa hfb hsub1 p hp ↦ by
      obtain ⟨γ, hγ, c, -, rfl⟩ := ZFSet.mem_prod.mp (hfa.1 hp)
      obtain ⟨c', hp', -⟩ := hfb.2 γ (hsub1 hγ)
      obtain ⟨α₃, -, hf₃⟩ := hT_sub.1 z hzT
      have h1z := haz hp; have h2z := hbz hp'
      have he := (hf₃.2 γ (ZFSet.pair_mem_prod.mp (hf₃.1 h1z)).1).choose_spec.2
      exact (he c h1z |>.trans (he c' h2z).symm) ▸ hp'
    rcases (isOrdinal_aleph1In.mem hα₁).mem_trichotomous (isOrdinal_aleph1In.mem hα₂)
      with hlt | rfl | hgt
    · exact hBanti x hxB y hyB hne
        (hcomp_eq hxT hyT hxz hyz α₁ α₂ hf₁ hf₂ ((isOrdinal_aleph1In.mem hα₂).subset_of_mem hlt))
    · exact hBanti x hxB y hyB hne (hcomp_eq hxT hyT hxz hyz α₁ α₁ hf₁ hf₂ subset_rfl)
    · exact hBanti y hyB x hxB hne.symm
        (hcomp_eq hyT hxT hyz hxz α₂ α₁ hf₂ hf₁ ((isOrdinal_aleph1In.mem hα₁).subset_of_mem hgt))
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φAnti
    (fun i ↦ by cases i <;> [exact hτU; exact check_mem P.one_mem hTU])
    (fun i ↦ by cases i <;> [exact hτN; exact isName_check P.one_mem_P _])).mp hAntiR
  have hp₀P := hG.subset hp₀G
  have hp₀U := memT P.P_mem hp₀P
  let A := ZFSet.sep (fun pr ↦ ∃ x ∈ T, ∃ s ∈ P.P,
      pr = ZFSet.pair x s ∧ P.Le s p₀ ∧ ForcesMem P s (check P.one x) τ) (ZFSet.prod T P.P)
  have hAU : A ∈ U.carrier := by
    have hFM : Definable2 U.carrier fun s x ↦ ForcesMem P s x τ :=
      ((definable3_forcesMem P).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hτU
    have hChk : Definable2 U.carrier fun x c ↦ c = check P.one x :=
      (((CaptureCanonical.definable (V := U.carrier) CaptureMarks.checked_any).reindex
        (fun | 0 => 2 | 1 => 0 | _ => 1)).spec P.one_mem).of_iff fun _ _ ↦ by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    have hD1 : Definable1 U.carrier fun pr ↦ ∃ x ∈ T, ∃ s ∈ P.P,
        pr = ZFSet.pair x s ∧ P.Le s p₀ ∧ ForcesMem P s (check P.one x) τ :=
      (DefinablePred.bex_const TransitiveModel.trans hTU
        (DefinablePred.bex_const TransitiveModel.trans P.P_mem
          ((Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty 1 0 2).toDefinable.and
            (((P.delta0_le 1 0).spec hp₀U).toDefinable.and
              (DefinablePred.ex ((hChk.reindex (fun | 0 => 2 | _ => 0)).and
                (hFM.reindex (fun | 0 => 1 | _ => 0)))))))).of_iff fun ρ _ ↦ by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        refine exists_congr fun x ↦ and_congr_right fun hx ↦
          exists_congr fun s ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦ and_congr_right fun _ ↦ ?_
        constructor
        · rintro ⟨c, _, hc', hF⟩
          change c = check P.one x at hc'; subst hc'; exact hF
        · intro hF; exact ⟨check P.one x, check_mem P.one_mem (memT hTU hx), rfl, hF⟩
    exact sep_mem_of_definable hD1 (prod_mem hTU P.P_mem)
  have hApair : IsPairAntichain P T A := by
    refine ⟨ZFSet.sep_subset,
      fun x₁ hx₁ s₁ hs₁ x₂ hx₂ s₂ hs₂ h1 h2 hxeq hcomp ⟨w, hwP, hw₁, hw₂⟩ ↦ ?_⟩
    obtain ⟨-, _, _, _, -, hp1, h1le, h1F⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨-, _, _, _, -, hp2, -, h2F⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨H, hH, hwH⟩ := exists_generic U P hwP
    have hs1H := hH.upward hwH hs₁ hw₁
    have hs2H := hH.upward hwH hs₂ hw₂
    have hp₀H := hH.upward hs1H hp₀P h1le
    let ρ1 : ℕ → ZFSet.{u} := envCons (check P.one x₁) (fun _ ↦ τ)
    let ρ2 : ℕ → ZFSet.{u} := envCons (check P.one x₂) (fun _ ↦ τ)
    let ρA : ℕ → ZFSet.{u} := envCons τ (fun _ ↦ check P.one T)
    have hρ1M : ∀ i, ρ1 i ∈ U.carrier := fun i ↦ by
      cases i <;> [exact check_mem P.one_mem (memT hTU hx₁); exact hτU]
    have hρ1N : ∀ i, IsName P.P (ρ1 i) := fun i ↦ by
      cases i <;> [exact isName_check P.one_mem_P _; exact hτN]
    have hρ2M : ∀ i, ρ2 i ∈ U.carrier := fun i ↦ by
      cases i <;> [exact check_mem P.one_mem (memT hTU hx₂); exact hτU]
    have hρ2N : ∀ i, IsName P.P (ρ2 i) := fun i ↦ by
      cases i <;> [exact isName_check P.one_mem_P _; exact hτN]
    have hρAM : ∀ i, ρA i ∈ U.carrier := fun i ↦ by
      cases i <;> [exact hτU; exact check_mem P.one_mem hTU]
    have hρAN : ∀ i, IsName P.P (ρA i) := fun i ↦ by
      cases i <;> [exact hτN; exact isName_check P.one_mem_P _]
    have hx1B : x₁ ∈ val H τ := by
      have htr := (truth_lemma hH (.mem 0 1) hρ1M hρ1N).mpr ⟨s₁, hs1H, h1F⟩
      simpa [ρ1, val_check hH.one_mem] using htr
    have hx2B : x₂ ∈ val H τ := by
      have htr := (truth_lemma hH (.mem 0 1) hρ2M hρ2N).mpr ⟨s₂, hs2H, h2F⟩
      simpa [ρ2, val_check hH.one_mem] using htr
    have hAntiH := (truth_lemma hH φAnti hρAM hρAN).mpr ⟨p₀, hp₀H, hp₀F⟩
    have hsubW := subset_genericExtension P hH.one_mem
    have h12 : ∃ z ∈ (U.extend P hH).carrier, z ∈ (val H ∘ ρA) 1 ∧ x₁ ⊆ z ∧ x₂ ⊆ z := by
      simp only [Function.comp_apply, ρA, envCons_succ, val_check hH.one_mem]
      exact hcomp.elim (fun h ↦ ⟨x₂, hsubW (memT hTU hx₂), hx₂, h, subset_rfl⟩)
        (fun h ↦ ⟨x₁, hsubW (memT hTU hx₁), hx₁, subset_rfl, h⟩)
    have hAntiH' : ∀ x ∈ (U.extend P hH).carrier, ∀ y ∈ (U.extend P hH).carrier,
        x ∈ (val H ∘ ρA) 0 → y ∈ (val H ∘ ρA) 0 → x ≠ y →
        ¬ ∃ z ∈ (U.extend P hH).carrier, z ∈ (val H ∘ ρA) 1 ∧ x ⊆ z ∧ y ⊆ z :=
      (@hφ_def (U.extend P hH).carrier (U.extend P hH).model (val H ∘ ρA)).mp hAntiH
    exact hAntiH' x₁ (hsubW (memT hTU hx₁)) x₂ (hsubW (memT hTU hx₂)) hx1B hx2B hxeq h12
  have hAunc : ¬ IsCountableIn U.carrier (dom A) := fun hcnt ↦ by
    have hBdA : B ⊆ dom A := fun x hxB ↦ by
      have hxT := hBT hxB
      let ρx : ℕ → ZFSet.{u} := envCons (check P.one x) (fun _ ↦ τ)
      have hρxU : ∀ i, ρx i ∈ U.carrier := fun i ↦ by
        cases i <;> [exact check_mem P.one_mem (memT hTU hxT); exact hτU]
      have hρxN : ∀ i, IsName P.P (ρx i) := fun i ↦ by
        cases i <;> [exact isName_check P.one_mem_P _; exact hτN]
      have hxR : Realize W (.mem 0 1) (val G ∘ ρx) := by
        change val G (check P.one x) ∈ val G τ
        rwa [val_check hG.one_mem, hτVal]
      obtain ⟨s₁, hs₁G, hs₁F⟩ := (truth_lemma hG (.mem 0 1) hρxU hρxN).mp hxR
      obtain ⟨s, hsG, hsp₀, hss₁⟩ := hG.directed hp₀G hs₁G
      exact mem_dom.mpr ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxT, hG.subset hsG⟩,
        x, hxT, s, hG.subset hsG, rfl, hsp₀, hs₁F.mono hss₁⟩⟩
    obtain ⟨f, hfU, hfInj⟩ := hcnt
    have hB_in_W : B ∈ W := ⟨τ, hτU, hτN, hτVal⟩
    exact hBunc (isCountableIn_of_subset hB_in_W (hsub (dom_mem hAU)) hBdA
      ⟨f, hsub hfU, hfInj⟩)
  exact ⟨A, hAU, hApair, hAunc⟩

/-- If `T` is a binary Souslin tree in `U`, `Q` is ccc in `U`, and `U` contains a
pair-antichain `A ⊆ T × Q.P` with uncountable domain, then some `Q`-generic extension of `U`
adds an uncountable antichain to `T`. -/
theorem exists_tail_uncountable_antichain (U : CTM.{u}) (Q : ForcingPoset U.carrier)
    (hQcc : HasCCC U.carrier Q) {T A : ZFSet.{u}}
    (hT : IsBinarySouslinTreeIn U.carrier T) (hTU : T ∈ U.carrier)
    (hAU : A ∈ U.carrier) (hApair : IsPairAntichain Q T A)
    (hAunc : ¬ IsCountableIn U.carrier (dom A)) :
    ∃ (H : Set ZFSet.{u}) (hH : IsGeneric Q H),
      ∃ B ∈ (U.extend Q hH).carrier, B ⊆ T ∧
        (∀ s ∈ B, ∀ t ∈ B, s ≠ t → ¬ s ⊆ t) ∧ ¬ IsCountableIn (U.extend Q hH).carrier B := by
  let : TransitiveModel U.carrier := U.model
  have ha₁U : aleph1In U.carrier ∈ U.carrier := aleph1In_mem
  have h1_eq : ∀ H (hH : IsGeneric Q H), aleph1In (U.extend Q hH).carrier = aleph1In U.carrier :=
    fun _ hH ↦ ccc_preserves_aleph1 Q hQcc hH
  by_contra hno; push Not at hno
  have hbound : ∀ r ∈ Q.P, ∃ q ∈ Q.P, Q.Le q r ∧ ∃ β ∈ aleph1In U.carrier,
      ∀ x ∈ T, ∀ s ∈ Q.P, ZFSet.pair x s ∈ A → Q.Compat q s → dom x ⊆ β := by
    intro r hrP
    obtain ⟨H, hH, hrH⟩ := exists_generic U Q hrP
    let W := (U.extend Q hH).carrier
    let : TransitiveModel W := (U.extend Q hH).model
    have hsub : U.carrier ⊆ W := subset_genericExtension Q hH.one_mem
    obtain ⟨τG, hτGU, hτGN, hτGVal⟩ := exists_gen_name Q
    let B := ZFSet.sep (fun x ↦ ∃ s ∈ genericSet Q H, ZFSet.pair x s ∈ A) T
    have hBW : B ∈ W := by
      have hGmem : genericSet Q H ∈ W := genericSet_mem_genericExtension Q hH.toIsFilter
      have hAW : A ∈ W := hsub hAU
      exact sep_mem_of_definable (by zfdef) (hsub hTU)
    have hBanti : ∀ s ∈ B, ∀ t ∈ B, s ≠ t → ¬ s ⊆ t := by
      intro x₁ hx₁ x₂ hx₂ hne hle
      obtain ⟨hx₁T, s₁, hs₁G, hp₁⟩ := ZFSet.mem_sep.mp hx₁
      obtain ⟨hx₂T, s₂, hs₂G, hp₂⟩ := ZFSet.mem_sep.mp hx₂
      have hs₁H := (mem_genericSet hH.subset).mp hs₁G
      have hs₂H := (mem_genericSet hH.subset).mp hs₂G
      obtain ⟨w, hwH, hw₁, hw₂⟩ := hH.directed hs₁H hs₂H
      exact hApair.2 x₁ hx₁T s₁ (hH.subset hs₁H) x₂ hx₂T s₂ (hH.subset hs₂H) hp₁ hp₂
        hne (.inl hle) ⟨w, hH.subset hwH, hw₁, hw₂⟩
    have hBcnt : IsCountableIn W B := by
      by_contra hunc; exact hunc (hno H hH B hBW ZFSet.sep_subset hBanti)
    have hdom_def : Definable2 W fun x α ↦ dom x = α := by zfdef
    obtain ⟨β, hβ1, hβ⟩ := CaptureVertices.bound_requests hBW hBcnt hdom_def
      fun x hx ↦ ⟨_, h1_eq H hH ▸ hT.isOrdinal_dom (ZFSet.sep_subset hx), rfl⟩
    rw [h1_eq H hH] at hβ1
    have hβU := memT ha₁U hβ1
    let ρ : ℕ → ZFSet.{u} := envCons τG (envCons (check Q.one A) (fun _ ↦ check Q.one β))
    have hρU : ∀ i, ρ i ∈ U.carrier := fun i ↦ by
      rcases i with _ | _ | k
      · exact hτGU
      · exact check_mem Q.one_mem hAU
      · exact check_mem Q.one_mem hβU
    have hρN : ∀ i, IsName Q.P (ρ i) := fun i ↦ by
      rcases i with _ | _ | k
      · exact hτGN
      · exact isName_check Q.one_mem_P _
      · exact isName_check Q.one_mem_P _
    have hreal : Realize W phiBoundDom (val H ∘ ρ) := by
      rw [realize_phiBoundDom (ρ := val H ∘ ρ) (fun i ↦
        show val H (ρ i) ∈ W from ⟨ρ i, hρU i, hρN i, rfl⟩)]
      simp only [Function.comp_apply, ρ, envCons_zero, envCons_succ,
        hτGVal hH, val_check hH.one_mem]
      intro x s hxs hsG ξ b hξb
      have hxT := (ZFSet.pair_mem_prod.mp (hApair.1 hxs)).1
      have hxB : x ∈ B := ZFSet.mem_sep.mpr ⟨hxT, s, hsG, hxs⟩
      obtain ⟨α, hαβ, rfl⟩ := hβ x hxB
      exact (isOrdinal_aleph1In.mem hβ1).isTransitive _ hαβ (mem_dom.mpr ⟨b, hξb⟩)
    obtain ⟨q₀, hq₀H, hq₀F⟩ := (truth_lemma hH phiBoundDom hρU hρN).mp hreal
    obtain ⟨q, hqH, hqq₀, hqr⟩ := hH.directed hq₀H hrH
    refine ⟨q, hH.subset hqH, hqr, β, hβ1, fun x hxT s hsQ hxs ⟨w, hwQ, hwq, hws⟩ ↦ ?_⟩
    obtain ⟨H', hH', hwH'⟩ := exists_generic U Q hwQ
    have hq₀H' := hH'.upward hwH' (hH.subset hq₀H) (hwq.trans hqq₀)
    have hsH' := hH'.upward hwH' hsQ hws
    have hrH' : Realize (U.extend Q hH').carrier phiBoundDom (val H' ∘ ρ) :=
      (truth_lemma hH' phiBoundDom hρU hρN).mpr ⟨q₀, hq₀H', hq₀F⟩
    rw [realize_phiBoundDom (W := (U.extend Q hH').carrier) (ρ := val H' ∘ ρ)
      (fun i ↦ show val H' (ρ i) ∈ (U.extend Q hH').carrier from
        ⟨ρ i, hρU i, hρN i, rfl⟩)] at hrH'
    simp only [Function.comp_apply, ρ, envCons_zero, envCons_succ,
      hτGVal hH', val_check hH'.one_mem] at hrH'
    exact dom_subset_of_pairs (hrH' x s hxs ((mem_genericSet hH'.subset).mpr hsH'))
  have hcompat_def : Definable2 U.carrier fun q s ↦ Q.Compat q s := by
    have hP := Q.P_mem; have hL := Q.le_mem
    unfold ForcingPoset.Compat ForcingPoset.Le
    zfdef
  let Dec := ZFSet.sep (fun q ↦ ∃ β ∈ aleph1In U.carrier,
      ∀ x ∈ T, ∀ s ∈ Q.P, ZFSet.pair x s ∈ A → Q.Compat q s → dom x ⊆ β) Q.P
  have hdomD : Definable2 U.carrier fun q β ↦ β ∈ aleph1In U.carrier ∧
      ∀ x ∈ T, ∀ s ∈ Q.P, ZFSet.pair x s ∈ A → Q.Compat q s → dom x ⊆ β := by
    have hsub_def : Definable2 U.carrier fun x β ↦ dom x ⊆ β := by zfdef
    have hmemA : Definable2 U.carrier fun x s ↦ ZFSet.pair x s ∈ A := by zfdef
    have hinner : DefinablePred U.carrier fun ρ ↦
        ∀ x ∈ T, ∀ s ∈ Q.P, ZFSet.pair x s ∈ A → Q.Compat (ρ 0) s → dom x ⊆ ρ 1 :=
      (DefinablePred.ball_const TransitiveModel.trans hTU
        (DefinablePred.ball_const TransitiveModel.trans Q.P_mem
          ((hmemA.reindex (fun | 0 => 1 | _ => 0)).imp
            ((hcompat_def.reindex (fun | 0 => 2 | _ => 0)).imp
              (hsub_def.reindex (fun | 0 => 1 | _ => 3)))))).of_iff fun _ _ ↦ by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact ((Delta0Pred.mem_const ha₁U 1).toDefinable.and hinner).of_iff fun _ _ ↦ Iff.rfl
  have hDecM : Dec ∈ U.carrier :=
    sep_mem_of_definable (DefinablePred.ex (hdomD.reindex (fun | 0 => 1 | _ => 0))
      |>.of_iff fun ρ _ ↦ by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact ⟨fun ⟨β, _, hβ, h⟩ ↦ ⟨β, hβ, h⟩,
          fun ⟨β, hβ, h⟩ ↦ ⟨β, memT ha₁U hβ, hβ, h⟩⟩) Q.P_mem
  obtain ⟨D, hDant, hDsub, hDmax⟩ := exists_max_antichain_in_subset Q hDecM ZFSet.sep_subset
  have hDcnt : IsCountableIn U.carrier D :=
    hQcc D ((mem_antichainsIn Q).mp hDant).1 ((mem_antichainsIn Q).mp hDant).2
  obtain ⟨γ₀, hγ₀1, hγ₀⟩ := CaptureVertices.bound_requests
    ((mem_antichainsIn Q).mp hDant).1 hDcnt hdomD
    (fun q hq ↦ by obtain ⟨β, hβ, h⟩ := (ZFSet.mem_sep.mp (hDsub hq)).2; exact ⟨β, hβ, hβ, h⟩)
  let γ := insert γ₀ γ₀
  have hγ1 : γ ∈ aleph1In U.carrier := isLimitOrdinal_aleph1In.2.2 γ₀ hγ₀1
  have hsubTlt : dom A ⊆ ZFSet.sep (fun x ↦ dom x ∈ γ) T := fun x hx ↦ by
    obtain ⟨s, hxs⟩ := mem_dom.mp hx
    obtain ⟨x', hxT', s', hsQ', he⟩ := ZFSet.mem_prod.mp (hApair.1 hxs)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨r, hrQ, hrs, β₀, hβ₀1, hβ₀⟩ := hbound s hsQ'
    obtain ⟨q, hqD, w, hwQ, hwr, hwq⟩ := hDmax r (ZFSet.mem_sep.mpr ⟨hrQ, β₀, hβ₀1, hβ₀⟩)
    obtain ⟨β, hβγ₀, -, hβ⟩ := hγ₀ q hqD
    have hsubβ : dom x ⊆ γ₀ := fun z hz ↦
      (isOrdinal_aleph1In.mem hγ₀1).isTransitive _ hβγ₀
        (hβ x hxT' s hsQ' hxs ⟨w, hwQ, hwq, hwr.trans hrs⟩ hz)
    refine ZFSet.mem_sep.mpr ⟨hxT', ?_⟩
    rcases ((isOrdinal_aleph1In.mem (hT.isOrdinal_dom hxT')).subset_iff_eq_or_mem
        (isOrdinal_aleph1In.mem hγ₀1)).mp hsubβ with he | hlt
    · exact he ▸ ZFSet.mem_insert γ₀ γ₀
    · exact ZFSet.mem_insert_of_mem _ hlt
  have hγU : γ ∈ U.carrier := memT ha₁U hγ1
  exact hAunc (isCountableIn_of_subset (dom_mem hAU)
    (sep_mem_of_definable (by zfdef) hTU) hsubTlt (initial_isCountableIn hT hTU hγ1))

/-- If `X` is a `P`-name in `M` and `powersetIn M (prod (dom X) P.P) ∈ space M θ`, then
`powersetIn (M.extend P hG).carrier (val G X) ∈ space (M.extend P hG).carrier θ`. -/
theorem powersetIn_val_mem_space (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {θ X : ZFSet.{u}} (hθ : Size M.carrier θ)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hθW : Size (M.extend P hG).carrier θ)
    (hXM : X ∈ M.carrier) (hXN : IsName P.P X)
    (hPoolH : powersetIn M.carrier (ZFSet.prod (dom X) P.P) ∈ space M.carrier θ)
    (hValH : val G X ∈ space (M.extend P hG).carrier θ) :
    powersetIn (M.extend P hG).carrier (val G X) ∈ space (M.extend P hG).carrier θ := by
  let W := (M.extend P hG).carrier
  let : TransitiveModel W := (M.extend P hG).model
  have hsub : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
  let pool := powersetIn M.carrier (ZFSet.prod (dom X) P.P)
  have hpoolM : pool ∈ M.carrier := powersetIn_mem (prod_mem (dom_mem hXM) P.P_mem)
  obtain ⟨-, μ, hμθ, hμInj⟩ := (mem_heredCardLtIn hθ.mem hθ.regular.1).mp hPoolH
  obtain ⟨E, hEM, hEN, hEVal⟩ := exists_evalGraph_name P hpoolM
  have hpoolN : ZFSet.sep (IsName P.P) pool ∈ M.carrier :=
    sep_mem_of_definable (definable1_isName P.P_mem) hpoolM
  have hD_ex : ∀ S ∈ powersetIn W (val G X), ∃ τ ∈ pool, IsName P.P τ ∧ val G τ = S := by
    intro S hSP
    obtain ⟨hSW, hSX⟩ := (mem_powersetIn (hθW.sub hValH)).mp hSP
    obtain ⟨σ, hσM, hσN, hσVal⟩ := hSW
    let τ := ZFSet.sep (fun pr ↦ ∃ π ∈ dom X, ∃ w ∈ P.P,
        pr = ZFSet.pair π w ∧ ForcesMem P w π σ) (ZFSet.prod (dom X) P.P)
    have hτM : τ ∈ M.carrier := by
      have hFM : Definable2 M.carrier fun w π ↦ ForcesMem P w π σ :=
        ((definable3_forcesMem P).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hσM
      have hD1 : Definable1 M.carrier fun pr ↦ ∃ π ∈ dom X, ∃ w ∈ P.P,
          pr = ZFSet.pair π w ∧ ForcesMem P w π σ :=
        (DefinablePred.bex_const TransitiveModel.trans (dom_mem hXM)
          (DefinablePred.bex_const TransitiveModel.trans P.P_mem
            ((Delta0Pred.isPair TransitiveModel.trans TransitiveModel.nonempty
              1 0 2).toDefinable.and
              (hFM.reindex (fun | 0 => 0 | _ => 1))))).of_iff fun _ _ ↦ by
          simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact sep_mem_of_definable hD1 (prod_mem (dom_mem hXM) P.P_mem)
    have hτN : IsName P.P τ := isName_iff.mpr fun p hp ↦ by
      obtain ⟨-, π, hπ, w, hw, rfl, -⟩ := ZFSet.mem_sep.mp hp
      obtain ⟨v, hv⟩ := mem_dom.mp hπ
      obtain ⟨_, _, he, -, hπN⟩ := isName_iff.mp hXN _ hv
      exact ⟨π, w, rfl, hw, (ZFSet.pair_inj.mp he).1 ▸ hπN⟩
    refine ⟨τ, (mem_powersetIn (prod_mem (dom_mem hXM) P.P_mem)).mpr ⟨hτM, ZFSet.sep_subset⟩,
      hτN, ?_⟩
    ext y; constructor
    · intro hy
      obtain ⟨π, w, hpw, hwG, rfl⟩ := mem_val.mp hy
      obtain ⟨-, π', hπ', w', _, he, hF⟩ := ZFSet.mem_sep.mp hpw
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have hπM := memT (dom_mem hXM) hπ'
      obtain ⟨v, hv⟩ := mem_dom.mp hπ'
      obtain ⟨_, _, hev, -, hπN⟩ := isName_iff.mp hXN _ hv
      have hπN' : IsName P.P π := (ZFSet.pair_inj.mp hev).1 ▸ hπN
      let ρp : ℕ → ZFSet.{u} := envCons π (fun _ ↦ σ)
      have hρpM : ∀ i, ρp i ∈ M.carrier := fun i ↦ by cases i <;> [exact hπM; exact hσM]
      have hρpN : ∀ i, IsName P.P (ρp i) := fun i ↦ by cases i <;> [exact hπN'; exact hσN]
      rw [← hσVal]
      exact (truth_lemma hG (.mem 0 1) hρpM hρpN).mpr ⟨w, hwG, hF⟩
    · intro hy
      obtain ⟨π, q, hqX, -, hval⟩ := mem_val.mp (hSX hy)
      have hπd : π ∈ dom X := mem_dom.mpr ⟨q, hqX⟩
      have hπM := memT (dom_mem hXM) hπd
      obtain ⟨_, _, hev, -, hπN⟩ := isName_iff.mp hXN _ hqX
      have hπN' : IsName P.P π := (ZFSet.pair_inj.mp hev).1 ▸ hπN
      let ρp : ℕ → ZFSet.{u} := envCons π (fun _ ↦ σ)
      have hρpM : ∀ i, ρp i ∈ M.carrier := fun i ↦ by cases i <;> [exact hπM; exact hσM]
      have hρpN : ∀ i, IsName P.P (ρp i) := fun i ↦ by cases i <;> [exact hπN'; exact hσN]
      have hreal : Realize W (.mem 0 1) (val G ∘ ρp) := by
        change val G π ∈ val G σ; rw [hval, hσVal]; exact hy
      obtain ⟨w, hwG, hwF⟩ := (truth_lemma hG (.mem 0 1) hρpM hρpN).mp hreal
      exact mem_val.mpr ⟨π, w, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hπd, hG.subset hwG⟩, π, hπd, w, hG.subset hwG, rfl, hwF⟩,
        hwG, hval⟩
  have hEV : val G E ∈ W := ⟨E, hEM, hEN, rfl⟩
  have hPV : powersetIn W (val G X) ∈ W := powersetIn_mem (hθW.sub hValH)
  let poolSub := ZFSet.sep (fun τ ↦ ∃ S ∈ powersetIn W (val G X), ZFSet.pair τ S ∈ val G E)
    (ZFSet.sep (IsName P.P) pool)
  have hpoolSubW : poolSub ∈ W := sep_mem_of_definable (by zfdef) (hsub hpoolN)
  let gN := ZFSet.sep (fun p ↦ ∃ τ ∈ poolSub, ∃ S ∈ powersetIn W (val G X),
      p = ZFSet.pair τ S ∧ ZFSet.pair τ S ∈ val G E) (ZFSet.prod poolSub (powersetIn W (val G X)))
  have hsurj : HasSurjectionIn W poolSub (powersetIn W (val G X)) := by
    refine ⟨gN, sep_mem_of_definable (by zfdef) (prod_mem hpoolSubW hPV), ?_, fun S hS ↦ ?_⟩
    · refine ⟨fun _ h ↦ ZFSet.sep_subset h, fun τ hτ ↦ ?_⟩
      obtain ⟨hτN', S, hSW, hES⟩ := ZFSet.mem_sep.mp hτ
      refine ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hτ, hSW⟩, τ, hτ, S, hSW, rfl, hES⟩,
        fun S' hS' ↦ ?_⟩
      obtain ⟨-, _, _, _, _, he, hE'⟩ := ZFSet.mem_sep.mp hS'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨σ₁, -, -, he₁⟩ := (hEVal hG.one_mem _).mp hE'
      obtain ⟨σ₂, -, -, he₂⟩ := (hEVal hG.one_mem _).mp hES
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
      rfl
    · obtain ⟨τ, hτP, hτN, rfl⟩ := hD_ex S hS
      have hE := (hEVal hG.one_mem _).mpr ⟨τ, hτP, hτN, rfl⟩
      have hτ : τ ∈ poolSub := ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hτP, hτN⟩, _, hS, hE⟩
      exact ⟨τ, hτ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hτ, hS⟩, τ, hτ, _, hS, rfl, hE⟩⟩
  have hpoolInj : HasInjectionIn M.carrier pool μ :=
    hasInjectionIn_trans hpoolM (tc_mem hpoolM) (memT hθ.mem hμθ)
      (hasInjectionIn_of_subset hpoolM (subset_tc pool)) hμInj
  have hpoolSub_inj : HasInjectionIn W poolSub μ :=
    hasInjectionIn_trans hpoolSubW (hsub hpoolM) (hsub (memT hθ.mem hμθ))
      (hasInjectionIn_of_subset hpoolSubW (fun _ h ↦ ZFSet.sep_subset (ZFSet.sep_subset h)))
      (HasInjectionIn.in_larger_model hpoolInj hsub)
  have hinj := hasInjectionIn_trans hPV hpoolSubW (hsub (memT hθ.mem hμθ))
    (hasInjectionIn_of_hasSurjectionIn hPV hpoolSubW hsurj) hpoolSub_inj
  refine mem_heredCardLtIn_of_subset hθW.mem hθW.regular hθW.omega hPV
    (fun S hS ↦ ?_) ⟨μ, hμθ, hinj⟩
  obtain ⟨hSW, hSX⟩ := (mem_powersetIn (hθW.sub hValH)).mp hS
  exact hθW.subset hSW hValH hSX

end TopologyByExample.Forcing.CaptureFinal
