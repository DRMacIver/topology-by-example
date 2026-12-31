/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.SupercompactMeasurable
public import TopologyByExample.Forcing.Ambient.Cardinals
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import Mathlib.SetTheory.Cardinal.Regular

/-!
# Fine measures and the number of ultrafilter extensions

A supercompact cardinal provides fine measures concentrating on small subsets of arbitrary
sets. Pushing one of these measures along a choice of upper bounds gives a countably complete
uniform ultrafilter on the successor of a power-set cardinal. This gives a negative instance
for the formulation of TBE-OP-4251 which excludes free κ-complete ultrafilters on κ.

The translation of coded ultrafilters adapts `SupercompactMeasurable`, written by Claude Opus
5.6 (Anthropic's AI model) working under the direction of Deklan Webster. This file was written
by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Filter Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved.FineMeasures

open Forcing

section Ultrafilter

variable {κ L U : ZFSet.{0}}

/-- The member of the ultrafilter given by a set of small subsets. -/
private noncomputable def code (κ L : ZFSet.{0}) (A : Set (pKappaLambdaIn univ κ L)) : ZFSet.{0} :=
  ZFSet.sep (fun x ↦ ∃ h : x ∈ pKappaLambdaIn univ κ L, ⟨x, h⟩ ∈ A) (pKappaLambdaIn univ κ L)

private theorem mem_code {A : Set (pKappaLambdaIn univ κ L)} {x : ZFSet.{0}} :
    x ∈ code κ L A ↔ ∃ h : x ∈ pKappaLambdaIn univ κ L, ⟨x, h⟩ ∈ A := by
  rw [code, ZFSet.mem_sep]
  exact ⟨And.right, fun h ↦ ⟨h.choose, h⟩⟩

private theorem code_mem_powerset (A : Set (pKappaLambdaIn univ κ L)) :
    code κ L A ∈ TransitiveModel.powersetIn univ (pKappaLambdaIn univ κ L) :=
  mem_powersetIn_univ.mpr fun _ h ↦ (mem_code.mp h).choose

/-- The filter of a normal fine ultrafilter. -/
private noncomputable def filter (h : IsNormalFineKappaCompleteUltrafilterIn univ κ L U) :
    Filter (pKappaLambdaIn univ κ L) where
  sets := {A | code κ L A ∈ U}
  univ_sets := by
    change code κ L univ ∈ U
    convert! h.top_mem
    ext x
    exact mem_code.trans ⟨fun h ↦ h.choose, fun h ↦ ⟨h, trivial⟩⟩
  sets_of_superset {A B} hA hAB := h.upward _ hA _ (code_mem_powerset B) fun x hx ↦ by
    obtain ⟨hx, hxA⟩ := mem_code.mp hx
    exact mem_code.mpr ⟨hx, hAB hxA⟩
  inter_sets {A B} hA hB := by
    change code κ L (A ∩ B) ∈ U
    convert! h.inter_mem _ hA _ hB
    ext x
    rw [ZFSet.mem_inter, mem_code, mem_code, mem_code]
    exact ⟨fun ⟨hx, hA, hB⟩ ↦ ⟨⟨hx, hA⟩, hx, hB⟩, fun ⟨⟨hx, hA⟩, _, hB⟩ ↦ ⟨hx, hA, hB⟩⟩

private theorem mem_filter (h : IsNormalFineKappaCompleteUltrafilterIn univ κ L U)
    {A : Set (pKappaLambdaIn univ κ L)} : A ∈ filter h ↔ code κ L A ∈ U := Iff.rfl

private theorem compl_iff (h : IsNormalFineKappaCompleteUltrafilterIn univ κ L U)
    (A : Set (pKappaLambdaIn univ κ L)) : Aᶜ ∉ filter h ↔ A ∈ filter h := by
  have he : pKappaLambdaIn univ κ L \ code κ L A = code κ L Aᶜ := by
    ext x
    rw [ZFSet.mem_sdiff, mem_code, mem_code]
    exact ⟨fun ⟨hx, hn⟩ ↦ ⟨hx, fun hA ↦ hn ⟨hx, hA⟩⟩, fun ⟨hx, hn⟩ ↦ ⟨hx, fun ⟨_, hA⟩ ↦ hn hA⟩⟩
  rw [mem_filter, mem_filter, ← he, h.sdiff_mem_iff trivial trivial trivial
    fun _ h ↦ (mem_code.mp h).choose, not_not]

private theorem countableInter (h : IsNormalFineKappaCompleteUltrafilterIn univ κ L U)
    (hω : ZFSet.omega ∈ κ) : CountableInterFilter (filter h) := by
  refine ⟨fun S hS hmem ↦ ?_⟩
  rcases S.eq_empty_or_nonempty with rfl | hne
  · rw [sInter_empty]
    exact univ_mem
  obtain ⟨A, rfl⟩ := hS.exists_eq_range hne
  let i (k : ℕ) : (ZFSet.omega : ZFSet.{0}) := ⟨zfNat k, zfNat_mem_omega k⟩
  have hi : Function.Injective i := fun k l h ↦ zfNat_injective (congrArg Subtype.val h)
  let f (n : (ZFSet.omega : ZFSet.{0})) : ZFSet.{0} := code κ L (A (Function.invFun i n))
  have hf : ZFSet.IsFunc ZFSet.omega U (funGraph ZFSet.omega f) :=
    isFunc_funGraph fun n ↦ hmem _ (mem_range_self _)
  refine h.upward _ (h.kappa_complete _ hω _ trivial hf) _ (code_mem_powerset _) fun x hx ↦ ?_
  obtain ⟨hxP, hx⟩ := ZFSet.mem_sep.mp hx
  refine mem_code.mpr ⟨hxP, ?_⟩
  rintro _ ⟨k, rfl⟩
  have h1 : Forcing.apply (funGraph ZFSet.omega f) (zfNat k) = code κ L (A k) := by
    refine apply_eq_of_mem (isFunction_funGraph f) (pair_mem_funGraph.mpr ⟨zfNat_mem_omega k, ?_⟩)
    change code κ L (A (Function.invFun i (i k))) = _
    rw [Function.leftInverse_invFun hi k]
  have h2 := hx _ (zfNat_mem_omega k)
  rw [h1] at h2
  exact (mem_code.mp h2).choose_spec

private theorem press (h : IsNormalFineKappaCompleteUltrafilterIn univ κ L U)
    (f : pKappaLambdaIn univ κ L → L)
    (hf : ∀ᶠ y in filter h, (f y).val ∈ y.val) :
    ∃ a : L, ∀ᶠ y in filter h, f y = a := by
  let A := code κ L {y | (f y).val ∈ y.val}
  have hA : A ∈ U := hf
  let d (x : A) : pKappaLambdaIn univ κ L := ⟨x.val, (mem_code.mp x.property).choose⟩
  let F (x : A) := (f (d x)).val
  have hg : ZFSet.IsFunc A L (funGraph A F) := isFunc_funGraph fun x ↦ (f (d x)).property
  have heq (x : A) : Forcing.apply (funGraph A F) x.val = F x :=
    apply_eq_of_mem (isFunction_funGraph F) (pair_mem_funGraph.mpr ⟨x.property, rfl⟩)
  obtain ⟨a, ha, hconst⟩ := h.normal A hA _ trivial hg fun x hx ↦ by
    rw [heq ⟨x, hx⟩]
    exact (mem_code.mp hx).choose_spec
  refine ⟨⟨a, ha⟩, h.upward _ hconst _ (code_mem_powerset _) ?_⟩
  intro x hx
  obtain ⟨hx, hfx⟩ := ZFSet.mem_sep.mp hx
  exact mem_code.mpr ⟨(d ⟨x, hx⟩).property, Subtype.ext ((heq ⟨x, hx⟩).symm.trans hfx)⟩

end Ultrafilter

/-- Fine countably complete measures on supports of bounded size, with the pressing-down
property. The index type and the ultrafilter both live in the universe of the given set. -/
public theorem fine {κ : ZFSet.{0}} (hκ : IsSupercompactIn univ κ) (T : Type) :
    ∃ (J : Type) (u : Ultrafilter J) (s : J → Set T),
      CountableInterFilter (u : Filter J) ∧
      (∀ j, #(s j) ≤ κ.card) ∧
      (∀ i, ∀ᶠ j in (u : Filter J), i ∈ s j) ∧
      (∀ f : J → T, (∀ᶠ j in (u : Filter J), f j ∈ s j) →
        ∃ x, ∀ᶠ j in (u : Filter J), f j = x) := by
  let L := (max κ.rank (#T).ord).toZFSet
  have hord : κ.IsOrdinal := hκ.2.2.1.1.1
  have hκL : κ ⊆ L := by
    calc
      κ = κ.rank.toZFSet := hord.toZFSet_rank_eq.symm
      _ ⊆ L := Ordinal.toZFSet_monotone (le_max_left _ _)
  have hTL : #T ≤ L.card := by
    unfold L
    rw [Ordinal.card_toZFSet]
    exact (card_ord _).symm.le.trans (Ordinal.card_monotone (le_max_right _ _))
  obtain ⟨eT⟩ : Nonempty (T ↪ Shrink.{0} L) := hTL
  let g : T → L := (equivShrink.{0} L).symm ∘ eT
  have hg : Function.Injective g := (equivShrink.{0} L).symm.injective.comp eT.injective
  obtain ⟨U, -, h⟩ := hκ.2.2.2 L trivial (ZFSet.isOrdinal_toZFSet _) hκL
  let P := pKappaLambdaIn univ κ L
  let u := Ultrafilter.ofComplNotMemIff (filter h) (compl_iff h)
  have : CountableInterFilter (u : Filter P) := countableInter h hκ.2.1
  let J := Shrink.{0} P
  let e : P ≃ J := equivShrink P
  let s : J → Set T := fun j ↦ {i | (g i).val ∈ (e.symm j).val}
  refine ⟨J, u.map e, s, inferInstanceAs (CountableInterFilter (Filter.map e (u : Filter P))),
    ?_, ?_, ?_⟩
  · intro j
    let y := (e.symm j).val
    obtain ⟨-, -, γ, hγ, hi⟩ :=
      (mem_pKappaLambdaIn (M := univ) (κ := κ) (lam := L) trivial).mp (e.symm j).property
    refine le_trans ?_ ((hasInjectionIn_univ_iff.mp hi).trans
      (ZFSet.card_mono (hord.subset_of_mem hγ)))
    exact ⟨⟨fun a : s j ↦ equivShrink.{0} y ⟨(g a.val).val, a.property⟩,
      fun a b hab ↦ Subtype.ext (hg (Subtype.ext (congrArg (fun z : y ↦ z.val)
        ((equivShrink.{0} y).injective hab))))⟩⟩
  · intro i
    change ∀ᶠ y in filter h, (g i).val ∈ (e.symm (e y)).val
    simp only [e.symm_apply_apply]
    refine h.upward _ (h.fine _ (g i).property) _ (code_mem_powerset _) ?_
    intro y hy
    obtain ⟨hy, hgy⟩ := ZFSet.mem_sep.mp hy
    exact mem_code.mpr ⟨hy, hgy⟩
  · intro f hf
    change ∀ᶠ y in filter h, (g (f (e y))).val ∈ (e.symm (e y)).val at hf
    simp only [e.symm_apply_apply] at hf
    obtain ⟨a, ha⟩ := press h (g ∘ f ∘ e) hf
    have ha' : ∀ᶠ y in (u : Filter P), g (f (e y)) = a := ha
    obtain ⟨z, hz⟩ := ha'.exists
    exact ⟨f (e z), ha'.mono (fun _ hy ↦ hg (hy.trans hz.symm))⟩

/-- The successor of any infinite cardinal above the supercompact carries a countably
complete uniform ultrafilter. -/
public theorem successor {κ : ZFSet.{0}} (hκ : IsSupercompactIn univ κ)
    {c : Cardinal.{0}} (hc : ℵ₀ ≤ c) (hle : κ.card ≤ c) :
    ∃ (R : Type) (v : Ultrafilter R), #R = Order.succ c ∧
      CountableInterFilter (v : Filter R) ∧ (∀ A ∈ v, #A = #R) := by
  let R := (Order.succ c).ord.ToType
  have hm : #R = Order.succ c := (mk_toType _).trans (card_ord _)
  have hr : Order.cof R = Order.succ c :=
    (Ordinal.cof_toType _).trans (isRegular_succ hc).cof_ord
  obtain ⟨J, u, s, hu, hs, hf, -⟩ := fine hκ R
  have bound (j : J) : ∃ b : R, ∀ a ∈ s j, a < b := by
    apply not_isCofinal_iff.mp
    intro h
    exact (Order.lt_succ c).not_ge (hr.ge.trans ((Order.cof_le h).trans ((hs j).trans hle)))
  choose f hbound using bound
  refine ⟨R, u.map f, hm, inferInstanceAs (CountableInterFilter (Filter.map f (u : Filter J))),
    fun A hA ↦ le_antisymm (mk_set_le A) ?_⟩
  have hcA : IsCofinal A := by
    intro a
    have h : ∀ᶠ j in (u : Filter J), f j ∈ A := hA
    obtain ⟨j, hj, ha⟩ := (h.and (hf a)).exists
    exact ⟨f j, hj, (hbound j a ha).le⟩
  exact (hm.trans hr.symm).le.trans (Order.cof_le hcA)

private theorem notMeasurable (T : Type) :
    ¬ (ℵ₀ < #(Set T) ∧ ∃ U : Ultrafilter (Set T), (∀ x, U ≠ pure x) ∧
      ∀ (ι : Type) (A : ι → Set (Set T)), #ι < #(Set T) →
        (∀ i, A i ∈ U) → (⋂ i, A i) ∈ U) := by
  rintro ⟨-, U, hfree, hcomplete⟩
  let x := {i : T | ∀ᶠ a in (U : Filter (Set T)), i ∈ a}
  let A (i : T) := {a : Set T | i ∈ a ↔ i ∈ x}
  have hA (i : T) : A i ∈ U := by
    by_cases hi : i ∈ x
    · exact (show ∀ᶠ a in (U : Filter (Set T)), i ∈ a from hi).mono
        fun _ ha ↦ iff_of_true ha hi
    · exact (Ultrafilter.eventually_not.mpr
        (show ¬∀ᶠ a in (U : Filter (Set T)), i ∈ a from hi)).mono
        fun _ ha ↦ iff_of_false ha hi
  apply hfree x
  apply Ultrafilter.coe_le_coe.mp
  rw [Ultrafilter.coe_pure, le_pure_iff]
  exact mem_of_superset (hcomplete T A (by rw [mk_set]; exact cantor _) hA)
    fun _ h ↦ Set.ext fun i ↦ mem_iInter.mp h i

/-- TBE-OP-4251 fails relative to a supercompact cardinal. The predecessor of the
uniform filter's cardinality is nonmeasurable in the sense of the formal question. -/
public theorem op4251 (h : ∃ κ : ZFSet.{0}, IsSupercompactIn univ κ) :
    ¬ Opit1SetTheoretic.HartVanMillCountablyCompleteFilterUltrafilterCount := by
  obtain ⟨κ, hκ⟩ := h
  let T := (max ℵ₀ κ.card).out
  have hc : max ℵ₀ κ.card < #(Set T) := by
    rw [mk_set, show #T = _ from mk_out _]
    exact cantor _
  have hi := (le_max_left _ _).trans hc.le
  obtain ⟨R, v, hm, hv, hu⟩ := successor hκ hi ((le_max_right _ _).trans hc.le)
  intro hcount
  have he := hcount (Set T) R v (aleph0_le_mk_iff.mp hi) (notMeasurable T) hm
    (NeBot.ne inferInstance) hu (fun _ hA ↦ countable_iInter_mem.mpr hA)
  have hb : 1 < (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ #R) := by
    have hR : ℵ₀ ≤ #R := hi.trans ((Order.le_succ _).trans hm.ge)
    exact ((one_lt_aleph0.trans_le hR).trans (cantor _)).trans (cantor _)
  apply hb.not_ge
  rw [← he, mk_le_one_iff_set_subsingleton]
  intro u₁ h₁ u₂ h₂
  have h₁' : (u₁ : Filter R) ≤ v := fun _ hA ↦ h₁.2 _ hA
  have h₂' : (u₂ : Filter R) ≤ v := fun _ hA ↦ h₂.2 _ hA
  exact (Ultrafilter.coe_le_coe.mp h₁').trans (Ultrafilter.coe_le_coe.mp h₂').symm

end TopologyByExample.OpenProblems.Resolved.FineMeasures
