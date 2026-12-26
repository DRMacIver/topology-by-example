/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.EightModels.Iteration.Core
public import TopologyByExample.Wip.EightModels.Iteration.Recipe
import TopologyByExample.Wip.EightModels.Iteration.Mixing

/-!
# The iteration in the intermediate models

Let `N` be the extension of `M` by a generic filter `H` for the patterns on `κ`, and let `N'` be the
extension by the part of `H` below `j`. The iteration of length `κ` can be carried out in `N`, and
the iteration of length `j` in `N'`. We show that the two iterations have the same conditions in
`M`, with the same order, below `j`. These conditions are dense in both.

It follows that an ultrafilter for the stage `j` can be constructed in `N'`. If in `N'` there is a
name for an ultrafilter over the iteration of length `j` which does the task of the stage `j`, then
the iterand at the stage `j` in `N` is guided by an ultrafilter which does this task.

The construction follows the notes on eight models with a small category cover in pull request 1717
of this repository, written by Codex (OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.EightModels

open TransitiveModel TopologyByExample.EightModels.Trees Hechler

variable {M N N' : CTM.{u}} {κ b i j l p q K B e X s : ZFSet.{u}} {hκ : κ ∈ M.carrier}
  {hj : j ∈ M.carrier} {H : Set ZFSet.{u}} {Z : ForcingPoset M.carrier}
  {Task Task' : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A set of the ground model is countable in the extension only if it is countable in the ground
model. -/
theorem IsPatternModel.countable_iff (h : IsPatternModel M N κ hκ H) (hs : s ∈ M.carrier) :
    IsCountableIn N.carrier s ↔ IsCountableIn M.carrier s := by
  constructor
  · intro hc
    obtain ⟨hH, rfl⟩ := h
    exact (countable_mem (isCountablyClosedIn_patternForcing hκ FS_mem) hH hs
      (subset_genericExtension _ hH.one_mem hs) (fun _ h ↦ h) hc).2
  · exact fun hc ↦ hc.imp fun f hf ↦ ⟨h.sub hf.1, hf.2⟩

/-- The tasks of the stages below `j` have the same meaning in both models, for posets with the same
core. -/
@[expose] def TasksAgree (M N N' : CTM.{u}) (j : ZFSet.{u})
    (Task Task' : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) : Prop :=
  ∀ i ∈ j, ∀ (Q : ForcingPoset N.carrier) (Q' : ForcingPoset N'.carrier),
    SameCore M.carrier Q Q' → ∀ K ∈ N'.carrier, (∀ z ∈ K, z ∈ M.carrier) →
      (Task i (ZFSet.pair Q.P Q.le) K ↔ Task' i (ZFSet.pair Q'.P Q'.le) K)

private theorem isNice_of {V V' : CTM.{u}} {P P' : ZFSet.{u}}
    (hK : ∀ z ∈ K, z ∈ M.carrier) (hV' : M.carrier ⊆ V'.carrier)
    (hP : ∀ p ∈ M.carrier, p ∈ P → p ∈ P') (h : Frame.IsNice V.carrier P K) :
    Frame.IsNice V'.carrier P' K := by
  intro z hz
  obtain ⟨a, -, p, hp, rfl, h'⟩ := h z hz
  have hm := of_pair_mem (hK _ hz)
  refine ⟨a, hV' hm.1, p, hP p hm.2 hp, rfl, fun w hw ↦ ?_⟩
  obtain ⟨n, hn, r, hr, rfl⟩ := h' w hw
  exact ⟨n, hn, r, hP r (of_pair_mem (trans hm.1 hw)).2 hr, rfl⟩

/-- The iterations in the two models agree at the stage `l` on the sets in `M`. -/
private structure AgreeAt (M : CTM.{u}) (D : GuideData N.carrier) (D' : GuideData N'.carrier)
    (l : ZFSet.{u}) : Prop where
  ent : ∀ x ∈ M.carrier, D.Ent l x ↔ D'.Ent l x
  rel : ∀ p ∈ M.carrier, p ∈ D.conds l → ∀ x' ∈ M.carrier, ∀ x ∈ M.carrier,
    D.Rel l p x' x ↔ D'.Rel l p x' x

section Agree

variable {D : GuideData N.carrier} {D' : GuideData N'.carrier}
  {R R' : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

private theorem conds_iff (h : IsPatternModel M N κ hκ H)
    (h' : IsPatternModel M N' j hj (cutFilter H j)) (hκo : ZFSet.IsOrdinal κ)
    (hjo : ZFSet.IsOrdinal j) (hjκ : j ⊆ κ) (hb : b ∈ insert κ κ) (hb' : b ∈ insert j j)
    (hF : Follows D (genericFrame h hκo hb Z) R) (hF' : Follows D' (genericFrame h' hjo hb' Z) R')
    (hij : i ⊆ j) (ha : ∀ l ∈ i, AgreeAt M D D' l) (hp : p ∈ M.carrier) :
    p ∈ D.conds i ↔ p ∈ D'.conds i := by
  have hbb : D.b = b := hF.base
  have hbb' : D'.b = b := hF'.base
  have hκκ : D.κ = κ := hF.length
  have hκκ' : D'.κ = j := hF'.length
  have hT {t : ZFSet.{u}} : t ∈ D.T ↔ t ∈ H ∧ dom t ⊆ κ \ b := by
    rw [hF.patterns, mem_genericFrame_T]
  have hT' {t : ZFSet.{u}} : t ∈ D'.T ↔ t ∈ cutFilter H j ∧ dom t ⊆ j \ b := by
    rw [hF'.patterns, mem_genericFrame_T]
  have hfit {t : ZFSet.{u}} : D.Fits p t ↔ D'.Fits p t := by
    unfold GuideData.Fits
    rw [hbb, hbb']
  have hd {t : ZFSet.{u}} (hf : D.Fits p t) (ht : t ∈ D.T ∨ t ∈ D'.T) : dom t ⊆ dom p := by
    intro a ha
    obtain ⟨g, hg⟩ := mem_dom.mp ha
    obtain ⟨-, x, hx⟩ := (hf a g).mp hg
    exact GuideData.dom_of_mem hx
  rw [D.mem_conds, D'.mem_conds]
  have hdom := dom_mem hp
  constructor
  · rintro ⟨hc, hi⟩
    obtain ⟨t, ht, hf⟩ := hc.fits
    refine ⟨⟨h'.sub hp, fun z hz ↦ ?_, hc.isFunction, hκκ' ▸ hi.trans hij,
      (h'.countable_iff hdom).mpr ((h.countable_iff hdom).mp hc.countable), t, hT'.mpr ?_,
        hfit.mp hf⟩, hi⟩
    · obtain ⟨l, x, rfl⟩ := hc.isFunction.1 z hz
      exact ((ha l (hi (GuideData.dom_of_mem hz))).ent x (of_pair_mem (trans hp hz)).2).mp
        (hc.subset hz)
    · have htj := ((hd hf (.inl ht)).trans hi).trans hij
      obtain ⟨h1, h2⟩ := hT.mp ht
      exact ⟨⟨h1, htj⟩, fun a ha ↦ ZFSet.mem_sdiff.mpr ⟨htj ha, (ZFSet.mem_sdiff.mp (h2 ha)).2⟩⟩
  · rintro ⟨hc, hi⟩
    obtain ⟨t, ht, hf⟩ := hc.fits
    refine ⟨⟨h.sub hp, fun z hz ↦ ?_, hc.isFunction, hκκ ▸ (hi.trans hij).trans hjκ,
      (h.countable_iff hdom).mpr ((h'.countable_iff hdom).mp hc.countable), t, hT.mpr ?_,
        hfit.mpr hf⟩, hi⟩
    · obtain ⟨l, x, rfl⟩ := hc.isFunction.1 z hz
      exact ((ha l (hi (GuideData.dom_of_mem hz))).ent x (of_pair_mem (trans hp hz)).2).mpr
        (hc.subset hz)
    · obtain ⟨h1, h2⟩ := hT'.mp ht
      exact ⟨h1.1, fun a ha ↦ ZFSet.mem_sdiff.mpr
        ⟨hjκ (h1.2 ha), (ZFSet.mem_sdiff.mp (h2 ha)).2⟩⟩

private theorem le_iff (hiM : i ⊆ j) (hj : j ∈ M.carrier) (hNM : M.carrier ⊆ N.carrier)
    (ha : ∀ l ∈ i, AgreeAt M D D' l) (hp : p ∈ M.carrier) (hq : q ∈ M.carrier)
    (hpc : p ∈ D.conds i) (hqc : q ∈ D.conds i) : D.Le q p ↔ D'.Le q p := by
  have key {l x' x : ZFSet.{u}} (hx : ZFSet.pair l x ∈ p) (hx' : ZFSet.pair l x' ∈ q) :
      D.Rel l (restrict q l) x' x ↔ D'.Rel l (restrict q l) x' x := by
    have hl := (D.mem_conds.mp hpc).2 (GuideData.dom_of_mem hx)
    have hlM : l ∈ M.carrier := trans hj (hiM hl)
    exact (ha l hl).rel _ (restrict_mem hq hlM)
      (GuideData.restrict_mem_conds (D.mem_conds.mp hqc).1 (hNM hlM)) x'
        (of_pair_mem (trans hq hx')).2 x (of_pair_mem (trans hp hx)).2
  constructor
  · intro h l x hx
    obtain ⟨x', hx', hr⟩ := h l x hx
    exact ⟨x', hx', (key hx hx').mp hr⟩
  · intro h l x hx
    obtain ⟨x', hx', hr⟩ := h l x hx
    exact ⟨x', hx', (key hx hx').mpr hr⟩

/-- Thin conditions and countable names belong to the ground model, so they show that every stage
above the base has a core in the ground model. -/
theorem Follows.hasCore (hc : Catalogue M κ hκ Z B e) (h : IsPatternModel M N κ hκ H)
    (hκo : ZFSet.IsOrdinal κ) (hb : b ∈ insert κ κ) (hF : Follows D (genericFrame h hκo hb Z) R)
    (hD : D.IsIteration) (hi : D.Cut i) (hbi : D.b ⊆ i) {Q : ForcingPoset N.carrier}
    (hQ : D.IsStage i Q) : HasCore M.carrier Q := by
  obtain ⟨h1, h2⟩ := hc.thin h hκo hb hF hD hi
  constructor
  · intro p hp
    rw [hQ.P_eq] at hp
    obtain ⟨r, hr, h3, h4, -⟩ := hD.exists_thin hF hi hp
    have hr' := (D.mem_thin.mp hr).1
    exact ⟨r, hQ.P_eq ▸ hr', trans hc.hull.mem (h1 hr), (hQ.le_iff _ _).mpr ⟨hr', hp, h3⟩,
      (hQ.le_iff _ _).mpr ⟨hp, hr', h4⟩⟩
  · intro a ha
    obtain ⟨a', ha', h3⟩ := hF.exists_thinName hD hi hbi hQ ha
    exact ⟨a', trans hc.hull.mem (h2 ha'), h3⟩

private theorem core_eq (hNM : M.carrier ⊆ N.carrier) (hj : j ∈ M.carrier) (hij : i ⊆ j)
    (hc : ∀ p ∈ M.carrier, p ∈ D.conds i ↔ p ∈ D'.conds i) (ha : ∀ l ∈ i, AgreeAt M D D' l)
    {Q : ForcingPoset N.carrier} {Q' : ForcingPoset N'.carrier} (hQ : D.IsStage i Q)
    (hQ' : D'.IsStage i Q') : corePart M.carrier Q = corePart M.carrier Q' ∧
      coreLe M.carrier Q = coreLe M.carrier Q' := by
  constructor
  · ext p
    rw [mem_corePart, mem_corePart, hQ.P_eq, hQ'.P_eq]
    exact and_congr_left fun hp ↦ hc p hp
  · refine ext_pairs (fun _ ↦ exists_pair_of_mem_coreLe) (fun _ ↦ exists_pair_of_mem_coreLe)
      fun q p ↦ ?_
    rw [mem_coreLe, mem_coreLe]
    refine and_congr_left fun ⟨hq, hp⟩ ↦ ?_
    rw [hQ.le_iff, hQ'.le_iff, ← hc q hq, ← hc p hp]
    exact and_congr_right fun hqc ↦ and_congr_right fun hpc ↦ le_iff hij hj hNM ha hp hq hpc hqc

end Agree

/-- The good names in the two models are the same. -/
private theorem isGood_iff (hN : M.carrier ⊆ N.carrier) (hN' : M.carrier ⊆ N'.carrier)
    {Q : ForcingPoset N.carrier} {Q' : ForcingPoset N'.carrier} (hQ : SameCore M.carrier Q Q')
    (hK : ∀ z ∈ K, z ∈ M.carrier) (hKN : K ∈ N.carrier) (hKN' : K ∈ N'.carrier)
    (hT : Task l (ZFSet.pair Q.P Q.le) K ↔ Task' l (ZFSet.pair Q'.P Q'.le) K) :
    IsGood N Task l (ZFSet.pair Q.P Q.le) K ↔ IsGood N' Task' l (ZFSet.pair Q'.P Q'.le) K := by
  have hP {p : ZFSet.{u}} (hp : p ∈ M.carrier) : p ∈ Q.P ↔ p ∈ Q'.P := by
    have h := hQ.part
    have h1 := mem_corePart (M := M.carrier) (Q := Q) (p := p)
    rw [h, mem_corePart, and_iff_left hp, and_iff_left hp] at h1
    exact h1.symm
  constructor
  · rintro ⟨-, P, -, le, -, hX, h1, h2, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hX
    exact ⟨hKN', _, Q'.P_mem, _, Q'.le_mem, rfl, isNice_of hK hN' (fun p hp ↦ (hP hp).mp) h1,
      (hQ.ultraName_iff hN hN' hK).mp h2, hT.mp h3⟩
  · rintro ⟨-, P, -, le, -, hX, h1, h2, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hX
    exact ⟨hKN, _, Q.P_mem, _, Q.le_mem, rfl, isNice_of hK hN (fun p hp ↦ (hP hp).mpr) h1,
      (hQ.ultraName_iff hN hN' hK).mpr h2, hT.mpr h3⟩

section Main

variable {D : GuideData N.carrier} {D' : GuideData N'.carrier}

theorem cutFilter_cutFilter (hlj : l ⊆ j) : cutFilter (cutFilter H j) l = cutFilter H l := by
  ext t
  exact ⟨fun h ↦ ⟨h.1.1, h.2⟩, fun h ↦ ⟨⟨h.1, h.2.trans hlj⟩, h.2⟩⟩

/-- One step of the comparison. -/
private theorem agreeAt_step (hc : Catalogue M κ hκ Z B e) (h : IsPatternModel M N κ hκ H)
    (h' : IsPatternModel M N' j hj (cutFilter H j)) (hκo : ZFSet.IsOrdinal κ)
    (hjo : ZFSet.IsOrdinal j) (hjκ : j ⊆ κ) (hb : b ∈ insert κ κ) (hb' : b ∈ insert j j)
    (hF : Follows D (genericFrame h hκo hb Z) (Recipe N H B e Task))
    (hF' : Follows D' (genericFrame h' hjo hb' Z) (Recipe N' (cutFilter H j) B e Task'))
    (hD : D.IsIteration) (hD' : D'.IsIteration) (hT : TasksAgree M N N' j Task Task')
    (hl : l ∈ j) (ha : ∀ k ∈ l, AgreeAt M D D' k) : AgreeAt M D D' l := by
  have hlj := hjo.isTransitive _ hl
  have hlM : l ∈ M.carrier := trans hj hl
  have hlD : l ∈ D.κ := hF.length ▸ hjκ hl
  have hlD' : l ∈ D'.κ := hF'.length ▸ hl
  have hcut := D.cut_top.of_mem hlD
  have hcut' := D'.cut_top.of_mem hlD'
  have hconds := fun p hp ↦ conds_iff (p := p) h h' hκo hjo hjκ hb hb' hF hF' hlj ha hp
  obtain ⟨Q, hQ, -⟩ := (hD.good hcut).exists_stage hcut
  obtain ⟨Q', hQ', -⟩ := (hD'.good hcut').exists_stage hcut'
  have hbb : D.b = b := hF.base
  have hbb' : D'.b = b := hF'.base
  have hP {p : ZFSet.{u}} (hp : p ∈ M.carrier) : p ∈ Q.P ↔ p ∈ Q'.P := by
    rw [hQ.P_eq, hQ'.P_eq]
    exact hconds p hp
  by_cases hlb : l ∈ b
  · obtain ⟨h1, h2⟩ := hF.low l hlD (hbb ▸ hlb) Q hQ
    obtain ⟨h1', h2'⟩ := hF'.low l hlD' (hbb' ▸ hlb) Q' hQ'
    exact ⟨fun x _ ↦ (h1 x).trans (h1' x).symm, fun p hp _ x' _ x _ ↦
      (h2 p x' x).trans ((and_congr_left fun _ ↦ hP hp).trans (h2' p x' x).symm)⟩
  · have hlb1 : l ∉ D.b := hbb ▸ hlb
    have hlb2 : l ∉ D'.b := hbb' ▸ hlb
    obtain ⟨hp1, hp2⟩ := core_eq h.sub hj hlj hconds ha hQ hQ'
    have hcore : SameCore M.carrier Q Q' :=
      ⟨hF.hasCore hc h hκo hb hD hcut (GuideData.base_subset hcut.ord hlb1) hQ,
        hF'.hasCore (hc.cut hj hjκ) h' hjo hb' hD' hcut'
          (GuideData.base_subset hcut'.ord hlb2) hQ', hp1, hp2⟩
    -- the recipes agree
    have hval {ξ x : ZFSet.{u}} (hx : ZFSet.pair ξ x ∈ e) :
        IsGood N Task l (ZFSet.pair Q.P Q.le) (ev (cutFilter H l) B x) ↔
          IsGood N' Task' l (ZFSet.pair Q'.P Q'.le) (ev (cutFilter H l) B x) := by
      have hxM : x ∈ M.carrier := (of_pair_mem (trans hc.mem hx)).2
      have hK (z : ZFSet.{u}) (hz : z ∈ ev (cutFilter H l) B x) : z ∈ M.carrier :=
        trans hc.hull.mem (ev_subset hz)
      have hKN' : ev (cutFilter H l) B x ∈ N'.carrier := by
        have := h'.ev_mem (h'.sub hlM) (h'.sub hc.hull.mem) (h'.sub hxM)
        rwa [cutFilter_cutFilter hlj] at this
      exact isGood_iff h.sub h'.sub hcore hK
        (h.ev_mem (h.sub hlM) (h.sub hc.hull.mem) (h.sub hxM)) hKN' (hT l hl Q Q' hcore _ hKN' hK)
    have hrec {K : ZFSet.{u}} : Recipe N H B e Task l (ZFSet.pair Q.P Q.le) K ↔
        Recipe N' (cutFilter H j) B e Task' l (ZFSet.pair Q'.P Q'.le) K := by
      unfold Recipe
      rw [cutFilter_cutFilter hlj]
      constructor
      · rintro ⟨h1, ξ, x, hx, rfl, h2⟩
        exact ⟨(hval hx).mp h1, ξ, x, hx, rfl, fun η hη y hy h3 ↦
          h2 η hη y hy ((hval hy).mpr h3)⟩
      · rintro ⟨h1, ξ, x, hx, rfl, h2⟩
        exact ⟨(hval hx).mpr h1, ξ, x, hx, rfl, fun η hη y hy h3 ↦
          h2 η hη y hy ((hval hy).mp h3)⟩
    have hname {K : ZFSet.{u}} : IsTreeName (Recipe N H B e Task) l Q K ↔
        IsTreeName (Recipe N' (cutFilter H j) B e Task') l Q' K := by
      constructor
      · intro h1
        have h2 := hrec.mp h1.suitable
        obtain ⟨h3, P, -, le, -, hX, h4, h5, -⟩ := h2.1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hX
        exact ⟨(EightModels.ultraName_iff h3).mp h5, h4, h2⟩
      · intro h1
        have h2 := hrec.mpr h1.suitable
        obtain ⟨h3, P, -, le, -, hX, h4, h5, -⟩ := h2.1
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hX
        exact ⟨(EightModels.ultraName_iff h3).mp h5, h4, h2⟩
    rcases hF.high l hlD hlb1 Q hQ with ⟨K, hK, h1, h2⟩ | ⟨hno, h1, h2⟩ <;>
      rcases hF'.high l hlD' hlb2 Q' hQ' with ⟨K', hK', h1', h2'⟩ | ⟨hno', h1', h2'⟩
    · obtain rfl := hK.suitable.unique hc (hname.mpr hK').suitable
      have hKM : ∀ z ∈ K, z ∈ M.carrier := by
        obtain ⟨-, ξ, x, -, rfl, -⟩ := hK.suitable
        exact fun z hz ↦ trans hc.hull.mem (ev_subset hz)
      refine ⟨fun x hx ↦ (h1 x).trans ((hcore.entry_iff h.sub h'.sub hKM hx).trans (h1' x).symm),
        fun p hp hpc x' hx' x hx ↦ (h2 p x' x).trans ((hcore.entryLe_iff h.sub h'.sub hKM
          (mem_corePart.mpr ⟨hQ.P_eq ▸ hpc, hp⟩) hx' hx).trans (h2' p x' x).symm)⟩
    · exact (hno' K (hname.mp hK)).elim
    · exact (hno K' (hname.mpr hK')).elim
    · exact ⟨fun x _ ↦ (h1 x).trans (h1' x).symm, fun p hp _ x' _ x _ ↦
        (h2 p x' x).trans ((and_congr_left fun _ ↦ hP hp).trans (h2' p x' x).symm)⟩

/-- **The iterations in the two models have the same core.** The posets of the conditions below a
cut `i ≤ j` above the base, in the iteration of length `κ` in `N` and in the iteration of length `j`
in the intermediate model `N'`, have the same conditions in `M`, with the same order. These
conditions are dense in both posets. -/
theorem sameCore (hc : Catalogue M κ hκ Z B e) (h : IsPatternModel M N κ hκ H)
    (h' : IsPatternModel M N' j hj (cutFilter H j)) (hκo : ZFSet.IsOrdinal κ)
    (hjo : ZFSet.IsOrdinal j) (hjκ : j ⊆ κ) (hb : b ∈ insert κ κ) (hb' : b ∈ insert j j)
    (hF : Follows D (genericFrame h hκo hb Z) (Recipe N H B e Task))
    (hF' : Follows D' (genericFrame h' hjo hb' Z) (Recipe N' (cutFilter H j) B e Task'))
    (hD : D.IsIteration) (hD' : D'.IsIteration) (hT : TasksAgree M N N' j Task Task')
    (hi : i ∈ insert j j) (hbi : b ⊆ i) {Q : ForcingPoset N.carrier} {Q' : ForcingPoset N'.carrier}
    (hQ : D.IsStage i Q) (hQ' : D'.IsStage i Q') : SameCore M.carrier Q Q' := by
  have hall : ∀ l, l ∈ j → AgreeAt M D D' l := by
    intro l
    induction l using ZFSet.inductionOn with
    | h l ih =>
      exact fun hl ↦ agreeAt_step hc h h' hκo hjo hjκ hb hb' hF hF' hD hD' hT hl
        fun k hk ↦ ih k hk (hjo.isTransitive _ hl hk)
  have hij : i ⊆ j := (ZFSet.mem_insert_iff.mp hi).elim (fun h ↦ h ▸ fun _ h ↦ h)
    (hjo.isTransitive _ ·)
  have hio : ZFSet.IsOrdinal i := (ZFSet.mem_insert_iff.mp hi).elim (· ▸ hjo) hjo.mem
  have hiM : i ∈ M.carrier := (ZFSet.mem_insert_iff.mp hi).elim (· ▸ hj) (trans hj)
  have ha := fun l hl ↦ hall l (hij hl)
  obtain ⟨h1, h2⟩ := core_eq h.sub hj hij
    (fun p hp ↦ conds_iff h h' hκo hjo hjκ hb hb' hF hF' hij ha hp) ha hQ hQ'
  have hbb : D.b = b := hF.base
  have hbb' : D'.b = b := hF'.base
  have hκκ : D.κ = κ := hF.length
  have hκκ' : D'.κ = j := hF'.length
  exact ⟨hF.hasCore hc h hκo hb hD ⟨h.sub hiM, hio, hκκ ▸ hij.trans hjκ⟩ (hbb ▸ hbi) hQ,
    hF'.hasCore (hc.cut hj hjκ) h' hjo hb' hD' ⟨h'.sub hiM, hio, hκκ' ▸ hij⟩ (hbb' ▸ hbi) hQ',
      h1, h2⟩

/-- **Ultrafilters may be constructed in the intermediate model.** If the intermediate model `N'`
contains a name for an ultrafilter over the iteration of length `j` in `N'` which does the task of
the stage `j` and consists of names and conditions in `B`, then the iterand at the stage `j`
of the iteration in `N` is a poset of trees guided by an ultrafilter which does the task. -/
theorem exists_tree_stage (hc : Catalogue M κ hκ Z B e) (h : IsPatternModel M N κ hκ H)
    (h' : IsPatternModel M N' j hj (cutFilter H j)) (hκo : ZFSet.IsOrdinal κ)
    (hjo : ZFSet.IsOrdinal j) (hjκ : j ∈ κ) (hb : b ∈ insert κ κ) (hb' : b ∈ insert j j)
    (hF : Follows D (genericFrame h hκo hb Z) (Recipe N H B e Task))
    (hF' : Follows D' (genericFrame h' hjo hb' Z) (Recipe N' (cutFilter H j) B e Task'))
    (hD : D.IsIteration) (hD' : D'.IsIteration)
    (hT : TasksAgree M N N' (insert j j) Task Task') {Q : ForcingPoset N.carrier}
    {Q' : ForcingPoset N'.carrier} (hQ : D.IsStage j Q) (hQ' : D'.IsStage j Q')
    (hK : ∃ K ∈ N'.carrier, K ⊆ B ∧ Frame.IsNice N'.carrier Q'.P K ∧
      NamesUltrafilter Q' K ∧ Task' j (ZFSet.pair Q'.P Q'.le) K) :
    ∃ K, IsTreeName (Recipe N H B e Task) j Q K ∧ Task j (ZFSet.pair Q.P Q.le) K ∧
      (∀ x, D.Ent j x ↔ Entry N.carrier Q.P Q.le K x) ∧
        ∀ p x' x, D.Rel j p x' x ↔ EntryLe N.carrier Q.P Q.le K p x' x := by
  have hjκ' := hκo.isTransitive _ hjκ
  have hbj : b ⊆ j := (ZFSet.mem_insert_iff.mp hb').elim (fun h ↦ h ▸ fun _ h ↦ h)
    (hjo.isTransitive _ ·)
  have hjb : j ∉ b := fun h1 ↦ ZFSet.mem_irrefl _ (hbj h1)
  have hcore := sameCore hc h h' hκo hjo hjκ' hb hb' hF hF' hD hD'
    (fun i hi ↦ hT i (ZFSet.mem_insert_of_mem _ hi)) (ZFSet.mem_insert _ _) hbj hQ hQ'
  obtain ⟨K, hK, hKB, hnice, hKu, hKt⟩ := hK
  have hKM (z : ZFSet.{u}) (hz : z ∈ K) : z ∈ M.carrier := trans hc.hull.mem (hKB hz)
  have hKN : K ∈ N.carrier := by
    obtain ⟨N₁, hN₁, hsub⟩ := h.exists_cut hj hjκ'
    exact hsub (hN₁.eq ▸ h'.eq ▸ hK)
  have hgood : IsGood N Task j (ZFSet.pair Q.P Q.le) K :=
    (isGood_iff h.sub h'.sub hcore hKM hKN hK
      (hT j (ZFSet.mem_insert _ _) Q Q' hcore K hK hKM)).mpr
        ⟨hK, _, Q'.P_mem, _, Q'.le_mem, rfl, hnice, (EightModels.ultraName_iff hK).mpr hKu, hKt⟩
  obtain ⟨-, P, -, le, -, hX, h3, h4, h5⟩ := hgood
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hX
  have hbb : D.b = b := hF.base
  have hκκ : D.κ = κ := hF.length
  exact exists_tree_of_mem hc hF hj hjκ' (hκκ ▸ hjκ) (hbb ▸ hjb) hQ h' hK hKB h3
    ((EightModels.ultraName_iff hKN).mp h4) h5

/-- **The stages of the iteration are built in the intermediate models.** Let `D` be the iteration
with the first suitable ultrafilters in `N`, let `b ≤ j < κ`, and let `N'` be the intermediate model
at `j`. In `N'` there is an iteration `D'` of length `j` with the following property. If `N'`
contains a name for an ultrafilter over `D'` which does the task of the stage `j` and consists of
names and conditions in `B`, then the iterand of `D` at the stage `j` is a poset of trees
guided by an ultrafilter which does the task. -/
theorem exists_intermediate_iteration (hc : Catalogue M κ hκ Z B e)
    (h : IsPatternModel M N κ hκ H) (h' : IsPatternModel M N' j hj (cutFilter H j))
    (hκo : ZFSet.IsOrdinal κ) (hjκ : j ∈ κ) (hb : b ∈ insert κ κ) (hb' : b ∈ insert j j)
    (hb1 : b ⊆ {∅}) (hZ : HasCCC M.carrier Z)
    (hF : Follows D (genericFrame h hκo hb Z) (Recipe N H B e Task)) (hD : D.IsIteration)
    (hTd : Definable3 N'.carrier Task') (hT : TasksAgree M N N' (insert j j) Task Task') :
    ∃ D' : GuideData N'.carrier, Follows D' (genericFrame h' (hκo.mem hjκ) hb' Z)
        (Recipe N' (cutFilter H j) B e Task') ∧ D'.IsIteration ∧
      ∀ (Q : ForcingPoset N.carrier) (Q' : ForcingPoset N'.carrier), D.IsStage j Q →
        D'.IsStage j Q' → (∃ K ∈ N'.carrier, K ⊆ B ∧ Frame.IsNice N'.carrier Q'.P K ∧
          NamesUltrafilter Q' K ∧ Task' j (ZFSet.pair Q'.P Q'.le) K) →
        ∃ K, IsTreeName (Recipe N H B e Task) j Q K ∧ Task j (ZFSet.pair Q.P Q.le) K ∧
          (∀ x, D.Ent j x ↔ Entry N.carrier Q.P Q.le K x) ∧
            ∀ p x' x, D.Rel j p x' x ↔ EntryLe N.carrier Q.P Q.le K p x' x := by
  have hjo := hκo.mem hjκ
  obtain ⟨D', hF', hD'⟩ := exists_recipe_iteration h' (hc.cut hj (hκo.isTransitive _ hjκ)) hjo hb'
    hb1 hZ hTd
  exact ⟨D', hF', hD', fun Q Q' hQ hQ' hK ↦
    exists_tree_stage hc h h' hκo hjo hjκ hb hb' hF hF' hD hD' hT hQ hQ' hK⟩

end Main

/-! ### Tasks on the ground part of a poset -/

/-- The task given by the relation `T` between a stage, the part of the poset in `B`, and a name. -/
@[expose] def groundTask (B : ZFSet.{u}) (T : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (i X K : ZFSet.{u}) : Prop :=
  ∃ P le, X = ZFSet.pair P le ∧ T i (ZFSet.pair (P ∩ B) (le ∩ ZFSet.prod B B)) K

theorem groundTask_pair {T : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} {P le : ZFSet.{u}} :
    groundTask B T i (ZFSet.pair P le) K ↔
      T i (ZFSet.pair (P ∩ B) (le ∩ ZFSet.prod B B)) K := by
  refine ⟨?_, fun h ↦ ⟨P, le, rfl, h⟩⟩
  rintro ⟨P', le', h, h'⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
  exact h'

/-- A definable relation gives a definable task. -/
theorem definable_groundTask {T : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hB : B ∈ N.carrier)
    (hT : Definable3 N.carrier T) : Definable3 N.carrier (groundTask B T) := by
  have hBB := prod_mem hB hB
  have h : Definable3 N.carrier fun i X K ↦ ∃ P ∈ N.carrier, ∃ le ∈ N.carrier,
      X = ZFSet.pair P le ∧ ∃ P' ∈ N.carrier, ∃ le' ∈ N.carrier, ∃ Y ∈ N.carrier,
        Y = ZFSet.pair P' le' ∧ (∀ z ∈ N.carrier, z ∈ P' ↔ z ∈ P ∧ z ∈ B) ∧
          (∀ z ∈ N.carrier, z ∈ le' ↔ z ∈ le ∧ z ∈ ZFSet.prod B B) ∧ T i Y K := by
    zfdef [hT]
  refine h.of_iff fun ρ hρ ↦ ?_
  have hcap {x x' y : ZFSet.{u}} (hx : x ∈ N.carrier) (hx' : x' ∈ N.carrier) :
      (∀ z ∈ N.carrier, z ∈ x' ↔ z ∈ x ∧ z ∈ y) ↔ x' = x ∩ y := by
    constructor
    · intro h
      ext z
      rw [ZFSet.mem_inter]
      exact ⟨fun hz ↦ (h z (trans hx' hz)).mp hz, fun hz ↦ (h z (trans hx hz.1)).mpr hz⟩
    · rintro rfl z -
      exact ZFSet.mem_inter
  constructor
  · rintro ⟨P, hP, le, hle, hX, P', hP', le', hle', Y, -, rfl, h1, h2, h3⟩
    rw [(hcap hP hP').mp h1, (hcap hle hle').mp h2] at h3
    exact ⟨P, le, hX, h3⟩
  · rintro ⟨P, le, hX, h3⟩
    obtain ⟨hP, hle⟩ := of_pair_mem (hX ▸ hρ 1)
    have hP' : P ∩ B ∈ N.carrier := inter_mem hP hB
    have hle' : le ∩ ZFSet.prod B B ∈ N.carrier := inter_mem hle hBB
    exact ⟨P, hP, le, hle, hX, _, hP', _, hle', _, pair_mem hP' hle', rfl, (hcap hP hP').mpr rfl,
      (hcap hle hle').mpr rfl, h3⟩

/-- **Tasks on the ground part agree in both models** if the two relations agree for the names in
the smaller model. -/
theorem tasksAgree_groundTask {T T' : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}
    (hB : B ∈ M.carrier) (hBN : B ∈ N'.carrier)
    (hT : ∀ i ∈ j, ∀ Y ∈ N'.carrier, ∀ K ∈ N'.carrier, T i Y K ↔ T' i Y K) :
    TasksAgree M N N' j (groundTask B T) (groundTask B T') := by
  intro i hi Q Q' hQ K hK _
  have hP : Q.P ∩ B = Q'.P ∩ B := by
    ext p
    rw [ZFSet.mem_inter, ZFSet.mem_inter]
    refine and_congr_left fun hp ↦ ?_
    have hpM : p ∈ M.carrier := trans hB hp
    have h1 := mem_corePart (M := M.carrier) (Q := Q) (p := p)
    rw [hQ.part, mem_corePart, and_iff_left hpM, and_iff_left hpM] at h1
    exact h1.symm
  have hle : Q.le ∩ ZFSet.prod B B = Q'.le ∩ ZFSet.prod B B := by
    ext z
    rw [ZFSet.mem_inter, ZFSet.mem_inter]
    refine and_congr_left fun hz ↦ ?_
    obtain ⟨q, hq, p, hp, rfl⟩ := ZFSet.mem_prod.mp hz
    have hqp : q ∈ M.carrier ∧ p ∈ M.carrier := ⟨trans hB hq, trans hB hp⟩
    have h1 := mem_coreLe (M := M.carrier) (Q := Q) (q := q) (p := p)
    rw [hQ.le, mem_coreLe, and_iff_left hqp, and_iff_left hqp] at h1
    exact h1.symm
  rw [groundTask_pair, groundTask_pair, hP, hle]
  exact hT i hi _ (pair_mem (inter_mem Q'.P_mem hBN) (inter_mem Q'.le_mem (prod_mem hBN hBN))) K hK

end TopologyByExample.Forcing.EightModels

end
