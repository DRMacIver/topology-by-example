/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Spaces.LadderSystemSquareSet
import Mathlib.Order.Filter.FilterProduct
import Mathlib.Order.CompleteLattice.PiLex
import Mathlib.Topology.Order.T5
import Mathlib.Topology.Order.Compact
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# A normal nonparacompact ultrapower from square

Build countably many coherent approximations to closed sets avoiding a stationary
set. Their initial segments give a decreasing sequence of intervals in the
ultrapower of a compact lexicographic order. Pressing down prevents a point-finite
refinement of the cover by their complements.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Cardinal Order

namespace TopologyByExample.OpenProblems.Resolved.TbeOp3713

open DowkerAlephTwo SquareSequence LadderSystems

private abbrev K := Omega2

private def Long (b : K) : Prop :=
  ∀ s : Set K, s.Countable → s ⊆ Iio b → ∃ c < b, ∀ a ∈ s, a < c

private theorem lub {s : Set K} (h : BddAbove s) : ∃ a, IsLUB s a := by
  obtain ⟨a, ha, hm⟩ := wellFounded_lt.has_min _ h
  exact ⟨a, ha, fun x hx ↦ le_of_not_gt (hm x hx)⟩

private theorem long_stationary : IsStationary {b | Long b} := by
  intro D hD
  have hi : Nonempty Omega1 := Cardinal.nonempty_ord_toType isRegular_aleph_one.ne_zero
  have hc : Order.cof Omega1 = ℵ₁ := (Ordinal.cof_toType _).trans isRegular_aleph_one.cof_ord
  have := noMaxOrder_of_cof (aleph0_lt_aleph_one.trans_eq hc.symm)
  have step (s : Set K) (hs : s.Countable) : ∃ a ∈ D, ∀ x ∈ s, x < a := by
    obtain ⟨b, hb⟩ := exists_gt_of_countable hs
    obtain ⟨a, ha, hba⟩ := hD.isCofinal b
    exact ⟨a, ha, fun x hx ↦ (hb x hx).trans_le hba⟩
  choose pick hp hs using step
  let f : Omega1 → K := wellFounded_lt.fix fun i g ↦
    pick (range fun j : Iio i ↦ g j.val j.property)
      (by have := (countable_Iio_omega1 i).to_subtype; exact countable_range _)
  have hf (i) : f i ∈ D ∧ ∀ j < i, f j < f i := by
    rw [show f i = _ from WellFounded.fix_eq _ _ i]
    exact ⟨hp _ _, fun j hj ↦ hs _ _ _ ⟨⟨j, hj⟩, rfl⟩⟩
  obtain ⟨t, ht⟩ := exists_gt_of_mk_le_aleph1 ((mk_range_le (f := f)).trans_eq mk_omega1)
  obtain ⟨b, hb⟩ := lub (s := range f) ⟨t, fun _ h ↦ (ht _ h).le⟩
  have hlt (i) : f i < b := by
    obtain ⟨j, hj⟩ := exists_gt i
    exact ((hf j).2 i hj).trans_le (hb.1 (mem_range_self j))
  refine ⟨b, ?_, hD.isLUB_mem (range_subset_iff.mpr fun i ↦ (hf i).1) (range_nonempty _) hb⟩
  intro s hsc hsb
  have he (a : s) : ∃ i, a.val < f i := by
    by_contra! hh
    exact (show a.val < b from hsb a.property).not_ge (hb.2 (by
      rintro _ ⟨i, rfl⟩; exact hh i))
  choose i hi' using he
  have := hsc.to_subtype
  obtain ⟨j, hj⟩ := bounded ((le_aleph0_iff_set_countable.mpr (countable_range i)).trans_lt
    (aleph0_lt_aleph_one.trans_eq hc.symm))
  exact ⟨f j, hlt j, fun x hx ↦ (hi' ⟨x, hx⟩).trans
    ((hf j).2 _ (hj _ (mem_range_self _)))⟩

open scoped Ordinal

private def good (C : K → Set K) (t : Ordinal.{0}) (b : K) : Set K :=
  {a | a < b ∧ IsAcc (C b) a ∧ t < typeLT (C a)}

variable {C : K → Set K} {t : Ordinal.{0}} {a b c : K}

private theorem earlier (hC : IsSquareSeq C) (ha : a ∈ good C t b)
    (hc : c ∈ good C t b) (h : a < c) : a ∈ good C t c := by
  refine ⟨h, ?_, ha.2.2⟩
  rw [hC.coherent b c hc.1 hc.2.1]
  intro d hd
  obtain ⟨i, hi, hdi, hia⟩ := ha.2.1 d hd
  exact ⟨i, ⟨hi, hia.trans h⟩, hdi, hia⟩

private theorem good_long (hC : IsSquareSeq C) (ht : t.card ≤ ℵ₀) (hb : Long b)
    (ha : a < b) : ∃ c ∈ good C t b, a < c := by
  have hlt : t < typeLT (C b) := by
    by_contra! hn
    have hh := (Ordinal.card_le_card hn).trans ht
    rw [Ordinal.card_type] at hh
    obtain ⟨x, hx, h⟩ := hb _ (le_aleph0_iff_set_countable.mp hh) (hC.subset b)
    obtain ⟨d, hd, hxd⟩ := hC.cofinal x b hx
    exact hxd.not_gt (h _ hd)
  obtain ⟨i, hi⟩ := Ordinal.typein_surj LT.lt hlt
  have step (x : Iio b) : ∃ y : Iio b, y.val ∈ C b ∧ x < y := by
    obtain ⟨z, hz, hx⟩ := hb _ (countable_singleton x.val) (singleton_subset_iff.mpr x.property)
    obtain ⟨y, hy, hzy⟩ := hC.cofinal _ _ hz
    exact ⟨⟨y, hC.subset _ hy⟩, hy, (hx _ rfl).trans_le hzy⟩
  choose next hm hg using step
  let u : ℕ → Iio b := Nat.rec ⟨max a i.val, max_lt ha (hC.subset _ i.property)⟩
    fun _ x ↦ next x
  let f (n : ℕ) := (u n).val
  obtain ⟨z, hz, hz'⟩ := hb _ (countable_range f) (range_subset_iff.mpr fun n ↦ (u n).property)
  obtain ⟨c, hc⟩ := lub (s := range f) ⟨z, fun _ h ↦ (hz' _ h).le⟩
  have hcb : c < b := (hc.2 fun _ h ↦ (hz' _ h).le).trans_lt hz
  have hf (n) : f n < f (n + 1) := hg (u n)
  have hx : max a i.val < c := (hf 0).trans_le (hc.1 (mem_range_self 1))
  have hacc : IsAcc (C b) c := by
    intro x hxc
    obtain ⟨n, hn⟩ : ∃ n, x < f n := by
      by_contra! he
      exact hxc.not_ge (hc.2 (by rintro _ ⟨n, rfl⟩; exact he n))
    exact ⟨_, hm (u n), hn.trans (hf n), (hf (n + 1)).trans_le
      (hc.1 (mem_range_self (n + 2)))⟩
  refine ⟨c, ⟨hcb, hacc, ?_⟩, (max_lt_iff.mp hx).1⟩
  rw [← hi]
  let j : C c := ⟨i.val, by rw [hC.coherent _ _ hcb hacc]; exact ⟨i.property, (max_lt_iff.mp hx).2⟩⟩
  let e (x : Iio i) : Iio j := ⟨⟨x.val.val, by
    rw [hC.coherent _ _ hcb hacc]
    exact ⟨x.val.property, (show x.val.val < i.val from x.property).trans (max_lt_iff.mp hx).2⟩⟩,
      x.property⟩
  have he : typeLT (Iio i) ≤ typeLT (Iio j) :=
    (RelEmbedding.ofMonotone e (r := LT.lt) (s := LT.lt) (fun _ _ h ↦ h)).ordinal_type_le
  exact he.trans_lt (Ordinal.typein_lt_type LT.lt j)

private theorem max_good (hC : IsSquareSeq C) (ha : a < b)
    (hn : ∀ c ∈ good C t b, c ≤ a) (hne : (good C t b).Nonempty) :
    ∃ m, IsGreatest (good C t b) m := by
  obtain ⟨m, hm⟩ := lub (s := good C t b) ⟨a, fun _ h ↦ hn _ h⟩
  have hl : m < b := (hm.2 fun _ h ↦ hn _ h).trans_lt ha
  have hacc : IsAcc (C b) m := by
    intro x hx
    obtain ⟨y, hy, hxy⟩ : ∃ y ∈ good C t b, x < y := by
      by_contra! he
      exact hx.not_ge (hm.2 fun _ h ↦ he _ h)
    obtain ⟨z, hz, hxz, hzy⟩ := hy.2.1 _ hxy
    exact ⟨z, hz, hxz, hzy.trans_le (hm.1 hy)⟩
  refine ⟨m, ⟨hl, hacc, ?_⟩, hm.1⟩
  obtain ⟨z, hz⟩ := hne
  rcases (hm.1 hz).lt_or_eq with h | rfl
  · exact hz.2.2.trans (Square.increasing_types hC h hl hz.2.1 hacc)
  exact hz.2.2

private abbrev Row := ℕ → Set K

private def Match (u v : Row) (a : K) (n : ℕ) : Prop :=
  ∀ x ≤ a, x ∈ u n ↔ x ∈ v n

private structure Valid (S : Set K) (b : K) (u : Row) : Prop where
  /-- Each approximation contains its own index. -/
  mark (n : ℕ) : b ∈ u n
  /-- A tip in the stationary set is never a limit from below. -/
  avoids (n : ℕ) (a : K) : a ∈ S → a ≤ b → ¬ IsAcc (u n) a

private def Fits (C : K → Set K) (t : Ordinal.{0}) (S : Set K)
    (b : K) (f : ∀ a, a < b → Row) (u : Row) : Prop :=
  Valid S b u ∧ (∀ a (h : a < b), ∀ᶠ n in atTop, Match (f a h) u a n) ∧
    ∀ a (h : a ∈ good C t b) n, Match (f a h.1) u a n

private def Agrees (C : K → Set K) (t : Ordinal.{0}) (S : Set K)
    (b : K) (f : ∀ a, a < b → Row) : Prop :=
  ∀ a (h : a < b), Fits C t S a (fun c hc ↦ f c (hc.trans h)) (f a h)

variable {S : Set K} {f : ∀ a, a < b → Row}

private theorem glue (hC : IsSquareSeq C) (hs : ∀ a ∈ S, typeLT (C a) = t)
    (hS : S ⊆ limits K)
    (hf : Agrees C t S b f) (hco : ∀ a < b, ∃ c ∈ good C t b, a < c) :
    ∃ u, Fits C t S b f u := by
  let u : Row := fun n ↦ {x | x = b ∨ ∃ c, ∃ hc : c ∈ good C t b, x ≤ c ∧ x ∈ f c hc.1 n}
  have he (a) (ha : a ∈ good C t b) (n) : Match (f a ha.1) u a n := by
    intro x hx
    refine ⟨fun h ↦ Or.inr ⟨a, ha, hx, h⟩, ?_⟩
    rintro (rfl | ⟨c, hc, hxc, h⟩)
    · exact (ha.1.not_ge hx).elim
    rcases lt_trichotomy a c with h' | rfl | h'
    · exact ((hf c hc.1).2.2 a (earlier hC ha hc h') n x hx).mpr h
    · exact h
    exact ((hf a ha.1).2.2 c (earlier hC hc ha h') n x hxc).mp h
  refine ⟨u, ⟨fun _ ↦ Or.inl rfl, ?_⟩, ?_, he⟩
  · intro n a ha hab hacc
    rcases hab.lt_or_eq with h | rfl
    · obtain ⟨c, hc, hac⟩ := hco _ h
      apply (hf c hc.1).1.avoids n a ha hac.le
      intro y hy
      obtain ⟨x, hx, hyx, hxa⟩ := hacc _ hy
      exact ⟨x, (he c hc n x (hxa.trans hac).le).mpr hx, hyx, hxa⟩
    obtain ⟨d⟩ := hS ha
    obtain ⟨c, hc, _⟩ := hco _ (d.below 0)
    have hle : typeLT (C c) ≤ typeLT (C a) := by
      have hh : C c ⊆ C a := (hC.coherent _ _ hc.1 hc.2.1).symm ▸ inter_subset_left
      exact (RelEmbedding.ofMonotone (inclusion hh) (r := LT.lt) (s := LT.lt)
        (fun _ _ h ↦ h)).ordinal_type_le
    exact hc.2.2.not_ge (hle.trans_eq (hs _ ha))
  intro a ha
  obtain ⟨c, hc, hac⟩ := hco _ ha
  filter_upwards [(hf c hc.1).2.1 a hac] with n hn x hx
  exact (hn x hx).trans (he c hc n x (hx.trans hac.le))

private theorem diag (hC : IsSquareSeq C) (ht : t.card ≤ ℵ₀)
    (hf : Agrees C t S b f) (ha : a < b) (hn : ∀ c ∈ good C t b, c ≤ a) :
    ∃ u, Fits C t S b f u := by
  classical
  obtain ⟨m, hm, hmax, he⟩ : ∃ m, ∃ hm : m < b, (∀ c ∈ good C t b, c ≤ m) ∧
      ∀ c (h : c ∈ good C t b) n,
      Match (f c h.1) (f m hm) c n := by
    by_cases hh : (good C t b).Nonempty
    · obtain ⟨m, hmem, hm⟩ := max_good hC ha hn hh
      refine ⟨m, hmem.1, fun _ h ↦ hm h, fun c hc n ↦ ?_⟩
      rcases (hm hc).lt_or_eq with h | rfl
      · exact (hf m hmem.1).2.2 c (earlier hC hc hmem h) n
      exact fun _ _ ↦ Iff.rfl
    exact ⟨a, ha, hn, fun c h ↦ (hh ⟨c, h⟩).elim⟩
  have hshort : ¬ Long b := fun hb ↦ by
    obtain ⟨c, hc, h⟩ := good_long hC ht hb ha
    exact h.not_ge (hn c hc)
  unfold Long at hshort
  push Not at hshort
  obtain ⟨s, hs, hsb, hco⟩ := hshort
  obtain ⟨z, hz, -⟩ := hco _ ha
  obtain ⟨g, hg⟩ := hs.exists_surjective ⟨z, hz⟩
  let d : ℕ → Iio b := Nat.rec ⟨m, hm⟩ fun i x ↦ max x ⟨(g i).val, hsb (g i).property⟩
  have hd : Monotone d := monotone_nat_of_le_succ fun i ↦ le_max_left _ _
  let v (i : ℕ) := f (d i).val (d i).property
  let P (n i : ℕ) := ∀ j ≤ i, Match (v j) (v i) (d j).val n
  have hp (i : ℕ) : ∀ᶠ n in atTop, P n i := by
    refine (eventually_all_finite (finite_Iic i)).mpr fun j hj ↦ ?_
    rcases (hd hj).lt_or_eq with h | h
    · exact (hf _ (d i).property).2.1 _ h
    exact .of_forall fun _ x _ ↦ by simp only [v, h]
  let k (n) := Nat.findGreatest (P n) n
  have hk (n) : P n (k n) := Nat.findGreatest_spec (Nat.zero_le n) (by
    intro j hj
    rw [Nat.eq_zero_of_le_zero hj]
    exact fun _ _ ↦ Iff.rfl)
  let u : Row := fun n ↦ insert b (v (k n) n ∩ Iic (d (k n)).val)
  have hit (n i) (h : i ≤ k n) : Match (v i) u (d i).val n := by
    intro x hx
    have hxb := (hx.trans (hd h)).trans_lt (d (k n)).property
    exact (hk n i h x hx).trans ⟨fun h1 ↦ Or.inr ⟨h1, hx.trans (hd h)⟩,
      fun h1 ↦ (h1.resolve_left hxb.ne).1⟩
  refine ⟨u, ⟨fun _ ↦ Or.inl rfl, ?_⟩, ?_, ?_⟩
  · intro n r hr hrb hacc
    rcases le_or_gt r (d (k n)).val with h | h
    · apply (hf _ (d (k n)).property).1.avoids n r hr h
      intro y hy
      obtain ⟨x, hx, h1, h2⟩ := hacc _ hy
      exact ⟨x, (hx.resolve_left (h2.trans_le hrb).ne).1, h1, h2⟩
    obtain ⟨x, hx, h1, h2⟩ := hacc _ h
    exact h1.not_ge (hx.resolve_left (h2.trans_le hrb).ne).2
  · intro c hc
    obtain ⟨y, hy, hcy⟩ := hco _ hc
    obtain ⟨i, hi⟩ := hg ⟨y, hy⟩
    have h : c ≤ (d (i + 1)).val := by
      have h' : c ≤ (g i).val := hi.symm ▸ hcy
      exact h'.trans (le_max_right _ _)
    have hv : ∀ᶠ n in atTop, Match (f c hc) (v (i + 1)) c n := by
      rcases h.lt_or_eq with h' | rfl
      · exact (hf _ (d (i + 1)).property).2.1 _ h'
      exact .of_forall fun _ _ _ ↦ Iff.rfl
    filter_upwards [eventually_ge_atTop (i + 1), hp (i + 1), hv] with n h1 h2 h3 x hx
    exact (h3 x hx).trans (hit n _ (Nat.le_findGreatest h1 h2) x (hx.trans h))
  intro c hc n x hx
  have hcm := hmax c hc
  exact (he c hc n x hx).trans (hit n 0 (Nat.zero_le _) x (hx.trans hcm))

private theorem rows (h : SquareOmegaOne) :
    ∃ F : K → Row, (∀ a b, a < b → ∀ᶠ n in atTop, Match (F a) (F b) a n) ∧
      ∀ (n : ℕ) (E : Set K), ∃ d, ∀ b, d < b → Long b →
        ¬ ∀ x < b, x ∈ E ↔ x ∈ F b n := by
  classical
  obtain ⟨C, hC⟩ := h
  obtain ⟨S, hS, hst, hs⟩ := Square.stationary_equal_types hC
  obtain ⟨z, hz⟩ := hst.nonempty
  let t := typeLT (C z)
  have ht : t.card ≤ ℵ₀ := by
    unfold t
    rw [Ordinal.card_type]
    exact le_aleph0_iff_set_countable.mpr (Square.countable_term hC (hS hz))
  have step (b) (f : ∀ a, a < b → Row) :
      ∃ u, Agrees C t S b f → Fits C t S b f u := by
    by_cases hh : Agrees C t S b f
    · by_cases hc : ∀ a < b, ∃ c ∈ good C t b, a < c
      · exact (glue hC (fun a ha ↦ hs a ha z hz) hS hh hc).imp fun _ e _ ↦ e
      push Not at hc
      obtain ⟨a, ha, hn⟩ := hc
      exact (diag hC ht hh ha hn).imp fun _ e _ ↦ e
    exact ⟨fun _ ↦ ∅, fun h ↦ (hh h).elim⟩
  choose g hg using step
  let F : K → Row := wellFounded_lt.fix g
  have hf (b) : Fits C t S b (fun a _ ↦ F a) (F b) := by
    induction b using WellFoundedLT.induction with
    | _ b ih =>
      rw [show F b = _ from WellFounded.fix_eq _ _ b]
      exact hg _ _ ih
  refine ⟨F, fun a b h ↦ (hf b).2.1 a h, ?_⟩
  intro n E
  by_contra! hn
  have he (a : K) : ∃ x ∈ E, a < x := by
    obtain ⟨r, hr⟩ := exists_gt a
    obtain ⟨b, hb, hl, he⟩ := hn r
    obtain ⟨x, hx, h⟩ := good_long hC ht hl hb
    exact ⟨x, (he _ hx.1).mpr (((hf b).2.2 x hx n x le_rfl).mp
      ((hf x).1.mark n)), hr.trans h⟩
  choose p hp hlt using he
  obtain ⟨a, ha, hall⟩ := hst (IsClub.diag aleph0_lt_cof_omega2.ne' (fun x ↦ isClub_Ioi (p x)))
  obtain ⟨b, hab, _, he⟩ := hn a
  apply (hf b).1.avoids n a ha hab.le
  intro x hx
  exact ⟨p x, (he _ ((show p x < a from hall _ hx).trans hab)).mp (hp x), hlt x, hall x hx⟩

noncomputable section

private abbrev X := Lex (K → Bool)
private abbrev D := (hyperfilter ℕ).toFilter
private abbrev Y := Germ D X

local instance : TopologicalSpace X := Preorder.topology _
local instance : OrderTopology X := ⟨rfl⟩
local instance : TopologicalSpace Y := Preorder.topology _
local instance : OrderTopology Y := ⟨rfl⟩

private def q (f : ℕ → X) : Y := ↑f

private theorem onto : Function.Surjective q := fun y ↦
  Germ.inductionOn y fun f ↦ ⟨f, rfl⟩

private theorem forward {U : Set Y} (hU : IsOpen U) :
    ∀ f : ℕ → X, q f ∈ U →
      ∃ V : ℕ → Set X, (∀ i, IsOpen (V i)) ∧ (∀ᶠ i in D, f i ∈ V i) ∧
        ∀ g : ℕ → X, (∀ᶠ i in D, g i ∈ V i) → q g ∈ U := by
  rw [isOpen_iff_generate_intervals] at hU
  induction hU with
  | basic s hs =>
    obtain ⟨y, hy⟩ := hs
    obtain ⟨u, rfl⟩ := onto y
    rcases hy with rfl | rfl
    · exact fun _ h ↦ ⟨fun i ↦ Ioi (u i), fun _ ↦ isOpen_Ioi, Germ.coe_lt.mp h,
        fun _ hg ↦ Germ.coe_lt.mpr hg⟩
    exact fun _ h ↦ ⟨fun i ↦ Iio (u i), fun _ ↦ isOpen_Iio, Germ.coe_lt.mp h,
      fun _ hg ↦ Germ.coe_lt.mpr hg⟩
  | univ => exact fun _ _ ↦ ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ,
      .of_forall fun _ ↦ trivial, fun _ _ ↦ trivial⟩
  | inter _ _ _ _ ih jh =>
    intro f h
    obtain ⟨V, hv, hf, hs⟩ := ih f h.1
    obtain ⟨W, hw, hg, ht⟩ := jh f h.2
    exact ⟨fun i ↦ V i ∩ W i, fun i ↦ (hv i).inter (hw i), hf.and hg,
      fun g he ↦ ⟨hs g (he.mono fun _ h ↦ h.1), ht g (he.mono fun _ h ↦ h.2)⟩⟩
  | sUnion _ _ ih =>
    rintro f ⟨s, hs, hf⟩
    obtain ⟨V, hv, h, ht⟩ := ih s hs f hf
    exact ⟨V, hv, h, fun g hg ↦ ⟨s, hs, ht g hg⟩⟩

private theorem reversePart {U : Set Y} {f : ℕ → X} (hf : q f ∈ U)
    {V : ℕ → Set X} (hv : ∀ i, IsOpen (V i)) (hg : ∀ᶠ i in D, f i ∈ V i)
    (ht : ∀ g : ℕ → X, (∀ᶠ i in D, g i ∈ V i) → q g ∈ U) : U ∈ 𝓝 (q f) := by
  have hleft : ∀ᶠ y in 𝓝 (q f), y < q f → y ∈ U := by
    by_cases h : ∃ y, y < q f
    · obtain ⟨y, hy⟩ := h
      obtain ⟨u, rfl⟩ := onto y
      have he (i : ℕ) : ∃ z, f i ∈ V i → u i < f i → z < f i ∧ Ioc z (f i) ⊆ V i := by
        by_cases h : f i ∈ V i ∧ u i < f i
        · obtain ⟨z, hz⟩ := exists_Ioc_subset_of_mem_nhds ((hv i).mem_nhds h.1) ⟨_, h.2⟩
          exact ⟨z, fun _ _ ↦ hz⟩
        exact ⟨u i, fun h1 h2 ↦ (h ⟨h1, h2⟩).elim⟩
      choose z hz using he
      have hh := (hg.and (Germ.coe_lt.mp hy)).mono fun i h ↦ hz i h.1 h.2
      have hl : q z < q f := Germ.coe_lt.mpr (hh.mono fun _ h ↦ h.1)
      filter_upwards [lt_mem_nhds hl] with w hw hw'
      obtain ⟨g, rfl⟩ := onto w
      apply ht
      filter_upwards [hh, Germ.coe_lt.mp hw, Germ.coe_lt.mp hw'] with i h h1 h2
      exact h.2 ⟨h1, h2.le⟩
    exact .of_forall fun y hy ↦ (h ⟨y, hy⟩).elim
  have hright : ∀ᶠ y in 𝓝 (q f), q f < y → y ∈ U := by
    by_cases h : ∃ y, q f < y
    · obtain ⟨y, hy⟩ := h
      obtain ⟨u, rfl⟩ := onto y
      have he (i : ℕ) : ∃ z, f i ∈ V i → f i < u i → f i < z ∧ Ico (f i) z ⊆ V i := by
        by_cases h : f i ∈ V i ∧ f i < u i
        · obtain ⟨z, hz⟩ := exists_Ico_subset_of_mem_nhds ((hv i).mem_nhds h.1) ⟨_, h.2⟩
          exact ⟨z, fun _ _ ↦ hz⟩
        exact ⟨u i, fun h1 h2 ↦ (h ⟨h1, h2⟩).elim⟩
      choose z hz using he
      have hh := (hg.and (Germ.coe_lt.mp hy)).mono fun i h ↦ hz i h.1 h.2
      have hl : q f < q z := Germ.coe_lt.mpr (hh.mono fun _ h ↦ h.1)
      filter_upwards [gt_mem_nhds hl] with w hw hw'
      obtain ⟨g, rfl⟩ := onto w
      apply ht
      filter_upwards [hh, Germ.coe_lt.mp hw, Germ.coe_lt.mp hw'] with i h h1 h2
      exact h.2 ⟨h2.le, h1⟩
    exact .of_forall fun y hy ↦ (h ⟨y, hy⟩).elim
  filter_upwards [hleft, hright] with y h1 h2
  rcases lt_trichotomy y (q f) with h | rfl | h
  · exact h1 h
  · exact hf
  exact h2 h

private def endpoint (F : K → Row) (b : K) (r : Bool) (n : ℕ) : X :=
  open scoped Classical in toLex fun x ↦ if x < b then decide (x ∈ F b n) else r

private def lo (F : K → Row) (b : K) : Y := q (endpoint F b false)
private def hi (F : K → Row) (b : K) : Y := q (endpoint F b true)

private theorem ep_lt {F : K → Row} {x : K} {r : Bool} {n : ℕ} (h : x < b) :
    endpoint F b r n x = true ↔ x ∈ F b n := by
  classical
  simp [endpoint, h]

private theorem ep_ge {F : K → Row} {x : K} {r : Bool} {n : ℕ} (h : b ≤ x) :
    endpoint F b r n x = r := by
  simp [endpoint, h.not_gt]

private theorem outside {F : K → Row} {u : X} {n : ℕ}
    (h : ¬ ∀ x < b, u x = true ↔ x ∈ F b n) :
    u < endpoint F b false n ∨ endpoint F b true n < u := by
  have he : {x | x < b ∧ u x ≠ endpoint F b false n x}.Nonempty := by
    by_contra hn
    apply h
    intro x hx
    have he : u x = endpoint F b false n x := by
      by_contra he
      exact hn ⟨x, hx, he⟩
    rw [he, ep_lt hx]
  obtain ⟨i, ⟨hi, hne⟩, hm⟩ := wellFounded_lt.has_min _ he
  have hsame (x) (hx : x < b) : endpoint F b false n x = endpoint F b true n x := by
    simp [endpoint, hx]
  have hpre (x) (hx : x < i) : u x = endpoint F b false n x := by
    by_contra hh
    exact hm x ⟨hx.trans hi, hh⟩ hx
  rcases lt_or_gt_of_ne hne with h' | h'
  · exact Or.inl ⟨i, hpre, h'⟩
  exact Or.inr ⟨i, fun x hx ↦ ((hpre x hx).trans (hsame x (hx.trans hi))).symm,
    (hsame _ hi).symm.trans_lt h'⟩

variable {F : K → Row}
  (hf : ∀ a b, a < b → ∀ᶠ n in atTop, Match (F a) (F b) a n)

private theorem cover
    (hn : ∀ (n : ℕ) (E : Set K), ∃ d, ∀ b, d < b → Long b →
      ¬ ∀ x < b, x ∈ E ↔ x ∈ F b n) :
    (⋃ b, Iio (lo F b) ∪ Ioi (hi F b)) = Set.univ := by
  apply iUnion_eq_univ_iff.mpr
  intro y
  obtain ⟨u, rfl⟩ := onto y
  choose d hd using fun n ↦ hn n {x | u n x = true}
  obtain ⟨c, hc⟩ := exists_gt_of_countable (countable_range d)
  obtain ⟨b, hb, hcb⟩ := long_stationary.isCofinal c
  refine ⟨b, ?_⟩
  have he (n) := outside (u := u n) (hd n b ((hc _ (mem_range_self n)).trans_le hcb) hb)
  rcases Ultrafilter.eventually_or.mp (Eventually.of_forall (f := D) he) with h | h
  · exact Or.inl (Germ.coe_lt.mpr h)
  exact Or.inr (Germ.coe_lt.mpr h)

include hf

omit hf in
private theorem compat {n : ℕ} (h : Match (F a) (F b) a n) (hab : a < b)
    (r s : Bool) (x : K) (hx : x < a) : endpoint F a r n x = endpoint F b s n x := by
  simp [endpoint, hx, hx.trans hab, h x hx.le]

private theorem upper (a b : K) : lo F a ≤ hi F b := by
  by_contra! h
  have hco : ∀ᶠ n in atTop, ∀ x, x < b → x < a →
      endpoint F b true n x = endpoint F a false n x := by
    rcases lt_trichotomy a b with h' | rfl | h'
    · filter_upwards [hf a b h'] with n hn x _ hx
      exact (compat hn h' _ _ _ hx).symm
    · exact .of_forall fun _ x hx _ ↦ by simp [endpoint, hx]
    filter_upwards [hf b a h'] with n hn x hx _
    exact compat hn h' _ _ _ hx
  obtain ⟨n, hn, i, _, hi⟩ := ((hco.filter_mono Nat.hyperfilter_le_atTop).and
    (Germ.coe_lt.mp h)).exists
  by_cases hb : i < b
  · by_cases ha : i < a
    · exact hi.ne (hn i hb ha)
    rw [ep_ge (le_of_not_gt ha)] at hi
    exact hi.not_ge bot_le
  rw [ep_ge (le_of_not_gt hb)] at hi
  exact hi.not_ge le_top

private theorem mono : Monotone (lo F) := by
  intro a b hab
  rcases hab.lt_or_eq with h | rfl
  · by_contra! he
    obtain ⟨n, hn, i, _, hi⟩ := (((hf a b h).filter_mono Nat.hyperfilter_le_atTop).and
      (Germ.coe_lt.mp he)).exists
    by_cases ha : i < a
    · exact hi.ne (compat hn h _ _ _ ha).symm
    rw [ep_ge (le_of_not_gt ha)] at hi
    exact hi.not_ge bot_le
  exact le_rfl

private theorem approach (hb : Long b) {y : Y} (hy : y < lo F b) :
    ∃ a < b, y < lo F a := by
  obtain ⟨u, rfl⟩ := onto y
  let s := {n | u n < endpoint F b false n}
  have hs : s ∈ D := Germ.coe_lt.mp hy
  have he (n : s) : ∃ i < b, (∀ j < i, u n.val j = endpoint F b false n.val j) ∧
      u n.val i < endpoint F b false n.val i := by
    obtain ⟨i, h, h'⟩ := n.property
    refine ⟨i, ?_, h, h'⟩
    by_contra hh
    rw [ep_ge (le_of_not_gt hh)] at h'
    exact h'.not_ge bot_le
  choose i hi he' using he
  obtain ⟨a, ha, hia⟩ := hb _ (countable_range i) (range_subset_iff.mpr hi)
  refine ⟨a, ha, Germ.coe_lt.mpr ?_⟩
  filter_upwards [hs, (hf a b ha).filter_mono Nat.hyperfilter_le_atTop] with n hn h
  let m : s := ⟨n, hn⟩
  have hil := hia (i m) (mem_range_self _)
  exact ⟨i m, fun j hj ↦ ((he' m).1 j hj).trans (compat h ha false false j
    (hj.trans hil)).symm, (he' m).2.trans_eq (compat h ha false false _ hil).symm⟩

private theorem enter (hb : Long b) {U : Set Y} (hu : U ∈ 𝓝 (lo F b)) :
    ∃ a < b, lo F a ∈ U := by
  by_cases h : ∃ y, y < lo F b
  · obtain ⟨y, hy, hyu⟩ := exists_Ioc_subset_of_mem_nhds hu h
    obtain ⟨a, ha, hya⟩ := approach hf hb hy
    exact ⟨a, ha, hyu ⟨hya, mono hf ha.le⟩⟩
  obtain ⟨a, ha, -⟩ := hb _ countable_empty (empty_subset _)
  have he := le_antisymm (mono hf ha.le) (le_of_not_gt fun he ↦ h ⟨_, he⟩)
  exact ⟨a, ha, he.symm ▸ mem_of_mem_nhds hu⟩

private theorem failure
    (hn : ∀ (n : ℕ) (E : Set K), ∃ d, ∀ b, d < b → Long b →
      ¬ ∀ x < b, x ∈ E ↔ x ∈ F b n) :
    ¬ ParacompactSpace Y := by
  classical
  intro hp
  obtain ⟨v, hv, hc, hl, hr⟩ := precise_refinement
    (fun b ↦ Iio (lo F b) ∪ Ioi (hi F b))
    (fun _ ↦ isOpen_Iio.union isOpen_Ioi) (cover hn)
  choose i hi' using fun b ↦ iUnion_eq_univ_iff.mp hc (lo F b)
  have he (b) : ∃ a, Long b → a < b ∧ lo F a ∈ v (i b) := by
    by_cases h : Long b
    · obtain ⟨a, hh⟩ := enter hf h ((hv _).mem_nhds (hi' b))
      exact ⟨a, fun _ ↦ hh⟩
    exact ⟨b, fun hh ↦ (h hh).elim⟩
  choose f hf' using he
  obtain ⟨a, ha⟩ := exists_isStationary_preimage_singleton aleph0_lt_cof_omega2.ne'
    long_stationary (fun b h ↦ (hf' b h).1)
  obtain ⟨m, hm⟩ := (hl.point_finite (lo F a)).bddAbove
  obtain ⟨b, ⟨hb, hba⟩, hmb⟩ := ha (isClub_Ioi m)
  have hfb : f b = a := hba
  have hib : i b ≤ m := hm (show lo F a ∈ v (i b) from hfb ▸ (hf' b hb).2)
  rcases hr _ (hi' b) with h | h
  · exact (show lo F b < lo F (i b) from h).not_ge (mono hf (hib.trans hmb.le))
  exact (show hi F (i b) < lo F b from h).not_ge (upper hf _ _)

omit hf in
/-- Under square, a compact Hausdorff order has a normal nonparacompact ultrapower. -/
public theorem proved (h : SquareOmegaOne) :
    PearlTopologyProceedings1.PearlD05UltrapowerParacompactNormalNonparacompact := by
  obtain ⟨G, hg, hn⟩ := rows h
  refine ⟨X, ℕ, Y, inferInstance, inferInstance, hyperfilter ℕ, q, inferInstance,
    inferInstance, onto, fun _ _ ↦ Germ.coe_eq, ?_, inferInstance, failure hg hn⟩
  refine fun U ↦ ⟨forward, fun hu ↦ isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_⟩
  obtain ⟨u, rfl⟩ := onto y
  obtain ⟨V, hv, h1, h2⟩ := hu u hy
  exact reversePart hy hv h1 h2

end

end TopologyByExample.OpenProblems.Resolved.TbeOp3713
