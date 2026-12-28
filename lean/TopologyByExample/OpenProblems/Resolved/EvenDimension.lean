/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Definitions
public import TopologyByExample.OpenProblems.Resolved.EvenPaths
import Mathlib.Tactic

/-!
# Dimension and local connectedness of the bundle of all halves

A compact metrizable space which is the image of a zero-dimensional compact space under a map with
at most two points in each fibre has covering dimension at most one. This applies to the bundle of
all halves over a space `Y` that is such an image of a zero-dimensional compact space.

If there is an infinite sequence of maps `Y → ℝ / ℤ` which vanish on an open set and no two of which
differ by a double, then the bundle of all halves is not locally connected.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology TopologicalSpace unitInterval

universe u

namespace TopologyByExample.OpenProblems.Resolved.EvenCovers

/-- An image of a zero-dimensional compact space with at most two points in each fibre is at most
one-dimensional. -/
theorem coveringDimLe_one {P X : Type*} [TopologicalSpace P] [CompactSpace P] [T2Space P]
    [TotallyDisconnectedSpace P] [TopologicalSpace X] [T2Space X] [CompactSpace X]
    [MetrizableSpace X] {f : P → X} (hf : Continuous f) (hs : Function.Surjective f)
    (h2 : ∀ a b c, f a = f b → f a = f c → a = b ∨ a = c ∨ b = c) : CoveringDimLe 1 X := by
  classical
  let := metrizableSpaceMetric X
  intro k U hU hcov
  -- a partition into open and closed sets that refines the cover
  have h3 (p : P) : ∃ (i : Fin k) (C : Set P), IsClopen C ∧ p ∈ C ∧ C ⊆ f ⁻¹' U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov.symm.subset (mem_univ (f p)))
    obtain ⟨C, hC, hp, hCU⟩ := exists_isClopen_mem_of_isOpen ((hU i).preimage hf) hi
    exact ⟨i, C, hC, hp, hCU⟩
  choose i C hC hpC hCU using h3
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover C (fun p ↦ (hC p).isOpen)
    fun p _ ↦ mem_iUnion.2 ⟨p, hpC p⟩
  let W (j : Fin k) : Set P := ⋃ p ∈ t.filter (i · = j), C p
  have hW (j : Fin k) : IsClopen (W j) := isClopen_biUnion_finset fun p _ ↦ hC p
  have hWU (j : Fin k) : W j ⊆ f ⁻¹' U j := iUnion₂_subset fun p hp ↦
    (Finset.mem_filter.1 hp).2 ▸ hCU p
  have hWcov (p : P) : ∃ j, p ∈ W j := by
    obtain ⟨p', hp', hp⟩ := mem_iUnion₂.1 (ht (mem_univ p))
    exact ⟨i p', mem_iUnion₂.2 ⟨p', Finset.mem_filter.2 ⟨hp', rfl⟩, hp⟩⟩
  let V (j : Fin k) : Set P := W j \ ⋃ l ∈ Finset.univ.filter (· < j), W l
  have hV (j : Fin k) : IsClosed (V j) :=
    (hW j).isClosed.sdiff (isClopen_biUnion_finset fun l _ ↦ hW l).isOpen
  have hVdis {j l : Fin k} {p : P} (hj : p ∈ V j) (hl : p ∈ V l) : j = l := by
    rcases lt_trichotomy j l with h | h | h
    · exact absurd (mem_iUnion₂.2 ⟨j, by simpa using h, hj.1⟩) hl.2
    · exact h
    · exact absurd (mem_iUnion₂.2 ⟨l, by simpa using h, hl.1⟩) hj.2
  have hVcov (p : P) : ∃ j, p ∈ V j := by
    obtain ⟨j, hj, hmin⟩ := wellFounded_lt.has_min {j | p ∈ W j} (hWcov p)
    refine ⟨j, hj, fun h ↦ ?_⟩
    obtain ⟨l, hl, hp⟩ := mem_iUnion₂.1 h
    exact hmin l hp (by simpa using hl)
  let F (j : Fin k) : Set X := f '' V j
  have hF (j : Fin k) : IsClosed (F j) := ((hV j).isCompact.image hf).isClosed
  have hF2 (x : X) : {j | x ∈ F j}.ncard ≤ 2 := by
    by_contra! h
    obtain ⟨a, b, c, ⟨p, hp, hpx⟩, ⟨p', hp', hpx'⟩, ⟨p'', hp'', hpx''⟩, hab, hac, hbc⟩ :=
      two_lt_ncard_iff (toFinite _) |>.1 h
    rcases h2 p p' p'' (hpx.trans hpx'.symm) (hpx.trans hpx''.symm) with rfl | rfl | rfl
    · exact hab (hVdis hp hp')
    · exact hac (hVdis hp hp'')
    · exact hbc (hVdis hp' hp'')
  -- a neighbourhood that meets only the members at the point
  obtain ⟨ε, hε, hleb⟩ := lebesgue_number_lemma_of_metric (s := (univ : Set X))
    (c := fun x : X ↦ ⋂ j ∈ Finset.univ.filter (x ∉ F ·), (F j)ᶜ) isCompact_univ
    (fun x ↦ isOpen_biInter_finset fun j _ ↦ (hF j).isOpen_compl)
    fun x _ ↦ mem_iUnion.2 ⟨x, mem_iInter₂.2 fun j hj ↦ (Finset.mem_filter.1 hj).2⟩
  refine ⟨k, fun j ↦ U j ∩ Metric.thickening ε (F j), fun j ↦
    ⟨(hU j).inter Metric.isOpen_thickening, j, inter_subset_left⟩,
    eq_univ_of_forall fun x ↦ ?_, fun x ↦ ?_⟩
  · obtain ⟨p, rfl⟩ := hs x
    obtain ⟨j, hj⟩ := hVcov p
    exact mem_iUnion.2 ⟨j, hWU j hj.1, Metric.self_subset_thickening hε _ ⟨p, hj, rfl⟩⟩
  · obtain ⟨y, hy⟩ := hleb x (mem_univ x)
    refine (ncard_le_ncard (fun j hj ↦ ?_) (toFinite _)).trans (hF2 y)
    by_contra hjy
    obtain ⟨z, hz, hxz⟩ := Metric.mem_thickening_iff.1 hj.2
    have h4 := hy (by rwa [Metric.mem_ball, dist_comm] : z ∈ Metric.ball x ε)
    exact mem_iInter₂.1 h4 j (Finset.mem_filter.2 ⟨Finset.mem_univ j, hjy⟩) hz

variable {Y : Type*} [TopologicalSpace Y] [CompactSpace Y] [MetrizableSpace Y] {o : Y}

/-- The bundle of all halves is at most one-dimensional if the base is an image of a
zero-dimensional compact space with at most two points in each fibre. -/
theorem coveringDimLe_one_total {C : Type*} [TopologicalSpace C] [CompactSpace C] [T2Space C]
    [TotallyDisconnectedSpace C] {f : C → Y} (hf : Continuous f) (hs : Function.Surjective f)
    (h2 : ∀ a b c, f a = f b → f a = f c → a = b ∨ a = c ∨ b = c) : CoveringDimLe 1 (Total o) := by
  let g (p : C × (Based o → T)) : Y × (Based o → T) := (f p.1, p.2)
  have hg : Continuous g := by fun_prop
  let P : Set (C × (Based o → T)) := g ⁻¹' Total o
  have : CompactSpace P := isCompact_iff_compactSpace.1 (isClosed_total.preimage hg).isCompact
  let φ (p : P) : Total o := ⟨g p.val, p.property⟩
  have hφ : Continuous φ := (hg.comp continuous_subtypeVal).subtype_mk _
  have : TotallyDisconnectedSpace P := by
    refine ⟨fun K _ hK x hx y hy ↦ ?_⟩
    have h1 (z : P) (hz : z ∈ K) : z.val.1 = x.val.1 :=
      (hK.image (fun z : P ↦ z.val.1) (Continuous.continuousOn (by fun_prop))).subsingleton
        ⟨z, hz, rfl⟩ ⟨x, hx, rfl⟩
    have h3 := eq_of_isPreconnected (hK.image φ hφ.continuousOn) ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩ (by
      rintro _ ⟨z, hz, rfl⟩
      exact congrArg f (h1 z hz))
    exact Subtype.ext (Prod.ext (h1 y hy).symm
      (congrArg (fun p : Total o ↦ p.val.2) h3))
  refine coveringDimLe_one hφ (fun p ↦ ?_) fun a b c hab hac ↦ ?_
  · obtain ⟨c, hc⟩ := hs p.val.1
    have h1 : g (c, p.val.2) = p.val := Prod.ext hc rfl
    exact ⟨⟨(c, p.val.2), h1 ▸ p.property⟩, Subtype.ext h1⟩
  · have key {a b : P} (h : φ a = φ b) : f a.val.1 = f b.val.1 ∧ a.val.2 = b.val.2 :=
      ⟨congrArg (fun p : Total o ↦ p.val.1) h, congrArg (fun p : Total o ↦ p.val.2) h⟩
    have h3 := key hab
    have h4 := key hac
    exact (h2 _ _ _ h3.1 h4.1).imp (fun h ↦ Subtype.ext (Prod.ext h h3.2)) (Or.imp
      (fun h ↦ Subtype.ext (Prod.ext h h4.2))
      fun h ↦ Subtype.ext (Prod.ext h (h3.2.symm.trans h4.2)))

/-- The bundle of all halves is not locally connected if there are many maps which vanish on an
open set. -/
theorem not_locallyConnectedSpace_total [ConnectedSpace Y] [LocallyPathConnectedSpace Y]
    {B : Set Y} (hB : IsOpen B) (ho : o ∈ B) {h : ℕ → C(Y, T)} (h0 : ∀ n, ∀ x ∈ B, h n x = 0)
    (hne : ∀ i j, i < j → ¬ ∃ s : C(Y, T), h j - h i = 2 • s) :
    ¬ LocallyConnectedSpace (Total o) := by
  classical
  intro hlc
  let := metrizableSpaceMetric Y
  have : PathConnectedSpace Y := PathConnectedSpace.of_locallyPathConnectedSpace
  obtain ⟨W, hW, hWp, hWB⟩ := locallyConnectedSpace_iff_connected_subsets.1 hlc ⟨_, base_mem⟩
    ((fun p : Total o ↦ p.val.1) ⁻¹' B) ((hB.preimage (by fun_prop)).mem_nhds ho)
  rw [isEmbedding_snd.nhds_eq_comap] at hW
  obtain ⟨O, hO, hOW⟩ := hW
  obtain ⟨O', hO'O, hO', h0'⟩ := mem_nhds_iff.1 hO
  obtain ⟨S, V, hV, hVO⟩ := isOpen_pi_iff.1 hO' _ h0'
  have hmem (χ : Based o →+ T) (hχ : ∀ u, 2 • χ u = 0) (hS : ∀ s ∈ S, χ s = 0) (n : ℕ) :
      χ ⟨h n, h0 n o ho⟩ = 0 := by
    have h1 : (⟨_, Total.add_mem base_mem hχ⟩ : Total o) ∈ W := by
      refine hOW (hO'O (hVO fun s hs ↦ ?_))
      change (0 : T) + χ s ∈ V s
      rw [hS s hs, add_zero]
      exact (hV s hs).2
    have h2 : (⟨_, base_mem⟩ : Total o) ∈ W := by
      refine hOW (hO'O (hVO fun s hs ↦ (hV s hs).2))
    have h3 := eq_of_torsion_map hWp (f := fun p ↦ p.val.2 ⟨h n, h0 n o ho⟩) (by fun_prop)
      (fun p hp ↦ by rw [p.property.2]; exact h0 n _ (hWB hp)) h1 h2
    change (0 : T) + χ _ = 0 at h3
    rwa [zero_add] at h3
  -- two of the maps have the same behaviour
  let prof (n : ℕ) (τ : S → Prop) : Prop :=
    ∃ p : Path o o, (∀ s : S, turn s.val.val p = 0 ↔ τ s) ∧ turn (h n) p = 0
  have hprof (n : ℕ) (p : Path o o) (hp : prof n fun s ↦ turn s.val.val p = 0) :
      turn (h n) p = 0 := by
    obtain ⟨p', hp', h1⟩ := hp
    have h2 := hmem (turnBased p - turnBased p') (fun u ↦ ?_) (fun s hs ↦ ?_) n
    · have h3 : turn (h n) p - turn (h n) p' = 0 := h2
      rwa [h1, sub_zero] at h3
    · rw [AddMonoidHom.sub_apply, smul_sub, two_turnBased, two_turnBased, sub_self]
    · rw [AddMonoidHom.sub_apply, sub_eq_zero]
      by_cases h3 : turn s.val p = 0
      · exact h3.trans ((hp' ⟨s, hs⟩).2 h3).symm
      · exact eq_of_torsion (two_turn_loop _ _) (two_turn_loop _ _) h3
          fun h4 ↦ h3 ((hp' ⟨s, hs⟩).1 h4)
  obtain ⟨i, j, hij, h1⟩ := Finite.exists_ne_map_eq_of_infinite prof
  wlog hlt : i < j generalizing i j
  · exact this j i hij.symm h1.symm (lt_of_le_of_ne (not_lt.1 hlt) hij.symm)
  refine hne i j hlt ?_
  obtain ⟨s, hs⟩ := exists_half (h j - h i) o fun p ↦ by
    rw [turn_sub, sub_eq_zero]
    have h2 (n : ℕ) : turn (h n) p = 0 ↔ prof n fun s ↦ turn s.val.val p = 0 :=
      ⟨fun h ↦ ⟨p, fun _ ↦ Iff.rfl, h⟩, hprof n p⟩
    have h3 : turn (h i) p = 0 ↔ turn (h j) p = 0 := by rw [h2, h2, h1]
    by_cases h4 : turn (h j) p = 0
    · rw [h4, h3.2 h4]
    · exact eq_of_torsion (two_turn_loop _ _) (two_turn_loop _ _) h4 (mt h3.1 h4)
  exact ⟨s, ContinuousMap.ext fun x ↦ (hs x).symm⟩

end TopologyByExample.OpenProblems.Resolved.EvenCovers
