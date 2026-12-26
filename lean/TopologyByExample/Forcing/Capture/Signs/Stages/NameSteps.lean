/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Stages.StepNames
public import TopologyByExample.Forcing.Capture.Steps.Wide.ColumnLift
public import TopologyByExample.Forcing.Capture.Steps.Wide.ColumnTask
public import TopologyByExample.Forcing.Capture.Steps.Wide.FanLabels
public import TopologyByExample.Forcing.Capture.Steps.Wide.ConeColumns
public import TopologyByExample.Forcing.Capture.Iteration.Basic.LabelTableName
public import TopologyByExample.Forcing.Capture.Signs.Stages.TreeColumn

/-!
# Choosing the names for one step of the signed iteration

The order at a coordinate is one of three kinds. Each kind has a uniform
certificate, recording the conditions of the order and a table, and a uniform
formula for the labels. Kinds can be combined by taking the first certificate
that applies, so that no tags are needed. The maximum principle then gives one
name for the conditions, one for the table and one for the labels, valid in
every extension by the prefix.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWide

open TransitiveModel Elementary CaptureFrame CaptureSmall CaptureIteration CapturePatterns
  CaptureTraces CaptureStart CaptureFormula TreePoset
open CaptureIteration.Plan GuidedIter
open CaptureSmall.Program (Device)
open CaptureGuides (flat levels_flat)

variable {M V : CTM.{u}} {c : ColumnSetup M} {e i W : ZFSet.{u}}

/-- A kind of order: a certificate for the conditions `A` and a table `R`, and a
formula for the labels. The sets `ρ` are the parameters of the step. -/
structure StepKind where
  /-- The certificate. -/
  cert : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) →
    ZFSet.{u} → ZFSet.{u} → Prop
  /-- The labels: the guide index, the input graph and the output variable. -/
  entry : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], (ℕ → ZFSet.{u}) →
    ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop
  /-- The certificate is given by one formula. -/
  uniform_cert : Uniform fun V _ σ ↦ cert V (fun n ↦ σ (n + 2)) (σ 0) (σ 1)
  /-- The labels are given by one formula. -/
  uniform_entry : Uniform fun V _ σ ↦
    entry V (fun n ↦ σ (n + 5)) (σ 3) (σ 4) (σ 0) (σ 1) (σ 2)

namespace StepKind

/-- Take the first of two kinds whose certificate applies. -/
def orElse (K L : StepKind.{u}) : StepKind.{u} where
  cert V _ ρ A R := K.cert V ρ A R ∨ L.cert V ρ A R
  entry V _ ρ A R k F y :=
    (K.cert V ρ A R ∧ K.entry V ρ A R k F y) ∨ (¬K.cert V ρ A R ∧ L.entry V ρ A R k F y)
  uniform_cert := K.uniform_cert.or L.uniform_cert
  uniform_entry :=
    have h : Uniform.{u} fun V _ σ ↦ K.cert V (fun n ↦ σ (n + 5)) (σ 3) (σ 4) :=
      K.uniform_cert.reindex (· + 3)
    (h.and K.uniform_entry).or (h.not.and L.uniform_entry)

/-- The parameters of the step at coordinate `i`, apart from the conditions and the table. -/
def params (c : ColumnSetup M) (e i W : ZFSet.{u}) : List ZFSet.{u} :=
  [W, c.X, c.S, seeds M.carrier c.X c.S, flat, c.spec.w, c.spec.q, c.spec.H, c.m, i, e,
    aleph1In M.carrier, stagePool c.S c.spec.w e (insert i i), stagePool c.S c.spec.w e i]

/-- A certificate of kind `K` and labels reading its formula give the facts about a step. -/
def Solves (K : StepKind.{u}) (c : ColumnSetup M) (V : CTM.{u}) (e i W : ZFSet.{u}) : Prop :=
  ∀ A ∈ V.carrier, ∀ R ∈ V.carrier, K.cert V.carrier (envOfList (params c e i W)) A R →
    ∀ Z : ZFSet.{u}, (∀ k ∈ aleph1In M.carrier, ∀ F ∈ V.carrier,
      F ⊆ ZFSet.prod A (stagePool c.S c.spec.w e (insert i i)) →
      ∀ y ∈ stagePool c.S c.spec.w e i,
        LabelAt Z k F y ↔ K.entry V.carrier (envOfList (params c e i W)) A R k F y) →
    ∃ Q : ForcingPoset V.carrier, StepColumn c V e i W R Z Q

