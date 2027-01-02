/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Boolean.Trace
public import TopologyByExample.Forcing.Preservation.CCC
import TopologyByExample.Forcing.Preservation.Antichains
import TopologyByExample.Forcing.Cardinals.CountableCovers
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Model.FunctionValues
import TopologyByExample.Forcing.Cardinals.AlephOneBounds
import TopologyByExample.Forcing.Extension.ReadName

/-!
# Localizing reals by copying conditions

An outer automorphism of a forcing poset is a symmetry which need not belong to the ground
model, although its restriction to every countable set of conditions does. We read subsets of a
ground set from countable tables of conditions. Agreement of two tables below a condition is a
first-order property of the order, and hence is preserved by outer automorphisms.

Suppose that every countable set of conditions can be moved into B by an outer automorphism
which fixes its members in B and sends its members in F into T. Then a set read both from
conditions in B and from conditions in F is read from conditions in T. The proof takes a maximal
antichain of the conditions in B which force the first table to agree with a table in T.

This file was written by Claude (Anthropic's AI model) working under the direction of Deklan
Webster. The use of the antichain was suggested by Codex (OpenAI's AI model).
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitCopy

open Forcing Forcing.TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {B F T X R S q r p n s z : ZFSet.{u}} {G : Set ZFSet.{u}}

/-! ### Outer automorphisms -/

/-- A symmetry of the poset whose restrictions to countable sets belong to the ground model. -/
structure Outer (P : ForcingPoset V) where
  /-- The underlying permutation. -/
  fn : Equiv.Perm ZFSet.{u}
  /-- Conditions go to conditions. -/
  mem : ∀ p, fn p ∈ P.P ↔ p ∈ P.P
  /-- The order is preserved in both directions. -/
  le_iff : ∀ {p q}, p ∈ P.P → q ∈ P.P → (P.Le (fn p) (fn q) ↔ P.Le p q)
  /-- Countable pieces belong to the ground model. -/
  graph : ∀ {s}, s ∈ V → s ⊆ P.P → IsCountableIn V s →
    ∃ g ∈ V, ZFSet.IsFunc s P.P g ∧ ∀ x ∈ s, apply g x = fn x
  /-- Countable pieces of the inverse belong to the ground model. -/
  symm_graph : ∀ {s}, s ∈ V → s ⊆ P.P → IsCountableIn V s →
    ∃ g ∈ V, ZFSet.IsFunc s P.P g ∧ ∀ x ∈ s, apply g x = fn.symm x

/-- A countable table of a subset of X, with the condition as first entry of each pair. -/
structure IsTable (P : ForcingPoset V) (X R : ZFSet.{u}) : Prop where
  /-- The table belongs to the ground model. -/
  mem : R ∈ V
  /-- It relates conditions to members of X. -/
  sub : R ⊆ ZFSet.prod P.P X
  /-- It is countable in the ground model. -/
  count : IsCountableIn V R

namespace IsTable

theorem dom_sub (h : IsTable P X R) : dom R ⊆ P.P := fun _ hp ↦ by
  obtain ⟨n, hn⟩ := mem_dom.1 hp
  exact (ZFSet.pair_mem_prod.1 (h.sub hn)).1

theorem dom_count (h : IsTable P X R) : IsCountableIn V (dom R) := by
  have hr := ran_mem h.mem
  refine isCountableIn_of_injective (dom_mem h.mem) h.mem h.count
    (R := fun z p ↦ ∃ n ∈ ran R, z = ZFSet.pair p n) (by zfdef) ?_ ?_
  · intro p hp
    obtain ⟨n, hn⟩ := mem_dom.1 hp
    exact ⟨_, hn, n, mem_ran.2 ⟨p, hn⟩, rfl⟩
  · rintro z - p - p' - ⟨n, -, rfl⟩ ⟨n', -, h⟩
    exact (ZFSet.pair_inj.1 h).1

end IsTable

namespace Outer

variable (e : Outer P)

/-- The inverse of an outer automorphism. -/
def symm : Outer P where
  fn := e.fn.symm
  mem p := by rw [← e.mem, Equiv.apply_symm_apply]
  le_iff {p q} hp hq := by
    rw [← e.le_iff ((e.mem _).1 (by simpa using hp)) ((e.mem _).1 (by simpa using hq)),
      Equiv.apply_symm_apply, Equiv.apply_symm_apply]
  graph := e.symm_graph
  symm_graph := e.graph

theorem compat (hp : p ∈ P.P) (hq : q ∈ P.P) (h : P.Compat p q) :
    P.Compat (e.fn p) (e.fn q) := by
  obtain ⟨r, hr, h₁, h₂⟩ := h
  exact ⟨e.fn r, (e.mem r).2 hr, (e.le_iff hr hp).2 h₁, (e.le_iff hr hq).2 h₂⟩

/-- The image of a countable set of conditions belongs to the ground model. -/
theorem exists_image (hs : s ∈ V) (hP : s ⊆ P.P) (hc : IsCountableIn V s) :
    ∃ t ∈ V, t ⊆ P.P ∧ IsCountableIn V t ∧ ∀ y, y ∈ t ↔ ∃ x ∈ s, e.fn x = y := by
  obtain ⟨g, hg, hf, he⟩ := e.graph hs hP hc
  refine ⟨ran g, ran_mem hg, ran_subset_of_isFunc hf, isCountableIn_ran hs hc hg hf, fun y ↦ ?_⟩
  rw [mem_ran_iff (isFunction_of_isFunc hf), dom_eq_of_isFunc hf]
  exact exists_congr fun x ↦ and_congr_right fun hx ↦ by rw [he x hx, eq_comm]

/-- The image of a table, acting on the conditions only. -/
def table (R : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ p n, z = ZFSet.pair p n ∧ ZFSet.pair (e.fn.symm p) n ∈ R)
    (ZFSet.prod P.P (ran R))

theorem pair_mem_table (hR : R ⊆ ZFSet.prod P.P X) :
    ZFSet.pair p n ∈ e.table R ↔ ZFSet.pair (e.fn.symm p) n ∈ R := by
  rw [table, ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨-, p', n', h, hr⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 h
    exact hr
  · intro h
    have hp := (ZFSet.pair_mem_prod.1 (hR h)).1
    exact ⟨⟨(e.symm.mem p).1 hp, mem_ran.2 ⟨_, h⟩⟩, p, n, rfl, h⟩

theorem isTable (hR : IsTable P X R) : IsTable P X (e.table R) := by
  have hd := dom_mem hR.mem
  have hr := ran_mem hR.mem
  have hRV := hR.mem
  have hP := P.P_mem
  obtain ⟨g, hg, hf, he⟩ := e.graph hd hR.dom_sub hR.dom_count
  have heq : e.table R = ZFSet.sep (fun z ↦ ∃ p ∈ dom R, ∃ n ∈ ran R,
      z = ZFSet.pair (apply g p) n ∧ ZFSet.pair p n ∈ R) (ZFSet.prod P.P (ran R)) := by
    ext z
    rw [table, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
    · rintro ⟨p, n, rfl, h⟩
      refine ⟨_, mem_dom.2 ⟨n, h⟩, n, mem_ran.2 ⟨_, h⟩, ?_, h⟩
      rw [he _ (mem_dom.2 ⟨n, h⟩), Equiv.apply_symm_apply]
    · rintro ⟨p, hp, n, -, rfl, h⟩
      refine ⟨_, n, rfl, ?_⟩
      rwa [he p hp, Equiv.symm_apply_apply]
  have hm : e.table R ∈ V := by
    rw [heq]
    exact sep_mem_of_definable (by zfdef) (prod_mem hP hr)
  refine ⟨hm, fun z hz ↦ ?_, ?_⟩
  · obtain ⟨p, -, n, -, rfl⟩ := ZFSet.mem_prod.1 (ZFSet.mem_sep.1 hz).1
    have h := ZFSet.pair_mem_prod.1 (hR.sub ((e.pair_mem_table hR.sub).1 hz))
    exact ZFSet.pair_mem_prod.2 ⟨(e.symm.mem p).1 h.1, h.2⟩
  · refine isCountableIn_of_injective hm hR.mem hR.count
      (R := fun z w ↦ ∃ p ∈ dom R, ∃ n ∈ ran R, z = ZFSet.pair p n ∧
        w = ZFSet.pair (apply g p) n) (by zfdef) ?_ ?_
    · intro w hw
      rw [heq] at hw
      obtain ⟨-, p, hp, n, hn, rfl, h⟩ := ZFSet.mem_sep.1 hw
      exact ⟨_, h, p, hp, n, hn, rfl, rfl⟩
    · rintro z - w - w' - ⟨p, -, n, -, rfl, rfl⟩ ⟨p', -, n', -, h, rfl⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.1 h
      rfl

end Outer

/-! ### Agreement of tables -/

/-- Below q, the set read from R is contained in the set read from S. -/
def Below (P : ForcingPoset V) (X q R S : ZFSet.{u}) : Prop :=
  ∀ p ∈ P.P, ∀ n ∈ X, ZFSet.pair p n ∈ R → ∀ t ∈ P.P, P.Le t q → P.Le t p →
    ∃ p' ∈ P.P, ZFSet.pair p' n ∈ S ∧ ∃ s ∈ P.P, P.Le s t ∧ P.Le s p'

/-- Below q, the two tables read the same set. -/
def Agree (P : ForcingPoset V) (X q R S : ZFSet.{u}) : Prop :=
  Below P X q R S ∧ Below P X q S R

theorem def_below (P : ForcingPoset V) (hX : X ∈ V) : Definable3 V (Below P X) := by
  have hP := P.P_mem
  unfold Below
  zfdef [definable_le P]

theorem def_agree (P : ForcingPoset V) (hX : X ∈ V) : Definable3 V (Agree P X) := by
  unfold Agree
  zfdef [def_below P hX]

theorem Below.mono (h : Below P X q R S) (hr : P.Le r q) : Below P X r R S :=
  fun p hp n hn hR t ht htr ↦ h p hp n hn hR t ht (htr.trans hr)

theorem Below.outer (e : Outer P) (hR : R ⊆ ZFSet.prod P.P X) (hS : S ⊆ ZFSet.prod P.P X)
    (hq : q ∈ P.P) (h : Below P X q R S) :
    Below P X (e.fn q) (e.table R) (e.table S) := by
  intro p hp n hn hpn t ht htq htp
  have hs {x} : x ∈ P.P → e.fn.symm x ∈ P.P := (e.symm.mem x).2
  have hle {x y} (hx : x ∈ P.P) (hy : y ∈ P.P) : P.Le (e.fn.symm x) (e.fn.symm y) ↔ P.Le x y :=
    e.symm.le_iff hx hy
  obtain ⟨p', hp', hS', s, hs', h₁, h₂⟩ := h _ (hs hp) n hn ((e.pair_mem_table hR).1 hpn) _
    (hs ht) (by simpa using (hle ht ((e.mem q).2 hq)).2 htq) ((hle ht hp).2 htp)
  refine ⟨e.fn p', (e.mem _).2 hp', (e.pair_mem_table hS).2 (by simpa using hS'),
    e.fn s, (e.mem _).2 hs', ?_, (e.le_iff hs' hp').2 h₂⟩
  simpa using (e.le_iff hs' (hs ht)).2 h₁

theorem Agree.outer (e : Outer P) (hR : R ⊆ ZFSet.prod P.P X) (hS : S ⊆ ZFSet.prod P.P X)
    (hq : q ∈ P.P) (h : Agree P X q R S) :
    Agree P X (e.fn q) (e.table R) (e.table S) :=
  ⟨h.1.outer e hR hS hq, h.2.outer e hS hR hq⟩

theorem Below.subset (hG : IsGeneric P G) (hS : S ∈ V) (hq : q ∈ G) (h : Below P X q R S) :
    P.readRelation G X R ⊆ P.readRelation G X S := by
  intro n hn
  obtain ⟨hnX, p, hp, hpn⟩ := (P.mem_readRelation hG.subset).1 hn
  obtain ⟨t, ht, htq, htp⟩ := hG.directed hq hp
  have hP := P.P_mem
  have hnV : n ∈ V := (of_pair_mem (trans hS
    (h p (hG.subset hp) n hnX hpn t (hG.subset ht) htq htp).choose_spec.2.1)).2
  obtain ⟨s, hs, ⟨p', hp', hS', hsp⟩, -⟩ := hG.meets_definable_denseBelow ht
    (Q := fun s ↦ ∃ p' ∈ P.P, ZFSet.pair p' n ∈ S ∧ P.Le s p') (by zfdef [definable_le P]) (by
      intro u hu hut
      obtain ⟨p', hp', hS', s, hs, hsu, hsp⟩ :=
        h p (hG.subset hp) n hnX hpn u hu (hut.trans htq) (hut.trans htp)
      exact ⟨s, hs, hsu, p', hp', hS', hsp⟩)
  exact (P.mem_readRelation hG.subset).2 ⟨hnX, p', hG.upward hs hp' hsp, hS'⟩

theorem exists_below (hG : IsGeneric P G) (hX : X ∈ V) (hR : R ∈ V) (hS : S ∈ V)
    (h : P.readRelation G X R ⊆ P.readRelation G X S) : ∃ q ∈ G, Below P X q R S := by
  have hP := P.P_mem
  have hle := definable_le P
  obtain ⟨q, hq, -, hd | hd⟩ := hG.exists_decides hG.one_mem (Q := fun q ↦ Below P X q R S)
    (by zfdef [def_below P hX])
  · exact ⟨q, hq, hd⟩
  obtain ⟨t, ht, ⟨p, hp, n, hn, hpn, htp, hno⟩, -⟩ := hG.meets_definable_denseBelow hq
    (Q := fun t ↦ ∃ p ∈ P.P, ∃ n ∈ X, ZFSet.pair p n ∈ R ∧ P.Le t p ∧
      ¬ ∃ p' ∈ P.P, ZFSet.pair p' n ∈ S ∧ ∃ s ∈ P.P, P.Le s t ∧ P.Le s p') (by zfdef [hle]) (by
      intro r hr hrq
      by_contra! hc
      exact hd r hr hrq fun p hp n hn hpn t ht htr htp ↦ hc t ht htr p hp n hn hpn htp)
  obtain ⟨-, p', hp', hS'⟩ := (P.mem_readRelation hG.subset).1
    (h ((P.mem_readRelation hG.subset).2 ⟨hn, p, hG.upward ht hp htp, hpn⟩))
  obtain ⟨s, hs, hst, hsp⟩ := hG.directed ht hp'
  exact (hno ⟨p', hG.subset hp', hS', s, hG.subset hs, hst, hsp⟩).elim

theorem Agree.eq (hG : IsGeneric P G) (hR : R ∈ V) (hS : S ∈ V) (hq : q ∈ G)
    (h : Agree P X q R S) : P.readRelation G X R = P.readRelation G X S :=
  ZFSet.ext fun _ ↦ ⟨fun hn ↦ h.1.subset hG hS hq hn, fun hn ↦ h.2.subset hG hR hq hn⟩

theorem exists_agree (hG : IsGeneric P G) (hX : X ∈ V) (hR : R ∈ V) (hS : S ∈ V)
    (h : P.readRelation G X R = P.readRelation G X S) : ∃ q ∈ G, Agree P X q R S := by
  obtain ⟨q, hq, h₁⟩ := exists_below hG hX hR hS (h ▸ fun _ h ↦ h)
  obtain ⟨r, hr, h₂⟩ := exists_below hG hX hS hR (h ▸ fun _ h ↦ h)
  obtain ⟨t, ht, htq, htr⟩ := hG.directed hq hr
  exact ⟨t, ht, h₁.mono htq, h₂.mono htr⟩

/-! ### Localization -/

/-- The subsets of X read from countably many conditions in T. -/
def Rd (P : ForcingPoset V) (X : ZFSet.{u}) (G : Set ZFSet.{u}) (T : ZFSet.{u}) :
    Set ZFSet.{u} :=
  {y | ∃ R, IsTable P X R ∧ R ⊆ ZFSet.prod T X ∧ P.readRelation G X R = y}

/-- Every countable set of conditions can be moved into B by an outer automorphism, fixing its
members in B and sending its members in F into T. -/
def Moves (P : ForcingPoset V) (B F T : ZFSet.{u}) : Prop :=
  ∀ C ∈ V, C ⊆ P.P → IsCountableIn V C → ∃ e : Outer P,
    (∀ q ∈ C, q ∈ B → e.fn q = q) ∧ (∀ q ∈ C, e.fn q ∈ B) ∧ ∀ q ∈ C, q ∈ F → e.fn q ∈ T

/-- A set read both from conditions in B and from conditions in F is read from conditions
in T. -/
theorem Moves.localize (h : Moves P B F T) (hc : HasCCC V P) (hX : X ∈ V) (hB : B ∈ V)
    (hT : T ∈ V) (hG : IsGeneric P G) {y : ZFSet.{u}} (h₁ : y ∈ Rd P X G B)
    (h₂ : y ∈ Rd P X G F) : y ∈ Rd P X G T := by
  obtain ⟨R₁, hR₁, hB₁, rfl⟩ := h₁
  obtain ⟨R₂, hR₂, hF₂, he⟩ := h₂
  have hP := P.P_mem
  have hR₁V := hR₁.mem
  have hd (R) (hR : IsTable P X R) : dom R ∈ V ∧ dom R ⊆ P.P ∧ IsCountableIn V (dom R) :=
    ⟨dom_mem hR.mem, hR.dom_sub, hR.dom_count⟩
  let W := ZFSet.sep (fun q ↦ q ∈ B ∧ ∃ R ∈ V, (R ⊆ ZFSet.prod P.P X ∧ IsCountableIn V R ∧
    R ⊆ ZFSet.prod T X) ∧ Agree P X q R₁ R) P.P
  have hW : W ∈ V := sep_mem_of_definable
    (by zfdef [def_agree P hX, definable1_isCountableIn]) hP
  obtain ⟨A, hA, hAW, hmax⟩ := exists_max_antichain_in_subset P hW ZFSet.sep_subset
  obtain ⟨hAV, ha⟩ := (mem_antichainsIn P).1 hA
  -- Conditions forcing the two given tables to agree are compatible with the antichain.
  have key : ∀ r ∈ P.P, Agree P X r R₁ R₂ → ∃ a ∈ A, P.Compat r a := by
    intro r hr hag
    have hrV := trans hP hr
    obtain ⟨hd₁, hs₁, hc₁⟩ := hd R₁ hR₁
    obtain ⟨hd₂, hs₂, hc₂⟩ := hd R₂ hR₂
    let C := (A ∪ {r}) ∪ (dom R₁ ∪ dom R₂)
    have hAr : A ∪ {r} ∈ V := union_mem hAV (singleton_mem hrV)
    have h12 : dom R₁ ∪ dom R₂ ∈ V := union_mem hd₁ hd₂
    have hCP : C ⊆ P.P := by
      intro q hq
      rcases ZFSet.mem_union.1 hq with hq | hq <;> rcases ZFSet.mem_union.1 hq with hq | hq
      · exact ha.1 hq
      · exact ZFSet.mem_singleton.1 hq ▸ hr
      · exact hs₁ hq
      · exact hs₂ hq
    have hCc : IsCountableIn V C :=
      isCountableIn_union hAr h12
        (isCountableIn_union hAV (singleton_mem hrV) (hc A hAV ha) (isCountableIn_singleton hrV))
        (isCountableIn_union hd₁ hd₂ hc₁ hc₂)
    obtain ⟨e, hfix, hmB, hmT⟩ := h C (union_mem hAr h12) hCP hCc
    have hrC : r ∈ C :=
      ZFSet.mem_union.2 (Or.inl (ZFSet.mem_union.2 (Or.inr (ZFSet.mem_singleton.2 rfl))))
    have h₁C {q} (hq : q ∈ dom R₁) : q ∈ C :=
      ZFSet.mem_union.2 (Or.inr (ZFSet.mem_union.2 (Or.inl hq)))
    have h₂C {q} (hq : q ∈ dom R₂) : q ∈ C :=
      ZFSet.mem_union.2 (Or.inr (ZFSet.mem_union.2 (Or.inr hq)))
    have hsub₁ := (e.isTable hR₁).sub
    have ht₁ : e.table R₁ = R₁ := by
      have hB {p n} (hpn : ZFSet.pair p n ∈ R₁) : e.fn p = p :=
        hfix p (h₁C (mem_dom.2 ⟨n, hpn⟩)) (ZFSet.pair_mem_prod.1 (hB₁ hpn)).1
      ext z
      constructor
      · intro hz
        obtain ⟨p, -, n, -, rfl⟩ := ZFSet.mem_prod.1 (hsub₁ hz)
        have h := (e.pair_mem_table hR₁.sub).1 hz
        rwa [← hB h, Equiv.apply_symm_apply] at h
      · intro hz
        obtain ⟨p, -, n, -, rfl⟩ := ZFSet.mem_prod.1 (hR₁.sub hz)
        refine (e.pair_mem_table hR₁.sub).2 ?_
        rwa [e.fn.symm_apply_eq.2 (hB hz).symm]
    have hq : e.fn r ∈ W := by
      have hT₂ := e.isTable hR₂
      refine ZFSet.mem_sep.2 ⟨(e.mem r).2 hr, hmB r hrC, e.table R₂, hT₂.mem,
        ⟨hT₂.sub, hT₂.count, fun z hz ↦ ?_⟩, ?_⟩
      · obtain ⟨p, -, n, hn, rfl⟩ := ZFSet.mem_prod.1 (hT₂.sub hz)
        have hp := (e.pair_mem_table hR₂.sub).1 hz
        have h := hmT _ (h₂C (mem_dom.2 ⟨n, hp⟩)) (ZFSet.pair_mem_prod.1 (hF₂ hp)).1
        rw [Equiv.apply_symm_apply] at h
        exact ZFSet.pair_mem_prod.2 ⟨h, hn⟩
      · have h := hag.outer e hR₁.sub hR₂.sub hr
        rwa [ht₁] at h
    obtain ⟨a, haA, hca⟩ := hmax _ hq
    refine ⟨a, haA, ?_⟩
    have hfa : e.fn a = a := hfix a
      (ZFSet.mem_union.2 (Or.inl (ZFSet.mem_union.2 (Or.inl haA))))
      (ZFSet.mem_sep.1 (hAW haA)).2.1
    have h := e.symm.compat ((e.mem r).2 hr) (ha.1 haA) hca
    have hs : e.symm.fn a = a := e.fn.symm_apply_eq.2 hfa.symm
    have hsr : e.symm.fn (e.fn r) = r := e.fn.symm_apply_apply r
    rwa [hs, hsr] at h
  obtain ⟨r, hr, hag⟩ := exists_agree hG hX hR₁.mem hR₂.mem he.symm
  obtain ⟨t, ht, ⟨a, haA, hta⟩, -⟩ := hG.meets_definable_denseBelow hr
    (Q := fun t ↦ ∃ a ∈ A, P.Le t a) (by zfdef [definable_le P]) (by
      intro q hq hqr
      obtain ⟨a, haA, t, ht, htq, hta⟩ := key q hq ⟨hag.1.mono hqr, hag.2.mono hqr⟩
      exact ⟨t, ht, htq, a, haA, hta⟩)
  obtain ⟨-, -, R, hR, ⟨hs, hcR, hRT⟩, hagR⟩ := ZFSet.mem_sep.1 (hAW haA)
  exact ⟨R, ⟨hR, hs, hcR⟩, hRT, (hagR.eq hG hR₁.mem hR (hG.upward ht (ha.1 haA) hta)).symm⟩

theorem Rd.mono {T' : ZFSet.{u}} (h : T ⊆ T') : Rd P X G T ⊆ Rd P X G T' := by
  rintro y ⟨R, hR, hs, hy⟩
  refine ⟨R, hR, fun z hz ↦ ?_, hy⟩
  obtain ⟨p, hp, n, hn, rfl⟩ := ZFSet.mem_prod.1 (hs hz)
  exact ZFSet.pair_mem_prod.2 ⟨h hp, hn⟩

theorem Rd.mem_extension (hG : IsGeneric P G) (hX : X ∈ V) {y : ZFSet.{u}}
    (hy : y ∈ Rd P X G T) : y ∈ genericExtension V P.P G := by
  obtain ⟨R, hR, -, rfl⟩ := hy
  exact P.readRelation_mem hG hX hR.mem

/-! ### Images of generic filters -/

namespace Outer

variable (e : Outer P)

/-- Over a poset with the countable chain condition an outer automorphism preserves generic
filters. -/
theorem isGeneric (hc : HasCCC V P) (hG : IsGeneric P G) : IsGeneric P (e.fn '' G) := by
  have hP := P.P_mem
  refine ⟨⟨?_, ?_, ?_, ?_⟩, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact (e.mem p).2 (hG.subset hp)
  · have ho : e.symm.fn P.one ∈ P.P := (e.symm.mem _).2 P.one_mem_P
    refine ⟨e.symm.fn P.one, ?_, e.fn.apply_symm_apply _⟩
    refine hG.upward hG.one_mem ho ?_
    have h := (e.symm.le_iff ((e.mem _).2 P.one_mem_P) P.one_mem_P).2
      (P.le_one _ ((e.mem _).2 P.one_mem_P))
    rwa [show e.symm.fn (e.fn P.one) = P.one from e.fn.symm_apply_apply _] at h
  · rintro _ q ⟨p, hp, rfl⟩ hq hle
    refine ⟨e.symm.fn q, hG.upward hp ((e.symm.mem q).2 hq) ?_, e.fn.apply_symm_apply _⟩
    have h := (e.symm.le_iff ((e.mem _).2 (hG.subset hp)) hq).2 hle
    rwa [show e.symm.fn (e.fn p) = p from e.fn.symm_apply_apply _] at h
  · rintro _ _ ⟨p, hp, rfl⟩ ⟨q, hq, rfl⟩
    obtain ⟨r, hr, h₁, h₂⟩ := hG.directed hp hq
    exact ⟨_, ⟨r, hr, rfl⟩, (e.le_iff (hG.subset hr) (hG.subset hp)).2 h₁,
      (e.le_iff (hG.subset hr) (hG.subset hq)).2 h₂⟩
  intro D hD hdense
  obtain ⟨A, hA, hAD, hmax⟩ := exists_max_antichain_in_subset P (inter_mem hD hP)
    fun _ h ↦ (ZFSet.mem_inter.1 h).2
  obtain ⟨hAV, ha⟩ := (mem_antichainsIn P).1 hA
  obtain ⟨t, ht, htP, -, hmem⟩ := e.symm.exists_image hAV ha.1 (hc A hAV ha)
  obtain ⟨s, hs, ⟨a, hat, hsa⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun s ↦ ∃ a ∈ t, P.Le s a) (by zfdef [definable_le P]) (by
      intro q hq _
      obtain ⟨d, hd, hdq⟩ := hdense _ ((e.mem q).2 hq)
      obtain ⟨a, haA, s, hs, hsd, hsa⟩ := hmax d (ZFSet.mem_inter.2 ⟨hd, hdq.mem_left⟩)
      refine ⟨e.symm.fn s, (e.symm.mem s).2 hs, ?_, e.symm.fn a, (hmem _).2 ⟨a, haA, rfl⟩,
        (e.symm.le_iff hs (ha.1 haA)).2 hsa⟩
      have h := (e.symm.le_iff hs ((e.mem q).2 hq)).2 (hsd.trans hdq)
      rwa [show e.symm.fn (e.fn q) = q from e.fn.symm_apply_apply _] at h)
  obtain ⟨b, hb, rfl⟩ := (hmem a).1 hat
  exact ⟨b, ⟨_, hG.upward hs (htP hat) hsa, e.fn.apply_symm_apply b⟩,
    (ZFSet.mem_inter.1 (hAD hb)).1⟩

/-- The value of a table is preserved if both the generic filter and the table are moved. -/
theorem read_image (hG : G ⊆ P.P) (hR : R ⊆ ZFSet.prod P.P X) :
    P.readRelation (e.fn '' G) X (e.table R) = P.readRelation G X R := by
  have hG' : e.fn '' G ⊆ P.P := by
    rintro _ ⟨p, hp, rfl⟩
    exact (e.mem p).2 (hG hp)
  ext n
  rw [P.mem_readRelation hG', P.mem_readRelation hG]
  refine and_congr_right fun _ ↦ ⟨?_, ?_⟩
  · rintro ⟨_, ⟨p, hp, rfl⟩, h⟩
    exact ⟨p, hp, by simpa using (e.pair_mem_table hR).1 h⟩
  · rintro ⟨p, hp, h⟩
    exact ⟨_, ⟨p, hp, rfl⟩, (e.pair_mem_table hR).2 (by simpa using h)⟩

theorem rd_image_subset {T' : ZFSet.{u}} (hG : G ⊆ P.P) (hT : ∀ p ∈ P.P, p ∈ T → e.fn p ∈ T') :
    Rd P X G T ⊆ Rd P X (e.fn '' G) T' := by
  rintro _ ⟨R, hR, hs, rfl⟩
  refine ⟨_, e.isTable hR, fun z hz ↦ ?_, e.read_image hG hR.sub⟩
  obtain ⟨p, -, n, hn, rfl⟩ := ZFSet.mem_prod.1 ((e.isTable hR).sub hz)
  have h := (e.pair_mem_table hR.sub).1 hz
  have h' := hT _ (ZFSet.pair_mem_prod.1 (hR.sub h)).1 (ZFSet.pair_mem_prod.1 (hs h)).1
  rw [Equiv.apply_symm_apply] at h'
  exact ZFSet.pair_mem_prod.2 ⟨h', hn⟩

/-- Moving the generic filter and the set of conditions gives the same sets. -/
theorem rd_image {T' : ZFSet.{u}} (hG : G ⊆ P.P) (hT : ∀ p ∈ P.P, e.fn p ∈ T' ↔ p ∈ T) :
    Rd P X (e.fn '' G) T' = Rd P X G T := by
  refine Set.Subset.antisymm ?_ (e.rd_image_subset hG fun p hp ↦ (hT p hp).2)
  have h := e.symm.rd_image_subset (X := X) (G := e.fn '' G) (T := T') (T' := T) (by
    rintro _ ⟨p, hp, rfl⟩
    exact (e.mem p).2 (hG hp)) fun p hp hpT ↦ by
      refine (hT _ ((e.symm.mem p).2 hp)).1 ?_
      rwa [show e.fn (e.symm.fn p) = p from e.fn.apply_symm_apply _]
  rwa [show e.symm.fn '' (e.fn '' G) = G from e.fn.symm_image_image G] at h

end Outer

end TopologyByExample.OpenProblems.CondensedTopology.SplitCopy
