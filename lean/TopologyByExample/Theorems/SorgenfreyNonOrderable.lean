/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SorgenfreyLine
public import Mathlib.Topology.Order.OrderClosed
public import Mathlib.Topology.Order.DenselyOrdered

/-!
# The Sorgenfrey line is not linearly orderable

Suppose a linear order `≺` on the real line induces the Sorgenfrey topology. Every point that is a
limit from both sides in the order `≺` has an order interval `(d, f)` with rational ends (a
countable dense set) inside `[x, x + 1)`, which makes `x` the real minimum of that interval, so
there are only countably many such points. The remaining points are the least and greatest points
and the points with an immediate predecessor or successor. Counting the latter uses an
approximation argument for jumps: each jump `a ≺ y` is recorded by a rational `d ≺ a` and a
scale `n`, and two jumps with the same record would lie in one convex set of small real diameter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.SatV1

/-- The properties of the Sorgenfrey topology, relative to a bijection `e` with the real line,
used in the argument: the sets `[e y, e y + ε)` form a base of neighbourhoods of `y`. -/
structure SorgenfreyLike {Y : Type*} [TopologicalSpace Y] (e : Y ≃ ℝ) : Prop where
  /-- Half-open windows are neighbourhoods. -/
  window_mem : ∀ y (ε : ℝ), 0 < ε → {z | e y ≤ e z ∧ e z < e y + ε} ∈ 𝓝 y
  /-- Every neighbourhood contains a half-open window. -/
  window_sub : ∀ y (U : Set Y), U ∈ 𝓝 y → ∃ ε : ℝ, 0 < ε ∧ {z | e y ≤ e z ∧ e z < e y + ε} ⊆ U

section

variable {Y : Type*} [TopologicalSpace Y] [LinearOrder Y] [OrderTopology Y] {e : Y ≃ ℝ}

omit [TopologicalSpace Y] [LinearOrder Y] [OrderTopology Y] in
/-- A countable set of points with rational coordinates. -/
def ratPoints (e : Y ≃ ℝ) : Set Y := range fun q : ℚ => e.symm q

omit [TopologicalSpace Y] [LinearOrder Y] [OrderTopology Y] in
theorem countable_ratPoints : (ratPoints e).Countable := countable_range _

omit [LinearOrder Y] [OrderTopology Y] in
/-- Every nonempty open set of a Sorgenfrey-like space meets the rational points. -/
theorem exists_ratPoint_mem (h : SorgenfreyLike e) {U : Set Y} (hU : IsOpen U)
    (hne : U.Nonempty) : ∃ d ∈ ratPoints e, d ∈ U := by
  obtain ⟨y, hy⟩ := hne
  obtain ⟨ε, hε, hsub⟩ := h.window_sub y U (hU.mem_nhds hy)
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show e y < e y + ε by linarith)
  exact ⟨e.symm q, ⟨q, rfl⟩, hsub ⟨by simpa using hq1.le, by simpa using hq2⟩⟩

omit [LinearOrder Y] [OrderTopology Y] in
theorem not_isOpen_singleton (h : SorgenfreyLike e) (z : Y) : ¬IsOpen ({z} : Set Y) := by
  intro ho
  obtain ⟨ε, hε, hsub⟩ := h.window_sub z {z} (ho.mem_nhds rfl)
  have hw : e.symm (e z + ε / 2) ∈ ({z} : Set Y) :=
    hsub ⟨by simp; linarith, by simp; linarith⟩
  have : e.symm (e z + ε / 2) = z := hw
  have h2 := congrArg e this
  simp at h2
  linarith

