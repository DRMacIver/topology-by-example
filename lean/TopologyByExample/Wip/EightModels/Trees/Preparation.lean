/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Conditions
public import TopologyByExample.Forcing.Examples.CountablyClosedForcing
import TopologyByExample.Forcing.CohenSymmetry.Finite
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Wip.EightModels.Trees.Poset

/-!
# Forcing a coherent family of patterns

Let `κ` and `S` be sets in a transitive model `M`. The conditions of the preparation are the
countable partial functions from `κ` to `S`. A condition `q` is stronger than `p` if the domain of
`q` contains the domain of `p` and the two functions differ at only finitely many points of it.

This poset is countably closed. A lower bound of a decreasing sequence takes at each point the
value of the first condition defined there. If CH holds in `M` and `S` is countable then the poset
satisfies the `ℵ₂`-chain condition, since two conditions whose union is a function are compatible.

* `patternForcing`: the poset.
* `isCountablyClosedIn_patternForcing`: it is countably closed.
* `hasAleph2CC_patternForcing`: it satisfies the `ℵ₂`-chain condition under CH.

The poset plays the role of the preparation in notes in this repository written by Codex (OpenAI's
AI model) under the direction of David R. MacIver, where conditions are countable families of
partial functions.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Forcing.EightModels

/-! ### Differences of partial functions -/

section Diff

variable {f p q r s t κ S ξ x y : ZFSet.{u}}

/-- The common arguments at which two partial functions differ. -/
@[expose] def diff (s t : ZFSet.{u}) : Set ZFSet.{u} :=
  {ξ | ∃ x y, ZFSet.pair ξ x ∈ s ∧ ZFSet.pair ξ y ∈ t ∧ x ≠ y}

theorem diff_comm : diff s t = diff t s :=
  Set.ext fun _ ↦ ⟨fun ⟨x, y, hx, hy, h⟩ ↦ ⟨y, x, hy, hx, h.symm⟩,
    fun ⟨x, y, hx, hy, h⟩ ↦ ⟨y, x, hy, hx, h.symm⟩⟩

theorem diff_subset_union (h : dom p ⊆ dom q ∨ dom r ⊆ dom q) :
    diff p r ⊆ diff p q ∪ diff q r := by
  rintro ξ ⟨x, y, hx, hy, hne⟩
  obtain ⟨z, hz⟩ : ∃ z, ZFSet.pair ξ z ∈ q :=
    h.elim (fun h ↦ mem_dom.mp (h (mem_dom.mpr ⟨x, hx⟩))) fun h ↦
      mem_dom.mp (h (mem_dom.mpr ⟨y, hy⟩))
  by_cases h1 : x = z
  · exact .inr ⟨z, y, hz, hy, h1 ▸ hne⟩
  · exact .inl ⟨x, z, hx, hz, h1⟩

theorem diff_mono (h : p ⊆ q) : diff p r ⊆ diff q r :=
  fun _ ⟨x, y, hx, hy, h'⟩ ↦ ⟨x, y, h hx, hy, h'⟩

theorem diff_eq_empty (hq : IsFunction q) (h : p ⊆ q) : diff p q = ∅ :=
  Set.eq_empty_iff_forall_notMem.mpr fun ξ ⟨x, y, hx, hy, hne⟩ ↦ hne (hq.2 ξ x y (h hx) hy)

/-- The function `q` extends `p` up to finitely many changes. -/
@[expose] def Almost (q p : ZFSet.{u}) : Prop := dom p ⊆ dom q ∧ (diff p q).Finite

theorem Almost.of_subset (hq : IsFunction q) (h : p ⊆ q) : Almost q p :=
  ⟨dom_mono h, by rw [diff_eq_empty hq h]; exact Set.finite_empty⟩

