/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.Guard
public import TopologyByExample.Forcing.Capture.Signs.Models.FamilyRelations
public import TopologyByExample.Forcing.Boolean.Elementary.Model
public import TopologyByExample.Forcing.Boolean.TruthFilter
public import TopologyByExample.Forcing.Capture.Signs.Models.ExamCodes
public import TopologyByExample.Forcing.Capture.Signs.Models.ExpandedCodes
public import TopologyByExample.Forcing.Capture.Signs.Models.NumericExtension
public import TopologyByExample.Forcing.Capture.Frame.Formula.Node

/-!
# Uniform repair of codes for exams

A code for an array of labels, or for a table of coefficients, may name something of the
right kind in one extension only. A single table belonging to the ground model turns such
codes into codes which are correct in every extension, at every cut of a family of orders,
without changing the value where it was already correct. The designated row of the repaired
exam also satisfies a prescribed probe bound everywhere.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.CaptureSmall.Program

open TransitiveModel Capture.Trace Language CaptureEvents CaptureIteration Elementary
open CaptureFrame CaptureTraces CaptureSmall.Germ CaptureFormula

variable {M : CTM.{u}} {D S X Y T U θ N i F A H x Z v d L t : ZFSet.{u}}

/-- Interpret a table at one cut, one code and one further parameter. -/
def codeAt (T i F x : ZFSet.{u}) : ZFSet.{u} :=
  apply (apply T (ZFSet.pair (ZFSet.pair {ZFSet.pair i F} {ZFSet.pair i F}) x)) i

/-- The interpreted code stays in every elementary model of its inputs. -/
theorem codeAt_mem (h : ElemModel M.carrier θ N) (hT : T ∈ N) (hi : i ∈ N) (hF : F ∈ N)
    (hx : x ∈ N) : codeAt T i F x ∈ N := by
  have hg := h.singleton (h.pair hi hF)
  exact h.lookup (h.lookup hT (h.pair (h.pair hg hg) hx)) hi

/-- A function with one entry takes the given value. -/
private theorem singleton_at (i F : ZFSet.{u}) : apply {ZFSet.pair i F} i = F := by
  refine apply_eq_of_mem ⟨fun z hz ↦ ⟨_, _, ZFSet.mem_singleton.mp hz⟩, ?_⟩
    (ZFSet.mem_singleton.mpr rfl)
  intro z v w hv hw
  exact (ZFSet.pair_inj.mp ((ZFSet.mem_singleton.mp hv).trans (ZFSet.mem_singleton.mp hw).symm)).2

/-- One table applies a uniform operation on subsets of `S` to all codes at all cuts. -/
theorem exists_codeTable (Q : ForcingFamily M.carrier D) (α : Requirement.{u})
    (hd : D ∈ M.carrier) (hS : S ∈ M.carrier) (hH : H ∈ M.carrier) :
    ∃ T ∈ M.carrier, ∀ i, ∀ hi : i ∈ D, ∀ F, CaptureEvents.Code (Q.poset i hi) S F →
      ∀ x ∈ H, CaptureEvents.Code (Q.poset i hi) S (codeAt T i F x) ∧
      ∀ y : (Q.poset i hi).Generics, ∀ u, u ∈ eval S (codeAt T i F x) y.val ↔ u ∈ S ∧
        α.test (M.extend _ y.property).carrier (eval S F y.val) (eval S F y.val) x u := by
  have hu := powersetIn_mem (prod_mem Q.bound_mem hS)
  obtain ⟨T, ht, hT⟩ := Q.relation_table α hd hS (powersetIn_mem (prod_mem hd hu)) hH
  refine ⟨T, ht, fun i hi F hF x hx ↦ ?_⟩
  have hF' : F ∈ powersetIn M.carrier (ZFSet.prod Q.bound S) := by
    refine (mem_powersetIn (prod_mem Q.bound_mem hS)).mpr ⟨hF.mem, fun z hz ↦ ?_⟩
    obtain ⟨p, hp, u, hu, rfl⟩ := ZFSet.mem_prod.mp (hF.sub hz)
    exact ZFSet.pair_mem_prod.mpr ⟨Q.sub _ hi hp, hu⟩
  have hf : {ZFSet.pair i F} ∈ powersetIn M.carrier (ZFSet.prod D
      (powersetIn M.carrier (ZFSet.prod Q.bound S))) :=
    (mem_powersetIn (prod_mem hd hu)).mpr
      ⟨singleton_mem (pair_mem (trans hd hi) hF.mem), fun z hz ↦
        ZFSet.mem_singleton.mp hz ▸ ZFSet.pair_mem_prod.mpr ⟨hi, hF'⟩⟩
  have a := (hT _ hf _ hf x hx).2 i hi
  refine ⟨a.1, fun y u ↦ ?_⟩
  have h := a.2 _ y.property u
  rwa [singleton_at] at h

