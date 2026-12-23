/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureFinal.Eliminate
public import TopologyByExample.Forcing.CoherentTree.Truth

/-!
# Invariance of `TreePoset.fins` under external `CaptureHull.Bridge` maps

If `θ` is large enough that `H(θ)^V` contains `P(binPairs V)`, `P(binPairs V × ω)`,
`nodes V`, and `fins V`, then `binPairs V`, `trees V`, `nodes V`, and `fins V`
are uniquely definable inside `H(θ)^V` from `[ω₁^V, ω, 2]` alone. Consequently any
`CaptureHull.Bridge V V θ K` puts all four sets in `K` and fixes them pointwise.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

open TransitiveModel CaptureHull TreePoset ZFFormula

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K : ZFSet.{u}}

/-- Any set in `K` uniquely defined in `H(θ)` from parameters fixed by `b` is fixed by `b`. -/
theorem bridge_fix_of_unique (b : Bridge V V θ K) {ψ : ZFFormula}
    {X : ZFSet.{u}} {ps : List ZFSet.{u}}
    (hXK : X ∈ K) (hpsK : ∀ p ∈ ps, p ∈ K)
    (hfix : ∀ p ∈ ps, b.map p = p)
    (hdef : ∀ Y ∈ space V θ, Realize (space V θ) ψ (envCons Y (envOfList ps)) ↔ Y = X) :
    b.map X = X := by
  have h1 := (b.transfer ψ (envCons X (envOfList ps))
    (fun i ↦ by cases i <;> [exact hXK; exact b.source.listed hpsK _])).mp
    ((hdef X (b.source.member hXK)).mpr rfl)
  have hcomp : b.map ∘ envCons X (envOfList ps) = envCons (b.map X) (envOfList ps) := by
    funext i; cases i with
    | zero => rfl
    | succ k =>
      change b.map (envOfList ps k) = envOfList ps k
      unfold envOfList
      by_cases hk : k < ps.length
      · simp [List.getD, hk, hfix _ (List.getElem_mem hk)]
      · simp [List.getD, List.getElem?_eq_none (Nat.le_of_not_gt hk), b.empty]
  rw [hcomp] at h1
  exact (hdef (b.map X) (b.image hXK)).mp h1

/-- Any `X ∈ H(θ)` uniquely defined in `H(θ)` from parameters in `K` belongs to `K`. -/
theorem pane_mem_of_unique (h₀ : Pane V θ K) {ψ : ZFFormula}
    {X : ZFSet.{u}} {ps : List ZFSet.{u}}
    (hXH : X ∈ space V θ) (hpsK : ∀ p ∈ ps, p ∈ K)
    (hdef : ∀ Y ∈ space V θ, Realize (space V θ) ψ (envCons Y (envOfList ps)) ↔ Y = X) :
    X ∈ K := by
  obtain ⟨Y, hYK, hYR⟩ := elemSubmodel_witness h₀.elem (h₀.listed hpsK)
    (φ := ψ) ⟨X, hXH, (hdef X hXH).mpr rfl⟩
  exact (hdef Y (h₀.member hYK)).mp hYR ▸ hYK

