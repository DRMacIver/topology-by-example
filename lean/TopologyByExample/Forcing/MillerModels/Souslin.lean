/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.MillerPrinciples
public import TopologyByExample.Forcing.SouslinExtension.Cardinals
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Width
import all TopologyByExample.Forcing.SouslinExtension.Cardinals

/-!
# Principles for Menger products after forcing with a Souslin tree

Forcing with a Souslin tree does not change whether the reaping, grouping and approximation
principles for Menger products hold.

The reals are the same before and after, and a family of `ℵ₁` reals in the extension is contained in
one of the ground model. So a failure in the ground model stays a failure. For the converse a family
of reals in the extension is described in the ground model by a relation between nodes of the tree
and reals. For each node the ground model has the family of the reals which some extension of the
node puts into the given family. The principle in the ground model is applied to these families,
for all the nodes for which they satisfy its hypothesis, and these include the nodes in the generic
branch.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing

variable (M : CTM.{u}) {S : ZFSet.{u}} (hS : S ∈ M.carrier)
  (hT : IsBinarySouslinTreeIn M.carrier S) {G : Set ZFSet.{u}}
  (hG : IsGeneric (b3SouslinTreePoset S hS hT) G)

/-- Forcing with a Souslin tree does not change whether there is a reaping family of size at most
`ℵ₁`. -/
theorem souslinTree_millerReapingIn_iff :
    MillerReapingIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier ↔
      MillerReapingIn M.carrier := by
  unfold MillerReapingIn
  rw [souslinTree_powersetIn_omega_eq M hS hT hG]
  constructor
  · rintro ⟨B, hB, h1, hi, hx⟩
    obtain ⟨C, hC, hC1, hCZ, hBC⟩ := cover M hS hT hG hB (infiniteSubs_mem (M := M.carrier))
      (fun x hx ↦ ZFSet.mem_sep.mpr ⟨souslinTree_powersetIn_omega_eq M hS hT hG ▸
        (mem_powersetIn omega_mem).mpr ⟨trans hB hx, (hi x hx).1⟩, hi x hx⟩) h1
    refine ⟨C, hC, hC1, fun x hx ↦ (ZFSet.mem_sep.mp (hCZ hx)).2, fun x hx' ↦ ?_⟩
    obtain ⟨b, hb, h⟩ := hx x hx'
    exact ⟨b, hBC hb, h⟩
  · rintro ⟨B, hB, h1, h⟩
    exact ⟨B, ground_mem M hS hT hG hB, small_up M hS hT hG hB h1, h⟩

/-- Ground-model families keep the size at most `ℵ₁`, and so do their subfamilies in the
extension. -/
private theorem small_up_of_subset {F C : ZFSet.{u}} (hC : C ∈ M.carrier)
    (h : HasInjectionIn M.carrier C (aleph1In M.carrier))
    (hF : F ∈ (M.extend (b3SouslinTreePoset S hS hT) hG).carrier) (hFC : F ⊆ C) :
    HasInjectionIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier F
      (aleph1In (M.extend (b3SouslinTreePoset S hS hT) hG).carrier) :=
  hasInjectionIn_trans hF (ground_mem M hS hT hG hC) aleph1In_mem
    (hasInjectionIn_of_subset hF hFC) (small_up M hS hT hG hC h)

/-! ### Grouping -/

/-- The condition on a family `d` in the grouping principle, with the values of functions given by
their graphs. -/
private theorem interval_iff {f a : ZFSet.{u}}
    (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) :
    (∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ⊆ n ∧ ∀ i ∈ ZFSet.omega, n ⊆ i →
        i ⊆ apply f n → i ∈ a) ↔
      ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ⊆ n ∧ ∀ i ∈ ZFSet.omega, n ⊆ i →
        (∀ y ∈ ZFSet.omega, ZFSet.pair n y ∈ f → i ⊆ y) → i ∈ a := by
  refine forall₂_congr fun k _ ↦ exists_congr fun n ↦ and_congr_right fun hn ↦
    and_congr_right fun _ ↦ forall₃_congr fun i _ _ ↦ imp_congr_left ?_
  have h := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hn)
  exact ⟨fun hi y _ hy ↦ apply_eq_of_mem (isFunction_of_isFunc hf) hy ▸ hi,
    fun hi ↦ hi _ (apply_mem_codomain hf hn) h⟩

