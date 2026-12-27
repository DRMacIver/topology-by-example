/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer009
public import TopologyByExample.Forcing.Miller.Fusion
public import TopologyByExample.Forcing.Miller.Graft
public import TopologyByExample.Forcing.Miller.Real
import TopologyByExample.Forcing.Internal.Selector

/-!
# The Miller real groups the intervals of the ground model

Let `E` be a family of sets in the ground model such that for each function `f` of the ground model
some member of `E` contains the interval from `n` to `f n` for arbitrarily large `n`. The records of
the Miller real are its values that are larger than all earlier ones. The set of all records is
almost contained in a member of `E`. For, a function of the ground model bounds the splitting
extensions in a Miller tree, so the tree can be pruned until all later records lie in such
intervals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

/-! ### Bounding splitting extensions in a Miller tree -/

namespace MillerGrouping

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {T n : ZFSet.{u}}

/-- Each protected splitting node admits a large child with a splitting
extension bounded by the prescribed number. -/
def Bound (T n m : ZFSet.{u}) :=
  ∀ t ∈ T, MillerProtected n T t →
    ∃ l ∈ ZFSet.omega, n ∈ l ∧ ∃ v ∈ T, v = snoc t l ∧
      ∃ u ∈ T, v ⊆ u ∧ MillerSplit T u ∧ MillerBounded m u

private theorem bound_def (ht : T ∈ M) : Definable2 M (Bound T) := by
  open PureDelta0 in
    exact ((ball 0 ((millerProtected 2 3 1 0).imp
      (bex 2 ((mem 4 0).and (bex 2 ((isSnoc 2 1 0).and
        (bex 3 ((subset 1 0).and
          ((millerSplit 5 4 0).and (millerBounded 7 0)))))))))).toDefinablePred.spec ht).spec
            omega_mem

private theorem exists_bound (hT : IsMillerTree M T) (hn : n ∈ ZFSet.omega) :
    ∃ m ∈ ZFSet.omega, Bound T n m := by
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨g, hg⟩ := miller_protected_nodes hT j
  have hh (i : Fin ((j + 1) ^ j)) : ∃ m : ℕ, ∃ l ∈ ZFSet.omega, zfNat j ∈ l ∧
      ∃ u ∈ T, snoc (g i) l ⊆ u ∧ MillerSplit T u ∧ MillerBounded (zfNat m) u := by
    have hp := (hg _).mp ⟨i, rfl⟩
    obtain ⟨l, hl, hj, hv⟩ := hp.split _ hn
    obtain ⟨u, hu, hs, hsp⟩ := hT.exists_split hv
    obtain ⟨m, hm, hb⟩ := exists_millerBounded (hT.2.1 hu)
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨k, l, hl, hj, u, hu, hs, hsp, hb⟩
  choose m hm using hh
  refine ⟨_, zfNat_mem_omega (Finset.univ.sup m), fun t _ hp ↦ ?_⟩
  obtain ⟨i, rfl⟩ := (hg t).mpr hp
  obtain ⟨l, hl, hj, u, hu, hs, hsp, hb⟩ := hm i
  exact ⟨l, hl, hj, _, hT.prefix_mem hu (snoc_mem_finSeqs (hT.2.1 hp.mem) hl) hs,
    rfl, u, hu, hs, hsp, hb.mono (zfNat_subset_iff.mpr (Finset.le_sup (Finset.mem_univ i)))⟩

/-- A single ground function bounds all the finite lists of extensions. -/
theorem bound_function (hT : IsMillerTree M T) :
    ∃ f ∈ omegaFunsIn M, ∀ n ∈ ZFSet.omega, Bound T n (apply f n) := by
  obtain ⟨f, hf, hff, hsel⟩ := exists_selector_of_definable omega_mem omega_mem
    (bound_def hT.1) (fun _ hn ↦ exists_bound hT hn)
  exact ⟨f, mem_omegaFunsIn.mpr ⟨hf, hff⟩, hsel⟩

end MillerGrouping

/-! ### Tests by finite intervals -/

namespace MillerGrouping

open TransitiveModel

/-- The set contains intervals prescribed by f arbitrarily far out. -/
def Intervals (f a : ZFSet.{u}) : Prop :=
  ∀ k ∈ ZFSet.omega, ∃ n ∈ ZFSet.omega, k ⊆ n ∧
    ∀ i ∈ ZFSet.omega, n ⊆ i → i ⊆ apply f n → i ∈ a

