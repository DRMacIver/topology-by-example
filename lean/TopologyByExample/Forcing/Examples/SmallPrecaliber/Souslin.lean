/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Forcing.Examples.MartinAxiom
public import TopologyByExample.Forcing.Examples.SmallPrecaliber.Sentence
public import TopologyByExample.Forcing.Internal.Functions

/-!
# A Souslin tree refutes the small precaliber principle

If a transitive model `M` has a normal binary Souslin tree `T`, then the small precaliber
principle fails in `M` (`not_smallPrecaliberIn_of_existsBinarySouslinTreeIn`).

The poset is the tree under reverse inclusion and the set `A` is the whole tree. Two compatible
nodes are comparable, so the longer one is their weakest common extension. A set of nodes that
is countable in `M` has its lengths bounded below `ω₁`, so by normality every node has an
extension outside it. Finally a filter is a chain, and a chain that is uncountable in `M` has
nodes of unbounded length, so its union would be a cofinal branch of `T`.

The last step, building the branch from the filter, follows the proof of
`martinAxiomAleph1In_implies_not_existsBinarySouslinTreeIn` in
`TopologyByExample.Forcing.Examples.MartinAxiom` (written by Gemini, Google's AI model, working
under the direction of David R. MacIver).

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A normal binary Souslin tree in `M` refutes the small precaliber principle in `M`. -/
theorem not_smallPrecaliberIn_of_existsBinarySouslinTreeIn (h : ExistsBinarySouslinTreeIn M) :
    ¬ SmallPrecaliberIn M := by
  intro hSPC
  obtain ⟨T, hTM, hT⟩ := h
  have hω1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨hEmptyT, hTInj⟩ := souslinTree_empty_and_inj hTM hT
  let poset := souslinTreePoset M hTM hEmptyT
  have hLeIff : ∀ s t, poset.Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s := fun s t => by
    rw [ForcingPoset.Le]; simp only [poset, souslinTreePoset]
    exact ⟨fun h => let ⟨_, s1, hs1, t1, ht1, hEq, hsub⟩ := ZFSet.mem_sep.mp h
        let ⟨h1, h2⟩ := ZFSet.pair_inj.mp hEq; h1 ▸ h2 ▸ ⟨hs1, ht1, hsub⟩,
      fun ⟨hs, ht, hsub⟩ => ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩,
        s, hs, t, ht, rfl, hsub⟩⟩
  have hCCC : HasCCC M poset := fun A hAM ⟨hASub, hAAnti⟩ =>
    hT.2.2.2.2.2 A hAM hASub fun s hs t ht hne hst =>
      hAAnti s hs t ht hne ⟨t, hASub ht, (hLeIff t s).mpr ⟨hASub ht, hASub hs, hst⟩,
        poset.le_refl t (hASub ht)⟩
  -- two nodes below a common node are comparable
  have hcomp : ∀ s ∈ T, ∀ t ∈ T, ∀ r ∈ T, s ⊆ r → t ⊆ r → s ⊆ t ∨ t ⊆ s := by
    intro s hs t ht r hr hsr htr
    obtain ⟨α, hα, hsF⟩ := hT.1 s hs
    obtain ⟨β, hβ, htF⟩ := hT.1 t ht
    obtain ⟨δ, -, hrF⟩ := hT.1 r hr
    have hrFn := isFunction_of_isFunc hrF
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem hα)
        (isOrdinal_aleph1In.mem hβ) with hlt | rfl | hgt
    · exact Or.inl (subset_of_subset_of_subset_isFunction hsF htF hrFn hsr htr
        ((isOrdinal_aleph1In.mem hβ).isTransitive _ hlt))
    · exact Or.inl (subset_of_subset_of_subset_isFunction hsF htF hrFn hsr htr fun _ h => h)
    · exact Or.inr (subset_of_subset_of_subset_isFunction htF hsF hrFn htr hsr
        ((isOrdinal_aleph1In.mem hα).isTransitive _ hgt))
  have hMeet : ∀ p ∈ poset.P, ∀ q ∈ poset.P, poset.Compat p q →
      ∃ r ∈ poset.P, poset.Le r p ∧ poset.Le r q ∧
        ∀ s ∈ poset.P, poset.Le s p → poset.Le s q → poset.Le s r := by
    rintro p hp q hq ⟨r, hr, hrp, hrq⟩
    rcases hcomp p hp q hq r hr ((hLeIff r p).mp hrp).2.2 ((hLeIff r q).mp hrq).2.2 with
      hpq | hqp
    · exact ⟨q, hq, (hLeIff q p).mpr ⟨hq, hp, hpq⟩, poset.le_refl q hq, fun s _ _ hsq => hsq⟩
    · exact ⟨p, hp, poset.le_refl p hp, (hLeIff p q).mpr ⟨hp, hq, hqp⟩, fun s _ hsp _ => hsp⟩
  -- every node has an extension outside a given countable set of nodes
  have hAb : ∀ p ∈ poset.P, ∀ Z ∈ M, Z ⊆ T → IsCountableIn M Z →
      ∃ a ∈ T, a ∉ Z ∧ poset.Compat a p := by
    intro p hp Z hZM hZT hZc
    obtain ⟨W, hWM, hWsub, hWiff, g, hgM, hgF, hgiff⟩ := exists_domFunction hT.1 hZM hZT
    have hWc : IsCountableIn M W :=
      isCountableIn_of_hasSurjectionIn hWM hZM ⟨g, hgM, hgF, fun α hα => by
        obtain ⟨t, ht, hd⟩ := (hWiff α).mp hα
        exact ⟨t, ht, (hgiff t α).mpr ⟨ht, hd⟩⟩⟩ hZc
    obtain ⟨β, hβ, hbound⟩ := exists_bound_of_isCountableIn_aleph1 hWM hWsub hWc
    obtain ⟨α, hα, hpF⟩ := hT.1 p hp
    have hdomp : dom p ⊆ α ∪ β := by
      rw [dom_eq_of_isFunc hpF]
      exact fun z hz => ZFSet.mem_union.mpr (Or.inl hz)
    obtain ⟨s, hsT, hsdom, hps⟩ := hT.2.2.2.2.1 p hp (α ∪ β) (union_mem_aleph1In hα hβ) hdomp
    refine ⟨s, hsT, fun hsZ => ?_, s, hsT, poset.le_refl s hsT, (hLeIff s p).mpr ⟨hsT, hp, hps⟩⟩
    have hmem : α ∪ β ∈ β := hbound _ ((hWiff _).mpr ⟨s, hsZ, hsdom⟩)
    exact ZFSet.mem_irrefl _ (ZFSet.mem_union.mpr (Or.inr hmem))
  obtain ⟨H, hHM, hHsub, -, -, hHdir, Z, hZM, hZT, hZH, hZnc⟩ :=
    hSPC poset hCCC hTInj hMeet T hTM (fun _ h => h) hAb
  -- the filter has nodes of every countable length
  have hcof : ∀ β ∈ aleph1In M, ∃ s ∈ H, β ∈ dom s := by
    intro β hβ
    by_contra hno
    push Not at hno
    apply hZnc
    obtain ⟨W, hWM, hWsub, hWiff, g, hgM, hgF, hgiff⟩ := exists_domFunction hT.1 hZM hZT
    have hβ' : insert β β ∈ aleph1In M := isLimitOrdinal_aleph1In.2.2 β hβ
    have hWβ : W ⊆ insert β β := by
      intro α hα
      obtain ⟨t, ht, hd⟩ := (hWiff α).mp hα
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (hWsub hα))
          (isOrdinal_aleph1In.mem hβ) with hlt | heq | hgt
      · exact ZFSet.mem_insert_of_mem _ hlt
      · rw [heq]; exact ZFSet.mem_insert _ _
      · exact (hno t (hZH ht) (hd ▸ hgt)).elim
    have hWc : IsCountableIn M W :=
      isCountableIn_of_subset hWM (TransitiveModel.trans hω1M hβ') hWβ
        (isCountableIn_of_mem_aleph1In hβ')
    refine isCountableIn_of_hasInjectionIn hZM hWM
      ⟨g, hgM, hgF, fun t₁ ht₁ t₂ ht₂ α _ h₁ h₂ => ?_⟩ hWc
    have hd : dom t₁ = dom t₂ := ((hgiff t₁ α).mp h₁).2.trans ((hgiff t₂ α).mp h₂).2.symm
    obtain ⟨u, huH, hu₁, hu₂⟩ := hHdir t₁ (hZH ht₁) t₂ (hZH ht₂)
    obtain ⟨_, _, hF₁⟩ := hT.1 t₁ (hZT ht₁)
    obtain ⟨_, _, hF₂⟩ := hT.1 t₂ (hZT ht₂)
    rcases hcomp t₁ (hZT ht₁) t₂ (hZT ht₂) u (hHsub huH) ((hLeIff u t₁).mp hu₁).2.2
        ((hLeIff u t₂).mp hu₂).2.2 with h12 | h21
    · exact eq_of_subset_of_dom_eq hF₁ hF₂ h12 hd
    · exact (eq_of_subset_of_dom_eq hF₂ hF₁ h21 hd.symm).symm
  -- the union of the filter is a cofinal branch
  let B := ZFSet.sUnion H
  have hBM : B ∈ M := TransitiveModel.sUnion_mem hHM
  have hBFunc : ZFSet.IsFunc (aleph1In M) (zfNat.{u} 2) B := by
    refine ⟨fun pr hpr => ?_, fun α hα1 => ?_⟩
    · obtain ⟨s, hsH, hprs⟩ := ZFSet.mem_sUnion.mp hpr
      obtain ⟨γ, hγ1, hsF⟩ := hT.1 s (hHsub hsH)
      obtain ⟨ξ, hξ, b, hb, rfl⟩ := ZFSet.mem_prod.mp (hsF.1 hprs)
      exact ZFSet.pair_mem_prod.mpr ⟨isOrdinal_aleph1In.isTransitive _ hγ1 hξ, hb⟩
    · obtain ⟨s, hsH, hαs⟩ := hcof α hα1
      obtain ⟨_, _, hsF⟩ := hT.1 s (hHsub hsH)
      have hαb := pair_apply_mem (isFunction_of_isFunc hsF) hαs
      refine ⟨apply s α, ZFSet.mem_sUnion.mpr ⟨s, hsH, hαb⟩, fun b' hb' => ?_⟩
      obtain ⟨s', hs'H, hαb'⟩ := ZFSet.mem_sUnion.mp hb'
      obtain ⟨u, huH, hus, hus'⟩ := hHdir s hsH s' hs'H
      obtain ⟨_, _, huF⟩ := hT.1 u (hHsub huH)
      exact (isFunction_of_isFunc huF).2 α b' _ (((hLeIff u s').mp hus').2.2 hαb')
        (((hLeIff u s).mp hus).2.2 hαb)
  have hRestrT : ∀ α ∈ aleph1In M, restrict B α ∈ T := by
    intro α hα1
    obtain ⟨s, hsH, hαs⟩ := hcof α hα1
    have hSeg := hT.2.2.1 s (hHsub hsH) α hαs
    have hEq : restrict B α =
        ZFSet.sep (fun p => ∃ γ ∈ α, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) s := by
      ext z; constructor
      · intro hz
        obtain ⟨hzB, γ, hγα, b, rfl⟩ := mem_restrict.mp hz
        obtain ⟨δ, hδ1, hsF'⟩ := hT.1 s (hHsub hsH)
        have hγs' : γ ∈ dom s := (dom_eq_of_isFunc hsF').symm ▸
          (isOrdinal_aleph1In.mem hδ1).isTransitive _ ((dom_eq_of_isFunc hsF') ▸ hαs) hγα
        have hPair := pair_apply_mem (isFunction_of_isFunc hsF') hγs'
        have hbEq : b = apply s γ := (isFunction_of_isFunc hBFunc).2 γ b _ hzB
          (ZFSet.mem_sUnion.mpr ⟨s, hsH, hPair⟩)
        exact ZFSet.mem_sep.mpr ⟨hbEq.symm ▸ hPair, γ, hγα, b,
          (ZFSet.pair_mem_prod.mp (hBFunc.1 hzB)).2, rfl⟩
      · intro hz
        obtain ⟨hzs, γ, hγα, b, _, rfl⟩ := ZFSet.mem_sep.mp hz
        exact mem_restrict.mpr ⟨ZFSet.mem_sUnion.mpr ⟨s, hsH, hzs⟩, γ, hγα, b, rfl⟩
    exact hEq.symm ▸ hSeg
  exact souslinTree_no_cofinal_branch hTM hT hBM hBFunc hRestrT

end TopologyByExample.Forcing
