/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Trees.Rank

/-!
# The generic function for trees guided by an ultrafilter

The stems of the conditions of a generic filter form a function `ℓ` on the natural numbers. If `A`
is a sequence in the model of members of the ultrafilter then `ℓ n` belongs to `A n` for almost
all `n`. We derive three consequences.

* The function `ℓ` dominates all functions of the model.
* The set of values of `ℓ` is infinite, and it is almost contained in each member of the
  ultrafilter. So no set of the model splits it.
* Suppose that the natural numbers enumerate the finite sequences of finite strings, and that for
  each member `x` of a set `X` almost all numbers `k`, in the sense of the ultrafilter, enumerate a
  sequence which contains the restriction of `x` to `d m`, where `m` is the length of the sequence.
  Then the extension contains a sequence of strings such that infinitely many of them are initial
  segments of `x`, for every `x` in `X`, and such that their lengths are at least those prescribed
  by a given function of the model. For the string at the place `(m, i)` use the first value of `ℓ`
  which enumerates a sequence of length `m`.

The arguments follow notes in this repository written by Codex (OpenAI's AI model) under the
direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.EightModels.Trees

open Forcing TransitiveModel Hechler Avoid Tower IndependentSplitting

variable {M : CTM.{u}} {U : ZFSet.{u}} {hU : IsUltrafilterIn M.carrier U} {G : Set ZFSet.{u}}
  {A D X c e d f g j k m n s t x z φ : ZFSet.{u}}

open Classical in
/-- The union of the stems of the conditions in `G`. -/
@[expose] noncomputable def genericReal (G : Set ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ s φ, ZFSet.pair s φ ∈ G ∧ z ∈ s) (ZFSet.prod ZFSet.omega ZFSet.omega)

/-- Stems of conditions in the filter are parts of the generic function. -/
theorem stem_subset (hG : IsGeneric (treePoset M.carrier hU) G) (h : ZFSet.pair s φ ∈ G) :
    s ⊆ genericReal G := fun z hz ↦ by
  obtain ⟨hs, -⟩ := pair_mem_treePoset.mp (hG.subset h)
  obtain ⟨n, hn, hsn⟩ := mem_finSeqs.mp hs
  obtain ⟨i, hi, v, hv, rfl⟩ := ZFSet.mem_prod.mp (hsn.1 hz)
  exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨isOrdinal_omega.isTransitive _ hn hi, hv⟩, s,
    φ, h, hz⟩

/-- The generic function belongs to the extension. -/
theorem genericReal_mem (hG : IsGeneric (treePoset M.carrier hU) G) :
    genericReal G ∈ (M.extend _ hG).carrier := by
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hK : genericSet (treePoset M.carrier hU) G ∈ (M.extend _ hG).carrier :=
    genericSet_mem_genericExtension _ hG.toIsFilter
  have hF := hsub (FS_mem (N := M.carrier))
  have hd := hsub (dual_mem (N := M.carrier) hU.mem)
  have hw : ZFSet.omega.{u} ∈ (M.extend _ hG).carrier := omega_mem
  have h : ZFSet.sep (fun z ↦ ∃ s ∈ FS.{u}, ∃ φ ∈ dual M.carrier U,
      ZFSet.pair s φ ∈ genericSet (treePoset M.carrier hU) G ∧ z ∈ s)
        (ZFSet.prod ZFSet.omega ZFSet.omega) ∈ (M.extend _ hG).carrier :=
    sep_mem_of_definable (by zfdef) (prod_mem hw hw)
  convert h using 1
  refine ZFSet.ext fun z ↦ ZFSet.mem_sep.trans (Iff.trans ?_ ZFSet.mem_sep.symm)
  refine and_congr_right fun _ ↦ ⟨fun ⟨s, φ, h, hz⟩ ↦ ?_, fun ⟨s, _, φ, _, h, hz⟩ ↦
    ⟨s, φ, (mem_genericSet hG.subset).mp h, hz⟩⟩
  obtain ⟨hs, hφ⟩ := pair_mem_treePoset.mp (hG.subset h)
  exact ⟨s, hs, φ, hφ, (mem_genericSet hG.subset).mpr h, hz⟩

/-- Each condition set which is dense above all stems is met by the filter. -/
private theorem meets (hG : IsGeneric (treePoset M.carrier hU) G) {Q : ZFSet.{u} → ZFSet.{u} → Prop}
    (hQ : Definable2 M.carrier Q) (h : ∀ s ∈ FS.{u}, ∀ φ ∈ dual M.carrier U, ∃ t χ, Q t χ ∧
      (treePoset M.carrier hU).Le (ZFSet.pair t χ) (ZFSet.pair s φ)) :
    ∃ s ∈ FS.{u}, ∃ φ ∈ dual M.carrier U, ZFSet.pair s φ ∈ G ∧ Q s φ := by
  have hF := FS_mem (N := M.carrier)
  have hd := dual_mem (N := M.carrier) hU.mem
  obtain ⟨p, hp, h'⟩ := hG.meets_dense (ZFSet.sep (fun p ↦ ∃ s ∈ FS.{u}, ∃ φ ∈ dual M.carrier U,
    p = ZFSet.pair s φ ∧ Q s φ) (treePoset M.carrier hU).P)
      (sep_mem_of_definable (by zfdef [hQ]) (treePoset M.carrier hU).P_mem) fun p hp ↦ by
        obtain ⟨s, hs, φ, hφ, rfl⟩ := exists_of_mem_treePoset hp
        obtain ⟨t, χ, hQ, hle⟩ := h s hs φ hφ
        obtain ⟨ht, hχ⟩ := pair_mem_treePoset.mp hle.mem_left
        exact ⟨_, ZFSet.mem_sep.mpr ⟨hle.mem_left, t, ht, χ, hχ, rfl, hQ⟩, hle⟩
  obtain ⟨-, s, hs, φ, hφ, rfl, hQs⟩ := ZFSet.mem_sep.mp h'
  exact ⟨s, hs, φ, hφ, hp, hQs⟩

