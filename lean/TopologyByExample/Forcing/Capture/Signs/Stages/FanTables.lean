/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.ForcingModel
public import TopologyByExample.Forcing.Boolean.Elementary.Relations
public import TopologyByExample.Forcing.Capture.Steps.Fan.ChildLabels
public import TopologyByExample.Forcing.Capture.Steps.Fan.CompareLabels
public import TopologyByExample.Forcing.Capture.Steps.Fan.LabelRanks
public import TopologyByExample.Forcing.Capture.Steps.Fan.ParameterLabels
public import TopologyByExample.Forcing.Capture.Steps.Fan.TotalLabels
public import TopologyByExample.Forcing.Miller.Definable
public import TopologyByExample.Forcing.Capture.Signs.Stages.FanFlags
public import TopologyByExample.Forcing.Capture.Signs.Stages.ModelArithmetic
public import TopologyByExample.Forcing.Capture.Signs.Stages.NameArithmetic
public import TopologyByExample.Forcing.Capture.Signs.Stages.SectionTests
public import TopologyByExample.Forcing.Capture.Signs.Models.ArrayCode
import TopologyByExample.Forcing.Examples.CohenGaps
import TopologyByExample.Forcing.Iteration.Listing

/-!
# Labels at the children of a stem

Let `N` be an elementary submodel containing the table of labels of a fan order.
For an array of names with a code in `N` and a stem, the labels of the names at
the children of the stem form an array in `N`. The indicator of a Borel
name is such an array, so its limits at the children form a test in `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFan

open TransitiveModel Elementary CaptureFrame CaptureTraces CaptureIteration CaptureEvents
open Capture.Trace CaptureSmall CaptureSmall.Germ Filter ForcingPoset

variable {M : CTM.{u}} {F : System M.carrier} {S X T A E D s t x y z θ N T' L : ZFSet.{u}}

/-- The graph of the name at one index of an array of names. -/
def entryAt (P S A x : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun u ↦ ∃ p ∈ P, ∃ z ∈ S, u = ZFSet.pair p z ∧
    ZFSet.pair p (ZFSet.pair x z) ∈ A) (ZFSet.prod P S)

/-- Membership in the graph of one name. -/
theorem mem_entryAt {P p : ZFSet.{u}} :
    ZFSet.pair p z ∈ entryAt P S A x ↔ p ∈ P ∧ z ∈ S ∧ ZFSet.pair p (ZFSet.pair x z) ∈ A := by
  unfold entryAt
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨-, p', hp, z', hz, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hp, hz, h⟩
  exact fun ⟨hp, hz, h⟩ ↦ ⟨⟨hp, hz⟩, _, hp, _, hz, rfl, h⟩

/-- An entry of an array of names has the corresponding graph. -/
theorem realizes_entryAt {Q : ForcingPoset M.carrier} (h : ArrayCode Q X S T A)
    (b : Base M.carrier X S) (ht : t ∈ S) (j : ℕ) {a : Q.ElementName T}
    (ha : ∀ y : Q.Generics, a.eval y = seq (CaptureEvents.eval S A y.val) t j) :
    a.Realizes (entryAt Q.P S A (joinArg t j)) := by
  have hP := Q.P_mem
  have hS := b.mem_S
  have hA := h.code.mem
  have hj : joinArg t j ∈ M.carrier :=
    trans hS (b.domain.pair ht (b.domain.nat (zfNat_mem_omega j)))
  have hv (y : Q.Generics) (z) : Happens (entryAt Q.P S A (joinArg t j)) y.val z ↔
      a.eval y = z := by
    rw [ha y]
    refine Iff.trans ?_ ((h.array y).at_iff ht (zfNat_mem_omega j))
    refine Iff.trans ?_ h.code.eval_iff.symm
    refine exists_congr fun p ↦ and_congr_right fun hp ↦ mem_entryAt.trans ⟨fun h ↦ h.2.2, fun hh ↦
      ⟨y.property.subset hp, ?_, hh⟩⟩
    simpa using (b.domain.projections (ZFSet.pair_mem_prod.mp (h.code.sub hh)).2).2
  refine ⟨⟨?_, fun u hu ↦ ?_, fun p q z hqp hp ↦ ?_⟩, hv⟩
  · generalize joinArg t j = x at hj ⊢
    unfold entryAt
    exact sep_mem_of_definable (by zfdef) (prod_mem hP hS)
  · obtain ⟨p, hp, z, hz, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.mem_sep.mp hu).1
    obtain ⟨G, hg, hpG⟩ := exists_generic M Q hp
    exact ZFSet.pair_mem_prod.mpr ⟨hp, (hv ⟨G, hg⟩ z).mp ⟨p, hpG, hu⟩ ▸ a.mem _⟩
  obtain ⟨-, hz, h'⟩ := mem_entryAt.mp hp
  exact mem_entryAt.mpr ⟨hqp.mem_left, hz, h.code.down hqp h'⟩

/-- `f` is an array of labels at the children of `s` for the array of names `A`. The table
`L` of labels uses codes in `L'`. The labels do not have the tag `τ`. -/
def ChildLists (B S O D T' τ m s P A L L' f : ZFSet.{u}) : Prop :=
  f ∈ B ∧ ZFSet.IsFunc D S f ∧
  (∀ x ∈ S, ∀ i ∈ O, ∃ y ∈ T', ZFSet.pair (ZFSet.pair x i) y ∈ f ∧
    ∀ b ∈ S, ¬ y = ZFSet.pair τ b) ∧
  ∀ t ∈ S, ∀ j ∈ O, ∀ x ∈ S, x = ZFSet.pair t j → ∀ i ∈ O,
    ∃ y ∈ T', ∃ k ∈ O, ∃ q ∈ m, ∃ v ∈ q, ∃ d ∈ v, ∃ E ∈ L',
      ZFSet.pair (ZFSet.pair x i) y ∈ f ∧ q = ZFSet.pair k d ∧ d = snoc s i ∧
      (∀ u ∈ E, ∃ p ∈ P, ∃ z ∈ S, u = ZFSet.pair p z ∧ ZFSet.pair p (ZFSet.pair x z) ∈ A) ∧
      (∀ p ∈ P, ∀ z ∈ S, ZFSet.pair p (ZFSet.pair x z) ∈ A → ZFSet.pair p z ∈ E) ∧
      ZFSet.pair (ZFSet.pair k E) y ∈ L