private theorem millerGroupingIn_up (h : MillerGroupingIn M.carrier) :
    MillerGroupingIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier := by
  let P := b3SouslinTreePoset S hS hT
  let N := (M.extend P hG).carrier
  let κ := aleph1In M.carrier
  let R := powersetIn M.carrier ZFSet.omega
  let Ω := omegaFunsIn M.carrier
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hκ : κ ∈ M.carrier := aleph1In_mem
  have hR : R ∈ M.carrier := powersetIn_mem hω
  have hΩ : Ω ∈ M.carrier := omegaFunsIn_mem
  have hPR : powersetIn M.carrier R ∈ M.carrier := powersetIn_mem hR
  have hκR : ZFSet.prod κ R ∈ M.carrier := prod_mem hκ hR
  have hSκ : ZFSet.prod S κ ∈ M.carrier := prod_mem hS hκ
  have hκN : κ ∈ N := ground_mem M hS hT hG hκ
  have hRN : R ∈ N := ground_mem M hS hT hG hR
  have hle := @souslinTreePoset_le_iff M S hS hT
  intro D hD hD1 hDf
  rw [souslinTree_powersetIn_omega_eq M hS hT hG, souslinTree_omegaFunsIn_eq M hS hT hG] at hDf
  have up {b : ZFSet.{u}} (hb : b ∈ M.carrier) : b ∈ N := ground_mem M hS hT hG hb
  by_cases hne : ∃ d, d ∈ D
  swap
  · obtain ⟨b, hb, hbi, -⟩ := h ∅ (empty_mem _) (hasInjectionIn_of_subset (empty_mem _)
      (ZFSet.empty_subset _)) fun d hd ↦ (ZFSet.notMem_empty _ hd).elim
    exact ⟨b, up hb, hbi, fun d hd ↦ (hne ⟨d, hd⟩).elim⟩
  obtain ⟨d₀, hd₀⟩ := hne
  rw [souslinTree_aleph1In_eq M hS hT hG] at hD1
  obtain ⟨φ, hφ, hφf, hφs⟩ := hasSurjectionIn_of_hasInjectionIn hD hκN hd₀ hD1
  -- The relation between indices and the members of the families.
  let Y := ZFSet.pairSep (fun ξ a ↦ ∃ d ∈ D, ZFSet.pair ξ d ∈ φ ∧ a ∈ d) κ R
  have hY : Y ∈ N := pairSep_mem (by zfdef) hκN hRN
  have hYm {ξ a : ZFSet.{u}} : ZFSet.pair ξ a ∈ Y ↔
      ξ ∈ κ ∧ a ∈ R ∧ ∃ d ∈ D, ZFSet.pair ξ d ∈ φ ∧ a ∈ d := by
    refine ⟨fun h ↦ ?_, fun ⟨h1, h2, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h1, _, h2, rfl, h⟩⟩
    obtain ⟨_, h1, _, h2, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, h2, h⟩
  obtain ⟨E, hE, hmono, hYE⟩ := exists_decisions M P hG hY hκR
  -- The pairs of a node and an index for which the family in the ground model is suitable.
  let T := ZFSet.pairSep (fun t ξ ↦ ∀ f ∈ Ω, ∃ a ∈ R,
    (∃ s ∈ S, t ⊆ s ∧ ZFSet.pair s (ZFSet.pair ξ a) ∈ E) ∧
      ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ⊆ n ∧ ∀ i ∈ ZFSet.omega, n ⊆ i →
        (∀ y ∈ ZFSet.omega, ZFSet.pair n y ∈ f → i ⊆ y) → i ∈ a) S κ
  have hTM : T ∈ M.carrier := pairSep_mem (by zfdef) hS hκ
  have hTm {t ξ : ZFSet.{u}} (ht : t ∈ G) (hξ : ξ ∈ κ) : ZFSet.pair t ξ ∈ T := by
    refine ZFSet.mem_pairSep.mpr ⟨_, hG.subset ht, _, hξ, rfl, fun f hf ↦ ?_⟩
    obtain ⟨d, hd, -⟩ := hφf.2 ξ hξ
    have hdD := (ZFSet.pair_mem_prod.mp (hφf.1 hd)).2
    obtain ⟨a, ha, hfa⟩ := (hDf d hdD).2 f hf
    have haR := (hDf d hdD).1 ha
    obtain ⟨p, hp, hpE⟩ := (hYE _ (ZFSet.pair_mem_prod.mpr ⟨hξ, haR⟩)).mp
      (hYm.mpr ⟨hξ, haR, d, hdD, hd, ha⟩)
    obtain ⟨r, -, hrt, hrp⟩ := hG.directed ht hp
    exact ⟨a, haR, ⟨r, (hle.mp hrt).1, (hle.mp hrt).2.2, hmono p r _ hrp hpE⟩,
      (interval_iff (mem_omegaFunsIn.mp hf).2).mp hfa⟩
  obtain ⟨F, hF, hFf, hFv⟩ := exists_selector_of_definable
    (P := fun z d ↦ ∃ t ∈ S, ∃ ξ ∈ κ, z = ZFSet.pair t ξ ∧ ∀ a ∈ R, a ∈ d ↔
      ∃ s ∈ S, t ⊆ s ∧ ZFSet.pair s (ZFSet.pair ξ a) ∈ E) hTM hPR (by zfdef) fun z hz ↦ by
    obtain ⟨t, ht, ξ, hξ, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    have htM := trans hS ht
    have hξM := trans hκ hξ
    exact ⟨ZFSet.sep (fun a ↦ ∃ s ∈ S, t ⊆ s ∧ ZFSet.pair s (ZFSet.pair ξ a) ∈ E) R,
      (mem_powersetIn hR).mpr ⟨sep_mem_of_definable (by zfdef) hR, ZFSet.sep_subset⟩, t, ht, ξ, hξ,
      rfl, fun a ha ↦ by rw [ZFSet.mem_sep, and_iff_right ha]⟩
  have hTS : T ⊆ ZFSet.prod S κ := fun z hz ↦ by
    obtain ⟨t, ht, ξ, hξ, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ht, hξ⟩
  have hFFn := isFunction_of_isFunc hFf
  have hFm {t ξ a : ZFSet.{u}} (hz : ZFSet.pair t ξ ∈ T) (ha : a ∈ R) :
      a ∈ apply F (ZFSet.pair t ξ) ↔ ∃ s ∈ S, t ⊆ s ∧ ZFSet.pair s (ZFSet.pair ξ a) ∈ E := by
    obtain ⟨t', -, ξ', -, he, h⟩ := hFv _ hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h a ha
  have hF1 : HasInjectionIn M.carrier (ran F) κ := by
    refine hasInjectionIn_trans (ran_mem hF) hTM hκ (hasInjectionIn_of_hasSurjectionIn (ran_mem hF)
      hTM ⟨F, hF, ⟨fun z hz ↦ ?_, hFf.2⟩, fun y hy ↦ ?_⟩)
      (hasInjectionIn_trans hTM hSκ hκ (hasInjectionIn_of_subset hTM hTS)
        (hasInjectionIn_trans hSκ (prod_mem hκ hκ) hκ
          (hasInjectionIn_prod_map hS hκ hκ hκ (souslinTree_empty_and_inj hS hT).2
            (hasInjectionIn_refl hκ))
          (hasInjectionIn_card_prod_self hκ isCardinalIn_aleph1In omega_subset_aleph1In)))
    · obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩
    · obtain ⟨x, hx⟩ := mem_ran.mp hy
      exact ⟨x, (ZFSet.pair_mem_prod.mp (hFf.1 hx)).1, hx⟩
  obtain ⟨b, hb, hbi, hbD⟩ := h (ran F) (ran_mem hF) hF1 fun d hd ↦ by
    obtain ⟨z, hz⟩ := mem_ran.mp hd
    have hzT := (ZFSet.pair_mem_prod.mp (hFf.1 hz)).1
    obtain rfl := apply_eq_of_mem hFFn hz
    refine ⟨((mem_powersetIn hR).mp (apply_mem_codomain hFf hzT)).2, fun f hf ↦ ?_⟩
    obtain ⟨t, ht, ξ, hξ, rfl, hth⟩ := ZFSet.mem_pairSep.mp hzT
    obtain ⟨a, ha, hs, hfa⟩ := hth f hf
    exact ⟨a, (hFm hzT ha).mpr hs, (interval_iff (mem_omegaFunsIn.mp hf).2).mpr hfa⟩
  refine ⟨b, up hb, hbi, fun d hd ↦ ?_⟩
  obtain ⟨ξ, hξ, hξd⟩ := hφs d hd
  have hξM := trans hκ hξ
  obtain ⟨t, htG, ht, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun s ↦ ¬ ZFSet.pair s ξ ∈ T ∨ ∃ a ∈ R, ZFSet.pair s (ZFSet.pair ξ a) ∈ E ∧
      ∃ n ∈ ZFSet.omega, ∀ i ∈ b, n ∈ i → i ∈ a) (by zfdef) fun q hq _ ↦ by
    by_cases hqT : ZFSet.pair q ξ ∈ T
    swap
    · exact ⟨q, hq, P.le_refl q hq, Or.inl hqT⟩
    have hv := pair_apply_mem hFFn ((dom_eq_of_isFunc hFf).symm ▸ hqT)
    obtain ⟨a, ha, hba⟩ := hbD _ (mem_ran.mpr ⟨_, hv⟩)
    have haR := ((mem_powersetIn hR).mp (apply_mem_codomain hFf hqT)).2 ha
    obtain ⟨s, hs, hqs, hsE⟩ := (hFm hqT haR).mp ha
    exact ⟨s, hs, hle.mpr ⟨hs, hq, hqs⟩, Or.inr ⟨a, haR, hsE, hba⟩⟩
  obtain ⟨a, haR, haE, hba⟩ := ht.resolve_left (not_not_intro (hTm htG hξ))
  obtain ⟨-, -, d', hd', hξd', had⟩ :=
    hYm.mp ((hYE _ (ZFSet.pair_mem_prod.mpr ⟨hξ, haR⟩)).mpr ⟨t, htG, haE⟩)
  obtain rfl := (isFunction_of_isFunc hφf).2 _ _ _ hξd hξd'
  exact ⟨a, had, hba⟩