/-- The generic function is a function on the natural numbers. -/
theorem isFunc_genericReal (hG : IsGeneric (treePoset M.carrier hU) G) :
    ZFSet.IsFunc ZFSet.omega ZFSet.omega (genericReal G) := by
  have huniq {n v v' : ZFSet.{u}} (h : ZFSet.pair n v ∈ genericReal G)
      (h' : ZFSet.pair n v' ∈ genericReal G) : v = v' := by
    obtain ⟨-, s, φ, hs, h⟩ := ZFSet.mem_sep.mp h
    obtain ⟨-, t, ψ, ht, h'⟩ := ZFSet.mem_sep.mp h'
    obtain ⟨r, hr, hrs, hrt⟩ := hG.directed hs ht
    obtain ⟨r, hrF, χ, -, rfl, hle⟩ := exists_of_le hrs
    exact (finSeqs_isFunction hrF).2 _ _ _ (hle.1 h) ((treePoset_le_iff.mp hrt).2.2.1 h')
  refine ⟨ZFSet.sep_subset, fun n hn ↦ ?_⟩
  have hnM : n ∈ M.carrier := trans (M := M.carrier) omega_mem hn
  suffices h : ∃ s ∈ FS.{u}, ∃ φ ∈ dual M.carrier U, ZFSet.pair s φ ∈ G ∧ n ∈ dom s by
    obtain ⟨s, -, φ, -, h, hns⟩ := h
    obtain ⟨v, hv⟩ := mem_dom.mp hns
    exact ⟨v, stem_subset hG h hv, fun v' hv' ↦ huniq hv' (stem_subset hG h hv)⟩
  refine meets hG (by zfdef) fun s hs φ hφ ↦ ?_
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hn
  clear hn hnM
  -- lengthen the stem step by step
  suffices h : ∃ t ∈ FS.{u}, zfNat m ⊆ dom t ∧
      (treePoset M.carrier hU).Le (ZFSet.pair t φ) (ZFSet.pair s φ) by
    obtain ⟨t, ht, hmt, hle⟩ := h
    obtain ⟨k, hk, -, hkφ⟩ := hU.often _ (allowed_mem hU hφ ht) ∅ ZFSet.omega_zero
    refine ⟨snoc t k, φ, ?_, (snoc_le ht hφ hk (ZFSet.mem_sep.mp hkφ).2).trans hle⟩
    rw [dom_snoc ht hk]
    obtain ⟨l, hl⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
    rw [hl] at hmt ⊢
    exact (zfNat_mem_iff (n := l + 1)).mpr (Nat.lt_succ_of_le (zfNat_subset_iff.mp hmt))
  induction m with
  | zero =>
    exact ⟨s, hs, ZFSet.empty_subset _, .refl (pair_mem_treePoset.mpr ⟨hs, hφ⟩)⟩
  | succ m ih =>
    obtain ⟨t, ht, hmt, hle⟩ := ih
    obtain ⟨k, hk, -, hkφ⟩ := hU.often _ (allowed_mem hU hφ ht) ∅ ZFSet.omega_zero
    refine ⟨snoc t k, snoc_mem_finSeqs ht hk, ?_,
      (snoc_le ht hφ hk (ZFSet.mem_sep.mp hkφ).2).trans hle⟩
    rw [dom_snoc ht hk]
    obtain ⟨l, hl⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega ht)
    rw [hl] at hmt ⊢
    exact (zfNat_subset_iff (n := l + 1)).mpr (Nat.succ_le_succ (zfNat_subset_iff.mp hmt))

/-- **The generic function runs through every sequence of members of the ultrafilter.** If the
sections of `A` belong to the ultrafilter, then almost all pairs `(n, ℓ n)` belong to `A`. -/
theorem genericReal_eventually (hG : IsGeneric (treePoset M.carrier hU) G) (hA : A ∈ M.carrier)
    (h : ∀ n ∈ ZFSet.omega.{u}, ∃ D ∈ U, ∀ k ∈ D, ZFSet.pair n k ∈ A) :
    ∃ c ∈ ZFSet.omega.{u}, ∀ n k, ZFSet.pair n k ∈ genericReal G → n ∉ c → ZFSet.pair n k ∈ A := by
  have hψ : ZFSet.pairSep (fun u k ↦ ZFSet.pair (dom u) k ∉ A) FS ZFSet.omega ∈
      dual M.carrier U := pairSep_mem_dual (by zfdef) fun u hu ↦
    let ⟨D, hD, h⟩ := h _ (finSeqs_dom_mem_omega hu)
    ⟨D, hD, fun k hk hn ↦ hn (h k hk)⟩
  set ψ := ZFSet.pairSep (fun u k ↦ ZFSet.pair (dom u) k ∉ A) FS ZFSet.omega
  have hψM := trans (dual_mem hU.mem) hψ
  obtain ⟨s, hs, φ, hφ, hsG, hψφ⟩ := meets hG (Q := fun _ φ ↦ ψ ⊆ φ) (by zfdef) fun s hs φ hφ ↦
    ⟨s, φ ∪ ψ, fun _ h ↦ ZFSet.mem_union.mpr (.inr h), union_le_left hs hφ hψ⟩
  refine ⟨dom s, finSeqs_dom_mem_omega hs, fun n k hnk hn ↦ ?_⟩
  obtain ⟨-, t, χ, ht, hnk⟩ := ZFSet.mem_sep.mp hnk
  obtain ⟨r, hr, hrt, hrs⟩ := hG.directed ht hsG
  obtain ⟨r, hrF, χ', -, rfl, hle⟩ := exists_of_le hrs
  have hnr := (treePoset_le_iff.mp hrt).2.2.1 hnk
  -- the place where the value `k` was added
  have key : ALe r φ s φ → ZFSet.pair n k ∈ r → ZFSet.pair n k ∈ A := by
    refine fun h ↦ ale_induction (P := fun r ↦ ZFSet.pair n k ∈ r → ZFSet.pair n k ∈ A) hs
      (fun h ↦ (hn (mem_dom.mpr ⟨k, h⟩)).elim) (fun r hr _ l hl hrl ih h ↦ ?_) hrF h
    rcases mem_snoc.mp h with h | h
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
      by_contra hA
      exact hrl (hψφ (pair_mem_pairSep.mpr ⟨hr, hl, hA⟩))
    · exact ih h
  exact key (ale_self hle) hnr

/-- **The generic function dominates the functions of the model.** -/
theorem genericReal_dominates (hG : IsGeneric (treePoset M.carrier hU) G) (hg : g ∈ M.carrier)
    (hgf : ZFSet.IsFunc ZFSet.omega ZFSet.omega g) : ∃ c ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u},
      n ∉ c → apply g n ∈ apply (genericReal G) n := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hpair {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) : ZFSet.pair n (apply g n) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hn)
  obtain ⟨c, hc, h⟩ := genericReal_eventually hG (A := ZFSet.pairSep (fun n k ↦
    ∃ m ∈ ZFSet.omega.{u}, ZFSet.pair n m ∈ g ∧ m ∈ k) ZFSet.omega ZFSet.omega)
      (pairSep_mem (by zfdef) hw hw) fun n hn ↦
        ⟨_, above_mem hU (apply_mem_codomain hgf hn), fun k hk ↦ pair_mem_pairSep.mpr
          ⟨hn, (ZFSet.mem_sep.mp hk).1, _, apply_mem_codomain hgf hn, hpair hn,
            (ZFSet.mem_sep.mp hk).2⟩⟩
  have hl := isFunc_genericReal hG
  refine ⟨c, hc, fun n hn hnc ↦ ?_⟩
  obtain ⟨-, -, m, -, hm, hmk⟩ := pair_mem_pairSep.mp (h n _ (pair_apply_mem
    (isFunction_of_isFunc hl) ((dom_eq_of_isFunc hl).symm ▸ hn)) hnc)
  exact apply_eq_of_mem (isFunction_of_isFunc hgf) hm ▸ hmk

