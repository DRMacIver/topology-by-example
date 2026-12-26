/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.NameSteps
public import TopologyByExample.Forcing.Capture.Signs.Stages.StepNames
public import TopologyByExample.Forcing.Capture.Signs.Small.StagePools
public import TopologyByExample.Forcing.Boolean.Evaluation
public import TopologyByExample.Forcing.Capture.Iteration.Pure.AugmentedFamily
public import TopologyByExample.Forcing.Capture.Signs.Letters.BorelSuccessor
public import TopologyByExample.Forcing.Capture.Iteration.Basic.GuideFormula
public import TopologyByExample.Forcing.Capture.Steps.Wide.StepFormula

/-!
# The label plan of the signed iteration

Suppose that every step of a localized sequence has names for its guides,
for their certificates and for the labels of new variables. One uniform
formula recognizes such names, so they can be chosen for all steps in a
single table of the extension (`exists_names_table`). From the table we
read, in one internal set, all pairs of graphs of names related by the
labels. This gives a plan of projections of labels between all the cuts
(`exists_bookPlan`). It preserves Borel families, and each of its one-step
maps reads the names chosen in the table.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel TreePoset CaptureFormula

/-- The function `v` computes the values under `g` of all the names in its domain. -/
def Evaluates (g v : ZFSet.{u}) : Prop :=
  IsFunction v ∧ ∀ σ ∈ dom v, (∀ τ ∈ dom σ, ∀ p ∈ g, ZFSet.pair τ p ∈ σ →
      τ ∈ dom v ∧ apply v τ ∈ apply v σ) ∧
    ∀ z ∈ apply v σ, ∃ τ ∈ dom v, ∃ p ∈ g, ZFSet.pair τ p ∈ σ ∧ z = apply v τ

/-- One formula recognises the evaluations. -/
theorem uniform_evaluates : Uniform.{u} fun _ _ ρ ↦ Evaluates (ρ 0) (ρ 1) := by
  unfold Evaluates
  uform_auto

variable {G : Set ZFSet.{u}} {g v σ T : ZFSet.{u}}

/-- The recursion determines the values. -/
theorem Evaluates.eq (h : Evaluates g v) (hg : ∀ p, p ∈ g ↔ p ∈ G) (hs : σ ∈ dom v) :
    apply v σ = val G σ := by
  induction hr : σ.rank using WellFoundedLT.induction generalizing σ with
  | ind α ih =>
    obtain ⟨hc, hv⟩ := h.2 σ hs
    ext z
    rw [mem_val]
    constructor
    · intro hz
      obtain ⟨τ, ht, p, hp, hτ, rfl⟩ := hv z hz
      exact ⟨τ, p, hτ, (hg p).mp hp,
        (ih _ (hr ▸ rank_lt_of_mem_dom (mem_dom.mpr ⟨p, hτ⟩)) ht rfl).symm⟩
    rintro ⟨τ, p, hτ, hp, rfl⟩
    have hd := mem_dom.mpr ⟨p, hτ⟩
    obtain ⟨ht, hz⟩ := hc τ hd p ((hg p).mpr hp) hτ
    rwa [← ih _ (hr ▸ rank_lt_of_mem_dom hd) ht rfl]

/-- Evaluation of all the names in a transitive set belongs to the extension. -/
theorem ForcingPoset.exists_evaluates {V : Set ZFSet.{u}} [TransitiveModel V]
    (P : ForcingPoset V) (hT : T ∈ V) (ht : T.IsTransitive) (hg : IsGeneric P G) :
    ∃ v ∈ genericExtension V P.P G, Evaluates (genericSet P G) v ∧
      ∀ σ ∈ T, IsName P.P σ → σ ∈ dom v := by
  let v := (P.evaluation hT).eval hg
  have hm {σ x} : ZFSet.pair σ x ∈ v ↔ σ ∈ T ∧ IsName P.P σ ∧ val G σ = x :=
    P.pair_mem_evaluation hT hg
  have hd {σ} : σ ∈ dom v ↔ σ ∈ T ∧ IsName P.P σ := mem_dom.trans
    ⟨fun ⟨_, h⟩ ↦ ⟨(hm.mp h).1, (hm.mp h).2.1⟩, fun h ↦ ⟨_, hm.mpr ⟨h.1, h.2, rfl⟩⟩⟩
  have he {σ} (h : σ ∈ dom v) : apply v σ = val G σ :=
    P.apply_evaluation hT hg (hd.mp h).1 (hd.mp h).2
  have hc {σ τ p} (h : σ ∈ dom v) (hp : ZFSet.pair τ p ∈ σ) : τ ∈ dom v := by
    obtain ⟨hs, hn⟩ := hd.mp h
    have h1 : ({τ} : ZFSet.{u}) ∈ ZFSet.pair τ p := ZFSet.mem_pair.mpr (.inl rfl)
    exact hd.mpr ⟨ht _ (ht _ (ht _ hs hp) h1) (ZFSet.mem_singleton.mpr rfl),
      (hn.of_pair_mem hp).1⟩
  refine ⟨v, (P.evaluation hT).eval_mem hg, ⟨P.evaluation_func hT hg, fun σ hs ↦ ⟨?_, ?_⟩⟩,
    fun σ hs hn ↦ hd.mpr ⟨hs, hn⟩⟩
  · intro τ _ p hp hτ
    have h := hc hs hτ
    rw [he h, he hs]
    exact ⟨h, mem_val.mpr ⟨τ, p, hτ, (mem_genericSet hg.subset).mp hp, rfl⟩⟩
  intro z hz
  rw [he hs] at hz
  obtain ⟨τ, p, hτ, hp, rfl⟩ := mem_val.mp hz
  exact ⟨τ, hc hs hτ, p, (mem_genericSet hg.subset).mpr hp, hτ, (he (hc hs hτ)).symm⟩

end TopologyByExample.Forcing

namespace TopologyByExample.Forcing.CaptureIteration.Plan

open TransitiveModel TreePoset CaptureFormula CapturePatterns CaptureEvents
open ForcingPoset ForcingPoset.ElementName

/-- The sets `apply S d` cover an order of sets, as a statement about `S`. -/
def CoverTest (V : Set ZFSet.{u}) (D S : ZFSet.{u}) : Prop :=
  ∃ A ∈ V, Carrier V D S A ∧ (∃ o ∈ A, ∀ p ∈ A, p ⊆ o) ∧ (∀ p ∈ A, ∃ x ∈ p, x = x) ∧
    ∀ d ∈ D, ∀ p ∈ apply S d, ∀ q ∈ apply S d, p ∩ q ∈ apply S d

/-- One formula recognises the families covering an order of sets. -/
theorem uniform_coverTest : Uniform.{u} fun V _ ρ ↦ CoverTest V (ρ 0) (ρ 1) := by
  unfold CoverTest
  uform_auto [uniform_carrier]

