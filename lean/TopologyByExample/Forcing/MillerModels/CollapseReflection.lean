/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PowerCollapse.Collapse
import TopologyByExample.Forcing.Internal.HTheta
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer027
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.PartitionForcing.Hereditary
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.SouslinExtension.Basic

/-!
# Reflecting sets of size `ℵ₂` below the collapse

Force with the partial functions of size at most `ℵ₁` from `ω₂` to a set `A`. Let `H` be a set in
the extension, contained in a set `Z` of the ground model, which contains a witness for each of
`ℵ₂` requirements. Below a suitable condition build a sequence of conditions of length `ω₂` which
decides, one after the other, a witness for each requirement. The set `B` of the elements which
some condition of the sequence puts into `H` lies in the ground model, and it contains a witness for
each requirement. By the regularity of `ω₂` a subset of `B` of size at most `ℵ₁` is put into `H` by
a single condition. So if every such `B` in the ground model has a subset of size at most `ℵ₁` with
a given property, then so has `H`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PartitionForcing

section Ground

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A q δ c : ZFSet.{u}}

/-- Increasing sequences of conditions whose length has size at most `ℵ₁` have upper bounds. -/
private theorem exists_bound_small (hA : A ∈ M) (hδ : δ ∈ M) (ho : ZFSet.IsOrdinal δ)
    (h1 : HasInjectionIn M δ (aleph1In M)) (hc : c ∈ M) (hcf : ZFSet.IsFunc δ (collapseConds M A) c)
    (hq : q ∈ collapseConds M A) (hqc : ∀ η ∈ δ, q ⊆ apply c η)
    (hm : ∀ η ∈ δ, ∀ ζ ∈ η, apply c ζ ⊆ apply c η) :
    ∃ p ∈ collapseConds M A, q ⊆ p ∧ ∀ η ∈ δ, apply c η ⊆ p := by
  by_cases h0 : ∃ η, η ∈ δ
  swap
  · exact ⟨q, hq, fun _ h ↦ h, fun η hη ↦ (h0 ⟨η, hη⟩).elim⟩
  obtain ⟨η₀, hη₀⟩ := h0
  have hsub {η : ZFSet.{u}} (hη : η ∈ δ) : apply c η ⊆ ZFSet.sUnion (ran c) := fun x hx ↦
    ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨η, pair_apply hcf hη⟩, hx⟩
  have hinv {x : ZFSet.{u}} (hx : x ∈ ZFSet.sUnion (ran c)) : ∃ η ∈ δ, x ∈ apply c η := by
    obtain ⟨u, hu, hx⟩ := ZFSet.mem_sUnion.mp hx
    obtain ⟨η, hη⟩ := mem_ran.mp hu
    exact ⟨η, (ZFSet.pair_mem_prod.mp (hcf.1 hη)).1,
      (apply_eq_of_mem (isFunction_of_isFunc hcf) hη).symm ▸ hx⟩
  have hC {η : ZFSet.{u}} (hη : η ∈ δ) := (mem_collapseConds hA).mp (apply_mem_codomain hcf hη)
  refine ⟨ZFSet.sUnion (ran c), (mem_collapseConds hA).mpr ⟨sUnion_mem (ran_mem hc), fun x hx ↦ ?_,
    ⟨fun x hx ↦ ?_, fun a b₁ b₂ hb₁ hb₂ ↦ ?_⟩, ?_⟩, fun x hx ↦ hsub hη₀ (hqc _ hη₀ hx),
    fun η hη ↦ hsub hη⟩
  · obtain ⟨η, hη, hx⟩ := hinv hx
    exact (hC hη).2.1 hx
  · obtain ⟨η, hη, hx⟩ := hinv hx
    exact (hC hη).2.2.1.1 x hx
  · obtain ⟨η, hη, h1⟩ := hinv hb₁
    obtain ⟨ζ, hζ, h2⟩ := hinv hb₂
    rcases (ho.mem hη).mem_trichotomous (ho.mem hζ) with h | rfl | h
    · exact (hC hζ).2.2.1.2 a b₁ b₂ (hm ζ hζ η h h1) h2
    · exact (hC hη).2.2.1.2 a b₁ b₂ h1 h2
    · exact (hC hη).2.2.1.2 a b₁ b₂ h1 (hm η hη ζ h h2)
  · exact hasInjectionIn_sUnion_of_indexed_card aleph1In_mem isCardinalIn_aleph1In
      omega_subset_aleph1In hδ h1 hc (isFunction_of_isFunc hcf)
      (dom_eq_of_isFunc hcf) fun η hη ↦ (hC hη).2.2.2

