/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Trees
public import TopologyByExample.Forcing.MeasuredQSet.Codes
public import TopologyByExample.Forcing.PointKept.Names
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
public import TopologyByExample.Forcing.Sequence.Subtrees
import Mathlib.Data.Set.Card.Arithmetic
import Mathlib.Data.Set.Finite.Lattice

/-!
# Conditions which decide finitely many names

We consider a condition of the poset of trees with big sets of labels, and finitely many tables of
names of double sequences of codes of narrow lists of strings, each with a threshold. If all values
are decided at some levels of the condition then the condition is a tree which decides, at each
place, the lists of strings given by the names whose threshold is not larger than the place.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.PointKept

open TransitiveModel PartitionForcing PartitionForcing.Different CreatureQSet CreatureQSet.Params
open MeasuredQSet RandomGuess PartitionTight Encodable

/-- A bound for the number of strings which are read, for `c` tables with the exponent `e`. -/
def readWidth (e c j : ℕ) : ℕ := c * ((j + 1) * maxWidth e j)

/-- The bound is narrow. -/
theorem narrow_readWidth (e c : ℕ) : Narrow (readWidth e c) := by
  have h1 : Narrow fun j ↦ j + 1 := (narrow_two_pow 1).mono (.of_forall fun j ↦ by
    rw [pow_one]
    exact (Nat.le_succ (j + 1)).trans Nat.lt_two_pow_self.le)
  have h2 : Narrow fun _ ↦ c := by
    induction c with
    | zero => exact (narrow_two_pow 0).mono (.of_forall fun j ↦ Nat.zero_le _)
    | succ c ih => exact (ih.add (narrow_two_pow 0)).mono (.of_forall fun j ↦
        Nat.add_le_add_left Nat.one_le_two_pow _)
  exact h2.mul (h1.mul (narrow_maxWidth e))

/-- The set of codes of lists of strings. -/
noncomputable def codeSet : ZFSet.{u} := natSet {a | ∃ t : List Str, encode t = a}

/-- The value at `(i, j)` of the function with the table `H` is decided at the level `m` of `S`. -/
def DecidesAt (S H : ZFSet.{u}) (i j m : ℕ) : Prop := ∀ v ∈ S, lh v = m →
  ∃ a ∈ codeSet, ZFSet.pair (subtreeAt S v) (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat j)) a) ∈ H

/-- The codes at the place `j` which are known at the node `v` of `S`. The set `F` consists of pairs
of a threshold and a table. -/
def codesAt (S F : ZFSet.{u}) (j : ℕ) (v : List ℕ) : Set ℕ :=
  {a | node v ∈ S ∧ ∃ L ≤ j, ∃ H, ZFSet.pair (zfNat L) H ∈ F ∧ ∃ i ≤ j,
    ZFSet.pair (subtreeAt S (node v)) (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat j)) (zfNat a)) ∈ H}

