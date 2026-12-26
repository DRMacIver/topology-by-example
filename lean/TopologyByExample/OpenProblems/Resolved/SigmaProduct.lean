/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Theorems.CompactHausdorffBatch14PFA
public import TopologyByExample.OpenProblems.Resolved.LadderSpaceClopen

/-!
# Point-countable bases and embeddings in `Σ`-products of intervals

If a space embeds in a `Σ`-product of intervals and `A` is a countable closed set in it, then the
complement of `A` is covered by a point-countable family of cozero sets which are disjoint from
`A`. We show that the space `LadderSpace.Pt`, a Tychonoff space with a point-countable base, has no
such family for the set of its points `ap l`. So this space does not embed in a `Σ`-product of
intervals.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LadderSpace

open TreeTools Vert Pt

/-! ### Uncountable fibres -/

theorem mk_ord1 : #Ord1 = ℵ₁ := by simp

instance : Uncountable Ord1 := by
  rw [← aleph0_lt_mk_iff, mk_ord1]
  exact aleph0_lt_aleph_one

theorem exists_uncountable_fibre {α β : Type*} {S : Set α} (hS : ¬ S.Countable) {g : α → β}
    (hg : (g '' S).Countable) : ∃ c, ¬ {a ∈ S | g a = c}.Countable := by
  by_contra hne
  push Not at hne
  refine hS ((hg.biUnion fun c _ => hne c).mono fun a ha => ?_)
  exact mem_iUnion₂.2 ⟨g a, mem_image_of_mem g ha, ha, rfl⟩

