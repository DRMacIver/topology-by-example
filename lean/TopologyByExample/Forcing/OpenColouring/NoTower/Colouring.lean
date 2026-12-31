/-
Copyright (c) 2026 David R. MacIver, Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.OpenColouring.NoTower.Triples

/-!
# An open colouring of the triple codes

Two finite witnesses determine a directed edge between the coding reals.
Their symmetrisation gives a basis for the colouring in the model.

This file was written by Gemini (Google's AI model) and refactored by
Antigravity (Google's AI model) working under the direction of David R. MacIver.
It was split by Codex (OpenAI's AI model) under the direction of Vinicius de Oliveira Rodrigues.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.NSVColouring

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Directed NSV edge relation on `ω^ω`: `(∃ n ∈ ω, p(n) = 2 ∧ q(n) = 1)` and
`(∃ m ∈ ω, q(m) = 3 ∧ p(m) = 0)`. -/
def DirectedEdge (p q : ZFSet.{u}) : Prop :=
  (∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n (zfNat.{u} 2) ∈ p ∧ ZFSet.pair n (zfNat.{u} 1) ∈ q) ∧
  (∃ m ∈ ZFSet.omega.{u}, ZFSet.pair m (zfNat.{u} 3) ∈ q ∧ ZFSet.pair m ∅ ∈ p)

/-- The symmetric open basis `B ⊆ (ω^{<ω}) × (ω^{<ω})` for the NSV coloring. -/
def colouringBasis : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
      pr = ZFSet.pair s t ∧ (DirectedEdge s t ∨ DirectedEdge t s))
    (ZFSet.prod (finSeqs ZFSet.omega.{u}) (finSeqs ZFSet.omega.{u}))

/-- The finite witnesses form a basis belonging to the model. -/
theorem colouringBasis_mem : colouringBasis.{u} ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hT := TransitiveModel.trans (M := M)
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hEdge (pI qI wI z0I z1I z2I z3I : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∃ n ∈ ρ wI, ZFSet.pair n (ρ z2I) ∈ ρ pI ∧ ZFSet.pair n (ρ z1I) ∈ ρ qI) ∧
      (∃ m ∈ ρ wI, ZFSet.pair m (ρ z3I) ∈ ρ qI ∧ ZFSet.pair m (ρ z0I) ∈ ρ pI)) :=
    (PureDelta0.bex wI ((PureDelta0.pair_mem 0 (z2I + 1) (pI + 1)).and
      (PureDelta0.pair_mem 0 (z1I + 1) (qI + 1)))).and
    (PureDelta0.bex wI ((PureDelta0.pair_mem 0 (z3I + 1) (qI + 1)).and
      (PureDelta0.pair_mem 0 (z0I + 1) (pI + 1))))
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ s ∈ ρ 1, ∃ t ∈ ρ 1, ρ 0 = ZFSet.pair s t ∧
        (((∃ n ∈ ρ 2, ZFSet.pair n (ρ 5) ∈ s ∧ ZFSet.pair n (ρ 4) ∈ t) ∧
          (∃ m ∈ ρ 2, ZFSet.pair m (ρ 6) ∈ t ∧ ZFSet.pair m (ρ 3) ∈ s)) ∨
         ((∃ n ∈ ρ 2, ZFSet.pair n (ρ 5) ∈ t ∧ ZFSet.pair n (ρ 4) ∈ s) ∧
          (∃ m ∈ ρ 2, ZFSet.pair m (ρ 6) ∈ s ∧ ZFSet.pair m (ρ 3) ∈ t)))) :=
    PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.isPair 1 0 2).and
      ((hEdge 1 0 4 5 6 7 8).or (hEdge 0 1 4 5 6 7 8))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, ∅, zfNat 1, zfNat 2, zfNat 3] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hFS
      · exact hW
      · exact TransitiveModel.empty_mem M
      · exact hT hW (zfNat_mem_omega 1)
      · exact hT hW (zfNat_mem_omega 2)
      · exact hT hW (zfNat_mem_omega 3))
  exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      DirectedEdge]) (TransitiveModel.prod_mem hFS hFS)

