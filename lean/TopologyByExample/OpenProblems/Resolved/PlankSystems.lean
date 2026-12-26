/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Plank
public import TopologyByExample.OpenProblems.Resolved.Subdivision
public import TopologyByExample.OpenProblems.Resolved.CocycleObstruction
import TopologyByExample.OpenProblems.Resolved.Loop
public import TopologyByExample.OpenProblems.Resolved.SystemExtensor
import TopologyByExample.OpenProblems.Resolved.Circle
import Mathlib.Tactic

/-!
# Systems of sets which force a copy of the attached space

Let `X` be a compact metrizable space and `Y` a compact Hausdorff space, and attach to `X` products
of convergent sequences and `Y`. Let `h` be a map of a closed subset of `X` to the second
subdivision of a complex `K` whose composition with the simplicial map to `K` does not extend to
`X`. The closed sets of `h` have the following property: if open neighbourhoods obey the second
subdivision and `S` is the complement of their union, then the polyhedron of `K` is not an absolute
extensor for `S`, or `S` contains a copy of `Y`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.Attach

open TopologyByExample.OpenProblems.QagtPartQ1 Polyhedron Cocycle

variable {m : ℕ} {K : Set (Finset (Fin m))} {X Y : Type} [TopologicalSpace X] [CompactSpace X]
  [MetrizableSpace X] [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]

