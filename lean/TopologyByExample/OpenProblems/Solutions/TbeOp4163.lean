/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

/-!
# The product of two `ω`-narrow subsets of a paratopological group is `ω`-narrow

We prove `ArhangelskiiTkachenkoGroups1.At519ProductTwoOmegaNarrowSubsetsParaOmegaNarrow`, Open
Problem 5.1.9 of Arhangel'skii and Tkachenko: if `A` and `B` are `ω`-narrow subsets of a
(Hausdorff) paratopological group `G`, then `A · B` is `ω`-narrow in `G`. This is Theorem 3.2 of
F. Lin and R. Shen, *On rectifiable spaces and paratopological groups*, Topology Appl. 158 (2011);
the Hausdorff hypothesis is not used.

## Proof

Let `U` be an open neighbourhood of `1` and choose an open `V ∋ 1` with `V · V ⊆ U`.

* Left translates. Cover `B` by countably many sets `c V`, `c ∈ C`. For each `c`, the set
  `W_c = {x | c⁻¹ x c ∈ V}` is an open neighbourhood of `1`; cover `A` by countably many sets
  `d W_c`, `d ∈ K_c`. If `a ∈ d W_c` and `b ∈ c V`, then `a b = d c (c⁻¹ (d⁻¹ a) c) (c⁻¹ b)` lies
  in `(d c) V V ⊆ (d c) U`. So the countable set `⋃_c K_c c` works.
* Right translates, symmetrically: cover `A` by sets `V c`, put `W'_c = {x | c x c⁻¹ ∈ V}`,
  cover `B` by sets `W'_c d`, and observe that `a b ∈ V V (c d) ⊆ U (c d)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4163

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1

variable {G : Type} [Group G] [TopologicalSpace G]

/-- In a paratopological group, every open neighbourhood `U` of `1` contains `V · V` for some
open neighbourhood `V` of `1`. -/
theorem exists_open_mul_subset (hG : IsParatopologicalGroup G) {U : Set G} (hU : IsOpen U)
    (h1 : (1 : G) ∈ U) : ∃ V : Set G, IsOpen V ∧ (1 : G) ∈ V ∧ ∀ x ∈ V, ∀ y ∈ V, x * y ∈ U := by
  have : ContinuousMul G := ⟨hG⟩
  obtain ⟨V, hVo, hV1, hVU⟩ := exists_open_nhds_one_mul_subset (hU.mem_nhds h1)
  exact ⟨V, hVo, hV1, fun x hx y hy ↦ hVU (Set.mul_mem_mul hx hy)⟩

/-- In a paratopological group, `{x | g * x * h ∈ V}` is open whenever `V` is. -/
theorem isOpen_preimage_mul_mul (hG : IsParatopologicalGroup G) (g h : G) {V : Set G}
    (hV : IsOpen V) : IsOpen {x : G | g * x * h ∈ V} := by
  have : ContinuousMul G := ⟨hG⟩
  exact hV.preimage ((continuous_const.mul continuous_id).mul continuous_const)

/-- The product of two `ω`-narrow subsets of a paratopological group is covered by countably
many left translates of each open neighbourhood of `1`. -/
theorem left_cover (hG : IsParatopologicalGroup G) {A B : Set G} (hA : IsOmegaNarrowSubset A)
    (hB : IsOmegaNarrowSubset B) {U : Set G} (hU : IsOpen U) (h1 : (1 : G) ∈ U) :
    ∃ C : Set G, C.Countable ∧
      {g : G | ∃ a ∈ A, ∃ b ∈ B, g = a * b} ⊆ ⋃ g ∈ C, (fun x => g * x) '' U := by
  obtain ⟨V, hVo, hV1, hVU⟩ := exists_open_mul_subset hG hU h1
  obtain ⟨C, hC, hBC⟩ := (hB V hVo hV1).1
  have hW : ∀ c : G, ∃ K : Set G, K.Countable ∧
      A ⊆ ⋃ d ∈ K, (fun x => d * x) '' {x : G | c⁻¹ * x * c ∈ V} := fun c ↦
    (hA _ (isOpen_preimage_mul_mul hG c⁻¹ c hVo) (by simpa using hV1)).1
  choose K hK hAK using hW
  refine ⟨⋃ c ∈ C, (fun d => d * c) '' K c, hC.biUnion fun c _ ↦ (hK c).image _, ?_⟩
  rintro _ ⟨a, ha, b, hb, rfl⟩
  obtain ⟨c, hcC, v, hv, rfl⟩ := mem_iUnion₂.1 (hBC hb)
  obtain ⟨d, hdK, w, hw, rfl⟩ := mem_iUnion₂.1 (hAK c ha)
  simp only [mem_iUnion, mem_image, exists_prop]
  refine ⟨d * c, ⟨c, hcC, d, hdK, rfl⟩, c⁻¹ * w * c * v, hVU _ hw _ hv, by group⟩

/-- The product of two `ω`-narrow subsets of a paratopological group is covered by countably
many right translates of each open neighbourhood of `1`. -/
theorem right_cover (hG : IsParatopologicalGroup G) {A B : Set G} (hA : IsOmegaNarrowSubset A)
    (hB : IsOmegaNarrowSubset B) {U : Set G} (hU : IsOpen U) (h1 : (1 : G) ∈ U) :
    ∃ D : Set G, D.Countable ∧
      {g : G | ∃ a ∈ A, ∃ b ∈ B, g = a * b} ⊆ ⋃ g ∈ D, (fun x => x * g) '' U := by
  obtain ⟨V, hVo, hV1, hVU⟩ := exists_open_mul_subset hG hU h1
  obtain ⟨C, hC, hAC⟩ := (hA V hVo hV1).2
  have hW : ∀ c : G, ∃ P : Set G, P.Countable ∧
      B ⊆ ⋃ d ∈ P, (fun x => x * d) '' {x : G | c * x * c⁻¹ ∈ V} := fun c ↦
    (hB _ (isOpen_preimage_mul_mul hG c c⁻¹ hVo) (by simpa using hV1)).2
  choose P hP hBP using hW
  refine ⟨⋃ c ∈ C, (fun d => c * d) '' P c, hC.biUnion fun c _ ↦ (hP c).image _, ?_⟩
  rintro _ ⟨a, ha, b, hb, rfl⟩
  obtain ⟨c, hcC, v, hv, rfl⟩ := mem_iUnion₂.1 (hAC ha)
  obtain ⟨d, hdP, w, hw, rfl⟩ := mem_iUnion₂.1 (hBP c hb)
  simp only [mem_iUnion, mem_image, exists_prop]
  refine ⟨c * d, ⟨c, hcC, d, hdP, rfl⟩, v * (c * w * c⁻¹), hVU _ hv _ hw, by group⟩

/-- Open Problem 5.1.9 of Arhangel'skii and Tkachenko has a positive answer: the product of two
`ω`-narrow subsets of a Hausdorff paratopological group is `ω`-narrow. -/
theorem proved : ArhangelskiiTkachenkoGroups1.At519ProductTwoOmegaNarrowSubsetsParaOmegaNarrow :=
  fun _ _ _ _ _ hG _ hA hB _ hU h1 ↦ ⟨left_cover hG hA hB hU h1, right_cover hG hA hB hU h1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4163
