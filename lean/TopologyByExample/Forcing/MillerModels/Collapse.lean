/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Bridge.MillerPrinciples
public import TopologyByExample.Forcing.Bridge.SmallHitting
public import TopologyByExample.Forcing.PowerCollapse.Collapse
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Layer028
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.Layer027
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.PPoint.Chain
import TopologyByExample.Forcing.SouslinExtension.Basic
import TopologyByExample.Forcing.MillerModels.CollapseReflection
import TopologyByExample.Forcing.PowerCollapse.Sequences

/-!
# Miller's principles and small hitting families after a collapse

Let the larger of two models have no new sequences of length `ω₁`. Then Miller reaping holds in both
or in neither, and Miller grouping, Miller approximation and small hitting pass from the larger
model to the smaller one, because the reals and the small sets of reals are the same.

Let now `𝔠 = ℵ₂`, and collapse a set to `ω₂` by partial functions of size at most `ℵ₁`. Then the
last three principles also pass to the extension. A family of reals in the extension may be new,
but it contains a subset of size at most `ℵ₁` as required by the principle, since this is so for
its approximations in the ground model. For Miller approximation the argument is by contradiction:
the witnesses against each bounding function are approximated together with the given assignment,
and two of the decided values contradict each other.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing

namespace NoNewAleph1Sequences

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
  (h : NoNewAleph1Sequences M N)

include h

/-- The two models agree about Miller reaping. -/
theorem millerReapingIn_iff : MillerReapingIn N ↔ MillerReapingIn M := by
  unfold MillerReapingIn
  rw [h.powersetIn_omega_eq]
  refine ⟨fun ⟨B, hB, h1, hi, hx⟩ ↦ ?_, fun ⟨B, hB, h1, hB'⟩ ↦ ⟨B, h.subset hB, h.small_up h1, hB'⟩⟩
  obtain ⟨hBM, h1M⟩ := h.small_mem hB (powersetIn_mem omega_mem) (fun b hb ↦
    h.powersetIn_omega_eq ▸ (mem_powersetIn omega_mem).mpr ⟨trans hB hb, (hi b hb).1⟩) h1
  exact ⟨B, hBM, h1M, hi, hx⟩

/-- Miller grouping passes to the smaller model. -/
theorem millerGroupingIn_down (hN : MillerGroupingIn N) : MillerGroupingIn M := by
  intro D hD hD1 hDf
  obtain ⟨b, hb, hbi, hbD⟩ := hN D (h.subset hD) (h.small_up hD1) (by
    rwa [h.powersetIn_omega_eq, h.omegaFunsIn_eq])
  have hb' : b ∈ powersetIn M ZFSet.omega :=
    h.powersetIn_omega_eq ▸ (mem_powersetIn omega_mem).mpr ⟨hb, hbi.1⟩
  exact ⟨b, trans (powersetIn_mem omega_mem) hb', hbi, hbD⟩

private theorem sequences_eq : funsIn N ZFSet.omega (powersetIn N ZFSet.omega) =
    funsIn M ZFSet.omega (powersetIn M ZFSet.omega) := by
  rw [h.powersetIn_omega_eq]
  exact h.funsIn_eq omega_mem hasInjectionIn_omega_aleph1In (powersetIn_mem omega_mem)

/-- Miller approximation passes to the smaller model. -/
theorem millerApproximationIn_down (hN : MillerApproximationIn N) : MillerApproximationIn M := by
  intro F hF hFf hF1
  have hΩ : omegaFunsIn M ∈ M := omegaFunsIn_mem
  obtain ⟨d, hd, hdx⟩ := hN F (h.subset hF) (by
    rw [h.sequences_eq, h.omegaFunsIn_eq]
    refine ⟨fun z hz ↦ ?_, hFf.2⟩
    obtain ⟨a, ha, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
    obtain ⟨hyM, hyΩ⟩ := (mem_powersetIn hΩ).mp hy
    exact ZFSet.pair_mem_prod.mpr ⟨ha, (mem_powersetIn (h.subset hΩ)).mpr ⟨h.subset hyM, hyΩ⟩⟩)
    fun a ha ↦ h.small_up (hF1 a (h.sequences_eq ▸ ha))
  rw [h.omegaFunsIn_eq] at hd
  refine ⟨d, hd, fun x hx ↦ ?_⟩
  obtain ⟨a, ha, hax⟩ := hdx x (h.powersetIn_omega_eq ▸ hx)
  exact ⟨a, h.sequences_eq ▸ ha, hax⟩

