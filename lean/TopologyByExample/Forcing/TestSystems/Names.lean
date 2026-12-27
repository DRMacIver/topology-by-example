/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.TestSystems.Selection
import TopologyByExample.Forcing.TestSystems.Submodels

/-!
# Names of functions and tables

Let `N` be an elementary submodel which contains a poset `P`. For each function in `N[G]` between
sets in `N` there is a table in `N` such that the conditions in `G` decide the values of the
function according to the table. Hence the extension of `N` by a generic set which contains a good
generic condition is good.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.RandomGuess

open TransitiveModel PPointLimit PartitionTight

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {T : TestSystem.{u}} {G : Set ZFSet.{u}}
  {θ N R I C W X D τ g q ρ : ZFSet.{u}}

/-- The conditions which force a given element of `X` into the set named by `τ` are given by a
relation in the submodel. -/
theorem exists_forced (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ) (hPN : Has N P) (ho : P.one ∈ N)
    (hX : X ∈ N) (hτ : τ ∈ N) : ∃ E ∈ N, E ⊆ ZFSet.prod P.P X ∧ ∀ p x,
      ZFSet.pair p x ∈ E ↔ p ∈ P.P ∧ x ∈ X ∧ ForcesMem P p (check P.one x) τ := by
  have hP := hPN.carrier
  have hl := hPN.order
  have hPM := P.P_mem
  have hXM := hm.trans hX
  have hτM := hm.trans hτ
  have hHt := heredCardLtIn_isTransitive hm.mem hm.regular.1
  have hH {x} (h : x ∈ N) : x ∈ heredCardLtIn M.carrier θ := hm.elem.2.2.1 h
  have hck := definable2_check (M := M.carrier) P.one_mem
  have hF := definable3_forcesMem P
  let E := ZFSet.sep (fun z ↦ ∃ p ∈ P.P, ∃ x ∈ X, z = ZFSet.pair p x ∧
    ∃ c ∈ M.carrier, c = check P.one x ∧ ForcesMem P p c τ) (ZFSet.prod P.P X)
  have hEM : E ∈ M.carrier := sep_mem_of_definable (by zfdef [hck, hF]) (prod_mem hPM hXM)
  have hEm (p x : ZFSet.{u}) : ZFSet.pair p x ∈ E ↔
      p ∈ P.P ∧ x ∈ X ∧ ForcesMem P p (check P.one x) τ := by
    constructor
    · intro h
      obtain ⟨-, p', hp, x', hx, he, c, -, rfl, h⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hp, hx, h⟩
    · rintro ⟨hp, hx, h⟩
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hx⟩, p, hp, x, hx, rfl, _,
        check_mem P.one_mem (trans hXM hx), rfl, h⟩
  refine ⟨E, ?_, ZFSet.sep_subset, hEm⟩
  obtain ⟨φ, hφ⟩ := exists_formula_forcesMem (M := M.carrier)
  have hφp : PureFormula (fun T ρ ↦ Realize T φ ρ) := ⟨φ, fun _ _ _ _ ↦ Iff.rfl⟩
  let s₁ : ℕ → ℕ := fun | 0 => 6 | 1 => 1 | _ => 0
  let s₂ : ℕ → ℕ := fun | 0 => 4 | 1 => 5 | 2 => 2 | 3 => 0 | _ => 7
  obtain ⟨ψ, hψ⟩ := PureFormula.bex 1 (PureFormula.bex 6
    ((PureDelta0.isPair 1 0 2).toPureFormula.and (PureFormula.ex
      ((pureFormula_isCheck.reindex s₁).and (hφp.reindex s₂)))))
  let c : ℕ → ZFSet.{u} := fun | 0 => P.P | 1 => P.le | 2 => P.one | 3 => τ | _ => X
  have hc : ∀ i, c i ∈ N := fun i ↦ by rcases i with _ | _ | _ | _ | _ <;> assumption
  have hXP := Model.prod_mem hm hP hX
  refine elemSubmodel_sep_mem hm.elem.2.2 hHt (φ := ψ) hc hXP
    (subset_mem_heredCardLtIn_of_mem hm.mem hm.regular.1 hEM (hH hXP) ZFSet.sep_subset)
      ZFSet.sep_subset fun z hz ↦ ?_
  have hzH := hHt _ (hH hXP) hz
  rw [hψ {z | z ∈ heredCardLtIn M.carrier θ} (fun _ _ hu hv ↦ hHt _ hu hv) (envCons z c)
    (fun i ↦ by cases i <;> [exact hzH; exact hH (hc _)]), ZFSet.mem_sep, and_iff_right hz]
  refine exists_congr fun p ↦ and_congr_right fun hp ↦ exists_congr fun x ↦
    and_congr_right fun hx ↦ and_congr_right fun _ ↦ ?_
  have hpH := hHt _ (hH hP) hp
  have hxH := hHt _ (hH hX) hx
  have hr {d : ZFSet.{u}} (hd : d ∈ heredCardLtIn M.carrier θ) :
      Realize {z | z ∈ heredCardLtIn M.carrier θ} φ
        (envCons d (envCons x (envCons p (envCons z c))) ∘ s₂) ↔ ForcesMem P p d τ :=
    hφ hm.mem hm.regular hm.omega P hpow (hH hl) hpH hd (hH hτ) _ rfl rfl rfl rfl rfl fun k ↦ by
      rcases k with _ | _ | _ | _ | _
      exacts [hH hP, hH hl, hpH, hd, hH hτ]
  constructor
  · rintro ⟨d, -, rfl, h⟩
    have hd := check_mem_heredCardLtIn hm.mem hm.regular hm.omega (hH ho) hxH
    obtain ⟨f, hf, h1, h2, h3⟩ := exists_checkApprox_mem_heredCardLtIn hm.mem hm.regular hm.omega
      (hH ho) hxH
    exact ⟨_, hd, ⟨f, hf, h1, h2, h3⟩, (hr hd).mpr h⟩
  · rintro ⟨d, hd, ⟨f, -, h1, h2, h3⟩, h⟩
    have hde : d = check P.one x := (apply_eq_of_mem h1.1 h3).symm.trans (h1.apply_eq h2)
    exact ⟨d, trans (heredCardLtIn_mem hm.mem) hd, hde, (hr hd).mp h⟩

