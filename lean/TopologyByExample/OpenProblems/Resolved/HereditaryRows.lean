/-
Copyright (c) 2026 Deklan Webster, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Axioms.Diamond
import all TopologyByExample.OpenProblems.Resolved.CpRowsFusion
import all TopologyByExample.OpenProblems.Resolved.CpRowsTower
import TopologyByExample.OpenProblems.Resolved.CpRowsCompact
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.ExtensionTransfers
import Mathlib.Topology.Piecewise

/-!
# A hereditarily Lindelöf space with a compact obstruction to condensation of Cₚ

Strengthen the diamond tower of TBE-OP-0156 so that its space of rows is hereditarily
Lindelöf. For a guessed family of cylinders we require a hit whenever every truncation
of a row extends to some hit. To arrange one, interpolate prescribed values of a
Boolean test on a finite set of Cantor addresses, working one level at a time.

The compactum of columns still has uncountable tightness, so a condensation onto a
Hausdorff space of countable tightness remains impossible.

The construction adapts CpRowsRows, CpRowsFusion, CpRowsTower and CpRowsConsequences,
written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of Deklan Webster.
This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Set Function TopologicalSpace Topology Order
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Resolved.HereditaryRows

open DiamondCp OrdinalCombinatorics

attribute [local instance] levelOrderBot

private theorem interpolate (F : Finset Bits) (f : Bits → Bits) :
    ∃ h : Bits → Bits, Continuous h ∧ ∀ x ∈ F, h x = f x := by
  classical
  induction F using Finset.induction_on with
  | empty => exact ⟨id, continuous_id, by simp⟩
  | @insert a F ha ih =>
    obtain ⟨h, hc, he⟩ := ih
    obtain ⟨U, hu, hau, hs⟩ := exists_isClopen_mem_of_isOpen
      F.finite_toSet.isClosed.isOpen_compl (show a ∈ (F : Set Bits)ᶜ from ha)
    refine ⟨fun x ↦ if x ∈ U then f a else h x,
      continuous_if (fun _ hx ↦ by simp [hu.frontier_eq] at hx) continuousOn_const
        hc.continuousOn, ?_⟩
    intro x hx
    rcases Finset.mem_insert.mp hx with rfl | h
    · exact ite_eq_left hau
    exact (ite_eq_right (show x ∉ U from fun hu' ↦ hs hu' h)).trans (he x h)

private theorem prescribe (F : Finset Bits) (f : Bits → Bool) (t : Test) :
    ∃ H : Bits → Bits, Continuous H ∧ Surjective H ∧ ∀ x ∈ F, t.val (H x) = f x := by
  classical
  choose s hs using t.property.2
  obtain ⟨h, hc, he⟩ := interpolate F (s ∘ f)
  let n := F.card
  let e := Fintype.equivFin F
  let A := {x : Bits | ∀ y : F, x (e y) ≠ y.val (e y)}
  have ha : IsClopen A := by
    simp only [A, ofPred_forall]
    exact isClopen_iInter_of_finite fun y ↦
      (show IsClopen ({y.val (e y)}ᶜ : Set Bool) from
        IsClopen.compl ⟨isClosed_singleton, isOpen_discrete _⟩).preimage (continuous_apply _)
  let H : Bits → Bits := fun x ↦ if x ∈ A then fun i ↦ x (i + n) else h x
  refine ⟨H, continuous_if ?_ (continuous_pi fun i ↦ continuous_apply (i + n)).continuousOn
    hc.continuousOn, ?_, ?_⟩
  · intro y hy
    change y ∈ frontier A at hy
    rw [ha.frontier_eq] at hy
    exact hy.elim
  · intro z
    let x : Bits := fun i ↦ if h : i < Fintype.card F then
      !(e.symm ⟨i, h⟩).val i else z (i - n)
    have hx : x ∈ A := by
      intro y
      simp only [x, (e y).isLt, ↓reduceDIte, Fin.eta, Equiv.symm_apply_apply]
      cases y.val (e y) <;> decide
    refine ⟨x, ?_⟩
    simp only [H, hx, ↓reduceIte]
    funext i
    simp [x, n]
  · intro x hx
    have hn : x ∉ A := fun h ↦ h ⟨x, hx⟩ rfl
    exact (congrArg t.val ((show H x = h x from ite_eq_right hn).trans (he x hx))).trans (hs _)

