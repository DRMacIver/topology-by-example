/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.SparseTwin062
public import TopologyByExample.OpenProblems.Resolved.RetractionSystem

/-!
# Hereditary `σ`-metacompactness of function spaces over systems of retractions

Let `T` be a space with a system of retractions `r ξ`, `ξ < ω₁`, a compatible countable family of
subsets as in a Lindelöf `Σ`-space, and countably many invariant compact sets whose union is dense.
If each member `f` of `C_p(T)` satisfies `f ∘ r ξ = f` for some `ξ`, then every subspace of
`C_p(T)` is `σ`-metacompact.

For an invariant compact set `K` and a number `ε > 0` there are only finitely many `a < ω₁` for
which `f ∘ r (a + 1)` and `f ∘ r a` differ by more than `ε` at a point of `K`. This gives countably
many point-finite families of open sets, indexed by `a`. On the other hand, each neighbourhood of
`f` contains a set to which `f` belongs from a countable family attached to `a + 1`, for some `a`
with `f ∘ r (a + 1) ≠ f ∘ r a`, unless `f` is constant on the fibres of `r 0`. The sets consist of
the functions with values in given rational intervals on sets of the form
`{t ∈ N | r (a + 1) t ∈ Q}`, where `N` belongs to the countable family of subsets of `T` and `Q` to
a countable network of the image of `r (a + 1)`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace Function Order

public section

namespace TopologyByExample.OpenProblems.Resolved.RetractionSystem

