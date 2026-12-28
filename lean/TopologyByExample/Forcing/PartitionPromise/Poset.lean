/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionPromise.Families
public import TopologyByExample.Forcing.Sequence.Nodes
public import TopologyByExample.Forcing.Sequence.Subtrees
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Forcing with perfect trees and promises

A condition is a pair of a perfect tree `T` and a point-countable family `F` of closed sets which
are nowhere dense in `T`. The family is a promise: the generic point lies in none of its members.
A condition `(T', F')` is stronger than `(T, F)` if `T' ⊆ T` and every perfect subtree of `T'`
which is thin for `F'` is thin for `F`. This order is separative.

Each point-countable family with a thin tree can be promised by a condition, so one forcing deals
with all of these families, however many there are. Two conditions with the same tree are
compatible.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PartitionPromise

open TransitiveModel PartitionForcing

/-- The tree `T'` with the family `F'` is below the tree `T` with the family `F`. -/
def Below (V : Set ZFSet.{u}) (T' F' T F : ZFSet.{u}) : Prop :=
  T' ⊆ T ∧ ∀ S, S ⊆ T' → Thin V F' S → Thin V F S

variable {V : Set ZFSet.{u}} [TransitiveModel V] {F F' F'' S T T' T'' a b c p q r t x : ZFSet.{u}}

