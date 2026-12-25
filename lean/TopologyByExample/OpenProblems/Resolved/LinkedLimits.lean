/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.Resolved.LinkedRows

/-!
# The limits of the function on the square of the set of rows

The function `f₀` is `1 / (n + 1)` at two points of the row `n`, it is `1 / (min m n + 1)` at two
terms of the same sequence in the rows `m` and `n`, and it is `1` at all other pairs of points. It
has a limit at every point of the product of the two spaces of `LinkedRows`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology

@[expose] public section

namespace TopologyByExample.OpenProblems.Resolved.LinkedRows

open FilterSpace

/-- The pairs at which the function is different from `1`. -/
def Rel (z : D × D) : Prop := rho z.1 = rho z.2 ∨ Linked z.1 z.2

open Classical in
/-- The function on the product of the sets of isolated points. -/
noncomputable def f₀ (z : D × D) : ℝ :=
  if Rel z then 1 / ((min (rho z.1) (rho z.2) : ℕ) + 1) else 1

theorem Linked.symm {p q : D} (h : Linked p q) : Linked q p := by
  rcases p with p | p <;> rcases q with q | q
  · exact Eq.symm h
  · exact h
  · exact h
  · exact h

theorem f₀_swap (z : D × D) : f₀ z.swap = f₀ z := by
  have h : Rel z.swap ↔ Rel z := or_congr eq_comm ⟨Linked.symm, Linked.symm⟩
  by_cases hz : Rel z
  · simp only [f₀, h, hz, ite_true, Prod.fst_swap, Prod.snd_swap, min_comm]
  · simp only [f₀, h, hz, ite_false]

/-- The function has a limit along the product of two filters. -/
def HasLim (A B : Filter D) : Prop := ∃ c, Tendsto f₀ (A ×ˢ B) (𝓝 c)

theorem tendsto_swap {A B : Filter D} {c : ℝ} (h : Tendsto f₀ (A ×ˢ B) (𝓝 c)) :
    Tendsto f₀ (B ×ˢ A) (𝓝 c) := by
  have h1 : Tendsto (f₀ ∘ Prod.swap) (B ×ˢ A) (𝓝 c) := h.comp Filter.tendsto_prod_swap
  exact h1.congr f₀_swap

theorem HasLim.symm {A B : Filter D} (h : HasLim A B) : HasLim B A := by
  obtain ⟨c, hc⟩ := h
  exact ⟨c, tendsto_swap hc⟩

/-- The limit is `1` if almost all pairs are unrelated. -/
theorem tendsto_one {A B : Filter D} {S T : Set D} (hS : S ∈ A) (hT : T ∈ B)
    (h : ∀ p ∈ S, ∀ q ∈ T, ¬ Rel (p, q)) : Tendsto f₀ (A ×ˢ B) (𝓝 1) :=
  tendsto_nhds_of_eventually_eq (mem_of_superset (prod_mem_prod hS hT) fun z hz ↦
    ite_eq_right (h z.1 hz.1 z.2 hz.2))

/-- The function has a limit if it is constant on a member of the product filter. -/
theorem tendsto_const {A B : Filter D} {S T : Set D} (hS : S ∈ A) (hT : T ∈ B) (n : ℕ)
    (h : ∀ p ∈ S, ∀ q ∈ T, Rel (p, q) ∧ min (rho p) (rho q) = n) :
    Tendsto f₀ (A ×ˢ B) (𝓝 (1 / ((n : ℝ) + 1))) :=
  tendsto_nhds_of_eventually_eq (mem_of_superset (prod_mem_prod hS hT) fun z hz ↦ by
    have h1 := h z.1 hz.1 z.2 hz.2
    have h2 : f₀ z = _ := ite_eq_left h1.1
    refine h2.trans ?_
    rw [h1.2])

variable {u : Phi ⊕ Seq → Ultrafilter ℕ}

