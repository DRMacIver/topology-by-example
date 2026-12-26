/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.IterationSupport
public import TopologyByExample.Forcing.SplittingCompacta.Over
import all TopologyByExample.Forcing.SplittingCompacta.Random
import all TopologyByExample.Forcing.RandomEscape.Decide
import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Layer018

/-!
# The finite-support iteration of random forcing splits with supports

After the finite-support iteration of random forcing of length `ω₂` the assumption on splitting
reals with supports holds, provided that the continuum is at most `ℵ₂` in the extension. Consider
the values of the first differences of two sequences in a set, where the sets are read off from
names with supports not containing `a`. The relation that a condition forces an integer to be such
a value does not change when bits used by the real `a` are complemented, because these changes
carry generic filters to generic filters and fix the conditions in the names. So the real `a`
splits the set of values if it is infinite.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.RandomEscape

open TransitiveModel CohenSymmetry
open TopologyByExample.Forcing.SplittingCompacta

variable {M : CTM.{u}} {b : Book M} {I π a : ZFSet.{u}}

private def Reads (o g F x y : ZFSet.{u}) : Prop :=
  x ∈ o ∧ y ∈ o ∧ ∃ p ∈ g, ZFSet.pair (ZFSet.pair x y) p ∈ F

private theorem pair_mem_reading {o g F x y : ZFSet.{u}} :
    ZFSet.pair x y ∈ reading o g F ↔ Reads o g F x y := by
  rw [reading, ZFSet.mem_sep, ZFSet.pair_mem_prod, and_assoc, Reads]

private theorem reads_def (o g F x y : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ Reads (ρ o) (ρ g) (ρ F) (ρ x) (ρ y)) :=
  (PureDelta0.mem x o).and ((PureDelta0.mem y o).and
    (PureDelta0.bex g (rnd_pureDelta0_pairPairMem (x + 1) (y + 1) 0 (F + 1))))

private theorem diffAt_reading_def (o g X L Y j γ δ n : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ DiffAt (reading (ρ o) (ρ g) (ρ X))
      (reading (ρ o) (ρ g) (ρ L)) (reading (ρ o) (ρ g) (ρ Y)) (ρ j) (ρ γ) (ρ δ) (ρ n)) := by
  have h := PureDelta0.bex δ ((reads_def.{u} (o + 1) (g + 1) (L + 1) 0 (n + 1)).and
    (PureDelta0.bex (γ + 1)
      (((reads_def (o + 2) (g + 2) (X + 2) (j + 2) 1).iff
        (reads_def (o + 2) (g + 2) (Y + 2) 0 1).not).and
      (PureDelta0.ball 1 ((reads_def (o + 3) (g + 3) (X + 3) (j + 3) 0).iff
        (reads_def (o + 3) (g + 3) (Y + 3) 1 0))))))
  refine h.of_iff fun ρ ↦ ?_
  simp only [DiffAt, pair_mem_reading]
  exact Iff.rfl

/-- Changes which fix the conditions in a name do not change the set read off from it. -/
private theorem reading_eq {c : Change M} {o F : ZFSet.{u}} {G H : Set ZFSet.{u}}
    (hG : IsGeneric (c.poset (ZFSet.mem_insert _ _)) G)
    (hH : IsGeneric (c.poset (ZFSet.mem_insert _ _)) H)
    (hc : c.Correspond (aleph2In M.carrier) G H)
    (hF : ∀ e ∈ ZFSet.prod o o, ∀ p ∈ fsDomain M.carrier (aleph2In M.carrier),
      ZFSet.pair e p ∈ F → c.Links p p) :
    reading o (genericSet (c.poset (ZFSet.mem_insert _ _)) G) F =
      reading o (genericSet (c.poset (ZFSet.mem_insert _ _)) H) F := by
  ext e
  simp only [reading, ZFSet.mem_sep, mem_genericSet hG.subset, mem_genericSet hH.subset]
  refine and_congr_right fun he ↦ exists_congr fun p ↦ and_congr_left fun hp ↦ ?_
  exact ⟨fun h ↦ (hc p (hG.subset h) p (hG.subset h) (hF e he p (hG.subset h) hp)).mp h,
    fun h ↦ (hc p (hH.subset h) p (hH.subset h) (hF e he p (hH.subset h) hp)).mpr h⟩

