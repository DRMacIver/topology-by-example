/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSymmetricSeparation
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.AlphaFrechet
import Mathlib.Data.Nat.Nth

/-!
# Testing the α-properties on symmetrizable spaces

The line of common limits has an α-property exactly when the original space has it
at the chosen point. The discrete traces recover the original selection problem.
On the real traces, a single diagonal union almost contains every trace.

Consequently every implication between the α-properties can be tested on symmetrizable
σ-compact Fréchet–Urysohn spaces with a countable network. We can additionally require
sobriety, dense isolated points and a countable dispersion set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type} [TopologicalSpace X] {x : X} {k l : Kind}

/-- The selection requirement for a single point. -/
def AtPoint (k : Kind) (x : X) : Prop :=
  ∀ s : ℕ → Set X, (∀ n, (s n).Countable ∧ (s n).Infinite ∧ Converges x (s n)) →
    (k = .half → Pairwise (Disjoint on s)) →
    ∃ A ⊆ ⋃ n, s n, A.Countable ∧ A.Infinite ∧ Converges x A ∧ Captures s A k

namespace LimitLine

/-- Any α-property of the extension applies to the original selection problem at `x`. -/
theorem atPoint (h : Space k (LimitLine x)) : AtPoint k x := by
  intro s hs hd
  let f := (pt : X → LimitLine x)
  have hi : Injective f := fun _ _ e ↦ pt.inj e
  have hc (n : ℕ) : Converges (line 0) (f '' s n) := by
    intro U hu
    obtain ⟨V, hv, ho, hr⟩ := mem_nhds_iff.mp hu
    refine ((ho.2 0 hr _ (hs n).2.2).image f).subset ?_
    rintro _ ⟨⟨a, ha, rfl⟩, hn⟩
    exact ⟨a, ⟨ha, fun h' ↦ hn (hv h')⟩, rfl⟩
  obtain ⟨A, ha, hc, hin, ht, hk⟩ := h.out (line 0) (fun n ↦ f '' s n)
    (fun n ↦ ⟨(hs n).1.image f, (hs n).2.1.image hi.injOn, hc n⟩)
    (fun he _ _ hij ↦ disjoint_image_of_injective hi (hd he hij))
  rw [← image_iUnion] at ha
  have he := image_preimage_eq_of_subset (ha.trans (image_subset_range _ _))
  exact ⟨f ⁻¹' A, (image_subset_image_iff hi).mp (by rwa [he]), hc.preimage hi,
    .of_image f (by rwa [he]), (converges_iff.mp ht).1, captures_image hi (by rwa [he])⟩

/-- The real traces need not be infinite. Cut every one by the corresponding member
of a decreasing neighbourhood basis. -/
private theorem real_diagonal {r : ℝ} (t : ℕ → Set ℝ) (ht : ∀ n, Converges r (t n)) :
    ∃ B ⊆ ⋃ n, t n, Converges r B ∧ ∀ n, (t n \ B).Finite := by
  obtain ⟨U, hu⟩ := (𝓝 r).exists_antitone_basis
  refine ⟨⋃ n, t n ∩ U n, iUnion_mono fun _ ↦ inter_subset_left, ?_, ?_⟩
  · intro V hv
    obtain ⟨N, hn⟩ := hu.mem_iff.mp hv
    refine ((finite_Iio N).biUnion (t := fun n ↦ t n \ V) fun n _ ↦ ht n V hv).subset ?_
    rintro a ⟨ha, hv'⟩
    obtain ⟨n, ht', hu'⟩ := mem_iUnion.mp ha
    exact mem_iUnion₂.mpr ⟨n, lt_of_not_ge (fun h ↦ hv' (hn (hu.antitone h hu'))), ht', hv'⟩
  intro n
  exact (ht n _ (hu.mem n)).subset fun a ha ↦
    ⟨ha.1, fun h ↦ ha.2 (mem_iUnion.mpr ⟨n, ha.1, h⟩)⟩

