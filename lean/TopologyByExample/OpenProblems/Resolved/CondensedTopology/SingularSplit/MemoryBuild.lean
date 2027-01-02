/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.Memory
import TopologyByExample.Forcing.Submodels.HTheta

/-!
# A homogeneous memory with auxiliary labels

Use two copies of the sets of hereditary size at most aleph omega.
A fresh index encodes its desired incidences and the two test sets. Its
rank exceeds the ranks of all points of the tests, so previous requests
cannot affect the prescribed incidences. Fresh auxiliary labels use the
same construction. Only requests from an index to a distinguished label
are honored among incidences with the distinguished labels.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel

open Forcing Forcing.TransitiveModel ZFSet

namespace Build

variable (V : Set ZFSet.{u}) [TransitiveModel V]

private abbrev κ := alephOmegaIn V
private abbrev θ := cardSuccIn V (κ V)
private abbrev U := heredCardLtIn V (θ V)

private theorem θ_mem : θ V ∈ V := cardSuccIn_mem alephOmegaIn_mem

private theorem κ_mem : κ V ∈ θ V :=
  mem_cardSuccIn_of_isOrdinal alephOmegaIn_mem isOrdinal_alephOmegaIn

private theorem θ_reg : IsRegularCardinalIn V (θ V) :=
  (isRegularCardinalIn_cardSuccIn alephOmegaIn_mem isCardinalIn_alephOmegaIn
    (alephNatIn_subset_alephOmegaIn 0)).1

private theorem κ_sub : κ V ⊆ θ V := (θ_reg V).1.1.isTransitive _ (κ_mem V)

private theorem ω_mem : ZFSet.omega ∈ κ V := alephNatIn_mem_alephOmegaIn 0

private theorem U_mem : U V ∈ V := heredCardLtIn_mem (θ_mem V)

private theorem U_ord : κ V ∈ U V :=
  ordinal_mem_heredCardLtIn (θ_mem V) (θ_reg V).1 (κ_mem V)

private theorem U_sub : κ V ⊆ U V :=
  heredCardLtIn_isTransitive (θ_mem V) (θ_reg V).1 _ (U_ord V)

private theorem U_empty : ∅ ∈ U V :=
  empty_mem_heredCardLtIn (θ_mem V) (θ_reg V).1 (κ_sub V (ω_mem V))

private theorem U_pair {x y : ZFSet.{u}} (hx : x ∈ U V) (hy : y ∈ U V) :
    ZFSet.pair x y ∈ U V :=
  pair_mem_heredCardLtIn (θ_mem V) (θ_reg V) (κ_sub V (ω_mem V)) hx hy

private abbrev Short (a : ZFSet.{u}) := ∃ b ∈ κ V, HasInjectionIn V a b

private theorem short_of_countable {a : ZFSet.{u}} (ha : IsCountableIn V a) : Short V a :=
  ⟨_, ω_mem V, ha⟩

private theorem U_short {a : ZFSet.{u}} (ha : a ∈ V) (hs : a ⊆ U V) (hc : Short V a) :
    a ∈ U V := by
  obtain ⟨b, hb, hi⟩ := hc
  exact mem_heredCardLtIn_of_subset (θ_mem V) (θ_reg V) (κ_sub V (ω_mem V))
    ha hs ⟨b, κ_sub V hb, hi⟩

private theorem U_subset {a b : ZFSet.{u}} (ha : a ∈ V) (hb : b ∈ U V) (hs : a ⊆ b) :
    a ∈ U V :=
  subset_mem_heredCardLtIn_of_mem (θ_mem V) (θ_reg V).1 ha hb hs

private theorem rank₁ (x y : ZFSet.{u}) : x.rank < (ZFSet.pair x y).rank := by
  have h : x ∈ ({x, y} : ZFSet.{u}) := mem_pair.mpr (Or.inl rfl)
  exact (rank_lt_of_mem h).trans
    (rank_lt_of_mem (show ({x, y} : ZFSet.{u}) ∈ ZFSet.pair x y from mem_pair.mpr (Or.inr rfl)))

private theorem rank₂ (x y : ZFSet.{u}) : y.rank < (ZFSet.pair x y).rank := by
  have h : y ∈ ({x, y} : ZFSet.{u}) := mem_pair.mpr (Or.inr rfl)
  exact (rank_lt_of_mem h).trans
    (rank_lt_of_mem (show ({x, y} : ZFSet.{u}) ∈ ZFSet.pair x y from mem_pair.mpr (Or.inr rfl)))