/-- `b.map` fixes a set defined by comprehension over a fixed set `D ∈ K` using fixed parameters. -/
private theorem bridge_fix_sep_domain (b : Bridge V V θ K)
    {ψ : ZFFormula} {D X : ZFSet.{u}} {ps : List ZFSet.{u}}
    (_hDH : D ∈ space V θ) (hDK : D ∈ K) (hmapD : b.map D = D)
    (hXH : X ∈ space V θ) (hpsK : ∀ p ∈ ps, p ∈ K)
    (hfix : ∀ p ∈ ps, b.map p = p)
    (hmem : ∀ x ∈ space V θ,
      x ∈ X ↔ x ∈ D ∧ Realize (space V θ) ψ (envCons x (envOfList ps)))
    (hsub : X ⊆ D) :
    X ∈ K ∧ b.map X = X := by
  have hps' : ∀ p ∈ D :: ps, p ∈ K := fun p hp ↦
    (List.mem_cons.mp hp).elim (fun h ↦ h ▸ hDK) (hpsK p)
  have hfix' : ∀ p ∈ D :: ps, b.map p = p := fun p hp ↦
    (List.mem_cons.mp hp).elim (fun h ↦ h ▸ hmapD) (hfix p)
  let φ : ZFFormula :=
    ZFFormula.not (.ex (.not ((ZFFormula.mem 0 1).iff
      ((ZFFormula.mem 0 2).and (ψ.reindex (fun | 0 => 0 | k + 1 => k + 3))))))
  have hdef : ∀ Y ∈ space V θ,
      Realize (space V θ) φ (envCons Y (envOfList (D :: ps))) ↔ Y = X := fun Y hYH ↦ by
    have hiff_eq : Realize (space V θ) φ (envCons Y (envOfList (D :: ps))) ↔
        ∀ x ∈ space V θ,
          (x ∈ Y ↔ x ∈ D ∧ Realize (space V θ) ψ (envCons x (envOfList ps))) := by
      simp only [φ, realize_not, realize_ex, realize_iff, realize_and, realize_mem,
        realize_reindex, envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
      constructor
      · intro hn x hx
        by_contra hc
        exact hn ⟨x, hx, by
          convert hc using 2
          exact and_congr_right fun _ ↦ realize_congr fun i _ ↦ by cases i <;> rfl⟩
      · rintro h ⟨x, hx, hn⟩
        apply hn
        convert h x hx using 2
        exact realize_congr fun i _ ↦ by cases i <;> rfl
    rw [hiff_eq]
    constructor
    · intro h
      ext x
      by_cases hx : x ∈ space V θ
      · rw [h x hx, hmem x hx]
      · exact ⟨fun h' ↦ (hx (b.source.down hYH h')).elim,
          fun h' ↦ (hx (b.source.down hXH h')).elim⟩
    · rintro rfl x hx
      exact hmem x hx
  have hXK : X ∈ K := pane_mem_of_unique b.source hXH hps' hdef
  exact ⟨hXK, bridge_fix_of_unique b hXK hps' hfix' hdef⟩

