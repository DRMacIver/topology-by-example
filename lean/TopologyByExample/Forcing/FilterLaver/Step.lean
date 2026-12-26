/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TowerQSet.Narrow
public import TopologyByExample.Forcing.FilterLaver.Poset
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.PartitionForcing.Definability
import all TopologyByExample.Forcing.HechlerIteration.Poset
import all TopologyByExample.Forcing.HechlerQSet.Poset
import all TopologyByExample.Forcing.HechlerQSet.Step

/-!
# Test sets for filter-Laver forcing

Consider a name for an infinite set of natural numbers in the filter-Laver forcing of a sequential
family. For a finite sequence `t`, let `F(t)` be the set of numbers that no condition with first
coordinate `t` can exclude. Let `K(t)` be the set of `k` such that `F(t ⌢ k) \ F(t)` is not empty,
and let `m(t, k)` be the least element of this difference. If `K(t)` is positive then, since the
family is sequential, there are infinite sets `E(t, i) ⊆ K(t)`, for `i < ω`, on which `m(t, ·)` is
finite-to-one, such that each set which is not positive is almost disjoint from some `E(t, i)`. The
sets `F(t)` and `m(t, E(t, i))` belong to the ground model. If a set of natural numbers meets each
infinite set among them in an infinite set, then it meets the named set in an infinite set.

It follows that the forcing keeps every narrow sequence of the ground model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Hechler Filling Avoid

namespace FilterLaver

variable {N : Set ZFSet.{u}} [TransitiveModel N] {R O o v e : ZFSet.{u}}

/-- The sections of `E` are infinite subsets of `K(t)` on which the least new open number is
finite-to-one, and a set in `N` which meets all of them in infinite sets is positive. -/
private def Cand (N : Set ZFSet.{u}) [TransitiveModel N] (o v K V t E : ZFSet.{u}) : Prop :=
  (∀ i ∈ ZFSet.omega.{u}, Often fun k ↦ ZFSet.pair i k ∈ E) ∧
  (∀ i ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ E → ZFSet.pair t k ∈ K) ∧
  (∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
    ¬ Often fun k ↦ ZFSet.pair i k ∈ E ∧ Gap V t k j) ∧
  ∀ C ∈ powersetIn N ZFSet.omega.{u},
    (∀ i ∈ ZFSet.omega.{u}, Often fun k ↦ k ∈ C ∧ ZFSet.pair i k ∈ E) → PositiveOn o v (· ∈ C)

private theorem snoc_mem_model {s k : ZFSet.{u}} (hs : s ∈ N) (hk : k ∈ N) : snoc s k ∈ N :=
  insert_mem (pair_mem (dom_mem hs) hk) hs

private theorem definable_snoc : Definable3 N fun y s k ↦ y = snoc s k :=
  ((PureDelta0.isSnoc.{u} 1 2 0).toDefinable3 (M := N) [] (by simp)).of_iff fun _ _ ↦ Iff.rfl