/-- A regressive function on the countable limit ordinals has an uncountable fibre. -/
theorem exists_fibre (γ : Lim → Ord1) (h : ∀ j, γ j < j.val) :
    ∃ c, ¬ {j | γ j = c}.Countable := by
  classical
  let g : Ord1 → Ord1 := fun a => if h : Order.IsSuccLimit a then γ ⟨a, h⟩ else a
  have hg : ∀ j : Lim, g j.val = γ j := fun j => dite_eq_left j.property
  have hst : IsStationary {a : Ord1 | Order.IsSuccLimit a} :=
    OrdinalCombinatorics.isClub_limitStages.isStationary (by
      simpa only [RudinDowker.cof_index, Nat.cast_zero, zero_add] using
        Cardinal.aleph0_lt_aleph_one.ne')
  obtain ⟨c, hc⟩ := CompactHausdorff.fodor_omegaOne hst (g := g) fun a ha => by
    have := hg ⟨a, ha⟩
    rw [this]
    exact h _
  refine ⟨c, fun hcount => ?_⟩
  obtain ⟨b, hb⟩ := OrdinalCombinatorics.exists_bound_of_countable (hcount.image Subtype.val)
  obtain ⟨a, ha, hba⟩ := hc.isCofinal b
  exact hba.not_gt (hb ⟨⟨a, ha.1⟩, (hg _).symm.trans ha.2, rfl⟩)

theorem countable_le (ξ : Ord1) : {j : Lim | j.val ≤ ξ}.Countable := by
  have : (Iic ξ).Countable := by
    rw [← insert_Iio]
    exact (to_countable (Iio ξ)).insert ξ
  exact this.preimage Subtype.val_injective

theorem not_countable_lim : ¬ (Set.univ : Set Lim).Countable := fun h => by
  obtain ⟨c, hc⟩ := exists_fibre (fun j => (lad j).point 0) fun j => (lad j).below 0
  exact hc (h.mono (subset_univ _))

/-! ### Values of a continuous function -/

/-- A value which is attained in all neighbourhoods is a bound for the value at the point. -/
theorem le_of_frequently {f : Pt → ℝ} (hf : Continuous f) {r : ℝ} {p : Vert}
    (h : ∀ k, ∃ z ∈ N k p, r ≤ f z) : r ≤ f (ve p) := by
  by_contra hlt
  obtain ⟨k, hk⟩ := (isOpen_iff.1 (isOpen_Iio.preimage hf)).1 p
    (show ve p ∈ f ⁻¹' Iio r from not_le.1 hlt)
  obtain ⟨z, hz, hr⟩ := h k
  exact (mem_Iio.1 (hk hz)).not_ge hr

/-- For all but countably many positions, and all values of the last two coordinates, `f` has a
value of at least `r` at the node `s`. -/
@[expose] def Good (f : Pt → ℝ) (r : ℝ) (s : List Lim) : Prop :=
  {ξ : Ord1 | ¬ ∀ u v, ∃ m, r ≤ f (ve (pt s ⟨ξ, m, u, v⟩))}.Countable

theorem Good.mono {f : Pt → ℝ} {r r' : ℝ} {s : List Lim} (h : Good f r s) (hr : r' ≤ r) :
    Good f r' s := by
  refine Set.Countable.mono ?_ h
  intro ξ hξ hne
  refine hξ fun u v => ?_
  obtain ⟨m, hm⟩ := hne u v
  exact ⟨m, hr.trans hm⟩

private theorem extend_nat {A : Type} {g : ℕ → A} (hg : Function.Injective g) (i : ℕ) :
    Function.extend g id 0 (g i) = i := hg.extend_apply _ _ _

private theorem exists_directions {S : Set Lim} (hS : ¬ S.Countable) (ξ : Ord1) :
    ∃ j : ℕ → Lim, Function.Injective j ∧ ∀ i, j i ∈ S ∧ ξ < (j i).val := by
  have h : (S \ {j | j.val ≤ ξ}).Infinite := fun h =>
    hS ((h.countable.union (countable_le ξ)).mono fun j hj => by
      by_cases h : j.val ≤ ξ
      · exact Or.inr h
      · exact Or.inl ⟨hj, h⟩)
  let e := Set.Infinite.natEmbedding _ h
  exact ⟨fun i => (e i).val, Subtype.val_injective.comp e.injective,
    fun i => ⟨(e i).property.1, not_le.1 (e i).property.2⟩⟩

theorem good_of_V {f : Pt → ℝ} (hf : Continuous f) {r : ℝ} {s : List Lim}
    (h : ∀ z ∈ V s, r ≤ f z) : Good f r s := by
  refine countable_empty.mono fun ξ hξ => hξ fun u v => ?_
  obtain ⟨j, hj, hjξ⟩ := exists_directions not_countable_lim ξ
  refine ⟨Function.extend j id 0, le_of_frequently hf fun k => ?_⟩
  have ha : Adj (pt s ⟨ξ, Function.extend j id 0, u, v⟩) (pt (j k :: s) ⟨ξ, 0, 0, 0⟩) :=
    ⟨rfl, (hjξ k).2⟩
  exact ⟨ed _ _, ⟨ha, Or.inl ⟨rfl, (extend_nat hj k).ge⟩⟩, h _ List.suffix_rfl⟩

private theorem exists_nhd {f : Pt → ℝ} (hf : Continuous f) {r : ℝ} {p : Vert}
    (h : r < f (ve p)) : ∃ k, ∀ z ∈ N k p, r < f z :=
  (isOpen_iff.1 (isOpen_Ioi.preimage hf)).1 _ h

/-- Values pass from uncountably many successors to a node. -/
theorem good_of_uncountable {f : Pt → ℝ} (hf : Continuous f) {r r' : ℝ} (hr : r' < r)
    {s : List Lim} {S : Set Lim} (hS : ¬ S.Countable) (h : ∀ j ∈ S, Good f r (j :: s)) :
    Good f r' s := by
  classical
  have h1 : ∀ j ∈ S, ∃ ξ : Ord1, ∀ u, ∃ m ζ,
      ∀ z ∈ N ζ (pt (j :: s) ⟨ξ, m, u, 0⟩), r' < f z := fun j hj => by
    obtain ⟨ξ, hξ⟩ : ∃ ξ, ξ ∉ {ξ : Ord1 | ¬ ∀ u v, ∃ m, r ≤ f (ve (pt (j :: s) ⟨ξ, m, u, v⟩))} := by
      by_contra hall
      rw [not_exists] at hall
      exact not_countable_univ (Countable.mono (fun ξ _ => not_not.1 (hall ξ)) (h j hj))
    rw [mem_ofPred_eq, not_not] at hξ
    refine ⟨ξ, fun u => ?_⟩
    obtain ⟨m, hm⟩ := hξ u 0
    exact ⟨m, exists_nhd hf (hr.trans_le hm)⟩
  have : Nonempty Ord1 := inferInstance
  choose! x hx using h1
  choose! m ζ hζ using hx
  choose k hk using fun j => exists_finite_exceptions (ζ j)
  let E : Lim → Set Ord1 := fun j => {ξ | ∃ β, ∀ u, ζ j u ≤ k j → u ξ ≤ β}
  have hZ : {ξ | {j ∈ S | ξ ∉ E j}.Countable}.Finite := by
    by_contra hinf
    let e := Set.Infinite.natEmbedding _ hinf
    refine hS ((countable_iUnion fun i => (e i).property).mono fun j hj => ?_)
    by_contra hne
    simp only [mem_iUnion, not_exists] at hne
    refine infinite_range_of_injective (Subtype.val_injective.comp e.injective)
      ((hk j).subset ?_)
    rintro _ ⟨i, rfl⟩
    by_contra hE
    exact hne i ⟨hj, hE⟩
  refine hZ.countable.mono fun ξ hξ => ?_
  by_contra hne
  refine hξ fun u v => ?_
  obtain ⟨j, hj, hjS⟩ := exists_directions hne ξ
  refine ⟨Function.extend j id 0, le_of_frequently hf fun l => ?_⟩
  obtain ⟨⟨hjl, hE⟩, hξj⟩ := hjS l
  have h2 : ¬ ∃ β, ∀ u, ζ (j l) u ≤ k (j l) → u ξ ≤ β := hE
  push Not at h2
  obtain ⟨u', hu', hlt⟩ := h2 (k (j l))
  have ha : Adj (pt s ⟨ξ, Function.extend j id 0, u, v⟩)
      (pt (j l :: s) ⟨x (j l), m (j l) u', u', 0⟩) := ⟨rfl, hξj⟩
  exact ⟨ed _ _, ⟨ha, Or.inl ⟨rfl, (extend_nat hj l).ge⟩⟩,
    (hζ _ hjl u' (ed _ _) ⟨ha, Or.inr ⟨rfl, hu'.trans hlt.le⟩⟩).le⟩

/-- Values pass from a successor of a node to points of the second kind. -/
theorem exists_yp {f : Pt → ℝ} (hf : Continuous f) {r r' : ℝ} (hr : r' < r) {s : List Lim}
    {j : Lim} (h : Good f r (j :: s)) : ∃ γ ∈ range (lad j).point, ∃ T : Set Ord1,
      ¬ T.Countable ∧ ∀ m : Ord1 → ℕ, (∀ l, ∃ ξ ∈ T, l ≤ m ξ) → r' ≤ f (ve (yp s γ m)) := by
  classical
  let G : Set Ord1 := {ξ | ∀ u v, ∃ m, r ≤ f (ve (pt (j :: s) ⟨ξ, m, u, v⟩))}
  have hG : ¬ G.Countable := fun hG =>
    not_countable_univ ((hG.union h).mono fun ξ _ => em (ξ ∈ G))
  have h1 : ∀ ξ ∈ G, ∀ v, ∃ m ζ, ∀ z ∈ N ζ (pt (j :: s) ⟨ξ, m, 0, v⟩), r' < f z :=
    fun ξ hξ v => by
      obtain ⟨m, hm⟩ := hξ 0 v
      exact ⟨m, exists_nhd hf (hr.trans_le hm)⟩
  choose! m ζ hζ using h1
  choose k hk using fun ξ => exists_finite_exceptions (ζ ξ)
  have h2 : ∀ ξ, ∃ γ ∈ range (lad j).point, ∀ β, ∃ v, ζ ξ v ≤ k ξ ∧ β < v γ := fun ξ => by
    obtain ⟨γ, hγ, hγ'⟩ :=
      ((infinite_range_of_injective (lad j).strictMono.injective).sdiff (hk ξ)).nonempty
    refine ⟨γ, hγ, ?_⟩
    rw [mem_ofPred_eq] at hγ'
    push Not at hγ'
    exact hγ'
  choose γ hγ hv using h2
  obtain ⟨c, hc⟩ := exists_uncountable_fibre hG (g := γ)
    ((countable_range (lad j).point).mono (by
      rintro _ ⟨ξ, -, rfl⟩
      exact hγ ξ))
  obtain ⟨ξ₀, hξ₀⟩ : {ξ ∈ G | γ ξ = c}.Nonempty := by
    rw [← ne_empty_iff_nonempty]
    intro h
    exact hc (h ▸ countable_empty)
  refine ⟨c, hξ₀.2 ▸ hγ ξ₀, _, hc, fun n hn => le_of_frequently hf fun l => ?_⟩
  obtain ⟨ξ, ⟨hξ, hξc⟩, hl⟩ := hn l
  obtain ⟨v, hvk, hlt⟩ := hv ξ (k ξ)
  have ha : Adj (yp s c n) (pt (j :: s) ⟨ξ, m ξ v, 0, v⟩) := ⟨rfl, hξ₀.2 ▸ hγ ξ₀⟩
  exact ⟨ed _ _, ⟨ha, Or.inl ⟨rfl, hl⟩⟩,
    (hζ ξ hξ v (ed _ _) ⟨ha, Or.inr ⟨rfl, hvk.trans (hξc ▸ hlt.le)⟩⟩).le⟩

/-- Values at the empty sequence pass to the points `ap l`. -/
theorem exists_ap {f : Pt → ℝ} (hf : Continuous f) {r : ℝ} (hr : 0 < r) (h : Good f r []) :
    ∃ l, f (ve (ap l)) ≠ 0 := by
  classical
  by_contra hne
  push Not at hne
  have h1 : ∀ l, ∃ t, ∀ z ∈ N t (ap l), f z < r / 2 := fun l =>
    (isOpen_iff.1 (isOpen_Iio.preimage hf)).1 _
      (show f (ve (ap l)) < r / 2 by rw [hne l]; exact half_pos hr)
  choose t ht using h1
  obtain ⟨ξ, hξ⟩ : ∃ ξ, ξ ∉ {ξ : Ord1 | ¬ ∀ u v, ∃ m, r ≤ f (ve (pt [] ⟨ξ, m, u, v⟩))} := by
    by_contra hall
    rw [not_exists] at hall
    exact not_countable_univ (Countable.mono (fun ξ _ => not_not.1 (hall ξ)) h)
  rw [mem_ofPred_eq, not_not] at hξ
  choose m hm using hξ (Function.extend ct t 0)
  choose ζ hζ using fun v => exists_nhd hf ((half_lt_self hr).trans_le (hm v))
  obtain ⟨k, hk⟩ := exists_finite_exceptions ζ
  obtain ⟨_, ⟨l, rfl⟩, hl⟩ := ((infinite_range_of_injective ct.injective).sdiff hk).nonempty
  rw [mem_ofPred_eq] at hl
  push Not at hl
  obtain ⟨v, hv, hlt⟩ := hl k
  have h2 := hζ v (ed (ap l) (pt [] _)) ⟨trivial, Or.inr ⟨rfl, hv.trans hlt.le⟩⟩
  have h3 := ht l (ed (ap l) (pt [] ⟨ξ, m v, Function.extend ct t 0, v⟩))
    ⟨trivial, Or.inl ⟨rfl, (ct.injective.extend_apply t 0 l).ge⟩⟩
  exact (h2.trans h3).false

/-! ### Point-countable families of cozero sets -/

/-- There is no point-countable family of cozero sets which covers exactly the complement of the
set of the points `ap l`. -/
theorem not_cover {K : Type} (f : K → Pt → ℝ) (hf : ∀ i, Continuous (f i))
    (hA : ∀ i l, f i (ve (ap l)) = 0)
    (hc : ∀ x, {i | 0 < f i x}.Countable)
    (h : ∀ x, (∀ l, x ≠ ve (ap l)) → ∃ i, 0 < f i x) : False := by
  classical
  let r : ℕ → ℝ := fun q => 1 / ((q : ℝ) + 1)
  have hr : ∀ q, 0 < r q := fun q => Nat.one_div_pos_of_nat
  let P : List Lim → Prop := fun s => ∃ i q, Good (f i) (r q) s
  have hgood : ∀ s i ρ, 0 < ρ → Good (f i) ρ s → P s := fun s i ρ hρ hs => by
    obtain ⟨q, hq⟩ := exists_nat_one_div_lt hρ
    exact ⟨i, q, hs.mono hq.le⟩
  have hstep : ∀ s, ¬ P s → ∃ j, ¬ P (j :: s) := by
    intro s hs
    by_contra hne
    push Not at hne
    choose i q hiq using hne
    choose γ hγ T hT hTf using fun j => exists_yp (hf (i j)) (half_lt_self (hr (q j))) (hiq j)
    obtain ⟨c, hc'⟩ := exists_fibre γ fun j => by
      obtain ⟨n, hn⟩ := hγ j
      rw [← hn]
      exact (lad j).below n
    let S : Set Lim := {j | γ j = c}
    have hcard : ∀ p : S × ℕ, #(S × ℕ) ≤ #(T p.1.val) := fun p => by
      have h1 : ℵ₀ < #(T p.1.val) := by
        rw [← not_le, mk_le_aleph0_iff]
        exact hT _
      calc #(S × ℕ) ≤ ℵ₁ * ℵ₀ := by
            rw [mk_prod, lift_id, lift_id, mk_nat]
            refine mul_le_mul_left ?_ _
            rw [← mk_ord1]
            exact (mk_subtype_le _).trans (mk_subtype_le _)
        _ = ℵ₁ := mul_aleph0_eq aleph0_lt_aleph_one.le
        _ ≤ _ := by
            rw [← succ_aleph0]
            exact Order.succ_le_of_lt h1
    obtain ⟨τ, hτ, hτT⟩ := TorontoStudy.distinct_choices (fun p : S × ℕ => T p.1.val) hcard
    let m : Ord1 → ℕ := Function.extend τ Prod.snd 0
    have hy : ∀ j ∈ S, 0 < f (i j) (ve (yp s c m)) := fun j hj => by
      refine (half_pos (hr (q j))).trans_le ?_
      have h0 : ∀ p, m (τ p) = p.2 := fun p => hτ.extend_apply _ _ _
      have h1 := hTf j m fun l => ⟨τ (⟨j, hj⟩, l), hτT (⟨j, hj⟩, l), (h0 (⟨j, hj⟩, l)).ge⟩
      rwa [show γ j = c from hj] at h1
    obtain ⟨⟨i₀, q₀⟩, hS'⟩ := exists_uncountable_fibre hc' (g := fun j => (i j, q j)) (by
      refine ((hc (ve (yp s c m))).prod (to_countable (Set.univ : Set ℕ))).mono ?_
      rintro _ ⟨j, hj, rfl⟩
      exact ⟨hy j hj, mem_univ _⟩)
    refine hs (hgood s i₀ _ (half_pos (hr q₀)) (good_of_uncountable (hf i₀)
      (half_lt_self (hr q₀)) hS' fun j hj => ?_))
    have h1 := Prod.mk.inj hj.2
    rw [← h1.1, ← h1.2]
    exact hiq j
  by_cases h1 : P []
  · obtain ⟨i, q, hiq⟩ := h1
    obtain ⟨l, hl⟩ := exists_ap (hf i) (hr q) hiq
    exact hl (hA i l)
  · obtain ⟨e, he⟩ := exists_branch h1 hstep
    obtain ⟨i, hi⟩ := h (en e) fun l => by simp
    obtain ⟨m, hm⟩ := (isOpen_iff.1 (isOpen_Ioi.preimage (hf i))).2 e
      (show f i (en e) / 2 < f i (en e) from half_lt_self hi)
    exact he m (hgood _ i _ (half_pos hi) (good_of_V (hf i) fun z hz => (mem_Ioi.1 (hm hz)).le))

/-- The space does not embed in a `Σ`-product of intervals. -/
theorem not_isEmbedding {κ : Type} (e : Pt → {f : κ → unitInterval // {i : κ | f i ≠ 0}.Countable})
    (he : IsEmbedding e) : False := by
  classical
  let a : ℕ → Pt := fun l => ve (ap l)
  let K₀ : Set κ := ⋃ l, {i | (e (a l)).val i ≠ 0}
  have hK₀ : K₀.Countable := countable_iUnion fun l => (e (a l)).property
  have hcoord : ∀ i, Continuous fun x => (e x).val i := fun i =>
    (continuous_apply i).comp (continuous_subtypeVal.comp he.continuous)
  have := hK₀.to_subtype
  let Φ : Pt → K₀ → unitInterval := fun x i => (e x).val i.val
  have hΦ : Continuous Φ := continuous_pi fun i => hcoord i.val
  let ext : (K₀ → unitInterval) → κ → unitInterval := fun w i =>
    if h : i ∈ K₀ then w ⟨i, h⟩ else 0
  have hext : Continuous ext := continuous_pi fun i => by
    by_cases h : i ∈ K₀
    · simpa [ext, h] using continuous_apply (⟨i, h⟩ : K₀)
    · simpa [ext, h] using continuous_const
  have hextΦ : ∀ x, (∀ i ∉ K₀, (e x).val i = 0) → ext (Φ x) = (e x).val := fun x hx => by
    ext i
    by_cases h : i ∈ K₀
    · simp [ext, h, Φ]
    · simp [ext, h, hx i h]
  have ha₀ : ∀ l, ∀ i ∉ K₀, (e (a l)).val i = 0 := fun l i hi => by
    by_contra h
    exact hi (mem_iUnion.2 ⟨l, h⟩)
  have hcl : ∀ x, x ∉ range a → (∀ i ∉ K₀, (e x).val i = 0) →
      Φ x ∉ closure (Φ '' range a) := by
    intro x hx hx₀ hmem
    have h1 : ext (Φ x) ∈ closure (ext '' (Φ '' range a)) :=
      image_closure_subset_closure_image hext (mem_image_of_mem ext hmem)
    rw [hextΦ x hx₀, image_image] at h1
    have h2 : IsEmbedding fun y => (e y).val := IsEmbedding.subtypeVal.comp he
    have h3 : (fun y => ext (Φ y)) '' range a = (fun y => (e y).val) '' range a := by
      refine image_congr ?_
      rintro _ ⟨l, rfl⟩
      exact hextΦ _ (ha₀ l)
    rw [h3] at h1
    have h4 : x ∈ closure (range a) := by
      rw [h2.isInducing.closure_eq_preimage_closure_image]
      exact h1
    rw [isClosed_ap.closure_eq] at h4
    exact hx h4
  let : MetricSpace (K₀ → unitInterval) := metrizableSpaceMetric _
  let 𝒮 : Set (Set (K₀ → unitInterval)) :=
    {B | B ∈ countableBasis (K₀ → unitInterval) ∧ Disjoint B (Φ '' range a)}
  let ℬ : Type := 𝒮
  have hℬ : Countable ℬ := by
    have h : 𝒮.Countable :=
      (countable_countableBasis (K₀ → unitInterval)).mono fun B hB => hB.1
    exact h.to_subtype
  have hBc : ∀ B : ℬ, IsClosed B.valᶜ := fun B =>
    (isOpen_of_mem_countableBasis B.property.1).isClosed_compl
  have hBa : ∀ (B : ℬ) l, Φ (a l) ∈ B.valᶜ := fun B l h =>
    disjoint_left.1 B.property.2 h (mem_image_of_mem Φ (mem_range_self l))
  let f : {i // i ∉ K₀} ⊕ ℬ → Pt → ℝ := fun c x =>
    c.elim (fun i => ((e x).val i.val : ℝ)) fun B => Metric.infDist (Φ x) B.valᶜ
  refine not_cover f ?_ ?_ ?_ ?_
  · rintro (i | B)
    · exact continuous_subtypeVal.comp (hcoord i.val)
    · exact (Metric.continuous_infDist_pt _).comp hΦ
  · rintro (i | B) l
    · change (((e (a l)).val i.val : unitInterval) : ℝ) = 0
      rw [ha₀ l i.val i.property]
      rfl
    · exact Metric.infDist_zero_of_mem (hBa B l)
  · intro x
    have h1 : (Sum.inl '' ((fun i : {i // i ∉ K₀} => i.val) ⁻¹' {i | (e x).val i ≠ 0}) ∪
        range (Sum.inr : ℬ → {i // i ∉ K₀} ⊕ ℬ)).Countable :=
      (((e x).property.preimage Subtype.val_injective).image _).union (countable_range _)
    refine h1.mono ?_
    rintro (i | B) h
    · refine Or.inl ⟨i, fun h0 => ?_, rfl⟩
      have h : (0 : ℝ) < ((e x).val i.val : unitInterval) := h
      rw [h0] at h
      exact lt_irrefl _ h
    · exact Or.inr ⟨B, rfl⟩
  · intro x hx
    by_cases h0 : ∀ i ∉ K₀, (e x).val i = 0
    · have h1 := hcl x (by
        rintro ⟨l, rfl⟩
        exact hx l rfl) h0
      obtain ⟨B, hB, hxB, hBsub⟩ :=
        (isBasis_countableBasis (K₀ → unitInterval)).exists_subset_of_mem_open
        (show Φ x ∈ (closure (Φ '' range a))ᶜ from h1) isClosed_closure.isOpen_compl
      let B' : ℬ := ⟨B, hB, disjoint_left.2 fun w hw hw' => hBsub hw (subset_closure hw')⟩
      exact ⟨Sum.inr B', ((hBc B').notMem_iff_infDist_pos ⟨_, hBa B' 0⟩).1 fun h => h hxB⟩
    · push Not at h0
      obtain ⟨i, hi, h0⟩ := h0
      exact ⟨Sum.inl ⟨i, hi⟩, lt_of_le_of_ne ((e x).val i).property.1 fun h =>
        h0 (Subtype.ext h.symm)⟩

/-- A Tychonoff space with a point-countable base need not embed in a `Σ`-product of
intervals. -/
theorem op0965 : ¬ PearlTopologyProceedings1.PearlP08TychonoffPcbEmbedsSigmaProductIntervals := by
  intro h
  obtain ⟨κ, e, he⟩ := h Pt inferInstance hasPointCountableBase
  exact not_isEmbedding e he

end TopologyByExample.OpenProblems.Resolved.LadderSpace
