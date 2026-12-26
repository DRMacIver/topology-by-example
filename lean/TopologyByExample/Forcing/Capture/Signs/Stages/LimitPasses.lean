/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.LimitEstimate
public import TopologyByExample.Forcing.Capture.Signs.Stages.ExamTable
public import TopologyByExample.Forcing.Capture.Signs.Stages.SubsetCodes
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.RowsAtLimit
public import TopologyByExample.Forcing.Capture.Iteration.Locate.Ignoring

/-!
# The signs of a good model at a limit stage

The signs at the height of a good model pass at a limit stage of the model if they pass at
the earlier stages of the model. An exam in the generic submodel has codes in the model,
which can be repaired so that they define an exam in every extension. All its projections
to earlier stages then belong to the model, and the upper bounds on the scores transfer
between the stages of the model along a pattern which meets every dense set of the model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureProjection

open TransitiveModel CaptureEvents CaptureIteration CaptureIteration.Plan CapturePatterns

variable {M : CTM.{u}} {C : Plan M.carrier true} {f δ S Ξ : ZFSet.{u}}

/-- The function `Ξ` gives, for each limit cut and any two codes there which depend on
countably many coordinates, a sequence of cuts which covers these coordinates. -/
def CutTable (_K : C.Iter f δ) (S Ξ : ZFSet.{u}) : Prop :=
  ∀ {i l} (J : C.Iter f l), i ∈ l → l ⊆ δ → (∀ k ∈ l, insert k k ∈ l) → ∀ {A F},
    Code J.poset S A → Code J.poset S F → Bounded J S A → Bounded J S F →
      Cuts M.carrier i l (apply Ξ (ZFSet.pair i (ZFSet.pair l (ZFSet.pair A F)))) ∧
      ∃ U V, Depends J S A U ∧ Depends J S F V ∧ ∀ k, k ∈ U ∨ k ∈ V → ∃ n ∈ ZFSet.omega,
        k ∈ apply (apply Ξ (ZFSet.pair i (ZFSet.pair l (ZFSet.pair A F)))) n

/-- Support of an event, stated at a variable cut. -/
private def Dep (C : Plan M.carrier true) (f S l E U : ZFSet.{u}) : Prop :=
  ∀ m ∈ l, U ⊆ m → ∀ p ∈ C.pool l, ∀ t ∈ S,
    (∀ q ∈ C.pool l, ZFSet.pair q p ∈ C.rel f l →
      ∃ r ∈ C.pool l, ZFSet.pair r q ∈ C.rel f l ∧ ZFSet.pair r t ∈ E) →
    ∀ q ∈ C.pool l, ZFSet.pair q (restrict p m) ∈ C.rel f l →
      ∃ r ∈ C.pool l, ZFSet.pair r q ∈ C.rel f l ∧ ZFSet.pair r t ∈ E

/-- Support of an event is definable uniformly in the cut. -/
private theorem dep_def (hf : f ∈ M.carrier) (hS : S ∈ M.carrier) :
    Definable3 M.carrier (Dep C f S) := by
  unfold Dep
  zfdef [C.pool_def, C.pool_internal, C.rel_def, C.rel_internal]