/-- **From names to tables.** A function in `N[G]` between members of `N` is given by a table in
`N`. -/
theorem exists_table_of_name (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ) (hPN : Has N P) (ho : P.one ∈ N)
    (hG : IsGeneric P G) (hI : I ∈ N) (hC : C ∈ N) (hW : W ∈ N) (hg : g ∈ genericSubmodel P N G)
    (hgf : ZFSet.IsFunc I C g) (hgW : ∀ x ∈ I, ZFSet.pair x (apply g x) ∈ W) :
    ∃ D ∈ N, Table P I C W D ∧
      ∀ x ∈ I, ∃ w ∈ G, ZFSet.pair w (ZFSet.pair x (apply g x)) ∈ D := by
  obtain ⟨τ, hτ, hn, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hg
  have hIC := Model.prod_mem hm hI hC
  obtain ⟨E, hE, -, hEm⟩ := exists_forced hm hpow hPN ho hIC hτ
  have hP := hPN.carrier
  have hl := hPN.order
  have hne : ∃ a, a ∈ N := ⟨_, hP⟩
  have hPM := P.P_mem
  have hL := definable_le P
  have hIM := hm.trans hI
  have hCM := hm.trans hC
  have hWM := hm.trans hW
  have hEM := hm.trans hE
  have hgfn := isFunction_of_isFunc hgf
  have hap {x} (hx : x ∈ I) : apply (val G τ) x ∈ C := apply_mem_codomain hgf hx
  have hpt {x} (hx : x ∈ I) : ZFSet.pair x (apply (val G τ) x) ∈ val G τ :=
    pair_apply_mem hgfn ((dom_eq_of_isFunc hgf).symm ▸ hx)
  -- Membership in the generic function.
  have htr {x} (hx : x ∈ ZFSet.prod I C) : x ∈ val G τ ↔ ∃ p ∈ G, ZFSet.pair p x ∈ E := by
    have hxM := trans (hm.trans hIC) hx
    have h := truth_mem hG (check_mem P.one_mem hxM) (hm.trans hτ) (isName_check P.one_mem_P x) hn
    rw [val_check hG.one_mem] at h
    rw [h]
    exact exists_congr fun p ↦ and_congr_right fun hp ↦
      ((hEm p x).trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hG.subset hp, hx, h⟩⟩).symm
  let S (u x a : ZFSet.{u}) : Prop := ZFSet.pair x a ∈ W ∧ (ZFSet.pair u (ZFSet.pair x a) ∈ E ∨
    ∀ v ∈ P.P, ZFSet.pair v u ∈ P.le → ∀ b ∈ C, ZFSet.pair x b ∈ W →
      ZFSet.pair v (ZFSet.pair x b) ∉ E)
  have hlM := P.le_mem
  obtain ⟨D, hD, h1, h2⟩ := exists_table (P := P) (W := W) hIM hCM (R := S)
    (by unfold S; zfdef) (fun _ _ _ h ↦ h.1) fun s hs x hx ↦ by
      by_cases h : ∃ v ∈ P.P, ZFSet.pair v s ∈ P.le ∧ ∃ b ∈ C, ZFSet.pair x b ∈ W ∧
          ZFSet.pair v (ZFSet.pair x b) ∈ E
      · obtain ⟨v, -, h1, b, hb, h2, h3⟩ := h
        exact ⟨v, h1, b, hb, h2, .inl h3⟩
      · exact ⟨s, .refl hs, _, hap hx, hgW x hx, .inr fun v hv h1 b hb h2 h3 ↦
          h ⟨v, hv, h1, b, hb, h2, h3⟩⟩
  obtain ⟨D', hD', h3, h4⟩ := exists_mem_model hm (Model.prod_mem hm hP hIC) (R := fun D ↦
    TableB P.P P.le (ZFSet.prod P.P (ZFSet.prod I C)) I C W D ∧
      ∀ v ∈ P.P, ∀ x ∈ I, ∀ a ∈ C, ZFSet.pair v (ZFSet.pair x a) ∈ D → ∃ u ∈ P.P,
        ZFSet.pair v u ∈ P.le ∧ S u x a) (by
      have := Model.prod_mem hm hP hIC
      unfold TableB S
      bdef hne) hD h1.sub ⟨tableB_iff.mpr h1, fun v _ x _ a _ h ↦ by
        obtain ⟨u, h5, h6⟩ := h2 v x a h
        exact ⟨u, h5.mem_right, h5, h6⟩⟩
  have h3 := tableB_iff.mp h3
  refine ⟨D', hD', h3, fun x hx ↦ ?_⟩
  have hD'M := hm.trans hD'
  have hxM := trans hIM hx
  obtain ⟨w, hwG, hw⟩ := hG.meets_dense
    (ZFSet.sep (fun w ↦ ∃ a ∈ C, ZFSet.pair w (ZFSet.pair x a) ∈ D') P.P)
    (sep_mem_of_definable (by zfdef) hPM) fun p hp ↦ by
      obtain ⟨w, a, h5, h6⟩ := h3.dense p hp x hx
      exact ⟨w, ZFSet.mem_sep.mpr ⟨h5.mem_left, a, (h3.mem h6).2.2, h6⟩, h5⟩
  obtain ⟨hwP, a, ha, hwa⟩ := ZFSet.mem_sep.mp hw
  obtain ⟨u, hu, hwu, hxa, h5⟩ := h4 w hwP x hx a ha hwa
  have huG := hG.upward hwG hu hwu
  suffices h : a = apply (val G τ) x from ⟨w, hwG, h ▸ hwa⟩
  rcases h5 with h5 | h5
  · exact (apply_eq_of_mem hgfn ((htr (ZFSet.pair_mem_prod.mpr ⟨hx, ha⟩)).mpr ⟨u, huG, h5⟩)).symm
  · obtain ⟨p, hp, h6⟩ := (htr (ZFSet.pair_mem_prod.mpr ⟨hx, hap hx⟩)).mp (hpt hx)
    obtain ⟨v, hv, hvp, hvu⟩ := hG.directed hp huG
    obtain ⟨-, h7, h8⟩ := (hEm _ _).mp h6
    exact (h5 v (hG.subset hv) hvu _ (hap hx) (hgW x hx)
      ((hEm _ _).mpr ⟨hG.subset hv, h7, h8.mono hvp⟩)).elim

/-- A rate of a function in `N[G]` can be chosen in `N`. -/
theorem exists_rate (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ) (hPN : Has N P) (ho : P.one ∈ N)
    (hq : IsNGenericIn M.carrier P N q) (hG : IsGeneric P G) (hqG : q ∈ G) (hC : C ∈ N)
    (hR : R ∈ N) (hg : g ∈ genericSubmodel P N G) (hgf : ZFSet.IsFunc natPairs C g) (hρ : ρ ∈ R)
    (hgρ : ∀ i m : ℕ, ZFSet.pair (zfNat m) (apply g (ZFSet.pair (zfNat i) (zfNat m))) ∈ ρ) :
    ∃ ρ' ∈ R, ρ' ∈ N ∧
      ∀ i m : ℕ, ZFSet.pair (zfNat m) (apply g (ZFSet.pair (zfNat i) (zfNat m))) ∈ ρ' := by
  obtain ⟨τ, hτ, hn, rfl⟩ := (mem_genericSubmodel_iff P hG.one_mem).mp hg
  have hω := omega_in hm hPN
  have hgr := grid_in hm hPN
  have hIC := Model.prod_mem hm hgr hC
  obtain ⟨E, hE, -, hEm⟩ := exists_forced hm hpow hPN ho hIC hτ
  have hP := hPN.carrier
  have hl := hPN.order
  have hne : ∃ a, a ∈ N := ⟨_, hP⟩
  have hPM := P.P_mem
  have hlM := P.le_mem
  have hCM := hm.trans hC
  have hEM := hm.trans hE
  have hRM := hm.trans hR
  have hρM := trans hRM hρ
  have hωM := hm.trans hω
  have hgM := hm.trans hgr
  have hgfn := isFunction_of_isFunc hgf
  have hval {x a p : ZFSet.{u}} (hp : p ∈ G) (h : ZFSet.pair p (ZFSet.pair x a) ∈ E) :
      a = apply (val G τ) x := by
    obtain ⟨-, hx, hF⟩ := (hEm _ _).mp h
    have h := (truth_mem hG (check_mem P.one_mem (trans (hm.trans hIC) hx)) (hm.trans hτ)
      (isName_check P.one_mem_P _) hn).mpr ⟨p, hp, hF⟩
    rw [val_check hG.one_mem] at h
    exact (apply_eq_of_mem hgfn h).symm
  let S (p σ : ZFSet.{u}) : Prop := ∀ v ∈ P.P, ZFSet.pair v p ∈ P.le → ∀ e ∈ ZFSet.omega,
    ∀ m ∈ ZFSet.omega, ∀ x ∈ natPairs, x = ZFSet.pair e m → ∀ a ∈ C,
      ZFSet.pair v (ZFSet.pair x a) ∈ E → ZFSet.pair m a ∈ σ
  -- Some condition in the generic set forces the given rate.
  obtain ⟨p, hpG, hp⟩ : ∃ p ∈ G, S p ρ := by
    obtain ⟨p, hpG, hp⟩ := hG.meets_dense (ZFSet.sep (fun p ↦ S p ρ ∨ ∃ e ∈ ZFSet.omega,
      ∃ m ∈ ZFSet.omega, ∃ x ∈ natPairs, x = ZFSet.pair e m ∧ ∃ a ∈ C,
        ZFSet.pair p (ZFSet.pair x a) ∈ E ∧ ZFSet.pair m a ∉ ρ) P.P)
      (sep_mem_of_definable (by unfold S; zfdef) hPM) fun p hp ↦ by
        by_cases h : S p ρ
        · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inl h⟩, P.le_refl p hp⟩
        · unfold S at h
          push Not at h
          obtain ⟨v, hv, h1, e, he, m, hm, x, hx, h2, a, ha, h3, h4⟩ := h
          exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inr ⟨e, he, m, hm, x, hx, h2, a, ha, h3, h4⟩⟩, h1⟩
    refine ⟨p, hpG, (ZFSet.mem_sep.mp hp).2.resolve_right ?_⟩
    rintro ⟨e, he, m, hm, x, -, rfl, a, -, h3, h4⟩
    obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    exact h4 (hval hpG h3 ▸ hgρ e m)
  -- The generic set contains such a condition of the submodel.
  have hSm {p p' σ} (h : S p σ) (hp : P.Le p' p) : S p' σ :=
    fun v hv h1 ↦ h v hv (ForcingPoset.Le.trans h1 hp)
  let Δ := ZFSet.sep (fun p ↦ (∃ σ ∈ R, S p σ) ∨
    ∀ v ∈ P.P, ZFSet.pair v p ∈ P.le → ¬ ∃ σ ∈ R, S v σ) P.P
  have hΔ : Δ ∈ N := sep_mem_model hm hP (by unfold S; bdef hne)
  have hΔd : P.IsDense Δ := fun p hp ↦ by
    by_cases h : ∃ v ∈ P.P, ZFSet.pair v p ∈ P.le ∧ ∃ σ ∈ R, S v σ
    · obtain ⟨v, hv, h1, h2⟩ := h
      exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inl h2⟩, h1⟩
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun v hv h1 h2 ↦ h ⟨v, hv, h1, h2⟩⟩, P.le_refl p hp⟩
  have hNM := hm.elem.1
  have hΔM := hm.trans hΔ
  obtain ⟨w, hwG, hw, -⟩ := hG.meets_denseBelow hqG
    (D := ZFSet.sep (fun w ↦ ∃ d ∈ Δ ∩ N, ZFSet.pair w d ∈ P.le) P.P)
    (sep_mem_of_definable (by
      have := inter_mem hΔM hNM
      zfdef) hPM) fun v _ hv ↦ by
        obtain ⟨d, hd, w, hw, h1, h2⟩ := hq.2 Δ hΔ ZFSet.sep_subset hΔd v hv
        exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, d, hd, h2⟩, h1⟩
  obtain ⟨-, d, hd, hwd⟩ := ZFSet.mem_sep.mp hw
  obtain ⟨hdΔ, hdN⟩ := ZFSet.mem_inter.mp hd
  obtain ⟨hdP, hdS⟩ := ZFSet.mem_sep.mp hdΔ
  have hdG := hG.upward hwG hdP hwd
  have hdS : ∃ σ ∈ R, S d σ := by
    refine hdS.resolve_right fun h ↦ ?_
    obtain ⟨v, hv, h1, h2⟩ := hG.directed hdG hpG
    exact h v (hG.subset hv) h1 ⟨ρ, hρ, hSm hp h2⟩
  obtain ⟨σ, hσN, hσ⟩ := hm.pick (sep_mem_model hm hR (R := fun σ ↦ S d σ)
    (by unfold S; bdef hne)) (by
      obtain ⟨σ, h1, h2⟩ := hdS
      exact ⟨σ, ZFSet.mem_sep.mpr ⟨h1, h2⟩⟩)
  obtain ⟨hσR, hσ⟩ := ZFSet.mem_sep.mp hσ
  refine ⟨σ, hσR, hσN, fun i m ↦ ?_⟩
  have hx : ZFSet.pair (zfNat.{u} i) (zfNat m) ∈ natPairs :=
    ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩
  have hap := apply_mem_codomain hgf hx
  have hxa := ZFSet.pair_mem_prod.mpr ⟨hx, hap⟩
  have hmem := pair_apply_mem hgfn ((dom_eq_of_isFunc hgf).symm ▸ hx)
  have h := truth_mem hG (check_mem P.one_mem (trans (hm.trans hIC) hxa)) (hm.trans hτ)
    (isName_check P.one_mem_P _) hn
  rw [val_check hG.one_mem] at h
  obtain ⟨v, hv, hF⟩ := h.mp hmem
  obtain ⟨v', hv', h1, h2⟩ := hG.directed hdG hv
  exact hσ v' (hG.subset hv') h1 _ (zfNat_mem_omega i) _ (zfNat_mem_omega m) _ hx rfl _ hap
    ((hEm _ _).mpr ⟨hG.subset hv', hxa, hF.mono h2⟩)

/-- Good conditions make the extension of a submodel good which contains the given largest
condition. -/
private theorem Relative.goodR_of_goodAt_one {bad : ZFSet.{u} → ZFSet.{u} → Prop} {C : ZFSet.{u}}
    (hm : Model M.carrier θ N) (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hPN : Has N P) (ho : P.one ∈ N) (hT : T.Mem N) (hTI : T.IsIn M.carrier) (hR : R ∈ N)
    (htr : ∀ x ∈ T.X, x ∈ N ↔ x ∈ T.K) (hb : Definable2 M.carrier bad)
    (hdown : ∀ w w' a, P.Le w' w → bad w a → bad w' a) (hq : IsNGenericIn M.carrier P N q)
    (hgood : Relative.GoodAt T bad R P N q) (hG : IsGeneric P G) (hqG : q ∈ G)
    (hC : ∀ a ∈ C, ∃ t ∈ G, bad t a) : GoodR { T with bad := C } R (genericSubmodel P N G) := by
  have hω := omega_in hm hPN
  have hgr := grid_in hm hPN
  have hgA := Model.prod_mem hm hgr hT.A
  have hne : ∃ a, a ∈ N := ⟨_, hω⟩
  have hPM := P.P_mem
  have hlM := P.le_mem
  have hhit := hTI.hit
  have hAM := hTI.A
  have hωM := hm.trans hω
  refine ⟨fun ρ hρ g hg hgf hgρ ↦ ?_, fun t ht hs k ↦ ?_, fun x hx ↦ ?_⟩
  · obtain ⟨σ, hσR, hσN, hgσ⟩ := exists_rate hm hpow hPN ho hq hG hqG hT.A hR hg hgf hρ hgρ
    have hA := hT.A
    have hwN : wide T.A σ ∈ N := sep_mem_model hm hgA (by bdef hne)
    obtain ⟨H, hH, hHt, hHv⟩ := exists_table_of_name hm hpow hPN ho hG hgr hA hwN hg hgf
      fun x hx ↦ by
        have hap := apply_mem_codomain hgf hx
        obtain ⟨e, he, m, hm', rfl⟩ := ZFSet.mem_prod.mp hx
        obtain ⟨e, rfl⟩ := mem_omega_iff.mp he
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
        exact mem_wide.mpr ⟨he, hm', hap, hgσ e m⟩
    have hHM := hm.trans hH
    let K (u : ZFSet.{u}) : Prop := ∃ k ∈ ZFSet.omega, ∀ i ∈ ZFSet.omega, i ∉ k →
      ∀ m ∈ ZFSet.omega, m ∉ i → ∀ w ∈ P.P, ZFSet.pair w u ∈ P.le → ∀ a ∈ T.A,
        ZFSet.pair w (ZFSet.pair (ZFSet.pair i m) a) ∈ H → ¬ bad w a
    obtain ⟨u, huG, hu, -⟩ := hG.meets_denseBelow hqG (D := ZFSet.sep K P.P)
      (sep_mem_of_definable (by unfold K; zfdef [hb]) hPM) fun v _ hv ↦ by
        obtain ⟨u, h1, k, hk⟩ := hgood.avoid σ hσR H hH hHt v hv
        refine ⟨u, ZFSet.mem_sep.mpr ⟨h1.mem_left, zfNat k, zfNat_mem_omega k,
          fun i hi hik m hm' hmi w _ hw a _ h ↦ ?_⟩, h1⟩
        obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
        obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm'
        exact hk i (not_lt.mp fun h ↦ hik (zfNat_mem_iff.mpr h)) m
          (not_lt.mp fun h ↦ hmi (zfNat_mem_iff.mpr h)) w hw a h
    obtain ⟨-, k, hk, hu⟩ := ZFSet.mem_sep.mp hu
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    refine ⟨k, fun i hi m hm' hbad ↦ ?_⟩
    obtain ⟨t, ht, hta⟩ := hC _ hbad
    obtain ⟨w, hw, h1⟩ := hHv (ZFSet.pair (zfNat i) (zfNat m))
      (ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega i, zfNat_mem_omega m⟩)
    obtain ⟨v₀, hv₀, h2, h3⟩ := hG.directed huG hw
    obtain ⟨v, hv, h4, h5⟩ := hG.directed hv₀ ht
    exact hu _ (zfNat_mem_omega i) (fun h ↦ (zfNat_mem_iff.mp h).not_ge hi) _ (zfNat_mem_omega m)
      (fun h ↦ (zfNat_mem_iff.mp h).not_ge hm') v (hG.subset hv) (h4.trans h2) _ (hHt.mem h1).2.2
      (hHt.down (h4.trans h3) h1) (hdown _ _ _ h5 hta)
  · obtain ⟨D, hD, hDt, hDv⟩ := exists_table_of_name hm hpow hPN ho hG hω hT.B hT.U ht hs.func
      fun x hx ↦ by
        obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
        exact hs.small n
    have hDM := hm.trans hD
    have hkM := trans hωM (zfNat_mem_omega.{u} k)
    obtain ⟨u, huG, hu, -⟩ := hG.meets_denseBelow hqG (D := ZFSet.sep (fun u ↦
      ∃ n ∈ ZFSet.omega, n ∉ zfNat k ∧ ∃ b ∈ T.hit, ZFSet.pair u (ZFSet.pair n b) ∈ D) P.P)
      (sep_mem_of_definable (by zfdef) hPM) fun v _ hv ↦ by
        obtain ⟨u, h1, n, hn, b, hb, h2⟩ := hgood.catch_ D hD hDt v hv k
        exact ⟨u, ZFSet.mem_sep.mpr ⟨h1.mem_left, _, zfNat_mem_omega n,
          fun h ↦ (zfNat_mem_iff.mp h).not_ge hn, b, hb, h2⟩, h1⟩
    obtain ⟨-, n, hn, hnk, b, hb, hu⟩ := ZFSet.mem_sep.mp hu
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    refine ⟨n, not_lt.mp fun h ↦ hnk (zfNat_mem_iff.mpr h), ?_⟩
    obtain ⟨w, hw, h1⟩ := hDv _ hn
    obtain ⟨v, -, h2, h3⟩ := hG.directed huG hw
    exact hDt.unique (hDt.down h2 hu) (hDt.down h3 h1) ▸ hb
  · rw [← htr x hx, mem_genericSubmodel_iff_mem hm hpow hPN hq hG hqG hT.X hx]

/-- **Good conditions make the extension of the submodel good**, for bad tests given by names. Here
each member of `C` is made bad by some condition in the generic set. -/
theorem Relative.goodR_of_goodAt {bad : ZFSet.{u} → ZFSet.{u} → Prop} {C : ZFSet.{u}}
    (hm : Model M.carrier θ N) (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ)
    (hPN : Has N P) (hT : T.Mem N) (hTI : T.IsIn M.carrier) (hR : R ∈ N)
    (htr : ∀ x ∈ T.X, x ∈ N ↔ x ∈ T.K) (hb : Definable2 M.carrier bad)
    (hdown : ∀ w w' a, P.Le w' w → bad w a → bad w' a) (hq : IsNGenericIn M.carrier P N q)
    (hgood : Relative.GoodAt T bad R P N q) (hG : IsGeneric P G) (hqG : q ∈ G)
    (hC : ∀ a ∈ C, ∃ t ∈ G, bad t a) : GoodR { T with bad := C } R (genericSubmodel P N G) := by
  obtain ⟨o, h1, h2, h3⟩ := exists_largest hm hPN
  rw [← genericSubmodel_posetWithOne (ho := h2) (h := h3) hG]
  exact Relative.goodR_of_goodAt_one hm hpow ⟨hPN.carrier, hPN.order⟩ h1 hT hTI hR htr hb hdown hq
    ⟨fun ρ hρ H hH h ↦ hgood.avoid ρ hρ H hH ⟨h.sub, h.down, h.unique, h.small, h.dense⟩,
      fun t ht h ↦ hgood.catch_ t ht ⟨h.sub, h.down, h.unique, h.small, h.dense⟩⟩
    (isGeneric_posetWithOne hG) hqG hC

/-- **Good conditions make the extension of the submodel good.** -/
theorem goodR_of_goodAt (hm : Model M.carrier θ N)
    (hpow : powersetIn M.carrier P.P ∈ heredCardLtIn M.carrier θ) (hPN : Has N P) (hT : T.Mem N)
    (hTI : T.IsIn M.carrier) (hR : R ∈ N) (htr : ∀ x ∈ T.X, x ∈ N ↔ x ∈ T.K)
    (hq : IsNGenericIn M.carrier P N q) (hgood : GoodAt T R P N q) (hG : IsGeneric P G)
    (hqG : q ∈ G) : GoodR T R (genericSubmodel P N G) := by
  have hbad := hTI.bad
  exact Relative.goodR_of_goodAt (C := T.bad) hm hpow hPN hT hTI hR htr (by zfdef)
    (fun _ _ _ _ h ↦ h) hq hgood hG hqG fun _ h ↦ ⟨q, hqG, h⟩

end TopologyByExample.Forcing.RandomGuess
