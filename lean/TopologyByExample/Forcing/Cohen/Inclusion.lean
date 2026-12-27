/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Hessenberg
public import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
public import TopologyByExample.Forcing.Cohen.Poset
public import TopologyByExample.Forcing.Preservation.CCC

/-!
# Cohen conditions which agree

Two Cohen conditions which agree on their common domain are compatible. An injection of index sets
gives an injection of Cohen posets.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Two Cohen conditions in `Add(ω, κ)` agreeing on their shared domain are compatible via
`p₁ ∪ p₂`. -/
theorem cohenPoset_union_compat {κ p₁ p₂ : ZFSet.{u}} (hκM : κ ∈ M)
    (hp₁ : p₁ ∈ (cohenPoset M κ hκM).P) (hp₂ : p₂ ∈ (cohenPoset M κ hκM).P)
    (hAgree : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ p₁ → ZFSet.pair x y₂ ∈ p₂ → y₁ = y₂) :
    (cohenPoset M κ hκM).Compat p₁ p₂ := by
  obtain ⟨hp₁M, hp₁sub, hp₁Fn, hp₁Fin⟩ := (mem_cohenPoset_P hκM).mp hp₁
  obtain ⟨hp₂M, hp₂sub, hp₂Fn, hp₂Fin⟩ := (mem_cohenPoset_P hκM).mp hp₂
  have hFn : IsFunction (p₁ ∪ p₂) := by
    refine ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (hp₁Fn.1 z) (hp₂Fn.1 z),
      fun x y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
    · exact hp₁Fn.2 x y₁ y₂ h1 h2
    · exact hAgree x y₁ y₂ h1 h2
    · exact (hAgree x y₂ y₁ h2 h1).symm
    · exact hp₂Fn.2 x y₁ y₂ h1 h2
  have hDomU : dom (p₁ ∪ p₂) = dom p₁ ∪ dom p₂ := by
    ext x; simp only [mem_dom, ZFSet.mem_union]
    exact ⟨fun ⟨y, h⟩ => h.elim (fun h1 => Or.inl ⟨y, h1⟩) (fun h2 => Or.inr ⟨y, h2⟩),
      fun h => h.elim (fun ⟨y, h1⟩ => ⟨y, Or.inl h1⟩) (fun ⟨y, h2⟩ => ⟨y, Or.inr h2⟩)⟩
  have hU : p₁ ∪ p₂ ∈ (cohenPoset M κ hκM).P := (mem_cohenPoset_P hκM).mpr
    ⟨TransitiveModel.union_mem hp₁M hp₂M,
     fun z hz => (ZFSet.mem_union.mp hz).elim (fun h => hp₁sub h) (fun h => hp₂sub h),
     hFn, hDomU ▸ isFiniteIn_union (dom_mem hp₁M) (dom_mem hp₂M) hp₁Fin hp₂Fin⟩
  exact ⟨p₁ ∪ p₂, hU,
    (cohenPoset_le_iff hκM).mpr ⟨hU, hp₁, fun _ h => ZFSet.mem_union.mpr (Or.inl h)⟩,
    (cohenPoset_le_iff hκM).mpr ⟨hU, hp₂, fun _ h => ZFSet.mem_union.mpr (Or.inr h)⟩⟩

