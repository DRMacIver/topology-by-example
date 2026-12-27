/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Colour
public import TopologyByExample.Forcing.MixedIteration.NamedBook
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.Model

/-!
# Destroying Souslin trees by posets with countable traces

A slim order is a preorder on `ω₁` with greatest element `∅`, bounded antichains and countable
traces. This is a first-order property which passes to smaller models. If a finite support
iteration of length `ω₂` uses each name for a slim order, then in the final model each poset of size
`ℵ₁` which is ccc and has countable traces has a filter that meets `ℵ₁` given dense sets. A Souslin
tree is such a poset, so there are no Souslin trees in the final model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Avoid

/-- A preorder on `O` with greatest element `∅`, countable traces, and bounded antichains. -/
structure Slim (T : Set ZFSet.{u}) (O R : ZFSet.{u}) : Prop extends BoundedPreorder T O R where
  traces : CountableTraces O R

/-- The property of being slim, for assignments of the relation and its field. When `s` is false the
property never holds. -/
@[expose] def SlimIf (s : Prop) (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  s ∧ Slim T (ρ 1) (ρ 0)

/-- To be slim is a first-order property. -/
theorem pureFormula_slimIf (s : Prop) : PureFormula (SlimIf.{u} s) := by
  by_cases hs : s
  · exact ((pureFormula_boundedPreorder' 0 1).and
      (pureDelta0_countableTraces 1 0).toPureFormula).of_iff fun _ _ _ _ ↦
        ⟨fun h ↦ ⟨hs, h.1, h.2⟩, fun h ↦ ⟨h.2.toBoundedPreorder, h.2.traces⟩⟩
  · exact ((PureDelta0.eq 0 0).not.toPureFormula).of_iff
      fun _ _ _ _ ↦ iff_of_false (fun h ↦ h rfl) fun h ↦ hs h.1

/-- The property passes to smaller models. -/
theorem Slim.anti {T T' : Set ZFSet.{u}} (hs : T ⊆ T') {O R : ZFSet.{u}} (h : Slim T' O R) :
    Slim T O R := ⟨h.toBoundedPreorder.anti hs, h.traces⟩

variable {N : Set ZFSet.{u}} [TransitiveModel N]

/-- The order on `ω₁` induced by a map onto a ccc poset with countable traces is slim. -/
theorem slim_of_poset {Q : ForcingPoset N} (hQ : HasCCC N Q) (hQt : HasCountableTraces N Q)
    {π l : ZFSet.{u}} (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In N) Q.P π)
    (hπ0 : apply π ∅ = Q.one) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) : Slim N (aleph1In N) l :=
  ⟨boundedPreorder_of_map hQ hπ hπf hπ0 hπs hl, hQt.pullback hπ hπf hπs hl⟩

/-- The full relation is slim. -/
theorem slim_full : Slim N (aleph1In N) (ZFSet.prod (aleph1In N) (aleph1In N)) :=
  ⟨boundedPreorder_prod (omega_subset_aleph1In ZFSet.omega_zero), countableTraces_full⟩

/-- A Souslin tree has countable traces. -/
theorem hasCountableTraces_souslinTree {T : ZFSet.{u}} (hT : T ∈ N)
    (hST : IsBinarySouslinTreeIn N T) :
    HasCountableTraces N (souslinTreePoset T hT hST) := by
  have hle {s t : ZFSet.{u}} : (souslinTreePoset T hT hST).Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s :=
    souslinTreePoset_le_iff hT hST
  have ho := isOrdinal_aleph1In (M := N)
  intro A hA hAT hAc
  replace hAT : A ⊆ T := hAT
  obtain ⟨δ, hδ, hb⟩ := exists_countable_bound hA hAc (R := fun a α ↦ dom a = α)
    ((pureDelta0_dom_eq 0 1).toDefinablePred.of_iff fun _ _ ↦ Iff.rfl)
    fun a ha ↦ ⟨_, hST.isOrdinal_dom (hAT ha), rfl⟩
  have hδ' := isLimitOrdinal_aleph1In.2.2 δ hδ
  have hδM := trans aleph1In_mem hδ'
  refine ⟨ZFSet.sep (fun t ↦ dom t ∈ insert δ δ) T, sep_mem_of_definable
    (((PureDelta0.bex 1 ((PureDelta0.ball_dom 1 (PureDelta0.mem 0 1)).and
      (PureDelta0.ball 0 (PureDelta0.mem_dom 0 2)))).toDefinable1 (M := N) [insert δ δ]
        (by simp [hδM])).of_iff fun ρ _ ↦ ?_) hT, ZFSet.sep_subset,
          isCountableIn_treeBelow hT hST hδ', fun p hp ↦ ?_⟩
  · refine ⟨fun ⟨α, hα, h1, h2⟩ ↦ ?_, fun h ↦ ⟨_, h, fun _ h ↦ h, fun _ h ↦ h⟩⟩
    have : dom (ρ 0) = α := ZFSet.ext fun x ↦ ⟨fun h ↦ h1 x h, fun h ↦ h2 x h⟩
    exact this ▸ hα
  · replace hp : p ∈ T := hp
    by_cases hd : dom p ∈ insert δ δ
    · exact ⟨p, ZFSet.mem_sep.mpr ⟨hp, hd⟩, fun _ _ ↦ Iff.rfl⟩
    have hδp : δ ∈ dom p := by
      rcases (ho.mem hδ).mem_trichotomous (ho.mem (hST.isOrdinal_dom hp)) with h | h | h
      · exact h
      · exact (hd (h ▸ ZFSet.mem_insert _ _)).elim
      · exact (hd (ZFSet.mem_insert_of_mem _ h)).elim
    let q := ZFSet.sep (fun z ↦ ∃ γ ∈ δ, ∃ b ∈ zfNat.{u} 2, z = ZFSet.pair γ b) p
    have hq : q ∈ T := hST.2.2.1 p hp δ hδp
    obtain ⟨γ, hγ, hpf⟩ := hST.1 p hp
    have hqm {α b : ZFSet.{u}} (hα : α ∈ δ) (h : ZFSet.pair α b ∈ p) : ZFSet.pair α b ∈ q :=
      ZFSet.mem_sep.mpr ⟨h, α, hα, b, (ZFSet.pair_mem_prod.mp (hpf.1 h)).2, rfl⟩
    have hqd : dom q = δ := by
      ext α
      rw [mem_dom]
      constructor
      · rintro ⟨b, hb⟩
        obtain ⟨-, γ, hγ, c, -, he⟩ := ZFSet.mem_sep.mp hb
        exact (ZFSet.pair_inj.mp he).1 ▸ hγ
      · intro hα
        obtain ⟨b, hb⟩ := mem_dom.mp ((ho.mem (hST.isOrdinal_dom hp)).isTransitive _ hδp hα)
        exact ⟨b, hqm hα hb⟩
    refine ⟨q, ZFSet.mem_sep.mpr ⟨hq, hqd ▸ ZFSet.mem_insert _ _⟩, fun a ha ↦ ⟨?_, ?_⟩⟩
    · rintro ⟨r, hr, h1, h2⟩
      exact ⟨r, hr, h1, hle.mpr ⟨hr, hq, ZFSet.sep_subset.trans (hle.mp h2).2.2⟩⟩
    · rintro ⟨r, hr, h1, h2⟩
      replace hr : r ∈ T := hr
      obtain ⟨_, hda, rfl⟩ := hb a ha
      obtain ⟨_, -, hrf⟩ := hST.1 r hr
      obtain ⟨_, -, haf⟩ := hST.1 a (hAT ha)
      refine ⟨p, hp, hle.mpr ⟨hp, hAT ha, fun z hz ↦ ?_⟩, hle.mpr ⟨hp, hp, fun _ h ↦ h⟩⟩
      obtain ⟨α, hα, b, -, rfl⟩ := ZFSet.mem_prod.mp (haf.1 hz)
      have hαδ := (ho.mem hδ).isTransitive _ hda (mem_dom.mpr ⟨b, hz⟩)
      obtain ⟨c, hc⟩ := mem_dom.mp (hqd.symm ▸ hαδ : α ∈ dom q)
      rw [(isFunction_of_isFunc hrf).2 _ _ _ ((hle.mp h1).2.2 hz) ((hle.mp h2).2.2 hc)]
      exact (ZFSet.mem_sep.mp hc).1

/-- If each Souslin tree has a filter which meets `ℵ₁` given dense sets, then there are no Souslin
trees. -/
theorem not_existsBinarySouslinTreeIn_of_filters
    (h : ∀ (T : ZFSet.{u}) (hT : T ∈ N) (hST : IsBinarySouslinTreeIn N T), ∀ 𝒟 ∈ N,
      HasInjectionIn N 𝒟 (aleph1In N) → (∀ D ∈ 𝒟, (souslinTreePoset T hT hST).IsDense D) →
      ∃ H ∈ N, H ⊆ T ∧ (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, (souslinTreePoset T hT hST).Le r p ∧
        (souslinTreePoset T hT hST).Le r q) ∧ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D) :
    ¬ ExistsBinarySouslinTreeIn N := by
  rintro ⟨T, hT, hST⟩
  have h1 := aleph1In_mem (M := N)
  have ho := isOrdinal_aleph1In (M := N)
  have hle {s t : ZFSet.{u}} : (souslinTreePoset T hT hST).Le s t ↔ s ∈ T ∧ t ∈ T ∧ t ⊆ s :=
    souslinTreePoset_le_iff hT hST
  -- the family of the sets of nodes above a level
  obtain ⟨g, hg, hgf, hgs⟩ := exists_selector_of_definable h1 (powersetIn_mem hT)
    (P := fun α A ↦ ∀ t ∈ T, t ∈ A ↔ α ∈ dom t) (by zfdef) fun α hα ↦ by
      have hαN := trans h1 hα
      exact ⟨ZFSet.sep (fun t ↦ α ∈ dom t) T, (mem_powersetIn hT).mpr
        ⟨sep_mem_of_definable (by zfdef) hT, ZFSet.sep_subset⟩,
          fun t ht ↦ by simp [ZFSet.mem_sep, ht]⟩
  have hgi := isFunction_of_isFunc hgf
  obtain ⟨H, hH, hHT, hHd, hHm⟩ := h T hT hST (ran g) (ran_mem hg)
    (hasInjectionIn_ran_of_func h1 hg hgf) fun D hD t (ht : t ∈ T) ↦ by
      obtain ⟨α, hα⟩ := mem_ran.mp hD
      obtain ⟨hα1, -⟩ := ZFSet.pair_mem_prod.mp (hgf.1 hα)
      have hDα := hgs α hα1
      rw [apply_eq_of_mem hgi hα] at hDα
      obtain ⟨r, hr, hrd, htr⟩ := hST.2.2.2.2.1 t ht (insert α α ∪ dom t)
        (union_mem_of_isOrdinal ho (isLimitOrdinal_aleph1In.2.2 α hα1) (hST.isOrdinal_dom ht))
          fun _ h ↦ ZFSet.mem_union.mpr (.inr h)
      exact ⟨r, (hDα r hr).mpr (hrd ▸ ZFSet.mem_union.mpr (.inl (ZFSet.mem_insert _ _))),
        hle.mpr ⟨hr, ht, htr⟩⟩
  refine souslinTree_no_filter hT hST hH hHT (fun r hr t ht ↦ ?_) fun α hα ↦ ?_
  · obtain ⟨w, hw, h, h'⟩ := hHd r hr t ht
    exact ⟨w, hw, (hle.mp h).2.2, (hle.mp h').2.2⟩
  · have hα' := pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hα)
    obtain ⟨t, ht, hD⟩ := hHm _ (mem_ran.mpr ⟨α, hα'⟩)
    exact ⟨t, ht, (hgs α hα t (hHT ht)).mp hD⟩

section Iteration

variable {M : CTM.{u}} {book : ZFSet.{u}} (hb : book ∈ M.carrier)
  (hbf : ZFSet.IsFunc (aleph2In M.carrier) (fsNicePreorders M.carrier) book)

/-- A name for a slim order gives a ccc poset. -/
theorem stageGood_of_always {s : Prop} {p α F : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier)
    (hF : F ∈ fsNicePreorders M.carrier) (h : FSBook.Always M hb hbf (SlimIf s) p F hα) :
    FSStageGood M.carrier α (fsIterLe M.carrier book α) F :=
  FSBook.stageGood_of_always hb hbf (fun _ _ h ↦ h.2.toBoundedPreorder) hα hF h

/-- Suppose that the book uses each name for a slim order. In the final model a ccc poset of size at
most `ℵ₁` with countable traces has a filter which meets any `ℵ₁` given dense sets. -/
theorem exists_filter {s : Prop} (hs : s)
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
        FSBook.Always M hb hbf (SlimIf s) ∅ F hα) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G)
    {Q : ForcingPoset (M.extend _ hG).carrier}
    (hQ : HasInjectionIn (M.extend _ hG).carrier Q.P (aleph1In (M.extend _ hG).carrier))
    (hQc : HasCCC (M.extend _ hG).carrier Q) (hQt : HasCountableTraces (M.extend _ hG).carrier Q)
    {𝒟 : ZFSet.{u}} (h𝒟 : 𝒟 ∈ (M.extend _ hG).carrier)
    (h𝒟i : HasInjectionIn (M.extend _ hG).carrier 𝒟 (aleph1In (M.extend _ hG).carrier))
    (h𝒟d : ∀ D ∈ 𝒟, Q.IsDense D) :
    ∃ H ∈ (M.extend _ hG).carrier, H ⊆ Q.P ∧ Q.one ∈ H ∧
      (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
      (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧
      ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D :=
  FSBook.exists_filter_always hb hbf (pureFormula_slimIf s) (empty_mem M.carrier)
    (fun _ _ h ↦ h.2.toBoundedPreorder) (fun _ _ hN _ h ↦ ⟨h.1, h.2.anti hN⟩)
    (fun _ _ _ hK h1 ↦ ⟨hs, by
      have h := slim_full (N := (M.extend _ hK).carrier)
      rwa [h1] at h⟩) hhit hG hQ (fun _ _ hπ _ _ hπf hπ0 hπs hlπ ↦
        ⟨hs, slim_of_poset hQc hQt hπ hπf hπ0 hπs hlπ⟩) h𝒟 h𝒟i h𝒟d

/-- Suppose that the book uses each name for a slim order. Then there are no Souslin trees in the
final model. -/
theorem not_existsBinarySouslinTreeIn {s : Prop} (hs : s)
    (hhit : ∀ F ∈ fsNicePreorders M.carrier, ∀ α₀ ∈ aleph2In M.carrier,
      (∀ (α : ZFSet.{u}) (hα : α ∈ aleph2In M.carrier), α₀ ∈ α →
        FSBook.Always M hb hbf (SlimIf s) ∅ F hα) →
      ∃ α ∈ aleph2In M.carrier, α₀ ∈ α ∧ apply book α = F) {G : Set ZFSet.{u}}
    (hG : IsGeneric (fsIterPoset M.carrier book hb hbf (aleph2In M.carrier)
      (ZFSet.mem_insert _ _)) G) :
    ¬ ExistsBinarySouslinTreeIn (M.extend _ hG).carrier :=
  not_existsBinarySouslinTreeIn_of_filters fun T hT hST 𝒟 h𝒟 h𝒟i h𝒟d ↦ by
    obtain ⟨H, hH, hHT, -, -, hHd, hHm⟩ := exists_filter hb hbf hs hhit hG
      (souslinTree_empty_and_inj hT hST).2 (souslinTreePoset_hasCCC T hT hST)
      (hasCountableTraces_souslinTree hT hST) h𝒟 h𝒟i h𝒟d
    exact ⟨H, hH, hHT, hHd, hHm⟩

end Iteration

end Avoid

end TopologyByExample.Forcing