/-- Below any condition there is an increasing sequence of conditions of length `ω₂` whose terms
satisfy `ℵ₂` given properties, if each of them holds densely often below the condition. -/
theorem exists_long_sequence (hA : A ∈ M) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : Definable2 M R) (hq : q ∈ collapseConds M A)
    (hd : ∀ ξ ∈ aleph2In M, ∀ p ∈ collapseConds M A, q ⊆ p →
      ∃ r ∈ collapseConds M A, p ⊆ r ∧ R ξ r) :
    ∃ c ∈ M, ZFSet.IsFunc (aleph2In M) (collapseConds M A) c ∧ (∀ ξ ∈ aleph2In M, q ⊆ apply c ξ) ∧
      (∀ ξ ∈ aleph2In M, ∀ ζ ∈ ξ, apply c ζ ⊆ apply c ξ) ∧
      ∀ ξ ∈ aleph2In M, R ξ (apply c ξ) := by
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hP := collapseConds_mem hA
  have hqM := trans hP hq
  have ho := isOrdinal_aleph2In (M := M)
  let Step (ξ c p : ZFSet.{u}) := q ⊆ p ∧
    (∀ η ∈ ξ, ∀ r ∈ collapseConds M A, ZFSet.pair η r ∈ c → r ⊆ p) ∧ R ξ p
  have hStep : Definable3 M Step := by
    unfold Step
    zfdef [hR]
  have hprev {δ c : ZFSet.{u}} (hcf : ZFSet.IsFunc δ (collapseConds M A) c)
      (hs : ∀ η ∈ δ, Step η (restrict c η) (apply c η)) (hδ : ZFSet.IsOrdinal δ) :
      (∀ η ∈ δ, q ⊆ apply c η) ∧ ∀ η ∈ δ, ∀ ζ ∈ η, apply c ζ ⊆ apply c η := by
    refine ⟨fun η hη ↦ (hs η hη).1, fun η hη ζ hζ ↦ ?_⟩
    have hζδ := hδ.isTransitive _ hη hζ
    exact (hs η hη).2.1 ζ hζ _ (apply_mem_codomain hcf hζδ)
      (pair_mem_restrict.mpr ⟨pair_apply hcf hζδ, hζ⟩)
  obtain ⟨c, hc, hs⟩ := exists_ord_seq_of_step h2 ho hP hq hStep fun ξ hξ c hc hcf hs ↦ by
    obtain ⟨hqc, hcm⟩ := hprev hcf hs (ho.mem hξ)
    obtain ⟨p, hp, hqp, hcp⟩ := exists_bound_small hA (trans h2 hξ) (ho.mem hξ)
      (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hξ) hc hcf hq hqc hcm
    obtain ⟨r, hr, hpr, h⟩ := hd ξ hξ p hp hqp
    exact ⟨r, hr, fun x hx ↦ hpr (hqp hx), fun η hη s _ hηs x hx ↦
      hpr (hcp η hη ((apply_eq_of_mem (isFunction_of_isFunc hcf) hηs).symm ▸ hx)), h⟩
  obtain ⟨hc, hcf⟩ := (mem_funsIn h2 hP).mp hc
  obtain ⟨hqc, hcm⟩ := hprev hcf hs ho
  exact ⟨c, hc, hcf, hqc, hcm, fun ξ hξ ↦ (hs ξ hξ).2.2⟩

end Ground

variable (M : CTM.{u}) {A : ZFSet.{u}} (hA : A ∈ M.carrier) {G : Set ZFSet.{u}}
  (hG : IsGeneric (collapseAleph2Poset M.carrier A hA) G)

