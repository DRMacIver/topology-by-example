/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import TopologyByExample.OpenProblems.Resolved.ContinuumTools
import Mathlib.Tactic

/-!
# Crisp maps are covering maps

A continuous surjection of metric continua is `k`-crisp if the preimage of each proper
subcontinuum of the range is a union of `k` disjoint continua, each mapped homeomorphically. Such
a map is a `k`-fold covering map. If the set `B` of points where the map is not locally injective
were nonempty, its image would be dense, by boundary bumping and a limit argument; but by the Baire
category theorem the map is locally injective over some nonempty open set. This answers the first half of Question 12 of
J. Heath's survey in the Houston Problem Book. The result is credited in the literature to the
dissertation of L. R. Griffus.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter Function

namespace TopologyByExample.OpenProblems.Resolved.CrispMaps

open HoustonAndNadlerContinua ContinuumTools

variable {X Y : Type} [MetricSpace X] [MetricSpace Y] [CompactSpace X] [CompactSpace Y]
  [ConnectedSpace X] [ConnectedSpace Y] {k : ℕ} {f : X → Y}

omit [CompactSpace X] [CompactSpace Y] [ConnectedSpace X] [ConnectedSpace Y] in
/-- The fibres of a crisp map are indexed by `Fin k`. -/
private theorem exists_fiber [Nontrivial Y] (hf : IsKCrispMap k f) (y : Y) :
    ∃ e : Fin k → X, Injective e ∧ ∀ a, f a = y ↔ ∃ i, e i = a := by
  obtain ⟨K, hd, hK, h⟩ := hf.2.2 {y} isCompact_singleton isConnected_singleton
    (singleton_nonempty y) (by
      obtain ⟨z, hz⟩ := exists_ne y
      exact fun h ↦ hz (h ▸ mem_univ z : z ∈ ({y} : Set Y)))
  choose e he using fun i ↦ (h i).2.1.nonempty
  refine ⟨e, fun i j hij ↦ ?_, fun a ↦ ⟨fun ha ↦ ?_, ?_⟩⟩
  · by_contra hne
    exact disjoint_left.1 (hd hne) (he i) (hij ▸ he j)
  · have : a ∈ f ⁻¹' {y} := ha
    rw [hK] at this
    obtain ⟨i, hi⟩ := mem_iUnion.1 this
    obtain ⟨g, -⟩ := (h i).2.2
    have h1 : (⟨e i, he i⟩ : K i) = ⟨a, hi⟩ :=
      g.injective (Subtype.ext ((g _).property.trans (g _).property.symm))
    exact ⟨i, congrArg Subtype.val h1⟩
  · rintro ⟨i, rfl⟩
    have : e i ∈ f ⁻¹' {y} := hK ▸ mem_iUnion.2 ⟨i, he i⟩
    exact this

/-- The points at which `f` is not locally injective. -/
private def bad (f : X → Y) : Set X := {x | ∀ N ∈ 𝓝 x, ¬ InjOn f N}

omit [CompactSpace X] [ConnectedSpace X] [MetricSpace Y] [CompactSpace Y] [ConnectedSpace Y] in
private theorem isClosed_bad : IsClosed (bad f) := by
  refine isClosed_of_closure_subset fun x hx N hN h ↦ ?_
  obtain ⟨O, hO, hOo, hxO⟩ := mem_nhds_iff.1 hN
  obtain ⟨y, hy, hyb⟩ := mem_closure_iff_nhds.1 hx O (hOo.mem_nhds hxO)
  exact hyb O (hOo.mem_nhds hy) (h.mono hO)

omit [CompactSpace X] [ConnectedSpace X] [MetricSpace Y] [CompactSpace Y] [ConnectedSpace Y] in
private theorem mem_bad_of_tendsto {ι : Type*} {l : Filter ι} [NeBot l] {a b : ι → X} {x : X}
    (ha : Tendsto a l (𝓝 x)) (hb : Tendsto b l (𝓝 x)) (hne : ∀ᶠ i in l, a i ≠ b i)
    (hf : ∀ᶠ i in l, f (a i) = f (b i)) : x ∈ bad f := by
  intro N hN h
  obtain ⟨i, h1, h2, h3, h4⟩ :=
    ((ha.eventually hN).and ((hb.eventually hN).and (hne.and hf))).exists
  exact h3 (h h1 h2 h4)