theorem Almost.trans (h : Almost r q) (h' : Almost q p) : Almost r p :=
  ⟨h'.1.trans h.1, (h'.2.union h.2).subset (diff_subset_union (.inl h'.1))⟩

theorem Almost.union (h : Almost r p) (h' : Almost r q) : Almost r (p ∪ q) := by
  refine ⟨fun ξ hξ ↦ ?_, (h.2.union h'.2).subset ?_⟩
  · rw [dom_union, ZFSet.mem_union] at hξ
    exact hξ.elim (fun h1 ↦ h.1 h1) fun h1 ↦ h'.1 h1
  · rintro ξ ⟨x, y, hx, hy, hne⟩
    exact (ZFSet.mem_union.mp hx).imp (fun h ↦ ⟨x, y, h, hy, hne⟩) fun h ↦ ⟨x, y, h, hy, hne⟩

/-- The function `s`, extended by the values of `t` outside its domain. -/
@[expose] noncomputable def over (s t : ZFSet.{u}) : ZFSet.{u} := s ∪ above t (dom s)

theorem pair_mem_over : ZFSet.pair ξ x ∈ over s t ↔
    ZFSet.pair ξ x ∈ s ∨ ZFSet.pair ξ x ∈ t ∧ ξ ∉ dom s := by
  rw [over, ZFSet.mem_union, pair_mem_above]

theorem subset_over : s ⊆ over s t := fun _ h ↦ ZFSet.mem_union.mpr (.inl h)

theorem dom_over : dom (over s t) = dom s ∪ dom t := by
  ext ξ
  simp only [ZFSet.mem_union, mem_dom, pair_mem_over]
  constructor
  · rintro ⟨x, h | ⟨h, -⟩⟩
    exacts [.inl ⟨x, h⟩, .inr ⟨x, h⟩]
  · rintro (⟨x, h⟩ | ⟨x, h⟩)
    · exact ⟨x, .inl h⟩
    · by_cases h1 : ∃ y, ZFSet.pair ξ y ∈ s
      · exact h1.imp fun y h ↦ .inl h
      · exact ⟨x, .inr ⟨h, h1⟩⟩

theorem isFunction_over (hs : IsFunction s) (ht : IsFunction t) : IsFunction (over s t) :=
  isFunction_union hs (isFunction_mono ht above_subset) fun _ b _ h h' ↦
    ((pair_mem_above.mp h').2 (mem_dom.mpr ⟨b, h⟩)).elim

/-- A function stronger than two functions is stronger than the second one extended over the
first. -/
theorem Almost.over_of (h : Almost r p) (h' : Almost r q) : Almost r (over p q) := by
  refine ⟨fun ξ hξ ↦ ?_, (h.2.union h'.2).subset ?_⟩
  · rw [dom_over, ZFSet.mem_union] at hξ
    exact hξ.elim (fun h1 ↦ h.1 h1) fun h1 ↦ h'.1 h1
  · rintro ξ ⟨x, y, hx, hy, hne⟩
    exact (pair_mem_over.mp hx).imp (fun h ↦ ⟨x, y, h, hy, hne⟩) fun h ↦ ⟨x, y, h.1, hy, hne⟩

/-- The changed function is stronger than the original one if only finitely many changes occur. -/
theorem Almost.over_right (ht : IsFunction t) (h : (diff t s).Finite) : Almost (over s t) t := by
  refine ⟨fun ξ hξ ↦ by rw [dom_over]; exact ZFSet.mem_union.mpr (.inr hξ), h.subset ?_⟩
  rintro ξ ⟨x, y, hx, hy, hne⟩
  rcases pair_mem_over.mp hy with hy | ⟨hy, -⟩
  · exact ⟨x, y, hx, hy, hne⟩
  · exact (hne (ht.2 ξ x y hx hy)).elim

end Diff

/-! ### The poset -/

section Poset

variable {M : Set ZFSet.{u}} [TransitiveModel M] {f p q r s t κ S ξ x y : ZFSet.{u}}

/-- The countable partial functions from `κ` to `S` in the model. -/
theorem mem_partials (hκ : κ ∈ M) (hS : S ∈ M) : p ∈ cntPartialFunsIn M κ S ↔
    p ∈ M ∧ p ⊆ ZFSet.prod κ S ∧ IsFunction p ∧ IsCountableIn M (dom p) :=
  mem_cntPartialFunsIn hκ hS

theorem over_mem_partials (hκ : κ ∈ M) (hS : S ∈ M) (hs : s ∈ cntPartialFunsIn M κ S)
    (ht : t ∈ cntPartialFunsIn M κ S) : over s t ∈ cntPartialFunsIn M κ S := by
  obtain ⟨h1, h2, h3, h4⟩ := (mem_partials hκ hS).mp hs
  obtain ⟨h1', h2', h3', h4'⟩ := (mem_partials hκ hS).mp ht
  refine (mem_partials hκ hS).mpr ⟨union_mem h1
    (Forcing.EightModels.above_mem h1' (dom_mem h1)), fun z hz ↦ ?_, isFunction_over h3 h3', ?_⟩
  · exact (ZFSet.mem_union.mp hz).elim (fun h ↦ h2 h) fun h ↦ h2' (above_subset h)
  · rw [dom_over]
    exact isCountableIn_union (dom_mem h1) (dom_mem h1') h4 h4'

theorem union_mem_partials (hκ : κ ∈ M) (hS : S ∈ M) (hs : s ∈ cntPartialFunsIn M κ S)
    (ht : t ∈ cntPartialFunsIn M κ S) (h : IsFunction (s ∪ t)) :
    s ∪ t ∈ cntPartialFunsIn M κ S := by
  obtain ⟨h1, h2, h3, h4⟩ := (mem_partials hκ hS).mp hs
  obtain ⟨h1', h2', h3', h4'⟩ := (mem_partials hκ hS).mp ht
  refine (mem_partials hκ hS).mpr ⟨union_mem h1 h1', fun z hz ↦ ?_, h, ?_⟩
  · exact (ZFSet.mem_union.mp hz).elim (fun h ↦ h2 h) fun h ↦ h2' h
  · rw [dom_union]
    exact isCountableIn_union (dom_mem h1) (dom_mem h1') h4 h4'

theorem subset_mem_partials (hκ : κ ∈ M) (hS : S ∈ M) (ht : t ∈ cntPartialFunsIn M κ S)
    (hs : s ∈ M) (h : s ⊆ t) : s ∈ cntPartialFunsIn M κ S := by
  obtain ⟨h1, h2, h3, h4⟩ := (mem_partials hκ hS).mp ht
  exact (mem_partials hκ hS).mpr ⟨hs, h.trans h2, isFunction_mono h3 h,
    isCountableIn_of_subset (dom_mem hs) (dom_mem h1) (dom_mono h) h4⟩

theorem empty_mem_partials (hκ : κ ∈ M) (hS : S ∈ M) : ∅ ∈ cntPartialFunsIn M κ S := by
  have h : dom (∅ : ZFSet.{u}) = ∅ := (ZFSet.eq_empty _).mpr fun ξ h ↦
    let ⟨_, h⟩ := mem_dom.mp h
    ZFSet.notMem_empty _ h
  refine (mem_partials hκ hS).mpr ⟨empty_mem M, ZFSet.empty_subset _,
    ⟨fun _ h ↦ (ZFSet.notMem_empty _ h).elim, fun _ _ _ h ↦ (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
  rw [h]
  exact isCountableIn_empty

/-- The order of the preparation, given by a formula. -/
private def AlmostIn (M : Set ZFSet.{u}) (κ S q p : ZFSet.{u}) : Prop :=
  dom p ⊆ dom q ∧ ∃ d ∈ M, IsFiniteIn M d ∧ ∀ ξ ∈ κ, ∀ x ∈ S, ∀ y ∈ S, ZFSet.pair ξ x ∈ p →
    ZFSet.pair ξ y ∈ q → x ≠ y → ξ ∈ d

private theorem almostIn_iff (hκ : κ ∈ M) (hS : S ∈ M) (hp : p ∈ cntPartialFunsIn M κ S)
    (hq : q ∈ cntPartialFunsIn M κ S) : AlmostIn M κ S q p ↔ Almost q p := by
  obtain ⟨hpM, hps, -⟩ := (mem_partials hκ hS).mp hp
  obtain ⟨hqM, hqs, -⟩ := (mem_partials hκ hS).mp hq
  refine and_congr_right fun _ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨d, -, hd, h⟩
    refine (CohenSymmetry.finite_out hd).subset ?_
    rintro ξ ⟨x, y, hx, hy, hne⟩
    exact h ξ (ZFSet.pair_mem_prod.mp (hps hx)).1 x (ZFSet.pair_mem_prod.mp (hps hx)).2 y
      (ZFSet.pair_mem_prod.mp (hqs hy)).2 hx hy hne
  · have hd : ZFSet.sep (fun ξ ↦ ∃ x ∈ S, ∃ y ∈ S, ZFSet.pair ξ x ∈ p ∧ ZFSet.pair ξ y ∈ q ∧
        x ≠ y) κ ∈ M := sep_mem_of_definable (by zfdef) hκ
    refine ⟨_, hd, CohenSymmetry.finite_in hd (h.subset fun ξ hξ ↦ ?_), fun ξ hξ x hx y hy h1 h2
      hne ↦ ZFSet.mem_sep.mpr ⟨hξ, x, hx, y, hy, h1, h2, hne⟩⟩
    obtain ⟨-, x, -, y, -, h⟩ := ZFSet.mem_sep.mp hξ
    exact ⟨x, y, h⟩

private theorem pairSep_almost (hκ : κ ∈ M) (hS : S ∈ M) :
    ZFSet.pairSep Almost (cntPartialFunsIn M κ S) (cntPartialFunsIn M κ S) =
      ZFSet.pairSep (AlmostIn M κ S) (cntPartialFunsIn M κ S) (cntPartialFunsIn M κ S) := by
  ext z
  simp only [ZFSet.mem_pairSep]
  exact exists_congr fun a ↦ and_congr_right fun ha ↦ exists_congr fun b ↦ and_congr_right
    fun hb ↦ and_congr_right fun _ ↦ (almostIn_iff hκ hS hb ha).symm

variable (M κ S) in
/-- **The preparation.** Its conditions are the countable partial functions from `κ` to `S`. They
are ordered by extension up to finitely many changes. -/
noncomputable def patternForcing (hκ : κ ∈ M) (hS : S ∈ M) : ForcingPoset M where
  P := cntPartialFunsIn M κ S
  le := ZFSet.pairSep Almost (cntPartialFunsIn M κ S) (cntPartialFunsIn M κ S)
  one := ∅
  P_mem := cntPartialFunsIn_mem hκ hS
  le_mem := by
    have hP := cntPartialFunsIn_mem hκ hS
    have hfin := definable1_isFiniteIn (M := M)
    rw [pairSep_almost hκ hS]
    refine TransitiveModel.pairSep_mem ?_ hP hP
    unfold AlmostIn
    zfdef [hfin]
  one_mem := empty_mem M
  one_mem_P := empty_mem_partials hκ hS
  le_subset := pairSep_subset
  le_refl p hp := pair_mem_pairSep.mpr
    ⟨hp, hp, .of_subset ((mem_partials hκ hS).mp hp).2.2.1 fun _ h ↦ h⟩
  le_trans p q r h h' := by
    obtain ⟨hp, -, h⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, hr, h'⟩ := pair_mem_pairSep.mp h'
    exact pair_mem_pairSep.mpr ⟨hp, hr, h.trans h'⟩
  le_one p hp := pair_mem_pairSep.mpr ⟨hp, empty_mem_partials hκ hS,
    .of_subset ((mem_partials hκ hS).mp hp).2.2.1 (ZFSet.empty_subset _)⟩

theorem patternForcing_P (hκ : κ ∈ M) (hS : S ∈ M) :
    (patternForcing M κ S hκ hS).P = cntPartialFunsIn M κ S := by rw [patternForcing]

theorem patternForcing_le_iff (hκ : κ ∈ M) (hS : S ∈ M) : (patternForcing M κ S hκ hS).Le q p ↔
    q ∈ cntPartialFunsIn M κ S ∧ p ∈ cntPartialFunsIn M κ S ∧ Almost q p := by
  rw [patternForcing]
  exact pair_mem_pairSep

/-- **The preparation is countably closed.** -/
theorem isCountablyClosedIn_patternForcing (hκ : κ ∈ M) (hS : S ∈ M) :
    IsCountablyClosedIn M (patternForcing M κ S hκ hS) := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have hP := cntPartialFunsIn_mem hκ hS
  intro f hf hd
  rw [patternForcing_P] at hf ⊢
  obtain ⟨hfM, hff⟩ := (mem_funsIn hw hP).mp hf
  have hfP {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : apply f n ∈ cntPartialFunsIn M κ S :=
    apply_mem_codomain hff hn
  have hanti (m n : ℕ) (h : m ≤ n) : Almost (apply f (zfNat n)) (apply f (zfNat m)) := by
    induction n, h using Nat.le_induction with
    | base =>
      exact .of_subset ((mem_partials hκ hS).mp (hfP (zfNat_mem_omega m))).2.2.1 fun _ h ↦ h
    | succ n _ ih =>
      exact ((patternForcing_le_iff hκ hS).mp (hd _ (zfNat_mem_omega n))).2.2.trans ih
  -- the value at each point is that of the first condition defined there
  set q := ZFSet.pairSep (fun ξ x ↦ ∃ n ∈ ZFSet.omega.{u}, ∃ p ∈ cntPartialFunsIn M κ S,
    ZFSet.pair n p ∈ f ∧ ZFSet.pair ξ x ∈ p ∧ ∀ m ∈ n, ∀ p' ∈ cntPartialFunsIn M κ S,
      ZFSet.pair m p' ∈ f → ξ ∉ dom p') κ S
  have hqM : q ∈ M := TransitiveModel.pairSep_mem (by zfdef) hκ hS
  have hfn := isFunction_of_isFunc hff
  have hg {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair n (apply f n) ∈ f :=
    pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hn)
  have hq {ξ x : ZFSet.{u}} : ZFSet.pair ξ x ∈ q ↔ ∃ n : ℕ,
      ZFSet.pair ξ x ∈ apply f (zfNat n) ∧ ∀ m < n, ξ ∉ dom (apply f (zfNat m)) := by
    refine pair_mem_pairSep.trans ⟨?_, ?_⟩
    · rintro ⟨-, -, n, hn, p, -, hnp, hx, h⟩
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
      refine ⟨n, apply_eq_of_mem hfn hnp ▸ hx, fun m hm ↦ ?_⟩
      have hmw := zfNat_mem_omega.{u} m
      exact h _ (zfNat_mem_iff.mpr hm) _ (hfP hmw) (hg hmw)
    · rintro ⟨n, hx, h⟩
      have hnw := zfNat_mem_omega.{u} n
      obtain ⟨h1, h2⟩ := ZFSet.pair_mem_prod.mp (((mem_partials hκ hS).mp (hfP hnw)).2.1 hx)
      refine ⟨h1, h2, _, hnw, _, hfP hnw, hg hnw, hx, fun m hm p' _ hmp ↦ ?_⟩
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp (isOrdinal_omega.isTransitive _ hnw hm)
      exact apply_eq_of_mem hfn hmp ▸ h m (zfNat_mem_iff.mp hm)
  have hqd {n : ℕ} {ξ : ZFSet.{u}} (h : ξ ∈ dom (apply f (zfNat n))) :
      ∃ m ≤ n, ∃ x, ZFSet.pair ξ x ∈ apply f (zfNat m) ∧ ZFSet.pair ξ x ∈ q := by
    classical
    have hex : ∃ n : ℕ, ξ ∈ dom (apply f (zfNat n)) := ⟨n, h⟩
    obtain ⟨x, hx⟩ := mem_dom.mp (Nat.find_spec hex)
    exact ⟨Nat.find hex, Nat.find_min' hex h, x, hx, hq.mpr ⟨_, hx, fun m hm ↦ Nat.find_min hex hm⟩⟩
  have hqP : q ∈ cntPartialFunsIn M κ S := by
    refine (mem_partials hκ hS).mpr ⟨hqM, pairSep_subset, ⟨fun z hz ↦ ?_, fun ξ x y hx hy ↦ ?_⟩, ?_⟩
    · obtain ⟨a, -, b, -, h⟩ := ZFSet.mem_prod.mp (pairSep_subset hz)
      exact ⟨a, b, h⟩
    · obtain ⟨n, hx, hn⟩ := hq.mp hx
      obtain ⟨m, hy, hm⟩ := hq.mp hy
      obtain h | rfl | h := lt_trichotomy n m
      · exact (hm n h (mem_dom.mpr ⟨x, hx⟩)).elim
      · exact ((mem_partials hκ hS).mp (hfP (zfNat_mem_omega n))).2.2.1.2 ξ x y hx hy
      · exact (hn m h (mem_dom.mpr ⟨y, hy⟩)).elim
    · have hc : IsCountableIn M (ZFSet.sep (fun ξ ↦ ∃ n ∈ ZFSet.omega.{u},
          ∃ p ∈ cntPartialFunsIn M κ S, ZFSet.pair n p ∈ f ∧ ξ ∈ dom p) κ) := by
        refine CccPrecaliber.isCountableIn_biUnion hw hκ isCountableIn_omega
          (R := fun n ξ ↦ ∃ p ∈ cntPartialFunsIn M κ S, ZFSet.pair n p ∈ f ∧ ξ ∈ dom p)
          (by zfdef) fun n hn ↦ ?_
        obtain ⟨h1, -, -, h4⟩ := (mem_partials hκ hS).mp (hfP hn)
        have hnM : n ∈ M := trans hw hn
        refine isCountableIn_of_subset (sep_mem_of_definable (by zfdef) hκ) (dom_mem h1)
          (fun ξ hξ ↦ ?_) h4
        obtain ⟨-, p, -, hnp, h⟩ := ZFSet.mem_sep.mp hξ
        exact apply_eq_of_mem hfn hnp ▸ h
      refine isCountableIn_of_subset (dom_mem hqM) (sep_mem_of_definable (by zfdef) hκ)
        (fun ξ hξ ↦ ?_) hc
      obtain ⟨x, hx⟩ := mem_dom.mp hξ
      obtain ⟨h1, -, n, hn, p, hp, hnp, h2, -⟩ := pair_mem_pairSep.mp hx
      exact ZFSet.mem_sep.mpr ⟨h1, n, hn, p, hp, hnp, mem_dom.mpr ⟨x, h2⟩⟩
  refine ⟨q, hqP, fun n hn ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  refine (patternForcing_le_iff hκ hS).mpr ⟨hqP, hfP hn, fun ξ hξ ↦ ?_, ?_⟩
  · obtain ⟨-, -, x, -, hx⟩ := hqd hξ
    exact mem_dom.mpr ⟨x, hx⟩
  · refine ((Set.finite_lt_nat (n + 1)).biUnion fun m hm ↦
      (hanti m n (Nat.lt_succ_iff.mp hm)).2).subset ?_
    rintro ξ ⟨x, y, hx, hy, hne⟩
    obtain ⟨m, hm, z, hz, hzq⟩ := hqd (mem_dom.mpr ⟨x, hx⟩)
    refine Set.mem_biUnion (x := m) (Nat.lt_succ_iff.mpr hm) ⟨z, x, hz, hx, fun h ↦ hne ?_⟩
    rw [← h]
    exact ((mem_partials hκ hS).mp hqP).2.2.1.2 ξ z y hzq hy

/-! ### The chain condition -/

/-- Conditions whose union is a function are compatible. -/
theorem patternForcing_compat (hκ : κ ∈ M) (hS : S ∈ M) (hs : s ∈ cntPartialFunsIn M κ S)
    (ht : t ∈ cntPartialFunsIn M κ S) (h : IsFunction (s ∪ t)) :
    (patternForcing M κ S hκ hS).Compat s t := by
  have hu := union_mem_partials hκ hS hs ht h
  exact ⟨s ∪ t, by rwa [patternForcing_P], (patternForcing_le_iff hκ hS).mpr ⟨hu, hs,
    .of_subset h fun _ h ↦ ZFSet.mem_union.mpr (.inl h)⟩, (patternForcing_le_iff hκ hS).mpr
      ⟨hu, ht, .of_subset h fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩⟩

/-- **The preparation satisfies the `ℵ₂`-chain condition under CH.** -/
theorem hasAleph2CC_patternForcing (hCH : CHIn M) (hκ : κ ∈ M) (hS : S ∈ M)
    (hSc : IsCountableIn M S) : HasAleph2CC M (patternForcing M κ S hκ hS) := by
  intro A hA hanti
  obtain ⟨c, hc, hci⟩ := hSc
  have hcf := isFunction_of_isFunc hci.1
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2w := zfNat_mem_omega.{u} 2
  have hz : zfNat.{u} 0 ∈ M := trans hw (zfNat_mem_omega 0)
  have ho : zfNat.{u} 1 ∈ M := trans hw (zfNat_mem_omega 1)
  have h2 : zfNat.{u} 2 ∈ M := trans hw h2w
  set Q := addOmega1Poset M κ hκ
  have hQM := Q.P_mem
  have hP := cntPartialFunsIn_mem hκ hS
  have hAP : A ⊆ cntPartialFunsIn M κ S := patternForcing_P hκ hS ▸ hanti.1
  -- the bits of the codes of the values of a condition
  let Val (p ξ n i : ZFSet.{u}) : Prop := n ∈ ZFSet.omega.{u} ∧ ∃ x ∈ S, ∃ m ∈ ZFSet.omega.{u},
    ZFSet.pair ξ x ∈ p ∧ ZFSet.pair x m ∈ c ∧ (n = m ∧ i = zfNat 1 ∨ n ≠ m ∧ i = zfNat 0)
  let R (p b : ZFSet.{u}) : Prop := ∀ ξ ∈ κ, ∀ n ∈ aleph1In M, ∀ i ∈ zfNat.{u} 2,
    ZFSet.pair (ZFSet.pair ξ n) i ∈ b ↔ Val p ξ n i
  have hR : Definable2 M R := by
    change Definable2 M fun p b ↦ ∀ ξ ∈ κ, ∀ n ∈ aleph1In M, ∀ i ∈ zfNat.{u} 2,
      ZFSet.pair (ZFSet.pair ξ n) i ∈ b ↔ (n ∈ ZFSet.omega.{u} ∧ ∃ x ∈ S, ∃ m ∈ ZFSet.omega.{u},
        ZFSet.pair ξ x ∈ p ∧ ZFSet.pair x m ∈ c ∧ (n = m ∧ i = zfNat 1 ∨ n ≠ m ∧ i = zfNat 0))
    zfdef
  have hex {p : ZFSet.{u}} (hp : p ∈ cntPartialFunsIn M κ S) : ∃ b ∈ Q.P, R p b := by
    obtain ⟨hpM, hps, hpf, hpc⟩ := (mem_partials hκ hS).mp hp
    set b := ZFSet.pairSep (fun e i ↦ ∃ ξ ∈ κ, ∃ n ∈ aleph1In M, e = ZFSet.pair ξ n ∧
      (n ∈ ZFSet.omega.{u} ∧ ∃ x ∈ S, ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair ξ x ∈ p ∧
        ZFSet.pair x m ∈ c ∧ (n = m ∧ i = zfNat 1 ∨ n ≠ m ∧ i = zfNat 0)))
      (ZFSet.prod κ (aleph1In M)) (zfNat 2)
    have hpr := prod_mem hκ h1
    have hb : b ∈ M := TransitiveModel.pairSep_mem (by zfdef) hpr h2
    have hbR : R p b := fun ξ hξ n hn i hi ↦ by
      refine pair_mem_pairSep.trans ⟨?_, fun h ↦ ?_⟩
      · rintro ⟨-, -, ξ', -, n', -, he, h⟩
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
        exact h
      · exact ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hn⟩, hi, ξ, hξ, n, hn, rfl, h⟩
    refine ⟨b, (mem_addOmega1Poset_P hκ).mpr ⟨hb, pairSep_subset, ⟨fun z hz ↦ ?_,
      fun e i j hi hj ↦ ?_⟩, ?_⟩, hbR⟩
    · obtain ⟨a, -, b, -, h⟩ := ZFSet.mem_prod.mp (pairSep_subset hz)
      exact ⟨a, b, h⟩
    · obtain ⟨-, -, ξ, -, n, -, rfl, -, x, -, m, -, h3, h4, h5⟩ := pair_mem_pairSep.mp hi
      obtain ⟨-, -, ξ', -, n', -, he, -, x', -, m', -, h3', h4', h5'⟩ := pair_mem_pairSep.mp hj
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain rfl := hpf.2 _ _ _ h3 h3'
      obtain rfl := hcf.2 _ _ _ h4 h4'
      rcases h5 with ⟨h5, rfl⟩ | ⟨h5, rfl⟩ <;> rcases h5' with ⟨h6, rfl⟩ | ⟨h6, rfl⟩
      exacts [rfl, (h6 h5).elim, (h5 h6).elim, rfl]
    · refine isCountableIn_of_subset (dom_mem hb) (prod_mem (dom_mem hpM) hw) (fun e he ↦ ?_)
        (isCountableIn_prod (dom_mem hpM) hw hpc isCountableIn_omega)
      obtain ⟨i, hi⟩ := mem_dom.mp he
      obtain ⟨-, -, ξ, -, n, -, rfl, hn, x, -, m, -, h3, -⟩ := pair_mem_pairSep.mp hi
      exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨x, h3⟩, hn⟩
  -- compatible codes come from compatible conditions
  have hcomp {p p' b b' : ZFSet.{u}} (hp : p ∈ cntPartialFunsIn M κ S)
      (hp' : p' ∈ cntPartialFunsIn M κ S) (h : R p b) (h' : R p' b') (hbb : Q.Compat b b') :
      (patternForcing M κ S hκ hS).Compat p p' := by
    obtain ⟨r, -, h3, h4⟩ := hbb
    obtain ⟨hr, -, h3⟩ := (addOmega1Poset_le_iff hκ).mp h3
    obtain ⟨-, -, h4⟩ := (addOmega1Poset_le_iff hκ).mp h4
    have hrf := ((mem_addOmega1Poset_P hκ).mp hr).2.2.1
    obtain ⟨-, hps, hpf, -⟩ := (mem_partials hκ hS).mp hp
    obtain ⟨-, hps', hpf', -⟩ := (mem_partials hκ hS).mp hp'
    refine patternForcing_compat hκ hS hp hp' (isFunction_union hpf hpf' fun ξ x y hx hy ↦ ?_)
    obtain ⟨hξ, hxS⟩ := ZFSet.pair_mem_prod.mp (hps hx)
    obtain ⟨-, hyS⟩ := ZFSet.pair_mem_prod.mp (hps' hy)
    have hm := apply_mem_codomain hci.1 hxS
    have hm' := apply_mem_codomain hci.1 hyS
    have hxm := pair_apply_mem hcf ((dom_eq_of_isFunc hci.1).symm ▸ hxS)
    have hym := pair_apply_mem hcf ((dom_eq_of_isFunc hci.1).symm ▸ hyS)
    have hn : apply c x ∈ aleph1In M := omega_subset_aleph1In hm
    have hone := h3 ((h ξ hξ _ hn (zfNat 1) (zfNat_mem_iff.mpr (by decide))).mpr
      ⟨hm, x, hxS, _, hm, hx, hxm, .inl ⟨rfl, rfl⟩⟩)
    by_cases he : apply c x = apply c y
    · exact hci.2 x hxS y hyS _ hm hxm (he ▸ hym)
    · have hzero := h4 ((h' ξ hξ _ hn (zfNat 0) (zfNat_mem_iff.mpr (by decide))).mpr
        ⟨hm, y, hyS, _, hm', hy, hym, .inr ⟨he, rfl⟩⟩)
      exact absurd (zfNat_injective (hrf.2 _ _ _ hone hzero)) (by decide)
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable hA hQM hR fun p hp ↦ hex (hAP hp)
  have hFn := isFunction_of_isFunc hFf
  have hself {p p' : ZFSet.{u}} (hp : p ∈ A) (hp' : p' ∈ A)
      (h : Q.Compat (apply F p) (apply F p')) :
      p = p' := by
    by_contra hne
    exact hanti.2 p hp p' hp' hne (hcomp (hAP hp) (hAP hp') (hFR p hp) (hFR p' hp') h)
  have hB := ran_mem hF
  have hBQ : ran F ⊆ Q.P := fun b hb ↦ by
    obtain ⟨p, hp⟩ := mem_ran.mp hb
    exact (ZFSet.pair_mem_prod.mp (hFf.1 hp)).2
  have hBA := addOmega1Poset_aleph2_cc_of_ch hCH hκ (ran F) hB ⟨hBQ, fun b hb b' hb' hne hcb ↦ by
    obtain ⟨p, hp⟩ := mem_ran.mp hb
    obtain ⟨p', hp'⟩ := mem_ran.mp hb'
    have hpA := (ZFSet.pair_mem_prod.mp (hFf.1 hp)).1
    have hpA' := (ZFSet.pair_mem_prod.mp (hFf.1 hp')).1
    rw [← apply_eq_of_mem hFn hp, ← apply_eq_of_mem hFn hp'] at hcb hne
    exact hne (hself hpA hpA' hcb ▸ rfl)⟩
  refine hasInjectionIn_trans hA hB h1 ⟨F, hF, ⟨fun z hz ↦ ?_, hFf.2⟩, fun p hp p' hp' b _ h h' ↦
    ?_⟩ hBA
  · obtain ⟨p, hp, b, -, rfl⟩ := ZFSet.mem_prod.mp (hFf.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hp, mem_ran.mpr ⟨p, hz⟩⟩
  · have hb := (ZFSet.pair_mem_prod.mp (hFf.1 h)).2
    refine hself hp hp' ?_
    rw [apply_eq_of_mem hFn h, apply_eq_of_mem hFn h']
    exact ⟨b, hb, Q.le_refl b hb, Q.le_refl b hb⟩

end Poset

end TopologyByExample.EightModels.Trees
