/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Final.BridgeFins
public import TopologyByExample.Forcing.Capture.Mixed.Marks.Destruction
public import TopologyByExample.Forcing.Capture.Mixed.Targets.Targets
public import TopologyByExample.Forcing.Capture.Mixed.Targets.Check
public import TopologyByExample.Forcing.Capture.Mixed.Canonical.Recursion
public import TopologyByExample.Forcing.Examples.PFADefs
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Examples.KappaCCPreservation
import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Helpers for eliminating binary Souslin trees at the final cut

Provides `ccc_preserves_aleph1`, `IsPairAntichain`, `exists_ground_cover_of_aleph2CC`,
`exists_pair_antichain_of_not_target`, `exists_tail_uncountable_antichain`, and
`powersetIn_val_mem_space`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel Elementary TreePoset FormulaMeta

/-- Every ccc forcing preserves `ω₁`. -/
theorem ccc_preserves_aleph1 {M : CTM.{u}} (P : ForcingPoset M.carrier)
    (hcc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    aleph1In (M.extend P hG).carrier = aleph1In M.carrier := by
  let : TransitiveModel M.carrier := M.model
  have hsub := subset_genericExtension P hG.one_mem
  obtain ⟨h1reg, hW1⟩ := isRegularCardinalIn_cardSuccIn (M := M.carrier)
    omega_mem isCardinalIn_omega fun _ h ↦ h
  have h1card : IsCardinalIn (M.extend P hG).carrier (aleph1In M.carrier) :=
    hasKappaCC_preserves_cardinals_ge M P aleph1In_mem h1reg hW1
      (fun A hA ha ↦ ⟨ZFSet.omega, omega_mem_aleph1In, hcc A hA ha⟩) hG
      aleph1In_mem isCardinalIn_aleph1In fun _ h ↦ h
  rcases h1card.1.mem_trichotomous (isCardinalIn_cardSuccIn (M := (M.extend P hG).carrier)
      (hsub omega_mem)).1 with hlt | heq | hgt
  · exact (h1card.2 ZFSet.omega (mem_cardSuccIn_of_isOrdinal omega_mem isOrdinal_omega)
      (hasInjectionIn_of_mem_cardSuccIn (hsub omega_mem) hlt)).elim
  · exact heq.symm
  · obtain ⟨f, hf, hi⟩ := hasInjectionIn_of_mem_cardSuccIn omega_mem hgt
    exact (not_hasInjectionIn_cardSuccIn (M := (M.extend P hG).carrier)
      (hsub omega_mem) ⟨f, hsub hf, hi⟩).elim

private theorem exists_gen_name {U : CTM.{u}} (Q : ForcingPoset U.carrier) :
    ∃ τG ∈ U.carrier, IsName Q.P τG ∧
      ∀ {H : Set ZFSet.{u}}, IsGeneric Q H → val H τG = genericSet Q H := by
  let : TransitiveModel U.carrier := U.model
  have hdef : Definable2 U.carrier fun p z ↦ z = ZFSet.pair (check Q.one p) p := by
    have hc' : Definable2 U.carrier fun p c ↦ c = check Q.one p :=
      (((CaptureCanonical.definable (V := U.carrier) CaptureMarks.checked_any).reindex
        fun | 0 => 2 | 1 => 0 | _ => 1).spec Q.one_mem).of_iff fun _ _ ↦ Iff.rfl
    exact (DefinablePred.ex ((hc'.reindex fun | 0 => 1 | _ => 0).and
      (Delta0Pred.isPair trans nonempty 0 1 2).toDefinable)).of_iff fun ρ hρ ↦ by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact ⟨fun ⟨_, _, hc, hp⟩ ↦ hc ▸ hp,
        fun hp ↦ ⟨check Q.one (ρ 0), check_mem Q.one_mem (hρ 0), rfl, hp⟩⟩
  obtain ⟨τG, hτGU, hτGiff⟩ := replacement_of_definable hdef Q.P_mem fun p hp ↦
    ⟨ZFSet.pair (check Q.one p) p,
      ⟨pair_mem (check_mem Q.one_mem (trans Q.P_mem hp)) (trans Q.P_mem hp), rfl⟩,
      fun _ h ↦ h.2⟩
  refine ⟨τG, hτGU, isName_iff.mpr fun z hz ↦ by
      obtain ⟨_, p, hp, rfl⟩ := (hτGiff z).mp hz
      exact ⟨check Q.one p, p, rfl, hp, isName_check Q.one_mem_P _⟩,
    fun {H} hH ↦ ZFSet.ext fun x ↦ by
      rw [mem_val, mem_genericSet hH.subset]
      exact ⟨fun ⟨_, p, hzp, hpH, hvx⟩ ↦ by
          obtain ⟨-, p', -, he⟩ := (hτGiff _).mp hzp
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          rw [val_check hH.one_mem] at hvx; exact hvx ▸ hpH,
        fun hxH ↦ ⟨check Q.one x, x,
          (hτGiff _).mpr ⟨pair_mem (check_mem Q.one_mem (trans Q.P_mem (hH.subset hxH)))
            (trans Q.P_mem (hH.subset hxH)), x, hH.subset hxH, rfl⟩,
          hxH, val_check hH.one_mem x⟩⟩⟩

/-- A set of pairs `A ⊆ T × Q.P` whose distinct comparable tree nodes carry incompatible
`Q`-conditions. -/
def IsPairAntichain {V : Set ZFSet.{u}} [TransitiveModel V]
    (Q : ForcingPoset V) (T A : ZFSet.{u}) : Prop :=
  A ⊆ ZFSet.prod T Q.P ∧
  ∀ x₁ ∈ T, ∀ s₁ ∈ Q.P, ∀ x₂ ∈ T, ∀ s₂ ∈ Q.P,
    ZFSet.pair x₁ s₁ ∈ A → ZFSet.pair x₂ s₂ ∈ A →
    x₁ ≠ x₂ → (x₁ ⊆ x₂ ∨ x₂ ⊆ x₁) → ¬ Q.Compat s₁ s₂

private theorem initial_isCountableIn {V : Set ZFSet.{u}} [TransitiveModel V]
    {T γ : ZFSet.{u}} (hT : IsBinarySouslinTreeIn V T) (hTV : T ∈ V)
    (hγ1 : γ ∈ aleph1In V) :
    IsCountableIn V (ZFSet.sep (fun x ↦ dom x ∈ γ) T) := by
  have hγV := trans aleph1In_mem hγ1
  let Lv (α : ZFSet.{u}) := ZFSet.sep (fun x ↦ dom x = α) T
  have hLvM : ∀ α ∈ V, Lv α ∈ V := fun _ _ ↦ sep_mem_of_definable (by zfdef) hTV
  have hdef : Definable2 V fun α s ↦ s = Lv α := by
    have hD : DefinablePred V fun ρ ↦ dom (ρ 0) = ρ 1 := by zfdef
    exact ((DefinablePred.ball trans 1 ((Delta0Pred.mem_const hTV 0).toDefinable.and hD)).and
      (DefinablePred.ball_const trans hTV
        (hD.imp (Delta0Pred.mem nonempty 0 2).toDefinable))).of_iff fun _ _ ↦ by
      simp only [envCons_zero, envCons_succ]
      exact ⟨fun ⟨ha, hb⟩ ↦ ZFSet.ext fun x ↦ by
          rw [ZFSet.mem_sep]; exact ⟨ha x, fun ⟨h1, h2⟩ ↦ hb x h1 h2⟩,
        fun h ↦ h ▸ ⟨fun _ hx ↦ ZFSet.mem_sep.mp hx, fun _ h1 h2 ↦ ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩⟩
  obtain ⟨ℱ, hℱV, hℱiff⟩ := replacement_of_definable hdef hγV fun α hα ↦
    ⟨Lv α, ⟨hLvM α (trans hγV hα), rfl⟩, fun _ h ↦ h.2⟩
  have hℱCnt : IsCountableIn V ℱ :=
    hasInjectionIn_trans hℱV hγV omega_mem
      (hasInjectionIn_of_hasSurjectionIn hℱV hγV
        ⟨ZFSet.pairSep (fun α s ↦ s = Lv α) γ ℱ, pairSep_mem hdef hγV hℱV,
         ⟨fun _ hp ↦ let ⟨_, ha, _, hs, he, _⟩ := ZFSet.mem_pairSep.mp hp
            he ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hs⟩,
          fun α hα ↦ ⟨Lv α, ZFSet.mem_pairSep.mpr
            ⟨_, hα, _, (hℱiff _).mpr ⟨hLvM α (trans hγV hα), α, hα, rfl⟩, rfl, rfl⟩,
            fun _ hs ↦ by
              obtain ⟨_, _, _, _, he, e⟩ := ZFSet.mem_pairSep.mp hs
              obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he; exact e⟩⟩,
         fun s hs ↦ let ⟨_, α, hα, he⟩ := (hℱiff s).mp hs
          ⟨α, hα, ZFSet.mem_pairSep.mpr ⟨_, hα, _, hs, rfl, he⟩⟩⟩)
      (hasInjectionIn_of_mem_cardSuccIn omega_mem hγ1)
  have heq : ZFSet.sep (fun x ↦ dom x ∈ γ) T = ZFSet.sUnion ℱ := ZFSet.ext fun x ↦ by
    rw [ZFSet.mem_sep, ZFSet.mem_sUnion]
    exact ⟨fun ⟨hxT, hd⟩ ↦ ⟨Lv (dom x), (hℱiff _).mpr ⟨hLvM _ (trans hγV hd), dom x, hd, rfl⟩,
        ZFSet.mem_sep.mpr ⟨hxT, rfl⟩⟩,
      fun ⟨_, hs, hxs⟩ ↦ by
        obtain ⟨-, α, hα, rfl⟩ := (hℱiff _).mp hs
        obtain ⟨hxT, hd⟩ := ZFSet.mem_sep.mp hxs; exact ⟨hxT, hd ▸ hα⟩⟩
  rw [heq]
  exact isCountableIn_sUnion_of_isCountableIn hℱV hℱCnt fun _ hs ↦ by
    obtain ⟨-, α, hα, rfl⟩ := (hℱiff _).mp hs
    exact hT.2.2.2.2.2 _ (hLvM α (trans hγV hα)) ZFSet.sep_subset fun s hs t ht hne hst ↦ by
      obtain ⟨hsT, hsα⟩ := ZFSet.mem_sep.mp hs; obtain ⟨htT, htα⟩ := ZFSet.mem_sep.mp ht
      obtain ⟨_, _, hf₁⟩ := hT.1 s hsT; obtain ⟨_, _, hf₂⟩ := hT.1 t htT
      exact hne (ZFSet.ext fun p ↦ ⟨fun h ↦ hst h, fun h ↦ by
        obtain ⟨δ, hδ, b, -, rfl⟩ := ZFSet.mem_prod.mp (hf₂.1 h)
        obtain ⟨b', hb', -⟩ := hf₁.2 δ ((dom_eq_of_isFunc hf₁).symm ▸ (hsα.trans htα.symm).symm ▸
          (dom_eq_of_isFunc hf₂).symm ▸ hδ)
        have he := (hf₂.2 δ hδ).choose_spec.2
        exact ((he b h).trans (he b' (hst hb')).symm) ▸ hb'⟩)

/-- In an `ℵ₂`-cc extension preserving `ℵ₁`, every small subset of `B ∈ M` is covered by a
ground `C ⊆ B` of size `≤ ℵ₁`. -/
theorem exists_ground_cover_of_aleph2CC (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    {B S : ZFSet.{u}} (hBM : B ∈ M.carrier)
    (hSW : S ∈ (M.extend P hG).carrier) (hSB : S ⊆ B)
    (hSsz : HasInjectionIn (M.extend P hG).carrier S (aleph1In (M.extend P hG).carrier)) :
    ∃ C ∈ M.carrier, C ⊆ B ∧ S ⊆ C ∧ HasInjectionIn M.carrier C (aleph1In M.carrier) := by
  let : TransitiveModel (M.extend P hG).carrier := (M.extend P hG).model
  have hsub := subset_genericExtension P hG.one_mem
  have ha₁M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  rcases ZFSet.eq_empty_or_nonempty S with rfl | ⟨x₀, hx₀S⟩
  · exact ⟨∅, empty_mem _, ZFSet.empty_subset _, ZFSet.empty_subset _,
      hasInjectionIn_of_subset (empty_mem _) (ZFSet.empty_subset _)⟩
  rw [h1] at hSsz
  obtain ⟨φ, hφ, hφf, hφs⟩ := hasSurjectionIn_of_hasInjectionIn hSW (hsub ha₁M) hx₀S hSsz
  have hφB : ZFSet.IsFunc (aleph1In M.carrier) B φ := ⟨fun _ hz ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hφf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hSB hb⟩, hφf.2⟩
  obtain ⟨Φ, hΦ, hΦf, hΦd, hΦc, hΦm⟩ := hasKappaCC_approx M P aleph2In_mem
    (fun A hA ha ↦ ⟨_, aleph1In_mem_aleph2In, hcc A hA ha⟩) hG ha₁M hBM hφ hφB
  refine ⟨ZFSet.sUnion (ran Φ), sUnion_mem (ran_mem hΦ),
    fun _ hc ↦ let ⟨_, hD, hcD⟩ := ZFSet.mem_sUnion.mp hc
      let ⟨x, hx⟩ := mem_ran.mp hD
      (hΦc x (hΦd ▸ mem_dom.mpr ⟨_, hx⟩)).1 ((apply_eq_of_mem hΦf hx).symm ▸ hcD),
    fun f hf ↦ let ⟨ξ, hξ, hξf⟩ := hφs f hf
      ZFSet.mem_sUnion.mpr ⟨apply Φ ξ, mem_ran.mpr ⟨ξ, pair_apply_mem hΦf (hΦd.symm ▸ hξ)⟩,
        apply_eq_of_mem (isFunction_of_isFunc hφf) hξf ▸ hΦm ξ hξ⟩,
    hasInjectionIn_sUnion_of_indexed_card ha₁M isCardinalIn_aleph1In omega_subset_aleph1In ha₁M
      (hasInjectionIn_refl ha₁M) hΦ hΦf hΦd fun x hx ↦ by
        obtain ⟨δ, hδ, hi⟩ := (hΦc x hx).2
        exact hasInjectionIn_trans
          (trans (ran_mem hΦ) (mem_ran.mpr ⟨x, pair_apply_mem hΦf (hΦd.symm ▸ hx)⟩))
          (trans aleph2In_mem hδ) ha₁M hi (hasInjectionIn_of_mem_cardSuccIn ha₁M hδ)⟩

/-- If `T ∈ trees U` is not in `CaptureMarks.targets P`, then `U` has an uncountable
pair-antichain `A ⊆ T × P.P`. -/
theorem exists_pair_antichain_of_not_target (U : CTM.{u}) (P : ForcingPoset U.carrier)
    (hPcc : HasCCC U.carrier P) {T : ZFSet.{u}}
    (hT : T ∈ trees U.carrier) (hnot : T ∉ CaptureMarks.targets P) :
    ∃ A ∈ U.carrier, IsPairAntichain P T A ∧ ¬ IsCountableIn U.carrier (dom A) := by
  let : TransitiveModel U.carrier := U.model
  have hT_sub := (mem_trees.mp hT).2; have hTU := (mem_trees.mp hT).1
  have hno_all : ¬ ∀ G (hG : IsGeneric P G), T ∈ trees (U.extend P hG).carrier :=
    fun hall ↦ hnot (CaptureMarks.mem_targets.mpr ⟨hT, hall⟩)
  push Not at hno_all
  obtain ⟨G, hG, hT_dead⟩ := hno_all
  let W := (U.extend P hG).carrier; let : TransitiveModel W := (U.extend P hG).model
  have hsub := subset_genericExtension P hG.one_mem
  have h1_eq := ccc_preserves_aleph1 P hPcc hG
  obtain ⟨B, hBW, hBT, hBanti, hBunc⟩ : ∃ B ∈ W, B ⊆ T ∧
      (∀ s ∈ B, ∀ t ∈ B, s ≠ t → ¬ s ⊆ t) ∧ ¬ IsCountableIn W B := by
    by_contra hno; push Not at hno
    exact hT_dead (mem_trees.mpr ⟨hsub hTU, ⟨fun t ht ↦ h1_eq ▸ hT_sub.1 t ht,
      hT_sub.2.1, hT_sub.2.2.1, hT_sub.2.2.2.1,
      fun t ht β hβ hle ↦ hT_sub.2.2.2.2.1 t ht β (h1_eq ▸ hβ) hle, hno⟩⟩)
  obtain ⟨τ, hτU, hτN, hτVal⟩ := hBW
  obtain ⟨φAnti, hφAnti⟩ := (by pure_formula : PureFormula
    fun U (ρ : ℕ → ZFSet.{u}) ↦ ∀ x ∈ ρ 0, ∀ y ∈ ρ 0, x ≠ y →
      ¬ ∃ z ∈ U, z ∈ ρ 1 ∧ x ⊆ z ∧ y ⊆ z)
  have hcomp_eq : ∀ {a b z : ZFSet.{u}}, a ∈ T → b ∈ T → z ∈ T → a ⊆ z → b ⊆ z →
      a ⊆ b ∨ b ⊆ a := fun {a b z} ha hb hz haz hbz ↦ by
    obtain ⟨α₁, hα₁, hf₁⟩ := hT_sub.1 a ha; obtain ⟨α₂, hα₂, hf₂⟩ := hT_sub.1 b hb
    obtain ⟨_, -, hf₃⟩ := hT_sub.1 z hz
    have hdir {x y α β} (hx : ZFSet.IsFunc α (zfNat 2) x) (hy : ZFSet.IsFunc β (zfNat 2) y)
        (hxz : x ⊆ z) (hyz : y ⊆ z) (hαβ : α ⊆ β) : x ⊆ y := fun p hp ↦ by
      obtain ⟨γ, hγ, c, -, rfl⟩ := ZFSet.mem_prod.mp (hx.1 hp)
      obtain ⟨c', hp', -⟩ := hy.2 γ (hαβ hγ)
      have he := (hf₃.2 γ (ZFSet.pair_mem_prod.mp (hf₃.1 (hxz hp))).1).choose_spec.2
      exact ((he c (hxz hp)).trans (he c' (hyz hp')).symm) ▸ hp'
    rcases (isOrdinal_aleph1In.mem hα₁).mem_trichotomous (isOrdinal_aleph1In.mem hα₂)
      with hlt | rfl | hgt
    · exact .inl (hdir hf₁ hf₂ haz hbz ((isOrdinal_aleph1In.mem hα₂).subset_of_mem hlt))
    · exact .inl (hdir hf₁ hf₂ haz hbz subset_rfl)
    · exact .inr (hdir hf₂ hf₁ hbz haz ((isOrdinal_aleph1In.mem hα₁).subset_of_mem hgt))
  have hAntiR : Realize W φAnti (val G ∘ envCons τ (fun _ ↦ check P.one T)) :=
    (hφAnti W (fun _ _ ha hb ↦ trans ha hb) _ fun i ↦ by
      cases i with
      | zero => exact ⟨τ, hτU, hτN, rfl⟩
      | succ _ =>
        change val G (check P.one T) ∈ W
        rw [val_check hG.one_mem]; exact hsub hTU).mpr
      fun x hxB y hyB hne ⟨z, _, hzT, hxz, hyz⟩ ↦ by
      change x ∈ val G τ at hxB; change y ∈ val G τ at hyB; rw [hτVal] at hxB hyB
      change z ∈ val G (check P.one T) at hzT; rw [val_check hG.one_mem] at hzT
      exact (hcomp_eq (hBT hxB) (hBT hyB) hzT hxz hyz).elim
        (hBanti x hxB y hyB hne) (hBanti y hyB x hxB hne.symm)
  obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φAnti
    (fun i ↦ by cases i <;> [exact hτU; exact check_mem P.one_mem hTU])
    (fun i ↦ by cases i <;> [exact hτN; exact isName_check P.one_mem_P _])).mp hAntiR
  have hp₀P := hG.subset hp₀G; have hp₀U := trans P.P_mem hp₀P
  let A := ZFSet.sep (fun pr ↦ ∃ x ∈ T, ∃ s ∈ P.P,
      pr = ZFSet.pair x s ∧ P.Le s p₀ ∧ ForcesMem P s (check P.one x) τ) (ZFSet.prod T P.P)
  have hAU : A ∈ U.carrier := by
    have hFM : Definable2 U.carrier fun s x ↦ ForcesMem P s x τ :=
      ((definable3_forcesMem P).reindex fun | 0 => 1 | 1 => 2 | _ => 0).spec hτU
    have hChk : Definable2 U.carrier fun x c ↦ c = check P.one x :=
      (((CaptureCanonical.definable (V := U.carrier) CaptureMarks.checked_any).reindex
        fun | 0 => 2 | 1 => 0 | _ => 1).spec P.one_mem).of_iff fun _ _ ↦ by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact sep_mem_of_definable ((DefinablePred.bex_const trans hTU
      (DefinablePred.bex_const trans P.P_mem
        ((Delta0Pred.isPair trans nonempty 1 0 2).toDefinable.and
          (((P.delta0_le 1 0).spec hp₀U).toDefinable.and
            (DefinablePred.ex ((hChk.reindex fun | 0 => 2 | _ => 0).and
              (hFM.reindex fun | 0 => 1 | _ => 0))))))).of_iff fun _ _ ↦ by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
        exact exists_congr fun x ↦ and_congr_right fun hx ↦
          exists_congr fun s ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
          and_congr_right fun _ ↦
            ⟨fun ⟨_, _, hc, hF⟩ ↦ by change _ = check P.one x at hc; subst hc; exact hF,
             fun hF ↦ ⟨check P.one x, check_mem P.one_mem (trans hTU hx), rfl, hF⟩⟩)
      (prod_mem hTU P.P_mem)
  refine ⟨A, hAU, ⟨ZFSet.sep_subset,
    fun x₁ hx₁ s₁ hs₁ x₂ hx₂ s₂ hs₂ h1 h2 hxeq hcomp ⟨w, hwP, hw₁, hw₂⟩ ↦ ?_⟩,
    fun ⟨f, hfU, hfInj⟩ ↦ hBunc (isCountableIn_of_subset ⟨τ, hτU, hτN, hτVal⟩
      (hsub (dom_mem hAU)) (fun x hxB ↦ by
        let ρx : ℕ → ZFSet.{u} := fun | 0 => check P.one x | _ => τ
        obtain ⟨s₁, hs₁G, hs₁F⟩ := (truth_lemma hG (.mem 0 1) (ρ := ρx)
          (fun i ↦ by cases i <;> [exact check_mem P.one_mem (trans hTU (hBT hxB)); exact hτU])
          (fun i ↦ by cases i <;> [exact isName_check P.one_mem_P _; exact hτN])).mp
          (by change val G (check P.one x) ∈ val G τ; rwa [val_check hG.one_mem, hτVal])
        obtain ⟨s, hsG, hsp₀, hss₁⟩ := hG.directed hp₀G hs₁G
        exact mem_dom.mpr ⟨s, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hBT hxB, hG.subset hsG⟩,
          x, hBT hxB, s, hG.subset hsG, rfl, hsp₀, hs₁F.mono hss₁⟩⟩)
      ⟨f, hsub hfU, hfInj⟩)⟩
  obtain ⟨-, _, _, _, -, hp1, h1le, h1F⟩ := ZFSet.mem_sep.mp h1
  obtain ⟨-, _, _, _, -, hp2, -, h2F⟩ := ZFSet.mem_sep.mp h2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
  obtain ⟨H, hH, hwH⟩ := exists_generic U P hwP
  have hsubH := subset_genericExtension P hH.one_mem
  have hx1B : x₁ ∈ val H τ := by
    let ρ1 : ℕ → ZFSet.{u} := envCons (check P.one x₁) (fun _ ↦ τ)
    simpa [ρ1, val_check hH.one_mem] using (truth_lemma hH (.mem 0 1) (ρ := ρ1)
      (fun i ↦ by cases i <;> [exact check_mem P.one_mem (trans hTU hx₁); exact hτU])
      (fun i ↦ by cases i <;> [exact isName_check P.one_mem_P _; exact hτN])).mpr
      ⟨s₁, hH.upward hwH hs₁ hw₁, h1F⟩
  have hx2B : x₂ ∈ val H τ := by
    let ρ2 : ℕ → ZFSet.{u} := envCons (check P.one x₂) (fun _ ↦ τ)
    simpa [ρ2, val_check hH.one_mem] using (truth_lemma hH (.mem 0 1) (ρ := ρ2)
      (fun i ↦ by cases i <;> [exact check_mem P.one_mem (trans hTU hx₂); exact hτU])
      (fun i ↦ by cases i <;> [exact isName_check P.one_mem_P _; exact hτN])).mpr
      ⟨s₂, hH.upward hwH hs₂ hw₂, h2F⟩
  have hAntiH := (hφAnti (U.extend P hH).carrier (fun _ _ ha hb ↦ trans ha hb)
    (val H ∘ envCons τ (fun _ ↦ check P.one T)) fun i ↦ by
      cases i <;> [exact ⟨τ, hτU, hτN, rfl⟩;
        exact ⟨check P.one T, check_mem P.one_mem hTU, isName_check P.one_mem_P _, rfl⟩]).mp
    ((truth_lemma hH φAnti
      (fun i ↦ by cases i <;> [exact hτU; exact check_mem P.one_mem hTU])
      (fun i ↦ by cases i <;> [exact hτN; exact isName_check P.one_mem_P _])).mpr
      ⟨p₀, hH.upward (hH.upward hwH hs₁ hw₁) hp₀P h1le, hp₀F⟩)
  simp only [Function.comp_apply, envCons_zero, envCons_succ, val_check hH.one_mem] at hAntiH
  exact hAntiH x₁ hx1B x₂ hx2B hxeq (hcomp.elim
    (fun h ↦ ⟨x₂, hsubH (trans hTU hx₂), hx₂, h, subset_rfl⟩)
    (fun h ↦ ⟨x₁, hsubH (trans hTU hx₁), hx₁, subset_rfl, h⟩))

/-- If `T` is a binary Souslin tree in `U`, `Q` is ccc in `U`, and `A ⊆ T × Q.P` is an
uncountable pair-antichain, then some `Q`-generic extension adds an uncountable antichain to `T`. -/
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
  have h1_eq : ∀ H (hH : IsGeneric Q H),
      aleph1In (U.extend Q hH).carrier = aleph1In U.carrier :=
    fun _ hH ↦ ccc_preserves_aleph1 Q hQcc hH
  obtain ⟨φBD, hφBD⟩ := (by pure_formula : PureFormula
    fun _ (ρ : ℕ → ZFSet.{u}) ↦ ∀ p ∈ ρ 1, ∃ x, ∃ s, p = ZFSet.pair x s ∧
      (s ∈ ρ 0 → ∀ q ∈ x, ∃ ξ, ∃ b, q = ZFSet.pair ξ b ∧ ξ ∈ ρ 2))
  by_contra hno; push Not at hno
  have hbound : ∀ r ∈ Q.P, ∃ q ∈ Q.P, Q.Le q r ∧ ∃ β ∈ aleph1In U.carrier,
      ∀ x ∈ T, ∀ s ∈ Q.P, ZFSet.pair x s ∈ A → Q.Compat q s → dom x ⊆ β := by
    intro r hrP
    obtain ⟨H, hH, hrH⟩ := exists_generic U Q hrP
    let W := (U.extend Q hH).carrier; let : TransitiveModel W := (U.extend Q hH).model
    have hsub := subset_genericExtension Q hH.one_mem
    obtain ⟨τG, hτGU, hτGN, hτGVal⟩ := exists_gen_name Q
    let B := ZFSet.sep (fun x ↦ ∃ s ∈ genericSet Q H, ZFSet.pair x s ∈ A) T
    have hBW : B ∈ W := by
      have hGmem : genericSet Q H ∈ W := genericSet_mem_genericExtension Q hH.toIsFilter
      have hAW : A ∈ W := hsub hAU
      exact sep_mem_of_definable (by zfdef) (hsub hTU)
    have hBcnt : IsCountableIn W B := by_contra fun hunc ↦ hunc (hno H hH B hBW ZFSet.sep_subset
      fun x₁ hx₁ x₂ hx₂ hne hle ↦ by
        obtain ⟨hx₁T, s₁, hs₁G, hp₁⟩ := ZFSet.mem_sep.mp hx₁
        obtain ⟨hx₂T, s₂, hs₂G, hp₂⟩ := ZFSet.mem_sep.mp hx₂
        have hs₁H := (mem_genericSet hH.subset).mp hs₁G
        have hs₂H := (mem_genericSet hH.subset).mp hs₂G
        obtain ⟨w, hwH, hw₁, hw₂⟩ := hH.directed hs₁H hs₂H
        exact hApair.2 x₁ hx₁T s₁ (hH.subset hs₁H) x₂ hx₂T s₂ (hH.subset hs₂H) hp₁ hp₂
          hne (.inl hle) ⟨w, hH.subset hwH, hw₁, hw₂⟩)
    obtain ⟨β, hβ1, hβ⟩ := CaptureVertices.bound_requests hBW hBcnt (by zfdef)
      fun x hx ↦ ⟨_, h1_eq H hH ▸ hT.isOrdinal_dom (ZFSet.sep_subset hx), rfl⟩
    rw [h1_eq H hH] at hβ1
    let ρ : ℕ → ZFSet.{u} := envCons τG (envCons (check Q.one A) (fun _ ↦ check Q.one β))
    have hρU : ∀ i, ρ i ∈ U.carrier := fun i ↦ by
      rcases i with _ | _ | _
      · exact hτGU
      · exact check_mem Q.one_mem hAU
      · exact check_mem Q.one_mem (trans ha₁U hβ1)
    have hρN : ∀ i, IsName Q.P (ρ i) := fun i ↦ by
      rcases i with _ | _ | _ <;> first | exact hτGN | exact isName_check Q.one_mem_P _
    have hreal : Realize W φBD (val H ∘ ρ) :=
      (hφBD W (fun _ _ ha hb ↦ trans ha hb) _ fun i ↦ ⟨ρ i, hρU i, hρN i, rfl⟩).mpr
        fun _ hxs ↦ by
          simp only [ρ, envCons_zero, envCons_succ, hτGVal hH,
            val_check hH.one_mem] at hxs ⊢
          obtain ⟨_, hxT, _, _, rfl⟩ := ZFSet.mem_prod.mp (hApair.1 hxs)
          refine ⟨_, _, rfl, fun hsG _ hqx ↦ ?_⟩
          obtain ⟨α₁, -, hf₁⟩ := hT.1 _ hxT
          obtain ⟨ξ, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (hf₁.1 hqx)
          obtain ⟨α, hαβ, rfl⟩ := hβ _ (ZFSet.mem_sep.mpr ⟨hxT, _, hsG, hxs⟩)
          exact ⟨ξ, b, rfl, (isOrdinal_aleph1In.mem hβ1).isTransitive _ hαβ (mem_dom.mpr ⟨b, hqx⟩)⟩
    obtain ⟨q₀, hq₀H, hq₀F⟩ := (truth_lemma hH φBD hρU hρN).mp hreal
    obtain ⟨q, hqH, hqq₀, hqr⟩ := hH.directed hq₀H hrH
    refine ⟨q, hH.subset hqH, hqr, β, hβ1, fun x _ s hsQ hxs ⟨w, hwQ, hwq, hws⟩ ↦ ?_⟩
    obtain ⟨H', hH', hwH'⟩ := exists_generic U Q hwQ
    let : TransitiveModel (U.extend Q hH').carrier := (U.extend Q hH').model
    have hrH' := (hφBD (U.extend Q hH').carrier (U.extend Q hH').model.trans _
      fun i ↦ ⟨ρ i, hρU i, hρN i, rfl⟩).mp
      ((truth_lemma hH' φBD hρU hρN).mpr
        ⟨q₀, hH'.upward hwH' (hH.subset hq₀H) (hwq.trans hqq₀), hq₀F⟩)
    simp only [ρ, envCons_zero, envCons_succ, hτGVal hH',
      val_check hH'.one_mem] at hrH'
    exact fun ξ hξ ↦ by
      obtain ⟨b, hb⟩ := mem_dom.mp hξ
      obtain ⟨_, _, he, hbd⟩ := hrH' _ hxs
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨ξ', b', he', hξ'β⟩ := hbd ((mem_genericSet hH'.subset).mpr (hH'.upward hwH' hsQ hws))
        _ hb
      exact (ZFSet.pair_inj.mp he').1 ▸ hξ'β
  have hcompat_def : Definable2 U.carrier fun q s ↦ Q.Compat q s := by
    have := Q.P_mem; have := Q.le_mem; unfold ForcingPoset.Compat ForcingPoset.Le; zfdef
  have hdomD : Definable2 U.carrier fun q β ↦ β ∈ aleph1In U.carrier ∧
      ∀ x ∈ T, ∀ s ∈ Q.P, ZFSet.pair x s ∈ A → Q.Compat q s → dom x ⊆ β := by
    have hsub_d : Definable2 U.carrier fun x β ↦ dom x ⊆ β := by zfdef
    have hmemA : Definable2 U.carrier fun x s ↦ ZFSet.pair x s ∈ A := by zfdef
    exact ((Delta0Pred.mem_const ha₁U 1).toDefinable.and
      ((DefinablePred.ball_const trans hTU (DefinablePred.ball_const trans Q.P_mem
        ((hmemA.reindex fun | 0 => 1 | _ => 0).imp
          ((hcompat_def.reindex fun | 0 => 2 | _ => 0).imp
            (hsub_d.reindex fun | 0 => 1 | _ => 3))))).of_iff fun _ _ ↦ by
        simp only [Function.comp_apply, envCons_zero, envCons_succ])).of_iff fun _ _ ↦ Iff.rfl
  let Dec := ZFSet.sep (fun q ↦ ∃ β ∈ aleph1In U.carrier,
      ∀ x ∈ T, ∀ s ∈ Q.P, ZFSet.pair x s ∈ A → Q.Compat q s → dom x ⊆ β) Q.P
  have hDecM : Dec ∈ U.carrier := sep_mem_of_definable
    ((DefinablePred.ex (hdomD.reindex fun | 0 => 1 | _ => 0)).of_iff fun _ _ ↦ by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
      exact ⟨fun ⟨β, _, hβ, h⟩ ↦ ⟨β, hβ, h⟩, fun ⟨β, hβ, h⟩ ↦ ⟨β, trans ha₁U hβ, hβ, h⟩⟩) Q.P_mem
  obtain ⟨D, hDant, hDsub, hDmax⟩ := exists_max_antichain_in_subset Q hDecM ZFSet.sep_subset
  obtain ⟨γ₀, hγ₀1, hγ₀⟩ := CaptureVertices.bound_requests
    ((mem_antichainsIn Q).mp hDant).1
    (hQcc D ((mem_antichainsIn Q).mp hDant).1 ((mem_antichainsIn Q).mp hDant).2) hdomD
    fun _ hq ↦ let ⟨β, hβ, h⟩ := (ZFSet.mem_sep.mp (hDsub hq)).2; ⟨β, hβ, hβ, h⟩
  let γ := insert γ₀ γ₀
  have hγ1 : γ ∈ aleph1In U.carrier := isLimitOrdinal_aleph1In.2.2 γ₀ hγ₀1
  have hγU := trans ha₁U hγ1
  exact hAunc (isCountableIn_of_subset (dom_mem hAU) (sep_mem_of_definable (by zfdef) hTU)
    (fun x hx ↦ by
      obtain ⟨s, hxs⟩ := mem_dom.mp hx
      obtain ⟨_, hxT, _, hsQ, he⟩ := ZFSet.mem_prod.mp (hApair.1 hxs)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨r, hrQ, hrs, β₀, hβ₀1, hβ₀⟩ := hbound s hsQ
      obtain ⟨q, hqD, w, hwQ, hwr, hwq⟩ := hDmax r (ZFSet.mem_sep.mpr ⟨hrQ, β₀, hβ₀1, hβ₀⟩)
      obtain ⟨β, hβγ₀, -, hβ⟩ := hγ₀ q hqD
      have hsubβ : dom x ⊆ γ₀ := fun _ hz ↦ (isOrdinal_aleph1In.mem hγ₀1).isTransitive _ hβγ₀
        (hβ x hxT s hsQ hxs ⟨w, hwQ, hwq, hwr.trans hrs⟩ hz)
      exact ZFSet.mem_sep.mpr ⟨hxT,
        (((isOrdinal_aleph1In.mem (hT.isOrdinal_dom hxT)).subset_iff_eq_or_mem
          (isOrdinal_aleph1In.mem hγ₀1)).mp hsubβ).elim
          (· ▸ ZFSet.mem_insert γ₀ γ₀) (ZFSet.mem_insert_of_mem _)⟩)
    (initial_isCountableIn hT hTU hγ1))

/-- If `X` is a `P`-name and `𝒫(dom X × P.P) ∈ H(θ)^M`, then `𝒫(val G X) ∈ H(θ)^{M[G]}`. -/
theorem powersetIn_val_mem_space (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {θ X : ZFSet.{u}} (hθ : HThetaSize M.carrier θ)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hθW : HThetaSize (M.extend P hG).carrier θ)
    (hXM : X ∈ M.carrier) (hXN : IsName P.P X)
    (hPoolH : powersetIn M.carrier (ZFSet.prod (dom X) P.P) ∈ HThetaSpace M.carrier θ)
    (hValH : val G X ∈ HThetaSpace (M.extend P hG).carrier θ) :
    powersetIn (M.extend P hG).carrier (val G X) ∈ HThetaSpace (M.extend P hG).carrier θ := by
  let W := (M.extend P hG).carrier; let : TransitiveModel W := (M.extend P hG).model
  have hsub := subset_genericExtension P hG.one_mem
  let pool := powersetIn M.carrier (ZFSet.prod (dom X) P.P)
  have hpoolM := powersetIn_mem (prod_mem (dom_mem hXM) P.P_mem)
  obtain ⟨-, μ, hμθ, hμInj⟩ := (mem_heredCardLtIn hθ.mem hθ.regular.1).mp hPoolH
  obtain ⟨E, hEM, hEN, hEVal⟩ := exists_evalGraph_name P hpoolM
  have hpoolN := sep_mem_of_definable (definable1_isName P.P_mem) hpoolM
  have hEV : val G E ∈ W := ⟨E, hEM, hEN, rfl⟩
  have hPV := powersetIn_mem (hθW.mem_V hValH)
  let poolSub := ZFSet.sep (fun τ ↦ ∃ S ∈ powersetIn W (val G X), ZFSet.pair τ S ∈ val G E)
    (ZFSet.sep (IsName P.P) pool)
  have hpoolSubW : poolSub ∈ W := sep_mem_of_definable (by zfdef) (hsub hpoolN)
  have hsurj : HasSurjectionIn W poolSub (powersetIn W (val G X)) :=
    ⟨ZFSet.sep (fun p ↦ ∃ τ ∈ poolSub, ∃ S ∈ powersetIn W (val G X),
        p = ZFSet.pair τ S ∧ ZFSet.pair τ S ∈ val G E)
      (ZFSet.prod poolSub (powersetIn W (val G X))),
     sep_mem_of_definable (by zfdef) (prod_mem hpoolSubW hPV),
     ⟨fun _ h ↦ ZFSet.sep_subset h, fun τ hτ ↦ by
        obtain ⟨-, S, hSW, hES⟩ := ZFSet.mem_sep.mp hτ
        exact ⟨S, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hτ, hSW⟩, τ, hτ, S, hSW, rfl, hES⟩,
          fun _ hS' ↦ by
            obtain ⟨-, _, _, _, _, he, hE'⟩ := ZFSet.mem_sep.mp hS'
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
            obtain ⟨σ₁, -, -, h1⟩ := (hEVal hG.one_mem _).mp hE'
            obtain ⟨σ₂, -, -, h2⟩ := (hEVal hG.one_mem _).mp hES
            obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
            obtain ⟨hσ, rfl⟩ := ZFSet.pair_inj.mp h2
            rw [hσ]⟩⟩,
     fun S hS ↦ by
      obtain ⟨hSW, hSX⟩ := (mem_powersetIn (hθW.mem_V hValH)).mp hS
      obtain ⟨σ, hσM, hσN, hσVal⟩ := hSW
      let τ := ZFSet.sep (fun pr ↦ ∃ π ∈ dom X, ∃ w ∈ P.P,
          pr = ZFSet.pair π w ∧ ForcesMem P w π σ) (ZFSet.prod (dom X) P.P)
      have hτM : τ ∈ M.carrier := by
        have hFM : Definable2 M.carrier fun w π ↦ ForcesMem P w π σ :=
          ((definable3_forcesMem P).reindex fun | 0 => 1 | 1 => 2 | _ => 0).spec hσM
        exact sep_mem_of_definable (DefinablePred.bex_const trans (dom_mem hXM)
          (DefinablePred.bex_const trans P.P_mem
            ((Delta0Pred.isPair trans nonempty 1 0 2).toDefinable.and
              (hFM.reindex fun | 0 => 0 | _ => 1))) |>.of_iff fun _ _ ↦ by
            simp only [Function.comp_apply, envCons_zero, envCons_succ])
          (prod_mem (dom_mem hXM) P.P_mem)
      have hτN : IsName P.P τ := isName_iff.mpr fun _ hp ↦ by
        obtain ⟨-, π, hπ, w, hw, rfl, -⟩ := ZFSet.mem_sep.mp hp
        obtain ⟨_, hv⟩ := mem_dom.mp hπ
        obtain ⟨_, _, he, -, hπN⟩ := isName_iff.mp hXN _ hv
        exact ⟨π, w, rfl, hw, (ZFSet.pair_inj.mp he).1 ▸ hπN⟩
      have hτval : val G τ = S := ZFSet.ext fun _ ↦
        ⟨fun hy ↦ by
          obtain ⟨π, w, hpw, hwG, rfl⟩ := mem_val.mp hy
          obtain ⟨-, _, hπ', _, _, he, hF⟩ := ZFSet.mem_sep.mp hpw
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          obtain ⟨_, hv⟩ := mem_dom.mp hπ'
          obtain ⟨_, _, hev, -, hπN⟩ := isName_iff.mp hXN _ hv
          let ρ : ℕ → ZFSet.{u} := fun | 0 => π | _ => σ
          rw [← hσVal]
          exact (truth_lemma hG (.mem 0 1) (ρ := ρ)
            (fun i ↦ by cases i <;> [exact trans (dom_mem hXM) hπ'; exact hσM])
            (fun i ↦ by cases i with
              | zero => change IsName P.P π; rw [(ZFSet.pair_inj.mp hev).1]; exact hπN
              | succ _ => exact hσN)).mpr
            ⟨w, hwG, hF⟩,
         fun hy ↦ by
          obtain ⟨π, q, hqX, -, hval⟩ := mem_val.mp (hSX hy)
          obtain ⟨_, _, hev, -, hπN⟩ := isName_iff.mp hXN _ hqX
          have hπd := mem_dom.mpr ⟨q, hqX⟩
          let ρ : ℕ → ZFSet.{u} := fun | 0 => π | _ => σ
          obtain ⟨w, hwG, hwF⟩ := (truth_lemma hG (.mem 0 1) (ρ := ρ)
            (fun i ↦ by cases i <;> [exact trans (dom_mem hXM) hπd; exact hσM])
            (fun i ↦ by cases i with
              | zero => change IsName P.P π; rw [(ZFSet.pair_inj.mp hev).1]; exact hπN
              | succ _ => exact hσN)).mp
            (by change val G π ∈ val G σ; rw [hval, hσVal]; exact hy)
          exact mem_val.mpr ⟨π, w, ZFSet.mem_sep.mpr
            ⟨ZFSet.pair_mem_prod.mpr ⟨hπd, hG.subset hwG⟩, π, hπd, w, hG.subset hwG, rfl, hwF⟩,
            hwG, hval⟩⟩
      have hτP : τ ∈ pool := (mem_powersetIn (prod_mem (dom_mem hXM) P.P_mem)).mpr
        ⟨hτM, ZFSet.sep_subset⟩
      have hE := (hEVal hG.one_mem _).mpr ⟨τ, hτP, hτN, by rw [hτval]⟩
      have hτs : τ ∈ poolSub := ZFSet.mem_sep.mpr ⟨ZFSet.mem_sep.mpr ⟨hτP, hτN⟩, S, hS, hE⟩
      exact ⟨τ, hτs, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hτs, hS⟩, τ, hτs, S, hS, rfl, hE⟩⟩⟩
  exact mem_heredCardLtIn_of_subset hθW.mem hθW.regular hθW.omega hPV
    (fun _ hS ↦ let ⟨hSW, hSX⟩ := (mem_powersetIn (hθW.mem_V hValH)).mp hS
      hθW.subset hSW hValH hSX)
    ⟨μ, hμθ, hasInjectionIn_trans hPV hpoolSubW (hsub (trans hθ.mem hμθ))
      (hasInjectionIn_of_hasSurjectionIn hPV hpoolSubW hsurj)
      (hasInjectionIn_trans hpoolSubW (hsub hpoolM) (hsub (trans hθ.mem hμθ))
        (hasInjectionIn_of_subset hpoolSubW fun _ h ↦ ZFSet.sep_subset (ZFSet.sep_subset h))
        (HasInjectionIn.in_larger_model
          (hasInjectionIn_trans hpoolM (tc_mem hpoolM) (trans hθ.mem hμθ)
            (hasInjectionIn_of_subset hpoolM (subset_tc pool)) hμInj) hsub))⟩

end TopologyByExample.Forcing.CaptureFinal
