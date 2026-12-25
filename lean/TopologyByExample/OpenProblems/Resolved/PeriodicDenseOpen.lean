/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HomeomorphismProfiles
import all TopologyByExample.OpenProblems.Solutions.PeriodicBooleanGroup
import TopologyByExample.OpenProblems.Resolved.DenseOpenCube
import TopologyByExample.Theorems.TinyBundle039

/-!
# Periodic doubly transitive homeomorphism groups without Hausdorff separation

The library contains a dense Boolean subgroup of a power of the two-element group in which all
countable coordinate patterns occur and all homeomorphisms are periodic; the same holds after one or
two points are removed. On the punctured groups we take the topology formed by the empty set and
the dense open sets. A function with two values that is continuous on all closed nowhere dense sets
is continuous, so the coarser topology has the same homeomorphisms. It is T₁, and any two nonempty
open sets intersect. With one point removed each homeomorphism has a fixed point; with two points
removed a translation exchanges them and has none.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Resolved.PeriodicDenseOpen

open HomeomorphismProfiles DenseOpen Solutions.PeriodicBooleanGroup HomeoGroups

local instance : Setup ℕ := ⟨inferInstance, inferInstance⟩

private theorem card_group : #(Solutions.PeriodicBooleanGroup.X (bits := ℕ)) ≤ 𝔠 := by
  refine (mk_subtype_le _).trans ?_
  have h := size_K (bits := ℕ)
  rw [h]
  exact (by rw [mk_nat, two_power_aleph0] : (2 : Cardinal.{0}) ^ #ℕ = 𝔠).le

private theorem uncountable_index : Uncountable (J (bits := ℕ)) := by
  rw [← aleph0_lt_mk_iff, size_J]
  exact large

private theorem patterns {Y : Set (Solutions.PeriodicBooleanGroup.X (bits := ℕ))}
    (hy : ∀ r, rPoint r ∈ Y) : Patterns fun y : Y ↦ phi y.val where
  continuous j := (continuous_apply j).comp (emb.continuous.comp continuous_subtypeVal)
  cylinder {y U} hU := by
    rw [nhds_subtype, mem_comap] at hU
    obtain ⟨V, hV, hVU⟩ := hU
    obtain ⟨S, hS, hs⟩ := cylinder hV
    exact ⟨S, hS, fun z hz ↦ hVU (hs _ hz)⟩
  realize S hS p := by
    obtain ⟨r, hr⟩ := realize S (small_countable hS) p
    exact ⟨⟨rPoint r, hy r⟩, hr⟩

private theorem sequences {Y : Set (Solutions.PeriodicBooleanGroup.X (bits := ℕ))} (A : Set Y)
    (hA : A.Infinite) : ∃ x : ℕ → Y, (∀ n, x n ∈ A) ∧
      ∀ b : ℕ → Prop, ∃ C : Set Y, IsClopen C ∧ ∀ n, x n ∈ C ↔ b n := by
  classical
  let v : Y → K (bits := ℕ) := fun y ↦ y.val.val
  have hv : Injective v := Subtype.val_injective.comp Subtype.val_injective
  obtain ⟨x, hx, hf⟩ := interpolation (hA.image hv.injOn)
  choose u hu hux using hx
  refine ⟨u, hu, fun b ↦ ?_⟩
  obtain ⟨f, hfc, hfb⟩ := hf fun n ↦ if b n then 1 else 0
  refine ⟨(f ∘ v) ⁻¹' {1}, (isClopen_discrete _).preimage
    (hfc.comp (continuous_subtypeVal.comp continuous_subtypeVal)), fun n ↦ ?_⟩
  change f (v (u n)) = 1 ↔ _
  rw [hux, hfb]
  by_cases h : b n <;> simp [h]

private theorem main {Y : Set (Solutions.PeriodicBooleanGroup.X (bits := ℕ))} (ho : IsOpen Y)
    (hy : ∀ r, rPoint r ∈ Y) (h : Solutions.PeriodicBooleanHoles.Profile Y)
    (hne : ∃ p, p ∉ Y) :
    StronglyTwoHomogeneousSpace (Dop Y) ∧ TorsionHomeomorphismGroup (Dop Y) ∧
      ¬ CompactSpace (Dop Y) ∧ ¬ T2Space (Dop Y) ∧ T1Space (Dop Y) ∧
      ¬ CountableHomeomorphismGroup (Dop Y) ∧ ¬ CompactOpenHomeoGroup (Dop Y) ∧
      (HomeomorphismFixedPointProperty (Dop Y) ↔ HomeomorphismFixedPointProperty Y) ∧
      StronglyLocallyHomogeneousSpace (Dop Y) ∧ ¬ CountableDenseHomogeneousSpace (Dop Y) := by
  have := uncountable_index
  have hp := patterns hy
  have hg := hp.generated
  have hc := hp.crowded
  have := h.large
  have := h.periodic
  have := h.two
  have : BihomogeneousSpace Y := stronglyTwoHomogeneous_bihomogeneous
  have : HomogeneousSpace Y := PolishSpaces.bihomogeneous_homogeneous
  have : ZeroDimensionalSpace Y := zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  have : SeparableSpace Y := ho.isOpenEmbedding_subtypeVal.separableSpace
  refine ⟨stronglyTwoHomogeneous, torsion hg, fun hcomp ↦ ?_, not_t2Space hc, t1Space hc,
    not_countableHomeo h.uncountable,
    not_compactOpen hc (compact_nowhereDense hc ((mk_subtype_le _).trans card_group) sequences),
    hfpp_iff hg, stronglyLocallyHomogeneous, not_cdh hc hg⟩
  obtain ⟨p, hpY⟩ := hne
  let I := {S : Set (J (bits := ℕ)) // S.Countable ∧ S.Infinite}
  let C (S : I) : Set (Dop Y) := ofDop ⁻¹' {y : Y | EqOn (phi y.val) (phi p) S.val}
  obtain ⟨S₀, hS₀⟩ : ∃ S : Set (J (bits := ℕ)), S.Countable ∧ S.Infinite :=
    ⟨range (Infinite.natEmbedding _), countable_range _,
      infinite_range_of_injective (Infinite.natEmbedding _).injective⟩
  have : Nonempty I := ⟨⟨S₀, hS₀⟩⟩
  have hCc (S : I) : IsClosed (C S) := by
    obtain ⟨h1, h2⟩ := hp.nowhereDense S.property.2 (phi p)
    exact isClosed_of_nowhereDense h1 h2
  have hCn (S : I) : (C S).Nonempty := hp.realize S.val S.property.1 (phi p)
  have hCd : Directed (· ⊇ ·) C := fun S T ↦
    ⟨⟨S.val ∪ T.val, S.property.1.union T.property.1, S.property.2.mono subset_union_left⟩,
      fun _ hz ↦ EqOn.mono subset_union_left hz, fun _ hz ↦ EqOn.mono subset_union_right hz⟩
  obtain ⟨z, hz⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed C hCd hCn
    (fun S ↦ (hCc S).isCompact) hCc
  rw [mem_iInter] at hz
  refine hpY ?_
  have h1 : phi (ofDop z).val = phi p := funext fun j ↦
    hz ⟨insert j S₀, hS₀.1.insert j, hS₀.2.mono (subset_insert _ _)⟩ (mem_insert j S₀)
  exact emb.injective h1 ▸ (ofDop z).property

private theorem holes' : ∃ p q : Solutions.PeriodicBooleanGroup.X (bits := ℕ), p ≠ q ∧
    (∀ r, rPoint r ∈ ({p, q}ᶜ : Set (Solutions.PeriodicBooleanGroup.X (bits := ℕ)))) ∧
    Solutions.PeriodicBooleanHoles.Profile
      ({p}ᶜ : Set (Solutions.PeriodicBooleanGroup.X (bits := ℕ))) ∧
    Solutions.PeriodicBooleanHoles.Profile
      ({p, q}ᶜ : Set (Solutions.PeriodicBooleanGroup.X (bits := ℕ))) := by
  have : Infinite (D (bits := ℕ)) :=
    aleph0_le_mk_iff.mp (size_D.ge.trans' (aleph0_le_mk (Index (ι := ℕ))))
  obtain ⟨d, hd⟩ := exists_ne (0 : D (bits := ℕ))
  obtain ⟨e, he⟩ := (finite_singleton (0 : D (bits := ℕ))).insert d |>.exists_notMem
  have hed : e ≠ d := fun h ↦ he (.inl h)
  have he0 : e ≠ 0 := fun h ↦ he (.inr h)
  have ne (u : D (bits := ℕ)) (hu : u ≠ 0) (r : cfg.H) : rPoint r ≠ dPoint u :=
    fun h ↦ hu (congrArg (fun x : Solutions.PeriodicBooleanGroup.X (bits := ℕ) ↦ x.val.1) h.symm)
  have hr : ∀ r, rPoint r ∈
      ({dPoint d, dPoint e}ᶜ : Set (Solutions.PeriodicBooleanGroup.X (bits := ℕ))) :=
    fun r h ↦ h.elim (ne d hd r) (ne e he0 r)
  exact ⟨dPoint d, dPoint e, fun h ↦ hed (congrArg
    (fun x : Solutions.PeriodicBooleanGroup.X (bits := ℕ) ↦ x.val.1) h.symm), hr,
    puncture _ (ne d hd) (by simp) (by simp), puncture _ hr (by simp) (by simp)⟩

/-- With two points removed there is a homeomorphism without fixed points. -/
public theorem op6285 : HomeomorphismProfile00001011101101001001000 := by
  obtain ⟨p, q, hpq, hr, -, h⟩ := holes'
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩ :=
    main ((finite_singleton q).insert p).isClosed.isOpen_compl hr h ⟨p, by simp⟩
  exact ⟨_, _, h1, h2, h3, h4, h5, h6, h7,
    fun hf ↦ h.pair p q hpq (compl_compl _) (h8.mp hf), h9, h10⟩

/-- With one point removed every homeomorphism has a fixed point. -/
public theorem op6305 : HomeomorphismProfile00001011101111001001000 := by
  obtain ⟨p, q, -, hr, h, -⟩ := holes'
  obtain ⟨h1, h2, h3, h4, h5, h6, h7, h8, h9, h10⟩ :=
    main isClosed_singleton.isOpen_compl (fun r hr' ↦ hr r (.inl hr')) h ⟨p, by simp⟩
  exact ⟨_, _, h1, h2, h3, h4, h5, h6, h7, h8.mpr (h.one p (compl_compl _)), h9, h10⟩

end TopologyByExample.OpenProblems.Resolved.PeriodicDenseOpen