/-- A `PureFormula` characterizing `IsBinarySouslinTreeIn U T` inside `H(θ)^U` when
`ω₁, ω, 2, P(binPairs U), P(binPairs U × ω)` lie in `H(θ)^U`. -/
private theorem pure_isBinarySouslinTree :
    ∃ φ : ZFFormula,
      ∀ {U : Set ZFSet.{u}} [TransitiveModel U] {θ' : ZFSet.{u}}
        (_hsz : Size U θ')
        (_h1H : aleph1In U ∈ space U θ')
        (_hωH : ZFSet.omega.{u} ∈ space U θ')
        (_h2H : zfNat.{u} 2 ∈ space U θ')
        (_hPT : powersetIn U (binPairs U) ∈ space U θ')
        (_hPf : powersetIn U (ZFSet.prod (binPairs U) ZFSet.omega) ∈ space U θ')
        {T : ZFSet.{u}} (_hTH : T ∈ space U θ') (_hTbp : T ⊆ binPairs U),
        Realize (space U θ') φ
          (envCons T (envOfList [aleph1In U, ZFSet.omega, zfNat.{u} 2])) ↔
          IsBinarySouslinTreeIn U T := by
  let pd1 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ t ∈ ρ 0, ∃ α ∈ ρ 1, ZFSet.IsFunc α (ρ 3) t :=
    (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.isFunc 0 5 1))).of_iff fun _ ↦ by
      simp only [envCons_zero, envCons_succ]
  let pd2 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ t ∈ ρ 0, t = t :=
    PureDelta0.bex 0 (PureDelta0.eq 0 0)
  let pd3 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ t ∈ ρ 0, ∀ β ∈ dom t,
        ∃ s ∈ ρ 0,
          (∀ q ∈ s, q ∈ t ∧ ∃ γ ∈ β, ∃ c ∈ ρ 3, q = ZFSet.pair γ c) ∧
          (∀ q ∈ t, (∃ γ ∈ β, ∃ c ∈ ρ 3, q = ZFSet.pair γ c) → q ∈ s) :=
    (PureDelta0.ball 0 (PureDelta0.ball 0 ((PureDelta0.bex_pair 0
      (PureDelta0.bex 4
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 5).and
          (PureDelta0.bex 3 (PureDelta0.bex 10 (PureDelta0.isPair 1 0 2))))).and
        (PureDelta0.ball 4 ((PureDelta0.bex 3 (PureDelta0.bex 10
          (PureDelta0.isPair 1 0 2))).imp (PureDelta0.mem 0 1))))).not).not))).of_iff fun ρ ↦ by
      simp only [envCons_zero, envCons_succ]
      refine forall₂_congr fun t _ ↦ ⟨fun h β hβ ↦ ?_, fun h p hp ↦ ?_⟩
      · obtain ⟨y, hy⟩ := mem_dom.mp hβ
        by_contra hno
        exact h (ZFSet.pair β y) hy ⟨β, y, rfl, by
          rintro ⟨s, hs, hs1, hs2⟩; exact hno ⟨s, hs, hs1, hs2⟩⟩
      · rintro ⟨β, y, rfl, hno⟩
        exact hno (h β (mem_dom.mpr ⟨y, hp⟩))
  let pd4 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ t ∈ ρ 0, ∀ c ∈ ρ 3,
        ∃ s ∈ ρ 0,
          (∀ q ∈ s, (∃ a b, q = ZFSet.pair a b ∧ a = dom t ∧ b = c) ∨ q ∈ t) ∧
          (∀ q ∈ t, q ∈ s) ∧
          (∃ q ∈ s, ∃ a b, q = ZFSet.pair a b ∧ a = dom t ∧ b = c) :=
    (PureDelta0.ball 0 (PureDelta0.ball 4 (PureDelta0.bex 2
      ((PureDelta0.ball 0
        ((PureDelta0.bex_pair 0 ((pureDelta0_dom_eq 5 1).and (PureDelta0.eq 0 4))).or
          (PureDelta0.mem 0 3))).and
      ((PureDelta0.ball 2 (PureDelta0.mem 0 1)).and
      (PureDelta0.bex 0
        (PureDelta0.bex_pair 0 ((pureDelta0_dom_eq 5 1).and (PureDelta0.eq 0 4))))))))).of_iff
      fun _ ↦ by
        simp only [envCons_zero, envCons_succ]
        refine forall₂_congr fun t _ ↦ forall₂_congr fun c _ ↦ exists_congr fun s ↦
          and_congr_right fun _ ↦ and_congr ?_ (and_congr_right fun _ ↦ ?_)
        · refine forall₂_congr fun q _ ↦ or_congr_left ?_
          exact exists_congr fun a ↦ exists_congr fun b ↦
            and_congr_right fun _ ↦ and_congr_left fun _ ↦ eq_comm
        · refine exists_congr fun q ↦ and_congr_right fun _ ↦
            exists_congr fun a ↦ exists_congr fun b ↦
            and_congr_right fun _ ↦ and_congr_left fun _ ↦ eq_comm
  let pd5 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
      ∀ t ∈ ρ 0, ∀ β ∈ ρ 1, (∀ p ∈ t, ∃ x, ∃ y, p = ZFSet.pair x y ∧ x ∈ β) →
        ∃ s ∈ ρ 0, dom s = β ∧ t ⊆ s :=
    (PureDelta0.ball 0 (PureDelta0.ball 2
      ((PureDelta0.ball 1 (PureDelta0.bex_pair 0 (PureDelta0.mem 1 3))).imp
        (PureDelta0.bex 2 ((pureDelta0_dom_eq 0 1).and (PureDelta0.subset 2 0)))))).of_iff
      fun _ ↦ by simp only [envCons_zero, envCons_succ]
  let pf6 : PureFormula fun U ρ ↦
      ∀ A ∈ U, A ⊆ ρ 0 → (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ s ⊆ t) →
        ∃ f ∈ U, IsInjection A (ρ 2) f :=
    PureFormula.all ((PureDelta0.subset 0 1).toPureFormula.imp
      ((PureDelta0.ball 0 (PureDelta0.ball 1
        ((PureDelta0.eq 1 0).not.imp (PureDelta0.subset 1 0).not))).toPureFormula.imp
        (PureFormula.ex (pureDelta0_isInjection 1 4 0).toPureFormula)))
  let pf := ((pd1.toPureFormula.and pd2.toPureFormula).and
    ((pd3.toPureFormula.and pd4.toPureFormula).and (pd5.toPureFormula.and pf6)))
  obtain ⟨φ, hφ⟩ := pf
  refine ⟨φ, fun {U} _ {θ'} hsz h1H hωH h2H hPT hPf {T} hTH hTbp ↦ ?_⟩
  have hρH : ∀ i, envCons T (envOfList [aleph1In U, ZFSet.omega, zfNat.{u} 2]) i ∈
      space U θ' := fun i ↦ by
    cases i with
    | zero => exact hTH
    | succ k =>
      rcases k with _ | _ | _ | k
      · exact h1H
      · exact hωH
      · exact h2H
      · exact empty_mem_heredCardLtIn hsz.mem hsz.regular.1 hsz.omega
  rw [hφ (space U θ') (fun _ _ ha hb ↦ hsz.down ha hb) _ hρH]
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
    IsBinarySouslinTreeIn]
  constructor
  · rintro ⟨⟨h1, ⟨t₀, ht₀, -⟩⟩, ⟨h3, h4⟩, h5, h6⟩
    refine ⟨h1, fun he ↦ ZFSet.notMem_empty t₀ (he ▸ ht₀), ?_, ?_, ?_, ?_⟩
    · intro t ht β hβ
      obtain ⟨s, hs, hs1, hs2⟩ := h3 t ht β hβ
      have heq : s = ZFSet.sep (fun p ↦ ∃ γ ∈ β, ∃ c ∈ zfNat.{u} 2, p = ZFSet.pair γ c) t := by
        ext q; rw [ZFSet.mem_sep]
        exact ⟨hs1 q, fun ⟨hqt, hq⟩ ↦ hs2 q hqt hq⟩
      exact heq ▸ hs
    · intro t ht c hc
      obtain ⟨s, hs, hs1, hs2, q, hqs, a, b, rfl, h1a, h2b⟩ := h4 t ht c hc
      subst h1a; subst h2b
      have heq : s = insert (ZFSet.pair (dom t) b) t := by
        ext w; rw [ZFSet.mem_insert_iff]
        constructor
        · intro hw
          rcases hs1 w hw with ⟨a', b', rfl, rfl, rfl⟩ | hwt
          · exact .inl rfl
          · exact .inr hwt
        · rintro (rfl | hwt)
          · exact hqs
          · exact hs2 w hwt
      exact heq ▸ hs
    · intro t ht β hβ hsub
      exact h5 t ht β hβ fun p hp ↦ by
        obtain ⟨α, -, hfn⟩ := h1 t ht
        obtain ⟨x, -, y, -, rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hp)
        exact ⟨x, y, rfl, hsub (mem_dom.mpr ⟨y, hp⟩)⟩
    · intro A hAU hAT hanti
      have hAH : A ∈ space U θ' := hsz.down hPT ((mem_powersetIn binPairs_mem).mpr
        ⟨hAU, fun x hx ↦ hTbp (hAT hx)⟩)
      obtain ⟨f, hfH, hfinj⟩ := h6 A hAH hAT hanti
      exact ⟨f, hsz.sub hfH, hfinj⟩
  · rintro ⟨h1, hne, h3, h4, h5, h6⟩
    obtain ⟨t₀, ht₀⟩ := (ZFSet.eq_empty_or_nonempty T).resolve_left hne
    refine ⟨⟨h1, t₀, ht₀, trivial⟩, ⟨?_, ?_⟩, ?_, ?_⟩
    · intro t ht β hβ
      exact ⟨_, h3 t ht β hβ,
        fun q hq ↦ ZFSet.mem_sep.mp hq,
        fun q hqt hq ↦ ZFSet.mem_sep.mpr ⟨hqt, hq⟩⟩
    · intro t ht c hc
      exact ⟨_, h4 t ht c hc,
        fun q hq ↦ (ZFSet.mem_insert_iff.mp hq).elim
          (fun h ↦ .inl ⟨dom t, c, h, rfl, rfl⟩) .inr,
        fun q hq ↦ ZFSet.mem_insert_of_mem _ hq,
        ZFSet.pair (dom t) c, ZFSet.mem_insert _ _, dom t, c, rfl, rfl, rfl⟩
    · intro t ht β hβ hsub
      exact h5 t ht β hβ fun γ hγ ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hγ
        obtain ⟨x, y', he, hx⟩ := hsub _ hy
        exact (ZFSet.pair_inj.mp he).1 ▸ hx
    · intro A hAH hAT hanti
      obtain ⟨f, hfU, hfinj⟩ := h6 A (hsz.sub hAH) hAT hanti
      have hfH : f ∈ space U θ' :=
        hsz.down hPf ((mem_powersetIn (prod_mem binPairs_mem omega_mem)).mpr
          ⟨hfU, fun p hp ↦ by
            obtain ⟨a, ha, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hfinj.1.1 hp)
            exact ZFSet.pair_mem_prod.mpr ⟨hTbp (hAT ha), hn⟩⟩)
      exact ⟨f, hfH, hfinj⟩

/-- Any `CaptureHull.Bridge V V θ K` fixes `nodes V` when `H(θ)^V` contains the needed sets. -/
private theorem bridge_fixes_nodes (b : Bridge V V θ K)
    (hPT_H : powersetIn V (binPairs V) ∈ space V θ)
    (hPf_H : powersetIn V (ZFSet.prod (binPairs V) ZFSet.omega) ∈ space V θ)
    (hnodes_H : nodes V ∈ space V θ) :
    nodes V ∈ K ∧ b.map (nodes V) = nodes V := by
  have h1K : aleph1In V ∈ K := b.source.first
  have hωK : ZFSet.omega.{u} ∈ K := b.source.all omega_mem_aleph1In
  have h2K : zfNat.{u} 2 ∈ K :=
    b.source.all (isOrdinal_aleph1In.mem_trans (zfNat_mem_omega 2) omega_mem_aleph1In)
  have hbp_H : binPairs V ∈ space V θ :=
    b.source.down hPT_H ((mem_powersetIn binPairs_mem).mpr ⟨binPairs_mem, subset_rfl⟩)
  -- 1. `binPairs V`
  obtain ⟨ψbp, hψbp⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
    (PureDelta0.ball 0 (PureDelta0.bex 3 (PureDelta0.bex 5
      (PureDelta0.isPair 1 0 2)))).toPureFormula)
  have hbp_def : ∀ Y ∈ space V θ,
      Realize (space V θ) ψbp (envCons Y (envOfList [aleph1In V, zfNat.{u} 2])) ↔
        Y = binPairs V := fun Y hYH ↦ by
    rw [hψbp _ (fun _ _ ha hb ↦ b.source.down ha hb) _ (fun i ↦ by
      cases i with
      | zero => exact hYH
      | succ k => exact b.source.member (b.source.listed (by simp [h1K, h2K]) k))]
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    constructor
    · intro hiff; ext x; rw [binPairs, mem_powersetIn (prod_mem aleph1In_mem (zfNat_mem 2))]
      constructor
      · intro hx
        refine ⟨b.source.sub (b.source.down hYH hx), fun z hz ↦ ?_⟩
        obtain ⟨α, hα, c, hc, he⟩ := (hiff x (b.source.down hYH hx)).mp hx z hz
        exact he ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hc⟩
      · rintro ⟨hxV, hxs⟩
        have hxH : x ∈ space V θ := b.source.down hbp_H
          ((mem_powersetIn (prod_mem aleph1In_mem (zfNat_mem 2))).mpr ⟨hxV, hxs⟩)
        exact (hiff x hxH).mpr fun z hz ↦ by
          obtain ⟨α, hα, c, hc, rfl⟩ := ZFSet.mem_prod.mp (hxs hz)
          exact ⟨α, hα, c, hc, rfl⟩
    · rintro rfl x hxH
      rw [binPairs, mem_powersetIn (prod_mem aleph1In_mem (zfNat_mem 2))]
      refine ⟨fun h z hz ↦ ?_, fun hxs ↦ ⟨b.source.sub hxH, fun z hz ↦ ?_⟩⟩
      · obtain ⟨α, hα, c, hc, rfl⟩ := ZFSet.mem_prod.mp (h.2 hz)
        exact ⟨α, hα, c, hc, rfl⟩
      · obtain ⟨α, hα, c, hc, he⟩ := hxs z hz
        exact he ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hc⟩
  have hbpK : binPairs V ∈ K := pane_mem_of_unique b.source hbp_H (by simp [h1K, h2K]) hbp_def
  have hmap_bp : b.map (binPairs V) = binPairs V :=
    bridge_fix_of_unique b hbpK (by simp [h1K, h2K])
      (fun p hp ↦ by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
        rcases hp with rfl | rfl
        · exact b.first_fix
        · exact b.fixed (isOrdinal_aleph1In.mem_trans (zfNat_mem_omega 2) omega_mem_aleph1In))
      hbp_def
  -- 2. `powersetIn V (binPairs V)`
  obtain ⟨ψpt, hψpt⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
    (PureDelta0.subset 0 2).toPureFormula)
  have hpt_def : ∀ Y ∈ space V θ,
      Realize (space V θ) ψpt (envCons Y (envOfList [binPairs V])) ↔
        Y = powersetIn V (binPairs V) := fun Y hYH ↦ by
    rw [hψpt _ (fun _ _ ha hb ↦ b.source.down ha hb) _ (fun i ↦ by
      cases i with
      | zero => exact hYH
      | succ k => exact b.source.member (b.source.listed (by simp [hbpK]) k))]
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    constructor
    · intro hiff; ext T; rw [mem_powersetIn binPairs_mem]
      exact ⟨fun hT ↦ ⟨b.source.sub (b.source.down hYH hT),
          (hiff T (b.source.down hYH hT)).mp hT⟩,
        fun ⟨hTV, hTs⟩ ↦ (hiff T (b.source.down hPT_H
          ((mem_powersetIn binPairs_mem).mpr ⟨hTV, hTs⟩))).mpr hTs⟩
    · rintro rfl T hTH
      rw [mem_powersetIn binPairs_mem]
      exact ⟨And.right, fun hTs ↦ ⟨b.source.sub hTH, hTs⟩⟩
  have hptK : powersetIn V (binPairs V) ∈ K :=
    pane_mem_of_unique b.source hPT_H (by simp [hbpK]) hpt_def
  have hmap_pt : b.map (powersetIn V (binPairs V)) = powersetIn V (binPairs V) :=
    bridge_fix_of_unique b hptK (by simp [hbpK]) (by simp [hmap_bp]) hpt_def
  -- 3. `trees V`
  obtain ⟨φT, hφT⟩ := pure_isBinarySouslinTree.{u}
  have htrees_H : trees V ∈ space V θ :=
    b.source.subset trees_mem hPT_H ZFSet.sep_subset
  obtain ⟨htreesK, hmap_trees⟩ := bridge_fix_sep_domain b hPT_H hptK hmap_pt htrees_H
    (ps := [aleph1In V, ZFSet.omega, zfNat.{u} 2])
    (by simp [h1K, hωK, h2K])
    (fun p hp ↦ by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
      rcases hp with rfl | rfl | rfl
      · exact b.first_fix
      · exact b.fixed omega_mem_aleph1In
      · exact b.fixed (isOrdinal_aleph1In.mem_trans (zfNat_mem_omega 2) omega_mem_aleph1In))
    (fun T hTH ↦ by
      rw [trees, ZFSet.mem_sep]
      exact and_congr_right fun hTpt ↦
        (hφT b.source.toSize (b.source.member h1K) (b.source.member hωK) (b.source.member h2K)
          hPT_H hPf_H hTH ((mem_powersetIn binPairs_mem).mp hTpt).2).symm)
    ZFSet.sep_subset
  -- 4. `nodes V`
  obtain ⟨ψn, hψn⟩ := PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
    (PureDelta0.bex 2 (PureDelta0.bex 4
      ((PureDelta0.isPair 1 0 2).and (PureDelta0.mem 0 1)))).toPureFormula)
  have hnodes_def : ∀ Y ∈ space V θ,
      Realize (space V θ) ψn (envCons Y (envOfList [trees V, binPairs V])) ↔
        Y = nodes V := fun Y hYH ↦ by
    rw [hψn _ (fun _ _ ha hb ↦ b.source.down ha hb) _ (fun i ↦ by
      cases i with
      | zero => exact hYH
      | succ k => exact b.source.member (b.source.listed (by simp [htreesK, hbpK]) k))]
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    constructor
    · intro hiff; ext c; rw [mem_nodes]
      constructor
      · intro hc
        obtain ⟨T, hT, x, hx, he, hxT⟩ := (hiff c (b.source.down hYH hc)).mp hc
        exact ⟨T, hT, x, hxT, he⟩
      · rintro ⟨T, hT, x, hxT, rfl⟩
        have hcH : ZFSet.pair T x ∈ space V θ :=
          b.source.down hnodes_H (mem_nodes.mpr ⟨T, hT, x, hxT, rfl⟩)
        have hxBP : x ∈ binPairs V :=
          ((mem_powersetIn binPairs_mem).mp (ZFSet.mem_sep.mp hT).1).2 hxT
        exact (hiff _ hcH).mpr ⟨T, hT, x, hxBP, rfl, hxT⟩
    · rintro rfl c hcH
      rw [mem_nodes]
      constructor
      · rintro ⟨T, hT, x, hxT, he⟩
        have hxBP : x ∈ binPairs V :=
          ((mem_powersetIn binPairs_mem).mp (ZFSet.mem_sep.mp hT).1).2 hxT
        exact ⟨T, hT, x, hxBP, he, hxT⟩
      · rintro ⟨T, hT, x, -, he, hxT⟩
        exact ⟨T, hT, x, hxT, he⟩
  have hnodesK : nodes V ∈ K :=
    pane_mem_of_unique b.source hnodes_H (by simp [htreesK, hbpK]) hnodes_def
  exact ⟨hnodesK, bridge_fix_of_unique b hnodesK (by simp [htreesK, hbpK])
    (by simp [hmap_trees, hmap_bp]) hnodes_def⟩

