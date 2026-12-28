/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TreeGuess
public import TopologyByExample.OpenProblems.Resolved.TreeChain
import TopologyByExample.Forcing.Layer025
import TopologyByExample.Forcing.Examples.OCADefs

/-!
# Dense sets of nodes of the generic tree

Every dense set of nodes of the generic tree is met by all but `ℵ₁` of the rows. The conditions
which decide the dense set involve only `ℵ₁` indices. For any other index the row in a condition can
be replaced by a copy of another row without affecting these conditions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

universe u

namespace TopologyByExample.OpenProblems.Resolved.LuzinTree

open Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M] {κ : ZFSet.{u}}

/-- The row at an index which does not occur in the second condition can be replaced by another
row, if the two rows agree below the height of the first condition. -/
theorem exists_replace (hκ : κ ∈ M) {A δ s A' δ' s' A'' δ'' s'' b c : ZFSet.{u}}
    (h : IsCond M κ A δ s) (h1 : Ext A δ s A' δ' s') (h2 : Ext A δ s A'' δ'' s'') (hb : b ∈ A)
    (hc : c ∈ A) (hb' : b ∉ A'') (hbc : Agr s δ' b c) :
    ∃ t, IsCond M κ A δ t ∧ Ext A δ t A' δ' s' ∧ Ext A δ t A'' δ'' s'' ∧ Agr t δ c b := by
  have hA := h.mem hκ
  have hδ := h.height_mem
  have hs := h.2.2.2.1
  have hbM := TransitiveModel.trans hA hb
  have hcM := TransitiveModel.trans hA hc
  let t := ZFSet.sep (fun z ↦ ∃ a ∈ A, ∃ ξ ∈ δ, z = ZFSet.pair a ξ ∧
    ((a ≠ b ∧ ZFSet.pair a ξ ∈ s) ∨ (a = b ∧ ZFSet.pair c ξ ∈ s))) (ZFSet.prod A δ)
  have ht : t ∈ M := TransitiveModel.sep_mem_of_definable (by zfdef)
    (TransitiveModel.prod_mem hA hδ)
  have hm (a) (ha : a ∈ A) (ξ) (hξ : ξ ∈ δ) : ZFSet.pair a ξ ∈ t ↔
      (a ≠ b ∧ ZFSet.pair a ξ ∈ s) ∨ (a = b ∧ ZFSet.pair c ξ ∈ s) := by
    refine ZFSet.mem_sep.trans ⟨?_, fun h' ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hξ⟩, a, ha, ξ, hξ, rfl,
      h'⟩⟩
    rintro ⟨-, a', -, ξ', -, he, h'⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h'
  have hne (a) (ha : a ∈ A) (hab : a ≠ b) (ξ) (hξ : ξ ∈ δ) :
      ZFSet.pair a ξ ∈ t ↔ ZFSet.pair a ξ ∈ s := by
    rw [hm a ha ξ hξ]
    exact ⟨fun h' ↦ h'.elim And.right fun h' ↦ (hab h'.1).elim, fun h' ↦ .inl ⟨hab, h'⟩⟩
  have heq (ξ) (hξ : ξ ∈ δ) : ZFSet.pair b ξ ∈ t ↔ ZFSet.pair c ξ ∈ s := by
    rw [hm b hb ξ hξ]
    exact ⟨fun h' ↦ h'.elim (fun h' ↦ (h'.1 rfl).elim) And.right, fun h' ↦ .inr ⟨rfl, h'⟩⟩
  have hcb : Agr t δ c b := fun ξ hξ ↦ by
    by_cases hcb : c = b
    · rw [hcb]
    · rw [hne c hc hcb ξ hξ, heq ξ hξ]
  have hlow (a) (ha : a ∈ A) (ξ) (hξ : ξ ∈ δ') : ZFSet.pair a ξ ∈ t ↔ ZFSet.pair a ξ ∈ s := by
    by_cases hab : a = b
    · rw [hab, heq ξ (h1.2.1 hξ)]
      exact (hbc ξ hξ).symm
    · exact hne a ha hab ξ (h1.2.1 hξ)
  refine ⟨t, ⟨h.1, h.2.1, h.2.2.1, ht, fun z hz ↦ ?_⟩, ⟨h1.1, h1.2.1, fun a ha ξ hξ ↦
    (hlow a (h1.1 ha) ξ hξ).trans (h1.2.2.1 a ha ξ hξ), fun x hx ↦ ?_⟩, ⟨h2.1, h2.2.1,
      fun a ha ξ hξ ↦ (hne a (h2.1 ha) (fun he ↦ hb' (he ▸ ha)) ξ (h2.2.1 hξ)).trans
        (h2.2.2.1 a ha ξ hξ), fun x hx ↦ ?_⟩, hcb⟩
  · obtain ⟨a, ha, ξ, hξ, he⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
    exact ⟨a, ha, ξ, hξ, he⟩
  · obtain ⟨a, ha, hax⟩ := h1.2.2.2 x hx
    refine ⟨a, ha, fun ξ hξ ↦ ?_⟩
    rw [hlow a (h1.1 ha) ξ hξ, hlow x hx ξ hξ]
    exact hax ξ hξ
  · by_cases hxb : x = b
    · obtain ⟨a, ha, hac⟩ := h2.2.2.2 c hc
      refine ⟨a, ha, fun ξ hξ ↦ ?_⟩
      rw [hne a (h2.1 ha) (fun he ↦ hb' (he ▸ ha)) ξ (h2.2.1 hξ), hxb, heq ξ (h2.2.1 hξ)]
      exact hac ξ hξ
    · obtain ⟨a, ha, hax⟩ := h2.2.2.2 x hx
      refine ⟨a, ha, fun ξ hξ ↦ ?_⟩
      rw [hne a (h2.1 ha) (fun he ↦ hb' (he ▸ ha)) ξ (h2.2.1 hξ), hne x hx hxb ξ (h2.2.1 hξ)]
      exact hax ξ hξ

/-- The conditions occurring in a function with `ℵ₁` antichains as values have together at most `ℵ₁`
indices. -/
theorem exists_indices (hCH : CHIn M) (hκ : κ ∈ M) (h0 : ∅ ∈ κ) {F X : ZFSet.{u}} (hF : F ∈ M)
    (hX : X ∈ M) (hXi : HasInjectionIn M X (aleph1In M))
    (hff : ZFSet.IsFunc X (antichainsIn M (treePoset M κ hκ h0)) F) :
    ∃ C ∈ M, HasInjectionIn M C (aleph1In M) ∧
      ∀ x ∈ X, ∀ A δ s, tr A δ s ∈ apply F x → A ⊆ C := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hw : ZFSet.omega ⊆ aleph1In M := omega_subset_aleph1In
  have hfn := isFunction_of_isFunc hff
  have hval (x) (hx : x ∈ X) := (mem_antichainsIn _).mp (apply_mem_codomain hff hx)
  have hU : ZFSet.sUnion (ran F) ∈ M := TransitiveModel.sUnion_mem (ran_mem hF)
  have hUi : HasInjectionIn M (ZFSet.sUnion (ran F)) (aleph1In M) :=
    hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In hw hX hXi hF hfn
      (dom_eq_of_isFunc hff) fun x hx ↦
        hasAleph2CC_treePoset hCH hκ h0 _ (hval x hx).1 (hval x hx).2
  obtain ⟨H, hH, hhf, hHm⟩ := exists_selector_of_definable hU (cntSubsetsIn_mem hκ)
    (P := fun u A ↦ ∃ δ ∈ M, ∃ s ∈ M, u = tr A δ s) (by unfold tr; zfdef) fun u hu ↦ by
      obtain ⟨w, hw, huw⟩ := ZFSet.mem_sUnion.mp hu
      obtain ⟨x, hx⟩ := mem_ran.mp hw
      have hxX := (ZFSet.pair_mem_prod.mp (hff.1 hx)).1
      have := (hval x hxX).2.1 ((apply_eq_of_mem hfn hx).symm ▸ huw)
      obtain ⟨A, δ, s, rfl, h⟩ := exists_of_mem_P hκ h0 this
      exact ⟨A, h.1, δ, h.height_mem, s, h.2.2.2.1, rfl⟩
  refine ⟨ZFSet.sUnion (ran H), TransitiveModel.sUnion_mem (ran_mem hH),
    hasInjectionIn_sUnion_of_indexed_card h1 isCardinalIn_aleph1In hw hU hUi hH
      (isFunction_of_isFunc hhf) (dom_eq_of_isFunc hhf) fun u hu ↦ ?_,
    fun x hx A δ s hu a ha ↦ ?_⟩
  · obtain ⟨hA, -, hc⟩ := (mem_cntSubsetsIn hκ).mp (apply_mem_codomain hhf hu)
    exact hasInjectionIn_trans hA TransitiveModel.omega_mem h1 hc
      (hasInjectionIn_of_subset TransitiveModel.omega_mem hw)
  · have huU : tr A δ s ∈ ZFSet.sUnion (ran F) := ZFSet.mem_sUnion.mpr ⟨_,
      mem_ran.mpr ⟨x, pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hx)⟩, hu⟩
    obtain ⟨δ', -, s', -, he⟩ := hHm _ huU
    exact ZFSet.mem_sUnion.mpr ⟨_, mem_ran.mpr ⟨_, pair_apply_mem (isFunction_of_isFunc hhf)
      ((dom_eq_of_isFunc hhf).symm ▸ huU)⟩, (tr_inj.mp he).1 ▸ ha⟩

/-- Every dense set of nodes of the generic tree is met by all but `ℵ₁` of the rows. -/
theorem gen_dense {hκ : κ ∈ M} {h0 : ∅ ∈ κ} {G : Set ZFSet.{u}} {E D F : ZFSet.{u}}
    (hCH : CHIn M) (hG : IsGeneric (treePoset M κ hκ h0) G) (hE : ∀ z, z ∈ E ↔ InGen G z)
    (hκ1 : aleph1In M ⊆ κ) (hF : F ∈ M) (hff : ZFSet.IsFunc (ZFSet.prod (aleph1In M) (aleph1In M))
      (antichainsIn M (treePoset M κ hκ h0)) F)
    (hD : ∀ x ∈ ZFSet.prod (aleph1In M) (aleph1In M), x ∈ D ↔ ∃ u ∈ apply F x, u ∈ G)
    (hd : ∀ a ∈ aleph1In M, ∀ δ ∈ aleph1In M, ∃ c ∈ aleph1In M, ∃ η ∈ aleph1In M,
      ZFSet.pair c η ∈ D ∧ δ ⊆ η ∧ Agr E δ a c) :
    ∃ C ∈ M, HasInjectionIn M C (aleph1In M) ∧ ∀ b ∈ κ, b ∉ C →
      ∃ c ∈ aleph1In M, ∃ η ∈ aleph1In M, ZFSet.pair c η ∈ D ∧ Agr E η c b := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h11 := TransitiveModel.prod_mem h1 h1
  obtain ⟨C, hC, hCi, hCm⟩ := exists_indices hCH hκ h0 hF h11
    (hasInjectionIn_card_prod_self h1 isCardinalIn_aleph1In omega_subset_aleph1In) hff
  refine ⟨C, hC, hCi, fun b hb hbC ↦ ?_⟩
  have hbM := TransitiveModel.trans hκ hb
  have hfn := isFunction_of_isFunc hff
  have hP := (treePoset M κ hκ h0).P_mem
  have hwit {a ξ u : ZFSet.{u}} (ha : a ∈ aleph1In M) (hξ : ξ ∈ aleph1In M) :
      Wit M F a ξ u ↔ u ∈ apply F (ZFSet.pair a ξ) := by
    have hx := ZFSet.pair_mem_prod.mpr ⟨ha, hξ⟩
    constructor
    · rintro ⟨w, -, hw, hu⟩
      exact (apply_eq_of_mem hfn hw).symm ▸ hu
    · exact fun hu ↦ ⟨_, TransitiveModel.trans (antichainsIn_mem _) (apply_mem_codomain hff hx),
        pair_apply_mem hfn ((dom_eq_of_isFunc hff).symm ▸ hx), hu⟩
  have hle := definable_le (treePoset M κ hκ h0)
  obtain ⟨r, hr, A, -, δ, -, s, -, rfl, hbA, c, hc, η, hη, hcA, hηδ, hag, u, hu, hw, hru⟩ :=
    CohenSymmetry.meets_of_cofinal hG (Q := fun r ↦ ∃ A ∈ M, ∃ δ ∈ M, ∃ s ∈ M,
      r = tr A δ s ∧ b ∈ A ∧ ∃ c ∈ aleph1In M, ∃ η ∈ aleph1In M, c ∈ A ∧ η ⊆ δ ∧ Agr s η c b ∧
        ∃ u ∈ (treePoset M κ hκ h0).P, Wit M F c η u ∧ (treePoset M κ hκ h0).Le r u)
      (by unfold tr Agr Wit; zfdef [hle]) fun p hp ↦ by
      obtain ⟨A₁, δ₁, s₁, hq, hqp, hb₁, -⟩ :=
        gen_cover hG hp hb (omega_subset_aleph1In ZFSet.omega_zero)
      have hc₁ := (mem_P hκ h0).mp (hG.subset hq)
      obtain ⟨a, ha, hab⟩ := gen_rep hG hE hκ1 hb hc₁.2.2.1
      obtain ⟨c, hc, η, hη, hcη, hδη, hac⟩ := hd a ha δ₁ hc₁.2.2.1
      have hx := ZFSet.pair_mem_prod.mpr ⟨hc, hη⟩
      obtain ⟨u, hu, huG⟩ := (hD _ hx).mp hcη
      obtain ⟨t, ht, htq, htu⟩ := hG.directed hq huG
      obtain ⟨A, δ, s, hr, hrt, hcA, hηδ⟩ := gen_cover hG ht (hκ1 hc) hη
      have hcr := (mem_P hκ h0).mp (hG.subset hr)
      have hrq := ((le_iff hκ h0).mp (hrt.trans htq)).2.2
      obtain ⟨A₂, δ₂, s₂, rfl, hc₂⟩ := exists_of_mem_P hκ h0 (hG.subset huG)
      have hru := ((le_iff hκ h0).mp (hrt.trans htu)).2.2
      have hηδ' := (isOrdinal_aleph1In.mem hcr.2.2.1).isTransitive _ hηδ
      obtain ⟨t', ht', hq', hu', hcb⟩ := exists_replace hκ hcr hrq hru (hrq.1 hb₁) hcA
        (fun hb₂ ↦ hbC (hCm _ hx _ _ _ hu hb₂)) (fun ξ hξ ↦ by
          rw [← gen_iff hG.toIsFilter hE hr (hrq.1 hb₁) (hrq.2.1 hξ),
            ← gen_iff hG.toIsFilter hE hr hcA (hrq.2.1 hξ)]
          exact (hab ξ hξ).symm.trans (hac ξ hξ))
      exact ⟨_, (mem_P hκ h0).mpr ht', ((le_iff hκ h0).mpr ⟨ht', hc₁, hq'⟩).trans hqp, A,
        ht'.mem hκ, δ, ht'.height_mem, t', ht'.2.2.2.1, rfl, hrq.1 hb₁, c, hc, η, hη, hcA, hηδ',
        hcb.mono hηδ', _, hG.subset huG, (hwit hc hη).mpr hu, (le_iff hκ h0).mpr ⟨ht', hc₂, hu'⟩⟩
  refine ⟨c, hc, η, hη, (hD _ (ZFSet.pair_mem_prod.mpr ⟨hc, hη⟩)).mpr
    ⟨u, (hwit hc hη).mp hw, hG.upward hr hu hru⟩, fun ξ hξ ↦ ?_⟩
  rw [gen_iff hG.toIsFilter hE hr hcA (hηδ hξ), gen_iff hG.toIsFilter hE hr hbA (hηδ hξ)]
  exact hag ξ hξ

end TopologyByExample.OpenProblems.Resolved.LuzinTree
