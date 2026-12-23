/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SplittingCompacta.Over
public import TopologyByExample.Forcing.HechlerSplitting.Hereditary
import all TopologyByExample.Forcing.SplittingCompacta.Random
import all TopologyByExample.Forcing.SplittingCompacta.Iteration
import TopologyByExample.Forcing.QSetIteration.Truth
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Layer018
import TopologyByExample.Forcing.HechlerSplitting.Successor

/-!
# Iterations of Hechler forcing with prescribed codes split with supports

After a finite-support iteration of Hechler forcing of length `ω₂` with prescribed codes, the
assumption on splitting reals with supports holds if the continuum is at most `ℵ₂`. The splitting
reals record whether the generic functions of the stages take the value zero at their first
argument. A set read off from names with supports not containing `a` is not changed by shifts at the
stages used by the real with the index `a`. So if it is infinite then these stages have both colours
arbitrarily far out.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Book

open TransitiveModel Hechler
open TopologyByExample.Forcing.SplittingCompacta

variable {M : CTM.{u}} {B : Book M} {C n₀ π a : ZFSet.{u}}

/-- Shifts at stages outside the support of a name do not change the set read off from it. -/
private theorem reading_eq_of_support {o F : ZFSet.{u}} {G H : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G) (hH : IsGeneric (B.poset B.index_top) H)
    (hF : ∀ e ∈ ZFSet.prod o o, ∀ p ∈ fsDomain M.carrier (aleph2In M.carrier),
      ZFSet.pair e p ∈ F → (p ∈ G ↔ p ∈ H)) :
    reading o (genericSet (B.poset B.index_top) G) F =
      reading o (genericSet (B.poset B.index_top) H) F := by
  ext e
  simp only [reading, ZFSet.mem_sep, mem_genericSet hG.subset, mem_genericSet hH.subset]
  refine and_congr_right fun he ↦ exists_congr fun p ↦ and_congr_left fun hp ↦ ?_
  exact ⟨fun h ↦ (hF e he p (hG.subset h) hp).mp h, fun h ↦ (hF e he p (hH.subset h) hp).mpr h⟩

