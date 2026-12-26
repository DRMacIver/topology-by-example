/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.NameValues
public import TopologyByExample.Forcing.Capture.Signs.Stages.StageReady
public import TopologyByExample.Forcing.Capture.Signs.Letters.AssignedProjection
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.BookProjection
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.RowTransfer

/-!
# The estimate for a single step inside a good model

Consider a stage of the iteration that belongs to a good model, an exam coded in the
model over the stages, and a pattern which meets every dense set of the model. At the
guide given by the pattern, projection of the exam through the labels of this stage
respects every upper bound on the scores for the signs at the height of the model. The
codes are first fixed along the pattern and then pulled back to the order of the stage,
where the estimate is a property of the step.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink

/-- Equal models have the same tests. -/
private theorem tests_congr {V V' : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel V']
    (h : V = V') (X S : ZFSet.{u}) : CaptureFrame.tests V X S = CaptureFrame.tests V' X S := by
  subst h
  rfl

open TransitiveModel Elementary CaptureEvents CapturePatterns CaptureFrame CaptureSmall
open CaptureSmall.Germ ForcingPoset

variable {M : CTM.{u}} {C : Plan M.carrier true} {f j k s X Y S T A F θ K E : ZFSet.{u}}
  {I : C.Iter f (insert j j)} {W : I.prev.poset.Name} (B : GuideLink I W Y)
  {G : Set ZFSet.{u}} (hg : IsGeneric I.prev.poset G)
  {Q : ForcingPoset (M.extend _ hg).carrier} (hQ : GuideCover Q C.indices (W.eval hg))

include B hQ in
/-- The guide at each index is directed. -/
theorem coneBasis (hk : k ∈ C.indices) : Q.ConeBasis (apply (W.eval hg) k).toSet := by
  refine ⟨fun p hp ↦ hQ.subset hk hp, ?_, fun p q hp hq ↦ ⟨p ∩ q, hQ.meet hk hp hq, ?_, ?_⟩⟩
  · exact ⟨_, B.table.table.valid hk (omega_subset_aleph1In ZFSet.omega_zero) hg⟩
  · exact (hQ.order.le_iff (hQ.subset hk (hQ.meet hk hp hq)) (hQ.subset hk hp)).mpr
      fun x h ↦ (ZFSet.mem_inter.mp h).1
  exact (hQ.order.le_iff (hQ.subset hk (hQ.meet hk hp hq)) (hQ.subset hk hq)).mpr
    fun x h ↦ (ZFSet.mem_inter.mp h).2

/-- The value of a code at the assembled generic filter is the value of its pullback. -/
theorem eval_pull {z : Set ZFSet.{u}}
    (hz : IsGeneric Q z) : eval S ((B.lastMap hg hQ).dense.pull S E) z =
      eval S E ((B.lastMap hg hQ).dense.inverse z) := by
  ext x
  rw [eval, eval, ZFSet.mem_sep, ZFSet.mem_sep]
  exact and_congr_right fun hx ↦ (B.lastMap hg hQ).dense.happens_pull hz hx

/-- The codes of an exam over a successor stage give codes over the last order. -/
theorem pull_exam (h : ExamCodes I.poset X S T A F) (b : Base M.carrier X S)
    (hsec : CaptureTraces.Sections M.carrier X)
    (hsec' : CaptureTraces.Sections (M.extend _ hg).carrier X) :
    ExamCodes Q X S T ((B.lastMap hg hQ).dense.pull S A)
      ((B.lastMap hg hQ).dense.pull S F) := by
  let m := B.lastMap hg hQ
  have hM : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hS := b.mem_S
  have hA := h.labels.code.mem
  have hF := h.table.toCode.mem
  let y (z : Q.Generics) : I.poset.Generics :=
    ⟨_, I.from_quotient I.prev (sub_succ _) hg (m.dense.inverse_generic z.property)⟩
  have hE (z : Q.Generics) : (M.extend _ (y z).property).carrier =
      ((M.extend _ hg).extend _ z.property).carrier :=
    (I.from_quotient_extension I.prev (sub_succ _) hg (m.dense.inverse_generic z.property)).trans
      (m.dense.inverse_extension z.property)
  have ht (z : Q.Generics) : tests (M.extend _ (y z).property).carrier X S =
      tests ((M.extend _ hg).extend _ z.property).carrier X S := tests_congr (hE z) X S
  have eA (z : Q.Generics) := B.eval_pull (S := S) (E := A) hg hQ z.property
  have eF (z : Q.Generics) := B.eval_pull (S := S) (E := F) hg hQ z.property
  refine ⟨⟨m.dense.pull_code (hM hS) (hM hA), fun z ↦ ?_, fun z ↦ ?_⟩, fun z ↦ ?_, ?_⟩
  · rw [eA, ← ht]
    exact h.labels.array (y z)
  · rw [eA]
    exact h.labels.pool (y z)
  · rw [eA]
    exact h.inj (y z)
  refine (configuration_iff (b.lift hM) hsec').mpr ⟨m.dense.pull_code (hM hS) (hM hF),
    fun z hz ↦ ?_⟩
  have h' : eval S F (y ⟨z, hz⟩).val ∈ tests (M.extend _ (y ⟨z, hz⟩).property).carrier X S :=
    ((configuration_iff b hsec).mp h.table).2 _ (y ⟨z, hz⟩).property
  rw [ht, ← eF] at h'
  exact h'

/-- The generic submodel of the preceding stage contains the pullback of each code in
the submodel. -/
theorem pull_mem (h : ForcingModel I.poset θ K) (h' : ForcingModel I.prev.poset θ K)
    (hk : IsCountableIn M.carrier K) (hc : HasCCC M.carrier I.prev.poset)
    (hq : ForcingModel Q θ (genericSubmodel I.prev.poset K G))
    (hj : j ∈ K) (hY : Y ∈ K) (hN : entries M.carrier true ∈ K) (hS : S ∈ K) (hE : E ∈ K) :
    (B.lastMap hg hQ).dense.pull S E ∈ genericSubmodel I.prev.poset K G := by
  have hm : PPointLimit.Model M.carrier θ K :=
    ⟨h.mem, h.regular, h.large, (h.toCountable hk).toIsCountableElemSubmodel⟩
  obtain ⟨A, hA, hAm⟩ := ElemModel.image_mem (h.toCountable hk) hY hN
  have hAn : ∀ x ∈ A, IsName I.prev.poset.P x := fun x hx ↦ by
    obtain ⟨e, he, rfl⟩ := (hAm x).mp hx
    exact (B.table.names.name he).isName
  obtain ⟨V, hV, hVn, hVm⟩ := NoNewReals.exists_evalName hm h'.one hA hAn
  replace hVm := hVm _ hg
  let N := genericSubmodel I.prev.poset K G
  have el : ElemModel _ θ N := h'.lift hc hg
  have up {x} (hx : x ∈ K) : x ∈ N := RandomGuess.sub_extend hm h'.one hg.one_mem hg hx
  have hVN : val G V ∈ N := (mem_genericSubmodel_iff _ hg.one_mem).mpr ⟨V, hV, hVn, rfl⟩
  have hgN : genericSet I.prev.poset G ∈ N :=
    RandomGuess.genericSet_extend hm h'.one hg.one_mem h'.points hg
  have hUN := el.sUnion_mem (el.sUnion_mem hVN)
  have hAN := up hA
  have hYN := up hY
  have hTN := up hN
  have hSN := up hS
  have hEN := up hE
  have hjN := up hj
  have hPN := up h.points
  have hQN := hq.points
  have hRN := el.prod_mem hQN hSN
  let m := B.lastMap hg hQ
  have hval {e t} (he : e ∈ entries M.carrier true) :
      ZFSet.pair (apply Y e) t ∈ val G V ↔ t = val G (apply Y e) := by
    rw [hVm]
    refine ⟨fun ⟨x, _, h⟩ ↦ ?_, fun h ↦ ⟨_, (hAm _).mpr ⟨e, he, rfl⟩, h ▸ rfl⟩⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp h
    rw [h₂, h₁]
  have hcut {p} (hp : p ∈ I.poset.P) : restrict p j ∈ G ↔
      ∃ r ∈ genericSet I.prev.poset G, (∀ z ∈ r, z ∈ p) ∧
        ∀ z ∈ p, z ∈ r ∨ ∃ e ∈ entries M.carrier true, z = ZFSet.pair j e := by
    have hv := I.mem_iff.mp hp
    refine ⟨fun hr ↦ ⟨_, (mem_genericSet hg.subset).mpr hr, fun z hz ↦ (mem_restrict.mp hz).1,
      fun z hz ↦ ?_⟩, fun ⟨r, hr, hrp, hpr⟩ ↦ ?_⟩
    · obtain ⟨a, ha, e, he, rfl⟩ := ZFSet.mem_prod.mp (hv.sub hz)
      rcases ZFSet.mem_insert_iff.mp (hv.bound (mem_dom.mpr ⟨e, hz⟩)) with rfl | haj
      · exact .inr ⟨e, he, rfl⟩
      exact .inl (pair_mem_restrict.mpr ⟨hz, haj⟩)
    have hr' := (mem_genericSet hg.subset).mp hr
    have hrv := I.prev.mem_iff.mp (hg.subset hr')
    suffices restrict p j = r from this ▸ hr'
    ext z
    refine ⟨fun hz ↦ ?_, fun hz ↦ ?_⟩
    · obtain ⟨hz, a, ha, b, rfl⟩ := mem_restrict.mp hz
      refine (hpr _ hz).resolve_right fun ⟨e, _, he⟩ ↦ ?_
      exact ZFSet.mem_irrefl j ((ZFSet.pair_inj.mp he).1 ▸ ha)
    obtain ⟨a, _, e, _, rfl⟩ := ZFSet.mem_prod.mp (hrv.sub hz)
    exact pair_mem_restrict.mpr ⟨hrp _ hz, hrv.bound (mem_dom.mpr ⟨e, hz⟩)⟩
  have hread {p a} (hp : p ∈ I.poset.P) (ha : a ∈ Q.P) : Q.Le a (m.read p) ↔
      ∀ e ∈ entries M.carrier true, ZFSet.pair j e ∈ p → ∃ b ∈ A, b = apply Y e ∧
        ∃ t ∈ ZFSet.sUnion (ZFSet.sUnion (val G V)), ZFSet.pair b t ∈ val G V ∧
          ∀ x ∈ a, x ∈ t := by
    have hv := I.mem_iff.mp hp
    rw [hQ.order.le_iff ha (m.mem hv)]
    constructor
    · intro h e he hep
      have hb := (hval he).mpr rfl
      refine ⟨_, (hAm _).mpr ⟨e, he, rfl⟩, rfl, _, ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_sUnion.mpr
        ⟨_, hb, ZFSet.mem_pair.mpr (.inr rfl)⟩, ZFSet.mem_pair.mpr (.inr rfl)⟩, hb, ?_⟩
      rw [m.read_of_mem (mem_dom.mpr ⟨e, hep⟩), apply_eq_of_mem hv.fn hep] at h
      exact h
    intro h
    by_cases hd : j ∈ dom p
    · have hep := pair_apply_mem hv.fn hd
      obtain ⟨_, -, rfl, t, -, ht, hat⟩ := h _ (ZFSet.pair_mem_prod.mp (hv.sub hep)).2 hep
      rw [m.read_of_mem hd, ← (hval (ZFSet.pair_mem_prod.mp (hv.sub hep)).2).mp ht]
      exact hat
    rw [m.read_of_notMem hd]
    exact (hQ.order.le_iff ha Q.one_mem_P).mp (Q.le_one a ha)
  have he : m.dense.pull S E = ZFSet.sep (fun z ↦ ∃ a ∈ Q.P, ∃ s ∈ S, z = ZFSet.pair a s ∧
      ∃ p ∈ I.poset.P, ZFSet.pair p s ∈ E ∧
        (∃ r ∈ genericSet I.prev.poset G, (∀ z ∈ r, z ∈ p) ∧
          ∀ z ∈ p, z ∈ r ∨ ∃ e ∈ entries M.carrier true, z = ZFSet.pair j e) ∧
        ∀ e ∈ entries M.carrier true, ZFSet.pair j e ∈ p → ∃ b ∈ A, b = apply Y e ∧
          ∃ t ∈ ZFSet.sUnion (ZFSet.sUnion (val G V)), ZFSet.pair b t ∈ val G V ∧
            ∀ x ∈ a, x ∈ t) (ZFSet.prod Q.P S) := by
    ext z
    rw [ZFSet.mem_sep]
    constructor
    · intro hz
      obtain ⟨a, ha, s, hs, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
      obtain ⟨-, -, p, hp, hps, hl⟩ := m.dense.at_pull.mp hz
      obtain ⟨hv, hr⟩ := (I.mem_quotient I.prev hg).mp hp
      have hpP := I.mem_iff.mpr hv
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨ha, hs⟩, a, ha, s, hs, rfl, p, hpP, hps,
        (hcut hpP).mp hr, (hread hpP ha).mp hl⟩
    rintro ⟨-, a, ha, s, hs, rfl, p, hp, hps, hr, hl⟩
    exact m.dense.at_pull.mpr ⟨ha, hs, p, (I.mem_quotient I.prev hg).mpr
      ⟨I.mem_iff.mp hp, (hcut hp).mpr hr⟩, hps, (hread hp ha).mpr hl⟩
  rw [he]
  generalize ZFSet.sUnion (ZFSet.sUnion (val G V)) = U at *
  generalize val G V = V' at *
  generalize genericSet I.prev.poset G = g at *
  generalize entries M.carrier true = T at *
  generalize ZFSet.prod Q.P S = R at *
  generalize Q.P = D at *
  generalize I.poset.P = P at *
  elem_sep_mem [pure_apply]

end TopologyByExample.Forcing.CaptureIteration.Plan.GuideLink

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel Elementary CaptureEvents CapturePatterns CaptureFrame CaptureSmall
open CaptureSmall.Program CaptureSmall.Walsh ForcingPoset CaptureIteration CaptureIteration.Plan
open GuidedIter CaptureStart Filter CaptureSmall.Language

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {i j k f e T θ A F t t₁ s₁ : ZFSet.{u}}
  {c : ColumnSetup M}
  {hj : j ∈ aleph2In M.carrier} {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
  {s : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input c.X f}
  {L : LabelBook c e s.iter T} {a : GoodModel M (trans aleph2In_mem hj) hg θ}
  {D : ZFSet.{u} → Prop} {d r : ℕ} {w : ℝ}
  {J₀ : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f k} {hk : k ⊆ j}
  {h₀ : ExamCodes J₀.augmented c.X c.S (apply L.Y k) A F}

/-- Along a pattern meeting the dense sets of a good model, projection through one stage of
the model respects the signs at the height of the model. -/
theorem BookModel.stepEstimate (b : BookModel hj s L a)
    (hm : Master (widePlan hg (isOrdinal_aleph2In.mem hj)) θ a.K t₁) (hts : t₁ ⊆ s₁)
    (R : L.plan.ExamBook hk h₀ r) (hbases : R.bases ∈ a.K) (hexams : R.exams ∈ a.K)
    (ht : t ∈ c.S) (B : (R.data L.steps.base.mem_S ht).Projected L.plan D d w)
    (P : TransferScope s.iter s₁ D) (hD : ∀ i, D i → i ∈ a.K₀) (hDk : ∀ i, D i → i ⊆ k)
    (hpass : ∀ {i} (J : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f (insert i i)), D i →
      D (insert i i) → PassesAt c e a J.prev) :
    B.StepEstimate P (apply c.signs a.height) := by
  intro i J hi hi₁ he x₀ v x u G' p n bd hbd
  have hjo := isOrdinal_aleph2In.mem hj
  have hjM : j ∈ M.carrier := trans aleph2In_mem hj
  have hv : FixedCounts M.carrier (M.extend _ hg).carrier :=
    ⟨subset_genericExtension _ hg.one_mem, CapturePatterns.noNew hjM true _ hg⟩
  have hij : i ∈ j := he (ZFSet.mem_insert i i)
  have hsub : i ⊆ j := hjo.isTransitive _ hij
  have hK := a.hK.toElemModel
  have hi' := hD _ hi
  have hii := hD _ hi₁
  have hy := x.property
  obtain ⟨W, R', Z, X, htab, hst, B', hsel⟩ := L.names i hij J he
  obtain ⟨Q, sc⟩ := hst.column _ hy
  have hr := b.ready hij hi' J htab B' (hpass J hi hi₁) hy sc.cover
  have hQ' : GuideCover Q (widePlan hg hjo).indices (W.eval hy) := by
    change GuideCover Q (aleph1In (M.extend _ hg).carrier) _
    rw [hv.aleph1]
    exact sc.cover
  have hsafe : Safe J := (L.steps.kept _ J he).safe
  have hsafe' : HasCCC _ J.prev.poset := (s.localizing.cut J.prev hsub).here.ccc
  have hfJ := b.stage hii he J
  have hfI := b.stage hi' hsub J.prev
  obtain ⟨g, hgK, hgt⟩ := hm.value hK.empty (a.ground_sub hi') hij
  have hsound := (P.segment J.prev J hi hi₁ (sub_succ i) he).sound
  have hpat := (P.segment J.prev J hi hi₁ (sub_succ i) he).pattern
  have hgs := hts hgt
  have hgi : g ∈ (widePlan hg hjo).indices := by
    obtain ⟨n, hn, hns⟩ := hpat.value hij (ZFSet.mem_irrefl i)
    exact hpat.fn.2 _ _ _ hns hgs ▸ hn
  have hg1 : g ∈ aleph1In M.carrier := by
    rw [← hv.aleph1]
    exact hgi
  let D' := B'.coneBasis hy hQ' hgi
  have hcodes := (R.projected _ J (ZFSet.empty_subset _) (hDk _ hi₁)
    (L.plan.projection J J₀ (ZFSet.empty_subset _) (hDk _ hi₁) hk)).output
  have hAK : apply R.bases (insert i i) ∈ a.K := hK.lookup hbases (a.ground_sub hii)
  have hFK : apply R.exams (insert i i) ∈ a.K := hK.lookup hexams (a.ground_sub hii)
  obtain ⟨A', hA', F', hF', hc', hev⟩ := hm.freeze_exam (a.ground_sub hii) hfJ.points hfJ.order
    hsafe hsound L.steps.base L.steps.sections b.space hcodes hAK hFK
  have hcQ := B'.pull_exam hy hQ' hc' L.steps.base L.steps.sections hr.here.sections
  have hXK := (hK.unpair (hK.unpair (hK.unpair (htab ▸ hK.lookup b.table
    (a.ground_sub hi'))).2).2).2
  have hpull {E} (hE : E ∈ a.K) := B'.pull_mem hy hQ' hfJ hfI a.hK.countable hsafe'
    hr.forcing (a.ground_sub hi') hXK a.entries_mem b.space hE
  have hpA := hpull hA'
  have hpF := hpull hF'
  have hTi : apply L.Y i = stagePool c.S c.spec.w e i :=
    L.alphabet i hsub (ZFSet.mem_insert_iff.mpr (.inr hij))
  have hTii : apply L.Y (insert i i) = stagePool c.S c.spec.w e (insert i i) :=
    L.alphabet _ he (ZFSet.mem_insert_iff.mpr (J.ord.eq_or_mem_of_subset hjo he))
  have hres : RespectsSigns Q D'.filter c.X c.S (stagePool c.S c.spec.w e (insert i i))
      (stagePool c.S c.spec.w e i) (Z.eval hy) g (genericSubmodel J.prev.poset a.K x.val)
      (apply c.signs a.height) := fun {_ _} ↦ sc.respects hr g hg1 (b.up hi' hsub J.prev hy hgK) D'
  rw [← hTi, ← hTii] at hres
  have hlaw := sc.law g hg1
  rw [← hTi, ← hTii] at hlaw
  have ht₀ := hK.inside (hK.lookup b.alphabets (a.ground_sub hii))
  have hgp := hsel.guidedProjection hy hQ' hsound hpat ht₀ hgi hgs D' hlaw p
  have htend := B'.tendsto_assigned hy hQ' hsound hpat
    (P.segment J.prev J hi hi₁ (sub_succ i) he).answers hgi hgs D'
  let q := B'.assignedPoint hy hQ' hsound hpat
  have hq (z : Q.Generics) := hev s₁ (hpat.tail J.prev.mem J.mem (sub_succ _)) hts hsound
    ⟨_, J.from_quotient J.prev (sub_succ _) hy
      ((B'.lastMap hy hQ').dense.inverse_generic z.property)⟩
  have hvQ : v ∘ q = hcQ.list ht := by
    funext z
    refine DFunLike.ext _ _ fun m ↦ ?_
    change Germ.seq (eval c.S (apply R.bases (insert i i)) (q z).val) t m =
      Germ.seq (eval c.S _ z.val) t m
    rw [B'.eval_pull hy hQ' z.property]
    exact congrArg (Germ.seq · t m) (hq z).1
  have hFQ : (R.data L.steps.base.mem_S ht).tests J ∘ q =
      examRow Q c.S ((B'.lastMap hy hQ').dense.pull c.S F') t r := by
    funext z
    change matrix (exam (eval c.S (apply R.exams (insert i i)) (q z).val) t) r =
      matrix (exam (eval c.S _ z.val) t) r
    rw [B'.eval_pull hy hQ' z.property]
    exact congrArg (fun F ↦ matrix (exam F t) r) (hq z).2
  refine hres hpA hpF hcQ ht r u G' (hvQ ▸ hFQ ▸ hgp) n d w bd
    (.of_forall fun z ↦ ?_) ((htend.eventually hbd).mono fun z hz ↦ ?_)
  · rw [← hFQ]
    exact (B.reading J hi₁ he).weight _ n
  rw [← hFQ, ← hvQ]
  exact hz

end TopologyByExample.Forcing.CaptureWide
