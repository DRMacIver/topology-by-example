import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- Power-of-two identity used for the layers: `2 · 2^{-(n+1)} = 2^{-n}` in `ℝ≥0∞`. -/
private theorem two_mul_inv_two_pow_succ (n : ℕ) :
    2 * (2⁻¹ : ENNReal) ^ (n + 1) = 2⁻¹ ^ n := by
  simp [pow_succ', ← mul_assoc, ENNReal.mul_inv_cancel two_ne_zero ENNReal.ofNat_ne_top]

/-- Stone-type layering of an open cover of a pseudo-emetric space. For every open cover `s` indexed
by `ι` there are open sets `D n i ⊆ s i` (`n : ℕ`, `i : ι`) covering the space, such that for each
fixed layer `n` the family `(D n i)_i` is discrete. The construction follows the usual proof of the
paracompactness of metric spaces: each point is assigned the least index of a cover member containing
it, and layer `n` collects balls of radius `2^{-n}` around points whose "minimal" member is `i` and
which are not yet covered by an earlier layer. -/
private theorem stone_layers {α ι : Type*} [PseudoEMetricSpace α] (s : ι → Set α)
    (ho : ∀ i, IsOpen (s i)) (hcov : ∀ x, ∃ i, x ∈ s i) :
    ∃ D : ℕ → ι → Set α, (∀ n i, IsOpen (D n i)) ∧ (∀ n i, D n i ⊆ s i) ∧
      (∀ x, ∃ n i, x ∈ D n i) ∧ ∀ n, DiscreteFamily (D n) := by
  have pow_pos : ∀ k : ℕ, (0 : ENNReal) < 2⁻¹ ^ k := fun k =>
    ENNReal.pow_pos (ENNReal.inv_pos.2 ENNReal.ofNat_ne_top) _
  have hpow_le : ∀ {m n : ℕ}, m ≤ n → (2⁻¹ : ENNReal) ^ n ≤ 2⁻¹ ^ m := @fun m n h =>
    pow_le_pow_right_of_le_one' (ENNReal.inv_le_one.2 ENNReal.one_lt_two.le) h
  have h2pow := two_mul_inv_two_pow_succ
  obtain ⟨_, _⟩ := exists_wellFoundedLT ι
  -- `ind x` is the least index of a cover member containing `x`.
  let ind (x : α) : ι := wellFounded_lt.min { i : ι | x ∈ s i } (hcov x)
  have mem_ind (x) : x ∈ s (ind x) := wellFounded_lt.min_mem {i : ι | x ∈ s i} (hcov x)
  have notMem_of_lt_ind {x i} (hlt : i < ind x) (hxi : x ∈ s i) : False :=
    wellFounded_lt.not_lt_min {i | x ∈ s i} hxi hlt
  set D : ℕ → ι → Set α :=
    Nat.strongRec fun n D' i ↦
      ⋃ (x : α) (hxs : ind x = i) (hb : Metric.eball x (3 * 2⁻¹ ^ n) ⊆ s i) (hlt :
        ∀ (m : ℕ) (H : m < n), ∀ (j : ι), x ∉ D' m H j), Metric.eball x (2⁻¹ ^ n) with hD
  have Dn (n i) : D n i = ⋃ (x : α) (hxs : ind x = i) (hb : Metric.eball x (3 * 2⁻¹ ^ n) ⊆ s i)
      (hlt : ∀ m < n, ∀ (j : ι), x ∉ D m j), Metric.eball x (2⁻¹ ^ n) := by
    simp only [hD]
    rw [Nat.strongRec_eq]
  have memD {n i y} :
      y ∈ D n i ↔ ∃ x : α, ind x = i ∧ Metric.eball x (3 * 2⁻¹ ^ n) ⊆ s i ∧
        (∀ m < n, ∀ (j : ι), x ∉ D m j) ∧ edist y x < 2⁻¹ ^ n := by
    rw [Dn n i]
    simp only [mem_iUnion, Metric.mem_eball, exists_prop]
  have Dcov (x) : ∃ n i, x ∈ D n i := by
    obtain ⟨n, hn⟩ : ∃ n : ℕ, Metric.eball x (3 * 2⁻¹ ^ n) ⊆ s (ind x) := by
      rcases EMetric.isOpen_iff.1 (ho <| ind x) x (mem_ind x) with ⟨ε, ε0, hε⟩
      have : 0 < ε / 3 := ENNReal.div_pos_iff.2 ⟨ε0.lt.ne', ENNReal.coe_ne_top⟩
      rcases ENNReal.exists_inv_two_pow_lt this.ne' with ⟨n, hn⟩
      refine ⟨n, Subset.trans (Metric.eball_subset_eball ?_) hε⟩
      simpa only [div_eq_mul_inv, mul_comm] using (ENNReal.mul_lt_of_lt_div hn).le
    by_contra! h
    apply h n (ind x)
    exact memD.2 ⟨x, rfl, hn, fun _ _ _ => h _ _, Metric.mem_eball_self (pow_pos _)⟩
  have Dopen (n i) : IsOpen (D n i) := by
    rw [Dn]
    iterate 4 refine isOpen_iUnion fun _ => ?_
    exact Metric.isOpen_eball
  have HDS (n i) : D n i ⊆ s i := fun x => by
    rw [memD]
    rintro ⟨y, rfl, hsub, -, hyx⟩
    refine hsub (hyx.trans_le <| le_mul_of_one_le_left' ?_)
    norm_num1
  -- Separation: two points of the same layer that are both close to a common point, and that
  -- lie in members with different indices, cannot exist.
  have sepLt : ∀ (m : ℕ) (j1 j2 : ι) (y z x : α), j1 < j2 → y ∈ D m j1 → z ∈ D m j2 →
      edist x y < 2⁻¹ ^ (m + 1) → edist x z < 2⁻¹ ^ (m + 1) → False := by
    intro m j1 j2 y z x h hy hz hxy hxz
    rcases memD.1 hy with ⟨y', rfl, hsuby, -, hdisty⟩
    rcases memD.1 hz with ⟨z', rfl, -, -, hdistz⟩
    suffices edist z' y' < 3 * 2⁻¹ ^ m from notMem_of_lt_ind h (hsuby (Metric.mem_eball.2 this))
    calc edist z' y' ≤ edist z' z + edist z x + edist x y' := edist_triangle4 _ _ _ _
      _ ≤ edist z' z + edist z x + (edist x y + edist y y') := by
        gcongr
        exact edist_triangle _ _ _
      _ < 2⁻¹ ^ m + 2⁻¹ ^ (m + 1) + (2⁻¹ ^ (m + 1) + 2⁻¹ ^ m) := by
        refine ENNReal.add_lt_add (ENNReal.add_lt_add ?_ ?_) (ENNReal.add_lt_add hxy hdisty)
        · rw [edist_comm]; exact hdistz
        · rw [edist_comm]; exact hxz
      _ = 2 * 2⁻¹ ^ (m + 1) + 2 * 2⁻¹ ^ m := by ring
      _ = 2⁻¹ ^ m + 2 * 2⁻¹ ^ m := by rw [h2pow m]
      _ = 3 * 2⁻¹ ^ m := by ring
  have sep : ∀ (m : ℕ) (j1 j2 : ι) (y z x : α), y ∈ D m j1 → z ∈ D m j2 →
      edist x y < 2⁻¹ ^ (m + 1) → edist x z < 2⁻¹ ^ (m + 1) → j1 = j2 := by
    intro m j1 j2 y z x hy hz hxy hxz
    by_contra hne
    rcases lt_or_gt_of_ne hne with h | h
    · exact sepLt m j1 j2 y z x h hy hz hxy hxz
    · exact sepLt m j2 j1 z y x h hz hy hxz hxy
  refine ⟨D, fun n i => Dopen n i, fun n i => HDS n i, fun x => Dcov x, fun n x => ?_⟩
  -- Discreteness of layer `n`: a small ball around `x` meets at most one member of the layer.
  refine ⟨Metric.eball x (2⁻¹ ^ (n + 2)), ⟨Metric.isOpen_eball, Metric.mem_eball_self (pow_pos _)⟩, ?_⟩
  rintro j1 ⟨y, hyU, hyD⟩ j2 ⟨z, hzU, hzD⟩
  refine sep n j1 j2 y z x hyD hzD ?_ ?_
  · rw [edist_comm]
    exact lt_of_lt_of_le (Metric.mem_eball.1 hyU) (hpow_le (show n + 1 ≤ n + 2 by omega))
  · rw [edist_comm]
    exact lt_of_lt_of_le (Metric.mem_eball.1 hzU) (hpow_le (show n + 1 ≤ n + 2 by omega))

/-- A subfamily indexed by `S` that is discrete gives a discrete family of sets (the range). -/
private theorem discreteSet_range {X : Type u} [TopologicalSpace X] {S : Type*} {A : S → Set X}
    (h : DiscreteFamily A) : DiscreteSet (Set.range A) := by
  unfold DiscreteSet DiscreteFamily
  intro x
  obtain ⟨U, hU, hs⟩ := h x
  refine ⟨U, hU, ?_⟩
  rintro ⟨S1, i1, rfl⟩ h1 ⟨S2, i2, rfl⟩ h2
  have := hs h1 h2
  subst this
  rfl

/-- Engelking 4.4.3. Every metrizable space `X` has a base `𝓑` that is σ-discrete as a family of sets. -/
theorem exists_isBase_isSigmaDiscreteSet_of_isMetrizable (X : Type u) [TopologicalSpace X]
    (hX : IsMetrizable X) : ∃ B : Set (Set X), IsBase B ∧ IsSigmaDiscreteSet B := by
  obtain ⟨ρ, hρ, hτ⟩ := hX
  have key : hρ.toMetricSpace.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› :=
    (IsMetric.toMetricSpace_topology hρ).trans hτ
  obtain ⟨m, hm⟩ : ∃ m : MetricSpace X,
      m.toUniformSpace.toTopologicalSpace = ‹TopologicalSpace X› := ⟨hρ.toMetricSpace, key⟩
  clear key hτ
  subst hm
  -- For each scale `k`, a layered refinement of the cover by balls of radius `2^{-(k+1)}`.
  have hs : ∀ k : ℕ, ∃ D : ℕ → X → Set X, (∀ n i, IsOpen (D n i)) ∧
      (∀ n i, D n i ⊆ Metric.eball i (2⁻¹ ^ (k + 1))) ∧ (∀ x, ∃ n i, x ∈ D n i) ∧
      ∀ n, DiscreteFamily (D n) := fun k =>
    stone_layers (fun y => Metric.eball y (2⁻¹ ^ (k + 1))) (fun _ => Metric.isOpen_eball)
      (fun x => ⟨x, Metric.mem_eball_self (ENNReal.pow_pos (ENNReal.inv_pos.2 ENNReal.ofNat_ne_top) _)⟩)
  choose D hDopen hDsub hDcov hDdisc using hs
  refine ⟨⋃ j : ℕ, Set.range (D (Nat.unpair j).1 (Nat.unpair j).2), ?_, ?_⟩
  · rw [isBase_iff_forall_isNbhd]
    refine ⟨?_, ?_⟩
    · intro U hU
      obtain ⟨j, i, rfl⟩ := Set.mem_iUnion.1 hU
      exact hDopen _ _ _
    · intro x V hV
      obtain ⟨hVo, hxV⟩ := hV
      obtain ⟨ε, hε, hball⟩ := EMetric.isOpen_iff.1 hVo x hxV
      obtain ⟨k, hk⟩ := ENNReal.exists_inv_two_pow_lt hε.ne'
      obtain ⟨n, i, hxU⟩ := hDcov k x
      refine ⟨D k n i, Set.mem_iUnion.2 ⟨Nat.pair k n, ?_⟩, hxU, fun z hz => hball (Metric.mem_eball.2 ?_)⟩
      · rw [Nat.unpair_pair]
        exact ⟨i, rfl⟩
      · have h1 : edist z i < 2⁻¹ ^ (k + 1) := Metric.mem_eball.1 (hDsub k n i hz)
        have h2 : edist x i < 2⁻¹ ^ (k + 1) := Metric.mem_eball.1 (hDsub k n i hxU)
        calc edist z x ≤ edist z i + edist i x := edist_triangle _ _ _
          _ = edist z i + edist x i := by rw [edist_comm i x]
          _ < 2⁻¹ ^ (k + 1) + 2⁻¹ ^ (k + 1) := ENNReal.add_lt_add h1 h2
          _ = 2⁻¹ ^ k := by rw [← two_mul, two_mul_inv_two_pow_succ]
          _ < ε := hk
  · refine ⟨fun j => Set.range (D (Nat.unpair j).1 (Nat.unpair j).2), fun j => ?_, rfl⟩
    exact discreteSet_range (hDdisc _ _)

end Engelking
