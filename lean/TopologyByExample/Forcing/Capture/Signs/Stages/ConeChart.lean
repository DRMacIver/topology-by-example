/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Elementary.Relations
public import TopologyByExample.Forcing.Capture.Signs.Guided.Transfer.Scores
public import TopologyByExample.Forcing.Capture.Signs.Letters.JointMove
public import TopologyByExample.Forcing.Capture.Signs.Arithmetic.ArithmeticMove
public import TopologyByExample.Forcing.Capture.Signs.Polynomials.Commute
public import TopologyByExample.Forcing.Capture.Signs.Projections.JointField
public import TopologyByExample.Forcing.Capture.Signs.Projections.JointPositions
public import TopologyByExample.Forcing.Capture.Signs.Projections.JointStation
public import TopologyByExample.Forcing.Capture.Signs.Stages.SectionTests

/-!
# Evaluating an exam of the model along a guide

An exam and its variables, read by tests of an elementary submodel, give a
field of series on a ground basis. Its significant positions are arranged in
finitely many germs for each tolerance, and the first position of each germ is
an arithmetic choice. The residue left after subtracting the limit is therefore
stored in a section of a table of the submodel, and the signs which are good
for the tables of the submodel make its value vanish. So the values of the
field at these signs converge to the value of the limit at the signs of the
labels.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmall

open Filter TransitiveModel Elementary Capture.Trace Language Walsh Germ Topology
open Program (assignment exam series signs signs_true)

namespace Germ

variable {m : Language.{u}} {D : Filter ZFSet.{u}} {F : ZFSet.{u} → ZFSet.{u} → ℕ → Series ℕ}
  {t : ZFSet.{u}}

/-- The variable selected at this position differs from every earlier one. -/
def Leads (D : Filter ZFSet.{u}) (F : ZFSet.{u} → ZFSet.{u} → ℕ → Series ℕ) (t : ZFSet.{u})
    (j : ℕ) : Prop := ∀ k < j, ¬ ∀ᶠ z in D, chosen F t z k = chosen F t z j

/-- One position for each germ of selected variables. -/
def settle (D : Filter ZFSet.{u}) (F : ZFSet.{u} → ZFSet.{u} → ℕ → Series ℕ) (t z : ZFSet.{u})
    (i : ℕ) := chosen F t z (Nat.nth (Leads D F t) i)

/-- Every position has the germ of a leading one. -/
theorem exists_leads (D : Filter ZFSet.{u}) (F : ZFSet.{u} → ZFSet.{u} → ℕ → Series ℕ)
    (t : ZFSet.{u}) (j : ℕ) :
    ∃ k, Leads D F t k ∧ ∀ᶠ z in D, chosen F t z k = chosen F t z j := by
  classical
  have h : ∃ k, ∀ᶠ z in D, chosen F t z k = chosen F t z j := ⟨j, .of_forall fun _ ↦ rfl⟩
  refine ⟨Nat.find h, fun k hk he ↦ Nat.find_min h hk ?_, Nat.find_spec h⟩
  filter_upwards [he, Nat.find_spec h] with z h₁ h₂ using h₁.trans h₂

/-- The basic positions have infinitely many germs. -/
theorem leads_infinite [D.NeBot] : (Set.ofPred (Leads D F t)).Infinite := by
  choose k hk he using fun i ↦ exists_leads D F t (Nat.pair 0 i)
  refine Set.infinite_of_injective_forall_mem (f := k) (fun i j hij ↦ ?_) hk
  obtain ⟨z, h₁, h₂⟩ := ((he i).and (he j)).exists
  rw [hij] at h₁
  simpa [chosen] using h₁.symm.trans h₂

/-- Every selected position is represented. -/
theorem settle_covers [D.NeBot] : Covers D (settle D F t) (chosen F t) := by
  intro j
  obtain ⟨k, hk, he⟩ := exists_leads D F t j
  obtain ⟨i, hi⟩ := (Nat.range_nth_of_infinite leads_infinite).symm.subset hk
  exact ⟨i, he.mono fun z hz ↦ by rw [settle, hi, hz]⟩

section

variable [Numerical m] (h : m.Expansion fun w _ ↦ F (unpack w).1 (unpack w).2)
  (hd : m.Decides D)

include h hd