variable {G : System} {b : Level}

private def Ready (G : System) (b : Level) :=
  Coherent G b ∧ ∀ a < b, ∀ x : Col, x.1 = a → G a x = x.2

private theorem add_level (h : Ready G b) (p : Part G b) (a : Level)
    (ha : p.d < a) (hab : a < b) (F : Box) (t : Test) (w : Col → Bool) :
    ∃ q ≥ p, q.d = a ∧ ∀ z ∈ F, z.1.1 = a → t.val (q.g z.1) = w z.1 := by
  classical
  obtain ⟨H, hc, hs, he⟩ := prescribe (F.image fun z ↦ z.1.2) (fun x ↦ w (a, x)) t
  let g : Col → Bits := fun x ↦ if x.1 ≤ p.d then p.g x else H (G a x)
  have hg (c : Level) (hca : c ≤ a) : Fits G c g := by
    rcases le_or_gt c p.d with hl | hl
    · obtain ⟨K, hk, hk', hkx⟩ := p.fits c hl
      exact ⟨K, hk, hk', hkx.mono fun x hx hxe ↦ (ite_eq_left (hx.trans hl)).trans hxe⟩
    have ft : Fits G c (G a) := hca.lt_or_eq.elim (h.1 a hab c) (fun e ↦ e ▸ fits_self G a)
    obtain ⟨K, hk, hk', hkx⟩ := ft
    exact ⟨H ∘ K, hc.comp hk, hs.comp hk', (hkx.and (near_gt hl)).mono
      fun _ _ hx ↦ (ite_eq_right hx.2.not_ge).trans (congrArg H hx.1)⟩
  refine ⟨⟨a, hab, g, hg⟩, ⟨ha.le, fun _ hx ↦ ite_eq_left hx⟩, rfl, ?_⟩
  rintro ⟨⟨c, u⟩, z⟩ hz hc
  change c = a at hc
  subst c
  change t.val (g (a, u)) = _
  rw [show g (a, u) = H u by simp [g, ha.not_ge, h.2 a hab (a, u) rfl]]
  exact he u (Finset.mem_image_of_mem (fun z ↦ z.1.2) hz)

private theorem add_levels (h : Ready G b) (F : Box) (t : Test) (w : Col → Bool)
    (S : Finset Level) (p : Part G b) (hs : ∀ a ∈ S, p.d < a ∧ a < b) :
    ∃ q ≥ p, ∀ z ∈ F, z.1.1 ∈ S → z.1.1 ≤ q.d ∧ t.val (q.g z.1) = w z.1 := by
  classical
  induction S using Finset.induction_on_min generalizing p with
  | empty => exact ⟨p, le_rfl, fun z _ hz ↦ (Finset.notMem_empty _ hz).elim⟩
  | insert a S ha ih =>
    obtain ⟨hpa, hab⟩ := hs a (Finset.mem_insert_self _ _)
    obtain ⟨r, hpr, hr, he⟩ := add_level h p a hpa hab F t w
    obtain ⟨q, hrq, hq⟩ := ih r fun c hc ↦
      ⟨hr.trans_lt (ha c hc), (hs c (Finset.mem_insert_of_mem hc)).2⟩
    refine ⟨q, hpr.trans hrq, fun z hz hza ↦ ?_⟩
    rcases Finset.mem_insert.mp hza with hza | hza
    · have hl : z.1.1 ≤ r.d := (hza.trans hr.symm).le
      exact ⟨hl.trans hrq.1, (congrArg t.val (hrq.2 z.1 hl)).trans (he z hz hza)⟩
    exact hq _ hz hza

private def Matches (b : Level) (U : Set Box) (w : Col → Bool) : Prop :=
  ∀ d < b, ∃ v, Hit b U v ∧ ∀ x : Col, x.1 ≤ d → v x = w x

