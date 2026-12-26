/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LongMixedTower.WideStages
public import TopologyByExample.Forcing.CompactnessFails.WideBook
import TopologyByExample.Forcing.Examples.NSVGammaNDefs
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.Examples.NSVGammaNDefs

/-!
# Listing the names of small relations

In an iteration of length `ω₂` with iterands on `ω₂`, consider the names for relations which are
forced to be contained in `ω₁ × ω₁`. If `2^ℵ₁ = ℵ₂` then there are only `ℵ₂` of them, and there is a
sequence of length `ω₂` in which each of them occurs cofinally often. Every relation on `ω₁` in the
final model has such a name.

The proofs are adapted from `TopologyByExample.Forcing.Examples.NSVGammaNDefs`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A set of size at most `ℵ₂` has an enumeration of length `ω₂` in which each member occurs
cofinally often. -/
theorem exists_cofinal_listing {M : Set ZFSet.{u}} [TransitiveModel M] {X F₀ : ZFSet.{u}}
    (hXM : X ∈ M) (hF₀In : F₀ ∈ X) (hXi : HasInjectionIn M X (aleph2In M)) :
    ∃ book ∈ M, ZFSet.IsFunc (aleph2In M) X book ∧
      ∀ F ∈ X, ∀ α₀ ∈ aleph2In M, ∃ α ∈ aleph2In M, α₀ ∈ α ∧ apply book α = F := by
  have hω2M : aleph2In M ∈ M := aleph2In_mem
  have hω2Ord : ZFSet.IsOrdinal (aleph2In M) := isOrdinal_aleph2In
  have hNiceM := hXM
  obtain ⟨s, hsM, hsFunc, hsSurj⟩ := hasSurjectionIn_of_hasInjectionIn hNiceM hω2M hF₀In hXi
  have h0ω2 : (∅ : ZFSet.{u}) ∈ aleph2In M := omega_subset_alephNatIn 2 (zfNat_mem_omega 0)
  obtain ⟨π, hπM, hπFunc, hπSurj⟩ := hasSurjectionIn_of_hasInjectionIn
    (TransitiveModel.prod_mem hω2M hω2M) hω2M (ZFSet.pair_mem_prod.mpr ⟨h0ω2, h0ω2⟩)
    (hasInjectionIn_card_prod_self hω2M isCardinalIn_aleph2In (omega_subset_alephNatIn 2))
  let book := ZFSet.sep (fun pr => ∃ α F, pr = ZFSet.pair α F ∧ α ∈ aleph2In M ∧
      F ∈ X ∧ ∃ γ ∈ aleph2In M, ∃ δ ∈ aleph2In M,
        ZFSet.pair α (ZFSet.pair γ δ) ∈ π ∧ ZFSet.pair γ F ∈ s)
    (ZFSet.prod (aleph2In M) (X))
  have hBookM : book ∈ M := by
    have hPairMem (a b c f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ f) :=
      (PureDelta0.bex_pair_mem f ((PureDelta0.eq 1 (a + 2)).and
        (PureDelta0.isPair (b + 2) (c + 2) 0))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
           fun h => ⟨ρ a, ZFSet.pair (ρ b) (ρ c), h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α F, ρ 0 = ZFSet.pair α F ∧ α ∈ ρ 1 ∧ F ∈ ρ 2 ∧
          ∃ γ ∈ ρ 1, ∃ δ ∈ ρ 1, ZFSet.pair α (ZFSet.pair γ δ) ∈ ρ 3 ∧ ZFSet.pair γ F ∈ ρ 4) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        (PureDelta0.bex 3 (PureDelta0.bex 4 ((hPairMem 3 1 0 7).and (PureDelta0.pair_mem 1 2 8))))))
    have hD1 := hRaw.toDefinable1 (M := M) [aleph2In M, X, π, s] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hω2M hNiceM)
  have hBookFunc : ZFSet.IsFunc (aleph2In M) (X) book := by
    refine ⟨fun pr hpr => (ZFSet.mem_sep.mp hpr).1, fun α hα => ?_⟩
    obtain ⟨q, hαq, _⟩ := hπFunc.2 α hα
    obtain ⟨γ, hγ, δ, hδ, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hπFunc.1 hαq)).2
    obtain ⟨F, hγF, _⟩ := hsFunc.2 γ hγ
    have hFN := (ZFSet.pair_mem_prod.mp (hsFunc.1 hγF)).2
    refine ⟨F, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hFN⟩,
      α, F, rfl, hα, hFN, γ, hγ, δ, hδ, hαq, hγF⟩, fun F' hF' => ?_⟩
    obtain ⟨_, _, _, hp, _, _, γ', _, δ', _, hαq', hγ'F'⟩ := ZFSet.mem_sep.mp hF'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hqEq := (isFunction_of_isFunc hπFunc).2 α _ _ hαq' hαq
    obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hqEq
    exact (isFunction_of_isFunc hsFunc).2 γ' F' F hγ'F' hγF
  refine ⟨book, hBookM, hBookFunc, fun F hFN α₀ hα₀ => ?_⟩
  obtain ⟨γ, hγ, hγF⟩ := hsSurj F hFN
  by_contra hNo; push Not at hNo
  have hα₀M := TransitiveModel.trans hω2M hα₀
  have hInsM := TransitiveModel.insert_mem hα₀M hα₀M
  let g := ZFSet.sep (fun pr => ∃ α δ, pr = ZFSet.pair α δ ∧ α ∈ insert α₀ α₀ ∧ δ ∈ aleph2In M ∧
      (ZFSet.pair α (ZFSet.pair γ δ) ∈ π ∨
       ((∀ δ' ∈ aleph2In M, ZFSet.pair α (ZFSet.pair γ δ') ∉ π) ∧ δ = ∅)))
    (ZFSet.prod (insert α₀ α₀) (aleph2In M))
  have hgM : g ∈ M := by
    have hPairMem (a b c f : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ZFSet.pair (ρ a) (ZFSet.pair (ρ b) (ρ c)) ∈ ρ f) :=
      (PureDelta0.bex_pair_mem f ((PureDelta0.eq 1 (a + 2)).and
        (PureDelta0.isPair (b + 2) (c + 2) 0))).of_iff fun ρ =>
          ⟨fun ⟨u, v, huv, hu, hv⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hv; rw [hu, hv] at huv; exact huv,
           fun h => ⟨ρ a, ZFSet.pair (ρ b) (ρ c), h, rfl, rfl⟩⟩
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α δ, ρ 0 = ZFSet.pair α δ ∧ α ∈ ρ 1 ∧ δ ∈ ρ 2 ∧
          (ZFSet.pair α (ZFSet.pair (ρ 3) δ) ∈ ρ 4 ∨
           ((∀ δ' ∈ ρ 2, ZFSet.pair α (ZFSet.pair (ρ 3) δ') ∉ ρ 4) ∧ δ = ∅))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 1 3).and ((PureDelta0.mem 0 4).and
        ((hPairMem 1 5 0 6).or
          ((PureDelta0.ball 4 (hPairMem 2 6 0 7).not).and (PureDelta0.isEmpty 0)))))
    have hD1 := hRaw.toDefinable1 (M := M) [insert α₀ α₀, aleph2In M, γ, π] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hInsM
      · exact hω2M
      · exact TransitiveModel.trans hω2M hγ
      · exact hπM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hInsM hω2M)
  have hSurj2 : HasSurjectionIn M (insert α₀ α₀) (aleph2In M) := by
    refine ⟨g, hgM, ⟨ZFSet.sep_subset, fun α hα => ?_⟩, fun δ hδ => ?_⟩
    · by_cases hHit : ∃ δ ∈ aleph2In M, ZFSet.pair α (ZFSet.pair γ δ) ∈ π
      · obtain ⟨δ, hδ, hαp⟩ := hHit
        refine ⟨δ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, hδ⟩, α, δ, rfl, hα, hδ,
          Or.inl hαp⟩, fun δ' hδ' => ?_⟩
        obtain ⟨_, _, _, hp, _, _, hαp' | ⟨hNo', _⟩⟩ := ZFSet.mem_sep.mp hδ'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
          exact (ZFSet.pair_inj.mp ((isFunction_of_isFunc hπFunc).2 α _ _ hαp' hαp)).2
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp; exact (hNo' δ hδ hαp).elim
      · push Not at hHit
        refine ⟨∅, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα, h0ω2⟩, α, ∅, rfl, hα, h0ω2,
          Or.inr ⟨hHit, rfl⟩⟩, fun δ' hδ' => ?_⟩
        obtain ⟨_, _, _, hp, _, hδ'2, hαp' | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hδ'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (hHit δ' hδ'2 hαp').elim
        · exact (ZFSet.pair_inj.mp hp).2
    · obtain ⟨α, hα2, hαp⟩ := hπSurj (ZFSet.pair γ δ) (ZFSet.pair_mem_prod.mpr ⟨hγ, hδ⟩)
      have hαLe : α ∈ insert α₀ α₀ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hω2Ord.mem hα2) (hω2Ord.mem hα₀) with
          hlt | rfl | hgt
        · exact ZFSet.mem_insert_of_mem _ hlt
        · exact ZFSet.mem_insert _ _
        · have hBookPair : ZFSet.pair α F ∈ book :=
            ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hα2, hFN⟩,
              α, F, rfl, hα2, hFN, γ, hγ, δ, hδ, hαp, hγF⟩
          exact (hNo α hα2 hgt (apply_eq_of_mem (isFunction_of_isFunc hBookFunc) hBookPair)).elim
      exact ⟨α, hαLe, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hαLe, hδ⟩, α, δ, rfl, hαLe, hδ,
        Or.inl hαp⟩⟩
  have hIns2 : insert α₀ α₀ ∈ aleph2In M := by
    have hLim := isSuccLimit_rank_of_isCardinalIn hω2M isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)
    have hLt : α₀.rank < (aleph2In M).rank := by
      rw [← Ordinal.toZFSet_mem_toZFSet_iff, (hω2Ord.mem hα₀).toZFSet_rank_eq,
        hω2Ord.toZFSet_rank_eq]; exact hα₀
    rw [← hω2Ord.toZFSet_rank_eq, ← (hω2Ord.mem hα₀).toZFSet_rank_eq, ← toZFSet_succ]
    exact Ordinal.toZFSet_mem_toZFSet_iff.mpr (hLim.succ_lt hLt)
  exact isCardinalIn_aleph2In.2 (insert α₀ α₀) hIns2
    (hasInjectionIn_of_hasSurjectionIn hω2M hInsM hSurj2)

