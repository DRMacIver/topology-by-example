import Engelking.Glossary.Ch8
open Set Topology
namespace Engelking

universe u

/-! Helpers. Throughout, `CompletelySeparated A B` means some continuous `f : X → I` has `f = 0` on `A` and
`f = 1` on `B`, and `proxNotCompletelySeparated A B` means `A`, `B` are nonempty and not completely separated. -/

/-- The empty set is completely separated from anything: the constant `0` works. -/
private lemma cs_empty_right {X : Type u} [TopologicalSpace X] (A : Set X) :
    CompletelySeparated A (∅ : Set X) :=
  ⟨fun _ => 0, continuous_const, fun _ _ => rfl, fun x hx => absurd hx (Set.notMem_empty x)⟩

/-- Every element of the unit interval is at most `1`. -/
private lemma le_one' (y : unitInterval) : y ≤ 1 := by
  rw [← Subtype.coe_le_coe]
  exact unitInterval.le_one y

/-- Complete separation is symmetric: replace `f` by `1 - f`. -/
private lemma cs_symm' {X : Type u} [TopologicalSpace X] {A B : Set X} (h : CompletelySeparated A B) :
    CompletelySeparated B A := by
  obtain ⟨f, hf, h0, h1⟩ := h
  refine ⟨fun x => unitInterval.symm (f x), unitInterval.continuous_symm.comp hf, ?_, ?_⟩
  · intro x hx
    show unitInterval.symm (f x) = 0
    rw [h1 x hx, unitInterval.symm_one]
  · intro x hx
    show unitInterval.symm (f x) = 1
    rw [h0 x hx, unitInterval.symm_zero]

/-- Passing to a subset of the target set keeps complete separation. -/
private lemma cs_mono_right {X : Type u} [TopologicalSpace X] {A B S : Set X} (h : CompletelySeparated A S)
    (hs : B ⊆ S) : CompletelySeparated A B := by
  obtain ⟨f, hf, h0, h1⟩ := h
  exact ⟨f, hf, h0, fun x hx => h1 x (hs hx)⟩

