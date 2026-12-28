/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import TopologyByExample.OpenProblems.Resolved.Retractions
import Mathlib.Topology.UrysohnsLemma

/-!
# Networks of function sets for Gul'ko compact spaces

Suppose the space of continuous functions on a Tychonoff space `X` with the topology of
pointwise convergence is a Lindelöf `Σ`-space. There are countably many sets `N m` of functions such
that a family of functions has continuous limits along ultrafilters as soon as it is eventually in
each set `N m` which contains some fixed continuous function `f`. By choosing dense sequences in the
restrictions of these sets to finite subsets of `X` one gets a system of functions on `X`, and hence
retractions of `X`. The idea is due to S. P. Gul'ko.
This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. The generalization beyond compact domains for TBE-OP-3138 was written by
Codex (OpenAI's GPT-6 model) working under the direction of Evgenii Pavlov.
-/


public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Resolved.Retractions

/-- A countable network of sets of functions modulo compact sets of continuous functions. -/
@[expose] def Network {X : Type} [TopologicalSpace X] (N : ℕ → Set (X → ℝ)) : Prop :=
  ∀ f, Continuous f → ∀ (ι : Type) (𝒲 : Ultrafilter ι) (g : ι → X → ℝ),
    (∀ m, f ∈ N m → ∀ᶠ i in 𝒲, g i ∈ N m) →
      ∃ h, Continuous h ∧ ∀ x, Tendsto (fun i ↦ g i x) 𝒲 (𝓝 (h x))

/-- The countable network only requires the Lindelöf Σ property of the function space. -/
theorem exists_network_of_cp {X : Type} [TopologicalSpace X]
    (hX : IsLindelofSigmaSpace (CpSpace X)) : ∃ N : ℕ → Set (X → ℝ), Network N := by
  obtain ⟨-, K, M, _, _, F, φ, hK, -, hs, hm, hF, hφ, hsurj⟩ := hX
  let := TopologicalSpace.metrizableSpaceMetric M
  have : SecondCountableTopology M := UniformSpace.secondCountable_of_separable M
  have hb := TopologicalSpace.isBasis_countableBasis M
  obtain ⟨B, hB⟩ := ((TopologicalSpace.countable_countableBasis M).insert univ).exists_eq_range
    (insert_nonempty _ _)
  refine ⟨fun m ↦ {f | ∃ p : F, p.val.2 ∈ B m ∧ (φ p).val = f}, fun f hf ι 𝒲 g hg ↦ ?_⟩
  obtain ⟨⟨⟨k₀, μ₀⟩, h0⟩, hp0⟩ := hsurj ⟨f, hf⟩
  let 𝒜 : Filter (ι × F) := (comap Prod.fst (𝒲 : Filter ι) ⊓ comap (fun p ↦ p.2.val.2) (𝓝 μ₀)) ⊓
    𝓟 {p | (φ p.2).val = g p.1}
  have h𝒜 : NeBot 𝒜 := by
    rw [inf_neBot_iff]
    intro s hs s' hs'
    obtain ⟨s₁, ⟨W, hW, hWs⟩, s₂, ⟨U, hU, hUs⟩, rfl⟩ := mem_inf_iff.1 hs
    obtain ⟨V, hV, hμV, hVU⟩ := hb.mem_nhds_iff.1 hU
    obtain ⟨m, rfl⟩ : V ∈ range B := hB ▸ Or.inr hV
    obtain ⟨i, hi, p, hp, hpi⟩ := 𝒲.neBot.nonempty_of_mem
      (inter_mem hW (hg m ⟨_, hμV, congrArg Subtype.val hp0⟩))
    exact ⟨(i, p), ⟨hWs hi, hUs (hVU hp)⟩, hs' hpi⟩
  let 𝒱 : Ultrafilter (ι × F) := Ultrafilter.of 𝒜
  have h𝒱 : (𝒱 : Filter (ι × F)) ≤ 𝒜 := Ultrafilter.of_le _
  have h1 : Tendsto Prod.fst (𝒱 : Filter (ι × F)) 𝒲 :=
    tendsto_iff_comap.2 (h𝒱.trans (inf_le_left.trans inf_le_left))
  have h2 : Tendsto (fun p : ι × F ↦ p.2.val.2) 𝒱 (𝓝 μ₀) :=
    tendsto_iff_comap.2 (h𝒱.trans (inf_le_left.trans inf_le_right))
  have h3 : ∀ᶠ p in (𝒱 : Filter (ι × F)), (φ p.2).val = g p.1 :=
    h𝒱 (mem_inf_of_right (mem_principal_self _))
  obtain ⟨k, -, hk⟩ := isCompact_univ.ultrafilter_le_nhds (𝒱.map fun p : ι × F ↦ p.2.val.1)
    (by simp)
  have h4 : Tendsto (fun p : ι × F ↦ p.2.val) 𝒱 (𝓝 (k, μ₀)) := Tendsto.prodMk_nhds hk h2
  have h5 : (k, μ₀) ∈ F := hF.mem_of_tendsto h4 (Eventually.of_forall fun p ↦ p.2.property)
  have h6 : Tendsto (fun p : ι × F ↦ p.2) 𝒱 (𝓝 ⟨(k, μ₀), h5⟩) := tendsto_subtype_rng.2 h4
  refine ⟨(φ ⟨(k, μ₀), h5⟩).val, (φ ⟨(k, μ₀), h5⟩).property, fun x ↦ ?_⟩
  have h7 : Tendsto (fun p : ι × F ↦ (φ p.2).val x) 𝒱 (𝓝 ((φ ⟨(k, μ₀), h5⟩).val x)) :=
    (((continuous_apply x).comp (continuous_subtypeVal.comp hφ)).tendsto _).comp h6
  have h8 : Tendsto (fun p : ι × F ↦ g p.1 x) 𝒱 (𝓝 ((φ ⟨(k, μ₀), h5⟩).val x)) :=
    h7.congr' (h3.mono fun p hp ↦ congrFun hp x)
  have h9 : (𝒱.map Prod.fst : Ultrafilter ι) = 𝒲 := Ultrafilter.coe_le_coe.1 h1
  rw [← h9]
  exact h8

/-- A Gul'ko compact space has a network. -/
theorem exists_network {X : Type} [TopologicalSpace X] (hX : IsGulkoCompact X) :
    ∃ N : ℕ → Set (X → ℝ), Network N := by
  exact exists_network_of_cp hX.2.2

variable {X : Type} [TopologicalSpace X] {N : ℕ → Set (X → ℝ)}

/-- The continuous functions with values in `[-1, 1]` in finitely many of the sets. -/
private def part (N : ℕ → Set (X → ℝ)) (E : Finset ℕ) : Set (X → ℝ) :=
  {f | (Continuous f ∧ ∀ x, |f x| ≤ 1) ∧ ∀ m ∈ E, f ∈ N m}

private theorem exists_seq (N : ℕ → Set (X → ℝ)) (P : Finset X) (E : Finset ℕ) :
    ∃ a : ℕ → X → ℝ, (∀ n, Continuous (a n) ∧ ∀ x, |a n x| ≤ 1) ∧
      ∀ s ∈ part N E, ∀ ε > 0, ∃ n, a n ∈ part N E ∧ ∀ x ∈ P, |a n x - s x| < ε := by
  rcases (part N E).eq_empty_or_nonempty with h0 | hne
  · exact ⟨fun _ _ ↦ 0, fun _ ↦ ⟨continuous_const, by simp⟩, by simp [h0]⟩
  let r : (X → ℝ) → (P → ℝ) := fun s x ↦ s x
  obtain ⟨c, hcs, hcc, hcd⟩ := (TopologicalSpace.IsSeparable.of_separableSpace
    (r '' part N E)).exists_countable_dense_subset
  have hcne : c.Nonempty := by
    rw [← closure_nonempty_iff]
    exact (hne.image r).mono hcd
  obtain ⟨b, hb⟩ := hcc.exists_eq_range hcne
  have hbS (n : ℕ) : ∃ s ∈ part N E, r s = b n := hcs (hb ▸ mem_range_self n)
  choose a haS ha using hbS
  refine ⟨a, fun n ↦ (haS n).1, fun s hs ε hε ↦ ?_⟩
  obtain ⟨y, hy, hsy⟩ := Metric.mem_closure_iff.1 (hcd (mem_image_of_mem r hs)) ε hε
  rw [hb] at hy
  obtain ⟨n, rfl⟩ := hy
  refine ⟨n, haS n, fun x hx ↦ ?_⟩
  have h1 := (dist_pi_lt_iff hε).1 hsy ⟨x, hx⟩
  rw [← ha n, dist_comm, Real.dist_eq] at h1
  exact h1

/-- A continuous function agrees on the closure of `A` with a continuous limit of the functions
chosen for finite subsets of `A`. -/
private theorem exists_limit (hN : Network N) {a : Finset X → Finset ℕ → ℕ → X → ℝ}
    (ha : ∀ P E, ∀ s ∈ part N E, ∀ ε > 0, ∃ n, a P E n ∈ part N E ∧
      ∀ x ∈ P, |a P E n x - s x| < ε) (A : Set X) {s : X → ℝ} (hs : Continuous s)
    (hs1 : ∀ x, |s x| ≤ 1) : ∃ h : X → ℝ, (∀ x ∈ closure A, h x = s x) ∧
      ∀ x y, (∀ (P : Finset X) E n, (P : Set X) ⊆ A → a P E n x = a P E n y) → h x = h y := by
  classical
  let E (k : ℕ) : Finset ℕ := (Finset.range k).filter fun m ↦ s ∈ N m
  have hE (k) : s ∈ part N (E k) := ⟨⟨hs, hs1⟩, fun m hm ↦ (Finset.mem_filter.1 hm).2⟩
  choose n hn hnP using fun (P : Finset X) (k : ℕ) ↦
    ha P (E k) s (hE k) (1 / ((k : ℝ) + 1)) (by positivity)
  let Q : Finset A × ℕ → Finset X := fun p ↦ p.1.map (Function.Embedding.subtype _)
  have hQ (p) : (Q p : Set X) ⊆ A := by
    intro x hx
    obtain ⟨y, -, rfl⟩ := Finset.mem_map.1 hx
    exact y.property
  let b : Finset A × ℕ → X → ℝ := fun p ↦ a (Q p) (E p.2) (n (Q p) p.2)
  let 𝒲 : Ultrafilter (Finset A × ℕ) := Ultrafilter.of atTop
  have h𝒲 : (𝒲 : Filter (Finset A × ℕ)) ≤ atTop := Ultrafilter.of_le atTop
  obtain ⟨h, hh, hpt⟩ := hN s hs _ 𝒲 b fun m hm ↦ by
    filter_upwards [h𝒲 (eventually_ge_atTop (∅, m + 1))] with p hp
    exact (hn (Q p) p.2).2 m (Finset.mem_filter.2 ⟨Finset.mem_range.2 hp.2, hm⟩)
  refine ⟨h, ?_, fun x y hxy ↦ ?_⟩
  · have hA : A ⊆ {x | h x = s x} := by
      intro x hx
      have h1 : Tendsto (fun p ↦ b p x) 𝒲 (𝓝 (s x)) := by
        rw [Metric.tendsto_nhds]
        intro ε hε
        obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
        filter_upwards [h𝒲 (eventually_ge_atTop ({⟨x, hx⟩}, m))] with p hp
        have hxQ : x ∈ Q p := Finset.mem_map.2 ⟨⟨x, hx⟩, hp.1 (Finset.mem_singleton_self _), rfl⟩
        rw [Real.dist_eq]
        exact ((hnP (Q p) p.2 x hxQ).trans_le (Nat.one_div_le_one_div hp.2)).trans hm
      exact tendsto_nhds_unique (hpt x) h1
    exact fun x hx ↦ closure_minimal hA (isClosed_eq hh hs) hx
  · exact tendsto_nhds_unique (hpt x) ((hpt y).congr fun p ↦ (hxy _ _ _ (hQ p)).symm)

/-- A network gives a system on any Tychonoff domain. -/
theorem Network.system_of_t35 [T35Space X] (hN : Network N) :
    Nonempty (System X) := by
  choose a haS ha using fun (P : Finset X) (E : Finset ℕ) ↦ exists_seq N P E
  exact ⟨{
    T := Finset X × Finset ℕ × ℕ
    fn := fun t ↦ a t.1 t.2.1 t.2.2
    supp := fun t ↦ t.1
    continuous_fn := fun t ↦ (haS _ _ _).1
    abs_le := fun t ↦ (haS _ _ _).2
    countable := fun P ↦ by
      refine ((P.powerset.countable_toSet).prod
        (countable_univ (α := Finset ℕ × ℕ))).mono fun t ht ↦ ?_
      exact ⟨Finset.mem_coe.2 (Finset.mem_powerset.2 ht), mem_univ _⟩
    separates := fun A x y hx hy h ↦ by
      by_contra hne
      obtain ⟨s, hs, h0, h1⟩ := CompletelyRegularSpace.completely_regular_isOpen x
        {y}ᶜ isClosed_singleton.isOpen_compl hne
      have h0' : (s x : ℝ) = 0 := by rw [h0]; rfl
      have h1' : (s y : ℝ) = 1 := by rw [h1 (by simp)]; rfl
      obtain ⟨g, hg, hg'⟩ := exists_limit hN ha A (continuous_subtypeVal.comp hs)
        (fun z ↦ by simpa only [Function.comp_apply, abs_of_nonneg (s z).property.1]
          using (s z).property.2)
      have h2 := hg' x y fun P E n hP ↦ h (P, E, n) hP
      simp only [hg x hx, hg y hy, Function.comp_apply, h0', h1'] at h2
      exact zero_ne_one h2 }⟩

/-- A compact Hausdorff space with a network has a system of functions. -/
theorem Network.nonempty_system [CompactSpace X] [T2Space X] (hN : Network N) :
    Nonempty (System X) := by
  have : T35Space X := {}
  exact hN.system_of_t35

end TopologyByExample.OpenProblems.Resolved.Retractions