namespace Frame

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem definable_outside {A B c : ZFSet.{u}} (hA : A ∈ M) (hB : B ∈ M) (hc : c ∈ M) :
    Definable1 M (fun F ↦ ∀ z ∈ A, z ∉ B → ZFSet.pair z c ∈ F) :=
  ((PureDelta0.ball.{u} 1 ((PureDelta0.mem 0 3).not.imp
    (PureDelta0.pair_mem 0 4 1))).toDefinable1 (M := M) [A, B, c]
      (by simp [hA, hB, hc])).of_iff fun _ _ ↦ Iff.rfl

private theorem definable_part {B C : ZFSet.{u}} (hB : B ∈ M) (hC : C ∈ M) :
    Definable2 M (fun F y ↦ (∀ z ∈ y, z ∈ F) ∧ ∀ z ∈ F, ∀ x ∈ B, ∀ A ∈ C,
      z = ZFSet.pair x A → z ∈ y) :=
  ((PureDelta0.ball.{u} 1 (PureDelta0.mem 0 1)).and (PureDelta0.ball 0 (PureDelta0.ball 3
    (PureDelta0.ball 5 ((PureDelta0.isPair 1 0 2).imp (PureDelta0.mem 2 4)))))).toDefinable2
      (M := M) [B, C] (by simp [hB, hC]) |>.of_iff fun _ _ ↦ Iff.rfl

