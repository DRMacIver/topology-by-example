/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.FourModels
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Random.AvoidanceDense
public import TopologyByExample.Forcing.Random.AvoidanceMeasure
public import TopologyByExample.Forcing.Random.Complement
public import TopologyByExample.Forcing.Random.ExhaustionSequence
public import TopologyByExample.Forcing.Random.NullAvoidance
public import TopologyByExample.Forcing.Random.Predense
public import TopologyByExample.Forcing.Random.Sierpinski
public import TopologyByExample.Forcing.Random.Uniformity
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Random reals from part of the coordinates

The conditions for adding random reals whose coordinates lie in a given subset `W` of `κ` form a
complete suborder. For the proof, suppose that every condition over `W` has an extension over `W`
which is incompatible with `p`. A maximal antichain of such extensions is countable, so it
has a countable common support `I ⊆ W`. The conditions with support `I` below its members are dense
among those with support `I`, hence predense among all conditions, and one of them is compatible
with `p`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingCompacta

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ W p q : ZFSet.{u}}

/-- The conditions over `W` are the conditions over `κ` with support in `W`. -/
theorem mem_sub_iff (hκ : κ ∈ M) (hωκ : ZFSet.omega ⊆ κ) (hW : W ∈ M)
    (hωW : ZFSet.omega ⊆ W) (hWκ : W ⊆ κ) : p ∈ (randomPoset M W hW hωW).P ↔
      p ∈ (randomPoset M κ hκ hωκ).P ∧ ∃ e T, p = ZFSet.pair e T ∧ ran e ⊆ W := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  rw [mem_randomPoset_P, mem_randomPoset_P]
  constructor
  · rintro ⟨e, he, T, hT, rfl, hi, h⟩
    have hs : ran e ⊆ W := fun x hx ↦ by
      obtain ⟨i, hi'⟩ := mem_ran.mp hx
      exact (ZFSet.pair_mem_prod.mp (hi.1.1 hi')).2
    have hf : ZFSet.IsFunc ZFSet.omega κ e := ⟨fun z hz ↦ by
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hWκ hy⟩, hi.1.2⟩
    exact ⟨⟨e, (mem_funsIn hω hκ).mpr ⟨((mem_funsIn hω hW).mp he).1, hf⟩, T, hT, rfl,
      ⟨hf, fun a ha b hb y _ h₁ h₂ ↦ hi.2 a ha b hb y (hs (mem_ran.mpr ⟨a, h₁⟩)) h₁ h₂⟩, h⟩,
      e, T, rfl, hs⟩
  · rintro ⟨⟨e, he, T, hT, rfl, hi, h⟩, e', T', heq, hs⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    have hf : ZFSet.IsFunc ZFSet.omega W e := ⟨fun z hz ↦ by
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hi.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hs (mem_ran.mpr ⟨x, hz⟩)⟩, hi.1.2⟩
    exact ⟨e, (mem_funsIn hω hW).mpr ⟨((mem_funsIn hω hκ).mp he).1, hf⟩, T, hT, rfl,
      ⟨hf, fun a ha b hb y hy h₁ h₂ ↦ hi.2 a ha b hb y (hWκ hy) h₁ h₂⟩, h⟩

theorem le_sub_iff (hκ : κ ∈ M) (hωκ : ZFSet.omega ⊆ κ) (hW : W ∈ M)
    (hωW : ZFSet.omega ⊆ W) (hWκ : W ⊆ κ) (hp : p ∈ (randomPoset M W hW hωW).P)
    (hq : q ∈ (randomPoset M W hW hωW).P) :
    (randomPoset M W hW hωW).Le p q ↔ (randomPoset M κ hκ hωκ).Le p q := by
  have hp' := ((mem_sub_iff hκ hωκ hW hωW hWκ).mp hp).1
  have hq' := ((mem_sub_iff hκ hωκ hW hωW hWκ).mp hq).1
  obtain ⟨e, -, T, -, rfl, -⟩ := (mem_randomPoset_P hW hωW).mp hp
  obtain ⟨e', -, T', -, rfl, -⟩ := (mem_randomPoset_P hW hωW).mp hq
  rw [randomPoset_le_iff, randomPoset_le_iff]
  exact ⟨fun h ↦ ⟨hp', hq', h.2.2⟩, fun h ↦ ⟨hp, hq, h.2.2⟩⟩

theorem countable_ran (hκ : κ ∈ M) {e : ZFSet.{u}} (he : e ∈ funsIn M ZFSet.omega κ) :
    IsCountableIn M (ran e) := by
  obtain ⟨he, hf⟩ := (mem_funsIn omega_mem hκ).mp he
  refine isCountableIn_of_hasSurjectionIn (ran_mem he) omega_mem ⟨e, he, ⟨fun z hz ↦ ?_, hf.2⟩,
    fun y hy ↦ ?_⟩ isCountableIn_omega
  · obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩
  · obtain ⟨x, hx⟩ := mem_ran.mp hy
    exact ⟨x, (ZFSet.pair_mem_prod.mp (hf.1 hx)).1, hx⟩

/-- Compatibility does not depend on the set of coordinates. -/
theorem randomPoset_compat_sub (hκ : κ ∈ M) (hωκ : ZFSet.omega ⊆ κ) (hW : W ∈ M)
    (hωW : ZFSet.omega ⊆ W) (hWκ : W ⊆ κ) (hp : p ∈ (randomPoset M W hW hωW).P)
    (hq : q ∈ (randomPoset M W hW hωW).P) :
    (randomPoset M W hW hωW).Compat p q ↔ (randomPoset M κ hκ hωκ).Compat p q := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hp' := ((mem_sub_iff hκ hωκ hW hωW hWκ).mp hp).1
  have hq' := ((mem_sub_iff hκ hωκ hW hωW hWκ).mp hq).1
  obtain ⟨e₁, h₁, T₁, -, rfl, hi₁, hω₁, -⟩ := (mem_randomPoset_P hW hωW).mp hp
  obtain ⟨e₂, h₂, T₂, -, rfl, hi₂, -⟩ := (mem_randomPoset_P hW hωW).mp hq
  have hM₁ := ran_mem ((mem_funsIn hω hW).mp h₁).1
  have hM₂ := ran_mem ((mem_funsIn hω hW).mp h₂).1
  have hr {e : ZFSet.{u}} (hi : IsInjection ZFSet.omega W e) : ran e ⊆ W := fun x hx ↦ by
    obtain ⟨i, hi'⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hi.1.1 hi')).2
  obtain ⟨e, he, hei, her⟩ := rnd_exists_enum_of_isCountableIn hW (union_mem hM₁ hM₂)
    (fun x hx ↦ ZFSet.mem_union.mpr (.inl (hω₁ hx)))
    (fun x hx ↦ (ZFSet.mem_union.mp hx).elim (hr hi₁ ·) (hr hi₂ ·))
    (isCountableIn_union hM₁ hM₂ (countable_ran hW h₁) (countable_ran hW h₂))
  have hs₁ : ran e₁ ⊆ ran e := her ▸ fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
  have hs₂ : ran e₂ ⊆ ran e := her ▸ fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
  have hf : ZFSet.IsFunc ZFSet.omega κ e := ⟨fun z hz ↦ by
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hei.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hWκ hy⟩, hei.1.2⟩
  rw [randomPoset_compat_iff hW hωW hp hq he hei hs₁ hs₂,
    randomPoset_compat_iff hκ hωκ hp' hq' ((mem_funsIn hω hκ).mpr
      ⟨((mem_funsIn hω hW).mp he).1, hf⟩) ⟨hf, fun a ha b hb y _ h₁ h₂ ↦
        hei.2 a ha b hb y (hr hei (mem_ran.mpr ⟨a, h₁⟩)) h₁ h₂⟩ hs₁ hs₂]

