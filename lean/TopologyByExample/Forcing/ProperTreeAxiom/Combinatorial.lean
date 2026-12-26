/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperTreeAxiom.Souslin
import TopologyByExample.Forcing.Examples.PFAImpliesOCA
import TopologyByExample.Forcing.Precaliber.Toolkit
import TopologyByExample.Forcing.Proper.CountableCover
import TopologyByExample.Forcing.Unpredictable.NameRelation

/-!
# Posets which keep a tree, without the forcing relation

Let `W` be a Souslin tree. A set `A` of pairs of a condition and a node such that nodes with
compatible conditions are equal or incomparable is a name for an antichain of `W`. A poset *keeps*
`W` if for every such set, every condition has an extension `q` and a countable set of nodes
containing all nodes which `A` pairs with conditions compatible with `q`.

For proper posets this holds if and only if `W` is a Souslin tree in all generic extensions. So the
proper forcing axiom for posets keeping a Souslin tree is a statement about posets which does not
mention the forcing relation.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel CccPrecaliber

/-- The conditions `p` and `q` have a common extension. -/
def CompatIn (P le p q : ZFSet.{u}) : Prop :=
  ∃ r ∈ P, ZFSet.pair r p ∈ le ∧ ZFSet.pair r q ∈ le

/-- The set `A` of pairs of a condition and a node is a name for an antichain of `W`. -/
def IsAntichainTable (P le W A : ZFSet.{u}) : Prop :=
  A ⊆ ZFSet.prod P W ∧ ∀ p ∈ P, ∀ q ∈ P, ∀ s ∈ W, ∀ t ∈ W, ZFSet.pair p s ∈ A →
    ZFSet.pair q t ∈ A → CompatIn P le p q → s ≠ t → ¬ s ⊆ t

/-- The poset keeps the tree `W`: below every condition, the antichain given by a table has a
countable bound. -/
def KeepsTreeIn (N : Set ZFSet.{u}) (P le W : ZFSet.{u}) : Prop :=
  ∀ A ∈ N, IsAntichainTable P le W A → ∀ p ∈ P, ∃ q ∈ P, ZFSet.pair q p ∈ le ∧
    ∃ C ∈ N, IsCountableIn N C ∧
      ∀ r ∈ P, ∀ s ∈ W, ZFSet.pair r s ∈ A → CompatIn P le r q → s ∈ C

/-- **The proper forcing axiom for some Souslin tree.** There is a Souslin tree `W` such that every
proper poset which keeps `W` has filters meeting any `ℵ₁` dense sets. -/
def ProperTreePrincipleIn (N : Set ZFSet.{u}) [TransitiveModel N] : Prop :=
  ∃ W ∈ N, IsBinarySouslinTreeIn N W ∧ ∀ Q : ForcingPoset N, IsProperIn N Q →
    KeepsTreeIn N Q.P Q.le W → HasFiltersIn N Q

variable {N : CTM.{u}} {Q : ForcingPoset N.carrier} {W : ZFSet.{u}}

