/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Restrict
public import TopologyByExample.Forcing.Laver.InitialSuccessors
public import TopologyByExample.Forcing.Laver.Trees
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition
public import TopologyByExample.Forcing.Sequence.Append

/-!
# Fusion for Laver forcing

The orders `≤ₙ` on Laver trees, and the fusion of a sequence of trees.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.Forcing

universe u

variable {M : Set ZFSet.{u}} [TransitiveModel M]

section

/-- `LaverLeAt M n T' T`: `T' ≤_n T` in Laver forcing — `T' ⊆ T` share the same stem `s` and
`KeepNodes T s n ⊆ T'`. -/
def LaverLeAt (M : Set ZFSet.{u}) (n T' T : ZFSet.{u}) : Prop :=
  IsLaverTree M T' ∧ IsLaverTree M T ∧ T' ⊆ T ∧
  ∃ s, IsLaverStem T s ∧ IsLaverStem T' s ∧ KeepNodes T s n ⊆ T'

omit [TransitiveModel M] in
theorem LaverLeAt.refl {n T : ZFSet.{u}} (hT : IsLaverTree M T) : LaverLeAt M n T T :=
  let ⟨s, hs⟩ := hT.2.2.2
  ⟨hT, hT, fun _ h => h, s, hs, hs, KeepNodes.subset T s n⟩

omit [TransitiveModel M] in
theorem LaverLeAt.trans {n T₂ T₁ T₀ : ZFSet.{u}} (hnW : n ∈ ZFSet.omega.{u})
    (h21 : LaverLeAt M n T₂ T₁) (h10 : LaverLeAt M n T₁ T₀) : LaverLeAt M n T₂ T₀ := by
  obtain ⟨hT₂, hT₁, hSub21, s₁, hs₁, hs₂, hKeep21⟩ := h21
  obtain ⟨_, hT₀, hSub10, s₀, hs₀, hs₁', hKeep10⟩ := h10
  have hsEq : s₁ = s₀ := hs₁.unique hT₁.2.1 hs₁'
  subst hsEq
  have hEq := KeepNodes.eq_of_le hT₁ hT₀ hSub10 hs₀ hnW hKeep10
  exact ⟨hT₂, hT₀, fun _ h => hSub10 (hSub21 h), s₁, hs₀, hs₂, hEq ▸ hKeep21⟩

omit [TransitiveModel M] in
theorem LaverLeAt.mono {m n T' T : ZFSet.{u}} (hmW : m ∈ ZFSet.omega.{u})
    (hnW : n ∈ ZFSet.omega.{u}) (hmn : m ⊆ n) (h : LaverLeAt M n T' T) : LaverLeAt M m T' T := by
  obtain ⟨hT', hT, hSub, s, hs, hs', hKeep⟩ := h
  exact ⟨hT', hT, hSub, s, hs, hs', fun t ht => hKeep (KeepNodes.mono hT hs hmW hnW hmn ht)⟩

/-- The order `≤_n` on `laverP M` as a set of pairs. -/
noncomputable def laverLeAtSet (M : Set ZFSet.{u}) [TransitiveModel M] (n : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ T' T, pr = ZFSet.pair T' T ∧ LaverLeAt M n T' T)
    (ZFSet.prod (laverP M) (laverP M))

/-- The full function `ω → 𝒫^M(P × P)` mapping `n ↦ laverLeAtSet M n`. -/
noncomputable def laverLeSeq (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun pr => ∃ n ∈ ZFSet.omega.{u},
      ∃ R ∈ TransitiveModel.powersetIn M (ZFSet.prod (laverP M) (laverP M)),
        pr = ZFSet.pair n R ∧ R = laverLeAtSet M n)
    (ZFSet.prod ZFSet.omega.{u}
      (TransitiveModel.powersetIn M (ZFSet.prod (laverP M) (laverP M))))

theorem laverLeAt_iff_pureDelta0 {n T' T : ZFSet.{u}}
    (hT' : T' ∈ laverP M) (hT : T ∈ laverP M) :
    (T' ⊆ T ∧ ∃ s ∈ T,
      (s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧
        ∀ t ∈ T, s ⊆ t → ∀ N ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, N ∈ k ∧
          ∃ u ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
            (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
      (s ∈ T' ∧ (∀ t ∈ T', t ⊆ s ∨ s ⊆ t) ∧
        ∀ t ∈ T', s ⊆ t → ∀ N ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, N ∈ k ∧
          ∃ u ∈ T', ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
            (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
      ∀ t ∈ T, (t ∈ T ∧ s ⊆ t ∧
        (∃ d ∈ ZFSet.omega.{u}, (d ∈ n ∨ d = n) ∧
          (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d)) ∧
        ∀ m ∈ dom t, (∀ a ∈ dom s, a ∈ m) →
          ∃ u ∈ T, u = restrict t m ∧
            ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair m k ∈ t ∧
              ∃ f ∈ finSeqs ZFSet.omega.{u},
                (ZFSet.IsFunc n ZFSet.omega.{u} f ∧
                  (∀ i ∈ n, ∀ k' ∈ ZFSet.omega.{u}, ZFSet.pair i k' ∈ f →
                    ∃ v ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom u) ∧ (∀ a ∈ dom u, a ∈ d) ∧
                      (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧ ZFSet.pair d k' ∈ v ∧ u ⊆ v) ∧
                  (∀ i ∈ n, ∀ j ∈ n, i ∈ j → ∀ ki ∈ ZFSet.omega.{u}, ZFSet.pair i ki ∈ f →
                    ∀ kj ∈ ZFSet.omega.{u}, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
                  (∀ i ∈ n, ∀ ki ∈ ZFSet.omega.{u}, ZFSet.pair i ki ∈ f →
                    ∀ k' ∈ ki, (∃ v ∈ T, ∃ d ∈ ZFSet.omega.{u}, (∀ a ∈ d, a ∈ dom u) ∧
                        (∀ a ∈ dom u, a ∈ d) ∧
                        (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧ ZFSet.pair d k' ∈ v ∧ u ⊆ v) →
                      ∃ j ∈ i, ZFSet.pair j k' ∈ f)) ∧
                ∃ i ∈ n, ZFSet.pair i k ∈ f) → t ∈ T') ↔
    LaverLeAt M n T' T := by
  have hLT' := mem_laverP.mp hT'
  have hLT := mem_laverP.mp hT
  unfold LaverLeAt
  rw [and_iff_right hLT', and_iff_right hLT]
  refine and_congr_right fun _ => ?_
  constructor
  · rintro ⟨s, _, hs1, hs2, hKeep⟩
    refine ⟨s, (isLaverStem_iff_pureDelta0 hLT.2.1).mp hs1,
      (isLaverStem_iff_pureDelta0 hLT'.2.1).mp hs2, fun t ht => ?_⟩
    exact hKeep t (KeepNodes.subset T s n ht) ((mem_keepNodes_iff_pureDelta0 hLT).mpr ht)
  · rintro ⟨s, hs1, hs2, hKeep⟩
    refine ⟨s, hs1.1, (isLaverStem_iff_pureDelta0 hLT.2.1).mpr hs1,
      (isLaverStem_iff_pureDelta0 hLT'.2.1).mpr hs2, fun t _ htRaw => ?_⟩
    exact hKeep ((mem_keepNodes_iff_pureDelta0 hLT).mp htRaw)

theorem laverLeAtSet_mem {n : ZFSet.{u}} (hnM : n ∈ M) : laverLeAtSet M n ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  -- Indices for `bex_pair 0`: `0 = T, 1 = T', 2 = pr, 3 = fs, 4 = ω, 5 = n`
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ T' T, ρ 0 = ZFSet.pair T' T ∧
        T' ⊆ T ∧ ∃ s ∈ T,
          (s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧
            ∀ t ∈ T, s ⊆ t → ∀ N ∈ ρ 2, ∃ k ∈ ρ 2, N ∈ k ∧
              ∃ u ∈ T, ∃ d ∈ ρ 2, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
                (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
          (s ∈ T' ∧ (∀ t ∈ T', t ⊆ s ∨ s ⊆ t) ∧
            ∀ t ∈ T', s ⊆ t → ∀ N ∈ ρ 2, ∃ k ∈ ρ 2, N ∈ k ∧
              ∃ u ∈ T', ∃ d ∈ ρ 2, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
                (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
          ∀ t ∈ T, (t ∈ T ∧ s ⊆ t ∧
            (∃ d ∈ ρ 2, (d ∈ ρ 3 ∨ d = ρ 3) ∧
              (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d)) ∧
            ∀ m ∈ dom t, (∀ a ∈ dom s, a ∈ m) →
              ∃ u ∈ T, u = restrict t m ∧
                ∃ k ∈ ρ 2, ZFSet.pair m k ∈ t ∧
                  ∃ f ∈ ρ 1,
                    (ZFSet.IsFunc (ρ 3) (ρ 2) f ∧
                      (∀ i ∈ ρ 3, ∀ k' ∈ ρ 2, ZFSet.pair i k' ∈ f →
                        ∃ v ∈ T, ∃ d ∈ ρ 2, (∀ a ∈ d, a ∈ dom u) ∧ (∀ a ∈ dom u, a ∈ d) ∧
                          (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧
                          ZFSet.pair d k' ∈ v ∧ u ⊆ v) ∧
                      (∀ i ∈ ρ 3, ∀ j ∈ ρ 3, i ∈ j → ∀ ki ∈ ρ 2, ZFSet.pair i ki ∈ f →
                        ∀ kj ∈ ρ 2, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
                      (∀ i ∈ ρ 3, ∀ ki ∈ ρ 2, ZFSet.pair i ki ∈ f →
                        ∀ k' ∈ ki, (∃ v ∈ T, ∃ d ∈ ρ 2, (∀ a ∈ d, a ∈ dom u) ∧
                            (∀ a ∈ dom u, a ∈ d) ∧
                            (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧
                            ZFSet.pair d k' ∈ v ∧ u ⊆ v) →
                          ∃ j ∈ i, ZFSet.pair j k' ∈ f)) ∧
                    ∃ i ∈ ρ 3, ZFSet.pair i k ∈ f) → t ∈ T') :=
    PureDelta0.bex_pair 0 ((PureDelta0.subset 1 0).and
      (PureDelta0.bex 0 ((pureDelta0_isLaverStem 5 1 0).and
        ((pureDelta0_isLaverStem 5 2 0).and
          (PureDelta0.ball 1 ((pureDelta0_mem_keepNodes 5 6 2 1 7 0).imp
            (PureDelta0.mem 0 3)))))))
  have hD1 := hRaw.toDefinable1 (M := M) [finSeqs ZFSet.omega.{u}, ZFSet.omega.{u}, n]
    (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
  have hEq : laverLeAtSet M n = ZFSet.sep (fun pr =>
      ∃ T' T, pr = ZFSet.pair T' T ∧ T' ∈ laverP M ∧ T ∈ laverP M ∧ LaverLeAt M n T' T)
      (ZFSet.prod (laverP M) (laverP M)) := by
    ext pr; simp only [laverLeAtSet, ZFSet.mem_sep]
    refine and_congr_right fun hpr => exists_congr fun T' => exists_congr fun T =>
      and_congr_right fun heq => ?_
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (heq ▸ hpr)
    exact ⟨fun h => ⟨h1, h2, h⟩, fun h => h.2.2⟩
  rw [hEq]
  refine TransitiveModel.sep_mem_of_definable
    (hD1.and (Delta0Pred.mem_const (TransitiveModel.prod_mem laverP_mem laverP_mem) 0).toDefinable
      |>.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem laverP_mem laverP_mem)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  constructor
  · rintro ⟨⟨T', T, heq, hBody⟩, hpr⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (heq ▸ hpr)
    exact ⟨T', T, heq, h1, h2, (laverLeAt_iff_pureDelta0 h1 h2).mp hBody⟩
  · rintro ⟨T', T, heq, h1, h2, hLe⟩
    exact ⟨⟨T', T, heq, (laverLeAt_iff_pureDelta0 h1 h2).mpr hLe⟩,
      heq ▸ ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩⟩

theorem laverLeSeq_mem : laverLeSeq M ∈ M := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ M := finSeqs_mem_of_mem hW
  have hPP : ZFSet.prod (laverP M) (laverP M) ∈ M :=
    TransitiveModel.prod_mem laverP_mem laverP_mem
  have hPowPP : TransitiveModel.powersetIn M (ZFSet.prod (laverP M) (laverP M)) ∈ M :=
    TransitiveModel.powersetIn_mem hPP
  -- Indices for `bex_pair 0`: `0 = R, 1 = n, 2 = pr, 3 = PP, 4 = fs, 5 = ω`
  -- Inside `ball 3 (p ∈ PP)`: `0 = p, 1 = R, 2 = n, 3 = pr, 4 = PP, 5 = fs, 6 = ω`
  -- Inside `bex_pair 0`: `0 = T, 1 = T', 2 = p, 3 = R, 4 = n, 5 = pr, 6 = PP, 7 = fs, 8 = ω`
  have hBody : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ T' T, ρ 0 = ZFSet.pair T' T ∧
        T' ⊆ T ∧ ∃ s ∈ T,
          (s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧
            ∀ t ∈ T, s ⊆ t → ∀ N ∈ ρ 6, ∃ k ∈ ρ 6, N ∈ k ∧
              ∃ u ∈ T, ∃ d ∈ ρ 6, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
                (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
          (s ∈ T' ∧ (∀ t ∈ T', t ⊆ s ∨ s ⊆ t) ∧
            ∀ t ∈ T', s ⊆ t → ∀ N ∈ ρ 6, ∃ k ∈ ρ 6, N ∈ k ∧
              ∃ u ∈ T', ∃ d ∈ ρ 6, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
                (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
          ∀ t ∈ T, (t ∈ T ∧ s ⊆ t ∧
            (∃ d ∈ ρ 6, (d ∈ ρ 2 ∨ d = ρ 2) ∧
              (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d)) ∧
            ∀ m ∈ dom t, (∀ a ∈ dom s, a ∈ m) →
              ∃ u ∈ T, u = restrict t m ∧
                ∃ k ∈ ρ 6, ZFSet.pair m k ∈ t ∧
                  ∃ f ∈ ρ 5,
                    (ZFSet.IsFunc (ρ 2) (ρ 6) f ∧
                      (∀ i ∈ ρ 2, ∀ k' ∈ ρ 6, ZFSet.pair i k' ∈ f →
                        ∃ v ∈ T, ∃ d ∈ ρ 6, (∀ a ∈ d, a ∈ dom u) ∧ (∀ a ∈ dom u, a ∈ d) ∧
                          (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧
                          ZFSet.pair d k' ∈ v ∧ u ⊆ v) ∧
                      (∀ i ∈ ρ 2, ∀ j ∈ ρ 2, i ∈ j → ∀ ki ∈ ρ 6, ZFSet.pair i ki ∈ f →
                        ∀ kj ∈ ρ 6, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
                      (∀ i ∈ ρ 2, ∀ ki ∈ ρ 6, ZFSet.pair i ki ∈ f →
                        ∀ k' ∈ ki, (∃ v ∈ T, ∃ d ∈ ρ 6, (∀ a ∈ d, a ∈ dom u) ∧
                            (∀ a ∈ dom u, a ∈ d) ∧
                            (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧
                            ZFSet.pair d k' ∈ v ∧ u ⊆ v) →
                          ∃ j ∈ i, ZFSet.pair j k' ∈ f)) ∧
                    ∃ i ∈ ρ 2, ZFSet.pair i k ∈ f) → t ∈ T') :=
    PureDelta0.bex_pair 0 ((PureDelta0.subset 1 0).and
      (PureDelta0.bex 0 ((pureDelta0_isLaverStem 9 1 0).and
        ((pureDelta0_isLaverStem 9 2 0).and
          (PureDelta0.ball 1 ((pureDelta0_mem_keepNodes 9 10 2 1 6 0).imp
            (PureDelta0.mem 0 3)))))))
  -- Indices for `hRaw`: `0 = pr, 1 = PP, 2 = fs, 3 = ω, 4 = PowPP`
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∃ n R, ρ 0 = ZFSet.pair n R ∧ n ∈ ρ 3 ∧ R ∈ ρ 4 ∧
        R ⊆ ρ 1 ∧ ∀ p ∈ ρ 1, (p ∈ R ↔
          ∃ T' T, p = ZFSet.pair T' T ∧
            T' ⊆ T ∧ ∃ s ∈ T,
              (s ∈ T ∧ (∀ t ∈ T, t ⊆ s ∨ s ⊆ t) ∧
                ∀ t ∈ T, s ⊆ t → ∀ N ∈ ρ 3, ∃ k ∈ ρ 3, N ∈ k ∧
                  ∃ u ∈ T, ∃ d ∈ ρ 3, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
                    (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
              (s ∈ T' ∧ (∀ t ∈ T', t ⊆ s ∨ s ⊆ t) ∧
                ∀ t ∈ T', s ⊆ t → ∀ N ∈ ρ 3, ∃ k ∈ ρ 3, N ∈ k ∧
                  ∃ u ∈ T', ∃ d ∈ ρ 3, (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d) ∧
                    (∀ x ∈ u, x = ZFSet.pair d k ∨ x ∈ t) ∧ ZFSet.pair d k ∈ u ∧ t ⊆ u) ∧
              ∀ t ∈ T, (t ∈ T ∧ s ⊆ t ∧
                (∃ d ∈ ρ 3, (d ∈ n ∨ d = n) ∧
                  (∀ a ∈ d, a ∈ dom t) ∧ (∀ a ∈ dom t, a ∈ d)) ∧
                ∀ m ∈ dom t, (∀ a ∈ dom s, a ∈ m) →
                  ∃ u ∈ T, u = restrict t m ∧
                    ∃ k ∈ ρ 3, ZFSet.pair m k ∈ t ∧
                      ∃ f ∈ ρ 2,
                        (ZFSet.IsFunc n (ρ 3) f ∧
                          (∀ i ∈ n, ∀ k' ∈ ρ 3, ZFSet.pair i k' ∈ f →
                            ∃ v ∈ T, ∃ d ∈ ρ 3, (∀ a ∈ d, a ∈ dom u) ∧ (∀ a ∈ dom u, a ∈ d) ∧
                              (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧
                              ZFSet.pair d k' ∈ v ∧ u ⊆ v) ∧
                          (∀ i ∈ n, ∀ j ∈ n, i ∈ j → ∀ ki ∈ ρ 3, ZFSet.pair i ki ∈ f →
                            ∀ kj ∈ ρ 3, ZFSet.pair j kj ∈ f → ki ∈ kj) ∧
                          (∀ i ∈ n, ∀ ki ∈ ρ 3, ZFSet.pair i ki ∈ f →
                            ∀ k' ∈ ki, (∃ v ∈ T, ∃ d ∈ ρ 3, (∀ a ∈ d, a ∈ dom u) ∧
                                (∀ a ∈ dom u, a ∈ d) ∧
                                (∀ x ∈ v, x = ZFSet.pair d k' ∨ x ∈ u) ∧
                                ZFSet.pair d k' ∈ v ∧ u ⊆ v) →
                              ∃ j ∈ i, ZFSet.pair j k' ∈ f)) ∧
                        ∃ i ∈ n, ZFSet.pair i k ∈ f) → t ∈ T')) :=
    PureDelta0.bex_pair 0 ((PureDelta0.mem 1 5).and ((PureDelta0.mem 0 6).and
      ((PureDelta0.subset 0 3).and (PureDelta0.ball 3 ((PureDelta0.mem 0 1).iff hBody)))))
  have hD1 := hRaw.toDefinable1 (M := M)
    [ZFSet.prod (laverP M) (laverP M), finSeqs ZFSet.omega.{u}, ZFSet.omega.{u},
     TransitiveModel.powersetIn M (ZFSet.prod (laverP M) (laverP M))] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
  refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_)
    (TransitiveModel.prod_mem hW hPowPP)
  simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
  constructor
  · rintro ⟨n, R, heq, hnW, hRPow, hRSub, hRiff⟩
    refine ⟨n, hnW, R, hRPow, heq, ZFSet.ext fun p => ?_⟩
    rw [laverLeAtSet, ZFSet.mem_sep]
    constructor
    · intro hpR
      have hpPP : p ∈ ZFSet.prod (laverP M) (laverP M) := hRSub hpR
      obtain ⟨T', T, hpEq, hB⟩ := (hRiff p hpPP).mp hpR
      obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hpEq ▸ hpPP)
      exact ⟨hpPP, T', T, hpEq, (laverLeAt_iff_pureDelta0 h1 h2).mp hB⟩
    · rintro ⟨hpPP, T', T, hpEq, hLe⟩
      obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hpEq ▸ hpPP)
      exact (hRiff p hpPP).mpr ⟨T', T, hpEq, (laverLeAt_iff_pureDelta0 h1 h2).mpr hLe⟩
  · rintro ⟨n, hnW, R, hRPow, heq, rfl⟩
    refine ⟨n, laverLeAtSet M n, heq, hnW, hRPow, ZFSet.sep_subset, fun p hpPP => ?_⟩
    rw [laverLeAtSet, ZFSet.mem_sep, and_iff_right hpPP]
    refine exists_congr fun T' => exists_congr fun T => and_congr_right fun hpEq => ?_
    obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (hpEq ▸ hpPP)
    exact (laverLeAt_iff_pureDelta0 h1 h2).symm

theorem laverLeSeq_isFunction : IsFunction (laverLeSeq M) ∧ dom (laverLeSeq M) = ZFSet.omega.{u} ∧
    ∀ n ∈ ZFSet.omega.{u}, apply (laverLeSeq M) n = laverLeAtSet M n := by
  have hTrans := TransitiveModel.trans (M := M)
  have hPP := TransitiveModel.prod_mem (M := M) laverP_mem laverP_mem
  have hFn : IsFunction (laverLeSeq M) := by
    refine ⟨fun pr hpr => ?_, fun n R₁ R₂ h1 h2 => ?_⟩
    · obtain ⟨_, n, _, R, _, rfl, _⟩ := ZFSet.mem_sep.mp hpr; exact ⟨n, R, rfl⟩
    · obtain ⟨_, n1, _, R1, _, heq1, hR1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1
      obtain ⟨_, n2, _, R2, _, heq2, hR2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq2
      rw [hR1, hR2]
  have hPair : ∀ n ∈ ZFSet.omega.{u}, ZFSet.pair n (laverLeAtSet M n) ∈ laverLeSeq M := by
    intro n hnW
    have hRM : laverLeAtSet M n ∈ M := laverLeAtSet_mem (hTrans TransitiveModel.omega_mem hnW)
    have hRPow : laverLeAtSet M n ∈
        TransitiveModel.powersetIn M (ZFSet.prod (laverP M) (laverP M)) :=
      (TransitiveModel.mem_powersetIn hPP).mpr ⟨hRM, ZFSet.sep_subset⟩
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hnW, hRPow⟩,
      n, hnW, laverLeAtSet M n, hRPow, rfl, rfl⟩
  have hDom : dom (laverLeSeq M) = ZFSet.omega.{u} := by
    ext n; rw [mem_dom]; constructor
    · rintro ⟨R, hR⟩
      obtain ⟨_, n', hn', _, _, heq, _⟩ := ZFSet.mem_sep.mp hR
      exact (ZFSet.pair_inj.mp heq).1 ▸ hn'
    · intro hn; exact ⟨laverLeAtSet M n, hPair n hn⟩
  exact ⟨hFn, hDom, fun n hn => apply_eq_of_mem hFn (hPair n hn)⟩

theorem pair_mem_laverLeAtSet {n T' T : ZFSet.{u}} :
    ZFSet.pair T' T ∈ laverLeAtSet M n ↔ LaverLeAt M n T' T := by
  unfold laverLeAtSet
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod, mem_laverP, mem_laverP]
  constructor
  · rintro ⟨_, a, b, heq, hLe⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact hLe
  · intro hLe
    exact ⟨⟨hLe.1, hLe.2.1⟩, T', T, rfl, hLe⟩

/-- Any sequence `T_0 ≥_0 T_1 ≥_1 T_2 ≥_2 ...` in `M` has a fusion lower bound `T_∞ = ⋂_n T_n ∈
laverP M` with `T_∞ ≤_n T_n` for all `n ∈ ω`. -/
theorem laver_fusion {seq : ZFSet.{u}} (hseqM : seq ∈ M)
    (hseqF : ZFSet.IsFunc ZFSet.omega.{u} (laverP M) seq)
    (hDesc : ∀ n ∈ ZFSet.omega.{u},
      LaverLeAt M n (apply seq (insert n n)) (apply seq n)) :
    ∃ Tinf ∈ laverP M, ∀ n ∈ ZFSet.omega.{u}, LaverLeAt M n Tinf (apply seq n) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hT0 : IsLaverTree M (apply seq (zfNat.{u} 0)) :=
    mem_laverP.mp (apply_mem_codomain hseqF ZFSet.omega_zero)
  obtain ⟨s, hs0⟩ := hT0.2.2.2
  have hTn : ∀ m : ℕ, IsLaverTree M (apply seq (zfNat.{u} m)) ∧
      IsLaverStem (apply seq (zfNat.{u} m)) s := by
    intro m; induction m with
    | zero => exact ⟨hT0, hs0⟩
    | succ k ih =>
      obtain ⟨_, _, _, s', hs', hs'1, _⟩ := hDesc (zfNat k) (zfNat_mem_omega k)
      have heq : s' = s := hs'.unique ih.1.2.1 ih.2
      exact ⟨mem_laverP.mp (apply_mem_codomain hseqF (zfNat_mem_omega (k + 1))), heq ▸ hs'1⟩
  have hLeStep : ∀ n j : ℕ, n ≤ j →
      LaverLeAt M (zfNat.{u} n) (apply seq (zfNat.{u} j)) (apply seq (zfNat.{u} n)) := by
    intro n j hnj
    induction j with
    | zero =>
      have hn0 : n = 0 := Nat.eq_zero_of_le_zero hnj
      subst hn0; exact LaverLeAt.refl (hTn 0).1
    | succ k ih =>
      rcases Nat.eq_or_lt_of_le hnj with rfl | hlt
      · exact LaverLeAt.refl (hTn (k + 1)).1
      · have hnk : n ≤ k := Nat.le_of_lt_succ hlt
        have hSub : zfNat.{u} n ⊆ zfNat.{u} k := zfNat_subset_iff.mpr hnk
        have hStep : LaverLeAt M (zfNat.{u} n) (apply seq (zfNat.{u} (k + 1)))
            (apply seq (zfNat.{u} k)) :=
          (hDesc (zfNat k) (zfNat_mem_omega k)).mono (zfNat_mem_omega n) (zfNat_mem_omega k) hSub
        exact hStep.trans (zfNat_mem_omega n) (ih hnk)
  have hSubAll : ∀ i j : ℕ, i ≤ j → apply seq (zfNat.{u} j) ⊆ apply seq (zfNat.{u} i) :=
    fun i j hij => (hLeStep i j hij).2.2.1
  -- Define `Tinf = ⋂_{n ∈ ω} apply seq n`.
  let Tinf := ZFSet.sep (fun t => ∀ n ∈ ZFSet.omega.{u}, ∀ T ∈ ran seq,
      ZFSet.pair n T ∈ seq → t ∈ T) (apply seq (zfNat.{u} 0))
  have hTinfM : Tinf ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∀ n ∈ ρ 1, ∀ T ∈ ran (ρ 2), ZFSet.pair n T ∈ ρ 2 → ρ 0 ∈ T) :=
      PureDelta0.ball 1 (PureDelta0.ball_ran 3 ((PureDelta0.pair_mem 1 0 4).imp
        (PureDelta0.mem 2 0)))
    have hD1 := hRaw.toDefinable1 (M := M) [ZFSet.omega.{u}, seq] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hT0.1
  have hMemTinf : ∀ t, t ∈ Tinf ↔ ∀ m : ℕ, t ∈ apply seq (zfNat.{u} m) := by
    intro t; simp only [Tinf, ZFSet.mem_sep]
    constructor
    · rintro ⟨_, hall⟩ m
      have hp := pair_apply_mem (isFunction_of_isFunc hseqF)
        ((dom_eq_of_isFunc hseqF).symm ▸ zfNat_mem_omega m)
      exact hall (zfNat m) (zfNat_mem_omega m) _ (mem_ran.mpr ⟨zfNat m, hp⟩) hp
    · intro hall
      refine ⟨hall 0, fun n hn T _ hnT => ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
      have hTEq : T = apply seq (zfNat.{u} m) :=
        (apply_eq_of_mem (isFunction_of_isFunc hseqF) hnT).symm
      exact hTEq ▸ hall m
  have hKeepInTinf : ∀ m : ℕ, KeepNodes (apply seq (zfNat.{u} m)) s (zfNat.{u} m) ⊆ Tinf := by
    intro m t ht
    rw [hMemTinf]; intro j
    by_cases hmj : m ≤ j
    · obtain ⟨_, _, _, s', hs', _, hK⟩ := hLeStep m j hmj
      have hsEq : s' = s := hs'.unique (hTn m).1.2.1 (hTn m).2
      exact hK (hsEq.symm ▸ ht)
    · exact hSubAll j m (Nat.le_of_not_le hmj) (KeepNodes.subset _ s _ ht)
  have hStemInf : IsLaverStem Tinf s := by
    refine ⟨(hMemTinf s).mpr (fun m => (hTn m).2.1),
      fun t ht => hs0.2.1 t ((hMemTinf t).mp ht 0), fun t ht hst M_bd hMW => ?_⟩
    have htFin := hT0.2.1 ((hMemTinf t).mp ht 0)
    obtain ⟨dt, hdt⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega htFin)
    obtain ⟨Mb, rfl⟩ := mem_omega_iff.mp hMW
    -- Find `N : ℕ` strictly larger than `dt`, `Mb + 1`, and every `apply t i` (`i < dt`).
    have hMaxBound : ∃ B : ℕ, ∀ i : ℕ, i < dt → apply t (zfNat.{u} i) ∈ zfNat.{u} B := by
      have aux : ∀ d : ℕ, (∀ i : ℕ, i < d → zfNat.{u} i ∈ dom t) →
          ∃ B : ℕ, ∀ i : ℕ, i < d → apply t (zfNat.{u} i) ∈ zfNat.{u} B := by
        intro d; induction d with
        | zero => intro _; exact ⟨0, fun _ h => (Nat.not_lt_zero _ h).elim⟩
        | succ k ih =>
          intro hdom
          obtain ⟨B, hB⟩ := ih fun i hi => hdom i (Nat.lt_succ_of_lt hi)
          have hkIn : zfNat.{u} k ∈ dom t := hdom k (Nat.lt_succ_self k)
          obtain ⟨val, hval⟩ := mem_omega_iff.mp (finSeqs_apply_mem_omega htFin hkIn)
          refine ⟨max B (val + 1), fun i hi => ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
          · exact zfNat_subset_iff.mpr (Nat.le_max_left B (val + 1)) (hB i hlt)
          · rw [hval]
            exact zfNat_mem_iff.mpr (Nat.lt_of_lt_of_le (Nat.lt_succ_self val)
              (Nat.le_max_right B (val + 1)))
      exact aux dt fun i hi => hdt.symm ▸ zfNat_mem_iff.mpr hi
    obtain ⟨B, hB⟩ := hMaxBound
    let N := max (max (dt + 1) (Mb + 2)) (B + 1)
    have hdtN : dt < N :=
      Nat.lt_of_lt_of_le (Nat.lt_succ_self dt)
        (Nat.le_trans (Nat.le_max_left _ _) (Nat.le_max_left _ _))
    have hMbN : Mb + 1 < N :=
      Nat.lt_of_lt_of_le (Nat.lt_succ_self (Mb + 1))
        (Nat.le_trans (Nat.le_max_right _ _) (Nat.le_max_left _ _))
    have hBN : B ≤ N :=
      Nat.le_trans (Nat.le_succ B) (Nat.le_max_right _ _)
    have htKeepN : t ∈ KeepNodes (apply seq (zfNat.{u} N)) s (zfNat.{u} N) := by
      refine ZFSet.mem_sep.mpr ⟨(hMemTinf t).mp ht N, hst,
        hdt.symm ▸ zfNat_mem_iff.mpr (Nat.lt_succ_of_lt hdtN), fun m hm hsm => ?_⟩
      obtain ⟨i, rfl⟩ := mem_omega_iff.mp
        (isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega htFin) hm)
      have hidt : i < dt := zfNat_mem_iff.mp (hdt ▸ hm)
      have hAppLt : apply t (zfNat.{u} i) ∈ zfNat.{u} N :=
        zfNat_subset_iff.mpr hBN (hB i hidt)
      have hResT : restrict t (zfNat.{u} i) ∈ apply seq (zfNat.{u} N) :=
        (hTn N).1.2.2.1 t ((hMemTinf t).mp ht N) (zfNat i) hm
      have hsRes : s ⊆ restrict t (zfNat.{u} i) := fun pr hpr => by
        obtain ⟨a, b, rfl⟩ := (finSeqs_isFunction (hT0.2.1 hs0.1)).1 pr hpr
        exact pair_mem_restrict.mpr ⟨hst hpr, hsm (mem_dom.mpr ⟨b, hpr⟩)⟩
      have hSnT : snoc (restrict t (zfNat.{u} i)) (apply t (zfNat.{u} i)) ∈
          apply seq (zfNat.{u} N) := by
        rw [← restrict_succ_eq_snoc htFin hm]
        have hSub : insert (zfNat.{u} i) (zfNat.{u} i) ⊆ dom t := by
          rw [hdt]; exact zfNat_subset_iff.mpr hidt
        exact (hTn N).1.prefix_mem ((hMemTinf t).mp ht N)
          (restrict_mem_finSeqs htFin hSub (zfNat_mem_omega (i + 1))) ZFSet.sep_subset
      exact FirstK.of_lt (hTn N).2 hResT hsRes (zfNat_mem_omega N) hAppLt hSnT
    obtain ⟨f, hfFin, hf⟩ := exists_isInitialSuccs (hTn N).2 ((hMemTinf t).mp ht N) hst N
    have hMb1In : zfNat.{u} (Mb + 1) ∈ zfNat.{u} N := zfNat_mem_iff.mpr hMbN
    let k := apply f (zfNat.{u} (Mb + 1))
    have hkW : k ∈ ZFSet.omega.{u} := apply_mem_codomain hf.1 hMb1In
    have hGe : zfNat.{u} (Mb + 1) ⊆ k := hf.ge_index (zfNat_mem_omega N) (Mb + 1) hMb1In
    have hMbK : zfNat.{u} Mb ∈ k := hGe (ZFSet.mem_insert _ _)
    have hkFK : FirstK (apply seq (zfNat.{u} N)) t (zfNat.{u} N) k :=
      ⟨f, hfFin, hf, zfNat (Mb + 1), hMb1In,
        pair_apply_mem (isFunction_of_isFunc hf.1) ((dom_eq_of_isFunc hf.1).symm ▸ hMb1In)⟩
    have hSnKeep : snoc t k ∈ KeepNodes (apply seq (zfNat.{u} N)) s (zfNat.{u} N) :=
      KeepNodes.snoc_mem (hTn N).1 (zfNat_mem_omega N) htKeepN
        (hdt.symm ▸ zfNat_mem_iff.mpr hdtN) hkFK
    exact ⟨k, hkW, hMbK, hKeepInTinf N hSnKeep⟩
  have hTinfTree : IsLaverTree M Tinf :=
    ⟨hTinfM, fun t ht => hT0.2.1 ((hMemTinf t).mp ht 0),
     fun t ht m hm => (hMemTinf _).mpr fun k => (hTn k).1.2.2.1 t ((hMemTinf t).mp ht k) m hm,
     s, hStemInf⟩
  refine ⟨Tinf, mem_laverP.mpr hTinfTree, fun n hnW => ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hnW
  exact ⟨hTinfTree, (hTn m).1, fun t ht => (hMemTinf t).mp ht m,
    s, (hTn m).2, hStemInf, hKeepInTinf m⟩

end

end TopologyByExample.Forcing
