/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FilterLaver.CoidealProper
public import TopologyByExample.Forcing.FilterLaver.Internal
public import TopologyByExample.Forcing.Model.Sections
public import TopologyByExample.Forcing.ProperIteration.Pic

/-!
# The generic real of Laver forcing relative to a family of coideals

The union of the stems of the conditions in a generic filter is a function on the natural numbers.
Suppose that for each finite sequence `t` a set of the ground model is given which meets the members
of the coideal at `t` in members. Then almost all values of the generic real belong to the set
given for the sequence of the values before. In particular the generic real grows faster than any
function of the ground model, also as a function of its earlier values, and its values at a
set `J` of places are almost contained in each set which meets the members of the coideals at
the sequences with length in `J` in members. So the values at `J` can fill a sequential
family, and those at the other places can serve another purpose.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.CoidealTree

open TransitiveModel Mathias ProperIteration

section Filter

variable {N : Set ZFSet.{u}} [TransitiveModel N] {G : Set ZFSet.{u}}
  {C D F J X Y Z s t v n k p q g : ZFSet.{u}} {hC : Family N C}

/-- The union of the stems of the conditions in `G`. -/
noncomputable def real (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun x ↦ ∃ s F, ZFSet.pair s F ∈ G ∧ x ∈ s) (ZFSet.prod ZFSet.omega ZFSet.omega)

/-- The members of the generic real. -/
theorem mem_real (hG : IsGeneric (poset hC) G) {x : ZFSet.{u}} :
    x ∈ real G ↔ ∃ s F, ZFSet.pair s F ∈ G ∧ x ∈ s := by
  refine ZFSet.mem_sep.trans (and_iff_right_of_imp ?_)
  rintro ⟨s, F, h, hx⟩
  obtain ⟨t, ht, X, -, he⟩ := (mem_poset hC).mp (hG.subset h)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom ht).1 hx)
  exact ZFSet.pair_mem_prod.mpr ⟨(isOrdinal_omega.isTransitive _ (finSeqs_dom_mem_omega ht)) ha, hb⟩

/-- The components of a condition in the filter. -/
theorem parts_of_mem (hG : IsGeneric (poset hC) G) (h : ZFSet.pair s F ∈ G) :
    s ∈ finSeqs ZFSet.omega ∧ Body N C F := by
  obtain ⟨t, ht, X, hX, he⟩ := (mem_poset hC).mp (hG.subset h)
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨ht, hX⟩

/-- The filter contains conditions with arbitrarily long stems below each of its members. -/
theorem exists_long_mem (hG : IsGeneric (poset hC) G) (h : ZFSet.pair s F ∈ G)
    (hn : n ∈ ZFSet.omega) :
    ∃ t X, ZFSet.pair t X ∈ G ∧ n ∈ dom t ∧ Reach s F t ∧ Thin t X F := by
  have hFS : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hB : bodies N C ∈ N := bodies_mem hC.mem
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  have hmN : zfNat.{u} m ∈ N := trans omega_mem hn
  obtain ⟨q, hq, ⟨t, ht, X, hX, rfl, hnt⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ ∃ t ∈ finSeqs ZFSet.omega, ∃ X ∈ bodies N C, q = ZFSet.pair t X ∧
      zfNat m ∈ dom t) (by zfdef) fun q hq _ ↦ by
      obtain ⟨s, hs, F, hF, rfl⟩ := (mem_poset hC).mp hq
      obtain ⟨t, ht, hst, hmt⟩ := hF.exists_long hC hs m
      exact ⟨_, hF.mem_P hC ht, hF.le hC hs hF ht hst .refl, t, ht, F, mem_bodies.mpr hF, rfl, hmt⟩
  obtain ⟨r, hr, h1, h2⟩ := hG.directed h hq
  obtain ⟨v, hv, Y, hY, rfl, hsv, hYF⟩ := of_le hC h1
  obtain ⟨v', hv', Y', hY', he, htv, -⟩ := of_le hC h2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨v, Y, hr, finSeqs_subset_dom_of_subset htv.1 hnt, hsv, hYF⟩