/-- In generic extensions by a proper poset which keeps a Souslin tree, the tree is Souslin. -/
theorem KeepsTreeIn.souslin (h : KeepsTreeIn N.carrier Q.P Q.le W) (hQ : IsProperIn N.carrier Q)
    (hW : W ∈ N.carrier) (hT : IsBinarySouslinTreeIn N.carrier W) {H : Set ZFSet.{u}}
    (hH : IsGeneric Q H) : IsBinarySouslinTreeIn (N.extend Q hH).carrier W := by
  have h1 : aleph1In (N.extend Q hH).carrier = aleph1In N.carrier :=
    proper_preserves_aleph1 N Q hQ hH
  have hs : N.carrier ⊆ (N.extend Q hH).carrier := subset_genericExtension Q hH.one_mem
  obtain ⟨h₁, h₂, h₃, h₄, h₅, h₆⟩ := hT
  refine ⟨h1 ▸ h₁, h₂, h₃, h₄, h1 ▸ h₅, fun A hA hAW hanti ↦ ?_⟩
  obtain ⟨τ, hτ, hn, rfl⟩ := hA
  have hle := Q.le_mem
  have hP := Q.P_mem
  -- one condition forces that the name denotes an antichain
  obtain ⟨R, -, hR, hRe⟩ := Unpredictable.exists_name_relation Q
    (T := fun _ a _ c ↦ a ⊆ c ∧ ∀ s ∈ a, ∀ t ∈ a, s ≠ t → ¬ s ⊆ t)
    ((PureDelta0.subset 0 2).and (PureDelta0.ball 0 (PureDelta0.ball 1 ((PureDelta0.eq 1 0).not.imp
      (PureDelta0.subset 1 0).not)))).toPureFormula hW
  obtain ⟨p₀, hp₀, hRp⟩ := hRe H hH τ hτ τ hτ hn hn ⟨hAW, hanti⟩
  have hp₀P := hH.subset hp₀
  have hp₀N := trans hP hp₀P
  have hforced := (hR p₀ hp₀P τ hτ τ hτ hn hn).mp hRp
  have hD : Definable2 N.carrier fun p x ↦ x ∈ W ∧ ForcesMem Q p (check Q.one x) τ :=
    ((definable3_forcesMem_check N Q hW).reindex
      (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n)).spec hτ
  have hmem {K} (hK : IsGeneric Q K) {s} (hs : s ∈ W) :
      s ∈ val K τ ↔ ∃ p ∈ K, ForcesMem Q p (check Q.one s) τ := by
    have := truth_mem hK (check_mem Q.one_mem (trans hW hs)) hτ (isName_check Q.one_mem_P s) hn
    rwa [val_check hK.one_mem] at this
  let D (p x : ZFSet.{u}) := x ∈ W ∧ ForcesMem Q p (check Q.one x) τ
  let B := ZFSet.sep (fun z ↦ ∃ p ∈ Q.P, ∃ s ∈ W, z = ZFSet.pair p s ∧ ZFSet.pair p p₀ ∈ Q.le ∧
    D p s) (ZFSet.prod Q.P W)
  have hB : B ∈ N.carrier := sep_mem_of_definable (by tvdef [hD]) (prod_mem hP hW)
  have hBm {p s} : ZFSet.pair p s ∈ B ↔ p ∈ Q.P ∧ s ∈ W ∧ Q.Le p p₀ ∧
      ForcesMem Q p (check Q.one s) τ := by
    rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
    constructor
    · rintro ⟨⟨hp, hs⟩, p', -, s', -, he, h, h'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hp, hs, h, h'.2⟩
    · rintro ⟨hp, hs, h, h'⟩
      exact ⟨⟨hp, hs⟩, p, hp, s, hs, rfl, h, hs, h'⟩
  have hBt : IsAntichainTable Q.P Q.le W B := by
    refine ⟨ZFSet.sep_subset, fun p hp q hq s hs t ht hps hqt ⟨r, hr, hrp, hrq⟩ hne hst ↦ ?_⟩
    obtain ⟨-, -, hpp, hfp⟩ := hBm.mp hps
    obtain ⟨-, -, -, hfq⟩ := hBm.mp hqt
    obtain ⟨K, hK, hrK⟩ := exists_generic N Q hr
    have hpK := hK.upward hrK hp hrp
    have hqK := hK.upward hrK hq hrq
    exact (hforced K hK (hK.upward hpK hp₀P hpp)).2 s ((hmem hK hs).mpr ⟨p, hpK, hfp⟩) t
      ((hmem hK ht).mpr ⟨q, hqK, hfq⟩) hne hst
  let E := ZFSet.sep (fun q ↦ ∃ C ∈ N.carrier, IsCountableIn N.carrier C ∧ ∀ r ∈ Q.P, ∀ s ∈ W,
    ZFSet.pair r s ∈ B → (∃ u ∈ Q.P, ZFSet.pair u r ∈ Q.le ∧ ZFSet.pair u q ∈ Q.le) → s ∈ C) Q.P
  have hE : E ∈ N.carrier := sep_mem_of_definable (by tvdef) hP
  obtain ⟨q, hq, hqE⟩ := hH.meets_dense E hE fun p hp ↦ by
    obtain ⟨q, hq, hqp, hC⟩ := h B hB hBt p hp
    exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, hC⟩, hqp⟩
  obtain ⟨-, C, hC, hCc, hCm⟩ := ZFSet.mem_sep.mp hqE
  refine isCountableIn_of_subset (M := (N.extend Q hH).carrier) ⟨τ, hτ, hn, rfl⟩ (hs hC)
    (fun s hsA ↦ ?_) (let ⟨f, hf, hi⟩ := hCc; ⟨f, hs hf, hi⟩)
  have hsW := hAW hsA
  obtain ⟨p, hp, hfp⟩ := (hmem hH hsW).mp hsA
  obtain ⟨p', hp', h1', h2'⟩ := hH.directed hp hp₀
  obtain ⟨u, hu, hup, huq⟩ := hH.directed hp' hq
  exact hCm p' (hH.subset hp') s hsW (hBm.mpr ⟨hH.subset hp', hsW, h2', hfp.mono h1'⟩)
    ⟨u, hH.subset hu, hup, huq⟩

/-- A proper poset keeps a tree which is Souslin in all generic extensions. -/
theorem keepsTreeIn_of_souslin (hQ : IsProperIn N.carrier Q) (hW : W ∈ N.carrier)
    (h : ∀ H (hH : IsGeneric Q H), IsBinarySouslinTreeIn (N.extend Q hH).carrier W) :
    KeepsTreeIn N.carrier Q.P Q.le W := by
  intro A hA ⟨hAs, hAa⟩ p hp
  have hle := Q.le_mem
  have hP := Q.P_mem
  obtain ⟨H, hH, hpH⟩ := exists_generic N Q hp
  have hs : N.carrier ⊆ (N.extend Q hH).carrier := subset_genericExtension Q hH.one_mem
  have hWH := hs hW
  have hAH := hs hA
  have hg : genericSet Q H ∈ (N.extend Q hH).carrier :=
    genericSet_mem_genericExtension Q hH.toIsFilter
  let B := ZFSet.sep (fun s ↦ ∃ r ∈ genericSet Q H, ZFSet.pair r s ∈ A) W
  have hB : B ∈ (N.extend Q hH).carrier := sep_mem_of_definable (by tvdef) hWH
  have hgm {r} : r ∈ genericSet Q H ↔ r ∈ H := mem_genericSet fun _ h ↦ hH.subset h
  have hc := (h H hH).2.2.2.2.2 B hB ZFSet.sep_subset fun s hs t ht hne ↦ by
    obtain ⟨hs, r, hr, hrs⟩ := ZFSet.mem_sep.mp hs
    obtain ⟨ht, r', hr', hrt⟩ := ZFSet.mem_sep.mp ht
    obtain ⟨u, hu, hur, hur'⟩ := hH.directed (hgm.mp hr) (hgm.mp hr')
    exact hAa r (hH.subset (hgm.mp hr)) r' (hH.subset (hgm.mp hr')) s hs t ht hrs hrt
      ⟨u, hH.subset hu, hur, hur'⟩ hne
  obtain ⟨C, hC, hCc, hBC⟩ := proper_countable_cover N Q hQ hH hW hB ZFSet.sep_subset hc
  -- the conditions which give a node outside the countable set
  let E := ZFSet.sep (fun u ↦ ∃ r ∈ Q.P, ∃ s ∈ W, ZFSet.pair r s ∈ A ∧ ZFSet.pair u r ∈ Q.le ∧
    s ∉ C) Q.P
  have hE : E ∈ N.carrier := sep_mem_of_definable (by tvdef) hP
  let D := ZFSet.sep (fun q ↦ q ∈ E ∨ ∀ u ∈ E, ZFSet.pair u q ∉ Q.le) Q.P
  have hD : D ∈ N.carrier := sep_mem_of_definable (by tvdef) hP
  obtain ⟨q, hq, hqD⟩ := hH.meets_dense D hD fun q hq ↦ by
    by_cases hu : ∃ u ∈ E, ZFSet.pair u q ∈ Q.le
    · obtain ⟨u, hu, huq⟩ := hu
      exact ⟨u, ZFSet.mem_sep.mpr ⟨(ZFSet.mem_sep.mp hu).1, Or.inl hu⟩, huq⟩
    · push Not at hu
      exact ⟨q, ZFSet.mem_sep.mpr ⟨hq, Or.inr hu⟩, Q.le_refl q hq⟩
  have hqE := (ZFSet.mem_sep.mp hqD).2.resolve_left fun hqE ↦ by
    obtain ⟨-, r, hr, s, hs, hrs, hqr, hsC⟩ := ZFSet.mem_sep.mp hqE
    exact hsC (hBC (ZFSet.mem_sep.mpr ⟨hs, r, hgm.mpr (hH.upward hq hr hqr), hrs⟩))
  obtain ⟨q', hq', hq'q, hq'p⟩ := hH.directed hq hpH
  refine ⟨q', hH.subset hq', hq'p, C, hC, hCc, fun r hr s hs hrs ⟨u, hu, hur, huq⟩ ↦ ?_⟩
  by_contra hsC
  exact hqE u (ZFSet.mem_sep.mpr ⟨hu, r, hr, s, hs, hrs, hur, hsC⟩) (Q.le_trans huq hq'q)

/-- **The two readings agree.** A proper poset keeps a Souslin tree if and only if the tree is
Souslin in all generic extensions. -/
theorem keepsTreeIn_iff (hQ : IsProperIn N.carrier Q) (hW : W ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier W) : KeepsTreeIn N.carrier Q.P Q.le W ↔
      ∀ H (hH : IsGeneric Q H), IsBinarySouslinTreeIn (N.extend Q hH).carrier W :=
  ⟨fun h _ hH ↦ h.souslin hQ hW hT hH, keepsTreeIn_of_souslin hQ hW⟩

/-- The two forms of the axiom agree in countable transitive models. -/
theorem properTreePrincipleIn_iff :
    ProperTreePrincipleIn N.carrier ↔ ∃ W, ProperTreeAxiomIn W N.carrier := by
  constructor
  · rintro ⟨W, hW, hT, h⟩
    refine ⟨W, hW, hT, fun Q hQ hk ↦ h Q hQ (keepsTreeIn_of_souslin hQ hW fun H hH ↦ ?_)⟩
    exact (holds_souslinF_iff (N := (N.extend Q hH).carrier)
      (subset_genericExtension _ hH.one_mem hW)).mp ((forcesAt_iff N Q hW).mp hk H hH)
  · rintro ⟨W, h⟩
    exact ⟨W, h.1, h.2.1, fun Q hQ hk ↦ h.hasFiltersIn Q hQ fun _ hH ↦ hk.souslin hQ h.1 h.2.1 hH⟩

end TopologyByExample.Forcing
