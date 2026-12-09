/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# TBE-OP-4128: No LOTS extension of the Sorgenfrey line has a continuous separating family

This file formalizes a negative resolution of Bennett--Lutzer Question 5.21 (*Recent Progress in
General Topology II*, Ch. 3, p. 102): the Sorgenfrey line does not admit a dense embedding into a
linearly ordered topological space (LOTS) having a continuous separating family.

The negative answer was originally established by W.-X. Shi and Y.-Z. Gao (*Topology Appl.* 142
(2004), 89--94), and simplified by J.-S. Chen and W.-X. Shi (*Bull. Austral. Math. Soc.* 80
(2009), 472--475), who showed that every separable space with a continuous separating family has a
countable point-separating family of continuous real-valued functions.

## Proof outline

Suppose `(Y, ≤)` is a LOTS admitting a dense embedding `e : SorgenfreyLine → Y` and a continuous
separating family `f : Y → Y → Y → ℝ`.

1. **Separability of `Y`:** The image `d q = e q` (`q : ℚ`) of the rationals in the Sorgenfrey line
   is a countable dense subset `D = range d` of `Y`.
2. **Countable separating family:** By uniform continuity of `(x, y) ↦ f x y` off the diagonal, the
   countable family `{f (d q₁) (d q₂) | q₁, q₂ : ℚ}` of continuous functions `Y → ℝ` already
   separates all distinct points of `Y`.
3. **At most countably many jumps:** Let `J = {(a, b) ∈ Y × Y | a < b ∧ Ioo a b = ∅}` be the set of
   order jumps of `Y`. Jumps with an endpoint in `D` are countable because each endpoint uniquely
   determines its partner. For a jump `(a, b)` with `a, b ∉ D`, neither `{a}` nor `{b}` is open, so
   a separating function `g idx` and a rational `r` strictly between `g idx a` and `g idx b` yield
   points `d q₁ < a` and `b < d q₂` whose intervals `[d q₁, a]` and `[b, d q₂]` lie in the disjoint
   open sets `{y | g idx y < r}` and `{y | r < g idx y}` (or reversed). The tuple
   `(idx, decide (g idx a < g idx b), r, q₁, q₂)` uniquely determines `(a, b)`, so `J` is countable.
4. **Second countability and contradiction:** Adding the endpoints of all jumps to `D` gives a
   countable set `E ⊆ Y` such that `univ`, the rays `Ioi u`, `Iio v`, and the open intervals
   `Ioo u v` with `u, v ∈ E` form a countable topological basis for `Y`. Since second countability
   is hereditary along embeddings, `SorgenfreyLine` would be second countable, contradicting
   `SorgenfreyLine.not_secondCountableTopology`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4128

open Set Filter Function Topology TopologicalSpace
open TopologyByExample TopologyByExample.OpenProblems.RecentProgress2

section Helpers

variable {Y : Type*} [TopologicalSpace Y]