/-- **Almost all values of the generic function belong to a given member of the ultrafilter.** -/
theorem genericReal_mem_of_mem (hG : IsGeneric (treePoset M.carrier hU) G) (hD : D ∈ U) :
    ∃ c ∈ ZFSet.omega.{u}, ∀ n ∈ ZFSet.omega.{u}, n ∉ c → apply (genericReal G) n ∈ D := by
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  have hDM := trans hU.mem hD
  obtain ⟨c, hc, h⟩ := genericReal_eventually hG (A := ZFSet.pairSep (fun _ k ↦ k ∈ D)
    ZFSet.omega ZFSet.omega) (pairSep_mem (by zfdef) hw hw) fun n hn ↦
      ⟨_, sep_mem_ultrafilter hU (P := fun k ↦ k ∈ D) (by zfdef) hD fun k hk _ ↦ hk, fun k hk ↦
        pair_mem_pairSep.mpr ⟨hn, ZFSet.mem_sep.mp hk⟩⟩
  have hl := isFunc_genericReal hG
  exact ⟨c, hc, fun n hn hnc ↦ (pair_mem_pairSep.mp (h n _ (pair_apply_mem
    (isFunction_of_isFunc hl) ((dom_eq_of_isFunc hl).symm ▸ hn)) hnc)).2.2⟩