/-- The test recovers the order from the family. -/
theorem coverTest_iff {V : Set ZFSet.{u}} [TransitiveModel V] {D S : ZFSet.{u}} (hd : D ∈ V)
    (hs : S ∈ V) : CoverTest V D S ↔ ∃ Q : ForcingPoset V, GuideCover Q D S := by
  constructor
  · rintro ⟨A, hA, hc, ⟨o, ho, ht⟩, hn, hm⟩
    have hv {d p} (h : d ∈ D) (hp : p ∈ apply S d) : p ∈ V :=
      trans (apply_mem hs (trans hd h)) hp
    refine ⟨ofInclusion hA ho ht, ofInclusion_sets fun p hp ↦ ?_, fun d h p hp ↦ ?_,
      fun d p q h hp hq ↦ hm d h p hp q hq, fun p hp ↦ (hc p (trans hA hp)).mp hp⟩
    · obtain ⟨x, hx, -⟩ := hn p hp
      exact ⟨x, hx⟩
    exact (hc p (hv h hp)).mpr ⟨d, h, hp⟩
  rintro ⟨Q, h⟩
  refine ⟨Q.P, Q.P_mem, (h.carrier Q.P_mem).mpr rfl, ⟨Q.one, Q.one_mem_P, fun p hp ↦
    h.order.subset (Q.le_one p hp)⟩, fun p hp ↦ ?_, fun d hd p hp q hq ↦ h.meet hd hp hq⟩
  obtain ⟨x, hx⟩ := h.order.nonempty hp
  exact ⟨x, hx, rfl⟩

/-- The choice of a label, with its arguments in the usual order. -/
theorem uniform_selectedLabel : Uniform.{u} fun V _ ρ ↦ SelectedLabel V (ρ 0) (ρ 1) (ρ 2)
    (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 11) (ρ 12) (ρ 13) (ρ 14) :=
  selectedLabel_formula.reindex fun n ↦ Nat.casesOn (motive := fun _ ↦ ℕ) n 14 id