/-- Forcing with a Souslin tree does not change whether the grouping principle for Menger products
holds. -/
theorem souslinTree_millerGroupingIn_iff :
    MillerGroupingIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier ↔
      MillerGroupingIn M.carrier := by
  refine ⟨fun h D hD hD1 hDf ↦ ?_, millerGroupingIn_up M hS hT hG⟩
  obtain ⟨b, hb, hbi, h⟩ := h D (ground_mem M hS hT hG hD) (small_up M hS hT hG hD hD1) (by
    rwa [souslinTree_powersetIn_omega_eq M hS hT hG, souslinTree_omegaFunsIn_eq M hS hT hG])
  exact ⟨b, souslinTree_subset_mem M hS hT hG hb omega_mem isCountableIn_omega hbi.1, hbi, h⟩

/-! ### Approximation -/

private theorem funsIn_omega_eq {Z : ZFSet.{u}} (hZ : Z ∈ M.carrier) :
    funsIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier ZFSet.omega Z =
      funsIn M.carrier ZFSet.omega Z := by
  ext f
  rw [mem_funsIn omega_mem (ground_mem M hS hT hG hZ), mem_funsIn omega_mem hZ]
  exact ⟨fun ⟨hf, h⟩ ↦ ⟨souslinTree_sequence_mem M hS hT hG hZ hf h, h⟩,
    fun ⟨hf, h⟩ ↦ ⟨ground_mem M hS hT hG hf, h⟩⟩

