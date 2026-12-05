import Engelking.Glossary.Ch4
import Engelking.Ch1.S1_5.I1_5_4
import Engelking.Ch4.S4_2.I4_2_6
import Engelking.Ch4.S4_3.I4_3_17

open Set Topology

namespace Engelking

universe u v

/-- Helper: the topology of a metric is Hausdorff. -/
private theorem t2Space_metricTopology {X : Type u} {ρ : X → X → ℝ} (hρ : IsMetric ρ) :
    @T2Space X (metricTopology ρ) := by
  let _m := hρ.toMetricSpace
  rw [← IsMetric.toMetricSpace_topology hρ]
  infer_instance

/-- Helper: two continuous maps into a Hausdorff space that agree on a dense set agree everywhere
(the book's argument via the closed set where they agree). -/
private theorem eq_of_dense_of_continuous {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    [T2Space Y] {A : Set X} (hA : Dense A) {f g : X → Y} (hf : Continuous f) (hg : Continuous g)
    (h : ∀ a ∈ A, f a = g a) : ∀ x, f x = g x := by
  have hS : IsClosed {x | f x = g x} := isClosed_eq_set_of_continuous_of_t2Space hf hg
  have hsub : A ⊆ {x | f x = g x} := h
  have hcl := hS.closure_subset_iff.2 hsub
  rw [hA.closure_eq] at hcl
  intro x
  exact hcl (mem_univ x)

/-- Helper: a uniformly continuous map between metric spaces is continuous for the metric topologies. -/
private theorem continuous_of_uniformlyContinuousWrt' {X Y : Type u} {ρ : X → X → ℝ} {σ : Y → Y → ℝ}
    {F : X → Y} (hF : UniformlyContinuousWrt ρ σ F) :
    @Continuous X Y (metricTopology ρ) (metricTopology σ) F := by
  rw [continuous_def]
  intro V hV
  rw [isOpen_metricTopology_iff]
  intro x hx
  obtain ⟨r, hr, hball⟩ := (isOpen_metricTopology_iff.1 hV) (F x) hx
  obtain ⟨δ, hδ, hδF⟩ := hF r hr
  exact ⟨δ, hδ, fun x' hx' => hball _ (hδF x x' hx')⟩

/-- Engelking 4.3.18. Let `(X, ρ)` and `(Y, σ)` be complete metric spaces, with dense subsets `A ⊆ X` and
`B ⊆ Y`. Then every isometry `f` of `(A, ρ_A)` onto `(B, σ_B)` extends to an isometry `F` of `(X, ρ)` onto
`(Y, σ)`, meaning `F` agrees with `f` on `A`. Density is taken in the topologies induced by `ρ` and `σ`. -/
theorem exists_isometry_extension_of_dense_isometry {X Y : Type u}
    (ρ : X → X → ℝ) (σ : Y → Y → ℝ)
    (hρ : IsMetric ρ) (hσ : IsMetric σ)
    (hρc : IsCompleteMetric ρ) (hσc : IsCompleteMetric σ)
    (A : Set X) (B : Set Y)
    (hA : @Dense X (metricTopology ρ) A) (hB : @Dense Y (metricTopology σ) B)
    (f : A → B) (hf : Function.Bijective f)
    (hiso : IsIsometryWrt (restrictMetric ρ A) (restrictMetric σ B) f) :
    ∃ F : X → Y, Function.Bijective F ∧ IsIsometryWrt ρ σ F ∧
      ∀ a : A, F (a : X) = ((f a : B) : Y) := by
  let _tX : TopologicalSpace X := metricTopology ρ
  let _tY : TopologicalSpace Y := metricTopology σ
  have hρO : @IsMetricOn X (metricTopology ρ) ρ := ⟨hρ, rfl⟩
  have hσO : @IsMetricOn Y (metricTopology σ) σ := ⟨hσ, rfl⟩
  have hT2X : @T2Space X (metricTopology ρ) := t2Space_metricTopology hρ
  have hT2Y : @T2Space Y (metricTopology σ) := t2Space_metricTopology hσ
  -- The inverse of `f`, as a map `B → A`, with `f (φ b) = b`.
  obtain ⟨φ, hφ⟩ : ∃ φ : B → A, ∀ b, f (φ b) = b :=
    ⟨fun b => (Equiv.ofBijective f hf).symm b, fun b => Equiv.ofBijective_apply_symm_apply f hf b⟩
  have hφa : ∀ a : A, φ (f a) = a := fun a => hf.1 (hφ (f a))
  -- Step 1: `f`, viewed as a map `A → Y`, is uniformly continuous (it is an isometry).
  have hgu : UniformlyContinuousWrt (restrictMetric ρ A) σ (fun a : A => ((f a : B) : Y)) := by
    intro ε hε
    refine ⟨ε, hε, fun a a' haa' => ?_⟩
    have h1 := hiso a a'
    have h3 : σ ((f a : B) : Y) ((f a' : B) : Y) = restrictMetric ρ A a a' := h1
    show σ ((f a : B) : Y) ((f a' : B) : Y) < ε
    rw [h3]
    exact haa'
  -- Step 2: the inverse `B → X` is uniformly continuous (it is an isometry).
  have hinv : UniformlyContinuousWrt (restrictMetric σ B) ρ (fun b : B => ((φ b : A) : X)) := by
    intro ε hε
    refine ⟨ε, hε, fun b b' hbb' => ?_⟩
    have h1 := hiso (φ b) (φ b')
    rw [hφ b, hφ b'] at h1
    have h3 : ρ ((φ b : A) : X) ((φ b' : A) : X) = σ (b : Y) (b' : Y) := h1.symm
    show ρ ((φ b : A) : X) ((φ b' : A) : X) < ε
    rw [h3]
    exact hbb'
  -- Step 3: extend `f` and its inverse by 4.3.17, using completeness of the target.
  obtain ⟨F0, hF0u, hF0A⟩ := @exists_uniformlyContinuous_extension_of_dense X Y (metricTopology ρ)
    (metricTopology σ) ρ σ hρO hσO hσc A hA (fun a : A => ((f a : B) : Y)) hgu
  obtain ⟨G0, hG0u, hG0B⟩ := @exists_uniformlyContinuous_extension_of_dense Y X (metricTopology σ)
    (metricTopology ρ) σ ρ hσO hρO hρc B hB (fun b : B => ((φ b : A) : X)) hinv
  have hFc := @continuous_of_uniformlyContinuousWrt' X Y ρ σ F0 hF0u
  have hGc := @continuous_of_uniformlyContinuousWrt' Y X σ ρ G0 hG0u
  -- Step 4: `F0` preserves distances. The map `(x, x') ↦ σ(F0 x, F0 x')` and `(x, x') ↦ ρ(x, x')`
  -- are continuous and agree on the dense set `A × A`, hence everywhere.
  have hσcont : Continuous (fun q : Y × Y => σ q.1 q.2) :=
    @continuous_metric_dist_prod Y (metricTopology σ) σ hσO
  have hρcont : Continuous (fun p : X × X => ρ p.1 p.2) :=
    @continuous_metric_dist_prod X (metricTopology ρ) ρ hρO
  have hφc : Continuous (fun p : X × X => σ (F0 p.1) (F0 p.2)) :=
    hσcont.comp ((hFc.comp continuous_fst).prodMk (hFc.comp continuous_snd))
  have hdense : Dense (A ×ˢ A : Set (X × X)) := by
    have := Dense.prod hA hA
    exact this
  have hI : ∀ x x' : X, σ (F0 x) (F0 x') = ρ x x' := by
    have key : ∀ p : X × X, σ (F0 p.1) (F0 p.2) = ρ p.1 p.2 := by
      refine @eq_of_dense_of_continuous (X × X) ℝ _ _ _ (A ×ˢ A) hdense
        (fun p : X × X => σ (F0 p.1) (F0 p.2)) (fun p : X × X => ρ p.1 p.2) hφc hρcont ?_
      intro p hp
      obtain ⟨ha, ha'⟩ := hp
      have e1 : F0 p.1 = ((f ⟨p.1, ha⟩ : B) : Y) := hF0A ⟨p.1, ha⟩
      have e2 : F0 p.2 = ((f ⟨p.2, ha'⟩ : B) : Y) := hF0A ⟨p.2, ha'⟩
      have e3 := hiso ⟨p.1, ha⟩ ⟨p.2, ha'⟩
      show σ (F0 p.1) (F0 p.2) = ρ p.1 p.2
      rw [e1, e2]
      exact e3
    intro x x'
    exact key (x, x')
  -- Step 5: `G0 ∘ F0 = id` and `F0 ∘ G0 = id`, by the same closed-set argument on dense sets.
  have hGF : ∀ x : X, G0 (F0 x) = x := by
    refine @eq_of_dense_of_continuous X X (metricTopology ρ) (metricTopology ρ) hT2X A hA
      (fun x => G0 (F0 x)) id (hGc.comp hFc) continuous_id ?_
    intro a ha
    have e1 : F0 a = ((f ⟨a, ha⟩ : B) : Y) := hF0A ⟨a, ha⟩
    show G0 (F0 a) = a
    rw [e1, hG0B (f ⟨a, ha⟩)]
    show ((φ (f ⟨a, ha⟩) : A) : X) = a
    rw [hφa ⟨a, ha⟩]
  have hFG : ∀ y : Y, F0 (G0 y) = y := by
    refine @eq_of_dense_of_continuous Y Y (metricTopology σ) (metricTopology σ) hT2Y B hB
      (fun y => F0 (G0 y)) id (hFc.comp hGc) continuous_id ?_
    intro b hb
    have e1 : G0 b = ((φ ⟨b, hb⟩ : A) : X) := hG0B ⟨b, hb⟩
    show F0 (G0 b) = b
    rw [e1, hF0A (φ ⟨b, hb⟩)]
    show ((f (φ ⟨b, hb⟩) : B) : Y) = b
    rw [hφ ⟨b, hb⟩]
  refine ⟨F0, ⟨fun x x' h => ?_, fun y => ⟨G0 y, hFG y⟩⟩, fun x y => hI x y, fun a => hF0A a⟩
  rw [← hGF x, ← hGF x', h]

end Engelking