/-- Exchanging the two finite sequences preserves the basis. -/
theorem colouringBasis_symm : OCABasisSymm colouringBasis.{u} := by
  intro s t hst
  obtain ⟨_, s', hs', t', ht', hEq, hE⟩ := ZFSet.mem_sep.mp hst
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht', hs'⟩, t, ht', s, hs', rfl, hE.symm⟩

/-- The basis detects the directed edge in either orientation. -/
theorem openPair_colouringBasis_iff {p q : ZFSet.{u}}
    (hp : p ∈ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
    (hq : q ∈ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u}) :
    OCAOpenPair colouringBasis.{u} p q ↔ DirectedEdge p q ∨ DirectedEdge q p := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hpF := ((TransitiveModel.mem_funsIn hW hW).mp hp).2
  have hqF := ((TransitiveModel.mem_funsIn hW hW).mp hq).2
  constructor
  · rintro ⟨s, _, t, _, hst, hsp, htq⟩
    obtain ⟨_, s', _, t', _, hEq, hE⟩ := ZFSet.mem_sep.mp hst
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    rcases hE with ⟨⟨n, hn, h1, h2⟩, ⟨m, hm, h3, h4⟩⟩ | ⟨⟨n, hn, h1, h2⟩, ⟨m, hm, h3, h4⟩⟩
    · exact Or.inl ⟨⟨n, hn, hsp h1, htq h2⟩, ⟨m, hm, htq h3, hsp h4⟩⟩
    · exact Or.inr ⟨⟨n, hn, htq h1, hsp h2⟩, ⟨m, hm, hsp h3, htq h4⟩⟩
  · intro hE
    have hMk : ∀ {a b : ZFSet.{u}}, ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} a →
        ZFSet.IsFunc ZFSet.omega.{u} ZFSet.omega.{u} b → DirectedEdge a b →
        ∃ s ∈ finSeqs ZFSet.omega.{u}, ∃ t ∈ finSeqs ZFSet.omega.{u},
          DirectedEdge s t ∧ s ⊆ a ∧ t ⊆ b := by
      intro a b haF hbF ⟨⟨n, hn, h1, h2⟩, ⟨m, hm, h3, h4⟩⟩
      obtain ⟨kn, rfl⟩ := mem_omega_iff.mp hn
      obtain ⟨km, rfl⟩ := mem_omega_iff.mp hm
      let K := max kn km + 1
      let s := restrict a (zfNat.{u} K)
      let t := restrict b (zfNat.{u} K)
      have hsIn : s ∈ finSeqs ZFSet.omega.{u} := mem_finSeqs.mpr ⟨zfNat K, zfNat_mem_omega K,
        ⟨fun pr hpr => by
          obtain ⟨hp', i, hi, v, rfl⟩ := mem_restrict.mp hpr
          exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (haF.1 hp')).2⟩,
         fun i hi => by
          obtain ⟨v, hiv, hu⟩ := haF.2 i (isOrdinal_omega.isTransitive _ (zfNat_mem_omega K) hi)
          exact ⟨v, mem_restrict.mpr ⟨hiv, i, hi, v, rfl⟩,
            fun v' hv' => hu v' (mem_restrict.mp hv').1⟩⟩⟩
      have htIn : t ∈ finSeqs ZFSet.omega.{u} := mem_finSeqs.mpr ⟨zfNat K, zfNat_mem_omega K,
        ⟨fun pr hpr => by
          obtain ⟨hp', i, hi, v, rfl⟩ := mem_restrict.mp hpr
          exact ZFSet.pair_mem_prod.mpr ⟨hi, (ZFSet.pair_mem_prod.mp (hbF.1 hp')).2⟩,
         fun i hi => by
          obtain ⟨v, hiv, hu⟩ := hbF.2 i (isOrdinal_omega.isTransitive _ (zfNat_mem_omega K) hi)
          exact ⟨v, mem_restrict.mpr ⟨hiv, i, hi, v, rfl⟩,
            fun v' hv' => hu v' (mem_restrict.mp hv').1⟩⟩⟩
      have hknK : zfNat.{u} kn ∈ zfNat.{u} K := zfNat_mem_iff.mpr (by omega)
      have hkmK : zfNat.{u} km ∈ zfNat.{u} K := zfNat_mem_iff.mpr (by omega)
      exact ⟨s, hsIn, t, htIn,
        ⟨⟨zfNat kn, zfNat_mem_omega kn, mem_restrict.mpr ⟨h1, _, hknK, _, rfl⟩,
            mem_restrict.mpr ⟨h2, _, hknK, _, rfl⟩⟩,
         ⟨zfNat km, zfNat_mem_omega km, mem_restrict.mpr ⟨h3, _, hkmK, _, rfl⟩,
            mem_restrict.mpr ⟨h4, _, hkmK, _, rfl⟩⟩⟩,
        fun z hz => (mem_restrict.mp hz).1, fun z hz => (mem_restrict.mp hz).1⟩
    rcases hE with h | h
    · obtain ⟨s, hs, t, ht, hst, hsp, htq⟩ := hMk hpF hqF h
      exact ⟨s, hs, t, ht, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩, s, hs, t, ht,
        rfl, Or.inl hst⟩, hsp, htq⟩
    · obtain ⟨s, hs, t, ht, hst, hsq, htp⟩ := hMk hqF hpF h
      exact ⟨t, ht, s, hs, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hs⟩, t, ht, s, hs,
        rfl, Or.inr hst⟩, htp, hsq⟩

/-- The coding map `triples M → omegaFunsIn M` for an `ω₁`-tower `A`. -/
def codeMap (M : Set ZFSet.{u}) [TransitiveModel M] (A : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun pr =>
    ∃ t ∈ triples M, ∃ f ∈ TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u},
      pr = ZFSet.pair t f ∧
      ∃ ξ ∈ aleph1In M, ∃ η ∈ aleph1In M, ∃ μ ∈ aleph1In M,
        t = ZFSet.pair (ZFSet.pair ξ η) μ ∧ f = tripleCode A ξ η μ)
    (ZFSet.prod (triples M) (TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u}))