/-- A function in the extension whose values are sets of at most `ℵ₁` elements of a ground-model set
is bounded by a function of the ground model with the same property. -/
private theorem exists_bounding_function {A Z F : ZFSet.{u}} (hA : A ∈ M.carrier)
    (hZ : Z ∈ M.carrier) (hF : F ∈ (M.extend (b3SouslinTreePoset S hS hT) hG).carrier)
    (hFf : ZFSet.IsFunc A
      (powersetIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier Z) F)
    (h1 : ∀ a ∈ A, HasInjectionIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier (apply F a)
      (aleph1In (M.extend (b3SouslinTreePoset S hS hT) hG).carrier)) :
    ∃ F' ∈ M.carrier, ZFSet.IsFunc A (powersetIn M.carrier Z) F' ∧
      ∀ a ∈ A, HasInjectionIn M.carrier (apply F' a) (aleph1In M.carrier) ∧
        apply F a ⊆ apply F' a := by
  let P := b3SouslinTreePoset S hS hT
  let N := (M.extend P hG).carrier
  let κ := aleph1In M.carrier
  have hκ : κ ∈ M.carrier := aleph1In_mem
  have up {b : ZFSet.{u}} (hb : b ∈ M.carrier) : b ∈ N := ground_mem M hS hT hG hb
  have hκN : κ ∈ N := up hκ
  have hZN : Z ∈ N := up hZ
  have hAN : A ∈ N := up hA
  rw [souslinTree_aleph1In_eq M hS hT hG] at h1
  have hPZ : powersetIn M.carrier Z ∈ M.carrier := powersetIn_mem hZ
  have hFn := isFunction_of_isFunc hFf
  have hFp {a : ZFSet.{u}} (ha : a ∈ A) : ZFSet.pair a (apply F a) ∈ F :=
    pair_apply_mem hFn ((dom_eq_of_isFunc hFf).symm ▸ ha)
  by_cases hne : ∃ z, z ∈ Z
  swap
  · have h0 : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
    obtain ⟨F', hF', hFf', hF0⟩ := exists_selector_of_definable (P := fun _ b ↦ b = ∅) hA hPZ
      (by zfdef) fun a _ ↦ ⟨∅, (mem_powersetIn hZ).mpr ⟨h0, ZFSet.empty_subset _⟩, rfl⟩
    refine ⟨F', hF', hFf', fun a ha ↦ ⟨?_, fun z hz ↦ ?_⟩⟩
    · rw [hF0 a ha]
      exact hasInjectionIn_of_subset h0 (ZFSet.empty_subset _)
    · exact (hne ⟨z, ((mem_powersetIn hZN).mp (apply_mem_codomain hFf ha)).2 hz⟩).elim
  obtain ⟨z₀, hz₀⟩ := hne
  -- Choose injections of all the values of the function.
  have hJ : powersetIn N (ZFSet.prod Z κ) ∈ N := powersetIn_mem (prod_mem hZN hκN)
  obtain ⟨I, hI, hIf, hIv⟩ := exists_selector_of_definable (M := N)
    (P := fun a i ↦ (∀ c ∈ Z, (∃ y ∈ N, ZFSet.pair a y ∈ F ∧ c ∈ y) →
        ∃ ξ ∈ κ, ZFSet.pair c ξ ∈ i) ∧
      ∀ c ∈ Z, ∀ c' ∈ Z, ∀ ξ ∈ κ, ZFSet.pair c ξ ∈ i → ZFSet.pair c' ξ ∈ i → c = c')
    hAN hJ (by zfdef) fun a ha ↦ by
      obtain ⟨i, hi, hif, hii⟩ := h1 a ha
      have hs := ((mem_powersetIn hZN).mp (apply_mem_codomain hFf ha)).2
      refine ⟨i, (mem_powersetIn (prod_mem hZN hκN)).mpr ⟨hi, fun z hz ↦ ?_⟩,
        fun c _ ⟨y, _, hy, hcy⟩ ↦ ?_, fun c _ c' _ ξ hξ hc hc' ↦ ?_⟩
      · obtain ⟨c, hc, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp (hif.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hs hc, hξ⟩
      · rw [← apply_eq_of_mem hFn hy] at hcy
        obtain ⟨ξ, hξ, -⟩ := hif.2 c hcy
        exact ⟨ξ, (ZFSet.pair_mem_prod.mp (hif.1 hξ)).2, hξ⟩
      · exact hii c (ZFSet.pair_mem_prod.mp (hif.1 hc)).1 c'
          (ZFSet.pair_mem_prod.mp (hif.1 hc')).1 ξ hξ hc hc'
  have hAκ : ZFSet.prod A κ ∈ M.carrier := prod_mem hA hκ
  -- One function lists all the values.
  obtain ⟨φ, hφ, hφf, hφv⟩ := exists_selector_of_definable (M := N)
    (P := fun x c ↦ ∀ a ∈ A, ∀ ξ ∈ κ, x = ZFSet.pair a ξ → ∀ i ∈ N, ZFSet.pair a i ∈ I →
      ∀ c' ∈ Z, ZFSet.pair c' ξ ∈ i → c = c') (up hAκ) hZN (by zfdef) fun x hx ↦ by
      obtain ⟨a, ha, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp hx
      by_cases hc : ∃ c ∈ Z, ZFSet.pair c ξ ∈ apply I a
      · obtain ⟨c, hcZ, hc⟩ := hc
        refine ⟨c, hcZ, fun a' _ ξ' _ he i _ hi c' hc' hci ↦ ?_⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hIf) hi
        exact (hIv a ha).2 c hcZ c' hc' ξ hξ hc hci
      · refine ⟨z₀, hz₀, fun a' _ ξ' _ he i _ hi c' hc' hci ↦ ?_⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hIf) hi
        exact (hc ⟨c', hc', hci⟩).elim
  obtain ⟨Φ, hΦ, hΦf, hΦd, hΦc, hΦm⟩ := ccc_countable_approx M P
    (b3SouslinTreePoset_hasCCC S hS hT) hG hAκ hZ hφ hφf
  have hΦp {a ξ : ZFSet.{u}} (ha : a ∈ A) (hξ : ξ ∈ κ) :
      ZFSet.pair (ZFSet.pair a ξ) (apply Φ (ZFSet.pair a ξ)) ∈ Φ :=
    pair_apply_mem hΦf (hΦd.symm ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hξ⟩)
  have hΦZ {a ξ : ZFSet.{u}} (ha : a ∈ A) (hξ : ξ ∈ κ) :
      apply Φ (ZFSet.pair a ξ) ∈ powersetIn M.carrier Z :=
    (mem_powersetIn hZ).mpr ⟨trans (ran_mem hΦ) (mem_ran.mpr ⟨_, hΦp ha hξ⟩),
      (hΦc _ (ZFSet.pair_mem_prod.mpr ⟨ha, hξ⟩)).1⟩
  obtain ⟨F', hF', hFf', hFv'⟩ := exists_selector_of_definable
    (P := fun a b ↦ ∀ c ∈ Z, c ∈ b ↔ ∃ ξ ∈ κ, ∃ w ∈ powersetIn M.carrier Z,
      ZFSet.pair (ZFSet.pair a ξ) w ∈ Φ ∧ c ∈ w) hA hPZ (by zfdef) fun a ha ↦ by
      have haM := trans hA ha
      exact ⟨ZFSet.sep (fun c ↦ ∃ ξ ∈ κ, ∃ w ∈ powersetIn M.carrier Z,
          ZFSet.pair (ZFSet.pair a ξ) w ∈ Φ ∧ c ∈ w) Z,
        (mem_powersetIn hZ).mpr ⟨sep_mem_of_definable (by zfdef) hZ, ZFSet.sep_subset⟩,
        fun c hc ↦ by rw [ZFSet.mem_sep, and_iff_right hc]⟩
  refine ⟨F', hF', hFf', fun a ha ↦ ⟨?_, fun c hc ↦ ?_⟩⟩
  · have haM := trans hA ha
    let Ψ := ZFSet.pairSep (fun ξ w ↦ ZFSet.pair (ZFSet.pair a ξ) w ∈ Φ) κ (powersetIn M.carrier Z)
    have hΨ : Ψ ∈ M.carrier := pairSep_mem (by zfdef) hκ hPZ
    have hΨm {ξ w : ZFSet.{u}} : ZFSet.pair ξ w ∈ Ψ ↔
        ξ ∈ κ ∧ w ∈ powersetIn M.carrier Z ∧ ZFSet.pair (ZFSet.pair a ξ) w ∈ Φ := by
      refine ⟨fun h ↦ ?_, fun ⟨h1, h2, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, h1, _, h2, rfl, h⟩⟩
      obtain ⟨_, h1, _, h2, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨h1, h2, h⟩
    have hΨf : ZFSet.IsFunc κ (powersetIn M.carrier Z) Ψ := by
      refine ⟨fun z hz ↦ ?_, fun ξ hξ ↦ ⟨_, hΨm.mpr ⟨hξ, hΦZ ha hξ, hΦp ha hξ⟩, fun w hw ↦
        (apply_eq_of_mem hΦf (hΨm.mp hw).2.2).symm⟩⟩
      obtain ⟨ξ, hξ, w, hw, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hξ, hw⟩
    have hΨn := isFunction_of_isFunc hΨf
    have hF'a : apply F' a ∈ M.carrier := trans hPZ (apply_mem_codomain hFf' ha)
    refine hasInjectionIn_trans hF'a (sUnion_mem (ran_mem hΨ)) hκ
      (hasInjectionIn_of_subset hF'a fun c hc ↦ ?_)
      (hasInjectionIn_sUnion_of_indexed_countable hκ
        (hasInjectionIn_infinite_ord_prod_omega hκ isOrdinal_aleph1In omega_subset_aleph1In)
        hΨ hΨn (dom_eq_of_isFunc hΨf) fun ξ hξ ↦ ?_)
    · obtain ⟨ξ, hξ, w, hw, hwΦ, hcw⟩ := (hFv' a ha c
        (((mem_powersetIn hZ).mp (apply_mem_codomain hFf' ha)).2 hc)).mp hc
      exact ZFSet.mem_sUnion.mpr ⟨w, mem_ran.mpr ⟨ξ, hΨm.mpr ⟨hξ, hw, hwΦ⟩⟩, hcw⟩
    · rw [apply_eq_of_mem hΨn (hΨm.mpr ⟨hξ, hΦZ ha hξ, hΦp ha hξ⟩)]
      exact (hΦc _ (ZFSet.pair_mem_prod.mpr ⟨ha, hξ⟩)).2
  · have hcZ := ((mem_powersetIn hZN).mp (apply_mem_codomain hFf ha)).2 hc
    obtain ⟨ξ, hξ, hcξ⟩ := (hIv a ha).1 c hcZ ⟨_, trans (powersetIn_mem hZN)
      (apply_mem_codomain hFf ha), hFp ha, hc⟩
    have hIp := pair_apply_mem (isFunction_of_isFunc hIf) ((dom_eq_of_isFunc hIf).symm ▸ ha)
    have hx := ZFSet.pair_mem_prod.mpr ⟨ha, hξ⟩
    have he := hφv _ hx a ha ξ hξ rfl _ (trans hJ (apply_mem_codomain hIf ha)) hIp c hcZ hcξ
    exact (hFv' a ha c hcZ).mpr ⟨ξ, hξ, _, hΦZ ha hξ, hΦp ha hξ, he ▸ hΦm _ hx⟩

/-- Forcing with a Souslin tree does not change whether the approximation principle for Menger
products holds. -/
theorem souslinTree_millerApproximationIn_iff :
    MillerApproximationIn (M.extend (b3SouslinTreePoset S hS hT) hG).carrier ↔
      MillerApproximationIn M.carrier := by
  have hΩ : omegaFunsIn M.carrier ∈ M.carrier := omegaFunsIn_mem
  have hA := funsIn_omega_eq M hS hT hG (powersetIn_mem (M := M.carrier) omega_mem)
  unfold MillerApproximationIn
  rw [souslinTree_powersetIn_omega_eq M hS hT hG, souslinTree_omegaFunsIn_eq M hS hT hG, hA]
  constructor
  · intro h F hF hFf hF1
    refine h F (ground_mem M hS hT hG hF) ⟨fun z hz ↦ ?_, hFf.2⟩ fun a ha ↦ ?_
    · obtain ⟨a, ha, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
      have hy := (mem_powersetIn hΩ).mp hy
      exact ZFSet.pair_mem_prod.mpr ⟨ha, (mem_powersetIn (ground_mem M hS hT hG hΩ)).mpr
        ⟨ground_mem M hS hT hG hy.1, hy.2⟩⟩
    · exact small_up M hS hT hG (trans (powersetIn_mem hΩ) (apply_mem_codomain hFf ha)) (hF1 a ha)
  · intro h F hF hFf hF1
    obtain ⟨F', hF', hFf', hF1'⟩ := exists_bounding_function M hS hT hG
      (funsIn_mem omega_mem (powersetIn_mem omega_mem)) hΩ hF hFf hF1
    obtain ⟨d, hd, h⟩ := h F' hF' hFf' fun a ha ↦ (hF1' a ha).1
    refine ⟨d, hd, fun x hx ↦ ?_⟩
    obtain ⟨a, ha, h⟩ := h x hx
    exact ⟨a, ha, fun b hb ↦ h b ((hF1' a ha).2 hb)⟩

end TopologyByExample.Forcing
