/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module


public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# A quotient image of a metric space with few pieces but no locally separable model

There is a Hausdorff space `X`, the image of a metric space under a quotient map with fibres of at
most two points, which is a union of two separable metrizable subspaces, so that all its subspaces
are separable and Lindelöf, but which is not a quotient `s`-image of a locally separable metric
space. This answers Question 4.7 in the survey of S. Lin and J. Zhang on point-countable covers.

The points of `X` are the finite and the infinite sequences of real numbers. The infinite sequences
form a closed copy of the product `ℝ^ω`, the sequences of length `k` form an open copy of `ℝ^k`,
and a neighbourhood of an infinite sequence `b` contains all finite sequences that extend one of
its initial segments. If `X` were a quotient `s`-image of a sum of separable metric spaces, a Baire
category argument on the infinite sequences, with the metric of the first difference, would give a
finite sequence `s` and one summand that contains, for uncountably many reals `a`, finite sequences
converging to a branch through `s⌢a`. For two such reals the sequences would have to be the same.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.SequenceQuotient

open SpmAndArxivSurveys

/-! ### The space -/

/-- The finite sequences of reals. -/
private abbrev Y : Type := Σ k : ℕ, Fin k → ℝ

/-- The infinite sequences of reals. -/
private abbrev L : Type := ℕ → ℝ

/-- The finite and infinite sequences. -/
private abbrev Pt : Type := Y ⊕ L

/-- The finite sequence `y` extends the first `m` terms of `b`. -/
private def Pre (b : L) (m : ℕ) (y : Y) : Prop :=
  m ≤ y.1 ∧ ∀ j : Fin y.1, j.val < m → y.2 j = b j

private theorem Pre.mono {b : L} {m n : ℕ} {y : Y} (h : Pre b n y) (hmn : m ≤ n) : Pre b m y :=
  ⟨hmn.trans h.1, fun j hj ↦ h.2 j (hj.trans_le hmn)⟩

/-- The sequence of terms, continued by `none`. -/
private def code : Pt → ℕ → Option ℝ
  | Sum.inl y, i => if h : i < y.1 then some (y.2 ⟨i, h⟩) else none
  | Sum.inr b, i => some (b i)

private theorem code_injective : Function.Injective code := by
  have h1 (y : Y) (b : L) : code (Sum.inl y) ≠ code (Sum.inr b) := fun h ↦ by
    have := congrFun h y.1
    simp [code] at this
  rintro (⟨k, y⟩ | b) (⟨l, z⟩ | c) h
  · have hkl : k = l := by
      rcases lt_trichotomy k l with hl | hl | hl
      · have := congrFun h k
        simp [code, hl] at this
      · exact hl
      · have := congrFun h l
        simp [code, hl] at this
    subst hkl
    congr 2
    funext i
    have := congrFun h i
    simpa [code] using this
  · exact absurd h (h1 _ _)
  · exact absurd h.symm (h1 _ _)
  · congr 1
    funext i
    exact Option.some_injective _ (congrFun h i)

/-- The topology of the first difference. -/
@[instance_reducible]
private def treeTop : TopologicalSpace Pt :=
  TopologicalSpace.induced code (@Pi.topologicalSpace ℕ (fun _ ↦ Option ℝ) fun _ ↦ ⊥)

/-- The topology of the space: a set is open if it is open in the sum of the products and in the
topology of the first difference. -/
@[instance_reducible]
private def ptTop : TopologicalSpace Pt := instTopologicalSpaceSum ⊔ treeTop

private theorem isOpen_pt {U : Set Pt} : IsOpen[ptTop] U ↔ IsOpen U ∧ IsOpen[treeTop] U := Iff.rfl

private theorem treeTop_metrizable : @MetrizableSpace Pt treeTop := by
  let _ : TopologicalSpace (Option ℝ) := ⊥
  have : DiscreteTopology (Option ℝ) := ⟨rfl⟩
  let _ := treeTop
  exact (IsEmbedding.mk ⟨rfl⟩ code_injective : IsEmbedding code).metrizableSpace

/-- The points agreeing with `x` in the first `m` terms. -/
private def cyl (x : Pt) (m : ℕ) : Set Pt := {z | ∀ i < m, code z i = code x i}

private theorem isOpen_cyl (x : Pt) (m : ℕ) : IsOpen[treeTop] (cyl x m) := by
  let _ : TopologicalSpace (Option ℝ) := ⊥
  have : DiscreteTopology (Option ℝ) := ⟨rfl⟩
  let _ := treeTop
  have hc : Continuous code := continuous_induced_dom
  have : cyl x m = ⋂ i ∈ Finset.range m, {z | code z i = code x i} := by
    ext z
    simp [cyl]
  rw [this]
  exact isOpen_biInter_finset fun i _ ↦
    (isOpen_discrete {code x i}).preimage ((continuous_apply i).comp hc)

