/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.DowkerAlephTwo.Ordinals
public import Mathlib.Data.Finset.Max
public import Mathlib.Order.Interval.Finset.Nat

/-!
# A rectangular coloring for the function space example

The argument uses the walks of A. Rinot, *Complicated colorings*, Math. Res. Lett.
21 (2014), 1367–1388, §3 (read in the author's preprint). Since only ω₁ colors
are needed, we select a maximizing pair of labels directly. Its second label
belongs to a prescribed stationary set. This avoids the full sequence decomposition
principle used for the stronger coloring in that paper.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Order Cardinal TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.OpenProblems.TierA.Op0831

section Stationary

variable {α β : Type} [LinearOrder α] [WellFoundedLT α]

/-- Restrict a stationary set by fewer than `cof α` choices of data. -/
theorem stationary_fiber {S : Set α} (hc : ℵ₀ < cof α) (hS : IsStationary S)
    (f : α → β) (hb : #β < cof α) :
    ∃ b : β, IsStationary {a | a ∈ S ∧ f a = b} := by
  apply (isStationary_iUnion_iff hc.ne' (lift_lt.mpr hb)).mp
  exact hS.mono fun a ha ↦ mem_iUnion.mpr ⟨f a, ha, rfl⟩

omit [WellFoundedLT α] in
/-- Small families of points are bounded. -/
theorem exists_bound_of_lt_cof {s : Set α} (h : #s < cof α) : ∃ a, ∀ x ∈ s, x < a := by
  by_contra! hf
  exact (h.trans_le (cof_le (show IsCofinal s from hf))).false

omit [WellFoundedLT α] in
/-- Pick a point of a stationary set strictly above an arbitrary bound. -/
theorem stationary_above [NoMaxOrder α] {s : Set α} (hs : IsStationary s) (a : α) :
    ∃ x ∈ s, a < x := by
  obtain ⟨b, hb⟩ := exists_gt a
  obtain ⟨x, hx, hbx⟩ := hs.isCofinal b
  exact ⟨x, hx, hb.trans_le hbx⟩

/-- Ulam's matrix gives stationary fibers on either successor cardinal. -/
private theorem levels [NoMaxOrder α] [Nonempty α] {S : Set α}
    (hc : ℵ₀ < cof α) (hS : IsStationary S)
    (e : ∀ a : α, Iio a ↪ β) (hb : #β < cof α) (hl : ℵ₁ ≤ cof α) :
    ∃ p : α → Omega1, ∀ i, IsStationary {a | a ∈ S ∧ p a = i} := by
  classical
  let A (a : α) (b : β) : Set α :=
    {x | x ∈ S ∧ ∃ h : a < x, e x ⟨a, h⟩ = b}
  have hA (a : α) : ∃ b : β, IsStationary (A a b) := by
    apply (isStationary_iUnion_iff hc.ne' (lift_lt.mpr hb)).mp
    intro C hC
    obtain ⟨x, hx, hxC, hax⟩ := hS (hC.inter_Ioi a)
    exact ⟨x, mem_iUnion.mpr ⟨e x ⟨a, hax⟩, hx, hax, rfl⟩, hxC⟩
  choose r hr using hA
  obtain ⟨b, hb'⟩ := stationary_fiber hc IsStationary.univ r hb
  obtain ⟨g⟩ := (le_def _ _).mp
    (mk_omega1.le.trans (hl.trans (cof_le hb'.isCofinal)))
  let B (i : Omega1) := A (g i).val b
  have hs (i : Omega1) : IsStationary (B i) := by
    have hi : r (g i).val = b := (g i).property.2
    simpa only [B, hi] using hr (g i).val
  let p (x : α) : Omega1 := if h : ∃ i, x ∈ B i then h.choose
    else Classical.choice (Cardinal.nonempty_ord_toType (aleph_pos 1).ne')
  refine ⟨p, fun i ↦ (hs i).mono ?_⟩
  intro x hx
  refine ⟨hx.1, ?_⟩
  have h : ∃ i, x ∈ B i := ⟨i, hx⟩
  rw [show p x = h.choose by simp only [p, h, ↓reduceDIte]]
  obtain ⟨_, h₁, he₁⟩ := h.choose_spec
  obtain ⟨_, h₂, he₂⟩ := hx
  exact g.injective (Subtype.ext (congrArg (fun z : Iio x ↦ z.val)
    ((e x).injective (he₁.trans he₂.symm))))

variable [IsRegularCardinalOrder α]

private theorem thin_finset {S : Set α} (hc : ℵ₀ < cof α) (hS : IsStationary S)
    (f : α → Finset α) (hlt : ∀ a ∈ S, ∀ x ∈ f a, x < a)
    (n : ℕ) (hn : ∀ a ∈ S, (f a).card = n) :
    ∃ r : Finset α, IsStationary {a | a ∈ S ∧ f a = r} := by
  induction n generalizing S f with
  | zero =>
    exact ⟨∅, hS.mono fun a ha ↦ ⟨ha, Finset.card_eq_zero.mp (hn a ha)⟩⟩
  | succ n ih =>
    let g (a : α) := if h : (f a).Nonempty then h.choose else a
    have hg (a : α) (ha : a ∈ S) : g a ∈ f a := by
      have h := Finset.card_pos.mp ((Nat.succ_pos n).trans_eq (hn a ha).symm)
      simpa only [g, h, ↓reduceDIte] using h.choose_spec
    obtain ⟨b, hb⟩ := exists_isStationary_preimage_singleton (f := g) hc.ne' hS
      (fun a ha ↦ hlt a ha _ (hg a ha))
    have hm (a : α) (ha : a ∈ S ∩ g ⁻¹' {b}) : b ∈ f a :=
      (show g a = b from ha.2) ▸ hg a ha.1
    obtain ⟨r, hr⟩ := ih hb (fun a ↦ (f a).erase b)
      (fun a ha x hx ↦ hlt a ha.1 x (Finset.mem_erase.mp hx).2)
      (fun a ha ↦ by rw [Finset.card_erase_of_mem (hm a ha), hn a ha.1, Nat.add_sub_cancel])
    refine ⟨insert b r, hr.mono fun a ha ↦ ⟨ha.1.1, ?_⟩⟩
    rw [← ha.2, Finset.insert_erase (hm a ha.1)]

/-- A finite set of ordinals indexed by `a` has a fixed part below `a` on a stationary set. -/
theorem stationary_root {S : Set α} (hc : ℵ₀ < cof α) (hS : IsStationary S) (f : α → Finset α) :
    ∃ r : Finset α, IsStationary {a | a ∈ S ∧ (f a).filter (· < a) = r} := by
  let g (a : α) := (f a).filter (· < a)
  obtain ⟨n, hn⟩ := stationary_fiber hc hS (fun a ↦ (g a).card) (mk_nat.trans_lt hc)
  obtain ⟨r, hr⟩ := thin_finset hc hn g (fun _ _ _ hx ↦ (Finset.mem_filter.mp hx).2)
    n (fun _ ha ↦ ha.2)
  exact ⟨r, hr.mono fun _ ha ↦ ⟨ha.1.1, ha.2⟩⟩

end Stationary

/-- Cofinality of the label set. -/
theorem cof_omega1 : cof Omega1 = ℵ₁ :=
  (Ordinal.cof_toType _).trans isRegular_aleph_one.cof_ord

/-- The label set has uncountable cofinality. -/
theorem aleph0_lt_cof_omega1 : ℵ₀ < cof Omega1 := aleph0_lt_aleph_one.trans_eq cof_omega1.symm

/-- The labels form a nonempty type. -/
scoped instance : Nonempty Omega1 := Cardinal.nonempty_ord_toType (aleph_pos 1).ne'

/-- The ordering of labels has regular cardinal order type. -/
scoped instance : IsRegularCardinalOrder Omega1 where
  type_lt_le_ord_cof := by rw [cof_omega1, Ordinal.type_toType]

/-- There is no last label. -/
scoped instance : NoMaxOrder Omega1 where
  exists_gt a := by
    by_contra! h
    have hc := cof_eq_one_iff.mpr (show ∃ x : Omega1, IsTop x from ⟨a, h⟩)
    exact (aleph0_lt_cof_omega1.trans_le (hc.le.trans one_le_aleph0)).false

private def num (y : Omega1) : Iio y ↪ ℕ :=
  ((le_def _ _).mp ((le_aleph0_iff_set_countable.mpr (countable_Iio_omega1 y)).trans_eq
    mk_nat.symm)).some

private theorem has_num {x y : Omega1} (h : x < y) :
    ∃ n : ℕ, ∃ z : Iio y, x ≤ z.val ∧ num y z = n :=
  ⟨_, ⟨x, h⟩, le_rfl, rfl⟩

/-- Least code in the interval from the first label up to the second. -/
private def score (x y : Omega1) : ℕ := by
  classical
  exact if h : x < y then Nat.find (has_num h) else 0

private theorem score_spec {x y : Omega1} (h : x < y) :
    ∃ z : Iio y, x ≤ z.val ∧ num y z = score x y := by
  classical
  simp only [score, h, ↓reduceDIte]
  exact Nat.find_spec (has_num h)

private theorem score_mono {x y z : Omega1} (h : x ≤ y) (h' : y < z) :
    score x z ≤ score y z := by
  classical
  obtain ⟨a, hya, ha⟩ := score_spec h'
  have hx := h.trans_lt h'
  rw [show score x z = Nat.find (has_num hx) by simp only [score, hx, ↓reduceDIte]]
  exact Nat.find_min' _ ⟨a, h.trans hya, ha⟩

private def low (y : Omega1) (n : ℕ) : Finset Omega1 :=
  (((Set.finite_Iic n).preimage (num y).injective.injOn).image Subtype.val).toFinset

private theorem low_mem {y : Omega1} {n : ℕ} (z : Iio y) (h : num y z ≤ n) :
    z.val ∈ low y n := by
  rw [low, Set.Finite.mem_toFinset]
  exact ⟨z, h, rfl⟩

private def height (s : Finset Omega1) : ℕ := (s ×ˢ s).sup fun p ↦ score p.1 p.2

private theorem le_height {x y : Omega1} {s : Finset Omega1} (hx : x ∈ s) (hy : y ∈ s) :
    score x y ≤ height s :=
  Finset.le_sup (f := fun p : Omega1 × Omega1 ↦ score p.1 p.2)
    (Finset.mem_product.mpr (show (x, y).1 ∈ s ∧ (x, y).2 ∈ s from ⟨hx, hy⟩))

private theorem exists_peak (s : Finset Omega1) (hs : s.Nonempty) :
    ∃ y ∈ s, ∃ x ∈ s, height s ≤ score x y := by
  obtain ⟨⟨x, y⟩, h, e⟩ := Finset.exists_mem_eq_sup (s ×ˢ s) (hs.product hs)
    (fun p ↦ score p.1 p.2)
  exact ⟨y, (Finset.mem_product.mp h).2, x, (Finset.mem_product.mp h).1, e.le⟩

private def peak (s : Finset Omega1) : Omega1 :=
  if h : s.Nonempty then (exists_peak s h).choose else Classical.choice inferInstance

/-- A prescribed second label can be made the unique maximizing one even after
discarding all but a marked label from each of the two finite sets. -/
private theorem peak_pair (H : Omega1 → Finset Omega1) (hH : ∀ i, i ∈ H i)
    {S : Set Omega1} (hS : IsStationary S) :
    ∃ i j : Omega1, i < j ∧ j ∈ S ∧
      ∀ s : Finset Omega1, i ∈ s → j ∈ s → s ⊆ H i ∪ H j → peak s = j := by
  obtain ⟨m, hm⟩ := stationary_fiber aleph0_lt_cof_omega1 hS
    (fun i ↦ height (H i)) (mk_nat.trans_lt aleph0_lt_cof_omega1)
  obtain ⟨r₀, hr₀⟩ := stationary_root aleph0_lt_cof_omega1 hm H
  let K (i : Omega1) := H i ∪ low i m
  obtain ⟨r, hr⟩ := stationary_root aleph0_lt_cof_omega1 hr₀ K
  obtain ⟨i, hi⟩ := hr.nonempty
  obtain ⟨b, hb⟩ := exists_bound_of_lt_cof
    ((lt_aleph0_iff_set_finite.mpr (K i).finite_toSet).trans aleph0_lt_cof_omega1)
  obtain ⟨j, hj, hbj⟩ := stationary_above hr b
  have hbelow (x) (hx : x ∈ H i) : x < j := (hb x (Finset.mem_union.mpr (.inl hx))).trans hbj
  have hij := hbelow i (hH i)
  have hsmall {x} (hx : x ∈ K j) (hxj : x < j) : x < i := by
    have hrx : x ∈ r := hj.2 ▸ Finset.mem_filter.mpr ⟨hx, hxj⟩
    rw [← hi.2] at hrx
    exact (Finset.mem_filter.mp hrx).2
  have high : m < score i j := by
    by_contra! h
    obtain ⟨z, hiz, hz⟩ := score_spec hij
    exact (hsmall (Finset.mem_union.mpr (.inr (low_mem z (hz.le.trans h)))) z.property).not_ge hiz
  refine ⟨i, j, hij, hj.1.1.1, ?_⟩
  intro s hsi hsj hs
  have hne : s.Nonempty := ⟨i, hsi⟩
  have hp : peak s ∈ s ∧ ∃ x ∈ s, height s ≤ score x (peak s) := by
    simpa only [peak, hne, ↓reduceDIte] using (exists_peak s hne).choose_spec
  obtain ⟨hy, x, hx, hxy⟩ := hp
  let y := peak s
  have hgt : m < score x y := high.trans_le ((le_height hsi hsj).trans hxy)
  have hlt : x < y := by
    by_contra hn
    simp [score, hn] at hgt
  have hnot (l : Omega1) (hl : height (H l) = m) (hxl : x ∈ H l) (hyl : y ∈ H l) :
      False := hgt.not_ge ((le_height hxl hyl).trans_eq hl)
  have hroot {z : Omega1} (hz : z ∈ H j) (hzj : z < j) : z ∈ H i := by
    have hrz : z ∈ r₀ := by
      rw [← hj.1.2]
      exact Finset.mem_filter.mpr ⟨hz, hzj⟩
    rw [← hi.1.2] at hrz
    exact (Finset.mem_filter.mp hrz).1
  rcases Finset.mem_union.mp (hs hy) with hyi | hyj
  · rcases Finset.mem_union.mp (hs hx) with hxi | hxj
    · exact (hnot i hi.1.1.2 hxi hyi).elim
    · exact (hnot i hi.1.1.2 (hroot hxj (hlt.trans (hbelow y hyi))) hyi).elim
  · rcases Finset.mem_union.mp (hs hx) with hxi | hxj
    · rcases lt_trichotomy y j with hylt | he | hygt
      · exact (hnot i hi.1.1.2 hxi (hroot hyj hylt)).elim
      · exact he
      · exact (hgt.not_ge ((score_mono (hbelow x hxi).le hygt).trans
          ((le_height (hH j) hyj).trans_eq hj.1.1.2))).elim
    · exact (hnot j hj.1.1.2 hxj hyj).elim

/-- The number of labels is strictly below the cofinality of the set of columns. -/
theorem aleph_one_lt_cof_omega2 : ℵ₁ < cof Omega2 := (lt_succ _).trans_eq cof_omega2.symm

/-- Intersecting a stationary set of column indices with a club preserves stationarity. -/
theorem stationary_inter_club {S C : Set Omega2} (hs : IsStationary S) (hC : IsClub C) :
    IsStationary (S ∩ C) := by
  intro D hD
  obtain ⟨a, ha, haC, haD⟩ := hs (hC.inter aleph0_lt_cof_omega2.ne' hD)
  exact ⟨a, ⟨ha, haC⟩, haD⟩

/-- Closure under any given choice of a larger bound holds on a club. -/
private theorem closed_under (f : Omega2 → Omega2) : IsClub {a | ∀ b < a, f b < a} :=
  IsClub.diag (f := fun b ↦ Ioi (f b)) aleph0_lt_cof_omega2.ne' (fun _ ↦ isClub_Ioi _)

/-- A finite family of columns admits a common upper bound. -/
private theorem fin_bound (s : Finset Omega2) : ∃ b, ∀ x ∈ s, x < b :=
  exists_bound_of_lt_cof ((lt_aleph0_iff_set_finite.mpr s.finite_toSet).trans aleph0_lt_cof_omega2)

section Walks

variable (p : Omega2 → Omega1)

/-- The set of labels on the walk from `b` down to but excluding `a`. -/
private def tags (a : Omega2) : Omega2 → Finset Omega1 :=
  wellFounded_lt.fix fun b ih ↦
    if h : a < b then insert (p b) (ih (nxt a b) (nxt_lt h)) else ∅

private theorem tags_of_lt {a b : Omega2} (h : a < b) :
    tags p a b = insert (p b) (tags p a (nxt a b)) := by
  rw [tags, WellFounded.fix_eq, dite_eq_left h]

private theorem tags_self (a : Omega2) : tags p a a = ∅ := by
  rw [tags, WellFounded.fix_eq, dite_eq_right (lt_irrefl a)]

private theorem split_tags {δ : Omega2} (hd : δ ∈ E) (b : Omega2) (hb : δ ≤ b) :
    ∃ c < δ, ∀ a, c < a → a < δ → tags p a b = tags p a δ ∪ tags p δ b := by
  induction b using WellFoundedLT.induction with
  | _ b ih =>
    rcases hb.lt_or_eq with h | rfl
    · obtain ⟨u, hu, hs⟩ := nxt_stable hd h
      obtain ⟨v, hv, hv'⟩ := ih (nxt δ b) (nxt_lt h) (le_nxt h)
      refine ⟨max u v, max_lt hu hv, ?_⟩
      intro a ha haδ
      rw [tags_of_lt p (haδ.trans h), tags_of_lt p h,
        hs a (max_lt_iff.mp ha).1 haδ.le, hv' a (max_lt_iff.mp ha).2 haδ,
        Finset.union_insert]
    · obtain ⟨u, hu⟩ := exists_lt_of_mem_E hd
      exact ⟨u, hu, fun a _ _ ↦ by rw [tags_self, Finset.union_empty]⟩

private theorem split_family {δ : Omega2} (hd : δ ∈ E) (s : Finset Omega2)
    (hs : ∀ b ∈ s, δ < b) :
    ∃ c < δ, ∀ b ∈ s, ∀ a, c < a → a < δ → tags p a b = tags p a δ ∪ tags p δ b := by
  choose u hu hu' using fun b : s ↦ split_tags p hd b (hs b b.property).le
  obtain ⟨c, hc', h⟩ := exists_bound_of_mem_E hd (countable_range u)
    (by rintro _ ⟨b, rfl⟩; exact hu b)
  exact ⟨c, hc', fun b hb a ha haδ ↦ hu' ⟨b, hb⟩ a
    ((h _ (mem_range_self (⟨b, hb⟩ : s))).trans ha) haδ⟩

/-- Above the central point, the walks from a common block can all be made to
visit the same prescribed label. -/
private theorem right_blocks (hp : ∀ i, IsStationary {a | a ∈ E ∧ p a = i})
    (X : Omega2 → Finset Omega2) (hX : ∀ a, ∀ b ∈ X a, a < b) :
    ∃ ζ : Omega2, ∀ ε, ζ < ε → ∀ i, ∃ b, ε < b ∧ ∀ y ∈ X b, i ∈ tags p ε y := by
  classical
  choose! u hu hu' using fun a (ha : a ∈ E) ↦ split_family p ha (X a) (hX a)
  choose g hg using fun i ↦ exists_isStationary_preimage_singleton (f := u) aleph0_lt_cof_omega2.ne'
    (hp i) (fun _ h ↦ hu _ h.1)
  obtain ⟨ζ, hζ⟩ := exists_bound_of_lt_cof
    (mk_range_le.trans_lt (mk_omega1.trans_lt aleph_one_lt_cof_omega2) : #(range g) < cof Omega2)
  refine ⟨ζ, fun ε hε i ↦ ?_⟩
  obtain ⟨b, ⟨⟨hb, hpb⟩, hub⟩, heb⟩ := stationary_above (hg i) ε
  have hue : u b < ε := (show u b = g i from hub).trans_lt ((hζ _ (mem_range_self i)).trans hε)
  refine ⟨b, heb, fun y hy ↦ ?_⟩
  rw [hu' b hb y hy ε hue heb, tags_of_lt p heb, hpb]
  exact Finset.mem_union.mpr (.inl (Finset.mem_insert_self _ _))

private theorem center (hp : ∀ i, IsStationary {a | a ∈ E ∧ p a = i})
    (X : Omega2 → Finset Omega2) (hX : ∀ a, ∀ b ∈ X a, a < b) (ζ : Omega2) :
    ∃ ε ∈ E, ζ < ε ∧ ∀ j, ∀ c < ε, ∃ a, c < a ∧ a < ε ∧
      ∀ x ∈ X a, x < ε ∧ j ∈ tags p x ε := by
  choose f hf using fun a ↦ fin_bound (X a)
  choose g hg hg' using fun i c ↦
    stationary_above (stationary_inter_club (hp i) (closed_under f)) c
  have hD : IsClub (⋂ i, {a | ∀ b < a, g i b < a}) :=
    IsClub.iInter aleph0_lt_cof_omega2.ne'
      (lift_lt.mpr (mk_omega1.trans_lt aleph_one_lt_cof_omega2))
      (fun i ↦ closed_under (g i))
  obtain ⟨ε, ⟨hε, hDε⟩, hζ⟩ := stationary_above (stationary_inter_club isStationary_E hD) ζ
  refine ⟨ε, hε, hζ, fun j c hc' ↦ ?_⟩
  let δ := g j c
  have hδε : δ < ε := mem_iInter.mp hDε j c hc'
  obtain ⟨⟨hδ, hpδ⟩, hfδ⟩ := hg j c
  obtain ⟨u, hu, hs⟩ := split_tags p hδ ε hδε.le
  obtain ⟨a, ha, ha'⟩ := exists_bound_of_mem_E hδ (countable_singleton (max c u))
    (by simpa only [Set.forall_mem_singleton] using max_lt (hg' j c) hu)
  obtain ⟨hca, hua⟩ := max_lt_iff.mp (ha' _ (mem_singleton _))
  refine ⟨a, hca, ha.trans hδε, fun x hx ↦ ?_⟩
  have hxδ : x < δ := (hf _ x hx).trans (hfδ _ ha)
  refine ⟨hxδ.trans hδε, ?_⟩
  rw [hs x (hua.trans (hX a x hx)) hxδ, tags_of_lt p hxδ, hpδ]
  exact Finset.mem_union.mpr (.inl (Finset.mem_insert_self _ _))

end Walks

/-- A walk coloring constant on some ordered pair of finite blocks, for each
prescribed color. The blocks need only occur arbitrarily high in ω₂. -/
private theorem rectangles :
    ∃ c : Omega2 → Omega2 → Omega1, ∀ (X : Omega2 → Finset Omega2),
      (∀ a, ∀ b ∈ X a, a < b) → ∀ k, ∃ a b,
        a < b ∧ (∀ x ∈ X a, x < b) ∧ ∀ x ∈ X a, ∀ y ∈ X b, c x y = k := by
  obtain ⟨p, hp⟩ := levels aleph0_lt_cof_omega2 isStationary_E code
    (mk_omega1.trans_lt aleph_one_lt_cof_omega2) aleph_one_lt_cof_omega2.le
  obtain ⟨q, hq⟩ := levels aleph0_lt_cof_omega1 IsStationary.univ num
    (mk_nat.trans_lt aleph0_lt_cof_omega1) cof_omega1.ge
  refine ⟨fun x y ↦ q (peak (tags p x y)), ?_⟩
  intro X hX k
  obtain ⟨ζ, hζ⟩ := right_blocks p hp X hX
  obtain ⟨ε, hε, hζε, hleft⟩ := center p hp X hX ζ
  choose b hb hb' using hζ ε hζε
  choose t ht ht' using fun i ↦ split_family p hε (X (b i))
    (fun y hy ↦ (hb i).trans (hX _ y hy))
  have hl (j : Omega1) : ∃ a, a < ε ∧ ∀ x ∈ X a, x < ε ∧ j ∈ tags p x ε ∧
      ∀ i < j, t i < x := by
    obtain ⟨u, hu, hu'⟩ := exists_bound_of_mem_E hε ((countable_Iio_omega1 j).image t)
      (by rintro _ ⟨i, -, rfl⟩; exact ht i)
    obtain ⟨a, ha, h, ha'⟩ := hleft j u hu
    exact ⟨a, h, fun x hx ↦ ⟨(ha' x hx).1, (ha' x hx).2,
        fun i hi ↦ (hu' _ ⟨i, hi, rfl⟩).trans (ha.trans (hX a x hx))⟩⟩
  choose a ha ha' using hl
  let H (i : Omega1) := insert i ((X (a i)).biUnion (fun x ↦ tags p x ε) ∪
    (X (b i)).biUnion (fun y ↦ tags p ε y))
  obtain ⟨i, j, hij, hj, hpeak⟩ := peak_pair H (fun i ↦ Finset.mem_insert_self _ _) (hq k)
  refine ⟨a j, b i, (ha j).trans (hb i), fun x hx ↦ ((ha' j x hx).1.trans (hb i)), ?_⟩
  intro x hx y hy
  obtain ⟨hxε, hjx, htix⟩ := ha' j x hx
  change q (peak (tags p x y)) = k
  rw [ht' i y hy x (htix i hij) hxε]
  suffices peak (tags p x ε ∪ tags p ε y) = j by rw [this]; exact hj.2
  refine hpeak _ (Finset.mem_union.mpr (.inr (hb' i y hy)))
    (Finset.mem_union.mpr (.inl hjx)) ?_
  intro z hz
  rcases Finset.mem_union.mp hz with hz | hz
  · exact Finset.mem_union.mpr (.inr (Finset.mem_insert_of_mem
      (Finset.mem_union.mpr (.inl (Finset.mem_biUnion.mpr ⟨x, hx, hz⟩)))))
  · exact Finset.mem_union.mpr (.inl (Finset.mem_insert_of_mem
      (Finset.mem_union.mpr (.inr (Finset.mem_biUnion.mpr ⟨y, hy, hz⟩)))))

/-- A finite rectangle coloring on ω₂ with ω₁ colors. -/
theorem exists_coloring :
    ∃ c : Omega2 → Omega2 → Omega1, ∀ {S : Set Omega2}, IsStationary S →
      ∀ (F : Omega2 → Finset Omega2), (∀ a ∈ S, ∀ x ∈ F a, a ≤ x) →
      ∀ k, ∃ u ∈ S, ∃ t ∈ S, u < t ∧ (∀ x ∈ F u, x < t) ∧
        ∀ x ∈ F u, ∀ y ∈ F t, c x y = k := by
  obtain ⟨c, hc'⟩ := rectangles
  refine ⟨c, ?_⟩
  intro S hS F hF k
  choose g hg hg' using stationary_above hS
  let X (a : Omega2) := insert (g a) (F (g a))
  have hX (a) (b) (h : b ∈ X a) : a < b := by
    rcases Finset.mem_insert.mp h with rfl | hb
    · exact hg' a
    · exact (hg' a).trans_le (hF _ (hg a) _ hb)
  obtain ⟨a, b, _, hlt, hrect⟩ := hc' X hX k
  exact ⟨g a, hg a, g b, hg b, (hlt _ (Finset.mem_insert_self _ _)).trans (hg' b),
    fun x hx ↦ (hlt x (Finset.mem_insert_of_mem hx)).trans (hg' b),
    fun x hx y hy ↦ hrect x (Finset.mem_insert_of_mem hx) y (Finset.mem_insert_of_mem hy)⟩

end TopologyByExample.OpenProblems.TierA.Op0831
