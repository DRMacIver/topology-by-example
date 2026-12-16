/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CuratedPruningPass1
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.SparseTwin027

/-!
# Curated-100 pruning pass 2 theorems

Three elementary implications resolving high-leverage curated-100 pairs and triples:

* `TopologyByExample.t0_hasDispersionPoint_soberSpace`: every $T_0$ space with a dispersion point
  is sober.
* `TopologyByExample.hasDispersionPoint_wellFilteredSpace`: every space with a dispersion point
  is well-filtered.
* `TopologyByExample.containsBetaNat_not_radialSpace`: no radial space contains a copy of
  $\beta\mathbb{N}$.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Filter Set Topology

namespace TopologyByExample

universe u

/-! ### 1. Every $T_0$ space with a dispersion point is sober -/

/-- Every $T_0$ space with a dispersion point is sober. -/
theorem t0_hasDispersionPoint_soberSpace {X : Type u} [TopologicalSpace X]
    [T0Space X] [HasDispersionPoint X] : SoberSpace X := by
  refine { toT0Space := inferInstance, sober := ?_ }
  intro F hFirr hFcl
  obtain ⟨p, hp⟩ := HasDispersionPoint.exists_point (X := X)
  by_cases hpF : p ∈ F
  · by_cases hFeq : closure ({p} : Set X) = F
    · exact ⟨p, hFeq⟩
    · have hsub : closure ({p} : Set X) ⊆ F :=
        closure_minimal (singleton_subset_iff.mpr hpF) hFcl
      have hne_diff : (F ∩ (closure ({p} : Set X))ᶜ).Nonempty := by
        by_contra hempty
        rw [not_nonempty_iff_eq_empty] at hempty
        apply hFeq
        exact Subset.antisymm hsub fun x hx ↦ by
          by_contra hxcl
          have : x ∈ F ∩ (closure ({p} : Set X))ᶜ := ⟨hx, hxcl⟩
          rw [hempty] at this
          exact this
      have hFU_irr : IsIrreducible (F ∩ (closure ({p} : Set X))ᶜ) := by
        refine ⟨hne_diff, fun U V hUo hVo hU hV ↦ ?_⟩
        have hFpre := hFirr.isPreirreducible
        have hU' : (F ∩ (U ∩ (closure ({p} : Set X))ᶜ)).Nonempty := by
          simpa [inter_assoc, inter_left_comm, inter_comm] using hU
        have hV' : (F ∩ (V ∩ (closure ({p} : Set X))ᶜ)).Nonempty := by
          simpa [inter_assoc, inter_left_comm, inter_comm] using hV
        obtain ⟨z, hzF, ⟨hzU, hzcl⟩, hzV, _⟩ :=
          hFpre (U ∩ (closure ({p} : Set X))ᶜ) (V ∩ (closure ({p} : Set X))ᶜ)
            (hUo.inter isClosed_closure.isOpen_compl)
            (hVo.inter isClosed_closure.isOpen_compl) hU' hV'
        exact ⟨z, ⟨hzF, hzcl⟩, hzU, hzV⟩
      have hFU_sub : F ∩ (closure ({p} : Set X))ᶜ ⊆ ({p} : Set X)ᶜ := fun z hz hzp ↦
        hz.2 (subset_closure (mem_singleton_iff.mpr hzp))
      have hFU_sing : (F ∩ (closure ({p} : Set X))ᶜ).Subsingleton :=
        hp _ hFU_sub hFU_irr.isPreirreducible.isPreconnected
      obtain ⟨y, hyF, hycl⟩ := hne_diff
      refine ⟨y, ?_⟩
      have hy_sub : closure ({y} : Set X) ⊆ F :=
        closure_minimal (singleton_subset_iff.mpr hyF) hFcl
      have hF_cov : F ⊆ closure ({y} : Set X) ∪ closure ({p} : Set X) := by
        intro z hz
        by_cases hzcl : z ∈ closure ({p} : Set X)
        · exact Or.inr hzcl
        · left
          have hzy : z = y := hFU_sing ⟨hz, hzcl⟩ ⟨hyF, hycl⟩
          rw [hzy]
          exact subset_closure rfl
      have hFy : F ⊆ closure ({y} : Set X) := by
        by_contra hnot
        obtain ⟨z, hzF, hzy⟩ := not_subset.mp hnot
        have h1 : (F ∩ (closure ({y} : Set X))ᶜ).Nonempty := ⟨z, hzF, hzy⟩
        have h2 : (F ∩ (closure ({p} : Set X))ᶜ).Nonempty := ⟨y, hyF, hycl⟩
        obtain ⟨w, hwF, hwy, hwp⟩ :=
          hFirr.isPreirreducible _ _ isClosed_closure.isOpen_compl
            isClosed_closure.isOpen_compl h1 h2
        rcases hF_cov hwF with h | h
        · exact hwy h
        · exact hwp h
      exact Subset.antisymm hy_sub hFy
  · have hFsub : F ⊆ ({p} : Set X)ᶜ := fun z hz hzp ↦ hpF (hzp ▸ hz)
    have hFsing : F.Subsingleton := hp F hFsub hFirr.isPreirreducible.isPreconnected
    obtain ⟨y, hyF⟩ := hFirr.nonempty
    refine ⟨y, Subset.antisymm
      (closure_minimal (singleton_subset_iff.mpr hyF) hFcl) (fun z hz ↦ ?_)⟩
    rw [hFsing hz hyF]
    exact subset_closure rfl

