/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Order.Filter.AtTopBot.Basic
public import TopologyByExample.Forcing.PartitionForcing.Slalom
public import TopologyByExample.Forcing.ProperPreservation.Localize
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.PartitionForcing.Width
import Mathlib.Order.Filter.Finite
import Mathlib.Data.Set.Card.Arithmetic

/-!
# Families of functions which avoid small slaloms

A family of functions indexed by `ω₁` avoids the slaloms of width `s` if each such slalom captures
only countably many of its members infinitely often. For such a family and a sequence of smaller
slaloms which are all avoided by the members from an index `d` on, there is a single function `g`
such that each member from `d` on avoids almost all slaloms of the sequence uniformly: the slalom
with the number `m` is avoided at all places from `g m` on.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CreatureQSet

open TransitiveModel PartitionForcing ProperPreservation

/-- The function with index `l` in the family `x` avoids the relation `S` at the place `j`. -/
def Misses (x l S j : ZFSet.{u}) : Prop :=
  ∀ a, ZFSet.pair l (ZFSet.pair j a) ∈ x → ZFSet.pair j a ∉ S

/-- Each slalom of width `s` is avoided at almost all places by all but countably many members of
the family `x`. -/
def Avoiding (V : Set ZFSet.{u}) [TransitiveModel V] (s : ℕ → ℕ) (x : ZFSet.{u}) : Prop :=
  ∀ S, Slim V ZFSet.omega s S → ∃ ξ ∈ aleph1In V, ∀ l ∈ aleph1In V, ξ ⊆ l →
    ∀ᶠ j : ℕ in Filter.atTop, Misses x l S (zfNat j)

/-- The relation with the number `m` in a sequence of relations. -/
noncomputable def part (S m : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ZFSet.pair m z ∈ S) (ZFSet.prod ZFSet.omega ZFSet.omega)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {x S d l m z : ZFSet.{u}}
  {s s' : ℕ → ℕ}

/-- Membership in a relation of a sequence. -/
theorem mem_part : z ∈ part S m ↔ z ∈ ZFSet.prod ZFSet.omega ZFSet.omega ∧ ZFSet.pair m z ∈ S :=
  ZFSet.mem_sep

/-- The relations in a sequence belong to the model. -/
theorem part_mem (hS : S ∈ V) (hm : m ∈ V) : part S m ∈ V :=
  sep_mem_of_definable (by zfdef) (prod_mem omega_mem omega_mem)

omit [TransitiveModel V] in
/-- The family avoids subsets of avoided relations. -/
theorem Misses.mono {S' j : ZFSet.{u}} (h : Misses x l S j) (hS : S' ⊆ S) : Misses x l S' j :=
  fun a ha h' ↦ h a ha (hS h')

