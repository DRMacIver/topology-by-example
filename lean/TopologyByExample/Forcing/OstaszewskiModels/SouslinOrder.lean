/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OstaszewskiModels.Width
import TopologyByExample.Forcing.CoherentTree.Antichains
import TopologyByExample.Forcing.CoherentTree.Branches
import TopologyByExample.Forcing.Internal.Selector
import TopologyByExample.Forcing.Layer010
import TopologyByExample.Forcing.MixedIteration.Basic
import TopologyByExample.Forcing.TreeIteration.SouslinDistributive
import all TopologyByExample.Forcing.CoherentTree.Skeleton
import all TopologyByExample.Forcing.Constructible.Axioms
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# A tree order given by countably many copies of a Souslin tree

The disjoint union of countably many copies of a Souslin tree is a tree order on `ω₁`. It has no
uncountable chain and no uncountable antichain. Every countable set of ordinals omits elements of
infinitely many copies, and elements of different copies are incomparable.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.Runs

open TransitiveModel CanjarIteration

variable {N : Set ZFSet.{u}} [TransitiveModel N] {T : ZFSet.{u}}

/-- The height of the node `s` is `γ`. -/
private def Lev (s γ : ZFSet.{u}) : Prop :=
  (∀ m ∈ γ, ∃ b ∈ zfNat.{u} 2, ZFSet.pair m b ∈ s) ∧ ∀ b ∈ zfNat.{u} 2, ZFSet.pair γ b ∉ s

private theorem lev_iff (hT : IsBinarySouslinTreeIn N T) {s γ : ZFSet.{u}} (hs : s ∈ T)
    (hγ : γ ∈ aleph1In N) : Lev s γ ↔ dom s = γ := by
  have hWo := isOrdinal_aleph1In (M := N)
  obtain ⟨α, hα, h⟩ := hT.1 s hs
  have he (m : ZFSet.{u}) : (∃ b ∈ zfNat.{u} 2, ZFSet.pair m b ∈ s) ↔ m ∈ α :=
    ⟨fun ⟨_, _, hb⟩ ↦ (ZFSet.pair_mem_prod.mp (h.1 hb)).1, fun hm ↦ by
      obtain ⟨b, hb, -⟩ := h.2 m hm
      exact ⟨b, (ZFSet.pair_mem_prod.mp (h.1 hb)).2, hb⟩⟩
  have hn : (∀ b ∈ zfNat.{u} 2, ZFSet.pair γ b ∉ s) ↔ γ ∉ α := by
    rw [← he]
    push Not
    rfl
  simp only [Lev, he]
  rw [hn, dom_eq_of_isFunc h]
  constructor
  · rintro ⟨h₁, h₂⟩
    rcases (hWo.mem hγ).mem_trichotomous (hWo.mem hα) with h | h | h
    exacts [(h₂ h).elim, h.symm, (ZFSet.mem_irrefl _ (h₁ _ h)).elim]
  · rintro rfl
    exact ⟨fun _ h ↦ h, ZFSet.mem_irrefl _⟩

private theorem dom_mem_aleph1 (hT : IsBinarySouslinTreeIn N T) {s : ZFSet.{u}} (hs : s ∈ T) :
    dom s ∈ aleph1In N := by
  obtain ⟨α, hα, h⟩ := hT.1 s hs
  exact dom_eq_of_isFunc h ▸ hα

/-- Two nodes below a common node are comparable. -/
private theorem below (hTN : T ∈ N) (hT : IsBinarySouslinTreeIn N T) {s t x : ZFSet.{u}}
    (hs : s ∈ T) (ht : t ∈ T) (hx : x ∈ T) (hsx : s ⊆ x) (htx : t ⊆ x) : s ⊆ t ∨ t ⊆ s :=
  b3_souslin_compat_comparable hTN hT ⟨x, hx,
    (b3SouslinTreePoset_le_iff hTN hT).mpr ⟨hx, hs, hsx⟩,
    (b3SouslinTreePoset_le_iff hTN hT).mpr ⟨hx, ht, htx⟩⟩