/-! ### 2. Every space with a dispersion point is well-filtered -/

/-- Every topological space with a dispersion point is well-filtered. -/
theorem hasDispersionPoint_wellFilteredSpace {X : Type u} [TopologicalSpace X]
    [HasDispersionPoint X] : WellFilteredSpace X := by
  by_cases hT0 : T0Space X
  · have : SoberSpace X := t0_hasDispersionPoint_soberSpace
    exact wellFilteredSpace_of_soberSpace
  · have : IndiscreteTopology X := indiscreteTopology_of_hasDispersionPoint_not_t0 hT0
    have : RegularSpace X := inferInstance
    exact regular_wellFilteredSpace

/-! ### 3. No radial space contains a copy of $\beta\mathbb{N}$ -/

/-- No radial topological space contains a topological copy of `βℕ`. -/
theorem containsBetaNat_not_radialSpace {X : Type u} [TopologicalSpace X]
    [hB : ContainsBetaNat X] : ¬ RadialSpace X := by
  intro hR
  obtain ⟨f, hf⟩ := hB.out
  let u : Ultrafilter ℕ := Ultrafilter.of (Filter.cofinite : Filter ℕ)
  have hu_free : ∀ n : ℕ, u ≠ pure n := by
    intro n h
    have h1 : ({n}ᶜ : Set ℕ) ∈ (Filter.cofinite : Filter ℕ) :=
      (Set.finite_singleton n).compl_mem_cofinite
    have h2 : ({n}ᶜ : Set ℕ) ∈ u := Ultrafilter.of_le _ h1
    rw [h] at h2
    exact h2 rfl
  let A : Set X := range (f ∘ (pure : ℕ → Ultrafilter ℕ))
  have hfu_cl : f u ∈ closure A := by
    have hcl : u ∈ closure (range (pure : ℕ → Ultrafilter ℕ)) := by
      rw [denseRange_pure.closure_eq]
      exact mem_univ u
    have hmap := image_closure_subset_closure_image hf.continuous ⟨u, hcl, rfl⟩
    simpa [A, range_comp] using hmap
  obtain ⟨S, hSne, hSlo, hSwf, hSA, hStend⟩ := hR.out A (f u) hfu_cl
  let : Nonempty S := hSne
  let : LinearOrder S := hSlo
  let : WellFoundedLT S := hSwf
  have hS_no_top : ∀ s : S, ∃ t : S, s < t := by
    intro s
    by_contra hmax
    push Not at hmax
    have hfu_mem : ∀ U : Set X, IsOpen U → f u ∈ U → s.val ∈ U := fun U hUo hU ↦ by
      obtain ⟨a, ha⟩ := eventually_atTop.mp (hStend.eventually (hUo.mem_nhds hU))
      exact ha s (hmax a)
    obtain ⟨n, hn⟩ := hSA s.property
    have hne : (pure n : Ultrafilter ℕ) ≠ u := (hu_free n).symm
    obtain ⟨V, W, _, hWo, hnV, huW, hdisj⟩ := t2_separation hne
    obtain ⟨U, hUo, hUpre⟩ := hf.isInducing.isOpen_iff.mp hWo
    have hfuU : f u ∈ U := by rwa [← mem_preimage, hUpre]
    have hsU : s.val ∈ U := hfu_mem U hUo hfuU
    have hnW : (pure n : Ultrafilter ℕ) ∈ W := by
      rw [← hUpre, mem_preimage]
      have : f (pure n) = s.val := hn
      rwa [this]
    exact Set.disjoint_left.mp hdisj hnV hnW
  have hA_count : A.Countable := countable_range _
  have hS_count : Countable S := (hA_count.mono hSA).to_subtype
  obtain ⟨enum, henum⟩ := exists_surjective_nat S
  let seq : ℕ → S := Nat.rec (enum 0) fun n prev ↦
    Classical.choose (hS_no_top (max prev (enum (n + 1))))
  have hseq_gt : ∀ n : ℕ, seq n < seq (n + 1) := fun n ↦
    lt_of_le_of_lt (le_max_left _ _)
      (Classical.choose_spec (hS_no_top (max (seq n) (enum (n + 1)))))
  have hseq_enum : ∀ n : ℕ, enum n ≤ seq n := by
    intro n
    cases n with
    | zero => exact le_rfl
    | succ k =>
      exact le_of_lt (lt_of_le_of_lt (le_max_right _ _)
        (Classical.choose_spec (hS_no_top (max (seq k) (enum (k + 1))))))
  have hseq_strict : StrictMono seq := strictMono_nat_of_lt_succ hseq_gt
  have hseq_cofinal : Tendsto seq atTop atTop := by
    rw [tendsto_atTop_atTop]
    intro s
    obtain ⟨n, rfl⟩ := henum s
    exact ⟨n, fun m hm ↦ (hseq_enum n).trans (hseq_strict.monotone hm)⟩
  have hval_tend : Tendsto (fun n ↦ (seq n).val) atTop (𝓝 (f u)) :=
    hStend.comp hseq_cofinal
  have hnat : ∀ n : ℕ, ∃ k : ℕ, f (pure k) = (seq n).val := fun n ↦ hSA (seq n).property
  choose g hg using hnat
  have hg_inj : Function.Injective g := by
    intro i j hij
    have h1 : (seq i).val = (seq j).val := by rw [← hg i, ← hg j, hij]
    exact hseq_strict.injective (Subtype.ext h1)
  have hg_tend : Tendsto (fun n ↦ (pure (g n) : Ultrafilter ℕ)) atTop (𝓝 u) := by
    rw [hf.isInducing.tendsto_nhds_iff]
    simpa [Function.comp_def, hg] using hval_tend
  let E : Set ℕ := range (fun n ↦ g (2 * n))
  rcases Ultrafilter.mem_or_compl_mem u E with hE | hEc
  · have hopen : IsOpen {v : Ultrafilter ℕ | E ∈ v} := ultrafilter_isOpen_basic E
    have hev : ∀ᶠ n in atTop, E ∈ (pure (g n) : Ultrafilter ℕ) :=
      hg_tend.eventually (hopen.mem_nhds hE)
    obtain ⟨N, hN⟩ := eventually_atTop.mp hev
    have hmem : g (2 * N + 1) ∈ E := hN (2 * N + 1) (by omega)
    obtain ⟨m, hm⟩ := hmem
    have hEq := hg_inj hm
    omega
  · have hopen : IsOpen {v : Ultrafilter ℕ | Eᶜ ∈ v} := ultrafilter_isOpen_basic Eᶜ
    have hev : ∀ᶠ n in atTop, Eᶜ ∈ (pure (g n) : Ultrafilter ℕ) :=
      hg_tend.eventually (hopen.mem_nhds hEc)
    obtain ⟨N, hN⟩ := eventually_atTop.mp hev
    have hnotmem : g (2 * N) ∉ E := hN (2 * N) (by omega)
    exact hnotmem ⟨N, rfl⟩

end TopologyByExample
