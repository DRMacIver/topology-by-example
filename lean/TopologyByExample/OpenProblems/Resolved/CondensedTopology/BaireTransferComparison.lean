/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferRealize
import TopologyByExample.OpenProblems.Resolved.CondensedTopology.BaireTransferForce
import TopologyByExample.Forcing.HechlerSplitting.Coupling
import TopologyByExample.Forcing.QSetIteration.Hit
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Comparison of layered orders with iterations of Hechler forcing

Let `W` be an intermediate model of a finite-support iteration of coded copies of Hechler forcing.
Let `N` be a set that is closed under the operations of a layered order in `W`, and let `k₀` be a
filter in `W` on the first order that is generic over `N`. For every generic filter of the
iteration above `W`, the conditions in `N` that are true for `k₀` and for the later Hechler reals
form a filter that is generic over `N`.

The set `N` need not be an elementary submodel. It may be equal to `W`, and then the later model is
a generic extension of `W` by the layered order. It may also be countable, and then the filter `k₀`
is an arbitrary filter of `W` that is generic over `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

universe u

namespace TopologyByExample.Forcing.Hechler

open TransitiveModel TreePoset Book

variable {M : CTM.{u}} {B : Book M} {C α γ e δ i j l n k k₀ : ZFSet.{u}} {W F G N : Set ZFSet.{u}}
  [TransitiveModel W] {Q : ForcingPoset W} {L : ZFSet.{u} → ForcingPoset W}

namespace Setting

variable (h : Setting B C α γ e W F Q δ L N n k₀)
include h

/-- Every condition in `N` of a limit stage belongs to an earlier stage in `N`. -/
private theorem exists_stage (hi : i ∈ insert δ δ) (h0 : ∅ ∈ i) (hlim : ∀ j ∈ i, insert j j ∈ i)
    {x : ZFSet.{u}} (hx : x ∈ (L i).P) (hxN : x ∈ N) : ∃ j ∈ i, j ∈ N ∧ x ∈ (L j).P := by
  rcases (h.layers.mem_iff i hi x).mp hx with ⟨q, hq, rfl⟩ | ⟨j, hj, c, hc, s, hs, τ, hτ, hn, rfl⟩
  · exact ⟨∅, h0, h.adequate.lookup.nat ZFSet.omega_zero,
      h.layers.base_mem (stage_mem h.ordinal hi h0) hq⟩
  have hjN := (h.adequate.lookup.unpair (h.adequate.lookup.unpair hxN).2).1
  have hjδ : j ∈ δ := by
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact hj
    exact h.ordinal.isTransitive _ hi hj
  exact ⟨_, hlim j hj, (h.adequate.succ j hjδ).mp hjN,
    h.layers.top_mem (succ_stage_mem h.ordinal hjδ) (ZFSet.mem_insert _ _) hc hs hτ hn⟩

/-- Two earlier stages in `N` have a common bound. -/
private theorem exists_common_stage (hi : i ∈ insert δ δ) (h0 : ∅ ∈ i)
    (hlim : ∀ j ∈ i, insert j j ∈ i) {x y : ZFSet.{u}} (hx : x ∈ (L i).P) (hxN : x ∈ N)
    (hy : y ∈ (L i).P) (hyN : y ∈ N) :
    ∃ j ∈ i, j ∈ N ∧ x ∈ (L j).P ∧ y ∈ (L j).P := by
  obtain ⟨a, ha, haN, hxa⟩ := h.exists_stage hi h0 hlim hx hxN
  obtain ⟨b, hb, hbN, hyb⟩ := h.exists_stage hi h0 hlim hy hyN
  have hoi := (ZFSet.isOrdinal_succ h.ordinal).mem hi
  have ha' := stage_mem h.ordinal hi ha
  have hb' := stage_mem h.ordinal hi hb
  rcases (hoi.mem ha).subset_total (hoi.mem hb) with hab | hab
  · exact ⟨b, hb, hbN, h.layers.mono_subset h.ordinal hb' ha' hab hxa, hyb⟩
  exact ⟨a, ha, haN, hxa, h.layers.mono_subset h.ordinal ha' hb' hab hyb⟩

/-- Some earlier stage in `N` bounds the stages in `N` that are used by a condition. -/
private theorem exists_free (hi : i ∈ insert δ δ) (h0 : ∅ ∈ i) (hlim : ∀ j ∈ i, insert j j ∈ i)
    {q : ZFSet.{u}} (hq : {x | x ∈ dom q}.Finite) :
    ∃ j ∈ i, j ∈ N ∧ ∀ l ∈ i, l ∈ N → l ∉ j → apply e l ∉ dom q := by
  have hoi := (ZFSet.isOrdinal_succ h.ordinal).mem hi
  have hδ {l} (hl : l ∈ i) : l ∈ δ := by
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact hl
    exact h.ordinal.isTransitive _ hi hl
  have hne {l l'} (hl : l ∈ δ) (hl' : l' ∈ δ) (he : apply e l = apply e l') : l ∉ l' := fun hm ↦
    ZFSet.mem_irrefl _ (he ▸ h.mono l' hl' l hm)
  have hfin : {l | (l ∈ i ∧ l ∈ N) ∧ apply e l ∈ dom q}.Finite := by
    refine Set.Finite.of_finite_image (f := apply e) (hq.subset ?_) fun a ha b hb he ↦ ?_
    · rintro _ ⟨l, hl, rfl⟩
      exact hl.2
    have ha' := hδ ha.1.1
    have hb' := hδ hb.1.1
    rcases (h.ordinal.mem ha').mem_trichotomous (h.ordinal.mem hb') with hm | hm | hm
    exacts [(hne ha' hb' he hm).elim, hm, (hne hb' ha' he.symm hm).elim]
  have key : ∀ T : Set ZFSet.{u}, T.Finite → (∀ l ∈ T, l ∈ i ∧ l ∈ N) →
      ∃ j ∈ i, j ∈ N ∧ ∀ l ∈ T, l ∈ j := by
    intro T hT
    induction T, hT using Set.Finite.induction_on with
    | empty => exact fun _ ↦ ⟨∅, h0, h.adequate.lookup.nat ZFSet.omega_zero, fun _ h ↦ h.elim⟩
    | insert _ _ ih =>
      rename_i a T _ _
      intro hs
      obtain ⟨j, hj, hjN, hjT⟩ := ih fun l hl ↦ hs l (.inr hl)
      obtain ⟨ha, haN⟩ := hs a (.inl rfl)
      rcases (hoi.mem hj).subset_total (hoi.mem (hlim a ha)) with hja | hja
      · refine ⟨_, hlim a ha, (h.adequate.succ a (hδ ha)).mp haN, fun l hl ↦ ?_⟩
        rcases hl with rfl | hl
        exacts [ZFSet.mem_insert _ _, hja (hjT l hl)]
      refine ⟨j, hj, hjN, fun l hl ↦ ?_⟩
      rcases hl with rfl | hl
      exacts [hja (ZFSet.mem_insert _ _), hjT l hl]
  obtain ⟨j, hj, hjN, hjT⟩ := key _ hfin fun l hl ↦ hl.1
  exact ⟨j, hj, hjN, fun l hl hlN hlj hd ↦ hlj (hjT l ⟨⟨hl, hlN⟩, hd⟩)⟩

/-- The limit stage of the comparison. -/
private theorem generic_limit (hi : i ∈ insert δ δ) (hiN : i ∈ N) (h0 : ∅ ∈ i)
    (hlim : ∀ j ∈ i, insert j j ∈ i)
    (hgen : ∀ l ∈ i, l ∈ N → ∀ G, IsGeneric (B.poset h.last) G → B.res G γ = F → ∀ k,
      TrueSet n k₀ (stemsOf B C e α G) l k → GenericIn (L l) N k)
    (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F)
    (hk : TrueSet n k₀ (stemsOf B C e α G) i k) : GenericIn (L i) N k := by
  have hsub {x} (hx : x ∈ k) := hk.sub h.layers h.ordinal h.begin hi hx
  have hst {j} (hj : j ∈ i) (hjN : j ∈ N) : GenericIn (L j) N (ZFSet.sep (· ∈ (L j).P) k) :=
    hgen j hj hjN G hG hF _ (hk.restrict h.layers h.ordinal h.begin hi hj)
  refine ⟨fun x hx ↦ hsub hx, ?_, fun p hp q hq hle ↦ ?_, fun p hp q hq ↦ ?_, fun D hDN hd ↦ ?_⟩
  · rw [h.layers.one i hi, ← h.layers.one ∅ (zero_stage h.ordinal)]
    exact (hk _).mpr (.inl h.begin.generic.one)
  · obtain ⟨j, hj, hjN, hpj, hqj⟩ := h.exists_common_stage hi h0 hlim (hsub hp).1 (hsub hp).2
      hle.mem_right hq
    exact (ZFSet.mem_sep.mp ((hst hj hjN).upward p (ZFSet.mem_sep.mpr ⟨hp, hpj⟩) q hq
      ((h.layers.le_coherent h.ordinal hi hj hpj).mp hle))).1
  · obtain ⟨j, hj, hjN, hpj, hqj⟩ := h.exists_common_stage hi h0 hlim (hsub hp).1 (hsub hp).2
      (hsub hq).1 (hsub hq).2
    obtain ⟨r, hr, h1, h2⟩ := (hst hj hjN).dir p (ZFSet.mem_sep.mpr ⟨hp, hpj⟩) q
      (ZFSet.mem_sep.mpr ⟨hq, hqj⟩)
    obtain ⟨hr, hrj⟩ := ZFSet.mem_sep.mp hr
    exact ⟨r, hr, (h.layers.le_coherent h.ordinal hi hj hrj).mpr h1,
      (h.layers.le_coherent h.ordinal hi hj hrj).mpr h2⟩
  by_contra! hmiss
  have hW := h.model_subset h.last h.sub hG hF
  have hMW : M.carrier ⊆ W := h.model ▸ subset_ext h.start h.generic
  have hiW := trans (insert_mem h.length h.length) hi
  have hDW := h.adequate.sub D hDN
  let P := [n, k₀, C, e, aleph1In M.carrier, i, D]
  have hP : ∀ x ∈ P, x ∈ W := by
    simp only [P, List.mem_cons, List.not_mem_nil, or_false]
    rintro x (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [h.n_mem, h.k_mem, hMW h.coded.mem, hMW h.e_mem, hMW aleph1In_mem, hiW, hDW]
  have hiff (G) (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F) :=
    have := ext_model h.last hG
    have hW := h.model_subset h.last h.sub hG hF
    misses_iff (V := B.ext α G) (g := B.gset α G) (C := C) (e := e) (O := aleph1In M.carrier)
      (i := i) (D := D) (hW h.n_mem) (hW h.k_mem)
  obtain ⟨k₁, hk₁, hk₁'⟩ := h.exists_true_top hG hF hi
  obtain rfl := hk.unique h.layers h.ordinal h.begin hk₁' hi fun _ _ _ _ ↦ Iff.rfl
  obtain ⟨q, hq, hforce⟩ := exists_condition h.last h.start h.sub hG uniform_misses P
    (fun x hx ↦ by rw [hF, h.model]; exact hP x hx) ((hiff G hG hF).mpr ⟨k, hk₁, hk, hmiss⟩)
  obtain ⟨j, hj, hjN, hfree⟩ := h.exists_free hi h0 hlim
    ((mem_fsDomain (B.index_mem h.last)).mp (hG.subset hq)).2.2.2.finite
  obtain ⟨E, hEN, hEd, hE⟩ := h.adequate.reduce i hi hiN j hj hjN D hDN hd
  obtain ⟨c, hc, hcE⟩ := (hst hj hjN).meets E hEN hEd
  obtain ⟨d, hdN, hdD, hr⟩ := hE c hcE ((hst hj hjN).sub c hc).2
  have hoi := (ZFSet.isOrdinal_succ h.ordinal).mem hi
  obtain ⟨l, hl, hjl, hdl⟩ : ∃ l ∈ i, (l = j ∨ j ∈ l) ∧ d ∈ (L l).P := by
    obtain ⟨l, hl, -, hdl⟩ := h.exists_stage hi h0 hlim (hd.1 hdD) hdN
    rcases (hoi.mem hl).mem_trichotomous (hoi.mem hj) with hlj | hlj | hlj
    exacts [⟨j, hj, .inl rfl, h.layers.mono h.ordinal (stage_mem h.ordinal hi hj) hlj hdl⟩,
      ⟨l, hl, .inl hlj, hdl⟩, ⟨l, hl, .inr hlj, hdl⟩]
  have hl' := stage_mem h.ordinal hi hl
  obtain ⟨G', hG', hqG, hres, k', hk', hdk⟩ := h.realize hi hj hjN hfree hgen hG hF hq
    (hk.restrict h.layers h.ordinal h.begin hi hj) hc l hl' (hoi.isTransitive _ hl) hjl d hdl
      hdN fun c' hc' hle ↦ by
      obtain ⟨x, hx, hxc, hxd⟩ := hr c' hc' hle
      obtain ⟨z, hz, -, hzw⟩ := h.layers.exists_reduction h.ordinal hl' i hi (.inr hl) x hx
      refine ⟨z, hz, hzw c' ?_ hxc, hzw d hdl hxd⟩
      rcases hjl with rfl | hjl
      · exact hc'
      exact h.layers.mono h.ordinal hl' hjl hc'
  have hjδ : j ∈ δ := by
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact hj
    exact h.ordinal.isTransitive _ hi hj
  have hF' : B.res G' γ = F := by
    rw [← res_res (h.index hjδ) h.start (h.maps j hjδ).2, hres,
      res_res (h.index hjδ) h.start (h.maps j hjδ).2, hF]
  obtain ⟨k₂, -, hk₂, hmiss'⟩ := (hiff G' hG' hF').mp (hforce G' hG' hqG (hF'.trans hF.symm))
  exact hmiss' d ((hk'.agree h.layers h.ordinal h.begin hk₂ l hl' (fun _ h ↦ h)
    (hoi.isTransitive _ hl) (fun _ _ _ _ ↦ Iff.rfl) d hdl).mp hdk) hdD

/-- **Comparison theorem.** For every generic filter of the iteration after `W`, the conditions of
a stage in `N` that are true for `k₀` and the later Hechler reals form a filter that is generic
over `N`. -/
theorem generic_true (i : ZFSet.{u}) (hi : i ∈ insert δ δ) (hiN : i ∈ N) (G : Set ZFSet.{u})
    (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F) (k : ZFSet.{u})
    (hk : TrueSet n k₀ (stemsOf B C e α G) i k) : GenericIn (L i) N k := by
  have hoD := ZFSet.isOrdinal_succ h.ordinal
  induction i using ZFSet.inductionOn generalizing G k with
  | h i ih =>
  have hgen := fun l (hl : l ∈ i) ↦ ih l hl (stage_mem h.ordinal hi hl)
  by_cases he : i = ∅
  · subst he
    have hkk : k = k₀ := ZFSet.ext fun x ↦ (hk x).trans
      (or_iff_left fun ⟨_, j, hj, _⟩ ↦ ZFSet.notMem_empty j hj)
    exact hkk ▸ h.begin.generic
  by_cases hs : ∃ j, i = insert j j
  · obtain ⟨j, rfl⟩ := hs
    have hjs := ZFSet.mem_insert j j
    have hj : j ∈ δ := by
      rcases ZFSet.mem_insert_iff.mp hi with hi | hi
      · exact hi ▸ hjs
      exact h.ordinal.isTransitive _ hi hjs
    have hjN := (h.adequate.succ j hj).mpr hiN
    exact h.generic_succ hG hF hj hjN hk (hgen j hjs hjN G hG hF)
  push Not at hs
  refine h.generic_limit hi hiN (empty_mem_of_isOrdinal (hoD.mem hi) he) (fun j hj ↦ ?_) hgen hG
    hF hk
  rcases (ZFSet.isOrdinal_succ ((hoD.mem hi).mem hj)).mem_trichotomous (hoD.mem hi) with h' | h' |
    h'
  · exact h'
  · exact (hs j h'.symm).elim
  rcases ZFSet.mem_insert_iff.mp h' with rfl | h'
  · exact (ZFSet.mem_irrefl _ hj).elim
  exact (ZFSet.mem_asymm h' hj).elim

/-- The final model of the iteration contains a filter on the last stage of the layered order that
is generic over `N` and extends `k₀`. -/
theorem exists_generic (hδN : δ ∈ N) (hG : IsGeneric (B.poset h.last) G) (hF : B.res G γ = F) :
    ∃ k ∈ B.ext α G, TrueSet n k₀ (stemsOf B C e α G) δ k ∧ GenericIn (L δ) N k := by
  obtain ⟨k, hk, hk'⟩ := h.exists_true_top hG hF (ZFSet.mem_insert _ _)
  exact ⟨k, hk, hk', h.generic_true δ (ZFSet.mem_insert _ _) hδN G hG hF k hk'⟩

/-- Every condition of `N` becomes true for a suitable generic filter of the iteration after `W`,
provided that the filter `k₀` contains a reduction of the condition. -/
theorem exists_realization (hi : i ∈ insert δ δ) (hiN : i ∈ N) (hG : IsGeneric (B.poset h.last) G)
    (hF : B.res G γ = F) {c d : ZFSet.{u}} (hc : c ∈ k₀) (hd : d ∈ (L i).P) (hdN : d ∈ N)
    (hr : Reduces L ∅ i c d) :
    ∃ G', IsGeneric (B.poset h.last) G' ∧ B.res G' γ = F ∧
      ∃ k, TrueSet n k₀ (stemsOf B C e α G') i k ∧ GenericIn (L i) N k ∧ d ∈ k := by
  have hoi := (ZFSet.isOrdinal_succ h.ordinal).mem hi
  have h0N : ∅ ∈ N := h.adequate.lookup.nat ZFSet.omega_zero
  have hzero (G : Set ZFSet.{u}) : TrueSet n k₀ (stemsOf B C e α G) ∅ k₀ := fun x ↦
    (or_iff_left fun ⟨_, j, hj, _⟩ ↦ ZFSet.notMem_empty j hj).symm
  by_cases h0 : i = ∅
  · subst h0
    exact ⟨G, hG, hF, k₀, hzero G, h.begin.generic,
      h.mem_of_reduces hi hiN h.begin.generic hi (.inl rfl) hc hd hdN hr⟩
  have h0i := empty_mem_of_isOrdinal hoi h0
  obtain ⟨G', hG', -, hres, k, hk, hdk⟩ := h.realize hi h0i h0N (q := ∅)
    (fun l _ _ _ hl ↦ by
      obtain ⟨y, hy⟩ := mem_dom.mp hl
      exact ZFSet.notMem_empty _ hy)
    (fun l hl hlN G hG hF k hk ↦ h.generic_true l (stage_mem h.ordinal hi hl) hlN G hG hF k hk)
    hG hF hG.one_mem (hzero G) hc i hi (fun _ h ↦ h) (.inr h0i) d hd hdN hr
  have hj : ∅ ∈ δ := by
    rcases ZFSet.mem_insert_iff.mp hi with rfl | hi
    · exact h0i
    exact h.ordinal.isTransitive _ hi h0i
  have hF' : B.res G' γ = F := by
    rw [← res_res (h.index hj) h.start (h.maps _ hj).2, hres,
      res_res (h.index hj) h.start (h.maps _ hj).2, hF]
  exact ⟨G', hG', hF', k, hk, h.generic_true i hi hiN G' hG' hF' k hk, hdk⟩

assert_standard_axioms generic_true
assert_standard_axioms exists_realization
assert_standard_axioms exists_generic

end Setting

end TopologyByExample.Forcing.Hechler