omit [CompactSpace X] [ConnectedSpace X] in
/-- Two points of a fibre can be joined to a given closed set by disjoint sheets. -/
private theorem sheets (hf : IsKCrispMap k f) {W : Set Y} (hW : IsOpen W) (hne : W.Nonempty)
    {a b : X} (hab : a ≠ b) (hfab : f a = f b) (haW : f a ∉ closure W) :
    ∃ (K K' : Set X) (z z' : X), IsPreconnected K ∧ IsPreconnected K' ∧ a ∈ K ∧ b ∈ K' ∧ z ∈ K ∧
      z' ∈ K' ∧ K ⊆ f ⁻¹' Wᶜ ∧ K' ⊆ f ⁻¹' Wᶜ ∧ z ≠ z' ∧ f z = f z' ∧ f z ∈ closure W := by
  obtain ⟨w₀, hw₀⟩ := hne
  obtain ⟨C, hCW, hC, hCc, haC, w, hwC, hw⟩ := bump isCompact_univ isConnected_univ
    isClosed_closure.isOpen_compl (fun h ↦ h (mem_univ w₀) (subset_closure hw₀)) (mem_univ (f a))
    haW
  have hCW' : C ⊆ Wᶜ := fun y hy ↦ closure_minimal (compl_subset_compl.2 subset_closure)
    hW.isClosed_compl (hCW hy).1
  obtain ⟨K, hd, hK, h⟩ := hf.2.2 C hC hCc hCc.nonempty
    (fun h ↦ hCW' (h ▸ mem_univ w₀) hw₀)
  have ha : a ∈ f ⁻¹' C := haC
  have hb : b ∈ f ⁻¹' C := by rw [mem_preimage, ← hfab]; exact haC
  rw [hK] at ha hb
  obtain ⟨i, hi⟩ := mem_iUnion.1 ha
  obtain ⟨j, hj⟩ := mem_iUnion.1 hb
  obtain ⟨g, hg⟩ := (h i).2.2
  obtain ⟨g', hg'⟩ := (h j).2.2
  have hij : i ≠ j := by
    rintro rfl
    have : (⟨a, hi⟩ : K i) = ⟨b, hj⟩ := g.injective (Subtype.ext (by rw [hg, hg]; exact hfab))
    exact hab (congrArg Subtype.val this)
  have hsub (i) : K i ⊆ f ⁻¹' Wᶜ := (subset_iUnion K i).trans (hK ▸ preimage_mono hCW')
  have h1 : f (g.symm ⟨w, hwC⟩).val = w := by rw [← hg, g.apply_symm_apply]
  have h2 : f (g'.symm ⟨w, hwC⟩).val = w := by rw [← hg', g'.apply_symm_apply]
  refine ⟨K i, K j, g.symm ⟨w, hwC⟩, g'.symm ⟨w, hwC⟩, (h i).2.1.isPreconnected,
    (h j).2.1.isPreconnected, hi, hj, Subtype.property _, Subtype.property _, hsub i, hsub j,
    fun e ↦ disjoint_left.1 (hd hij) (g.symm ⟨w, hwC⟩).property (e ▸ Subtype.property _),
    h1.trans h2.symm, h1.symm ▸ not_not.1 hw⟩

omit [ConnectedSpace X] in
/-- If `f` is not locally injective somewhere, each point is the image of a point where it is not
locally injective. -/
private theorem image_bad (hf : IsKCrispMap k f) (hne : (bad f).Nonempty) :
    f '' bad f = univ := by
  by_contra hB
  obtain ⟨x, hx⟩ := hne
  obtain ⟨w₀, hw₀⟩ := (ne_univ_iff_exists_notMem _).1 hB
  have hBc : IsClosed (f '' bad f) := hf.1.isClosedMap _ isClosed_bad
  obtain ⟨W, hW, hwW, hWB⟩ := normal_exists_closure_subset (isClosed_singleton (x := w₀))
    hBc.isOpen_compl (singleton_subset_iff.2 hw₀)
  have hWne : W.Nonempty := ⟨w₀, hwW rfl⟩
  let S : Set (X × X) := {p | p.1 ≠ p.2 ∧ f p.1 = f p.2}
  have hS : NeBot (𝓝 (x, x) ⊓ 𝓟 S) := by
    rw [inf_principal_neBot_iff]
    intro O hO
    rw [nhds_prod_eq, mem_prod_same_iff] at hO
    obtain ⟨N, hN, hNO⟩ := hO
    have h1 := hx N hN
    simp only [InjOn, not_forall] at h1
    obtain ⟨a, ha, b, hb, hab, hne⟩ := h1
    exact ⟨(a, b), hNO ⟨ha, hb⟩, hne, hab⟩
  let U := Ultrafilter.of (𝓝 (x, x) ⊓ 𝓟 S)
  have hU : (U : Filter (X × X)) ≤ 𝓝 (x, x) ⊓ 𝓟 S := Ultrafilter.of_le _
  have ht1 : Tendsto Prod.fst (U : Filter (X × X)) (𝓝 x) :=
    (continuous_fst.tendsto (x, x)).mono_left (hU.trans inf_le_left)
  have ht2 : Tendsto Prod.snd (U : Filter (X × X)) (𝓝 x) :=
    (continuous_snd.tendsto (x, x)).mono_left (hU.trans inf_le_left)
  have hUS : ∀ᶠ p in U, p ∈ S := hU (mem_inf_of_right (mem_principal_self S))
  have hxW : f x ∉ closure W := fun h ↦ hWB h (mem_image_of_mem f hx)
  have hUW : ∀ᶠ p : X × X in U, f p.1 ∉ closure W :=
    ((hf.1.tendsto x).comp ht1).eventually (isClosed_closure.isOpen_compl.mem_nhds hxW)
  have hsheets (p : X × X) : ∃ (K K' : Set X) (z z' : X), p ∈ S → f p.1 ∉ closure W →
      (IsPreconnected K ∧ IsPreconnected K' ∧ p.1 ∈ K ∧ p.2 ∈ K' ∧ z ∈ K ∧
      z' ∈ K' ∧ K ⊆ f ⁻¹' Wᶜ ∧ K' ⊆ f ⁻¹' Wᶜ ∧ z ≠ z' ∧ f z = f z' ∧ f z ∈ closure W) := by
    by_cases h : p ∈ S ∧ f p.1 ∉ closure W
    · obtain ⟨K, K', z, z', h'⟩ := sheets hf hW hWne h.1.1 h.1.2 h.2
      exact ⟨K, K', z, z', fun _ _ ↦ h'⟩
    · exact ⟨∅, ∅, x, x, fun h1 h2 ↦ absurd ⟨h1, h2⟩ h⟩
  choose K K' z z' hK using hsheets
  have hev := (hUS.and hUW).mono fun p hp ↦ hK p hp.1 hp.2
  obtain ⟨ζ, hζ⟩ : ∃ ζ, Tendsto z U (𝓝 ζ) := ⟨_, (U.map z).le_nhds_lim⟩
  obtain ⟨ζ', hζ'⟩ : ∃ ζ', Tendsto z' U (𝓝 ζ') := ⟨_, (U.map z').le_nhds_lim⟩
  obtain ⟨L, hL, hLc, hLm, hLF⟩ := exists_limit U K (hev.mono fun p h ↦ h.1)
    (hev.mono fun p h ↦ h.2.2.1) ht1
  obtain ⟨L', hL', hLc', hLm', hLF'⟩ := exists_limit U K' (hev.mono fun p h ↦ h.2.1)
    (hev.mono fun p h ↦ h.2.2.2.1) ht2
  have hxL : x ∈ L := hLm _ _ (hev.mono fun p h ↦ h.2.2.1) ht1
  have hxL' : x ∈ L' := hLm' _ _ (hev.mono fun p h ↦ h.2.2.2.1) ht2
  have hζL : ζ ∈ L := hLm _ _ (hev.mono fun p h ↦ h.2.2.2.2.1) hζ
  have hζL' : ζ' ∈ L' := hLm' _ _ (hev.mono fun p h ↦ h.2.2.2.2.2.1) hζ'
  have hWc : IsClosed (f ⁻¹' Wᶜ) := hW.isClosed_compl.preimage hf.1
  have hLW : L ∪ L' ⊆ f ⁻¹' Wᶜ := union_subset
    (hLF _ hWc (hev.mono fun p h ↦ h.2.2.2.2.2.2.1))
    (hLF' _ hWc (hev.mono fun p h ↦ h.2.2.2.2.2.2.2.1))
  have hLL : IsConnected (L ∪ L') := hLc.union ⟨x, hxL, hxL'⟩ hLc'
  obtain ⟨Q, hQd, hQ, hQ'⟩ := hf.2.2 (f '' (L ∪ L')) ((hL.union hL').image hf.1)
    (hLL.image _ hf.1.continuousOn) (hLL.nonempty.image _) (fun h ↦ by
      obtain ⟨v, hv, hv'⟩ : w₀ ∈ f '' (L ∪ L') := h ▸ mem_univ _
      exact hLW hv (hv' ▸ hwW rfl))
  have hcov : L ∪ L' ⊆ ⋃ i, Q i := hQ ▸ subset_preimage_image f _
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (Or.inl hζL))
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hcov (Or.inr hζL'))
  have hij := hLL.isPreconnected.subsingleton_setOf_inter_nonempty
    (fun i ↦ (hQ' i).1.isClosed) hQd (hL.union hL') hcov ⟨ζ, Or.inl hζL, hi⟩ ⟨ζ', Or.inr hζL', hj⟩
  subst hij
  have hfζ : f ζ = f ζ' := tendsto_nhds_unique_of_eventuallyEq ((hf.1.tendsto ζ).comp hζ)
    ((hf.1.tendsto ζ').comp hζ') (hev.mono fun p h ↦ h.2.2.2.2.2.2.2.2.2.1)
  obtain ⟨g, hg⟩ := (hQ' i).2.2
  have hζζ : ζ = ζ' := congrArg Subtype.val
    (g.injective (Subtype.ext (by rw [hg, hg]; exact hfζ)) : (⟨ζ, hi⟩ : Q i) = ⟨ζ', hj⟩)
  subst hζζ
  have h1 : ζ ∈ bad f := mem_bad_of_tendsto hζ hζ' (hev.mono fun p h ↦ h.2.2.2.2.2.2.2.2.1)
    (hev.mono fun p h ↦ h.2.2.2.2.2.2.2.2.2.1)
  exact hWB (isClosed_closure.mem_of_tendsto ((hf.1.tendsto ζ).comp hζ)
    (hev.mono fun p h ↦ h.2.2.2.2.2.2.2.2.2.2)) (mem_image_of_mem f h1)

omit [ConnectedSpace X] [ConnectedSpace Y] in
/-- A crisp map is locally injective over some nonempty open set. -/
private theorem image_bad_ne [Nontrivial Y] (hf : IsKCrispMap k f) : f '' bad f ≠ univ := by
  intro hB
  choose e he hef using exists_fiber hf
  have hfe (y i) : f (e y i) = y := (hef y _).2 ⟨i, rfl⟩
  let F (n : ℕ) : Set Y := {y | ∀ a b, f a = y → f b = y → a ≠ b → 1 / ((n : ℝ) + 1) ≤ dist a b}
  have hF (n) : IsClosed (F n) := by
    rw [isClosed_iff_ultrafilter]
    intro y u hu hFu
    have hlim (i : Fin k) : ∃ ζ, Tendsto (fun v ↦ e v i) u (𝓝 ζ) :=
      ⟨_, (u.map fun v ↦ e v i).le_nhds_lim⟩
    choose ζ hζ using hlim
    have hζf (i) : f (ζ i) = y := by
      refine tendsto_nhds_unique ((hf.1.tendsto _).comp (hζ i)) ?_
      simpa [Function.comp_def, hfe, Tendsto] using hu
    have hζd {i j : Fin k} (hij : i ≠ j) : 1 / ((n : ℝ) + 1) ≤ dist (ζ i) (ζ j) := by
      refine ge_of_tendsto ((hζ i).dist (hζ j)) ?_
      filter_upwards [hFu] with v hv
      exact hv _ _ (hfe v i) (hfe v j) ((he v).ne hij)
    have hζi : Injective ζ := fun i j hij ↦ by
      by_contra h
      have h1 := hζd h
      rw [hij, dist_self] at h1
      exact h1.not_gt (by positivity)
    choose σ hσ using fun i ↦ (hef y (ζ i)).1 (hζf i)
    have hσi : Injective σ := fun i j hij ↦ hζi (by rw [← hσ i, ← hσ j, hij])
    have hσs : Surjective σ := Finite.surjective_of_injective hσi
    intro a b ha hb hab
    obtain ⟨i, rfl⟩ := (hef y a).1 ha
    obtain ⟨j, rfl⟩ := (hef y b).1 hb
    obtain ⟨i, rfl⟩ := hσs i
    obtain ⟨j, rfl⟩ := hσs j
    rw [hσ, hσ]
    exact hζd fun h ↦ hab (by rw [h])
  have hcov : ⋃ n, F n = univ := by
    refine eq_univ_of_forall fun y ↦ ?_
    have h1 : ∀ i j : Fin k, ∀ᶠ n : ℕ in atTop, i ≠ j →
        1 / ((n : ℝ) + 1) ≤ dist (e y i) (e y j) := by
      intro i j
      by_cases hij : i = j
      · exact Eventually.of_forall fun n h ↦ absurd hij h
      · filter_upwards [tendsto_one_div_add_atTop_nhds_zero_nat.eventually
          (Iio_mem_nhds (dist_pos.2 ((he y).ne hij)))] with n hn _
        exact hn.le
    obtain ⟨n, hn⟩ := (eventually_all.2 fun i ↦ eventually_all.2 (h1 i)).exists
    refine mem_iUnion.2 ⟨n, fun a b ha hb hab ↦ ?_⟩
    obtain ⟨i, rfl⟩ := (hef y a).1 ha
    obtain ⟨j, rfl⟩ := (hef y b).1 hb
    exact hn i j fun h ↦ hab (by rw [h])
  obtain ⟨n, y, hy⟩ := nonempty_interior_of_iUnion_of_closed hF hcov
  obtain ⟨x, hx, rfl⟩ : y ∈ f '' bad f := hB ▸ mem_univ y
  have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) / 2 := by positivity
  refine hx _ (inter_mem (hf.1.continuousAt.preimage_mem_nhds (isOpen_interior.mem_nhds hy))
    (Metric.ball_mem_nhds x hpos)) ?_
  intro a ha b hb hab
  by_contra hne
  have h1 := interior_subset ha.1 a b rfl hab.symm hne
  have h2 := dist_triangle_right a b x
  have h3 := Metric.mem_ball.1 ha.2
  have h4 := Metric.mem_ball.1 hb.2
  linarith

omit [ConnectedSpace X] [ConnectedSpace Y] [CompactSpace Y] in
/-- A locally injective map with fibres of constant finite cardinality is open. -/
private theorem isOpenMap (hf : Continuous f) (hinj : ∀ x, ∃ N ∈ 𝓝 x, InjOn f N)
    (hfib : ∀ y, ∃ e : Fin k → X, Injective e ∧ ∀ a, f a = y ↔ ∃ i, e i = a) : IsOpenMap f := by
  rw [isOpenMap_iff_nhds_le]
  intro x S hS
  rw [mem_map] at hS
  obtain ⟨e, he, hef⟩ := hfib (f x)
  choose M hM hMi using hinj
  obtain ⟨V, hV, hVd⟩ := (finite_range e).t2_separation
  classical
  let O (a : X) : Set X := V a ∩ interior (M a) ∩ if a = x then interior (f ⁻¹' S) else univ
  have hO (a) : IsOpen (O a) := by
    refine ((hV a).2.inter isOpen_interior).inter ?_
    split_ifs
    exacts [isOpen_interior, isOpen_univ]
  have haO (a) : a ∈ O a := by
    refine ⟨⟨(hV a).1, mem_interior_iff_mem_nhds.2 (hM a)⟩, ?_⟩
    split_ifs with h
    · rw [h]; exact mem_interior_iff_mem_nhds.2 hS
    · exact mem_univ _
  have hG : IsClosed (f '' (⋃ i, O (e i))ᶜ) :=
    hf.isClosedMap _ (isOpen_iUnion fun i ↦ hO (e i)).isClosed_compl
  have hxG : f x ∉ f '' (⋃ i, O (e i))ᶜ := by
    rintro ⟨a, ha, hax⟩
    obtain ⟨i, rfl⟩ := (hef a).1 hax
    exact ha (mem_iUnion.2 ⟨i, haO _⟩)
  filter_upwards [hG.isOpen_compl.mem_nhds hxG] with y hy
  obtain ⟨e', he', hef'⟩ := hfib y
  have hfe (j) : f (e' j) = y := (hef' _).2 ⟨j, rfl⟩
  have h1 (j : Fin k) : ∃ i, e' j ∈ O (e i) := by
    by_contra! h
    exact hy ⟨e' j, fun h' ↦ (mem_iUnion.1 h').elim h, hfe j⟩
  choose σ hσ using h1
  have hσi : Injective σ := fun j j' hj ↦ he' (hMi (e (σ j)) (interior_subset (hσ j).1.2)
    (interior_subset (hj ▸ (hσ j').1.2)) ((hfe j).trans (hfe j').symm))
  obtain ⟨i, hi⟩ := (hef x).1 rfl
  obtain ⟨j, rfl⟩ := Finite.surjective_of_injective hσi i
  have h2 := (hσ j).2
  rw [hi] at h2
  simp only [ite_true] at h2
  have h3 : e' j ∈ f ⁻¹' S := interior_subset h2
  rw [mem_preimage] at h3
  rwa [hfe] at h3

/-- Every `k`-crisp map between metric continua is a `k`-fold covering map. -/
public theorem op3320 : HeathKCrispMapIsKFoldCoveringMap := by
  intro k _ X Y _ _ f hX hY hf
  obtain ⟨⟨-, _, _, _⟩, _⟩ := hX
  obtain ⟨⟨_, _, _, _⟩, _⟩ := hY
  let : MetricSpace X := TopologicalSpace.metrizableSpaceMetric X
  let : MetricSpace Y := TopologicalSpace.metrizableSpaceMetric Y
  have hfib := exists_fiber hf
  have hB : ∀ x, ∃ N ∈ 𝓝 x, InjOn f N := by
    by_contra! h
    exact image_bad_ne hf (image_bad hf h)
  have hopen := isOpenMap hf.1 hB hfib
  have hloc : IsLocalHomeomorph f := by
    refine isLocalHomeomorph_iff_isOpenEmbedding_restrict.2 fun x ↦ ?_
    obtain ⟨N, hN, hinj⟩ := hB x
    refine ⟨interior N, interior_mem_nhds.2 hN, .of_continuous_injective_isOpenMap
      (hf.1.comp continuous_subtypeVal) ?_ (hopen.comp isOpen_interior.isOpenMap_subtypeVal)⟩
    exact injOn_iff_injective.1 (hinj.mono interior_subset)
  refine ⟨⟨hf.1, hf.2.1, fun y ↦ ?_⟩, fun y ↦ ?_⟩
  · obtain ⟨hd, U, hy, hU, -, H, hH⟩ := isLocalHomeomorph_iff_isCoveringMap.1 hloc y
    exact ⟨U, _, _, hU, hy, hd, H, hH⟩
  obtain ⟨e, he, hef⟩ := hfib y
  have h1 : f ⁻¹' {y} = range e := by ext a; exact hef a
  rw [h1]
  refine ⟨finite_range e, ?_⟩
  rw [← image_univ, ncard_image_of_injective _ he, ncard_univ, Nat.card_eq_fintype_card,
    Fintype.card_fin]

end TopologyByExample.OpenProblems.Resolved.CrispMaps