theorem row_mem (b : Bool) (n : ℕ) (j : ℕ) :
    {p | rho p = n ∧ j ≤ nu p} ∈ fil u b (Sum.inl n) :=
  mem_fil_inl.mpr ⟨j, fun _ hp hj ↦ ⟨hp, hj⟩⟩

theorem range_mem (b : Bool) (l : Phi ⊕ Seq) : range (sq b l) ∈ fil u b (Sum.inr l) :=
  range_mem_map

/-- The limit at two points on the diagonal of the set of limits of rows. -/
theorem tendsto_same (b b' : Bool) (n : ℕ) :
    Tendsto f₀ (fil u b (Sum.inl n) ×ˢ fil u b' (Sum.inl n)) (𝓝 (1 / ((n : ℝ) + 1))) :=
  tendsto_const (row_mem b n 0) (row_mem b' n 0) n fun p hp q hq ↦
    ⟨Or.inl (hp.1.trans hq.1.symm), by rw [hp.1, hq.1, min_self]⟩

/-- The next term of a sequence is bounded by the row of the current term. -/
theorem next_le (s : Seq) {k n m : ℕ} (hk : s.val k = n) (hnm : n < m)
    {l : ℕ} (hl : s.val l = m) : s.val (k + 1) ≤ m := by
  rw [← hl]
  refine s.property.monotone ?_
  have : k < l := s.property.lt_iff_lt.mp (by omega)
  omega

private theorem tendsto_diff_aux (b b' : Bool) {n m : ℕ} (hnm : n < m) :
    Tendsto f₀ (fil u b (Sum.inl n) ×ˢ fil u b' (Sum.inl m)) (𝓝 1) := by
  refine tendsto_one (row_mem b n (m + 1)) (row_mem b' m 0) ?_
  rintro p ⟨hp, hp'⟩ q ⟨hq, -⟩ (h | h)
  · have h : rho p = rho q := h
    omega
  · rcases p with ⟨s, k⟩ | p <;> rcases q with ⟨t, l⟩ | q
    · obtain rfl : s = t := h
      have : s.val (k + 1) ≤ m := next_le s hp hnm hq
      have hp' : m + 1 ≤ s.val (k + 1) := hp'
      omega
    · exact h
    · exact h
    · exact h

/-- The limit at the limits of two different rows. -/
theorem tendsto_diff (b b' : Bool) {n m : ℕ} (hnm : n ≠ m) :
    Tendsto f₀ (fil u b (Sum.inl n) ×ˢ fil u b' (Sum.inl m)) (𝓝 1) := by
  rcases lt_or_gt_of_ne hnm with h | h
  · exact tendsto_diff_aux b b' h
  · exact tendsto_swap (tendsto_diff_aux b' b h)

/-- The limit at a limit of a sequence of pairs of numbers and any other point. -/
theorem tendsto_phi (hu : Adm u) {b b' : Bool} (hb : b ≠ b') (φ : Phi) (y : Pts (fil u b')) :
    Tendsto f₀ (fil u b (Sum.inr (Sum.inl φ)) ×ˢ tr y) (𝓝 1) := by
  have hr := range_mem (u := u) b (Sum.inl φ)
  have key {S T : Set D} (hS : S ∈ fil u b (Sum.inr (Sum.inl φ))) (hT : T ∈ tr y)
      (h : ∀ p ∈ S, ∀ q ∈ T, rho p ≠ rho q) :
      Tendsto f₀ (fil u b (Sum.inr (Sum.inl φ)) ×ˢ tr y) (𝓝 1) := by
    refine tendsto_one (inter_mem hS hr) hT ?_
    rintro _ ⟨hp, k, rfl⟩ q hq (h' | h')
    · exact h _ hp q hq h'
    · exact h'
  have hrow (n : ℕ) := (hu.tendsto_rho b (Sum.inl φ)).eventually_gt_atTop n
  rcases y with q | n | l
  · refine key (hrow (rho q)) (show {q} ∈ (pure q : Filter D) from mem_singleton q) ?_
    rintro p hp q rfl
    exact (show rho q < rho p from hp).ne'
  · refine key (hrow n) (row_mem (u := u) b' n 0) fun p hp q hq ↦ ?_
    rw [hq.1]
    exact (show n < rho p from hp).ne'
  · have hne : (u (Sum.inl φ)).map (rho ∘ sq b (Sum.inl φ)) ≠ (u l).map (rho ∘ sq b' l) := by
      by_cases h : Sum.inl φ = l
      · subst h
        exact hu.sep' φ b b' hb
      · exact hu.sep _ _ b b' h
    obtain ⟨Q, hQ, hQ'⟩ := exists_rows hne
    exact key hQ hQ' fun p hp q hq h ↦ hq (show rho q ∈ Q from h ▸ hp)

/-- The limit at a point and a limit of a sequence of the other kind. -/
private theorem hasLim_seq (hu : Adm u) {b b' : Bool} (hb : b ≠ b') (s : Seq)
    (y : Pts (fil u b')) : HasLim (fil u b (Sum.inr (Sum.inr s))) (tr y) := by
  have hr := range_mem (u := u) b (Sum.inr s)
  have hrow (n : ℕ) := (hu.tendsto_rho b (Sum.inr s)).eventually_gt_atTop n
  rcases y with q | n | φ | t
  · by_cases h : ∃ k, q = Sum.inl (s, k)
    · obtain ⟨k, rfl⟩ := h
      refine ⟨_, tendsto_const (inter_mem hr (hrow (s.val k)))
        (show {Sum.inl (s, k)} ∈ pure _ from mem_singleton _) (s.val k) ?_⟩
      rintro _ ⟨⟨i, rfl⟩, hi⟩ _ rfl
      exact ⟨Or.inr rfl, min_eq_right (show s.val k < s.val i from hi).le⟩
    · refine ⟨1, tendsto_one (inter_mem hr (hrow (rho q))) (show {q} ∈ (pure q : Filter D)
        from mem_singleton q) ?_⟩
      rintro _ ⟨⟨i, rfl⟩, hi⟩ q rfl (h' | h')
      · exact (show rho q < s.val i from hi).ne' h'
      · rcases q with ⟨t, k⟩ | q
        · exact h ⟨k, by rw [show s = t from h']⟩
        · exact h'
  · refine ⟨1, tendsto_one (inter_mem hr (hrow n)) (row_mem (u := u) b' n
      (s.val (n + 1) + 1)) ?_⟩
    rintro _ ⟨⟨i, rfl⟩, hi⟩ q ⟨hq, hq'⟩ (h' | h')
    · have h' : s.val i = rho q := h'
      have hi : n < s.val i := hi
      omega
    · rcases q with ⟨t, k⟩ | q
      · obtain rfl : s = t := h'
        have h1 : k ≤ n := by
          rw [← show s.val k = n from hq]
          exact s.property.le_apply
        have h2 : s.val (k + 1) ≤ s.val (n + 1) := s.property.monotone (by omega)
        have hq' : s.val (n + 1) + 1 ≤ s.val (k + 1) := hq'
        omega
      · exact h'
  · exact ⟨1, tendsto_swap (tendsto_phi hu hb.symm φ (Sum.inr (Sum.inr (Sum.inr s))))⟩
  · by_cases h : s = t
    · subst h
      refine ⟨0, ?_⟩
      have h1 : Tendsto (fun z : D × D ↦ 1 / ((min (rho z.1) (rho z.2) : ℕ) + 1 : ℝ))
          (fil u b (Sum.inr (Sum.inr s)) ×ˢ fil u b' (Sum.inr (Sum.inr s))) (𝓝 0) := by
        refine tendsto_one_div_add_atTop_nhds_zero_nat.comp (tendsto_atTop.mpr fun n ↦ ?_)
        have h2 := prod_mem_prod (hrow n)
          ((hu.tendsto_rho b' (Sum.inr s)).eventually_gt_atTop n)
        refine mem_of_superset h2 fun z hz ↦ ?_
        exact le_min (show n < rho z.1 from hz.1).le (show n < rho z.2 from hz.2).le
      refine h1.congr' (mem_of_superset (prod_mem_prod hr (range_mem b' (Sum.inr s))) ?_)
      rintro ⟨_, _⟩ ⟨⟨i, rfl⟩, ⟨j, rfl⟩⟩
      exact (ite_eq_left (Or.inr rfl)).symm
    · obtain ⟨Q, hQ, hQ'⟩ := exists_rows (hu.sep (Sum.inr s) (Sum.inr t) b b' (by simpa using h))
      refine ⟨1, tendsto_one (inter_mem hr hQ) (inter_mem (range_mem b' (Sum.inr t)) hQ') ?_⟩
      rintro _ ⟨⟨i, rfl⟩, hi⟩ _ ⟨⟨j, rfl⟩, hj⟩ (h' | h')
      · exact hj (show rho (sq b' (Sum.inr t) j) ∈ Q from h' ▸ hi)
      · exact h h'

private theorem hasLim_row (b : Bool) (n : ℕ) (q : D) :
    HasLim (fil u b (Sum.inl n)) (pure q) := by
  have hq : {q} ∈ (pure q : Filter D) := mem_singleton q
  by_cases hn : rho q = n
  · refine ⟨_, tendsto_const (row_mem b n 0) hq n ?_⟩
    rintro p ⟨hp, -⟩ q rfl
    exact ⟨Or.inl (hp.trans hn.symm), by rw [hp, hn, min_self]⟩
  rcases q with ⟨s, k⟩ | q
  · refine ⟨1, tendsto_one (row_mem b n (s.val (n + 1) + 1)) hq ?_⟩
    rintro p ⟨hp, hp'⟩ q rfl (h | h)
    · exact hn (h.symm.trans hp)
    · rcases p with ⟨t, i⟩ | p
      · obtain rfl : t = s := h
        have h1 : i ≤ n := by
          rw [← show t.val i = n from hp]
          exact t.property.le_apply
        have h2 : t.val (i + 1) ≤ t.val (n + 1) := t.property.monotone (by omega)
        have hp' : t.val (n + 1) + 1 ≤ t.val (i + 1) := hp'
        omega
      · exact h
  · refine ⟨1, tendsto_one (row_mem b n 0) hq ?_⟩
    rintro p ⟨hp, -⟩ q rfl (h | h)
    · exact hn (h.symm.trans hp)
    · rcases p with p | p <;> exact h

/-- The function has a limit at every point of the product of the two spaces. -/
theorem hasLim (hu : Adm u) {b b' : Bool} (hb : b ≠ b') (x : Pts (fil u b))
    (y : Pts (fil u b')) : HasLim (tr x) (tr y) := by
  rcases x with p | n | φ | s
  · rcases y with q | m | φ | t
    · refine ⟨f₀ (p, q), ?_⟩
      have h : (pure p : Filter D) ×ˢ (pure q : Filter D) = pure (p, q) := prod_pure_pure
      exact h ▸ tendsto_pure_nhds f₀ (p, q)
    · exact (hasLim_row (u := u) b' m p).symm
    · exact ⟨1, tendsto_swap (tendsto_phi hu hb.symm φ (Sum.inl p))⟩
    · exact (hasLim_seq hu hb.symm t (Sum.inl p)).symm
  · rcases y with q | m | φ | t
    · exact hasLim_row (u := u) b n q
    · by_cases h : n = m
      · subst h
        exact ⟨_, tendsto_same (u := u) b b' n⟩
      · exact ⟨1, tendsto_diff (u := u) b b' h⟩
    · exact ⟨1, tendsto_swap (tendsto_phi hu hb.symm φ (Sum.inr (Sum.inl n)))⟩
    · exact (hasLim_seq hu hb.symm t (Sum.inr (Sum.inl n))).symm
  · exact ⟨1, tendsto_phi hu hb φ y⟩
  · exact hasLim_seq hu hb s y

end TopologyByExample.OpenProblems.Resolved.LinkedRows
