/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.CoidealFusion
public import TopologyByExample.Forcing.FilterMiller.Param
public import TopologyByExample.Forcing.Model.Sections
import TopologyByExample.Forcing.LaverHitting.Fusion

/-!
# Laver forcing relative to a family of coideals is proper

Finitely many open sets which together are dense below a condition are decided by a condition with
the same stem, and a dense set has a countable part which is predense below some condition with the
same stem. A fusion of such steps inside a countable elementary submodel gives a generic condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CoidealTree

open TransitiveModel Mathias PPointLimit
open LaverHitting (definable2_predense)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {A C D F G K R S X Y s t u v x y k l p q r θ : ZFSet.{u}}

section Decide

variable (hC : Family V C)

/-- A set is predense below a condition if it is predense below all conditions with one more
term. -/
theorem Body.predense_join (hF : Body V C F) (hs : s ∈ finSeqs ZFSet.omega)
    (h : ∀ k ∈ sectionOf F s, IsPredenseBelow (poset hC) D (ZFSet.pair (snoc s k) F)) :
    IsPredenseBelow (poset hC) D (ZFSet.pair s F) := by
  intro r hr
  obtain ⟨t, ht, X, hX, rfl, hst, hXF⟩ := of_le hC hr
  rcases hst.eq_or_first hs ht with rfl | ⟨k, hk, hkF, hkt⟩
  · obtain ⟨k, hk, hkX, -⟩ := hX.exists_large hC hs ZFSet.omega_zero
    have hsk := snoc_mem_finSeqs hs hk
    obtain ⟨a, ha, w, hw, h1, h2⟩ := h k (hXF s hs (fun _ h ↦ h) hkX) _
      (hF.thin_le hC hsk hX (hXF.mono (subset_snoc _ _)))
    exact ⟨a, ha, w, hw, h1.trans (hX.le hC hs hX hsk (.step .refl hs hk hkX) .refl), h2⟩
  · exact h k hkF _ (hF.le hC (snoc_mem_finSeqs hs hk) hX ht
      (hst.of_le (subset_snoc _ _) hkt) hXF)

/-- Predensity passes to stronger conditions with the same stem. -/
theorem hereditary_predense : Hereditary V C fun t F ↦
    IsPredenseBelow (poset hC) D (ZFSet.pair t F) :=
  fun _ ht _ _ hF hG hGF h ↦ predense_mono _ h (hF.thin_le hC ht hG hGF)

include hC in
/-- A condition with the same stem decides whether a set is predense below some stronger
condition. -/
theorem Body.decide_predense (hF : Body V C F) (hs : s ∈ finSeqs ZFSet.omega) (hD : D ∈ V) :
    ∃ G, Body V C G ∧ Thin s G F ∧ (IsPredenseBelow (poset hC) D (ZFSet.pair s G) ∨
      ∀ q, (poset hC).Le q (ZFSet.pair s G) → ¬ IsPredenseBelow (poset hC) D q) := by
  have hd := definable1_isPredenseBelow (poset hC) hD
  rcases hF.pure_decision hC (Q := fun t F ↦ IsPredenseBelow (poset hC) D (ZFSet.pair t F))
    (hd.app (.pair (.var 0) (.var 1))) (hereditary_predense hC)
    (fun t ht F hF h ↦ hF.predense_join hC ht h) hs with ⟨G, hG, hGF, h⟩ | ⟨G, hG, hGF, h⟩
  · exact ⟨G, hG, hGF, .inl h⟩
  · refine ⟨G, hG, hGF, .inr fun q hq ↦ ?_⟩
    obtain ⟨t, ht, X, hX, rfl, hst, hXG⟩ := of_le hC hq
    exact h t ht hst X hX (hXG.trans (hGF.mono hst.1))