/-- Combining two solved kinds. -/
theorem Solves.orElse {K L : StepKind.{u}} (hK : K.Solves c V e i W)
    (hL : L.Solves c V e i W) : (K.orElse L).Solves c V e i W := by
  intro A hA R hR hc Z hz
  by_cases h : K.cert V.carrier (envOfList (params c e i W)) A R
  · exact hK A hA R hR h Z fun k hk F hF hs y hy ↦
      (hz k hk F hF hs y hy).trans (by simp [StepKind.orElse, h])
  · exact hL A hA R hR (hc.resolve_left h) Z fun k hk F hF hs y hy ↦
      (hz k hk F hF hs y hy).trans (by simp [StepKind.orElse, h])

/-- The labels `Z` read the formula of `K` for some conditions certified with the table `R`.
The parameters give the guide indices and the two pools. -/
def Reads (K : StepKind.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] (ρ : ℕ → ZFSet.{u})
    (R Z : ZFSet.{u}) : Prop :=
  ∃ A ∈ V, K.cert V ρ A R ∧ ∀ k ∈ ρ 11, ∀ F ∈ V, F ⊆ ZFSet.prod A (ρ 12) →
    ∀ y ∈ ρ 13, (LabelAt Z k F y ↔ K.entry V ρ A R k F y)

/-- Reading the labels is expressed by one formula. -/
theorem uniform_reads (K : StepKind.{u}) :
    Uniform fun V _ σ ↦ K.Reads V (fun n ↦ σ (n + 2)) (σ 0) (σ 1) := by
  -- The variables are `y, F, k, A, R, Z` followed by the parameters.
  have guard : Uniform.{u} fun _ _ τ ↦ τ 2 ∈ τ 17 ∧ τ 0 ∈ τ 19 ∧
      τ 1 ⊆ ZFSet.prod (τ 3) (τ 18) := by uform_auto
  have label : Uniform.{u} fun _ _ τ ↦ ZFSet.pair (ZFSet.pair (τ 2) (τ 1)) (τ 0) ∈ τ 5 := by
    uform_auto
  let π : ℕ → ℕ
    | 0 => 2
    | 1 => 1
    | 2 => 0
    | 3 => 3
    | 4 => 4
    | n + 5 => n + 6
  have body := (guard.and (label.iff (K.uniform_entry.reindex π)).not).not
  have all := body.not.ex.not.not.ex.not.not.ex.not
  let τ : ℕ → ℕ
    | 0 => 0
    | 1 => 1
    | n + 2 => n + 3
  refine ((K.uniform_cert.reindex τ).and all).ex.of_iff fun V _ σ hσ ↦ ?_
  refine exists_congr fun A ↦ and_congr_right fun hA ↦ and_congr_right fun _ ↦ ?_
  constructor
  · intro h k hk F hF hs y hy
    by_contra hn
    exact h ⟨k, trans (hσ 13) hk, fun h₁ ↦ h₁ ⟨F, hF, fun h₂ ↦ h₂ ⟨y, trans (hσ 15) hy,
      fun h₃ ↦ h₃ ⟨⟨hk, hy, hs⟩, hn⟩⟩⟩⟩
  · rintro h ⟨k, -, h₁⟩
    refine h₁ fun ⟨F, hF, h₂⟩ ↦ h₂ fun ⟨y, _, h₃⟩ ↦ h₃ fun ⟨⟨hk, hy, hs⟩, hn⟩ ↦ ?_
    exact hn (h k hk F hF hs y hy)

/-- Names for the guides, the table and the labels which read the formula of `K` in every
extension by the prefix. -/
def Named (K : StepKind.{u}) (c : ColumnSetup M) (e : ZFSet.{u}) {i f D : ZFSet.{u}}
    {G : Set ZFSet.{u}} {hd : D ∈ M.carrier} {hg : IsGeneric (prep hd true) G} {ho : D.IsOrdinal}
    (J : (widePlan hg ho).Iter f (insert i i)) (W R Z : J.prev.poset.Name) : Prop :=
  (∃ X, GuideLink J W X) ∧ ∀ L, ∀ hh : IsGeneric J.prev.poset L,
    K.Reads ((M.extend _ hg).extend _ hh).carrier (envOfList (params c e i (W.eval hh)))
      (R.eval hh) (Z.eval hh)

