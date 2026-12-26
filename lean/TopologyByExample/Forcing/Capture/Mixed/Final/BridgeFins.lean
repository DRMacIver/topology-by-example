/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Reflect
public import TopologyByExample.Forcing.Boolean.Elementary.PaneBridge
public import TopologyByExample.Forcing.CoherentTree.Truth
public import TopologyByExample.Forcing.FormulaMeta.Tactic

/-!
# Invariance of `TreePoset.fins` under `PaneBridge`

When `H(θ)^V` contains `𝒫(binPairs V)`, `𝒫(binPairs V × ω)`, `nodes V`, and `fins V`,
all four sets (and `trees V`) are uniquely definable in `H(θ)^V` from `[ω₁^V, ω, 2]`, so
any `PaneBridge V V θ K` places them in `K` and fixes them pointwise.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFinal

export Elementary (bridge_fix_of_unique pane_mem_of_unique bridge_fix_sep_domain)

open TransitiveModel Elementary TreePoset ZFFormula FormulaMeta

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ K : ZFSet.{u}}

/-- `PureFormula` characterizing `IsBinarySouslinTreeIn U T` inside `H(θ)^U`. -/
private theorem pure_isBinarySouslinTree :
    ∃ φ : ZFFormula,
      ∀ {U : Set ZFSet.{u}} [TransitiveModel U] {θ' : ZFSet.{u}}
        (_hsz : HThetaSize U θ')
        (_h1H : aleph1In U ∈ HThetaSpace U θ')
        (_hωH : ZFSet.omega.{u} ∈ HThetaSpace U θ')
        (_h2H : zfNat.{u} 2 ∈ HThetaSpace U θ')
        (_hPT : powersetIn U (binPairs U) ∈ HThetaSpace U θ')
        (_hPf : powersetIn U (ZFSet.prod (binPairs U) ZFSet.omega) ∈ HThetaSpace U θ')
        {T : ZFSet.{u}} (_hTH : T ∈ HThetaSpace U θ') (_hTbp : T ⊆ binPairs U),
        Realize (HThetaSpace U θ') φ
          (envCons T (envOfList [aleph1In U, ZFSet.omega, zfNat.{u} 2])) ↔
          IsBinarySouslinTreeIn U T := by
  have hdom_eq : ∀ a b : ℕ, PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ dom (ρ a) = ρ b :=
    fun a b ↦ pureDelta0_dom_eq a b
  have hinj_eq : ∀ a b c : ℕ, PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ a) (ρ b) (ρ c) :=
    fun a b c ↦ by unfold IsInjection; pure_delta0
  have pf : PureFormula fun U (ρ : ℕ → ZFSet.{u}) ↦
      (∀ t ∈ ρ 0, ∃ α ∈ ρ 1, ZFSet.IsFunc α (ρ 3) t) ∧
      (∃ t ∈ ρ 0, t = t) ∧
      (∀ t ∈ ρ 0, ∀ p ∈ t, ∃ β, ∃ y, p = ZFSet.pair β y ∧
        ∃ s ∈ ρ 0,
          (∀ q ∈ s, q ∈ t ∧ ∃ γ ∈ β, ∃ c ∈ ρ 3, q = ZFSet.pair γ c) ∧
          (∀ q ∈ t, (∃ γ ∈ β, ∃ c ∈ ρ 3, q = ZFSet.pair γ c) → q ∈ s)) ∧
      (∀ t ∈ ρ 0, ∀ c ∈ ρ 3, ∃ s ∈ ρ 0,
        (∀ q ∈ s, (∃ a b, q = ZFSet.pair a b ∧ a = dom t ∧ b = c) ∨ q ∈ t) ∧
        (∀ q ∈ t, q ∈ s) ∧
        (∃ q ∈ s, ∃ a b, q = ZFSet.pair a b ∧ a = dom t ∧ b = c)) ∧
      (∀ t ∈ ρ 0, ∀ β ∈ ρ 1, (∀ p ∈ t, ∃ x y, p = ZFSet.pair x y ∧ x ∈ β) →
        ∃ s ∈ ρ 0, dom s = β ∧ t ⊆ s) ∧
      (∀ A ∈ U, A ⊆ ρ 0 → (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ s ⊆ t) →
        ∃ f ∈ U, IsInjection A (ρ 2) f) := by
    have h1 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ∀ t ∈ ρ 0, ∃ α ∈ ρ 1, ZFSet.IsFunc α (ρ 3) t := by pure_delta0
    have h2 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ t ∈ ρ 0, t = t := by pure_delta0
    have h3 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ∀ t ∈ ρ 0, ∀ p ∈ t, ∃ β y, p = ZFSet.pair β y ∧
          ∃ s ∈ ρ 0,
            (∀ q ∈ s, q ∈ t ∧ ∃ γ ∈ β, ∃ c ∈ ρ 3, q = ZFSet.pair γ c) ∧
            (∀ q ∈ t, (∃ γ ∈ β, ∃ c ∈ ρ 3, q = ZFSet.pair γ c) → q ∈ s) := by
      pure_delta0
    have h4 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ∀ t ∈ ρ 0, ∀ c ∈ ρ 3, ∃ s ∈ ρ 0,
          (∀ q ∈ s, (∃ a b, q = ZFSet.pair a b ∧ dom t = a ∧ b = c) ∨ q ∈ t) ∧
          (∀ q ∈ t, q ∈ s) ∧
          (∃ q ∈ s, ∃ a b, q = ZFSet.pair a b ∧ dom t = a ∧ b = c) := by
      pure_delta0 [hdom_eq]
    have h5 : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦
        ∀ t ∈ ρ 0, ∀ β ∈ ρ 1, (∀ p ∈ t, ∃ x y, p = ZFSet.pair x y ∧ x ∈ β) →
          ∃ s ∈ ρ 0, dom s = β ∧ t ⊆ s := by
      pure_delta0 [hdom_eq]
    have h6 : PureFormula fun U (ρ : ℕ → ZFSet.{u}) ↦
        ∀ A ∈ U, A ⊆ ρ 0 → (∀ s ∈ A, ∀ t ∈ A, s ≠ t → ¬ s ⊆ t) →
          ∃ f ∈ U, IsInjection A (ρ 2) f := by
      unfold IsInjection; pure_formula
    refine (h1.toPureFormula.and (h2.toPureFormula.and (h3.toPureFormula.and
      ((h4.of_iff fun _ ↦ by simp only [eq_comm]).toPureFormula.and
        (h5.toPureFormula.and h6))))).of_iff fun _ _ _ _ ↦ Iff.rfl
  obtain ⟨φ, hφ⟩ := pf
  refine ⟨φ, fun {U} _ {θ'} hsz h1H hωH h2H hPT hPf {T} hTH hTbp ↦ ?_⟩
  have hρH : ∀ i, envCons T (envOfList [aleph1In U, ZFSet.omega, zfNat.{u} 2]) i ∈
      HThetaSpace U θ' := fun i ↦ by
    rcases i with _ | _ | _ | _ | _
    exacts [hTH, h1H, hωH, h2H, hsz.empty]
  rw [hφ (HThetaSpace U θ') (fun _ _ ha hb ↦ hsz.down ha hb) _ hρH]
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
    IsBinarySouslinTreeIn]
  constructor
  · rintro ⟨h1, ⟨t₀, ht₀, -⟩, h3, h4, h5, h6⟩
    refine ⟨h1, fun he ↦ ZFSet.notMem_empty t₀ (he ▸ ht₀), ?_, ?_, ?_, ?_⟩
    · intro t ht β hβ
      obtain ⟨y, hy⟩ := mem_dom.mp hβ
      obtain ⟨β', y', he, s, hs, hs1, hs2⟩ := h3 t ht _ hy
      obtain rfl := (ZFSet.pair_inj.mp he).1
      have : s = ZFSet.sep (fun p ↦ ∃ γ ∈ β, ∃ c ∈ zfNat.{u} 2, p = ZFSet.pair γ c) t :=
        ZFSet.ext fun q ↦ by rw [ZFSet.mem_sep]; exact ⟨hs1 q, fun ⟨hqt, hq⟩ ↦ hs2 q hqt hq⟩
      exact this ▸ hs
    · intro t ht c hc
      obtain ⟨s, hs, hs1, hs2, _, hqs, a, b, he, ha, hb⟩ := h4 t ht c hc
      subst ha; subst hb
      have : s = insert (ZFSet.pair (dom t) b) t := ZFSet.ext fun w ↦ by
        rw [ZFSet.mem_insert_iff]
        exact ⟨fun hw ↦ (hs1 w hw).elim (fun ⟨_, _, hw, rfl, rfl⟩ ↦ .inl hw) .inr,
          fun h ↦ h.elim (fun hw ↦ (hw.trans he.symm) ▸ hqs) (hs2 w)⟩
      exact this ▸ hs
    · intro t ht β hβ hsub
      exact h5 t ht β hβ fun p hp ↦ by
        obtain ⟨_, -, hfn⟩ := h1 t ht
        obtain ⟨x, -, y, -, rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hp)
        exact ⟨x, y, rfl, hsub (mem_dom.mpr ⟨y, hp⟩)⟩
    · intro A hAU hAT hanti
      have hAH := hsz.down hPT ((mem_powersetIn binPairs_mem).mpr ⟨hAU, fun _ hx ↦ hTbp (hAT hx)⟩)
      obtain ⟨f, hfH, hfinj⟩ := h6 A hAH hAT hanti
      exact ⟨f, hsz.sub hfH, hfinj⟩
  · rintro ⟨h1, hne, h3, h4, h5, h6⟩
    obtain ⟨t₀, ht₀⟩ := (ZFSet.eq_empty_or_nonempty T).resolve_left hne
    refine ⟨h1, ⟨t₀, ht₀, by simp⟩,
      fun t ht p hp ↦ by
        obtain ⟨_, -, hfn⟩ := h1 t ht
        obtain ⟨β, -, y, -, rfl⟩ := ZFSet.mem_prod.mp (hfn.1 hp)
        exact ⟨β, y, rfl, _, h3 t ht β (mem_dom.mpr ⟨y, hp⟩),
          fun _ hq ↦ ZFSet.mem_sep.mp hq, fun _ hqt hq ↦ ZFSet.mem_sep.mpr ⟨hqt, hq⟩⟩,
      fun t ht c hc ↦ ⟨_, h4 t ht c hc,
        fun _ hq ↦ (ZFSet.mem_insert_iff.mp hq).elim
          (fun h ↦ .inl ⟨dom t, c, h, rfl, rfl⟩) .inr,
        fun _ hq ↦ ZFSet.mem_insert_of_mem _ hq,
        ZFSet.pair (dom t) c, ZFSet.mem_insert _ _, dom t, c, rfl, rfl, rfl⟩,
      fun t ht β hβ hsub ↦ h5 t ht β hβ fun γ hγ ↦ by
        obtain ⟨y, hy⟩ := mem_dom.mp hγ
        obtain ⟨x, _, he, hx⟩ := hsub _ hy
        exact (ZFSet.pair_inj.mp he).1 ▸ hx,
      fun A hAH hAT hanti ↦ by
        obtain ⟨f, hfU, hfinj⟩ := h6 A (hsz.sub hAH) hAT hanti
        exact ⟨f, hsz.down hPf ((mem_powersetIn (prod_mem binPairs_mem omega_mem)).mpr
          ⟨hfU, fun _ hp ↦ by
            obtain ⟨a, ha, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hfinj.1.1 hp)
            exact ZFSet.pair_mem_prod.mpr ⟨hTbp (hAT ha), hn⟩⟩), hfinj⟩⟩

/-- Any `PaneBridge V V θ K` fixes `binPairs V`, `trees V`, `nodes V`, and `fins V`
when `H(θ)^V` contains `𝒫(binPairs V)`, `𝒫(binPairs V × ω)`, `nodes V`, and `fins V`. -/
theorem bridge_fixes_fins (b : PaneBridge V V θ K)
    (hPT_H : powersetIn V (binPairs V) ∈ HThetaSpace V θ)
    (hPf_H : powersetIn V (ZFSet.prod (binPairs V) ZFSet.omega) ∈ HThetaSpace V θ)
    (hnodes_H : nodes V ∈ HThetaSpace V θ)
    (hfin_H : fins V ∈ HThetaSpace V θ) :
    fins V ∈ K ∧ b.map (fins V) = fins V := by
  have h1K := b.pane.first
  have hωK := b.pane.all omega_mem_aleph1In
  have h2K := b.pane.all (isOrdinal_aleph1In.mem_trans (zfNat_mem_omega 2) omega_mem_aleph1In)
  have hfixω := b.fixed omega_mem_aleph1In
  have hfix2 := b.fixed (isOrdinal_aleph1In.mem_trans (zfNat_mem_omega 2) omega_mem_aleph1In)
  have hbp_H : binPairs V ∈ HThetaSpace V θ :=
    b.source.down hPT_H ((mem_powersetIn binPairs_mem).mpr ⟨binPairs_mem, subset_rfl⟩)
  -- 1. `binPairs V`
  obtain ⟨ψbp, hψbp⟩ := (by pure_formula : PureFormula fun U (ρ : ℕ → ZFSet.{u}) ↦
      ∀ x ∈ U, x ∈ ρ 0 ↔ ∀ z ∈ x, ∃ α ∈ ρ 1, ∃ c ∈ ρ 2, z = ZFSet.pair α c)
  have hbp_def : ∀ Y ∈ HThetaSpace V θ,
      Realize (HThetaSpace V θ) ψbp (envCons Y (envOfList [aleph1In V, zfNat.{u} 2])) ↔
        Y = binPairs V := fun Y hYH ↦ by
    rw [hψbp _ (fun _ _ ha hb ↦ b.source.down ha hb) _ fun i ↦ by
      cases i <;> [exact hYH; exact b.source.member (b.source.listed (by simp [h1K, h2K]) _)]]
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine ⟨fun h ↦ ZFSet.ext fun x ↦ by
        rw [binPairs, mem_powersetIn (prod_mem aleph1In_mem (zfNat_mem 2))]
        exact ⟨fun hx ↦ ⟨b.source.sub (b.source.down hYH hx), fun z hz ↦ by
            obtain ⟨α, hα, c, hc, he⟩ := (h x (b.source.down hYH hx)).mp hx z hz
            exact he ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hc⟩⟩,
          fun ⟨hxV, hxs⟩ ↦ (h x (b.source.down hbp_H
            ((mem_powersetIn (prod_mem aleph1In_mem (zfNat_mem 2))).mpr ⟨hxV, hxs⟩))).mpr
            fun _ hz ↦ let ⟨α, hα, c, hc, e⟩ := ZFSet.mem_prod.mp (hxs hz); ⟨α, hα, c, hc, e⟩⟩,
      fun he x hxH ↦ by
        rw [he, binPairs, mem_powersetIn (prod_mem aleph1In_mem (zfNat_mem 2))]
        exact ⟨fun h _ hz ↦ let ⟨α, hα, c, hc, e⟩ := ZFSet.mem_prod.mp (h.2 hz); ⟨α, hα, c, hc, e⟩,
          fun hxs ↦ ⟨b.source.sub hxH, fun z hz ↦
            let ⟨α, hα, c, hc, e⟩ := hxs z hz; e ▸ ZFSet.pair_mem_prod.mpr ⟨hα, hc⟩⟩⟩⟩
  have hbpK := pane_mem_of_unique b.pane hbp_H (by simp [h1K, h2K]) hbp_def
  have hmap_bp := bridge_fix_of_unique b hbpK (by simp [h1K, h2K])
    (fun _ hp ↦ by simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
                   rcases hp with rfl | rfl <;> [exact b.first_fix; exact hfix2]) hbp_def
  -- 2. `powersetIn V (binPairs V)`
  obtain ⟨ψpt, hψpt⟩ := (by pure_formula : PureFormula fun U (ρ : ℕ → ZFSet.{u}) ↦
      ∀ x ∈ U, x ∈ ρ 0 ↔ x ⊆ ρ 1)
  have hpt_def : ∀ Y ∈ HThetaSpace V θ,
      Realize (HThetaSpace V θ) ψpt (envCons Y (envOfList [binPairs V])) ↔
        Y = powersetIn V (binPairs V) := fun Y hYH ↦ by
    rw [hψpt _ (fun _ _ ha hb ↦ b.source.down ha hb) _ fun i ↦ by
      cases i <;> [exact hYH; exact b.source.member (b.source.listed (by simp [hbpK]) _)]]
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero]
    exact ⟨fun h ↦ ZFSet.ext fun T ↦ by
        rw [mem_powersetIn binPairs_mem]
        exact ⟨fun hT ↦ ⟨b.source.sub (b.source.down hYH hT), (h T (b.source.down hYH hT)).mp hT⟩,
          fun ⟨hTV, hTs⟩ ↦ (h T (b.source.down hPT_H
            ((mem_powersetIn binPairs_mem).mpr ⟨hTV, hTs⟩))).mpr hTs⟩,
      fun he T hTH ↦ by
        rw [he, mem_powersetIn binPairs_mem]
        exact ⟨And.right, fun hTs ↦ ⟨b.source.sub hTH, hTs⟩⟩⟩
  have hptK := pane_mem_of_unique b.pane hPT_H (by simp [hbpK]) hpt_def
  have hmap_pt := bridge_fix_of_unique b hptK (by simp [hbpK]) (by simp [hmap_bp]) hpt_def
  -- 3. `trees V`
  obtain ⟨φT, hφT⟩ := pure_isBinarySouslinTree.{u}
  obtain ⟨htreesK, hmap_trees⟩ := bridge_fix_sep_domain b hptK hmap_pt
    (b.source.subset trees_mem hPT_H ZFSet.sep_subset)
    (ps := [aleph1In V, ZFSet.omega, zfNat.{u} 2]) (by simp [h1K, hωK, h2K])
    (fun _ hp ↦ by simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
                   rcases hp with rfl | rfl | rfl <;>
                     [exact b.first_fix; exact hfixω; exact hfix2])
    fun T hTH ↦ by
      rw [trees, ZFSet.mem_sep]
      exact and_congr_right fun hTpt ↦ (hφT b.source.toHThetaSize (b.source.member h1K)
        (b.source.member hωK) (b.source.member h2K) hPT_H hPf_H hTH
        ((mem_powersetIn binPairs_mem).mp hTpt).2).symm
  -- 4. `nodes V`
  obtain ⟨ψn, hψn⟩ := (by pure_formula : PureFormula fun U (ρ : ℕ → ZFSet.{u}) ↦
      ∀ c ∈ U, c ∈ ρ 0 ↔ ∃ T ∈ ρ 1, ∃ x ∈ ρ 2, c = ZFSet.pair T x ∧ x ∈ T)
  have hnodes_def : ∀ Y ∈ HThetaSpace V θ,
      Realize (HThetaSpace V θ) ψn (envCons Y (envOfList [trees V, binPairs V])) ↔
        Y = nodes V := fun Y hYH ↦ by
    rw [hψn _ (fun _ _ ha hb ↦ b.source.down ha hb) _ fun i ↦ by
      cases i <;> [exact hYH; exact b.source.member (b.source.listed (by simp [htreesK, hbpK]) _)]]
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact ⟨fun h ↦ ZFSet.ext fun c ↦ by
        rw [mem_nodes]
        exact ⟨fun hc ↦ let ⟨T, hT, x, _, e, hxT⟩ := (h c (b.source.down hYH hc)).mp hc
            ⟨T, hT, x, hxT, e⟩,
          fun ⟨T, hT, x, hxT, e⟩ ↦ (h c (b.source.down hnodes_H
            (mem_nodes.mpr ⟨T, hT, x, hxT, e⟩))).mpr
            ⟨T, hT, x, ((mem_powersetIn binPairs_mem).mp (ZFSet.mem_sep.mp hT).1).2 hxT, e, hxT⟩⟩,
      fun he c _ ↦ by
        rw [he, mem_nodes]
        exact ⟨fun ⟨T, hT, x, hxT, e⟩ ↦
            ⟨T, hT, x, ((mem_powersetIn binPairs_mem).mp (ZFSet.mem_sep.mp hT).1).2 hxT, e, hxT⟩,
          fun ⟨T, hT, x, _, e, hxT⟩ ↦ ⟨T, hT, x, hxT, e⟩⟩⟩
  have hnodesK := pane_mem_of_unique b.pane hnodes_H (by simp [htreesK, hbpK]) hnodes_def
  have hmap_nodes := bridge_fix_of_unique b hnodesK (by simp [htreesK, hbpK])
    (by simp [hmap_trees, hmap_bp]) hnodes_def
  -- 5. `fins V`
  obtain ⟨ψf, hψf⟩ := (by pure_formula : PureFormula fun U (ρ : ℕ → ZFSet.{u}) ↦
      ∀ s ∈ U, s ∈ ρ 0 ↔ s ⊆ ρ 1 ∧ ∃ n ∈ ρ 2, ∃ f ∈ U,
        ZFSet.IsFunc n s f ∧ (∀ x ∈ s, ∃ m ∈ n, ZFSet.pair m x ∈ f))
  have hfin_bij {s : ZFSet.{u}} (hsH : s ∈ HThetaSpace V θ) :
      Set.Finite {x | x ∈ s} ↔ ∃ n ∈ ZFSet.omega.{u}, ∃ f ∈ HThetaSpace V θ,
        ZFSet.IsFunc n s f ∧ (∀ x ∈ s, ∃ m ∈ n, ZFSet.pair m x ∈ f) := by
    constructor
    · intro hfs
      classical
      let l := hfs.toFinset.toList
      let f := ZFSet.range (fun i : Fin l.length ↦ ZFSet.pair (zfNat i.val) l[i])
      have hfH : f ∈ HThetaSpace V θ := by
        have heq : (List.ofFn fun i : Fin l.length ↦ ZFSet.pair (zfNat i.val) l[i]).foldr
            insert (∅ : ZFSet.{u}) = f := ZFSet.ext fun p ↦ by
          rw [mem_list_foldr_insert, List.mem_ofFn, ZFSet.mem_range]
        exact heq ▸ list_foldr_insert_mem_space b.source.toHThetaSize _ fun _ hp ↦ by
          obtain ⟨i, rfl⟩ := List.mem_ofFn.mp hp
          exact b.source.toHThetaSize.pair
            (b.source.down (b.source.member hωK) (zfNat_mem_omega i.val))
            (b.source.down hsH ((Set.Finite.mem_toFinset hfs).mp
              (Finset.mem_toList.mp (List.getElem_mem i.isLt))))
      exact ⟨zfNat l.length, zfNat_mem_omega l.length, f, hfH,
        ⟨fun _ hp ↦ let ⟨i, he⟩ := ZFSet.mem_range.mp hp
          he ▸ ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_iff.mpr i.isLt,
            (Set.Finite.mem_toFinset hfs).mp (Finset.mem_toList.mp (List.getElem_mem i.isLt))⟩,
         fun _ hm ↦ by
          obtain ⟨i, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega l.length) hm)
          have hi : i < l.length := zfNat_mem_iff.mp hm
          exact ⟨l[i], ZFSet.mem_range.mpr ⟨⟨i, hi⟩, rfl⟩, fun _ hy ↦ by
            obtain ⟨j, hj⟩ := ZFSet.mem_range.mp hy
            obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hj
            have hji : j = ⟨i, hi⟩ := Fin.ext (zfNat_injective h1)
            subst hji; exact h2.symm⟩⟩,
        fun x hx ↦ by
          have hxl : x ∈ l := Finset.mem_toList.mpr ((Set.Finite.mem_toFinset hfs).mpr hx)
          obtain ⟨i, hi, e⟩ := List.mem_iff_getElem.mp hxl
          exact ⟨zfNat i, zfNat_mem_iff.mpr hi, ZFSet.mem_range.mpr ⟨⟨i, hi⟩, congrArg _ e⟩⟩⟩
    · rintro ⟨n, hn, f, -, hff, hsurj⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      exact ((Set.finite_univ : (Set.univ : Set (Fin k)).Finite).image
        fun i ↦ apply f (zfNat i.val)).subset fun x hx ↦ by
          obtain ⟨m, hm, hmx⟩ := hsurj x hx
          obtain ⟨i, rfl⟩ := mem_omega_iff.mp
            (isOrdinal_omega.isTransitive _ (zfNat_mem_omega k) hm)
          exact ⟨⟨i, zfNat_mem_iff.mp hm⟩, trivial, apply_eq_of_mem (isFunction_of_isFunc hff) hmx⟩
  have hfin_def : ∀ Y ∈ HThetaSpace V θ,
      Realize (HThetaSpace V θ) ψf (envCons Y (envOfList [nodes V, ZFSet.omega])) ↔
        Y = fins V := fun Y hYH ↦ by
    rw [hψf _ (fun _ _ ha hb ↦ b.source.down ha hb) _ fun i ↦ by
      cases i <;> [exact hYH; exact b.source.member (b.source.listed (by simp [hnodesK, hωK]) _)]]
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    exact ⟨fun h ↦ ZFSet.ext fun s ↦ by
        rw [mem_fins]
        exact ⟨fun hs ↦ let ⟨hss, hf⟩ := (h s (b.source.down hYH hs)).mp hs
            ⟨hss, (hfin_bij (b.source.down hYH hs)).mpr hf⟩,
          fun ⟨hss, hfs⟩ ↦ let hsH := b.source.down hfin_H (mem_fins.mpr ⟨hss, hfs⟩)
            (h s hsH).mpr ⟨hss, (hfin_bij hsH).mp hfs⟩⟩,
      fun he s hsH ↦ by rw [he, mem_fins]; exact and_congr_right fun _ ↦ hfin_bij hsH⟩
  have hfinK := pane_mem_of_unique b.pane hfin_H (by simp [hnodesK, hωK]) hfin_def
  exact ⟨hfinK, bridge_fix_of_unique b hfinK (by simp [hnodesK, hωK])
    (by simp [hmap_nodes, hfixω]) hfin_def⟩

end TopologyByExample.Forcing.CaptureFinal
