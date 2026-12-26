/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CountableBranchEscape
public import Mathlib.Topology.Sequences
import Mathlib.Topology.Order.LeftRightNhds

/-!
# Sequential witnesses of closure in the countable branch space

If upper ranges have uncountably many infinite traces arbitrarily far down,
choose from them near a right accumulation point of the cuts. Otherwise we
can explicitly avoid the countable family of relevant upper ranges while
choosing from lower ranges. When both families are countable, closure alone
gives the required diagonal sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.CountableCoreExample

private theorem right_accumulation {S : Set Index} {r : ℝ}
    (h : ∀ b > r, ¬{k ∈ S | cut k < b}.Countable) :
    ∃ t ≤ r, ∀ b > t, {k ∈ S | t ≤ cut k ∧ cut k < b}.Infinite := by
  by_contra! hfin
  choose! b hb hb' using hfin
  let U (t : ℝ) := {k ∈ S | t ≤ cut k ∧ cut k < b t}
  have hU (t) (ht : t ≤ r) : (U t).Finite := hb' t ht
  let D := cut '' {k ∈ S | cut k ≤ r}
  have hD : D.Countable := by
    apply (countable_setOfPred_isolated_right_within (s := D)).mono
    rintro t ht
    have htr : t ≤ r := by
      obtain ⟨k, hk, rfl⟩ := ht
      exact hk.2
    refine ⟨ht, empty_mem_iff_bot.mp ?_⟩
    let F := (cut '' U t) \ {t}
    have hopen : IsOpen Fᶜ := (((hU t htr).image cut).sdiff).isClosed.isOpen_compl
    have hn : Fᶜ ∈ 𝓝 t := hopen.mem_nhds fun h ↦ h.2 rfl
    apply mem_of_superset (inter_mem (mem_nhdsWithin_of_mem_nhds
      (inter_mem hn (gt_mem_nhds (hb t htr)))) self_mem_nhdsWithin)
    rintro y ⟨⟨hy, hy'⟩, ⟨k, hk, rfl⟩, hty⟩
    exact (hy ⟨⟨k, ⟨hk.1, le_of_lt hty, hy'⟩, rfl⟩, ne_of_gt hty⟩).elim
  have hcover : (⋃ t ∈ D, U t).Countable := hD.biUnion (by
    rintro _ ⟨k, hk, rfl⟩
    exact (hU _ hk.2).countable)
  apply h (b r) (hb r le_rfl)
  apply (hcover.union (hU r le_rfl).countable).mono
  rintro k ⟨hk, hk'⟩
  rcases le_total (cut k) r with hkr | hkr
  · exact Or.inl (mem_iUnion₂.mpr ⟨_, ⟨k, ⟨hk, hkr⟩, rfl⟩, hk, le_rfl, hb _ hkr⟩)
  exact Or.inr ⟨hk, hkr, hk'⟩

/-- Visit a countable set by finite subsets, eventually retaining each member. -/
theorem exhaust_countable {α : Type*} {s : Set α} (hs : s.Countable) :
    ∃ u : ℕ → Finset α, (∀ i, ↑(u i) ⊆ s) ∧ ∀ x ∈ s, ∀ᶠ i in atTop, x ∈ u i := by
  classical
  obtain ⟨f, hf⟩ := countable_iff_exists_injOn.mp hs
  have h (i : ℕ) : {x ∈ s | f x ≤ i}.Finite :=
    (finite_Iic i).of_injOn (f := f) (fun _ hx ↦ hx.2) (hf.mono fun _ hx ↦ hx.1)
  refine ⟨fun i ↦ (h i).toFinset, fun i x hx ↦ ((h i).mem_toFinset.mp hx).1, fun x hx ↦ ?_⟩
  filter_upwards [eventually_ge_atTop (f x)] with i hi
  exact (h i).mem_toFinset.mpr ⟨hx, hi⟩

private def Below (u : ℕ → Point) (t : ℝ) : Prop :=
  ∀ a > t, ∀ᶠ i in atTop, height (u i) < a

private def Escapes (u : ℕ → Point) : Prop :=
  ∀ F : Set Point, F.Finite → ∀ᶠ i in atTop, u i ∉ F

variable {x : Point} {A : Set Point} {u : ℕ → Point} {t : ℝ}

private theorem escapes_of_ne (h : ∀ y : Point, ∀ᶠ i in atTop, u i ≠ y) : Escapes u := by
  intro F hF
  filter_upwards [(hF.eventually_all).mpr fun y _ ↦ h y] with i hi
  exact fun h ↦ hi _ h rfl

private theorem escapes_of_range (f : Index → ℕ → Point)
    (h : ∀ k : Index, ∀ᶠ i in atTop, u i ∉ range (f k))
    (hmem : ∀ i, ∃ k, u i ∈ range (f k)) : Escapes u := by
  apply escapes_of_ne
  intro y
  by_cases hy : y ∈ range u
  · obtain ⟨i, rfl⟩ := hy
    obtain ⟨k, hk⟩ := hmem i
    filter_upwards [h k] with j hj
    exact fun he ↦ hj (he.symm ▸ hk)
  exact Eventually.of_forall fun i hi ↦ hy ⟨i, hi⟩

private theorem avoid_high_lower (hu : Below u t) (he : Escapes u)
    (k : Index) (hk : t < cut k) : ∀ᶠ i in atTop, u i ∉ range (lower k) := by
  obtain ⟨a, ha, ha'⟩ := exists_between hk
  obtain ⟨N, hN⟩ := eventually_atTop.mp ((lower_tendsto k).eventually (lt_mem_nhds ha'))
  filter_upwards [hu a ha, he _ ((finite_Iio N).image (lower k))] with i hi hi'
  rintro ⟨m, hm⟩
  rcases lt_or_ge m N with hm' | hm'
  · exact hi' ⟨m, hm', hm⟩
  have : a < height (lower k m) := hN m hm'
  rw [hm] at this
  exact hi.not_ge this.le

private theorem tendsto_of_avoids (hu : Below u (height x)) (he : Escapes u)
    (hb : ∀ k : Index, x ∉ branch k → ∀ᶠ i in atTop, u i ∉ branch k) :
    Tendsto u atTop (𝓝 x) := by
  refine tendsto_nhds.mpr fun V hV hx ↦ ?_
  obtain ⟨_, ⟨a, s, F, rfl⟩, h, hsub⟩ := basis.exists_subset_of_mem_open hx hV
  filter_upwards [hu _ h.1, he _ F.finite_toSet,
    (s.eventually_all).mpr fun k hk ↦ hb k (h.2.2 k hk)] with i hi hi' hi''
  exact hsub ⟨hi, hi', hi''⟩

private theorem pick {f : ℕ → Point} (h : (A ∩ range f).Infinite)
    (p : ℕ) {P : ℕ → Prop} (he : ∀ᶠ m in atTop, P m) :
    ∃ m ≥ p, f m ∈ A ∧ P m := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp ((eventually_ge_atTop p).and he)
  obtain ⟨_, ⟨hm, m, rfl⟩, h'⟩ := h.exists_notMem_finite ((finite_Iio N).image f)
  have ht := hN m (le_of_not_gt fun hlt ↦ h' ⟨m, hlt, rfl⟩)
  exact ⟨m, ht.1, hm, ht.2⟩

private def supported (f : Index → ℕ → Point) (x : Point) (A : Set Point) :=
  {k : Index | x ∉ branch k ∧ (A ∩ range (f k)).Infinite}

private theorem from_upper
    (h : ∀ b > height x, ¬{k ∈ supported upper x A | cut k < b}.Countable) :
    x ∈ seqClosure A := by
  obtain ⟨r, hr, hr'⟩ := right_accumulation h
  let S := {k ∈ supported upper x A | r ≤ cut k}
  have hS (b : ℝ) (hb : r < b) : {k ∈ S | cut k < b}.Infinite := by
    apply Set.Infinite.mono _ (hr' b hb)
    rintro k ⟨hk, hk', hk''⟩
    exact ⟨⟨hk, hk'⟩, hk''⟩
  obtain ⟨k, p, hk, ht, hp⟩ := escaping_branches hS
  let d (i : ℕ) := 1 / (i + 1 : ℝ)
  have hd (i) : cut (k i) < cut (k i) + d i := lt_add_of_pos_right _ (by unfold d; positivity)
  choose m hm hA hb using fun i ↦ pick (hk i).1.2 (p i)
    ((upper_tendsto (k i)).eventually (gt_mem_nhds (hd i)))
  let u (i : ℕ) := upper (k i) (m i)
  have hu : Below u r := by
    intro a ha
    obtain ⟨b, hb', hb''⟩ := exists_between ha
    have hd' : Tendsto d atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
    filter_upwards [ht b hb', hd'.eventually (gt_mem_nhds (sub_pos.mpr hb''))] with i hi hi'
    have h' : height (u i) < cut (k i) + d i := hb i
    exact h'.trans ((add_lt_add hi hi').trans_eq (by rw [add_comm b, sub_add_cancel]))
  have hupper (l : Index) : ∀ᶠ i in atTop, u i ∉ range (upper l) := by
    filter_upwards [hp l] with i hi
    exact (hi _ (hm i)).2
  have he : Escapes u := escapes_of_range upper hupper fun i ↦ ⟨k i, m i, rfl⟩
  refine ⟨u, hA, tendsto_of_avoids (fun a ha ↦ hu a (hr.trans_lt ha)) he fun l _ ↦ ?_⟩
  have hl : ∀ᶠ i in atTop, u i ∉ range (lower l) := by
    rcases lt_or_ge r (cut l) with hrl | hrl
    · exact avoid_high_lower hu he l hrl
    refine Eventually.of_forall fun i ↦ ?_
    rintro ⟨n, hn⟩
    have hh : cut l ≤ height (u i) := hrl.trans ((hk i).2.trans (le_upper _ _))
    rw [← hn] at hh
    exact (lower_lt _ _).not_ge hh
  filter_upwards [hl, hupper l] with i hi hi'
  exact fun h ↦ h.elim hi hi'

private theorem pick_lower {k : Index} (hk : k ∈ supported lower x A)
    (p : ℕ) (s : Finset Index) (h : k ∉ s) :
    ∃ m ≥ p, lower k m ∈ A ∧ ∀ l ∈ s, lower k m ∉ branch l := by
  have hf : (⋃ l ∈ s, branch k ∩ branch l).Finite :=
    s.finite_toSet.biUnion fun l hl ↦ branch_inter_finite (fun e ↦ h (e.symm ▸ hl))
  obtain ⟨_, ⟨hA, m, rfl⟩, hm⟩ := hk.2.exists_notMem_finite
    (hf.union ((finite_Iio p).image (lower k)))
  refine ⟨m, le_of_not_gt fun e ↦ hm (.inr ⟨m, e, rfl⟩), hA, fun l hl he ↦ ?_⟩
  exact hm (.inl (mem_iUnion₂.mpr ⟨l, hl, .inl ⟨m, rfl⟩, he⟩))

private theorem from_lower {b : ℝ} (hb : height x < b)
    (hc : {k ∈ supported upper x A | cut k < b}.Countable)
    (h : ∀ a > height x, ¬{k ∈ supported lower x A | cut k < a}.Countable) :
    x ∈ seqClosure A := by
  let U := {k ∈ supported upper x A | cut k < b}
  let S := supported lower x A \ U
  have hS (a : ℝ) (ha : height x < a) : {k ∈ S | cut k < a}.Infinite := by
    intro hf
    apply h a ha
    apply (hf.countable.union hc).mono
    rintro k ⟨hk, hk'⟩
    by_cases h' : k ∈ U
    · exact .inr h'
    exact .inl ⟨⟨hk, h'⟩, hk'⟩
  obtain ⟨k, p, hk, ht, hp⟩ := escaping_branches hS
  obtain ⟨s, hs, hs'⟩ := exhaust_countable hc
  choose m hm hA havoid using fun i ↦ pick_lower (hk i).1 (p i) (s i)
    (fun e ↦ (hk i).2 (hs i e))
  let u (i : ℕ) := lower (k i) (m i)
  have hu : Below u (height x) := by
    intro a ha
    filter_upwards [ht a ha] with i hi
    exact (lower_lt _ _).trans hi
  have hlower (l : Index) : ∀ᶠ i in atTop, u i ∉ range (lower l) := by
    filter_upwards [hp l] with i hi
    exact (hi _ (hm i)).1
  have he : Escapes u := escapes_of_range lower hlower fun i ↦ ⟨k i, m i, rfl⟩
  refine ⟨u, hA, tendsto_of_avoids hu he fun l hl ↦ ?_⟩
  by_cases hmem : l ∈ U
  · filter_upwards [hs' _ hmem] with i hi
    exact havoid i l hi
  have hupper : ∀ᶠ i in atTop, u i ∉ range (upper l) := by
    rcases lt_or_ge (cut l) b with hlt | hlt
    · have hf : (A ∩ range (upper l)).Finite := by
        by_contra hf
        exact hmem ⟨⟨hl, hf⟩, hlt⟩
      filter_upwards [he _ hf] with i hi
      exact fun e ↦ hi ⟨hA i, e⟩
    filter_upwards [hu b hb] with i hi
    rintro ⟨n, hn⟩
    rw [← hn] at hi
    exact hi.not_ge (hlt.trans (le_upper _ _))
  filter_upwards [hlower l, hupper] with i hi hi'
  exact fun h ↦ h.elim hi hi'

private theorem diagonal {b : ℝ} (hb : height x < b) (hx : x ∈ closure A) (hx' : x ∉ A)
    (hc : {k ∈ supported upper x A ∪ supported lower x A | cut k < b}.Countable) :
    x ∈ seqClosure A := by
  obtain ⟨s, hs, hs'⟩ := exhaust_countable hc
  obtain ⟨F, hF, hF'⟩ := exhaust_countable ((countable_univ (α := Point)).mono
    (subset_univ ({x}ᶜ : Set Point)))
  let d (i : ℕ) := height x + 1 / (i + 1 : ℝ)
  have hd : Tendsto d atTop (𝓝 (height x)) := by
    simpa [d] using (tendsto_const_nhds (x := height x)).add
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
  have h (i) : x ∈ basic (d i) (s i) (F i) := by
    refine ⟨lt_add_of_pos_right _ (by positivity), fun e ↦ hF i e rfl, fun k hk ↦ ?_⟩
    exact (hs i hk).1.elim (fun h ↦ h.1) (fun h ↦ h.1)
  choose u hu hA using fun i ↦ mem_closure_iff.mp hx _ (isOpen_basic _ _ _) (h i)
  have hu' : Below u (height x) := by
    intro a ha
    filter_upwards [hd.eventually (gt_mem_nhds ha)] with i hi
    exact (hu i).1.trans hi
  have he : Escapes u := by
    apply escapes_of_ne
    intro y
    by_cases h : y = x
    · exact Eventually.of_forall fun i hi ↦ hx' (hi.trans h ▸ hA i)
    filter_upwards [hF' y h] with i hi
    exact fun e ↦ (hu i).2.1 (e.symm ▸ hi)
  refine ⟨u, hA, tendsto_of_avoids hu' he fun k hk ↦ ?_⟩
  rcases lt_or_ge (cut k) b with hkb | hkb
  · by_cases h : k ∈ supported upper x A ∪ supported lower x A
    · filter_upwards [hs' k ⟨h, hkb⟩] with i hi
      exact (hu i).2.2 k hi
    have hl : (A ∩ range (lower k)).Finite := by
      by_contra h'
      exact h (.inr ⟨hk, h'⟩)
    have hh : (A ∩ range (upper k)).Finite := by
      by_contra h'
      exact h (.inl ⟨hk, h'⟩)
    filter_upwards [he _ (hl.union hh)] with i hi
    exact fun e ↦ hi (e.elim (fun e ↦ .inl ⟨hA i, e⟩) (fun e ↦ .inr ⟨hA i, e⟩))
  filter_upwards [hu' b hb, avoid_high_lower hu' he k (hb.trans_le hkb)] with i hi hi'
  rintro (hl | ⟨n, hn⟩)
  · exact hi' hl
  rw [← hn] at hi
  exact hi.not_ge (hkb.trans (le_upper _ _))

instance : FrechetUrysohnSpace Point where
  closure_subset_seqClosure A x hx := by
    by_cases hx' : x ∈ A
    · exact subset_seqClosure hx'
    by_cases h : ∃ b > height x, {k ∈ supported upper x A | cut k < b}.Countable
    · obtain ⟨b, hb, hbc⟩ := h
      by_cases h' : ∃ a > height x, {k ∈ supported lower x A | cut k < a}.Countable
      · obtain ⟨a, ha, hac⟩ := h'
        apply diagonal (lt_min hb ha) hx hx'
        apply (hbc.union hac).mono
        rintro k ⟨h | h, h'⟩
        · exact .inl ⟨h, (lt_min_iff.mp h').1⟩
        exact .inr ⟨h, (lt_min_iff.mp h').2⟩
      exact from_lower hb hbc (fun a ha h ↦ h' ⟨a, ha, h⟩)
    exact from_upper (fun b hb h' ↦ h ⟨b, hb, h'⟩)

end TopologyByExample.CountableCoreExample
