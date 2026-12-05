import Engelking.Glossary.Ch3
import Engelking.Ch2.S2_4.I2_4_20
import Engelking.Ch3.S3_3.I3_3_28

open Set Topology

namespace Engelking

-- LOCAL DEF: the set `ℝ ∖ {1/2, 1/3, …}` of Example 2.4.20, used for `X₁ = Y₁` in 3.3.29.
-- It is defined only inside this example, so it is not in the glossary.
/-- Engelking 3.3.29 (local): the real numbers different from each `1/n` with `n ≥ 2`. -/
def ex3329Set : Set ℝ := {x : ℝ | ∀ n : ℕ, 2 ≤ n → x ≠ 1 / (n : ℝ)}

-- LOCAL DEF: the space `Y₁ = ℝ ∖ {1/2, 1/3, …}` with the subspace topology from `ℝ`.
/-- Engelking 3.3.29 (local): the subspace `ℝ ∖ {1/2, 1/3, …}` of the real line. -/
abbrev Ex3329Y1 : Type := ↥ex3329Set

/-! Helpers. The k-space property of `Y₁` comes from first countability: a set whose trace on
every compact set is closed is closed, because limits of sequences give compact sets. Then the
fold map from the disjoint sum of all non-empty compact subspaces is a locally compact cover.
The space `Y₂` is a quotient of `ℝ` (locally compact) and is Hausdorff. -/

