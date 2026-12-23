/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Miller.GroupingStep
public import TopologyByExample.Forcing.Examples.LaverModel
public import TopologyByExample.Forcing.Mathias.Real
import TopologyByExample.Forcing.Miller.GroupingBound

/-!
# Generic sets almost contained in members of families with late intervals

Let `E` be a family of sets of naturals in the ground model such that, for every function `f` of
the ground model, some member of `E` contains the intervals `[n, f n)` for arbitrarily large `n`.
We call a poset *grouping* if it adds an infinite set of naturals which is almost contained in a
member of each family of this kind.

* Miller forcing is grouping, by the record values of the Miller real (`addsGrouping_miller`).
  This is the theorem of Codex (OpenAI's AI model) in `Forcing/Miller/GroupingStep.lean`.
* Laver forcing is grouping (`addsGrouping_laver`): a Laver tree is a Miller tree, so there is a
  function `f` such that each node above the stem and bounded by `n` has a successor with last
  value in `[n, f n)`. Some member `a` of the family meets all sets of successors in infinite sets,
  and the nodes with new values in `a` form a condition.
* Mathias forcing is grouping (`addsGrouping_mathias`): some member of the family meets the
  infinite part of a given condition in an infinite set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel MillerGrouping

/-- The poset adds an infinite set of naturals which is almost contained in a member of each
family of the model whose members contain arbitrarily late intervals prescribed by each function
of the model. -/
@[expose] def AddsGrouping (N : CTM.{u}) (Q : ForcingPoset N.carrier) : Prop :=
  ∀ H (hH : IsGeneric Q H), ∃ b ∈ (N.extend Q hH).carrier, IsInfiniteSubOmega b ∧
    ∀ E ∈ N.carrier, (∀ a ∈ E, a ⊆ ZFSet.omega) →
      (∀ f ∈ omegaFunsIn N.carrier, ∃ a ∈ E, Intervals f a) → ∃ a ∈ E, AlmostSubset b a

/-- Miller forcing is grouping. -/
theorem addsGrouping_miller (N : CTM.{u}) : AddsGrouping N (millerPoset N.carrier) := by
  intro H hH
  have hx := (mem_omegaFunsIn.mp (millerReal_mem_omegaFunsIn N hH)).1
  have : TransitiveModel (N.extend _ hH).carrier := (N.extend _ hH).model
  exact ⟨_, records_mem hx, records_infinite hH, fun E hE _ h ↦ miller_records_grouping hH hE h⟩

/-! ### Laver forcing -/

namespace LaverGrouping

variable {M : Set ZFSet.{u}} [TransitiveModel M] {G : Set ZFSet.{u}} {T s t u a k f : ZFSet.{u}}

/-- All values of the sequence above `k` belong to `a`. -/
private def ValuesIn (a k t : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega, ∀ v ∈ ZFSet.omega, k ∈ v → ZFSet.pair i v ∈ t → v ∈ a

private theorem valuesIn_def (a k t : ℕ) :
    DefinablePred M (fun ρ ↦ ValuesIn (ρ a) (ρ k) (ρ t)) :=
  DefinablePred.ball_const trans omega_mem (DefinablePred.ball_const trans omega_mem
    ((PureDelta0.mem (k + 2) 0).imp ((PureDelta0.pair_mem 1 0 (t + 2)).imp
      (PureDelta0.mem 0 (a + 2)))).toDefinablePred)

omit [TransitiveModel M] in
/-- A Laver tree is a Miller tree. -/
theorem isMillerTree_of_isLaverTree (hT : IsLaverTree M T) : IsMillerTree M T := by
  obtain ⟨s, hs⟩ := hT.2.2.2
  have hsplit {t} (ht : t ∈ T) (hst : s ⊆ t) : MillerSplit T t := hs.2.2 t ht hst
  refine ⟨hT.1, hT.2.1, hT.prefix_mem hs.1 empty_mem_finSeqs_omega (ZFSet.empty_subset _),
    fun t ht u hu hut ↦ hT.prefix_mem ht hu hut, fun t ht ↦ ?_, fun t ht i hi j hj hne h1 h2 ↦ ?_⟩
  · rcases hs.2.1 t ht with h | h
    · exact ⟨s, hs.1, h, hsplit hs.1 fun _ h ↦ h⟩
    · exact ⟨t, ht, fun _ h ↦ h, hsplit ht h⟩
  · by_cases hst : s ⊆ t
    · exact hsplit ht hst
    have hts := (hs.2.1 t ht).resolve_right hst
    have hsub {l} (hl : l ∈ ZFSet.omega) (h : snoc t l ∈ T) : ZFSet.pair (dom t) l ∈ s := by
      have hd : ZFSet.pair (dom t) l ∈ snoc t l := mem_snoc.mpr (.inl rfl)
      rcases hs.2.1 _ h with h | h
      · exact h hd
      · exact ((subset_snoc_iff (hT.2.1 hs.1) (hT.2.1 ht) hl).mp h).elim (fun h ↦ h ▸ hd)
          fun h ↦ (hst h).elim
    exact (hne (((finSeqs_isFunction (hT.2.1 hs.1)).2 _ _ _ (hsub hi h1) (hsub hj h2)))).elim

/-- The nodes of the tree with new values in `a`. -/
private def thin (T a k : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (ValuesIn a k) T

private theorem thin_isLaverStem (hT : IsLaverTree M T) (hs : IsLaverStem T s)
    (hks : MillerBounded k s)
    (hf : f ∈ omegaFunsIn M) (hb : ∀ n ∈ ZFSet.omega, Bound T n (apply f n))
    (hi : Intervals f a) : IsLaverStem (thin T a k) s := by
  have hsk : ValuesIn a k s := fun i _ v _ hkv hp ↦ by
    obtain ⟨_, -, w, hw, he⟩ := hks _ hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact (ZFSet.mem_asymm hkv hw).elim
  refine ⟨ZFSet.mem_sep.mpr ⟨hs.1, hsk⟩, fun t ht ↦ hs.2.1 t (ZFSet.mem_sep.mp ht).1,
    fun t ht hst r hr ↦ ?_⟩
  obtain ⟨ht, hv⟩ := ZFSet.mem_sep.mp ht
  obtain ⟨m, hm, htm⟩ := exists_millerBounded (hT.2.1 ht)
  obtain ⟨n, hn, hmn, hint⟩ := hi _ (union_mem_of_isOrdinal isOrdinal_omega hm hr)
  have hrn : r ⊆ n := fun _ h ↦ hmn (ZFSet.mem_union.mpr (.inr h))
  have hp : MillerProtected n T t :=
    ⟨t, ht, htm.mono fun _ h ↦ hmn (ZFSet.mem_union.mpr (.inl h)), fun _ h ↦ h, ht,
      hs.2.2 t ht hst, fun _ _ h ↦ .inr h⟩
  obtain ⟨l, hl, hnl, _, hlT, rfl, u, hu, hsu, -, hbu⟩ := hb n hn t ht hp
  have hd : ZFSet.pair (dom t) l ∈ snoc t l := mem_snoc.mpr (.inl rfl)
  have hlf : l ∈ apply f n := by
    obtain ⟨_, -, w, hw, he⟩ := hbu _ (hsu hd)
    exact (ZFSet.pair_inj.mp he).2 ▸ hw
  have hol := isOrdinal_omega.mem hl
  have hla : l ∈ a := hint l hl (hol.isTransitive _ hnl)
    ((isOrdinal_omega.mem (apply_mem_codomain (mem_omegaFunsIn.mp hf).2 hn)).isTransitive _ hlf)
  have hrl : r ∈ l := by
    rcases (isOrdinal_omega.mem hr).mem_trichotomous (isOrdinal_omega.mem hn) with h | rfl | h
    · exact hol.isTransitive _ hnl h
    · exact hnl
    · exact (ZFSet.mem_irrefl n (hrn h)).elim
  refine ⟨l, hl, hrl, ZFSet.mem_sep.mpr ⟨hlT, fun i hi v hvo hkv h ↦ ?_⟩⟩
  rcases mem_snoc.mp h with he | h
  · exact (ZFSet.pair_inj.mp he).2 ▸ hla
  · exact hv i hi v hvo hkv h

private theorem thin_isLaverTree (hT : IsLaverTree M T) (ha : a ∈ M) (hk : k ∈ ZFSet.omega)
    (hs : IsLaverStem (thin T a k) s) : IsLaverTree M (thin T a k) := by
  have hd : Definable1 M (ValuesIn a k) :=
    ((valuesIn_def 0 1 2).spec ha).spec (trans omega_mem hk)
  refine ⟨sep_mem_of_definable hd hT.1,
    fun _ h ↦ hT.2.1 (ZFSet.mem_sep.mp h).1, fun t ht m hm ↦ ?_, s, hs⟩
  obtain ⟨ht, hv⟩ := ZFSet.mem_sep.mp ht
  exact ZFSet.mem_sep.mpr ⟨hT.2.2.1 t ht m hm,
    fun i hi v hvo hkv h ↦ hv i hi v hvo hkv (mem_restrict.mp h).1⟩

/-- Densely many Laver trees have all their large values in a member of the family. -/
private theorem exists_mem_generic (hG : IsGeneric (laverPoset M) G) {E : ZFSet.{u}} (hE : E ∈ M)
    (h : ∀ f ∈ omegaFunsIn M, ∃ a ∈ E, Intervals f a) :
    ∃ a ∈ E, ∃ k ∈ ZFSet.omega, ∃ T ∈ G, ∀ t ∈ T, ValuesIn a k t := by
  let Q (T : ZFSet.{u}) := ∃ a ∈ E, ∃ k ∈ ZFSet.omega, ∀ t ∈ T, ValuesIn a k t
  have hd : Definable1 M Q :=
    DefinablePred.bex_const trans hE (DefinablePred.bex_const trans omega_mem
      (DefinablePred.ball trans 2 (valuesIn_def 2 1 0)))
  obtain ⟨T, hT, ⟨a, ha, k, hk, hv⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem hd
    fun T hT _ ↦ by
      have hT := mem_laverP.mp hT
      obtain ⟨f, hf, hb⟩ := bound_function (isMillerTree_of_isLaverTree hT)
      obtain ⟨a, ha, hi⟩ := h f hf
      obtain ⟨s, hs⟩ := hT.2.2.2
      obtain ⟨k, hk, hks⟩ := exists_millerBounded (hT.2.1 hs.1)
      have hR := thin_isLaverTree hT (trans hE ha) hk (thin_isLaverStem hT hs hks hf hb hi)
      exact ⟨_, mem_laverP.mpr hR, laverPoset_le_iff.mpr ⟨hR, hT, ZFSet.sep_subset⟩,
        a, ha, k, hk, fun t ht ↦ (ZFSet.mem_sep.mp ht).2⟩
  exact ⟨a, ha, k, hk, T, hT, hv⟩

end LaverGrouping

/-- Laver forcing is grouping. -/
theorem addsGrouping_laver (N : CTM.{u}) : AddsGrouping N (laverPoset N.carrier) := by
  intro H hH
  let W := (N.extend _ hH).carrier
  have : TransitiveModel W := (N.extend _ hH).model
  obtain ⟨hx, hxf⟩ := mem_omegaFunsIn.mp (laverReal_mem_omegaFunsIn N hH)
  let x := val H (laverRealName N.carrier)
  have hid := (isBijection_idFunc ZFSet.omega.{u}).1.1
  refine ⟨ran x, ran_mem hx, ⟨fun v hv ↦ ?_, fun n hn ↦ ?_⟩, fun E hE _ h ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_ran.mp hv
    exact (ZFSet.pair_mem_prod.mp (hxf.1 hi)).2
  · obtain ⟨m, hm, h⟩ := laverReal_dominates_ground N hH
      (mem_omegaFunsIn.mpr ⟨idFunc_mem omega_mem, hid⟩)
    have hi : m ∪ insert n n ∈ ZFSet.omega :=
      union_mem_of_isOrdinal isOrdinal_omega hm (ZFSet.omega_succ hn)
    have hle := h _ hi fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
    rw [apply_eq_of_mem (isFunction_of_isFunc hid) (pair_mem_idFunc.mpr ⟨hi, rfl⟩)] at hle
    exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hxf)
      ((dom_eq_of_isFunc hxf).symm ▸ hi)⟩,
      hle (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)))⟩
  · obtain ⟨a, ha, k, hk, T, hT, hv⟩ := LaverGrouping.exists_mem_generic hH hE h
    refine ⟨a, ha, k, hk, fun v hvx hkv ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_ran.mp hvx
    obtain ⟨n, hn, l, hl, he, T', hT', s, hsT, hs, hp⟩ := (mem_val_laverRealName hH).mp hi
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨R, -, h1, h2⟩ := hH.directed hT hT'
    obtain ⟨hR, -, hRT⟩ := laverPoset_le_iff.mp h1
    obtain ⟨-, hT'', hRT'⟩ := laverPoset_le_iff.mp h2
    obtain ⟨t, ht⟩ := hR.2.2.2
    exact hv t (hRT ht.1) i hn v hl hkv (ht.subset_of_tree_subset hT''.2.1 hRT' hs hp)

/-! ### Mathias forcing -/

namespace Mathias

variable {M : Set ZFSet.{u}} [TransitiveModel M] {G A E : ZFSet.{u}}

/-- A family with late intervals has a member which meets a given infinite set in an infinite
set. -/
private theorem exists_infinite_inter (hA : A ∈ M) (hi : IsInfiniteSubOmega A)
    (h : ∀ f ∈ omegaFunsIn M, ∃ a ∈ E, Intervals f a) :
    ∃ a ∈ E, IsInfiniteSubOmega (A ∩ a) := by
  have hd : Definable2 M (fun n m ↦ ∃ l ∈ A, n ∈ l ∧ l ∈ m) :=
    ((PureDelta0.bex 0 ((PureDelta0.mem 2 0).and (PureDelta0.mem 0 3))).toDefinablePred).spec hA
  obtain ⟨f, hf, hff, hsel⟩ := exists_selector_of_definable omega_mem omega_mem hd fun n hn ↦ by
    obtain ⟨l, hl, hnl⟩ := hi.2 n hn
    exact ⟨insert l l, ZFSet.omega_succ (hi.1 hl), l, hl, hnl, ZFSet.mem_insert _ _⟩
  obtain ⟨a, ha, hint⟩ := h f (mem_omegaFunsIn.mpr ⟨hf, hff⟩)
  refine ⟨a, ha, fun _ h ↦ hi.1 (ZFSet.mem_inter.mp h).1, fun r hr ↦ ?_⟩
  obtain ⟨n, hn, hrn, hn'⟩ := hint _ (ZFSet.omega_succ hr)
  obtain ⟨l, hl, hnl, hlf⟩ := hsel n hn
  have hlo := hi.1 hl
  exact ⟨l, ZFSet.mem_inter.mpr ⟨hl, hn' l hlo ((isOrdinal_omega.mem hlo).isTransitive _ hnl)
    ((isOrdinal_omega.mem (apply_mem_codomain hff hn)).isTransitive _ hlf)⟩,
    (isOrdinal_omega.mem hlo).isTransitive _ hnl (hrn (ZFSet.mem_insert _ _))⟩

/-- A condition in the generic filter has its infinite part inside a member of the family. -/
private theorem exists_mem_generic {G : Set ZFSet.{u}} (hG : IsGeneric (mathiasPoset M) G)
    (hE : E ∈ M) (h : ∀ f ∈ omegaFunsIn M, ∃ a ∈ E, Intervals f a) :
    ∃ s B, Cond M s B ∧ code s B ∈ G ∧ ∃ a ∈ E, B ⊆ a := by
  obtain ⟨s, B, hB, hs, -, ht⟩ := generic_fusion hG hG.one_mem (R := fun _ X ↦ ∃ a ∈ E, X ⊆ a)
    ((PureDelta0.bex 0 (PureDelta0.subset 3 0)).toDefinablePred.spec hE)
    (fun _ _ _ _ _ hYX _ ⟨a, ha, h⟩ ↦ ⟨a, ha, fun _ hy ↦ h (hYX hy)⟩) fun t X hX _ ↦ by
      obtain ⟨a, ha, hi⟩ := exists_infinite_inter hX.mem hX.inf h
      have hsub : X ∩ a ⊆ X := fun _ h ↦ (ZFSet.mem_inter.mp h).1
      exact ⟨X ∩ a, hX.shrink (inter_mem hX.mem (trans hE ha)) hi hsub, hsub, a, ha,
        fun _ h ↦ (ZFSet.mem_inter.mp h).2⟩
  exact ⟨s, B, hB, hs, by simpa only [hB.tail_eq] using ht s .base⟩

end Mathias

open Mathias in
/-- Mathias forcing is grouping. -/
theorem addsGrouping_mathias (N : CTM.{u}) : AddsGrouping N (mathiasPoset N.carrier) := by
  intro H hH
  have : TransitiveModel (N.extend _ hH).carrier := (N.extend _ hH).model
  have hxf := isFunc_real hH
  have hx := isFunction_of_isFunc hxf
  refine ⟨ran (real N.carrier H), ran_mem (real_mem N hH), ⟨fun v hv ↦ ?_, fun n hn ↦ ?_⟩,
    fun E hE _ h ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_ran.mp hv
    exact (ZFSet.pair_mem_prod.mp (hxf.1 hi)).2
  · have hid := (isBijection_idFunc ZFSet.omega.{u}).1.1
    obtain ⟨m, hm, h⟩ := real_dominates hH (mem_omegaFunsIn.mpr ⟨idFunc_mem omega_mem, hid⟩)
    have hi : m ∪ insert n n ∈ ZFSet.omega :=
      union_mem_of_isOrdinal isOrdinal_omega hm (ZFSet.omega_succ hn)
    have hlt := h _ hi fun _ h ↦ ZFSet.mem_union.mpr (.inl h)
    rw [apply_eq_of_mem (isFunction_of_isFunc hid) (pair_mem_idFunc.mpr ⟨hi, rfl⟩)] at hlt
    exact ⟨_, mem_ran.mpr ⟨_, pair_apply_mem hx ((dom_eq_of_isFunc hxf).symm ▸ hi)⟩,
      (isOrdinal_omega.mem (apply_mem_codomain hxf hi)).isTransitive _ hlt
        (ZFSet.mem_union.mpr (.inr (ZFSet.mem_insert _ _)))⟩
  · obtain ⟨s, B, hB, hs, a, ha, hBa⟩ := exists_mem_generic hH hE h
    have hd := finSeqs_dom_mem_omega hB.seq
    refine ⟨a, ha, _, apply_mem_codomain hxf hd, fun v hv hkv ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_ran.mp hv
    have hio := (ZFSet.pair_mem_prod.mp (hxf.1 hi)).1
    have he := apply_eq_of_mem hx hi
    by_cases his : i ∈ dom s
    · exact (ZFSet.mem_asymm hkv (he ▸ real_strictMono hH hd his)).elim
    · obtain ⟨_, k, -, hk, -, -, hk', -⟩ := exists_branch hH hB hs hio his
      exact hBa (he ▸ hk' ▸ hk)

end TopologyByExample.Forcing