/-- The label selected for the graph `A` at a generic `x` of the augmented order is the
value of the graph `B`. All arguments except `x` are ground sets. -/
def ReadsGerm (V : Set ZFSet.{u}) (x W Z X A B i Ω Θ P R Y T T' : ZFSet.{u}) : Prop :=
  ∃ v ∈ V, Evaluates (dom x) v ∧ W ∈ dom v ∧ Z ∈ dom v ∧ (∀ a ∈ Θ, apply X a ∈ dom v) ∧
    ∃ z ∈ T', (∃ p ∈ x, ZFSet.pair p z ∈ B) ∧
      SelectedLabel V Ω (apply v W) P R Y X v (dom x) (ZFSet.sUnion (ran x)) i T T'
        (apply v Z) A z

/-- One formula reads the chosen label. -/
theorem uniform_readsGerm : Uniform.{u} fun V _ ρ ↦ ReadsGerm V (ρ 0) (ρ 1) (ρ 2) (ρ 3)
    (ρ 4) (ρ 5) (ρ 6) (ρ 7) (ρ 8) (ρ 9) (ρ 10) (ρ 11) (ρ 12) (ρ 13) := by
  unfold ReadsGerm
  uform_auto [uniform_evaluates, uniform_selectedLabel]

/-- Only the values of the evaluation at entries of conditions matter. -/
theorem SelectedLabel.congr {V : Set ZFSet.{u}} {I W P R Y X D D' L s j T T' Z E z : ZFSet.{u}}
    (he : ∀ p ∈ P, j ∈ dom p →
      apply D (apply X (apply p j)) = apply D' (apply X (apply p j)))
    (h : SelectedLabel V I W P R Y X D L s j T T' Z E z) :
    SelectedLabel V I W P R Y X D' L s j T T' Z E z := by
  obtain ⟨hz, k, hk, hs, y, hy, hys, ht, F, hF, ⟨h₁, h₂⟩, hl⟩ := h
  refine ⟨hz, k, hk, hs, y, hy, hys, ht, F, hF, ⟨h₁, fun k hk q hq t ht ↦ ?_⟩, hl⟩
  refine (h₂ k hk q hq t ht).trans (exists_congr fun p ↦ and_congr_right fun hp ↦
    and_congr_right fun _ ↦ and_congr_right fun _ ↦ forall_congr' fun hj ↦ ?_)
  rw [he p hp hj]

namespace GuideLink

variable {M : CTM.{u}} {wide : Bool} {C : Plan M.carrier wide} {G H : Set ZFSet.{u}}
  {j f X T T' A B : ZFSet.{u}} {I : C.Iter f (insert j j)} {W : I.prev.poset.Name}
  (L : GuideLink I W X) (Z : I.prev.poset.Name) (hg : IsGeneric I.prev.poset G)
  (hh : IsGeneric (C.sys.tail I.prev.mem) H)
  (hx : IsGeneric I.prev.augmented (joint G H))

include hg hh hx in
/-- The first coordinates of a product generic. -/
private theorem dom_joint : dom (genericSet I.prev.augmented (joint G H)) =
    genericSet I.prev.poset G := by
  ext p
  rw [mem_dom, mem_genericSet hg.subset]
  simp only [mem_genericSet hx.subset, mem_joint]
  exact ⟨fun ⟨_, h, _⟩ ↦ h, fun h ↦ ⟨_, h, hh.one_mem⟩⟩

include hg hx in
/-- The second coordinates of a product generic determine the total pattern. -/
private theorem ran_joint : ZFSet.sUnion (ran (genericSet I.prev.augmented (joint G H))) =
    System.total hh := by
  ext s
  rw [System.mem_total, ZFSet.mem_sUnion]
  refine exists_congr fun p ↦ and_congr_left fun _ ↦ ?_
  rw [mem_ran]
  simp only [mem_genericSet hx.subset, mem_joint]
  exact ⟨fun ⟨_, _, h⟩ ↦ h, fun h ↦ ⟨_, hg.one_mem, h⟩⟩

/-- The uniform test says that the value of `B` is the label chosen for `A`. -/
theorem readsGerm_iff : ReadsGerm (M.extend _ hx).carrier
      (genericSet I.prev.augmented (joint G H)) W.code Z.code X A B j C.indices
      (entries M.carrier wide) I.poset.P I.poset.le (C.tails (insert j j)) T T' ↔
    ∃ z ∈ T', Happens B (joint G H) z ∧ L.Choice Z hg hh hx T T' A z := by
  have hX := L.table.names.mem
  have hsub := left_sub (P := I.prev.poset) hg hh hx
  have hent (p) (hp : p ∈ I.poset.P) (hj : j ∈ dom p) :
      apply p j ∈ entries M.carrier wide := (I.mem_iff.mp hp).entry hj
  have hread (a) (ha : a ∈ entries M.carrier wide) :
      apply ((L.reader).eval hg) (apply X a) = val G (apply X a) :=
    I.prev.poset.read_table hX hg (trans (entries_mem wide) ha) (L.table.names.name ha).isName
  unfold ReadsGerm
  rw [dom_joint (I := I) hg hh hx, ran_joint (I := I) hg hh hx]
  have hp (z) : (∃ p ∈ genericSet I.prev.augmented (joint G H), ZFSet.pair p z ∈ B) ↔
      Happens B (joint G H) z :=
    exists_congr fun _ ↦ and_congr_left fun _ ↦ mem_genericSet hx.subset
  constructor
  · rintro ⟨v, -, hv, hW, hZ, hE, z, hz, hb, hs⟩
    have he {σ} (h : σ ∈ dom v) := hv.eq (fun p ↦ mem_genericSet hg.subset) h
    rw [he hW, he hZ] at hs
    exact ⟨z, hz, (hp z).mp hb, hs.congr fun p hp hj ↦
      (he (hE _ (hent p hp hj))).trans (hread _ (hent p hp hj)).symm⟩
  rintro ⟨z, hz, hb, hs⟩
  obtain ⟨F, -, D, hD, hF, hF'⟩ := exists_selector_in_model (entries_mem wide)
    (show Definable2 M.carrier fun a y ↦ y = apply X a from
      DefinablePred.eq' (.var 1) (FormulaMeta.defTerm_apply (.const hX) (.var 0)))
    fun a ha ↦ ⟨_, apply_mem hX (trans (entries_mem wide) ha), rfl⟩
  let U := insert W.code (insert Z.code D)
  obtain ⟨v, hvm, hv, hd⟩ := I.prev.poset.exists_evaluates (T := tc U)
    (tc_mem (insert_mem W.mem (insert_mem Z.mem hD))) (isTransitive_tc _) hg
  have hW := hd _ (subset_tc _ (ZFSet.mem_insert _ _)) W.isName
  have hZ := hd _ (subset_tc _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _))) Z.isName
  have hE (a) (ha : a ∈ entries M.carrier wide) : apply X a ∈ dom v :=
    hd _ (subset_tc _ (ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _
      (hF' a ha ▸ apply_mem_codomain hF ha)))) (L.table.names.name ha).isName
  have he {σ} (h : σ ∈ dom v) := hv.eq (fun p ↦ mem_genericSet hg.subset) h
  refine ⟨v, hsub hvm, hv, hW, hZ, hE, z, hz, (hp z).mpr hb, ?_⟩
  rw [he hW, he hZ]
  exact hs.congr fun p hp hj ↦ (hread _ (hent p hp hj)).trans (he (hE _ (hent p hp hj))).symm

end GuideLink

section Names

variable {M : CTM.{u}} {C : Plan M.carrier true} {f δ : ZFSet.{u}}
  {Φ : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) → Prop}

/-- The environment of a step: the certificates, the labels, the guides and parameters. -/
abbrev stepEnv (R Z W : ZFSet.{u}) (π : ℕ → ZFSet.{u}) : ℕ → ZFSet.{u} :=
  envCons R (envCons Z (envCons W π))

/-- The conditions through a cut, as a term. -/
theorem pool_term {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm M.carrier t) :
    DefTerm M.carrier fun ρ ↦ C.pool (t ρ) :=
  DefTerm.substitute (t := fun ρ ↦ C.pool (ρ 0))
    ⟨fun _ h ↦ C.pool_mem (h 0), C.pool_def.of_iff fun _ _ ↦ Iff.rfl⟩ (.last ht)

/-- The comparison at a cut, as a term. -/
theorem rel_term (hf : f ∈ M.carrier) {t : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ht : DefTerm M.carrier t) : DefTerm M.carrier fun ρ ↦ C.rel f (t ρ) :=
  DefTerm.substitute (t := fun ρ ↦ C.rel (ρ 0) (ρ 1))
    ⟨fun _ h ↦ C.rel_mem (h 0) (h 1), C.rel_def.of_iff fun _ _ ↦ Iff.rfl⟩
    (.cons (.const hf) (.last ht))

/-- The next cut is still in the closed interval. -/
theorem Iter.succ_mem {i : ZFSet.{u}} (K : C.Iter f δ) (hi : i ∈ δ) :
    insert i i ∈ insert δ δ := by
  have ho := K.ord.mem hi
  have hs : insert i i ⊆ δ := fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hi)
    fun h ↦ K.ord.isTransitive _ hi h
  exact ((ZFSet.isOrdinal_succ ho).eq_or_mem_of_subset K.ord hs).elim
    (fun h ↦ h ▸ ZFSet.mem_insert _ _) (ZFSet.mem_insert_of_mem _)

/-- The test for one step, with the indices of the guides as a further parameter. -/
private theorem uniform_step (hΦ : Uniform Φ) : Uniform.{u} fun V _ σ ↦
    CoverTest V (σ 3) (σ 2) ∧ Φ V (stepEnv (σ 0) (σ 1) (σ 2) fun n ↦ σ (n + 4)) := by
  let τ : ℕ → ℕ
    | 0 => 0
    | 1 => 1
    | 2 => 2
    | n + 3 => n + 4
  refine (show Uniform.{u} fun V _ σ ↦ CoverTest V (σ 3) (σ 2) by
    uform_auto [uniform_coverTest]).and ((hΦ.reindex τ).of_iff fun V _ σ _ ↦ ?_)
  have h : σ ∘ τ = stepEnv (σ 0) (σ 1) (σ 2) fun n ↦ σ (n + 4) := by
    funext n
    rcases n with _ | _ | _ | n <;> rfl
  exact h ▸ Iff.rfl

/-- Names which pass the uniform test `Φ` can be chosen at all coordinates at once. -/
theorem Iter.exists_step_table (K : C.Iter f δ) (hΦ : Uniform Φ) {π : ℕ → ZFSet.{u} → ZFSet.{u}}
    (hπ : ∀ n, DefTerm M.carrier fun ρ ↦ π n (ρ 0))
    (h : ∀ i ∈ δ, ∀ J : C.Iter f (insert i i), ∃ W R Z : J.prev.poset.Name,
      (∃ X, GuideLink J W X) ∧ ∀ G, ∀ hg : IsGeneric J.prev.poset G,
        Φ (M.extend _ hg).carrier (stepEnv (R.eval hg) (Z.eval hg) (W.eval hg) fun n ↦ π n i)) :
    ∃ T ∈ M.carrier, ∀ i ∈ δ, ∀ J : C.Iter f (insert i i), ∃ W R Z : J.prev.poset.Name, ∃ X,
      apply T i = ZFSet.pair W.code (ZFSet.pair R.code (ZFSet.pair Z.code X)) ∧
      GuideLink J W X ∧ ∀ G, ∀ hg : IsGeneric J.prev.poset G,
        Φ (M.extend _ hg).carrier (stepEnv (R.eval hg) (Z.eval hg) (W.eval hg) fun n ↦ π n i) := by
  let hΨ := uniform_step hΦ
  let Ω := aleph1In M.carrier
  have hΩ : Ω ∈ M.carrier := aleph1In_mem
  let ν (i : ZFSet.{u}) : ℕ → ZFSet.{u} := envCons (check ∅ Ω) fun n ↦ check ∅ (π n i)
  let N (i W R Z X : ZFSet.{u}) : Prop :=
    IsName (C.pool i) W ∧ IsName (C.pool i) R ∧ IsName (C.pool i) Z ∧
      TableCode M.carrier ∅ (C.pool i) (C.rel f i) W Ω Ω X ∧
      apply f i = row M.carrier (C.pool i) (C.rel f i) X true ∧
      hΨ.Forced M.carrier (C.pool i) (C.rel f i) ∅ (stepEnv R Z W (ν i))
  have hπm (n) {i} (hi : i ∈ M.carrier) : π n i ∈ M.carrier := (hπ n).mem (fun _ ↦ i) fun _ ↦ hi
  have h0 : (∅ : ZFSet.{u}) ∈ M.carrier := empty_mem _
  have key {i} (hi : i ∈ M.carrier) (J : C.Iter f (insert i i)) (W R Z : J.prev.poset.Name) {X}
      (hx : X ∈ M.carrier) : N i W.code R.code Z.code X ↔ GuideLink J W X ∧
        ∀ G, ∀ hg : IsGeneric J.prev.poset G, Φ (M.extend _ hg).carrier
          (stepEnv (R.eval hg) (Z.eval hg) (W.eval hg) fun n ↦ π n i) := by
    let P := J.prev.poset
    have hm : ∀ n, stepEnv R.code Z.code W.code (ν i) n ∈ M.carrier := by
      rintro (_ | _ | _ | _ | n)
      exacts [R.mem, Z.mem, W.mem, check_mem P.one_mem hΩ, check_mem P.one_mem (hπm n hi)]
    have hn : ∀ n, IsName P.P (stepEnv R.code Z.code W.code (ν i) n) := by
      rintro (_ | _ | _ | _ | n)
      exacts [R.isName, Z.isName, W.isName, isName_check P.one_mem_P _,
        isName_check P.one_mem_P _]
    have ht := tableCode_iff W hΩ hΩ hx
    have hf : hΨ.Forced M.carrier P.P P.le P.one (stepEnv R.code Z.code W.code (ν i)) ↔
        ∀ G, ∀ hg : IsGeneric P G, (∃ Q : ForcingPoset (M.extend _ hg).carrier,
          GuideCover Q Ω (W.eval hg)) ∧ Φ (M.extend _ hg).carrier
            (stepEnv (R.eval hg) (Z.eval hg) (W.eval hg) fun n ↦ π n i) := by
      refine (hΨ.forced_top_iff hm hn).trans (forall₂_congr fun G hg ↦ ?_)
      have hc (x) : val G (check ∅ x) = x := val_check hg.one_mem x
      change CoverTest _ (val G (check ∅ Ω)) (W.eval hg) ∧
        Φ _ (stepEnv (R.eval hg) (Z.eval hg) (W.eval hg) fun n ↦ val G (check ∅ (π n i))) ↔ _
      simp only [hc]
      rw [coverTest_iff (V := (M.extend _ hg).carrier)
        (subset_genericExtension _ hg.one_mem hΩ) (W.mem_extend hg)]
    constructor
    · rintro ⟨-, -, -, h₁, h₂, h₃⟩
      have h₃ := hf.mp h₃
      exact ⟨⟨⟨ht.mp h₁, fun G hg ↦ (h₃ G hg).1⟩, h₂⟩, fun G hg ↦ (h₃ G hg).2⟩
    rintro ⟨h₁, h₂⟩
    exact ⟨W.isName, R.isName, Z.isName, ht.mpr h₁.table.table, h₁.eq,
      hf.mpr fun G hg ↦ ⟨h₁.table.covers G hg, h₂ G hg⟩⟩
  have hN : DefinablePred M.carrier fun ρ ↦ N (ρ 4) (ρ 3) (ρ 2) (ρ 1) (ρ 0) := by
    have hP := pool_term (C := C) (.var 4 : DefTerm M.carrier fun ρ ↦ ρ 4)
    have hL := rel_term (C := C) K.book (.var 4 : DefTerm M.carrier fun ρ ↦ ρ 4)
    have hname (k : ℕ) : DefinablePred M.carrier fun ρ ↦ IsName (C.pool (ρ 4)) (ρ k) :=
      (DefinablePred.isName 0 1).substitute (.cons hP (.last (.var k)))
    refine (hname 3).and ((hname 2).and ((hname 1).and (.and ?_ (.and ?_ ?_))))
    · exact (tableCode_def h0).substitute (.cons hP (.cons hL (.cons (.var 3)
        (.cons (.const hΩ) (.cons (.const hΩ) (.last (.var 0)))))))
    · exact .eq' (FormulaMeta.defTerm_apply (.const K.book) (.var 4))
        (((row_term true).defTerm _).substitute (.cons hP (.cons hL (.last (.var 0)))))
    refine hΨ.forced_def hP hL (.const h0) (.cons (.var 2) (.cons (.var 1) (.cons (.var 3)
      (.cons (.const (check_mem h0 hΩ)) fun n ↦ FormulaMeta.defTerm_check h0
        ((hπ n).substitute (.last (.var 4)))))))
  obtain ⟨T, hT, -, -, -, ht⟩ := exists_selector_in_model K.mem
    (R := fun i t ↦ ∃ W ∈ M.carrier, ∃ R ∈ M.carrier, ∃ Z ∈ M.carrier, ∃ X ∈ M.carrier,
      t = ZFSet.pair W (ZFSet.pair R (ZFSet.pair Z X)) ∧ N i W R Z X)
    (.ex' (.ex' (.ex' (.ex' (.and (.eq' (.var 5) (.pair (.var 3) (.pair (.var 2) (.pair (.var 1)
      (.var 0))))) hN))))) fun i hi ↦ by
        obtain ⟨W, R, Z, ⟨X, hl⟩, hs⟩ := h i hi (K.cutAt (K.succ_mem hi))
        have hx := hl.table.names.mem
        exact ⟨_, pair_mem W.mem (pair_mem R.mem (pair_mem Z.mem hx)), _, W.mem, _, R.mem,
          _, Z.mem, _, hx, rfl, (key (trans K.mem hi) _ W R Z hx).mpr ⟨hl, hs⟩⟩
  refine ⟨T, hT, fun i hi J ↦ ?_⟩
  obtain ⟨W, hW, R, hR, Z, hZ, X, hX, he, hn⟩ := ht i hi
  let w : J.prev.poset.Name := ⟨W, hW, hn.1⟩
  let r : J.prev.poset.Name := ⟨R, hR, hn.2.1⟩
  let z : J.prev.poset.Name := ⟨Z, hZ, hn.2.2.1⟩
  exact ⟨w, r, z, X, he, (key (trans K.mem hi) J w r z hX).mp hn⟩

