/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HighSplitting.Select
public import TopologyByExample.Forcing.Proper.CountableWitnesses
public import TopologyByExample.Forcing.Souslin.Levels

/-!
# Dependent choice at one node of a Souslin tree

Suppose that a step relation has parameters in a Souslin tree, that steps remain steps when the
node grows, and that above every node there is a node for which a step can be made. Then above
every node there is a single node for which an infinite sequence of steps can be made.

Since the tree has countable levels, countably many possible steps from each point suffice, so
the sequence can be chosen inside a countable set.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {N : Set ZFSet.{u}} [TransitiveModel N] {S Y K x₀ p₀ : ZFSet.{u}}
  {Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- From a point `p`, all nodes above some countable level allow a step into `K`. -/
private def Captured (N : Set ZFSet.{u}) [TransitiveModel N] (S : ZFSet.{u})
    (Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (p K : ZFSet.{u}) : Prop :=
  ∃ γ ∈ aleph1In N, ∀ z ∈ S, γ ⊆ dom z → ∃ q ∈ K, Step p z q

private theorem definable_captured (hS : S ∈ N) (hd : Definable3 N Step) :
    Definable2 N (Captured N S Step) := by
  have hT : IsTransitiveClass N := trans
  exact (DefinablePred.bex_const hT aleph1In_mem (DefinablePred.ball_const hT hS
    ((PureDelta0.ball 1 (PureDelta0.mem_dom 0 1)).toDefinablePred.imp
      (DefinablePred.bex hT 3 (hd.reindex
        (fun | 0 => 3 | 1 => 1 | _ => 0)))))).of_iff fun _ _ ↦ Iff.rfl

private theorem captured_mono {p K K' : ZFSet.{u}} (h : Captured N S Step p K) (hK : K ⊆ K') :
    Captured N S Step p K' :=
  let ⟨γ, hγ, h⟩ := h
  ⟨γ, hγ, fun z hz hd ↦ let ⟨q, hq, h⟩ := h z hz hd
    ⟨q, hK hq, h⟩⟩

/-- Countably many values capture all steps from one point. -/
private theorem exists_captured (hS : S ∈ N) (hT : IsBinarySouslinTreeIn N S) (hY : Y ∈ N)
    (hd : Definable3 N Step) (hm : ∀ p x y q, x ⊆ y → y ∈ S → Step p x q → Step p y q)
    (hex : ∀ p ∈ Y, ∀ y ∈ S, ∃ x ∈ S, y ⊆ x ∧ ∃ q ∈ Y, Step p x q) {p : ZFSet.{u}}
    (hp : p ∈ Y) :
    ∃ K ∈ N, K ⊆ Y ∧ IsCountableIn N K ∧ Captured N S Step p K := by
  have hR : Definable2 N (fun x q ↦ Step p x q) :=
    ((hd.reindex (fun | 0 => 0 | 1 => 1 | _ => 2)).spec (trans hY hp)).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨γ, hγ, hb⟩ := hT.exists_level hS (P := fun x ↦ ∃ q ∈ Y, Step p x q)
    ((DefinablePred.bex_const trans hY (hR.reindex (fun | 0 => 1 | _ => 0))).of_iff
      fun _ _ ↦ Iff.rfl)
    (fun x _ y hy hxy ⟨q, hq, h⟩ ↦ ⟨q, hq, hm _ _ _ _ hxy hy h⟩) (hex p hp)
  let L := ZFSet.sep (fun x ↦ dom x = γ) S
  have hL : L ∈ N := sep_mem_of_definable (((pureDelta0_dom_eq 1 0).toDefinablePred.spec
    (trans aleph1In_mem hγ)).of_iff fun _ _ ↦ by simp only [envCons_zero, envCons_succ]) hS
  obtain ⟨f, hf, hff, hfs⟩ := Singular.select_rel hL hY hR fun x hx ↦
    let ⟨h1, h2⟩ := ZFSet.mem_sep.mp hx
    hb x h1 (h2 ▸ fun _ h ↦ h)
  have hfi := isFunction_of_isFunc hff
  refine ⟨ran f, ran_mem hf, fun q hq ↦ ?_, countable_ran_of_isFunction hf hfi
    ((dom_eq_of_isFunc hff).symm ▸ isCountableIn_treeLevel hS hT hγ), γ, hγ, fun z hz hzd ↦ ?_⟩
  · obtain ⟨x, hx⟩ := mem_ran.mp hq
    exact (ZFSet.pair_mem_prod.mp (hff.1 hx)).2
  have hex : ∃ x ∈ L, x ⊆ z := by
    by_cases he : dom z = γ
    · exact ⟨z, ZFSet.mem_sep.mpr ⟨hz, he⟩, fun _ h ↦ h⟩
    have ho := isOrdinal_aleph1In (M := N)
    have hdz := hT.isOrdinal_dom hz
    have hγz : γ ∈ dom z := by
      rcases (ho.mem hγ).mem_trichotomous (ho.mem hdz) with h | h | h
      · exact h
      · exact (he h.symm).elim
      · exact (ZFSet.mem_irrefl _ (hzd h)).elim
    have hsub := hT.2.2.1 z hz γ hγz
    have hs' : ZFSet.sep (fun p ↦ ∃ a ∈ γ, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair a b) z ⊆ z :=
      ZFSet.sep_subset
    refine ⟨_, ZFSet.mem_sep.mpr ⟨hsub, ZFSet.ext fun a ↦ ⟨fun ha ↦ ?_, fun ha ↦ ?_⟩⟩, hs'⟩
    · obtain ⟨b, hb⟩ := mem_dom.mp ha
      obtain ⟨-, a', ha', b', -, he⟩ := ZFSet.mem_sep.mp hb
      exact (ZFSet.pair_inj.mp he).1 ▸ ha'
    · obtain ⟨b, hb⟩ := mem_dom.mp (hzd ha)
      obtain ⟨α, -, hzf⟩ := hT.1 z hz
      exact mem_dom.mpr ⟨b, ZFSet.mem_sep.mpr ⟨hb, a, ha, b,
        (ZFSet.pair_mem_prod.mp (hzf.1 hb)).2, rfl⟩⟩
  obtain ⟨x, hx, hxz⟩ := hex
  have hp' := pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hx)
  exact ⟨_, mem_ran.mpr ⟨x, hp'⟩, hm _ _ _ _ hxz hz (hfs _ _ hp')⟩

/-- A countable set is contained in one capturing all steps from its points. -/
private theorem exists_captured_set (hS : S ∈ N) (hT : IsBinarySouslinTreeIn N S) (hY : Y ∈ N)
    (hd : Definable3 N Step) (hm : ∀ p x y q, x ⊆ y → y ∈ S → Step p x q → Step p y q)
    (hex : ∀ p ∈ Y, ∀ y ∈ S, ∃ x ∈ S, y ⊆ x ∧ ∃ q ∈ Y, Step p x q) (hK : K ∈ N) (hKY : K ⊆ Y)
    (hKc : IsCountableIn N K) :
    ∃ K' ∈ N, K' ⊆ Y ∧ IsCountableIn N K' ∧ K ⊆ K' ∧ ∀ p ∈ K, Captured N S Step p K' := by
  let E := ZFSet.sep (IsCountableIn N) (powersetIn N Y)
  have hE : E ∈ N := sep_mem_of_definable (definable1_isCountableIn) (powersetIn_mem hY)
  have hmE {K} : K ∈ E ↔ (K ∈ N ∧ K ⊆ Y) ∧ IsCountableIn N K := by
    rw [ZFSet.mem_sep, mem_powersetIn hY]
  obtain ⟨f, hf, hff, hfs⟩ := Singular.select_rel hK hE (definable_captured hS hd) fun p hp ↦
    let ⟨K', h1, h2, h3, h4⟩ := exists_captured hS hT hY hd hm hex (hKY hp)
    ⟨K', hmE.mpr ⟨⟨h1, h2⟩, h3⟩, h4⟩
  have hfi := isFunction_of_isFunc hff
  have hr {K} (h : K ∈ ran f) : (K ∈ N ∧ K ⊆ Y) ∧ IsCountableIn N K := by
    obtain ⟨p, hp⟩ := mem_ran.mp h
    exact hmE.mp (ZFSet.pair_mem_prod.mp (hff.1 hp)).2
  have hU : ZFSet.sUnion (ran f) ∈ N := sUnion_mem (ran_mem hf)
  refine ⟨K ∪ ZFSet.sUnion (ran f), union_mem hK hU, fun q hq ↦ ?_,
    isCountableIn_union hK hU hKc (isCountableIn_sUnion_of_isCountableIn (ran_mem hf)
      (countable_ran_of_isFunction hf hfi ((dom_eq_of_isFunc hff).symm ▸ hKc))
        fun _ h ↦ (hr h).2), fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun p hp ↦ ?_⟩
  · rcases ZFSet.mem_union.mp hq with h | h
    · exact hKY h
    · obtain ⟨K', h1, h2⟩ := ZFSet.mem_sUnion.mp h
      exact (hr h1).1.2 h2
  · have hp' := pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hp)
    exact captured_mono (hfs _ _ hp') fun q hq ↦ ZFSet.mem_union.mpr
      (.inr (ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨p, hp'⟩, hq⟩))

/-- Above every node of a Souslin tree there is a node at which infinitely many steps can be
made. -/
theorem IsBinarySouslinTreeIn.exists_chain (hS : S ∈ N) (hT : IsBinarySouslinTreeIn N S)
    (hY : Y ∈ N) (hd : Definable3 N Step)
    (hm : ∀ p x y q, x ⊆ y → y ∈ S → Step p x q → Step p y q)
    (hex : ∀ p ∈ Y, ∀ y ∈ S, ∃ x ∈ S, y ⊆ x ∧ ∃ q ∈ Y, Step p x q) (hp : p₀ ∈ Y)
    (hx : x₀ ∈ S) :
    ∃ x ∈ S, x₀ ⊆ x ∧ ∃ f ∈ funsIn N ZFSet.omega Y, apply f ∅ = p₀ ∧
      ∀ n : ℕ, Step (apply f (zfNat n)) x (apply f (zfNat (n + 1))) := by
  have hTr : IsTransitiveClass N := trans
  let E := ZFSet.sep (IsCountableIn N) (powersetIn N Y)
  have hE : E ∈ N := sep_mem_of_definable (definable1_isCountableIn) (powersetIn_mem hY)
  have hmE {K} : K ∈ E ↔ (K ∈ N ∧ K ⊆ Y) ∧ IsCountableIn N K := by
    rw [ZFSet.mem_sep, mem_powersetIn hY]
  have hs : ({p₀} : ZFSet.{u}) ∈ E := hmE.mpr ⟨⟨singleton_mem (trans hY hp), fun _ h ↦
    ZFSet.mem_singleton.mp h ▸ hp⟩, isCountableIn_singleton (trans hY hp)⟩
  obtain ⟨g, hg, hg0, hgs⟩ := exists_omega_chain_of_step hE hs
    (Step := fun _ K K' ↦ K ⊆ K' ∧ ∀ p ∈ K, Captured N S Step p K')
    (((PureDelta0.subset 1 2).toDefinablePred.and (DefinablePred.ball hTr 1
      ((definable_captured hS hd).reindex (fun | 0 => 0 | _ => 3)))).of_iff fun _ _ ↦ Iff.rfl)
    fun _ _ K hK ↦
      let ⟨⟨h1, h2⟩, h3⟩ := hmE.mp hK
      let ⟨K', h4, h5, h6, h7, h8⟩ := exists_captured_set hS hT hY hd hm hex h1 h2 h3
      ⟨K', hmE.mpr ⟨⟨h4, h5⟩, h6⟩, h7, h8⟩
  obtain ⟨hgN, hgf⟩ := (mem_funsIn omega_mem hE).mp hg
  have hgi := isFunction_of_isFunc hgf
  have hr {K} (h : K ∈ ran g) : (K ∈ N ∧ K ⊆ Y) ∧ IsCountableIn N K := by
    obtain ⟨p, hp⟩ := mem_ran.mp h
    exact hmE.mp (ZFSet.pair_mem_prod.mp (hgf.1 hp)).2
  have hgr (n : ℕ) : apply g (zfNat n) ∈ ran g := mem_ran.mpr
    ⟨_, pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ zfNat_mem_omega n)⟩
  let U := ZFSet.sUnion (ran g)
  have hU : U ∈ N := sUnion_mem (ran_mem hgN)
  have hUY : U ⊆ Y := fun q hq ↦
    let ⟨_, h1, h2⟩ := ZFSet.mem_sUnion.mp hq
    (hr h1).1.2 h2
  have hUc : IsCountableIn N U := isCountableIn_sUnion_of_isCountableIn (ran_mem hgN)
    (countable_ran_of_isFunction hgN hgi
      ((dom_eq_of_isFunc hgf).symm ▸ isCountableIn_omega)) fun _ h ↦ (hr h).2
  have hcap : ∀ p ∈ U, Captured N S Step p U := fun p hp ↦ by
    obtain ⟨K, h1, h2⟩ := ZFSet.mem_sUnion.mp hp
    obtain ⟨n, hn⟩ := mem_ran.mp h1
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hgf.1 hn)).1
    obtain rfl := apply_eq_of_mem hgi hn
    exact captured_mono ((hgs n).2 p h2) fun q hq ↦ ZFSet.mem_sUnion.mpr ⟨_, hgr (n + 1), hq⟩
  obtain ⟨x, hxS, hxx, hall⟩ := hT.exists_common hS hU hUc
    (P := fun p x ↦ ∃ q ∈ U, Step p x q)
    ((DefinablePred.bex_const hTr hU (hd.reindex (fun | 0 => 1 | 1 => 2 | _ => 0))).of_iff
      fun _ _ ↦ Iff.rfl)
    (fun p _ y _ z hz hyz ⟨q, hq, h⟩ ↦ ⟨q, hq, hm _ _ _ _ hyz hz h⟩)
    (fun p hp x hx ↦ by
      obtain ⟨γ, hγ, h⟩ := hcap p hp
      have ho := isOrdinal_aleph1In (M := N)
      obtain ⟨z, hz, hdz, hxz⟩ := hT.2.2.2.2.1 x hx (γ ∪ dom x)
        (union_mem_of_isOrdinal ho hγ (hT.isOrdinal_dom hx))
          fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
      exact ⟨z, hz, hxz, h z hz fun _ h ↦ hdz.symm ▸ ZFSet.mem_union.mpr (.inl h)⟩) hx
  have hpU : p₀ ∈ U := ZFSet.mem_sUnion.mpr ⟨_, hgr 0, by
    change p₀ ∈ apply g ∅
    rw [hg0]
    exact ZFSet.mem_singleton.mpr rfl⟩
  obtain ⟨f, hf, hf0, hfs⟩ := exists_omega_chain_of_step hU hpU
    (Step := fun _ p q ↦ Step p x q)
    (((hd.reindex (fun | 0 => 2 | 1 => 0 | _ => 3)).spec (trans hS hxS)).of_iff
      fun _ _ ↦ Iff.rfl) fun _ _ p hp ↦ hall p hp
  obtain ⟨hfN, hff⟩ := (mem_funsIn omega_mem hU).mp hf
  refine ⟨x, hxS, hxx, f, (mem_funsIn omega_mem hY).mpr ⟨hfN, ?_⟩, hf0, hfs⟩
  exact ⟨fun z hz ↦ by
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hUY hb⟩, hff.2⟩

end TopologyByExample.Forcing
