/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OpenColouringRow.ColourPair
import Mathlib.Data.Set.Finite.Lattice
import TopologyByExample.Forcing.Examples.MartinAxiomConsequences
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.SouslinPair.Coherent
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import TopologyByExample.Forcing.OpenColouringRow.SquareChains
import TopologyByExample.Forcing.CoherentTree.Poset
import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.CohenSymmetry.Finite

/-!
# Souslin trees and colour pairs

The conditions of a colouring poset are finite relations between ordinals and colours. So two
conditions are described by one condition, with disjoint sets of colours for the two, and the
square of a ccc colouring poset is ccc (`square_hasCCC`). Hence the colouring posets of a colour
pair add no uncountable chains to a Souslin tree, and the poset which specialises the tree has ccc
products with them. If all posets with ccc products have filters for `ℵ₁` dense sets then there is
no Souslin tree (`IsColourPair.not_existsBinarySouslinTreeIn`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.KeptPair

open TransitiveModel CoherentTree

section Square

variable {N : Set ZFSet.{u}} [TransitiveModel N] {X D j p q p' q' r r' : ZFSet.{u}}

/-- The element `z` of `X × ω` describes an element of `p` or of `q`. -/
private def Codes (X j p q z : ZFSet.{u}) : Prop :=
  ∃ x ∈ X, ∃ n ∈ (ZFSet.omega : ZFSet.{u}), ∃ m ∈ (ZFSet.omega : ZFSet.{u}), z = ZFSet.pair x m ∧
    ((ZFSet.pair (ZFSet.pair n ∅) m ∈ j ∧ ZFSet.pair x n ∈ p) ∨
      (ZFSet.pair (ZFSet.pair n {∅}) m ∈ j ∧ ZFSet.pair x n ∈ q))

/-- The relation `r` describes `p` and `q`. -/
private def Splits (X j p q r : ZFSet.{u}) : Prop :=
  ∀ z ∈ ZFSet.prod X ZFSet.omega, z ∈ r ↔ Codes X j p q z

private theorem finite_part (hj : ZFSet.IsFunc (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega j)
    (hp : {z | z ∈ p}.Finite) (i : ZFSet.{u}) :
    {z | ∃ x n m, z = ZFSet.pair x m ∧ ZFSet.pair (ZFSet.pair n i) m ∈ j ∧
      ZFSet.pair x n ∈ p}.Finite := by
  have h1 (w : ZFSet.{u}) : {z | ∃ x n m, z = ZFSet.pair x m ∧
      ZFSet.pair (ZFSet.pair n i) m ∈ j ∧ ZFSet.pair x n = w}.Finite := by
    refine Set.Subsingleton.finite ?_
    rintro _ ⟨x, n, m, rfl, h, rfl⟩ _ ⟨x', n', m', rfl, h', he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [(isFunction_of_isFunc hj).2 _ _ _ h h']
  refine (Set.Finite.biUnion hp fun w _ ↦ h1 w).subset ?_
  rintro _ ⟨x, n, m, rfl, h, h'⟩
  exact Set.mem_biUnion (show ZFSet.pair x n ∈ {z | z ∈ p} from h') ⟨x, n, m, rfl, h, rfl⟩

private theorem exists_splits (hX : X ∈ N) (hj : j ∈ N)
    (hji : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega j)
    (hp : p ∈ colourConditions N X D) (hq : q ∈ colourConditions N X D) :
    ∃ r ∈ colourConditions N X D, Splits X j p q r := by
  have hw : (ZFSet.omega : ZFSet.{u}) ∈ N := omega_mem
  have hY := prod_mem hX hw
  obtain ⟨hpN, hpX, hpf, hpc⟩ := (mem_colourConditions hX).mp hp
  obtain ⟨hqN, hqX, hqf, hqc⟩ := (mem_colourConditions hX).mp hq
  have h0 := empty_mem N
  have h1 := singleton_mem h0
  have hne : (∅ : ZFSet.{u}) ≠ {∅} := fun h ↦
    ZFSet.notMem_empty (∅ : ZFSet.{u}) (h.symm.subset (ZFSet.mem_singleton.mpr rfl))
  generalize hi : ({∅} : ZFSet.{u}) = i at *
  have hr : ZFSet.sep (Codes X j p q) (ZFSet.prod X ZFSet.omega) ∈ N := by
    refine sep_mem_of_definable ?_ hY
    unfold Codes
    rw [hi]
    zfdef
  refine ⟨_, (mem_colourConditions hX).mpr ⟨hr, ZFSet.sep_subset, CohenSymmetry.finite_in hr
    (((finite_part hji.1 (CohenSymmetry.finite_out hpf) ∅).union
      (finite_part hji.1 (CohenSymmetry.finite_out hqf) i)).subset fun z hz ↦ ?_),
        fun a ha b hb hab ↦ ?_⟩, fun z hz ↦ by simp [ZFSet.mem_sep, hz]⟩
  · obtain ⟨-, x, -, n, -, m, -, rfl, h | h⟩ := ZFSet.mem_sep.mp hz
    · exact .inl ⟨x, n, m, rfl, h⟩
    · exact .inr ⟨x, n, m, rfl, hi ▸ h⟩
  · obtain ⟨x, hx, y, hy, m, hm, rfl, rfl, hD⟩ := mem_colourOrder.mp hab
    obtain ⟨-, x', -, n, hn, m₁, -, he, h⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨-, y', -, n', hn', m₂, -, he, h'⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [hi] at h h'
    have key {a b : ZFSet.{u}} (h1 : ZFSet.pair (ZFSet.pair n a) m ∈ j)
        (h2 : ZFSet.pair (ZFSet.pair n' b) m ∈ j) : n = n' ∧ a = b :=
      ZFSet.pair_inj.mp (hji.2 _ (ZFSet.pair_mem_prod.mp (hji.1.1 h1)).1 _
        (ZFSet.pair_mem_prod.mp (hji.1.1 h2)).1 _ hm h1 h2)
    rcases h with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rcases h' with ⟨h3, h4⟩ | ⟨h3, h4⟩ <;>
      obtain ⟨rfl, he⟩ := key h1 h3
    · exact hpc _ h2 _ h4 (mem_colourOrder.mpr ⟨x, hx, y, hy, _, hn, rfl, rfl, hD⟩)
    · exact hne he
    · exact hne he.symm
    · exact hqc _ h2 _ h4 (mem_colourOrder.mpr ⟨x, hx, y, hy, _, hn, rfl, rfl, hD⟩)

/-- A part of a condition with fixed second digit of the colours is a condition. -/
private theorem exists_part (hX : X ∈ N) (hj : j ∈ N)
    (hji : IsInjection (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega j)
    {t i : ZFSet.{u}} (hi : i ∈ (ZFSet.omega : ZFSet.{u})) (ht : t ∈ colourConditions N X D) :
    ∃ s ∈ colourConditions N X D, ∀ x ∈ X, ∀ n ∈ (ZFSet.omega : ZFSet.{u}),
      ∀ m ∈ (ZFSet.omega : ZFSet.{u}), ZFSet.pair (ZFSet.pair n i) m ∈ j → ZFSet.pair x m ∈ t →
        ZFSet.pair x n ∈ s := by
  have hw : (ZFSet.omega : ZFSet.{u}) ∈ N := omega_mem
  have hY := prod_mem hX hw
  have hiN := trans hw hi
  obtain ⟨htN, htX, htf, htc⟩ := (mem_colourConditions hX).mp ht
  let s := ZFSet.sep (fun z ↦ ∃ x ∈ X, ∃ n ∈ (ZFSet.omega : ZFSet.{u}),
    ∃ m ∈ (ZFSet.omega : ZFSet.{u}), z = ZFSet.pair x n ∧ ZFSet.pair (ZFSet.pair n i) m ∈ j ∧
      ZFSet.pair x m ∈ t) (ZFSet.prod X ZFSet.omega)
  have hs : s ∈ N := sep_mem_of_definable (by zfdef) hY
  have h1 (w : ZFSet.{u}) : {z | ∃ x n m, z = ZFSet.pair x n ∧ n ∈ (ZFSet.omega : ZFSet.{u}) ∧
      m ∈ (ZFSet.omega : ZFSet.{u}) ∧ ZFSet.pair (ZFSet.pair n i) m ∈ j ∧
        ZFSet.pair x m = w}.Finite := by
    refine Set.Subsingleton.finite ?_
    rintro _ ⟨x, n, m, rfl, hn, hm, h, rfl⟩ _ ⟨x', n', m', rfl, hn', -, h', he⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [(ZFSet.pair_inj.mp (hji.2 _ (ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩) _
      (ZFSet.pair_mem_prod.mpr ⟨hn', hi⟩) _ hm h h')).1]
  refine ⟨s, (mem_colourConditions hX).mpr ⟨hs, ZFSet.sep_subset, CohenSymmetry.finite_in hs
    ((Set.Finite.biUnion (CohenSymmetry.finite_out htf) fun w _ ↦ h1 w).subset fun z hz ↦ ?_),
      fun a ha b hb hab ↦ ?_⟩, fun x hx n hn m hm h h' ↦ ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩, x, hx, n, hn, m, hm, rfl, h, h'⟩⟩
  · obtain ⟨-, x, -, n, hn, m, hm, rfl, h, h'⟩ := ZFSet.mem_sep.mp hz
    exact Set.mem_biUnion (show ZFSet.pair x m ∈ {z | z ∈ t} from h')
      ⟨x, n, m, rfl, hn, hm, h, rfl⟩
  · obtain ⟨x, hx, y, hy, n, hn, rfl, rfl, hD⟩ := mem_colourOrder.mp hab
    obtain ⟨-, x', -, n₁, -, m, hm, he, h1, h2⟩ := ZFSet.mem_sep.mp ha
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨-, y', -, n₂, -, m', -, he, h3, h4⟩ := ZFSet.mem_sep.mp hb
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain rfl := (isFunction_of_isFunc hji.1).2 _ _ _ h1 h3
    exact htc _ h2 _ h4 (mem_colourOrder.mpr ⟨x, hx, y, hy, _, hm, rfl, rfl, hD⟩)

/-- The square of a ccc colouring poset is ccc. -/
theorem square_hasCCC {hX : X ∈ N} {hD : D ∈ N} (h : HasCCC N (colourPoset N X D hX hD)) :
    HasCCC N (b3ProdPoset (colourPoset N X D hX hD) (colourPoset N X D hX hD)) := by
  intro A hA hanti
  have hw : (ZFSet.omega : ZFSet.{u}) ∈ N := omega_mem
  obtain ⟨j, hj, hji⟩ : HasInjectionIn N (ZFSet.prod ZFSet.omega ZFSet.omega) ZFSet.omega :=
    isCountableIn_prod hw hw isCountableIn_omega isCountableIn_omega
  let P := colourConditions N X D
  have hP : P ∈ N := colourConditions_mem hX hD
  have h0 := empty_mem N
  have h1 := singleton_mem h0
  have h0w : (∅ : ZFSet.{u}) ∈ ZFSet.omega := ZFSet.omega_zero
  have h1w : ({∅} : ZFSet.{u}) ∈ ZFSet.omega := by
    have := ZFSet.omega_succ h0w
    rwa [show insert (∅ : ZFSet.{u}) ∅ = {∅} from ZFSet.ext fun z ↦ by simp] at this
  have hA' {a : ZFSet.{u}} (ha : a ∈ A) : ∃ p ∈ P, ∃ q ∈ P, a = ZFSet.pair p q :=
    ZFSet.mem_prod.mp (hanti.1 ha)
  let R (a r : ZFSet.{u}) : Prop := ∃ p ∈ P, ∃ q ∈ P, a = ZFSet.pair p q ∧ Splits X j p q r
  have hY := prod_mem hX hw
  have hR : Definable2 N R := by
    unfold R Splits Codes
    generalize ({∅} : ZFSet.{u}) = i at *
    generalize ZFSet.prod X ZFSet.omega = Y at *
    zfdef
  -- pairs with compatible descriptions are compatible
  have key {a a' r r' : ZFSet.{u}} (ha : a ∈ A) (ha' : a' ∈ A) (hr : r ∈ P) (hr' : r' ∈ P)
      (h : R a r) (h' : R a' r') (hc : (colourPoset N X D hX hD).Compat r r') : a = a' := by
    by_contra hne
    refine hanti.2 a ha a' ha' hne ?_
    obtain ⟨p, hp, q, hq, rfl, hs⟩ := h
    obtain ⟨p', hp', q', hq', rfl, hs'⟩ := h'
    obtain ⟨t, ht, hrt, hrt'⟩ := hc
    have hrt := (colourPoset_le_iff.mp hrt).2.2
    have hrt' := (colourPoset_le_iff.mp hrt').2.2
    have aux {s : ZFSet.{u}} (hs : s ∈ P) {z : ZFSet.{u}} (hz : z ∈ s) :
        ∃ x ∈ X, ∃ n ∈ (ZFSet.omega : ZFSet.{u}), z = ZFSet.pair x n :=
      ZFSet.mem_prod.mp (((mem_colourConditions hX).mp hs).2.1 hz)
    have val {n i : ZFSet.{u}} (hn : n ∈ (ZFSet.omega : ZFSet.{u}))
        (hi : i ∈ (ZFSet.omega : ZFSet.{u})) : ∃ m ∈ (ZFSet.omega : ZFSet.{u}),
          ZFSet.pair (ZFSet.pair n i) m ∈ j := by
      obtain ⟨m, hm, -⟩ := hji.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hn, hi⟩)
      exact ⟨m, (ZFSet.pair_mem_prod.mp (hji.1.1 hm)).2, hm⟩
    refine (b3ProdPoset_compat_iff hp hq hp' hq').mpr ⟨?_, ?_⟩
    · obtain ⟨s, hs1, hst⟩ := exists_part hX hj hji h0w ht
      have hsub {p q r : ZFSet.{u}} (hp : p ∈ P) (hs : Splits X j p q r) (hrt : r ⊆ t) :
          p ⊆ s := fun z hz ↦ by
        obtain ⟨x, hx, n, hn, rfl⟩ := aux hp hz
        obtain ⟨m, hm, hnm⟩ := val hn h0w
        exact hst x hx n hn m hm hnm (hrt ((hs _ (ZFSet.pair_mem_prod.mpr ⟨hx, hm⟩)).mpr
          ⟨x, hx, n, hn, m, hm, rfl, .inl ⟨hnm, hz⟩⟩))
      exact ⟨s, hs1, colourPoset_le_iff.mpr ⟨hs1, hp, hsub hp hs hrt⟩,
        colourPoset_le_iff.mpr ⟨hs1, hp', hsub hp' hs' hrt'⟩⟩
    · obtain ⟨s, hs1, hst⟩ := exists_part hX hj hji h1w ht
      have hsub {p q r : ZFSet.{u}} (hq : q ∈ P) (hs : Splits X j p q r) (hrt : r ⊆ t) :
          q ⊆ s := fun z hz ↦ by
        obtain ⟨x, hx, n, hn, rfl⟩ := aux hq hz
        obtain ⟨m, hm, hnm⟩ := val hn h1w
        exact hst x hx n hn m hm hnm (hrt ((hs _ (ZFSet.pair_mem_prod.mpr ⟨hx, hm⟩)).mpr
          ⟨x, hx, n, hn, m, hm, rfl, .inr ⟨hnm, hz⟩⟩))
      exact ⟨s, hs1, colourPoset_le_iff.mpr ⟨hs1, hq, hsub hq hs hrt⟩,
        colourPoset_le_iff.mpr ⟨hs1, hq', hsub hq' hs' hrt'⟩⟩
  -- one description for each pair
  obtain ⟨f, hf, hff, hfR⟩ := exists_selector_of_definable (M := N) (P := R) hA hP hR
    fun a ha ↦ by
      obtain ⟨p, hp, q, hq, rfl⟩ := hA' ha
      obtain ⟨r, hr, h⟩ := exists_splits hX hj hji hp hq
      exact ⟨r, hr, p, hp, q, hq, rfl, h⟩
  let B := ZFSet.sep (fun r ↦ ∃ a ∈ A, ZFSet.pair a r ∈ f) P
  have hB : B ∈ N := sep_mem_of_definable (by zfdef) hP
  have hfm {a r : ZFSet.{u}} (h : ZFSet.pair a r ∈ f) : r ∈ P :=
    (ZFSet.pair_mem_prod.mp (hff.1 h)).2
  have hfr {a r : ZFSet.{u}} (ha : a ∈ A) (h : ZFSet.pair a r ∈ f) : R a r :=
    apply_eq_of_mem (isFunction_of_isFunc hff) h ▸ hfR a ha
  have hBc : IsCountableIn N B := by
    refine h B hB ⟨ZFSet.sep_subset, fun r hr r' hr' hne hc ↦ hne ?_⟩
    obtain ⟨hr, a, ha, har⟩ := ZFSet.mem_sep.mp hr
    obtain ⟨hr', a', ha', har'⟩ := ZFSet.mem_sep.mp hr'
    obtain rfl := key ha ha' hr hr' (hfr ha har) (hfr ha' har') hc
    exact (isFunction_of_isFunc hff).2 _ _ _ har har'
  refine SouslinPair.countable_of_relation hA hB hBc (R := fun a r ↦ ZFSet.pair a r ∈ f)
    (by zfdef) (fun a ha ↦ ?_) fun a ha a' ha' r hr h h' ↦
      key ha ha' (hfm h) (hfm h') (hfr ha h) (hfr ha' h')
        ⟨r, hfm h, ForcingPoset.le_refl _ r (hfm h), ForcingPoset.le_refl _ r (hfm h)⟩
  obtain ⟨r, hr, -⟩ := hff.2 a ha
  exact ⟨r, ZFSet.mem_sep.mpr ⟨hfm hr, a, ha, hr⟩, hr⟩

end Square

/-- A Souslin tree is uncountable. -/
private theorem not_countable_tree {N : Set ZFSet.{u}} [TransitiveModel N] {T : ZFSet.{u}}
    (hTN : T ∈ N) (hT : IsBinarySouslinTreeIn N T) : ¬ IsCountableIn N T := by
  intro hc
  have hO := aleph1In_mem (M := N)
  have h2 : zfNat.{u} 2 ∈ N := trans omega_mem (zfNat_mem_omega 2)
  obtain ⟨α, hα, h⟩ := exists_countable_bound hTN hc
    (R := fun s α ↦ ∀ c ∈ zfNat.{u} 2, ZFSet.pair α c ∉ s) (by zfdef) fun s hs ↦ by
      obtain ⟨α, hα, hf⟩ := hT.1 s hs
      exact ⟨α, hα, fun c _ h ↦ ZFSet.mem_irrefl α (ZFSet.pair_mem_prod.mp (hf.1 h)).1⟩
  obtain ⟨s, hs⟩ := (ZFSet.eq_empty_or_nonempty T).resolve_left hT.2.1
  obtain ⟨β, hβ, hf⟩ := hT.1 s hs
  have ho := isOrdinal_aleph1In (M := N)
  obtain ⟨γ, hγ, h1, h2⟩ : ∃ γ ∈ aleph1In N, α ⊆ γ ∧ β ⊆ γ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hα) (ho.mem hβ) with h | rfl | h
    exacts [⟨β, hβ, (ho.mem hβ).isTransitive _ h, fun _ h ↦ h⟩,
      ⟨_, hα, fun _ h ↦ h, fun _ h ↦ h⟩, ⟨α, hα, fun _ h ↦ h, (ho.mem hα).isTransitive _ h⟩]
  obtain ⟨t, ht, htd, -⟩ := hT.2.2.2.2.1 s hs γ hγ ((dom_eq_of_isFunc hf).symm ▸ h2)
  obtain ⟨δ, hδ, h3⟩ := h t ht
  obtain ⟨c, hc'⟩ := mem_dom.mp (htd.symm ▸ h1 hδ : δ ∈ dom t)
  obtain ⟨γ', -, hf'⟩ := hT.1 t ht
  exact h3 c (ZFSet.pair_mem_prod.mp (hf'.1 hc')).2 hc'

/-- **There are no Souslin trees** in a model with a colour pair in which all posets with ccc
products have filters for `ℵ₁` dense sets. -/
theorem IsColourPair.not_existsBinarySouslinTreeIn {N : CTM.{u}} {D : Bool → ZFSet.{u}}
    (hD : IsColourPair N.carrier D)
    (hF : ∀ Q : ForcingPoset N.carrier, HasInjectionIn N.carrier Q.P (aleph1In N.carrier) →
      (∀ i, HasCCC N.carrier (b3ProdPoset Q (colPoset N.carrier (D i) (hD.mem i)))) →
        HasFilters N.carrier Q) : ¬ ExistsBinarySouslinTreeIn N.carrier := by
  rintro ⟨T, hTN, hT⟩
  have hi := (souslinTree_empty_and_inj hTN hT).2
  obtain ⟨A, hA, hAT, hAu, hfree⟩ := exists_free (hX := hTN) (hD := treeOrder_mem hTN) hi
    (not_countable_tree hTN hT) (fun x h ↦ (mem_treeOrder.mp h).2.2.2 rfl)
      (hF _ (hasInjectionIn_colourPoset hi) fun i ↦ prod_hasCCC_of_thinIn (hD.ccc i) fun H hH ↦
        (thinOrder_extend hTN hT (hD.ccc i) (square_hasCCC (hD.ccc i)) hH).thinIn
          (subset_genericExtension _ hH.one_mem))
  exact hAu (hT.2.2.2.2.2 A hA hAT fun s hs t ht hne hst ↦
    hfree s hs t ht (mem_treeOrder.mpr ⟨hAT hs, hAT ht, hst, hne⟩))

end TopologyByExample.Forcing.KeptPair