end Names

section Germs

variable {M : CTM.{u}} {C : Plan M.carrier true} {f δ Y T i A B : ZFSet.{u}}

/-- The set `A` is the graph of a name for a member of `apply Y i` at the cut `i`. -/
def GraphAt (C : Plan M.carrier true) (f Y i A : ZFSet.{u}) : Prop :=
  (∀ z ∈ A, ∃ p ∈ C.augmentedP i, ∃ t ∈ apply Y i, z = ZFSet.pair p t) ∧
    (∀ p ∈ C.augmentedP i, ∀ q ∈ C.augmentedP i, ∀ t ∈ apply Y i,
      C.AugLe f i q p → At A p t → At A q t) ∧
    (∀ p ∈ C.augmentedP i, ∃ q ∈ C.augmentedP i, C.AugLe f i q p ∧ ∃ t ∈ apply Y i, At A q t) ∧
    ∀ p ∈ C.augmentedP i, ∀ t ∈ apply Y i, ∀ r ∈ apply Y i, At A p t → At A p r → t = r

/-- The test for graphs is definable in the cut and the graph. -/
theorem graphAt_def (hf : f ∈ M.carrier) (hy : Y ∈ M.carrier) :
    Definable2 M.carrier (GraphAt C f Y) := by
  unfold GraphAt
  zfdef [C.augmentedP_def, C.augmentedP_internal, apply_def (V := M.carrier),
    apply_internal (V := M.carrier), C.augLe_def hf, def_at]