/-- Either we can keep almost all of each discrete trace, or the infinite traces
can be listed without repetition and treated by the hypothesis at the point. -/
private theorem discrete_selection (h : AtPoint k x) (t : ℕ → Set X)
    (ht : ∀ n, (t n).Countable ∧ Converges x (t n))
    (hd : k = .half → Pairwise (Disjoint on t)) :
    ∃ A ⊆ ⋃ n, t n, Converges x A ∧
      ((∀ n, (t n \ A).Finite) ∨ (A.Infinite ∧ ∃ e : ℕ → ℕ, Injective e ∧
        (∀ n, (t n).Infinite → n ∈ range e) ∧ Captures (t ∘ e) A k)) := by
  let I := {n | (t n).Infinite}
  rcases I.finite_or_infinite with hf | hi
  · refine ⟨⋃ n ∈ I, t n, iUnion₂_subset fun n _ ↦ subset_iUnion t n, ?_, Or.inl ?_⟩
    · intro U hu
      refine (hf.biUnion (t := fun n ↦ t n \ U) fun n _ ↦ (ht n).2 U hu).subset ?_
      rintro a ⟨ha, ha'⟩
      obtain ⟨n, hn, hn'⟩ := mem_iUnion₂.mp ha
      exact mem_iUnion₂.mpr ⟨n, hn, hn', ha'⟩
    intro n
    rcases (t n).finite_or_infinite with hn | hn
    · exact hn.sdiff
    exact finite_empty.subset fun _ ha ↦ (ha.2 (mem_iUnion₂.mpr ⟨n, hn, ha.1⟩)).elim
  let e := Nat.nth (fun n ↦ (t n).Infinite)
  have he : Injective e := Nat.nth_injective hi
  obtain ⟨A, ha, -, hin, ht', hk⟩ := h (t ∘ e)
    (fun n ↦ ⟨(ht _).1, Nat.nth_mem_of_infinite hi n, (ht _).2⟩)
    (fun hk' _ _ hij ↦ hd hk' (he.ne hij))
  exact ⟨A, ha.trans (iUnion_subset fun n ↦ subset_iUnion t (e n)), ht',
    Or.inr ⟨hin, e, he, fun _ hn ↦ Nat.subset_range_nth hn, hk⟩⟩

