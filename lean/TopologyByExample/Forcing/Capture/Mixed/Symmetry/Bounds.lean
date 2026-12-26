/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Interface
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Maximal
public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.Tokens
public import TopologyByExample.Forcing.Capture.Mixed.Horizontal.Guided
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Capture.Mixed.Targets.Check

/-!
# Support bounds and small codes for the symmetric preparation

Under CH, the symmetric preparation `R = symPrep M.carrier κ hκ` has the `ℵ₂`-chain
condition and adds no new countable subsets of ground sets. Consequently:

1. For any `R`-name `τ` and any ground set `U` of size at most `ℵ₁`, membership in
   `val G τ ∩ U` is completely determined by the restriction of `G` to conditions whose
   `symSupport` lies in a single ground set `S ⊆ κ` of size at most `ℵ₁`.
2. Every horizontal condition (a countable partial function into `letters × ω₁` or
   `letters`) and every token-indexed pattern condition (a countable partial function
   from `tokSet ⊆ P(ω₁)` into `letters`) is a `CaptureSymmetry.Simple` code.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CapturePatterns CaptureHorizontal

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}}
  {B C D E F K S T U X Y Z a b c d e f g h i j k p q r s t u v w x y z α β γ κ π : ZFSet.{u}}
  {G G' : Set ZFSet.{u}}

/-! ### Support bounds via `ℵ₂`-cc -/

/-- A maximal antichain in `symPrep` under CH has size at most `ℵ₁`. -/
theorem size_antichain_symPrep (hCH : CHIn V) (hκ : κ ∈ V)
    {A : ZFSet.{u}} (hA : A ∈ antichainsIn V (symPrep V κ hκ)) :
    HasInjectionIn V A (aleph1In V) := by
  obtain ⟨hAm, hanti⟩ := (mem_antichainsIn (symPrep V κ hκ)).mp hA
  exact symPrep_cc hCH hκ A hAm hanti

/-- The union of `symSupport` over a `≤ ℵ₁`-sized set of `symPrep` conditions
is a subset of `κ` of size at most `ℵ₁`. -/
theorem symSupport_union_small {hκ : κ ∈ V} {A : ZFSet.{u}}
    (hAm : A ∈ V) (hAsub : A ⊆ (symPrep V κ hκ).P)
    (hAsz : HasInjectionIn V A (aleph1In V)) :
    let S := ZFSet.sUnion (ZFSet.range (fun p : A ↦ symSupport p.val))
    S ∈ V ∧ S ⊆ κ ∧ HasInjectionIn V S (aleph1In V) := by
  have hR_fn_def : Definable2 V (fun p s ↦ s = symSupport p) := by
    have hd : Definable2 V (fun p s ↦ ∀ α ∈ V, α ∈ s ↔
        (∃ a ∈ V, a = fst p ∧ ∃ t ∈ a, ∃ v ∈ V, ZFSet.pair α v ∈ t) ∨
        (∃ q ∈ V, q = snd p ∧ ∃ z ∈ V, ∃ v ∈ V, ZFSet.pair z v ∈ q ∧
          ∃ w ∈ V, w = fst z ∧ w = α)) := by
      zfdef [definable_fst (V := V), definable_snd (V := V)]
    refine hd.of_iff fun ρ hρ ↦ ?_
    change _ ↔ ρ 1 = symSupport (ρ 0)
    have hiff_α (α : ZFSet.{u}) (hα : α ∈ V) :
        ((∃ a ∈ V, a = fst (ρ 0) ∧ ∃ t ∈ a, ∃ v ∈ V, ZFSet.pair α v ∈ t) ∨
        (∃ q ∈ V, q = snd (ρ 0) ∧ ∃ z ∈ V, ∃ v ∈ V, ZFSet.pair z v ∈ q ∧
          ∃ w ∈ V, w = fst z ∧ w = α)) ↔ α ∈ symSupport (ρ 0) := by
      rw [mem_symSupport, mem_support]
      constructor
      · rintro (⟨_, -, rfl, t, ht, v, -, hv⟩ | ⟨_, -, rfl, z, _, v, -, hv, _, -, rfl, rfl⟩)
        · exact .inl ⟨t, ht, mem_dom.mpr ⟨v, hv⟩⟩
        · exact .inr ⟨z, mem_dom.mpr ⟨v, hv⟩, rfl⟩
      · rintro (⟨t, ht, hd⟩ | ⟨z, hd, rfl⟩)
        · obtain ⟨v, hv⟩ := mem_dom.mp hd
          have htV := TransitiveModel.trans (fst_mem (hρ 0)) ht
          exact .inl ⟨fst (ρ 0), fst_mem (hρ 0), rfl, t, ht, v,
            snd_pair α v ▸ snd_mem (TransitiveModel.trans htV hv), hv⟩
        · obtain ⟨v, hv⟩ := mem_dom.mp hd
          have hzV := fst_pair z v ▸ fst_mem (TransitiveModel.trans (snd_mem (hρ 0)) hv)
          exact .inr ⟨snd (ρ 0), snd_mem (hρ 0), rfl, z, hzV, v,
            snd_pair z v ▸ snd_mem (TransitiveModel.trans (snd_mem (hρ 0)) hv),
            hv, fst z, fst_mem hzV, rfl, rfl⟩
    constructor
    · intro heq; ext α
      by_cases hα : α ∈ V
      · rw [heq α hα, hiff_α α hα]
      · exact ⟨fun h ↦ (hα (TransitiveModel.trans (hρ 1) h)).elim,
          fun h ↦ (hα (TransitiveModel.trans (symSupport_mem (hρ 0)) h)).elim⟩
    · intro heq α hα; rw [heq, hiff_α α hα]
  obtain ⟨R, hRm, hRiff⟩ := replacement_of_definable hR_fn_def hAm fun p hp ↦
    ⟨symSupport p, ⟨symSupport_mem (TransitiveModel.trans hAm hp), rfl⟩, fun _ h ↦ h.2⟩
  let F := ZFSet.pairSep (fun p s ↦ s = symSupport p) A R
  have hFm : F ∈ V := pairSep_mem hR_fn_def hAm hRm
  have hFfunc : A.IsFunc R F := ⟨Filling.pairSep_subset, fun p hp ↦
    ⟨symSupport p, Filling.pair_mem_pairSep.mpr
      ⟨hp, (hRiff _).mpr ⟨symSupport_mem (TransitiveModel.trans hAm hp), p, hp, rfl⟩, rfl⟩,
      fun _ hs ↦ (Filling.pair_mem_pairSep.mp hs).2.2⟩⟩
  have hReq : ZFSet.range (fun p : A ↦ symSupport p.val) = ran F := by
    ext s; rw [ZFSet.mem_range, mem_ran]
    constructor
    · rintro ⟨⟨p, hp⟩, he⟩
      exact ⟨p, Filling.pair_mem_pairSep.mpr
        ⟨hp, (hRiff _).mpr ⟨he ▸ symSupport_mem (TransitiveModel.trans hAm hp), p, hp, he.symm⟩,
          he.symm⟩⟩
    · rintro ⟨p, hp⟩
      obtain ⟨hpA, -, he⟩ := Filling.pair_mem_pairSep.mp hp
      exact ⟨⟨p, hpA⟩, he.symm⟩
  have hSsz : HasInjectionIn V (ZFSet.sUnion (ran F)) (aleph1In V) :=
    hasInjectionIn_sUnion_of_indexed_card aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
      hAm hAsz hFm (isFunction_of_isFunc hFfunc)
      (dom_eq_of_isFunc hFfunc)
      fun p hp ↦ by
        obtain ⟨y, hy, _⟩ := hFfunc.2 p hp
        have heq := apply_eq_of_mem (isFunction_of_isFunc hFfunc) hy
        rw [heq, (Filling.pair_mem_pairSep.mp hy).2.2]
        exact hasInjectionIn_trans (symSupport_mem (TransitiveModel.trans hAm hp))
          omega_mem aleph1In_mem (symSupport_spec (hAsub hp)).2
          (hasInjectionIn_of_subset omega_mem omega_subset_aleph1In)
  have hSm : ZFSet.sUnion (ran F) ∈ V := sUnion_mem (ran_mem hFm)
  have hSsub : ZFSet.sUnion (ran F) ⊆ κ := fun α hα ↦ by
    obtain ⟨s, hs, hαs⟩ := ZFSet.mem_sUnion.mp hα
    obtain ⟨p, hp⟩ := mem_ran.mp hs
    obtain ⟨hpA, -, rfl⟩ := Filling.pair_mem_pairSep.mp hp
    exact (symSupport_spec (hAsub hpA)).1 hαs
  change ZFSet.sUnion (ZFSet.range (fun p : A ↦ symSupport p.val)) ∈ V ∧ _ ∧ _
  rw [hReq]
  exact ⟨hSm, hSsub, hSsz⟩

/-- For any `R`-name `τ` and any ground set `U` of size at most `ℵ₁`, there is a ground
subset `S ⊆ κ` of size at most `ℵ₁` such that any two `R`-generics agreeing on all
conditions with `symSupport ⊆ S` agree on `val G τ ∩ U`. -/
theorem exists_deciding_bound (hCH : CHIn M.carrier) {hκ : κ ∈ M.carrier}
    {τ U : ZFSet.{u}} (hτm : τ ∈ M.carrier) (hτn : IsName (symPrep M.carrier κ hκ).P τ)
    (hUm : U ∈ M.carrier) (hUsz : HasInjectionIn M.carrier U (aleph1In M.carrier)) :
    ∃ S ∈ M.carrier, S ⊆ κ ∧ HasInjectionIn M.carrier S (aleph1In M.carrier) ∧
      ∀ G G' (_hG : IsGeneric (symPrep M.carrier κ hκ) G)
        (_hG' : IsGeneric (symPrep M.carrier κ hκ) G'),
        (∀ p ∈ (symPrep M.carrier κ hκ).P, symSupport p ⊆ S → (p ∈ G ↔ p ∈ G')) →
        ∀ u ∈ U, u ∈ val G τ ↔ u ∈ val G' τ := by
  let P := symPrep M.carrier κ hκ
  have hck : Definable2 M.carrier (fun c x ↦ c = check P.one x) := by
    obtain ⟨φ, hφ⟩ := CaptureMarks.checked_any.{u}
    have h1m : P.one ∈ M.carrier := P.one_mem
    refine ⟨φ.reindex (fun | 0 => 0 | 1 => 1 | _ => 2),
      fun _ ↦ P.one, fun _ ↦ h1m, fun ρ hρ ↦ ?_⟩
    rw [realize_reindex]
    let η : ℕ → ZFSet.{u} := fun | 0 => ρ 0 | 1 => P.one | _ => ρ 1
    have hcomp : interleave ρ (fun _ ↦ P.one) ∘ (fun | 0 => 0 | 1 => 1 | _ => 2) = η := by
      funext i; rcases i with _ | _ | _ | i <;> simp [interleave, η]
    rw [hcomp]
    exact (hφ M.carrier η
      (fun i ↦ by rcases i with _ | _ | i <;> [exact hρ 0; exact h1m; exact hρ 1])).symm
  -- For each `u ∈ U`, pick a maximal antichain `A_u` deciding `check u ∈ τ`.
  let Rrel (u A : ZFSet.{u}) : Prop :=
    A ∈ antichainsIn M.carrier P ∧
      (∀ p ∈ P.P, ∃ q ∈ A, P.Compat p q) ∧
      ∀ p ∈ A, ForcesMem P p (check P.one u) τ ∨
        (∀ q ∈ P.P, P.Le q p → ¬ ForcesMem P q (check P.one u) τ)
  have hdec (u : ZFSet.{u}) (hu : u ∈ U) : ∃ A ∈ M.carrier, Rrel u A := by
    have huM := TransitiveModel.trans hUm hu
    let Q := ZFSet.sep (fun p ↦ ForcesMem P p (check P.one u) τ ∨
        (∀ q ∈ P.P, P.Le q p → ¬ ForcesMem P q (check P.one u) τ)) P.P
    have hQm : Q ∈ M.carrier := by
      have hfm := definable3_forcesMem P
      let cu := check P.one u
      have hcm : cu ∈ M.carrier := check_mem P.one_mem huM
      let PP := P.P
      let PL := P.le
      have hPP := P.P_mem
      have hPL := P.le_mem
      exact sep_mem_of_definable (by
        have hd : Definable1 M.carrier (fun p ↦ ForcesMem P p cu τ ∨
            (∀ q ∈ PP, ZFSet.pair q p ∈ PL → ¬ ForcesMem P q cu τ)) := by zfdef [hfm]
        exact hd) P.P_mem
    have hQdense : P.IsDense Q := fun p hp ↦ by
      by_cases h : ∃ q ∈ P.P, P.Le q p ∧ ForcesMem P q (check P.one u) τ
      · obtain ⟨q, hq, hqp, hfq⟩ := h
        exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, .inl hfq⟩, hqp⟩
      · refine ⟨p, ZFSet.mem_sep.mpr ⟨hp, .inr fun q hq hqp hfq ↦ h ⟨q, hq, hqp, hfq⟩⟩,
          P.le_refl p hp⟩
    obtain ⟨A, hAant, hAQ, hAmax⟩ := exists_max_antichain_in_subset P hQm ZFSet.sep_subset
    have hAm := ((mem_antichainsIn P).mp hAant).1
    refine ⟨A, hAm, hAant, fun p hp ↦ ?_, fun p hp ↦ (ZFSet.mem_sep.mp (hAQ hp)).2⟩
    obtain ⟨d, hdQ, hdp⟩ := hQdense p hp
    obtain ⟨q, hqA, w, hw, hwd, hwq⟩ := hAmax d hdQ
    exact ⟨q, hqA, w, hw, hwd.trans hdp, hwq⟩
  have hRdef : Definable2 M.carrier Rrel := by
    have hfm := definable3_forcesMem P
    have hAC := antichainsIn_mem P
    let PP := P.P
    let PL := P.le
    have hPP := P.P_mem
    have hPL := P.le_mem
    have h : Definable2 M.carrier (fun u A ↦
        A ∈ antichainsIn M.carrier P ∧
        (∀ p ∈ PP, ∃ q ∈ A, ∃ w ∈ PP, ZFSet.pair w p ∈ PL ∧ ZFSet.pair w q ∈ PL) ∧
        ∀ p ∈ A, ∃ c ∈ M.carrier, c = check P.one u ∧
          (ForcesMem P p c τ ∨
            ∀ q ∈ PP, ZFSet.pair q p ∈ PL → ¬ ForcesMem P q c τ)) := by
      zfdef [hfm, hck]
    refine h.of_iff fun ρ hρ ↦ ?_
    unfold Rrel
    refine and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall₂_congr fun p _ ↦ ?_
    exact ⟨fun ⟨_, _, he, hf⟩ ↦ he ▸ hf,
      fun hf ↦ ⟨check P.one (ρ 0), check_mem P.one_mem (hρ 0), rfl, hf⟩⟩
  obtain ⟨B, hBm, hBcov⟩ := collection_of_definable hRdef hUm hdec
  obtain ⟨F, hFm, hFfunc, hFrel⟩ := exists_selector_of_definable hUm hBm hRdef hBcov
  let UA := ZFSet.sUnion (ran F)
  have hUAm : UA ∈ M.carrier := sUnion_mem (ran_mem hFm)
  have hUAsub : UA ⊆ P.P := fun p hp ↦ by
    obtain ⟨A, hA, hpA⟩ := ZFSet.mem_sUnion.mp hp
    obtain ⟨u, hu⟩ := mem_ran.mp hA
    have huU := (ZFSet.pair_mem_prod.mp (hFfunc.1 hu)).1
    have hFeq := apply_eq_of_mem (isFunction_of_isFunc hFfunc) hu
    exact ((mem_antichainsIn P).mp (hFrel u huU).1).2.1 (hFeq.symm ▸ hpA)
  have hUAsz : HasInjectionIn M.carrier UA (aleph1In M.carrier) :=
    hasInjectionIn_sUnion_of_indexed_card aleph1In_mem isCardinalIn_aleph1In omega_subset_aleph1In
      hUm hUsz hFm (isFunction_of_isFunc hFfunc)
      (dom_eq_of_isFunc hFfunc)
      fun u hu ↦ size_antichain_symPrep hCH hκ (hFrel u hu).1
  obtain ⟨hSm, hSsub, hSsz⟩ := symSupport_union_small hUAm hUAsub hUAsz
  refine ⟨_, hSm, hSsub, hSsz, fun G G' hG hG' hagree u hu ↦ ?_⟩
  have hA := hFrel u hu
  have hAu_sub : apply F u ⊆ UA := fun p hp ↦
    ZFSet.mem_sUnion.mpr ⟨apply F u, mem_ran.mpr ⟨u, by
      obtain ⟨y, hy, _⟩ := hFfunc.2 u hu
      rwa [apply_eq_of_mem (isFunction_of_isFunc hFfunc) hy]⟩, hp⟩
  have hAu_disj := ((mem_antichainsIn P).mp hA.1).2.2
  have hAu_P := ((mem_antichainsIn P).mp hA.1).2.1
  have hmeets {H : Set ZFSet.{u}} (hH : IsGeneric P H) : ∃ p ∈ apply F u, p ∈ H := by
    let D' := ZFSet.sep (fun r ↦ ∃ q ∈ apply F u, ZFSet.pair r q ∈ P.le) P.P
    have hD'm : D' ∈ M.carrier := by
      let PP := P.P; let PL := P.le; have hPP := P.P_mem; have hPL := P.le_mem
      have hAm : apply F u ∈ M.carrier := apply_mem hFm (TransitiveModel.trans hUm hu)
      exact sep_mem_of_definable (by zfdef) P.P_mem
    have hD'd : P.IsDense D' := fun r hr ↦ by
      obtain ⟨q, hq, w, hw, hwr, hwq⟩ := hA.2.1 r hr
      exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, q, hq, hwq⟩, hwr⟩
    obtain ⟨r, hrH, hrD'⟩ := hH.meets_dense D' hD'm hD'd
    obtain ⟨-, q, hqA, hrq⟩ := ZFSet.mem_sep.mp hrD'
    exact ⟨q, hqA, hH.upward hrH (hAu_P hqA) hrq⟩
  obtain ⟨p, hpA, hpG⟩ := hmeets hG
  have hp_sup : symSupport p ⊆ ZFSet.sUnion (ZFSet.range (fun p : UA ↦ symSupport p.val)) :=
    fun α hα ↦ ZFSet.mem_sUnion.mpr ⟨symSupport p, ZFSet.mem_range.mpr ⟨⟨p, hAu_sub hpA⟩, rfl⟩, hα⟩
  have hpG' : p ∈ G' := (hagree p (hAu_P hpA) hp_sup).mp hpG
  have huM := TransitiveModel.trans hUm hu
  have hval_check {H : Set ZFSet.{u}} (hH : IsGeneric P H) : val H (check P.one u) = u :=
    val_check hH.one_mem u
  have hiff {H : Set ZFSet.{u}} (hH : IsGeneric P H) (hpH : p ∈ H) :
      u ∈ val H τ ↔ ForcesMem P p (check P.one u) τ := by
    conv_lhs => rw [← hval_check hH]
    rw [truth_mem hH (check_mem P.one_mem huM) hτm (isName_check P.one_mem_P u) hτn]
    constructor
    · rintro ⟨q, hqH, hfq⟩
      rcases hA.2.2 p hpA with hfp | hnp
      · exact hfp
      · obtain ⟨w, hwH, hwp, hwq⟩ := hH.directed hpH hqH
        exact (hnp w (hH.subset hwH) hwp (hfq.mono hwq)).elim
    · intro hfp; exact ⟨p, hpH, hfp⟩
  exact (hiff hG hpG).trans (hiff hG' hpG').symm

/-! ### `Simple` codes for horizontal and pattern conditions -/

/-- Every ordinal strictly below `ω₂` is simple. -/
theorem simple_of_mem_aleph2In {x : ZFSet.{u}} (hx : x ∈ aleph2In V) : Simple V x :=
  .ordinal hx

/-- Every pair of ordinals below `ω₂` is simple. -/
theorem simple_pair_ord {x y : ZFSet.{u}} (hx : x ∈ aleph2In V) (hy : y ∈ aleph2In V) :
    Simple V (ZFSet.pair x y) :=
  (Simple.ordinal hx).pair (Simple.ordinal hy)

/-- Every countable partial function from `ω₂` into `ω₁ × ω₁` is simple. -/
theorem simple_real_cond {p : ZFSet.{u}}
    (hm : p ∈ V) (hsub : p ⊆ ZFSet.prod (aleph2In V) (ZFSet.prod (aleph1In V) (aleph1In V)))
    (hc : IsCountableIn V p) : Simple V p :=
  Simple.countable hm hc fun z hz ↦ by
    obtain ⟨α, hα, e, he, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
    obtain ⟨n, hn, ξ, hξ, rfl⟩ := ZFSet.mem_prod.mp he
    exact (Simple.ordinal hα).pair
      ((Simple.ordinal (isOrdinal_aleph2In.mem_trans hn aleph1In_mem_aleph2In)).pair
        (Simple.ordinal (isOrdinal_aleph2In.mem_trans hξ aleph1In_mem_aleph2In)))

/-- Every countable partial function from `ω₂` into `ω₁` is simple. -/
theorem simple_disc_cond {q : ZFSet.{u}}
    (hm : q ∈ V) (hsub : q ⊆ ZFSet.prod (aleph2In V) (aleph1In V))
    (hc : IsCountableIn V q) : Simple V q :=
  Simple.countable hm hc fun z hz ↦ by
    obtain ⟨α, hα, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
    exact (Simple.ordinal hα).pair
      (Simple.ordinal (isOrdinal_aleph2In.mem_trans hn aleph1In_mem_aleph2In))

/-- Every countable partial function from `P(ω₁)` into `ω₁` is simple. -/
theorem simple_pat_cond {t : ZFSet.{u}}
    (hm : t ∈ V)
    (hsub : t ⊆ ZFSet.prod (powersetIn V (aleph1In V)) (aleph1In V))
    (hc : IsCountableIn V t) : Simple V t :=
  Simple.countable hm hc fun z hz ↦ by
    obtain ⟨X, hX, n, hn, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
    obtain ⟨hXm, hXsub⟩ := (mem_powersetIn aleph1In_mem).mp hX
    exact (Simple.subset hXm hXsub).pair
      (.ordinal (isOrdinal_aleph2In.mem_trans hn aleph1In_mem_aleph2In))

end TopologyByExample.Forcing.CaptureSymmetry