/-- At an actual cut the test recognises the graphs of names. -/
theorem graphAt_iff (I : C.Iter f i) (hy : Y ∈ M.carrier) (ha : A ∈ M.carrier) :
    GraphAt C f Y i A ↔ ∃ a : I.augmented.ElementName (apply Y i), a.Realizes A := by
  rw [← ElementName.graph_iff (apply_mem hy I.mem)]
  unfold GraphAt
  simp only [I.augLe_iff]
  constructor
  · rintro ⟨hs, hd, he, hu⟩
    have hsub : A ⊆ ZFSet.prod I.augmented.P (apply Y i) :=
      fun z hz ↦ ZFSet.mem_prod.mpr (hs z hz)
    exact ⟨⟨ha, hsub, fun _ _ _ h he ↦ hd _ h.mem_right _ h.mem_left _
      (ZFSet.pair_mem_prod.mp (hsub he)).2 h he⟩, he, hu⟩
  rintro ⟨hc, he, hu⟩
  exact ⟨fun _ h ↦ ZFSet.mem_prod.mp (hc.sub h), fun _ _ _ _ _ _ h ↦ hc.down h, he, hu⟩

/-- The augmented order at `i` forces the value of `B` to be the label chosen for `A`. -/
def Iter.GermPair (K : C.Iter f δ) (Y i W Z X A B : ZFSet.{u}) : Prop :=
  ∃ P ∈ M.carrier, ∃ l ∈ M.carrier, (∃ hi : i ∈ insert δ δ,
      P = (K.cutAt hi).augmented.P ∧ l = (K.cutAt hi).augmented.le) ∧
    ∃ g ∈ M.carrier, GenericGraph M.carrier (ZFSet.pair ∅ ∅) P g ∧
      uniform_readsGerm.Forced M.carrier P l (ZFSet.pair ∅ ∅)
        (envCons g fun n ↦ check (ZFSet.pair ∅ ∅) (envOfList [W, Z, X, A, B, i,
          aleph1In M.carrier, entries M.carrier true, C.pool (insert i i),
          C.rel f (insert i i), C.tails (insert i i), apply Y (insert i i), apply Y i] n))

/-- The relation on graphs is definable in all its arguments. -/
theorem Iter.germPair_def (K : C.Iter f δ) (hy : Y ∈ M.carrier) :
    DefinablePred M.carrier fun ρ ↦ K.GermPair Y (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) := by
  have ho : ZFSet.pair ∅ ∅ ∈ M.carrier := pair_mem (empty_mem _) (empty_mem _)
  have hi : DefTerm M.carrier fun ρ : ℕ → ZFSet.{u} ↦ ρ 3 := .var 3
  have hs : DefTerm M.carrier fun ρ : ℕ → ZFSet.{u} ↦ insert (ρ 3) (ρ 3) :=
    FormulaMeta.defTerm_insert hi hi
  have ht : DefTerm M.carrier fun ρ : ℕ → ZFSet.{u} ↦ C.tails (insert (ρ 3) (ρ 3)) :=
    DefTerm.substitute (t := fun ρ ↦ C.tails (ρ 0))
      ⟨fun _ h ↦ C.tails_internal _ (h 0), C.tails_def.of_iff fun _ _ ↦ Iff.rfl⟩ (.last hs)
  refine .ex' (.ex' (.and (K.augmented_graph.substitute (.cons (.var 2) (.cons (.var 1)
    (.last (.var 0))))) (.ex' (.and ((genericGraph_def ho).substitute (.cons (.var 2)
      (.last (.var 0)))) (uniform_readsGerm.forced_def (.var 2) (.var 1) (.const ho)
        (.cons (.var 0) fun n ↦ FormulaMeta.defTerm_check ho ?_))))))
  match n with
  | 0 => exact .var 4
  | 1 => exact .var 5
  | 2 => exact .var 6
  | 3 => exact .var 7
  | 4 => exact .var 8
  | 5 => exact hi
  | 6 => exact .const aleph1In_mem
  | 7 => exact .const (entries_mem true)
  | 8 => exact pool_term hs
  | 9 => exact rel_term K.book hs
  | 10 => exact ht
  | 11 => exact FormulaMeta.defTerm_apply (.const hy) hs
  | 12 => exact FormulaMeta.defTerm_apply (.const hy) hi
  | n + 13 => exact .const (empty_mem _)

/-- The relation on graphs has its intended meaning at every generic. -/
theorem GuideLink.germPair_iff (K : C.Iter f δ) (hy : Y ∈ M.carrier) (hi : i ∈ δ)
    {J : C.Iter f (insert i i)} {W : J.prev.poset.Name} {X : ZFSet.{u}} (L : GuideLink J W X)
    (Z : J.prev.poset.Name) (hA : A ∈ M.carrier) (hB : B ∈ M.carrier) :
    K.GermPair Y i W.code Z.code X A B ↔ ∀ G, ∀ hg : IsGeneric J.prev.poset G,
      ∀ H, ∀ hh : IsGeneric (C.sys.tail J.prev.mem) H,
        ∀ hx : IsGeneric J.prev.augmented (joint G H), ∃ z ∈ apply Y i,
          Happens B (joint G H) z ∧
            L.Choice Z hg hh hx (apply Y (insert i i)) (apply Y i) A z := by
  let P := J.prev.augmented
  let l : List ZFSet.{u} := [W.code, Z.code, X, A, B, i, aleph1In M.carrier,
    entries M.carrier true, C.pool (insert i i), C.rel f (insert i i), C.tails (insert i i),
    apply Y (insert i i), apply Y i]
  have hl : ∀ x ∈ l, x ∈ M.carrier := by
    have hm := J.prev.mem
    simp only [l, List.forall_mem_cons, List.not_mem_nil, IsEmpty.forall_iff, implies_true,
      and_true]
    exact ⟨W.mem, Z.mem, L.table.names.mem, hA, hB, hm, aleph1In_mem, entries_mem true,
      C.pool_mem J.mem, C.rel_mem J.book J.mem, C.tails_internal _ J.mem, apply_mem hy J.mem,
      apply_mem hy hm⟩
  have hl' (n) : envOfList l n ∈ M.carrier := by
    rw [envOfList, List.getD_eq_getElem?_getD]
    rcases h : l[n]? with _ | x
    · exact empty_mem _
    exact hl x (List.mem_of_getElem? h)
  have hm : ∀ n, envCons (gDot P.P P.one) (fun n ↦ check P.one (envOfList l n)) n ∈ M.carrier
    | 0 => gDot_mem P
    | n + 1 => check_mem P.one_mem (hl' n)
  have hn : ∀ n, IsName P.P (envCons (gDot P.P P.one) (fun n ↦ check P.one (envOfList l n)) n)
    | 0 => isName_gDot P.one_mem_P
    | n + 1 => isName_check P.one_mem_P _
  have hf : uniform_readsGerm.Forced M.carrier P.P P.le P.one
      (envCons (gDot P.P P.one) fun n ↦ check P.one (envOfList l n)) ↔
      ∀ N, ∀ hx : IsGeneric P N, ReadsGerm (M.extend _ hx).carrier (genericSet P N) W.code Z.code
        X A B i C.indices (entries M.carrier true) J.poset.P J.poset.le (C.tails (insert i i))
        (apply Y (insert i i)) (apply Y i) := by
    refine (uniform_readsGerm.forced_top_iff hm hn).trans (forall₂_congr fun N hx ↦ ?_)
    have hc (x) : val N (check P.one x) = x := val_check hx.one_mem x
    simp only [Function.comp_def, envCons, hc, val_gDot hx.toIsFilter]
    exact Iff.rfl
  have hK : K.GermPair Y i W.code Z.code X A B ↔ uniform_readsGerm.Forced M.carrier P.P P.le P.one
      (envCons (gDot P.P P.one) fun n ↦ check P.one (envOfList l n)) := by
    constructor
    · rintro ⟨_, -, _, -, ⟨_, rfl, rfl⟩, g, hg, hgg, h⟩
      rwa [(genericGraph_iff (P := P) hg).mp hgg] at h
    exact fun h ↦ ⟨_, P.P_mem, _, P.le_mem, ⟨ZFSet.mem_insert_of_mem _ hi, rfl, rfl⟩, _,
      gDot_mem P, (genericGraph_iff (P := P) (gDot_mem P)).mpr rfl, h⟩
  rw [hK, hf]
  constructor
  · intro h G hg H hh hx
    exact (L.readsGerm_iff Z hg hh hx).mp (h _ hx)
  intro h N hx
  obtain ⟨G, H, hg, hh, rfl⟩ := split_generic hx
  exact (L.readsGerm_iff Z hg hh hx).mpr (h G hg H hh hx)

/-- The pairs of graphs related by the chosen names, for all steps at once. -/
theorem Iter.exists_germ_table (K : C.Iter f δ) (hy : Y ∈ M.carrier) (hT : T ∈ M.carrier) :
    ∃ E ∈ M.carrier, ∀ i ∈ δ, ∀ J : C.Iter f (insert i i), ∀ W R Z : J.prev.poset.Name, ∀ X,
      apply T i = ZFSet.pair W.code (ZFSet.pair R.code (ZFSet.pair Z.code X)) →
      ∀ L : GuideLink J W X, ∀ A B, ZFSet.pair A B ∈ apply E i ↔
        (∃ a : J.augmented.ElementName (apply Y (insert i i)), a.Realizes A) ∧
        (∃ b : J.prev.augmented.ElementName (apply Y i), b.Realizes B) ∧
        ∀ G, ∀ hg : IsGeneric J.prev.poset G, ∀ H, ∀ hh : IsGeneric (C.sys.tail J.prev.mem) H,
          ∀ hx : IsGeneric J.prev.augmented (joint G H), ∃ z ∈ apply Y i,
            Happens B (joint G H) z ∧
              L.Choice Z hg hh hx (apply Y (insert i i)) (apply Y i) A z := by
  let D (i A B : ZFSet.{u}) : Prop := GraphAt C f Y (insert i i) A ∧ GraphAt C f Y i B ∧
    ∃ W ∈ M.carrier, ∃ R ∈ M.carrier, ∃ Z ∈ M.carrier, ∃ X ∈ M.carrier,
      apply T i = ZFSet.pair W (ZFSet.pair R (ZFSet.pair Z X)) ∧ K.GermPair Y i W Z X A B
  have hD : DefinablePred M.carrier fun ρ ↦ D (ρ 0) (ρ 1) (ρ 2) := by
    have hg := graphAt_def (C := C) K.book hy
    refine .and (hg.app (FormulaMeta.defTerm_insert (.var 0) (.var 0)) (.var 1))
      (.and (hg.app (.var 0) (.var 2)) (.ex' (.ex' (.ex' (.ex' (.and
        (.eq' (FormulaMeta.defTerm_apply (.const hT) (.var 4))
          (.pair (.var 3) (.pair (.var 2) (.pair (.var 1) (.var 0)))))
        ((K.germPair_def hy).substitute (.cons (.var 4) (.cons (.var 3) (.cons (.var 1)
          (.cons (.var 0) (.cons (.var 5) (.last (.var 6))))))))))))))
  have hR : Definable2 M.carrier fun i e ↦ ∀ z ∈ M.carrier, z ∈ e ↔
      ∃ A ∈ M.carrier, ∃ B ∈ M.carrier, z = ZFSet.pair A B ∧ D i A B :=
    .all' (.iff (.mem' (.var 0) (.var 2)) (.ex' (.ex' (.and (.eq' (.var 2)
      (.pair (.var 1) (.var 0))) (hD.substitute (.cons (.var 3) (.cons (.var 1)
        (.last (.var 0)))))))))
  obtain ⟨E, hE, -, -, -, h⟩ := exists_selector_in_model K.mem hR fun i hi ↦ by
    have J := K.cutAt (K.succ_mem hi)
    have hm := J.prev.mem
    refine ⟨ZFSet.pairSep (D i) (graphs J.augmented (apply Y (insert i i)))
      (graphs J.prev.augmented (apply Y i)), pairSep_mem (show Definable2 M.carrier (D i) from
        hD.substitute (.cons (.const hm) (.cons (.var 0) (.last (.var 1)))))
          (graphs_mem _ (apply_mem hy J.mem)) (graphs_mem _ (apply_mem hy hm)),
      fun z _ ↦ ZFSet.mem_pairSep.trans ?_⟩
    constructor
    · rintro ⟨A, hA, B, hB, he, h⟩
      exact ⟨A, trans (graphs_mem _ (apply_mem hy J.mem)) hA, B,
        trans (graphs_mem _ (apply_mem hy hm)) hB, he, h⟩
    rintro ⟨A, hA, B, hB, he, h⟩
    exact ⟨A, (mem_graphs (apply_mem hy J.mem)).mpr ((graphAt_iff J hy hA).mp h.1), B,
      (mem_graphs (apply_mem hy hm)).mpr ((graphAt_iff J.prev hy hB).mp h.2.1), he, h⟩
  refine ⟨E, hE, fun i hi J W R Z X ht L A B ↦ ?_⟩
  have hm := J.prev.mem
  constructor
  · intro hz
    have hz' := trans (apply_mem hE hm) hz
    obtain ⟨A', hA, B', hB, he, h₁, h₂, W', -, R', -, Z', -, X', -, he', h₃⟩ :=
      (h i hi _ hz').mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, e₁⟩ := ZFSet.pair_inj.mp (ht.symm.trans he')
    obtain ⟨-, e₂⟩ := ZFSet.pair_inj.mp e₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e₂
    exact ⟨(graphAt_iff J hy hA).mp h₁, (graphAt_iff J.prev hy hB).mp h₂,
      (L.germPair_iff K hy hi Z hA hB).mp h₃⟩
  rintro ⟨h₁, h₂, h₃⟩
  have hA : A ∈ M.carrier := h₁.choose_spec.code.mem
  have hB : B ∈ M.carrier := h₂.choose_spec.code.mem
  exact (h i hi _ (pair_mem hA hB)).mpr ⟨A, hA, B, hB, rfl, (graphAt_iff J hy hA).mpr h₁,
    (graphAt_iff J.prev hy hB).mpr h₂, _, W.mem, _, R.mem, _, Z.mem, _, L.table.names.mem, ht,
      (L.germPair_iff K hy hi Z hA hB).mpr h₃⟩

/-- A table of all pairs of related graphs represents any map given by the names. -/
theorem GuideLink.Selects.represents {T T' E : ZFSet.{u}} {J : C.Iter f (insert i i)}
    {W : J.prev.poset.Name} {X : ZFSet.{u}} {L : GuideLink J W X} {Z : J.prev.poset.Name}
    {ha : Answers J.prev J} {N : GermMap (ha.pureHom (sub_succ _)) T T'} (hs : L.Selects Z N)
    (hc : C.Sound f (insert i i)) (ht : T ∈ M.carrier) (ht' : T' ∈ M.carrier)
    (hl : Labels J W Z T T')
    (h : ∀ A B, ZFSet.pair A B ∈ E ↔ (∃ a : J.augmented.ElementName T, a.Realizes A) ∧
      (∃ b : J.prev.augmented.ElementName T', b.Realizes B) ∧
      ∀ G, ∀ hg : IsGeneric J.prev.poset G, ∀ H, ∀ hh : IsGeneric (C.sys.tail J.prev.mem) H,
        ∀ hx : IsGeneric J.prev.augmented (joint G H), ∃ z ∈ T',
          Happens B (joint G H) z ∧ L.Choice Z hg hh hx T T' A z) : N.Represents E := by
  constructor
  · intro a
    obtain ⟨A, hA⟩ := a.exists_realizes ht
    obtain ⟨B, hB⟩ := (N.label a).exists_realizes ht'
    refine ⟨A, B, (h A B).mpr ⟨⟨a, hA⟩, ⟨_, hB⟩, fun G hg H hh hx ↦ ?_⟩, hA, hB⟩
    exact ⟨_, (N.label a).mem ⟨_, hx⟩, (hB.iff ⟨_, hx⟩ _).mpr rfl, hs a A hA G hg H hh hx⟩
  intro A B hz
  obtain ⟨⟨a, hA⟩, ⟨b, hB⟩, hv⟩ := (h A B).mp hz
  refine ⟨a, hA, hB.code, fun ⟨N', hx⟩ t ↦ (hB.iff ⟨N', hx⟩ t).trans ?_⟩
  obtain ⟨G, H, hg, hh, rfl⟩ := split_generic hx
  obtain ⟨z, -, hz, hcz⟩ := hv G hg H hh hx
  obtain ⟨k, hk, hsk⟩ :=
    (pattern_of_generic (C := C) hh).value J.last_mem (ZFSet.mem_irrefl _)
  obtain ⟨Q, hQ, hl⟩ := hl G hg
  have hg' := (graph_iff ht).mpr ⟨a, hA⟩
  have e : (N.label a).eval ⟨_, hx⟩ = z :=
    (LocalLabel.eq_iff hx (hl _ hk)
      (L.local_of_choice Z hg hh hx hQ hsk ht hg' (hs a A hA G hg H hh hx))
      (L.local_of_choice Z hg hh hx hQ hsk ht hg' hcz) ha hc hk hsk ht hA hA).mpr
      ((a.eventually_eq a (hx.point.comp (ha.pureHom (sub_succ _)))).mp (.of_forall fun _ ↦ rfl))
  rw [e, (hB.iff ⟨_, hx⟩ _).mp hz]

end Germs

end TopologyByExample.Forcing.CaptureIteration.Plan

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel Elementary CaptureFrame CaptureSmall CaptureIteration CapturePatterns
open CaptureIteration.Plan GuidedIter ForcingPoset TreePoset CaptureTraces
open CaptureGuides (flat levels_flat)

/-- The pool of variables without earlier tags, as a term in the cut. -/
theorem freshPool_term {V : Set ZFSet.{u}} [TransitiveModel V] {S w e : ZFSet.{u}} (hs : S ∈ V)
    (hw : w ∈ V) (he : e ∈ V) {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (ht : DefTerm V t) :
    DefTerm V fun ρ ↦ FreshPool S w e (t ρ) := by
  have h : DefinablePred V fun ρ ↦ ∀ z ∈ V, z ∈ ρ 0 ↔ z ∈ FreshPool S w e (ρ 1) :=
    .all' (.iff (.mem' (.var 0) (.var 1))
      ((FreshPool.relation hs hw he).app (.var 2) (.var 0)))
  exact DefTerm.substitute (t := fun ρ ↦ FreshPool S w e (ρ 0))
    ⟨fun _ hρ ↦ FreshPool.mem hs hw he (hρ 0), h.of_iff fun ρ hρ ↦
      (internal_ext (hρ 0) (FreshPool.mem hs hw he (hρ 1))).symm⟩ (.last ht)

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {D f e : ZFSet.{u}} {c : ColumnSetup M}
  {hd : D ∈ M.carrier} {hg : IsGeneric (prep hd true) G} {ho : D.IsOrdinal}

/-- The parameters of a step other than the guides are terms in the coordinate. -/
theorem params_term (he : e ∈ M.carrier) (n : ℕ) : DefTerm (M.extend _ hg).carrier fun ρ ↦
    envOfList (StepKind.params c e (ρ 0) ∅).tail n := by
  have hN : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hi : DefTerm (M.extend _ hg).carrier fun ρ : ℕ → ZFSet.{u} ↦ ρ 0 := .var 0
  have hp {t} (ht : DefTerm (M.extend _ hg).carrier t) :=
    freshPool_term (hN c.base.mem_S) (hN c.spec.vertices) (hN he) ht
  match n with
  | 0 => exact .const (hN c.base.mem_X)
  | 1 => exact .const (hN c.base.mem_S)
  | 2 => exact .const (hN c.spec.base.generators)
  | 3 => exact .const (hN levels_flat.mem)
  | 4 => exact .const (hN c.spec.vertices)
  | 5 => exact .const (hN c.spec.num)
  | 6 => exact .const (hN c.spec.rows)
  | 7 => exact .const (hN c.numbering.mem)
  | 8 => exact hi
  | 9 => exact .const (hN he)
  | 10 => exact .const (hN aleph1In_mem)
  | 11 => exact hp (FormulaMeta.defTerm_insert hi hi)
  | 12 => exact hp hi
  | n + 13 => exact .const (empty_mem _)

/-- The names of all the steps, chosen in one internal table. -/
theorem exists_names_table (K : StepKind.{u}) (he : e ∈ M.carrier)
    (I : (widePlan hg ho).Iter f D)
    (hex : ∀ i ∈ D, ∀ J : (widePlan hg ho).Iter f (insert i i), ∃ W R Z, K.Named c e J W R Z) :
    ∃ T ∈ (M.extend _ hg).carrier, ∀ i ∈ D, ∀ J : (widePlan hg ho).Iter f (insert i i),
      ∃ W R Z : J.prev.poset.Name, ∃ X,
        apply T i = ZFSet.pair W.code (ZFSet.pair R.code (ZFSet.pair Z.code X)) ∧
          GuideLink J W X ∧ K.Named c e J W R Z := by
  have hp (i W : ZFSet.{u}) : envOfList (StepKind.params c e i W) =
      envCons W (envOfList (StepKind.params c e i ∅).tail) := envOfList_cons _ _
  obtain ⟨T, hT, h⟩ := I.exists_step_table K.uniform_reads (params_term (c := c) he)
    fun i hi J ↦ by
      obtain ⟨W, R, Z, hl, hn⟩ := hex i hi J
      exact ⟨W, R, Z, hl, fun L hh ↦ hp i _ ▸ hn L hh⟩
  refine ⟨T, hT, fun i hi J ↦ ?_⟩
  obtain ⟨W, R, Z, X, ht, hl, hn⟩ := h i hi J
  exact ⟨W, R, Z, X, ht, hl, ⟨X, hl⟩, fun L hh ↦ (hp i _).symm ▸ hn L hh⟩

/-- A cut inside the interval is one of its indices. -/
theorem mem_closed {i : ZFSet.{u}} {C : Plan M.carrier true} (K : C.Iter f D) (I : C.Iter f i)
    (h : i ⊆ D) : i ∈ insert D D :=
  (I.ord.eq_or_mem_of_subset K.ord h).elim (fun h ↦ h ▸ ZFSet.mem_insert _ _)
    (ZFSet.mem_insert_of_mem _)

/-- The names of all steps in one table give a plan of projections of labels, which
preserves Borel families, and whose one-step maps read the chosen names. -/
theorem exists_bookPlan (s : LocalizedSequence hg ho c.requirement (rows M) c.input c.X f)
    (he : e ∈ M.carrier) (K : StepKind.{u})
    (hsol : ∀ i ∈ D, ∀ J : (widePlan hg ho).Iter f (insert i i), ∀ W R Z,
      K.Named c e J W R Z → StepNames c e J W R Z)
    (hex : ∀ i ∈ D, ∀ J : (widePlan hg ho).Iter f (insert i i), ∃ W R Z, K.Named c e J W R Z) :
    ∃ T ∈ (M.extend _ hg).carrier, ∃ Y E, ∃ L : LabelPlan s.iter ∅ Y E,
      L.BorelSteps c.X c.S ∧ (∀ i ∈ insert D D, apply Y i = stagePool c.S c.spec.w e i) ∧
      ∀ i ∈ D, ∀ J : (widePlan hg ho).Iter f (insert i i), ∀ hj : insert i i ⊆ D,
        ∃ W R Z : J.prev.poset.Name, ∃ X, apply T i =
            ZFSet.pair W.code (ZFSet.pair R.code (ZFSet.pair Z.code X)) ∧
          StepNames c e J W R Z ∧ ∃ B : GuideLink J W X,
            B.Selects Z (L.one J (ZFSet.empty_subset _) hj) := by
  let V := (M.extend _ hg).carrier
  have hN : M.carrier ⊆ V := subset_genericExtension _ hg.one_mem
  have hω : aleph1In V = aleph1In M.carrier := (fixed_closed (chain_prep hd) hg).aleph1
  have hf : Full V c.X := full_prepared (.initial c.initial c.fresh) c.base.mem_X hg
  have kept {i} (I : (widePlan hg ho).Iter f i) (h : i ⊆ D) := s.localizing.preserved i I h
  obtain ⟨T, hT, hnames⟩ := exists_names_table K he s.iter hex
  obtain ⟨Y, hY, -, hpool⟩ := FreshPool.table (hN c.base.mem_S) (hN c.spec.vertices) (hN he)
    (insert_mem s.iter.mem s.iter.mem)
  obtain ⟨E, hE, hgerm⟩ := s.iter.exists_germ_table hY hT
  have mem_D {i} (h : insert i i ⊆ D) : i ∈ D := h (ZFSet.mem_insert _ _)
  have answers {i j} (I : (widePlan hg ho).Iter f i) (J : (widePlan hg ho).Iter f j) (h : i ⊆ j)
      (hj : j ⊆ D) : Answers I J :=
    (kept J hj).mixing.answers I h (kept J hj).sound (kept J hj).answers
  have hstep (i) (J : (widePlan hg ho).Iter f (insert i i)) (hj : insert i i ⊆ D) :
      ∃ W R Z : J.prev.poset.Name, ∃ X, apply T i =
          ZFSet.pair W.code (ZFSet.pair R.code (ZFSet.pair Z.code X)) ∧
        StepNames c e J W R Z ∧ ∃ B : GuideLink J W X,
          ∃ N : GermMap ((answers J.prev J (sub_succ i) hj).pureHom (sub_succ i))
            (apply Y (insert i i)) (apply Y i), B.Selects Z N ∧ N.Represents (apply E i) := by
    obtain ⟨W, R, Z, X, ht, B, hn⟩ := hnames i (mem_D hj) J
    have hn := hsol i (mem_D hj) J W R Z hn
    have hu := apply_mem hY J.mem
    have hl := apply_mem hY J.prev.mem
    have hlab : GuideLink.Labels J W Z (apply Y (insert i i)) (apply Y i) := by
      intro L hh
      obtain ⟨Q, hQ⟩ := hn.column L hh
      rw [hpool _ (mem_closed s.iter J hj), hpool i (ZFSet.mem_insert_of_mem _ (mem_D hj))]
      change ∃ Q, GuideCover Q (aleph1In V) _ ∧ ∀ k ∈ aleph1In V, _
      rw [hω]
      exact ⟨Q, hQ.cover, hQ.law⟩
    obtain ⟨N, -, hN⟩ := B.germMap Z (answers J.prev J (sub_succ i) hj) (kept J hj).sound hu hl
      hlab
    exact ⟨W, R, Z, X, ht, hn, B, N, hN, hN.represents (kept J hj).sound hu hl hlab
      (hgerm i (mem_D hj) J W R Z X ht B)⟩
  choose W R Z X ht hn B N hsel hrep using hstep
  let L : LabelPlan s.iter ∅ Y E :=
    { alphabets := hY
      shrink := fun {i j} I J _ h hj ↦ by
        rw [hpool i (mem_closed s.iter I fun _ hx ↦ hj (h hx)), hpool j (mem_closed s.iter J hj)]
        exact FreshPool.anti h
      tables := hE
      mixing := (kept s.iter fun _ h ↦ h).mixing
      sound := (kept s.iter fun _ h ↦ h).sound
      answers := fun I J _ h hj ↦ answers I J h hj
      one := fun {i} J _ hj ↦ N i J hj
      table := fun {i} J _ hj ↦ hrep i J hj }
  refine ⟨T, hT, Y, E, L, ?_, hpool, fun i hi J hj ↦ ⟨W i J hj, R i J hj, Z i J hj, X i J hj,
    ht i J hj, hn i J hj, B i J hj, hsel i J hj⟩⟩
  have pool {i} (hi : i ∈ insert D D) : apply Y i ⊆ c.S := by
    rw [hpool i hi]
    exact fun _ hz ↦ (mem_freshPool.mp hz).1
  refine ⟨c.base.lift hN, hf.sections, fun i I h ↦ kept I h,
    fun i I _ h ↦ pool (mem_closed s.iter I h), fun {i} J _ hj ↦ ?_⟩
  refine (hsel i J hj).borelVariables (c.base.lift hN) hf.sections (kept J hj).sound
    (apply_mem hY J.mem) (pool (mem_closed s.iter J hj)) fun L hh ↦ ?_
  obtain ⟨Q, hQ⟩ := (hn i J hj).column L hh
  rw [hpool _ (mem_closed s.iter J hj), hpool i (ZFSet.mem_insert_of_mem _ (mem_D hj))]
  change ∃ Q, GuideCover Q (aleph1In V) _ ∧ ∀ k ∈ aleph1In V, _
  rw [hω]
  exact ⟨Q, hQ.cover, fun k hk ↦ ⟨hQ.law k hk, hQ.borel k hk⟩⟩

end TopologyByExample.Forcing.CaptureWide