/-- A dense range into a space with a continuous separating family yields a countable
point-separating family of continuous real-valued functions indexed by `ℚ × ℚ`. -/
private theorem exists_countable_separating_of_denseRange
    {d : ℚ → Y} (hd : DenseRange d) (hcsf : HasContinuousSeparatingFamily Y) :
    ∃ g : ℚ × ℚ → Y → ℝ, (∀ p, Continuous (g p)) ∧
      ∀ x y : Y, x ≠ y → ∃ p : ℚ × ℚ, g p x ≠ g p y := by
  obtain ⟨f, hf_cont, hf_sep, hf_unif⟩ := hcsf
  refine ⟨fun p => f (d p.1) (d p.2), fun p => (hf_cont (d p.1) (d p.2)).1, fun x y hxy => ?_⟩
  have hne : f x y x ≠ f x y y := hf_sep x y hxy
  have hdist : 0 < |f x y x - f x y y| := abs_pos.mpr (sub_ne_zero.mpr hne)
  have hδ : 0 < |f x y x - f x y y| / 3 := by linarith
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hclose⟩ := hf_unif x y hxy _ hδ
  obtain ⟨q₁, hq₁⟩ := hd.exists_mem_open hUo ⟨x, hxU⟩
  obtain ⟨q₂, hq₂⟩ := hd.exists_mem_open hVo ⟨y, hyV⟩
  refine ⟨(q₁, q₂), fun heq => ?_⟩
  dsimp only at heq
  have hx := hclose (d q₁) hq₁ (d q₂) hq₂ x
  have hy := hclose (d q₁) hq₁ (d q₂) hq₂ y
  have htri : |f x y x - f x y y| ≤
      |f x y x - f (d q₁) (d q₂) x| + |f (d q₁) (d q₂) y - f x y y| := by
    calc
      |f x y x - f x y y|
          = |(f x y x - f (d q₁) (d q₂) x) + (f (d q₁) (d q₂) y - f x y y)| := by
            rw [heq]; ring_nf
      _ ≤ |f x y x - f (d q₁) (d q₂) x| + |f (d q₁) (d q₂) y - f x y y| := abs_add_le _ _
  rw [abs_sub_comm (f x y x) (f (d q₁) (d q₂) x)] at htri
  linarith

variable [LinearOrder Y] [OrderTopology Y]