/-- If finitely many sets together are dense below a condition, one of them is predense below a
condition with the same stem. -/
theorem Body.exists_colour (hF : Body V C F) (hs : s ∈ finSeqs ZFSet.omega) {ι : Type*} [Finite ι]
    (E : ι → ZFSet.{u}) (hE : ∀ i, E i ∈ V) (hcov : ∀ r, (poset hC).Le r (ZFSet.pair s F) →
      ∃ i, ∃ a ∈ E i, (poset hC).Le a r) :
    ∃ G, Body V C G ∧ Thin s G F ∧ ∃ i, IsPredenseBelow (poset hC) (E i) (ZFSet.pair s G) := by
  let P := poset hC
  have key (U : Set ι) (hU : U.Finite) : ∃ G, Body V C G ∧ Thin s G F ∧
      ((∃ i, IsPredenseBelow P (E i) (ZFSet.pair s G)) ∨
        ∀ i ∈ U, ∀ q, P.Le q (ZFSet.pair s G) → ¬ IsPredenseBelow P (E i) q) := by
    induction U, hU using Set.Finite.induction_on with
    | empty => exact ⟨F, hF, .refl, .inr fun _ h ↦ h.elim⟩
    | @insert i U _ _ ih =>
      obtain ⟨G, hG, hGF, h⟩ := ih
      rcases h with h | h
      · exact ⟨G, hG, hGF, .inl h⟩
      obtain ⟨X, hX, hXG, h'⟩ := hG.decide_predense hC hs (hE i)
      refine ⟨X, hX, hXG.trans hGF, ?_⟩
      rcases h' with h' | h'
      · exact .inl ⟨i, h'⟩
      refine .inr fun j hj q hq ↦ ?_
      rcases hj with rfl | hj
      · exact h' q hq
      · exact h j hj q (hq.trans (hG.thin_le hC hs hX hXG))
  obtain ⟨G, hG, hGF, h⟩ := key Set.univ Set.finite_univ
  rcases h with h | h
  · exact ⟨G, hG, hGF, h⟩
  · obtain ⟨i, a, ha, har⟩ := hcov _ (hF.thin_le hC hs hG hGF)
    exact (h i trivial a har fun w hw ↦ ⟨a, ha, w, hw.mem_left, .refl hw.mem_left, hw⟩).elim