/-- The representatives are chosen arithmetically. -/
theorem settle_field : m.JointField F (settle D F) := by
  have hc := chosen_code (F := F) h
  have he : m.Arith fun t _ (p : ℕ × ℕ) ↦
      ∀ᶠ z in D, chosen F t z p.1 = chosen F t z p.2 :=
    hd.eventual (P := fun t z (p : ℕ × ℕ) ↦ chosen F t z p.1 = chosen F t z p.2)
      (Arith.eq (hc.pull Simple.id.fst) (hc.pull Simple.id.snd))
  have hl : m.Arith fun t _ (p : ℕ × ℕ) ↦ Leads D F t p.2 := by
    unfold Leads
    apply Arith.all
    apply Arith.imp (Arith.lt Simple.id.snd.fn Simple.id.fst.snd.fn)
    exact (he.pull (Simple.id.snd.pair Simple.id.fst.snd)).not
  have hn := Fn.nth (P := fun t _ (_ : ℕ) ↦ Leads D F t) hl
  exact ⟨h, hc.comp ((hn.pull ((Simple.const 0).pair Simple.id)).first)⟩

/-- Different representatives are eventually different. -/
theorem settle_distinct [D.NeBot] (ht : t ∈ m.space) : Distinct D (settle D F t) := by
  have hc := chosen_code (F := F) h
  have key {i j} (hij : i < j) : ∀ᶠ z in D, settle D F t z i ≠ settle D F t z j :=
    (hd.at_arg (P := fun t z (p : ℕ × ℕ) ↦ chosen F t z p.1 = chosen F t z p.2)
      (Arith.eq (hc.pull Simple.id.fst) (hc.pull Simple.id.snd)) ht (_, _)).resolve_left
      (Nat.nth_mem_of_infinite leads_infinite j _ (Nat.nth_strictMono leads_infinite hij))
  intro i j hne
  rcases hne.lt_or_gt with h | h
  · exact key h
  exact (key h).mono fun _ h ↦ h.symm

end

/-- The exam read by `e`, moved to the ground basis `v` along the variables read by `f`. -/
def movedExam (v f e : ZFSet.{u}) (r : ℕ) (t z : ZFSet.{u}) (n : ℕ) : Series ℕ :=
  carry (jointMove v f t z) (matrix (exam e (ZFSet.pair t z)) r n)

/-- The moved exam is an arithmetic field. -/
theorem movedExam_code [Numerical m] {W v f e : ZFSet.{u}} (hv : Basis m.space m.tests W v)
    (hf : f ∈ arraysOn m.space m.tests m.space) (he : e ∈ m.tests) (r : ℕ) :
    m.Expansion fun w _ ↦ movedExam v f e r (unpack w).1 (unpack w).2 := by
  have hx : m.Scalar fun w _ ↦ exam e (ZFSet.pair (unpack w).1 (unpack w).2) := by
    unfold exam
    apply Scalar.amount
    have hr : Binary m.space m.tests fun w a ↦
        row e (ZFSet.pair (unpack w).1 (unpack w).2) a := by
      trace_def m.alg [binary_row m.alg he]
    exact Arith.start hr fun _ _ _ ↦ Iff.rfl
  exact Expansion.carry (F := fun w n ↦ matrix (exam e (ZFSet.pair (unpack w).1 (unpack w).2)) r n)
    (hx.matrix (Fn.const r) Simple.id.fn) (jointMove_code hv hf)

end Germ

section Absorb

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N S B W e f v : ZFSet.{u}}
  (hk : ElemModel V θ N) (hS : S ∈ N) (hB : B ∈ N) (a : Algebra S B)

include hk hS hB a