/-- A positive set of values with new open numbers has suitable infinite subsets. -/
private theorem exists_cand (hs : IsSequentialIn N o v) {K V t : ZFSet.{u}} (hK : K ∈ N)
    (hV : V ∈ N) (ht : t ∈ FS.{u})
    (hgap : ∀ j ∈ ZFSet.omega.{u}, ¬ PositiveOn o v fun k ↦ Gap V t k j)
    (hp : PositiveOn o v fun k ↦ ZFSet.pair t k ∈ K) :
    ∃ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega), Cand N o v K V t E := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have htN : t ∈ N := TransitiveModel.trans FS_mem ht
  have hsnoc := definable_snoc (N := N)
  -- the values in `K(t)` at which no number below `n` is new
  let A := ZFSet.pairSep (fun n k ↦ ZFSet.pair t k ∈ K ∧ ∀ j ∈ n, ¬ Gap V t k j)
    ZFSet.omega ZFSet.omega
  have hA : A ∈ N := by
    refine pairSep_mem ?_ hw hw
    unfold Avoid.Gap
    zfdef [hsnoc]
    exact fun _ ha _ hb ↦ snoc_mem_model ha hb
  have hAm {n k : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
      ZFSet.pair n k ∈ A ↔ ZFSet.pair t k ∈ K ∧ ∀ j ∈ n, ¬ Gap V t k j :=
    pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hn, hk, h⟩⟩
  have hApos (n : ℕ) : PositiveOn o v fun k ↦ ZFSet.pair (zfNat n) k ∈ A := by
    induction n with
    | zero =>
      exact hp.mono fun k hk h ↦ (hAm (zfNat_mem_omega 0) hk).mpr
        ⟨h, fun j hj ↦ (ZFSet.notMem_empty _ hj).elim⟩
    | succ n ih =>
      have hn := zfNat_mem_omega.{u} n
      have hnN : zfNat.{u} n ∈ N := TransitiveModel.trans hw hn
      let Y := ZFSet.sep (fun k ↦ Gap V t k (zfNat n)) ZFSet.omega
      have hY : Y ∈ N := by
        refine sep_mem_of_definable ?_ hw
        unfold Avoid.Gap
        zfdef [hsnoc]
        exact fun _ ha _ hb ↦ snoc_mem_model ha hb
      rcases hs.split _ (section_mem hnN hA) Y hY
        (ih.mono fun k hk h ↦ ZFSet.mem_sep.mpr ⟨hk, h⟩) with h | h
      · exact (hgap _ hn (h.mono fun k _ h ↦ (ZFSet.mem_sep.mp h.2).2)).elim
      · refine h.mono fun k hk h ↦ (hAm (zfNat_mem_omega (n + 1)) hk).mpr ?_
        obtain ⟨h1, h2⟩ := (hAm hn hk).mp (ZFSet.mem_sep.mp h.1).2
        refine ⟨h1, fun j hj hg ↦ ?_⟩
        rcases ZFSet.mem_insert_iff.mp hj with rfl | hj
        exacts [h.2 (ZFSet.mem_sep.mpr ⟨hk, hg⟩), h2 j hj hg]
  obtain ⟨B, hB, hBp, hBA⟩ := hs.decreasing A hA (fun i hi j hj k hk h ↦ by
      obtain ⟨h1, h2⟩ := (hAm hi hk).mp h
      exact (hAm (isOrdinal_omega.isTransitive _ hi hj) hk).mpr
        ⟨h1, fun l hl ↦ h2 l ((isOrdinal_omega.mem hi).isTransitive _ hj hl)⟩)
    fun i hi ↦ by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hi
      exact hApos n
  obtain ⟨E, hE, hEB, hEp⟩ := hs.sequences B hB hBp
  let E' := ZFSet.pairSep (fun i k ↦ ZFSet.pair i k ∈ E ∧ ZFSet.pair t k ∈ K)
    ZFSet.omega ZFSet.omega
  have hE'm {i k : ZFSet.{u}} (hi : i ∈ ZFSet.omega.{u}) (hk : k ∈ ZFSet.omega.{u}) :
      ZFSet.pair i k ∈ E' ↔ ZFSet.pair i k ∈ E ∧ ZFSet.pair t k ∈ K :=
    pair_mem_pairSep.trans ⟨fun h ↦ h.2.2, fun h ↦ ⟨hi, hk, h⟩⟩
  refine ⟨E', (mem_powersetIn (prod_mem hw hw)).mpr
    ⟨pairSep_mem (by zfdef) hw hw, pairSep_subset⟩, fun i hi m hm ↦ ?_,
      fun i hi k hk h ↦ ((hE'm hi hk).mp h).2, fun i hi j hj ho ↦ ?_, fun C hC hCE ↦ ?_⟩
  · obtain ⟨b, hb, h⟩ := hBA ∅ ZFSet.omega_zero
    obtain ⟨k, hk, hmk, hkE⟩ := (hEB i hi).2 _ (omega_union hm hb)
    refine ⟨k, hk, mem_of_subset_of_mem hm hk (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hmk,
      (hE'm hi hk).mpr ⟨hkE, ((hAm ZFSet.omega_zero hk).mp (h k hk ?_
        ((hEB i hi).1 k hk hkE))).1⟩⟩
    exact mem_of_subset_of_mem hb hk (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hmk
  · obtain ⟨b, hb, h⟩ := hBA _ (ZFSet.omega_succ hj)
    obtain ⟨k, hk, hbk, hkE, hg⟩ := ho b hb
    exact ((hAm (ZFSet.omega_succ hj) hk).mp (h k hk hbk ((hEB i hi).1 k hk
      ((hE'm hi hk).mp hkE).1))).2 j (ZFSet.mem_insert _ _) hg
  · have hCN := ((mem_powersetIn hw).mp hC).1
    refine (hEp (ZFSet.sep (· ∈ B) C) (sep_mem_of_definable (by zfdef) hCN)
      (fun k _ h ↦ (ZFSet.mem_sep.mp h).2) fun i hi m hm ↦ ?_).mono
        fun k _ h ↦ (ZFSet.mem_sep.mp h).1
    obtain ⟨k, hk, hmk, hkC, hkE⟩ := hCE i hi m hm
    have hkE := ((hE'm hi hk).mp hkE).1
    exact ⟨k, hk, hmk, ZFSet.mem_sep.mpr ⟨hkC, (hEB i hi).1 k hk hkE⟩, hkE⟩

/-- The sets of values with new open numbers, and the choice of suitable infinite subsets where
there are any. -/
private theorem exists_gap_sets (hs : IsSequentialIn N o v) (hoN : o ∈ N) (hv : v ∈ N)
    (hne : ∃ a, a ∈ o) {V : ZFSet.{u}} (hV : V ∈ N)
    (hgap : ∀ t ∈ FS.{u}, ∀ j ∈ ZFSet.omega.{u}, ¬ PositiveOn o v fun k ↦ Gap V t k j) :
    ∃ K ∈ N, (∀ t ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair t k ∈ K ↔
        ∃ j ∈ ZFSet.omega.{u}, Gap V t k j) ∧
      ∃ K₀ ∈ null N o v, (∀ t ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair t k ∈ K →
        (¬ ∃ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega), Cand N o v K V t E) →
          ZFSet.pair t k ∈ K₀) ∧
      ∃ W ∈ N, ∀ t ∈ FS.{u},
        (∃ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega), Cand N o v K V t E) →
          ∃ E, Cand N o v K V t E ∧ ∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u},
            ZFSet.pair (snoc t i) j ∈ W ↔ ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ E ∧
              Gap V t k j ∧ ∀ l ∈ j, ¬ Gap V t k l := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hFS : FS.{u} ∈ N := FS_mem
  have hP := powersetIn_mem hw
  have hQ := powersetIn_mem (prod_mem hw hw)
  have hsnoc := definable_snoc (N := N)
  obtain ⟨K, hK, hKm⟩ : ∃ K ∈ N, ∀ t ∈ FS.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair t k ∈ K ↔
      ∃ j ∈ ZFSet.omega.{u}, Gap V t k j := by
    refine ⟨ZFSet.pairSep (fun t k ↦ ∃ j ∈ ZFSet.omega.{u}, Gap V t k j) FS ZFSet.omega,
      pairSep_mem ?_ hFS hw, fun t ht k hk ↦ pair_mem_pairSep.trans
        ⟨fun h ↦ h.2.2, fun h ↦ ⟨ht, hk, h⟩⟩⟩
    unfold Avoid.Gap
    zfdef [hsnoc]
    exact fun _ ha _ hb ↦ snoc_mem_model ha hb
  have hcand : Definable2 N (Cand N o v K V) := by
    unfold Cand Often PositiveOn Avoid.Gap
    zfdef [hsnoc]
    exact fun _ ha _ hb ↦ snoc_mem_model ha hb
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (P := fun t E ↦
      (∃ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega), Cand N o v K V t E) →
        Cand N o v K V t E) hFS hQ (by zfdef [hcand]) fun t _ ↦ by
    by_cases h : ∃ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega), Cand N o v K V t E
    · obtain ⟨E, hE, h⟩ := h
      exact ⟨E, hE, fun _ ↦ h⟩
    · exact ⟨∅, (mem_powersetIn (prod_mem hw hw)).mpr ⟨empty_mem N, ZFSet.empty_subset _⟩,
        fun h' ↦ (h h').elim⟩
  let W := ZFSet.pairSep (fun s j ↦ ∃ t ∈ FS.{u}, ∃ i ∈ ZFSet.omega.{u}, s = snoc t i ∧
    ∃ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega), ZFSet.pair t E ∈ f ∧
      ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ E ∧ Gap V t k j ∧ ∀ l ∈ j, ¬ Gap V t k l)
        FS ZFSet.omega
  have hW : W ∈ N := by
    refine pairSep_mem ?_ hFS hw
    unfold Avoid.Gap
    zfdef [hsnoc]
    all_goals exact fun _ ha _ hb ↦ snoc_mem_model ha hb
  refine ⟨K, hK, hKm, ZFSet.pairSep (fun t k ↦ ZFSet.pair t k ∈ K ∧
    ¬ ∃ E ∈ powersetIn N (ZFSet.prod ZFSet.omega ZFSet.omega), Cand N o v K V t E) FS ZFSet.omega,
      mem_null.mpr ⟨pairSep_mem (by zfdef [hcand]) hFS hw, pairSep_subset, fun u hu hp ↦ ?_⟩,
      fun t ht k hk h h' ↦ pair_mem_pairSep.mpr ⟨ht, hk, h, h'⟩, W, hW, fun t ht hex ↦ ?_⟩
  · obtain ⟨a, ha⟩ := hne
    obtain ⟨k, -, -, hk, -⟩ := hp a ha ∅ ZFSet.omega_zero
    exact (pair_mem_pairSep.mp hk).2.2.2 (exists_cand hs hK hV hu (hgap u hu)
      (hp.mono fun k _ hk ↦ (pair_mem_pairSep.mp hk).2.2.1))
  · have hfi := isFunction_of_isFunc hff
    refine ⟨_, hfs t ht hex, fun i hi j hj ↦ pair_mem_pairSep.trans ⟨?_, ?_⟩⟩
    · rintro ⟨-, -, t', ht', i', hi', he, E, -, htE, h⟩
      obtain rfl := snoc_left_inj ht ht' hi hi' he
      obtain rfl := snoc_inj ht hi hi' he
      rwa [apply_eq_of_mem hfi htE]
    · exact fun h ↦ ⟨snoc_mem_finSeqs ht hi, hj, t, ht, i, hi, rfl, _, apply_mem_codomain hff ht,
        pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ ht), h⟩

/-- For a name of an infinite set there are countably many ground model sets such that any set
that meets the infinite ones in infinite sets also meets the named set in an infinite set. Here
`Neg` and `Pos` relate a number to the conditions that exclude it and that include it. -/
theorem exists_test_sets (h : IsCopy (null N o v) R O e) (hs : IsSequentialIn N o v) (hoN : o ∈ N)
    (hv : v ∈ N) (hne : ∃ a, a ∈ o) (hO : O ∈ N) (he : e ∈ N) {Neg Pos : ZFSet.{u}} (hn : Neg ∈ N)
    (hnm : ∀ j ξ η, ZFSet.pair j ξ ∈ Neg → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Neg)
    (hpm : ∀ j ξ η, ZFSet.pair j ξ ∈ Pos → ZFSet.pair η ξ ∈ R → ZFSet.pair j η ∈ Pos)
    (hnp : ∀ j ξ, ZFSet.pair j ξ ∈ Neg → ZFSet.pair j ξ ∉ Pos) (hRO : R ⊆ ZFSet.prod O O)
    {ξ₀ : ZFSet.{u}} (hex : ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
      ∃ η, ZFSet.pair η ξ ∈ R ∧ ∃ j ∈ ZFSet.omega.{u}, m ∈ j ∧ ZFSet.pair j η ∈ Pos) :
    ∃ V ∈ N, ∃ W ∈ N, ∀ a : ZFSet.{u}, Hechler.Meets V FS a → Hechler.Meets W FS a →
      ∀ ξ, ZFSet.pair ξ ξ₀ ∈ R → ∀ m ∈ ZFSet.omega.{u},
        ∃ j ∈ a, m ∈ j ∧ ZFSet.pair j ξ ∉ Neg := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  obtain ⟨V, hV, hVs, hVo⟩ := exists_open_set (N := N) (null_mem hoN hv) hO he hn
  have hsn {t k : ZFSet.{u}} (ht : t ∈ FS.{u}) (hk : k ∈ ZFSet.omega.{u}) :=
    snoc_mem_finSeqs ht hk
  -- a number which is not open at `t` is open at a null set of immediate successors
  have hN {t j : ZFSet.{u}} (ht : t ∈ FS.{u}) (hj : j ∈ ZFSet.omega.{u})
      (ho : ZFSet.pair t j ∉ V) : ∃ ψ ∈ null N o v, ∀ k ∈ ZFSet.omega.{u},
        ZFSet.pair (snoc t k) j ∈ V → ZFSet.pair t k ∈ ψ := by
    rw [hVo t ht] at ho
    simp only [Avoid.Open, not_and, not_forall, not_not] at ho
    obtain ⟨ξ, hξ, ψ, hψ, hc, hjξ⟩ := ho hj
    refine ⟨ψ, hψ, fun k hk hjk ↦ ?_⟩
    by_contra hψk
    obtain ⟨η, hη, hc'⟩ := h.surj _ (hsn ht hk) ψ hψ
    exact ((hVo _ (hsn ht hk) j).mp hjk).2 η hη ψ hψ hc' (hnm _ _ _ hjξ
      ((h.le_iff η hη ξ hξ _ (hsn ht hk) t ht ψ hψ ψ hψ hc' hc).mpr (.step ht hk hψk)))
  have hgap (t : ZFSet.{u}) (ht : t ∈ FS.{u}) (j : ZFSet.{u}) (hj : j ∈ ZFSet.omega.{u}) :
      ¬ PositiveOn o v fun k ↦ Gap V t k j := fun hp ↦ by
    by_cases ho : ZFSet.pair t j ∈ V
    · exact not_positiveOn hne (fun ho' ↦ let ⟨_, _, _, hg⟩ := ho' ∅ ZFSet.omega_zero; hg.2 ho) hp
    · obtain ⟨ψ, hψ, h⟩ := hN ht hj ho
      exact (mem_null.mp hψ).2.2 t ht (hp.mono fun k hk hg ↦ h k hk hg.1)
  obtain ⟨K, hK, hKm, K₀, hK₀, hK₀m, W, hW, hWm⟩ := exists_gap_sets hs hoN hv hne hV hgap
  refine ⟨V, hV, W, hW, fun a haV haW ξ₁ hξ₁ m hm ↦ ?_⟩
  by_contra hcon
  push Not at hcon
  have hle {ξ η : ZFSet.{u}} (h : ZFSet.pair ξ η ∈ R) := ZFSet.pair_mem_prod.mp (hRO h)
  obtain ⟨s, hsF, φ, hφ, hc₁⟩ := h.total ξ₁ (hle hξ₁).1
  have hVw {t j : ZFSet.{u}} (h : ZFSet.pair t j ∈ V) : j ∈ ZFSet.omega.{u} :=
    (ZFSet.pair_mem_prod.mp (hVs h)).2
  -- numbers open at a sequence allowed by `φ` avoid `a` from `m` on
  have hA {t j : ZFSet.{u}} (ht : t ∈ FS.{u}) (hal : ALe t φ s φ)
      (hj : ZFSet.pair t j ∈ V) (hja : j ∈ a) (hmj : m ∈ j) : False := by
    obtain ⟨η, hη, hc⟩ := h.surj t ht φ hφ
    have hηξ := (h.le_iff η hη ξ₁ (hle hξ₁).1 t ht s hsF φ hφ φ hφ hc hc₁).mpr hal
    exact ((hVo t ht j).mp hj).2 η hη φ hφ hc (hnm _ _ _ (hcon j hja hmj) hηξ)
  -- at sequences allowed by `φ` the set of values with new open numbers is null
  have hG {t : ZFSet.{u}} (ht : t ∈ FS.{u}) (hal : ALe t φ s φ) : ¬ ∃ E ∈ powersetIn N
      (ZFSet.prod ZFSet.omega ZFSet.omega), Cand N o v K V t E := fun hex ↦ by
    obtain ⟨E, ⟨hEo, hEK, hEf, hEp⟩, hEW⟩ := hWm t ht hex
    -- some section of `E` is almost disjoint from the values to be avoided at `t`
    obtain ⟨i, hi, hiφ⟩ : ∃ i ∈ ZFSet.omega.{u},
        ¬ Often fun k ↦ ZFSet.pair i k ∈ E ∧ ZFSet.pair t k ∈ φ := by
      by_contra! hall
      obtain ⟨hφN, -, hφp⟩ := mem_null.mp hφ
      have htN : t ∈ N := TransitiveModel.trans FS_mem ht
      refine hφp t ht ((hEp _ ((mem_powersetIn hw).mpr ⟨section_mem htN hφN, ZFSet.sep_subset⟩)
        fun i hi m hm ↦ ?_).mono fun k _ hk ↦ (ZFSet.mem_sep.mp hk).2)
      obtain ⟨k, hk, hmk, h1, h2⟩ := hall i hi m hm
      exact ⟨k, hk, hmk, ZFSet.mem_sep.mpr ⟨hk, h2⟩, h1⟩
    have hfin {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : ∃ b ∈ ZFSet.omega.{u}, ∀ j ∈ n,
        ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ E → Gap V t k j → k ∈ b :=
      uniform (P := fun j b ↦ ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i k ∈ E → Gap V t k j → k ∈ b)
        (fun _ _ _ hbc h k hk hkE hg ↦ hbc (h k hk hkE hg)) hn fun j hj ↦ by
          obtain ⟨b, hb, h⟩ := not_often (hEf i hi j (isOrdinal_omega.isTransitive _ hn hj))
          exact ⟨b, hb, fun k hk hkE hg ↦ h k hk ⟨hkE, hg⟩⟩
    have hWo : Often fun j ↦ ZFSet.pair (snoc t i) j ∈ W := fun n hn ↦ by
      obtain ⟨b, hb, hbn⟩ := hfin (ZFSet.omega_succ hn)
      obtain ⟨k, hkw, hbk, hk⟩ := hEo i hi b hb
      obtain ⟨j', hj', hg'⟩ := (hKm t ht k hkw).mp (hEK i hi k hkw hk)
      obtain ⟨j, hj, hg, hl⟩ := exists_least hj' hg'
      refine ⟨j, hj, ?_, (hEW i hi j hj).mpr ⟨k, hkw, hk, hg, hl⟩⟩
      by_contra hnj
      refine ZFSet.mem_asymm hbk (hbn j ?_ k hkw hk hg)
      rcases (isOrdinal_omega.mem hn).mem_trichotomous (isOrdinal_omega.mem hj) with h | rfl | h
      exacts [(hnj h).elim, ZFSet.mem_insert _ _, ZFSet.mem_insert_of_mem _ h]
    obtain ⟨c, hc, hcφ⟩ := not_often hiφ
    obtain ⟨d, hd, hdc⟩ := uniform (P := fun k b ↦ ∀ j ∈ ZFSet.omega.{u}, Gap V t k j →
      (∀ i ∈ j, ¬ Gap V t k i) → j ⊆ b) (fun k b c hbc h j hj h1 h2 ↦
        (h j hj h1 h2).trans hbc) hc fun k hk ↦ by
      by_cases hg : ∃ j ∈ ZFSet.omega.{u}, Gap V t k j ∧ ∀ i ∈ j, ¬ Gap V t k i
      · obtain ⟨j, hj, h1, h2⟩ := hg
        exact ⟨j, hj, fun i hi h3 h4 ↦ omega_subset_of_not_mem hj hi fun h5 ↦ h4 j h5 h1⟩
      · exact ⟨∅, ZFSet.omega_zero, fun j hj h1 h2 ↦ (hg ⟨j, hj, h1, h2⟩).elim⟩
    obtain ⟨j, hj, hmj, hja, hjW⟩ := haW _ (hsn ht hi) hWo _ (omega_union hm hd)
    obtain ⟨k, hkw, hk, h1, h2⟩ := (hEW i hi j hj).mp hjW
    by_cases hkφ : ZFSet.pair t k ∈ φ
    · exact ZFSet.mem_irrefl _ (hdc k (hcφ k hkw ⟨hk, hkφ⟩) j hj h1 h2 |>.trans
        (fun _ h ↦ ZFSet.mem_union.mpr (Or.inr h)) hmj)
    · refine hA (hsn ht hkw) ((ALe.step ht hkw hkφ).trans hal (hsn ht hkw) ht) h1.1 hja ?_
      exact mem_of_subset_of_mem hm hj (fun _ h ↦ ZFSet.mem_union.mpr (Or.inl h)) hmj
  have hψ := union_null hs hφ hK₀
  have hal' {t : ZFSet.{u}} (hal : ALe t (φ ∪ K₀) s (φ ∪ K₀)) : ALe t φ s φ :=
    ⟨hal.1, fun _ h ↦ h, fun u hu k hk h1 h2 h3 ↦
      hal.2.2 u hu k hk h1 h2 (ZFSet.mem_union.mpr (.inl h3))⟩
  have hD {t : ZFSet.{u}} (ht : t ∈ FS.{u}) :
      ALe t (φ ∪ K₀) s (φ ∪ K₀) → ∀ j, ZFSet.pair t j ∈ V → ZFSet.pair s j ∈ V := by
    generalize hd : dom t = d
    induction d using ZFSet.inductionOn generalizing t with
    | h d ih =>
      intro hal j hj
      rcases eq_empty_or_snoc ht with rfl | ⟨r, hr, k, hk, rfl⟩
      · rwa [(ZFSet.eq_empty s).mpr fun x hx ↦ ZFSet.notMem_empty x (hal.1 hx)]
      · rcases (subset_snoc_iff hsF hr hk).mp hal.1 with rfl | hsr
        · exact hj
        · have hal₂ : ALe r (φ ∪ K₀) s (φ ∪ K₀) := ⟨hsr, fun _ h ↦ h, fun u hu k' hk' h1 h2 ↦
            hal.2.2 u hu k' hk' h1 (h2.trans (subset_snoc r k))⟩
          refine ih (dom r) (hd ▸ dom_snoc hr hk ▸ ZFSet.mem_insert _ _) hr rfl hal₂ j ?_
          by_contra hjr
          exact hal.2.2 r hr k hk hsr (fun _ h ↦ h) (ZFSet.mem_union.mpr (.inr (hK₀m r hr k hk
            ((hKm r hr k hk).mpr ⟨j, hVw hj, hj, hjr⟩) (hG hr (hal' hal₂)))))
  have hfs : ¬ Often fun j ↦ ZFSet.pair s j ∈ V := fun ho ↦ by
    obtain ⟨j, -, hmj, hja, hj⟩ := haV s hsF ho m hm
    exact hA hsF .refl hj hja hmj
  obtain ⟨c, hc, hcb⟩ := not_often hfs
  obtain ⟨ζ, hζ, hcζ⟩ := h.surj s hsF _ hψ
  have hζ₁ : ZFSet.pair ζ ξ₁ ∈ R := (h.le_iff ζ hζ ξ₁ (hle hξ₁).1 s hsF s hsF _ hψ φ hφ hcζ hc₁).mpr
    (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  obtain ⟨η, hηζ, j, hj, hcj, hjη⟩ := hex ζ
    (h.trans hζ (hle hξ₁).1 (hle hξ₁).2 hζ₁ hξ₁) c hc
  have hη := (hle hηζ).1
  obtain ⟨t, ht, χ, hχ, hcη⟩ := h.total η hη
  have h1 := (h.le_iff η hη ζ hζ t ht s hsF χ hχ _ hψ hcη hcζ).mp hηζ
  refine ZFSet.mem_asymm hcj (hcb j hj (hD ht ⟨h1.1, fun _ h ↦ h, h1.2.2⟩ j
    ((hVo t ht j).mpr ⟨hj, fun η' hη' χ' hχ' hc' hjn ↦ ?_⟩)))
  have hθ := union_null hs hχ hχ'
  obtain ⟨ν, hν, hcν⟩ := h.surj t ht _ hθ
  exact hnp j ν (hnm _ _ _ hjn ((h.le_iff ν hν η' hη' t ht t ht _ hθ χ' hχ' hcν hc').mpr
    (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inr h)))) (hpm _ _ _ hjη ((h.le_iff ν hν η hη t ht t
      ht _ hθ χ hχ hcν hcη).mpr (.of_subset fun _ h ↦ ZFSet.mem_union.mpr (.inl h))))

/-- Filter-Laver forcing for a sequential family is robust: it keeps every narrow sequence. -/
theorem robust_null {A : ZFSet.{u}} (h : IsCopy (null N o v) R (aleph1In N) e)
    (hs : IsSequentialIn N o v) (hoN : o ∈ N) (hv : v ∈ N) (hne : ∃ a, a ∈ o) (he : e ∈ N)
    (hA : A ∈ N) (hN : Tower.Narrow N A (aleph1In N))
    (hRO : R ⊆ ZFSet.prod (aleph1In N) (aleph1In N)) : Tower.Robust N A (aleph1In N) R :=
  hN.robust_of_test hA fun _ hn _ hnm hpm hnp _ hex ↦
    exists_test_sets h hs hoN hv hne aleph1In_mem he hn hnm hpm hnp hRO hex

end FilterLaver

end TopologyByExample.Forcing