omit [TopologicalSpace X] in
private theorem merge {s : ℕ → Set (LimitLine x)} (hs : ∀ n, (s n).Infinite)
    {A : Set X} {B : Set ℝ} (hb : ∀ n, (line ⁻¹' s n \ B).Finite)
    (ha : (∀ n, (pt ⁻¹' s n \ A).Finite) ∨ (A.Infinite ∧ ∃ e : ℕ → ℕ, Injective e ∧
      (∀ n, (pt ⁻¹' s n).Infinite → n ∈ range e) ∧ Captures (fun i ↦ pt ⁻¹' s (e i)) A k)) :
    (parts A B : Set (LimitLine x)).Infinite ∧ Captures s (parts A B) k := by
  let T := (parts A B : Set (LimitLine x))
  have hi : Injective (pt : X → LimitLine x) := fun _ _ e ↦ pt.inj e
  have almost (n) (h : (pt ⁻¹' s n \ A).Finite) : (s n \ T).Finite := by
    refine ((h.image (pt : X → LimitLine x)).union ((hb n).image line)).subset ?_
    rintro (a | r) hm
    · exact Or.inl ⟨a, hm, rfl⟩
    · exact Or.inr ⟨r, hm, rfl⟩
  have many (n) (h : (pt ⁻¹' s n \ A).Finite) : (s n ∩ T).Infinite := by
    simpa only [sdiff_sdiff_right_self] using (hs n).sdiff (almost n h)
  rcases ha with h | ⟨hin, e, he, her, hk⟩
  · refine ⟨(many 0 (h 0)).mono inter_subset_right, ?_⟩
    cases k
    · exact fun n ↦ almost n (h n)
    · exact infinite_univ.mono fun n _ ↦ almost n (h n)
    · exact fun n ↦ many n (h n)
    · exact infinite_univ.mono fun n _ ↦ many n (h n)
    · exact infinite_univ.mono fun n _ ↦ (many n (h n)).nonempty
  have sub (n) : pt '' (pt ⁻¹' s n ∩ A) ⊆ s n ∩ T := by
    rintro _ ⟨a, ha, rfl⟩
    exact ha
  refine ⟨(hin.image hi.injOn).mono (image_subset_iff.mpr Subset.rfl), ?_⟩
  cases k <;> simp only [Captures] at hk ⊢
  · intro n
    rcases (pt ⁻¹' s n).finite_or_infinite with hn | hn
    · exact almost n hn.sdiff
    obtain ⟨i, rfl⟩ := her n hn
    exact almost _ (hk i)
  · refine (hk.image he.injOn).mono ?_
    rintro _ ⟨i, hi', rfl⟩
    exact almost _ hi'
  · intro n
    rcases (pt ⁻¹' s n).finite_or_infinite with hn | hn
    · exact many n hn.sdiff
    obtain ⟨i, rfl⟩ := her n hn
    exact ((hk i).image hi.injOn).mono (sub _)
  · refine (hk.image he.injOn).mono ?_
    rintro _ ⟨i, hi', rfl⟩
    exact ((Set.Infinite.image hi.injOn hi').mono (sub _))
  · refine (hk.image he.injOn).mono ?_
    rintro _ ⟨i, hi', rfl⟩
    exact (Set.Nonempty.image pt hi').mono (sub _)

/-- For all five requirements, the extension has the property precisely when
the original space has it at the chosen point. -/
theorem space_iff : Space k (LimitLine x) ↔ AtPoint k x := by
  refine ⟨atPoint, fun h ↦ ⟨?_⟩⟩
  rintro (a | r) s hs hd
  · exact ((hs 0).2.1 (((hs 0).2.2 _ ((isOpen_pt a).mem_nhds rfl)).of_sdiff
      (finite_singleton _))).elim
  have hc (n) := converges_iff.mp (hs n).2.2
  have hi : Injective (pt : X → LimitLine x) := fun _ _ e ↦ pt.inj e
  obtain ⟨A, ha, hdA, hA⟩ := discrete_selection h (fun n ↦ pt ⁻¹' s n)
    (fun n ↦ ⟨(hs n).1.preimage hi, (hc n).1⟩)
    (fun he _ _ hij ↦ disjoint_left.mpr fun _ h₁ h₂ ↦ disjoint_left.mp (hd he hij) h₁ h₂)
  obtain ⟨B, hb, hdB, hB⟩ := real_diagonal (fun n ↦ line ⁻¹' s n) (fun n ↦ (hc n).2)
  have hsub : (parts A B : Set (LimitLine x)) ⊆ ⋃ n, s n := by
    rw [← preimage_iUnion] at ha hb
    rintro (a | t) hm
    · exact ha hm
    · exact hb hm
  obtain ⟨hin, hk⟩ := merge (k := k) (fun n ↦ (hs n).2.1) hB hA
  exact ⟨_, hsub, (countable_iUnion fun n ↦ (hs n).1).mono hsub, hin,
    converges_iff.mpr ⟨hdA, hdB⟩, hk⟩

end LimitLine

/-- Any implication between α-properties holds for all spaces if it holds for symmetrizable
σ-compact Fréchet–Urysohn spaces with a countable network, sobriety, dense isolated points
and a countable dispersion set. -/
theorem symmetrizable_test_iff :
    (∀ (Y : Type) [TopologicalSpace Y], Space k Y → Space l Y) ↔
    (∀ (Y : Type) [TopologicalSpace Y] [Develop.Symmetrizable Y] [T1Space Y]
      [FrechetUrysohnSpace Y] [SigmaCompactSpace Y] [CountableNetwork Y]
      [SoberSpace Y], DenseIsolatedPoints Y → HasCountableDispersionSet Y →
      ¬CoherentSpace Y → Space k Y → Space l Y) := by
  refine ⟨fun h Y _ _ _ _ _ _ _ _ _ _ ↦ h Y, fun h ↦ frechet_test_iff.mpr ?_⟩
  intro Y _ _ _ _ hy
  constructor
  intro y s hs hd
  have : Develop.Symmetrizable (LimitLine y) := LimitLine.symmetrizable
  have : T1Space (LimitLine y) := Develop.t1
  have : FrechetUrysohnSpace (LimitLine y) := LimitLine.frechet
  have : SigmaCompactSpace (LimitLine y) := LimitLine.sigmaCompact
  have : CountableNetwork (LimitLine y) := LimitLine.countableNetwork
  have : SoberSpace (LimitLine y) := LimitLine.sober
  exact LimitLine.atPoint (h (LimitLine y) (LimitLine.denseIsolated (hs 0).2.1 (hs 0).2.2)
    LimitLine.countableDispersion
    (LimitLine.not_coherent (hs 0).2.1 (hs 0).2.2) (LimitLine.space_iff.mpr (hy.out y))) s hs hd

end TopologyByExample.Alpha