/-- Joining two completely separated targets: the pointwise maximum of the two separating functions. -/
private lemma cs_union {X : Type u} [TopologicalSpace X] {A B C : Set X} (h1 : CompletelySeparated A B)
    (h2 : CompletelySeparated A C) : CompletelySeparated A (B ∪ C) := by
  obtain ⟨f, hf, f0, f1⟩ := h1
  obtain ⟨g, hg, g0, g1⟩ := h2
  refine ⟨fun x => max (f x) (g x), hf.max hg, ?_, ?_⟩
  · intro x hx
    simp only [f0 x hx, g0 x hx, max_self]
  · rintro x (hx | hx)
    · show max (f x) (g x) = 1
      rw [f1 x hx]
      exact max_eq_left (le_one' _)
    · show max (f x) (g x) = 1
      rw [g1 x hx]
      exact max_eq_right (le_one' _)

/-- If `A` is nonempty and `B` is not related to `A`, then `A` and `B` are completely separated. -/
private lemma cs_of_not_prox {X : Type u} [TopologicalSpace X] {A B : Set X} (hA : A.Nonempty)
    (h : ¬ proxNotCompletelySeparated A B) : CompletelySeparated A B := by
  by_cases hB : B.Nonempty
  · by_contra hc
    exact h ⟨hA, hB, hc⟩
  · rw [Set.not_nonempty_iff_eq_empty] at hB
    rw [hB]
    exact cs_empty_right A

/-- A continuous `g : X → I` vanishing on `S` gives a function that is `1` on `{x | 1/2 ≤ g x}` and `0` on `S`. -/
private lemma cs_half {X : Type u} [TopologicalSpace X] (S : Set X) (g : X → unitInterval) (hg : Continuous g)
    (h0 : ∀ x ∈ S, g x = 0) : CompletelySeparated S {x | (1 / 2 : ℝ) ≤ (g x : ℝ)} := by
  have hg' : Continuous fun x => (g x : ℝ) := continuous_subtype_val.comp hg
  have hc : Continuous fun x => max (0 : ℝ) (min 1 (2 * (g x : ℝ))) :=
    continuous_const.max (continuous_const.min (continuous_const.mul hg'))
  have hmem : ∀ r : ℝ, max (0 : ℝ) (min 1 (2 * r)) ∈ unitInterval := fun r =>
    Set.mem_Icc.mpr ⟨le_max_left _ _, max_le zero_le_one (min_le_left _ _)⟩
  refine ⟨fun x => ⟨max (0 : ℝ) (min 1 (2 * (g x : ℝ))), hmem _⟩, Continuous.subtype_mk hc _, ?_, ?_⟩
  · intro x hx
    apply Subtype.ext
    simp [h0 x hx]
  · intro x hx
    apply Subtype.ext
    have h1 : (1 : ℝ) ≤ 2 * (g x : ℝ) := by
      have : (1 / 2 : ℝ) ≤ (g x : ℝ) := hx
      linarith
    simp only [min_eq_left h1, max_eq_right zero_le_one]
    simp

/-- Relation to Mathlib's closure: the proximity closure of a set in a Tychonoff space is its closure. -/
private lemma proxClosure_eq_closure {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) (A : Set X) :
    proxClosure (proxNotCompletelySeparated (X := X)) A = closure A := by
  obtain ⟨hT1, hsep⟩ := hX
  ext x
  constructor
  · intro hx
    have hx' : proxNotCompletelySeparated {x} A := hx
    by_contra hcl
    obtain ⟨f, hf, hfx, hf1⟩ := hsep x (closure A) isClosed_closure hcl
    apply hx'.2.2
    refine ⟨f, hf, ?_, fun z hz => hf1 z (subset_closure hz)⟩
    intro z hz
    rw [Set.mem_singleton_iff.mp hz]
    exact hfx
  · intro hx
    have hx' : x ∈ closure A := hx
    refine ⟨Set.singleton_nonempty x, closure_nonempty_iff.mp ⟨x, hx'⟩, ?_⟩
    rintro ⟨f, hf, h0, h1⟩
    have hfx : f x = 0 := h0 x rfl
    have hclosed : IsClosed {z | f z = 1} := isClosed_eq hf continuous_const
    have hsub : closure A ⊆ {z | f z = 1} := closure_minimal (fun z hz => h1 z hz) hclosed
    have hfx1 : f x = 1 := hsub hx'
    exact zero_ne_one (hfx.symm.trans hfx1)

/-- Engelking 8.4.4. For a Tychonoff space `X`, the relation `proxNotCompletelySeparated` (nonempty sets that are
not completely separated) satisfies the symmetry axiom (P1). -/
theorem tychonoff_proxNotCompletelySeparated_symm {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (A B : Set X) (h : proxNotCompletelySeparated A B) :
    proxNotCompletelySeparated B A := by
  have _ := hX
  obtain ⟨hA, hB, hc⟩ := h
  exact ⟨hB, hA, fun hBA => hc (cs_symm' hBA)⟩

/-- Engelking 8.4.4. For a Tychonoff space `X` and sets `A`, `B`, `C`, the relation `proxNotCompletelySeparated`
satisfies the axiom (P2): `A` is related to `B ∪ C` iff `A` is related to `B` or to `C`. -/
theorem tychonoff_proxNotCompletelySeparated_union_right {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (A B C : Set X) :
    proxNotCompletelySeparated A (B ∪ C) ↔
      proxNotCompletelySeparated A B ∨ proxNotCompletelySeparated A C := by
  have _ := hX
  constructor
  · intro hABC
    by_contra hcon
    have hA := hABC.1
    have h1 : CompletelySeparated A B := cs_of_not_prox hA (fun h => hcon (Or.inl h))
    have h2 : CompletelySeparated A C := cs_of_not_prox hA (fun h => hcon (Or.inr h))
    exact hABC.2.2 (cs_union h1 h2)
  · rintro (⟨hA, hB, hc⟩ | ⟨hA, hC, hc⟩)
    · exact ⟨hA, hB.mono subset_union_left, fun hcs => hc (cs_mono_right hcs subset_union_left)⟩
    · exact ⟨hA, hC.mono subset_union_right, fun hcs => hc (cs_mono_right hcs subset_union_right)⟩

/-- Engelking 8.4.4. For a Tychonoff space `X` and points `x`, `y`, the singletons `{x}` and `{y}` are related by
`proxNotCompletelySeparated` iff `x = y` (axiom (P3)). -/
theorem tychonoff_proxNotCompletelySeparated_singleton {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (x y : X) :
    proxNotCompletelySeparated {x} {y} ↔ x = y := by
  obtain ⟨hT1, hsep⟩ := hX
  constructor
  · intro h
    by_contra hxy
    obtain ⟨f, hf, hfx, hfy⟩ := hsep x {y} isClosed_singleton (fun hm => hxy (Set.mem_singleton_iff.mp hm))
    exact h.2.2 ⟨f, hf, fun z hz => by rw [Set.mem_singleton_iff.mp hz]; exact hfx,
      fun z hz => hfy z hz⟩
  · rintro rfl
    refine ⟨Set.singleton_nonempty x, Set.singleton_nonempty x, ?_⟩
    rintro ⟨f, _, h0, h1⟩
    have a := h0 x rfl
    have b := h1 x rfl
    exact zero_ne_one (a.symm.trans b)

/-- Engelking 8.4.4. For a Tychonoff space `X`, the empty set is not related by `proxNotCompletelySeparated`
to the whole space `X` (axiom (P4)). -/
theorem tychonoff_proxNotCompletelySeparated_empty_univ {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X) :
    ¬ proxNotCompletelySeparated (∅ : Set X) univ := by
  have _ := hX
  intro h
  exact h.1.ne_empty rfl

/-- Engelking 8.4.4. For a Tychonoff space `X`, if `A` and `B` are not related by `proxNotCompletelySeparated`, then
there are `C`, `D` with `A` not related to `C`, `B` not related to `D`, and `C ∪ D = X` (axiom (P5)). The sets `C` and
`D` are built from a separating function, by taking the preimages of `[1/2, 1]` and `[0, 1/2]`. -/
theorem tychonoff_proxNotCompletelySeparated_remote_split {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (A B : Set X) (h : ¬ proxNotCompletelySeparated A B) :
    ∃ C D : Set X, ¬ proxNotCompletelySeparated A C ∧ ¬ proxNotCompletelySeparated B D ∧ C ∪ D = univ := by
  have _ := hX
  by_cases hA : A.Nonempty
  · by_cases hB : B.Nonempty
    · obtain ⟨f, hf, h0, h1⟩ := cs_of_not_prox hA h
      have hfB : CompletelySeparated B {x | (1 / 2 : ℝ) ≤ ((unitInterval.symm (f x) : unitInterval) : ℝ)} :=
        cs_half B (fun x => unitInterval.symm (f x)) (unitInterval.continuous_symm.comp hf) (fun x hx => by
          simp only [h1 x hx, unitInterval.symm_one])
      refine ⟨{x | (1 / 2 : ℝ) ≤ (f x : ℝ)}, {x | (1 / 2 : ℝ) ≤ ((unitInterval.symm (f x) : unitInterval) : ℝ)},
        fun h' => ?_, fun h' => ?_, ?_⟩
      · exact h'.2.2 (cs_half A f hf h0)
      · exact h'.2.2 hfB
      · apply Set.eq_univ_of_forall
        intro x
        by_cases hx : (1 / 2 : ℝ) ≤ (f x : ℝ)
        · exact Or.inl hx
        · right
          have hx' : (f x : ℝ) < 1 / 2 := lt_of_not_ge hx
          show (1 / 2 : ℝ) ≤ ((unitInterval.symm (f x) : unitInterval) : ℝ)
          rw [unitInterval.coe_symm_eq]
          linarith
    · rw [Set.not_nonempty_iff_eq_empty] at hB
      refine ⟨∅, univ, fun h' => h'.2.1.ne_empty rfl, fun h' => ?_, Set.empty_union univ⟩
      exact h'.1.ne_empty hB
  · rw [Set.not_nonempty_iff_eq_empty] at hA
    refine ⟨univ, ∅, fun h' => h'.1.ne_empty hA, fun h' => h'.2.1.ne_empty rfl, Set.union_empty univ⟩

/-- Engelking 8.4.4. For a Tychonoff space `X`, the relation `proxNotCompletelySeparated` is a proximity on `X`,
that is, it satisfies the axioms (P1) to (P5). -/
theorem isProximity_proxNotCompletelySeparated_of_tychonoff {X : Type u} [TopologicalSpace X]
    (hX : IsTychonoff X) :
    IsProximity (proxNotCompletelySeparated (X := X)) :=
  { symm := fun A B h => tychonoff_proxNotCompletelySeparated_symm hX A B h
    union_right := fun A B C => tychonoff_proxNotCompletelySeparated_union_right hX A B C
    singleton := fun x y => tychonoff_proxNotCompletelySeparated_singleton hX x y
    empty_remote := tychonoff_proxNotCompletelySeparated_empty_univ hX
    remote_split := fun A B h => tychonoff_proxNotCompletelySeparated_remote_split hX A B h }

/-- Engelking 8.4.4. For a Tychonoff space `X` and a proximity `δ` given by `proxNotCompletelySeparated`, the topology
induced by `δ` is the original topology of `X`: a set is open for the induced topology iff it is open in `X`. -/
theorem proxTopology_proxNotCompletelySeparated_isOpen_iff {X : Type u} [TopologicalSpace X] (hX : IsTychonoff X)
    (hδ : IsProximity (proxNotCompletelySeparated (X := X))) :
    ∀ G : Set X, @IsOpen X (proxTopology hδ) G ↔ IsOpen G := by
  intro G
  rw [isOpen_proxTopology_iff hδ, proxClosure_eq_closure hX, closure_eq_iff_isClosed, isClosed_compl_iff]

end Engelking