end MillerGrouping

/-! ### Record values in finite sequences -/

namespace MillerGrouping

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]
    {t u i j v w k l n m a : ZFSet.{u}}

/-- The value at position i is greater than all previous values. -/
def Record (t i v : ZFSet.{u}) :=
  ZFSet.pair i v ∈ t ∧ ∀ j ∈ i, ∀ w ∈ ZFSet.omega, ZFSet.pair j w ∈ t → w ∈ v

/-- All record values above k belong to a. -/
def Good (a k t : ZFSet.{u}) :=
  ∀ i ∈ ZFSet.omega, ∀ v ∈ ZFSet.omega, k ∈ v → Record t i v → v ∈ a

theorem record_def (t i v : ℕ) : DefinablePred M (fun ρ ↦ Record (ρ t) (ρ i) (ρ v)) :=
  (PureDelta0.pair_mem i v t).toDefinablePred.and
    (DefinablePred.ball trans i (DefinablePred.ball_const trans omega_mem
      ((PureDelta0.pair_mem 1 0 (t + 2)).imp (PureDelta0.mem 0 (v + 2))).toDefinablePred))

theorem good_def (a k t : ℕ) : DefinablePred M (fun ρ ↦ Good (ρ a) (ρ k) (ρ t)) :=
  DefinablePred.ball_const trans omega_mem (DefinablePred.ball_const trans omega_mem
    ((PureDelta0.mem (k + 2) 0).toDefinablePred.imp
      ((record_def (t + 2) 1 0).imp (PureDelta0.mem 0 (a + 2)).toDefinablePred)))