/-- Helper: in a first countable space, a set whose trace on every compact set is closed is closed. -/
private lemma ex3329_isClosed_of_compact_traces {Y : Type} [TopologicalSpace Y]
    [FirstCountableTopology Y] (B : Set Y)
    (h : ∀ K : Set Y, IsCompact K → IsClosed (Subtype.val ⁻¹' B : Set ↥K)) : IsClosed B := by
  rw [← closure_subset_iff_isClosed]
  intro x hx
  obtain ⟨b, hbB, hb⟩ := mem_closure_iff_seq_limit.1 hx
  have hK : IsCompact (insert x (Set.range b)) := hb.isCompact_insert_range
  have hcl := h _ hK
  have hlim : Filter.Tendsto (fun n => (⟨b n, Or.inr ⟨n, rfl⟩⟩ : ↥(insert x (Set.range b))))
      Filter.atTop (nhds ⟨x, Or.inl rfl⟩) := by
    rw [tendsto_subtype_rng]
    exact hb
  exact hcl.mem_of_tendsto hlim (Filter.Eventually.of_forall fun n => hbB n)

/-- Helper: the inclusion of the summand indexed by `Z` into the sum `X̃`. -/
private def ex3329_incl (Y : Type) [TopologicalSpace Y] (Z : ↥(nonemptyCompactFamily Y)) :
    ↥Z.1 → Xtilde Y :=
  fun z => ⟨Z, z⟩

private lemma ex3329_incl_continuous (Y : Type) [TopologicalSpace Y]
    (Z : ↥(nonemptyCompactFamily Y)) : Continuous (ex3329_incl Y Z) :=
  @continuous_sigmaMk _ (fun Z : ↥(nonemptyCompactFamily Y) => ↥Z.1) _ Z

/-- Helper: the fold map `X̃ → Y` from the sum of the non-empty compact subspaces is locally
compact on its domain, since each summand is a compact open piece. -/
private lemma ex3329_isLocallyCompact_xtilde (Y : Type) [TopologicalSpace Y] [T2Space Y] :
    IsLocallyCompactSpace (Xtilde Y) := by
  rintro ⟨Z, z⟩
  have hZc : CompactSpace ↥Z.1 := (isCompactSpace_iff.1 Z.2.2).2
  have hU : IsOpen (Set.range (ex3329_incl Y Z)) := isOpen_range_sigmaMk
  have hUc : IsClosed (Set.range (ex3329_incl Y Z)) := isClosed_range_sigmaMk
  have hcpt : IsCompact (Set.range (ex3329_incl Y Z)) :=
    isCompact_range (ex3329_incl_continuous Y Z)
  refine ⟨Set.range (ex3329_incl Y Z), ⟨hU, z, rfl⟩, ?_⟩
  rw [hUc.closure_eq]
  exact isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hcpt⟩

/-- Helper: a first countable Hausdorff space is a k-space. The witness is the fold map
`X̃ → X`; it is a quotient because a set is closed as soon as its traces on compact sets are. -/
private lemma ex3329_isKSpace_of_firstCountable {Y : Type} [TopologicalSpace Y] [T2Space Y]
    [FirstCountableTopology Y] : IsKSpace Y := by
  refine ⟨inferInstance, Xtilde Y, inferInstance, Xtilde.fold Y, ex3329_isLocallyCompact_xtilde Y,
    ?_⟩
  refine isQuotientMapping_iff.2 ⟨Xtilde.continuous_fold Y, ⟨?_, ?_⟩⟩
  · refine Topology.IsCoinducing.of_isClosed_preimage_iff_isClosed fun F =>
      ⟨fun hF => ?_, fun hF => hF.preimage (Xtilde.continuous_fold Y)⟩
    refine ex3329_isClosed_of_compact_traces F fun K hK => ?_
    rcases K.eq_empty_or_nonempty with rfl | hne
    · have : IsEmpty ↥(∅ : Set Y) := Set.isEmpty_coe_sort.2 rfl
      rw [Set.eq_empty_of_isEmpty (Subtype.val ⁻¹' F : Set ↥(∅ : Set Y))]
      exact isClosed_empty
    · have hmem : K ∈ nonemptyCompactFamily Y :=
        ⟨hne, isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 hK⟩⟩
      exact hF.preimage (ex3329_incl_continuous Y ⟨K, hmem⟩)
  · intro y
    refine ⟨⟨⟨{y}, Set.singleton_nonempty y,
      isCompactSpace_iff.2 ⟨inferInstance, isCompact_iff_compactSpace.1 isCompact_singleton⟩⟩,
      ⟨y, rfl⟩⟩, rfl⟩

/-- Helper: the set `N` of positive integers is closed in `ℝ` (a closed image of a discrete set). -/
private lemma ex3329_isClosed_posIntegers : IsClosed posIntegers := by
  have h : posIntegers = (Nat.cast : ℕ → ℝ) '' {n : ℕ | 0 < n} := by
    ext x
    constructor
    · rintro ⟨n, hn, rfl⟩
      exact ⟨n, hn, rfl⟩
    · rintro ⟨n, hn, rfl⟩
      exact ⟨n, hn, rfl⟩
  rw [h]
  exact Nat.isClosedEmbedding_coe_real.isClosedMap _ (isClosed_discrete _)

private lemma ex3329_f_of_mem {x : ℝ} (h : x ∈ posIntegers) : example1417Map x = none := by
  simp [example1417Map, h]
  rfl

private lemma ex3329_f_not_mem {x : ℝ} (h : x ∉ posIntegers) :
    example1417Map x = some ⟨x, h⟩ := by
  simp [example1417Map, h]
  rfl

/-- Helper: if `f x = f y` then `x = y`, or both `x` and `y` are positive integers. -/
private lemma ex3329_f_eq_imp {x y : ℝ} (h : example1417Map x = example1417Map y) :
    x = y ∨ (x ∈ posIntegers ∧ y ∈ posIntegers) := by
  by_cases hx : x ∈ posIntegers <;> by_cases hy : y ∈ posIntegers
  · exact Or.inr ⟨hx, hy⟩
  · rw [ex3329_f_of_mem hx, ex3329_f_not_mem hy] at h
    exact absurd h (by simp)
  · rw [ex3329_f_not_mem hx, ex3329_f_of_mem hy] at h
    exact absurd h (by simp)
  · rw [ex3329_f_not_mem hx, ex3329_f_not_mem hy] at h
    exact Or.inl (congrArg Subtype.val (Option.some_injective _ h))

/-- Helper: a set containing `N` is saturated for `f`. -/
private lemma ex3329_sat_of_contains {O : Set ℝ} (hO : posIntegers ⊆ O) (s t : ℝ)
    (h : example1417Map s = example1417Map t) : s ∈ O ↔ t ∈ O := by
  rcases ex3329_f_eq_imp h with rfl | ⟨hs, ht⟩
  · exact Iff.rfl
  · exact ⟨fun _ => hO ht, fun _ => hO hs⟩

/-- Helper: a set disjoint from `N` is saturated for `f`. -/
private lemma ex3329_sat_of_not_mem {W : Set ℝ} (hW : ∀ t ∈ W, t ∉ posIntegers) (s t : ℝ)
    (h : example1417Map s = example1417Map t) : s ∈ W ↔ t ∈ W := by
  have key : ∀ a b : ℝ, example1417Map a = example1417Map b → a ∈ W → b ∈ W := by
    intro a b hab haW
    rcases ex3329_f_eq_imp hab with rfl | ⟨ha, _⟩
    · exact haW
    · exact absurd ha (hW a haW)
  exact ⟨key s t h, key t s h.symm⟩

/-- Helper: the image of an open saturated set is open in `Y₂`. -/
private lemma ex3329_isOpen_image_of_sat {A : Set ℝ} (hA : IsOpen A)
    (hsat : ∀ s t : ℝ, example1417Map s = example1417Map t → (s ∈ A ↔ t ∈ A)) :
    IsOpen (example1417Map '' A) := by
  refine isOpen_coinduced.2 ?_
  have hpre : example1417Map ⁻¹' (example1417Map '' A) = A := by
    ext t
    constructor
    · rintro ⟨s, hs, hst⟩
      exact (hsat s t hst).1 hs
    · intro ht
      exact ⟨t, ht, rfl⟩
  rw [hpre]
  exact hA

/-- Helper: images of disjoint saturated sets are disjoint. -/
private lemma ex3329_disjoint_image_of_sat {A B : Set ℝ}
    (hB : ∀ s t : ℝ, example1417Map s = example1417Map t → (s ∈ B ↔ t ∈ B))
    (hAB : Disjoint A B) : Disjoint (example1417Map '' A) (example1417Map '' B) := by
  rw [Set.disjoint_left]
  rintro y ⟨s, hs, rfl⟩ ⟨t, ht, hst⟩
  exact Set.disjoint_left.1 hAB hs ((hB s t hst.symm).2 ht)

/-- Helper: a point outside `N` has an open neighbourhood `V` and an open set `O ⊇ N` with
`O ∩ V = ∅` and `V ∩ N = ∅`. -/
private lemma ex3329_exists_sep_point {x : ℝ} (hx : x ∉ posIntegers) :
    ∃ V O : Set ℝ, IsOpen V ∧ IsOpen O ∧ x ∈ V ∧ posIntegers ⊆ O ∧ Disjoint O V ∧
      ∀ t ∈ V, t ∉ posIntegers := by
  obtain ⟨ε, hε, hball⟩ :=
    Metric.isOpen_iff.1 (ex3329_isClosed_posIntegers.isOpen_compl) x (show x ∈ posIntegers ᶜ from hx)
  refine ⟨Metric.ball x (ε / 2), (Metric.closedBall x (ε / 2))ᶜ, Metric.isOpen_ball,
    Metric.isClosed_closedBall.isOpen_compl, Metric.mem_ball_self (by linarith), ?_, ?_, ?_⟩
  · intro n hn hc
    exact hball (Metric.closedBall_subset_ball (by linarith) hc) hn
  · rw [Set.disjoint_left]
    intro t ht1 ht2
    exact ht1 (Metric.ball_subset_closedBall ht2)
  · intro t ht
    exact hball (Metric.ball_subset_ball (by linarith) ht)

/-- Helper: `none` (the point `y₀`) and a point `y` of `ℝ ∖ N` are separated in `Y₂`. -/
private lemma ex3329_t2_none_some (y : {x : ℝ // x ∉ posIntegers}) :
    ∃ U V : Set Example1417Space, IsOpen U ∧ IsOpen V ∧ (none : Example1417Space) ∈ U ∧
      some y ∈ V ∧ Disjoint U V := by
  obtain ⟨V, O, hV, hO, hyV, hON, hdisj, hVN⟩ := ex3329_exists_sep_point y.2
  have h1 : (1 : ℝ) ∈ posIntegers := ⟨1, Nat.one_pos, by norm_num⟩
  refine ⟨example1417Map '' O, example1417Map '' V, ?_, ?_, ?_, ?_, ?_⟩
  · exact ex3329_isOpen_image_of_sat hO (ex3329_sat_of_contains hON)
  · exact ex3329_isOpen_image_of_sat hV (ex3329_sat_of_not_mem hVN)
  · exact ⟨1, hON h1, ex3329_f_of_mem h1⟩
  · exact ⟨y.1, hyV, ex3329_f_not_mem y.2⟩
  · exact ex3329_disjoint_image_of_sat (ex3329_sat_of_not_mem hVN) hdisj

/-- Helper: `Y₂` is a Hausdorff space. -/
private lemma ex3329_t2_example1417Space : T2Space Example1417Space := by
  refine ⟨fun a b hab => ?_⟩
  rcases a with _ | ⟨x, hx⟩ <;> rcases b with _ | ⟨y, hy⟩
  · exact absurd rfl hab
  · obtain ⟨U, V, hU, hV, hbU, hbV, hd⟩ := ex3329_t2_none_some ⟨y, hy⟩
    exact ⟨U, V, hU, hV, hbU, hbV, hd⟩
  · obtain ⟨U, V, hU, hV, haU, hbV, hd⟩ := ex3329_t2_none_some ⟨x, hx⟩
    exact ⟨V, U, hV, hU, hbV, haU, hd.symm⟩
  · have hxy : x ≠ y := fun h => hab (by subst h; rfl)
    obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := t2_separation hxy
    have hNc : IsOpen (posIntegers ᶜ) := ex3329_isClosed_posIntegers.isOpen_compl
    refine ⟨example1417Map '' (u ∩ posIntegers ᶜ), example1417Map '' (v ∩ posIntegers ᶜ),
      ex3329_isOpen_image_of_sat (hu.inter hNc) (ex3329_sat_of_not_mem fun t ht => ht.2),
      ex3329_isOpen_image_of_sat (hv.inter hNc) (ex3329_sat_of_not_mem fun t ht => ht.2),
      ?_, ?_, ?_⟩
    · exact ⟨x, ⟨hxu, hx⟩, ex3329_f_not_mem hx⟩
    · exact ⟨y, ⟨hyv, hy⟩, ex3329_f_not_mem hy⟩
    · exact ex3329_disjoint_image_of_sat (ex3329_sat_of_not_mem fun t ht => ht.2)
        (huv.mono Set.inter_subset_left Set.inter_subset_left)

/-- Helper: the map of Example 1.4.17 is a quotient mapping (its topology is coinduced). -/
private lemma ex3329_isQuotientMapping_example1417Map : IsQuotientMapping example1417Map := by
  refine isQuotientMapping_iff.2 ⟨continuous_coinduced_rng, ⟨⟨rfl⟩, ?_⟩⟩
  intro b
  rcases b with _ | ⟨x, hx⟩
  · exact ⟨1, ex3329_f_of_mem ⟨1, Nat.one_pos, by norm_num⟩⟩
  · exact ⟨x, ex3329_f_not_mem hx⟩

/-- Engelking 3.3.29: the space `Y₁ = ℝ ∖ {1/2, 1/3, …}` is a k-space. -/
theorem isKSpace_ex3329Y1 : IsKSpace Ex3329Y1 :=
  ex3329_isKSpace_of_firstCountable

/-- Engelking 3.3.29: the quotient space `Y₂` (the real line with the positive integers identified
to a point, Example 1.4.17) is a k-space. -/
theorem isKSpace_example1417Space : IsKSpace Example1417Space := by
  refine ⟨ex3329_t2_example1417Space, ℝ, inferInstance, example1417Map, ?_,
    ex3329_isQuotientMapping_example1417Map⟩
  exact isLocallyCompactSpace_iff_locallyCompactSpace.2 inferInstance

/-- Engelking 3.3.29 (recalling 2.4.20): the product `f = id × f₂ : Y₁ × ℝ → Y₁ × Y₂` of the identity
of `Y₁` and the natural map of `ℝ` onto `Y₂` is not a quotient mapping. -/
theorem not_isQuotientMapping_ex3329Y1_prod_map :
    ¬ IsQuotientMapping
      (Prod.map (id : Ex3329Y1 → Ex3329Y1) example1417Map :
        Ex3329Y1 × ℝ → Ex3329Y1 × Example1417Space) :=
  not_isQuotientMapping_ex2420Map

/-- Engelking 3.3.29: the Cartesian product `Y₁ × Y₂` is not a k-space, although both factors are. -/
theorem not_isKSpace_ex3329Y1_prod_example1417Space :
    ¬ IsKSpace (Ex3329Y1 × Example1417Space) := by
  intro hk
  have hf₁ : IsQuotientMapping (id : Ex3329Y1 → Ex3329Y1) :=
    isQuotientMapping_iff.2 ⟨continuous_id, IsQuotientMap.id⟩
  have hf₂ : IsQuotientMapping example1417Map := ex3329_isQuotientMapping_example1417Map
  exact not_isQuotientMapping_ex3329Y1_prod_map
    (isQuotientMapping_prodMap_of_isKSpace hf₁ hf₂ isKSpace_ex3329Y1 hk)

end Engelking