/-- An antichain over `W` has a countable common support. -/
theorem exists_antichain_support (hW : W ∈ M) (hωW : ZFSet.omega ⊆ W) {A : ZFSet.{u}}
    (hA : A ∈ antichainsIn M (randomPoset M W hW hωW)) :
    ∃ e ∈ funsIn M ZFSet.omega W, IsInjection ZFSet.omega W e ∧ ZFSet.omega ⊆ ran e ∧
      ∀ e' T, ZFSet.pair e' T ∈ A → ran e' ⊆ ran e := by
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hAnt := antichainsIn_mem (randomPoset M W hW hωW)
  have hAM := trans hAnt hA
  have h0 : (∅ : ZFSet.{u}) ∈ M := empty_mem M
  have h0s : ({∅} : ZFSet.{u}) ∈ M := singleton_mem h0
  let Φ : ZFSet.{u} := {ZFSet.pair ∅ A}
  have hΦ : ZFSet.IsFunc {∅} (antichainsIn M (randomPoset M W hW hωW)) Φ := by
    refine ⟨fun z hz ↦ ?_, fun x hx ↦ ⟨A, ?_, fun y hy ↦ ?_⟩⟩
    · rw [ZFSet.mem_singleton.mp hz]
      exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, hA⟩
    · rw [ZFSet.mem_singleton.mp hx]
      exact ZFSet.mem_singleton.mpr rfl
    · exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2
  obtain ⟨hIM, hIc⟩ := randomPoset_support_card_le hW hωW h0s hω isOrdinal_omega (fun _ h ↦ h)
    (isCountableIn_singleton h0)
    ((mem_funsIn h0s hAnt).mpr ⟨singleton_mem (pair_mem h0 hAM), hΦ⟩)
  obtain ⟨e, he, hei, her⟩ := rnd_exists_enum_of_isCountableIn hW (union_mem hIM hω)
    (fun x hx ↦ ZFSet.mem_union.mpr (.inr hx))
    (fun x hx ↦ (ZFSet.mem_union.mp hx).elim (fun h ↦ ZFSet.sep_subset h) (hωW ·))
    (isCountableIn_union hIM hω hIc isCountableIn_omega)
  refine ⟨e, he, hei, her ▸ fun _ h ↦ ZFSet.mem_union.mpr (.inr h), fun e' T h x hx ↦ ?_⟩
  obtain ⟨e'', he', T', hT', heq, hi, -⟩ := (mem_randomPoset_P hW hωW).mp
    (((mem_antichainsIn _).mp hA).2.1 h)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
  obtain ⟨i, hix⟩ := mem_ran.mp hx
  obtain ⟨hiω, hxW⟩ := ZFSet.pair_mem_prod.mp (hi.1.1 hix)
  rw [her]
  refine ZFSet.mem_union.mpr (.inl (ZFSet.mem_sep.mpr ⟨hxW, ∅, ZFSet.mem_singleton.mpr rfl, _, ?_,
    e', he', T, hT', rfl, i, hiω, hix⟩))
  rwa [show apply Φ ∅ = A from apply_eq_of_mem (isFunction_of_isFunc hΦ)
    (ZFSet.mem_singleton.mpr rfl)]

/-- Every condition has a reduction to the coordinates in `W`. -/
theorem exists_reduction (hκ : κ ∈ M) (hωκ : ZFSet.omega ⊆ κ) (hW : W ∈ M)
    (hωW : ZFSet.omega ⊆ W) (hWκ : W ⊆ κ) (hp : p ∈ (randomPoset M κ hκ hωκ).P) :
    ∃ q ∈ (randomPoset M W hW hωW).P, ∀ q' ∈ (randomPoset M W hW hωW).P,
      (randomPoset M W hW hωW).Le q' q → (randomPoset M κ hκ hωκ).Compat q' p := by
  let P := randomPoset M κ hκ hωκ
  let Q := randomPoset M W hW hωW
  by_contra! hcon
  have hω : ZFSet.omega.{u} ∈ M := omega_mem
  have hpM := trans P.P_mem hp
  have hPM := P.P_mem
  have hPl := P.le_mem
  have hQM := Q.P_mem
  let D := ZFSet.sep (fun q ↦ ¬ P.Compat q p) Q.P
  have hD : D ∈ M := sep_mem_of_definable (by
    unfold ForcingPoset.Compat ForcingPoset.Le
    zfdef) hQM
  obtain ⟨A, hA, hAD, hmax⟩ := exists_max_antichain_in_subset Q hD ZFSet.sep_subset
  have hAM := trans (antichainsIn_mem Q) hA
  obtain ⟨e, he, hei, heω, hes⟩ := exists_antichain_support hW hωW hA
  have hr : ran e ⊆ W := fun x hx ↦ by
    obtain ⟨i, hi'⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hei.1.1 hi')).2
  have hf : ZFSet.IsFunc ZFSet.omega κ e := ⟨fun z hz ↦ by
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hei.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hWκ hy⟩, hei.1.2⟩
  have heM := ((mem_funsIn hω hW).mp he).1
  have heκ : e ∈ funsIn M ZFSet.omega κ := (mem_funsIn hω hκ).mpr ⟨heM, hf⟩
  have heiκ : IsInjection ZFSet.omega κ e := ⟨hf, fun a ha b hb y _ h₁ h₂ ↦
    hei.2 a ha b hb y (hr (mem_ran.mpr ⟨a, h₁⟩)) h₁ h₂⟩
  let S := ZFSet.sep (fun x ↦ (∃ T ∈ powersetIn M rndBinSeqs, x = ZFSet.pair e T) ∧
    ∃ a ∈ A, ZFSet.pair x a ∈ P.le) P.P
  have hT := powersetIn_mem (rndBinSeqs_mem (M := M))
  have hS : S ∈ M := sep_mem_of_definable (by zfdef) hPM
  obtain ⟨y, hy, hpy⟩ := rnd_predense_of_dense_on_eI hκ hωκ heκ heiκ heω hS ZFSet.sep_subset
    (fun x hx ↦ by
      obtain ⟨-, ⟨T, -, h⟩, -⟩ := ZFSet.mem_sep.mp hx
      exact ⟨T, h⟩) (fun R hR hRp hRm ↦ by
      have hx : ZFSet.pair e R ∈ Q.P := (mem_randomPoset_P hW hωW).mpr ⟨e, he, R,
        (mem_powersetIn rndBinSeqs_mem).mpr ⟨hR, hRp.1.1⟩, rfl, hei, heω, hRp, hRm⟩
      obtain ⟨q', hq', hle, hinc⟩ := hcon _ hx
      obtain ⟨a, haA, haq⟩ := hmax q' (ZFSet.mem_sep.mpr ⟨hq', hinc⟩)
      have haQ := ((mem_antichainsIn Q).mp hA).2.1 haA
      obtain ⟨t, ht, htq, hta⟩ := haq
      have hc : Q.Compat (ZFSet.pair e R) a := ⟨t, ht, Q.le_trans htq hle, hta⟩
      obtain ⟨e', he', T, hT', rfl, hi', -, hTp, -⟩ := (mem_randomPoset_P hW hωW).mp haQ
      have hran := hes e' T haA
      rw [randomPoset_compat_iff hW hωW hx haQ he hei (fun _ h ↦ h) hran,
        rndPullbackTree_self hei hRp] at hc
      have hU := rndPullbackTree_isTree e' e T
      have htree : rndIsTree (R ∩ rndPullbackTree e' e T) :=
        ⟨fun s hs ↦ hRp.1.1 (ZFSet.mem_inter.mp hs).1, fun s hs m hm hd ↦ ZFSet.mem_inter.mpr
          ⟨hRp.1.2 s (ZFSet.mem_inter.mp hs).1 m hm hd, hU.2 s (ZFSet.mem_inter.mp hs).2 m hm hd⟩⟩
      have he'M : e' ∈ M := ((mem_funsIn hω hW).mp he').1
      have hTM := ((mem_powersetIn rndBinSeqs_mem).mp hT').1
      have hnM : rndPrune (R ∩ rndPullbackTree e' e T) ∈ M :=
        rndPrune_mem (inter_mem hR (rndPullbackTree_mem he'M heM hTM))
      have hnp := rndPrune_isPrunedTree_of_pos htree hc
      have hns : rndPrune (R ∩ rndPullbackTree e' e T) ⊆ R ∩ rndPullbackTree e' e T :=
        ZFSet.sep_subset
      have hnm : 0 < rndMeas (rndPrune (R ∩ rndPullbackTree e' e T)) := by
        rwa [rndMeas_rndPrune htree]
      have hnT := (mem_powersetIn rndBinSeqs_mem).mpr ⟨hnM, hnp.1.1⟩
      have hnP : ZFSet.pair e (rndPrune (R ∩ rndPullbackTree e' e T)) ∈ P.P :=
        (mem_randomPoset_P hκ hωκ).mpr ⟨e, heκ, _, hnT, rfl, heiκ, heω, hnp, hnm⟩
      refine ⟨_, hnM, hnp, fun s hs ↦ (ZFSet.mem_inter.mp (hns hs)).1, hnm, ZFSet.mem_sep.mpr
        ⟨hnP, ⟨_, hnT, rfl⟩, _, haA, ?_⟩⟩
      exact (randomPoset_le_iff hκ hωκ).mpr ⟨hnP, ((mem_sub_iff hκ hωκ hW hωW hWκ).mp haQ).1, hran,
        fun s hs ↦ (ZFSet.mem_inter.mp (hns hs)).2⟩) hp
  obtain ⟨-, -, a, haA, hya⟩ := ZFSet.mem_sep.mp hy
  obtain ⟨t, ht, htp, hty⟩ := hpy
  exact (ZFSet.mem_sep.mp (hAD haA)).2 ⟨t, ht, P.le_trans hty hya, htp⟩

/-- The random reals with coordinates in `W` form a complete suborder. -/
@[expose] def randomInclusion (hκ : κ ∈ M) (hωκ : ZFSet.omega ⊆ κ) (hW : W ∈ M)
    (hωW : ZFSet.omega ⊆ W) (hWκ : W ⊆ κ) :
    CompleteEmbedding (randomPoset M W hW hωW) (randomPoset M κ hκ hωκ) where
  fn := idFunc (randomPoset M W hW hωW).P
  fn_mem := idFunc_mem (randomPoset M W hW hωW).P_mem
  isFunc := by
    refine ⟨fun z hz ↦ ?_, (isBijection_idFunc _).2.1.2⟩
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp ((isBijection_idFunc _).2.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, ((mem_sub_iff hκ hωκ hW hωW hWκ).mp hy).1⟩
  map_one := apply_idFunc (randomPoset M W hW hωW).one_mem_P
  mono := fun p hp q hq h ↦ by
    rw [apply_idFunc hp, apply_idFunc hq]
    exact (le_sub_iff hκ hωκ hW hωW hWκ hp hq).mp h
  incompat := fun p hp q hq h h' ↦ h (by
    rw [apply_idFunc hp, apply_idFunc hq] at h'
    exact (randomPoset_compat_sub hκ hωκ hW hωW hWκ hp hq).mpr h')
  reduction := fun p hp ↦ by
    obtain ⟨q, hq, h⟩ := exists_reduction hκ hωκ hW hωW hWκ hp
    refine ⟨q, hq, fun q' hq' hle ↦ ?_⟩
    rw [apply_idFunc hq']
    exact h q' hq' hle

/-- The part of the filter with coordinates in `W`. -/
theorem mem_preimage_randomInclusion (hκ : κ ∈ M) (hωκ : ZFSet.omega ⊆ κ) (hW : W ∈ M)
    (hωW : ZFSet.omega ⊆ W) (hWκ : W ⊆ κ) {G : Set ZFSet.{u}}
    (hG : G ⊆ (randomPoset M κ hκ hωκ).P) :
    p ∈ (randomInclusion hκ hωκ hW hωW hWκ).preimage G ↔
      p ∈ G ∧ ∃ e T, p = ZFSet.pair e T ∧ ran e ⊆ W := by
  constructor
  · rintro ⟨hp, h⟩
    rw [show apply (randomInclusion hκ hωκ hW hωW hWκ).fn p = p from apply_idFunc hp] at h
    exact ⟨h, ((mem_sub_iff hκ hωκ hW hωW hWκ).mp hp).2⟩
  · rintro ⟨h, hp⟩
    have hp := (mem_sub_iff hκ hωκ hW hωW hWκ).mpr ⟨hG h, hp⟩
    exact ⟨hp, by
      rwa [show apply (randomInclusion hκ hωκ hW hωW hWκ).fn p = p from apply_idFunc hp]⟩

end TopologyByExample.Forcing.SplittingCompacta
