import Engelking.Glossary.Ch5
import Engelking.Ch5.S5_1.I5_1_17
import Engelking.Ch5.S5_4.I5_4_1
open Set Topology
namespace Engelking

universe u

/-- The open sets of a family of open sets: the star of any set with respect to it is open. -/
private theorem isOpen_starOfSetSet_of_open {X : Type u} [TopologicalSpace X] {𝓦 : Set (Set X)}
    (h𝓦 : ∀ B ∈ 𝓦, IsOpen B) (M : Set X) : IsOpen (starOfSetSet 𝓦 M) := by
  refine isOpen_iff_forall_mem_open.2 fun z hz => ?_
  obtain ⟨B, hB, hne, hzB⟩ := mem_starOfSetSet_iff.1 hz
  exact ⟨B, fun w hw => mem_starOfSetSet_iff.2 ⟨B, hB, hne, hw⟩, h𝓦 B hB, hzB⟩

/-- Stars are monotone in the set they are taken of. -/
private theorem starOfSetSet_mono {X : Type u} {𝓦 : Set (Set X)} {M M' : Set X} (h : M ⊆ M') :
    starOfSetSet 𝓦 M ⊆ starOfSetSet 𝓦 M' := by
  intro y hy
  obtain ⟨B, hB, ⟨p, hpM, hpB⟩, hyB⟩ := mem_starOfSetSet_iff.1 hy
  exact mem_starOfSetSet_iff.2 ⟨B, hB, ⟨p, h hpM, hpB⟩, hyB⟩