/-- The filter contains a condition. -/
theorem exists_mem (hG : IsGeneric (poset hC) G) : ∃ s F, ZFSet.pair s F ∈ G :=
  ⟨_, _, hG.one_mem⟩

/-- The generic real is a function on the natural numbers. -/
theorem isFunc_real (hG : IsGeneric (poset hC) G) :
    ZFSet.IsFunc ZFSet.omega ZFSet.omega (real G) := by
  refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
  obtain ⟨s, F, h⟩ := exists_mem hG
  obtain ⟨t, X, ht, hnt, -, -⟩ := exists_long_mem hG h hn
  obtain ⟨k, hk⟩ := mem_dom.mp hnt
  refine ⟨k, (mem_real hG).mpr ⟨t, X, ht, hk⟩, fun l hl ↦ ?_⟩
  obtain ⟨u, Y, hu, hl⟩ := (mem_real hG).mp hl
  obtain ⟨r, -, h1, h2⟩ := hG.directed ht hu
  obtain ⟨v, hv, Z, -, rfl, h1, -⟩ := of_le hC h1
  obtain ⟨v', -, Z', -, he, h2, -⟩ := of_le hC h2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact (finSeqs_isFunction hv).2 _ _ _ (h2.1 hl) (h1.1 hk)

/-- The stems of the conditions in the filter are initial segments of the generic real. -/
theorem restrict_real (hG : IsGeneric (poset hC) G) (h : ZFSet.pair s F ∈ G) (hn : n ∈ dom s) :
    restrict (real G) n = restrict s n ∧ apply (real G) n = apply s n := by
  obtain ⟨hs, -⟩ := parts_of_mem hG h
  have hsub : s ⊆ real G := fun x hx ↦ (mem_real hG).mpr ⟨s, F, h, hx⟩
  have hrf := isFunction_of_isFunc (isFunc_real hG)
  have hsf := finSeqs_isFunction hs
  refine ⟨ZFSet.ext fun x ↦ ?_, apply_eq_of_mem hrf (hsub (pair_apply_mem hsf hn))⟩
  constructor
  · intro hx
    obtain ⟨hx, a, ha, b, rfl⟩ := mem_restrict.mp hx
    have had : a ∈ dom s := (isOrdinal_omega.mem
      (finSeqs_dom_mem_omega hs)).isTransitive _ hn ha
    have := pair_apply_mem hsf had
    rw [hrf.2 _ _ _ hx (hsub this)]
    exact pair_mem_restrict.mpr ⟨this, ha⟩
  · intro hx
    obtain ⟨hx, a, ha, b, rfl⟩ := mem_restrict.mp hx
    exact pair_mem_restrict.mpr ⟨hsub hx, ha⟩

