/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ProperModels.NarrowPoset
public import TopologyByExample.Forcing.ProperPreservation.Intervals
public import TopologyByExample.Forcing.SouslinFree.Countable.Chains
import TopologyByExample.Forcing.Model.Elements
import TopologyByExample.Forcing.Model.Naturals
import TopologyByExample.Forcing.RandomSouslin.Unbounded

/-!
# Narrow sets and reals which are constant on intervals

The forcing with pairs `(s, Y)` of a finite sequence and a narrow set preserves the sets of triples
`(l, k, c)` which are closed under shrinking intervals. The proof uses that the sets are closed.

Let a table name a set of triples with arbitrarily late intervals. For each finite sequence `s`
there is a value `c` such that no condition `(s, Y)` bounds the intervals with the value `c`. The
sets of a given width are compact. So for each `m` there is a number `n` such that each condition
`(s, Y)` with `Y` of this width allows a part of `[m + 1, n)` with the value `c`. The triples
`(m + 1, n, c)` form a test which depends only on `s`, the width and `c`.

Compactness of the thin sets of a fixed width gives a finite bound
on the answers needed to cover them. This both bounds the end point
of an interval and yields tests for arbitrary families of chains.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.ProperPreservation

open TransitiveModel RowHitting PartitionForcing Hechler ProperIteration Narrow
open LaverHitting (choices)

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- **Compactness.** A sequence of subsets of `ω` in the model has a cluster point in the model. -/
theorem exists_clusterPoint {T : ZFSet.{u}} (hT : T ∈ V) : ∃ Y ∈ V, Y ⊆ ZFSet.omega ∧
    ∀ k ∈ ZFSet.omega.{u}, ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ∈ n ∧
      ∀ i ∈ k, i ∈ Y ↔ ZFSet.pair n i ∈ T := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hB : rndBinSeqs.{u} ∈ V := rndBinSeqs_mem
  have h1 : zfNat.{u} 1 ∈ V := TransitiveModel.trans hω (zfNat_mem_omega 1)
  -- The tree of the sequences with which infinitely many sets agree.
  let S := ZFSet.sep (fun t ↦ ∀ m ∈ ZFSet.omega.{u}, ∃ n ∈ ZFSet.omega.{u}, m ∈ n ∧
    ∀ i ∈ dom t, ZFSet.pair i (zfNat 1) ∈ t ↔ ZFSet.pair n i ∈ T) rndBinSeqs
  have hS : S ∈ V := sep_mem_of_definable (by zfdef) hB
  have h0 : (∅ : ZFSet.{u}) ∈ S := ZFSet.mem_sep.mpr ⟨empty_mem_rndBinSeqs, fun m hm ↦
    ⟨_, ZFSet.omega_succ hm, ZFSet.mem_insert _ _, fun i hi ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp hi
      exact (ZFSet.notMem_empty _ hy).elim⟩⟩
  have hsnoc {t n c : ZFSet.{u}} (ht : t ∈ rndBinSeqs.{u}) (hc : c ∈ zfNat.{u} 2)
      (h : ∀ i ∈ dom t, ZFSet.pair i (zfNat 1) ∈ t ↔ ZFSet.pair n i ∈ T)
      (hd : zfNat.{u} 1 = c ↔ ZFSet.pair n (dom t) ∈ T) :
      ∀ i ∈ dom (snoc t c), ZFSet.pair i (zfNat 1) ∈ snoc t c ↔ ZFSet.pair n i ∈ T := by
    have htF := rndBinSeqs_subset_finSeqs ht
    intro i hi
    rw [dom_snoc htF (isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2) hc)] at hi
    rw [mem_snoc]
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · rw [← hd]
      refine ⟨fun h ↦ ?_, fun h ↦ .inl (by rw [h])⟩
      rcases h with h | h
      · exact (ZFSet.pair_inj.mp h).2
      · exact (ZFSet.mem_irrefl _ (mem_dom.mpr ⟨_, h⟩)).elim
    · rw [← h i hi]
      refine ⟨fun h ↦ h.resolve_left fun h ↦ ?_, .inr⟩
      exact ZFSet.mem_irrefl _ ((ZFSet.pair_inj.mp h).1 ▸ hi)
  have hPr : rndIsPrunedTree S := by
    refine ⟨⟨ZFSet.sep_subset, fun s hs m hm hms ↦ ?_⟩, h0, fun s hs ↦ ?_⟩
    · obtain ⟨hs, h⟩ := ZFSet.mem_sep.mp hs
      refine ZFSet.mem_sep.mpr ⟨rndBinSeqs_isPrunedTree.1.2 s hs m hm hms, fun a ha ↦ ?_⟩
      obtain ⟨n, hn, han, h⟩ := h a ha
      refine ⟨n, hn, han, fun i hi ↦ ?_⟩
      obtain ⟨y, hy⟩ := mem_dom.mp hi
      obtain ⟨hy, j, hj, z, hz⟩ := mem_restrict.mp hy
      obtain rfl := (ZFSet.pair_inj.mp hz).1
      rw [← h i (hms hj), mem_restrict]
      exact ⟨fun h ↦ h.1, fun h ↦ ⟨h, i, hj, _, rfl⟩⟩
    · obtain ⟨hs, h⟩ := ZFSet.mem_sep.mp hs
      by_contra! hno
      have hno {c : ZFSet.{u}} (hc : c ∈ zfNat.{u} 2) : ∃ m ∈ ZFSet.omega.{u},
          ∀ n ∈ ZFSet.omega.{u}, m ∈ n → ¬ ∀ i ∈ dom (snoc s c),
            ZFSet.pair i (zfNat 1) ∈ snoc s c ↔ ZFSet.pair n i ∈ T := by
        by_contra! hyes
        exact hno c hc (ZFSet.mem_sep.mpr ⟨snoc_mem_rndBinSeqs hs hc, hyes⟩)
      obtain ⟨m, hm, h2⟩ := hno zero_mem_two
      obtain ⟨m', hm', h3⟩ := hno zfNat_one_mem_two
      obtain ⟨n, hn, hmn, h⟩ := h _ (union_mem_omega hm hm')
      by_cases hd : ZFSet.pair n (dom s) ∈ T
      · exact h3 n hn (mem_of_subset_of_mem hm' hn (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hmn)
          (hsnoc hs zfNat_one_mem_two h (iff_of_true rfl hd))
      · exact h2 n hn (mem_of_subset_of_mem hm hn (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hmn)
          (hsnoc hs zero_mem_two h (iff_of_false empty_ne_zfNat_one.symm hd))
  obtain ⟨x, hx, hxS⟩ := exists_branch_of_rndIsPrunedTree hS hPr
  obtain ⟨hxV, hxf⟩ := mem_cantorRealsIn.mp hx
  refine ⟨ZFSet.sep (fun i ↦ ZFSet.pair i (zfNat 1) ∈ x) ZFSet.omega,
    sep_mem_of_definable (by zfdef) hω, ZFSet.sep_subset, fun k hk m hm ↦ ?_⟩
  obtain ⟨j, rfl⟩ := mem_omega_iff.mp hk
  have ht := (inTreeBody_iff_restrict hxf).mp hxS j
  obtain ⟨n, hn, hmn, h⟩ := (ZFSet.mem_sep.mp ht).2 m hm
  refine ⟨n, hn, hmn, fun i hi ↦ ?_⟩
  have hiω := isOrdinal_omega.isTransitive _ hk hi
  obtain ⟨y, hy, -⟩ := hxf.2 i hiω
  rw [← h i (mem_dom.mpr ⟨y, mem_restrict.mpr ⟨hy, i, hi, y, rfl⟩⟩), ZFSet.mem_sep, mem_restrict]
  exact ⟨fun h ↦ ⟨h.2, i, hi, _, rfl⟩, fun h ↦ ⟨hiω, h.1⟩⟩

/-- If the initial segments of `Y` agree with those of sets of width `w`, then `Y` has width
`w`. -/
theorem thin_of_agree {L Y : ZFSet.{u}} {w : ℕ} (hYω : Y ⊆ ZFSet.omega)
    (h : ∀ k ∈ ZFSet.omega.{u}, ∃ Z, Z ⊆ ZFSet.omega ∧ Thin L (zfNat.{u} w) Z ∧
      ∀ i ∈ k, i ∈ Y → i ∈ Z) : Thin L (zfNat.{u} w) Y := by
  rw [thin_iff hYω]
  intro n hn
  by_contra! hlt
  obtain ⟨A, hA, hAc⟩ := Set.exists_subset_encard_eq (Order.add_one_le_of_lt hlt)
  have hAf : A.Finite := Set.finite_of_encard_eq_coe (k := w + 1) (by simpa using hAc)
  obtain ⟨k, hk, hAk⟩ := exists_omega_bound_finite hAf fun a ha ↦ hYω (hA ha).1
  obtain ⟨Z, hZω, hZ, hYZ⟩ := h k hk
  have := Set.encard_le_encard (show A ⊆ {i | i ∈ Z ∧ ZFSet.pair i n ∈ L} from fun a ha ↦
    ⟨hYZ a (hAk a ha) (hA ha).1, (hA ha).2⟩)
  rw [hAc] at this
  exact absurd (this.trans ((thin_iff hZω).mp hZ n hn)) (by
    rw [not_le]
    exact_mod_cast Nat.lt_succ_self w)

/-- Some extension of the condition `(s, Y)` puts `i` into the set named by the table `D`. -/
private def Puts (V : Set ZFSet.{u}) (L P R e D s Y i : ZFSet.{u}) : Prop :=
  ∃ t ∈ P, ∃ v ∈ natSeqs.{u}, ∃ Z ∈ V, IsNarrow ZFSet.omega natSeqs L Z ∧
    ZFSet.pair t (ZFSet.pair v Z) ∈ e ∧ NLe ZFSet.omega v Z s Y ∧
      ∃ a ∈ P, ZFSet.pair a i ∈ D ∧ ZFSet.pair t a ∈ R

section Copy

variable {L e D p : ZFSet.{u}} {Q : ForcingPoset V}
  (h : IsCopy V ZFSet.omega natSeqs L Q.le Q.P e)
include h

omit h in
private theorem Puts.mono {s Y Z i : ZFSet.{u}} (hi : Puts V L Q.P Q.le e D s Y i) (hZ : Z ⊆ Y) :
    Puts V L Q.P Q.le e D s Z i := by
  obtain ⟨t, ht, v, hv, W, hW, hW', hc, hle, ha⟩ := hi
  exact ⟨t, ht, v, hv, W, hW, hW', hc, ⟨hle.1, hZ.trans hle.2.1, fun j hj ↦ hle.2.2 j (hZ hj)⟩, ha⟩

/-- For each finite sequence there is a value which no narrow set bounds. -/
private theorem exists_value (ht : SetTable Q (intervalRows p) D) {s : ZFSet.{u}}
    (hs : s ∈ natSeqs.{u}) : ∃ c ∈ zfNat.{u} 2, ∀ Y ∈ V, IsNarrow ZFSet.omega natSeqs L Y →
      ∀ m ∈ ZFSet.omega.{u}, ∃ l ∈ ZFSet.omega.{u}, ∃ k ∈ ZFSet.omega.{u}, m ∈ l ∧
        ∃ i ∈ ZFSet.omega.{u}, Codes p l k c i ∧ Puts V L Q.P Q.le e D s Y i := by
  by_contra! hno
  obtain ⟨Y, hY, hY', m, hm, h1⟩ := hno _ zero_mem_two
  obtain ⟨Z, hZ, hZ', n, hn, h2⟩ := hno _ zfNat_one_mem_two
  have hU := union_mem hY hZ
  have hU' := hY'.union hZ'
  obtain ⟨ξ, hξ, hξs⟩ := h.surj s hs _ hU hU'
  obtain ⟨i, hi, hrow, a, ha, haξ, hai⟩ := ht ξ hξ _ (union_mem_omega hm hn)
  obtain ⟨-, -, l, hl, k, hk, c, hc, hml, hci⟩ := mem_intervalRows.mp hrow
  obtain ⟨v, hv, W, hW, hW', hav⟩ := h.total a ha
  have hP : Puts V L Q.P Q.le e D s (Y ∪ Z) i := ⟨a, ha, v, hv, W, hW, hW', hav,
    (h.le_iff a ha ξ hξ v hv s hs W hW _ hU hW' hU' hav hξs).mp haξ, a, ha, hai, Q.le_refl _ ha⟩
  rcases eq_zero_or_one_of_mem_two hc with rfl | rfl
  · exact h1 l hl k hk (mem_of_subset_of_mem hm hl (fun _ h ↦ ZFSet.mem_union.mpr (.inl h)) hml)
      i hi hci (Puts.mono hP fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
  · exact h2 l hl k hk (mem_of_subset_of_mem hn hl (fun _ h ↦ ZFSet.mem_union.mpr (.inr h)) hml)
      i hi hci (Puts.mono hP fun _ h ↦ ZFSet.mem_union.mpr (.inr h))

/-- If every narrow side condition permits an answer with some parameter
`k`, then at fixed width it suffices to consider finitely many parameters. -/
private theorem finite_choices (hL : L ∈ V) (he : e ∈ V) (hD : D ∈ V)
    {s w : ZFSet.{u}} (hs : s ∈ natSeqs.{u}) (hw : w ∈ ZFSet.omega.{u})
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 V R)
    (hgood : ∀ Y ∈ V, IsNarrow ZFSet.omega natSeqs L Y →
      ∃ k ∈ ZFSet.omega.{u}, ∃ j ∈ ZFSet.omega.{u}, R k j ∧ Puts V L Q.P Q.le e D s Y j) :
    ∃ n ∈ ZFSet.omega.{u}, ∀ Y ∈ V, Y ⊆ ZFSet.omega → Thin L w Y →
      ∃ k ∈ n, ∃ j ∈ ZFSet.omega.{u}, R k j ∧ Puts V L Q.P Q.le e D s Y j := by
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hF : natSeqs.{u} ∈ V := natSeqs_mem
  have hP := Q.P_mem
  have hle := Q.le_mem
  have hsV := TransitiveModel.trans hF hs
  have hwV := TransitiveModel.trans hω hw
  have hPω : powersetIn V ZFSet.omega ∈ V := powersetIn_mem hω
  by_contra! hno
  let B (n Y : ZFSet.{u}) := Thin L w Y ∧ ∀ k ∈ n,
    ∀ j ∈ ZFSet.omega.{u}, R k j → ¬ Puts V L Q.P Q.le e D s Y j
  have hB : Definable2 V B := by
    unfold B Thin Puts IsNarrow NLe
    zfdef [hR]
  obtain ⟨f, hf, hff, hfB⟩ := exists_selector_of_definable hω hPω hB fun n hn ↦ by
    obtain ⟨Y, hY, hYω, hbad⟩ := hno n hn
    exact ⟨Y, (mem_powersetIn hω).mpr ⟨hY, hYω⟩, hbad⟩
  have hfun := isFunction_of_isFunc hff
  have hfn {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) :=
    (mem_powersetIn hω).mp (apply_mem_codomain hff hn)
  let T := ZFSet.pairSep (fun n i ↦ ∃ Y ∈ powersetIn V ZFSet.omega, ZFSet.pair n Y ∈ f ∧ i ∈ Y)
    ZFSet.omega ZFSet.omega
  have hT : T ∈ V := pairSep_mem (by zfdef) hω hω
  have hTm {n i : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair n i ∈ T ↔ i ∈ apply f n := by
    refine pair_mem_pairSep.trans ⟨?_, fun hi ↦ ⟨hn, (hfn hn).2 hi, _,
      apply_mem_codomain hff hn, pair_apply_mem hfun ((dom_eq_of_isFunc hff).symm ▸ hn), hi⟩⟩
    rintro ⟨-, -, Y, -, hY, hi⟩
    exact apply_eq_of_mem hfun hY ▸ hi
  obtain ⟨Y, hY, hYω, hcl⟩ := exists_clusterPoint hT
  have hYw : Thin L w Y := by
    obtain ⟨w, rfl⟩ := mem_omega_iff.mp hw
    refine thin_of_agree hYω fun k hk ↦ ?_
    obtain ⟨n, hn, -, hag⟩ := hcl k hk ∅ ZFSet.omega_zero
    exact ⟨_, (hfn hn).2, (hfB n hn).1, fun i hi hiY ↦ (hTm hn).mp ((hag i hi).mp hiY)⟩
  obtain ⟨k, hk, j, hj, hRj, t, ht, v, hv, W, hW, hW', htv, hle', a, ha, haj, hta⟩ :=
    hgood Y hY ⟨hYω, w, hw, hYw⟩
  -- One of the sets avoids the new terms of the sequence.
  obtain ⟨b, hb, hbv⟩ := exists_omega_bound_finite (finite_ran_of_mem_finSeqs hv) fun i hi ↦ by
    obtain ⟨n, hn⟩ := mem_ran.mp hi
    exact (ZFSet.pair_mem_prod.mp ((finSeqs_isFunc_dom hv).1 hn)).2
  obtain ⟨n, hn, hkn, hag⟩ := hcl b hb k hk
  obtain ⟨hZw, hbad⟩ := hfB n hn
  obtain ⟨hZ, hZω⟩ := hfn hn
  have hZ' : IsNarrow ZFSet.omega natSeqs L (apply f n) := ⟨hZω, w, hw, hZw⟩
  have hU := union_mem hW hZ
  have hU' := hW'.union hZ'
  obtain ⟨t', ht', htv'⟩ := h.surj v hv _ hU hU'
  refine hbad k hkn j hj hRj
    ⟨t', ht', v, hv, _, hU, hU', htv', ⟨hle'.1, fun _ h ↦ ZFSet.mem_union.mpr (.inr h),
      fun i hi q hq hqi ↦ ?_⟩, a, ha, haj, Q.le_trans ?_ hta⟩
  · exact hle'.2.2 i ((hag i (hbv i (mem_ran.mpr ⟨q, hqi⟩))).mpr ((hTm hn).mpr hi)) q hq hqi
  · exact (h.le_iff t' ht' t ht v hv v hv _ hU W hW hU' hW' htv' htv).mpr
      ⟨fun _ h ↦ h, fun _ h ↦ ZFSet.mem_union.mpr (.inl h), fun _ _ _ _ h ↦ h⟩

/-- One test for each stem and width suffices. -/
private theorem tests_of_choices (hL : L ∈ V) (he : e ∈ V)
    {J R r : ZFSet.{u}} (hr : r ∈ V)
    (hgood : ∀ D ∈ V, IndexedRows.SetTable J Q R D → ∀ s ∈ natSeqs.{u}, ∀ w ∈ ZFSet.omega.{u},
      ∀ m ∈ J, ∃ i ∈ ZFSet.omega.{u}, ZFSet.pair m i ∈ R ∧
        ∀ Y ∈ V, Y ⊆ ZFSet.omega → Thin L w Y → ∃ j ∈ ZFSet.omega.{u},
          ZFSet.pair i j ∈ r ∧ Puts V L Q.P Q.le e D s Y j) :
    IndexedRows.HasTests J V Q R r := by
  intro D hD ht
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hF : natSeqs.{u} ∈ V := natSeqs_mem
  have hP := Q.P_mem
  have hle := Q.le_mem
  let I := ZFSet.prod natSeqs ZFSet.omega.{u}
  have hI : I ∈ V := prod_mem hF hω
  let U := ZFSet.pairSep (fun q i ↦ ∃ s ∈ natSeqs.{u}, ∃ w ∈ ZFSet.omega.{u},
    q = ZFSet.pair s w ∧ ∀ Y ∈ V, Y ⊆ ZFSet.omega → Thin L w Y →
      ∃ j ∈ ZFSet.omega.{u}, ZFSet.pair i j ∈ r ∧ Puts V L Q.P Q.le e D s Y j)
        I ZFSet.omega
  have hU : U ∈ V := pairSep_mem (by unfold Thin Puts IsNarrow NLe; zfdef) hI hω
  refine ⟨I, hI, isCountableIn_prod hF hω isCountableIn_finSeqs_omega isCountableIn_omega,
    U, hU, fun H _ hH hit ξ hξ ↦ ?_⟩
  obtain ⟨s, hs, Y, hY, hY', hξs⟩ := h.total ξ hξ
  obtain ⟨hYω, w, hw, hYw⟩ := hY'
  have hq : ZFSet.pair s w ∈ I := ZFSet.pair_mem_prod.mpr ⟨hs, hw⟩
  obtain ⟨i, hi, hiH⟩ := hit _ hq ⟨ZFSet.sep_subset, fun m hm ↦ by
    obtain ⟨i, hi, hmi, hall⟩ := hgood D hD ht s hs w hw m hm
    exact ⟨i, ZFSet.mem_sep.mpr ⟨hi, pair_mem_pairSep.mpr ⟨hq, hi, s, hs, w, hw, rfl, hall⟩⟩,
      hmi⟩⟩
  obtain ⟨hiω, hi⟩ := ZFSet.mem_sep.mp hi
  obtain ⟨-, -, s', -, w', -, he', hall⟩ := pair_mem_pairSep.mp hi
  obtain ⟨h3, h4⟩ := ZFSet.pair_inj.mp he'
  subst h3 h4
  obtain ⟨j, hj, hij, t, ht, v, hv, Z, hZ, hZ', htv, hle', a, ha, haj, hta⟩ := hall Y hY hYω hYw
  exact ⟨a, ZFSet.mem_sep.mpr ⟨ha, j, hH i hiω j hj hij hiH, haj⟩, t, ht,
    (h.le_iff t ht ξ hξ v hv s hs Z hZ Y hY hZ' ⟨hYω, w, hw, hYw⟩ htv hξs).mpr hle', hta⟩

/-- For triples one can bound the right endpoint of the interval. -/
theorem hasTests_narrow (hL : L ∈ V) (he : e ∈ V) (hpV : p ∈ V)
    (hp : IsTripleCode p) : HasTests V Q (intervalRows p) (shrinking p) := by
  refine tests_of_choices h hL he (J := ZFSet.omega) (R := intervalRows p)
    (shrinking_mem hpV) ?_
  intro D hD ht s hs w hw m hm
  obtain ⟨c, hc, hg⟩ := exists_value h ht hs
  have hω : ZFSet.omega.{u} ∈ V := omega_mem
  have hcV := TransitiveModel.trans (TransitiveModel.trans hω (zfNat_mem_omega 2)) hc
  have hmV := TransitiveModel.trans hω hm
  obtain ⟨n, hn, hgood⟩ := finite_choices h hL he hD hs hw
    (R := fun k j ↦ ∃ l ∈ ZFSet.omega, m ∈ l ∧ Codes p l k c j)
    (by unfold Codes; zfdef) (fun Y hY hY' ↦ by
      obtain ⟨l, hl, k, hk, hml, i, hi, hci, hi'⟩ := hg Y hY hY' m hm
      exact ⟨k, hk, i, hi, ⟨l, hl, hml, hci⟩, hi'⟩)
  have hmω := ZFSet.omega_succ hm
  obtain ⟨i, hi, hci⟩ := hp.exists_code hmω hn hc
  refine ⟨i, hi, mem_intervalRows.mpr ⟨hm, hi, _, hmω, n, hn, c, hc, ZFSet.mem_insert _ _, hci⟩,
    fun Y hY hYω hYw ↦ ?_⟩
  obtain ⟨k, hkn, j, hj, ⟨l, hl, hml, hcj⟩, hj'⟩ := hgood Y hY hYω hYw
  refine ⟨j, hj, mem_shrinking.mpr ⟨hi, hj, _, hmω, n, hn, l, hl, k,
    isOrdinal_omega.isTransitive _ hn hkn, c, hc, fun x hx ↦ ?_,
    (isOrdinal_omega.mem hn).isTransitive _ hkn, hci, hcj⟩, hj'⟩
  rcases ZFSet.mem_insert_iff.mp hx with rfl | hx
  exacts [hml, (isOrdinal_omega.mem hl).isTransitive _ hml hx]

/-- For chains one can bound the answer itself and take a common refinement. -/
theorem hasTests_narrow_chains (hL : L ∈ V) (he : e ∈ V) {J R r : ZFSet.{u}}
    (hJ : J ∈ V) (hR : R ∈ V) (hr : r ∈ V) (ht : IndexedRows.Transitive r)
    (hc : IndexedRows.Chains ZFSet.omega J R r) : IndexedRows.HasTests J V Q R r := by
  refine tests_of_choices h hL he hr ?_
  intro D hD hd s hs w hw m hm
  have hmV := TransitiveModel.trans hJ hm
  obtain ⟨n, hn, hgood⟩ := finite_choices h hL he hD hs hw
    (R := fun k j ↦ k = j ∧ ZFSet.pair m j ∈ R) (by zfdef) (fun Y hY hY' ↦ by
      obtain ⟨ξ, hξ, hξs⟩ := h.surj s hs _ hY hY'
      obtain ⟨i, hi, hmi, a, ha, haξ, hai⟩ := hd ξ hξ m hm
      obtain ⟨v, hv, W, hW, hW', hav⟩ := h.total a ha
      exact ⟨i, hi, i, hi, ⟨rfl, hmi⟩, a, ha, v, hv, W, hW, hW', hav,
        (h.le_iff a ha ξ hξ v hv s hs W hW Y hY hW' hY' hav hξs).mp haξ, a, ha, hai,
        Q.le_refl _ ha⟩)
  obtain ⟨a, ha, hma, -⟩ := hd Q.one Q.one_mem_P m hm
  let F := insert a {j | j ∈ n ∧ ZFSet.pair m j ∈ R}
  have hf : F.Finite := by
    refine Set.Finite.insert a ?_
    exact (finite_of_mem_omega hn).subset fun _ hj ↦ hj.1
  have hsF : ∀ i ∈ F, i ∈ ZFSet.omega ∧ ZFSet.pair m i ∈ R := by
    rintro i (rfl | hi)
    exacts [⟨ha, hma⟩, ⟨isOrdinal_omega.isTransitive _ hn hi.1, hi.2⟩]
  obtain ⟨i, hi, hbest⟩ := hc.finite (f := id) ht hm hf ⟨a, Set.mem_insert _ _⟩ hsF
  refine ⟨i, (hsF i hi).1, (hsF i hi).2, fun Y hY hYω hYw ↦ ?_⟩
  obtain ⟨k, hk, j, hj, ⟨rfl, hmj⟩, hj'⟩ := hgood Y hY hYω hYw
  exact ⟨_, hj, hbest _ (Set.mem_insert_of_mem a ⟨hk, hmj⟩), hj'⟩

end Copy

/-- Narrow forcing preserves chains, without an auxiliary parameter. -/
theorem supplies_narrow_chainPreserving (M : CTM.{u}) {κ d : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) :
    Supplies (narrowSpec M hκ ho) fun N Q ↦ IndexedRows.ChainPreserving N.carrier Q d :=
  (narrowBounded M (levels_binCode_mem M)).supplies hκ ho fun _ hN ↦ by
    obtain ⟨e, he, hc⟩ := exists_isCopy_narrow (levels_binCode_mem M) hN
    intro J R r H ht hR hH θ N T hθ hreg h1 hp hn hP hl hJ hRN hrd
    have hr := (elemSubmodel_pair_proj_mem hθ hreg hn.2.2 hrd).1
    have hm {x : ZFSet.{u}} (hx : x ∈ N) := TransitiveModel.trans hn.1 hx
    have h := hasTests_narrow_chains hc (hN (levels_binCode_mem M)) he
      (hm hJ) (hm hRN) (hm hr) ht hR
    exact h.retains (hasCCC_narrow _ hN) hH hθ hreg h1 hp hn hP hl hJ hRN hr

section Models

variable (M : CTM.{u}) (hκ : aleph2In M.carrier ∈ M.carrier)
  (ho : ZFSet.IsOrdinal (aleph2In M.carrier))

/-- The iterands with narrow sets preserve the sets of triples which are closed under shrinking
intervals. -/
theorem supplies_narrow_rowPreservingOn {κ p : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (ho : ZFSet.IsOrdinal κ) (hpM : p ∈ M.carrier) (hp : IsTripleCode p) :
    Supplies (narrowSpec M hκ ho) fun N Q ↦
      RowPreservingOn N.carrier Q (intervalRows p) (shrinking p) :=
  (narrowBounded M (levels_binCode_mem M)).supplies hκ ho fun _ hN ↦ by
    obtain ⟨e, he, hc⟩ := exists_isCopy_narrow (levels_binCode_mem M) hN
    exact (hasTests_narrow hc (hN (levels_binCode_mem M)) he (hN hpM) hp).rowPreservingOn
      (hasCCC_narrow _ hN)

/-- **Narrow sets.** Alternating the poset which makes the old reals meagre with the tree poset
gives `𝔟 = ℵ₁` and `𝔰 = ℵ₁`. -/
theorem narrow_treePoset_bounding_splitting (hCH : CHIn M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric (csIterPoset M (alternate (narrowSpec M hκ ho) (TreePoset.iterSpec M hκ ho))
      (ZFSet.mem_insert _ _)) G) :
    BoundingNumberEqAleph1In (M.extend _ hG).carrier ∧
      SplittingNumberEqAleph1In (M.extend _ hG).carrier := by
  obtain ⟨p, hpM, hp⟩ := exists_tripleCode (V := M.carrier)
  exact bounding_splitting_alternate_treePoset hκ ho hCH (supplies_narrow_isPicIn M hκ ho) hpM hp
    (supplies_narrow_rowPreservingOn M hκ ho hpM hp) hG

end Models

end TopologyByExample.Forcing.ProperPreservation