/-- Any `CaptureHull.Bridge V V θ K` fixes `binPairs V`, `trees V`, `nodes V`, and `fins V`
when `H(θ)^V` contains `P(binPairs V)`, `P(binPairs V × ω)`, `nodes V`, and `fins V`. -/
theorem bridge_fixes_fins (b : Bridge V V θ K)
    (hPT_H : powersetIn V (binPairs V) ∈ space V θ)
    (hPf_H : powersetIn V (ZFSet.prod (binPairs V) ZFSet.omega) ∈ space V θ)
    (hnodes_H : nodes V ∈ space V θ)
    (hfin_H : fins V ∈ space V θ) :
    fins V ∈ K ∧ b.map (fins V) = fins V := by
  have hωK : ZFSet.omega.{u} ∈ K := b.source.all omega_mem_aleph1In
  obtain ⟨hnodesK, hmap_nodes⟩ := bridge_fixes_nodes b hPT_H hPf_H hnodes_H
  -- 5. `fins V = b3FinSubsetsIn V (nodes V)`
  have hfin_pd : PureFormula fun U ρ ↦
      ∀ s ∈ U, s ∈ ρ 0 ↔ s ⊆ ρ 1 ∧ ∃ n ∈ ρ 2, ∃ f ∈ U,
        ZFSet.IsFunc n s f ∧ (∀ x ∈ s, ∃ m ∈ n, ZFSet.pair m x ∈ f) ∧
        (∀ m₁ ∈ n, ∀ m₂ ∈ n, ∀ y ∈ s,
          ZFSet.pair m₁ y ∈ f → ZFSet.pair m₂ y ∈ f → m₁ = m₂) :=
    PureFormula.all ((PureDelta0.mem 0 1).toPureFormula.iff
      ((PureDelta0.subset 0 2).toPureFormula.and
        (PureFormula.bex 3 (PureFormula.ex
          ((PureDelta0.isFunc 1 2 0).and
            ((PureDelta0.ball 2 (PureDelta0.bex 2 (PureDelta0.pair_mem 0 1 2))).and
              (PureDelta0.ball 1 (PureDelta0.ball 2 (PureDelta0.ball 4
                ((PureDelta0.pair_mem 2 0 3).imp
                  ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.eq 2 1)))))))).toPureFormula))))
  have hfin_bij {s : ZFSet.{u}} (hsH : s ∈ space V θ) :
      Set.Finite {x | x ∈ s} ↔
        ∃ n ∈ ZFSet.omega.{u}, ∃ f ∈ space V θ,
          ZFSet.IsFunc n s f ∧ (∀ x ∈ s, ∃ m ∈ n, ZFSet.pair m x ∈ f) ∧
          (∀ m₁ ∈ n, ∀ m₂ ∈ n, ∀ y ∈ s,
            ZFSet.pair m₁ y ∈ f → ZFSet.pair m₂ y ∈ f → m₁ = m₂) := by
    constructor
    · intro hfs
      classical
      let t := hfs.toFinset
      let l := t.toList
      let n := zfNat.{u} l.length
      let f := ZFSet.range (fun i : Fin l.length ↦ ZFSet.pair (zfNat i.val) l[i])
      have hf_in : ∀ (m : List ZFSet.{u}), (∀ p ∈ m, p ∈ space V θ) →
          (m.foldr insert (∅ : ZFSet.{u})) ∈ space V θ := fun m hm ↦ by
        induction m with
        | nil => exact empty_mem_heredCardLtIn b.source.mem b.source.regular.1 b.source.omega
        | cons a m ihm =>
          have h1 := hm a List.mem_cons_self
          have h2 := ihm fun p hp ↦ hm p (List.mem_cons_of_mem a hp)
          exact insert_mem_heredCardLtIn b.source.mem b.source.regular b.source.omega h1 h2
      have hfH : f ∈ space V θ := by
        have hfr : ∀ (m : List ZFSet.{u}) p, p ∈ m.foldr insert (∅ : ZFSet.{u}) ↔ p ∈ m :=
          fun m p ↦ by
            induction m with
            | nil => exact ⟨fun h ↦ (ZFSet.notMem_empty p h).elim, fun h ↦ nomatch h⟩
            | cons a m ihm =>
              change p ∈ insert a (m.foldr insert (∅ : ZFSet.{u})) ↔ p ∈ a :: m
              rw [ZFSet.mem_insert_iff, ihm, List.mem_cons]
        have hfeq : (List.ofFn fun i : Fin l.length ↦ ZFSet.pair (zfNat i.val) l[i]).foldr
            insert (∅ : ZFSet.{u}) = f := by
          ext p; rw [hfr, List.mem_ofFn, ZFSet.mem_range]
        rw [← hfeq]
        refine hf_in _ fun p hp ↦ ?_
        obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hp
        have hli : l[i] ∈ s := (Set.Finite.mem_toFinset hfs).mp
          (Finset.mem_toList.mp (List.getElem_mem i.isLt))
        exact pair_mem_heredCardLtIn b.source.mem b.source.regular b.source.omega
          (b.source.down (b.source.member hωK) (zfNat_mem_omega i.val))
          (b.source.down hsH hli)
      refine ⟨n, zfNat_mem_omega l.length, f, hfH,
        ⟨fun p hp ↦ by
            obtain ⟨i, rfl⟩ := ZFSet.mem_range.mp hp
            exact ZFSet.pair_mem_prod.mpr
              ⟨zfNat_mem_iff.mpr i.isLt,
                (Set.Finite.mem_toFinset hfs).mp
                  (Finset.mem_toList.mp (List.getElem_mem i.isLt))⟩,
          fun m hm ↦ by
            obtain ⟨i, rfl⟩ := mem_omega_iff.mp
              (isOrdinal_omega.isTransitive _ (zfNat_mem_omega l.length) hm)
            have hi : i < l.length := zfNat_mem_iff.mp hm
            refine ⟨l[i], ZFSet.mem_range.mpr ⟨⟨i, hi⟩, rfl⟩, fun y hy ↦ ?_⟩
            obtain ⟨j, hj⟩ := ZFSet.mem_range.mp hy
            obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp hj
            have hij : j = ⟨i, hi⟩ := Fin.ext (zfNat_injective he1)
            subst hij
            exact he2.symm⟩,
        fun x hx ↦ by
          have hxl : x ∈ l := Finset.mem_toList.mpr ((Set.Finite.mem_toFinset hfs).mpr hx)
          obtain ⟨i, hi, rfl⟩ := List.mem_iff_getElem.mp hxl
          exact ⟨zfNat i, zfNat_mem_iff.mpr hi,
            ZFSet.mem_range.mpr ⟨⟨i, hi⟩, rfl⟩⟩,
        fun m₁ _ m₂ _ y _ h₁ h₂ ↦ by
          obtain ⟨i, hi⟩ := ZFSet.mem_range.mp h₁
          obtain ⟨j, hj⟩ := ZFSet.mem_range.mp h₂
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hi
          obtain ⟨rfl, he⟩ := ZFSet.pair_inj.mp hj
          have hij : j = i := (List.nodup_iff_injective_getElem.mp (Finset.nodup_toList t)) he
          rw [hij]⟩
    · rintro ⟨n, hn, f, -, hff, hsurj, -⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      refine Set.Finite.subset
        ((Set.finite_univ : (Set.univ : Set (Fin k)).Finite).image
          fun i ↦ apply f (zfNat i.val)) ?_
      intro x hx
      obtain ⟨m, hm, hmx⟩ := hsurj x hx
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hm)
      have hi : i < k := zfNat_mem_iff.mp hm
      exact ⟨⟨i, hi⟩, trivial, apply_eq_of_mem (isFunction_of_isFunc hff) hmx⟩
  obtain ⟨ψf, hψf⟩ := hfin_pd
  have hfin_def : ∀ Y ∈ space V θ,
      Realize (space V θ) ψf (envCons Y (envOfList [nodes V, ZFSet.omega])) ↔
        Y = fins V := fun Y hYH ↦ by
    rw [hψf _ (fun _ _ ha hb ↦ b.source.down ha hb) _ (fun i ↦ by
      cases i with
      | zero => exact hYH
      | succ k => exact b.source.member (b.source.listed (by simp [hnodesK, hωK]) k))]
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    constructor
    · intro hiff; ext s; rw [mem_fins]
      constructor
      · intro hs
        obtain ⟨hss, h⟩ := (hiff s (b.source.down hYH hs)).mp hs
        exact ⟨hss, (hfin_bij (b.source.down hYH hs)).mpr h⟩
      · rintro ⟨hss, hfs⟩
        have hsH := b.source.down hfin_H (mem_fins.mpr ⟨hss, hfs⟩)
        exact (hiff s hsH).mpr ⟨hss, (hfin_bij hsH).mp hfs⟩
    · rintro rfl s hsH
      rw [mem_fins]
      exact and_congr_right fun _ ↦ hfin_bij hsH
  have hfinK : fins V ∈ K := pane_mem_of_unique b.source hfin_H (by simp [hnodesK, hωK]) hfin_def
  exact ⟨hfinK, bridge_fix_of_unique b hfinK (by simp [hnodesK, hωK])
    (by simp [hmap_nodes, b.fixed omega_mem_aleph1In]) hfin_def⟩

end TopologyByExample.Forcing.CaptureFinal