/-- If a set of the ground model meets the members of each coideal in members, almost all values
of the generic real are permitted by it. -/
theorem real_follows (hG : IsGeneric (poset hC) G) (hD : D ∈ N)
    (h : ∀ t ∈ finSeqs ZFSet.omega, ∀ A ∈ sectionOf C t, A ∩ sectionOf D t ∈ sectionOf C t) :
    ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
      apply (real G) n ∈ sectionOf D (restrict (real G) n) := by
  have hFS : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hB : bodies N C ∈ N := bodies_mem hC.mem
  have hDt : Definable1 N (fun X ↦ ∀ t ∈ finSeqs ZFSet.omega, sectionOf X t ⊆ sectionOf D t) := by
    zfdef [DefTerm.sectionOf (N := N) (.var 1) (.var 0), DefTerm.sectionOf (N :=
      N) (.const hD) (.var 0)]
  obtain ⟨q, hq, ⟨s, hs, X, hX, rfl, hXD⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem
    (Q := fun q ↦ ∃ t ∈ finSeqs ZFSet.omega, ∃ X ∈ bodies N C, q = ZFSet.pair t X ∧
      ∀ t ∈ finSeqs ZFSet.omega, sectionOf X t ⊆ sectionOf D t) (by zfdef [hDt]) fun q hq _ ↦ by
      obtain ⟨s, hs, F, hF, rfl⟩ := (mem_poset hC).mp hq
      have hsec {t} : sectionOf (F ∩ D) t = sectionOf F t ∩ sectionOf D t := ZFSet.ext fun k ↦ by
        rw [mem_sectionOf, ZFSet.mem_inter, ZFSet.mem_inter, mem_sectionOf, mem_sectionOf]
      have hY : Body N C (F ∩ D) := ⟨inter_mem hF.mem hD,
        fun _ hx ↦ hF.sub (ZFSet.mem_inter.mp hx).1, fun t ht ↦ hsec ▸ h t ht _ (hF.part t ht)⟩
      refine ⟨_, hY.mem_P hC hs, hF.thin_le hC hs hY fun t _ _ k hk ↦ ?_, s, hs, _,
        mem_bodies.mpr hY, rfl, fun t _ k hk ↦ ?_⟩ <;> rw [hsec] at hk
      · exact (ZFSet.mem_inter.mp hk).1
      · exact (ZFSet.mem_inter.mp hk).2
  refine ⟨dom s, finSeqs_dom_mem_omega hs, fun n hn hsn ↦ ?_⟩
  obtain ⟨t, Y, ht, hnt, hst, -⟩ := exists_long_mem hG hq hn
  obtain ⟨htF, -⟩ := parts_of_mem hG ht
  obtain ⟨h1, h2⟩ := restrict_real hG ht hnt
  rw [h1, h2]
  have hnd := (isOrdinal_omega.mem (finSeqs_dom_mem_omega htF)).isTransitive _ hnt
  have hr := restrict_mem_finSeqs htF hnd hn
  refine hXD _ hr (hst.2 _ hr _ (finSeqs_apply_mem_omega htF hnt) (fun x hx ↦ ?_) ?_)
  · obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp ((finSeqs_isFunc_dom hs).1 hx)
    exact pair_mem_restrict.mpr ⟨hst.1 hx, hsn ha⟩
  · rw [← restrict_succ_eq_snoc htF hnt]
    exact fun x hx ↦ (mem_restrict.mp hx).1

/-- The generic real grows faster than each function of the ground model, as a function of the
sequence of its earlier values. -/
theorem real_beyond (hG : IsGeneric (poset hC) G) (hg : g ∈ N)
    (hgf : ZFSet.IsFunc (finSeqs ZFSet.omega) ZFSet.omega g) :
    ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n →
      apply g (restrict (real G) n) ∈ apply (real G) n := by
  have hFS : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  have hgi := isFunction_of_isFunc hgf
  let D := ZFSet.pairSep (fun t k ↦ ∀ a ∈ ZFSet.omega, ZFSet.pair t a ∈ g → a ∈ k)
    (finSeqs ZFSet.omega) ZFSet.omega
  have hD : D ∈ N := pairSep_mem (by zfdef) hFS omega_mem
  have hDi {t k} : k ∈ sectionOf D t ↔ t ∈ finSeqs ZFSet.omega ∧ k ∈ ZFSet.omega ∧
    apply g t ∈ k := by
    refine mem_sectionOf.trans (ZFSet.mem_pairSep.trans ⟨?_, fun ⟨ht, hk, h⟩ ↦ ⟨t, ht, k, hk, rfl,
      fun a _ ha ↦ apply_eq_of_mem hgi ha ▸ h⟩⟩)
    rintro ⟨_, ht, _, hk, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ht, hk, h _ (apply_mem_codomain hgf ht)
      (pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ ht))⟩
  obtain ⟨m, hm, h⟩ := real_follows hG hD fun t ht A hA ↦ by
    have hH := hC.coideal t ht
    have he : A ∩ sectionOf D t = beyond (apply g t) A := ZFSet.ext fun k ↦ by
      rw [ZFSet.mem_inter, hDi, mem_beyond]
      exact ⟨fun h ↦ ⟨h.1, h.2.2.2⟩, fun h ↦ ⟨h.1, ht, (hH.inf A hA).1 h.1, h.2⟩⟩
    exact he ▸ hH.beyond_mem hA (apply_mem_codomain hgf ht)
  exact ⟨m, hm, fun n hn hmn ↦ (hDi.mp (h n hn hmn)).2.2⟩