/-- The function choosing the sequences of cuts exists in the model. -/
theorem exists_cutTable (K : C.Iter f δ) (hS : S ∈ M.carrier) :
    ∃ Ξ ∈ M.carrier, CutTable K S Ξ := by
  have hf := K.book
  have ho := omega_mem (M := M.carrier)
  let R (q x : ZFSet.{u}) : Prop := ∃ i ∈ M.carrier, ∃ l ∈ M.carrier, ∃ A ∈ M.carrier,
    ∃ F ∈ M.carrier, q = ZFSet.pair i (ZFSet.pair l (ZFSet.pair A F)) ∧
      (apply x ∅ = i ∧ (∀ n ∈ ZFSet.omega, apply x n ∈ l) ∧
        ∀ n ∈ ZFSet.omega, apply x n ⊆ apply x (insert n n)) ∧
      ∃ U ∈ M.carrier, ∃ V ∈ M.carrier, Dep C f S l A U ∧ Dep C f S l F V ∧
        (∀ k ∈ U, ∃ n ∈ ZFSet.omega, k ∈ apply x n) ∧ ∀ k ∈ V, ∃ n ∈ ZFSet.omega, k ∈ apply x n
  have hR : Definable2 M.carrier R := by
    have h0 := empty_mem M.carrier
    have hd := dep_def (C := C) hf hS
    have ha : ∀ a ∈ M.carrier, ∀ b ∈ M.carrier, apply a b ∈ M.carrier :=
      fun _ ha _ hb ↦ apply_mem ha hb
    zfdef [hd, apply_def (V := M.carrier), ha]
  have hP := powersetIn_mem (prod_mem C.reservoir_mem hS)
  have hI : insert δ δ ∈ M.carrier := insert_mem K.mem K.mem
  have hdom := prod_mem hI (prod_mem hI (prod_mem hP hP))
  have hR' : Definable2 M.carrier fun q x ↦ (∃ x' ∈ M.carrier, R q x') → R q x := by
    zfdef [hR]
  obtain ⟨Ξ, hΞ, -, -, -, h⟩ := exists_selector_in_model hdom hR' fun q _ ↦ by
    by_cases hq : ∃ x' ∈ M.carrier, R q x'
    · obtain ⟨x, hx, hr⟩ := hq
      exact ⟨x, hx, fun _ ↦ hr⟩
    exact ⟨∅, empty_mem _, fun h ↦ (hq h).elim⟩
  refine ⟨Ξ, hΞ, fun {i l} J hi hl hlim {A F} hA hF ⟨U, hU, hUl, hUc, hUd⟩
    ⟨V, hV, hVl, hVc, hVd⟩ ↦ ?_⟩
  have hl' : l ∈ insert δ δ := ZFSet.mem_insert_iff.mpr (J.ord.eq_or_mem_of_subset K.ord hl)
  have hi' : i ∈ insert δ δ := ZFSet.mem_insert_iff.mpr (.inr (hl hi))
  have code {E} (hE : Code J.poset S E) :
      E ∈ powersetIn M.carrier (ZFSet.prod C.reservoir S) := by
    refine (mem_powersetIn (prod_mem C.reservoir_mem hS)).mpr ⟨hE.mem, fun z hz ↦ ?_⟩
    obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp (hE.sub hz)
    exact ZFSet.pair_mem_prod.mpr ⟨(ZFSet.mem_sep.mp (show p ∈ C.pool l from hp)).1, ht⟩
  have hq : ZFSet.pair i (ZFSet.pair l (ZFSet.pair A F)) ∈ ZFSet.prod (insert δ δ)
      (ZFSet.prod (insert δ δ) (ZFSet.prod (powersetIn M.carrier (ZFSet.prod C.reservoir S))
        (powersetIn M.carrier (ZFSet.prod C.reservoir S)))) :=
    ZFSet.pair_mem_prod.mpr ⟨hi', ZFSet.pair_mem_prod.mpr ⟨hl', ZFSet.pair_mem_prod.mpr
      ⟨code hA, code hF⟩⟩⟩
  obtain ⟨x, hx, hxc⟩ := exists_cuts J.mem J.ord hlim hi (union_mem hU hV)
    (fun k hk ↦ (ZFSet.mem_union.mp hk).elim (hUl ·) (hVl ·)) (isCountableIn_union hU hV hUc hVc)
  obtain ⟨i₁, -, l₁, -, A₁, -, F₁, -, he, hcut, U', hU', V', hV', h₁, h₂, h₃, h₄⟩ :=
    h _ hq ⟨x, hx.mem, i, trans hI hi', l, J.mem, A, hA.mem, F, hF.mem, rfl,
      ⟨hx.first, hx.inside, hx.step⟩, U, hU, V, hV, hUd, hVd,
      fun k hk ↦ hxc k (ZFSet.mem_union.mpr (.inl hk)),
      fun k hk ↦ hxc k (ZFSet.mem_union.mpr (.inr hk))⟩
  obtain ⟨ei, he⟩ := ZFSet.pair_inj.mp he
  obtain ⟨el, he⟩ := ZFSet.pair_inj.mp he
  obtain ⟨eA, eF⟩ := ZFSet.pair_inj.mp he
  subst eA eF el ei
  exact ⟨⟨apply_mem hΞ (trans hdom hq), hcut.1, hcut.2.1, hcut.2.2⟩, U', V', h₁, h₂,
    fun k hk ↦ hk.elim (h₃ k) (h₄ k)⟩