/-- At the lower endpoint `a` of an order jump `(a, b)` outside a dense set `range d`, every open
neighbourhood of `a` contains a closed interval `[d q, a]` with `d q < a`. -/
private theorem exists_rat_Icc_subset_left
    {d : ℚ → Y} (hd : DenseRange d) {a b : Y} (hab : a < b) (hjump : Ioo a b = ∅)
    (haD : a ∉ range d) {U : Set Y} (hUo : IsOpen U) (haU : a ∈ U) :
    ∃ q : ℚ, d q < a ∧ Icc (d q) a ⊆ U := by
  have hnot_open : ¬ IsOpen ({a} : Set Y) := by
    intro ho
    obtain ⟨q, hq⟩ := hd.exists_mem_open ho ⟨a, rfl⟩
    exact haD ⟨q, hq⟩
  have hbelow : ∃ c : Y, c < a := by
    by_contra hno
    push Not at hno
    have hIio : Iio b = {a} := by
      ext x
      simp only [mem_Iio, mem_singleton_iff]
      constructor
      · intro hxb
        rcases lt_or_eq_of_le (hno x) with hax | hax
        · have hxab : x ∈ Ioo a b := ⟨hax, hxb⟩
          rw [hjump] at hxab
          exact hxab.elim
        · exact hax.symm
      · rintro rfl; exact hab
    exact hnot_open (hIio ▸ isOpen_Iio)
  obtain ⟨c, e, ⟨hca, hae⟩, hceU⟩ :=
    (mem_nhds_iff_exists_Ioo_subset' hbelow ⟨b, hab⟩).mp (hUo.mem_nhds haU)
  have hne : (Ioo c a).Nonempty := by
    rw [← ne_empty_iff_nonempty]
    intro hemp
    have hIoo : Ioo c b = {a} := by
      ext x
      simp only [mem_Ioo, mem_singleton_iff]
      constructor
      · rintro ⟨hcx, hxb⟩
        rcases lt_trichotomy x a with hxa | rfl | hax
        · have hxca : x ∈ Ioo c a := ⟨hcx, hxa⟩
          rw [hemp] at hxca
          exact hxca.elim
        · rfl
        · have hxab : x ∈ Ioo a b := ⟨hax, hxb⟩
          rw [hjump] at hxab
          exact hxab.elim
      · rintro rfl; exact ⟨hca, hab⟩
    exact hnot_open (hIoo ▸ isOpen_Ioo)
  obtain ⟨q, hqc, hqa⟩ := hd.exists_mem_open isOpen_Ioo hne
  refine ⟨q, hqa, fun x hx => hceU ⟨lt_of_lt_of_le hqc hx.1, lt_of_le_of_lt hx.2 hae⟩⟩

/-- At the upper endpoint `b` of an order jump `(a, b)` outside a dense set `range d`, every open
neighbourhood of `b` contains a closed interval `[b, d q]` with `b < d q`. -/
private theorem exists_rat_Icc_subset_right
    {d : ℚ → Y} (hd : DenseRange d) {a b : Y} (hab : a < b) (hjump : Ioo a b = ∅)
    (hbD : b ∉ range d) {V : Set Y} (hVo : IsOpen V) (hbV : b ∈ V) :
    ∃ q : ℚ, b < d q ∧ Icc b (d q) ⊆ V := by
  have hnot_open : ¬ IsOpen ({b} : Set Y) := by
    intro ho
    obtain ⟨q, hq⟩ := hd.exists_mem_open ho ⟨b, rfl⟩
    exact hbD ⟨q, hq⟩
  have habove : ∃ e : Y, b < e := by
    by_contra hno
    push Not at hno
    have hIoi : Ioi a = {b} := by
      ext x
      simp only [mem_Ioi, mem_singleton_iff]
      constructor
      · intro hax
        rcases lt_or_eq_of_le (hno x) with hxb | hxb
        · have hxab : x ∈ Ioo a b := ⟨hax, hxb⟩
          rw [hjump] at hxab
          exact hxab.elim
        · exact hxb
      · rintro rfl; exact hab
    exact hnot_open (hIoi ▸ isOpen_Ioi)
  obtain ⟨c, e, ⟨hcb, hbe⟩, hceV⟩ :=
    (mem_nhds_iff_exists_Ioo_subset' ⟨a, hab⟩ habove).mp (hVo.mem_nhds hbV)
  have hne : (Ioo b e).Nonempty := by
    rw [← ne_empty_iff_nonempty]
    intro hemp
    have hIoo : Ioo a e = {b} := by
      ext x
      simp only [mem_Ioo, mem_singleton_iff]
      constructor
      · rintro ⟨hax, hxe⟩
        rcases lt_trichotomy x b with hxb | rfl | hbx
        · have hxab : x ∈ Ioo a b := ⟨hax, hxb⟩
          rw [hjump] at hxab
          exact hxab.elim
        · rfl
        · have hxbe : x ∈ Ioo b e := ⟨hbx, hxe⟩
          rw [hemp] at hxbe
          exact hxbe.elim
      · rintro rfl; exact ⟨hab, hbe⟩
    exact hnot_open (hIoo ▸ isOpen_Ioo)
  obtain ⟨q, hbq, hqe⟩ := hd.exists_mem_open isOpen_Ioo hne
  refine ⟨q, hbq, fun x hx => hceV ⟨lt_of_lt_of_le hcb hx.1, lt_of_le_of_lt hx.2 hqe⟩⟩

/-- In a separable LOTS with a countable point-separating family of continuous real-valued
functions, the set of order jumps is countable. -/
private theorem countable_jumps_of_countable_separating
    {d : ℚ → Y} (hd : DenseRange d)
    {g : ℚ × ℚ → Y → ℝ} (hg_cont : ∀ p, Continuous (g p))
    (hg_sep : ∀ x y : Y, x ≠ y → ∃ p : ℚ × ℚ, g p x ≠ g p y) :
    {p : Y × Y | p.1 < p.2 ∧ Ioo p.1 p.2 = ∅}.Countable := by
  set J : Set (Y × Y) := {p | p.1 < p.2 ∧ Ioo p.1 p.2 = ∅}
  set D : Set Y := range d
  have hD : D.Countable := countable_range d
  have huniq_snd : ∀ {a b₁ b₂ : Y}, (a, b₁) ∈ J → (a, b₂) ∈ J → b₁ = b₂ := by
    rintro a b₁ b₂ ⟨h1, he1⟩ ⟨h2, he2⟩
    rcases lt_trichotomy b₁ b₂ with h | rfl | h
    · have hm : b₁ ∈ Ioo a b₂ := ⟨h1, h⟩
      rw [he2] at hm
      exact hm.elim
    · rfl
    · have hm : b₂ ∈ Ioo a b₁ := ⟨h2, h⟩
      rw [he1] at hm
      exact hm.elim
  have huniq_fst : ∀ {a₁ a₂ b : Y}, (a₁, b) ∈ J → (a₂, b) ∈ J → a₁ = a₂ := by
    rintro a₁ a₂ b ⟨h1, he1⟩ ⟨h2, he2⟩
    rcases lt_trichotomy a₁ a₂ with h | rfl | h
    · have hm : a₂ ∈ Ioo a₁ b := ⟨h, h2⟩
      rw [he1] at hm
      exact hm.elim
    · rfl
    · have hm : a₁ ∈ Ioo a₂ b := ⟨h, h1⟩
      rw [he2] at hm
      exact hm.elim
  set J₁ : Set (Y × Y) := {p ∈ J | p.1 ∈ D}
  set J₂ : Set (Y × Y) := {p ∈ J | p.2 ∈ D}
  set J₃ : Set (Y × Y) := {p ∈ J | p.1 ∉ D ∧ p.2 ∉ D}
  have hJ₁ : J₁.Countable := by
    refine MapsTo.countable_of_injOn (f := Prod.fst) (fun _ hp => hp.2) ?_ hD
    rintro ⟨a, b⟩ hp ⟨a', b'⟩ hq (h : a = a')
    subst h
    exact Prod.ext rfl (huniq_snd hp.1 hq.1)
  have hJ₂ : J₂.Countable := by
    refine MapsTo.countable_of_injOn (f := Prod.snd) (fun _ hp => hp.2) ?_ hD
    rintro ⟨a, b⟩ hp ⟨a', b'⟩ hq (h : b = b')
    subst h
    exact Prod.ext (huniq_fst hp.1 hq.1) rfl
  have hJ₃ : J₃.Countable := by
    let U : (ℚ × ℚ) × Bool × ℚ → Set Y := fun c =>
      if c.2.1 then {y | g c.1 y < (c.2.2 : ℝ)} else {y | (c.2.2 : ℝ) < g c.1 y}
    let V : (ℚ × ℚ) × Bool × ℚ → Set Y := fun c =>
      if c.2.1 then {y | (c.2.2 : ℝ) < g c.1 y} else {y | g c.1 y < (c.2.2 : ℝ)}
    have hUV_disj : ∀ c, Disjoint (U c) (V c) := by
      rintro ⟨idx, s, r⟩
      rw [Set.disjoint_left]
      intro y hyU hyV
      cases s <;> simp only [U, V, Bool.false_eq_true, ↓reduceIte, mem_ofPred_eq] at hyU hyV <;>
        exact lt_asymm hyU hyV
    have hcode : ∀ p : J₃, ∃ c : ((ℚ × ℚ) × Bool × ℚ) × ℚ × ℚ,
        d c.2.1 < p.val.1 ∧ Icc (d c.2.1) p.val.1 ⊆ U c.1 ∧
        p.val.2 < d c.2.2 ∧ Icc p.val.2 (d c.2.2) ⊆ V c.1 := by
      rintro ⟨⟨a, b⟩, ⟨⟨hab, hjump⟩, haD, hbD⟩⟩
      obtain ⟨idx, hne⟩ := hg_sep a b hab.ne
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · obtain ⟨r, har, hrb⟩ := exists_rat_btwn hlt
        have hUo : IsOpen (U (idx, true, r)) := isOpen_lt (hg_cont idx) continuous_const
        have hVo : IsOpen (V (idx, true, r)) := isOpen_lt continuous_const (hg_cont idx)
        obtain ⟨q₁, hq₁a, hq₁U⟩ :=
          exists_rat_Icc_subset_left hd hab hjump haD hUo (by simpa [U] using har)
        obtain ⟨q₂, hbq₂, hq₂V⟩ :=
          exists_rat_Icc_subset_right hd hab hjump hbD hVo (by simpa [V] using hrb)
        exact ⟨((idx, true, r), (q₁, q₂)), hq₁a, hq₁U, hbq₂, hq₂V⟩
      · obtain ⟨r, hbr, hra⟩ := exists_rat_btwn hgt
        have hUo : IsOpen (U (idx, false, r)) := isOpen_lt continuous_const (hg_cont idx)
        have hVo : IsOpen (V (idx, false, r)) := isOpen_lt (hg_cont idx) continuous_const
        obtain ⟨q₁, hq₁a, hq₁U⟩ :=
          exists_rat_Icc_subset_left hd hab hjump haD hUo (by simpa [U] using hra)
        obtain ⟨q₂, hbq₂, hq₂V⟩ :=
          exists_rat_Icc_subset_right hd hab hjump hbD hVo (by simpa [V] using hbr)
        exact ⟨((idx, false, r), (q₁, q₂)), hq₁a, hq₁U, hbq₂, hq₂V⟩
    choose φ hφ using hcode
    have hφ_inj : Injective φ := by
      intro p₁ p₂ heq
      have h1 := hφ p₁
      have h2 := hφ p₂
      rw [heq] at h1
      have hnot_lt : ∀ {a b a' b' : Y}, (a, b) ∈ J → (a', b') ∈ J →
          d (φ p₂).2.1 < a → Icc (d (φ p₂).2.1) a ⊆ U (φ p₂).1 →
          d (φ p₂).2.1 < a' → b' < d (φ p₂).2.2 → Icc b' (d (φ p₂).2.2) ⊆ V (φ p₂).1 →
          ¬ a' < a := by
        intro a b a' b' _ ⟨ha'b', hjump'⟩ _ hU hq₁a' hb'q₂ hV ha'a
        have hb'a : b' ≤ a := by
          by_contra h
          push Not at h
          have hma : a ∈ Ioo a' b' := ⟨ha'a, h⟩
          rw [hjump'] at hma
          exact hma.elim
        have hb'U : b' ∈ U (φ p₂).1 := hU ⟨(hq₁a'.trans ha'b').le, hb'a⟩
        have hb'V : b' ∈ V (φ p₂).1 := hV ⟨le_rfl, hb'q₂.le⟩
        exact Set.disjoint_left.mp (hUV_disj (φ p₂).1) hb'U hb'V
      have hle₁ : p₁.val.1 ≤ p₂.val.1 :=
        not_lt.mp (hnot_lt p₁.property.1 p₂.property.1 h1.1 h1.2.1 h2.1 h2.2.2.1 h2.2.2.2)
      have hle₂ : p₂.val.1 ≤ p₁.val.1 :=
        not_lt.mp (hnot_lt p₂.property.1 p₁.property.1 h2.1 h2.2.1 h1.1 h1.2.2.1 h1.2.2.2)
      have hfst : p₁.val.1 = p₂.val.1 := le_antisymm hle₁ hle₂
      apply Subtype.ext
      refine Prod.ext hfst ?_
      have hp₁J : (p₁.val.1, p₁.val.2) ∈ J := p₁.property.1
      have hp₂J : (p₁.val.1, p₂.val.2) ∈ J := hfst ▸ p₂.property.1
      exact huniq_snd hp₁J hp₂J
    exact hφ_inj.countable
  refine ((hJ₁.union hJ₂).union hJ₃).mono ?_
  intro p hp
  by_cases h1 : p.1 ∈ D
  · exact Or.inl (Or.inl ⟨hp, h1⟩)
  · by_cases h2 : p.2 ∈ D
    · exact Or.inl (Or.inr ⟨hp, h2⟩)
    · exact Or.inr ⟨hp, h1, h2⟩

/-- A separable LOTS with at most countably many order jumps is second countable. -/
private theorem secondCountableTopology_of_denseRange_countable_jumps
    {d : ℚ → Y} (hd : DenseRange d)
    (hJ : {p : Y × Y | p.1 < p.2 ∧ Ioo p.1 p.2 = ∅}.Countable) :
    SecondCountableTopology Y := by
  set J : Set (Y × Y) := {p | p.1 < p.2 ∧ Ioo p.1 p.2 = ∅}
  set E : Set Y := range d ∪ (Prod.fst '' J) ∪ (Prod.snd '' J)
  have hE : E.Countable :=
    ((countable_range d).union (hJ.image Prod.fst)).union (hJ.image Prod.snd)
  have happrox_left : ∀ {a x : Y}, a < x → ∃ u ∈ E, a ≤ u ∧ u < x := by
    intro a x hax
    rcases (Ioo a x).eq_empty_or_nonempty with hemp | hne
    · exact ⟨a, Or.inl (Or.inr ⟨(a, x), ⟨hax, hemp⟩, rfl⟩), le_rfl, hax⟩
    · obtain ⟨q, haq, hqx⟩ := hd.exists_mem_open isOpen_Ioo hne
      exact ⟨d q, Or.inl (Or.inl ⟨q, rfl⟩), haq.le, hqx⟩
  have happrox_right : ∀ {x b : Y}, x < b → ∃ v ∈ E, x < v ∧ v ≤ b := by
    intro x b hxb
    rcases (Ioo x b).eq_empty_or_nonempty with hemp | hne
    · exact ⟨b, Or.inr ⟨(x, b), ⟨hxb, hemp⟩, rfl⟩, hxb, le_rfl⟩
    · obtain ⟨q, hxq, hqb⟩ := hd.exists_mem_open isOpen_Ioo hne
      exact ⟨d q, Or.inl (Or.inl ⟨q, rfl⟩), hxq, hqb.le⟩
  set B : Set (Set Y) :=
    {univ} ∪ (Ioi '' E) ∪ (Iio '' E) ∪ ((fun p : Y × Y => Ioo p.1 p.2) '' (E ×ˢ E))
  have hB_count : B.Countable :=
    (((countable_singleton univ).union (hE.image Ioi)).union (hE.image Iio)).union
      ((hE.prod hE).image _)
  have hB_open : ∀ s ∈ B, IsOpen s := by
    rintro s (((rfl | ⟨u, -, rfl⟩) | ⟨v, -, rfl⟩) | ⟨⟨u, v⟩, -, rfl⟩)
    · exact isOpen_univ
    · exact isOpen_Ioi
    · exact isOpen_Iio
    · exact isOpen_Ioo
  have hB_basis : IsTopologicalBasis B := by
    refine isTopologicalBasis_of_isOpen_of_nhds hB_open fun x W hxW hWo => ?_
    have hmem : W ∈ 𝓝 x := hWo.mem_nhds hxW
    rw [nhds_eq_order] at hmem
    obtain ⟨s₁, hs₁, s₂, hs₂, rfl⟩ := mem_inf_iff.mp hmem
    have hleft : (∃ u ∈ E, u < x ∧ Ioi u ⊆ s₁) ∨ s₁ = univ := by
      rcases isEmpty_or_nonempty (Iio x) with hempty | hne
      · right
        rw [iInf_subtype', iInf_of_empty, Filter.mem_top] at hs₁
        exact hs₁
      · left
        rw [iInf_subtype', mem_iInf_of_directed] at hs₁
        · obtain ⟨⟨a, hax⟩, ha⟩ := hs₁
          obtain ⟨u, huE, hau, hux⟩ := happrox_left hax
          exact ⟨u, huE, hux, (Ioi_subset_Ioi hau).trans ha⟩
        · intro ⟨a₁, ha₁⟩ ⟨a₂, ha₂⟩
          exact ⟨⟨max a₁ a₂, max_lt ha₁ ha₂⟩,
            principal_mono.2 (Ioi_subset_Ioi (le_max_left _ _)),
            principal_mono.2 (Ioi_subset_Ioi (le_max_right _ _))⟩
    have hright : (∃ v ∈ E, x < v ∧ Iio v ⊆ s₂) ∨ s₂ = univ := by
      rcases isEmpty_or_nonempty (Ioi x) with hempty | hne
      · right
        rw [iInf_subtype', iInf_of_empty, Filter.mem_top] at hs₂
        exact hs₂
      · left
        rw [iInf_subtype', mem_iInf_of_directed] at hs₂
        · obtain ⟨⟨b, hxb⟩, hb⟩ := hs₂
          obtain ⟨v, hvE, hxv, hvb⟩ := happrox_right hxb
          exact ⟨v, hvE, hxv, (Iio_subset_Iio hvb).trans hb⟩
        · intro ⟨b₁, hb₁⟩ ⟨b₂, hb₂⟩
          exact ⟨⟨min b₁ b₂, lt_min hb₁ hb₂⟩,
            principal_mono.2 (Iio_subset_Iio (min_le_left _ _)),
            principal_mono.2 (Iio_subset_Iio (min_le_right _ _))⟩
    rcases hleft with ⟨u, huE, hux, hu₁⟩ | rfl
    · rcases hright with ⟨v, hvE, hxv, hv₂⟩ | rfl
      · refine ⟨Ioo u v, Or.inr ⟨(u, v), ⟨huE, hvE⟩, rfl⟩, ⟨hux, hxv⟩, ?_⟩
        exact fun y hy => ⟨hu₁ hy.1, hv₂ hy.2⟩
      · refine ⟨Ioi u, Or.inl (Or.inl (Or.inr ⟨u, huE, rfl⟩)), hux, ?_⟩
        exact fun y hy => ⟨hu₁ hy, trivial⟩
    · rcases hright with ⟨v, hvE, hxv, hv₂⟩ | rfl
      · refine ⟨Iio v, Or.inl (Or.inr ⟨v, hvE, rfl⟩), hxv, ?_⟩
        exact fun y hy => ⟨trivial, hv₂ hy⟩
      · exact ⟨univ, Or.inl (Or.inl (Or.inl rfl)), trivial, fun _ _ => ⟨trivial, trivial⟩⟩
  exact ⟨⟨B, hB_count, hB_basis.eq_generateFrom⟩⟩

end Helpers

/-- **TBE-OP-4128** (Bennett--Lutzer Question 5.21): the Sorgenfrey line does not admit a LOTS
extension having a continuous separating family. -/
public theorem disproved : ¬ BennettLutzerSorgenfreyLotsExtensionContinuousSeparatingFamily := by
  rintro ⟨Y, tY, ⟨⟨lo, hOrd⟩, e, he, hdense⟩, hcsf⟩
  let : TopologicalSpace Y := tY
  let : LinearOrder Y := lo
  have : OrderTopology Y := hOrd
  have hd : DenseRange (fun q : ℚ => e (q : SorgenfreyLine)) := by
    refine dense_iff_inter_open.mpr fun U hUo hUne => ?_
    obtain ⟨y, hyU, x, rfl⟩ := hdense.inter_open_nonempty U hUo hUne
    obtain ⟨q, hq⟩ := SorgenfreyLine.denseRange_ratCast.exists_mem_open
      (hUo.preimage he.continuous) ⟨x, hyU⟩
    exact ⟨e (q : SorgenfreyLine), hq, ⟨q, rfl⟩⟩
  obtain ⟨g, hg_cont, hg_sep⟩ := exists_countable_separating_of_denseRange hd hcsf
  have hJ := countable_jumps_of_countable_separating hd hg_cont hg_sep
  have : SecondCountableTopology Y :=
    secondCountableTopology_of_denseRange_countable_jumps hd hJ
  have : SecondCountableTopology SorgenfreyLine := he.isInducing.secondCountableTopology
  exact SorgenfreyLine.not_secondCountableTopology inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp4128
