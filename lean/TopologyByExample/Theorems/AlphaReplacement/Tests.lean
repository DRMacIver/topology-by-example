/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaReplacement.Simulation

/-!
# Reading countably many extra conditions

Eventual membership in countably many sets can be read in one
Cantor coordinate. This covers points of countable character. For
an open subspace we can add one further test, namely staying in
that subspace eventually.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.SimulatesOn

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
  {x : X} {D : Set X}

/-- Any comparison can be followed by a topological embedding. -/
theorem embed (h : SimulatesOn x D Y) {i : Y → Z} (hi : IsEmbedding i) :
    SimulatesOn x D Z := by
  obtain ⟨f, hf⟩ := h
  exact ⟨i ∘ f, fun a ha ↦ (hf a ha).trans hi.tendsto_nhds_iff⟩

/-- A countable family of eventual membership tests. -/
theorem of_tests {M : Type*} [Countable M] (f : X → Y) (B : M → Set X)
    (hb : ∀ i, x ∈ B i)
    (h : ∀ a : ℕ → X, (∀ n, a n ∈ D) →
      (Tendsto a atTop (𝓝 x) ↔ Tendsto (f ∘ a) atTop (𝓝 (f x)) ∧
        ∀ i, ∀ᶠ n in atTop, a n ∈ B i)) : SimulatesOn x D (Y × (ℕ → Bool)) := by
  classical
  obtain ⟨e, he⟩ := exists_surjective_nat (Option M)
  let U (n : ℕ) := ((e n).map B).getD univ
  have hu (n) : x ∈ U n := by
    unfold U
    cases e n
    · exact mem_univ _
    exact hb _
  let g (a : X) (i : ℕ) := decide (a ∈ U i)
  refine ⟨fun a ↦ (f a, g a), fun a ha ↦ ?_⟩
  have hg (i) : Tendsto (fun n ↦ g (a n) i) atTop (𝓝 (g x i)) ↔
      ∀ᶠ n in atTop, a n ∈ U i := by
    simp only [g, hu, decide_true, nhds_discrete Bool, tendsto_pure, decide_eq_true_eq]
  rw [h a ha]
  constructor
  · rintro ⟨hf, ht⟩
    apply hf.prodMk_nhds
    apply tendsto_pi_nhds.mpr
    intro i
    apply (hg i).mpr
    unfold U
    cases e i
    · exact Eventually.of_forall fun _ ↦ mem_univ _
    exact ht _
  intro ht
  refine ⟨ht.fst_nhds, fun i ↦ ?_⟩
  obtain ⟨n, hn⟩ := he (some i)
  have he' := (hg n).mp (tendsto_pi_nhds.mp ht.snd_nhds n)
  simpa only [U, hn, Option.map_some, Option.getD_some] using he'

/-- At a point with countable character a constant Y-label suffices. -/
theorem of_first (y : Y) (h : (𝓝 x).IsCountablyGenerated) :
    SimulatesOn x D (Y × (ℕ → Bool)) := by
  obtain ⟨U, hu⟩ := (𝓝 x).exists_antitone_basis
  refine of_tests (fun _ ↦ y) U (fun i ↦ mem_of_mem_nhds (hu.mem i)) fun a _ ↦ ?_
  refine ⟨fun ht ↦ ⟨tendsto_const_nhds, fun i ↦ ht.eventually (hu.mem i)⟩,
    fun ⟨_, ht⟩ V hv ↦ ?_⟩
  obtain ⟨n, hn⟩ := hu.mem_iff.mp hv
  exact (ht n).mono fun _ h ↦ hn h

/-- Extending the comparison from an open neighbourhood takes one extra bit. -/
theorem of_open {i : Z → X} (hi : IsOpenEmbedding i) (z : Z) (hd : D.Countable)
    (h : Simulates Z (Y × (ℕ → Bool))) : SimulatesOn (i z) D (Y × (ℕ → Bool)) := by
  have : Nonempty Z := ⟨z⟩
  let r := invFun i
  have hr : LeftInverse r i := leftInverse_invFun hi.injective
  obtain ⟨f, hf⟩ := h z _ (hd.image r)
  let B : Option ℕ → Set X
    | none => range i
    | some m => {x | (f (r x)).2 m = (f z).2 m}
  refine of_tests (fun x ↦ (f (r x)).1) B ?_ fun a ha ↦ ?_
  · rintro (_ | j)
    · exact mem_range_self _
    exact congrArg (fun v ↦ (f v).2 j) (hr z)
  have ht : Tendsto a atTop (𝓝 (i z)) ↔ Tendsto (r ∘ a) atTop (𝓝 z) ∧
      ∀ᶠ n in atTop, a n ∈ range i := by
    have he (hm : ∀ᶠ n in atTop, a n ∈ range i) : i ∘ r ∘ a =ᶠ[atTop] a :=
      hm.mono fun n hn ↦ by
        obtain ⟨c, hc⟩ := hn
        exact congrArg (i ∘ r) hc.symm |>.trans ((congrArg i (hr c)).trans hc)
    rw [hi.isEmbedding.tendsto_nhds_iff]
    refine ⟨fun ht ↦ ?_, fun ⟨ht, hm⟩ ↦ ht.congr' (he hm)⟩
    have hm := ht.eventually (hi.isOpen_range.mem_nhds (mem_range_self z))
    exact ⟨ht.congr' (he hm).symm, hm⟩
  rw [ht, hf (r ∘ a) (fun n ↦ mem_image_of_mem _ (ha n)), hr z]
  have ht' (m) : Tendsto (fun n ↦ (f (r (a n))).2 m) atTop (𝓝 ((f z).2 m)) ↔
      ∀ᶠ n in atTop, a n ∈ B (some m) := by
    rw [nhds_discrete Bool, tendsto_pure]
    rfl
  constructor
  · rintro ⟨hg, hm⟩
    refine ⟨hg.fst_nhds, ?_⟩
    rintro (_ | m)
    · exact hm
    exact (ht' m).mp (tendsto_pi_nhds.mp hg.snd_nhds m)
  rintro ⟨hg, hm⟩
  exact ⟨hg.prodMk_nhds (tendsto_pi_nhds.mpr fun m ↦ (ht' m).mpr (hm (some m))), hm none⟩

end TopologyByExample.Alpha.SimulatesOn