private def Complete (G : System) (b : Level) (U : Set Box) (g : Col → Bits) : Prop :=
  ∀ r < b, ∀ u ∈ rows G r, ∀ t : Test, Matches b U (appendTest r u t g) →
    Hit b U (appendTest r u t g)

private theorem meet (h : Ready G b) (U : Set Box) (p : Part G b) (r : Iio b)
    (u : rows G r.val) (t : Test) :
    ∃ q ≥ p, ∀ g : Col → Bits, (∀ x : Col, x.1 ≤ q.d → g x = q.g x) →
      Matches b U (appendTest r.val u.val t g) → Hit b U (appendTest r.val u.val t g) := by
  classical
  obtain ⟨v, hpv, hr⟩ := p.enlarge h.1 r
  by_cases he : ∃ w, Hit b U w ∧
      ∀ x : Col, x.1 ≤ v.d → w x = appendTest r.val u.val t v.g x
  · obtain ⟨w, ⟨F, hF, hw⟩, he⟩ := he
    let S := (F.image fun z ↦ z.1.1).filter (v.d < ·)
    have hs (a) (ha : a ∈ S) : v.d < a ∧ a < b := by
      obtain ⟨ha, hlt⟩ := Finset.mem_filter.mp ha
      obtain ⟨z, hz, rfl⟩ := Finset.mem_image.mp ha
      exact ⟨hlt, (hw z hz).1⟩
    obtain ⟨q, hvq, hq⟩ := add_levels h F t w S v hs
    refine ⟨q, hpv.trans hvq, fun g hg _ ↦ ⟨F, hF, fun z hz ↦ ⟨(hw z hz).1, ?_⟩⟩⟩
    rw [← (hw z hz).2]
    rcases le_or_gt z.1.1 v.d with hl | hl
    · rw [he z.1 hl]
      simp only [appendTest, hg _ (hl.trans hvq.1), hvq.2 _ hl]
    obtain ⟨hle, he'⟩ := hq z hz (Finset.mem_filter.mpr
      ⟨Finset.mem_image_of_mem (fun z ↦ z.1.1) hz, hl⟩)
    simp only [appendTest, (hr.trans_lt hl).not_ge, ↓reduceIte, hg _ hle, he']
  refine ⟨v, hpv, fun g hg hm ↦ ?_⟩
  obtain ⟨w, hw, hw'⟩ := hm v.d v.lt
  exact (he ⟨w, hw, fun x hx ↦ by rw [hw' x hx]; simp only [appendTest, hg x hx]⟩).elim

private def requirement (h : Ready G b) (U : Set Box) : Task G b → Cofinal (Part G b)
  | .inl r => ⟨{q | r.val ≤ q.d}, fun p ↦ by
      obtain ⟨q, hq, hr⟩ := p.enlarge h.1 r
      exact ⟨q, hr, hq⟩⟩
  | .inr ⟨r, u, t⟩ => ⟨{q | ∀ g : Col → Bits, (∀ x : Col, x.1 ≤ q.d → g x = q.g x) →
      Matches b U (appendTest r.val u.val t g) → Hit b U (appendTest r.val u.val t g)},
      fun p ↦ by
        obtain ⟨q, hq, hr⟩ := meet h U p r u t
        exact ⟨q, hr, hq⟩⟩

private theorem next (h : Ready G b) (U : Set Box) :
    ∃ g : Col → Bits, (∀ x, x.1 = b → g x = x.2) ∧
      (∀ c < b, Fits G c g) ∧ Complete G b U g := by
  classical
  rcases (bot_le : ⊥ ≤ b).eq_or_lt with hb | hb
  · subst b
    exact ⟨Prod.snd, fun _ _ ↦ rfl, fun _ hc ↦ (not_lt_bot hc).elim,
      fun _ hc ↦ (not_lt_bot hc).elim⟩
  have : ∀ r : Iio b, Countable (rows G r.val) := fun r ↦ (countable_rows G r.val).to_subtype
  let := Encodable.ofCountable (Task G b)
  let p : Part G b := ⟨⊥, hb, G ⊥, fun c hc ↦ by rw [le_bot_iff.mp hc]; exact fits_self G ⊥⟩
  let I := idealOfCofinals p (requirement h U)
  have hit (i : Task G b) : ∃ q ∈ I, q ∈ requirement h U i := by
    obtain ⟨q, hq, hq'⟩ := cofinal_meets_idealOfCofinals p (requirement h U) i
    exact ⟨q, hq', hq⟩
  have full (r : Iio b) : ∃ q ∈ I, r.val ≤ q.d := hit (.inl r)
  choose q hq hr using full
  let g (x : Col) := if hx : x.1 < b then (q ⟨x.1, hx⟩).g x else x.2
  have he (v : Part G b) (hv : v ∈ I) (x : Col) (hx : x.1 ≤ v.d) : g x = v.g x := by
    have hl := hx.trans_lt v.lt
    obtain ⟨w, _, h1, h2⟩ := I.isIdeal.Directed _ (hq ⟨x.1, hl⟩) _ hv
    exact (dite_eq_left hl).trans ((h1.2 x (hr _)).symm.trans (h2.2 x hx))
  refine ⟨g, fun _ hx ↦ dite_eq_right (not_lt_of_ge hx.ge), fun c hc ↦ ?_, ?_⟩
  · obtain ⟨H, hH, hs, hn⟩ := (q ⟨c, hc⟩).fits c (hr _)
    exact ⟨H, hH, hs, hn.mono fun x hx ex ↦
      (he _ (hq ⟨c, hc⟩) x (hx.trans (hr _))).trans ex⟩
  · intro r hbr u hu t
    obtain ⟨v, hv, hv'⟩ := hit (.inr ⟨⟨r, hbr⟩, ⟨u, hu⟩, t⟩)
    exact hv' g (he v hv)

private theorem tower (U : Level → Set Box) :
    ∃ G : System, Tower G ∧ ∀ b, Complete G b (U b) (G b) := by
  classical
  let past (b : Level) (p : ∀ c, c < b → Col → Bits) : System :=
    fun c ↦ if h : c < b then p c h else Prod.snd
  let step (b : Level) (p : ∀ c, c < b → Col → Bits) : Col → Bits :=
    if h : Ready (past b p) b then (next h (U b)).choose else Prod.snd
  let G : System := wellFounded_lt.fix step
  have ok (b : Level) : (∀ x : Col, x.1 = b → G b x = x.2) ∧
      (∀ c < b, Fits G c (G b)) ∧ Complete G b (U b) (G b) := by
    induction b using WellFoundedLT.induction with
    | ind b ih =>
      let H := past b fun c _ ↦ G c
      have he (c : Level) (hc : c < b) : H c = G c := dite_eq_left hc
      have hh : Ready H b := by
        constructor
        · intro d hd c hc
          unfold Fits
          rw [he c (hc.trans hd), he d hd]
          exact (ih d hd).2.1 c hc
        intro d hd
        rw [he d hd]
        exact (ih d hd).1
      have eq : G b = (next hh (U b)).choose := by
        have e : G b = step b (fun c _ ↦ G c) := WellFounded.fix_eq _ _ _
        exact e.trans (dite_eq_left hh)
      obtain ⟨ht, hf, hs⟩ := (next hh (U b)).choose_spec
      rw [eq]
      refine ⟨ht, fun c hc ↦ ?_, fun r hrb u hu t ↦ ?_⟩
      · have f := hf c hc
        unfold Fits at f
        rw [he c hc] at f
        exact f
      · exact hs r hrb u (by
          rw [show rows H r = rows G r from rows_eq fun c hc ↦ he _ (hc.trans_lt hrb)]
          exact hu) t
  exact ⟨G, ⟨fun b ↦ (ok b).1, fun b ↦ (ok b).2.1⟩, fun b ↦ (ok b).2.2⟩

private theorem later {U : Set Box} (hb : ⊥ < b) (hs : Complete G b U (G b))
    {a : Level} {w : Col → Bool} (ha : w ∈ rows G a) (h : b ≤ a)
    (hm : Matches b U w) : Hit b U w := by
  obtain ⟨t, r, hr, he⟩ := ha.1 b h
  have hrb := hr.resolve_right hb.ne'
  have eq (x : Col) (hx : x.1 < b) : w x = appendTest r (cut r w) t (G b) x := by
    by_cases hl : x.1 ≤ r
    · simp [appendTest, cut, hl]
    exact (he _ hx.le (.inl (lt_of_not_ge hl))).trans (ite_eq_right hl).symm
  have hm' : Matches b U (appendTest r (cut r w) t (G b)) := by
    intro d hd
    obtain ⟨v, hv, hv'⟩ := hm d hd
    exact ⟨v, hv, fun x hx ↦ (hv' x hx).trans (eq x (hx.trans_lt hd))⟩
  obtain ⟨F, hf, he'⟩ := hs r hrb (cut r w)
    (cut_mem fun c hcr ↦ ha.1 c (hcr.trans (hrb.le.trans h))) t hm'
  exact ⟨F, hf, fun z hz ↦ ⟨(he' z hz).1, (eq _ (he' z hz).1).trans (he' z hz).2⟩⟩

private theorem hereditary_tower (h : Diamond) :
    ∃ G : System, Tower G ∧ HereditarilyLindelofSpace (space G) := by
  classical
  obtain ⟨e⟩ := coding h
  obtain ⟨d⟩ := h
  obtain ⟨G, ht, hs⟩ := tower fun b ↦ e ⁻¹' d.guess b
  refine ⟨G, ht, ⟨fun Y _ ↦ isLindelof_of_countable_subcover ?_⟩⟩
  intro ι U ho hu
  choose W hw he using fun i ↦ isOpen_induced_iff.mp (ho i)
  have chooseBox (w : Y) : ∃ F : Box, (∀ z ∈ F, w.val.val z.1 = z.2) ∧
      ∃ i, ∀ v : Col → Bool, (∀ z ∈ F, v z.1 = z.2) → v ∈ W i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hu w.property)
    obtain ⟨F, hF, hf⟩ := box_of_open (hw i)
      (show w.val.val ∈ W i from (he i).symm.subset hi)
    exact ⟨F, hF, i, hf⟩
  choose F hf hi using chooseBox
  let A := range F
  let C (a : Level) := {u ∈ rows G a | ∃ w : Y, cut a w.val.val = u}
  let rep (a : Level) (u : C a) := u.property.2.choose
  have hbound (a : Level) : ∃ m : Level, ∀ u : C a,
      e (F (rep a u)) < m ∧ ∀ z ∈ F (rep a u), z.1.1 < m := by
    have : Countable (C a) :=
      ((countable_rows G a).mono (show C a ⊆ rows G a from fun _ hu ↦ hu.1)).to_subtype
    obtain ⟨m, hm⟩ := exists_bound_of_countable (countable_iUnion fun u : C a ↦
      (((F (rep a u)).finite_toSet.image fun z ↦ z.1.1).insert (e (F (rep a u)))).countable)
    exact ⟨m, fun u ↦ ⟨hm (mem_iUnion.mpr ⟨u, .inl rfl⟩), fun z hz ↦
      hm (mem_iUnion.mpr ⟨u, .inr ⟨z, hz, rfl⟩⟩)⟩⟩
  choose m hm using hbound
  have hcf : Order.cof Level ≠ ℵ₀ := by
    simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
      Cardinal.aleph0_lt_aleph_one.ne'
  have hc : IsClub {b | ∀ a < b, m a < b} := IsClub.diag hcf fun a ↦ isClub_Ioi (m a)
  obtain ⟨b, hb, hmb, hpos⟩ := d.stationary (e '' A) (hc.inter hcf (isClub_Ioi ⊥))
  let B := e ⁻¹' d.guess b
  have hB : B.Countable := ((to_countable (Iio b)).mono (d.below b)).preimage e.injective
  have sub : B ⊆ A := by
    intro f h
    have : e f ∈ d.guess b := h
    rw [hb] at this
    exact e.injective.mem_set_image.mp this.1
  have old (a : Level) (ha : a < b) (u : C a) : Hit b B (rep a u).val.val := by
    obtain ⟨hk, hz⟩ := hm a u
    refine ⟨F (rep a u), ?_, fun z h ↦ ⟨(hz z h).trans (hmb a ha), hf _ z h⟩⟩
    change e (F (rep a u)) ∈ d.guess b
    rw [hb]
    exact ⟨mem_image_of_mem _ (mem_range_self _), hk.trans (hmb a ha)⟩
  have cover (f : B) : ∃ i, ∀ v : Col → Bool, (∀ z ∈ f.val, v z.1 = z.2) → v ∈ W i := by
    obtain ⟨w, hw⟩ := sub f.property
    rw [← hw]
    exact hi w
  choose i hi' using cover
  have : Countable B := hB.to_subtype
  let early := {w : Y | w.val.val ∈ ⋃ a ∈ Iio b, rows G a}
  have hE : early.Countable :=
    ((to_countable (Iio b)).biUnion fun a _ ↦ countable_rows G a).preimage
      (Subtype.val_injective.comp Subtype.val_injective)
  let j (w : Y) := (hi w).choose
  refine ⟨j '' early ∪ range i, (hE.image j).union (countable_range _), fun x hx ↦ ?_⟩
  let w : Y := ⟨x, hx⟩
  obtain ⟨a, ha⟩ := mem_iUnion.mp w.val.property
  rcases lt_or_ge a b with h | h
  · have hw : w ∈ early := mem_iUnion₂.mpr ⟨a, h, ha⟩
    refine mem_iUnion₂.mpr ⟨j w, Or.inl (mem_image_of_mem _ hw), ?_⟩
    rw [← he]
    exact (hi w).choose_spec _ (hf w)
  have hm' : Matches b B w.val.val := by
    intro c hc
    let u : C c := ⟨cut c w.val.val, cut_mem fun r hr ↦ ha.1 r
      (hr.trans (hc.le.trans h)), w, rfl⟩
    refine ⟨(rep c u).val.val, old c hc u, fun y hy ↦ ?_⟩
    have heq : cut c (rep c u).val.val = cut c w.val.val := u.property.2.choose_spec
    simpa only [cut, hy, ↓reduceIte] using congrFun heq y
  obtain ⟨f, hfb, hfw⟩ := later hpos (hs b) ha h hm'
  refine mem_iUnion₂.mpr ⟨i ⟨f, hfb⟩, Or.inr (mem_range_self _), ?_⟩
  rw [← he]
  exact hi' ⟨f, hfb⟩ _ (fun z hz ↦ (hfw z hz).2)

/-- Under diamond the condensation in TBE-OP-2313 need not exist. -/
public theorem op2313 : Diamond →
    ¬ TkachukCpOpenProblems.HereditarilyLindelofCpCondensesOntoCountablyTight := by
  intro hd hp
  obtain ⟨G, h, hl⟩ := hereditary_tower hd
  obtain ⟨Y, _, _, _, f, hf, hb⟩ := hp _ inferInstance hl
  have : CompactSpace (K G) := isCompact_iff_compactSpace.mp h.compact
  have he : IsEmbedding (fun x : K G ↦ f x.val) :=
    ((hf.comp continuous_subtypeVal).isClosedEmbedding
      (hb.1.comp Subtype.val_injective)).isEmbedding
  exact h.not_tight (PointExtension.tightness he)

/-- Under diamond the stronger condensation in TBE-OP-1897 also fails. -/
public theorem op1897 : Diamond →
    ¬ TkachukCpOpenProblems.HereditarilyLindelofCpCondensesOntoHereditarilySeparable := by
  intro hd hp
  apply op2313 hd
  intro X _ ht hl
  obtain ⟨Y, t, hY, hs, h⟩ := hp X ht hl
  exact ⟨Y, t, hY, CompactHausdorff.hereditarilySeparable_countablyTight, h⟩

end TopologyByExample.OpenProblems.Resolved.HereditaryRows