/-- The graph in the model is an injection and evaluates to the chosen code. -/
theorem codeMap_mem_and_inj {A : ZFSet.{u}} (hAM : A ∈ M)
    (hATower : IsIncOmega1TowerIn M A) :
    codeMap M A ∈ M ∧
    IsInjection (triples M) (TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u})
      (codeMap M A) ∧
    ∀ ξ ∈ aleph1In M, ∀ η ∈ aleph1In M, ∀ μ ∈ aleph1In M, ξ ∈ η → η ∈ μ →
      apply (codeMap M A) (ZFSet.pair (ZFSet.pair ξ η) μ) = tripleCode A ξ η μ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hT := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hTM : triples M ∈ M := triples_mem
  have hBWM : TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u} ∈ M :=
    TransitiveModel.funsIn_mem hW hW
  have hAppIff : ∀ α n, (∃ a ∈ ran A, ZFSet.pair α a ∈ A ∧ n ∈ a) ↔ n ∈ apply A α := by
    intro α n; simp only [apply, ZFSet.mem_sUnion, ZFSet.mem_sep]
    exact ⟨fun ⟨a, ha, hαa, hna⟩ => ⟨a, ⟨ha, hαa⟩, hna⟩,
      fun ⟨a, ⟨ha, hαa⟩, hna⟩ => ⟨a, ha, hαa, hna⟩⟩
  have hMapM : codeMap M A ∈ M := by
    have hMemApp (nI αI AI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ a ∈ ran (ρ AI), ZFSet.pair (ρ αI) a ∈ ρ AI ∧ ρ nI ∈ a) :=
      PureDelta0.bex_ran AI ((PureDelta0.pair_mem (αI + 1) 0 (AI + 1)).and
        (PureDelta0.mem (nI + 1) 0))
    have hIsTrip (tI ξI ηI μI : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ q ∈ ρ tI, ∃ u ∈ q, ρ tI = ZFSet.pair u (ρ μI) ∧ u = ZFSet.pair (ρ ξI) (ρ ηI)) :=
      PureDelta0.bex tI (PureDelta0.bex 0
        ((PureDelta0.isPair 0 (μI + 2) (tI + 2)).and (PureDelta0.isPair (ξI + 2) (ηI + 2) 0)))
    -- Params: `1=T, 2=BW, 3=ω₁, 4=ω, 5=A, 6=0, 7=1, 8=2, 9=3`
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ t ∈ ρ 1, ∃ f ∈ ρ 2, ρ 0 = ZFSet.pair t f ∧
          ∃ ξ ∈ ρ 3, ∃ η ∈ ρ 3, ∃ μ ∈ ρ 3,
            (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u μ ∧ u = ZFSet.pair ξ η) ∧
            ∀ n ∈ ρ 4,
              ((¬ (∃ a ∈ ran (ρ 5), ZFSet.pair μ a ∈ ρ 5 ∧ n ∈ a) → ZFSet.pair n (ρ 6) ∈ f) ∧
               ((∃ a ∈ ran (ρ 5), ZFSet.pair μ a ∈ ρ 5 ∧ n ∈ a) →
                ¬ (∃ a ∈ ran (ρ 5), ZFSet.pair η a ∈ ρ 5 ∧ n ∈ a) → ZFSet.pair n (ρ 7) ∈ f) ∧
               ((∃ a ∈ ran (ρ 5), ZFSet.pair μ a ∈ ρ 5 ∧ n ∈ a) →
                (∃ a ∈ ran (ρ 5), ZFSet.pair η a ∈ ρ 5 ∧ n ∈ a) →
                ¬ (∃ a ∈ ran (ρ 5), ZFSet.pair ξ a ∈ ρ 5 ∧ n ∈ a) → ZFSet.pair n (ρ 8) ∈ f) ∧
               ((∃ a ∈ ran (ρ 5), ZFSet.pair μ a ∈ ρ 5 ∧ n ∈ a) →
                (∃ a ∈ ran (ρ 5), ZFSet.pair η a ∈ ρ 5 ∧ n ∈ a) →
                (∃ a ∈ ran (ρ 5), ZFSet.pair ξ a ∈ ρ 5 ∧ n ∈ a) → ZFSet.pair n (ρ 9) ∈ f))) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 6 (PureDelta0.bex 7 ((hIsTrip 4 2 1 0).and
          (PureDelta0.ball 9
            (((hMemApp 0 1 11).not.imp (PureDelta0.pair_mem 0 12 4)).and
             (((hMemApp 0 1 11).imp ((hMemApp 0 2 11).not.imp (PureDelta0.pair_mem 0 13 4))).and
              (((hMemApp 0 1 11).imp ((hMemApp 0 2 11).imp
                ((hMemApp 0 3 11).not.imp (PureDelta0.pair_mem 0 14 4)))).and
               ((hMemApp 0 1 11).imp ((hMemApp 0 2 11).imp
                ((hMemApp 0 3 11).imp (PureDelta0.pair_mem 0 15 4))))))))))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [triples M, TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u},
       aleph1In M, ZFSet.omega.{u}, A, ∅, zfNat 1, zfNat 2, zfNat 3] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · exact hTM
        · exact hBWM
        · exact h1M
        · exact hW
        · exact hAM
        · exact TransitiveModel.empty_mem M
        · exact hT hW (zfNat_mem_omega 1)
        · exact hT hW (zfNat_mem_omega 2)
        · exact hT hW (zfNat_mem_omega 3))
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
      (TransitiveModel.prod_mem hTM hBWM)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      hAppIff]
    refine exists_congr fun t => and_congr_right fun _ =>
      exists_congr fun f => and_congr_right fun hfBW => and_congr_right fun _ =>
      exists_congr fun ξ => and_congr_right fun hξ =>
      exists_congr fun η => and_congr_right fun hη =>
      exists_congr fun μ => and_congr_right fun hμ => ?_
    have hTr : (∃ q ∈ t, ∃ u ∈ q, t = ZFSet.pair u μ ∧ u = ZFSet.pair ξ η) ↔
        t = ZFSet.pair (ZFSet.pair ξ η) μ :=
      ⟨fun ⟨_, _, u, _, ht, hu⟩ => hu ▸ ht,
       fun ht => ⟨{ZFSet.pair ξ η}, ht ▸ ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ η,
         ZFSet.mem_singleton.mpr rfl, ht, rfl⟩⟩
    rw [hTr]; refine and_congr_right fun _ => ?_
    have hSpec := tripleCode_mem_and_spec hAM hξ hη hμ
    have hfFunc := ((TransitiveModel.mem_funsIn hW hW).mp hfBW).2
    have hcFunc := ((TransitiveModel.mem_funsIn hW hW).mp hSpec.1).2
    constructor
    · intro hAll
      ext pr; constructor
      · intro hpr
        obtain ⟨n, hn, v, _, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hpr)
        have hPrC := pair_apply_mem (isFunction_of_isFunc hcFunc)
          ((dom_eq_of_isFunc hcFunc).symm ▸ hn)
        have hvEq : v = apply (tripleCode A ξ η μ) n := by
          obtain ⟨h0, h1, h2, h3⟩ := hAll n hn
          by_cases hμn : n ∈ apply A μ
          · by_cases hηn : n ∈ apply A η
            · by_cases hξn : n ∈ apply A ξ
              · rw [(hSpec.2 n hn).2.2.2.mpr ⟨hμn, hηn, hξn⟩]
                exact (isFunction_of_isFunc hfFunc).2 n v _ hpr (h3 hμn hηn hξn)
              · rw [(hSpec.2 n hn).2.2.1.mpr ⟨hμn, hηn, hξn⟩]
                exact (isFunction_of_isFunc hfFunc).2 n v _ hpr (h2 hμn hηn hξn)
            · rw [(hSpec.2 n hn).2.1.mpr ⟨hμn, hηn⟩]
              exact (isFunction_of_isFunc hfFunc).2 n v _ hpr (h1 hμn hηn)
          · rw [(hSpec.2 n hn).1.mpr hμn]
            exact (isFunction_of_isFunc hfFunc).2 n v _ hpr (h0 hμn)
        exact hvEq ▸ hPrC
      · intro hpr
        obtain ⟨n, hn, v, _, rfl⟩ := ZFSet.mem_prod.mp (hcFunc.1 hpr)
        have hvEq : apply (tripleCode A ξ η μ) n = v :=
          apply_eq_of_mem (isFunction_of_isFunc hcFunc) hpr
        obtain ⟨h0, h1, h2, h3⟩ := hAll n hn
        by_cases hμn : n ∈ apply A μ
        · by_cases hηn : n ∈ apply A η
          · by_cases hξn : n ∈ apply A ξ
            · rw [← hvEq, (hSpec.2 n hn).2.2.2.mpr ⟨hμn, hηn, hξn⟩]; exact h3 hμn hηn hξn
            · rw [← hvEq, (hSpec.2 n hn).2.2.1.mpr ⟨hμn, hηn, hξn⟩]; exact h2 hμn hηn hξn
          · rw [← hvEq, (hSpec.2 n hn).2.1.mpr ⟨hμn, hηn⟩]; exact h1 hμn hηn
        · rw [← hvEq, (hSpec.2 n hn).1.mpr hμn]; exact h0 hμn
    · rintro rfl n hn
      have hPrC := pair_apply_mem (isFunction_of_isFunc hcFunc)
        ((dom_eq_of_isFunc hcFunc).symm ▸ hn)
      refine ⟨fun hμn => ((hSpec.2 n hn).1.mpr hμn) ▸ hPrC,
        fun hμn hηn => ((hSpec.2 n hn).2.1.mpr ⟨hμn, hηn⟩) ▸ hPrC,
        fun hμn hηn hξn => ((hSpec.2 n hn).2.2.1.mpr ⟨hμn, hηn, hξn⟩) ▸ hPrC,
        fun hμn hηn hξn => ((hSpec.2 n hn).2.2.2.mpr ⟨hμn, hηn, hξn⟩) ▸ hPrC⟩
  have hFunc : ZFSet.IsFunc (triples M)
      (TransitiveModel.funsIn M ZFSet.omega.{u} ZFSet.omega.{u}) (codeMap M A) := by
    refine ⟨ZFSet.sep_subset, fun t ht => ?_⟩
    obtain ⟨ξ, hξ, η, hη, μ, hμ, rfl, h1, h2⟩ := mem_triples.mp ht
    have hCodeIn := (tripleCode_mem_and_spec hAM hξ hη hμ).1
    refine ⟨tripleCode A ξ η μ,
      ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hCodeIn⟩, _, ht, _, hCodeIn, rfl,
        ξ, hξ, η, hη, μ, hμ, rfl, rfl⟩,
      fun f' hf' => ?_⟩
    obtain ⟨_, _, _, _, _, hEq, ξ', _, η', _, μ', _, htEq, hf'Eq⟩ := ZFSet.mem_sep.mp hf'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp htEq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
    exact hf'Eq
  refine ⟨hMapM, ⟨hFunc, fun t₁ ht₁ t₂ ht₂ f _ h1 h2 => ?_⟩, fun ξ hξ η hη μ hμ h1 h2 => ?_⟩
  · obtain ⟨_, _, _, _, _, hEq1, ξ₁, hξ₁, η₁, hη₁, μ₁, hμ₁, ht₁Eq, hf1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
    obtain ⟨_, _, _, _, _, hEq2, ξ₂, hξ₂, η₂, hη₂, μ₂, hμ₂, ht₂Eq, hf2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq2
    obtain ⟨ξ₁', _, η₁', _, μ₁', _, ht₁', h1a, h1b⟩ := mem_triples.mp ht₁
    obtain ⟨h01, rfl⟩ := ZFSet.pair_inj.mp (ht₁Eq.symm.trans ht₁')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h01
    obtain ⟨ξ₂', _, η₂', _, μ₂', _, ht₂', h2a, h2b⟩ := mem_triples.mp ht₂
    obtain ⟨h02, rfl⟩ := ZFSet.pair_inj.mp (ht₂Eq.symm.trans ht₂')
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h02
    obtain ⟨rfl, rfl, rfl⟩ := tripleCode_inj hAM hATower hξ₁ hη₁ hμ₁ h1a h1b
      hξ₂ hη₂ hμ₂ h2a h2b (hf1.symm.trans hf2)
    rw [ht₁Eq, ht₂Eq]
  · have ht : ZFSet.pair (ZFSet.pair ξ η) μ ∈ triples M :=
      mem_triples.mpr ⟨ξ, hξ, η, hη, μ, hμ, rfl, h1, h2⟩
    have hCodeIn := (tripleCode_mem_and_spec hAM hξ hη hμ).1
    exact apply_eq_of_mem (isFunction_of_isFunc hFunc)
      (ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨ht, hCodeIn⟩, _, ht, _, hCodeIn, rfl,
        ξ, hξ, η, hη, μ, hμ, rfl, rfl⟩)

end TopologyByExample.Forcing.NSVColouring