/-- A dense set has a countable subset which is predense below a condition with the same stem. -/
theorem Body.exists_countable (hF : Body V C F) (hs : s ∈ finSeqs ZFSet.omega) (hD : D ∈ V)
    (hd : ∀ r, (poset hC).Le r (ZFSet.pair s F) → ∃ a ∈ D, (poset hC).Le a r) :
    ∃ G, Body V C G ∧ Thin s G F ∧ ∃ E ∈ V, E ⊆ D ∧ IsCountableIn V E ∧
      IsPredenseBelow (poset hC) E (ZFSet.pair s G) := by
  let P := poset hC
  have hBV : bodies V C ∈ V := bodies_mem hC.mem
  have hle := definable_le P
  have hth := definable_thin (N := V)
  have hR0 : Definable2 V (fun t X ↦ ∃ a ∈ D, P.Le (ZFSet.pair t X) a) := by zfdef [hle]
  obtain ⟨G, hG, hGF, h⟩ := hF.fusion hs (S := bodies V C)
    (Q := fun t X ↦ (∃ a ∈ D, P.Le (ZFSet.pair t X) a) ∨
      ∀ Y ∈ bodies V C, Thin t Y X → ¬ ∃ a ∈ D, P.Le (ZFSet.pair t Y) a)
    (by zfdef [hR0, hth]) (fun t ht X Y hX hY hYX h ↦ h.imp
      (fun ⟨a, ha, hl⟩ ↦ ⟨a, ha, (hX.thin_le hC ht hY hYX).trans hl⟩)
      fun h Z hZ hZY ↦ h Z hZ (hZY.trans hYX)) hBV (fun X hX ↦ mem_bodies.mp hX)
    (mem_bodies.mpr hF) fun t ht _ X hX _ ↦ by
      by_cases he : ∃ Y ∈ bodies V C, Thin t Y X ∧ ∃ a ∈ D, P.Le (ZFSet.pair t Y) a
      · obtain ⟨Y, hY, hYX, h⟩ := he
        exact ⟨Y, hY, hYX, .inl h⟩
      · exact ⟨X, hX, .refl, .inr fun Y hY hYX h ↦ he ⟨Y, hY, hYX, h⟩⟩
  refine ⟨G, hG, hGF, ?_⟩
  have hGV := hG.mem
  have hFS : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  let I := ZFSet.sep (fun t ↦ ∃ a ∈ D, P.Le (ZFSet.pair t G) a) (finSeqs ZFSet.omega)
  have hI : I ∈ V := sep_mem_of_definable (by zfdef [hle]) hFS
  obtain ⟨f, hf, hff, hfR⟩ := Singular.select_rel hI hD (R := fun t a ↦ P.Le (ZFSet.pair t G) a)
    (by zfdef [hle]) fun t ht ↦ (ZFSet.mem_sep.mp ht).2
  have hfi := isFunction_of_isFunc hff
  have hIc : IsCountableIn V (dom f) := by
    rw [dom_eq_of_isFunc hff]
    exact isCountableIn_of_subset hI hFS ZFSet.sep_subset isCountableIn_finSeqs_omega
  refine ⟨ran f, ran_mem hf, fun a ha ↦ ?_, countable_ran_of_isFunction hf hfi hIc,
    fun r hr ↦ ?_⟩
  · obtain ⟨t, ht⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hff.1 ht)).2
  obtain ⟨a, haD, har⟩ := hd r (hr.trans (hF.thin_le hC hs hG hGF))
  obtain ⟨t, ht, X, hX, rfl, hst, hXG⟩ := of_le hC (har.trans hr)
  obtain ⟨b, hbD, hb⟩ := (h t ht hst).resolve_right fun h ↦ h X (mem_bodies.mpr hX) hXG
    ⟨_, haD, .refl har.mem_left⟩
  have htI : t ∈ I := ZFSet.mem_sep.mpr ⟨ht, b, hbD, hb⟩
  have hp := pair_apply_mem hfi ((dom_eq_of_isFunc hff).symm ▸ htI)
  exact ⟨_, mem_ran.mpr ⟨t, hp⟩, _, har.mem_left, har,
    (hG.thin_le hC ht hX hXG).trans (hfR _ _ hp)⟩

end Decide

section Proper

variable (hC : Family V C)

include hC in
/-- Countably many requirements, each of which can be met inside a submodel, are met densely below
one condition. -/
theorem Body.fusion_model (hK : K ∈ V) (hsK : finSeqs ZFSet.omega ⊆ K) (hF : Body V C F)
    (hs : s ∈ finSeqs ZFSet.omega) (hFK : F ∈ K)
    {Q : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hQ : Definable3 V Q)
    (hh : ∀ n, Hereditary V C (Q n))
    (hd : ∀ n : ℕ, ∀ t ∈ finSeqs ZFSet.omega, t ∈ K → Reach s F t → ∀ X ∈ K, Body V C X →
      Thin t X F → ∃ Y ∈ K, Body V C Y ∧ Thin t Y X ∧ Q (zfNat n) t Y) :
    ∃ G, Body V C G ∧ Thin s G F ∧ ∀ (n : ℕ) r, (poset hC).Le r (ZFSet.pair s G) →
      ∃ t ∈ finSeqs ZFSet.omega, ∃ X, Body V C X ∧ (poset hC).Le (ZFSet.pair t X) r ∧
        Reach s G t ∧ Thin t X G ∧ Q (zfNat n) t X := by
  refine hF.fusion_dense hC hs hQ hh (S := bodies V C ∩ K) (inter_mem (bodies_mem hC.mem) hK)
    (fun X hX ↦ mem_bodies.mp (ZFSet.mem_inter.mp hX).1)
    (ZFSet.mem_inter.mpr ⟨mem_bodies.mpr hF, hFK⟩) fun n t ht hst X hX hXF ↦ ?_
  obtain ⟨hX, hXK⟩ := ZFSet.mem_inter.mp hX
  obtain ⟨Y, hYK, hY, h⟩ := hd n t ht (hsK ht) hst X hXK (mem_bodies.mp hX) hXF
  exact ⟨Y, ZFSet.mem_inter.mpr ⟨mem_bodies.mpr hY, hYK⟩, h⟩

