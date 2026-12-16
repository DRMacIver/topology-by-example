/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# `TopologyByExample.Spaces.SparseTwin016`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.BetaNatCloud
section _Consolidated_001

/-!
# A strongly connected, totally path disconnected space containing `βℕ`

The points are those of `βℕ` (`Ultrafilter ℕ`) together with a "cloud" of points indexed by `ℝ`.
A set `U` is open when its trace on `βℕ` is open and, if `U` is nonempty, it contains all but
countably many cloud points.

* `βℕ` embeds: an open set `V` of `βℕ` is the trace of the open set `V ∪ cloud`.
* Strongly connected: if `f` is continuous and real-valued with `f x ≠ f y`, then the preimages of
  disjoint balls around `f x` and `f y` are nonempty open sets, hence each contains all but
  countably many cloud points, so they share a cloud point, which is absurd.
* Totally path disconnected: the space is `T₁`, and a compact set contains only finitely many
  cloud points (removing an infinite countable set of cloud points one at a time gives an open
  cover with no finite subcover). For a path `γ`, the preimage of the open set of cloud points is
  therefore also a finite union of closed fibres, hence clopen in `[0, 1]`. If it is everything,
  the fibre of `γ 0` is clopen too and `γ` is constant; if it is empty, `γ` is a path in the
  totally disconnected space `βℕ` and is constant.

The declarations are in the namespace `TopologyByExample.BetaNatCloud`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.BetaNatCloud

/-- Points of `βℕ` with a cloud of continuum many extra points. -/
inductive CP : Type
  /-- A point of `βℕ`. -/
  | beta (u : Ultrafilter ℕ) : CP
  /-- A cloud point. -/
  | cloud (r : ℝ) : CP

open CP

theorem beta_injective : Function.Injective beta := fun _ _ h ↦ by cases h; rfl

theorem cloud_injective : Function.Injective cloud := fun _ _ h ↦ by cases h; rfl

