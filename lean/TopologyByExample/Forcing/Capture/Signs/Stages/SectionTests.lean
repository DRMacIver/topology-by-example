/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Small.Arithmetic
public import TopologyByExample.Forcing.Capture.Signs.Small.AlphabetLimits
public import TopologyByExample.Forcing.Capture.Signs.Small.JointTables
public import TopologyByExample.Forcing.Capture.Signs.Stages.ModelArithmetic
import TopologyByExample.Forcing.Iteration.Listing

/-!
# Sections of the tests of an elementary submodel

The tests of an elementary submodel are closed under the operations of the
test calculus, except that only constants of the submodel are available. The
sections of these tests at arbitrary configurations form an algebra. It
contains all arithmetic on hereditarily finite sets, because the graphs of the
primitive recursive functions belong to the submodel, so the numerical
language applies to it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open TransitiveModel Elementary Capture.Trace

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N S X B : ZFSet.{u}}
  {P Q : ZFSet.{u} → Prop} {f g : ZFSet.{u} → ZFSet.{u}}

/-- The sections of the tests in `N`, at all configurations. -/
def sections (N S B : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun A ↦ ∃ E ∈ N, E ∈ B ∧ ∃ c ∈ S, ∀ z ∈ S, z ∈ A ↔ ZFSet.pair c z ∈ E) B

/-- The sections are tests. -/
theorem sections_sub : sections N S B ⊆ B := ZFSet.sep_subset

/-- A formula read from sections is read from tests. -/
theorem Read.of_sections {R : (ℕ → ZFSet.{u}) → Prop} (h : Read S (sections N S B) R) :
    Read S B R := fun e he ↦ sections_sub (h e he)

/-- A section of a test in `N`. -/
theorem section_test (a : Algebra S B) {E c : ZFSet.{u}} (hE : E ∈ N) (hB : E ∈ B) (hc : c ∈ S)
    (h : ∀ z ∈ S, P z ↔ ZFSet.pair c z ∈ E) : Test S (sections N S B) P := by
  have ht : Test S B P := (a.pred hB (.pair (.const hc) .var)).of_iff fun z hz ↦ (h z hz).symm
  exact ZFSet.mem_sep.mpr ⟨ht, E, hE, hB, c, hc, fun z hz ↦
    ZFSet.mem_sep.trans ((and_iff_right hz).trans (h z hz))⟩

/-- Every test in the algebra is a section. -/
theorem test_section (h : Test S (sections N S B) P) :
    ∃ E ∈ N, E ∈ B ∧ ∃ c ∈ S, ∀ z ∈ S, P z ↔ ZFSet.pair c z ∈ E := by
  obtain ⟨-, E, hE, hB, c, hc, hh⟩ := ZFSet.mem_sep.mp h
  exact ⟨E, hE, hB, c, hc, fun z hz ↦ (ZFSet.mem_sep.trans (and_iff_right hz)).symm.trans (hh z hz)⟩

section Model

variable (hk : ElemModel V θ N) (hS : S ∈ N) (hB : B ∈ N) (a : Algebra S B)

include hk hB in
/-- A test gives a witness in the hereditary structure. -/
theorem test_witness (h : Unary S B P) :
    ∃ E ∈ HThetaSpace V θ, E ∈ B ∧ ∀ w ∈ S, w ∈ E ↔ P w :=
  ⟨_, hk.down (hk.member hB) h.test, h.test, fun _ hw ↦ ZFSet.mem_sep.trans (and_iff_right hw)⟩

include hk hS hB a

/-- Sections are closed under complements. -/
private theorem section_neg (h : Test S (sections N S B) P) :
    Test S (sections N S B) fun z ↦ ¬ P z := by
  obtain ⟨E, hE, hEB, c, hc, hh⟩ := test_section h
  have : ∃ E' ∈ N, E' ∈ B ∧ ∀ w ∈ S, w ∈ E' ↔ w ∉ E := by
    elem_witness
    exact test_witness hk hB (by trace_def a)
  obtain ⟨E', hE', hB', he⟩ := this
  exact section_test a hE' hB' hc fun z hz ↦
    (not_congr (hh z hz)).trans (he _ (a.pair hc hz)).symm