/-- A section of a numerical table of the submodel is a table of the submodel at a larger
parameter. -/
theorem section_table (he : e ∈ sections N S B) : ∃ g ∈ N, g ∈ B ∧ ∃ c ∈ S,
    ∀ t ∈ S, ∀ z ∈ S, ∀ n ∈ ZFSet.omega, ∀ y ∈ S,
      row g (ZFSet.pair (ZFSet.pair (ZFSet.pair c t) z) n) y ↔
        row e (ZFSet.pair (ZFSet.pair t z) n) y := by
  obtain ⟨-, E, hE, hEB, c, hc, hh⟩ := ZFSet.mem_sep.mp he
  have hex : ∃ g ∈ N, g ∈ B ∧ ∀ w ∈ S, w ∈ g ↔ ∃ c ∈ S, ∃ t ∈ S, ∃ z ∈ S, ∃ n ∈ S, ∃ y ∈ S,
      ∃ p ∈ S, ∃ q ∈ S, p = ZFSet.pair (ZFSet.pair c t) z ∧ q = ZFSet.pair (ZFSet.pair t z) n ∧
        w = ZFSet.pair (ZFSet.pair p n) y ∧ ZFSet.pair c (ZFSet.pair q y) ∈ E := by
    elem_witness [pair_pair_mem]
    exact test_witness hk hB (by trace_def a)
  obtain ⟨g, hg, hgB, he⟩ := hex
  refine ⟨g, hg, hgB, c, hc, fun t ht z hz n hn y hy ↦ ?_⟩
  have hn := a.nat hn
  have hp := a.pair (a.pair hc ht) hz
  have hq := a.pair (a.pair ht hz) hn
  unfold row
  rw [he _ (a.pair (a.pair hp hn) hy), hh _ (a.pair hq hy)]
  constructor
  · rintro ⟨_, -, _, -, _, -, _, -, _, -, _, -, _, -, rfl, rfl, hw, h⟩
    simp only [ZFSet.pair_inj] at hw
    obtain ⟨⟨⟨⟨rfl, rfl⟩, rfl⟩, rfl⟩, rfl⟩ := hw
    exact h
  exact fun h ↦ ⟨c, hc, t, ht, z, hz, n, hn, y, hy, _, hp, _, hq, rfl, rfl, rfl, h⟩