include hA hG in
/-- **Reflection below the collapse.** Let `H ⊆ Z` be a set in the extension which contains, for
each member `i` of a set `I` of size at most `ℵ₂`, some `x` with `Φ i x`. Suppose that in the ground
model each subset of `Z` with this property has a subset of size at most `ℵ₁` with the property
`Ψ`. Then `H` has a subset in the ground model of size at most `ℵ₁` with the property `Ψ`. -/
theorem collapseAleph2_reflection {I Z H : ZFSet.{u}} (hI : I ∈ M.carrier) (hZ : Z ∈ M.carrier)
    (hI2 : HasInjectionIn M.carrier I (aleph2In M.carrier))
    {Φ : ZFSet.{u} → ZFSet.{u} → Prop} {Ψ : ZFSet.{u} → Prop} (hΦ : Definable2 M.carrier Φ)
    (hΨ : Definable1 M.carrier Ψ)
    (hH : H ∈ (M.extend (collapseAleph2Poset M.carrier A hA) hG).carrier) (hHZ : H ⊆ Z)
    (hHΦ : ∀ i ∈ I, ∃ x ∈ H, Φ i x)
    (hM : ∀ B ∈ M.carrier, B ⊆ Z → (∀ i ∈ I, ∃ x ∈ B, Φ i x) →
      ∃ K ∈ M.carrier, K ⊆ B ∧ HasInjectionIn M.carrier K (aleph1In M.carrier) ∧ Ψ K) :
    ∃ K ∈ M.carrier, K ⊆ H ∧ HasInjectionIn M.carrier K (aleph1In M.carrier) ∧ Ψ K := by
  let P := collapseAleph2Poset M.carrier A hA
  let C := collapseConds M.carrier A
  have hC : C ∈ M.carrier := collapseConds_mem hA
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have ho2 := isOrdinal_aleph2In (M := M.carrier)
  have hPZ : powersetIn M.carrier Z ∈ M.carrier := powersetIn_mem hZ
  obtain ⟨E, hE, hmono, hHE⟩ := exists_decisions M P hG hH hZ
  have hmono' {p r x : ZFSet.{u}} (hp : p ∈ C) (hr : r ∈ C) (hpr : p ⊆ r)
      (h : ZFSet.pair p x ∈ E) : ZFSet.pair r x ∈ E :=
    hmono p r x ((poset_le_iff hA).mpr ⟨hr, hp, hpr⟩) h
  obtain ⟨e, he, hef, hei⟩ := hI2
  -- Some condition in the generic filter has witnesses below every stronger condition.
  obtain ⟨q₀, hq₀G, hq₀, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ (∀ i ∈ I, ∀ p ∈ C, q ⊆ p → ∃ r ∈ C, p ⊆ r ∧ ∃ x ∈ Z, Φ i x ∧ ZFSet.pair r x ∈ E) ∨
      ∃ i ∈ I, ∀ r ∈ C, q ⊆ r → ¬ ∃ x ∈ Z, Φ i x ∧ ZFSet.pair r x ∈ E)
    (by zfdef [hΦ]) fun q hq _ ↦ by
      by_cases h : ∀ i ∈ I, ∀ p ∈ C, q ⊆ p → ∃ r ∈ C, p ⊆ r ∧ ∃ x ∈ Z, Φ i x ∧ ZFSet.pair r x ∈ E
      · exact ⟨q, hq, P.le_refl q hq, .inl h⟩
      · push Not at h
        obtain ⟨i, hi, p, hp, hqp, h⟩ := h
        exact ⟨p, hp, (poset_le_iff hA).mpr ⟨hp, hq, hqp⟩, .inr ⟨i, hi,
          fun r hr hpr ⟨x, hx, hix, hrx⟩ ↦ h r hr hpr x hx hix hrx⟩⟩
  have hq₀ := hq₀.resolve_right fun ⟨i, hi, h⟩ ↦ by
    obtain ⟨x, hx, hix⟩ := hHΦ i hi
    obtain ⟨p, hp, hpx⟩ := (hHE x (hHZ hx)).mp hx
    obtain ⟨r, -, hrq, hrp⟩ := hG.directed hq₀G hp
    have hrq := (poset_le_iff hA).mp hrq
    exact h r hrq.1 hrq.2.2 ⟨x, hHZ hx, hix, hmono p r x hrp hpx⟩
  obtain ⟨r, hrG, ⟨K, hK, hKr, hK1, hKΨ⟩, -⟩ := hG.meets_definable_denseBelow hq₀G
    (Q := fun r ↦ ∃ K ∈ powersetIn M.carrier Z, (∀ x ∈ K, ZFSet.pair r x ∈ E) ∧
      HasInjectionIn M.carrier K (aleph1In M.carrier) ∧ Ψ K)
    (by zfdef [definable_hasInjectionIn, hΨ]) fun q hq hqq₀ ↦ by
    have hqq₀ := ((poset_le_iff hA).mp hqq₀).2.2
    obtain ⟨c, hc, hcf, hqc, hcm, hcR⟩ := exists_long_sequence hA
      (R := fun ξ r ↦ ∀ i ∈ I, ZFSet.pair i ξ ∈ e → ∃ x ∈ Z, Φ i x ∧ ZFSet.pair r x ∈ E)
      (by zfdef [hΦ]) hq fun ξ _ p hp hqp ↦ by
        by_cases h : ∃ i ∈ I, ZFSet.pair i ξ ∈ e
        · obtain ⟨i, hi, hiξ⟩ := h
          obtain ⟨r, hr, hpr, h⟩ := hq₀ i hi p hp fun x hx ↦ hqp (hqq₀ hx)
          have hξ := (ZFSet.pair_mem_prod.mp (hef.1 hiξ)).2
          exact ⟨r, hr, hpr, fun j hj hjξ ↦ hei i hi j hj ξ hξ hiξ hjξ ▸ h⟩
        · push Not at h
          exact ⟨p, hp, fun _ h ↦ h, fun i hi hiξ ↦ (h i hi hiξ).elim⟩
    let B := ZFSet.sep (fun x ↦ ∃ ξ ∈ aleph2In M.carrier, ∃ p ∈ C, ZFSet.pair ξ p ∈ c ∧
      ZFSet.pair p x ∈ E) Z
    have hB : B ∈ M.carrier := sep_mem_of_definable (by zfdef) hZ
    obtain ⟨K, hK, hKB, hK1, hKΨ⟩ := hM B hB ZFSet.sep_subset fun i hi ↦ by
      have hξ := apply_mem_codomain hef hi
      obtain ⟨x, hx, hix, hxE⟩ := hcR _ hξ i hi (pair_apply hef hi)
      exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, _, hξ, _, apply_mem_codomain hcf hξ, pair_apply hcf hξ, hxE⟩,
        hix⟩
    have hKZ : K ∈ powersetIn M.carrier Z :=
      (mem_powersetIn hZ).mpr ⟨hK, fun x hx ↦ (ZFSet.mem_sep.mp (hKB hx)).1⟩
    by_cases hne : ∃ x, x ∈ K
    swap
    · exact ⟨q, hq, P.le_refl q hq, K, hKZ, fun x hx ↦ (hne ⟨x, hx⟩).elim, hK1, hKΨ⟩
    -- One term of the sequence puts all of `K` into `H`.
    obtain ⟨x₀, hx₀⟩ := hne
    obtain ⟨s, hs, hsf, hss⟩ := hasSurjectionIn_of_hasInjectionIn hK h1 hx₀ hK1
    obtain ⟨f, hf, hff, hfc⟩ := exists_selector_of_definable
      (P := fun η ξ ↦ ∃ x ∈ K, ZFSet.pair η x ∈ s ∧ ∃ p ∈ C, ZFSet.pair ξ p ∈ c ∧
        ZFSet.pair p x ∈ E) h1 h2 (by zfdef) fun η hη ↦ by
          have hx := apply_mem_codomain hsf hη
          obtain ⟨-, ξ, hξ, h⟩ := ZFSet.mem_sep.mp (hKB hx)
          exact ⟨ξ, hξ, _, hx, pair_apply hsf hη, h⟩
    obtain ⟨β, hβ, hβf⟩ := aleph2_regular.2.2 _ aleph1In_mem_aleph2In f hf hff
    have hβC := apply_mem_codomain hcf hβ
    refine ⟨apply c β, hβC, (poset_le_iff hA).mpr ⟨hβC, hq, hqc β hβ⟩, K, hKZ, fun x hx ↦ ?_,
      hK1, hKΨ⟩
    obtain ⟨η, hη, hηx⟩ := hss x hx
    obtain ⟨x', -, hηx', p, hp, hpc, hpE⟩ := hfc η hη
    obtain rfl := (isFunction_of_isFunc hsf).2 η x x' hηx hηx'
    rw [← apply_eq_of_mem (isFunction_of_isFunc hcf) hpc] at hp hpE
    exact hmono' hp hβC (hcm β hβ _ (hβf η hη)) hpE
  obtain ⟨hKM, hKZ⟩ := (mem_powersetIn hZ).mp hK
  exact ⟨K, hKM, fun x hx ↦ (hHE x (hKZ hx)).mpr ⟨r, hrG, hKr x hx⟩, hK1, hKΨ⟩

end TopologyByExample.Forcing
