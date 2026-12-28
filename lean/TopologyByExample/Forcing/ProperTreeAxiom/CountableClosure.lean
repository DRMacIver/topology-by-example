/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Definability.Choice
public import TopologyByExample.Forcing.PartitionForcing.Definability
public import TopologyByExample.Forcing.ProperTreeAxiom.TreeFusion

/-!
# Countable sets closed under choices, with a node of a Souslin tree

Let `A` and `B` be sets with an order, where the elements of `B` are countable sets, and let `Φ` be
a relation between elements of `A`, points, and nodes of a Souslin tree. Suppose that for all `q`
in `A`, `b` in `B` and densely many nodes `s` there is `c` below `b` such that for each point `y`
of `c` some `q'` below `q` satisfies `Φ q' y s`. Then there are countable subsets of `A` and `B`
and one node which have the same property. The countable sets are the parts of `A` and `B` in a
countable elementary submodel.

* `exists_countable_closure`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.FiniteChains

open Forcing TransitiveModel TreePoset FarRelationRows PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
variable {A B I W K a₀ b₀ t₀ f q x y D E θ : ZFSet.{u}} {L : ZFSet.{u} → ZFSet.{u} → Prop}
variable {Φ : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A submodel is closed under its functions. -/
private theorem apply_in (hK : Model V θ K) (hE : E ∈ K) (hf : f ∈ K)
    (hff : ZFSet.IsFunc D E f) (hx : x ∈ K) (hxD : x ∈ D) : apply f x ∈ K := by
  have hF := isFunction_of_isFunc hff
  have hp := pair_apply_mem hF ((dom_eq_of_isFunc hff).symm ▸ hxD)
  obtain ⟨y, hy, hyx⟩ := hK.pick (hK.section_mem hE hf hx)
    ⟨_, ZFSet.mem_sep.mpr ⟨apply_mem_codomain hff hxD, hp⟩⟩
  rwa [apply_eq_of_mem hF (ZFSet.mem_sep.mp hyx).2]

/-- Countably many nodes with a property which is dense above `t₀`. -/
private theorem exists_countable_nodes (hW : W ∈ V) (hWT : IsBinarySouslinTreeIn V W)
    (ht₀ : t₀ ∈ W) {P : ZFSet.{u} → Prop} (hP : Definable1 V P)
    (h : ∀ x ∈ W, t₀ ⊆ x → ∃ s ∈ W, x ⊆ s ∧ P s) :
    ∃ N ∈ ctbl V W, (∀ s ∈ N, P s) ∧ ∀ x ∈ W, t₀ ⊆ x → ∃ y ∈ W, x ⊆ y ∧ ∃ s ∈ N, s ⊆ y := by
  have ht₀V := TransitiveModel.trans hW ht₀
  let D := ZFSet.sep (fun s ↦ P s ∨ ∀ w ∈ W, s ⊆ w → ¬ t₀ ⊆ w) W
  have hDd : Definable1 V fun s ↦ P s ∨ ∀ w ∈ W, s ⊆ w → ¬ t₀ ⊆ w :=
    .or hP (.ball' (.const hW) (.imp (.subset' (.var 1) (.var 0))
      (.not (.subset' (.const ht₀V) (.var 0)))))
  obtain ⟨N, hN, hND, hNa, hNm⟩ := exists_maxAntichain_in_dense hW hWT
    (sep_mem_of_definable hDd hW) (W := D) ZFSet.sep_subset fun x hx ↦ by
      by_cases hx' : ∃ w ∈ W, x ⊆ w ∧ t₀ ⊆ w
      · obtain ⟨w, hw, hxw, htw⟩ := hx'
        obtain ⟨s, hs, hws, h⟩ := h w hw htw
        exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, .inl h⟩, fun _ h ↦ hws (hxw h)⟩
      · push Not at hx'
        exact ⟨x, ZFSet.mem_sep.mpr ⟨hx, .inr hx'⟩, fun _ h ↦ h⟩
  have hNW : N ⊆ W := fun s hs ↦ ZFSet.sep_subset (hND hs)
  have hM : ZFSet.sep P N ∈ V := sep_mem_of_definable hP hN
  refine ⟨ZFSet.sep P N, (mem_ctbl hW).mpr ⟨hM, fun s hs ↦ hNW (ZFSet.sep_subset hs),
    isCountableIn_of_subset hM hN ZFSet.sep_subset (hWT.2.2.2.2.2 N hN hNW hNa)⟩,
    fun s hs ↦ (ZFSet.mem_sep.mp hs).2, fun x hx htx ↦ ?_⟩
  obtain ⟨s, hs, hsx⟩ := hNm x hx
  have hsW := hNW hs
  have key {y : ZFSet.{u}} (hy : y ∈ W) (hsy : s ⊆ y) (hxy : x ⊆ y) : P s :=
    (ZFSet.mem_sep.mp (hND hs)).2.resolve_right fun h ↦ h y hy hsy fun _ h ↦ hxy (htx h)
  rcases hsx with hsx | hsx
  · exact ⟨x, hx, fun _ h ↦ h, s, ZFSet.mem_sep.mpr ⟨hs, key hx hsx fun _ h ↦ h⟩, hsx⟩
  · exact ⟨s, hsW, hsx, s, ZFSet.mem_sep.mpr ⟨hs, key hsW (fun _ h ↦ h) hsx⟩, fun _ h ↦ h⟩

/-- **Countable closure.** A property of the elements of `A` and `B` which holds at densely many
nodes above `t₀` holds in countable subsets of `A` and `B` at one node. -/
theorem exists_countable_closure (hW : W ∈ V) (hWT : IsBinarySouslinTreeIn V W) (hA : A ∈ V)
    (hB : B ∈ V) (hI : I ∈ V) (hL : Definable2 V L) (hΦ : Definable3 V Φ)
    (hBc : ∀ c ∈ B, c ⊆ I ∧ IsCountableIn V c)
    (hr : ∀ q ∈ A, ∀ y ∈ I, ∀ s ∈ W, ∀ t ∈ W, s ⊆ t → Φ q y s → Φ q y t) (ha₀ : a₀ ∈ A)
    (hb₀ : b₀ ∈ B) (ht₀ : t₀ ∈ W)
    (h : ∀ q ∈ A, ∀ b ∈ B, ∀ x ∈ W, t₀ ⊆ x → ∃ s ∈ W, x ⊆ s ∧
      ∃ c ∈ B, L c b ∧ ∀ y ∈ c, ∃ q' ∈ A, L q' q ∧ Φ q' y s) :
    ∃ C ∈ ctbl V A, ∃ D ∈ ctbl V B, a₀ ∈ C ∧ b₀ ∈ D ∧ ∃ t ∈ W, t₀ ⊆ t ∧
      ∀ q ∈ C, ∀ b ∈ D, ∃ c ∈ D, L c b ∧ ∀ y ∈ c, ∃ q' ∈ C, L q' q ∧ Φ q' y t := by
  have ht₀V := TransitiveModel.trans hW ht₀
  have hcW := ctbl_mem hW
  have hAB := prod_mem hA hB
  -- the property of a pair `i`, a node `s` and a set `c`
  let Ψ (i s c : ZFSet.{u}) := L c (snd i) ∧ ∀ y ∈ c, ∃ q' ∈ A, L q' (fst i) ∧ Φ q' y s
  have hΨ : Definable3 V Ψ := by
    refine .and (hL.app (.var 2) (defTerm_snd (.var 0))) (.ball' (.var 2) (.bex' (.const hA)
      (.and (hL.app (.var 0) (defTerm_fst (.var 2))) (hΦ.app (.var 0) (.var 1) (.var 3)))))
  have hΨe : Definable2 V fun i s ↦ ∃ c ∈ B, Ψ i s c :=
    .bex' (.const hB) (hΨ.app (.var 1) (.var 2) (.var 0))
  obtain ⟨g₁, hg₁, hgf₁, hgs₁⟩ := exists_selector_of_definable hAB hcW
    (P := fun i N ↦ (∀ s ∈ N, ∃ c ∈ B, Ψ i s c) ∧
      ∀ x ∈ W, t₀ ⊆ x → ∃ y ∈ W, x ⊆ y ∧ ∃ s ∈ N, s ⊆ y)
    (.and (.ball' (.var 1) (hΨe.app (.var 1) (.var 0)))
      (.ball' (.const hW) (.imp (.subset' (.const ht₀V) (.var 0)) (.bex' (.const hW)
        (.and (.subset' (.var 1) (.var 0)) (.bex' (.var 3) (.subset' (.var 0) (.var 1))))))))
    fun i hi ↦ by
      obtain ⟨q, hq, b, hb, rfl⟩ := ZFSet.mem_prod.mp hi
      refine exists_countable_nodes hW hWT ht₀
        (hΨe.app (.const (TransitiveModel.trans hAB hi)) (.var 0)) fun x hx htx ↦ ?_
      obtain ⟨s, hs, hxs, c, hc, h⟩ := h q hq b hb x hx htx
      refine ⟨s, hs, hxs, c, hc, ?_⟩
      simpa only [Ψ, fst_pair, snd_pair] using h
  let D₂ := ZFSet.sep (fun p ↦ ∃ c ∈ B, Ψ (fst p) (snd p) c) (ZFSet.prod (ZFSet.prod A B) W)
  have hD₂d : Definable1 V fun p ↦ ∃ c ∈ B, Ψ (fst p) (snd p) c :=
    hΨe.app (defTerm_fst (.var 0)) (defTerm_snd (.var 0))
  have hD₂ : D₂ ∈ V := sep_mem_of_definable hD₂d (prod_mem hAB hW)
  obtain ⟨g₂, hg₂, hgf₂, hgs₂⟩ := exists_selector_of_definable hD₂ hB
    (P := fun p c ↦ Ψ (fst p) (snd p) c)
    (hΨ.app (defTerm_fst (.var 0)) (defTerm_snd (.var 0)) (.var 1))
    fun p hp ↦ (ZFSet.mem_sep.mp hp).2
  let Θ (p q' : ZFSet.{u}) := L q' (fst (fst p)) ∧ Φ q' (snd p) (snd (fst p))
  have hΘ : Definable2 V Θ := .and (hL.app (.var 1) (defTerm_fst (defTerm_fst (.var 0))))
    (hΦ.app (.var 1) (defTerm_snd (.var 0)) (defTerm_snd (defTerm_fst (.var 0))))
  let D₃ := ZFSet.sep (fun p ↦ ∃ q' ∈ A, Θ p q') (ZFSet.prod (ZFSet.prod A W) I)
  have hD₃d : Definable1 V fun p ↦ ∃ q' ∈ A, Θ p q' :=
    .bex' (.const hA) (hΘ.app (.var 1) (.var 0))
  have hD₃ : D₃ ∈ V := sep_mem_of_definable hD₃d (prod_mem (prod_mem hA hW) hI)
  obtain ⟨g₃, hg₃, hgf₃, hgs₃⟩ := exists_selector_of_definable hD₃ hA hΘ
    fun p hp ↦ (ZFSet.mem_sep.mp hp).2
  obtain ⟨θ, K, hK, hl⟩ := exists_model_list (V := V)
    [A, B, ctbl V W, g₁, g₂, g₃, a₀, b₀] (by
      simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
      exacts [hA, hB, hcW, hg₁, hg₂, hg₃, TransitiveModel.trans hA ha₀,
        TransitiveModel.trans hB hb₀])
  simp only [List.mem_cons, List.not_mem_nil, or_false, forall_eq_or_imp, forall_eq] at hl
  obtain ⟨hAK, hBK, hWK, hg₁K, hg₂K, hg₃K, haK, hbK⟩ := hl
  have hKV : K ∈ V := hK.elem.1
  have hin {Y : ZFSet.{u}} (hY : Y ∈ V) : K ∩ Y ∈ ctbl V Y := by
    have h := inter_mem hKV hY
    exact (mem_ctbl hY).mpr ⟨h, fun _ h ↦ (ZFSet.mem_inter.mp h).2,
      isCountableIn_of_subset h hKV (fun _ h ↦ (ZFSet.mem_inter.mp h).1) hK.elem.2.1⟩
  have hiK := (mem_ctbl hAB).mp (hin hAB)
  obtain ⟨t, ht, htt, htN⟩ := exists_node hW hWT hiK.1 hiK.2.2
    (H := fun i x ↦ ∃ s ∈ apply g₁ i, s ⊆ x)
    (.bex' (.apply (.const hg₁) (.var 0)) (.subset' (.var 0) (.var 2)))
    (fun i _ y _ w _ hyw ⟨s, hs, hsy⟩ ↦ ⟨s, hs, fun _ h ↦ hyw (hsy h)⟩) ht₀
    fun i hi ↦ (hgs₁ i (hiK.2.1 hi)).2
  refine ⟨K ∩ A, hin hA, K ∩ B, hin hB, ZFSet.mem_inter.mpr ⟨haK, ha₀⟩,
    ZFSet.mem_inter.mpr ⟨hbK, hb₀⟩, t, ht, htt, fun q hq b hb ↦ ?_⟩
  obtain ⟨hqK, hqA⟩ := ZFSet.mem_inter.mp hq
  obtain ⟨hbK, hbB⟩ := ZFSet.mem_inter.mp hb
  have hiAB : ZFSet.pair q b ∈ ZFSet.prod A B := ZFSet.pair_mem_prod.mpr ⟨hqA, hbB⟩
  have hiK' := hK.pair hqK hbK
  obtain ⟨s, hs, hst⟩ := htN _ (ZFSet.mem_inter.mpr ⟨hiK', hiAB⟩)
  have hNm := (mem_ctbl hW).mp (apply_mem_codomain hgf₁ hiAB)
  have hsW := hNm.2.1 hs
  have hsK := hK.countable_subset (apply_in hK hWK hg₁K hgf₁ hiK' hiAB) hNm.2.2 hs
  have hpD : ZFSet.pair (ZFSet.pair q b) s ∈ D₂ := ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hiAB, hsW⟩, by
      rw [fst_pair, snd_pair]
      exact (hgs₁ _ hiAB).1 s hs⟩
  have hc := hgs₂ _ hpD
  have hcB := apply_mem_codomain hgf₂ hpD
  have hcK := apply_in hK hBK hg₂K hgf₂ (hK.pair hiK' hsK) hpD
  set c := apply g₂ (ZFSet.pair (ZFSet.pair q b) s) with hcd
  simp only [Ψ, fst_pair, snd_pair] at hc
  refine ⟨c, ZFSet.mem_inter.mpr ⟨hcK, hcB⟩, hc.1, fun y hy ↦ ?_⟩
  have hyK := hK.countable_subset hcK (hBc c hcB).2 hy
  have hyI := (hBc c hcB).1 hy
  have hpD' : ZFSet.pair (ZFSet.pair q s) y ∈ D₃ := ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hqA, hsW⟩, hyI⟩, by
      simpa only [Θ, fst_pair, snd_pair] using hc.2 y hy⟩
  have hq' := hgs₃ _ hpD'
  have hqA' := apply_mem_codomain hgf₃ hpD'
  simp only [Θ, fst_pair, snd_pair] at hq'
  exact ⟨_, ZFSet.mem_inter.mpr ⟨apply_in hK hAK hg₃K hgf₃ (hK.pair (hK.pair hqK hsK) hyK)
    hpD', hqA'⟩, hq'.1, hr _ hqA' y hyI s hsW t ht hst hq'.2⟩

end TopologyByExample.FiniteChains