variable {M : Set ZFSet.{u}} [TransitiveModel M] {V : Set ZFSet.{u}} [TransitiveModel V]
  {D : Params M} {T Y S S' F H : ZFSet.{u}} {l : ℕ → ℕ} {e i j m : ℕ}

/-- The set `H` is a table of names of a double sequence of codes of lists which are narrow with the
exponent `e`. -/
def IsTable (l : ℕ → ℕ) (e : ℕ) (P : ForcingPoset V) (H : ZFSet.{u}) : Prop :=
  Table P natPairs codeSet (wide codeSet (rate l e)) H

/-- The condition `S` decides all values given by the finitely many tables in `F`. -/
structure Readable (l : ℕ → ℕ) (e : ℕ) (P : ForcingPoset V) (S F : ZFSet.{u}) : Prop where
  cond : S ∈ P.P
  finite : {z | z ∈ F}.Finite
  table : ∀ z ∈ F, ∃ (L : ℕ) (H : ZFSet.{u}), z = ZFSet.pair (zfNat L) H ∧ IsTable l e P H ∧
    ∀ i j, ∃ m, DecidesAt S H i j m

/-- The exponent may be increased. -/
theorem IsTable.mono {P : ForcingPoset V} (h : IsTable l e P H) {e' : ℕ} (he : e ≤ e') :
    IsTable l e' P H := by
  refine ⟨h.sub, h.down, h.unique, fun {p x a} hp ↦ ?_, h.dense⟩
  obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp (h.mem hp).2.1
  obtain ⟨h1, h2, h3, h4⟩ := mem_wide.mp (h.small hp)
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp (natSet_subset _ h3)
  exact mem_wide.mpr ⟨h1, h2, h3, mem_rate.mpr ((mem_rate.mp h4).mono he)⟩

/-- The exponent may be increased. -/
theorem Readable.mono_exp {P : ForcingPoset V} (h : Readable l e P S F) {e' : ℕ} (he : e ≤ e') :
    Readable l e' P S F where
  cond := h.cond
  finite := h.finite
  table := fun z hz ↦ by
    obtain ⟨L, H, h1, h2, h3⟩ := h.table z hz
    exact ⟨L, H, h1, h2.mono he, h3⟩

/-- Cones of longer nodes in smaller trees are smaller. -/
theorem cone_sub_cone {s t : ZFSet.{u}} (hS : D.IsTree S) (h : S' ⊆ S) (ht : t ∈ natSeqs.{u})
    (hs : s ∈ natSeqs.{u}) (hst : s ⊆ t) : subtreeAt S' t ⊆ subtreeAt S s := fun x hx ↦ by
  obtain ⟨hx, hxt⟩ := mem_subtreeAt.mp hx
  refine mem_subtreeAt.mpr ⟨h hx, ?_⟩
  rcases hxt with hxt | hxt
  · exact finSeqs_prefix_linear (hS.seq (h hx)) hs ht hxt hst
  · exact .inr fun _ h ↦ hxt (hst h)

section Poset

variable {hMV : M ⊆ V} {hT : T ∈ V} {hY : Y ∈ V}

/-- The codes of a table are numbers. -/
theorem IsTable.exists_nat {P : ForcingPoset V} {p x a : ZFSet.{u}} (hH : IsTable l e P H)
    (h : ZFSet.pair p (ZFSet.pair x a) ∈ H) : ∃ n : ℕ, a = zfNat n := by
  exact mem_omega_iff.mp (natSet_subset _ (hH.mem h).2.2)

/-- Nodes of cones belong to conditions. -/
theorem cone_mem_conds (hMV : M ⊆ V) (hv : D.Valid V) (hS : S ∈ D.conds V T Y) {v : ZFSet.{u}}
    (h : v ∈ S) :
    subtreeAt S v ∈ D.conds V T Y := by
  obtain ⟨hSV, hSc⟩ := (mem_conds_of_valid hMV hv).mp hS
  exact (mem_conds_of_valid hMV hv).mpr ⟨subtreeAt_mem hSV (trans hSV h), hSc.isCond_cone h⟩

/-- **Values decided at some level are decided at all longer nodes of smaller conditions.** -/
theorem DecidesAt.exists_value (h : DecidesAt S H i j m) (hv : D.Valid V)
    (hH : IsTable l e (D.poset hMV hT hY) H) (hS : S ∈ D.conds V T Y) (hS' : S' ∈ D.conds V T Y)
    (hSS : S' ⊆ S) {v : List ℕ} (hvS : node v ∈ S') (hm : m ≤ v.length) : ∃ a : ℕ,
      ZFSet.pair (subtreeAt S' (node v))
        (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat j)) (zfNat a)) ∈ H ∧
      ZFSet.pair (subtreeAt S (node v))
        (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat j)) (zfNat a)) ∈ H := by
  have hSc := ((mem_conds_of_valid hMV hv).mp hS).2
  have hsub : node.{u} (v.take m) ⊆ node v := node_subset_iff.mpr (List.take_prefix m v)
  have hw : node (v.take m) ∈ S := hSc.down _ (hSS hvS) _ (node_mem _) hsub
  obtain ⟨a, -, ha⟩ := h _ hw (by rw [lh_node, List.length_take_of_le hm])
  obtain ⟨a, rfl⟩ := hH.exists_nat ha
  have key {S₁ : ZFSet.{u}} (h₁ : S₁ ∈ D.conds V T Y) (h₂ : S₁ ⊆ S) (h₃ : node v ∈ S₁) :=
    hH.down ((poset_le hMV hT hY).mpr ⟨cone_mem_conds hMV hv h₁ h₃,
      cone_mem_conds hMV hv hS hw,
      cone_sub_cone hSc.tree h₂ (node_mem v) (node_mem _) hsub⟩) ha
  exact ⟨a, key hS' hSS hvS, key hS (fun _ h ↦ h) (hSS hvS)⟩