/-- A set which is a basis of labels from the pool `L`, tested with a generating family. -/
private def Good (V : Set ZFSet.{u}) [TransitiveModel V] (S Z L v : ZFSet.{u}) : Prop :=
  v ∈ CaptureTraces.generated V S Z ∧ ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) S v ∧
    ∀ t ∈ S, ∀ n ∈ ZFSet.omega, ∀ a ∈ S, ZFSet.pair (ZFSet.pair t n) a ∈ v → a ∈ L ∧
      ∀ m ∈ ZFSet.omega, ZFSet.pair (ZFSet.pair t m) a ∈ v → n = m

/-- The first-order description agrees with the definition of a basis. -/
private theorem good_iff {V : Set ZFSet.{u}} [TransitiveModel V] {B : ZFSet.{u}}
    (hB : B = CaptureTraces.generated V S Z) : Good V S Z L v ↔ Germ.Basis S B L v := by
  subst hB
  constructor
  · rintro ⟨h₁, h₂, h₃⟩
    have ha : Array S (CaptureTraces.generated V S Z) v := ⟨h₁, h₂⟩
    have hr {t} (ht : t ∈ S) (n : ℕ) :
        ZFSet.pair (ZFSet.pair t (zfNat n)) (seq v t n) ∈ v :=
      (ha.at_iff ht (zfNat_mem_omega n)).mpr rfl
    refine ⟨ha, fun t ht n m he ↦ ?_, fun t ht n ↦
      (h₃ t ht _ (zfNat_mem_omega n) _ (ha.seq_mem ht n) (hr ht n)).1⟩
    refine zfNat_injective ?_
    exact (h₃ t ht _ (zfNat_mem_omega n) _ (ha.seq_mem ht n) (hr ht n)).2 _ (zfNat_mem_omega m)
      (he ▸ hr ht m)
  intro h
  refine ⟨h.mem, h.func, fun t ht n hn a _ hv ↦ ?_⟩
  obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
  have he : seq v t n = a := (h.at_iff ht hn).mp hv
  refine ⟨he ▸ h.pool ht n, fun m hm hw ↦ ?_⟩
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  exact congrArg _ (h.inj ht (he.trans ((h.at_iff ht hm).mp hw).symm))

/-- Keep a basis of labels, and replace anything else by a default basis. -/
private def listTest : Requirement.{u} where
  test V _ _ v x u := ∃ S ∈ V, ∃ Z ∈ V, ∃ d ∈ V, ∃ L ∈ V,
    x = ZFSet.pair (ZFSet.pair S Z) (ZFSet.pair d L) ∧
      ((Good V S Z L v ∧ u ∈ v) ∨ (¬ Good V S Z L v ∧ u ∈ d))
  uniform := by
    unfold Good
    uform_auto [Term.generated]

/-- The test reads the given list if it is a basis, and the default otherwise. -/
private theorem listTest_iff {V : Set ZFSet.{u}} [TransitiveModel V] {w u : ZFSet.{u}} (hS : S ∈ V)
    (hZ : Z ∈ V) (hd : d ∈ V) (hL : L ∈ V) :
    listTest.test V w v (ZFSet.pair (ZFSet.pair S Z) (ZFSet.pair d L)) u ↔
      (Good V S Z L v ∧ u ∈ v) ∨ (¬ Good V S Z L v ∧ u ∈ d) := by
  constructor
  · rintro ⟨S', -, Z', -, d', -, L', -, he, h⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₂
    exact h
  exact fun h ↦ ⟨S, hS, Z, hZ, d, hd, L, hL, rfl, h⟩

/-- Restrict a test by `α`, and replace anything which is not a test by the empty set. -/
private def testOnly (α : Requirement.{u}) : Requirement.{u} where
  test V _ _ e x u := ∃ S ∈ V, ∃ Z ∈ V, ∃ g ∈ V, x = ZFSet.pair (ZFSet.pair S Z) g ∧
    e ∈ CaptureTraces.generated V S Z ∧ α.test V e e g u
  uniform := by uform_auto [Term.generated, α.uniform]