/-- The generic real eventually dominates every function of the ground model. -/
theorem real_dominates (hG : IsGeneric (poset hC) G) (hg : g ∈ omegaFunsIn N) :
    ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n → apply g n ∈ apply (real G) n := by
  obtain ⟨hgN, hgf⟩ := mem_omegaFunsIn.mp hg
  have hgi := isFunction_of_isFunc hgf
  have hFS : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  let h := ZFSet.pairSep (fun t a ↦ ZFSet.pair (dom t) a ∈ g) (finSeqs ZFSet.omega) ZFSet.omega
  have hh : h ∈ N := pairSep_mem (by zfdef) hFS omega_mem
  have hhi {t a} (ht : t ∈ finSeqs ZFSet.omega) : ZFSet.pair t a ∈ h ↔ a = apply g (dom t) := by
    refine ZFSet.mem_pairSep.trans ⟨?_, ?_⟩
    · rintro ⟨_, -, _, -, he, h⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact (apply_eq_of_mem hgi h).symm
    · rintro rfl
      have hd := finSeqs_dom_mem_omega ht
      exact ⟨t, ht, _, apply_mem_codomain hgf hd, rfl,
        pair_apply_mem hgi ((dom_eq_of_isFunc hgf).symm ▸ hd)⟩
  have hhf : ZFSet.IsFunc (finSeqs ZFSet.omega) ZFSet.omega h := by
    refine ⟨fun z hz ↦ ?_, fun t ht ↦ ⟨_, (hhi ht).mpr rfl, fun _ h ↦ (hhi ht).mp h⟩⟩
    obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  obtain ⟨m, hm, h'⟩ := real_beyond hG hh hhf
  refine ⟨m, hm, fun n hn hmn ↦ ?_⟩
  obtain ⟨s, F, hs⟩ := exists_mem hG
  obtain ⟨t, X, ht, hnt, -⟩ := exists_long_mem hG hs hn
  obtain ⟨htF, -⟩ := parts_of_mem hG ht
  have hnd := (isOrdinal_omega.mem (finSeqs_dom_mem_omega htF)).isTransitive _ hnt
  have hr := restrict_mem_finSeqs htF hnd hn
  have := h' n hn hmn
  rw [(restrict_real hG ht hnt).1, apply_eq_of_mem (isFunction_of_isFunc hhf) ((hhi hr).mpr rfl),
    dom_restrict_of_subset hnd] at this
  exact this