private theorem Record.extend (hr : Record t i v) (ht : t ∈ finSeqs ZFSet.omega)
    (hu : u ∈ finSeqs ZFSet.omega) (hs : t ⊆ u) : Record u i v := by
  refine ⟨hs hr.1, fun j hj w hw he ↦ ?_⟩
  have hi : i ∈ dom t := mem_dom.mpr ⟨v, hr.1⟩
  have hj' := (isOrdinal_omega.mem (finSeqs_dom_mem_omega ht)).isTransitive _ hi hj
  obtain ⟨w', hw'⟩ := mem_dom.mp hj'
  have heq := (finSeqs_isFunction hu).2 _ _ _ he (hs hw')
  exact hr.2 j hj w hw (heq.symm ▸ hw')

theorem Good.prefix (hg : Good a k u) (ht : t ∈ finSeqs ZFSet.omega)
    (hu : u ∈ finSeqs ZFSet.omega) (hs : t ⊆ u) : Good a k t :=
  fun i hi v hv hk hr ↦ hg i hi v hv hk (hr.extend ht hu hs)

private theorem value_bound (hb : MillerBounded n t) (he : ZFSet.pair i v ∈ t) : v ∈ n := by
  obtain ⟨_, _, w, hw, hpair⟩ := hb _ he
  exact (ZFSet.pair_inj.mp hpair).2.symm ▸ hw

theorem good_of_bounded (hb : MillerBounded k t) : Good a k t :=
  fun _ _ _ _ hk hr ↦ (ZFSet.mem_asymm hk (value_bound hb hr.1)).elim


/-- After a large child, every new record in the bounded extension lies
in the corresponding interval. -/
theorem Good.extend (hg : Good a k t) (ht : t ∈ finSeqs ZFSet.omega)
    (hu : u ∈ finSeqs ZFSet.omega) (hl : l ∈ ZFSet.omega) (hn : n ∈ l)
    (hs : snoc t l ⊆ u) (hb : MillerBounded m u) (hm : m ∈ ZFSet.omega)
    (hint : ∀ i ∈ ZFSet.omega, n ⊆ i → i ⊆ m → i ∈ a) : Good a k u := by
  have htu : t ⊆ u := fun _ h ↦ hs (subset_snoc _ _ h)
  have hchild : ZFSet.pair (dom t) l ∈ u := hs (mem_snoc.mpr (.inl rfl))
  intro i hi v hv hkv hr
  have hvm := (isOrdinal_omega.mem hm).isTransitive _ (value_bound hb hr.1)
  rcases (isOrdinal_omega.mem hi).mem_trichotomous
      (isOrdinal_omega.mem (finSeqs_dom_mem_omega ht)) with h | rfl | h
  · obtain ⟨v', hv'⟩ := mem_dom.mp h
    have he := (finSeqs_isFunction hu).2 _ _ _ hr.1 (htu hv')
    exact hg i hi v hv hkv ⟨he.symm ▸ hv', fun j hj w hw he ↦ hr.2 j hj w hw (htu he)⟩
  · have he := (finSeqs_isFunction hu).2 _ _ _ hr.1 hchild
    exact hint v hv ((isOrdinal_omega.mem hv).isTransitive _ (he.symm ▸ hn)) hvm
  · have hnl := (isOrdinal_omega.mem hv).isTransitive _ (hr.2 _ h l hl hchild) hn
    exact hint v hv ((isOrdinal_omega.mem hv).isTransitive _ hnl) hvm

end MillerGrouping

/-! ### Pruning Miller trees along intervals of records -/

namespace MillerGrouping

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]
    {T t u a f k : ZFSet.{u}}

/-- Prefixes of splitting nodes satisfying the record constraint. -/
def prune (T a k : ZFSet.{u}) :=
  ZFSet.sep (fun t ↦ ∃ u ∈ T, t ⊆ u ∧ MillerSplit T u ∧ Good a k u) T

theorem prune_mem (hT : IsMillerTree M T) (ha : a ∈ M) (hk : k ∈ ZFSet.omega) :
    prune T a k ∈ M := by
  have hd : Definable1 M (fun t ↦ ∃ u ∈ T, t ⊆ u ∧ MillerSplit T u ∧ Good a k u) :=
    DefinablePred.bex_const trans hT.1
      ((PureDelta0.subset 1 0).toDefinablePred.and
        (((DefinablePred.millerSplit 0 1).spec hT.1).and
          (((good_def 0 1 2).spec ha).spec (trans omega_mem hk))))
  exact sep_mem_of_definable hd hT.1

omit [TransitiveModel M] in
theorem good_prune (hT : IsMillerTree M T) (ht : t ∈ prune T a k) : Good a k t := by
  obtain ⟨ht, u, hu, htu, _, hg⟩ := ZFSet.mem_sep.mp ht
  exact hg.prefix (hT.2.1 ht) (hT.2.1 hu) htu

private theorem still_splits (hT : IsMillerTree M T) (hf : f ∈ omegaFunsIn M)
    (hb : ∀ n ∈ ZFSet.omega, Bound T n (apply f n)) (hi : Intervals f a)
    (ht : t ∈ T) (hsp : MillerSplit T t) (hg : Good a k t) :
    MillerSplit (prune T a k) t := by
  intro r hr
  obtain ⟨m, hm, ht'⟩ := exists_millerBounded (hT.2.1 ht)
  obtain ⟨n, hn, hmn, hint⟩ := hi _ (union_mem_of_isOrdinal isOrdinal_omega hm hr)
  have hs : m ⊆ n := fun _ h ↦ hmn (ZFSet.mem_union.mpr (.inl h))
  have hrn : r ⊆ n := fun _ h ↦ hmn (ZFSet.mem_union.mpr (.inr h))
  have hp : MillerProtected n T t :=
    ⟨t, ht, ht'.mono hs, fun _ h ↦ h, ht, hsp, fun _ _ h ↦ .inr h⟩
  obtain ⟨l, hl, hnl, _, hv, rfl, u, hu, hs, hsu, hbu⟩ := hb n hn t ht hp
  have hu' := hg.extend (hT.2.1 ht) (hT.2.1 hu) hl hnl hs hbu
    (apply_mem_codomain (mem_omegaFunsIn.mp hf).2 hn) hint
  have hrl : r ∈ l := by
    rcases (isOrdinal_omega.mem hr).mem_trichotomous (isOrdinal_omega.mem hn) with h | rfl | h
    · exact (isOrdinal_omega.mem hl).isTransitive _ hnl h
    · exact hnl
    · exact (ZFSet.mem_irrefl n (hrn h)).elim
  exact ⟨l, hl, hrl, ZFSet.mem_sep.mpr ⟨hv, u, hu, hs, hsu, hu'⟩⟩

/-- The prefix closure of the good splitting nodes is a Miller tree
as soon as it contains one such node. -/
theorem pruned_tree (hT : IsMillerTree M T) (ha : a ∈ M) (hk : k ∈ ZFSet.omega)
    (hf : f ∈ omegaFunsIn M) (hb : ∀ n ∈ ZFSet.omega, Bound T n (apply f n))
    (hi : Intervals f a) (ht : t ∈ T) (hsp : MillerSplit T t) (hg : Good a k t) :
    IsMillerTree M (prune T a k) := by
  have hh {u} (hu : u ∈ T) := still_splits (k := k) hT hf hb hi hu
  refine ⟨prune_mem hT ha hk, fun _ h ↦ hT.2.1 (ZFSet.sep_subset h),
    ZFSet.mem_sep.mpr ⟨hT.2.2.1, t, ht, ZFSet.empty_subset _, hsp, hg⟩,
    ?_, ?_, ?_⟩
  · intro u hu v hv hsub
    obtain ⟨hut, w, hw, huw, hsw, hgw⟩ := ZFSet.mem_sep.mp hu
    exact ZFSet.mem_sep.mpr ⟨hT.prefix_mem hut hv hsub, w, hw, fun _ h ↦ huw (hsub h),
      hsw, hgw⟩
  · intro u hu
    obtain ⟨_, w, hw, huw, hsw, hgw⟩ := ZFSet.mem_sep.mp hu
    exact ⟨w, ZFSet.mem_sep.mpr ⟨hw, w, hw, fun _ h ↦ h, hsw, hgw⟩, huw, hh hw hsw hgw⟩
  · intro u hu i hi j hj hne hvi hvj
    have hut := (ZFSet.mem_sep.mp hu).1
    have hsplit := hT.split_of_two hut hi hj hne (ZFSet.sep_subset hvi) (ZFSet.sep_subset hvj)
    exact hh hut hsplit (good_prune hT hu)

end MillerGrouping

/-! ### The unbounded set of records of a Miller real -/

namespace MillerGrouping

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : Set ZFSet.{u}} {x n i : ZFSet.{u}}

/-- The values that occur as strict records. -/
def records (x : ZFSet.{u}) :=
  ZFSet.sep (fun v ↦ ∃ i ∈ ZFSet.omega, Record x i v) ZFSet.omega

theorem records_mem (hx : x ∈ M) : records x ∈ M := by
  have hd : Definable1 M (fun v ↦ ∃ i ∈ ZFSet.omega, Record x i v) :=
    DefinablePred.bex_const trans omega_mem ((record_def 0 1 2).spec hx)
  exact sep_mem_of_definable hd omega_mem

private theorem exists_record (hx : ZFSet.IsFunc ZFSet.omega ZFSet.omega x)
    (hi : i ∈ ZFSet.omega) (hn : n ∈ apply x i) :
    ∃ v ∈ records x, n ∈ v := by
  induction i using ZFSet.inductionOn with
  | h i ih =>
    have hv := apply_mem_codomain hx hi
    by_cases he : ∃ j ∈ i, n ∈ apply x j
    · obtain ⟨j, hj, hnj⟩ := he
      exact ih j hj (isOrdinal_omega.isTransitive _ hi hj) hnj
    refine ⟨_, ZFSet.mem_sep.mpr ⟨hv, i, hi, pair_apply_mem (isFunction_of_isFunc hx)
      ((dom_eq_of_isFunc hx).symm ▸ hi), fun j hj w hw hpair ↦ ?_⟩, hn⟩
    have hne : n ∉ w :=
      fun h ↦ he ⟨j, hj, (apply_eq_of_mem (isFunction_of_isFunc hx) hpair).symm ▸ h⟩
    rcases (isOrdinal_omega.mem hw).mem_trichotomous (isOrdinal_omega.mem hv) with h | h | h
    · exact h
    · exact (hne (h.symm ▸ hn)).elim
    · exact (hne ((isOrdinal_omega.mem hw).isTransitive _ h hn)).elim

/-- The record set of the generic Miller real is infinite. -/
theorem records_infinite (hG : IsGeneric (millerPoset M) G) :
    IsInfiniteSubOmega (records (val G (millerRealName M))) := by
  refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
  have hff := (isBijection_idFunc ZFSet.omega.{u}).1.1
  have hf : idFunc ZFSet.omega ∈ omegaFunsIn M :=
    mem_omegaFunsIn.mpr ⟨idFunc_mem omega_mem, hff⟩
  obtain ⟨i, hi, hni, hv⟩ := millerReal_frequently_gt hG hf (ZFSet.omega_succ hn)
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) (pair_mem_idFunc.mpr ⟨hi, rfl⟩)] at hv
  exact exists_record (isFunc_millerReal hG) hi
    (isOrdinal_omega.mem (apply_mem_codomain (isFunc_millerReal hG) hi) |>.isTransitive _
      hv (hni (ZFSet.mem_insert _ _)))