/-- Solved names give the names for a step. -/
theorem Named.stepNames {K : StepKind.{u}} {i f D : ZFSet.{u}} {G : Set ZFSet.{u}}
    {hd : D ∈ M.carrier} {hg : IsGeneric (prep hd true) G} {ho : D.IsOrdinal}
    {J : (widePlan hg ho).Iter f (insert i i)} {W R Z : J.prev.poset.Name}
    (h : K.Named c e J W R Z)
    (hsol : ∀ L, ∀ hh : IsGeneric J.prev.poset L,
      K.Solves c ((M.extend _ hg).extend _ hh) e i (W.eval hh)) :
    StepNames c e J W R Z := by
  refine ⟨h.1, fun L hh ↦ ?_⟩
  obtain ⟨A, hA, hc, hz⟩ := h.2 L hh
  exact hsol L hh A hA (R.eval hh) (R.mem_extend hh) hc (Z.eval hh) hz

/-- The fan orders. -/
def fan (N : Device.{u}) : StepKind.{u} where
  cert V _ ρ A R := FanCertificates V N (ρ 8) (ρ 2) (generated V (ρ 2) (ρ 3)) (ρ 4) (ρ 5)
    (ρ 6) (ρ 7) (ρ 9) (ρ 0) A R
  entry V _ ρ A R k F y := FanEntry V A (ρ 8) (ρ 0) (ρ 2) (generated V (ρ 2) (ρ 3)) (ρ 12)
    (ρ 11) (ρ 5) (ρ 10) (ρ 9) R k F y
  uniform_cert := by
    simp only [Nat.reduceAdd]
    uform_auto [uniform_fanCertificates N, Term.generated]
  uniform_entry := by
    simp only [Nat.reduceAdd]
    uform_auto [uniform_fanEntry, Term.generated]

/-- The cone orders. -/
def cone (N : Device.{u}) : StepKind.{u} where
  cert V _ ρ A R := ConeRows V N (ρ 1) (ρ 2) (generated V (ρ 2) (ρ 3)) (ρ 11) (ρ 5)
    (ρ 6) (ρ 7) (ρ 9) (ρ 0) A R
  entry V _ ρ A R k F y := ConeEntry V A (ρ 2) (generated V (ρ 2) (ρ 3)) (ρ 12) R (ρ 5)
    (ρ 10) (ρ 9) k F y
  uniform_cert := by
    simp only [Nat.reduceAdd]
    uform_auto [uniform_coneRows N, Term.generated]
  uniform_entry := by
    simp only [Nat.reduceAdd]
    uform_auto [uniform_coneEntry, Term.generated]

/-- The tree orders. -/
def tree (N : Device.{u}) : StepKind.{u} where
  cert V _ ρ A R := TreeRows V N (ρ 2) (generated V (ρ 2) (ρ 3)) (ρ 11) (ρ 5) (ρ 6) (ρ 7)
    (ρ 9) (ρ 0) A R
  entry V _ ρ A R k F y := TreeEntry V A (ρ 2) (generated V (ρ 2) (ρ 3)) (ρ 12) (ρ 11) (ρ 5)
    (ρ 10) (ρ 9) R k F y
  uniform_cert := by
    simp only [Nat.reduceAdd]
    uform_auto [uniform_treeRows N, Term.generated]
  uniform_entry := by
    simp only [Nat.reduceAdd]
    uform_auto [uniform_treeEntry, Term.generated]

/-- The fan orders, the cone orders, and then the orders of kind `T`. -/
def columns (N : Device.{u}) (T : StepKind.{u}) : StepKind.{u} :=
  (fan N).orElse ((cone N).orElse T)

end StepKind

