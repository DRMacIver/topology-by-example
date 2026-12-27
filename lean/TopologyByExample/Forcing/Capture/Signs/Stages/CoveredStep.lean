/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.AllStages
public import TopologyByExample.Forcing.Capture.Signs.Stages.LimitPasses
public import TopologyByExample.Forcing.Model.Elements

/-!
# The signs of a good model at a covered stage

Suppose that the order at a stage of a good model is covered by the guides with indices in
the model. If the signs at the height of the model pass at this stage then they pass at the
next one. A condition forcing failure of a row can be strengthened so that its last guide
has an index in the model. The pattern of the model, changed at this one coordinate to
follow the guide, still meets every dense set of the model, and the estimate for a single
step along the new pattern moves the failure to the preceding stage.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel Elementary CaptureEvents CapturePatterns CaptureFrame CaptureSmall
open CaptureSmall.Program CaptureSmall.Walsh ForcingPoset CaptureIteration CaptureIteration.Plan
open GuidedIter CaptureStart Filter CaptureSmall.Language CaptureLocate Capture.Trace

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {i j f e T θ U : ZFSet.{u}}
  {c : ColumnSetup M}
  {hj : j ∈ aleph2In M.carrier} {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
  {s : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input c.X f}
  {L : LabelBook c e s.iter T} {a : GoodModel M (trans aleph2In_mem hj) hg θ}

/-- The signs pass at the stage after `i` if they pass at `i` and the order at `i` is
covered by the guides with indices in the good model. -/
theorem BookModel.covered (b : BookModel hj s L a)
    (hU : ExamTable s.iter.augmentedFamily c.X c.S L.Y U) (hUK : U ∈ a.K)
    (hi : i ∈ j) (hi' : i ∈ a.K₀)
    (J : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f (insert i i))
    (hpass : PassesAt c e a J.prev) {W R Z : J.prev.poset.Name} {X : ZFSet.{u}}
    (htab : apply T i = ZFSet.pair W.code (ZFSet.pair R.code (ZFSet.pair Z.code X)))
    {y : Set ZFSet.{u}} (hy : IsGeneric J.poset y)
    {Q : ForcingPoset ((M.extend _ hg).extend _ (J.prev_generic hy)).carrier}
    (hQ : GuideCover Q (aleph1In M.carrier) (W.eval (J.prev_generic hy)))
    (hcov : ∀ p ∈ Q.P, ∃ k ∈ a.K₀, k ∈ aleph1In M.carrier ∧
      p ∈ apply (W.eval (J.prev_generic hy)) k) :
    c.Passing ((M.extend _ hg).extend _ hy) (genericSubmodel J.poset a.K y) e (insert i i)
      a.height := by
  have hjo := isOrdinal_aleph2In.mem hj
  have hjM : j ∈ M.carrier := trans aleph2In_mem hj
  have hsub : i ⊆ j := hjo.isTransitive _ hi
  have hin : insert i i ⊆ j := fun _ h ↦ (ZFSet.mem_insert_iff.mp h).elim (· ▸ hi) (hsub ·)
  have hii : insert i i ∈ a.K₀ := a.hK₀.toElemModel.insert hi' hi'
  have hK := a.hK.toElemModel
  have hv : FixedCounts M.carrier (M.extend _ hg).carrier :=
    ⟨subset_genericExtension _ hg.one_mem, CapturePatterns.noNew hjM true _ hg⟩
  have hy' := J.prev_generic hy
  have hQ' : GuideCover Q (widePlan hg hjo).indices (W.eval hy') := by
    change GuideCover Q (aleph1In (M.extend _ hg).carrier) _
    rwa [hv.aleph1]
  obtain ⟨B'⟩ : Nonempty (PLift (GuideLink J W X)) := by
    obtain ⟨W', R', Z', X', htab', -, B', -⟩ := L.names i hi J hin
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp (htab.symm.trans htab')
    obtain ⟨-, h₃⟩ := ZFSet.pair_inj.mp h₂
    obtain ⟨-, rfl⟩ := ZFSet.pair_inj.mp h₃
    have : W = W' := Name.ext h₁
    exact ⟨⟨this ▸ B'⟩⟩
  replace B' := B'.down
  have hm : (widePlan hg hjo).Master θ a.K a.t := a.master hjo
  refine b.passing_of_rows hU hUK hii hin J hy fun {A F} h₀ r d R hR₁ hR₂ hbound {t} ht ↦ ?_
  obtain ⟨s₀, hs₀, hts⟩ := Pattern.extend hm.pattern
  have hstored := L.steps.base.stored (hv.ch c.initial.ch)
  let m := language (L.steps.base.frame L.steps.sections)
  let := numerical (L.steps.base.frame L.steps.sections) hstored
  let D (l : ZFSet.{u}) : Prop := l = i ∨ l = insert i i
  have hDi : D i := .inl rfl
  have hDii : D (insert i i) := .inr rfl
  have hle : ∀ l, D l → l ⊆ insert i i := by
    rintro l (rfl | rfl)
    · exact subset_insert_self _
    exact fun _ h ↦ h
  have hDK : ∀ l, D l → l ∈ a.K₀ := by
    rintro l (rfl | rfl)
    exacts [hi', hii]
  have hge : ∀ l, D l → i ⊆ l := by
    rintro l (rfl | rfl)
    · exact fun _ h ↦ h
    exact subset_insert_self _
  have hsucc : ∀ l, D (insert l l) → i ⊆ l → l = i := fun l hl h ↦
    (ZFSet.mem_insert_iff.mp (hle _ hl (ZFSet.mem_insert l l))).resolve_right
      fun hli ↦ ZFSet.mem_irrefl l (h hli)
  let B : (R.data L.steps.base.mem_S ht).Projected L.plan D d d :=
    R.projections L.steps.base L.steps.sections hstored ht (fun _ _ ↦ ZFSet.empty_subset _)
      hle fun z n ↦ (hbound z t).1 n
  have hZ : apply c.signs a.height ∈ (M.extend _ hg).carrier :=
    hv.sub (apply_mem c.origin.mem (trans aleph1In_mem a.height_mem))
  have hsound := L.plan.sound.cut hin
  have hs₀' := hs₀.tail (empty_mem _) J.mem (ZFSet.empty_subset _)
  refine ⟨s₀, hs₀', hsound, ?_⟩
  by_contra hn
  obtain ⟨q, hq, k, z, hz, hh⟩ := RowData.negative (m := m) (B.reading J hDii hin).toBasisAt hstored
    hZ _ hn
  obtain ⟨p, hp, w, hw, rfl⟩ := ZFSet.mem_prod.mp ((hs₀'.point hsound ⟨y, hy⟩).property.subset hz)
  obtain ⟨hpy, hws⟩ := Product.mem_joint.mp hz
  have hpv := J.mem_iff.mp hp
  let g := B'.lastMap hy' hQ'
  obtain ⟨n, hnK, hn₁, hpn⟩ := hcov _ (g.mem hpv)
  have hn₂ : n ∈ (widePlan hg hjo).indices := by
    change n ∈ aleph1In (M.extend _ hg).carrier
    rwa [hv.aleph1]
  obtain ⟨ξ, hξ, he⟩ := B'.table.tag hy' hn₂ hpn
  have hent := mem_entries.mpr ⟨hn₂, hξ⟩
  obtain ⟨p₀, hp₀, hle₀⟩ := g.push_refines
    ((J.mem_quotient J.prev hy').mpr ⟨hpv, J.cut_mem_project J.prev (subset_insert_self _) hy hpy⟩)
    hent
    he.subset
  have hp₀' := J.prev.mem_iff.mp (hy'.subset hp₀)
  have hm' := hm.change (a.ground_sub hi') hi (a.ground_sub hnK) hn₂
  obtain ⟨hwP, hwd⟩ := mem_onSet.mp hw
  have hagree : Agree (overlay a.t {ZFSet.pair i n}) w := by
    intro l x x' h₁ h₂
    rcases pair_mem_overlay.mp h₁ with h₁ | ⟨h₁, -⟩
    · obtain ⟨rfl, -⟩ := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h₁)
      exact ((ZFSet.mem_sdiff.mp (hwd (mem_dom.mpr ⟨_, h₂⟩))).2 (ZFSet.mem_insert _ _)).elim
    exact hs₀.fn.2 _ _ _ (hts h₁) (hws.2 h₂)
  obtain ⟨s₁, hs₁, hsub₁⟩ := Pattern.extend
    ((widePlan hg hjo).sys.union hm'.pattern hwP hagree)
  have hts₁ : overlay a.t {ZFSet.pair i n} ⊆ s₁ := fun _ h ↦ hsub₁ (ZFSet.mem_union.mpr (.inl h))
  have hws₁ : w ⊆ s₁ := fun _ h ↦ hsub₁ (ZFSet.mem_union.mpr (.inr h))
  have hns₁ : ZFSet.pair i n ∈ s₁ := hts₁ (sub_overlay _ _ (ZFSet.mem_singleton.mpr rfl))
  let P := L.plan.scope hs₁ (D := D) (fun _ _ ↦ ZFSet.empty_subset _)
    fun i' l h₁ h₂ h₃ ↦ .inl (hsucc l h₂ fun _ h ↦ h₃ (hge _ h₁ h))
  have hstep : B.StepEstimate P (apply c.signs a.height) :=
    b.stepEstimate hm' hts₁ R hR₁ hR₂ ht B P hDK hle fun {l} J' h₁ h₂ ↦ by
      obtain rfl := hsucc l h₂ (hge _ h₁)
      exact hpass
  have hcover : (R.data L.steps.base.mem_S ht).Covered s.iter s₁ D := by
    rintro i' l J' h₁ (rfl | rfl) hil - hlim
    · exact (ZFSet.mem_irrefl _ (hge _ h₁ hil)).elim
    exact (ZFSet.mem_irrefl _ (hlim _ (ZFSet.mem_insert _ _))).elim
  have hpass' := b.row_passes hm' hts₁ R hR₁ hR₂ hbound ht hi' (subset_insert_self i) J.prev hpass
    (hs₁.tail (empty_mem _) J.prev.mem (ZFSet.empty_subset _)) (L.plan.sound.cut hsub)
    ⟨_, hy'⟩
  obtain ⟨n', hk, hn'⟩ := frequently_atTop.mp (hpass' _ (neg_pos.mpr hq)) k
  rw [neg_neg] at hn'
  refine hn'.not_ge (B.of_condition P (m :=
    m) hstored hZ hstep hcover hDi hDii (subset_insert_self i) hin
    ⟨_, hy'⟩ (p := push i p₀ (ZFSet.pair n ξ)) hle₀.mem_left ?_
    (push_matches hp₀' hi hn₂ hξ hns₁) hw hws₁ n' (fraction q) fun x hx ↦ hh x ?_ n' hk)
  · rw [push_cut hp₀']
    exact hp₀
  exact x.property.upward hx (ZFSet.pair_mem_prod.mpr ⟨hp, hw⟩)
    (prodPoset_le_iff.mpr ⟨hle₀, .refl hw⟩)

/-- For any label book there is one set such that the signs of a good model containing it
pass at each limit stage and each covered stage of the model. -/
theorem exists_carriesSigns (hj : j ∈ aleph2In M.carrier)
    {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
    (s : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input c.X f)
    (L : LabelBook c e s.iter T) : ∃ U ∈ (M.extend _ hg).carrier, ∀ θ,
      ∀ a : GoodModel M (trans aleph2In_mem hj) hg θ,
        BookModel hj s L a → U ∈ a.K → CarriesSigns hj s L a := by
  obtain ⟨U, hU, h⟩ := exists_repair_tables (hj := hj) (s := s) L
  refine ⟨U, hU, fun θ a b hUK ↦ ?_⟩
  obtain ⟨⟨U₁, hU₁, h₁⟩, Ξ, hΞ, h₂⟩ := h θ a hUK
  exact {
    limit := fun I hi hij h0 hl he ↦ b.limit h₁ hU₁ h₂ hΞ I hi hij h0 hl he
    covered := fun hi hi' J hp _ _ _ _ ht _ hy _ hQ hc ↦
      b.covered h₁ hU₁ hi hi' J hp ht hy hQ hc }

end TopologyByExample.Forcing.CaptureWide