/-- The set of points with a window-sized convex neighbourhood on each side is countable:
two-sided limits of the order. -/
theorem countable_twoSided (h : SorgenfreyLike e) :
    {x : Y | (∃ a, a < x) ∧ (∃ b, x < b) ∧ (∀ a, a < x → (Ioo a x).Nonempty) ∧
      ∀ b, x < b → (Ioo x b).Nonempty}.Countable := by
  set S := {x : Y | (∃ a, a < x) ∧ (∃ b, x < b) ∧ (∀ a, a < x → (Ioo a x).Nonempty) ∧
      ∀ b, x < b → (Ioo x b).Nonempty} with hS
  have hex : ∀ x ∈ S, ∃ p : Y × Y, p.1 ∈ ratPoints e ∧ p.2 ∈ ratPoints e ∧ x ∈ Ioo p.1 p.2 ∧
      Ioo p.1 p.2 ⊆ {z | e x ≤ e z ∧ e z < e x + 1} := by
    rintro x ⟨hl, hu, hlim, hlim'⟩
    obtain ⟨l, u, hxlu, hsub⟩ := (mem_nhds_iff_exists_Ioo_subset' hl hu).1
      (h.window_mem x 1 one_pos)
    obtain ⟨d, hd, hdl⟩ := exists_ratPoint_mem h isOpen_Ioo (hlim l hxlu.1)
    obtain ⟨f, hf, hfu⟩ := exists_ratPoint_mem h isOpen_Ioo (hlim' u hxlu.2)
    exact ⟨(d, f), hd, hf, ⟨hdl.2, hfu.1⟩,
      (Ioo_subset_Ioo hdl.1.le hfu.2.le).trans hsub⟩
  choose! Φ hΦ using hex
  refine MapsTo.countable_of_injOn (f := Φ) (t := ratPoints e ×ˢ ratPoints e) (fun x hx => ?_)
    (fun x hx x' hx' hxx' => ?_) (countable_ratPoints.prod countable_ratPoints)
  · exact ⟨(hΦ x hx).1, (hΦ x hx).2.1⟩
  · have h1 := (hΦ x hx).2.2.2 (by rw [hxx']; exact (hΦ x' hx').2.2.1)
    have h2 := (hΦ x' hx').2.2.2 (by rw [← hxx']; exact (hΦ x hx).2.2.1)
    exact e.injective (le_antisymm h1.1 h2.1)

/-- A point with an immediate predecessor. -/
def HasPred (y : Y) : Prop := ∃ a, a < y ∧ ∀ z, a < z → ¬z < y

omit [TopologicalSpace Y] [OrderTopology Y] in
theorem pair_aux (n : ℕ) (d : Y) {y a a' : Y} {C' : Set Y}
    (hay : a < y) (hmin : ∀ z, a < z → ¬z < y) (hr : 1 / ((n : ℝ) + 1) < |e y - e a|)
    (hda : d < a) (ha' : a' ∈ C') (hd' : d ∈ C') (hC' : C'.OrdConnected)
    (hdiam : ∀ z ∈ C', ∀ w ∈ C', |e z - e w| < 1 / ((n : ℝ) + 1)) (haa' : a < a') :
    False := by
  have hya' : y ≤ a' := by
    by_contra hlt
    exact hmin a' haa' (not_le.1 hlt)
  have hmemA : a ∈ C' := hC'.out hd' ha' ⟨hda.le, haa'.le⟩
  have hmemY : y ∈ C' := hC'.out hd' ha' ⟨(hda.trans hay).le, hya'⟩
  have := hdiam y hmemY a hmemA
  linarith

theorem countable_hasPred (h : SorgenfreyLike e) : {y : Y | HasPred y}.Countable := by
  set S := {y : Y | HasPred y} with hS
  have hex : ∀ y ∈ S, ∃ (n : ℕ) (d a : Y) (C : Set Y), a < y ∧ (∀ z, a < z → ¬z < y) ∧
      1 / ((n : ℝ) + 1) < |e y - e a| ∧ a ∈ C ∧ d ∈ C ∧ d < a ∧ d ∈ ratPoints e ∧
      C.OrdConnected ∧ ∀ z ∈ C, ∀ w ∈ C, |e z - e w| < 1 / ((n : ℝ) + 1) := by
    rintro y ⟨a, hay, hmin⟩
    have hne : e y ≠ e a := fun hh => (ne_of_gt hay) (e.injective hh)
    have hr : 0 < |e y - e a| := abs_pos.2 (sub_ne_zero.2 hne)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    have hδ : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    -- `a` is not the least point, and has no immediate predecessor
    have hnotmin : ∃ l, l < a := by
      by_contra hno
      push Not at hno
      have : ({a} : Set Y) = Iio y := by
        ext z
        simp only [mem_singleton_iff, mem_Iio]
        constructor
        · rintro rfl; exact hay
        · intro hz
          rcases lt_trichotomy z a with h1 | h1 | h1
          · exact absurd h1 (not_lt.2 (hno z))
          · exact h1
          · exact absurd hz (hmin z h1)
      exact not_isOpen_singleton h a (this ▸ isOpen_Iio)
    have hnopred : ∀ l, l < a → (Ioo l a).Nonempty := by
      intro l hl
      by_contra hemp
      have hemp' : ∀ z, ¬(l < z ∧ z < a) := fun z hz => hemp ⟨z, hz⟩
      have : ({a} : Set Y) = Ioo l y := by
        ext z
        simp only [mem_singleton_iff, mem_Ioo]
        constructor
        · rintro rfl; exact ⟨hl, hay⟩
        · rintro ⟨hz1, hz2⟩
          rcases lt_trichotomy z a with h1 | h1 | h1
          · exact absurd ⟨hz1, h1⟩ (hemp' z)
          · exact h1
          · exact absurd hz2 (hmin z h1)
      exact not_isOpen_singleton h a (this ▸ isOpen_Ioo)
    obtain ⟨l, u, hmem, hsub⟩ := (mem_nhds_iff_exists_Ioo_subset' hnotmin ⟨y, hay⟩).1
      (h.window_mem a _ hδ)
    obtain ⟨d, hd, hdl⟩ := exists_ratPoint_mem h isOpen_Ioo (hnopred l hmem.1)
    refine ⟨n, d, a, Ioo l u, hay, hmin, hn, hmem, ⟨hdl.1, hdl.2.trans hmem.2⟩, hdl.2, hd,
      ordConnected_Ioo, fun z hz w hw => ?_⟩
    have hz' := hsub hz
    have hw' := hsub hw
    rw [abs_lt]
    constructor <;> linarith [hz'.1, hz'.2, hw'.1, hw'.2]
  choose! n d a C hay hmin hr haC hdC hda hdr hCo hdiam using hex
  refine MapsTo.countable_of_injOn (f := fun y => (n y, d y)) (t := univ ×ˢ ratPoints e)
    (fun y hy => ⟨trivial, hdr y hy⟩) (fun y hy y' hy' hyy' => ?_)
    (countable_univ.prod countable_ratPoints)
  have hn : n y = n y' := congrArg Prod.fst hyy'
  have hd : d y = d y' := congrArg Prod.snd hyy'
  rcases lt_trichotomy (a y) (a y') with hlt | heq | hgt
  · exfalso
    refine pair_aux (n y') (d y) (hay y hy) (hmin y hy) (hn ▸ hr y hy) (hda y hy)
      (haC y' hy') (hd ▸ hdC y' hy') (hCo y' hy') (hdiam y' hy') hlt
  · have h1 : ¬y' < y := hmin y hy y' (by rw [heq]; exact hay y' hy')
    have h2 : ¬y < y' := hmin y' hy' y (by rw [← heq]; exact hay y hy)
    exact (lt_trichotomy y y').resolve_left h2 |>.resolve_right h1
  · exfalso
    refine pair_aux (n y) (d y') (hay y' hy') (hmin y' hy') (hn ▸ hr y' hy') (hda y' hy')
      (haC y hy) (hd ▸ hdC y hy) (hCo y hy) (hdiam y hy) hgt

/-- A point with an immediate successor. -/
def HasSucc (y : Y) : Prop := ∃ b, y < b ∧ ∀ z, y < z → ¬z < b

/-- The dual statement of `countable_hasPred`, for points with an immediate successor. -/
theorem countable_hasSucc (h : SorgenfreyLike e) : {y : Y | HasSucc y}.Countable := by
  have h' : SorgenfreyLike (Equiv.trans OrderDual.ofDual e : Yᵒᵈ ≃ ℝ) :=
    ⟨fun y ε hε => h.window_mem (OrderDual.ofDual y) ε hε,
      fun y U hU => h.window_sub (OrderDual.ofDual y) U hU⟩
  refine ((countable_hasPred h').image OrderDual.ofDual).mono fun y hy => ?_
  obtain ⟨b, hb, hmin⟩ := hy
  exact ⟨OrderDual.toDual y, ⟨OrderDual.toDual b, hb, fun z hz hzz => hmin (OrderDual.ofDual z) hzz
    hz⟩, rfl⟩

omit [TopologicalSpace Y] [OrderTopology Y] in
theorem subsingleton_least : {x : Y | ∀ a, ¬a < x}.Subsingleton := by
  intro x hx x' hx'
  rcases lt_trichotomy x x' with h | h | h
  · exact absurd h (hx' x)
  · exact h
  · exact absurd h (hx x')

omit [TopologicalSpace Y] [OrderTopology Y] in
theorem subsingleton_greatest : {x : Y | ∀ b, ¬x < b}.Subsingleton := by
  intro x hx x' hx'
  rcases lt_trichotomy x x' with h | h | h
  · exact absurd h (hx x')
  · exact h
  · exact absurd h (hx' x)

/-- A linear order cannot induce a Sorgenfrey-like topology: the space would be countable. -/
theorem false_of_sorgenfreyLike (h : SorgenfreyLike e) : False := by
  have hcov : (univ : Set Y) ⊆ ({x : Y | (∃ a, a < x) ∧ (∃ b, x < b) ∧
        (∀ a, a < x → (Ioo a x).Nonempty) ∧ ∀ b, x < b → (Ioo x b).Nonempty} ∪
      {x : Y | ∀ a, ¬a < x} ∪ {x : Y | ∀ b, ¬x < b} ∪ {y : Y | HasPred y}) ∪
      {y : Y | HasSucc y} := by
    intro x _
    by_cases h1 : ∃ a, a < x
    · by_cases h2 : ∃ b, x < b
      · by_cases h3 : ∀ a, a < x → (Ioo a x).Nonempty
        · by_cases h4 : ∀ b, x < b → (Ioo x b).Nonempty
          · exact Or.inl (Or.inl (Or.inl (Or.inl ⟨h1, h2, h3, h4⟩)))
          · push Not at h4
            obtain ⟨b, hb, hemp⟩ := h4
            exact Or.inr ⟨b, hb, fun z hz hzb => by
              have : z ∈ Ioo x b := ⟨hz, hzb⟩
              rw [hemp] at this; exact this⟩
        · push Not at h3
          obtain ⟨a, ha, hemp⟩ := h3
          exact Or.inl (Or.inr ⟨a, ha, fun z hz hzx => by
            have : z ∈ Ioo a x := ⟨hz, hzx⟩
            rw [hemp] at this; exact this⟩)
      · push Not at h2
        exact Or.inl (Or.inl (Or.inr fun b => not_lt.2 (h2 b)))
    · push Not at h1
      exact Or.inl (Or.inl (Or.inl (Or.inr fun a => not_lt.2 (h1 a))))
  have hc : (univ : Set Y).Countable :=
    (((((countable_twoSided h).union subsingleton_least.finite.countable).union
      subsingleton_greatest.finite.countable).union (countable_hasPred h)).union
      (countable_hasSucc h)).mono hcov
  have : (univ : Set ℝ).Countable := by
    have := hc.image e
    rwa [image_univ_of_surjective e.surjective] at this
  exact Cardinal.not_countable_real this

end

open SorgenfreyLine in
/-- The Sorgenfrey line is sorgenfrey-like for its own bijection with the real line. -/
theorem sorgenfreyLike_sorgenfreyLine : SorgenfreyLike (toReal.toEquiv : ℝₗ ≃ ℝ) where
  window_mem y ε hε := by
    have hlt : y < toReal.symm (toReal y + ε) := by
      rw [← toReal_lt_toReal]; simpa using hε
    refine Filter.mem_of_superset ((isOpen_Ico y (toReal.symm (toReal y + ε))).mem_nhds
      ⟨le_rfl, hlt⟩) fun z hz => ?_
    refine ⟨toReal_le_toReal.2 hz.1, ?_⟩
    have := toReal_lt_toReal.2 hz.2
    simpa using this
  window_sub y U hU := by
    obtain ⟨b, hb, hsub⟩ := (nhds_basis_Ico y).mem_iff.1 hU
    refine ⟨toReal b - toReal y, by have := toReal_lt_toReal.2 hb; linarith,
      fun z hz => hsub ⟨?_, ?_⟩⟩
    · exact toReal_le_toReal.1 hz.1
    · rw [← toReal_lt_toReal]; have := hz.2; simp at this ⊢; linarith

/-- The Sorgenfrey line is not linearly orderable: no linear order induces its topology. -/
theorem sorgenfreyLine_not_linearlyOrderable :
    ¬∃ o : LinearOrder SorgenfreyLine, @OrderTopology SorgenfreyLine _ o.toPreorder := by
  rintro ⟨o, ho⟩
  let _ := o
  exact false_of_sorgenfreyLike sorgenfreyLike_sorgenfreyLine

end TopologyByExample.SatV1