/-- An elementary submodel containing the parameters has such an array. -/
theorem ChildLists.reflect {V : Set ZFSet.{u}} [TransitiveModel V]
    {B S O D T' τ m s P A L L' : ZFSet.{u}} (hk : ElemModel V θ N) (_ : B ∈ N) (_ : S ∈ N)
    (_ : O ∈ N) (_ : D ∈ N) (_ : T' ∈ N) (_ : τ ∈ N) (_ : m ∈ N) (_ : s ∈ N) (_ : P ∈ N)
    (_ : A ∈ N) (_ : L ∈ N) (_ : L' ∈ N)
    (h : ∃ f ∈ HThetaSpace V θ, ChildLists B S O D T' τ m s P A L L' f) :
    ∃ f ∈ N, ChildLists B S O D T' τ m s P A L L' f := by
  unfold ChildLists at h ⊢
  elem_witness [PureDelta0.isSnoc, pair_pair_mem, rnd_pureDelta0_pairPairMem]
  exact h

namespace Labelling

variable {B : ZFSet.{u}}

/-- The label does not depend on the code of the name. -/
theorem change (p : Labelling F S X B T) {a : F.poset.ElementName T} (ha : a.Realizes E)
    (hb : a.Realizes D) (h : p.Computes E s y) : p.Computes D s y := by
  have hs := (p.parts ha.code.mem h).1
  obtain ⟨z, -, hz⟩ := p.total hb hs
  rwa [(p.eq_iff ha hb h hz).mpr ((System.atStem_iff hs).mpr (.of_forall fun _ ↦ rfl))]

/-- The labelling of a fan and its table belong to an elementary submodel. -/
structure Inside (p : Labelling F S X (tests M.carrier X S) T) (θ N T' L : ZFSet.{u}) :
    Prop where
  /-- The configurations are based on the vertices. -/
  base : Base M.carrier X S
  /-- Sections are available. -/
  sections : Sections M.carrier X
  /-- The chain condition for traces. -/
  ccc : TraceCCC M.carrier X
  /-- Sections are available in the extensions. -/
  later : ∀ y : F.poset.Generics, Sections (M.extend _ y.property).carrier X
  /-- The order belongs to the submodel. -/
  forcing : ForcingModel F.poset θ N
  /-- The configurations belong to the submodel. -/
  space : S ∈ N
  /-- The tests belong to the submodel. -/
  algebra : tests M.carrier X S ∈ N
  /-- The numbering of the stems belongs to the submodel. -/
  numbering : p.m ∈ N
  /-- The vertex of the stage belongs to the submodel. -/
  tagged : p.b ∈ N
  /-- The table of labels belongs to the submodel. -/
  table : L ∈ N
  /-- The set of labels belongs to the submodel. -/
  labels : T' ∈ N
  /-- The incoming alphabet contains the natural numbers. -/
  naturals : ZFSet.omega ⊆ T
  /-- The incoming alphabet consists of labels. -/
  grow : T ⊆ T'
  /-- The table gives the labels at the numbered stems. -/
  read : ∀ k ∈ ZFSet.omega, ∀ E ∈ M.carrier, E ⊆ ZFSet.prod F.poset.P T → ∀ y ∈ T',
    LabelAt L k E y ↔ p.Computes E (apply p.m k) y
  /-- All labels belong to the given set. -/
  range : ∀ E ∈ M.carrier, ∀ s y, p.Computes E s y → y ∈ T'

namespace Inside

variable {p : Labelling F S X (tests M.carrier X S) T} (h : p.Inside θ N T' L)

include h

/-- Stems belong to the submodel. -/
theorem stem_mem (hs : s ∈ finSeqs ZFSet.omega) : s ∈ N := by
  obtain ⟨k, hk, rfl⟩ := p.numbers.onto s hs
  exact h.forcing.toElemModel.lookup h.numbering (h.forcing.toElemModel.omega_sub hk)

/-- An array of names has a labelling. -/
theorem exists_parameters (ha : ArrayCode F.poset X S T A) :
    ∃ (v : ZFSet.{u} → F.poset.ElementName T) (A' : ZFSet.{u})
      (l : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}), Parameters p A' v l ∧ ∀ t ∈ S, ∀ j,
        (v (joinArg t j)).Realizes (entryAt F.poset.P S A (joinArg t j)) ∧
        ∀ y : F.poset.Generics, (v (joinArg t j)).eval y =
          seq (CaptureEvents.eval S A y.val) t j := by
  obtain ⟨v, ⟨A', hA', hv⟩, hb, he⟩ := ha.names h.base p.alphabet p.sub h.later
  obtain ⟨l, hl⟩ := p.parameters h.base h.sections h.ccc hA' hv hb
  exact ⟨v, A', l, hl, fun t ht j ↦
    ⟨realizes_entryAt ha h.base ht j fun y ↦ he y t ht j, fun y ↦ he y t ht j⟩⟩

/-- The labels of an array of names at the children of a stem form an array of the submodel. -/
theorem children (hA : A ∈ N) (ha : ArrayCode F.poset X S T A) (hs : s ∈ finSeqs ZFSet.omega) :
    ∃ f ∈ N, Germ.Array S (tests M.carrier X S) f ∧
      (∀ x ∈ S, ∀ i, seq f x i ∈ T' ∧ ¬ HasTag (ZFSet.pair p.b s) (seq f x i)) ∧
      ∀ t ∈ S, ∀ j i, p.Computes (entryAt F.poset.P S A (joinArg t j)) (snoc s (zfNat i))
        (seq f (joinArg t j) i) := by
  have hk := h.forcing.toElemModel
  have hω := hk.omega_in
  have a := h.base.algebra h.sections
  obtain ⟨v, A', l, r, hv⟩ := h.exists_parameters ha
  obtain ⟨-, f, hf, hc⟩ := r.children (C := ZFSet.prod (finSeqs ZFSet.omega) S)
    (prod_mem (finSeqs_mem_of_mem omega_mem) h.base.mem_S) (fun s hs ↦ by
      obtain ⟨g, hg, hh⟩ := r.graph hs
      exact ⟨g, hg, fun t ht z hz ↦ (hh t ht z hz).trans
        (and_iff_right (ZFSet.pair_mem_prod.mpr ⟨hs, ht⟩)).symm⟩) hs
  have hc (x) (hx : x ∈ S) (i) (hi : i ∈ ZFSet.omega) :
      p.Computes (apply A' x) (snoc s i) (atLetter f x i) :=
    hc x hx i hi (ZFSet.pair_mem_prod.mpr ⟨snoc_mem_finSeqs hs hi, hx⟩)
  obtain ⟨L', hL', hLL⟩ : ∃ L' ∈ N, ∀ k E y, LabelAt L k E y → E ∈ L' := by
    refine ⟨_, hk.sUnion_mem (hk.sUnion_mem (hk.sUnion_mem (hk.sUnion_mem h.table))),
      fun k E y hl ↦ ?_⟩
    have (a b W : ZFSet.{u}) (hw : ZFSet.pair a b ∈ W) :
        a ∈ ZFSet.sUnion (ZFSet.sUnion W) ∧ b ∈ ZFSet.sUnion (ZFSet.sUnion W) := by
      have hp := ZFSet.mem_sUnion.mpr ⟨_, hw, ZFSet.mem_pair.mpr (.inr rfl)⟩
      exact ⟨ZFSet.mem_sUnion.mpr ⟨_, hp, ZFSet.mem_pair.mpr (.inl rfl)⟩,
        ZFSet.mem_sUnion.mpr ⟨_, hp, ZFSet.mem_pair.mpr (.inr rfl)⟩⟩
    exact (this _ _ _ (this _ _ _ hl).1).2
  have hsN := h.stem_mem hs
  have hτ := hk.pair h.tagged hsN
  have hB := h.algebra
  have hSN := h.space
  have hm := h.numbering
  have hP := h.forcing.points
  have hT := h.labels
  have hLN := h.table
  have hD := hk.prod_mem hSN hω
  have hex : ∃ f ∈ N, ChildLists (tests M.carrier X S) S ZFSet.omega (ZFSet.prod S ZFSet.omega) T'
      (ZFSet.pair p.b s) p.m s F.poset.P A L L' f := by
    have hw : ∃ f ∈ HThetaSpace M.carrier θ, ChildLists (tests M.carrier X S) S ZFSet.omega
        (ZFSet.prod S ZFSet.omega) T' (ZFSet.pair p.b s) p.m s F.poset.P A L L' f := by
      refine ⟨f, hk.down (hk.member hB) hf.mem, hf.mem, hf.func, fun x hx i hi ↦ ?_, ?_⟩
      · have hA' := (r.graphs x hx).code.mem
        refine ⟨_, h.range _ hA' _ _ (hc x hx i hi), (hf.at_iff hx hi).mpr rfl, fun b _ he ↦ ?_⟩
        exact p.fresh_child hA' hs (hc x hx i hi) (by rw [p.tag]; exact ⟨b, he⟩)
      rintro t ht _ hj _ hx rfl i hi
      obtain ⟨j, rfl⟩ := mem_omega_iff.mp hj
      obtain ⟨k, hk', he⟩ := p.numbers.onto _ (snoc_mem_finSeqs hs hi)
      have hE := (hv t ht j).1
      have hcE := p.change (r.graphs _ hx) hE (hc _ hx i hi)
      have hy := h.range _ hE.code.mem _ _ hcE
      have hl := (h.read k hk' _ hE.code.mem hE.code.sub _ hy).mpr (he ▸ hcE)
      refine ⟨_, hy, k, hk', _, pair_apply_mem (isFunction_of_isFunc p.numbers.fn)
        ((dom_eq_of_isFunc p.numbers.fn).symm ▸ hk'), {k, apply p.m k},
        ZFSet.mem_pair.mpr (.inr rfl), _, ZFSet.mem_pair.mpr (.inr rfl), _, hLL _ _ _ hl,
        (hf.at_iff hx hi).mpr rfl, rfl, he, fun u hu ↦ ?_, fun p hp z hz hh ↦ ?_, hl⟩
      · exact (ZFSet.mem_sep.mp hu).2
      exact mem_entryAt.mpr ⟨hp, hz, hh⟩
    exact ChildLists.reflect hk hB hSN hω hD hT hτ hm hsN hP hA hLN hL' hw
  obtain ⟨g, hg, hgB, hfun, h₁, h₂⟩ := hex
  have hga : Germ.Array S (tests M.carrier X S) g := ⟨hgB, hfun⟩
  refine ⟨g, hg, hga, fun x hx i ↦ ?_, fun t ht j i ↦ ?_⟩
  · obtain ⟨y, hy, hh, hn⟩ := h₁ x hx _ (zfNat_mem_omega i)
    have he : seq g x i = y := (hga.at_iff hx (zfNat_mem_omega i)).mp hh
    rw [he]
    refine ⟨hy, ?_⟩
    rintro ⟨b, rfl⟩
    have hb := (h.base.domain.projections (he ▸ hga.seq_mem hx i)).2
    rw [unpack_pair] at hb
    exact hn b hb rfl
  have hx := arg_mem a ht j
  obtain ⟨y, hy, k, hk', _, hq, _, -, _, -, E, -, hh, rfl, rfl, hE₁, hE₂, hl⟩ :=
    h₂ t ht _ (zfNat_mem_omega j) _ hx rfl _ (zfNat_mem_omega i)
  have hR := (hv t ht j).1
  obtain rfl : E = entryAt F.poset.P S A (joinArg t j) := by
    ext u
    refine ⟨fun hu ↦ ?_, fun hu ↦ ?_⟩
    · obtain ⟨p, hp, z, hz, rfl, hh⟩ := hE₁ u hu
      exact mem_entryAt.mpr ⟨hp, hz, hh⟩
    obtain ⟨p, hp, z, hz, rfl, hh⟩ := (ZFSet.mem_sep.mp hu).2
    exact hE₂ p hp z hz hh
  have he : seq g (joinArg t j) i = y := (hga.at_iff hx (zfNat_mem_omega i)).mp hh
  rw [he, ← apply_eq_of_mem (isFunction_of_isFunc p.numbers.fn) hq]
  exact (h.read k hk' _ hR.code.mem hR.code.sub _ hy).mp hl

/-- The truth values of a named test at the children of a stem, on one row of a table, form a
test of the submodel. -/
theorem limits (hE : E ∈ N) (hn : Named F.poset S (tests M.carrier X S) E)
    (hs : s ∈ finSeqs ZFSet.omega) (r n : ℕ) : ∃ g ∈ N, g ∈ tests M.carrier X S ∧
      ∀ t ∈ S, ∀ i m q, row g (joinArg t i) (Program.argument m q) ↔
        F.AtStem (snoc s (zfNat i)) fun x ↦
          Happens E x.val (ZFSet.pair t (Program.entry (r, n, m) q)) := by
  have hk := h.forcing.toElemModel
  have a := h.base.algebra h.sections
  obtain ⟨hA, hv⟩ := flags_array h.base h.sections h.later hn h.naturals
  have hAN : flags F.poset.P S E (opposite F.poset S E) ∈ N := by
    have h₁ := h.space
    have h₂ := h.forcing.points
    have h₃ := opposite_mem h.forcing h.space hE
    have h₄ := hk.prod_mem h₂ h₁
    have h₅ := hk.omega_in
    have h₆ := hk.empty
    have h₇ := hk.insert h₆ h₆
    generalize opposite F.poset S E = E' at h₃ ⊢
    unfold flags
    generalize ZFSet.prod F.poset.P S = D at h₄ ⊢
    generalize (insert ∅ ∅ : ZFSet.{u}) = o at h₇ ⊢
    generalize (∅ : ZFSet.{u}) = z at h₆ ⊢
    generalize ZFSet.omega = O at h₅ ⊢
    generalize F.poset.P = P at h₂ ⊢
    elem_sep_mem
  obtain ⟨f, hf, hfa, -, hl⟩ := h.children hAN hA hs
  have key {w} (hw : w ∈ S) (i : ℕ) : row f (joinArg (joinArg w 0) i) ∅ ↔
      F.AtStem (snoc s (zfNat i)) fun x ↦ Happens E x.val w := by
    obtain ⟨v, -, -, -, hh⟩ := h.exists_parameters hA
    obtain ⟨hr, he⟩ := hh w hw 0
    refine (hfa.at_iff (arg_mem a hw 0) (zfNat_mem_omega i)).trans ?_
    refine (p.constant_iff hr (hl w hw 0 i) (h.naturals ZFSet.omega_zero)).trans ?_
    refine exists_congr fun p ↦ and_congr_right fun _ ↦ and_congr_right fun _ ↦
      forall₂_congr fun x _ ↦ ?_
    change (v _).eval x = ∅ ↔ _
    rw [he x]
    exact hv x w hw 0
  have hr := h.base.domain.nat (zfNat_mem_omega r)
  have hn := h.base.domain.nat (zfNat_mem_omega n)
  have h₀ := h.base.domain.empty
  obtain ⟨g, hg, hgB, hh⟩ : ∃ g ∈ N, g ∈ tests M.carrier X S ∧ ∀ w ∈ S, w ∈ g ↔
      ∃ t ∈ S, ∃ i ∈ S, ∃ a ∈ S, ∃ b ∈ S, ∃ c ∈ S, ∃ d ∈ S, ∃ e₁ ∈ S, ∃ e₂ ∈ S, ∃ e₃ ∈ S,
        ∃ w₁ ∈ S, ∃ w₂ ∈ S, ∃ w₃ ∈ S, c = ZFSet.pair t i ∧ d = ZFSet.pair a b ∧
          w = ZFSet.pair c d ∧ e₁ = ZFSet.pair (zfNat n) a ∧ e₂ = ZFSet.pair (zfNat r) e₁ ∧
          e₃ = ZFSet.pair e₂ b ∧ w₁ = ZFSet.pair t e₃ ∧ w₂ = ZFSet.pair w₁ ∅ ∧
          w₃ = ZFSet.pair w₂ i ∧ ZFSet.pair w₃ ∅ ∈ f := by
    have hSN := h.space
    have hB := h.algebra
    have hrN := hk.omega_sub (zfNat_mem_omega r)
    have hnN := hk.omega_sub (zfNat_mem_omega n)
    have h₀N := hk.empty
    have hfB := hfa.mem
    generalize zfNat n = n' at hn hnN ⊢
    generalize zfNat r = r' at hr hrN ⊢
    generalize (∅ : ZFSet.{u}) = z at h₀ h₀N ⊢
    elem_witness
    exact test_witness hk hB (by trace_def a)
  refine ⟨g, hg, hgB, fun t ht i m q ↦ ?_⟩
  have hi := h.base.domain.nat (zfNat_mem_omega i)
  have hd : Program.argument m q ∈ S := (language (h.base.frame h.sections)).arg (m, q)
  obtain ⟨b, hb, hb'⟩ : ∃ b, Program.argument m q = ZFSet.pair (pack zfNat m) b ∧
      Program.entry (r, n, m) q = ZFSet.pair (ZFSet.pair (zfNat r) (ZFSet.pair (zfNat n)
        (pack zfNat m))) b := ⟨_, rfl, rfl⟩
  have hd' := h.base.domain.projections hd
  rw [hb, unpack_pair] at hd'
  have hc := arg_mem a ht i
  have m₁ := a.pair hn hd'.1
  have m₂ := a.pair hr m₁
  have m₃ := a.pair m₂ hd'.2
  have m₄ := a.pair ht m₃
  have m₅ := a.pair m₄ h₀
  have m₆ := a.pair m₅ hi
  rw [hb', ← key m₄ i, hb]
  refine (hh _ (a.pair hc (hb ▸ hd))).trans ⟨?_, fun hf ↦ ?_⟩
  · rintro ⟨t', -, i', -, a, -, b', -, c, -, d, -, _, -, _, -, _, -, _, -, _, -, _, -, rfl, rfl,
      he, rfl, rfl, rfl, rfl, rfl, rfl, hf⟩
    simp only [joinArg, ZFSet.pair_inj] at he
    obtain ⟨⟨rfl, rfl⟩, rfl, rfl⟩ := he
    exact hf
  exact ⟨t, ht, _, hi, _, hd'.1, b, hd'.2, _, hc, _, a.pair hd'.1 hd'.2, _, m₁, _, m₂, _, m₃, _, m₄,
    _, m₅, _, m₆, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, hf⟩

end Inside

end Labelling

end TopologyByExample.Forcing.CaptureFan