/-- Each coded sequence of subsets of `ω` in the larger model agrees with one of the smaller. -/
private theorem ground_relation {D : ZFSet.{u}} (hD : D ∈ N) :
    ∃ D' ∈ powersetIn M (ZFSet.prod ZFSet.omega ZFSet.omega), ∀ n ∈ ZFSet.omega,
      ∀ i ∈ ZFSet.omega, ZFSet.pair n i ∈ D' ↔ ZFSet.pair n i ∈ D := by
  have hW : ZFSet.prod ZFSet.omega ZFSet.omega.{u} ∈ M := prod_mem omega_mem omega_mem
  refine ⟨ZFSet.sep (fun z ↦ z ∈ D) (ZFSet.prod ZFSet.omega ZFSet.omega), ?_, fun n hn i hi ↦ ?_⟩
  · rw [← h.powersetIn_eq hW (small_of_countable (h.subset hW) hasInjectionIn_omega_prod_omega)]
    exact (mem_powersetIn (h.subset hW)).mpr
      ⟨sep_mem_of_definable (by zfdef) (h.subset hW), ZFSet.sep_subset⟩
  · rw [ZFSet.mem_sep, and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩)]

/-- The existence of small `ω`-hitting subfamilies passes to the smaller model. -/
theorem smallHittingIn_down (hN : SmallHittingIn N) : SmallHittingIn M := by
  intro H hH hHi hHh
  obtain ⟨K, hK, hKH, hK1, hKh⟩ := hN H (h.subset hH) hHi fun D hD hDi ↦ by
    obtain ⟨D', hD', hDD⟩ := h.ground_relation hD
    obtain ⟨B, hB, hBD⟩ := hHh D' ((mem_powersetIn (prod_mem omega_mem omega_mem)).mp hD').1
      fun n hn m hm ↦ by
        obtain ⟨i, hi, hmi, hiD⟩ := hDi n hn m hm
        exact ⟨i, hi, hmi, (hDD n hn i hi).mpr hiD⟩
    refine ⟨B, hB, fun n hn m hm ↦ ?_⟩
    obtain ⟨i, hi, hmi, hiD, hiB⟩ := hBD n hn m hm
    exact ⟨i, hi, hmi, (hDD n hn i hi).mp hiD, hiB⟩
  obtain ⟨hKM, hK1M⟩ := h.small_mem hK hH hKH hK1
  exact ⟨K, hKM, hKH, hK1M, fun D hD ↦ hKh D (h.subset hD)⟩

end NoNewAleph1Sequences

/-! ### Sets of size at most `𝔠` -/

section Continuum

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem relations_le (hc : ContinuumEqAleph2In M) :
    HasInjectionIn M (powersetIn M (ZFSet.prod ZFSet.omega ZFSet.omega)) (aleph2In M) :=
  have hW := prod_mem (M := M) omega_mem omega_mem
  hasInjectionIn_trans (powersetIn_mem hW) (powersetIn_mem omega_mem) aleph2In_mem
    (hasInjectionIn_powersetIn_of_hasInjectionIn hW omega_mem hasInjectionIn_omega_prod_omega) hc.2

private theorem omegaFuns_le (hc : ContinuumEqAleph2In M) :
    HasInjectionIn M (omegaFunsIn M) (aleph2In M) :=
  have hW := prod_mem (M := M) omega_mem omega_mem
  hasInjectionIn_trans omegaFunsIn_mem (powersetIn_mem hW) aleph2In_mem
    (hasInjectionIn_of_subset omegaFunsIn_mem fun _ hf ↦
      let ⟨hf, hff⟩ := mem_omegaFunsIn.mp hf
      (mem_powersetIn hW).mpr ⟨hf, hff.1⟩) (relations_le hc)

private theorem sequences_le (hc : ContinuumEqAleph2In M) :
    HasInjectionIn M (funsIn M ZFSet.omega (powersetIn M ZFSet.omega)) (aleph2In M) :=
  hasInjectionIn_trans (funsIn_mem omega_mem (powersetIn_mem omega_mem))
    (powersetIn_mem (prod_mem omega_mem omega_mem)) aleph2In_mem
    (hasInjectionIn_funsIn_powersetIn omega_mem omega_mem) (relations_le hc)