/-- Open sets: open trace on `βℕ`, and co-countable on the cloud when nonempty. -/
instance : TopologicalSpace CP where
  IsOpen U := IsOpen (beta ⁻¹' U) ∧ (U.Nonempty → {r | cloud r ∉ U}.Countable)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp⟩
  isOpen_inter U V hU hV := ⟨hU.1.inter hV.1, fun h ↦ ((hU.2 (h.mono inter_subset_left)).union
    (hV.2 (h.mono inter_subset_right))).mono fun r hr ↦ by
      by_contra h'
      simp only [mem_union, mem_ofPred_eq, not_or, not_not] at h'
      exact hr ⟨h'.1, h'.2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨z, u, huS, hzu⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun u hu ↦ (hS u hu).1
    · exact ((hS u huS).2 ⟨z, hzu⟩).mono
        (show {r | cloud r ∉ ⋃₀ S} ⊆ {r | cloud r ∉ u} from fun r hr hru ↦ hr ⟨u, huS, hru⟩)

theorem isOpen_iff {U : Set CP} :
    IsOpen U ↔ IsOpen (beta ⁻¹' U) ∧ (U.Nonempty → {r | cloud r ∉ U}.Countable) := Iff.rfl

/-- The complement of a countable set of cloud points is open. -/
theorem isOpen_compl_cloud_image {C : Set ℝ} (hC : C.Countable) : IsOpen (cloud '' C)ᶜ := by
  refine ⟨?_, fun _ ↦ hC.mono fun r hr ↦ ?_⟩
  · convert isOpen_univ
    ext u
    simp
  · simp only [mem_ofPred_eq, mem_compl_iff, not_not] at hr
    obtain ⟨s, hs, hsr⟩ := hr
    exact cloud_injective hsr ▸ hs

instance : T1Space CP := by
  refine ⟨fun z ↦ ?_⟩
  rw [← isOpen_compl_iff]
  cases z with
  | cloud r => simpa using isOpen_compl_cloud_image (countable_singleton r)
  | beta u =>
    refine ⟨?_, fun _ ↦ (countable_empty).mono fun r hr ↦ by simp at hr⟩
    convert (isClosed_singleton (x := u)).isOpen_compl using 1
    ext v
    simp [beta_injective.eq_iff]

theorem isEmbedding_beta : Topology.IsEmbedding beta := by
  refine ⟨⟨?_⟩, beta_injective⟩
  ext V
  rw [isOpen_induced_iff]
  constructor
  · intro hV
    refine ⟨{z | ∀ u, z = beta u → u ∈ V}, ⟨?_, fun _ ↦ ?_⟩, ?_⟩
    · convert hV using 1
      ext u
      simp [beta_injective.eq_iff]
    · exact countable_empty.mono fun r hr ↦ hr fun u h ↦ by cases h
    · ext u
      simp [beta_injective.eq_iff]
  · rintro ⟨U, hU, rfl⟩
    exact hU.1

instance : ContainsBetaNat CP := ⟨⟨beta, isEmbedding_beta⟩⟩

instance : StronglyConnectedSpace CP := by
  refine ⟨fun f x y ↦ ?_⟩
  by_contra hxy
  set ε := dist (f x) (f y) / 2 with hε
  have hpos : 0 < ε := by have := dist_pos.2 hxy; linarith
  have hx := (isOpen_iff.1 ((Metric.isOpen_ball (x := f x) (ε := ε)).preimage f.continuous)).2
    ⟨x, by simpa using hpos⟩
  have hy := (isOpen_iff.1 ((Metric.isOpen_ball (x := f y) (ε := ε)).preimage f.continuous)).2
    ⟨y, by simpa using hpos⟩
  obtain ⟨r, hr⟩ : ∃ r, r ∉ {r | cloud r ∉ f ⁻¹' Metric.ball (f x) ε} ∪
      {r | cloud r ∉ f ⁻¹' Metric.ball (f y) ε} := by
    by_contra h
    push Not at h
    exact not_countable_univ ((hx.union hy).mono fun r _ ↦ h r)
  simp only [mem_union, mem_ofPred_eq, not_or, not_not, mem_preimage, Metric.mem_ball] at hr
  rw [dist_comm (f (cloud r)) (f x), dist_comm (f (cloud r)) (f y)] at hr
  have := dist_triangle (f x) (f (cloud r)) (f y)
  rw [dist_comm (f (cloud r)) (f y)] at this
  linarith [hr.1, hr.2]

/-- A compact set contains only finitely many cloud points. -/
theorem finite_cloud_of_isCompact {K : Set CP} (hK : IsCompact K) : {r | cloud r ∈ K}.Finite := by
  by_contra hinf
  let e : ℕ ↪ {r | cloud r ∈ K} := (Set.infinite_coe_iff.2 hinf).natEmbedding _
  let c : ℕ → CP := fun n ↦ cloud (e n)
  have hc : Function.Injective c := cloud_injective.comp (Subtype.val_injective.comp e.injective)
  let O : ℕ → Set CP := fun n ↦ (range c \ {c n})ᶜ
  have hO : ∀ n, IsOpen (O n) := fun n ↦ by
    refine ⟨?_, fun _ ↦ (countable_range fun m ↦ (e m : ℝ)).mono ?_⟩
    · convert isOpen_univ
      ext u
      simp [O, c]
    · intro r hr
      simp only [O, c, mem_ofPred_eq, mem_compl_iff, not_not, Set.mem_sdiff, mem_range] at hr
      obtain ⟨⟨m, hm⟩, -⟩ := hr
      exact ⟨m, cloud_injective hm⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover O hO fun z _ ↦ by
    by_cases hz : z ∈ range c
    · obtain ⟨n, rfl⟩ := hz
      exact mem_iUnion.2 ⟨n, fun h ↦ h.2 rfl⟩
    · exact mem_iUnion.2 ⟨0, fun h ↦ hz h.1⟩
  obtain ⟨m, hm⟩ := t.exists_nat_subset_range
  have hmem : c (m + 1 + t.sup id) ∈ K := (e _).property
  obtain ⟨n, hn, hcn⟩ := mem_iUnion₂.1 (ht hmem)
  have hne : n ≠ m + 1 + t.sup id := fun h ↦ by
    have := Finset.le_sup (f := id) hn
    simp only [id] at this
    omega
  exact hcn ⟨mem_range_self _, fun h ↦ hne (hc h).symm⟩

instance : TotallyPathDisconnectedSpace CP := by
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  have hF := finite_cloud_of_isCompact (isCompact_range γ.continuous)
  have hcl : IsOpen (range cloud) := ⟨by convert isOpen_empty; ext; simp, fun _ ↦ by simp⟩
  let A : Set unitInterval := γ ⁻¹' range cloud
  have hAeq : A = γ ⁻¹' (cloud '' {r | cloud r ∈ range γ}) := by
    ext t
    simp only [A, mem_preimage, mem_range, mem_image, mem_ofPred_eq]
    constructor
    · rintro ⟨r, hr⟩
      exact ⟨r, ⟨t, hr.symm⟩, hr⟩
    · rintro ⟨r, -, hr⟩
      exact ⟨r, hr⟩
  have hA : IsClopen A := ⟨hAeq ▸ ((hF.image cloud).isClosed.preimage γ.continuous),
    hcl.preimage γ.continuous⟩
  rcases isClopen_iff.1 hA with hA0 | hA1
  · -- the path stays in `βℕ`
    have hsub : range γ ⊆ range beta := by
      rintro _ ⟨t, rfl⟩
      cases h : γ t with
      | beta u => exact ⟨u, rfl⟩
      | cloud r =>
        have : t ∈ A := ⟨r, h.symm⟩
        simp [hA0] at this
    have hpre : IsPreconnected (beta ⁻¹' range γ) := by
      rw [← isEmbedding_beta.isInducing.isPreconnected_image, image_preimage_eq_of_subset hsub]
      exact isPreconnected_range γ.continuous
    obtain ⟨u, hu⟩ := hsub ⟨0, γ.source⟩
    obtain ⟨v, hv⟩ := hsub ⟨1, γ.target⟩
    have huv := hpre.subsingleton
      (show u ∈ beta ⁻¹' range γ from ⟨0, γ.source.trans hu.symm⟩)
      (show v ∈ beta ⁻¹' range γ from ⟨1, γ.target.trans hv.symm⟩)
    calc x = beta u := hu.symm
      _ = beta v := by rw [huv]
      _ = y := hv
  · -- the path stays in the cloud
    let G : Set unitInterval := γ ⁻¹' {x}
    have hG : IsClopen G := by
      refine ⟨isClosed_singleton.preimage γ.continuous, ?_⟩
      have : Gᶜ = γ ⁻¹' (cloud '' {r | cloud r ∈ range γ} \ {x}) := by
        ext t
        have ht : t ∈ A := hA1 ▸ mem_univ t
        obtain ⟨r, hr⟩ := ht
        simp only [G, mem_compl_iff, mem_preimage, mem_singleton_iff, Set.mem_sdiff, mem_image,
          mem_ofPred_eq, mem_range]
        exact ⟨fun h ↦ ⟨⟨r, ⟨t, hr.symm⟩, hr⟩, h⟩, fun h ↦ h.2⟩
      rw [← isClosed_compl_iff, this]
      exact ((hF.image cloud).sdiff).isClosed.preimage γ.continuous
    rcases isClopen_iff.1 hG with hG0 | hG1
    · have : (0 : unitInterval) ∈ G := by simp [G]
      simp [hG0] at this
    · have : (1 : unitInterval) ∈ G := hG1 ▸ mem_univ _
      simpa [G] using this.symm

end TopologyByExample.BetaNatCloud

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.CountableClosureLine
section _Consolidated_002

/-!
# The real line with sets of countable closure deleted

`RefinedLine` is the real line with the topology whose open sets `W` are those such that each
`x ∈ W` has a neighbourhood `U \ D ⊆ W` with `U` open in the usual topology, `x ∉ D`, and the
usual closure of `D` countable. It refines the usual topology.

* It is sequentially discrete: if `u n → x`, the set `R` of terms different from `x` has
  countable usual closure (it lies in the compact set `{x} ∪ range u`), so `Rᶜ` is a
  neighbourhood of `x`.
* It is hereditarily separable: in a subset `S`, the points having a usual neighbourhood that
  meets `S` in a countable set form a countable set `S₀`; let `E` be a countable usually-dense
  subset of `S \ S₀`. If a basic set `U \ D` around `x ∈ S \ S₀` missed `E`, then `(S \ S₀) ∩ U`
  would lie in the usual closure of `E ∩ U ⊆ D`, which is countable, and `S ∩ U` would be
  countable.
* It is connected: for a clopen set `W`, the unions of the usual open sets `U` with `U \ D ⊆ W`
  (respectively `⊆ Wᶜ`) are disjoint, since a nonempty open set of reals is not countable; they
  are usual open sets covering the line, so one of them is empty.

The declarations are in the namespace `TopologyByExample.CountableClosureLine`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableClosureLine

/-- The real line, to be given the refined topology `RefinedLine.instTopologicalSpace`. -/
def RefinedLine : Type := ℝ

namespace RefinedLine

/-- The identity map from the refined line to the real line. -/
def toReal : RefinedLine → ℝ := id

/-- A neighbourhood condition: `U \ D` is a refined basic neighbourhood of `x` inside `W`. -/
def Basic (x : ℝ) (W : Set ℝ) : Prop :=
  ∃ U D : Set ℝ, IsOpen U ∧ (closure D).Countable ∧ x ∈ U ∧ x ∉ D ∧ U \ D ⊆ W

/-- The refined topology. -/
instance instTopologicalSpace : TopologicalSpace RefinedLine where
  IsOpen W := ∀ x ∈ W, Basic x W
  isOpen_univ x _ := ⟨univ, ∅, isOpen_univ, by simp, mem_univ x, notMem_empty x,
    subset_univ _⟩
  isOpen_inter W₁ W₂ h₁ h₂ x hx := by
    obtain ⟨U₁, D₁, hU₁, hD₁, hxU₁, hxD₁, hs₁⟩ := h₁ x hx.1
    obtain ⟨U₂, D₂, hU₂, hD₂, hxU₂, hxD₂, hs₂⟩ := h₂ x hx.2
    refine ⟨U₁ ∩ U₂, D₁ ∪ D₂, hU₁.inter hU₂, by rw [closure_union]; exact hD₁.union hD₂,
      ⟨hxU₁, hxU₂⟩, fun h ↦ h.elim hxD₁ hxD₂, fun y hy ↦ ⟨hs₁ ⟨hy.1.1, fun h ↦ hy.2 (Or.inl h)⟩,
        hs₂ ⟨hy.1.2, fun h ↦ hy.2 (Or.inr h)⟩⟩⟩
  isOpen_sUnion S hS x := by
    rintro ⟨W, hWS, hxW⟩
    obtain ⟨U, D, hU, hD, hxU, hxD, hs⟩ := hS W hWS x hxW
    exact ⟨U, D, hU, hD, hxU, hxD, hs.trans (subset_sUnion_of_mem hWS)⟩

/-- The open sets of the refined line. -/
theorem isOpen_iff {W : Set RefinedLine} : IsOpen W ↔ ∀ x ∈ W, Basic x W := Iff.rfl

/-- Usual open sets are open in the refined line. -/
theorem isOpen_of_isOpen {U : Set ℝ} (hU : IsOpen U) : IsOpen (toReal ⁻¹' U) :=
  fun x hx ↦ ⟨U, ∅, hU, by simp, hx, notMem_empty x, sdiff_subset⟩

/-- The complement of a set of countable usual closure is open in the refined line. -/
theorem isOpen_compl {D : Set ℝ} (hD : (closure D).Countable) :
    IsOpen (toReal ⁻¹' Dᶜ) :=
  fun x hx ↦ ⟨univ, D, isOpen_univ, hD, mem_univ x, hx, fun _ hy ↦ hy.2⟩

/-- The identity from the refined line to the real line is continuous. -/
theorem continuous_toReal : Continuous toReal :=
  continuous_def.2 fun _ hU ↦ isOpen_of_isOpen hU

/-- The refined line has the cardinality of the continuum. -/
theorem mk_eq : Cardinal.mk RefinedLine = Cardinal.continuum := Cardinal.mk_real

/-- The refined line is sequentially discrete. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace RefinedLine := by
  refine ⟨fun u x hux ↦ ?_⟩
  have hux' : Tendsto (fun n ↦ toReal (u n)) atTop (𝓝 (toReal x)) :=
    (continuous_toReal.tendsto x).comp hux
  let R : Set ℝ := range (fun n ↦ toReal (u n)) \ {toReal x}
  have hR : (closure R).Countable := by
    have hK : IsClosed (insert (toReal x) (range fun n ↦ toReal (u n))) :=
      hux'.isCompact_insert_range.isClosed
    refine ((countable_range fun n ↦ toReal (u n)).insert (toReal x)).mono ?_
    exact closure_minimal (sdiff_subset.trans (subset_insert _ _)) hK
  have hxR : toReal x ∉ R := fun h ↦ h.2 rfl
  filter_upwards [hux ((isOpen_compl hR).mem_nhds hxR)] with n hn
  by_contra hne
  exact hn ⟨⟨n, rfl⟩, hne⟩

/-- A nonempty usual open set of reals is not contained in a countable set. -/
theorem not_subset_of_countable {U D : Set ℝ} (hU : IsOpen U) (hne : U.Nonempty)
    (hD : D.Countable) : ¬ U ⊆ D := fun h ↦ by
  obtain ⟨y, hyU, hyD⟩ := (hD.dense_compl ℝ).inter_open_nonempty U hU hne
  exact hyD (h hyU)

/-- Every subset of the refined line contains a countable subset whose refined closure contains
it. -/
theorem exists_countable_subset_closure (S : Set RefinedLine) :
    ∃ C ⊆ S, C.Countable ∧ S ⊆ closure C := by
  classical
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis ℝ
  let S₀ : Set ℝ := {x | x ∈ S ∧ ∃ U : Set ℝ, IsOpen U ∧ x ∈ U ∧ (U ∩ S).Countable}
  have hS₀ : S₀.Countable := by
    refine ((hbc.mono (sep_subset b fun V ↦ (V ∩ S).Countable)).biUnion
      fun V hV ↦ hV.2).mono ?_
    rintro x ⟨hxS, U, hU, hxU, hUS⟩
    obtain ⟨V, hVb, hxV, hVU⟩ := hb.exists_subset_of_mem_open hxU hU
    have hVS : (V ∩ S).Countable := hUS.mono (inter_subset_inter_left _ hVU)
    exact mem_biUnion (x := V) ⟨hVb, hVS⟩ ⟨hxV, hxS⟩
  let K : Set ℝ := (S : Set ℝ) \ S₀
  obtain ⟨E, hEK, hEc, hKE⟩ :=
    (IsSeparable.of_separableSpace K).exists_countable_dense_subset
  refine ⟨S₀ ∪ E, union_subset (fun x hx ↦ hx.1) fun x hx ↦ (hEK hx).1, hS₀.union hEc,
    fun x hxS ↦ ?_⟩
  rw [mem_closure_iff]
  intro W hW hxW
  by_cases hx₀ : (x : ℝ) ∈ S₀
  · exact ⟨x, hxW, Or.inl hx₀⟩
  obtain ⟨U, D, hU, hD, hxU, hxD, hUW⟩ := hW x hxW
  by_contra hempty
  have hEUD : E ∩ U ⊆ closure D := by
    intro e he
    by_contra heD
    exact hempty ⟨e, hUW ⟨he.2, fun h ↦ heD (subset_closure h)⟩, Or.inr he.1⟩
  have hKU : K ∩ U ⊆ closure D := by
    intro k hk
    have : k ∈ closure (E ∩ U) := by
      rw [inter_comm]
      exact hU.inter_closure ⟨hk.2, hKE hk.1⟩
    exact closure_minimal hEUD isClosed_closure this
  exact hx₀ ⟨hxS, U, hU, hxU, (hS₀.union hD).mono fun y hy ↦ by
    by_cases hy₀ : y ∈ S₀
    · exact Or.inl hy₀
    · exact Or.inr (hKU ⟨⟨hy.2, hy₀⟩, hy.1⟩)⟩

/-- The refined line is hereditarily separable. -/
theorem hereditarilySeparableSpace : HereditarilySeparableSpace RefinedLine := by
  refine ⟨fun S ↦ ?_⟩
  obtain ⟨C, hCS, hCc, hSC⟩ := exists_countable_subset_closure S
  refine ⟨⟨Subtype.val ⁻¹' C, hCc.preimage Subtype.val_injective, ?_⟩⟩
  rw [Subtype.dense_iff]
  refine hSC.trans (closure_mono fun y hy ↦ ⟨⟨y, hCS hy⟩, hy, rfl⟩)

/-- The refined line is countably tight. -/
theorem countablyTightSpace : CountablyTightSpace RefinedLine := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨C, hCA, hCc, hAC⟩ := exists_countable_subset_closure A
  exact ⟨C, hCA, hCc, closure_minimal hAC isClosed_closure hx⟩

/-- The refined line is connected. -/
theorem preconnectedSpace : PreconnectedSpace RefinedLine := by
  refine preconnectedSpace_iff_clopen.2 fun W hW ↦ ?_
  let E₁ : Set ℝ := ⋃₀ {U | IsOpen U ∧ ∃ D : Set ℝ, (closure D).Countable ∧ U \ D ⊆ W}
  let E₂ : Set ℝ := ⋃₀ {U | IsOpen U ∧ ∃ D : Set ℝ, (closure D).Countable ∧ U \ D ⊆ Wᶜ}
  have hE₁ : IsOpen E₁ := isOpen_sUnion fun U hU ↦ hU.1
  have hE₂ : IsOpen E₂ := isOpen_sUnion fun U hU ↦ hU.1
  have hW₁ : (W : Set ℝ) ⊆ E₁ := fun x hx ↦ by
    obtain ⟨U, D, hU, hD, hxU, -, hs⟩ := hW.2 x hx
    exact ⟨U, ⟨hU, D, hD, hs⟩, hxU⟩
  have hW₂ : (Wᶜ : Set ℝ) ⊆ E₂ := fun x hx ↦ by
    obtain ⟨U, D, hU, hD, hxU, -, hs⟩ := hW.1.isOpen_compl x hx
    exact ⟨U, ⟨hU, D, hD, hs⟩, hxU⟩
  have hdisj : E₁ ∩ E₂ = ∅ := by
    refine eq_empty_of_forall_notMem fun y ⟨⟨U₁, ⟨hU₁, D₁, hD₁, hs₁⟩, hy₁⟩,
      ⟨U₂, ⟨hU₂, D₂, hD₂, hs₂⟩, hy₂⟩⟩ ↦ ?_
    refine not_subset_of_countable (hU₁.inter hU₂) ⟨y, hy₁, hy₂⟩
      ((hD₁.union hD₂).mono (union_subset_union subset_closure subset_closure)) ?_
    intro z hz
    by_contra hzD
    have hz₁ : z ∈ W := hs₁ ⟨hz.1, fun h ↦ hzD (Or.inl h)⟩
    exact hs₂ ⟨hz.2, fun h ↦ hzD (Or.inr h)⟩ hz₁
  have hcov : E₁ ∪ E₂ = univ := eq_univ_of_forall fun x ↦ by
    by_cases hx : x ∈ (W : Set ℝ)
    · exact Or.inl (hW₁ hx)
    · exact Or.inr (hW₂ hx)
  have hclopen : IsClopen E₁ := by
    refine ⟨?_, hE₁⟩
    have : E₁ᶜ = E₂ := by
      ext x
      constructor
      · intro hx
        have : x ∈ E₁ ∪ E₂ := hcov ▸ mem_univ x
        exact this.resolve_left hx
      · intro hx h₁
        have : x ∈ E₁ ∩ E₂ := ⟨h₁, hx⟩
        rw [hdisj] at this
        exact this
    rw [← isOpen_compl_iff, this]
    exact hE₂
  rcases isClopen_iff.1 hclopen with h | h
  · left
    exact eq_empty_of_subset hW₁ h
  · right
    have hE₂e : E₂ = ∅ := by rw [h, univ_inter] at hdisj; exact hdisj
    exact compl_empty_iff.1 (eq_empty_of_subset hW₂ hE₂e)

end RefinedLine

end TopologyByExample.CountableClosureLine

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.SeqReal
section _Consolidated_003

/-!
# A hereditarily separable, sequentially discrete refinement of the real line

The space `TopologyByExample.SeqReal`.

Refine the euclidean topology of `ℝ` by declaring open every set `U \ F` with `U` euclidean open and
`F` an arbitrary set whose euclidean closure is countable (for instance any subset of a
convergent sequence together with its limit). Then:

* every set with countable euclidean closure is closed, so a convergent sequence, whose values
  other than its limit form such a set, eventually equals its limit;
* an infinite compact set would contain an injective euclidean-convergent sequence, whose values
  other than the euclidean limit form an infinite closed discrete subset; so compact sets are
  finite and the uncountable space is not σ-compact;
* every subspace `S` is separable: take a countable euclidean-dense subset of `S` together with
  the countable traces `S ∩ (p, q)` for rational `p < q`. If a neighbourhood `(p, q) \ F` of a
  point of `S` missed this set, `S ∩ (p, q)` would be uncountable and contained in the euclidean
  closure of `F`, which is countable.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

/-- The real line with the refined topology. -/
def SeqReal : Type := ℝ

namespace SeqReal

/-- The underlying real number. -/
def toR : SeqReal → ℝ := id

theorem toR_injective : Function.Injective toR := fun _ _ h ↦ h

/-- Open sets: around each point, a euclidean open set minus a set with countable closure. -/
instance : TopologicalSpace SeqReal where
  IsOpen O := ∀ x ∈ O, ∃ U F : Set ℝ, IsOpen U ∧ (closure F).Countable ∧ toR x ∈ U ∧
    toR x ∉ F ∧ ∀ y, toR y ∈ U → toR y ∉ F → y ∈ O
  isOpen_univ x _ := ⟨univ, ∅, isOpen_univ, by simp, mem_univ _, notMem_empty _,
    fun y _ _ ↦ mem_univ y⟩
  isOpen_inter s t hs ht x hx := by
    obtain ⟨U, F, hU, hF, hxU, hxF, hs'⟩ := hs x hx.1
    obtain ⟨V, G, hV, hG, hxV, hxG, ht'⟩ := ht x hx.2
    refine ⟨U ∩ V, F ∪ G, hU.inter hV, by rw [closure_union]; exact hF.union hG, ⟨hxU, hxV⟩,
      fun h ↦ h.elim hxF hxG, fun y hy hy' ↦ ⟨hs' y hy.1 fun h ↦ hy' (Or.inl h),
        ht' y hy.2 fun h ↦ hy' (Or.inr h)⟩⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨t, htS, hxt⟩ := hx
    obtain ⟨U, F, hU, hF, hxU, hxF, ht'⟩ := hS t htS x hxt
    exact ⟨U, F, hU, hF, hxU, hxF, fun y hy hy' ↦ ⟨t, htS, ht' y hy hy'⟩⟩

theorem continuous_toR : Continuous toR := by
  refine continuous_def.2 fun U hU x hx ↦ ⟨U, ∅, hU, by simp, hx, notMem_empty _,
    fun y hy _ ↦ hy⟩

/-- A set whose image has countable euclidean closure is closed. -/
theorem isClosed_of_countable_closure {H : Set SeqReal} (hH : (closure (toR '' H)).Countable) :
    IsClosed H := by
  refine ⟨fun x hx ↦ ⟨univ, toR '' H, isOpen_univ, hH, mem_univ _, ?_, fun y _ hy ↦ ?_⟩⟩
  · rintro ⟨z, hz, hzx⟩
    exact hx (toR_injective hzx ▸ hz)
  · exact fun h ↦ hy ⟨y, h, rfl⟩

/-- The values of a euclidean-convergent sequence have countable euclidean closure. -/
theorem countable_closure_range {w : ℕ → ℝ} {a : ℝ} (hw : Tendsto w atTop (𝓝 a)) :
    (closure (range w)).Countable :=
  ((countable_range w).insert a).mono
    (closure_minimal (subset_insert _ _) hw.isCompact_insert_range.isClosed)

theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace SeqReal := by
  refine ⟨fun u x hu ↦ ?_⟩
  let H : Set SeqReal := {y | y ∈ range u ∧ y ≠ x}
  have hH : IsClosed H := isClosed_of_countable_closure ((countable_closure_range
    ((continuous_toR.tendsto x).comp hu)).mono (closure_mono ?_))
  · filter_upwards [hu (hH.isOpen_compl.mem_nhds fun h ↦ h.2 rfl)] with n hn
    by_contra h
    exact hn ⟨⟨n, rfl⟩, h⟩
  · rintro _ ⟨y, ⟨⟨n, rfl⟩, -⟩, rfl⟩
    exact ⟨n, rfl⟩

/-- Every compact subset is finite. -/
theorem finite_of_isCompact {K : Set SeqReal} (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  let v : ℕ → SeqReal := fun n ↦ (Set.Infinite.natEmbedding K hinf n)
  have hvK : ∀ n, v n ∈ K := fun n ↦ (Set.Infinite.natEmbedding K hinf n).property
  have hv : Function.Injective v := fun m n h ↦
    (Set.Infinite.natEmbedding K hinf).injective (Subtype.ext h)
  obtain ⟨a, -, φ, hφ, ha⟩ := (hK.image continuous_toR).tendsto_subseq
    (x := fun n ↦ toR (v n)) fun n ↦ ⟨v n, hvK n, rfl⟩
  let G : Set SeqReal := {y | y ∈ range (v ∘ φ) ∧ toR y ≠ a}
  have hclosed : ∀ H ⊆ G, IsClosed H := fun H hHG ↦ isClosed_of_countable_closure
    ((countable_closure_range ha).mono (closure_mono fun _ ⟨y, hy, hyr⟩ ↦ by
      obtain ⟨⟨n, rfl⟩, -⟩ := hHG hy
      exact ⟨n, hyr⟩))
  have hGK : G ⊆ K := fun _ ⟨⟨n, hn⟩, _⟩ ↦ hn ▸ hvK (φ n)
  have hGc : IsCompact G := hK.of_isClosed_subset (hclosed G subset_rfl) hGK
  have hGfin : G.Finite := by
    obtain ⟨t, ht⟩ := hGc.elim_finite_subcover (fun g : G ↦ (G \ {(g : SeqReal)})ᶜ)
      (fun g ↦ (hclosed _ sdiff_subset).isOpen_compl) fun y hy ↦
        mem_iUnion.2 ⟨⟨y, hy⟩, fun h ↦ h.2 rfl⟩
    refine (t.finite_toSet.image Subtype.val).subset fun y hy ↦ ?_
    obtain ⟨g, hg, hyg⟩ := mem_iUnion₂.1 (ht hy)
    have : y = g := by
      by_contra h
      exact hyg ⟨hy, h⟩
    exact ⟨g, hg, this.symm⟩
  have hGinf : G.Infinite := by
    have hrange : (range (v ∘ φ)).Infinite :=
      infinite_range_of_injective (hv.comp hφ.injective)
    have : range (v ∘ φ) ⊆ G ∪ {y | toR y = a} := fun y hy ↦ by
      by_cases h : toR y = a
      · exact Or.inr h
      · exact Or.inl ⟨hy, h⟩
    have hsub : {y : SeqReal | toR y = a}.Subsingleton := fun y hy z hz ↦
      toR_injective (hy.trans hz.symm)
    exact fun hfin ↦ hrange ((hfin.union hsub.finite).subset this)
  exact hGinf hGfin

theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace SeqReal := by
  intro h
  apply Cardinal.not_countable_real
  have : (⋃ n, compactCovering SeqReal n).Countable :=
    countable_iUnion fun n ↦ (finite_of_isCompact (isCompact_compactCovering SeqReal n)).countable
  rw [iUnion_compactCovering] at this
  exact this

theorem not_countable : ¬ Countable SeqReal := by
  intro h
  exact Cardinal.not_countable_real (@countable_univ ℝ h)

theorem hereditarilySeparableSpace : HereditarilySeparableSpace SeqReal := by
  refine ⟨fun S ↦ ?_⟩
  let S' : Set ℝ := toR '' S
  obtain ⟨D₀, hD₀S, hD₀c, hD₀d⟩ :=
    (TopologicalSpace.IsSeparable.of_separableSpace S').exists_countable_dense_subset
  let J : Set (ℚ × ℚ) := {p | (S' ∩ Ioo (p.1 : ℝ) p.2).Countable}
  let D : Set ℝ := D₀ ∪ ⋃ p ∈ J, S' ∩ Ioo (p.1 : ℝ) p.2
  have hDc : D.Countable := hD₀c.union ((countable_univ.mono (subset_univ J)).biUnion fun p hp ↦ hp)
  have hDS : D ⊆ S' := union_subset hD₀S (iUnion₂_subset fun _ _ ↦ inter_subset_left)
  refine ⟨⟨{s : S | toR s ∈ D}, ?_, ?_⟩⟩
  · have : {s : S | toR s ∈ D} ⊆ (fun s : S ↦ toR s) ⁻¹' D := fun _ h ↦ h
    exact (hDc.preimage (toR_injective.comp Subtype.val_injective)).mono this
  · rw [dense_iff_inter_open]
    rintro W hW ⟨s, hsW⟩
    obtain ⟨O, hO, rfl⟩ := isOpen_induced_iff.1 hW
    obtain ⟨U, F, hU, hF, hsU, hsF, hO'⟩ := hO s hsW
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU _ hsU
    obtain ⟨p, hp₁, hp₂⟩ := exists_rat_btwn (show toR s - ε < toR s by linarith)
    obtain ⟨q, hq₁, hq₂⟩ := exists_rat_btwn (show toR s < toR s + ε by linarith)
    have hI : Ioo (p : ℝ) q ⊆ U := fun r hr ↦ hball (by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith [hr.1, hr.2])
    have hsI : toR s ∈ Ioo (p : ℝ) q := ⟨hp₂, hq₁⟩
    by_cases hJ : (p, q) ∈ J
    · refine ⟨s, hsW, Or.inr (mem_biUnion hJ ⟨⟨s, s.property, rfl⟩, hsI⟩)⟩
    · have hnot : ¬ (D₀ ∩ Ioo (p : ℝ) q ⊆ F) := by
        intro hsub
        apply hJ
        refine (hF.mono (closure_mono hsub)).mono fun r ⟨hrS, hrI⟩ ↦ ?_
        have hr := hD₀d hrS
        rw [mem_closure_iff_nhds] at hr ⊢
        intro N hN
        obtain ⟨d, hdN, hdD⟩ := hr (N ∩ Ioo (p : ℝ) q)
          (inter_mem hN (isOpen_Ioo.mem_nhds hrI))
        exact ⟨d, hdN.1, hdD, hdN.2⟩
      obtain ⟨d, ⟨hdD, hdI⟩, hdF⟩ := not_subset.1 hnot
      obtain ⟨t, htS, rfl⟩ := hD₀S hdD
      exact ⟨⟨t, htS⟩, hO' t (hI hdI) hdF, Or.inl hdD⟩

end SeqReal

end TopologyByExample

end
end _Consolidated_003