/-- The dichotomy for the complement of a system. -/
theorem copy_of_system (hK : IsSimplicialComplex m K) {F : Set X} (hF : IsClosed F)
    {h : F → GeomRealization (sd (sd K))} (hh : Continuous h)
    (hne : ¬ ∃ G : X → GeomRealization K, Continuous G ∧
      ∀ x : F, (G x.val).val = push sdMap (h x).val)
    {U : Fin (sdCard (sd K)) → Set (Plank X Y)} (hU : ∀ i, IsOpen (U i))
    (hFU : ∀ i, ∀ x ∈ level h i, base (plankMap X Y) x ∈ U i)
    (hUK : ∀ s : Finset (Fin (sdCard (sd K))), ∀ z, (∀ i ∈ s, z ∈ U i) → s ∈ sd (sd K))
    (hS : IsAbsExtensor ↥(⋃ i, U i)ᶜ (GeomRealization K)) :
    ∃ e : Y → Plank X Y, IsClosedEmbedding e ∧ ∀ y, e y ∈ (⋃ i, U i)ᶜ := by
  classical
  have hK2 := isSimplicialComplex_sd (isSimplicialComplex_sd hK)
  have : NeZero (sdCard (sd K)) := ⟨hK2.1.ne'⟩
  let b := base (plankMap X Y)
  have hb : IsClosedEmbedding b := isClosedEmbedding_base
  let σ : X → Finset (Fin (sdCard (sd K))) := fun a ↦ Finset.univ.filter fun i ↦ b a ∈ U i
  have hσ : ∀ a i, i ∈ σ a ↔ b a ∈ U i := fun a i ↦ by simp [σ]
  let O : Set X := {a | (σ a).Nonempty}
  have hOU : ∀ a, a ∈ O ↔ b a ∈ ⋃ i, U i := fun a ↦ by
    rw [mem_iUnion]
    exact exists_congr fun i ↦ hσ a i
  have hO : IsOpen O := by
    have : O = b ⁻¹' ⋃ i, U i := ext hOU
    rw [this]
    exact (isOpen_iUnion hU).preimage hb.continuous
  by_cases hstar : ∀ x ∈ closure O, ∃ i, ∀ᶠ a in 𝓝 x, a ∈ O → insert i (σ a) ∈ sd (sd K)
  · -- a covering system on the closure
    exfalso
    let V : Fin m → Set X := fun v ↦
      {x | ∃ i, sdMap i = v ∧ ∀ᶠ a in 𝓝 x, a ∈ O → insert i (σ a) ∈ sd (sd K)}
    have hV : ∀ v, IsOpen (V v) := fun v ↦ isOpen_iff_mem_nhds.2 fun x ⟨i, hi, hx⟩ ↦
      mem_of_superset (eventually_eventually_nhds.2 hx) fun y hy ↦ ⟨i, hi, hy⟩
    have hVK : ∀ s : Finset (Fin m), ∀ x ∈ closure O, (∀ v ∈ s, x ∈ V v) → s ∈ K := by
      intro s x hx hxs
      choose! i hi hix using hxs
      have h1 : ∀ᶠ a in 𝓝 x, ∀ v ∈ s, a ∈ O → insert (i v) (σ a) ∈ sd (sd K) :=
        (Filter.eventually_all_finset s).2 hix
      obtain ⟨a, haO, ha⟩ := ((mem_closure_iff_frequently.1 hx).and_eventually h1).exists
      refine hK.2.2 _ (image_star_mem hK haO) _ fun v hv ↦ ?_
      exact Finset.mem_image.2 ⟨i v, Finset.mem_filter.2 ⟨Finset.mem_univ _, ha v hv haO⟩, hi v hv⟩
    have hcl := (isClosed_closure (s := O)).isClosedEmbedding_subtypeVal
    have := hcl.normalSpace
    obtain ⟨g, hg, hgV⟩ := exists_map_of_cover (K := K) (S := closure O)
      (U := fun v ↦ Subtype.val ⁻¹' V v) (fun v ↦ (hV v).preimage continuous_subtypeVal)
      (eq_univ_of_forall fun x ↦ by
        obtain ⟨i, hi⟩ := hstar x x.property
        exact mem_iUnion.2 ⟨sdMap i, i, rfl, hi⟩) fun s x hx ↦ hVK s x x.property hx
    -- extend to the complement
    have hOc : IsAbsExtensor ↥Oᶜ (GeomRealization K) := by
      let j : ↥Oᶜ → ↥(⋃ i, U i)ᶜ := fun x ↦ ⟨b x.val, fun h ↦ x.property ((hOU _).2 h)⟩
      have hj : Continuous j := (hb.continuous.comp continuous_subtypeVal).subtype_mk _
      have := t2Space (g := plankMap X Y)
      have : CompactSpace ↥Oᶜ := isCompact_iff_compactSpace.1 hO.isClosed_compl.isCompact
      exact CircleExtensor.isAbsExtensor_of_isClosedEmbedding (hj.isClosedEmbedding fun x y hxy ↦
        Subtype.ext (hb.injective (congrArg Subtype.val hxy))) hS
    obtain ⟨g', hg', hgg'⟩ := hOc (Subtype.val ⁻¹' closure O)
      (isClosed_closure.preimage continuous_subtypeVal) (fun x ↦ g ⟨x.val.val, x.property⟩)
      (hg.comp ((continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _))
    let G : X → GeomRealization K := fun x ↦
      if hx : x ∈ closure O then g ⟨x, hx⟩ else g' ⟨x, fun h ↦ hx (subset_closure h)⟩
    have hG1 : ∀ x : closure O, G x.val = g x := fun x ↦ dite_eq_left x.property
    have hG2 : ∀ x : ↥Oᶜ, G x.val = g' x := fun x ↦ by
      by_cases hx : x.val ∈ closure O
      · exact (dite_eq_left hx).trans (hgg' ⟨x, hx⟩).symm
      · exact dite_eq_right hx
    have hG : Continuous G := by
      rw [← continuousOn_univ, ← union_compl_self O]
      refine ContinuousOn.mono (s := closure O ∪ Oᶜ) ?_ (union_subset_union_left _ subset_closure)
      refine ContinuousOn.union_of_isClosed ?_ ?_ isClosed_closure hO.isClosed_compl
      · rw [continuousOn_iff_continuous_domRestrict]
        convert hg using 1
        exact funext hG1
      · rw [continuousOn_iff_continuous_domRestrict]
        convert hg' using 1
        exact funext hG2
    -- the map of the closed set is contiguous to the restriction
    let p : GeomRealization (sd (sd K)) → GeomRealization K := fun y ↦
      ⟨push sdMap y.val, push_mem (fun s hs ↦ image_sdMap_mem hK hs) y.property⟩
    have hp : Continuous p := ((continuous_push _).comp continuous_subtypeVal).subtype_mk _
    have hps : ∀ (y : GeomRealization (sd (sd K))) (v : Fin m), v ∈ supp (p y).val →
        ∃ i ∈ supp y.val, sdMap i = v := fun y v hv ↦ by
      obtain ⟨i, hi, hi'⟩ := exists_of_push_ne_zero (mem_supp.1 hv)
      exact ⟨i, mem_supp.2 hi', hi⟩
    obtain ⟨h', hh', hhl⟩ := exists_truncation hK2 hh
    have hFO : ∀ x : F, x.val ∈ O := fun x ↦ by
      obtain ⟨i, hi⟩ := supp_nonempty (h' x)
      exact ⟨i, (hσ _ _).2 (hFU i _ (hhl x i hi))⟩
    obtain ⟨G₁, hG₁, hG₁h⟩ := exists_extension_of_contiguous hK hF (hp.comp hh') hG fun x ↦ by
      refine ⟨Finset.univ.filter fun v ↦ x.val ∈ V v, hVK _ x.val (subset_closure (hFO x))
        fun v hv ↦ (Finset.mem_filter.1 hv).2, fun v hv ↦ ?_, fun v hv ↦ ?_⟩
      · obtain ⟨i, hi, rfl⟩ := hps _ _ hv
        refine Finset.mem_filter.2 ⟨Finset.mem_univ _, i, rfl, ?_⟩
        have h1 : ∀ᶠ a in 𝓝 x.val, b a ∈ U i :=
          hb.continuous.continuousAt ((hU i).mem_nhds (hFU i _ (hhl x i hi)))
        filter_upwards [h1] with a ha _
        rw [Finset.insert_eq_self.2 ((hσ a i).2 ha)]
        exact hUK _ (b a) fun i hi ↦ (hσ a i).1 hi
      · rw [hG1 ⟨x.val, subset_closure (hFO x)⟩] at hv
        exact Finset.mem_filter.2 ⟨Finset.mem_univ _, hgV _ v hv⟩
    obtain ⟨G₂, hG₂, hG₂h⟩ := exists_extension_of_contiguous hK hF (hp.comp hh) hG₁ fun x ↦ by
      refine ⟨(supp (h x).val).image sdMap, image_sdMap_mem hK (supp_mem hK2 _), fun v hv ↦ ?_,
        fun v hv ↦ ?_⟩
      · obtain ⟨i, hi, rfl⟩ := hps _ _ hv
        exact Finset.mem_image_of_mem _ hi
      · rw [hG₁h] at hv
        obtain ⟨i, hi, rfl⟩ := hps _ _ hv
        exact Finset.mem_image_of_mem _ (level_subset_supp hK2 x.property (hhl x i hi))
    exact hne ⟨G₂, hG₂, fun x ↦ congrArg Subtype.val (hG₂h x)⟩
  · -- a sequence along which every vertex is excluded infinitely often
    push Not at hstar
    obtain ⟨x, -, hx⟩ := hstar
    obtain ⟨u, hu⟩ := (𝓝 x).exists_antitone_basis
    have h1 : ∀ n : ℕ, ∃ a ∈ u n, a ∈ O ∧
        insert (Fin.ofNat (sdCard (sd K)) n) (σ a) ∉ sd (sd K) := by
      intro n
      obtain ⟨a, ha, h1, h2⟩ := (frequently_iff.1 (hx (Fin.ofNat _ n))) (hu.mem n)
      exact ⟨a, ha, h1, h2⟩
    choose a hau haO haK using h1
    have ha : Tendsto a atTop (𝓝 x) := hu.tendsto hau
    obtain ⟨ξ, hξ⟩ := exists_copy (S := Y) ha (W := fun n ↦ ⋂ i ∈ σ (a n), U i)
      (fun n ↦ isOpen_biInter_finset fun i _ ↦ hU i)
      fun n ↦ mem_iInter₂.2 fun i hi ↦ (hσ _ _).1 hi
    refine ⟨_, isClosedEmbedding_limit (⟨(a, x), ha⟩, ξ), fun y hy ↦ ?_⟩
    obtain ⟨i, hi⟩ := mem_iUnion.1 hy
    have hlim : Tendsto (fun n : ℕ ↦ block (plankMap X Y) (⟨(a, x), ha⟩, ξ)
        ((n : OnePoint ℕ), y)) atTop
        (𝓝 (block (plankMap X Y) (⟨(a, x), ha⟩, ξ) (OnePoint.infty, y))) := by
      have h : Continuous fun n : OnePoint ℕ ↦ block (plankMap X Y) (⟨(a, x), ha⟩, ξ) (n, y) :=
        (continuous_block (continuous_plankMap _ _) _).comp (by fun_prop)
      exact (OnePoint.continuous_iff_from_nat _).1 h
    have h2 : ∃ᶠ n : ℕ in atTop, Fin.ofNat (sdCard (sd K)) n = i := by
      refine frequently_atTop.2 fun N ↦ ⟨i.val + sdCard (sd K) * N, ?_, ?_⟩
      · exact (Nat.le_mul_of_pos_left N hK2.1).trans (Nat.le_add_left _ _)
      · exact Fin.ext (by simp [Fin.ofNat, Nat.mod_eq_of_lt i.isLt])
    obtain ⟨n, rfl, hn⟩ := (h2.and_eventually (hlim.eventually ((hU i).mem_nhds hi))).exists
    refine haK n (hUK _ (block (plankMap X Y) (⟨(a, x), ha⟩, ξ) (n, y)) fun j hj ↦ ?_)
    rcases Finset.mem_insert.1 hj with rfl | hj
    · exact hn
    · exact mem_iInter₂.1 (hξ n y) j hj

end TopologyByExample.OpenProblems.Resolved.Attach