/-- Functoriality of Cohen forcing under injections: `I ↪ J` induces
`(Add(ω, I)).P ↪ (Add(ω, J)).P`. -/
theorem hasInjectionIn_cohenPoset_of_hasInjectionIn {I J : ZFSet.{u}}
    (hIM : I ∈ M) (hJM : J ∈ M) (hIJ : HasInjectionIn M I J) :
    HasInjectionIn M (cohenPoset M I hIM).P (cohenPoset M J hJM).P := by
  let posI := cohenPoset M I hIM
  let posJ := cohenPoset M J hJM
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := TransitiveModel.trans hW (zfNat_mem_omega 2)
  obtain ⟨e, heM, heInj⟩ := hIJ
  let Φ := ZFSet.sep (fun pr => ∃ p ∈ posI.P, ∃ q ∈ posJ.P, pr = ZFSet.pair p q ∧
      (∀ z ∈ p, ∃ α ∈ I, ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
        z = ZFSet.pair (ZFSet.pair α m) b ∧
        ∃ β ∈ J, ZFSet.pair α β ∈ e ∧ ZFSet.pair (ZFSet.pair β m) b ∈ q) ∧
      (∀ w ∈ q, ∃ α ∈ I, ∃ β ∈ J, ZFSet.pair α β ∈ e ∧
        ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
        w = ZFSet.pair (ZFSet.pair β m) b ∧ ZFSet.pair (ZFSet.pair α m) b ∈ p))
    (ZFSet.prod posI.P posJ.P)
  have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
    (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
      (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
        ⟨fun ⟨u, w, huw, hu, hw⟩ => by
          simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
         fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
  have hPM (a b c s : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ ρ s) :=
    (PureDelta0.bex s (hPP (a + 1) (b + 1) (c + 1) 0)).of_iff fun ρ =>
      ⟨fun ⟨z, hz, heq⟩ => by simpa [envCons_zero, envCons_succ] using heq ▸ hz,
       fun h => ⟨_, h, rfl⟩⟩
  have hΦM : Φ ∈ M := by
    -- Env: `0=pr, 1=posI.P, 2=posJ.P, 3=I, 4=ω, 5=2, 6=J, 7=e`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ q ∈ ρ 2, ρ 0 = ZFSet.pair p q ∧
          (∀ z ∈ p, ∃ α ∈ ρ 3, ∃ m ∈ ρ 4, ∃ b ∈ ρ 5, z = ZFSet.pair (ZFSet.pair α m) b ∧
            ∃ β ∈ ρ 6, ZFSet.pair α β ∈ ρ 7 ∧ ZFSet.pair (ZFSet.pair β m) b ∈ q) ∧
          (∀ w ∈ q, ∃ α ∈ ρ 3, ∃ β ∈ ρ 6, ZFSet.pair α β ∈ ρ 7 ∧ ∃ m ∈ ρ 4, ∃ b ∈ ρ 5,
            w = ZFSet.pair (ZFSet.pair β m) b ∧ ZFSet.pair (ZFSet.pair α m) b ∈ p)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 1 (PureDelta0.bex 6 (PureDelta0.bex 8 (PureDelta0.bex 10
          ((hPP 2 1 0 3).and (PureDelta0.bex 12 ((PureDelta0.pair_mem 3 0 14).and
            (hPM 0 2 1 5)))))))).and
         (PureDelta0.ball 0 (PureDelta0.bex 6 (PureDelta0.bex 10 ((PureDelta0.pair_mem 1 0 12).and
          (PureDelta0.bex 9 (PureDelta0.bex 11 ((hPP 2 1 0 4).and (hPM 3 1 0 6)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [posI.P, posJ.P, I, ZFSet.omega, zfNat.{u} 2, J, e]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact posI.P_mem
        · exact posJ.P_mem
        · exact hIM
        · exact hW
        · exact h2M
        · exact hJM
        · exact heM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem posI.P_mem posJ.P_mem)
  refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun p hp => ?_⟩, fun p₁ hp₁ p₂ hp₂ q _ h1 h2 => ?_⟩
  · obtain ⟨hpM, hpSub, hpFn, hpFin⟩ := (mem_cohenPoset_P hIM).mp hp
    -- Image `q` of `p` under `((α, m), b) ↦ ((e(α), m), b)` inside `(J × ω) × 2`.
    let q := ZFSet.sep (fun w => ∃ α ∈ I, ∃ β ∈ J, ZFSet.pair α β ∈ e ∧
        ∃ m ∈ ZFSet.omega.{u}, ∃ b ∈ zfNat.{u} 2,
          w = ZFSet.pair (ZFSet.pair β m) b ∧ ZFSet.pair (ZFSet.pair α m) b ∈ p)
      (ZFSet.prod (ZFSet.prod J ZFSet.omega.{u}) (zfNat.{u} 2))
    have hqM : q ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ∃ β ∈ ρ 2, ZFSet.pair α β ∈ ρ 3 ∧ ∃ m ∈ ρ 4, ∃ b ∈ ρ 5,
            ρ 0 = ZFSet.pair (ZFSet.pair β m) b ∧ ZFSet.pair (ZFSet.pair α m) b ∈ ρ 6) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.pair_mem 1 0 5).and
          (PureDelta0.bex 6 (PureDelta0.bex 8 ((hPP 2 1 0 4).and (hPM 3 1 0 10))))))
      have hD1 := hRaw.toDefinable1 (M := M) [I, J, e, ZFSet.omega, zfNat.{u} 2, p]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem (TransitiveModel.prod_mem hJM hW) h2M)
    have hqFn : IsFunction q := by
      refine ⟨fun w hw => by
          obtain ⟨_, _, _, β, _, _, m, _, b, _, rfl, _⟩ := ZFSet.mem_sep.mp hw
          exact ⟨ZFSet.pair β m, b, rfl⟩, fun x b₁ b₂ hb1 hb2 => ?_⟩
      obtain ⟨_, α₁, hα₁, β₁, hβ₁, he1, m₁, _, _, _, hpeq1, hp1⟩ := ZFSet.mem_sep.mp hb1
      obtain ⟨_, α₂, hα₂, β₂, hβ₂, he2, m₂, _, _, _, hpeq2, hp2⟩ := ZFSet.mem_sep.mp hb2
      obtain ⟨hx1, rfl⟩ := ZFSet.pair_inj.mp hpeq1
      obtain ⟨hx2, rfl⟩ := ZFSet.pair_inj.mp hpeq2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hx1.symm.trans hx2)
      have hαEq : α₁ = α₂ := heInj.2 α₁ hα₁ α₂ hα₂ β₁ hβ₁ he1 he2
      exact hpFn.2 (ZFSet.pair α₁ m₁) b₁ b₂ hp1 (hαEq ▸ hp2)
    have hqFin : IsFiniteIn M (dom q) := by
      obtain ⟨k, g, hgM, hgInj, hgSurj⟩ := hpFin
      -- Compose `g : k ↔ dom p` with `(α, m) ↦ (e(α), m)` to get a bijection `k ↔ dom q`.
      let g' := ZFSet.sep (fun pr => ∃ i ∈ zfNat.{u} k, ∃ u ∈ dom q, pr = ZFSet.pair i u ∧
          ∃ α ∈ I, ∃ β ∈ J, ZFSet.pair α β ∈ e ∧ ∃ m ∈ ZFSet.omega.{u},
            ZFSet.pair i (ZFSet.pair α m) ∈ g ∧ u = ZFSet.pair β m)
        (ZFSet.prod (zfNat.{u} k) (dom q))
      have hg'M : g' ∈ M := by
        have hP2 (a b c : ℕ) (s : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ s) :=
          (PureDelta0.bex s (PureDelta0.bex_pair 0 ((PureDelta0.eq 1 (a + 3)).and
            (PureDelta0.isPair (b + 3) (c + 3) 0)))).of_iff fun ρ =>
              ⟨fun ⟨z, hz, x, y, hxy, hx, hy⟩ => by
                simp only [envCons_zero, envCons_succ] at hxy hx hy
                rw [hxy, hx, hy] at hz; exact hz,
               fun h => ⟨ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)), h,
                 ρ a, ZFSet.pair (ρ b) (ρ c), rfl, rfl, rfl⟩⟩
        have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
            ∃ i ∈ ρ 1, ∃ u ∈ ρ 2, ρ 0 = ZFSet.pair i u ∧ ∃ α ∈ ρ 3, ∃ β ∈ ρ 4,
              ZFSet.pair α β ∈ ρ 5 ∧ ∃ m ∈ ρ 6, ZFSet.pair i (ZFSet.pair α m) ∈ ρ 7 ∧
              u = ZFSet.pair β m) :=
          PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
            (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.pair_mem 1 0 9).and
              (PureDelta0.bex 10 ((hP2 4 2 0 12).and (PureDelta0.isPair 1 0 3))))))))
        have hD1 := hRaw.toDefinable1 (M := M) [zfNat.{u} k, dom q, I, J, e, ZFSet.omega, g]
          (fun z hz => by
            simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
            · exact TransitiveModel.trans hW (zfNat_mem_omega k)
            · exact dom_mem hqM
            · exact hIM
            · exact hJM
            · exact heM
            · exact hW
            · exact hgM)
        exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
          simp only [envCons_zero, envCons_succ, envOfList,
            List.getD_cons_zero, List.getD_cons_succ])
          (TransitiveModel.prod_mem (TransitiveModel.trans hW (zfNat_mem_omega k)) (dom_mem hqM))
      have hg'Func : ZFSet.IsFunc (zfNat.{u} k) (dom q) g' := by
        refine ⟨ZFSet.sep_subset, fun i hi => ?_⟩
        obtain ⟨x, hix, _⟩ := hgInj.1.2 i hi
        have hxD : x ∈ dom p := (ZFSet.pair_mem_prod.mp (hgInj.1.1 hix)).2
        obtain ⟨b, hxb⟩ := mem_dom.mp hxD
        obtain ⟨α, hαI, m, hmW, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hpSub hxb)).1
        have hb2 := (ZFSet.pair_mem_prod.mp (hpSub hxb)).2
        obtain ⟨β, hαβ, _⟩ := heInj.1.2 α hαI
        have hβJ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hαβ)).2
        have huq : ZFSet.pair β m ∈ dom q := mem_dom.mpr ⟨b, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβJ, hmW⟩, hb2⟩,
           α, hαI, β, hβJ, hαβ, m, hmW, b, hb2, rfl, hxb⟩⟩
        refine ⟨ZFSet.pair β m, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, huq⟩,
          i, hi, ZFSet.pair β m, huq, rfl, α, hαI, β, hβJ, hαβ, m, hmW, hix, rfl⟩, fun u' hu' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', α', _, β', _, hαβ', m', _, hix', rfl⟩ := ZFSet.mem_sep.mp hu'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hgInj.1).2 i _ _ hix' hix)
        rw [(isFunction_of_isFunc heInj.1).2 α' β' β hαβ' hαβ]
      refine ⟨k, g', hg'M, ⟨hg'Func, fun i₁ hi₁ i₂ hi₂ u _ h1 h2 => ?_⟩,
        ⟨hg'Func, fun u hu => ?_⟩⟩
      · obtain ⟨_, _, _, _, _, hp1, α₁, hα₁, β₁, hβ₁, he1, m₁, _, hg1, hu1⟩ := ZFSet.mem_sep.mp h1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
        obtain ⟨_, _, _, _, _, hp2, α₂, hα₂, β₂, hβ₂, he2, m₂, _, hg2, hu2⟩ := ZFSet.mem_sep.mp h2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hu1.symm.trans hu2)
        have hαEq := heInj.2 α₁ hα₁ α₂ hα₂ β₁ hβ₁ he1 he2
        exact hgInj.2 i₁ hi₁ i₂ hi₂ (ZFSet.pair α₁ m₁)
          (ZFSet.pair_mem_prod.mp (hgInj.1.1 hg1)).2 hg1 (hαEq ▸ hg2)
      · obtain ⟨b, hub⟩ := mem_dom.mp hu
        obtain ⟨_, α, hαI, β, hβJ, hαβ, m, hmW, _, _, hpeq, hpm⟩ := ZFSet.mem_sep.mp hub
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpeq
        obtain ⟨i, hi, hig⟩ := hgSurj.2 (ZFSet.pair α m) (mem_dom.mpr ⟨b, hpm⟩)
        exact ⟨i, hi, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, hu⟩,
          i, hi, ZFSet.pair β m, hu, rfl, α, hαI, β, hβJ, hαβ, m, hmW, hig, rfl⟩⟩
    have hqP : q ∈ posJ.P := (mem_cohenPoset_P hJM).mpr ⟨hqM, ZFSet.sep_subset, hqFn, hqFin⟩
    refine ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hqP⟩, p, hp, q, hqP, rfl,
      fun z hz => by
        obtain ⟨u, hu, b, hb2, rfl⟩ := ZFSet.mem_prod.mp (hpSub hz)
        obtain ⟨α, hαI, m, hmW, rfl⟩ := ZFSet.mem_prod.mp hu
        obtain ⟨β, hαβ, _⟩ := heInj.1.2 α hαI
        have hβJ := (ZFSet.pair_mem_prod.mp (heInj.1.1 hαβ)).2
        exact ⟨α, hαI, m, hmW, b, hb2, rfl, β, hβJ, hαβ, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hβJ, hmW⟩, hb2⟩,
           α, hαI, β, hβJ, hαβ, m, hmW, b, hb2, rfl, hz⟩⟩,
      fun w hw => (ZFSet.mem_sep.mp hw).2⟩, fun q' hq' => ?_⟩
    obtain ⟨_, _, _, _, hq'P, hp', h1, h2⟩ := ZFSet.mem_sep.mp hq'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
    ext w; rw [ZFSet.mem_sep]; constructor
    · intro hw; exact ⟨((mem_cohenPoset_P hJM).mp hq'P).2.1 hw, h2 w hw⟩
    · rintro ⟨_, α, _, β, _, hαβ, m, _, b, _, rfl, hpz⟩
      obtain ⟨α', _, m', _, b', _, hpeq, β', _, hα'β', hq'm⟩ := h1 _ hpz
      obtain ⟨h1', rfl⟩ := ZFSet.pair_inj.mp hpeq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1'
      rw [(isFunction_of_isFunc heInj.1).2 α β β' hαβ hα'β']; exact hq'm
  · obtain ⟨_, _, _, _, _, hp1, h1a, h1b⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
    obtain ⟨_, _, _, _, _, hp2, h2a, h2b⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    ext z; constructor
    · intro hz
      obtain ⟨α, hα, m, _, b, _, rfl, β, hβ, hαβ, hq⟩ := h1a z hz
      obtain ⟨α', hα', β', _, hα'β', m', _, b', _, hpeq, hp2z⟩ := h2b _ hq
      obtain ⟨h1', rfl⟩ := ZFSet.pair_inj.mp hpeq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1'
      exact (heInj.2 α hα α' hα' β hβ hαβ hα'β') ▸ hp2z
    · intro hz
      obtain ⟨α, hα, m, _, b, _, rfl, β, hβ, hαβ, hq⟩ := h2a z hz
      obtain ⟨α', hα', β', _, hα'β', m', _, b', _, hpeq, hp1z⟩ := h1b _ hq
      obtain ⟨h1', rfl⟩ := ZFSet.pair_inj.mp hpeq
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1'
      exact (heInj.2 α hα α' hα' β hβ hαβ hα'β') ▸ hp1z

end TopologyByExample.Forcing