/-- The names in the frame `wide M` which are empty outside `ω₁ × ω₁`. -/
@[expose] noncomputable def smallNames (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (fun F ↦ ∀ z ∈ ZFSet.prod (aleph2In M) (aleph2In M),
    z ∉ ZFSet.prod (aleph1In M) (aleph1In M) → ZFSet.pair z ∅ ∈ F) (wide M).names

theorem smallNames_mem : smallNames M ∈ M := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have h11 := prod_mem h1 h1
  have h22 := prod_mem h2 h2
  have h0 := empty_mem M
  exact sep_mem_of_definable (definable_outside h22 h11 h0) (wide M).names_mem

/-- If `2^ℵ₁ = ℵ₂` then there are at most `ℵ₂` names for relations on `ω₁`. -/
theorem hasInjectionIn_smallNames
    (hpow : HasInjectionIn M (powersetIn M (aleph1In M)) (aleph2In M)) :
    HasInjectionIn M (smallNames M) (aleph2In M) := by
  let I := wide M
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have h11 := prod_mem h1 h1
  have hD : I.conds I.L ∈ M := I.conds_mem I.L_mem
  have hC := cntSubsetsIn_mem hD
  have h0 : (∅ : ZFSet.{u}) ∈ aleph2In M := omega_subset_alephNatIn 2 ZFSet.omega_zero
  have hY : funsIn M (ZFSet.prod (aleph1In M) (aleph1In M)) (cntSubsetsIn M (I.conds I.L)) ∈ M :=
    funsIn_mem h11 hC
  have hYi : HasInjectionIn M
      (funsIn M (ZFSet.prod (aleph1In M) (aleph1In M)) (cntSubsetsIn M (I.conds I.L)))
      (aleph2In M) :=
    hasInjectionIn_trans hY (funsIn_mem h11 h2) h2
      (hasInjectionIn_funsIn_of_codomain h11 hC h2 (hasInjectionIn_cntSubsets_aleph2_of_pow1To2 hpow
        hD (I.empty_mem_conds I.L_mem) (hasInjectionIn_conds_wide (ZFSet.mem_insert _ _))))
      (hasInjectionIn_trans (funsIn_mem h11 h2) (funsIn_mem h1 h2) h2
        (hasInjectionIn_funsIn_of_domain_inj h11 h1 h2 h0
          (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In))
        (hasInjectionIn_funsIn_aleph1_aleph2_of_pow1To2 hpow))
  refine hasInjectionIn_trans smallNames_mem hY h2 ?_ hYi
  have hN {F : ZFSet.{u}} (hF : F ∈ smallNames M) := ((mem_funsIn (prod_mem I.W_mem I.W_mem)
    (cntSubsetsIn_mem hD)).mp (ZFSet.mem_sep.mp hF).1)
  have hsub : ZFSet.prod (aleph1In M) (aleph1In M) ⊆ ZFSet.prod I.W I.W := by
    have := isOrdinal_aleph2In.isTransitive _ (aleph1In_mem_aleph2In (M := M))
    intro z hz
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨this ha, this hb⟩
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (M := M) smallNames_mem hY
    (P := fun F y ↦ (∀ z ∈ y, z ∈ F) ∧ ∀ z ∈ F, ∀ x ∈ ZFSet.prod (aleph1In M) (aleph1In M),
      ∀ A ∈ cntSubsetsIn M (I.conds I.L), z = ZFSet.pair x A → z ∈ y)
    (definable_part h11 hC)
    fun F hF ↦ by
      obtain ⟨hFM, hFf⟩ := hN hF
      refine ⟨F ∩ ZFSet.prod (ZFSet.prod (aleph1In M) (aleph1In M))
        (cntSubsetsIn M (I.conds I.L)), (mem_funsIn h11 hC).mpr
          ⟨inter_mem hFM (prod_mem h11 hC), fun z hz ↦ (ZFSet.mem_inter.mp hz).2, fun x hx ↦ ?_⟩,
        fun z hz ↦ (ZFSet.mem_inter.mp hz).1, ?_⟩
      · obtain ⟨A, hA, hu⟩ := hFf.2 x (hsub hx)
        exact ⟨A, ZFSet.mem_inter.mpr ⟨hA, ZFSet.pair_mem_prod.mpr
          ⟨hx, (ZFSet.pair_mem_prod.mp (hFf.1 hA)).2⟩⟩, fun B hB ↦ hu B (ZFSet.mem_inter.mp hB).1⟩
      · rintro z hz x hx A hA rfl
        exact ZFSet.mem_inter.mpr ⟨hz, ZFSet.pair_mem_prod.mpr ⟨hx, hA⟩⟩
  refine ⟨g, hg, hgf, fun F hF F' hF' y _ h h' ↦ ?_⟩
  have hgi := isFunction_of_isFunc hgf
  have hle {F F' : ZFSet.{u}} (hF : F ∈ smallNames M) (hF' : F' ∈ smallNames M)
      (he : apply g F = apply g F') : F ⊆ F' := fun z hz ↦ by
    obtain ⟨x, hx, A, hA, rfl⟩ := ZFSet.mem_prod.mp ((hN hF).2.1 hz)
    by_cases hx1 : x ∈ ZFSet.prod (aleph1In M) (aleph1In M)
    · exact (hgs F' hF').1 _ (he ▸ (hgs F hF).2 _ hz x hx1 A hA rfl)
    · have hz' := (ZFSet.mem_sep.mp hF).2 x hx hx1
      rw [(isFunction_of_isFunc (hN hF).2).2 _ _ _ hz hz']
      exact (ZFSet.mem_sep.mp hF').2 x hx hx1
  have he : apply g F = apply g F' := (apply_eq_of_mem hgi h).trans (apply_eq_of_mem hgi h').symm
  exact ZFSet.ext fun z ↦ ⟨fun h ↦ hle hF hF' he h, fun h ↦ hle hF' hF he.symm h⟩

end

variable {M : CTM.{u}} {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (wide M.carrier).L (wide M.carrier).names book)

/-- Every relation on `ω₁` in the final model has a name which is empty outside `ω₁ × ω₁` and which
names the same relation at all late stages. -/
theorem exists_smallName {G : Set ZFSet.{u}}
    (hccc : ∀ (α : ZFSet.{u}) (hα : α ∈ insert (wide M.carrier).L (wide M.carrier).L),
      HasCCC M.carrier ((wide M.carrier).poset book hb hbf α hα))
    (hG : IsGeneric ((wide M.carrier).poset book hb hbf (wide M.carrier).L
      (ZFSet.mem_insert _ _)) G) {S : ZFSet.{u}} (hS : S ∈ (M.extend _ hG).carrier)
    (hSs : S ⊆ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
    ∃ F ∈ smallNames M.carrier, ∃ β ∈ (wide M.carrier).L,
      ∀ (α : ZFSet.{u}) (hα : α ∈ (wide M.carrier).L), β ∈ α →
        (wide M.carrier).eval F (genericSet ((wide M.carrier).before hb hbf hα)
          ((wide M.carrier).res G α)) = S := by
  let I := wide M.carrier
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h11 := prod_mem h1 h1
  have hN := (M.extend _ hG).model
  have hD : I.conds I.L ∈ M.carrier := I.conds_mem I.L_mem
  have hC := cntSubsetsIn_mem hD
  have hWW := prod_mem I.W_mem I.W_mem
  have h0 := empty_mem M.carrier
  obtain ⟨β, hβ, hSβ⟩ := I.exists_stage hb hbf rfl (hccc _ _) hG h11
    (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In)
    (F := {S}) (singleton_mem hS) (fun x hx ↦ ZFSet.mem_singleton.mp hx ▸ hSs)
    (hasInjectionIn_trans (singleton_mem hS) omega_mem aleph1In_mem (isCountableIn_singleton hS)
      (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In))
  have hK := I.isGeneric_stage hb hbf hβ hG
  have hsub : ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier) ⊆ ZFSet.prod I.W I.W := by
    have := isOrdinal_aleph2In.isTransitive _ (aleph1In_mem_aleph2In (M := M.carrier))
    intro z hz
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨this ha, this hb⟩
  obtain ⟨F, hF, hFc, hFe⟩ := I.exists_name_of_subset hb hbf (ZFSet.mem_insert_of_mem _ hβ)
    (hccc _ _) hK (hSβ S (ZFSet.mem_singleton.mpr rfl)) (hSs.trans hsub)
  obtain ⟨hFM, hFf⟩ := (mem_funsIn hWW hC).mp hF
  let F' := (F ∩ ZFSet.prod (ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier))
    (cntSubsetsIn M.carrier (I.conds I.L))) ∪ ZFSet.prod (ZFSet.prod I.W I.W \
      ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) {∅}
  have hF'M : F' ∈ M.carrier := union_mem (inter_mem hFM (prod_mem h11 hC))
    (prod_mem (sdiff_mem hWW h11) (singleton_mem h0))
  have hin {x A : ZFSet.{u}} (hx : x ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
      ZFSet.pair x A ∈ F' ↔ ZFSet.pair x A ∈ F := by
    refine ZFSet.mem_union.trans ⟨?_, fun h ↦ .inl (ZFSet.mem_inter.mpr ⟨h,
      ZFSet.pair_mem_prod.mpr ⟨hx, (ZFSet.pair_mem_prod.mp (hFf.1 h)).2⟩⟩)⟩
    rintro (h | h)
    · exact (ZFSet.mem_inter.mp h).1
    · exact ((ZFSet.mem_sdiff.mp (ZFSet.pair_mem_prod.mp h).1).2 hx).elim
  have hout {x A : ZFSet.{u}} (hx : x ∈ ZFSet.prod I.W I.W)
      (hx1 : x ∉ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)) :
      ZFSet.pair x A ∈ F' ↔ A = ∅ := by
    refine ZFSet.mem_union.trans ⟨?_, fun h ↦ .inr (ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.mem_sdiff.mpr ⟨hx, hx1⟩, ZFSet.mem_singleton.mpr h⟩)⟩
    rintro (h | h)
    · exact (hx1 (ZFSet.pair_mem_prod.mp (ZFSet.mem_inter.mp h).2).1).elim
    · exact ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp h).2
  have h0C : (∅ : ZFSet.{u}) ∈ cntSubsetsIn M.carrier (I.conds I.L) := (mem_cntSubsetsIn hD).mpr
    ⟨h0, ZFSet.empty_subset _, isCountableIn_empty⟩
  have hF'f : ZFSet.IsFunc (ZFSet.prod I.W I.W) (cntSubsetsIn M.carrier (I.conds I.L)) F' := by
    refine ⟨fun z hz ↦ ?_, fun x hx ↦ ?_⟩
    · rcases ZFSet.mem_union.mp hz with h | h
      · exact hFf.1 (ZFSet.mem_inter.mp h).1
      · obtain ⟨x, hx, A, hA, rfl⟩ := ZFSet.mem_prod.mp h
        exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sdiff.mp hx).1,
          (ZFSet.mem_singleton.mp hA) ▸ h0C⟩
    · by_cases hx1 : x ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)
      · obtain ⟨A, hA, hu⟩ := hFf.2 x hx
        exact ⟨A, (hin hx1).mpr hA, fun B hB ↦ hu B ((hin hx1).mp hB)⟩
      · exact ⟨∅, (hout hx hx1).mpr rfl, fun B hB ↦ (hout hx hx1).mp hB⟩
  have hF'i := isFunction_of_isFunc hF'f
  refine ⟨F', ZFSet.mem_sep.mpr ⟨(mem_funsIn hWW hC).mpr ⟨hF'M, hF'f⟩, fun x hx hx1 ↦
    (hout hx hx1).mpr rfl⟩, β, hβ, fun α hα hβα ↦ ?_⟩
  have hs := (I.L_ord.mem hα).isTransitive _ hβα
  have hKα := I.isGeneric_stage hb hbf hα hG
  ext z
  constructor
  · intro hz
    obtain ⟨hzW, t, ht, htG⟩ := ZFSet.mem_sep.mp hz
    have hp := pair_apply_mem hF'i ((dom_eq_of_isFunc hF'f).symm ▸ hzW)
    by_cases hz1 : z ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier)
    · have he := apply_eq_of_mem (isFunction_of_isFunc hFf) ((hin hz1).mp hp)
      rw [← he] at ht
      refine hFe ▸ ZFSet.mem_sep.mpr ⟨hzW, t, ht, (mem_genericSet hK.subset).mpr ?_⟩
      exact ⟨((mem_genericSet hKα.subset).mp htG).1, hFc z hzW ht⟩
    · rw [(hout hzW hz1).mp hp] at ht
      exact (ZFSet.notMem_empty _ ht).elim
  · intro hz
    have hz1 := hSs hz
    obtain ⟨hzW, t, ht, htG⟩ := ZFSet.mem_sep.mp (hFe.symm ▸ hz :
      z ∈ I.eval F (genericSet (I.before hb hbf hβ) (I.res G β)))
    have hp := pair_apply_mem (isFunction_of_isFunc hFf) ((dom_eq_of_isFunc hFf).symm ▸ hzW)
    have htβ := (mem_genericSet hK.subset).mp htG
    refine ZFSet.mem_sep.mpr ⟨hzW, t, (apply_eq_of_mem hF'i ((hin hz1).mpr hp)).symm ▸ ht,
      (mem_genericSet hKα.subset).mpr ⟨htβ.1, I.conds_mono (trans I.L_mem hβ) (trans I.L_mem hα)
        hs htβ.2⟩⟩

end Frame

end TopologyByExample.Forcing
