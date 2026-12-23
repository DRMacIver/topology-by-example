/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PartitionForcing.Different.Bounding
public import TopologyByExample.Forcing.CompactLSpaces.Tuples
import TopologyByExample.Forcing.OstaszewskiFull.Steps
import TopologyByExample.Forcing.OstaszewskiTrees.Tasks

/-!
# Compact L-spaces in bounding extensions

Let `S` be a set of nodes in a transitive model `V` which satisfies the conditions of a compact
L-space, such that each active node has a twin which differs from it only at the last ordinal, and
such that the systems of finite sequences of nodes are tight. Let `W` be an extension of `V` with
the same `ω₁` in which each function from the natural numbers to a set of `V` is contained in a
sequence of finite sets of `V`. If the system of sequences of nodes is still tight in `W`, then `S`
satisfies the conditions of a compact L-space in `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel Runs SubOstaszewski Approximation
open TopologyByExample.Forcing.PartitionForcing.Different

local notation "Seqs" => finSeqs ZFSet.omega

/-- The nodes in `S` have all properties which are carried through the iterations. -/
structure IsGroundNodes (V : Set ZFSet.{u}) [TransitiveModel V] (S : ZFSet.{u}) : Prop where
  mem : S ∈ V
  nodes : IsLSpaceNodes V (aleph1In V) ZFSet.omega S
  /-- Each active node has a twin which is not active. -/
  twin : ∀ d ∈ aleph1In V, ∀ n ∈ ZFSet.omega, Tr S d n d → ∃ k ∈ ZFSet.omega.{u}, ¬ Tr S d k d ∧
    ∀ x ∈ d, Same S d n d k x
  tight : ∀ b ∈ aleph1In V,
    IsTight V Seqs (objects V S b) (lefts V S b) (rights V S b)

variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {S c : ZFSet.{u}}

/-- The finite parts of `ω₁` in a model. -/
theorem finPart_iff (hc : c ∈ V) : FinPart V (aleph1In V) ZFSet.omega c ↔ c ∈ finSets V := by
  rw [mem_finSets]
  refine and_congr_right fun _ ↦ ⟨fun ⟨n, hn, hi⟩ ↦ ?_, fun hf ↦
    ⟨_, zfNat_mem_omega hf.toFinset.card, ?_⟩⟩
  · obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact Set.finite_of_encard_le_coe
      ((PartitionForcing.size_le_of_injection hi).trans_eq (PartitionForcing.size_zfNat n))
  · rw [PartitionForcing.hasInjectionIn_iff_size hc (trans omega_mem (zfNat_mem_omega _))
      (PartitionForcing.size_zfNat _ ▸ ENat.natCast_ne_top _), PartitionForcing.size_zfNat,
      PartitionForcing.size, hf.encard_eq_coe_toFinset_card]

/-- The condition on approximations by finitely many active nodes in bounding extensions. -/
private theorem reading (hVW : V ⊆ W) (h1 : aleph1In W = aleph1In V) (hb : Bounding V W)
    (h : IsLSpaceNodes V (aleph1In V) ZFSet.omega S) {e U : ZFSet.{u}} (he : e ∈ aleph1In V)
    (hU : U ∈ W) (hUf : ∀ k ∈ ZFSet.omega, ∃ c ∈ W, FinPart W (aleph1In V) ZFSet.omega c ∧
      ∀ x ∈ aleph1In V, ZFSet.pair k x ∈ U → x ∈ c) :
    ∃ b ∈ aleph1In V, ∀ d ∈ aleph1In V, b ∈ d → e ∈ d → ∀ a ∈ finSets V,
      ∃ N ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, Tr S d n d → ∃ j ∈ N, ∃ k ∈ N, Tr S d j d ∧
        (∀ x ∈ aleph1In V, x ∈ e ∨ x = e → Same S d j e k x) ∧
          (∀ x ∈ a, x ∈ d → Same S d n d j x) ∧
            ∀ x ∈ aleph1In V, ZFSet.pair k x ∈ U → x ∈ e ∨ x = e → Same S d n d j x := by
  have hW := aleph1In_mem (M := V)
  obtain ⟨T, hT, hUT⟩ := hb.cover hVW hW (U := U ∩ ZFSet.prod ZFSet.omega (aleph1In V))
    ⟨inter_mem hU (prod_mem omega_mem (hVW hW)), fun z hz ↦ (ZFSet.mem_inter.mp hz).2, fun n ↦ by
      obtain ⟨c, hc, hcf, hUc⟩ := hUf _ (zfNat_mem_omega n)
      refine (mem_finSets.mp ((finPart_iff hc).mp (h1.symm ▸ hcf))).2.subset fun x hx ↦ ?_
      obtain ⟨hx, hx'⟩ := ZFSet.mem_inter.mp hx
      exact hUc x (ZFSet.pair_mem_prod.mp hx').2 hx⟩
  obtain ⟨b, hb, h⟩ := h.reading e he T hT.mem fun k hk ↦ by
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hk
    obtain ⟨c, hc, hcT⟩ := PartitionForcing.finite_mem (V := V) (hT.fin k) fun x hx ↦
      trans hW (ZFSet.pair_mem_prod.mp (hT.sub hx)).2
    exact ⟨c, hc, (finPart_iff hc).mpr (mem_finSets.mpr ⟨fun x hx ↦
      (ZFSet.pair_mem_prod.mp (hT.sub ((hcT x).mp hx))).2, (hT.fin k).subset fun x hx ↦
        (hcT x).mp hx⟩), fun x _ hx ↦ (hcT x).mpr hx⟩
  refine ⟨b, hb, fun d hd hbd hed a ha ↦ ?_⟩
  have haV := trans finSets_mem ha
  obtain ⟨N, hN, h⟩ := h d hd hbd hed a haV ((finPart_iff haV).mpr ha)
  refine ⟨N, hN, fun n hn hnd ↦ ?_⟩
  obtain ⟨j, hj, k, hk, h₁, h₂, h₃, h₄⟩ := h n hn hnd
  exact ⟨j, hj, k, hk, h₁, h₂, h₃, fun x hx hxU ↦ h₄ x hx (hUT (ZFSet.mem_inter.mpr
    ⟨hxU, ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive.mem_trans hk hN, hx⟩⟩))⟩

/-- A sequence with one entry. -/
private theorem single_mem {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega) :
    ({ZFSet.pair ∅ n} : ZFSet.{u}) ∈ Seqs := by
  refine mem_finSeqs.mpr ⟨insert ∅ ∅, ZFSet.omega_succ ZFSet.omega_zero, fun z hz ↦ ?_,
    fun i hi ↦ ⟨n, ?_, fun y hy ↦ ?_⟩⟩
  · rw [ZFSet.mem_singleton.mp hz]
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_insert _ _, hn⟩
  · rw [(ZFSet.mem_insert_iff.mp hi).resolve_right (ZFSet.notMem_empty i)]
    exact ZFSet.mem_singleton.mpr rfl
  · exact (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hy)).2

private theorem mem_single {i k n : ZFSet.{u}} :
    ZFSet.pair i k ∈ ({ZFSet.pair ∅ n} : ZFSet.{u}) ↔ i = ∅ ∧ k = n :=
  ZFSet.mem_singleton.trans ZFSet.pair_inj

/-- **Pairs in uncountable families.** If the system of sequences of nodes is tight, then an
uncountable family of active nodes with finite sets has the two members required in a compact
L-space. -/
private theorem linked (hVW : V ⊆ W) (h1 : aleph1In W = aleph1In V) (h : IsGroundNodes V S)
    (ht : IsTight W Seqs (objects V S ∅) (lefts V S ∅) (rights V S ∅)) {E i : ZFSet.{u}}
    (hE : E ∈ W) (hEa : ∀ d ∈ aleph1In V, ∀ n ∈ ZFSet.omega, ∀ a ∈ finSets V, Tr E d n a →
      Tr S d n d)
    (hEu : ∀ b ∈ aleph1In V, ∃ d ∈ aleph1In V, ∃ n ∈ ZFSet.omega, ∃ a ∈ finSets V, b ∈ d ∧
      Tr E d n a) :
    ∃ d ∈ aleph1In V, ∃ n ∈ ZFSet.omega, ∃ a ∈ finSets V, ∃ d' ∈ aleph1In V,
      ∃ n' ∈ ZFSet.omega, ∃ a' ∈ finSets V, Tr E d n a ∧ Tr E d' n' a' ∧ d ∈ d' ∧
        (Tr S d' n' d ↔ i = ∅) ∧ ∀ x ∈ a, x ∈ d → Same S d' n' d n x := by
  have hW := hVW (aleph1In_mem (M := V))
  have ho := isOrdinal_aleph1In (M := V)
  have hO := objects_mem h.mem (empty_mem V)
  have hSd := definable_tr (hVW h.mem)
  have hEd := definable_tr hE
  have hF := hVW (finSets_mem (N := V))
  have hω := omega_mem (M := W)
  have hs : (Seqs : ZFSet.{u}) ∈ W := finSeqs_mem_of_mem hω
  have h0 := empty_mem W
  -- the node `m` agrees with the node `n` below `d` and has the prescribed value at `d`
  let Q (d n a m : ZFSet.{u}) : Prop := Tr E d n a ∧ (∀ x ∈ d, Same S d n d m x) ∧
    (Tr S d m d ↔ i = ∅)
  let E' := ZFSet.sep (fun o ↦ ∃ d ∈ aleph1In V, ∃ n ∈ ZFSet.omega.{u}, ∃ a ∈ finSets V,
    ∃ m ∈ ZFSet.omega.{u}, Q d n a m ∧ ∃ f ∈ Seqs, ∃ c ∈ finSets V,
      o = ZFSet.pair d (ZFSet.pair f c) ∧ ZFSet.pair ∅ m ∈ f ∧ d ∈ c ∧ ∀ x ∈ a, x ∈ d → x ∈ c)
    (objects V S ∅)
  have hE' : E' ∈ W := sep_mem_of_definable (by unfold Q Same; zfdef [hSd, hEd]) (hVW hO)
  obtain ⟨β, hβ, hg⟩ := ht E' hE' ZFSet.sep_subset
  rw [h1] at hβ
  obtain ⟨d, hd, n, hn, a, ha, hβd, hEd⟩ := hEu β hβ
  have hdV := trans (aleph1In_mem (M := V)) hd
  have hdn := hEa d hd n hn a ha hEd
  obtain ⟨m, hm, hQ⟩ : ∃ m ∈ ZFSet.omega.{u}, Q d n a m := by
    by_cases h0 : i = ∅
    · exact ⟨n, hn, hEd, fun _ _ ↦ Iff.rfl, iff_of_true hdn h0⟩
    · obtain ⟨k, hk, hkd, hnk⟩ := h.twin d hd n hn hdn
      exact ⟨k, hk, hEd, hnk, iff_of_false hkd h0⟩
  obtain ⟨k, hk, hmk⟩ := h.nodes.coherent d hd β hβd m hm
  have ha' := mem_finSets.mp ha
  -- the object of this member of the family
  have hcV : insert d (a ∩ d) ∈ V := insert_mem hdV (inter_mem (trans finSets_mem ha) hdV)
  have hcF : insert d (a ∩ d) ∈ finSets V := mem_finSets.mpr ⟨fun x hx ↦ by
      rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
      exacts [hd, ha'.1 (ZFSet.mem_inter.mp hx).1],
    (ha'.2.insert d).subset fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).imp_right fun hx ↦
      (ZFSet.mem_inter.mp hx).1⟩
  have hod := ho.mem hd
  have hobj : ZFSet.pair d (ZFSet.pair {ZFSet.pair ∅ m} (insert d (a ∩ d))) ∈ objects V S ∅ := by
    refine mem_objects.mpr ⟨hd, single_mem hm, hcF, ?_, fun x hx ↦ ?_,
      fun i _ j _ n _ k _ h h' hij ↦ (hij ?_).elim⟩
    · rcases hod.mem_trichotomous ZFSet.isOrdinal_empty with h | h | h
      exacts [(ZFSet.notMem_empty _ h).elim, .inr h.symm, .inl h]
    · exact (ZFSet.mem_insert_iff.mp hx).symm.imp_left fun hx ↦ (ZFSet.mem_inter.mp hx).2
    · exact (mem_single.mp h).1.trans (mem_single.mp h').1.symm
  have hR : Tr (rights V S ∅) (ZFSet.pair d (ZFSet.pair {ZFSet.pair ∅ m} (insert d (a ∩ d)))) β
      {ZFSet.pair ∅ k} := by
    refine (tr_rights hobj).mpr ⟨hβ, single_mem hk, .inl hβd, fun j hj ↦ ?_,
      fun j _ n _ l _ hjn hjl x hx hxβ ↦ ?_⟩
    · simp only [mem_single]
      exact ⟨fun ⟨_, _, h, _⟩ ↦ ⟨k, hk, h, rfl⟩, fun ⟨_, _, h, _⟩ ↦ ⟨m, hm, h, rfl⟩⟩
    · rw [(mem_single.mp hjn).2, (mem_single.mp hjl).2]
      exact hmk x hx hxβ
  obtain ⟨o, ho', hL⟩ := hg {ZFSet.pair ∅ k} (single_mem hk) ⟨_, ZFSet.mem_sep.mpr ⟨hobj, d, hd, n,
    hn, a, ha, m, hm, hQ, _, single_mem hm, _, hcF, rfl, mem_single.mpr ⟨rfl, rfl⟩,
      ZFSet.mem_insert _ _, fun x hx hxd ↦ ZFSet.mem_insert_of_mem _
        (ZFSet.mem_inter.mpr ⟨hx, hxd⟩)⟩, hR⟩
  obtain ⟨hoO, d₁, hd₁, n₁, hn₁, a₁, ha₁, m₁, hm₁, ⟨hE₁, hQ₁, hQ₁'⟩, f, -, c, -, rfl, hf, hdc,
    hac⟩ := ZFSet.mem_sep.mp ho'
  obtain ⟨-, -, hdβ, -, hL⟩ := (tr_lefts hoO).mp hL
  have hL (x) (hx : x ∈ c) : Same S β k d₁ m₁ x :=
    hL ∅ ZFSet.omega_zero m₁ hm₁ k hk hf (mem_single.mpr ⟨rfl, rfl⟩) x hx
  have hx₁ {x} (hx : x ∈ d₁ ∨ x = d₁) : x ∈ β := by
    rcases hx with hx | rfl
    exacts [(ho.mem hβ).isTransitive.mem_trans hx hdβ, hdβ]
  have key {x} (hx : x ∈ c) (hx' : x ∈ d₁ ∨ x = d₁) : Same S d n d₁ m₁ x := by
    have hxβ := hx₁ hx'
    exact (hQ.2.1 x (hod.isTransitive.mem_trans hxβ hβd)).trans ((hmk x
      (ho.isTransitive.mem_trans hxβ hβ) (.inl hxβ)).trans (hL x hx))
  exact ⟨d₁, hd₁, n₁, hn₁, a₁, ha₁, d, hd, n, hn, a, ha, hE₁, hEd,
    hod.isTransitive.mem_trans hdβ hβd, (key hdc (.inr rfl)).trans hQ₁', fun x hx hxd ↦
      (key (hac x hx hxd) (.inl hxd)).trans (hQ₁ x hxd).symm⟩

/-- **Compact L-spaces in bounding extensions.** The nodes of a model satisfy the conditions of a
compact L-space in a bounding extension with the same `ω₁` in which the system of their finite
sequences is tight. -/
theorem IsGroundNodes.isLSpaceNodes (h : IsGroundNodes V S) (hVW : V ⊆ W)
    (h1 : aleph1In W = aleph1In V) (hb : Bounding V W)
    (ht : IsTight W Seqs (objects V S ∅) (lefts V S ∅) (rights V S ∅)) :
    IsLSpaceNodes W (aleph1In W) ZFSet.omega S := by
  have hfin {a : ZFSet.{u}} (ha : a ∈ W) (hf : FinPart W (aleph1In V) ZFSet.omega a) :
      a ∈ finSets V := finSets_congr h1 ▸ (finPart_iff ha).mp (h1.symm ▸ hf)
  have hF := hVW (finSets_mem (N := V))
  rw [h1]
  refine ⟨h.nodes.coherent, h.nodes.active, fun e he U hU hUf ↦ ?_, fun E hE hEa hEu i _ ↦ ?_⟩
  · obtain ⟨b, hb, h⟩ := reading hVW h1 hb h.nodes he hU hUf
    exact ⟨b, hb, fun d hd hbd hed a ha hf ↦ h d hd hbd hed a (hfin ha hf)⟩
  · obtain ⟨d, hd, n, hn, a, ha, d', hd', n', hn', a', ha', h⟩ := linked hVW h1 h ht hE
      (fun d hd n hn a ha hE ↦ (hEa d hd n hn a (trans hF ha) hE).2) (fun b hb ↦ by
        obtain ⟨d, hd, n, hn, a, ha, hbd, hE⟩ := hEu b hb
        exact ⟨d, hd, n, hn, a, hfin ha (hEa d hd n hn a ha hE).1, hbd, hE⟩)
    exact ⟨d, hd, n, hn, a, trans hF ha, d', hd', n', hn', a', trans hF ha', h⟩

/-- A bounding extension with the same `ω₁` in which the system of finite sequences of nodes is
tight satisfies the internal form of the principle of compact L-spaces. -/
theorem IsGroundNodes.compactLSpaceIn (h : IsGroundNodes V S) (hVW : V ⊆ W)
    (h1 : aleph1In W = aleph1In V) (hb : Bounding V W)
    (ht : IsTight W Seqs (objects V S ∅) (lefts V S ∅) (rights V S ∅)) : CompactLSpaceIn W :=
  ⟨S, hVW h.mem, h.isLSpaceNodes hVW h1 hb ht⟩

end TopologyByExample.Forcing.CompactLSpaces
