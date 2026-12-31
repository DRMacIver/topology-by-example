/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Fusion
public import TopologyByExample.Forcing.Model.Elements
public import TopologyByExample.Forcing.PartitionForcing.Different.Wide
public import TopologyByExample.Forcing.Sequence.Subtrees
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat
import TopologyByExample.Forcing.CreatureQSet.Primitive
import TopologyByExample.Forcing.FilterMiller.Param
import TopologyByExample.Forcing.Model.Naturals
import TopologyByExample.Forcing.ProperIteration.Iterands

/-!
# The poset is proper and bounding

By fusion there is, below each condition in a suitable countable elementary submodel, a condition
for which all dense sets in the submodel are decided at some level. Hence the poset is proper, its
extensions are bounding, and it satisfies the isomorphism condition.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing PartitionForcing.Different PPointLimit ProperIteration

namespace Params

section

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y p : ZFSet.{u}}

/-- The nodes of some level of `S'` give conditions below members of `d`. -/
def Decided (d S' : ZFSet.{u}) : Prop := ∃ L : ℕ, ∀ v ∈ S', lh v = L → ∃ a ∈ d, subtreeAt S' v ⊆ a

/-- There is a parameter such that in countable elementary submodels containing it sequences of
dense sets can be decided at some level, by a fusion in which all steps have a property which is
inherited by steps with large exponents from late levels. -/
theorem exists_dense_param_of (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    {𝓡 : ZFSet.{u} → ZFSet.{u} → Prop} (h𝓡 : Definable2 V 𝓡) {n₀ k : ℕ}
    (hs : ∀ l ≥ k, ∀ S' ∈ V, D.Step T Y S' ∅ n₀ l S' → 𝓡 (zfNat l) S') :
    ∃ π ∈ V, ∀ θ N, Model V θ N → π ∈ N → ∀ 𝒞 ∈ V,
      (∀ n : ℕ, ∃ d ∈ N, ZFSet.pair (zfNat n) d ∈ 𝒞 ∧ d ⊆ D.conds V T Y ∧
        ∀ r ∈ D.conds V T Y, ∃ a ∈ d, a ⊆ r) →
      ∀ p ∈ N, D.IsCond T Y p → ∃ q ∈ V, D.IsCond T Y q ∧ ∃ (𝒯 : ℕ → ZFSet.{u}) (ℓ : ℕ → ℕ),
        𝒯 0 = p ∧ StrictMono ℓ ∧ (∀ n, q ⊆ 𝒯 n) ∧
        (∀ n, ∀ t ∈ 𝒯 n, lh t ≤ ℓ (n + 1) → t ∈ q) ∧
        ∀ n, 𝓡 (zfNat (ℓ (n + 1))) (𝒯 (n + 1)) ∧ ∃ d, ZFSet.pair (zfNat n) d ∈ 𝒞 ∧
          𝒯 (n + 1) ∈ N ∧ D.IsCond T Y (𝒯 (n + 1)) ∧ Decided d (𝒯 (n + 1)) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hCV := D.conds_mem hMV hT hY
  let C := ZFSet.sep (fun d ↦ ∀ r ∈ D.conds V T Y, ∃ a ∈ d, a ⊆ r) (powersetIn V (D.conds V T Y))
  have hC : C ∈ V := sep_mem_of_definable (by zfdef) (powersetIn_mem hCV)
  let Γ := ZFSet.pairSep (fun d y ↦ ∃ l ∈ ZFSet.omega.{u}, ∃ S' ∈ D.conds V T Y,
    y = ZFSet.pair l S' ∧ 𝓡 l S' ∧ ∃ L ∈ ZFSet.omega.{u}, ∀ v ∈ S', dom v = L →
      ∃ a ∈ d, subtreeAt S' v ⊆ a)
    C (ZFSet.prod ZFSet.omega (D.conds V T Y))
  have hΓ : Γ ∈ V := by
    refine pairSep_mem ?_ hC (prod_mem hω hCV)
    zfdef [h𝓡]
    exact .subtreeAt (.var _) (.var _)
  have hdec {d S' : ZFSet.{u}} (hS' : D.IsTree S') : (∃ L ∈ ZFSet.omega.{u}, ∀ v ∈ S', dom v = L →
      ∃ a ∈ d, subtreeAt S' v ⊆ a) ↔ Decided d S' := by
    rw [exists_mem_omega]
    exact exists_congr fun L ↦ forall₂_congr fun v hv ↦ by
      rw [dom_eq (hS'.seq hv), zfNat_injective.eq_iff]
  obtain ⟨π, hπV, hπ⟩ := exists_fusion_param (D := D) hv hMV hT hY hC hΓ
  refine ⟨π, hπV, fun θ N hN hπN 𝒞 h𝒞 hd p hpN hp ↦ ?_⟩
  obtain ⟨q, hqV, hq, 𝒯, ℓ, h⟩ := hπ θ N hN hπN 𝒞 h𝒞 p hpN hp fun n S hSN hS a haN ha haf ↦ by
    obtain ⟨d, hdN, hnd, hds, hdd⟩ := hd n
    have hdV := hN.trans hdN
    have hdC : d ∈ C := ZFSet.mem_sep.mpr ⟨(mem_powersetIn hCV).mpr ⟨hdV, hds⟩, hdd⟩
    refine ⟨d, hdN, hdC, hnd, ?_⟩
    let 𝒟 := ZFSet.sep (fun r ↦ ∃ a ∈ d, r ⊆ a) (D.conds V T Y)
    have hop : D.OpenDense V T Y 𝒟 := by
      refine ⟨sep_mem_of_definable (by zfdef) hCV,
        fun q hq ↦ ((mem_conds_of_valid hMV hv).mp (ZFSet.mem_sep.mp hq).1).2,
        fun q hq r hr hrc hrq ↦ ?_, fun r hr hrc ↦ ?_⟩
      · obtain ⟨a, ha, hqa⟩ := (ZFSet.mem_sep.mp hq).2
        exact ZFSet.mem_sep.mpr ⟨(mem_conds_of_valid hMV hv).mpr ⟨hr, hrc⟩, a, ha,
          fun _ h ↦ hqa (hrq h)⟩
      · obtain ⟨a, ha, har⟩ := hdd r ((mem_conds_of_valid hMV hv).mpr ⟨hr, hrc⟩)
        exact ⟨a, ZFSet.mem_sep.mpr ⟨hds ha, a, ha, fun _ h ↦ h⟩, har⟩
    obtain ⟨l₀, hl₀⟩ := hS.exists_step_decide hv hMV hT hY (hN.trans hSN) (hN.trans haN) ha haf
      (max n n₀)
    refine ⟨max l₀ k, fun l hl ↦ ?_⟩
    obtain ⟨S', hS'V, hS', L, -, hL⟩ := hl₀ l (by omega) 𝒟 hop
    have hS'C := (mem_conds_of_valid hMV hv).mpr ⟨hS'V, hS'.cond⟩
    exact ⟨S', hS'V, { hS' with
        big := fun t ht hl hjT ↦ (hS'.big t ht hl hjT).mono (le_max_left _ _) },
      ZFSet.mem_pairSep.mpr ⟨d, hdC, _,
      ZFSet.pair_mem_prod.mpr ⟨zfNat_mem_omega l, hS'C⟩, rfl, _, zfNat_mem_omega l, S', hS'C, rfl,
      hs l (by omega) S' hS'V ⟨hS'.cond, fun _ h ↦ h, fun _ h _ ↦ h, fun t ht hl hjT ↦
        (hS'.big t ht hl hjT).mono (le_max_right _ _),
          fun _ _ _ _ _ _ α hα ↦ (ZFSet.notMem_empty α hα).elim⟩,
      (hdec hS'.cond.tree).mpr ⟨L, fun v hv hvl ↦ (ZFSet.mem_sep.mp (hL v hv hvl)).2⟩⟩⟩
  refine ⟨q, hqV, hq, 𝒯, ℓ, h.zero, h.mono, h.sub, h.low, fun n ↦ ?_⟩
  obtain ⟨d, hnd, hdΓ⟩ := h.req n
  obtain ⟨_, -, _, -, he, l, -, S', -, he', hR, hL⟩ := ZFSet.mem_pairSep.mp hdΓ
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact ⟨hR, d, hnd, h.mem _, h.cond _, (hdec (h.cond _).tree).mp hL⟩

/-- There is a parameter such that in countable elementary submodels containing it sequences of
dense sets can be decided at some level. -/
theorem exists_dense_param (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) :
    ∃ π ∈ V, ∀ θ N, Model V θ N → π ∈ N → ∀ 𝒞 ∈ V,
      (∀ n : ℕ, ∃ d ∈ N, ZFSet.pair (zfNat n) d ∈ 𝒞 ∧ d ⊆ D.conds V T Y ∧
        ∀ r ∈ D.conds V T Y, ∃ a ∈ d, a ⊆ r) →
      ∀ p ∈ N, D.IsCond T Y p → ∃ q ∈ V, D.IsCond T Y q ∧ q ⊆ p ∧
        ∀ n : ℕ, ∃ d, ZFSet.pair (zfNat n) d ∈ 𝒞 ∧ ∃ S' ∈ N, D.IsCond T Y S' ∧ q ⊆ S' ∧
          Decided d S' := by
  have hR : Definable2 V fun _ _ : ZFSet.{u} ↦ True := .of_iff
    (DefinablePred.mem_const (M := V) (empty_mem V) 0).not fun _ _ ↦
      iff_of_true (ZFSet.notMem_empty _) trivial
  obtain ⟨π, hπV, hπ⟩ := exists_dense_param_of (D := D) hv hMV hT hY hR (n₀ := 0) (k := 0)
    fun _ _ _ _ _ ↦ trivial
  refine ⟨π, hπV, fun θ N hN hπN 𝒞 h𝒞 hd p hpN hp ↦ ?_⟩
  obtain ⟨q, hqV, hq, 𝒯, ℓ, h0, -, hsub, -, h⟩ := hπ θ N hN hπN 𝒞 h𝒞 hd p hpN hp
  refine ⟨q, hqV, hq, h0 ▸ hsub 0, fun n ↦ ?_⟩
  obtain ⟨-, d, hnd, hN', hc, hD⟩ := h n
  exact ⟨d, hnd, _, hN', hc, hsub _, hD⟩

/-- There is a parameter such that in countable elementary submodels containing it sequences of
dense sets can be decided at some level, keeping the nodes up to a given level and big sets of
labels from there on. -/
theorem exists_dense_param_big (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    (n₀ k : ℕ) : ∃ π ∈ V, ∀ θ N, Model V θ N → π ∈ N → ∀ 𝒞 ∈ V,
      (∀ n : ℕ, ∃ d ∈ N, ZFSet.pair (zfNat n) d ∈ 𝒞 ∧ d ⊆ D.conds V T Y ∧
        ∀ r ∈ D.conds V T Y, ∃ a ∈ d, a ⊆ r) →
      ∀ p ∈ N, D.IsCond T Y p →
        (∀ t ∈ p, k ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n₀ (nums (lab p t))) →
        ∃ q ∈ V, D.IsCond T Y q ∧ q ⊆ p ∧ (∀ t ∈ p, lh t ≤ k → t ∈ q) ∧
          (∀ t ∈ q, k ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n₀ (nums (lab q t))) ∧
          ∀ n : ℕ, ∃ d, ZFSet.pair (zfNat n) d ∈ 𝒞 ∧ ∃ S' ∈ N, D.IsCond T Y S' ∧ q ⊆ S' ∧
            Decided d S' := by
  have hst := definable_stepOn (D := D) hMV hT hY
  have h0 := empty_mem V
  have hkV := zfNat_mem (M := V) k
  have hnV := zfNat_mem (M := V) n₀
  have hR : Definable2 V fun l S' ↦ ∃ m ∈ V, m = zfNat n₀ ∧ ∃ e ∈ V, e = ∅ ∧
      D.StepOn V T Y S' e m l S' := by
    zfdef [hst]
    exact hst.reindex fun | 0 => 3 | 1 => 0 | 2 => 1 | 3 => 2 | _ => 3
  obtain ⟨π, hπV, hπ⟩ := exists_dense_param_of (D := D) hv hMV hT hY (n₀ := n₀) (k := k)
    (𝓡 := fun l S' ↦ zfNat k ⊆ l ∧ D.StepOn V T Y S' ∅ (zfNat n₀) l S')
    (.and (by zfdef) (hR.of_iff fun _ _ ↦ by simp [h0, hnV]))
    fun l hl S' hS'V hS' ↦ ⟨zfNat_subset_iff.mpr hl,
      (stepOn_iff hv hMV hS'.cond.tree).mpr ⟨hS'V, hS'⟩⟩
  refine ⟨π, hπV, fun θ N hN hπN 𝒞 h𝒞 hd p hpN hp hb ↦ ?_⟩
  obtain ⟨q, hqV, hq, 𝒯, ℓ, h1, hℓ, hsub, hlow, h⟩ := hπ θ N hN hπN 𝒞 h𝒞 hd p hpN hp
  have hkℓ : k ≤ ℓ 1 := zfNat_subset_iff.mp (h 0).1.1
  have hlab {n : ℕ} {t : ZFSet.{u}} (ht : t ∈ q) (hl : lh t < ℓ (n + 1)) :
      nums (lab q t) = nums (lab (𝒯 n) t) := Set.ext fun d ↦ by
    rw [mem_nums_lab, mem_nums_lab]
    refine ⟨fun h ↦ hsub n h, fun h ↦ hlow n _ h ?_⟩
    rw [lh_snoc (hq.tree.seq ht)]
    exact hl
  refine ⟨q, hqV, hq, h1 ▸ hsub 0, fun t ht hl ↦ hlow 0 t (h1 ▸ ht) (hl.trans hkℓ),
    fun t ht hl hjT ↦ ?_, fun n ↦ ?_⟩
  · by_cases hl1 : lh t < ℓ 1
    · rw [hlab ht hl1, h1]
      exact hb t (h1 ▸ hsub 0 ht) hl hjT
    obtain ⟨n, hn, hn'⟩ := exists_block hℓ (j := lh t)
      ((hℓ.monotone (Nat.zero_le 1)).trans (not_lt.mp hl1))
    obtain ⟨n, rfl⟩ : ∃ m, n = m + 1 := Nat.exists_eq_succ_of_ne_zero fun h ↦
      hl1 (by rwa [h] at hn')
    rw [hlab ht hn']
    obtain ⟨⟨-, hS⟩, -, -, -, hc, -⟩ := h n
    exact ((stepOn_iff hv hMV hc.tree).mp hS).2.big t (hsub _ ht) hn hjT
  · obtain ⟨-, d, hnd, hN', hc, hD⟩ := h n
    exact ⟨d, hnd, _, hN', hc, hsub _, hD⟩

/-- Nodes of decided conditions, for smaller conditions. -/
theorem Decided.exists_node {d S' r : ZFSet.{u}} (h : Decided d S') (hr : D.IsTree r)
    (hrS : r ⊆ S') : ∃ v ∈ r, ∃ a ∈ d, subtreeAt S' v ⊆ a := by
  obtain ⟨L, hL⟩ := h
  obtain ⟨v, hv, -, hvl⟩ := hr.exists_above hr.ne (n := L)
    (by rw [lh_empty]; omega)
  exact ⟨v, hv, hL v (hrS hv) hvl⟩

/-- If the parameters are not valid, then the poset is trivial. -/
theorem eq_full_of_not_valid (hMV : M ⊆ V) (hv : ¬D.Valid V) (hp : p ∈ D.conds V T Y) :
    p = D.full := ((mem_conds hMV).mp hp).2.resolve_right fun h ↦ hv h.1

/-- The poset is proper. -/
theorem poset_isProper (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) :
    IsProperIn V (D.poset hMV hT hY) := by
  have hCV := D.conds_mem hMV hT hY
  by_cases hv : D.Valid V
  swap
  · refine FilterMiller.isProperIn_of_param (empty_mem V) fun θ N hN _ _ _ p hp hpN ↦
      ⟨p, hp, .refl hp, hp, fun d _ hds hdd r hr ↦ ?_⟩
    obtain ⟨a, ha, har⟩ := hdd p hp
    have hap : a = p := (eq_full_of_not_valid hMV hv (hds ha)).trans
      (eq_full_of_not_valid hMV hv hp).symm
    exact ⟨a, ZFSet.mem_inter.mpr ⟨ha, hap ▸ hpN⟩, r, hr.mem_left, .refl hr.mem_left, hap ▸ hr⟩
  obtain ⟨π, hπV, hπ⟩ := exists_dense_param (D := D) hv hMV hT hY
  refine FilterMiller.isProperIn_of_param hπV fun θ N hN hPN _ hπN p hp hpN ↦ ?_
  have hNV := hN.elem.1
  let C := ZFSet.sep (fun d ↦ d ⊆ D.conds V T Y ∧ ∀ r ∈ D.conds V T Y, ∃ a ∈ d, a ⊆ r) N
  have hC : C ∈ V := sep_mem_of_definable (by zfdef) hNV
  have hPC : D.conds V T Y ∈ C :=
    ZFSet.mem_sep.mpr ⟨hPN, fun _ h ↦ h, fun r hr ↦ ⟨r, hr, fun _ h ↦ h⟩⟩
  obtain ⟨e, he, hef, hes⟩ := hasSurjectionIn_of_hasInjectionIn hC omega_mem hPC
    (isCountableIn_of_subset hC hNV ZFSet.sep_subset hN.elem.2.1)
  have hu {n d d'} (h : ZFSet.pair n d ∈ e) (h' : ZFSet.pair n d' ∈ e) : d = d' :=
    (isFunction_of_isFunc hef).2 _ _ _ h h'
  have hpc := ((mem_conds_of_valid hMV hv).mp hp).2
  obtain ⟨q, hqV, hq, hqp, h⟩ := hπ θ N hN hπN e he (fun n ↦ by
    obtain ⟨d, hd⟩ := mem_dom.mp ((dom_eq_of_isFunc hef).symm ▸ zfNat_mem_omega n)
    obtain ⟨hdN, hds, hdd⟩ := ZFSet.mem_sep.mp (ZFSet.pair_mem_prod.mp (hef.1 hd)).2
    exact ⟨d, hdN, hd, hds, hdd⟩) p hpN hpc
  have hqC := (mem_conds_of_valid hMV hv).mpr ⟨hqV, hq⟩
  refine ⟨q, hqC, (poset_le hMV hT hY).mpr ⟨hqC, hp, hqp⟩, hqC, fun d hdN hds hdd r hr ↦ ?_⟩
  obtain ⟨hrC, -, hrq⟩ := (poset_le hMV hT hY).mp hr
  obtain ⟨hrV, hrc⟩ := (mem_conds_of_valid hMV hv).mp hrC
  obtain ⟨n, hn, hnd⟩ := hes d (ZFSet.mem_sep.mpr ⟨hdN, hds, fun r hr ↦ by
    obtain ⟨a, ha, har⟩ := hdd r hr
    exact ⟨a, ha, ((poset_le hMV hT hY).mp har).2.2⟩⟩)
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨d', hd', S', hS'N, hS', hqS, hdec⟩ := h n
  obtain rfl := hu hnd hd'
  have hrS : r ⊆ S' := fun _ h ↦ hqS (hrq h)
  obtain ⟨v, hvr, a, ha, hva⟩ := hdec.exists_node hrc.tree hrS
  have hvS := hrS hvr
  -- The member of the dense set can be found in the submodel.
  have hS'c : IsCountableIn V S' := isCountableIn_of_subset (hN.trans hS'N)
    (finSeqs_mem_of_mem omega_mem) (fun _ h ↦ hS'.tree.seq h) isCountableIn_finSeqs_omega
  have hvN : v ∈ N := hN.countable_subset hS'N hS'c hvS
  obtain ⟨a, haN, ha, hSa⟩ := hN.witness hdN
    (P := fun a ↦ ∀ x ∈ S', (x ⊆ v ∨ v ⊆ x) → x ∈ a)
    (R := fun ρ ↦ ∀ x ∈ ρ 1, (x ⊆ ρ 2 ∨ ρ 2 ⊆ x) → x ∈ ρ 0)
    (.ball 1 (((PureDelta0.subset 0 3).or (.subset 3 0)).imp (.mem 0 1))) [S', v]
    (by simp [hS'N, hvN]) (fun _ _ ↦ Iff.rfl)
    ⟨a, ha, fun x hx h ↦ hva (mem_subtreeAt.mpr ⟨hx, h⟩)⟩
  have hvV := trans hrV hvr
  have hcC := (mem_conds_of_valid hMV hv).mpr ⟨subtreeAt_mem hrV hvV, hrc.isCond_cone hvr⟩
  refine ⟨a, ZFSet.mem_inter.mpr ⟨ha, haN⟩, subtreeAt r v, hcC,
    (poset_le hMV hT hY).mpr ⟨hcC, hrC, subtreeAt_subset⟩,
    (poset_le hMV hT hY).mpr ⟨hcC, hds ha, fun x hx ↦ ?_⟩⟩
  obtain ⟨hx, hxv⟩ := mem_subtreeAt.mp hx
  exact hSa x (hrS hx) hxv

/-- The poset satisfies the isomorphism condition. -/
theorem poset_isPicIn (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V) :
    IsPicIn V (D.poset hMV hT hY) :=
  isPicIn_of_finSeqs (poset_isProper hMV hT hY) fun _ hp _ h ↦
    full_sub (((mem_powersetIn (hMV D.full_mem)).mp (ZFSet.mem_sep.mp
      (show _ ∈ D.conds V T Y from hp)).1).2 h)

/-- Read a sequence of dense sets at finite levels, retaining the required
norm from level `k` onwards. The sets need not be closed under strengthening. -/
theorem exists_levels_dense (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    {R : ZFSet.{u}} (hR : R ∈ V)
    (hd : ∀ n ∈ ZFSet.omega, ∀ r ∈ D.conds V T Y, ∃ a ∈ D.conds V T Y,
      a ⊆ r ∧ ZFSet.pair n a ∈ R) (hp : p ∈ D.conds V T Y) {n₀ k : ℕ}
    (hb : ∀ t ∈ p, k ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n₀ (nums (lab p t))) :
    ∃ q ∈ D.conds V T Y, q ⊆ p ∧ (∀ t ∈ p, lh t ≤ k → t ∈ q) ∧
      (∀ t ∈ q, k ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n₀ (nums (lab q t))) ∧
      ∀ n : ℕ, ∃ L : ℕ, ∀ v ∈ q, lh v = L →
        ∃ a ∈ D.conds V T Y, ZFSet.pair (zfNat n) a ∈ R ∧ subtreeAt q v ⊆ a := by
  have hCV := D.conds_mem hMV hT hY
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hpV := trans hCV hp
  have hpc := ((mem_conds_of_valid hMV hv).mp hp).2
  obtain ⟨π, hπV, hπ⟩ := exists_dense_param_big (D := D) hv hMV hT hY n₀ k
  obtain ⟨θ, N, hN, hx⟩ := PartitionForcing.exists_model (V := V) (xs := [π, R, D.conds V T Y, p])
    (by simp [hπV, hR, hCV, hpV])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hx
  obtain ⟨hπN, hRN, hCN, hpN⟩ := hx
  have hNV := hN.elem.1
  let 𝒞 := ZFSet.pairSep (fun n d ↦ d ⊆ D.conds V T Y ∧ ∀ a ∈ D.conds V T Y,
    a ∈ d ↔ ZFSet.pair n a ∈ R) ZFSet.omega N
  obtain ⟨q, hqV, hq, hqp, hql, hqb, h⟩ := hπ θ N hN hπN 𝒞
    (pairSep_mem (by zfdef) hω hNV) (fun n ↦ by
    have hnN := elemSubmodel_omega_subset hN.mem hN.regular hN.omega hN.elem.2.2 ⟨_, hpN⟩
      (zfNat_mem_omega n)
    refine ⟨_, hN.section_mem hCN hRN hnN, ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _,
      hN.section_mem hCN hRN hnN, rfl, ZFSet.sep_subset, fun a ha ↦
        ZFSet.mem_sep.trans (and_iff_right ha)⟩, ZFSet.sep_subset, fun r hr ↦ ?_⟩
    obtain ⟨a, ha, har, ha'⟩ := hd _ (zfNat_mem_omega n) _ hr
    exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, ha'⟩, har⟩) p hpN hpc hb
  have hqC := (mem_conds_of_valid hMV hv).mpr ⟨hqV, hq⟩
  refine ⟨q, hqC, hqp, hql, hqb, fun n ↦ ?_⟩
  obtain ⟨d, hnd, S', hS'N, hS', hqS, L, hL⟩ := h n
  refine ⟨L, fun v hv hvl ↦ ?_⟩
  obtain ⟨a, ha, hva⟩ := hL v (hqS hv) hvl
  obtain ⟨_, -, _, -, he, hds, hd⟩ := ZFSet.mem_pairSep.mp hnd
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  have hca : subtreeAt q v ⊆ a := fun x hx ↦
    hva (mem_subtreeAt.mpr ⟨hqS (subtreeAt_subset hx), (mem_subtreeAt.mp hx).2⟩)
  exact ⟨a, hds ha, (hd a (hds ha)).mp ha, hca⟩

/-- Below a condition there is one all of whose nodes of late levels decide a given value of a
function with a given table. The nodes up to a given level are kept, and the sets of labels are big
from there on. -/
theorem exists_levels_big (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    {X E : ZFSet.{u}} (hE : Table (D.poset hMV hT hY) p X E) (hp : p ∈ D.conds V T Y) {n₀ k : ℕ}
    (hb : ∀ t ∈ p, k ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n₀ (nums (lab p t))) :
    ∃ q ∈ D.conds V T Y, q ⊆ p ∧ (∀ t ∈ p, lh t ≤ k → t ∈ q) ∧
      (∀ t ∈ q, k ≤ lh t → zfNat (lh t) ∈ T → D.BigAt (lh t) n₀ (nums (lab q t))) ∧
      ∀ n : ℕ, ∃ L : ℕ, ∀ v ∈ q, lh v = L →
      ∃ x ∈ X, ZFSet.pair (subtreeAt q v) (ZFSet.pair (zfNat n) x) ∈ E := by
  have hCV := D.conds_mem hMV hT hY
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hEV := hE.mem
  have hX := hE.set
  have hpV := trans hCV hp
  have hdown {s t n x : ZFSet.{u}} (hs : ZFSet.pair s (ZFSet.pair n x) ∈ E)
      (ht : t ∈ D.conds V T Y) (hts : t ⊆ s) : ZFSet.pair t (ZFSet.pair n x) ∈ E :=
    hE.down _ _ _ _ hs ((poset_le hMV hT hY).mpr ⟨ht, (hE.sub _ _ _ hs).1, hts⟩)
  let R := ZFSet.pairSep (fun n a ↦ (¬∃ t ∈ D.conds V T Y, t ⊆ a ∧ t ⊆ p) ∨
    ∃ x ∈ X, ZFSet.pair a (ZFSet.pair n x) ∈ E) ZFSet.omega (D.conds V T Y)
  have hR : R ∈ V := pairSep_mem (by zfdef) hω hCV
  have hRi {n a : ZFSet.{u}} : ZFSet.pair n a ∈ R ↔ n ∈ ZFSet.omega ∧ a ∈ D.conds V T Y ∧
      ((¬∃ t ∈ D.conds V T Y, t ⊆ a ∧ t ⊆ p) ∨ ∃ x ∈ X, ZFSet.pair a (ZFSet.pair n x) ∈ E) := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨hn, ha, h⟩ ↦ ⟨n, hn, a, ha, rfl, h⟩⟩
    rintro ⟨_, hn, _, ha, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hn, ha, h⟩
  obtain ⟨q, hqC, hqp, hql, hqb, h⟩ := exists_levels_dense hv hMV hT hY hR (by
    intro n hn r hr
    by_cases hc : ∃ t ∈ D.conds V T Y, t ⊆ r ∧ t ⊆ p
    · obtain ⟨t, ht, htr, htp⟩ := hc
      obtain ⟨a, hat, x, hx⟩ := hE.dense n hn t ((poset_le hMV hT hY).mpr ⟨ht, hp, htp⟩)
      obtain ⟨haC, -, hat⟩ := (poset_le hMV hT hY).mp hat
      exact ⟨a, haC, fun _ h ↦ htr (hat h), hRi.mpr ⟨hn, haC, .inr ⟨x, (hE.sub _ _ _ hx).2.2, hx⟩⟩⟩
    · exact ⟨r, hr, fun _ h ↦ h, hRi.mpr ⟨hn, hr, .inl hc⟩⟩) hp hb
  have hcC {r v : ZFSet.{u}} (hr : r ∈ D.conds V T Y) (hv' : v ∈ r) :
      subtreeAt r v ∈ D.conds V T Y := by
    obtain ⟨hrV, hrc⟩ := (mem_conds_of_valid hMV hv).mp hr
    exact (mem_conds_of_valid hMV hv).mpr ⟨subtreeAt_mem hrV (trans hrV hv'), hrc.isCond_cone hv'⟩
  refine ⟨q, hqC, hqp, hql, hqb, fun n ↦ ?_⟩
  obtain ⟨L, hL⟩ := h n
  refine ⟨L, fun v hv hvl ↦ ?_⟩
  obtain ⟨a, _, ha, hca⟩ := hL v hv hvl
  rcases (hRi.mp ha).2.2 with h | ⟨x, hx, hxE⟩
  · exact (h ⟨_, hcC hqC hv, hca, fun _ h ↦ hqp (subtreeAt_subset h)⟩).elim
  · exact ⟨x, hx, hdown hxE (hcC hqC hv) hca⟩

/-- Below a condition there is one all of whose nodes of late levels decide a given value of a
function with a given table. -/
theorem exists_levels (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    {X E : ZFSet.{u}} (hE : Table (D.poset hMV hT hY) p X E) (hp : p ∈ D.conds V T Y) :
    ∃ q ∈ D.conds V T Y, q ⊆ p ∧ ∀ n : ℕ, ∃ L : ℕ, ∀ v ∈ q, lh v = L →
      ∃ x ∈ X, ZFSet.pair (subtreeAt q v) (ZFSet.pair (zfNat n) x) ∈ E := by
  obtain ⟨k, hk⟩ := ((mem_conds_of_valid hMV hv).mp hp).2.big 0
  obtain ⟨q, hq, hqp, -, -, h⟩ := exists_levels_big hv hMV hT hY hE hp hk
  exact ⟨q, hq, hqp, h⟩

/-- Steps to conditions all of whose nodes of late levels decide a given value of a function with a
given table are possible from all late levels. -/
theorem IsCond.exists_step_levels (hpc : D.IsCond T Y p) (hv : D.Valid V) (hMV : M ⊆ V)
    (hT : T ∈ V) (hY : Y ∈ V) (hpV : p ∈ V) {X E a : ZFSet.{u}}
    (hE : Table (D.poset hMV hT hY) p X E) (haV : a ∈ V) (ha : a ⊆ aleph1In M)
    (haf : {z | z ∈ a}.Finite) (n : ℕ) : ∃ l₀, ∀ l ≥ l₀, ∃ q ∈ V, D.Step T Y p a n l q ∧
      ∀ j : ℕ, ∃ L : ℕ, ∀ v ∈ q, lh v = L →
        ∃ x ∈ X, ZFSet.pair (subtreeAt q v) (ZFSet.pair (zfNat j) x) ∈ E := by
  obtain ⟨l₀, h⟩ := hpc.exists_step hv hMV hT hY hpV haV ha haf n
  refine ⟨l₀, fun l hl ↦ ?_⟩
  obtain ⟨r, hrV, hr⟩ := h l hl
  have hpC := (mem_conds_of_valid hMV hv).mpr ⟨hpV, hpc⟩
  have hrC := (mem_conds_of_valid hMV hv).mpr ⟨hrV, hr.cond⟩
  obtain ⟨q, hqC, hqr, hql, hqb, hq⟩ := exists_levels_big hv hMV hT hY
    (hE.below ((poset_le hMV hT hY).mpr ⟨hrC, hpC, hr.sub⟩)) hrC hr.big
  obtain ⟨hqV, hqc⟩ := (mem_conds_of_valid hMV hv).mp hqC
  exact ⟨q, hqV, hr.trans hqc hqr hql hqb, hq⟩

/-- Names of functions are captured by sequences of finite sets below some conditions. -/
private theorem exists_fat (hv : D.Valid V) (hMV : M ⊆ V) (hT : T ∈ V) (hY : Y ∈ V)
    {X E : ZFSet.{u}} (hE : Table (D.poset hMV hT hY) p X E) (hp : p ∈ D.conds V T Y) :
    ∃ q, (D.poset hMV hT hY).Le q p ∧ ∃ S, Fat V X S ∧
      ∀ n ∈ ZFSet.omega, Hit (D.poset hMV hT hY) E q S n := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hEV := hE.mem
  have hX := hE.set
  have hdown {s t n x : ZFSet.{u}} (hs : ZFSet.pair s (ZFSet.pair n x) ∈ E)
      (ht : t ∈ D.conds V T Y) (hts : t ⊆ s) : ZFSet.pair t (ZFSet.pair n x) ∈ E :=
    hE.down _ _ _ _ hs ((poset_le hMV hT hY).mpr ⟨ht, (hE.sub _ _ _ hs).1, hts⟩)
  obtain ⟨q, hqC, hqp, hlev⟩ := exists_levels hv hMV hT hY hE hp
  obtain ⟨hqV, hq⟩ := (mem_conds_of_valid hMV hv).mp hqC
  have hqt := hq.tree
  have hcC {r v : ZFSet.{u}} (hr : r ∈ D.conds V T Y) (hv' : v ∈ r) :
      subtreeAt r v ∈ D.conds V T Y := by
    obtain ⟨hrV, hrc⟩ := (mem_conds_of_valid hMV hv).mp hr
    exact (mem_conds_of_valid hMV hv).mpr ⟨subtreeAt_mem hrV (trans hrV hv'), hrc.isCond_cone hv'⟩
  let S := ZFSet.pairSep (fun i x ↦ ∃ v ∈ q, ZFSet.pair (subtreeAt q v) (ZFSet.pair i x) ∈ E ∧
    ∀ w ∈ q, w ⊆ v → w ≠ v → ∀ x' ∈ X, ZFSet.pair (subtreeAt q w) (ZFSet.pair i x') ∉ E) ZFSet.omega
    X
  have hS : S ∈ V := by
    refine pairSep_mem ?_ hω hX
    zfdef
    all_goals exact .subtreeAt (.const hqV) (.var _)
  refine ⟨q, (poset_le hMV hT hY).mpr ⟨hqC, hp, hqp⟩, S, ⟨hS, fun z hz ↦ ?_, fun n ↦ ?_⟩,
    fun n hn s hs ↦ ?_⟩
  · obtain ⟨i, hi, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩
  · obtain ⟨L, hL⟩ := hlev n
    have hfin : (⋃ j ∈ Set.Iic L, {t | t ∈ D.full ∧ lh t = j}).Finite :=
      (Set.finite_Iic L).biUnion fun j _ ↦ D.finite_level j
    have key : ∀ x ∈ slice S n, ∃ v ∈ ⋃ j ∈ Set.Iic L, {t | t ∈ D.full ∧ lh t = j},
        ZFSet.pair (subtreeAt q v) (ZFSet.pair (zfNat n) x) ∈ E := by
      intro x hx
      obtain ⟨_, -, _, -, he, v, hvq, hvE, hmin⟩ := ZFSet.mem_pairSep.mp hx
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      refine ⟨v, Set.mem_iUnion₂.mpr ⟨lh v, ?_, hqt.sub hvq, rfl⟩, hvE⟩
      by_contra hvl
      obtain ⟨w, hw, hwv, hwl⟩ := exists_cut (n := L) (hqt.seq hvq)
        (by have := Set.mem_Iic.not.mp hvl; omega)
      have hwq := hq.down v hvq w hw hwv
      obtain ⟨x', hx', hxE⟩ := hL w hwq hwl
      exact hmin w hwq hwv (by rintro rfl; exact hvl (Set.mem_Iic.mpr hwl.le)) x' hx' hxE
    choose! g hg hgE using key
    exact Set.Finite.of_injOn (f := g) (fun x hx ↦ hg x hx) (fun x hx y hy he ↦
      hE.uniq _ _ _ _ (hgE x hx) (he ▸ hgE y hy)) hfin
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨hsC, -, hsq⟩ := (poset_le hMV hT hY).mp hs
    have hsc := ((mem_conds_of_valid hMV hv).mp hsC).2
    obtain ⟨L, hL⟩ := hlev n
    obtain ⟨v, hvs, -, hvl⟩ := hsc.tree.exists_above hsc.ne (n := L) (by rw [lh_empty]; omega)
    -- The shortest initial segment which decides the value.
    classical
    have hex : ∃ m, ∃ w ∈ q, w ⊆ v ∧ lh w = m ∧
        ∃ x ∈ X, ZFSet.pair (subtreeAt q w) (ZFSet.pair (zfNat n) x) ∈ E :=
      ⟨L, v, hsq hvs, fun _ h ↦ h, hvl, hL v (hsq hvs) hvl⟩
    obtain ⟨w, hwq, hwv, hwl, x, hx, hxE⟩ := Nat.find_spec hex
    have hws := hsc.down v hvs w (hqt.seq hwq) hwv
    refine ⟨subtreeAt s w, (poset_le hMV hT hY).mpr ⟨hcC hsC hws, hsC, subtreeAt_subset⟩, x,
      hdown hxE (hcC hsC hws) fun y hy ↦
      mem_subtreeAt.mpr ⟨hsq (subtreeAt_subset hy), (mem_subtreeAt.mp hy).2⟩,
      ZFSet.mem_pairSep.mpr ⟨_, hn, x, hx, rfl, w, hwq, hxE, fun w' hw' hww hne x' hx' hxE' ↦ ?_⟩⟩
    refine Nat.find_min hex (m := lh w') ?_ ⟨w', hw', fun _ h ↦ hwv (hww h), rfl, x', hx', hxE'⟩
    have hle := lh_mono (hqt.seq hw') (hqt.seq hwq) hww
    rcases hle.lt_or_eq with h | h
    · omega
    · exact (hne (eq_of_lh (hqt.seq hw') (hqt.seq hwq) hww h.ge)).elim

end

variable {M N : CTM.{u}} {D : Params M.carrier} {T Y : ZFSet.{u}}

/-- The poset gives bounding extensions. -/
theorem poset_bounding (hMN : M.carrier ⊆ N.carrier) (hT : T ∈ N.carrier) (hY : Y ∈ N.carrier) :
    GivesBounding N (D.poset hMN hT hY) := fun H hH ↦ by
  refine bounding_of_hit hH fun X p E hE hp ↦ ?_
  by_cases hv : D.Valid N.carrier
  · exact exists_fat hv hMN hT hY hE hp
  have hEV := hE.mem
  have hpV := trans (D.poset hMN hT hY).P_mem hp
  let S := ZFSet.pairSep (fun i x ↦ ZFSet.pair p (ZFSet.pair i x) ∈ E) ZFSet.omega X
  have huniq {s} (hs : (D.poset hMN hT hY).Le s p) : s = p :=
    (eq_full_of_not_valid hMN hv hs.mem_left).trans (eq_full_of_not_valid hMN hv hp).symm
  refine ⟨p, .refl hp, S, ⟨pairSep_mem (by zfdef) omega_mem hE.set, fun z hz ↦ ?_, fun n ↦ ?_⟩,
    fun n hn s hs ↦ ?_⟩
  · obtain ⟨i, hi, x, hx, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hi, hx⟩
  · refine Set.Subsingleton.finite fun x hx y hy ↦ ?_
    obtain ⟨_, -, _, -, he, h⟩ := ZFSet.mem_pairSep.mp hx
    obtain ⟨_, -, _, -, he', h'⟩ := ZFSet.mem_pairSep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp he'
    exact hE.uniq _ _ _ _ h (h1 ▸ h')
  · obtain ⟨t, hts, x, hx⟩ := hE.dense n hn s hs
    exact ⟨t, hts, x, hx, ZFSet.mem_pairSep.mpr ⟨n, hn, x, (hE.sub _ _ _ hx).2.2, rfl,
      huniq (hts.trans hs) ▸ hx⟩⟩

end Params

end TopologyByExample.Forcing.CreatureQSet