private def request (x y : ZFSet.{u}) : Prop :=
  ∃ p ∈ U V, ∃ q ∈ U V, ∃ w ∈ U V, x = ZFSet.pair (ZFSet.pair p q) w ∧ y ∈ p

private def reverse (x y : ZFSet.{u}) : Prop :=
  ∃ p ∈ U V, ∃ q ∈ U V, ∃ w ∈ U V, x = ZFSet.pair (ZFSet.pair p q) w ∧ y ∈ q ∧ y ∉ p

private def sends (x y : ZFSet.{u}) : Prop :=
  ∃ w ∈ U V, ∃ t ∈ U V, ∃ z ∈ U V, x = ZFSet.pair w (ZFSet.pair t z) ∧ Short V t ∧ y ∈ t

private def R := pairSep (fun x y ↦ request V x y ∨ reverse V y x) (U V) (U V)

private def A :=
  pairSep (fun x b ↦ sends V x b ∨ (b ∉ κ V ∧ sends V b x)) (U V) (U V)

private theorem req_def : Definable2 V (request V) := by
  have hu := U_mem V
  unfold request
  zfdef

private theorem rev_def : Definable2 V (reverse V) := by
  have hu := U_mem V
  unfold reverse
  zfdef

private theorem send_def : Definable2 V (sends V) := by
  have hu := U_mem V
  have hk : κ V ∈ V := alephOmegaIn_mem
  unfold sends Short
  zfdef [definable_hasInjectionIn (V := V)]

private theorem R_mem : R V ∈ V :=
  pairSep_mem (by zfdef [req_def V, rev_def V]) (U_mem V) (U_mem V)

private theorem A_mem : A V ∈ V := by
  have hk : κ V ∈ V := alephOmegaIn_mem
  exact pairSep_mem (by zfdef [send_def V]) (U_mem V) (U_mem V)

variable {x y p q w t z h l : ZFSet.{u}}

private theorem memR : ZFSet.pair x y ∈ R V ↔
    x ∈ U V ∧ y ∈ U V ∧ (request V x y ∨ reverse V y x) := pair_mem_pairSep

private theorem memA : ZFSet.pair x y ∈ A V ↔
    x ∈ U V ∧ y ∈ U V ∧ (sends V x y ∨ (y ∉ κ V ∧ sends V y x)) := pair_mem_pairSep

private theorem rank_req (hr : request V x y) : y.rank < x.rank := by
  obtain ⟨a, -, b, -, w, -, rfl, ha⟩ := hr
  exact ((rank_lt_of_mem ha).trans (rank₁ a b)).trans (rank₁ _ w)

private theorem rank_rev (hr : reverse V x y) : y.rank < x.rank := by
  obtain ⟨a, -, b, -, w, -, rfl, hb, -⟩ := hr
  exact ((rank_lt_of_mem hb).trans (rank₂ a b)).trans (rank₁ _ w)

private theorem rank_send (hr : sends V x y) : y.rank < x.rank := by
  obtain ⟨a, -, b, -, w, -, rfl, -, hb⟩ := hr
  exact ((rank_lt_of_mem hb).trans (rank₁ b w)).trans (rank₂ a _)

private theorem incompatible (hr : request V x y) (hs : reverse V x y) : False := by
  obtain ⟨a, -, b, -, w, -, rfl, ha⟩ := hr
  obtain ⟨c, -, d, -, v, -, he, -, hc⟩ := hs
  obtain ⟨rfl, -⟩ := pair_inj.mp (pair_inj.mp he).1
  exact hc ha

private theorem asymm (x y : ZFSet.{u}) (hx : ZFSet.pair x y ∈ R V) :
    ZFSet.pair y x ∉ R V := by
  intro hy
  rcases ((memR V).mp hx).2.2 with h | h <;> rcases ((memR V).mp hy).2.2 with g | g
  · exact (rank_req V h).not_ge (rank_req V g).le
  · exact incompatible V h g
  · exact incompatible V g h
  · exact (rank_rev V h).not_ge (rank_rev V g).le