/-- The set of conditions. -/
def conds (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.sep (fun c ↦ ∃ T ∈ nodeSets V, ∃ F ∈ families V, c = ZFSet.pair T F ∧ Rows V F ∧ Thin V F T)
    (ZFSet.prod (nodeSets V) (families V))

/-- The order between conditions. -/
def order (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  ZFSet.pairSep (fun c' c ↦ ∃ T' ∈ nodeSets V, ∃ F' ∈ families V, ∃ T ∈ nodeSets V,
    ∃ F ∈ families V, c' = ZFSet.pair T' F' ∧ c = ZFSet.pair T F ∧ Below V T' F' T F)
    (conds V) (conds V)

/-- Thin trees are sets of nodes of the model. -/
theorem Thin.mem_nodeSets (h : Thin V F T) : T ∈ nodeSets V :=
  PartitionPromise.mem_nodeSets.mpr ⟨h.1.1, h.1.2.1⟩

/-- The pairs which are conditions. -/
theorem pair_mem_conds : ZFSet.pair T F ∈ conds V ↔ Rows V F ∧ Thin V F T := by
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, T', _, F', _, he, h⟩ ↦ ?_, fun h ↦ ?_⟩
  · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · have h₁ := h.2.mem_nodeSets
    have h₂ := h.1.mem_families
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨h₁, h₂⟩, T, h₁, F, h₂, rfl, h⟩

/-- Every condition is a pair. -/
theorem exists_of_mem_conds (h : c ∈ conds V) : ∃ T F, c = ZFSet.pair T F := by
  obtain ⟨-, T, -, F, -, he, -⟩ := ZFSet.mem_sep.mp h
  exact ⟨T, F, he⟩

/-- The set of conditions is in the model. -/
theorem conds_mem : conds V ∈ V := by
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  have hr := definable_rows (V := V)
  have ht := definable_thin (V := V)
  exact sep_mem_of_definable (by zfdef [hr, ht]) (prod_mem h₁ h₂)

/-- The pairs in the order relation. -/
theorem pair_mem_order : ZFSet.pair (ZFSet.pair T' F') (ZFSet.pair T F) ∈ order V ↔
    (Rows V F' ∧ Thin V F' T') ∧ (Rows V F ∧ Thin V F T) ∧ Below V T' F' T F := by
  constructor
  · intro h
    obtain ⟨_, h₁, _, h₂, he, T₁, -, F₁, -, T₂, -, F₂, -, he₁, he₂, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    exact ⟨pair_mem_conds.mp h₁, pair_mem_conds.mp h₂, h⟩
  · exact fun ⟨h₁, h₂, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, pair_mem_conds.mpr h₁, _,
      pair_mem_conds.mpr h₂, rfl, T', h₁.2.mem_nodeSets, F', h₁.1.mem_families, T,
        h₂.2.mem_nodeSets, F, h₂.1.mem_families, rfl, rfl, h⟩

/-- The order is in the model. -/
theorem order_mem : order V ∈ V := by
  have h₁ := nodeSets_mem (V := V)
  have h₂ := families_mem (V := V)
  have ht := definable_thin (V := V)
  refine pairSep_mem ?_ conds_mem conds_mem
  have h : Definable2 V fun c' c ↦ ∃ T' ∈ nodeSets V, ∃ F' ∈ families V, ∃ T ∈ nodeSets V,
      ∃ F ∈ families V, c' = ZFSet.pair T' F' ∧ c = ZFSet.pair T F ∧ T' ⊆ T ∧
        ∀ S ∈ nodeSets V, S ⊆ T' → Thin V F' S → Thin V F S := by
    zfdef [ht]
  refine h.of_iff fun ρ _ ↦ ?_
  simp only [Below]
  refine exists_congr fun T' ↦ and_congr_right fun _ ↦ exists_congr fun F' ↦ and_congr_right
    fun _ ↦ exists_congr fun T ↦ and_congr_right fun _ ↦ exists_congr fun F ↦ and_congr_right
      fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
        ⟨fun h S hS ht ↦ h S ht.mem_nodeSets hS ht, fun h S _ ↦ h S⟩

omit [TransitiveModel V] in
/-- Every tree is below the full tree with the empty family. -/
theorem below_top (h : Thin V F T) : Below V T F rndBinSeqs.{u} ∅ :=
  ⟨h.1.2.1, fun _ _ hS ↦ ⟨hS.1, fun a ha ↦ (ZFSet.notMem_empty a ha).elim⟩⟩

/-- The full tree with the empty family is a condition. -/
theorem top_mem_conds : ZFSet.pair rndBinSeqs.{u} ∅ ∈ conds V :=
  pair_mem_conds.mpr ⟨rows_empty, rndBinSeqs_isSacksTree, fun a ha ↦ (ZFSet.notMem_empty a ha).elim⟩

/-- **The forcing with perfect trees and promises.** -/
def promisePoset (V : Set ZFSet.{u}) [TransitiveModel V] : ForcingPoset V where
  P := conds V
  le := order V
  one := ZFSet.pair rndBinSeqs.{u} ∅
  P_mem := conds_mem
  le_mem := order_mem
  one_mem := trans conds_mem top_mem_conds
  one_mem_P := top_mem_conds
  le_subset := fun z hz ↦ by
    obtain ⟨_, h₁, _, h₂, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨h₁, h₂⟩
  le_refl := fun c hc ↦ by
    obtain ⟨T, F, rfl⟩ := exists_of_mem_conds hc
    have h := pair_mem_conds.mp hc
    exact pair_mem_order.mpr ⟨h, h, fun _ h ↦ h, fun _ _ h ↦ h⟩
  le_trans := fun p q r h h' ↦ by
    obtain ⟨_, hp, _, hq, he, -⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨_, -, _, hr, he, -⟩ := ZFSet.mem_pairSep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨T₁, F₁, rfl⟩ := exists_of_mem_conds hp
    obtain ⟨T₂, F₂, rfl⟩ := exists_of_mem_conds hq
    obtain ⟨T₃, F₃, rfl⟩ := exists_of_mem_conds hr
    obtain ⟨h₁, -, hs, h⟩ := pair_mem_order.mp h
    obtain ⟨-, h₃, hs', h'⟩ := pair_mem_order.mp h'
    exact pair_mem_order.mpr ⟨h₁, h₃, fun _ h ↦ hs' (hs h), fun S hS ht ↦
      h' S (fun _ h ↦ hs (hS h)) (h S hS ht)⟩
  le_one := fun c hc ↦ by
    obtain ⟨T, F, rfl⟩ := exists_of_mem_conds hc
    have h := pair_mem_conds.mp hc
    exact pair_mem_order.mpr ⟨h, pair_mem_conds.mp top_mem_conds, below_top h.2⟩

/-- The order of the forcing. -/
theorem le_iff : (promisePoset V).Le (ZFSet.pair T' F') (ZFSet.pair T F) ↔
    (Rows V F' ∧ Thin V F' T') ∧ (Rows V F ∧ Thin V F T) ∧ Below V T' F' T F := pair_mem_order

/-- The conditions of the forcing. -/
theorem mem_iff : ZFSet.pair T F ∈ (promisePoset V).P ↔ Rows V F ∧ Thin V F T := pair_mem_conds

/-- Every condition of the forcing is a pair. -/
theorem exists_pair (h : c ∈ (promisePoset V).P) : ∃ T F, c = ZFSet.pair T F :=
  exists_of_mem_conds h

/-- A smaller tree with a larger family gives a stronger condition. -/
theorem le_of_subset (h : ZFSet.pair T F ∈ (promisePoset V).P) (hr : Rows V F')
    (ht : Thin V F' T') (hT : T' ⊆ T) (hF : F ⊆ F') :
    (promisePoset V).Le (ZFSet.pair T' F') (ZFSet.pair T F) :=
  le_iff.mpr ⟨⟨hr, ht⟩, mem_iff.mp h, hT, fun _ _ hS ↦ ⟨hS.1, fun a ha ↦ hS.2 a (hF ha)⟩⟩

/-- The cone of a condition at a node is a stronger condition. -/
theorem cone_le (h : ZFSet.pair T F ∈ (promisePoset V).P) (ht : t ∈ T) :
    (promisePoset V).Le (ZFSet.pair (subtreeAt T t) F) (ZFSet.pair T F) :=
  le_of_subset h (mem_iff.mp h).1 ((mem_iff.mp h).2.subtree ht) ZFSet.sep_subset fun _ h ↦ h

/-- A condition is compatible with every condition whose tree contains its tree and whose family is
nowhere dense in it. -/
theorem compat_of_thin (h : ZFSet.pair S F' ∈ (promisePoset V).P)
    (h' : ZFSet.pair T F ∈ (promisePoset V).P) (hS : S ⊆ T) (ht : Thin V F S) :
    ∃ r ∈ (promisePoset V).P, (promisePoset V).Le r (ZFSet.pair S F') ∧
      (promisePoset V).Le r (ZFSet.pair T F) := by
  have hr := (mem_iff.mp h).1.union (mem_iff.mp h').1
  have hu := (mem_iff.mp h).2.union ht
  exact ⟨_, mem_iff.mpr ⟨hr, hu⟩,
    le_of_subset h hr hu (fun _ h ↦ h) fun _ h ↦ ZFSet.mem_union.mpr (.inl h),
    le_of_subset h' hr hu hS fun _ h ↦ ZFSet.mem_union.mpr (.inr h)⟩

omit [TransitiveModel V] in
/-- A perfect tree inside a cone contains the node of the cone. -/
theorem node_mem_of_subtree (hS : IsSacksTree V S) (ht : t ∈ rndBinSeqs.{u})
    (h : ∀ v ∈ S, v ⊆ t ∨ t ⊆ v) : t ∈ S ∧ ∀ v ∈ S, ∃ w ∈ S, v ⊆ w ∧ t ⊆ w := by
  obtain ⟨n, hn, -⟩ := exists_isFunc_of_mem_rndBinSeqs ht
  have key (v) (hv : v ∈ S) : ∃ w ∈ S, v ⊆ w ∧ t ⊆ w := by
    obtain ⟨w, hw, hvw, hd⟩ := exists_long hS hv n
    exact ⟨w, hw, hvw, subset_of_comparable ht (hS.2.1 hw) (h w hw).symm (hn ▸ hd)⟩
  obtain ⟨w, hw, -, htw⟩ := key _ hS.2.2.1
  exact ⟨hS.prefix_mem hw (node_fin ht) htw, key⟩

/-- **The order is separative.** If every extension of `p` has an extension below `q`, then `p` is
below `q`. -/
theorem le_of_dense (hp : p ∈ (promisePoset V).P) (hq : q ∈ (promisePoset V).P)
    (h : ∀ r, (promisePoset V).Le r p → ∃ s, (promisePoset V).Le s r ∧ (promisePoset V).Le s q) :
    (promisePoset V).Le p q := by
  obtain ⟨T, F, rfl⟩ := exists_pair hp
  obtain ⟨T', F', rfl⟩ := exists_pair hq
  have hp' := mem_iff.mp hp
  have key (S) (hS : S ⊆ T) (ht : Thin V F S) (t) (htS : t ∈ S) : ∃ W, Thin V F' W ∧ W ⊆ S ∧
      W ⊆ T' ∧ t ∈ W := by
    have hc := le_of_subset hp hp'.1 (ht.subtree htS) (fun _ h ↦ hS (ZFSet.mem_sep.mp h).1)
      fun _ h ↦ h
    obtain ⟨s, hsr, hsq⟩ := h _ hc
    obtain ⟨W, E, rfl⟩ := exists_pair hsr.mem_left
    obtain ⟨⟨-, hW⟩, -, hs, -⟩ := le_iff.mp hsr
    obtain ⟨-, -, hs', hb⟩ := le_iff.mp hsq
    exact ⟨W, hb W (fun _ h ↦ h) hW, fun _ h ↦ (ZFSet.mem_sep.mp (hs h)).1, hs',
      (node_mem_of_subtree hW.1 (ht.1.2.1 htS) fun v hv ↦ (ZFSet.mem_sep.mp (hs hv)).2).1⟩
  refine le_iff.mpr ⟨hp', mem_iff.mp hq, fun t ht ↦ ?_, fun S hS ht ↦ ⟨ht.1, fun a ha t htS ↦ ?_⟩⟩
  · obtain ⟨W, -, -, hs, htW⟩ := key T (fun _ h ↦ h) hp'.2 t ht
    exact hs htW
  · obtain ⟨W, hW, hWS, -, htW⟩ := key S hS ht t htS
    obtain ⟨s, hs, hts, hn⟩ := hW.2 a ha t htW
    exact ⟨s, hWS hs, hts, hn⟩

end TopologyByExample.Forcing.PartitionPromise