/-- A space is hereditarily `σ`-metacompact if each neighbourhood of a point `f` contains a set to
which `f` belongs either from a countable family or from one of countably many families indexed by
`a < ω₁`, where `f` also belongs to a member with index `a` of a point-finite open family. -/
theorem sigmaMetacompact_of_layers {E I J ι : Type} [TopologicalSpace E] [Countable I] [Countable J]
    (D : J → ι → Set E) (hD : ∀ j a, IsOpen (D j a)) (hDf : ∀ j f, {a | f ∈ D j a}.Finite)
    (O : I → ι → Set E) (O₀ : I → Set E)
    (h : ∀ f U, IsOpen U → f ∈ U → (∃ i, f ∈ O₀ i ∧ O₀ i ⊆ U) ∨
      ∃ i a j, f ∈ O i a ∧ O i a ⊆ U ∧ f ∈ D j a) (S : Set E) : SigmaMetacompact S := by
  classical
  intro U hU hUS
  let good (P : Set E) (G : Set E) : Prop :=
    IsOpen G ∧ P ⊆ G ∧ ∃ V ∈ U, (Subtype.val ⁻¹' G : Set S) ⊆ V
  let G (P : Set E) : Set E := if h : ∃ G, good P G then h.choose else ∅
  have hG {P : Set E} (h : ∃ G, good P G) : good P (G P) := by
    simp only [G, h, ↓reduceDIte]
    exact h.choose_spec
  let W : I ⊕ I × J → Set (Set S) := Sum.elim
    (fun i ↦ {V | (∃ G, good (O₀ i) G) ∧ V = Subtype.val ⁻¹' G (O₀ i)})
    (fun q ↦ {V | ∃ a, (∃ G, good (O q.1 a) G) ∧ V = Subtype.val ⁻¹' (G (O q.1 a) ∩ D q.2 a)})
  have hWo (q) : ∀ V ∈ W q, IsOpen V ∧ ∃ V' ∈ U, V ⊆ V' := by
    rcases q with i | q
    · rintro _ ⟨h, rfl⟩
      obtain ⟨h1, -, V', hV', h2⟩ := hG h
      exact ⟨h1.preimage continuous_subtypeVal, V', hV', h2⟩
    · rintro _ ⟨a, h, rfl⟩
      obtain ⟨h1, -, V', hV', h2⟩ := hG h
      exact ⟨(h1.inter (hD _ _)).preimage continuous_subtypeVal, V', hV',
        (preimage_mono inter_subset_left).trans h2⟩
  have hWf (q) (x : S) : {V ∈ W q | x ∈ V}.Finite := by
    rcases q with i | q
    · exact (finite_singleton (Subtype.val ⁻¹' G (O₀ i))).subset fun V hV ↦ hV.1.2
    · refine ((hDf q.2 x.val).image fun a ↦ Subtype.val ⁻¹' (G (O q.1 a) ∩ D q.2 a)).subset ?_
      rintro _ ⟨⟨a, -, rfl⟩, hx⟩
      exact mem_image_of_mem _ hx.2
  have hWc (x : S) : ∃ q, ∃ V ∈ W q, x ∈ V := by
    obtain ⟨V, hV, hxV⟩ := mem_sUnion.mp (hUS ▸ mem_univ x)
    obtain ⟨V', hV', rfl⟩ := isOpen_induced_iff.mp (hU V hV)
    rcases h x.val V' hV' hxV with ⟨i, hi, hiV⟩ | ⟨i, a, j, hi, hiV, hj⟩
    · have hg : ∃ G, good (O₀ i) G := ⟨V', hV', hiV, _, hV, Subset.rfl⟩
      exact ⟨.inl i, _, ⟨hg, rfl⟩, (hG hg).2.1 hi⟩
    · have hg : ∃ G, good (O i a) G := ⟨V', hV', hiV, _, hV, Subset.rfl⟩
      exact ⟨.inr (i, j), _, ⟨a, hg, rfl⟩, (hG hg).2.1 hi, hj⟩
  let _ : Encodable (I ⊕ I × J) := Encodable.ofCountable _
  refine ⟨fun n ↦ {V | ∃ q, Encodable.encode q = n ∧ V ∈ W q}, fun n ↦ ⟨?_, fun x ↦ ?_⟩, ?_⟩
  · rintro V ⟨q, -, hV⟩
    exact hWo q V hV
  · by_cases hn : ∃ q : I ⊕ I × J, Encodable.encode q = n
    · obtain ⟨q, rfl⟩ := hn
      refine (hWf q x).subset ?_
      rintro V ⟨⟨q', hq', hV⟩, hx⟩
      exact ⟨Encodable.encode_injective hq' ▸ hV, hx⟩
    · refine finite_empty.subset ?_
      rintro V ⟨⟨q, hq, -⟩, -⟩
      exact hn ⟨q, hq⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨q, V, hV, hx⟩ := hWc x
    exact mem_iUnion.mpr ⟨_, V, ⟨q, rfl, hV⟩, hx⟩

variable {T : Type} [TopologicalSpace T]

/-- Invariant compact sets with a dense union. -/
structure IsDenseFamily {J : Type} (r : OmegaOne → T → T) (K : J → Set T) : Prop where
  /-- The sets are compact. -/
  isCompact : ∀ j, IsCompact (K j)
  /-- The sets are invariant. -/
  invariant : ∀ j ξ, MapsTo (r ξ) (K j) (K j)
  /-- The union is dense. -/
  dense : Dense (⋃ j, K j)

/-- Basic neighbourhoods in the function space. -/
theorem exists_basic (f : CpSpace T) {U : Set (CpSpace T)} (hU : IsOpen U) (hf : f ∈ U) :
    ∃ (s : Finset T) (ε : ℝ), 0 < ε ∧
      ∀ g : CpSpace T, (∀ z ∈ s, |g.val z - f.val z| < ε) → g ∈ U := by
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hU
  obtain ⟨s, u, hu, hsW⟩ := isOpen_pi_iff.mp hW f.val hf
  have h : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ z ∈ s, Metric.ball (f.val z) ε ⊆ u z := by
    refine (Finset.eventually_all s).mpr fun z hz ↦ ?_
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp (hu z hz).1 _ (hu z hz).2
    filter_upwards [Ioo_mem_nhdsGT hδ] with ε hε
    exact (Metric.ball_subset_ball hε.2.le).trans hball
  obtain ⟨ε, hε, hε0⟩ := (h.and self_mem_nhdsWithin).exists
  exact ⟨s, ε, hε0, fun g hg ↦ hsW fun z hz ↦ hε z hz (hg z hz)⟩

variable {r : OmegaOne → T → T}

/-- An invariant compact set admits only finitely many large jumps of a continuous function. -/
private theorem finite_jumps [T2Space T] (h : IsSystem r) {K : Set T} (hK : IsCompact K)
    (hKr : ∀ ξ, MapsTo (r ξ) K K) (f : CpSpace T) (hf : ∃ ξ, dual r h.continuous ξ f = f)
    {ε : ℝ} (hε : 0 < ε) :
    {a | ∃ z ∈ K, ε < |f.val (r (succ a) z) - f.val (r a z)|}.Finite := by
  set A := {a | ∃ z ∈ K, ε < |f.val (r (succ a) z) - f.val (r a z)|}
  by_contra hA
  have hex : {ξ | (A ∩ Iio ξ).Infinite}.Nonempty := by
    obtain ⟨ξ, hξ⟩ := hf
    refine ⟨ξ, ?_⟩
    have hsub : A ⊆ Iio ξ := by
      rintro a ⟨z, -, hz⟩
      by_contra ha
      have ha' : ξ ≤ a := not_lt.mp ha
      have h1 (b) (hb : ξ ≤ b) : f.val (r b z) = f.val (r ξ z) := by
        have h2 := congrFun (congrArg Subtype.val hξ) (r b z)
        change f.val (r ξ (r b z)) = f.val (r b z) at h2
        rw [← h2, h.comp_of_ge hb]
      rw [h1 _ (ha'.trans (le_succ a)), h1 a ha', sub_self, abs_zero] at hz
      exact hz.not_gt hε
    rw [mem_ofPred_eq, inter_eq_left.mpr hsub]
    exact hA
  obtain ⟨l, hl, hmin⟩ := wellFounded_lt.has_min _ hex
  have hlim : IsSuccLimit l := by
    refine ⟨fun hm ↦ hl ?_, fun b hb ↦ ?_⟩
    · refine finite_empty.subset fun a ha ↦ ?_
      exact absurd ha.2 (hm.not_lt)
    · refine hmin b (fun hfin ↦ hl ((hfin.insert b).subset fun a ha ↦ ?_)) hb.lt
      rcases (hb.le_of_lt ha.2).eq_or_lt with rfl | hab
      · exact mem_insert _ _
      · exact mem_insert_of_mem _ ⟨ha.1, hab⟩
  obtain ⟨η, hη, hu⟩ := h.uniform hK hKr f.property hlim (half_pos hε)
  have hfin : (A ∩ Iio η).Finite := not_not.mp fun hn ↦ hmin η hn hη
  obtain ⟨a, ha, ha'⟩ := hl.exists_notMem_finite hfin
  obtain ⟨z, hz, hza⟩ := ha.1
  have hηa : η ≤ a := not_lt.mp fun hlt ↦ ha' ⟨ha.1, hlt⟩
  have h1 := hu a hηa ha.2 z hz
  have h2 := hu (succ a) (hηa.trans (le_succ a)) (hlim.succ_lt ha.2) z hz
  have h3 := abs_sub_le (f.val (r (succ a) z)) (f.val (r l z)) (f.val (r a z))
  rw [abs_sub_comm (f.val (r l z))] at h3
  linarith

/-- The countable family of sets of functions attached to an index `ξ`. A set is given by finitely
many conditions, each of which restricts the values on a set of points `t` in a member of the
family `N` for which `r ξ t` belongs to a member of a network. -/
private def layer (r : OmegaOne → T → T) (N : ℕ → Set T) (Q : OmegaOne → ℕ → Set T)
    (c : Finset (ℕ × ℕ × ℚ × ℚ)) (ξ : OmegaOne) : Set (CpSpace T) :=
  {f | ∀ q ∈ c, ∀ t ∈ N q.1, r ξ t ∈ Q ξ q.2.1 → q.2.2.1 < f.val t ∧ f.val t < q.2.2.2}

/-- If a function changes little under `r ξ` on members of `N` containing given points, then it
belongs to a small set attached to `ξ`. -/
private theorem exists_layer {N : ℕ → Set T} {Q : OmegaOne → ℕ → Set T}
    (hQ : ∀ ξ t U, IsOpen U → r ξ t ∈ U → ∃ q, r ξ t ∈ Q ξ q ∧ ∀ s, r ξ s ∈ Q ξ q → r ξ s ∈ U)
    (f : CpSpace T) {s : Finset T} {ε : ℝ} (hε : 0 < ε) (ξ : OmegaOne)
    (hs : ∀ z ∈ s, ∃ i, z ∈ N i ∧ ∀ t ∈ N i, |f.val (r ξ t) - f.val t| < ε / 4) :
    ∃ c, f ∈ layer r N Q c ξ ∧ ∀ g ∈ layer r N Q c ξ, ∀ z ∈ s, |g.val z - f.val z| < ε := by
  classical
  have key (z : s) : ∃ q : ℕ × ℕ × ℚ × ℚ, z.val ∈ N q.1 ∧ r ξ z ∈ Q ξ q.2.1 ∧
      (∀ t ∈ N q.1, r ξ t ∈ Q ξ q.2.1 → q.2.2.1 < f.val t ∧ f.val t < q.2.2.2) ∧
      f.val z - ε < q.2.2.1 ∧ q.2.2.2 < f.val z + ε := by
    obtain ⟨i, hi, hit⟩ := hs z z.property
    obtain ⟨q, hq, hqU⟩ := hQ ξ z {t | |f.val t - f.val (r ξ z)| < ε / 4}
      (isOpen_lt (f.property.sub continuous_const).abs continuous_const)
      (by simpa using hε)
    obtain ⟨u, hu, hu'⟩ := exists_rat_btwn (show f.val z - ε < f.val z - 3 * ε / 4 by linarith)
    obtain ⟨v, hv, hv'⟩ := exists_rat_btwn (show f.val z + 3 * ε / 4 < f.val z + ε by linarith)
    refine ⟨(i, q, u, v), hi, hq, fun t ht htq ↦ ?_, hu, hv'⟩
    have h1 := abs_lt.mp (hit t ht)
    have h2 := abs_lt.mp (hit z hi)
    have h3 : |f.val (r ξ t) - f.val (r ξ z)| < ε / 4 := hqU t htq
    have h3 := abs_lt.mp h3
    exact ⟨by linarith [h1.1, h1.2, h2.1, h2.2, h3.1], by linarith [h1.1, h1.2, h2.1, h2.2, h3.2]⟩
  choose q hzN hzQ hqf hqu hqv using key
  refine ⟨Finset.univ.image q, fun p hp ↦ ?_, fun g hg z hz ↦ ?_⟩
  · obtain ⟨z, -, rfl⟩ := Finset.mem_image.mp hp
    exact hqf z
  · have h1 := hg (q ⟨z, hz⟩) (Finset.mem_image_of_mem _ (Finset.mem_univ _)) z (hzN _) (hzQ _)
    exact abs_lt.mpr ⟨by linarith [h1.1, hqu ⟨z, hz⟩], by linarith [h1.2, hqv ⟨z, hz⟩]⟩

/-- Below a limit at which a function is fixed there are indices as large as desired at which it
changes, unless it is fixed earlier. -/
private theorem exists_jump (h : IsSystem r) (f : CpSpace T) {l η : OmegaOne}
    (hl : dual r h.continuous l f = f) (hη : η < l) (hηf : dual r h.continuous η f ≠ f) :
    ∃ a, η ≤ a ∧ a < l ∧ dual r h.continuous (succ a) f ≠ dual r h.continuous a f := by
  by_contra! hn
  have := t2Space (T := T)
  have key (ξ) : η ≤ ξ → ξ ≤ l → dual r h.continuous ξ f = dual r h.continuous η f := by
    induction ξ using WellFoundedLT.induction with
    | ind ξ ih =>
      intro hηξ hξl
      rcases hηξ.eq_or_lt with rfl | hlt
      · rfl
      by_cases hlim : IsSuccLimit ξ
      · have := neBot_of_isSuccLimit hlim
        refine tendsto_nhds_unique (h.dual.tendsto ξ hlim f) (tendsto_const_nhds.congr' ?_)
        filter_upwards [Ioo_mem_nhdsLT hlt] with ζ hζ
        exact (ih ζ hζ.2 hζ.1.le (hζ.2.le.trans hξl)).symm
      · obtain ⟨b, hb⟩ : ∃ b, b ⋖ ξ := by
          by_contra! hb
          exact hlim ⟨fun hm ↦ hm.not_lt hlt, hb⟩
        have hηb := hb.le_of_lt hlt
        rw [← hb.succ_eq, hn b hηb (hb.lt.trans_le hξl), ih b hb.lt hηb (hb.le.trans hξl)]
  exact hηf ((key l hη.le le_rfl).symm.trans hl)

/-- **Hereditary `σ`-metacompactness.** -/
theorem hereditary [T2Space T] (h : IsSystem r) {N : ℕ → Set T} (hN : IsFamily r N) {J : Type}
    [Countable J] {K : J → Set T} (hK : IsDenseFamily r K)
    (hf : ∀ f, ∃ ξ, dual r h.continuous ξ f = f) (S : Set (CpSpace T)) : SigmaMetacompact S := by
  classical
  have hQ (ξ) : ∃ Q : ℕ → Set T, ∀ t U, IsOpen U → r ξ t ∈ U →
      ∃ q, r ξ t ∈ Q q ∧ ∀ s, r ξ s ∈ Q q → r ξ s ∈ U := by
    obtain ⟨P, hP, hn⟩ := h.network ξ
    obtain ⟨Q, hQ⟩ := (hP.insert ∅).exists_eq_range (insert_nonempty _ _)
    refine ⟨fun q ↦ Subtype.val '' Q q, fun t U hU ht ↦ ?_⟩
    obtain ⟨V, hV, htV, hVU⟩ := hn (Subtype.val ⁻¹' U) (hU.preimage continuous_subtypeVal)
      ⟨r ξ t, mem_range_self t⟩ ht
    obtain ⟨q, rfl⟩ := (hQ ▸ mem_insert_of_mem ∅ hV : V ∈ range Q)
    refine ⟨q, mem_image_of_mem _ htV, ?_⟩
    rintro s ⟨x, hx, hxs⟩
    exact hxs ▸ hVU hx
  choose Q hQ using hQ
  refine sigmaMetacompact_of_layers
    (fun (j : J × ℕ) a ↦ {f | ∃ z ∈ K j.1,
      1 / ((j.2 : ℝ) + 1) < |f.val (r (succ a) z) - f.val (r a z)|})
    (fun j a ↦ ?_) (fun j f ↦ finite_jumps h (hK.isCompact _) (hK.invariant _) f (hf f)
      Nat.one_div_pos_of_nat)
    (fun c a ↦ layer r N Q c (succ a)) (fun c ↦ layer r N Q c ⊥) (fun f U hU hfU ↦ ?_) S
  · have h1 : {f : CpSpace T | ∃ z ∈ K j.1,
        1 / ((j.2 : ℝ) + 1) < |f.val (r (succ a) z) - f.val (r a z)|} =
        ⋃ z ∈ K j.1, {f | 1 / ((j.2 : ℝ) + 1) < |f.val (r (succ a) z) - f.val (r a z)|} := by
      ext f
      simp
    rw [h1]
    exact isOpen_biUnion fun z _ ↦
      isOpen_lt continuous_const ((continuous_eval _).sub (continuous_eval _)).abs
  obtain ⟨s, ε, hε, hsU⟩ := exists_basic f hU hfU
  have hjump {a} (ha : dual r h.continuous (succ a) f ≠ dual r h.continuous a f) :
      ∃ j : J × ℕ, ∃ z ∈ K j.1,
        1 / ((j.2 : ℝ) + 1) < |f.val (r (succ a) z) - f.val (r a z)| := by
    obtain ⟨t, ht⟩ : ∃ t, f.val (r (succ a) t) ≠ f.val (r a t) := by
      by_contra! hn
      exact ha (Subtype.ext (funext hn))
    obtain ⟨z, hz, hzK⟩ := hK.dense.inter_open_nonempty
      {t | f.val (r (succ a) t) ≠ f.val (r a t)}
      (isOpen_ne_fun (f.property.comp (h.continuous _)) (f.property.comp (h.continuous _))) ⟨t, ht⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hzK
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.mpr (sub_ne_zero.mpr hz))
    exact ⟨(j, n), z, hj, hn⟩
  have hfix {ξ} (hξ : dual r h.continuous ξ f = f) (z : T) :
      ∃ i, z ∈ N i ∧ ∀ t ∈ N i, |f.val (r ξ t) - f.val t| < ε / 4 := by
    obtain ⟨C, -, -, -, hC⟩ := hN.exists_compact z
    obtain ⟨i, hi, -⟩ := hC univ isOpen_univ (subset_univ _)
    refine ⟨i, hi, fun t _ ↦ ?_⟩
    have h1 : f.val (r ξ t) = f.val t := congrFun (congrArg Subtype.val hξ) t
    rw [h1, sub_self, abs_zero]
    positivity
  obtain ⟨l, hl, hmin⟩ := wellFounded_lt.has_min {ξ | dual r h.continuous ξ f = f} (hf f)
  by_cases hbot : l = ⊥
  · obtain ⟨c, hc, hcU⟩ := exists_layer hQ f hε ⊥ fun z _ ↦ hfix (hbot ▸ hl) z
    exact .inl ⟨c, hc, fun g hg ↦ hsU g (hcU g hg)⟩
  refine .inr ?_
  by_cases hlim : IsSuccLimit l
  · choose C hC hzC hCr hCN using hN.exists_compact
    choose η hη hηu using fun z ↦ h.uniform (hC z) (hCr z) f.property hlim
      (show 0 < ε / 4 by positivity)
    have hsup : s.sup η < l := (Finset.sup_lt_iff (bot_lt_iff_ne_bot.mpr hbot)).mpr fun z _ ↦ hη z
    obtain ⟨a, ha, hal, haj⟩ := exists_jump h f hl hsup (hmin _ · hsup)
    obtain ⟨j, hj⟩ := hjump haj
    obtain ⟨c, hc, hcU⟩ := exists_layer (N := N) hQ f (s := s) hε (succ a) fun z hz ↦ by
      obtain ⟨i, hi, hiU⟩ := hCN z {t | |f.val (r (succ a) t) - f.val t| < ε / 4}
        (isOpen_lt ((f.property.comp (h.continuous _)).sub f.property).abs continuous_const)
        fun t ht ↦ by
          have h1 := hηu z (succ a) ((Finset.le_sup hz).trans (ha.trans (le_succ a)))
            (hlim.succ_lt hal) t ht
          have h2 : f.val (r l t) = f.val t := congrFun (congrArg Subtype.val hl) t
          rwa [h2] at h1
      exact ⟨i, hi, hiU⟩
    exact ⟨c, a, j, hc, fun g hg ↦ hsU g (hcU g hg), hj⟩
  · obtain ⟨a, ha⟩ : ∃ a, a ⋖ l := by
      by_contra! hb
      exact hlim ⟨fun hm ↦ hbot hm.eq_bot, hb⟩
    have hsucc := ha.succ_eq
    obtain ⟨j, hj⟩ := hjump (a := a) fun h' ↦ hmin a (h'.symm.trans (hsucc ▸ hl)) ha.lt
    obtain ⟨c, hc, hcU⟩ := exists_layer hQ f hε (succ a) fun z _ ↦ hfix (hsucc ▸ hl) z
    exact ⟨c, a, j, hc, fun g hg ↦ hsU g (hcU g hg), hj⟩

end TopologyByExample.OpenProblems.Resolved.RetractionSystem