/-- Sections with different constants have a common pair of constants, so they are closed under
intersections. -/
private theorem section_conj (h : Test S (sections N S B) P) (h' : Test S (sections N S B) Q) :
    Test S (sections N S B) fun z ↦ P z ∧ Q z := by
  obtain ⟨E, hE, hEB, c, hc, hh⟩ := test_section h
  obtain ⟨F, hF, hFB, d, hd, hh'⟩ := test_section h'
  have : ∃ E' ∈ N, E' ∈ B ∧ ∀ w ∈ S, w ∈ E' ↔ ∃ c ∈ S, ∃ d ∈ S, ∃ u ∈ S, ∃ z ∈ S,
      u = ZFSet.pair c d ∧ w = ZFSet.pair u z ∧ ZFSet.pair c z ∈ E ∧ ZFSet.pair d z ∈ F := by
    elem_witness
    exact test_witness hk hB (by trace_def a)
  obtain ⟨E', hE', hB', he⟩ := this
  refine section_test a hE' hB' (a.pair hc hd) fun z hz ↦
    ((and_congr (hh z hz) (hh' z hz)).trans ?_).trans (he _ (a.pair (a.pair hc hd) hz)).symm
  constructor
  · exact fun ⟨h₁, h₂⟩ ↦ ⟨_, hc, _, hd, _, a.pair hc hd, _, hz, rfl, rfl, h₁, h₂⟩
  rintro ⟨_, -, _, -, _, -, _, -, rfl, he, h₁, h₂⟩
  obtain ⟨hp, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact ⟨h₁, h₂⟩

/-- Sections are closed under projections. -/
private theorem section_proj (h : Test S (sections N S B) P) :
    Test S (sections N S B) fun z ↦ ∃ y ∈ S, P (ZFSet.pair y z) := by
  obtain ⟨E, hE, hEB, c, hc, hh⟩ := test_section h
  have : ∃ E' ∈ N, E' ∈ B ∧ ∀ w ∈ S, w ∈ E' ↔ ∃ c ∈ S, ∃ z ∈ S, w = ZFSet.pair c z ∧
      ∃ y ∈ S, ZFSet.pair c (ZFSet.pair y z) ∈ E := by
    elem_witness [pair_pair_mem]
    exact test_witness hk hB (by trace_def a)
  obtain ⟨E', hE', hB', he⟩ := this
  refine section_test a hE' hB' hc fun z hz ↦ ?_
  rw [he _ (a.pair hc hz)]
  constructor
  · exact fun ⟨y, hy, h⟩ ↦ ⟨c, hc, z, hz, rfl, y, hy, (hh _ (a.pair hy hz)).mp h⟩
  rintro ⟨_, -, _, -, hp, y, hy, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  exact ⟨y, hy, (hh _ (a.pair hy hz)).mpr h⟩

omit [TransitiveModel V] hk hS hB in
/-- An expression is an expression without constants on a pair with one constant. -/
private theorem absorb (hf : Expr S f) :
    ∃ c ∈ S, ∃ g, Expr ∅ g ∧ ∀ z, f z = g (ZFSet.pair c z) := by
  induction hf with
  | var => exact ⟨∅, a.empty, _, .right .var, fun z ↦ by simp⟩
  | const h => exact ⟨_, h, _, .left .var, fun z ↦ by simp⟩
  | pair _ _ h h' =>
    obtain ⟨c, hc, g, hg, he⟩ := h
    obtain ⟨d, hd, g', hg', he'⟩ := h'
    refine ⟨_, a.pair hc hd, _, .pair (hg.comp (.pair (.left (.left .var)) (.right .var)))
      (hg'.comp (.pair (.right (.left .var)) (.right .var))), fun z ↦ by simp [he, he']⟩
  | left _ h => exact h.imp fun c ⟨hc, g, hg, he⟩ ↦ ⟨hc, _, .left hg, fun z ↦ by simp only [he]⟩
  | right _ h => exact h.imp fun c ⟨hc, g, hg, he⟩ ↦ ⟨hc, _, .right hg, fun z ↦ by simp only [he]⟩

/-- The graph of `f` is a test in `N`. -/
private def Graph (N S B : ZFSet.{u}) (f : ZFSet.{u} → ZFSet.{u}) : Prop :=
  ∃ G ∈ N, G ∈ B ∧ ∀ z ∈ S, ∀ y ∈ S, ZFSet.pair z y ∈ G ↔ f z = y

omit [TransitiveModel V] hk hS hB in
/-- A test of the submodel for the graph of a function on the space is its graph. -/
private theorem graph_of {R : ZFSet.{u} → ZFSet.{u} → Prop} (h : ∀ z ∈ S, ∀ y ∈ S, R z y ↔ f z = y)
    (hh : ∃ G ∈ N, G ∈ B ∧ ∀ w ∈ S, w ∈ G ↔ ∃ z ∈ S, ∃ y ∈ S, w = ZFSet.pair z y ∧ R z y) :
    Graph N S B f := by
  refine hh.imp fun G ⟨hG, hB, h'⟩ ↦ ⟨hG, hB, fun z hz y hy ↦ ?_⟩
  rw [h' _ (a.pair hz hy), ← h z hz y hy]
  refine ⟨fun ⟨_, _, _, _, he, hh⟩ ↦ ?_, fun h ↦ ⟨z, hz, y, hy, rfl, h⟩⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hh

/-- Graphs in the submodel are closed under composition. -/
private theorem graph_comp (hf : ∀ z ∈ S, f z ∈ S) (h : Graph N S B f) (h' : Graph N S B g) :
    Graph N S B fun z ↦ g (f z) := by
  obtain ⟨E, hE, hEB, he⟩ := h
  obtain ⟨F, hF, hFB, he'⟩ := h'
  refine graph_of a (R := fun z y ↦ ∃ u ∈ S, ZFSet.pair z u ∈ E ∧ ZFSet.pair u y ∈ F)
    (fun z hz y hy ↦ ⟨?_, fun h ↦ ⟨_, hf z hz, (he z hz _ (hf z hz)).mpr rfl,
      (he' _ (hf z hz) y hy).mpr h⟩⟩) ?_
  · rintro ⟨u, hu, h₁, h₂⟩
    rw [(he z hz u hu).mp h₁, (he' u hu y hy).mp h₂]
  elem_witness
  exact test_witness hk hB (by trace_def a)

/-- The graph of the first projection belongs to the submodel. -/
private theorem graph_left : Graph N S B fun z ↦ (unpack z).1 := by
  refine graph_of a (R := fun z y ↦ (∃ v ∈ S, z = ZFSet.pair y v) ∨
    (∀ u ∈ S, ∀ v ∈ S, ¬ z = ZFSet.pair u v) ∧ y = ∅) (fun z hz y hy ↦ ⟨?_, ?_⟩) ?_
  · rintro (⟨v, -, rfl⟩ | ⟨h, rfl⟩)
    · simp
    rcases unpack_cases z with he | he
    · exact (h _ (a.projections hz).1 _ (a.projections hz).2 he).elim
    exact congrArg Prod.fst he
  · rintro rfl
    refine or_iff_not_imp_left.mpr fun h ↦ ?_
    rcases unpack_cases z with he | he
    · exact (h ⟨_, (a.projections hz).2, he⟩).elim
    refine ⟨fun u _ v hv hp ↦ h ⟨v, hv, by rw [hp, unpack_pair]⟩, congrArg Prod.fst he⟩
  elem_witness
  exact test_witness hk hB (by trace_def a)

/-- The graph of the second projection belongs to the submodel. -/
private theorem graph_right : Graph N S B fun z ↦ (unpack z).2 := by
  refine graph_of a (R := fun z y ↦ (∃ u ∈ S, z = ZFSet.pair u y) ∨
    (∀ u ∈ S, ∀ v ∈ S, ¬ z = ZFSet.pair u v) ∧ y = ∅) (fun z hz y hy ↦ ⟨?_, ?_⟩) ?_
  · rintro (⟨v, -, rfl⟩ | ⟨h, rfl⟩)
    · simp
    rcases unpack_cases z with he | he
    · exact (h _ (a.projections hz).1 _ (a.projections hz).2 he).elim
    exact congrArg Prod.snd he
  · rintro rfl
    refine or_iff_not_imp_left.mpr fun h ↦ ?_
    rcases unpack_cases z with he | he
    · exact (h ⟨_, (a.projections hz).1, he⟩).elim
    refine ⟨fun u hu v _ hp ↦ h ⟨u, hu, by rw [hp, unpack_pair]⟩, congrArg Prod.snd he⟩
  elem_witness
  exact test_witness hk hB (by trace_def a)

/-- The graph of an expression without constants belongs to the submodel. -/
private theorem graph_expr (hf : Expr ∅ f) : Expr S f ∧ Graph N S B f := by
  induction hf with
  | var =>
    refine ⟨.var, graph_of a (R := fun z y ↦ z = y) (fun _ _ _ _ ↦ Iff.rfl) ?_⟩
    elem_witness
    exact test_witness hk hB (by trace_def a)
  | const h => exact (ZFSet.notMem_empty _ h).elim
  | left _ h =>
    exact ⟨.left h.1, graph_comp hk hS hB a (fun _ hz ↦ h.1.mem a.toDomain hz) h.2
      (graph_left hk hS hB a)⟩
  | right _ h =>
    exact ⟨.right h.1, graph_comp hk hS hB a (fun _ hz ↦ h.1.mem a.toDomain hz) h.2
      (graph_right hk hS hB a)⟩
  | pair _ _ h h' =>
    obtain ⟨hf, E, hE, hEB, he⟩ := h
    obtain ⟨hg, F, hF, hFB, he'⟩ := h'
    refine ⟨.pair hf hg, graph_of a (R := fun z y ↦ ∃ u ∈ S, ∃ v ∈ S, y = ZFSet.pair u v ∧
      ZFSet.pair z u ∈ E ∧ ZFSet.pair z v ∈ F) (fun z hz y hy ↦ ⟨?_, ?_⟩) ?_⟩
    · rintro ⟨u, hu, v, hv, rfl, h₁, h₂⟩
      rw [(he z hz u hu).mp h₁, (he' z hz v hv).mp h₂]
    · rintro rfl
      have hu := hf.mem a.toDomain hz
      have hv := hg.mem a.toDomain hz
      exact ⟨_, hu, _, hv, rfl, (he _ hz _ hu).mpr rfl, (he' _ hz _ hv).mpr rfl⟩
    elem_witness
    exact test_witness hk hB (by trace_def a)

/-- Tests in `N` can be read at the value of any expression. -/
private theorem section_expr {A : ZFSet.{u}} (hA : A ∈ N) (hAB : A ∈ B) (hf : Expr S f) :
    Test S (sections N S B) fun z ↦ f z ∈ A := by
  obtain ⟨c, hc, g, hg, he⟩ := absorb a hf
  obtain ⟨hg', G, hG, hGB, hh⟩ := graph_expr hk hS hB a hg
  have : ∃ E ∈ N, E ∈ B ∧ ∀ w ∈ S, w ∈ E ↔ ∃ y ∈ S, ZFSet.pair w y ∈ G ∧ y ∈ A := by
    elem_witness
    exact test_witness hk hB (by trace_def a)
  obtain ⟨E, hE, hEB, h⟩ := this
  refine section_test a hE hEB hc fun z hz ↦ ?_
  have hp := a.pair hc hz
  rw [h _ hp, he]
  refine ⟨fun h ↦ ⟨_, hg'.mem a.toDomain hp, (hh _ hp _ (hg'.mem a.toDomain hp)).mpr rfl, h⟩, ?_⟩
  exact fun ⟨y, hy, h₁, h₂⟩ ↦ (hh _ hp _ hy).mp h₁ ▸ h₂

/-- The sections of the tests in an elementary submodel are closed under the test calculus. -/
theorem sections_algebra : Algebra S (sections N S B) where
  toDomain := a.toDomain
  sub A hA := a.sub (ZFSet.mem_sep.mp hA).1
  neg _ := section_neg hk hS hB a
  conj _ _ := section_conj hk hS hB a
  proj _ := section_proj hk hS hB a
  pred A hA f hf := by
    obtain ⟨-, E, hE, hEB, c, hc, h⟩ := ZFSet.mem_sep.mp hA
    exact (section_expr hk hS hB a hE hEB (.pair (.const hc) hf)).of_iff fun z hz ↦
      (h _ (hf.mem a.toDomain hz)).symm
  eq f g hf hg := by
    have : ∃ E ∈ N, E ∈ B ∧ ∀ w ∈ S, w ∈ E ↔ ∃ x ∈ S, w = ZFSet.pair x x := by
      elem_witness
      exact test_witness hk hB (by trace_def a)
    obtain ⟨E, hE, hEB, h⟩ := this
    refine (section_expr hk hS hB a hE hEB (.pair hf hg)).of_iff fun z hz ↦ ?_
    rw [h _ (a.pair (hf.mem a.toDomain hz) (hg.mem a.toDomain hz))]
    exact ⟨fun ⟨x, _, h⟩ ↦ (ZFSet.pair_inj.mp h).1.trans (ZFSet.pair_inj.mp h).2.symm,
      fun h ↦ ⟨_, hf.mem a.toDomain hz, congrArg _ h.symm⟩⟩
  mem f g hf hg := by
    have : ∃ E ∈ N, E ∈ B ∧ ∀ w ∈ S, w ∈ E ↔ ∃ x ∈ S, ∃ y ∈ S, w = ZFSet.pair x y ∧ x ∈ y := by
      elem_witness
      exact test_witness hk hB (by trace_def a)
    obtain ⟨E, hE, hEB, h⟩ := this
    refine (section_expr hk hS hB a hE hEB (.pair hf hg)).of_iff fun z hz ↦ ?_
    rw [h _ (a.pair (hf.mem a.toDomain hz) (hg.mem a.toDomain hz))]
    refine ⟨fun ⟨x, _, y, _, he, h⟩ ↦ ?_, fun h ↦
      ⟨_, hf.mem a.toDomain hz, _, hg.mem a.toDomain hz, rfl, h⟩⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
    exact h₁ ▸ h₂ ▸ h

/-- The tests in `N` are sections. -/
theorem section_of_mem {A : ZFSet.{u}} (hA : A ∈ N) (hAB : A ∈ B) :
    A ∈ sections N S B := by
  have h := section_expr hk hS hB a hA hAB .var
  rwa [Test, show ZFSet.sep (fun z ↦ z ∈ A) S = A from ZFSet.ext fun z ↦
    ZFSet.mem_sep.trans (and_iff_right_of_imp fun h ↦ a.sub hAB h)] at h

end Model

omit [TransitiveModel V] in
/-- Subsets of a finite configuration of the core given by an indexed list belong to the core. -/
private theorem core_list (F : Frame V S X B) {x : ZFSet.{u}} (hx : {y | y ∈ x}.Finite)
    {e : ZFSet.{u} → ZFSet.{u}} (he : ∀ y ∈ x, e y ∈ core F) :
    ∃ t ∈ core F, ∀ z, z ∈ t ↔ ∃ y ∈ x, z = e y := by
  have hh (z) : z ∈ ZFSet.sep (fun z ↦ ∃ y ∈ x, z = e y) (core F) ↔ ∃ y ∈ x, z = e y :=
    ZFSet.mem_sep.trans (and_iff_right_of_imp fun ⟨y, hy, h⟩ ↦ h ▸ he y hy)
  refine ⟨_, (Core.domain F).finite ((hx.image e).subset fun z hz ↦ ?_) ZFSet.sep_subset, hh⟩
  obtain ⟨y, hy, rfl⟩ := (hh z).mp hz
  exact ⟨y, hy, rfl⟩

/-- Transitive families of finite sets closed under finite subsets are all equal. -/
private theorem domain_subset {H K : ZFSet.{u}} (h : Domain H)
    (hf : ∀ x ∈ H, {y | y ∈ x}.Finite) (h' : Domain K) : H ⊆ K := by
  intro x
  induction x using ZFSet.inductionOn with
  | _ x ih => exact fun hx ↦ h'.finite (hf x hx) fun y hy ↦ ih y hy (h.trans hx hy)

/-- The core belongs to every elementary submodel of a structure containing it. -/
theorem core_mem (hk : ElemModel V θ N) (F : Frame V S X B) (hB : B ∈ N) : core F ∈ N := by
  have hω := hk.omega_in
  have he := hk.empty
  have hH := hk.down (hk.member hB) (Core.test F)
  have : ∃ H ∈ N, (∀ x ∈ H, ∀ y ∈ x, y ∈ H) ∧ ∅ ∈ H ∧
      (∀ x ∈ H, ∀ y ∈ H, ∃ z ∈ H, ∀ w ∈ H, w ∈ z ↔ w = x ∨ w ∈ y) ∧
      ∀ x ∈ H, ∃ n ∈ ZFSet.omega, ∃ f ∈ H, ∀ y ∈ x, ∃ m ∈ n, ZFSet.pair m y ∈ f ∧
        ∀ y' ∈ x, ZFSet.pair m y' ∈ f → y' = y := by
    elem_witness
    have hd := Core.domain F
    refine ⟨_, hH, fun x hx y hy ↦ hd.trans hx hy, hd.empty, fun x hx y hy ↦
      ⟨_, hd.insert hx (hd.trans hy) (Core.small F hy).1, fun w _ ↦ ZFSet.mem_insert_iff⟩,
      fun x hx ↦ ?_⟩
    have hf := (Core.small F hx).1
    obtain ⟨e, he⟩ := Set.countable_iff_exists_injOn.mp hf.countable
    obtain ⟨n, hn⟩ := (hf.image e).bddAbove
    obtain ⟨t, ht, h⟩ := core_list F hf (e := fun y ↦ ZFSet.pair (zfNat (e y)) y) fun y hy ↦
      hd.pair (hd.nat (zfNat_mem_omega _)) (hd.trans hx hy)
    refine ⟨_, zfNat_mem_omega (n + 1), t, ht, fun y hy ↦ ⟨_, zfNat_mem_iff.mpr
      (Nat.lt_succ_of_le (hn ⟨y, hy, rfl⟩)), (h _).mpr ⟨y, hy, rfl⟩, fun y' hy' h' ↦ ?_⟩⟩
    obtain ⟨z, hz, hp⟩ := (h _).mp h'
    obtain ⟨h₁, rfl⟩ := ZFSet.pair_inj.mp hp
    exact he hy' hy (zfNat_injective h₁.symm)
  obtain ⟨H, hHN, h₁, h₂, h₃, h₄⟩ := this
  have hfin x (hx : x ∈ H) : {y | y ∈ x}.Finite := by
    obtain ⟨n, hn, f, -, h⟩ := h₄ x hx
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    choose! m hm hp hu using h
    have hfn : {y | y ∈ zfNat.{u} n}.Finite := Set.encard_ne_top_iff.mp (by
      rw [show {x | x ∈ zfNat.{u} n}.encard = _ from PartitionForcing.size_zfNat _]
      exact ENat.natCast_ne_top _)
    refine .of_injOn (f := m) (fun y hy ↦ hm y hy) (fun y hy y' hy' he ↦ ?_) hfn
    exact hu y' hy' y hy (he ▸ hp y hy)
  have hd : Domain H := by
    refine ⟨fun x hx y ↦ h₁ x hx y, fun t ht hs ↦ ?_⟩
    have (T : Set ZFSet.{u}) (hT : T.Finite) (hs : ∀ y ∈ T, y ∈ H) :
        ∃ z ∈ H, ∀ w, w ∈ z ↔ w ∈ T := by
      induction T, hT using Set.Finite.induction_on with
      | empty => exact ⟨∅, h₂, by simp⟩
      | @insert a T _ _ ih =>
        obtain ⟨z, hz, h⟩ := ih fun y hy ↦ hs y (.inr hy)
        obtain ⟨z', hz', h'⟩ := h₃ a (hs a (.inl rfl)) z hz
        refine ⟨z', hz', fun w ↦ ⟨fun hw ↦ ?_, fun hw ↦ ?_⟩⟩
        · exact ((h' w (h₁ _ hz' _ hw)).mp hw).imp id (h w).mp
        exact (h' w (hs w hw)).mpr (hw.imp id (h w).mpr)
    obtain ⟨z, hz, h⟩ := this _ ht fun y hy ↦ hs hy
    rwa [show t = z from ZFSet.ext fun w ↦ (h w).symm]
  rwa [show core F = H from subset_antisymm
    (domain_subset (Core.domain F) (fun x hx ↦ (Core.small F hx).1) hd)
    (domain_subset hd hfin (Core.domain F))]

omit [TransitiveModel V] in
/-- Two configurations of the core have the same size if a relation in the core matches them. -/
theorem size_eq_iff (F : Frame V S X B) {x y : ZFSet.{u}} (hx : x ∈ core F)
    (hy : y ∈ core F) : PartitionForcing.size x = PartitionForcing.size y ↔
      ∃ f ∈ core F, (∀ u ∈ x, ∃ v ∈ y, ZFSet.pair u v ∈ f) ∧
        (∀ v ∈ y, ∃ u ∈ x, ZFSet.pair u v ∈ f) ∧ ∀ u ∈ x, ∀ u' ∈ x, ∀ v ∈ y, ∀ v' ∈ y,
          ZFSet.pair u v ∈ f → ZFSet.pair u' v' ∈ f → (u = u' ↔ v = v') := by
  have hd := Core.domain F
  constructor
  · intro h
    have hf := (Core.small F hx).1
    obtain ⟨e, he⟩ := hf.exists_bijOn_of_encard_eq (t := {v | v ∈ y}) h
    obtain ⟨t, ht, hh⟩ := core_list F hf (e := fun u ↦ ZFSet.pair u (e u)) fun u hu ↦
      hd.pair (hd.trans hx hu) (hd.trans hy (he.mapsTo hu))
    have hp {u v} (h : ZFSet.pair u v ∈ t) : v = e u := by
      obtain ⟨_, _, h⟩ := (hh _).mp h
      obtain ⟨rfl, h⟩ := ZFSet.pair_inj.mp h
      exact h
    refine ⟨t, ht, fun u hu ↦ ⟨_, he.mapsTo hu, (hh _).mpr ⟨u, hu, rfl⟩⟩, fun v hv ↦ ?_,
      fun u hu u' hu' v _ v' _ h h' ↦ ?_⟩
    · obtain ⟨u, hu, rfl⟩ := he.surjOn hv
      exact ⟨u, hu, (hh _).mpr ⟨u, hu, rfl⟩⟩
    rw [hp h, hp h']
    exact (he.injOn.eq_iff hu hu').symm
  rintro ⟨f, -, h₁, h₂, h₃⟩
  choose! e he hp using h₁
  have hb : Set.BijOn e {u | u ∈ x} {v | v ∈ y} := by
    refine ⟨fun u hu ↦ he u hu, fun u hu u' hu' h ↦ ?_, fun v hv ↦ ?_⟩
    · exact (h₃ u hu u' hu' _ (he u hu) _ (he u' hu') (hp u hu) (hp u' hu')).mpr h
    obtain ⟨u, hu, h⟩ := h₂ v hv
    exact ⟨u, hu, (h₃ u hu u hu _ (he u hu) _ hv (hp u hu) h).mp rfl⟩
  exact (hb.image_eq ▸ hb.injOn.encard_image).symm

section Language

variable (hk : ElemModel V θ N) (hS : S ∈ N) (hB : B ∈ N) (F : Frame V S X B)

/-- The numerical language on the sections of the tests in an elementary submodel. -/
def sectionLanguage : Language.{u} :=
  ⟨S, sections N S B, sections_algebra hk hS hB F.alg,
    section_of_mem hk hS hB F.alg hk.omega_in F.naturals, core F,
    section_of_mem hk hS hB F.alg (core_mem hk F hB) (Core.test F), Core.domain F,
    fun _ hx ↦ (Core.small F hx).1⟩

/-- The language has all the arithmetic if the submodel contains the table of primitive
recursive functions. -/
theorem section_numerical (hs : Stored V S B) (hT : PartitionTight.primSet ∈ N) :
    Language.Numerical (sectionLanguage hk hS hB F) := by
  have a := F.alg
  have a' := sections_algebra hk hS hB a
  have hc := core_mem hk F hB
  have hcB := Core.test F
  constructor
  · intro f hf
    obtain ⟨g, hg, he⟩ := hk.exists_graph hT hf
    have hh {K} (hK : K ∈ N) (h : ∃ E ∈ HThetaSpace V θ, E ∈ B ∧ ∀ w ∈ S, w ∈ E ↔ w ∈ K ∧ w ∈ g) :
        ∃ E ∈ N, E ∈ B ∧ ∀ w ∈ S, w ∈ E ↔ w ∈ K ∧ w ∈ g := by
      elem_witness
      exact h
    have hgV := hk.inside hg
    obtain ⟨E, hE, hEB, h⟩ := hh hc
      (test_witness hk hB (Core.formula F hs (P := fun w ↦ w ∈ g) (by zfdef)))
    have hE' := section_of_mem hk hS hB a hE hEB
    have hb : Binary S (sections N S B) fun _ x ↦ x ∈ E := by trace_def a'
    refine Language.Arith.start (m := sectionLanguage hk hS hB F) hb ?_
    rintro _ _ ⟨⟨i, j⟩, k⟩
    have hk' := (sectionLanguage hk hS hB F).written ((i, j), k)
    exact ((h _ (Core.sub F hk')).trans (and_iff_right hk')).trans ((he _ _ _).trans eq_comm)
  have hh {K} (hc : K ∈ N) (hcB : K ∈ B) : ∃ E ∈ N, E ∈ B ∧ ∀ w ∈ S, w ∈ E ↔
      ∃ x ∈ K, ∃ y ∈ K, w = ZFSet.pair x y ∧ ∃ f ∈ K, (∀ u ∈ x, ∃ v ∈ y, ZFSet.pair u v ∈ f) ∧
        (∀ v ∈ y, ∃ u ∈ x, ZFSet.pair u v ∈ f) ∧ ∀ u ∈ x, ∀ u' ∈ x, ∀ v ∈ y, ∀ v' ∈ y,
          ZFSet.pair u v ∈ f → ZFSet.pair u' v' ∈ f → (u = u' ↔ v = v') := by
    elem_witness
    exact test_witness hk hB (by trace_def a)
  obtain ⟨E, hE, hEB, h⟩ := hh hc hcB
  have hE' := section_of_mem hk hS hB a hE hEB
  have hb : Binary S (sections N S B) fun x y ↦ ZFSet.pair x y ∈ E := by trace_def a'
  refine Read.of_iff a'.toDomain hb fun ρ hρ ↦ ?_
  refine (h _ (a.pair (hρ 0) (hρ 1))).trans ?_
  constructor
  · rintro ⟨x, hx, y, hy, he, hh⟩
    obtain ⟨h₀, h₁⟩ := ZFSet.pair_inj.mp he
    exact ⟨h₀ ▸ hx, h₁ ▸ hy, h₀ ▸ h₁ ▸ (size_eq_iff F hx hy).mpr hh⟩
  exact fun ⟨hx, hy, he⟩ ↦ ⟨_, hx, _, hy, rfl, (size_eq_iff F hx hy).mp he⟩

include hk hS hB in
/-- Limits along a family in the submodel preserve sections. -/
theorem section_measurable (a : Algebra S B) {U : ZFSet.{u}} (hU : U ∈ N)
    (hsub : ∀ p ∈ U, p ⊆ S) (hm : Measurable S B U) : Measurable S (sections N S B) U := by
  intro R hr
  have a' := sections_algebra hk hS hB a
  obtain ⟨E, hE, hEB, c, hc, he⟩ := test_section hr.test
  have hl : Binary S B fun c t ↦ Large U fun z ↦ ZFSet.pair c (ZFSet.pair t z) ∈ E := by
    have hh := hm (fun w z ↦ ZFSet.pair (unpack w).1 (ZFSet.pair (unpack w).2 z) ∈ E)
      (by trace_def a)
    have h : Read S B _ := hh.app (.pair (.var 0) (.var 1))
    simpa only [unpack_pair] using! h
  have : ∃ E' ∈ N, E' ∈ B ∧ ∀ w ∈ S, w ∈ E' ↔ ∃ c ∈ S, ∃ t ∈ S, w = ZFSet.pair c t ∧
      ∃ p ∈ U, ∀ z ∈ p, ZFSet.pair c (ZFSet.pair t z) ∈ E := by
    elem_witness [pair_pair_mem]
    refine test_witness hk hB ?_
    change Unary S B fun w ↦ ∃ c ∈ S, ∃ t ∈ S, w = ZFSet.pair c t ∧
      Large U fun z ↦ ZFSet.pair c (ZFSet.pair t z) ∈ E
    trace_def a [hl]
  obtain ⟨E', hE', hB', h⟩ := this
  refine Test.unary (section_test a hE' hB' hc fun t ht ↦ ?_) a'
  rw [h _ (a.pair hc ht)]
  have hh (p) (hp : p ∈ U) (z) (hz : z ∈ p) : R t z ↔ ZFSet.pair c (ZFSet.pair t z) ∈ E := by
    simpa using he _ (a.pair ht (hsub p hp hz))
  constructor
  · exact fun ⟨p, hp, h⟩ ↦ ⟨c, hc, t, ht, rfl, p, hp, fun z hz ↦ (hh p hp z hz).mp (h z hz)⟩
  rintro ⟨_, -, _, -, hq, p, hp, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hq
  exact ⟨p, hp, fun z hz ↦ (hh p hp z hz).mpr (h z hz)⟩

variable {hk hS hB F} in
/-- A filter generated by a family in the submodel decides the language if it decides the
language of the frame. -/
theorem section_decides {U : ZFSet.{u}} (hU : U ∈ N) (L : Germ.LetterFilter U S)
    (hsub : ∀ p ∈ U, p ⊆ S) (h : (language F).Decides L.filter) :
    (sectionLanguage hk hS hB F).Decides L.filter where
  points := h.points
  decide Q hq := h.decide Q (Read.of_sections hq)
  limits R hr := by
    have hm : Measurable S B U := fun R hr ↦ by simpa only [L.large] using! h.limits R hr
    simpa only [L.large] using! section_measurable hk hS hB F.alg hU hsub hm R hr

end Language

end TopologyByExample.Forcing.CaptureSmall