omit hB in
/-- A section of an array of the submodel is an array of the submodel at a larger
parameter. -/
theorem section_array (hf : f ∈ arraysOn S (sections N S B) S) (hL : arraysOn S B S ∈ N) :
    ∃ g ∈ N, g ∈ arraysOn S B S ∧ ∃ c ∈ S, ∀ x ∈ S, ∀ z ∈ S,
      atLetter g (ZFSet.pair c x) z = atLetter f x z := by
  obtain ⟨-, E, hE, hEB, c, hc, hh⟩ := ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hf).1
  have hex : ∃ g ∈ N, g ∈ arraysOn S B S ∧ ∀ q ∈ S, ∀ c ∈ S, ∀ x ∈ S, q = ZFSet.pair c x →
      ∀ z ∈ S, ∀ y ∈ S, ZFSet.pair c (ZFSet.pair (ZFSet.pair x z) y) ∈ E →
        (∀ u ∈ S, ZFSet.pair c (ZFSet.pair (ZFSet.pair x z) u) ∈ E → u = y) →
          ZFSet.pair (ZFSet.pair q z) y ∈ g := by
    have hw : ∃ g ∈ arraysOn S B S, ∀ q ∈ S, ∀ c ∈ S, ∀ x ∈ S, q = ZFSet.pair c x →
        ∀ z ∈ S, ∀ y ∈ S, ZFSet.pair c (ZFSet.pair (ZFSet.pair x z) y) ∈ E →
          (∀ u ∈ S, ZFSet.pair c (ZFSet.pair (ZFSet.pair x z) u) ∈ E → u = y) →
            ZFSet.pair (ZFSet.pair q z) y ∈ g := by
      let G (q z y : ZFSet.{u}) := ZFSet.pair (unpack q).1
        (ZFSet.pair (ZFSet.pair (unpack q).2 z) y) ∈ E ∧ ∀ u ∈ S, ZFSet.pair (unpack q).1
          (ZFSet.pair (ZFSet.pair (unpack q).2 z) u) ∈ E → u = y
      have hG : Ternary S B G := by unfold G; trace_def a
      have hQ : Ternary S B fun q z y ↦ G q z y ∨ (¬ ∃ u ∈ S, G q z u) ∧ y = ∅ := by
        trace_def a [hG]
      obtain ⟨g, hg, hh⟩ := joint_array a hQ fun q hq z hz ↦ by
        by_cases h : ∃ u ∈ S, G q z u
        · obtain ⟨y, hy, h⟩ := h
          exact ⟨y, ⟨hy, .inl h⟩, fun u ⟨hu, h'⟩ ↦
            h.2 u hu (h'.resolve_right fun h' ↦ h'.1 ⟨y, hy, h⟩).1⟩
        exact ⟨∅, ⟨a.empty, .inr ⟨h, rfl⟩⟩, fun u ⟨hu, h'⟩ ↦
          (h'.resolve_left fun h' ↦ h ⟨u, hu, h'⟩).2⟩
      refine ⟨g, hg, ?_⟩
      rintro _ hq c _ x _ rfl z hz y hy h h'
      have hy' : G (ZFSet.pair c x) z y := by simpa only [G, unpack_pair] using ⟨h, h'⟩
      refine (row_atLetter hg hq hz).mpr (hy'.2 _ (atLetter_mem hg hq hz) ?_)
      exact ((hh _ hq z hz).resolve_right fun h ↦ h.1 ⟨y, hy, hy'⟩).1
    generalize arraysOn S B S = L at *
    elem_witness [rnd_pureDelta0_pairPairMem, pure_entry]
    obtain ⟨g, hg, hh⟩ := hw
    exact ⟨g, hk.down (hk.member hL) hg, hg, hh⟩
  obtain ⟨g, hg, hgL, he⟩ := hex
  refine ⟨g, hg, hgL, c, hc, fun x hx z hz ↦ (row_atLetter hgL (a.pair hc hx) hz).mp ?_⟩
  have hrow {y} (hy : y ∈ S) : ZFSet.pair c (ZFSet.pair (ZFSet.pair x z) y) ∈ E ↔
      atLetter f x z = y :=
    (hh _ (a.pair (a.pair hx hz) hy)).symm.trans (row_atLetter hf hx hz)
  exact he _ (a.pair hc hx) c hc x hx rfl z hz _ (atLetter_mem hf hx hz)
    ((hrow (atLetter_mem hf hx hz)).mpr rfl) fun u hu h ↦ ((hrow hu).mp h).symm

/-- A basis in the submodel can be used at a larger parameter. -/
theorem lift_basis (hω : ZFSet.omega ∈ B) (hv : v ∈ N) (hb : Basis S B W v) :
    ∃ g ∈ N, Basis S B W g ∧ ∀ c ∈ S, ∀ t ∈ S, seq g (ZFSet.pair c t) = seq v t := by
  have hωN := hk.omega_in
  have hD := hk.prod_mem hS hωN
  have hex : ∃ g ∈ N, g ∈ B ∧ ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) S g ∧ ∀ q ∈ S, ∃ t ∈ S,
      (∀ c ∈ S, ∀ s ∈ S, q = ZFSet.pair c s → s = t) ∧ ∀ i ∈ ZFSet.omega, ∀ y ∈ S,
        ZFSet.pair (ZFSet.pair q i) y ∈ g ↔ ZFSet.pair (ZFSet.pair t i) y ∈ v := by
    have hw : ∃ g ∈ B, ZFSet.IsFunc (ZFSet.prod S ZFSet.omega) S g ∧ ∀ q ∈ S, ∃ t ∈ S,
        (∀ c ∈ S, ∀ s ∈ S, q = ZFSet.pair c s → s = t) ∧ ∀ i ∈ ZFSet.omega, ∀ y ∈ S,
          ZFSet.pair (ZFSet.pair q i) y ∈ g ↔ ZFSet.pair (ZFSet.pair t i) y ∈ v := by
      obtain ⟨g, hg, hh⟩ := array_of_listing a hω
        (G := fun q i y ↦ row v (ZFSet.pair (unpack q).2 i) y)
        ⟨by trace_def a [binary_row a hb.mem], fun q hq i hi ↦
          ⟨_, ⟨hb.name (a.projections hq).2 hi, (hb.at_iff (a.projections hq).2 hi).mpr rfl⟩,
            fun y h ↦ ((hb.at_iff (a.projections hq).2 hi).mp h.2).symm⟩⟩
      refine ⟨g, hg.mem, hg.func, fun q hq ↦ ⟨_, (a.projections hq).2, ?_, fun i hi y _ ↦ ?_⟩⟩
      · rintro c - s - rfl
        rw [unpack_pair]
      have h₁ := (hb.at_iff (a.projections hq).2 hi).mp (hh q hq i hi)
      exact (hg.at_iff hq hi).trans (h₁ ▸ (hb.at_iff (a.projections hq).2 hi).symm)
    generalize ZFSet.prod S ZFSet.omega = D at *
    elem_witness [rnd_pureDelta0_pairPairMem]
    obtain ⟨g, hg, hh⟩ := hw
    exact ⟨g, hk.down (hk.member hB) hg, hg, hh⟩
  obtain ⟨g, hg, hgB, hfun, hh⟩ := hex
  have hga : Array S B g := ⟨hgB, hfun⟩
  have hseq {q} (hq : q ∈ S) : ∃ t ∈ S, (∀ c ∈ S, ∀ s ∈ S, q = ZFSet.pair c s → s = t) ∧
      seq g q = seq v t := by
    obtain ⟨t, ht, h₁, h₂⟩ := hh q hq
    refine ⟨t, ht, h₁, funext fun i ↦ ?_⟩
    have hi := zfNat_mem_omega.{u} i
    exact (hga.at_iff hq hi).mp ((h₂ _ hi _ (hb.seq_mem ht i)).mpr ((hb.at_iff ht hi).mpr rfl))
  refine ⟨g, hg, ⟨hga, fun q hq ↦ ?_, fun q hq ↦ ?_⟩, fun c hc t ht ↦ ?_⟩
  · obtain ⟨t, ht, -, he⟩ := hseq hq
    exact he ▸ hb.inj ht
  · obtain ⟨t, ht, -, he⟩ := hseq hq
    exact he ▸ hb.pool ht
  obtain ⟨s, -, h₁, he⟩ := hseq (a.pair hc ht)
  rw [he, h₁ c hc t ht rfl]

end Absorb

namespace JointStation

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N S X B U W Z k e f g v t x y : ZFSet.{u}}
  {r n d : ℕ} {K : ℝ} (p : JointStation V S X B U k)

/-- Labels of germs without the current tag are equal exactly when the germs are, eventually. -/
theorem label_compare (hf : f ∈ arraysOn S B S) (hg : g ∈ arraysOn S B S) (hx : x ∈ S)
    (hy : y ∈ S) {b c : ZFSet.{u}} (hb : b ∈ S) (hc : c ∈ S) (hl : p.Label f x b)
    (hl' : p.Label g y c) (nf : ∀ z ∈ S, ¬ HasTag k (atLetter f x z))
    (ng : ∀ z ∈ S, ¬ HasTag k (atLetter g y z)) :
    ∀ᶠ z in p.letters.filter, atLetter f x z = atLetter g y z ↔ b = c := by
  have a := p.frame.alg
  have hr : Unary S B fun z ↦ ∃ u ∈ S, row f (ZFSet.pair x z) u ∧ row g (ZFSet.pair y z) u := by
    trace_def a [binary_row a (ZFSet.mem_sep.mp hf).1, binary_row a (ZFSet.mem_sep.mp hg).1]
  have he : ∀ z ∈ S, (∃ u ∈ S, row f (ZFSet.pair x z) u ∧ row g (ZFSet.pair y z) u) ↔
      atLetter f x z = atLetter g y z := fun z hz ↦ by
    simp only [row_atLetter hf hx hz, row_atLetter hg hy hz]
    exact ⟨fun ⟨_, _, h, h'⟩ ↦ h.trans h'.symm, fun h ↦ ⟨_, atLetter_mem hf hx hz, rfl, h.symm⟩⟩
  by_cases hbc : b = c
  · subst hbc
    have hs := p.book.same_of_tagged hf hg hx hy hb (fun h ↦ by
      obtain ⟨z, h, hz⟩ := (((p.tables.fixed_iff p.letters hf hx hb).mp h).and
        p.letters.support).exists
      exact h ▸ nf z hz) (fun h ↦ by
      obtain ⟨z, h, hz⟩ := (((p.tables.fixed_iff p.letters hg hy hb).mp h).and
        p.letters.support).exists
      exact h ▸ ng z hz) hl hl'
    exact ((p.tables.same_iff p.letters hf hg hx hy).mp hs).mono fun _ h ↦ iff_of_true h rfl
  rcases p.decisions.decide _ hr with h | h
  · have hs := (p.tables.same_iff p.letters hf hg hx hy).mpr
      ((h.and p.letters.support).mono fun z h ↦ (he z h.2).mp h.1)
    exact (hbc ((p.unique hg hy).unique ⟨hb, p.book.same_tagged a hf hg hx hy hb hs hl⟩
      ⟨hc, hl'⟩)).elim
  exact (h.and p.letters.support).mono fun z h ↦ iff_of_false (mt (he z h.2).mpr h.1) hbc

variable {p} (hk : ElemModel V θ N) (hS : S ∈ N) (hB : B ∈ N) (hg : p.Good (N ∩ B) W Z)
  (hv : v ∈ N) (hb : Basis S B W v) (ht : t ∈ S)

include hk hS hB hg hv hb ht

omit hB in
/-- The signs of a section of an array of the submodel agree with the sign of its label. -/
theorem Good.agrees_section (hL : arraysOn S B S ∈ N) (hf : f ∈ arraysOn S (sections N S B) S)
    (hx : x ∈ S) (hs : ∀ z ∈ S, atLetter f x z ∈ Set.range (seq v t)) (hy : y ∈ S)
    (hl : p.Label f x y) : ∀ᶠ z in p.letters.filter, atLetter f x z ∈ Z ↔ y ∈ Z := by
  have a := p.frame.alg
  obtain ⟨g, hgN, hgL, c, hc, he⟩ := section_array hk hS a hf hL
  have hf' : f ∈ arraysOn S B S :=
    ZFSet.mem_sep.mpr ⟨sections_sub (ZFSet.mem_sep.mp hf).1, (ZFSet.mem_sep.mp hf).2⟩
  have hcx := a.pair hc hx
  have hl' := p.book.same_tagged a hf' hgL hx hcx hy
    ((p.tables.same_iff p.letters hf' hgL hx hcx).mpr
      (p.letters.support.mono fun z hz ↦ (he x hx z hz).symm)) hl
  have := hg.agrees v (ZFSet.mem_inter.mpr ⟨hv, hb.mem⟩) hb t ht g
    (ZFSet.mem_inter.mpr ⟨hgN, (ZFSet.mem_sep.mp hgL).1⟩) hgL _ hcx
    (fun z hz ↦ he x hx z hz ▸ hs z hz) y hy hl'
  filter_upwards [this, p.letters.support] with z h hz
  rwa [he x hx z hz] at h

/-- Diffuse series stored in a section of a table of the submodel have vanishing values. -/
theorem Good.vanishes_section (he : e ∈ sections N S B) {R : ZFSet.{u} → Series ℕ}
    (hr : ∀ z ∈ S, column e t n z = R z) (hw : ∀ᶠ z in p.letters.filter, Weight (R z) d K)
    (hd : Diffuse p.letters.filter R) :
    ∀ ε > 0, ∀ᶠ z in p.letters.filter, |value (R z) (signs Z v t)| < ε := by
  have a := p.frame.alg
  obtain ⟨g, hgN, hgB, c, hc, hh⟩ := section_table hk hS hB a he
  obtain ⟨v', hv', hb', hs⟩ := lift_basis hk hS hB a p.frame.naturals hv hb
  have hsig : signs Z v' (ZFSet.pair c t) = signs Z v t := funext fun i ↦
    Bool.eq_iff_iff.mpr (by rw [signs_true, signs_true, hs c hc t ht])
  rw [← hsig]
  refine hg.vanishes_of_eq (n := n) (ZFSet.mem_inter.mpr ⟨hv', hb'.mem⟩) hb'
    (ZFSet.mem_inter.mpr ⟨hgN, hgB⟩) (a.pair hc ht) (fun z hz ↦ ?_) hw hd
  rw [← hr z hz]
  funext s
  unfold column series
  congr 1
  exact funext fun q ↦ propext
    (hh t ht z hz _ (zfNat_mem_omega n) _ ((language p.frame).arg (s, q)))

/-- The moved exam has a limit along the guide, with labels as variables, and the values at good
signs converge to the value of the limit at the signs of the labels. -/
theorem Good.evaluates_section (hL : arraysOn S B S ∈ N) (hT : PartitionTight.primSet ∈ N)
    (hU : U ∈ N) (hsub : ∀ p ∈ U, p ⊆ S) (hc : ∀ x ∈ W, ¬ HasTag k x) (hf : f ∈ N)
    (hfL : f ∈ arraysOn S B S) (he : e ∈ N) (heB : e ∈ B)
    (hw : ∀ᶠ z in p.letters.filter, Weight (movedExam v f e r t z n) d K) :
    ∃ (σ : ZFSet.{u} → ℕ → ℕ) (y : ℕ ↪ ZFSet.{u}) (H : Series ℕ),
      Projects p.letters.filter (imageVar σ) (fun z ↦ movedExam v f e r t z n) H ∧
      Tight p.letters.filter (imageVar σ) (fun z ↦ movedExam v f e r t z n) ∧
      (∀ i, y i ∈ S ∧ ∃ g ∈ arraysOn S B S, ∃ x ∈ S, p.Label g x (y i) ∧
        ∀ z ∈ S, atLetter g x z = seq v t (σ z i)) ∧
      Tendsto (fun z ↦ value (movedExam v f e r t z n) (signs Z v t)) p.letters.filter
        (𝓝 (value H (assignment Z ∘ y))) := by
  have a := p.frame.alg
  let m := sectionLanguage hk hS hB p.frame
  have := section_numerical hk hS hB p.frame p.stored hT
  have hd : m.Decides p.letters.filter := section_decides hU p.letters hsub p.decisions
  have := p.letters.nonempty
  have ht' : t ∈ m.space := ht
  have hv' : Basis m.space m.tests W v :=
    ⟨⟨section_of_mem hk hS hB a hv hb.mem, hb.func⟩, hb.inj, hb.pool⟩
  have hfield := movedExam_code (m := m) hv' (ZFSet.mem_sep.mpr
    ⟨section_of_mem hk hS hB a hf (ZFSet.mem_sep.mp hfL).1, (ZFSet.mem_sep.mp hfL).2⟩)
    (section_of_mem hk hS hB a he heB) r
  let F := movedExam v f e r
  let σ := settle p.letters.filter F t
  have hJ := settle_field (F := F) hfield hd
  have hdist : Distinct p.letters.filter σ := settle_distinct (F := F) hfield hd ht'
  obtain ⟨g, hg', hgs⟩ := joint_positions (G := chosen F) hv'.toArray (chosen_code hfield)
  have hgL : g ∈ arraysOn S B S :=
    ZFSet.mem_sep.mpr ⟨sections_sub (ZFSet.mem_sep.mp hg').1, (ZFSet.mem_sep.mp hg').2⟩
  let x (i : ℕ) := joinArg t (Nat.nth (Leads p.letters.filter F t) i)
  have hx i : x i ∈ S := arg_mem a ht _
  have hxs i z (hz : z ∈ S) : atLetter g (x i) z = seq v t (σ z i) := hgs t ht z hz _
  choose y hy hl using fun i ↦ (p.unique hgL (hx i)).exists
  have htag i z (hz : z ∈ S) : ¬ HasTag k (atLetter g (x i) z) :=
    hxs i z hz ▸ hc _ (hb.pool ht _)
  have hinj : Function.Injective y := fun i j hij ↦ by
    by_contra hne
    obtain ⟨z, ⟨h₁, h₂⟩, hz⟩ := (((p.label_compare hgL hgL (hx i) (hx j) (hy i) (hy j) (hl i)
      (hl j) (htag i) (htag j)).and (hdist i j hne)).and p.letters.support).exists
    have := h₁.mpr hij
    rw [hxs i z hz, hxs j z hz] at this
    exact h₂ (hb.inj ht this)
  have hproj := hJ.projects hd ht' (i := n) hw
  have htight : Tight p.letters.filter (imageVar σ) fun z ↦ F t z n :=
    Covers.tight (u := fun _ ↦ id) (F := F t) settle_covers hw
  refine ⟨σ, ⟨y, hinj⟩, _, hproj, htight, fun i ↦ ⟨hy i, g, hgL, x i, hx i, hl i, hxs i⟩, ?_⟩
  obtain ⟨e', he', hs⟩ := hJ.store hd
  refine hproj.commutes hdist.separates htight hw (hdist.agrees (fun i ↦ ?_) _) fun hw hd ↦
    hg.vanishes_section hk hS hB hv hb ht he' (fun z hz ↦ hs t ht z hz n) hw hd
  filter_upwards [hg.agrees_section hk hS hv hb ht hL hg' (hx i)
    (fun z hz ↦ ⟨_, (hxs i z hz).symm⟩) (hy i) (hl i), p.letters.support] with z h hz
  rw [hxs i z hz] at h
  exact Bool.eq_iff_iff.mpr ((signs_true ..).trans (h.trans (by simp [assignment])))

end JointStation

end TopologyByExample.Forcing.CaptureSmall
