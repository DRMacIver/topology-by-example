/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsetOperations
public import TopologyByExample.Forcing.CompactLSpaces.Approximation
public import TopologyByExample.Forcing.CompactLSpaces.Internal
public import TopologyByExample.Forcing.Sequence.NaturalNumbers
import TopologyByExample.Forcing.Definability.Choice

/-!
# Finite sequences of nodes as an approximation system

Let `S` be a set of nodes in a transitive model as in `IsLSpaceNodes`. We consider triples
`(d, (f, a))` of a countable ordinal `d`, a finite sequence `f` of numbers of nodes at `d` which
differ from each other below or at a fixed ordinal `b`, and a finite set `a` of ordinals up to `d`.
Such a triple passes through `(β, t)` if the nodes in `t` at `β` are the initial parts of the nodes
in `f`. It approximates `(β, t)` if `d < β` and the nodes in `t` at `β` agree with those in `f` on
the set `a`. This is an approximation system with at most `ℵ₁` objects. If it is tight for each `b`,
then uncountable families of finite sequences of nodes have two members one of which approximates
the other.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CompactLSpaces

open TransitiveModel Runs SubOstaszewski Approximation

local notation "Seqs" => finSeqs ZFSet.omega

/-- Two sequences of natural numbers have the same domain. -/
@[expose] def SameDom (f t : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega.{u}, (∃ n ∈ ZFSet.omega.{u}, ZFSet.pair i n ∈ f) ↔
    ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair i n ∈ t

/-- The nodes in `f` at `d` differ from each other at some ordinal up to `b`. -/
@[expose] def Apart (V : Set ZFSet.{u}) [TransitiveModel V] (S b d f : ZFSet.{u}) : Prop :=
  ∀ i ∈ ZFSet.omega.{u}, ∀ j ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
    ZFSet.pair i n ∈ f → ZFSet.pair j k ∈ f → i ≠ j →
      ∃ x ∈ aleph1In V, (x ∈ b ∨ x = b) ∧ ¬ Same S d n d k x

/-- The objects `(d, (f, a))`. -/
@[expose] noncomputable def objects (V : Set ZFSet.{u}) [TransitiveModel V] (S b : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun o ↦ ∃ d ∈ aleph1In V, ∃ f ∈ Seqs, ∃ a ∈ finSets V,
    o = ZFSet.pair d (ZFSet.pair f a) ∧ (b ∈ d ∨ b = d) ∧ (∀ x ∈ a, x ∈ d ∨ x = d) ∧
      Apart V S b d f) (ZFSet.prod (aleph1In V) (ZFSet.prod Seqs (finSets V)))

/-- The pairs of a countable ordinal and an object at this ordinal. -/
@[expose] noncomputable def listing (V : Set ZFSet.{u}) [TransitiveModel V] (S b : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.pairSep (fun γ o ↦ ∃ q ∈ ZFSet.prod Seqs (finSets V), o = ZFSet.pair γ q)
    (aleph1In V) (objects V S b)

/-- The triples `(o, β, t)` such that `o` approximates `(β, t)`. -/
@[expose] noncomputable def lefts (V : Set ZFSet.{u}) [TransitiveModel V] (S b : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ d ∈ aleph1In V, ∃ f ∈ Seqs, ∃ a ∈ finSets V, ∃ β ∈ aleph1In V, ∃ t ∈ Seqs,
    z = ZFSet.pair (ZFSet.pair d (ZFSet.pair f a)) (ZFSet.pair β t) ∧ d ∈ β ∧ SameDom f t ∧
      ∀ i ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i n ∈ f →
        ZFSet.pair i k ∈ t → ∀ x ∈ a, Same S β k d n x)
    (ZFSet.prod (objects V S b) (ZFSet.prod (aleph1In V) Seqs))

/-- The triples `(o, β, t)` such that `o` passes through `(β, t)`. -/
@[expose] noncomputable def rights (V : Set ZFSet.{u}) [TransitiveModel V] (S b : ZFSet.{u}) :
    ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ d ∈ aleph1In V, ∃ f ∈ Seqs, ∃ a ∈ finSets V, ∃ β ∈ aleph1In V, ∃ t ∈ Seqs,
    z = ZFSet.pair (ZFSet.pair d (ZFSet.pair f a)) (ZFSet.pair β t) ∧ (β ∈ d ∨ β = d) ∧
      SameDom f t ∧ ∀ i ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
        ZFSet.pair i n ∈ f → ZFSet.pair i k ∈ t → ∀ x ∈ aleph1In V, x ∈ β ∨ x = β →
          Same S d n β k x)
    (ZFSet.prod (objects V S b) (ZFSet.prod (aleph1In V) Seqs))

variable {V : Set ZFSet.{u}} [TransitiveModel V] {S b d f a β t : ZFSet.{u}}

/-- Membership in the set of objects. -/
theorem mem_objects : ZFSet.pair d (ZFSet.pair f a) ∈ objects V S b ↔ d ∈ aleph1In V ∧ f ∈ Seqs ∧
    a ∈ finSets V ∧ (b ∈ d ∨ b = d) ∧ (∀ x ∈ a, x ∈ d ∨ x = d) ∧ Apart V S b d f := by
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hd, hf, ha, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr
    ⟨hd, ZFSet.pair_mem_prod.mpr ⟨hf, ha⟩⟩, d, hd, f, hf, a, ha, rfl, h⟩⟩
  rintro ⟨-, _, hd, _, hf, _, ha, he, h⟩
  obtain ⟨rfl, he₂⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
  exact ⟨hd, hf, ha, h⟩

/-- Each object is a triple. -/
theorem exists_of_mem_objects {o : ZFSet.{u}} (h : o ∈ objects V S b) :
    ∃ d f a, o = ZFSet.pair d (ZFSet.pair f a) := by
  obtain ⟨-, d, -, f, -, a, -, h, -⟩ := ZFSet.mem_sep.mp h
  exact ⟨d, f, a, h⟩

/-- The relation of approximation. -/
theorem tr_lefts (ho : ZFSet.pair d (ZFSet.pair f a) ∈ objects V S b) :
    Tr (lefts V S b) (ZFSet.pair d (ZFSet.pair f a)) β t ↔ β ∈ aleph1In V ∧ t ∈ Seqs ∧ d ∈ β ∧
      SameDom f t ∧ ∀ i ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, ∀ k ∈ ZFSet.omega.{u},
        ZFSet.pair i n ∈ f → ZFSet.pair i k ∈ t → ∀ x ∈ a, Same S β k d n x := by
  obtain ⟨hd, hf, ha, -⟩ := mem_objects.mp ho
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hβ, ht, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr
    ⟨ho, ZFSet.pair_mem_prod.mpr ⟨hβ, ht⟩⟩, d, hd, f, hf, a, ha, β, hβ, t, ht, rfl, h⟩⟩
  rintro ⟨-, _, -, _, -, _, -, _, hβ, _, ht, he, h⟩
  obtain ⟨he, he'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, he₂⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact ⟨hβ, ht, h⟩

/-- The relation of passing through a pair. -/
theorem tr_rights (ho : ZFSet.pair d (ZFSet.pair f a) ∈ objects V S b) :
    Tr (rights V S b) (ZFSet.pair d (ZFSet.pair f a)) β t ↔ β ∈ aleph1In V ∧ t ∈ Seqs ∧
      (β ∈ d ∨ β = d) ∧ SameDom f t ∧ ∀ i ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
        ∀ k ∈ ZFSet.omega.{u}, ZFSet.pair i n ∈ f → ZFSet.pair i k ∈ t →
          ∀ x ∈ aleph1In V, x ∈ β ∨ x = β → Same S d n β k x := by
  obtain ⟨hd, hf, ha, -⟩ := mem_objects.mp ho
  refine ZFSet.mem_sep.trans ⟨?_, fun ⟨hβ, ht, h⟩ ↦ ⟨ZFSet.pair_mem_prod.mpr
    ⟨ho, ZFSet.pair_mem_prod.mpr ⟨hβ, ht⟩⟩, d, hd, f, hf, a, ha, β, hβ, t, ht, rfl, h⟩⟩
  rintro ⟨-, _, -, _, -, _, -, _, hβ, _, ht, he, h⟩
  obtain ⟨he, he'⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, he₂⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
  exact ⟨hβ, ht, h⟩

/-- The set of objects belongs to the model. -/
theorem objects_mem (hS : S ∈ V) (hb : b ∈ V) : objects V S b ∈ V := by
  have h := definable_tr hS
  have hW := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hF := finSets_mem (N := V)
  have hs := natSeqs_mem (V := V)
  exact sep_mem_of_definable (by unfold Apart Same; zfdef [h])
    (prod_mem hW (prod_mem hs hF))

/-- **Finite sequences of nodes form an approximation system.** -/
theorem isApprox (hS : S ∈ V) (hb : b ∈ V) (hc : ∀ d ∈ aleph1In V, ∀ e ∈ d, ∀ n ∈ ZFSet.omega,
    ∃ k ∈ ZFSet.omega, ∀ x ∈ aleph1In V, x ∈ e ∨ x = e → Same S d n e k x) :
    IsApprox V Seqs (objects V S b) (listing V S b) (lefts V S b) (rights V S b) := by
  have h := definable_tr hS
  have hW := aleph1In_mem (M := V)
  have hω := omega_mem (M := V)
  have hF := finSets_mem (N := V)
  have hs := natSeqs_mem (V := V)
  have hO := objects_mem hS hb
  have ho := isOrdinal_aleph1In (M := V)
  have hC : listing V S b ∈ V := by
    have hq := prod_mem hs hF
    unfold listing
    generalize ZFSet.prod Seqs (finSets V) = q at hq ⊢
    exact pairSep_mem (by zfdef) hW hO
  refine ⟨hs, isCountableIn_finSeqs_omega, hO, hC, ?_, ?_, fun γ hγ ↦ ?_, fun o hoO β hβ t ht hL ↦
    ?_, fun β hβ β' hβ' t ht ↦ ?_⟩
  · exact sep_mem_of_definable (by unfold SameDom Same; zfdef [h]) (prod_mem hO (prod_mem hW hs))
  · exact sep_mem_of_definable (by unfold SameDom Same; zfdef [h]) (prod_mem hO (prod_mem hW hs))
  · have hγV := TransitiveModel.trans hW hγ
    have hγ' := insert_mem hγV hγV
    have hFγ := finSubsetsIn_mem hγ'
    have h1 := isCountableIn_insert hγV hγV (isCountableIn_of_mem_aleph1In hγ)
    refine isCountableIn_of_subset (sep_mem_of_definable (by
      zfdef) hO) (prod_mem (singleton_mem hγV) (prod_mem hs hFγ)) (fun o ho ↦ ?_)
      (isCountableIn_prod (singleton_mem hγV) (prod_mem hs hFγ) (isCountableIn_singleton hγV)
        (isCountableIn_prod hs hFγ isCountableIn_finSeqs_omega
          (hasInjectionIn_finSubsetsIn hγ' hω (isCardinalIn_alephNatIn 0) (fun _ h ↦ h) h1)))
    obtain ⟨hoO, hl⟩ := ZFSet.mem_sep.mp ho
    obtain ⟨d, f, a, rfl⟩ := exists_of_mem_objects hoO
    obtain ⟨_, -, _, -, he, q, -, he'⟩ := ZFSet.mem_pairSep.mp hl
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    obtain ⟨-, hf, ha, -, ha', -⟩ := mem_objects.mp hoO
    exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.pair_mem_prod.mpr
      ⟨hf, (mem_finSubsetsIn_iff hγ').mpr ⟨fun x hx ↦ ZFSet.mem_insert_iff.mpr (ha' x hx).symm,
        (mem_finSets.mp ha).2⟩⟩⟩
  · obtain ⟨d, f, a, rfl⟩ := exists_of_mem_objects hoO
    obtain ⟨hd, hf, ha, -⟩ := mem_objects.mp hoO
    obtain ⟨-, -, hdβ, -⟩ := (tr_lefts hoO).mp hL
    exact ⟨d, hdβ, ZFSet.mem_pairSep.mpr ⟨d, hd, _, hoO, rfl, _,
      ZFSet.pair_mem_prod.mpr ⟨hf, ha⟩, rfl⟩⟩
  · have hβ1 := ho.isTransitive.mem_trans hβ' hβ
    have hβt := (ho.mem hβ).isTransitive
    obtain ⟨N, hN, htN⟩ := mem_finSeqs.mp ht
    have htV := TransitiveModel.trans hs ht
    have hNV := TransitiveModel.trans hω hN
    have hβV := TransitiveModel.trans hW hβ
    have hβ'V := TransitiveModel.trans hW hβ1
    have hNω {i} (hi : i ∈ N) : i ∈ ZFSet.omega := isOrdinal_omega.isTransitive.mem_trans hi hN
    have hfun {i n n'} (h1 : ZFSet.pair i n ∈ t) (h2 : ZFSet.pair i n' ∈ t) : n = n' :=
      (htN.2 i (ZFSet.pair_mem_prod.mp (htN.1 h1)).1).unique h1 h2
    obtain ⟨t', ht'V, ht'F, ht'⟩ := exists_selector_of_definable (M := V) hNV hω
      (P := fun i k ↦ ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair i n ∈ t ∧
        ∀ x ∈ aleph1In V, x ∈ β' ∨ x = β' → Same S β n β' k x)
      (by unfold Same; zfdef [h]) fun i hi ↦ by
        obtain ⟨n, hn, -⟩ := htN.2 i hi
        have hnω := (ZFSet.pair_mem_prod.mp (htN.1 hn)).2
        obtain ⟨k, hk, h⟩ := hc β hβ β' hβ' n hnω
        exact ⟨k, hk, n, hnω, hn, h⟩
    have hkey {i k n} (hk : ZFSet.pair i k ∈ t') (hn : ZFSet.pair i n ∈ t) :
        ∀ x ∈ aleph1In V, x ∈ β' ∨ x = β' → Same S β n β' k x := by
      have hi := (ZFSet.pair_mem_prod.mp (ht'F.1 hk)).1
      obtain ⟨n', -, hn', h⟩ := ht' i hi
      rw [apply_eq_of_mem (isFunction_of_isFunc ht'F) hk] at h
      exact hfun hn' hn ▸ h
    have hdom : SameDom t t' := fun i hi ↦ by
      constructor
      · rintro ⟨n, hn, h⟩
        obtain ⟨k, hk, -⟩ := ht'F.2 i (ZFSet.pair_mem_prod.mp (htN.1 h)).1
        exact ⟨k, (ZFSet.pair_mem_prod.mp (ht'F.1 hk)).2, hk⟩
      · rintro ⟨n, hn, h⟩
        obtain ⟨k, hk, -⟩ := htN.2 i (ZFSet.pair_mem_prod.mp (ht'F.1 h)).1
        exact ⟨k, (ZFSet.pair_mem_prod.mp (htN.1 hk)).2, hk⟩
    have ht'S : t' ∈ Seqs := mem_finSeqs.mpr ⟨N, hN, ht'F⟩
    refine ⟨t', ht'S, fun o hoO hR ↦ ?_, fun o hoO hL ↦ ?_⟩
    · obtain ⟨d, f, a, rfl⟩ := exists_of_mem_objects hoO
      obtain ⟨hd, -⟩ := mem_objects.mp hoO
      obtain ⟨-, -, hdβ, hdm, h⟩ := (tr_rights hoO).mp hR
      refine (tr_rights hoO).mpr ⟨hβ1, ht'S, .inl ?_, fun i hi ↦ (hdm i hi).trans (hdom i hi),
        fun i hi n hn k hk hin hik x hx hxβ ↦ ?_⟩
      · rcases hdβ with h | rfl
        exacts [(ho.mem hd).isTransitive.mem_trans hβ' h, hβ']
      · obtain ⟨m, hm, him⟩ := (hdm i hi).mp ⟨n, hn, hin⟩
        have hxβ' : x ∈ β := by
          rcases hxβ with h | rfl
          exacts [hβt.mem_trans h hβ', hβ']
        exact (h i hi n hn m hm hin him x hx (.inl hxβ')).trans (hkey hik him x hx hxβ)
    · obtain ⟨d, f, a, rfl⟩ := exists_of_mem_objects hoO
      obtain ⟨hd, -, ha, -, had, -⟩ := mem_objects.mp hoO
      obtain ⟨-, -, hdβ, hdm, h⟩ := (tr_lefts hoO).mp hL
      refine (tr_lefts hoO).mpr ⟨hβ, ht, hβt.mem_trans hdβ hβ', fun i hi ↦
        (hdm i hi).trans (hdom i hi).symm, fun i hi n hn m hm hin him x hx ↦ ?_⟩
      obtain ⟨k, hk, hik⟩ := (hdm i hi).mp ⟨n, hn, hin⟩
      have hxβ : x ∈ β' := by
        rcases had x hx with h | rfl
        exacts [(ho.mem hβ1).isTransitive.mem_trans h hdβ, hdβ]
      exact (hkey hik him x (ho.isTransitive.mem_trans hxβ hβ1) (.inl hxβ)).trans
        (h i hi n hn k hk hin hik x hx)

/-- There are at most `ℵ₁` objects. -/
theorem objects_small (hS : S ∈ V) (hb : b ∈ V) :
    HasInjectionIn V (objects V S b) (aleph1In V) := by
  have hW := aleph1In_mem (M := V)
  have hs := natSeqs_mem (V := V)
  have hF := finSets_mem (N := V)
  have hO := objects_mem hS hb
  have hc := isCardinalIn_aleph1In (M := V)
  have hω : ZFSet.omega.{u} ⊆ aleph1In V := omega_subset_aleph1In
  refine hasInjectionIn_trans hO (prod_mem hW (prod_mem hs hF)) hW
    (hasInjectionIn_of_subset hO ZFSet.sep_subset) ?_
  exact hasInjectionIn_prod_of_bounds hW hc hω hW (prod_mem hs hF) (hasInjectionIn_refl hW)
    (hasInjectionIn_prod_of_bounds hW hc hω hs hF
      (hasInjectionIn_trans hs omega_mem hW isCountableIn_finSeqs_omega
        (hasInjectionIn_of_subset omega_mem hω))
      (hasInjectionIn_finSubsetsIn hW hW hc hω (hasInjectionIn_refl hW)))

section Transfer

variable {W : Set ZFSet.{u}} [TransitiveModel W] (h : aleph1In W = aleph1In V)

include h

/-- The objects depend only on `ω₁`. -/
theorem objects_congr : objects W S b = objects V S b := by
  unfold objects Apart
  rw [h, finSets_congr h]

/-- The first relation depends only on `ω₁`. -/
theorem lefts_congr : lefts W S b = lefts V S b := by
  unfold lefts
  rw [objects_congr h, h, finSets_congr h]

/-- The second relation depends only on `ω₁`. -/
theorem rights_congr : rights W S b = rights V S b := by
  unfold rights
  rw [objects_congr h, h, finSets_congr h]

end Transfer

end TopologyByExample.Forcing.CompactLSpaces
