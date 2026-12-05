import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

-- LOCAL DEF
/-- Engelking 4.1.6 (the river metric, used in 4.3.1). The metric on the plane `ℝ × ℝ`: two points on the same
vertical line are at the distance of their heights, and two points on different vertical lines are at the sum of
their distances to the horizontal axis plus the horizontal separation. Defined here because the glossary has no
entry for it; it has the same formula as `riverMetric` in `Engelking/Ch4/S4_1/I4_1_6.lean`. -/
noncomputable def riverMetric_4_3_1 : ℝ × ℝ → ℝ × ℝ → ℝ := fun z₁ z₂ =>
  if z₁.1 = z₂.1 then |z₁.2 - z₂.2| else |z₁.2| + |z₂.2| + |z₁.1 - z₂.1|

/-! ### Helpers

A "separated sequence" argument: if a pseudometric has infinitely many points pairwise at distance at least `1`,
no finite set is `(1/2)`-dense, hence the metric is not totally bounded. -/

private theorem not_isTotallyBounded_of_separated {X : Type u} (ρ : X → X → ℝ) (hρ : IsPseudometric ρ)
    (f : ℕ → X) (hf : ∀ n m, n ≠ m → 1 ≤ ρ (f n) (f m)) : ¬ IsTotallyBoundedMetric ρ := by
  intro h
  obtain ⟨A, hA, hd⟩ := h (1 / 2) (by norm_num)
  have hg : ∀ n, ∃ a ∈ A, ρ (f n) a < 1 / 2 := fun n => hd (f n)
  choose g hgA hgρ using hg
  have : Finite A := hA.to_subtype
  obtain ⟨n, m, hne, heq⟩ := Finite.exists_ne_map_eq_of_infinite (fun n => (⟨g n, hgA n⟩ : A))
  have heq' : g n = g m := congrArg Subtype.val heq
  have h1 := hf n m hne
  have h2 := hρ.2.2.2 (f n) (g n) (f m)
  have h3 := hρ.2.2.1 (g n) (f m)
  have h5 : ρ (f m) (g n) < 1 / 2 := by rw [heq']; exact hgρ m
  have h6 := hgρ n
  linarith

/-- Helper: a subset of `ℝ` that is totally bounded in the usual sense gives a totally bounded restriction
of `|x - y|` (via the subtype, whose uniform structure is the restricted one). -/
private theorem isTotallyBounded_restrictMetric_real_of_totallyBounded {s : Set ℝ} (h : TotallyBounded s) :
    IsTotallyBoundedMetric (restrictMetric (dist : ℝ → ℝ → ℝ) s) := by
  refine isTotallyBoundedMetric_dist_iff.2 ?_
  exact (totallyBounded_image_iff isUniformEmbedding_subtype_val.isUniformInducing).1
    (by rw [image_univ, Subtype.range_coe]; exact h)

/-- Engelking 4.3.1. The discrete metric space `(X, ρ)` of 4.1.4 is totally bounded only if `X` is finite. -/
theorem finite_of_isTotallyBounded_discreteMetric {X : Type u}
    (h : IsTotallyBoundedMetric (discreteMetric X)) : Finite X := by
  obtain ⟨A, hA, hd⟩ := h 1 one_pos
  have hsub : (univ : Set X) ⊆ A := by
    intro x _
    obtain ⟨x', hx', hlt⟩ := hd x
    have hx : x = x' := by
      by_contra hne
      have : discreteMetric X x x' = 1 := by simp [discreteMetric, hne]
      linarith
    rw [hx]
    exact hx'
  exact Set.finite_univ_iff.1 (hA.subset hsub)

/-- Engelking 4.3.1. If `X` is infinite, then in the discrete metric space `(X, ρ)` of 4.1.4 no finite subset
is `1`-dense. -/
theorem not_isEpsDense_one_discreteMetric_of_infinite {X : Type u} [Infinite X] :
    ∀ A : Set X, A.Finite → ¬ IsEpsDense (discreteMetric X) A 1 := by
  intro A hA hdense
  obtain ⟨x, hx⟩ := hA.infinite_compl.nonempty
  obtain ⟨x', hx', hlt⟩ := hdense x
  have hne : x ≠ x' := by
    intro h
    subst h
    exact hx hx'
  have : discreteMetric X x x' = 1 := by simp [discreteMetric, hne]
  linarith

/-- Engelking 4.3.1. The real line with its usual metric `|x - y|` is not totally bounded. -/
theorem not_isTotallyBounded_real : ¬ IsTotallyBoundedMetric (dist : ℝ → ℝ → ℝ) := by
  refine not_isTotallyBounded_of_separated (dist : ℝ → ℝ → ℝ) isMetric_dist.1 (fun n : ℕ => (n : ℝ)) ?_
  intro n m hne
  rw [Real.dist_eq]
  rcases lt_or_gt_of_ne hne with h | h
  · have h' : (n : ℝ) + 1 ≤ m := by exact_mod_cast Nat.succ_le_of_lt h
    exact le_abs.2 (Or.inr (by linarith))
  · have h' : (m : ℝ) + 1 ≤ n := by exact_mod_cast Nat.succ_le_of_lt h
    exact le_abs.2 (Or.inl (by linarith))

/-- Engelking 4.3.1. The hedgehog `J(𝔪)` of 4.1.5, with `S` of cardinality an infinite cardinal `𝔪`, is not
totally bounded. -/
theorem not_isTotallyBounded_hedgehogMetric {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m) {S : Type u}
    (hS : Cardinal.mk S = m) : ¬ IsTotallyBoundedMetric (hedgehogMetric S) := by
  have hinf : Infinite S := Cardinal.infinite_iff.2 (hS ▸ hm)
  let s : ℕ → S := fun n => Infinite.natEmbedding S n
  refine not_isTotallyBounded_of_separated (hedgehogMetric S) (isMetric_hedgehogMetric S).1
    (fun n => hedgehogPoint (s n) 1) ?_
  intro n k hne
  have hs : s n ≠ s k := fun h => hne ((Infinite.natEmbedding S).injective h)
  show 1 ≤ hedgehogMetric S (Quotient.mk _ (s n, 1)) (Quotient.mk _ (s k, 1))
  rw [hedgehogMetric_mk, hedgehogDist_of_ne (a := (s n, 1)) (b := (s k, 1)) hs]
  simp

/-- Engelking 4.3.1. The plane `ℝ × ℝ` with the river metric of 4.1.6 is not totally bounded. -/
theorem not_isTotallyBounded_riverMetric_4_3_1 : ¬ IsTotallyBoundedMetric riverMetric_4_3_1 := by
  intro h
  obtain ⟨A, hA, hd⟩ := h 1 one_pos
  obtain ⟨t, ht⟩ := (hA.image Prod.fst).infinite_compl.nonempty
  obtain ⟨z, hz, hlt⟩ := hd (t, 1)
  have hne : t ≠ z.1 := fun h => ht ⟨z, hz, h.symm⟩
  simp [riverMetric_4_3_1, hne] at hlt
  linarith [abs_nonneg z.2, abs_nonneg (t - z.1)]

/-- Engelking 4.3.1. Hilbert space `H` with its metric of 4.1.7 is not totally bounded. -/
theorem not_isTotallyBounded_hilbertSpace : ¬ IsTotallyBoundedMetric (dist : HilbertSpace → HilbertSpace → ℝ) := by
  refine not_isTotallyBounded_of_separated (dist : HilbertSpace → HilbertSpace → ℝ) isMetric_dist.1
    (fun n : ℕ => lp.single (E := fun _ : ℕ => ℝ) 2 n 1) ?_
  intro n m hne
  rw [dist_eq_norm]
  have h := lp.norm_apply_le_norm (p := 2) two_ne_zero
    (lp.single (E := fun _ : ℕ => ℝ) 2 n 1 - lp.single (E := fun _ : ℕ => ℝ) 2 m 1) n
  have hc : (lp.single (E := fun _ : ℕ => ℝ) 2 n 1 - lp.single (E := fun _ : ℕ => ℝ) 2 m 1 : lp (fun _ : ℕ => ℝ) 2) n = 1 := by
    rw [lp.coeFn_sub, Pi.sub_apply, lp.single_apply_self, lp.single_apply_ne _ _ _ hne]
    norm_num
  rw [hc, norm_one] at h
  exact h

/-- Engelking 4.3.1. The Baire space `B(𝔪) = [D(𝔪)]^{ℵ₀}` of 4.2.D.baire-space, with the metric (6) of that
item, is not totally bounded. Here `D` has cardinality an infinite cardinal `𝔪`, and the space is `ℕ → D`. -/
theorem not_isTotallyBounded_baireSpace {D : Type u} {m : Cardinal.{u}} (hm : Cardinal.aleph0 ≤ m)
    (hD : Cardinal.mk D = m) : ¬ IsTotallyBoundedMetric (bairePointMetric : (ℕ → D) → (ℕ → D) → ℝ) := by
  classical
  have hinf : Infinite D := Cardinal.infinite_iff.2 (hD ▸ hm)
  let d : ℕ ↪ D := Infinite.natEmbedding D
  refine not_isTotallyBounded_of_separated (bairePointMetric : (ℕ → D) → (ℕ → D) → ℝ)
    isMetric_bairePointMetric.1 (fun n : ℕ => fun _ : ℕ => d n) ?_
  intro n k hne
  have hex : ∃ i : ℕ, (fun _ : ℕ => d n) i ≠ (fun _ : ℕ => d k) i :=
    ⟨0, fun h => hne (d.injective h)⟩
  have h0 : (fun _ : ℕ => d n) 0 ≠ (fun _ : ℕ => d k) 0 := fun h => hne (d.injective h)
  show 1 ≤ bairePointMetric (fun _ : ℕ => d n) (fun _ : ℕ => d k)
  unfold bairePointMetric
  simp only [hex, ↓reduceDIte]
  have hfind : Nat.find hex = 0 := Nat.eq_zero_of_le_zero (Nat.find_min' hex h0)
  rw [hfind]
  norm_num

/-- Engelking 4.3.1. Every closed interval `[a, b]` of the real line, with the restriction of `|x - y|`, is
totally bounded. -/
theorem isTotallyBounded_restrictMetric_Icc {a b : ℝ} (hab : a ≤ b) :
    IsTotallyBoundedMetric (restrictMetric (dist : ℝ → ℝ → ℝ) (Set.Icc a b)) := by
  exact (fun _ : a ≤ b => isTotallyBounded_restrictMetric_real_of_totallyBounded (totallyBounded_Icc a b)) hab

/-- Engelking 4.3.1. Every open interval `(a, b)` of the real line, with the restriction of `|x - y|`, is
totally bounded. -/
theorem isTotallyBounded_restrictMetric_Ioo {a b : ℝ} (hab : a < b) :
    IsTotallyBoundedMetric (restrictMetric (dist : ℝ → ℝ → ℝ) (Set.Ioo a b)) := by
  exact (fun _ : a < b => isTotallyBounded_restrictMetric_real_of_totallyBounded
    ((totallyBounded_Icc a b).subset Set.Ioo_subset_Icc_self)) hab

/-- Engelking 4.3.1. The real line is homeomorphic to the open interval `(-1, 1)`. -/
theorem nonempty_homeomorph_real_Ioo_neg_one_one : Nonempty (ℝ ≃ₜ Set.Ioo (-1 : ℝ) 1) :=
  ⟨(orderIsoIooNegOneOne ℝ).toHomeomorph⟩

/-- Engelking 4.3.1. A space homeomorphic to a totally bounded space need not be totally bounded: the real line
is homeomorphic to the totally bounded interval `(-1, 1)`, but the real line itself is not totally bounded. -/
theorem homeomorph_totallyBounded_but_not_totallyBounded :
    Nonempty (ℝ ≃ₜ Set.Ioo (-1 : ℝ) 1) ∧
      IsTotallyBoundedMetric (restrictMetric (dist : ℝ → ℝ → ℝ) (Set.Ioo (-1 : ℝ) 1)) ∧
      ¬ IsTotallyBoundedMetric (dist : ℝ → ℝ → ℝ) :=
  ⟨nonempty_homeomorph_real_Ioo_neg_one_one, isTotallyBounded_restrictMetric_Ioo (by norm_num),
    not_isTotallyBounded_real⟩

/-- Engelking 4.3.1. The real line is metrizable by a totally bounded metric. -/
theorem isMetrizableByTotallyBounded_real : IsMetrizableByTotallyBounded ℝ := by
  let h : ℝ ≃ₜ Set.Ioo (-1 : ℝ) 1 := (orderIsoIooNegOneOne ℝ).toHomeomorph
  let m : MetricSpace ℝ := MetricSpace.induced h h.injective inferInstance
  have htop : m.toUniformSpace.toTopologicalSpace = (inferInstance : TopologicalSpace ℝ) := by
    show (UniformSpace.comap h _).toTopologicalSpace = _
    rw [UniformSpace.toTopologicalSpace_comap]
    exact h.isInducing.eq_induced.symm
  refine ⟨@dist ℝ m.toDist, ⟨@isMetric_dist ℝ m, ?_⟩, ?_⟩
  · exact (@metricTopology_dist ℝ m.toPseudoMetricSpace).trans htop
  · intro ε hε
    obtain ⟨B, hB, hd⟩ := isTotallyBounded_restrictMetric_Ioo (show (-1 : ℝ) < 1 by norm_num) ε hε
    refine ⟨h.symm '' B, hB.image _, fun x => ?_⟩
    obtain ⟨b, hbB, hlt⟩ := hd (h x)
    refine ⟨h.symm b, ⟨b, hbB, rfl⟩, ?_⟩
    show dist (h x) (h (h.symm b)) < ε
    rw [h.apply_symm_apply]
    exact hlt

/-- Engelking 4.3.1. A metric space isometric to a totally bounded metric space is totally bounded. -/
theorem isTotallyBoundedMetric_of_areIsometric {X Y : Type u} {ρ : X → X → ℝ} {σ : Y → Y → ℝ}
    (h : AreIsometric ρ σ) (hσ : IsTotallyBoundedMetric σ) : IsTotallyBoundedMetric ρ := by
  obtain ⟨f, hf, hiso⟩ := h
  intro ε hε
  obtain ⟨B, hB, hd⟩ := hσ ε hε
  refine ⟨f ⁻¹' B, hB.preimage hf.1.injOn, fun x => ?_⟩
  obtain ⟨b, hbB, hlt⟩ := hd (f x)
  obtain ⟨x', rfl⟩ := hf.2 b
  exact ⟨x', hbB, by rw [← hiso x x']; exact hlt⟩

/-- Engelking 4.3.1 (with Theorem 4.3.27): every metric on a compact space is totally bounded. -/
theorem isTotallyBoundedMetric_of_compactSpace {X : Type u} [TopologicalSpace X] [CompactSpace X]
    {ρ : X → X → ℝ} (hρ : IsMetricOn ρ) : IsTotallyBoundedMetric ρ := by
  intro ε hε
  have hopen : ∀ x : X, IsOpen (openBall ρ x ε) := by
    intro x
    have : @IsOpen X (metricTopology ρ) (openBall ρ x ε) := by
      rw [isOpen_metricTopology_iff]
      intro y hy
      have hxy : ρ x y < ε := hy
      refine ⟨ε - ρ x y, sub_pos.2 hxy, fun z hz => ?_⟩
      show ρ x z < ε
      have := hρ.1.1.2.2.2 x y z
      linarith
    rw [hρ.2] at this
    exact this
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun x : X => openBall ρ x ε) hopen
    (fun y _ => mem_iUnion.2 ⟨y, show ρ y y < ε by rw [hρ.1.1.1 y]; exact hε⟩)
  refine ⟨(t : Set X), t.finite_toSet, fun y => ?_⟩
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.1 (ht (mem_univ y))
  refine ⟨i, hi, ?_⟩
  show ρ y i < ε
  rw [hρ.1.1.2.2.1 y i]
  exact hyi

end Engelking