/-- The maximum principle chooses names for the table and the labels of a kind which has
a certificate in every extension by the prefix. -/
theorem exists_named {f D : ZFSet.{u}} {G : Set ZFSet.{u}} {hd : D ∈ M.carrier}
    {hg : IsGeneric (prep hd true) G} {ho : D.IsOrdinal}
    (K : StepKind.{u}) (he : e ∈ M.carrier) (hi : i ∈ M.carrier)
    (J : (widePlan hg ho).Iter f (insert i i))
    (W : J.prev.poset.Name) {X : ZFSet.{u}} (link : GuideLink J W X)
    (hex : ∀ L, ∀ hh : IsGeneric J.prev.poset L,
      ∃ A ∈ ((M.extend _ hg).extend _ hh).carrier,
      ∃ R ∈ ((M.extend _ hg).extend _ hh).carrier,
        K.cert ((M.extend _ hg).extend _ hh).carrier
          (envOfList (StepKind.params c e i (W.eval hh))) A R) :
    ∃ W R Z, K.Named c e J W R Z := by
  have hN : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  let P := J.prev.poset
  let nm (x : ZFSet.{u}) (hx : x ∈ M.carrier) : P.Name := P.checkName (hN hx)
  have hpool (x : ZFSet.{u}) (hx : x ∈ M.carrier) : stagePool c.S c.spec.w e x ∈ M.carrier :=
    FreshPool.mem c.base.mem_S c.spec.vertices he hx
  have hii : insert i i ∈ M.carrier := insert_mem hi hi
  have hseeds : seeds M.carrier c.X c.S ∈ M.carrier := c.spec.base.generators
  let ρ : ℕ → P.Name := ForcingPoset.Name.env [W, nm c.X c.base.mem_X, nm c.S c.base.mem_S,
    nm _ hseeds, nm flat levels_flat.mem, nm c.spec.w c.spec.vertices,
    nm c.spec.q c.spec.num, nm c.spec.H c.spec.rows, nm c.m c.numbering.mem, nm i hi,
    nm e he, nm _ aleph1In_mem, nm _ (hpool _ hii), nm _ (hpool _ hi)]
  have hρ (L) (hh : IsGeneric P L) :
      (fun n ↦ (ρ n).eval hh) = envOfList (StepKind.params c e i (W.eval hh)) := by
    simp only [ρ, ForcingPoset.Name.eval_env, StepKind.params, List.map_cons, List.map_nil,
      nm, ForcingPoset.Name.eval_checkName]
  let σ : ℕ → ℕ
    | 0 => 1
    | 1 => 0
    | n + 2 => n + 2
  have hswap := K.uniform_cert.reindex σ
  obtain ⟨A, hA⟩ := P.witness ρ (fun V _ x τ ↦ ∃ r ∈ V, K.cert V τ x r) hswap.ex
    fun L hh ↦ by
      obtain ⟨a, ha, r, hr, h⟩ := hex L hh
      exact ⟨a, ha, r, hr, (hρ L hh).symm ▸ h⟩
  obtain ⟨R, hR⟩ := P.witness (fun n ↦ Nat.casesOn (motive := fun _ ↦ P.Name) n A ρ)
    (fun V _ x τ ↦ K.cert V (fun n ↦ τ (n + 1)) (τ 0) x) hswap fun L hh ↦ by
      obtain ⟨r, hr, h⟩ := hA L hh
      exact ⟨r, hr, h⟩
  have hc (L) (hh : IsGeneric P L) : K.cert ((M.extend _ hg).extend _ hh).carrier
      (envOfList (StepKind.params c e i (W.eval hh))) (A.eval hh) (R.eval hh) :=
    hρ L hh ▸ hR L hh
  obtain ⟨Z, hZ⟩ := labelTable_name (nm _ aleph1In_mem) A (nm _ (hpool _ hii))
    (nm _ (hpool _ hi))
    (fun n ↦ Nat.casesOn (motive := fun _ ↦ P.Name) n A
      fun n ↦ Nat.casesOn (motive := fun _ ↦ P.Name) n R ρ)
    K.uniform_entry
  refine ⟨W, R, Z, ⟨X, link⟩, fun L hh ↦ ?_⟩
  refine ⟨A.eval hh, A.mem_extend hh, hc L hh, fun k hk F hF hs y hy ↦ ?_⟩
  simp only [nm, ForcingPoset.Name.eval_checkName] at hZ
  rw [← hρ L hh]
  exact hZ L hh k hk F hF hs y hy

