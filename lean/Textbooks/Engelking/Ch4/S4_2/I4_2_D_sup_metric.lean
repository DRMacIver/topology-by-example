import Engelking.Glossary.Ch4
open Set Topology
namespace Engelking

universe u

/-- Helper: a bounded mapping has all pairwise distances of its values bounded by the real diameter. -/
private theorem dist_le_toReal_diam_of_isBoundedMapping {X Y : Type u} {ρ : Y → Y → ℝ} {f : X → Y}
    (hf : IsBoundedMapping ρ f) (x y : X) :
    ρ (f x) (f y) ≤ (diam ρ (Set.range f)).toReal := by
  have hf' : diam ρ (Set.range f) < ⊤ := hf
  have hle : ENNReal.ofReal (ρ (f x) (f y)) ≤ diam ρ (Set.range f) := by
    unfold diam
    exact le_iSup_of_le (f x) (le_iSup_of_le (mem_range_self x)
      (le_iSup_of_le (f y) (le_iSup_of_le (mem_range_self y) le_rfl)))
  exact (ENNReal.ofReal_le_iff_le_toReal hf'.ne).mp hle

/-- Engelking 4.2.D.sup-metric. For bounded continuous mappings `f, g` of `X` to a metric space `(Y, ρ)`,
the supremum of the distances `ρ(f x, g x)` over `x ∈ X` is a well-defined real number: the set of these
distances is bounded above. -/
theorem bddAbove_range_dist_of_mem_boundedContinuousMaps {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {ρ : Y → Y → ℝ} (hρ : IsMetric ρ) {f g : C(X, Y)}
    (hf : f ∈ boundedContinuousMaps ρ) (hg : g ∈ boundedContinuousMaps ρ) :
    BddAbove (Set.range fun x : X => ρ ((f : X → Y) x) ((g : X → Y) x)) := by
  obtain ⟨⟨_, _, _, h4⟩, _⟩ := hρ
  rcases isEmpty_or_nonempty X with hX | hX
  · exact ⟨0, by rintro _ ⟨x, -⟩; exact isEmptyElim x⟩
  · obtain ⟨x0⟩ := hX
    have hf' : IsBoundedMapping ρ (f : X → Y) := hf
    have hg' : IsBoundedMapping ρ (g : X → Y) := hg
    refine ⟨(diam ρ (Set.range (f : X → Y))).toReal + ρ ((f : X → Y) x0) ((g : X → Y) x0)
      + (diam ρ (Set.range (g : X → Y))).toReal, ?_⟩
    rintro _ ⟨x, rfl⟩
    have a := h4 ((f : X → Y) x) ((f : X → Y) x0) ((g : X → Y) x)
    have b := h4 ((f : X → Y) x0) ((g : X → Y) x0) ((g : X → Y) x)
    have c := dist_le_toReal_diam_of_isBoundedMapping hf' x x0
    have d := dist_le_toReal_diam_of_isBoundedMapping hg' x0 x
    linarith

/-- Engelking 4.2.D.sup-metric. The sup distance `ρ̂(f,g) = sup_x ρ(f x, g x)` is a metric (conditions
(M1)–(M3)) on the set `B(X,(Y,ρ))` of bounded continuous mappings of `X` to a metric space `(Y, ρ)`. -/
theorem isMetric_supMetric_boundedContinuousMaps {X Y : Type u} [TopologicalSpace X]
    [TopologicalSpace Y] {ρ : Y → Y → ℝ} (hρ : IsMetric ρ) :
    IsMetric (fun f g : boundedContinuousMaps ρ => supMetric ρ (f.1 : X → Y) (g.1 : X → Y)) := by
  have bdd : ∀ f g : boundedContinuousMaps ρ,
      BddAbove (Set.range fun x : X => ρ ((f.1 : X → Y) x) ((g.1 : X → Y) x)) :=
    fun f g => bddAbove_range_dist_of_mem_boundedContinuousMaps (X := X) (Y := Y) hρ f.2 g.2
  obtain ⟨⟨h1, h2, h3, h4⟩, h5⟩ := hρ
  refine ⟨⟨fun f => ?_, fun f g => ?_, fun f g => ?_, fun f g k => ?_⟩, fun f g h => ?_⟩
  · show (⨆ x : X, ρ ((f.1 : X → Y) x) ((f.1 : X → Y) x)) = 0
    apply le_antisymm
    · exact Real.iSup_le (fun x => (h1 _).le) le_rfl
    · exact Real.iSup_nonneg (fun x => h2 _ _)
  · show 0 ≤ ⨆ x : X, ρ ((f.1 : X → Y) x) ((g.1 : X → Y) x)
    exact Real.iSup_nonneg (fun x => h2 _ _)
  · show (⨆ x : X, ρ ((f.1 : X → Y) x) ((g.1 : X → Y) x)) = ⨆ x : X, ρ ((g.1 : X → Y) x) ((f.1 : X → Y) x)
    congr 1
    funext x
    exact h3 _ _
  · show (⨆ x : X, ρ ((f.1 : X → Y) x) ((k.1 : X → Y) x)) ≤
      (⨆ x : X, ρ ((f.1 : X → Y) x) ((g.1 : X → Y) x)) + ⨆ x : X, ρ ((g.1 : X → Y) x) ((k.1 : X → Y) x)
    apply Real.iSup_le
    · intro x
      have a : ρ ((f.1 : X → Y) x) ((g.1 : X → Y) x) ≤ ⨆ y : X, ρ ((f.1 : X → Y) y) ((g.1 : X → Y) y) :=
        le_ciSup (bdd f g) x
      have b : ρ ((g.1 : X → Y) x) ((k.1 : X → Y) x) ≤ ⨆ y : X, ρ ((g.1 : X → Y) y) ((k.1 : X → Y) y) :=
        le_ciSup (bdd g k) x
      have c := h4 ((f.1 : X → Y) x) ((g.1 : X → Y) x) ((k.1 : X → Y) x)
      linarith
    · exact add_nonneg (Real.iSup_nonneg fun x => h2 _ _) (Real.iSup_nonneg fun x => h2 _ _)
  · have h' : (⨆ x : X, ρ ((f.1 : X → Y) x) ((g.1 : X → Y) x)) = 0 := h
    apply Subtype.ext
    apply ContinuousMap.ext
    intro x
    have a : ρ ((f.1 : X → Y) x) ((g.1 : X → Y) x) ≤ ⨆ y : X, ρ ((f.1 : X → Y) y) ((g.1 : X → Y) y) :=
      le_ciSup (bdd f g) x
    apply h5
    exact le_antisymm (by linarith) (h2 _ _)

end Engelking