/-- The set of values of first differences read off from fixed names is met by both values. -/
private theorem exists_diff (h : Bits b I) (hπ : π ∈ M.carrier)
    (hi : IsInjection (ZFSet.prod (aleph2In M.carrier) ZFSet.omega) (aleph2In M.carrier) π)
    (ha : a ∈ aleph2In M.carrier) {v : ZFSet.{u}} (hv : v ∈ zfNat 2) {o : ZFSet.{u}}
    (hoM : o ∈ M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (b.poset (ZFSet.mem_insert _ _)) G) {X L Y j γ δ : ZFSet.{u}}
    (hX : X ∈ M.carrier) (hL : L ∈ M.carrier) (hY : Y ∈ M.carrier) (hj : j ∈ M.carrier)
    (hγ : γ ∈ M.carrier) (hδ : δ ∈ M.carrier)
    (hfix : ∀ F, F = X ∨ F = L ∨ F = Y → ∀ e ∈ ZFSet.prod o o,
      ∀ p ∈ fsDomain M.carrier (aleph2In M.carrier), ZFSet.pair e p ∈ F → ∀ n ∈ ZFSet.omega,
        ∀ c : Change M, c.toBook = b → c.atStage = apply π (ZFSet.pair a n) → c.Links p p)
    (hinf : let g := genericSet (b.poset (ZFSet.mem_insert _ _)) G
      ∀ m ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, m ∈ n ∧
        DiffAt (reading o g X) (reading o g L) (reading o g Y) j γ δ n)
    {N : ZFSet.{u}} (hN : N ∈ ZFSet.omega) :
    let g := genericSet (b.poset (ZFSet.mem_insert _ _)) G
    ∃ n ∈ ZFSet.omega, N ∈ n ∧
      DiffAt (reading o g X) (reading o g L) (reading o g Y) j γ δ n ∧
        tag I (apply π (ZFSet.pair a n)) v ∈ G := by
  let P := b.poset (ZFSet.mem_insert _ _)
  have hT := (diffAt_reading_def.{u} 2 1 3 4 5 6 7 8 0).toPureFormula
  obtain ⟨E, hE, hEm, hEt⟩ := exists_forcing_relation M P hT omega_mem (names := [])
    (consts := [o, X, L, Y, j, γ, δ]) (by simp) (by
      intro c hc
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hc
      rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
  obtain ⟨n, hn, hNn, hp, ht⟩ := exists_mark h hπ hi ha hv hE (fun n p q hp hqp ↦ by
      obtain ⟨hpP, hn, hall⟩ := (hEm p n).mp hp
      have hq : q ∈ P.P := ForcingPoset.Le.mem_left hqp
      exact (hEm q n).mpr ⟨hq, hn, fun K hK hqK ↦ hall K hK (hK.upward hqK hpP hqp)⟩)
    (by
      intro i hi' c hcb hcs n hn p q hl hp
      obtain ⟨hpP, -, hall⟩ := (hEm p n).mp hp
      have hq : q ∈ P.P := hl.symm.left
      refine (hEm q n).mpr ⟨hq, hn, fun K hK hqK ↦ ?_⟩
      subst b
      obtain ⟨H, hH, hc⟩ := (c.order (ZFSet.mem_insert _ _)).generic (ZFSet.mem_insert _ _) hK
      have hd := hall H hH ((hc q hq p hpP hl.symm).mp hqK)
      have he (F : ZFSet.{u}) (hF : F = X ∨ F = L ∨ F = Y) :=
        reading_eq (o := o) hK hH hc fun e he p hp hpF ↦ hfix F hF e he p hp hpF i hi' c rfl hcs
      change DiffAt (reading o (genericSet P K) X) (reading o (genericSet P K) L)
        (reading o (genericSet P K) Y) j γ δ n
      rw [he X (.inl rfl), he L (.inr (.inl rfl)), he Y (.inr (.inr rfl))]
      exact hd) hG
    (fun m hm ↦ by
      obtain ⟨n, hn, hmn, hd⟩ := hinf m hm
      exact ⟨n, hn, hmn, (hEt G hG n hn).mp hd⟩) hN
  exact ⟨n, hn, hNn, (hEt G hG n hn).mpr hp, ht⟩

/-- **The finite-support iteration of random forcing.** The extension splits with supports over
the ground model if the continuum is at most `ℵ₂`. -/
theorem fsRandom_splittingOver (h : Bits b I) {G : Set ZFSet.{u}}
    (hG : IsGeneric (b.poset (ZFSet.mem_insert _ _)) G)
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier) :
    SplittingOver M.carrier (M.extend _ hG).carrier := by
  let P := b.poset (ZFSet.mem_insert _ _)
  let V := (M.extend P hG).carrier
  obtain ⟨π, hπ, hi, -⟩ := exists_digits (M := M.carrier) aleph2In_mem
    isCardinalIn_aleph2In fun _ h ↦ h
  obtain ⟨s, hs, hsf, hsl⟩ := exists_support b hπ hi
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M b.book_mem b.func _ (ZFSet.mem_insert _ _)
  have hsub : M.carrier ⊆ V := subset_genericExtension P hG.one_mem
  have hg : genericSet P G ∈ V := genericSet_mem_genericExtension P hG.toIsFilter
  have hgm {p : ZFSet.{u}} : p ∈ genericSet P G ↔ p ∈ G := mem_genericSet hG.subset
  have hPM : P.P ∈ M.carrier := P.P_mem
  have ho : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have hO := prod_mem ho ho
  have hAnt := antichainsIn_mem P
  have H : Supports M.carrier V P.P (aleph2In M.carrier) s (genericSet P G) :=
    { sub := hsub
      aleph := ccc_aleph1In_eq M P hccc hG
      P_mem := hPM
      κ_mem := h2
      s_mem := hs
      s_func := hsf
      g_mem := hg
      names := by
        rintro _ ⟨τ, hτ, hτn, rfl⟩ -
        obtain ⟨F, hF, -, h⟩ := ccc_nice_antichain_map M P hO hτ hτn
        obtain ⟨hFM, hFf⟩ := (mem_funsIn hO hAnt).mp hF
        refine ⟨F, hFM, ⟨fun z hz ↦ ?_, hFf.2⟩, fun e he ↦ ?_⟩
        · obtain ⟨x, hx, A, hA, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
          obtain ⟨hA, hA'⟩ := (mem_antichainsIn P).mp hA
          exact ZFSet.pair_mem_prod.mpr ⟨hx, (mem_cntSubsetsIn hPM).mpr
            ⟨hA, hA'.1, hccc A hA hA'⟩⟩
        · simp only [hgm]
          exact h e he G hG }
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hωV := hsub hω
  have h2V := hsub h2
  have h1V := hsub ho
  have hD := prod_mem h2V hωV
  have hπV := hsub hπ
  have hIV := hsub h.mem
  have hz := zfNat_mem_omega.{u} 0
  have h1 : zfNat.{u} 1 ∈ zfNat 2 := mem_zfNat_two.mpr (.inr rfl)
  have h0 : zfNat.{u} 0 ∈ zfNat 2 := mem_zfNat_two.mpr (.inl rfl)
  have hcV : ZFSet.pair (zfNat.{u} 0) (zfNat 1) ∈ V :=
    pair_mem (trans hωV hz) (trans hωV (zfNat_mem_omega 1))
  let r := ZFSet.sep (fun z ↦ ∃ i ∈ aleph2In M.carrier, ∃ n ∈ ZFSet.omega, z = ZFSet.pair i n ∧
    ∃ β ∈ aleph2In M.carrier, ZFSet.pair (ZFSet.pair i n) β ∈ π ∧ ∃ ξ ∈ aleph1In M.carrier,
      ZFSet.pair (ZFSet.pair β (ZFSet.pair (zfNat 0) (zfNat 1))) ξ ∈ I ∧
        ∃ t ∈ genericSet P G, ZFSet.pair β ξ ∈ t) (ZFSet.prod (aleph2In M.carrier) ZFSet.omega)
  have hr : r ∈ V := sep_mem_of_definable (by zfdef) hD
  have hrm {i n : ZFSet.{u}} (hi' : i ∈ aleph2In M.carrier) (hn : n ∈ ZFSet.omega) :
      ZFSet.pair i n ∈ r ↔ tag I (apply π (ZFSet.pair i n)) (zfNat 1) ∈ G := by
    have hx := ZFSet.pair_mem_prod.mpr ⟨hi', hn⟩
    have hβ := apply_mem_codomain hi.1 hx
    have hξ := ZFSet.pair_mem_prod.mpr ⟨hβ, ZFSet.pair_mem_prod.mpr ⟨hz, h1⟩⟩
    have ht := tag_mem h.spec (ZFSet.mem_insert _ _) hβ h1
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, i', -, n', -, he, β, -, hβπ, ξ, -, hξI, t, htG, hβt⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      have htG := hgm.mp htG
      refine hG.upward htG ht (le_of_subset b (ZFSet.mem_insert _ _) (hG.subset htG) ht
        fun z hz ↦ ?_)
      rw [tag, apply_eq_of_mem (isFunction_of_isFunc hi.1) hβπ,
        apply_eq_of_mem (isFunction_of_isFunc h.func) hξI] at hz
      exact ZFSet.mem_singleton.mp hz ▸ hβt
    · intro htG
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hi', hn⟩, i, hi', n, hn, rfl, _, hβ,
        pair_apply_mem (isFunction_of_isFunc hi.1) ((dom_eq_of_isFunc hi.1).symm ▸ hx), _,
        apply_mem_codomain h.func hξ, pair_apply_mem (isFunction_of_isFunc h.func)
          ((dom_eq_of_isFunc h.func).symm ▸ hξ), _, hgm.mpr htG, ZFSet.mem_singleton.mpr rfl⟩
  refine H.splittingOver_of_names hr ?_ ?_
  · have h := hc.2
    rwa [ccc_aleph2In_eq M P hccc hG] at h
  intro W hW N Within X hX L hL Y hY hXW hLW hYW a ha haW j hj γ hγ δ hδ
  have hN := prod_mem hO hPM
  have hfix : ∀ F, F = X ∨ F = L ∨ F = Y →
      ∀ e ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∀ p ∈ fsDomain M.carrier (aleph2In M.carrier), ZFSet.pair e p ∈ F → ∀ n ∈ ZFSet.omega,
        ∀ c : Change M, c.toBook = b → c.atStage = apply π (ZFSet.pair a n) → c.Links p p := by
    intro F hF e he p hp hpF n hn c hcb hcs
    have hF' : Within F := by rcases hF with rfl | rfl | rfl <;> assumption
    refine hsl p hp a ha (fun has ↦ haW ?_) n hn c hcb hcs
    exact hF' e he p hp hpF _ (apply_mem_codomain hsf hp) (pair_apply_mem
      (isFunction_of_isFunc hsf) ((dom_eq_of_isFunc hsf).symm ▸ hp)) has
  have key {v : ZFSet.{u}} (hv : v ∈ zfNat 2) := fun hinf m hm ↦
    exists_diff h hπ hi ha hv ho hG ((mem_powersetIn hN).mp hX).1 ((mem_powersetIn hN).mp hL).1
      ((mem_powersetIn hN).mp hY).1 (trans ho hj) (trans ho hγ) (trans ho hδ) hfix hinf (N := m) hm
  intro hinf m hm
  constructor
  · obtain ⟨n, hn, hmn, hd, ht⟩ := key h1 hinf m hm
    exact ⟨n, hn, hmn, hd, (hrm ha hn).mpr ht⟩
  · obtain ⟨n, hn, hmn, hd, ht⟩ := key h0 hinf m hm
    refine ⟨n, hn, hmn, hd, fun hr ↦ ?_⟩
    exact zfNat_zero_ne_zfNat_one (h.tag_unique (apply_mem_codomain hi.1
      (ZFSet.pair_mem_prod.mpr ⟨ha, hn⟩)) hG h0 h1 ht ((hrm ha hn).mp hr))

/-- The assumption on splitting reals with supports holds after the finite-support iteration of
random forcing if the continuum is at most `ℵ₂`. -/
theorem fsRandom_supportedSplittingIn (h : Bits b I) {G : Set ZFSet.{u}}
    (hG : IsGeneric (b.poset (ZFSet.mem_insert _ _)) G)
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier) :
    SupportedSplittingIn (M.extend _ hG).carrier :=
  (fsRandom_splittingOver h hG hc).supportedSplittingIn

end TopologyByExample.Forcing.RandomEscape