/-- Names for the table and the labels of the signed iteration exist at every step, once the
tree guides inhabit the kind `T`. -/
theorem exists_named_columns {j f : ZFSet.{u}} {G : Set ZFSet.{u}}
    {hj : j ∈ aleph2In M.carrier} {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
    (s : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input c.X f)
    (he : e ∈ M.carrier) (hi : i ∈ j)
    (J : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f (insert i i))
    (T : StepKind.{u})
    (htree : ∀ (V : CTM.{u}) (W : ZFSet.{u}), Prefix M V c.X c.S → W ∈ V.carrier →
      ∀ U : ZFSet.{u}, CaptureBranch.Data V.carrier (aleph1In V.carrier) U →
      GuideRows (aleph1In V.carrier) W (CaptureBranch.Valid V.carrier (aleph1In V.carrier) U) →
      CaptureBranch.Panel V.carrier (aleph1In V.carrier) (apply U (aleph1In V.carrier)) c.S
        (tests V.carrier c.X c.S) U →
      (∀ η ∈ aleph1In V.carrier, ∃ R ∈ V.carrier,
        restrict R (aleph1In V.carrier) = CaptureBranch.guideAt (aleph1In V.carrier) U η ∧
          Rule.Signed c.spec.device c.S (tests V.carrier c.X c.S) (aleph1In V.carrier)
            (aleph1In V.carrier) (apply U (aleph1In V.carrier)) c.spec.w c.spec.q
            (c.atGuide i (apply c.spec.w η)) R) →
      ∃ A ∈ V.carrier, ∃ R ∈ V.carrier,
        T.cert V.carrier (envOfList (StepKind.params c e i W)) A R) :
    ∃ W R Z, (StepKind.columns c.spec.device T).Named c e J W R Z := by
  have hjo := isOrdinal_aleph2In.mem hj
  have hjM : j ∈ M.carrier := trans aleph2In_mem hj
  have hiM : i ∈ M.carrier := trans hjM hi
  have hsub : i ⊆ j := hjo.isTransitive _ hi
  have hi' : i ∈ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hj hi
  have hv : FixedCounts M.carrier (M.extend _ hg).carrier :=
    ⟨subset_genericExtension _ hg.one_mem, CapturePatterns.noNew hjM true _ hg⟩
  have service := column_service c.spec c.base c.numbering
  obtain ⟨W, X, link, hw⟩ := ColumnSetup.link (hj := hj) s hi J
  have pre (L) (hh : IsGeneric J.prev.poset L) :
      Prefix M ((M.extend _ hg).extend _ hh) c.X c.S :=
    service.atPrefix hv c.initial.ch hi' (s.localizing.cut J.prev hsub) hh
  refine exists_named (StepKind.columns c.spec.device T) he hiM J W link fun L hh ↦ ?_
  have h := pre L hh
  have g := hw L hh
  rw [hv.aleph1.trans h.one.symm] at g
  cases g with
  | fan F r nodes signs =>
    obtain ⟨R, hr, hc⟩ := c.fanRows h hiM (W.mem_extend hh) F r nodes signs
    refine ⟨_, F.poset.P_mem, R, hr, Or.inl ?_⟩
    rw [h.gen] at hc
    exact hc
  | tree H r p signs =>
    obtain ⟨A, ha, R, hr, hc⟩ := htree _ _ h (W.mem_extend hh) _ H r p signs
    exact ⟨A, ha, R, hr, Or.inr (Or.inr hc)⟩
  | cone D p signs =>
    obtain ⟨R, hr, hc⟩ := c.coneRows h hiM D p signs
    refine ⟨_, D.poset.P_mem, R, hr, Or.inr (Or.inl ?_)⟩
    rw [h.gen, h.one] at hc
    exact hc

/-- The names chosen for the signed iteration are names for a step, by the column theorems.
The hypotheses `hfan`, `hcross` and `hcone` are the fan column theorem, the crossing of
cones and the cone column theorem, and `hsol` is the tree case. -/
theorem stepNames_of_named_columns {j f : ZFSet.{u}} {G : Set ZFSet.{u}}
    {hj : j ∈ aleph2In M.carrier} {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
    (s : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input c.X f)
    (he : e ∈ M.carrier) (hin : IsInjection j (aleph1In M.carrier) e) (hi : i ∈ j)
    (J : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f (insert i i))
    (hfan : ∀ {V : CTM.{u}} {e i W R Z I : ZFSet.{u}} {F : CaptureFan.System V.carrier},
      FanColumn c F i W R → Prefix M V c.X c.S → W ∈ V.carrier → e ∈ M.carrier →
      IsInjection I (aleph1In M.carrier) e → i ∈ M.carrier → i ⊆ I → i ∈ I →
      (∀ k ∈ aleph1In M.carrier, ∀ E ∈ V.carrier, E ⊆ ZFSet.prod F.poset.P
        (stagePool c.S c.spec.w e (insert i i)) → ∀ y ∈ stagePool c.S c.spec.w e i,
          LabelAt Z k E y ↔ FanEntry V.carrier F.poset.P c.m W c.S (tests V.carrier c.X c.S)
            (stagePool c.S c.spec.w e (insert i i)) (aleph1In V.carrier) c.spec.w e i R
              k E y) →
      StepColumn c V e i W R Z F.poset)
    (hcross : ∀ {V : CTM.{u}} {e i W R Z n : ZFSet.{u}} (D : PositiveCone V.carrier c.X n)
      {θ N j δ : ZFSet.{u}}, ReadyModel c V e i W R Z D.poset θ N j δ →
      ∀ {G : Set ZFSet.{u}} (hg : IsGeneric D.poset G),
        c.Passing (V.extend _ hg) (genericSubmodel D.poset N G) e (insert i i) δ)
    (hcone : ∀ {V : CTM.{u}} {e i W R Z I n : ZFSet.{u}} {D : PositiveCone V.carrier c.X n},
      ConeColumn c D i W R → Prefix M V c.X c.S → W ∈ V.carrier → e ∈ M.carrier →
      IsInjection I (aleph1In M.carrier) e → i ∈ M.carrier → i ⊆ I → i ∈ I →
      (∀ k ∈ aleph1In M.carrier, ∀ F ∈ V.carrier, F ⊆ ZFSet.prod D.poset.P
        (stagePool c.S c.spec.w e (insert i i)) → ∀ y ∈ stagePool c.S c.spec.w e i,
          LabelAt Z k F y ↔ ConeEntry V.carrier D.poset.P c.S (tests V.carrier c.X c.S)
            (stagePool c.S c.spec.w e (insert i i)) R c.spec.w e i k F y) →
      (∀ {θ N j δ : ZFSet.{u}}, ReadyModel c V e i W R Z D.poset θ N j δ →
        ∀ G, ∀ hg : IsGeneric D.poset G,
          c.Passing (V.extend _ hg) (genericSubmodel D.poset N G) e (insert i i) δ) →
      StepColumn c V e i W R Z D.poset)
    (T : StepKind.{u})
    (hsol : ∀ (V : CTM.{u}) (W : ZFSet.{u}), Prefix M V c.X c.S → W ∈ V.carrier →
      T.Solves c V e i W)
    {W R Z : J.prev.poset.Name} (hn : (StepKind.columns c.spec.device T).Named c e J W R Z) :
    StepNames c e J W R Z := by
  have hjo := isOrdinal_aleph2In.mem hj
  have hjM : j ∈ M.carrier := trans aleph2In_mem hj
  have hiM : i ∈ M.carrier := trans hjM hi
  have hsub : i ⊆ j := hjo.isTransitive _ hi
  have hi' : i ∈ aleph2In M.carrier := isOrdinal_aleph2In.isTransitive _ hj hi
  have hv : FixedCounts M.carrier (M.extend _ hg).carrier :=
    ⟨subset_genericExtension _ hg.one_mem, CapturePatterns.noNew hjM true _ hg⟩
  have service := column_service c.spec c.base c.numbering
  have pre (L) (hh : IsGeneric J.prev.poset L) :
      Prefix M ((M.extend _ hg).extend _ hh) c.X c.S :=
    service.atPrefix hv c.initial.ch hi' (s.localizing.cut J.prev hsub) hh
  refine hn.stepNames fun L hh ↦ ?_
  have h := pre L hh
  refine .orElse (fun A ha R hr hc Z hz ↦ ?_)
    (.orElse (fun A ha R hr hc Z hz ↦ ?_) (hsol _ _ h (W.mem_extend hh)))
  · change FanCertificates _ c.spec.device c.m c.S
      (CaptureTraces.generated _ c.S (seeds M.carrier c.X c.S)) flat c.spec.w c.spec.q
      c.spec.H i (W.eval hh) A R at hc
    rw [← h.gen] at hc
    obtain ⟨F, rfl, p⟩ := c.fanColumn h (W.mem_extend hh) ha hr hc
    refine ⟨_, hfan p h (W.mem_extend hh) he hin hiM hsub hi
      fun k hk E hE hs y hy ↦ (hz k hk E hE hs y hy).trans ?_⟩
    rw [h.gen, h.one]
    rfl
  · change ConeRows _ c.spec.device c.X c.S
      (CaptureTraces.generated _ c.S (seeds M.carrier c.X c.S)) (aleph1In M.carrier)
      c.spec.w c.spec.q c.spec.H i (W.eval hh) A R at hc
    rw [← h.gen, ← h.one] at hc
    obtain ⟨n, D, rfl, p⟩ := c.coneColumn h (W.mem_extend hh) ha hr hc
    refine ⟨_, hcone p h (W.mem_extend hh) he hin hiM hsub hi
      (fun k hk F hF hs y hy ↦ (hz k hk F hF hs y hy).trans ?_)
      fun a _ hg ↦ hcross D a hg⟩
    rw [h.gen]
    rfl

/-- The kind of the signed iteration: fan, cone or tree orders. -/
def signedKind (c : ColumnSetup M) : StepKind.{u} :=
  .columns c.spec.device (.tree c.spec.device)

/-- Names for the table and the labels exist at every step of the signed iteration. -/
theorem exists_named_signed {j f : ZFSet.{u}} {G : Set ZFSet.{u}}
    {hj : j ∈ aleph2In M.carrier} {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
    (s : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input c.X f)
    (he : e ∈ M.carrier) (hi : i ∈ j)
    (J : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f (insert i i)) :
    ∃ W R Z, (signedKind c).Named c e J W R Z := by
  refine exists_named_columns (hj := hj) s he hi J (.tree c.spec.device)
    fun V W h hW U H r p signs ↦ ?_
  have hiM : i ∈ M.carrier := trans (trans aleph2In_mem hj) hi
  obtain ⟨R, hr, hc⟩ := c.treeRows h hiM H r p signs
  refine ⟨_, H.poset.P_mem, R, hr, ?_⟩
  change TreeRows V.carrier c.spec.device c.S
    (CaptureTraces.generated V.carrier c.S (seeds M.carrier c.X c.S)) (aleph1In M.carrier)
    c.spec.w c.spec.q c.spec.H i W H.poset.P R
  rw [← h.gen, ← h.one]
  exact hc

/-- The names chosen for the signed iteration are names for a step, by the three column
theorems and the crossing of cones. -/
theorem stepNames_of_named_signed {j f : ZFSet.{u}} {G : Set ZFSet.{u}}
    {hj : j ∈ aleph2In M.carrier} {hg : IsGeneric (prep (trans aleph2In_mem hj) true) G}
    (s : LocalizedSequence hg (isOrdinal_aleph2In.mem hj) c.requirement (rows M) c.input c.X f)
    (he : e ∈ M.carrier) (hin : IsInjection j (aleph1In M.carrier) e) (hi : i ∈ j)
    (J : (widePlan hg (isOrdinal_aleph2In.mem hj)).Iter f (insert i i))
    (hfan : ∀ {V : CTM.{u}} {e i W R Z I : ZFSet.{u}} {F : CaptureFan.System V.carrier},
      FanColumn c F i W R → Prefix M V c.X c.S → W ∈ V.carrier → e ∈ M.carrier →
      IsInjection I (aleph1In M.carrier) e → i ∈ M.carrier → i ⊆ I → i ∈ I →
      (∀ k ∈ aleph1In M.carrier, ∀ E ∈ V.carrier, E ⊆ ZFSet.prod F.poset.P
        (stagePool c.S c.spec.w e (insert i i)) → ∀ y ∈ stagePool c.S c.spec.w e i,
          LabelAt Z k E y ↔ FanEntry V.carrier F.poset.P c.m W c.S (tests V.carrier c.X c.S)
            (stagePool c.S c.spec.w e (insert i i)) (aleph1In V.carrier) c.spec.w e i R
              k E y) →
      StepColumn c V e i W R Z F.poset)
    (hcross : ∀ {V : CTM.{u}} {e i W R Z n : ZFSet.{u}} (D : PositiveCone V.carrier c.X n)
      {θ N j δ : ZFSet.{u}}, ReadyModel c V e i W R Z D.poset θ N j δ →
      ∀ {G : Set ZFSet.{u}} (hg : IsGeneric D.poset G),
        c.Passing (V.extend _ hg) (genericSubmodel D.poset N G) e (insert i i) δ)
    (hcone : ∀ {V : CTM.{u}} {e i W R Z I n : ZFSet.{u}} {D : PositiveCone V.carrier c.X n},
      ConeColumn c D i W R → Prefix M V c.X c.S → W ∈ V.carrier → e ∈ M.carrier →
      IsInjection I (aleph1In M.carrier) e → i ∈ M.carrier → i ⊆ I → i ∈ I →
      (∀ k ∈ aleph1In M.carrier, ∀ F ∈ V.carrier, F ⊆ ZFSet.prod D.poset.P
        (stagePool c.S c.spec.w e (insert i i)) → ∀ y ∈ stagePool c.S c.spec.w e i,
          LabelAt Z k F y ↔ ConeEntry V.carrier D.poset.P c.S (tests V.carrier c.X c.S)
            (stagePool c.S c.spec.w e (insert i i)) R c.spec.w e i k F y) →
      (∀ {θ N j δ : ZFSet.{u}}, ReadyModel c V e i W R Z D.poset θ N j δ →
        ∀ G, ∀ hg : IsGeneric D.poset G,
          c.Passing (V.extend _ hg) (genericSubmodel D.poset N G) e (insert i i) δ) →
      StepColumn c V e i W R Z D.poset)
    (htree : ∀ {V : CTM.{u}} {e i W R Z I U : ZFSet.{u}}
      {H : CaptureBranch.Data V.carrier (aleph1In V.carrier) U},
      TreeColumn c H i W R → Prefix M V c.X c.S → W ∈ V.carrier → e ∈ M.carrier →
      IsInjection I (aleph1In M.carrier) e → i ∈ M.carrier → i ⊆ I → i ∈ I →
      (∀ k ∈ aleph1In M.carrier, ∀ F ∈ V.carrier, F ⊆ ZFSet.prod H.poset.P
        (stagePool c.S c.spec.w e (insert i i)) → ∀ y ∈ stagePool c.S c.spec.w e i,
          LabelAt Z k F y ↔ TreeEntry V.carrier H.poset.P c.S (tests V.carrier c.X c.S)
            (stagePool c.S c.spec.w e (insert i i)) (aleph1In V.carrier) c.spec.w e i R
              k F y) →
      StepColumn c V e i W R Z H.poset)
    {W R Z : J.prev.poset.Name} (hn : (signedKind c).Named c e J W R Z) :
    StepNames c e J W R Z := by
  have hjM : j ∈ M.carrier := trans aleph2In_mem hj
  have hiM : i ∈ M.carrier := trans hjM hi
  have hsub : i ⊆ j := (isOrdinal_aleph2In.mem hj).isTransitive _ hi
  refine stepNames_of_named_columns (hj := hj) s he hin hi J hfan hcross hcone (.tree c.spec.device)
    (fun V W h hW A _ R hr hc Z hz ↦ ?_) hn
  change TreeRows V.carrier c.spec.device c.S
    (CaptureTraces.generated V.carrier c.S (seeds M.carrier c.X c.S)) (aleph1In M.carrier)
    c.spec.w c.spec.q c.spec.H i W A R at hc
  rw [← h.gen, ← h.one] at hc
  obtain ⟨U, H, rfl, p⟩ := c.treeColumn h hr hc
  refine ⟨_, htree p h hW he hin hiM hsub hi
    fun k hk F hF hs y hy ↦ (hz k hk F hF hs y hy).trans ?_⟩
  change TreeEntry V.carrier H.poset.P c.S
    (CaptureTraces.generated V.carrier c.S (seeds M.carrier c.X c.S))
    (stagePool c.S c.spec.w e (insert i i)) (aleph1In M.carrier) c.spec.w e i R k F y ↔ _
  rw [← h.gen]
  exact iff_of_eq (by congr 1; exact h.one.symm)

end TopologyByExample.Forcing.CaptureWide