/-- The values of the generic real at the places in `J` are almost contained in each set which
meets the members of the coideals at the sequences with length in `J` in members. -/
theorem real_almost_mem (hG : IsGeneric (poset hC) G) (hJ : J ∈ N) (hY : Y ∈ N)
    (h : ∀ t ∈ finSeqs ZFSet.omega, dom t ∈ J → ∀ A ∈ sectionOf C t, A ∩ Y ∈ sectionOf C t) :
    ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, m ⊆ n → n ∈ J → apply (real G) n ∈ Y := by
  have hFS : finSeqs ZFSet.omega.{u} ∈ N := finSeqs_mem_of_mem omega_mem
  let D := ZFSet.pairSep (fun t k ↦ dom t ∈ J → k ∈ Y) (finSeqs ZFSet.omega) ZFSet.omega
  have hD : D ∈ N := pairSep_mem (by zfdef) hFS omega_mem
  have hDi {t k} : k ∈ sectionOf D t ↔ t ∈ finSeqs ZFSet.omega ∧ k ∈ ZFSet.omega ∧
      (dom t ∈ J → k ∈ Y) := by
    refine mem_sectionOf.trans (ZFSet.mem_pairSep.trans ⟨?_, fun ⟨ht, hk, h⟩ ↦
      ⟨t, ht, k, hk, rfl, h⟩⟩)
    rintro ⟨_, ht, _, hk, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ht, hk, h⟩
  obtain ⟨m, hm, h'⟩ := real_follows hG hD fun t ht A hA ↦ by
    have hAo := ((hC.coideal t ht).inf A hA).1
    by_cases htJ : dom t ∈ J
    · have he : A ∩ sectionOf D t = A ∩ Y := ZFSet.ext fun k ↦ by
        rw [ZFSet.mem_inter, hDi, ZFSet.mem_inter]
        exact ⟨fun h ↦ ⟨h.1, h.2.2.2 htJ⟩, fun h ↦ ⟨h.1, ht, hAo h.1, fun _ ↦ h.2⟩⟩
      exact he ▸ h t ht htJ A hA
    · have he : A ∩ sectionOf D t = A := ZFSet.ext fun k ↦ by
        rw [ZFSet.mem_inter, hDi]
        exact ⟨And.left, fun h ↦ ⟨h, ht, hAo h, fun h ↦ (htJ h).elim⟩⟩
      exact he.symm ▸ hA
  refine ⟨m, hm, fun n hn hmn hnJ ↦ ?_⟩
  obtain ⟨s, F, hs⟩ := exists_mem hG
  obtain ⟨t, X, ht, hnt, -⟩ := exists_long_mem hG hs hn
  obtain ⟨htF, -⟩ := parts_of_mem hG ht
  have hnd := (isOrdinal_omega.mem (finSeqs_dom_mem_omega htF)).isTransitive _ hnt
  refine (hDi.mp (h' n hn hmn)).2.2 ?_
  rw [(restrict_real hG ht hnt).1, dom_restrict_of_subset hnd]
  exact hnJ

/-- The set of the values of the generic real at the places in `J`. -/
noncomputable def values (G : Set ZFSet.{u}) (J : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun k ↦ ∃ n ∈ J, ZFSet.pair n k ∈ real G) ZFSet.omega

/-- The members of the set of the values at the places in `J`. -/
theorem mem_values (hG : IsGeneric (poset hC) G) (hJ : J ⊆ ZFSet.omega) :
    k ∈ values G J ↔ ∃ n ∈ J, k = apply (real G) n := by
  have hf := isFunc_real hG
  have hfi := isFunction_of_isFunc hf
  refine ZFSet.mem_sep.trans ⟨fun ⟨_, n, hn, h⟩ ↦ ⟨n, hn, (apply_eq_of_mem hfi h).symm⟩, ?_⟩
  rintro ⟨n, hn, rfl⟩
  exact ⟨apply_mem_codomain hf (hJ hn), n, hn,
    pair_apply_mem hfi ((dom_eq_of_isFunc hf).symm ▸ hJ hn)⟩

/-- The set of the values at infinitely many places is infinite. -/
theorem values_inf (hG : IsGeneric (poset hC) G) (hJ : IsInfiniteSubOmega J) :
    IsInfiniteSubOmega (values G J) := by
  refine ⟨ZFSet.sep_subset, fun l hl ↦ ?_⟩
  have hid : ZFSet.pairSep (fun a b : ZFSet.{u} ↦ a = b) ZFSet.omega ZFSet.omega ∈
      omegaFunsIn N := by
    refine mem_omegaFunsIn.mpr ⟨pairSep_mem (by zfdef) omega_mem omega_mem, fun z hz ↦ ?_,
      fun n hn ↦ ⟨n, ZFSet.mem_pairSep.mpr ⟨n, hn, n, hn, rfl, rfl⟩, fun y hy ↦ ?_⟩⟩
    · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
    · obtain ⟨a, -, b, -, he, rfl⟩ := ZFSet.mem_pairSep.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rfl
  obtain ⟨m, hm, h⟩ := real_dominates hG hid
  obtain ⟨a, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨b, rfl⟩ := mem_omega_iff.mp hl
  obtain ⟨n, hn, hab⟩ := hJ.2 _ (zfNat_mem_omega (max a b))
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp (hJ.1 hn)
  have hab := zfNat_mem_iff.mp hab
  refine ⟨_, (mem_values hG hJ.1).mpr ⟨_, hn, rfl⟩, ?_⟩
  have := h _ (zfNat_mem_omega n) (zfNat_subset_iff.mpr (by omega))
  rw [apply_eq_of_mem (isFunction_of_isFunc (mem_omegaFunsIn.mp hid).2)
    (ZFSet.mem_pairSep.mpr ⟨_, zfNat_mem_omega n, _, zfNat_mem_omega n, rfl, rfl⟩)] at this
  obtain ⟨c, hc⟩ := mem_omega_iff.mp (apply_mem_codomain (isFunc_real hG) (zfNat_mem_omega n))
  rw [hc] at this ⊢
  have := zfNat_mem_iff.mp this
  exact zfNat_mem_iff.mpr (by omega)

/-- The values at the places in `J` are almost contained in each set which meets the members of the
coideals at the sequences with length in `J` in members. -/
theorem values_almostSubset (hG : IsGeneric (poset hC) G) (hJ : J ∈ N) (hJo : J ⊆ ZFSet.omega)
    (hY : Y ∈ N)
    (h : ∀ t ∈ finSeqs ZFSet.omega, dom t ∈ J → ∀ A ∈ sectionOf C t, A ∩ Y ∈ sectionOf C t) :
    ∃ l ∈ ZFSet.omega, ∀ k ∈ values G J, l ∈ k → k ∈ Y := by
  obtain ⟨m, hm, hall⟩ := real_almost_mem hG hJ hY h
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  have hf := isFunc_real hG
  have hb (j : ℕ) : ∃ c : ℕ, ∀ i < j, apply (real G) (zfNat i) ⊆ zfNat c := by
    induction j with
    | zero => exact ⟨0, by simp⟩
    | succ j ih =>
      obtain ⟨c, hc⟩ := ih
      obtain ⟨d, hd⟩ := mem_omega_iff.mp (apply_mem_codomain hf (zfNat_mem_omega j))
      refine ⟨max c d, fun i hi ↦ ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hi | rfl
      · exact fun _ h ↦ zfNat_subset_iff.mpr (le_max_left c d) (hc i hi h)
      · rw [hd]
        exact zfNat_subset_iff.mpr (le_max_right c d)
  obtain ⟨c, hc⟩ := hb m
  refine ⟨_, zfNat_mem_omega c, fun k hk hck ↦ ?_⟩
  obtain ⟨n, hn, rfl⟩ := (mem_values hG hJo).mp hk
  obtain ⟨i, rfl⟩ := mem_omega_iff.mp (hJo hn)
  refine hall _ (zfNat_mem_omega i) (zfNat_subset_iff.mpr (not_lt.mp fun hi ↦ ?_)) hn
  exact ZFSet.mem_irrefl _ (hc i hi hck)

end Filter

section Extension

variable (M : CTM.{u}) {C J o v : ZFSet.{u}} {hC : Family M.carrier C} {G : Set ZFSet.{u}}

/-- The generic real belongs to the extension. -/
theorem real_mem (hG : IsGeneric (poset hC) G) :
    real G ∈ (M.extend (poset hC) hG).carrier := by
  have : TransitiveModel (genericExtension M.carrier (poset hC).P G) := (M.extend _ hG).model
  have hGs := genericSet_mem_genericExtension (poset hC) hG.toIsFilter
  have hFS : finSeqs ZFSet.omega.{u} ∈ genericExtension M.carrier (poset hC).P G :=
    finSeqs_mem_of_mem omega_mem
  have hB := subset_genericExtension (poset hC) hG.one_mem (bodies_mem hC.mem)
  have he : real G = ZFSet.sep (fun x ↦ ∃ p ∈ genericSet (poset hC) G,
      ∃ s ∈ finSeqs ZFSet.omega, ∃ F ∈ bodies M.carrier C,
        p = ZFSet.pair s F ∧ x ∈ s) (ZFSet.prod ZFSet.omega ZFSet.omega) := by
    ext x
    rw [real, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun _ ↦ ⟨fun ⟨s, F, h, hx⟩ ↦ ?_, fun ⟨p, hp, s, _, F, _, he, hx⟩ ↦
      ⟨s, F, he ▸ (mem_genericSet hG.subset).mp hp, hx⟩⟩
    have hp := (mem_genericSet hG.subset).mpr h
    exact ⟨_, hp, s, (parts_of_mem hG h).1, F, mem_bodies.mpr (parts_of_mem hG h).2, rfl, hx⟩
  rw [he]
  exact sep_mem_of_definable (M := genericExtension M.carrier (poset hC).P G) (by zfdef)
    (prod_mem omega_mem omega_mem)

/-- The set of the values at the places in a set of the ground model belongs to the extension. -/
theorem values_mem (hG : IsGeneric (poset hC) G) (hJ : J ∈ M.carrier) :
    values G J ∈ (M.extend (poset hC) hG).carrier := by
  have hJ' := subset_genericExtension (poset hC) hG.one_mem hJ
  have : TransitiveModel (genericExtension M.carrier (poset hC).P G) := (M.extend _ hG).model
  have h : real G ∈ genericExtension M.carrier (poset hC).P G := real_mem M hG
  exact sep_mem_of_definable (M := genericExtension M.carrier (poset hC).P G) (by zfdef) omega_mem

/-- If the sets of a family meet the members of the coideals at the sequences with length in an
infinite set of the ground model in members, the family has an infinite pseudo-intersection in
the extension. -/
theorem isFilledIn_extend (hG : IsGeneric (poset hC) G) (hJ : J ∈ M.carrier)
    (hJi : IsInfiniteSubOmega J) (ho : o ∈ M.carrier) (hv : v ∈ M.carrier)
    (h : ∀ t ∈ finSeqs ZFSet.omega, dom t ∈ J → ∀ a ∈ o, ∀ A ∈ sectionOf C t,
    A ∩ sectionOf v a ∈ sectionOf C t) :
    IsFilledIn (M.extend (poset hC) hG).carrier o v := by
  refine ⟨values G J, values_mem M hG hJ, fun k hk ↦ ?_, fun a ha ↦ ?_⟩
  · obtain ⟨n, hn, hkn⟩ := (values_inf hG hJi).2 k hk
    exact ⟨n, (values_inf hG hJi).1 hn, hkn, hn⟩
  · obtain ⟨l, hl, h'⟩ := values_almostSubset hG hJ hJi.1 (sectionOf_mem hv (trans ho ha))
      fun t ht htJ ↦ h t ht htJ a ha
    exact ⟨l, hl, fun n _ hln hn ↦ mem_sectionOf.mp (h' n hn hln)⟩

/-- The poset satisfies the isomorphism condition. -/
theorem poset_isPicIn {V : Set ZFSet.{u}} [TransitiveModel V] {C : ZFSet.{u}} (hC : Family V C) :
    IsPicIn V (poset hC) := by
  have h1 : aleph1In V ∈ V := aleph1In_mem
  have hr : IsRegularCardinalIn V (aleph1In V) := isRegularCardinalIn_aleph1In
  have hw := omega_mem_heredCardLtIn h1 hr.1 omega_mem_aleph1In
  have hF := finSeqs_mem_heredCardLtIn h1 hr omega_mem_aleph1In hw
  refine isPicIn_of_countable (poset_isProper hC) fun p hp ↦ ?_
  obtain ⟨s, hs, F, hF', rfl⟩ := (mem_poset hC).mp hp
  exact pair_mem_heredCardLtIn h1 hr omega_mem_aleph1In (heredCardLtIn_isTransitive h1 hr.1 _ hF hs)
    (subset_mem_heredCardLtIn_of_mem h1 hr.1 hF'.mem
      (prod_mem_heredCardLtIn h1 hr omega_mem_aleph1In hF hw) hF'.sub)

end Extension

end TopologyByExample.Forcing.CoidealTree
