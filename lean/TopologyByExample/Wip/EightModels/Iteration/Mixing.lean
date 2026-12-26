/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Order
import TopologyByExample.Forcing.Internal.Selector

/-!
# Mixing conditions over a countable antichain

Suppose that conditions are given above the elements of a countable antichain of conditions below a
cut, and that the guides of all of them above the cut lie in one pattern. There is a single
condition with a prescribed prefix which, below every element of the antichain, is stronger than
the condition given there. Its guides lie in the same pattern.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel

section Countable

variable {M : Set ZFSet.{u}} [TransitiveModel M] {A B : ZFSet.{u}}

/-- A set whose elements are determined by elements of a countable set is countable. -/
theorem countable_of_rel (hA : A ∈ M) (hB : B ∈ M) (hc : IsCountableIn M A)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R) (h : ∀ y ∈ B, ∃ x ∈ A, R x y)
    (hu : ∀ x ∈ A, ∀ y ∈ B, ∀ y' ∈ B, R x y → R x y' → y = y') : IsCountableIn M B := by
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable hB hA
    (P := fun y x ↦ R x y) (hR.reindex fun | 0 => 1 | _ => 0) h
  refine isCountableIn_of_hasInjectionIn hB hA ⟨F, hF, hFf, fun x₁ h₁ x₂ h₂ y hy hy₁ hy₂ ↦ ?_⟩ hc
  have hfn := isFunction_of_isFunc hFf
  refine hu y hy x₁ h₁ x₂ h₂ ?_ ?_
  · rw [← apply_eq_of_mem hfn hy₁]
    exact hFR x₁ h₁
  · rw [← apply_eq_of_mem hfn hy₂]
    exact hFR x₂ h₂

/-- The union of the domains of the members of a countable set is countable. -/
theorem countable_dom_sUnion (hA : A ∈ M) (hc : IsCountableIn M A)
    (h : ∀ a ∈ A, IsCountableIn M (dom a)) : IsCountableIn M (dom (ZFSet.sUnion A)) := by
  have hS := dom_mem (sUnion_mem hA)
  let F := ZFSet.sep (fun x ↦ ∃ a ∈ A, x = dom a) (powersetIn M (dom (ZFSet.sUnion A)))
  have hF : F ∈ M := sep_mem_of_definable (by zfdef) (powersetIn_mem hS)
  have hFc : IsCountableIn M F := by
    refine countable_of_rel hA hF hc (R := fun a x ↦ x = dom a) (by zfdef) (fun y hy ↦ ?_)
      fun x _ y _ y' _ hy hy' ↦ hy.trans hy'.symm
    exact (ZFSet.mem_sep.mp hy).2
  have he : dom (ZFSet.sUnion A) = ZFSet.sUnion F := by
    ext z
    rw [ZFSet.mem_sUnion]
    constructor
    · intro hz
      obtain ⟨y, hy⟩ := mem_dom.mp hz
      obtain ⟨a, ha, hya⟩ := ZFSet.mem_sUnion.mp hy
      refine ⟨dom a, ZFSet.mem_sep.mpr ⟨(mem_powersetIn hS).mpr ⟨dom_mem (trans hA ha),
        dom_mono fun w hw ↦ ZFSet.mem_sUnion.mpr ⟨a, ha, hw⟩⟩, a, ha, rfl⟩, mem_dom.mpr ⟨y, hya⟩⟩
    · rintro ⟨x, hx, hz⟩
      exact ((mem_powersetIn hS).mp (ZFSet.mem_sep.mp hx).1).2 hz
  rw [he]
  refine isCountableIn_sUnion_of_isCountableIn hF hFc fun x hx ↦ ?_
  obtain ⟨-, a, ha, rfl⟩ := ZFSet.mem_sep.mp hx
  exact h a ha

end Countable

namespace GuideData

variable {M : Set ZFSet.{u}} [TransitiveModel M] {D : GuideData M} {i k q t f : ZFSet.{u}}

/-- **Mixing.** The function `f` assigns to each element of a countable antichain at the cut `i` a
condition with this prefix. If the guides of all these conditions above `i` lie in the pattern `t`,
then they can be mixed to a condition with any prefix `q`. -/
theorem Good.mix (h : D.Good k) (hk : D.Cut k) (hb : D.b ⊆ i) (hi : i ⊆ k) (hiM : i ∈ M)
    (hio : ZFSet.IsOrdinal i) (hq : q ∈ D.conds i) (ht : t ∈ D.T) (hf : f ∈ M)
    (hfn : IsFunction f) (hc : IsCountableIn M (dom f))
    (hfv : ∀ a c, ZFSet.pair a c ∈ f → a ∈ D.conds i ∧ c ∈ D.conds k ∧ restrict c i = a ∧
      Along i c t)
    (ha : ∀ a ∈ dom f, ∀ a' ∈ dom f, (∃ r ∈ D.conds i, D.Le r a ∧ D.Le r a') → a = a') :
    ∃ q' ∈ D.conds k, restrict q' i = q ∧ Along i q' t ∧ ∀ a c, ZFSet.pair a c ∈ f →
      ∀ s ∈ D.conds i, D.Le s a → D.Le (graft s i q') c := by
  have htM := D.patterns_mem ht
  have hR := ran_mem hf
  have hLM := D.L_mem
  have hEM := D.E_mem
  have hrE := ran_mem hEM
  let I := dom (ZFSet.sUnion (ran f))
  have hI : I ∈ M := dom_mem (sUnion_mem hR)
  have hfr {c : ZFSet.{u}} (hc : c ∈ ran f) : c ∈ D.conds k ∧ Along i c t ∧
      ZFSet.pair (restrict c i) c ∈ f := by
    obtain ⟨a, ha⟩ := mem_ran.mp hc
    obtain ⟨-, h₂, h₃, h₄⟩ := hfv a c ha
    exact ⟨h₂, h₄, h₃ ▸ ha⟩
  have hIc : IsCountableIn M I := by
    refine countable_dom_sUnion hR ?_ fun c hc ↦ (D.mem_conds.mp (hfr hc).1).1.countable
    exact countable_of_rel (dom_mem hf) hR hc (R := fun a c ↦ ZFSet.pair a c ∈ f) (by zfdef)
      (fun c hc ↦ ⟨_, dom_of_mem (hfr hc).2.2, (hfr hc).2.2⟩)
      fun a _ c _ c' _ h h' ↦ hfn.2 _ _ _ h h'
  have hIm {j : ZFSet.{u}} (hj : j ∈ I) : ∃ c ∈ ran f, j ∈ dom c := by
    obtain ⟨e, he⟩ := mem_dom.mp hj
    obtain ⟨c, hc, hec⟩ := ZFSet.mem_sUnion.mp he
    exact ⟨c, hc, dom_of_mem hec⟩
  have hIk : I ⊆ k := fun j hj ↦
    let ⟨_, hc, hj⟩ := hIm hj
    (D.mem_conds.mp (hfr hc).1).2 hj
  let P (j e : ZFSet.{u}) : Prop := j ∉ i → D.Ent j e ∧ (∃ g ∈ M, ∃ x ∈ M, e = ZFSet.pair g x ∧
    ZFSet.pair j g ∈ t) ∧ ∀ c ∈ ran f, ∀ e₁ ∈ M, ZFSet.pair j e₁ ∈ c →
      D.Rel j (restrict c j) e e₁
  have hP : Definable2 M P := by
    unfold P Ent Rel
    zfdef
  have hex : ∀ j ∈ I, ∃ e ∈ ran D.E, P j e := by
    intro j hj
    obtain ⟨c₀, hc₀, hjc₀⟩ := hIm hj
    have hc₀' := D.mem_conds.mp (hfr hc₀).1
    have he₀ := pair_apply_mem hc₀'.1.isFunction hjc₀
    by_cases hji : j ∈ i
    · exact ⟨_, mem_ran.mpr ⟨j, hc₀'.1.subset he₀⟩, fun h ↦ (h hji).elim⟩
    have hjk := hIk hj
    have hjM := (hk.of_mem hjk).mem
    have hij : i ⊆ j := by
      rcases ZFSet.IsOrdinal.mem_trichotomous hio (hk.of_mem hjk).ord with h | h | h
      · exact (hk.of_mem hjk).ord.isTransitive _ h
      · exact h ▸ fun _ hx ↦ hx
      · exact (hji h).elim
    obtain ⟨Q, hQ, hE, hIt⟩ := h j hjk
    have hIt := hIt fun hjb ↦ hji (hb hjb)
    obtain ⟨g, x₀, hgx, hg⟩ := (hfr hc₀).2.1 j _ he₀ hji
    have hC := D.conds_mem hjM
    let f' := ZFSet.pairSep (fun x e₁ ↦ ∃ c ∈ ran f, x = restrict c j ∧ ZFSet.pair j e₁ ∈ c)
      (D.conds j) (ran D.E)
    have hf' : f' ∈ M := pairSep_mem (by zfdef) hC hrE
    have hf'i {x e₁ : ZFSet.{u}} : ZFSet.pair x e₁ ∈ f' ↔ ∃ c ∈ ran f, x = restrict c j ∧
        ZFSet.pair j e₁ ∈ c := by
      refine pair_mem_pairSep_iff.trans ⟨fun h ↦ h.2.2, ?_⟩
      rintro ⟨c, hc, rfl, he⟩
      have hc' := (D.mem_conds.mp (hfr hc).1).1
      exact ⟨restrict_mem_conds hc' hjM, mem_ran.mpr ⟨j, hc'.subset he⟩, c, hc, rfl, he⟩
    have hun {c c' r : ZFSet.{u}} (hc : c ∈ ran f) (hc' : c' ∈ ran f) (hr : D.Cond r)
        (h₁ : D.Le r (restrict c j)) (h₂ : D.Le r (restrict c' j)) : c = c' := by
      have hr1 := h₁.restrict hio
      have hr2 := h₂.restrict hio
      rw [restrict_restrict' hij] at hr1 hr2
      have := ha _ (dom_of_mem (hfr hc).2.2) _ (dom_of_mem (hfr hc').2.2)
        ⟨_, restrict_mem_conds hr hiM, hr1, hr2⟩
      exact hfn.2 _ _ _ (hfr hc).2.2 (this ▸ (hfr hc').2.2)
    have hfn' : IsFunction f' := by
      refine ⟨fun z hz ↦ ?_, fun x e₁ e₂ h₁ h₂ ↦ ?_⟩
      · obtain ⟨x, -, y, -, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
        exact ⟨x, y, rfl⟩
      · obtain ⟨c, hc, rfl, he₁⟩ := hf'i.mp h₁
        obtain ⟨c', hc', he, he₂⟩ := hf'i.mp h₂
        have hcc := D.mem_conds.mp (restrict_mem_conds (D.mem_conds.mp (hfr hc).1).1 hjM)
        have hrf := (h.mono (hk.ord.isTransitive _ hjk)).refl (hk.of_mem hjk)
          (D.mem_conds.mpr hcc)
        obtain rfl := hun hc hc' hcc.1 hrf (he ▸ hrf)
        exact (D.mem_conds.mp (hfr hc).1).1.isFunction.2 _ _ _ he₁ he₂
    have hAn : Q.IsAntichain (dom f') := by
      constructor
      · intro x hx
        obtain ⟨e, he⟩ := mem_dom.mp hx
        obtain ⟨c, hc, rfl, -⟩ := hf'i.mp he
        exact hQ.P_eq ▸ restrict_mem_conds (D.mem_conds.mp (hfr hc).1).1 hjM
      · rintro x hx y hy hne ⟨r, -, hrx, hry⟩
        obtain ⟨e, he⟩ := mem_dom.mp hx
        obtain ⟨c, hc, rfl, -⟩ := hf'i.mp he
        obtain ⟨e, he⟩ := mem_dom.mp hy
        obtain ⟨c', hc', rfl, -⟩ := hf'i.mp he
        obtain ⟨hr, -, h₁⟩ := (hQ.le_iff _ _).mp hrx
        obtain ⟨-, -, h₂⟩ := (hQ.le_iff _ _).mp hry
        exact hne (by rw [hun hc hc' (D.mem_conds.mp hr).1 h₁ h₂])
    obtain ⟨x, hx, hxr⟩ := hIt.mix g (dom f') (dom_mem hf')
      ⟨_, dom_of_mem (hf'i.mpr ⟨c₀, hc₀, rfl, he₀⟩)⟩ hAn f' hf' hfn' rfl fun a y hay ↦ by
        obtain ⟨c, hc, -, he⟩ := hf'i.mp hay
        obtain ⟨g', z, rfl, hg'⟩ := (hfr hc).2.1 j _ he hji
        obtain rfl := (D.patterns.isFunction t ht).2 _ _ _ hg hg'
        exact ⟨z, rfl, (D.mem_conds.mp (hfr hc).1).1.pair_entry he⟩
    have hm := of_pair_mem (of_pair_mem (TransitiveModel.trans D.E_mem hx)).2
    exact ⟨_, mem_ran.mpr ⟨j, hx⟩, fun _ ↦ ⟨hx, ⟨g, hm.1, x, hm.2, rfl, hg⟩,
      fun c hc e₁ _ he ↦ (hxr _ _ (hf'i.mpr ⟨c, hc, rfl, he⟩)).1⟩⟩
  obtain ⟨m, hm, hmf, hmP⟩ := exists_selector_of_definable hI hrE hP hex
  have hmF := isFunction_of_isFunc hmf
  have hmd := dom_eq_of_isFunc hmf
  have hme {j e : ZFSet.{u}} (he : ZFSet.pair j e ∈ m) : j ∈ I ∧ P j e := by
    have hj : j ∈ I := hmd ▸ dom_of_mem he
    exact ⟨hj, apply_eq_of_mem hmF he ▸ hmP j hj⟩
  have hgl {s : ZFSet.{u}} (hs : s ∈ D.conds i) := glue_mem (q := m) hb hi hiM hk hs hm
    (fun j e he hj ↦ ⟨hIk (hme he).1, ((hme he).2 hj).1⟩) hmF (hmd ▸ hIc) ht
    fun j e he hj ↦ by
      obtain ⟨-, ⟨g, -, x, -, h⟩, -⟩ := (hme he).2 hj
      exact ⟨g, x, h⟩
  obtain ⟨h₁, h₂, h₃⟩ := hgl hq
  refine ⟨_, h₁, h₂, h₃, fun a c hac s hs hsa ↦ ?_⟩
  have he : graft s i (graft q i m) = graft s i m := by
    have h₀ : ∀ j e, ZFSet.pair j e ∈ q → j ∈ i :=
      fun j e h ↦ (D.mem_conds.mp hq).2 (dom_of_mem h)
    have hp {n : ZFSet.{u}} (hn : ∀ z ∈ n, ∃ a b, z = ZFSet.pair a b) :
        ∀ z ∈ graft s i n, ∃ a b, z = ZFSet.pair a b := fun z hz ↦
      (ZFSet.mem_union.mp hz).elim ((D.mem_conds.mp hs).1.isFunction.1 z)
        fun h ↦ hn z (above_subset h)
    refine ext_pairs (hp (D.mem_conds.mp h₁).1.isFunction.1) (hp hmF.1) fun j e ↦ ?_
    simp only [pair_mem_graft]
    have := h₀ j e
    tauto
  rw [he]
  obtain ⟨h₁, h₂, -⟩ := hgl hs
  have hcr : c ∈ ran f := mem_ran.mpr ⟨a, hac⟩
  have hcc := D.mem_conds.mp (hfr hcr).1
  obtain ⟨-, -, hca, -⟩ := hfv a c hac
  set r := graft s i m with hr
  suffices ∀ j ∈ k, ∀ e, ZFSet.pair j e ∈ c → ∃ e', ZFSet.pair j e' ∈ r ∧
      D.Rel j (restrict r j) e' e from fun j e he ↦ this j (hcc.2 (dom_of_mem he)) e he
  intro j
  induction j using ZFSet.inductionOn with
  | h j ih =>
    intro hjk e he
    have hjo := (hk.of_mem hjk).ord
    by_cases hj : j ∈ i
    · obtain ⟨e', he', hr'⟩ := hsa j e (hca ▸ pair_mem_restrict.mpr ⟨he, hj⟩)
      refine ⟨e', pair_mem_graft.mpr (.inl he'), ?_⟩
      rwa [← restrict_restrict' (hio.isTransitive _ hj), h₂]
    · have hle : D.Le (restrict r j) (restrict c j) := by
        intro ξ e₁ h₁
        obtain ⟨h₁, hξ⟩ := pair_mem_restrict.mp h₁
        obtain ⟨e', he', h'⟩ := ih ξ hξ (hk.ord.isTransitive _ hjk hξ) e₁ h₁
        exact ⟨e', pair_mem_restrict.mpr ⟨he', hξ⟩, by
          rwa [restrict_restrict' (hjo.isTransitive _ hξ)]⟩
      obtain ⟨Q, hQ, hE, -⟩ := h j hjk
      have hjM := (hk.of_mem hjk).mem
      have hjI : j ∈ I := mem_dom.mpr ⟨e, ZFSet.mem_sUnion.mpr ⟨c, hcr, he⟩⟩
      have hjm := pair_apply_mem hmF (hmd.symm ▸ hjI)
      refine ⟨_, pair_mem_graft.mpr (.inr ⟨hjm, hj⟩), hE.mono _ _ _ _ ((hQ.le_iff _ _).mpr
        ⟨restrict_mem_conds (D.mem_conds.mp h₁).1 hjM, restrict_mem_conds hcc.1 hjM, hle⟩)
        (((hme hjm).2 hj).2.2 c hcr e (of_pair_mem (TransitiveModel.trans hcc.1.mem he)).2 he)⟩

end GuideData

end TopologyByExample.Forcing.EightModels

end