/-- Good nodes in a member of the generic filter control all records
of the resulting real above the prescribed bound. -/
theorem records_almost (hG : IsGeneric (millerPoset M) G)
    {T a k : ZFSet.{u}} (ht : T ∈ G) (hk : k ∈ ZFSet.omega)
    (h : ∀ t ∈ T, Good a k t) :
    AlmostSubset (records (val G (millerRealName M))) a := by
  refine ⟨k, hk, fun v hv hvk ↦ ?_⟩
  obtain ⟨hv, i, hi, hp, hr⟩ := ZFSet.mem_sep.mp hv
  obtain ⟨S, hs, s, hstem, hps⟩ := (mem_val_millerRealName hG).mp hp
  obtain ⟨R, hrG, hrt, hrs⟩ := hG.directed ht hs
  obtain ⟨hR, _, hrt⟩ := millerPoset_le_iff.mp hrt
  obtain ⟨_, hS, hrs⟩ := millerPoset_le_iff.mp hrs
  obtain ⟨t, ht⟩ := hR.exists_stem
  have hpt := ht.subset_of_tree_subset hS.2.1 hrs hstem hps
  exact h t (hrt ht.1) i hi v hv hvk
    ⟨hpt, fun j hj w hw he ↦ hr j hj w hw (ht.subset_real hG hrG he)⟩