/-- Avoiding is inherited by smaller widths. -/
theorem Avoiding.mono (h : Avoiding V s x) (hs : ∀ n, s' n ≤ s n) : Avoiding V s' x :=
  fun S hS ↦ h S (hS.mono hs)

/-- Relations which are small at almost all places are avoided. -/
theorem Avoiding.of_eventually (h : Avoiding V s x) (hS : S ∈ V)
    (hSs : S ⊆ ZFSet.prod ZFSet.omega ZFSet.omega)
    (hb : ∀ᶠ j : ℕ in Filter.atTop, (slice S j).encard ≤ s j) :
    ∃ ξ ∈ aleph1In V, ∀ l ∈ aleph1In V, ξ ⊆ l →
      ∀ᶠ j : ℕ in Filter.atTop, Misses x l S (zfNat j) := by
  obtain ⟨k, hk⟩ := Filter.eventually_atTop.mp hb
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hkV : zfNat.{u} k ∈ V := trans hω (zfNat_mem_omega k)
  have hm {j : ℕ} {a : ZFSet.{u}} : ZFSet.pair (zfNat j) a ∈
      ZFSet.pairSep (fun j a ↦ zfNat k ⊆ j ∧ ZFSet.pair j a ∈ S) ZFSet.omega ZFSet.omega ↔
        k ≤ j ∧ ZFSet.pair (zfNat j) a ∈ S := by
    refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨hj, ha⟩ ↦ ⟨_, zfNat_mem_omega j, a,
      (ZFSet.pair_mem_prod.mp (hSs ha)).2, rfl, zfNat_subset_iff.mpr hj, ha⟩⟩
    rintro ⟨_, -, _, -, he, hj, ha⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨zfNat_subset_iff.mp hj, ha⟩
  obtain ⟨ξ, hξ, hx⟩ := h _ ⟨pairSep_mem (P := fun j a ↦ zfNat k ⊆ j ∧ ZFSet.pair j a ∈ S)
    (by zfdef) hω hω, fun z hz ↦ by
      obtain ⟨j, hj, a, ha, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨hj, ha⟩, fun j ↦ by
      by_cases hj : k ≤ j
      · exact (Set.encard_le_encard fun a ha ↦ (hm.mp ha).2).trans (hk j hj)
      · rw [Set.encard_eq_zero.mpr (Set.eq_empty_of_forall_notMem fun a ha ↦ hj (hm.mp ha).1)]
        exact zero_le⟩
  refine ⟨ξ, hξ, fun l hl hξl ↦ ?_⟩
  filter_upwards [hx l hl hξl, Filter.eventually_ge_atTop k] with j hj hkj a ha haS
  exact hj a ha (hm.mpr ⟨hkj, haS⟩)

/-- The union, at the place `j`, of the first `j + 1` slaloms of a sequence. -/
private theorem exists_diagonal (hS : S ∈ V) (hs : ∀ j, (j + 1) * s' j ≤ s j)
    (hSs : ∀ m : ℕ, Slim V ZFSet.omega s' (part S (zfNat m))) :
    ∃ U, Slim V ZFSet.omega s U ∧ ∀ m j : ℕ, m ≤ j → ∀ a, ZFSet.pair (zfNat j) a ∈
      part S (zfNat m) → ZFSet.pair (zfNat j) a ∈ U := by
  let U := ZFSet.pairSep (fun j a ↦ ∃ m ∈ ZFSet.omega.{u}, m ⊆ j ∧
    ZFSet.pair m (ZFSet.pair j a) ∈ S) ZFSet.omega ZFSet.omega
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hi {j a} : ZFSet.pair j a ∈ U ↔ j ∈ ZFSet.omega ∧ a ∈ ZFSet.omega ∧
      ∃ m ∈ ZFSet.omega.{u}, m ⊆ j ∧ ZFSet.pair m (ZFSet.pair j a) ∈ S := by
    constructor
    · intro h
      obtain ⟨_, hj, _, ha, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hj, ha, h⟩
    · exact fun ⟨hj, ha, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hj, _, ha, rfl, h⟩
  refine ⟨U, ⟨pairSep_mem (by zfdef) hω hω, fun z hz ↦ ?_, fun j ↦ ?_⟩, fun m j hmj a h ↦ ?_⟩
  · obtain ⟨n, hn, y, hy, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy⟩
  · have hsub : slice U j ⊆ ⋃ m ∈ Finset.range (j + 1), slice (part S (zfNat m)) j := by
      intro a ha
      obtain ⟨hj, ha, m, hm, hmj, h⟩ := hi.mp ha
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
      exact Set.mem_biUnion (Finset.mem_coe.mpr (Finset.mem_range.mpr
        (Nat.lt_succ_of_le (zfNat_subset_iff.mp hmj))))
        (mem_part.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, ha⟩, h⟩)
    refine (Set.encard_le_encard hsub).trans ((Finset.set_encard_biUnion_le _ _).trans
      ((Finset.sum_le_sum fun m _ ↦ (hSs m).bound j).trans ?_))
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul]
    exact_mod_cast hs j
  · obtain ⟨hja, h⟩ := mem_part.mp h
    have := ZFSet.pair_mem_prod.mp hja
    exact hi.mpr ⟨this.1, this.2, _, zfNat_mem_omega m, zfNat_subset_iff.mpr hmj, h⟩

/-- **Uniform domination.** If each slalom of a sequence is avoided by all members of the family
with index at least `d`, then a single function bounds the exceptions, for almost all slaloms of
the sequence. -/
theorem Avoiding.exists_uniform (h : Avoiding V s x) (hx : x ∈ V) (hS : S ∈ V)
    (hs : ∀ j, (j + 1) * s' j ≤ s j) (hSs : ∀ m : ℕ, Slim V ZFSet.omega s' (part S (zfNat m)))
    (hd : ∀ m : ℕ, ∀ l ∈ aleph1In V, d ⊆ l →
      ∀ᶠ j : ℕ in Filter.atTop, Misses x l (part S (zfNat m)) (zfNat j)) (hdV : d ∈ V) :
    ∃ g ∈ V, ZFSet.IsFunc ZFSet.omega ZFSet.omega g ∧ ∀ l ∈ aleph1In V, d ⊆ l →
      ∀ᶠ m : ℕ in Filter.atTop, ∀ b, ZFSet.pair (zfNat m) (zfNat b) ∈ g → ∀ j, b ≤ j →
        Misses x l (part S (zfNat m)) (zfNat j) := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  obtain ⟨U, hU, hUS⟩ := exists_diagonal hS hs hSs
  obtain ⟨ξ, hξ, hUξ⟩ := h U hU
  have h1 := aleph1In_mem (M := V)
  have hξV : ξ ∈ V := trans h1 hξ
  have ho := isOrdinal_aleph1In (M := V)
  obtain ⟨e, he, hef, hinj⟩ := isCountableIn_of_mem_aleph1In hξ
  have hen {l} (hl : l ∈ ξ) : ∃ i : ℕ, ZFSet.pair l (zfNat i) ∈ e := by
    obtain ⟨i, hi, -⟩ := hef.2 l hl
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hef.1 hi)).2
    exact ⟨i, hi⟩
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable (P := fun m b ↦ m ⊆ b ∧ ∀ l ∈ ξ, d ⊆ l →
    ∀ i ∈ ZFSet.omega.{u}, i ⊆ m → ZFSet.pair l i ∈ e → ∀ j ∈ ZFSet.omega.{u}, b ⊆ j →
      ∀ a ∈ ZFSet.omega.{u}, ZFSet.pair l (ZFSet.pair j a) ∈ x →
        ZFSet.pair m (ZFSet.pair j a) ∉ S) hω hω (by zfdef) fun m hm ↦ by
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
    have key : ∀ᶠ b : ℕ in Filter.atTop, ∀ i ∈ Finset.range (m + 1), ∀ l ∈ ξ, d ⊆ l →
        ZFSet.pair l (zfNat i) ∈ e → ∀ j, b ≤ j → Misses x l (part S (zfNat m)) (zfNat j) := by
      refine (Filter.eventually_all_finset _).mpr fun i _ ↦ ?_
      by_cases hex : ∃ l ∈ ξ, d ⊆ l ∧ ZFSet.pair l (zfNat i) ∈ e
      · obtain ⟨l, hl, hdl, hli⟩ := hex
        obtain ⟨b, hb⟩ := Filter.eventually_atTop.mp
          (hd m l (ho.isTransitive _ hξ hl) hdl)
        filter_upwards [Filter.eventually_ge_atTop b] with b' hb' l' hl' _ h' j hj
        obtain rfl := hinj l hl l' hl' _ (zfNat_mem_omega i) hli h'
        exact hb j (hb'.trans hj)
      · exact .of_forall fun b l hl hdl hli ↦ (hex ⟨l, hl, hdl, hli⟩).elim
    obtain ⟨b, hb, hmb⟩ := (key.and (Filter.eventually_ge_atTop m)).exists
    refine ⟨_, zfNat_mem_omega b, zfNat_subset_iff.mpr hmb, fun l hl hdl i hi him hli j hj hbj a ha
      hax haS ↦ ?_⟩
    obtain ⟨i, rfl⟩ := mem_omega_iff.mp hi
    obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
    exact hb i (Finset.mem_range.mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp him))) l hl hdl hli j
      (zfNat_subset_iff.mp hbj) a hax (mem_part.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hj, ha⟩, haS⟩)
  have happ {m b : ℕ} (hb : ZFSet.pair (zfNat m) (zfNat b) ∈ g) :
      apply g (zfNat m) = zfNat b := apply_eq_of_mem (isFunction_of_isFunc hgf) hb
  refine ⟨g, hg, hgf, fun l hl hdl ↦ ?_⟩
  rcases (ho.mem hl).mem_trichotomous (ho.mem hξ) with hlξ | hlξ
  · obtain ⟨i, hi⟩ := hen hlξ
    filter_upwards [Filter.eventually_ge_atTop i] with m hm b hb j hj a ha haS
    have := (hgs _ (zfNat_mem_omega m)).2 l hlξ hdl _ (zfNat_mem_omega i)
      (zfNat_subset_iff.mpr hm) hi _ (zfNat_mem_omega j)
      (happ hb ▸ zfNat_subset_iff.mpr hj) a
    obtain ⟨hja, haS⟩ := mem_part.mp haS
    exact this (ZFSet.pair_mem_prod.mp hja).2 ha haS
  · have hξl : ξ ⊆ l := by
      rcases hlξ with rfl | hlξ
      · exact fun _ h ↦ h
      · exact (ho.mem hl).isTransitive _ hlξ
    obtain ⟨r, hr⟩ := Filter.eventually_atTop.mp (hUξ l hl hξl)
    filter_upwards [Filter.eventually_ge_atTop r] with m hm b hb j hj a ha haS
    have hmb : m ≤ b := zfNat_subset_iff.mp (happ hb ▸ (hgs _ (zfNat_mem_omega m)).1)
    exact hr j (by omega) a ha (hUS m j (by omega) a haS)

end TopologyByExample.Forcing.CreatureQSet