/-- The restricted test asks that the input is a test accepted by `α`. -/
private theorem testOnly_iff {V : Set ZFSet.{u}} [TransitiveModel V] {α : Requirement.{u}}
    {w e g u : ZFSet.{u}} (hS : S ∈ V) (hZ : Z ∈ V) (hg : g ∈ V) :
    (testOnly α).test V w e (ZFSet.pair (ZFSet.pair S Z) g) u ↔
      e ∈ CaptureTraces.generated V S Z ∧ α.test V e e g u := by
  constructor
  · rintro ⟨S', -, Z', -, g', -, he, h⟩
    obtain ⟨h₁, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h₁
    exact h
  exact fun h ↦ ⟨S, hS, Z, hZ, g, hg, rfl, h⟩

/-- The table `U` repairs codes for exams at all cuts of a family of orders: `U` lists a
table for the arrays of labels and a table for the coefficients, with their parameters. -/
def ExamTable (Q : ForcingFamily M.carrier D) (X S Y U : ZFSet.{u}) : Prop :=
  ∃ T₁ T₂ a d k, U = ZFSet.pair (ZFSet.pair T₁ T₂) (ZFSet.pair a (ZFSet.pair d k)) ∧
    ∀ i, ∀ hi : i ∈ D, ∀ A F, CaptureEvents.Code (Q.poset i hi) S A →
      CaptureEvents.Code (Q.poset i hi) S F → ∀ r b : ℕ,
      let A' := codeAt T₁ i A (ZFSet.pair a (ZFSet.pair d (apply Y i)))
      let F' := codeAt T₂ i F (ZFSet.pair a (guardToken k r b))
      ExamCodes (Q.poset i hi) X S (apply Y i) A' F' ∧
      (∀ y : (Q.poset i hi).Generics, ∀ t, ProbeBound (matrix (exam (eval S F' y.val) t) r) b) ∧
      ∀ y : (Q.poset i hi).Generics,
        (Germ.Basis S (tests (M.extend _ y.property).carrier X S) (apply Y i) (eval S A y.val) →
          eval S A' y.val = eval S A y.val) ∧
        (eval S F y.val ∈ tests (M.extend _ y.property).carrier X S →
          ∀ t, ProbeBound (matrix (exam (eval S F y.val) t) r) b →
            exam (eval S F' y.val) t = exam (eval S F y.val) t)

/-- Codes in an elementary model containing the table can be repaired in that model. -/
theorem ExamTable.repair {Q : ForcingFamily M.carrier D} (h : ExamTable Q X S Y U)
    (hN : ElemModel M.carrier θ N) (hU : U ∈ N) (hY : Y ∈ N) (hi : i ∈ D) (hi' : i ∈ N)
    (hA : CaptureEvents.Code (Q.poset i hi) S A) (hA' : A ∈ N)
    (hF : CaptureEvents.Code (Q.poset i hi) S F) (hF' : F ∈ N) (r b : ℕ) :
    ∃ A' ∈ N, ∃ F' ∈ N, ExamCodes (Q.poset i hi) X S (apply Y i) A' F' ∧
      (∀ y : (Q.poset i hi).Generics, ∀ t, ProbeBound (matrix (exam (eval S F' y.val) t) r) b) ∧
      ∀ y : (Q.poset i hi).Generics,
        (Germ.Basis S (tests (M.extend _ y.property).carrier X S) (apply Y i) (eval S A y.val) →
          eval S A' y.val = eval S A y.val) ∧
        (eval S F y.val ∈ tests (M.extend _ y.property).carrier X S →
          ∀ t, ProbeBound (matrix (exam (eval S F y.val) t) r) b →
            exam (eval S F' y.val) t = exam (eval S F y.val) t) := by
  obtain ⟨T₁, T₂, a, d, k, rfl, h⟩ := h
  obtain ⟨hT, hp⟩ := hN.unpair hU
  obtain ⟨h₁, h₂⟩ := hN.unpair hT
  obtain ⟨ha, hp⟩ := hN.unpair hp
  obtain ⟨hd, hk⟩ := hN.unpair hp
  have hn (n : ℕ) := hN.omega_sub (zfNat_mem_omega n)
  exact ⟨_, codeAt_mem hN h₁ hi' hA' (hN.pair ha (hN.pair hd (hN.lookup hY hi'))),
    _, codeAt_mem hN h₂ hi' hF' (hN.pair ha (hN.pair hk (hN.pair (hn r) (hn b)))),
    h i hi A F hA hF r b⟩

/-- There is a table repairing the codes at all cuts, for any sequence of alphabets
containing the natural numbers. -/
theorem exists_examTable (Q : ForcingFamily M.carrier D) (hD : D ∈ M.carrier)
    (b : Base M.carrier X S) (hsec : Sections M.carrier X)
    (hs : Stored M.carrier S (tests M.carrier X S))
    (hsec' : ∀ i, ∀ hi : i ∈ D, ∀ y : (Q.poset i hi).Generics,
      Sections (M.extend _ y.property).carrier X)
    (hY : Y ∈ M.carrier) (hsub : ∀ i ∈ D, ZFSet.omega ⊆ apply Y i ∧ apply Y i ⊆ S) :
    ∃ U ∈ M.carrier, ExamTable Q X S Y U := by
  let m := language (b.frame hsec)
  have hnum : Numerical m := numerical (b.frame hsec) hs
  obtain ⟨α, k, hk, hα⟩ := guard_test (m := m) hs
  obtain ⟨d, hdb, -⟩ := Germ.common_basis (b.frame hsec) hs (b.frame hsec).naturals
    (fun _ h ↦ h) Set.finite_empty (fun _ h ↦ h.elim)
  have hSM := b.mem_S
  have hZ := tests_mem b.mem_X b.mem_S
  have hdM := trans hZ hdb.mem
  have hb := pair_mem hSM hZ
  have hP := powersetIn_mem hSM
  obtain ⟨T₁, hT₁, h₁⟩ := exists_codeTable Q listTest hD hSM
    (prod_mem (singleton_mem hb) (prod_mem (singleton_mem hdM) hP))
  obtain ⟨T₂, hT₂, h₂⟩ := exists_codeTable Q (testOnly α) hD hSM
    (prod_mem (singleton_mem hb) (prod_mem (singleton_mem hk) (prod_mem omega_mem omega_mem)))
  refine ⟨_, pair_mem (pair_mem hT₁ hT₂) (pair_mem hb (pair_mem hdM hk)),
    T₁, T₂, _, d, k, rfl, fun i hi A F hA hF r c ↦ ?_⟩
  obtain ⟨hω, hLS⟩ := hsub i hi
  have hL := apply_mem hY (trans hD hi)
  have hn (n : ℕ) : zfNat n ∈ M.carrier := trans omega_mem (zfNat_mem_omega n)
  have hgM : guardToken k r c ∈ M.carrier := pair_mem hk (pair_mem (hn r) (hn c))
  have a₁ := h₁ i hi A hA (ZFSet.pair (ZFSet.pair S (tests M.carrier X S))
    (ZFSet.pair d (apply Y i))) (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl,
      ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl,
        (mem_powersetIn hSM).mpr ⟨hL, hLS⟩⟩⟩)
  have a₂ := h₂ i hi F hF (ZFSet.pair (ZFSet.pair S (tests M.carrier X S)) (guardToken k r c))
    (ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.mem_singleton.mpr rfl, ZFSet.pair_mem_prod.mpr
        ⟨zfNat_mem_omega r, zfNat_mem_omega c⟩⟩⟩)
  let A' := codeAt T₁ i A (ZFSet.pair (ZFSet.pair S (tests M.carrier X S))
    (ZFSet.pair d (apply Y i)))
  let F' := codeAt T₂ i F (ZFSet.pair (ZFSet.pair S (tests M.carrier X S)) (guardToken k r c))
  have hv (y : (Q.poset i hi).Generics) : M.carrier ⊆ (M.extend _ y.property).carrier :=
    subset_genericExtension _ y.property.one_mem
  have hgen (y : (Q.poset i hi).Generics) := b.generated_extension (hv y) hsec
  have hdef (y : (Q.poset i hi).Generics) :
      Germ.Basis S (tests (M.extend _ y.property).carrier X S) (apply Y i) d :=
    ⟨⟨b.tests_mono (hv y) hdb.mem, hdb.func⟩, hdb.inj, fun _ ht n ↦ hω (hdb.pool ht n)⟩
  have e₁ (y : (Q.poset i hi).Generics) :
      Germ.Basis S (tests (M.extend _ y.property).carrier X S) (apply Y i)
        (eval S A' y.val) ∧
      (Germ.Basis S (tests (M.extend _ y.property).carrier X S) (apply Y i) (eval S A y.val) →
        eval S A' y.val = eval S A y.val) := by
    have h (u) := (a₁.2 y u).trans (and_congr_right fun _ ↦
      listTest_iff (hv y hSM) (hv y hZ) (hv y hdM) (hv y hL))
    simp only [good_iff (hgen y)] at h
    by_cases hg : Germ.Basis S (tests (M.extend _ y.property).carrier X S) (apply Y i)
        (eval S A y.val)
    · have he : eval S A' y.val = eval S A y.val := ZFSet.ext fun u ↦
        (h u).trans ⟨fun hu ↦ (hu.2.resolve_right fun h ↦ h.1 hg).2,
          fun hu ↦ ⟨(ZFSet.mem_sep.mp hu).1, .inl ⟨hg, hu⟩⟩⟩
      exact ⟨he ▸ hg, fun _ ↦ he⟩
    have he : eval S A' y.val = d := ZFSet.ext fun u ↦
      (h u).trans ⟨fun hu ↦ (hu.2.resolve_left fun h ↦ hg h.1).2,
        fun hu ↦ ⟨b.test_sub hdb.mem hu, .inr ⟨hg, hu⟩⟩⟩
    exact ⟨he ▸ hdef y, fun h ↦ (hg h).elim⟩
  have e₂ (y : (Q.poset i hi).Generics) :
      (eval S F y.val ∈ tests (M.extend _ y.property).carrier X S ∧
        eval S F' y.val = guard (eval S F y.val) r c) ∨
      (eval S F y.val ∉ tests (M.extend _ y.property).carrier X S ∧
        eval S F' y.val = ∅) := by
    have h (u) := (a₂.2 y u).trans (and_congr_right fun _ ↦
      testOnly_iff (α := α) (hv y hSM) (hv y hZ) (hv y hgM))
    simp only [← hgen y, hα] at h
    by_cases ht : eval S F y.val ∈ tests (M.extend _ y.property).carrier X S
    · exact .inl ⟨ht, ZFSet.ext fun u ↦ (h u).trans ⟨fun hu ↦ hu.2.2, fun hu ↦
        ⟨(ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hu).1).1, ht, hu⟩⟩⟩
    exact .inr ⟨ht, ZFSet.ext fun u ↦ (h u).trans
      ⟨fun hu ↦ (ht hu.2.1).elim, fun hu ↦ (ZFSet.notMem_empty _ hu).elim⟩⟩
  have hempty (t : ZFSet.{u}) : ProbeBound (matrix (exam ∅ t) r) c := by
    have hz : guard ∅ r c = ∅ := ZFSet.ext fun u ↦
      ⟨fun h ↦ (ZFSet.mem_sep.mp h).1, fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
    exact hz ▸ guard_bound ∅ t r c
  refine ⟨⟨⟨a₁.1, fun y ↦ (e₁ y).1.toArray, fun y _ ht ↦ (e₁ y).1.pool ht⟩,
    fun y _ ht ↦ (e₁ y).1.inj ht, (configuration_iff b hsec).mpr ⟨a₂.1, fun G hg ↦ ?_⟩⟩,
    fun y t ↦ ?_, fun y ↦ ⟨(e₁ y).2, fun ht t hb ↦ ?_⟩⟩
  · let y : (Q.poset i hi).Generics := ⟨G, hg⟩
    change eval S _ y.val ∈ tests (M.extend _ y.property).carrier X S
    have hal := (b.lift (hv y)).algebra (hsec' i hi y)
    rcases e₂ y with ⟨ht, he⟩ | ⟨-, he⟩ <;> rw [he]
    · have := numerical_enlarge (m := m) hal (b.tests_mono (hv y))
      exact guard_mem (m := m.enlarge hal (b.tests_mono (hv y))) ht r c
    have h := (b.lift (hv y)).closed.join ∅ (empty_mem _) (ZFSet.empty_subset _)
      isCountableIn_empty
    rwa [ZFSet.sUnion_empty] at h
  · rcases e₂ y with ⟨-, he⟩ | ⟨-, he⟩ <;> rw [he]
    exacts [guard_bound _ _ _ _, hempty t]
  rcases e₂ y with ⟨-, he⟩ | ⟨hn, -⟩
  · rw [he, guard_eq hb]
  exact (hn ht).elim

end TopologyByExample.Forcing.CaptureSmall.Program