/-- Smaller conditions decide the values at the same levels. -/
theorem DecidesAt.mono (h : DecidesAt S H i j m) (hv : D.Valid V)
    (hH : IsTable l e (D.poset hMV hT hY) H) (hS : S ∈ D.conds V T Y) (hS' : S' ∈ D.conds V T Y)
    (hSS : S' ⊆ S) {m' : ℕ} (hm : m ≤ m') : DecidesAt S' H i j m' := fun v hvS hl ↦ by
  have hSc := ((mem_conds_of_valid hMV hv).mp hS').2
  obtain ⟨v, rfl⟩ := exists_node (hSc.tree.seq hvS)
  rw [lh_node] at hl
  obtain ⟨a, ha, -⟩ := h.exists_value hv hH hS hS' hSS hvS (hl ▸ hm)
  exact ⟨_, (hH.mem ha).2.2, ha⟩

/-- No new codes occur from a level on at which all values are decided. -/
theorem settled_of_decidesAt (hv : D.Valid V) (hS : S ∈ D.conds V T Y)
    (h : ∀ L ≤ j, ∀ H, ZFSet.pair (zfNat L) H ∈ F → IsTable l e (D.poset hMV hT hY) H ∧
      ∀ i ≤ j, DecidesAt S H i j m) : Settled (fun t ↦ node t ∈ S) (codesAt S F) j m := by
  rintro v hm d hd a ⟨-, L, hL, H, hH, i, hi, ha⟩
  have hSc := ((mem_conds_of_valid hMV hv).mp hS).2
  have hsub : node.{u} v ⊆ node (app v d) := node_subset_iff.mpr (List.prefix_append _ _)
  have hvS : node v ∈ S := hSc.down _ hd _ (node_mem _) hsub
  obtain ⟨hHt, h1⟩ := h L hL H hH
  obtain ⟨b, hb, -⟩ := (h1 i hi).exists_value hv hHt hS hS (fun _ h ↦ h) hvS hm
  have h2 := hHt.down ((poset_le hMV hT hY).mpr ⟨cone_mem_conds hMV hv hS hd,
    cone_mem_conds hMV hv hS hvS,
    cone_sub_cone hSc.tree (fun _ h ↦ h) (node_mem _) (node_mem _) hsub⟩) hb
  exact ⟨hvS, L, hL, H, hH, i, hi, hHt.unique ha h2 ▸ hb⟩

/-- The codes known at a node do not change for smaller conditions with this node, if all values
are decided. -/
theorem codesAt_eq (hv : D.Valid V) (hS : S ∈ D.conds V T Y) (hS' : S' ∈ D.conds V T Y)
    (hSS : S' ⊆ S) (h : ∀ L ≤ j, ∀ H, ZFSet.pair (zfNat L) H ∈ F →
      IsTable l e (D.poset hMV hT hY) H ∧ ∀ i ≤ j, DecidesAt S H i j m) {v : List ℕ}
    (hm : m ≤ v.length) (hvS : node v ∈ S → node v ∈ S') : codesAt S' F j v = codesAt S F j v := by
  refine Set.ext fun a ↦ ⟨?_, ?_⟩
  · rintro ⟨h0, L, hL, H, hH, i, hi, ha⟩
    obtain ⟨hHt, h1⟩ := h L hL H hH
    obtain ⟨b, hb, hb'⟩ := (h1 i hi).exists_value hv hHt hS hS' hSS h0 hm
    exact ⟨hSS h0, L, hL, H, hH, i, hi, hHt.unique ha hb ▸ hb'⟩
  · rintro ⟨h0, L, hL, H, hH, i, hi, ha⟩
    obtain ⟨hHt, h1⟩ := h L hL H hH
    obtain ⟨b, hb, hb'⟩ := (h1 i hi).exists_value hv hHt hS hS' hSS (hvS h0) hm
    exact ⟨hvS h0, L, hL, H, hH, i, hi, hHt.unique ha hb' ▸ hb⟩

/-- The tables in the finite set. -/
theorem Readable.isTable {P : ForcingPoset V} (h : Readable l e P S F) {L : ℕ}
    (hH : ZFSet.pair (zfNat L) H ∈ F) : IsTable l e P H ∧ ∀ i j, ∃ m, DecidesAt S H i j m := by
  obtain ⟨L', H', he, h⟩ := h.table _ hH
  obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

/-- All values at a place are decided at some level. -/
theorem Readable.exists_level_all (h : Readable l e (D.poset hMV hT hY) S F) (hv : D.Valid V)
    (j : ℕ) : ∃ m₀, ∀ m ≥ m₀, ∀ L H, ZFSet.pair (zfNat L) H ∈ F → ∀ i ≤ j,
      DecidesAt S H i j m := by
  have h1 : ∀ᶠ m : ℕ in Filter.atTop, ∀ z ∈ h.finite.toFinset, ∀ L H, z = ZFSet.pair (zfNat L) H →
      ∀ i ∈ Finset.range (j + 1), DecidesAt S H i j m := by
    refine (Filter.eventually_all_finset _).mpr fun z hz ↦ ?_
    obtain ⟨L, H, rfl, hH, h1⟩ := h.table z (h.finite.mem_toFinset.mp hz)
    have h2 : ∀ᶠ m : ℕ in Filter.atTop, ∀ i ∈ Finset.range (j + 1), DecidesAt S H i j m :=
      (Filter.eventually_all_finset _).mpr fun i _ ↦ by
        obtain ⟨m, hm⟩ := h1 i j
        filter_upwards [Filter.eventually_ge_atTop m] with m' hm'
        exact hm.mono hv hH h.cond h.cond (fun _ h ↦ h) hm'
    refine h2.mono fun m hm L' H' he ↦ ?_
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he
    exact hm
  obtain ⟨m₀, hm₀⟩ := Filter.eventually_atTop.mp h1
  exact ⟨m₀, fun m hm L H hH i hi ↦
    hm₀ m hm _ (h.finite.mem_toFinset.mpr hH) L H rfl i (Finset.mem_range.mpr (by omega))⟩

/-- All values at a place are decided at some level, for the tables with small thresholds. -/
theorem Readable.exists_level (h : Readable l e (D.poset hMV hT hY) S F) (hv : D.Valid V) (j : ℕ) :
    ∃ m₀, ∀ m ≥ m₀, ∀ L ≤ j, ∀ H, ZFSet.pair (zfNat L) H ∈ F →
      IsTable l e (D.poset hMV hT hY) H ∧ ∀ i ≤ j, DecidesAt S H i j m :=
  (h.exists_level_all hv j).imp fun _ hm₀ m hm L _ H hH ↦ ⟨(h.isTable hH).1, hm₀ m hm L H hH⟩

/-- Smaller conditions decide the same tables. -/
theorem Readable.mono (h : Readable l e (D.poset hMV hT hY) S F) (hv : D.Valid V)
    (hS' : S' ∈ D.conds V T Y) (hSS : S' ⊆ S) : Readable l e (D.poset hMV hT hY) S' F where
  cond := hS'
  finite := h.finite
  table := fun z hz ↦ by
    obtain ⟨L, H, rfl, hH, h1⟩ := h.table z hz
    exact ⟨L, H, rfl, hH, fun i j ↦ (h1 i j).imp fun m hm ↦
      hm.mono hv hH h.cond hS' hSS le_rfl⟩

/-- **Conditions which decide finitely many tables are trees which decide narrow sets of
strings.** -/
theorem Readable.decides (h : Readable l e (D.poset hMV hT hY) S F) (hv : D.Valid V)
    (hN : D.N = MeasuredQSet.labels) :
    Decides l (fun t ↦ node t ∈ S) (codesAt S F) (readWidth e h.finite.toFinset.card) := by
  classical
  have hSc := ((mem_conds_of_valid hMV hv).mp h.cond).2
  have hdown (t : List ℕ) (d : ℕ) (hd : node.{u} (app t d) ∈ S) : node t ∈ S :=
    hSc.down _ hd _ (node_mem _) (node_subset_iff.mpr (List.prefix_append _ _))
  have he {L i j a : ℕ} {H p : ZFSet.{u}} (hH : ZFSet.pair (zfNat L) H ∈ F)
      (h1 : ZFSet.pair p (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat j)) (zfNat a)) ∈ H) :
      IsTest l e j a := mem_rate.mp (mem_wide.mp ((h.isTable hH).1.small h1)).2.2.2
  refine ⟨hdown, fun t ht ↦ ?_, fun t d hd ↦ ?_, fun j v a ha ↦ ha.1, ?_, fun j ↦ ?_, ?_,
    fun j v ↦ ?_⟩
  · obtain ⟨d, hd⟩ := hSc.next _ ht
    exact ⟨d, (node_concat t d).symm ▸ hd⟩
  · have h1 := (node_concat t d) ▸ hd
    have := (snoc_mem_full (hSc.sub (hdown t d hd))).mp (hSc.sub h1)
    rwa [hN, lh_node] at this
  · rintro j v d hd a ⟨h0, L, hL, H, hH, i, hi, ha⟩
    have hHt := (h.isTable hH).1
    exact ⟨hd, L, hL, H, hH, i, hi, hHt.down ((poset_le hMV hT hY).mpr
      ⟨cone_mem_conds hMV hv h.cond hd, cone_mem_conds hMV hv h.cond h0,
        cone_sub_cone hSc.tree (fun _ h ↦ h) (node_mem _) (node_mem _)
          (node_subset_iff.mpr (List.prefix_append _ _))⟩) ha⟩
  · obtain ⟨m, hm⟩ := h.exists_level hv j
    exact ⟨m, settled_of_decidesAt hv h.cond (hm m le_rfl)⟩
  · rintro j v σ ⟨a, ⟨-, L, -, H, hH, i, -, ha⟩, t, rfl, hσ⟩
    obtain ⟨t', ht, -, hl, -⟩ := he hH ha
    obtain rfl := encode_injective ht
    exact hl σ hσ
  · let G (z : ZFSet.{u}) (i : ℕ) : Set Str := {σ | ∃ (L a : ℕ) (H : ZFSet.{u}),
      z = ZFSet.pair (zfNat L) H ∧ ZFSet.pair (subtreeAt S (node v))
        (ZFSet.pair (ZFSet.pair (zfNat i) (zfNat j)) (zfNat a)) ∈ H ∧ σ ∈ listSet a}
    have h1 : strs (codesAt S F) j v ⊆ ⋃ z ∈ h.finite.toFinset, ⋃ i ∈ Finset.range (j + 1),
        G z i := by
      rintro σ ⟨a, ⟨-, L, -, H, hH, i, hi, ha⟩, hσ⟩
      simp only [Set.mem_iUnion]
      exact ⟨_, h.finite.mem_toFinset.mpr hH, i, Finset.mem_range.mpr (by omega), L, a, H, rfl, ha,
        hσ⟩
    have h2 (z) (hz : z ∈ h.finite.toFinset) (i : ℕ) : (G z i).encard ≤ maxWidth e j := by
      have hz := h.finite.mem_toFinset.mp hz
      by_cases hne : (G z i).Nonempty
      · obtain ⟨σ, L, a, H, rfl, ha, hσ⟩ := hne
        obtain ⟨t, rfl, -, -, hn⟩ := he hz ha
        have h3 : G (ZFSet.pair (zfNat L) H) i ⊆ (t.toFinset : Set Str) := by
          rintro σ' ⟨L', a', H', he', ha', t', ht', hσ'⟩
          obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp he'
          have := zfNat_injective ((h.isTable hz).1.unique ha' ha)
          obtain rfl := encode_injective (ht'.trans this)
          exact Finset.mem_coe.mpr (List.mem_toFinset.mpr hσ')
        refine (Set.encard_le_encard h3).trans ?_
        rw [Set.encard_coe_eq_coe_finsetCard]
        exact Nat.cast_le.mpr ((List.toFinset_card_le t).trans (le_maxWidth hn))
      · rw [Set.not_nonempty_iff_eq_empty.mp hne, Set.encard_empty]
        exact zero_le
    refine (Set.encard_le_encard h1).trans ((Finset.set_encard_biUnion_le _ _).trans ?_)
    refine (Finset.sum_le_card_nsmul _ _ (((j + 1) * maxWidth e j : ℕ) : ℕ∞) fun z hz ↦
      (Finset.set_encard_biUnion_le _ _).trans ((Finset.sum_le_card_nsmul _ _ _ fun i _ ↦
        h2 z hz i).trans ?_)).trans ?_
    · rw [Finset.card_range, nsmul_eq_mul]
      norm_cast
    · rw [nsmul_eq_mul]
      exact_mod_cast le_rfl

end Poset

end TopologyByExample.Forcing.PointKept