/-- **Laver forcing relative to a family of selective coideals is proper.** -/
theorem poset_isProper : IsProperIn V (poset hC) := by
  let P := poset hC
  have hP := P.P_mem
  have hF : finSeqs ZFSet.omega.{u} ∈ V := finSeqs_mem_of_mem omega_mem
  have hB : bodies V C ∈ V := bodies_mem hC.mem
  have hW : powersetIn V P.P ∈ V := powersetIn_mem hP
  have hpre := definable2_predense P
  have hth := definable_thin (N := V)
  have hco := definable1_isCountableIn (M := V)
  obtain ⟨T₁, h₁, hT₁⟩ := code_sections (V := V) (domains := [powersetIn V P.P, bodies V C,
    finSeqs ZFSet.omega]) hB (by simp [hB, hF, hW]) (R := fun ν ↦ Thin (ν 3) (ν 0) (ν 2) ∧
      ∃ E ∈ powersetIn V P.P, E ⊆ ν 1 ∧ IsCountableIn V E ∧
        IsPredenseBelow P E (ZFSet.pair (ν 3) (ν 0)))
    (by zfdef [hpre, hco, hth])
  obtain ⟨T₂, h₂, hT₂⟩ := code_sections (V := V) (domains := [powersetIn V P.P, bodies V C,
    finSeqs ZFSet.omega]) hW (by simp [hB, hF, hW]) (R := fun ν ↦ ν 0 ⊆ ν 1 ∧
      IsCountableIn V (ν 0) ∧ IsPredenseBelow P (ν 0) (ZFSet.pair (ν 3) (ν 2)))
    (by zfdef [hpre, hco])
  refine FilterMiller.isProperIn_of_param (pair_mem hF (pair_mem h₁ h₂))
    fun θ K hm hPK _ hcK x hx hxK ↦ ?_
  obtain ⟨hcK, hK⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hcK
  obtain ⟨n₁, n₂⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hK
  have hsK : finSeqs ZFSet.omega ⊆ K := elemSubmodel_countable_subset hm.mem hm.regular
    hm.omega hm.elem.2.2 hcK isCountableIn_finSeqs_omega
  have hKV := hm.elem.1
  obtain ⟨s, hs, A, hA, rfl⟩ := (mem_poset hC).mp hx
  obtain ⟨-, hAK⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 hxK
  obtain ⟨e, he, hen⟩ := hasSurjectionIn_of_hasInjectionIn hKV omega_mem hxK hm.elem.2.1
  let Good (D : ZFSet.{u}) := D ⊆ P.P ∧ ∀ x ∈ P.P, ∃ y ∈ D, P.Le y x
  let R (n t X : ZFSet.{u}) := ∀ D ∈ K, ZFSet.pair n D ∈ e → Good D →
    IsPredenseBelow P (D ∩ K) (ZFSet.pair t X)
  have hle := definable_le P
  have hint : Definable3 V (fun D t X ↦ IsPredenseBelow P (D ∩ K) (ZFSet.pair t X)) := by
    have : Definable2 V (fun D q ↦ ∀ r ∈ P.P, P.Le r q →
        ∃ a ∈ D, a ∈ K ∧ ∃ w ∈ P.P, P.Le w r ∧ P.Le w a) := by zfdef [hle]
    have h2 : Definable2 V (fun D q ↦ IsPredenseBelow P (D ∩ K) q) := this.of_iff fun ρ _ ↦
      ⟨fun h r hr ↦ let ⟨a, h1, h2, h3⟩ := h r hr.mem_left hr
        ⟨a, ZFSet.mem_inter.mpr ⟨h1, h2⟩, h3⟩, fun h r _ hr ↦ let ⟨a, h1, h3⟩ := h r hr
          ⟨a, (ZFSet.mem_inter.mp h1).1, (ZFSet.mem_inter.mp h1).2, h3⟩⟩
    zfdef [h2]
  have hR : Definable3 V R := by unfold R Good; zfdef [hint, hle]
  obtain ⟨G, hG, hGA, hall⟩ := hA.fusion_model hC hKV hsK hs hAK hR
    (fun n t ht X Y hX hY hYX h D hD hn hg ↦
      predense_mono _ (h D hD hn hg) (hX.thin_le hC ht hY hYX)) fun n t ht htK _ X hXK hX _ ↦ by
      by_cases hex : ∃ D ∈ K, ZFSet.pair (zfNat n) D ∈ e ∧ Good D
      · obtain ⟨D, hD, hnD, hDP, hDd⟩ := hex
        have hDV := hm.trans hD
        have hDW : D ∈ powersetIn V P.P := (mem_powersetIn hP).mpr ⟨hDV, hDP⟩
        obtain ⟨Y, hYK, hY⟩ := hm.pick (hT₁ θ K hm n₁ [D, X, t] (.cons ⟨hD, hDW⟩
          (.cons ⟨hXK, mem_bodies.mpr hX⟩ (.cons ⟨htK, ht⟩ .nil)))) (by
            obtain ⟨Y, hY, hYX, E, hE, hED, hEc, hEp⟩ := hX.exists_countable hC ht hDV
              fun r hr ↦ hDd r hr.mem_left
            exact ⟨Y, ZFSet.mem_sep.mpr ⟨mem_bodies.mpr hY, hYX, E, (mem_powersetIn hP).mpr
              ⟨hE, fun _ h ↦ hDP (hED h)⟩, hED, hEc, hEp⟩⟩)
        obtain ⟨hYB, hYX, hE⟩ := ZFSet.mem_sep.mp hY
        obtain ⟨E, hEK, hE⟩ := hm.pick (hT₂ θ K hm n₂ [D, Y, t] (.cons ⟨hD, hDW⟩
          (.cons ⟨hYK, hYB⟩ (.cons ⟨htK, ht⟩ .nil)))) (by
            obtain ⟨E, hE, h'⟩ := hE
            exact ⟨E, ZFSet.mem_sep.mpr ⟨hE, h'⟩⟩)
        obtain ⟨-, hED, hEc, hEp⟩ := ZFSet.mem_sep.mp hE
        have hEK' := elemSubmodel_countable_subset hm.mem hm.regular hm.omega hm.elem.2.2 hEK hEc
        refine ⟨Y, hYK, mem_bodies.mp hYB, hYX, fun D' _ hnD' _ r hr ↦ ?_⟩
        obtain rfl := (isFunction_of_isFunc hen.1).2 _ _ _ hnD hnD'
        obtain ⟨a, ha, h'⟩ := hEp r hr
        exact ⟨a, ZFSet.mem_inter.mpr ⟨hED ha, hEK' ha⟩, h'⟩
      · exact ⟨X, hXK, hX, .refl, fun D hD hn hg ↦ (hex ⟨D, hD, hn, hg⟩).elim⟩
  refine ⟨_, hG.mem_P hC hs, hA.thin_le hC hs hG hGA, hG.mem_P hC hs, fun D hD hDP hDd r hr ↦ ?_⟩
  obtain ⟨n, hn, hnD⟩ := hen.2 D hD
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨t, -, X, -, hXr, -, -, hXR⟩ := hall n r hr
  obtain ⟨a, ha, w, hw, hwX, hwa⟩ := hXR D hD hnD ⟨hDP, hDd⟩ _ (.refl hXr.mem_left)
  exact ⟨a, ha, w, hw, hwX.trans hXr, hwa⟩

end Proper

end TopologyByExample.Forcing.CoidealTree