/-- A cover of the whole space meets every point. -/
private theorem exists_mem_of_isCoverSet {X : Type u} {𝓐 : Set (Set X)} (h : IsCoverSet 𝓐) (x : X) :
    ∃ A ∈ 𝓐, x ∈ A := by
  have hx : x ∈ ⋃₀ 𝓐 := by
    have h' : ⋃₀ 𝓐 = univ := h
    rw [h']
    exact mem_univ x
  exact mem_sUnion.1 hx

/-- The balls of radius `1/(n+1)` form a strong development of a metric space. -/
private theorem isStrongDevelopment_balls {X : Type u} [MetricSpace X] :
    IsStrongDevelopment (fun n : ℕ => Set.range fun c : X => Metric.ball c (1 / ((n : ℝ) + 1))) := by
  refine ⟨fun n => ⟨?_, ?_⟩, ?_⟩
  · refine Set.eq_univ_of_forall fun x => mem_sUnion.2
      ⟨Metric.ball x (1 / ((n : ℝ) + 1)), ⟨x, rfl⟩, Metric.mem_ball_self (by positivity)⟩
  · rintro _ ⟨c, rfl⟩
    exact Metric.isOpen_ball
  · intro x U hU
    obtain ⟨hUo, hxU⟩ := hU
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo x hxU
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (by positivity : (0 : ℝ) < ε / 4)
    refine ⟨Metric.ball x (ε / 2), ⟨Metric.isOpen_ball, Metric.mem_ball_self (by positivity)⟩, n, ?_⟩
    intro z hz
    obtain ⟨B, hB, ⟨p, hpV, hpB⟩, hzB⟩ := mem_starOfSetSet_iff.1 hz
    obtain ⟨c, rfl⟩ := hB
    have h1 := Metric.mem_ball.1 hpV
    have h2 := Metric.mem_ball.1 hpB
    have h3 := Metric.mem_ball.1 hzB
    have h4 := dist_triangle4 z c p x
    have h5 := dist_comm c p
    apply hball
    rw [Metric.mem_ball]
    linarith

/-- Engelking 5.4.2, the easy part of the forward direction in a form using `StarSet`: a
development coming from pairwise disjoint open expansions. The key combinatorial step: given a
discrete family of closed sets and a strong development, build the disjoint open expansion. -/
private theorem exists_disjoint_open_expansion {X : Type u} [TopologicalSpace X]
    {W : ℕ → Set (Set X)} (hWo : ∀ i, IsOpenCoverSet (W i))
    (hdev : ∀ (x : X) (U : Set X), IsNbhd x U →
      ∃ V : Set X, IsNbhd x V ∧ ∃ i : ℕ, starOfSetSet (W i) V ⊆ U)
    (S : Type u) (F : S → Set X) (hF : ∀ s, IsClosed (F s)) (hd : DiscreteFamily F) :
    ∃ U : S → Set X, (∀ s, IsOpen (U s)) ∧ (∀ s, F s ⊆ U s) ∧
      ∀ s s' : S, s ≠ s' → U s ∩ U s' = ∅ := by
  have hlf : LocallyFinite F := locallyFiniteFamily_iff.1 hd.locallyFinite
  -- `G s` is the union of the members of the family other than `F s`.
  obtain ⟨G, hG⟩ : ∃ G : S → Set X, ∀ s, G s = ⋃ (t : S) (_ : t ≠ s), F t :=
    ⟨fun s => ⋃ (t : S) (_ : t ≠ s), F t, fun _ => rfl⟩
  have mem_G : ∀ s y, y ∈ G s ↔ ∃ t, t ≠ s ∧ y ∈ F t := by
    intro s y
    rw [hG]
    simp only [mem_iUnion, exists_prop]
  have hGc : ∀ s, IsClosed (G s) := by
    intro s
    have h1 : G s = ⋃ t : {t : S // t ≠ s}, F t.1 := by
      ext y
      rw [mem_G]
      constructor
      · rintro ⟨t, ht, hy⟩
        exact mem_iUnion.2 ⟨⟨t, ht⟩, hy⟩
      · intro hy
        obtain ⟨⟨t, ht⟩, hy⟩ := mem_iUnion.1 hy
        exact ⟨t, ht, hy⟩
    rw [h1]
    exact (hlf.comp_injective Subtype.val_injective).isClosed_iUnion fun t => hF t.1
  -- A point of `F s` lies in no other member of the family.
  have hxnot : ∀ s x, x ∈ F s → x ∉ G s := by
    intro s x hx hxG
    obtain ⟨t, hts, hxt⟩ := (mem_G s x).1 hxG
    obtain ⟨U, hU, hsub⟩ := hd x
    have h1 : (U ∩ F t).Nonempty := ⟨x, hU.2, hxt⟩
    have h2 : (U ∩ F s).Nonempty := ⟨x, hU.2, hx⟩
    exact hts (hsub h1 h2)
  -- Local choice: for `x ∈ F s`, a neighbourhood `V` and an index `i` with `St(V, W i)` missing `G s`.
  have hloc : ∀ s x, ∃ (V : Set X) (i : ℕ), x ∈ F s →
      (IsOpen V ∧ x ∈ V ∧ ∀ y ∈ starOfSetSet (W i) V, y ∉ G s) := by
    intro s x
    by_cases hx : x ∈ F s
    · obtain ⟨V, hV, i, hi⟩ := hdev x (G s)ᶜ ⟨(hGc s).isOpen_compl, hxnot s x hx⟩
      exact ⟨V, i, fun _ => ⟨hV.1, hV.2, fun y hy => hi hy⟩⟩
    · exact ⟨∅, 0, fun h => absurd h hx⟩
  choose V I hVp using hloc
  -- `A s i = ⋃ {V x : x ∈ F s, I x = i}`.
  obtain ⟨A, hA⟩ : ∃ A : S → ℕ → Set X, ∀ s i,
      A s i = ⋃ (x : X) (_ : x ∈ F s ∧ I s x = i), V s x :=
    ⟨fun s i => ⋃ (x : X) (_ : x ∈ F s ∧ I s x = i), V s x, fun _ _ => rfl⟩
  have mem_A : ∀ s i y, y ∈ A s i ↔ ∃ x, (x ∈ F s ∧ I s x = i) ∧ y ∈ V s x := by
    intro s i y
    rw [hA]
    simp only [mem_iUnion, exists_prop]
  have hAo : ∀ s i, IsOpen (A s i) := by
    intro s i
    rw [hA]
    refine isOpen_iUnion fun x => isOpen_iUnion fun h => ?_
    exact (hVp s x h.1).1
  have hcov : ∀ s x, x ∈ F s → x ∈ A s (I s x) := fun s x hx =>
    (mem_A s (I s x) x).2 ⟨x, ⟨hx, rfl⟩, (hVp s x hx).2.1⟩
  have hSt : ∀ i (M : Set X), IsOpen (starOfSetSet (W i) M) := fun i M =>
    isOpen_starOfSetSet_of_open (fun B hB => (hWo i).2 B hB) M
  -- The sets `A t i` (`t ≠ s`) miss the star of `F s`.
  have hP2 : ∀ t i y, y ∈ A t i → y ∉ starOfSetSet (W i) (G t) := by
    intro t i y hy hyS
    obtain ⟨x, ⟨hxF, hxI⟩, hyV⟩ := (mem_A t i y).1 hy
    have hw := (hVp t x hxF).2.2
    rw [hxI] at hw
    obtain ⟨B, hB, ⟨g, hgG, hgB⟩, hyB⟩ := mem_starOfSetSet_iff.1 hyS
    exact hw g (mem_starOfSetSet_iff.2 ⟨B, hB, ⟨y, hyV, hyB⟩, hgB⟩) hgG
  have hQ1 : ∀ s t i, s ≠ t → ∀ y ∈ A t i, y ∉ starOfSetSet (W i) (F s) := by
    intro s t i hst y hy hyS
    apply hP2 t i y hy
    exact starOfSetSet_mono (fun x hx => (mem_G t x).2 ⟨s, hst, hx⟩) hyS
  -- `H s i` is the union of the `A t i` over `t ≠ s`.
  obtain ⟨H, hH⟩ : ∃ H : S → ℕ → Set X, ∀ s i, H s i = ⋃ (t : S) (_ : t ≠ s), A t i :=
    ⟨fun s i => ⋃ (t : S) (_ : t ≠ s), A t i, fun _ _ => rfl⟩
  have mem_H : ∀ s i y, y ∈ H s i ↔ ∃ t, t ≠ s ∧ y ∈ A t i := by
    intro s i y
    rw [hH]
    simp only [mem_iUnion, exists_prop]
  -- Engelking's (1): `F s` misses the closure of `H s i`.
  have hcl : ∀ s i x, x ∈ F s → x ∉ closure (H s i) := by
    intro s i x hx hxc
    have hO : Disjoint (starOfSetSet (W i) (F s)) (H s i) := by
      refine Set.disjoint_left.2 fun y hyO hyH => ?_
      obtain ⟨t, hts, hyA⟩ := (mem_H s i y).1 hyH
      exact hQ1 s t i (Ne.symm hts) y hyA hyO
    have hdisj := hO.closure_right (hSt i (F s))
    obtain ⟨B, hB, hxB⟩ := exists_mem_of_isCoverSet (hWo i).1 x
    have hxO : x ∈ starOfSetSet (W i) (F s) :=
      mem_starOfSetSet_iff.2 ⟨B, hB, ⟨x, hx, hxB⟩, hxB⟩
    exact Set.disjoint_left.1 hdisj hxO hxc
  -- `E s i = A s i \ ⋃_{j ≤ i} cl(H s j)`, and `U s = ⋃_i E s i`.
  obtain ⟨E, hE⟩ : ∃ E : S → ℕ → Set X, ∀ s i,
      E s i = A s i \ ⋃ j ∈ Set.Iic i, closure (H s j) :=
    ⟨fun s i => A s i \ ⋃ j ∈ Set.Iic i, closure (H s j), fun _ _ => rfl⟩
  have hEo : ∀ s i, IsOpen (E s i) := by
    intro s i
    rw [hE]
    exact (hAo s i).sdiff ((Set.finite_Iic i).isClosed_biUnion fun j _ => isClosed_closure)
  obtain ⟨U, hU⟩ : ∃ U : S → Set X, ∀ s, U s = ⋃ i, E s i :=
    ⟨fun s => ⋃ i, E s i, fun _ => rfl⟩
  refine ⟨U, fun s => ?_, fun s x hx => ?_, fun s t hst => ?_⟩
  · rw [hU]
    exact isOpen_iUnion fun i => hEo s i
  · rw [hU]
    refine mem_iUnion.2 ⟨I s x, ?_⟩
    rw [hE]
    refine ⟨hcov s x hx, fun hmem => ?_⟩
    obtain ⟨j, _, hj⟩ := mem_iUnion₂.1 hmem
    exact hcl s j x hx hj
  · ext z
    simp only [mem_inter_iff, mem_empty_iff_false, iff_false, not_and]
    intro hzs hzt
    rw [hU s] at hzs
    rw [hU t] at hzt
    obtain ⟨i, hi⟩ := mem_iUnion.1 hzs
    obtain ⟨j, hj⟩ := mem_iUnion.1 hzt
    rw [hE s i] at hi
    rw [hE t j] at hj
    rcases le_total i j with hij | hji
    · exact hj.2 (mem_iUnion₂.2 ⟨i, Set.mem_Iic.2 hij,
        subset_closure ((mem_H t i z).2 ⟨s, hst, hi.1⟩)⟩)
    · exact hi.2 (mem_iUnion₂.2 ⟨j, Set.mem_Iic.2 hji,
        subset_closure ((mem_H s j z).2 ⟨t, Ne.symm hst, hj.1⟩)⟩)

/-- A strong development on a `T₀`-space makes the space `T₁`. -/
private theorem t1Space_of_strongDevelopment {X : Type u} [TopologicalSpace X] [T0Space X]
    {W : ℕ → Set (Set X)} (hWo : ∀ i, IsOpenCoverSet (W i))
    (hdev : ∀ (x : X) (U : Set X), IsNbhd x U →
      ∃ V : Set X, IsNbhd x V ∧ ∃ i : ℕ, starOfSetSet (W i) V ⊆ U) :
    T1Space X := by
  rw [t1Space_iff_exists_open]
  intro x y hxy
  obtain ⟨U, hU, hxor⟩ := (t0Space_iff_exists_isOpen_xor_mem X).1 ‹T0Space X› hxy
  rcases hxor with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact ⟨U, hU, h1, h2⟩
  · obtain ⟨V, hV, i, hi⟩ := hdev y U ⟨hU, h1⟩
    obtain ⟨B, hB, hxB⟩ := exists_mem_of_isCoverSet (hWo i).1 x
    exact ⟨B, (hWo i).2 B hB, hxB,
      fun hyB => h2 (hi (mem_starOfSetSet_iff.2 ⟨B, hB, ⟨y, hV.2, hyB⟩, hxB⟩))⟩

/-- A strong development on a `T₀`-space makes the space collectionwise normal. -/
private theorem isCollectionwiseNormal_of_strongDevelopment {X : Type u} [TopologicalSpace X]
    [T0Space X] (W : ℕ → Set (Set X)) (hW : IsStrongDevelopment W) :
    IsCollectionwiseNormal X := by
  obtain ⟨hWo, hdev⟩ := hW
  have := t1Space_of_strongDevelopment hWo hdev
  refine (isCollectionwiseNormal_iff_exists_pairwise_disjoint_open_expansion).2 ?_
  intro S F hF hd
  exact exists_disjoint_open_expansion hWo hdev S F hF hd

/-- Engelking 5.4.2 (the Moore metrization theorem). A topological space is metrizable exactly when it is a
`T₀`-space and admits a strong development. -/
theorem isMetrizable_iff_t0_and_exists_isStrongDevelopment (X : Type u) [TopologicalSpace X] :
    IsMetrizable X ↔ (T0Space X ∧ ∃ W : ℕ → Set (Set X), IsStrongDevelopment W) := by
  constructor
  · intro h
    have : TopologicalSpace.MetrizableSpace X := isMetrizable_iff_metrizableSpace.1 h
    let _ : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
    exact ⟨inferInstance, _, isStrongDevelopment_balls⟩
  · rintro ⟨hT0, W, hW⟩
    have := hT0
    exact (isMetrizable_iff_collectionwiseNormal_and_development X).2
      ⟨isCollectionwiseNormal_of_strongDevelopment W hW, W, hW.isDevelopment⟩

end Engelking