end MillerGrouping

/-! ### Grouping by record values of a Miller real -/

section

open TransitiveModel MillerGrouping

/-- The same infinite set of record values works for every ground family
admitting arbitrarily late intervals prescribed by each ground function. -/
theorem miller_records_grouping {M : Set ZFSet.{u}} [TransitiveModel M]
    {G : Set ZFSet.{u}} (hG : IsGeneric (millerPoset M) G)
    {E : ZFSet.{u}} (he : E ∈ M)
    (h : ∀ f ∈ omegaFunsIn M, ∃ a ∈ E, Intervals f a) :
    ∃ a ∈ E, AlmostSubset (records (val G (millerRealName M))) a := by
  let Q (T : ZFSet.{u}) := ∃ a ∈ E, ∃ k ∈ ZFSet.omega, ∀ t ∈ T, Good a k t
  have hd : Definable1 M Q :=
    DefinablePred.bex_const trans he (DefinablePred.bex_const trans omega_mem
      (DefinablePred.ball trans 2 (MillerGrouping.good_def 2 1 0)))
  have hdense : ∀ T ∈ (millerPoset M).P, (millerPoset M).Le T (millerPoset M).one →
      ∃ R ∈ (millerPoset M).P, (millerPoset M).Le R T ∧ Q R := by
    intro T ht _
    have hT := mem_millerP.mp ht
    obtain ⟨f, hf, hb⟩ := bound_function hT
    obtain ⟨a, ha, hi⟩ := h f hf
    obtain ⟨t, ht, _, hsp⟩ := hT.exists_split hT.2.2.1
    obtain ⟨k, hk, htk⟩ := exists_millerBounded (hT.2.1 ht)
    have hr := pruned_tree hT (trans he ha) hk hf hb hi ht hsp (good_of_bounded htk)
    exact ⟨_, mem_millerP.mpr hr, millerPoset_le_iff.mpr ⟨hr, hT, ZFSet.sep_subset⟩,
      a, ha, k, hk, fun _ ht ↦ good_prune hT ht⟩
  obtain ⟨T, ht, ⟨a, ha, k, hk, hg⟩, _⟩ := hG.meets_definable_denseBelow hG.one_mem hd hdense
  exact ⟨a, ha, records_almost hG ht hk hg⟩

end

end TopologyByExample.Forcing