private theorem prod_le {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (h : HasInjectionIn M a (aleph2In M)) (h' : HasInjectionIn M b (aleph2In M)) :
    HasInjectionIn M (ZFSet.prod a b) (aleph2In M) :=
  hasInjectionIn_prod_of_bounds aleph2In_mem isCardinalIn_aleph2In (omega_subset_alephNatIn 2)
    ha hb h h'

end Continuum

variable (M : CTM.{u}) {A : ZFSet.{u}} (hA : A ∈ M.carrier) {G : Set ZFSet.{u}}
  (hG : IsGeneric (collapseAleph2Poset M.carrier A hA) G)

/-! ### Small hitting -/

/-- If `𝔠 = ℵ₂`, collapsing a set to `ω₂` does not change whether every `ω`-hitting family has an
`ω`-hitting subfamily of size at most `ℵ₁`. -/
theorem collapseAleph2_smallHittingIn_iff (hc : ContinuumEqAleph2In M.carrier) :
    SmallHittingIn (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier ↔
      SmallHittingIn M.carrier := by
  have hN := collapseAleph2_noNewAleph1Sequences M hA hG
  refine ⟨hN.smallHittingIn_down, fun h H hH hHi hHh ↦ ?_⟩
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hW : ZFSet.prod ZFSet.omega ZFSet.omega.{u} ∈ M.carrier := prod_mem hω hω
  let Q := powersetIn M.carrier (ZFSet.prod ZFSet.omega ZFSet.omega)
  have hQ : Q ∈ M.carrier := powersetIn_mem hW
  let I := ZFSet.sep (fun D ↦ ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
    ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D) Q
  have hI : I ∈ M.carrier := sep_mem_of_definable (by zfdef) hQ
  have hinf := definable1_infiniteSubOmega (M := M.carrier)
  let R := ZFSet.sep IsInfiniteSubOmega (powersetIn M.carrier ZFSet.omega)
  have hR : R ∈ M.carrier := sep_mem_of_definable hinf (powersetIn_mem hω)
  let Φ (D B : ZFSet.{u}) := ∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega,
    ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair n i ∈ D ∧ i ∈ B
  obtain ⟨K, hK, hKH, hK1, hKh⟩ := collapseAleph2_reflection M hA hG (I := I) (Z := R) (Φ := Φ)
    (Ψ := fun K ↦ ∀ D ∈ I, ∃ B ∈ K, Φ D B) hI hR
    (hasInjectionIn_trans hI hQ aleph2In_mem (hasInjectionIn_of_subset hI ZFSet.sep_subset)
      (relations_le hc)) (by unfold Φ; zfdef) (by unfold Φ; zfdef) hH
    (fun B hB ↦ ZFSet.mem_sep.mpr ⟨hN.powersetIn_omega_eq ▸
      (mem_powersetIn omega_mem).mpr ⟨trans hH hB, (hHi B hB).1⟩, hHi B hB⟩)
    (fun D hD ↦ by
      obtain ⟨hDQ, hDi⟩ := ZFSet.mem_sep.mp hD
      exact hHh D (hN.subset (trans hQ hDQ)) hDi)
    fun B hB hBR hBh ↦ by
      obtain ⟨K, hK, hKB, hK1, hKh⟩ := h B hB (fun b hb ↦ (ZFSet.mem_sep.mp (hBR hb)).2)
        fun D hD hDi ↦ by
          obtain ⟨b, hb, hbD⟩ := hBh (ZFSet.sep (fun z ↦ z ∈ D)
              (ZFSet.prod ZFSet.omega ZFSet.omega)) (ZFSet.mem_sep.mpr
            ⟨(mem_powersetIn hW).mpr ⟨sep_mem_of_definable (by zfdef) hW, ZFSet.sep_subset⟩,
              fun n hn m hm ↦ by
                obtain ⟨i, hi, hmi, hiD⟩ := hDi n hn m hm
                exact ⟨i, hi, hmi, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩, hiD⟩⟩⟩)
          refine ⟨b, hb, fun n hn m hm ↦ ?_⟩
          obtain ⟨i, hi, hmi, hiD, hib⟩ := hbD n hn m hm
          exact ⟨i, hi, hmi, (ZFSet.mem_sep.mp hiD).2, hib⟩
      refine ⟨K, hK, hKB, hK1, fun D hD ↦ ?_⟩
      obtain ⟨hDQ, hDi⟩ := ZFSet.mem_sep.mp hD
      exact hKh D (trans hQ hDQ) hDi
  refine ⟨K, hN.subset hK, hKH, hN.small_up hK1, fun D hD hDi ↦ ?_⟩
  obtain ⟨D', hD', hDD⟩ := hN.ground_relation hD
  obtain ⟨B, hB, hBD⟩ := hKh D' (ZFSet.mem_sep.mpr ⟨hD', fun n hn m hm ↦ by
    obtain ⟨i, hi, hmi, hiD⟩ := hDi n hn m hm
    exact ⟨i, hi, hmi, (hDD n hn i hi).mpr hiD⟩⟩)
  refine ⟨B, hB, fun n hn m hm ↦ ?_⟩
  obtain ⟨i, hi, hmi, hiD, hiB⟩ := hBD n hn m hm
  exact ⟨i, hi, hmi, (hDD n hn i hi).mp hiD, hiB⟩

/-! ### Grouping -/

/-- The condition of the grouping principle, with the values of functions given by graphs. -/
private def Interval (f a : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ⊆ n ∧ ∀ i ∈ ZFSet.omega, n ⊆ i →
    (∀ y ∈ ZFSet.omega, ZFSet.pair n y ∈ f → i ⊆ y) → i ∈ a

private theorem interval_iff {f a : ZFSet.{u}}
    (hf : ZFSet.IsFunc ZFSet.omega ZFSet.omega f) :
    (∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ⊆ n ∧ ∀ i ∈ ZFSet.omega, n ⊆ i →
        i ⊆ apply f n → i ∈ a) ↔ Interval f a := by
  refine forall₂_congr fun k _ ↦ exists_congr fun n ↦ and_congr_right fun hn ↦
    and_congr_right fun _ ↦ forall₃_congr fun i _ _ ↦ imp_congr_left ?_
  have h := pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hn)
  exact ⟨fun hi y _ hy ↦ apply_eq_of_mem (isFunction_of_isFunc hf) hy ▸ hi,
    fun hi ↦ hi _ (apply_mem_codomain hf hn) h⟩

/-- If `𝔠 = ℵ₂`, collapsing a set to `ω₂` does not change whether Miller grouping holds. -/
theorem collapseAleph2_millerGroupingIn_iff (hc : ContinuumEqAleph2In M.carrier) :
    MillerGroupingIn (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier ↔
      MillerGroupingIn M.carrier := by
  have hN := collapseAleph2_noNewAleph1Sequences M hA hG
  refine ⟨hN.millerGroupingIn_down, fun h D hD hD1 hDf ↦ ?_⟩
  let κ := aleph1In M.carrier
  let R := powersetIn M.carrier ZFSet.omega
  let Ω := omegaFunsIn M.carrier
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hκ : κ ∈ M.carrier := aleph1In_mem
  have hR : R ∈ M.carrier := powersetIn_mem hω
  have hΩ : Ω ∈ M.carrier := omegaFunsIn_mem
  have hPR : powersetIn M.carrier R ∈ M.carrier := powersetIn_mem hR
  have hκN := hN.subset hκ
  have hRN := hN.subset hR
  rw [hN.powersetIn_omega_eq, hN.omegaFunsIn_eq] at hDf
  by_cases hne : ∃ d, d ∈ D
  swap
  · obtain ⟨b, hb, hbi, -⟩ := h ∅ (empty_mem _) (hasInjectionIn_of_subset (empty_mem _)
      (ZFSet.empty_subset _)) fun d hd ↦ (ZFSet.notMem_empty _ hd).elim
    exact ⟨b, hN.subset hb, hbi, fun d hd ↦ (hne ⟨d, hd⟩).elim⟩
  obtain ⟨d₀, hd₀⟩ := hne
  rw [hN.aleph1In_eq] at hD1
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hD hκN hd₀ hD1
  have hinf := definable1_infiniteSubOmega (M := M.carrier)
  let H := ZFSet.sep (fun z ↦ ∃ ξ ∈ κ, ∃ a ∈ R, z = ZFSet.pair ξ a ∧
    ∃ d ∈ D, ZFSet.pair ξ d ∈ e ∧ a ∈ d) (ZFSet.prod κ R)
  have hκRN := hN.subset (prod_mem hκ hR)
  have hH := sep_mem_of_definable (M := (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier)
    (P := fun z ↦ ∃ ξ ∈ κ, ∃ a ∈ R, z = ZFSet.pair ξ a ∧ ∃ d ∈ D, ZFSet.pair ξ d ∈ e ∧ a ∈ d)
    (by zfdef) hκRN
  obtain ⟨K, hK, hKH, -, b, hb, hbi, hbK⟩ := collapseAleph2_reflection M hA hG
    (I := ZFSet.prod κ Ω) (Z := ZFSet.prod κ R) (H := H)
    (Φ := fun i z ↦ ∃ ξ ∈ κ, ∃ f ∈ Ω, ∃ a ∈ R, i = ZFSet.pair ξ f ∧ z = ZFSet.pair ξ a ∧
      Interval f a)
    (Ψ := fun K ↦ ∃ b ∈ R, IsInfiniteSubOmega b ∧ ∀ ξ ∈ κ, ∃ a ∈ R, ZFSet.pair ξ a ∈ K ∧
      ∃ n ∈ ZFSet.omega, ∀ i ∈ b, n ∈ i → i ∈ a)
    (prod_mem hκ hΩ) (prod_mem hκ hR) (prod_le hκ hΩ
      (hasInjectionIn_of_subset hκ
        (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In)) (omegaFuns_le hc))
    (by unfold Interval; zfdef) (by zfdef [hinf]) hH ZFSet.sep_subset
    (fun i hi ↦ by
      obtain ⟨ξ, hξ, f, hf, rfl⟩ := ZFSet.mem_prod.mp hi
      have hd := apply_mem_codomain hef hξ
      obtain ⟨a, ha, hfa⟩ := (hDf _ hd).2 f hf
      have haR := (hDf _ hd).1 ha
      exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, haR⟩, ξ, hξ, a, haR, rfl, _, hd,
        pair_apply hef hξ, ha⟩, ξ, hξ, f, hf, a, haR, rfl, rfl,
        (interval_iff (mem_omegaFunsIn.mp hf).2).mp hfa⟩)
    fun B hB hBZ hBf ↦ by
      obtain ⟨F, hF, hFf, hFv⟩ := exists_selector_of_definable
        (P := fun ξ d ↦ ∀ a ∈ R, a ∈ d ↔ ZFSet.pair ξ a ∈ B) hκ hPR (by zfdef) fun ξ hξ ↦ by
          have hξM := trans hκ hξ
          exact ⟨ZFSet.sep (fun a ↦ ZFSet.pair ξ a ∈ B) R, (mem_powersetIn hR).mpr
            ⟨sep_mem_of_definable (by zfdef) hR, ZFSet.sep_subset⟩,
            fun a ha ↦ by rw [ZFSet.mem_sep, and_iff_right ha]⟩
      have hFR {ξ : ZFSet.{u}} (hξ : ξ ∈ κ) :=
        ((mem_powersetIn hR).mp (apply_mem_codomain hFf hξ)).2
      obtain ⟨b, hb, hbi, hbF⟩ := h (ran F) (ran_mem hF)
        (hasInjectionIn_ran_of_func hκ hF hFf) fun d hd ↦ by
          obtain ⟨ξ, hξd⟩ := mem_ran.mp hd
          have hξ := (ZFSet.pair_mem_prod.mp (hFf.1 hξd)).1
          obtain rfl := apply_eq_of_mem (isFunction_of_isFunc hFf) hξd
          refine ⟨hFR hξ, fun f hf ↦ ?_⟩
          obtain ⟨z, hz, ξ', -, f', -, a, ha, he, rfl, hfa⟩ :=
            hBf _ (ZFSet.pair_mem_prod.mpr ⟨hξ, hf⟩)
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact ⟨a, (hFv ξ hξ a ha).mpr hz, (interval_iff (mem_omegaFunsIn.mp hf).2).mpr hfa⟩
      obtain ⟨g, hg, hgf, hgv⟩ := exists_selector_of_definable
        (P := fun ξ a ↦ ZFSet.pair ξ a ∈ B ∧ ∃ n ∈ ZFSet.omega, ∀ i ∈ b, n ∈ i → i ∈ a) hκ hR
        (by zfdef) fun ξ hξ ↦ by
          obtain ⟨a, ha, hba⟩ := hbF _ (mem_ran.mpr ⟨ξ, pair_apply hFf hξ⟩)
          have haR := hFR hξ ha
          exact ⟨a, haR, (hFv ξ hξ a haR).mp ha, hba⟩
      refine ⟨g, hg, fun z hz ↦ ?_, graph_le hκ hg hgf, b,
        (mem_powersetIn hω).mpr ⟨hb, hbi.1⟩, hbi, fun ξ hξ ↦
          ⟨_, apply_mem_codomain hgf hξ, pair_apply hgf hξ, (hgv ξ hξ).2⟩⟩
      obtain ⟨ξ, hξ, a, -, rfl⟩ := ZFSet.mem_prod.mp (hgf.1 hz)
      exact apply_eq_of_mem (isFunction_of_isFunc hgf) hz ▸ (hgv ξ hξ).1
  refine ⟨b, hN.subset (trans hR hb), hbi, fun d hd ↦ ?_⟩
  obtain ⟨ξ, hξ, hξd⟩ := hes d hd
  obtain ⟨a, -, haK, hba⟩ := hbK ξ hξ
  obtain ⟨-, ξ', -, a', -, he', d', -, hξd', ha⟩ := ZFSet.mem_sep.mp (hKH haK)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  obtain rfl := (isFunction_of_isFunc hef).2 _ _ _ hξd hξd'
  exact ⟨a, ha, hba⟩

/-! ### Approximation -/

/-- The conclusion of the approximation principle for one real `x`, one sequence `a` and a set `Y`
of tests, with the values of functions given by graphs. -/
private def Approx (M : Set ZFSet.{u}) [TransitiveModel M] (d x a Y : ZFSet.{u}) : Prop :=
  ∀ b ∈ Y, ∃ n ∈ ZFSet.omega, ∃ k ∈ ZFSet.omega, ∃ v ∈ ZFSet.omega,
    ∃ w ∈ powersetIn M ZFSet.omega, ZFSet.pair n k ∈ b ∧ ZFSet.pair n v ∈ d ∧ ZFSet.pair n w ∈ a ∧
      k ∈ v ∧ ∀ i ∈ k, (i ∈ x ↔ i ∈ w)

private theorem approx_iff {M : Set ZFSet.{u}} [TransitiveModel M] {d x a Y : ZFSet.{u}}
    (hd : d ∈ omegaFunsIn M) (ha : a ∈ funsIn M ZFSet.omega (powersetIn M ZFSet.omega))
    (hY : Y ⊆ omegaFunsIn M) : (∀ b ∈ Y, ∃ n ∈ ZFSet.omega, apply b n ∈ apply d n ∧
      ∀ i ∈ apply b n, (i ∈ x ↔ i ∈ apply a n)) ↔ Approx M d x a Y := by
  have hd := (mem_omegaFunsIn.mp hd).2
  have ha := ((mem_funsIn omega_mem (powersetIn_mem omega_mem)).mp ha).2
  refine forall₂_congr fun b hb ↦ exists_congr fun n ↦ and_congr_right fun hn ↦ ?_
  have hb := (mem_omegaFunsIn.mp (hY hb)).2
  refine ⟨fun ⟨h, h'⟩ ↦ ⟨_, apply_mem_codomain hb hn, _, apply_mem_codomain hd hn, _,
    apply_mem_codomain ha hn, pair_apply hb hn, pair_apply hd hn, pair_apply ha hn, h, h'⟩, ?_⟩
  rintro ⟨k, -, v, -, w, -, hk, hv, hw, h, h'⟩
  rw [apply_eq_of_mem (isFunction_of_isFunc hb) hk, apply_eq_of_mem (isFunction_of_isFunc hd) hv,
    apply_eq_of_mem (isFunction_of_isFunc ha) hw]
  exact ⟨h, h'⟩

/-- If `𝔠 = ℵ₂`, collapsing a set to `ω₂` does not change whether Miller approximation holds. -/
theorem collapseAleph2_millerApproximationIn_iff (hc : ContinuumEqAleph2In M.carrier) :
    MillerApproximationIn (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier ↔
      MillerApproximationIn M.carrier := by
  have hN := collapseAleph2_noNewAleph1Sequences M hA hG
  refine ⟨hN.millerApproximationIn_down, fun h F hF hFf hF1 ↦ ?_⟩
  let R := powersetIn M.carrier ZFSet.omega
  let Ω := omegaFunsIn M.carrier
  let S := funsIn M.carrier ZFSet.omega R
  let T := powersetIn M.carrier Ω
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hR : R ∈ M.carrier := powersetIn_mem hω
  have hΩ : Ω ∈ M.carrier := omegaFunsIn_mem
  have hS : S ∈ M.carrier := funsIn_mem hω hR
  have hT : T ∈ M.carrier := powersetIn_mem hΩ
  have hSΩ := prod_mem hS hΩ
  have hTR := prod_mem hT hR
  have hZ := prod_mem hSΩ hTR
  rw [hN.sequences_eq] at hFf hF1 ⊢
  rw [hN.omegaFunsIn_eq] at hFf ⊢
  rw [hN.powersetIn_omega_eq]
  have hFT {a : ZFSet.{u}} (ha : a ∈ S) : apply F a ∈ T ∧
      HasInjectionIn M.carrier (apply F a) (aleph1In M.carrier) := by
    obtain ⟨hm, hs⟩ := (mem_powersetIn (hN.subset hΩ)).mp (apply_mem_codomain hFf ha)
    obtain ⟨hm, h1⟩ := hN.small_mem hm hΩ hs (hF1 a ha)
    exact ⟨(mem_powersetIn hΩ).mpr ⟨hm, hs⟩, h1⟩
  by_contra! hno
  have hbad {d : ZFSet.{u}} (hd : d ∈ Ω) :
      ∃ x ∈ R, ∀ a ∈ S, ¬ Approx M.carrier d x a (apply F a) := by
    obtain ⟨x, hx, hxa⟩ := hno d hd
    refine ⟨x, hx, fun a ha hax ↦ ?_⟩
    obtain ⟨b, hb, hbn⟩ := hxa a ha
    obtain ⟨n, hn, h1, h2⟩ := (approx_iff hd ha ((mem_powersetIn hΩ).mp (hFT ha).1).2).mpr hax b hb
    obtain ⟨i, hi, h3⟩ := hbn n hn h1
    have := h2 i hi
    tauto
  -- The values of `F` together with a witness against each bounding function.
  let Bad (z : ZFSet.{u}) := ∃ a ∈ S, ∃ d ∈ Ω, ∃ Y ∈ T, ∃ x ∈ R,
    z = ZFSet.pair (ZFSet.pair a d) (ZFSet.pair Y x) ∧ ZFSet.pair a Y ∈ F ∧
      ∀ a' ∈ S, ∀ Y' ∈ T, ZFSet.pair a' Y' ∈ F → ¬ Approx M.carrier d x a' Y'
  have hSN := hN.subset hS
  have hΩN := hN.subset hΩ
  have hTN := hN.subset hT
  have hRN := hN.subset hR
  have hH := sep_mem_of_definable (M := (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier)
    (P := Bad) (by unfold Bad Approx; zfdef) (hN.subset hZ)
  obtain ⟨d₁, hd₁⟩ : ∃ d, d ∈ Ω := by
    obtain ⟨d, hd, hdf, -⟩ := exists_selector_of_definable (P := fun n k ↦ n = k) hω hω (by zfdef)
      fun n hn ↦ ⟨n, hn, rfl⟩
    exact ⟨d, mem_omegaFunsIn.mpr ⟨hd, hdf⟩⟩
  obtain ⟨K, -, hKH, -, a, ha, d, hd, Y, hY, x, hx, a₀, -, Y₀, -, x₁, -, hz₁, hz₀, hax⟩ :=
    collapseAleph2_reflection M hA hG (I := ZFSet.prod S Ω) (Z := ZFSet.prod (ZFSet.prod S Ω)
      (ZFSet.prod T R)) (Φ := fun i z ↦ ∃ a ∈ S, ∃ d ∈ Ω, ∃ Y ∈ T, ∃ x ∈ R, i = ZFSet.pair a d ∧
        z = ZFSet.pair (ZFSet.pair a d) (ZFSet.pair Y x) ∧
        HasInjectionIn M.carrier Y (aleph1In M.carrier))
      (Ψ := fun K ↦ ∃ a ∈ S, ∃ d ∈ Ω, ∃ Y ∈ T, ∃ x ∈ R, ∃ a₀ ∈ S, ∃ Y₀ ∈ T, ∃ x₁ ∈ R,
        ZFSet.pair (ZFSet.pair a d₁) (ZFSet.pair Y x₁) ∈ K ∧
        ZFSet.pair (ZFSet.pair a₀ d) (ZFSet.pair Y₀ x) ∈ K ∧ Approx M.carrier d x a Y)
      hSΩ hZ (prod_le hS hΩ (sequences_le hc) (omegaFuns_le hc))
      (by have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
          zfdef [definable_hasInjectionIn])
      (by have hd₁M := trans hΩ hd₁
          unfold Approx; zfdef) hH ZFSet.sep_subset
      (fun i hi ↦ by
        obtain ⟨a, ha, d, hd, rfl⟩ := ZFSet.mem_prod.mp hi
        obtain ⟨x, hx, hxa⟩ := hbad hd
        refine ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hi, ZFSet.pair_mem_prod.mpr
          ⟨(hFT ha).1, hx⟩⟩, a, ha, d, hd, _, (hFT ha).1, x, hx, rfl, pair_apply hFf ha,
          fun a' ha' Y' _ hY' ↦ ?_⟩, a, ha, d, hd, _, (hFT ha).1, x, hx, rfl, rfl, (hFT ha).2⟩
        exact apply_eq_of_mem (isFunction_of_isFunc hFf) hY' ▸ hxa a' ha')
      fun B hB hBZ hBf ↦ by
        obtain ⟨F', hF', hFf', hFv'⟩ := exists_selector_of_definable
          (P := fun a Y ↦ HasInjectionIn M.carrier Y (aleph1In M.carrier) ∧ ∃ x ∈ R,
            ZFSet.pair (ZFSet.pair a d₁) (ZFSet.pair Y x) ∈ B) hS hT
          (by have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
              have hd₁M := trans hΩ hd₁
              zfdef [definable_hasInjectionIn]) fun a ha ↦ by
            obtain ⟨z, hz, a', -, d', -, Y, hY, x, hx, he, rfl, h1⟩ :=
              hBf _ (ZFSet.pair_mem_prod.mpr ⟨ha, hd₁⟩)
            rw [← he] at hz
            exact ⟨Y, hY, h1, x, hx, hz⟩
        obtain ⟨d, hd, hdx⟩ := h F' hF' hFf' fun a ha ↦ (hFv' a ha).1
        obtain ⟨a₀, ha₀, -⟩ := hdx ZFSet.omega ((mem_powersetIn hω).mpr ⟨hω, fun _ h ↦ h⟩)
        obtain ⟨z, hz, a', -, d', -, Y₀, hY₀, x, hx, he, rfl, -⟩ :=
          hBf _ (ZFSet.pair_mem_prod.mpr ⟨ha₀, hd⟩)
        rw [← he] at hz
        obtain ⟨a, ha, hax⟩ := hdx x hx
        obtain ⟨-, x₁, hx₁, hz₁⟩ := hFv' a ha
        have hY := apply_mem_codomain hFf' ha
        have hm₀ := trans hB hz
        have hm₁ := trans hB hz₁
        refine ⟨{_, _}, insert_mem hm₁ (singleton_mem hm₀), fun z hz' ↦ ?_,
          smallIn_insert hm₁ (singleton_mem hm₀) ?_, a, ha, d, hd, _, hY, x, hx, a₀, ha₀, Y₀, hY₀,
          x₁, hx₁, ZFSet.mem_pair.mpr (.inl rfl), ZFSet.mem_pair.mpr (.inr rfl),
          (approx_iff hd ha ((mem_powersetIn hΩ).mp hY).2).mp hax⟩
        · rcases ZFSet.mem_pair.mp hz' with rfl | rfl <;> assumption
        · have := smallIn_insert hm₀ (empty_mem M.carrier) smallIn_empty
          rwa [LawfulSingleton.insert_empty_eq] at this
  obtain ⟨-, a', -, d', -, Y', -, x', -, he, haY, -⟩ := ZFSet.mem_sep.mp (hKH hz₁)
  obtain ⟨-, a'', -, d'', -, Y'', -, x'', -, he', -, hbad'⟩ := ZFSet.mem_sep.mp (hKH hz₀)
  obtain ⟨he₁, he₂⟩ := ZFSet.pair_inj.mp he
  obtain ⟨he₃, he₄⟩ := ZFSet.pair_inj.mp he'
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he₁
  obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp he₂
  obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he₃
  obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he₄
  exact hbad' a ha Y hY haY hax

end TopologyByExample.Forcing
