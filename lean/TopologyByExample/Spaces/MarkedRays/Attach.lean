/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.MarkedRays.RaySigns
public import TopologyByExample.Spaces.MarkedRays.RayInterval
public import TopologyByExample.Spaces.MarkedRays.Markers
public import TopologyByExample.Theorems.ClosedRetracts
import Mathlib.Topology.Order.DenselyOrdered

/-!
# Marking finite subsets of rays

A marker is a simultaneous limit of the right-hand tails at its designated
points. A map fixing intervals around two such points must fix the marker
if no other marker has both points. Two fixed markers with just one
point in common then constrain the map near that point.

This file was written by Codex (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

open Set Filter Topology TopologicalSpace
open Topology.IsUpperSet

namespace TopologyByExample.Rays.Attach

variable {ι M : Type} [PartialOrder ι]

/-- The positive heights of the rays. -/
public abbrev R := Ioi (0 : ℝ)

/-- The disjoint union of ordinary points and markers. -/
public inductive X (p : M → Set (Y ι))
  | old (y : Y ι)
  | mark (m : M)

variable {p : M → Set (Y ι)}

open X

/-- The ordinary points with one specified index. -/
public abbrev ray (p : M → Set (Y ι)) (i : ι) (r : R) : X p := old (Y.mk i r)

public instance : TopologicalSpace (X p) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ ∀ m, mark m ∈ U → ∀ y ∈ p m,
    ∀ᶠ r in 𝓝[>] y.ht, ray p y.tag r ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ _ ↦ Eventually.of_forall fun _ ↦ trivial⟩
  isOpen_inter _ _ hu hv := ⟨hu.1.inter hv.1,
    fun m hm y hy ↦ (hu.2 m hm.1 y hy).and (hv.2 m hm.2 y hy)⟩
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    rintro m ⟨U, hu, hm⟩ y hy
    exact ((hs U hu).2 _ hm _ hy).mono fun _ h ↦ mem_sUnion_of_mem h hu

private theorem emb (p : M → Set (Y ι)) : IsOpenEmbedding (old : Y ι → X p) := by
  refine isOpenEmbedding_iff_continuous_injective_isOpenMap.mpr
    ⟨continuous_def.mpr (fun _ hu ↦ hu.1), fun _ _ h ↦ old.inj h, fun U hu ↦ ?_⟩
  exact ⟨by simpa [preimage_image_eq _ (show Function.Injective (old : Y ι → X p)
    from fun _ _ h ↦ old.inj h)] using hu, by rintro m ⟨_, _, h⟩; cases h⟩

private theorem ray_cont (p : M → Set (Y ι)) (i : ι) : Continuous (ray p i) :=
  (emb p).continuous.comp (continuous_def.mpr fun _ hu ↦ hu.1 i : Continuous (Y.mk i))

public instance : T1Space (X p) where
  t1 z := by
    let := t1 (ι := ι)
    apply isOpen_compl_iff.mp
    cases z with
    | old y =>
      have he : old ⁻¹' ({old y}ᶜ : Set (X p)) = {y}ᶜ := by ext; simp
      refine ⟨by rw [he]; exact isOpen_compl_singleton, fun m _ x _ ↦ ?_⟩
      by_cases h : x.ht = y.ht
      · filter_upwards [self_mem_nhdsWithin] with r hr
        exact fun he ↦ (show x.ht < r from hr).ne' ((congrArg Y.ht (old.inj he)).trans h.symm)
      filter_upwards [mem_nhdsWithin_of_mem_nhds (isOpen_compl_singleton.mem_nhds
        (show x.ht ∈ ({y.ht}ᶜ : Set R) from h))] with r hr
      exact fun he ↦ hr (congrArg Y.ht (old.inj he))
    | mark m =>
      exact ⟨by simp [preimage], fun _ _ _ _ ↦ Eventually.of_forall fun _ h ↦ by cases h⟩

private theorem to_marker {m : M} {y : Y ι} (hy : y ∈ p m) :
    Tendsto (ray p y.tag) (𝓝[>] y.ht) (𝓝 (mark m)) :=
  tendsto_nhds.mpr fun _ hu hm ↦ hu.2 m hm y hy

private def base : X p → Set (Y ι)
  | old y => {y}
  | mark m => p m

private theorem open_ray (i : ι) {U : Set R} (hu : IsOpen U) :
    IsOpen {y : Y ι | i < y.tag ∨ i = y.tag ∧ y.ht ∈ U} := by
  constructor
  · intro j
    by_cases h : i = j
    · subst j
      simpa [preimage] using hu
    by_cases h' : i < j <;> simp [preimage, h, h']
  intro y hy j hj
  exact ⟨1, zero_lt_one, fun _ _ ↦ Or.inl ((hy.elim le_of_lt fun h ↦ h.1.le).trans_lt hj)⟩