private theorem small (hx : x ∈ U V) : Short V (sectionIn (A V) (κ V) x) := by
  have hxV := trans (U_mem V) hx
  have hs := sectionIn_mem (A_mem V) (show κ V ∈ V from alephOmegaIn_mem) hxV
  by_cases he : ∃ w ∈ U V, ∃ t ∈ U V, ∃ z ∈ U V,
      x = ZFSet.pair w (ZFSet.pair t z) ∧ Short V t
  · obtain ⟨w, -, t, ht, z, -, rfl, a, ha, hi⟩ := he
    have htV := trans (U_mem V) ht
    refine ⟨a, ha, hasInjectionIn_trans hs htV (trans alephOmegaIn_mem ha)
      (hasInjectionIn_of_subset hs ?_) hi⟩
    intro y hy
    obtain ⟨hy', hadj⟩ := mem_sectionIn.mp hy
    rcases ((memA V).mp hadj).2.2 with h | h
    · obtain ⟨w', -, t', -, z', -, h', -, ht'⟩ := h
      obtain ⟨rfl, -⟩ := pair_inj.mp (pair_inj.mp h').2
      exact ht'
    · exact (h.1 hy').elim
  · refine short_of_countable V (hasInjectionIn_of_subset hs ?_)
    intro y hy
    obtain ⟨hy', hadj⟩ := mem_sectionIn.mp hy
    rcases ((memA V).mp hadj).2.2 with h | h
    · obtain ⟨w, hw, t, ht, z, hz, heq, ht', -⟩ := h
      exact (he ⟨w, hw, t, ht, z, hz, heq, ht'⟩).elim
    · exact (h.1 hy').elim

private def code (h l p q t : ZFSet.{u}) :=
  ZFSet.pair (ZFSet.pair p q) (ZFSet.pair t (ZFSet.pair h l))

private theorem code_mem (hh : h ∈ U V) (hl : l ∈ U V)
    (hp : p ∈ U V) (hq : q ∈ U V) (ht : t ∈ U V) :
    code h l p q t ∈ U V :=
  U_pair V (U_pair V hp hq) (U_pair V ht (U_pair V hh hl))

private theorem code_high_left (p q t : ZFSet.{u}) (l : ZFSet.{u}) (hx : x ∈ h) :
    x.rank < (code h l p q t).rank :=
  (((rank_lt_of_mem hx).trans (rank₁ h l)).trans (rank₂ t _)).trans (rank₂ _ _)

private theorem code_high_right (p q t : ZFSet.{u}) (h : ZFSet.{u}) (hx : x ∈ l) :
    x.rank < (code h l p q t).rank :=
  (((rank_lt_of_mem hx).trans (rank₂ h l)).trans (rank₂ t _)).trans (rank₂ _ _)

private theorem send_code (hh : h ∈ U V) (hl : l ∈ U V)
    (hp : p ∈ U V) (hq : q ∈ U V) (ht : t ∈ U V) (hs : Short V t) :
    sends V (code h l p q t) x ↔ x ∈ t := by
  constructor
  · rintro ⟨w', -, t', -, z', -, he, -, hx⟩
    obtain ⟨rfl, -⟩ := pair_inj.mp (pair_inj.mp he).2
    exact hx
  · exact fun hx ↦ ⟨_, U_pair V hp hq, _, ht, _, U_pair V hh hl, rfl, hs, hx⟩

private theorem realize_vertex (hh : h ∈ U V) (hl : l ∈ U V)
    (hp : p ∈ U V) (hq : q ∈ U V) (hd : ∀ i ∈ p, i ∉ q) (ht : t ∈ U V)
    (hs : Short V t) :
    ∃ k ∈ U V, k ∉ h ∧ (∀ i ∈ h, ZFSet.pair k i ∈ R V ↔ i ∈ p) ∧
      (∀ i ∈ h, ZFSet.pair i k ∈ R V ↔ i ∈ q) ∧
        (∀ b ∈ l, ZFSet.pair k b ∈ A V ↔ b ∈ t) := by
  let k := code h l p q t
  have hk : k ∈ U V := code_mem V hh hl hp hq ht
  have high (i) (hi : i ∈ h) : i.rank < k.rank := code_high_left p q t l hi
  have hu := heredCardLtIn_isTransitive (θ_mem V) (θ_reg V).1
  have hw := U_pair V ht (U_pair V hh hl)
  refine ⟨k, hk, fun he ↦ (high k he).false, ?_, ?_, ?_⟩
  · intro i hi
    rw [memR, and_iff_right hk, and_iff_right (hu _ hh hi)]
    constructor
    · rintro (⟨a, -, b, -, w, -, he, ha⟩ | hr)
      · obtain ⟨rfl, -⟩ := pair_inj.mp (pair_inj.mp he).1
        exact ha
      · exact ((high i hi).not_ge (rank_rev V hr).le).elim
    · exact fun h' ↦ Or.inl ⟨p, hp, q, hq, _, hw, rfl, h'⟩
  · intro i hi
    rw [memR, and_iff_right (hu _ hh hi), and_iff_right hk]
    constructor
    · rintro (hr | ⟨a, -, b, -, w, -, he, hb, -⟩)
      · exact ((high i hi).not_ge (rank_req V hr).le).elim
      · obtain ⟨-, rfl⟩ := pair_inj.mp (pair_inj.mp he).1
        exact hb
    · exact fun h' ↦ Or.inr ⟨p, hp, q, hq, _, hw, rfl, h', fun h'' ↦ hd i h'' h'⟩
  · intro b hb
    rw [memA, and_iff_right hk, and_iff_right (hu _ hl hb)]
    have hkb : b.rank < k.rank := code_high_right p q t h hb
    have no : ¬ (b ∉ κ V ∧ sends V b k) := fun h ↦ hkb.not_ge (rank_send V h.2).le
    exact (or_iff_left no).trans (send_code V hh hl hp hq ht hs)

private theorem realize_label (hh : h ∈ U V) (hl : l ∈ U V)
    (ht : t ∈ U V) (hs : Short V t) :
    ∃ b ∈ U V, b ∉ l ∧ ∀ i ∈ h, ZFSet.pair i b ∈ A V ↔ i ∈ t := by
  let b := code h l ∅ (κ V) t
  have hb : b ∈ U V := code_mem V hh hl (U_empty V) (U_ord V) ht
  have big : (κ V).rank < b.rank := (rank₂ ∅ (κ V)).trans (rank₁ _ _)
  have aux : b ∉ κ V := fun he ↦ big.not_ge (rank_lt_of_mem he).le
  have hu := heredCardLtIn_isTransitive (θ_mem V) (θ_reg V).1
  refine ⟨b, hb, fun he ↦ (code_high_right ∅ (κ V) t h he).false, ?_⟩
  intro i hi
  have hi' : i.rank < b.rank := code_high_left ∅ (κ V) t l hi
  have no : ¬ sends V i b := fun h ↦ hi'.not_ge (rank_send V h).le
  rw [memA, and_iff_right (hu _ hh hi), and_iff_right hb, or_iff_right no, and_iff_right aux]
  exact send_code V hh hl (U_empty V) (U_ord V) ht hs

/-- The two extension properties and the covering property hold in every
transitive ground model. -/
public theorem exists_memory : Nonempty (Memory V) := by
  refine ⟨⟨U V, U V, R V, A V, U_mem V, U_mem V, R_mem V, A_mem V, U_sub V,
    asymm V, fun _ hk ↦ small V hk, ?_, ?_, ?_⟩⟩
  · intro h l p q t hh hI hc hl hL lc hp hp' hq hq' hd ht ht'
    have H := U_short V hh hI (short_of_countable V hc)
    have L := U_short V hl hL (short_of_countable V lc)
    exact realize_vertex V H L (U_subset V hp H hp') (U_subset V hq H hq') hd
      (U_subset V ht L ht') (short_of_countable V (isCountableIn_of_subset ht hl ht' lc))
  · intro h l t hh hI hc hl hL lc ht ht'
    have H := U_short V hh hI (short_of_countable V hc)
    exact realize_label V H (U_short V hl hL (short_of_countable V lc))
      (U_subset V ht H ht') (short_of_countable V (isCountableIn_of_subset ht hh ht' hc))
  · intro z l hz hI zs hl hL ls
    have Z := U_short V hz hI zs
    have L := U_short V hl hL ls
    obtain ⟨k, hk, fresh, yes, -, acts⟩ := realize_vertex V Z L Z (U_empty V)
      (fun i _ ↦ ZFSet.notMem_empty i) L ls
    exact ⟨k, hk, fresh, fun i hi ↦ (yes i hi).mpr hi, fun b hb ↦ (acts b hb).mpr hb⟩

end Build

/-- Choose a homogeneous memory in the given transitive model. -/
public def Memory.build (V : Set ZFSet.{u}) [TransitiveModel V] : Memory V :=
  Classical.choice (Build.exists_memory V)

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel
