/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.BookPlan
public import TopologyByExample.Forcing.Capture.Signs.Models.ChangeTables

/-!
# The table of projected exams

The projection of an exam to all earlier cuts is computed by looking up tables: one
selects the significant variables, two project the labels and the coefficients, and the
last deletes repetitions. The result is a definable function of the exam, so one internal
table contains the projections of all exams at all cuts. Together with the plan of
projections this gives the label book of a localized iteration.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

open TransitiveModel Capture.Trace CaptureEvents CaptureFrame CaptureSmall
open CaptureSmall.Germ CaptureSmall.Program CaptureSmall.Language

/-- The address of a change of basis for two arrays. -/
def changeAt (k S U V n : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pair (ZFSet.pair U V) (ZFSet.pair (ZFSet.pair k n) (ZFSet.pair S (Program.entries S)))

/-- Look up the projection of the exam `A, F` at the cut `j`. The table `t` stores constant
arrays. The first two tables of `T` select the significant variables, the next two project,
and the last two delete repetitions. -/
def lookExam (S t k k' : ZFSet.{u}) (T : Fin 6 → ZFSet.{u}) (j A F n : ZFSet.{u}) : ZFSet.{u} :=
  let x := changeAt k S (apply t A) (apply t F) n
  let y := changeAt k' S (apply (T 2) (ZFSet.pair j (apply (apply (T 0) x) j)))
    (apply (T 3) (ZFSet.pair j (apply (apply (T 1) x) j))) n
  ZFSet.pair (apply (T 4) y) (apply (T 5) y)

variable {M : CTM.{u}} {C : Plan M.carrier true}
  {o f δ Y E X S : ZFSet.{u}} {K : C.Iter f δ} {L : LabelPlan K o Y E}

/-- The address of a change of basis is a term. -/
private theorem changeAt_term {V : Set ZFSet.{u}} [TransitiveModel V] {k S : ZFSet.{u}}
    (hk : k ∈ V) (hs : S ∈ V) (he : Program.entries S ∈ V) {a b n : (ℕ → ZFSet.{u}) → ZFSet.{u}}
    (ha : DefTerm V a) (hb : DefTerm V b) (hn : DefTerm V n) :
    DefTerm V fun ρ ↦ changeAt k S (a ρ) (b ρ) (n ρ) :=
  .pair (.pair ha hb) (.pair (.pair (.const hk) hn) (.pair (.const hs) (.const he)))

/-- The projection of an exam is a term in the exam, the cut and the row. -/
private theorem lookExam_term {V : Set ZFSet.{u}} [TransitiveModel V] {S t k k' : ZFSet.{u}}
    {T : Fin 6 → ZFSet.{u}} (hs : S ∈ V) (he : Program.entries S ∈ V) (ht : t ∈ V) (hk : k ∈ V)
    (hk' : k' ∈ V) (hT : ∀ i, T i ∈ V) :
    DefTerm V fun ρ ↦ lookExam S t k k' T (ρ 3) (ρ 2) (ρ 1) (ρ 0) := by
  have look {a b} (ha : DefTerm V a) (hb : DefTerm V b) := FormulaMeta.defTerm_apply ha hb
  have hx := changeAt_term hk hs he (look (.const ht) (.var 2)) (look (.const ht) (.var 1))
    (.var 0)
  have hz (i i') := look (.const (hT i))
    (.pair (.var 3) (look (look (.const (hT i')) hx) (.var 3)))
  have hy := changeAt_term hk' hs he (hz 2 0) (hz 3 1) (.var 0)
  exact .pair (look (.const (hT 4)) hy) (look (.const (hT 5)) hy)

/-- One internal table gives the projections of every exam to all earlier cuts. -/
theorem BorelSteps.exists_exam_table (B : BorelSteps L X S)
    (hs : Stored M.carrier S (tests M.carrier X S)) :
    ∃ books ∈ M.carrier, ∀ j, ∀ J : C.Iter f j, ∀ _ : o ⊆ j, ∀ hj : j ⊆ δ, ∀ A F,
      ∀ c : ExamCodes J.augmented X S (apply Y j) A F, ∀ r : ℕ, ∃ b : L.ExamBook hj c r,
        apply books (ZFSet.pair j (ZFSet.pair A (ZFSet.pair F (zfNat r)))) =
          ZFSet.pair b.bases b.exams := by
  let m := language (B.base.frame B.sections)
  let := numerical (B.base.frame B.sections) hs
  have hS := B.base.mem_S
  have hI : insert δ δ ∈ M.carrier := insert_mem K.mem K.mem
  have hE := C.eventSpace_mem hS
  have hent : Program.entries S ∈ M.carrier := trans hs.tests (Program.entries_test m)
  obtain ⟨t, ht, W, hW, htW, hconst⟩ := exists_selector_in_model hE
    (R := fun A a ↦ ∀ i ∈ insert δ δ, apply a i = A) (by
      zfdef
      exact FormulaMeta.defTerm_apply (.var 2) (.var 0))
    fun A hA ↦ by
      have hA' := trans hE hA
      obtain ⟨a, ha, -, h⟩ := CaptureVertices.collect_sets hI hA'
        (show Definable2 M.carrier fun _ z ↦ z ∈ A by zfdef)
      exact ⟨a, ha, fun i hi ↦ ZFSet.ext fun z ↦ (h i hi z).trans
        ⟨And.left, fun h ↦ ⟨h, h⟩⟩⟩
  obtain ⟨a, k, hk, ha⟩ := compile_heavy (B.base.frame B.sections) hs
  obtain ⟨a', k', hk', ha'⟩ := compile_first (B.base.frame B.sections) hs
  obtain ⟨Q⟩ := ha.tables (m := m) known_heavy hs hk K.augmentedFamily hI hW
  obtain ⟨Q'⟩ := ha'.tables (m := m) known_first hs hk' K.augmentedFamily hI
    (K.eventLists_mem hS)
  obtain ⟨H, hHm, hH⟩ := L.labelTable hS
  obtain ⟨G, hGm, hG⟩ := K.scalarTable hS
  let T : Fin 6 → ZFSet.{u} := ![Q.labels, Q.cuts, H, G, Q'.labels, Q'.cuts]
  have hT : ∀ i, T i ∈ M.carrier := by
    intro i
    fin_cases i
    exacts [Q.labels_mem, Q.cuts_mem, hHm, hGm, Q'.labels_mem, Q'.cuts_mem]
  have hterm := lookExam_term hS hent ht Q.token_mem Q'.token_mem hT
  obtain ⟨books, hb, -, -, -, hbooks⟩ := exists_selector_in_model
    (prod_mem hI (prod_mem hE (prod_mem hE omega_mem)))
    (R := fun q y ↦ ∃ j ∈ M.carrier, ∃ A ∈ M.carrier, ∃ F ∈ M.carrier, ∃ n ∈ M.carrier,
      q = ZFSet.pair j (ZFSet.pair A (ZFSet.pair F n)) ∧
        y = lookExam S t Q.token Q'.token T j A F n)
    (.ex' (.ex' (.ex' (.ex' (.and (.eq' (.var 4) (.pair (.var 3) (.pair (.var 2)
      (.pair (.var 1) (.var 0))))) (.eq' (.var 5) hterm)))))) fun q hq ↦ by
        obtain ⟨j, hj, _, h₁, rfl⟩ := ZFSet.mem_prod.mp hq
        obtain ⟨A, hA, _, h₂, rfl⟩ := ZFSet.mem_prod.mp h₁
        obtain ⟨F, hF, n, hn, rfl⟩ := ZFSet.mem_prod.mp h₂
        have hj := trans hI hj
        have hA := trans hE hA
        have hF := trans hE hF
        have hn := trans (omega_mem (M := M.carrier)) hn
        exact ⟨_, hterm.mem (envOfList [n, F, A, j]) (by
          rintro (_ | _ | _ | _ | i)
          exacts [hn, hF, hA, hj, empty_mem _]), j, hj, A, hA, F, hF, n, hn, rfl, rfl⟩
  refine ⟨books, hb, fun j J hoj hj A F c r ↦ ?_⟩
  have hj' : j ∈ insert δ δ := ZFSet.mem_insert_iff.mpr (J.ord.eq_or_mem_of_subset K.ord hj)
  have hA := J.in_eventSpace hS c.labels.code
  have hF := J.in_eventSpace hS c.table.toCode
  obtain ⟨j₁, -, A₁, -, F₁, -, n, -, he, hv⟩ := hbooks _ (ZFSet.pair_mem_prod.mpr ⟨hj',
    ZFSet.pair_mem_prod.mpr ⟨hA, ZFSet.pair_mem_prod.mpr ⟨hF, zfNat_mem_omega r⟩⟩⟩)
  obtain ⟨rfl, h₁⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, h₂⟩ := ZFSet.pair_inj.mp h₁
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
  have hz := Q.change _ (apply_mem_codomain htW hA) _ (apply_mem_codomain htW hF) r j hj'
  rw [hconst A hA j hj', hconst F hF j hj'] at hz
  obtain ⟨hu, hw, hraw⟩ := B.raw hoj hj hH hG c r hz
  have hc := Q'.change _ hu _ hw r
  have hU := trans (K.eventLists_mem hS) hu
  have hV := trans (K.eventLists_mem hS) hw
  have hx := changeToken_mem (m := m) hs Q'.token_mem r
  refine ⟨⟨_, _, _, _, hU, hV, apply_mem Q'.labels_mem (pair_mem (pair_mem hU hV) hx),
    apply_mem Q'.cuts_mem (pair_mem (pair_mem hU hV) hx), fun i I ho h P ↦ ?_⟩, hv⟩
  have hi : i ⊆ δ := fun _ e ↦ hj (h e)
  exact (hraw _ I ho h P).first B.base B.sections
    (fun x ↦ ((B.kept _ I hi).augmented x.property).sections)
    (hc i (ZFSet.mem_insert_iff.mpr (I.ord.eq_or_mem_of_subset K.ord hi)))

end TopologyByExample.Forcing.CaptureIteration.Plan.LabelPlan

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel CaptureFrame CaptureIteration CapturePatterns CaptureIteration.Plan
open GuidedIter

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {D f e : ZFSet.{u}} {c : ColumnSetup M}
  {hd : D ∈ M.carrier} {hg : IsGeneric (prep hd true) G} {ho : D.IsOrdinal}

/-- A localized iteration has a label book, for any kind of step which is named at every
coordinate and whose names have the properties of a step. -/
theorem exists_labelBook (s : LocalizedSequence hg ho c.requirement (rows M) c.input c.X f)
    (he : e ∈ M.carrier) (K : StepKind.{u})
    (hsol : ∀ i ∈ D, ∀ J : (widePlan hg ho).Iter f (insert i i), ∀ W R Z,
      K.Named c e J W R Z → StepNames c e J W R Z)
    (hex : ∀ i ∈ D, ∀ J : (widePlan hg ho).Iter f (insert i i), ∃ W R Z, K.Named c e J W R Z) :
    ∃ T ∈ (M.extend _ hg).carrier, Nonempty (LabelBook c e s.iter T) := by
  obtain ⟨T, hT, Y, E, L, B, hpool, hnames⟩ := exists_bookPlan s he K hsol hex
  have hN : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  have hch := (fixed_closed (chain_prep hd) hg).ch c.initial.ch
  obtain ⟨books, hb, h⟩ := B.exists_exam_table ((c.base.lift hN).stored hch)
  exact ⟨T, hT, ⟨{
    Y := Y
    E := E
    plan := L
    steps := B
    alphabet := fun i _ hi ↦ hpool i hi
    names := hnames
    books := books
    books_mem := hb
    exams := fun i J hj A F c r ↦ h i J (ZFSet.empty_subset _) hj A F c r }⟩⟩

end TopologyByExample.Forcing.CaptureWide