private theorem bounds (fin : ∀ m, (p m).Finite) {i : ι} {r : R} {z : X p}
    (hz : Y.mk i r ∉ base z) :
    ∃ U V : Set (X p), IsOpen U ∧ IsOpen V ∧ ray p i r ∈ U ∧ z ∈ V ∧
      ∀ s : R, ray p i s ∈ U → ray p i s ∉ V := by
  have hf : (base z).Finite := by cases z with
    | old y => exact finite_singleton y
    | mark m => exact fin m
  let F := (Y.mk i ⁻¹' base z)
  have hF : F.Finite := hf.preimage (show Function.Injective (Y.mk i) from
    fun _ _ h ↦ congrArg Y.ht h).injOn
  obtain ⟨a, ha, har⟩ := exists_between (show 0 < r.val from r.property)
  have hmem : Fᶜ ∩ {t : R | a < t.val} ∈ 𝓝 r :=
    (hF.isClosed.isOpen_compl.inter (isOpen_lt continuous_const continuous_subtypeVal)).mem_nhds
      ⟨hz, har⟩
  obtain ⟨C, hc, hccl, hsub⟩ := exists_mem_nhds_isClosed_subset hmem
  let W := {y : Y ι | y.tag = i ∧ y.ht ∈ C}ᶜ
  have hw : IsOpen W := by
    constructor
    · intro j
      by_cases h : j = i
      · subst j
        rw [show Y.mk i ⁻¹' W = Cᶜ from by ext; simp [W]]
        exact hccl.isOpen_compl
      simp [W, preimage, h]
    exact fun _ _ _ _ ↦ ⟨a, ha, fun t ht h ↦ ht.not_ge (hsub h.2).2.le⟩
  have hin {y : Y ι} (hy : y ∈ base z) : y ∈ W := by
    rintro ⟨he, h⟩
    exact (hsub h).1 (by simpa [F, ← he] using hy)
  let V := {x : X p | old ⁻¹' {x} ⊆ W ∧ (∀ m, x = mark m → (p m ⊆ W))}
  have hvold (y : Y ι) : (old y : X p) ∈ V ↔ y ∈ W := by simp [V, preimage]
  have hv : IsOpen V := by
    refine ⟨by rwa [show old ⁻¹' V = W from Set.ext hvold], fun m hm y hy ↦ ?_⟩
    have h := hw.1 y.tag |>.mem_nhds (show y.ht ∈ Y.mk y.tag ⁻¹' W from hm.2 m rfl hy)
    filter_upwards [mem_nhdsWithin_of_mem_nhds h] with s hs
    exact (hvold _).mpr hs
  have hzv : z ∈ V := by
    cases z with
    | old y => exact (hvold _).mpr (hin rfl)
    | mark m =>
      refine ⟨fun _ h ↦ (by cases h), fun n h ↦ ?_⟩
      cases h
      exact fun _ hy ↦ hin hy
  refine ⟨_, V, (emb p).isOpenMap _ (open_ray i (U := interior C) isOpen_interior), hv,
    ⟨_, Or.inr ⟨rfl, mem_interior_iff_mem_nhds.mpr hc⟩, rfl⟩, hzv, ?_⟩
  rintro s ⟨_, h, he⟩ hv'
  cases old.inj he
  exact (hvold _).mp hv' ⟨rfl, interior_subset ((h.resolve_left (lt_irrefl i)).2)⟩

private theorem point_of_limits (fin : ∀ m, (p m).Finite)
    {α : Type} {l : Filter α} [l.NeBot] {g : α → X p}
    {i : ι} {r : R} {z : X p}
    (h : Tendsto g l (𝓝 (ray p i r))) (hz : Tendsto g l (𝓝 z))
    (ht : ∀ᶠ x in l, g x ∈ range (ray p i)) : Y.mk i r ∈ base z := by
  by_contra he
  obtain ⟨U, V, hu, hv, hU, hV, hk⟩ := bounds fin he
  obtain ⟨a, ⟨s, hs⟩, ha, ha'⟩ := (ht.and ((h.eventually (hu.mem_nhds hU)).and
    (hz.eventually (hv.mem_nhds hV)))).exists
  exact hk s (hs.symm ▸ ha) (hs.symm ▸ ha')

private theorem force_marker (fin : ∀ m, (p m).Finite)
    (f : X p → X p) (hf : Continuous f) (i : ι) (U : Set R)
    (hu : IsOpen U) (hfix : ∀ s ∈ U, f (ray p i s) = ray p i s)
    (m : M) (ha : (p m ∩ (Y.mk i '' U)).Nontrivial ∧
      ∀ t : M, p m ∩ (Y.mk i '' U) ⊆ p t → t = m) :
    f (mark m) = mark m := by
  have hsub : p m ∩ (Y.mk i '' U) ⊆ base (f (mark m)) := by
    rintro _ ⟨hy, s, hs, rfl⟩
    have he : f ∘ ray p i =ᶠ[𝓝[>] s] ray p i := by
      filter_upwards [mem_nhdsWithin_of_mem_nhds (hu.mem_nhds hs)] with r hr
      exact hfix r hr
    have h := (hf.tendsto _).comp (to_marker hy)
    exact point_of_limits fin ((ray_cont p i).continuousWithinAt (x := s)) (h.congr' he)
      (Eventually.of_forall fun r ↦ mem_range_self r)
  cases h : f (mark m) with
  | old y =>
    rw [h] at hsub
    exact (ha.1.not_subsingleton (subsingleton_singleton.anti hsub)).elim
  | mark t =>
    rw [h] at hsub
    rw [ha.2 t hsub]

private theorem fixed_ray_point (fin : ∀ m, (p m).Finite)
    (f : X p → X p) (hf : Continuous f) (j : ι)
    (V : Set R) (hv : IsOpen V) (k : ι)
    (hmap : ∀ s ∈ V, f (ray p j s) ∈ range (ray p k))
    {r : R} (hr : r ∈ V) {m n : M} (hm : f (mark m) = mark m)
    (hn : f (mark n) = mark n) (he : p m ∩ p n = {Y.mk j r}) :
    f (ray p j r) = ray p j r := by
  obtain ⟨t, ht⟩ := hmap _ hr
  have h : Tendsto (f ∘ ray p j) (𝓝[>] r) (𝓝 (ray p k t)) := by
    rw [ht]
    exact (hf.comp (ray_cont _ _)).continuousWithinAt
  have aux (a : M) (ha : Y.mk j r ∈ p a) (he : f (mark a) = mark a) : Y.mk k t ∈ p a := by
    have hl := (hf.tendsto _).comp (to_marker ha)
    rw [he] at hl
    refine point_of_limits fin h hl ?_
    filter_upwards [mem_nhdsWithin_of_mem_nhds (hv.mem_nhds hr)] with s hs
    exact hmap _ hs
  have hp : Y.mk j r ∈ p m ∩ p n := he.symm ▸ mem_singleton _
  have eq : Y.mk k t ∈ p m ∩ p n := ⟨aux m hp.1 hm, aux n hp.2 hn⟩
  rw [he] at eq
  exact ht.symm.trans (congrArg old (show Y.mk k t = Y.mk j r from eq))

private theorem left_excludes (fin : ∀ m, (p m).Finite) (i : ι) (r : R) (m : M) :
    ∃ W : Set (X p), IsOpen W ∧ mark m ∈ W ∧ ∃ U : Set R, IsOpen U ∧ U.Nonempty ∧
      U ⊆ Iio r ∧ (∀ s ∈ U, ray p i s ∉ W) ∧ r ∈ closure U := by
  let F := (Y.mk i ⁻¹' p m) ∩ Iio r
  have hF : F.Finite := ((fin m).preimage (show Function.Injective (Y.mk i) from
    fun _ _ h ↦ congrArg Y.ht h).injOn).inter_of_left _
  obtain ⟨a, ha, har⟩ := exists_between (show 0 < r.val from r.property)
  have hmem : Fᶜ ∩ {t : R | a < t.val} ∈ 𝓝 r :=
    (hF.isClosed.isOpen_compl.inter (isOpen_lt continuous_const continuous_subtypeVal)).mem_nhds
      ⟨fun h ↦ (lt_irrefl r) h.2, har⟩
  obtain ⟨C, hc, hccl, hsub⟩ := exists_mem_nhds_isClosed_subset hmem
  let W := {y : Y ι | y.tag = i ∧ y.ht ∈ C ∩ Iic r}ᶜ
  have hw : IsOpen W := by
    constructor
    · intro j
      by_cases h : j = i
      · subst j
        rw [show Y.mk i ⁻¹' W = (C ∩ Iic r)ᶜ from by ext; simp [W, imp_iff_or_not, or_comm]]
        exact (hccl.inter isClosed_Iic).isOpen_compl
      simp [W, preimage, h]
    exact fun _ _ _ _ ↦ ⟨a, ha, fun t ht h ↦ ht.not_ge (hsub h.2.1).2.le⟩
  let V := (old '' W) ∪ ({mark m} : Set (X p))
  have hv : IsOpen V := by
    refine ⟨by rw [show old ⁻¹' V = W from by ext; simp [V]]; exact hw, ?_⟩
    rintro n (⟨_, _, h⟩ | h)
    · cases h
    cases mark.inj h
    intro y hy
    by_cases he : y ∈ W
    · have h := hw.1 y.tag |>.mem_nhds (show y.ht ∈ Y.mk y.tag ⁻¹' W from he)
      filter_upwards [mem_nhdsWithin_of_mem_nhds h] with s hs
      exact Or.inl ⟨_, hs, rfl⟩
    have ht := not_not.mp he
    have hle : r ≤ y.ht := le_of_not_gt (fun h ↦ (hsub ht.2.1).1 ⟨by
      change Y.mk i y.ht ∈ p m; rw [← ht.1]; exact hy, h⟩)
    filter_upwards [self_mem_nhdsWithin] with s hs
    exact Or.inl ⟨Y.mk y.tag s, fun h ↦ (hle.trans_lt hs).not_ge h.2.2, rfl⟩
  have hcl : r ∈ closure (interior C ∩ Iio r) := by
    apply mem_closure_iff.mpr
    intro S hs hr
    have hne : S ∩ interior C ∈ 𝓝[<] r := mem_nhdsWithin_of_mem_nhds
      (inter_mem (hs.mem_nhds hr) (interior_mem_nhds.mpr hc))
    obtain ⟨t, ⟨hs, hi⟩, ht⟩ := Filter.nonempty_of_mem (inter_mem hne self_mem_nhdsWithin)
    exact ⟨t, hs, hi, ht⟩
  refine ⟨V, hv, Or.inr rfl, _, isOpen_interior.inter isOpen_Iio,
    by obtain ⟨s, _, h⟩ := mem_closure_iff.mp hcl _ isOpen_univ (mem_univ _); exact ⟨s, h⟩,
    inter_subset_right, ?_, hcl⟩
  rintro s ⟨hs, ht⟩ (⟨y, hy, he⟩ | h)
  · cases old.inj he
    exact hy ⟨rfl, interior_subset hs, (show s < r from ht).le⟩
  · cases h

private theorem all_rays (fin : ∀ m, (p m).Finite) [Finite ι]
    (f : X p → X p) (hf : Continuous f) (j : ι)
    (hfix : ∀ (V : Set R), IsOpen V → V.Nonempty → ∀ k : ι,
      (∀ s ∈ V, f (ray p j s) ∈ range (ray p k)) →
      ∃ s ∈ V, f (ray p j s) = ray p j s)
    (hna : ∀ V : Set R, IsOpen V → V.Nonempty → ∃ s ∈ V, f (ray p j s) ∈ range old) :
    ∀ r, f (ray p j r) = ray p j r := by
  have hdense (W : Set R) (hw : IsOpen W) (hn : W.Nonempty) :
      ∃ s ∈ W, f (ray p j s) = ray p j s := by
    let g := f ∘ ray p j
    let S := {k : ι | ∃ s ∈ W, g s ∈ range (ray p k)}
    obtain ⟨x, hx, ⟨k, r⟩, he⟩ := hna W hw hn
    obtain ⟨i, ⟨s, hs, t, ht⟩, hmax⟩ :=
      S.toFinite.exists_maximal (show S.Nonempty from ⟨k, x, hx, r, he⟩)
    let U := {y : Y ι | i < y.tag ∨ i = y.tag ∧ y.ht ∈ (univ : Set R)}
    let V := W ∩ g ⁻¹' (old '' U)
    have hv : IsOpen V := hw.inter (((emb p).isOpenMap _ (open_ray i isOpen_univ)).preimage
      (hf.comp (ray_cont p j)))
    have hne : V.Nonempty := ⟨s, hs, Y.mk i t, Or.inr ⟨rfl, trivial⟩, ht⟩
    have hmap : ∀ a ∈ V, f (ray p j a) ∈ range (ray p i) := by
      rintro a ⟨ha, ⟨l, b⟩, (hlt | ⟨eq, _⟩), hb⟩
      · exact (hlt.not_ge (hmax (show l ∈ S from ⟨a, ha, b, hb⟩) hlt.le)).elim
      exact ⟨b, by rw [eq]; exact hb⟩
    obtain ⟨u, hu, he⟩ := hfix V hv hne i hmap
    exact ⟨u, hu.1, he⟩
  intro r
  have hz : Y.mk j r ∈ base (f (ray p j r)) := by
    by_contra hh
    obtain ⟨U, V, hu, hv, hr, hr', hsep⟩ := bounds fin hh
    obtain ⟨s, ⟨hs, hs'⟩, hs''⟩ := hdense _
      ((hu.preimage (ray_cont p j)).inter (hv.preimage (hf.comp (ray_cont p j))))
      ⟨r, hr, hr'⟩
    exact hsep _ hs (hs'' ▸ (show f (ray p j s) ∈ V from hs'))
  cases h : f (ray p j r) with
  | old y =>
    rw [h] at hz
    exact congrArg old (show y = Y.mk j r from Eq.symm hz)
  | mark m =>
    obtain ⟨V, hv, hm, U, hu, _, _, hsep, hcl⟩ := left_excludes fin j r m
    have ho := hv.preimage (hf.comp (ray_cont p j))
    obtain ⟨s, ⟨hs, hsV⟩, he⟩ := hdense _ (hu.inter ho)
      ((mem_closure_iff.mp hcl _ ho (by change f (ray p j r) ∈ V; rwa [h])).mono
        (inter_comm _ _).subset)
    exact (hsep _ hs (he ▸ (show f (ray p j s) ∈ V from hsV))).elim

variable [Finite ι]

private abbrev Z (ι : Type) [PartialOrder ι] [Finite ι] :=
  X (points : Rays.M ι → Set (Y ι))

private theorem propagate (f : Z ι → Z ι) (hf : Continuous f)
    (i j : ι) (hij : i ≤ j ∨ j ≤ i) (U : Set R) (hu : IsOpen U) (hn : U.Nonempty)
    (hfix : ∀ s ∈ U, f (ray points i s) = ray points i s) :
    ∀ r, f (ray points j r) = ray points j r := by
  have pair (V : Set R) (hv : IsOpen V) (hne : V.Nonempty) :
      ∃ r ∈ V, ∃ m n : Rays.M ι, f (mark m) = mark m ∧ f (mark n) = mark n ∧
        points m ∩ points n = {Y.mk j r} := by
    obtain ⟨r, hr, m, n, hm, hn, he⟩ := anchors i j hij U V hu hn hv hne
    exact ⟨r, hr, m, n, force_marker points_finite f hf i U hu hfix _ hm,
      force_marker points_finite f hf i U hu hfix _ hn, he⟩
  apply all_rays points_finite f hf j
  · intro V hv hne k hm
    obtain ⟨r, hr, m, n, hm', hn', he⟩ := pair V hv hne
    exact ⟨r, hr, fixed_ray_point points_finite f hf j V hv k hm hr hm' hn' he⟩
  rintro V hv ⟨s, hs⟩
  cases h : f (ray points j s) with
  | old y => exact ⟨s, hs, y, h.symm⟩
  | mark a =>
    by_contra! hno
    let W := range old ∪ ({mark a} : Set (Z ι))
    have hw : IsOpen W := by
      refine ⟨by rw [show old ⁻¹' W = univ by ext; simp [W]]; exact isOpen_univ,
        fun _ _ _ _ ↦ Eventually.of_forall fun s ↦ Or.inl ?_⟩
      exact mem_range_self _
    let B := V ∩ (f ∘ ray points j) ⁻¹' W
    have hb : IsOpen B := hv.inter (hw.preimage (hf.comp (ray_cont _ _)))
    have hnb : B.Nonempty := ⟨s, hs, Or.inr h⟩
    obtain ⟨r, hr, m, n, hm, hn, he⟩ := pair B hb hnb
    have hmn : Y.mk j r ∈ points m ∩ points n := he.symm ▸ mem_singleton _
    have aux (k : Rays.M ι) (hk : Y.mk j r ∈ points k) (hf' : f (mark k) = mark k) :
        k = a := by
      have hl := (hf.tendsto _).comp (to_marker hk)
      rw [hf'] at hl
      by_contra hne
      have he' : ({mark a}ᶜ : Set (Z ι)) ∈ 𝓝 (mark k) :=
        isOpen_compl_singleton.mem_nhds fun h ↦ hne (mark.inj h)
      obtain ⟨u, hu, hu'⟩ := Filter.nonempty_of_mem
        (inter_mem (mem_nhdsWithin_of_mem_nhds (hb.mem_nhds hr)) (hl he'))
      exact hu' (hu.2.resolve_left (hno u hu.1))
    have eq := (aux _ hmn.1 hm).trans (aux _ hmn.2 hn).symm
    rw [eq, inter_self] at he
    exact (points_nontrivial n).not_subsingleton (he.symm ▸ subsingleton_singleton)

variable [TopologicalSpace ι] [Topology.IsUpperSet ι] [ConnectedSpace ι]

omit [Finite ι] in
private theorem full {S : Set ι} (hne : S.Nonempty)
    (hS : ∀ i ∈ S, ∀ j, i ≤ j ∨ j ≤ i → j ∈ S) : S = univ := by
  have ho : IsOpen S := isOpen_iff_isUpperSet.mpr fun i j hij hi ↦ hS i hi j (Or.inl hij)
  have hc : IsClosed S := isOpen_compl_iff.mp (isOpen_iff_isUpperSet.mpr
    fun i j hij hi hj ↦ hi (hS j hj i (Or.inr hij)))
  exact IsClopen.eq_univ ⟨hc, ho⟩ hne

omit [TopologicalSpace ι] [Topology.IsUpperSet ι] [ConnectedSpace ι] in
private theorem extras_countable : (range (old : Y ι → Z ι))ᶜ.Countable := by
  apply (countable_range (mark : Rays.M ι → Z ι)).mono
  rintro (y | m) hx
  · exact (hx (mem_range_self _)).elim
  exact mem_range_self _

private theorem constant_on_old (f : Z ι → Z ι) (hf : Continuous f)
    (hn : ∀ i : ι, (range (f ∘ ray points i)).Subsingleton) : ∃ z, ∀ x, f x = z := by
  let t : R := ⟨1, zero_lt_one⟩
  let g (i : ι) := f (ray points i t)
  have hg (i : ι) (s : R) : f (ray points i s) = g i :=
    hn i (mem_range_self s) (mem_range_self t)
  have eq (i j : ι) (h : i ≤ j) : g i = g j := by
    rcases h.eq_or_lt with rfl | h
    · rfl
    by_contra he
    have ho := isOpen_compl_singleton (x := g j) |>.preimage (hf.comp (emb _).continuous)
    obtain ⟨a, ha, hmem⟩ := ho.2 (Y.mk i t) he j h
    obtain ⟨r, hr, hr'⟩ := exists_between ha
    exact hmem ⟨r, hr⟩ hr' (hg j _)
  obtain ⟨i⟩ := (inferInstance : Nonempty ι)
  have hall : {j | g j = g i} = univ :=
    full ⟨i, rfl⟩ fun j hj k h ↦ (h.elim (fun h ↦ (eq _ _ h).symm) (eq k j)).trans hj
  have h (j : ι) (s : R) : f (ray points j s) = g i :=
    (hg j s).trans (show j ∈ {j | g j = g i} from hall.symm ▸ mem_univ j)
  refine ⟨g i, ?_⟩
  rintro (⟨j, s⟩ | m)
  · exact h _ _
  obtain ⟨y, hy⟩ := (points_nontrivial m).nonempty
  by_contra hn
  have ho := (isOpen_compl_singleton (x := g i)).preimage hf
  obtain ⟨s, hs⟩ := (ho.2 m hn y hy).exists
  exact hs (h _ _)

private theorem closed : ClosedRetracts (Z ι) := by
  constructor
  intro A f hf ha he
  by_cases h : ∃ i : ι, (range (f ∘ ray points i)).Nontrivial
  · obtain ⟨i, hi⟩ := h
    obtain ⟨j, U, hu, hn, hfix⟩ := exists_interval _ (emb points) extras_countable _
      (hf.comp (ray_cont _ i)) hi
    let S := {j : ι | ∀ r, f (ray points j r) = ray points j r}
    have hj : j ∈ S := by
      refine propagate f hf j j (Or.inl le_rfl) U hu hn fun s hs ↦ ?_
      obtain ⟨t, ht⟩ := hfix _ hs
      exact he (show old (Y.mk j s) ∈ A from ht ▸ (show (f ∘ ray points i) t ∈ A from ha _))
    have hall : S = univ := full ⟨j, hj⟩ fun a ha b h ↦
      propagate f hf a b h univ isOpen_univ univ_nonempty (fun s _ ↦ ha s)
    have hi (a : ι) (r : R) : f (ray points a r) = ray points a r :=
      (show a ∈ S from hall.symm ▸ mem_univ _) r
    have hmark (m : Rays.M ι) : f (mark m) = mark m := by
      have hsub : points m ⊆ base (f (mark m)) := by
        intro y hy
        have hl := (hf.tendsto _).comp (to_marker hy)
        have heq : f ∘ ray points y.tag = ray points y.tag := funext (hi y.tag)
        rw [heq] at hl
        exact point_of_limits points_finite
          ((ray_cont _ y.tag).continuousWithinAt (x := y.ht)) hl
          (Eventually.of_forall fun s ↦ mem_range_self s)
      cases h : f (mark m) with
      | old y =>
        rw [h] at hsub
        exact ((points_nontrivial m).not_subsingleton (subsingleton_singleton.anti hsub)).elim
      | mark t =>
        rw [h] at hsub
        rw [points_unique hsub]
    have hall' : A = univ := by
      apply eq_univ_of_forall
      rintro (⟨j, s⟩ | m)
      · exact show ray points j s ∈ A from hi j s ▸ ha (ray points j s)
      exact hmark m ▸ ha (mark m)
    rw [hall']
    exact isClosed_univ
  obtain ⟨z, hz⟩ := constant_on_old f hf fun i ↦ not_nontrivial_iff.mp fun h' ↦ h ⟨i, h'⟩
  have heq : A = {z} := by
    ext x
    exact ⟨fun hx ↦ (he hx).symm.trans (hz _), fun hx ↦
      by rw [show x = z from hx]; exact hz z ▸ ha z⟩
  rw [heq]
  exact isClosed_singleton

omit [TopologicalSpace ι] [Topology.IsUpperSet ι] [ConnectedSpace ι] in
private theorem dispersion : HasCountableDispersionSet (Z ι) := by
  obtain ⟨D, hd, ht⟩ := (disp (ι := ι)).exists_set
  refine ⟨(old '' D) ∪ (range old)ᶜ, (hd.image _).union extras_countable, fun S hs hc ↦ ?_⟩
  have hsub : S ⊆ range old := fun x hx ↦ not_not.mp fun h ↦ hs hx (Or.inr h)
  have he : old '' (old ⁻¹' S) = S := image_preimage_eq_of_subset hsub
  have hp : IsPreconnected (old ⁻¹' S) :=
    (emb points).toIsEmbedding.toIsInducing.isPreconnected_image.mp (he.symm ▸ hc)
  have h : old ⁻¹' S ⊆ Dᶜ := fun y hy h ↦ hs hy (Or.inl ⟨y, h, rfl⟩)
  exact he ▸ (ht _ h hp).image old

private noncomputable def proj : Z ι → ι
  | old y => y.tag
  | mark m => low m

omit [ConnectedSpace ι] in
private theorem proj_cont : Continuous (proj : Z ι → ι) := by
  apply continuous_def.mpr
  intro S hs
  have h := isOpen_iff_isUpperSet.mp hs
  constructor
  · constructor
    · intro i
      by_cases hi : i ∈ S
      · rw [show Y.mk i ⁻¹' (old ⁻¹' (proj ⁻¹' S)) = univ from
          eq_univ_of_forall fun _ ↦ hi]
        exact isOpen_univ
      rw [show Y.mk i ⁻¹' (old ⁻¹' (proj ⁻¹' S)) = ∅ from
        eq_empty_iff_forall_notMem.mpr fun _ ↦ hi]
      exact isOpen_empty
    exact fun _ hy _ hj ↦ ⟨1, zero_lt_one, fun _ _ ↦ h hj.le hy⟩
  exact fun m hm y hy ↦ Eventually.of_forall fun _ ↦ h (low_le m y hy) hm

/-- A space with closed retracts and a countable dispersion set can have
torsion in its fundamental group. -/
public theorem example_with_torsion :
    ∃ (X : Type) (_ : TopologicalSpace X),
      ClosedRetracts X ∧ HasCountableDispersionSet X ∧ ¬TorsionFreeFundamentalGroupSpace X := by
  obtain ⟨ι, _, _, _, _, _, h⟩ := example_exists
  exact ⟨Z ι, inferInstance, closed, dispersion, h _ old proj (emb _).continuous proj_cont
    (fun _ ↦ rfl)⟩

end TopologyByExample.Rays.Attach