/-- Comparable nodes of the same height are equal. -/
private theorem eq_of_dom (hT : IsBinarySouslinTreeIn N T) {s t : ZFSet.{u}} (hs : s ∈ T)
    (ht : t ∈ T) (hst : s ⊆ t) (hd : dom s = dom t) : s = t := by
  obtain ⟨α, hα, h⟩ := hT.1 s hs
  obtain ⟨β, hβ, h'⟩ := hT.1 t ht
  obtain rfl : α = β := (dom_eq_of_isFunc h).symm.trans (hd.trans (dom_eq_of_isFunc h'))
  refine hst.antisymm fun z hz ↦ ?_
  obtain ⟨x, hx, y, -, rfl⟩ := ZFSet.mem_prod.mp (h'.1 hz)
  obtain ⟨y', hy', -⟩ := h.2 x hx
  exact (isFunction_of_isFunc h').2 _ _ _ (hst hy') hz ▸ hy'

/-- The values of a function at the nodes of a chain are bounded. -/
private theorem chain_bounded (hTN : T ∈ N) (hT : IsBinarySouslinTreeIn N T) {A : ZFSet.{u}}
    (hA : A ∈ N) (hAT : A ⊆ T) (hc : ∀ s ∈ A, ∀ t ∈ A, s ⊆ t ∨ t ⊆ s)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 N R)
    (hRe : ∀ s ∈ A, ∃ β ∈ aleph1In N, R s β) :
    ∃ α ∈ aleph1In N, ∀ s ∈ A, ∃ β ∈ α, R s β := by
  have hW := aleph1In_mem (M := N)
  have h2N : zfNat.{u} 2 ∈ N := TransitiveModel.trans omega_mem (zfNat_mem_omega 2)
  -- a node of every height, which belongs to the chain if possible
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable (M := N) (P := fun γ s ↦ Lev s γ ∧
      (s ∈ A ∨ ∀ t ∈ A, ¬ Lev t γ)) hW hTN (by unfold Definable2 Lev; definable_terms)
        fun γ hγ ↦ by
          by_cases h : ∃ t ∈ A, Lev t γ
          · obtain ⟨t, ht, h⟩ := h
            exact ⟨t, hAT ht, h, .inl ht⟩
          · push Not at h
            obtain ⟨s, hs, hd, -⟩ := hT.2.2.2.2.1 ∅ ((souslinTree_empty_and_inj hTN hT).1) γ hγ (by
              intro x hx
              obtain ⟨y, hy⟩ := mem_dom.mp hx
              exact (ZFSet.notMem_empty _ hy).elim)
            exact ⟨s, hs, (lev_iff hT hs hγ).mpr hd, .inr h⟩
  have hfi := isFunction_of_isFunc hff
  have hfa {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In N) : apply f γ ∈ T := apply_mem_codomain hff hγ
  let C := ZFSet.sep (fun γ ↦ ∃ s ∈ A, Lev s γ) (aleph1In N)
  have hC : C ∈ N := sep_mem' hW (by unfold Lev; definable_terms)
  have hCA {γ : ZFSet.{u}} (hγ : γ ∈ C) : apply f γ ∈ A := by
    obtain ⟨hγ, s, hs, hl⟩ := ZFSet.mem_sep.mp hγ
    exact (hfs γ hγ).2.resolve_right fun h ↦ h s hs hl
  have hd {γ : ZFSet.{u}} (hγ : γ ∈ aleph1In N) : dom (apply f γ) = γ :=
    (lev_iff hT (hfa hγ) hγ).mp (hfs γ hγ).1
  have hCc : IsCountableIn N C := CoherentTree.isCountableIn_chain hTN hT hC hf hff
    (fun α x h ↦ by
      have hα := (ZFSet.pair_mem_prod.mp (hff.1 h)).1
      rw [← apply_eq_of_mem hfi h]
      exact hd hα) ZFSet.sep_subset fun α hα β hβ x y hx hy hαβ ↦ by
        have hα' := ZFSet.sep_subset hα
        have hβ' := ZFSet.sep_subset hβ
        rw [← apply_eq_of_mem hfi hx, ← apply_eq_of_mem hfi hy]
        refine (hc _ (hCA hα) _ (hCA hβ)).resolve_right fun h ↦ ?_
        have h' : β ⊆ α := by
          rw [← hd hα', ← hd hβ']
          exact fun z hz ↦ by
            obtain ⟨w, hw⟩ := mem_dom.mp hz
            exact mem_dom.mpr ⟨w, h hw⟩
        exact ZFSet.mem_irrefl _ (h' hαβ)
  have hAc {s : ZFSet.{u}} (hs : s ∈ A) : dom s ∈ C ∧ apply f (dom s) = s := by
    have hsd := dom_mem_aleph1 hT (hAT hs)
    have hsC : dom s ∈ C := ZFSet.mem_sep.mpr ⟨hsd, s, hs, (lev_iff hT (hAT hs) hsd).mpr rfl⟩
    refine ⟨hsC, ?_⟩
    rcases hc _ (hCA hsC) _ hs with h | h
    exacts [eq_of_dom hT (hfa hsd) (hAT hs) h (hd hsd),
      (eq_of_dom hT (hAT hs) (hfa hsd) h (hd hsd).symm).symm]
  obtain ⟨α, hα, h⟩ := exists_countable_bound (N := N) hC hCc (R := fun γ β ↦
    ∃ s ∈ T, ZFSet.pair γ s ∈ f ∧ R s β) (by
      have hR' : DefinablePred N fun ρ ↦ R (ρ 0) (ρ 2) :=
        (hR.reindex (fun | 0 => 0 | _ => 2)).of_iff fun _ _ ↦ Iff.rfl
      exact (DefinablePred.bex_const TransitiveModel.trans hTN
        ((Delta0Pred.pair_mem_const TransitiveModel.trans TransitiveModel.nonempty hf
          1 0).toDefinable.and hR')).of_iff fun _ _ ↦ Iff.rfl) fun γ hγ ↦ by
        obtain ⟨β, hβ, h⟩ := hRe _ (hCA hγ)
        have hγ' := ZFSet.sep_subset hγ
        exact ⟨β, hβ, _, hfa hγ', pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ hγ'), h⟩
  refine ⟨α, hα, fun s hs ↦ ?_⟩
  obtain ⟨hsC, hse⟩ := hAc hs
  obtain ⟨β, hβ, t, -, hγt, h⟩ := h _ hsC
  obtain rfl : t = s := (apply_eq_of_mem hfi hγt).symm.trans hse
  exact ⟨β, hβ, h⟩

/-- **The tree order given by a Souslin tree.** It is transitive and irreflexive, it has
incomparable elements above every countable ordinal such that no element is below two of them, and
each of its antichains in the model is bounded if its members are not maximal. -/
theorem exists_order_of_souslinTree (hTN : T ∈ N) (hT : IsBinarySouslinTreeIn N T) :
    ∃ S ∈ N, S ⊆ ZFSet.prod (aleph1In N) (aleph1In N) ∧ IsTree N (aleph1In N) S ∧
      (∀ x y z, ZFSet.pair x y ∈ S → ZFSet.pair y z ∈ S → ZFSet.pair x z ∈ S) ∧
      (∀ x, ZFSet.pair x x ∉ S) ∧
      (∀ β ∈ aleph1In N, ∃ c : ℕ → ZFSet.{u}, (∀ j, c j ∈ aleph1In N ∧ β ∈ c j ∧
          ∃ y ∈ aleph1In N, ZFSet.pair (c j) y ∈ S) ∧
        (∀ j j', Comp S (c j) (c j') → j = j') ∧
          ∀ t j j', ZFSet.pair t (c j) ∈ S → ZFSet.pair t (c j') ∈ S → j = j') ∧
      ∀ X ∈ N, X ⊆ aleph1In N → (∀ x ∈ X, ∃ y ∈ aleph1In N, ZFSet.pair x y ∈ S) →
        (∀ x ∈ X, ∀ y ∈ X, ZFSet.pair x y ∉ S) →
        ∃ β ∈ aleph1In N, X ⊆ β := by
  have hw : ZFSet.omega.{u} ∈ N := omega_mem
  have hW := aleph1In_mem (M := N)
  have hWo := isOrdinal_aleph1In (M := N)
  have h2N : zfNat.{u} 2 ∈ N := TransitiveModel.trans hw (zfNat_mem_omega 2)
  obtain ⟨-, hTi⟩ := souslinTree_empty_and_inj hTN hT
  have h2 : (∅ : ZFSet.{u}) ∈ zfNat.{u} 2 := zfNat_mem_iff.mpr (show 0 < 2 by decide)
  obtain ⟨ι, hι, hιi⟩ : HasInjectionIn N (ZFSet.prod ZFSet.omega T) (aleph1In N) :=
    hasInjectionIn_prod_of_bounds hW isCardinalIn_aleph1In omega_subset_aleph1In hw hTN
      (hasInjectionIn_of_subset hw omega_subset_aleph1In) hTi
  have hιf := isFunction_of_isFunc hιi.1
  -- the element `x` is the node `s` of the copy `i`
  let At (i s x : ZFSet.{u}) := ZFSet.pair (ZFSet.pair i s) x ∈ ι
  have hAt {i s : ZFSet.{u}} (hi : i ∈ ZFSet.omega) (hs : s ∈ T) :
      ∃ x ∈ aleph1In N, At i s x := by
    obtain ⟨x, hx, -⟩ := hιi.1.2 _ (ZFSet.pair_mem_prod.mpr ⟨hi, hs⟩)
    exact ⟨x, (ZFSet.pair_mem_prod.mp (hιi.1.1 hx)).2, hx⟩
  have hAtm {i s x : ZFSet.{u}} (h : At i s x) : i ∈ ZFSet.omega ∧ s ∈ T ∧ x ∈ aleph1In N := by
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_mem_prod.mp (hιi.1.1 h)
    exact ⟨(ZFSet.pair_mem_prod.mp h₁).1, (ZFSet.pair_mem_prod.mp h₁).2, h₂⟩
  have hAtu {i s x x' : ZFSet.{u}} (h : At i s x) (h' : At i s x') : x = x' := hιf.2 _ _ _ h h'
  have hAti {i i' s s' x : ZFSet.{u}} (h : At i s x) (h' : At i' s' x) : i = i' ∧ s = s' :=
    ZFSet.pair_inj.mp (hιi.2 _ (ZFSet.pair_mem_prod.mp (hιi.1.1 h)).1 _
      (ZFSet.pair_mem_prod.mp (hιi.1.1 h')).1 x (ZFSet.pair_mem_prod.mp (hιi.1.1 h)).2 h h')
  let S := ZFSet.pairSep (fun x y ↦ ∃ i ∈ ZFSet.omega, ∃ s ∈ T, ∃ t ∈ T,
    ZFSet.pair (ZFSet.pair i s) x ∈ ι ∧ ZFSet.pair (ZFSet.pair i t) y ∈ ι ∧ s ⊆ t ∧ ¬ t ⊆ s)
      (aleph1In N) (aleph1In N)
  have hS : S ∈ N := pairSep_mem (by unfold Definable2; definable_terms) hW hW
  have hSm {x y : ZFSet.{u}} : ZFSet.pair x y ∈ S ↔
      ∃ i s t, At i s x ∧ At i t y ∧ s ⊆ t ∧ ¬ t ⊆ s := by
    refine Filling.pair_mem_pairSep.trans ⟨fun ⟨_, _, i, _, s, _, t, _, h⟩ ↦ ⟨i, s, t, h⟩, ?_⟩
    rintro ⟨i, s, t, h₁, h₂, h⟩
    obtain ⟨hi, hs, hx⟩ := hAtm h₁
    obtain ⟨-, ht, hy⟩ := hAtm h₂
    exact ⟨hx, hy, i, hi, s, hs, t, ht, h₁, h₂, h⟩
  have hSc {i s t x y : ZFSet.{u}} (hx : At i s x) (hy : At i t y) (h : s ⊆ t ∨ t ⊆ s) :
      Comp S x y := by
    by_cases h₁ : s ⊆ t <;> by_cases h₂ : t ⊆ s
    · obtain rfl := h₁.antisymm h₂
      exact .inl (hAtu hx hy)
    · exact .inr (.inl (hSm.mpr ⟨i, s, t, hx, hy, h₁, h₂⟩))
    · exact .inr (.inr (hSm.mpr ⟨i, t, s, hy, hx, h₂, h₁⟩))
    · exact (h.elim h₁ h₂).elim
  have hcS {x y : ZFSet.{u}} (h : Comp S x y) : x = y ∨ ∃ i s t, At i s x ∧ At i t y ∧
      (s ⊆ t ∨ t ⊆ s) := by
    rcases h with h | h | h
    · exact .inl h
    · obtain ⟨i, s, t, h₁, h₂, h₃, -⟩ := hSm.mp h
      exact .inr ⟨i, s, t, h₁, h₂, .inl h₃⟩
    · obtain ⟨i, s, t, h₁, h₂, h₃, -⟩ := hSm.mp h
      exact .inr ⟨i, t, s, h₂, h₁, .inr h₃⟩
  -- the elements given by a chain of nodes are bounded
  have hbd {i A : ZFSet.{u}} (hi : i ∈ ZFSet.omega) (hA : A ∈ N) (hAT : A ⊆ T)
      (hc : ∀ s ∈ A, ∀ t ∈ A, s ⊆ t ∨ t ⊆ s) :
      ∃ β ∈ aleph1In N, ∀ s ∈ A, ∀ x, At i s x → x ∈ β := by
    have hiN := TransitiveModel.trans hw hi
    obtain ⟨β, hβ, h⟩ := chain_bounded hTN hT hA hAT hc
      (R := fun s x ↦ ZFSet.pair (ZFSet.pair i s) x ∈ ι) (by unfold Definable2; definable_terms)
        fun s hs ↦ hAt hi (hAT hs)
    refine ⟨β, hβ, fun s hs x hx ↦ ?_⟩
    obtain ⟨y, hy, h⟩ := h s hs
    exact hAtu hx h ▸ hy
  refine ⟨S, hS, Filling.pairSep_subset, ⟨?_, ?_, ?_⟩, ?_, ?_, ?_, ?_⟩
  · -- predecessors
    intro y hy
    by_cases h : ∃ i t, At i t y
    · obtain ⟨i, t, h⟩ := h
      obtain ⟨hi, ht, -⟩ := hAtm h
      have htN := TransitiveModel.trans hTN ht
      obtain ⟨β, hβ, hb⟩ := hbd (A := ZFSet.sep (fun s ↦ s ⊆ t) T) hi
        (sep_mem' hTN (by definable_terms)) ZFSet.sep_subset fun s hs s' hs' ↦
          below hTN hT (ZFSet.mem_sep.mp hs).1 (ZFSet.mem_sep.mp hs').1 ht (ZFSet.mem_sep.mp hs).2
            (ZFSet.mem_sep.mp hs').2
      refine ⟨β, hβ, fun x _ hx ↦ ?_⟩
      obtain ⟨i', s, t', h₁, h₂, h₃, -⟩ := hSm.mp hx
      obtain ⟨rfl, rfl⟩ := hAti h h₂
      exact hb s (ZFSet.mem_sep.mpr ⟨(hAtm h₁).2.1, h₃⟩) x h₁
    · refine ⟨y, hy, fun x _ hx ↦ ?_⟩
      obtain ⟨i, s, t, -, h₂, -⟩ := hSm.mp hx
      exact (h ⟨i, t, h₂⟩).elim
  · -- two predecessors are comparable
    intro x _ x' _ y _ hx hx'
    obtain ⟨i, s, t, h₁, h₂, h₃, -⟩ := hSm.mp hx
    obtain ⟨i', s', t', h₁', h₂', h₃', -⟩ := hSm.mp hx'
    obtain ⟨rfl, rfl⟩ := hAti h₂ h₂'
    exact hSc h₁ h₁' (below hTN hT (hAtm h₁).2.1 (hAtm h₁').2.1 (hAtm h₂).2.1 h₃ h₃')
  · -- chains
    intro C hC hCW hc
    by_cases h : ∃ y ∈ C, ∃ i t, At i t y
    · obtain ⟨y, hy, i, t, h⟩ := h
      have hi := (hAtm h).1
      have hiN := TransitiveModel.trans hw hi
      obtain ⟨β, hβ, hb⟩ := hbd (A := ZFSet.sep (fun s ↦ ∃ x ∈ C,
        ZFSet.pair (ZFSet.pair i s) x ∈ ι) T) hi (sep_mem' hTN (by definable_terms))
          ZFSet.sep_subset fun s hs s' hs' ↦ by
            obtain ⟨-, x, hx, h₁⟩ := ZFSet.mem_sep.mp hs
            obtain ⟨-, x', hx', h₂⟩ := ZFSet.mem_sep.mp hs'
            rcases hcS (hc x hx x' hx') with rfl | ⟨j, r, r', h₃, h₄, h₅⟩
            · exact .inl ((hAti h₁ h₂).2 ▸ fun _ h ↦ h)
            · obtain ⟨-, rfl⟩ := hAti h₁ h₃
              obtain ⟨-, rfl⟩ := hAti h₂ h₄
              exact h₅
      refine ⟨β, hβ, fun x hx ↦ ?_⟩
      obtain ⟨s, h'⟩ : ∃ s, At i s x := by
        rcases hcS (hc x hx y hy) with rfl | ⟨j, r, r', h₃, h₄, -⟩
        · exact ⟨t, h⟩
        · obtain ⟨rfl, -⟩ := hAti h h₄
          exact ⟨r, h₃⟩
      exact hb s (ZFSet.mem_sep.mpr ⟨(hAtm h').2.1, x, hx, h'⟩) x h'
    · by_cases hC0 : ∃ y, y ∈ C
      · obtain ⟨y, hy⟩ := hC0
        refine ⟨_, succ_mem_aleph1 (hCW hy), fun x hx ↦ ZFSet.mem_insert_iff.mpr (.inl ?_)⟩
        rcases hcS (hc x hx y hy) with rfl | ⟨j, r, r', h₃, -, -⟩
        exacts [rfl, (h ⟨x, hx, j, r, h₃⟩).elim]
      · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun x hx ↦ (hC0 ⟨x, hx⟩).elim⟩
  · intro x y z hxy hyz
    obtain ⟨i, s, t, h₁, h₂, h₃, h₄⟩ := hSm.mp hxy
    obtain ⟨i', s', t', h₁', h₂', h₃', -⟩ := hSm.mp hyz
    obtain ⟨rfl, rfl⟩ := hAti h₂ h₁'
    exact hSm.mpr ⟨i, s, t', h₁, h₂', h₃.trans h₃', fun h ↦ h₄ (h₃'.trans h)⟩
  · intro x hx
    obtain ⟨i, s, t, h₁, h₂, h₃, h₄⟩ := hSm.mp hx
    obtain ⟨-, rfl⟩ := hAti h₁ h₂
    exact h₄ h₃
  · -- every copy has elements above `β`
    intro β hβ
    have hex (j : ℕ) : ∃ x t, At (zfNat j) t x ∧ β ∈ x := by
      by_contra! hno
      have hj := zfNat_mem_omega.{u} j
      have hjN := TransitiveModel.trans hw hj
      have hsβ := succ_mem_aleph1 hβ
      obtain ⟨α, hα, h⟩ := exists_countable_bound (N := N) (TransitiveModel.trans hW hsβ)
        (isCountableIn_of_mem_aleph1In hsβ) (R := fun x γ ↦ ∀ t ∈ T,
          ZFSet.pair (ZFSet.pair (zfNat.{u} j) t) x ∈ ι → Lev t γ) (by
            unfold Definable2 Lev; definable_terms) fun x hx ↦ by
          by_cases h : ∃ t, At (zfNat j) t x
          · obtain ⟨t, h⟩ := h
            have ht := (hAtm h).2.1
            refine ⟨dom t, dom_mem_aleph1 hT ht, fun t' ht' h' ↦ ?_⟩
            obtain ⟨-, rfl⟩ := hAti h h'
            exact (lev_iff hT ht (dom_mem_aleph1 hT ht)).mpr rfl
          · exact ⟨∅, omega_subset_aleph1In ZFSet.omega_zero, fun t _ h' ↦ (h ⟨t, h'⟩).elim⟩
      obtain ⟨t, ht, hd, -⟩ := hT.2.2.2.2.1 ∅ ((souslinTree_empty_and_inj hTN hT).1) α hα (by
        intro x hx
        obtain ⟨y, hy⟩ := mem_dom.mp hx
        exact (ZFSet.notMem_empty _ hy).elim)
      obtain ⟨x, hx, hxt⟩ := hAt hj ht
      have hxβ : x ∈ insert β β := by
        rcases (hWo.mem hx).mem_trichotomous (hWo.mem hβ) with h | h | h
        exacts [ZFSet.mem_insert_of_mem _ h, ZFSet.mem_insert_iff.mpr (.inl h),
          (hno x t hxt h).elim]
      obtain ⟨γ, hγ, hl⟩ := h x hxβ
      have hγW := hWo.isTransitive.mem_trans hγ hα
      have := (lev_iff hT ht hγW).mp (hl t ht hxt)
      exact ZFSet.mem_irrefl _ ((this.symm.trans hd) ▸ hγ : α ∈ α)
    choose c t hc hβc using hex
    refine ⟨c, fun j ↦ ⟨(hAtm (hc j)).2.2, hβc j, ?_⟩, fun j j' h ↦ ?_, fun y j j' h h' ↦ ?_⟩
    · have ht := (hAtm (hc j)).2.1
      obtain ⟨y, hy, h⟩ := hAt (hAtm (hc j)).1 (hT.2.2.2.1 _ ht _ h2)
      refine ⟨y, hy, hSm.mpr ⟨_, _, _, hc j, h, fun _ h ↦ ZFSet.mem_insert_of_mem _ h, fun h ↦ ?_⟩⟩
      exact ZFSet.mem_irrefl _ (mem_dom.mpr ⟨_, h (ZFSet.mem_insert _ _)⟩ : dom (t j) ∈ dom (t j))
    · rcases hcS h with h | ⟨i, s, s', h₁, h₂, -⟩
      · exact zfNat_injective (hAti (hc j) (h ▸ hc j')).1
      · exact zfNat_injective ((hAti (hc j) h₁).1.trans (hAti (hc j') h₂).1.symm)
    · obtain ⟨i, s, r, h₁, h₂, -⟩ := hSm.mp h
      obtain ⟨i', s', r', h₁', h₂', -⟩ := hSm.mp h'
      exact zfNat_injective ((hAti (hc j) h₂).1.trans
        ((hAti h₁ h₁').1.trans (hAti (hc j') h₂').1.symm))
  · -- antichains
    intro X hX hXW hXS hXa
    obtain ⟨α, hα, h⟩ := exists_countable_bound (N := N) hw isCountableIn_omega
      (R := fun i β ↦ ∀ s ∈ T, ∀ x ∈ X, ZFSet.pair (ZFSet.pair i s) x ∈ ι → x ∈ β) (by
        unfold Definable2; definable_terms) fun i hi ↦ by
        have hiN := TransitiveModel.trans hw hi
        let A := ZFSet.sep (fun s ↦ ∃ x ∈ X, ZFSet.pair (ZFSet.pair i s) x ∈ ι) T
        have hA : A ∈ N := sep_mem' hTN (by definable_terms)
        have hAc := hT.2.2.2.2.2 A hA ZFSet.sep_subset fun s hs s' hs' hne hss ↦ by
          obtain ⟨-, x, hx, h₁⟩ := ZFSet.mem_sep.mp hs
          obtain ⟨-, x', hx', h₂⟩ := ZFSet.mem_sep.mp hs'
          exact hXa x hx x' hx' (hSm.mpr ⟨i, s, s', h₁, h₂, hss, fun h ↦ hne (hss.antisymm h)⟩)
        obtain ⟨β, hβ, hb⟩ := exists_countable_bound (N := N) hA hAc
          (R := fun s x ↦ ZFSet.pair (ZFSet.pair i s) x ∈ ι) (by
            unfold Definable2; definable_terms) fun s hs ↦ hAt hi (ZFSet.sep_subset hs)
        refine ⟨β, hβ, fun s hs x hx h ↦ ?_⟩
        obtain ⟨y, hy, h'⟩ := hb s (ZFSet.mem_sep.mpr ⟨hs, x, hx, h⟩)
        exact hAtu h h' ▸ hy
    refine ⟨α, hα, fun x hx ↦ ?_⟩
    obtain ⟨y, -, hxy⟩ := hXS x hx
    obtain ⟨i, s, t, h₁, -⟩ := hSm.mp hxy
    obtain ⟨hi, hs, -⟩ := hAtm h₁
    obtain ⟨β, hβ, hb⟩ := h i hi
    exact hWo.mem hα |>.isTransitive.mem_trans (hb s hs x hx h₁) hβ

end TopologyByExample.Forcing.Runs