private theorem isOpen_tree {U : Set Pt} :
    IsOpen[treeTop] U ↔ ∀ x ∈ U, ∃ m, cyl x m ⊆ U := by
  constructor
  · let _ : TopologicalSpace (Option ℝ) := ⊥
    have : DiscreteTopology (Option ℝ) := ⟨rfl⟩
    rintro ⟨V, hV, rfl⟩ x hx
    obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.mp hV _ hx
    refine ⟨I.sup id + 1, fun z hz ↦ hI fun i hi ↦ ?_⟩
    rw [hz i (Nat.lt_succ_of_le (Finset.le_sup (f := id) hi))]
    exact (hu i hi).2
  · intro h
    choose! m hm using h
    let _ := treeTop
    refine isOpen_iff_forall_mem_open.mpr fun x hx ↦
      ⟨cyl x (m x), hm x hx, isOpen_cyl _ _, fun _ _ ↦ rfl⟩

private theorem mem_cyl_inl {b : L} {m : ℕ} {y : Y} :
    Sum.inl y ∈ cyl (Sum.inr b) m ↔ Pre b m y := by
  constructor
  · intro h
    have hm : m ≤ y.1 := by
      by_contra hlt
      have := h y.1 (not_le.mp hlt)
      simp [code] at this
    refine ⟨hm, fun j hj ↦ ?_⟩
    have := h j hj
    simpa [code] using this
  · intro h i hi
    have hi' := hi.trans_le h.1
    simp only [code, hi', dite_true]
    exact congrArg some (h.2 ⟨i, hi'⟩ hi)

private theorem mem_cyl_inr {b c : L} {m : ℕ} :
    Sum.inr c ∈ cyl (Sum.inr b) m ↔ ∀ i < m, c i = b i := by
  simp [cyl, code]

private theorem cyl_inl (y : Y) : cyl (Sum.inl y) (y.1 + 1) ⊆ {Sum.inl y} := by
  intro z hz
  refine code_injective (funext fun i ↦ ?_)
  rcases Nat.lt_or_ge i (y.1 + 1) with hi | hi
  · exact hz i hi
  have h1 : code (Sum.inl y) i = none := by simp [code, not_lt.mpr (Nat.le_of_succ_le hi)]
  have h2 := hz y.1 (Nat.lt_succ_self _)
  have h3 : code (Sum.inl y) y.1 = none := by simp [code]
  rw [h1]
  rw [h3] at h2
  rcases z with z | z
  · have h4 : z.1 ≤ y.1 := by
      by_contra hlt
      simp [code, not_le.mp hlt] at h2
    simp [code, not_lt.mpr (h4.trans (Nat.le_of_succ_le hi))]
  · simp [code] at h2

/-- A criterion for closed sets. -/
private theorem isClosed_of {C : Set Pt} (hk : ∀ k, {y : Fin k → ℝ | Sum.inl ⟨k, y⟩ ∈ C}.Finite)
    (hL : {b : L | Sum.inr b ∈ C}.Finite)
    (h : ∀ b : L, Sum.inr b ∉ C → ∃ m, ∀ y, Pre b m y → Sum.inl y ∉ C) :
    IsClosed[ptTop] C := by
  refine @IsClosed.mk _ ptTop _ (isOpen_pt.mpr ⟨?_, isOpen_tree.mpr ?_⟩)
  · refine isOpen_sum_iff.mpr ⟨isOpen_sigma_iff.mpr fun k ↦ (hk k).isClosed.isOpen_compl,
      hL.isClosed.isOpen_compl⟩
  · rintro (y | b) hx
    · refine ⟨y.1 + 1, fun z hz ↦ ?_⟩
      rw [show z = Sum.inl y from cyl_inl y hz]
      exact hx
    · obtain ⟨m, hm⟩ := h b hx
      have h2 (c : L) : ∃ i, Sum.inr c ∈ C → c i ≠ b i := by
        by_cases hc : Sum.inr c ∈ C
        · have : c ≠ b := fun h ↦ hx (h ▸ hc)
          obtain ⟨i, hi⟩ := Function.ne_iff.mp this
          exact ⟨i, fun _ ↦ hi⟩
        · exact ⟨0, fun h ↦ absurd h hc⟩
      choose i hi using h2
      refine ⟨max m (hL.toFinset.sup i + 1), ?_⟩
      rintro (y | c) hz hzC
      · exact hm y ((mem_cyl_inl.mp hz).mono (le_max_left _ _)) hzC
      · refine hi c hzC (mem_cyl_inr.mp hz _ (lt_of_lt_of_le ?_ (le_max_right _ _)))
        exact Nat.lt_succ_of_le (Finset.le_sup (f := i) (hL.mem_toFinset.mpr hzC))

private theorem exists_pre_subset {U : Set Pt} (hU : IsOpen[ptTop] U) {b : L}
    (hb : Sum.inr b ∈ U) : ∃ m, ∀ y, Pre b m y → Sum.inl y ∈ U := by
  obtain ⟨m, hm⟩ := isOpen_tree.mp (isOpen_pt.mp hU).2 _ hb
  exact ⟨m, fun y hy ↦ hm (mem_cyl_inl.mpr hy)⟩

/-- The points whose `i`-th term is defined and lies in `O`. -/
private def coord (i : ℕ) (O : Set ℝ) : Set Pt := {x | ∃ a ∈ O, code x i = some a}

private theorem isOpen_coord (i : ℕ) {O : Set ℝ} (hO : IsOpen O) :
    IsOpen[ptTop] (coord i O) := by
  refine isOpen_pt.mpr ⟨isOpen_sum_iff.mpr ⟨isOpen_sigma_iff.mpr fun k ↦ ?_, ?_⟩,
    isOpen_tree.mpr ?_⟩
  · by_cases hi : i < k
    · convert hO.preimage (continuous_apply (A := fun _ : Fin k ↦ ℝ) ⟨i, hi⟩) using 1
      ext y
      simp [coord, code, hi]
    · convert isOpen_empty using 1
      ext y
      simp [coord, code, hi]
  · convert hO.preimage (continuous_apply (A := fun _ : ℕ ↦ ℝ) i) using 1
    ext y
    simp [coord, code]
  · rintro x ⟨a, ha, hx⟩
    exact ⟨i + 1, fun z hz ↦ ⟨a, ha, (hz i (Nat.lt_succ_self i)).trans hx⟩⟩

/-- The sequences of length `k`. -/
private def level (k : ℕ) : Set Pt := {x | ∃ y : Fin k → ℝ, x = Sum.inl ⟨k, y⟩}

private theorem isOpen_level (k : ℕ) :
    IsOpen[ptTop] (level k) ∧ IsOpen[ptTop] (level k)ᶜ := by
  have h (l : ℕ) (hl : l ≠ k) (y : Fin l → ℝ) : Sum.inl ⟨l, y⟩ ∉ level k := by
    rintro ⟨z, hz⟩
    exact hl (congrArg Sigma.fst (Sum.inl_injective hz))
  have h' (b : L) : Sum.inr b ∉ level k := by
    rintro ⟨z, hz⟩
    cases hz
  refine ⟨isOpen_pt.mpr ⟨isOpen_sum_iff.mpr ⟨isOpen_sigma_iff.mpr fun l ↦ ?_, ?_⟩,
    isOpen_tree.mpr ?_⟩, isOpen_pt.mpr ⟨isOpen_sum_iff.mpr ⟨isOpen_sigma_iff.mpr fun l ↦ ?_, ?_⟩,
    isOpen_tree.mpr ?_⟩⟩
  · by_cases hl : l = k
    · subst hl
      convert isOpen_univ using 1
      exact eq_univ_of_forall fun y ↦ ⟨y, rfl⟩
    · convert isOpen_empty using 1
      exact eq_empty_of_forall_notMem fun y ↦ h l hl y
  · convert isOpen_empty using 1
    exact eq_empty_of_forall_notMem h'
  · rintro x ⟨y, rfl⟩
    exact ⟨k + 1, (cyl_inl ⟨k, y⟩).trans (singleton_subset_iff.mpr ⟨y, rfl⟩)⟩
  · by_cases hl : l = k
    · subst hl
      convert isOpen_empty using 1
      exact eq_empty_of_forall_notMem fun y hy ↦ hy ⟨y, rfl⟩
    · convert isOpen_univ using 1
      exact eq_univ_of_forall fun y ↦ h l hl y
  · convert isOpen_univ using 1
    exact eq_univ_of_forall h'
  · rintro (y | b) hx
    · exact ⟨y.1 + 1, (cyl_inl y).trans (singleton_subset_iff.mpr hx)⟩
    · refine ⟨k + 1, ?_⟩
      rintro z hz ⟨y, rfl⟩
      have := (mem_cyl_inl.mp hz).1
      simp at this

/-- The space is Hausdorff. -/
private theorem t2Space_pt : @T2Space Pt ptTop := by
  let _ := ptTop
  have hcoord (x z : Pt) (i : ℕ) (a c : ℝ) (hx : code x i = some a) (hz : code z i = some c)
      (hac : a ≠ c) : ∃ u v : Set Pt, IsOpen u ∧ IsOpen v ∧ x ∈ u ∧ z ∈ v ∧ Disjoint u v := by
    obtain ⟨O, O', hO, hO', ha, hc, hd⟩ := t2_separation hac
    refine ⟨coord i O, coord i O', isOpen_coord i hO, isOpen_coord i hO', ⟨a, ha, hx⟩,
      ⟨c, hc, hz⟩, disjoint_left.mpr ?_⟩
    rintro w ⟨r, hr, h1⟩ ⟨r', hr', h2⟩
    rw [h1] at h2
    exact disjoint_left.mp hd hr (Option.some_injective _ h2 ▸ hr')
  have hlevel (y : Y) (z : Pt) (hz : z ∉ level y.1) :
      ∃ u v : Set Pt, IsOpen u ∧ IsOpen v ∧ Sum.inl y ∈ u ∧ z ∈ v ∧ Disjoint u v :=
    ⟨level y.1, (level y.1)ᶜ, (isOpen_level _).1, (isOpen_level _).2, ⟨y.2, rfl⟩, hz,
      disjoint_compl_right⟩
  refine ⟨?_⟩
  rintro (⟨k, y⟩ | b) (z | c) hne
  · by_cases hz : Sum.inl z ∈ level k
    · obtain ⟨z, hz⟩ := hz
      rw [hz] at hne ⊢
      have : y ≠ z := fun h ↦ hne (by rw [h])
      obtain ⟨i, hi⟩ := Function.ne_iff.mp this
      exact hcoord _ _ i (y i) (z i) (by simp [code]) (by simp [code]) hi
    · exact hlevel ⟨k, y⟩ _ hz
  · refine hlevel ⟨k, y⟩ _ ?_
    rintro ⟨z, hz⟩
    cases hz
  · obtain ⟨u, v, hu, hv, h1, h2, h3⟩ := hlevel z (Sum.inr b) (by
      rintro ⟨z, hz⟩
      cases hz)
    exact ⟨v, u, hv, hu, h2, h1, h3.symm⟩
  · have : b ≠ c := fun h ↦ hne (by rw [h])
    obtain ⟨i, hi⟩ := Function.ne_iff.mp this
    exact hcoord _ _ i (b i) (c i) rfl rfl hi

/-! ### The space is a quotient image of a metric space and has a countable network -/

private theorem metrizable_sum (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y]
    [MetrizableSpace X] [MetrizableSpace Y] : MetrizableSpace (X ⊕ Y) := by
  let _ := metrizableSpaceMetric X
  let _ := metrizableSpaceMetric Y
  let m : MetricSpace (X ⊕ Y) := Metric.metricSpaceSum
  exact @EMetricSpace.metrizableSpace _ (@MetricSpace.toEMetricSpace _ m)

/-- The sum of the two topologies. -/
@[instance_reducible]
private def sumTop : TopologicalSpace (Pt ⊕ Pt) :=
  @instTopologicalSpaceSum Pt Pt instTopologicalSpaceSum treeTop

private theorem isQuotientMap_pt :
    @IsQuotientMap (Pt ⊕ Pt) Pt sumTop ptTop (Sum.elim id id) := by
  let _ := sumTop
  let _ := ptTop
  refine isQuotientMap_iff_isClosed.mpr ⟨fun x ↦ ⟨Sum.inl x, rfl⟩, fun s ↦ ?_⟩
  rw [← isOpen_compl_iff, ← isOpen_compl_iff, ← preimage_compl]
  exact ((@isOpen_sum_iff Pt Pt instTopologicalSpaceSum treeTop _).trans isOpen_pt.symm).symm

private theorem exists_quotient : letI := ptTop
    ∃ (M : Type) (_ : MetricSpace M) (f : M → Pt), IsQuotientSMap f := by
  have h : @MetrizableSpace (Pt ⊕ Pt) sumTop :=
    @metrizable_sum Pt Pt instTopologicalSpaceSum treeTop inferInstance treeTop_metrizable
  let _ : TopologicalSpace Pt := ptTop
  refine ⟨Pt ⊕ Pt, @metrizableSpaceMetric _ sumTop h, Sum.elim id id, isQuotientMap_pt,
    fun x ↦ ?_⟩
  have : ((Sum.elim id id : Pt ⊕ Pt → Pt) ⁻¹' {x}).Countable := by
    refine ((countable_singleton (Sum.inl x : Pt ⊕ Pt)).insert (Sum.inr x)).mono ?_
    rintro (z | z) hz
    · exact Or.inr (congrArg Sum.inl hz)
    · exact Or.inl (congrArg Sum.inr hz)
  have := this.to_subtype
  infer_instance

private theorem separable_pt (S : Set Pt) :
    @SeparableSpace S (@instTopologicalSpaceSubtype _ _ ptTop) := by
  have h : SeparableSpace S := inferInstance
  obtain ⟨c, hc, hd⟩ := h.exists_countable_dense
  refine @SeparableSpace.mk _ (_) ⟨c, hc, ?_⟩
  have hle : (instTopologicalSpaceSubtype : TopologicalSpace S) ≤
      @instTopologicalSpaceSubtype _ _ ptTop := induced_mono le_sup_left
  exact fun x ↦ (closure.mono hle : closure c ⊆ _) (hd x)

/-! ### No locally separable model -/

private theorem baire {A : Type} (S : ℕ → Set (ℕ → A)) (hS : ⋃ i, S i = univ) (b₀ : ℕ → A) :
    ∃ i, ∃ b : ℕ → A, ∃ n, ∀ c : ℕ → A, (∀ j < n, c j = b j) → ∀ m, ∃ d ∈ S i,
      ∀ j < m, d j = c j := by
  let _ : TopologicalSpace A := ⊥
  have : DiscreteTopology A := ⟨rfl⟩
  have hopen (c : ℕ → A) (m : ℕ) : IsOpen {d : ℕ → A | ∀ j < m, d j = c j} := by
    have : {d : ℕ → A | ∀ j < m, d j = c j} = ⋂ j ∈ Finset.range m, {d | d j = c j} := by
      ext d
      simp
    rw [this]
    exact isOpen_biInter_finset fun j _ ↦ 
      (isOpen_discrete {c j}).preimage (continuous_apply (A := fun _ : ℕ ↦ A) j)
  have : Nonempty (ℕ → A) := ⟨b₀⟩
  obtain ⟨i, b, hb⟩ := nonempty_interior_of_iUnion_of_closed (f := fun i ↦ closure (S i))
    (fun i ↦ isClosed_closure)
    (univ_subset_iff.mp (hS ▸ iUnion_mono fun i ↦ subset_closure))
  obtain ⟨I, u, hu, hI⟩ := isOpen_pi_iff.mp isOpen_interior _ hb
  refine ⟨i, b, I.sup id + 1, fun c hc m ↦ ?_⟩
  have hcS : c ∈ closure (S i) := interior_subset (hI fun j hj ↦ by
    rw [hc j (Nat.lt_succ_of_le (Finset.le_sup (f := id) hj))]
    exact (hu j hj).2)
  obtain ⟨d, hd, hdS⟩ := mem_closure_iff.mp hcS _ (hopen c m) fun _ _ ↦ rfl
  exact ⟨d, hdS, hd⟩

/-- Finite sequences converging to `b` extend each initial segment of `b` from some point on. -/
private theorem eventually_pre {w : ℕ → Y} {b : L}
    (h : @Tendsto ℕ Pt (fun j ↦ Sum.inl (w j)) atTop (@nhds Pt ptTop (Sum.inr b))) (m : ℕ) :
    ∀ᶠ j in atTop, Pre b m (w j) := by
  let _ := ptTop
  by_contra hno
  obtain ⟨φ, hφ, hφw⟩ := extraction_of_frequently_atTop (not_eventually.mp hno)
  have h' := h.comp hφ.tendsto_atTop
  have hlen (k : ℕ) : {j | (w (φ j)).1 ≤ k}.Finite := by
    have := h'.eventually ((isOpen_coord k isOpen_univ).mem_nhds ⟨b k, mem_univ _, rfl⟩)
    obtain ⟨N, hN⟩ := eventually_atTop.mp this
    refine (finite_Iio N).subset fun j hj ↦ ?_
    by_contra hlt
    obtain ⟨a, -, ha⟩ := hN j (not_lt.mp hlt)
    have hj' : ¬ k < (w (φ j)).1 := not_lt.mpr hj
    simp [code, hj'] at ha
  let C : Set Pt := range fun j ↦ Sum.inl (w (φ j))
  have hC : IsClosed C := by
    refine isClosed_of (fun k ↦ ?_) ?_ fun c _ ↦ ?_
    · refine Finite.subset (((hlen k).image fun j ↦ w (φ j)).preimage
        (sigma_mk_injective (i := k)).injOn) ?_
      rintro y ⟨j, hj⟩
      have hj' : w (φ j) = ⟨k, y⟩ := Sum.inl_injective hj
      exact ⟨j, by change (w (φ j)).1 ≤ k; rw [hj'], hj'⟩
    · refine finite_empty.subset ?_
      rintro c ⟨j, hj⟩
      cases hj
    · by_cases hcb : c = b
      · subst hcb
        refine ⟨m, ?_⟩
        rintro y hy ⟨j, hj⟩
        rw [← Sum.inl_injective hj] at hy
        exact hφw j hy
      · obtain ⟨i, hi⟩ := Function.ne_iff.mp hcb
        have := h'.eventually ((isOpen_coord i isOpen_compl_singleton).mem_nhds
          ⟨b i, (show b i ∈ ({c i} : Set ℝ)ᶜ from fun h ↦ hi h.symm), rfl⟩)
        obtain ⟨N, hN⟩ := eventually_atTop.mp this
        refine ⟨max (i + 1) ((Finset.range N).sup (fun j ↦ (w (φ j)).1) + 1), ?_⟩
        rintro y hy ⟨j, hj⟩
        rw [← Sum.inl_injective hj] at hy
        rcases Nat.lt_or_ge j N with hjN | hjN
        · have h1 := (hy.mono (le_max_right _ _)).1
          have h2 := Finset.le_sup (f := fun j ↦ (w (φ j)).1) (Finset.mem_range.mpr hjN)
          have h2' : (w (φ j)).1 ≤ _ := h2
          omega
        · obtain ⟨a, ha, hca⟩ := hN j hjN
          have h1 := hy.mono (le_max_left (i + 1) _)
          have h3 : i < (w (φ j)).1 := h1.1
          have h2 := h1.2 ⟨i, h3⟩ (Nat.lt_succ_self i)
          simp only [Function.comp, code, h3, dite_true] at hca
          exact ha ((Option.some_injective _ hca).symm.trans h2)
  have hb : Sum.inr b ∈ C :=
    hC.mem_of_tendsto h' (Eventually.of_forall fun j ↦ mem_range_self j)
  obtain ⟨j, hj⟩ := hb
  cases hj

section

variable {N : Type} [MetricSpace N] {g : N → Pt} {v : N → Set N}

/-- The set `v a` contains a point over `b` in the closure of the points over finite sequences. -/
private def Active (g : N → Pt) (v : N → Set N) (b : L) (a : N) : Prop :=
  ∃ z ∈ v a, g z = Sum.inr b ∧ z ∈ closure (g ⁻¹' range Sum.inl)

private theorem exists_level (hq : @IsQuotientMap N Pt _ ptTop g) (hvo : ∀ a, IsOpen (v a))
    (hvc : ⋃ a, v a = univ) (b : L) :
    ∃ n, ∀ y, Pre b n y → ∃ a, Active g v b a ∧ Sum.inl y ∈ g '' v a := by
  let _ := ptTop
  by_contra! hno
  choose y hy hya using hno
  let C : Set Pt := range fun n ↦ Sum.inl (y n)
  have hlen (k : ℕ) : {j | (y j).1 ≤ k}.Finite :=
    (finite_Iic k).subset fun j hj ↦ (hy j).1.trans hj
  have hfin (k : ℕ) : {z : Fin k → ℝ | Sum.inl ⟨k, z⟩ ∈ C}.Finite := by
    refine Finite.subset (((hlen k).image y).preimage (sigma_mk_injective (i := k)).injOn) ?_
    rintro z ⟨j, hj⟩
    have hj' : y j = ⟨k, z⟩ := Sum.inl_injective hj
    exact ⟨j, by change (y j).1 ≤ k; rw [hj'], hj'⟩
  have hCb : IsClosed (insert (Sum.inr b) C) := by
    refine isClosed_of (fun k ↦ ?_) ?_ fun c hc ↦ ?_
    · convert hfin k using 2
      ext z
      simp
    · refine (finite_singleton b).subset ?_
      rintro c (hc | ⟨j, hj⟩)
      · exact Sum.inr_injective hc
      · cases hj
    · have hcb : c ≠ b := fun h ↦ hc (Or.inl (congrArg Sum.inr h))
      obtain ⟨i, hi⟩ := Function.ne_iff.mp hcb
      refine ⟨max (i + 1) ((Finset.range (i + 1)).sup (fun j ↦ (y j).1) + 1), ?_⟩
      rintro z hz (h | ⟨j, hj⟩)
      · cases h
      rw [← Sum.inl_injective hj] at hz
      rcases Nat.lt_or_ge j (i + 1) with hjN | hjN
      · have h1 := (hz.mono (le_max_right _ _)).1
        have h2 := Finset.le_sup (f := fun j ↦ (y j).1) (Finset.mem_range.mpr hjN)
        have h2' : (y j).1 ≤ _ := h2
        omega
      · have h1 := hz.mono (le_max_left (i + 1) _)
        have h3 : i < (y j).1 := h1.1
        exact hi ((h1.2 ⟨i, h3⟩ (Nat.lt_succ_self i)).symm.trans ((hy j).2 ⟨i, h3⟩ hjN))
  have hC : IsClosed C := by
    refine hq.isClosed_preimage.mp (isClosed_of_closure_subset fun z hz ↦ ?_)
    have hz' : g z ∈ insert (Sum.inr b) C :=
      closure_minimal (preimage_mono (subset_insert _ _)) (hCb.preimage hq.continuous) hz
    rcases hz' with hz' | hz'
    · exfalso
      obtain ⟨a, ha⟩ := iUnion_eq_univ_iff.mp hvc z
      have hact : Active g v b a := ⟨z, ha, hz', closure_mono (preimage_mono (by
        rintro _ ⟨j, rfl⟩
        exact ⟨y j, rfl⟩)) hz⟩
      obtain ⟨w, hwa, j, hj⟩ := mem_closure_iff.mp hz _ (hvo a) ha
      exact hya j a hact ⟨w, hwa, hj.symm⟩
    · exact hz'
  have hb : Sum.inr b ∈ Cᶜ := by
    rintro ⟨j, hj⟩
    cases hj
  obtain ⟨m, hm⟩ := exists_pre_subset hC.isOpen_compl hb
  exact hm _ (hy m) ⟨m, rfl⟩

private theorem no_model (hN : IsLocallySeparable N) (hg : @IsQuotientSMap N Pt _ ptTop g) :
    False := by
  let _ := ptTop
  obtain ⟨hq, hs⟩ := hg
  choose U hU hxU hsep using hN
  obtain ⟨v, hvo, hvc, hvf, hvU⟩ := precise_refinement U hU
    (iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hxU x⟩)
  have hvs (a : N) : IsSeparable (v a) :=
    have := hsep a
    (IsSeparable.of_subtype (U a)).mono (hvU a)
  have hLc (x : Pt) : {a | x ∈ g '' v a}.Countable := by
    have := hs x
    obtain ⟨c, hcs, hc, hd⟩ := (IsSeparable.of_subtype (g ⁻¹' {x})).exists_countable_dense_subset
    refine (hc.biUnion fun z _ ↦ (hvf.point_finite z).countable).mono ?_
    rintro a ⟨z, hz, hzx⟩
    obtain ⟨w, hwv, hwc⟩ := mem_closure_iff.mp (hd (show z ∈ g ⁻¹' {x} from hzx)) _ (hvo a) hz
    exact mem_biUnion hwc hwv
  choose n hn using exists_level hq hvo hvc
  obtain ⟨i, b, n₀, hb⟩ := baire (fun i ↦ {b | n b ≤ i})
    (iUnion_eq_univ_iff.mpr fun b ↦ ⟨n b, le_refl (n b)⟩) fun _ ↦ 0
  let l := max i n₀
  let s : Y := ⟨l, fun j ↦ b j⟩
  have hex (a : ℝ) : ∃ d : L, n d ≤ i ∧ (∀ j < l, d j = b j) ∧ d l = a := by
    obtain ⟨d, hd, hdc⟩ := hb (Function.update b l a)
      (fun j hj ↦ Function.update_of_ne (hj.trans_le (le_max_right _ _)).ne _ _) (l + 1)
    refine ⟨d, hd, fun j hj ↦ ?_, ?_⟩
    · rw [hdc j (hj.trans (Nat.lt_succ_self l)), Function.update_of_ne hj.ne]
    · rw [hdc l (Nat.lt_succ_self l), Function.update_self]
  choose d hdi hdb hdl using hex
  have hact (a : ℝ) : ∃ e, Active g v (d a) e ∧ Sum.inl s ∈ g '' v e :=
    hn (d a) s ⟨(hdi a).trans (le_max_left _ _), fun j _ ↦ (hdb a j j.isLt).symm⟩
  choose e he hes using hact
  -- uncountably many reals with the same piece
  obtain ⟨e₀, he₀⟩ : ∃ e₀, ¬ (e ⁻¹' {e₀}).Countable := by
    by_contra! hall
    refine not_countable_univ (α := ℝ) (((hLc (Sum.inl s)).biUnion fun x _ ↦ hall x).mono ?_)
    exact fun a _ ↦ mem_biUnion (hes a) rfl
  choose z hzv hzb hzc using he
  -- neighbourhoods in the piece
  have hO (a : ℝ) : ∃ O : Set N, IsOpen O ∧ z a ∈ O ∧
      ∀ w ∈ O, ∀ y, g w = Sum.inl y → Pre (d a) (l + 1) y := by
    by_contra! hno
    have hball (k : ℕ) := hno (Metric.ball (z a) (1 / (k + 1))) Metric.isOpen_ball
      (Metric.mem_ball_self Nat.one_div_pos_of_nat)
    choose w hw y hwy hy using hball
    have hwz : Tendsto w atTop (𝓝 (z a)) := by
      rw [tendsto_iff_dist_tendsto_zero]
      exact squeeze_zero (fun _ ↦ dist_nonneg) (fun k ↦ (Metric.mem_ball.mp (hw k)).le)
        tendsto_one_div_add_atTop_nhds_zero_nat
    have h1 := (hq.continuous.tendsto (z a)).comp hwz
    rw [hzb a] at h1
    have h2 : (fun k ↦ Sum.inl (y k)) = g ∘ w := funext fun k ↦ (hwy k).symm
    rw [← h2] at h1
    obtain ⟨k, hk⟩ := (eventually_pre h1 (l + 1)).exists
    exact hy k hk
  choose O hOo hzO hOy using hO
  have : SeparableSpace (v e₀) := (hvs e₀).separableSpace
  have : SecondCountableTopology (v e₀) := UniformSpace.secondCountable_of_separable _
  have hbas (a : e ⁻¹' {e₀}) : ∃ B ∈ countableBasis (v e₀),
      ∃ h : z a ∈ v e₀, (⟨z a, h⟩ : v e₀) ∈ B ∧ B ⊆ Subtype.val ⁻¹' O a := by
    have h : z a ∈ v e₀ := by
      have := hzv a
      rwa [show e a = e₀ from a.property] at this
    obtain ⟨B, hB, h1, h2⟩ := (isBasis_countableBasis (v e₀)).exists_subset_of_mem_open
      (show (⟨z a, h⟩ : v e₀) ∈ Subtype.val ⁻¹' O a from hzO a)
      ((hOo a).preimage continuous_subtypeVal)
    exact ⟨B, hB, h, h1, h2⟩
  choose B hB hzv' hzB hBO using hbas
  have hninj : ¬ Function.Injective B := fun hinj ↦ he₀ (by
    have hc := (countable_countableBasis (v e₀)).to_subtype
    have : Function.Injective fun a ↦ (⟨B a, hB a⟩ : countableBasis (v e₀)) :=
      fun a a' h ↦ hinj (congrArg Subtype.val h)
    exact countable_coe_iff.mp this.countable)
  obtain ⟨a, a', haa, hne⟩ := Function.not_injective_iff.mp hninj
  obtain ⟨W, hW, hWB⟩ := isOpen_induced_iff.mp ((isBasis_countableBasis _).isOpen (hB a))
  have hzW : z a ∈ W ∩ v e₀ := by
    have := hzB a
    rw [← hWB] at this
    exact ⟨this, hzv' a⟩
  obtain ⟨w, ⟨hwW, hwv⟩, y, hy⟩ := mem_closure_iff.mp (hzc a) _ (hW.inter (hvo e₀)) hzW
  have hwB : (⟨w, hwv⟩ : v e₀) ∈ B a := by
    rw [← hWB]
    exact hwW
  have h1 := hOy a w (hBO a hwB) y hy.symm
  have h2 := hOy a' w (hBO a' (haa ▸ hwB)) y hy.symm
  have h3 := h1.2 ⟨l, h1.1⟩ (Nat.lt_succ_self l)
  have h4 := h2.2 ⟨l, h1.1⟩ (Nat.lt_succ_self l)
  rw [h3, hdl, hdl] at h4
  exact hne (Subtype.ext h4)

end

/-- **TBE-OP-3861**, answered in the negative: there is a quotient image of a metric space, under
a map with fibres of at most two points, all of whose subspaces are separable, that is not a
quotient `s`-image of a locally separable metric space. -/
public theorem op3861 : ¬ LinZhangIntrinsicCharQuotientSImageLocSepMetric := by
  intro h
  let _ := ptTop
  obtain ⟨N, _, g, hN, hg⟩ := h Pt exists_quotient
    (fun A _ x ↦ ⟨univ, isOpen_univ, mem_univ x, by
      have := separable_pt A
      infer_instance⟩)
    fun F _ _ ↦ separable_pt F
  exact no_model hN hg

end TopologyByExample.OpenProblems.Resolved.SequenceQuotient
