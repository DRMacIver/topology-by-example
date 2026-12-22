/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.Theorems.Consolidated.KorovinOrbits

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.Helpers.KorovinOrbits`

Consolidated from 1 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: KorovinOrbits/Korovin.lean
section _Consolidated_001

/-!
# Korovin groups: algebra, separation and pseudocompactness

Let `G` be a commutative group, `X` a topological space and `f : G → X` a Korovin mapping. Write
`Φ a = (x ↦ f (x * a))` for the orbit map, so that `KorovinGroup f` carries the topology induced by
`Φ` from the product `G → X`. This file proves:

* translations are continuous, because `Φ (g * a)` is `Φ a` followed by the coordinate
  permutation `x ↦ x * g`; when every element is its own inverse, inversion is the identity, so
  `KorovinGroup f` is a quasitopological group;
* `a ↦ f a` is continuous on `KorovinGroup f` (it is the coordinate of `Φ a` at `1`);
* a Korovin mapping is surjective, and if `X` has two points its orbit map is injective, so
  `KorovinGroup f` embeds in `G → X` and is Tychonoff whenever `G → X` is;
* if `X` is nonempty and `ℕ → X` is countably compact, then `KorovinGroup f` is feebly compact,
  hence pseudocompact.

The argument for the last point is our own and is direct: the finitely many coordinates
controlling a sequence of basic open sets form a countable set `C`; a feeble cluster point of the
corresponding cylinders in the countably compact power `C → X` is realised, by the Korovin
property, by a translate `Φ a`, and a second application of the Korovin property shows that `a`
is a feeble cluster point of the original open sets. Hernández and Tkachenko (Topology Appl. 153
(2006) 3615–3620) prove pseudocompactness of these groups instead with a Gleason-type
factorization theorem (their Theorem 1, from M. G. Tkachenko, Comment. Math. Univ. Carolin. 22
(1981)). The argument is not claimed to be new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Set Topology TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.KorovinOrbits

namespace KorovinGroup

variable {G : Type*} [CommGroup G] {X : Type*} [TopologicalSpace X] (f : G → X)

/-- The orbit map is inducing for the Korovin topology, by definition. -/
theorem isInducing_orbitMap :
    IsInducing (fun a : KorovinGroup f ↦ orbitMap f (toGroup f a)) := ⟨rfl⟩

/-- Left translations of a Korovin group are continuous. -/
theorem continuous_mul_left (g : KorovinGroup f) : Continuous (fun x : KorovinGroup f ↦ g * x) := by
  refine (isInducing_orbitMap f).continuous_iff.2 (continuous_pi fun y ↦ ?_)
  change Continuous (fun x : KorovinGroup f ↦ orbitMap f (toGroup f (g * x)) y)
  have : (fun x : KorovinGroup f ↦ orbitMap f (toGroup f (g * x)) y) =
      fun x ↦ orbitMap f (toGroup f x) (y * toGroup f g) := by
    funext x
    simp [orbitMap, map_mul, mul_assoc]
  rw [this]
  exact (continuous_apply _).comp (isInducing_orbitMap f).continuous

/-- A Korovin group of a group of exponent two is a quasitopological group. -/
theorem isQuasitopologicalGroup (hG : ∀ g : G, g * g = 1) :
    IsQuasitopologicalGroup (KorovinGroup f) := by
  refine ⟨⟨continuous_mul_left f, fun g ↦ ?_⟩, ?_⟩
  · simp_rw [mul_comm _ g]
    exact continuous_mul_left f g
  · have : (fun x : KorovinGroup f ↦ x⁻¹) = id := by
      funext x
      exact inv_eq_of_mul_eq_one_right (hG (toGroup f x))
    rw [this]
    exact continuous_id

/-- Evaluation of `f` is continuous on the Korovin group. -/
theorem continuous_eval : Continuous (fun a : KorovinGroup f ↦ f (toGroup f a)) := by
  have : (fun a : KorovinGroup f ↦ f (toGroup f a)) =
      fun a ↦ orbitMap f (toGroup f a) 1 := by
    funext a
    simp [orbitMap]
  rw [this]
  exact (continuous_apply _).comp (isInducing_orbitMap f).continuous

variable {f}

omit [TopologicalSpace X] in
/-- A Korovin mapping is surjective. -/
theorem surjective_of_isKorovin (hf : IsKorovin f) : Function.Surjective f := by
  intro x
  obtain ⟨a, ha⟩ := hf {1} (countable_singleton 1) (fun _ ↦ x)
  exact ⟨a, by simpa using ha 1 rfl⟩

omit [TopologicalSpace X] in
/-- If `X` has two distinct points, the orbit map of a Korovin mapping is injective. -/
theorem orbitMap_injective (hf : IsKorovin f) {x y : X} (hxy : x ≠ y) :
    Function.Injective (orbitMap f) := by
  classical
  intro a b hab
  by_contra hne
  obtain ⟨c, hc⟩ := hf {a, b} ((countable_singleton b).insert a)
    (fun m ↦ if m = a then x else y)
  have h1 : f (a * c) = x := by simpa using hc a (by simp)
  have h2 : f (b * c) = y := by simpa [Ne.symm hne] using hc b (by simp)
  have := congrFun hab c
  simp only [orbitMap, mul_comm c] at this
  exact hxy (h1.symm.trans (this.trans h2))

/-- If `X` has two distinct points and `G → X` is Tychonoff, the Korovin group of a Korovin
mapping is Tychonoff. -/
theorem t35Space [T35Space (G → X)] (hf : IsKorovin f) {x y : X} (hxy : x ≠ y) :
    T35Space (KorovinGroup f) :=
  Topology.IsEmbedding.t35Space
    ⟨isInducing_orbitMap f, (orbitMap_injective hf hxy).comp (toGroup f).injective⟩

/-- A neighbourhood of a point `a` of a Korovin group contains a cylinder: a finite set of
coordinates `I` and neighbourhoods `t i` of `f (i * a)` such that every `b` with
`f (i * b) ∈ t i` for `i ∈ I` lies in the neighbourhood. -/
theorem exists_finite_of_mem_nhds {a : KorovinGroup f} {Y : Set (KorovinGroup f)}
    (hY : Y ∈ 𝓝 a) : ∃ I : Set G, I.Finite ∧ ∃ t : G → Set X,
      (∀ i, t i ∈ 𝓝 (f (i * toGroup f a))) ∧
      ∀ b : KorovinGroup f, (∀ i ∈ I, f (i * toGroup f b) ∈ t i) → b ∈ Y := by
  rw [(isInducing_orbitMap f).nhds_eq_comap, mem_comap] at hY
  obtain ⟨S, hS, hSY⟩ := hY
  rw [nhds_pi, Filter.mem_pi] at hS
  obtain ⟨I, hI, t, ht, hIt⟩ := hS
  exact ⟨I, hI, t, ht, fun b hb ↦ hSY (hIt hb)⟩

/-- A countable power of `X` is countably compact if `ℕ → X` is and `X` is nonempty. -/
theorem countablyCompactSpace_pi_of_countable [Nonempty X]
    (hX : CountablyCompactSpace (ℕ → X)) (C : Type*) [Countable C] :
    CountablyCompactSpace (C → X) := by
  obtain ⟨j, hj⟩ := Countable.exists_injective_nat C
  have hs : Function.Surjective (fun p : ℕ → X ↦ p ∘ j) := fun q ↦
    ⟨Function.extend j q (fun _ ↦ Classical.arbitrary X), funext fun c ↦ hj.extend_apply _ _ c⟩
  have hc : Continuous (fun p : ℕ → X ↦ p ∘ j) := continuous_pi fun c ↦ continuous_apply (j c)
  rw [← isCountablyCompact_univ_iff, ← image_univ_of_surjective hs]
  exact hX.isCountablyCompact_univ.image hc

/-- If `X` is nonempty and `ℕ → X` is countably compact, the Korovin group of a Korovin mapping
into `X` is feebly compact. -/
theorem feeblyCompact [Nonempty X] (hf : IsKorovin f) (hX : CountablyCompactSpace (ℕ → X)) :
    FeeblyCompact (KorovinGroup f) := by
  classical
  intro U hU hne
  -- basic cylinders inside the `U n`
  have hcyl : ∀ n, ∃ a : KorovinGroup f, ∃ I : Set G, I.Finite ∧ ∃ t : G → Set X,
      (∀ i, t i ∈ 𝓝 (f (i * toGroup f a))) ∧
      ∀ b : KorovinGroup f, (∀ i ∈ I, f (i * toGroup f b) ∈ t i) → b ∈ U n := fun n ↦ by
    obtain ⟨a, ha⟩ := hne n
    exact ⟨a, exists_finite_of_mem_nhds ((hU n).mem_nhds ha)⟩
  choose a I hI t ht hIU using hcyl
  set C : Set G := ⋃ n, I n with hCdef
  have hC : C.Countable := countable_iUnion fun n ↦ (hI n).countable
  have hIC : ∀ n, I n ⊆ C := fun n ↦ subset_iUnion I n
  have : Countable C := hC.to_subtype
  have := countablyCompactSpace_pi_of_countable hX C
  -- the corresponding open cylinders in `C → X`
  set V : ℕ → Set (C → X) := fun n ↦
    ⋂ c ∈ (Subtype.val ⁻¹' I n : Set C), (fun p : C → X ↦ p c) ⁻¹' interior (t n c) with hVdef
  have hVo : ∀ n, IsOpen (V n) := fun n ↦
    ((hI n).preimage Subtype.val_injective.injOn).isOpen_biInter fun c _ ↦
      isOpen_interior.preimage (continuous_apply c)
  have hVne : ∀ n, (V n).Nonempty := fun n ↦
    ⟨fun c ↦ f (c * toGroup f (a n)), mem_iInter₂.2 fun c _ ↦
      mem_interior_iff_mem_nhds.2 (ht n c)⟩
  obtain ⟨p, hp⟩ := feeblyCompact_of_countablyCompactSpace V hVo hVne
  -- realise `p` by a translate
  obtain ⟨a₀, ha₀⟩ := hf C hC (fun g ↦ if hg : g ∈ C then p ⟨g, hg⟩ else Classical.arbitrary X)
  refine ⟨(toGroup f).symm a₀, fun Y hY ↦ ?_⟩
  obtain ⟨E, hE, s, hs, hEY⟩ := exists_finite_of_mem_nhds hY
  simp only [MulEquiv.apply_symm_apply] at hs
  have hW : (⋂ c ∈ (Subtype.val ⁻¹' E : Set C), (fun q : C → X ↦ q c) ⁻¹' s c) ∈ 𝓝 p := by
    refine (biInter_mem (hE.preimage Subtype.val_injective.injOn)).2 fun c _ ↦ ?_
    refine (continuous_apply c).continuousAt.preimage_mem_nhds ?_
    have := ha₀ c c.property
    simp only [Subtype.coe_prop, dite_true] at this
    rw [← this]
    exact hs c
  refine (hp _ hW).mono fun n ⟨z, hzW, hzV⟩ ↦ ?_
  obtain ⟨b, hb⟩ := hf (C ∪ E) (hC.union hE.countable)
    (fun g ↦ if hg : g ∈ C then z ⟨g, hg⟩ else f (g * a₀))
  refine ⟨(toGroup f).symm b, hEY _ fun j hj ↦ ?_, hIU n _ fun i hi ↦ ?_⟩
  · rw [MulEquiv.apply_symm_apply, hb j (Or.inr hj)]
    by_cases hjC : j ∈ C
    · simp only [hjC, dite_true]
      exact mem_iInter₂.1 hzW ⟨j, hjC⟩ hj
    · simp only [hjC, dite_false]
      exact mem_of_mem_nhds (hs j)
  · rw [MulEquiv.apply_symm_apply, hb i (Or.inl (hIC n hi))]
    simp only [hIC n hi, dite_true]
    exact interior_subset (mem_iInter₂.1 hzV ⟨i, hIC n hi⟩ hi)

/-- If `X` is nonempty and `ℕ → X` is countably compact, the Korovin group of a Korovin mapping
into `X` is pseudocompact. -/
theorem pseudocompactSpace [Nonempty X] (hf : IsKorovin f) (hX : CountablyCompactSpace (ℕ → X)) :
    PseudocompactSpace (KorovinGroup f) :=
  (feeblyCompact hf hX).pseudocompactSpace

end KorovinGroup

end TopologyByExample.OpenProblems.Solutions.KorovinOrbits

end
end _Consolidated_001