/-- The set of values of first differences read off from names with supports not containing `a` is
met by both colours. -/
private theorem exists_diff_coloured (h : B.IsCoded C) (hn₀ : IsFirst M C n₀)
    (hπ : π ∈ M.carrier)
    (hi : IsInjection (ZFSet.prod (aleph2In M.carrier) ZFSet.omega) (aleph2In M.carrier) π)
    (ha : a ∈ aleph2In M.carrier) {c : ZFSet.{u}} (hc : c ∈ M.carrier) {o : ZFSet.{u}}
    (hoM : o ∈ M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (B.poset B.index_top) G)
    {X L Y j γ δ : ZFSet.{u}} (hX : X ∈ M.carrier) (hL : L ∈ M.carrier) (hY : Y ∈ M.carrier)
    (hj : j ∈ M.carrier) (hγ : γ ∈ M.carrier) (hδ : δ ∈ M.carrier)
    (hfix : ∀ F, F = X ∨ F = L ∨ F = Y → ∀ e ∈ ZFSet.prod o o,
      ∀ p ∈ fsDomain M.carrier (aleph2In M.carrier), ZFSet.pair e p ∈ F → ∀ n ∈ ZFSet.omega.{u},
        ∀ β, ZFSet.pair (ZFSet.pair a n) β ∈ π → ∀ G G', IsGeneric (B.poset B.index_top) G →
          IsGeneric (B.poset B.index_top) G' → B.Shift C β (aleph2In M.carrier) G G' →
            (p ∈ G ↔ p ∈ G'))
    (hinf : let g := genericSet (B.poset B.index_top) G
      ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ∈ n ∧
        DiffAt (reading o g X) (reading o g L) (reading o g Y) j γ δ n)
    {N : ZFSet.{u}} (hN : N ∈ ZFSet.omega.{u}) :
    let g := genericSet (B.poset B.index_top) G
    ∃ n ∈ ZFSet.omega.{u}, N ∈ n ∧
      DiffAt (reading o g X) (reading o g L) (reading o g Y) j γ δ n ∧
        ∀ β, ZFSet.pair (ZFSet.pair a n) β ∈ π → (n₀ ∈ B.coord G β ↔ c = ∅) := by
  let P := B.poset B.index_top
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have haM := trans h2 ha
  have hT := (RandomEscape.diffAt_reading_def.{u} 2 1 3 4 5 6 7 8 0).toPureFormula
  obtain ⟨E, hE, hEm, hEt⟩ := exists_forcing_relation M P hT omega_mem (names := [])
    (consts := [o, X, L, Y, j, γ, δ]) (by simp) (by
      intro c hc
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hc
      rcases hc with rfl | rfl | rfl | rfl | rfl | rfl | rfl <;> assumption)
  -- the truth lemma for the set of values
  have hread {K : Set ZFSet.{u}} (hK : IsGeneric P K) {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
      Reads E K n ↔ DiffAt (reading o (genericSet P K) X) (reading o (genericSet P K) L)
        (reading o (genericSet P K) Y) j γ δ n := (hEt K hK n hn).symm
  let b := ZFSet.sep (fun z ↦ ∃ j ∈ ZFSet.omega.{u}, ∃ β ∈ aleph2In M.carrier,
    z = ZFSet.pair j β ∧ ZFSet.pair (ZFSet.pair a j) β ∈ π)
      (ZFSet.prod ZFSet.omega (aleph2In M.carrier))
  have hb : b ∈ M.carrier := sep_mem_of_definable (by zfdef) (prod_mem hω h2)
  have hbm {j β : ZFSet.{u}} : ZFSet.pair j β ∈ b ↔ j ∈ ZFSet.omega ∧
      ZFSet.pair (ZFSet.pair a j) β ∈ π := by
    rw [ZFSet.mem_sep]
    constructor
    · rintro ⟨-, j', hj', β', -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hj', h⟩
    · rintro ⟨hj, h⟩
      have hβ := (ZFSet.pair_mem_prod.mp (hi.1.1 h)).2
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hj, hβ⟩, j, hj, β, hβ, rfl, h⟩
  have hinv : B.Invariant C b E B.index_top := by
    intro n hn β hβ _ K K' hK hK' hs hr
    rw [hread hK' hn]
    have he (F : ZFSet.{u}) (hF : F = X ∨ F = L ∨ F = Y) :=
      reading_eq_of_support (o := o) hK hK' fun e he p hp hpF ↦
        hfix F hF e he p hp hpF n hn β (hbm.mp hβ).2 K K' hK hK' hs
    have := (hread hK hn).mp hr
    change DiffAt (reading o (genericSet (B.poset B.index_top) K') X)
      (reading o (genericSet (B.poset B.index_top) K') L)
      (reading o (genericSet (B.poset B.index_top) K') Y) j γ δ n
    rw [← he X (.inl rfl), ← he L (.inr (.inl rfl)), ← he Y (.inr (.inr rfl))]
    exact this
  obtain ⟨n, hn, hNn, hr, hcol⟩ := coloured h hn₀ hb hc
    (fun j β β' h h' ↦ (isFunction_of_isFunc hi.1).2 _ _ _ (hbm.mp h).2 (hbm.mp h').2)
    (fun i j β h h' ↦ by
      have h1 := (ZFSet.pair_mem_prod.mp (hi.1.1 (hbm.mp h).2))
      have h3 := (ZFSet.pair_mem_prod.mp (hi.1.1 (hbm.mp h').2))
      exact (ZFSet.pair_inj.mp (hi.2 _ h1.1 _ h3.1 _ h1.2 (hbm.mp h).2 (hbm.mp h').2)).2)
    (fun j β h ↦ (hbm.mp h).1) (aleph2In M.carrier) B.index_top E hE hinv G hG
    (fun m hm ↦ by
      obtain ⟨n, hn, hmn, hd⟩ := hinf m hm
      exact ⟨n, hn, hmn, (hread hG hn).mpr hd⟩) N hN
  exact ⟨n, hn, hNn, (hread hG hn).mp hr, fun β hβ ↦
    hcol β (hbm.mpr ⟨hn, hβ⟩) (ZFSet.pair_mem_prod.mp (hi.1.1 hβ)).2⟩

/-- **Iterated Hechler forcing.** The extension splits with supports over the ground model if the
continuum is at most `ℵ₂`. -/
theorem IsCoded.splittingOver (h : B.IsCoded C) (hCc : IsCountableIn M.carrier (ran C))
    (hC1 : ran C ⊆ aleph1In M.carrier) (hn₀ : IsFirst M C n₀) {G : Set ZFSet.{u}}
    (hG : IsGeneric (B.poset B.index_top) G)
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier) :
    SplittingOver M.carrier (M.extend _ hG).carrier := by
  let P := B.poset B.index_top
  let V := (M.extend P hG).carrier
  obtain ⟨π, hπ, hi, -⟩ := exists_digits (M := M.carrier) aleph2In_mem
    isCardinalIn_aleph2In fun _ h ↦ h
  obtain ⟨s, hs, hsf, hsl⟩ := exists_hechler_support (B := B) h.mem hC1 hCc hπ hi
  have hccc : HasCCC M.carrier P := fsIter_hasCCC M B.mem B.func _ B.index_top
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
  have hπV := hsub hπ
  have hnV := hsub (trans ho hn₀.mem)
  let r := ZFSet.sep (fun z ↦ ∃ i ∈ aleph2In M.carrier, ∃ n ∈ ZFSet.omega.{u},
    z = ZFSet.pair i n ∧ ∃ β ∈ aleph2In M.carrier, ZFSet.pair (ZFSet.pair i n) β ∈ π ∧
      ∃ t ∈ genericSet P G, ZFSet.pair β n₀ ∈ t) (ZFSet.prod (aleph2In M.carrier) ZFSet.omega)
  have hr : r ∈ V := sep_mem_of_definable (by zfdef) (prod_mem h2V hωV)
  have hrm {i n β : ZFSet.{u}} (hβπ : ZFSet.pair (ZFSet.pair i n) β ∈ π) :
      ZFSet.pair i n ∈ r ↔ n₀ ∈ B.coord G β := by
    obtain ⟨hin, hβ⟩ := ZFSet.pair_mem_prod.mp (hi.1.1 hβπ)
    obtain ⟨hi', hn⟩ := ZFSet.pair_mem_prod.mp hin
    rw [ZFSet.mem_sep, mem_coord, and_iff_right hn₀.mem, and_iff_right hin]
    constructor
    · rintro ⟨i', -, n', -, he, β', -, hβ', t, ht, hβt⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain rfl := (isFunction_of_isFunc hi.1).2 _ _ _ hβπ hβ'
      exact ⟨t, hgm.mp ht, hβt⟩
    · rintro ⟨t, ht, hβt⟩
      exact ⟨i, hi', n, hn, rfl, β, hβ, hβπ, t, hgm.mpr ht, hβt⟩
  refine H.splittingOver_of_names hr ?_ ?_
  · have h := hc.2
    rwa [ccc_aleph2In_eq M P hccc hG] at h
  intro W hW N Within X hX L hL Y hY hXW hLW hYW a ha haW j hj γ hγ δ hδ
  have hN := prod_mem hO hPM
  have hfix : ∀ F, F = X ∨ F = L ∨ F = Y →
      ∀ e ∈ ZFSet.prod (aleph1In M.carrier) (aleph1In M.carrier),
      ∀ p ∈ fsDomain M.carrier (aleph2In M.carrier), ZFSet.pair e p ∈ F →
        ∀ n ∈ ZFSet.omega.{u}, ∀ β, ZFSet.pair (ZFSet.pair a n) β ∈ π → ∀ G G',
          IsGeneric (B.poset B.index_top) G → IsGeneric (B.poset B.index_top) G' →
            B.Shift C β (aleph2In M.carrier) G G' → (p ∈ G ↔ p ∈ G') := by
    intro F hF e he p hp hpF
    have hF' : Within F := by rcases hF with rfl | rfl | rfl <;> assumption
    refine hsl p hp a ha (fun has ↦ haW ?_)
    exact hF' e he p hp hpF _ (apply_mem_codomain hsf hp) (pair_apply_mem
      (isFunction_of_isFunc hsf) ((dom_eq_of_isFunc hsf).symm ▸ hp)) has
  have key {c : ZFSet.{u}} (hc : c ∈ M.carrier) := fun hinf m hm ↦
    exists_diff_coloured h hn₀ hπ hi ha hc ho hG ((mem_powersetIn hN).mp hX).1
      ((mem_powersetIn hN).mp hL).1 ((mem_powersetIn hN).mp hY).1 (trans ho hj) (trans ho hγ)
      (trans ho hδ) hfix hinf (N := m) hm
  have hval {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
      ZFSet.pair (ZFSet.pair a n) (apply π (ZFSet.pair a n)) ∈ π :=
    pair_apply_mem (isFunction_of_isFunc hi.1)
      ((dom_eq_of_isFunc hi.1).symm ▸ ZFSet.pair_mem_prod.mpr ⟨ha, hn⟩)
  intro hinf m hm
  constructor
  · obtain ⟨n, hn, hmn, hd, ht⟩ := key (c := ∅) (trans hω ZFSet.omega_zero) hinf m hm
    exact ⟨n, hn, hmn, hd, (hrm (hval hn)).mpr ((ht _ (hval hn)).mpr rfl)⟩
  · obtain ⟨n, hn, hmn, hd, ht⟩ := key hω hinf m hm
    refine ⟨n, hn, hmn, hd, fun hr ↦ ?_⟩
    have := (ht _ (hval hn)).mp ((hrm (hval hn)).mp hr)
    exact ZFSet.notMem_empty ∅ (this ▸ ZFSet.omega_zero)

end TopologyByExample.Forcing.Book