/-- The set of values of the generic function is infinite. -/
theorem often_ran_genericReal (hG : IsGeneric (treePoset M.carrier hU) G) :
    Often (· ∈ ran (genericReal G)) := fun m hm ↦ by
  obtain ⟨c, hc, h⟩ := genericReal_mem_of_mem hG (above_mem hU hm)
  obtain ⟨hk, hmk⟩ := ZFSet.mem_sep.mp (h c hc (ZFSet.mem_irrefl c))
  have hl := isFunc_genericReal hG
  exact ⟨_, hk, hmk, mem_ran.mpr ⟨c, pair_apply_mem (isFunction_of_isFunc hl)
    ((dom_eq_of_isFunc hl).symm ▸ hc)⟩⟩

/-- Finitely many values of a relation which is a partial function are bounded. -/
private theorem exists_bound {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hR : ∀ n ∈ ZFSet.omega.{u}, ∃ m ∈ ZFSet.omega.{u}, ∀ m', R n m' → m' = m)
    (hc : c ∈ ZFSet.omega.{u}) : ∃ b ∈ ZFSet.omega.{u}, ∀ n ∈ c, ∀ m, R n m → m ∈ b := by
  obtain ⟨c, rfl⟩ := mem_omega_iff.mp hc
  clear hc
  induction c with
  | zero => exact ⟨∅, ZFSet.omega_zero, fun n hn ↦ (ZFSet.notMem_empty n hn).elim⟩
  | succ c ih =>
    obtain ⟨b, hb, h⟩ := ih
    obtain ⟨b, rfl⟩ := mem_omega_iff.mp hb
    obtain ⟨a, ha, h'⟩ := hR _ (zfNat_mem_omega c)
    obtain ⟨a, rfl⟩ := mem_omega_iff.mp ha
    refine ⟨zfNat (b + a + 1), zfNat_mem_omega _, fun n hn m hm ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hn with rfl | hn
    · exact h' m hm ▸ zfNat_mem_iff.mpr (by omega)
    · exact zfNat_subset_iff.mpr (by omega) (h n hn m hm)

/-- **No set of the model splits the set of values of the generic function.** -/
theorem ran_genericReal_unsplit (hG : IsGeneric (treePoset M.carrier hU) G) (hX : X ∈ M.carrier) :
    ¬ (Often (fun k ↦ k ∈ ran (genericReal G) ∧ k ∈ X) ∧
      Often fun k ↦ k ∈ ran (genericReal G) ∧ k ∉ X) := by
  have hl := isFunc_genericReal hG
  rintro ⟨h1, h2⟩
  have key {P : ZFSet.{u} → Prop} (hP : ZFSet.sep P ZFSet.omega ∈ U)
      (h : Often fun k ↦ k ∈ ran (genericReal G) ∧ ¬ P k) : False := by
    obtain ⟨c, hc, h'⟩ := genericReal_mem_of_mem hG hP
    obtain ⟨b, hb, hbc⟩ := exists_bound (R := fun n m ↦ m = apply (genericReal G) n)
      (fun n hn ↦ ⟨_, apply_mem_codomain hl hn, fun _ h ↦ h⟩) hc
    obtain ⟨k, -, hbk, hk, hkP⟩ := h b hb
    obtain ⟨n, hn⟩ := mem_ran.mp hk
    have hnw := (ZFSet.pair_mem_prod.mp (hl.1 hn)).1
    have he := apply_eq_of_mem (isFunction_of_isFunc hl) hn
    by_cases hnc : n ∈ c
    · exact ZFSet.mem_asymm hbk (hbc n hnc k he.symm)
    · exact hkP (he ▸ (ZFSet.mem_sep.mp (h' n hnw hnc)).2)
  rcases sep_mem_or hU (P := fun k ↦ k ∈ X) (by zfdef) with h | h
  · exact key h h2
  · exact key h (by simpa only [not_not] using h1)

/-! ### Capturing a set of functions -/

/-- **Capture.** Let `t` enumerate finite sequences, and let `d` be a function on the natural
numbers. Suppose that for each `x` in `X` almost all numbers `k` have the property that the
restriction of `x` to `d m` is a term of the sequence `t k`, where `m` is the length of `t k`. Let
`e` enumerate the pairs of natural numbers without repetitions, and let `f` be a function such that
`f n` is at most `d m` if `e n = (m, i)` and `i < m`. Then the extension has a sequence `τ` such
that for each `x` in `X` there are infinitely many `n` for which the restriction of `x` to `f n` is
contained in `τ n`. -/
theorem exists_capture (hG : IsGeneric (treePoset M.carrier hU) G) {S : ZFSet.{u}}
    (hS : S ∈ M.carrier) (ht : t ∈ M.carrier) (htf : ZFSet.IsFunc ZFSet.omega (finSeqs S) t)
    (htU : ∀ m ∈ ZFSet.omega.{u}, ∃ D ∈ U, ∀ k ∈ D, k ∈ ZFSet.omega.{u} ∧ m ∈ dom (apply t k))
    (hX : ∀ x ∈ X, ∃ D ∈ U, ∀ k ∈ D, k ∈ ZFSet.omega.{u} ∧
      ∃ i, ZFSet.pair i (restrict x (apply d (dom (apply t k)))) ∈ apply t k)
    (he : e ∈ M.carrier) (hef : ZFSet.IsFunc ZFSet.omega (ZFSet.prod ZFSet.omega ZFSet.omega) e)
    (hes : ∀ z ∈ ZFSet.prod ZFSet.omega.{u} ZFSet.omega, ∃ n ∈ ZFSet.omega.{u}, ZFSet.pair n z ∈ e)
    (hfd : ∀ n ∈ ZFSet.omega.{u}, ∀ m, ∀ i ∈ m, ZFSet.pair n (ZFSet.pair m i) ∈ e →
      apply f n ⊆ apply d m) :
    ∃ τ ∈ (M.extend _ hG).carrier, IsFunction τ ∧ ∀ x ∈ X, Often fun n ↦
      ∃ v ∈ S, ZFSet.pair n v ∈ τ ∧ restrict x (apply f n) ⊆ v := by
  have hsub : M.carrier ⊆ (M.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  have hl := isFunc_genericReal hG
  have hlM := genericReal_mem hG
  have hw : ZFSet.omega.{u} ∈ (M.extend _ hG).carrier := omega_mem
  have hS' := hsub hS
  have ht' := hsub ht
  have he' := hsub he
  have htV : finSeqs S ∈ (M.extend _ hG).carrier := finSeqs_mem_of_mem hS'
  have hlp {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) := pair_apply_mem
    (isFunction_of_isFunc hl) ((dom_eq_of_isFunc hl).symm ▸ hn)
  have htp {n : ZFSet.{u}} (hn : n ∈ ZFSet.omega.{u}) := pair_apply_mem
    (isFunction_of_isFunc htf) ((dom_eq_of_isFunc htf).symm ▸ hn)
  have hSf {r : ZFSet.{u}} (hr : r ∈ finSeqs S) : IsFunction r :=
    let ⟨_, _, h⟩ := mem_finSeqs.mp hr; isFunction_of_isFunc h
  have hSd {r : ZFSet.{u}} (hr : r ∈ finSeqs S) : dom r ∈ ZFSet.omega.{u} :=
    let ⟨_, hn, h⟩ := mem_finSeqs.mp hr; (dom_eq_of_isFunc h).symm ▸ hn
  -- the sequence enumerated by the value at `j`
  let L (j r : ZFSet.{u}) : Prop := ∃ k ∈ ZFSet.omega.{u}, ZFSet.pair j k ∈ genericReal G ∧
    ZFSet.pair k r ∈ t
  have hL {j r : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) :
      L j r ↔ r = apply t (apply (genericReal G) j) := by
    constructor
    · rintro ⟨k, hk, hjk, hkr⟩
      rw [apply_eq_of_mem (isFunction_of_isFunc hl) hjk,
        apply_eq_of_mem (isFunction_of_isFunc htf) hkr]
    · rintro rfl
      have := apply_mem_codomain hl hj
      exact ⟨_, this, hlp hj, htp this⟩
  -- the string `v` is the term with number `i` of the first sequence of length `m`
  let First (m i v : ZFSet.{u}) : Prop := ∃ j ∈ ZFSet.omega.{u}, ∃ r ∈ finSeqs S, L j r ∧
    dom r = m ∧ ZFSet.pair i v ∈ r ∧ ∀ j' ∈ j, ∀ r' ∈ finSeqs S, L j' r' → dom r' ≠ m
  let τ := ZFSet.pairSep (fun n v ↦ ∃ m ∈ ZFSet.omega.{u}, ∃ i ∈ ZFSet.omega.{u},
    ZFSet.pair n (ZFSet.pair m i) ∈ e ∧ First m i v) ZFSet.omega S
  refine ⟨τ, pairSep_mem (by zfdef) hw hS', ⟨fun z hz ↦ ?_, fun n v v' h h' ↦ ?_⟩,
    fun x hx c hc ↦ ?_⟩
  · obtain ⟨a, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (pairSep_subset hz)
    exact ⟨a, b, rfl⟩
  · obtain ⟨-, -, m, -, i, -, hn, j, hj, r, hr, hjr, hrm, hv, hmin⟩ := pair_mem_pairSep.mp h
    obtain ⟨-, -, m', -, i', -, hn', j', hj', r', hr', hjr', hrm', hv', hmin'⟩ :=
      pair_mem_pairSep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp ((isFunction_of_isFunc hef).2 _ _ _ hn hn')
    rcases (isOrdinal_omega.mem hj).mem_trichotomous (isOrdinal_omega.mem hj') with h | rfl | h
    · exact (hmin' j h r hr hjr hrm).elim
    · obtain rfl := ((hL hj).mp hjr).trans ((hL hj).mp hjr').symm
      exact (hSf hr).2 _ _ _ hv hv'
    · exact (hmin j' h r' hr' hjr' hrm').elim
  · obtain ⟨D, hD, hDx⟩ := hX x hx
    obtain ⟨c₁, hc₁, h1⟩ := genericReal_mem_of_mem hG hD
    have hval {j : ZFSet.{u}} (hj : j ∈ ZFSet.omega.{u}) :
        apply t (apply (genericReal G) j) ∈ finSeqs S :=
      apply_mem_codomain htf (apply_mem_codomain hl hj)
    obtain ⟨b, hb, hbc⟩ := exists_bound (R := fun n m ↦ ∃ i, ZFSet.pair n (ZFSet.pair m i) ∈ e)
      (fun n hn ↦ by
        obtain ⟨z, hz, huz⟩ := hef.2 n hn
        obtain ⟨m, hm, i, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hef.1 hz)).2
        exact ⟨m, hm, fun m' ⟨i', h⟩ ↦ (ZFSet.pair_inj.mp (huz _ h)).1⟩) (ZFSet.omega_succ hc)
    obtain ⟨b₁, hb₁, hbc₁⟩ := exists_bound (R := fun j m ↦ m = dom (apply t (apply
      (genericReal G) j))) (fun j hj ↦ ⟨_, hSd (hval hj), fun _ h ↦ h⟩) hc₁
    obtain ⟨E, hE, hEB⟩ := htU _ (omega_union hb hb₁)
    obtain ⟨c₂, hc₂, h2⟩ := genericReal_mem_of_mem hG hE
    have hB := (hEB _ (h2 c₂ hc₂ (ZFSet.mem_irrefl c₂))).2
    -- the first sequence of this length
    obtain ⟨j, hj, hjm, hmin⟩ := exists_least (P := fun j ↦
      dom (apply t (apply (genericReal G) j)) =
      dom (apply t (apply (genericReal G) c₂))) hc₂ rfl
    set m := dom (apply t (apply (genericReal G) c₂))
    have hm : m ∈ ZFSet.omega.{u} := hSd (hval hc₂)
    have hnot {a : ZFSet.{u}} (ha : a ∈ ZFSet.omega.{u}) (hab : a ⊆ b ∪ b₁) : m ∉ a := fun h ↦
      ZFSet.mem_asymm hB (hab h)
    have hjc : j ∉ c₁ := fun h ↦ hnot hb₁ (fun _ h ↦ ZFSet.mem_union.mpr (.inr h))
      (hbc₁ j h m hjm.symm)
    obtain ⟨-, i, hi⟩ := hDx _ (h1 j hj hjc)
    rw [hjm] at hi
    have him : i ∈ m := hjm ▸ mem_dom.mpr ⟨_, hi⟩
    have hiw := isOrdinal_omega.isTransitive _ hm him
    obtain ⟨n, hn, hne⟩ := hes _ (ZFSet.pair_mem_prod.mpr ⟨hm, hiw⟩)
    refine ⟨n, hn, ?_, _, ?_, pair_mem_pairSep.mpr ⟨hn, ?_, m, hm, i, hiw, hne, j, hj, _, hval hj,
      (hL hj).mpr rfl, hjm, hi, fun j' hj' r' _ hr' hd ↦ hmin j' hj' ?_⟩, fun z hz ↦ ?_⟩
    · have hnc : n ∉ insert c c := fun h ↦ hnot hb (fun _ h ↦ ZFSet.mem_union.mpr (.inl h))
        (hbc n h m ⟨i, hne⟩)
      rcases (isOrdinal_omega.mem hc).mem_trichotomous (isOrdinal_omega.mem hn) with h | h | h
      exacts [h, (hnc (ZFSet.mem_insert_iff.mpr (.inl h.symm))).elim,
        (hnc (ZFSet.mem_insert_of_mem _ h)).elim]
    · obtain ⟨_, _, h⟩ := mem_finSeqs.mp (hval hj)
      exact (ZFSet.pair_mem_prod.mp (h.1 hi)).2
    · obtain ⟨_, _, h⟩ := mem_finSeqs.mp (hval hj)
      exact (ZFSet.pair_mem_prod.mp (h.1 hi)).2
    · rw [(hL (isOrdinal_omega.isTransitive _ hj hj')).mp hr'] at hd
      exact hd
    · obtain ⟨hz, a, ha, h⟩ := mem_restrict.mp hz
      exact mem_restrict.mpr ⟨hz, a, hfd n hn m i him hne ha, h⟩

end TopologyByExample.EightModels.Trees