end TopologyByExample.Forcing.CaptureProjection

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel Elementary CaptureEvents CapturePatterns CaptureFrame CaptureSmall
open CaptureSmall.Program CaptureSmall.Walsh ForcingPoset CaptureIteration CaptureIteration.Plan
open GuidedIter CaptureStart Filter CaptureSmall.Language CaptureLocate

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {i j k f e T θ A F t t₁ s₁ U : ZFSet.{u}}
  {c : ColumnSetup M}
  {hj : j ∈ aleph2In M.carrier} {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
  {s : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input c.X f}
  {L : LabelBook c e s.iter T} {a : GoodModel M (trans aleph2In_mem hj) hg θ}

/-- An elementary submodel contains the code over a product given by a code over the
first factor. -/
theorem _root_.TopologyByExample.Forcing.CaptureLocate.plain_mem_model {M : CTM.{u}}
    {P Q : ForcingPoset M.carrier} {S E K : ZFSet.{u}} (h : ElemModel M.carrier θ K)
    (hP : P.P ∈ K) (hQ : Q.P ∈ K) (hS : S ∈ K) (hE : E ∈ K) : plain P Q S E ∈ K := by
  have hR := h.prod_mem (h.prod_mem hP hQ) hS
  have he : plain P Q S E = ZFSet.sep (fun x ↦ ∃ p ∈ P.P, ∃ w ∈ Q.P, ∃ z ∈ S,
      x = ZFSet.pair (ZFSet.pair p w) z ∧ ZFSet.pair p z ∈ E)
      (ZFSet.prod (ZFSet.prod P.P Q.P) S) := by
    ext x
    rw [plain, ZFSet.mem_pairSep, ZFSet.mem_sep]
    constructor
    · rintro ⟨z, hz, t, ht, rfl, p, hp, w, hw, rfl, ha⟩
      exact ⟨ZFSet.pair_mem_prod.mpr ⟨hz, ht⟩, p, hp, w, hw, t, ht, rfl, ha⟩
    rintro ⟨-, p, hp, w, hw, t, ht, rfl, ha⟩
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hp, hw⟩, t, ht, rfl, p, hp, w, hw, rfl, ha⟩
  rw [he]
  generalize ZFSet.prod (ZFSet.prod P.P Q.P) S = R at *
  generalize P.P = P' at *
  generalize Q.P = Q' at *
  elem_sep_mem

/-- The signs pass at a stage of a good model if every projected row in the model, with
uniform bounds, passes at the points given by some pattern. -/
theorem BookModel.passing_of_rows (b : BookModel hj s L a)
    (hU : ExamTable s.iter.augmentedFamily c.X c.S L.Y U) (hUK : U ∈ a.K)
    (hi : i ∈ a.K₀) (hij : i ⊆ j) (I : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f i)
    {y : Set ZFSet.{u}} (hy : IsGeneric I.poset y)
    (h : ∀ {A F} (h₀ : ExamCodes I.augmented c.X c.S (apply L.Y i) A F) (r d : ℕ)
      (R : L.plan.ExamBook hij h₀ r), R.bases ∈ a.K → R.exams ∈ a.K →
      (∀ z t, ProbeBound (examRow I.augmented c.S F t r z) d) → ∀ {t} (ht : t ∈ c.S),
      ∃ s₁, ∃ hs : (widePlan hg (isOrdinal_aleph2In.mem hj)).Pattern i s₁,
        ∃ hc : (widePlan hg (isOrdinal_aleph2In.mem hj)).Sound f i,
          (R.data L.steps.base.mem_S ht).Passes (apply c.signs a.height) I
            (hs.point hc ⟨y, hy⟩)) :
    c.Passing ((M.extend _ hg).extend _ hy) (genericSubmodel I.poset a.K y) e i a.height := by
  intro v hv hb E hE t ht r p hp
  have hjo := isOrdinal_aleph2In.mem hj
  have hK := a.hK.toElemModel
  have hiK := a.ground_sub hi
  have hI := b.stage hi hij I
  have hm : (widePlan hg hjo).Master θ a.K a.t := a.master hjo
  have hS := L.steps.base.mem_S
  have hS' : c.S ∈ ((M.extend _ hg).extend _ hy).carrier :=
    subset_genericExtension I.poset hy.one_mem hS
  have hT : apply L.Y i = stagePool c.S c.spec.w e i :=
    L.alphabet i hij (ZFSet.mem_insert_iff.mpr (I.ord.eq_or_mem_of_subset hjo hij))
  obtain ⟨d, hd⟩ := isProbe_iff.mp ⟨p, hp⟩
  obtain ⟨hvK, hvT⟩ := ZFSet.mem_inter.mp hv
  obtain ⟨hEK, hET⟩ := ZFSet.mem_inter.mp hE
  have sub {z} (hz : z ∈ tests ((M.extend _ hg).extend _ hy).carrier c.X c.S) : z ⊆ c.S :=
    ((mem_powersetIn hS').mp (ZFSet.mem_sep.mp hz).1).2
  obtain ⟨A₀, hA₀, hAc, rfl⟩ := hI.exists_code a.hK.countable hy b.space hvK (sub hvT)
  obtain ⟨F₀, hF₀, hFc, rfl⟩ := hI.exists_code a.hK.countable hy b.space hEK (sub hET)
  let Q := (widePlan hg hjo).sys.tail I.mem
  have hQ := hm.tail_mem hiK I.mem
  have hA₁ := plain_mem_model hK hI.points hQ b.space hA₀
  have hF₁ := plain_mem_model hK hI.points hQ b.space hF₀
  have hij' : i ∈ insert j j := ZFSet.mem_insert_iff.mpr (I.ord.eq_or_mem_of_subset hjo hij)
  obtain ⟨A, hA, F, hF, h₀, hbound, hval⟩ := hU.repair hK hUK b.alphabets hij' hiK
    (plain_code Q hS hAc) hA₁ (plain_code Q hS hFc) hF₁ r d
  obtain ⟨R, hR⟩ := L.exams i I hij A F h₀ r
  have hRK := hR ▸ hK.lookup b.exams (hK.pair hiK (hK.pair hA (hK.pair hF
    (hK.omega_sub (zfNat_mem_omega r)))))
  obtain ⟨hR₁, hR₂⟩ := hK.unpair hRK
  obtain ⟨s₁, hs, hc, hpass⟩ := h h₀ r d R hR₁ hR₂ hbound ht
  let u := hs.point hc ⟨y, hy⟩
  have hH := hs.generic rfl I.mem
  have hsub : ((M.extend _ hg).extend _ hy).carrier ⊆
      ((M.extend _ hg).extend _ u.property).carrier := inclusion hy hH u.property
  have eA : eval c.S (plain I.poset Q c.S A₀) u.val = eval c.S A₀ y :=
    ZFSet.ext fun z ↦ by
      rw [eval, eval, ZFSet.mem_sep, ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ happens_plain hAc hH
  have eF : eval c.S (plain I.poset Q c.S F₀) u.val = eval c.S F₀ y :=
    ZFSet.ext fun z ↦ by
      rw [eval, eval, ZFSet.mem_sep, ZFSet.mem_sep]
      exact and_congr_right fun _ ↦ happens_plain hFc hH
  have hbase : Base ((M.extend _ hg).extend _ hy).carrier c.X c.S :=
    L.steps.base.lift (subset_genericExtension I.poset hy.one_mem)
  obtain ⟨hv₁, hv₂⟩ := hval u
  replace hv₁ := hv₁ (by
    rw [eA, hT]
    exact ⟨⟨hbase.tests_mono hsub hb.mem, hb.func⟩, hb.inj, hb.pool⟩)
  replace hv₂ := hv₂ (by rw [eF]; exact hbase.tests_mono hsub hET) t (by rw [eF]; exact hd)
  rw [eA] at hv₁
  rw [eF] at hv₂
  refine fun ε hε ↦ (hpass ε hε).mono fun n hn ↦ ?_
  rw [R.score_top hS ht (ZFSet.empty_subset _) (fun z n ↦ (hbound z t).1 n), hv₁, examRow, hv₂,
    ← hp] at hn
  exact hn

variable {r d : ℕ} {J₀ : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f k} {hk : k ⊆ j}
  {h₀ : ExamCodes J₀.augmented c.X c.S (apply L.Y k) A F}

/-- If the signs pass at a stage of a good model then every projected row in the model
passes there, at the points given by a pattern meeting the dense sets of the model. -/
theorem BookModel.row_passes (b : BookModel hj s L a)
    (hm : (widePlan hg (isOrdinal_aleph2In.mem hj)).Master θ a.K t₁) (hts : t₁ ⊆ s₁)
    (R : L.plan.ExamBook hk h₀ r) (hbases : R.bases ∈ a.K) (hexams : R.exams ∈ a.K)
    (hbound : ∀ z t, ProbeBound (examRow J₀.augmented c.S F t r z) d) (ht : t ∈ c.S)
    (hi : i ∈ a.K₀) (hik : i ⊆ k) (I : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f i)
    (hpass : PassesAt c e a I) (hs : (widePlan hg (isOrdinal_aleph2In.mem hj)).Pattern i s₁)
    (hc : (widePlan hg (isOrdinal_aleph2In.mem hj)).Sound f i) (x : I.poset.Generics) :
    (R.data L.steps.base.mem_S ht).Passes (apply c.signs a.height) I (hs.point hc x) := by
  have hjo := isOrdinal_aleph2In.mem hj
  have hij : i ⊆ j := fun _ h ↦ hk (hik h)
  have hK := a.hK.toElemModel
  have hiK := a.ground_sub hi
  have hI := b.stage hi hij I
  have hS := L.steps.base.mem_S
  have hsafe : Safe I := (L.steps.kept _ I hij).safe
  have hT : apply L.Y i = stagePool c.S c.spec.w e i :=
    L.alphabet i hij (ZFSet.mem_insert_iff.mpr (I.ord.eq_or_mem_of_subset hjo hij))
  have hcodes := (R.projected _ I (ZFSet.empty_subset _) hik
    (L.plan.projection I J₀ (ZFSet.empty_subset _) hik hk)).output
  obtain ⟨A', hA', F', hF', hc', hev⟩ := hm.freeze_exam hiK hI.points hI.order hsafe hc
    L.steps.base L.steps.sections b.space hcodes (hK.lookup hbases hiK) (hK.lookup hexams hiK)
  obtain ⟨eA, eF⟩ := hev s₁ hs hts hc x
  have hb := hc'.basis x
  have hE : eval c.S F' x.val ∈ tests ((M.extend _ hg).extend _ x.property).carrier c.X c.S :=
    ((configuration_iff L.steps.base L.steps.sections).mp hc'.table).2 _ x.property
  rw [hT] at hb
  have hgrade := hpass x.val x.property _ (ZFSet.mem_inter.mpr ⟨hI.eval_mem a.hK.countable
    hsafe.ccc x.property b.space hA', hb.mem⟩) hb _ (ZFSet.mem_inter.mpr ⟨hI.eval_mem
      a.hK.countable hsafe.ccc x.property b.space hF', hE⟩) t ht
  obtain ⟨p, hp, -⟩ := R.probe hS ht (ZFSet.empty_subset _) hik (fun z ↦ (hbound z t).1)
    (fun z ↦ (hbound z t).2) (hs.point hc x)
  have hp' : p.tests = matrix (exam (eval c.S F' x.val) t) r := by
    rw [hp, ← eF]
    rfl
  refine fun ε hε ↦ (hgrade r p hp' ε hε).mono fun n hn ↦ ?_
  rw [hp, ← eA] at hn
  exact hn

/-- The stages of a good model below a limit stage determine the codes in the model there. -/
theorem BookModel.covered_rows {Ξ : ZFSet.{u}} (b : BookModel hj s L a)
    (hm : (widePlan hg (isOrdinal_aleph2In.mem hj)).Master θ a.K t₁) (hts : t₁ ⊆ s₁)
    (hΞ : CaptureProjection.CutTable s.iter c.S Ξ) (hΞK : Ξ ∈ a.K)
    (R : L.plan.ExamBook hk h₀ r) (hbases : R.bases ∈ a.K) (hexams : R.exams ∈ a.K)
    (ht : t ∈ c.S) : (R.data L.steps.base.mem_S ht).Covered s.iter s₁
      fun l ↦ l ∈ a.K₀ ∧ l ⊆ k := by
  intro i l J hi hl hil hlj hlim hs hc
  have hjo := isOrdinal_aleph2In.mem hj
  have hjM : j ∈ M.carrier := trans aleph2In_mem hj
  have hK := a.hK.toElemModel
  have hS := L.steps.base.mem_S
  have hJ := b.stage hl.1 hlj J
  have hlK := a.ground_sub hl.1
  have hsafe : Safe J := (L.steps.kept _ J hlj).safe
  have hcodes := (R.projected _ J (ZFSet.empty_subset _) hl.2
    (L.plan.projection J J₀ (ZFSet.empty_subset _) hl.2 hk)).output
  obtain ⟨A', hA', F', hF', hc', hev⟩ := hm.freeze_exam hlK hJ.points hJ.order hsafe hc
    L.steps.base L.steps.sections b.space hcodes (hK.lookup hbases hlK) (hK.lookup hexams hlK)
  have hbasis := L.steps.base.basis
  obtain ⟨hcut, U, V, hU, hV, hcov⟩ := hΞ J hil hlj hlim hc'.labels.code hc'.table.toCode
    (CaptureProjection.bounded hsafe.ccc hbasis (hc'.labels.named L.steps.base L.steps.sections))
    (CaptureProjection.bounded hsafe.ccc hbasis hc'.table)
  have hx := hK.lookup hΞK (hK.pair (a.ground_sub hi.1) (hK.pair hlK (hK.pair hA' hF')))
  refine ⟨_, hcut, fun n hn ↦ ?_, ?_⟩
  · have hn' := hcut.inside n hn
    exact ⟨(a.inter_ground _).mp ⟨hK.lookup hx (hK.omega_sub hn), trans hjM (hlj hn')⟩,
      fun _ h ↦ hl.2 (J.ord.isTransitive _ hn' h)⟩
  have hdet {W E} (hE : Code J.poset c.S E) (hd : CaptureProjection.Depends J c.S E W)
      (hW : ∀ q ∈ W, ∃ n ∈ ZFSet.omega, q ∈ apply (apply Ξ (ZFSet.pair i (ZFSet.pair l
        (ZFSet.pair A' F')))) n) : CaptureProjection.Determines J (apply Ξ (ZFSet.pair i
          (ZFSet.pair l (ZFSet.pair A' F')))) fun x ↦ eval c.S E x.val := by
    intro m hm hxm x₁ x₂ hx
    ext z
    change z ∈ eval c.S E x₁.val ↔ z ∈ eval c.S E x₂.val
    rw [eval, eval, ZFSet.mem_sep, ZFSet.mem_sep]
    refine and_congr_right fun hz ↦ (CaptureProjection.depends_iff hS hE).mp hd m hm
      (fun q hq ↦ ?_) _ _ x₁.property x₂.property hx z hz
    obtain ⟨n, hn, hqn⟩ := hW q hq
    exact hxm n hn hqn
  have hvA := hdet hc'.labels.code hU fun q h ↦ hcov q (.inl h)
  have hvF := hdet hc'.table.toCode hV fun q h ↦ hcov q (.inr h)
  exact ⟨fun m hm hxm x₁ x₂ hx ↦ ((hev s₁ hs hts hc x₁).1.trans (hvA m hm hxm x₁ x₂ hx)).trans
      (hev s₁ hs hts hc x₂).1.symm,
    fun m hm hxm x₁ x₂ hx ↦ ((hev s₁ hs hts hc x₁).2.trans (hvF m hm hxm x₁ x₂ hx)).trans
      (hev s₁ hs hts hc x₂).2.symm⟩

/-- The signs pass at a limit stage of a good model if they pass at the earlier stages. -/
theorem BookModel.limit {Ξ : ZFSet.{u}} (b : BookModel hj s L a)
    (hU : ExamTable s.iter.augmentedFamily c.X c.S L.Y U) (hUK : U ∈ a.K)
    (hΞ : CaptureProjection.CutTable s.iter c.S Ξ) (hΞK : Ξ ∈ a.K)
    (I : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f i) (hi : i ∈ a.K₀) (hij : i ⊆ j)
    (h0 : i ≠ ∅) (hl : ∀ l ∈ i, insert l l ∈ i)
    (hearlier : ∀ l ∈ a.K₀, ∀ hl : l ∈ i, PassesAt c e a (I.stage _ hl)) :
    PassesAt c e a I := by
  intro y hy
  refine b.passing_of_rows hU hUK hi hij I hy fun {A F} h₀ r d R hR₁ hR₂ hbound {t} ht ↦ ?_
  have hjo := isOrdinal_aleph2In.mem hj
  have hjM : j ∈ M.carrier := trans aleph2In_mem hj
  have hK := a.hK.toElemModel
  have hm : (widePlan hg hjo).Master θ a.K a.t := a.master hjo
  obtain ⟨s₁, hs₁, hts⟩ := Pattern.extend hm.pattern
  have hv : FixedCounts M.carrier (M.extend _ hg).carrier :=
    ⟨subset_genericExtension _ hg.one_mem, CapturePatterns.noNew hjM true _ hg⟩
  have hstored := L.steps.base.stored (hv.ch c.initial.ch)
  let m := language (L.steps.base.frame L.steps.sections)
  let := numerical (L.steps.base.frame L.steps.sections) hstored
  let D (l : ZFSet.{u}) : Prop := l ∈ a.K₀ ∧ l ⊆ i
  have hio : i.IsOrdinal := I.ord
  let B : (R.data L.steps.base.mem_S ht).Projected L.plan D d d :=
    R.projections L.steps.base L.steps.sections hstored ht (fun _ _ ↦ ZFSet.empty_subset _)
      (fun _ h ↦ h.2) fun z n ↦ (hbound z t).1 n
  have hpred : ∀ i' l, D i' → D (insert l l) → i' ⊆ l → D l := by
    intro i' l _ hl' _
    have hli := hl'.2 (ZFSet.mem_insert l l)
    refine ⟨?_, hio.isTransitive _ hli⟩
    have he : ZFSet.sUnion (insert l l) = l := by
      ext z
      rw [ZFSet.mem_sUnion]
      refine ⟨fun ⟨w, hw, hz⟩ ↦ ?_, fun hz ↦ ⟨l, ZFSet.mem_insert l l, hz⟩⟩
      rcases ZFSet.mem_insert_iff.mp hw with rfl | hw
      · exact hz
      exact (hio.mem hli).isTransitive _ hw hz
    exact he ▸ a.hK₀.toElemModel.sUnion_mem hl'.1
  have hZ : apply c.signs a.height ∈ (M.extend _ hg).carrier :=
    hv.sub (apply_mem c.origin.mem (trans aleph1In_mem a.height_mem))
  have hsound := L.plan.sound.cut hij
  refine ⟨s₁, hs₁.tail (empty_mem _) I.mem (ZFSet.empty_subset _), hsound, ?_⟩
  refine B.passes_limit (m := m) (t := a.t) hstored hZ ⟨hi, fun _ h ↦ h⟩ hij hm.pattern ?_ ?_
    ⟨y, hy⟩ _ ?_ ?_
  · refine CoversPattern.of_limit ⟨∅, ?_, a.hK₀.toElemModel.empty, ZFSet.empty_subset _⟩ hl
      fun k hk hki ↦ ?_
    · exact ((ZFSet.isOrdinal_empty.subset_iff_eq_or_mem hio).mp
        (ZFSet.empty_subset i)).resolve_left h0.symm
    have hk' := (ZFSet.mem_inter.mp (a.ht_dom ▸ hk)).2
    exact ⟨a.hK₀.toElemModel.insert hk' hk', hio.isTransitive _ (hl k hki)⟩
  · intro s₂ hs₂ hts₂
    let P := L.plan.scope hs₂ (D := D) (fun _ _ ↦ ZFSet.empty_subset _) hpred
    refine ⟨P, b.stepEstimate hm hts₂ R hR₁ hR₂ ht B P (fun _ h ↦ h.1) (fun _ h ↦ h.2) ?_,
      b.covered_rows hm hts₂ hΞ hΞK R hR₁ hR₂ ht⟩
    intro l J hl' hl₁
    exact hearlier l hl'.1 (hl₁.2 (ZFSet.mem_insert _ _))
  · intro p w hpw
    obtain ⟨hp, hw⟩ := Product.mem_joint.mp hpw
    exact ⟨hp, fun _ _ _ h₁ h₂ ↦ hs₁.fn.2 _ _ _ (hts h₁) (hw.2 h₂)⟩
  intro l hli hDl s₂ hpat hts₂
  exact b.row_passes hm hts₂ R hR₁ hR₂ hbound ht hDl.1 hDl.2 (I.stage _ hli)
    (hearlier l hDl.1 hli) hpat _ _

/-- One set of the extension gives a good model both the table that repairs codes of exams
and the table of sequences of cuts. -/
theorem exists_repair_tables (L : LabelBook c e s.iter T) :
    ∃ U ∈ (M.extend _ hg).carrier, ∀ θ, ∀ a : GoodModel M (trans aleph2In_mem hj) hg θ, U ∈ a.K →
      (∃ U₁ ∈ a.K, ExamTable s.iter.augmentedFamily c.X c.S L.Y U₁) ∧
        ∃ Ξ ∈ a.K, CaptureProjection.CutTable s.iter c.S Ξ := by
  have hjo := isOrdinal_aleph2In.mem hj
  have hjM : j ∈ M.carrier := trans aleph2In_mem hj
  have hv : FixedCounts M.carrier (M.extend _ hg).carrier :=
    ⟨subset_genericExtension _ hg.one_mem, CapturePatterns.noNew hjM true _ hg⟩
  have hstored := L.steps.base.stored (hv.ch c.initial.ch)
  have hsub {i} (hi : i ∈ insert j j) : i ⊆ j :=
    ((s.iter.cutAt hi).ord.subset_iff_eq_or_mem hjo).mpr (ZFSet.mem_insert_iff.mp hi)
  obtain ⟨U₁, hU₁, h₁⟩ := exists_examTable (Y := L.Y) s.iter.augmentedFamily
    (insert_mem s.iter.mem s.iter.mem) L.steps.base L.steps.sections hstored
    (fun i hi y ↦ ((L.steps.kept _ (s.iter.cutAt hi) (hsub hi)).augmented y.property).sections)
    L.plan.alphabets fun i hi ↦ ⟨by
      rw [L.alphabet i (hsub hi) hi]
      exact FreshPool.naturals (L.steps.base.test_sub
        (L.steps.base.frame L.steps.sections).naturals),
      L.steps.pool i (s.iter.cutAt hi) (ZFSet.empty_subset _) (hsub hi)⟩
  obtain ⟨Ξ, hΞ, h₂⟩ := CaptureProjection.exists_cutTable s.iter L.steps.base.mem_S
  refine ⟨_, pair_mem hU₁ hΞ, fun θ a h ↦ ?_⟩
  obtain ⟨h₃, h₄⟩ := a.hK.unpair h
  exact ⟨⟨_, h₃, h₁⟩, _, h₄, h₂⟩

end TopologyByExample.Forcing.CaptureWide
